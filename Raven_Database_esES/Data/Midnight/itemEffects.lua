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
308811,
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
["Nova de Escarcha"] = {
363355,
397236,
397237,
397238,
},
["Ojo de Kilrogg"] = {
145731,
},
["Caída lenta"] = {
12438,
220485,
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
303634,
303680,
314646,
348436,
394350,
396919,
396920,
1290929,
1291949,
1291950,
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
186228,
186230,
186231,
186232,
186233,
213820,
341427,
354484,
397825,
397826,
409007,
412282,
425955,
469627,
1295508,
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
["Invocar diablillo"] = {
188728,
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
["Invocar infernal"] = {
182831,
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
["Llamas infernales"] = {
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
363809,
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
278819,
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
324357,
351306,
353878,
361739,
399007,
448217,
465406,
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
["Disparar"] = {
262125,
302571,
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
["Mejorar arma contundente"] = {
3112,
34339,
},
["Mejorar arma contundente II"] = {
3113,
},
["Mejorar arma contundente III"] = {
3114,
},
["Parar"] = {
27946,
},
["Aliento de Escarcha"] = {
261558,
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
6478,
6527,
10738,
77533,
143917,
145690,
176342,
178964,
188889,
210002,
227316,
231495,
245414,
246394,
247060,
252694,
253747,
253748,
254385,
254386,
257232,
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
263315,
265685,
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
354767,
354851,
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
362293,
366949,
367879,
376196,
376635,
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
442490,
445454,
457036,
461223,
465320,
467241,
468888,
1268983,
1289856,
1293532,
1294017,
1307536,
1308284,
1313734,
},
["Apertura"] = {
3366,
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
229273,
231932,
242113,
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
334725,
361839,
361864,
363989,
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
["Red"] = {
342261,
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
1221356,
1221357,
},
["Teletransporte a: Dalaran"] = {
54406,
220989,
223352,
239570,
240913,
},
["Ráfaga de antorcha"] = {
354872,
354884,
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
["Detonación"] = {
33993,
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
302357,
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
336506,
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
["Grito intimidador"] = {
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
472615,
472616,
472617,
472618,
472619,
472620,
1220584,
1220586,
1220588,
1220591,
},
["Sofocar"] = {
6805,
234110,
1247244,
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
["Humillación"] = {
407366,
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
["Matabestias menor"] = {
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
8083,
174479,
},
["+7 en pesca"] = {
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
["Versatilidad inferior"] = {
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
267895,
273385,
429418,
443259,
},
["Dejar un colgante"] = {
8001,
},
["Pez descarriado"] = {
8063,
},
["+3 en pesca"] = {
15956,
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
["Versatilidad"] = {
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
165534,
165543,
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
["Burbuja Arcana"] = {
397038,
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
433380,
433472,
433473,
433474,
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
["Mejorar arma contundente IV"] = {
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
["Gancho"] = {
212355,
268431,
291506,
458201,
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
["Transmutar: hierro en oro"] = {
11479,
},
["Transmutar: mitril en veraplata"] = {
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
279531,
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
["Armadura de Escarcha"] = {
433214,
436528,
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
["Matabestias inferior"] = {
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
["Versatilidad superior"] = {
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
["Tormenta de Fuego"] = {
333097,
},
["Matanza de demonios"] = {
13915,
14097,
14098,
18079,
18087,
18212,
37651,
37652,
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
["Espada de lord General"] = {
248278,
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
["Invocación"] = {
168459,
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
304640,
308690,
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
353511,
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
193883,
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
["Mejorar arma contundente V"] = {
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
["Talladora de leñogrís"] = {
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
["Salva de descarga de las Sombras"] = {
108006,
109799,
109801,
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
["Levantar muerto"] = {
372826,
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
["Transmutar: fuego en tierra"] = {
17560,
},
["Transmutar: tierra en agua"] = {
17561,
},
["Transmutar: agua en aire"] = {
17562,
},
["Transmutar: no-muerte en agua"] = {
17563,
},
["Transmutar: agua en no-muerte"] = {
17564,
},
["Transmutar: vida en tierra"] = {
17565,
},
["Transmutar: tierra en vida"] = {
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
["Tiempo finalizado"] = {
96104,
},
["Osito panda"] = {
17707,
},
["Mini Diablo"] = {
17708,
},
["Zergling"] = {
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
["Destrozar"] = {
454609,
454683,
454684,
454685,
},
["Bomba Arcana"] = {
19821,
19831,
},
["Hacerse el muerto"] = {
65535,
209997,
279843,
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
["Versatilidad excelente"] = {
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
["Golpes excelentes"] = {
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
["Nulificador de lord comandante"] = {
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
["Resistencia a la Naturaleza"] = {
243815,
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
["Collera de carnero de Alterac"] = {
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
["Poderío del invierno"] = {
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
["Furiatrueno"] = {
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
262100,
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
["Aumentar daño con hechizos de no-muertos 35"] = {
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
335718,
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
["Invocar corcel nefasto de Xoroth"] = {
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
["Esponja vegetal"] = {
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
[""] = {
187378,
190777,
193179,
193253,
193291,
196969,
196970,
197136,
173767,
173774,
173775,
173776,
173777,
182939,
197886,
203919,
205075,
205076,
205077,
205381,
206926,
208677,
209321,
210510,
220499,
220508,
221914,
221915,
221916,
221917,
221918,
221919,
221920,
221921,
221922,
221923,
221924,
221925,
221926,
221927,
221928,
221929,
221930,
221931,
221932,
221933,
221934,
221935,
221936,
221937,
221938,
221939,
221940,
221941,
221942,
221943,
221944,
221945,
221946,
221947,
221948,
221949,
221950,
221951,
221952,
221953,
221954,
221955,
221956,
221957,
221958,
221959,
221960,
221961,
221962,
221963,
221964,
221965,
221966,
221968,
221969,
221970,
221971,
221972,
221973,
221974,
221975,
221976,
221977,
221978,
221979,
221981,
221982,
221983,
221984,
221985,
221986,
221987,
222539,
222551,
222553,
222555,
222556,
222557,
222558,
222559,
222560,
222561,
222562,
222563,
222564,
222565,
222566,
222567,
222568,
222569,
223224,
223959,
223960,
223961,
223978,
223979,
223980,
224034,
224038,
227784,
229338,
231494,
231979,
231991,
232002,
232010,
233495,
233865,
233875,
236779,
238308,
241421,
242121,
242122,
242123,
242124,
242125,
242126,
242128,
242131,
242132,
242133,
242134,
242135,
242136,
242137,
242138,
242139,
242140,
242141,
242142,
242150,
243394,
243997,
244566,
244567,
245214,
245217,
245220,
245223,
245313,
250075,
250401,
250402,
250403,
250405,
250406,
250407,
250408,
250409,
250410,
250413,
250414,
250415,
250416,
250417,
250418,
250419,
250420,
250421,
253837,
253838,
253839,
253840,
253841,
253842,
253843,
253844,
253845,
253846,
258407,
262037,
264914,
265457,
267259,
268608,
268621,
269705,
269718,
269873,
269874,
269875,
269962,
272920,
272926,
276681,
276682,
281878,
282465,
285631,
289281,
289285,
289287,
289289,
289369,
291242,
292440,
295515,
295516,
295950,
295996,
296787,
297205,
298041,
298042,
301205,
301206,
301207,
302481,
303137,
306619,
308551,
310223,
311381,
311607,
311608,
315139,
318170,
318173,
318180,
319846,
319847,
320384,
321418,
321451,
321623,
321624,
321625,
321626,
321730,
321733,
325387,
326442,
328242,
328942,
329660,
331128,
331135,
331137,
331139,
331736,
333658,
333659,
333660,
339296,
340131,
342036,
343042,
343717,
344326,
345283,
345284,
345799,
346120,
347299,
348718,
348982,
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
334728,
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
["Aumentar daño con hechizos de no-muertos 48"] = {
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
["Rebanada de Zulian"] = {
24251,
},
["Tigre Zulian presto"] = {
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
["+14 en pesca"] = {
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
["Sello de Zandalar de serenidad"] = {
24420,
},
["Sello de Zandalar de mojo"] = {
24421,
},
["Sello de Zandalar de poderío"] = {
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
["Cautivar"] = {
313532,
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
["Traje de ninja"] = {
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
["Disfraz de cultor Crepuscular"] = {
1242307,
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
["Unir Dracónico para torpes"] = {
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
467730,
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
["Reputación con Ventormenta"] = {
420226,
},
["Reputación con Orgrimmar"] = {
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
185696,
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
["Parte izquierda del amuleto de lord Valthalak"] = {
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
["Invocar a lord Valthalak DND"] = {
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
["Inculcar espíritu de lord Valthalak DND"] = {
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
["Parte derecha del amuleto lord Valthalak"] = {
27738,
},
["Parte superior del amuleto de lord Valthalak"] = {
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
["Pujanza"] = {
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
["Transmutar: aire primigenio en fuego primigenio"] = {
28566,
},
["Transmutar: tierra primigenia en agua primigenia"] = {
28567,
},
["Transmutar: fuego primigenio en tierra primigenia"] = {
28568,
},
["Transmutar: agua primigenia en aire primigenio"] = {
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
["Aumentar daño con hechizos de no-muertos 26"] = {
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
["Transformado"] = {
162313,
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
["Campeón de El Alba"] = {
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
["Inocular búhico Cubrebosque"] = {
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
["Yelmo de defensor incondicional"] = {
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
["Rodillo"] = {
337294,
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
["Usar el sombrero para beber de Mirren"] = {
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
["Domesticar garrágil anciano"] = {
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
["Robot triturador"] = {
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
["Devoción"] = {
1223952,
},
["Invocar aspecto de Keanna"] = {
30978,
},
["Colocar estandarte draenei"] = {
30988,
},
["Amortiguación de Escarcha"] = {
30994,
232499,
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
232500,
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
["Enjambre carroñero"] = {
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
["Capa del Vacío negro"] = {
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
["Bomba de Fuego"] = {
314806,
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
["Despellejar"] = {
171204,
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
["Pinchitos de murciélago"] = {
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
["Esencia de vida"] = {
33953,
101290,
127914,
195008,
},
["Enterrar colgante"] = {
33980,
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
["Presteza felina"] = {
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
["Arma de peso"] = {
34340,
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
154883,
},
["Visión de las Sombras"] = {
283372,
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
["Aluvión Arcano"] = {
273265,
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
["Infusión"] = {
329328,
329337,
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
["Armadura para pierna de pellejo de cobra"] = {
35488,
35549,
},
["Armadura para pierna de pellejo grieta"] = {
35489,
35555,
},
["Armadura para pierna cobra abisal"] = {
35490,
35554,
},
["Armadura para pierna grieta abisal"] = {
35495,
35557,
},
["Chorro de agua"] = {
213385,
},
["Destruir"] = {
347129,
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
["Tempestad Arcana"] = {
304471,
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
["Muñeco"] = {
279418,
},
["Sierra"] = {
258946,
},
["Barrita de almeja"] = {
36210,
},
["Derrumbamiento"] = {
214396,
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
378019,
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
291068,
},
["Acumulador magnético protovoltaico"] = {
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
["Descuento de sanación"] = {
37705,
},
["Modulador de fase temporal"] = {
37573,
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
["Apestoso"] = {
331462,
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
["Broche de bendiciones sin fin"] = {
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
["Ha comido hace poco"] = {
1282987,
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
["Aura de cólera"] = {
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
["Artimaña Lengua de Ceniza"] = {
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
389402,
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
["Irrompible"] = {
244292,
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
["Golpe de las Sombras"] = {
253323,
},
["Reflejos realzados"] = {
40729,
},
["Infusión de cristal apexis"] = {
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
["Llamar a gavilán de Arthorn"] = {
40889,
},
["Golpe rápido"] = {
429373,
436463,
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
["Brazales albacero"] = {
41134,
},
["Sobrehombros albacero"] = {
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
334786,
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
["Debilitar alma"] = {
215936,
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
["Atrapaestrellas"] = {
44010,
},
["Disfraz de pirata"] = {
44018,
},
["Tener pelota"] = {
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
473166,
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
["Desmayo"] = {
219694,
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
["Detonación superior"] = {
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
["Hojas de las Sombras"] = {
253263,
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
["Item - T7 Melee Trinket Base"] = {
45355,
},
["Escupir fuego"] = {
373272,
397625,
397626,
397627,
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
["Fragmentar cristal de Vacío"] = {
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
372331,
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
["Vitalidad colmillarr"] = {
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
["Montura del Jinete decapitado"] = {
48025,
},
["Elekk de guerra negro"] = {
48027,
},
["Invocar a La Camarera"] = {
48041,
68270,
101286,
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
["Bendición de la Luz"] = {
220058,
241712,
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
["Avance de la Muerte"] = {
441751,
441752,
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
["Colocando bomba"] = {
48741,
},
["Llama de Neltharion"] = {
48790,
},
["Lanzar red"] = {
48794,
66474,
77682,
298559,
343565,
385850,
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
["Mando de coche de carreras triturador"] = {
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
["Mudas de pelo de garfacielo"] = {
49566,
},
["Atracción letal"] = {
361126,
397224,
397225,
397226,
},
["Semillas de cólera de la naturaleza"] = {
49587,
},
["Bengala de Valiente"] = {
49625,
},
["Bengala de Sargento"] = {
49634,
},
["Riendas de grifo del Embate"] = {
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
["Rata de Zul'Drak"] = {
50894,
},
["Armadura para pierna de jormungar"] = {
50901,
},
["Armadura nerubiana para pierna"] = {
50902,
},
["Armadura para pierna de escamas de vermis"] = {
50913,
},
["Protección contra las bestias"] = {
50929,
},
["Armadura para pierna de pellejo de escarcha"] = {
60581,
},
["Armadura para pierna de escama de hielo"] = {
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
["Lanzar ingrediente"] = {
1276072,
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
["Tromba de las Sombras"] = {
395758,
397673,
397675,
397677,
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
["Coger muestra de esputo"] = {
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
["Quitamaleficios de tiki"] = {
52655,
},
["Espada de Yara"] = {
52668,
},
["Ceremonia de derviche tiki"] = {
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
["Golpe penetrante"] = {
315277,
315281,
315282,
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
["Mordedura de las Sombras"] = {
272944,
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
["Llamada de la tierra"] = {
299393,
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
["Dar descanso"] = {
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
["Capa Friomortal"] = {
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
["Almas gemelas"] = {
341423,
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
["Ráfaga de vida"] = {
277667,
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
["Tormenta Arcana"] = {
387111,
397654,
397656,
397658,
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
["Rociar agua bendita"] = {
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
["Almeja aguaoscura"] = {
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
["El camaleón de Ursol"] = {
58158,
},
["Almeja jaggal"] = {
58160,
},
["Almeja de boca grande"] = {
58165,
},
["Almeja de concha espesa"] = {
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
438543,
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
["Camino de espíritu"] = {
441577,
441578,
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
["+13 en pesca"] = {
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
["Aliento de añublo"] = {
1301070,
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
["¡Brotad!"] = {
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
329831,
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
["Ruinalcón Illidari"] = {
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
["Al rojo vivo"] = {
335099,
},
["Perseguido"] = {
1235030,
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
["Armadura terránea para pierna"] = {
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
354161,
},
["Lanza de la Dríade"] = {
62599,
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
["Murkimus el Gladiador"] = {
63318,
},
["Cincel goblin"] = {
63381,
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
["Caballo de guerra renegado"] = {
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
294043,
306920,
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
["Almeja aguaoscura gigante"] = {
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
290247,
290267,
308596,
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
["Resguardo de hojas"] = {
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
["Drenaje de sangre"] = {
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
["Crear aceite de brumazote"] = {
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
["Corcel quel'dorei"] = {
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
["Pesadilla lúcida"] = {
247402,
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
["Quiebraespadas de saronita"] = {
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
370545,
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
["Potenciando"] = {
278427,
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
["Invocar carga Arcana"] = {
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
441165,
441166,
},
["Tarjeta preciosa"] = {
70771,
70774,
70777,
70779,
},
["Dije de Belysra"] = {
70797,
},
["Desmembrar"] = {
70813,
310689,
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
348249,
},
["Abrir coco"] = {
71421,
},
["+10 en pesca"] = {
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
["Estandarte del Cártel Pantoque"] = {
1218159,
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
["Botas con supercohetes propulsores"] = {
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
},
["Cardicanto"] = {
74225,
},
["Torrente de poder"] = {
74242,
},
["Surcar el viento"] = {
74244,
390783,
},
["Golpe crítico superior"] = {
74247,
74248,
},
["Estadísticas incomparables"] = {
74250,
},
["Paso del asesino"] = {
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
294447,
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
["Mando de coche de carreras triturador azul"] = {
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
["Caballito de mar de Vashj'ir"] = {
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
["Paquete propulsor de emergencia"] = {
162896,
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
["Desgarro del Vacío"] = {
472696,
472852,
472859,
472866,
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
["Golpe de sangre"] = {
240936,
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
["Arma una mina terrestre."] = {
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
["Armadura para pierna agostada"] = {
78169,
78419,
},
["Armadura para pierna Crepuscular"] = {
78170,
78420,
},
["Armadura para pierna de dragontina"] = {
78171,
78477,
},
["Armadura para pierna de carboescamas"] = {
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
["Tripa llena"] = {
377087,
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
["Antorcha tiki"] = {
79513,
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
["Agilidad tol'vir"] = {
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
["Poción de hallazgo de tesoros"] = {
80263,
},
["Poción de ilusión"] = {
80265,
},
["Machacar cadena"] = {
80351,
},
["Desplazamiento temporal"] = {
225138,
},
["Ilusión"] = {
131784,
},
["Compuesto de enlace explosivo"] = {
80413,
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
["Floración"] = {
220184,
},
["Paquete de campo de la Compañía Bravo"] = {
82580,
82587,
},
["Corazón helado"] = {
288424,
},
["Our Mortal Enemies: Summon Dead-Eye"] = {
81490,
},
["Abriendo cercado de contención Roca Negra"] = {
81515,
},
["Lanzar hueso"] = {
279786,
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
["Romper"] = {
434651,
},
["Bombardeo"] = {
244161,
},
["Pararrayos"] = {
443471,
443498,
},
["Granada de mano"] = {
83108,
},
["Colocar tambor de Dithers"] = {
83176,
},
["Corriente de vapor"] = {
452882,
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
["Envuelto en las Sombras"] = {
1247091,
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
["Llamas crepitantes"] = {
219832,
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
["Magulladura oscura"] = {
354358,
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
["Update Player Phase/Auras"] = {
154665,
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
328630,
328634,
328635,
329044,
329997,
331656,
331657,
332171,
337509,
340291,
344498,
346000,
351857,
353227,
355192,
355776,
356030,
356539,
358165,
358761,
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
368867,
368920,
368921,
376808,
383606,
404574,
421833,
421860,
421862,
438787,
439051,
440078,
440081,
467260,
1237086,
1260504,
1265461,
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
218934,
262151,
301161,
1315312,
1315317,
1315318,
1315319,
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
["Tormentilla"] = {
388913,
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
["Perrunilla de chocolate"] = {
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
["Lebistes en vinagre"] = {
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
["Hojas giratorias"] = {
279581,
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
["Camello de montar marrón"] = {
88748,
},
["Camello de montar canela"] = {
88749,
},
["Camello de montar gris"] = {
88750,
},
["Niebla"] = {
452706,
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
427351,
427628,
427630,
427631,
427632,
427633,
},
["Agua de la Poza de la Luna"] = {
89406,
182536,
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
["Embozo de los Creadores"] = {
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
["Vulperix"] = {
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
["Llegada de los naaru"] = {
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
["Item - Proc Spirit On Crit"] = {
91137,
},
["Lágrimas purificadoras"] = {
91140,
},
["Cantolluvia"] = {
91144,
},
["Item - Proc Spirit"] = {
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
["Distintivo de valor Ramkahen"] = {
91290,
},
["Cáscara de huevo"] = {
91296,
91308,
},
["Item - Proc Stacking Spirit"] = {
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
126237,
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
["Vial de las arenas"] = {
93328,
},
["Campeón de Ramkahen"] = {
93337,
},
["Campeón del Anillo de la Tierra"] = {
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
["+3 p. en minería"] = {
95521,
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
["+12 en pesca"] = {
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
["Pantera Zulian presta"] = {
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
298209,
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
["Halcón de fuego vil"] = {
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
["Tocado por el Vacío"] = {
1264426,
},
["[DND] Ring Master"] = {
97866,
},
["Patitas"] = {
98079,
445824,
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
["Cabeza de aletazur cortada"] = {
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
["Prole de pterrordáctilo"] = {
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
["Saciada"] = {
375330,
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
["Consunción"] = {
220280,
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
["Llamada de Mylune"] = {
99732,
},
["Hombre de mimbre pequeño"] = {
99767,
},
["Mecha"] = {
449264,
},
["Lanzamiento de tronco"] = {
99915,
193346,
203689,
400788,
},
["Puerta de las Sombras"] = {
441570,
441571,
},
["Traje de calabacino"] = {
99976,
},
["Trampolín"] = {
99985,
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
["Frenesí hambriento"] = {
278529,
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
["8.º aniversario de WoW"] = {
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
["Armadura para pierna de pellejo de draco"] = {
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
["Cuero tocado por la niebla"] = {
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
["Cadenas de Escarcha"] = {
373239,
397258,
397261,
397262,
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
369161,
369162,
428659,
452382,
452384,
1269919,
1291791,
1291831,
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
["Armadura excelente"] = {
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
["Celeridad excelente"] = {
104417,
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
["Poción aguaoscura"] = {
105707,
},
["Tiempo robado"] = {
246834,
247006,
247007,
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
["Flecha de hielo"] = {
435276,
435288,
435290,
435295,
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
["Atizar"] = {
454883,
470696,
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
["Mira de fatalidad de lord Bombington"] = {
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
["Mordisco"] = {
345669,
},
["Lanzar bola"] = {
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
["Sombrío"] = {
316646,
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
["Festín de halcones"] = {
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
["Guardia"] = {
385212,
},
["Plantar repollo verde orgánico"] = {
115347,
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
450669,
1289374,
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
["Brío"] = {
410530,
},
["Comer"] = {
213306,
213392,
276030,
},
["Plantar estandarte"] = {
375846,
1218068,
},
["Liberando vapor"] = {
463949,
},
["Zancudo acuático azur"] = {
118089,
},
["Incienso de lirio de las nieves"] = {
127772,
},
["Activación"] = {
335664,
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
["Armadura para pierna de escamas de hierro"] = {
122386,
124128,
},
["Armadura para pierna Cuerosombrío"] = {
122387,
124129,
},
["Armadura para pierna Odiocrín"] = {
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
359951,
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
["Terror"] = {
341492,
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
["Horquilla de perdición"] = {
123226,
},
["Quemar estandarte Shao-Tien"] = {
123301,
},
["Desenjaular mascota"] = {
123302,
},
["Cancelar aura"] = {
272922,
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
["Test"] = {
210215,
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
359936,
367764,
377990,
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
["+8 en pesca"] = {
124034,
},
["Balsa de pesca de pescador"] = {
124036,
},
["Refuerzo para armadura de sha"] = {
124091,
},
["Armadura para pierna fortalecida"] = {
124116,
},
["Armadura para pierna influenciada por el sha"] = {
124118,
},
["Armadura para pierna brutal"] = {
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
["+4 p. en desuello"] = {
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
["Colocar bomba de gas"] = {
124301,
},
["Recoger ojo"] = {
124323,
},
["+4 p. de habilidad en minería."] = {
124349,
},
["+4 p. en herboristería"] = {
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
["Guantes de lord Cuervo"] = {
124645,
},
["Poción de aliento de Mazu"] = {
124657,
},
["Quilen imperial"] = {
124659,
},
["Cachorro de quilen de la suerte"] = {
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
},
["Recuperación"] = {
168178,
168179,
168180,
174798,
220971,
220972,
220973,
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
126655,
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
197828,
},
["Maestro batidor"] = {
126342,
},
["Parapente goblin"] = {
126389,
},
["Campeón tushui"] = {
126434,
},
["Campeón huojin"] = {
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
},
["Cohete de kiparium empobrecido"] = {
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
["Item - Proc Bonus Amor"] = {
126534,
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
["Item - Heals Proc Spirit"] = {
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
["Cantando"] = {
257795,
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
["Yu'lei, Hija del Jade"] = {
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
["Memoria de don Mamporro"] = {
127207,
},
["Yak de montar negro"] = {
127209,
},
["Yak de expedición modesto"] = {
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
["Detonador de cadáver"] = {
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
["Aura de taumaturgo"] = {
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
375685,
389113,
397639,
397641,
397643,
435018,
435021,
435023,
435025,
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
["Nidada"] = {
335962,
},
["Brebaje de Jin Barril Caliente"] = {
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
["Energía del Vacío"] = {
1225836,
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
["+10 p. de cocina de Pandaria"] = {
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
["Fuerza excepcional (en escala)"] = {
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
["Tentáculos del Vacío"] = {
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
["Enloquecido por la sangre"] = {
268605,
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
["Afligido"] = {
352426,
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
["Pesteling"] = {
131650,
},
["Invocar"] = {
1315377,
1295724,
},
["Ojo de sierpe"] = {
131776,
},
["Yelmo cervecero"] = {
131785,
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
["9.º aniversario de WoW"] = {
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
["Cazatesoros"] = {
188843,
364478,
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
["Enterrando"] = {
463196,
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
["El molotov de Pantoque"] = {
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
155038,
168128,
170675,
332582,
},
["Gólem aéreo"] = {
134359,
139192,
},
["Corriente inferior"] = {
214340,
},
["Graznido"] = {
279930,
},
["Plumas"] = {
286474,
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
["Gatito de ceniza"] = {
134538,
},
["Corcel del viento presto"] = {
134573,
},
["Llenar barril"] = {
134641,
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
["Entrenamiento del IV:7"] = {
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
["Poción de poder de camorrista"] = {
134986,
},
["Poción de astucia de camorrista"] = {
134987,
},
["Poción de ardid de camorrista"] = {
134989,
},
["Descifrando"] = {
134993,
167981,
303556,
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
430506,
431005,
434849,
437075,
451741,
},
["Poción de sanación de camorrista"] = {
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
["Poción de sanación de camorrista megapotente"] = {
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
["Agitación"] = {
281735,
},
["Vientos fuertes"] = {
327384,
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
["Ondín corrupto"] = {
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
["Rastreando"] = {
474095,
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
["Campeón camorrista"] = {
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
["Caravana ambulante del guardián del hogar"] = {
142515,
},
["Bestia mushan fornida de camorrista"] = {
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
["Destrero de ira vinculahierro"] = {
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
["Lanzar antorcha de llama salvaje"] = {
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
["Dureza"] = {
194286,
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
["Defensa imprudente"] = {
335582,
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
["Glifo de Ángeles"] = {
148275,
},
["Pergamino de resurrección"] = {
442201,
},
["Exceso de confianza"] = {
313216,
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
252884,
254624,
254625,
254626,
254780,
294416,
400678,
421756,
469460,
},
["Crear pechera"] = {
146238,
146261,
146270,
400668,
421761,
},
["Crear guantes"] = {
146239,
146263,
146271,
146279,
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
["Coger grano"] = {
146349,
},
["Táctico"] = {
146395,
},
["Vial de agualuna"] = {
183959,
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
["Tótem del Vacío"] = {
176274,
},
["Latigazo del Vacío"] = {
317290,
},
["Escudo del Vacío"] = {
177268,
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
["Forjar trampa para el alma de Gul'dan"] = {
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
["Sabiduría de las Eras"] = {
243877,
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
["Cabeza de escamagrana cortada"] = {
147728,
},
["Piedra de recuerdos"] = {
435389,
435792,
},
["Glifo del Sha"] = {
148276,
},
["Glifo de Raptores espirituales"] = {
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
351760,
386198,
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
["Cangrejo pinzaespina"] = {
148066,
},
["Ranita tragona"] = {
148067,
},
["Himnos inspirados"] = {
148074,
},
["Raptores espirituales"] = {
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
["Consumir queasina de ogro"] = {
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
["Ventaja numérica"] = {
271546,
},
["Crear bibelot"] = {
148746,
},
["Parapente dorado"] = {
148773,
},
["Vínculo de las Sombras"] = {
423972,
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
["Chispas"] = {
219574,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Coraje"] = {
345743,
},
["Beber brebaje del mono marchoso"] = {
305441,
},
["Danger Detector Jump"] = {
149013,
},
["Carrerilla del peligro"] = {
149018,
},
["P.E.D.O. de dragón"] = {
149023,
},
["Invocar corazón de Fernus"] = {
149073,
},
["Crear cristal de sha"] = {
149087,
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
["Pólvora Roca Negra"] = {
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
["Murkalot"] = {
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
["Hoja de Kroga"] = {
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
["Gancho de Señor del Trueno"] = {
150258,
},
["Sigilo de Karabor"] = {
150317,
},
["OnDamage Proc Detector"] = {
150355,
},
["Fragmento del Vacío"] = {
174014,
},
["Espíritu de furia ígnea"] = {
150806,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Prisión de Vacío"] = {
181098,
},
["Cavar"] = {
370349,
},
["Pulverizador de ira de jabalí"] = {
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
["Fusión del Vacío"] = {
242538,
},
["Talismanes vinculadores"] = {
151085,
},
["Huevo vacío"] = {
456505,
},
["Tempestad marina"] = {
278382,
},
["Vínculo elemental"] = {
399242,
400128,
},
["Teletransporte a: Minas Machacasangre"] = {
151895,
},
["Adaptación"] = {
274072,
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
["Últimos estertores"] = {
278659,
},
["Raptar gronn de la Horda de Hierro"] = {
152823,
},
["Atrapar potenciador"] = {
316043,
},
["Solución de Gazlowe"] = {
152958,
},
["Últimos ritos"] = {
304129,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Pincho mortal"] = {
354731,
364926,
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
["Crear hierba vil"] = {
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
["Crear jazmín crepuscular"] = {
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
["Zancaalta mecánico"] = {
153982,
},
["Invocar a Thaelin Yunquenegro"] = {
154042,
},
["Crear lingote de acero draénico"] = {
154161,
},
["Inspeccionando"] = {
1245439,
1246358,
},
["Hojas de acero"] = {
327378,
},
["Aprender especialización de ciudadela: Portal de regreso"] = {
154471,
},
["Dar arma"] = {
267594,
326069,
},
["Calidez"] = {
441110,
441115,
},
["Seguidor: Forjadora de armas Na'Shra"] = {
154672,
},
["Apisonadora trituradora"] = {
154694,
},
["Asesinadora trituradora"] = {
154696,
},
["Cañón triturador"] = {
154697,
},
["Mortero triturador"] = {
154698,
},
["Flameadora trituradora"] = {
154699,
},
["Crear tonque inferno"] = {
154701,
},
["Sal de roca"] = {
154807,
},
["Invocar Mini Portal Oscuro"] = {
154919,
},
["Cuerno de guerra de maestro de arena"] = {
155042,
},
["Chamusquina"] = {
345705,
},
["Liberando"] = {
254830,
},
["Holograma personal"] = {
155111,
162214,
},
["Quemando cuerpo"] = {
194067,
},
["Refinar meteorito"] = {
155445,
},
["Colmillo de elekk acorazado"] = {
155447,
},
["Champiñón del destino"] = {
155449,
},
["Ardilla hervida por el Vacío"] = {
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
["Escafandra de piel de rana"] = {
155853,
},
["Mina de traspiés de la Horda de Hierro"] = {
155918,
},
["Incendiar"] = {
432442,
433362,
},
["Llamada de las Sombras"] = {
331993,
},
["Machacamisiles de Oglethorpe"] = {
156050,
162202,
},
["Filamento megavatio"] = {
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
["Frasco de celeridad de Draenor"] = {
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
["Frasco de armadura de Draenor"] = {
156074,
156567,
},
["Arreglo rápido de Thaelin"] = {
156075,
},
["Frasco de aguante draénico"] = {
156077,
156568,
},
["Frasco de celeridad de Draenor superior"] = {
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
["Frasco de espíritu de Draenor superior"] = {
156082,
},
["UNUSED"] = {
156083,
156481,
156566,
156574,
156575,
},
["Frasco de aguante draénico superior"] = {
156084,
156576,
},
["Explosión de bomba de alquitrán"] = {
156101,
},
["Sombras convulsivas"] = {
176874,
},
["Encogemundos"] = {
156132,
162206,
},
["Colocar estandarte"] = {
156222,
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
["Piedra filosofal draénica"] = {
156560,
157136,
},
["Frasco de celeridad draénico"] = {
156562,
},
["Frasco de versatilidad draénico"] = {
156565,
},
["Frasco de celeridad draénico superior"] = {
156570,
},
["Frasco de versatilidad draénico superior"] = {
156573,
},
["Aceite de media luna"] = {
156585,
},
["Caldera de alquimista"] = {
160434,
},
["Catalizador alquímico"] = {
156587,
},
["Catalizador alquímico - Adelfilla"] = {
156588,
},
["Catalizador alquímico - Atrapamoscas"] = {
156589,
},
["Catalizador alquímico - Estelaria"] = {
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
["Invocar hostil"] = {
353031,
},
["Suero mutante"] = {
156624,
},
["Recuerdo de veterano Lobo Gélido"] = {
156654,
},
["GUM-E"] = {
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
["template"] = {
157016,
},
["Tallo roto de verbesina"] = {
157022,
},
["Tallo roto de adelfilla"] = {
157023,
},
["Icor de atrapamoscas de Gorgrond"] = {
157024,
},
["Pétalo de estelaria"] = {
157025,
},
["Pétalo de saeta de Nagrand"] = {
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
["Seforio de roca negra"] = {
157067,
},
["Fragmento Roca Negra"] = {
157516,
},
["Pepita de verahierro"] = {
157517,
},
["Sombrero de fruta cautivador"] = {
157737,
},
["Cebo para ratas"] = {
157933,
},
["Moledor de Almas"] = {
176602,
},
["Cebo para vagadores mermaquija"] = {
158031,
},
["Midiendo la temperatura"] = {
158033,
},
["Cebo para cotos gordos"] = {
158034,
},
["Cebo para esturiones ciegos de lago"] = {
158035,
},
["Cebo para amonites de fuego"] = {
158036,
},
["Cebo para escorpinas"] = {
158037,
},
["Cebo para anguilas devoradoras abisales"] = {
158038,
},
["Cebo para bagres de Aguasnegras"] = {
158039,
},
["Pequebominación"] = {
158261,
},
["Purificar alma"] = {
158278,
323436,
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
["Dispositivo de celebración"] = {
158483,
},
["Patata caliente goblin"] = {
158484,
},
["Sombrero de safari"] = {
158486,
},
["Competición de culturismo goblin"] = {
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
["Controlador mental"] = {
158581,
},
["Disipación Arcana"] = {
158647,
},
["Liberar las llamas"] = {
158653,
},
["Debug - Garrison - Attack Event - Spellbar"] = {
158680,
},
["Feromonas de pez"] = {
158693,
},
["Peletería de Draenor"] = {
169925,
},
["Aliento de golpe crítico"] = {
158877,
158880,
158892,
158907,
},
["Aliento de celeridad"] = {
158878,
158893,
158895,
158908,
},
["Aliento de maestría"] = {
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
["Ofrenda de golpe crítico"] = {
158884,
158887,
158899,
158914,
},
["Ofrenda de celeridad"] = {
158885,
158900,
158902,
158915,
},
["Ofrenda de maestría"] = {
158886,
158901,
158916,
158917,
},
["Ofrenda de versatilidad"] = {
158889,
158903,
158918,
},
["Trocitos de pellejo de bestia bruto"] = {
159069,
},
["Marca de Señor del Trueno"] = {
159235,
},
["Marca de los Mano Destrozada"] = {
159236,
},
["Minisobras"] = {
159296,
},
["Zanahoria chiflada"] = {
159581,
},
["Apetito insaciable"] = {
353699,
364752,
},
["Marca de Grito de Guerra"] = {
159671,
},
["Marca de Lobo Gélido"] = {
159672,
},
["Marca de Sombraluna"] = {
159673,
},
["Marca de los Roca Negra"] = {
159674,
},
["Aluvión de Escarcha"] = {
159904,
},
["Mapa del tesoro: Cresta Fuego Glacial"] = {
159960,
},
["Flores misteriosas"] = {
160093,
},
["Seguidor: Lokra"] = {
160096,
},
["Invocar trituradora"] = {
265293,
},
["Llamar al enjambre"] = {
1310082,
},
["Invocar equipo de mortero enano"] = {
160178,
},
["Un tratado sobre minería en Draenor"] = {
160315,
},
["Compendio de las hierbas de Draenor"] = {
160319,
},
["Guía de desuello en Draenor"] = {
160321,
},
["Guía de pesca en Draenor"] = {
160326,
},
["Introducción a la cocina en Draenor"] = {
160360,
},
["Susurros enloquecedores"] = {
222046,
},
["Hachapico mecánico"] = {
160403,
162209,
},
["Alma atormentada"] = {
1306916,
},
["Oscuridad creciente"] = {
443760,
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
["Liberar"] = {
340096,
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
["Item - Attacks Proc Multi-Strike"] = {
160819,
},
["Garrison Attack - Debug Event - Begin"] = {
160870,
},
["Garrison Attack - Debug Event - Start Stage 1"] = {
160871,
},
["Garrison - Attack - Attack Cleanup"] = {
160875,
},
["Garrison Attack - Debug Event - Progress - Stage 1 and 2"] = {
160876,
},
["Debug - Garrison - Spellbar - Attack Debug Event"] = {
160878,
},
["Festín de las aguas"] = {
160914,
173979,
},
["Filete de elekk suculento"] = {
160958,
},
["Jamón Roca Negra"] = {
160962,
},
["Talbuk socarrado"] = {
160966,
},
["Bestia fluvial estofada"] = {
160968,
},
["Creps de rylak"] = {
160969,
},
["Salchichas de uñagrieta"] = {
160971,
},
["Escorpión al vapor"] = {
160973,
},
["Devoradora a la parrilla"] = {
160978,
},
["Estofado de esturión"] = {
160979,
},
["Pasteles de coto gordo"] = {
160981,
},
["Calamares ígneos"] = {
160982,
},
["Sopa de vagador"] = {
160983,
},
["Cocido de Talador"] = {
160984,
},
["Barbacoa Roca Negra"] = {
160986,
},
["Estofado escarchado"] = {
160987,
},
["Sorpresa de durmiente"] = {
160989,
},
["Creps de calamares"] = {
160999,
},
["Sopa de Gorgrond"] = {
161000,
},
["Actualizar interacciones"] = {
161006,
},
["Pez sable medialuna pequeño"] = {
161131,
},
["Elixir de claridad"] = {
161135,
},
["Pez sable medialuna"] = {
161225,
},
["Pez sable medialuna enorme"] = {
161226,
},
["Vagador mermaquija pequeño"] = {
161230,
},
["Esturión ciego de lago pequeño"] = {
161231,
},
["Coto gordo pequeño"] = {
161232,
},
["Amonites de fuego pequeño"] = {
161234,
},
["Escorpina pequeña"] = {
161237,
},
["Anguila devoradora abisal pequeña"] = {
161241,
},
["Bagre de Aguasnegras pequeño"] = {
161261,
},
["Bagre de Aguasnegras"] = {
161266,
},
["Anguila devoradora abisal"] = {
161267,
},
["Escorpina"] = {
161269,
},
["Amonites de fuego"] = {
161270,
},
["Esturión ciego de lago"] = {
161272,
},
["Coto gordo"] = {
161273,
},
["Vagador mermaquija"] = {
161274,
},
["Bagre de Aguasnegras enorme"] = {
161275,
},
["Anguila devoradora abisal enorme"] = {
161276,
},
["Escorpina enorme"] = {
161277,
},
["Amonites de fuego enorme"] = {
161279,
},
["Esturión ciego de lago enorme"] = {
161281,
},
["Coto gordo enorme"] = {
161283,
},
["Vagador mermaquija enorme"] = {
161284,
},
["Pistola S.N.U.R.F."] = {
161398,
},
["Cambio"] = {
161399,
},
["Joyatrón 5000"] = {
161414,
162218,
},
["Tubérculo de estrella"] = {
161495,
},
["Cría de pavo real regio"] = {
161643,
},
["Extractor de gas goren"] = {
161775,
},
["Un tratado sobre la inscripción de Draenor"] = {
161789,
},
["Suministros de ingeniería"] = {
161836,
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
["Jabalí glacial mecánico realista"] = {
162135,
162210,
},
["Mecagafas cibergenéticas"] = {
162195,
},
["Mecagafas de visión nocturna"] = {
162196,
},
["Mecagafas de plasma"] = {
162197,
},
["Mecagafas de guardiafilado"] = {
162198,
},
["Trituradora de Rasgacero"] = {
162199,
},
["Kit de parapente goblin"] = {
162204,
},
["Saqueatrón de Findle"] = {
162205,
},
["Sigilador 54"] = {
162207,
},
["Navaja gnómica definitiva"] = {
162208,
},
["Agujero de gusano centrifugador"] = {
162216,
},
["Intercambiador"] = {
162217,
},
["Armadura abrasadora"] = {
334456,
},
["Rompetierra"] = {
375366,
},
["Granada de humo"] = {
162334,
},
["Convertir en recursos de la ciudadela"] = {
162367,
170888,
175836,
176549,
189386,
},
["Perla brillante"] = {
162402,
},
["Tintura transformante"] = {
162403,
},
["Shiny Bauble Buff TEST"] = {
162426,
},
["Fetiche de Samedi"] = {
162495,
},
["Aprender especialización de ciudadela: Envío de pescado"] = {
162527,
},
["Munición incendiaria"] = {
264762,
265099,
},
["Elixir de Sombras sublime"] = {
162565,
},
["Pergamino de Teletransporte en masa"] = {
162568,
164202,
164203,
},
["Amputando"] = {
162618,
},
["Piedra de duelo de prueba de entrenamiento"] = {
162784,
},
["Baraja de Hierro"] = {
162887,
},
["Baraja de Luna"] = {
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
["Insignia de caballero"] = {
162918,
},
["Faltriquera de Sueño"] = {
162920,
},
["Amarradero de tormento"] = {
162979,
},
["Piedra de entrenamiento de duelo de Bestia"] = {
162984,
},
["Tormento de guerra"] = {
163024,
},
["Asaltante sonriente"] = {
163025,
},
["Flagelación"] = {
440334,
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
["Cuero imbuido de cristales"] = {
163191,
},
["Escamas viles"] = {
163193,
},
["Pelaje vil"] = {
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
["Tomando notas"] = {
314224,
},
["Prisma reflectante"] = {
163219,
170731,
},
["Naipe de la Luna Negra de Draenor"] = {
163294,
},
["Encender la pira"] = {
163349,
},
["Abrir la puerta"] = {
163381,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Lentes de enfoque prismático"] = {
163441,
170732,
},
["Bomba de penumbra apestosa"] = {
163522,
},
["Tocar el arpa"] = {
346012,
},
["Item - 2H Weapon Proc Instant Damage"] = {
163721,
},
["Item - 2H Weapon Proc Instant AoE Damage Effect"] = {
163722,
},
["Objeto - Abalorio de proc de invocar guardián"] = {
163727,
},
["Aprender especialización de ciudadela: En busca de cebo"] = {
163738,
},
["Aprender especialización de ciudadela: Morador de cuevas"] = {
163739,
},
["Mordedura fría"] = {
163759,
},
["Guardián Escarchalado"] = {
163764,
},
["Lanzar pez"] = {
163769,
},
["Vendar"] = {
354656,
},
["Teletransporte de agujero de gusano"] = {
250796,
299083,
299084,
324031,
},
["C5"] = {
163879,
},
["Haz titilante"] = {
163909,
},
["Acribillador de llamas QR58"] = {
163949,
},
["Cohete destructor G-14"] = {
164197,
},
["Prole de garráptero"] = {
164212,
},
["Contratar a Ka'la de los Lobo Gélido"] = {
164268,
},
["Contratar a Daleera Dienteluna"] = {
164316,
},
["Crear disfraz Sargerei"] = {
164321,
},
["Comulga con Drek'Thar"] = {
164326,
},
["Disfraz de goren"] = {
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
323934,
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
["Círculo de espinas"] = {
164987,
},
["Colocar efigies ilusorias"] = {
165110,
},
["Traje de goren"] = {
165120,
},
["Talismán Garrasangre"] = {
165185,
},
["Rompepiedra"] = {
405075,
},
["Comulgar con Nobundo"] = {
165306,
},
["Invocar a Rexxar"] = {
460306,
},
["Item - 1H Weapon Proc Instant Damage"] = {
165678,
},
["Aprender especialización de ciudadela: Guardias de mina"] = {
165728,
},
["Runa de voracidad eterna"] = {
165787,
},
["Palo de fuego de maestro de guerra"] = {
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
["Aprender especialización de ciudadela: Vagonetas de minería"] = {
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
["Mapa del tesoro: Cumbres de Arak"] = {
170684,
},
["Elekk de peluche"] = {
166071,
168849,
},
["Colocando baliza"] = {
166074,
},
["Carnicero"] = {
200554,
},
["Mordisco rabioso"] = {
328273,
},
["Piedra de hielo"] = {
166301,
},
["Rondador del Vacío"] = {
408063,
},
["Aprender especialización de ciudadela: Aplastarrocas"] = {
166323,
},
["Ladrón de almas"] = {
166353,
},
["Acceso al poder"] = {
166355,
},
["Bastón de hechizos de fuego de cristal"] = {
166356,
},
["Sangre de ogro"] = {
166357,
},
["Bastón de guerra de filo grabado"] = {
166359,
},
["Escrito de las Sombras"] = {
166363,
},
["Cristal de arma"] = {
166366,
},
["Cristal con inscripciones"] = {
166430,
},
["Cristal volátil"] = {
166432,
},
["Girar carta"] = {
166550,
},
["Equipo de bruñido para armadura de vindicador"] = {
166592,
},
["Invocar bombina"] = {
166717,
},
["Fantasmificador 12000"] = {
166806,
},
["Pelar"] = {
315240,
},
["Demonio interior"] = {
337548,
},
["Llave de grilletes"] = {
167020,
},
["Quemar cadáver de anciano"] = {
169216,
},
["Cenizas de A'kumbo"] = {
167253,
},
["Petroglifo de Lobo Gélido obsidiana"] = {
167262,
},
["Flor generosa de Ba'ruun"] = {
167268,
},
["Susurros de Rai'Vosh"] = {
167273,
},
["Espíritu de Shinri"] = {
174004,
},
["Langostrokomancia"] = {
167326,
},
["Mordisco de Colmillo del Viento"] = {
167329,
},
["Zomstrok"] = {
167336,
},
["Pequeña estrella de hierro"] = {
167362,
},
["Germinador otoñal"] = {
167389,
},
["Germinador de bosques"] = {
167390,
},
["Germinador de algas"] = {
167392,
},
["Germinador Sombranoche"] = {
167394,
},
["Germinador descarado"] = {
167395,
},
["Germinador solar"] = {
167397,
},
["Como un árbol"] = {
167399,
},
["Cavando"] = {
259523,
},
["Veneno atroz"] = {
167569,
},
["Trampa de hierro"] = {
180609,
},
["Chivo espectral"] = {
167731,
},
["Hipnotizar alimaña"] = {
167839,
},
["Gemido de Murmullo"] = {
167865,
},
["Investigación: Tinta de guerra"] = {
167948,
},
["Filo dentado"] = {
344311,
},
["Cerveza deliciosa"] = {
167982,
},
["Excavación"] = {
455799,
},
["Delicado montaje de Didi"] = {
168121,
169078,
},
["¡A la carga!"] = {
1259633,
},
["Nivel de conjunto"] = {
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
["Cohete guiado \"Diana\" XD-57"] = {
168207,
378089,
},
["Rayo descombobulador conservado"] = {
168224,
},
["Invocar máquina voladora de bolsillo desechable"] = {
168232,
170407,
},
["Fuelle elemental"] = {
184919,
},
["Crear abalorio"] = {
168339,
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
["Sistema de reparto personal \"Aterracielos\""] = {
168343,
},
["Micromochila cohete GG-117"] = {
168362,
378090,
},
["Pez atrapado"] = {
1239108,
},
["Robogallo"] = {
168407,
},
["Explorador"] = {
374678,
},
["Bruto"] = {
177004,
},
["Cebo de aguijonero de espinas gélidas"] = {
168448,
},
["Torretas centinela"] = {
168551,
},
["Guantelete de fuerza neumática"] = {
168555,
168653,
},
["Contratar a Ulna Trilladora"] = {
168643,
},
["Contratar a Bruma Rocapresta"] = {
168645,
},
["Varita de burbujas"] = {
168657,
},
["Cría de pisallanuras"] = {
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
["Crear objeto para el cuello"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
240419,
242861,
252894,
254784,
},
["Crear objeto para las piernas"] = {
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
469457,
},
["Crear objeto para el pecho"] = {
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
240412,
242856,
252891,
254641,
254642,
254645,
254775,
},
["Roobygalleta"] = {
168697,
},
["Trigger Conversation"] = {
294854,
},
["Sigilo de Atracción letal"] = {
168793,
},
["Escrito sobre Traslación"] = {
168795,
},
["Libro sobre Forma de vuelo"] = {
168796,
},
["Pergamino de Toque de fatalidad"] = {
168797,
},
["Manual del ladrón"] = {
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
["Tratado del carcelero"] = {
168802,
},
["Códice de Ascensión"] = {
168803,
},
["Paño de tejido de maleficio"] = {
168835,
},
["Bordado de tejido de maleficio"] = {
168836,
168864,
},
["Manto de tejido de maleficio"] = {
168837,
},
["Capucha de tejido de maleficio"] = {
168838,
},
["Leotardos de tejido de maleficio"] = {
168839,
},
["Guantes de tejido de maleficio"] = {
168840,
},
["Toga de tejido de maleficio"] = {
168841,
},
["Brazales de tejido de maleficio"] = {
168842,
},
["Zapatillas de tejido de maleficio"] = {
168843,
},
["Cinturón de tejido de maleficio"] = {
168844,
},
["Capa de tejido de maleficio poderosa"] = {
168845,
},
["Capa de tejido de maleficio liviana"] = {
168846,
},
["Capa de tejido de maleficio luminosa"] = {
168847,
},
["Bolsa de tejido de maleficio"] = {
168848,
},
["Alfombra deslizante"] = {
168850,
169952,
},
["Alfombra voladora en miniatura"] = {
168851,
},
["Capucha suntuosa"] = {
168852,
},
["Togas suntuosas"] = {
168853,
},
["Leotardos suntuosos"] = {
168854,
},
["Esencia de tejido de maleficio"] = {
168855,
},
["Cebo de pinza de Caparaluna"] = {
168868,
},
["Cachorro de león marino"] = {
168977,
},
["Prototipo de chopper de mekigeniero"] = {
169029,
},
["Prototipo de meca-jarly"] = {
169037,
},
["Clavituerca Grasenlace"] = {
169076,
},
["Partes de amortiguador"] = {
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
["Golpe venenoso"] = {
259006,
},
["Prole Miramuerte"] = {
169220,
},
["Marcar botas de Tanaan"] = {
169254,
},
["Marcar anillo de Tanaan"] = {
169255,
},
["Marcar manos de Tanaan"] = {
169256,
},
["Marcar muñecas de Tanaan"] = {
169257,
},
["Rescatar armadura"] = {
169335,
},
["Serenata melódica pura"] = {
169356,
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
["Carta estelar"] = {
177938,
},
["Mochila cohete goblin"] = {
169489,
},
["Imbuir tela"] = {
169508,
170566,
},
["Interrumpir encantamiento de Escarcha"] = {
169515,
},
["Microdefensor draénico"] = {
169666,
},
["Elekk guisado entero"] = {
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
["Desbloquear cofre de suministros de la Alianza"] = {
169760,
},
["Desbloquear cofre de suministros de la Horda"] = {
169761,
},
["Herrería de Draenor"] = {
169923,
},
["Sastrería de Draenor"] = {
169924,
},
["Joyería de Draenor"] = {
169926,
},
["Interrumpir objetivo del encantamiento temporal"] = {
169973,
},
["Visión de la Sombras"] = {
170183,
},
["Trozo de elemental"] = {
170221,
},
["Hoggito"] = {
170267,
},
["Chispita de odio"] = {
170268,
},
["Engendro abisal, reaparición de engendro abisal"] = {
170269,
},
["Ikky"] = {
170270,
},
["Alevín celestial"] = {
170271,
},
["Achicoria del terror"] = {
170272,
},
["Hidrita"] = {
170273,
},
["Cachorro fantasmal de lobo gélido"] = {
170274,
},
["Ojo de observación"] = {
170275,
},
["Alma de la forja"] = {
170276,
177169,
},
["Hijo de Sethe"] = {
170277,
},
["Sirviente de Demidos"] = {
170278,
},
["Terror de charco"] = {
170279,
},
["Comemenas"] = {
170280,
},
["Cachorro de lobo gélido"] = {
170281,
},
["Machacapiedras"] = {
170282,
},
["Prole de Vigilavelo"] = {
170283,
},
["Cazafrutas"] = {
170285,
},
["Avispa ósea"] = {
170286,
},
["Cría de bestia fluvial albina"] = {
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
["Cielo-Bo"] = {
170292,
},
["Crear transistor"] = {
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
["Cohete mensajero personal"] = {
170406,
},
["Apariencia de asesinárbol"] = {
170425,
},
["Crear fragmento luminoso"] = {
170440,
},
["Crear cristal temporal"] = {
170443,
},
["Flauta dulce de LeBlanc"] = {
170453,
178408,
},
["Combinar runas elementales"] = {
170470,
},
["Vinculado al honor"] = {
170493,
},
["Fusta presta"] = {
170495,
},
["Gafas de rayos X endebles"] = {
170522,
},
["Marcar objetivo"] = {
170526,
466882,
},
["Poción espiral de Ashran"] = {
170530,
},
["Suero maravilloso de Krixel"] = {
170554,
},
["Bengala de Penny"] = {
170555,
},
["Bengala S.O.S."] = {
226748,
},
["Invocar peones/maestro leñador"] = {
170612,
},
["Gloria de Señor del Trueno"] = {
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
["Romperse en pedazos"] = {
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
["Colgante de taladita resplandeciente"] = {
170716,
},
["Colgante de taladita cambiante"] = {
170717,
},
["Colgante de taladita susurrante"] = {
170718,
},
["Taladita de golpe crítico"] = {
170719,
},
["Taladita de celeridad"] = {
170720,
},
["Taladita de maestría"] = {
170721,
},
["Taladita de versatilidad"] = {
170723,
},
["Taladita de aguante"] = {
170724,
},
["Taladita de golpe crítico superior"] = {
170725,
},
["Taladita de celeridad superior"] = {
170726,
},
["Taladita de maestría superior"] = {
170727,
},
["Taladita de versatilidad superior"] = {
170729,
},
["Taladita de aguante superior"] = {
170730,
},
["Disfraz de reptador de magma"] = {
170755,
},
["Syd el Calamar"] = {
170774,
},
["Anillo de promesas rotas"] = {
170788,
},
["Paranoia de Zorkra"] = {
170830,
},
["Aliento de Talador"] = {
170833,
},
["Ilusión de reptador de magma"] = {
170839,
},
["Alas llameantes"] = {
170869,
},
["Pirograsa"] = {
170876,
},
["Sedal de la suerte de Rook"] = {
170886,
},
["Piedra de hechicero de Ango'rosh"] = {
170895,
},
["Alimentos y bebidas"] = {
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
["Comida de Talador sabrosa"] = {
170908,
},
["Todo envuelto"] = {
170932,
},
["Veneno de Talador"] = {
170935,
},
["Sorbito de sablerón"] = {
170937,
},
["Vivacidad"] = {
454857,
455391,
463611,
},
["Sacar carta"] = {
170978,
},
["Fuegos artificiales serpentinos"] = {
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
["Acribillador faldero"] = {
171182,
},
["Ramo de primavera místico"] = {
171222,
},
["Pergamino de narración de historias"] = {
171234,
},
["Pergamino de invisibilidad"] = {
171245,
},
["Pergamino de portal a la ciudad"] = {
171247,
259731,
278212,
1263901,
},
["Pergamino de protección"] = {
171249,
},
["Pergamino de velocidad"] = {
171250,
},
["Piedra de hogar de la ciudadela"] = {
171253,
},
["Yelmo de travesía"] = {
171260,
},
["Togas de travesía"] = {
171261,
},
["Pantalones de travesía"] = {
171262,
},
["Yelmo de viaje"] = {
171263,
},
["Guerrera de viaje"] = {
171264,
},
["Leotardos de viaje"] = {
171265,
},
["Kit de reforma de cuero"] = {
171266,
173362,
},
["Capa bruñida poderosa"] = {
171267,
},
["Capa bruñida ligera"] = {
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
["Jubón flexible"] = {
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
["Guardahombros de caminante"] = {
171278,
},
["Yelmo de caminante"] = {
171279,
},
["Leotardos de caminante"] = {
171280,
},
["Guantes de caminante"] = {
171281,
},
["Guerrera de caminante"] = {
171282,
},
["Brazales de caminante"] = {
171283,
},
["Botas de caminante"] = {
171284,
},
["Cinturón de caminante"] = {
171285,
},
["Esencia bruñida"] = {
171286,
},
["Bolsa de cuero bruñida"] = {
171288,
},
["Bolsa de minería bruñida"] = {
171289,
},
["Bolsa de inscripción bruñida"] = {
171290,
},
["Arnés para montar"] = {
171291,
},
["Senda de magma"] = {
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
["Gronnito Zancornada"] = {
171436,
},
["Traje de \"Alquimista loco\""] = {
171470,
},
["Traje de \"Pequeña estrella\""] = {
171479,
},
["Pollo de matorral"] = {
171500,
},
["6.0 Pet Battles - Pet Supplies"] = {
171513,
178508,
},
["Piedra de entrenamiento de duelo de Agua"] = {
171515,
},
["Piedra de entrenamiento de duelo de Dragonante"] = {
171516,
},
["Piedra de entrenamiento de duelo de Humanoide"] = {
171517,
},
["Piedra de entrenamiento de duelo de Volador"] = {
171518,
},
["Piedra de entrenamiento de duelo de No-muerto"] = {
171519,
},
["Piedra de entrenamiento de duelo de Alimaña"] = {
171520,
},
["Piedra de entrenamiento de duelo de Magia"] = {
171521,
},
["Piedra de entrenamiento de duelo de Elemental"] = {
171522,
},
["Piedra de entrenamiento de duelo de Máquina"] = {
171523,
},
["Piedra de entrenamiento de duelo impecable"] = {
171525,
},
["Fogata acogedora"] = {
171549,
},
["Reptacenizas llameante"] = {
171552,
},
["Defensor ardiente"] = {
171554,
},
["Espíritu de venganza"] = {
171567,
},
["Trampa de púas con resorte"] = {
171571,
},
["Espíritu de tristeza"] = {
171573,
},
["Espíritu de paz"] = {
171574,
},
["Espíritu de ansiedad"] = {
171575,
},
["Desensamblaje rápido"] = {
171604,
},
["Rayo de amor"] = {
171607,
},
["Fuegos artificiales preciosos"] = {
171615,
},
["Pisaprecipicios Pielseca"] = {
171616,
},
["Uñagélida adiestrado"] = {
171617,
},
["Pielcuero anciano"] = {
171618,
},
["Uñagélida de la tundra"] = {
171619,
},
["Macho Pezuña de Sangre"] = {
171620,
},
["Destructor uñaférrea"] = {
171621,
},
["Pisallanuras jaspeado"] = {
171622,
},
["Pisallanuras adiestrado"] = {
171623,
},
["Colmiperla Pielsombra"] = {
171624,
},
["Pielroca polvoriento"] = {
171625,
},
["Colmihierro blindado"] = {
171626,
},
["Jabaguerrero de acero negro"] = {
171627,
},
["Jabaguerrero rocamuela"] = {
171628,
},
["Jabalí glacial acorazado"] = {
171629,
},
["Picovaja blindado"] = {
171630,
},
["Jabaguerrero Llanuragélida"] = {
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
["Gran Colmillogrís"] = {
171636,
},
["Rocamuela adiestrado"] = {
171637,
},
["Vagorrío adiestrado"] = {
171638,
},
["Yelmo humeante"] = {
171691,
},
["Coraza humeante"] = {
171692,
},
["Grebas humeantes"] = {
171693,
},
["Gran hacha de acero forjado"] = {
171694,
},
["Sable de acero forjado"] = {
171695,
},
["Daga de acero forjado"] = {
171696,
},
["Martillo de acero forjado"] = {
171697,
},
["Escudo de acero forjado"] = {
171698,
},
["Moledora de veracero"] = {
171699,
173347,
},
["Espaldares de veracero"] = {
171700,
},
["Yelmo de veracero"] = {
171701,
},
["Grebas de veracero"] = {
171702,
},
["Guanteletes de veracero"] = {
171703,
},
["Coraza de veracero"] = {
171704,
},
["Guardabrazos de veracero"] = {
171705,
},
["Botas de veracero"] = {
171706,
},
["Guardarrenes de veracero"] = {
171707,
},
["Esencia de veracero"] = {
171708,
},
["Esencia de acero forjado"] = {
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
["Cebo de ganchomóvil de Nat"] = {
171740,
},
["Ritual del Vacío"] = {
318286,
318479,
318480,
1227314,
},
["Elemental de cerveza negra"] = {
171758,
},
["Parrilla de salchichas al vapor"] = {
171760,
},
["Estandarte de la Fiesta de la Cerveza"] = {
171761,
},
["Leer"] = {
172694,
278436,
343890,
359657,
359658,
359706,
366983,
},
["Cañón Blixthraz"] = {
171772,
},
["Cojín de piñas"] = {
171775,
},
["Cojín verde con flecos"] = {
171776,
},
["Cojín de cebra"] = {
171779,
},
["Cojín de safari"] = {
171780,
},
["Mando de machacador triturador"] = {
171782,
},
["Positivo"] = {
171804,
},
["Bestia fluvial de zafiro"] = {
171824,
},
["Vagorrío Pellejomusgo"] = {
171825,
},
["Bestia fluvial Lomobarro"] = {
171826,
},
["Infernal de Fuego Infernal"] = {
171827,
},
["Halcón saeta del sol"] = {
171828,
},
["Destrero Sombracrín"] = {
171829,
},
["Brizancada presto"] = {
171830,
},
["Pelliplata adiestrado"] = {
171831,
},
["Semental Brizancada"] = {
171832,
},
["Rumiaespina pálido"] = {
171833,
},
["Carnero de guerra sañoso"] = {
171834,
},
["Raptor de guerra sañoso"] = {
171835,
},
["Garn Fauceacero"] = {
171836,
},
["Dientefasto Grito de Guerra"] = {
171837,
},
["Lobo gélido acorazado"] = {
171838,
},
["Lobo de guerra Ladohierro"] = {
171839,
},
["Infernal Llama Fría"] = {
171840,
},
["Gruñidor adiestrado"] = {
171841,
},
["Lobo gélido presto"] = {
171842,
},
["Lobo temible humeante"] = {
171843,
},
["Lobo temible Melenapolvo"] = {
171844,
},
["Mutiladora de señor de la guerra"] = {
171845,
},
["Apisonadora de campeón"] = {
171846,
},
["Destrero Cenizacrín"] = {
171847,
},
["Yeti de guerra de contendiente"] = {
171848,
},
["Gronnito Pelisol"] = {
171849,
},
["Merodeador de Llothien"] = {
171850,
},
["Garn Sombraullido"] = {
171851,
},
["El Sol"] = {
171891,
},
["Gato birmano maldito"] = {
171912,
},
["Cachivache el Difunto"] = {
171915,
},
["Traje de \"Guau-Saron\""] = {
171930,
},
["Aprender los planos"] = {
171936,
},
["Terminar edificios"] = {
171942,
},
["Disfraz exquisito del Rey Exánime"] = {
171958,
},
["Traje de babosa"] = {
172004,
},
["Traje de necrófago"] = {
172006,
},
["Traje de abominación"] = {
172009,
},
["Traje de geist"] = {
172017,
},
["Tósigo de colaguijón"] = {
172023,
},
["Traje de araña"] = {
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
["Demonio nocturno"] = {
172052,
},
["Lechuza de las nieves"] = {
172053,
},
["Bocarda Bum"] = {
172074,
},
["Pico de minero de peón"] = {
172100,
},
["Activar a Ziri'ak"] = {
172102,
},
["Agarre suave de Pétalo Sanguino"] = {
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
["Ciclón furioso"] = {
184920,
},
["Pepe"] = {
181943,
242014,
},
["Contraveneno Aguasnegras"] = {
172368,
172541,
},
["Aceite de amonites de fuego"] = {
172376,
172542,
},
["Manual: Esfumarse"] = {
172399,
},
["Imbuido de Vacío"] = {
220335,
},
["Montar tienda"] = {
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
["Pergamino de reabastecimiento"] = {
172548,
},
["Infestación subversiva"] = {
172609,
},
["Varita de la muerte"] = {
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
["Encender fogata"] = {
172809,
},
["Reliquia de Rukhmar"] = {
172929,
},
["Engendro de lantícora"] = {
172998,
},
["¡Abejas! ¡ABEJAS! ¡ABEJAAAAAAAAAS!"] = {
173102,
},
["Tormenta de Escarcha"] = {
173120,
363535,
364544,
},
["ARGH"] = {
173125,
},
["Temblores resonantes"] = {
278709,
},
["Kill Credit to Player Only"] = {
345526,
},
["Escudo protectrónico"] = {
173260,
173309,
},
["¡Zap!"] = {
456414,
},
["Cohete mecaexplosivo"] = {
173266,
173308,
},
["Buscacorazones de Hemet"] = {
173287,
173289,
},
["Marca de Foso Sangrante"] = {
173323,
},
["Remodelador de veracero"] = {
173353,
173355,
},
["Bomba de hielo"] = {
173357,
214584,
},
["Ogro escalofriante"] = {
173359,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Balón pequeño"] = {
173416,
},
["Subir de nivel"] = {
173490,
},
["Broche del comandante de vigilancia Branson"] = {
173520,
},
["Espora de Zangar"] = {
173532,
},
["Espora carmesí"] = {
173542,
},
["Espora de Umbropantano"] = {
173543,
},
["Espora marina"] = {
173544,
},
["Espora brillante"] = {
173547,
},
["Confalón de batalla aterrador"] = {
173703,
175087,
},
["Ilusión: Agilidad"] = {
173716,
},
["Ilusión: Maestro de batalla"] = {
173717,
},
["Ilusión: Rabiar"] = {
173718,
},
["Ilusión: Poder con hechizos superior"] = {
173719,
},
["Ilusión: Cruzado"] = {
173720,
},
["Ilusión: Fuerza elemental"] = {
173721,
},
["Ilusión: Verdugo"] = {
173722,
217253,
},
["Ilusión: Arma ígnea"] = {
173723,
},
["Ilusión: Oculto"] = {
173724,
},
["Ilusión: Derrumblo"] = {
173725,
},
["Ilusión: Robo de vida"] = {
173726,
},
["Ilusión: Mangosta"] = {
173727,
217255,
},
["Ilusión: Envenenado"] = {
173728,
217768,
},
["Ilusión: Torrente de poder"] = {
173729,
217263,
},
["Ilusión: Oleada de hechizos"] = {
173730,
},
["Ilusión: Golpear"] = {
173731,
},
["Ilusión: Profano"] = {
173732,
},
["Tonel de veneno"] = {
173793,
},
["ROLKOR APLASTA"] = {
173835,
},
["Libro de planos de la ciudadela"] = {
173838,
},
["Filo Ardiente"] = {
189363,
},
["Petrificar criatura"] = {
173893,
},
["Espíritu de Bashiok"] = {
173895,
},
["Kit de cervecero ogro"] = {
173910,
},
["Machacalúpagus"] = {
173914,
},
["Disfraz de pirata de la Horda de Hierro"] = {
173956,
},
["Llamada de la Madre de Lobos"] = {
173982,
},
["Poción de visión pálida"] = {
174018,
},
["Traición resonante"] = {
174021,
},
["Ofrenda a la Madre cuervo"] = {
174031,
},
["Invocar gruñidor en prácticas"] = {
174216,
},
["Invocar uñagélida en prácticas"] = {
174218,
},
["Invocar pisallanuras en prácticas"] = {
174219,
},
["Invocar vagorrío en prácticas"] = {
174220,
},
["Invocar rocamuela en prácticas"] = {
174221,
},
["Invocar pelliplata en prácticas"] = {
174222,
},
["Volver a entrenar a seguidor"] = {
174254,
},
["Tirador"] = {
272935,
},
["Combinar módulo de cristal arcano"] = {
174418,
},
["Gusano supremo"] = {
174471,
},
["Combinar módulo de control de subastas"] = {
174513,
},
["Combinar módulo de idioma universal"] = {
174515,
},
["Combinar módulo superrefrigerante"] = {
174521,
},
["Combinar módulo de potencia cíclica"] = {
174522,
},
["¡Genial!"] = {
174524,
},
["Amargador"] = {
174528,
},
["Hueva de pescado"] = {
174551,
},
["Despertar comerciante"] = {
174569,
},
["Cuerno perdido de Nesingwary"] = {
174650,
},
["Pergamino para invocar a Yu'lon, el Dragón de Jade"] = {
174662,
},
["Chili de la Legión"] = {
174707,
},
["Cuerno de señalización"] = {
174760,
},
["Aprender a bailar"] = {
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
["¡Ventaja!"] = {
174914,
},
["Ilusión: Drenaje de sangre"] = {
174979,
217262,
},
["Frasco de prueba"] = {
175021,
},
["Reclamando"] = {
303591,
},
["Mamporro"] = {
446024,
},
["Ilusión: Espíritu de jade"] = {
175070,
217266,
},
["Ilusión: Estigma de Escarcha"] = {
175071,
217448,
},
["Ilusión: Lengua de Fuego"] = {
175072,
217447,
},
["Ilusión: Viento furioso"] = {
175074,
217450,
},
["Ilusión: Vida terrestre"] = {
175076,
217446,
},
["Ilusión: Muerdepiedras"] = {
175078,
217449,
},
["Ilusión: Aliviar"] = {
175085,
217264,
},
["Ilusión: Canto del río"] = {
175086,
},
["Ilusión: Llamas de Ragnaros"] = {
217451,
},
["Festín salvaje"] = {
175215,
},
["Atracción de Nat"] = {
175369,
},
["Aumento recio"] = {
175439,
},
["Hiperaumento"] = {
175456,
},
["Aumento de enfoque"] = {
175457,
},
["Carta de Hearthstone firmada"] = {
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
["Confalón de batalla inspirador"] = {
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
["Viaje salvaje de Tenacitas"] = {
175754,
},
["Sonido de tic-tac"] = {
175759,
},
["Ídolo arakkoa"] = {
175761,
},
["Notas de cartógrafo de Draenor"] = {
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
["Poción de acción viva draénica"] = {
175817,
},
["Ira pura"] = {
175821,
},
["Caminar sobre el agua draénico"] = {
175841,
},
["Robasangre"] = {
175877,
},
["Secretos de la alquimia de Draenor"] = {
175880,
},
["Adquirir mapa del tesoro: Cresta Fuego Glacial"] = {
175887,
},
["Adquirir mapa del tesoro: Valle Sombraluna"] = {
175894,
},
["Adquirir mapa del tesoro: Gorgrond"] = {
175895,
},
["Adquirir mapa del tesoro: Talador"] = {
175896,
},
["Adquirir mapa del tesoro: Cumbres de Arak"] = {
175897,
},
["Adquirir mapa del tesoro: Nagrand"] = {
175898,
},
["Silbato del capitán"] = {
175914,
},
["Colmillos venenosos"] = {
274590,
},
["Libro sobre Renacer"] = {
176021,
},
["Café del minero"] = {
176049,
},
["Brebaje exquisito de Grob"] = {
176057,
},
["Secretos de sastrería de Draenor"] = {
176058,
},
["Manía desatada"] = {
176059,
},
["Pico de minero conservado"] = {
176061,
},
["Esporas siniestras"] = {
176064,
},
["Secretos de joyería de Draenor"] = {
176087,
},
["Secretos de peletería de Draenor"] = {
176089,
},
["Secretos de herrería de Draenor"] = {
176090,
},
["Poción de agilidad draénica de camorrista"] = {
176107,
},
["Poción de intelecto draénica de camorrista"] = {
176108,
},
["Poción de fuerza draénica de camorrista"] = {
176109,
},
["Tónico sanador de camorrista"] = {
176114,
230038,
},
["Pavo real del Vergel Eterno"] = {
176137,
},
["Compañero de centinela"] = {
176140,
},
["Susurros de locura"] = {
176151,
},
["Invocar clamavacío"] = {
176166,
},
["Aura de desaparición de clamavacío"] = {
176168,
},
["Espíritu heroico de Gamon"] = {
176179,
},
["Duplicar Molino"] = {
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
["Tiene un elixir Foggy Noggin"] = {
176372,
},
["Beber cerveza Foggy Noggin"] = {
176378,
},
["[DND]Mejorar anillo"] = {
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
["La famosa cera de Moroes"] = {
176438,
},
["Lanzar manzana"] = {
176457,
},
["Perseverancia insensata de Kyb"] = {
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
1276358,
},
["Desde las sombras"] = {
184918,
},
["Asalto aplastante"] = {
278751,
},
["Toque de los naaru"] = {
176594,
},
["Tótem de furia de fuego"] = {
176595,
},
["Calavera de diversión feliz"] = {
176665,
},
["Tótem de cosquillas"] = {
176669,
},
["Inhalación de alma"] = {
176681,
},
["Invoca un cristal de defensa de Shattrath"] = {
176706,
},
["Torbellino negro"] = {
176750,
},
["Rodador de \"troncos\" goren"] = {
176759,
},
["Estrella de hierro rodadora"] = {
176762,
},
["Regreso arriesgado"] = {
176766,
},
["Salvador de almas"] = {
176785,
},
["Terror tensor"] = {
176873,
},
["Visión de los cíclopes"] = {
176876,
},
["Bum bum"] = {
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
["Vial de toxinas turbulento"] = {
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
["Carta de Hearthstone dorada: lord Jaraxxus"] = {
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
["Bandera de la victoria del Señor de la guerra"] = {
176897,
},
["Gnomobulación"] = {
176898,
},
["Estandarte del gladiador"] = {
176899,
176900,
},
["Objeto - Proc de ataques multigolpe [Locura de Chispobang]"] = {
176904,
},
["Bomba de purpurina superpegajosa"] = {
176905,
},
["Objeto - Proc de ataques de fuerza [Broche de Bajheric]"] = {
176913,
},
["Objeto - Proc de ataques de celeridad [Hibisco espinoso de brote perpetuo]"] = {
176915,
},
["Objeto - Proc de ataques de agilidad [Puzle perpetuo de Pajeet-Nov]"] = {
176918,
},
["Objeto - Proc de ataques de armadura [Estatua de elekk bronceada]"] = {
176930,
},
["Objeto - Proc de ataques multigolpe [Colmillo formidable]"] = {
176936,
},
["Objeto - Proc de ataques de celeridad [Reliquia de sangre formidable]"] = {
176938,
},
["Objeto - Proc de ataques de maestría [Tarro de fatalidad formidable]"] = {
176940,
},
["Objeto - Proc de ataques de maestría [Orbe de putrescencia formidable]"] = {
176942,
},
["Objeto - Proc de ataques de celeridad [Incensario de fe formidable]"] = {
176944,
},
["Delvar Puño de Hierro"] = {
176948,
},
["Rangari Kaalya"] = {
176949,
},
["Rangari Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Artificiero Romuul"] = {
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
["Filarca el Perenne"] = {
176966,
},
["Aknor Portacero"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blook"] = {
176970,
},
["Molino Tormenta de Maná"] = {
176971,
},
["Lantresor del Filo"] = {
176972,
},
["Oromelena"] = {
176973,
},
["Abu'gar"] = {
176975,
},
["Objeto - Proc de ataques de versatilidad [Fragmento de la montaña]"] = {
176976,
},
["Croman"] = {
176977,
},
["Objeto - Proc de ataques multigolpe [Champiñón viviente inmaculado]"] = {
176979,
},
["Objeto - Proc de ataques de celeridad [Corazón de la Furia]"] = {
176981,
},
["Objeto - Proc de ataques de golpe crítico [Ídolo Corazón de Piedra]"] = {
176983,
},
["Kimzee Silbapellizco"] = {
176985,
},
["Kurekk"] = {
176986,
},
["Objeto - Proc de ataques multigolpe [Medallón Déspota Corazón Negro]"] = {
176987,
},
["Sacerdote de la garra Ishaal"] = {
176988,
},
["Ziri'ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Regocibot 8000"] = {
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
["Penny Collejas"] = {
177002,
},
["Glirin"] = {
177003,
},
["Luchador de foso Vaandaam"] = {
177005,
},
["Espíritu de Xuk el Osudo"] = {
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
["Profesora Explotavil"] = {
177010,
},
["Buscalba Rukaryx"] = {
177011,
},
["Riehuesos"] = {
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
["Magistrix Serena"] = {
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
["Acechagronns Rokash"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka'la"] = {
177025,
},
["Olin Piel Parda"] = {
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
["Objeto - Proc de ataques de celeridad [Trofeo de espinazo de dragón carnoso]"] = {
177036,
},
["Objeto - Proc de ataques multigolpe [Destino equilibrado]"] = {
177039,
},
["Objeto - Proc de ataques de golpe crítico [Corazón palpitante de Tectus]"] = {
177041,
},
["Secretos de encantamiento de Draenor"] = {
177043,
},
["Objeto - Proc de ataques de maestría [Espíritus que gritan]"] = {
177044,
},
["Secretos de inscripción de Draenor"] = {
177045,
},
["Objeto - Proc de ataques de golpe crítico [Alma aullante]"] = {
177047,
},
["Objeto - Proc de ataques de celeridad [Inestabilidad]"] = {
177052,
},
["Secretos de ingeniería de Draenor"] = {
177054,
},
["Objeto - Proc de ataques de armadura [Ojo contemplador]"] = {
177055,
},
["Objeto - Proc de ataques de maestría [Horno de Fundición]"] = {
177057,
},
["Objeto - Proc de ataques de espíritu [Cruje cruje]"] = {
177062,
},
["Objeto - Proc de ataques multigolpe [Escudo elemental]"] = {
177064,
},
["Detonando"] = {
189134,
},
["Objeto - Proc de multigolpe"] = {
177085,
177098,
},
["Remedio salvaje"] = {
177154,
},
["Objeto - Proc de ataques Incandescencia del archimago"] = {
177163,
},
["Objeto - Proc de ataques Incandescencia superior del archimago"] = {
177171,
},
["Técnica de espada"] = {
177189,
},
["Morketh Aullaespada"] = {
177190,
},
["Miall"] = {
177191,
},
["Medallón del defensor Sha'tari"] = {
177192,
},
["Senda del Vacío"] = {
177206,
},
["Camuflaje botani"] = {
177207,
},
["Cría de quimera albina"] = {
177212,
},
["Camino de las llamas"] = {
177214,
},
["Cría de kaliri"] = {
177215,
},
["Vaca pigmea"] = {
177216,
},
["Sacudidor"] = {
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
["Escarchín juguetón"] = {
177222,
},
["Angula golpe serpenteante"] = {
177223,
},
["Piedrafín risueño"] = {
177224,
},
["Llama sonriente"] = {
177225,
},
["Coleguita cardozarza"] = {
177226,
},
["Kaliri de fuego solar"] = {
177227,
},
["Escórpido Muertaguijón"] = {
177228,
},
["Coleóptero Valvarena"] = {
177229,
},
["Cachorro de yesca"] = {
177230,
},
["Golpenudillo artificial"] = {
177231,
},
["Argi"] = {
177232,
},
["Trompitas"] = {
177233,
},
["Grommloc"] = {
177234,
},
["Pezuñarrisco joven"] = {
177235,
},
["Arañita Telaígnea"] = {
177236,
},
["Reptador de arena conchabrillo"] = {
177237,
},
["Dragón óseo"] = {
177238,
},
["Tintoso"] = {
177239,
},
["Pulpito"] = {
177240,
},
["Soro"] = {
177241,
},
["Barnaby"] = {
177242,
},
["Capitán Eminencia"] = {
177243,
},
["Escurridizo"] = {
177244,
447900,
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
["Zapatos de instrucción"] = {
177250,
},
["Ruedas de instrucción"] = {
177257,
},
["Cabeza de ogro gigantesca"] = {
177258,
},
["Ácido horrible"] = {
177260,
},
["Redirección mágica"] = {
177261,
},
["Cercenaalmas"] = {
177262,
},
["Tejiendo almas"] = {
177263,
},
["Agilidad arakkoa"] = {
177265,
},
["Puñalada mejorada"] = {
177266,
},
["Proclamación heroica"] = {
177267,
},
["Tiro real"] = {
177269,
},
["Vergel Eterno"] = {
177270,
},
["Rajamiembros"] = {
177271,
},
["Defensa titánica"] = {
177272,
},
["Arrojar daga"] = {
177273,
},
["Usar efigie"] = {
177301,
},
["Crear efigie"] = {
177302,
},
["Zumo de baya de las sombras"] = {
177304,
},
["Linterna del Vacío"] = {
177305,
},
["Cañón antialimañas"] = {
177309,
},
["Gatillo de verahierro"] = {
177363,
},
["Claridad repentina"] = {
177594,
},
["Salto \"con suerte\""] = {
177597,
},
["Disfraz de guerrero Kor'kron"] = {
177655,
},
["Bandera de victoria"] = {
177739,
177759,
},
["Insignia de la Lanza de Vol'jin"] = {
177780,
},
["Insignia de la Vanguardia de Wrynn"] = {
177781,
},
["Abriendo la puerta oxidada de la cámara"] = {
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
["Piernas de hierro"] = {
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
["Sobrehombros de hierro"] = {
178213,
178220,
178223,
178230,
},
["Hacha de acero forjado"] = {
178243,
},
["Égida de acero forjado"] = {
178245,
},
["Tarot embrujado"] = {
178248,
},
["Mezcla de espíritus"] = {
178251,
178252,
178253,
178254,
},
["Ilusión: Tiranía gloriosa"] = {
217454,
},
["Ilusión: Victoria primigenia"] = {
217455,
},
["What Must Be Done: Collect Remains Item Pickup Kill Credit"] = {
178397,
},
["Caldo de asado de yak templado"] = {
178398,
},
["Invocar a la Camarera"] = {
178422,
286577,
},
["Crear mejora de armadura"] = {
178444,
212000,
240860,
},
["Crear mejora de arma"] = {
178445,
},
["Energía abisal"] = {
224153,
},
["Mejorar seguidor"] = {
178473,
},
["Condumio de luchador"] = {
193399,
201514,
201541,
201561,
},
["Guía: Puntería"] = {
178545,
},
["Cristal de congelación encantado"] = {
178651,
},
["Cristal de reabastecimiento encantado"] = {
178653,
},
["Vial de presteza duradero"] = {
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
["Togas de la Academia de Nar'thalas"] = {
179186,
},
["Sombrero de la Academia de Nar'thalas"] = {
179187,
},
["Varita de la Academia de Nar'thalas"] = {
179188,
},
["Libro de la Academia de Nar'thalas"] = {
179189,
},
["\"Nitrocombustible\" de Silbapellizco"] = {
179198,
},
["Invocar chófer"] = {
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
["Garfavacua de la Estrella Oscura"] = {
179478,
},
["Sellar la falla"] = {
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
["Grotesco"] = {
179811,
},
["Abisalius"] = {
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
["Putrinfecto"] = {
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
["Sirviente desdichado"] = {
179840,
},
["C'uco"] = {
179841,
},
["Cancel Backup Aura"] = {
179856,
},
["Mirada de la Luna Negra"] = {
179869,
},
["Pluma arakkoa dos veces maldita"] = {
179872,
},
["Observador de la Luna Negra"] = {
179873,
},
["Arrojar anillos"] = {
179880,
},
["Mando de tonque triturador"] = {
179892,
},
["Abuela Geyah"] = {
179922,
},
["Kal'gor el Honorable"] = {
179923,
},
["Bruma Rocapresta"] = {
179925,
},
["Señal llamativa"] = {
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
["Cañón de la Luna Negra"] = {
179971,
},
["Pluma de Rukhmar tocada por el sol"] = {
180420,
},
["Memoria sagrada de Rukhmar"] = {
180441,
},
["Reanimando"] = {
426874,
},
["Enviar evento"] = {
222304,
222429,
222435,
225475,
225483,
225490,
228544,
234832,
},
["Sable de runas"] = {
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
["Desbloquear \"Legends of Azeroth\""] = {
180698,
},
["Volver a entrenar facultad de seguidor"] = {
180702,
},
["Volver a entrenar rasgo de seguidor"] = {
180703,
},
["Desbloquear \"The Burning Legion\""] = {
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
247249,
247251,
},
["Órdenes de misión perdidas"] = {
180744,
},
["Rollito de calamar salado"] = {
180757,
},
["Anguila en conserva"] = {
180758,
},
["Perrito de mar gigante"] = {
180759,
},
["Filete de bagre"] = {
180760,
},
["Esturión con mantequilla"] = {
180761,
},
["Sushi de coto"] = {
180762,
},
["Informe de exploración de la ciudadela"] = {
180833,
},
["Recuperando la Crematoria"] = {
180850,
225110,
},
["Pedido rápido: cuadra"] = {
180905,
},
["Pedido rápido: aserradero"] = {
180906,
},
["Sangre de Malinoth"] = {
180953,
},
["Sanación recibida aumentada"] = {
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
["CM reducido"] = {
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
["Entrenamiento de duelo definitivo"] = {
181062,
},
["Drenando"] = {
181068,
352909,
365614,
},
["Brebaje volátil de Reshad"] = {
181071,
},
["Corazón de roble"] = {
181072,
},
["Gran piedra con runas"] = {
181083,
},
["Estandarte de la Horda de Hierro ensangrentado"] = {
181084,
},
["Calaverete"] = {
181086,
},
["Baliza de la Legión"] = {
181088,
},
["Reliquia de Ogrópolis Arcana"] = {
181095,
},
["Pedido rápido: búnker enano"] = {
181215,
},
["Pedido rápido: molino de guerra"] = {
181217,
},
["Pedido rápido: envío del jardín"] = {
181219,
181220,
},
["Pedido rápido: envío de la mina"] = {
181221,
181222,
},
["Pedido rápido: laboratorio de alquimia"] = {
181228,
181229,
181507,
},
["Pedido rápido: forja"] = {
181230,
181231,
181520,
},
["Pedido rápido: estudio de encantamiento"] = {
181232,
181233,
181524,
},
["Pedido rápido: taller de ingeniería"] = {
181234,
181235,
181525,
},
["Pedido rápido: dependencias del escriba"] = {
181236,
181237,
181519,
},
["Pedido rápido: tenderete de gemas"] = {
181238,
181239,
181522,
},
["Pedido rápido: peletería"] = {
181240,
181241,
181518,
},
["Pedido rápido: emporio de sastrería"] = {
181242,
181243,
181521,
},
["Pedido rápido: sagrario del gladiador"] = {
181244,
},
["Pedido rápido: puesto comercial"] = {
181245,
181246,
},
["Pedido rápido: taller gnómico"] = {
181249,
},
["Pedido rápido: taller goblin"] = {
181250,
},
["Órdenes de completar misión"] = {
181253,
},
["Desbloquear \"Wrath of the Lich King\""] = {
181277,
},
["Desbloquear \"The Shattering\""] = {
181280,
},
["6.1 Pet Battles - Pet Supplies (Traveler's)"] = {
181405,
},
["Cristal de arma poderoso"] = {
187494,
},
["Tarot embrujado poderoso"] = {
187495,
},
["Aprender Colega ogro"] = {
181523,
},
["Aprender Ornitólogo"] = {
181529,
},
["Aprender Bestezuela"] = {
181530,
},
["Aprender Mecanoaficionado"] = {
181531,
},
["Desbloquear \"Heart of Pandaria\""] = {
181570,
},
["Desbloquear \"A Siege of Worlds\""] = {
181575,
},
["Desbloquear \"Stormwind\""] = {
181576,
},
["Desbloquear \"High Seas\""] = {
181577,
},
["Desbloquear \"Ironforge\""] = {
181578,
},
["Desbloquear \"Cold Mountain\""] = {
181579,
},
["Desbloquear \"Night Song\""] = {
181580,
},
["Desbloquear \"Gnomeregan\""] = {
181581,
},
["Desbloquear \"Tinkertown\""] = {
181583,
},
["Desbloquear \"Exodar\""] = {
181584,
},
["Desbloquear \"Curse of the Worgen\""] = {
181585,
},
["Desbloquear \"Orgrimmar\""] = {
181586,
},
["Desbloquear \"War March\""] = {
181587,
},
["Desbloquear \"Undercity\""] = {
181588,
},
["Desbloquear \"Thunder Bluff\""] = {
181589,
},
["Desbloquear \"Mulgore Plains\""] = {
181590,
},
["Desbloquear \"Zul'Gurub Voodoo\""] = {
181591,
},
["Desbloquear \"The Zandalari\""] = {
181592,
},
["Desbloquear \"Silvermoon\""] = {
181596,
},
["Desbloquear \"Rescue the Warchief\""] = {
181598,
},
["Desbloquear \"Way of the Monk\""] = {
181599,
},
["Desbloquear \"Song of Liu Lang\""] = {
181600,
},
["Desbloquear \"Angelic\""] = {
181601,
},
["Desbloquear \"Ghost\""] = {
181602,
},
["Desbloquear \"Mountains\""] = {
181603,
},
["Desbloquear \"Magic\""] = {
181604,
},
["Desbloquear \"The Black Temple\""] = {
181605,
},
["Desbloquear \"Invincible\""] = {
181607,
},
["Desbloquear \"Karazhan Opera House\""] = {
181609,
},
["Desbloquear \"The Argent Tournament\""] = {
181611,
},
["Invocar espíritu de sangre"] = {
181626,
},
["Escrito sobre elementos hechiceros"] = {
181638,
},
["Transmutar: sangre salvaje"] = {
181643,
},
["Escrito de las piedras elementales"] = {
181651,
},
["Misión de exploración"] = {
181652,
},
["Desbloquear \"Lament of the Highborne\""] = {
181654,
},
["Desbloquear \"Faerie Dragon\""] = {
181655,
},
["Desbloquear \"Totems of the Grizzlemaw\""] = {
181656,
},
["Desbloquear \"Mountains of Thunder\""] = {
181657,
},
["Desbloquear \"Darkmoon Carousel\""] = {
181658,
},
["Desbloquear \"Shalandis Isle\""] = {
181659,
},
["Disfraz de Kvaldir"] = {
193226,
},
["Entereza salvaje"] = {
181706,
},
["Cámara SELFI"] = {
181765,
},
["Farol de Helira"] = {
181790,
},
["Fuerza de las Sombras"] = {
308914,
},
["Juego de mejora de objetivos SELFI"] = {
181883,
},
["Cámara SELFI Mk. II"] = {
181884,
},
["Aparición de musicófono portátil"] = {
182015,
},
["Bendición de Elothir"] = {
182111,
},
["Secreto del veracero"] = {
182116,
},
["Soldadura primigenia"] = {
182120,
},
["Peletería espiritual"] = {
182121,
},
["Tejeduría primigenia"] = {
182123,
},
["Espíritu bélico"] = {
182125,
},
["Talla de gemas primigenia"] = {
182127,
},
["Vínculo temporal"] = {
182129,
},
["Cachorro vil"] = {
184480,
},
["Gancho filohueso"] = {
182226,
},
["Múrloc de las profundidades"] = {
182284,
},
["Flautín de la llama flameante"] = {
182346,
},
["Foto B.O.M.B.A."] = {
182512,
},
["Disfraz de oso corvino"] = {
192999,
},
["Llamada de Odyn"] = {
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
["_JKL Test Item In Spell Cast"] = {
182810,
},
["Aniquilador de acero vil"] = {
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
["Grebas de piedra Ley"] = {
182931,
182965,
191931,
},
["Yelmo de piedra Ley"] = {
182932,
182966,
191929,
},
["Guanteletes de piedra Ley"] = {
182933,
182967,
191930,
},
["Botas de piedra Ley"] = {
182934,
182968,
191928,
},
["Coraza de piedra Ley"] = {
182935,
182969,
182973,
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
["Grebas de acero demoníaco"] = {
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
["Tesoros de Tormenheim"] = {
182957,
},
["Tesoros de Azsuna"] = {
182958,
},
["Placas de piedra Ley para pezuñas"] = {
182993,
182999,
},
["Alatemible corrupto"] = {
183117,
},
["Utilizar forja"] = {
183149,
},
["Conjunto de armadura de piedra Ley"] = {
183359,
},
["Orbe de destrucción"] = {
225133,
},
["Infusión elemental"] = {
218295,
},
["Disipando"] = {
265007,
},
["Tender trampa al alafunesta alfa"] = {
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
["Imbuir efectos viles"] = {
183659,
},
["Insignia de Sombraluna profanada"] = {
183775,
},
["Mecazancudo de guerra sañoso"] = {
183889,
},
["¡Desafiando al Colmillo Negro!"] = {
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
["Apetito inagotable"] = {
183942,
242536,
},
["Mirada penetrante de Sethe"] = {
183951,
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
["Pulverizador de sangre del Señor del Foso"] = {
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
["Depósito de piedra Ley"] = {
184454,
184456,
184457,
},
["Cachorro abisal perdido"] = {
184481,
},
["Cachorro de ceniza"] = {
184482,
},
["Veta de piedra Ley"] = {
184484,
184485,
184486,
},
["Piedra Ley viviente"] = {
184488,
184489,
184490,
},
["Depósito de pizarra vil"] = {
184492,
184493,
184494,
},
["Veta de pizarra vil"] = {
184496,
184497,
184498,
},
["Pizarra vil viviente"] = {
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
["Unión de espíritus"] = {
184618,
},
["Emisión de sombra vil"] = {
184670,
},
["Vial de purificación vil"] = {
184727,
},
["Llenar barrica"] = {
396616,
396698,
396699,
},
["Ojo muerto de Kilrogg"] = {
184762,
},
["Decreto de tirano"] = {
184767,
},
["Celeridad de gato montés"] = {
184877,
},
["Guardián incondicional"] = {
184878,
},
["Espiral profana"] = {
184897,
},
["Desintegración congelada"] = {
184898,
},
["Señor de las bestias"] = {
184900,
},
["Visión aguda"] = {
184901,
},
["Negrura"] = {
184902,
},
["Arcanista salvaje"] = {
184903,
},
["Piroleada"] = {
184904,
},
["Partelanzas"] = {
184905,
},
["Movimientos de elusión"] = {
184906,
},
["Sol furioso"] = {
184908,
},
["Luz aumentadora"] = {
184909,
},
["Favor del salvador"] = {
184910,
},
["Enfoque de venganza"] = {
184911,
},
["Disciplina de los naaru"] = {
184912,
},
["Completar sanación"] = {
184914,
},
["Fatiga mental"] = {
184915,
},
["Mutilador tóxico"] = {
184916,
},
["Hoja evisceradora"] = {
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
["Rozado por las llamas"] = {
184924,
},
["Oleada táctica"] = {
184925,
},
["Furia de rabioso"] = {
184926,
},
["Kodo de guerra sañoso"] = {
185052,
},
["Campana de pesadilla"] = {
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
["Crear objeto para los hombros"] = {
185215,
187905,
187917,
187925,
187933,
189834,
240416,
242863,
252893,
254637,
254638,
254639,
254773,
469456,
},
["Vial carmesí"] = {
212198,
224557,
},
["Aventurero de la Luna Negra"] = {
185381,
},
["Negrura de tinta"] = {
185394,
},
["Sacudida nitroeléctrica"] = {
185443,
},
["Jarabe de supremacía"] = {
185464,
},
["Tintura de supremacía"] = {
185470,
},
["Jarabe de flexibilidad"] = {
185471,
},
["Tintura de flexibilidad"] = {
185472,
},
["Jarabe de desvío"] = {
185474,
},
["Tintura de desvío"] = {
185475,
},
["Tintura de ardid"] = {
185476,
},
["Jarabe de ardid"] = {
185477,
},
["Jarabe de defensa"] = {
185478,
},
["Tintura de defensa"] = {
185479,
},
["Jarabe de divergencia"] = {
185480,
},
["Tintura de divergencia"] = {
185481,
},
["Jarabe de prontitud"] = {
185482,
},
["Tintura de prontitud"] = {
185483,
},
["Jarabe de precisión"] = {
185484,
},
["Tintura de precisión"] = {
185485,
},
["Tónico sanador de la Luna Negra"] = {
185490,
},
["Poción de sanación de Gladiador"] = {
185491,
},
["Rosquilla de la Luna Negra del día anterior"] = {
185587,
},
["Cangrejo de caparazón fantasmal"] = {
185591,
},
["Blup"] = {
185601,
},
["Construir destructor"] = {
185603,
189658,
},
["Bomba de pantoque"] = {
185606,
},
["Filete con hierbas y limón"] = {
185703,
185704,
},
["Festín lujoso de la Luna Negra"] = {
185705,
185706,
},
["Festín de pescado recubierto de azúcar"] = {
185708,
185709,
},
["Flauta de émbolo de navegante"] = {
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
["Cincho de filoseda"] = {
185935,
185943,
},
["Cubrehombros de filoseda"] = {
185936,
185944,
},
["Bombachos de filoseda"] = {
185937,
208353,
},
["Caperuza de filoseda"] = {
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
["Brazales de filoseda imbuida"] = {
185946,
185954,
},
["Cincho de filoseda imbuida"] = {
185927,
185947,
185955,
},
["Cubrehombros de filoseda imbuida"] = {
185928,
185948,
185956,
},
["Bombachos de filoseda imbuida"] = {
185929,
185949,
185957,
},
["Caperuza de filoseda imbuida"] = {
185930,
185950,
185958,
},
["Guantes de filoseda imbuida"] = {
185931,
185951,
185959,
},
["Zapatillas de filoseda imbuida"] = {
185932,
185952,
185960,
},
["Toga de filoseda imbuida"] = {
185933,
185953,
185961,
},
["Señalando objetivo"] = {
186052,
300618,
416112,
},
["Sombra de filoseda"] = {
186091,
},
["Ornamento de filoseda"] = {
186094,
},
["Capote de filoseda"] = {
186097,
},
["Mantón de filoseda"] = {
186100,
},
["Sombra de filoseda imbuida"] = {
186106,
186107,
186108,
},
["Ornamento de filoseda imbuida"] = {
186109,
186110,
186111,
},
["Capote de filoseda imbuida"] = {
186112,
186113,
186114,
},
["Mantón de filoseda imbuida"] = {
186115,
186116,
186117,
},
["Las Hojas del Príncipe Caído"] = {
190435,
},
["Construir buque de combate"] = {
186222,
189659,
},
["Construir transportador"] = {
186223,
},
["Construir portanaves"] = {
186225,
},
["Rescatando"] = {
254276,
},
["Protestón"] = {
186299,
},
["Lobo temible infernal"] = {
186305,
},
["Gran maestro de arena"] = {
186318,
},
["Entereza de campeón"] = {
186323,
},
["Diligencia de campeón"] = {
186325,
},
["Cartera de filoseda"] = {
186388,
},
["Reparación"] = {
316364,
316372,
316373,
316374,
316375,
333306,
},
["Lanzagujas"] = {
289888,
},
["Conjunto de filoseda"] = {
186514,
},
["Planeador destartalado"] = {
186530,
},
["Quemando alijo de peste"] = {
186745,
},
["Conversación"] = {
363492,
},
["Gronnito sangrevil de Gladiador primigenio"] = {
186828,
},
["Intrusión"] = {
186839,
},
["Refinando cristal"] = {
186840,
},
["Disfraz de vainete"] = {
186842,
},
["Señalar objetivo"] = {
186851,
252103,
},
["Poderío Sagrado"] = {
186987,
},
["Luces antiniebla de alta intensidad"] = {
187001,
},
["Tanque de tiburones adiestrados"] = {
187002,
},
["Escrito de secretos"] = {
187146,
},
["Joya de Fuego Infernal"] = {
187150,
},
["Embozo espiritual"] = {
187349,
},
["Cañones señaladores"] = {
187352,
},
["Reflejo místico"] = {
187356,
},
["Esporiélago resplandeciente"] = {
187376,
},
["Esporala polvoriento"] = {
187383,
},
["Prole Sangrespina"] = {
187384,
},
["Hueso indestructible"] = {
187399,
},
["Cráneo del jefe loco"] = {
187451,
},
["Esencia bruñida potente"] = {
187489,
},
["Esencia de acero forjado potente"] = {
187490,
},
["Esencia de veracero potente"] = {
187491,
},
["Esencia de tejido de maleficio potente"] = {
187492,
},
["Amplificador de taladita potente"] = {
187493,
},
["Rodahocico avanzado"] = {
187496,
},
["Reductor de silbidos bidireccional"] = {
187497,
},
["Esencia bruñida salvaje"] = {
187513,
},
["Esencia de acero forjado salvaje"] = {
187514,
},
["Esencia de veracero salvaje"] = {
187515,
},
["Esencia de tejido de maleficio salvaje"] = {
187516,
},
["Amplificador de taladita salvaje"] = {
187517,
},
["Cristal de arma salvaje"] = {
187518,
},
["Tarot embrujado salvaje"] = {
187519,
},
["Clavija de disparo de taladita"] = {
187520,
},
["Lentes bloqueadoras de rayos infraazules"] = {
187521,
},
["Descubrimiento"] = {
319244,
319246,
319247,
},
["Guardián del nido corrupto"] = {
187532,
},
["Suministros para mascotas vilificados"] = {
187534,
},
["Colocando explosivos"] = {
187547,
},
["Cría violácea"] = {
187555,
},
["Piedra de entrenamiento de duelo vilificada"] = {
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
["Crédito de bomba recogido"] = {
187657,
},
["La flor perfecta"] = {
187676,
},
["Pétalo vil"] = {
187681,
},
["Muñeco propio"] = {
294870,
},
["Blandón de Despertar"] = {
187748,
},
["Tregua"] = {
471798,
},
["Descarga deslumbrante"] = {
187892,
},
["Vara deslumbrante"] = {
187935,
},
["Poción de sanación antigua"] = {
188016,
188297,
188299,
188300,
},
["Poción de maná antigua"] = {
188017,
188301,
188302,
188303,
},
["Poción de rejuvenecimiento antigua"] = {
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
["Elixir nemoroso"] = {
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
["Reino de los espíritus"] = {
188023,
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
["Poción de la vieja guerra"] = {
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
["Poción de torrente Ley"] = {
188030,
188334,
188335,
188336,
},
["Frasco del pacto murmurado"] = {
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
["Frasco del sinfín de ejércitos"] = {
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
["Caldera de espíritus"] = {
188036,
188349,
188350,
188351,
},
["Tiburón de la izquierda"] = {
188084,
},
["Frasco de espíritu"] = {
188116,
},
["Foco personal"] = {
188172,
},
["Leyendo"] = {
303993,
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
["Pista 3"] = {
188193,
},
["Silla de champiñón de cueva"] = {
188194,
},
["Pequeño casco de vikingo"] = {
188226,
},
["Sombrero de Barbaférrea"] = {
188228,
},
["Pequeño embozo de ninja"] = {
188230,
},
["Espada de la verdad"] = {
188232,
},
["Pequeño yelmo de placas"] = {
188239,
},
["Pequeño sombrero de pirata"] = {
188241,
},
["Reservas de munición"] = {
188250,
},
["Escáner aéreo automatizado"] = {
188251,
},
["Horno de fundición"] = {
188252,
},
["Dependencias adicionales"] = {
188253,
},
["Lanzador de humo vil"] = {
188254,
},
["Zona de almacenaje de comida"] = {
188255,
},
["Catalejo fantasmal"] = {
188256,
},
["Estabilizador interno giroscópico"] = {
188257,
},
["Rompehielos"] = {
188258,
},
["Tanques de nitrocombustible"] = {
188259,
},
["Minas ruidosas Q-43"] = {
188260,
},
["Tripulación de lobos de mar"] = {
188261,
},
["Campo de amplificación sónica"] = {
188262,
},
["Timón de verahierro"] = {
188263,
},
["Red de pesca colmillarr"] = {
188264,
},
["Insumergible"] = {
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
["Hoguera de llama vil"] = {
188401,
},
["Cofre de Fuego Infernal"] = {
188421,
},
["Guantes de Fuego Infernal"] = {
188422,
},
["Yelmo de Fuego Infernal"] = {
188423,
},
["Pantalones de Fuego Infernal"] = {
188425,
},
["Sobrehombros de Fuego Infernal"] = {
188426,
},
["Distintivo de Fuego Infernal"] = {
188427,
},
["11.º aniversario de WoW"] = {
188454,
},
["Pulverizador de insectos"] = {
188466,
},
["Fauces rancias"] = {
215404,
},
["Hambre eterna"] = {
208985,
},
["Almizcle de murciélago"] = {
188696,
},
["Sombras sepulcrales"] = {
340092,
},
["Tesoros de Monte Alto"] = {
188741,
},
["Esencia destilada de Zanzil"] = {
188756,
},
["Portador de vela"] = {
188769,
},
["Transmutación salvaje"] = {
188800,
188801,
188802,
},
["Potenciar objeto"] = {
188845,
},
["Cebo para frenesís bocaviles"] = {
188904,
},
["El secreto del moco"] = {
189016,
},
["Gronnito sangrevil de Gladiador salvaje"] = {
189043,
},
["Gronnito sangrevil de Gladiador belicista"] = {
189044,
},
["Espadas cristalinas"] = {
214838,
},
["Acuerdo comercial: Arakkoa desterrados"] = {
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
["Gronnito puñocarbón"] = {
189364,
},
["Medallón de la Legión"] = {
189389,
},
["Convertir en petróleo"] = {
189419,
},
["Invocar chalupa del capitán"] = {
189439,
},
["Las Hojas Gemelas del Impostor"] = {
189916,
},
["Bolsa de comida para ardillas de Skoller"] = {
189561,
},
["Quemador de llama Ley"] = {
189624,
},
["Bellota mágica"] = {
189664,
},
["Tú llevarte vela"] = {
189807,
},
["Teletransporte al astillero"] = {
189838,
},
["Recuerdo del Árbol Madre"] = {
339064,
},
["Pedido rápido: astillero"] = {
189962,
},
["Acechador vil Illidari"] = {
189998,
},
["Celador de arboleda"] = {
189999,
},
["Dentellón"] = {
190020,
},
["Invocar a zarpa de Luz"] = {
190035,
},
["Invocar a Murkidan"] = {
190036,
},
["Adquirir mapa del tesoro: Selva de Tanaan"] = {
190180,
},
["Invocar prole rescatada"] = {
190288,
},
["Especial de Helbrim"] = {
190337,
},
["Moler verbesina a granel"] = {
190381,
},
["Moler adelfilla a granel"] = {
190382,
},
["Moler atrapamoscas de Gorgrond a granel"] = {
190383,
},
["Moler estelaria a granel"] = {
190384,
},
["Moler saeta de Nagrand a granel"] = {
190385,
},
["Moler orquídea de Talador a granel"] = {
190386,
},
["Poción de pústulas burbujeantes"] = {
190532,
},
["Pallas"] = {
190583,
},
["Zahorí Pozobueno"] = {
190584,
},
["Sacerdote solar Vayx"] = {
190585,
},
["Construir torre petrolífera"] = {
190606,
},
["Purificando"] = {
190608,
},
["Creando un fardo"] = {
190626,
},
["Zahorí Chispagrande"] = {
190631,
},
["Quemasendas"] = {
441348,
441355,
441357,
},
["Enseñanzas de los sablerones: Quemasendas"] = {
190633,
},
["Confalón de los Rebanacabezas de Vol'jin"] = {
190634,
},
["Confalón de la Mano del Profeta"] = {
190639,
},
["Confalón de los Acechasablerones"] = {
190640,
},
["Confalón de la Orden de los Despiertos"] = {
190641,
},
["Atavío ceremonial de Karabor"] = {
190653,
},
["Equipo de batalla de bruto Lobo Gélido"] = {
190655,
},
["Halcón de fuego llameante"] = {
190681,
},
["Cachorro salvaje"] = {
190682,
},
["Jabinfierno erizado"] = {
190690,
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
["Traje de gnoll"] = {
190826,
},
["Trueno Furioso hinchable"] = {
190831,
},
["Traje de VanCleef exquisito"] = {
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
["Marca del ejército lejano"] = {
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
["Favor del buscagemas"] = {
190955,
},
["Favor del cosechador"] = {
190956,
},
["Favor del carnicero"] = {
190957,
},
["Brebaje misterioso"] = {
190968,
},
["Jabalí vil Colmimuerte"] = {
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
["Caldera encantada"] = {
191071,
191074,
},
["Antorcha encantada"] = {
191072,
191075,
},
["Pluma encantada"] = {
191073,
191076,
},
["Blandón de luz Ley"] = {
191078,
223297,
},
["Bola de nieve violenta"] = {
191135,
},
["Acribillador endotérmico"] = {
191176,
},
["Traje de Alamuerte exquisito"] = {
191194,
},
["Traje de gárgola"] = {
191204,
},
["Traje de nerubiano"] = {
191205,
},
["Traje de esperpento"] = {
191206,
},
["Zumo de manzana con burbujas"] = {
191212,
},
["Bola de nieve amarilla"] = {
191214,
},
["Ilusión: Yugo del invierno"] = {
217452,
},
["\"Munchkin feliz\""] = {
191219,
},
["Activar luchadores festivos"] = {
191300,
},
["Activar luces de Halloween"] = {
191301,
},
["Activar huéspedes espectrales"] = {
191302,
},
["Activar brebaje de bruja"] = {
191303,
},
["Activar reptadores espeluznantes"] = {
191304,
},
["Paquete festivo Luces para todos"] = {
191305,
},
["Árboles y regalos"] = {
191306,
},
["Trineo y combatientes de nieve"] = {
191307,
},
["Guardas y Criswold"] = {
191308,
},
["Muérdago y calcetines de chimenea"] = {
191309,
},
["Esbirro de Gruñoncio"] = {
191314,
},
["Edicto real"] = {
191405,
191467,
},
["Espiral mortífera"] = {
334949,
},
["Osezno Bocafresno"] = {
191425,
},
["Runa vantus: Ursoc"] = {
191464,
192808,
192860,
192891,
},
["Baraja de Dominio"] = {
191563,
191654,
},
["Baraja de Fuego Infernal"] = {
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
["Guardia de la Tormenta"] = {
214864,
},
["Abrecaminos de Draenor"] = {
191645,
},
["Naipe de la Luna Negra de la Legión"] = {
192859,
192890,
},
["Aura de barajar"] = {
191661,
},
["Flor conmemorativa"] = {
191846,
},
["Pico de Ronos"] = {
191910,
},
["Caña de caramelo"] = {
191920,
},
["Golpes oscuros"] = {
215658,
},
["Gruñoncito"] = {
191967,
},
["Devolviendo espíritu"] = {
191993,
},
["Lanza de Luz"] = {
214203,
},
["Expulsar Luz"] = {
214198,
},
["Pelaje férreo"] = {
426512,
},
["Comer raciones"] = {
192119,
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
["Marca de acechador"] = {
195696,
},
["Pilla-pilla"] = {
192411,
},
["Traje de espantapájaros diminuto"] = {
192472,
},
["Costillar podrido"] = {
192475,
},
["Aguas impetuosas"] = {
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
["Runa vantus: Nythendra"] = {
192761,
192809,
192861,
192892,
},
["Runa vantus: Il'gynoth, el Corazón de la Corrupción"] = {
192762,
192810,
192862,
192893,
},
["Runa vantus: Dragones de la Pesadilla"] = {
192763,
192811,
192863,
192894,
},
["Runa vantus: Xavius"] = {
192764,
192812,
192864,
192895,
},
["Runa vantus: Elerethe Renferal"] = {
192765,
192813,
192865,
192896,
},
["Runa vantus: Cenarius"] = {
192766,
192814,
192866,
192897,
},
["Runa vantus: Skorpyron"] = {
192767,
192815,
192867,
192898,
},
["Runa vantus: Anomalía cronomática"] = {
192768,
192816,
192868,
192899,
},
["Runa vantus: Trilliax"] = {
192769,
192817,
192869,
192900,
},
["Runa vantus: Hoja de hechizo Aluriel"] = {
192770,
192818,
192870,
192901,
},
["Runa vantus: Tichondrius"] = {
192771,
192819,
192871,
192902,
},
["Runa vantus: Gran botánico Tel'arn"] = {
192772,
192820,
192872,
192903,
},
["Runa vantus: Krosus"] = {
192773,
192821,
192873,
192904,
},
["Runa vantus: Augur estelar Etraeus"] = {
192774,
192822,
192874,
192905,
},
["Runa vantus: Gran magistrix Elisande"] = {
192775,
192823,
192875,
192906,
},
["Runa vantus: Gul'dan"] = {
192776,
192824,
192876,
192907,
},
["Kit de novela romántica tórrida"] = {
211981,
},
["Glifo de Desvanecimiento fantasmal"] = {
192838,
},
["Grimorio de diablillo vil"] = {
192839,
219425,
},
["Glifo de Chispas"] = {
192840,
},
["Glifo de Desmayo"] = {
192841,
},
["Glifo de Centinela"] = {
192842,
},
["Glifo de Relámpago crepitante de la grulla"] = {
192843,
},
["Glifo de Raptor espectral"] = {
192844,
},
["Glifo de Centella estelar"] = {
192845,
},
["Glifo de la Reina"] = {
192846,
},
["Glifo de Almas vilificadas"] = {
192849,
},
["Glifo de Llamas crepitantes"] = {
192850,
},
["Glifo de Alas baldías"] = {
192851,
},
["Glifo de Alas andrajosas"] = {
192852,
},
["Tarot de profecía"] = {
192855,
192856,
},
["10 p. de maná antiguo"] = {
192922,
},
["Firma el contrato"] = {
192924,
},
["Lanzar disco"] = {
192968,
},
["Profanador de la arboleda"] = {
193007,
},
["Cubrir heridas"] = {
193077,
},
["30 p. de maná antiguo"] = {
193080,
},
["70 p. de maná antiguo"] = {
193081,
},
["Turbocarga"] = {
278864,
},
["Hijo de Cocosangre"] = {
193279,
},
["Semblante de los vrykuls"] = {
193287,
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
["Gema incrustada con percebes"] = {
193345,
},
["Crispin"] = {
193368,
},
["Emmigosa"] = {
193388,
},
["Atadura del jugador"] = {
193407,
},
["Medusa Aguacruda"] = {
193434,
},
["Mirada de la Legión"] = {
193456,
230150,
},
["Llamada eterna al Vacío"] = {
336214,
},
["Bombardeo vil"] = {
337775,
},
["Vástago de la Tormenta"] = {
193514,
},
["Rastro de sangre"] = {
213887,
277679,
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
["Fallas dimensionales básicas"] = {
193669,
},
["Tsunami Aguablanca"] = {
193679,
},
["Polluelo Cuerno del Cielo"] = {
193680,
},
["Invocar zarapito"] = {
193687,
},
["Corcel de guerra prestigioso"] = {
193695,
},
["Recuperando el Martillo Maldito"] = {
193749,
},
["Teletransporte a: Salón del Guardián"] = {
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
["Plantar flor de raposa"] = {
193798,
},
["Plantar fjarnskaggl"] = {
193799,
},
["Plantar rosa luz estelar"] = {
193800,
},
["Plantar matojo vil"] = {
193801,
},
["Botarang con pinchos en la punta"] = {
193832,
},
["Sensación extraña"] = {
193841,
},
["Broot"] = {
193943,
},
["Crear trampa de campo estático"] = {
193945,
},
["Trampa para osos Kvaldir"] = {
193958,
},
["Poción de huida cobarde"] = {
194076,
},
["Diente sin romper"] = {
194170,
},
["Garra sin romper"] = {
194171,
},
["Carnicería de la Legión"] = {
194173,
},
["Destripamiento de la Legión"] = {
194203,
},
["Púas viles"] = {
238524,
},
["Espejo perdido en el tiempo"] = {
194812,
},
["Jabato vil"] = {
194294,
},
["Medusa rolliza"] = {
194330,
},
["Desmontando"] = {
239190,
239194,
303378,
304000,
},
["Araña del cuarto de los niños"] = {
194357,
},
["Picada vigía de la noche"] = {
194393,
},
["Infusión de Saylanna"] = {
194418,
},
["¡Cubierto de babas!"] = {
433647,
},
["Dracohalcón del eclipse"] = {
194464,
},
["Marca de los Lengua de Ceniza"] = {
194481,
},
["Voluntad de Rasganorte"] = {
194544,
},
["Marca del Kirin Tor"] = {
194553,
},
["Marca de la Espada de Ébano"] = {
194558,
},
["Marca de La Cruzada Argenta"] = {
194559,
},
["Marca de Los Hijos de Hodir"] = {
194561,
},
["Marca del Acuerdo del Reposo del Dragón"] = {
194562,
},
["Asiento del amor"] = {
194623,
},
["Marca de El Consorcio"] = {
194568,
},
["Marca de Los Sha'tar"] = {
194569,
},
["Marca de Thrallmar"] = {
194570,
},
["Marca del Bastión del Honor"] = {
194574,
},
["Marca de la Expedición Cenarion"] = {
194575,
},
["Marca de los Vigilantes del Tiempo"] = {
194576,
},
["Mención del Bajo Arrabal"] = {
194578,
},
["Item - Hourglass of Eternity Summon"] = {
194579,
},
["Mancha del mar"] = {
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
["Chaleco de pellejo de guerra"] = {
194710,
194718,
},
["Ataduras de terrocuero"] = {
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
["Chaleco de terrocuero"] = {
194726,
194734,
194791,
},
["Bandas de vínculo bélico"] = {
194743,
194751,
},
["Faja de vínculo bélico"] = {
194744,
194756,
},
["Bufas de vínculo bélico"] = {
194745,
194757,
},
["Leotardos de vínculo bélico"] = {
194746,
194752,
},
["Yelmo de guerra de vínculo bélico"] = {
194739,
194747,
194753,
},
["Mandiletes de vínculo bélico"] = {
194748,
194754,
},
["Botines de vínculo bélico"] = {
194741,
194749,
194755,
},
["Camisote de vínculo bélico"] = {
194750,
194758,
},
["Bandas de escamas grabadas"] = {
194759,
194767,
194796,
},
["Faja de escamas grabadas"] = {
194760,
194768,
194797,
},
["Bufas de escamas grabadas"] = {
194761,
194769,
194798,
},
["Leotardos de escamas grabadas"] = {
194762,
194770,
194792,
},
["Yelmo de guerra de escamas grabadas"] = {
194763,
194771,
194794,
},
["Mandiletes de escamas grabadas"] = {
194764,
194772,
194799,
},
["Botines de escamas grabadas"] = {
194765,
194773,
194793,
},
["Camisote de escamas grabadas"] = {
194766,
194774,
194795,
},
["Aro en llamas"] = {
194775,
213325,
},
["Cama de cuero para mascotas"] = {
194776,
},
["Correa de cuero para mascotas"] = {
194778,
213314,
},
["Confidente de cuero"] = {
194779,
},
["Arnés para montar cuernoviejos"] = {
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
["Tormenta inminente"] = {
273409,
1258768,
1258769,
1258770,
1258771,
},
["Crear receta de peletería"] = {
195093,
},
["Reparar núcleo"] = {
195130,
},
["Crear objeto - Pellejo de Aullahielo"] = {
195157,
},
["Crear objeto - Pellejo de Occu'thar"] = {
195158,
},
["Crear objeto - Pellejo de Horridonte"] = {
195159,
},
["Crear objeto - Pellejo de Fenryr"] = {
195160,
},
["Crear objeto - Escama de Drakol'nir"] = {
195161,
},
["Crear objeto - Escama de Rencor Abisal"] = {
195162,
},
["Crear objeto - Escama de Sartharion"] = {
195163,
},
["Crear objeto - Escama de Garalon"] = {
195164,
},
["Crear objeto - Escama de Serpentrix"] = {
195165,
},
["Crear objeto - Escama de hipogrifo enorme"] = {
195166,
},
["Hablar con cautivo naufragado"] = {
195183,
},
["Cuchillo de desuello de madre"] = {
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
["Furia iracunda"] = {
222266,
},
["Ondín fétido"] = {
195368,
},
["Aventurero Hojacardo"] = {
195369,
},
["Gatito de sable resucitado"] = {
195370,
},
["Vinculador de luz Ley"] = {
195379,
},
["Favor de torneo"] = {
195386,
},
["Abalorio JcJ de mercenario"] = {
195405,
},
["Efectos de vara de Secstosentido"] = {
195461,
},
["Desplegar cofre atrapado"] = {
195470,
},
["Broche de plata gilneano"] = {
195498,
},
["Disfraz de Hojacardo"] = {
195509,
},
["Minitótem de la Pesadilla"] = {
195545,
},
["Abrir portal de la Legión"] = {
195604,
},
["Desplegar tesoro sin fin"] = {
195692,
},
["Visión del aspecto verde"] = {
195708,
},
["Invocar muñeca desgastada"] = {
195753,
},
["Invocar estatua Plumalunar"] = {
195782,
},
["Favor de oteador"] = {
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
["Ópalo de reina maestro"] = {
195851,
},
["Ojo de la profecía mortal"] = {
195852,
},
["Albaluz rápido"] = {
195853,
},
["Rubí sombrío maestro"] = {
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
["Amuleto de La Vorágine nemoroso"] = {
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
["Gorjal de piedra furia enfurecida"] = {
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
["Ojo del sable de intelecto"] = {
195880,
},
["JewelCraft"] = {
196067,
},
["Camino de Elothir"] = {
195949,
},
["Amigo de los bolsillos"] = {
195991,
},
["Correctivo para amigos de los bolsillos"] = {
195994,
},
["Pícaro auténtico"] = {
196000,
},
["Felo'melorn"] = {
196023,
},
["Tomando el control"] = {
196184,
},
["Vigor profano"] = {
428921,
},
["Tormenta enturbiada"] = {
278719,
},
["Abrazo de Zanzil"] = {
196342,
},
["Barda de cuero de Petrapiel"] = {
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
["Camino del Sol"] = {
196420,
},
["Sacrificio eterno"] = {
196423,
},
["Eliminar escritos"] = {
196431,
196433,
196435,
196436,
},
["Garrafilada"] = {
196446,
},
["Cuerno de escudero de plata"] = {
196454,
},
["Perforar burbuja Sashj'tar"] = {
196494,
},
["Baliza de luz estelar"] = {
196535,
},
["Magia volátil"] = {
215857,
1234413,
1234414,
1234415,
1234416,
},
["Ojo cristalino de Undravius"] = {
196583,
},
["Falla dimensional"] = {
214869,
},
["Purgar corrupción"] = {
196669,
262558,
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
["Fabricar cometa de los Cuerno del Cielo"] = {
196757,
},
["Cometa de los Cuerno del Cielo abandonada"] = {
196759,
},
["Cometa de los Cuerno del Cielo de pluma de roc"] = {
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
["Majestuosidad de cuernoviejo"] = {
196847,
},
["Aura de piedra demoníaca"] = {
196904,
},
["Disparo de alimañas"] = {
196974,
},
["Iniciar gesta de Mardum"] = {
197118,
},
["Arrancatripas"] = {
266937,
},
["Palanca"] = {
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
["Irrevocable"] = {
340089,
},
["Fuerza del alma"] = {
309525,
},
["Orador del Sino"] = {
205755,
},
["Gancho brutal"] = {
214168,
},
["Descarga necrótica"] = {
329041,
},
["Forma de la montaña"] = {
214423,
},
["Gran festín de Valhallas"] = {
198643,
},
["Lanza venenosa"] = {
205736,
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
["Doble cañón craneal"] = {
198970,
198997,
199011,
},
["Cañón craneal Vistaferro"] = {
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
["Pistola de vendas de pistón"] = {
199001,
199015,
200287,
},
["Pack de armas"] = {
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
["Generador de agujeros de gusano en Dalaran"] = {
198979,
},
["Tutorial de diseño de circuitos de Joyatrón"] = {
198980,
200015,
},
["Activador"] = {
210696,
},
["Módulo de Atraquito: modo de generador de agujeros de gusano"] = {
198983,
200149,
},
["Módulo de Atraquito: modo de reparación"] = {
198984,
200087,
},
["Módulo de Atraquito: modo de detección de fallos"] = {
198985,
200106,
},
["Módulo de Atraquito: modo de fuegos artificiales"] = {
200144,
},
["Módulo de Atraquito: modo de distribución de tentempiés"] = {
200145,
},
["Módulo de Atraquito: modo de alhajas"] = {
198989,
200146,
},
["Módulo de Atraquito: modo de combate pilotado"] = {
200148,
},
["Cetro de Toryl"] = {
199200,
},
["Piedra lunar superior"] = {
199296,
},
["Crear piedra portal de la Legión superior"] = {
199300,
},
["Activar portal superior"] = {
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
["Reunir flores"] = {
199763,
},
["Recuperando las armas de la tormenta"] = {
199859,
},
["Recuperar las Garras de Ursoc"] = {
199963,
},
["Agujero de gusano en Dalaran"] = {
199978,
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
["Fauce del Maldito"] = {
200152,
},
["Prenda de la Primera Arcanista"] = {
200170,
},
["Icor de la Pesadilla"] = {
222015,
},
["Alimentarse de los débiles"] = {
214224,
},
["Thas'dorah"] = {
200279,
},
["Piedra de salud de la Legión"] = {
200452,
},
["Destripar liebre"] = {
200454,
},
["Potenciador de entorno sónico"] = {
200466,
210563,
},
["Liberación de Tyr"] = {
200652,
214855,
},
["Lluvia estelar"] = {
327374,
},
["Mención de los Vengadores de Hyjal"] = {
200706,
},
["Mención del Clan Faucedraco"] = {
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
["Mención del Clan Martillo Salvaje"] = {
200714,
},
["Marcador de Paseo en el tiempo de Cataclysm"] = {
200812,
},
["Fuego lunar doble"] = {
200818,
},
["Ira de los Valarjar"] = {
200845,
},
["Ira del durmiente"] = {
214844,
},
["Sobrecargar escudo"] = {
200858,
},
["Afán de sangre"] = {
273420,
},
["Piedra de muerte"] = {
324346,
324365,
},
["Adorno reluciente de Guraturdido"] = {
201072,
},
["Atracador del Tiempo Infinito"] = {
201098,
},
["Seguidor: Ritssyn Testallama"] = {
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
["Dignificado"] = {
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
["Azote demoníaco"] = {
201404,
201407,
},
["Visión del Vacío"] = {
201409,
},
["Corvo con sal y pimienta"] = {
201413,
201524,
201544,
},
["Baluarte de pureza"] = {
201414,
},
["Branquimusgo bien frito"] = {
201496,
201525,
201545,
},
["Rayatormenta en conserva"] = {
201497,
201526,
201546,
},
["Bebida espumosa de Faronaar"] = {
201498,
201527,
201547,
},
["Asado de costilla especiado"] = {
201499,
201528,
201548,
},
["Costillas a la barbacoa Ley"] = {
201500,
201529,
201549,
},
["Cocido de Suramar"] = {
201501,
201530,
201550,
},
["Mrglgagh de barracuda"] = {
201502,
201531,
201551,
},
["Rayatormenta con aroma a koi"] = {
201503,
201532,
201552,
},
["Salmón al estilo drógbar"] = {
201504,
201533,
201553,
},
["Magister hambriento"] = {
201505,
201534,
201554,
},
["Ensalada azsh'ari"] = {
201506,
201535,
201555,
},
["Fuente de manjares de los Nocheterna"] = {
201507,
201536,
201556,
},
["Plato de pescado rebozado con semillas"] = {
201508,
201537,
201557,
},
["Especial de pescabrul"] = {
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
["Aplicando bálsamo de Hojabrisa"] = {
201583,
},
["Beicon"] = {
201676,
},
["Beicon crujiente"] = {
201683,
201684,
201685,
},
["Volver a aprender misiones de minería"] = {
201696,
280519,
},
["Arqueología de la Legión"] = {
201709,
},
["Llaves de la Academia"] = {
201712,
},
["Equipo de expedicionario submarino"] = {
201721,
},
["Corcho remolcador"] = {
201741,
231338,
},
["Daga del Imperio Negro"] = {
201780,
},
["Champiñón de pedúnculo corto"] = {
201798,
},
["Champiñón de sombrerete gigante"] = {
201799,
},
["Seta de piedra"] = {
201800,
},
["Champiñón de gusano acechador"] = {
201801,
},
["Hongo flotante"] = {
201803,
},
["Uña del pie de skrog"] = {
201804,
},
["Babosa múrloc aromática"] = {
201805,
},
["Caracola perlescente"] = {
201806,
},
["Broche de pez reina oxidado"] = {
201807,
},
["Raspa podrida"] = {
201808,
},
["Pez gato"] = {
201809,
},
["Reptanoches de pesadilla"] = {
201810,
},
["Hojacardo ahogado"] = {
201811,
},
["Caracol marino hediondo"] = {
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
["Pezqueñín escamaplata"] = {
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
["Abofetear múrloc dormido"] = {
201821,
},
["Detritus demoníacos"] = {
201822,
},
["Cebo de pez hacha"] = {
201823,
},
["Tiburón aturdido y enfadado"] = {
201824,
},
["Grasa de ballena podrida"] = {
201825,
},
["Insecticida"] = {
201854,
},
["Llamada de las profundidades"] = {
290183,
},
["Tensión superficial"] = {
1303626,
},
["Montón de carne fresca"] = {
201958,
},
["Prototipo de armatesta de Cierrasílex"] = {
201963,
},
["Reactivación"] = {
201976,
},
["Habilidad en pesca"] = {
456078,
1258847,
1258989,
1269417,
1290196,
},
["Hojas Pérfidas"] = {
232684,
},
["Destripamiento vil"] = {
202610,
},
["Pesca con mosca voraz"] = {
202131,
},
["Metamorfosis temible"] = {
202135,
},
["Centella estelar"] = {
212463,
},
["Patada del buey poderoso"] = {
361618,
397248,
397249,
397250,
},
["Comer palomitas"] = {
202432,
},
["Recuperando Sheilun, Bastón de la Niebla"] = {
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
["Cargar cristal"] = {
202594,
},
["Beso de vampiro"] = {
215206,
},
["Maldición de las Hojas Pérfidas"] = {
214862,
},
["Prototipo de pistola de vendas de pistón: cubierta"] = {
202686,
},
["Entereza maldita"] = {
202745,
},
["Añublo de alma en pena"] = {
202762,
357595,
359180,
},
["Okey Makey"] = {
202811,
},
["Cadavernet aterciopelado"] = {
202838,
},
["Aliento de Stellagosa"] = {
202840,
},
["Impulso de draco abisal"] = {
202847,
},
["Prototipo de pistobotas"] = {
202851,
},
["Desespero"] = {
202863,
},
["Invocar irafragmento"] = {
202868,
},
["Oleada Ley"] = {
202874,
},
["Baluarte de rompetormentas"] = {
202889,
},
["Bendición de Uriah"] = {
202898,
},
["Consejo de Navarrogg"] = {
202904,
},
["Purificación Crin de Río"] = {
202909,
},
["Suelo infectado"] = {
221803,
},
["Destruir fragmentos"] = {
203051,
},
["Invocar a recolector Lenguavermis"] = {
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
["Invocar amigo de copas"] = {
203472,
},
["Llave recogida"] = {
203475,
},
["Drog Zero"] = {
203491,
},
["Jarra de drog"] = {
203501,
},
["Furia de Neltharion"] = {
214872,
},
["Alhajas de hielo negro"] = {
203533,
},
["Corazón del enjambre"] = {
364152,
},
["Energía caótica"] = {
214829,
},
["Alhajas de sello de elementium de noble"] = {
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
["Conejo de chistera"] = {
239560,
},
["Anillo de diamante negro eterno"] = {
203820,
},
["Grímpola prestigiosa"] = {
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
["Invocar runa trampa"] = {
204192,
},
["Rabia primigenia"] = {
289520,
},
["Seguidor: Mog'dorg el Marchito"] = {
204547,
},
["Seguidor: El Gran Akazamzarak"] = {
204570,
},
["Fragmentos crepitantes"] = {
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
["Vientos de fatalidad"] = {
214284,
335902,
},
["Abriendo alijo Sashj'tar"] = {
204992,
},
["Torrente del Vacío"] = {
214860,
},
["Descubriendo"] = {
205253,
216767,
},
["Eliminar control"] = {
205072,
},
["Mano dura de Archavon"] = {
205144,
},
["Matriz para marcar mecavínculo"] = {
205154,
209646,
},
["Vigía"] = {
382416,
},
["Estela de cenizas"] = {
209122,
214083,
},
["Golpe del Señor del Viento"] = {
214854,
},
["Escama del celador de la tierra"] = {
208571,
},
["Guadaña de Elune"] = {
205387,
},
["Regalo de Sheilun"] = {
214483,
},
["Espadas de Guerra de los Valarjar"] = {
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
["Gasa de batalla"] = {
205522,
},
["Furia de Odyn"] = {
214871,
},
["Garra Feroz"] = {
208602,
},
["Ataduras de nieve de Toravon"] = {
205658,
},
["Pirogénica de Alythess"] = {
205678,
},
["Relicario de almas"] = {
205702,
},
["Alma ígnea"] = {
337547,
},
["Ritual recurrente"] = {
205721,
},
["\"Sir Perrétez\""] = {
205751,
},
["Cordón de energía de Lethtendris"] = {
205753,
},
["Caperuza de desdén eterno"] = {
205797,
},
["Barra de energía ultradensa"] = {
205798,
},
["Quijotes de hueso de Traquesangre"] = {
205816,
},
["Bien abrillantado"] = {
205929,
},
["Soñoliento"] = {
427044,
},
["Llamada de lo salvaje"] = {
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
["La Belígera"] = {
206429,
},
["Ampolla de gas anestésico"] = {
206494,
},
["Alma oscurecedora"] = {
222207,
},
["Segar esencia"] = {
278501,
},
["Saquear G'Hanir corrupto"] = {
206859,
},
["Zapatos para la nieve ligeros como una pluma de Ullr"] = {
206889,
},
["Detalle de petricor"] = {
206902,
},
["Al'maiesh, la Cuerda de la Esperanza"] = {
211435,
},
["Erupción del Vacío"] = {
1310208,
},
["Consejo del Titán Oscuro"] = {
207271,
},
["Batalla final de Belo'vir"] = {
207277,
},
["Rugido de los siete leones"] = {
207280,
},
["Piedra de hechizo de Kel'danath"] = {
207862,
},
["Trinchador de almas"] = {
214740,
},
["Obra maestra de Xavaric"] = {
207428,
},
["Zancada de Aggramar"] = {
207438,
1221407,
},
["Sello titilador"] = {
207523,
},
["Diadema de fuego de dragón de Darckli"] = {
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
["Aumentando conocimiento"] = {
207586,
236302,
},
["Ilterendi, joya de la corona de Lunargenta"] = {
207587,
},
["Inmortalidad de Riscopáramo"] = {
207599,
},
["Fuerza de Ferren Marcus"] = {
207614,
},
["Ofrenda de la Val'kyr dorada"] = {
207628,
},
["Susurro de los Nathrezim"] = {
207633,
},
["Último aliento de Anund"] = {
215209,
},
["Disolver"] = {
335910,
},
["Cinidaria, la Simbionte"] = {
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
["Corcho descomunal"] = {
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
["Toque doloroso de las gemelas"] = {
207721,
},
["Llave de Kalyndras"] = {
207745,
},
["Corazón de piedra de Ayala"] = {
207767,
},
["Furia de Fujieda"] = {
207775,
},
["Ira de Ceann-Ar"] = {
207779,
},
["Ritual de los vientos"] = {
207781,
},
["Frasco de la noche solemne"] = {
215224,
},
["Guanteletes de escama tormentosa de Kakushan"] = {
207841,
},
["Intensidad ardiente"] = {
215813,
},
["Piedra lacrimal de Elune"] = {
207932,
},
["Edraith, ataduras de Aglaya"] = {
207943,
},
["Cólera de la Luz"] = {
208011,
214858,
},
["Controlando"] = {
251385,
263791,
272689,
},
["Golpe oscuro de Sacrolash"] = {
207952,
337111,
},
["Fragmento de El Exodar"] = {
207970,
},
["Ojo del Vacío Abisal"] = {
207994,
},
["Eclipse de Katsuo"] = {
208045,
},
["Bilis vil"] = {
281720,
},
["Secreto de Sephuz"] = {
208051,
234867,
},
["Brazaletes de asalto de Rhonin"] = {
208080,
},
["Estratagema intemporal"] = {
208091,
},
["Imagen de Kalec"] = {
208097,
},
["Toque ardiente de Koralon"] = {
208099,
},
["Agarre de lady Vashj"] = {
208146,
},
["Draugr, faja del rey eterno"] = {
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
["Muda intacta de Nazjatar"] = {
208207,
},
["Abalanzadores Ailuro"] = {
208209,
},
["Previsión de Norgannon"] = {
236373,
1221409,
},
["Resistencia de Skysec"] = {
208219,
},
["Sabiduría de Aman'thul"] = {
208220,
},
["Determinación dual"] = {
208228,
},
["Esencia de G'Hanir"] = {
214845,
},
["Promesa de Elune, diosa de la luna"] = {
208283,
},
["Hojas de Guerra Aldrachi"] = {
225107,
},
["Nidada del Formaferal"] = {
208319,
},
["Encierro eterno de Elize"] = {
208342,
},
["Voluntad de Valeera"] = {
208402,
},
["Furia desatada de Liadrin"] = {
208408,
},
["Andar del sátiro de las Sombras"] = {
208436,
},
["Invocar barca"] = {
258829,
},
["Envolturas de esponja vegetal"] = {
208681,
},
["Medallón de Gladiador"] = {
277179,
336126,
},
["Engaño del Señor del Terror"] = {
208692,
},
["Acrimonia de Al'Akir"] = {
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
336215,
},
["Núcleo cargado de Emalon"] = {
208741,
},
["Redención de Nobundo"] = {
208763,
},
["Restabilizadores elementales"] = {
208776,
},
["Nueva voluntad de Koltira"] = {
208782,
},
["Uvanimor, el Horripilante"] = {
208786,
},
["Máscara de fiesta encantada"] = {
208824,
},
["Locura de Streten"] = {
208821,
},
["Estabilizadores biónicos Mo'arg"] = {
208826,
},
["Inquina de los semigigantes"] = {
208827,
},
["Brebaje imperial de Gai Plin"] = {
208837,
},
["Cenedril, Reflejo de odio"] = {
208842,
},
["Maldad sin'dorei"] = {
208868,
},
["Observación fundamental"] = {
208878,
},
["Ofrenda de Veri'thas"] = {
208881,
},
["Purificar petrificación"] = {
208883,
},
["Máscara vudú de cazador de las Sombras"] = {
208884,
},
["Crear polvo de traición"] = {
208889,
},
["Boya"] = {
208890,
},
["Negación de los semigigantes"] = {
208892,
},
["Escarpines de caminocaso"] = {
208895,
},
["Esposas sanguinarias de Mannoroth"] = {
208908,
},
["Visión del centinela"] = {
208912,
},
["Entrega"] = {
311517,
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
["Tiempo acelerado"] = {
361428,
415089,
},
["Ojo de Tyr"] = {
209202,
214856,
},
["Grilletes de Bryndaor"] = {
209228,
},
["Tapa de cuerno para beber"] = {
209256,
},
["Falda mística del maestro de runas"] = {
209280,
},
["Cordón de infinidad"] = {
209311,
281263,
},
["Delirios de grandeza"] = {
209354,
},
["Intuición de Oneth"] = {
209405,
},
["Remedio Crin de Río"] = {
209418,
},
["Manillas encharcadas de piel verde"] = {
209420,
},
["Ataduras preeminentes del Rey del Sol"] = {
209450,
},
["Púa terrorífica"] = {
209496,
},
["Punta de hierro reluciente"] = {
209497,
},
["Púa consagrada"] = {
209498,
},
["Púa de llamas"] = {
209499,
},
["\"La Viliquia\""] = {
209501,
},
["Choquinator"] = {
209502,
},
["Fibrilla de alma"] = {
209507,
},
["Fibrilla inmaculada"] = {
209509,
},
["Marca acuosa"] = {
209510,
},
["Marca de Straszan"] = {
209511,
},
["Estribos de acero demoníaco"] = {
209563,
209564,
},
["Belígera"] = {
214870,
},
["Aro de ópalo de reina"] = {
209603,
209606,
209609,
},
["Colgante de ópalo de reina"] = {
209604,
209607,
209610,
},
["Sortija de rubí sombrío"] = {
209605,
209608,
209611,
},
["Boya de piedra Ley"] = {
209645,
},
["Vorágine cortante"] = {
214980,
},
["Sharas'dal, Cetro de las Mareas"] = {
209684,
},
["Colmillos del Devorador"] = {
209816,
},
["Reforzar"] = {
336010,
},
["Llave de la puerta de la celda"] = {
210097,
},
["Veraguardia"] = {
210132,
},
["Eliminando glifo"] = {
210212,
},
["Mezclando pigmento"] = {
210267,
},
["Polvos bloqueaextremidades"] = {
210276,
},
["Glifo de El camaleón feral"] = {
225532,
},
["El camaleón feral"] = {
210334,
},
["Flor otoñal"] = {
210343,
},
["Sígueme, dulce criaturita"] = {
210390,
},
["Jarabe de sueño de Ysera"] = {
210427,
},
["Energizar guardián"] = {
210523,
},
["Clamamareas del pretoriano"] = {
210604,
},
["Enfocador de Jonat, el Ancestro"] = {
210606,
},
["Songs of Battle"] = {
210608,
210653,
},
["Songs of Peace"] = {
210626,
210654,
},
["Songs of the Legion"] = {
210628,
210656,
},
["Voluntad inquebrantable de Muze"] = {
210632,
},
["Lechuza gavilana del norte"] = {
210665,
},
["Ekowraith, Creador de Mundos"] = {
210667,
},
["Búho celador volantón"] = {
210669,
},
["Ojo apagado"] = {
210671,
},
["Ojo odioso"] = {
210672,
},
["Ojo de inquisición"] = {
210673,
},
["Vástago del Sueño"] = {
210674,
},
["Vástago de la Pesadilla"] = {
210675,
},
["Medusa de las cloacas"] = {
210677,
},
["Jabato Cumbrelomo"] = {
210678,
},
["Jabato marrón"] = {
210679,
},
["Jabato negro"] = {
210680,
},
["Jabato taumatúrgico"] = {
210681,
},
["Roboalarma"] = {
210682,
},
["Joyatrón de imitación"] = {
210683,
},
["Cría roja"] = {
210690,
},
["Estirpe de línea Ley"] = {
210691,
},
["Bebé cuernoviejo"] = {
210694,
},
["Val'kyr Solnacida"] = {
210695,
},
["Vermisina Sinhueso"] = {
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
["Frenesí de Crinceniza"] = {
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
["Rapiña de Razelikh"] = {
210840,
337544,
},
["Mantón de Acherus"] = {
210852,
},
["Guardián serpiente de Vol'jin"] = {
210858,
},
["Espaldares de maestro de runas"] = {
210867,
},
["Kirel narak"] = {
210970,
},
["Bufas de piedra de obsidiana"] = {
210992,
},
["Máscara de reflejo exacto"] = {
211006,
},
["Resolución firme"] = {
318378,
},
["Estabilizar"] = {
435393,
},
["50 p. de maná antiguo"] = {
211161,
222929,
},
["Vaso de vino de arco"] = {
211171,
},
["Restitución del arzobispo Benedictus"] = {
211317,
},
["Soledad"] = {
221837,
},
["Mirada de la justicia"] = {
211557,
},
["Petardos encantados"] = {
211613,
},
["Recogiendo el Cráneo del Man'ari"] = {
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
["Salvador llameante"] = {
211830,
},
["Mano de Plata"] = {
211838,
216318,
},
["Glifo de Ojo del inquisidor"] = {
225554,
},
["Ojo del inquisidor"] = {
211900,
},
["Ojo de demonio"] = {
211911,
},
["Aluneth"] = {
211954,
},
["Kit de cervecero"] = {
211972,
},
["Furia Titánica"] = {
212009,
},
["Unísono"] = {
212123,
},
["Marcha de la Legión"] = {
212132,
},
["Odr, chal de los Ymirjar"] = {
212172,
337163,
},
["Sello de necrofantasía"] = {
212216,
},
["Incubando"] = {
318542,
},
["Qa'pla, orden de guerra en eredun"] = {
212278,
336830,
},
["Garra del superdepredador"] = {
212329,
},
["Glifo del Tridente"] = {
225543,
},
["Tridente"] = {
212343,
},
["Glifo de Gancho"] = {
225541,
},
["Cerveza de Hiro"] = {
212400,
},
["Glifo de Aracnofobia"] = {
225535,
},
["Aracnofobia"] = {
212408,
},
["Glifo de Némesis de Nesingwary"] = {
225536,
},
["Némesis de Nesingwary"] = {
212411,
},
["Glifo de Bengala antigravitatoria goblin"] = {
225539,
},
["Bengala antigravitatoria goblin"] = {
212452,
},
["Crear runa vil empírea"] = {
212510,
},
["Glifo de Hielo rajado"] = {
225522,
},
["Hielo rajado"] = {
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
["Guijarros"] = {
212634,
},
["Glifo de Guijarros"] = {
225552,
},
["Glifo de Titileo"] = {
225551,
},
["Titileo"] = {
212637,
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
["Matar al mensajero"] = {
212750,
},
["Ofrecer vino"] = {
212781,
},
["Granada clon"] = {
212849,
},
["Piedra de duelo inmaculada de Alimaña"] = {
212856,
},
["Piedra de duelo inmaculada de Elemental"] = {
212857,
},
["Piedra de duelo inmaculada de Magia"] = {
212858,
},
["Piedra de duelo inmaculada de Dragonante"] = {
212859,
},
["Piedra de duelo inmaculada de Volador"] = {
212860,
},
["Piedra de duelo inmaculada de Máquina"] = {
212861,
},
["Piedra de duelo inmaculada de Bestia"] = {
212862,
},
["Piedra de duelo inmaculada de Agua"] = {
212863,
},
["Piedra de duelo inmaculada de No-muerto"] = {
212864,
},
["Piedra de duelo inmaculada de Humanoide"] = {
212866,
},
["Amputadoras rojas ígneas"] = {
212875,
},
["Campo reluciente"] = {
212908,
},
["Fuerza de Sal'salabim"] = {
212935,
},
["Marcar para asesinar"] = {
212952,
},
["Lamento de Lana'thel"] = {
212974,
},
["Recogiendo los Colmillos de Crinceniza"] = {
212994,
},
["Restricción de Varo'then"] = {
213014,
},
["Cofre de ropa: ciudadanos de Dalaran"] = {
213031,
213035,
},
["Cofre de ropa: Núcleo de Magma"] = {
213032,
213037,
},
["Cofre de ropa: Teatro de Karazhan"] = {
213033,
213036,
},
["Toque prohibido del maestro oculto"] = {
213112,
},
["Viuda Colmillo de Sangre"] = {
213115,
},
["Infernal Llamarada Vil"] = {
213134,
},
["Visión oscura"] = {
310195,
},
["Salinfierno, cuerda del merodeador de la bruma"] = {
213154,
},
["Contemplasangre depredador"] = {
213158,
},
["Cazador Plumanívea"] = {
213163,
},
["Picoterrible luminoso"] = {
213164,
},
["Garfafilada veridiano"] = {
213165,
},
["Devorador de acero"] = {
213209,
},
["Recluta de la Sociedad Empírea"] = {
213226,
},
["Piedra de falla inestable"] = {
213258,
},
["Cama de mascotas"] = {
213337,
},
["Gran cuernoviejo del norte"] = {
213339,
},
["Infernal Bengala del Núcleo"] = {
213349,
},
["Infernal Trocescarcha"] = {
213350,
},
["Justicia absoluta de Akainu"] = {
213359,
},
["Brebaje vigorizante"] = {
269621,
},
["Envenenamiento por comida"] = {
213416,
217846,
},
["Lanzar glándula de telaraña"] = {
213481,
},
["Crear ganzúas"] = {
213485,
},
["Piedra de duelo inmaculada"] = {
213521,
},
["Brebaje avezado"] = {
213664,
224551,
},
["Estocada suave"] = {
213712,
},
["Crear gigante azul"] = {
213792,
},
["Crear gigante azulado"] = {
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
["Invocar gigante azulado"] = {
213813,
},
["Invocar gigante gris"] = {
213814,
},
["Arnés de can del Núcleo vil"] = {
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
["Orden demoníaca"] = {
214038,
},
["Bomba pesticida"] = {
214066,
},
["Mensaje cifrado"] = {
214079,
218892,
},
["Égida Arcana"] = {
1234424,
1234425,
1234426,
},
["Pacto de sangre del Impostor"] = {
214131,
},
["Antitoxina abisal"] = {
214140,
},
["Bomba de vórtice"] = {
224158,
},
["Última maldición de Kazzak"] = {
214225,
},
["Tempestades tormentosas"] = {
214260,
},
["Sigilo de invocación superior de Wilfred"] = {
214345,
337020,
},
["Esencia de pesadilla"] = {
214349,
},
["Cuerpo cristalino"] = {
214366,
},
["Poderío de Magtheridon"] = {
214403,
},
["Llamas asfixiantes"] = {
214449,
},
["Cristal Ley radiante"] = {
214482,
},
["Cordón de Maiev, sacerdotisa de la Luna"] = {
214484,
},
["Grilletes de entrenamiento de la familia Zoldyck"] = {
214569,
},
["Skjoldr, Santuario de Ivagont"] = {
214576,
},
["Captura de Xalan el Temible"] = {
214620,
},
["Entereza del Señor de la Guerra"] = {
214622,
},
["Inspiración de Dejahna"] = {
214633,
281456,
},
["Descarga de ébano"] = {
214851,
},
["Venda bendita"] = {
214689,
259483,
},
["Abrazo de Phyrix"] = {
234689,
},
["Ébano Glacial"] = {
214775,
},
["Pez de fondo hondasal"] = {
214791,
},
["Mi chispeante poni XL"] = {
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
["Flor de G'Hanir"] = {
223670,
},
["Rito de desvinculación"] = {
214953,
},
["Enfundado en Escarcha"] = {
214962,
},
["Burbuja gaseosa"] = {
214971,
},
["Restos mágicos"] = {
215043,
},
["Caída de los muros"] = {
215057,
},
["Orden de Tak'theritrix"] = {
215068,
},
["Impulsor del destino"] = {
215090,
},
["Vértebras de Naj'entus"] = {
215096,
},
["Matarreyes"] = {
215112,
},
["Baba coagulada"] = {
215120,
},
["Regurgitación fétida"] = {
215127,
},
["Estabilizando"] = {
247414,
},
["Ojos torrenciales de Raddon"] = {
215149,
},
["Hipogrifo olvidado hace tiempo"] = {
215159,
},
["Vigor del dios del Trueno"] = {
215176,
},
["Gema extraña"] = {
215193,
},
["Tela de araña en fase"] = {
215196,
},
["Reunir agua Arcana"] = {
215207,
},
["Embozo del Naglfar"] = {
215247,
},
["Seducción de madre Shahraz"] = {
236523,
},
["Ecos frágiles"] = {
215266,
},
["Tormenta enfurecida"] = {
215293,
215296,
},
["Cajón inadvertido"] = {
215329,
},
["Sombra en colapso"] = {
215467,
},
["Indumentaria: armadura de placas de Gladiador brutal"] = {
215490,
238953,
},
["Armamento de contendiente de Draenor"] = {
215536,
},
["Alatumba magistral"] = {
215545,
},
["Ratrotón"] = {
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
1244510,
1245248,
},
["Organizador de partículas"] = {
215751,
},
["Pedrín"] = {
215757,
},
["Flamaescama"] = {
215767,
},
["Mareas crecientes"] = {
242458,
},
["Matrona de diablillos - Construir diablillo al azar"] = {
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
["Atuendo de pirata de emergencia"] = {
215916,
},
["Libro de insultos parcialmente mordido"] = {
215935,
},
["Senda del Valarjar"] = {
215956,
},
["Curiosidad de Xavier"] = {
215957,
},
["Aura de objeto"] = {
216042,
},
["Indumentaria: cadena de la Cruzada Escarlata"] = {
216045,
},
["Indumentaria: escama de la Cruzada Escarlata"] = {
216046,
},
["Perseverancia del mártir de Ébano"] = {
216059,
},
["Ardilla mecánica de bomba"] = {
216085,
},
["Foco de ritual"] = {
346447,
},
["Piedra de alma Nocheterna"] = {
233621,
},
["Estofado con patatas"] = {
216333,
},
["Costillar"] = {
216347,
},
["Bombardeo Arcano"] = {
332892,
},
["Crédito de muerte"] = {
228175,
314808,
319926,
331854,
345728,
},
["Imbuir de Luz"] = {
251479,
},
["\"Tercer aliento\""] = {
216431,
},
["Poción marina"] = {
216468,
},
["La apuesta de la Llama Negra"] = {
216506,
},
["Gafas birratizadoras XL"] = {
216526,
},
["Bendición de orador del agua"] = {
216528,
},
["Indumentaria: conjunto de placas de Gladiador belicista"] = {
216541,
216542,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador belicista"] = {
216543,
216544,
},
["Indumentaria: conjunto escamado de Gladiador belicista"] = {
216545,
216546,
},
["Indumentaria: armadura de cota guarnecida de Gladiador belicista"] = {
216547,
216548,
},
["Indumentaria: armadura de anillas de Gladiador belicista"] = {
216549,
216550,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador belicista"] = {
216551,
216552,
},
["Indumentaria: armadura de piel de hierro de Gladiador belicista"] = {
216553,
216554,
},
["Indumentaria: armadura de cuero de Gladiador belicista"] = {
216555,
216556,
},
["Indumentaria: armadura de seda de Gladiador belicista"] = {
216557,
216558,
},
["Indumentaria: armadura de satén de Gladiador belicista"] = {
216559,
216560,
},
["Indumentaria: armadura de tejido vil de Gladiador belicista"] = {
216561,
216562,
},
["Indumentaria: armadura de anillas de Combatiente primigenio"] = {
216565,
216566,
},
["Indumentaria: armadura de pellejo de dragón de Combatiente primigenio"] = {
216567,
216568,
},
["Indumentaria: conjunto de placas de tinieblas de Combatiente primigenio"] = {
216569,
216570,
},
["Indumentaria: armadura de tejido vil de Combatiente primigenio"] = {
216571,
216572,
},
["Indumentaria: armadura de piel de hierro de Combatiente primigenio"] = {
216573,
216574,
},
["Indumentaria: armadura de cuero de Combatiente primigenio"] = {
216575,
216576,
},
["Indumentaria: conjunto de placas de Combatiente primigenio"] = {
216577,
216578,
},
["Indumentaria: armadura de cota guarnecida de Combatiente primigenio"] = {
216579,
216580,
},
["Indumentaria: armadura de satén de Combatiente primigenio"] = {
216581,
216582,
},
["Indumentaria: conjunto escamado de Combatiente primigenio"] = {
216583,
216584,
},
["Indumentaria: armadura de seda de Combatiente primigenio"] = {
216585,
216586,
},
["Indumentaria: armadura de anillas de Gladiador primigenio"] = {
216587,
216588,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador primigenio"] = {
216589,
216590,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador primigenio"] = {
216591,
216592,
},
["Indumentaria: armadura de tejido vil de Gladiador primigenio"] = {
216593,
216594,
},
["Indumentaria: armadura de piel de hierro de Gladiador primigenio"] = {
216595,
216596,
},
["Indumentaria: armadura de cuero de Gladiador primigenio"] = {
216597,
216598,
},
["Indumentaria: conjunto de placas de Gladiador primigenio"] = {
216599,
216600,
},
["Indumentaria: armadura de cota guarnecida de Gladiador primigenio"] = {
216601,
216602,
},
["Indumentaria: armadura de satén de Gladiador primigenio"] = {
216603,
216604,
},
["Indumentaria: conjunto escamado de Gladiador primigenio"] = {
216605,
216606,
},
["Indumentaria: armadura de seda de Gladiador primigenio"] = {
216607,
216608,
},
["Indumentaria: armadura de anillas de Combatiente belicista"] = {
216610,
216611,
},
["Indumentaria: armadura de pellejo de dragón de Combatiente belicista"] = {
216612,
216613,
},
["Indumentaria: conjunto de placas de tinieblas de Combatiente belicista"] = {
216614,
216615,
},
["Indumentaria: armadura de tejido vil de Combatiente belicista"] = {
216616,
216617,
},
["Indumentaria: armadura de piel de hierro de Combatiente belicista"] = {
216618,
216619,
},
["Indumentaria: armadura de cuero de Combatiente belicista"] = {
216620,
216621,
},
["Indumentaria: conjunto de placas de Combatiente belicista"] = {
216622,
216623,
},
["Indumentaria: armadura de cota guarnecida de Combatiente belicista"] = {
216624,
216625,
},
["Indumentaria: armadura de satén de Combatiente belicista"] = {
216626,
216627,
},
["Indumentaria: conjunto escamado de Combatiente belicista"] = {
216628,
216629,
},
["Indumentaria: armadura de seda de Combatiente belicista"] = {
216630,
216631,
},
["Indumentaria: armadura de anillas de Combatiente salvaje"] = {
216632,
216633,
},
["Indumentaria: armadura de pellejo de dragón de Combatiente salvaje"] = {
216634,
216635,
},
["Indumentaria: conjunto de placas de tinieblas de Combatiente salvaje"] = {
216636,
216637,
},
["Indumentaria: armadura de tejido vil de Combatiente salvaje"] = {
216638,
216639,
},
["Indumentaria: armadura de piel de hierro de Combatiente salvaje"] = {
216640,
216641,
},
["Indumentaria: armadura de cuero de Combatiente salvaje"] = {
216642,
216643,
},
["Indumentaria: conjunto de placas de Combatiente salvaje"] = {
216644,
216645,
},
["Indumentaria: armadura de cota guarnecida de Combatiente salvaje"] = {
216646,
216647,
},
["Indumentaria: armadura de satén de Combatiente salvaje"] = {
216648,
216649,
},
["Indumentaria: conjunto escamado de Combatiente salvaje"] = {
216650,
216651,
},
["Indumentaria: armadura de seda de Combatiente salvaje"] = {
216652,
216653,
},
["Indumentaria: armadura de anillas de Gladiador salvaje"] = {
216654,
216655,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador salvaje"] = {
216656,
216657,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador salvaje"] = {
216658,
216659,
},
["Indumentaria: armadura de tejido vil de Gladiador salvaje"] = {
216660,
216661,
},
["Indumentaria: armadura de piel de hierro de Gladiador salvaje"] = {
216662,
216663,
},
["Indumentaria: armadura de cuero de Gladiador salvaje"] = {
216664,
216665,
},
["Indumentaria: conjunto de placas de Gladiador salvaje"] = {
216666,
216667,
},
["Indumentaria: armadura de cota guarnecida de Gladiador salvaje"] = {
216668,
216669,
},
["Indumentaria: armadura de satén de Gladiador salvaje"] = {
216670,
216671,
},
["Indumentaria: conjunto escamado de Gladiador salvaje"] = {
216672,
216673,
},
["Indumentaria: armadura de seda de Gladiador salvaje"] = {
216674,
216675,
},
["Arsenal: armas de Combatiente primigenio"] = {
216729,
216730,
},
["Arsenal: armas de Combatiente belicista"] = {
216731,
216732,
},
["Arsenal: armas de Combatiente salvaje"] = {
216733,
216734,
},
["Arsenal: armas de Gladiador primigenio"] = {
216735,
216736,
},
["Arsenal: armas de Gladiador salvaje"] = {
216738,
216739,
},
["Arsenal: armas de Gladiador belicista"] = {
216740,
216741,
},
["Poción de desafío"] = {
216802,
},
["Poción de invisibilidad trivial"] = {
216805,
},
["Poción de sentidos agudizados"] = {
216810,
},
["Celemín de manzanas"] = {
216827,
},
["Sedante temporal"] = {
216867,
},
["Frasco de maná de Kel'danath"] = {
216918,
},
["Internal Only - Crear tropas de brujos"] = {
216989,
},
["Escrito de ilusiones - Azeroth"] = {
217151,
},
["Movimiento lunar"] = {
217153,
281521,
},
["Desenredar"] = {
217165,
},
["Escrito de ilusiones - Terrallende"] = {
217171,
},
["Escrito de ilusiones - Rasganorte"] = {
217172,
},
["Escrito de ilusiones - Cataclismo"] = {
217173,
},
["Escrito de ilusiones - Señores elementales"] = {
217174,
},
["Escrito de ilusiones - Pandaria"] = {
217175,
},
["Escrito de ilusiones - Secretos del Shadopan"] = {
217177,
},
["Escrito de ilusiones - Draenor"] = {
217180,
},
["Cría de raya látigo"] = {
217218,
},
["Ilusión: fuego solar"] = {
217257,
},
["Ilusión: escarcha de alma"] = {
217258,
},
["Ilusión: resguardo de hojas"] = {
217261,
},
["Ilusión: coloso"] = {
217265,
},
["Ilusión: marca de Sombraluna"] = {
217267,
},
["Ilusión: marca de los Mano Destrozada"] = {
217269,
},
["Ilusión: marca de los Foso Sangrante"] = {
217270,
},
["Ilusión: marca de los Roca Negra"] = {
217271,
},
["Golpeado por el trueno"] = {
376238,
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
["Bebidas espirituosas de espíritu"] = {
217461,
},
["Mirada de Collidus el Vigía"] = {
217473,
},
["Artesana tormentosa"] = {
217481,
},
["Cerveza negra Gordok"] = {
217489,
},
["Fragmento de la Prisión del Traidor"] = {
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
["Trituración de cristal"] = {
217613,
},
["Envoltura de invierno de Ovyd"] = {
217634,
},
["Escrito de ilusiones: secretos del Shadopan"] = {
217651,
},
["Escrito de ilusiones: Draenor"] = {
217655,
},
["Solicitar visita del maestro"] = {
217668,
},
["Lanzar salchicha"] = {
217685,
},
["Refrigerio conjurado de Meryl"] = {
217687,
},
["Gorro salchicha famoso de Gravil Trenzadorada"] = {
217708,
},
["Capa de llamas viles"] = {
217735,
},
["Ilusión: runa de cuchilla de hielo"] = {
217776,
},
["Recuperar a Fu Zan"] = {
217814,
},
["Cebo hipermagnético"] = {
217835,
},
["Sardina aurífaga"] = {
217836,
},
["Pegote de superadhesivo"] = {
217837,
},
["Generador de microvórtices"] = {
217838,
},
["Cristal de los deseos"] = {
217839,
},
["Agente de enlace alquímico"] = {
217840,
},
["Varita de succión"] = {
217841,
},
["Estrella marina con hilo"] = {
217842,
},
["Aparato agarrador diminuto"] = {
217844,
},
["Disfraz exquisito de Grommash"] = {
217917,
},
["Portal para mascotas de bolsillo"] = {
218078,
},
["Disfraz de alma en pena"] = {
218131,
},
["Derrumbe solar"] = {
225134,
},
["Desbloqueo de rabioso Marchito"] = {
218195,
},
["Drenar energía"] = {
293024,
},
["Fragmento de piedra Ley reconfortante"] = {
218252,
},
["Sortija de susurros apaciguadores"] = {
218254,
},
["Desbloqueo de furibundo de maná"] = {
218259,
},
["Desbloqueo de mirahechizos"] = {
218270,
},
["Desbloquear llamaestrellas"] = {
218271,
},
["Chuchería para mascotas ominosa"] = {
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
["Espíritu del águila"] = {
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
["Indumentaria: armadura de placas de forja vil"] = {
218766,
},
["Indumentaria: armadura de malla de anillas viles"] = {
218767,
},
["Indumentaria: armadura de cuero de sayo vil"] = {
218768,
},
["Indumentaria: armadura de tela imbuida de vileza"] = {
218769,
},
["Forjado vil"] = {
218772,
},
["Vigilia Picaestrella"] = {
218844,
},
["Cebo Arcano"] = {
218861,
},
["Barril giratorio"] = {
431883,
},
["Glifo de Caparazón carmesí"] = {
225525,
},
["Caparazón carmesí"] = {
218983,
},
["Glifo de Caparazón helado"] = {
225524,
},
["Caparazón helado"] = {
218991,
},
["Marca del centinela"] = {
219064,
},
["Glifo de Sendero del bosque"] = {
225533,
},
["Sendero del bosque"] = {
219094,
},
["12.º aniversario de WoW"] = {
219159,
},
["Glifo de Establo temible"] = {
225538,
},
["Establo temible"] = {
219184,
},
["Glifo de Maleficio de alimaña"] = {
225550,
},
["Maleficio de alimaña"] = {
219214,
},
["Picado de águila"] = {
390241,
},
["Grimorio de shivarra"] = {
219437,
225556,
},
["Grimorio de Señor del Vacío"] = {
219446,
225558,
},
["Grimorio de abisal"] = {
219460,
225553,
},
["Grimorio de guardia de cólera"] = {
219468,
225559,
},
["Relámpago crepitante del buey"] = {
219511,
},
["Glifo de Relámpago crepitante del buey"] = {
232274,
},
["Relámpago crepitante de la grulla"] = {
219514,
},
["Insignia Valarjar"] = {
219527,
228617,
240032,
241226,
1249738,
},
["Insignia de tejesueños"] = {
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
["Insignia de la tribu Monte Alto"] = {
219530,
228615,
240035,
241224,
1249742,
},
["Insignia de Celadora"] = {
219531,
228618,
240036,
241221,
1249736,
},
["Insignia de los Caídos de la Noche"] = {
219532,
228616,
240037,
241225,
1249739,
},
["Glifo de Gracia de Yu'lon"] = {
225547,
},
["Gracia de Yu'lon"] = {
219558,
},
["Glifo de Abrasar"] = {
225546,
},
["Glifo de Proporciones polimórficas"] = {
225545,
},
["Proporciones polimórficas"] = {
219632,
},
["Desvanecimiento fantasmal"] = {
219670,
},
["Glifo de Destello cegador"] = {
225549,
},
["Cráneo de demonio"] = {
219708,
},
["Almas vilificadas"] = {
219714,
},
["Glifo de Almas tocadas por el maná"] = {
225529,
},
["Almas tocadas por el maná"] = {
219746,
},
["Hechizo de cobertura de rama cristalizada"] = {
219773,
},
["Cetro de Sargeras"] = {
219839,
},
["Luz de A'dal"] = {
219840,
},
["Cristal de enfoque vil"] = {
219871,
},
["Plantar semilla de sueño"] = {
224471,
},
["Banquete de Los Bajos Fondos"] = {
220021,
},
["Arnés de ratrotón"] = {
220123,
},
["Alas baldías"] = {
220158,
},
["Plátanos de oro"] = {
220181,
},
["Invocar engendro de luz"] = {
220193,
},
["Plan maestro"] = {
220195,
},
["Arneses de ratrotón"] = {
220229,
},
["Glifo de Alas viles"] = {
225527,
},
["Alas viles"] = {
220230,
},
["Alas andrajosas"] = {
220231,
},
["Tortugas de guerra mutantes jóvenes"] = {
220236,
},
["Carnaza vil"] = {
220237,
},
["Glifo de Enemigos viles"] = {
225528,
},
["Enemigos viles"] = {
220241,
},
["Glifo de Enemigos de las Sombras"] = {
225530,
},
["Enemigos de las Sombras"] = {
220245,
},
["Liberador de crocoliscos"] = {
220253,
},
["Silbato estridador"] = {
220260,
},
["Contrato vinculante con diablillos"] = {
220265,
},
["Contrato de Hermana Viuda"] = {
220266,
},
["Varita de maná salvaje"] = {
220273,
},
["Glifo de Consunción"] = {
225548,
},
["Invocar ignoto"] = {
220287,
},
["Combinación"] = {
393995,
},
["Atraer a Jorhuttam"] = {
220497,
},
["Manta de silla de montar Tótem Sangriento"] = {
220510,
220511,
},
["Emanación de los vientos"] = {
220584,
},
["Ánima Retorcida de Almas"] = {
220645,
},
["Runas del oscurecimiento"] = {
220651,
},
["Garfio del Segador de Huesos"] = {
220655,
},
["Apariencia del Caminamuerte"] = {
220658,
},
["Baluarte del Celador de Hierro"] = {
220662,
},
["El florecimiento solar"] = {
220663,
},
["Zapatos escurridizos"] = {
220664,
},
["Polvo de humo"] = {
220665,
},
["Pluma del Espíritu de la Luna"] = {
220670,
},
["Marca del guardián del claro"] = {
220676,
},
["Bellota del infinito"] = {
220679,
},
["Diseños del Gran Arquitecto"] = {
220681,
},
["Cuchillos debilitadores"] = {
220682,
},
["Notas de Syriel Cascadacrecida: Guardacuervos"] = {
220683,
},
["Último Aliento del Bosque"] = {
220684,
},
["La Carga del Lanomántico"] = {
220688,
},
["Diseño de las Estrellas"] = {
220690,
},
["Cristal de Llama Perpetua"] = {
220691,
},
["Leyenda del Rey Mono"] = {
220692,
},
["Aliento de la Serpiente Inmortal"] = {
220693,
},
["El Puño de Tormenta"] = {
220694,
},
["Secretos Perdidos del vigía"] = {
220696,
},
["Chispa del Exarca Caído"] = {
220699,
},
["Corazón de la Corrupción"] = {
220701,
},
["Escrituras del Fin"] = {
220703,
},
["Bastón de los Natoluz"] = {
220705,
224310,
},
["Garra de N'Zoth"] = {
220706,
},
["El Código del Hueso Roto"] = {
220708,
},
["Tomo de venenos de otro mundo"] = {
220709,
},
["Códice Perdido de los Amani"] = {
220710,
},
["La maza de guerra de Shirvallah"] = {
220712,
},
["Espiral de la reina ahogada"] = {
220715,
},
["Rito del verdugo"] = {
220718,
},
["Rostro del Primer Heraldo"] = {
220724,
},
["Página de diario de Aponi"] = {
220726,
},
["La Joya Ardiente de Sargeras"] = {
220729,
},
["Strom'kar, la Rompehojas"] = {
220731,
},
["Los matadragones"] = {
220732,
228132,
},
["Sangre ardiente del Rompemundos"] = {
220734,
},
["Pergamino de teletransporte: Ravenholdt"] = {
220746,
},
["Teletransporte a: Niskara"] = {
220767,
},
["Cajón sospechoso"] = {
220856,
},
["Marcar misión de cámara saqueada de pícaro"] = {
220965,
221763,
221765,
},
["Reformando"] = {
260384,
},
["Invocar a Timolain"] = {
221259,
},
["Un par de gafas diminutas"] = {
221346,
},
["Sondaluz"] = {
221477,
},
["Alarido de los muertos - Construir tropa aleatoria"] = {
221518,
},
["Brebaje Pasopresto"] = {
221526,
},
["Brebaje cantacielos"] = {
221543,
},
["Brebaje de corazón recio"] = {
221544,
},
["Brebaje de tripa burbujeante"] = {
221545,
},
["Brebaje llenapulmones"] = {
221547,
},
["Brebaje de caminante del mar"] = {
221548,
},
["Brebaje de pesoligero"] = {
221549,
},
["Brebaje de volteretas"] = {
221550,
},
["Brebaje de encantanutrias"] = {
221558,
},
["Vientos esmeralda"] = {
221585,
},
["Ensalmo"] = {
221628,
},
["Fanático de la Horda"] = {
221683,
},
["Entusiasta de la Alianza"] = {
221684,
},
["Bálsamo de plata"] = {
221690,
},
["Furia del dios salvaje"] = {
221695,
},
["Sacrificador"] = {
221767,
},
["Escribiendo una leyenda"] = {
221777,
},
["Instinto sanguinario"] = {
221786,
},
["Enjambre de peste"] = {
221811,
},
["Ciclón atormentador"] = {
221845,
},
["Fuego fatuo purificador"] = {
221992,
},
["Transmutante"] = {
221906,
},
["Vermizo desvinculado"] = {
221907,
},
["Buhogatito acechante"] = {
221908,
},
["Intrépido"] = {
222040,
},
["Apéndices espantosos"] = {
222167,
},
["Icor volátil"] = {
222187,
},
["Trotador de bronce prestigioso"] = {
222202,
},
["Jugar con cerillas"] = {
222206,
},
["Trotador real prestigioso"] = {
222236,
},
["Trotador del bosque prestigioso"] = {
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
["Rectitud de albaluz"] = {
222268,
},
["Guía de La Vorágine"] = {
222269,
},
["Caminante nemoroso"] = {
222270,
},
["Resentimiento"] = {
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
["Brujería sin sentido"] = {
222276,
},
["Cristal de maná antiguo"] = {
222333,
233126,
},
["Fragmentos de maná antiguo"] = {
222334,
},
["Gema de maná antiguo"] = {
222335,
222336,
},
["Cofre de ropa: atuendos festivos desechables"] = {
222367,
},
["Leyenda no escrita"] = {
222408,
},
["Reflejo sombrío"] = {
222478,
},
["Aliados de la Naturaleza"] = {
222512,
},
["Bendición de la sede"] = {
222578,
},
["Cuerno vrykul Tronaforjado"] = {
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
["Cuestión de Ketchum"] = {
222898,
},
["Favor del recuperador"] = {
222851,
},
["Favor del buscador de maná"] = {
222852,
},
["Favor del cazasangre"] = {
222853,
},
["Espejo de Narcissa"] = {
222907,
},
["100 p. de maná antiguo"] = {
222942,
},
["300 p. de maná antiguo"] = {
222945,
},
["150 p. de maná antiguo"] = {
222947,
},
["200 p. de maná antiguo"] = {
222950,
},
["Baliza de telemancia avanzada"] = {
222978,
},
["Habitante de las profundidades"] = {
223018,
},
["Zarpa hambrienta"] = {
223027,
},
["Remanente Arcano de Falanaar"] = {
223041,
241232,
},
["Bestiecita fluvial"] = {
223110,
},
["Adorno prismático"] = {
223143,
},
["Corvo de cangrejo"] = {
223303,
},
["Cría de murciélago de fuego"] = {
223339,
},
["Caballo de guerra gilneano sañoso"] = {
223341,
},
["Triciclo de guerra sañoso"] = {
223354,
},
["Corgnelius"] = {
223359,
},
["Zancudo de guerra sañoso"] = {
223363,
},
["Bentónico"] = {
223409,
},
["Retorno de baliza de telemancia móvil"] = {
223444,
},
["Máscara de fiesta casera"] = {
223446,
},
["Tótem caído del cielo"] = {
223493,
},
["Arnés de guerra Cuerno del Cielo"] = {
223497,
},
["Arnés de guerra Crin de Río"] = {
223498,
},
["Arnés de guerra Tótem Sangriento"] = {
223499,
},
["Arnés de guerra Monte Alto"] = {
223500,
},
["Ídolo puñobrul"] = {
223594,
},
["Lanzar llama de arco"] = {
223549,
},
["Bayas espirituales"] = {
223573,
},
["Elekk de guerra sañoso"] = {
223578,
},
["Fruta solar"] = {
223595,
},
["Bayas oníricas"] = {
223602,
},
["Propagador vil de bolsillo"] = {
223639,
},
["Gafas de espionaje elegantes"] = {
223665,
},
["Talloespino"] = {
223667,
},
["Flor de la Arboleda de los Sueños perfecta"] = {
223676,
},
["75 p. de maná antiguo"] = {
223677,
},
["Polen de flor solar"] = {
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
["Blasón de matanza"] = {
223754,
223757,
},
["Blasón de devastación"] = {
223755,
223758,
},
["Fallas dimensionales avanzadas"] = {
223805,
},
["Extractor de madera mecanizado"] = {
223814,
},
["Roca mascota"] = {
223839,
},
["Llamar a asesinos"] = {
223874,
},
["Songs of the Horde"] = {
223937,
223940,
},
["Songs of the Alliance"] = {
223938,
223941,
},
["Aumento profanado"] = {
224001,
284307,
},
["Estampida de demosaurio"] = {
224059,
},
["Luz de vela"] = {
441994,
},
["Mordedura de demosaurio"] = {
224073,
},
["Correa de choque de demosaurio"] = {
224076,
},
["Marca de la cierva"] = {
224123,
},
["Pujanza de ettin"] = {
224164,
},
["Infusión del Maestro de caza"] = {
224169,
},
["Medusa"] = {
1272858,
},
["Devastación Ley"] = {
224199,
},
["Owen Test"] = {
224300,
},
["Florecimiento solar"] = {
224301,
},
["Crear objeto - Pellejo pestilente de Nythendra"] = {
224308,
},
["Tótem inacabado"] = {
224309,
},
["Urna funeraria encantada"] = {
224379,
},
["Notas de investigación de Krytos"] = {
224380,
},
["Cristal de línea Ley volátil"] = {
224381,
},
["Piedra infinita"] = {
224382,
},
["Elekk de peluche de recuerdo"] = {
224397,
},
["Raptor de peluche de recuerdo"] = {
224401,
},
["Escriba de la corte"] = {
224403,
},
["Comida de demosaurio"] = {
224412,
},
["Brebaje añejo para botas de piedra ígnea"] = {
224489,
},
["1 p. de maná antiguo"] = {
224531,
224533,
},
["3 p. de maná antiguo"] = {
224534,
},
["5 p. de maná antiguo"] = {
224535,
},
["Azotador de la Pesadilla"] = {
224536,
},
["Crear armamento"] = {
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
["+15 en pesca"] = {
224781,
},
["Antárbol de la Pesadilla"] = {
224786,
},
["Tratado sobre Verdad"] = {
224791,
},
["Montón de trozos y huesos - Construir aberración"] = {
224813,
},
["Faja de protoescama prístina"] = {
224837,
},
["Crédito - Esencia del verdugo"] = {
224875,
},
["Eco de Falanaar"] = {
224989,
},
["Proyección de una futura fal'dorei"] = {
224992,
},
["Potenciación de Iridi"] = {
224999,
},
["Lanzamiento de araña"] = {
225000,
},
["¡Arañas!"] = {
329177,
},
["Ver lo que quieres ver"] = {
225021,
},
["Electrocutar bichos"] = {
225022,
},
["Caparazón viviente"] = {
225033,
},
["Aegisjalmur, los guardabrazos del sobrecogimiento"] = {
225036,
},
["Ola de choque cristalina"] = {
225123,
},
["Acelerando"] = {
225125,
},
["¡Pastel delicioso!"] = {
225126,
},
["Flagelo Arcano"] = {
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
["Presciencia"] = {
225139,
},
["Contrato infernal"] = {
225140,
},
["Ira vil enloquecida"] = {
225141,
},
["Pacto nefario"] = {
225142,
},
["Ver lo que no quieres ver"] = {
225151,
},
["Trampa para dedos de Frizzo"] = {
225155,
281262,
},
["Pacto de diablillos"] = {
225167,
},
["Lápida de necrófago"] = {
225173,
},
["Baliza Lengua de Ceniza"] = {
225179,
},
["Corteza encantada"] = {
225181,
},
["Órdenes de arqueros"] = {
225182,
},
["Juramento del iniciado del buey"] = {
225185,
},
["Juramento del escudero"] = {
225186,
},
["Votos del acólito"] = {
225187,
},
["Cartel de \"Se busca bandido\""] = {
225188,
},
["Marca terrestre"] = {
225189,
},
["Sortija de aspirante con runas"] = {
225190,
},
["Benax"] = {
225200,
},
["Fusión de comida"] = {
225405,
225406,
},
["Portal de ciudad: Shala'nir"] = {
225428,
},
["Portal de ciudad: Sashj'tar"] = {
225434,
},
["Portal de ciudad: Kal'delar"] = {
225435,
},
["Portal de ciudad: Faronaar"] = {
225436,
},
["Portal de ciudad: Lian'tril"] = {
225440,
},
["Extraer sangre de Sargeras"] = {
225443,
},
["Cargar bomba de hechizo"] = {
225513,
},
["Glifo de Cierva"] = {
225531,
},
["Glifo de Flor otoñal"] = {
225534,
},
["Insignia de honor"] = {
225567,
},
["Parloteo de Thal'kiel - Invocación de cráneo"] = {
225633,
225634,
225636,
225639,
225640,
225641,
},
["Squirky"] = {
225663,
1294165,
},
["Calidad mejorada"] = {
225669,
},
["Promesas de N'ero"] = {
225683,
},
["Múrloc de peluche de recuerdo"] = {
225688,
},
["Engañifo"] = {
225761,
},
["Hipogrifo de pluma Ley"] = {
225765,
},
["Mojo extradenso"] = {
225798,
},
["Crear cuenca de maná"] = {
225819,
},
["Crear ducha Arcana"] = {
225821,
},
["Chispeante"] = {
245987,
},
["Desplegar esfera de Luz"] = {
225824,
},
["Apertura de polvera"] = {
225828,
},
["Fuego fatuo Resplandor nocturno"] = {
225832,
},
["Sueño lúcido"] = {
278513,
378935,
},
["Prospección en masa de piedra Ley"] = {
225902,
},
["Prospección en masa de pizarra vil"] = {
225904,
},
["Poste furioso"] = {
226040,
},
["Simetría de shivarra"] = {
226045,
},
["Poste feliz"] = {
226047,
},
["Poste pensativo"] = {
226048,
},
["Vial de pringue verde"] = {
226175,
},
["Códice de la mente tranquila"] = {
226241,
226248,
227239,
227240,
311424,
324029,
},
["Eliminador de gran estropicio"] = {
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
["Llama de alma de escarmiento"] = {
226329,
},
["Dominando"] = {
326260,
345180,
},
["Esfera de sabiduría maravillosa"] = {
226682,
},
["El Hundimiento"] = {
226812,
},
["Cervato rescatado"] = {
226813,
},
["Lanzacartuchos explosivos magnetizados"] = {
226841,
},
["Objeto - Proc de agilidad"] = {
226990,
},
["Chispa Ley"] = {
231941,
},
["Neutralizar energías anómalas"] = {
227039,
},
["Escrito de la mente tranquila"] = {
227043,
},
["Legionario Murky"] = {
227051,
},
["Capitán caballero Murky"] = {
227052,
},
["Bomba de hechizo cargada"] = {
227092,
},
["Dientenieve"] = {
227093,
},
["Silbato de maestro de vuelo"] = {
248906,
253937,
},
["Mano inicial"] = {
227388,
233428,
},
["Nuevo crecimiento"] = {
227409,
},
["Poción de amor n.º 13"] = {
227412,
},
["Imbuir de maná"] = {
227414,
},
["Vendaval de llamas"] = {
231952,
},
["Escrito de la mente clara"] = {
227561,
},
["Códice de la mente clara"] = {
227562,
227564,
},
["Piedra adivinatoria de maná"] = {
227723,
},
["Montón de maná antiguo fulgurante"] = {
227729,
},
["Ritual del trueno"] = {
230222,
},
["Abanico de seis plumas"] = {
227868,
},
["Cuerno de Gjallar"] = {
227953,
},
["Tortuga de guerra arcadia"] = {
227956,
},
["Llamita ígnea"] = {
227964,
},
["Dragón de tormenta de Gladiador vindicativo"] = {
227986,
},
["Dragón de tormenta de Gladiador intrépido"] = {
227988,
},
["Dragón de tormenta de Gladiador cruel"] = {
227989,
},
["Dragón de tormenta de Gladiador feroz"] = {
227991,
},
["Dragón de tormenta de Gladiador fiero"] = {
227994,
},
["Dragón de tormenta de Gladiador dominante"] = {
227995,
},
["Sobras"] = {
240064,
},
["Favor del Vacío"] = {
228139,
},
["Observar el cosmos"] = {
228140,
},
["Incensario gigante de Marfisi"] = {
228141,
},
["Tablilla Arcana de Falanaar"] = {
228211,
241228,
},
["Resolviendo el rompecabezas"] = {
228214,
},
["Recogiendo muestra"] = {
228271,
},
["Huevo personal"] = {
228290,
},
["Escudo de Krota"] = {
228323,
},
["Glifo de Trueno fulminante"] = {
228381,
},
["Trueno fulminante"] = {
228379,
},
["Marca del pellejo pesado"] = {
228402,
228403,
228404,
},
["Marca de la sacerdotisa anciana"] = {
228408,
228409,
228410,
},
["Marca del soldado adiestrado"] = {
228405,
228406,
228407,
},
["Acceso a las Ruinas de Falanaar"] = {
228411,
},
["Energía estabilizada"] = {
228450,
},
["Sabor a maná"] = {
228461,
},
["Sello de Melandrus"] = {
228462,
},
["Brysngamen, torques de Helheim"] = {
228463,
},
["Fragmentos de poder"] = {
228467,
228468,
},
["Corazón de demonio llameante"] = {
228483,
},
["Corazón de demonio enigmático"] = {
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
["Mostrar sigilo"] = {
228886,
},
["Raya aguaoscura"] = {
228919,
},
["Busto parlante de Aargoss"] = {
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
["Cría de snóbold"] = {
229091,
},
["Enjambrista nerubiano"] = {
229092,
},
["Rabiosillo de magma"] = {
229093,
},
["Protocría vinculahierro"] = {
229094,
},
["Servidor Runaforjado"] = {
229095,
},
["Cachorro del Sagrario"] = {
229096,
},
["Rabiosillo invernal"] = {
229097,
},
["Quiebrazotador"] = {
229098,
},
["Ultratonque G0-R41-0N"] = {
229099,
},
["Tentáculo trepador"] = {
229100,
},
["Astihueso"] = {
229101,
},
["Vahofétido"] = {
229103,
},
["Vástago Almarrota"] = {
229104,
},
["Bracero necrófago"] = {
229105,
},
["Alma perversa"] = {
229106,
},
["Colocando resguardo"] = {
229170,
},
["Runa vantus: Odyn"] = {
229174,
229177,
229180,
229183,
},
["Runa vantus: Guarm"] = {
229175,
229178,
229181,
229184,
},
["Runa vantus: Helya"] = {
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
["Lanzar orbe de telemancia"] = {
229213,
230839,
231094,
},
["Otorgar recursos de la sede (200)"] = {
229238,
},
["Disfraz de Lenguavermis"] = {
229332,
231046,
},
["Ban-Lu, compañero de los Grandes Maestros"] = {
229385,
},
["Lobohalcón leal de los Maestros de caza"] = {
229386,
},
["Destructor de estirpe vil de los Señores de la Muerte"] = {
229387,
},
["Vermis de guerra sanguinaria de los Señores de la batalla"] = {
229388,
},
["Armar a ciudadano rebelde"] = {
233234,
},
["Lobohalcón fiero de los Maestros de caza"] = {
229438,
},
["Lobohalcón temible de los Maestros de caza"] = {
229439,
},
["Oso de guerra sañoso"] = {
229486,
229487,
},
["Realeza"] = {
303348,
},
["Medianoche"] = {
229499,
},
["León de guerra sañoso"] = {
229512,
},
["Rastrear máquinas"] = {
229533,
},
["Iluminación"] = {
291372,
303992,
},
["Alargar duración de prole"] = {
229709,
},
["Invalidación Arcana"] = {
229751,
},
["Activar aracnodrón"] = {
229833,
},
["Manchado de aceite"] = {
229868,
},
["Fluido de bracero"] = {
229836,
},
["Rayos rojos grandes"] = {
229837,
},
["Indumentaria: armadura ennegrecida Defias"] = {
229863,
},
["Carta de reyerta: Celador del dolor"] = {
229936,
},
["Carta de reyerta: Estampida de pinguinos"] = {
229955,
},
["Carta de reyerta: Batalla cervecera"] = {
229956,
},
["Carta de reyerta: Senya"] = {
229957,
},
["Carta de reyerta: Reyerta 5"] = {
229959,
},
["Carta de reyerta: Reyerta 6"] = {
229960,
},
["Carta de reyerta: Reyerta 7"] = {
229962,
},
["Carta de reyerta: Reyerta 8"] = {
229963,
},
["Cuerno de Helya"] = {
229991,
},
["Garrote cruel"] = {
230011,
},
["Poción de poder prolongado de camorrista"] = {
230039,
},
["Tortilla de falcosaurio especiada"] = {
230046,
},
["Esponja vegetal con plumas"] = {
230047,
},
["Exfoliación vegetal"] = {
230048,
},
["Frenesí de falcosaurio"] = {
230400,
},
["Campanilla para la cena"] = {
230101,
239990,
},
["Familiar del guardián"] = {
230121,
},
["Iniciando prueba"] = {
230193,
230492,
},
["Crear rubí Roca Negra"] = {
230264,
},
["Piel de lava"] = {
230286,
},
["Joya de ascuas llameantes"] = {
230295,
},
["Garfa de marfil"] = {
230357,
},
["Marca de la presa"] = {
230381,
},
["Construir nido"] = {
230387,
},
["Hoja regurgitada"] = {
230396,
},
["Pluma de marfil"] = {
230398,
},
["Halcón zancudo de marfil"] = {
230401,
},
["Escudero obediente"] = {
230443,
},
["Brutito obediente"] = {
230444,
},
["Romper Lanza Negra"] = {
230467,
},
["Basilisco fornido de camorrista"] = {
230844,
},
["Tambores de la montaña"] = {
230935,
230936,
230954,
230955,
},
["Sable de maná de arcanista"] = {
230987,
},
["Escorpión de guerra sañoso"] = {
230988,
},
["Anteojos de vista Ley"] = {
230998,
},
["Saco de suministros para mascotas roto"] = {
231015,
},
["Águila ratonera albina"] = {
231017,
},
["Flor morada"] = {
231129,
},
["Mochila diminuta"] = {
231142,
},
["Cuchara sucia"] = {
231143,
},
["Dientes falsos"] = {
231144,
},
["Dar orden a Marchito"] = {
231207,
},
["Prole de dardo solar"] = {
231215,
},
["Invocar cubo de memoria"] = {
231375,
},
["Hechizo pequeño de vida"] = {
231415,
},
["Hechizo pequeño de inercia"] = {
231422,
},
["Hechizo de fuerza"] = {
231423,
},
["Hechizo de destreza"] = {
231424,
},
["Vermis de ascuas humeante"] = {
231428,
},
["Presagio mortífero de los Hojas de las Sombras"] = {
231434,
},
["Destrero dorado de los Altos Señores"] = {
231435,
},
["Forma de alalunar de los Archidruidas"] = {
231437,
},
["Tempestad enfurecida de los Clarividentes"] = {
231442,
},
["Gran hechizo de la serpiente"] = {
231502,
},
["Gran hechizo de adepto"] = {
231503,
},
["Portal a la ciudad"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Hechizo de veneno"] = {
231510,
},
["Presagio letal de los Hojas de las Sombras"] = {
231523,
},
["Presagio funesto de los Hojas de las Sombras"] = {
231524,
},
["Presagio carmesí de los Hojas de las Sombras"] = {
231525,
},
["Destrero vengativo de los Altos Señores"] = {
231587,
},
["Destrero vigilante de los Altos Señores"] = {
231588,
},
["Destrero valeroso de los Altos Señores"] = {
231589,
},
["Bonus de pieza de armadura de torso"] = {
231626,
},
["Cuerno de la vermis de escarcha"] = {
363344,
},
["Indumentaria: vestimentas de los Muertos Elegidos"] = {
231638,
231671,
231672,
231673,
},
["Simular vida"] = {
231649,
},
["Indumentaria: atuendo de los Muertos Elegidos"] = {
231674,
231675,
231676,
231677,
},
["Indumentaria: cadenas de los Muertos Elegidos"] = {
231678,
231679,
231680,
231681,
},
["Indumentaria: placas funerarias de los Muertos Elegidos"] = {
231683,
231684,
231685,
231686,
},
["Tónico \"Kuratodo\" de La Corona"] = {
231784,
},
["Chispa de maná"] = {
231939,
},
["Condensador de arco oscilante"] = {
231943,
},
["Pechera del presagiado"] = {
231953,
},
["Guantes del presagiado"] = {
231954,
},
["Yelmo del presagiado"] = {
231955,
},
["Leotardos del presagiado"] = {
231956,
},
["Sobrehombros del presagiado"] = {
231957,
},
["Capa del presagiado"] = {
231958,
},
["Glifo de Leal corcel"] = {
232275,
},
["Leal corcel"] = {
231997,
},
["Firmeza heroica"] = {
232043,
},
["Dando fruta"] = {
232112,
},
["Extraña bola de energía"] = {
232195,
},
["Guitarra de doce cuerdas"] = {
232592,
},
["Tomo diabólico de vínculo"] = {
232323,
},
["Sable de llamas primigenio"] = {
232405,
},
["Soplar mrgrglhjorn"] = {
232454,
},
["Perturbación temporal"] = {
232491,
},
["Absorción de llamas"] = {
232498,
},
["Gusano del abismo"] = {
232519,
},
["Tortuga de guerra sañosa"] = {
232523,
232525,
},
["Prisma de almas de los Illidari"] = {
232607,
},
["Corcho de Pepe de madera"] = {
232613,
},
["Roedor de tamaño común"] = {
232648,
},
["Picoteo"] = {
232867,
},
["Meñique arqueado"] = {
233027,
},
["Contención de cadáver"] = {
233029,
},
["Saludo del campeón"] = {
233069,
},
["Recordatorio incierto"] = {
234814,
},
["Koi con escamas Ley"] = {
233232,
},
["Glifo de Flor crepuscular"] = {
233278,
},
["Flor crepuscular"] = {
233277,
},
["Suministros para mascotas mojados"] = {
233325,
},
["Espora del Eterno"] = {
233331,
},
["Mocasín de caverna"] = {
233333,
},
["Colmillo de veneno joven"] = {
233335,
},
["Alfombra voladora de tejido Ley"] = {
233364,
},
["Aplicando antídoto"] = {
233438,
},
["Indumentaria: armadura de anillas de Gladiador infame"] = {
233578,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador infame"] = {
233580,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador infame"] = {
233588,
},
["Disfraz de cabeza de dragón rojo"] = {
233594,
},
["Disfraz de cuerpo de dragón rojo"] = {
233598,
},
["Disfraz de cola de dragón rojo"] = {
233599,
},
["Indumentaria: armadura de tejido vil de Gladiador infame"] = {
233602,
},
["Indumentaria: armadura de piel de hierro de Gladiador infame"] = {
233603,
},
["Indumentaria: armadura de cuero de Gladiador infame"] = {
233604,
},
["Indumentaria: conjunto de placas de Gladiador infame"] = {
233605,
},
["Indumentaria: armadura de cota guarnecida de Gladiador infame"] = {
233606,
},
["Indumentaria: armadura de satén de Gladiador infame"] = {
233607,
},
["Indumentaria: conjunto escamado de Gladiador infame"] = {
233608,
},
["Indumentaria: armadura de seda de Gladiador infame"] = {
233609,
},
["Indumentaria: armadura de anillas de Gladiador severo"] = {
233610,
233611,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador severo"] = {
233612,
233651,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador severo"] = {
233613,
233653,
},
["Indumentaria: armadura de tejido vil de Gladiador severo"] = {
233615,
233654,
},
["Indumentaria: armadura de piel de hierro de Gladiador severo"] = {
233617,
233655,
},
["Indumentaria: armadura de cuero de Gladiador severo"] = {
233618,
233656,
},
["Indumentaria: conjunto de placas de Gladiador severo"] = {
233624,
233657,
},
["Indumentaria: armadura de cota guarnecida de Gladiador severo"] = {
233625,
233658,
},
["Indumentaria: armadura de satén de Gladiador severo"] = {
233628,
233659,
},
["Indumentaria: conjunto escamado de Gladiador severo"] = {
233630,
233660,
},
["Indumentaria: armadura de seda de Gladiador severo"] = {
233632,
233662,
},
["Boquete"] = {
233647,
},
["Naxxy"] = {
233649,
},
["Hearthy"] = {
233650,
},
["Basurín"] = {
233805,
},
["Crédito a la Horda en la guerra"] = {
233814,
},
["Protocolo de purificación"] = {
299316,
299317,
299318,
299320,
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
["Reprimenda punzante"] = {
234106,
},
["Vergüenza"] = {
234109,
},
["Colapsar"] = {
234142,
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
["Abrir jaula de la Legión"] = {
234410,
},
["Paseo en barco"] = {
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
["Mención de Los Augustos Celestiales"] = {
234505,
},
["Mención de los Atracasol"] = {
234506,
},
["Mención de la Ofensiva del Kirin Tor"] = {
234507,
},
["Mención de Los Labradores"] = {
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
["Mención de Los Pescadores"] = {
234514,
},
["Mención del emperador Shaohao"] = {
234515,
},
["Prole Infinita"] = {
234555,
},
["Espíritu de la paradoja"] = {
234556,
},
["Construcción naval"] = {
234647,
},
["Resolución de Saruan"] = {
234653,
},
["Motivo oculto de Rammal"] = {
234710,
},
["Indumentaria: armadura de anillas de Gladiador orgulloso"] = {
234729,
234753,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador orgulloso"] = {
234732,
234754,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador orgulloso"] = {
234733,
234757,
},
["Indumentaria: armadura de tejido vil de Gladiador orgulloso"] = {
234735,
234759,
},
["Indumentaria: armadura de piel de hierro de Gladiador orgulloso"] = {
234738,
234760,
},
["Indumentaria: armadura de cuero de Gladiador orgulloso"] = {
234739,
234766,
},
["Indumentaria: conjunto de placas de Gladiador orgulloso"] = {
234748,
234767,
},
["Indumentaria: armadura de cota guarnecida de Gladiador orgulloso"] = {
234749,
234768,
},
["Indumentaria: armadura de satén de Gladiador orgulloso"] = {
234750,
234769,
},
["Indumentaria: conjunto escamado de Gladiador orgulloso"] = {
234751,
234770,
},
["Indumentaria: armadura de seda de Gladiador orgulloso"] = {
234752,
234771,
},
["Imbuyendo"] = {
417962,
},
["Mojo jurásico"] = {
234781,
},
["Último aliento de Maraad"] = {
234848,
340458,
},
["Indumentaria: armadura de anillas de Gladiador tiránico"] = {
234883,
234924,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador tiránico"] = {
234887,
234925,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador tiránico"] = {
234907,
234926,
},
["Indumentaria: armadura de tejido vil de Gladiador tiránico"] = {
234909,
234927,
},
["Indumentaria: armadura de satén de Gladiador tiránico"] = {
234910,
234934,
},
["Indumentaria: armadura de piel de hierro de Gladiador tiránico"] = {
234911,
234928,
},
["Indumentaria: armadura de cuero de Gladiador tiránico"] = {
234912,
234930,
},
["Indumentaria: conjunto de placas de Gladiador tiránico"] = {
234918,
234932,
},
["Indumentaria: armadura de cota guarnecida de Gladiador tiránico"] = {
234919,
234933,
},
["Indumentaria: conjunto escamado de Gladiador tiránico"] = {
234921,
234935,
},
["Indumentaria: armadura de seda de Gladiador tiránico"] = {
234923,
234936,
},
["Indumentaria: armadura de seda de Gladiador malévolo"] = {
234940,
},
["Indumentaria: conjunto escamado de Gladiador malévolo"] = {
234942,
},
["Indumentaria: conjunto de placas de Gladiador malévolo"] = {
234943,
},
["Indumentaria: armadura de piel de hierro de Gladiador malévolo"] = {
234945,
},
["Indumentaria: armadura de cuero de Gladiador malévolo"] = {
234948,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador malévolo"] = {
234949,
},
["Indumentaria: armadura de satén de Gladiador malévolo"] = {
234950,
},
["Indumentaria: armadura de tejido vil de Gladiador malévolo"] = {
234951,
},
["Indumentaria: armadura de cota guarnecida de Gladiador malévolo"] = {
234952,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador malévolo"] = {
234953,
},
["Indumentaria: armadura de anillas de Gladiador malévolo"] = {
234954,
},
["Varita de disipación"] = {
234966,
},
["Protección de hierro"] = {
235003,
},
["Precio del progreso"] = {
235011,
},
["Meloncolía"] = {
235015,
},
["Furúnculo fermentado"] = {
235017,
},
["Iniciativa de maestro asesino"] = {
235022,
},
["Caricia de X'oni"] = {
235039,
},
["Condensador del Emperador"] = {
235053,
},
["Arsenal: armas de Gladiador malévolo"] = {
235129,
},
["Arsenal: armas de Gladiador tiránico"] = {
235134,
235135,
},
["Arsenal: armas de Gladiador orgulloso"] = {
235137,
235141,
},
["Arsenal: armas de Gladiador severo"] = {
235142,
235144,
},
["Odio renacido de Archimonde"] = {
235169,
},
["Témpanos"] = {
235227,
},
["Esporegio"] = {
235258,
},
["Trufa acre"] = {
235260,
1232260,
},
["Acechavidas fúngico"] = {
235265,
},
["Setascarcha"] = {
235269,
},
["Espiral de gravedad"] = {
235273,
},
["Saco de esporas de sanación"] = {
235292,
},
["Báculo y yunque"] = {
235300,
},
["Espíritu de la Llama Oscura"] = {
235524,
337541,
},
["Marcha fúnebre"] = {
235556,
},
["Hemostasia de Huesoflor"] = {
235558,
},
["Montar Bruto"] = {
235570,
},
["Corazón congelado"] = {
235592,
},
["Núcleo frío de la consorte"] = {
235605,
},
["Llave"] = {
235627,
},
["Estabilizador giroscópico Mk. II"] = {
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
["Marca del mortífero"] = {
235698,
235702,
235706,
},
["Refugio de Rin"] = {
235719,
281301,
},
["Manto de mando"] = {
235721,
},
["Favor del constructor"] = {
235731,
},
["Tecnoquevedos a medida"] = {
235753,
},
["Tecnoquevedos bastos"] = {
235754,
},
["Tecnoquevedos de eslabones"] = {
235755,
},
["Tecnoquevedos pesados"] = {
235756,
},
["Loco de amor tenaz"] = {
235759,
},
["Raya de maná espora oscura"] = {
235764,
},
["Batería de Atraquito recargable"] = {
235775,
},
["Favor del cuidador de zoo"] = {
235794,
},
["Tela de ignición pirotex"] = {
235940,
},
["Visión futura de Velen"] = {
235966,
},
["Voluntad ardiente de Kil'jaeden"] = {
235991,
236062,
},
["Cenizas polvorientas"] = {
236106,
},
["La Siembra"] = {
236114,
281494,
},
["Lecciones del espacio-tiempo"] = {
236174,
281496,
},
["Lealtad del Heraldo"] = {
236199,
281495,
},
["Putrefacción de alma"] = {
440348,
},
["Lavadero de yaks portátil"] = {
236284,
},
["Tylarr Gronnson"] = {
236285,
},
["Delantal de huesos de carnicero"] = {
236447,
},
["Cabeza de Corazón de Roble"] = {
236478,
},
["Descubre Un cuento de Odyn"] = {
236495,
},
["Descubre Un cuento de los Valarjar"] = {
236508,
},
["Exterminatus de Zek"] = {
236545,
},
["Vástago de linaje de sangre"] = {
237250,
},
["Vástago de linaje de Escarcha"] = {
237251,
},
["Vástago de linaje vil"] = {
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
["Indumentaria: armadura de seda de Combatiente vindicativo"] = {
237402,
237404,
},
["Indumentaria: conjunto escamado de Combatiente vindicativo"] = {
237405,
237406,
},
["Indumentaria: armadura de satén de Combatiente vindicativo"] = {
237407,
237408,
},
["Indumentaria: armadura de cota guarnecida de Combatiente vindicativo"] = {
237409,
237410,
},
["Indumentaria: conjunto de placas de Combatiente vindicativo"] = {
237411,
237412,
},
["Indumentaria: armadura de cuero de Combatiente vindicativo"] = {
237413,
237414,
},
["Indumentaria: armadura de piel de hierro de Combatiente vindicativo"] = {
237415,
237416,
},
["Indumentaria: armadura de tejido vil de Combatiente vindicativo"] = {
237417,
237418,
},
["Indumentaria: conjunto de placas de tinieblas de Combatiente vindicativo"] = {
237419,
237420,
},
["Indumentaria: armadura de pellejo de dragón de Combatiente vindicativo"] = {
237421,
237422,
},
["Indumentaria: armadura de anillas de Combatiente vindicativo"] = {
237423,
237424,
},
["Indumentaria: armadura de tejido vil de Gladiador vindicativo"] = {
237425,
237426,
},
["Indumentaria: armadura de satén de Gladiador vindicativo"] = {
237427,
237428,
},
["Indumentaria: armadura de seda de Gladiador vindicativo"] = {
237429,
237430,
},
["Indumentaria: armadura de cuero de Gladiador vindicativo"] = {
237431,
237432,
},
["Indumentaria: armadura de piel de hierro de Gladiador vindicativo"] = {
237433,
237434,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador vindicativo"] = {
237435,
237436,
},
["Indumentaria: armadura de anillas de Gladiador vindicativo"] = {
237437,
237438,
},
["Indumentaria: armadura de cota guarnecida de Gladiador vindicativo"] = {
237439,
237440,
},
["Indumentaria: conjunto escamado de Gladiador vindicativo"] = {
237441,
237442,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador vindicativo"] = {
237443,
237444,
},
["Indumentaria: conjunto de placas de Gladiador vindicativo"] = {
237445,
237446,
},
["Indumentaria: armadura de tela de Combatiente impávido"] = {
237451,
237452,
},
["Indumentaria: conjunto de placas de Combatiente impávido"] = {
237455,
237456,
},
["Indumentaria: armadura de cuero de Combatiente impávido"] = {
237457,
237458,
},
["Indumentaria: armadura de malla de Combatiente impávido"] = {
237467,
237468,
},
["Indumentaria: armadura de tejido vil de Gladiador intrépido"] = {
237469,
237470,
},
["Indumentaria: armadura de satén de Gladiador intrépido"] = {
237471,
237472,
},
["Indumentaria: armadura de seda de Gladiador intrépido"] = {
237473,
237474,
},
["Indumentaria: armadura de cuero de Gladiador intrépido"] = {
237475,
237476,
},
["Indumentaria: armadura de piel de hierro de Gladiador intrépido"] = {
237477,
237478,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador intrépido"] = {
237479,
237480,
},
["Indumentaria: armadura de anillas de Gladiador intrépido"] = {
237481,
237482,
},
["Indumentaria: armadura de cota guarnecida de Gladiador intrépido"] = {
237483,
237484,
},
["Indumentaria: conjunto escamado de Gladiador intrépido"] = {
237485,
237486,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador intrépido"] = {
237487,
237488,
},
["Indumentaria: conjunto de placas de Gladiador intrépido"] = {
237489,
237490,
},
["Indumentaria: armadura de tejido vil de Gladiador intrépido de élite"] = {
237491,
237492,
},
["Indumentaria: armadura de satén de Gladiador intrépido de élite"] = {
237493,
237494,
},
["Indumentaria: armadura de seda de Gladiador intrépido de élite"] = {
237495,
237496,
},
["Indumentaria: armadura de cuero de Gladiador intrépido de élite"] = {
237497,
237498,
},
["Indumentaria: armadura de piel de hierro de Gladiador intrépido de élite"] = {
237499,
237500,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador intrépido de élite"] = {
237501,
237502,
},
["Indumentaria: armadura de anillas de Gladiador intrépido de élite"] = {
237503,
237504,
},
["Indumentaria: armadura de cota guarnecida de Gladiador intrépido de élite"] = {
237505,
237506,
},
["Indumentaria: conjunto escamado de Gladiador intrépido de élite"] = {
237507,
237508,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador intrépido de élite"] = {
237509,
237510,
},
["Indumentaria: conjunto de placas de Gladiador intrépido de élite"] = {
237511,
237512,
},
["Indumentaria: armadura de piel vil de Gladiador intrépido de élite"] = {
237513,
237514,
},
["Indumentaria: armadura de tejido vil de Gladiador vindicativo de élite"] = {
237515,
237516,
},
["Indumentaria: armadura de satén de Gladiador vindicativo de élite"] = {
237517,
237518,
},
["Indumentaria: armadura de seda de Gladiador vindicativo de élite"] = {
237519,
237520,
},
["Indumentaria: armadura de cuero de Gladiador vindicativo de élite"] = {
237521,
237522,
},
["Indumentaria: armadura de piel de hierro de Gladiador vindicativo de élite"] = {
237523,
237524,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador vindicativo de élite"] = {
237525,
237526,
},
["Indumentaria: armadura de anillas de Gladiador vindicativo de élite"] = {
237527,
237528,
},
["Indumentaria: armadura de cota guarnecida de Gladiador vindicativo de élite"] = {
237529,
237530,
},
["Indumentaria: conjunto escamado de Gladiador vindicativo de élite"] = {
237531,
237532,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador vindicativo de élite"] = {
237533,
237534,
},
["Indumentaria: conjunto de placas de Gladiador vindicativo de élite"] = {
237535,
237536,
},
["Indumentaria: armadura de piel vil de Gladiador vindicativo de élite"] = {
237537,
237538,
},
["Indumentaria: armadura de piel vil de Combatiente vindicativo"] = {
237539,
237540,
},
["Indumentaria: armadura de piel vil de Gladiador vindicativo"] = {
237541,
237542,
},
["Indumentaria: armadura de piel vil de Gladiador intrépido"] = {
237545,
237546,
},
["Runa vantus: Avatar Caído"] = {
237820,
},
["Runa vantus: Goroth"] = {
237821,
},
["Runa vantus: Hermanas de la Luna"] = {
237822,
},
["Runa vantus: Doncella Vigía"] = {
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
["Runa vantus: Huésped Inhóspito"] = {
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
["Presagista de la muerte"] = {
413750,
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
["Corcel de cólera azufrado de los Señores abisales"] = {
238452,
},
["Corcel de cólera maldito de los Señores abisales"] = {
238454,
},
["Piedra de terror"] = {
238498,
},
["Engrasar los mecanismos"] = {
238534,
},
["Runa vantus: Tumba de Sargeras"] = {
238555,
238577,
238578,
238579,
},
["Despojar IAQ"] = {
238640,
},
["Indumentaria: armadura de tejido vil de Gladiador cataclísmico"] = {
238704,
},
["Indumentaria: armadura de satén de Gladiador cataclísmico"] = {
238706,
},
["Indumentaria: armadura de seda de Gladiador cataclísmico"] = {
238708,
},
["Indumentaria: armadura de cuero de Gladiador cataclísmico"] = {
238710,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador cataclísmico"] = {
238712,
},
["Indumentaria: armadura de anillas de Gladiador cataclísmico"] = {
238714,
},
["Indumentaria: armadura de cota guarnecida de Gladiador cataclísmico"] = {
238716,
},
["Indumentaria: conjunto escamado de Gladiador cataclísmico"] = {
238718,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador cataclísmico"] = {
238720,
},
["Indumentaria: conjunto de placas de Gladiador cataclísmico"] = {
238722,
},
["Indumentaria: armadura de tejido vil de Gladiador cataclísmico de élite"] = {
238724,
},
["Indumentaria: armadura de satén de Gladiador cataclísmico de élite"] = {
238726,
},
["Indumentaria: armadura de seda de Gladiador cataclísmico de élite"] = {
238728,
},
["Indumentaria: armadura de cuero de Gladiador cataclísmico de élite"] = {
238730,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador cataclísmico de élite"] = {
238732,
},
["Indumentaria: armadura de anillas de Gladiador cataclísmico de élite"] = {
238734,
},
["Indumentaria: armadura de cota guarnecida de Gladiador cataclísmico de élite"] = {
238736,
},
["Indumentaria: conjunto escamado de Gladiador cataclísmico de élite"] = {
238738,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador cataclísmico de élite"] = {
238740,
},
["Indumentaria: conjunto de placas de Gladiador cataclísmico de élite"] = {
238742,
},
["Indumentaria: armadura de tejido vil de Gladiador implacable"] = {
238744,
},
["Indumentaria: armadura de satén de Gladiador implacable"] = {
238746,
},
["Indumentaria: armadura de seda de Gladiador implacable"] = {
238748,
},
["Indumentaria: armadura de cuero de Gladiador implacable"] = {
238750,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador implacable"] = {
238752,
},
["Indumentaria: armadura de anillas de Gladiador implacable"] = {
238754,
},
["Indumentaria: armadura de cota guarnecida de Gladiador implacable"] = {
238756,
},
["Indumentaria: conjunto escamado de Gladiador implacable"] = {
238758,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador implacable"] = {
238760,
},
["Indumentaria: conjunto de placas de Gladiador implacable"] = {
238762,
},
["Indumentaria: armadura de tejido vil de Gladiador implacable de élite"] = {
238764,
},
["Indumentaria: armadura de satén de Gladiador implacable de élite"] = {
238766,
},
["Indumentaria: armadura de seda de Gladiador implacable de élite"] = {
238768,
},
["Indumentaria: armadura de cuero de Gladiador implacable de élite"] = {
238770,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador implacable de élite"] = {
238772,
},
["Indumentaria: armadura de anillas de Gladiador implacable de élite"] = {
238774,
},
["Indumentaria: armadura de cota guarnecida de Gladiador implacable de élite"] = {
238776,
},
["Indumentaria: conjunto escamado de Gladiador implacable de élite"] = {
238778,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador implacable de élite"] = {
238780,
},
["Indumentaria: conjunto de placas de Gladiador implacable de élite"] = {
238782,
},
["Indumentaria: armadura de tejido vil de Gladiador sañoso"] = {
238784,
},
["Indumentaria: armadura de satén de Gladiador sañoso"] = {
238786,
},
["Indumentaria: armadura de seda de Gladiador sañoso"] = {
238788,
},
["Indumentaria: armadura de cuero de Gladiador sañoso"] = {
238790,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador sañoso"] = {
238792,
},
["Indumentaria: armadura de anillas de Gladiador sañoso"] = {
238794,
},
["Indumentaria: armadura de cota guarnecida de Gladiador sañoso"] = {
238796,
},
["Indumentaria: conjunto escamado de Gladiador sañoso"] = {
238798,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador sañoso"] = {
238800,
},
["Indumentaria: conjunto de placas de Gladiador sañoso"] = {
238802,
},
["Indumentaria: armadura de tejido vil de Gladiador sanguinario"] = {
238804,
},
["Indumentaria: armadura de satén de Gladiador sanguinario"] = {
238806,
},
["Indumentaria: armadura de seda de Gladiador sanguinario"] = {
238808,
},
["Indumentaria: armadura de cuero de Gladiador sanguinario"] = {
238810,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador sanguinario"] = {
238812,
},
["Indumentaria: armadura de anillas de Gladiador sanguinario"] = {
238814,
},
["Indumentaria: armadura de cota guarnecida de Gladiador sanguinario"] = {
238816,
},
["Indumentaria: conjunto escamado de Gladiador sanguinario"] = {
238818,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador sanguinario"] = {
238820,
},
["Indumentaria: conjunto de placas de Gladiador sanguinario"] = {
238822,
},
["Indumentaria: armadura de tejido vil de Gladiador colérico"] = {
238824,
},
["Indumentaria: armadura de satén de Gladiador colérico"] = {
238826,
},
["Indumentaria: armadura de seda de Gladiador colérico"] = {
238828,
},
["Indumentaria: armadura de cuero de Gladiador colérico"] = {
238830,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador colérico"] = {
238832,
},
["Indumentaria: armadura de anillas de Gladiador colérico"] = {
238834,
},
["Indumentaria: armadura de cota guarnecida de Gladiador colérico"] = {
238836,
},
["Indumentaria: armadura escamada de Gladiador colérico"] = {
238838,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador colérico"] = {
238840,
},
["Indumentaria: armadura de placas de Gladiador colérico"] = {
238842,
},
["Indumentaria: armadura de tejido vil de Gladiador incansable"] = {
238844,
},
["Indumentaria: armadura de satén de Gladiador incansable"] = {
238846,
},
["Indumentaria: armadura de seda de Gladiador incansable"] = {
238848,
},
["Indumentaria: armadura de cuero de Gladiador incansable"] = {
238850,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador incansable"] = {
238852,
},
["Indumentaria: armadura de anillas de Gladiador incansable"] = {
238854,
},
["Indumentaria: armadura de cota guarnecida de Gladiador incansable"] = {
238856,
},
["Indumentaria: armadura escamada de Gladiador incansable"] = {
238858,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador incansable"] = {
238860,
},
["Indumentaria: armadura de placas de Gladiador incansable"] = {
238862,
},
["Indumentaria: armadura de tejido vil de Gladiador furioso"] = {
238864,
},
["Indumentaria: armadura de satén de Gladiador furioso"] = {
238866,
},
["Indumentaria: armadura de seda de Gladiador furioso"] = {
238868,
},
["Indumentaria: armadura de cuero de Gladiador furioso"] = {
238870,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador furioso"] = {
238872,
},
["Indumentaria: armadura de anillas de Gladiador furioso"] = {
238874,
},
["Indumentaria: armadura de cota guarnecida de Gladiador furioso"] = {
238876,
},
["Indumentaria: armadura escamada de Gladiador furioso"] = {
238878,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador furioso"] = {
238880,
},
["Indumentaria: armadura de placas de Gladiador furioso"] = {
238882,
},
["Indumentaria: armadura de tejido vil de Gladiador mortal"] = {
238884,
},
["Indumentaria: armadura de satén de Gladiador mortal"] = {
238886,
},
["Indumentaria: armadura de seda de Gladiador mortal"] = {
238888,
},
["Indumentaria: armadura de cuero de Gladiador mortal"] = {
238890,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador mortal"] = {
238892,
},
["Indumentaria: armadura de anillas de Gladiador mortal"] = {
238894,
},
["Indumentaria: armadura de cota guarnecida de Gladiador mortal"] = {
238896,
},
["Indumentaria: armadura escamada de Gladiador mortal"] = {
238898,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador mortal"] = {
238900,
},
["Indumentaria: armadura de placas de Gladiador mortal"] = {
238902,
},
["Indumentaria: armadura de tejido vil de Gladiador odioso"] = {
238904,
},
["Indumentaria: armadura de satén de Gladiador odioso"] = {
238906,
},
["Indumentaria: armadura de seda de Gladiador odioso"] = {
238908,
},
["Indumentaria: armadura de cuero de Gladiador odioso"] = {
238910,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador odioso"] = {
238912,
},
["Indumentaria: armadura de anillas de Gladiador odioso"] = {
238914,
},
["Indumentaria: armadura de cota guarnecida de Gladiador odioso"] = {
238916,
},
["Indumentaria: armadura escamada de Gladiador odioso"] = {
238918,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador odioso"] = {
238920,
},
["Indumentaria: armadura de placas de Gladiador odioso"] = {
238922,
},
["Indumentaria: armadura de tejido vil de Gladiador indómito"] = {
238924,
},
["Indumentaria: armadura de satén de Gladiador indómito"] = {
238926,
},
["Indumentaria: armadura de seda de Gladiador indómito"] = {
238928,
},
["Indumentaria: armadura de cuero de Gladiador indómito"] = {
238930,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador indómito"] = {
238932,
},
["Indumentaria: armadura de anillas de Gladiador indómito"] = {
238934,
},
["Indumentaria: armadura de cota guarnecida de Gladiador indómito"] = {
238936,
},
["Indumentaria: armadura escamada de Gladiador indómito"] = {
238938,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador indómito"] = {
238940,
},
["Indumentaria: armadura de placas de Gladiador indómito"] = {
238942,
},
["Indumentaria: armadura de tejido vil de Gladiador brutal"] = {
238944,
},
["Indumentaria: armadura de satén de Gladiador brutal"] = {
238945,
},
["Indumentaria: armadura de seda de Gladiador brutal"] = {
238946,
},
["Indumentaria: armadura de cuero de Gladiador brutal"] = {
238947,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador brutal"] = {
238948,
},
["Indumentaria: armadura de anillas de Gladiador brutal"] = {
238949,
},
["Indumentaria: armadura de cota guarnecida de Gladiador brutal"] = {
238950,
},
["Indumentaria: armadura escamada de Gladiador brutal"] = {
238951,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador brutal"] = {
238952,
},
["Indumentaria: armadura de tejido vil de Gladiador vengativo"] = {
238954,
},
["Indumentaria: armadura de satén de Gladiador vengativo"] = {
238955,
},
["Indumentaria: armadura de seda de Gladiador vengativo"] = {
238956,
},
["Indumentaria: armadura de cuero de Gladiador vengativo"] = {
238957,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador vengativo"] = {
238958,
},
["Indumentaria: armadura de anillas de Gladiador vengativo"] = {
238959,
},
["Indumentaria: armadura de cota guarnecida de Gladiador vengativo"] = {
238960,
},
["Indumentaria: armadura escamada de Gladiador vengativo"] = {
238961,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador vengativo"] = {
238962,
},
["Indumentaria: armadura de placas de Gladiador vengativo"] = {
238963,
},
["Indumentaria: armadura de tejido vil de Gladiador despiadado"] = {
238964,
},
["Indumentaria: armadura de satén de Gladiador despiadado"] = {
238965,
},
["Indumentaria: armadura de seda de Gladiador despiadado"] = {
238966,
},
["Indumentaria: armadura de cuero de Gladiador despiadado"] = {
238967,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador despiadado"] = {
238968,
},
["Indumentaria: armadura de anillas de Gladiador despiadado"] = {
238969,
},
["Indumentaria: armadura de cota guarnecida de Gladiador despiadado"] = {
238970,
},
["Indumentaria: armadura escamada de Gladiador despiadado"] = {
238971,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador despiadado"] = {
238972,
},
["Indumentaria: armadura de placas de Gladiador despiadado"] = {
238973,
},
["Indumentaria: armadura de tejido vil de Gladiador"] = {
238974,
},
["Indumentaria: armadura de satén de Gladiador"] = {
238975,
},
["Indumentaria: armadura de seda de Gladiador"] = {
238976,
},
["Indumentaria: armadura de cuero de Gladiador"] = {
238977,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador"] = {
238978,
},
["Indumentaria: armadura de anillas de Gladiador"] = {
238979,
},
["Indumentaria: armadura de cota guarnecida de Gladiador"] = {
238980,
},
["Indumentaria: armadura escamada de Gladiador"] = {
238981,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador"] = {
238982,
},
["Indumentaria: armadura de placas de Gladiador"] = {
238983,
},
["Ensamblaje bélico forjado por la Luz"] = {
239013,
},
["Arsenal: armas de Gladiador"] = {
239038,
},
["Arsenal: armas de Gladiador despiadado"] = {
239039,
},
["Arsenal: armas de Gladiador vengativo"] = {
239040,
},
["Arsenal: armas de Gladiador brutal"] = {
239041,
},
["Arsenal: armas de Gladiador indómito"] = {
239043,
},
["Crolusco de obsidiana"] = {
239049,
},
["Extrayendo"] = {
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
["Tintes"] = {
239185,
},
["Reparando"] = {
239187,
239189,
250209,
404322,
},
["Puliendo"] = {
239188,
},
["Forjando martillo"] = {
239191,
239192,
239193,
},
["Engrasando"] = {
239196,
},
["Remendando"] = {
239197,
},
["Refugio eterno de la Centinela"] = {
241331,
},
["Percha de vigilancia"] = {
241332,
},
["Coraje incesante de Rethu"] = {
241330,
},
["Crear visión guía"] = {
239466,
},
["Liberar tu espíritu"] = {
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
["Alas de murciélago vil ajadas"] = {
239826,
},
["Bastón de supersalto hozen"] = {
239905,
},
["Insignia del Ocaso de la Legión"] = {
240039,
1249740,
},
["Crear hilo estelar y paño de las Sombras"] = {
240094,
},
["Portal de dominación"] = {
240123,
},
["Aliviar heridas"] = {
240165,
342600,
},
["Crear pellejo vetusto de fuego fatuo"] = {
240220,
},
["Capturar búho"] = {
240257,
},
["Orbe de tentadora vil"] = {
240268,
},
["Grimorio de súcubo de las Sombras"] = {
240271,
240272,
},
["Espíritu del padre de los búhos capturado"] = {
240284,
},
["Greater Domination Portal"] = {
240297,
},
["Invocar a Than'otalion"] = {
240298,
},
["Portal a Tormenta de Fuego"] = {
240299,
},
["Portal a Tormenta de Fuego superior"] = {
240300,
},
["Invocar a Skulguloth"] = {
240301,
},
["Portal a la matanza"] = {
240302,
},
["Portal a la matanza superior"] = {
240303,
},
["Invocar al general Xillious"] = {
240304,
},
["Portal de bestia de guerra"] = {
240305,
},
["Portal de bestia de guerra superior"] = {
240306,
},
["Invocar a An'thyna"] = {
240307,
},
["Portal de ingeniería"] = {
240308,
},
["Portal de ingeniería superior"] = {
240309,
},
["Invocar a obliterador vil"] = {
240310,
},
["Portal de Tormento"] = {
240311,
},
["Portal de Tormento superior"] = {
240312,
},
["Invocar a Illisthyndria"] = {
240313,
},
["Crear martillo de héroes olvidados"] = {
240353,
},
["Crear escama de vigía suprema"] = {
240386,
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
["Pegote"] = {
315285,
},
["El grisgrís de Tufillo"] = {
240713,
},
["Pechera del predestinado"] = {
240716,
},
["Guantes del predestinado"] = {
240717,
},
["Yelmo del predestinado"] = {
240718,
},
["Leotardos del predestinado"] = {
240719,
},
["Sobrehombros del predestinado"] = {
240720,
},
["Capa del predestinado"] = {
240721,
},
["Ban-Fu, cachorro de Ban-Lu"] = {
240794,
},
["Corcho encantado"] = {
240800,
},
["Cabeza demoníaca"] = {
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
["Aplicador de Agitación"] = {
240856,
240863,
},
["Crecimiento vil"] = {
240924,
},
["La dicotomía de la noche"] = {
241334,
},
["¡A Argus!"] = {
241454,
},
["Arsenal: armas de Gladiador cataclísmico"] = {
241527,
},
["Arsenal: armas de Gladiador mortal"] = {
241528,
},
["Arsenal: armas de Gladiador furioso"] = {
241529,
},
["Arsenal: armas de Gladiador odioso"] = {
241530,
},
["Arsenal: armas de Gladiador incansable"] = {
241531,
},
["Arsenal: armas de Gladiador implacable"] = {
241532,
},
["Arsenal: armas de Gladiador sañoso"] = {
241533,
},
["Arsenal: armas de Gladiador colérico"] = {
241534,
},
["Absorbiendo conocimiento"] = {
241567,
},
["Piedra de agua"] = {
241710,
},
["Visión maldita"] = {
279058,
},
["Usando el simulador de invasión de la Legión"] = {
241968,
},
["Antorcha de cremación"] = {
241992,
250353,
},
["Hijo de Skum"] = {
242047,
},
["Parentesco híbrido"] = {
242155,
},
["Piel infernal"] = {
242207,
},
["Cenizas infernales"] = {
242215,
},
["Vagarruinas cibelino"] = {
242305,
},
["Conciencia intranquila"] = {
242325,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador cruel de élite"] = {
242408,
242409,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador cruel"] = {
242410,
242411,
},
["Indumentaria: armadura de piel vil de Gladiador cruel de élite"] = {
242412,
242413,
},
["Indumentaria: armadura de piel vil de Gladiador cruel"] = {
242414,
242415,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador cruel de élite"] = {
242416,
242417,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador cruel"] = {
242418,
242419,
},
["Indumentaria: armadura de anillas de Gladiador cruel de élite"] = {
242420,
242421,
},
["Indumentaria: armadura de anillas de Gladiador cruel"] = {
242422,
242423,
},
["Indumentaria: armadura de seda de Gladiador cruel de élite"] = {
242424,
242425,
},
["Indumentaria: armadura de seda de Gladiador cruel"] = {
242426,
242427,
},
["Indumentaria: armadura de piel de hierro de Gladiador cruel de élite"] = {
242428,
242429,
},
["Indumentaria: armadura de piel de hierro de Gladiador cruel"] = {
242430,
242431,
},
["Indumentaria: conjunto escamado de Gladiador cruel de élite"] = {
242432,
242433,
},
["Indumentaria: conjunto escamado de Gladiador cruel"] = {
242434,
242435,
},
["Indumentaria: armadura de satén de Gladiador cruel de élite"] = {
242436,
242437,
},
["Indumentaria: armadura de satén de Gladiador cruel"] = {
242438,
242439,
},
["Indumentaria: armadura de cuero de Gladiador cruel de élite"] = {
242440,
242441,
},
["Indumentaria: armadura de cuero de Gladiador cruel"] = {
242442,
242443,
},
["Indumentaria: armadura de cota guarnecida de Gladiador cruel de élite"] = {
242444,
242445,
},
["Indumentaria: armadura de cota guarnecida de Gladiador cruel"] = {
242446,
242447,
},
["Indumentaria: armadura de tejido vil de Gladiador cruel de élite"] = {
242448,
242449,
},
["Indumentaria: armadura de tejido vil de Gladiador cruel"] = {
242450,
242451,
},
["Indumentaria: conjunto de placas de Gladiador cruel de élite"] = {
242452,
242453,
},
["Indumentaria: conjunto de placas de Gladiador cruel"] = {
242454,
242455,
},
["Abrazo del mar"] = {
242459,
},
["Galleta para animales"] = {
242473,
},
["Toxina incesante"] = {
242497,
},
["Indumentaria: conjunto de placas de tinieblas de Combatiente cruel"] = {
242498,
242499,
},
["Indumentaria: armadura de piel vil de Combatiente cruel"] = {
242500,
242501,
},
["Indumentaria: armadura de pellejo de dragón de Combatiente cruel"] = {
242502,
242503,
},
["Indumentaria: armadura de anillas de Combatiente cruel"] = {
242504,
242505,
},
["Indumentaria: armadura de seda de Combatiente cruel"] = {
242506,
242507,
},
["Indumentaria: armadura de piel de hierro de Combatiente cruel"] = {
242508,
242509,
},
["Indumentaria: conjunto escamado de Combatiente cruel"] = {
242510,
242511,
},
["Indumentaria: armadura de satén de Combatiente cruel"] = {
242512,
242513,
},
["Indumentaria: armadura de cuero de Combatiente cruel"] = {
242514,
242515,
},
["Indumentaria: armadura de cota guarnecida de Combatiente cruel"] = {
242516,
242517,
},
["Indumentaria: armadura de tejido vil de Combatiente cruel"] = {
242518,
242519,
},
["Indumentaria: conjunto de placas de Combatiente cruel"] = {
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
["Cáliz de luz de luna"] = {
242541,
},
["Enfoque vil"] = {
242551,
},
["Tormenta de gujas umbrías"] = {
242553,
242561,
364271,
},
["Cambio de mundo parcial"] = {
242569,
},
["Búho espectral"] = {
242570,
},
["Cúmulo abisal"] = {
242598,
242627,
},
["Insignia del Ocaso de la Legión superior"] = {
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
["Mano inspiradora"] = {
242622,
248747,
},
["Astucia del Impostor"] = {
242628,
242629,
},
["Disipando manifestación"] = {
242689,
},
["Ilusión: Tiranía demoníaca"] = {
242806,
},
["Cuernoviejo Monte Alto"] = {
242874,
},
["Corresueños salvaje"] = {
242875,
},
["Hipogrifo Alanube"] = {
242881,
},
["Alatormenta Valarjar"] = {
242882,
},
["Zorro de guerra sañoso"] = {
242896,
242897,
},
["Esporas descarriadas"] = {
242916,
},
["Platillo mágico"] = {
242975,
},
["Gusano mental del amante de enigmas"] = {
243025,
},
["Caparazón endurecido por la sal"] = {
243055,
},
["Murciélago vil huérfano"] = {
243136,
},
["Apariencia de Celadora"] = {
243139,
},
["Dragón de tormenta de Gladiador demoníaco"] = {
243201,
},
["Piedra lunar creciente"] = {
243208,
},
["Limpiador afanado"] = {
243209,
},
["Elixir de matanza sublime de demonios"] = {
243227,
},
["Estandarte del Ocaso de la Legión"] = {
243240,
},
["Fragmento dimensional extraño"] = {
243246,
},
["Invocar barril de parches"] = {
243248,
},
["Piedra de fatalidad"] = {
243265,
},
["13.º aniversario de WoW"] = {
243305,
},
["Traje de trogg"] = {
243317,
},
["Traje de jabaespín"] = {
243319,
},
["Disfraz de yeti mecánico tranquilo"] = {
243321,
},
["Afilar arma"] = {
322749,
322762,
},
["Lanzar ficha"] = {
243325,
},
["Formación de guerra"] = {
243327,
},
["Portal: Mando de Vanguardia"] = {
243338,
},
["Baliza de ataque"] = {
243345,
243350,
243351,
243352,
243353,
},
["Arsenal: armamento de la Espada de Ébano"] = {
243366,
},
["Arsenal: armamento de la Mano de Plata"] = {
243367,
},
["Invocar prole de cuernoatroz"] = {
274348,
},
["Crepusculín"] = {
243499,
},
["Buscaestelar luminoso"] = {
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
["Arsenal: gujas de guerra de Azzinoth"] = {
243721,
},
["Buscavenas saltador"] = {
243795,
},
["Alimentando..."] = {
243833,
},
["Larva de garrapaterror"] = {
243902,
},
["Corrupción insidiosa"] = {
243941,
},
["Tomo de cordura desenredada"] = {
243952,
250998,
},
["Pirata temible"] = {
243955,
},
["Medallón Furia abrasadora"] = {
243988,
},
["Demoledor empíreo"] = {
243994,
},
["Palos fluorescentes verdes"] = {
244014,
246229,
},
["Palos fluorescentes morados"] = {
244015,
246228,
},
["Guía del Profeta"] = {
244018,
},
["Colmillo Oscuro esmeralda"] = {
244034,
},
["Crear equipo"] = {
244052,
285433,
},
["Locura de El Traidor"] = {
244066,
},
["Recuerdo de Tyrande"] = {
244134,
},
["Entrega aérea"] = {
244174,
},
["Alimentar a prole de lechúcico lunar"] = {
244188,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador fiero de élite"] = {
244210,
244211,
},
["Indumentaria: armadura de placas de tinieblas de Combatiente fiero"] = {
244212,
244213,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador fiero"] = {
244214,
244215,
},
["Indumentaria: armadura de piel vil de Gladiador fiero de élite"] = {
244216,
244217,
},
["Indumentaria: armadura de piel vil de Combatiente fiero"] = {
244218,
244219,
},
["Indumentaria: armadura de piel vil de Gladiador fiero"] = {
244220,
244221,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador fiero de élite"] = {
244222,
244223,
},
["Indumentaria: armadura de pellejo de dragón de Combatiente fiero"] = {
244224,
244225,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador fiero"] = {
244226,
244227,
},
["Indumentaria: armadura de anillas de Gladiador fiero de élite"] = {
244228,
244229,
},
["Indumentaria: armadura de anillas de Combatiente fiero"] = {
244230,
244231,
},
["Indumentaria: armadura de anillas de Gladiador fiero"] = {
244232,
244233,
},
["Indumentaria: armadura de seda de Gladiador fiero de élite"] = {
244234,
244235,
},
["Indumentaria: armadura de seda de Combatiente fiero"] = {
244236,
244237,
},
["Indumentaria: armadura de seda de Gladiador fiero"] = {
244238,
244239,
},
["Indumentaria: armadura de piel de hierro de Gladiador fiero de élite"] = {
244240,
244241,
},
["Indumentaria: armadura de piel de hierro de Combatiente fiero"] = {
244242,
244243,
},
["Indumentaria: armadura de piel de hierro de Gladiador fiero"] = {
244244,
244245,
},
["Indumentaria: armadura escamada de Gladiador fiero de élite"] = {
244246,
244247,
},
["Indumentaria: armadura escamada de Combatiente fiero"] = {
244248,
244249,
},
["Indumentaria: armadura escamada de Gladiador fiero"] = {
244250,
244251,
},
["Indumentaria: armadura de satén de Gladiador fiero de élite"] = {
244252,
244253,
},
["Indumentaria: armadura de satén de Combatiente fiero"] = {
244254,
244255,
},
["Indumentaria: armadura de satén de Gladiador fiero"] = {
244256,
244257,
},
["Indumentaria: armadura de cuero de Combatiente fiero"] = {
244258,
244259,
},
["Indumentaria: armadura de cuero de Gladiador fiero de élite"] = {
244260,
244261,
},
["Indumentaria: armadura de cuero de Gladiador fiero"] = {
244262,
244263,
},
["Indumentaria: armadura de cota guarnecida de Gladiador fiero de élite"] = {
244264,
244265,
},
["Indumentaria: armadura de cota guarnecida de Combatiente fiero"] = {
244266,
244267,
},
["Indumentaria: armadura de cota guarnecida de Gladiador fiero"] = {
244268,
244269,
},
["Indumentaria: armadura de tejido vil de Gladiador fiero de élite"] = {
244270,
244271,
},
["Indumentaria: armadura de tejido vil de Combatiente fiero"] = {
244272,
244273,
},
["Indumentaria: armadura de tejido vil de Gladiador fiero"] = {
244274,
244275,
},
["Indumentaria: armadura de placas de Combatiente fiero"] = {
244276,
244279,
},
["Indumentaria: armadura de placas de Gladiador fiero de élite"] = {
244277,
244278,
},
["Indumentaria: armadura de placas de Gladiador fiero"] = {
244280,
244281,
},
["Otorgar recursos de la sede (4000)"] = {
244301,
},
["Lanzar juguete"] = {
296983,
},
["Cañón de bolsillo"] = {
244345,
},
["Bendición de Karabor"] = {
244381,
},
["Cambio umbrío"] = {
1290152,
},
["Ratricornio"] = {
244440,
},
["Mascota segadora 50"] = {
244466,
},
["Antídoto tocado por la luna"] = {
244493,
244495,
244496,
},
["Aplicando bálsamo"] = {
244636,
246085,
376906,
1226636,
},
["Pterrorala espectral"] = {
244712,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Piel resbaladiza"] = {
245012,
},
["Alma de Hoja de las Sombras"] = {
245011,
247509,
},
["Fuego devastador"] = {
353513,
},
["Portal: Templo Oscuro"] = {
245173,
},
["Liberando espíritu"] = {
245096,
},
["Ligado al alma - Gee'dae"] = {
245233,
},
["Cosechando..."] = {
291485,
},
["Desesperación creciente"] = {
336182,
},
["Capturar alebrillas"] = {
246096,
},
["Señal de nave"] = {
245437,
},
["Máscara espiritual"] = {
245469,
},
["Canto de sirena"] = {
268512,
},
["Forjar cristal de alma"] = {
245537,
},
["Monedas de aire"] = {
245616,
},
["Indumentaria: atavío grabado con maná"] = {
245680,
},
["Indumentaria: atuendo de merodeador obsidiana"] = {
245683,
},
["Indumentaria: armadura Der'izu"] = {
245684,
},
["Indumentaria: placa de batalla recta"] = {
245685,
},
["¡A la moda!"] = {
245686,
},
["Cazacielos de Ventormenta"] = {
245723,
},
["Interceptor de Orgrimmar"] = {
245725,
},
["Emergencia estilística"] = {
245730,
},
["Aperitivos de Nomi"] = {
245760,
},
["Pergamino de los clamavacíos"] = {
245805,
},
["Atrapapesadillas"] = {
245863,
245865,
},
["Disipar ilusión"] = {
351205,
},
["Dando brillo vigorosamente"] = {
245988,
},
["Ancla de pizarra vil"] = {
246098,
247700,
},
["Visiones de Colmillo Dorado"] = {
263442,
},
["Notas de muerte resonadoras"] = {
246193,
},
["Eco de actuación"] = {
246216,
},
["Traje de Xavius exquisito"] = {
246237,
},
["Disfraz de trasero de caballo"] = {
246241,
},
["Disfraz de cabeza de caballo"] = {
246242,
},
["Agitando grog"] = {
246282,
},
["Hearthstación"] = {
246289,
246351,
},
["Palos fluorescentes eternos"] = {
246327,
},
["Página del diario de Rakera"] = {
246378,
},
["Conjunto de armas de juguete"] = {
246407,
246413,
},
["Vínculo del corazón vil"] = {
248011,
},
["El regalo perfecto"] = {
246422,
},
["Lanzar baqueta"] = {
246438,
},
["Invocar reflejo temible"] = {
246461,
},
["Reflejos temibles"] = {
246466,
},
["Música"] = {
246479,
246750,
246767,
},
["Baliza abisal"] = {
264859,
},
["Componente de alquimia experimental"] = {
246551,
},
["Cápsula de absorción de relámpagos"] = {
246554,
},
["Explosivos militares"] = {
246556,
},
["Sentencia de la Luz"] = {
247427,
},
["Algo potente"] = {
246710,
},
["Mejorar"] = {
246711,
293779,
293780,
361234,
361235,
404501,
404504,
},
["Paquete propulsor de Cora"] = {
246716,
},
["Lanzar esfera"] = {
246809,
363403,
},
["Reputación con Cromi"] = {
246819,
246827,
246828,
},
["Colmillos del Vuelo Bronce"] = {
246830,
},
["Pellejo del Vuelo Bronce"] = {
246831,
},
["Alas del Vuelo Bronce"] = {
246832,
},
["Favor del Vuelo Bronce"] = {
246835,
},
["Draco Bronce"] = {
246836,
},
["Maldito"] = {
341767,
},
["Glifo de Fragmentos flotantes"] = {
246984,
},
["Glifo de Fragmentos de ascuas"] = {
246982,
},
["Fragmentos de ascuas"] = {
246981,
},
["Fragmentos flotantes"] = {
246983,
},
["Glifo de Fragmentos vilificados"] = {
246999,
},
["Fragmentos vilificados"] = {
246998,
},
["Frenesí enajenado"] = {
306548,
},
["Baliza de azufre"] = {
247063,
},
["Marmota escurridiza"] = {
247123,
},
["Obtener llave"] = {
247151,
},
["Obtener baliza"] = {
247152,
},
["Obtener piedra lunar"] = {
247153,
},
["Obtener documentos"] = {
247154,
},
["Máscara de boca abierta de metalero de añublo"] = {
247219,
},
["Máscara con mohicana de metalero de añublo"] = {
247220,
},
["Máscara de pelopincho de metalero de añublo"] = {
247221,
},
["Máscara de pelo de punta de metalero de añublo"] = {
247222,
},
["Máscara de sonrisa macabra de metalero de añublo"] = {
247223,
},
["Máscara de heridas dolorosas de metalero de añublo"] = {
247224,
},
["Máscara de Devlynn Styx"] = {
247225,
},
["Punto de presión"] = {
278577,
},
["Abriendo..."] = {
382212,
},
["Dirigible de la Luna Negra"] = {
247448,
},
["Mono de mina"] = {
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
["Alma del Señor de la Muerte"] = {
247518,
247523,
247524,
247525,
},
["Alma del Asesino"] = {
247520,
247521,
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
["Alma del Gran Maestro"] = {
247558,
247559,
247560,
247561,
},
["Alma del Alto Señor"] = {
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
["Runa vantus: Antorus, el Trono Ardiente"] = {
247614,
247615,
247616,
247617,
},
["Elixir de sangreluz"] = {
247619,
247620,
247622,
247625,
},
["Indumentaria: galas de cronoarúspice"] = {
247627,
},
["Indumentaria: vestimentas agrietadas"] = {
247628,
},
["Indumentaria: malla de centinela de época"] = {
247629,
},
["Indumentaria: placas de celador del tiempo"] = {
247630,
},
["Disfraz de los Gobernalle"] = {
247642,
247648,
},
["Lágrimas de los naaru"] = {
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
["Transmutar: sargerita primigenia"] = {
247701,
},
["Coraza empírea"] = {
247710,
247713,
247714,
},
["Zapatillas de reducción gravitacional"] = {
247717,
247732,
},
["Generador de agujeros de gusano: Argus"] = {
247744,
},
["Corona empírea cósmica"] = {
247751,
247754,
247755,
},
["Corona empírea abisal"] = {
247756,
247757,
247758,
},
["Prospección en masa de empirium"] = {
247761,
},
["Corona empírea elemental"] = {
247762,
247763,
247764,
},
["Corona empírea titánica"] = {
247765,
247766,
247767,
},
["Quimirina intensa mortal"] = {
247771,
},
["Lucesfena rápida"] = {
247772,
},
["Argulita maestra"] = {
247773,
},
["Labradorita versátil"] = {
247774,
},
["Alma de Asesino"] = {
247786,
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
["Moler gloria astral a granel"] = {
247861,
},
["Unir receta de cocina"] = {
247875,
},
["Trampa para cangrejos"] = {
247876,
},
["Gargantilla cubierta de maná"] = {
248012,
},
["Cadena de maná ostentosa"] = {
248013,
},
["Cadena de oración forjada con maná"] = {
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
["Tarjeta managráfica"] = {
248018,
},
["Invocar protocría Bronce"] = {
248025,
},
["Corazón en llamas"] = {
248029,
},
["Canción camaleónica"] = {
248034,
},
["Puerta a ninguna parte"] = {
248035,
},
["Fuego en las profundidades"] = {
248036,
},
["Halo interno"] = {
248037,
},
["Último aliento de Cerveza de Trueno"] = {
248044,
},
["Corrupción del Cazador de Almas"] = {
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
["Furia de la Naturaleza"] = {
248083,
364931,
},
["Pársel"] = {
248084,
},
["Celeridad de los Brisaveloz"] = {
248087,
281297,
},
["Capa de depredador oculto"] = {
248089,
},
["Arcane Barrage Procs Arcane Orb"] = {
248098,
},
["Núcleo infernal contenido"] = {
248099,
},
["Fragmentos rotos de Sindragosa"] = {
248100,
},
["Sopla el viento"] = {
248101,
281452,
},
["Pilares de Luz íntima"] = {
248102,
281291,
},
["Expurgación de inquisidor Escarlata"] = {
248103,
},
["Corona vacía"] = {
248106,
281492,
},
["Maldición de inquietud"] = {
248107,
281493,
},
["Primeros muertos"] = {
248110,
},
["Maestro cosechador"] = {
248113,
},
["Espejos de sangre de Ararat"] = {
248117,
},
["Gran ojo de la tormenta"] = {
248118,
},
["Rabiosos Valarjar"] = {
248120,
},
["Invocar acechadores de pico"] = {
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
["Pergamino infernal"] = {
248193,
},
["Destripapiedras"] = {
248198,
},
["Corte de demonio"] = {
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
["Corazón del Vacío"] = {
248296,
},
["Plataforma de salto"] = {
361937,
},
["Invocar draco Bronce intemporal"] = {
248240,
},
["Sopla Fuego"] = {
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
["Puño del condenado"] = {
248266,
},
["Guadaña de ánima"] = {
248267,
},
["Hoja de los desdichados"] = {
248269,
},
["Invocar ensamblaje bélico forjado por la Luz"] = {
250436,
},
["Martillo de Fuego de Galgann"] = {
248274,
},
["Escupeveneno"] = {
248276,
},
["Faca gancho"] = {
248277,
},
["Guía de alabastro"] = {
248295,
},
["Dije del Profeta"] = {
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
["Fuegos artificiales de celebración"] = {
308211,
},
["Pergamino de ilusión"] = {
248495,
},
["Forma de Gral"] = {
248527,
},
["Canción del mar"] = {
289971,
1249457,
},
["Embozo de ecos Arcanos"] = {
248779,
},
["Llamada a la Luz"] = {
248851,
},
["Prototipo de zapatillas de reducción gravitacional: cubierta"] = {
248872,
},
["Poción de potenciación"] = {
248921,
},
["Aceite para curtir de Enstraa"] = {
248914,
},
["Atrapando"] = {
317224,
365846,
},
["Tropa de Argus - Reclutar tábidos viles"] = {
248970,
},
["Tropa de Argus - Reclutar tábido del Vacío"] = {
248972,
},
["Tropa de Argus - Reclutar Ejército de la Luz"] = {
248974,
},
["Disipación débil"] = {
249115,
},
["Micronax"] = {
249870,
},
["Talismán de contrahechizo"] = {
250023,
},
["Arsenal: armas forjadas por la Luz"] = {
250032,
},
["Mensajero bola de cañón"] = {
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
["Pergamino de ilusión: Malandrín"] = {
250337,
},
["Invocación forjada por la Luz"] = {
250531,
},
["Bálsamo del jefe"] = {
250647,
},
["Esfera de animación"] = {
255732,
},
["Grabando geografía"] = {
250734,
},
["Tragadón sangriento"] = {
250735,
},
["Untar bálsamo de flor de tumba"] = {
250736,
},
["Vacío parasitante"] = {
250765,
250896,
},
["Susurros de L'ura"] = {
250768,
},
["Usar enlace con la matriz"] = {
250779,
},
["Tentáculo del Vacío"] = {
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
["Llamada del acechador del Vacío"] = {
250908,
250966,
},
["Poción de ocultación"] = {
250956,
252402,
},
["Capa de antoran"] = {
251104,
},
["Pechera de antoran"] = {
251105,
},
["Sobrehombros de antoran"] = {
251107,
},
["Yelmo de antoran"] = {
251108,
},
["Leotardos de antoran"] = {
251109,
},
["Guantes de antoran"] = {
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
["Festín de pescados"] = {
251254,
251258,
},
["Silbido de comida para alpacas"] = {
251267,
},
["Obediencia"] = {
354703,
364927,
},
["Arco fiable para buitres de Sezahjin"] = {
251288,
},
["Invocar a Corbyn"] = {
251291,
},
["Esmeralda de Sondaluz"] = {
251315,
},
["Poción de sangre bullente"] = {
251316,
252343,
},
["Bastón del morador de cuevas helado"] = {
253085,
},
["Indumentaria: armadura del Triunvirato bruñida"] = {
251449,
},
["Indumentaria: atavío del Triunvirato de tejido ligero"] = {
251451,
},
["Indumentaria: malla de anillas del Triunvirato extraordinaria"] = {
251453,
},
["Indumentaria: placa de batalla del Triunvirato venerada"] = {
251454,
},
["Absorbiendo fuerza vital"] = {
268180,
},
["Gancho de Sur'jan"] = {
251559,
},
["Quemar tótem"] = {
251584,
},
["Imbuir sombra"] = {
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
["Insignia del Gran Ejército"] = {
251977,
},
["Disfraz de trol de sangre"] = {
251811,
},
["Frasco de las corrientes"] = {
251836,
252350,
},
["Frasco de profundidades infinitas"] = {
251837,
252353,
},
["Frasco del vasto horizonte"] = {
251838,
252356,
},
["Frasco de la resaca"] = {
251839,
252359,
},
["Disparar boleadora"] = {
251902,
},
["Portales inestables"] = {
251925,
},
["Nova escalofriante"] = {
251940,
},
["Baluarte de llamas"] = {
251946,
255587,
},
["Forjado con martillo"] = {
251949,
251952,
},
["Ojo de los canes"] = {
251963,
255768,
255769,
},
["Llevando bala de cañón de azerita"] = {
251982,
},
["Cambiar canes"] = {
252075,
255770,
255771,
},
["Fuego purificador"] = {
252066,
},
["Crear quinteto"] = {
252089,
},
["Despedazamiento del caos"] = {
252106,
},
["Llamada del fuego"] = {
299391,
},
["Crear disfraz de trol de sangre"] = {
252296,
},
["Poción de reabastecimiento"] = {
252340,
252753,
},
["Poción de muerte acuciante"] = {
252346,
269853,
},
["Tintura de combate renovado interminable"] = {
252363,
265477,
},
["Piedra de alquimista de sirena"] = {
252370,
},
["Tintura de poder ínfimo interminable"] = {
252378,
},
["Piedra de alquimista impetuosa"] = {
252381,
},
["Jarabe de engaño de Demitri"] = {
252393,
},
["Llenando cantimplora"] = {
252541,
276940,
},
["Cortando"] = {
289597,
},
["Quemando túmulo"] = {
252718,
},
["Tótem de Sumber"] = {
252754,
},
["Debilitar vudú"] = {
252804,
},
["Enfoque radiante"] = {
454558,
463108,
},
["Vagarruinas de amatista"] = {
253004,
},
["Vagarruinas de berilio"] = {
253005,
},
["Vagarruinas rojizo"] = {
253006,
},
["Vagarruinas cerúleo"] = {
253007,
},
["Vagarruinas pardo"] = {
253008,
},
["Profanar santuario"] = {
253029,
},
["Trotacaos enajenado"] = {
253058,
},
["Can umbrío antoran"] = {
253087,
},
["Sabueso calcinado antoran"] = {
253088,
},
["Raya de maná vibrante"] = {
253106,
},
["Raya de maná luminiscente"] = {
253107,
},
["Raya de maná de brillo vil"] = {
253108,
},
["Raya de maná centelleante"] = {
253109,
},
["Placas para pezuñas endurecidas con monelita"] = {
267558,
286016,
},
["Estribos endurecidos con monelita"] = {
267560,
},
["Escudo de tormentacero"] = {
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
["Martillo de herrería de Khaz'goria"] = {
253145,
},
["Ajustador de actitud de precisión"] = {
253152,
},
["Daga de tormentacero"] = {
253158,
},
["Lanza de tormentacero"] = {
253161,
},
["Musleras de tormentacero imbuidas"] = {
253187,
},
["Musleras de tormentacero blasonadas"] = {
253188,
},
["Faja de tormentacero imbuida"] = {
253191,
},
["Faja de tormentacero blasonada"] = {
253192,
},
["Telebomba gnómica"] = {
253200,
},
["Martillo de Khaz'goria"] = {
253201,
},
["Martillo de Khaz'goria - Aura"] = {
253205,
},
["Prototipo de exterminador personal"] = {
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
["Puntualidad del Gran Padre"] = {
253285,
255932,
},
["Corrupción de Shatug"] = {
253304,
},
["Llamas de F'harg"] = {
253305,
},
["Golpe relampagueante"] = {
256067,
},
["Minas de fuego"] = {
253310,
253322,
},
["Eco de Gorshalach"] = {
253326,
},
["Construir dique de peñarroja"] = {
253373,
},
["Palabra de alivio"] = {
278645,
},
["Alahechizo violeta"] = {
253639,
},
["Rechinador dientebilis"] = {
253660,
},
["Faucesclava carmesí"] = {
253661,
},
["Eructador de ácido"] = {
253662,
},
["Ortiga de estanque"] = {
253711,
},
["Disfraz de recolector Lenguavermis"] = {
253784,
},
["Chiquitrón"] = {
253788,
},
["Experimento descartado"] = {
253790,
},
["Garra del Vacío"] = {
253793,
},
["Huesonaja"] = {
253799,
},
["Cazador del Vacío"] = {
253802,
},
["Hermana de guarida Crepuscular"] = {
253805,
},
["Abrazo de Vacío"] = {
253807,
295174,
},
["Corriente esclava"] = {
253809,
},
["Esbirro ignoto"] = {
253813,
},
["Príncipe cefiriano"] = {
253816,
},
["Bocanada"] = {
253818,
},
["Electrocución abrasadora"] = {
269891,
},
["Cuerno de batalla de la montaña"] = {
253855,
},
["Reparar generador de portal"] = {
253871,
},
["Insignia de la Gloria de Argus"] = {
253894,
253895,
1249746,
},
["Insignia del Ejército de la Luz"] = {
253896,
253897,
1249734,
},
["Can de fuego"] = {
253916,
},
["Ermitaña Telaceniza"] = {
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
["Señal de krokul de Argus"] = {
253938,
},
["Revelar"] = {
331998,
},
["Emisor de portal inestable"] = {
253977,
},
["Dar de comer al rey Ñam-Ñam"] = {
253998,
},
["Puñalada envenenada"] = {
254011,
},
["Tallar barco de juguete vrykul"] = {
254050,
},
["Machacavil glorioso"] = {
254069,
},
["Frasco de mojo envenenado"] = {
254104,
},
["Crear festín asqueroso"] = {
254105,
},
["Caja de entidades contaminadas por el Vacío"] = {
254107,
},
["Situar festín asqueroso"] = {
254108,
},
["Agente del Omnividente"] = {
254174,
},
["Pergamino de combustión"] = {
254180,
},
["Pergamino de purga"] = {
254185,
},
["Observador enojado"] = {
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
["Retoño del Vacío"] = {
254230,
254234,
},
["Glifo del retoño del Vacío"] = {
254231,
},
["Glifo de Absolución oscura"] = {
254238,
},
["Absolución oscura"] = {
254237,
},
["Hoguera cristalina"] = {
254240,
},
["Marsuul garravil"] = {
254255,
},
["Machacavil bendito"] = {
254258,
},
["Machacavil vengativo"] = {
254259,
},
["Vagarruinas uñalúgubre"] = {
254260,
},
["Azotador vil"] = {
254271,
},
["Aletacielo dócil"] = {
254295,
},
["Aletacielo afectado por la vileza"] = {
254296,
},
["Manifestación enredadora"] = {
254297,
},
["Larva de bilis fosorial"] = {
254298,
},
["Piedra de alma demoníaca"] = {
254344,
},
["Tomo de manipulación Nathrezim"] = {
254346,
},
["Gema de control de Radinax rajada"] = {
254365,
},
["Púa de maldad"] = {
254376,
},
["Pergamino de retorno eterno"] = {
254396,
},
["Microartillería de ráfaga vil"] = {
254397,
},
["Cubo de hallazgo"] = {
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
["Lanzar esfera de Luz"] = {
254503,
},
["Generador de barrera"] = {
254513,
},
["Visión del Omnividente"] = {
254533,
},
["Venda bendita superior"] = {
254535,
},
["Espada ligera destrozada"] = {
254537,
},
["Brillo del sol"] = {
254544,
},
["Turbotalbuk"] = {
254545,
},
["Favor del Impertérrito"] = {
254584,
},
["Sedal antiguo"] = {
254607,
},
["Portal al Enclave del Observador"] = {
254667,
},
["Ojo de demonio estrujado"] = {
254670,
},
["Favor del Iluminado"] = {
254706,
},
["Armonizando"] = {
254714,
373966,
},
["Carne de talbuk fresca"] = {
254742,
},
["Diablillo rebelde"] = {
254749,
},
["Interceptor M.V.S."] = {
254752,
},
["Orbe de comunicación de la Legión"] = {
254756,
},
["Uuna"] = {
254763,
},
["Pico de minero krokul"] = {
254767,
},
["Graznidos"] = {
254811,
},
["Plumamar real"] = {
254812,
},
["Invocar a Cazatiburones"] = {
254813,
},
["Recluta Marea de Hierro"] = {
254873,
},
["Quemando efigie"] = {
255030,
},
["Herboristería de Kul Tiras"] = {
255035,
},
["Minería de Kul Tiras"] = {
255040,
},
["Desuello de Kul Tiras"] = {
255065,
},
["Topografía de Kul Tiras"] = {
255066,
},
["Piedra de hogar rápida"] = {
255068,
267495,
},
["Artesanía de Kul Tiras"] = {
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
},
["Pacto de celeridad"] = {
255076,
255099,
},
["Pacto de maestría"] = {
255077,
255100,
},
["Pacto de versatilidad"] = {
255078,
255101,
},
["Fuerza costera"] = {
255103,
255105,
},
["Succión"] = {
255110,
255112,
324003,
},
["Torrente de elementos"] = {
255129,
255131,
},
["Golpes de vendaval"] = {
255141,
255143,
},
["FRITO"] = {
255252,
255394,
},
["Drenando esencia"] = {
1224458,
},
["Vendando"] = {
258650,
267467,
297415,
303713,
401534,
436889,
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
["Granada de desconcierto orgánico"] = {
255409,
},
["Destructor de tormentacero bien afinado"] = {
255459,
},
["Repositorio interdimensional de compañeros"] = {
255473,
256084,
},
["Sumergible XA-1000"] = {
255491,
256075,
},
["Administrando tónico"] = {
255525,
},
["Silbato de calavera Rastari"] = {
255588,
},
["Explosión atronadora"] = {
280380,
},
["Trueno condensado"] = {
255631,
},
["Semental Trenzamar"] = {
255695,
},
["Ravasaurio engalanado"] = {
255696,
},
["Tortu"] = {
255702,
},
["Visión elemental"] = {
255825,
},
["Tótem anulador"] = {
255876,
},
["Desterrar Vacío"] = {
255879,
},
["Encadenando"] = {
255898,
},
["Usando antídoto"] = {
255911,
},
["Encantamiento de cinturón: Proyector de horror holográfico"] = {
255936,
},
["Encantamiento de cinturón: Amplificador de espacio personal"] = {
255940,
},
["Veneno de Cazasangre"] = {
256003,
},
["Motivador de monturas de electrochoque"] = {
256008,
256072,
},
["Cabra demoníaca"] = {
256010,
},
["Todoterreno Xiwyllag"] = {
256123,
},
["Motor sobrealimentado"] = {
256132,
},
["Poción de presteza espectral"] = {
307501,
},
["Poción de pureza de alma"] = {
307199,
},
["Reorganizador de atuendo desplegable"] = {
256153,
256156,
},
["Cerveza del Hombre Muerto"] = {
256190,
},
["Leche de cabra"] = {
256192,
},
["Leche de cabra en una jarra de calavera"] = {
256195,
},
["Códice de la mente silenciosa"] = {
256230,
256234,
},
["Tomo de la mente silenciosa"] = {
256237,
},
["Naipe de la Luna Negra de Guerra"] = {
256246,
},
["Vasija mística con inscripciones"] = {
256249,
},
["Bastón de prontitud de laribola"] = {
256257,
},
["Bastón de intuición de diamante escarlata"] = {
256260,
},
["Contrato: Almirantazgo de la Casa Valiente"] = {
256276,
256277,
256434,
},
["Contrato: Orden de Ascuas"] = {
256279,
256280,
256451,
},
["Contrato: Despertar de la Tormenta"] = {
256282,
256283,
256452,
},
["Contrato: Imperio Zandalari"] = {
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
["Contrato: Buscadores Tortolianos"] = {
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
["Pergamino de vuelco"] = {
256310,
},
["Afeitando"] = {
256323,
},
["Muestra de sangre"] = {
256411,
},
["Montando"] = {
296635,
298060,
299619,
307281,
359607,
359716,
366956,
370298,
401085,
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
},
["Disparo de soga"] = {
256465,
262101,
},
["Aro de fuegoámbar"] = {
256515,
},
["Aro de ojobúho"] = {
256517,
},
["Aro de amatista marina"] = {
256519,
},
["Aro de cuarzo real"] = {
256521,
},
["Tótem cazador de almas"] = {
256659,
},
["Enfoque de Martijoya"] = {
256703,
},
["Pinchando"] = {
256738,
279508,
},
["Barda de cuero burdo"] = {
256739,
286019,
286021,
},
["Tambores de La Vorágine"] = {
256740,
},
["Traje de buceo de brilloescama"] = {
256742,
},
["Escafandra de brilloescama"] = {
256745,
},
["Botas de tempestad imbuidas"] = {
256766,
},
["Botas de tempestad blasonadas"] = {
256767,
},
["Leotardos de tempestad imbuidos"] = {
256769,
},
["Leotardos de tempestad blasonados"] = {
256770,
},
["Botas de brumascama imbuidas"] = {
256772,
},
["Botas de brumascama blasonadas"] = {
256773,
},
["Leotardos de brumascama imbuidos"] = {
256775,
},
["Leotardos de brumascama blasonados"] = {
256776,
},
["Nudillos de brumascama"] = {
256781,
},
["Nudillos de tempestad endurecidos"] = {
256784,
},
["Arco corvo de la costa"] = {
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
["Descarga ruinosa"] = {
273150,
},
["Pergamino de los perdidos"] = {
256886,
},
["Crolusco liberado"] = {
256943,
},
["Sacar estómago"] = {
257035,
},
["Capa de mar profundo bordada"] = {
257116,
},
["Guantes de mar profundo imbuidos"] = {
257120,
},
["Guantes de mar profundo blasonados"] = {
257121,
},
["Calzones de mar profundo imbuidos"] = {
257123,
},
["Calzones de mar profundo blasonados"] = {
257124,
},
["Bolsa de mar profundo"] = {
257127,
},
["Bolsa de mar profundo bordada"] = {
257128,
257129,
257130,
},
["Bandera de batalla: Espíritu de libertad"] = {
257133,
274827,
},
["Bandera de batalla: Defensa de falange"] = {
257136,
274836,
},
["Bandera de batalla: Formación veloz"] = {
257139,
},
["Alimentar papagayo"] = {
257294,
},
["Esencia despierta"] = {
257327,
},
["Guarda de almas"] = {
274458,
},
["Arrojando lanza cargada"] = {
257490,
},
["Loro peculiar de Perculia"] = {
257603,
},
["Cámara SELFI prestada"] = {
257750,
262333,
},
["Machacavil forjado por la Luz"] = {
258022,
},
["Embellecido"] = {
258053,
},
["Pezuña Trueno de Monte Alto"] = {
258060,
},
["Dardo de púas somnífero"] = {
258235,
},
["¡Aquí, perrito!"] = {
258242,
},
["Bomba de púas"] = {
258257,
},
["Repelente de púas viscoso"] = {
258278,
},
["Invocar a la pequeña Tika"] = {
274202,
},
["Bola de nieve helada"] = {
258342,
},
["Llave de primordium"] = {
258417,
},
["Pulir"] = {
258630,
},
["Mareagua imbuida"] = {
258638,
},
["Talando"] = {
258657,
},
["Silbato militar"] = {
258737,
},
["Sable de maná Nocheterna"] = {
258845,
},
["Colmillo de Gahz'rilla"] = {
258885,
},
["Mordisco de Serra'kis"] = {
258896,
},
["Huevecillo"] = {
258904,
},
["La mano de Antu'sul"] = {
258942,
},
["Talwar aguaoscura"] = {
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
["Encargo de misión especial"] = {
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
["Daga Ira Helada"] = {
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
["Tañido melancólico"] = {
259044,
259575,
270149,
279223,
},
["Cogiendo"] = {
278104,
},
["Prendiendo fuego..."] = {
275677,
},
["Encogiendo..."] = {
259144,
},
["Absorbiendo mojo de fuego"] = {
259194,
},
["Zancavacío Maldición Estelar"] = {
259202,
},
["Semental del almirantazgo"] = {
259213,
},
["Estrujando"] = {
359977,
},
["Actualizar auras de zona"] = {
305124,
344479,
},
["Confalón de los Valiente"] = {
259357,
},
["Cálamo de pluma sanguino de Lana'thel - Beneficio de inventario"] = {
259358,
},
["Garras derrotadas de Yogg-Saron"] = {
259384,
282121,
},
["Shu-zen, el Centinela Divino"] = {
259395,
},
["Banquete de galera"] = {
259409,
259420,
},
["Festín generoso de capitán"] = {
259410,
259422,
259423,
},
["Kul Tiramisú"] = {
259413,
},
["Pierna almibarada"] = {
259416,
},
["Tartaletas de bayas de cuervo"] = {
259426,
},
["Pescado de ciénaga con patatas fritas"] = {
259429,
},
["Siluro a la parrilla"] = {
259432,
},
["Lomo adobado"] = {
259435,
},
["Hogaza de los loa"] = {
259438,
},
["Pastel de marinero"] = {
259441,
},
["Mon'Dazi"] = {
259444,
},
["Pargo especiado"] = {
259447,
},
["Kris de la marea"] = {
265333,
},
["Presentando atavío"] = {
259502,
},
["Despertando a peón"] = {
268033,
},
["Presentar atavío"] = {
278549,
},
["Sellar"] = {
259527,
},
["Presentando ofrenda..."] = {
259546,
},
["Libranza de sacrificio"] = {
259612,
},
["Avatar de sacrificio"] = {
259664,
},
["Lanzar fruta"] = {
356403,
},
["Saltapantanos verde"] = {
259740,
},
["Cosechadora mielabdomen"] = {
259741,
},
["Dart"] = {
259758,
},
["Frasco ígneo vulpera"] = {
259806,
},
["Invocar barredor"] = {
263033,
},
["Mezclar"] = {
259929,
},
["Invocando a Winston"] = {
259937,
},
["Informe de inteligencia del IV:7"] = {
260012,
},
["Fumigador de garrapaterrores de Sur'jan"] = {
260060,
},
["Corcel moteado"] = {
260172,
},
["Destrero ceniciento"] = {
260173,
},
["Mula de carga aterrorizada"] = {
260174,
},
["Crindorada"] = {
260175,
},
["Locura M.O.J.O."] = {
260277,
},
["Punta de la lanza"] = {
381653,
},
["Disparo devastador"] = {
289391,
},
["Esfera de transmutación de Silus"] = {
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
["Invocar resguardo sáurido"] = {
260485,
},
["Invocar llama eterna"] = {
260486,
},
["Invocar fuegos fatuos susurrantes"] = {
260487,
},
["¡No es azerita!"] = {
260490,
},
["Amuleto de efigie Zandalari"] = {
260593,
},
["Lanzando fuego líquido"] = {
260728,
},
["Desaparición de globo"] = {
260774,
},
["Esconder arbusto"] = {
260776,
},
["Enjambre de abejas"] = {
260787,
},
["Rociar - Hechizo de cobertura"] = {
260851,
},
["Elemailtal"] = {
260887,
},
["La mente colmena"] = {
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
["Basilisco de guerra sañoso"] = {
261433,
261434,
},
["Mecamogul Mk2"] = {
261437,
274621,
},
["Desgarrabrujas"] = {
261479,
},
["Recoger babosa"] = {
335123,
},
["Activación de recoger babosa"] = {
261546,
},
["Esencia fusionada"] = {
278224,
},
["Estampilla"] = {
261602,
},
["Subidón de miel"] = {
261620,
},
["Lanzar granada de humo"] = {
261695,
},
["Minitanque silítido"] = {
261755,
},
["Lanzar trampa"] = {
377852,
},
["Enfureciendo con vudú..."] = {
261926,
},
["Pista de baile de la Prueba de Estilo"] = {
261935,
},
["Foco de la Prueba de Estilo"] = {
261938,
},
["Llamas de la Prueba de Estilo"] = {
261939,
},
["Veneno de tragadón"] = {
261951,
},
["Babitas"] = {
261981,
},
["Protodraco de Gladiador aterrador"] = {
262022,
},
["Protodraco de Gladiador siniestro"] = {
262023,
},
["Protodraco de Gladiador déspota"] = {
262024,
},
["Protodraco de Gladiador blanquecino"] = {
262025,
},
["Protodraco de Gladiador verde"] = {
262026,
},
["Protodraco de Gladiador corrupto"] = {
262027,
},
["Protodraco de Gladiador dorado"] = {
262028,
},
["Polvo de ilusión enriquecido"] = {
262119,
},
["Polvo de ilusión ligero"] = {
262120,
},
["Pergamino de sanación"] = {
262194,
},
["Botas de velocidad"] = {
262195,
},
["Misión de rastreo"] = {
1221476,
},
["Teletransporte a Avanzada de los Buscadores"] = {
262312,
},
["Clamatormentas a tiempo parcial"] = {
262324,
},
["Machacador terráneo"] = {
262420,
},
["Indumentaria: vestiduras de suplicio mental"] = {
262431,
},
["Indumentaria: armadura de rencor de la tundra"] = {
262432,
},
["Indumentaria: atuendo de centinela carmesí"] = {
262433,
},
["Indumentaria: placas espináurea"] = {
262434,
},
["Friebichos"] = {
269305,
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
["Dinamita imbuida de azerita"] = {
262990,
},
["Antorcha ardiente"] = {
268808,
},
["Manipulador titánico"] = {
263088,
},
["Halconería"] = {
263343,
},
["Palo de fuego"] = {
263401,
},
["Recoger tinta"] = {
263538,
},
["Restaurando gema de clamacielos"] = {
263619,
},
["Cuernoatroz Zandalari"] = {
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
["Hoja con polvo de azerita"] = {
263909,
},
["Remolino elemental"] = {
263984,
},
["Escuchar mi llamada"] = {
263987,
},
["François"] = {
264001,
},
["Estabilizando elemental"] = {
264046,
},
["Brutosaurio de caravana poderoso"] = {
264058,
},
["Pergamino misterioso"] = {
265708,
},
["Gafas de corgi ultracalibradas"] = {
264091,
},
["Pergamino de grabación"] = {
264149,
},
["Al compás"] = {
264198,
},
["Poción debilitante"] = {
264217,
},
["Poción de sagacidad de combate"] = {
264276,
},
["Contrapeso"] = {
286027,
},
["Dardo envenenado"] = {
264402,
},
["Alimentar a bebé"] = {
264559,
},
["Pergamino de guerra de intelecto"] = {
264760,
},
["Pergamino de guerra de Grito de batalla"] = {
264761,
},
["Pergamino de guerra de entereza"] = {
264764,
},
["Indumentaria: placas de defensor Sha'tari"] = {
264826,
},
["Indumentaria: equipo de batalla de los Lobo Gélido"] = {
264835,
},
["Indumentaria: galas de Karabor ceremoniales"] = {
264837,
},
["Mira de la cofa"] = {
264877,
264962,
},
["Recolector de monedas magnético"] = {
264894,
},
["Mojo de visión de Talanji"] = {
264922,
},
["Mira de prontitud de monelita"] = {
264959,
264967,
},
["Hacha de guerra ígnea"] = {
265000,
},
["Bastón del Bosque del Ocaso"] = {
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
["Garra del Sombramántico"] = {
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
["Munición cubierta de escarcha"] = {
265095,
265102,
},
["Cetro hechicero de encantador"] = {
265112,
},
["Controlador de tiempo inestable"] = {
265116,
283915,
283916,
},
["Gual-I: Investigación"] = {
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
["Usando remedio"] = {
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
["Escupeicor"] = {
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
["Quel'Serrar bruñida"] = {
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
["Cortadora de fatalidad Puño Negro"] = {
292975,
},
["Sierra de fatalidad Puño Negro"] = {
265416,
},
["Hoja funesta de Shahram"] = {
292991,
},
["Sauce impregnado"] = {
265421,
},
["Tintura de poder ínfimo"] = {
265440,
},
["Encantar serpiente"] = {
265447,
},
["Vapores de ira caústica"] = {
265508,
},
["Administrando antídoto"] = {
265510,
269938,
},
["Marcador de objetivos"] = {
265593,
},
["Abrir jaula improvisada"] = {
265784,
},
["Herboristería Zandalari"] = {
267458,
},
["Minería Zandalari"] = {
267482,
},
["Desuello Zandalari"] = {
267486,
},
["Plantando estandarte"] = {
272019,
292178,
},
["Crear todoterreno Xiwyllag"] = {
265935,
},
["Chasis reforzado de monelita"] = {
265937,
},
["Manijas rituales"] = {
265946,
},
["Toque de oro"] = {
265954,
},
["Lanzando antorcha"] = {
265957,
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
["Raptor zombi chiflado"] = {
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
["Mazo de Mareas"] = {
267081,
},
["Mazo de Borrascas"] = {
267083,
},
["Mazo de Profunidades"] = {
267085,
276176,
},
["Confianza"] = {
334341,
},
["Mazo de Bloqueos"] = {
267087,
276202,
},
["Elemental diminuto en un tarro"] = {
267177,
},
["Barril rojo explosivo"] = {
267193,
},
["Talismán calmante"] = {
267224,
},
["Kua'fon"] = {
267270,
},
["Susurro de Jani"] = {
267272,
},
["Lobo temible Mag'har"] = {
267274,
},
["Dados molones de Sweete"] = {
274835,
},
["Piedra de hogar de Zuldazar"] = {
267381,
},
["Glándula venenosa ponzoñosa"] = {
267402,
},
["Topografía Zandalari"] = {
267490,
},
["Artesanía Zandalari"] = {
267498,
},
["Rejuveneciendo"] = {
330615,
},
["Teletransporte a: Silithus"] = {
267619,
},
["Arrebatar"] = {
339586,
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
["Establecer mapa de piedra angular: Arboleda Corazón Oscuro"] = {
267835,
},
["Establecer mapa de piedra angular: Torreón Grajo Negro"] = {
267846,
},
["Establecer mapa de piedra angular: Catedral de la Noche Eterna"] = {
267847,
},
["Establecer mapa de piedra angular: Corte de las Estrellas"] = {
267848,
},
["Establecer mapa de piedra angular: Ojo de Azshara"] = {
267849,
},
["Establecer mapa de piedra angular: Cámaras del Valor"] = {
267850,
},
["Establecer mapa de piedra angular: Fauce de Almas"] = {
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
["Establecer mapa de piedra angular: La Arquería"] = {
267855,
},
["Establecer mapa de piedra angular: Cámara de las Celadoras"] = {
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
["Vinculaheridas"] = {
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
["Escalofrío vigorizante"] = {
267884,
},
["Recuperación efímera"] = {
267886,
},
["Presagios benditos"] = {
267889,
},
["Crecimiento sinérgico"] = {
267892,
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
["Añadir afijo de piedra angular: Tiránica"] = {
268036,
},
["Añadir afijo de piedra angular: Reforzada"] = {
268037,
},
["Añadir afijo de piedra angular: Bullente"] = {
268038,
},
["Añadir afijo de piedra angular: Volcánica"] = {
268039,
},
["Añadir afijo de piedra angular: Inquieta"] = {
268040,
},
["Añadir afijo de piedra angular: Furibunda"] = {
268041,
},
["Añadir afijo de piedra angular: Necrótica"] = {
268042,
},
["Añadir afijo de piedra angular: Potenciante"] = {
268049,
},
["Añadir afijo de piedra angular: Dolorosa"] = {
268051,
},
["Añadir afijo de piedra angular: Sanguina"] = {
268052,
},
["Añadir afijo de piedra angular: Sísmica"] = {
268053,
},
["Añadir afijo de piedra angular: Explosiva"] = {
268055,
},
["Añadir afijo de piedra angular: Detonante"] = {
268056,
},
["X-P100D"] = {
268128,
},
["Crustáceo salobre"] = {
268191,
},
["Presenciar visión del pasado"] = {
268209,
268370,
},
["Marcar misión"] = {
431124,
431126,
431127,
},
["Favor de clamavendavales"] = {
268314,
281651,
},
["Cinta"] = {
452010,
},
["Pesca en arena"] = {
268395,
},
["Corazón de elemental resonador"] = {
268441,
},
["Poción volátil"] = {
284059,
},
["Semilla de tormenta de anciano"] = {
268503,
},
["¡Hora del té!"] = {
268504,
},
["Campanillas de vendaval"] = {
268506,
},
["Regatear poder"] = {
268507,
},
["Reliquia de los Creadores"] = {
268508,
},
["Soltar barro"] = {
268526,
},
["Funcionario"] = {
268514,
},
["Espora terrible"] = {
268516,
},
["Alguita de primalista"] = {
325687,
},
["Barrera de sonido"] = {
268531,
},
["Que no te falte de nada"] = {
268533,
},
["Lo mejor"] = {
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
["Bote de petróleo viviente"] = {
268553,
},
["Tarro de miel luminoso"] = {
268557,
},
["Cuentas rituales de Rikal"] = {
268566,
},
["Baluarte de las masas"] = {
268595,
},
["Visión del maestro"] = {
268603,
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
["Ofrecer golosina"] = {
417648,
},
["Muerto a la vista"] = {
268758,
},
["Catalejo del capitán aterrador"] = {
268771,
},
["Sangre de mis enemigos"] = {
268828,
},
["Recogiendo leche"] = {
268830,
},
["Navegación versátil"] = {
268852,
268879,
},
["Navegación rápida"] = {
268894,
268897,
},
["Navegación maestra"] = {
268901,
268903,
},
["Navegación mortal"] = {
268907,
268909,
},
["Navegación incondicional"] = {
268913,
268915,
},
["Salto sísmico"] = {
435454,
435510,
435729,
435757,
},
["Red de lino espuma de marea"] = {
268965,
},
["Red de mar profundo enganchada"] = {
268966,
},
["Poción de carnificación"] = {
268985,
},
["Rama de Fuegotorvo"] = {
268999,
},
["Llave esqueleto de monelita"] = {
269062,
},
["Pergamino de desbloqueo"] = {
280493,
},
["Bomba de mojo Bombsamdi"] = {
269068,
},
["Encantamiento de cinturón: Escudo de plasma en miniatura"] = {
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
["Grebas de placas de Combatiente honorable"] = {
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
["Golpeacubiertas de Combatiente honorable"] = {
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
["Atraparrevoloteadoras"] = {
277396,
},
["Polimorfia: planta"] = {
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
["Guanteletes de malla de Combatiente honorable"] = {
269535,
269536,
},
["Leotardos de malla de Combatiente honorable"] = {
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
["Hilo de hechizo ligero"] = {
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
["Cetro hechicero de Combatiente honorable"] = {
269716,
269719,
},
["Descombobulador de Combatiente honorable"] = {
269725,
269726,
},
["Destructor de tormentacero de Combatiente honorable"] = {
269728,
269729,
},
["Bastón intuitivo de Combatiente honorable"] = {
269735,
269736,
},
["Vasija con grabados de Combatiente honorable"] = {
269741,
269742,
},
["Limpiando"] = {
303509,
355046,
},
["Establecer mapa de piedra angular: Guarida de Neltharion"] = {
269876,
},
["Desatar el poder de Zem'lan"] = {
269884,
},
["Maldad residual"] = {
269886,
},
["Tiempo de ebullición"] = {
269888,
},
["Montar telescopio"] = {
269971,
},
["Bomba de harina"] = {
270020,
},
["Aumento dañado por la batalla"] = {
270058,
317065,
},
["Desperdigar ratas"] = {
270163,
},
["Miniaturizador"] = {
428792,
},
["Pizza de piña"] = {
270372,
},
["Zarzamora"] = {
270395,
},
["Espejo oscuro"] = {
270413,
},
["Refracción Arcana"] = {
270417,
},
["Inicio de misión"] = {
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
279445,
279446,
279477,
279497,
279521,
285877,
285965,
286356,
286414,
286670,
286757,
287033,
287115,
},
["Uñagrieta de guerra sañoso"] = {
270560,
},
["Campeón de Azeroth"] = {
280710,
},
["Plantar pimpollo de mordisco de Akunda"] = {
270585,
},
["El Despertar de la Tormenta"] = {
289354,
},
["Aporreo Arcano"] = {
270669,
},
["Teletransporte a Xibala"] = {
270721,
},
["Gema de alma de tejerredes"] = {
270809,
},
["Nautilus de Hadal"] = {
270921,
},
["RADAR"] = {
270949,
},
["Bomba de racimo robot"] = {
271011,
},
["Muerte rápida de Clamañublo"] = {
271012,
279403,
},
["Caracola de susurros oscuros"] = {
271072,
},
["Ojo de carnicero"] = {
271104,
},
["Lustre dorado"] = {
271107,
},
["Mecha del mago de ignición"] = {
271117,
},
["Lanzacañonazos de Kul Tiras"] = {
271190,
},
["Maldición maestra"] = {
271249,
},
["Piedra de hogar segura"] = {
271366,
},
["Gran botón rojo de Razdunk"] = {
271374,
286603,
358833,
},
["Piedra de hogar adelantada"] = {
271433,
},
["Desarmando"] = {
278927,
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
["Escudo incapacitador"] = {
271540,
},
["Remanso centelleante"] = {
271557,
},
["Caja de música de lady Crestavía"] = {
271631,
271683,
},
["Can del Núcleo Hierro Negro"] = {
271646,
},
["Tiburón"] = {
279268,
},
["Guja de Vol'jin"] = {
271795,
275713,
},
["Fundir plata de tormenta"] = {
271802,
},
["Lentes sintéticas AZ3-R1-T4"] = {
272057,
272058,
},
["Gafas entrelazadas AZ3-R1-T4"] = {
272060,
272061,
},
["Lentes bifocales biónicas AZ3-R1-T4"] = {
272063,
272064,
},
["Óptica ortogonal AZ3-R1-T4"] = {
272066,
272067,
},
["Rugido de Rezan"] = {
272071,
},
["Atenuador de intrusión mágica"] = {
272126,
},
["Esfera de olvido"] = {
435313,
435854,
436724,
},
["Desbloquear"] = {
363810,
},
["Cabeza de Tongo"] = {
272310,
},
["Sello de destino implacable"] = {
363804,
},
["Ira de Zul"] = {
363806,
},
["Apagando llama"] = {
272332,
},
["Lanzar cebolla"] = {
272442,
},
["Murcipeste de Entrañas"] = {
272472,
},
["Pergamino de purificación"] = {
272476,
},
["Bestia fluvial de guerra sañosa"] = {
272481,
},
["Trinchando"] = {
272502,
296625,
},
["Cortes profundos"] = {
272684,
},
["Invocando espíritu"] = {
272707,
},
["Fauces serradas"] = {
272717,
},
["Ciudadela helada"] = {
272718,
},
["Fatalidad purulenta"] = {
272738,
},
["Racimo de fuego salvaje"] = {
272742,
336895,
},
["Rastro del Pavor"] = {
272770,
},
["Invocar a Trompicón"] = {
272771,
},
["Invocar al capitán Pastas"] = {
272772,
},
["Momento de reposo"] = {
272775,
},
["Brillo penetrante"] = {
272780,
},
["Diálogo abrasador"] = {
272788,
},
["Brebaje hirviente"] = {
272792,
},
["Esencia fúngica"] = {
272802,
},
["Puños de hierro"] = {
272804,
},
["Pisotón ensordecedor"] = {
272824,
},
["Pisotear a los débiles"] = {
272836,
},
["Buena estrella"] = {
272871,
},
["Brillantez atroz"] = {
272891,
},
["Poderío del vengador"] = {
272898,
},
["Llamas de prontitud"] = {
272932,
},
["Acelerante"] = {
272955,
},
["Hielo compacto"] = {
272968,
},
["Baluarte de la Luz"] = {
272976,
},
["Relámpago volcánico"] = {
272978,
},
["Disfrutar del dolor"] = {
272983,
},
["Aguas reconfortantes"] = {
272989,
},
["Primera mano"] = {
272992,
},
["Doble dosis"] = {
273007,
},
["Aliento de mártir"] = {
273027,
},
["Frío latente"] = {
273093,
},
["Experimentación horrible"] = {
273095,
},
["Furia de Rezan"] = {
273790,
429228,
},
["Invocar a engrendro de Merektha"] = {
273159,
},
["Invocar baba inmunda"] = {
273184,
},
["Invocar a Roda"] = {
273195,
},
["Invocar a Lametones"] = {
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
["Cuerno de Val'kyr"] = {
273258,
},
["Neblina de ira"] = {
273262,
},
["Veneno latente"] = {
273283,
},
["Acercar"] = {
303011,
},
["Técnica del amanecer"] = {
273291,
},
["Aceite de pescado aromático"] = {
273293,
},
["Bienestar y congoja"] = {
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
["Nieblas desbordantes"] = {
273328,
},
["Precalentar"] = {
273331,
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
["Poder de la luna"] = {
273367,
},
["Venganza de la noche"] = {
273418,
},
["Tormenta de acero"] = {
273452,
},
["Golpes abrumadores"] = {
273464,
},
["Expurgación"] = {
273473,
},
["Invocar ranas"] = {
273478,
},
["Retorcer el cuchillo"] = {
273488,
},
["Invocar bruja bailarina"] = {
273491,
},
["Momento de compasión"] = {
273513,
},
["Muerte inevitable"] = {
273521,
},
["Llamarada umbría"] = {
273523,
},
["Tragadón de las Catacumbas Putrefactas"] = {
273541,
},
["Divinidad imperturbable"] = {
273553,
},
["Flujo y reflujo"] = {
273597,
},
["Invocar cría de cobra guardiana"] = {
273839,
},
["Cadáver"] = {
388370,
},
["Invocar tragadón"] = {
274790,
},
["Intriga meticulosa"] = {
273682,
},
["Teletransporte a: Boralus"] = {
289284,
},
["Talla de Maokka"] = {
273799,
},
["Infusión de vástagos del añublo"] = {
273823,
},
["Secretos de las profundidades"] = {
273829,
},
["Transfusión inmunda"] = {
273834,
},
["Invocar pollo vengativo"] = {
273869,
},
["Norte verdadero"] = {
273935,
},
["Espíritus reforzados"] = {
273942,
},
["Vista de catalejo"] = {
273955,
},
["Voluntad de los loa"] = {
273975,
},
["Velocidad de los espíritus"] = {
273991,
},
["Sangre de tuétano"] = {
274057,
},
["Contagio glacial"] = {
274070,
},
["Putrefuerza"] = {
274081,
},
["Anillo de Zampapeces"] = {
274086,
},
["Consumir entero"] = {
274106,
},
["Invocar a Picofino"] = {
274145,
},
["Cinturón tachonado de cuernoatroz"] = {
274155,
},
["Arenas cambiantes"] = {
393985,
},
["Invocar a Taptaf"] = {
274353,
},
["Galletas recién hechas de Marie"] = {
276214,
},
["Invocar a aparecido restaurado"] = {
274380,
},
["Llamarada solar"] = {
274397,
},
["Furia de la selva"] = {
274424,
},
["Reloj de tictac incesante"] = {
274429,
},
["Hojas otoñales"] = {
274432,
},
["Baile de la muerte"] = {
274441,
},
["Visión infalible"] = {
274444,
},
["Frenesí de rabioso"] = {
274472,
},
["Invocar a raptor esquelético"] = {
274477,
},
["Plátano kajificado"] = {
274484,
},
["Presión Arcana"] = {
274594,
},
["Maestría de explosión"] = {
274596,
},
["Hipogrifo de Teldrassil"] = {
274610,
},
["Inspiración ingeniera"] = {
274644,
},
["Bomba destrozabarriles"] = {
274754,
},
["Invocar máscara tiki encantada"] = {
274760,
},
["Invocar momia"] = {
274776,
},
["Formación veloz"] = {
274847,
},
["Hilo de hechizo resistente"] = {
274973,
},
["Lanza de las mareas Zeth'jir"] = {
275042,
},
["Lazo de alpaca electrificado ultraseguro"] = {
275066,
},
["Gema de aquiescencia"] = {
275089,
},
["Combinar fragmentos abisales"] = {
275121,
},
["Frasco de invisibilidad"] = {
275122,
},
["Desenredando"] = {
303515,
428913,
428974,
428977,
428979,
},
["Lanzar al Vacío"] = {
275265,
},
["Caparazón rígido"] = {
275350,
},
["Una máscara vudú diminuta"] = {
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
["Punto crítico"] = {
275425,
},
["Una escafandra diminuta"] = {
275446,
},
["Revelaciones divinas"] = {
275463,
},
["Luz interior"] = {
275477,
},
["Corriente creciente"] = {
275488,
},
["Justicia indómita"] = {
275496,
},
["Prueba de poderío"] = {
275529,
},
["Profundidad de las Sombras"] = {
275541,
},
["Letanía piadosa"] = {
275602,
},
["Serpiente sangrienta de Nazjatar"] = {
275623,
},
["Golpes pulverizadores"] = {
275632,
},
["Susurros de los condenados"] = {
275722,
},
["Ojo revelador portátil"] = {
275755,
},
["Pterrordáctilo de cobalto"] = {
275837,
},
["Acechapantanos capturado"] = {
275838,
},
["Rascadunas Voldunai"] = {
275840,
},
["Enjambrista de expedición"] = {
275841,
},
["Grifo oscuro de los Crestavía"] = {
275859,
},
["Blindaje reforzado"] = {
275860,
},
["Vigía de las costas de los Canto Tormenta"] = {
275866,
},
["Explorador marino de los Valiente"] = {
275868,
},
["Listo para estallar"] = {
275892,
},
["Hoja en la oscuridad"] = {
275896,
},
["Hocico de cerdo"] = {
275903,
},
["Zarpas retorcidas"] = {
275906,
},
["Aullido resonante"] = {
275917,
},
["Abrazo de los Caído Oscuro"] = {
275924,
},
["Descomposición angustiosa"] = {
275929,
},
["Poder iracundo"] = {
275934,
},
["Picos brumosos"] = {
275975,
},
["Fauces de hierro"] = {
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
["Alambre envenenado"] = {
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
["Baraja de Borrascas"] = {
276123,
},
["Baraja de Mareas"] = {
276135,
},
["Sol del atardecer"] = {
276152,
},
["Corteza pétrea"] = {
276155,
},
["Poner equipo"] = {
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
285842,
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
["Botas de caminar sobre el agua de Kelsey"] = {
276442,
},
["Eliminar residuo abisal"] = {
276654,
},
["Reuniendo tormenta"] = {
276674,
},
["Creando falla de Vacío"] = {
276689,
},
["Demoliendo barrera"] = {
276769,
},
["Frasco místico"] = {
276970,
},
["Caldera mística"] = {
276972,
276976,
276977,
},
["Ofrecer esencia aborrecible"] = {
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
["Indumentaria: vestimentas de los Sabiomar"] = {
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
["Ola sísmica"] = {
277639,
},
["Caos aplastante"] = {
277644,
},
["Pulso firme"] = {
277651,
},
["Garfas borrosas"] = {
277653,
},
["Ascuas con rastro"] = {
277656,
},
["Orillas desbordantes"] = {
277658,
},
["Túnel de hielo"] = {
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
["Choque de sinapsis"] = {
277671,
},
["Traspasar"] = {
277673,
},
["Incandescencia radiante"] = {
277674,
},
["Defensa juiciosa"] = {
277675,
},
["Ataque relámpago de salteador"] = {
277676,
},
["Derecho divino"] = {
277678,
},
["Ofrenda de perdón"] = {
277680,
},
["Luz eterna"] = {
277681,
},
["Apariciones maliciosas"] = {
277682,
},
["14.º aniversario de WoW"] = {
277952,
},
["Conjunto de armadura de juguete"] = {
277955,
277956,
},
["Sujetando un arpón"] = {
277962,
},
["Marcar misión de rastreo"] = {
346867,
},
["Moldear sangre"] = {
278053,
},
["Botas cohete"] = {
456028,
},
["Inercia titánica"] = {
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
["Jeringa de dolencia de sangre"] = {
278112,
},
["Sable de tormentacero"] = {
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
["Zarcillo derrotado de G'huun"] = {
278161,
},
["Vaina espinosa"] = {
278227,
},
["Furia del Señor del Bosque"] = {
278231,
},
["La manzana mordida"] = {
278234,
},
["Piedra de hogar del Gran Padre Invierno"] = {
278244,
},
["Tempestad de la hojafilo"] = {
278248,
},
["Tempestad aviaria"] = {
278251,
},
["Vibropotenciado"] = {
278260,
},
["Sabiduría del Señor del Bosque"] = {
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
["Odio sangriento"] = {
278356,
},
["Furia resentida"] = {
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
["Tempestad convulsa"] = {
278383,
},
["Invocar vendaval"] = {
278385,
},
["Instintos desalmados"] = {
278389,
},
["Detector de azerita improvisado"] = {
278411,
},
["Runa de arma eterna"] = {
278479,
},
["Escarcha asesina"] = {
278480,
},
["Heridas ulcerativas"] = {
278482,
},
["Huesos del condenado"] = {
278484,
},
["Tempestad de hielo"] = {
278487,
},
["Sorpresa final"] = {
278489,
},
["Hojas sedientas"] = {
278493,
},
["Planeador de tormentas"] = {
278499,
},
["Ojos iracundos"] = {
278500,
},
["Ciclo vinculante"] = {
278502,
},
["Sol de mediodía"] = {
278505,
},
["Metralla lunar"] = {
278507,
},
["Laceraciones sangrantes"] = {
278509,
},
["Regeneración sangrienta"] = {
278510,
},
["Ira del guardián"] = {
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
["Supervivencia salvaje"] = {
278532,
},
["Cara a cara"] = {
278533,
},
["Chispa galvanizadora"] = {
278536,
},
["Eco explosivo"] = {
278537,
},
["Incineración doble"] = {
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
["Movimientos elusivos"] = {
278571,
},
["Espíritus elevados"] = {
278576,
},
["Golpes meridianos"] = {
278580,
},
["Gracia del justicar"] = {
278593,
},
["Caída del alba"] = {
278594,
},
["Escudo a propulsión"] = {
278605,
},
["Vanguardia inspiradora"] = {
278609,
},
["Inquisidor implacable"] = {
278617,
337297,
},
["Sermón desdeñoso"] = {
278629,
},
["Luminiscencia duradera"] = {
278643,
},
["Llama sagrada"] = {
278655,
},
["Fénix espectral"] = {
278656,
},
["Coros de demencia"] = {
278661,
},
["Asfixia invisible"] = {
278666,
},
["Paraíso perdido"] = {
278675,
},
["Un as en la manga"] = {
278676,
},
["El primer baile"] = {
278681,
},
["Armonía natural"] = {
278697,
},
["Llamada de Wa'mundi"] = {
278712,
},
["Espíritus diluviales"] = {
278715,
},
["Agonía repentina"] = {
278721,
},
["Llamada sombría"] = {
278727,
},
["Meteoro demoníaco"] = {
278737,
},
["Conocimiento prohibido"] = {
278738,
},
["Estragos múltiples"] = {
278747,
},
["Inferno caótico"] = {
278748,
},
["Señor de la guerra"] = {
278752,
},
["Ira bullente"] = {
278757,
},
["Aluvión temerario"] = {
278758,
},
["Represalia cruel"] = {
278760,
},
["Fortaleza férrea"] = {
278765,
},
["Gran raya de mar"] = {
278803,
},
["Astucia de león"] = {
278806,
},
["Gracia de león"] = {
278815,
},
["Frío de las runas"] = {
278859,
},
["Pilón eléctrico de cuerda"] = {
278869,
},
["Lanzar orujo tiki"] = {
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
["Rocío zumbante"] = {
278878,
},
["Cortapétalo"] = {
278880,
},
["Borrasca embotellada"] = {
278897,
},
["Abdomen de alebrilla"] = {
278903,
},
["Escama Rompepedras"] = {
278907,
},
["Pluma de vuelo veraz"] = {
278908,
},
["Diente delicadamente serrado"] = {
278911,
},
["Lanzar pez globo brillante"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["Polvo de centella"] = {
278917,
},
["Pegaso ígneo"] = {
278966,
},
["Medusa de oleaje"] = {
278979,
},
["Barrica-diana de gnoll"] = {
279063,
},
["Galleta de mascota fantasmal"] = {
279065,
},
["Retorno de vinculación de espíritu decaído"] = {
279066,
},
["Invocar tótem de fiesta"] = {
279072,
},
["Medusa disco"] = {
279073,
},
["Hoguera de Akunda"] = {
279076,
},
["Golpe purificante"] = {
279078,
},
["Calavera de viajero"] = {
279083,
},
["Combustión de alimaña"] = {
279092,
},
["Lanzar dispositivo explosivo"] = {
279100,
},
["Raíces"] = {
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
["Afición a la sangre"] = {
279172,
},
["Anguila abisal"] = {
279205,
},
["Abejorro de Brisamarina"] = {
279206,
},
["Halcón de Corlain"] = {
279207,
},
["Jabato de Drustvar"] = {
279208,
},
["Cola de algodón demenciada"] = {
279209,
},
["Arácnida Dientebilis"] = {
279210,
},
["Papagayo Alamagna"] = {
279211,
},
["Perro de la pradera mecánico"] = {
279212,
},
["Cachorro de mimbre"] = {
279213,
},
["Cuernoatroz diminuto"] = {
279214,
},
["Muerdespinillas Zandalari"] = {
279215,
},
["Larva sanguinaria"] = {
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
["Vástago de Jani"] = {
279220,
},
["Sapo de pantano"] = {
279221,
},
["Aojador detestable"] = {
279224,
},
["Prole de saurolisco"] = {
279225,
},
["Revoloteador azul"] = {
279226,
},
["Punzador de agua dulce"] = {
279227,
},
["Rana carmesí"] = {
279228,
},
["Cangrejo ermitaño erosionado"] = {
279230,
},
["Avispa picarena"] = {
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
["Lomo argénteo"] = {
279266,
},
["Encantador"] = {
279270,
},
["Dar de comer al brutosaurio un pastel de macedonia"] = {
279312,
},
["+20 en ingeniería de Kul Tiras"] = {
279347,
},
["Asistente digitalizado"] = {
279359,
},
["Guantelete complejo"] = {
279361,
},
["Bomba de esporonita"] = {
279367,
},
["Gota de azerita"] = {
279365,
},
["Cautivador"] = {
279366,
},
["Zampona mecanizada"] = {
279368,
},
["Tarántula gigante"] = {
279371,
},
["Cobra real"] = {
279372,
},
["Armadura de desguazador vulpera"] = {
279407,
},
["Estandarte de batalla Voldunai"] = {
279408,
},
["Tajo de carnicero"] = {
279426,
},
["Ornitosaurio perdido"] = {
279433,
},
["Bebé tragadón"] = {
279435,
},
["Faucepunzante de conquistador"] = {
279454,
},
["Caballo mesteño de las Tierras Altas"] = {
279456,
},
["Mesteño de las Tierras Altas domado"] = {
279457,
},
["Vengador Crepuscular"] = {
279466,
},
["Saltasimas cuernorrisco"] = {
279467,
},
["Can eterno de Qinsho"] = {
279469,
},
["Cuernoatroz pellejopálido"] = {
279474,
},
["Reminiscencia"] = {
279486,
},
["Redemática 5000"] = {
279490,
},
["Neblina de sangre"] = {
279524,
},
["Sacrificador salvaje"] = {
279527,
},
["Crin con capas"] = {
279552,
},
["Raptor albino presto"] = {
279569,
},
["Garrapaterror sanguijuela"] = {
279576,
},
["Burrito"] = {
279608,
},
["Rompecalaveras"] = {
279611,
},
["Reptadora afelpada"] = {
279631,
},
["Rebrote de Aldrus"] = {
279638,
},
["Espíritu animado"] = {
279642,
},
["Agitavacío"] = {
279643,
},
["Orbe titánico diminuto"] = {
279657,
},
["Costras"] = {
279686,
},
["Puntero láser"] = {
279704,
},
["Piofurioso"] = {
279723,
},
["Plumainfame"] = {
279724,
},
["Esencia de invocación"] = {
279740,
279758,
279764,
279792,
},
["Pergamino de regreso lujoso"] = {
279741,
},
["Verdad interior"] = {
279742,
},
["Ratón robot"] = {
279765,
},
["Cuidado de la arboleda"] = {
279778,
},
["Potencial ígneo"] = {
279829,
},
["Impacto anómalo"] = {
279867,
},
["Alafunesta Secacorteza"] = {
279868,
},
["Comandante supremo"] = {
279878,
},
["Presteza de Torga"] = {
279882,
},
["Fulgor explosivo"] = {
279909,
},
["Golpes de palma abierta"] = {
279918,
},
["Vínculo terrestre"] = {
279926,
},
["Fozrukito"] = {
279929,
},
["Gorro brasero"] = {
279934,
},
["Tripa nauseabunda"] = {
279963,
},
["Rostro espectral"] = {
279977,
},
["Máscara de la Hermandad"] = {
279983,
},
["Lanzar roca de diversión mágica"] = {
279989,
},
["Maldición de Aterracorazón"] = {
279997,
},
["Cazador de almas Drust"] = {
280007,
},
["Dar de comer al brutosaurio una sandía primitiva"] = {
280050,
},
["Dar de comer al brutosaurio una brocheta de serpiente"] = {
280051,
},
["Refrigerador Ira Helada"] = {
280053,
},
["Blindaje sobreforjado"] = {
280058,
},
["Blindaje Roca Negra"] = {
280059,
},
["Grisgrís de bigotes de rata"] = {
280064,
},
["Pata de conejo"] = {
280065,
},
["Cola paso alegre"] = {
280070,
},
["Barrita de cereales fragorosos"] = {
280071,
},
["Chicle de menta"] = {
280073,
},
["Patatas \"saludables\""] = {
280074,
},
["Armadura sin forjar"] = {
280080,
},
["Gong Secacorteza"] = {
280084,
},
["Catalejo modificado"] = {
280091,
},
["Rastreando bandera"] = {
280114,
},
["Disfraz de Korvork"] = {
280121,
},
["Morrión de Molok"] = {
280133,
},
["Brebaje fuego rápido"] = {
280134,
},
["Beja"] = {
280157,
},
["Minitorre de asedio"] = {
280185,
},
["Minimáquina de guerra"] = {
280188,
},
["Torre de asedio de juguete"] = {
280190,
},
["Máquina de guerra de juguete"] = {
280196,
},
["Salchicha embrujada"] = {
280276,
},
["Salchicha embrujada Aterracorazón"] = {
280282,
},
["Daga en la espalda"] = {
280284,
},
["Tambor ritual de Oomgut"] = {
280308,
},
["Crear cachorro de mimbre"] = {
280310,
},
["Cría de Solescama"] = {
280331,
},
["Tunelador de sangrita"] = {
280332,
},
["Bufiditos"] = {
280333,
},
["Cría de flancoalmizcle"] = {
280334,
},
["Conchasalada joven"] = {
280335,
},
["Cría de kunchong"] = {
280336,
},
["Correolas Luz Fría"] = {
280337,
},
["Parasitador Voru'kar"] = {
280338,
},
["Rito de sangre"] = {
280407,
},
["Incitar a la manada"] = {
280410,
},
["Remolino de arena"] = {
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
["Poderío combinado"] = {
280580,
},
["Voluntad colectiva"] = {
280581,
},
["Foco del campo de batalla"] = {
280582,
},
["Resolución de Sylvanas"] = {
280598,
},
["Comprobar singularidad"] = {
280608,
352230,
},
["Saltarina con amortiguador"] = {
280617,
},
["Sanguinaria hinchada"] = {
280618,
},
["Resbalín"] = {
280619,
},
["Poderío de liberador"] = {
280623,
},
["Última ofrenda"] = {
280624,
},
["La unión hace la fuerza"] = {
280625,
},
["Luchar unidos"] = {
280626,
},
["Precisión de campo de batalla"] = {
280627,
},
["Dedicación de Anduin"] = {
280628,
},
["Vela de cera de bigote"] = {
280632,
},
["Absorbiendo"] = {
280636,
290822,
291566,
},
["Crustabalde"] = {
280727,
},
["Señor Pinzas"] = {
280728,
},
["Garfa vil demenciado"] = {
280729,
},
["Trotador Almapura"] = {
280730,
},
["Legendario de Legion: Aumenta el daño infligido"] = {
280737,
},
["Legendario de Legion: Aumenta la sanación realizada y el daño infligido"] = {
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
["Embajador ogro"] = {
281266,
},
["Disfraz de trogg"] = {
281298,
},
["Hozenando"] = {
281302,
},
["Máscara de mono esquelético"] = {
281303,
},
["Fan"] = {
281372,
},
["Teletransporte a: Dazar'alor"] = {
289283,
},
["Vinculando"] = {
281423,
},
["Resonar"] = {
351340,
},
["Mejora de proceso"] = {
281543,
281797,
},
["Escrutinio de Landoi"] = {
281544,
},
["Gran recopilación del traumatizador Ley"] = {
281547,
},
["Catapulta de despojos"] = {
281554,
},
["Añadiendo"] = {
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
1314571,
1314982,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["Torre sin límites"] = {
281613,
},
["Corte de la muerte"] = {
281712,
},
["Brisamarina"] = {
281723,
},
["Buscadores de polvo de capitán"] = {
281725,
},
["Faja de cadena de ancla"] = {
281726,
},
["Vientos alisios"] = {
281841,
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
["Bombamática 9000"] = {
377680,
},
["Ofrenda de viento"] = {
288304,
},
["Infiltración"] = {
282119,
},
["Brazales de satén de Combatiente siniestro"] = {
282165,
282166,
},
["Cinturón de satén de Combatiente siniestro"] = {
282169,
282170,
},
["Pantalones de satén de Combatiente siniestro"] = {
282176,
282177,
},
["Mitones de satén de Combatiente siniestro"] = {
282192,
282193,
},
["Botas de satén de Combatiente siniestro"] = {
282195,
282196,
},
["Capa de satén de Combatiente siniestro"] = {
282275,
282276,
},
["Arco de Combatiente siniestro"] = {
282278,
282281,
},
["Guardabrazos de malla de Combatiente siniestro"] = {
282288,
282289,
},
["Guardarrenes de malla de Combatiente siniestro"] = {
282291,
282292,
},
["Leotardos de malla de Combatiente siniestro"] = {
282303,
282305,
},
["Guanteletes de malla de Combatiente siniestro"] = {
282307,
282308,
},
["Botines de malla de Combatiente siniestro"] = {
282310,
282311,
},
["Guardabrazos de cuero de Combatiente siniestro"] = {
282313,
282314,
},
["Guardarrenes de cuero de Combatiente siniestro"] = {
282319,
282320,
},
["Leotardos de cuero de Combatiente siniestro"] = {
282322,
282323,
},
["Guanteletes de cuero de Combatiente siniestro"] = {
282325,
282326,
},
["Botines de cuero de Combatiente siniestro"] = {
282328,
282329,
},
["Bastón intuitivo de Combatiente siniestro"] = {
282344,
282345,
},
["Invocar bombabots de mecha corta"] = {
282460,
},
["Remendando el tiempo"] = {
282473,
},
["Invocar Muñeco diana sup3rmejorado"] = {
282485,
},
["Invocar sup3rc3n7inela Mk. X8.0"] = {
282519,
},
["¡Inventar!"] = {
298196,
298221,
},
["Destrero de Kul Tiras"] = {
282682,
},
["Caparazón umbrío"] = {
295271,
},
["Vara encantadora de Iwen"] = {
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
["Vasija con grabados de Combatiente siniestro"] = {
282804,
282805,
},
["Descombobulador de Combatiente siniestro"] = {
282807,
282808,
},
["Destructor de tormentacero de Combatiente siniestro"] = {
282810,
282811,
},
["Cetro hechicero de Combatiente siniestro"] = {
282855,
282857,
},
["Arma de asta de Combatiente siniestro"] = {
282860,
282861,
},
["Faca de Combatiente siniestro"] = {
282863,
282864,
},
["Hoja de hechizo de Combatiente siniestro"] = {
282866,
282867,
},
["Golpeacubiertas de Combatiente siniestro"] = {
282869,
282870,
},
["Alfanje de Combatiente siniestro"] = {
282872,
282873,
},
["Escudo de Combatiente siniestro"] = {
282878,
282879,
},
["Guardabrazos de placas de Combatiente siniestro"] = {
283237,
283238,
},
["Ejemplo"] = {
282930,
},
["Sup3rmódulo: muñeco de entrenamiento"] = {
283094,
},
["Sup3rmódulo: invocar bombabots de mecha corta"] = {
283098,
},
["Sup3rmódulo: c3n7inela Mk. X8.0"] = {
283100,
},
["Cabeza de tridente"] = {
283101,
},
["Mango de tridente"] = {
283102,
},
["Leyendo pergamino"] = {
430024,
},
["Guardarrenes de placas de Combatiente siniestro"] = {
283240,
283241,
},
["Grebas de placas de Combatiente siniestro"] = {
283243,
283244,
},
["Guanteletes de placas de Combatiente siniestro"] = {
283247,
283248,
},
["Botas de placas de Combatiente siniestro"] = {
283250,
283251,
},
["Invocar cartel"] = {
283455,
291486,
},
["Lanzar bollo de grano ámbar"] = {
283511,
},
["Globo con forma de caballo"] = {
283740,
},
["Globo con forma de múrloc"] = {
283741,
},
["Globo con forma de lobo"] = {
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
["Contrato: Defensores del Honor"] = {
284277,
284296,
284297,
},
["Palabras de Akunda"] = {
284357,
},
["Recoger almas"] = {
284447,
},
["Pulso acelerado"] = {
318266,
318492,
318496,
},
["Trampa de fardo de madera dura"] = {
284729,
},
["Reclamar avanzada"] = {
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
["Bengala SOS"] = {
285052,
},
["Obsequio de N'Zoth"] = {
295689,
},
["Calzones de mar profundo reforzados"] = {
285085,
},
["Guantes de mar profundo reforzados"] = {
285086,
},
["Botas de brumascama reforzadas"] = {
285087,
},
["Grebas de brumascama reforzadas"] = {
285088,
},
["Faja de tormentacero reforzada"] = {
285089,
},
["Musleras de tormentacero reforzadas"] = {
285090,
},
["Botas de tempestad reforzadas"] = {
285091,
},
["Leotardos de tempestad reforzados"] = {
285092,
},
["Calzones de mar profundo templados"] = {
285093,
},
["Guantes de mar profundo templados"] = {
285094,
},
["Botas de brumascama templadas"] = {
285095,
},
["Grebas de brumascama templadas"] = {
285096,
},
["Faja de tormentacero templada"] = {
285097,
},
["Musleras de tormentacero templadas"] = {
285098,
},
["Botas de tempestad templadas"] = {
285099,
},
["Leotardos de tempestad templados"] = {
285100,
},
["Poción humanizadora"] = {
285343,
},
["Entusiasta de las camisetas"] = {
285357,
},
["Piedra de hogar de anciano lunar"] = {
285362,
},
["Piedra de hogar adorable de Pies Rápidos"] = {
285424,
},
["Sacudida atronadora"] = {
285469,
},
["Corriente helada"] = {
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
["Tocado por la luna"] = {
285495,
},
["Orgullo Gurubashi"] = {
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
["Runa vantus: Batalla de Dazar'alor"] = {
285591,
285639,
285640,
285641,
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
["Tarántula de Crestagrana"] = {
285843,
},
["Mejora de puesto de avanzada"] = {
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
["Directo, sin persecución"] = {
285958,
},
["Piedra de hogar de jardinero noble"] = {
286031,
},
["Festín sanguinario"] = {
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
["Capa desgastada"] = {
286277,
},
["Piedra de hogar de tragafuegos"] = {
286331,
},
["Salvaguarda de Gladiador"] = {
286341,
},
["Maldición de Gladiador"] = {
286349,
305251,
305252,
},
["Piedra de hogar de juerguista de la Fiesta de la Cerveza"] = {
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
["Vástago de truenagarto"] = {
286482,
},
["Vástago de Pa'ku"] = {
286483,
},
["Engendro de Krag'wa"] = {
286484,
},
["Invocar a la Camarera Negra"] = {
286542,
},
["Agrandando"] = {
286559,
},
["Nada personal"] = {
286573,
},
["Curiana mecánica"] = {
286574,
},
["Rata paria"] = {
286576,
},
["Perroalarma"] = {
286582,
},
["Danza de Chi-Ji"] = {
286585,
},
["Minitanque araña"] = {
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
["Lentes bifocales biónicas 4N1-M4-D4S"] = {
286865,
},
["Lentes bifocales biónicas 4N1-M4-D4S cargadas"] = {
286866,
},
["Gafas entrelazadas 4N1-M4-D4S"] = {
286868,
},
["Gafas entrelazadas 4N1-M4-D4S cargadas"] = {
286869,
},
["Óptica ortogonal 4N1-M4-D4"] = {
286871,
},
["Óptica ortogonal 4N1-M4-D4 cargada"] = {
286872,
},
["Lentes sintéticas 4N1-M4-D4S"] = {
286874,
},
["Lentes sintéticas 4N1-M4-D4S cargadas"] = {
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
["Redescombobulador"] = {
287052,
},
["Furia de Xuen"] = {
287055,
440837,
},
["Invocación siniestra"] = {
287059,
},
["Silbato de la brigada ciudadana"] = {
287080,
},
["Consecuencias atroces"] = {
287093,
},
["Reparaciones de emergencia"] = {
291077,
},
["Convicción honrada"] = {
287126,
},
["Cosecha temprana"] = {
287251,
},
["Brillo de Luz"] = {
287268,
},
["Indignación de cría de Escarcha"] = {
287283,
},
["Cristal de maná recogido"] = {
287287,
},
["Cambio de marea"] = {
287300,
},
["Promesa de liberación"] = {
287336,
},
["Revelación súbita"] = {
287355,
},
["Bastión de poderío"] = {
287377,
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
["Baluarte de los ancestros"] = {
287604,
},
["Aspirador de azerita"] = {
287634,
},
["Brebajes de boticario"] = {
287631,
},
["Fragmentos de caos"] = {
287637,
},
["Hojas resonantes"] = {
287649,
},
["Hambre insaciable"] = {
287662,
},
["¡Por el Dioh de la Sangre!"] = {
287688,
},
["Estratagema superior"] = {
287699,
},
["Disparos emergentes"] = {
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
["Púlsar Arcano"] = {
287773,
},
["Talismán de ankh antiguo"] = {
287774,
},
["Facultad potenciada"] = {
287803,
},
["Usar culebrina improvisada"] = {
287816,
},
["Huir o combatir"] = {
287818,
},
["Terror de la mente"] = {
287822,
},
["Infusión secreta"] = {
287829,
},
["Pacto de Bwonsamdi"] = {
364915,
},
["VIGOR activado"] = {
287915,
},
["Sobrecarga oscilante"] = {
287917,
},
["Bálsamo de la naturaleza"] = {
287938,
},
["Rapidax"] = {
287997,
},
["Espejo de destino entrelazado"] = {
287999,
},
["Andarín"] = {
288006,
},
["Tanzil"] = {
288009,
},
["Barrera de diamantes"] = {
288034,
},
["Pan de frutos silvestres"] = {
288029,
},
["Filete con patatas sazonado"] = {
288033,
},
["Elemental impetuoso"] = {
288046,
},
["Buen loro"] = {
288054,
},
["Ferocidad desbocada"] = {
288056,
},
["En espera"] = {
288079,
},
["Acero frío y sangre caliente"] = {
288080,
},
["Agilidad mental"] = {
288121,
},
["FURIA"] = {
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
["Establecer mapa de piedra angular: Fuerte Libre"] = {
288237,
},
["Establecer mapa de piedra angular: Reposo de los Reyes"] = {
288239,
},
["Establecer mapa de piedra angular: Altar de la Tormenta"] = {
288241,
},
["Establecer mapa de piedra angular: Asedio de Boralus"] = {
288242,
},
["Establecer mapa de piedra angular: Templo de Sethraliss"] = {
288243,
},
["Establecer mapa de piedra angular: VETA MADRE"] = {
288244,
},
["Establecer mapa de piedra angular: Catacumbas Putrefactas"] = {
288246,
},
["Establecer mapa de piedra angular: Tol Dagor"] = {
288247,
},
["Establecer mapa de piedra angular: Mansión Crestavía"] = {
288248,
},
["Añadir afijo de piedra angular: Infestada"] = {
288250,
},
["Invocación de Yu'lon"] = {
289521,
},
["Zarpa cortante de Kimbul"] = {
288328,
},
["Magus de los muertos"] = {
288417,
},
["Zarpanegra"] = {
288438,
},
["Golpeando el yunque"] = {
288452,
},
["Centinela de Costa Oscura"] = {
288486,
},
["Quimera de Vallefresno"] = {
288495,
},
["Kodo asustado"] = {
288499,
},
["Sable de la noche pardo"] = {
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
["Intuición primigenia"] = {
288570,
},
["Ráfaga de Cyclarus"] = {
288582,
},
["Saltapantanos azul"] = {
288587,
},
["Saltapantanos amarillo"] = {
288589,
},
["Detective Ray"] = {
288592,
},
["Gotita de agua de Hydrath"] = {
288595,
},
["Antárbol en llamas perpetuas"] = {
288597,
},
["Medusa del Vacío"] = {
288598,
},
["Zur'aj el Menguado"] = {
288600,
},
["Mapa de exploración de la Séptima Legión"] = {
288601,
},
["Mapa de exploración de los Defensores del Honor"] = {
288602,
},
["Gloria del Alba"] = {
288634,
},
["Caballito de agua salada"] = {
288711,
},
["Cuernoviejo petrapiel"] = {
288712,
},
["Alatemible sanguinario"] = {
288714,
},
["Cazador sangriento"] = {
288720,
},
["Escamatrueno de isla"] = {
288721,
},
["Yegua resucitada"] = {
288722,
},
["Crolusco de caparazón rubí"] = {
288735,
},
["Crolusco de caparazón azur"] = {
288736,
},
["Sable de la luna de la sacerdotisa"] = {
288740,
},
["Poder tentador"] = {
288749,
},
["Transformación caótica"] = {
288754,
},
["Tabla de olas del Bosque Nudoso"] = {
288758,
},
["Almas vinculadas"] = {
288802,
},
["Hojarruna sangrienta"] = {
289339,
},
["Gramola de Meerah"] = {
288851,
},
["Bebé petrapiel"] = {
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
["Hora de la siega"] = {
288878,
},
["Prole de plumaumbría"] = {
288889,
},
["Vigilaalba albino"] = {
288890,
},
["Zumbón llamaguijón"] = {
288895,
},
["Lord Guauwington"] = {
288901,
},
["Restallalengua"] = {
288910,
},
["Chilliditos"] = {
288914,
},
["Vástago de escamatrueno"] = {
288916,
},
["Octópodo carmesí"] = {
288919,
},
["Pacto traicionero"] = {
288953,
},
["Escrito sobre susurros oscuros empapado de sangre"] = {
288956,
},
["Prosperidad en el caos"] = {
288973,
},
["Mantener la cabeza fría"] = {
288979,
},
["MGOD"] = {
289083,
},
["Atracavientos de Dazar'alor"] = {
289101,
},
["Estrujar"] = {
313033,
},
["Anillo de ojo de kraken imbuido"] = {
289174,
},
["Anillo de ojo de kraken blasonado"] = {
289175,
},
["Anillo de ojo de kraken vivaz"] = {
289180,
},
["Anillo de ojo de kraken eterno"] = {
289181,
},
["Capucha de repuesto de forestal oscura"] = {
291148,
},
["Gas de Kelp'thar"] = {
289209,
},
["Ángel de la Resurrección: Brynja"] = {
289277,
},
["Glifo de las mareas"] = {
289312,
289313,
},
["Explosión de salvajismo"] = {
289314,
},
["Estrategia de salida"] = {
289322,
},
["Cangrejo cascarrabias"] = {
289330,
},
["Ancla de mano"] = {
289337,
},
["Glifo del Despertar de la Tormenta"] = {
289356,
},
["Vigía noctivelado"] = {
289359,
},
["Invocación pandémica"] = {
289364,
},
["Eco de Elune"] = {
289474,
},
["Lustre incandescente"] = {
289522,
},
["Escalofrío eterno"] = {
289525,
},
["Caja de música de los Valiente"] = {
289531,
},
["Bufé de desayuno de Colmillo Dorado"] = {
289533,
},
["Cuenco de pez globo brillante"] = {
289536,
},
["Tormenta glacial de las mareas"] = {
289555,
},
["Robot gorila reconstruido"] = {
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
["Caminar con los espíritus"] = {
289849,
},
["Bombardero de añublo"] = {
289887,
},
["Jarabe de diez tierras"] = {
289982,
},
["Encantamiento primigenio"] = {
290028,
},
["Polvo del ocaso"] = {
290031,
},
["Himno de fanatismo"] = {
290032,
},
["Bramido reforzador"] = {
290033,
},
["Succión de tinta"] = {
290118,
},
["Extraer joya"] = {
290119,
},
["Enfocar luz"] = {
290120,
},
["Sup3rensamblaje"] = {
290121,
},
["Soñador de Sylveria"] = {
290132,
},
["Compañero vulpino"] = {
290133,
},
["Hogrus, el cerdo de la buena suerte"] = {
290134,
},
["Petardo Poderío de la Horda"] = {
290151,
},
["Petardo Orgullo del león"] = {
290152,
},
["Transmutador etéreo"] = {
290154,
},
["Capturando alma"] = {
290219,
},
["Granada de añublo neutralizado"] = {
290225,
},
["Estampar moneda"] = {
290234,
},
["Pericia del manitas mayor"] = {
290240,
},
["Senda dorada"] = {
290243,
},
["Luz del mar"] = {
290249,
},
["Jinete de meca"] = {
290255,
},
["Recuerdo de los Altonato"] = {
290280,
},
["Alaportentosa 2.0"] = {
290328,
},
["Desengarzar gema"] = {
290333,
},
["El sabor de la victoria"] = {
292137,
},
["Ámbar del ocaso"] = {
290364,
},
["Zafiro de resplandor"] = {
290365,
},
["Esmeralda de vigor"] = {
290367,
},
["Diamante de sustento"] = {
290370,
},
["Topacio estrellado"] = {
290371,
},
["Turmalina crepitante"] = {
290372,
},
["Morcilla de Boralus"] = {
290472,
290473,
},
["Juego de té aojador"] = {
290483,
},
["El juego de los caparazones maestro"] = {
290618,
},
["Lanzador de fuegos artificiales de azerita"] = {
290627,
},
["Recibir espada"] = {
292237,
},
["Estandarte de guerra de llamamiento"] = {
290636,
},
["Brillo dorado"] = {
455486,
},
["Unidad aérea R-21/X"] = {
290718,
},
["Piedra de alquimista imbuida"] = {
291085,
},
["Piedra de alquimista blasonada"] = {
291086,
},
["Lentes sintéticas blasonadas"] = {
291090,
},
["Gafas entrelazadas blasonadas"] = {
291092,
},
["Lentes bifocales biónicas blasonadas"] = {
291094,
},
["Óptica ortogonal blasonada"] = {
291096,
},
["Señor Tenacitas"] = {
291203,
},
["Picotín"] = {
291214,
},
["Ranita"] = {
291215,
},
["Escamillas"] = {
291223,
},
["Piedrasalmuera ígnea"] = {
291301,
},
["Piedrasalmuera ámbar"] = {
291304,
},
["Piedrasalmuera de jade"] = {
291305,
},
["Piedrasalmuera azur"] = {
291309,
},
["Piedrasalmuera violeta"] = {
291310,
},
["Vasija sacralizada del caminaespíritus"] = {
291371,
},
["Mecanorreptador oxidado"] = {
291492,
},
["Garrapétrea"] = {
291513,
},
["Lanzando"] = {
291514,
291624,
291784,
291786,
295851,
298979,
364685,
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
["Buscaviento azur"] = {
291537,
},
["Raya de las mareas de los Desencadenados"] = {
291538,
},
["Espíritu de la primavera"] = {
291547,
},
["Cría de plaga Kor'thik"] = {
291548,
},
["Aguijonero del Resplandor Ámbar"] = {
291549,
},
["Engendro de Garalon"] = {
291553,
},
["Cría orgullosa voraz"] = {
291560,
},
["Reencantando"] = {
291620,
},
["Recalibración"] = {
363152,
},
["Abrir grilletes"] = {
291851,
},
["Lanzar mecachuche"] = {
291863,
},
["Explosión PEM"] = {
291961,
},
["Transportador ultraseguro: Mecandria"] = {
291981,
},
["Trampa de grasa"] = {
292061,
},
["Alga tigre"] = {
292187,
},
["Raya de las mareas ankoan"] = {
292407,
},
["Flor de roca"] = {
292408,
},
["Beso de serpiente"] = {
292409,
},
["Flor del rey"] = {
292410,
},
["Raya hinchada azsh'ari"] = {
292419,
},
["Raíz de lodo"] = {
292423,
},
["Hoja de mar"] = {
292424,
},
["Flosmarea"] = {
292425,
},
["Nimbo tormentoso"] = {
295812,
},
["Marra de pieles atronadoras"] = {
292677,
292686,
293076,
},
["Regresando"] = {
292764,
},
["Una puntada a tiempo - Hilo sincrónico de Delormi"] = {
292767,
},
["Hilo sincrónico"] = {
292946,
},
["Dádiva inmortal de Azeroth"] = {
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
["Invocación de la Patrona de la Vida"] = {
299510,
299511,
299512,
299513,
},
["Sentencia de Mecandria"] = {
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
["Vial de curado continuo de Silas"] = {
293795,
},
["Glifo de Luminosidad de Dalaran"] = {
293801,
},
["Poción de prosperidad de Silas"] = {
293945,
293946,
},
["Caja de música de buscador"] = {
294001,
},
["Bocadragón real"] = {
294038,
},
["Hundidor mordaz"] = {
294039,
},
["Piedra de elementos"] = {
294117,
},
["Mecanogato X-995"] = {
294143,
},
["Rompemundos obsidiana"] = {
294197,
},
["Vial desintoxicante"] = {
294202,
},
["Pequeño Nefarian"] = {
294206,
},
["Tintineo"] = {
294211,
},
["Locuela"] = {
294231,
},
["Cecina sacudida"] = {
294253,
},
["Piedra de chispas cargada"] = {
294254,
},
["Protocolo Dorsacerado"] = {
294255,
},
["Pelota de goma"] = {
294256,
},
["Fez voltaico"] = {
294257,
},
["Limaco marino baboso"] = {
294274,
},
["Nutria babosa"] = {
294275,
},
["Octópodo baboso"] = {
294276,
},
["Pez abisal baboso"] = {
294277,
},
["Anguila babosa"] = {
294278,
},
["Cazasombras baboso"] = {
294279,
},
["Cangrejo ermitaño baboso"] = {
294280,
},
["Especias secretas"] = {
295694,
298397,
},
["Sumergir fragmentos"] = {
294350,
},
["Dije tauren antiguo"] = {
294378,
},
["Parapente de la Alianza"] = {
294383,
},
["Parapente de la Horda"] = {
294384,
},
["Terraburón G99,99"] = {
302861,
},
["Forraje hinchador"] = {
294422,
298372,
},
["Deterioro de buceo"] = {
294462,
},
["Hoja de sierra equipada"] = {
294703,
},
["Indumentaria: atuendo de camorrista"] = {
294522,
294523,
},
["Colmihierro de señor de las bestias"] = {
294568,
},
["Lobo de guerra de señor de las bestias"] = {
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
["Talismán de Obleron"] = {
294597,
298369,
298382,
},
["Talismán de Obleron x2"] = {
294600,
},
["Talismán de Obleron x3"] = {
294601,
},
["Recuerdos de Obleron"] = {
294602,
298371,
298384,
},
["Recuerdos de Obleron x2"] = {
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
["Poción de sanación costera de camorrista"] = {
294622,
},
["Poción de batalla de agilidad de camorrista"] = {
294625,
},
["Poción de batalla de fuerza de camorrista"] = {
294626,
},
["Poción de batalla de intelecto de camorrista"] = {
294627,
},
["Avatar de derramamiento de sangre"] = {
294632,
},
["Avatar de olvido"] = {
294633,
},
["Avatar del guardia de sangre"] = {
294634,
},
["Mención de los arakkoa desterrados"] = {
294666,
},
["Mención de la Orden de los Despiertos"] = {
294671,
},
["Mención de la Sociedad Patrimonial Bonvapor"] = {
294675,
},
["Mención de los Acechasablerones"] = {
294678,
},
["Mención de los orcos Lobo Gélido"] = {
294680,
},
["Hacer calcetín de múrloc limpio"] = {
294692,
},
["Mención del Consejo de los Exarcas"] = {
294702,
},
["Mención de los orcos Riecráneos"] = {
294704,
},
["Mención de la Defensa Sha'tari"] = {
294705,
},
["Pedo"] = {
294717,
},
["Imbuir Corazón de Azeroth"] = {
300948,
},
["Botas de placas de Combatiente déspota"] = {
294749,
294750,
},
["Guanteletes de placas de Combatiente déspota"] = {
294752,
294753,
},
["Grebas de placas de Combatiente déspota"] = {
294755,
294756,
},
["Escudo de Combatiente déspota"] = {
294758,
294759,
},
["Guardarrenes de placas de Combatiente déspota"] = {
294761,
294762,
},
["Guardabrazos de placas de Combatiente déspota"] = {
294764,
294765,
},
["Alfanje de Combatiente déspota"] = {
294767,
294768,
},
["Golpeacubiertas de Combatiente déspota"] = {
294770,
294771,
},
["Hoja de hechizo de Combatiente déspota"] = {
294773,
294774,
},
["Faca de Combatiente déspota"] = {
294776,
294777,
},
["Arma de asta de Combatiente déspota"] = {
294779,
294780,
},
["Cetro hechicero de Combatiente déspota"] = {
294782,
294783,
},
["Descombobulador de Combatiente déspota"] = {
294785,
294786,
},
["Destructor de tormentacero de Combatiente déspota"] = {
294788,
294789,
},
["Vasija con grabados de Combatiente déspota"] = {
294791,
294792,
},
["Bastón intuitivo de Combatiente déspota"] = {
294794,
294795,
},
["Botines de cuero de Combatiente déspota"] = {
294797,
294798,
},
["Guanteletes de cuero de Combatiente déspota"] = {
294800,
294801,
},
["Leotardos de cuero de Combatiente déspota"] = {
294803,
294804,
},
["Guardarrenes de cuero de Combatiente déspota"] = {
294806,
294807,
},
["Guardabrazos de cuero de Combatiente déspota"] = {
294809,
294810,
},
["Botines de malla de Combatiente déspota"] = {
294812,
294813,
},
["Guanteletes de malla de Combatiente déspota"] = {
294815,
294816,
},
["Leotardos de malla de Combatiente déspota"] = {
294818,
294819,
},
["Guardarrenes de malla de Combatiente déspota"] = {
294821,
294822,
},
["Guardabrazos de malla de Combatiente déspota"] = {
294824,
294825,
},
["Arco de Combatiente déspota"] = {
294827,
294828,
},
["Capa de satén de Combatiente déspota"] = {
294830,
294831,
},
["Botas de satén de Combatiente déspota"] = {
294833,
294834,
},
["Mitones de satén de Combatiente déspota"] = {
294836,
294837,
},
["Pantalones de satén de Combatiente déspota"] = {
294839,
294840,
},
["Cinturón de satén de Combatiente déspota"] = {
294842,
294843,
},
["Brazales de satén de Combatiente déspota"] = {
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
["Fragmento de concentración apexis"] = {
295017,
},
["Estandarte de los Filo Ardiente"] = {
295037,
},
["Vasija contaminada de energía vil"] = {
295042,
},
["Invocar océano hipercomprimido"] = {
295044,
},
["Toque de lo eterno"] = {
298412,
298414,
298415,
298416,
},
["Fantasmagorías aumentadas"] = {
295070,
},
["Fantasmagorías considerables"] = {
295071,
},
["Sangrevida"] = {
295078,
295165,
},
["Mención de los Rebanacabezas de Vol'jin"] = {
295101,
},
["Mención de la Mano del Profeta"] = {
295102,
},
["Vitalidad reforzada"] = {
295131,
},
["Estela asoladora"] = {
295133,
},
["Zancada profunda"] = {
295154,
},
["Resonancia del Vetamundo"] = {
295160,
295186,
295208,
295209,
298606,
298607,
298609,
298611,
},
["Vínculo malévolo"] = {
295175,
},
["Arnés de rata de Las Fauces"] = {
342780,
},
["Pacto imperecedero"] = {
295193,
295198,
},
["Esencia del iris de enfoque"] = {
298618,
298620,
298621,
298623,
},
["Marea anegadora"] = {
295254,
},
["Granada de chatarra"] = {
295294,
},
["Psique destrozada"] = {
344662,
},
["Moliendo"] = {
295356,
},
["Garraescarcha acorazado"] = {
295386,
},
["Destrero flancosangriento"] = {
295387,
},
["Lanza de olvido"] = {
295391,
},
["Brocheta de anguila"] = {
295402,
303788,
},
["Obsequio insidioso"] = {
295501,
295508,
295513,
},
["Resguardo de marinero"] = {
295411,
296456,
},
["Angustia desenfrenada"] = {
295427,
},
["Vigor efímero"] = {
295430,
},
["Consumo indiscriminado"] = {
295440,
295962,
},
["Dolor fantasma"] = {
295446,
},
["Indumentaria: armadura de senda de amarantina"] = {
295447,
},
["Indumentaria: malla de anillas de la caza intemporal"] = {
295464,
},
["Indumentaria: equipo de batalla vinculado al sueño inquieto"] = {
295471,
},
["Trapo de Hati"] = {
295523,
},
["Indumentaria: atavío ligado al espíritu tranquilo"] = {
295589,
},
["Vaina de coralhondo"] = {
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
["Dínamo anuladora"] = {
297384,
298281,
298282,
298284,
},
["Carnada"] = {
377850,
},
["Fuerza vital condensada"] = {
299312,
299313,
299314,
299315,
},
["Caparazón mudado"] = {
295858,
},
["Lección del clarividente"] = {
295948,
},
["Égida desmoronada"] = {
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
["La marea creciente"] = {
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
["Potenciación esmeralda"] = {
296126,
},
["El pozo de la existencia"] = {
299524,
299526,
299527,
299528,
},
["Recolector de metal poco común"] = {
296137,
},
["Veta de osmenita"] = {
296144,
},
["Depósito de osmenita"] = {
296148,
},
["Lanzar baya"] = {
1249627,
},
["Brillo de escamas angelicales"] = {
296206,
},
["Conducto de vitalidad"] = {
299550,
299551,
299552,
299554,
},
["Trozo prismático"] = {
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
["Legado de la hoja de las Sombras"] = {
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
["Legado del señor de la Muerte"] = {
296507,
},
["CLAC-371"] = {
296597,
},
["Llave maestra"] = {
1237238,
},
["Gancho de las profundidades"] = {
296623,
},
["Reubicador temporal"] = {
299894,
},
["Desmontar pez"] = {
296750,
},
["Halcón fúlgido"] = {
296759,
},
["Mecaciclo modelo W"] = {
296788,
},
["Zapatillas de montura hinchables"] = {
299971,
},
["Confalón de batalla Ramkahen"] = {
296806,
},
["Barda de jinete cómoda"] = {
300027,
},
["Arcana latente"] = {
296971,
305190,
},
["Tinta conductiva"] = {
296963,
},
["Cadena de sufrimiento"] = {
297104,
305188,
},
["Mesa de alimentos nutritivos pero jugosos y apetitosos para rebeldes"] = {
297048,
297106,
297107,
},
["Ojo de Theras"] = {
297061,
},
["Sopa de pescado fragante"] = {
297074,
},
["\"Big Meca\" del MecaDowals"] = {
297080,
},
["Patatuela marinera"] = {
297083,
},
["Croqueta de frito abisal"] = {
297086,
},
["Bil'Tong"] = {
297089,
},
["Alforjacaídas"] = {
300031,
},
["Sangre del enemigo"] = {
297969,
297970,
297971,
299039,
},
["Itinerante de Chatarralandia"] = {
297157,
},
["Ánima de la Vida y la Muerte"] = {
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
["Cría de Torcali"] = {
297560,
},
["Sentencia aplazada"] = {
302645,
},
["Placas para pezuñas de paso ligero"] = {
299712,
},
["Mochila cohete de Pernoóxido"] = {
1299345,
},
["Zancos acuáticos de Los Pescadores"] = {
299583,
},
["Orbis de cristallum"] = {
297849,
},
["Dinamitador de Collejas"] = {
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
["Digitalización holográfica de piedra de hogar"] = {
298068,
},
["Aislante bentónico"] = {
298109,
},
["Pollo cohete de emergencia"] = {
299099,
},
["Insignia de la Resistencia de Pernoóxido"] = {
298151,
420222,
},
["Zin'anthid"] = {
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
["Sup3rmódulo: POGO"] = {
298188,
298255,
},
["Sup3rmódulo: sup3rbobina"] = {
298189,
298257,
},
["Sup3rmódulo: cañón de chatarra"] = {
298191,
298256,
},
["Protocolo de transferencia"] = {
298208,
},
["Comprimir veneno"] = {
298210,
},
["Poción de proximidad potenciada"] = {
298225,
298728,
},
["Poción de resolución enfocada"] = {
298317,
298746,
},
["Recuerdo de sueños lúcidos"] = {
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
["Añadir afijo de piedra angular: Segadora"] = {
298378,
},
["Savia viviente"] = {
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
["Multiplicador de fuerza"] = {
298439,
298440,
300788,
},
["La fuerza desatada"] = {
299321,
299322,
299323,
299324,
},
["Reverberaciones persistentes"] = {
298561,
},
["Fisura estrepitosa"] = {
298562,
},
["Temblores violentos"] = {
298563,
},
["Poderío del Quiebramundos"] = {
298564,
},
["El Crisol de Llamas"] = {
298601,
298603,
298604,
298605,
},
["Runa vantus: Palacio Eterno"] = {
298625,
298639,
298647,
298648,
},
["Gafas entrelazadas A5C-3N-D1D4S"] = {
299008,
},
["Aplicando"] = {
298668,
},
["Himno de combate"] = {
298717,
},
["Bramido vigorizante"] = {
298719,
},
["Polvo Crepuscular"] = {
298721,
},
["Encantamiento de las mareas"] = {
298722,
},
["Frasco de las corrientes superior"] = {
298836,
298845,
},
["Frasco de profundidades infinitas superior"] = {
298837,
298848,
},
["Frasco del vasto horizonte superior"] = {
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
["Caldera mística superior"] = {
298861,
298864,
},
["Simulador de océano"] = {
298869,
},
["Don del clarividente"] = {
298884,
},
["Llamarada insaciable"] = {
298891,
},
["Apariencia necrótica"] = {
306095,
},
["Joyatrón 7000"] = {
298926,
298930,
},
["Disfraz de k'thir económico"] = {
298948,
},
["Oblación de Ignan"] = {
298952,
},
["Buzo de falla"] = {
298955,
},
["Piedra de alquimista aplastante"] = {
298996,
},
["Piedra de alquimista ascendida"] = {
298997,
},
["Musleras de osmenita reforzadas"] = {
298999,
},
["Musleras de osmenita con franjas"] = {
299000,
},
["Faja de osmenita reforzada"] = {
299002,
},
["Faja de osmenita con franjas"] = {
299003,
},
["Lentes sintéticas A5C-3N-D1D4S"] = {
299005,
},
["Lentes sintéticas A5C-3N-D1D4S cargadas"] = {
299006,
},
["Gafas entrelazadas A5C-3N-D1D4S cargadas"] = {
299009,
},
["Lentes bifocales biónicas A5C-3N-D1D4S"] = {
299011,
},
["Lentes bifocales biónicas A5C-3N-D1D4S cargadas"] = {
299012,
},
["Óptica ortogonal A5C-3N-D1D4"] = {
299014,
},
["Óptica ortogonal A5C-3N-D1D4 cargada"] = {
299015,
},
["Anillo de ojo de leviatán aplastante"] = {
299017,
},
["Anillo de ojo de leviatán ascendido"] = {
299018,
},
["Botas pulidas reforzadas"] = {
299020,
},
["Botas pulidas con franjas"] = {
299021,
},
["Leotardos pulidos reforzados"] = {
299023,
},
["Leotardos pulidos con franjas"] = {
299024,
},
["Botas de riscoescama reforzadas"] = {
299026,
},
["Botas de riscoescama con franjas"] = {
299027,
},
["Grebas de riscoescama reforzadas"] = {
299029,
},
["Grebas de riscoescama con franjas"] = {
299030,
},
["Guantes de tejido marino reforzados"] = {
299032,
},
["Guantes de tejido marino con franjas"] = {
299033,
},
["Calzones de tejido marino reforzados"] = {
299035,
},
["Calzones de tejido marino con franjas"] = {
299036,
},
["Recalibrando"] = {
303521,
},
["Alarmantemente eficaz"] = {
299087,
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
["Pacificador de Mecandria"] = {
299158,
},
["Mecaraña forjada con chatarra"] = {
299159,
},
["Resistencia de Pernoóxido"] = {
299170,
},
["Ondulación en el espacio"] = {
299306,
299307,
299309,
299310,
},
["Nimbo galvanizador"] = {
299388,
},
["Llamada del relámpago"] = {
299392,
},
["Gafas de apicultor"] = {
299445,
},
["Pergamino de poder desatado"] = {
300366,
300384,
},
["Contrato: Ankoan"] = {
299661,
299665,
},
["Contrato: Desencadenados"] = {
299662,
299668,
},
["Contrato: Resistencia de Pernoóxido"] = {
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
["Estandarte de Pernoóxido"] = {
299846,
},
["Imán de jalea"] = {
299858,
},
["Quemadura de fusión"] = {
299906,
},
["Bucle de lógica del mantenimiento"] = {
299909,
},
["Aro de broca reiniciador"] = {
299910,
},
["Interruptor"] = {
299945,
},
["Vejiga llena de aire"] = {
303326,
},
["Resistencia al ácido"] = {
300025,
},
["Capa colorida del charlatán"] = {
300047,
},
["Estandarte de guerra de la Alianza"] = {
300104,
},
["Confalón de guerra de la Alianza"] = {
300108,
},
["Bucle de lógica de la sinergia"] = {
300123,
},
["Bucle de lógica de la división"] = {
300124,
},
["Bucle de lógica de la recurrencia"] = {
300125,
},
["Aro de broca revolucionador"] = {
300126,
},
["Aro de broca cortocircuitador"] = {
300127,
},
["Aro de broca protector"] = {
300128,
},
["Maestro de la basura"] = {
300134,
},
["Piedra de visión"] = {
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
["Inducción electrostática"] = {
300145,
},
["Bocadragón acechaalgas"] = {
300146,
},
["Bocadragón coralhondo"] = {
300147,
},
["Planeador silencioso"] = {
300149,
},
["Fabius"] = {
300150,
},
["Buscaprofundo escamatinta"] = {
300151,
},
["Semental de mareas carmesí"] = {
300153,
},
["Semental de mareas plateado"] = {
300154,
},
["Mecanozarpador"] = {
301054,
},
["Microbot XD"] = {
301055,
},
["Mochila antigravedad"] = {
302677,
},
["Torreta de bolsillo de Pernoóxido"] = {
302841,
},
["Banda de Plastatrón"] = {
302882,
378032,
},
["Vástago fantasmal"] = {
300367,
},
["Viaja a Tiragarde"] = {
300372,
},
["[DNT] Kill Credit"] = {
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
["Minimante"] = {
300387,
},
["Velo de Resolución"] = {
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
["Poción de alivio salvaje"] = {
300741,
300754,
},
["Crear raizmédula"] = {
300798,
},
["Mareas espirales"] = {
300805,
},
["Baluarte místico"] = {
300813,
},
["Compendio Altonato del Cataclismo"] = {
300830,
},
["Poder rezumante"] = {
300835,
},
["Compendio Altonato de las tormentas"] = {
300913,
},
["Brinquitos aventurero"] = {
300934,
},
["Batería de maná ingeniosa"] = {
300969,
},
["Atizador Zanj'ir"] = {
301015,
},
["Aletalga"] = {
301020,
},
["Conchadiamante relumbrante"] = {
301021,
},
["Buscanidos pinzarena"] = {
301022,
},
["Brillavalva perlescente"] = {
301023,
},
["Brillavalva lustroso"] = {
301024,
},
["Brillavalva luminoso"] = {
301025,
},
["Aguja cantaespina"] = {
301026,
},
["Pesadilla de cueva oscura"] = {
301027,
},
["Devorador cantaespina"] = {
301028,
},
["Emboscador lóbrego"] = {
301029,
},
["Engendro de Nalaada"] = {
301030,
},
["Delirasangre de mente perdida"] = {
301031,
},
["Frenesí dientedaga"] = {
301032,
},
["Octópodo sin nombre"] = {
301033,
},
["Conchablanda amatista"] = {
301034,
},
["Conchablanda prismático"] = {
301035,
},
["Babosa luzúmida"] = {
301036,
},
["Contoneos"] = {
301037,
446464,
},
["Furia marina"] = {
301038,
},
["Ira de tormenta"] = {
301039,
},
["Vigía de arena"] = {
301040,
},
["Hidra linajescama"] = {
301041,
},
["Murgle"] = {
301042,
},
["Renacuajo necroaleta"] = {
301043,
},
["Algan piedrasalmuera"] = {
301044,
},
["Algan floreciente"] = {
301045,
},
["Retoño de azotador de coral"] = {
301046,
},
["Anguila escurridiza"] = {
301047,
},
["Cría ahogada"] = {
301048,
},
["Resoplador dorado"] = {
301049,
},
["Mordisqueador nievesuave"] = {
301050,
},
["Narigudo pelóxido"] = {
301051,
},
["OOX-35/MG"] = {
301052,
},
["Roboagarre perdido"] = {
301053,
},
["Microbot 8D"] = {
301056,
},
["Masticahuesos"] = {
301136,
},
["Robot correteador arácnido"] = {
301137,
},
["Céfiro de cumbre"] = {
301157,
},
["Eco de moquito"] = {
301162,
},
["Rellenar"] = {
301275,
339799,
},
["Poción de sanación abisal"] = {
301308,
301312,
},
["Oxidín de metal dentado"] = {
301358,
},
["Manta de silla de montar Brisamarina"] = {
301367,
},
["Mecabytes"] = {
301392,
},
["Púa perforante"] = {
379983,
},
["Reclamar escama cargada"] = {
301522,
},
["Veneno de escalofrío"] = {
301576,
},
["Poción de sanación espiritual"] = {
307192,
},
["Reliquia del Imperio Negro"] = {
301628,
},
["Ecos gladiatorios"] = {
301641,
},
["Atadura de alma"] = {
444666,
444667,
},
["Poción de maná espiritual"] = {
307193,
},
["Relámpago teselado"] = {
301753,
},
["Escalofríos venenosos"] = {
301834,
},
["Robopintor naranja"] = {
301892,
},
["Robopintor azul"] = {
301893,
},
["Robopintor verde"] = {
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
["Chillona"] = {
302003,
},
["Cuero pulido"] = {
302010,
},
["Riscoescama"] = {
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
["Compendio Altonato de Mareas espirales"] = {
302187,
},
["Escudaje de mekaciclo recuperado"] = {
302258,
},
["El corazón de un campeón"] = {
302273,
},
["Dispositivo de teledirección"] = {
302307,
302308,
},
["Caja de cambios de perfección mejorada"] = {
302348,
},
["Malignos con olor a pescado"] = {
302358,
},
["Acrobacias del fondo marino"] = {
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
["Fauces del Vacío"] = {
1235531,
},
["Existencias de comerciante"] = {
302380,
},
["Instintos elementales"] = {
302381,
},
["Daño a aberraciones"] = {
302382,
},
["Corredor del fondo marino"] = {
302383,
},
["Salud de resurrección"] = {
302385,
},
["Mini-Azeroth: Izira Fielargolla"] = {
303052,
},
["Mini-Azeroth: Bondo Granbloque"] = {
303058,
},
["Mini-Azeroth: Robot llave"] = {
303144,
},
["Mini-Azeroth: Roadtrogg"] = {
303035,
},
["Base de mini-Azeroth: Mecandria"] = {
302445,
},
["Mini-Azeroth: Sobrechispa"] = {
303054,
},
["Mini-Azeroth: Gazlowe"] = {
303053,
},
["Mini-Azeroth: KPU7"] = {
303057,
},
["Mini-Azeroth: Rey Mecandria"] = {
303055,
},
["Mini-Azeroth: Erazmin"] = {
303056,
},
["Mini-Azeroth: Aprietatuercas Aturuguarda"] = {
303060,
},
["Mini-Azeroth: Dientestrella"] = {
303062,
},
["Piernas de nadador"] = {
302459,
},
["Navegación intraoceánica"] = {
302467,
},
["Hurgando"] = {
304621,
},
["Escáner casifacético"] = {
302476,
},
["Relicario acuoso"] = {
304545,
},
["Aglomeración de sangre del Vencido"] = {
302498,
},
["Medioambientalista bentónico"] = {
302502,
},
["Mini-Azeroth: Naeno Megachoque"] = {
303059,
},
["Inundación rebosante"] = {
302579,
306146,
},
["Mini-Azeroth: Detonatrón"] = {
303061,
},
["Negociación del Vacío"] = {
302696,
},
["Trofeo de la Comilona de la Fiesta de la Cerveza"] = {
362988,
},
["Dentellada de leviatán"] = {
302773,
},
["Algas luminosas"] = {
302776,
},
["Mini-Azeroth: Sapphronetta"] = {
303063,
},
["Flor atrayente"] = {
302906,
},
["Invocar zoatroide"] = {
302918,
},
["Potencia de prodigio"] = {
302986,
302988,
},
["Regeneración inestable"] = {
302987,
},
["Primera capa irradiada"] = {
303003,
},
["Corazón Arcano"] = {
303006,
},
["Leal hasta el final"] = {
303007,
},
["Mareas ondulantes"] = {
303008,
},
["Coralhondo en ciernes"] = {
303020,
},
["Roboespray 0D"] = {
303023,
},
["Declarar edicto"] = {
303028,
},
["Edictos de los infieles"] = {
303036,
},
["Expandir piezas de repuesto"] = {
303112,
},
["Pez globo explosivo"] = {
303133,
},
["Cazador de pesadillas"] = {
303134,
},
["Mini-Azeroth: Pascal-R3Y"] = {
303169,
},
["Mini-Azeroth: Bestia robot"] = {
303172,
},
["Visión del fin"] = {
303277,
303455,
},
["Vaina ankoan ceremonial"] = {
303325,
},
["Flor de mar vibrante"] = {
303334,
},
["Espinas paralizadoras"] = {
303350,
305191,
},
["Fez"] = {
303352,
},
["Carga bioeléctrica"] = {
303353,
},
["Frenesí delirante"] = {
303356,
},
["Acometida venenosa"] = {
303358,
},
["Lanza escalofriante"] = {
303361,
},
["Experiencia de los guardianes de los Desencadenados"] = {
303362,
},
["Experiencia de los guardianes ankoan"] = {
303426,
},
["Máscara ignota del temerario"] = {
303459,
},
["Coral sediento de sangre"] = {
303499,
444435,
444455,
},
["Reconociendo"] = {
303522,
},
["Acechado"] = {
1305858,
1306258,
1306275,
},
["Cangrejo ermitaño extrañamente sabio"] = {
303541,
},
["Coral afilado"] = {
303564,
303573,
304877,
},
["Máscara ignota del dolor"] = {
303600,
},
["Cría de elemental irradiada"] = {
303608,
},
["Amistad duradera"] = {
406459,
},
["Rellenando..."] = {
303688,
},
["Yerbamedusa luminosa"] = {
303696,
},
["Tormenta de lo Eterno"] = {
303718,
303732,
303733,
303734,
303735,
},
["Zángano mielabdomen"] = {
303766,
},
["Madre de colmena mielabdomen"] = {
303767,
},
["Roboarcón acorazado"] = {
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
["Odio de su corte"] = {
303872,
},
["Recompensa poco común comprada"] = {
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
["Hulla"] = {
303899,
},
["Defensas anguiléctricas"] = {
303919,
},
["Influencia de la sometedora"] = {
303937,
},
["Choquemordida"] = {
303953,
},
["Mapa al Último Vetamundo"] = {
303988,
303989,
},
["Una pequeña llave de relojería"] = {
303990,
},
["Libro de los Desencadenados"] = {
303994,
},
["Amuleto tallado ankoan"] = {
303995,
},
["Tamizado"] = {
303998,
},
["Glifo de las Profundidades oscuras"] = {
304029,
304030,
},
["Glifo de Furia de vapor"] = {
304032,
304033,
},
["Glifo de las Olas frías"] = {
304035,
304036,
},
["Pez descarriado fermentado"] = {
304037,
},
["Glifo de Abejas temibles"] = {
304042,
},
["Abejas temibles"] = {
304041,
},
["Vejiga llena de pintura"] = {
304102,
},
["Perdición de los mares"] = {
304108,
},
["Vigor batallador"] = {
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
["Niebla al músculo"] = {
304115,
},
["Pelea o huida"] = {
304116,
},
["Piedra de afilar envenenada"] = {
304117,
},
["Perforadora mejorada"] = {
304118,
},
["Gocete"] = {
304119,
},
["Velocidad líquida"] = {
304120,
},
["Purga natural"] = {
304122,
},
["Equilibrar la naturaleza"] = {
304124,
},
["Medicina herbal"] = {
304126,
},
["Defensor de Pandaria"] = {
304134,
},
["Reposo de la Naturaleza"] = {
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
["Botas de placas de Combatiente asombroso"] = {
306086,
306087,
},
["Guanteletes de placas de Combatiente asombroso"] = {
306084,
306085,
},
["Grebas de placas de Combatiente asombroso"] = {
306082,
306083,
},
["Escudo de Combatiente asombroso"] = {
306310,
306312,
},
["Guardarrenes de placas de Combatiente asombroso"] = {
306080,
306081,
},
["Guardabrazos de placas de Combatiente asombroso"] = {
306078,
306079,
},
["Alfanje de Combatiente asombroso"] = {
305852,
305853,
},
["Golpeacubiertas de Combatiente asombroso"] = {
305850,
305851,
},
["Hoja de hechizo de Combatiente asombroso"] = {
305848,
305849,
},
["Faca de Combatiente asombroso"] = {
305846,
305847,
},
["Arma de asta de Combatiente asombroso"] = {
305844,
305845,
},
["Arena calentada por el sol"] = {
304369,
},
["Sombraescama"] = {
304370,
},
["Símbolo de Gral"] = {
304372,
},
["Cubertería del Palacio Eterno"] = {
304373,
},
["Botines de cuero de Combatiente asombroso"] = {
304413,
304414,
},
["Guanteletes de cuero de Combatiente asombroso"] = {
304416,
304417,
},
["Leotardos de cuero de Combatiente asombroso"] = {
304419,
304420,
},
["Guardarrenes de cuero de Combatiente asombroso"] = {
304422,
304423,
},
["Guardabrazos de cuero de Combatiente asombroso"] = {
304425,
304426,
},
["Botines de malla de Combatiente asombroso"] = {
304428,
304429,
},
["Guanteletes de malla de Combatiente asombroso"] = {
304431,
304432,
},
["Leotardos de malla de Combatiente asombroso"] = {
304434,
304435,
},
["Guardarrenes de malla de Combatiente asombroso"] = {
304437,
304438,
},
["Guardabrazos de malla de Combatiente asombroso"] = {
304440,
304441,
},
["Arco de Combatiente asombroso"] = {
304443,
304444,
},
["Pez que se revuelve"] = {
304502,
},
["Expositor de armas Zanj'ir"] = {
304504,
},
["Señal de aviso Shirakess"] = {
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
["Guantes de tejido marino inquietantes"] = {
304559,
},
["Guantes de tejido marino enloquecedores"] = {
304560,
},
["Guantes de tejido marino sobrenaturales"] = {
304561,
},
["Calzones de tejido marino inquietantes"] = {
304562,
},
["Calzones de tejido marino enloquecedores"] = {
304563,
},
["Calzones de tejido marino sobrenaturales"] = {
304564,
},
["Capa de satén de Combatiente asombroso"] = {
304566,
304567,
},
["Botas de satén de Combatiente asombroso"] = {
304569,
304570,
},
["Mitones de satén de Combatiente asombroso"] = {
304572,
304573,
},
["Pantalones de satén de Combatiente asombroso"] = {
304575,
304576,
},
["Cinturón de satén de Combatiente asombroso"] = {
304578,
304579,
},
["Brazales de satén de Combatiente asombroso"] = {
304581,
304582,
},
["Farola marina Sondaluz"] = {
304620,
},
["Disciplina Hojamarea"] = {
304628,
},
["Cazador de las profundidades"] = {
304637,
},
["Usar elevador: Nivel 5"] = {
304641,
},
["Llave del elevador: Nivel 10"] = {
304642,
},
["Llave del elevador: Nivel 15"] = {
304643,
},
["Llave del elevador: Nivel 20"] = {
304644,
},
["Caparazón espinabrillante"] = {
304660,
},
["Envoltura de barro"] = {
304662,
},
["Baba de lodo"] = {
304663,
},
["Escudo de escamavoltio"] = {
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
["Glándula odorífera de bocadragón"] = {
304692,
},
["Aleta alfa"] = {
304696,
},
["Golpe de caracola"] = {
304697,
},
["Perla del abismo"] = {
304699,
},
["Conchafilada"] = {
304701,
},
["Aletas afiladas"] = {
304711,
},
["Gotita de marea"] = {
304715,
305271,
},
["Celda de ánima voraz"] = {
304898,
},
["Arnés de can almamuerta"] = {
343635,
},
["Arnés de buscador de Las Fauces"] = {
343632,
},
["Estrago divino"] = {
440337,
},
["Transfi-mogu-rador"] = {
305123,
},
["Orbe de restauración de cordura"] = {
307870,
},
["Bastón intuitivo de Combatiente asombroso"] = {
305170,
305171,
},
["Serpiente negra de N'Zoth"] = {
305182,
},
["Rastrear alma"] = {
305453,
},
["Crear flor de viuda"] = {
305580,
},
["Mecazancudo de Mecandria"] = {
305592,
},
["Cambio de tamaño"] = {
305716,
325346,
},
["Crear antorcha de vigilia"] = {
305761,
},
["Crear estrella mortal"] = {
305764,
},
["Botas de cuero pulido enloquecedoras"] = {
305795,
},
["Botas de cuero pulido inquietantes"] = {
305796,
},
["Leotardos de cuero pulido enloquecedores"] = {
305798,
},
["Leotardos de cuero pulido sobrenaturales"] = {
305799,
},
["Grebas de riscoescama inquietantes"] = {
305800,
},
["Botas de riscoescama sobrenaturales"] = {
305801,
},
["Botas de riscoescama enloquecedoras"] = {
305802,
},
["Botas de riscoescama inquietantes"] = {
305803,
},
["Leotardos de cuero pulido inquietantes"] = {
305804,
},
["Botas de cuero pulido sobrenaturales"] = {
305805,
},
["Grebas de riscoescama enloquecedoras"] = {
305806,
},
["Grebas de riscoescama sobrenaturales"] = {
305807,
},
["Custodiador de muerte necrótico"] = {
305824,
306200,
},
["Faja de osmenita sobrenatural"] = {
305838,
},
["Faja de osmenita enloquecedora"] = {
305839,
},
["Faja de osmenita inquietante"] = {
305840,
},
["Musleras de osmenita sobrenaturales"] = {
305841,
},
["Musleras de osmenita enloquecedoras"] = {
305842,
},
["Musleras de osmenita inquietantes"] = {
305843,
},
["Destructor de tormentacero de Combatiente asombroso"] = {
305858,
305859,
},
["Descombobulador de Combatiente asombroso"] = {
305861,
305862,
},
["Cetro hechicero de Combatiente asombroso"] = {
305937,
305938,
},
["Gafas entrelazadas supremas"] = {
305940,
},
["Gafas entrelazadas superiores"] = {
305941,
},
["Gafas entrelazadas A-N0M-A-L1A"] = {
305942,
},
["Lentes sintéticas supremas"] = {
305943,
},
["Lentes sintéticas superiores"] = {
305944,
},
["Lentes sintéticas A-N0M-A-L1A"] = {
305945,
},
["Óptica ortogonal suprema"] = {
305946,
},
["Óptica ortogonal superior"] = {
305947,
},
["Óptica ortogonal A-N0M-A-L1A"] = {
305948,
},
["Lentes bifocales biónicas supremas"] = {
305949,
},
["Lentes bifocales biónicas superiores"] = {
305950,
},
["Lentes bifocales biónicas A-N0M-A-L1A"] = {
305951,
},
["Vasija con grabados de Combatiente asombroso"] = {
305953,
305954,
},
["Anillo de ojo de leviatán incomparable"] = {
305980,
},
["Anillo de ojo de leviatán despierto"] = {
305981,
},
["Anillo de ojo de leviatán desatado"] = {
305982,
},
["Piedra de alquimista incomparable"] = {
305992,
},
["Piedra de alquimista despierta"] = {
305993,
},
["Piedra de alquimista desatada"] = {
305994,
},
["Leer piedra del pecado"] = {
306069,
},
["Armadura personal X-52"] = {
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
["Caramelo etéreo"] = {
306426,
},
["Elixir jeringador"] = {
306464,
},
["Runa vantus: Ny'alotha, Ciudad del Despertar"] = {
306481,
306482,
306483,
306506,
},
["Decreto elisio"] = {
440341,
},
["Drenar ánima"] = {
310984,
},
["Potenciar Ashjra'kamas"] = {
307026,
},
["Caldera eterna"] = {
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
["Antídoto espiritual"] = {
307165,
},
["Frasco de poder espectral"] = {
307185,
},
["Frasco de aguante espectral"] = {
307187,
},
["Aceite de núcleo sombrío"] = {
320798,
},
["Aceite de embalsamador"] = {
321389,
},
["Descubrir los secretos de N'Zoth"] = {
315104,
},
["Piedra sombría"] = {
307143,
},
["Piedras a menas"] = {
307144,
},
["Frasco eterno"] = {
307166,
},
["Poción de visión de las Sombras"] = {
307196,
},
["Poción de perdón de la Enjuiciadora"] = {
307198,
},
["Vacío resonante"] = {
318280,
318485,
318486,
1225880,
},
["Saltajunglas de explorador"] = {
307256,
},
["Corredunas de explorador"] = {
307263,
},
["Rikki"] = {
307264,
},
["Ojo acechador"] = {
1315275,
},
["Tótem agrandador"] = {
307378,
},
["Poción de exorcismos potenciados"] = {
307494,
},
["Poción de fuego fantasmal"] = {
307495,
},
["Poción de despertar divino"] = {
307496,
},
["Poción de fijación mortífera"] = {
307497,
},
["Montar la marra tonal"] = {
307426,
},
["Chispa radiante"] = {
440336,
},
["Campana clara"] = {
307486,
},
["Sylbranquias"] = {
307654,
},
["Marduin"] = {
307655,
},
["Llave maestra de laestrita"] = {
346245,
},
["Sirviente de N'Zoth"] = {
313172,
},
["Mirada del Carcelero: Añadir puntos"] = {
307836,
307838,
},
["Lanza de Bastión"] = {
440331,
},
["Vermis eterna embrujada"] = {
307932,
},
["Indumentaria: equipo de batalla de valor"] = {
308006,
},
["Indumentaria: vestiduras Calígine"] = {
308007,
},
["Indumentaria: los elementos"] = {
308008,
},
["Indumentaria: armadura Arte Sombrío"] = {
308009,
},
["Indumentaria: vestimentas del devoto"] = {
308010,
},
["Indumentaria: armadura Forjaluz"] = {
308011,
},
["Indumentaria: atavío de magister"] = {
308012,
},
["Indumentaria: armadura de acechabestias"] = {
308013,
},
["Indumentaria: vestiduras corazón salvaje"] = {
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
["Esparciendo esporas"] = {
308071,
},
["Ruiditos la Bromista"] = {
308078,
},
["Yun el Afortunado"] = {
308087,
},
["15.º aniversario de WoW"] = {
308212,
},
["Globos del aniversario rojos"] = {
308217,
},
["Globos del aniversario azules"] = {
308218,
},
["Alfiler afilado"] = {
308219,
},
["Carnero de batalla de Pico Tormenta"] = {
308250,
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
["Ilusión: Arenas hirientes"] = {
308594,
},
["Ilusión: ánima gélida"] = {
308706,
},
["Piedra de hogar de viajero eterno"] = {
308742,
},
["Omnividente de Ny'alotha"] = {
308814,
},
["Abeja embotellada"] = {
308817,
},
["Piedra de hogar a Tranquillien"] = {
308841,
},
["Añadir afijo de piedra angular: Cautivadora"] = {
308844,
},
["Formar ensamblaje"] = {
308879,
},
["Pellejo calloso pesado"] = {
308897,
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
["Toque de lo Arcano"] = {
308915,
},
["Lei del Vivificador"] = {
308917,
},
["Gigante triturador"] = {
308921,
},
["Buque triturador"] = {
308922,
},
["Acebo salvaje"] = {
308923,
},
["Bomba de ánima"] = {
329037,
},
["Tambores de ferocidad mortífera"] = {
309658,
},
["Cinturón suelto"] = {
309222,
},
["Aplicar arcilla"] = {
309343,
},
["Dedos pegajosos"] = {
309429,
},
["Glifo de Raciones fastuosas"] = {
309443,
},
["Raciones fastuosas"] = {
309441,
},
["Pati"] = {
309516,
},
["Revoloteadora Aguasol"] = {
309519,
},
["Brincadora carmesí"] = {
309522,
},
["Recolección de las Tierras Sombrías"] = {
309524,
},
["Fuerza eterna"] = {
309526,
},
["Velocidad reforzada"] = {
309528,
},
["Evasión reforzada"] = {
309530,
},
["Parasitar reforzado"] = {
309531,
},
["Caminaalmas ágil"] = {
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
["Alma iluminada"] = {
309608,
},
["Intelecto eterno"] = {
309609,
},
["Piedra de hogar cubierta"] = {
309610,
},
["Trato de golpe crítico"] = {
309612,
},
["Trato de celeridad"] = {
309613,
},
["Trato de maestría"] = {
309614,
},
["Trato de versatilidad"] = {
309615,
},
["Doctrina de golpe crítico"] = {
309616,
},
["Doctrina de celeridad"] = {
309617,
},
["Doctrina de maestría"] = {
309618,
},
["Doctrina de versatilidad"] = {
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
["Revelación pecaminosa"] = {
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
["Activar opción adicional"] = {
309670,
},
["Tocar la flauta"] = {
309678,
338397,
339737,
},
["Máscara ignota del puente quemado"] = {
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
["Obtener beneficio: más 200"] = {
310089,
},
["Rama gorm"] = {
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
["Obtener beneficio: más 100"] = {
310242,
},
["Obtener beneficio: más 50"] = {
310243,
},
["Conversación - Lente de descifrado"] = {
310313,
},
["Conversación - Trampilla con runas"] = {
310316,
},
["Conversación - Códice de imposibilidades"] = {
310318,
},
["Disfraz de D'yet"] = {
310339,
},
["Armas de orden"] = {
440345,
},
["Granada cascanueces"] = {
321271,
},
["Mina terrestre de las Sombras"] = {
321283,
},
["Botas de redistribución de inercia"] = {
330914,
},
["7R4MP4 D3 4LM45"] = {
330338,
},
["Microcondensador necrostático"] = {
332979,
332992,
},
["Agrandador de objetivos óptico"] = {
321536,
},
["Mira réflex infraverde"] = {
321535,
},
["Generador de agujeros de gusano: Tierras Sombrías"] = {
310535,
},
["Cebo de lenguado perdido"] = {
331688,
},
["Cebo de serviola iridiscente"] = {
331692,
},
["Cebo de lucio platabranquia"] = {
331690,
},
["Cebo de macabijo marcado"] = {
331695,
},
["Cebo de piraña espinosa"] = {
331699,
},
["Cebo de thade elisio"] = {
331698,
},
["Caña de especulador - aura de cebo"] = {
310674,
},
["Espolvorear polvo de hada"] = {
310677,
},
["Arrebatar ánima"] = {
310724,
},
["Vial de baba cáustica"] = {
310763,
},
["Vestimentas rituales kyrianas"] = {
310863,
314669,
},
["Capa de encaje sombrío"] = {
310898,
},
["Faltriquera de artesano"] = {
332684,
},
["Alas de Twigin"] = {
341685,
},
["Aliento del moribundo"] = {
311185,
311186,
311187,
311188,
},
["Poderío elisio"] = {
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
["Certificado de explorador"] = {
311270,
},
["Fuerza del celador"] = {
311308,
311309,
311310,
311311,
},
["Lanzar polvo de nubepétalo"] = {
311385,
},
["Contrato: Los Ascendidos"] = {
311409,
311458,
},
["Contrato: Cacería Salvaje"] = {
311410,
311459,
},
["Contrato: Ejército Inmortal"] = {
311411,
311460,
},
["Contrato: Corte de los Cosechadores"] = {
311412,
311457,
},
["Pliego de profanación de tumbas"] = {
311649,
},
["Colección de Indómito"] = {
311444,
},
["Runa vantus: Castillo de Nathria"] = {
311453,
311685,
},
["Pliego de fortaleza sobrenatural"] = {
311461,
},
["Pliego de gritos de batalla sobrenaturales"] = {
311462,
},
["Visiones aglomeradas"] = {
311600,
},
["Colección de Reposo"] = {
311625,
},
["Crear colección de Indómito"] = {
311626,
},
["Crear colección de Voracidad"] = {
311628,
},
["Colección de Putrescencia"] = {
311629,
},
["Piedra de hogar a la Tumba de Faol"] = {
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
["Babosa nacida de la plaga"] = {
312833,
},
["Pergamino de teletransporte a El Nexo"] = {
311678,
},
["Pergamino del Campamento de Tirisfal"] = {
311681,
},
["Pergamino de Castel Darrow"] = {
311703,
},
["Pergamino del Bosque del Ocaso"] = {
311704,
311709,
},
["Piedra de hogar a Bahía del Botín"] = {
311705,
},
["Pergamino de Las Tierras Devastadas"] = {
311711,
311800,
},
["Pergamino del Bosque de Elwynn"] = {
311712,
},
["Mención de honor del campo de batalla"] = {
311724,
},
["Piedra de hogar a la Tumba de Uther"] = {
311749,
},
["Tirar cresas"] = {
311786,
},
["Pergamino de Karazhan"] = {
311798,
},
["Jarra de pureza"] = {
311850,
},
["Jarra de granero"] = {
311857,
},
["Jarra de jade"] = {
311861,
},
["Doblete de joyas revitalizadoras"] = {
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
["Generador unificado"] = {
312169,
},
["Transformación maléfica"] = {
312455,
},
["Deleitarse con la violencia"] = {
312643,
},
["Enjambre voraz"] = {
444301,
},
["El Vacío informe"] = {
312793,
312794,
312795,
312796,
},
["Cría de Ha-Li"] = {
312751,
},
["Gargon Machacaesperanzas"] = {
312753,
},
["Gargon de batalla Vrednic"] = {
312754,
},
["Venado rúnico luzonírico"] = {
312759,
},
["Venado rúnico luzonírico encantado"] = {
312761,
},
["Depredador de almas jurafauces"] = {
312762,
},
["Caparacero nidoscuro"] = {
312763,
},
["Bailasol"] = {
312765,
},
["Pezuñasombría presto"] = {
312767,
},
["Merodeador dorado"] = {
342334,
},
["Animácaro chasqueante"] = {
312776,
},
["Alatemible de punta plateada"] = {
312777,
},
["Sacrificio altruista"] = {
312813,
},
["Reprimenda resonante"] = {
440333,
},
["Alas de hada"] = {
331311,
},
["Cebo de ánima"] = {
313058,
},
["Tormento en un tarro"] = {
313087,
},
["Vial de sanación"] = {
1220625,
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
["Masoquista"] = {
313211,
},
["Último agarre"] = {
313246,
},
["Criatura del más allá"] = {
313301,
},
["Afrontar la verdad"] = {
313377,
},
["Brebaje purificante"] = {
313397,
},
["Inmunidad a la triza de Escarcha"] = {
317426,
},
["Campana"] = {
313480,
},
["Polvodestello"] = {
313483,
},
["Campana de celeridad"] = {
313506,
},
["Cadenas de pesar"] = {
313512,
},
["Vuelo del dragón: Refugio"] = {
313568,
},
["Desgarrador de psiques"] = {
313640,
},
["Esparcir polvo de alinth"] = {
313712,
},
["Manifiesto de locura: Capítulo uno"] = {
313948,
},
["Destrozar puerta"] = {
313978,
},
["Manifiesto de locura"] = {
314042,
},
["Coágulo rezumante"] = {
314070,
},
["Destrozar filacteria"] = {
314080,
},
["Marca de desensamblaje"] = {
314081,
},
["Campana de los recuerdos"] = {
315988,
},
["Polvo de loto mortal"] = {
314360,
315150,
},
["Pacto de los acechadores de almas"] = {
356262,
364739,
},
["Detritus del alma languideciente"] = {
356254,
364937,
},
["Protección de la avaricia"] = {
314359,
},
["Cancelar auras de escena"] = {
314407,
},
["Hueso sabroso"] = {
314497,
},
["Brecha de Gladiador"] = {
314572,
314576,
},
["Enfadar a clariposa"] = {
314605,
},
["Ritual del Vacío de Ny'alotha"] = {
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
["Carillón armonioso"] = {
314737,
},
["Poder cambiante"] = {
440344,
},
["Drenar núcleo de ánima"] = {
314924,
},
["Corazón armonizador"] = {
314940,
},
["Eco de eones"] = {
314988,
},
["Dragón nimbo de marfil"] = {
315014,
},
["Grrloc gigantesco"] = {
315132,
},
["Infundiendo llama eterna"] = {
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
["Engendro de colmena aqir"] = {
315229,
},
["Ra'kim"] = {
315231,
},
["Añadir afijo de piedra angular: Despierta"] = {
315287,
},
["C'Thuffer"] = {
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
["Hediondo"] = {
315304,
},
["Brida espectral"] = {
315315,
},
["K'ariñitos"] = {
315339,
},
["Tentáculo corrupto"] = {
315353,
},
["Alientopútrido"] = {
315355,
},
["Tunelador aqir"] = {
315360,
},
["Maldad de Gladiador"] = {
315362,
316008,
},
["Camello pigmeo"] = {
315363,
},
["Vigía de dunas maldito"] = {
315367,
},
["Rondador perverso"] = {
315370,
},
["Defensor de jade"] = {
315371,
},
["Cría de Pluma de Viento"] = {
315372,
},
["Sierpe de guerra rajani"] = {
315427,
},
["Escrito sobre delicias indescriptibles"] = {
316389,
},
["Extremidad abominable"] = {
440346,
},
["Magistral"] = {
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
["Severo"] = {
315554,
315557,
315558,
},
["Atisbo de claridad"] = {
315574,
318239,
},
["Cargado de vita"] = {
315586,
},
["Succionador"] = {
315590,
315591,
315592,
},
["Evasivo"] = {
315607,
315608,
315609,
},
["Lágrima de Azeroth"] = {
315613,
315629,
},
["Joyería ornamentada de los Voldunai"] = {
315616,
},
["Zanahoria con especias exóticas"] = {
315623,
},
["Moneda de guerra de los Valiente"] = {
315627,
},
["Escrito del hablamareas"] = {
315628,
},
["Insignia de soldado caído"] = {
315638,
315649,
},
["Figurilla de Jani"] = {
315663,
},
["Colinas frondosas de Parrahogo"] = {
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
["Zampacorreos"] = {
315987,
},
["Establecer mapa de piedra angular: Operación: Mecandria - Desguace"] = {
316052,
},
["Establecer mapa de piedra angular: Operación: Mecandria - Taller"] = {
316053,
},
["Merodeador del desierto"] = {
316275,
},
["Aterracielos Vagayermos"] = {
316276,
},
["Agitar mordisqueador jugoso"] = {
316317,
},
["Zángano malévolo"] = {
316337,
},
["Zángano puasombría"] = {
316339,
},
["Enjambrista perverso"] = {
316340,
},
["Parásito sinuoso"] = {
316343,
},
["Pezuñapresta esquiva"] = {
316493,
},
["Devorar vitalidad"] = {
318294,
},
["Azotador gemebundo"] = {
316627,
},
["Pequezarpa"] = {
316628,
},
["Experimento 13"] = {
316629,
},
["Perforamentes despierto"] = {
316637,
},
["Núcleo de fusión colapsado"] = {
316706,
},
["Destello de perspicacia"] = {
318299,
},
["Can leal de Ren"] = {
316722,
},
["Xinlao"] = {
316723,
},
["R'Frgrio"] = {
316736,
316738,
316739,
316740,
316741,
},
["Verdades susurradas"] = {
316780,
},
["Verdad indescriptible"] = {
318303,
318484,
},
["Alpaca de pelaje primaveral"] = {
316802,
},
["Apéndice retorcido"] = {
318481,
318482,
318483,
1227297,
},
["Toque de cuerno"] = {
316914,
},
["Fusionador de mentes del caos"] = {
316937,
},
["Pequeño sombrero de invierno"] = {
316934,
},
["Descenso dracónico"] = {
316944,
},
["Ojo de N'Zoth arrancado"] = {
316985,
},
["Obelisco del Sol"] = {
316991,
},
["Reclutar lanceros Ramkahen veteranos"] = {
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
["Micifuz calentado por el sol"] = {
317177,
},
["Equipo de afeitado de Ricitos"] = {
317204,
},
["Calavera tocada por el Vacío"] = {
317210,
318407,
},
["Elixir de Lodocaso"] = {
317216,
},
["Tótem de recuerdo tocado por el Vacío"] = {
317938,
},
["Correa tentacular del Vacío para mascotas"] = {
317219,
},
["Anteojos del Vacío demasiado sensibles"] = {
317222,
},
["Estrellas del infinito"] = {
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
["Veneno insidioso"] = {
1302568,
},
["Flor de la tranquilidad"] = {
317741,
},
["Jugoasaz madura"] = {
317742,
},
["Potenciación dracónica"] = {
317860,
},
["Clave de desciframiento"] = {
317978,
},
["Polilla brillante sedosa"] = {
318051,
},
["Alacortada del Libramorte"] = {
318052,
},
["Cuerno de vísperas del Vuelo del Velo"] = {
318107,
},
["Disolvente de bichos"] = {
318164,
331009,
331015,
},
["Vitalidad emergente"] = {
318270,
318495,
318499,
},
["Mente aguda"] = {
318269,
318494,
318498,
},
["Inercia mortal"] = {
318268,
318493,
318497,
},
["Cría puasombría"] = {
318300,
318321,
318333,
},
["Reclutar tropa de veteranos cuerpo a cuerpo"] = {
318427,
},
["Reclutar tropa de veteranos a distancia"] = {
318428,
},
["Reclutar tropa de veteranos montados"] = {
318429,
},
["Reclutar tropa de veteranos acuáticos"] = {
318430,
},
["Pila de huevos aqir"] = {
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
["Crear pergamino sellado de putrefacción de alma"] = {
319035,
},
["Combinando"] = {
319109,
420286,
463482,
1254539,
1255825,
1255826,
1255827,
1255828,
},
["Campo de flores"] = {
319191,
},
["Polvo de hada"] = {
323695,
},
["Cristal de ánima fracturado"] = {
319892,
},
["Decoro del páramo"] = {
319983,
},
["Cubierto de baba"] = {
378423,
379011,
},
["Succionador de babas"] = {
320616,
},
["Herramientas de Niya: erizos"] = {
320659,
},
["Herramientas de Niya: veneno"] = {
320660,
},
["Agitar vigorosamente"] = {
320669,
},
["Salmo rompedolor"] = {
336165,
},
["Carámbano macabro"] = {
333393,
},
["Garra de Endereth"] = {
337038,
},
["Boleadora bomba"] = {
321295,
},
["Confirmación de asistencia: baronesa Vashj"] = {
321317,
321546,
},
["Gancho de cosecha"] = {
330485,
},
["Libro de planificación de la fiesta de Temel"] = {
321443,
},
["Confirmación de asistencia: lady Bayalunar"] = {
321484,
321551,
},
["Confirmación de asistencia: la condesa"] = {
321485,
321584,
},
["Confirmación de asistencia: Mikanikos"] = {
321486,
321555,
},
["Confirmación de asistencia: honor 5"] = {
321487,
},
["Confirmación de asistencia: honor 6"] = {
321488,
},
["Visión de tramposo"] = {
321578,
},
["Confirmación de asistencia: Alexandros Mograine"] = {
321586,
},
["Confirmación de asistencia: capitana de caza Korayn"] = {
321589,
},
["Confirmación de asistencia: polemarca Adrestes"] = {
321591,
},
["Confirmación de asistencia: Rendle y Caragarrote"] = {
321593,
},
["Confirmación de asistencia: Choofa"] = {
321597,
},
["Confirmación de asistencia: guardacriptas Kassir"] = {
321599,
},
["Confirmación de asistencia: droman Aliothe"] = {
321601,
},
["Confirmación de asistencia: gran maestro Vole"] = {
321603,
},
["Confirmación de asistencia: Kleia y Pelagos"] = {
321605,
},
["Confirmación de asistencia: inventor de pestes Marileth"] = {
321607,
},
["Confirmación de asistencia: Sika"] = {
321609,
},
["Contrato: Decoración tradicional"] = {
321611,
},
["Contrato: Espejos de misterio"] = {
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
["Contrato: Atisbo de lo salvaje"] = {
321621,
},
["Contrato: Banda del Cáliz Perdido"] = {
321637,
},
["Contrato: Entretenimiento 4"] = {
321639,
},
["Contrato: Té de Moche"] = {
321641,
},
["Contrato: Postres divinos"] = {
321643,
},
["Contrato: Sorpresa de champiñones"] = {
321645,
},
["Contrato: Refrigerio 4"] = {
321647,
},
["Contrato: Voluntarios venthyr"] = {
321649,
},
["Contrato: Reservas natopiedra"] = {
321651,
},
["Contrato: Ejército maldraxxi"] = {
321656,
},
["Contrato: Seguridad 4"] = {
321658,
},
["Poste de ánima"] = {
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
["Disfraz: rata de Las Fauces"] = {
322006,
},
["Frenesí fugaz"] = {
322013,
},
["Poción de sacrificio de ánima"] = {
322302,
},
["Colocar flor de ánima"] = {
322325,
},
["Yelmo de acero sombrío"] = {
322590,
},
["Espaldares de acero sombrío"] = {
322593,
},
["Vigorización de arboleda"] = {
322721,
},
["Equilibrar arma"] = {
322761,
322763,
},
["Estratagema cobarde"] = {
336747,
},
["Bendición de la Arconte"] = {
345474,
345502,
},
["Imbuir catalizador"] = {
323169,
},
["Ventaja: Agua imbuida de ánima"] = {
323208,
},
["Ventaja: Corona de honor"] = {
323289,
},
["Ventaja: Ropero aojado"] = {
323290,
},
["Ventaja: Champiñones elásticos"] = {
323291,
},
["Ventaja: Campana de convocación"] = {
323293,
},
["Ventaja: Tetera de la suerte de Moche"] = {
323294,
},
["Ventaja: Hueso de Huesudo"] = {
323295,
},
["Ventaja: Fiesta de poza de dragadores"] = {
323296,
},
["Ventaja: ventaja 9"] = {
323297,
},
["Ventaja: Permiso de carreras"] = {
323298,
},
["Ventaja: ventaja 11"] = {
323299,
},
["Ventaja: ventaja 14"] = {
323300,
},
["Ventaja: ventaja 13"] = {
323301,
},
["Ventaja: ventaja 12"] = {
323302,
},
["Ventaja: ventaja 15"] = {
323303,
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
["Limpiar manos"] = {
323602,
},
["Botines de alma"] = {
323609,
},
["Introducir espíritu"] = {
323617,
},
["La caza"] = {
440340,
},
["Vitalidad de alma"] = {
323755,
},
["Escaramuza eterna"] = {
323760,
},
["Límites eternos"] = {
323761,
},
["Estadísticas sagradas"] = {
323762,
},
["Convocar a los espíritus"] = {
440335,
},
["Baba voraz"] = {
323826,
},
["Esparcir polvo"] = {
323836,
},
["Jabalina perforaalas"] = {
323925,
},
["Arrancar cabeza"] = {
323959,
},
["Frasco de espíritu de equipo"] = {
324038,
},
["Refuerzo para armadura desolado pesado"] = {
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
["Recoger llama eterna"] = {
324280,
},
["Longevidad alquímica"] = {
324375,
},
["Longevidad culinaria"] = {
324376,
},
["Barda de cuero desolado"] = {
324454,
},
["Clariposas en cuerdas"] = {
343958,
},
["Corrupción - Inercia mortal 1"] = {
324680,
},
["Estadísticas eternas"] = {
324773,
},
["Desempolvando"] = {
384855,
},
["Chakram de muerte"] = {
440343,
},
["Tácticas de la Cacería Salvaje"] = {
325066,
},
["Campana de unción"] = {
325142,
},
["Pinchos de hierro"] = {
351867,
},
["250 estigias"] = {
325275,
},
["3 almas liberadas"] = {
325318,
},
["Extraer recuerdo"] = {
336571,
336679,
337132,
337365,
337487,
339388,
339569,
339821,
340373,
340386,
},
["Clave de traslado"] = {
325624,
},
["Resonador arcóntico"] = {
325651,
},
["Calmar zancaseda"] = {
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
["Oleada primigenia"] = {
440347,
},
["Piedra de hogar de Ardenweald"] = {
326064,
},
["Cuerno de guerra de barón"] = {
326315,
},
["Incinerador escamavapor"] = {
326390,
},
["16.º aniversario de WoW"] = {
326396,
},
["Tarta sorpresa cosida"] = {
326411,
},
["Lanzar corona"] = {
326457,
},
["Llamar a Chordy"] = {
326525,
},
["Arsenal de Heirmir: gema de tuétano"] = {
326572,
},
["Hojarruna de Kein"] = {
326741,
},
["Bolsa de sabandijas espeluznantes"] = {
326750,
},
["Armamento kyriano"] = {
326813,
},
["Armamento maldraxxi"] = {
326814,
},
["Armamento de sílfide"] = {
326815,
},
["Armamento venthyr"] = {
326816,
},
["Tejefronda de sílfide intrincada"] = {
326818,
},
["Defensor kyriano venerable"] = {
326819,
},
["Huesoja maldraxxi historiada"] = {
326820,
},
["Reliquia venthyr antigua"] = {
326821,
},
["Llamar a Atrapamoscas"] = {
327002,
},
["Restaurar ensamblaje"] = {
329065,
},
["Pisotón de silfelino"] = {
440196,
},
["Atrapando sueños"] = {
327166,
},
["Llamar a Atticus"] = {
327203,
},
["Lanzar gormito"] = {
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
["Confirmación de asistencia: Cabeza Pétrea"] = {
327299,
},
["Confirmación de asistencia: VIP 17"] = {
327303,
},
["Confirmación de asistencia: VIP 18"] = {
327308,
},
["Confirmación de asistencia: VIP 19"] = {
327313,
},
["Confirmación de asistencia: VIP 20"] = {
327318,
},
["Distorsión momentánea"] = {
327351,
},
["Invocar can cadáver"] = {
327360,
},
["Orden disciplinaria"] = {
327365,
},
["Emanación ternaria"] = {
327372,
},
["Perseguir al sol"] = {
327376,
},
["Estrella oscura"] = {
327377,
369774,
397632,
397634,
397636,
},
["Figura etérea"] = {
327379,
},
["Crecimiento personal"] = {
327380,
},
["Maestro de las formas"] = {
327381,
},
["Estampida continua"] = {
327382,
},
["Afinidad controlada"] = {
327383,
},
["Garramatanza colosal"] = {
327405,
},
["Araña de guerra sañosa"] = {
327407,
327408,
},
["Potencial aumentado"] = {
327489,
},
["Fragmentos glaciales"] = {
327492,
},
["Llamar a Marz"] = {
327556,
},
["Llamar a Tumorrosa"] = {
327580,
},
["Vals de sangre"] = {
345431,
345432,
},
["Silbando"] = {
327618,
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
["Brote de antárbol"] = {
327824,
},
["Descomposición de pimienta mortal"] = {
327829,
},
["Rama rejuvenecedora"] = {
343656,
},
["Enredar a Mephiles"] = {
327923,
},
["Visión invidente"] = {
328141,
},
["Cuerno de murciélago aterrador hueco"] = {
328192,
},
["Romper con el pasado"] = {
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
["Colmillo de veneno"] = {
402124,
1291718,
},
["Ofrecer piedra del pecado"] = {
328524,
},
["Parasitación del Cenagal del Fin"] = {
328603,
},
["Colección de la Luna Negra: Indomable"] = {
328741,
},
["Una perspectiva dorada"] = {
328891,
},
["Ambición floreciente"] = {
328902,
},
["Reflejo envidioso"] = {
328906,
},
["Invocar flor de spriggan 02"] = {
328939,
},
["Pecados orgullosos"] = {
329012,
},
["Telarañas superpegajosas"] = {
329023,
},
["Resistencia Sagrada limitada"] = {
329028,
},
["Pluma lujosa"] = {
329049,
},
["Pata de conejo sombría"] = {
329058,
},
["Destripamiento de hidra"] = {
329074,
},
["Acelerador hidrodinámico"] = {
329169,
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
["Colección de la Luna Negra: Voracidad"] = {
329446,
},
["Sortija de bosquesueño"] = {
329490,
},
["Brote pudrezarza"] = {
329536,
},
["Lanzar fragmento"] = {
329582,
},
["Cuenco de pretzels de la Fiesta de la Cerveza"] = {
329585,
},
["Pretzel de la Fiesta de la Cerveza"] = {
329593,
},
["Combinar motas"] = {
329634,
},
["Cuerno de batalla de Draka"] = {
329690,
350532,
},
["Codificador gravimétrico"] = {
330744,
},
["Coro carmesí"] = {
344806,
},
["Líquido cáustico"] = {
329756,
},
["Cadenas devastadoras"] = {
336735,
},
["Coraje incisivo"] = {
329778,
},
["Piedra de temblor profundo"] = {
336739,
},
["Tótem de agarre sombrío"] = {
329878,
331523,
},
["Titlo"] = {
329900,
},
["+20 p. de ingeniería de Shadowlands"] = {
329998,
},
["Ocarina de Clamaneblina"] = {
330067,
332299,
332300,
332301,
332304,
332305,
332306,
332307,
},
["Cambiante desatado"] = {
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
["Máscara de dios de la muerte"] = {
330596,
},
["Oricorcho"] = {
330634,
},
["Indumentaria: armadura de tela de aspirante aterrador"] = {
330794,
330798,
},
["Indumentaria: armadura de cuero de aspirante aterrador"] = {
330801,
330802,
},
["Indumentaria: armadura de malla de aspirante aterrador"] = {
330803,
330805,
},
["Indumentaria: armadura de placas de aspirante aterrador"] = {
330806,
330807,
},
["Indumentaria: armadura de placas de aspirante siniestro"] = {
330823,
330824,
},
["Indumentaria: armadura de malla de aspirante siniestro"] = {
330825,
330826,
},
["Indumentaria: armadura de cuero de aspirante siniestro"] = {
330827,
330828,
},
["Indumentaria: armadura de tela de aspirante siniestro"] = {
330829,
330830,
},
["Indumentaria: armadura de placas de aspirante déspota"] = {
330835,
330836,
},
["Indumentaria: armadura de malla de aspirante déspota"] = {
330837,
330838,
},
["Indumentaria: armadura de cuero de aspirante déspota"] = {
330839,
330840,
},
["Indumentaria: armadura de tela de aspirante déspota"] = {
330841,
330842,
},
["Activar guardián de almas"] = {
330929,
},
["Indumentaria: Armadura de placas de Gladiador corrupto"] = {
330932,
},
["Indumentaria: Armadura de malla de Gladiador corrupto"] = {
330933,
},
["Indumentaria: Armadura de cuero de Gladiador corrupto"] = {
330934,
},
["Indumentaria: Armadura de tela de Gladiador corrupto"] = {
330935,
},
["F4L-INC3"] = {
330997,
331007,
},
["Tempesplaga"] = {
331011,
},
["Bomba de raíces"] = {
331150,
},
["Ascuas de las Forjas de Almas"] = {
336745,
},
["Rastreador de malignos de piedra"] = {
331263,
},
["Reserva de embajador"] = {
331354,
},
["Respaldo abominable"] = {
331389,
},
["Pequeño Eddie"] = {
331427,
},
["Disfraz de ensamblaje"] = {
331630,
},
["Tiempo de oscuridad"] = {
337539,
},
["Preparación concienzuda"] = {
331580,
},
["Duelista intrépido"] = {
331584,
},
["Amante de la adrenalina"] = {
331586,
},
["Hambre infinita"] = {
331624,
},
["Destruir núcleo forjado con almas"] = {
331674,
},
["Insignia de las sílfides nocturnas"] = {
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
["Poción de sanación de almas"] = {
331974,
},
["Poción de maná de almas"] = {
331978,
},
["Bloqueo Sagrado"] = {
332121,
},
["Piedra del pecado desmoronada"] = {
332134,
},
["Equipo del Confín del Exilio"] = {
332194,
},
["Terrormonas"] = {
335177,
},
["Cadena de gargon oxidada"] = {
332211,
},
["Crema facial de luminosidad"] = {
332214,
},
["¡Iiiiic!"] = {
332235,
},
["Venado rúnico Sombrahoja"] = {
332243,
},
["Venado rúnico del heraldo"] = {
332244,
},
["Venado rúnico Natinvernal"] = {
332245,
},
["Venado rúnico Sombrahoja encantado"] = {
332246,
},
["Venado rúnico del heraldo encantado"] = {
332247,
},
["Venado rúnico Natinvernal encantado"] = {
332248,
},
["Corredor Nieblabrillante"] = {
332252,
},
["Polilla de Arden aleteoscuro"] = {
332256,
},
["Planeador zancudo volador"] = {
332308,
},
["Comealmas de Gladiador pecaminoso"] = {
332400,
},
["Tauralus criado para la guerra"] = {
332455,
},
["Tauralus de podredumbre de peste"] = {
332456,
},
["Tauralus Cascohueso"] = {
332457,
},
["Tauralus de los Elegidos"] = {
332460,
},
["Tauralus criado para la guerra acorazado"] = {
332462,
},
["Tauralus de podredumbre de peste acorazado"] = {
332464,
},
["Tauralus Cascohueso acorazado"] = {
332466,
},
["Tauralus de los Elegidos acorazado"] = {
332467,
},
["Sangrecolmillo Lomomórbido"] = {
332478,
},
["Puasangre"] = {
332480,
},
["Jabacráneo de Rajahuesos"] = {
332482,
},
["Sangrecolmillo escabroso"] = {
332484,
},
["Llamada a la acción de Bron"] = {
333950,
},
["Piedras del pecado"] = {
332563,
},
["Cofre manipulado"] = {
437334,
},
["Armonía Arcana"] = {
332769,
},
["Limpieza en profundidad"] = {
332770,
},
["Kill Credit (DNT)"] = {
1227765,
1238464,
1243907,
1243954,
},
["Alatemible horrible"] = {
332882,
},
["Espejo"] = {
338414,
338585,
},
["Estridador de muralla"] = {
332903,
},
["Alatemible de cosechador"] = {
332904,
},
["Volador del Cenagal del Fin"] = {
332905,
},
["Gargon de inquisición"] = {
332923,
},
["Gargon del Salto del Pecado"] = {
332927,
},
["Tormenta succionadora"] = {
332928,
},
["Gargon de la cripta"] = {
332932,
},
["Gargon de batalla de deseo"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Gargon de batalla de lápida"] = {
333021,
},
["Gargon de batalla Silessa"] = {
333023,
},
["Engullidor leal"] = {
333027,
},
["Conjuro febril"] = {
333030,
},
["Explosión perpetua contenida"] = {
356259,
364938,
},
["De alba y ocaso"] = {
337746,
},
["Hundecielos fundido"] = {
333167,
},
["Arrojar poción"] = {
333213,
},
["Talismán de entereza"] = {
337260,
},
["Rabia inmortal"] = {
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
["Disfraz de la casa Inquina"] = {
333367,
},
["Resguardo triple"] = {
333373,
},
["Polvo de sombras vigorizante"] = {
340080,
},
["Solete"] = {
333570,
},
["Disfraz de poseído"] = {
333625,
},
["Arreglo"] = {
333690,
},
["Colección de la Luna Negra: Reposo"] = {
333721,
},
["Arreglar"] = {
333725,
},
["Telaraña de reposo"] = {
333734,
},
["Arañita ruborizada"] = {
333794,
},
["Colerín"] = {
333795,
},
["Engendro de luz vinculado"] = {
333796,
},
["Tomo animado"] = {
333797,
},
["Bogono primordial"] = {
333799,
},
["Alma cargada"] = {
333800,
},
["Emoción en estado puro"] = {
333802,
},
["Maligno de piedra atrapado"] = {
333803,
},
["Mensajero de la corte"] = {
333804,
},
["Dal"] = {
333819,
},
["Cría de alatemible carmesí"] = {
333865,
},
["Cría de alatemible violeta"] = {
333868,
},
["Colección de la Luna Negra: Putrescencia"] = {
333885,
},
["Kill Credit [DNT]"] = {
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
["Cancel Aura [DNT]"] = {
454716,
},
["Ráfaga pútrida"] = {
347047,
},
["Una canción oscura"] = {
334080,
},
["Poder JcJ 9.0"] = {
334108,
},
["Ave zancuda tranquila"] = {
334138,
},
["Garza Alaperla"] = {
334139,
},
["Animácaro devorador"] = {
334141,
},
["Hostigador gorm"] = {
334142,
},
["Aguijoneador gorm"] = {
334143,
},
["Raizpúa gorm"] = {
334144,
},
["Gusanito"] = {
334145,
},
["Mucoso como G'huun"] = {
334146,
},
["Excavador hambriento"] = {
334149,
},
["Brisauce"] = {
334150,
},
["Potrillo onírico estrellado"] = {
334151,
},
["Polilla brillante afelpada"] = {
334153,
},
["Aleteaesporas polvorienta"] = {
334154,
},
["Alafulgor de ámbar"] = {
334155,
},
["Peloofa"] = {
334156,
},
["Volantón plumanube"] = {
334157,
},
["Graznavalles gorjeador"] = {
334158,
},
["Rocky"] = {
334159,
},
["Esquives"] = {
334160,
},
["Construir atrapasueños de sílfide"] = {
334176,
},
["Icor cristalizado"] = {
334271,
},
["Luzmarchita"] = {
334292,
},
["Polimorfia imperfecta"] = {
334307,
},
["Aflicción más infame"] = {
334311,
},
["¡Grrmpfff!"] = {
334340,
},
["Destreza marcial limitada"] = {
334343,
},
["Destreza marcial extensa"] = {
334345,
},
["Bellota de peck"] = {
334348,
},
["Lectura de diario"] = {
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
["Cuna de semillas silvestres"] = {
334352,
},
["Muerdeclaros faucespina"] = {
334364,
},
["Fauceácida pálido"] = {
334365,
},
["Merodeador pieltitilo salvaje"] = {
334366,
},
["Falince de lealtad"] = {
334382,
},
["Falince de humildad"] = {
334386,
},
["Falince de coraje"] = {
334391,
},
["[DNT]"] = {
1271534,
1271535,
},
["Combinar herramientas"] = {
334397,
},
["Falince de pureza"] = {
334398,
},
["Falince de pureza eterno"] = {
334403,
},
["Falince de coraje eterno"] = {
334406,
},
["Porte noble"] = {
334407,
},
["Falince de lealtad eterno"] = {
334408,
},
["Falince de humildad eterno"] = {
334409,
},
["Vela de cocorota roja"] = {
334413,
},
["Barrera de guardián"] = {
334428,
},
["Barrera de centinela"] = {
334431,
},
["Esquirla de alma"] = {
334432,
},
["Larión de Brisa de Plata"] = {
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
["Ungüento del Cenagal del Fin"] = {
334448,
},
["Chillido desenfrenado"] = {
334452,
},
["Arreglo de campo"] = {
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
["Poderío de Bryndaor"] = {
334501,
},
["Vínculo de cazador"] = {
344384,
344400,
},
["Órgano consuntivo baboso"] = {
334512,
},
["Arma de runas carmesí"] = {
334525,
},
["Máscara festiva de sílfide"] = {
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
["Nube de cenizas"] = {
334647,
},
["Cenizas de ocultamiento"] = {
334667,
},
["Lanzar trampa de acechador de almas"] = {
334670,
},
["Crónicas ciclónicas"] = {
334680,
},
["Atracción de lo eterno"] = {
334724,
},
["Escrito sobre poder"] = {
334768,
386859,
},
["Cohesión de ala"] = {
334776,
},
["Plumanube dorado"] = {
334789,
},
["Invocar garráptero plateado"] = {
334793,
},
["Sable"] = {
334796,
},
["Cría de escamas brillantes"] = {
334798,
},
["Presencia de alainspirada"] = {
334802,
},
["Fibra enriquecida"] = {
334833,
},
["Arrastrapiés reanimado"] = {
334836,
},
["Adiestramiento de gargones"] = {
334850,
},
["Mugre cáustica"] = {
334863,
},
["Mugre pegajosa"] = {
347411,
},
["Llamada de guerra"] = {
334885,
},
["Reflejo desesperante"] = {
334886,
},
["Monstruosidad frenética"] = {
334888,
},
["Certeza de la Muerte"] = {
334898,
},
["Rebosante de cólera"] = {
334935,
},
["Llamas de coraje"] = {
334962,
},
["Invocar clariposa azul"] = {
334982,
},
["Invocar vermis de éter azul"] = {
334985,
},
["Clariposa servicial"] = {
334987,
},
["Invocar clariposa rosa"] = {
334989,
},
["Invocar tortuga dragón oliva"] = {
334991,
},
["Invocar sacudidor conchaplata"] = {
335050,
},
["Cachorro zarpadorada"] = {
335053,
},
["Invocar vulpino naranja"] = {
335060,
},
["Invocar vulpino rojo"] = {
335062,
},
["Ave zancuda dorada"] = {
335076,
},
["Invocar grulla plateada"] = {
335080,
},
["Ave zancuda devorada"] = {
335083,
},
["Índigo"] = {
335085,
},
["Potrillo celestial vivaz"] = {
335087,
},
["Engullidor impresionable"] = {
335102,
},
["Hora de cenar"] = {
335105,
},
["Saltador"] = {
335214,
},
["Gancho de montar"] = {
335216,
},
["Señor del Trueno"] = {
335229,
},
["El muro"] = {
335239,
},
["Señor de la batalla"] = {
335274,
},
["Recaudador del diezmo"] = {
335276,
},
["Trastornado"] = {
335282,
},
["Lira eonia"] = {
335437,
},
["Explotador"] = {
335451,
},
["Arremetida duradera"] = {
335458,
},
["Rostro de murciélago"] = {
335484,
},
["Cadencia de Fujieda"] = {
335555,
},
["Bolsa de munición"] = {
356264,
364741,
},
["Hacedor de muerte"] = {
335567,
},
["Campana de vísperas de claridad"] = {
356503,
},
["Talismán de prontitud"] = {
338127,
},
["Voluntad del rabioso"] = {
335594,
},
["Talismán de perseverancia"] = {
338075,
},
["Talismán de discordia"] = {
338130,
},
["Talismán de beneficio 5"] = {
335624,
},
["Talismán de enfoque"] = {
335845,
},
["Pergamino de teletransporte: Teatro del Dolor"] = {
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
["Colmihueso corpulento"] = {
335753,
},
["Colmihueso pernicioso"] = {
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
["Escupeveneno escurridiza"] = {
335765,
},
["Busca a Darion"] = {
335785,
},
["Aterrapenas"] = {
335840,
},
["Talismán de beneficio 7"] = {
335852,
},
["Aceite de fuerza etérea"] = {
335861,
},
["Destruir piedra del pecado"] = {
335862,
},
["Armonía terránea"] = {
335886,
},
["Núcleo de marea primigenia"] = {
335889,
},
["Tótem de mareas de caminaespíritus"] = {
335891,
},
["Enfoque natural de Jonat"] = {
335893,
},
["Accionadores de lava primigenia"] = {
335895,
},
["Huesos de lobo de médico brujo"] = {
335897,
},
["Legado de la bruja de Escarcha"] = {
335899,
},
["Pústula burbujeante"] = {
335966,
},
["Melvin el Tímido"] = {
335969,
},
["Larva de piojo de peste"] = {
335972,
},
["Larva de piojo de cadáver"] = {
335974,
},
["Larva hambrienta"] = {
335977,
},
["Espinazo avieso"] = {
335979,
},
["Espinazo"] = {
335980,
},
["El penitente"] = {
336011,
},
["Micromante"] = {
336020,
},
["Aceite de invertebrado"] = {
336021,
},
["Palpo de fango"] = {
336022,
},
["Uña"] = {
336024,
},
["Mu'dud"] = {
336030,
},
["Zumbón alafétida"] = {
336031,
},
["Colmimédula"] = {
336036,
},
["Alacortada inmaduro"] = {
336038,
},
["Alacortada truculento"] = {
336039,
},
["Carnerroc huesocosido"] = {
336041,
},
["Roc mortífero descomunal"] = {
336042,
},
["Carnerroc depredador"] = {
336045,
},
["Técnicas de supervivencia"] = {
336055,
},
["Resurgimiento de lava de hablavientos"] = {
336063,
},
["Correocaso intrépido"] = {
336064,
},
["Claridad mental"] = {
336067,
},
["Nube reflectante"] = {
336069,
},
["Prisma de Pirosombra"] = {
336143,
},
["Transportador presto"] = {
336159,
},
["Togas de colaborador"] = {
336178,
},
["Forma de duelo"] = {
336219,
},
["Difundir chismorreos"] = {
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
["Arañita sanguinaria"] = {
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
["Resistencia crítica"] = {
336371,
},
["Escudo de luz palpitante"] = {
336465,
},
["Salto de los cielos"] = {
336470,
},
["Reflejo cristalino"] = {
336507,
},
["Ventaja: Espejo"] = {
336527,
},
["Ventaja: Muñecos de entrenamiento"] = {
336528,
},
["Ventaja: ventaja 18"] = {
336529,
},
["Ventaja: ventaja 19"] = {
336530,
},
["Ventaja: Resbaloso"] = {
336531,
},
["Ventaja: ventaja 21"] = {
336532,
},
["Visiones del sire Denathrius"] = {
336533,
},
["Ventaja: Sombrero de fiesta del heraldo de la fiesta"] = {
336534,
},
["Ventaja: ventaja 24"] = {
336535,
},
["Ventaja: ventaja 25"] = {
336536,
},
["Ventaja: ventaja 26"] = {
336537,
},
["Ventaja: ventaja 27"] = {
336538,
},
["Ventaja: ventaja 28"] = {
336539,
},
["Ventaja: ventaja 29"] = {
336540,
},
["Ventaja: ventaja 30"] = {
336541,
},
["Fragmentizo sotomarchito"] = {
336586,
},
["Fronda del heraldo"] = {
336588,
},
["Vigilia de la Guardia de la Reina"] = {
336592,
},
["Raíz ciernealmas"] = {
336606,
},
["Equilibrio elemental"] = {
336730,
},
["Perdición ígnea del Rompecielos"] = {
336734,
},
["Elementos muy arraigados"] = {
336738,
},
["Recordatorio ancestral"] = {
336741,
},
["Aparato atrapador de Nesingwary"] = {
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
["Colmillos penetrantes de acecharrylaks"] = {
336844,
},
["Enfoque auténtico de Garra de Águila"] = {
336849,
},
["Núcleo de abominación palpitante"] = {
336865,
},
["Enfoque de ascuas"] = {
336866,
},
["Artimaña de acechador de serpientes"] = {
336870,
},
["Secretos de la vigilia insomne"] = {
336878,
},
["Gemelos de la sacerdotisa del sol"] = {
336897,
},
["Ataques desconcertantes de acecharrylaks"] = {
336901,
},
["Inyectores de veneno latente"] = {
336902,
},
["Fragmentos de hueso de carnicero"] = {
336907,
},
["Edificio: poza de dragadores"] = {
336912,
},
["Edificio: caseta de vigilancia"] = {
336913,
347294,
},
["Personal: decoradores dragadores"] = {
336914,
},
["Personal: tramoyistas"] = {
336916,
},
["Personal: embajador"] = {
336918,
336937,
339146,
339147,
},
["Personal: camareros"] = {
336925,
},
["Personal: porteros"] = {
336932,
},
["Ventaja: recibidores"] = {
336980,
},
["Ventaja: aperitivos"] = {
336981,
},
["Ventaja: Cata de ánima"] = {
336982,
},
["Ventaja: sillas cómodas"] = {
336983,
},
["Mejora: lista de invitados"] = {
336986,
336987,
336988,
},
["Corpecado"] = {
337031,
},
["Obtener conocimiento"] = {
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
["Decreto: Bendición de Bayalunar"] = {
337103,
},
["Decreto: Estima de Bayalunar"] = {
337104,
},
["Decreto: Favor de Bayalunar"] = {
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
["Llamada aterradora de inquisidor macabro"] = {
337141,
},
["Fuerzas de la Pesadilla astada"] = {
337146,
},
["Decreto: Bendición de la condesa"] = {
337151,
},
["Decreto: Estima de la condesa"] = {
337152,
},
["Decreto: Favor de la condesa"] = {
337153,
},
["Núcleo llameante de araña corpulenta"] = {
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
["Tempestad del Iluminado"] = {
337257,
},
["Ascuas de las vestiduras diabólicas"] = {
337272,
},
["Último barril de Cerveza de Trueno"] = {
337288,
},
["Vertido poderoso"] = {
337290,
},
["Condensador del último emperador"] = {
337292,
},
["Toque letal"] = {
337296,
},
["Deleite del invocador"] = {
337298,
},
["Ráfaga de proteínas de gorm"] = {
337317,
},
["Bandeja de quiche de gorm"] = {
337319,
},
["Tácticas magistrales"] = {
337322,
337323,
337324,
},
["Fluorescencia"] = {
337327,
},
["Baba irradiada"] = {
337328,
},
["Baba hiperreactiva"] = {
337329,
},
["Trecho Celestial de Keefer"] = {
337334,
},
["Enfoque confuso"] = {
337343,
},
["Lágrima de la mañana"] = {
337473,
},
["X'anshi, retorno del arzobispo Benedictus"] = {
337477,
},
["Equipo de batalla de Xuen"] = {
337481,
},
["Ignición de jade"] = {
337483,
},
["Réquiem de Orofea"] = {
337486,
},
["Angustia colectiva"] = {
337504,
},
["Farol de llama perpetua"] = {
435473,
},
["Potenciación de semigigante"] = {
337532,
},
["Favor de miradaoscura"] = {
337534,
},
["Fortificación de llama vil"] = {
337545,
},
["Poderío de Shaohao"] = {
337570,
},
["El dechado demente"] = {
337594,
},
["Devoción de Uther"] = {
337600,
},
["Ímpetu de vanguardia"] = {
337638,
},
["Sentencia del magistrado"] = {
337681,
},
["Núcleo vil errático"] = {
337685,
},
["Contrato de mayordomo"] = {
337694,
},
["Azufre ígneo"] = {
345154,
},
["Talismán de presura"] = {
337766,
},
["Inflorescencia de La Fuente del Sol"] = {
337777,
},
["Quiebrasombras, Alba del Sol"] = {
337812,
},
["Sigilo grabado de vengador sagrado"] = {
337831,
},
["Establecer mapa de piedra angular: Estela Necrótica"] = {
337836,
},
["Sagrario del protector candente"] = {
337838,
},
["Establecer mapa de piedra angular: Bajapeste"] = {
337839,
},
["Establecer mapa de piedra angular: Nieblas de Tirna Scithe"] = {
337840,
},
["Establecer mapa de piedra angular: Salas de la Expiación"] = {
337841,
},
["Establecer mapa de piedra angular: Agujas de Ascensión"] = {
337843,
},
["Establecer mapa de piedra angular: Teatro del Dolor"] = {
337844,
},
["Establecer mapa de piedra angular: El Otro Lado"] = {
337845,
},
["Establecer mapa de piedra angular: Cavernas Sanguinas"] = {
337846,
},
["Baluarte de furia recta"] = {
337847,
},
["Reino de los reyes eternos"] = {
337850,
},
["Mataciones"] = {
337921,
},
["Pasiones carbonizadas"] = {
338138,
},
["Poción de salud"] = {
388620,
},
["Fuerza de sangre"] = {
338385,
},
["Servicios de administrador: Depósito de componentes"] = {
338386,
},
["Aro espinoso"] = {
338388,
},
["Refrigerio de alma"] = {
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
["El ciclo de vida y muerte"] = {
338657,
},
["Jarabe de enfoque profundo"] = {
338658,
},
["Visión clara de Oneth"] = {
338661,
},
["Púlsar Arcano primordial"] = {
338668,
},
["Carta importante, organizador de fiestas excelente"] = {
338674,
},
["¡Kaja'Mente!"] = {
338715,
},
["Un poco de especia burbujeante"] = {
338736,
},
["Promocionar a la banda local"] = {
338740,
},
["Sacrificio de vitalidad"] = {
338743,
},
["Capa de alma de asesino"] = {
338784,
},
["Infusión verdeante"] = {
338829,
},
["Lección del Titán Oscuro"] = {
338831,
},
["Visión del crecimiento infinito"] = {
338832,
},
["Crear llamada de la dominación"] = {
339047,
},
["Furia de Ursoc recordada"] = {
339056,
},
["Mirada fija del Carcelero"] = {
339058,
},
["Abrazo imbuido de esponja vegetal"] = {
339060,
},
["Legado del durmiente"] = {
339062,
},
["La voluntad del orden natural"] = {
339063,
},
["Ansia del superdepredador"] = {
339139,
},
["Ojo de simetría temerosa"] = {
339141,
},
["Bibelot de ojo de gato"] = {
339144,
},
["Frasco de resistencia a la vileza"] = {
339227,
},
["Zarzas de escalofrío eterno"] = {
339303,
},
["Restaurando"] = {
353590,
353650,
357775,
375361,
399324,
},
["Sagacidad de Norgannon"] = {
339340,
},
["Murmullos en la oscuridad"] = {
339343,
},
["Dictamen de la Enjuiciadora"] = {
339344,
},
["Proclamación de Sephuz"] = {
339348,
},
["Cebo de fantasmagorías estable"] = {
339351,
},
["Llamar a Sabrina"] = {
339451,
},
["Polvo de luz trémula"] = {
339517,
346438,
},
["Llamada de dominio"] = {
339536,
},
["Correpecados Blanchy"] = {
339588,
},
["Cría de alatemible piel de piedra"] = {
339590,
},
["Pluma perdida"] = {
339593,
},
["Zampón arbóreo"] = {
339632,
},
["El conde"] = {
339668,
},
["Estridador del Salto del Pecado"] = {
339670,
},
["Murci"] = {
339671,
},
["Piedri"] = {
339674,
},
["Larva de piojo de sangre"] = {
339677,
},
["Luz trémula"] = {
339700,
},
["Farol estelar"] = {
339723,
},
["Alivio de la Soñadora"] = {
339735,
},
["Equilibrio de todas las cosas"] = {
339942,
},
["Vinculasueños vetusto"] = {
339949,
},
["Premio para lariones"] = {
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
["Fun Goso"] = {
339976,
},
["Devoralibros"] = {
339979,
},
["Hojador"] = {
339981,
},
["Truti"] = {
339982,
},
["Peciolín"] = {
339983,
},
["Saltador luzrúnica"] = {
339997,
},
["Saltador brumoso"] = {
339998,
},
["Acaparador de Ramacentella"] = {
339999,
},
["Sir Reginald"] = {
340002,
},
["Clave de ofuscación"] = {
340046,
},
["Sortija de frenesí"] = {
340053,
},
["Atisbo fugaz de Lycara"] = {
340059,
},
["¡Piiii!"] = {
340067,
},
["Caminamuerte tocado por el pecado"] = {
340068,
},
["Marca del maestro asesino"] = {
340076,
},
["Pluma de dragón recia"] = {
340077,
},
["Hoja tóxica diminuta"] = {
340078,
},
["Esencia de Colmillo de Sangre"] = {
340079,
},
["Gallardo malandrín"] = {
340081,
},
["Hoja funesta"] = {
340082,
},
["Insignia de Zoldyck"] = {
340083,
},
["Parche de caminocaso"] = {
340084,
},
["Mimbres de piel verde"] = {
340085,
},
["Talismán de astucia"] = {
340086,
},
["Trabuco oculto"] = {
340088,
},
["Fragmento de alma de Akaari"] = {
340090,
},
["El podrido"] = {
340091,
},
["El Necronomi-ñam"] = {
340110,
},
["Kit de reparación de cinturones"] = {
340145,
344041,
},
["Alas kyrianas regurgitadas"] = {
340153,
},
["Herida exanimadora"] = {
340190,
},
["Estertor de Las Fauces"] = {
340197,
},
["Piedra de hogar de necroseñor"] = {
340200,
},
["Olla de charco mugroso"] = {
340241,
},
["Recitado rápido"] = {
340276,
},
["Clave de atenuación"] = {
340284,
},
["Llamar a Phillip el Férreo"] = {
340340,
},
["Llamar a Mondadientes"] = {
340465,
},
["Aliviando"] = {
340484,
},
["Cuernofilo umbrío"] = {
340503,
},
["Vara de torturador"] = {
340554,
},
["Chamusco"] = {
340710,
},
["Échame una mano"] = {
340714,
},
["Carpo"] = {
340717,
},
["Bichóbito de torre"] = {
340721,
},
["Bichóbito siseante"] = {
340722,
},
["Cerceno"] = {
340723,
},
["Capa de la Muerte"] = {
340766,
},
["Pergamino de teletransporte de Cromi"] = {
341154,
341259,
},
["Libro sencillo sobre vinculación de huesos"] = {
340825,
},
["Cómo educar a tu dragón"] = {
340826,
},
["Llamar a Guillotina"] = {
340839,
},
["Llamar a Naxx"] = {
340841,
},
["Rezón de estigia"] = {
340845,
},
["Ilusión: Favor de la Cacería"] = {
340881,
},
["Llamar a Bolsa de Gas"] = {
340882,
},
["Invocar al Caído"] = {
340883,
},
["Rata de Las Fauces incendiaria"] = {
341081,
},
["Estabilizador de flujo de ánima"] = {
341097,
},
["Magma estigio"] = {
341155,
},
["Grimorio desechado"] = {
341169,
},
["Disfraz de acólito"] = {
341175,
},
["Llamar al Profesor"] = {
341181,
},
["Ballesta jurafauces"] = {
341220,
},
["Nidore Ocularis"] = {
341228,
},
["Conjuro tejesombras"] = {
341267,
},
["Ilusión: Espíritu inmortal"] = {
341276,
},
["Clave de Oublion"] = {
341286,
},
["Reptador de Las Fauces"] = {
341289,
},
["Masticador cinéreo"] = {
341292,
},
["Rata de Las Fauces enloquecida"] = {
341293,
},
["Acechador de Las Fauces"] = {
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
["Hoja del hechicero"] = {
341420,
},
["Manto de ritualista"] = {
341424,
},
["Tinte de amatistina"] = {
341428,
},
["Bichóbito inmortal"] = {
341493,
},
["Rata de Las Fauces putrefacta"] = {
341494,
},
["Zarpafilada"] = {
341495,
},
["Indumentaria: Autoridad cosida de Maldraxxus"] = {
341496,
},
["Buscamuerte"] = {
341497,
},
["Indumentaria: Prontitud cosida de Maldraxxus"] = {
341499,
},
["Indumentaria: Astucia cosida de Maldraxxus"] = {
341501,
},
["Indumentaria: Razón cosida de Maldraxxus"] = {
341503,
},
["Un par reunido"] = {
341505,
341506,
341507,
341508,
},
["Despeine"] = {
341515,
},
["Tembleque"] = {
341516,
},
["Gormito faucespina"] = {
341519,
},
["Ilusión: Resolución inquebrantable"] = {
341598,
},
["Parasol de la condesa"] = {
341624,
},
["Moco iridiscente"] = {
341635,
},
["Correpecados de la corte"] = {
341639,
},
["Página 76 del Necronomi-ñam"] = {
341641,
},
["Imbuir semilla catalizadora"] = {
341670,
},
["Filacteria en miniatura"] = {
341674,
},
["Parasol negro elegante"] = {
341678,
},
["Parasol morado deteriorado"] = {
341682,
},
["Cabeza arrojadiza"] = {
341698,
},
["Ira del campeón congelado"] = {
341724,
},
["Can oscuro cosido para la guerra"] = {
341766,
},
["Mensaje ancestral"] = {
341773,
},
["Crinoscura vientofuerte"] = {
341776,
},
["Contemplación comedida"] = {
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
["Pigmento de mucosa"] = {
341909,
},
["Sierrahuesos dentada"] = {
341911,
},
["Máscara de doctor de peste"] = {
341912,
},
["Catal-ojo"] = {
342032,
},
["Memoria restauradora"] = {
342040,
367716,
},
["Piedra del pecado venthyr"] = {
342122,
},
["Ejemplo de liderazgo"] = {
342156,
},
["Pegote gorm extrapringoso"] = {
342216,
},
["Lanzar néctar"] = {
342279,
},
["Extraer estigia"] = {
342285,
347666,
347667,
347669,
},
["Perspicacia eterna"] = {
342316,
},
["Cieloleno ascendido"] = {
342335,
},
["Rebuscando hongos"] = {
342337,
},
["Estratagema de Talbadar"] = {
342415,
},
["Salpicadura de vientos cargados de ánima"] = {
342427,
},
["Mota de sol persistente"] = {
342432,
342433,
},
["Atenuador de estigia"] = {
342478,
},
["Maestro de bandejas Stue"] = {
342487,
},
["Refrigerio empíreo"] = {
342520,
},
["Catalizador cambiante"] = {
342634,
},
["Polilla de Arden ámbar"] = {
342666,
},
["Revoloteadora vibrante"] = {
342667,
},
["Cazador aladesierto"] = {
342668,
},
["Cérvido regio pálido"] = {
342671,
},
["Aleteador vespoide"] = {
342678,
},
["Aurélido estrellabismal"] = {
342680,
},
["Añadir afijo de piedra angular: Orgullosa"] = {
342699,
},
["Coacción estigia"] = {
342725,
},
["Tributo del margrave Krexus"] = {
342785,
},
["Mini Tierras Sombrías: gran maestro Vole"] = {
342791,
},
["Mejor amigo de un ensamblaje"] = {
342811,
},
["Matriz de posibilidades"] = {
342815,
},
["Paso sin trabas"] = {
342890,
},
["Bengala de emergencias"] = {
342909,
},
["Marca del artesano III"] = {
343102,
343186,
343192,
343201,
343677,
},
["Quemadura"] = {
428661,
},
["Fuerza de Fuego"] = {
343191,
},
["Escapada de la realidad"] = {
343250,
},
["Carta dictada"] = {
343305,
},
["Jaula de ánima desbordante"] = {
343385,
343387,
},
["Rasgar ánima"] = {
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
["Semilla con resplandor tenue"] = {
343441,
},
["Aquilon endurecido por la batalla"] = {
343550,
},
["Agua bendita embotellada con cuidado"] = {
343562,
},
["El Declarado"] = {
343563,
},
["Recolectando agua prístina"] = {
343579,
},
["Añadir afijo de piedra angular: Tormentosa"] = {
343700,
},
["Añadir afijo de piedra angular: Rencorosa"] = {
343701,
},
["Añadir afijo de piedra angular: Inspiradora"] = {
343702,
},
["Mejor colega de Cabeza Pétrea"] = {
343719,
},
["Invitación: Choofa"] = {
343780,
},
["Invitación: gran maestro Vole"] = {
343781,
},
["Ánima concentrada de vida"] = {
343816,
},
["Talismán de invierno eterno"] = {
343817,
},
["Gelatina fétida"] = {
343827,
},
["Vínculo de piedra del pecado"] = {
343960,
},
["Vínculo de Val'kyr"] = {
343963,
},
["Pincho glotón"] = {
344063,
},
["Reacción sináptica"] = {
344117,
},
["Grisgrís falso"] = {
344177,
},
["Infusión consuntiva"] = {
344221,
},
["Can de guerra ligado a la batalla"] = {
344228,
},
["Añada sanguina"] = {
344231,
},
["Espejo vinculado al maná"] = {
344243,
344245,
},
["Poción de velocidad de psicopompo"] = {
344314,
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
["Corazón de repuesto"] = {
344508,
},
["Cerebro de repuesto"] = {
344509,
},
["Ojo de repuesto"] = {
344511,
},
["Pie de repuesto"] = {
344512,
},
["Estómago de repuesto"] = {
344513,
},
["Indumentaria: Corteza de guerra de Natinvernal"] = {
344518,
},
["Indumentaria: Disfraz de Natinvernal"] = {
344519,
},
["Indumentaria: Vestiduras de Natinvernal"] = {
344520,
},
["Indumentaria: Atavío de Natinvernal"] = {
344521,
},
["Indumentaria: Corteza de guerra de conservador"] = {
344522,
},
["Indumentaria: Disfraz de conservador"] = {
344523,
},
["Indumentaria: Vestiduras de conservador"] = {
344524,
},
["Indumentaria: Atavío de conservador"] = {
344525,
},
["Arsenal: Armas de Natinvernal"] = {
344526,
},
["Poliedro polimórfico"] = {
344531,
},
["Necrorraya bulbosa"] = {
344574,
},
["Necrorraya pestilente"] = {
344575,
},
["Necrorraya infestada"] = {
344576,
},
["Can de sombras vinculado"] = {
344577,
},
["Trepador de corredores"] = {
344578,
},
["Carretilla de carreras"] = {
344646,
},
["Engullidor voraz"] = {
344659,
},
["Legionario pétreo"] = {
344686,
},
["Receptáculo de fuego aterrador"] = {
349857,
},
["Cría abisal tocada por la luna"] = {
344755,
},
["Enjuiciadora de la vulgaridad"] = {
344785,
},
["Adquisición de piedras del pecado"] = {
344791,
},
["Pluma de archivista"] = {
344792,
},
["Subcontratación de piedras del pecado"] = {
344793,
},
["Yelmo de los dominados"] = {
344795,
},
["Astucia angélica"] = {
344802,
},
["Corazón astillado de Al'ar"] = {
344900,
},
["Mechón de plumaje humeante"] = {
344915,
344916,
},
["Depredador merodeador"] = {
345019,
345113,
},
["Lanzar una moneda"] = {
345053,
},
["Arsenal: armas de los Maestros de costura"] = {
345098,
},
["Reanimador espectrofásico desechable"] = {
345130,
},
["Prender fuego al alma"] = {
345214,
345251,
423611,
},
["Tributo a Krexus"] = {
345256,
},
["Travesía a la Bodega de las Raíces"] = {
345294,
},
["Travesía a la Gruta Distante"] = {
345295,
},
["Travesía a las Pozas Lejanas"] = {
345296,
},
["Travesía al Consuelo de Arkelios"] = {
345297,
},
["Travesía al Refugio Olvidado"] = {
345298,
},
["Travesía a la Subforesta"] = {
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
["Ampolla de putrefacción"] = {
345465,
},
["Realidad desatada"] = {
345482,
},
["Aparato de realineación espacial"] = {
345487,
},
["Moco infinitamente divisible"] = {
345490,
},
["Batería de ánima sobrecargada"] = {
345530,
},
["Emisor de campo de ánima"] = {
345533,
},
["Toxina de alacortada"] = {
345545,
345547,
},
["Gancho de carnicero de repuesto"] = {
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
["Cartera de esbirros desdichados"] = {
345567,
},
["Voracidad"] = {
345595,
},
["Vial de esencia espectral"] = {
345695,
},
["Vísceras de odio fusionado"] = {
345697,
},
["Guadaña espectral"] = {
345739,
},
["Plumita administradora"] = {
345740,
},
["Plumita perdida"] = {
345741,
},
["Abalanzador larión"] = {
345742,
},
["Cachorro de larión"] = {
345744,
},
["Hogar siempre abundante"] = {
345745,
},
["Desplegar camilla"] = {
345753,
},
["Contemplar"] = {
345780,
},
["Indumentaria: Armadura de tela de Gladiador aterrador"] = {
345794,
345796,
},
["Indumentaria: Armadura de cuero de Gladiador aterrador"] = {
345797,
345798,
},
["Indumentaria: Armadura de malla de Gladiador aterrador"] = {
345800,
345831,
},
["Rubí de extracción de almas"] = {
345801,
},
["Códice siniestro"] = {
345877,
},
["Indumentaria: Armadura de placas de Gladiador aterrador"] = {
345833,
345835,
},
["Indumentaria: Armadura de placas de Gladiador siniestro"] = {
345836,
345838,
},
["Llamar a administrador"] = {
345837,
},
["Indumentaria: Armadura de malla de Gladiador siniestro"] = {
345840,
345841,
},
["Indumentaria: Armadura de cuero de Gladiador siniestro"] = {
345842,
345843,
},
["Indumentaria: Armadura de tela de Gladiador siniestro"] = {
345844,
345845,
},
["Indumentaria: Armadura de placas de Gladiador déspota"] = {
345846,
345847,
},
["Indumentaria: Armadura de malla de Gladiador déspota"] = {
345849,
345850,
},
["Indumentaria: Armadura de cuero de Gladiador déspota"] = {
345851,
345852,
},
["Indumentaria: Armadura de tela de Gladiador déspota"] = {
345853,
345854,
},
["Marca de pureza"] = {
345863,
},
["Juguete favorito de Tembleque"] = {
345897,
},
["Suministros de fiesta de Kevin"] = {
345899,
},
["Campana de vísperas de invocación"] = {
345912,
},
["Vial de baba regeneradora"] = {
345939,
},
["Arsenal: alijo de armas de la duda"] = {
345956,
},
["Arsenal: alijo de armas de la sabiduría"] = {
345958,
},
["Extractor de esencia"] = {
345981,
},
["Armas de Las Fauces"] = {
354538,
},
["Tocar flauta"] = {
346059,
},
["Indumentaria: Vestimentas del discordante"] = {
346126,
},
["Indumentaria: Atuendo del discordante"] = {
346128,
},
["Indumentaria: Cadena del discordante"] = {
346129,
},
["Indumentaria: Placas de guerra del discordante"] = {
346131,
},
["Cazador de fase viridiano"] = {
346136,
},
["Portal de bolsillo de auxiliar: Bastión"] = {
346167,
},
["Portal de bolsillo de auxiliar: Oribos"] = {
346168,
},
["Portal de bolsillo de auxiliar: Ardenweald"] = {
346170,
},
["Portal de bolsillo de auxiliar: Maldraxxus"] = {
346171,
},
["Portal de bolsillo de auxiliar: Revendreth"] = {
346173,
},
["\"Ascendido adorable\""] = {
346181,
},
["\"Hada voladora\""] = {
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
["Spriggan Hojainvernal"] = {
346260,
},
["Naturaleza más oscura"] = {
346264,
},
["Orbe de contención"] = {
346276,
},
["Deslizador de carga de Tazavesh"] = {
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
["Colocar cadenas celestiales"] = {
346772,
},
["Talismán estabilizador de almas"] = {
346917,
},
["Sigilo de lo oculto"] = {
347020,
},
["Costura apretada"] = {
347050,
},
["Esencia de caminarriscos encerrada"] = {
347080,
},
["Palabra de regreso"] = {
355318,
357919,
},
["Bolsillos extradimensionales"] = {
347107,
},
["Broche de veteranía"] = {
347108,
},
["Lente de encanto inusual"] = {
347109,
},
["Insignia de rango: Adquirente"] = {
347110,
},
["Receptáculo de espíritus desafortunados"] = {
347111,
},
["Prisma ritual de fortuna"] = {
347113,
},
["Festín de pescado superazucarado"] = {
347175,
347176,
},
["Villancicos"] = {
347182,
},
["Sacrificio de anciano"] = {
347193,
},
["Rata de Las Fauces de velocidad inusual"] = {
347231,
},
["Miasma alterado por Las Fauces"] = {
347232,
},
["Inyector fantasmagórico"] = {
347233,
},
["Cadena de levitación animada"] = {
347241,
},
["Señor de los moscadáveres"] = {
347250,
},
["Alafilada rasante"] = {
347251,
},
["Croador de guerra sañoso"] = {
347255,
347256,
},
["Mano esquelética de dedos pegajosos"] = {
347378,
},
["Búsqueda de recuerdos perdidos"] = {
347413,
},
["Arsenal: armas de Gladiador aterrador"] = {
347437,
347438,
},
["Arsenal: armas de aspirante aterrador"] = {
347439,
347440,
},
["Arsenal: armas de aspirante siniestro"] = {
347441,
347442,
},
["Arsenal: armas de Gladiador siniestro"] = {
347443,
347444,
},
["Arsenal: armas de aspirante déspota"] = {
347445,
347446,
},
["Arsenal: armas de Gladiador déspota"] = {
347447,
347448,
},
["Arsenal: armas de aspirante corrupto"] = {
347449,
347450,
},
["Arsenal: armas de Gladiador corrupto"] = {
347451,
347452,
},
["Filete con hierbas y limón extra"] = {
347455,
347457,
},
["Festín extralujoso de la Luna Negra"] = {
347509,
347510,
},
["Magullador domado"] = {
347536,
},
["Neutralizador de centinelas"] = {
347596,
},
["Rastreo de rubíes imbuidos"] = {
347600,
347601,
},
["Privilegio de Denathrius"] = {
347649,
},
["Reliquia de los Primeros"] = {
347760,
},
["Pellejosquirla de berilo"] = {
347810,
},
["Surcador del cielo de zafiro"] = {
347812,
},
["Aumento velado"] = {
347901,
},
["Cantoral del camino"] = {
348135,
},
["Lira del propósito sagrado"] = {
348136,
348137,
},
["Campana Divina de instructor"] = {
367896,
},
["Ancestro errante"] = {
348162,
},
["Orbe de reabastecimiento"] = {
1254752,
},
["Faltriquera de grúmel"] = {
348560,
},
["Cantarín"] = {
348561,
},
["Radiestesia de estigia"] = {
348628,
},
["Succionar estigia"] = {
348633,
},
["Gorm de guerra sañoso"] = {
348769,
348770,
},
["Cohesión necrótica"] = {
348867,
},
["Mejorador de tránsito de los Especuladores"] = {
349397,
},
["Acechaguerras sañoso"] = {
349823,
349824,
},
["Brúfalo noble"] = {
349935,
},
["Escurriposa de ámbar"] = {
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
["Devolver fantasmagorías"] = {
350266,
},
["Magmaconcha"] = {
350219,
},
["Babosa de magma líquido ardiente"] = {
350220,
},
["Poción de putrefacción"] = {
350233,
},
["Invocar can de sombras feral"] = {
350274,
},
["Detectar engaño"] = {
350591,
},
["Cadenas potenciadas"] = {
350702,
},
["Códice del vigor renovado"] = {
351138,
},
["Lanza Corazón Veraz"] = {
351170,
356552,
},
["¡Enfurecido!"] = {
351211,
},
["Primera técnica"] = {
351308,
},
["Líder de manada espinatrueno legado"] = {
351408,
},
["17.º aniversario de WoW"] = {
351490,
},
["Carga sobrenatural"] = {
351527,
},
["Truco de Bayalunar"] = {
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
["Gusadorno de amatista perfecto"] = {
351636,
},
["Bolsa volátil"] = {
351679,
367901,
},
["Detalle para los invitados"] = {
359040,
},
["Matrix Beacon (DNT)"] = {
387759,
},
["Dinarratas de cola larga"] = {
351847,
},
["Golpes parasitantes"] = {
351871,
},
["[DNT] Cancel Aura"] = {
1235598,
},
["Lanza de Korayn"] = {
351878,
},
["Exaltación temporal"] = {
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
["Generar dinero"] = {
352058,
},
["Credenciales aceptables"] = {
352081,
},
["Disfraz poco convincente"] = {
352115,
},
["Pan duro"] = {
1280854,
},
["¡Pillado!"] = {
370823,
424061,
},
["Vuelo en las Tierras Sombrías"] = {
352177,
},
["Sanación de primera clase"] = {
352270,
},
["Llamada de Choofa"] = {
352289,
},
["Mano de Bahmethra"] = {
352309,
},
["Eslabones de Bahmeht"] = {
352310,
},
["Elemailtal minúsculo en un sobre"] = {
352429,
},
["Rompepiernas de la Cacería Salvaje"] = {
352441,
},
["Bastón de Niya"] = {
352583,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Cargar la hojarruna"] = {
352696,
},
["Can oscuro imperecedero"] = {
352742,
},
["Piedra de falla desequilibrada"] = {
352795,
352915,
},
["Zancacuerno pielceleste"] = {
352926,
},
["Comealmas de Gladiador desencadenado"] = {
353036,
},
["Arcanosfera"] = {
361382,
397622,
397623,
397624,
},
["Mangante"] = {
353208,
},
["Pequeña abominación"] = {
353204,
},
["Miniabominación"] = {
353206,
},
["Vermis de éter imbuida"] = {
353230,
},
["Deslizador de carga de maestro del cártel"] = {
353263,
},
["Deslizador de carga de fideicomisario Xy"] = {
353264,
},
["Deslizador de carga de vándalo"] = {
353265,
},
["El té del Duque Loco"] = {
353266,
354016,
354017,
354018,
},
["Truco de Bayalunar: Caracol"] = {
353333,
},
["Astuto"] = {
353450,
},
["Dragonizo mecánico intemporal"] = {
353442,
},
["Frenesí de abominación"] = {
353447,
364754,
},
["Vermis de éter lomocobre"] = {
353451,
},
["Gusadorno de rubí"] = {
353456,
},
["Gusadorno de turquesa"] = {
353457,
},
["Gusadorno de topacio"] = {
353458,
},
["Gurgl"] = {
353460,
},
["Regocijo sádico"] = {
359168,
},
["Escrito nigromántico prohibido"] = {
353492,
356351,
},
["Gizmo"] = {
353525,
},
["Rareza"] = {
353528,
},
["Despojo"] = {
353529,
},
["Zumbón invasivo"] = {
353569,
},
["Aguijonero de amarantina"] = {
353570,
},
["Guantelete apresador"] = {
353638,
},
["Mano de hierro"] = {
353639,
},
["Ojo dorado"] = {
353644,
},
["Bocaditos"] = {
353645,
},
["Ojo de omnivisión"] = {
353648,
},
["Ojo de exterminio"] = {
353649,
},
["Caballero oscuro dorado"] = {
353656,
},
["Esbirro jurafauces"] = {
353658,
},
["Mord'al Lucero Vespertino"] = {
353659,
},
["Torre"] = {
353661,
},
["Espécimen korthiano"] = {
353663,
},
["Grómit de musgo"] = {
353664,
},
["Auniano doméstico"] = {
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
["Rastreo de ánima de la cámara"] = {
353737,
},
["Sentencia irrevocable"] = {
353822,
364748,
},
["Hilos de recuerdos"] = {
353852,
},
["Pequeño bastón de invierno"] = {
353855,
},
["Salvajizo de Ardenweald"] = {
353856,
},
["Salvajizo otoñal"] = {
353857,
},
["Salvajizo invernal"] = {
353858,
},
["Salvajizo estival"] = {
353859,
},
["Salvajizo primaveral"] = {
353860,
},
["Alatumba obsidiana"] = {
353866,
},
["Alatumba del Salto del Pecado"] = {
353872,
},
["Alatumba pálido"] = {
353873,
},
["Aquilon elisio"] = {
353875,
},
["Aquilon abjurante"] = {
353877,
},
["Aquilon de ascendiente"] = {
353880,
},
["Transferencia desenfrenada"] = {
353882,
364755,
},
["Moscadáver maldraxxi"] = {
353883,
},
["Moscadáver regio"] = {
353884,
},
["Enjambrista del campo de batalla"] = {
353885,
},
["Indumentaria: Atuendo del espíritu puro"] = {
353899,
},
["Indumentaria: Atuendo de la Arboleda del Crepúsculo"] = {
353901,
},
["Indumentaria: Atuendo de la promesa de otoño"] = {
353902,
},
["Indumentaria: Atuendo del ocaso azur"] = {
353903,
},
["Estante de trofeos del Caminante del Destino"] = {
353904,
},
["Indumentaria: Vestimentas de ayudante de Marileth"] = {
353907,
},
["Indumentaria: Vestimentas de necromanto de iniciado"] = {
353909,
},
["Indumentaria: Vestimentas de nigromante de vanguardia"] = {
353910,
},
["Indumentaria: Vestimentas de nigromante pícaro"] = {
353912,
},
["Indumentaria: Atuendo cortesano de cosechador"] = {
353914,
},
["Indumentaria: Vestimentas de inquisidor cortesano"] = {
353915,
},
["Indumentaria: Atuendo de venthyr pecaminoso"] = {
353916,
},
["Indumentaria: Vestimentas de inquisidor pecaminoso"] = {
353917,
},
["Indumentaria: Atuendo para el campo de batalla de Renathal"] = {
353918,
},
["Indumentaria: Vestimentas de inquisidor de campo de Renathal"] = {
353920,
},
["Indumentaria: Atuendo cortesano radiante"] = {
353921,
},
["Indumentaria: Vestimentas de inquisidor redimido"] = {
353922,
},
["Indumentaria: Atavío de aspirante ambicioso"] = {
353923,
},
["Indumentaria: Atavío de aspirante devoto"] = {
353924,
},
["Indumentaria: Atavío de mensajero del campo de batalla"] = {
353925,
},
["Indumentaria: Atavío de aspirante abjurante"] = {
353926,
},
["Crear objetos esenciales"] = {
353944,
442459,
},
["Otorgar renombre"] = {
353960,
},
["Otorgar conductos"] = {
353962,
},
["Contrato: Avance de la Muerte"] = {
353999,
354000,
},
["Pequeño vial de babas"] = {
354019,
},
["Golosina"] = {
354058,
},
["Indulgencia pecaminosa"] = {
364816,
},
["Afinidad gemela"] = {
364815,
},
["Espíritus celestiales"] = {
364819,
},
["Enjambre desenfrenado"] = {
364818,
},
["Oleada pecaminosa"] = {
354131,
364933,
},
["Nido de aguijoneadores enfadados"] = {
354171,
},
["Eco armónico"] = {
354186,
364853,
},
["Pequeña piedra del pecado"] = {
354188,
},
["Pequeño par de alas"] = {
354214,
},
["Liberar fantasma"] = {
354282,
},
["Comprensión de la Muerte"] = {
354294,
364855,
},
["Conjurar gemelo"] = {
354305,
},
["Delicia pecaminosa"] = {
354333,
364854,
},
["Horda de ratas de Las Fauces"] = {
354336,
},
["Destrero sombrío del Sagrario"] = {
354351,
},
["Destrero sombrío ligado al alma"] = {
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
["Pellejosquirla de ámbar"] = {
354356,
},
["Pellejosquirla carmesí"] = {
354357,
},
["Alafilada feroz"] = {
354359,
},
["Alafilada granate"] = {
354360,
},
["Alafilada del anochecer"] = {
354361,
},
["Cierva de Arden deambulante"] = {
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
["Tesoro de ánima"] = {
354965,
},
["Recuerdos de tiempos mejores"] = {
354583,
},
["Consultar los huesos"] = {
354603,
},
["Elementos astillados"] = {
354647,
364736,
},
["Ráfaga de estrella"] = {
354681,
354885,
},
["Flauta de hueso pálido"] = {
354692,
354800,
},
["Fulgencio"] = {
354743,
},
["Caramelo de roca porosa"] = {
354759,
354768,
},
["Té crepuscular"] = {
354764,
},
["Pan de harina de hueso"] = {
354766,
},
["Cazador de reliquias de las Tierras Sombrías"] = {
354790,
},
["Ojo para el ánima"] = {
354792,
},
["Piedra de falla reparada"] = {
354795,
},
["Huesos de oráculo pálidos"] = {
354797,
},
["Claridad tonante"] = {
354837,
364925,
},
["Ráfaga de viuda"] = {
354873,
354882,
},
["Ráfaga de gloria"] = {
354875,
354881,
},
["Ráfaga de médula"] = {
354877,
354880,
},
["Correa animada"] = {
354888,
355184,
},
["Chispa de perspicacia"] = {
355023,
},
["Supresión auditiva"] = {
355065,
},
["Pluma fina de alafilada"] = {
355085,
},
["Resonancia divina"] = {
364724,
},
["Mazo vinculado al deber"] = {
364719,
},
["Estaciones de abundancia"] = {
364715,
},
["Estatua de piedra porosa"] = {
355159,
355187,
},
["Estatua de piedra ensombrecida"] = {
355175,
355189,
},
["Toalla de manos envuelta"] = {
355183,
},
["Chuchería esquiva para mascotas"] = {
355215,
355354,
},
["Deber eterno"] = {
355298,
},
["Reliquia de los Baldíos Helados"] = {
355301,
},
["Llamada del Señor de la Escarcha"] = {
355303,
},
["Felino espectral"] = {
355304,
},
["Vaticinio intrusivo"] = {
355305,
},
["Deshacer destino"] = {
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
["Perspicacia atormentada"] = {
355321,
356334,
},
["Decantador de aullido eterno"] = {
355323,
},
["Fragmento de potro de torturador"] = {
355324,
},
["Torno de alma de ébano"] = {
355327,
357558,
},
["Matriz de defensa reactiva"] = {
355329,
},
["Amplificador de fusión recuperado"] = {
355333,
},
["Grilletes jurafauces"] = {
355441,
},
["Ascuas radiantes"] = {
364722,
},
["Pluma olvidada"] = {
355582,
},
["Caja de cadenas tintineantes"] = {
355760,
},
["Mirada de agonía"] = {
355886,
364827,
},
["Matanza llameante"] = {
355890,
364825,
},
["Edicto de cosechador"] = {
451055,
},
["Bola y cadena personales"] = {
355953,
},
["Juramento demoníaco"] = {
355996,
364826,
},
["Buscaespías"] = {
356054,
},
["Send Event [DNT]"] = {
403036,
},
["Portal de falla"] = {
356497,
},
["Anillo de duplicidad"] = {
356199,
},
["Carroñero de estigias"] = {
356226,
},
["Runas korthianas antiguas"] = {
356229,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Vinculación desde el más allá"] = {
356248,
},
["Disfraz del cambiante"] = {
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
["Espada de cercenamiento"] = {
356360,
},
["Bolsa de alma putrefacta"] = {
356362,
364935,
},
["Fragmentos de las cornamentas antiguas"] = {
356375,
364742,
},
["Orden pálida"] = {
364916,
},
["Palabra de las Sombras: manipulación"] = {
364914,
},
["Armonía de las esferas"] = {
364913,
},
["Juzgar alma"] = {
356419,
},
["Lanzar tentáculo"] = {
356439,
},
["Campana de vísperas de armonía"] = {
356451,
},
["Arrojar juguete"] = {
356487,
},
["La historia de Sarge"] = {
356488,
},
["Lanzar palo brillante"] = {
356496,
},
["Magullador desenfrenado"] = {
356501,
},
["Campana de vísperas de fe"] = {
356505,
},
["Impostor"] = {
356516,
},
["Grilletes de maldición"] = {
356565,
356566,
},
["Mostrando"] = {
1266346,
},
["Brebaje generoso"] = {
356592,
364860,
},
["Energía descubierta"] = {
356593,
},
["Tallador de modelado de aleaciones"] = {
356613,
},
["Faltriquera de fragmentos cortantes"] = {
356618,
364740,
},
["Otorgar poder: Asalto calculado"] = {
356628,
},
["Otorgar poder: Escudo refractivo"] = {
356672,
},
["Garrafa oscura de Zovaal"] = {
356688,
},
["Armonía de silfelino"] = {
356705,
364861,
},
["Champifauces cuestionables"] = {
356708,
},
["Ajustar arma"] = {
356750,
},
["Vórtice de campana de vísperas enfurecido"] = {
356789,
},
["Enseñanzas siniestras"] = {
356818,
364859,
},
["Corazón de las sílfides"] = {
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
["Preparando equipo de ofrendas"] = {
357020,
},
["Corazón templado"] = {
357044,
},
["Derramar el té"] = {
357079,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["Escrito sobre construcciones monstruosas"] = {
357169,
},
["Bolsa de seguridad"] = {
357287,
},
["Espíritu de Ka-Sha"] = {
357293,
},
["Jaula del Carcelero"] = {
357363,
},
["Celda lujosa del Carcelero"] = {
357381,
},
["Champifauces evolucionados"] = {
357433,
},
["Plumón de administrador"] = {
357437,
},
["Visión ocular de Las Fauces"] = {
357459,
},
["Linimento cinéreo"] = {
357489,
},
["Personalizador de Racers 19.9.3"] = {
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
["Armamento durmiente"] = {
357590,
},
["Poderío avieso"] = {
357672,
},
["Grómit finolfato"] = {
357998,
},
["Códice de los Archivistas"] = {
1213428,
},
["Ventisca vinculada"] = {
358072,
},
["Escrito sobre pecados veniales"] = {
358092,
},
["Té preferido de Theotar"] = {
358111,
},
["Añadir afijo de piedra angular: Atormentada"] = {
358284,
},
["Caminamuerte de espíritu retorcido"] = {
358319,
},
["Iluminado"] = {
1236652,
},
["Extraer fragmento"] = {
358498,
},
["Tutela severa"] = {
358562,
358565,
358567,
358569,
358571,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["Jaithys, Hoja de la Prisión"] = {
358682,
},
["Autorréplica"] = {
358714,
},
["Vigilancia de guardia Nocheterna"] = {
358927,
},
["Dismiss [DNT]"] = {
358933,
},
["Tendón de fuego fatuo psiquis"] = {
358958,
},
["Remera etérea"] = {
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
["Vombata sosegado"] = {
359229,
},
["Huelecristales curioso"] = {
359230,
},
["Vombata oscurecido"] = {
359231,
},
["Vombata adornado"] = {
359232,
},
["Protovenado ungido"] = {
359276,
},
["Corcel de Zereth hendido"] = {
359277,
},
["Corremuerte"] = {
359278,
},
["Mochila de Navarro"] = {
359307,
},
["Wen Lo, Orilla del Río"] = {
359317,
},
["Tomo de hechizos de altos vuelos"] = {
359318,
},
["Tetera vacía de sopa de piedras"] = {
359333,
},
["Preparar tetera de sopa de piedras"] = {
359336,
},
["Vespoide alabronce"] = {
359364,
},
["Zumbiditos"] = {
359366,
},
["Malvolador forjado"] = {
359367,
},
["Accipítrido adaptado de Las Fauces"] = {
359372,
},
["Accipítrido planeador"] = {
359373,
},
["Helícido de bronce"] = {
359376,
},
["Prototipo de vainarrauda fallido"] = {
359377,
},
["Helícido escarlata"] = {
359378,
},
["Aurélido fulgurante"] = {
359379,
},
["Acechaprofundidades"] = {
359380,
},
["Aurélido críptico"] = {
359381,
},
["Reptador de génesis"] = {
359401,
},
["Trepador tarácnido"] = {
359402,
},
["Arácnido inefable"] = {
359403,
},
["Caminamuerte distorsionado por los residuos"] = {
359407,
},
["Beso divino de Ohn'ahra"] = {
359408,
},
["Nutrión de comerciante de Iskaara"] = {
359409,
},
["Bufónido de placas de oro"] = {
359413,
},
["Trampa de contención"] = {
359426,
359717,
1218997,
},
["Máquina de bailar"] = {
359464,
},
["Vínculo estigio"] = {
359493,
},
["Visibilizador"] = {
359507,
},
["18.º aniversario de WoW"] = {
359530,
},
["Corcel de Zereth carcinizado"] = {
359545,
},
["Cebo de placodermo ancestral"] = {
359558,
},
["Invocar arquetipo del enfoque"] = {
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
["Astudraco liberado"] = {
359622,
},
["Contrato: Los Iluminados"] = {
359731,
},
["[DNT] Kill Credit to Player"] = {
466468,
},
["Invocar arquetipo del descubrimiento"] = {
359760,
},
["Contrato: Especuladores Iluminados"] = {
359786,
},
["Murkastrasza"] = {
359805,
},
["Invocar vombata tunelador"] = {
359813,
},
["Tejesueños enredado"] = {
359843,
},
["Drakks"] = {
359855,
},
["Invocar arquetipo del movimiento"] = {
359863,
},
["Poción de sanación Cósmica"] = {
359867,
},
["Runa vantus: Sepulcro de los Primeros"] = {
359889,
359890,
},
["Invocar arquetipo de la animación"] = {
359898,
},
["Revelar verdad"] = {
359944,
},
["Núcleo de Automa regulado con magia"] = {
360007,
360072,
},
["Prototejido Cósmico"] = {
360013,
361020,
},
["Infusión: purificación de cadáveres"] = {
360014,
360046,
},
["Piedra de armonización del lascálico"] = {
360016,
},
["Extensiones de travesía de aire puro"] = {
360088,
360367,
360975,
},
["Estandarte atormentado de los oportunos"] = {
360123,
},
["Matriz de génesis errática"] = {
360126,
360370,
361287,
},
["Alas brillantes"] = {
360184,
},
["Piedra de esencia de devorador"] = {
360317,
360980,
368212,
},
["Abrillantador para armadura preservador"] = {
360318,
361118,
},
["Invocar arquetipo de la serenidad"] = {
360389,
},
["Transportador de Mortis"] = {
360463,
},
["Semillas mágicas"] = {
360464,
},
["Protomalla con pinchos"] = {
360508,
},
["Tendones aceleradores"] = {
360511,
},
["Exomucosa evolucionada"] = {
360514,
},
["Mapa de exploración de las Tierras Sombrías"] = {
360518,
},
["Mapa de exploración de las Islas Abruptas"] = {
360532,
},
["Marca del venado rúnico crepuscular"] = {
360539,
360541,
},
["Marca del murciélago aterrador acechapenumbra"] = {
360542,
360543,
},
["Marca de la polilla de Arden fulgurante"] = {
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
["Botas de aprendiz de babamante"] = {
360686,
},
["Invocar arquetipo de la multiplicidad"] = {
360691,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Invocar arquetipo de la metamorfosis"] = {
360800,
},
["Marca del murciélago aterrador regio"] = {
360880,
360881,
},
["Marca del cuervo alaocaso"] = {
360882,
360883,
},
["Marca del venado rúnico de medianoche"] = {
360885,
360895,
},
["Marca de la polilla sable de Arden"] = {
360899,
360900,
},
["Usar red de sílfide"] = {
360936,
},
["Draco de las Tierras Altas"] = {
360954,
},
["Invocar arquetipo de la depredación"] = {
360986,
},
["Estandarte encriptado de los oportunos"] = {
361085,
},
["Estandarte velado de los oportunos"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Invocar arquetipo de la supervivencia"] = {
361157,
},
["Llamar a un bufónido saltarín"] = {
361171,
},
["Mina castigadora"] = {
367999,
},
["Portal de pesca"] = {
361264,
},
["Perceptiálico"] = {
361356,
},
["Rigiálico"] = {
361357,
},
["Alacriálico"] = {
361358,
},
["Invocar arquetipo de la astucia"] = {
361400,
},
["Invocar arquetipo de la malicia"] = {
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
["Infusión de renombre"] = {
361734,
370359,
},
["Halo de desintegración"] = {
367236,
368794,
368943,
369322,
},
["Iniciador de portales"] = {
361754,
},
["10 ofrendas agradecidas"] = {
361886,
},
["1000 p. de ánima"] = {
361952,
},
["Indumentaria: placa de batalla de Cresta Cuervo"] = {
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
["Desfacedor"] = {
362629,
},
["Invocar arquetipo de la satisfacción"] = {
362640,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Brillo místico"] = {
362867,
},
["Torturador lóbrego"] = {
363086,
},
["Resolución escrupulosa de Gladiador"] = {
363117,
},
["Resolución resonante de Gladiador"] = {
363121,
},
["Rata de Las Fauces Garra de Ébano colosal"] = {
363136,
},
["Rata de Las Fauces pellejo umbrío colosal"] = {
363178,
},
["Rata de Las Fauces trituraalmas colosal"] = {
363297,
},
["Traductores dimensionales"] = {
363327,
363328,
},
["Velocidad en bruto"] = {
363329,
},
["Autorrecreación"] = {
363330,
},
["Pocopoc elegante"] = {
366698,
},
["Aspirando"] = {
363374,
},
["Asalto ártico"] = {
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
["Alineador del arquitecto"] = {
363496,
},
["Infusión umbría"] = {
363497,
},
["Hoz del león"] = {
363498,
},
["Avalancha ígnea"] = {
363500,
364476,
},
["Égida eterna de Gladiador"] = {
363522,
},
["Maldición devoradora de Gladiador"] = {
363532,
},
["Rugido del León"] = {
363557,
363572,
},
["Hora de la cosecha"] = {
363560,
364392,
},
["Vals de runa infinita"] = {
363590,
364399,
},
["Pelea"] = {
363591,
364667,
},
["Activador de tornado"] = {
363592,
364555,
},
["Armonización de claves"] = {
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
["Corazón de Fuego"] = {
363671,
364472,
},
["Sanar el alma"] = {
363672,
364470,
},
["Llegará el alba"] = {
363674,
364468,
},
["Propósito glorioso"] = {
363675,
364304,
},
["Lucidez Arcana"] = {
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
["Té del gran brotar"] = {
363733,
},
["Potencial primordial"] = {
363734,
},
["Danza letal"] = {
363736,
364438,
},
["Hambre rapaz"] = {
363737,
},
["Destrucción enloquecida"] = {
363738,
364554,
},
["Piedra de hogar dominada"] = {
363799,
},
["Amontonar"] = {
363913,
364553,
},
["Técnica inmortal"] = {
363949,
364557,
},
["Avatar de destrucción"] = {
363950,
},
["Pacto malicioso de diablillos"] = {
363951,
},
["Crescendo calamitoso"] = {
363953,
},
["Arrebatar ventaja"] = {
364086,
},
["Bum Cósmico"] = {
364087,
},
["Invocar dardo ambistano"] = {
364174,
},
["Invocar escarábido fiero"] = {
364176,
},
["Invocar faisánido violento"] = {
364178,
},
["Invocar multipollo"] = {
364181,
},
["Invocar geomental estabilizado"] = {
364182,
},
["Invocar medusa del terror"] = {
364184,
},
["[DNT] Kill Credit: Orb Picked Up"] = {
364186,
},
["Invocar a Protocosquillas"] = {
364193,
},
["Invocar lepórido saltarín"] = {
364251,
},
["Invocar microlícido"] = {
364252,
},
["Invocar arquetipo de la vigilancia"] = {
364254,
},
["Invocar a Conchita"] = {
364255,
},
["Invocar amenaza vipérida"] = {
364256,
},
["Invocar arquetipo de la renovación"] = {
364259,
},
["Ritual de ruina"] = {
364433,
},
["Diseño del arquitecto"] = {
364362,
},
["Florecimiento de renovación"] = {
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
["Puños de primordium"] = {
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
["Desde el ocaso"] = {
364428,
},
["Arrancado del portal"] = {
364436,
},
["Malicia deliberada"] = {
364437,
},
["Gnomelia Mecorazón"] = {
364451,
},
["Resonancia de Pocopoc"] = {
364477,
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
["Vórtice de campana de vísperas enfurecida"] = {
364733,
},
["Revelar anomalía"] = {
364871,
},
["Cristalizado"] = {
364999,
},
["Chef Pocopoc"] = {
366694,
},
["Pocopoc almirante"] = {
366699,
},
["Invocar a E'rnee"] = {
366069,
},
["Piedra de armonización de esencia efímera"] = {
365457,
},
["Osmosiálico"] = {
365522,
},
["Flexiálico"] = {
365524,
},
["Fociálico"] = {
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
["Saniálico"] = {
365542,
},
["Toxiálico"] = {
365543,
},
["Desviálico"] = {
365544,
},
["Absorciálico"] = {
365545,
},
["Reflejiálico"] = {
365546,
},
["Extractiálico"] = {
365547,
},
["Fortiálico"] = {
365548,
},
["Robustiálico"] = {
365549,
},
["Fiabliálico"] = {
365550,
},
["Eficiálico"] = {
365551,
},
["Comealmas de Gladiador Cósmico"] = {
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
["Añadir afijo de piedra angular: Infernal"] = {
365664,
},
["Guja de guerra de magma primigenio"] = {
365729,
},
["Hoja corta de magma primigenio"] = {
365730,
},
["Hoja de hechizo de magma primigenio"] = {
365731,
},
["Gran hacha de magma primigenio"] = {
365734,
},
["Pocopoc pirata"] = {
366696,
},
["Domesticar primordial: Orixal"] = {
365881,
},
["Domesticar primordial: Hadeon el Rompepiedras"] = {
365941,
},
["Domesticar primordial: Garudeon"] = {
365956,
},
["Salvador del Sepulcro"] = {
366057,
366061,
},
["Pocopoc perverso"] = {
366700,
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
["Cuerpo de cobalto y cobre de Pocopoc"] = {
366281,
},
["Cuerpo de rubí y platino de Pocopoc"] = {
366282,
},
["Componentes de oro y rubí de Pocopoc"] = {
366283,
},
["Cámara de catalogador"] = {
372822,
406237,
1221728,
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
["Sayaad al azar"] = {
366330,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Torno de génesis"] = {
366436,
},
["Añadir afijo de piedra angular: Velada"] = {
366563,
},
["Indumentaria: Exoplacas de autómata vil"] = {
366626,
},
["Moldeando"] = {
444278,
},
["Dragón nimbo magenta"] = {
366647,
},
["Ayudante prefabricado"] = {
366656,
},
["Pocopoc intrépido"] = {
366697,
},
["Pocopovaliente"] = {
366718,
},
["Indumentaria: Vestimentas del Valarjar honorable"] = {
366715,
},
["Pepepec"] = {
366735,
},
["Arsenal: armamento Hierro Negro"] = {
366756,
},
["Arsenal: hojas de Elune"] = {
366786,
},
["Indumentaria: Atavío de arcanum retorcido"] = {
366787,
},
["Indumentaria: Ropas de medianoche de vagabundo"] = {
366788,
},
["Cangrejo costroso"] = {
366789,
},
["Graznidetes"] = {
366790,
},
["Señor Faldomero"] = {
366791,
},
["Barril de los cielos"] = {
366792,
},
["Pequeño Maka'jin"] = {
366833,
},
["Pippin"] = {
366841,
},
["Drazka'zet el Colérico"] = {
366842,
},
["Esfera de cavilación de los Iluminados"] = {
366861,
},
["Pocopoc regio encantador"] = {
366883,
},
["Incienso de infinidad"] = {
366882,
},
["Piedra de hogar de los Iluminados"] = {
366945,
},
["Ash'adar, presagista del Alba"] = {
366962,
},
["Matriz de traslado de los Especuladores"] = {
367013,
},
["Alijo bomba de Xy'rath"] = {
367021,
},
["Atuendo de repuesto de Xy'rath"] = {
367036,
},
["Exquisitez de terciopelo rojo"] = {
367052,
},
["Crear Tierra despierta"] = {
367152,
},
["¡Percepción!"] = {
367155,
},
["¡Ingenioso!"] = {
367158,
},
["Crear Fuego despierto"] = {
367161,
},
["Usando el dispositivo"] = {
367162,
},
["Crear Orden despierto"] = {
367163,
},
["Crear Aire despierto"] = {
367165,
},
["Crear Escarcha despierta"] = {
367166,
},
["Crear Descomposición despierta"] = {
367167,
},
["Robot de taller servicial"] = {
367189,
},
["Sable distintivo de Xy'rath"] = {
367191,
},
["Círculo musical de jiro"] = {
367202,
},
["El primer sigilo"] = {
367241,
},
["Elegía de los Eternos"] = {
367246,
},
["Ofrenda para los Primeros"] = {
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
["Progenie del festín infinito"] = {
367336,
},
["Indumentaria: Ajuar de medianoche de errante"] = {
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
["Conductos gratuitos"] = {
367421,
},
["Cara o cruz"] = {
367464,
},
["Instrumento de difusión de protector"] = {
367470,
},
["Crear vesania despierta"] = {
367567,
},
["Transformación protopológica"] = {
367568,
},
["Indumentaria: Campanillas de arlequín de la Luna Negra"] = {
367579,
},
["Indumentaria: Ropas violetas de vagabundo"] = {
367582,
},
["Indumentaria: Ajuar violeta de errante"] = {
367583,
},
["Tizona de magma primigenio"] = {
367585,
},
["Maza de magma primigenio"] = {
367586,
},
["Espada embrujada abrasada de obsidiana"] = {
367587,
},
["Alabarda abrasada de obsidiana"] = {
367588,
},
["Machacacaras abrasada de obsidiana"] = {
367589,
},
["Mandoble abrasado de obsidiana"] = {
367590,
},
["Triturador abrasado de obsidiana"] = {
367591,
},
["Convocador abrasado de obsidiana"] = {
367592,
},
["Cercenador abrasado de obsidiana"] = {
367593,
},
["Hacha rúnica abrasada de obsidiana"] = {
367594,
},
["Avambrazos de magma primigenio"] = {
367601,
},
["Gran cinturón de magma primigenio"] = {
367602,
},
["Espaldares de magma primigenio"] = {
367603,
},
["Quijotes de magma primigenio"] = {
367604,
},
["Yelmo de magma primigenio"] = {
367605,
},
["Guanteletes de magma primigenio"] = {
367606,
},
["Escarpes de magma primigenio"] = {
367607,
},
["Coraza de magma primigenio"] = {
367608,
},
["Guardamuñecas aliadas de camaradería"] = {
367614,
395959,
},
["Peto aliado de generosidad"] = {
367615,
},
["Botas de guerra furiosas de impunidad"] = {
367616,
},
["Yelmo furioso de venganza"] = {
367617,
},
["Cinturón de Pirofrío inestable"] = {
367618,
},
["Musleras de Pirofrío de preparación"] = {
367619,
},
["Raya de las mareas acechadora de coral"] = {
367620,
},
["Defensor de magma primigenio"] = {
367622,
},
["Escudo del hogar"] = {
367623,
372031,
},
["Indumentaria: Munición de trampero"] = {
367627,
},
["Indumentaria: Cadenas del Valarjar honorable"] = {
367633,
},
["Indumentaria: Ajuar azur de errante"] = {
367637,
},
["Indumentaria: Ropas azures de vagabundo"] = {
367638,
},
["Lupino ligado al corazón"] = {
367673,
},
["Gran vermis atiborrada de esencia abisal"] = {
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
["Establecer mapa de piedra angular: Tazavesh: Calles de las Maravillas"] = {
367698,
},
["Pequeño Ursoc"] = {
367702,
},
["Aleación abrasada de obsidiana"] = {
367713,
},
["Aleación furiosa"] = {
367714,
},
["Tajo de lupino"] = {
367722,
},
["Egbob"] = {
367732,
},
["Sabiduría de accipítrido"] = {
367733,
},
["Zumbi"] = {
367748,
},
["Garrlok"] = {
367768,
},
["Chascapezuña"] = {
367778,
},
["Vigía de la cazadora"] = {
367800,
},
["Fragmento de falla palpitante"] = {
367802,
368775,
},
["Alijo de tesoros adquiridos"] = {
367804,
367805,
},
["Impacto de rompetierra"] = {
367808,
},
["Tortuga de batalla verde salvaje"] = {
367826,
},
["Núcleo de intensidad del Reivindicador"] = {
367835,
368894,
},
["Kodo de asedio acorazado"] = {
367875,
},
["Caja de pensamientos intrusiva"] = {
367885,
},
["Xy no lo veo, no lo creo"] = {
367891,
},
["Fuente de poder efímero"] = {
367894,
},
["Receptáculo de posibilidades profundas"] = {
367898,
},
["Ira resonante"] = {
367937,
},
["Gasa resonante"] = {
367938,
},
["Caparazón resonante"] = {
367939,
},
["Mucosidad resonante"] = {
367940,
},
["Recrecimiento resonante"] = {
367941,
},
["Eclipse sombrío"] = {
367924,
},
["Cicatrices de discordia fraternal"] = {
367929,
367930,
},
["Cadenas de Dominación"] = {
367931,
},
["Esperanza del león"] = {
367950,
},
["Desesperación de remanente"] = {
367951,
},
["Singularidad suprema"] = {
367952,
},
["Juicio retorcido"] = {
367953,
369238,
},
["Indumentaria: Atuendo de batalla del Valarjar honorable"] = {
367967,
},
["Arenas prodigiosas"] = {
367973,
},
["Anular seguridad"] = {
367983,
},
["Bufónido rebotador"] = {
368029,
},
["Cera de Provis"] = {
368038,
},
["Integración de Automa"] = {
368050,
},
["Contenedor de espécimen de Firim"] = {
368121,
},
["Pesterrata de Las Fauces colosal"] = {
368105,
},
["Pterrordáctilo dorado acorazado"] = {
368126,
},
["Rata de Las Fauces espectral colosal"] = {
368128,
},
["Sobrestante de Zereth"] = {
368158,
},
["Indumentaria: Ataduras de corteza de la Pesadilla del archidruida"] = {
368236,
},
["Indumentaria: Atavío de caldera durmiente"] = {
368248,
},
["Indumentaria: Huesos del cazasangre"] = {
368249,
},
["Indumentaria: Calzas de bucanero bravucón"] = {
368250,
},
["Indumentaria: Ajuar carmesí de errante"] = {
368270,
},
["Indumentaria: Ropas carmesíes de vagabundo"] = {
368272,
},
["Celemín de fruta misteriosa"] = {
368278,
},
["Indumentaria: Placa de batalla del Valarjar honorable"] = {
368301,
},
["Indumentaria: Ajuar nevado de errante"] = {
368305,
},
["Indumentaria: Ropas nevadas de vagabundo"] = {
368306,
},
["Indumentaria: Calzas de bucanero malandrín"] = {
368307,
},
["Arsenal: armamento de fuego vil de rubí"] = {
368312,
},
["Trotecitos"] = {
368314,
},
["Núcleo de Automa infectado"] = {
368316,
},
["Añadir afijo de piedra angular: Encriptada"] = {
368328,
},
["Enseñanzas de los ancianos"] = {
368389,
},
["Decantador de potencial sin explotar"] = {
368491,
},
["Módulo de hombreras del Sepulcro"] = {
368663,
},
["Módulo de pechera del Sepulcro"] = {
368664,
},
["Módulo de yelmo del Sepulcro"] = {
368665,
},
["Módulo de perneras del Sepulcro"] = {
368666,
},
["Módulo de guantes del Sepulcro"] = {
368667,
},
["Disfraz de alachirrido im-PÍO-cable"] = {
368743,
},
["Piedra de hogar a Rémol"] = {
368788,
},
["Reptadraco sinuoso"] = {
368893,
},
["Protodraco renovado"] = {
368896,
},
["Velocidraco natoviento"] = {
368899,
},
["Dracosalvaje del acantilado"] = {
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
["Invocar alasombría obsidiana"] = {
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
["Jade, el Vidente Brillante"] = {
369451,
},
["Amalgama de ira"] = {
369476,
},
["Saltapantanos cerúleo"] = {
369480,
},
["Aullasinestro"] = {
369666,
},
["Poción de experiencia"] = {
369707,
},
["Vástago ónice con joyas"] = {
369723,
374514,
},
["Red versátil"] = {
369814,
},
["Medicina ornitológica"] = {
369991,
},
["Reiniciar carrera"] = {
370007,
},
["A la caza del tesoro"] = {
370090,
370304,
},
["Combinar piezas"] = {
370098,
},
["[Prueba de Daon]Entrenamiento de duelo definitivo"] = {
370183,
},
["Lanzando paracaídas"] = {
374817,
},
["[Prueba de Daon]Piedra de entrenamiento de duelo de Bestia"] = {
370240,
},
["[Prueba de Daon]Piedra de duelo inmaculada de Elemental"] = {
370241,
},
["Abanico de Fuego"] = {
370274,
},
["Comealmas de Gladiador eterno"] = {
370346,
},
["Tributo a los Iluminados"] = {
370356,
},
["Herramientas"] = {
370384,
},
["Compañerismo"] = {
370433,
},
["Ampolla del Ojo en la Tormenta"] = {
370438,
371354,
},
["Ampolla de aire tranquilo"] = {
370453,
371204,
},
["Ampolla de preservación helada"] = {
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
["Ampolla de potenciación estática"] = {
370463,
370652,
},
["Ampolla de versatilidad tibia"] = {
370465,
371172,
},
["Ampolla aireada de destreza"] = {
370472,
371458,
393712,
393713,
},
["Ampolla humeante de sutileza"] = {
370473,
371457,
393719,
393721,
},
["Ampolla cargada de prontitud"] = {
370476,
371186,
},
["Poción de fatalidad congelada"] = {
370478,
371646,
371651,
371653,
},
["Ampolla cristalina de percepción"] = {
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
["Putrescencia embotellada"] = {
370521,
372046,
},
["Poción de enfoque congelado"] = {
370524,
371033,
},
["Poción de claridad enfriada"] = {
370525,
371149,
371151,
371152,
},
["Poción de vitalidad marchita"] = {
370528,
371039,
},
["Agente de canalización neuronal residual"] = {
370533,
371622,
},
["Suspensión delicada de esporas"] = {
370536,
371055,
},
["Poción elemental de poder definitivo"] = {
370543,
371028,
},
["Poción de maná aireada"] = {
370547,
370607,
},
["Poción elemental de poder"] = {
370551,
371024,
},
["Poción del céfiro silenciado"] = {
370556,
371125,
371133,
371134,
},
["Poción de soplos"] = {
370558,
371164,
371166,
371167,
},
["Poción de revelación fulminante"] = {
370561,
},
["Orejeras de enfoque sosegado"] = {
370568,
},
["Lanzar tarta"] = {
370616,
370937,
},
["Halcón zancudo esmeralda esquivo"] = {
370620,
},
["Poción de caldera de poder"] = {
370668,
371515,
371519,
371521,
},
["Poción de caldera de poder definitivo"] = {
370672,
},
["Caldera de los Poká"] = {
370673,
},
["Piedra de alquimista preservadora"] = {
370676,
375844,
},
["Piedra de alquimista de prontitud"] = {
370677,
375626,
},
["Indumentaria: Dedicación de Caballero de sangre"] = {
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
["Transmutar: descomposición en elementos"] = {
370714,
},
["Transmutar: orden en elementos"] = {
370715,
},
["Convergente primigenio"] = {
370717,
},
["Omnium Draconis"] = {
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
["Draconio fluídico estable"] = {
370729,
},
["Sal de linaje"] = {
370730,
},
["Aceite retuercefuego"] = {
370731,
},
["Aumento de poción agitadora"] = {
370732,
},
["Adorno de ampolla reactiva"] = {
370733,
},
["Perspicacia ilustre"] = {
370735,
},
["Inhibidor de absorción de pociones"] = {
370738,
371700,
},
["Experimentación básica con pociones"] = {
370743,
},
["Experimentación avanzada con pociones"] = {
370745,
},
["Experimentación básica con ampollas"] = {
370746,
},
["Experimentación avanzada con ampollas"] = {
370747,
},
["Planeador de costas colmillarr"] = {
370770,
},
["Pirofrío inestable"] = {
370788,
},
["Revelación fulminante"] = {
370816,
},
["Indumentaria: Atuendo de forestal oscuro"] = {
370822,
},
["Helada blanca despierta"] = {
386624,
},
["Antídoto para toxina"] = {
371045,
407187,
},
["Elixir mágico de peón mareado"] = {
371050,
},
["Disfraz de alachirrido im-PÍO-cable 2.0"] = {
371103,
},
["Marcar rastreo"] = {
1298345,
1320592,
},
["Magmamut subterráneo"] = {
371176,
},
["Fundir draconio"] = {
371224,
},
["Fundir serevita"] = {
371225,
},
["Botella de agua de mar salobre"] = {
371279,
371323,
},
["Tanque autorrecolector de excrementos de Chirridos"] = {
371300,
},
["Fijar cuerda"] = {
371303,
},
["Pinchos de armadura"] = {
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
["Juego de agujas de khaz'gorita"] = {
371368,
},
["Cuchillo de peletería de khaz'gorita"] = {
371369,
},
["Herramientas de peletería de khaz'gorita"] = {
371371,
},
["Martillo de dragón negro"] = {
371372,
},
["Caja de herramientas de herrero de khaz'gorita"] = {
371374,
},
["Llave maestra de serevita"] = {
371394,
371811,
},
["Martillo de reparación de serevita"] = {
371768,
},
["Yunquete el yunque"] = {
371403,
378738,
},
["Martillo de herrería de khaz'gorita"] = {
371412,
},
["Disfraz de arpía im-PÍO-cable de la profesora Chirridos"] = {
371470,
},
["Descifrando claves ancestrales"] = {
371525,
371574,
},
["Greñuda"] = {
371534,
},
["Preparar poción de caldera de poder definitivo"] = {
406963,
406964,
406965,
},
["Bebida sospechosamente peluda"] = {
371541,
371546,
371547,
},
["[DNT] Summon Brena's Totem"] = {
371593,
},
["Wakyn"] = {
371594,
},
["Martillo y clavo"] = {
371603,
},
["Invocar violencia violeta"] = {
371621,
},
["Invocar ranapato reservado"] = {
371636,
},
["G.U.A.Y."] = {
371637,
},
["Herramienta primigenia mejorada"] = {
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
["Invocar al Señor Almízcoles"] = {
371675,
},
["Arma primigenia equilibrada"] = {
371676,
371677,
371678,
},
["Piedra de amolar primigenia"] = {
371682,
},
["Cetro Ley"] = {
371689,
},
["Buscando en la bolsa"] = {
371831,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Preparar caldera de los Poká"] = {
371723,
371724,
371725,
},
["Venganza furiosa"] = {
371886,
},
["Invocar a Grititos"] = {
371925,
},
["Astudraco perdido en el tiempo"] = {
371930,
},
["C.H.A.C.H.I.G.U.A.Y."] = {
372084,
},
["Protodraco renovado: escamas rojas"] = {
372091,
},
["Lanzador de estrellas"] = {
372092,
},
["Saborizante alquímico"] = {
372120,
},
["Lanzar red de pesca"] = {
393734,
},
["Embate de estrella 2"] = {
372282,
},
["Cólera de la Naturaleza"] = {
423862,
},
["Estandarte de torneo"] = {
372403,
},
["Retirada rápida"] = {
372409,
},
["Haz de desestabilización temporal"] = {
372959,
373029,
},
["Lanza rubí"] = {
372533,
},
["Casco de cohete de elemento imbuido"] = {
372573,
382371,
},
["Pezfranja azur"] = {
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
["Rastreador de tótems de equipo equipado"] = {
372848,
},
["Potenciando defensor azur"] = {
373031,
},
["S.U.P.E.R.C.H.A.C.H.I.G.U.A.Y."] = {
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
["Potencial predestinado"] = {
373264,
},
["Destino predestinado"] = {
373266,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["Sigilador 54 estropeado"] = {
373351,
},
["Esencia de agua concentrada"] = {
373463,
},
["Fusionando fragmentos de llama"] = {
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
["Escurriposa domesticada"] = {
374032,
},
["Escurriposa azur"] = {
374034,
},
["Escurriposa verdeante"] = {
374048,
},
["Rayarenas legado"] = {
374071,
},
["Salamantra anciana"] = {
374090,
},
["Salamantra escamacoral"] = {
374097,
},
["Salamantra tormentera"] = {
374098,
},
["Babosa hirviente"] = {
374138,
},
["Caparazónido"] = {
374155,
},
["Caracolemental viscoso"] = {
374157,
},
["Caracol chatarrero"] = {
374162,
},
["Mamut de pesca legado"] = {
374172,
},
["Mamut musgoso"] = {
374194,
},
["Portador caminante de las llanuras"] = {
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
["Lizi, caminante espinatrueno"] = {
374247,
},
["Zancacuerno inquieto"] = {
374263,
},
["Magmamut furibundo"] = {
374275,
},
["Magmamut renovado"] = {
374278,
},
["Rubí de la reina artesanal"] = {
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
["Alexstraszita artesanal"] = {
374442,
},
["Alexstraszita de sensei"] = {
374443,
},
["Alexstraszita radiante"] = {
374444,
},
["Alexstraszita mortal"] = {
374445,
},
["Malygita radiante"] = {
374446,
},
["Malygita energizada"] = {
374447,
},
["Malygita zen"] = {
374448,
},
["Malygita tormentosa"] = {
374449,
},
["Ysmeralda artesanal"] = {
374450,
},
["Ysmeralda aguda"] = {
374453,
},
["Ysmeralda energizada"] = {
374454,
},
["Ysmeralda rápida"] = {
374455,
},
["Neltharita de sensei"] = {
374456,
},
["Neltharita aguda"] = {
374457,
},
["Neltharita zen"] = {
374458,
},
["Neltharita fracturada"] = {
374459,
},
["Nozdiorita dentada"] = {
374460,
},
["Nozdiorita enérgica"] = {
374461,
},
["Nozdiorita enjundiosa"] = {
374462,
},
["Nozdiorita firme"] = {
374463,
},
["Diamante ilimitado con inscripciones"] = {
374465,
},
["Diamante ilimitado fiero"] = {
374467,
},
["Diamante ilimitado habilidoso"] = {
374468,
},
["Probar el orbe de piedra primigenia"] = {
374469,
},
["Diamante ilimitado rutilante"] = {
374470,
},
["Engaste de medallón escalonado"] = {
374472,
},
["Cinto fulgurante"] = {
374475,
},
["Vial dracónico"] = {
374477,
},
["Lente sin marco"] = {
374478,
},
["Piedra brillante"] = {
374480,
},
["Polvo de salvadera"] = {
374483,
},
["Garra"] = {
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
["Amuleto con joyas de combatiente carmesí"] = {
374495,
},
["Sello con joyas de combatiente carmesí"] = {
374496,
},
["Sello de conocimiento titánico"] = {
374497,
},
["Reloj de arena vinculado a un anillo"] = {
374498,
376300,
},
["Reata elemental"] = {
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
["Talla roja revitalizante"] = {
374506,
376020,
},
["Estatua del heraldo de Tyr"] = {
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
["Ofrenda con joyas"] = {
374522,
},
["Prisma convergente"] = {
374525,
376088,
},
["Bifocales en negrita"] = {
374530,
},
["Lupa para mano izquierda"] = {
374531,
},
["Lente de aumento de ónice hendido"] = {
374532,
},
["Enfoque cromático"] = {
374537,
},
["Trifocales menudas"] = {
374538,
},
["Lupa de margen magnífica"] = {
374540,
},
["Lentes de aumento de alexstraszita"] = {
374542,
},
["Obsequio de la reina"] = {
374546,
},
["Visión de la Soñadora"] = {
374547,
},
["Gloria del vigilante"] = {
374548,
},
["Premio del Guardián de la Tierra"] = {
374549,
},
["Paciencia del vigía del tiempo"] = {
374550,
},
["Corazón de dragón con joyas"] = {
374551,
},
["Armonía elemental"] = {
374553,
},
["Castaña"] = {
374600,
},
["Difusor de humo"] = {
374604,
},
["Crear calco de tablilla"] = {
374629,
},
["Brincárboles perdido en el tiempo"] = {
374710,
},
["Pistacho"] = {
374734,
},
["Espíritu de la marea"] = {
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
["Osezno"] = {
374887,
},
["Bigotrión"] = {
374889,
},
["Posesión más valiosa"] = {
374893,
},
["Luvvy"] = {
374895,
},
["Enamorado"] = {
374906,
},
["Establecer mapa de piedra angular: Puerto de Hierro"] = {
374925,
},
["Establecer mapa de piedra angular: Terminal Malavía"] = {
374926,
},
["Forjatormenta"] = {
381698,
},
["Señor Trompetilla"] = {
374998,
},
["Llamafantasmal"] = {
375035,
},
["Tomo turbulento"] = {
375036,
},
["Rosalinda"] = {
375043,
},
["Bunbo"] = {
375045,
},
["Trifulcas"] = {
375047,
},
["Gafas de sol \"con bisutería\""] = {
375063,
},
["Aladeseo fénix"] = {
375084,
},
["Alacinérea"] = {
375085,
},
["Gerald"] = {
375089,
},
["Iggy"] = {
375090,
},
["Máscara resistente de combatiente carmesí"] = {
375126,
},
["Pechera resistente de combatiente carmesí"] = {
375127,
},
["Calzas resistentes de combatiente carmesí"] = {
375128,
},
["Hombreras resistentes de combatiente carmesí"] = {
375129,
},
["Guantes resistentes de combatiente carmesí"] = {
375130,
},
["Botas resistentes de combatiente carmesí"] = {
375131,
},
["Cubremuñecas resistentes de combatiente carmesí"] = {
375132,
},
["Cinturón resistente de combatiente carmesí"] = {
375133,
},
["Capucha de adamantita de combatiente carmesí"] = {
375134,
},
["Malla de anillas de adamantita de combatiente carmesí"] = {
375135,
},
["Leotardos de adamantita de combatiente carmesí"] = {
375136,
},
["Cubrehombros de adamantita de combatiente carmesí"] = {
375137,
},
["Guanteletes de adamantita de combatiente carmesí"] = {
375138,
},
["Botines de adamantita de combatiente carmesí"] = {
375139,
},
["Puños de adamantita de combatiente carmesí"] = {
375140,
},
["Faja de adamantita de combatiente carmesí"] = {
375141,
},
["Botas de expulsión babosa"] = {
375142,
},
["Borceguíes de púas tóxicas"] = {
375143,
},
["Abrigo de pelaje reconfortante aliado"] = {
375144,
},
["Cubremuñecas de espíritu anciano"] = {
375145,
},
["Creadores de bolas de nieve"] = {
375146,
},
["Cordel de chismes espirituales"] = {
375147,
},
["Caperuza de espíritu furioso"] = {
375148,
},
["Borceguíes furiosos de indemnización"] = {
375149,
},
["Apisonadoras empapadas de veneno"] = {
375150,
},
["Botines de granizo ácido"] = {
375151,
},
["Lazo de espíritu de viento"] = {
375152,
},
["Goteadores de rocío ancestral"] = {
375153,
},
["Mandiletes de jinete de escamas"] = {
375154,
},
["Botas furiosas de indulto"] = {
375155,
},
["Yelmo protector de cadenas furiosas"] = {
375156,
},
["Musleras aliadas de la khan Sansok"] = {
375157,
},
["Adornos de colmillos"] = {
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
["Pellejo furioso"] = {
375176,
},
["Escamas furiosas"] = {
375180,
},
["Mochila de flores fastuosa"] = {
375189,
},
["Mochila reforzada"] = {
375190,
},
["Gorro de desollador experto"] = {
375191,
},
["Protector rutilante"] = {
375192,
},
["Guantes antidescargas"] = {
375193,
},
["Guardapolvo magistral"] = {
375194,
},
["Delantal a prueba de llamas"] = {
375195,
},
["Sombrero de alquimista experto"] = {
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
["Salamantra rosa"] = {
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
["Mochila alada Garranegra"] = {
375298,
},
["Cría de ánade real"] = {
375312,
},
["C.U.A.C."] = {
375321,
382332,
},
["Pato veridiscente"] = {
375344,
},
["Pato perdido en el tiempo"] = {
375355,
},
["Piedra de hogar de Caminante del Tiempo"] = {
375357,
},
["Anillo de ánimo maravilloso"] = {
375369,
},
["Pezuñauxilio"] = {
375378,
},
["Botiquín"] = {
375381,
},
["Ave de nido plumanegra"] = {
375413,
},
["Plumabrillante"] = {
375448,
},
["Nadaspalda roemadera"] = {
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
["Patos"] = {
375536,
},
["Crinberilo"] = {
375553,
},
["Potrillo vorquin perdido en el tiempo"] = {
375567,
},
["Lanzar rastrillo"] = {
375570,
},
["Pallibrius"] = {
414979,
},
["Magia azul hirviente"] = {
375607,
},
["Kobaldt"] = {
375642,
},
["Spyragos"] = {
375707,
},
["Tormentilla primigenia"] = {
375713,
},
["Cebo de caballa tripaescama"] = {
375779,
},
["Cebo de piraña milmordiscos"] = {
375781,
},
["Cebo de cabezadragón temporal"] = {
375784,
},
["Cebo de pez espinoso cerúleo"] = {
375785,
},
["Lapislázuli cristalino"] = {
375845,
},
["Bote de bichos de Keshki"] = {
375855,
},
["Mapa del tesoro: Orillas del Despertar"] = {
375918,
},
["Mapa del tesoro: Thaldraszus"] = {
375920,
},
["Mapa del tesoro: Las Tierras Azures"] = {
375926,
},
["Feromonas embotelladas"] = {
375935,
},
["Sortija de nuevos comienzos"] = {
376233,
},
["Invocar a lord Albahácaton"] = {
376302,
},
["Cuerno del cazador poderoso"] = {
376438,
},
["Open Garrision Tree [DNT]"] = {
376443,
378853,
},
["Caperuza de tiempo emergente"] = {
376492,
},
["Amito del Azul"] = {
376493,
387144,
},
["Ceñidor furioso de gesticulación"] = {
376494,
},
["Ataduras furiosas de posibilidad"] = {
376495,
387307,
},
["Suelas de dragón azul"] = {
376496,
383200,
},
["Guardamuñecas aliadas de dilatación temporal"] = {
376497,
},
["Zapatillas de tejido azur"] = {
376501,
},
["Fajín de cronotela"] = {
376505,
},
["Capa de tela salvaje de combatiente carmesí"] = {
376519,
},
["Guerrera de tela salvaje de combatiente carmesí"] = {
376520,
},
["Botines de tela salvaje de combatiente carmesí"] = {
376521,
},
["Guantes de tela salvaje de combatiente carmesí"] = {
376522,
},
["Caperuza de tela salvaje de combatiente carmesí"] = {
376523,
},
["Leotardos de tela salvaje de combatiente carmesí"] = {
376524,
},
["Hombreras de tela salvaje de combatiente carmesí"] = {
376525,
},
["Fajín de tela salvaje de combatiente carmesí"] = {
376526,
},
["Braciles de tela salvaje de combatiente carmesí"] = {
376527,
},
["Mochila de expedición de tejido azur"] = {
376529,
},
["Estandarte de herbología de expedicionario"] = {
376531,
387218,
387255,
387257,
},
["Estandarte de geología de expedicionario"] = {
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
["Hilo de bordado fulgurante"] = {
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
["Envolturas de empuñadura broncíneas"] = {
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
["Rollo de tela salvaje furiosa"] = {
376559,
},
["Bolsa de componentes de cronotela"] = {
376561,
},
["Manipular cortadores de tela de draconio"] = {
376563,
},
["Manipular los cortadores de tela de khaz'gorita"] = {
376564,
},
["Patito de peluche relleno"] = {
376565,
},
["Paño mortuorio melancólico"] = {
376566,
383503,
},
["Cojín de viaje en el tiempo"] = {
376567,
387288,
},
["Cojín frío"] = {
376568,
387381,
},
["Tienda de expedición de la Expedición Dragontina"] = {
376570,
},
["Diamante ilimitado de expansión"] = {
376582,
},
["Arcanobomba"] = {
376600,
},
["Guardabrazos de draconio de combatiente carmesí"] = {
376617,
},
["Coraza de draconio de combatiente carmesí"] = {
376618,
},
["Guanteletes de draconio de combatiente carmesí"] = {
376619,
},
["Grebas de draconio de combatiente carmesí"] = {
376620,
},
["Yelmo de draconio de combatiente carmesí"] = {
376621,
},
["Espaldares de draconio de combatiente carmesí"] = {
376622,
},
["Escarpes de draconio de combatiente carmesí"] = {
376623,
},
["Guardarrenes de draconio de combatiente carmesí"] = {
376624,
},
["Manzana ácida"] = {
376662,
},
["Percha de ohuna"] = {
376664,
},
["Escudo de magma"] = {
379420,
},
["Colmillo de colores de Ekrazathal"] = {
376801,
},
["Coraje líquido"] = {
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
["Aplicar refuerzo para armadura reforzada"] = {
376839,
376843,
376849,
},
["Esparcir tierra"] = {
376868,
},
["Otto"] = {
376873,
},
["Nutrión explorador marrón"] = {
376875,
},
["Prisión de almas elementales"] = {
376878,
},
["Nutrión de comerciante de marfil"] = {
376879,
},
["Nutrión explorador amarillo"] = {
376880,
},
["Nutrión de vanguardia legado"] = {
376898,
},
["Nutrión de guerra marrón"] = {
376910,
},
["Transporte nutrión sobrenatural"] = {
376912,
},
["Nutrión de guerra amarillo"] = {
376913,
},
["Bola de nieve mágica"] = {
393620,
},
["Lanzar elemental de agua embotellado"] = {
376948,
},
["Activar mapa: Fronda de la Cúspide"] = {
376949,
},
["Draco del gladiador carmesí"] = {
377071,
},
["Presteza de zancudo del horizonte"] = {
393762,
},
["Despegue de dragón"] = {
377178,
421948,
},
["Respiro restaurado"] = {
377229,
},
["Prototipo de armazón de barda regia"] = {
377280,
},
["Prototipo de armazón de barda de expedicionario"] = {
377281,
},
["Notas de armero Nokhud"] = {
377327,
},
["Osezno garranieve"] = {
377361,
},
["Tortuga muerdebichos"] = {
377392,
},
["Cangrejo zafiro"] = {
377407,
},
["Muerdeserpientes con rayas"] = {
377417,
},
["Saltarín rosado"] = {
377423,
},
["Decoración de llama"] = {
377449,
394393,
},
["Globohelado conjurado"] = {
377450,
396391,
},
["Icono de Encarnación susurrante"] = {
377452,
},
["Favor de la Devoradora de Tormentas"] = {
377453,
382092,
},
["Rubí resonante"] = {
377454,
},
["Sangrehielo frenamuerte"] = {
377455,
},
["Senda de corrientes controladas"] = {
377456,
},
["Tótem multiusos del maestro"] = {
377457,
},
["Promesa de la vigilante de linaje"] = {
377462,
382280,
},
["Penarígneo demente"] = {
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
["Aro de la suerte extremadamente lujoso"] = {
377638,
},
["Colocar trampa para patos"] = {
377679,
},
["Mina reptadora reciclada"] = {
377690,
},
["Construir trampa"] = {
377752,
},
["Compresión temporal"] = {
377781,
},
["Alimentado con forraje salvaje"] = {
377869,
},
["Figurilla Kalu'ak"] = {
377804,
377823,
378091,
378092,
},
["Congelar lava"] = {
377892,
},
["Puntero de Gulchak"] = {
377953,
},
["Gafas de lentes partidas"] = {
377960,
},
["Gancho Arcano"] = {
378061,
},
["Chocolate de bolsillo"] = {
378093,
},
["Alentados para la victoria"] = {
378134,
},
["Mochila cohete robada"] = {
378171,
},
["Intoxicado"] = {
378758,
},
["Ayuda de espíritu anciano"] = {
378225,
},
["Tenacidad de Basran"] = {
378233,
398064,
},
["Vuelve a intentarlo"] = {
378452,
},
["Chocolate pegajoso"] = {
378302,
},
["Inspiración salvaje"] = {
378315,
},
["Putrefacción invocada por tomos"] = {
378391,
},
["Favor de rompemundos"] = {
378461,
},
["Descarga titánica"] = {
378733,
},
["Domar protodraco"] = {
378778,
},
["Cerveza dracónica añeja"] = {
379076,
},
["Espinas prósperas"] = {
379396,
379422,
},
["Pulverizando"] = {
379492,
},
["Veneno pujante"] = {
379985,
380148,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Piedraforja de hombros de la cámara"] = {
380183,
},
["Piedraforja de pechera de la cámara"] = {
380184,
},
["Piedraforja de manos de la cámara"] = {
380185,
},
["Piedraforja de piernas de la cámara"] = {
380186,
},
["Piedraforja de yelmo de la cámara"] = {
380187,
},
["Escalofrío profundo"] = {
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
["Ampolla aireada de manos rápidas"] = {
381264,
381270,
393689,
393692,
},
["Garra doblada de Segamuerte"] = {
381274,
},
["Tambores de pellejo feral"] = {
381301,
},
["Aguas de las cascadas"] = {
381304,
},
["Dominar energía"] = {
381319,
},
["Sales de roca en grano"] = {
381363,
},
["Surtido de especias exóticas"] = {
381364,
},
["Patata asada dos veces"] = {
381365,
},
["Queso y galletitas"] = {
381367,
},
["Rondalla de caballa"] = {
381368,
},
["Probablemente proteína"] = {
381369,
},
["Sopa de almejas agridulce"] = {
381370,
},
["Desayuno de los campeones dracónicos"] = {
381371,
},
["Ensalada de acompañamiento"] = {
381373,
},
["Cuchillo de cortar extremadamente afilado"] = {
381375,
},
["Cono de granizado"] = {
381376,
382729,
},
["Magdalena grasienta"] = {
381377,
382761,
},
["Tarta de celebración"] = {
381378,
382880,
},
["Golosina de prole sabrosa"] = {
381380,
382909,
},
["Agua cítrica"] = {
381381,
},
["Babas de dragón deliciosas"] = {
381382,
},
["Té tripabatida"] = {
381383,
},
["Filetes de cornisapo requemados"] = {
381385,
},
["Revuelto de huevos de basilisco"] = {
381386,
},
["Kebab de mamut a las tres especias"] = {
381388,
},
["Seguramente saludable"] = {
381389,
},
["Muerte oportuna"] = {
381391,
},
["Filete de colmillos"] = {
381392,
},
["Sorpresa de polilla marina"] = {
381393,
},
["Pastel de pescado a la sal"] = {
381395,
},
["Palitos de pescado peleón"] = {
381396,
},
["Bandeja de marisco aromático"] = {
381397,
},
["Mezcla de marisco abrasado"] = {
381398,
},
["La venganza se sirve fría"] = {
381399,
},
["Cortalenguas milespinas"] = {
381400,
},
["Gran mar cerúleo"] = {
381402,
},
["Costilla de brúfalo estofada"] = {
381403,
},
["Pícnic de ribera"] = {
381404,
},
["Delicia de pato asado"] = {
381407,
},
["Carne picada a la sal"] = {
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
["Tesoro de manjares dracónicos"] = {
381420,
},
["Fragmento de lanza en erupción"] = {
381471,
381484,
},
["Telix el Cuernotormenta"] = {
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
["Sombrero chulo"] = {
381716,
},
["Piedra del protector ancestral"] = {
381734,
},
["Crías capturadas"] = {
381736,
},
["Botín de Neltharus"] = {
381766,
381768,
},
["Prototipo de barda regia terminado"] = {
381848,
},
["Prototipo de barda de expedicionario terminado"] = {
381849,
},
["Murgafas"] = {
381856,
},
["Pérdida de inhibición"] = {
381879,
},
["Dispensador de galletas"] = {
381902,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Inhalador de almas de zapacelerador"] = {
381924,
387246,
},
["Niebla de plaga"] = {
392625,
},
["Vaina de vida rebosante"] = {
382108,
},
["Ídolo de descomposición pura"] = {
388603,
},
["Bengala gnoll de frenesí"] = {
382119,
},
["Diamante frenamuerte"] = {
382132,
},
["Cebo de criaturas esquivas"] = {
382134,
},
["Cuerno de banda del hogar"] = {
382139,
387777,
},
["Colección inferno"] = {
382147,
},
["Llamar a alimaña agradecida"] = {
382159,
},
["Vigilancia de cuidador"] = {
382161,
},
["Arcanocristalizado"] = {
382307,
},
["Alargamangas con diseño excepcional"] = {
382317,
},
["Guardamuñecas excesivamente complejos"] = {
382318,
},
["Puños complicados"] = {
382319,
},
["Protectores de muñeca complejos"] = {
382320,
},
["La Vieja Humeante"] = {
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
["Modificación: aliento de Neltharion"] = {
382324,
},
["Engranaje de proyectil de propulsión"] = {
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
["Pescapeces de khaz'gorita"] = {
382329,
},
["Bote de combustión de criaturas"] = {
382330,
386690,
386835,
386837,
},
["T.R.A.M.P.A.T.O."] = {
382331,
386279,
},
["Granada de distorsión pegajosa"] = {
382333,
384534,
384607,
384608,
},
["Modificación: torreta de alarma"] = {
382334,
},
["Petardo del Vuelo Verde"] = {
382335,
383731,
},
["S.O.S."] = {
382336,
},
["Banco de trabajo de manitas portátil"] = {
382337,
384908,
},
["Banco de laboratorio de alquimista portátil"] = {
382338,
384907,
},
["Bolsa para menas ricaciénaga sin fondo"] = {
382339,
},
["Cortadores de tela de khaz'gorita con resorte"] = {
382340,
},
["Casco de excavación de khaz'gorita"] = {
382341,
},
["Cepos de khaz'gorita de lapidario"] = {
382342,
},
["Desplazador gravitacional"] = {
382343,
384495,
384515,
384518,
},
["Modificación: circuitería conectada a tierra"] = {
382344,
},
["Cables sujetos de cualquiera manera"] = {
382346,
},
["Revolucionador sobrecargado"] = {
382348,
},
["Unidad de prevención de fallos críticos"] = {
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
["Botón Y.O.G.A.N.O. MK 10"] = {
382353,
384068,
},
["Cajón sospechoso que hace tictac"] = {
382354,
},
["Bote de combustión de criaturas para tontos"] = {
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
["Modificación: supercolisionatrón"] = {
382359,
},
["Engranaje afiladísimo"] = {
382361,
},
["Equipo que hace tic tac rápidamente"] = {
382362,
},
["Equipo meticulosamente ajustado"] = {
382363,
},
["Talla única"] = {
382364,
},
["Cohetes totalmente seguros"] = {
382365,
386243,
386245,
386246,
},
["Montón de agujas interminable"] = {
382366,
386252,
386254,
386255,
},
["Generador de agujeros de vermis: Islas Dragón"] = {
382367,
},
["Emisor de precipitaciones centralizadas"] = {
382368,
},
["Emulador ambiental"] = {
382369,
},
["Gafas de broma"] = {
382370,
384585,
},
["Ópticas de calidad garantizada"] = {
382383,
},
["Magnificadores de hitos"] = {
382384,
},
["Visor de tirador certero"] = {
382385,
},
["Gafas estabilizadas de centinela"] = {
382386,
},
["P.U.M. x2"] = {
382387,
},
["Lentes oculares ligeras"] = {
382388,
},
["Proyectores de visión periférica"] = {
382389,
},
["Visores salvajes oscilantes"] = {
382390,
},
["Prismáticos listos para la batalla"] = {
382391,
},
["Casco de excavación de draconio"] = {
382392,
},
["Bolsa para menas costrapétrea sin fondo"] = {
382393,
},
["Pescapeces de draconio"] = {
382394,
},
["Cepos de draconio de lapidario"] = {
382395,
},
["Cortadores de tela de draconio con resorte"] = {
382396,
},
["Churumbele envuelto en draconio"] = {
382397,
},
["Amplificador de ondas cerebrales de draconio"] = {
382398,
},
["Churumbele envuelto en khaz'gorita"] = {
382399,
},
["Amplificador de ondas cerebrales de khaz'gorita"] = {
382400,
},
["Modificación: desplazador interplanar"] = {
382401,
},
["Caleidoscopio giroscópico"] = {
382402,
},
["Petardo del Vuelo Azul"] = {
382403,
383728,
},
["Petardo del Vuelo Rojo"] = {
382404,
383730,
},
["Pistobotas dracónicas"] = {
382405,
},
["Silenciador neural Mk III"] = {
382407,
384129,
},
["Recalibrador atómico"] = {
382408,
384911,
},
["Escalofrío despierto"] = {
382414,
},
["Danza refrescante"] = {
382415,
384615,
},
["Gran banquete de los Kalu'ak"] = {
382427,
},
["Tarro de baba sobrante"] = {
382452,
},
["Inferno al rojo vivo"] = {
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
["Energía de frutadragón"] = {
392721,
},
["Cría de red trémula"] = {
382811,
},
["Portabarajas de escamas bronce"] = {
382913,
},
["Colección de la Luna Negra: Inferno"] = {
382957,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Almeja espinosa blandas"] = {
383026,
},
["Sobre de mejora de la Luna Negra"] = {
383058,
},
["Prepara un tesoro de manjares dracónicos en crecimiento"] = {
383063,
},
["Durmiendo con Patito"] = {
383065,
},
["Otorgar facultades de la fila"] = {
383077,
},
["Olla de cocina Maruuk"] = {
383081,
},
["Cebo de polilla marina con alerón"] = {
383093,
},
["Cebo de dorado islaaleta"] = {
383095,
},
["Amplificador Arcano azur"] = {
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
["Bote colmillarr"] = {
383268,
},
["Caja de la colección de la Luna Negra: Inferno"] = {
383325,
},
["Portabarajas de escamas de ascuas"] = {
383333,
},
["Portabarajas escamazur"] = {
383336,
},
["Portabarajas de escamas azabache"] = {
383337,
},
["Portabarajas de escamas ancianas"] = {
383339,
},
["Encogedor de Bogthwottle"] = {
383416,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Trufa salvaje"] = {
392749,
},
["Lote de cartas: Islas Dragón"] = {
383512,
},
["Tratado dracónico de herboristería"] = {
383515,
},
["Tratado dracónico de minería"] = {
383516,
},
["Tratado dracónico de herrería"] = {
383517,
},
["Tratado dracónico de peletería"] = {
383519,
},
["Tratado dracónico de sastrería"] = {
383520,
},
["Tratado dracónico de alquimia"] = {
383522,
},
["Tratado dracónico de encantamiento"] = {
383523,
},
["Tratado dracónico de joyería"] = {
383524,
},
["Runa chirriante"] = {
383525,
385330,
396147,
396148,
},
["Runa zumbadora"] = {
383527,
385325,
385326,
385327,
},
["Runa aulladora"] = {
383529,
385575,
385576,
385577,
},
["Pino retorcido con runas"] = {
383530,
},
["Runa enfriada"] = {
383531,
},
["Sigilo escamazur"] = {
383533,
},
["Sigilo de escamas ancianas"] = {
383534,
},
["Sigilo de escamas de ascuas"] = {
383535,
},
["Sigilo de escamas bronce"] = {
383536,
},
["Sigilo de escamas azabache"] = {
383538,
},
["Compendio básico del expedicionario"] = {
383539,
},
["Códice crepitante de las islas"] = {
383540,
},
["Pilar iluminador de las islas"] = {
383541,
},
["Pilar cinético de las islas"] = {
383542,
},
["Báculo de pino retorcido de sobrestante"] = {
383543,
},
["Báculo de pino retorcido de pionero"] = {
383544,
},
["Báculo de expedicionario curtido"] = {
383545,
},
["Runa vantus: Cámara de las Encarnaciones"] = {
383546,
384154,
384248,
384306,
},
["Pluma atada de escriba"] = {
383547,
},
["Pluma resplandeciente de escriba"] = {
383548,
},
["Vara de mezclado resistente de alquimista"] = {
383549,
},
["Vara de mezclado brillante de alquimista"] = {
383550,
},
["Rodillo liso de chef"] = {
383551,
},
["Rodillo espléndido de chef"] = {
383552,
},
["Misiva dracónica de la aurora"] = {
383554,
},
["Misiva dracónica de la llama febril"] = {
383555,
},
["Misiva dracónica del fuegolátigo"] = {
383556,
},
["Misiva dracónica del armonioso"] = {
383560,
},
["Misiva dracónica del incomparable"] = {
383561,
},
["Misiva dracónica de la navaja"] = {
383562,
},
["Fortuna llameante"] = {
383563,
},
["Pergamino de ilusión: Misil de magma"] = {
383565,
},
["Pergamino de ilusión: Torrente acuático"] = {
383567,
},
["Pergamino de ilusión: Brisa giratoria"] = {
383569,
},
["Pergamino de ilusión: Ráfaga Arcana"] = {
383570,
},
["Pergamino de ilusión: Viento escalofriante"] = {
383571,
},
["Pergamino de ilusión: Escudo contra hechizos"] = {
383572,
},
["Pergamino de ilusión: Orbe de las Sombras"] = {
383573,
},
["Dracosalvaje del acantilado: cabeza cónica"] = {
383574,
},
["Dracosalvaje del acantilado: pelo rojo"] = {
383575,
},
["Dracosalvaje del acantilado: cuernos de cabeza triples"] = {
383576,
},
["Draco de las Tierras Altas: pelo negro"] = {
383577,
},
["Draco de las Tierras Altas: cabeza con espinas"] = {
383578,
},
["Draco de las Tierras Altas: cuello con espinas"] = {
383579,
},
["Protodraco renovado: patrón de depredador"] = {
383580,
},
["Protodraco renovado: cuernos bovinos"] = {
383581,
},
["Protodraco renovado: cresta con espinas"] = {
383582,
},
["Velocidraco natoviento: pelaje negro"] = {
383583,
},
["Velocidraco natoviento: cabeza con espinas"] = {
383584,
},
["Velocidraco natoviento: patrón de impulso del viento"] = {
383585,
},
["Protodraco renovado: armadura plateada y azul"] = {
383586,
},
["Protodraco renovado: armadura de acero y amarilla"] = {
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
["Contrato: Consorcio de Artesanía"] = {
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
["ARRANCAR ESPINAZO"] = {
383611,
},
["Caballete de artista"] = {
384131,
},
["Botella de vientos en espiral"] = {
383751,
},
["Tratado dracónico de inscripción"] = {
383759,
},
["Llama de vida desatada"] = {
383761,
},
["Caja de la colección de la Luna Negra: Helada blanca"] = {
383767,
},
["Caja de la colección de la Luna Negra: Danza"] = {
383770,
},
["Caja de la colección de la Luna Negra: Vigía"] = {
383772,
},
["Puzle de Algeth'ar"] = {
383781,
},
["Tinta llameante"] = {
383786,
},
["Tinta floreciente"] = {
383787,
},
["Tinta serena"] = {
383788,
},
["Parapente de escamas de viento"] = {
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
["Caparazón de vástago rubí"] = {
383812,
389843,
},
["Prisma de paisaje onírico"] = {
383815,
},
["Brújula de Matagolpe"] = {
383817,
},
["Tratado dracónico de ingeniería"] = {
383844,
},
["Plumira furioso"] = {
383920,
},
["Vinculado al fuego y la llama"] = {
383926,
},
["Antorcha de hierro de caminante"] = {
383929,
},
["Globo de hielo dentado"] = {
383931,
388931,
433824,
},
["Corazón palpitante del agua"] = {
383934,
432692,
},
["Poder desmoronado"] = {
383941,
},
["Equipamiento de los juegos dracónicos"] = {
383950,
},
["Chiles zandali crudos"] = {
384009,
},
["Supercolisionatrón"] = {
384044,
454749,
},
["Desplazador interplanar"] = {
384081,
454748,
},
["Torreta de alarma"] = {
384098,
454747,
},
["Calibradores del cartógrafo"] = {
384112,
},
["Tajatormentas"] = {
384113,
},
["Doble ataque"] = {
384157,
},
["Aliento de las llanuras"] = {
384163,
},
["Punta de flecha de cazadora Shikaar"] = {
384191,
},
["Pesar esmeralda"] = {
384270,
},
["Petardo del Vuelo Negro"] = {
384310,
384313,
},
["Petardo del Vuelo Bronce"] = {
384311,
384314,
},
["Fusibles de seguridad de modificación"] = {
384338,
},
["Acumulación estática"] = {
391612,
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
["Casquillo de condensador con resorte"] = {
384489,
384491,
},
["Bendición del vigía"] = {
384532,
},
["Trompeta de Taivan"] = {
384539,
},
["Ráfagas mortíferas"] = {
384580,
},
["Sangre de la guardia del khan"] = {
384594,
},
["Estatua de dragón ornamentada"] = {
384614,
},
["Consumir vainas"] = {
384636,
},
["Ascuas abrasadoras de Kyrakka"] = {
384649,
},
["Escama duradera de Granyth"] = {
384661,
433000,
434064,
},
["Escudo contra hechizos ilusorios"] = {
384710,
},
["Pergamino de hechizo ilusorio: Misil de magma"] = {
384711,
},
["Lanzar hierba gatera"] = {
384825,
},
["Bolsa del Relicario sin fondo"] = {
384849,
},
["Pergamino de ilusión: Talismán de amor"] = {
384869,
},
["Almohada blanda púrpura"] = {
384870,
},
["Almohada fina del Relicario"] = {
384871,
},
["Almohada triangular pequeña"] = {
384872,
},
["Marmoni gris"] = {
384874,
},
["Estandarte de la Liga de Expedicionarios"] = {
384875,
},
["Estandarte del Relicario"] = {
384876,
},
["Indumentaria: armadura de tela de expedicionario renombrado"] = {
384877,
},
["Indumentaria: armadura de cuero de expedicionario renombrado"] = {
384878,
},
["Indumentaria: armadura de malla de expedicionario renombrado"] = {
384879,
},
["Indumentaria: armadura de placas de expedicionario renombrado"] = {
384880,
},
["Pagaré"] = {
384890,
},
["Desfibriladores convincentemente realistas"] = {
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
["Llenando el vial"] = {
385010,
},
["Formación en campamento"] = {
385071,
},
["Invocar emulador ambiental"] = {
385085,
},
["Vorquin majestuoso acorazado"] = {
385115,
},
["Vorquin zancador Ley acorazado"] = {
385131,
},
["Vorquin presto acorazado"] = {
385134,
},
["Avistador ohuna legado"] = {
385260,
},
["Ohuna Alaocaso"] = {
385262,
},
["Prole de Zenet"] = {
385266,
},
["Trineo mágico"] = {
385297,
},
["Sitio para el postre"] = {
385336,
},
["Correctores vitales arcoluz"] = {
385404,
},
["Frenesí del aniquilador"] = {
385420,
},
["Crear mapa: Llanuras de Ohn'ahra"] = {
385500,
},
["Aliento de Neltharion"] = {
385520,
},
["Pergamino de hechizo ilusorio: Viento escalofriante"] = {
385584,
},
["Pergamino de hechizo ilusorio: Ráfaga Arcana"] = {
385585,
},
["Disparar bengala de señalización"] = {
385602,
},
["Pergamino de hechizo ilusorio: Brisa giratoria"] = {
385615,
},
["Crear mapa: Thaldraszus"] = {
385708,
386308,
386311,
},
["Garra del cielo temperamental"] = {
385738,
},
["Crear mapa: Orillas del Despertar"] = {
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
["Aplicar engranaje de proyectil de propulsión"] = {
385772,
385773,
},
["Invocar emisor de precipitaciones centralizadas"] = {
385792,
},
["Arco de caza"] = {
385804,
},
["Invocar a S.A.L.V.A.D.O.R."] = {
385809,
385968,
385969,
},
["Pergamino de hechizo ilusorio: Talismán de amor"] = {
385822,
},
["Pergamino de hechizo ilusorio: Orbe de las Sombras"] = {
385823,
},
["Garfa perforatiempo"] = {
385884,
},
["Corazón fracturado de Umbracráneo"] = {
385902,
432699,
},
["Escoltando al pato de la suerte"] = {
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
["Ídolo de pezuñas pisoteadoras"] = {
386175,
},
["Moler para crear incienso"] = {
386212,
},
["Trozos de pescado salado"] = {
386267,
},
["Crear mapa: Las Tierras Azures"] = {
386300,
386303,
386307,
},
["Bendición de Merithra"] = {
394704,
},
["Cachivache"] = {
386356,
},
["Generar agujero de vermis"] = {
386379,
},
["Pescado picante"] = {
386413,
},
["Surtido de algas"] = {
386414,
},
["Trozo de sebo"] = {
386415,
},
["Famoso té de Nappa"] = {
386416,
},
["Leche de orca muy caliente"] = {
386417,
},
["Boqueronios"] = {
386418,
},
["Hueso de leviatán diminuto"] = {
386419,
},
["Protovermis Razaescarcha"] = {
386452,
},
["Baraja del destino"] = {
386497,
},
["Pato maestro mecánico"] = {
386508,
},
["Orquestrión de pato maestro"] = {
386522,
},
["Fractalizador de materia predestinado"] = {
386528,
},
["Proc de báculo de expedicionario curtido"] = {
386572,
},
["Loche"] = {
386575,
},
["Amuleto de plumas de ceniza"] = {
386599,
},
["Pergamino de hechizo ilusorio: Torrente acuático"] = {
386638,
},
["Modificación: amplificador de polaridad"] = {
386667,
},
["Granada de grasa para tontos"] = {
386670,
387903,
392614,
392615,
},
["Equipamiento de los juegos dragónicos"] = {
386692,
},
["Puntas de acero de penitente"] = {
388400,
},
["Vista de alma fracturada"] = {
388403,
},
["Presa de la reina condenada"] = {
388408,
},
["Título de miembro de rompemundos"] = {
386848,
},
["Chupamaná"] = {
386886,
},
["Pez escorpión lomohielo"] = {
386888,
},
["Grungle"] = {
386889,
},
["Pez garrote"] = {
386890,
},
["Blénido lakkamuk"] = {
386891,
},
["Vacía la caja"] = {
386906,
},
["Chip"] = {
386985,
},
["Bolsa de ciclón furioso"] = {
387068,
},
["Atún hieloaleta podrido"] = {
387136,
},
["Cronotela tejida"] = {
393818,
},
["Rinoceronte blindado de pedrisca"] = {
387231,
},
["Carroñero de tela dracónica de las Islas Dragón"] = {
387313,
},
["Colocar tienda de mercado"] = {
398329,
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
["Vestimentas de tejido azur"] = {
393768,
},
["Indumentaria: Vestimenta de Valdrakken carmesí"] = {
388075,
},
["Indumentaria: Vestimenta de Valdrakken azur"] = {
388076,
},
["Indumentaria: Vestimenta de Valdrakken negra"] = {
388077,
},
["Indumentaria: Vestimenta de Valdrakken verde"] = {
388079,
},
["Indumentaria: Vestimenta de Valdrakken bronce"] = {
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
["Arbusto de encubrimiento"] = {
388214,
},
["Muñeco de entrenamiento colmillarr"] = {
388229,
},
["Indumentaria: Armadura de cuero de comerciante colmillarr"] = {
388257,
},
["Olla de sopa colmillarr para viajes"] = {
388258,
},
["Disparate de pescador"] = {
388259,
},
["Cabeza de pescado gomosa"] = {
388261,
},
["Puf cubierto de azul"] = {
388262,
},
["Herramientas de peritaje de segunda mano"] = {
388267,
},
["Escurrinsecto negro"] = {
388268,
},
["Brújula de buscarrutas"] = {
388275,
},
["Pala de expedición resistente"] = {
388279,
},
["Caja de yesca"] = {
388319,
},
["Antorcha lanzallamas"] = {
388465,
},
["Astilla degenerativa de Bocaárbol"] = {
395175,
},
["Tomo de poder inestable"] = {
388559,
391290,
432777,
},
["Lanzar \"golosina\" enigmática"] = {
388590,
},
["Mezclando \"golosina\" enigmática"] = {
388591,
},
["Atún hieloaleta escarchado"] = {
388640,
},
["Mrgrglhjorn superior"] = {
396963,
},
["Piedra cantarina en miniatura"] = {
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
["Pliego de golpe crítico"] = {
388930,
},
["Cuerno eterno de inmersión en lava"] = {
388966,
},
["Kill Credit: Stone With Hole [DND]"] = {
389026,
},
["Kill Credit: Strong Sea Kelp [DND]"] = {
389027,
},
["Suerte del principiante"] = {
389051,
},
["Una colección de yoes"] = {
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
["Pliego de celeridad"] = {
389135,
},
["Pliego de maestría"] = {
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
["Pliego de versatilidad"] = {
389151,
},
["Crear equipo de batalla Nokhud"] = {
389162,
397802,
397803,
},
["Marcial Nokhud"] = {
389168,
},
["Capucha de soplafuegos"] = {
389171,
},
["Esencia llameante"] = {
389175,
},
["Cristales górloc"] = {
389199,
},
["Pigmento de campana blanca"] = {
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
["Pliego de evasión"] = {
389297,
389397,
},
["Pliego de parasitar"] = {
389298,
389398,
},
["Pliego de velocidad"] = {
389300,
389400,
},
["Devoción de evasión"] = {
389301,
},
["Recuerdo de Nulltheria"] = {
389302,
},
["Devoción de parasitar"] = {
389303,
},
["Devoción de velocidad"] = {
389304,
},
["Eco del Inferno"] = {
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
["Parasitar regenerador"] = {
389404,
},
["Velocidad confinada"] = {
389405,
},
["Estadísticas del despertar"] = {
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
["Ohuna compañero"] = {
389429,
},
["Crear chispa de ingenio"] = {
391331,
},
["Armonizando el núcleo de energía"] = {
389437,
},
["Brisa de correllanuras"] = {
389479,
},
["Tranquilidad del jinete"] = {
389480,
},
["Marga del vigía"] = {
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
["Bakar compañero"] = {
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
["Sutileza dracónica"] = {
389513,
},
["Inventiva dracónica"] = {
389519,
},
["Percepción dracónica"] = {
389525,
},
["Ingenio dracónico"] = {
389530,
},
["Pliego ardiente"] = {
389537,
},
["Pliego terráneo"] = {
389540,
},
["Pliego sófico"] = {
389542,
},
["Pliego congelado"] = {
389543,
},
["Pliego del viento"] = {
389546,
},
["Devoción ardiente"] = {
389547,
},
["Devoción terránea"] = {
389549,
},
["Devoción sófica"] = {
389550,
},
["Devoción congelada"] = {
389551,
},
["Devoción del viento"] = {
389558,
},
["Relajado"] = {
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
["Amalgama sófica"] = {
389801,
},
["Poder primigenio"] = {
389987,
},
["+4 p. en herrería"] = {
390067,
},
["Cetro del espectáculo: Fuego"] = {
390124,
},
["Cetro del espectáculo: Escarcha"] = {
390235,
},
["Entrenamiento de águila"] = {
390240,
},
["Descansando con tu águila"] = {
390282,
},
["Compañero airoso"] = {
390363,
},
["Artefacto titánico restaurado"] = {
390420,
},
["Pelambre muy cómoda"] = {
390444,
},
["Montón de pelambres muy cómodas"] = {
390453,
},
["Portador de torrentes"] = {
390458,
},
["Néctar de panthis"] = {
390466,
},
["Cabeza de topetín aceitoso"] = {
390467,
},
["Semillas de inferno"] = {
390468,
},
["Piedra ritual de monarca"] = {
390643,
390764,
},
["Tallo carnoso"] = {
390703,
},
["Semilla de hidrovida"] = {
390704,
},
["Misiva dracónica de inventiva"] = {
390847,
},
["Misiva dracónica de ingenio"] = {
390848,
},
["Misiva dracónica de multifabricación"] = {
390849,
},
["Misiva dracónica de velocidad de fabricación"] = {
390850,
},
["Misiva dracónica de sutileza"] = {
390851,
},
["Misiva dracónica de percepción"] = {
390852,
},
["Misiva dracónica de destreza"] = {
390853,
},
["Abriendo bolsa"] = {
390875,
},
["Lanzar ramo"] = {
390907,
427700,
},
["Invocación primigenia"] = {
390975,
391075,
391076,
391122,
},
["Arcana ligeramente estabilizada"] = {
391023,
},
["Piedra de hogar de sabio del viento Ohn'ir"] = {
391042,
},
["Feliz megafiesta colmillarr"] = {
391048,
},
["Nidada de huevos obsidiana"] = {
391148,
},
["Garra de perforación temporal"] = {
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
["Buche enorme de Algeti"] = {
391525,
},
["Costillar al carbón"] = {
391589,
},
["Cerveza negra carbonizada"] = {
391590,
},
["Té de hojaplata con limón"] = {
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
["Brocheta de flores del Espolón"] = {
391615,
},
["Ensalada onírica druídica"] = {
391618,
},
["Ponche de frutadragón"] = {
391619,
},
["Langosta azsuniana pochada"] = {
391620,
},
["Nube de veneno antigua"] = {
391621,
},
["Vino de arco añejo poco común"] = {
391624,
},
["Siluro del capitán caramelizado"] = {
391626,
},
["Cóctel de gambas mantis"] = {
391628,
},
["Leche de cabra de Venrik"] = {
391635,
},
["Esencia de la sombra de Solethus"] = {
391637,
},
["Fideos de niebla marina abrasados"] = {
391641,
},
["Rollitos de emperador fritos"] = {
391643,
},
["Pimientos rellenos de roquefort"] = {
391645,
},
["Pastel de poma picante"] = {
391653,
},
["Delicia de panacota de bayas de cuervo"] = {
391657,
},
["Bebedizo favorito de Moira"] = {
391664,
},
["Brújula encantada"] = {
391679,
},
["Crear infusión primigenia"] = {
391682,
},
["Tabla de quesos fina de Talador"] = {
391693,
},
["Pétalos de ritherem"] = {
391747,
},
["Pinchos de cardozarpa"] = {
391748,
},
["Regalo de la arboleda"] = {
391749,
},
["Hojas de terata"] = {
391750,
},
["Bulbos de fluvicampana"] = {
391751,
},
["Pétalos de denticolmillo"] = {
391752,
},
["Bayas invernales"] = {
391753,
},
["Champiñublo"] = {
391754,
},
["Orbe Ley"] = {
391756,
},
["Fibras de flor de algodoncillo"] = {
391758,
},
["Bayas de cuppressa"] = {
391759,
},
["Extracto de orquídea titánica"] = {
391763,
},
["Extracto de orquídea titánica magenta"] = {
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
["Cetro del espectáculo: Aire"] = {
393356,
},
["Cetro del espectáculo: Tierra"] = {
393370,
},
["Cetro del espectáculo: Orden"] = {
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
["Velocidraco natoviento: armadura plateada y azul"] = {
391832,
},
["Draco de las Tierras Altas: armadura plateada y azul"] = {
391834,
},
["Dracosalvaje del acantilado: armadura plateada y azul"] = {
391836,
},
["Draco de las Tierras Altas: armadura de acero y amarilla"] = {
391845,
},
["Dracosalvaje del acantilado: armadura de acero y amarilla"] = {
391846,
},
["Velocidraco natoviento: armadura de acero y naranja"] = {
391848,
},
["Flor mágica de hada"] = {
391949,
},
["Lanzar trampa de agua"] = {
392244,
},
["Colgante de custodia célebre de Chisparaz"] = {
391968,
},
["Cuerno mellado de Indomable"] = {
392008,
},
["Célula Arcana inestable"] = {
392090,
},
["Anca muy especiada"] = {
392123,
},
["Dije de Sargha"] = {
392210,
},
["Pluma de los olvidados"] = {
392208,
},
["[DNT] Duckling"] = {
392219,
},
["Trofeo de cazador avezado"] = {
392237,
},
["Buscando morrocotudos"] = {
392270,
},
["Tirando del trineo"] = {
392311,
},
["Puñetazo cataclísmico"] = {
392359,
},
["Bebida Ohn ligera"] = {
392343,
},
["Mascarilla de barro viviente"] = {
392351,
},
["Lady Plumafortuna"] = {
392380,
},
["Cápsula de maná sellada por el viento"] = {
392409,
},
["Mando del barquito flotador con ruedas"] = {
392427,
},
["Indumentaria: Malla de jinete de dragones glorioso"] = {
392450,
},
["Indumentaria: Atavío de señor de runas corrupto"] = {
392499,
},
["Indumentaria: Placa de batalla de protector de Val'sharah"] = {
392500,
},
["Indumentaria: Cuero de acechador nemoroso"] = {
392502,
},
["Indumentaria: Malla de anillas de clamamareas"] = {
392522,
},
["Indumentaria: Vestiduras ligadas al Vacío"] = {
392526,
},
["Indumentaria: Equipo de batalla ligado al Vacío"] = {
392551,
},
["Indumentaria: Atuendo de vigilante solemne"] = {
392601,
},
["Compendio de amor"] = {
392603,
},
["Néctar de resplandor eterno"] = {
392647,
},
["Máscara de trofeo djaradin"] = {
392690,
},
["Semilla de almas renovadas"] = {
392700,
},
["Indumentaria: Armadura de malla de batalla de dracthyr obsidiana"] = {
392707,
},
["Indumentaria: Armadura de tela de vestimentas de Sabellian"] = {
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
["Superpandilla de Shellkhan"] = {
392825,
},
["Indumentaria: Cadenas ligadas al Vacío"] = {
392850,
},
["Indumentaria: Placas de guerra ligadas al Vacío"] = {
392868,
},
["Tratado dracónico de desuello"] = {
392944,
},
["[DNT] Spawn Enkine"] = {
392974,
},
["Cebo picante"] = {
392978,
},
["Provisiones Arcanoestabilizadas"] = {
392998,
},
["Indumentaria: Cuero de explorador Kvaldir"] = {
393028,
},
["Indumentaria: Placas de guerra de rabioso Helarjar"] = {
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
["Té onírico esmeralda"] = {
393455,
},
["Establecer mapa de piedra angular: Cumbre de Roca Negra Superior"] = {
393481,
},
["Establecer mapa de piedra angular: Vergel Eterno"] = {
393482,
},
["Establecer mapa de piedra angular: Cementerio de Sombraluna"] = {
393483,
},
["Establecer mapa de piedra angular: Auchindoun"] = {
393484,
},
["Establecer mapa de piedra angular: Minas Machacasangre"] = {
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
["Establecer mapa de piedra angular: La Cámara Azur"] = {
393499,
},
["Establecer mapa de piedra angular: Ofensiva Nokhud"] = {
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
["Vertido de magma"] = {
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
["Conjunto de clase de caballero de la Muerte Sangre (2 piezas)"] = {
393621,
},
["Conjunto de clase de caballero de la Muerte Sangre (4 piezas)"] = {
393622,
},
["Conjunto de clase de caballero de la Muerte Escarcha (2 piezas)"] = {
393623,
},
["Conjunto de clase de caballero de la Muerte Escarcha (4 piezas)"] = {
393624,
},
["Conjunto de clase de caballero de la Muerte Profano (2 piezas)"] = {
393626,
},
["Conjunto de clase de caballero de la Muerte Profano (4 piezas)"] = {
393627,
},
["Conjunto de clase de cazador de demonios Devastación (2 piezas)"] = {
393628,
},
["Conjunto de clase de cazador de demonios Devastación (4 piezas)"] = {
393629,
},
["Conjunto de clase de cazador de demonios Venganza (2 piezas)"] = {
393630,
},
["Conjunto de clase de cazador de demonios Venganza (4 piezas)"] = {
393631,
},
["Conjunto de clase de druida Equilibrio (2 piezas)"] = {
393632,
},
["Conjunto de clase de druida Equilibrio (4 piezas)"] = {
393633,
},
["Conjunto de clase de druida Feral (2 piezas)"] = {
393635,
},
["Conjunto de clase de druida Feral (4 piezas)"] = {
393636,
},
["Conjunto de clase de druida Guardián (2 piezas)"] = {
393637,
},
["Conjunto de clase de druida Guardián (4 piezas)"] = {
393638,
},
["Conjunto de clase de druida Restauración (2 piezas)"] = {
393639,
},
["Conjunto de clase de druida Restauración (4 piezas)"] = {
393641,
},
["Conjunto de clase de evocador Devastación (2 piezas)"] = {
393642,
},
["Conjunto de clase de evocador Devastación (4 piezas)"] = {
393643,
},
["Conjunto de clase de evocador Preservación (2 piezas)"] = {
393644,
},
["Conjunto de clase de evocador Preservación (4 piezas)"] = {
393645,
},
["Conjunto de clase de cazador Bestias (2 piezas)"] = {
393646,
},
["Conjunto de clase de cazador Bestias (4 piezas)"] = {
393647,
},
["Conjunto de clase de cazador Puntería (2 piezas)"] = {
393648,
},
["Conjunto de clase de cazador Puntería (4 piezas)"] = {
393649,
},
["Conjunto de clase de cazador Supervivencia (2 piezas)"] = {
393650,
},
["Conjunto de clase de cazador Supervivencia (4 piezas)"] = {
393652,
},
["Conjunto de clase de mago Arcano (2 piezas)"] = {
393653,
},
["Conjunto de clase de mago Arcano (4 piezas)"] = {
393654,
},
["Conjunto de clase de mago Fuego (2 piezas)"] = {
393655,
},
["Conjunto de clase de mago Fuego (4 piezas)"] = {
393656,
},
["Conjunto de clase de mago Escarcha (2 piezas)"] = {
393657,
},
["Conjunto de clase de mago Escarcha (4 piezas)"] = {
393658,
},
["Conjunto de clase de monje Maestro cervecero (2 piezas)"] = {
393659,
},
["Conjunto de clase de monje Maestro cervecero (4 piezas)"] = {
393660,
},
["Conjunto de clase de monje Tejedor de niebla (2 piezas)"] = {
393661,
},
["Conjunto de clase de monje Tejedor de niebla (4 piezas)"] = {
393663,
},
["Conjunto de clase de monje Viajero del viento (2 piezas)"] = {
393666,
},
["Conjunto de clase de monje Viajero del viento (4 piezas)"] = {
393668,
},
["Conjunto de clase de paladín Sagrado (2 piezas)"] = {
393670,
},
["Conjunto de clase de paladín Sagrado (4 piezas)"] = {
393672,
},
["Conjunto de clase de paladín Protección (2 piezas)"] = {
393673,
},
["Conjunto de clase de paladín Protección (4 piezas)"] = {
393674,
},
["Conjunto de clase de paladín Reprensión (2 piezas)"] = {
393675,
},
["Conjunto de clase de paladín Reprensión (4 piezas)"] = {
393677,
},
["Conjunto de clase de sacerdote Disciplina (2 piezas)"] = {
393679,
},
["Conjunto de clase de sacerdote Disciplina (4 piezas)"] = {
393681,
},
["Conjunto de clase de sacerdote Sagrado (2 piezas)"] = {
393682,
},
["Conjunto de clase de sacerdote Sagrado (4 piezas)"] = {
393683,
},
["Conjunto de clase de sacerdote Sombra (2 piezas)"] = {
393684,
},
["Conjunto de clase de sacerdote Sombra (4 piezas)"] = {
393685,
},
["Conjunto de clase de chamán Elemental (2 piezas)"] = {
393688,
},
["Conjunto de clase de chamán Elemental (4 piezas)"] = {
393690,
},
["Conjunto de clase de chamán Mejora (2 piezas)"] = {
393691,
},
["Conjunto de clase de chamán Mejora (4 piezas)"] = {
393693,
},
["Conjunto de clase de chamán Restauración (2 piezas)"] = {
393695,
},
["Conjunto de clase de chamán Restauración (4 piezas)"] = {
393697,
},
["Conjunto de clase de brujo Aflicción (2 piezas)"] = {
393698,
},
["Conjunto de clase de brujo Aflicción (4 piezas)"] = {
393699,
},
["Conjunto de clase de brujo Demonología (2 piezas)"] = {
393701,
},
["Conjunto de clase de brujo Demonología (4 piezas)"] = {
393702,
},
["Conjunto de clase de brujo Destrucción (2 piezas)"] = {
393703,
},
["Conjunto de clase de brujo Destrucción (4 piezas)"] = {
393704,
},
["Conjunto de clase de guerrero Armas (2 piezas)"] = {
393705,
},
["Conjunto de clase de guerrero Furia (2 piezas)"] = {
393708,
},
["Conjunto de clase de guerrero Furia (4 piezas)"] = {
393709,
},
["Conjunto de clase de guerrero Protección (2 piezas)"] = {
393710,
},
["Conjunto de clase de guerrero Protección (4 piezas)"] = {
393711,
},
["Conjunto de clase de pícaro Asesinato (2 piezas)"] = {
393724,
},
["Conjunto de clase de pícaro Asesinato (4 piezas)"] = {
393725,
},
["Conjunto de clase de pícaro Forajido (2 piezas)"] = {
393727,
},
["Conjunto de clase de pícaro Forajido (4 piezas)"] = {
393728,
},
["Conjunto de clase de pícaro Sutileza (2 piezas)"] = {
393729,
},
["Conjunto de clase de pícaro Sutileza (4 piezas)"] = {
393730,
},
["Trituradora qalashi"] = {
393839,
},
["Orbe de la escama obsidiana"] = {
393866,
},
["Yelmo santificado"] = {
393900,
},
["Arenas huidizas"] = {
393977,
},
["Arenas de mercurio"] = {
393979,
},
["Arenas bloqueadas temporalmente"] = {
393989,
},
["Arenas cansadas"] = {
393994,
},
["Astilla"] = {
426544,
},
["Puños"] = {
394019,
},
["Paracaídas de carne"] = {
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
["Fabricar graznador del nido"] = {
394197,
},
["Plantar semilla descompuesta de las Islas Dragón"] = {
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
["Plantar semilla perturbada de las Islas Dragón"] = {
394273,
},
["Crear Tierra reanimadora"] = {
394276,
},
["Crear Fuego reanimador"] = {
394277,
},
["Crear Aire reanimador"] = {
394278,
},
["Crear Orden reanimador"] = {
394280,
},
["Crear Escarcha reanimadora"] = {
394284,
},
["Crear Descomposición reanimadora"] = {
394285,
},
["Crear vesania reanimadora"] = {
394286,
},
["Juego de té de hueso de ballena"] = {
394317,
},
["Juego de té de dragón"] = {
394318,
},
["Explosivos de expedición"] = {
394322,
},
["Llamarada de vigilante de linaje"] = {
394452,
},
["Barrera de vigilante de linaje"] = {
394455,
},
["Códice elemental de poder definitivo"] = {
394505,
},
["Recuerdo de Tyr"] = {
394713,
},
["Mención de Tutaqan"] = {
394718,
},
["Diente de sable sañoso"] = {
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
["Némesis celestial"] = {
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
["Asignar valor de 100 p. a todas las habilidades de profesión"] = {
395235,
450951,
1260024,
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
["Añadir afijo de piedra angular: Atronadora"] = {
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
["Mamut a la fuga"] = {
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
["Indumentaria: Armadura de placas de aspirante Cósmico"] = {
395515,
},
["Indumentaria: Armadura de malla de aspirante Cósmico"] = {
395520,
},
["Indumentaria: Armadura de cuero de aspirante Cósmico"] = {
395522,
},
["Indumentaria: Armadura de tela de aspirante Cósmico"] = {
395523,
},
["Indumentaria: Armadura de guerrero de Gladiador Cósmico"] = {
395524,
},
["Indumentaria: Armadura de brujo de Gladiador Cósmico"] = {
395525,
},
["Indumentaria: Armadura de chamán de Gladiador Cósmico"] = {
395526,
},
["Indumentaria: Armadura de pícaro de Gladiador Cósmico"] = {
395527,
},
["Indumentaria: Armadura de sacerdote de Gladiador Cósmico"] = {
395528,
},
["Indumentaria: Armadura de paladín de Gladiador Cósmico"] = {
395529,
},
["Indumentaria: Armadura de monje de Gladiador Cósmico"] = {
395530,
},
["Indumentaria: Armadura de mago de Gladiador Cósmico"] = {
395533,
},
["Indumentaria: Armadura de cazador de Gladiador Cósmico"] = {
395534,
},
["Indumentaria: Armadura de druida de Gladiador Cósmico"] = {
395536,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador Cósmico"] = {
395537,
},
["Indumentaria: Armadura caballero de la Muerte de Gladiador Cósmico"] = {
395538,
},
["Indumentaria: Armadura de placas de aspirante desencadenado"] = {
395539,
},
["Indumentaria: Armadura de malla de aspirante desencadenado"] = {
395575,
},
["Indumentaria: Armadura de cuero de aspirante desencadenado"] = {
395576,
},
["Indumentaria: Armadura de tela de aspirante desencadenado"] = {
395577,
},
["Indumentaria: Armadura de placas de Gladiador desencadenado"] = {
395579,
},
["Indumentaria: Armadura de malla de Gladiador desencadenado"] = {
395580,
},
["Indumentaria: Armadura de cuero de Gladiador desencadenado"] = {
395581,
},
["Indumentaria: Armadura de tela de Gladiador desencadenado"] = {
395583,
},
["Indumentaria: Armadura de placas de aspirante pecaminoso"] = {
395585,
},
["Indumentaria: Armadura de malla de aspirante pecaminoso"] = {
395587,
},
["Indumentaria: Armadura de cuero de aspirante pecaminoso"] = {
395588,
},
["Indumentaria: Armadura de tela de aspirante pecaminoso"] = {
395589,
},
["Indumentaria: Armadura de placas de Gladiador pecaminoso"] = {
395590,
},
["Indumentaria: Armadura de malla de Gladiador pecaminoso"] = {
395591,
},
["Indumentaria: Armadura de cuero de Gladiador pecaminoso"] = {
395592,
},
["Indumentaria: Armadura de tela de Gladiador pecaminoso"] = {
395593,
},
["Arsenal: armas de Gladiador Cósmico"] = {
395595,
},
["Tiempo de preparación"] = {
395601,
},
["Arsenal: armas de aspirante Cósmico"] = {
395614,
},
["Arsenal: armas de Gladiador desencadenado"] = {
395615,
},
["Arsenal: armas de aspirante desencadenado"] = {
395616,
},
["Arsenal: armas de aspirante pecaminoso"] = {
395617,
},
["Arsenal: armas de Revendreth de Gladiador pecaminoso"] = {
395618,
},
["Arsenal: armas de Maldraxxus de Gladiador pecaminoso"] = {
395619,
},
["Arsenal: armas de Bastión de Gladiador pecaminoso"] = {
395620,
},
["Arsenal: armas de Ardenweald de Gladiador pecaminoso"] = {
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
["Equipamiento de arcoluz"] = {
395770,
},
["Prospectar núcleo rúnico"] = {
395772,
},
["Piedra de hogar de Thrall"] = {
395792,
},
["Corazón retorcido"] = {
396046,
},
["Bandera de la victoria de aniquilador"] = {
396058,
},
["Raciones autocalentables"] = {
396133,
},
["Arma afilada primigenia"] = {
396155,
396156,
396157,
},
["Disimulad, disimulad, malditos"] = {
396172,
},
["Arenas de perfección temporal"] = {
396176,
},
["Tormenta persecutora"] = {
396219,
},
["Cometa de Yennu"] = {
396236,
},
["Fábrica de bolsillo"] = {
1216352,
},
["Mejor que a ti"] = {
396358,
},
["Salmón resbaladizo"] = {
396381,
},
["Poción de velocidad absurda"] = {
396457,
},
["Retales de vendas primordiales"] = {
396481,
},
["Experiencia desoxigenada"] = {
396509,
},
["Faltriquera de monedas extraviada"] = {
396543,
},
["Estandarte de guerra de vesania"] = {
396555,
},
["Teletransporte a: Costa Enjoyada"] = {
396591,
},
["Ecos de la tormenta"] = {
396597,
},
["Tilapia saltarina"] = {
396621,
},
["Buscar en la bolsa de cosas útiles"] = {
396627,
},
["Cápsula de prontitud ofensiva"] = {
396700,
},
["Ofrecer barrica"] = {
396703,
},
["Eliminar modificación"] = {
396767,
},
["Frasco de renovación potente"] = {
396776,
},
["Unidad de transposición plenaria"] = {
396781,
},
["Rompiendo armamentos de la escama"] = {
396896,
},
["Lubina rebotadora"] = {
397012,
},
["Alineando materia"] = {
397035,
},
["Lágrima corpórea"] = {
397040,
},
["Indumentaria: Ajuar rosado de errante"] = {
397368,
},
["Indumentaria: Ropas rosadas de vagabundo"] = {
397371,
},
["Gema de las Sombras de ensalmador de Vacío"] = {
397399,
},
["Dedo gordo de Quijahueso"] = {
397400,
},
["Ondeamostacho maravilloso"] = {
397406,
},
["Indumentaria: Ajuar zanahoria de errante"] = {
397413,
},
["Indumentaria: Ropas zanahoria de vagabundo"] = {
397414,
},
["Chorro de ácido"] = {
397455,
},
["Disfrazado"] = {
397488,
},
["Transocular celestial"] = {
397719,
},
["Manipulador cargado de tormenta"] = {
397767,
},
["Corchos descomunales"] = {
397827,
},
["Esencia de acero forjado impresionante"] = {
397853,
},
["Esencia de acero forjado notable"] = {
397855,
},
["Esencia de veracero impresionante"] = {
397856,
},
["Esencia de veracero notable"] = {
397857,
},
["Clavituerca Grasenlace impresionante"] = {
397858,
},
["Clavituerca Grasenlace notable"] = {
397859,
},
["Gatillo de verahierro impresionante"] = {
397860,
},
["Gatillo de verahierro notable"] = {
397861,
},
["Esencia bruñida impresionante"] = {
397862,
},
["Esencia bruñida notable"] = {
397863,
},
["Esencia de tejido de maleficio impresionante"] = {
397864,
},
["Esencia de tejido de maleficio notable"] = {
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
["Tecnoadivinadores"] = {
398013,
417726,
},
["Forma de fúrbolg Pelaje Invernal"] = {
398168,
},
["Colocar tienda gnoll"] = {
398159,
},
["Nevadizo"] = {
398170,
},
["Summon Convo NPC [DNT]"] = {
398405,
},
["Defensor de los Pelaje Invernal"] = {
398250,
},
["Tótem Pelaje Invernal"] = {
398292,
398322,
},
["Colocar tienda de expedición de la Expedición Dragontina"] = {
398334,
},
["Lanzar monedas de oro"] = {
398341,
},
["Azote de tótem de alivio"] = {
398393,
},
["Sobrecorregido"] = {
398404,
},
["[DNT] Dummy"] = {
1256799,
},
["+10 p. en desuello clásico"] = {
398413,
},
["+10 p. en desuello de Cataclysm"] = {
398414,
},
["+10 p. en desuello de Draenor"] = {
398416,
},
["+5 p. en minería clásica"] = {
398424,
},
["+4 p. en minería de Pandaria"] = {
398426,
},
["+10 p. en recolección de Rasganorte"] = {
398432,
},
["+10 p. en recolección de Draenor"] = {
398434,
},
["+5 p. de herboristería clásica"] = {
398436,
},
["Sorbete de aguardiente"] = {
398438,
},
["Lanzar juguete 01 T1"] = {
398485,
},
["Lanzar juguete 01 T2"] = {
398489,
},
["Lanzar juguete 01 T3"] = {
398490,
},
["Lanzar juguete 02 T1"] = {
398491,
},
["Lanzar juguete 02 T2"] = {
398492,
},
["Lanzar juguete 02 T3"] = {
398493,
},
["Rusziona está cerca"] = {
398502,
},
["Dispositivo del juicio final defectuoso"] = {
398572,
},
["Lanzar dispositivo del juicio final"] = {
398573,
},
["Llevando dispositivo del juicio final"] = {
398576,
},
["Ecolocalizador"] = {
398593,
},
["Conseguir nuevo juguete"] = {
398642,
},
["\"Pesca\""] = {
398703,
},
["Dispositivo de arco"] = {
398714,
},
["+15 p. en pesca de las Islas Dragón"] = {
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
["Fluido corruptor aberrante"] = {
398948,
},
["Fluido refrigerante aberrante"] = {
398949,
},
["Fluido fundido aberrante"] = {
398950,
},
["Fluido para mezclas aberrante"] = {
398951,
},
["Fluido ventilador aberrante"] = {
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
["Juguete de mascota - Pez de goma - Lanzar pelota"] = {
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
["Echar el lazo al caracol"] = {
399344,
},
["Olfateo profundo"] = {
399500,
},
["Lanzar comida para peces"] = {
399695,
},
["Salamantra imbuida de tormenta"] = {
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
["Medallón de combatiente carmesí"] = {
400026,
},
["Insignia de prontitud de combatiente carmesí"] = {
400027,
},
["Emblema de combatiente carmesí"] = {
400028,
},
["Debate diplomático"] = {
400115,
},
["Polvo de supresión dracónico"] = {
400270,
},
["Diapasón de cristal"] = {
400812,
},
["Bolsa de especias chispeantes"] = {
400807,
},
["Marcapáginas de cristal resplandeciente"] = {
400809,
},
["Cuero prístino reforzado"] = {
400814,
},
["Runa disipadora Arcana"] = {
400811,
},
["Tridente ceremonial antiguo"] = {
400808,
},
["Contestador gnómico"] = {
400810,
},
["Raciones cronológicamente reubicadas"] = {
400379,
},
["Cometa Morqut tradicional"] = {
400815,
},
["Romper sello de pergamino"] = {
400399,
400401,
400402,
400403,
},
["Horno de magma"] = {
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
["Crear collar"] = {
400690,
421772,
},
["Polvo embellecedor polivalente de Griftah"] = {
400698,
463429,
},
["[DNT] Grab Heat Source"] = {
400705,
},
["Armamentos de la escama"] = {
400722,
},
["Triturador cohete 9001"] = {
400733,
},
["[DNT] Refresh Antidote"] = {
400755,
},
["Fricción temporal"] = {
400813,
},
["Pieza temporal de plata"] = {
400913,
},
["Poción de invisibilidad prestada"] = {
400915,
},
["Rezón de caos zaqali"] = {
400955,
},
["Rezón empalador"] = {
400956,
},
["Placas de tinieblas resistentes"] = {
400962,
},
["Bestia lunar reluciente"] = {
400976,
},
["Blindaje de Aceroinfernal"] = {
400986,
},
["Indumentaria: armadura de diablo de polvo"] = {
401039,
},
["Indumentaria: equipo de batalla ciclónico"] = {
401041,
},
["Indumentaria: atavío de ráfaga de nubes"] = {
401042,
},
["Indumentaria: armadura de tormenta de fuego"] = {
401044,
},
["Disolvente para piedras"] = {
401093,
},
["Sobrecarga de tormenta"] = {
401100,
443772,
443834,
},
["Invocar a Gran Resbalón"] = {
401118,
},
["Corazón de magma de Rashok"] = {
401183,
},
["Dispensador de bombas de fuego de dragón"] = {
408667,
408671,
},
["Resguardo avieso"] = {
401238,
},
["Resguardo de ira ignota"] = {
401239,
},
["Oro rezumante"] = {
401246,
},
["Estandarte atronador de los Aspectos"] = {
401253,
},
["Yunque de bolsillo de elementium"] = {
401303,
},
["Revólver de ataque relámpago"] = {
401321,
},
["Mochila de dragón experimental"] = {
401375,
},
["Recipiente de sombra abrasadora"] = {
401395,
},
["Vuelo aullante"] = {
401468,
},
["Red atrapacaracoles"] = {
401485,
},
["Orbe cromático de luz trémula"] = {
401513,
},
["Resonancia cromática"] = {
401515,
},
["Cohete totalmente seguro"] = {
401538,
},
["Restaurar joya Hakkari"] = {
401544,
},
["Llaves del girocóptero"] = {
401654,
},
["Blandón de la Locura."] = {
401672,
},
["Piedra esculpida por el viento"] = {
401678,
},
["Glifo de la guja elegida"] = {
408277,
},
["Guja elegida"] = {
401758,
},
["Armamento arrojado"] = {
401772,
},
["Glifo del armamento arrojado"] = {
408273,
},
["Morrión Gurubashi"] = {
402118,
},
["Talladora Gurubashi"] = {
402123,
},
["Atizador Gurubashi"] = {
402125,
},
["Picadora Gurubashi"] = {
402126,
},
["Aojadora Gurubashi"] = {
402128,
},
["Cetro de embrujo"] = {
402129,
},
["Trituradora Gurubashi"] = {
402130,
},
["Horqueta de locura de mojo"] = {
402131,
},
["Atracaveneno"] = {
402133,
},
["Heraldo de sangre"] = {
402134,
},
["Atracadora del señor sangriento"] = {
402135,
},
["Venganza ígnea"] = {
402136,
},
["Hojas de guerra de los Hakkari, renacidas"] = {
402137,
},
["Cercenadora Gurubashi"] = {
402138,
},
["Roce de esclavo mental"] = {
402139,
},
["Palo hudú Gurubashi"] = {
402140,
},
["Dictamen de los Gurubashi"] = {
402141,
},
["Bastón ceremonial Gurubashi"] = {
402142,
},
["Borceguíes de animista"] = {
402143,
},
["Musleras de animista"] = {
402144,
},
["Guantes del torturador"] = {
402146,
},
["Guanteletes furiajungla"] = {
402147,
},
["Leotardos furiajungla"] = {
402148,
},
["Puño Gurubashi"] = {
402150,
},
["Abrazo del señor sangriento"] = {
402151,
},
["Capa de piel de tigre Gurubashi"] = {
402152,
},
["Ornato Gurubashi"] = {
402155,
},
["Calentadores rituales"] = {
402156,
},
["Pepita de mena de oro"] = {
402218,
},
["Urna de conocimiento"] = {
402238,
},
["An'shuul, el Errante Cósmico"] = {
402574,
402583,
},
["Cordón de cabezas marchitas"] = {
402615,
},
["Indumentaria: Harúspice de Zandalar"] = {
402640,
},
["Esencia vinculada a esporas"] = {
402642,
},
["Indumentaria: Depredador de Zandalar"] = {
402650,
},
["Indumentaria: Ilusionista de Zandalar"] = {
402651,
},
["Indumentaria: Librepensador de Zandalar"] = {
402652,
},
["Indumentaria: Confesor de Zandalar"] = {
402653,
},
["Indumentaria: Tarambana de Zandalar"] = {
402654,
},
["Indumentaria: Augur de Zandalar"] = {
402655,
},
["Indumentaria: Demoníaco de Zandalar"] = {
402656,
},
["Indumentaria: Vindicador de Zandalar"] = {
402657,
},
["Indumentaria: Tela tintada de sangre"] = {
402658,
},
["Indumentaria: Cuero empapado de sangre"] = {
402659,
},
["Indumentaria: Malla manchada de sangre"] = {
402660,
},
["Indumentaria: Placas empapadas de sangre"] = {
402661,
},
["Pez globo de lava humeante"] = {
402666,
},
["Acidez volcánica"] = {
402685,
},
["Piedramar ígnea"] = {
402813,
},
["Foco de cristal"] = {
403011,
},
["Huevos rellenos de malicia"] = {
403018,
},
["Mecarrana dorada"] = {
403072,
},
["Estandarte de clan"] = {
403127,
},
["Amuleto con joyas de combatiente obsidiana"] = {
403131,
},
["Sello con joyas de combatiente obsidiana"] = {
403132,
},
["Máscara resistente de combatiente obsidiana"] = {
403133,
},
["Pechera resistente de combatiente obsidiana"] = {
403134,
},
["Calzas resistentes de combatiente obsidiana"] = {
403135,
},
["Hombreras resistentes de combatiente obsidiana"] = {
403136,
},
["Guantes resistentes de combatiente obsidiana"] = {
403137,
},
["Botas resistentes de combatiente obsidiana"] = {
403138,
},
["Cubremuñecas resistentes de combatiente obsidiana"] = {
403139,
},
["Cinturón resistente de combatiente obsidiana"] = {
403140,
},
["Capucha de adamantita de combatiente obsidiana"] = {
403141,
},
["Malla de anillas de adamantita de combatiente obsidiana"] = {
403142,
},
["Leotardos de adamantita de combatiente obsidiana"] = {
403143,
},
["Cubrehombros de adamantita de combatiente obsidiana"] = {
403144,
},
["Guanteletes de adamantita de combatiente obsidiana"] = {
403145,
},
["Botines de adamantita de combatiente obsidiana"] = {
403146,
},
["Puños de adamantita de combatiente obsidiana"] = {
403147,
},
["Faja de adamantita de combatiente obsidiana"] = {
403148,
},
["Capa de tela salvaje de combatiente obsidiana"] = {
403149,
},
["Guerrera de tela salvaje de combatiente obsidiana"] = {
403150,
},
["Botines de tela salvaje de combatiente obsidiana"] = {
403151,
},
["Guantes de tela salvaje de combatiente obsidiana"] = {
403152,
},
["Caperuza de tela salvaje de combatiente obsidiana"] = {
403153,
},
["Leotardos de tela salvaje de combatiente obsidiana"] = {
403154,
},
["Hombreras de tela salvaje de combatiente obsidiana"] = {
403155,
},
["Fajín de tela salvaje de combatiente obsidiana"] = {
403156,
},
["Braciles de tela salvaje de combatiente obsidiana"] = {
403157,
},
["Guardabrazos de draconio de combatiente obsidiana"] = {
403158,
},
["Coraza de draconio de combatiente obsidiana"] = {
403159,
},
["Guanteletes de draconio de combatiente obsidiana"] = {
403160,
},
["Grebas de draconio de combatiente obsidiana"] = {
403161,
},
["Yelmo de draconio de combatiente obsidiana"] = {
403162,
},
["Espaldares de draconio de combatiente obsidiana"] = {
403163,
},
["Escarpes de draconio de combatiente obsidiana"] = {
403164,
},
["Guardarrenes de draconio de combatiente obsidiana"] = {
403165,
},
["Medallón de combatiente obsidiana"] = {
403166,
},
["Insignia de prontitud de combatiente obsidiana"] = {
403167,
},
["Emblema de combatiente obsidiana"] = {
403168,
},
["Caja de herramientas autómata volátil"] = {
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
["Llamamiento al caos de Neltharion"] = {
403366,
},
["Llamamiento a la dominancia de Neltharion"] = {
403368,
},
["Llamamiento al sufrimiento de Neltharion"] = {
403385,
},
["Colección de pergaminos"] = {
403400,
},
["Pulverizador primordial"] = {
403464,
},
["Perspicacia de Nasz'uro"] = {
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
["Llama anciana"] = {
403545,
408821,
},
["Glifos parlantes"] = {
403610,
},
["Preparar caldera de ampollas dracónica"] = {
403613,
406000,
406001,
},
["Invocar Azshara de relojería"] = {
403635,
},
["Magia de las Sombras de sorbealmas"] = {
403620,
},
["Magia espiritual de sorbealmas"] = {
403637,
},
["Magia de ferocidad de sorbealmas"] = {
403638,
},
["La Reina Escarlata"] = {
403711,
},
["La Dama de los Sueños"] = {
403733,
},
["El Atemporal"] = {
403770,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Napalm de guanita"] = {
403906,
},
["Golosina de vástago rubí"] = {
404012,
},
["Bakar de pelo negro"] = {
404018,
},
["Collar de piraña milmordiscos"] = {
404089,
},
["Trozos de morrocotudo"] = {
404090,
},
["Aceite de hígado de Skrog"] = {
404091,
},
["Polvo de pescado \"multiusos\" de Norukk"] = {
404092,
},
["Pasta de caballa fermentada"] = {
404093,
},
["Tinta de calamar de las profundidades"] = {
404094,
},
["Cecina de cangrejo isleño"] = {
404095,
},
["Ojo de lubina"] = {
404096,
},
["Brúfalo a las siete especias"] = {
404097,
},
["Argalí a la llama de dragón"] = {
404098,
},
["Costillas de mamut carbonizadas tres veces"] = {
404099,
},
["Pato \"al volcán\""] = {
404100,
},
["Bayas verdes"] = {
404101,
},
["Fruta del dragón fresca"] = {
404102,
},
["Forraje jugoso"] = {
404103,
},
["Sagittata muerdescarcha deshidratada"] = {
404104,
},
["Patata de Ohn'ahra exquisita"] = {
404105,
},
["Masa de hojaldre"] = {
404106,
},
["Cacao en polvo thaldraszsiano"] = {
404107,
},
["Mezcla de cuatro quesos"] = {
404108,
},
["Raciones de sorpresa de escórpido"] = {
404109,
},
["Raciones de sopa de almejas de Minahonda"] = {
404110,
},
["Raciones de estofado de los Páramos de Poniente"] = {
404111,
},
["Raciones de ají aliento de dragón"] = {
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
["Negociar"] = {
404583,
},
["Combinar restos de receta"] = {
404592,
407373,
},
["Brillo de botín, exterior"] = {
404641,
},
["Succionar poder elemental"] = {
404696,
},
["Desenrollar brillo plateado"] = {
404670,
},
["Combinar babosas"] = {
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
["Núcleo de orbe zumbador"] = {
405066,
},
["Envoltorio de Pirosombra"] = {
405076,
},
["Núcleo elemental de bolsillo"] = {
405165,
},
["Oso de peluche"] = {
405203,
},
["Montura cuadrada"] = {
405205,
},
["Adaptación de esporas"] = {
405226,
},
["Reforzar piedra primordial"] = {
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
["Infusión pétrea"] = {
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
["Tótem de hogar Morqut"] = {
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
["Conjunto de clase de paladín Reprensión 10.1 (2 piezas)"] = {
405549,
},
["Conjunto de clase de paladín Reprensión 10.1 (4 piezas)"] = {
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
["Conjunto de clase de guerrero Armas 10.1 (2 piezas)"] = {
405577,
},
["Conjunto de clase de guerrero Armas 10.1 (4 piezas)"] = {
405578,
},
["Conjunto de clase de guerrero Furia 10.1 (2 piezas)"] = {
405579,
},
["Conjunto de clase de guerrero Furia 10.1 (4 piezas)"] = {
405580,
},
["Conjunto de clase de guerrero Protección 10.1 (2 piezas)"] = {
405581,
},
["Conjunto de clase de guerrero Protección 10.1 (4 piezas)"] = {
405582,
},
["Huevoscelencia con jinete de dragones"] = {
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
["Encantando huevo"] = {
405747,
},
["Huevo en eclosión"] = {
405750,
},
["Envejecimiento rápido"] = {
405783,
},
["Mamut despierto"] = {
405795,
},
["Bordón de guardián de las esporas"] = {
405803,
},
["Transmutar: dracotista"] = {
405847,
},
["Ganar primer brillo"] = {
405852,
},
["Caldera de putrescencia extraída"] = {
405879,
405892,
},
["Matriz de entrenamiento titánica V"] = {
405937,
},
["Descenso hirviente"] = {
405940,
},
["Bolsa de componentes fabricada a zarpa de los Pelaje Invernal"] = {
405974,
},
["Cuerno de batalla obsidiana"] = {
406077,
},
["[DNT] Consume Buff"] = {
406099,
},
["Caldera de ampollas dracónica"] = {
406106,
},
["Blasón de Pirosombra de vástago encantado"] = {
406108,
},
["Refuerzo para armadura luminiscente"] = {
406214,
},
["Escamapiedras adaptables"] = {
406219,
406928,
},
["Garraparthas"] = {
406225,
},
["Esporas de descomposición eterna"] = {
406244,
},
["Pirosombra arrolladora"] = {
406254,
},
["Guardahombros de colonia de esporas"] = {
406266,
},
["Guardabrazos de dracotista adaptables"] = {
406267,
},
["Parche de armadura templado por la Pirosombra"] = {
406275,
},
["Aplicar refuerzo para armadura luminiscente"] = {
406295,
406298,
406299,
},
["Crear chispa de Pirosombra"] = {
406381,
},
["Rastreador de recompensas de objetivo público"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Blasón de Pirosombra de vermis encantado"] = {
406413,
},
["Blasón de Pirosombra de Aspecto encantado"] = {
406418,
},
["Saquito de esporas de sanación"] = {
406448,
406823,
},
["Incensario de amistad"] = {
406477,
},
["Tablillas de fanfarronería djaradin"] = {
406610,
},
["Rinoceronte blindado infernal"] = {
406637,
},
["Pergamino de teletransporte: Cámaras de Zskera"] = {
406714,
},
["Gota sulfúrica suspendida"] = {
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
["Bomba de polaridad para tontos"] = {
407019,
},
["Rocas a la piedra"] = {
407063,
407066,
},
["Cheddar caritativo"] = {
407089,
407100,
},
["Indumentaria: Atavío de diplomático olanato"] = {
407401,
},
["Herramienta de minería titánica"] = {
407410,
},
["Tarjeta de control de los titanes"] = {
407418,
},
["Destrucción de peñascos"] = {
407422,
},
["Pizcabrasa inestable"] = {
407431,
},
["Atenuación de fuego"] = {
407434,
},
["Anillos vinculantes"] = {
407440,
},
["Pizcabrasa templada"] = {
407446,
},
["Roland"] = {
407492,
},
["Liberación de calor"] = {
407512,
},
["Foco de clamafuegos"] = {
407523,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["Cámara de Eric"] = {
407886,
},
["Rocas drógbar"] = {
407895,
},
["Piedras drógbar"] = {
407903,
},
["Poderío de los drógbar"] = {
407939,
},
["Blaise"] = {
407918,
},
["Ambre"] = {
407921,
},
["Cornisapito azur"] = {
407926,
},
["Cornisapito esmeralda"] = {
407930,
},
["Annuna"] = {
407932,
},
["Cornisapito carmesí"] = {
407933,
},
["Cornisapito de bronce"] = {
407935,
},
["Lechuga"] = {
407946,
},
["Cohetes de Pirosombra"] = {
407949,
},
["Byrn"] = {
407955,
},
["Escurrinsecto de jade"] = {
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
["Rondador abisal"] = {
408048,
},
["Modificación: cohetes de Pirosombra"] = {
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
["Oxidado"] = {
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
["Conchadiamante"] = {
408150,
},
["Vergoncín"] = {
408153,
},
["Trileracol"] = {
408158,
},
["Marrullero"] = {
408161,
},
["Concharrosa"] = {
408163,
},
["Brulee"] = {
408165,
},
["Reptadraco sinuoso: armadura azul y plateada"] = {
408218,
},
["Reptadraco sinuoso: armadura amarilla y plateada"] = {
408220,
},
["Reptadraco sinuoso: pelo blanco"] = {
408221,
},
["Reptadraco sinuoso: barbilla con cuerno curvo"] = {
408222,
},
["Reptadraco sinuoso: garganta con aletas pequeñas"] = {
408223,
},
["Otorgar piedra de alascuadrón"] = {
410504,
},
["Activar piedra de alascuadrón"] = {
408234,
},
["Alaesquisto con cresta"] = {
408251,
},
["Alaesquisto manchado de hollín"] = {
408252,
},
["Alaesquisto voraz"] = {
408253,
},
["Devorador alaesquisto"] = {
408254,
},
["Cardesseno"] = {
408257,
},
["Skaarn"] = {
408264,
},
["Víbora de los riscos de jade"] = {
408265,
},
["Runa siseante"] = {
408271,
409654,
409659,
409660,
},
["Runa Vantus: Aberrus, el Crisol Ensombrecido"] = {
408272,
409611,
410290,
410291,
},
["Contrato: Niffen de Loamm"] = {
408278,
409664,
409665,
409666,
},
["Aleación ensombrecida"] = {
408282,
},
["Aniquiladora arrasadora ensombrecida"] = {
408283,
408711,
},
["Broche de cinto ensombrecido"] = {
408288,
},
["Anillo de rescate resistente al calor"] = {
408299,
},
["Paracaídas de reserva"] = {
408304,
409838,
},
["Aquapo"] = {
408308,
},
["Polilla buscacorazones"] = {
408311,
},
["Gran Resbalón en la Ciudad"] = {
408313,
},
["Sondapolilla"] = {
408314,
},
["Polilla lágrima"] = {
408317,
},
["Capaespora ondulante"] = {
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
["Estatuilla de poder presagiado"] = {
408397,
},
["Figurilla de la tormenta inminente"] = {
408398,
},
["Birlador niffen"] = {
408467,
},
["Anillo de rescate"] = {
409286,
},
["Combinar fragmentos de dracotista"] = {
408595,
},
["Globo Sondaluz"] = {
408607,
},
["Fragmento de cristal volátil"] = {
408609,
},
["Caparazón de despellejador resistente"] = {
408612,
},
["Espina de espinacristal fracturada"] = {
408625,
},
["Alaesquisto ígneo"] = {
408627,
},
["Talismán de magma forjadraco"] = {
408631,
},
["Ascua crepuscular agitada"] = {
408641,
408644,
},
["Alaesquisto de cobalto"] = {
408647,
},
["Alaesquisto escaldante"] = {
408648,
},
["Alaesquisto de Pirosombra"] = {
408649,
},
["Alaesquisto catalogado"] = {
408651,
},
["Aullido humeante"] = {
408652,
},
["Transportapeñascos"] = {
408653,
},
["Alaesquisto arenoso"] = {
408654,
},
["Olfateador de bocados"] = {
408655,
},
["Ashkandur, Perdición de la Hermandad"] = {
408790,
},
["Cebo de magma antiguo"] = {
408913,
},
["Cebo de magma"] = {
408915,
},
["Roggy"] = {
408949,
},
["Reptadraco de Gladiador obsidiana"] = {
408977,
},
["Caracol de guerra sañoso"] = {
409032,
409034,
},
["Objeto de valor de los Niffen de Loamm"] = {
409074,
},
["Recuerdo de vínculos reavivados"] = {
409092,
},
["Brújula de explorador honorífico"] = {
409125,
},
["Mitones de excavación niffen"] = {
409147,
},
["Otorgar recuerdos antiguos"] = {
409218,
},
["Cebo de magmagarra"] = {
409265,
409269,
},
["Explosión de extinción"] = {
419278,
419282,
},
["Cebo de despellejador"] = {
409308,
409309,
},
["Gafas de tela de combatiente obsidiana"] = {
409351,
},
["Gafas de cuero de combatiente obsidiana"] = {
409353,
},
["Gafas de malla de combatiente obsidiana"] = {
409355,
},
["Gafas de placas de combatiente obsidiana"] = {
409356,
},
["La estrella silente"] = {
409434,
},
["Alma afligida"] = {
1306913,
},
["Convo [DNT]"] = {
409484,
409485,
},
["Insignia de los Niffen de Loamm"] = {
409490,
409643,
411580,
425591,
},
["Indumentaria: Ropa de laboratorio de dragón negro ornamentada"] = {
409603,
},
["Kit de vendas"] = {
409839,
409923,
},
["Ceniza de llama de las Sombras llameante"] = {
409891,
},
["Tambor de Dinn"] = {
410127,
},
["Carretilla de los investigadores"] = {
410132,
},
["Dragontina perdida"] = {
410137,
410148,
},
["Ritual fundido"] = {
410172,
},
["Refrigerio agonizante"] = {
410267,
},
["Garra chasqueadora"] = {
410288,
},
["Pegote clariescama pegajoso"] = {
410322,
},
["Mochila de lava fundida"] = {
410610,
},
["Temblores de la tierra"] = {
410792,
},
["Garra chasqueadora vibrante"] = {
410931,
},
["Piedra de alma de Madame Sombra"] = {
412234,
},
["Invocar sabiduría de Senegos"] = {
410944,
},
["Añadir afijo de piedra angular: Enredadera"] = {
411013,
},
["Añadir afijo de piedra angular: Afligida"] = {
411014,
},
["Añadir afijo de piedra angular: Incorpórea"] = {
411015,
},
["Nuevo tónico antiolores niffen"] = {
411060,
},
["Noticiero"] = {
411110,
},
["Examinar dispositivo"] = {
411137,
},
["Indumentaria: Galas de renovación azures"] = {
411139,
},
["Sales olfativas"] = {
411211,
},
["Conjunto de clase de monje Viajero del viento 10.1 (4 piezas)"] = {
411375,
},
["Abriendo cofre"] = {
411436,
},
["Ysergle"] = {
411448,
},
["Desactivando elementos"] = {
411472,
},
["Desechar guijarro"] = {
411474,
},
["Dar el mapa a Myrrit"] = {
411553,
414403,
},
["Escorpión de cristal vil"] = {
411565,
},
["Símbolo de amistad"] = {
411602,
},
["Establecer mapa de piedra angular: Cumbre del Vórtice"] = {
411613,
},
["Escultor volcánico"] = {
411634,
},
["Estandarte de pesadilla"] = {
411653,
},
["Recuperar diseños"] = {
411656,
411662,
411663,
411665,
},
["Baa'lial"] = {
411791,
},
["Formar a Cardesseno"] = {
411706,
},
["Indumentaria: Caperuza y capa de enemistad"] = {
411727,
},
["Combinar fragmentos"] = {
411729,
450842,
},
["Visión verdadera"] = {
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
["Anillo de resplandor flamígero"] = {
411794,
},
["Mota de Nasz'uro"] = {
411800,
},
["Frenesí de Fyrakk"] = {
411812,
},
["Aplicar broche de cinto ensombrecido"] = {
411897,
411898,
411899,
},
["Grímpola obsidiana"] = {
412015,
},
["Draco Ala Abisal de las grutas"] = {
412088,
},
["Añadir afijo de piedra angular: Protectora"] = {
412150,
},
["Gasa temporal potenciada"] = {
412350,
},
["Blub"] = {
412389,
},
["Grímpola de Leyenda obsidiana"] = {
412530,
},
["Senda de los naaru"] = {
412555,
},
["Transfigurador etéreo"] = {
412643,
},
["Cinco blasones de Pirosombra de vástago"] = {
412767,
},
["Diez blasones de Pirosombra de vástago"] = {
412773,
},
["Quince blasones de Pirosombra de vástago"] = {
412776,
},
["Diez blasones de Pirosombra de draco"] = {
412779,
},
["Cinco blasones de Pirosombra de draco"] = {
412780,
},
["Quince blasones de Pirosombra de draco"] = {
412786,
},
["Talismán de inteligencia"] = {
412909,
},
["Grímpola de Leyenda carmesí"] = {
412912,
},
["Indumentaria: Ropas soleadas de vagabundo"] = {
412949,
},
["Indumentaria: Ropas acuáticas de vagabundo"] = {
412950,
},
["Indumentaria: Ropas ciruela de vagabundo"] = {
412951,
},
["Indumentaria: Ropas desgastadas de vagabundo"] = {
412952,
},
["Indumentaria: Ropas anaranjadas de vagabundo"] = {
412953,
},
["Indumentaria: Ropas de camuflaje de vagabundo"] = {
412954,
},
["Indumentaria: Ropas profundas de vagabundo"] = {
412955,
},
["Indumentaria: Ropas nubladas de vagabundo"] = {
412956,
},
["Indumentaria: Ropas verdeantes de vagabundo"] = {
412957,
},
["Indumentaria: Ropas vivaces de vagabundo"] = {
412958,
},
["Indumentaria: Ropas sepia de vagabundo"] = {
412960,
},
["Indumentaria: Ajuar soleado de errante"] = {
412966,
},
["Indumentaria: Ajuar acuático de errante"] = {
412967,
},
["Indumentaria: Ajuar ciruela de errante"] = {
412968,
},
["Indumentaria: Ajuar desgastado de errante"] = {
412969,
},
["Indumentaria: Ajuar anaranjado de errante"] = {
412970,
},
["Indumentaria: Ajuar de camuflaje de errante"] = {
412971,
},
["Indumentaria: Ajuar profundo de errante"] = {
412973,
},
["Indumentaria: Ajuar nublado de errante"] = {
412974,
},
["Indumentaria: Ajuar verdeante de errante"] = {
412975,
},
["Indumentaria: Ajuar vivaz de errante"] = {
412976,
},
["Indumentaria: Ajuar sepia de errante"] = {
412977,
},
["Talismán de maniquí"] = {
413025,
},
["Combinar llama"] = {
413033,
},
["Silbato de centinela"] = {
413061,
},
["Potenciar esencia espectral"] = {
413086,
},
["¡Trampa temporal!"] = {
413111,
},
["Realizando un ritual"] = {
413113,
417799,
},
["Reparar comisión de El Alba Argenta"] = {
413253,
},
["Destruir resguardo de Naxxramas"] = {
413328,
},
["[DNT] Say to Player"] = {
413359,
},
["Glifo de los Shath'yar"] = {
416125,
416137,
},
["Corazón de trueno"] = {
413419,
},
["Sombrero glacial"] = {
413490,
},
["Cubrehombros glaciales"] = {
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
["Calientasuelas polares"] = {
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
["Almófar Deliriohelado"] = {
413506,
},
["Manto Deliriohelado"] = {
413507,
},
["Guardarrenes Deliriohelado"] = {
413508,
},
["Leotardos Deliriohelado"] = {
413509,
},
["Chapines Deliriohelado"] = {
413510,
},
["Espada de guerra de Castel Darrow"] = {
413511,
},
["Daga de Darrow"] = {
413512,
},
["Protector de Villa Darrow"] = {
413513,
},
["Arrullo de Mirah"] = {
413514,
},
["Esquirla cambiante"] = {
413515,
},
["Yelmo de poder persistente"] = {
413516,
},
["Tocado de furia del cielo"] = {
413517,
},
["Fuerza de Menethil"] = {
413518,
},
["Arúspice de almas"] = {
413519,
},
["Rasguño de medianoche"] = {
413520,
},
["Colmillo de tejedor"] = {
413521,
},
["Sollozo de viuda"] = {
413522,
},
["Filo sombrío"] = {
413523,
},
["Edicto del cruzado redimido"] = {
413524,
},
["Crear gancho"] = {
413666,
},
["Guardar gancho"] = {
413668,
},
["Fragmento paracausal de Seschenal"] = {
413711,
418896,
},
["Distribuir equipo"] = {
413724,
},
["Persuasora nerubiana"] = {
413738,
},
["Filo de poderío profano"] = {
413739,
},
["Hacha de hueso partido"] = {
413740,
},
["El eructaplagas"] = {
413741,
},
["Brazales de venganza"] = {
413742,
},
["Gema de los nerubianos"] = {
413743,
},
["El sueño final"] = {
413744,
},
["Caja torácica de ensamblaje con placas"] = {
413745,
},
["Hoja del serafín caído"] = {
413746,
},
["Ataduras del alma recolectada"] = {
413747,
},
["Corazón gélido atrapado"] = {
413748,
},
["La cara de la fatalidad"] = {
413749,
},
["Mirada helada de vermis de escarcha"] = {
413751,
},
["Mirada gélida de vermis de escarcha"] = {
413752,
},
["Ocaso de la perdición"] = {
413753,
},
["Vestido necrótico"] = {
413754,
},
["Guanteletes del Inflexible"] = {
413755,
},
["Botines de desplazamiento"] = {
413756,
},
["Apuesta con la muerte"] = {
413757,
},
["Cinturón del Mentor"] = {
413758,
},
["Brazo de servo recolocado"] = {
413759,
},
["Suelas perdidas de Lucien"] = {
413761,
},
["Embozo de magia prohibida"] = {
413788,
},
["Grano apestado"] = {
413824,
},
["Pterrordáctilo escarlata"] = {
413825,
},
["Grifo del puerto"] = {
413827,
},
["Revelar pergamino antiguo"] = {
413869,
413906,
},
["Identificar casco"] = {
413876,
},
["Identificar sobrehombros"] = {
413877,
},
["Identificar pechera"] = {
413878,
},
["Identificar brazales"] = {
413879,
},
["Identificar guanteletes"] = {
413880,
},
["Identificar cinturón"] = {
413881,
},
["Identificar leotardos"] = {
413882,
},
["Identificar botas"] = {
413883,
},
["Manto glacial peculiar"] = {
413903,
},
["Extraer esencia perdida en el tiempo"] = {
413920,
},
["Denuedo"] = {
413922,
},
["Profanar con tela maldita"] = {
414097,
},
["Profanar con cuero languidecido"] = {
414098,
},
["Profanar con escamas plagadas"] = {
414099,
},
["Profanar con metal no-muerto"] = {
414100,
},
["Casco de pensar trucado"] = {
414103,
},
["Purificar casco"] = {
414105,
},
["Purificar hombros"] = {
414106,
},
["Purificar pechera"] = {
414107,
},
["Purificar brazales"] = {
414108,
},
["Purificar guanteletes"] = {
414109,
},
["Purificar cinturón"] = {
414110,
},
["Purificar leotardos"] = {
414111,
},
["Purificar botas"] = {
414112,
},
["Apretadores de Raíz Oscura"] = {
414250,
},
["Lobo de guerra blanco"] = {
414316,
},
["Grifo negro voraz"] = {
414323,
},
["Albatros de garfas doradas"] = {
414324,
418938,
},
["Dragón de tormenta vil"] = {
414326,
418941,
},
["Can de azufre"] = {
414327,
},
["Gigante perfeccionado"] = {
414328,
418890,
},
["Vencedor vinculado a la Plaga"] = {
414334,
},
["Ídolo de Ohn'ahra"] = {
414338,
},
["Rusziona"] = {
414377,
},
["Piedra de vuelo de tormenta resonante"] = {
414380,
},
["Belastrasza"] = {
414428,
},
["Bumazulín"] = {
414533,
},
["Metronógrafo de Melly"] = {
414551,
},
["Tela maldita"] = {
414564,
},
["Cuero languidecido"] = {
414565,
},
["Escamas plagadas"] = {
414566,
},
["Metal no-muerto"] = {
414567,
},
["Pateacubos"] = {
414590,
},
["Fragmento paracausal de Sulfuras"] = {
414856,
418894,
},
["Fragmento paracausal de Val'Anyr"] = {
414872,
418892,
},
["Fragmento paracausal de Martillo Maldito"] = {
414928,
418898,
},
["Princesa Vorquistrasza"] = {
414934,
},
["Golpes de guerra"] = {
414936,
},
["Adorno ilusorio: Sueños"] = {
414946,
},
["Zhusadormu"] = {
414962,
},
["Fragmento paracausal de Azzinoth"] = {
414968,
418899,
},
["Zalethgos"] = {
414973,
},
["Blasón de ensueño de vástago encantado"] = {
414985,
},
["Enjambrista real"] = {
414986,
},
["Blasón de ensueño de vermis encantado"] = {
414988,
},
["Blasón de ensueño de Aspecto encantado"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Fragmento paracausal de la Agonía de Escarcha"] = {
415006,
418897,
},
["Muerte encarnada"] = {
415130,
},
["Gafas de sol doradas periódicas"] = {
415163,
},
["Metronógrafo de Melly++"] = {
415175,
},
["Ritual de embrujamiento"] = {
415213,
},
["Fragmento paracausal de Aletatrueno, hoja húmeda del Buscamareas"] = {
415284,
418893,
},
["Vestimentas del reparador de fallas"] = {
415497,
},
["Poción de sanación de la Caminasueños"] = {
415569,
415628,
},
["Destino confinado"] = {
421662,
},
["Destino confinado superior"] = {
415613,
},
["Tal como estaba previsto"] = {
415646,
},
["Poción de sueños fulminantes"] = {
423414,
},
["Armadura ceremonial de Valhalas"] = {
415811,
},
["Camisote de disciplina"] = {
415814,
},
["Ropas de dador de vida"] = {
415823,
},
["Ropas decorosas"] = {
415824,
},
["Ofrenda del lobo de guerra blanco"] = {
415887,
},
["Té de flor de paz durmiente"] = {
416001,
},
["Devoción soñadora"] = {
416047,
},
["Ofrenda del grifo negro voraz"] = {
416104,
},
["Bandeja de fiesta portátil"] = {
416145,
416149,
},
["Piedra de alma de lord Pesadilla"] = {
416229,
},
["Grimorio de diablillo vil de fuego infernal"] = {
416330,
},
["Grimorio de diablillo vil tocado por el Vacío"] = {
416336,
},
["Grimorio de diablillo vil timador"] = {
416339,
},
["Grimorio de diablillo maligno"] = {
416344,
},
["Grimorio de diablillo de fuego oscuro"] = {
416352,
},
["Grimorio de diablillo escarcha vil"] = {
416360,
},
["Grimorio de diablillo de fuego aterrador"] = {
416364,
},
["Grimorio de diablillo de vínculo abisal"] = {
416366,
},
["Grimorio de diablillo llamarada vil"] = {
416368,
},
["Corazón onírico humeante"] = {
416560,
},
["Corazón onírico cinéreo"] = {
416561,
},
["Corazón onírico llameante"] = {
416562,
},
["Corazón onírico atormentado"] = {
416563,
},
["Corazón onírico glauco"] = {
416565,
},
["Hoja corta intrépida"] = {
416682,
},
["Hoja corta valerosa"] = {
416683,
},
["Nexo aterramagos"] = {
416684,
},
["Pistola de fuego y humo"] = {
416685,
},
["Vigía de tormenta"] = {
416686,
},
["Guardián sagrado"] = {
416687,
},
["Cercenadora de icor"] = {
416688,
},
["Cachiporra Calapetra"] = {
416689,
},
["Guía de errante"] = {
416690,
},
["Purificador reformado"] = {
416691,
},
["Sombrero de cuero santificado"] = {
416692,
},
["Colocar antorcha de la cosecha"] = {
416791,
},
["Armonización con el Sueño"] = {
416877,
426871,
426931,
426932,
426933,
},
["Fyr'alath, la Rajasueños"] = {
417000,
420248,
},
["Escamapiedra profética"] = {
417050,
417356,
},
["Ira de Fyr'alath"] = {
417131,
},
["Uñagrieta ancestral"] = {
417245,
},
["Reloj de arena acelerador"] = {
417449,
},
["Astutín"] = {
417464,
},
["Semilla del Sueño gigante"] = {
425848,
},
["Ritual del manáfago fauces del Vacío"] = {
417510,
},
["Grimorio de manáfago de Xoroth"] = {
417529,
},
["Gambito de ladrón temporal"] = {
417534,
417545,
},
["Grimorio de manáfago antoran"] = {
417546,
},
["Grimorio de caninovil voraz"] = {
417547,
},
["Estandarte humeante de los Aspectos"] = {
417591,
},
["Cristal de minutos"] = {
417592,
},
["Celada cuántica"] = {
417639,
},
["Semilla del Sueño pequeña"] = {
425872,
},
["Semilla del Sueño carnosa"] = {
425871,
},
["Juntarlo todo"] = {
417775,
},
["Jinete de la tormenta de Algar"] = {
417888,
},
["Piedra de Tyr resonante"] = {
417939,
417959,
},
["Sobrehombros cuánticos"] = {
417963,
},
["Guantes cuánticos"] = {
417964,
},
["Pechera cuántica"] = {
417965,
},
["Piernas cuánticas"] = {
417966,
},
["Espada cuántica"] = {
1286293,
},
["Maza cuántica"] = {
1286292,
},
["Hacha cuántica"] = {
1286291,
},
["Espada magna cuántica"] = {
1286290,
},
["Gran hacha cuántica"] = {
1286289,
},
["Gran martillo cuántico"] = {
1286288,
},
["Bastón cuántico"] = {
1286287,
},
["Arma de asta cuántica"] = {
1286277,
},
["Arco cuántico"] = {
1286286,
},
["Ballesta cuántica"] = {
1286285,
},
["Arma de fuego cuántica"] = {
1286284,
},
["Cuchillo cuántico"] = {
1286283,
},
["Nudillos cuánticos"] = {
1286282,
},
["Gujas de guerra cuánticas"] = {
417988,
1286281,
},
["Varita cuántica"] = {
1286280,
},
["Enfoque cuántico"] = {
1286279,
},
["Escudo cuántico"] = {
1286278,
},
["Prole cuernozarza"] = {
418029,
},
["Grugl'dan"] = {
418036,
},
["Jeepers"] = {
418038,
},
["Ruinascombro"] = {
418039,
},
["Matabot 9000"] = {
418041,
},
["Cría de guerra obsidiana"] = {
418045,
},
["N'rubí"] = {
418050,
},
["Espejo del mañana fracturado"] = {
418527,
},
["Pattie"] = {
418078,
},
["Tobias"] = {
418079,
},
["Bala de cañón de Kul Tiras"] = {
418088,
},
["Armadura de placas del vengador de la Luz"] = {
418179,
},
["Armamento del vengador de la Luz"] = {
418181,
},
["Secretos del culto sin nombre"] = {
418182,
},
["Hojas de ónice de sangre"] = {
418183,
},
["Vermis arbórea auspiciosa"] = {
418286,
},
["Polvo somnoliento"] = {
418336,
},
["Boffins"] = {
418357,
},
["Conducto verdeante"] = {
418410,
418579,
},
["Crear tablilla"] = {
418446,
},
["Marra de relojería"] = {
418448,
},
["Traición dentada"] = {
418454,
},
["Teletransportándose al Vindicaar"] = {
418549,
},
["19.º aniversario de WoW"] = {
418563,
},
["Transformándose"] = {
418584,
},
["Riendas cuánticas"] = {
418593,
},
["Llevando las gafas de sol de Pedgi"] = {
418826,
},
["Capacete de belicista"] = {
418848,
},
["Toga de belicista"] = {
418849,
},
["Destripadora de belicista"] = {
418850,
},
["Quijotes de belicista"] = {
418859,
},
["Musleras de belicista"] = {
418860,
},
["Leotardos de belicista"] = {
418861,
},
["Cimera de belicista"] = {
418866,
},
["Gran yelmo de belicista"] = {
418867,
},
["Malla de anillas de belicista"] = {
418871,
},
["Borgoñota de belicista"] = {
418872,
},
["Coraza de belicista"] = {
418874,
},
["Pacificadora de Valhalas"] = {
418876,
},
["Tajacora de Valhalas"] = {
418877,
},
["Tabardo utópico"] = {
418878,
},
["Lápida alzada"] = {
418879,
},
["Brazo de Horror Desconocido"] = {
418880,
},
["Reloj de arena de los titanes"] = {
418881,
},
["Hoja corta de vigía de los titanes"] = {
418882,
},
["Correa de can de azufre"] = {
418883,
},
["Escudo de subyugador"] = {
418884,
},
["Sistema de cierre con bordes de acero"] = {
418885,
},
["Parásito Dentado"] = {
418886,
},
["Riendas del vencedor vinculado a la Plaga"] = {
418887,
},
["Riendas del grifo negro voraz"] = {
418888,
},
["Espaldares del señor del fuego"] = {
418891,
421695,
421697,
421698,
421699,
421706,
421707,
421708,
421710,
421711,
421712,
421714,
421715,
421716,
421717,
421718,
421719,
421720,
421721,
421722,
421723,
421724,
421725,
421726,
421728,
421729,
421731,
421732,
421733,
421734,
421736,
421737,
421738,
421739,
},
["Fragmento paracausal de Shalamayne"] = {
418895,
},
["Cañón de mano sobrecargado"] = {
418900,
},
["Balista del norte"] = {
418903,
},
["Cercenadora de jingoísta"] = {
418906,
},
["Toga de jingoísta"] = {
418907,
},
["Quijotes de jingoísta"] = {
418916,
},
["Musleras de jingoísta"] = {
418917,
},
["Leotardos de jingoísta"] = {
418918,
},
["Caperuza de jingoísta"] = {
418922,
},
["Cimera de jingoísta"] = {
418923,
},
["Gran yelmo de jingoísta"] = {
418924,
},
["Loriga de jingoísta"] = {
418925,
},
["Borgoñota de jingoísta"] = {
418929,
},
["Coraza de jingoísta"] = {
418930,
},
["Cuerno del lobo de guerra blanco"] = {
418934,
},
["Mazo herético"] = {
418935,
},
["Cercenadora de corazones"] = {
418936,
},
["Mano del Orden"] = {
418937,
},
["Fragmentadora rebosavil"] = {
418942,
},
["Arma de asta imbuida de vileza"] = {
418943,
},
["Indumentaria: Armadura ceremonial de Valhalas"] = {
418944,
},
["Indumentaria: Ropas de dador de vida"] = {
418945,
},
["Indumentaria: Camisote de disciplina"] = {
418946,
},
["Indumentaria: Ropas decorosas"] = {
418947,
},
["Regulador de proyección de energía"] = {
418948,
},
["Cuchilla de energía"] = {
418949,
},
["Machacahuesos demoníaco"] = {
418951,
},
["Herramienta de retirada defectuosa"] = {
421659,
},
["Hoja maldita de la Plaga"] = {
418953,
},
["Garras de consunción"] = {
418954,
},
["Gran mazo marcado"] = {
418956,
},
["Gran hacha vientohueso"] = {
418957,
},
["Gran arco contagiado"] = {
418958,
},
["Grímpola de corredor bronce"] = {
419002,
},
["Amuleto con joyas de Combatiente verdeante"] = {
419004,
},
["Sello con joyas de Combatiente verdeante"] = {
419005,
},
["Máscara resistente de Combatiente verdeante"] = {
419006,
},
["Pechera resistente de Combatiente verdeante"] = {
419007,
},
["Calzas resistentes de Combatiente verdeante"] = {
419008,
},
["Hombreras resistentes de Combatiente verdeante"] = {
419009,
},
["Guantes resistentes de Combatiente verdeante"] = {
419010,
},
["Botas resistentes de Combatiente verdeante"] = {
419011,
},
["Cubremuñecas resistentes de Combatiente verdeante"] = {
419012,
},
["Cinturón resistente de Combatiente verdeante"] = {
419013,
},
["Capucha de adamantita de Combatiente verdeante"] = {
419014,
},
["Malla de anillas de adamantita de Combatiente verdeante"] = {
419015,
},
["Leotardos de adamantita de Combatiente verdeante"] = {
419016,
},
["Cubrehombros de adamantita de Combatiente verdeante"] = {
419017,
},
["Guanteletes de adamantita de Combatiente verdeante"] = {
419018,
},
["Botines de adamantita de Combatiente verdeante"] = {
419019,
},
["Puños de adamantita de Combatiente verdeante"] = {
419020,
},
["Faja de adamantita de Combatiente verdeante"] = {
419021,
},
["Capa de tela salvaje de Combatiente verdeante"] = {
419022,
},
["Guerrera de tela salvaje de Combatiente verdeante"] = {
419023,
},
["Botines de tela salvaje de Combatiente verdeante"] = {
419024,
},
["Guantes de tela salvaje de Combatiente verdeante"] = {
419025,
},
["Caperuza de tela salvaje de Combatiente verdeante"] = {
419026,
},
["Leotardos de tela salvaje de Combatiente verdeante"] = {
419027,
},
["Hombreras de tela salvaje de Combatiente verdeante"] = {
419028,
},
["Fajín de tela salvaje de Combatiente verdeante"] = {
419029,
},
["Braciles de tela salvaje de Combatiente verdeante"] = {
419030,
},
["Guardabrazos de draconio de Combatiente verdeante"] = {
419031,
},
["Coraza de draconio de Combatiente verdeante"] = {
419032,
},
["Guanteletes de draconio de Combatiente verdeante"] = {
419033,
},
["Grebas de draconio de Combatiente verdeante"] = {
419034,
},
["Yelmo de draconio de Combatiente verdeante"] = {
419035,
},
["Espaldares de draconio de Combatiente verdeante"] = {
419036,
},
["Escarpes de draconio de Combatiente verdeante"] = {
419037,
},
["Guardarrenes de draconio de Combatiente verdeante"] = {
419038,
},
["Medallón de Combatiente verdeante"] = {
419039,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
