local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Polimorfia"] = {
118,
12824,
12825,
12826,
29124,
},
["Ralentizar"] = {
11436,
13747,
18972,
19137,
22356,
24415,
1236220,
1240686,
1303350,
},
["Desbloqueo de Khadgar"] = {
10165,
10166,
},
["Disipar magia"] = {
19476,
21076,
},
["Ráfaga Arcana"] = {
568,
},
["Conjurar comida"] = {
10144,
10145,
},
["Empapar magia"] = {
8450,
8451,
10173,
10174,
},
["Rejuvenecimiento"] = {
28722,
28723,
1219706,
1219707,
1219708,
},
["Regeneración"] = {
401417,
456485,
},
["Invisibilidad"] = {
23452,
1227700,
},
["Amplificar magia"] = {
8455,
10169,
10170,
},
["Marca del cazador"] = {
1130,
14323,
14324,
14325,
1213268,
},
["Deflagración Arcana"] = {
1449,
1300992,
8437,
8438,
8439,
9433,
10201,
10202,
11975,
13745,
15253,
15453,
19712,
21073,
22271,
22460,
22938,
23413,
25679,
26192,
26643,
27989,
28450,
30096,
368186,
441454,
449907,
1231648,
1235421,
1241325,
1242252,
1294442,
1304398,
},
["Intelecto Arcano"] = {
10156,
10157,
16876,
364161,
},
["Escudo de maná"] = {
1463,
8494,
8495,
10191,
10192,
10193,
17740,
17741,
412116,
412118,
412120,
412121,
412122,
412123,
},
["Lluvia"] = {
1510,
14294,
14295,
22908,
},
["Bengala"] = {
1543,
1279692,
},
["Enfurecer"] = {
3019,
},
["Esfumar"] = {
24699,
24700,
},
["Resurrección"] = {
1294281,
},
["Contrahechizo"] = {
15122,
19715,
20537,
20788,
1233255,
},
["Velocidad"] = {
23451,
23978,
1286345,
},
["Multidisparo"] = {
14443,
18651,
20735,
21390,
1286183,
},
["Deshacer maldición"] = {
15729,
30281,
},
["Fuego estelar"] = {
2912,
8949,
8950,
8951,
9875,
9876,
21668,
463285,
},
["Tiro Arcano"] = {
3044,
14281,
14282,
14283,
14284,
14285,
14286,
14287,
},
["Fuego rápido"] = {
3045,
},
["Conjurar jade de maná"] = {
3552,
},
["Teletransporte a: Ventormenta"] = {
3561,
},
["Teletransporte a: Forjaz"] = {
3562,
},
["Teletransporte a: Entrañas"] = {
3563,
},
["Teletransporte a Darnassus"] = {
3565,
},
["Teletransporte a: Cima del Trueno"] = {
3566,
},
["Teletransporte a: Orgrimmar"] = {
3567,
},
["Invocar a espíritu de viejo"] = {
3652,
},
["Teletransporte"] = {
20682,
},
["Disparo de concusión"] = {
5116,
17174,
22914,
27634,
},
["Drenar maná"] = {
17008,
17243,
17682,
},
["Misiles Arcanos"] = {
7269,
7270,
8416,
8417,
8418,
8419,
10211,
10212,
10273,
10274,
15735,
15736,
15790,
15791,
22272,
22273,
25346,
31751,
1303498,
1303499,
},
["Toque curativo"] = {
28848,
},
["Conjurar agua"] = {
10138,
10139,
10140,
},
["Armadura de mago"] = {
6117,
22782,
22783,
},
["Ojo de águila"] = {
6197,
},
["Golpe decisivo"] = {
455987,
455989,
457191,
457612,
461330,
},
["Silencio"] = {
1224125,
},
["Rayo polimórfico"] = {
6965,
},
["Exponer debilidad"] = {
23577,
23578,
},
["Misil Arcano"] = {
7268,
1308937,
},
["Recombobular"] = {
27677,
},
["Onda inferior de curación"] = {
28850,
},
["Ensanchar"] = {
24109,
},
["Fantasma"] = {
440072,
441739,
},
["Fuegolunar"] = {
8927,
8928,
8929,
9833,
9834,
9835,
15788,
15798,
20690,
21669,
22206,
23380,
24957,
27737,
},
["Conjurar citrino de maná"] = {
10053,
},
["Conjurar rubí de maná"] = {
10054,
},
["Invisibilidad superior"] = {
10228,
16380,
},
["Fragmentos estelares"] = {
10797,
19296,
19299,
19302,
19303,
19304,
19305,
22822,
22823,
27636,
},
["Explosión Arcana"] = {
10833,
16067,
22893,
22920,
22940,
24857,
42896,
400573,
400574,
400586,
1214029,
1239696,
1239697,
1239699,
1239700,
1300176,
1300177,
},
["Sutileza Arcana"] = {
11210,
},
["Concentración Arcana"] = {
11213,
},
["Enfoque Arcano"] = {
11222,
17633,
},
["Mente Arcana"] = {
11232,
},
["Protección Arcana"] = {
21892,
},
["Portal: Forjaz"] = {
11416,
},
["Portal: Orgrimmar"] = {
11417,
},
["Portal: Entrañas"] = {
11418,
},
["Portal: Darnassus"] = {
11419,
},
["Portal: Cima del Trueno"] = {
11420,
},
["Maleficio"] = {
457326,
},
["Poder Arcano"] = {
12042,
},
["Evocación"] = {
12051,
1303599,
},
["Conjuro libre"] = {
12536,
16246,
},
["Efecto de curación polimorfia"] = {
12939,
},
["Crecer"] = {
16711,
24244,
1266369,
},
["Reflejar Fuego y Arcano"] = {
13022,
},
["Precisión"] = {
29438,
},
["ADM"] = {
13716,
},
["Descarga Arcana"] = {
13748,
13901,
15124,
15230,
15254,
15451,
15979,
20720,
20829,
25055,
1240682,
1241506,
1327506,
},
["Subidón de adrenalina"] = {
28753,
},
["Portal de invocación de la princesa"] = {
13912,
},
["Disparo de distracción"] = {
14274,
15629,
15630,
15631,
15632,
20736,
},
["Invocar"] = {
22995,
},
["Invocar a veterano Puño Negro"] = {
15792,
},
["Invocar a tejedor de tinieblas Puño Negro"] = {
15794,
},
["Ataque de Nefarius 000"] = {
16070,
},
["Caos cromático"] = {
16337,
},
["Descarga Arcana cargada"] = {
16570,
},
["Maldición de Shahram"] = {
16597,
},
["Voluntad de Shahram"] = {
16598,
},
["Bendición de Shahram"] = {
16599,
},
["Poder de Shahram"] = {
16600,
},
["Puño de Shahram"] = {
16601,
},
["Shahram"] = {
16604,
16606,
},
["Brebaje especial"] = {
16712,
},
["Fantasmín"] = {
16713,
},
["Devorar magia"] = {
17012,
},
["Resistir al Arcano"] = {
17175,
},
["Invocar espectro ilusorio"] = {
17231,
},
["Invocar a fusilero carmesí"] = {
17279,
},
["Dominación"] = {
17405,
1222581,
},
["Cachava del explotador"] = {
17494,
},
["Reducir coste de maná: Arcano"] = {
17915,
},
["Ilusión Escarlata"] = {
17961,
},
["Resistir a todo"] = {
18114,
},
["Maldición del centauro vengativo"] = {
18159,
},
["Fuerza de Arko'narin"] = {
18163,
},
["Regeneración de maná aumentada"] = {
18378,
18379,
20959,
21359,
21360,
21361,
21362,
21363,
21364,
21365,
21366,
21618,
21619,
21620,
21621,
21622,
21623,
21624,
21625,
21626,
21627,
21628,
21629,
21630,
21631,
21632,
21633,
21634,
21635,
21636,
21637,
21638,
21639,
21640,
21641,
21642,
21643,
21644,
23212,
23795,
25114,
25115,
26647,
},
["Explosión desmontadora"] = {
18396,
},
["Contrahechizo: silenciado"] = {
18469,
1329552,
},
["Maldición de Hakkar"] = {
18502,
},
["Teletransporte a: Claro de la Luna"] = {
18960,
},
["Capa de escamas de Onyxia"] = {
22684,
},
["Aura de disparo certero"] = {
19506,
20905,
20906,
1299346,
1299348,
},
["Refracción de Sombras y Escarcha"] = {
19595,
},
["Maldición de Shazzrah"] = {
19713,
461343,
465194,
465195,
},
["Atenuar magia"] = {
19714,
},
["Bomba Arcana"] = {
462664,
466283,
},
["Invocar a legionarios Alanegra"] = {
19824,
},
["Invocar a guardián de Nefarian"] = {
19829,
},
["Invocar crías de Onyxia"] = {
20171,
},
["Refracción mágica"] = {
20223,
20619,
},
["Estrella caída"] = {
20687,
26540,
},
["Escudo de poder 500"] = {
20705,
},
["Aliento de arena"] = {
20716,
20717,
},
["Daño de espinas +3"] = {
20886,
},
["Daño de espinas +2"] = {
20887,
},
["Daño de espinas +1"] = {
20888,
},
["Daño de espinas +4"] = {
20889,
},
["Refracción retorcida"] = {
21063,
},
["Escudo de daños"] = {
21075,
},
["Intelecto Arcano mejorado"] = {
21088,
},
["Aura de acometida"] = {
21091,
},
["Entereza mejorada"] = {
21093,
},
["Voluntad de Ragnaros"] = {
21134,
},
["Vacío Arcano"] = {
21147,
},
["Volar muñeco"] = {
21912,
},
["Desaparición de cebo de Gizlock"] = {
21934,
},
["Marca del elegido"] = {
21970,
},
["Enfoque de viento ruín"] = {
22008,
},
["Escudo elemental"] = {
22277,
22278,
22279,
22280,
22281,
},
["Poder del enjambre: bronce"] = {
22642,
},
["Brillantín (rojo)"] = {
22518,
},
["Brillantín (azul)"] = {
22576,
},
["Brillantín (verde)"] = {
22577,
463004,
},
["Brillantín (negro)"] = {
22578,
},
["Brillantín (naranja)"] = {
22579,
},
["Brillantín (amarillo)"] = {
22580,
},
["Brillantín (violeta)"] = {
22581,
},
["Llamada de Eskhandar"] = {
22648,
461990,
},
["Invocar a Eskhandar"] = {
22649,
463512,
},
["Elemental Arcano"] = {
22697,
},
["Invocar ráfagas de maná"] = {
22939,
},
["Portal de Immol'thar"] = {
22950,
},
["Portal de Shazzrah"] = {
23138,
23139,
461344,
},
["Aflicción del enjambre: bronce"] = {
23170,
},
["Parar tiempo"] = {
23171,
367699,
367701,
367719,
},
["Copia de Regeneración de maná aumentada"] = {
23211,
},
["Lapso de tiempo"] = {
23310,
23312,
},
["Polomorfia salvaje"] = {
23603,
},
["Detonación Arcana"] = {
23722,
467447,
},
["Voluntad de Hakkar"] = {
24178,
},
["Servant of Hakkar DND"] = {
24184,
},
["Resistencia Arcana"] = {
27540,
},
["Disfraz de pirata"] = {
24708,
24709,
},
["Disfraz de ninja"] = {
24710,
24711,
},
["Disfraz de gnomo paria"] = {
24712,
24713,
},
["Truco"] = {
24753,
},
["Disfraz de esqueleto"] = {
24723,
},
["Debilitar"] = {
1240750,
},
["Traje de murciélago"] = {
24732,
},
["Disfraz de fantasma"] = {
24735,
24736,
},
["Drisfaz de fuego fatuo"] = {
24740,
},
["Trucado o tratado"] = {
24755,
},
["Regeneración de maná y curación aumentadas"] = {
25116,
},
["Erupción Arcana"] = {
25672,
},
["Invocar demonio de maná"] = {
25681,
25682,
25683,
},
["Invocar demonios de maná"] = {
25684,
},
["Disyuncción mística"] = {
25768,
},
["Explosión de hechizo"] = {
25907,
1214279,
},
["Desertor"] = {
26013,
},
["Excavar"] = {
26381,
},
["Susurros de C'Thun"] = {
26195,
26197,
26198,
26258,
26259,
},
["Copia de Fuegolunar"] = {
26386,
},
["Brillantín (SinColor)"] = {
26388,
26390,
},
["Festividad: Teletransporte Lunar a capital: Ventormenta"] = {
26406,
},
["Festividad: Teletransporte Lunar a capital: Forjaz"] = {
26408,
},
["Festividad: Teletransporte Lunar a capital: Darnassus"] = {
26409,
},
["Festividad: Teletransporte Lunar a capital: Entrañas"] = {
26410,
},
["Festividad: Teletransporte Lunar a capital: Thunderbluff"] = {
26412,
},
["Festividad: Teletransporte Lunar a capital: Orgrimmar"] = {
26414,
},
["Festividad: Teletransporte a: Claro de la Luna"] = {
26448,
},
["Festividad: Teletransporte Lunar a: Darnassus"] = {
26450,
},
["Festividad: Teletransporte a: Claro de la Luna (uno mismo)"] = {
26451,
},
["Festividad: Teletransporte Lunar a: Forjaz"] = {
26452,
},
["Festividad: Teletransporte Lunar a: Orgrimmar"] = {
26453,
},
["Festividad: Teletransporte Lunar a: Ventormenta"] = {
26454,
},
["Festividad: Teletransporte Lunar a: Thunderbluff"] = {
26455,
},
["Festividad: Teletransporte Lunar a: Entrañas"] = {
26456,
},
["Reducción de 3% de maná"] = {
27514,
},
["Infusión cromática"] = {
27675,
},
["La tormenta furiosa"] = {
449934,
},
["Maná en oleada"] = {
27777,
},
["Obsequio de la naturaleza"] = {
27782,
27783,
27784,
27798,
},
["Copia de Portal: Undercity"] = {
28146,
},
["Detonaciones polimorfias"] = {
28406,
},
["Visión fantasmal"] = {
28469,
},
["Recolectar alma"] = {
28679,
},
["Rejuvenecimiento (OLD)"] = {
28724,
},
["Abrazo de la viuda"] = {
28732,
},
["No está ahí"] = {
28762,
},
["Transformed"] = {
29001,
29002,
29003,
},
["Glowy (iCoke Promotion)"] = {
29042,
},
["Maestro de los elementos"] = {
29077,
},
["Muñeco Pielpétrea"] = {
29154,
},
["Absorción mágica"] = {
29441,
},
["¡Te has transformado en zombi!"] = {
43869,
},
["Montar sobre vehículo"] = {
57346,
438487,
1251232,
},
["Zombi muere"] = {
61454,
},
["Aliento de bronce"] = {
366995,
367001,
367004,
367009,
},
["Aceleración temporal"] = {
367756,
367792,
},
["Descarga de bronce"] = {
367788,
367795,
367796,
},
["Putrefacción Arcana"] = {
370099,
},
["Destrozo ilusorio"] = {
370148,
1214777,
1214871,
},
["Runa de fortuna"] = {
370603,
384135,
},
["Tromba de misiles"] = {
400589,
467409,
1326083,
},
["Tromba Arcana"] = {
400610,
},
["Baliza temporal"] = {
400735,
},
["Sanación cronomántica"] = {
401405,
433455,
},
["Regeneración rápida"] = {
401460,
},
["Retroceder en el tiempo"] = {
401462,
},
["Llama viva"] = {
401556,
401558,
},
["Polimorfia curada"] = {
402010,
418334,
},
["Polimorfia salvaje"] = {
402686,
},
["Descarga de caos"] = {
403629,
},
["Carga de profundidad"] = {
403680,
403683,
404805,
404806,
},
["Eclipse"] = {
408248,
},
["Estado onírico"] = {
408258,
},
["Cadáver reventado"] = {
409423,
},
["Camuflaje de pacotilla"] = {
411993,
},
["Eliminar maldición superior"] = {
412113,
},
["Esclarecimiento"] = {
412324,
412325,
412326,
},
["Regeneración en masa"] = {
412510,
},
["Descarga de Fríoarcano"] = {
412532,
},
["En armonía"] = {
1259691,
},
["Piedra lunar golpeada por Fuego lunar"] = {
415003,
},
["Sin potencia"] = {
415004,
},
["Potenciado"] = {
415005,
},
["Oleada de estrellas"] = {
417157,
1280472,
},
["Brillantín (ojos negros rojizos)"] = {
420710,
},
["Espejismo del desierto"] = {
420818,
},
["Espejismo"] = {
420825,
1231629,
1231633,
},
["Traslación de espejismo"] = {
420843,
},
["Camino sin Pasos"] = {
421063,
421084,
},
["Oleada Arcana"] = {
425124,
},
["Preservación cronostática"] = {
436516,
436517,
443369,
},
["En traslación"] = {
428865,
},
["Descarga de Fuegotorvo"] = {
428878,
},
["Anomalía temporal"] = {
428885,
428888,
428895,
},
["Dije de escamas cambiante"] = {
429340,
},
["Lluvia de estrellas"] = {
429820,
439748,
439753,
439755,
439756,
449431,
457847,
1213250,
1271759,
1271898,
1286114,
1288390,
1294725,
1294728,
1300361,
},
["Fuego lunar"] = {
429823,
1270650,
1280468,
1316474,
1323651,
1331079,
},
["Regeneración de maná e índice de golpe con hechizos aumentados"] = {
430406,
},
["Causalidad enredada"] = {
432069,
},
["Desmantelar"] = {
435467,
442206,
},
["Conjurar amuletos de comprensión"] = {
435849,
},
["Dije de sangre de tigre"] = {
436377,
},
["Protocolo de defensa: adiós"] = {
436534,
},
["Transformación de piloto de robot (rojo)"] = {
438505,
},
["Transformación de piloto de robot (azul)"] = {
438602,
},
["Transformación de piloto de robot (verde)"] = {
438603,
},
["Transformación de piloto de robot (gris)"] = {
438604,
},
["Crear agua de océano"] = {
443635,
},
["Concha prismática"] = {
445801,
},
["Misil de traslación"] = {
448809,
},
["Rugido del Sueño"] = {
446706,
},
["Aguas revitalizantes"] = {
446783,
446785,
446786,
446792,
},
["Dispel Shadows (DNT)"] = {
449010,
},
["Perspicacia repentina"] = {
450554,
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
["Altruista"] = {
456399,
},
["Fin de una época"] = {
456463,
1234320,
},
["Caras fundentes"] = {
456549,
},
["Esfumarse"] = {
1234595,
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
["Llamada del can del Núcleo"] = {
461267,
},
["T03 - Objeto - N2 - Druida - Restauración - Bonus 2P"] = {
467099,
},
["Perspicacia Arcana"] = {
467404,
},
["Deshaciendo el simulacro"] = {
468466,
},
["Ecos de traición"] = {
468784,
},
["Invocando"] = {
1221575,
},
["DNT"] = {
1302207,
1305122,
1305137,
1307660,
1307667,
1308019,
1309013,
1321337,
1321339,
1321343,
},
["Disfraz de fuego fatuo"] = {
470868,
},
["Resistencia a lo Arcano"] = {
1215514,
},
["Cronorrescate"] = {
1218699,
},
["Colmillos espectrales"] = {
1220836,
},
["Tela de araña maldita"] = {
1220843,
1220844,
1220845,
},
["Portal"] = {
1221051,
},
["Bengala encantada"] = {
1221416,
},
["Golpe soporífero"] = {
1231614,
},
["Soporífero"] = {
1231616,
},
["Ambición"] = {
1232043,
},
["Convergencia letal"] = {
1232244,
},
["Disparo de conmoción"] = {
1236191,
},
["Fantasmal"] = {
1238358,
},
["Drenar vitalidad"] = {
1240738,
},
["Expulsando maná"] = {
1240921,
1240938,
},
["Avería"] = {
1241329,
},
["Cascada Arcana"] = {
1241359,
},
["Explosión focal"] = {
1241501,
1241514,
},
["Maná rebotador"] = {
1241515,
1241523,
1241524,
},
["Resguardo Arcano"] = {
1241695,
},
["Transfusión"] = {
1242163,
},
["Poder eterno"] = {
1249119,
},
["Santuario de los shen'dorei"] = {
1253151,
},
["Aliento repugnante"] = {
1253722,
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
["Salvando a Fillion Brisallama"] = {
1258428,
1258429,
1258446,
},
["Erupción de maná"] = {
1259243,
},
["Coalescencia de maná"] = {
1259246,
},
["Leer línea Ley"] = {
1259705,
},
["Llevar venado"] = {
1260626,
1260639,
1260686,
},
["Maná succionado"] = {
1263284,
},
["Ráfaga de maná"] = {
1263333,
},
["Poder antiguo"] = {
1265634,
},
["Henchido de poder"] = {
1269428,
},
["Portal: Valanaar"] = {
1269466,
},
["Descomposición lunar"] = {
1270803,
},
["Expulsión lunar"] = {
1270830,
},
["Energizado"] = {
1270842,
},
["Ventilación lunar"] = {
1271100,
},
["Marca lunar"] = {
1271351,
1294888,
},
["Estrella en colapso"] = {
1271357,
1271414,
},
["Baluarte astral"] = {
1271632,
},
["Salva"] = {
1279715,
1279719,
1279721,
},
["Cólera Arcana"] = {
1280471,
1326079,
1326080,
1326081,
1326082,
},
["Llamada lunar"] = {
1280530,
},
["Rastro lunar"] = {
1280533,
},
["Golpe lunar"] = {
1280540,
},
["Mandato real"] = {
1288015,
1288016,
1288020,
1288021,
1288024,
},
["Baluarte umbrío"] = {
1288387,
},
["Cascada lunar"] = {
1288388,
1294848,
},
["Bombardeo lunar"] = {
1288389,
1288391,
1288392,
},
["Haz luciente"] = {
1288490,
1300821,
},
["Debilidad astral"] = {
1289131,
},
["Portal Arcano"] = {
1290875,
},
["Bendición de la pluma de Aviana"] = {
1292399,
},
["Percepción de archimagister"] = {
1293736,
},
["Velador"] = {
1293760,
},
["Guardia"] = {
1294331,
},
["Equipo de supervivencia de aviación"] = {
1294674,
},
["Impregnación lunar"] = {
1294683,
1294684,
1300678,
},
["Impregnar umbrío"] = {
1294690,
},
["Ojo de influencia"] = {
1297082,
},
["Teletransporte a: Dalaran"] = {
1297659,
1308652,
},
["[DNT] TEST - DELETE - Increased Mana Regen"] = {
1297685,
},
["Muchos"] = {
1298533,
},
["Brillantín (corcel de guerra no-muerto)"] = {
1298750,
},
["Al borde de la desesperación"] = {
1300140,
},
["Umbraluna"] = {
1300438,
},
["Derrame lunar"] = {
1300844,
1300846,
},
["Saturación lunar"] = {
1300875,
},
["Mente leída"] = {
1302206,
},
["Imbuido de fuerza"] = {
1302247,
},
["Mente tallada"] = {
1302342,
},
["Magia prohibida"] = {
1302360,
},
["Invocar manalino"] = {
1304455,
},
["Astraea's Promise UNUSED"] = {
1306691,
},
["Ira lunar"] = {
1306794,
1306811,
},
["Prisma de dualidad"] = {
1308132,
},
["Invocar compañero Arcano"] = {
1267189,
},
["Daño en el tiempo pasivo"] = {
1315859,
},
["Probabilidad de golpear con hechizos de criaturas modificada"] = {
1319206,
},
["Luna creciente"] = {
1319378,
},
["Celeridad de criaturas modificada"] = {
1319446,
},
["Vacío de maná"] = {
1324282,
},
["Escapada Arcana"] = {
1324306,
},
["Loromorfia"] = {
1300996,
},
["Furia Arcana"] = {
1301001,
},
["Invocar ánima Arcana"] = {
1301011,
},
["Encogido"] = {
1301019,
},
["Maldición de quillador"] = {
1301023,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
