local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Intro Conversation"] = {
245641,
245896,
247657,
247658,
247659,
247662,
247664,
247665,
248569,
251424,
251426,
251428,
251430,
251432,
251434,
251436,
251438,
251440,
253017,
263804,
263879,
263888,
264842,
266302,
267130,
267284,
267392,
267438,
267505,
268289,
270937,
270940,
270943,
270944,
270947,
270948,
271060,
271065,
271067,
271118,
271119,
271122,
271123,
271124,
271125,
271126,
271127,
271128,
271129,
271130,
271131,
271150,
271151,
271153,
271155,
271159,
271161,
272158,
272159,
272160,
272963,
272964,
272965,
272966,
272967,
273158,
273163,
273187,
273205,
273207,
273210,
273212,
273399,
273407,
273425,
273575,
273579,
273638,
273789,
273801,
273877,
273883,
274028,
274035,
274422,
274950,
274966,
275048,
275114,
275285,
275289,
275501,
275503,
275505,
275519,
275520,
275521,
275533,
275534,
275536,
275626,
275643,
276043,
276044,
276052,
276062,
276063,
276064,
276073,
276075,
276077,
276269,
276271,
276284,
276288,
276843,
276875,
276877,
277640,
281337,
281339,
281856,
281857,
306966,
306993,
306997,
318284,
326850,
327537,
327969,
327971,
328810,
329055,
329179,
329356,
329897,
330949,
331358,
331373,
331466,
331625,
332138,
332219,
332348,
332587,
333324,
333822,
335666,
336018,
},
["Outro Conversation"] = {
245643,
245897,
249021,
251425,
251427,
251429,
251431,
251433,
251435,
251437,
251439,
251441,
253016,
257081,
263805,
263880,
263890,
264843,
267131,
267285,
267393,
267439,
267506,
270941,
270942,
270945,
270946,
270950,
270951,
271061,
271064,
271066,
271152,
271154,
271156,
271158,
271160,
271162,
272161,
272162,
272163,
273160,
273165,
273188,
273206,
273208,
273211,
273213,
273400,
273410,
273426,
273576,
273580,
273639,
273793,
273802,
274029,
274037,
274423,
274953,
274967,
275088,
275115,
275286,
275290,
275627,
275645,
276270,
276273,
276285,
276287,
277642,
281347,
306967,
306994,
306999,
326852,
326861,
327538,
327970,
327972,
328811,
329057,
329180,
329357,
329899,
330950,
331361,
331374,
331467,
331626,
332139,
332220,
332349,
332589,
333823,
334426,
335667,
336019,
},
["Caster Revamp - Cast Sweep"] = {
245646,
},
["Ira del Vacío"] = {
245647,
245648,
245649,
245650,
245651,
1242956,
},
["Cajón de serpientes"] = {
245654,
},
["Vacío extensivo"] = {
245655,
245656,
426283,
430805,
},
["Colocando tableta"] = {
245666,
245667,
245668,
245669,
245670,
},
["Llamas de Khaz'goroth"] = {
245671,
245674,
245937,
},
["Caster Revamp - Cast Curse"] = {
245675,
},
["Caster Revamp - Cast Strong"] = {
245676,
},
["Invocar a Salamandra"] = {
245677,
},
["Caster Revamp - Cast Strong Up"] = {
245679,
},
["Conjunto: Atavío grabado con maná"] = {
245680,
},
["Caster Revamp - Cast Strong Out"] = {
245681,
},
["Caster Revamp - Cast Twist Up"] = {
245682,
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
["Sombra oscura"] = {
245687,
443346,
443352,
443362,
},
["Sujetar remo"] = {
245690,
250943,
278111,
},
["Invocar barrera frágil 1"] = {
245695,
},
["Door Visuals"] = {
245696,
},
["Arcane Shield Visual"] = {
245698,
},
["Legion Assault Scenario Quest Reset [DNT]"] = {
245699,
245700,
245701,
245702,
},
["Barrera arcana"] = {
245703,
246674,
262799,
263408,
263506,
264848,
264849,
271181,
271187,
298205,
301404,
301407,
301416,
302611,
308948,
352976,
367784,
378019,
382143,
384046,
385965,
405929,
427479,
427480,
462881,
463905,
1231726,
1243656,
1249667,
1250927,
1258558,
1262564,
},
["Golpe ruin"] = {
245706,
246660,
246671,
254578,
254579,
254581,
},
["Entrenamiento de cuernoatroz - Abandono de vehículo"] = {
245711,
},
["Cancelar infusiones"] = {
245713,
},
["Invocar barrera frágil 2"] = {
245714,
},
["Abrir barrera"] = {
245716,
245717,
},
["Herida oscura"] = {
245722,
254582,
},
["Cazacielos de Ventormenta"] = {
245723,
},
["Interceptor de Orgrimmar"] = {
245725,
},
["Abandonar auras"] = {
245726,
252910,
},
["Emergencia de moda."] = {
245730,
},
["Camera: Test - IGC"] = {
245732,
},
["Instrucción de cuernoatroz - Completar misión"] = {
245733,
},
["Marchitamiento oscuro"] = {
245735,
249080,
},
["Desgarro del Vacío"] = {
245736,
254583,
260199,
274242,
277525,
293931,
309894,
309997,
317021,
},
["Salto de las sombras"] = {
245738,
245741,
245742,
254143,
254144,
254151,
254585,
254586,
254587,
387673,
387680,
387693,
387698,
1234231,
1234232,
1234235,
1247078,
1247115,
1247117,
},
["¡Elegante!"] = {
245743,
},
["Inkrot Transmog Test Spell"] = {
245755,
},
["AI Cast"] = {
245758,
245892,
248161,
249811,
251360,
277683,
281464,
286075,
291551,
292582,
292957,
298071,
310053,
311257,
311258,
311259,
315621,
315632,
317527,
319372,
329358,
334306,
341334,
},
["Tentempiés de Nomi"] = {
245760,
},
["Nomi Snacks Visual"] = {
245761,
},
["Esencia de la Protectora"] = {
245764,
253875,
},
["Embate del Vacío"] = {
245766,
245773,
},
["Brote oscuro"] = {
245774,
245775,
},
["Fuegos artificiales de la línea de partida"] = {
245776,
},
["Pod Spawn Transition Cosmetic Missile"] = {
245777,
245785,
},
["Efusión umbría"] = {
245778,
245780,
},
["Oleada de vida"] = {
245781,
245782,
245786,
253874,
254506,
255079,
},
["Movimiento oscuro"] = {
245783,
245784,
245789,
254070,
254071,
254072,
},
["Defensas endurecidas"] = {
245788,
},
["Pod Retreat Transition Cosmetic Missile"] = {
245791,
245793,
},
["Arpón del Vacío"] = {
245795,
245796,
245797,
},
["Residuo oscuro"] = {
245799,
1233105,
},
["Oscuridad devastadora"] = {
245800,
245801,
245802,
245803,
245806,
},
["Pergamino del clamavacío"] = {
245805,
},
["Flanqueo umbrío"] = {
245819,
245820,
245821,
245829,
245837,
247245,
247246,
},
["Pesadilla ineludible"] = {
245822,
},
["Sean's Test Spell"] = {
245828,
},
["Poder del loa rana"] = {
245831,
245832,
265126,
265128,
},
["Abandonar de un salto"] = {
245833,
265670,
274956,
},
["Broken Shore Nether Portal onDeath [DNT]"] = {
245834,
245846,
},
["Inmunidad a Flanqueo umbrío"] = {
245840,
},
["Caster Revamp - Warlock Ready"] = {
245841,
},
["Caster Revamp - Mage Ready"] = {
245843,
},
["Temporizador de Tictac"] = {
245845,
},
["Cancelar Temporizador de Tictac"] = {
245847,
},
["Caster Revamp - Druid Ready"] = {
245848,
},
["Caster Revamp - Shaman Ready"] = {
245849,
},
["Activar la misión Santuario de Dragones Esmeralda"] = {
245850,
},
["Machaque de estómago"] = {
245852,
245855,
},
["Caster Revamp - Priest1 Ready"] = {
245853,
},
["Caster Revamp - Priest2 Ready"] = {
245854,
},
["Atrapapesadillas"] = {
245863,
245865,
},
["Misión de lanzamiento: Clamacolmillos Sk'eth"] = {
245867,
},
["Salto oscuro"] = {
245875,
245880,
245886,
273657,
273658,
324842,
324849,
1215313,
},
["Naufragio del Libación"] = {
245876,
245878,
},
["Estallido devastador"] = {
245879,
248395,
252097,
},
["Planetary Shift"] = {
245881,
245887,
},
["Exudar veneno"] = {
245883,
},
["Golpe electrizante"] = {
245884,
283013,
309757,
},
["Tormenta de las sombras"] = {
245888,
245889,
245890,
245891,
254288,
254289,
254290,
254291,
272535,
277142,
329783,
329787,
},
["The Libation's Landing - Abandon"] = {
245893,
},
["Canal vil Omni"] = {
245899,
248706,
},
["Bomba del Vacío"] = {
245903,
246026,
247175,
247176,
247180,
247197,
404027,
404033,
404035,
404040,
404042,
404046,
404048,
404059,
404060,
404062,
404167,
1220962,
1248138,
1248219,
},
["Ejército espectral de Norgannon"] = {
245904,
245906,
245908,
245909,
245910,
245921,
246366,
},
["Restos fundidos"] = {
245905,
245916,
},
["Forjado en llamas"] = {
245911,
},
["Llamas encendidas"] = {
245912,
},
["Aislado"] = {
245914,
},
["Salto de precisión"] = {
245925,
245929,
245974,
245976,
},
["Gran asalto"] = {
245932,
245936,
245986,
247155,
},
["Earthquake Camera Shake"] = {
245935,
246247,
},
["Determinación de Kruul"] = {
245941,
},
["Paracaídas de mala calidad"] = {
245942,
},
["Pésimo paracaídas"] = {
245943,
},
["Broken Shore Nether Portal Daily [DNT]"] = {
245944,
},
["Descompresión rápida"] = {
245946,
245950,
245954,
},
["Reducción del daño del jefe de mundo"] = {
245948,
1308596,
1308726,
},
["Descenso imprudente"] = {
245952,
},
["Invocar ascua potenciada"] = {
245955,
245956,
245957,
},
["Empowered Ember Cosmetics"] = {
245958,
},
["Teleport Disconnected Highmountain Scenario Player"] = {
245959,
},
["Erupción llameante potenciada"] = {
245960,
},
["[DNT] General Trigger 1 If Quest Complete"] = {
245961,
},
["Chisme de Santuario de Dragones Rojo completo."] = {
245962,
},
["Chisme de Santuario de Dragones Negro completo."] = {
245963,
},
["Chisme de Santuario de Dragones Verde completo."] = {
245964,
},
["Chisme de Santuario de Dragones Azul completo."] = {
245965,
},
["Disipar ilusión"] = {
245966,
312596,
312616,
312701,
312716,
315737,
321213,
321435,
351205,
},
["Tabla tambaleante"] = {
245968,
279979,
279980,
279982,
279985,
},
["Taza de agua"] = {
245972,
},
["Dos tazas de agua"] = {
245975,
},
["Ordenar a corredores"] = {
245979,
1279528,
},
["Corredores directos"] = {
245980,
},
["Hunted Phase Aura"] = {
245982,
},
["Sudario oscuro"] = {
245985,
260237,
325476,
335141,
335142,
1282588,
},
["Brillo resplandeciente"] = {
245988,
},
["Orbe arcano"] = {
245991,
246029,
252182,
288111,
288118,
298781,
298782,
298783,
298786,
304974,
342144,
342145,
342147,
342155,
343418,
343419,
343424,
343425,
385970,
385981,
386088,
440458,
440552,
1225176,
1225187,
1225395,
1225397,
1225402,
1235151,
},
["Llamarada agostadora"] = {
245993,
245994,
245995,
246036,
},
["Escudo arcano"] = {
246001,
249132,
268048,
304788,
352555,
377317,
390625,
1231051,
1231191,
1264674,
1264675,
1270913,
1270914,
},
["Desvío de orbe arcano"] = {
246005,
},
["Entrega vil"] = {
246009,
},
["Arcane Orb Volleyball 1"] = {
246010,
},
["Arcane Orb Volleyball 2"] = {
246011,
},
["Restaurar salud"] = {
246012,
357514,
358106,
358107,
358108,
},
["Eliminación de Sudario umbrío"] = {
246013,
},
["Invocar botín capturado"] = {
246015,
},
["Botín capturado - Visual"] = {
246017,
246018,
246020,
},
["Botella rota"] = {
246021,
279087,
},
["8.0 Town Crier - Bell and Scroll"] = {
246022,
},
["Curso de entrenamiento - Marcar demosaurio"] = {
246024,
},
["Verdad indiscutible"] = {
246025,
},
["Instrucción de combate de cuernoatroz - Inmunidad"] = {
246028,
},
["Matriz cristalina"] = {
246031,
},
["Runa espiritual"] = {
246033,
},
["Puño de roca"] = {
246035,
},
["[DNT] General Trigger 99"] = {
246040,
262416,
1244115,
},
["Genérico - Automuerte instantánea - Sangrienta"] = {
246041,
},
["Kill Credit Speak to Romuul"] = {
246044,
},
["Kill Credit Vindicator's Stone History"] = {
246045,
},
["Consumo de esencia"] = {
246047,
247784,
273396,
},
["Bendición de Sargeras"] = {
246057,
},
["Eredar Spirit Death State"] = {
246059,
},
["Bolso de luchador - Splat"] = {
246061,
},
["Bolso de luchador - El Oso y la Doncella"] = {
246064,
},
["Vida salvaje brutal"] = {
246066,
},
["Bolso de luchador - Gran badabum"] = {
246067,
},
["Bolso de luchador - Ty'thar"] = {
246068,
},
["Fuegos artificiales de la puerta de carrera"] = {
246069,
1279765,
},
["Fuegos artificiales de la línea de llegada"] = {
246070,
},
["Bolso de luchador - Muecafilada"] = {
246071,
},
["Implosión catastrófica"] = {
246075,
},
["Configuración de artillería"] = {
246076,
},
["Invocar artillería"] = {
246078,
272111,
},
["Bolso de luchador - Abuelo Chiriflauta"] = {
246080,
},
["Aplicando bálsamo"] = {
246085,
376906,
431794,
},
["Power Word: Radiance (Sarah's Precast Missile Test)"] = {
246097,
},
["Ancla de laja vil"] = {
246098,
247700,
},
["Bolso de luchador - Meca-Bruce"] = {
246099,
},
["Bolso de luchador - Chapuzón y Bobalicón"] = {
246100,
},
["Reverse Ride ARTILLERY SPECIAL"] = {
246101,
},
["Montar artillería"] = {
246102,
},
["Bolso de luchador - Ro-Shambo"] = {
246104,
},
["Bolso de luchador - Joyatrón 3000"] = {
246106,
},
["Felslate Anchor - Cancel Aura"] = {
246107,
},
["Bolso de luchador - Mingus Cavaré"] = {
246108,
},
["Teletransportar cámara"] = {
246109,
},
["Sujetar ramo"] = {
246112,
},
["Naga Credit Dummy"] = {
246114,
},
["Ira bestial"] = {
246116,
1277711,
},
["Bolso de luchador - Héroe ciego"] = {
246119,
},
["Objeto - Cazador T20 Maestría de bestias 2P Activador de bonificación"] = {
246126,
},
["Remolino mortal"] = {
246127,
},
["Palma anuladora"] = {
246133,
246134,
246135,
246136,
259980,
259982,
259984,
1268916,
},
["Cover Spell - Delay Event"] = {
246142,
},
["Kill Credit - Event"] = {
246143,
},
["Cluster Bomb"] = {
246144,
},
["Estabulando"] = {
246145,
},
["Portal potenciado: Nathreza"] = {
246154,
246157,
},
["Ráfaga dispersiva"] = {
246156,
},
["Enjambre de murciélagos viles"] = {
246160,
},
["Mirada de destrucción"] = {
246161,
246162,
246171,
},
["Bombardeo de línea Ley"] = {
246169,
},
["Poderío de Argus"] = {
246172,
},
["Cólera vil"] = {
246173,
246296,
246297,
},
["Cristal sobrecargado"] = {
246174,
246184,
},
["Canalización de Erupción vil"] = {
246176,
},
["Teletransporte al trono de la reina Azshara"] = {
246178,
},
["Ping Artillery - Cluster"] = {
246181,
},
["Visiones de los Colmilloáureo"] = {
246186,
263442,
},
["Fel Dissolve In"] = {
246187,
1242137,
1245632,
},
["Teletransporte a Kil'jaeden"] = {
246189,
},
["Segador de notas mortales"] = {
246191,
},
["Notas mortales resonantes"] = {
246193,
},
["Ping Artillery - AP"] = {
246200,
},
["Cargar municiones"] = {
246201,
246311,
},
["Proyectil potenciado con azerita"] = {
246203,
},
["Red ácida"] = {
246208,
249211,
},
["Llama castigadora"] = {
246209,
},
["Maldición del abrazo de la muerte"] = {
246210,
},
["Graznido de los Sepulnato"] = {
246211,
},
["Bolso de luchador - Klunk"] = {
246212,
},
["Tromba sagrada"] = {
246213,
246214,
246219,
246254,
},
["Eco de presentación"] = {
246215,
246216,
},
["Grobathan Credit Dummy"] = {
246217,
},
["Barritas luminosas púrpuras"] = {
246218,
246228,
},
["Objeto - Mago T20 Arcano 4P Bonificación"] = {
246225,
},
["Barritas luminosas verdes"] = {
246229,
},
["Alleria Wave Event Starter Conversation"] = {
246234,
},
["Disfraz exquisito de Xavius"] = {
246237,
},
["Naxxy Cosmetic"] = {
246238,
246239,
},
["Disfraz de cola de caballo"] = {
246241,
},
["Disfraz de cabeza de caballo"] = {
246242,
},
["Torre infernal 2"] = {
246252,
},
["Pescado brillaescama"] = {
246253,
},
["Gananciamático"] = {
246255,
248446,
259503,
259504,
301935,
},
["Argus Dungeon Wave Event Portal Visual Marker"] = {
246258,
},
["Ping Artillery - Default"] = {
246259,
},
["Ráfaga congelante"] = {
246265,
},
["Artillery - Switch to Seat 2"] = {
246268,
},
["Forma de Cromi"] = {
246269,
},
["Maldición eterna de Zem'lan"] = {
246270,
248425,
254366,
},
["Artillery - Switch to Seat 3"] = {
246271,
},
["Terror de Urok"] = {
246275,
},
["¡Nos atacan!"] = {
246278,
246279,
246298,
246300,
246314,
248631,
248632,
248755,
248756,
},
["Acercar grog"] = {
246282,
},
["Cañones de Zeb'ahari"] = {
246285,
},
["Hearthstación"] = {
246289,
246351,
},
["Mazo-mático"] = {
246290,
},
["Vacío entrópico"] = {
246291,
246295,
246299,
246306,
},
["Paquete de cartas mejorado"] = {
246292,
},
["Preparar tablero"] = {
246293,
},
["Guardar"] = {
246294,
376113,
},
["Jugar partida"] = {
246308,
246343,
},
["Laceración sombría"] = {
246312,
1256547,
},
["Artillería del Paraxis"] = {
246313,
246315,
248836,
252510,
},
["Esencia de veneno"] = {
246316,
},
["Cuchilla de negación"] = {
246317,
252695,
},
["Drenaje de alma - ELIMINADO"] = {
246320,
},
["Aojado - ELIMINADO"] = {
246322,
},
["AI Cast - Opening"] = {
246323,
},
["Fuerza entrópica"] = {
246324,
246326,
},
["Maldición de encogimiento"] = {
246325,
},
["Barritas luminosas eternas"] = {
246327,
},
["Pies ágiles"] = {
246330,
},
["Erupción abisal"] = {
246340,
},
["Whisper all players"] = {
246342,
},
["Muerte de un titán"] = {
246344,
},
["Poder sagrado"] = {
246345,
},
["Victoria de la casa"] = {
246346,
},
["Victoria del invitado"] = {
246347,
},
["Kill Credit: Hakasi rescued"] = {
246349,
},
["Eliminar todas las invocaciones y actualizar auras"] = {
246352,
},
["Auto Shot"] = {
246353,
},
["Kill Credit: Mekaru rescued"] = {
246358,
},
["Kill Credit: Kinaki rescued"] = {
246359,
},
["Kill Credit: Nisha rescued"] = {
246361,
},
["Arcane Shot"] = {
246362,
},
["Hunter's Sight (Hunter Found)"] = {
246363,
},
["Visión del cazador"] = {
246364,
},
["Hunter's Sight (Hunter Missing)"] = {
246365,
},
["Página del diario de Rakera"] = {
246378,
},
["Envuelto en telarañas"] = {
246387,
372044,
374104,
374503,
},
["Romper telaraña"] = {
246388,
328317,
423816,
440399,
440426,
460426,
},
["Conjunto de armas de juguete"] = {
246407,
246413,
},
["Sueño esquelético"] = {
246409,
},
["Pergamino en eredun"] = {
246415,
},
["Vínculo de corazón vil"] = {
246421,
248011,
248019,
248022,
248023,
255222,
},
["El regalo perfecto"] = {
246422,
},
["Sagacidad del profanador"] = {
246423,
},
["Hambre de Varimathras"] = {
246424,
},
["Activar guardaespaldas y piedra del vindicador"] = {
246431,
},
["Warn Players of Fragment of Despair"] = {
246435,
249905,
},
["Lanzar palillo"] = {
246438,
},
["Volcano Camera Shake - 4 sec"] = {
246439,
},
["Warn Fixated Player"] = {
246440,
},
["8.0 Wheelbarrow New Anim"] = {
246441,
},
["Activar atajo"] = {
246443,
},
["Aura de estrujar arañuelo"] = {
246448,
},
["Golpe crepitante"] = {
246450,
274108,
},
["Hojas de tictac"] = {
246452,
},
["Q47599 Abandon"] = {
246453,
},
["Impulsado por el tormento"] = {
246454,
246455,
247141,
},
["Q 47597 Abandon"] = {
246456,
},
["Máscara de guerra pintada a mano"] = {
246457,
},
["Invocar Reflejo aterrador"] = {
246461,
},
["Ordenar Reflejos aterradores"] = {
246463,
},
["Torrente aterrador"] = {
246464,
406342,
406343,
406344,
},
["Reflejos aterradores"] = {
246466,
},
["Q47601 Accepted - NPC 1"] = {
246468,
},
["Q47601 Accepted - NPC 2"] = {
246469,
},
["Q47601 Accepted - NPC 3"] = {
246470,
},
["Deslizamiento del Vacío"] = {
246476,
246478,
246483,
252698,
253206,
253207,
1232918,
1269137,
1269138,
1269139,
},
["Dump Auras - Current Complete"] = {
246477,
},
["Música"] = {
246479,
246750,
246767,
397477,
419584,
419588,
442606,
442607,
442608,
442609,
466941,
473880,
1223523,
1285130,
},
["Q47601 Accepted - NPC 4"] = {
246480,
},
["Q47601 Accepted - NPC 5"] = {
246484,
},
["Q47601 Accepted"] = {
246485,
247967,
247969,
247970,
247971,
},
["En estado versátil"] = {
246487,
},
["Hardened Shell (Red Visual)"] = {
246491,
},
["Hardened Shell (Blue Visual)"] = {
246492,
},
["Hardened Shell (Green Visual)"] = {
246493,
},
["Activar objetivo de Fuente del Corazón"] = {
246494,
},
["Image Cosmetics"] = {
246495,
},
["Flame State"] = {
246496,
},
["Aparición de atracador"] = {
246511,
},
["Faro abisal"] = {
246514,
},
["Destroy 7ER Inn Medium"] = {
246515,
},
["Protocolo apocalíptico"] = {
246516,
},
["Saboteo - Invocar investigador de la Horda"] = {
246517,
},
["Saboteo - Invocar perito de la Alianza"] = {
246518,
},
["Penitente"] = {
246519,
341421,
},
["Actitud de guardián tortollano"] = {
246529,
},
["Haz de fuego"] = {
246536,
419300,
420234,
421398,
423258,
423649,
423653,
423656,
428886,
},
["Haz de las sombras"] = {
246540,
320014,
331765,
},
["Pies movedizos"] = {
246546,
},
["Blindaje de hierro pesado"] = {
246547,
},
["Red de defensa electrocinética"] = {
246548,
},
["AI Warsong Gulch - Unit Has Flag AI Need Aura"] = {
246549,
},
["Componente de alquimia experimental"] = {
246551,
246553,
},
["Cápsula de absorción de electricidad"] = {
246554,
},
["Knockout"] = {
246555,
},
["Explosivos militares"] = {
246556,
246557,
},
["Leve subidón de adrenalina"] = {
246558,
},
["Parche - Saludos"] = {
246565,
},
["AI Cast - Drinking"] = {
246577,
},
["Guitarrista"] = {
246583,
},
["Bajista"] = {
246584,
},
["Baterista"] = {
246585,
350657,
},
["Vocalista"] = {
246586,
},
["Sueño esquelético en aparición"] = {
246588,
},
["Cuchillas del Vacío"] = {
246590,
},
["Elementos concentrados"] = {
246594,
},
["Sentencia de la Luz"] = {
246595,
246596,
247308,
247427,
247985,
248091,
248149,
248150,
248152,
248185,
248186,
248408,
251465,
251483,
251986,
254807,
255647,
256893,
257588,
286550,
288652,
1272809,
1272810,
1272813,
1272814,
},
["Explosión apocalíptica"] = {
246599,
246629,
246634,
250533,
251911,
},
["Entropic Mine Radius Cosmetic"] = {
246601,
},
["Desvanecimiento esquelético"] = {
246622,
},
["Ping Rune - Despawn"] = {
246627,
},
["Cancel All Auras"] = {
246628,
353819,
},
["¡Nos atacan! ¡Otra vez!"] = {
246635,
246636,
246637,
248753,
248754,
},
["Field Evaluation - Abandon"] = {
246639,
},
["Pasillos Infinitos"] = {
246640,
247796,
},
["Fragmento oscuro"] = {
246641,
246653,
254618,
254619,
419936,
},
["Bien abajo"] = {
246642,
},
["Void Tear Visual"] = {
246643,
},
["Pase del prisionero "] = {
246644,
},
["Imperio sethrak"] = {
246647,
},
["Orbe titánico"] = {
246648,
411512,
474730,
},
["Chromie Scenario Timer Aura"] = {
246650,
},
["Explosión titánica"] = {
246656,
},
["Estallido aniquilador"] = {
246666,
303206,
},
["Vacío atrapante"] = {
246669,
246672,
246673,
246684,
426893,
426938,
426968,
},
["Teleport Players to Argus Vindicaar on Abandon"] = {
246683,
},
["Llevando calabaza"] = {
246693,
},
["Explosión de saurolisco"] = {
246694,
},
["Summon Mobile Area Trigger (R to L)"] = {
246695,
},
["Caster Revamp - Cast Race"] = {
246696,
},
["Marca negadora"] = {
246697,
},
["Llevando zanahorias"] = {
246699,
},
["Laser Field - Area Trigger Visual"] = {
246700,
},
["Llevando nabas"] = {
246703,
},
["Invocar escudo de Luz"] = {
246709,
248515,
},
["Un trago fuerte"] = {
246710,
},
["Paquete propulsor de Cora"] = {
246712,
246716,
247445,
},
["Ráfaga de dunalas"] = {
246713,
},
["Summon Mobile Area Trigger (L to R)"] = {
246718,
},
["Blast Off! DNT"] = {
246720,
},
["Summon Mobile Area Trigger (F to B)"] = {
246721,
},
["Granadas de cohete"] = {
246722,
246723,
},
["Un trago inquietante"] = {
246725,
},
["Devolución del paquete propulsor"] = {
246727,
255387,
},
["Summon Mobile Area Trigger (B to F)"] = {
246728,
},
["Cura para la resaca"] = {
246730,
},
["Item - Shaman T20 Restoration 2P Bonus Dummy Crit Marker"] = {
246733,
},
["Recogiendo artefacto"] = {
246734,
},
["Tiempo de reutilización"] = {
246735,
298624,
353098,
436186,
436193,
436194,
},
["Rey Rastakhan"] = {
246736,
246737,
},
["Llevando carne de yak"] = {
246738,
291074,
},
["Llevar agua"] = {
246740,
},
["South Rocks Phase"] = {
246741,
},
["North Rocks Phase"] = {
246742,
},
["East Rocks Phase"] = {
246743,
},
["West Rocks Phase"] = {
246744,
},
["Bomba diabólica"] = {
246746,
246754,
246779,
248214,
},
["Esencia estabilizada"] = {
246747,
},
["Capa"] = {
246748,
246753,
},
["Amplificación explosiva"] = {
246749,
},
["Angustia penetrante"] = {
246751,
},
["Bola de muerte arcana"] = {
246752,
},
["Filo del olvido"] = {
246765,
},
["Pico de adrenalina"] = {
246766,
},
["Despertar a Rastakhan"] = {
246768,
246781,
246782,
},
["Lluvia espiritual"] = {
246771,
},
["Pensamientos caóticos"] = {
246774,
},
["Orbe de desvío"] = {
246775,
},
["Deflagración sangrienta pequeña"] = {
246777,
246838,
258108,
},
["Ping Start Rune"] = {
246778,
},
["Dirigir el baile de los corredores"] = {
246780,
},
["Desactivar resguardos"] = {
246783,
},
["Nevada ligera"] = {
246784,
281429,
},
["Nube de polvo terrestre"] = {
246785,
454926,
464653,
},
["Door Visual"] = {
246786,
332242,
},
["Cosmetic Flies"] = {
246790,
},
["Nevada intensa"] = {
246791,
},
["Lluvia ligera"] = {
246794,
1280926,
},
["Ceniza ligera"] = {
246796,
},
["Ceniza intensa"] = {
246797,
},
["Objeto - Guerrero T20 Armas 2P Bonificación - Buscador de objetivo"] = {
246799,
},
["Ubicación"] = {
246803,
},
["Lanzamiento de esfera"] = {
246809,
363403,
},
["Malabares con esfera (otro, lento)"] = {
246810,
},
["Malabares con esfera (otro, medio)"] = {
246811,
},
["Malabares con esfera (otro, rápido)"] = {
246812,
},
["Lanzar esfera (sombra), rápido"] = {
246813,
},
["Lanzar esfera (sombra), medio"] = {
246814,
},
["Lanzar esfera (sombra), lento"] = {
246815,
},
["Lanzar esfera (sombra), propio"] = {
246816,
},
["Malabares con esfera (propio)"] = {
246817,
},
["Divisas cronoanómalas"] = {
246818,
},
["Reputación con Cromi"] = {
246819,
246827,
246828,
},
["Scene: Out Like Flynn Jailbreak"] = {
246821,
},
["Malabares con esfera (atrapar)"] = {
246823,
},
["Warfronts Prototype - Troops Spawner"] = {
246825,
},
["Oro"] = {
246829,
308005,
384520,
415567,
1216292,
1216293,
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
247004,
247006,
247007,
248050,
248051,
248466,
435987,
},
["Favor del vuelo bronce"] = {
246835,
},
["Rescate de Sacerdote"] = {
246842,
},
["Ahogamiento ostentoso"] = {
246844,
},
["Capturando ubicación"] = {
246845,
246979,
246986,
246993,
247010,
},
["Atracción destructiva"] = {
246848,
247159,
},
["Move Alleria Area Trigger"] = {
246858,
},
["Oleada de misiles de falla"] = {
246859,
246860,
246861,
},
["Dirigir el baile de los corredores (mano izquierda)"] = {
246862,
},
["Enterrándose"] = {
246863,
248962,
307349,
},
["Dirigir corredores (mano izquierda)"] = {
246864,
},
["Alzándose..."] = {
246868,
246877,
},
["Juggle Sphere (Missed, Explosion Visual)"] = {
246873,
},
["Aparición de Espíritu atormentado"] = {
246875,
},
["Saprish Calls in Reinforcements 01"] = {
246876,
},
["Saprish Calls in Reinforcements 02"] = {
246878,
},
["Saprish Calls in Reinforcements 03"] = {
246879,
},
["Saprish aparece"] = {
246880,
},
["Mentaliza-T 2000"] = {
246882,
},
["Explosión de muro de hielo"] = {
246883,
},
["Legion Ship - Large"] = {
246885,
},
["Disable Beacons"] = {
246886,
},
["Falla caótica"] = {
246887,
246898,
302256,
350394,
},
["Trigger Nearby Rounds"] = {
246894,
},
["Municiones volátiles de devastador"] = {
246895,
},
["Activa los focos"] = {
246899,
},
["Brote sombrío"] = {
246900,
},
["Create Ground Target"] = {
246901,
},
["Vinculación antigua"] = {
246902,
},
["Atracción llameante"] = {
246903,
},
["Desgarramiento ardiente"] = {
246904,
289355,
},
["Channel Spotlight Ground Target"] = {
246905,
},
["Inside Rift Boundary"] = {
246906,
},
["Vinculación: Xoroth"] = {
246911,
},
["Hacha calcificada"] = {
246912,
246914,
},
["Sincronizado con el Vacío"] = {
246913,
},
["Fade to Black - 2 Seconds - Client Scene"] = {
246915,
},
["Ruptura de vínculo"] = {
246916,
246927,
246930,
},
["Sobrecarga exterminadora"] = {
246919,
246920,
},
["Kevin's Test Spell"] = {
246921,
},
["Contención del Vacío"] = {
246922,
},
["Visualiza-T 2000"] = {
246924,
},
["Vinculación: Rancora"] = {
246925,
},
["Vinculación: Nathreza"] = {
246929,
},
["Mantener invocación: Fuga de Flynn"] = {
246931,
},
["Invocar guardián de Flynn"] = {
246933,
255486,
},
["Open Lock - Current Target"] = {
246934,
},
["Teletransporte a la entrada trasera de Neltharion"] = {
246936,
246937,
},
["En una barco"] = {
246946,
246948,
247247,
},
["Wave Event - Upper Nether Gate"] = {
246953,
},
["Wave Event - Lower Nether Gate"] = {
246954,
},
["Wave Event - Lower Void Breach"] = {
246955,
},
["Wave Event - Upper Void Breach"] = {
246956,
},
["Wave Event - Ruined Overlook"] = {
246957,
},
["Wave Event - Template Foundation"] = {
246958,
},
["Celeridad nefasta"] = {
246962,
},
["Espinas viles"] = {
246966,
247008,
},
["Atracón de Urok"] = {
246967,
},
["Glifo de fragmentos levitantes"] = {
246972,
246984,
},
["Juicio sagrado"] = {
246973,
253806,
},
["Glifo de fragmentos ardientes"] = {
246975,
246982,
},
["Warn the Tribes Kill Credit"] = {
246977,
},
["Teletransportación de dragona del tiempo"] = {
246980,
},
["Fragmentos ardientes"] = {
246981,
},
["Fragmentos levitantes"] = {
246983,
},
["Heridas viles"] = {
246989,
},
["Larry Test Shake"] = {
246991,
},
["Impacto enorme"] = {
246994,
},
["Maestro de los necrófagos"] = {
246995,
},
["Glifo de fragmentos tocados por energía vil"] = {
246997,
246999,
},
["Fragmentos tocados por energía vil"] = {
246998,
},
["Summon TEST"] = {
247000,
},
["Explotando"] = {
247002,
247003,
},
["¡La carrera debe continuar!"] = {
247005,
},
["Caster Revamp - Cast Shaman"] = {
247011,
},
["Caster Revamp - Cast Mage"] = {
247013,
},
["Caster Revamp - Cast Druid"] = {
247015,
},
["Caster Revamp - Cast Priest"] = {
247016,
},
["Cofre de recuerdos"] = {
247020,
247021,
247022,
247023,
247024,
247025,
},
["Caster Revamp - Cast Priest Forward"] = {
247029,
},
["Aura de fase"] = {
247030,
283937,
},
["Accept TH"] = {
247035,
247132,
249010,
249018,
249022,
249025,
249026,
249028,
249030,
249032,
249034,
249036,
249038,
249040,
249042,
249988,
263435,
263452,
263566,
263660,
263752,
263797,
264273,
264283,
264393,
265158,
265325,
265340,
265425,
266046,
267121,
268921,
269080,
269577,
270181,
270204,
270249,
270251,
270257,
270260,
270262,
270550,
270552,
270554,
270556,
286003,
},
["Complete TH"] = {
247036,
247134,
249011,
249019,
249023,
249024,
249027,
249029,
249031,
249033,
249035,
249037,
249039,
249041,
249043,
263437,
263454,
263567,
263661,
263754,
263826,
264274,
264284,
264395,
265159,
265328,
265343,
265426,
266048,
268922,
269082,
269578,
270182,
270206,
270250,
270252,
270259,
270261,
270263,
270551,
270553,
270555,
270558,
},
["Caster Revamp - Cast Warlock"] = {
247037,
},
["Frenesí enajenado"] = {
247038,
},
["Familiar de escarcha"] = {
247042,
257933,
},
["Interacción: Bote de escape"] = {
247045,
},
["Ghost State V2 (Purple)"] = {
247046,
},
["Llevando bomba"] = {
247050,
454619,
1279688,
},
["Armando bomba"] = {
247056,
},
["Reverse Cast Threat"] = {
247058,
},
["Faro de azufre"] = {
247063,
},
["¡Explotando!"] = {
247068,
},
["Entrar a falla"] = {
247069,
},
["Escala de modificación 50%"] = {
247070,
},
["¡Tómame!"] = {
247072,
247080,
},
["Desgarro flamígero potenciado"] = {
247079,
255058,
},
["Escupir goblin"] = {
247081,
},
["Chromie - Player Periodic Aura"] = {
247086,
},
["Teletransporte hacia falla"] = {
247087,
247213,
247232,
},
["Dragon Crash Passive"] = {
247089,
247090,
},
["Catalización"] = {
247091,
},
["Accelerated Aggression Passive"] = {
247092,
},
["Dragon's Determination Passive"] = {
247093,
},
["Fortuito"] = {
247094,
247689,
},
["Teletransporte desde falla"] = {
247095,
247203,
247234,
},
["Rapid Recovery Passive"] = {
247096,
247097,
},
["Chrono Charisma Passive"] = {
247099,
},
["Insight Passive"] = {
247101,
},
["Detener tiempo - Pasivo"] = {
247102,
247103,
},
["Acceleration Passive"] = {
247104,
247105,
},
["Manipulate Time Passive"] = {
247107,
},
["Invocar carne de yak"] = {
247109,
},
["Blessing of the Bronze Dragonflight Passive"] = {
247111,
},
["Lanza de la muerte"] = {
247119,
},
["Marmota escurridiza"] = {
247123,
},
["Tiempo detenido"] = {
247125,
248586,
},
["Manipular el tiempo"] = {
247128,
},
["Provisiones para Azeroth"] = {
247129,
},
["Create Crystal + Kill Credit"] = {
247137,
},
["Hacha oscura"] = {
247138,
343138,
},
["Empty Energy [DNT]"] = {
247142,
347774,
},
["Primer cronofragmento completado"] = {
247144,
},
["Revelación de alma"] = {
247148,
},
["Escena ambiente - Guarida de rana"] = {
247150,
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
["Quemar bandera"] = {
247156,
},
["Jobber Kill Credit"] = {
247160,
},
["Anchoring Crystal Kill Credit"] = {
247161,
},
["Disolución de cuerpo"] = {
247163,
},
["Rift Closing Conversation"] = {
247164,
},
["Exit Camera Shake Periodic"] = {
247165,
247166,
},
["Cosmetic Rift Closing Missile"] = {
247168,
},
["Spotlight Ground Bunny"] = {
247170,
},
["Martillo en posición"] = {
247171,
},
["Lágrimas en posición"] = {
247172,
},
["Maretista en posición"] = {
247173,
},
["Sostener utensilios"] = {
247184,
247185,
},
["8.0 Blowdart Anim Replacement"] = {
247187,
},
["Reclamando Shalamayne"] = {
247188,
},
["Ataque de Kil'Jaeden"] = {
247190,
},
["Supervivencia en Kalimdor"] = {
247191,
},
["Abriendo la Tumba"] = {
247192,
},
["Poción de crecimiento monstruoso"] = {
247193,
},
["Enfrentando al Falsario"] = {
247194,
},
["Maestro de pociones"] = {
247198,
},
["Salida de Hanzabu"] = {
247199,
},
["Salida de Hanzabu - Quitar"] = {
247200,
},
["Sobrecargar trampa"] = {
247206,
},
["Aimed Shot"] = {
247208,
},
["Pasea por Kalimdor con la Madre Tierra"] = {
247212,
},
["Blood Troll Army Scene"] = {
247216,
},
["Golpe furioso"] = {
247218,
1251714,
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
["Mente vacua"] = {
247226,
},
["La campaña de Azeroth"] = {
247227,
},
["Getaway Boat Conversation 01"] = {
247230,
},
["Nave de exploración de la Legión"] = {
247233,
250380,
},
["La Legión te ha visto"] = {
247235,
},
["Invocación de logro"] = {
247238,
},
["Bestia temible: Rana"] = {
247242,
},
["Cerca de campamento"] = {
247243,
247906,
},
["Kate's test spell"] = {
247248,
},
["Punto de presión"] = {
247255,
278577,
337482,
393053,
},
["Viales volátiles"] = {
247257,
247283,
247307,
},
["Eclosionar refugio de huevo mítico"] = {
247258,
},
["Invocando..."] = {
247259,
},
["[DNT] Reverse Cast Ride Seat 1 (Mutumba)"] = {
247263,
},
["De vuelta al trabajo"] = {
247266,
247296,
247298,
247300,
248389,
248392,
248394,
248707,
248711,
248718,
256100,
257504,
259061,
},
["Caminar"] = {
247268,
248454,
322703,
348309,
398149,
1220994,
1231458,
1247949,
1248469,
1249458,
1329899,
},
["Scene: Out Like Flynn Getaway Boat"] = {
247271,
},
["Getaway Boat Conversation 02"] = {
247275,
},
["Abriendo..."] = {
247277,
257819,
259152,
311691,
311692,
311716,
370789,
370881,
382212,
},
["Miniboss Kill Credit"] = {
247278,
},
["¡Pánico!"] = {
247279,
269278,
411635,
},
["Warn Players of Missed Unchecked Rage"] = {
247281,
},
["Invocar a Turalyon"] = {
247282,
},
["Flagelo del emboscador"] = {
247284,
},
["Mantener invocación"] = {
247287,
284103,
307986,
307991,
307993,
307995,
307997,
307999,
317523,
439074,
},
["Parte trasera"] = {
247291,
},
["Lodo trepador"] = {
247292,
247306,
},
["Invocar Kimbul - Visual"] = {
247293,
247304,
},
["Cráneo cubierto de moco"] = {
247294,
},
["Cuchillo cubierto de moco"] = {
247301,
},
["Hueso cubierto de moco"] = {
247302,
},
["Mojo ancestral"] = {
247309,
},
["Invocación de Vunanju - Visual"] = {
247311,
},
["Kill Credit Search Arcatraz"] = {
247313,
},
["Absorber daño evitable"] = {
247317,
},
["Orbe rojo"] = {
247321,
},
["Orbe azul"] = {
247322,
},
["Orbe amarillo"] = {
247323,
},
["Orbe morado"] = {
247324,
},
["Orbe verde"] = {
247326,
},
["Medio galope"] = {
247327,
248455,
},
["Bestias malditas"] = {
247328,
},
["Invocar Ur'zul"] = {
247329,
247374,
},
["Runa azul"] = {
247331,
},
["Runa roja"] = {
247333,
},
["Runa amarilla"] = {
247334,
},
["Runa morada"] = {
247335,
},
["Runa verde"] = {
247336,
},
["Red Orb Phase"] = {
247338,
},
["Blue Orb Phase"] = {
247339,
},
["Green Orb Phase"] = {
247340,
},
["Purple Orb Phase"] = {
247341,
},
["Yellow Orb Phase"] = {
247342,
},
["Red Rune Phase"] = {
247343,
},
["Blue Rune Phase"] = {
247344,
},
["Green Rune Phase"] = {
247345,
},
["Purple Rune Phase"] = {
247346,
},
["Yellow Rune Phase"] = {
247347,
},
["Teletransporte hacia sala final"] = {
247348,
},
["Teletransportarse afuera"] = {
247349,
257338,
300621,
389272,
1232027,
1248115,
},
["Main Room North"] = {
247350,
},
["Main Room South"] = {
247351,
},
["Main Room East"] = {
247352,
},
["Main Room West"] = {
247353,
},
["Tamborileo"] = {
247356,
247359,
247538,
247562,
287992,
},
["Liberar cronofragmento"] = {
247357,
247364,
247365,
247366,
},
["Teletransporte: Conservatorio Arcano"] = {
247363,
},
["Granada de pulso"] = {
247373,
247375,
247376,
247381,
247386,
247388,
247397,
247668,
247681,
248223,
250002,
},
["Sellar puerta de estasis"] = {
247377,
},
["Estallido de estática"] = {
247378,
},
["Exhalación soporífera"] = {
247379,
247382,
247389,
},
["Infección de espantácaro"] = {
247383,
},
["Send Event: Meet Velen Complete"] = {
247385,
},
["Granada de pulso potenciada"] = {
247390,
247398,
247400,
248068,
248154,
248155,
248156,
250006,
250007,
250009,
},
["Permanent Feign Death (Submerged Anim)"] = {
247399,
},
["Presencia calcinante"] = {
247401,
247411,
},
["Pesadilla en vigilia"] = {
247402,
},
["Show Chronoportals POI"] = {
247405,
},
["Hyjal despejado"] = {
247406,
},
["Stratholme despejado"] = {
247407,
},
["Pozo de la Eternidad despejado"] = {
247408,
},
["Descarga de fuego vil"] = {
247423,
334591,
464893,
1296875,
},
["Ciudadela"] = {
247434,
},
["Bote de Randall"] = {
247435,
},
["Náusea"] = {
247441,
},
["Engendro grotesco"] = {
247443,
247447,
247497,
247498,
247499,
},
["Espiral activa"] = {
247446,
},
["Dirigible de la Luna Negra"] = {
247448,
},
["Gas de añublo"] = {
247450,
247569,
249013,
282199,
282242,
282614,
},
["Fire"] = {
247451,
255781,
290631,
},
["Mono minero"] = {
247452,
},
["Sombrero del capitán"] = {
247462,
},
["[DNT] Summon Frog Loa for Death Ritual"] = {
247470,
},
["Robando sombrero"] = {
247471,
},
["Sombrero de navegación"] = {
247472,
},
["Rata de madriguera"] = {
247474,
},
["Devolver a los sapos"] = {
247475,
247478,
247482,
},
["Completar"] = {
247476,
287862,
290379,
290382,
290384,
290386,
290388,
290390,
},
["Xenedar"] = {
247479,
},
["Irritar"] = {
247481,
},
["Brebaje de ojo de tigre"] = {
247483,
248643,
248646,
248689,
1261703,
1261724,
1261844,
1261849,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 01"] = {
247484,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 02"] = {
247485,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 03"] = {
247486,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 04"] = {
247487,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 01"] = {
247488,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 02"] = {
247489,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 03"] = {
247490,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 04"] = {
247491,
},
["Sembrar"] = {
247495,
259857,
259859,
259861,
337577,
340814,
341124,
345428,
345433,
345684,
},
["Eliminar amenaza"] = {
247500,
248097,
267725,
395114,
},
["Eliminar mi amenaza"] = {
247501,
247504,
354207,
},
["Colocando incienso"] = {
247502,
261418,
267183,
},
["Alma del Archidruida"] = {
247503,
247505,
247506,
247507,
247508,
},
["Preparar mortero"] = {
247514,
},
["Alma del Señor de la muerte"] = {
247518,
247523,
247524,
247525,
},
["Formar vínculos"] = {
247519,
},
["Alma del Destripador"] = {
247520,
247521,
247786,
},
["Libro de invocación"] = {
247522,
},
["Dump Auras Lite"] = {
247527,
},
["Invocar guardián de Taelia"] = {
247528,
265766,
277352,
},
["Alma del Maestro de caza"] = {
247529,
247530,
247531,
247533,
},
["Mantener invocación: Recorrido de Taelia en el núcleo"] = {
247532,
},
["Tamborileo - Golpe de tambor"] = {
247539,
},
["Elfo del Vacío"] = {
247541,
},
["Corteza enredadora"] = {
247543,
},
["Sádica"] = {
247544,
247590,
},
["Visión de Rastakhan"] = {
247545,
},
["Encantamiento cautivador"] = {
247549,
247551,
},
["Lata onírica"] = {
247552,
254244,
255029,
257196,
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
["Gas letárgico"] = {
247565,
},
["Alma del Alto señor"] = {
247566,
247578,
247579,
247580,
},
["Activación de tótems"] = {
247581,
247789,
247790,
},
["Hub Tour Conversation 01"] = {
247583,
},
["Semillas de caos"] = {
247585,
247586,
247588,
247589,
247592,
},
["Holy Word: Chastise"] = {
247587,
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
["Buscar mineros"] = {
247606,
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
252258,
},
["Debug Wave Portal Teleport"] = {
247626,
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
["Campo mortal"] = {
247632,
247635,
},
["Eredar Spirit Death State (Large)"] = {
247636,
},
["Muelle de Ferries: objetivo completado"] = {
247639,
},
["Disfraz de Aspafresno"] = {
247642,
247648,
266248,
266466,
},
["Falla volátil"] = {
247643,
},
["Sombra de Azeroth"] = {
247647,
},
["Subyugar y capturar"] = {
247651,
},
["Hub Tour Conversation 02"] = {
247652,
},
["Fuerza letal"] = {
247653,
355479,
355480,
355487,
},
["Crear portal de la Legión"] = {
247654,
},
["Hub Tour Conversation 03"] = {
247655,
},
["Canibalismo de trol de sangre"] = {
247656,
},
["General Trigger 1 to Spider"] = {
247660,
},
["Charred Boulder Spawn"] = {
247661,
},
["Hub Tour Conversation 00"] = {
247663,
},
["Tocar canción"] = {
247666,
308656,
},
["Terminar canción"] = {
247667,
},
["Conversación de recorrido en el núcleo - Ferry"] = {
247669,
},
["Crear fracaso de falla"] = {
247670,
},
["Rift Completion Tracking"] = {
247671,
},
["Mejorar fracaso de falla"] = {
247672,
},
["Aura del juicio"] = {
247675,
},
["Lamento mortal"] = {
247678,
},
["Trol de sangre comiendo hueso"] = {
247682,
},
["Lágrimas de los Naaru"] = {
247686,
247688,
247690,
247691,
},
["Continuo de recuerdos"] = {
247692,
247693,
},
["Piedra de alquimista astral"] = {
247694,
247695,
247696,
247697,
},
["Transmutar: Sargerita primigenia"] = {
247701,
},
["Grilletes de fe"] = {
247702,
247730,
},
["Explosiones sobrecargadas"] = {
247704,
247707,
247711,
247716,
247727,
248254,
248968,
257197,
},
["Sobre el hombro"] = {
247705,
273994,
},
["Client Scene"] = {
247706,
250914,
255921,
255979,
257835,
262196,
268649,
268650,
268732,
271136,
271528,
271529,
274083,
274084,
278754,
279529,
281026,
281694,
281963,
290404,
398147,
398148,
},
["Coraza de empírium"] = {
247710,
247713,
247714,
248870,
},
["Crystal State"] = {
247715,
},
["Zapatillas de reducción gravitacional"] = {
247717,
247732,
},
["Haz arcano"] = {
247718,
247734,
300297,
300363,
301891,
314394,
374150,
385745,
396545,
398667,
1214224,
1282050,
1282051,
},
["Zapatillas de reducción gravitacional - Salto"] = {
247719,
247720,
247721,
247722,
247723,
247724,
247725,
247726,
247728,
247729,
},
["Aura del devoto"] = {
247735,
},
["Bendición del devoto"] = {
247736,
},
["Crear Atrapapesadillas"] = {
247738,
},
["Aura de escala de grupo del Valle de Alterac"] = {
247743,
},
["Generador de agujero de gusano: Argus"] = {
247744,
},
["Arrive in Andorhal Conversation B"] = {
247747,
},
["Banco: objetivo completado"] = {
247748,
},
["Conversación de recorrido en el núcleo - Banco"] = {
247749,
},
["Corona cósmica de empírium"] = {
247751,
247754,
247755,
},
["Maestro de vuelo: objetivo completado"] = {
247752,
},
["Conversación de recorrido en el núcleo - Maestro de vuelo"] = {
247753,
},
["Corona de las profundidades de empírium"] = {
247756,
247757,
247758,
},
["Corre por Gnomeregan"] = {
247759,
247768,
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
["Cronocarisma"] = {
247769,
247770,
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
["Éter persistente"] = {
247788,
},
["Liberar demosaurio"] = {
247794,
},
["Invocar al Vacío"] = {
247795,
281032,
281033,
316826,
},
["Charla de sapo 1"] = {
247797,
},
["Absorb Avoidable Damage (Raid)"] = {
247798,
},
["Cancel Absorb Avoidable Damage (Raid)"] = {
247799,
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
["Charla de sapo 2"] = {
247806,
},
["Calzones de tejido de luz"] = {
247807,
247808,
247809,
},
["Charla de sapo completa"] = {
247810,
},
["Shoak apuñalado"] = {
247811,
},
["Gloria astral"] = {
247812,
247813,
247814,
247827,
},
["Técnica de herboristería: Gloria astral (rango 1)"] = {
247815,
},
["Técnica de herboristería: Gloria astral (rango 2)"] = {
247817,
},
["Técnica de herboristería: Gloria astral (rango 3)"] = {
247818,
},
["Ánimo del público"] = {
247821,
1279763,
1279764,
1279768,
1279769,
},
["Ingresar a la taberna: objetivo completado"] = {
247828,
},
["Pescando"] = {
247829,
255498,
259561,
260037,
},
["Aparejo de pesca"] = {
247830,
},
["Invocar Celador de la falla superior"] = {
247831,
},
["Astral Glory - Heal Effect"] = {
247833,
},
["Atado al Vacío"] = {
247835,
434402,
440456,
},
["Argus Dungeon Portal Visual"] = {
247840,
},
["Cuero maligno"] = {
247842,
247843,
247844,
},
["Técnica de desuello: Cuero maligno (rango 1)"] = {
247845,
},
["Técnica de desuello: Cuero maligno (rango 2)"] = {
247846,
},
["Técnica de desuello: Cuero maligno (rango 3)"] = {
247847,
},
["Depósito de empírium"] = {
247848,
247849,
247850,
},
["Veta de empírium"] = {
247851,
247852,
247853,
},
["Técnica de minería: Depósito de empírium"] = {
247854,
247855,
247856,
},
["Técnica de minería: Veta de empírium"] = {
247857,
247858,
247859,
},
["Warrior Skyjumped"] = {
247860,
},
["Moler gloria astral en masa"] = {
247861,
},
["Receta: Moler gloria astral en masa"] = {
247862,
},
["Cosmetic Blood Channel"] = {
247863,
},
["Tortura sangrienta"] = {
247864,
},
["Establecer salud en % (usa puntos de anulación) (sin regeneración de salud)"] = {
247866,
},
["Check for Unbound Rifts/Cast Dark Torrent"] = {
247870,
},
["Examinación..."] = {
247874,
251293,
263729,
},
["Armar receta de cocina"] = {
247875,
},
["Trampa de cangrejo"] = {
247876,
247882,
},
["Desvinculación del Vacío"] = {
247878,
},
["Potenciar familiar"] = {
247879,
},
["Punto de captura"] = {
247883,
247884,
},
["Teletransporte al Santuario de Dragones obsidiana"] = {
247885,
},
["Teletransporte al Santuario de Dragones rubí"] = {
247886,
},
["Teletransporte al Santuario de Dragones azur"] = {
247887,
},
["Teletransporte al Santuario de Dragones esmeralda"] = {
247889,
},
["Danza nebulosa"] = {
247891,
},
["Conversación de recorrido en el núcleo - Posada"] = {
247894,
},
["Invocar a Kaja"] = {
247900,
256629,
258379,
},
["Invocar Vacíos menguantes"] = {
247909,
},
["Islands Health And Damage Increase"] = {
247910,
},
["Invocaescudos"] = {
247919,
},
["Lura Phase Picker"] = {
247920,
},
["Cadencia umbría"] = {
247930,
},
["Reproducir escena - Introducción de Goroth"] = {
247931,
},
["Destinos de aventuras de Kalimdor"] = {
247933,
},
["Guía de viaje de los Reinos del Este"] = {
247936,
},
["Escena de Exterminación abisal"] = {
247942,
},
["Pesadumbre insoportable"] = {
247948,
},
["Teletransporte a falla"] = {
247950,
247951,
250466,
251190,
251210,
251213,
251215,
251222,
251226,
251594,
251595,
251674,
251675,
251676,
251677,
251678,
255190,
255214,
255215,
255216,
255217,
255218,
},
["Jal'aya - Canibalismo"] = {
247952,
},
["Cable explosivo"] = {
247955,
247962,
248237,
},
["Aceptar"] = {
247958,
253289,
287861,
290380,
290381,
290383,
290385,
290387,
290389,
306519,
395768,
395773,
395775,
395776,
395777,
395778,
395779,
395780,
397890,
397894,
397902,
397905,
424007,
424011,
424017,
424021,
},
["Lightforged Dissolve In"] = {
247963,
},
["Atraer objeto"] = {
247965,
},
["Q47601 - Newt maintain"] = {
247968,
},
["Marcar área"] = {
247972,
253944,
254142,
254145,
256030,
256601,
},
["Cancelar invocación"] = {
247973,
247974,
247975,
247976,
247977,
},
["Elección: Tauren de Altamontaña"] = {
247978,
},
["Elección: Natonocturno"] = {
247980,
},
["Conversación: Randall en movimiento"] = {
247981,
},
["Elegir aliado"] = {
247982,
251726,
},
["Kill Credit: Warguard Rakera"] = {
247986,
248498,
},
["Partida de faro templeluz"] = {
247987,
},
["Aquí, cerdito"] = {
247991,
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
["Cromi Correa/Teletransportador"] = {
248024,
},
["Invocar protocría de bronce"] = {
248025,
},
["Pericia en esferas glaucas"] = {
248026,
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
["Aura espiritual Tortaka"] = {
248038,
},
["Último suspiro de Cerveza de trueno"] = {
248044,
},
["Protocolo purgador"] = {
248048,
248061,
258020,
258021,
259493,
350534,
352538,
354742,
456948,
456952,
456956,
456986,
},
["Fragmentación de esencia"] = {
248049,
248232,
266067,
266068,
266069,
266080,
},
["War-Adept Essence Visual"] = {
248052,
},
["Caparazón ígneo"] = {
248053,
453493,
},
["Bendición de Pa'ku"] = {
248054,
259241,
260072,
},
["Avance oscuro"] = {
248055,
248057,
248059,
248060,
254598,
254600,
},
["8.0 Wheelbarrow New Anim (Vehicle)"] = {
248056,
},
["Pistola de Flynn"] = {
248062,
248082,
248115,
274574,
420187,
},
["Bendición de Torcali"] = {
248063,
},
["Rifts Exit Point Storage"] = {
248064,
},
["Corrupción del Cazador de almas"] = {
248066,
},
["Golpe amplio"] = {
248067,
248071,
254601,
},
["Explosión de metralla potenciada"] = {
248070,
248076,
248077,
248079,
248080,
248094,
248309,
},
["Teoría del caos"] = {
248072,
337551,
389687,
390195,
},
["Abrazo del olvido"] = {
248074,
},
["Desactivar Fuente del Corazón"] = {
248078,
},
["Ornato de behemoth"] = {
248081,
},
["Lengua pársel"] = {
248084,
248085,
},
["Bendición de Gonk"] = {
248086,
},
["Celeridad de los Brisaveloz"] = {
248087,
248088,
281297,
},
["Capa del depredador invisible"] = {
248089,
248212,
},
["Visual de cañón de arma"] = {
248090,
},
["Rey de los fosos"] = {
248092,
},
["Invocación abisal"] = {
248093,
},
["Invocar teniente cuerpo a cuerpo"] = {
248095,
},
["Invocar teniente taumaturgo"] = {
248096,
},
["Tromba arcana activa Orbe arcano"] = {
248098,
},
["Núcleo infernal contenido"] = {
248099,
248146,
},
["Fragmentos rotos de Sindragosa"] = {
248100,
248176,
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
248289,
},
["Valor de la Horda"] = {
248104,
},
["La corona vacía"] = {
248106,
248201,
281492,
},
["Maldición de la inquietud"] = {
248107,
281493,
},
["Send Event Delay"] = {
248108,
},
["El muerto primigenio"] = {
248110,
248210,
},
["Clamatormentas del ascendiente"] = {
248111,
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
["Gritamuertes"] = {
248119,
},
["Rabiosos valarjar"] = {
248120,
},
["Disipar ritual"] = {
248123,
248125,
},
["Sacrificar loa"] = {
248124,
},
["Protegido por runas"] = {
248127,
},
["Restos lóbregos"] = {
248128,
248129,
248130,
},
["ANIM TEST"] = {
248131,
248991,
248992,
248993,
},
["Stir Anim Test"] = {
248132,
},
["Estallido estigio"] = {
248133,
331689,
356204,
356205,
356206,
356207,
},
["Grilletes de Rezan"] = {
248134,
248135,
},
["Invocar acechacrestas"] = {
248136,
},
["Sharpen Anim Test"] = {
248138,
},
["Golpe desde las sombras"] = {
248139,
},
["Pour Anim Test"] = {
248140,
},
["Pegarse al suelo"] = {
248141,
},
["Ojo del tornado"] = {
248142,
248145,
},
["Near Wave Event Aura"] = {
248143,
},
["Wave Marker Aura Tall"] = {
248144,
},
["Núcleo infernal en erupción"] = {
248147,
},
["Contemplando"] = {
248160,
249810,
249916,
255198,
275581,
276103,
276106,
276107,
},
["Montar a Rezan"] = {
248162,
},
["Luz de luna radiante"] = {
248163,
394121,
},
["Liberar a Rezan"] = {
248164,
272998,
},
["Cono de la muerte"] = {
248165,
248166,
256457,
333733,
333735,
333736,
342053,
342054,
342583,
342584,
342641,
364643,
364644,
371169,
},
["Niebla de la muerte"] = {
248167,
248290,
266981,
266982,
342052,
342582,
371202,
},
["Fuerza de magma"] = {
248168,
248169,
470647,
470648,
},
["Garra humeante"] = {
248170,
248171,
},
["Cuchillo carnicero de colmillo de draco"] = {
248172,
248173,
},
["Ira del vermis de escarcha"] = {
248177,
},
["Rabia valarjar"] = {
248179,
},
["Rezan"] = {
248180,
},
["Flagelo oscuro"] = {
248184,
254577,
452032,
},
["Activar objetivo del Vindicaar"] = {
248188,
},
["Conversación con Rezan y Rastakhan"] = {
248189,
},
["Islas"] = {
248191,
273902,
286094,
286491,
298511,
},
["Credit - fetish interact"] = {
248192,
},
["Pergamino de Inferno"] = {
248193,
253210,
},
["Aura lejano de Kil'jaeden"] = {
248197,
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
["Tumba de Sargeras - Espíritu de Netrezaar - 2"] = {
248202,
},
["Música para bailar"] = {
248203,
248207,
},
["Cerca de puerto"] = {
248204,
},
["Tumba de Sargeras - Espíritu de Netrezaar"] = {
248206,
},
["Conversación: Reunidos"] = {
248213,
},
["Actualizar Cambio de fase - Aura de zona"] = {
248216,
474395,
1245303,
1245706,
},
["Pergamino de guía"] = {
248217,
256812,
},
["Armas del maestro de canes"] = {
248218,
470629,
},
["Corazón del vacío"] = {
248219,
248296,
},
["Senda de guía tortollana"] = {
248220,
},
["Retroalimentación oscura"] = {
248221,
270374,
},
["Plataforma de salto"] = {
248222,
361924,
361925,
361937,
378306,
378390,
386209,
386213,
388481,
1239212,
},
["PH - Teleport to Foundry"] = {
248234,
248235,
},
["Ráfaga de fango"] = {
248236,
},
["Entramado oscuro"] = {
248239,
248249,
254606,
294236,
},
["Invocar Draco bronce eterno"] = {
248240,
},
["Niebla fangosa"] = {
248243,
},
["Elegir Sentencia de la Luz"] = {
248244,
},
["Elegir Vínculo de corazón vil"] = {
248245,
},
["Sube el puntaje"] = {
248246,
},
["Baja el puntaje"] = {
248247,
},
["Esporas catalíticas"] = {
248248,
},
["Aterrizaje infernal"] = {
248250,
255472,
},
["Cohetes infernales"] = {
248252,
248255,
},
["Tragafuego"] = {
248256,
},
["Puñosangre"] = {
248257,
470637,
},
["General Trigger 22 to Self"] = {
248258,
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
["Aguas peligrosas"] = {
248270,
278817,
1276885,
},
["Invocar engranaje bélico templeluz"] = {
248272,
248273,
250436,
255492,
},
["Martillo de fuego de Galgann"] = {
248274,
},
["Escupeveneno"] = {
248276,
1286333,
1286334,
1286339,
1286340,
},
["Faca gancho"] = {
248277,
},
["Estallido de sentencia"] = {
248291,
248292,
249981,
249993,
250433,
250889,
},
["La dama de alabastro"] = {
248295,
335928,
},
["Cosmetic Acid Spit"] = {
248299,
},
["Kin'garoth Energize Periodic"] = {
248303,
248316,
},
["Invocación salvaje"] = {
248304,
254592,
281218,
401131,
},
["Invocar Aletacélica"] = {
248306,
},
["Invocar Acechador de distorsión"] = {
248307,
467807,
},
["Destruir huevos"] = {
248310,
1302953,
},
["Orbe de Plaga de ánima"] = {
248317,
},
["Explosión de hongo floreciente"] = {
248318,
},
["Consume Energy 100%"] = {
248319,
},
["Conversation - Mayor's Bulletin"] = {
248322,
},
["Credit - Farmer's Journal"] = {
248323,
},
["Credit  - Ava's Note"] = {
248324,
},
["Credit - Rancher's Letter"] = {
248325,
},
["Construir establos"] = {
248331,
248337,
248341,
248378,
248379,
248380,
},
["Barra de comandos de frente de batalla"] = {
248343,
},
["Portar hongo"] = {
248344,
},
["Talismán del profeta"] = {
248345,
252295,
},
["Explosión de fuego"] = {
248346,
291345,
296448,
297859,
300613,
300615,
314663,
318135,
319836,
337007,
337011,
411720,
412930,
413884,
424872,
440154,
1226124,
1296704,
1315569,
},
["Choque de sombras"] = {
248348,
307977,
308029,
308059,
308804,
318245,
418237,
452927,
},
["Segundo símbolo"] = {
248362,
},
["PPLP Active"] = {
248363,
},
["Estela vil"] = {
248365,
248795,
248796,
250151,
250170,
},
["Hierro"] = {
248366,
259942,
260801,
261664,
282542,
282546,
},
["Fatalidad envolvente"] = {
248370,
},
["Lanza naga"] = {
248371,
},
["Credit - Charm Removed"] = {
248372,
},
["Orbe apestado"] = {
248376,
},
["Comprar"] = {
248377,
248531,
248532,
248533,
248545,
248546,
248822,
248823,
248824,
248825,
248826,
250010,
250724,
250725,
250726,
250727,
406588,
},
["Receta: Elixir sangreluz"] = {
248381,
},
["Establecer nivel de objeto"] = {
248384,
248385,
248386,
248387,
254483,
},
["Plaga de ánima"] = {
248396,
},
["Usar Atrapapesadillas"] = {
248398,
},
["Receta: Lágrimas de los Naaru"] = {
248402,
},
["Receta: Piedra de alquimista astral"] = {
248403,
},
["Hazards: Storm Visual"] = {
248407,
},
["Area Trigger Teleport"] = {
248409,
248410,
254052,
},
["Trampa inestable"] = {
248411,
248412,
248413,
254595,
254596,
254597,
},
["Embelesar - Visual"] = {
248415,
},
["Embeleso activo - Visual"] = {
248416,
},
["Pour Hold Anim Test"] = {
248418,
},
["Vínculo de corazón vil desgarrado"] = {
248419,
},
["Círculo de brujas - Visual"] = {
248420,
},
["Usando pergamino de Inferno..."] = {
248421,
},
["Quémalo con fuego"] = {
248422,
},
["Acopio de poder"] = {
248424,
355049,
},
["Montar caballo"] = {
248426,
248440,
},
["Fuego genérico - Disolver"] = {
248427,
},
["Credit - Eastern Effigy"] = {
248428,
},
["Credit - Southern Effigy"] = {
248429,
},
["Credit - Western Effigy"] = {
248430,
},
["Stratholme Intro Scene"] = {
248435,
},
["Pergamino de Sanación milagrosa"] = {
248438,
},
["Imágenes de fatalidad"] = {
248442,
248444,
},
["Astucia del forestal"] = {
248443,
},
["Crear a Tick"] = {
248447,
},
["Escena introductoria de Andorhal"] = {
248448,
},
["Escena introductoria de Hyjal"] = {
248449,
},
["Escena introductoria de Pozo de la Eternidad"] = {
248450,
},
["Open L'ura's Door Conversation"] = {
248451,
},
["Door Barrier Visual"] = {
248453,
},
["Abrir barrera de puerta"] = {
248460,
248461,
1265989,
1270790,
},
["Credit - Lesser Effigy"] = {
248462,
},
["Guía a Xe'ra"] = {
248463,
},
["Fuegos artificiales de Cima del Trueno"] = {
248464,
},
["Introducción de señora Ssin"] = {
248465,
},
["Fuegos artificiales festivos"] = {
248469,
308211,
1252155,
},
["Volar a Hondonada Penumbrosa"] = {
248470,
},
["Cosmetic - Kneel and Channel"] = {
248472,
},
["Conocimiento del campo de batalla"] = {
248473,
},
["Mortemaldito"] = {
248476,
255674,
271231,
271919,
278242,
},
["Teletransporte: Reino de la muerte (Falso)"] = {
248477,
248560,
},
["Sed de vileza"] = {
248479,
},
["Invocar bastón de Saprish"] = {
248480,
1266451,
},
["Observar bastón de Saprish"] = {
248481,
},
["Invocar marcador de salto"] = {
248482,
},
["Dreadlord Spawn"] = {
248493,
},
["Pergamino de ilusión"] = {
248495,
},
["Guadaña arrolladora"] = {
248499,
342050,
342581,
},
["Cielo de dios antiguo"] = {
248514,
},
["Aparece Talgath"] = {
248520,
},
["Ilusión sombría - Visual"] = {
248524,
},
["Forma de Gral"] = {
248527,
},
["Nadador letal"] = {
248528,
},
["Cancelar Forma de tiburón"] = {
248530,
265418,
265556,
345123,
},
["Ofrenda de Gral"] = {
248534,
},
["_JKL - AI Behavior Tree Test"] = {
248536,
},
["Teletransporte al Vindicaar"] = {
248543,
250329,
250362,
250365,
250367,
251898,
251906,
251907,
258297,
258298,
},
["La llegada"] = {
248544,
257565,
},
["Invocar diálogo de misión interactivo"] = {
248548,
248549,
},
["Disco volador de la Legión"] = {
248550,
},
["Invocar Falsario de la cripta"] = {
248551,
},
["Teletransporte: Amparo del Ocaso"] = {
248554,
248561,
265251,
},
["Lanzamiento invertido - Cromi - Montar"] = {
248555,
},
["Montar a Arión"] = {
248559,
},
["Spire of Woe Trigger"] = {
248564,
},
["Kill Credit: Any Spire Dismantled"] = {
248565,
},
["Cofre de oro"] = {
248568,
248571,
248573,
},
["Boost 2.0 - Immune Damage - Cast Visual"] = {
248570,
},
["Explosión abrumadora"] = {
248572,
},
["Step 2 Start Conversation"] = {
248574,
},
["Warfront Cleanup"] = {
248575,
},
["Ebacuerno - Dios antiguo sometido"] = {
248576,
249007,
},
["Step 3 Start Conversation"] = {
248577,
},
["Step 3 End Conversation"] = {
248578,
},
["Boost 2.0 - Healer - Trigger Heal Event"] = {
248581,
},
["Diseño: Ancla de laja vil"] = {
248582,
},
["Caparazón de Krubbs"] = {
248584,
},
["Diseño: Coraza de empírium"] = {
248589,
},
["Aguas vinculantes"] = {
248596,
273276,
},
["Esquema: Zapatillas de reducción gravitacional"] = {
248600,
},
["Invocar elemental de las mareas enlazado"] = {
248605,
272257,
278986,
},
["Barrido filoso"] = {
248606,
},
["Comprobar la presencia de enemigos"] = {
248607,
248608,
248611,
},
["Holy Beam (Base to Base)"] = {
248610,
},
["Talgath Conversation"] = {
248614,
},
["Velen Flashback: Sargeras Appears to the Triumvirate"] = {
248615,
248617,
},
["Despawn Personal Phase"] = {
248618,
254370,
279110,
285750,
294169,
295156,
295611,
296680,
298541,
309824,
313650,
325979,
325980,
326578,
326591,
326592,
340029,
343583,
346996,
353002,
407400,
430781,
},
["Spin Up Personal Phase"] = {
248619,
},
["Nacido para asesinar"] = {
248621,
248622,
252095,
},
["Plegaria final"] = {
248628,
},
["Pandilla reunida"] = {
248630,
},
["Vuelo en cohete fuera de la Explanada Hendida"] = {
248633,
},
["Salamandra prepara el cohete"] = {
248634,
},
["Revelar cohete"] = {
248635,
},
["Sacrificio de los débiles"] = {
248645,
248662,
315832,
316037,
316077,
329395,
351686,
453056,
1259886,
},
["Q47596 Turn-in"] = {
248647,
248649,
},
["¡Brebaje de ojo de tigre!"] = {
248648,
},
["Esquema: Generador de agujero de gusano: Argus"] = {
248661,
},
["Grenja Skull: Gossip Option 1"] = {
248666,
},
["Fervor de la Luz"] = {
248667,
},
["Géiser de azerita"] = {
248668,
291100,
291102,
},
["Tormento desbocado"] = {
248669,
248671,
},
["TEST Ride Vehicle"] = {
248670,
},
["Grenja Skull: Gossip Option 2"] = {
248673,
},
["Invocar nodo de captura de azerita"] = {
248674,
262748,
262749,
},
["Grenja Skull: Gossip Option 3"] = {
248677,
},
["Grenja Skull: Gossip Option 4"] = {
248678,
},
["Invocar cañón"] = {
248679,
267200,
268169,
268201,
},
["Volni Skull: Gossip Option 1"] = {
248680,
},
["Volni Skull: Gossip Option 2"] = {
248681,
},
["Volni Skull: Gossip Option 3"] = {
248682,
},
["Volni Skull: Gossip Option 4"] = {
248683,
},
["Man'zul Skull: Gossip Option 1"] = {
248684,
},
["Man'zul Skull: Gossip Option 2"] = {
248685,
},
["Man'zul Skull: Gossip Option 3"] = {
248686,
},
["Man'zul Skull: Gossip Option 4"] = {
248687,
},
["Activar azerita"] = {
248688,
305698,
},
["Encadenamiento"] = {
248690,
},
["Talgath Encounter End"] = {
248692,
248693,
},
["Canción de los mares"] = {
248694,
248695,
289971,
289974,
289975,
1240083,
1249457,
},
["Objetivo completado: Cañón de arma disparado"] = {
248699,
},
["Montar burro"] = {
248703,
},
["Conversación de disparo de cañón de arma"] = {
248704,
},
["_JKL - Behavior Tree - Apply Marker Aura - X"] = {
248723,
},
["Ecos de fatalidad"] = {
248725,
248732,
248740,
248835,
},
["_JKL - Behavior Tree - Cancel Marker Aura - X"] = {
248726,
},
["7.3 Argus Dungeon - Void Brute Mythic Image"] = {
248727,
},
["Barril de pescado"] = {
248728,
410949,
},
["Llamado ardiente"] = {
248729,
},
["El llamado de la sirena: Forzar lanzamiento de reproducción de escena"] = {
248731,
},
["¿Contra las cuerdas?"] = {
248734,
},
["Crepúsculo eterno"] = {
248736,
},
["The Siren's Call: Teleport 2"] = {
248738,
},
["Advertir a los jugadores sobre Crepúsculo eterno"] = {
248742,
},
["Crédito de Nara Ferocrín"] = {
248746,
},
["Crédito de Kador Cirrocanto"] = {
248751,
},
["Diseño: Calzones de tejido de luz (rango 1)"] = {
248752,
},
["Treta de ladrones"] = {
248762,
},
["Camuflaje del Vindicaar"] = {
248778,
248820,
},
["Embozo de ecos arcanos"] = {
248779,
250832,
251491,
251492,
254809,
},
["Lanza de la perdición"] = {
248789,
248861,
},
["Lista de diseños: Tallado de gemas de Argus"] = {
248792,
},
["Crédito de Aponi Crin Brillante"] = {
248793,
},
["Lista de diseños: Coronas de Argus"] = {
248797,
},
["Lista de patrones: Peletería de Argus"] = {
248798,
},
["Acometida de cruzado"] = {
248802,
248803,
249982,
},
["Marca al tiburón blanco"] = {
248805,
},
["Aplauso"] = {
248806,
},
["Cortar cebollas"] = {
248808,
250130,
},
["Invocar a Níquel"] = {
248809,
},
["Permanent Feign Death (Stun, Untrackable, Force Var 0)"] = {
248811,
},
["Eligible for Personal Phase"] = {
248816,
254937,
},
["Silencio consumidor"] = {
248818,
},
["Perro de caza"] = {
248828,
},
["Verificar aparición de evento 1"] = {
248834,
},
["Plátanos de la invisibilidad"] = {
248838,
283930,
},
["Engendrar clon"] = {
248840,
},
["Invocar la Luz"] = {
248851,
},
["Verificación de aparición de evento 2"] = {
248852,
},
["Verificación de aparición de evento 3"] = {
248853,
},
["Verificación de aparición de evento 4"] = {
248854,
},
["Maestría en portales"] = {
248855,
},
["Succión mágica"] = {
248857,
250179,
},
["Agua de visión"] = {
248858,
},
["Remaches de empírium"] = {
248864,
},
["Cosmetic - Ball On Horn DNT"] = {
248866,
},
["Peto de empírium"] = {
248867,
},
["Cosmetic - Flowers On Head DNT"] = {
248868,
},
["Placa trasera de empírium"] = {
248869,
},
["Prototipo de zapatillas de reducción gravitacional - Cubierta"] = {
248872,
},
["Prototipo de zapatillas de reducción gravitacional"] = {
248873,
248874,
248875,
},
["Calibración de zapatillas"] = {
248876,
248877,
},
["Bendición de serafín"] = {
248878,
290788,
290789,
},
["Prototipo de zapatillas de reducción gravitacional - Salto 01"] = {
248879,
},
["Prototipo de zapatillas de reducción gravitacional - Salto 02"] = {
248880,
},
["Prototipo de zapatillas de reducción gravitacional - Salto 03"] = {
248881,
},
["Cargar bolsón"] = {
248886,
},
["Polimorfia crítica"] = {
248888,
},
["Aparición distorsionada"] = {
248891,
},
["Desaparición distorsionada"] = {
248893,
},
["Fundición sagrada con haz de luz (Aparición)"] = {
248895,
},
["Teletransporte a faro de regreso"] = {
248899,
},
["Una dama cruel - Despejar auras"] = {
248903,
},
["Poción de potenciación"] = {
248905,
248921,
},
["Una dama cruel - Aura de texto 01"] = {
248907,
},
["Una dama cruel - Aura de texto 02"] = {
248908,
},
["Aceite para curtido de Enstraa"] = {
248914,
},
["Destruir materiales - Abandonar - Coraza de empírium"] = {
248916,
},
["Tocado por la tormenta"] = {
248918,
257773,
371581,
388935,
389544,
389592,
389608,
},
["Bendición del clamacielos"] = {
248922,
257730,
},
["Reproducir escena de cliente"] = {
248923,
248955,
258631,
258633,
279570,
},
["Feeding Dinos DNT"] = {
248924,
},
["Abandonar vehículo de teletransporte"] = {
248935,
249937,
249939,
},
["Vudú de libertad"] = {
248936,
},
["Diadema de empírium"] = {
248937,
},
["Engaste de empírium para jeseliana"] = {
248938,
},
["Engaste de empírium para malaquita rubicunda"] = {
248939,
},
["Corona de empírium"] = {
248940,
},
["Destruir materiales - Abandonar - Corona de empírium"] = {
248943,
},
["Llanto"] = {
248944,
410374,
},
["Grietas terrestres"] = {
248946,
288423,
},
["Forma sagrada"] = {
248948,
},
["Cadáver abrasado"] = {
248949,
},
["Horde Spawner"] = {
248950,
},
["Grant Light's Judgment Trigger"] = {
248952,
},
["Otorgar Vínculo de corazón vil"] = {
248953,
},
["Periódico"] = {
248957,
272952,
328005,
328759,
336104,
1236817,
},
["Insectos mordedores"] = {
248961,
},
["Animation Test - Cauldron"] = {
248963,
},
["Destrozos..."] = {
248964,
},
["Abandon Scenario - Felwing Ledge"] = {
248966,
},
["Abandon Scenario - Dispersion of the Discs"] = {
248967,
},
["Abandon Scenario - Stirring in the Shadows"] = {
248969,
},
["Tropa de Argus - Reclutar quiebrevil"] = {
248970,
},
["Abandon Scenario - Throne of the Four Winds"] = {
248971,
},
["Tropa de Argus - Reclutar vaciotábido"] = {
248972,
},
["Abandon Scenario - Trial of Rage"] = {
248973,
},
["Tropa de Argus - Reclutar Ejército de la Luz"] = {
248974,
},
["Animation Test - Sharpening Stone"] = {
248975,
},
["Animation Test - Jar Hold"] = {
248977,
},
["Quiebrevil"] = {
248978,
248979,
},
["Vaciotábido"] = {
248980,
248981,
},
["Ejército de la Luz"] = {
248982,
248983,
},
["Cólera sagrada"] = {
248986,
248987,
343154,
},
["Elegir Invocar la Luz"] = {
248996,
},
["Otorgar Invocar la Luz"] = {
248997,
},
["Animation Test - Troll Wheelbarrow"] = {
248998,
},
["Elegir Dispositivo de camuflaje del Vindicaar"] = {
248999,
},
["Otorgar Dispositivo de camuflaje del Vindicaar"] = {
249000,
},
["Otorgar Faro de teletransporte del Vindicaar"] = {
249001,
},
["Elegir Faro de teletransporte del Vindicaar"] = {
249002,
},
["Elegir engranaje bélico templeluz"] = {
249003,
},
["Otorgar Traje mecánico de los Templeluz"] = {
249004,
},
["Engendrar puerta"] = {
249005,
249915,
249950,
},
["Desfasaje superior"] = {
249009,
},
["Crear cebolla"] = {
249012,
},
["Retroalimentación - Pisadas hediondas"] = {
249014,
},
["Retroalimentación - Ascua ardiente"] = {
249015,
},
["Retroalimentación - Objetivo"] = {
249016,
},
["Retroalimentación - Singularidad arcana"] = {
249017,
},
["Aura de detección"] = {
249044,
307393,
436330,
},
["Bear Fishing"] = {
249045,
},
["Placed Kill Credit"] = {
249046,
249938,
250116,
258232,
},
["Apocalypse Blast Trigger"] = {
249048,
},
["¡+2 puntos de victoria!"] = {
249049,
},
["¡+1 punto de victoria!"] = {
249050,
},
["¡+16 puntos de victoria!"] = {
249051,
},
["¡+12 puntos de victoria!"] = {
249052,
},
["Potenciación - Amarillo"] = {
249053,
249907,
},
["Potenciación - Rojo"] = {
249054,
249908,
},
["Potenciación - Verde"] = {
249055,
249909,
},
["Potenciación - Azul"] = {
249056,
249910,
},
["Cancelar Aura y actualizar Cambio de fase"] = {
249059,
},
["Area Trigger - On Enter Cast Spell On Area Trigger Creator (Only Own Summons)"] = {
249061,
},
["Area Trigger - On Leave Cast Spell On Area Trigger Creator (Only Own Summons)"] = {
249062,
},
["Que salga todo"] = {
249063,
256204,
},
["7.3 Test (Area Trigger Range Check Summons) - ELM"] = {
249064,
},
["Sapos capturados"] = {
249076,
},
["Acceso inestable"] = {
249082,
},
["Hablar con el partidario de Zul"] = {
249083,
277176,
277177,
},
["Bestia mensajera"] = {
249092,
249093,
},
["Teletransportador"] = {
249094,
1224523,
1230515,
1230526,
1230527,
1264244,
1264261,
1264267,
},
["Escala de modificación +40%"] = {
249096,
1271264,
},
["Campo de fuego cosmético de traje de batalla"] = {
249099,
249100,
},
["Credit - Onion Looted"] = {
249102,
},
["Atravesar las puertas"] = {
249106,
249107,
},
["Liberar sangriposas"] = {
249108,
250131,
},
["Administración de veneno"] = {
249110,
250132,
},
["Boss Fell Reaver Approach"] = {
249111,
249112,
},
["Disipación débil"] = {
249115,
},
["Jefe Atracador vil derrotado"] = {
249117,
},
["Cosmético - Drenar señor del Vacío debilitado"] = {
249120,
},
["Fatalidad devastadora"] = {
249121,
357551,
467900,
},
["Boss Portal Keeper Approach"] = {
249124,
},
["Jefe Vigilante de portal derrotado"] = {
249125,
},
["Escudo corrompido"] = {
249129,
},
["Escudo de fuego"] = {
249130,
259918,
259919,
286425,
424319,
1286907,
},
["Tábido famélico - Canibalismo - Cosmético de supuración"] = {
249133,
},
["Aegwynn's Ward Visual"] = {
249136,
249161,
},
["Boss Hounds Approach"] = {
249145,
249424,
},
["Jefes canes derrotados"] = {
249147,
},
["Boss War Council Approach"] = {
249152,
},
["Jefe de Consejo de guerra derrotado"] = {
249154,
},
["Prueba 01"] = {
249166,
},
["Carga anexada"] = {
249197,
249524,
},
["Troll Forest Cafe: Area Trigger Rain F/X"] = {
249199,
},
["Oleada del terror"] = {
249246,
249248,
},
["Boss Eonar Approach"] = {
249247,
},
["Oleadas del terror"] = {
249250,
},
["Falla ardiente"] = {
249252,
249253,
249254,
},
["Empellón"] = {
249261,
249717,
253675,
253676,
255321,
255322,
258846,
264459,
321085,
323151,
},
["Falla vil"] = {
249262,
249265,
249266,
},
["Invocar Combatiente demoníaco"] = {
249280,
},
["Desintegración consumidora"] = {
249293,
},
["Fango del Vacío - Efecto de pantalla"] = {
249294,
},
["Transformación de Eonar"] = {
249296,
},
["Llamas de reoriginación"] = {
249297,
249303,
249418,
},
["Ataque enajenado"] = {
249298,
},
["Pedido de ayuda"] = {
249306,
261499,
292217,
299784,
299903,
325716,
330039,
338471,
342378,
364986,
444808,
444836,
444918,
445126,
445312,
448251,
449830,
449837,
463103,
463110,
1227400,
1318983,
},
["Invocar Combatiente templeluz"] = {
249321,
255706,
},
["Armonización - Amarillo"] = {
249323,
},
["Armonización - Rojo"] = {
249324,
},
["Armonización - Verde"] = {
249325,
},
["Armonización - Azul"] = {
249326,
},
["Reforjando llave de la armería"] = {
249330,
},
["Invocar Guardias etéreos"] = {
249335,
249336,
},
["Movimiento planetario"] = {
249347,
},
["Velocidad de crucero"] = {
249352,
},
["Modo espectro"] = {
249359,
249362,
},
["Vendando..."] = {
249366,
},
["Jefe Eonar salvado"] = {
249373,
},
["Alijo de suministros de guerra"] = {
249376,
249378,
},
["Cosmético - Sanar - Canalización"] = {
249402,
},
["Visuales de la puerta"] = {
249432,
},
["Invocar orbes explosivos"] = {
249440,
},
["Ala 01 despejada"] = {
249441,
249674,
},
["Puerta de la armería abierta"] = {
249444,
},
["Desbloquea la armería del triunvirato"] = {
249446,
},
["Partida del Vindicaar"] = {
249454,
},
["Llegada del Vindicaar"] = {
249456,
},
["Estallido arruinador"] = {
249458,
},
["Charco de las sombras"] = {
249469,
},
["Cubierta cosmética de fragmento"] = {
249470,
},
["¡Todo a babor!"] = {
249489,
},
["¡Todo a estribor!"] = {
249490,
},
["¡A toda velocidad!"] = {
249491,
},
["Corbeta kultirana"] = {
249498,
},
["Shadow State"] = {
249500,
},
["Generic - Town Advert - Socialize with passerby (target self)"] = {
249526,
},
["Motores"] = {
249536,
},
["Demolición diabólica"] = {
249539,
249541,
},
["Corrida estruendosa"] = {
249543,
249544,
249547,
249549,
},
["Salir de la nave"] = {
249568,
},
["Peñón"] = {
249569,
},
["¡Cañones a babor, fuego!"] = {
249592,
},
["¡Cañones a estribor, fuego!"] = {
249594,
},
["Fel State"] = {
249595,
},
["Viento de cola"] = {
249597,
270001,
284573,
308200,
374149,
374154,
375556,
378105,
391958,
393597,
398280,
398283,
},
["Esencia en erupción"] = {
249629,
},
["Generic - Town NPC - Worker - Push Need - Carry Load to Drop Point, Self"] = {
249650,
},
["Sello de la armería"] = {
249655,
},
["Abrir la armería"] = {
249656,
},
["Pozo sagrado"] = {
249676,
249677,
250707,
},
["Exterminación resonante"] = {
249680,
249686,
249724,
},
["Generic - Town NPC - Worker - Remove Need - Carry Load to Drop Point, Self"] = {
249683,
},
["Empezar partida"] = {
249685,
249862,
253671,
253672,
},
["Cambiar asiento"] = {
249695,
},
["Corte de comida"] = {
249697,
},
["Restablecer facción"] = {
249708,
253674,
260915,
},
["Escudo de luz potenciado"] = {
249715,
},
["Hélice"] = {
249716,
249725,
},
["Vínculo de dolor"] = {
249755,
},
["Aproximación de cazarrecompensas jefe"] = {
249794,
},
["Aproximación de ingeniero jefe"] = {
249802,
},
["Comandante Atalaa asesinada"] = {
249805,
},
["Ingeniero jefe derrotado"] = {
249807,
},
["No interactuable"] = {
249823,
253280,
253281,
336705,
},
["Tempestad infernal"] = {
249854,
249855,
249856,
249857,
},
["Semblante del Titán"] = {
249863,
},
["Attack Aura"] = {
249865,
},
["Ganador"] = {
249868,
255320,
255335,
369809,
369810,
412514,
},
["Patada de burro"] = {
249869,
},
["Mícronax"] = {
249870,
249889,
},
["Garras abrasadoras"] = {
249875,
249876,
404939,
404942,
},
["Oleada virulenta"] = {
249877,
249878,
249879,
249880,
249881,
249882,
},
["Enfoque de Mícronax"] = {
249888,
},
["Reprensión sagrada"] = {
249896,
249897,
249901,
249902,
249903,
250366,
250702,
254521,
254523,
},
["Holy Retribution Cosmetic"] = {
249898,
249899,
},
["Invocar barrera frágil 3"] = {
249906,
},
["Curso de entrenamiento - Marcar controlador"] = {
249911,
},
["Mejora de arma"] = {
249920,
},
["Pérdida vil"] = {
249922,
},
["Máscara de médico brujo"] = {
249925,
},
["Engendro de alma"] = {
249926,
},
["Golpe de la garra"] = {
249932,
249933,
252112,
},
["Introducción de la conversación"] = {
249940,
},
["Cierre de la conversación"] = {
249941,
},
["Control de alma"] = {
249943,
},
["Comenzar la conversación de la Guardia de las Sombras"] = {
249945,
},
["Emanación oscura"] = {
249946,
},
["Destruir el muro, comenzar el asalto"] = {
249952,
},
["Obliterium primigenio"] = {
249954,
249956,
249957,
249958,
249959,
249960,
249961,
249962,
249964,
249965,
249966,
},
["Invocar Caminante intersticial después del jefe 2"] = {
249955,
},
["Caminante intersticial toma el bastón - Conversación de la primera parte"] = {
249963,
},
["Despawn Saprish's Staff"] = {
249967,
},
["Arma sagrada"] = {
249976,
432472,
432502,
432616,
432757,
441590,
},
["Cielo en llamas"] = {
249984,
270758,
},
["Sin Residuo de azerita"] = {
249986,
},
["Conversación inicial con Alleria"] = {
249987,
},
["Poder del loa"] = {
249990,
},
["Misil con propulsión a cohete"] = {
249991,
},
["Acuanado"] = {
249992,
257864,
387732,
389745,
},
["Velocidad absurda"] = {
249998,
},
["Poder de absorción - Conversación de la etapa 2"] = {
249999,
},
["Desfasaje sombrío"] = {
250000,
308575,
334973,
334975,
335269,
},
["Conversación donde Alleria describe a L'ura"] = {
250011,
},
["Ecos de Shadra"] = {
250013,
250020,
250022,
250028,
250050,
256036,
256116,
257066,
257074,
257291,
258611,
258612,
263069,
263092,
263093,
263094,
263096,
263100,
},
["Poder de absorción - Conversación de introducción"] = {
250014,
},
["Poder de absorción - Conversación de la etapa 3"] = {
250015,
},
["Poder de absorción - Conversación de etapa de cierre"] = {
250016,
},
["Start Final Argus Dungeon Scene (No Cutscene)"] = {
250018,
},
["Alleria Transforms Conversation (No Cutscene)"] = {
250019,
},
["Start Final Argus Dungeon Scene (With Cutscene)"] = {
250021,
},
["Embeleso contrahechizo"] = {
250023,
},
["Alleria Transforms Conversation (With Cutscene) Pt 1"] = {
250024,
},
["Alleria Transforms Conversation (With Cutscene) Pt 2"] = {
250025,
},
["Flame Conversation"] = {
250026,
},
["Forma de Alleria del Vacío"] = {
250027,
},
["Determinar el fin del calabozo de Argus"] = {
250029,
},
["Drenando sangre"] = {
250031,
},
["Arsenal: Armas de los Templeluz"] = {
250032,
},
["VT"] = {
250035,
},
["Restos sombríos"] = {
250036,
263098,
},
["ADRPVT - Final"] = {
250038,
},
["Indefenso"] = {
250044,
360415,
},
["Crear grabado"] = {
250052,
250054,
250056,
250058,
},
["Sésil activado"] = {
250061,
},
["Sésil desactivado"] = {
250062,
},
["Pergamino de guía de Kajosh"] = {
250082,
},
["Credit - Lucille Waycrest"] = {
250087,
},
["Carga explosiva"] = {
250090,
271451,
329598,
423992,
},
["Corredor de bala de cañón"] = {
250091,
},
["Libro de los Muertos"] = {
250092,
},
["Lucubraciones de Aman'Thul"] = {
250095,
250097,
},
["Marcar a Reade"] = {
250098,
},
["Conversation - Area Secured"] = {
250099,
},
["Vigilante activado"] = {
250100,
},
["Golpe esquelético"] = {
250102,
},
["Crédito - Aldeano 01 interrogado"] = {
250105,
},
["Crédito - Aldeano 02 interrogado"] = {
250106,
},
["Crédito - Aldeano 03 interrogado"] = {
250107,
},
["Crédito - Aldeano 04 interrogado"] = {
250108,
},
["Crédito - Aldeano 05 interrogado"] = {
250109,
},
["Crédito - Aldeano interrogado"] = {
250110,
},
["Lo'gwush, el valiente"] = {
250115,
},
["Impacto de ¡Despegue!"] = {
250117,
},
["Marcar a Lucille"] = {
250118,
},
["Ordenar a Rebecca que se mueva a la ubicación C"] = {
250119,
},
["Marked Shot"] = {
250121,
250133,
},
["Hunter's Mark"] = {
250124,
},
["Aceptar CP"] = {
250125,
253441,
253444,
253446,
253449,
253451,
253453,
253456,
253458,
253460,
253462,
253464,
253466,
253468,
253470,
253472,
253474,
253476,
253478,
253480,
253482,
253484,
253486,
253488,
253490,
253492,
265604,
},
["Completar CP"] = {
250126,
253442,
253445,
253447,
253450,
253452,
253454,
253455,
253457,
253459,
253461,
253463,
253465,
253467,
253469,
253471,
253473,
253475,
253477,
253479,
253481,
253483,
253485,
253487,
253489,
253491,
265607,
},
["Toque de Krag'wa"] = {
250127,
259947,
},
["Disipación de toque de Krag'wa"] = {
250134,
},
["Pisadas hediondas"] = {
250139,
250140,
314361,
314363,
314364,
},
["Granada de azerita"] = {
250141,
250142,
258672,
258673,
274680,
274686,
282553,
282894,
383675,
},
["Runa vantus: Aggramar"] = {
250143,
250144,
},
["Runa vantus: Argus, el Asolador"] = {
250145,
250146,
},
["Runa vantus: Kin'garoth"] = {
250147,
250148,
},
["Runa vantus: Eonar, la Protectora"] = {
250149,
250150,
},
["Runa vantus: Rompemundos garothi"] = {
250152,
250153,
},
["Bolsas de sangre"] = {
250154,
},
["Runa vantus: Canes manáfagos de Sargeras"] = {
250155,
250156,
},
["Runa vantus: Cazador de almas Imonar"] = {
250157,
250158,
},
["Runa vantus: Vigilante de portales Hasabel"] = {
250159,
250160,
},
["Runa vantus: El Aquelarre de las shivarra"] = {
250162,
250163,
},
["Runa vantus: Varimathras"] = {
250164,
250165,
},
["Runa vantus: Consejo de guerra"] = {
250166,
250167,
},
["Velen Flashback: Escape from Argus"] = {
250174,
254671,
},
["Carga de bolsón templeluz"] = {
250175,
250176,
},
["Despawn Velen"] = {
250178,
},
["Amplificar grieta del Vacío"] = {
250182,
250185,
251115,
251116,
},
["Haz estruendoso"] = {
250183,
250186,
253000,
},
["Fragmento del Vacío"] = {
250188,
250639,
250641,
251117,
251118,
254748,
254750,
467575,
},
["Max Energy"] = {
250189,
},
["Tótem de reanimación"] = {
250190,
252720,
252726,
252728,
253626,
},
["Vudú malo"] = {
250192,
255960,
255967,
255968,
255970,
255971,
255972,
272618,
},
["Cierre de conversación"] = {
250197,
},
["Invocar bestia de sangre en llamas"] = {
250198,
},
["Recoger otolombriz"] = {
250199,
},
["Crear conversación CP"] = {
250200,
250202,
251632,
251633,
},
["El hijo de la luz y las sombras"] = {
250203,
254677,
1270272,
},
["Distorsión completa"] = {
250204,
},
["Bursting Shot"] = {
250205,
250206,
250207,
},
["Reparando"] = {
250209,
258877,
272811,
272813,
287523,
289067,
289068,
289069,
289070,
291491,
293702,
313599,
333690,
359362,
363809,
392129,
404322,
407181,
459302,
459305,
459308,
459309,
459310,
1226292,
1241817,
1268929,
1271768,
},
["Tótem de alma"] = {
250210,
255642,
},
["Caídastral"] = {
250225,
250226,
250228,
},
["Ancla de almas"] = {
250229,
256675,
259537,
},
["Event - Onions Cut"] = {
250231,
},
["Event - Flies Released"] = {
250232,
},
["Event - Toxin Given"] = {
250233,
},
["Rayo desintegrador"] = {
250234,
250235,
250236,
250237,
250239,
250242,
250248,
250249,
252459,
272109,
272110,
272115,
274113,
279887,
279896,
280935,
},
["Maleficio de aprendiz: sáurido"] = {
250238,
},
["Dilatación de poder"] = {
250244,
},
["Poder menguante"] = {
250246,
427626,
},
["Void Portal Channel"] = {
250250,
},
["Precognición temporal"] = {
250252,
250253,
252488,
},
["Arma preparada"] = {
250254,
},
["Lanza de choque potenciada"] = {
250255,
},
["Electrificar potenciado"] = {
250256,
250257,
},
["Salto tóxico"] = {
250258,
250259,
250708,
262938,
262939,
395961,
395963,
395964,
},
["Transformación de dragón a humanoide"] = {
250260,
},
["¡Suelta eso!"] = {
250261,
267134,
},
["Sangre volátil"] = {
250262,
250263,
262263,
273652,
274413,
1225044,
1225046,
1226528,
},
["Pergaminos robados"] = {
250265,
},
["Generic Energize 50 Energy"] = {
250274,
},
["Huevo de tortuga"] = {
250276,
},
["Sumergido - NYI"] = {
250277,
},
["Dardos envenenados"] = {
250278,
},
["Traje dañado"] = {
250279,
250286,
},
["Dardo con punta envenenada"] = {
250280,
267934,
},
["Furia de la Luz"] = {
250281,
250282,
250283,
},
["Pergamino de ilusión: Bribón"] = {
250284,
250337,
},
["Terror inducido por veneno"] = {
250285,
},
["Recién envenenado"] = {
250291,
},
["Tiempo de reutilización de Sentencia de la Luz"] = {
250300,
},
["Verifica si ambas misiones se han completado"] = {
250304,
},
["Marcar misión"] = {
250307,
251520,
431124,
431126,
431127,
431130,
1248019,
},
["Soltar bolsa de sangre"] = {
250308,
250310,
},
["Liberar Templeluz"] = {
250325,
},
["Aliado templeluz"] = {
250327,
250336,
250339,
250341,
},
["Tormento de Aman'Thul"] = {
250335,
252479,
259068,
},
["Invocar zombi espiritual"] = {
250338,
},
["Nature Dissolve Out DNT"] = {
250344,
},
["Seguidor de Bwonsamdi"] = {
250354,
},
["Polvo al polvo"] = {
250355,
},
["Cadáveres en llamas de PNJ"] = {
250358,
},
["Pulverizador de descarga de agua"] = {
250359,
},
["Ola de sanación en masa"] = {
250360,
},
["Habitante de la cueva"] = {
250364,
},
["Hedor nocivo"] = {
250368,
259572,
301826,
301850,
},
["Náusea persistente"] = {
250372,
259574,
},
["Corazón de Luz"] = {
250383,
},
["Coraza refractaria"] = {
250386,
252207,
252208,
},
["Invocar otolombrices"] = {
250387,
},
["Whirlwind"] = {
250392,
250395,
},
["Carga felina"] = {
250396,
250397,
250398,
250399,
},
["Test Armor"] = {
250400,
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
["Evacuación"] = {
250404,
319079,
319295,
319760,
433413,
1239742,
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
["Blizzard"] = {
250423,
250424,
},
["Carne cruda"] = {
250426,
294947,
},
["Traje destruido"] = {
250427,
},
["Animaciones ebrias"] = {
250429,
},
["Encendido de matriz"] = {
250430,
},
["Matrix Bunny"] = {
250431,
},
["Salto del cruzado"] = {
250434,
251484,
251485,
251691,
},
["Engranaje bélico templeluz activado"] = {
250437,
},
["Consumir comida"] = {
250438,
250439,
250493,
},
["Frozen Orb"] = {
250440,
250441,
},
["Area Trigger"] = {
250444,
287902,
287903,
287904,
287905,
287906,
287907,
287908,
287909,
287910,
287911,
287912,
287913,
326959,
327954,
344233,
414860,
422349,
},
["Baldosa llameante"] = {
250450,
250452,
298301,
},
["Mutación sangrienta"] = {
250451,
258080,
},
["Rompetierras"] = {
250453,
375685,
397639,
397641,
397643,
408995,
408996,
418119,
433216,
435018,
435020,
435021,
435022,
435023,
435024,
435025,
},
["Baldosa eléctrica"] = {
250456,
250457,
},
["Baldosa nimba"] = {
250459,
250460,
330751,
464063,
},
["Comunicación de sangre"] = {
250465,
},
["A Colorful Key - Kill Credit - Blue Gem"] = {
250468,
},
["A Colorful Key - Kill Credit - Red Gem"] = {
250469,
},
["A Colorful Key - Kill Credit - Green Gem"] = {
250470,
},
["A Colorful Key - Kill Credit - Orange Gem"] = {
250471,
},
["A Colorful Key - Kill Credit - Purple Gem"] = {
250472,
},
["A Colorful Key - Kill Credit - Yellow Gem"] = {
250473,
},
["Buff Ground Visual"] = {
250476,
},
["Baldosa con pinchos"] = {
250477,
250478,
250479,
},
["Trampas mogu"] = {
250480,
},
["Aumento de daño y sanación insular"] = {
250483,
},
["Toma la matriz y activa Sentencia de la Luz"] = {
250492,
251548,
},
["AI Avoidance Stalker"] = {
250496,
},
["Taxi Node"] = {
250498,
},
["Sombras inmortales"] = {
250502,
250503,
},
["[DNT] Q: 47696 General Trigger 1"] = {
250506,
},
["[DNT] Q: 47696 General Trigger 2"] = {
250508,
},
["AI Cast - Blue Gem"] = {
250512,
},
["AI Cast - Green Gem"] = {
250513,
},
["AI Cast - Orange Gem"] = {
250514,
},
["AI Cast - Purple Gem"] = {
250515,
},
["AI Cast - Red Gem"] = {
250516,
},
["AI Cast - Yellow Gem"] = {
250517,
},
["Peñón de aterrizaje"] = {
250519,
250520,
},
["Sacudida de relámpago"] = {
250521,
},
["Visual de corriente del Vacío"] = {
250522,
},
["Haz amarillo"] = {
250525,
},
["Haz anaranjado"] = {
250526,
},
["Haz púrpura"] = {
250527,
261579,
271092,
},
["Ghost Beam Cosmetic"] = {
250528,
250625,
},
["Esencia espiritual"] = {
250529,
250530,
1233447,
1233478,
1284646,
1293072,
1293091,
},
["Invocar a los Templeluz"] = {
250531,
},
["Escudo de exánime"] = {
250532,
419539,
},
["Haz final"] = {
250534,
},
["Reemplazo de animación - Sirena de pie"] = {
250535,
},
["Class Hall - Brawlers - Fight 04 - Clear Overmax Reward Credit"] = {
250536,
},
["Class Hall - Brawlers - Fight 03 - Clear Overmax Reward Credit"] = {
250537,
},
["Class Hall - Brawlers - Fight 02 - Clear Overmax Reward Credit"] = {
250538,
},
["Class Hall - Brawlers - Fight 01 - Clear Overmax Reward Credit"] = {
250539,
},
["Class Hall - Brawlers - Intro - Clear Reward Credit"] = {
250540,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 01"] = {
250541,
},
["[DNT] Q: 47696 General Trigger 3"] = {
250542,
},
["Canción de Lugeia"] = {
250543,
},
["Tocar Exánime"] = {
250544,
},
["Enseñar taxinodo: Vindicaar 1"] = {
250545,
},
["Players Cast Ending"] = {
250553,
},
["Ritual de Bwonsamdi"] = {
250560,
},
["Encendiendo antorcha..."] = {
250572,
},
["Rugido estupefaciente"] = {
250573,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 02"] = {
250574,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 03"] = {
250575,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 04"] = {
250576,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 05"] = {
250577,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 06"] = {
250578,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 07"] = {
250579,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 08"] = {
250580,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 09"] = {
250581,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 10"] = {
250582,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 11"] = {
250583,
},
["Canal de estasis"] = {
250584,
251046,
},
["Saeta térrea"] = {
250586,
409016,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 01"] = {
250588,
},
["Saetas térreas"] = {
250593,
},
["Cosmetic - Emote Eat (Blood)"] = {
250594,
},
["Incienso de batalla"] = {
250595,
250596,
250597,
250599,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 02"] = {
250598,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 03"] = {
250600,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 04"] = {
250601,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 05"] = {
250602,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 06"] = {
250603,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 07"] = {
250604,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 08"] = {
250605,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 09"] = {
250606,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 10"] = {
250607,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 11"] = {
250608,
},
["Estado del Vacío"] = {
250611,
255954,
256112,
256482,
},
["Kill Credit: Chronicler Arnlek (H)"] = {
250612,
},
["Placeholder Pacing Quest"] = {
250614,
250615,
},
["Summon Turalyon and Event Validation"] = {
250620,
},
["Colapso de alma"] = {
250624,
346878,
346879,
},
["Explosión de filacteria"] = {
250626,
},
["Corrompido con magia vil"] = {
250631,
},
["Validated Quest Accept"] = {
250633,
254816,
254831,
},
["Llama fusionada"] = {
250634,
250676,
253082,
},
["Black Hole Channel"] = {
250635,
},
["Abordar vehículo - Viaje 001"] = {
250636,
},
["Fantasma sombrío - Visual"] = {
250638,
251383,
259678,
},
["Periodic Void Missile"] = {
250640,
250643,
250644,
254745,
254746,
},
["Bálsamo de jefe"] = {
250647,
251088,
},
["Toque del cosmos"] = {
250648,
},
["Void Orb Channel"] = {
250649,
},
["Encounter Start"] = {
250650,
},
["General Trigger 1:  Chronicler Arnlek (H)"] = {
250651,
},
["Void Affliction Channel"] = {
250654,
},
["Xibala Spawned DNT"] = {
250657,
},
["Xibala - Marcar jugador"] = {
250659,
},
["Machaque de falla"] = {
250660,
250661,
250730,
250850,
251679,
251680,
251681,
},
["Cacería fantasmal"] = {
250665,
255281,
255364,
255468,
},
["Estallido de ánima"] = {
250669,
275243,
1226091,
1226093,
1226095,
1226112,
1226115,
1226117,
1236578,
1239727,
1239728,
1239729,
1297432,
1297433,
},
["Teñido por la plaga"] = {
250674,
250678,
},
["Algo se mueve"] = {
250687,
250688,
250689,
250690,
},
["Poder fusionado"] = {
250692,
250740,
250753,
250756,
250759,
250761,
},
["Acumulación arcana"] = {
250693,
},
["Arrival at Wing 03"] = {
250695,
},
["Ingreso en área sagrada"] = {
250698,
},
["Aggramar Boss Approach"] = {
250700,
250728,
},
["Pyrox Trigger Aura"] = {
250705,
},
["Invocar activador"] = {
250710,
},
["Esfera animada"] = {
250715,
250716,
250717,
255731,
255732,
},
["Fuente de cinta de las almas"] = {
250719,
256668,
},
["Enseñar taxinodo: Refugio krokul"] = {
250720,
},
["Falla abrasadora"] = {
250722,
},
["Nova de escarcha"] = {
250729,
265193,
265194,
265584,
268762,
270613,
271817,
278968,
279549,
284879,
287456,
289219,
290356,
290357,
303308,
361495,
363355,
373597,
385700,
397236,
397237,
397238,
1271623,
1308990,
1308993,
},
["Check World State"] = {
250731,
},
["Bálsamo de lapidaria"] = {
250733,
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
["Copiar apariencia"] = {
250738,
460992,
},
["Visión de la tumba"] = {
250741,
},
["Force Cast Copy Appearance"] = {
250743,
},
["Reflector"] = {
250744,
},
["Sealed Void Cache Visual"] = {
250745,
},
["Shadow Pounce Achievement Effect"] = {
250747,
},
["Mirada cósmica"] = {
250752,
250755,
250757,
250758,
250763,
250824,
250900,
250912,
},
["Fango liberado"] = {
250764,
},
["Vacío succionante"] = {
250765,
250896,
251498,
1237153,
1262506,
1262507,
},
["Charco de vacío puro"] = {
250766,
},
["Robo de vida del Vacío"] = {
250767,
451311,
451963,
451964,
},
["Susurros de L'ura"] = {
250768,
},
["Llevando una manzana"] = {
250769,
},
["Llevando una poción"] = {
250770,
},
["Municiones explosivas"] = {
250771,
250772,
250773,
},
["Carga de cañón"] = {
250774,
252504,
252505,
},
["Chadwick - Paxton - Renegado sangrando"] = {
250778,
},
["Uso de vínculo con la matriz"] = {
250779,
},
["Reparando a Chadwick"] = {
250780,
254820,
},
["Palabra de L'ura"] = {
250781,
},
["Recuperación de piernas..."] = {
250782,
},
["Falla exotérmica"] = {
250789,
},
["Liberación de Alleria"] = {
250791,
},
["Determinación de Brisaveloz"] = {
250792,
250794,
},
["Verificar si todas las misiones se han completados"] = {
250795,
},
["Teletransporte de agujero de gusano"] = {
250796,
299083,
299084,
324031,
},
["Acercamiento de Varimathras"] = {
250797,
},
["Iniciar la gesta Desbloquea a los elfos del Vacío"] = {
250798,
},
["Impacto de haz de alma"] = {
250799,
},
["Estallido piroclástico"] = {
250800,
250805,
250807,
250808,
250818,
252790,
},
["Oleada del Vacío"] = {
250801,
250802,
250803,
250804,
404152,
404154,
404231,
410644,
410710,
438625,
438629,
438633,
438634,
438636,
438637,
438638,
438639,
438641,
438643,
438644,
438645,
438646,
438688,
438689,
438690,
438691,
438692,
438693,
438694,
438695,
438697,
438698,
438700,
438701,
450077,
450078,
450079,
450080,
450081,
465438,
465439,
465440,
1221889,
1243637,
1243641,
1246160,
1246161,
},
["Aquelarre jefe derrotado"] = {
250806,
},
["Visual de orbe del Vacío"] = {
250809,
},
["Cabeza parlante de ingreso a las ruinas"] = {
250810,
},
["Succionasesos"] = {
250811,
},
["Comer mosca"] = {
250812,
},
["Llevar martillo y clavos"] = {
250817,
362776,
},
["Ruptura..."] = {
250819,
252030,
},
["Presión creciente"] = {
250820,
},
["Flama purificadora"] = {
250823,
250825,
251509,
251510,
251699,
251700,
254651,
254652,
267795,
267802,
267803,
267887,
268173,
268176,
268277,
268392,
268393,
268789,
269921,
269922,
270292,
274192,
286466,
286467,
387317,
393434,
},
["Incitación"] = {
250826,
250828,
},
["Corazón vil de Argus"] = {
250827,
251493,
251494,
254810,
},
["Faro de teletransporte del Vindicaar"] = {
250831,
},
["Current Complete Talking Head"] = {
250833,
},
["Tentáculo del vacío"] = {
250834,
250846,
250848,
277597,
},
["Presentación"] = {
250837,
403714,
},
["Completion Event"] = {
250838,
},
["Current Complete Delay"] = {
250839,
},
["Completion Event Delay"] = {
250842,
250843,
},
["Gema de clamacielos"] = {
250845,
250849,
250996,
251020,
254999,
},
["Evaporado"] = {
250847,
},
["Nave estrellada"] = {
250852,
},
["Resplandor de cueva"] = {
250854,
},
["Examinación"] = {
250855,
250856,
250857,
381332,
386796,
408850,
},
["Invocar hombre de mimbre"] = {
250858,
251555,
},
["Activador de área de verificación de alcance"] = {
250861,
},
["Invocar PNJ de escolta para Joan"] = {
250862,
},
["Pisotón temerario"] = {
250863,
250868,
290543,
290544,
},
["Emboscada 1"] = {
250864,
},
["Favor de los mares"] = {
250865,
250866,
255452,
},
["Colisión de fuego vil"] = {
250869,
290545,
},
["Poción de sanación costera"] = {
250870,
252382,
252383,
252384,
},
["Poción de maná costera"] = {
250871,
252385,
252386,
252387,
},
["Poción de rejuvenecimiento costera"] = {
250872,
252388,
252389,
252390,
},
["Aura de exclusión de fase"] = {
250874,
258437,
},
["Aura de exclusión de fase - Cancelar"] = {
250875,
},
["Lanzamiento acuático"] = {
250876,
},
["Vindicaar"] = {
250877,
},
["Poción de pies ligeros"] = {
250878,
252394,
252395,
252396,
},
["Fortificación de luz abisal"] = {
250879,
},
["Bombardeo descargavil"] = {
250880,
250885,
250887,
250888,
290546,
290547,
290548,
290549,
},
["Soul Beam Visible DNT"] = {
250881,
},
["Cancel Aura: Soul Beam Visible DNT"] = {
250882,
},
["Kill Credit - Crest of Knowledge"] = {
250884,
},
["En el bote de remos"] = {
250886,
},
["Vindicaar Goes Gold"] = {
250890,
250892,
},
["Cobijo de la Luz"] = {
250893,
250895,
414382,
414397,
414399,
416799,
416806,
461243,
},
["Emboscada 2"] = {
250894,
},
["PH - Transformación de hombre de mimbre"] = {
250902,
},
["Salto sangriento"] = {
250904,
250909,
},
["Enseñar taxinodo: Punto del destino"] = {
250905,
},
["Llamado del Acechador del Vacío"] = {
250908,
250966,
251035,
},
["Corazón roto"] = {
250911,
426271,
},
["Paracaídas a propulsión"] = {
250917,
250921,
361929,
},
["Bursting Dreadflame"] = {
250918,
250919,
},
["Inmunidad al fango vil"] = {
250924,
},
["Colisión hendedora"] = {
250925,
251276,
385762,
386259,
386462,
386665,
386666,
387635,
},
["Terreno hendido"] = {
250926,
},
["Ambiente"] = {
250928,
250930,
},
["Energía vil giratoria"] = {
250929,
},
["Corrupción del dios de la sangre"] = {
250932,
},
["Gran inmolación"] = {
250933,
},
["Garras oxidadas"] = {
250937,
250938,
},
["Cancelar paseo en el bote de remos"] = {
250940,
},
["Gema de clamacielos sobrecargada"] = {
250942,
250959,
250995,
},
["Orbe de alma"] = {
250944,
},
["Cancelar sujeción de remo del objetivo"] = {
250945,
},
["Aviso: soy una alimaña"] = {
250946,
},
["Muerte instantánea: Alimaña"] = {
250948,
},
["Rayo de sentencia"] = {
250949,
},
["Cuchillas segadoras"] = {
250951,
250953,
},
["Esencia persistente"] = {
250954,
},
["Orbe del Vacío"] = {
250955,
264902,
264904,
264908,
273467,
273502,
275685,
305524,
314202,
314296,
434950,
448138,
1220602,
1236783,
1236786,
1236787,
1252428,
},
["Poción de ocultamiento"] = {
250956,
250960,
252400,
252401,
252402,
},
["Aplastamiento aterrador"] = {
250961,
250962,
},
["Aluvión abrumador"] = {
250963,
250964,
254431,
254432,
},
["Lanzamiento inverso - Rayo de sentencia"] = {
250965,
},
["Conversación introductoria"] = {
250967,
250968,
250969,
250970,
250973,
250974,
250975,
250976,
250977,
250978,
250979,
250980,
250981,
250982,
250983,
250984,
250986,
250987,
250988,
250989,
250990,
250991,
250992,
250993,
251003,
251004,
251005,
251006,
251010,
251011,
251012,
251013,
251014,
251015,
251016,
},
["Establecimiento de base"] = {
250994,
},
["Advertencia sobre Gema de clamacielos"] = {
250997,
},
["Blindado"] = {
250999,
},
["Dibujo de círculo ritual"] = {
251002,
},
["Desarrollo de conversación"] = {
251008,
},
["Credit - Cairn interact"] = {
251019,
},
["Entregar pez"] = {
251025,
},
["Dentellada abrasadora"] = {
251026,
},
["Petaca de Flynn"] = {
251027,
},
["Sombras en erupción"] = {
251033,
257238,
257240,
257484,
},
["Invocar campo de batalla de Combatiente templeluz"] = {
251036,
},
["Invocar escolta de Flynn"] = {
251037,
},
["Aparición de etéreo del Vacío"] = {
251038,
},
["Corte desgarrador"] = {
251040,
254320,
299474,
1272689,
1272726,
},
["Teletransporte: El Vindicaar."] = {
251041,
},
["Acometida aterradora"] = {
251042,
251043,
},
["Runa vil explosiva"] = {
251047,
251048,
},
["Corazón de cerdo"] = {
251049,
},
["Explosiones"] = {
251052,
251060,
266471,
285993,
286029,
},
["Puerto subterráneo"] = {
251053,
251054,
251055,
251056,
},
["Garras penetrantes"] = {
251058,
},
["Flynn lanza su petaca"] = {
251065,
},
["Polimorfia: Talbuk"] = {
251073,
},
["Furia de la Gran catedrática"] = {
251075,
251103,
251111,
},
["Círculo de Luz"] = {
251076,
251077,
348540,
},
["Visiones oscuras"] = {
251083,
},
["Moler ingredientes"] = {
251087,
},
["Ordenar bombardeo"] = {
251091,
263214,
264648,
},
["Azote aterrador"] = {
251094,
},
["Senda morada"] = {
251095,
},
["Senda anaranjada"] = {
251097,
},
["Senda verde"] = {
251098,
},
["Grieta en erupción"] = {
251100,
},
["Marcas felinas de la senda morada"] = {
251101,
},
["Capa antoriana"] = {
251104,
},
["Pechera antoriana"] = {
251105,
},
["Tamborileo - Ritual"] = {
251106,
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
["Plantar bomba"] = {
251112,
251174,
251175,
},
["Call of the Void Stalker"] = {
251121,
},
["Esporas incrustadas"] = {
251123,
},
["Desgarro arcanético"] = {
251125,
},
["Esfera glacial"] = {
251128,
251130,
},
["Escudo justiciero"] = {
251133,
251134,
},
["Tormenta del vacío de elfos del Vacío"] = {
251139,
262605,
},
["Servidor de platos"] = {
251140,
280936,
299038,
301745,
},
["Poción de niebla marina"] = {
251143,
252397,
252398,
252399,
},
["¡Uff!"] = {
251148,
251149,
275326,
275327,
275328,
275329,
275330,
},
["Espada del Alto exarca"] = {
251150,
268742,
268753,
343088,
},
["Tallo de esporas"] = {
251153,
},
["Ola vil"] = {
251155,
251156,
},
["Azote castigador"] = {
251159,
},
["Cruce vil"] = {
251160,
422396,
432774,
},
["Abanico vil"] = {
251161,
},
["Mejunjes inestables"] = {
251163,
251164,
},
["Machaque de las alturas"] = {
251166,
316954,
},
["Superar"] = {
251167,
},
["Energía vil crepitante"] = {
251170,
251172,
251173,
},
["Charla con Turalyon 1"] = {
251171,
},
["Charla con Turalyon 2"] = {
251177,
},
["Charla con Turalyon 3"] = {
251178,
},
["Charla con Turalyon 4"] = {
251179,
},
["Charla con Turalyon 5"] = {
251180,
},
["Charla con Turalyon 6"] = {
251181,
},
["Charla con Turalyon 7"] = {
251182,
},
["8.0 Nazmir Hand-off - Summons Aura"] = {
251183,
},
["Mantener invocación de Rokhan"] = {
251184,
251236,
},
["Salto de vapuleo"] = {
251187,
251188,
257969,
257970,
257971,
264682,
264683,
323107,
323110,
330693,
330694,
427292,
427293,
428096,
428097,
454629,
454630,
454634,
},
["Explosión de astillero"] = {
251189,
},
["Tiburón fantasma"] = {
251191,
},
["Liberar la Luz"] = {
251192,
},
["Estado de Sorvos"] = {
251193,
},
["Mantener invocación de Jo'Chunga"] = {
251195,
256335,
},
["Invocar a Narez"] = {
251196,
},
["Mantener invocación de Bwu'ja"] = {
251197,
},
["Mantener invocación de Narez"] = {
251200,
},
["Mantener invocación de Zel'duk"] = {
251201,
},
["Invocar a Zel'duk"] = {
251202,
},
["Cosmetic - Demonic Circle (scale x2; Visual in Front)"] = {
251204,
},
["Ordenar a Rebecca que se desaplace hacia el Camino del escolta"] = {
251207,
},
["Elfo del Vacío - Ánima del vacío - Portal - Visual"] = {
251208,
},
["Tótem de pesca de arrastre"] = {
251211,
251216,
},
["Aparición de jefe de falla"] = {
251212,
},
["Desmenuzar"] = {
251218,
1227756,
},
["Tocar a Rokhan"] = {
251221,
},
["Cristal vil inestable"] = {
251225,
251233,
},
["Baldrazar Intro Convo"] = {
251227,
},
["Reanimación de ensamblaje"] = {
251229,
251237,
},
["Poción de piel de acero"] = {
251231,
252334,
252335,
252336,
},
["Cancelar invocación de Rokhan"] = {
251239,
},
["Dar coletazo"] = {
251240,
251242,
251243,
251244,
},
["Cancelar aura: Aviso de alimaña"] = {
251241,
},
["Inspiración espantosa"] = {
251245,
},
["Aplaste brutal"] = {
251246,
},
["Destruyendo arca de almas"] = {
251249,
},
["Create Conversation"] = {
251251,
268084,
275604,
275740,
281319,
281320,
281324,
281326,
290663,
290664,
290674,
290675,
290676,
290677,
290678,
290679,
334179,
},
["Ayudante de Keula"] = {
251253,
251257,
},
["Atemorizar pterrordáctilo"] = {
251262,
251263,
},
["Vendaval vil"] = {
251265,
251266,
},
["Silbato de alimentación de alpaca"] = {
251267,
},
["Joven trol fantasmal - Completo"] = {
251270,
},
["Instantly Despawn Personal Phase"] = {
251273,
262676,
270989,
272384,
274629,
275693,
280138,
284761,
290777,
},
["Rugido pterrorífico"] = {
251274,
},
["Pterrordáctilo gritón"] = {
251275,
},
["Cuchillas corrompidas"] = {
251279,
251280,
251281,
251282,
},
["Vengan a mí"] = {
251283,
},
["Obedece"] = {
251284,
},
["Flecha (fallido)"] = {
251287,
},
["Arco de buitre confiable de Sezahjin"] = {
251288,
},
["Tomar cobre"] = {
251289,
251297,
},
["Invocar a Corbyn"] = {
251291,
},
["Manos de garra"] = {
251292,
},
["Entregar cobre"] = {
251294,
},
["Laberinto"] = {
251301,
251304,
},
["Azote colosal"] = {
251302,
330461,
338362,
},
["Transmutar: hierbas a mena"] = {
251305,
},
["Transmutar: hierbas a tela"] = {
251306,
},
["Transmutar: mena a hierbas"] = {
251309,
},
["Transmutar: mena a gemas"] = {
251311,
},
["Esmeralda sondaluz"] = {
251315,
},
["Poción de sangre explosiva"] = {
251316,
252341,
252342,
252343,
265514,
},
["Haz imperioso"] = {
251317,
251318,
251319,
},
["Forma de la gran águila"] = {
251320,
},
["Filtración cáustica"] = {
251324,
251325,
},
["Escupir brea"] = {
251329,
},
["Bofetada aceitosa"] = {
251330,
},
["Dummy Nuke"] = {
251336,
},
["Ataque crepuscular"] = {
251337,
251338,
251339,
},
["Catalejo de Flynn"] = {
251342,
280097,
},
["Forma sangrienta"] = {
251344,
254119,
},
["_JKL - EF test"] = {
251351,
},
["Estasis del Vacío"] = {
251353,
251354,
1288128,
1291511,
},
["Energía concentrada"] = {
251356,
},
["Fantasma sombrío - Visual - Enfadado"] = {
251361,
},
["Construir edificación"] = {
251362,
251407,
251410,
251476,
251477,
255867,
255868,
255869,
259031,
259176,
259559,
259560,
259992,
260017,
260024,
260039,
264536,
273957,
273964,
274325,
274328,
274331,
274333,
274334,
274378,
274381,
274535,
274537,
},
["Bastón del morador de cuevas gélido"] = {
251364,
253085,
253705,
265287,
265693,
265694,
265695,
},
["Reclutar"] = {
251365,
251994,
252032,
266063,
266064,
269390,
269391,
269639,
274068,
274069,
281419,
281432,
306433,
},
["Teletransporte A- Inicio"] = {
251367,
},
["Teletransporte B - Portal desmantelado"] = {
251368,
},
["Teletransporte C - Imagen de Saprish"] = {
251369,
},
["Teletransporte D - Forjavacío"] = {
251370,
},
["Seaweed Credit"] = {
251371,
},
["Esporas oscuras"] = {
251378,
251379,
251380,
252072,
252073,
252134,
},
["Ataque cuádruple"] = {
251386,
251399,
},
["Haz fulminante"] = {
251388,
},
["Desaparición de dios antiguo"] = {
251389,
},
["Destruir puerta"] = {
251391,
258059,
},
["Ethereal Talkie 01"] = {
251393,
},
["Ethereal Talkie 02"] = {
251394,
},
["Ethereal Talkie 03"] = {
251395,
},
["Ethereal Talkie 04"] = {
251396,
},
["Invocar portal final"] = {
251397,
},
["Cerrar portal final"] = {
251398,
},
["Llevar guadaña"] = {
251400,
},
["Incontrolable"] = {
251401,
},
["Mochila paracaídas"] = {
251403,
},
["Agony"] = {
251404,
},
["Llevar fardo"] = {
251405,
},
["Corruption"] = {
251406,
},
["Kill Credit: Peon"] = {
251415,
},
["Fear"] = {
251419,
},
["Invocar peón"] = {
251420,
258411,
},
["Summon Felhunter"] = {
251422,
},
["Shadow Bite"] = {
251423,
},
["Legion Ship Invasion Spawn"] = {
251446,
},
["Fauces corruptoras"] = {
251447,
254760,
},
["Fauces ardientes"] = {
251448,
254747,
},
["Conjunto: Armadura del Triunvirato bruñida"] = {
251449,
},
["Conjunto: Atavío del Triunvirato ligero"] = {
251451,
},
["Escoria del foso"] = {
251452,
251455,
251456,
251457,
},
["Conjunto: Malla de anillas del Triunvirato de plata fina"] = {
251453,
},
["Conjunto: Placa de batalla del Triunvirato venerada"] = {
251454,
},
["Abrazo abisal"] = {
251458,
442422,
},
["Acecho del Vacío"] = {
251459,
251461,
},
["Curso de entrenamiento - Marcar demosaurio y adiestrador final"] = {
251460,
},
["Arrojar restos de nave"] = {
251462,
},
["Cristal de la matriz del Vindicaar"] = {
251463,
255529,
},
["Credit - Evelyn Pare"] = {
251464,
},
["Infusión infernal"] = {
251466,
},
["Transformación de druida - Visual"] = {
251471,
},
["Complete Scenario / Teleport To Deliverance Point"] = {
251472,
},
["Rajadura ardiente"] = {
251473,
1264093,
},
["Restriction Aura [DNT]"] = {
251474,
282270,
},
["Vindicaar Destroys Door"] = {
251475,
},
["Escupitajo detestable"] = {
251488,
256851,
1286778,
1286785,
1286869,
1286974,
},
["Coraza protectora"] = {
251501,
341369,
},
["Unstable Affliction"] = {
251502,
},
["Absorbiendo fuerza de vida"] = {
251503,
268180,
},
["Mejorar edificación"] = {
251511,
251512,
259524,
259525,
260082,
260085,
274329,
274330,
274525,
274526,
274547,
274550,
},
["Acometida sagrada"] = {
251521,
251522,
},
["Spell Lock"] = {
251523,
251922,
},
["Healthstone"] = {
251527,
},
["Drain Soul"] = {
251528,
},
["Retorno arcanético"] = {
251529,
},
["Send Event - Vindicaar Destroys Door"] = {
251530,
},
["Puño divino"] = {
251532,
269919,
},
["Invocar fantasma liberado de Cazador"] = {
251536,
},
["Llamar a Sar'jun"] = {
251537,
},
["Don del Caminante intersticial"] = {
251538,
251539,
251543,
251561,
},
["Antieyección"] = {
251540,
},
["Ordenar a los jinetes que abandonen el vehículo"] = {
251544,
},
["Credit - Wicker Burned"] = {
251545,
},
["Calidez del blandón"] = {
251547,
},
["Aura de exclusión de fase de Cazador"] = {
251551,
},
["Aura de exclusión de fase de Cazador - Cancelar"] = {
251552,
},
["Revisar estado del mundo"] = {
251553,
},
["Kill Credit - Dangerous Dino"] = {
251554,
},
["Exclusión de fase"] = {
251556,
253002,
253872,
254186,
254939,
259526,
264152,
},
["Cancelar exclusión de fase"] = {
251557,
253003,
254179,
254187,
254940,
259528,
},
["Marcar hombre de mimbre"] = {
251558,
},
["Gancho de agarre de Sur'jan"] = {
251559,
},
["Conversación completa actual"] = {
251560,
},
["Frío incapacitante"] = {
251563,
251564,
397644,
397700,
397729,
397730,
397761,
},
["Equipo púrpura"] = {
251567,
251578,
},
["Aura de disipación"] = {
251568,
},
["Bomba de ánima"] = {
251570,
260227,
309005,
309066,
309294,
322514,
322515,
329027,
329037,
},
["Detonación de Bomba de ánima"] = {
251571,
},
["Detonación de Estallido de ánima"] = {
251572,
},
["Aura de exclusión de fase de Sacerdote"] = {
251573,
},
["Aura de exclusión de fase de Sacerdote - Cancelar"] = {
251574,
},
["Ordenar a Mercy que se mueva a la ubicación B"] = {
251576,
},
["Equipo púrpura de la Horda"] = {
251579,
},
["Cosmetic - Infected Corpse"] = {
251583,
},
["Quemar tótem"] = {
251584,
},
["Ráfaga de sombras"] = {
251585,
260483,
},
["Infundir sombras"] = {
251587,
},
["Tromba divina"] = {
251590,
251591,
251593,
},
["Descarga tétrica"] = {
251601,
},
["En llamas, disolver"] = {
251602,
},
["Cadáver infectado"] = {
251604,
},
["Cadáver infectado en llamas"] = {
251607,
},
["Bastón de Velen"] = {
251608,
},
["Invocar armiño"] = {
251610,
},
["Almas succionantes"] = {
251615,
251663,
},
["Lazo sanguíneo"] = {
251616,
337957,
337960,
1267028,
1267032,
1267044,
1277365,
},
["Urok's Area Trigger"] = {
251629,
},
["Rito vinculante"] = {
251630,
},
["Impulso divino"] = {
251631,
},
["Poder abrasador"] = {
251636,
251914,
254457,
},
["Tocar a Urok"] = {
251639,
},
["Radiancia de la Luz"] = {
251640,
251643,
251644,
252712,
252717,
},
["Poción de sanación astral"] = {
251645,
251646,
251651,
251658,
},
["Dejar hombre de mimbre"] = {
251647,
251648,
},
["Tótem de Loti"] = {
251650,
251652,
251685,
272027,
},
["Hombre de mimbre - Eyectar"] = {
251653,
251655,
251669,
},
["Actualizar auras de zona y cambio de fase - Demora de 1 segundo"] = {
251654,
},
["Runa de corrupción"] = {
251656,
},
["Fuerza de Sur'jan"] = {
251664,
},
["Check if part 1 quests have all been accepted"] = {
251670,
255816,
},
["Insignia del Gran ejército"] = {
251671,
251977,
},
["Furia del Gran ejército"] = {
251673,
251926,
},
["Cólera ancestral"] = {
251683,
},
["Forjavacío activa"] = {
251686,
251688,
},
["Verificar si las misiones de la parte 1 se han completado"] = {
251687,
},
["Ira de matrona"] = {
251689,
251690,
},
["Tonel de pólvora de azerita"] = {
251693,
251694,
251695,
280820,
280821,
280833,
},
["Descarga de cólera"] = {
251703,
},
["Desenfreno vil"] = {
251706,
},
["Training Course - Ping Finale Handler - Bait Event"] = {
251710,
},
["Agite"] = {
251713,
},
["Expulsión de brea"] = {
251714,
251715,
251716,
},
["Mascota de Pa'ku"] = {
251717,
},
["Machaque mugroso"] = {
251718,
},
["Restablecer hechizo"] = {
251720,
},
["Placaje"] = {
251723,
},
["Elección: Elfo del Vacío"] = {
251724,
},
["Elección: Draenei templeluz"] = {
251725,
},
["Resguardo ancestral"] = {
251727,
297051,
297114,
297115,
297305,
300822,
300825,
300826,
389170,
389438,
389442,
},
["Favor ancestral"] = {
251728,
},
["Bendición ancestral"] = {
251729,
},
["Insectos pululantes"] = {
251730,
251735,
},
["Orbes viles"] = {
251731,
251732,
251733,
251734,
},
["Oleada de destrucción"] = {
251736,
},
["Vientos tormentosos"] = {
251739,
251740,
},
["Oscuridad agobiante"] = {
251743,
447023,
447025,
447042,
447047,
447049,
447075,
447104,
447107,
447112,
447119,
447120,
447150,
447154,
447236,
447237,
450633,
450635,
463083,
1248709,
1270255,
},
["Erupción vil extrema"] = {
251745,
251747,
},
["Ata el Señor Alado"] = {
251746,
252916,
257179,
289965,
289967,
},
["Item - Hunter T21 Survival 2P Bonus"] = {
251751,
},
["Item - Hunter T21 Survival 4P Bonus"] = {
251752,
},
["Item - Hunter T21 Marksmanship 4P Bonus"] = {
251753,
},
["Item - Hunter T21 Marksmanship 2P Bonus"] = {
251754,
},
["Item - Hunter T21 Beast Mastery 2P Bonus"] = {
251755,
},
["Item - Hunter T21 Beast Mastery 4P Bonus"] = {
251756,
},
["Item - Shaman T21 Elemental 2P Bonus"] = {
251757,
},
["Item - Shaman T21 Elemental 4P Bonus"] = {
251758,
},
["Guadaña aterradora"] = {
251759,
251763,
251766,
251768,
},
["Muerte de drenasangre"] = {
251760,
251775,
251784,
},
["Item - Shaman T21 Enhancement 4P Bonus"] = {
251761,
},
["Item - Shaman T21 Enhancement 2P Bonus"] = {
251762,
},
["Item - Shaman T21 Restoration 2P Bonus"] = {
251764,
},
["Item - Shaman T21 Restoration 4P Bonus"] = {
251765,
},
["Item - Demon Hunter T21 Havoc 2P Bonus"] = {
251767,
},
["Item - Demon Hunter T21 Havoc 4P Bonus"] = {
251769,
},
["Item - Demon Hunter T21 Vengeance 2P Bonus"] = {
251770,
},
["Lava volátil"] = {
251772,
251773,
251916,
252649,
},
["Item - Demon Hunter T21 Vengeance 4P Bonus"] = {
251774,
},
["Item - Rogue T21 Assassination 2P Bonus"] = {
251776,
},
["Item - Rogue T21 Assassination 4P Bonus"] = {
251777,
},
["Item - Rogue T21 Outlaw 2P Bonus"] = {
251778,
},
["Filo de la obliteración"] = {
251779,
251815,
252049,
252152,
255826,
255839,
258687,
342066,
342067,
342068,
342585,
342586,
342587,
342658,
343027,
},
["Charco sangriento"] = {
251781,
251782,
252019,
252024,
},
["Item - Rogue T21 Outlaw 4P Bonus"] = {
251783,
},
["Item - Rogue T21 Subtlety 2P Bonus"] = {
251785,
},
["Pilotar Engranaje bélico"] = {
251786,
251807,
},
["Emparchado"] = {
251787,
},
["Item - Rogue T21 Subtlety 4P Bonus"] = {
251788,
},
["Item - Druid  T21 Feral 2P Bonus"] = {
251789,
},
["Item - Druid  T21 Feral 4P Bonus"] = {
251790,
},
["Item - Druid  T21 Guardian 2P Bonus"] = {
251791,
},
["Item - Druid  T21 Guardian 4P Bonus"] = {
251792,
},
["Enseñar taxinodo: Xenedar"] = {
251793,
},
["Heridas irascibles"] = {
251797,
},
["Aluvión desgarrador"] = {
251798,
251799,
},
["Item - Druid  T21 Balance 2P Bonus"] = {
251803,
},
["Corcel escalarriscos"] = {
251804,
},
["Destruyendo..."] = {
251805,
1301132,
},
["Item - Druid  T21 Balance 4P Bonus"] = {
251809,
},
["Pena"] = {
251810,
252921,
253022,
},
["Disfraz de trol de sangre"] = {
251811,
},
["Sabiduría del Gran ejército"] = {
251812,
251930,
},
["Item - Druid  T21 Restoration 2P Bonus"] = {
251813,
},
["Item - Druid  T21 Restoration 4P Bonus"] = {
251814,
},
["Urgencia del Gran ejército"] = {
251817,
251929,
},
["WALean 02 - Frágil (solo femenino, sin volteo de arma)"] = {
251818,
},
["WALean 02 - Frágil (solo femenino)"] = {
251819,
},
["WALean 01 - Frágil"] = {
251820,
},
["Item - Monk T21 Windwalker 2P Bonus"] = {
251821,
},
["Item - Monk T21 Windwalker 4P Bonus"] = {
251823,
},
["Item - Monk T21 Mistweaver 2P Bonus"] = {
251825,
},
["Item - Monk T21 Mistweaver 4P Bonus"] = {
251826,
},
["Cañón de Luz"] = {
251827,
251828,
},
["Item - Monk T21 Brewmaster 2P Bonus"] = {
251829,
},
["Item - Monk T21 Brewmaster 4P Bonus"] = {
251830,
},
["Item - Priest T21 Holy 2P Bonus"] = {
251831,
},
["Transmutar: Expulsom"] = {
251832,
},
["Frasco de las mareas"] = {
251836,
252348,
252349,
252350,
},
["Frasco de las profundidades insondables"] = {
251837,
252351,
252352,
252353,
},
["Frasco del horizonte vasto"] = {
251838,
252354,
252355,
252356,
},
["Frasco de la resaca"] = {
251839,
252357,
252358,
252359,
},
["Seguido"] = {
251840,
},
["Item - Priest T21 Holy 4P Bonus"] = {
251842,
},
["Item - Priest T21 Discipline 2P Bonus"] = {
251843,
},
["Item - Priest T21 Discipline 4P Bonus"] = {
251844,
},
["Item - Priest T21 Shadow 2P Bonus"] = {
251845,
},
["Item - Priest T21 Shadow 4P Bonus"] = {
251846,
},
["Item - Warlock T21 Affliction 2P Bonus"] = {
251847,
},
["Item - Warlock T21 Affliction 4P Bonus"] = {
251849,
},
["Item - Warlock T21 Demonology 2P Bonus"] = {
251851,
},
["Item - Warlock T21 Demonology 4P Bonus"] = {
251852,
},
["WASit - Frágil"] = {
251853,
},
["Item - Warlock T21 Destruction 2P Bonus"] = {
251854,
},
["Item - Warlock T21 Destruction 4P Bonus"] = {
251855,
},
["WAGuardStand 01 - Frágil"] = {
251856,
},
["Item - Mage T21 Fire 2P Bonus"] = {
251857,
},
["Item - Mage T21 Fire 4P Bonus"] = {
251858,
},
["Item - Mage T21 Frost 2P Bonus"] = {
251859,
},
["Item - Mage T21 Frost 4P Bonus"] = {
251860,
},
["Item - Mage T21 Arcane 2P Bonus"] = {
251861,
},
["Item - Mage T21 Arcane 4P Bonus"] = {
251862,
},
["Item - Paladin T21 Holy 2P Bonus"] = {
251863,
},
["WAGuardStand 01 - Frágil (encabezado casual)"] = {
251864,
},
["Item - Paladin T21 Holy 4P Bonus"] = {
251865,
},
["Item - Paladin T21 Retribution 2P Bonus"] = {
251867,
},
["Item - Paladin T21 Retribution 4P Bonus"] = {
251868,
},
["Item - Paladin T21 Protection 2P Bonus"] = {
251869,
},
["Item - Paladin T21 Protection 4P Bonus"] = {
251870,
},
["Item - Death Knight T21 Unholy 2P Bonus"] = {
251871,
},
["Item - Death Knight T21 Unholy 4P Bonus"] = {
251872,
},
["Item - Death Knight T21 Frost 2P Bonus"] = {
251873,
},
["Item - Death Knight T21 Frost 4P Bonus"] = {
251875,
},
["Item - Death Knight T21 Blood 2P Bonus"] = {
251876,
},
["Item - Death Knight T21 Blood 4P Bonus"] = {
251877,
},
["Item - Warrior T21 Arms 2P Bonus"] = {
251878,
},
["Item - Warrior T21 Arms 4P Bonus"] = {
251879,
},
["Item - Warrior T21 Fury 2P Bonus"] = {
251880,
},
["Item - Warrior T21 Fury 4P Bonus"] = {
251881,
},
["Item - Warrior T21 Protection 2P Bonus"] = {
251882,
251883,
},
["Encantamiento ardiente"] = {
251888,
251917,
},
["Liberación ígnea"] = {
251890,
251891,
252575,
},
["Quitina vil"] = {
251892,
251893,
},
["Pasos ardientes"] = {
251896,
251900,
251918,
474231,
474234,
474235,
},
["Tótem clarividente"] = {
251899,
},
["Lava fundida"] = {
251901,
252735,
},
["Lanzar boleadora"] = {
251902,
251909,
},
["Regresar al Bancal"] = {
251903,
},
["Esqueje de cardovid"] = {
251905,
},
["Iniciar la gesta Desbloquea a los Natonocturno"] = {
251908,
},
["Apocalipsis inminente"] = {
251910,
253054,
1227338,
1227707,
},
["Runa abrasadora"] = {
251915,
},
["Runas abrasadoras"] = {
251919,
},
["Morteros incendiarios"] = {
251924,
251931,
251933,
},
["Portales inestables"] = {
251925,
},
["Vientos de Kareth"] = {
251927,
251928,
251938,
251939,
},
["Misiones de mundo en el Bosque Petrificado"] = {
251934,
},
["Nova helada"] = {
251940,
},
["Armadura congelada"] = {
251941,
},
["Baluarte de llamas"] = {
251946,
255587,
},
["Oleada de llamas"] = {
251947,
251948,
410629,
410639,
},
["Forjado a martillo"] = {
251949,
251952,
},
["Mordida vil"] = {
251953,
1282244,
},
["Voz de Pa'ku"] = {
251954,
251956,
251978,
},
["Ojo de los canes"] = {
251963,
255768,
255769,
},
["Daño autoinfligido (90%)."] = {
251965,
},
["Peste aterradora"] = {
251966,
252063,
1240996,
1242564,
},
["Ojo de Shatug"] = {
251967,
256718,
},
["Ojo de F'harg"] = {
251968,
256719,
},
["Rescatar tropa"] = {
251973,
},
["Mover soldado"] = {
251976,
},
["Veneno goteante"] = {
251980,
},
["Transporte de bala de cañón de azerita"] = {
251982,
},
["Ashvane Cannon Visual"] = {
251983,
},
["Atacar presa"] = {
251988,
},
["Explosión de fragmento vil"] = {
251995,
},
["Taller"] = {
251998,
274619,
282599,
285162,
},
["Meteoroide vil"] = {
251999,
252000,
},
["Eonar Cosmetic Wisp"] = {
252003,
},
["Bestia infectada"] = {
252004,
},
["Infección esquelética"] = {
252006,
},
["Fisura aplastante"] = {
252008,
252009,
},
["Emanaciones viles"] = {
252010,
252011,
460164,
469993,
},
["Arreado"] = {
252012,
316323,
377613,
},
["Jefe engendrado"] = {
252015,
},
["Ritual Stone Area Trigger"] = {
252016,
},
["Ritual de potenciamiento"] = {
252020,
252028,
252047,
},
["Eonar Cosmetic Fireflies"] = {
252021,
},
["Conducto de Zem'lan"] = {
252022,
},
["Haces viles gemelos"] = {
252023,
},
["Intercambio de canes"] = {
252025,
252074,
252075,
255770,
255771,
},
["Verificar si las misiones de la parte 2 se han completado"] = {
252026,
},
["Consumir tallo de esporas"] = {
252029,
},
["Succor"] = {
252031,
},
["Estallido dispersador"] = {
252035,
252123,
260495,
},
["Rugido majestuoso"] = {
252037,
},
["Lágrima del soberano"] = {
252038,
},
["Eonar Cosmetic Bird"] = {
252039,
},
["Verificar si las misiones de la parte 3 se han completado"] = {
252043,
},
["Hongo vigorizante"] = {
252048,
252050,
252052,
},
["Ráfaga incapacitante"] = {
252057,
},
["Fragmento de alma roto"] = {
252060,
},
["Esencia rota"] = {
252061,
252062,
},
["Fuego purificador"] = {
252066,
346957,
346959,
346960,
346964,
347036,
348359,
348360,
359415,
1312161,
1312290,
},
["7.3 Rifts - Blood - Blood Vial Stalker"] = {
252068,
},
["Cosmetic - Interactable"] = {
252082,
},
["Vides sagradas"] = {
252083,
252084,
252085,
252086,
252093,
},
["Fabricar quinteto"] = {
252089,
},
["Experto de las sombras"] = {
252091,
},
["Flanco expuesto"] = {
252094,
459861,
459864,
},
["Hoguera cálida"] = {
252096,
},
["Efecto de corriente del Vacío"] = {
252102,
252104,
},
["Fragmentación del caos"] = {
252106,
},
["Fragmento de las sombras"] = {
252108,
},
["Sacrificio de sangre a Zem'lan"] = {
252110,
},
["Cargado de esporas"] = {
252113,
},
["Enfoque dirigido"] = {
252118,
},
["Charco de esporas"] = {
252119,
252120,
252289,
},
["Esporas enloquecedoras"] = {
252121,
252122,
252338,
},
["AI Cast - Blood Sacrifice to Zem'lan"] = {
252124,
},
["Estado de runa roja"] = {
252125,
},
["Check if part 2 quests have been accepted"] = {
252127,
},
["Noqueo"] = {
252128,
471653,
},
["Blue Rune State"] = {
252133,
},
["Carga de esporas"] = {
252135,
},
["Edge of Obliteration Warning Vis"] = {
252136,
},
["Enfurecimiento vil"] = {
252137,
},
["Fuerza terrestre"] = {
252141,
},
["Sobrecarga de Choque de tierra"] = {
252143,
381725,
},
["Invocar familiar lazomaná"] = {
252145,
},
["Sobrecargar familiar"] = {
252146,
252147,
},
["Elementos expuestos"] = {
252151,
260694,
269808,
},
["Trance ritualístico"] = {
252155,
252156,
},
["Furia del traidor"] = {
252165,
},
["Explosión de mecha corta"] = {
252166,
},
["Kill Credit: Northeastern Foothold"] = {
252167,
},
["Kill Credit: Southern Foothold"] = {
252168,
},
["Esporas consumidas"] = {
252173,
},
["Vid energizada"] = {
252176,
252183,
},
["Tallo de esporas corrupto"] = {
252177,
},
["Resguardo arcanético"] = {
252178,
},
["Golpe tétrico"] = {
252181,
},
["Red de defensa cristalina"] = {
252184,
252186,
252187,
252188,
},
["Destello arcanético"] = {
252189,
},
["Taxi Node: Conservatory of the Arcane"] = {
252192,
},
["Faro templeluz: Conservatorio Arcano"] = {
252193,
},
["Faro templeluz: Reflexión del Profeta"] = {
252194,
},
["Taxi Node: Prophet's Reflection"] = {
252195,
},
["Faro templeluz: Incursión de los Guardias de las sombras"] = {
252196,
},
["Taxi Node: Shadowguard Incursion"] = {
252197,
},
["Resguardo del mago superior"] = {
252198,
},
["Faro templeluz: Fin del Triunvirato"] = {
252199,
},
["Taxi Node: Triumvirate's End"] = {
252200,
},
["Faro templeluz: Refugio krokul"] = {
252201,
},
["Faro templeluz: Punto del destino"] = {
252203,
},
["Tromba mística"] = {
252204,
252205,
},
["Armas de acero"] = {
252214,
},
["Carrerilla de tigre"] = {
252216,
},
["Taxi Node: City Center"] = {
252219,
},
["Faro templeluz: Centro de la ciudad"] = {
252220,
},
["Bala de cañón de azerita"] = {
252230,
252231,
},
["Ignore Snare Effects"] = {
252235,
},
["Consumir bala de cañón de azerita"] = {
252238,
},
["Pisotón de Urok"] = {
252239,
},
["Aprovechamiento de las llamas"] = {
252241,
},
["Elegir matriz"] = {
252243,
},
["Potenciamiento ígneo"] = {
252244,
},
["Matriz de ataque"] = {
252245,
252247,
},
["Neutral ForceReaction"] = {
252246,
},
["Inestabilidad temporal"] = {
252249,
252263,
},
["Teach Taxi Node: Hope's Landing"] = {
252251,
},
["Teach Taxi Node: Northeastern Camp"] = {
252252,
},
["Teach Taxi Node: Southern Camp"] = {
252253,
},
["Carry Bomb"] = {
252260,
},
["Pincho tembloroso"] = {
252261,
375033,
378040,
381610,
},
["Terreno tembloroso"] = {
252262,
257624,
257625,
375021,
376267,
376268,
378028,
378037,
1259820,
},
["Orbe de nieve"] = {
252267,
252268,
},
["Aturdimiento"] = {
252273,
256145,
265280,
273244,
281068,
286322,
287442,
308810,
308811,
341661,
344215,
355052,
386438,
386439,
391205,
396002,
410217,
418004,
419140,
463406,
465528,
},
["Olor extraño"] = {
252275,
},
["Venenos virulentos"] = {
252277,
381543,
},
["Celeridad del visir"] = {
252278,
},
["Nova inmensa"] = {
252279,
},
["Alma volátil"] = {
252280,
},
["Familiares liberados"] = {
252281,
252282,
},
["Sables afilados"] = {
252285,
},
["Aullido revelador"] = {
252286,
},
["Reverse Cast Ride Ashvane Cannon"] = {
252287,
},
["Montar cañón de Aspafresno"] = {
252288,
},
["Sostener"] = {
252290,
},
["Explosión de trol"] = {
252291,
},
["Reforjando llave de la armería - Activador"] = {
252293,
},
["Conversación: La carreta parte"] = {
252294,
},
["Crear disfraz de trol de sangre"] = {
252296,
},
["Suministros de la Compañía Aspafresno destruidos"] = {
252298,
},
["Conversación: Confrontación con Jora"] = {
252299,
},
["Invocar ur'zul"] = {
252303,
252458,
268001,
},
["Activador de área de derribo"] = {
252305,
},
["Conversación: Jorak descubierto."] = {
252306,
},
["PRUEBA - Calado hasta los huesos"] = {
252307,
},
["Prueba - Calco mojado"] = {
252308,
},
["Colisión siniestra"] = {
252311,
252312,
252313,
334923,
},
["Salva arcana"] = {
252314,
392082,
392083,
392085,
1244985,
1258452,
1258453,
},
["Brecha de energía"] = {
252315,
252316,
252317,
},
["Enseñar taxinodo: Estela Estigia"] = {
252319,
},
["Apuñalado"] = {
252321,
252323,
258898,
258900,
258912,
1249336,
},
["Pulso de crédito - Atascado en fase P"] = {
252325,
},
["Prueba de Doug - Hoja danzante"] = {
252326,
},
["Canalización sangrienta cosmética"] = {
252327,
},
["Golpe cruzado"] = {
252329,
329764,
329765,
},
["Puyazo vil"] = {
252330,
},
["Asalto abrumador"] = {
252331,
},
["Poción de reposición"] = {
252337,
252339,
252340,
252753,
},
["Poción de muerte resucitada"] = {
252344,
252345,
252346,
269853,
271292,
},
["Aullido del Vacío"] = {
252347,
1244917,
1245058,
1245059,
1245070,
1245301,
1245302,
1285374,
1285375,
},
["Tintura infinita del combate renovado"] = {
252361,
252362,
252363,
265476,
265477,
},
["Inoculación"] = {
252364,
403021,
433290,
},
["Piedra de alquimista de la sirena"] = {
252368,
252369,
252370,
},
["Tintura de poder fraccionario infinita"] = {
252376,
252377,
252378,
},
["Piedra de alquimista rebosante"] = {
252379,
252380,
252381,
},
["Jarabe de engaño de Demitri"] = {
252391,
252392,
252393,
},
["Teletransporte a niño"] = {
252404,
},
["Brote de río"] = {
252405,
252406,
252407,
},
["Musgo estelar"] = {
252408,
252409,
252410,
},
["Mordedura de Akunda"] = {
252411,
252412,
252413,
},
["Golpe de palma oscura"] = {
252414,
},
["Caricia invernal"] = {
252415,
252416,
252417,
},
["Polen de sirena"] = {
252418,
252419,
252420,
},
["Tallo marino"] = {
252421,
252422,
252423,
},
["Hierba ancla"] = {
252424,
252425,
252426,
},
["Técnica de herboristería: Brote de río (rango 1)"] = {
252427,
},
["Técnica de herboristería: Brote de río (rango 2)"] = {
252428,
},
["Técnica de herboristería: Brote de río (rango 3)"] = {
252429,
},
["Técnica de herboristería: Musgo estelar (rango 1)"] = {
252430,
},
["Técnica de herboristería: Musgo estelar (rango 2)"] = {
252431,
},
["Técnica de herboristería: Musgo estelar (rango 3)"] = {
252432,
},
["Técnica de herboristería: Mordedura de Akunda (rango 1)"] = {
252433,
},
["Técnica de herboristería: Mordedura de Akunda (rango 2)"] = {
252434,
},
["Técnica de herboristería: Mordedura de Akunda (rango 3)"] = {
252435,
},
["Técnica de herboristería: Caricia invernal (rango 1)"] = {
252436,
},
["Técnica de herboristería: Caricia invernal (rango 2)"] = {
252437,
},
["Técnica de herboristería: Caricia invernal (rango 3)"] = {
252439,
},
["Técnica de herboristería: Polen de sirena (rango 1)"] = {
252440,
},
["Técnica de herboristería: Polen de sirena (rango 2)"] = {
252441,
},
["Técnica de herboristería: Polen de sirena (rango 3)"] = {
252442,
},
["Técnica de herboristería: Tallo marino (rango 1)"] = {
252443,
},
["Técnica de herboristería: Tallo marino (rango 2)"] = {
252444,
},
["Técnica de herboristería: Tallo marino (rango 3)"] = {
252445,
},
["Técnica de herboristería: Hierba ancla (rango 1)"] = {
252446,
},
["Técnica de herboristería: Hierba ancla (rango 2)"] = {
252447,
},
["Técnica de herboristería: Hierba ancla (rango 3)"] = {
252448,
},
["Cosmetic - Chef's Hat visual for Troggs"] = {
252449,
},
["Explosión aplastante"] = {
252450,
252451,
252453,
},
["Golpe de zelote"] = {
252454,
},
["Poderío de la Legión"] = {
252455,
},
["Agostamiento vil"] = {
252457,
},
["Puño vil"] = {
252460,
},
["Golpe de manáfago"] = {
252461,
},
["Hendimiento vil"] = {
252463,
},
["Fundición cosmética"] = {
252464,
},
["Cuchilla del verdugo"] = {
252465,
},
["Ráfaga radiante"] = {
252468,
252469,
331845,
},
["Invocación de búnker"] = {
252471,
},
["Fuerza oscura"] = {
252473,
299051,
299055,
299056,
299061,
330890,
},
["Trituración umbría"] = {
252474,
},
["Toque del Vacío"] = {
252475,
286296,
310956,
310959,
310967,
1266856,
},
["Descarga aterradora"] = {
252476,
266460,
288966,
288970,
289972,
289973,
1307184,
},
["En movimiento"] = {
252477,
275871,
},
["AI Cast - Moving"] = {
252478,
330066,
},
["Tethered Goods Visual (Barrel)"] = {
252480,
},
["Haz de cuerda de Kul Tiras"] = {
252481,
252554,
},
["Bienes atados"] = {
252484,
},
["Fingir muerte permanente (charco de sangre y moscas, sin animación)"] = {
252486,
},
["Paradoja temporal"] = {
252487,
},
["Sincronicidad"] = {
252490,
},
["Iniciar ataque"] = {
252493,
},
["Regreso a Peñón de la Esperanza"] = {
252494,
},
["Cancelar aura de Pilotando"] = {
252495,
},
["Crédito para ingresar a Antorus"] = {
252497,
},
["Glóbulo de ácido"] = {
252498,
326020,
326021,
326022,
},
["Infusión ácida"] = {
252501,
},
["The Paraxis"] = {
252508,
},
["Escudo de la Luz"] = {
252509,
252832,
252973,
},
["Mirada del titán"] = {
252514,
252515,
},
["Los discos de Norgannon"] = {
252516,
},
["El ritual del murciélago"] = {
252517,
252780,
},
["Activar Falla abrasadora"] = {
252518,
},
["Disparo del Vacío"] = {
252519,
470747,
470750,
1220965,
1220966,
1233772,
1260724,
},
["Garra oscura"] = {
252521,
278919,
397931,
},
["Activar Falla exotérmica"] = {
252522,
},
["Hechizo cosmético de vida"] = {
252523,
},
["Make Interactible Area"] = {
252525,
},
["Misión oculta"] = {
252527,
},
["Balido del Vacío"] = {
252529,
},
["Placaje umbrío"] = {
252534,
},
["Abandon - Sneaking into Shaldra'mah"] = {
252535,
252853,
252855,
},
["Tethered Goods Visual (Pool Pony)"] = {
252537,
},
["Vórtice umbrío"] = {
252539,
252556,
1259772,
1259777,
1259779,
1264309,
},
["Flagelo de garfa"] = {
252540,
454539,
},
["Llenando cantimplora"] = {
252541,
276940,
},
["Soplahojas"] = {
252542,
},
["Luz de Absolarn"] = {
252543,
252545,
252546,
252547,
},
["Tethered Goods Visual (Crate)"] = {
252548,
},
["Llamas de Ruvaraad"] = {
252549,
252550,
252551,
252552,
256415,
},
["Tethered Goods Visual (Bobber)"] = {
252553,
},
["Bienes atados - Completo"] = {
252558,
},
["Guardar hierbas"] = {
252561,
},
["Guardar entrañas"] = {
252562,
},
["Guardar granos"] = {
252563,
},
["Guardar mimbre"] = {
252564,
},
["Bienes atados arrastrados - Barril"] = {
252565,
},
["Guardar huesos"] = {
252566,
},
["Vinculación de Thun'ka"] = {
252567,
},
["Guardar pergaminos"] = {
252568,
},
["Fin de la transición"] = {
252570,
},
["Guardar fruta"] = {
252572,
},
["Misiones de mundo de Krokuun"] = {
252573,
},
["Misiones de mundo de Fuerte Nath'raxas"] = {
252574,
},
["Misiones de mundo de los Páramos Antorianos"] = {
252576,
},
["Ráfaga destructora"] = {
252577,
391115,
},
["Refregón"] = {
252580,
},
["Invocar Elemental explosivo"] = {
252581,
},
["Enviar señal a grifos"] = {
252583,
},
["Force Cast: Summon Tethered Barrel"] = {
252587,
},
["Conversación con señor aojador Raal"] = {
252588,
},
["Invocar: Pez saltarín"] = {
252592,
},
["Visual de pez saltarín"] = {
252594,
},
["Corrupción de sangre"] = {
252595,
252600,
253579,
255045,
255705,
262987,
277048,
454007,
},
["Bendición de Zardrax"] = {
252597,
252601,
},
["Invocar a Eddie Norwington"] = {
252598,
},
["Eddie está cerca"] = {
252599,
},
["Nacimiento sangriento"] = {
252603,
266269,
},
["Adoración de Zardrax"] = {
252605,
},
["Volar hacia el Sentinax"] = {
252613,
},
["Faro cósmico"] = {
252616,
},
["Potenciación sangrienta"] = {
252618,
253682,
261517,
271577,
271578,
},
["Energía inquieta"] = {
252625,
1214947,
1215040,
},
["Derribar tótem"] = {
252627,
},
["Teletransporte: Trono del Triunvirato"] = {
252631,
},
["Misiones de mundo de Eredath"] = {
252632,
},
["Quitar ofrendas"] = {
252633,
},
["Manada de guerra"] = {
252636,
252638,
275792,
},
["Bienes atados arrastrados - Poni flotador"] = {
252639,
},
["Brinco de poni"] = {
252642,
},
["Force Cast: Pony Bounce"] = {
252643,
},
["Potenciar a Zardrax"] = {
252644,
},
["Bienes atados arrastrados - Cajón"] = {
252645,
},
["Force Cast: Summon Crate Contents"] = {
252646,
},
["Terrie - Decal Test - For Engineering"] = {
252647,
},
["Invocar: Contenido del cajón"] = {
252650,
},
["Bienes atados arrastrados - Corcho"] = {
252652,
},
["Invocar: cangrejo"] = {
252653,
},
["Máquina topo"] = {
252654,
265225,
381847,
381852,
389798,
389835,
390156,
1223742,
},
["Invocar Rayodivino"] = {
252655,
},
["Potenciación de devoto"] = {
252658,
},
["Lapsus tétrico"] = {
252659,
},
["Hoja de filo envenenado"] = {
252661,
252666,
},
["Cólera de Argus"] = {
252663,
},
["Credit - Offering Given"] = {
252667,
},
["Furia eredar"] = {
252668,
252669,
},
["Offering - Entrails"] = {
252671,
},
["Iris ardiente"] = {
252672,
},
["Offering - Wicker"] = {
252675,
},
["Terrie - Decal Test - For Engineering (Blendadd)"] = {
252676,
},
["Offering - Bones"] = {
252677,
},
["Offering - Fruit"] = {
252678,
},
["Offering - Herbs"] = {
252679,
},
["Offering - Grain"] = {
252682,
},
["Offering - Scrolls"] = {
252686,
},
["Golpe venolmillo"] = {
252687,
},
["Montar saurolisco"] = {
252688,
},
["Brea inflamable"] = {
252690,
252691,
},
["Golpe de abordo"] = {
252692,
265678,
},
["Tambores"] = {
252693,
},
["Recolección de sangre"] = {
252696,
254762,
261751,
},
["Gas de pantano nocivo"] = {
252697,
281034,
},
["Colapso de falla"] = {
252699,
},
["Ráfaga de sangre de tótem"] = {
252700,
},
["Gancho colosal"] = {
252701,
},
["Talando"] = {
252705,
258657,
259520,
259521,
272102,
272103,
289597,
289638,
290604,
290606,
323015,
323019,
325589,
398911,
450830,
1232311,
1243821,
},
["Potenciar bruja"] = {
252706,
},
["Rayo cósmico"] = {
252707,
252729,
},
["Salpicadura del Vacío"] = {
252708,
303563,
1217673,
},
["Trituración oscura"] = {
252709,
},
["Conducto del vacío"] = {
252714,
252716,
},
["Quemar montón de esqueletos"] = {
252718,
},
["Comprobar signos vitales"] = {
252719,
},
["Embate oscuro"] = {
252721,
441792,
},
["Explosión umbría"] = {
252722,
270173,
316578,
326837,
340519,
340524,
340526,
340527,
340750,
1254350,
},
["Fogata 6FX"] = {
252723,
},
["Carretilla de mojo"] = {
252724,
},
["Égida de la Luz"] = {
252725,
},
["Égida ígnea"] = {
252727,
374812,
374839,
374842,
374846,
375046,
377165,
377170,
377172,
377174,
377175,
377176,
377185,
377186,
392626,
392666,
},
["Gestos sombríos"] = {
252732,
257945,
},
["Guardia de honor dormido"] = {
252737,
},
["Corte umbrío"] = {
252738,
298104,
298105,
418294,
418295,
418296,
427022,
427025,
427100,
427102,
1226945,
1315573,
},
["Oscuridad dentada"] = {
252748,
455104,
},
["Persistencia"] = {
252749,
},
["Incisión sangrienta"] = {
252750,
},
["Propulsión"] = {
252751,
269900,
361246,
363135,
414943,
453142,
},
["Superpredador"] = {
252752,
255984,
1223813,
1277025,
},
["Tótem de Sumber"] = {
252754,
},
["Misiones de mundo de Terraza de Kil'jaeden"] = {
252755,
},
["Garfa dispara a campo de fuego cosmético de traje de batalla"] = {
252756,
252759,
},
["Elección de loa"] = {
252757,
},
["Misiones de mundo de Eredath occidental"] = {
252761,
},
["Elegir a Gonk"] = {
252763,
279561,
},
["Elegir a Pa'ku"] = {
252764,
279560,
},
["Solsticio solar"] = {
252767,
},
["A través del Vacío"] = {
252771,
},
["Dentellada oscura"] = {
252772,
},
["Asalto oscuro"] = {
252773,
252774,
},
["Rugido del Vacío"] = {
252775,
1217171,
},
["Domador de fuego"] = {
252778,
},
["Colapso oscuro"] = {
252779,
306876,
361463,
1281123,
1281131,
1281194,
},
["Maleficio inestable"] = {
252781,
252845,
279118,
},
["Rechazar a Zardrax"] = {
252782,
},
["Masticar"] = {
252783,
320655,
330636,
389572,
393609,
460977,
471185,
1295398,
},
["Marcar: Elemental a tótem de agua"] = {
252786,
},
["Bombardeo cosmético de traje de batalla"] = {
252787,
252789,
252791,
252792,
},
["Jo'chunga habla"] = {
252788,
},
["Luminiscente"] = {
252799,
252801,
},
["Jo'chunga - Listo"] = {
252800,
},
["Seguir a Jo'chunga"] = {
252802,
},
["Cautivo"] = {
252803,
253048,
259703,
316908,
413100,
1225297,
},
["Debilitación de vudú"] = {
252804,
252829,
},
["Impulso de la Luz"] = {
252827,
252828,
},
["Restaurar elemental"] = {
252831,
},
["Event - Wickerite Chant"] = {
252836,
},
["Reflejo exacto de Zardrax"] = {
252840,
},
["Proyecciones de Zardrax"] = {
252842,
},
["Invocar Reflejos exactos"] = {
252843,
252851,
252852,
},
["Halo de Luz"] = {
252844,
252850,
252854,
},
["Impulso veloz"] = {
252847,
390481,
390485,
391738,
392592,
392629,
},
["Enfoque radiante"] = {
252848,
454558,
454559,
454560,
454782,
463108,
},
["Símbolo del consular"] = {
252858,
},
["Símbolo del erudito"] = {
252863,
},
["Aguas renovadoras"] = {
252868,
},
["Símbolo del heraldo"] = {
252869,
},
["Tomar larva"] = {
252871,
449228,
},
["Aleatoriedad de potenciación"] = {
252876,
},
["¡Cubierto de abejas!"] = {
252877,
},
["Battle Suit Firing at Talon Cosmetic"] = {
252878,
252880,
},
["Credit - Edwin Saved"] = {
252881,
},
["Puño del Vindicador"] = {
252885,
},
["Oscuridad caótica"] = {
252888,
252896,
252897,
},
["Invocar Reflejo exacto"] = {
252908,
},
["Oscuridad abrumadora"] = {
252909,
353040,
353491,
359932,
1286258,
1286263,
1286264,
},
["Proyección fantasmal"] = {
252911,
1250975,
1285430,
},
["Reflejo exacto destruido"] = {
252913,
},
["Brebaje experimental"] = {
252914,
269045,
376193,
},
["Penas oscuras"] = {
252922,
},
["Explosión venenosa"] = {
252923,
426581,
458504,
458505,
1286873,
1308947,
},
["Llamando"] = {
252924,
},
["Llamas de Antorus"] = {
252926,
},
["Infusión alquímica"] = {
252927,
},
["Thal'kiel's Conversation"] = {
252928,
},
["Convicción del Aquelarre"] = {
252929,
},
["Serpiente - Cosmético"] = {
252930,
},
["Argus - Thal'kiel - 01"] = {
252935,
252937,
},
["Agonía atormentadora"] = {
252938,
256807,
},
["Trampa de Thun'ka"] = {
252939,
},
["Argus - Thal'kiel - 02"] = {
252940,
252941,
},
["Argus - Thal'kiel - 03"] = {
252942,
252943,
},
["Argus - Thal'kiel - 04"] = {
252944,
252945,
},
["Seat - Thal'kiel - 01"] = {
252947,
252948,
},
["Desterrar del Vacío"] = {
252949,
},
["Seat - Thal'kiel - 02"] = {
252951,
252952,
},
["Seat - Thal'kiel - 03"] = {
252953,
252954,
},
["Raid - Thal'kiel - 01"] = {
252955,
252956,
},
["Raid - Thal'kiel - 02"] = {
252957,
252958,
},
["Generic - Spawn Alpha w/ Yellow Vertex Glow (50%)"] = {
252959,
},
["Raid - Thal'kiel - 03"] = {
252960,
252961,
},
["Raid - Thal'kiel - 04"] = {
252962,
252963,
},
["Raid - Thal'kiel - 05"] = {
252964,
252965,
},
["Raid - Thal'kiel - 06"] = {
252966,
252967,
},
["Raptor de guerra"] = {
252968,
},
["Argus - Xal'atath - 01"] = {
252969,
252970,
},
["Argus - Xal'atath - 02"] = {
252971,
252972,
},
["Argus - Xal'atath - 03"] = {
252974,
252975,
},
["Argus - Xal'atath - 04"] = {
252976,
252977,
},
["Argus - Xal'atath - 05"] = {
252978,
252979,
},
["Seat - Xal'atath - 01"] = {
252980,
252981,
},
["Seat - Xal'atath - 02"] = {
252982,
252983,
},
["Seat - Xal'atath - 03"] = {
252984,
252985,
},
["Raid - Xal'atath - 01"] = {
252986,
252987,
254913,
254914,
254915,
254916,
254917,
254918,
254921,
254922,
254923,
254925,
},
["Raid - Xal'atath - 02"] = {
252988,
252993,
},
["Raid - Xal'atath - 03"] = {
252989,
252994,
},
["Raid - Xal'atath - 04"] = {
252990,
252995,
},
["Raid - Xal'atath - 05"] = {
252991,
252996,
},
["Raid - Xal'atath - 06"] = {
252992,
252997,
},
["Bug ID: 501763"] = {
252998,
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
["AI Cast - Summon Thun'ka the Witherer"] = {
253009,
},
["Profanar sagrario"] = {
253010,
253029,
},
["Habilitar reacción de Alleria"] = {
253013,
},
["Ira de Gul'dan"] = {
253014,
257926,
},
["Presencia del comandante"] = {
253015,
253023,
315168,
315309,
},
["Abrasador"] = {
253018,
335099,
343642,
343646,
464538,
1239200,
},
["Inevitabilidad inminente"] = {
253026,
},
["Tajo buscasangre"] = {
253028,
},
["Arponazo"] = {
253030,
},
["Unirse al grupo del invocador"] = {
253031,
},
["Llamar a pterrordáctilo"] = {
253041,
281048,
},
["Arremetida"] = {
253044,
339623,
340027,
340031,
341206,
341208,
341219,
341226,
341571,
343259,
344966,
357522,
357531,
427373,
428613,
429010,
429011,
429018,
429030,
429031,
432113,
442918,
451118,
453583,
453584,
457991,
457998,
464142,
468498,
1217639,
1231151,
1249186,
1260446,
1270268,
1271547,
},
["Alabar a Thun'ka"] = {
253045,
},
["Desollado"] = {
253046,
},
["Liberación - JR"] = {
253047,
},
["Colossus Trigger"] = {
253053,
253067,
253091,
},
["Trotacaos enajenado"] = {
253058,
},
["Battle Suit Firing at Fel Reaver Cosmetic"] = {
253060,
253062,
253066,
},
["Explosión astral"] = {
253061,
1282251,
1282252,
},
["AI Cast - Communing"] = {
253063,
253766,
},
["Arco de buitre"] = {
253064,
},
["Profecía calamitosa"] = {
253068,
},
["Lluvia del Vacío"] = {
253069,
253074,
272755,
272757,
308838,
310784,
1253304,
1256301,
1256302,
1256322,
},
["Al resguardo de la Luz"] = {
253070,
253073,
},
["Exponer herida"] = {
253077,
},
["Rajadura feroz"] = {
253079,
},
["Montar a Rosa"] = {
253086,
290230,
},
["Can de las penumbras antoriano"] = {
253087,
},
["Can carbonizado antoriano"] = {
253088,
},
["Colisión demoníaca"] = {
253089,
},
["Golpe de guja"] = {
253094,
253095,
},
["Reavivado"] = {
253101,
},
["Regresar a Dazar'alor"] = {
253104,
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
253110,
267557,
267558,
286015,
286016,
},
["Estribos reforzados con monel"] = {
253112,
267559,
267560,
286017,
286018,
},
["Escudo reforzado con monel"] = {
253113,
},
["Escudo de aceromenta"] = {
253116,
253117,
253118,
},
["Faja reforzada"] = {
253119,
332618,
},
["Descombobulador magnético"] = {
253122,
},
["Alfanje reforzado con monel"] = {
253125,
},
["9.0 Blacksmithing - Modified Crafting Reagent 02"] = {
253129,
},
["Azotacubiertas reforzado con monel"] = {
253132,
},
["Mandoble reforzado con monel"] = {
253135,
},
["Faca reforzada con monel"] = {
253138,
},
["Arma de asta reforzada con monel"] = {
253141,
},
["Hoja de hechizo de Combatiente honorable"] = {
253144,
253149,
256786,
},
["Martillo de herrería khaz'goriano"] = {
253145,
},
["Moldeador de actitud de precisión"] = {
253150,
253151,
253152,
},
["Daga de aceromenta"] = {
253156,
253157,
253158,
},
["Lanza de aceromenta"] = {
253159,
253160,
253161,
},
["Coraza reforzada con monel"] = {
253162,
},
["Botas reforzadas con monel"] = {
253165,
},
["Guanteletes reforzados con monel"] = {
253168,
},
["Yelmo reforzado con monel"] = {
253171,
},
["Grebas reforzadas con monel"] = {
253174,
},
["Espaldares reforzados con monel"] = {
253177,
},
["Guardarrenes reforzados con monel"] = {
253180,
},
["Guardabrazos reforzados con monel"] = {
253183,
},
["Musleras de aceromenta"] = {
253186,
},
["Musleras de aceromenta imbuidas"] = {
253187,
},
["Musleras de aceromenta ornamentadas"] = {
253188,
},
["Pacto shivan"] = {
253189,
253203,
},
["Faja de aceromenta"] = {
253190,
},
["Faja de aceromenta imbuida"] = {
253191,
},
["Faja de aceromenta ornamentada"] = {
253192,
},
["Cerrar portales"] = {
253198,
253199,
},
["Telebomba gnómica"] = {
253200,
},
["Martillo khaz'goriano - Reparar"] = {
253201,
},
["Garfacielo furioso"] = {
253204,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
253205,
296048,
},
["Marcar Sacerdotisa"] = {
253208,
253209,
253212,
},
["Consumir llama"] = {
253211,
444088,
444089,
445495,
},
["Aterrizaje de traje de batalla"] = {
253214,
253832,
},
["Pirodestello"] = {
253217,
},
["Potenciar efigie"] = {
253223,
},
["Interiores"] = {
253226,
330891,
},
["Vestido para la ocasión"] = {
253231,
258649,
},
["Alleria - Elfo del Vacío - Lanzamiento - Transformar"] = {
253233,
253234,
},
["Invocar a Majo"] = {
253237,
},
["Asalto despiadado"] = {
253239,
253279,
344956,
344957,
409983,
},
["Check if part 2 quests have all been completed"] = {
253241,
},
["Prototipo de exterminador de personal"] = {
253242,
253243,
255629,
},
["Destripamiento"] = {
253245,
420051,
},
["Invocar a Joma"] = {
253247,
},
["Bombardeo de la Legión"] = {
253248,
255712,
255713,
255724,
256119,
256120,
256135,
256325,
256327,
257364,
257376,
},
["Recogida"] = {
253249,
253270,
352799,
454445,
},
["Aplicar hechizo de cobertura de núcleo de la matriz"] = {
253250,
},
["Quitar hechizo de cobertura de núcleo de la matriz"] = {
253252,
},
["Explosión ártica"] = {
253257,
420171,
},
["Vitalidad resonante"] = {
253258,
},
["Ciclo de la Legión"] = {
253259,
253260,
},
["Fervor de la Legión"] = {
253261,
},
["Mente en expansión"] = {
253262,
},
["Rupturing Singularity Stalker Visual"] = {
253267,
},
["Bucle de retroalimentación"] = {
253268,
253269,
405633,
1270061,
1270062,
1270064,
},
["Temor a Poz'ga"] = {
253271,
253272,
},
["Aceptar misión validada"] = {
253274,
258666,
262110,
},
["Piedra angular de Tarratus"] = {
253282,
255924,
256046,
256092,
},
["Dar pez"] = {
253283,
454448,
},
["Agonía refrescante"] = {
253284,
255980,
255981,
},
["Coyuntura del Gran Padre"] = {
253285,
253287,
253288,
255932,
},
["Montar caballo de Majo"] = {
253294,
},
["Subir a vehículo - Viaje 002"] = {
253298,
},
["Pensador raudo"] = {
253299,
},
["Teleport Visuals"] = {
253303,
},
["Corrupción de Shatug"] = {
253304,
253307,
},
["Llamas de F'harg"] = {
253305,
253308,
},
["Sacudida eléctrica"] = {
253309,
256067,
273457,
273462,
381816,
381817,
},
["Minas de fuego"] = {
253310,
253320,
253321,
253322,
256025,
},
["Visual de Arponazo"] = {
253319,
},
["Eco de Gorshalach"] = {
253326,
253327,
255672,
256647,
},
["Legado de Gorshalach"] = {
253329,
255673,
255987,
},
["Escudo del vindicador"] = {
253331,
},
["Depósito de monalita"] = {
253333,
253334,
253335,
},
["Depósito de plata de tormenta"] = {
253336,
253337,
253338,
},
["Depósito de platino"] = {
253339,
253340,
253341,
},
["Veta de monalita"] = {
253342,
253343,
253344,
},
["Veta de plata de tormenta"] = {
253345,
253346,
253347,
},
["Técnica de minería: Depósito de monalita (rango 1)"] = {
253349,
},
["Técnica de minería: Depósito de monalita (rango 2)"] = {
253350,
},
["Técnica de minería: Depósito de monalita (rango 3)"] = {
253351,
},
["Técnica de minería: Depósito de plata de tormenta (rango 1)"] = {
253352,
},
["Técnica de minería: Depósito de plata de tormenta (rango 2)"] = {
253353,
},
["Técnica de minería: Depósito de plata de tormenta (rango 3)"] = {
253354,
},
["Técnica de minería: Depósito de platino (rango 1)"] = {
253355,
},
["Técnica de minería: Depósito de platino (rango 2)"] = {
253356,
},
["Técnica de minería: Depósito de platino (rango 3)"] = {
253357,
},
["Técnica de minería: Veta de monalita (rango 1)"] = {
253358,
},
["Técnica de minería: Veta de monalita (rango 2)"] = {
253359,
},
["Técnica de minería: Veta de monalita (rango 3)"] = {
253360,
},
["Técnica de minería: Veta de plata de tormenta (rango 1)"] = {
253361,
},
["Técnica de minería: Veta de plata de tormenta (rango 2)"] = {
253362,
},
["Técnica de minería: Veta de plata de tormenta (rango 3)"] = {
253363,
},
["Equipo de Krokuun"] = {
253365,
},
["Espirales de devastación"] = {
253367,
},
["Misiones de Krokuun"] = {
253368,
},
["Equipo de Eredath"] = {
253369,
},
["Misiones de Eredath"] = {
253370,
},
["Construir presa piedrarroja"] = {
253373,
},
["Teletransporte: Canes manáfagos de Sargeras"] = {
253374,
},
["Equipo templeluz"] = {
253375,
},
["Misiones templeluz"] = {
253376,
},
["Teletransporte: Consejo de guerra"] = {
253377,
},
["Teletransporte: Vigilante de portales Hasabel"] = {
253378,
},
["Teletransporte: Eonar"] = {
253379,
},
["Teletransporte: Cazador de almas Imonar"] = {
253380,
},
["Maestro de runas"] = {
253381,
},
["Veterano de guerra"] = {
253382,
},
["Hoja pesada"] = {
253383,
347227,
},
["Matanza"] = {
253384,
273567,
1258602,
},
["Cancelar Asalto psíquico"] = {
253386,
},
["Maldición de Jani"] = {
253391,
253420,
},
["El grande"] = {
253394,
253395,
268258,
268259,
},
["En comunión con Jani"] = {
253397,
262169,
262409,
262563,
262918,
262933,
262954,
262971,
262978,
262998,
266123,
266165,
266189,
266283,
268252,
289079,
294105,
},
["Morder a Nokano"] = {
253398,
},
["Torrente mortífero"] = {
253401,
253402,
253403,
253404,
},
["Drenar esencia de titán"] = {
253405,
},
["Destruido"] = {
253406,
377941,
390443,
438437,
},
["Faro templeluz: Campos destrozados"] = {
253409,
},
["Faro templeluz: Páramos antorianos"] = {
253410,
},
["Eonar Cosmetic Globe"] = {
253411,
},
["Faro templeluz: Asidero de la Luz"] = {
253412,
},
["Faro templeluz: La Guarida Oculta"] = {
253413,
},
["Curse of Jani Wrap Up"] = {
253414,
253415,
268292,
268293,
},
["Holoproyección"] = {
253416,
253435,
},
["Marcar perro para ir a buscar el objeto"] = {
253419,
},
["Teletransporte: Kin'garoth"] = {
253421,
},
["Teletransporte: Aquelarre de las shivarra"] = {
253422,
},
["Teletransporte: Varimathras"] = {
253423,
},
["Teletransporte: Aggramar"] = {
253424,
},
["Teletransporte: Argus, el Asolador"] = {
253425,
},
["Cancelar acercamiento del jefe de Aggramar"] = {
253426,
},
["Kill Credit: Meerah"] = {
253427,
265470,
},
["Muro de hierro"] = {
253428,
},
["Pulso fulminante"] = {
253429,
253520,
253538,
},
["Corrupción masiva"] = {
253431,
},
["Soñador"] = {
253432,
},
["Despertado"] = {
253434,
256049,
},
["Plegarias atendidas"] = {
253437,
391387,
394289,
},
["Cosmetic Life Beam"] = {
253438,
},
["Crear un generador de portal de caminante abisal"] = {
253439,
},
["Sombras de despacho"] = {
253440,
},
["Esperanza eterna"] = {
253443,
},
["Niebla tranquila"] = {
253448,
},
["Visual de lanzamiento de boleadoras"] = {
253495,
},
["Aviso: Soy un jugador, sígueme"] = {
253496,
},
["Invocar a Lord Kennings"] = {
253497,
},
["Estilo"] = {
253498,
},
["Limpieza de En comunión con Jani"] = {
253499,
262170,
262921,
262955,
262956,
262973,
262974,
262979,
262981,
262999,
266125,
266126,
},
["Invocar a Arión"] = {
253500,
284350,
},
["Kennings está cerca"] = {
253501,
},
["Aluvión del asesino"] = {
253502,
},
["_JKL - Mirror Player Visual Test"] = {
253503,
},
["Poderío de manada de guerra"] = {
253507,
},
["Palabra de alivio"] = {
253512,
253517,
},
["Hexamordisco"] = {
253516,
},
["Dormir Trogg"] = {
253518,
},
["Heroic Leap"] = {
253519,
253521,
},
["Atracción de vida"] = {
253522,
},
["Embate descomunal"] = {
253523,
365870,
365907,
404472,
407011,
407733,
412117,
434252,
1214754,
1331716,
},
["Teletransporte: Antorus, el Trono Ardiente"] = {
253524,
},
["Golpe del vigilante"] = {
253527,
},
["Muro del defensor"] = {
253528,
253535,
},
["Lanzamiento inverso de Montar a Arión"] = {
253529,
},
["Invocar objetivo de corrupción - Bando de la guerra"] = {
253533,
},
["Bombardeo infernal"] = {
253537,
253541,
253542,
253543,
253559,
253560,
253561,
},
["Espectáculo de caballos: Aura del maestro"] = {
253540,
},
["Manto de Bwonsamdi"] = {
253544,
253548,
},
["Fatalidad potenciada"] = {
253545,
253554,
},
["Puntos de objetivos gnoll"] = {
253551,
253591,
},
["General Trigger 22"] = {
253556,
363443,
},
["General Trigger 33"] = {
253557,
},
["General Trigger 44"] = {
253558,
},
["Estrella de fatalidad"] = {
253563,
253568,
253571,
},
["Invocar a Bella"] = {
253565,
253720,
},
["Cargar sombrero de espora"] = {
253566,
},
["Mota de poder titánico"] = {
253569,
253580,
},
["Interacción de clase"] = {
253572,
},
["Interacción con tallo de esporas"] = {
253573,
},
["Movimiento ranishu"] = {
253574,
262456,
},
["Pelaje regenerativo"] = {
253575,
},
["Invocar espíritu de acólito"] = {
253576,
},
["Invocar objetivo de corrupción - Bando del taumaturgo"] = {
253577,
},
["Descarga de chi"] = {
253581,
},
["Copy Cosmetic Life Beam"] = {
253585,
},
["Ofrenda de Jorak"] = {
253587,
},
["Estallido fulminante"] = {
253588,
303885,
303886,
},
["Aparición de holograma"] = {
253589,
},
["Muerte gélida"] = {
253590,
},
["Asalto implacable"] = {
253593,
253594,
253595,
253597,
281043,
},
["La muerte de Magura"] = {
253596,
},
["Imbuimiento vil"] = {
253602,
},
["Achievement Trigger"] = {
253604,
},
["Argus Dungeon WQ Dungeon Creature Intro 01"] = {
253608,
},
["Argus Dungeon WQ Dungeon Creature Intro 02"] = {
253615,
},
["Argus Dungeon WQ Dungeon Creature Intro 03"] = {
253616,
},
["Argus Dungeon WQ Dungeon Rift Intro 01"] = {
253617,
},
["Argus Dungeon WQ Dungeon Rift Intro 02"] = {
253618,
},
["Argus Dungeon WQ Dungeon Creature Outro 01"] = {
253619,
},
["Argus Dungeon WQ Dungeon Creature Outro 02"] = {
253620,
},
["Argus Dungeon WQ Dungeon Creature Outro 03"] = {
253621,
},
["Argus Dungeon WQ Dungeon Rift Outro 01"] = {
253622,
},
["Argus Dungeon WQ Dungeon Rift Outro 02"] = {
253623,
},
["Dummy - Can Fite"] = {
253630,
253635,
},
["Teletransporte a marcha de la Legión"] = {
253636,
},
["Alahechizo violeta"] = {
253639,
},
["Hanging Fiend Trigger"] = {
253642,
253732,
},
["Iniciar gesta de desbloqueo"] = {
253643,
253751,
255266,
273325,
274462,
279743,
279815,
},
["Teletransportar jugadores a la superficie de Eredath"] = {
253646,
254212,
254899,
},
["Orbe de escarcha"] = {
253649,
253650,
253690,
253697,
288617,
288618,
288619,
288629,
288647,
288651,
1313402,
1313448,
},
["Dedos tenebrosos"] = {
253656,
},
["Sensación tenebrosa"] = {
253657,
},
["Limpieza con un toque de luz"] = {
253658,
},
["Comienzo del espectáculo"] = {
253659,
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
["Cierre de Fisura"] = {
253663,
},
["Descarga ardiente"] = {
253666,
253667,
275789,
},
["Invocar vehículo P Vis"] = {
253668,
255337,
},
["Despawn Ping"] = {
253670,
275248,
},
["Puntuación"] = {
253689,
},
["Atronador"] = {
253694,
262330,
316152,
375907,
375908,
375909,
395250,
395253,
396363,
396402,
396414,
396428,
396429,
397359,
397398,
},
["Spawn Cosmetic"] = {
253695,
253756,
275412,
420106,
},
["Invocar mascota de señor del Vacío"] = {
253698,
},
["Glifo de tortura"] = {
253699,
},
["Escalador de huesos"] = {
253702,
},
["Desterrar fatídico"] = {
253706,
253707,
253727,
},
["Ataduras de tortura"] = {
253708,
},
["Medusa de estanque"] = {
253711,
},
["Credit - Supplies Recovered"] = {
253716,
},
["Credit - Barrel Recovered"] = {
253717,
},
["Credit - Lockbox Recovered"] = {
253718,
},
["Credit - Bucket Recovered"] = {
253719,
},
["Baluarte de Juju"] = {
253721,
258653,
268931,
},
["Obtener puntaje de jinete"] = {
253722,
},
["Invocar objetivo gnoll"] = {
253726,
},
["Módulo de reoriginación"] = {
253729,
256389,
},
["Brisagélida"] = {
253730,
256537,
},
["Retrovisión"] = {
253733,
},
["Deslizamiento dimensional"] = {
253736,
253737,
253739,
254063,
},
["Exospección"] = {
253738,
253877,
253879,
253882,
253885,
253886,
253887,
355989,
355991,
},
["Dentro del ritual oscuro - Runa 1"] = {
253740,
},
["Hanging Fiend Cosmetic"] = {
253741,
253742,
},
["Dentro del ritual oscuro - Runa 2"] = {
253743,
},
["Dentro del ritual oscuro - Runa 3"] = {
253744,
},
["Invocar objetivos gnoll en masa"] = {
253746,
},
["Lanzamiento de guijarro"] = {
253749,
},
["Sensación de terror"] = {
253752,
253753,
253757,
253759,
258018,
},
["Orbe de vida"] = {
253754,
254155,
254156,
254157,
254158,
},
["Bloqueador de charla"] = {
253762,
},
["0"] = {
253764,
255818,
463715,
463724,
},
["En comunión"] = {
253767,
253814,
253817,
261758,
261759,
261763,
290201,
312443,
312448,
319538,
327932,
327934,
327935,
327937,
327943,
327944,
327945,
327946,
327947,
327948,
336322,
336323,
343370,
343374,
343375,
357016,
361760,
407528,
456579,
1258333,
1289336,
},
["Doug Test - Reorigination Module"] = {
253769,
},
["Akunda habla"] = {
253770,
},
["Control activo 1"] = {
253775,
},
["Control inactivo 1"] = {
253779,
},
["Control activo 2"] = {
253780,
},
["Control activo 3"] = {
253781,
},
["Control inactivo 2"] = {
253782,
},
["Control inactivo 3"] = {
253783,
},
["Disfraz de Lenguavermis coleccionista"] = {
253784,
},
["Robusto"] = {
253785,
},
["Minitrón"] = {
253788,
},
["Danza evasiva"] = {
253789,
458325,
},
["Experimento descartado"] = {
253790,
},
["Garra del Vacío"] = {
253793,
253797,
467908,
},
["Fingir muerte permanente (SitGround, imposible de rastrear, inmune)"] = {
253798,
},
["Fracturito"] = {
253799,
},
["Cazador del Vacío"] = {
253802,
1215372,
},
["Flujo de la sangre"] = {
253803,
},
["Garfasoror crepuscular"] = {
253805,
},
["Abrazo del Vacío"] = {
253807,
253808,
282738,
283012,
283053,
283156,
283665,
284733,
284734,
286769,
286770,
312933,
445902,
449625,
},
["Arroyo encantado"] = {
253809,
},
["Esbirro ignoto"] = {
253813,
},
["Clamatormenta"] = {
253815,
},
["Príncipe cefiriano"] = {
253816,
},
["Ventolín"] = {
253818,
},
["Mutación umbría"] = {
253819,
253825,
253826,
1290152,
},
["Azote abrasador"] = {
253827,
269889,
269891,
},
["Invocación de traje de batalla"] = {
253829,
253830,
253935,
253936,
},
["Cuece-cuece"] = {
253831,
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
["Fin del ocaso"] = {
253849,
253850,
},
["Cuerno de batalla de la montaña"] = {
253855,
253908,
272923,
},
["Kill Credit: Enter The Eternal Spring"] = {
253856,
},
["Campeón del concurso de comilones"] = {
253860,
},
["Rey Ñami-Ñami"] = {
253863,
},
["INCORRECTO"] = {
253869,
},
["Elegir Colmilargo"] = {
253870,
},
["Reparar generador del portal"] = {
253871,
},
["Toque de G'huun"] = {
253876,
262972,
},
["Elegir a Arrecife"] = {
253878,
},
["Espíritu de Khaz'goroth"] = {
253881,
},
["Dissolve In/Out Test"] = {
253883,
},
["Bendición del cielo"] = {
253884,
257313,
258646,
},
["Tromba debilitante"] = {
253888,
253890,
253891,
},
["Bendición del mar"] = {
253889,
257306,
258647,
278235,
},
["Arrecife muere"] = {
253892,
},
["Máscara de ranishu robada"] = {
253893,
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
["Comilargo muere"] = {
253899,
},
["Fuerza del mar"] = {
253901,
},
["Fuerza del cielo"] = {
253903,
},
["Aura de esclavo rebelde"] = {
253904,
},
["Trigger Drudge"] = {
253905,
254077,
},
["Salva desvanecedora"] = {
253907,
},
["Teletransporte al navío de Vishax"] = {
253910,
},
["Teletransporte desde el navío de Vishax"] = {
253911,
},
["Canígneo"] = {
253916,
},
["Llamado de la oscuridad"] = {
253917,
253921,
},
["Ermitaña telaceniza"] = {
253918,
},
["Destruir vida salvaje"] = {
253919,
253920,
253922,
253923,
253943,
253945,
253946,
253959,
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
["Regreso a la oscuridad"] = {
253933,
253934,
},
["Señal de krokul argusiano"] = {
253938,
},
["Saliva oscura"] = {
253939,
253940,
253942,
253948,
},
["Revelar"] = {
253947,
254382,
263655,
312732,
333677,
362962,
365803,
373128,
373786,
373980,
376656,
376663,
394292,
412237,
418492,
425627,
1255211,
},
["Espíritu de Aman'Thul"] = {
253949,
},
["Espíritu de Norgannon"] = {
253950,
},
["Espíritu de Golganneth"] = {
253951,
},
["Kill Credit: Trial Passed"] = {
253954,
},
["El Trono Ardiente"] = {
253955,
},
["Cosmetic - Water Beam Channel (with Anim)"] = {
253961,
},
["Matar cabra"] = {
253962,
},
["Esperando"] = {
253963,
286129,
289603,
299579,
299582,
299675,
302680,
308559,
310814,
310843,
310844,
312032,
312033,
312035,
410543,
418803,
431816,
442811,
446913,
446915,
449822,
449832,
449913,
451458,
1220847,
1252862,
},
["Eonar Cosmetic Flower Growth"] = {
253964,
},
["Yeti muerto"] = {
253965,
},
["Salto espectral"] = {
253966,
253967,
253968,
},
["Ritual de mimbre"] = {
253970,
},
["Aullido terrorífico"] = {
253971,
},
["Emisor de portal inestable"] = {
253977,
253992,
},
["Catalyzed - Speed Test"] = {
253980,
},
["Estantería - Visual"] = {
253981,
},
["Sujetar carne"] = {
253985,
},
["Máscara de devorador ranishu"] = {
253986,
},
["Levantar polvo"] = {
253988,
253989,
269184,
},
["Alimenta al rey Ñami-Ñami"] = {
253998,
254010,
},
["Advertir a jugadores de la Erupción abisal"] = {
253999,
},
["Fascinado"] = {
254001,
257881,
259634,
259635,
259712,
259716,
273813,
281391,
374906,
414396,
},
["Puñalada envenenada"] = {
254011,
},
["Teletransporte de mascota a las Cloacas de Dalaran"] = {
254013,
},
["Vínculo sangriento"] = {
254017,
},
["Cancelar misil"] = {
254019,
},
["Velo oscurecido"] = {
254020,
254021,
},
["Invocar enjambrista ranishu"] = {
254023,
},
["Kill Credit: Trolls Questioned"] = {
254025,
},
["Crear hueso de maligno"] = {
254030,
},
["Crear hueso de ur'zul"] = {
254031,
},
["Oleada vengadora"] = {
254032,
254034,
254035,
254036,
254038,
},
["Crear hueso de diablillo"] = {
254033,
},
["Crear efigie ósea"] = {
254037,
},
["Pergamino de carga sagrada"] = {
254039,
254040,
},
["Bendición de la Protectora"] = {
254042,
254097,
},
["Chirrido devastador"] = {
254044,
411309,
},
["Crack Shot!"] = {
254048,
},
["Tallar barco de juguete vrykul"] = {
254050,
},
["Disrupción de carga sagrada"] = {
254051,
},
["Romper colmillo"] = {
254053,
},
["Truthguard Area Trigger"] = {
254055,
},
["Sombrero de pastelito"] = {
254059,
},
["¡Por el poder del muffin!"] = {
254060,
254061,
},
["Winter Veil Saprish"] = {
254068,
},
["Triturador vil glorioso"] = {
254069,
},
["Open Door"] = {
254073,
},
["Winter Veil Varimathras"] = {
254076,
},
["Aparición visual de Festín asqueroso"] = {
254078,
},
["Aplastamiento umbrío"] = {
254079,
254091,
254092,
272478,
272485,
272488,
},
["Runa arcana"] = {
254082,
386493,
},
["Trampa de energía arcana"] = {
254084,
},
["Runa augari"] = {
254086,
},
["Conversación: Direcciones"] = {
254087,
},
["Conversación: Zombis"] = {
254088,
},
["Taxinodo: Centro de la ciudad"] = {
254089,
},
["Empujar pelaje manchado de sangre"] = {
254090,
},
["Base de tentáculo"] = {
254095,
271955,
},
["Área de consejo de Madre Rosula"] = {
254098,
},
["Invocar objetivo de zepelín"] = {
254103,
281187,
},
["Frasco de mojo envenenado"] = {
254104,
},
["Crear festín asqueroso"] = {
254105,
},
["Caja de entidades corruptas por el Vacío"] = {
254107,
254110,
254112,
254113,
254114,
254115,
254116,
254117,
254118,
},
["Preparar festín asqueroso"] = {
254108,
},
["Muestra de festín asqueroso"] = {
254109,
},
["Crisol de luz abisal"] = {
254111,
},
["Kill Credit: Ranah"] = {
254120,
},
["Calabozo: Trono del Triunvirato"] = {
254121,
},
["Nube de confusión"] = {
254122,
254125,
},
["Aparición de elementales"] = {
254124,
},
["Mantener invocación - Alleria"] = {
254126,
},
["Hechizo de abandono"] = {
254127,
},
["Pergamino sellado"] = {
254129,
},
["Extraer intruso"] = {
254130,
254131,
},
["Pod Passenger Cover"] = {
254132,
},
["Invocación periódica de murciélagos míticos"] = {
254133,
},
["Mojo envenenado"] = {
254134,
},
["Invocar seguidor enjambrista ranishu"] = {
254138,
},
["Marcar lista de amenazas"] = {
254139,
256031,
},
["Suma sacerdotisa Zenja"] = {
254140,
},
["Marcar a Arkhaan"] = {
254146,
},
["Cena rápida"] = {
254152,
},
["Oso pardo despellejado"] = {
254159,
},
["Embozo de ecos arcanos sobrecargado"] = {
254161,
},
["Arremetida férrea"] = {
254162,
254163,
254164,
315095,
},
["Efecto visual de ensamblaje de la Protectora"] = {
254167,
},
["Pisada sísmica"] = {
254168,
333827,
403788,
},
["Invocar a Lucille"] = {
254171,
},
["Agente del omnividente"] = {
254174,
},
["Latigazo castigador"] = {
254176,
254178,
},
["Pergamino de combustión"] = {
254180,
254184,
254726,
267321,
270019,
279534,
},
["Piel abrasada"] = {
254181,
254183,
},
["Pergamino de purga"] = {
254185,
},
["Explosión de ritual de sangre"] = {
254189,
},
["Nova de las sombras"] = {
254190,
260235,
265374,
353782,
376915,
401451,
1226658,
1265961,
1266267,
1282507,
1282757,
},
["Disparador de área de ángel llorón"] = {
254191,
},
["Trogg atado"] = {
254193,
},
["Observador enfurecido"] = {
254196,
},
["Marsuul huérfano"] = {
254197,
},
["Daño de trogg arrastrado"] = {
254205,
},
["Agarre sangriento"] = {
254207,
254241,
254246,
254247,
254248,
},
["Atiende a los caídos"] = {
254208,
},
["Drag Trogg Damage Periodic"] = {
254209,
},
["Bendición del honrado"] = {
254210,
},
["Dentellada maldita"] = {
254211,
},
["Salto supurante"] = {
254213,
254215,
254216,
},
["Fuera de vista"] = {
254214,
},
["Charco purulento"] = {
254218,
},
["Contramedidas defensivas"] = {
254219,
254221,
},
["Suspensión de Ejecución pospuesta"] = {
254223,
},
["Engendro de luz"] = {
254224,
254226,
398342,
},
["Glifo del engendro de luz"] = {
254225,
254227,
},
["Ser del Vacío"] = {
254230,
254232,
254234,
398364,
1244618,
1244619,
},
["Glifo del ser del Vacío"] = {
254231,
254233,
},
["Glifo de absolución oscura"] = {
254236,
254238,
},
["Absolución oscura"] = {
254237,
},
["Favor de los Titanes"] = {
254239,
},
["Hoguera cristalina"] = {
254240,
},
["Garra ardiente"] = {
254243,
254700,
},
["Determinado"] = {
254250,
288021,
290020,
},
["Invocar a Torga"] = {
254254,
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
["Frenesí aterrador"] = {
254263,
},
["Entropía vil"] = {
254265,
},
["Alarido voraz"] = {
254266,
},
["Flagelo sanguinario"] = {
254268,
292179,
},
["Azotador vil"] = {
254271,
},
["Truco para finalizar el juego en el RPP"] = {
254274,
},
["Correntadas"] = {
254275,
254277,
},
["Fauces sialorreicas"] = {
254278,
},
["Fauces filosas"] = {
254280,
256715,
277309,
453947,
1241278,
},
["Teletransporte de jugadores hacia el Vindicaar en Argus"] = {
254282,
},
["Jarra de mojo"] = {
254283,
},
["Check if part 5 quests have been accepted"] = {
254284,
},
["Embate viperino"] = {
254285,
},
["Sombra debilitante"] = {
254286,
},
["Descenso de fuego vil"] = {
254292,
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
["Subir a vehículo - Viaje 003"] = {
254300,
},
["Check if part 6 quests have been accepted"] = {
254305,
},
["Aplastamiento vil"] = {
254306,
},
["Fuerza de la montaña"] = {
254308,
437068,
},
["Protección de los Augari"] = {
254310,
},
["Cinemática de reunión de titanes"] = {
254311,
},
["Event - Frostmange Engaged"] = {
254313,
},
["Aggramar derrotado"] = {
254315,
},
["Conversación de araña"] = {
254321,
},
["Transferencia de alma - Cosmético"] = {
254322,
},
["Hachazo vil"] = {
254323,
},
["Check if part 7 quests have been accepted"] = {
254324,
},
["Golpe del vigía"] = {
254325,
},
["Barrera mortífera"] = {
254326,
},
["Defensas del perímetro"] = {
254327,
254331,
254494,
},
["Tótem de santificación colocado"] = {
254330,
},
["Pureza de Luz"] = {
254332,
},
["Visual de fuego de torre"] = {
254336,
},
["Mantén tu posición"] = {
254339,
298193,
298197,
298204,
298351,
298352,
299274,
299277,
},
["Salto sobre Hir'eek"] = {
254343,
},
["Piedra de alma de demonio"] = {
254344,
},
["Purga sagrada"] = {
254345,
254349,
},
["Tomo de manipulación nathrezim"] = {
254346,
},
["Cancelar fase"] = {
254354,
},
["Reproducir escena: el Vindicaar dispara contra el muro"] = {
254355,
},
["Ju'ngo Area Trigger"] = {
254357,
},
["Tocar a Ju'ngo"] = {
254358,
},
["Toque del dios de la sangre"] = {
254359,
},
["Declive"] = {
254360,
254361,
1269304,
},
["Agregar aparición"] = {
254363,
352557,
},
["Gema de control de Radinax resquebrajada"] = {
254365,
},
["Explosión de Ju'ngo"] = {
254367,
},
["Montar el Radinax"] = {
254372,
},
["Aguja de rencor"] = {
254376,
},
["Explosión láser"] = {
254377,
254378,
267896,
267897,
275450,
275451,
275737,
275738,
},
["Aprende Explora Argus"] = {
254390,
},
["Explorador de Argus"] = {
254392,
1262734,
},
["Liberar la oscuridad"] = {
254394,
},
["Lapidaria"] = {
254395,
},
["Pergamino del regreso eterno"] = {
254396,
268031,
},
["Ráfaga vil de microartillería"] = {
254397,
},
["Convertirse en Torga"] = {
254401,
},
["Regreso eterno"] = {
254404,
},
["Cubo de descubrimiento"] = {
254405,
254406,
},
["Crédito de círculo de corrupción mayor"] = {
254407,
},
["Convertirse en Torga bebé"] = {
254408,
},
["Amuleto de entrenamiento man'ari"] = {
254409,
},
["Wind Shear"] = {
254410,
},
["Purge"] = {
254411,
},
["Hex"] = {
254412,
},
["Healing Tide Totem"] = {
254413,
},
["Ghost Wolf"] = {
254414,
},
["Earthbind Totem"] = {
254415,
},
["Grounding Totem"] = {
254416,
},
["Earth Shield"] = {
254417,
254425,
},
["Healing Surge"] = {
254418,
},
["Riptide"] = {
254419,
},
["Purify Spirit"] = {
254420,
},
["Healing Wave"] = {
254421,
},
["Healing Stream Totem"] = {
254422,
255017,
},
["Chain Heal"] = {
254423,
},
["Lava Burst"] = {
254424,
},
["Ping Elemental Spawn"] = {
254426,
},
["Transición de visión de la tumba"] = {
254433,
},
["7.3 Raid World Boss Bonus Roll"] = {
254434,
254436,
254438,
254440,
254442,
254445,
},
["7.3 Raid World Boss - Bonus Roll Prompt"] = {
254435,
254437,
254439,
254441,
254443,
254446,
},
["Gritar puntos pasados 0"] = {
254447,
},
["Resguardo de fuego vil"] = {
254448,
},
["Llamarada voraz"] = {
254451,
254452,
254455,
254458,
254459,
254460,
254461,
},
["Silbato de vuelo mejorado"] = {
254462,
},
["Charco contaminado"] = {
254463,
},
["Brida de destrero valeroso"] = {
254465,
254466,
},
["Brida de destrero vengativo"] = {
254467,
254468,
},
["Brida de destrero vigilante"] = {
254469,
254470,
},
["Brida de destrero dorado"] = {
254475,
254476,
},
["Vileza sofocante"] = {
254477,
254478,
},
["Runa de poder roja"] = {
254481,
},
["Botín robado"] = {
254484,
},
["Runa de poder azul"] = {
254485,
},
["Runa de poder amarilla"] = {
254486,
},
["Runa de poder púrpura"] = {
254487,
},
["Runa de poder verde"] = {
254488,
},
["Runa de poder anaranjada"] = {
254489,
},
["Irse volando de la Guarida de Hir'eek"] = {
254490,
},
["Círculo de corrupción menor - Crédito"] = {
254492,
},
["Venerador de Bwonsamdi mancillado"] = {
254493,
},
["Salto aterrador"] = {
254496,
254500,
254501,
254502,
},
["Zambullirse"] = {
254497,
259946,
},
["1Raid Transition 01"] = {
254498,
},
["Transición de banda 02"] = {
254499,
},
["Arrojar luz esférica"] = {
254503,
},
["Devolver luz esférica"] = {
254504,
},
["Regreso a Zo'bal"] = {
254505,
},
["Generador de barreras"] = {
254513,
},
["Cañón enano"] = {
254516,
},
["Arco flamígero (prueba de motor)"] = {
254517,
},
["Arena resplandeciente"] = {
254519,
},
["Visión del Omnividente"] = {
254533,
254541,
},
["Venda bendita superior"] = {
254534,
254535,
},
["Territorio hostil"] = {
254536,
},
["Espada lumínica destrozada"] = {
254537,
},
["Vindicador ascendido"] = {
254539,
},
["7.3 Raid - Antorus - Push Loot - Boss 11"] = {
254540,
},
["7.3 Raid - Antorus - Push Loot - Boss 05"] = {
254542,
},
["Alboris"] = {
254544,
},
["Turbo-talbuk"] = {
254545,
},
["Destrozar efigie"] = {
254551,
},
["Cancelar Mortemaldito"] = {
254558,
255675,
271509,
278243,
},
["Conversation: Fire!"] = {
254561,
},
["Conversation: Assassins Spotted"] = {
254563,
},
["Summon Whisper Stalker"] = {
254569,
},
["Montar bestia de batalla"] = {
254571,
254832,
},
["Sombrero protector múrloc"] = {
254572,
},
["Penitencia del Profeta"] = {
254573,
},
["El Sigilo del despertar"] = {
254576,
},
["Favor del imperturbable"] = {
254584,
254591,
},
["+6 de pesca"] = {
254605,
},
["Sedal de pesca antiguo"] = {
254607,
},
["Event Throttle"] = {
254627,
},
["Credit - Feed Burned"] = {
254647,
},
["Approach Varimathras"] = {
254650,
},
["Teletransporte a la Guarida del Observador"] = {
254665,
},
["Teletransporte desde la Guarida del Observador"] = {
254666,
254669,
},
["Portal a la Guarida del Observador"] = {
254667,
},
["Conversation: Last Time, On Eredath"] = {
254668,
},
["Ojo demoníaco aplastado"] = {
254670,
},
["Pet Cosmetic"] = {
254675,
254676,
254678,
254679,
254680,
254681,
254682,
254683,
254684,
254685,
254686,
254687,
254688,
254689,
254690,
254691,
254692,
254693,
254829,
255032,
255390,
255391,
},
["Liberar manifestación"] = {
254694,
},
["Llamarada interminable"] = {
254695,
},
["Invocar exiliado subyugado"] = {
254704,
},
["Kill Summoned Combatant"] = {
254705,
254709,
},
["Favor del Portador de la Luz"] = {
254706,
254707,
},
["Shield Bash Summoned Combatant"] = {
254708,
},
["Extracción de núcleo"] = {
254710,
},
["Ataque descendente"] = {
254711,
317894,
},
["Armonización"] = {
254714,
254715,
315010,
319840,
373966,
373969,
373970,
374174,
374180,
391298,
465424,
1227481,
1235782,
1256083,
},
["Humo engañoso"] = {
254716,
},
["Nova descompuesta"] = {
254718,
254719,
},
["Invocar cobra almasucia"] = {
254721,
},
["Cristal de armonización"] = {
254722,
},
["Flanqueo"] = {
254724,
},
["Carga descompuesta"] = {
254725,
},
["Azote oscuro"] = {
254727,
254728,
254732,
254733,
260256,
},
["Baine - Visuales"] = {
254729,
},
["Murmullos del reino"] = {
254730,
},
["Vindicar"] = {
254736,
254738,
},
["Cosmetic - Yellow Crystal Cosmetic Aura"] = {
254737,
},
["Carne fresca de talbuk"] = {
254742,
},
["Abrir rocas"] = {
254743,
},
["Liberación del Vacío"] = {
254744,
1278148,
},
["Diablillo rebelde"] = {
254749,
},
["Interceptor S.F.E."] = {
254752,
},
["S.F.E. Interceptor Passive"] = {
254753,
},
["Crédito de mochila"] = {
254754,
},
["Crédito de diario encontrado"] = {
254755,
},
["Orbe de comunicación de la Legión"] = {
254756,
},
["Faro de la Legión"] = {
254757,
},
["Uuna"] = {
254763,
260548,
260576,
260578,
262319,
},
["Argus Intro"] = {
254765,
},
["Resurrección de Xe'ra"] = {
254766,
},
["Pico de minería krokul"] = {
254767,
},
["Alleria's Encounter"] = {
254768,
},
["Decirle a Marcus que se mueva a la ubicación B"] = {
254770,
},
["Golpe resonante potenciado"] = {
254795,
},
["Bomba diabólica potenciada"] = {
254796,
},
["Arruinador potenciado"] = {
254797,
},
["COSMETIC - Arcane Dissolve Out"] = {
254799,
1244360,
},
["Cólera de los ancestros"] = {
254801,
},
["Credit - Trap Sprung"] = {
254804,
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
["Liberar a Tor'paantos"] = {
254814,
254817,
254819,
255084,
255085,
},
["Habilitar inmunidad de PNJ"] = {
254815,
},
["Colmillos de Rasgatripas"] = {
254818,
},
["Engendrar elementales de reliquias"] = {
254821,
},
["Engendrar reliquia"] = {
254822,
},
["Abandonar combate"] = {
254823,
290601,
},
["Almas devoradoras"] = {
254824,
},
["Sopa de tortuga caliente"] = {
254825,
},
["Estofado de aleta negra"] = {
254826,
},
["Sopa de tofu y pargo"] = {
254827,
},
["Rollos de primavera al vapor"] = {
254828,
},
["Filete crepitante"] = {
254833,
},
["Cangrejo al vapor"] = {
254834,
},
["Salmón asado en jade"] = {
254835,
},
["Costillas adobadas"] = {
254837,
},
["Melón costero"] = {
254839,
},
["Pez limón asado"] = {
254840,
},
["Arroz encebollado"] = {
254841,
},
["Arroz costero combinado"] = {
254842,
},
["Pastelillos pandaren"] = {
254844,
},
["Ave silvestre al espiedo"] = {
254845,
},
["Pez de barro al horno"] = {
254846,
},
["Lanzamiento de llamas"] = {
254847,
254848,
254850,
254854,
254860,
254864,
},
["Hamburguesa de pescado"] = {
254849,
},
["Maíz de Cultivos Florecientes"] = {
254851,
},
["Fideos \"Dragón de Jade\""] = {
254852,
},
["Cubo de almejas"] = {
254853,
},
["Brocheta de calamar"] = {
254856,
},
["Kebab de larva"] = {
254857,
},
["Brocheta de cucarachas"] = {
254859,
},
["Milpiés cubierto con gelatina"] = {
254861,
},
["Crustáceo asado"] = {
254862,
},
["Degustación sethrak"] = {
254863,
},
["Torre de kebab sethrak"] = {
254865,
},
["Cheddar añejado"] = {
254867,
},
["Fjarnpiñones desechados"] = {
254868,
},
["Bife ancho de toro"] = {
254870,
},
["Voluntad del trueno"] = {
254871,
},
["Recluta mareaférrea"] = {
254873,
},
["Sosteniendo jarra vacía"] = {
254878,
267324,
},
["Jarra de grog cáustico"] = {
254879,
},
["El postre favorito del capitán"] = {
254881,
},
["Charcutería ahumada"] = {
254882,
},
["Maridaje delicado"] = {
254883,
},
["Mezcla de hojas verdes"] = {
254884,
},
["Mezcla de nueces tropicales"] = {
254885,
},
["Pesca del día"] = {
254886,
384842,
384847,
384848,
385492,
},
["Peces sable moteados"] = {
254887,
},
["Perca de ojos brillantes"] = {
254888,
},
["Salmón rojo a medio comer"] = {
254889,
},
["Tartar de cangrejo"] = {
254890,
},
["Cubo de carnada"] = {
254891,
},
["Plato de fruta y queso"] = {
254892,
},
["Pata semidevorada de hipogrifo"] = {
254893,
},
["Plato de pollo y manzanas"] = {
254894,
},
["Enorme filete jugoso"] = {
254896,
},
["Costillas de mushan"] = {
254897,
},
["Bocadillo de frutas"] = {
254898,
},
["Banda - Aluneth  - 01"] = {
254902,
254903,
},
["Revitalizar obelisco espiritual"] = {
254904,
},
["Banda - Aluneth  - 02"] = {
254905,
},
["Banda - Aluneth  - 03"] = {
254906,
},
["Banda - Aluneth  - 04"] = {
254907,
},
["Banda - Aluneth  - 05"] = {
254908,
},
["Banda - Aluneth - 02"] = {
254909,
},
["Banda - Aluneth - 03"] = {
254910,
},
["Banda - Aluneth - 04"] = {
254911,
},
["Banda - Aluneth - 05"] = {
254912,
},
["Mordisco triple"] = {
254920,
254924,
254928,
266120,
266121,
266122,
298771,
298772,
330676,
330677,
340288,
340289,
388688,
1248434,
1248436,
},
["Vendedor de salchichas maldito"] = {
254930,
},
["Los espíritus te protegen"] = {
254931,
255728,
},
["Arbusto de bayas de corneja"] = {
254936,
},
["Cuerda improvisada"] = {
254941,
},
["Cuerda atrapante"] = {
254942,
254949,
254950,
254951,
254954,
254955,
},
["Huesos petrificados"] = {
254945,
},
["Giant Skeleton T-Rex Suicide"] = {
254947,
},
["Ensamblaje forjaalma"] = {
254958,
254973,
},
["Derrame de monedas"] = {
254960,
},
["Grillete con bola"] = {
254966,
327863,
331014,
331165,
331170,
},
["Retrasar aura"] = {
254968,
450414,
},
["Almas recogidas"] = {
254974,
},
["Maestría en Robar"] = {
254975,
},
["Centella"] = {
254976,
254985,
254986,
254987,
254988,
254989,
258209,
259325,
471323,
471333,
471337,
},
["Máquina voladora de bolsillo"] = {
254977,
},
["Disparo relámpago"] = {
254978,
256007,
260740,
283377,
},
["Engendrar esqueleto - EN DESUSO"] = {
254984,
},
["Recompensa adicional de la Arena"] = {
254990,
255025,
},
["Testing"] = {
254997,
},
["Vieja Rotana"] = {
254998,
271238,
},
["Recuerdos de Zem'lan"] = {
255000,
255027,
},
["Carga tricornia"] = {
255002,
255005,
260611,
260612,
},
["Cornado"] = {
255004,
255113,
},
["Puñalada triple"] = {
255009,
},
["Dermitoxina"] = {
255012,
},
["Cosmético - Llevar cajón"] = {
255013,
},
["Credit - Jar Found"] = {
255014,
},
["Grounding Totem Effect"] = {
255016,
},
["Healing Stream"] = {
255018,
},
["Healing Tide"] = {
255021,
},
["Quema de efigie"] = {
255030,
255031,
255033,
255036,
},
["Herboristería kultirana"] = {
255035,
265833,
},
["Minería kultirana"] = {
255040,
265852,
},
["Hologramizar (Azul, 70% transparente, instantáneo)"] = {
255042,
},
["Flame Shock"] = {
255043,
},
["Frenesí lunar"] = {
255046,
},
["Llamada de Zardrax"] = {
255052,
},
["Punición sagrada"] = {
255057,
255467,
258640,
262307,
273768,
280939,
314658,
315416,
354225,
354226,
354227,
354228,
423536,
427357,
431075,
451811,
1240745,
},
["Rompeadversarios potenciado"] = {
255059,
255060,
},
["Tempestad abrasadora potenciada"] = {
255061,
255062,
255063,
},
["Desuello kultirano"] = {
255065,
265870,
},
["Topografía kultirana"] = {
255066,
},
["Regreso presto"] = {
255067,
255068,
267495,
},
["Creación veloz"] = {
255069,
},
["Creación kultirana"] = {
255070,
},
["Sello de golpe crítico"] = {
255071,
255086,
255094,
},
["Sello de celeridad"] = {
255072,
255087,
255095,
},
["Sello de maestría"] = {
255073,
255088,
255096,
},
["Sello de versatilidad"] = {
255074,
255089,
255097,
},
["Pacto de golpe crítico"] = {
255075,
255090,
255098,
309612,
},
["Pacto de celeridad"] = {
255076,
255091,
255099,
309613,
},
["Pacto de maestría"] = {
255077,
255092,
255100,
309614,
},
["Pacto de versatilidad"] = {
255078,
255093,
255101,
309615,
},
["Aura de vínculo externo"] = {
255081,
},
["Zardrax - Esfumar"] = {
255083,
},
["Paraxis en camino"] = {
255102,
},
["Fuerza de la costa"] = {
255103,
255104,
255105,
255148,
267537,
},
["9.0 Blacksmithing - Modified Crafting Reagent 03"] = {
255106,
},
["9.0 Blacksmithing - Modified Crafting Reagent 04"] = {
255107,
},
["Succión"] = {
255110,
255111,
255112,
294129,
294162,
339469,
346490,
392250,
392254,
1231833,
},
["Robustez del errante"] = {
255114,
},
["Impartiendo poder"] = {
255121,
255125,
},
["Plátano"] = {
255123,
},
["Naranja"] = {
255126,
466242,
},
["Torrente de elementos"] = {
255129,
255130,
255131,
255150,
267685,
},
["AI Cast - Zem'lan Bone Pile"] = {
255133,
},
["Maldición de gigantismo"] = {
255135,
},
["Festín de almas - ELIMINADO"] = {
255136,
},
["Velocidad de alma - ELIMINADO"] = {
255138,
},
["Recluta de los malditos"] = {
255139,
},
["Azote de vendaval"] = {
255141,
255142,
255143,
255151,
267612,
},
["Golpes cortadores"] = {
255144,
255146,
277312,
277315,
},
["Abrir cofre augari"] = {
255145,
},
["Campo de batalla: Puerta de sangre"] = {
255154,
},
["Marcar unidades de vehículo"] = {
255156,
},
["Eliminar vudú de Inferno"] = {
255174,
},
["Opresión del terror"] = {
255189,
},
["Conversión a templeluz"] = {
255191,
},
["Ping Arkhaan"] = {
255192,
},
["Portones"] = {
255193,
},
["Agregar marcas"] = {
255195,
},
["Rey pirata Zem'lan"] = {
255196,
},
["Avatar de Aggramar"] = {
255199,
},
["Favor de Aggramar"] = {
255200,
},
["Sacrificio de Aggramar"] = {
255201,
},
["Sacrificar a Jamboya"] = {
255202,
},
["Recolección de sangre, potenciador de Zardrax"] = {
255204,
},
["8.0 Carry Log"] = {
255205,
430135,
},
["Aluvión de garfa"] = {
255211,
},
["Battle Scene Static"] = {
255219,
},
["Succionar sangre"] = {
255220,
474341,
474343,
1295229,
},
["Don de la reina"] = {
255227,
278082,
302268,
302269,
302271,
374546,
},
["Polimorfado"] = {
255228,
386368,
393769,
459457,
1259621,
1259622,
1259623,
1259624,
1292634,
1292635,
1292636,
1292637,
1292638,
1292644,
},
["Piel refractora"] = {
255229,
},
["Argus Outro"] = {
255233,
255235,
},
["Invocar corcel"] = {
255236,
},
["Otorgar crédito de muerte"] = {
255238,
257755,
},
["Grogui submarino empapado"] = {
255243,
},
["Aura explosiva"] = {
255250,
},
["F.R.I.T.O."] = {
255251,
255252,
255392,
255393,
255394,
},
["Hechizo de murciélagos"] = {
255253,
255269,
255297,
},
["Remar (izquierda)"] = {
255263,
},
["Battle Scene War Council Alive"] = {
255264,
},
["Tripulación de piratas (Bicorno, azul)"] = {
255267,
},
["Proyección de filacteria"] = {
255268,
},
["Spirit of Redemption"] = {
255270,
255274,
},
["Intendente Tulmac"] = {
255272,
},
["Capitán pirata (Azul)"] = {
255273,
},
["Tripulación de piratas (Parche de ojo)"] = {
255275,
},
["Ira caníbal"] = {
255276,
},
["Tripulación de piratas (Parche de ojo, izquierdo)"] = {
255277,
},
["Disolución de Kel'vax"] = {
255278,
},
["Remolino giratorio"] = {
255279,
255282,
255307,
255308,
337351,
337352,
},
["Contramaestre pirata (Azul)"] = {
255280,
},
["Battle Scene War Council Defeated"] = {
255287,
},
["Battle Scene Portal Keeper Defeated"] = {
255291,
},
["Sosteniendo señal pirata"] = {
255292,
},
["Vinculado a Bwonsamdi"] = {
255293,
},
["Disolución de seguidor de Bwonsamdi"] = {
255295,
},
["Patada circular voladora"] = {
255300,
255303,
255305,
},
["Aman'thul Energy Controller"] = {
255306,
},
["Guardian Spirit"] = {
255312,
},
["Propagador de peste acelerado"] = {
255318,
255319,
},
["Self Combat Ping"] = {
255333,
255334,
255340,
},
["Marcador de Bloqueo"] = {
255338,
},
["Marcador de Agarre"] = {
255339,
},
["AI Cast - Sumber's Totem"] = {
255346,
},
["Jarro"] = {
255351,
},
["Holy Word: Sanctify"] = {
255352,
},
["Holy Word: Serenity"] = {
255354,
},
["Cone of Cold"] = {
255360,
},
["Spellsteal"] = {
255361,
},
["Huesos secos ancestrales"] = {
255365,
255444,
},
["Sethrak - Listo para el combate"] = {
255367,
},
["Invocar a Dolly"] = {
255368,
},
["Dolly está cerca"] = {
255369,
},
["Ataque cuerpo a cuerpo de Sethrak"] = {
255370,
},
["Rostro aterrador"] = {
255371,
282521,
},
["Coletazo"] = {
255372,
255373,
1249657,
},
["Invocar a Dot"] = {
255376,
},
["Dot está cerca"] = {
255377,
},
["Toque marchitante"] = {
255378,
318833,
318865,
340849,
340852,
340854,
340860,
1215600,
},
["Hipopótamo de tripulación de piratas"] = {
255382,
},
["Máscara tiki múrloc"] = {
255383,
},
["Sethrak - Ataque cuerpo a cuerpo - Luchar"] = {
255385,
},
["Seguir"] = {
255386,
1233996,
},
["Paquete propulsor de Ferriny"] = {
255388,
255389,
},
["Propagador de peste termoacelerado"] = {
255395,
255396,
255397,
},
["Granada de descombobulación orgánica"] = {
255407,
255408,
255409,
},
["Disparar a hombre de mimbre"] = {
255416,
},
["Aura de Voluminosa bolsa de bombas de Bizmo"] = {
255417,
},
["Vulnerabilidad física"] = {
255418,
},
["Vulnerabilidad a lo sagrado"] = {
255419,
283476,
},
["Vulnerabilidad a la naturaleza"] = {
255422,
283491,
},
["Vulnerabilidad a la escarcha"] = {
255425,
283492,
},
["Activador para disparar al hombre de mimbre"] = {
255426,
},
["Lanzamiento inverso de Montar vehículo"] = {
255427,
255428,
258344,
296886,
304226,
305113,
465246,
},
["Vulnerabilidad al fuego"] = {
255429,
283489,
},
["Vulnerabilidad a las sombras"] = {
255430,
283493,
330725,
},
["Vulnerabilidad arcana"] = {
255433,
283494,
302999,
303673,
323692,
326127,
340533,
362837,
366381,
},
["Dientes serrados"] = {
255434,
454587,
},
["Maestro de grog"] = {
255443,
},
["Corromper sangre"] = {
255446,
257320,
},
["Credit - large Cairn interact"] = {
255450,
},
["Elemental Cosmetic Channel"] = {
255451,
},
["Destructor de aceromenta bien calibrado"] = {
255457,
255458,
255459,
},
["Golpe rebelde"] = {
255461,
},
["Activador de área de gorila"] = {
255462,
},
["Emoción de conversación - Puntos pasados 0 @ Objetivo"] = {
255466,
},
["Pisotear arañita deslizante"] = {
255469,
},
["Engendro de sangre"] = {
255470,
263794,
263808,
263809,
1266133,
},
["Invocación de engendro de sangre"] = {
255471,
},
["Repositorio de compañeros interdimensional"] = {
255473,
256080,
256082,
256084,
},
["Espadas de la eternidad"] = {
255478,
},
["Nacido de la sangre"] = {
255479,
},
["Jaula de Koloa - Aceptar"] = {
255885,
},
["Mantener invocación: Guardián de Flynn"] = {
255485,
},
["Marcar guardián de Flynn"] = {
255487,
},
["Credit - Egg sac interact"] = {
255489,
},
["Sondeasuperficies XA-1000"] = {
255491,
256073,
256074,
256075,
},
["Velocidad de carrera aleatoria"] = {
255494,
},
["Hora del día"] = {
255495,
264875,
267914,
267915,
274810,
274811,
274812,
313254,
1231593,
1231596,
1231597,
1231599,
},
["Espada del cosmos"] = {
255496,
},
["Tromba de agua"] = {
255499,
429766,
429768,
},
["Interacción zombi"] = {
255501,
},
["Larry VFX Test"] = {
255507,
},
["Erupción de antorcha"] = {
255508,
},
["Eclosión de huevo - Engendración"] = {
255509,
},
["Puntos de invasión superiores"] = {
255510,
},
["Presencia de Bwonsamdi"] = {
255512,
275525,
341843,
},
["Ruinas de Zo'bal"] = {
255519,
},
["Void Channelling"] = {
255522,
},
["Muerte de Kel'vax"] = {
255524,
},
["Administrar tónico"] = {
255525,
},
["Gólem bueno"] = {
255527,
},
["Vinculación abrasadora"] = {
255528,
255530,
},
["Gólem malo"] = {
255531,
},
["Poder de Zardrax expulsado"] = {
255532,
},
["Visual de teletransportación"] = {
255534,
},
["Mosquete de chatarra resplandeciente"] = {
255538,
255539,
},
["Canal de viento"] = {
255540,
},
["Revertir forma de viaje"] = {
255543,
287120,
},
["Check For Players [DNT]"] = {
255547,
},
["Cortar cuerda"] = {
255548,
},
["Cuerda pesada"] = {
255561,
255562,
255563,
255564,
272520,
272840,
284448,
},
["Arremetida frenética"] = {
255567,
265541,
357512,
},
["Cola restallante"] = {
255569,
},
["Crédito de muerte: Hablar con Vorrik"] = {
255570,
},
["Ingresar al vehículo del hombre de mimbre"] = {
255578,
255621,
},
["Zarpas doradas"] = {
255579,
255581,
},
["Expulsión"] = {
255580,
351562,
351570,
351571,
362173,
362174,
449413,
1230581,
1230592,
1295152,
},
["Oro fundido"] = {
255582,
255583,
255584,
255591,
265914,
265915,
287074,
377017,
377018,
473694,
473704,
1218157,
1218158,
1310759,
},
["Silbato calavérico rastari"] = {
255588,
256090,
263018,
263597,
263598,
},
["Engendrar monóculo"] = {
255590,
},
["Cielo y mar"] = {
255594,
},
["Temp"] = {
255596,
},
["Barricada destruida"] = {
255598,
315432,
},
["Mordedura podrida"] = {
255599,
},
["Emoción de jefe - Puntos pasados 0 @ Objetivo"] = {
255600,
},
["Compresa"] = {
255608,
},
["Golpe aislado"] = {
255609,
},
["Mordedura de mangosta"] = {
255616,
259387,
265888,
265893,
282222,
},
["Torrente de relámpagos"] = {
255618,
444034,
444044,
444057,
444123,
444250,
464868,
1214315,
1214322,
1214323,
1238691,
1306359,
1306366,
1307488,
},
["Caldero de oro manchado con sangre"] = {
255619,
255842,
},
["Erupción infecciosa"] = {
255620,
255626,
},
["Uso de emoción"] = {
255623,
},
["Desaparecer clon"] = {
255624,
279915,
342877,
},
["Cólera de Lei Shen"] = {
255625,
},
["Estocada perforante"] = {
255627,
271841,
},
["Explosión atronadora"] = {
255630,
265496,
265497,
265512,
265519,
273748,
273750,
273751,
273756,
273757,
281100,
},
["Trueno condensado"] = {
255631,
},
["Usar bálsamo"] = {
255633,
},
["Cólera de Golganneth"] = {
255646,
255648,
255683,
255684,
256674,
},
["Forja de luz"] = {
255650,
},
["Sagrada providencia"] = {
255651,
},
["Juicio de la Luz"] = {
255652,
256896,
},
["Orgullo de Ferrocorno"] = {
255655,
},
["Quien guarda, siempre halla"] = {
255656,
258851,
},
["Puede huir"] = {
255657,
414042,
},
["Montaraz"] = {
255658,
},
["Tenacidad resistente"] = {
255659,
},
["Conjuro postal"] = {
255661,
},
["Historia antigua"] = {
255663,
},
["Resistencia a lo arcano"] = {
255664,
},
["Afinidad mágica"] = {
255665,
},
["Conexión etérea"] = {
255667,
},
["Escalofrío nocturno"] = {
255668,
},
["Vinculación entrópica"] = {
255669,
256374,
259756,
259760,
470224,
1270087,
},
["Calma preternatural"] = {
255670,
},
["Ruptura de voluntad"] = {
255671,
},
["Arma flamígera"] = {
255676,
271740,
278157,
1292487,
},
["Enfoque de cazador -40%"] = {
255677,
},
["Nota de ruptura"] = {
255680,
},
["Credit - Seething Cache"] = {
255681,
},
["Ping String ID"] = {
255682,
264756,
271308,
272101,
273039,
274370,
275321,
277229,
277230,
277231,
280495,
287516,
},
["Soporte de zona - Todas las zonas / Administrador de activación de construcción"] = {
255686,
},
["Borbotón contundente"] = {
255687,
},
["Spell Vis Debug"] = {
255694,
},
["Semental trenzamarina"] = {
255695,
},
["Ravasaurio ornamentado"] = {
255696,
},
["Expulsar gusanos"] = {
255697,
},
["Explosión de arenador"] = {
255698,
},
["Tortu"] = {
255702,
},
["Invocar arenador"] = {
255703,
},
["7.3.5 Nightborne - Void Creep Trail (RKS)"] = {
255704,
},
["Credit - Wicker Man Charmed"] = {
255707,
},
["Engendrar arenador incitado"] = {
255708,
},
["Oleada aplastante"] = {
255709,
},
["Llevar saco"] = {
255711,
},
["El vudú"] = {
255717,
},
["Listo"] = {
255719,
271571,
272909,
285203,
290227,
290229,
369984,
369986,
369987,
369988,
},
["Invocar succionasesos"] = {
255721,
},
["Arrodillarse y sanar"] = {
255727,
272673,
307389,
},
["Obligar al conductor a cambiar al asiento 2"] = {
255734,
296351,
},
["Salpicadura de colmena"] = {
255735,
312484,
},
["Reflejo ardiente"] = {
255737,
255738,
},
["Cosmetic - Vile Corruption"] = {
255739,
257894,
257896,
257898,
257907,
257909,
257910,
},
["Brutalidad de la Legión"] = {
255742,
},
["Disipar Profanación"] = {
255743,
},
["Malicia de la Legión"] = {
255744,
},
["Garra venenosa"] = {
255745,
255750,
1317308,
},
["Obligar al conductor a abandonar el vehículo"] = {
255748,
},
["Ride Hozen Hang Bunny"] = {
255749,
},
["Torrente gemebundo"] = {
255751,
255752,
255753,
},
["Barrido ardiente"] = {
255755,
390169,
},
["Cosmetic - WASit02 and Drink Breakable"] = {
255756,
},
["Cosmetic - Vile Corruption Burst"] = {
255757,
},
["Escupitajo naja"] = {
255759,
},
["Tornado destructivo"] = {
255763,
255764,
},
["Invocación de trueno"] = {
255765,
},
["Agarre de G'huun"] = {
255767,
},
["Crear madera +50"] = {
255774,
},
["Carga flamígera"] = {
255780,
263244,
419196,
419203,
},
["Crear hierro +50"] = {
255786,
},
["Cadáver arruinado"] = {
255789,
255791,
255961,
255963,
290737,
},
["GM - Hidden"] = {
255792,
},
["Renovación del fénix"] = {
255797,
255798,
},
["Sujétame"] = {
255801,
},
["Necropolis Ghost Scene"] = {
255807,
},
["Selector de sirena"] = {
255808,
},
["Gran maza desgarradora"] = {
255814,
270845,
319145,
472196,
1295737,
},
["Ira fanática"] = {
255824,
},
["Visión elemental"] = {
255825,
},
["¡Aplastado!"] = {
255828,
255833,
},
["Diario de Rakera"] = {
255829,
},
["Armadura etérea"] = {
255840,
},
["Baluarte del sol"] = {
255841,
},
["Tocar a G'huun"] = {
255850,
},
["Asesinar a Torga"] = {
255853,
},
["Nullification Totem Periodic"] = {
255862,
},
["Tótem de anulación"] = {
255863,
255876,
},
["Invocar a Brannon"] = {
255864,
},
["Devorar crustájeo"] = {
255865,
1229945,
},
["Nullification Totem Aura Credit"] = {
255866,
},
["Activador A"] = {
255871,
},
["Activador B"] = {
255872,
},
["Activador C"] = {
255873,
},
["Kill Credit: Tortollan Freed"] = {
255874,
},
["Kill Credit: Ranishu Food"] = {
255877,
},
["Desterrar vacío"] = {
255879,
},
["Pluma de fénix"] = {
255891,
},
["Cronista 1"] = {
255892,
},
["Zarpas envenenadas"] = {
255894,
255895,
450441,
450442,
},
["Eliminar cronista 1"] = {
255896,
},
["Encadenando"] = {
255898,
317081,
317094,
350491,
355138,
1250411,
},
["Prisionero sethrak"] = {
255900,
255902,
},
["Vulnerabilidad punzante"] = {
255909,
},
["Usar antídoto"] = {
255911,
},
["Guardia 1"] = {
255912,
},
["Eliminar guardia 1"] = {
255913,
},
["Guardia 2"] = {
255922,
},
["Eliminar Guardia 2"] = {
255923,
},
["Vudú ritual"] = {
255934,
255943,
258727,
},
["Poder cósmico"] = {
255935,
364821,
431125,
1240158,
},
["Encantamiento de cinturón: Proyector de horrores holográficos"] = {
255936,
269205,
},
["Encantamiento de cinturón: Amplificador de espacio personal"] = {
255940,
269208,
},
["Mensaje de Illidan"] = {
255942,
},
["Personal Clone Despawn"] = {
255944,
255950,
},
["Liberar a Drekal"] = {
255947,
},
["A la carrrrrga"] = {
255952,
258773,
268718,
},
["Amplificador de espacio personal"] = {
255974,
},
["Robar abalorio"] = {
255977,
337356,
},
["Mirada lívida"] = {
255978,
265346,
},
["Tromba de almas"] = {
255982,
271031,
271033,
271034,
271038,
275448,
287535,
287548,
287556,
1277099,
1280307,
1292384,
1292391,
},
["Captura"] = {
255988,
256505,
272498,
272616,
1282839,
},
["Colocando cráneo"] = {
255997,
},
["Transformación en trol de sangre"] = {
256002,
256004,
256024,
276772,
},
["Veneno de Cazador de sangre"] = {
256003,
},
["Cristal de Illidan"] = {
256006,
256012,
256015,
},
["Motivador de monturas de electrochoque"] = {
256008,
256070,
256071,
256072,
},
["Orbe de cenizas llameantes"] = {
256009,
256019,
256022,
},
["Anim Replacement: 1H to 1H Pierce"] = {
256013,
},
["Recubrimiento vil"] = {
256016,
257274,
278994,
},
["Conversación: Corazón de Sethraliss"] = {
256027,
},
["Llegada de la flota"] = {
256032,
256033,
256081,
},
["¡Alegría!"] = {
256043,
},
["Trigger Poop"] = {
256052,
},
["Bombalón de azerita"] = {
256054,
},
["Engendrar perico"] = {
256056,
},
["Ignición cruzada"] = {
256057,
256078,
256079,
256083,
265161,
},
["Drenaje vampírico"] = {
256058,
330387,
},
["Brebaje revitalizante"] = {
256060,
256064,
263274,
263292,
263296,
263297,
},
["Asaltante de la Horda"] = {
256063,
281590,
},
["Disparo a la barriga"] = {
256076,
273470,
},
["Llamado de los espíritus"] = {
256086,
},
["AI Cast - Goldtusk Visions"] = {
256093,
},
["AI Cast - Goldtusk Visions (After Quest)"] = {
256094,
},
["Chamán de la Horda"] = {
256097,
281589,
},
["Viceroy Nezhar Death Transform [DNT]"] = {
256104,
},
["Disparo de pólvora de azerita"] = {
256106,
256107,
},
["Disparo de punta de lanza"] = {
256108,
},
["Piroestruendo"] = {
256109,
257234,
269650,
269651,
1231014,
},
["PH Goblin Hovercraft (Blue)"] = {
256121,
},
["VTT Xiwyllag"] = {
256123,
},
["PH Goblin Hovercraft (Red)"] = {
256124,
},
["PH Goblin Hovercraft (Green)"] = {
256125,
},
["Ráfaga de Frondarrullo"] = {
256127,
},
["Cargar cajón (zandalari) de rodillas"] = {
256129,
},
["Carry Crate Stack (Zandalari) With Kneeling"] = {
256130,
},
["Motor supercargado"] = {
256132,
},
["Poción de presteza espectral"] = {
256133,
307501,
},
["Poción de pureza de alma"] = {
256134,
307199,
},
["Fingir muerte permanente (kit de animación de ahogado)"] = {
256136,
},
["Ataque ferviente"] = {
256138,
},
["Jo'Chunga no es visible"] = {
256139,
},
["Cancelar Jo'Chunga no es visible"] = {
256140,
},
["Conversación: Confronta a Jakra'zet"] = {
256141,
},
["Cubierto de miel"] = {
256142,
261895,
286351,
},
["Disipar disfraz"] = {
256150,
256152,
256168,
309749,
339783,
},
["Reorganizador de atuendos desplegable"] = {
256153,
256154,
256155,
256156,
},
["Drekal confrontado"] = {
256157,
},
["Cargar barril (zandalari) de rodillas"] = {
256160,
},
["Azerita ígnea"] = {
256163,
256493,
270882,
},
["Invocar al guardia de espadas Tarkaj"] = {
256166,
},
["AI Cast - Give Water"] = {
256173,
},
["Liberando..."] = {
256174,
258544,
408028,
},
["Ofrecer vendas"] = {
256175,
},
["AI Cast - Give Bandages"] = {
256176,
},
["AI Cast - Give Food"] = {
256178,
},
["Ofrecer cama"] = {
256179,
},
["AI Cast - Offer Bed"] = {
256180,
},
["Gancho retráctil"] = {
256188,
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
["Cosmético de manos del Vacío"] = {
256197,
},
["Cargas de azerita: Incendiarias"] = {
256198,
},
["Cargas de azerita: Impacto"] = {
256199,
},
["Veneno paracorazones"] = {
256200,
256211,
256474,
263116,
472895,
474515,
1216589,
1216590,
1223560,
1223607,
1266545,
},
["Cargas incendiarias"] = {
256201,
},
["Propulsor"] = {
256205,
322353,
326791,
326793,
329046,
329047,
448487,
},
["Cargas de impacto"] = {
256207,
256227,
},
["Devorador descuidado"] = {
256210,
},
["Desplegar barril"] = {
256212,
},
["Lanzador de bombalones"] = {
256213,
256214,
269493,
269496,
},
["Molienda de brotes de río en masa"] = {
256217,
},
["Molienda de musgo estelar en masa"] = {
256218,
},
["Molienda de mordeduras de Akunda en masa"] = {
256219,
},
["Molienda de caricia invernal en masa"] = {
256220,
},
["Molienda de polen de sirena en masa"] = {
256221,
},
["Balido"] = {
256222,
275569,
},
["Molienda de tallo marino en masa"] = {
256223,
},
["Códice de la mente calma"] = {
256229,
256230,
256232,
256233,
256234,
},
["Tomo de la mente calma"] = {
256231,
256235,
256236,
256237,
},
["Naipe de la Luna Negra de guerra"] = {
256245,
256246,
278527,
},
["Vasija de misticismo con inscripciones"] = {
256247,
256248,
256249,
},
["Bastón de la prontitud de viridio"] = {
256253,
},
["Bastón de la intuición de rubelita"] = {
256254,
},
["Bastón de la prontitud de laríbola"] = {
256255,
256256,
256257,
},
["Bastón de la intuición de diamante escarlata"] = {
256258,
256259,
256260,
},
["Visión aojada"] = {
256274,
},
["Contrato: Almirantazgo Valiente"] = {
256275,
256276,
256277,
256434,
},
["Contrato: Orden de las Ascuas"] = {
256278,
256279,
256280,
256451,
},
["Contrato: Estela de la Tormenta"] = {
256281,
256282,
256283,
256452,
},
["Contrato: Imperio zandalari"] = {
256284,
256285,
256286,
256453,
},
["Contrato: Expedición de Talanji"] = {
256287,
256288,
256289,
256455,
},
["Contrato: Voldunai"] = {
256290,
256291,
256293,
256456,
},
["Contrato: Buscadores tortollanos"] = {
256294,
256295,
256296,
256459,
},
["Contrato: Campeones de Azeroth"] = {
256297,
256298,
256299,
256460,
},
["Pluma sanguinaria de Lana'thel"] = {
256301,
},
["Runa vantus: Uldir"] = {
256302,
256303,
256304,
256305,
},
["Moler hierba ancla en masa"] = {
256308,
},
["Reducción de salud"] = {
256309,
1280600,
},
["Pergamino de aflicción"] = {
256310,
},
["Golpe dentado"] = {
256314,
370742,
441294,
},
["Furia de Hir'eek"] = {
256316,
256328,
256530,
256531,
256917,
},
["Tambor volátil"] = {
256317,
256318,
256319,
},
["Estómago endurecido"] = {
256320,
256670,
},
["Afeitando"] = {
256323,
},
["Verificar si Q48800 y Q49078 están completas"] = {
256326,
},
["El golpe"] = {
256332,
256345,
279079,
279082,
},
["Dádiva de la Protectora"] = {
256338,
256351,
257619,
261239,
467892,
},
["Caparazón puntiagudo"] = {
256339,
256340,
},
["En charco de sangre"] = {
256341,
},
["Tocar a Jo'Chunga"] = {
256348,
},
["Lengüetazo"] = {
256350,
259235,
377731,
444946,
1250100,
},
["Paseo en Hir'eek"] = {
256352,
256353,
},
["Dinosaurización mayor"] = {
256354,
},
["Dentellada sañosa"] = {
256355,
392006,
444972,
465820,
},
["Lanzamiento de tiburón"] = {
256358,
256420,
256424,
256477,
256584,
},
["Objetivo completado: Beber un trago"] = {
256360,
},
["Disipando"] = {
256361,
372187,
398121,
417524,
429890,
439848,
462808,
},
["Puñetazo desgarrador"] = {
256363,
},
["Montar tiburón por la derecha"] = {
256368,
},
["Vehículo de inmersión de Hir'eek"] = {
256373,
},
["Dinosaurización menor"] = {
256384,
},
["Tierras del Templo"] = {
256385,
256386,
},
["Pezuña maldita"] = {
256387,
288502,
},
["Secuencia de inicialización"] = {
256388,
256397,
258029,
},
["Conversación: Las llaves de los guardianes"] = {
256392,
},
["Pulso de reoriginación"] = {
256393,
256396,
},
["Disolución arcana"] = {
256395,
256543,
1295988,
1295990,
1295994,
},
["Raíces de vitalidad"] = {
256398,
},
["Raíces marchitantes"] = {
256399,
},
["Cancelar paseo de Hir'eek"] = {
256400,
},
["Montar tiburón izquierdo"] = {
256402,
},
["Tornado de tiburones"] = {
256405,
256546,
},
["Superstición atroz"] = {
256407,
},
["Intercambio de esencias"] = {
256408,
},
["Montar tiburón"] = {
256410,
},
["Muestra de sangre"] = {
256411,
},
["Investigación de Armería"] = {
256413,
283318,
285243,
},
["Verificar aura de jugador poseído (Visión aojada)"] = {
256414,
},
["\"En prueba\""] = {
256416,
},
["Verificar aura de jugador poseído (Aullido perturbador)"] = {
256417,
},
["Verificar aura de jugador poseído (Mirada lívida)"] = {
256418,
},
["Verificar aura de jugador poseído (Pezuña maldita)"] = {
256419,
},
["Veneno de saurolisco"] = {
256421,
},
["Mejora de Armas de acero"] = {
256433,
},
["Conversation: Singing"] = {
256435,
},
["Summon Shadow Trigger"] = {
256436,
},
["Habutu"] = {
256437,
},
["Zolani"] = {
256438,
},
["Montando"] = {
256439,
261141,
263139,
272577,
352560,
362462,
375097,
},
["Mejora de armaduras de acero"] = {
256449,
},
["Disparo atrapador"] = {
256450,
256465,
262101,
},
["Armaduras de acero"] = {
256454,
264740,
},
["Hechizo de prueba 2"] = {
256466,
},
["Batir alas"] = {
256469,
},
["Activación de habilidad de Golganneth"] = {
256471,
},
["Cerbatana"] = {
256478,
},
["Asustar renacuajo"] = {
256481,
},
["Montar vehículo (cuerda)"] = {
256491,
},
["Llevando municiones"] = {
256496,
285497,
348494,
1241255,
},
["Horror sangriento"] = {
256497,
256548,
},
["Anillo de cianita"] = {
256501,
272230,
},
["Guau, guau"] = {
256506,
},
["Anillo de heliolito"] = {
256507,
272226,
},
["Anillo de berilo dorado"] = {
256508,
272227,
},
["Anillo de kubilino"] = {
256509,
272228,
},
["Aro de flagrámbar"] = {
256510,
256514,
256515,
},
["Aro de buhojo"] = {
256511,
256516,
256517,
},
["Aro de mareamatista"] = {
256512,
256518,
256519,
},
["Aro de cuarzo real"] = {
256513,
256520,
256521,
},
["Caída al estilo Fred"] = {
256527,
256528,
},
["Aura de demora de conversación"] = {
256533,
},
["Conversación con Jo'chunga"] = {
256534,
},
["Fingir agazapar"] = {
256540,
256547,
256549,
},
["El fin de todas las cosas"] = {
256544,
314610,
1287477,
},
["Tiburón inquieto"] = {
256550,
256551,
256552,
256553,
256555,
},
["Tocar a Jo'Chunga para destacar"] = {
256554,
},
["Dejó un charco de sangre"] = {
256556,
},
["Tocar a Jo'Chunga para quitar la selección"] = {
256557,
},
["Muñeco de grifo terminado"] = {
256558,
},
["Devorado por Hir'eek"] = {
256560,
},
["Sobrecarga de Choque de escarcha"] = {
256561,
},
["Sacrificio de devoración de Hir'eek"] = {
256562,
},
["Vómito cruento"] = {
256563,
},
["Invocar vehículo de grifo"] = {
256566,
256729,
},
["Advertencia visual - Niebla de la muerte"] = {
256570,
},
["In Spawned WMO"] = {
256571,
},
["Marca de los condenados"] = {
256573,
350505,
350837,
351376,
},
["Galera de cerdo"] = {
256574,
},
["Gafas de cerdo"] = {
256576,
},
["Dejar con cuidado"] = {
256578,
348496,
},
["Escape de ranishu"] = {
256580,
},
["¡Pisotón!"] = {
256581,
441012,
448351,
472345,
1233454,
},
["Gorro portuario de cerdo"] = {
256582,
},
["Machaque de barril"] = {
256589,
256594,
},
["reuseme"] = {
256596,
268707,
268727,
296744,
},
["Cinturón de cerdo"] = {
256598,
},
["Explosión a quemarropa"] = {
256600,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["Yelmo de esqueleto de los drust"] = {
256604,
},
["Pila de huesos"] = {
256606,
256608,
256634,
256708,
256720,
257446,
257483,
260679,
324083,
},
["Montar cañón"] = {
256609,
272137,
},
["Prospección en masa de monalita"] = {
256611,
},
["Prospección en masa de plata de tormenta"] = {
256613,
},
["Bastón de choque"] = {
256615,
261688,
261794,
},
["Rompedientes"] = {
256616,
},
["Arpón firmemar"] = {
256617,
256618,
},
["Prospección en masa de platino"] = {
256622,
},
["Gancho noqueador"] = {
256627,
},
["Kaja está cerca"] = {
256628,
258378,
280395,
},
["Invocar a Rakera"] = {
256630,
},
["Rakera está cerca"] = {
256631,
280396,
},
["Raptor reanimado"] = {
256633,
257525,
},
["Cosmético de mascota"] = {
256642,
256643,
260472,
260613,
},
["Arremetida filosa"] = {
256645,
377013,
418793,
418794,
418796,
1254460,
1254475,
1254477,
1254478,
1254479,
1254497,
1254498,
},
["Controlador de IA - Quitar necesidad"] = {
256646,
},
["Corrupción de loa"] = {
256652,
},
["Jomubu no es visible"] = {
256654,
},
["Cancelar Jomubu no es visible"] = {
256655,
},
["Tótem atrapador de almas"] = {
256659,
256725,
},
["Marca de Succión de alma"] = {
256662,
},
["Caparazón sin almas"] = {
256665,
},
["Imitación de arpón firmemar"] = {
256669,
},
["Invocar a Kenzou"] = {
256672,
},
["Cerdo colgante"] = {
256677,
},
["Summon Tacha NOT USED"] = {
256680,
},
["Invocar a Omi"] = {
256684,
},
["Heliolito letal"] = {
256689,
},
["Cianita versátil"] = {
256690,
},
["Viridio transzonal"] = {
256691,
},
["Kubilino magistral"] = {
256692,
},
["Rubelita flotante"] = {
256693,
},
["Berilo dorado rápido"] = {
256694,
},
["Cuarzo real versátil"] = {
256695,
},
["Flagrámbar letal"] = {
256696,
},
["Mareamatista magistral"] = {
256698,
},
["Buhojo rápido"] = {
256699,
},
["Ojo de kraken de fuerza"] = {
256700,
},
["Ojo de kraken de agilidad"] = {
256701,
},
["Ojo de kraken de intelecto"] = {
256702,
},
["Focalización de Mazagema"] = {
256703,
},
["Cancelar Viaje espiritual"] = {
256704,
},
["Acero cantarín"] = {
256709,
},
["Arsenal ardiente"] = {
256710,
265688,
},
["Go"] = {
256712,
},
["Move"] = {
256713,
},
["Escudo de espíritus"] = {
256716,
1309105,
1309106,
},
["Fuente del Sol (Vacío)"] = {
256717,
256876,
256877,
},
["Ping Summons String ID"] = {
256721,
},
["Visión ancestral, hereje"] = {
256722,
},
["Conversation: Friends"] = {
256726,
},
["Ping String ID NOT USED"] = {
256727,
},
["Conversation: That's Mine!"] = {
256728,
},
["Recuperar filacteria"] = {
256733,
},
["Golpecitos"] = {
256738,
279508,
294932,
},
["Gualdrapa de cuero burdo"] = {
256739,
256790,
286019,
286021,
},
["Tambores de la Vorágine"] = {
256740,
256791,
},
["Cristal de enfoque"] = {
256741,
256743,
256744,
256746,
256747,
461257,
},
["Traje de buceo de brilloescama"] = {
256742,
256792,
},
["Escafandra de brilloescama"] = {
256745,
256793,
},
["Botines de cuero burdo"] = {
256748,
},
["Jubón de cuero burdo"] = {
256749,
},
["Guanteletes de cuero burdo"] = {
256750,
},
["Yelmo de cuero burdo"] = {
256751,
},
["Leotardos de cuero burdo"] = {
256752,
},
["Disolución de sombra"] = {
256753,
264928,
},
["Espaldares de cuero burdo"] = {
256754,
},
["Guardarrenes de cuero burdo"] = {
256755,
},
["Guardabrazos de cuero burdo"] = {
256756,
},
["Guardabrazos de brilloescama"] = {
256757,
},
["Guardarrenes de brilloescama"] = {
256758,
},
["Espaldares de brilloescama"] = {
256759,
},
["Leotardos de brilloescama"] = {
256760,
},
["Yelmo de brilloescama"] = {
256761,
},
["Guanteletes de brilloescama"] = {
256762,
},
["Jubón de brilloescama"] = {
256763,
},
["Botines de brilloescama"] = {
256764,
},
["Botas de la tempestad endurecidas"] = {
256765,
},
["Botas de la tempestad imbuidas"] = {
256766,
},
["Botas de la tempestad ornamentadas"] = {
256767,
},
["Leotardos de la tempestad endurecidos"] = {
256768,
},
["Leotardos de la tempestad imbuidos"] = {
256769,
},
["Leotardos de la tempestad ornamentados"] = {
256770,
},
["Botas de brumaescama"] = {
256771,
},
["Botas de brumaescama imbuidas"] = {
256772,
},
["Botas de brumaescama ornamentadas"] = {
256773,
},
["Leotardos de brumaescama"] = {
256774,
},
["Leotardos de brumaescama imbuidos"] = {
256775,
},
["Leotardos de brumaescama ornamentados"] = {
256776,
},
["Bullón de brilloescama"] = {
256777,
},
["Cestus de cuero burdo"] = {
256778,
},
["Nudillos de brumaescama"] = {
256779,
256780,
256781,
},
["Nudillos de la tempestad endurecidos"] = {
256782,
256783,
256784,
},
["Montar ensamblaje"] = {
256785,
272690,
},
["Arco corvo de las costas"] = {
256787,
256788,
256789,
},
["Cuchilla de lezna de diamante curva"] = {
256794,
},
["Conversación: Descubrimiento"] = {
256795,
},
["Marcar muerte"] = {
256797,
},
["Surv 8 - Flanking Strike"] = {
256802,
},
["Haz fantasmal"] = {
256804,
},
["Disolución de sombra (Muy lento)"] = {
256808,
},
["Mirada reveladora"] = {
256811,
370223,
370754,
371042,
397215,
},
["Barril de grog cáustico"] = {
256813,
},
["Marca del Panteón"] = {
256814,
257233,
},
["Marca de Aggramar"] = {
256815,
},
["Baluarte celestial"] = {
256816,
},
["Marca de Aman'thul"] = {
256817,
},
["Destello de iluminación"] = {
256818,
},
["Marca de Golganneth"] = {
256819,
256821,
},
["Tormenta devastadora"] = {
256820,
257286,
},
["Marca de Eonar"] = {
256822,
256824,
},
["Flor esmeralda"] = {
256823,
257442,
257503,
355913,
355916,
365261,
367979,
373766,
},
["Marca de Khaz'goroth"] = {
256825,
},
["Llama del Forjamundos"] = {
256826,
257244,
},
["Torrente de conocimiento"] = {
256828,
},
["Mirada del Panteón"] = {
256829,
},
["Senda de los Titanes"] = {
256830,
},
["Fortaleza de Aggramar"] = {
256831,
},
["Grandeza de Aman'Thul"] = {
256832,
},
["Cólera atronadora de Golganneth"] = {
256833,
257430,
257671,
},
["Abrazo glauco de Eonar"] = {
256834,
257470,
257471,
257472,
257473,
257474,
257475,
},
["Fuego de Khaz'goroth"] = {
256835,
},
["Orden de Norgannon"] = {
256836,
},
["Abandonar a Keula"] = {
256837,
},
["Gólem: invocar espíritu"] = {
256841,
},
["Asignar necesidad"] = {
256843,
},
["Gólem: Invocación de espíritu a lista de amenaza"] = {
256845,
},
["Puntería infalible"] = {
256846,
},
["Montura de Jo'Chunga"] = {
256847,
},
["Dinopoder"] = {
256849,
256850,
},
["Tablero de guerra - Neutral"] = {
256856,
},
["Marcar a Jo'chunga para que aparezca"] = {
256858,
},
["Animar gólem"] = {
256859,
256860,
},
["Jo'chunga aparece sobre Hir'eek"] = {
256861,
},
["Llamada de Keula"] = {
256862,
},
["Caída segura de vehículo"] = {
256863,
},
["Disparo rápido"] = {
256864,
},
["Saeta ruin"] = {
256865,
256952,
260696,
260700,
265877,
273150,
277394,
280206,
339120,
386096,
},
["Emboscada férrea"] = {
256866,
257270,
},
["Peso pesado"] = {
256867,
273681,
381885,
},
["Salva ruin"] = {
256871,
265876,
},
["Maldición de alma"] = {
256874,
},
["Astilla de hueso"] = {
256880,
266035,
},
["Refugiado agazapado"] = {
256883,
},
["Marca de runa"] = {
256885,
256887,
264104,
264105,
354926,
354927,
354928,
357046,
1224801,
1224842,
1224845,
1225787,
1225792,
1225796,
1268925,
},
["Pergamino de los perdidos"] = {
256886,
},
["Banquete"] = {
256888,
273717,
396959,
417308,
1217217,
},
["Invocar Alma hambrienta"] = {
256891,
},
["Sangre corrompida"] = {
256892,
},
["Alma hambrienta"] = {
256894,
},
["Fauces sujetadoras"] = {
256897,
256928,
1280458,
1280459,
1280463,
1280464,
1283925,
1283971,
},
["Invocar a la Guardiana de la muerte Chala"] = {
256898,
},
["Sostener casco"] = {
256902,
257943,
},
["¡Atáquenlos!"] = {
256903,
256910,
256961,
},
["Invocar cajón"] = {
256909,
369529,
369805,
},
["Lanzar cajones"] = {
256911,
256967,
},
["Tiburón martillo"] = {
256918,
},
["Cuchilla rúnica"] = {
256921,
256922,
},
["Tiburón denteserra"] = {
256923,
},
["Invocar zarzabueso"] = {
256930,
},
["Invocar al jefe Tak"] = {
256933,
},
["El jefe Tak está cerca"] = {
256934,
},
["Tomando nota"] = {
256935,
298877,
314224,
315292,
343476,
473322,
473325,
474260,
474672,
},
["Invocar guardazarzas"] = {
256936,
},
["Alimentar krolusko"] = {
256943,
},
["Cinemática de introducción del Panteón"] = {
256945,
},
["Disolución de jefe del Vacío"] = {
256946,
},
["Falla espacial"] = {
256948,
257034,
257040,
1247312,
1297867,
},
["Toque de descomposición"] = {
256951,
265881,
318312,
339046,
373698,
373804,
},
["Cenizas llameantes"] = {
256953,
256955,
257016,
},
["Bad Voodoo - Dummy"] = {
256956,
},
["Caparazón hermético"] = {
256957,
257069,
},
["Descomposición pútrida"] = {
256959,
256960,
258722,
258724,
258725,
258726,
368700,
392758,
392760,
},
["Tromba espinosa"] = {
256962,
256964,
256965,
265760,
265761,
},
["Pergamino de refrigeración"] = {
256966,
},
["Pergamino de aceleración"] = {
256968,
},
["Muerte del maestro de bestias"] = {
256972,
},
["Muerte de la bestia"] = {
256974,
},
["Llevando alma contenida"] = {
256975,
},
["Disparo de pólvora"] = {
256979,
274830,
},
["Pisotón atemorizado"] = {
256981,
256983,
256991,
256992,
256995,
256996,
262606,
},
["Recoger cargamento"] = {
256985,
},
["Alma restaurada"] = {
256987,
},
["Spirit Cosmetic Spell with Hover Lower Body"] = {
256988,
},
["Aterrizaje de Carga de salto"] = {
256989,
},
["Disparo de metralla"] = {
256990,
256993,
256994,
258352,
258381,
347366,
347367,
347371,
347373,
347375,
348246,
348247,
348317,
348318,
348322,
348323,
348324,
348325,
348327,
348328,
348329,
348331,
1224105,
1224132,
1224136,
1250020,
1326755,
1326859,
1326861,
1326893,
1326925,
1326951,
},
["Alma sollozante"] = {
257010,
265878,
},
["Cosmetic Dead Hanging"] = {
257012,
},
["Púa astillada"] = {
257015,
257017,
257020,
265757,
265758,
265759,
},
["Cosmetic Dead Hanging While Kneeling"] = {
257018,
},
["Cosmetic Dead Drowned (Drowned Frozen) (DNT)"] = {
257022,
},
["Marca de pavor"] = {
257024,
257026,
265879,
265880,
},
["Inicialización de isla"] = {
257025,
},
["Prendemechas"] = {
257028,
257033,
258634,
259273,
271839,
271840,
},
["Cosmetic Dead While Chanting"] = {
257029,
},
["Pavor persistente"] = {
257030,
265882,
1251813,
},
["Llamado aterrador"] = {
257032,
},
["Extraer estómago"] = {
257035,
},
["Arremetida descontrolada"] = {
257037,
257038,
420946,
420947,
420948,
420951,
420956,
420958,
420967,
420979,
422052,
422055,
459776,
459779,
460965,
460966,
461998,
470015,
470022,
472781,
1215616,
1216692,
},
["Lazo feral"] = {
257042,
257043,
},
["Lluvia de descomposición"] = {
257046,
257047,
257051,
257060,
257061,
},
["Picotazo iracundo"] = {
257054,
},
["Larry Bug Test"] = {
257057,
},
["Terreno descompuesto"] = {
257065,
},
["¡Empujón!"] = {
257067,
},
["Dominar a los débiles"] = {
257070,
257072,
},
["Dagger Foot Cosmetic"] = {
257071,
},
["Invocar Goliat espinoso"] = {
257085,
},
["Hedor vil"] = {
257090,
257094,
},
["Sandalias de lino de pulverización marina"] = {
257095,
},
["Mitones de lino de pulverización marina"] = {
257096,
},
["Caperuza de lino de pulverización marina"] = {
257097,
},
["Pantalones de lino de pulverización marina"] = {
257099,
},
["Bofetada rajadora"] = {
257100,
},
["Bufas de lino de pulverización marina"] = {
257101,
},
["Cinturón de lino de pulverización marina"] = {
257102,
},
["Brazales de lino de pulverización marina"] = {
257103,
},
["Toga de lino de pulverización marina"] = {
257104,
},
["Capa de lino de pulverización marina"] = {
257107,
},
["Capa de las profundidades bordada"] = {
257114,
257115,
257116,
},
["Siete de la suerte"] = {
257117,
},
["Guantes de las profundidades bordados"] = {
257118,
},
["Guantes de las profundidades imbuidos"] = {
257120,
},
["Guantes de las profundidades ornamentados"] = {
257121,
},
["Calzones de las profundidades bordados"] = {
257122,
},
["Calzones de las profundidades imbuidos"] = {
257123,
},
["Calzones de las profundidades ornamentados"] = {
257124,
},
["Bolsa de las profundidades"] = {
257125,
257126,
257127,
},
["Bolsa de las profundidades bordada"] = {
257128,
257129,
257130,
},
["Bandera de batalla: Espíritu de libertad"] = {
257131,
257132,
274827,
},
["Bandera de batalla: Espíritu de la libertad"] = {
257133,
},
["Bandera de batalla: Defensa de falange"] = {
257134,
257135,
257136,
274836,
},
["Bandera de batalla: Presteza de convocación"] = {
257137,
257138,
257139,
},
["REUSE ME (DNT)"] = {
257140,
282541,
282721,
283036,
283037,
283096,
290660,
},
["Pet - Hot Air Balloon (DNT)"] = {
257141,
},
["El mojo"] = {
257142,
},
["Sujeción térrea"] = {
257143,
275821,
387657,
},
["Disparo flamígero"] = {
257144,
},
["Recolección de cuero"] = {
257146,
257147,
257148,
},
["Recolección de escamas"] = {
257149,
257150,
257151,
},
["Recolección de huesos"] = {
257152,
257153,
257154,
},
["Técnica de desuello: recolección de cuero (rango 1)"] = {
257155,
},
["Técnica de desuello: recolección de cuero (rango 2)"] = {
257158,
},
["Técnica de desuello: recolección de cuero (rango 3)"] = {
257159,
},
["Técnica de desuello: recolección de huesos (rango 1)"] = {
257162,
},
["Técnica de desuello: recolección de huesos (rango 2)"] = {
257163,
},
["Técnica de desuello: recolección de huesos (rango 3)"] = {
257164,
},
["Técnica de desuello: recolección de escamas (rango 1)"] = {
257165,
},
["Técnica de desuello: recolección de escamas (rango 2)"] = {
257166,
},
["Técnica de desuello: recolección de escamas (rango 3)"] = {
257167,
},
["Sablazo maldito"] = {
257168,
},
["Tempestad salvaje"] = {
257170,
275775,
},
["Update Phase Shift and Zone Auras and Despawn Summons"] = {
257177,
},
["Montura muerta"] = {
257180,
},
["Invocar guardián leñador"] = {
257194,
257198,
281891,
281892,
},
["Bomba núcleo de lava"] = {
257199,
257201,
257202,
257211,
},
["Disfraz de caballo sucio"] = {
257204,
257205,
},
["Cremación sagrada"] = {
257206,
},
["Invocar a Golly"] = {
257207,
},
["Check if all quests are accepted (DNT)"] = {
257210,
},
["Barra de energía de Khaz'goroth"] = {
257213,
},
["Forjado titánico"] = {
257214,
},
["Forjado por los titanes"] = {
257215,
},
["Espantar"] = {
257217,
279313,
295626,
300956,
1219657,
1262675,
},
["Bolsa"] = {
257219,
},
["Arremetida descendente"] = {
257221,
257222,
257224,
266988,
266989,
},
["Colmillos filosos"] = {
257223,
},
["Garra espinosa"] = {
257225,
264140,
277395,
},
["Zeecha está muerta"] = {
257227,
257245,
},
["Explosión dentada"] = {
257228,
},
["¡Derríbalo!"] = {
257229,
257230,
},
["Llamas en erupción"] = {
257236,
257239,
257485,
381476,
},
["Bola de fuego de Norgannon"] = {
257241,
},
["Descarga de escarcha de Norgannon"] = {
257242,
},
["Misil arcano de Norgannon"] = {
257243,
},
["Talanji sale corriendo"] = {
257248,
257249,
},
["Zarzapiel"] = {
257250,
257251,
},
["Play Chapter 1 Movie (DNT)"] = {
257255,
},
["Invocar leñador"] = {
257259,
257261,
},
["Sable vientorraudo"] = {
257267,
257268,
257269,
257278,
257293,
257454,
413139,
413140,
413143,
413145,
413146,
413147,
413149,
},
["Rugido atroz"] = {
257275,
325549,
1305775,
},
["Marcado como objetivo"] = {
257277,
309312,
},
["Hunter Focus -40%"] = {
257280,
},
["Susurros misteriosos"] = {
257290,
},
["Alimentar papagayo"] = {
257294,
},
["Ira atormentadora"] = {
257296,
},
["Espinamancia"] = {
257297,
272285,
},
["Ascuas coléricas"] = {
257298,
257299,
257300,
},
["Fel Dissolve Out"] = {
257307,
1242968,
},
["Metralla llameante"] = {
257308,
464392,
},
["Aimed Sjot"] = {
257311,
257312,
},
["Bomba de pólvora negra"] = {
257314,
257315,
},
["¡Adelante!"] = {
257316,
460647,
},
["Agarre de Zardrax"] = {
257319,
},
["Los dazar'ai completa"] = {
257323,
},
["Choque violento"] = {
257326,
},
["Esencia despierta"] = {
257327,
},
["Guardián de alma"] = {
257328,
274458,
274459,
},
["Te advirtieron"] = {
257329,
257331,
257335,
262038,
305442,
305443,
},
["Zarpa voltio"] = {
257333,
257337,
267551,
275102,
1217294,
1217295,
1217296,
},
["Ciervo comiendo"] = {
257341,
},
["Golpe intrépido"] = {
257345,
},
["Ráfaga espinosa"] = {
257351,
},
["Basura del alma"] = {
257359,
},
["ninguno"] = {
257368,
},
["Salva de basura del alma"] = {
257385,
},
["Cerrado"] = {
257386,
320051,
320172,
320173,
320457,
320458,
320459,
320460,
320482,
352837,
352884,
355276,
355277,
355278,
376718,
376719,
376720,
376721,
1237384,
1283778,
1303092,
1303301,
1303306,
1303307,
1303311,
1303312,
1303313,
1303314,
1303972,
1308919,
1309193,
1310203,
},
["Estado de mantener arco"] = {
257389,
},
["Área putrefacta"] = {
257390,
257393,
277649,
277650,
},
["Machaque puntiagudo"] = {
257396,
},
["Bálsamo curativo"] = {
257397,
},
["Cólera del gólem"] = {
257400,
257401,
},
["Dado cargado: ¡Todos a cubierta!"] = {
257402,
},
["Desaparecer gancho"] = {
257406,
257439,
},
["Revés brutal"] = {
257412,
257426,
},
["Llamas de propulsores"] = {
257416,
448491,
1219172,
},
["Jabalina espinosa"] = {
257429,
},
["¡Todos a cubierta!"] = {
257435,
278552,
278555,
278568,
1239350,
1239859,
},
["El alcance de los malditos"] = {
257438,
323827,
},
["Sethrak - Protegiendo"] = {
257441,
},
["Venganza de Ateena"] = {
257443,
257445,
},
["Abrazo glauco"] = {
257444,
360995,
361195,
370115,
373514,
396557,
409895,
1242513,
1242514,
},
["La venganza de Yocasta"] = {
257447,
257449,
},
["Engarfiado"] = {
257452,
257459,
321768,
},
["Tótem de fracturación"] = {
257455,
257480,
257481,
258475,
268204,
268206,
},
["Pterrordáctilo liberado"] = {
257456,
},
["Lanzar raspas"] = {
257457,
},
["Dado cargado: Fragata de guerra"] = {
257458,
},
["Restos en llamas"] = {
257460,
347935,
},
["Golpe veloz"] = {
257462,
},
["Sethrak - Listo para el combate, jefe"] = {
257463,
},
["Invocar cría de pterrordáctilo"] = {
257466,
},
["Mirada del alma"] = {
257467,
257468,
257489,
},
["Potenciando Gema clamacielos"] = {
257469,
257486,
257487,
},
["Caparazón incrustado"] = {
257477,
},
["Mordedura incapacitante"] = {
257478,
259880,
384575,
384577,
384579,
},
["Lanzamiento de lanza cargada"] = {
257490,
257492,
257493,
},
["Estela surcamar"] = {
257491,
257494,
},
["Invocar arañuelos"] = {
257498,
339540,
394918,
394920,
},
["Guardián forestal"] = {
257499,
1217474,
1217484,
},
["Rugido grandioso"] = {
257502,
},
["Cosmetic - WASit02 and Fish Breakable"] = {
257507,
280186,
},
["Liberar rak'jani"] = {
257509,
266203,
},
["Subyugación del clamacielos"] = {
257512,
},
["Buscar todas las pilas"] = {
257513,
},
["Huesos sin sosiego"] = {
257515,
},
["Golpe putrefacto"] = {
257518,
257519,
},
["Conejo comiendo"] = {
257529,
},
["Azote divino de Norgannon"] = {
257532,
},
["Cólera de Norgannon"] = {
257533,
},
["Descarga de las sombras de Norgannon"] = {
257534,
},
["Trampa para jabaespines"] = {
257539,
},
["Corte dentado"] = {
257543,
257544,
},
["Cosmetic - Boar Eating"] = {
257545,
},
["Invocar sucesor de Rakjan"] = {
257547,
},
["Aullido letal"] = {
257548,
358635,
},
["Azote rocoso"] = {
257549,
380485,
380487,
380557,
381298,
383460,
383461,
383462,
386352,
386360,
386381,
389284,
389555,
397725,
1228449,
1228462,
1228473,
1229341,
1230365,
1230480,
},
["Client Scene Start"] = {
257550,
264346,
},
["Client Scene Aura Cancel"] = {
257551,
},
["Golpe térreo"] = {
257552,
352671,
420125,
},
["Piedra giratoria"] = {
257553,
},
["[NOT USED] Summon Hatchling (Orange)"] = {
257557,
},
["[NOT USED] Summon Black Hatchling"] = {
257560,
},
["[NOT USED] Summon Hatchling (Brown)"] = {
257562,
},
["Tainted Guardian Idle (DNT)"] = {
257566,
},
["Aura cosmética"] = {
257568,
},
["Muerte de esqueleto"] = {
257569,
257573,
257574,
257576,
},
["Add All Players in 300 yards to Tap List (Dead or Alive)"] = {
257581,
},
["Mirada enfurecida"] = {
257582,
271526,
},
["Escape de Argus"] = {
257586,
},
["La decisión del Triunvirato"] = {
257587,
},
["La visión de Brisaveloz"] = {
257589,
},
["Animación térrea"] = {
257590,
257592,
},
["La bendición de la Corona"] = {
257591,
},
["Invocar terracundo"] = {
257593,
},
["Engendro de terracundo"] = {
257595,
},
["Infusión de azerita"] = {
257596,
257597,
271698,
275806,
275807,
275808,
275812,
275813,
275814,
275817,
275818,
275819,
276102,
276104,
276105,
},
["Pterrordáctilo rescatado"] = {
257599,
},
["Perico peculiar de Perculia"] = {
257603,
},
["Carro de Chaud"] = {
257604,
},
["Invocación de Argus"] = {
257605,
},
["Abandono de Argus"] = {
257606,
},
["Expulsión de caza"] = {
257610,
257611,
257613,
257614,
257643,
},
["Disparos con truco"] = {
257621,
257622,
1220290,
1220309,
1220353,
1220370,
1220375,
1222788,
1225925,
1225935,
1226288,
},
["El médico brujo ha hablado"] = {
257623,
},
["Colisión térrea"] = {
257629,
},
["Sumidero de polvo"] = {
257640,
},
["Marcar invocaciones: Finalizar Bomba va de Rak'jan"] = {
257646,
},
["Gancho feroz"] = {
257647,
},
["Basta de grog"] = {
257648,
257699,
},
["Ira abrasadora"] = {
257649,
257650,
283206,
283207,
283208,
377384,
405091,
406144,
406165,
411738,
411739,
424285,
},
["Humo asfixiante"] = {
257651,
},
["Ira de tierra"] = {
257659,
257660,
257661,
},
["Invocar vehículo de Rak'jan el inquebrantable"] = {
257668,
},
["WAHammer 01 - Frágil"] = {
257669,
257888,
},
["Furia de G'huun"] = {
257670,
},
["Larry Test Heal"] = {
257672,
},
["Engendrar mocos"] = {
257681,
},
["Marcar aparición de moco"] = {
257682,
},
["Máscara tiki"] = {
257685,
277065,
},
["Ver emoción - Temblar- Venrik"] = {
257686,
},
["Emoción - Temblar- Venrik"] = {
257687,
},
["Llamarada tiki"] = {
257689,
257692,
258421,
279247,
279249,
},
["IconA"] = {
257695,
},
["IconB"] = {
257696,
},
["IconC"] = {
257697,
},
["Jarra de grog cáustico abandonada"] = {
257698,
},
["Teletransporte a Atal'Dazar"] = {
257700,
275277,
293667,
},
["Teletransporte a Puerto Libre"] = {
257701,
},
["Páginas de una tesis sobre colmillos de jabalí"] = {
257706,
},
["Salpicadura de grog cáustico"] = {
257708,
},
["8.0 Blacksmithing"] = {
257709,
},
["8.0 Blacksmithing - Teach"] = {
257710,
},
["Sierra para huesos ceremonial"] = {
257715,
},
["Tomo con vínculo rúnico ancestral"] = {
257716,
},
["Hoz destripadora"] = {
257717,
},
["Hoja serrada de los drust"] = {
257718,
},
["Fetiche del ritual"] = {
257719,
},
["Vasija de Akun'Jar"] = {
257720,
},
["Urna de óbito"] = {
257721,
},
["Ídolo de Rezan"] = {
257722,
},
["Caperuza de sumo boticario"] = {
257723,
},
["Máscara de vudú de Bwonsamdi"] = {
257724,
},
["Cruza el velo"] = {
257731,
354841,
},
["Bramido devastador"] = {
257732,
},
["Reserva privada de Raoul"] = {
257734,
},
["Hígado superdotado"] = {
257735,
},
["Borrasca atronadora"] = {
257736,
257737,
},
["Disparo de agarre"] = {
257745,
257746,
261222,
261233,
},
["Cámara S.E.L.F.I.E. prestada"] = {
257750,
262333,
},
["Monolocura"] = {
257756,
257757,
},
["Diplomacia: Amani"] = {
257758,
},
["Vial del mojo salvaje"] = {
257770,
},
["Hombre de mimbre inactivo"] = {
257771,
},
["Paso de plaga"] = {
257774,
257775,
},
["Pincho incapacitante"] = {
257777,
},
["Golpe iracundo"] = {
257778,
257781,
},
["Diplomacia: Furiarena"] = {
257779,
},
["Cada vez más feo"] = {
257780,
},
["Mojo de golpe iracundo"] = {
257782,
},
["Fase personal de Arena de Puerto Libre"] = {
257786,
},
["Viaje en barcaza"] = {
257788,
257789,
},
["Aullido pavoroso"] = {
257791,
422959,
449455,
},
["Disabled Portal Visual"] = {
257792,
},
["Viaje en barcaza, invocar trol"] = {
257794,
},
["Cántico"] = {
257795,
},
["Brebaje vampírico"] = {
257798,
},
["Atavío de surcamar"] = {
257800,
},
["Desaparición de fase personal de Arena de Puerto Libre"] = {
257801,
},
["Mandíbula venenosa"] = {
257804,
257805,
},
["Azshara"] = {
257809,
},
["Preparando barcaza"] = {
257811,
},
["Bajo el mismo estandarte"] = {
257821,
},
["[DNT] Summon Ungo"] = {
257822,
},
["[DNT] Despawn Cauldron + WD"] = {
257824,
},
["[DNT] Summon Cauldron"] = {
257825,
257838,
257844,
},
["Grito motivador"] = {
257827,
273633,
},
["Grasiento"] = {
257829,
257950,
},
["Cuadrilátero de botín - Ronda 1 - Introducción"] = {
257830,
},
["¡Chillido!"] = {
257832,
},
["Worshipper Empower (DNT)"] = {
257836,
},
["[DNT] Summon Iri"] = {
257839,
},
["General Trigger - 132 - Self"] = {
257843,
},
["[DNT] Summon Kor"] = {
257845,
},
["Cuadrilátero de botín - Ronda 2 - Introducción"] = {
257850,
},
["Canalización de bruja"] = {
257853,
262055,
266050,
},
["Fase de barcaza"] = {
257873,
},
["Enfurecer esqueletos"] = {
257874,
},
["¡Ladrón de dulces sucio, podrido y asqueroso!"] = {
257875,
},
["Cuadrilátero de botín - Ronda 4 - Introducción"] = {
257876,
},
["Estocada valiente"] = {
257878,
},
["Rompeaguas"] = {
257882,
257883,
257884,
395167,
395168,
395169,
},
["Charco de salmuera"] = {
257886,
279959,
},
["Invocar grifo de escape"] = {
257897,
},
["Motivación dolorosa"] = {
257899,
},
["Rebote de caparazón"] = {
257900,
257901,
257902,
257904,
257905,
257906,
},
["Hoja aceitada"] = {
257908,
1214712,
},
["Espíritu de madre"] = {
257912,
},
["Destruir efigie"] = {
257913,
1257871,
1257903,
},
["Recoger cerdo"] = {
257915,
257917,
},
["Defensa valiente"] = {
257916,
},
["Urna de las voces"] = {
257918,
277739,
277740,
},
["Antorcha vil"] = {
257920,
257921,
},
["Breakable WAScrubbing 01"] = {
257925,
314020,
},
["Miedo de Sargeras"] = {
257931,
258739,
},
["Harlan - Dados - Jefe - Susurros 01"] = {
257934,
},
["Harlan - Dados - Jefe - Susurros 02"] = {
257935,
},
["El llamado de la matriarca"] = {
257936,
257951,
261467,
261475,
},
["Harlan - Dados - Jefe - Susurros 03"] = {
257937,
},
["Harlan - Dados - Jefe - Susurros 04"] = {
257940,
},
["Emoción de la caza"] = {
257944,
257946,
312365,
1265051,
},
["Efecto fatuo"] = {
257948,
},
["Kill Credit: Voice"] = {
257953,
},
["Kill Credit: Eyes"] = {
257954,
},
["Fel Reaver Hover"] = {
257955,
},
["Máscara tiki (zandalari)"] = {
257957,
258061,
},
["Cadenas de Sargeras"] = {
257961,
},
["Sentencia de Sargeras"] = {
257966,
257987,
258088,
},
["Death Titan Floating in Space Visual"] = {
257967,
},
["Salpicón de sangre"] = {
257975,
257983,
257984,
257985,
257986,
},
["Hidratación"] = {
257982,
294203,
365873,
431683,
1279690,
1280336,
1283404,
},
["Crear tela"] = {
257992,
},
["Crear cuero"] = {
257993,
},
["Crear malla"] = {
257994,
},
["Crear placa"] = {
257995,
},
["Niebla de Zuvembi"] = {
257998,
259060,
},
["Teletranportarse al Portal de la Fuente del Sol"] = {
257999,
},
["Eslabones destrozados"] = {
258000,
},
["Buscar charcos"] = {
258002,
},
["Poza sanguina"] = {
258003,
258004,
294667,
294669,
1301052,
},
["Fury Subsides"] = {
258006,
},
["Módulo apocalíptico"] = {
258007,
258206,
258207,
},
["Audio de elevador"] = {
258008,
},
["Dragado profundo"] = {
258009,
258010,
258011,
},
["Viaje en barcaza, invocar trol esquelético"] = {
258019,
},
["Triturador vil templeluz"] = {
258022,
},
["Rotura de colmena de alabilis"] = {
258023,
},
["Castigo colectivo"] = {
258026,
258027,
258782,
258783,
},
["Doug Test - Undesaturate Aura"] = {
258028,
},
["Zona apocalíptica"] = {
258030,
258034,
258035,
},
["AI Whisper Points 0 @ Target"] = {
258031,
314967,
},
["Energy Fill [DNT]"] = {
258032,
265249,
276280,
},
["Energy Drain [DNT]"] = {
258033,
265250,
274558,
274561,
},
["Pulso apocalíptico"] = {
258037,
258038,
},
["Guadaña letal"] = {
258039,
},
["Controlador de energía de Argus F1"] = {
258041,
},
["Controlador de energía de Argus F2"] = {
258042,
},
["Alma explosiva"] = {
258043,
},
["Controlador de energía de Argus F4"] = {
258044,
},
["Blood Troll Dive (DNT)"] = {
258048,
},
["Viaje en barcaza, invocar jinete de murciélagos"] = {
258049,
},
["Engalanado"] = {
258053,
},
["Remolino de agua salada"] = {
258054,
},
["Marcar agro de anguila"] = {
258056,
},
["Kill Credit: Zul"] = {
258057,
},
["Pezuña Trueno de Altamontaña"] = {
258060,
},
["Fetiche de mojo de Hanzabu"] = {
258062,
},
["Un tributo a la muerte"] = {
258063,
},
["Viaje en barcaza, invocar a Talanji"] = {
258064,
},
["Furia de Talanji"] = {
258066,
},
["Trigger Talanji Death Beam (DNT)"] = {
258067,
},
["Furia apaciguada"] = {
258069,
},
["Mordidas cosquilleantes"] = {
258075,
260016,
},
["Haz de efigie"] = {
258077,
},
["Rugido estremecedor"] = {
258078,
259854,
},
["Dentellada enorme"] = {
258079,
326909,
},
["Cosmetic - Ready Thrown Anim Kit"] = {
258081,
},
["Zarpas gélidas"] = {
258082,
},
["Mythic P1 Cleanup"] = {
258083,
},
["Conversación: Sanado"] = {
258091,
},
["Mojo de fuego"] = {
258092,
},
["Aliento de Vol'jamba"] = {
258094,
},
["Ojos de Vol'jamba"] = {
258097,
258799,
},
["Argus Mythic Transform"] = {
258104,
},
["Ojo de Vol'jamba"] = {
258105,
258106,
258109,
},
["Cápsula vacía"] = {
258122,
},
["Advertencia de detonación"] = {
258123,
},
["Evento de derribo de efigie"] = {
258127,
},
["8FX Fogata (con sonido)"] = {
258131,
},
["Ataque de azotadores"] = {
258132,
},
["Pasos oscuros"] = {
258133,
389424,
391642,
420886,
1286169,
1286173,
},
["Chafarote improvisado"] = {
258134,
},
["Agarre drenador"] = {
258136,
258137,
258140,
},
["Saeta de arena"] = {
258139,
261920,
418605,
418607,
},
["Saeta de agua marina"] = {
258142,
},
["Phase Prereq - Helena's House"] = {
258145,
},
["Mordedura hiriente"] = {
258147,
},
["Explosión salada"] = {
258150,
271046,
},
["Domo acuático"] = {
258153,
},
["¡Taz'dingo!"] = {
258154,
265319,
},
["Tambores bélicos"] = {
258156,
258159,
},
["Pencil In Ear - Gnome - Cosmetic"] = {
258161,
},
["Golpe de ruina"] = {
258162,
},
["Conversación: Carreta lista"] = {
258163,
},
["Sismoarena"] = {
258169,
258170,
258171,
258173,
258174,
},
["Nova de grava"] = {
258175,
258196,
258211,
},
["Blood Troll Missile (DNT)"] = {
258176,
},
["Grit Nova"] = {
258178,
},
["Hendidura doble"] = {
258183,
258184,
265323,
265324,
265332,
265341,
},
["Activar hechizo"] = {
258185,
},
["Rajadura aplastante"] = {
258186,
},
["Fractura terrestre"] = {
258188,
},
["Furia del Fénix"] = {
258189,
258191,
260427,
},
["Sombrero mareaférrea"] = {
258192,
},
["Generic - Demon Creator Full Heal"] = {
258193,
},
["Credit - Cyril White"] = {
258198,
},
["Fragmentación terrestre"] = {
258199,
314524,
314530,
314540,
314546,
336127,
343125,
343131,
343132,
343134,
343137,
374427,
374428,
374429,
397338,
399065,
465828,
1270860,
},
["Púas empaladoras"] = {
258200,
258201,
258204,
277415,
351621,
449038,
449040,
449045,
449047,
449049,
449050,
449051,
449061,
449062,
449064,
449065,
},
["Mina terrestre"] = {
258210,
305083,
},
["Saltar a Hir'eek"] = {
258213,
258217,
259111,
},
["Zala'marTalking - 01"] = {
258214,
},
["Arco energético"] = {
258220,
258226,
1221483,
1221484,
},
["Golpe de mandíbula"] = {
258222,
450718,
},
["Arrojar savia"] = {
258223,
},
["Lanzar mina"] = {
258224,
258305,
472633,
},
["Resguardo de la cima"] = {
258225,
},
["General Trigger 3"] = {
258229,
262886,
275069,
319987,
320792,
1300357,
1300359,
},
["Guante pesado"] = {
258230,
},
["Terreno cargado"] = {
258231,
258234,
368476,
368715,
},
["Dardo de púa somnífera"] = {
258235,
258236,
259226,
261567,
},
["Carga pétrea"] = {
258237,
},
["Zala'mar Talking - 02"] = {
258238,
},
["Digging Through The Past - Deliver Book Credit"] = {
258239,
},
["Breakable WAHammer 01"] = {
258240,
260439,
390427,
},
["¡Por aquí!"] = {
258242,
259592,
265379,
},
["combat test"] = {
258243,
},
["Zala'mar Talking - 03"] = {
258244,
},
["Subyugar al guardián corrupto"] = {
258246,
},
["Posado"] = {
258247,
466036,
},
["AI Cast - Give Weapon: Swords"] = {
258248,
},
["AI Cast - Give Helmet"] = {
258251,
},
["AI Cast - Give Banner"] = {
258253,
},
["Ráfaga de corrupción vil"] = {
258255,
},
["Bombaespín"] = {
258257,
258258,
260148,
260149,
},
["Quest Credit - The Sea Shrine - Investigate"] = {
258263,
},
["Nisha está cerca"] = {
258265,
309504,
},
["Nisha Guardian Spawn - Equipment Check"] = {
258267,
},
["Tiene espadas"] = {
258271,
},
["Calabaza"] = {
258273,
258292,
},
["Pistol Shot - Kul Tiran Axe Spell Visual"] = {
258274,
},
["Tiene bastón"] = {
258275,
},
["Has Scythe"] = {
258276,
},
["Tiene yelmo"] = {
258277,
},
["Repelente de púas viscosas"] = {
258278,
},
["Tiene estandarte"] = {
258279,
},
["Invocar a Tikita"] = {
258280,
274202,
},
["Guardián de Nisha - Casco"] = {
258281,
},
["Mantener invocación - Tikita"] = {
258282,
},
["Marcar bebé raptor - Misión completa"] = {
258283,
},
["Guardián de Nisha - Estandarte"] = {
258284,
},
["Phase Prereq - Tea Party"] = {
258286,
},
["AI Cast - Give Weapon: Staff"] = {
258287,
},
["AI Cast - Give Weapon: Sethrak Scythe"] = {
258289,
},
["Kill Credit (DNT)"] = {
258293,
1288339,
258294,
258307,
264807,
268043,
288122,
288123,
288287,
289210,
289938,
320090,
321013,
321341,
321668,
323023,
324465,
324491,
331681,
332813,
332925,
333328,
334085,
356617,
356768,
356780,
356858,
356882,
356903,
357395,
361456,
363281,
374266,
375409,
376602,
377275,
377424,
377529,
381898,
382011,
386217,
389187,
390559,
390731,
390735,
390739,
390743,
394755,
396389,
396398,
398146,
398429,
398457,
399737,
403837,
406114,
432811,
468759,
1225313,
1225314,
1226358,
1226409,
1226603,
1226701,
1226722,
1226735,
1226771,
1226775,
1226791,
1226912,
1226959,
1226965,
1227070,
1227392,
1227752,
1227765,
1228089,
1228090,
1228112,
1228118,
1228121,
1228122,
1228123,
1228232,
1228275,
1228276,
1228277,
1228309,
1228310,
1228311,
1228312,
1228346,
1228434,
1228730,
1229022,
1229023,
1229025,
1229027,
1229068,
1229069,
1229070,
1229180,
1229182,
1229184,
1229259,
1229350,
1229355,
1229707,
1229738,
1230191,
1230303,
1230337,
1230348,
1230559,
1230614,
1230991,
1231205,
1231302,
1231419,
1231421,
1231422,
1231423,
1231512,
1231562,
1231563,
1231564,
1231565,
1231666,
1231728,
1231781,
1231905,
1231957,
1231958,
1231960,
1231961,
1231963,
1231973,
1231977,
1231998,
1232381,
1232583,
1232594,
1232595,
1232642,
1232805,
1232827,
1232889,
1233063,
1233068,
1233089,
1233161,
1233180,
1233279,
1233510,
1233658,
1233810,
1233811,
1233812,
1233889,
1233914,
1233961,
1234007,
1234008,
1234081,
1234198,
1234203,
1234711,
1235084,
1235085,
1235086,
1235087,
1235304,
1235697,
1235699,
1235700,
1235702,
1235800,
1235980,
1235981,
1235982,
1235983,
1235991,
1237005,
1237229,
1237243,
1237248,
1237249,
1237250,
1237296,
1237705,
1237733,
1237820,
1237841,
1237946,
1238003,
1238011,
1238148,
1238357,
1238448,
1238464,
1238690,
1238864,
1238992,
1238993,
1239055,
1239056,
1239060,
1239061,
1239064,
1239102,
1239104,
1239105,
1239165,
1239453,
1239561,
1239566,
1239624,
1239636,
1239637,
1239687,
1239690,
1239692,
1239695,
1239698,
1239808,
1240007,
1240230,
1240572,
1240825,
1241055,
1241062,
1241063,
1241071,
1241072,
1241074,
1241081,
1241258,
1241608,
1242360,
1242511,
1242516,
1242538,
1242748,
1243098,
1243099,
1243100,
1243101,
1243269,
1243645,
1243754,
1243869,
1243907,
1243954,
1244044,
1244488,
1244522,
1244938,
1245106,
1245107,
1245108,
1245109,
1245172,
1245185,
1245374,
1245451,
1245488,
1245491,
1245494,
1245512,
1245718,
1245737,
1245738,
1245739,
1245740,
1245799,
1245800,
1245801,
1245804,
1245805,
1245806,
1245807,
1245808,
1245809,
1245810,
1245811,
1245812,
1245813,
1245814,
1245815,
1245816,
1245817,
1245818,
1245819,
1245820,
1245821,
1245822,
1246063,
1246064,
1246339,
1246356,
1246533,
1246534,
1246535,
1246547,
1246624,
1246658,
1246872,
1246994,
1246995,
1246996,
1247023,
1247024,
1247277,
1247541,
1247543,
1247567,
1247680,
1248017,
1248632,
1248767,
1248779,
1248838,
1249532,
1249904,
1250022,
1250474,
1250488,
1250641,
1250643,
1250645,
1250647,
1250863,
1250946,
1251076,
1251078,
1251404,
1251648,
1251810,
1251994,
1252014,
1252015,
1252536,
1252537,
1252562,
1252563,
1252568,
1252569,
1252571,
1252573,
1252583,
1252792,
1253077,
1253955,
1253956,
1254001,
1254003,
1254005,
1254006,
1254009,
1254011,
1254012,
1254014,
1254027,
1254028,
1254029,
1254031,
1254033,
1254267,
1254862,
1254866,
1254868,
1255181,
1255458,
1255561,
1256084,
1256088,
1256094,
1256114,
1256297,
1256377,
1256513,
1256514,
1256515,
1256633,
1256634,
1256662,
1256663,
1256668,
1256670,
1256721,
1257277,
1257331,
1257568,
1257787,
1257805,
1257881,
1257899,
1258000,
1258002,
1258029,
1258059,
1258094,
1258111,
1258187,
1258249,
1258250,
1258259,
1258262,
1258387,
1258388,
1258390,
1258399,
1258477,
1258628,
1258779,
1258785,
1258791,
1258793,
1258795,
1258796,
1258855,
1258943,
1258982,
1258985,
1258999,
1259267,
1259268,
1259269,
1259385,
1259401,
1259414,
1259435,
1259473,
1259506,
1259759,
1260002,
1260014,
1260053,
1260065,
1260240,
1260391,
1260392,
1260433,
1260437,
1260438,
1260468,
1260721,
1260802,
1261054,
1261277,
1261580,
1261581,
1261646,
1261955,
1261964,
1262153,
1262259,
1262874,
1263312,
1263402,
1263418,
1263437,
1263503,
1263596,
1263609,
1264667,
1264672,
1264793,
1264907,
1265373,
1265410,
1266092,
1266114,
1266463,
1266477,
1266550,
1266552,
1266629,
1266812,
1266824,
1266990,
1268719,
1268777,
1268778,
1268779,
1268780,
1269003,
1269296,
1270183,
1270434,
1270785,
1270861,
1270971,
1271200,
1271219,
1271330,
1271345,
1271403,
1271404,
1271591,
1271845,
1272066,
1272303,
1272313,
1272619,
1272654,
1272656,
1272657,
1272659,
1272836,
1272861,
1272954,
1272964,
1273304,
1276194,
1276245,
1276251,
1276254,
1276255,
1277023,
1277435,
1277791,
1277792,
1277850,
1277977,
1278085,
1278120,
1278804,
1278900,
1279061,
1279135,
1279727,
1279733,
1279735,
1279787,
1280100,
1280635,
1281436,
1281898,
1282627,
1282657,
1282867,
1282949,
1283050,
1283784,
1284953,
1284985,
1285011,
1285047,
1285426,
1285654,
1285672,
1285674,
1285679,
1285721,
1285797,
1285806,
1285852,
1285953,
1285959,
1285960,
1285963,
1285967,
1286063,
1286067,
1286101,
1286116,
1286117,
1286157,
1286162,
1286163,
1286230,
1286256,
1286296,
1286300,
1286311,
1286346,
1286376,
1286379,
1286380,
1286382,
1286393,
1286418,
1286494,
1286507,
1286508,
1286548,
1286552,
1286558,
1286575,
1286659,
1286673,
1286692,
1286710,
1286910,
1286975,
1286977,
1287033,
1287039,
1287089,
1287103,
1287307,
1287309,
1287310,
1287341,
1287356,
1287394,
1287417,
1287418,
1287419,
1287699,
1287744,
1287748,
1287777,
1288644,
1288645,
1288650,
1288663,
1289301,
1290164,
1290455,
1290483,
1290484,
1290487,
1290948,
1290951,
1291264,
1291325,
1291422,
1291479,
1291586,
1291666,
1292284,
1292346,
1292462,
1292491,
1293283,
1293621,
1293785,
1293935,
1294045,
1294075,
1294421,
1294538,
1294758,
1295054,
1295375,
1295376,
1295733,
1297669,
1298114,
1298702,
1298703,
1298704,
1298705,
1298706,
1298708,
1298709,
1298710,
1298711,
1298712,
1299978,
1300060,
1300179,
1300182,
1300183,
1300184,
1300203,
1300315,
1300319,
1300368,
1300370,
1300632,
1300688,
1300693,
1300731,
1300758,
1300832,
1300887,
1301985,
1302386,
1303212,
1307879,
1308088,
1308098,
1308099,
1308120,
1310364,
1310368,
1310370,
1313550,
1314944,
1316979,
1316980,
1317220,
1318904,
1318906,
1320859,
1320958,
1320968,
1320988,
1327717,
1288831,
1291625,
1291626,
1291627,
1291628,
1293453,
1293625,
1301251,
1301262,
1301305,
1301321,
1301409,
1301419,
1301542,
1301545,
1301569,
1302021,
1302050,
1302164,
1302168,
1302240,
1308934,
1309753,
1310202,
},
["¡LA CARA NO!"] = {
258295,
258296,
259375,
272143,
},
["Llamar halieto"] = {
258299,
},
["A que no me atrapas"] = {
258301,
258330,
258331,
258332,
},
["Desaparecer a Tika"] = {
258302,
},
["Direcciones de Natal'hakata"] = {
258308,
},
["Bwonsamdi Final Convo (DNT)"] = {
258311,
},
["Invocar a Salton"] = {
258312,
},
["Esposa"] = {
258313,
},
["Kill Credit Loti"] = {
258314,
},
["Teletransporte a gesta"] = {
258315,
304327,
},
["Sujetar brazo"] = {
258316,
},
["Escudo antidisturbios"] = {
258317,
},
["Opened Bwonsamdi's Gate (DNT)"] = {
258319,
313730,
},
["Sujetar pierna"] = {
258320,
},
["Cuchilla sucia"] = {
258321,
},
["Quest Credit - Jewel of the Tides - Talk to Salton"] = {
258322,
},
["Sea Shrine - Glow Effect"] = {
258325,
},
["Vapores iracundos"] = {
258329,
},
["Llavero de Puerto Libre"] = {
258333,
},
["Abandonar - Quitar misiones de seguimiento"] = {
258335,
},
["Barril desorientador"] = {
258337,
258338,
258874,
258875,
258878,
},
["Bola de nieve gélida"] = {
258342,
},
["Aparición de gorila durmiendo"] = {
258343,
},
["Event - Witch Trial Started"] = {
258345,
},
["Teletransportarse a ubicación de escena final"] = {
258348,
},
["Desaparición por teletransporte"] = {
258351,
346825,
},
["Conversación de fin de lucha"] = {
258353,
},
["Despawn Tortollan Summons"] = {
258358,
},
["Montón de chatarra"] = {
258365,
},
["Cosmetic Blood Horror"] = {
258367,
258368,
},
["Death Titan Test"] = {
258369,
},
["Agarre del Asolador"] = {
258373,
258375,
},
["Trick Shots Aimed Shot Targeting"] = {
258374,
},
["Trick Shots Rapid Fire Targeting"] = {
258376,
},
["Quest Credit - The Violet Shrine - Investigate"] = {
258377,
},
["Rakera detectado"] = {
258380,
},
["Conversación: Rakera detectado"] = {
258382,
},
["_JKL - Live Update Test 01"] = {
258385,
},
["Defensas templadas"] = {
258387,
},
["Estado de fotógrafo"] = {
258389,
258395,
258396,
},
["Capataz del molino"] = {
258391,
},
["Restos de armadura"] = {
258393,
258397,
261713,
},
["Kill Credit - Armor Scraps - Normal"] = {
258394,
},
["Viaje en barcaza, invocar T-Rex"] = {
258400,
},
["Tromba de sangre"] = {
258401,
258405,
323064,
323067,
323068,
323108,
323111,
323118,
323156,
323485,
},
["Aura de hombre de mimbre"] = {
258402,
},
["_JKL - SQL - Difficulty"] = {
258407,
},
["Forjamiento titánico"] = {
258408,
258419,
258420,
258422,
258423,
258424,
258425,
258431,
258432,
258433,
258434,
258435,
258436,
},
["Cortar leña"] = {
258409,
},
["General Trigger 4"] = {
258414,
321878,
},
["Llave de primordio"] = {
258417,
},
["Invocar murciélago de los trol de sangre"] = {
258426,
},
["Crear madera"] = {
258427,
},
["Conexión de arcoíris"] = {
258428,
},
["Trigger Talanji Take a Breather (DNT)"] = {
258438,
},
["Viaje en barcaza, invocar a Bruja sangrienta Cazex"] = {
258439,
},
["Invocar a T-Rex definitivo"] = {
258440,
258460,
},
["Trigger Talanji Trigger Finale (DNT)"] = {
258443,
},
["Soporte de misión"] = {
258444,
258445,
399651,
},
["Kill Credit - Armor Scraps - Knights"] = {
258446,
},
["Kill Credit - Armor Scraps - Riflemen"] = {
258447,
},
["Kill Credit - Armor Scraps - Harthan Lightblade"] = {
258448,
},
["Kill Credit - Armor Scraps - Delen Brightwood"] = {
258449,
},
["Cancelar aura de exclusión de fase de escolta"] = {
258450,
},
["Dile a Joan que empiece a escoltar"] = {
258451,
},
["Petrificado recientemente"] = {
258453,
},
["Producción de tropas"] = {
258456,
},
["Despawn Blood Troll Ambusher Summons"] = {
258457,
},
["Despawn All Riverboat Summons"] = {
258458,
},
["Actualizar cambio de fase - Demora de 25 s"] = {
258459,
},
["Quest Credit - The Storm Shrine - Investigate"] = {
258461,
},
["Akunda liberada"] = {
258462,
},
["Cola para cronoviaje: Ulduar"] = {
258464,
},
["Extremidad desmembrada"] = {
258465,
258466,
},
["Isla"] = {
258467,
},
["Recuerdo"] = {
258470,
258471,
279486,
315116,
335957,
335967,
336285,
340425,
340429,
360819,
365972,
369285,
369483,
457305,
457321,
457876,
1255183,
1255184,
1304189,
},
["Conversación: Rakera recuerda"] = {
258476,
},
["Los Baldíos del Norte"] = {
258477,
},
["Vallefresno"] = {
258479,
258553,
},
["Subyugar elementos"] = {
258480,
},
["Sierra Espolón"] = {
258481,
258555,
},
["Los Baldíos del Sur"] = {
258482,
258557,
},
["Desolace"] = {
258483,
258558,
},
["Las Mil Agujas"] = {
258484,
258559,
},
["Feralas"] = {
258485,
258560,
},
["Marjal Revolcafango"] = {
258486,
258561,
},
["Tanaris"] = {
258487,
258562,
},
["Frondavil"] = {
258488,
258563,
1288386,
},
["Cuna del Invierno"] = {
258489,
258564,
},
["Cráter de Un'Goro"] = {
258490,
258565,
},
["Silithus"] = {
258491,
258566,
},
["Bosque de Argénteos"] = {
258492,
},
["Tierras Fantasma"] = {
258493,
},
["Laderas de Trabalomas"] = {
258495,
},
["Tierras Altas de Arathi"] = {
258497,
258567,
},
["Norte de la Vega de Tuercespina"] = {
258498,
258568,
},
["Tierras del Interior"] = {
258499,
258569,
},
["Cabo de Tuercespina"] = {
258500,
258570,
},
["Tierras de la Peste del Oeste"] = {
258501,
258571,
},
["Pantano de las Penas"] = {
258502,
258572,
},
["Tierras Inhóspitas"] = {
258503,
258573,
},
["La Garganta de Fuego"] = {
258504,
258574,
},
["Las Tierras Devastadas"] = {
258505,
258575,
},
["Las Estepas Ardientes"] = {
258508,
258576,
},
["Tierras de la Peste del Este"] = {
258509,
258577,
},
["Península del Fuego Infernal"] = {
258510,
258578,
},
["Marisma de Zangar"] = {
258511,
258579,
},
["Bosque de Terokkar"] = {
258512,
258580,
},
["Nagrand"] = {
258513,
258541,
258581,
258608,
455237,
},
["Montañas Filospada"] = {
258514,
258582,
},
["Valle Sombraluna"] = {
258516,
258584,
258604,
455234,
},
["Cementerio de Dragones"] = {
258519,
258587,
},
["Colinas Pardas"] = {
258520,
258588,
455238,
},
["Zul'Drak"] = {
258521,
258589,
},
["Monte Hyjal"] = {
258526,
258593,
455229,
},
["Vashj'ir"] = {
258527,
258594,
},
["Infralar"] = {
258528,
258595,
},
["Uldum"] = {
258529,
258596,
455232,
},
["Tierras Altas Crepusculares"] = {
258530,
258597,
300078,
300079,
455233,
1219112,
},
["Bosque de Jade"] = {
258531,
258598,
450734,
},
["Valle de los Cuatro Vientos"] = {
258532,
258599,
455553,
},
["Espesura Krasarang"] = {
258533,
258600,
},
["Cima Kun-Lai"] = {
258534,
258601,
451776,
},
["Estepas de Tong Long"] = {
258535,
258602,
},
["Desierto del Pavor"] = {
258536,
258603,
},
["Cresta Pirofrío"] = {
258537,
},
["Gorgrond"] = {
258538,
258605,
455236,
},
["Talador"] = {
258539,
258606,
},
["Pináculos de Arak"] = {
258540,
258607,
},
["Explosión necrótica"] = {
258543,
315907,
},
["Exit Barge Phase (DNT)"] = {
258545,
258547,
},
["Conversación: Plan de Jakra'zet"] = {
258546,
},
["Costa Oscura"] = {
258548,
285803,
285804,
285805,
288172,
288174,
290266,
290268,
},
["Páramos de Poniente"] = {
258549,
},
["Loch Modan"] = {
258550,
},
["Isla Bruma de Sangre"] = {
258551,
},
["Montañas Crestagrana"] = {
258552,
},
["Bosque del Ocaso"] = {
258554,
1263003,
},
["Los Humedales"] = {
258556,
},
["Campana de los conscriptos"] = {
258609,
},
["Prospectando"] = {
258610,
},
["Colocado - Crédito de muerte"] = {
258613,
},
["Canalización mágica"] = {
258616,
},
["Quest Credit - Shrine of the Sands - Investigate"] = {
258619,
},
["Quest Credit - The Shrine of Nature - Investigate"] = {
258620,
},
["Quest Credit - The Crimson Shrine - Investigate"] = {
258621,
},
["Sismo resonante"] = {
258622,
258628,
471894,
1213143,
},
["Conversación de inicio de prisionero"] = {
258623,
},
["Conversación de cierre de prisionero"] = {
258624,
},
["Réplica resonante"] = {
258627,
},
["Puliendo"] = {
258630,
},
["Invocar arcoíris"] = {
258635,
},
["Baile glacial"] = {
258636,
258637,
},
["Mareaqua imbuida"] = {
258638,
},
["Trampa de cloaca"] = {
258639,
},
["Quest Credit - Not All That Glitters - First Objective"] = {
258641,
},
["Sobrecarga de retroalimentación"] = {
258643,
},
["Supersanación"] = {
258644,
},
["Rubellite - Swim Speed Bonus +5% (DNT)"] = {
258645,
},
["Liberar saurolisco"] = {
258655,
},
["Sarah's Second Spell Test"] = {
258658,
},
["Fire Channel Test"] = {
258659,
},
["Anillo para escalar"] = {
258668,
258669,
259768,
},
["Cosmetic Red Gem - Aura"] = {
258671,
},
["Cosmetic Green Gem - Aura"] = {
258679,
},
["REUSEME"] = {
258680,
259249,
259534,
372720,
372752,
372867,
372889,
},
["Cosmetic Blue Gem - Aura"] = {
258682,
},
["Jeremy's Test Spell"] = {
258688,
258813,
},
["Retorcimiento espiritual"] = {
258689,
259075,
259228,
},
["Troceando carne"] = {
258691,
},
["Backup Credit - Find Edwin"] = {
258692,
},
["Backup Credit - Save  Edwin"] = {
258693,
},
["Restablecer marca"] = {
258694,
258708,
259789,
261929,
},
["Hielo vigorizante"] = {
258697,
},
["Area Death (Non-Players)"] = {
258702,
},
["Oro corrupto"] = {
258703,
258709,
277072,
},
["_JKL - SQL - Chain Cast 03a"] = {
258704,
},
["_JKL - SQL - Chain Cast 03b"] = {
258705,
},
["_JKL - SQL - Chain Cast 02"] = {
258706,
},
["_JKL - SQL - Chain Cast 01"] = {
258707,
},
["Backup Credit - Save  Edwin, Again"] = {
258710,
},
["Flujo espiritual"] = {
258712,
},
["Descarga acuosa"] = {
258713,
},
["Cleanup"] = {
258715,
262271,
279923,
280638,
},
["Rescata a Uñitas."] = {
258717,
},
["¡Arañado!"] = {
258718,
},
["Joya gigante - Cosmética"] = {
258720,
},
["Fetiche de cerdo colgante"] = {
258721,
},
["Charco grotesco"] = {
258723,
},
["Producción de vehículos"] = {
258728,
},
["Filtro de fondo"] = {
258730,
},
["Poder de Sargeras"] = {
258731,
},
["Silbato militar"] = {
258737,
261734,
},
["Vendado"] = {
258742,
1246980,
},
["Embestida de relámpagos"] = {
258746,
},
["Filtro de Tierras de Fuego"] = {
258749,
},
["Filtro de Agonía de Escarcha"] = {
258750,
258818,
},
["Filtro de los Sha"] = {
258751,
258819,
},
["Filtro crepuscular"] = {
258752,
258815,
},
["ListoSinArma"] = {
258753,
},
["Choque de hombros"] = {
258756,
},
["Lanzar remo"] = {
258757,
},
["Green Jewel - Bunny - Cosmetic"] = {
258759,
},
["Blue Jewel - Bunny - Cosmetic"] = {
258760,
},
["Cosmetic - Ground Smoke Blue (50% scale)"] = {
258761,
},
["Red Jewel - Bunny - Cosmetic"] = {
258762,
},
["Invocar a Baine"] = {
258763,
258764,
285361,
},
["Joya de bóveda - Haz azul"] = {
258765,
},
["Joya de bóveda - Haz verde"] = {
258766,
},
["Joya de bóveda - Haz rojo"] = {
258767,
},
["Latigazo desintegrador"] = {
258768,
},
["Esmeralda destrozada"] = {
258774,
},
["Zafiro destrozado"] = {
258775,
},
["Tromba marina"] = {
258777,
258778,
258779,
},
["Primeros 3 santuarios completos - JR - Samuel"] = {
258784,
},
["Impacto de palomitas de maíz"] = {
258786,
},
["Traje de leñador"] = {
258788,
259335,
259337,
259338,
},
["Invocar a Taelia"] = {
258789,
268414,
268418,
269760,
271253,
272200,
363882,
363883,
363889,
363892,
},
["Invocar a Pike"] = {
258790,
264664,
264784,
283298,
},
["Legion Launch Patch Quest Launch"] = {
258792,
265316,
},
["Cosmetic - Reading Book, Standing"] = {
258793,
273259,
389531,
393603,
397765,
},
["Bloque de hielo regenerativo"] = {
258794,
},
["Candilérnaga"] = {
258796,
258797,
},
["Boceto: Focalización de Mazagema"] = {
258800,
},
["Ectoimpacto"] = {
258802,
},
["Filtro de Argus"] = {
258803,
258811,
258817,
},
["Niebla vudú"] = {
258806,
},
["Caldera burbujeante"] = {
258807,
},
["¡Tú la tienes!"] = {
258812,
},
["Da'jul's Fire Stance (DNT)"] = {
258816,
},
["Filtro de las Tierras de Fuego"] = {
258820,
},
["Testing Testing 123"] = {
258821,
},
["Bajar del barco"] = {
258828,
259019,
},
["Filo de la aniquilación"] = {
258832,
258833,
258834,
258835,
328878,
328880,
328899,
328971,
329613,
},
["Alma desgarrada"] = {
258836,
258837,
258839,
258939,
260899,
351229,
351230,
351231,
351232,
352066,
365445,
1252857,
1259708,
1259713,
},
["Guadaña desgarradora de almas"] = {
258838,
},
["Cosmetic Dead Drowned (DNT)"] = {
258840,
434531,
},
["Cosmetic Blood Melt Away (DNT)"] = {
258842,
},
["GENERIC - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
258843,
290609,
397462,
409843,
411364,
430251,
430944,
452761,
453579,
454480,
1236771,
1238692,
1245559,
1245893,
1261541,
1269821,
1288320,
1288340,
1291833,
1317512,
},
["Caldero en ruinas"] = {
258844,
},
["Sable de maná natonocturno"] = {
258845,
},
["Set Threat -1 [DNT]"] = {
258847,
263146,
},
["Dummy Ping"] = {
258849,
263451,
},
["Escafandra vieja"] = {
258852,
},
["Limpiar fantasmas"] = {
258853,
},
["Quest Credit - The Missing Chapter - Search for Clues"] = {
258856,
},
["Destrucción de esencia"] = {
258860,
320338,
408268,
1245759,
},
["Crear traducción"] = {
258861,
},
["Buscar ensamblaje destrozado"] = {
258862,
},
["Intervención del profeta"] = {
258870,
},
["Sentarse y hablar"] = {
258872,
},
["El gorila del jefe"] = {
258880,
258884,
},
["Rastro de ruinas"] = {
258881,
258883,
},
["De luto"] = {
258882,
},
["Colmillo de Gahz'rilla"] = {
258885,
},
["Ciclo de odio"] = {
258887,
1214887,
1214890,
},
["Mordisco de Serra'kis"] = {
258896,
},
["Bala perforadora"] = {
258901,
},
["Plataforma de amplificación de POD-R"] = {
258902,
258910,
},
["Huevito"] = {
258904,
},
["Ups."] = {
258909,
},
["Llamas interiores"] = {
258935,
258938,
329422,
329423,
},
["Invocar a la teniente Alborada"] = {
258940,
263740,
},
["Mantener invocaciones"] = {
258941,
263741,
263759,
263768,
274729,
275696,
283608,
298086,
305503,
305958,
325456,
343589,
1286170,
1286185,
1286422,
1286424,
1287926,
1287939,
},
["La mano de Antu'sul"] = {
258942,
258943,
},
["Kill Credit: Entranced Soldiers rescued"] = {
258944,
},
["Flema ponzoñosa"] = {
258945,
270479,
272699,
277201,
377335,
438618,
1249712,
1250640,
1268707,
1268804,
1300393,
},
["First 3 Shrines Complete - Seshuli RP (DNT)"] = {
258947,
},
["En trance"] = {
258951,
267825,
471086,
1214598,
1253318,
},
["Interacción de máscara 1"] = {
258952,
258961,
},
["Interacción de máscara 2"] = {
258953,
258962,
},
["Talwar Aguaoscura"] = {
258954,
},
["Interacción de máscara 3"] = {
258955,
258963,
},
["Invocar al hermano Pike"] = {
258958,
269633,
272446,
},
["Abandonar marca"] = {
258959,
},
["Cosmetic State Effects"] = {
258964,
},
["(TEST) Legion Blacksmithing"] = {
258965,
},
["(TEST) Legion Blacksmith"] = {
258966,
},
["Cuchilla de glotón"] = {
258969,
},
["Catalizador de azerita"] = {
258971,
258973,
258983,
259022,
259023,
259327,
259533,
259787,
270028,
270037,
270042,
270065,
270067,
},
["Víbora hiriente"] = {
258972,
},
["JKL - Missile Test"] = {
258975,
},
["Picador diabólico"] = {
258976,
},
["Hoja cruel"] = {
258978,
},
["Hoja mácula Sangre Maldita"] = {
258981,
},
["Comisión especial"] = {
258982,
258997,
259025,
259058,
259067,
259077,
259078,
259079,
259080,
259081,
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
["Portal roto - Acercamiento - Jefe - Susurro"] = {
259021,
},
["Marcar a Pike"] = {
259024,
},
["Cancel Avatar of Aggramar"] = {
259033,
},
["Cosmetic - Osprey in Mouth"] = {
259034,
},
["Pasar cubo de agua"] = {
259036,
},
["Agarrarse"] = {
259037,
},
["Visual: Agarrarse"] = {
259039,
},
["Invocar cadáver"] = {
259040,
347053,
356282,
},
["Colocar tótem vudú de Jangalar"] = {
259041,
},
["Enseñar taxinodo: K3, las Cumbres Tormentosas"] = {
259042,
},
["Salva de ascuas"] = {
259043,
},
["Repique desolado"] = {
259044,
259575,
270149,
270297,
270298,
270299,
277747,
278062,
279222,
279223,
},
["Llegada a las puertas"] = {
259045,
},
["Cargar cajón (Trol macho)"] = {
259046,
259050,
},
["Tiene alma"] = {
259048,
277758,
277762,
284212,
325662,
340489,
},
["Afilar arma (Trol macho)"] = {
259051,
},
["Water Dissolve Out"] = {
259053,
1291651,
},
["Impacto de agua"] = {
259054,
278761,
451052,
},
["Transportar cañón"] = {
259056,
},
["Tomando"] = {
259057,
267328,
329193,
361728,
361814,
361821,
361827,
420810,
},
["Eliminando"] = {
259059,
306360,
417934,
432925,
434634,
453348,
464275,
1253508,
},
["Forward Thrust"] = {
259065,
},
["Bonus Roll 3.0"] = {
259072,
},
["Invocar Obrero del batallón"] = {
259073,
},
["Tomar cañón"] = {
259076,
},
["Encendiéndose..."] = {
259082,
275677,
},
["Leñador"] = {
259083,
259340,
1233533,
1233534,
1233636,
1266232,
},
["Reap Soul"] = {
259088,
},
["PNJ de frente de batalla"] = {
259089,
277207,
277209,
277210,
277211,
277214,
},
["Final de Zuldazar"] = {
259090,
},
["Zuldazar Finale - Final Stage"] = {
259091,
},
["Kill Credit: Evidence collected"] = {
259093,
},
["Teletransporte a Lordaeron"] = {
259094,
},
["Establecer salud aleatoria, entre 30% y 50%"] = {
259095,
},
["COSMETIC - Bonfire (DNT)"] = {
259096,
280981,
},
["Elusión difícil"] = {
259099,
259102,
},
["Recuperando a Hexy"] = {
259103,
259107,
259108,
259109,
},
["Bringing Hexy Back"] = {
259112,
259113,
259114,
259115,
},
["Máscara de muerte tiki"] = {
259116,
},
["Conversación: Reacción de Rikal"] = {
259117,
},
["Portal a Tótem del Trueno"] = {
259122,
},
["Corrupción letal"] = {
259123,
},
["Acosando"] = {
259126,
},
["Llama tiki"] = {
259127,
259130,
},
["Heavyweight [DNT]"] = {
259134,
},
["Destrucción de cristal"] = {
259135,
},
["Colocar cañón"] = {
259137,
},
["DEBUG - Get Cursor Loc"] = {
259142,
},
["Crecimiento inverso"] = {
259143,
},
["Encogiéndose..."] = {
259144,
},
["Llamada del abismo"] = {
259148,
264595,
264940,
446079,
446080,
446081,
464931,
},
["Sostiene una bebida"] = {
259149,
},
["Boost 2.0 [DemonHunter|Havoc] - Set CD for Eye Beam for practice"] = {
259153,
},
["Enfureciéndose..."] = {
259154,
},
["Invocar a la teniente Bauer"] = {
259155,
},
["Invocar al especialista Wembley"] = {
259156,
},
["Bauer está cerca"] = {
259157,
},
["Wembley está cerca"] = {
259158,
},
["Invocar aliados"] = {
259159,
},
["Arremetida violenta"] = {
259160,
},
["Velocidad de Gonk"] = {
259161,
},
["Bala fatal"] = {
259162,
},
["Aterrizaje explosivo"] = {
259163,
},
["Listo para remar"] = {
259164,
},
["Misterificado"] = {
259167,
259229,
281670,
},
["Credit - Witch Stuff  Destroyed"] = {
259169,
},
["Credit - Carved Stone Clue One"] = {
259170,
},
["Credit - Carved Stone Clue Two"] = {
259171,
},
["Credit - Carved Stone Clue Three"] = {
259172,
},
["Arpón zeth'jir"] = {
259173,
259276,
259305,
259312,
259314,
259316,
},
["Mesa de construcción"] = {
259175,
},
["Señor de la guerra Zul-ka asesinado"] = {
259177,
},
["Atal'Dazar"] = {
259178,
},
["Reclutamiento"] = {
259179,
275953,
276694,
},
["Boost 2.0 [DemonHunter|Havoc] - Advanced Combat B - Watcher"] = {
259181,
},
["Kill Credit: Urn"] = {
259183,
259211,
},
["Kill Credit: Potion"] = {
259184,
},
["Kill Credit: Gong"] = {
259185,
},
["Kill Credit: Urn 2"] = {
259192,
},
["Kris marino despojado"] = {
259193,
},
["Absorbiendo mojo de fuego"] = {
259194,
},
["Faro del abismo despojado"] = {
259196,
},
["Manto del clamaolas despojado"] = {
259197,
},
["Kill Credit: Kraken slain"] = {
259198,
},
["Todas las almas recuperadas"] = {
259199,
},
["Credit - Carved Stone Clue Four"] = {
259200,
},
["Zancavacío astromaldito"] = {
259202,
1272855,
},
["Manto del clamaolas"] = {
259203,
259475,
},
["Todas las estatuillas destruidas"] = {
259204,
},
["Espíritu áureo"] = {
259205,
},
["Lady Canto Tormenta asesinada"] = {
259206,
},
["Alma recuperada"] = {
259207,
319637,
331146,
},
["Estatuilla destruida"] = {
259208,
},
["Invocar espíritu áureo"] = {
259209,
},
["Constellar Combat Checker"] = {
259210,
},
["Semental del almirantazgo"] = {
259213,
},
["Despawn Summons and Update Phase"] = {
259215,
},
["Vol'Jamba Phasing"] = {
259221,
},
["Montar a Har'leena"] = {
259223,
},
["Set Health 10% (DNT)"] = {
259227,
1261556,
},
["Barrera vudú"] = {
259233,
},
["Fetiche de Jin'Tiki"] = {
259234,
},
["Prisión de piedra rúnica"] = {
259236,
},
["Titan Keeper Malfunction (DNT)"] = {
259237,
},
["Dummy Poof"] = {
259240,
},
["8.0 Carry Barrel New Anim (Upper Body Anim Kit)"] = {
259244,
},
["_JKL - WoS Visual Test"] = {
259245,
},
["Visual de falla del Vacío entrante"] = {
259248,
},
["Credit - Recruit Inducted"] = {
259251,
},
["¡Ding!"] = {
259253,
},
["Credit - Captain Cleardawn"] = {
259256,
},
["Credit - Ensign Mace"] = {
259257,
},
["Credit - Ensign Sterntide"] = {
259258,
},
["Credit - Lieutenant Yorrick"] = {
259259,
},
["Credit - Falconter Notley"] = {
259260,
},
["Flagelo gélido"] = {
259264,
},
["Blood Absorb (DNT)"] = {
259265,
},
["Blood Infuse (DNT)"] = {
259266,
},
["¡Está encendido!"] = {
259267,
259289,
},
["Invocar pterrordáctilo"] = {
259268,
},
["Despejar aura de taxi"] = {
259269,
},
["Golpe lateral"] = {
259272,
259278,
259516,
269751,
269752,
269754,
462037,
462038,
462039,
462041,
1249903,
},
["Abandonar área JR"] = {
259274,
},
["PRINT ALL INCOMING SPELL DAMAGE"] = {
259280,
},
["Advertencia de objetivo de jugador"] = {
259286,
},
["It's Lit!"] = {
259287,
},
["General Trigger 7"] = {
259288,
270111,
270112,
},
["Eyección tardía"] = {
259292,
},
["Mordedura repugnante"] = {
259296,
},
["Credit - Notes Taken"] = {
259297,
},
["Aplastacabeza"] = {
259298,
},
["Puñado de púas"] = {
259300,
},
["Golpe ancho"] = {
259302,
295492,
295493,
316855,
344935,
},
["Haz de falla de Alleria"] = {
259307,
},
["Haz de falla arcana"] = {
259308,
},
["Lanzamiento inverso de Montar cañón de Colina de la Vigilia"] = {
259310,
},
["Montar cañón de Colina de la Vigilia"] = {
259311,
},
["Ira glotona"] = {
259313,
},
["Haz de falla de fuego"] = {
259317,
},
["Poderío abisal"] = {
259318,
},
["Ataques de arpones"] = {
259319,
},
["Actualizar auras de zona"] = {
259321,
305124,
306576,
309742,
309743,
344330,
407339,
},
["Puño gélido"] = {
259323,
},
["Cúmulo de azerita"] = {
259326,
},
["Remolino sangriento"] = {
259328,
},
["Torrente álgido"] = {
259329,
259352,
},
["Zona de arena"] = {
259330,
413329,
413332,
},
["Diseño: Pluma sanguinaria de Lana'thel"] = {
259346,
},
["Samuel se ha dado cuenta"] = {
259347,
},
["Órdenes para Samuel"] = {
259348,
},
["Enviar a Pike a casa"] = {
259351,
},
["Cancelar hermano Pike"] = {
259354,
},
["Credit - Ritual Circle"] = {
259356,
},
["Estandarte de batalla Valiente"] = {
259357,
259360,
},
["Pluma sanguinaria de Lana'thel - Mejora de inventario"] = {
259358,
},
["Despertar a las piedras"] = {
259359,
},
["Marcar raptor bebé - Descubrir el cadáver del jefe"] = {
259371,
},
["Kill Credit - Rescue Tika"] = {
259372,
},
["Teletransporte: Falla de Telogrus"] = {
259377,
},
["Lanzar cabeza de pescado"] = {
259378,
},
["Ataque del comandante"] = {
259380,
},
["Check if part 2 quests have been accepted (DNT)"] = {
259381,
},
["Caparazón afilado"] = {
259382,
303215,
},
["Garras derrotadas de Yogg-Saron"] = {
259384,
282121,
},
["Despertar del maremoto"] = {
259386,
259576,
},
["Furia de mangosta"] = {
259388,
282223,
1252708,
},
["Chakrams"] = {
259391,
259396,
259398,
260420,
267605,
267617,
267666,
},
["Don't See Second Titan Keeper (DNT)"] = {
259392,
},
["Cancel Don't See Second Titan Keeper (DNT)"] = {
259393,
},
["Check if part 2 quests have been completed (DNT)"] = {
259394,
},
["Shu-Zen, el Centinela divino"] = {
259395,
},
["Credit - Cellar Explored"] = {
259401,
},
["Falla espacial - OCULTADOR"] = {
259407,
},
["Banquete magistral"] = {
259409,
259418,
259419,
259420,
},
["Festín abundante del capitán"] = {
259410,
259421,
259422,
259423,
},
["Kul Tiramisú"] = {
259411,
259412,
259413,
},
["Ancas glaseadas con miel"] = {
259414,
259415,
259416,
},
["Tartas de ñipa"] = {
259424,
259425,
259426,
},
["Pescado del pantano con papas"] = {
259427,
259428,
259429,
},
["Siluro grillado"] = {
259430,
259431,
259432,
},
["Lomo condimentado"] = {
259433,
259434,
259435,
},
["Hogaza de loa"] = {
259436,
259437,
259438,
},
["Tarta de marinero"] = {
259439,
259440,
259441,
},
["Mon'Dazi"] = {
259442,
259443,
259444,
},
["Sacudidor especiado"] = {
259445,
259446,
259447,
},
["Cañón titánico"] = {
259461,
259677,
},
["Explosión de T-Rex"] = {
259463,
},
["T-Rex Explode - BONE MISSILE (DNT)"] = {
259464,
},
["T-Rex Explode - Spawn Bones (DNT)"] = {
259466,
},
["Don de Gonk"] = {
259473,
},
["Componente abrasador"] = {
259474,
280497,
},
["Kris marino"] = {
259476,
265333,
265336,
265749,
},
["Faro del abismo"] = {
259477,
264859,
264864,
264868,
265601,
},
["Don de Pa'ku"] = {
259480,
},
["Capitán aliado"] = {
259481,
},
["Disfraz de esencia"] = {
259488,
},
["Chuletas engrasadas"] = {
259494,
259498,
},
["Bomba de fuego salvaje"] = {
259495,
259496,
263182,
265157,
265163,
269747,
282214,
282216,
282217,
282218,
390382,
1253171,
},
["Liberación de esencia"] = {
259497,
},
["Escupitajo tóxico"] = {
259500,
373051,
1250937,
},
["Presentar atavío"] = {
259502,
259515,
274958,
278549,
},
["INSPECCIÓN DE SEGURIDAD"] = {
259506,
},
["Titan Conversation (DNT)"] = {
259508,
},
["Armar cebo"] = {
259509,
},
["Guardián del manantial"] = {
259510,
275263,
},
["Piedracanto"] = {
259513,
260814,
},
["Mostrar piedracanto"] = {
259514,
259518,
},
["Reforzar portal"] = {
259517,
},
["La manada de guerra"] = {
259522,
259567,
259755,
263514,
263518,
},
["Event - Cleardawn Leaves"] = {
259530,
},
["Espíritu de los loa"] = {
259535,
},
["Llegada de teletransportación"] = {
259544,
},
["Ofrendando..."] = {
259546,
},
["Islands"] = {
259547,
},
["Invocar a Gral"] = {
259548,
},
["Silla para pescar de Harold"] = {
259549,
259566,
},
["Puñetazo poderoso"] = {
259551,
},
["Teletransporte: Tierras Fantasma"] = {
259553,
},
["Bloodbound Ledger - Kill Credit"] = {
259555,
},
["Escarbasombras"] = {
259562,
266115,
283105,
301168,
},
["Teleport to outside of Temple (DNT)"] = {
259563,
},
["Client Scene Start (DNT)"] = {
259564,
262199,
262205,
281409,
335769,
},
["Escudo de guardián titánico"] = {
259570,
},
["Blood Troll Army Scene (DNT)"] = {
259571,
},
["Titan Hezrel Ride (STM)"] = {
259577,
},
["Argus Mythic Heal"] = {
259581,
},
["Excremento parabólico"] = {
259582,
},
["Instalación de asedio"] = {
259585,
},
["Fuego salvaje abrasador"] = {
259587,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Aceptado"] = {
259589,
282727,
},
["Cólera de Azshara"] = {
259590,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["¡Atrápalos!"] = {
259593,
},
["Trigger Self and Summons"] = {
259596,
},
["Garfas fulminantes"] = {
259597,
265529,
278397,
465829,
},
["Preparación de los cañones"] = {
259605,
259607,
},
["Apocalipsis sangriento"] = {
259610,
},
["Protección de Hezrel"] = {
259611,
},
["Escrito de sacrificio"] = {
259612,
259624,
259628,
},
["Dilema del prisionero"] = {
259614,
260263,
266463,
266465,
266472,
267601,
},
["Ataque de asedio"] = {
259615,
259619,
264290,
264301,
270875,
270876,
274125,
},
["Warn about Bloody Apocalypse (DNT)"] = {
259617,
},
["Tajo espantoso"] = {
259618,
},
["Podredumbre ilimitada"] = {
259621,
259727,
259830,
259845,
273055,
273056,
277732,
280567,
},
["Deslizamiento en pingüino"] = {
259622,
281133,
},
["Ateena Kill Credit (DNT)"] = {
259629,
},
["Golpe de suerte"] = {
259630,
},
["Anular deslizamiento de pingüino"] = {
259631,
},
["Favor de Rastakhan"] = {
259654,
},
["Falloff (Dest)"] = {
259655,
259656,
},
["Vueloalegre de Piesligeros"] = {
259658,
},
["Falloff (Target)"] = {
259659,
},
["Falloff (Target) Effect"] = {
259660,
},
["Meteor (Aura)"] = {
259661,
259662,
},
["Invocar guardián - Avatar de sacrificio"] = {
259663,
},
["Avatar de sacrificio"] = {
259664,
},
["Contrato de sangre: Sacrificio"] = {
259665,
259666,
},
["Summon Talanji to ride Hezrel (DNT)"] = {
259667,
},
["Detonación de vaina de esporas"] = {
259668,
},
["Lentitud de nieve"] = {
259669,
},
["Soak (Dest)"] = {
259670,
259671,
259672,
259673,
},
["Soak (Dest) Fail"] = {
259674,
},
["Soak (Dest) Effect"] = {
259675,
},
["Soak (Dest) Missile"] = {
259676,
},
["Kite Beam (Highmountain, Triangle)"] = {
259680,
},
["Kite Beam (Highmountain, Eagle)"] = {
259681,
},
["Potenciando..."] = {
259684,
},
["Start Personal Phase (DNT)"] = {
259685,
},
["Carry Crate (Horde) With Kneeling"] = {
259686,
},
["Persecución del yeti"] = {
259687,
},
["Locura mielina"] = {
259688,
},
["Cancelar la persecución del yeti"] = {
259689,
},
["Bendición de Gral"] = {
259690,
262556,
299760,
299761,
299763,
299765,
299775,
299782,
},
["Lanzar fruta"] = {
259698,
305991,
356403,
367111,
367175,
},
["Teletransporte a deslizamiento en pingüino - Inicio"] = {
259699,
},
["Restricción de acceso"] = {
259700,
259701,
259702,
259704,
418218,
},
["Brutosaurio de la caravana"] = {
259705,
},
["Marca de perro"] = {
259713,
},
["Esporas descompuestas"] = {
259714,
273226,
324883,
},
["Salir de un salto"] = {
259715,
},
["Escalofrío de Gral"] = {
259722,
},
["Destruir círculo de vinculación"] = {
259726,
263864,
},
["Arrastrando"] = {
259729,
279678,
356711,
429733,
429969,
443076,
},
["Pergamino de portal al pueblo"] = {
259731,
270819,
278212,
299697,
299699,
302809,
302810,
1263901,
},
["Cosecha purulenta"] = {
259732,
259888,
},
["Resucitar rabioso"] = {
259733,
},
["Salto abrupto"] = {
259734,
259736,
},
["Oídos tapados"] = {
259737,
},
["Zone Aura - Screen Effect - Pen and Ink"] = {
259738,
},
["Garras pétreas"] = {
259739,
343159,
},
["Brincador de marisma verde"] = {
259740,
},
["Cosechadora mielomo"] = {
259741,
},
["Pergamino de la Mano del destino"] = {
259742,
259876,
263714,
},
["Black Slime - Aggro Visual"] = {
259743,
},
["Puerta de la fortaleza"] = {
259745,
},
["Gancho del destino"] = {
259747,
259770,
},
["Black Ink - Aggro Player"] = {
259748,
},
["Transportar armas"] = {
259749,
1258238,
},
["Legado de Lei Shen"] = {
259750,
259753,
},
["Roca del destino"] = {
259752,
},
["Invocar jabaespín aterrado"] = {
259757,
},
["Cuchilla del destino"] = {
259759,
},
["Piedra de afilar"] = {
259761,
448794,
},
["Escena del cliente - Introducción - Instalación"] = {
259762,
},
["Papel del destino"] = {
259764,
259818,
},
["Llamado a la Mano del destino"] = {
259769,
},
["Carga sagrada"] = {
259772,
259773,
361395,
361398,
361402,
361407,
361413,
1229246,
1229247,
},
["Descarga crepitante"] = {
259774,
},
["Detonación inestable"] = {
259776,
259780,
},
["Golpe divino"] = {
259777,
259778,
259782,
},
["Fortuna del destino"] = {
259779,
259781,
},
["Rune 01 - Cosmetic"] = {
259790,
},
["[DNT] Data Analysis"] = {
259791,
259813,
260112,
267615,
},
["Buena fortuna"] = {
259792,
389402,
},
["Mal augurio"] = {
259793,
},
["Restablecimiento del destino"] = {
259794,
},
["Cepillo"] = {
259795,
},
["Buena fortuna (eliminar aura)"] = {
259796,
},
["Mal augurio (eliminar aura)"] = {
259797,
},
["Empapado en miel"] = {
259798,
},
["[DNT] Entered Central Platform"] = {
259799,
},
["Rune 02 - Cosmetic"] = {
259803,
},
["Rune 03 - Cosmetic"] = {
259804,
},
["Rune 04 - Cosmetic"] = {
259805,
},
["Frasco de llamas vulpera"] = {
259806,
259807,
259814,
259949,
259950,
},
["Trigger Hand of Fate to Stop (DNT)"] = {
259808,
},
["Hand of Fate Appear (DNT)"] = {
259809,
},
["Mantener invocación: Humphrey"] = {
259810,
},
["Hand of Fate Vanish (DNT)"] = {
259811,
},
["Conjured Ancient Trample (DNT)"] = {
259815,
},
["Llevando jarra"] = {
259816,
},
["Balista matacielos"] = {
259819,
286399,
},
["Revisando con cuidado"] = {
259820,
260035,
268805,
},
["Sosteniendo jarra"] = {
259822,
},
["Kill Credit - Dirt Pile"] = {
259826,
},
["Ritual Complete - Kill Credit"] = {
259828,
},
["Guja enorme"] = {
259832,
277373,
},
["Anuncio de Pa'ku"] = {
259834,
},
["Conversación de Rezan"] = {
259835,
},
["Runa activada"] = {
259838,
},
["Orbe sangriento"] = {
259839,
},
["Preparando fuego alquímico"] = {
259841,
},
["S.E.L.F.I.E Pose (Blood Elf Male)"] = {
259842,
},
["Teletransporte de regreso a la superficie"] = {
259843,
},
["Flex Pose (Blood Elf Female)"] = {
259844,
},
["Dissipate (DNT)"] = {
259847,
337933,
},
["Baba"] = {
259849,
299326,
304767,
333740,
446308,
},
["Estruendo resonante"] = {
259850,
259858,
265969,
265976,
265978,
265980,
265981,
265982,
265983,
265984,
265985,
317272,
317275,
},
["Quemadura química"] = {
259852,
259853,
259856,
},
["Colmillos"] = {
259855,
},
["Invocar a Lyco"] = {
259860,
},
["Vaina de esporas alcanzada por una habilidad del jefe"] = {
259862,
},
["Pollo crudo"] = {
259863,
259866,
259871,
259881,
259882,
},
["Client Scene - Fade In/Out"] = {
259864,
343478,
},
["Trigger Remove Saltpeter"] = {
259877,
},
["Agregar salpetra"] = {
259878,
},
["Error en la preparación de fuego alquímico"] = {
259879,
},
["Aura de rastreo de minijuego de alquimista de Halcónida"] = {
259884,
},
["Enjambre zumbante"] = {
259885,
259886,
},
["Eliminar pila de aura de rastreo de minijuego de alquimista de Halcónida"] = {
259887,
},
["Head Cosmetic - Idej"] = {
259889,
},
["Instalando núcleo"] = {
259890,
473406,
1216649,
},
["Canalización de fuego"] = {
259891,
288165,
288604,
329612,
338717,
346122,
346252,
346253,
357959,
},
["Fuego rostizador"] = {
259893,
259894,
259896,
259897,
273270,
},
["Gas nocivo"] = {
259898,
304769,
450128,
450131,
450133,
},
["Invocar barredor"] = {
259901,
263033,
},
["Trigger Remove Hearthbloom"] = {
259902,
},
["Pulverizador de salsa"] = {
259903,
259912,
},
["Agregar calídea"] = {
259905,
},
["Barriendo"] = {
259906,
259907,
267220,
273630,
315468,
447506,
1219118,
},
["Invocar a Penny Hardwick"] = {
259908,
},
["Escolta de Penny Hardwick"] = {
259909,
},
["Trigger Remove Sulfur"] = {
259910,
},
["Agregar azufre"] = {
259914,
},
["Agregar savia volátil"] = {
259915,
},
["Trigger Remove Volatile Sap"] = {
259916,
},
["Cancelar aura de barredor"] = {
259917,
},
["Carry Plate (Taco) With Work - Zandalari Female"] = {
259920,
},
["Carry Plate (Pepper) With Work - Zandalari Female"] = {
259922,
},
["Reclutar Peones"] = {
259923,
},
["Cola para la Batalla de Stromgarde"] = {
259925,
275149,
},
["Cancelar escolta de Penny"] = {
259926,
},
["Marcar objetivo de salsa"] = {
259927,
},
["Mezclando"] = {
259929,
279940,
427179,
464885,
464887,
464889,
},
["Forja de Luz"] = {
259930,
},
["Pollo delicioso"] = {
259932,
},
["Órdenes de cetrería"] = {
259934,
},
["Cancelar órdenes de cetrería"] = {
259935,
},
["Invocar pollo delicioso"] = {
259936,
},
["Invocar a Winston"] = {
259937,
},
["Bota de acero"] = {
259939,
},
["Ráfaga propelente"] = {
259940,
260103,
260154,
260669,
270075,
270099,
1217672,
1217674,
1233590,
},
["Lanzar frasco de llamas"] = {
259941,
},
["Void Summons (DNT)"] = {
259951,
263065,
},
["Misil óseo"] = {
259952,
},
["Completamente satisfecho"] = {
259953,
},
["Carry Bottle (Monkey) With Work - Zandalari Female"] = {
259954,
},
["Carry Bottle (Skull) With Work - Zandalari Female"] = {
259955,
},
["Detonación de vaina de esporas GRANDE"] = {
259958,
},
["Agro de Winston"] = {
259961,
},
["Cursed Falcon Area Trigger"] = {
259962,
},
["Atacar a Winston"] = {
259963,
},
["Eyectar halcón"] = {
259967,
},
["Haz de vaina de esporas"] = {
259968,
},
["Validación de crustajezno"] = {
259969,
},
["Urok Fake Devour (DNT)"] = {
259970,
},
["Drum (Goblin Male)"] = {
259972,
},
["Drum (Zandalari Male)"] = {
259974,
},
["Urok Chewing (DNT)"] = {
259976,
},
["¡Sin trampas!"] = {
259977,
},
["Invocaciones de grifos"] = {
259988,
},
["Dreadtick Burst (DNT)"] = {
259989,
259991,
260003,
267941,
},
["Golpe perspicaz"] = {
259990,
},
["Descargas estáticas"] = {
259993,
260015,
},
["Arremetida afilada"] = {
259994,
},
["Vínculo de crustajezno"] = {
259996,
},
["Llamado de la Reina de las Arenas"] = {
260001,
},
["Vinculación literaria"] = {
260002,
260004,
260358,
},
["Tambor (orco hembra)"] = {
260005,
},
["Choque tempestuoso"] = {
260008,
},
["Ofuscar"] = {
260009,
},
["Cosmetic - SitHigh and Drink Breakable (Zandalari Bottle)"] = {
260010,
265886,
},
["Informe de inteligencia de la IV:7"] = {
260012,
},
["Garras de las sombras"] = {
260019,
307545,
310129,
314903,
314904,
315880,
315881,
321249,
337246,
373509,
374273,
},
["Vulnerable to Hungering Souls"] = {
260022,
},
["Trigger Saltpeter Visual"] = {
260027,
},
["Trigger Hearthbloom Visual"] = {
260028,
},
["Trigger Sulfur Visual"] = {
260029,
},
["Trigger Volatile Sap Visual"] = {
260030,
},
["Efecto visual de lanzamiento de calídea"] = {
260038,
},
["Don't See New Corpses - (DNT)"] = {
260041,
},
["Cancel Don't See New Corpses - (DNT)"] = {
260042,
},
["Red ardiente"] = {
260043,
},
["Rugido de rebelión"] = {
260047,
},
["Brush With Death - Begin Scene A"] = {
260049,
},
["Sostener hoja de palmera"] = {
260050,
263286,
},
["Catarata entrópica"] = {
260051,
260056,
},
["Filo vil"] = {
260059,
260063,
260092,
},
["Gas antiespantácaros"] = {
260060,
},
["Dreadtick Bomb (DNT)"] = {
260061,
},
["Sabiduría de los cielos"] = {
260070,
},
["Efecto visual de lanzamiento de azufre"] = {
260071,
},
["Efecto visual de lanzamiento de salpetra"] = {
260076,
},
["Efecto visual de lanzamiento de savia volátil"] = {
260077,
},
["Llamada de crustajezno"] = {
260078,
},
["Dreadtick Bomb Pull (DNT)"] = {
260080,
260081,
},
["Descarga hirviente"] = {
260089,
304821,
449824,
},
["Cursed Crossbowman Area Trigger"] = {
260097,
},
["Desenfreno desgarrador"] = {
260100,
260101,
},
["Balas de cañón cargadas"] = {
260104,
260106,
},
["Activar municiones cercanas"] = {
260105,
},
["Sur'jan Not Geared (DNT)"] = {
260107,
},
["Sur'jan Left Shoulder (DNT)"] = {
260108,
},
["Sur'jan Both Shoulders (DNT)"] = {
260109,
},
["Sur'jan Fully Geared (DNT)"] = {
260110,
},
["Cuaderno manchado con miel"] = {
260114,
},
["Brush With Death - Cancel Scene"] = {
260115,
},
["Brush With Death - Cancel Scene - Targeted"] = {
260116,
},
["Lápiz encantado - Vehículo"] = {
260117,
},
["Brush With Death - Begin Scene C"] = {
260118,
},
["Brush With Death - Slow Speed"] = {
260119,
},
["Introducción a Drustvar"] = {
260120,
260121,
},
["Reino de la muerte - Salir de fase"] = {
260122,
},
["Verificar si las misiones de la parte 3 se han aceptado"] = {
260124,
},
["Gluttonous Honey Slime Credit Pulse"] = {
260125,
260126,
},
["Mead Barrel Credit"] = {
260127,
},
["Advertencia de cueva"] = {
260128,
},
["Perla iridiscente"] = {
260130,
299098,
},
["Aura de hombre colgante"] = {
260133,
},
["Afeitada"] = {
260134,
},
["Pudrición neuronal"] = {
260145,
},
["Perla imperfecta"] = {
260146,
},
["Asedio, mover Alborada a alcalde"] = {
260150,
},
["Sentarse y beber"] = {
260152,
},
["Armado y listo"] = {
260153,
260167,
276149,
289859,
461805,
},
["Check if part 2 quests have all been accepted (DNT)"] = {
260155,
},
["Tell Cleardawn to Make clone then move to Loc B"] = {
260156,
},
["Espacio sagrado"] = {
260157,
},
["Dejar de disparar"] = {
260158,
},
["Corte desenfrenado"] = {
260163,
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
["Caballo de Valiente 2"] = {
260176,
},
["Brush With Death - Rune 01 Credit"] = {
260178,
},
["Brush With Death - Rune 02 Credit"] = {
260179,
},
["Brush With Death - Rune 03 Credit"] = {
260180,
},
["Brush With Death - Begin Scene B"] = {
260181,
},
["Brush With Death - Eject Player"] = {
260187,
},
["Poderío jambani"] = {
260188,
263558,
},
["Configuración: Taladro"] = {
260189,
},
["Configuración: Combate"] = {
260190,
},
["Ardor del Vacío"] = {
260191,
260337,
},
["Brush With Death - Quest Abandon"] = {
260192,
},
["Machaque taladrante"] = {
260193,
260194,
260202,
261657,
270926,
271456,
},
["Loa Dissolve In (DNT)"] = {
260195,
},
["Mordedura del Vacío"] = {
260196,
},
["Destino inevitable"] = {
260197,
},
["Loa Dissolve Out (DNT)"] = {
260198,
},
["Llamado de los loa"] = {
260203,
271985,
271987,
274920,
430682,
},
["Summon Torga (DNT)"] = {
260204,
},
["Mirada de vudú"] = {
260205,
},
["Tell player to summon Torga (DNT)"] = {
260206,
},
["Summon Krag'wa  (DNT)"] = {
260207,
},
["Summon Hir'eek  (DNT)"] = {
260208,
},
["Summon Bwonsamdi  (DNT)"] = {
260209,
},
["Tell player to summon Krag'wa  (DNT)"] = {
260210,
},
["Tell player to summon Hir'eek  (DNT)"] = {
260211,
},
["Tell player to summon Bwonsamdi  (DNT)"] = {
260212,
},
["Vacío persistente"] = {
260215,
424961,
424966,
1270371,
1287810,
1287812,
},
["Invocar a Brug"] = {
260219,
},
["Tácticas de guerrilla"] = {
260221,
264332,
},
["Anuncio"] = {
260225,
260406,
262185,
272862,
424625,
425677,
428014,
429431,
429772,
429796,
431526,
434504,
443836,
446273,
447157,
447239,
447252,
448069,
448072,
453196,
453279,
454706,
454965,
455828,
455862,
459195,
459757,
459918,
460094,
462505,
462506,
1217699,
1217843,
1217846,
1217932,
1219120,
1263664,
1263702,
},
["Mezcla volátil"] = {
260230,
},
["Disparos precisos"] = {
260240,
260242,
270436,
270437,
1257703,
},
["Mordedura de hidra"] = {
260241,
282907,
282908,
},
["Muñeco de entrenamiento - Mascara zandalari 01"] = {
260245,
},
["Buscasangre"] = {
260248,
260249,
},
["Muñeco de entrenamiento - Máscara de elfo de la noche"] = {
260250,
},
["Muñeco de entrenamiento - Máscara de orco"] = {
260251,
},
["Muñeco de entrenamiento - Mascara zandalari 02"] = {
260252,
},
["Muñeco de entrenamiento - Máscara de trol hembra"] = {
260253,
},
["Muñeco de entrenamiento - Máscara de trol macho"] = {
260254,
},
["Ocultándose..."] = {
260255,
260261,
},
["Cosmético arcano"] = {
260259,
},
["Wicker Beast Vignette Start"] = {
260260,
260296,
},
["Discharge"] = {
260262,
},
["Azote trastornado"] = {
260265,
},
["Flagelo del Vacío"] = {
260269,
260270,
260272,
260273,
},
["Locura M.O.J.O."] = {
260277,
},
["Guerra de Campoáureo - Limpieza"] = {
260278,
},
["Ametralladora gatling"] = {
260279,
260280,
266171,
266172,
1214798,
1214809,
1214813,
1225115,
},
["Cosmetic - Sit + Sleep Zzz"] = {
260284,
},
["Punta de la lanza"] = {
260285,
260286,
381653,
381654,
381657,
460852,
471536,
1280140,
},
["Colocando"] = {
260288,
261402,
262067,
265309,
291267,
291322,
291323,
291325,
291326,
295854,
300953,
303511,
311144,
311288,
311305,
311370,
313340,
313348,
315459,
315526,
316479,
317360,
321207,
323329,
323364,
327962,
331617,
331619,
334082,
334681,
334890,
336787,
338347,
343606,
344665,
346001,
350465,
354678,
354680,
354684,
354696,
354697,
354732,
359627,
360360,
361830,
363406,
367299,
369950,
372016,
374799,
374806,
374809,
375636,
388731,
388744,
427038,
430890,
430896,
434709,
436098,
437202,
443692,
443693,
446763,
448390,
448391,
449865,
450354,
450366,
452729,
454543,
455469,
458907,
463307,
464829,
467130,
468204,
471346,
473912,
1215536,
1223535,
1223556,
1225326,
1226916,
1227658,
1227719,
1233238,
1239460,
1239461,
1239635,
1240291,
1241855,
1246550,
1246670,
1246671,
1246672,
1246675,
1254925,
1259723,
1266336,
1266517,
1272674,
1273069,
1273876,
1283705,
1289680,
1292864,
1295820,
1303118,
1310793,
1310984,
},
["Cortadura desgarradora"] = {
260291,
},
["Aluvión de agujas"] = {
260293,
},
["Fuego ardiente"] = {
260294,
260305,
280932,
339644,
391178,
417252,
457552,
1304362,
},
["Boleadora ártica"] = {
260297,
390231,
390232,
},
["Tejido de alma"] = {
260300,
260301,
260302,
1297633,
1303916,
1309624,
},
["Maestro Tirador"] = {
260309,
269576,
},
["Prueba de entrenamiento de hechizo"] = {
260314,
},
["Cañón alfa"] = {
260318,
260323,
1214799,
1214819,
1216794,
1216795,
},
["Wicker Beast Vignette Reset"] = {
260319,
},
["Druida guerrera Loti"] = {
260328,
262083,
},
["Marca de la manada de guerra"] = {
260329,
262084,
},
["Aves de presa"] = {
260331,
},
["Incendio de municiones"] = {
260335,
260336,
260338,
260339,
},
["Ventilación de llamas"] = {
260340,
269847,
269849,
305710,
307115,
307117,
307129,
},
["Kill Credit: Weapon Looted"] = {
260345,
},
["Vientorraudo"] = {
260347,
},
["Hechizo de prueba contra objetivo"] = {
260350,
},
["Invocar garrapata de sangre"] = {
260353,
260768,
},
["Singularidad anuladora"] = {
260354,
260359,
260374,
260378,
},
["Marca de la Reina alma en pena"] = {
260356,
},
["Efecto de impacto de misil"] = {
260357,
},
["Libro de vinculación - Iluminación visual"] = {
260361,
},
["Campo de vinculación"] = {
260363,
260370,
},
["Pulso arcano"] = {
260364,
260369,
277500,
299580,
299581,
423607,
1241462,
1243460,
1295977,
},
["Embestida de garfa"] = {
260365,
260366,
265528,
},
["Aerodinamización"] = {
260367,
342076,
},
["Invocar garrapata de sangre - Rabieta"] = {
260368,
},
["Escudo de fuerza"] = {
260371,
260506,
300011,
},
["Disparo destructor"] = {
260372,
273647,
289386,
289391,
465939,
},
["Sostener dinamita"] = {
260377,
},
["Llaves de Triciclo de guerra"] = {
260379,
},
["Potenciamiento de azerita"] = {
260380,
268539,
268632,
275507,
275511,
280769,
},
["Desenfunde veloz"] = {
260381,
260382,
473380,
},
["Agro firmemar"] = {
260383,
},
["Silas' Sphere of Transmutation (DNT)"] = {
260385,
},
["Saltar del ferry"] = {
260388,
},
["Invocar larva - Rabieta"] = {
260390,
},
["Invocar larva"] = {
260391,
260411,
},
["Crédito de barricada"] = {
260392,
},
["Disparos letales"] = {
260393,
260395,
269502,
},
["Crédito de madera"] = {
260394,
},
["Cosmético - Calavera colgante"] = {
260396,
},
["Cosmetic - SitGround and Talk Breakable"] = {
260397,
},
["Cosmetic - Sit and Talk Breakable Effect"] = {
260398,
},
["Cosmetic - WASit01 and Talk Breakable"] = {
260399,
435509,
},
["Esfera de transmutación de Silas"] = {
260403,
},
["Caza intrépida"] = {
260404,
},
["Escena de cliente"] = {
260407,
261530,
261637,
261852,
261853,
265706,
292173,
298180,
},
["Fin de discurso"] = {
260408,
263478,
},
["Lote avinagrado"] = {
260410,
260428,
},
["Zapador goblin"] = {
260413,
},
["Decirles a los oyentes que se dispersen"] = {
260417,
},
["Destruir larva"] = {
260418,
},
["¡Kabúm!"] = {
260419,
419629,
419630,
419631,
419632,
},
["Anulación de ataque automático"] = {
260422,
305739,
305740,
308613,
320724,
320732,
354295,
355796,
390757,
390761,
471484,
},
["Misil de chakrams"] = {
260426,
267933,
279797,
},
["Arremetida rabiosa"] = {
260430,
465328,
471442,
},
["Tino del Vacío"] = {
260432,
260434,
313279,
},
["Cosmetic - SitLow and Drink Breakable (Zandalari Bottle)"] = {
260433,
280988,
},
["Instintos primigenios"] = {
260440,
265952,
279806,
279807,
279810,
},
["Invocar larva - Carga"] = {
260441,
},
["Instinto primigenio: Ferocidad"] = {
260442,
267104,
},
["Instinto primigenio: Rapidez"] = {
260443,
267133,
},
["Crédito de fetiche grande"] = {
260444,
},
["Crédito de fetiche pequeño"] = {
260445,
281299,
},
["Invocar garrapata de sangre - Carga"] = {
260446,
},
["Fragmentos de Uul"] = {
260448,
260449,
260451,
},
["Cosmetic - SitLow and Throw Seeds Breakable (Zandalari Sack)"] = {
260450,
},
["Cosmetic - Sit and Throw Seeds Breakable Effect"] = {
260452,
},
["Colmillos aserrados"] = {
260455,
314870,
314871,
},
["Tentáculos de Uul"] = {
260459,
260460,
260461,
260467,
},
["Toque de Uul"] = {
260463,
},
["Erupción de oscuridad"] = {
260464,
260465,
260468,
260479,
260481,
260504,
272021,
273363,
334051,
419685,
1214634,
1214638,
1214645,
1293962,
1293970,
1293972,
},
["Crédito de destrucción de círculo"] = {
260469,
},
["Cosmetic - SpecialUnarmed (With Target)"] = {
260470,
},
["Cosmetic - AttackUnarmed (With Target)"] = {
260471,
340726,
},
["Envío de pergaminos"] = {
260473,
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
["Lanzamiento de IA - Recolectando"] = {
260489,
},
["¡Eso no es azerita!"] = {
260490,
},
["Ordenar a los personajes con misión que se muevan"] = {
260492,
263322,
},
["Imitación de arpón  firmemar"] = {
260493,
260494,
},
["Visual de engendramiento de garrapata de sangre"] = {
260496,
},
["Analizar portal"] = {
260497,
303795,
303874,
},
["Breakable WAStandEat 01"] = {
260503,
},
["Disparo de salmuera"] = {
260505,
260511,
260513,
},
["Batalla del Barranco Sangre Ardiente - Inicio"] = {
260507,
},
["Kill Credit: Defend the Hatching Egg"] = {
260510,
},
["Invocar criatura preocupada"] = {
260514,
},
["Mantener invocación: criatura preocupada"] = {
260515,
},
["Cancelar invocación: criatura preocupada"] = {
260517,
},
["Invocar a Otto"] = {
260518,
},
["Otto está cerca."] = {
260519,
},
["Marcar creador de demonios"] = {
260521,
},
["Otto está ansioso"] = {
260523,
},
["Descarga electrizante"] = {
260527,
264012,
264013,
266778,
},
["Pararrayos cosmético"] = {
260528,
},
["Apuntar pararrayos"] = {
260529,
},
["Manos escamosas"] = {
260537,
},
["Toque de Gyneth"] = {
260539,
260546,
},
["Controlador de pararrayos"] = {
260540,
266513,
},
["Cepillo ardiente"] = {
260541,
260547,
},
["Reino de las sombras"] = {
260542,
441868,
1266188,
},
["Nuu"] = {
260543,
},
["Varita"] = {
260544,
},
["Corona"] = {
260545,
},
["Barrera tormentosa"] = {
260549,
396315,
1314519,
},
["Pisotón de las sombras"] = {
260550,
419624,
474206,
},
["Espinas de alma"] = {
260551,
267907,
267911,
267912,
},
["Soul Thorns (DEPRECATED)"] = {
260552,
260553,
260554,
},
["Interactivo"] = {
260565,
},
["Transformación de tótem de fuego"] = {
260571,
},
["Cuaderno manchado con miel descubierto"] = {
260574,
260583,
},
["Invocar máscaras de vudú"] = {
260577,
260579,
260580,
260581,
},
["Batalla del Barranco Sangre Ardiente - Inicio del evento"] = {
260584,
},
["Control de plagas"] = {
260586,
},
["Glóbulo de sangre"] = {
260587,
260588,
459379,
1300981,
},
["Himno de vinculación"] = {
260589,
260595,
260596,
},
["Pilotear mozo de labranza"] = {
260590,
},
["Montar vehículo de Winston"] = {
260591,
},
["Bota manchada con miel descubierta"] = {
260592,
260594,
},
["Amuleto de efigie zandalari"] = {
260593,
},
["Kill Credit: Speak with Chronicler Kugro"] = {
260597,
},
["Cólera abisal"] = {
260598,
},
["Cancelar invocación en el creador"] = {
260600,
},
["Marca de exploración"] = {
260601,
290484,
},
["Eliminar cuaderno manchado con miel"] = {
260603,
},
["Catalizador reactivo"] = {
260607,
260608,
260609,
},
["Extracto de aturdimiento mental"] = {
260616,
260617,
},
["Lanzar barro"] = {
260618,
},
["Colocarse en fase"] = {
260620,
301743,
},
["Cosmetic - Parrot Pirate Hat"] = {
260621,
},
["Rompecráneos"] = {
260643,
427040,
447261,
447268,
},
["Mayor Phase Exclusion Aura"] = {
260656,
},
["Mayor Phase Exclusion Aura Cancel"] = {
260657,
},
["Solvente de alma"] = {
260672,
260673,
260674,
260675,
},
["Gafas en gorila"] = {
260676,
},
["Ordenar al alquimista que se mueva"] = {
260680,
},
["Explosión cosmética - Invocando la primera piedra"] = {
260682,
},
["Sismo óseo"] = {
260683,
},
["Mezcla nociva"] = {
260684,
315807,
},
["Corrupción de G'huun"] = {
260685,
},
["Marca de batalla"] = {
260689,
260690,
},
["Ayudando"] = {
260693,
322064,
342888,
343954,
350208,
351499,
352645,
352646,
352978,
410174,
410175,
430626,
449764,
467002,
1227813,
1232135,
},
["Saeta de zarzas"] = {
260697,
260701,
},
["Marca de runa inestable"] = {
260702,
260703,
},
["Estado de devorador de almas"] = {
260704,
},
["Lanzar fuego líquido"] = {
260705,
260728,
274290,
274291,
274292,
},
["Acumulación de ola 0"] = {
260711,
},
["Engendrar ola 1"] = {
260715,
},
["Legado de Altamontaña"] = {
260718,
},
["Acumulación de ola 1"] = {
260719,
},
["Engendrar ola 2"] = {
260721,
},
["Potenciamiento de kaja'mita"] = {
260722,
260865,
260868,
260877,
261432,
262045,
287171,
},
["Legado de los shal'dorei"] = {
260723,
},
["Legado de los ren'dorei"] = {
260724,
},
["Legado de los Templeluz"] = {
260725,
},
["Uuna Campfire Periodic"] = {
260726,
260727,
260730,
},
["Explosión cosmética - Extractos oculares"] = {
260729,
},
["Explosión cosmética - Cambio de escenario"] = {
260731,
},
["Liberar ardilla"] = {
260732,
},
["Efectos cosméticos - Elric Whalgrene"] = {
260736,
260739,
},
["Efectos cosméticos - Humeante"] = {
260737,
},
["Residuo de azerita"] = {
260738,
273413,
282921,
282980,
282981,
282982,
298499,
},
["Ortigas filosas"] = {
260741,
},
["Escala de modificación 130%"] = {
260742,
},
["Disparo inmovilizador"] = {
260749,
},
["Embozo mortal"] = {
260750,
265067,
281706,
},
["Guardián de colmena enfurecido"] = {
260751,
},
["Attack1H>Parry [DNT]"] = {
260752,
450618,
1216534,
1284955,
},
["Cosmetic - CombatAbility1H01 (Target Parry)"] = {
260754,
},
["Cosmetic - CombatAbility1H01Off (With Target)"] = {
260755,
},
["Cosmetic - CombatAbility1HBig01 (With Target)"] = {
260756,
},
["Arbusto de bayaburbujas - Botín"] = {
260757,
},
["Jinson rescatado"] = {
260759,
260761,
},
["Metamorphosis - Stage 2"] = {
260766,
},
["Metamorphosis - Stage 3"] = {
260767,
},
["Transmutar: Arbustos en burbujas"] = {
260770,
},
["Disparo infalible"] = {
260771,
},
["Ritual temible"] = {
260773,
},
["Desaparición de globo"] = {
260774,
},
["Marca de espíritu"] = {
260775,
},
["Ocultar arbusto"] = {
260776,
},
["Araña colgante"] = {
260777,
260778,
320532,
328118,
372846,
413182,
413184,
},
["Kill Credit: Find Jinson"] = {
260781,
260784,
},
["Enjambre de abejas"] = {
260787,
},
["Invocar a Jinson"] = {
260788,
},
["Encerrado en una crisálida"] = {
260791,
287444,
287446,
287455,
287457,
452075,
453474,
453475,
455508,
455509,
455518,
455519,
1304384,
},
["Hoguera apagándose"] = {
260794,
},
["Romper crisálida"] = {
260795,
},
["Soul Eater Actionset"] = {
260796,
261121,
},
["Liberar a gorila pacifista"] = {
260797,
262099,
},
["Salvaestelar"] = {
260799,
282766,
},
["Abeja reina honorífica"] = {
260800,
},
["Depósito de hierro - Medio"] = {
260803,
},
["Iris de enfoque"] = {
260805,
370843,
370844,
1232411,
1232412,
1244514,
1250185,
},
["Caída (aura)"] = {
260808,
260810,
},
["Invocar garrapata de sangre - Aliento"] = {
260809,
},
["Invocar larva - Aliento"] = {
260812,
},
["Latido"] = {
260817,
271708,
},
["El fin de la abeja reina honorífica"] = {
260818,
},
["Amenaza del defensor"] = {
260824,
},
["Panel de control"] = {
260832,
},
["Disolución de tótem"] = {
260833,
},
["Golpe de alerta"] = {
260834,
289642,
},
["¡Qué botas!"] = {
260841,
},
["[DND] Adventure Calls Flagging"] = {
260842,
},
["Rocío"] = {
260843,
},
["Canalizar piedracanto"] = {
260844,
},
["Investigar piedracanto"] = {
260845,
},
["Sujetar piedracanto"] = {
260846,
},
["Recoger necrohongo"] = {
260849,
},
["Destruir piedracanto"] = {
260850,
},
["Rocío - Hechizo de refugio"] = {
260851,
},
["Reclama el Iris"] = {
260852,
},
["Soltar el Iris"] = {
260853,
260854,
},
["Liberar a Tsanga"] = {
260858,
},
["Bat Scene Static (DNT)"] = {
260860,
264222,
},
["Batalla del Barranco Sangre Ardiente - Transición fluida"] = {
260864,
},
["Teletransporte: Velo del Destino - Isla 1"] = {
260866,
260867,
},
["Invocar granjero perdido"] = {
260869,
261841,
},
["Mantener invocación: Granjero perdido"] = {
260870,
261842,
},
["Cancelar invocación: Granjero perdido"] = {
260871,
261843,
},
["Invocar minero"] = {
260872,
280496,
},
["Ira volcánica"] = {
260876,
},
["Espíritu de lobo"] = {
260878,
260881,
260882,
},
["Ala tormentosa"] = {
260880,
260908,
260989,
393592,
393595,
393596,
393598,
},
["Catarata"] = {
260883,
260884,
260885,
260886,
},
["Elemental postal"] = {
260887,
},
["Anulación del Vacío"] = {
260888,
470126,
},
["Podredumbre espeluznante"] = {
260889,
260891,
260894,
261496,
261497,
261498,
275062,
275063,
275068,
275103,
1293839,
},
["Poder sin límites"] = {
260895,
272737,
454391,
454394,
},
["Inspección del terreno del Vacío"] = {
260898,
},
["Manipulación anímica"] = {
260900,
260907,
260923,
260926,
},
["Eclosionar huevos"] = {
260902,
271053,
295602,
296792,
311255,
1289206,
},
["Slow Test"] = {
260909,
},
["Hex Grid"] = {
260911,
},
["Tempestad de acero"] = {
260924,
},
["Espalda con vela"] = {
260927,
},
["Más rápido"] = {
260943,
281258,
294701,
314489,
372702,
372703,
},
["Cosmético - Aluvión de trineo de pingüino"] = {
260945,
},
["Final de Uuna"] = {
260947,
261160,
261161,
261188,
},
["Cosmético - Misil"] = {
260948,
},
["Mirada férrea"] = {
260953,
260954,
},
["Máscara de taumaturgo"] = {
260975,
},
["Farol de cabeza"] = {
260980,
},
["Carga de sabotaje - Sala de máquinas"] = {
260981,
},
["Miedo atenazador"] = {
260982,
},
["Bota olorosa"] = {
260988,
},
["Traigan el trueno"] = {
260990,
},
["Montar a ravasaurio"] = {
260992,
},
["Cosmético - Orbe congelado"] = {
260996,
},
["Pegote apestoso"] = {
261003,
},
["Nechala"] = {
261005,
261006,
},
["Regresar"] = {
261007,
262100,
262102,
267449,
275231,
277183,
285063,
285066,
306366,
310581,
310582,
361227,
366150,
369500,
369501,
371806,
371807,
371816,
371817,
371838,
371868,
387642,
401317,
403760,
404889,
406826,
406827,
406828,
411584,
455962,
458699,
461526,
471078,
471435,
1225694,
1262257,
1262674,
1268892,
1268907,
1268908,
1268913,
},
["Phase Prereq"] = {
261016,
261927,
},
["Carreras de ravasaurios - Anulación de salto"] = {
261019,
},
["Bebealmas"] = {
261021,
294332,
294333,
295005,
469638,
},
["¡Zan'ya ataca!"] = {
261024,
},
["Vela de resplandor brillante"] = {
261025,
261189,
},
["Dolor encarnado"] = {
261026,
},
["Remolino magnífico"] = {
261028,
},
["Invocar bota"] = {
261030,
},
["Ráfaga apestosa"] = {
261033,
261036,
},
["Molesta"] = {
261037,
},
["La tormenta se avecina"] = {
261040,
},
["Excavación desenfrenada"] = {
261043,
261054,
},
["Mirada distante"] = {
261055,
},
["Invocar a León"] = {
261058,
261155,
},
["Arriba"] = {
261065,
1240840,
},
["Abajo"] = {
261066,
1240841,
},
["Choque de huracán"] = {
261088,
261092,
261107,
261167,
261186,
},
["La Torcanata"] = {
261089,
},
["Alcanzar la cubierta superior - Fase 2"] = {
261094,
},
["Desfile de alimañas"] = {
261095,
261099,
},
["Credit - Chest Looted"] = {
261097,
261229,
267259,
},
["Teletransporte a gesta de emboscada (Alianza)"] = {
261105,
},
["Lazo del ahorcado"] = {
261106,
261108,
261428,
},
["Lanzas de repuesto"] = {
261116,
},
["Espectro espectacular"] = {
261117,
},
["Carga de sabotaje - Cañón principal"] = {
261119,
},
["Torcanata"] = {
261133,
279269,
},
["Verde"] = {
261139,
},
["Subirse al murciélago"] = {
261145,
},
["Red de caza"] = {
261148,
261150,
},
["Que comience la cacería"] = {
261149,
},
["Muro de la muerte"] = {
261156,
261158,
},
["Llama de Torcali"] = {
261157,
},
["Carga de sabotaje - Mando"] = {
261159,
},
["Embate rabioso"] = {
261163,
},
["Gnomeliminación"] = {
261164,
261740,
},
["Bajarse del murciélago"] = {
261176,
},
["Escarcha crepitante"] = {
261183,
},
["Ejército de los muertos congelados"] = {
261194,
261197,
},
["Grog sustancioso"] = {
261196,
},
["Invocar creador de demonios"] = {
261202,
},
["Golpe de escarcha"] = {
261211,
283527,
283528,
284226,
303409,
321633,
325464,
330736,
400515,
1305700,
1305762,
},
["Golpes fulgurantes"] = {
261216,
261218,
},
["Vómito nocivo"] = {
261217,
474069,
474072,
},
["Destripamiento exquisito"] = {
261219,
},
["¡Escuadrón goblin, al ataque!"] = {
261223,
},
["Escuadrón goblin - Roxie"] = {
261224,
},
["Escuadrón goblin - Bloxie"] = {
261225,
},
["Escuadrón goblin - Loxie"] = {
261226,
},
["Uñas afiladas"] = {
261227,
},
["Rastreador de fantasmas"] = {
261228,
1290382,
},
["Rifle brutal"] = {
261230,
261244,
},
["Grapple Rifle Cosmetic"] = {
261240,
},
["Refracción estelar"] = {
261247,
261255,
},
["Refracción estelar azul"] = {
261248,
},
["Refracción estelar verde"] = {
261249,
},
["Refracción estelar roja"] = {
261250,
},
["Refracción estelar amarilla"] = {
261251,
},
["Refractor estelar redondo"] = {
261252,
},
["Refractor estelar angular"] = {
261253,
},
["Refractor estelar dentado"] = {
261254,
},
["Detector de azerita"] = {
261256,
},
["Armadura anímica"] = {
261264,
271590,
},
["Escudo cortezaférrea"] = {
261265,
},
["Resguardo rúnico"] = {
261266,
},
["Frasco de mojo Go-Go"] = {
261269,
261271,
},
["Relámpago abrasador"] = {
261278,
},
["Revertir activador general 9"] = {
261281,
291941,
},
["Éxito"] = {
261290,
265181,
265182,
271696,
383655,
440730,
},
["Puesto de control de Torcanata 01"] = {
261300,
},
["Puesto de control de Torcanata 02"] = {
261303,
},
["Puesto de control de Torcanata 03"] = {
261304,
},
["Puesto de control de Torcanata 04"] = {
261305,
},
["Puesto de control de Torcanata 05"] = {
261306,
},
["Dentellada científica"] = {
261313,
},
["¡TORCANATA!"] = {
261315,
},
["Haz de luz de Uuna"] = {
261316,
},
["Propulsión de fusión"] = {
261331,
},
["Activador de Uuna"] = {
261332,
261333,
261334,
261335,
261336,
261338,
261339,
261340,
},
["Tablero de guerra"] = {
261341,
},
["Salir del núcleo de fusión"] = {
261345,
},
["Juguete para gatos perdido"] = {
261361,
261362,
},
["Ronronea"] = {
261364,
},
["Manarañazo"] = {
261365,
},
["Manaminino"] = {
261366,
261367,
261368,
261369,
},
["Orbe ominoso"] = {
261370,
},
["Análisis de pulso"] = {
261378,
},
["La mente de la colmena"] = {
261395,
261400,
},
["Unido a la mente de la colmena"] = {
261396,
292555,
},
["Fireball"] = {
261403,
433855,
433856,
433858,
},
["Despawn Shroom"] = {
261404,
},
["Ocultar hongo"] = {
261405,
},
["Fiery Blaze"] = {
261406,
},
["Abrazo"] = {
261407,
},
["Bolsa de piedras de transmutación"] = {
261416,
261594,
},
["Actualizar fase Cañón de Gorilas"] = {
261419,
},
["Ofreciendo el plato"] = {
261420,
},
["Crear larva"] = {
261422,
},
["Poción de rejuvenecimiento espiritual"] = {
261423,
307194,
354568,
354706,
},
["Poción del Espíritu oculto"] = {
261424,
},
["Amor vudú"] = {
261425,
},
["Talanji de Barranco Sangre Ardiente"] = {
261426,
},
["Talanji en Sangre Ardiente"] = {
261427,
},
["Descarga de plata"] = {
261429,
1248605,
1248694,
1248695,
1283542,
1283576,
1283577,
1283578,
1289561,
1289579,
1289613,
1297726,
1327403,
1327458,
},
["Validación de crustájeo"] = {
261430,
},
["Basilisco de guerra feroz"] = {
261433,
261434,
},
["Hechizo de defensa de amor vudú"] = {
261436,
},
["Meca-Mogul Mk2"] = {
261437,
274621,
},
["Azote putrefacto"] = {
261438,
},
["Agente patógeno virulento"] = {
261439,
261440,
261441,
},
["Incrustaciones de plata"] = {
261442,
},
["Golpe de plata"] = {
261443,
},
["Cosmetic - SitGround and Drink Breakable (Tankard)"] = {
261444,
},
["Descarga atroz"] = {
261445,
268281,
},
["Transferencia de vitalidad"] = {
261446,
267953,
},
["Vitalidad pútrida"] = {
261447,
},
["Cosmetic Spark"] = {
261457,
261458,
},
["Cosmetic Resonance"] = {
261459,
261460,
261489,
},
["Cosmetic Transformation"] = {
261461,
},
["Create Area Trigger - Transformation Credit"] = {
261462,
261566,
},
["Receta: Esfera de transmutación de Silas"] = {
261463,
},
["Primer escape de vapor de kaja'mita"] = {
261469,
},
["Matabrujas"] = {
261479,
262094,
},
["Metralla de plata"] = {
261482,
261483,
263231,
},
["Aura de historia de Halcónida"] = {
261484,
},
["Invocar a Talanji - Recorrido por el puerto"] = {
261485,
},
["Talanji está cerca"] = {
261486,
},
["Montar vagoneta"] = {
261487,
270834,
},
["General Trigger 6 to Self"] = {
261490,
},
["Bendición de devoción"] = {
261492,
},
["Q: 50138 Ping Talanji - 3"] = {
261500,
},
["Interact - Doodad & Creature Test - Quest Complete Spell"] = {
261501,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 01"] = {
261502,
},
["Q: 50138 Ping Talanji - 2"] = {
261503,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 02"] = {
261504,
},
["Q: 50138 Ping Talanji - 1"] = {
261505,
},
["Disparo efectivo"] = {
261507,
261787,
472153,
472169,
1322569,
},
["Haz de cuerda de trol de sangre"] = {
261513,
},
["Ímpetu"] = {
261515,
261518,
261519,
261522,
261523,
322331,
383676,
383677,
393939,
},
["Torreta sacudidora"] = {
261516,
},
["Caída de jaula"] = {
261520,
},
["Disparo sacudidor"] = {
261526,
},
["Robot sanador"] = {
261531,
},
["Raspando suavemente"] = {
261533,
261534,
},
["Lanzar barril (zandalari)"] = {
261535,
},
["Activar barril de hidromiel"] = {
261537,
},
["Llevar barril (zandalari)"] = {
261538,
},
["Exposición de Talanji"] = {
261541,
261549,
265711,
},
["Aliento de menta"] = {
261542,
},
["Crear vial vacío"] = {
261543,
},
["Destruir vial vacío"] = {
261544,
},
["Recolección de baba"] = {
261545,
335123,
},
["Activación de recolección de baba"] = {
261546,
},
["Silencio mental"] = {
261547,
},
["Gemido terrorífico"] = {
261552,
261560,
261718,
},
["Burbujeante"] = {
261553,
300407,
},
["Recolectando espuma"] = {
261554,
261555,
},
["Gravitrón 3000"] = {
261556,
261561,
261562,
261623,
261788,
},
["Cosmetic - SitHigh and Talk Breakable"] = {
261557,
},
["Invocar oleada masiva"] = {
261559,
},
["Marcar aldeano"] = {
261569,
263649,
},
["Clear Tracking Quests"] = {
261573,
261643,
271851,
273248,
326081,
},
["Esencia fusionada"] = {
261575,
261597,
261600,
278224,
278225,
},
["Transporte de cubo de agua"] = {
261577,
417326,
},
["Juguetear con gólem"] = {
261590,
},
["Cosmetic Despawn"] = {
261596,
},
["Amenaza de 200 simple"] = {
261599,
262207,
},
["Estampisilbato"] = {
261602,
},
["Incendio en letrina"] = {
261603,
},
["Espíritus consumidores"] = {
261605,
261630,
261632,
},
["Rotura de jaula"] = {
261606,
},
["Training Dummy - Ogre Male Mask"] = {
261607,
},
["Proyectil explosivo"] = {
261608,
261609,
261611,
},
["¡Lo estás haciendo bien!"] = {
261613,
357646,
},
["Prisa postal"] = {
261616,
390599,
441301,
1230335,
},
["Control de Estampisilbato"] = {
261617,
},
["Cosmetic - Reading Pandaren Book (Zandalari)"] = {
261619,
},
["Sobredosis de miel"] = {
261620,
},
["Hologram-ify (Purple, 90% Alpha, No Fade In)"] = {
261627,
},
["Atadura crepuscular"] = {
261629,
},
["Haz cercenador"] = {
261631,
261789,
291626,
291914,
295904,
295912,
295914,
296331,
1226680,
},
["Disparo buscador"] = {
261634,
261640,
261649,
},
["Poción de escudo de piedra"] = {
261635,
},
["Alimentar pterrordáctilo"] = {
261639,
261647,
},
["Aracnobomba 2.0"] = {
261648,
261790,
},
["Tablero de guerra - Alianza"] = {
261654,
},
["Tablero de guerra - Horda"] = {
261655,
},
["Poción de seducción"] = {
261656,
},
["Resina viscosa"] = {
261658,
261660,
261662,
},
["Fuerza de las sombras"] = {
261659,
},
["Ritual sethrak"] = {
261661,
},
["Crear azerita robada"] = {
261663,
},
["Anulación del Vacío 2"] = {
261666,
},
["Agostador de los cielos destrozado"] = {
261668,
},
["Crecimiento oscuro"] = {
261669,
261670,
261672,
261674,
261675,
},
["Ráfaga de artillería"] = {
261676,
261690,
},
["Rompeterra"] = {
261677,
263114,
270411,
270414,
319292,
443499,
443500,
456254,
456256,
468626,
},
["Vorágine estigia"] = {
261679,
261680,
261681,
},
["Lanzar granada de humo"] = {
261695,
},
["Airship Cannon Blast Cosmetic Effect"] = {
261696,
},
["Pulso de relámpago cruzado"] = {
261697,
261793,
},
["Validated Completion Event"] = {
261698,
},
["Fruta espinosa"] = {
261699,
},
["Cosmetic Stun"] = {
261700,
},
["Vórtice asfixiante"] = {
261701,
261770,
261771,
},
["Mail Sorting Credit Small"] = {
261702,
},
["Mail Sorting Credit Large"] = {
261703,
},
["Carro de carne"] = {
261705,
},
["Lanzamiento de lanza zandalari"] = {
261709,
},
["Cuerda de rapel"] = {
261721,
},
["Bote de añublo"] = {
261723,
261724,
},
["Campo de agrandamiento de abejas"] = {
261727,
261733,
261800,
},
["Regeneración de lanzallamas"] = {
261728,
},
["Ajustando bengala de señalización"] = {
261729,
261736,
},
["Palazo"] = {
261730,
450781,
467709,
},
["Arena cegadora"] = {
261732,
263914,
269970,
271457,
271777,
273704,
275192,
300474,
389364,
432150,
},
["Arena penetrante"] = {
261735,
272655,
274207,
278711,
387217,
1299241,
1310302,
},
["Salida del núcleo de fusión"] = {
261738,
261775,
316691,
316694,
316705,
},
["Carga de explodium"] = {
261739,
261741,
261743,
},
["Marea cambiante"] = {
261742,
},
["Aura de cuerda de rapel"] = {
261744,
},
["Conducto tempestuoso"] = {
261746,
261747,
},
["Cala Strategize Kill Credit"] = {
261749,
},
["Jangalar Strategize Kill Credit"] = {
261750,
},
["Lázer murtífero"] = {
261752,
},
["Poor Defenseless Person"] = {
261754,
261757,
},
["Minitanque silítido"] = {
261755,
},
["Sitting + Fishing"] = {
261761,
266042,
281526,
},
["Rastrear tableros de guerra"] = {
261764,
},
["Fortaleza interior"] = {
261767,
261769,
272347,
},
["Velo de los loa"] = {
261768,
},
["Outrage"] = {
261778,
},
["Kill Credit - Essence of Storms - POI Boss"] = {
261781,
},
["Aspecto de acechaserpientes"] = {
261782,
},
["[PH] Temporary Boss Emote"] = {
261784,
407193,
1237119,
1237183,
},
["Motivación para prospectores"] = {
261785,
},
["Colmillos tóxicos"] = {
261798,
},
["Invocar elemental de aire inferior"] = {
261799,
},
["Cosmetic - Water Splash on Landing Interrupt (Large)"] = {
261802,
},
["Hir'eek - Switch to Seat 3"] = {
261803,
},
["Lanzamiento de Hir'eek"] = {
261805,
},
["¡Evacúen!"] = {
261807,
261808,
283805,
283970,
308046,
},
["El pacto del halconero"] = {
261809,
},
["Golpe profundo"] = {
261811,
},
["Llamar a Leonard"] = {
261812,
},
["Invocar elemental de aire mayor"] = {
261813,
},
["Invocar elemental de aire superior"] = {
261814,
},
["Invocar elemental de arena inferior"] = {
261815,
},
["Invocar elemental de arena mayor"] = {
261816,
},
["Invocar elemental de arena superior"] = {
261817,
},
["Eye of Aman'thul Credit"] = {
261818,
},
["I'm Wearing an Amulet proc"] = {
261819,
},
["I'm Wearing an Amulet Aura"] = {
261820,
},
["Golpe de fardo"] = {
261823,
},
["Sable filoso"] = {
261827,
277399,
},
["Defensa sólida"] = {
261828,
},
["Estado de orbe verde"] = {
261831,
},
["Gracia del halcón"] = {
261834,
},
["Dar silbato"] = {
261837,
},
["Winston herido"] = {
261839,
},
["Golpe cargado"] = {
261840,
359203,
365572,
},
["Exploración completa"] = {
261844,
},
["Abeja reina muerta"] = {
261847,
},
["Barricadas destruidas"] = {
261849,
},
["Mail Sorting Credit Mythic"] = {
261855,
},
["Invocación a los vientos"] = {
261858,
},
["Canción del destino"] = {
261859,
},
["Golpe trinchador"] = {
261861,
},
["AI Cast - Summon Hungry Pterrordax Vehicle - Outside City"] = {
261862,
},
["AI Cast - Summon Hungry Pterrordax Vehicle - Inside City"] = {
261863,
},
["Aliento fúngico"] = {
261864,
415253,
},
["Carga de furia"] = {
261867,
},
["Realizar una donación pequeña"] = {
261869,
},
["Realizar una donación intermedia"] = {
261870,
},
["Realizar una donación grande"] = {
261871,
},
["Arrojar trampa"] = {
261874,
261878,
276006,
287210,
317650,
317652,
319445,
319979,
320010,
320020,
354272,
354277,
354284,
377852,
},
["AI Cast - Small Donation"] = {
261875,
},
["AI Cast - Medium Donation"] = {
261876,
},
["AI Cast - Large Donation"] = {
261877,
},
["Trampa de mandíbula de acero"] = {
261882,
},
["Cage Open Credit"] = {
261885,
},
["Apretando suavemente"] = {
261890,
261891,
},
["Abrasión"] = {
261894,
},
["Herida fingida"] = {
261896,
},
["Destrozar miel"] = {
261898,
},
["Fórmula agresiva de vudú"] = {
261899,
},
["Key Obtained Credit"] = {
261903,
},
["Reforzar caparazón"] = {
261904,
},
["Cosmetic - Crawg Sleep"] = {
261905,
},
["Garras bestiales"] = {
261907,
261924,
},
["Crear vial de baba de miel"] = {
261908,
},
["Sablazo cortante"] = {
261910,
},
["Aura de ajuste de Azeroth"] = {
261912,
},
["Reflejos agudos"] = {
261917,
},
["Cosmetic - Stage Fire"] = {
261918,
},
["Cosmetic - Stage Spotlight"] = {
261923,
},
["Enfureciendo con vudú..."] = {
261926,
},
["Invocar a Huiteco"] = {
261930,
261937,
},
["Anular la invocación de Huiteco"] = {
261931,
},
["Cancelar aura de Huiteco"] = {
261933,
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
["Punto de carga de salto"] = {
261940,
272747,
},
["Carne podrida"] = {
261942,
261945,
316281,
316283,
384953,
384961,
384974,
},
["Cosmetic - SitGround - Lower Body Anim Kit - Breakable"] = {
261943,
},
["Marcarse"] = {
261944,
307906,
364242,
419373,
424043,
441851,
453346,
1288334,
},
["Credit - Ballaster Rescued"] = {
261946,
},
["Puño del tigre blanco"] = {
261947,
261977,
261978,
},
["Carga silítida"] = {
261949,
261950,
261958,
261959,
},
["Veneno de crustájeo"] = {
261951,
},
["Recoge a Spitzy"] = {
261952,
},
["Torbellino brutal"] = {
261962,
},
["Cosmetic - In Love Heart State (No Sound)"] = {
261964,
},
["Cosmetic - ArtBowLoop - Full Body No Head Anim Kit - Breakable"] = {
261965,
},
["Cosmetic - SitMed and Laugh Breakable"] = {
261969,
},
["Cosmetic - Sit and Laugh Breakable Effect"] = {
261970,
},
["Dar equipo"] = {
261972,
},
["Flagelos salvajes"] = {
261973,
},
["Mandíbula dentada"] = {
261976,
264209,
264210,
},
["Spitzy"] = {
261981,
1224434,
},
["Ferocidad de la manada"] = {
261983,
},
["Herrero trabajando"] = {
261985,
},
["Marcar a Elsie"] = {
261987,
},
["Caída de las sombras"] = {
261988,
261993,
261996,
262002,
371023,
1231378,
1231379,
1231521,
},
["Conversación de fracaso de La belleza del marketing"] = {
261990,
},
["Advertencia al jugador"] = {
261992,
},
["Invisibilidad de misión de naves de guerra de Silithus 27"] = {
261999,
},
["Astucia de la manada"] = {
262001,
},
["Cebo en el agua"] = {
262003,
},
["Cancelar Calmar"] = {
262005,
},
["Repleto de arpones"] = {
262008,
},
["Invocar ciudadano hostil"] = {
262010,
},
["Boots Obtained Credit"] = {
262012,
},
["Gauntlet Obtained Credit"] = {
262013,
},
["Sword Obtained Credit"] = {
262015,
},
["Pistola de grasa"] = {
262019,
267980,
280455,
463777,
463780,
},
["Curiass Obtained Credit"] = {
262020,
},
["Sostener Matabrujas"] = {
262021,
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
["Out of Bounds - 02 - Summon Visual: You Were Warned"] = {
262033,
},
["Abstinencia de kaja'mita"] = {
262036,
},
["Credit - Gun Looted"] = {
262037,
},
["Desaparición de clon de Taelia"] = {
262039,
},
["8.0 Carry Hay"] = {
262042,
},
["Reajuste tectónico"] = {
262047,
},
["Patear siluro"] = {
262049,
},
["Event Delay"] = {
262050,
262051,
262052,
262053,
},
["Golpe sísmico"] = {
262054,
263692,
272433,
272434,
274018,
297746,
297747,
308454,
308455,
308463,
374073,
374075,
407502,
407503,
408543,
408544,
409397,
409438,
409601,
450183,
1276317,
1276320,
1276323,
1276863,
},
["Cañón de mano"] = {
262058,
271440,
277290,
398632,
},
["Aura de seguimiento de ermita de agua fresca"] = {
262059,
},
["Has atrapado un pez"] = {
262060,
},
["Natonocturno"] = {
262061,
},
["Elfos del Vacío"] = {
262062,
},
["Tauren de Altamontaña"] = {
262063,
},
["Draenei templeluz"] = {
262064,
},
["Escudo cargado"] = {
262066,
263628,
1227275,
},
["Locomoción vía trayectoria balística"] = {
262069,
262070,
},
["Hemorragia nasal"] = {
262076,
},
["Colocando cabeza"] = {
262077,
},
["Vínculo totémico"] = {
262081,
},
["Reconstrucción corpórea"] = {
262082,
},
["Territorio no explorado"] = {
262086,
262087,
262088,
262141,
284674,
292374,
292375,
},
["Salir de plataforma de amplificación de POD-R"] = {
262091,
},
["Inhalar vapores"] = {
262092,
},
["Carnear"] = {
262093,
262095,
},
["Esencia de tormenta"] = {
262103,
266491,
287111,
293271,
293280,
293283,
293284,
293285,
293295,
293297,
293300,
293366,
},
["Entusiasmo"] = {
262104,
472291,
1214164,
},
["Marcar aliados"] = {
262106,
},
["Expulsión del reino de la muerte"] = {
262109,
262148,
},
["Maestría: Heridas profundas"] = {
262111,
},
["Invocando la tormenta"] = {
262113,
262116,
262184,
},
["Misión completa: La abeja no me deja"] = {
262118,
},
["Polvo de ilusión intenso"] = {
262119,
},
["Polvo de ilusión suave"] = {
262120,
},
["Atados"] = {
262121,
},
["Hacer desaparecer las invocaciones y actualizar la fase"] = {
262123,
},
["Cosmetic - Love Brutosaur"] = {
262124,
},
["Punzada múrloc"] = {
262126,
},
["Ráfaga de ascuas"] = {
262127,
},
["Gruñido de crustájeo"] = {
262129,
},
["Crawg Reposition 1"] = {
262130,
},
["Estertor"] = {
262131,
},
["Amaka devorado"] = {
262132,
},
["Salto de crustájeo a jefe"] = {
262133,
262134,
262135,
262137,
},
["Liberar crustájeos"] = {
262136,
},
["Garras famélicas"] = {
262142,
262143,
1306333,
1306335,
1306338,
1306341,
1306342,
},
["Conversación de salida"] = {
262160,
},
["Ver otro"] = {
262163,
},
["Invocar enjambrista de sangre"] = {
262167,
},
["Mordida de lobo espectral"] = {
262168,
277059,
},
["Terror sanguinario"] = {
262171,
},
["Sin regeneración de maná"] = {
262173,
1226737,
},
["Romper servidor"] = {
262175,
},
["En el tornado"] = {
262177,
},
["Sombrero de copa"] = {
262182,
262273,
},
["Jani Cache 01 - Wrap Up 01"] = {
262193,
262961,
266145,
},
["Pergamino de sanación"] = {
262194,
},
["Botas de velocidad"] = {
262195,
},
["Tenacidad de la manada"] = {
262197,
},
["Hammers - Forgemaster Zak'aal"] = {
262201,
},
["Communing with Jani Clean-up"] = {
262203,
262410,
262564,
262919,
262934,
262935,
266166,
266168,
266194,
266196,
266284,
268284,
},
["Amor agigantado"] = {
262204,
},
["Alternar interacción"] = {
262209,
},
["Cólera de Rezan"] = {
262210,
},
["Invocaciones de sangre"] = {
262212,
262214,
262215,
},
["Zarcillos aplastantes"] = {
262216,
},
["Eliminar"] = {
262217,
262218,
276923,
365298,
449262,
1256709,
1257648,
},
["Orden de sangre"] = {
262219,
},
["Alternar fase de Talanji"] = {
262223,
262224,
},
["Maldición robamentes"] = {
262229,
},
["Bajo ataque"] = {
262230,
274901,
282669,
288752,
},
["Cegado por la luz"] = {
262250,
341701,
345263,
1230926,
},
["Gas de peste"] = {
262252,
279769,
279776,
},
["Bestia vapuleadora"] = {
262255,
262256,
},
["Carne cocinada"] = {
262257,
},
["Suero de transfiguración"] = {
262259,
263066,
466901,
},
["Elemental de miel"] = {
262261,
},
["Cosmetic - Cowering with Seagull on Head"] = {
262264,
262267,
},
["Componente cáustico"] = {
262266,
262268,
262270,
1214735,
1214736,
1214737,
},
["Alleria crea una falla"] = {
262272,
},
["Vapuleo terrible"] = {
262274,
262277,
},
["Lo que pienso de ti"] = {
262275,
},
["Vitalidad de las mareas"] = {
262276,
},
["Mortero de Stromgarde"] = {
262279,
262884,
275761,
},
["Carga conmocionante"] = {
262282,
262284,
262287,
281621,
463785,
463786,
463790,
463796,
},
["Pisotón de onda de choque"] = {
262288,
},
["Misión de seguimiento"] = {
262290,
281261,
281267,
281268,
281269,
281270,
281271,
281272,
281273,
281274,
281275,
281276,
281277,
281278,
281279,
281280,
281281,
281282,
281283,
281284,
281511,
281512,
281513,
303424,
309049,
309050,
312116,
317233,
345776,
345777,
345778,
345779,
366093,
366094,
366095,
366096,
366806,
366807,
366808,
366809,
377997,
399940,
400630,
400632,
435105,
473042,
1221476,
1281070,
},
["Regurgitación putrefacta"] = {
262291,
262292,
},
["Controlador de energía de quimera"] = {
262293,
},
["Credit: First Statue"] = {
262294,
},
["Credit: Second Statue"] = {
262295,
},
["Credit: Third Statue"] = {
262296,
},
["Crustájeo de carga"] = {
262297,
},
["Cosmetic - Alpha State 75% (Allow While Dead)"] = {
262298,
},
["Credit: First Statue Totem"] = {
262299,
},
["Credit: Second Statue Totem"] = {
262300,
},
["Credit: Third Statue Totem"] = {
262301,
},
["Cosmetic - Explode, then Burn (Small)"] = {
262302,
},
["Credit - Flask of Viscous Mojo"] = {
262306,
},
["Teletransporte a Avanzada del Buscador"] = {
262312,
},
["Miasma maloliente"] = {
262313,
274408,
274409,
},
["Paroxismo pútrido"] = {
262314,
274417,
},
["Cuchillas sucias"] = {
262316,
262326,
277223,
277224,
},
["Empujar pluma de raptor de cielos"] = {
262320,
},
["Empujar pellejo de ciervo"] = {
262321,
},
["Ritual  Fetish Credit One"] = {
262322,
},
["Ritual  Fetish Credit Two"] = {
262323,
},
["Clamatormentas a tiempo parcial"] = {
262324,
},
["Ritual  Fetish Credit Three"] = {
262325,
},
["Talanji Credit"] = {
262328,
},
["La tormenta desaparece"] = {
262329,
},
["Yelmo de Baine"] = {
262331,
},
["Acechasangre"] = {
262336,
262343,
},
["Teletransporte: La Fortaleza Nocturna"] = {
262338,
265577,
},
["Pregunta final - Interrogatorio hostil"] = {
262344,
},
["Pulso estático"] = {
262347,
300494,
434604,
434611,
434612,
},
["Tótem de corrupción"] = {
262351,
},
["Skydive Blackout Area Trigger Marker"] = {
262358,
},
["Sin daño por caída"] = {
262359,
284310,
},
["Esencia cautivante"] = {
262364,
},
["Buscar vainas maduras"] = {
262368,
},
["Consumir corrupción"] = {
262370,
},
["Mine Detection - Fixating"] = {
262372,
275097,
},
["Invocar fragmentos de pilar"] = {
262373,
},
["Misil de fragmento de pilar"] = {
262374,
},
["Montar demoledor"] = {
262376,
265117,
},
["Búsqueda implacable"] = {
262377,
262391,
279825,
311530,
311531,
311533,
311534,
311535,
311570,
463733,
463734,
463738,
471434,
471437,
1215356,
1215357,
1217689,
1219526,
1219528,
1219538,
},
["Frenesí fétido"] = {
262378,
},
["Mine Detection - Emerge"] = {
262380,
},
["Desaparición de fragmentos"] = {
262381,
},
["Desplegar mina reptante"] = {
262382,
262383,
262384,
},
["Repulsión de azerita"] = {
262385,
},
["La maldición de Jani"] = {
262388,
262414,
262574,
262575,
263002,
263003,
266309,
266311,
268290,
268291,
273416,
},
["Festín grotesco"] = {
262390,
262393,
262411,
},
["Canalización de las sombras V2"] = {
262394,
286727,
},
["Give Ashton Potion Credit"] = {
262403,
},
["Mirada perturbadora"] = {
262407,
262408,
},
["Sacudida de sacudidor - Incorporación pequeña"] = {
262415,
},
["Sacudidor terrestre"] = {
262420,
},
["Llevar madera"] = {
262422,
317350,
},
["Cosmetic - Spellcast (With Target)"] = {
262427,
},
["Cosmetic - MountSpecial (With Target)"] = {
262428,
1299097,
},
["Haz de hidromiel"] = {
262429,
267465,
},
["Salto propulsado"] = {
262430,
262435,
262436,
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
["JKL - Overwrite test"] = {
262437,
},
["Idioma shalassiano"] = {
262439,
},
["Subir a bote zandalari"] = {
262441,
},
["Oficina del jefe de correos"] = {
262442,
},
["Sacudida de sacudidor"] = {
262444,
},
["Cargando bombas fétidas"] = {
262445,
},
["Caldera vudú"] = {
262446,
},
["Voodoo Cauldron Kill Credit"] = {
262447,
},
["Círculo de fijación de objetivo"] = {
262448,
},
["Desaparecer a Rastakhan"] = {
262450,
262598,
},
["Rastakhan Area Trigger"] = {
262451,
262599,
},
["Language Thalassian Alliance"] = {
262454,
},
["Thumper Thump - Despawn Bunny"] = {
262455,
},
["Sonido de avión de lanzamiento de suministros aéreos"] = {
262457,
},
["Muerto"] = {
262458,
265629,
405307,
408284,
415697,
440307,
456679,
},
["Big Hunter Mon Wrap Up"] = {
262459,
262460,
},
["Rastakhan Vis Aura"] = {
262461,
},
["Cancel Rastakhan Vis Aura"] = {
262462,
},
["¡LANZALLAMAS!"] = {
262463,
262471,
},
["Bomba de fragmentación autobum"] = {
262464,
262469,
262470,
},
["Búnker portátil jinete férreo"] = {
262467,
262578,
262585,
},
["Invocar gusano pequeño"] = {
262468,
},
["Engendro de gusano"] = {
262474,
262475,
},
["Llamando a... Perlaterror"] = {
262476,
278239,
},
["Llamando a... Mugambala"] = {
262477,
278394,
},
["Bunny Dust Cosmetic"] = {
262478,
},
["Validar Perlaterror"] = {
262479,
},
["Validar Rastari"] = {
262480,
},
["Salir de Rastari"] = {
262481,
},
["Salir de Perlaterror"] = {
262482,
},
["¡Alerta! ¡Alerta!"] = {
262483,
},
["Mirada de Jarkadiax"] = {
262492,
262549,
},
["Cosmetic - Stink Bomb 30 sec (RMV)"] = {
262495,
},
["Armadura sagrada de Sur'jan"] = {
262496,
},
["Daga ceremonial de Sur'jan"] = {
262498,
262519,
},
["Rugido cacofónico"] = {
262503,
335250,
382954,
},
["Azerite Captured - Alliance Cosmetic FX"] = {
262508,
},
["Buscacorazones de azerita"] = {
262510,
262513,
262515,
262516,
281534,
},
["Azerite Captured - Horde Cosmetic FX"] = {
262512,
},
["Oteador experimentado"] = {
262518,
},
["Ping Slum Dweller"] = {
262520,
},
["Eyector de explosivos automático"] = {
262523,
},
["Eyección de explosivo"] = {
262524,
296959,
296973,
},
["Invocar morador de tugurios"] = {
262527,
},
["[NOT USED] AI Cast - Summon Gonk Vehicle - In Lair of Gonk"] = {
262528,
},
["[NOT USED] Accompany Gonk"] = {
262529,
262842,
},
["Lanzar halcón"] = {
262530,
262553,
263339,
263340,
263355,
},
["Sujetar halcón"] = {
262531,
262532,
262626,
263337,
263342,
},
["_JKL - Revert Test"] = {
262533,
},
["Bomba agujero negro"] = {
262534,
262535,
262536,
262601,
},
["Invocar halcón"] = {
262550,
313620,
},
["Forma de ankilodón"] = {
262551,
},
["Forma de colmillosable"] = {
262552,
287362,
},
["Invocar a Rastakhan"] = {
262555,
274243,
279795,
279796,
279808,
},
["Purgar corrupción"] = {
262558,
269373,
269406,
},
["Actitud de provocación"] = {
262560,
},
["Gral parte"] = {
262562,
},
["Burbuja flotante"] = {
262566,
},
["Sombrero de mercader trol"] = {
262567,
262583,
},
["Alijo mortífero: Invocar anzuelo"] = {
262570,
262651,
262704,
},
["Invocar a Bailey"] = {
262572,
},
["Cancelar cuerda"] = {
262576,
453125,
},
["Lanzar conejo"] = {
262579,
262584,
262586,
},
["¡Que comience el duelo!"] = {
262581,
262754,
},
["Canalización de Sanar espíritu - Costa Bullente"] = {
262582,
},
["Abandonar el búnker portátil jinete férreo"] = {
262587,
},
["Blandir arma"] = {
262590,
262785,
},
["Morder al brutosaurio de la caravana"] = {
262592,
},
["Liebre colgada"] = {
262595,
},
["Ping Units 03"] = {
262596,
},
["Protege el mástil superior"] = {
262602,
},
["Cancelar aura de duelo"] = {
262603,
},
["Haz de cefirium"] = {
262607,
262616,
},
["Extinguiendo..."] = {
262609,
},
["Atarraya"] = {
262610,
276096,
358642,
},
["Bomba de aceite"] = {
262611,
262615,
},
["Escudo de cruzado"] = {
262617,
},
["Explosión de céfiro"] = {
262619,
262621,
},
["Mantener invocación: Mankrik"] = {
262620,
},
["Cancelar invocación: Mankrik"] = {
262623,
},
["Espíritus elementales"] = {
262624,
262629,
262717,
},
["Vial de ácido"] = {
262625,
284273,
},
["Invocar \"gemelo\""] = {
262633,
},
["Epílogo de la Alianza de Silithus"] = {
262638,
},
["Epílogo de la Horda de Silithus"] = {
262640,
},
["Dejar pasajero"] = {
262643,
},
["Configuración inicial del duelo"] = {
262645,
},
["Robar el sombrero del mercader"] = {
262646,
},
["Bubble Visual"] = {
262650,
},
["Alijo mortífero: Desinvocar anzuelo"] = {
262654,
},
["Forma de pterrordáctilo"] = {
262657,
265524,
},
["The Great Hat Robbery Wrap Up"] = {
262659,
262660,
},
["Invocar a Hank"] = {
262662,
262864,
},
["Expulsado"] = {
262664,
262726,
401505,
446449,
1216693,
},
["Invocar a Barril"] = {
262672,
369354,
},
["La quilla"] = {
262673,
262674,
262677,
262678,
278540,
},
["Tormento psíquico"] = {
262682,
262685,
262693,
},
["Golpe imprudente"] = {
262684,
},
["Robot bum 9000"] = {
262688,
262702,
},
["Gran final"] = {
262695,
262853,
465165,
465167,
466203,
472293,
472294,
1214182,
1214183,
},
["IGC - Suppress Transform Test"] = {
262698,
},
["Hank está cerca"] = {
262705,
},
["Barril está cerca"] = {
262706,
},
["Despliegue de señuelo de Vértigo"] = {
262707,
},
["Alijo mortífero: Invocar sedal"] = {
262709,
262710,
},
["[NOT USED] Summon Gonk"] = {
262711,
},
["Go Fishin' Credit"] = {
262712,
},
["Ormhun Captured - Cosmetic Aura"] = {
262715,
},
["Invocar cría de Gonk 1"] = {
262716,
},
["Invocar cría de Gonk 2"] = {
262718,
},
["Acometida tenebrosa"] = {
262719,
277468,
277523,
},
["Marcar duelista"] = {
262720,
},
["Anvil Captured - Cosmetic Aura"] = {
262721,
},
["Cadena estática de cefirium"] = {
262722,
262725,
},
["Alijo mortífero: Desinvocar sedal"] = {
262724,
},
["Recordando"] = {
262729,
262730,
283185,
283803,
367551,
},
["Detectar jabaespín"] = {
262731,
},
["Kill Credit: Vajera the Huntress"] = {
262734,
},
["Cosmetic - Sleep - Lower Body Anim Kit - Breakable"] = {
262738,
},
["Reparar demoledor"] = {
262740,
262747,
},
["[NOT USED] Summon Blessed Hatchling 1"] = {
262741,
},
["[NOT USED] Summon Blessed Hatchling 2"] = {
262742,
},
["[NOT USED] Summon Blessed Hatchling 3"] = {
262743,
},
["Kill Credit: Place Egg"] = {
262745,
262795,
},
["[NOT USED] Raptors Defend Zajera"] = {
262746,
},
["Desplumando"] = {
262751,
},
["Llave grande"] = {
262753,
262781,
285196,
285197,
},
["Generic - Heart over Head Cast"] = {
262755,
},
["Sin experiencia"] = {
262759,
},
["Casco de minero"] = {
262763,
},
["Pterrordáctilo chillón"] = {
262764,
},
["Cancel Aura - Pterrordax Hatchling"] = {
262765,
262821,
},
["Alertar a los ciudadanos"] = {
262768,
},
["Marcar cría"] = {
262770,
265947,
},
["Esclavizar a los esclavos de guerra trols de sangre"] = {
262776,
},
["¡Desequilibrado!"] = {
262777,
},
["Marcar asiento final"] = {
262778,
},
["Equipar rifle"] = {
262784,
1220876,
},
["[NOT USED] Ping Gonk - Time To Rampage"] = {
262786,
},
["Mountain of Fish Created Credit"] = {
262787,
},
["Cabeza de burbuja"] = {
262790,
},
["Azote mental"] = {
262794,
1215916,
},
["Ormhun elegido"] = {
262796,
},
["Gonk Buff + Vehicle Area Trigger"] = {
262797,
},
["Yunque elegido"] = {
262798,
},
["Abandon Spell"] = {
262803,
},
["Glóbulo succionador"] = {
262804,
262811,
268884,
},
["Repulsión de Gonk"] = {
262805,
},
["Acólita Mali"] = {
262806,
262807,
},
["Solitario: Regreso al nido"] = {
262808,
},
["Invocar a Hareth"] = {
262812,
},
["Kill Credit: Invading Headhunter"] = {
262813,
},
["Invocar a Barry"] = {
262814,
},
["Invocar a Analisa"] = {
262815,
},
["Alimentar dinosaurio"] = {
262816,
266016,
266089,
},
["Invocar cebo marino"] = {
262817,
},
["Invocar custodio"] = {
262825,
269454,
},
["Marcar custodio"] = {
262826,
262830,
},
["Lluvia de peces"] = {
262827,
262828,
},
["Marcar duelista para la final"] = {
262829,
},
["Testigo de Mankrik Poká"] = {
262831,
},
["Abandonar El gran robo del sombrero"] = {
262832,
},
["Rescatar a Pa'ku"] = {
262834,
},
["Activar viaje de Mankrik"] = {
262836,
},
["[NOT USED] Ping Gonk - Boss is Dead"] = {
262843,
},
["General Trigger to Rain of Fish"] = {
262844,
},
["Invocar Bliblotornado"] = {
262855,
},
["Orden de movimiento de torbellino"] = {
262857,
262873,
262874,
267072,
},
["Alliance Wins Point FX"] = {
262858,
311051,
},
["Horde Wins Point FX"] = {
262859,
311040,
},
["Punición mejorada"] = {
262861,
},
["Sostener comida y bebida"] = {
262862,
},
["Base de las sombras"] = {
262863,
},
["Update Phases On Expire"] = {
262867,
},
["Engendro de coloso"] = {
262868,
262870,
},
["Kill Credit Delay"] = {
262877,
262882,
387268,
},
["Lanzar el sedal"] = {
262883,
275232,
275733,
275735,
275749,
},
["Piel maligna"] = {
262885,
},
["Cierra el trato"] = {
262887,
262909,
275235,
},
["Lanzamiento de pluma"] = {
262890,
},
["Anvil Chosen - Quest Complete"] = {
262891,
},
["Anvil Chosen - Clear Quest"] = {
262893,
},
["Lanzamiento de papel"] = {
262894,
},
["Trofeo más preciado: Invocar a Cebo"] = {
262895,
262914,
278522,
},
["Todo listo para saltar"] = {
262896,
},
["Mpf"] = {
262897,
262913,
},
["Trofeo más preciado: Desinvocar a Cebo"] = {
262899,
275603,
278774,
},
["Mpf mpf"] = {
262900,
262901,
},
["Succionar glóbulo"] = {
262908,
262937,
262940,
},
["Marcar guardián de granja de abejas al morir"] = {
262915,
},
["Jani Cache 04 - Wrap Up 01"] = {
262922,
},
["No Movement Spell Aura"] = {
262923,
},
["Marcar a Ancel cuando se descubra la granja"] = {
262927,
},
["Cargar rocas"] = {
262928,
263662,
267664,
1229416,
},
["Escamas regenerativas"] = {
262929,
},
["Jani Cache 05 - Wrap Up 01"] = {
262936,
},
["Residuos tóxicos"] = {
262941,
262942,
},
["No Arc Blade Spell Aura"] = {
262943,
},
["Pisada"] = {
262944,
341581,
},
["Convoca la marea"] = {
262945,
262953,
262957,
262959,
},
["Sintetizar legendario"] = {
262946,
},
["Inyección de azerita"] = {
262947,
},
["Toque"] = {
262948,
},
["Phase Shift - Shrine of Shadra - Clean Up"] = {
262949,
},
["Fase de Yazma"] = {
262950,
},
["Estertor de Shadra"] = {
262951,
262952,
},
["Beso de alabilis"] = {
262960,
},
["Cosmetic - Explosive Timer"] = {
262967,
},
["Cosmetic - Dynamite Fuse"] = {
262969,
},
["Jani Cache 02 - Wrap Up 01"] = {
262975,
266170,
},
["Barrera de sangre"] = {
262980,
322773,
269185,
269281,
322759,
322766,
323482,
329840,
329849,
329852,
373724,
},
["Jani Cache 03 - Wrap Up 01"] = {
262982,
266199,
},
["Invocar Enciclopedia antagónica"] = {
262985,
},
["Invocar Libro de hechizos animado"] = {
262986,
},
["Cosmetic - Grilling"] = {
262988,
},
["Dinamita insuflada con azerita"] = {
262990,
263796,
},
["Antorcha ardiente"] = {
262991,
262992,
268808,
280141,
},
["Torbellino de páginas"] = {
262994,
},
["Animated Spellbook - Totem - Aura"] = {
262996,
},
["Bendición de las profundidades"] = {
262997,
303187,
303189,
303587,
},
["Ping Ancel on Gluttonous Slime"] = {
263001,
},
["Herrería clásica"] = {
263004,
},
["Herrería de Terrallende"] = {
263005,
264436,
264437,
},
["Herrería de Rasganorte"] = {
263006,
264438,
264439,
},
["Herrería de Cataclysm"] = {
263007,
264440,
264441,
},
["Herrería de Pandaria"] = {
263008,
264442,
264443,
},
["Herrería de Legion"] = {
263010,
264446,
264447,
},
["Listen to Ashton Credit"] = {
263011,
},
["Tell Baby Torga to Despawn (DNT)"] = {
263012,
},
["Holding Baby Torga (DNT)"] = {
263013,
289936,
},
["Lleva una moneda"] = {
263014,
},
["Training Dummy - Darkspear Troll Mask 01"] = {
263015,
},
["Training Dummy - Darkspear Troll Mask 02"] = {
263016,
},
["Training Dummy - Darkspear Troll Mask 03"] = {
263017,
},
["Ingenio de la prisión"] = {
263022,
},
["Animated Spellbook - Whirlwind - Area Trigger"] = {
263023,
},
["Remover Lleva una moneda"] = {
263024,
},
["Taking the Loa Road Wrap Up"] = {
263025,
263026,
},
["Mirada fatídica"] = {
263027,
312118,
},
["Sarah Buff Test"] = {
263028,
},
["Cancel Sweeper Aura"] = {
263031,
},
["Conversación: Primer montículo de tierra "] = {
263034,
},
["Cosmetic - MountSpecial (With AOE Target)"] = {
263035,
},
["Rotura de la colmena de Frondarrullo"] = {
263036,
},
["Alimentar azotasangre"] = {
263042,
},
["Eliminar bombas fétidas"] = {
263050,
},
["Void Summon (DNT)"] = {
263051,
},
["Void Dissolve Out W/ Special Script to make invis (DNT)"] = {
263054,
},
["Cosmetic - Plant in Mouth"] = {
263057,
},
["Tótem de cólera explosiva"] = {
263067,
263083,
},
["Cosmetic Teleport"] = {
263071,
263072,
},
["Void Pull (DNT)"] = {
263075,
},
["Cargar escudo"] = {
263076,
},
["Esclavo mental"] = {
263077,
277498,
290743,
298069,
298267,
300054,
},
["Cosmetic Spirit Channel"] = {
263078,
263079,
263081,
263121,
},
["Toxina azotadora"] = {
263080,
389033,
425528,
},
["Cosmetic Boss Channel"] = {
263082,
},
["Canalizar haz de fuego"] = {
263084,
427970,
427988,
},
["Experimentación alquímica"] = {
263086,
264309,
},
["Manipulador de titanes"] = {
263088,
},
["Lleva una bota"] = {
263090,
},
["Sin botas"] = {
263097,
},
["Create Scene"] = {
263099,
263101,
345167,
345177,
},
["Soplete"] = {
263103,
263105,
466906,
466907,
},
["Robar las botas de Nesingwary"] = {
263104,
},
["Grimorio del Otro Lado"] = {
263111,
},
["Llevar pergaminos"] = {
263118,
310753,
328845,
},
["Cosmetic - Unarmed Drumming - Breakable"] = {
263119,
},
["Lanza de cazador"] = {
263120,
},
["Lanzamiento de lanza furiarena"] = {
263122,
},
["Oscuridad ascendiente"] = {
263127,
265451,
265452,
265454,
265530,
265558,
265559,
265560,
267350,
271030,
271032,
271035,
},
["[NOT USED] Summon Rhan'ka"] = {
263130,
},
["Hezrel's mount ride (DNT)"] = {
263133,
267567,
},
["Maestría: Vínculo de espíritu"] = {
263135,
459722,
459726,
},
["Banana gigante (mano derecha)"] = {
263136,
},
["Zulsan's Skull (Head)"] = {
263137,
},
["Hezrel Slam Onto Ground (DNT)"] = {
263147,
},
["Liberar espíritu con grilletes"] = {
263158,
},
["Tótem picopétreo"] = {
263173,
263174,
},
["Abandono de El gran cazado'"] = {
263175,
},
["Picopétreo"] = {
263180,
263185,
263189,
},
["Cargar piedra"] = {
263184,
263203,
298319,
409788,
},
["Flanker's Advantage [NYI]"] = {
263186,
},
["Enter Briarback Kraul Credit"] = {
263192,
},
["Aluvión de minería"] = {
263199,
263211,
},
["Lanza pétrea"] = {
263202,
271579,
1215934,
1215943,
},
["Despertar espiritual"] = {
263204,
392051,
392066,
1270375,
},
["Acceso denegado"] = {
263205,
1257536,
},
["Dardo entumecedor"] = {
263206,
277356,
},
["[NOT USED] Ping Rhan'ka Guardian"] = {
263210,
263273,
},
["Ride Goblin Pummeler (DNT)"] = {
263213,
},
["Barrera tectónica"] = {
263215,
},
["Prisión de la moneda maldita"] = {
263219,
},
["Espíritus"] = {
263222,
},
["Marca del dios de la sangre"] = {
263224,
},
["Sangre pútrida"] = {
263225,
263227,
263334,
269301,
269303,
300965,
},
["Rotura de colmena de aguijarénicos"] = {
263232,
},
["Sable arco"] = {
263234,
},
["Pergamino flotante"] = {
263241,
},
["Empujar recuerdo"] = {
263251,
},
["Lanzamiento de la gesta La extracción de Ventormenta"] = {
263252,
342623,
},
["Conducción"] = {
263256,
263371,
263374,
},
["Escupitajo de esquisto"] = {
263262,
},
["En cuclillas"] = {
263272,
1235022,
},
["Drust King's Shadow kill credit"] = {
263279,
},
["Cosmetic - Cower Breakable"] = {
263280,
},
["Prestando"] = {
263282,
},
["Poderío de sangre"] = {
263284,
},
["Ráfaga de fénix"] = {
263285,
264404,
},
["Espíritus liberados"] = {
263291,
},
["Invocar bestia de mimbre"] = {
263293,
263294,
263299,
},
["Order Blast (DNT)"] = {
263301,
263306,
264650,
284391,
288100,
289154,
289158,
338000,
},
["Abandonar M.I.D.A.S."] = {
263302,
},
["Abandonar meca"] = {
263303,
264649,
264744,
},
["Conversación: Historia del desierto"] = {
263305,
},
["Cháchara aburridísima"] = {
263307,
},
["Credit - Cage Opened"] = {
263308,
},
["Send Event - Rhan'ka Jump Out of Hiding"] = {
263311,
},
["Montar águila"] = {
263312,
273183,
1258004,
},
["Masa ondulante"] = {
263320,
263321,
263326,
271953,
},
["Miel destrozada"] = {
263324,
},
["Conversación: Templo avistado"] = {
263327,
},
["Liberar a Sam Robinson"] = {
263329,
},
["Invocar inundación con grilletes"] = {
263331,
},
["Reino de la muerte - Entrar en fase"] = {
263332,
},
["Cetrería"] = {
263343,
},
["Vacío oscuro"] = {
263346,
391450,
},
["Alarm Bot Location Ping location"] = {
263348,
},
["Disparando..."] = {
263353,
},
["Dar la señal a los cañones"] = {
263356,
},
["Círculo de Elementos"] = {
263357,
275109,
},
["Visual de calor"] = {
263359,
},
["General Trigger 3 to Current Target"] = {
263363,
},
["General Trigger 6 to Current Target"] = {
263364,
},
["Send Event - Spawn Spirits"] = {
263366,
},
["Regurgitación fantasmal"] = {
263367,
263380,
263384,
},
["Recurso"] = {
263369,
1284946,
},
["Tomando un descanso"] = {
263370,
},
["Matriz de poder"] = {
263372,
263418,
263420,
263426,
263433,
274174,
274559,
274566,
},
["Depositar Matriz de poder"] = {
263373,
},
["Fregado parado rompible 01"] = {
263379,
},
["Pulso de alarma de Roboalarma"] = {
263381,
266996,
},
["Kill Credit: Padlock"] = {
263382,
},
["Teletransporte: Mazmorras"] = {
263386,
269934,
},
["Carrerilla en arco"] = {
263389,
263391,
263424,
263425,
263432,
274322,
274342,
},
["Canal de agua"] = {
263390,
269328,
269329,
269330,
269346,
269386,
271314,
277994,
299063,
},
["Kill Credit: Gate"] = {
263392,
},
["Lanzar cuerno"] = {
263398,
},
["Seguir leyendo"] = {
263400,
},
["Vara de fuego"] = {
263401,
267517,
},
["Credit - Cannon Fired"] = {
263402,
},
["Impacto de vara de fuego"] = {
263403,
},
["En espera"] = {
263404,
},
["Crisálida gelatinosa - Despreciado"] = {
263407,
},
["Cosmetic - Hold Mug Kul Tiras Tankard"] = {
263410,
369877,
},
["Piedra color canela"] = {
263411,
},
["Arrojar Matriz de poder"] = {
263416,
},
["Enjambre de langostas - Contador de jugador"] = {
263422,
},
["Trabar la mandíbula"] = {
263423,
},
["Generar langostas"] = {
263428,
263430,
263431,
},
["Cosmetic - Drink Bamboo Mug"] = {
263434,
},
["Fisiología imperfecta"] = {
263436,
273214,
},
["Cosmetic - Eat Sethrak Kebab (Worm)"] = {
263438,
},
["Núcleo eléctrico"] = {
263445,
263448,
},
["Cosmetic - WAHang01 Breakable - With Dead"] = {
263460,
},
["Chain Beam + Shackles"] = {
263464,
},
["Hechizo de misión"] = {
263465,
},
["Grant Wrex Found Credit"] = {
263466,
},
["Alma sacrificada"] = {
263469,
},
["Invocar a Wrex"] = {
263470,
},
["Water Shield (DNT)"] = {
263479,
},
["Invocar criatura"] = {
263480,
263486,
},
["Estallido de reoriginación"] = {
263482,
263503,
263504,
267761,
269439,
273251,
281444,
},
["Invocar alimaña (conejo)"] = {
263488,
},
["Invocar monstruo (baba de miel)"] = {
263490,
},
["Mod Scale -60%"] = {
263498,
},
["Activar conducto"] = {
263499,
1238924,
1238928,
},
["Visual del Pozo de las Sombras"] = {
263500,
},
["Recopilar inteligencia"] = {
263505,
},
["Olacontrol"] = {
263509,
},
["6FX Small Fire Purple (Base)"] = {
263515,
},
["Screen Shake + Knockdown"] = {
263516,
},
["Kill Credit + Update Interactions"] = {
263517,
},
["Interacción con tubería"] = {
263522,
263523,
263524,
},
["Ciudad de oro"] = {
263525,
263526,
291619,
},
["Curve Ball (DNT)"] = {
263528,
},
["Bola curva"] = {
263529,
},
["Bot AI Follow Advert"] = {
263532,
305743,
306160,
307245,
},
["Arremetida veloz"] = {
263533,
},
["Corriente fortalecedora"] = {
263534,
263541,
269641,
269642,
},
["Resguardo de alma"] = {
263535,
310588,
364591,
1250096,
},
["Recolectar tinta"] = {
263538,
263543,
},
["Instrucción cuernoatroz - Espectadores"] = {
263547,
},
["Recolectar tinta - Agarre"] = {
263548,
},
["Invocar mascota de máscara sangrienta"] = {
263549,
},
["Mod Scale -75%"] = {
263551,
},
["Desaparecer medusa"] = {
263559,
},
["Corcel presto"] = {
263560,
},
["Puede jalarse"] = {
263568,
},
["Imposible de matar"] = {
263570,
263572,
},
["Lleva un cartel"] = {
263582,
},
["Tomar comida"] = {
263584,
420252,
420315,
},
["Comida podrida"] = {
263592,
268287,
356482,
359222,
},
["Arrojar comida"] = {
263595,
330968,
348575,
386061,
420253,
420274,
},
["Flagelo maldito"] = {
263596,
},
["Medidas desesperadas"] = {
263601,
300088,
458718,
},
["Machaque maldito"] = {
263604,
},
["¡Emboscada!"] = {
263608,
322055,
322056,
322058,
322059,
332414,
332416,
332417,
1272296,
},
["Invocar kodo de guerra"] = {
263609,
},
["Anim Override"] = {
263611,
263612,
},
["Prerrogativa del rey"] = {
263613,
263615,
},
["Conversación: Raal v Loti"] = {
263614,
263625,
},
["Lobo feroz"] = {
263616,
263618,
263620,
},
["Restaurando gema clamacielos"] = {
263619,
267376,
},
["Cenizas de Theramore"] = {
263623,
},
["Muerte de máscara"] = {
263624,
},
["Resplandor gélido"] = {
263626,
},
["Update Phase Shift and Zone Aura"] = {
263631,
344473,
},
["Avatar del desierto"] = {
263633,
263851,
},
["Soltar comida"] = {
263634,
},
["Tendedero"] = {
263635,
263636,
263637,
},
["General Defensive Passive - Cloth"] = {
263643,
281832,
288257,
290092,
},
["General Defensive Passive - Plate"] = {
263644,
281825,
288261,
290476,
290533,
},
["Quitar comida podrida"] = {
263645,
},
["Maldición de la bruja: Tritón"] = {
263652,
},
["Sangre turbia"] = {
263657,
263659,
263667,
263669,
263688,
265385,
277155,
},
["Kill Credit: Gem Collected"] = {
263663,
},
["Favor de la bruja: Excelencia"] = {
263664,
264815,
},
["Create Totem + Kill Credit"] = {
263666,
},
["Ventilador"] = {
263673,
},
["Tablilla nro. 1 de Sulthis"] = {
263674,
},
["Nutrientes"] = {
263675,
},
["Tablilla nro. 2 de Sulthis"] = {
263676,
},
["Tablilla nro. 3 de Sulthis"] = {
263677,
},
["Tablilla nro. 4 de Sulthis"] = {
263678,
},
["Tablilla de Sulthis"] = {
263680,
},
["Remedio de hierbas"] = {
263681,
},
["Clear Quests"] = {
263683,
},
["Patrón alfa de lanzamiento de bananas"] = {
263684,
},
["Veneno asfixiante"] = {
263685,
},
["Enfermedad mortífera"] = {
263690,
},
["Ciencia de gorila"] = {
263696,
263699,
263702,
},
["Create Whistle + Kill Credit"] = {
263697,
},
["Lanzar banana"] = {
263700,
271645,
370998,
370999,
371043,
374095,
393945,
},
["Cuernoatroz zandalari"] = {
263707,
},
["Favor de la bruja: Entereza"] = {
263708,
264811,
},
["Abandonar canales"] = {
263709,
},
["Cancelar pergamino del destino"] = {
263710,
},
["Maldición de la bruja: Embriaguez"] = {
263721,
264812,
},
["Summon Enraged Water Elemental (DNT)"] = {
263730,
},
["Summon Tortollan Monster  (DNT)"] = {
263733,
},
["Poke Tortollan Summoner (DNT)"] = {
263734,
},
["Cortina de humo"] = {
263744,
306995,
307051,
},
["Cancel Check if all quests are accepted (DNT)"] = {
263747,
263749,
},
["Aparición de misil"] = {
263748,
263755,
311348,
311349,
},
["Barrera de Talanji"] = {
263750,
},
["Carrerrilla en arco"] = {
263751,
},
["Aparición de basura"] = {
263753,
},
["Invocar maestro Ashton"] = {
263760,
},
["Registrando cuerpo"] = {
263761,
},
["Dardo de inoculación"] = {
263762,
},
["Invocar al aprendiz Marten Webb"] = {
263767,
},
["Rotating Ring"] = {
263769,
},
["Cabeza de anillo"] = {
263770,
},
["Sosteniendo cajón"] = {
263771,
299356,
407149,
},
["Presencia intimidatoria"] = {
263781,
288641,
288642,
288644,
288653,
288654,
310392,
},
["AI Cast - Sethrak Cannon"] = {
263782,
},
["General Defensive Passive - Mail"] = {
263784,
281829,
284216,
290393,
295529,
},
["Rugido ominoso"] = {
263789,
},
["Extensión ancestral"] = {
263790,
382732,
},
["Relámpagos ardientes"] = {
263792,
},
["Honey Bear Vignette Chest Credit"] = {
263793,
},
["Control Demolisher Kill Credit"] = {
263798,
},
["Sangría"] = {
263801,
},
["Death Realm Phase In"] = {
263802,
},
["Create Dart + Kill Credit"] = {
263810,
264406,
},
["Cataplasma medicinal"] = {
263811,
},
["Aluvión de flechas"] = {
263814,
},
["Reducción de pérdida de durabilidad"] = {
263815,
},
["Abandonar forma de serpiente"] = {
263816,
},
["Alas vigorosas"] = {
263818,
},
["Elemental de fuego"] = {
263819,
},
["Invocar triciclo de guerra"] = {
263820,
},
["Monta el relámpago"] = {
263821,
289874,
390397,
427337,
1257319,
},
["Incapacitado"] = {
263822,
329508,
465696,
1225131,
1225842,
1301391,
},
["Explosión hinchada"] = {
263824,
},
["AI Cast - Sethrak Banner (DNT)"] = {
263825,
},
["Quemar estandarte de guerra"] = {
263827,
},
["Dorp - Visual Passive"] = {
263828,
},
["Azerite  Beam Channel"] = {
263830,
},
["Favor de la bruja: Ira"] = {
263831,
264814,
},
["Favor de la bruja: Motivación adicional"] = {
263833,
264813,
},
["Aparición de Portavoz de la muerte"] = {
263835,
},
["Mordedura furiosa"] = {
263840,
303183,
},
["Credit - Journal Read"] = {
263842,
263849,
},
["General Defensive Passive - Leather"] = {
263843,
281831,
288254,
288259,
288260,
290270,
},
["Trampa en el piso de servidor de mimbre"] = {
263844,
},
["AI Cast - Sethrak Supplies (DNT)"] = {
263847,
},
["Aguijón tóxico"] = {
263858,
313607,
},
["Escudo de escamas"] = {
263865,
},
["Ira de la naturaleza"] = {
263866,
470478,
474150,
1258976,
},
["Piel de obsidiana"] = {
263867,
306005,
306070,
314803,
314907,
315198,
316651,
},
["Erizar"] = {
263869,
},
["Voluntad de la reina"] = {
263872,
},
["AI Cast - Krolusk Feed"] = {
263875,
},
["Collecting NOT USED"] = {
263876,
},
["Astucia del dragón"] = {
263887,
},
["Paliza frenética"] = {
263889,
263893,
},
["Sujetar"] = {
263894,
272896,
272897,
387987,
387988,
387992,
1268667,
1281793,
},
["Purificación de infección"] = {
263895,
},
["Marmota"] = {
263897,
},
["Cancel Holding Down (DNT)"] = {
263898,
},
["Arañazo filoso"] = {
263899,
},
["Presteza de la serpiente"] = {
263904,
},
["Hendidura tajante"] = {
263905,
},
["El terror del horado"] = {
263906,
},
["Cosmetic - ChannelCastDirected Breakable"] = {
263907,
},
["Cuchilla pulida con azerita"] = {
263909,
263919,
},
["Kill Credit - Writings"] = {
263913,
},
["Aluvión plumífero"] = {
263916,
},
["Blight Visual 1"] = {
263918,
},
["Dureza"] = {
263920,
263921,
},
["Trampa preparada de servidor de mimbre"] = {
263923,
},
["En posición"] = {
263924,
1267149,
},
["Pelaje grueso"] = {
263926,
263934,
},
["Agarre maldito"] = {
263928,
},
["Raíces con púas"] = {
263929,
263930,
263931,
263932,
},
["Send Event: Stage Complete"] = {
263935,
263936,
},
["Lomoblanco"] = {
263938,
263939,
},
["Potenciación arcana"] = {
263941,
276741,
290532,
290579,
298375,
382554,
382558,
382591,
474407,
1254550,
},
["Aguas vivientes"] = {
263944,
},
["Escenario completo"] = {
263948,
263949,
263950,
},
["Invocar leñador atrapado"] = {
263955,
},
["Energías inestables"] = {
263956,
},
["Hadotoxina"] = {
263957,
},
["Un nudo de serpientes"] = {
263958,
263964,
1290029,
1290030,
1290031,
},
["Salva de almas"] = {
263959,
335783,
},
["Velas de amparo"] = {
263961,
264027,
},
["Protección resonante"] = {
263962,
269279,
270568,
339324,
387804,
},
["Healing Zalu'To (DNT)"] = {
263967,
},
["Zalu'To Injured (DNT)"] = {
263969,
},
["Invocar a O'no"] = {
263973,
},
["Desaparición de O'no"] = {
263974,
},
["Latent Fire Power (DNT)"] = {
263976,
},
["Potenciación con azerita"] = {
263978,
270813,
271993,
275765,
295050,
296706,
298725,
298732,
302866,
},
["Oleada venenosa"] = {
263982,
263983,
263985,
263986,
263988,
1287330,
1294654,
1298376,
1298377,
1298378,
1298379,
1298386,
1298388,
1300451,
1300452,
1300453,
1300457,
1300458,
1300459,
1309406,
1309412,
1315241,
},
["Remolino elemental"] = {
263984,
268953,
268954,
268955,
268956,
270667,
},
["Responde mi llamado"] = {
263987,
271681,
271685,
271686,
443444,
},
["Invocación de su cólera"] = {
263990,
},
["Matemática teórica"] = {
263991,
},
["Reubicar"] = {
263992,
263997,
264298,
264300,
354263,
354264,
367351,
417944,
417952,
417954,
418020,
418021,
418022,
427812,
},
["Credit - East Gate Opened"] = {
263993,
},
["Credit - South Gate Opened"] = {
263994,
},
["Credit - West Gate Opened"] = {
263995,
},
["Muerte reptante"] = {
264000,
},
["Francois"] = {
264001,
},
["Cosmetic - UseStanding (Sethrak Crystal) Breakable"] = {
264005,
},
["Dádiva oscura"] = {
264006,
},
["Fuga esencial"] = {
264007,
},
["Zandalar Finale Scenario Launch"] = {
264009,
},
["Skeleton Freeze State"] = {
264011,
264097,
},
["Torrente fluido"] = {
264015,
264016,
454526,
454528,
454529,
454530,
454531,
},
["Aplicar botas"] = {
264018,
},
["Montar raptor"] = {
264019,
267373,
285742,
285743,
286011,
286012,
286020,
286025,
286138,
286139,
286580,
286588,
286971,
},
["Summon Zul'Ajin (DNT)"] = {
264020,
264021,
264231,
},
["Vaina de las mareas"] = {
264025,
268280,
},
["Mantener invocación - O'no"] = {
264030,
},
["Robot médico"] = {
264031,
},
["Enjambre arácnido"] = {
264032,
264033,
264039,
279732,
},
["Montar a Winston"] = {
264036,
},
["Lanzamiento inverso de Montar a Winston"] = {
264037,
},
["Espinas desarraigadas"] = {
264040,
},
["Separación de señuelo sombrío"] = {
264045,
},
["Estabilizar Elemental de magma"] = {
264046,
},
["Revisar"] = {
264048,
326953,
327044,
327861,
355690,
444765,
444766,
},
["Espina infestada"] = {
264050,
},
["Retirar Elemental de magma"] = {
264051,
},
["AI Cast - Spy on Korthek"] = {
264054,
},
["Brutosaurio de la caravana poderoso"] = {
264058,
},
["8.0 PH Reputation - Nazmir"] = {
264060,
},
["8.0 PH Reputation - Zuldazar - FIX FACTION"] = {
264061,
},
["8.0 PH Reputation - Vol'dun"] = {
264062,
},
["8.0 PH Reputation - Tiragarde"] = {
264063,
},
["Grant Clue Credit"] = {
264065,
},
["8.0 PH Reputation - Drustvar"] = {
264066,
},
["King Freeze State"] = {
264068,
},
["8.0 PH Reputation - Stormsong"] = {
264069,
},
["Hachas frenéticas"] = {
264070,
264074,
264075,
},
["8.0 PH Reputation - Tortollan"] = {
264072,
},
["8.0 PH Reputation - Magni"] = {
264073,
},
["8.0 PH Reputation - War Effort - Horde"] = {
264076,
},
["8.0 PH Reputation - War Effort - Alliance"] = {
264077,
},
["Latigazo temible"] = {
264078,
},
["Cosmetic - Thorn State"] = {
264079,
},
["Pergamino misterioso"] = {
264081,
265708,
},
["Cornada tajante"] = {
264084,
},
["Infierno en vida"] = {
264090,
264275,
},
["Gafas para corgi superlujosas"] = {
264091,
},
["Kill Credit: Korthek Meeting"] = {
264093,
},
["Inicio de la escena del cliente"] = {
264095,
},
["Especialista en armas"] = {
264096,
},
["Cabezazo poderoso"] = {
264098,
},
["Speed + Transform"] = {
264100,
},
["Carga ascendiente"] = {
264101,
264102,
264155,
274260,
274261,
313169,
313170,
318068,
},
["Fetiche potenciado con fuego"] = {
264107,
264120,
264142,
},
["Espada oscurecida"] = {
264110,
264111,
},
["Llamas de los antepasados"] = {
264113,
},
["Invocar Demoniovil"] = {
264119,
},
["Electropotencia"] = {
264121,
},
["Soy una cobra"] = {
264124,
},
["Fascinar"] = {
264127,
264204,
},
["Event - First Witch"] = {
264128,
},
["Matar a la bruja"] = {
264132,
264133,
},
["Event - Second Witch"] = {
264134,
},
["Event - Third Witch"] = {
264136,
},
["En combate con otros jugadores"] = {
264139,
},
["Cuernoatroz derrotado"] = {
264143,
264157,
},
["Eslabón abisal"] = {
264147,
264148,
},
["Pergamino de registro"] = {
264149,
},
["_JKL - Scaling Damage Test"] = {
264154,
},
["Cancel Phase Exclusion"] = {
264156,
},
["Aliento putrefacto"] = {
264159,
1215738,
},
["(TEST) Legion Engineering"] = {
264160,
264161,
},
["Dinomancia: cuernoatroz"] = {
264164,
},
["Desaparición de clones personales"] = {
264165,
},
["Burnt (DNT)"] = {
264167,
},
["Undead  Transform (DNT)"] = {
264168,
},
["Escena del patio"] = {
264169,
264171,
},
["Alma chamuscada"] = {
264170,
},
["Núcleo demoníaco"] = {
264173,
267102,
270171,
270176,
},
["Descarga de bruja letal"] = {
264174,
},
["Summon Jin'Tiki  (DNT)"] = {
264175,
},
["Summon Zalu'To (DNT)"] = {
264176,
264228,
},
["Summon Jin'Tiki (DNT)"] = {
264179,
264229,
},
["Summon Zalu'To  (DNT)"] = {
264180,
},
["Sin energía"] = {
264181,
},
["Aguas corrosivas"] = {
264187,
},
["La bendición de Kimbul"] = {
264189,
},
["(TEST) Pandaria Engineering"] = {
264190,
264191,
},
["Ride Raptor (DNT)"] = {
264193,
},
["Fauces putrefactas"] = {
264195,
},
["A todo ritmo"] = {
264198,
272733,
407404,
407405,
461797,
},
["Rebote giratorio"] = {
264199,
},
["Ping Lumberjack"] = {
264203,
},
["Escena ambiente final de Zandalar"] = {
264207,
},
["Alquimia de Terrallende"] = {
264213,
264214,
},
["Poción debilitante"] = {
264216,
264217,
264218,
},
["Alquimia de Rasganorte"] = {
264220,
264221,
},
["Subirse al viejo K'zlotec"] = {
264223,
264839,
},
["Estallido de fuego salvaje"] = {
264224,
264225,
264226,
},
["Cancel All Summons (DNT)"] = {
264227,
264237,
264242,
267568,
270574,
271803,
283180,
283262,
283342,
283400,
283402,
283897,
284756,
285234,
285748,
286111,
287859,
287864,
287867,
288233,
288252,
288255,
288355,
288628,
288664,
288707,
289173,
289969,
289970,
292635,
294028,
298000,
298005,
300729,
305071,
321993,
321994,
322077,
344257,
345379,
345380,
350842,
376336,
376337,
377403,
1226349,
1230294,
},
["[NOT USED] NYI Sethrin Saps OOC Target"] = {
264230,
},
["Modo de ataque"] = {
264232,
},
["Alquimia de Cataclysm"] = {
264243,
264244,
},
["Alquimia de Pandaria"] = {
264245,
264246,
},
["Alquimia de Draenor"] = {
264247,
264248,
},
["Alquimia de Legion"] = {
264250,
264251,
},
["Alquimia kultirana"] = {
264255,
264256,
},
["Detonación babosa"] = {
264257,
},
["Poción de sagacidad de combate"] = {
264276,
},
["Cosmetic - Combat Attack 2HL 02"] = {
264278,
},
["Cosmetic - Sethrak Cleave 2HL - With Impact"] = {
264279,
},
["Force Player Into Seat 4 (DNT)"] = {
264287,
283230,
},
["Force Player Into Seat 1 (DNT)"] = {
264289,
},
["Conversación: Julwaba encontrado"] = {
264295,
},
["Cosmetic - Sleep"] = {
264296,
1225513,
},
["Taxi jabalí"] = {
264303,
},
["Revés salvaje"] = {
264305,
},
["Conversación: Aliados inusuales"] = {
264308,
},
["Colocando distracción"] = {
264310,
},
["Deducción letal"] = {
264311,
},
["Asesino de la Horda"] = {
264314,
},
["Board Vehicle"] = {
264319,
},
["Marcar a Raimond cuando termine la misión"] = {
264322,
},
["Hielo espinoso"] = {
264324,
},
["Summon Invisible Bunny (DNT)"] = {
264329,
},
["Embate de tortuga"] = {
264333,
},
["Mutilado"] = {
264335,
},
["Cosmetic - Attack1H (Target CombatWound)"] = {
264336,
},
["Cosmetic - Attack2H (Target CombatWound)"] = {
264337,
},
["Cosmetic - SitGround and Use - Breakable"] = {
264338,
281130,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Right Hand)"] = {
264339,
},
["Teletransporte: Ubicación inicial"] = {
264340,
},
["Ping Prisoner"] = {
264341,
271978,
272022,
},
["Sethrak lleva saco"] = {
264342,
},
["Kill Credit: Korthek Market"] = {
264347,
},
["Barrido de cola de tigre"] = {
264348,
},
["Thrakne Guardian Spawn - Give Staff to Self"] = {
264356,
},
["[NOT USED] Ping Rak'jani Hatchling Guardian"] = {
264357,
},
["Cabeza parlante de Inora"] = {
264358,
},
["Barrera movediza"] = {
264359,
},
["Agilidad alada"] = {
264360,
},
["Enterrado"] = {
264363,
271121,
299203,
311080,
464851,
1213885,
1285935,
},
["Ascuas"] = {
264364,
407314,
407315,
456311,
1278780,
1291113,
},
["Ascua ardiente"] = {
264365,
346135,
347798,
},
["Wisp Credit"] = {
264366,
},
["Empatía materna"] = {
264368,
},
["Client Scene Start: Korthek Floating"] = {
264370,
},
["Kill Credit: Korthek Spire"] = {
264373,
},
["Kill Credit: West Spire"] = {
264374,
},
["Fragmentación de alma"] = {
264378,
},
["Candelero ardiente"] = {
264379,
264389,
},
["Kill Credit: East Spire"] = {
264380,
},
["Consumir fragmentos"] = {
264384,
264385,
},
["Vulnerable (+200%) a las habilidades de comandantes (encuentro 3; oculto)"] = {
264386,
},
["Fragmento de alma consumido"] = {
264387,
},
["Trampa rúnica"] = {
264390,
353348,
},
["Rompiendo..."] = {
264391,
},
["Fin de Saltarín"] = {
264394,
264398,
264399,
264403,
},
["Talismán espectral"] = {
264396,
},
["Extracción a la fuerza"] = {
264397,
},
["Caparazonazo"] = {
264400,
363729,
},
["Barril añejado"] = {
264401,
264465,
308346,
},
["Dardo venenoso"] = {
264402,
265651,
273119,
327539,
330037,
},
["Relámpago de pináculo del oeste"] = {
264405,
},
["Soldado de la Horda"] = {
264408,
},
["Explosivo persecutor"] = {
264411,
264456,
264476,
},
["Asesino de la Alianza"] = {
264415,
},
["Soldado de la Alianza"] = {
264420,
},
["Cancel Aura: Nullification Barrier"] = {
264423,
},
["Relámpago de pináculo del este"] = {
264426,
},
["Controlador de fijación de guerrero qiraji"] = {
264428,
264701,
},
["Hechizo de ataque"] = {
264429,
},
["Armadura de monalita"] = {
264430,
264519,
},
["Armas de monalita"] = {
264431,
264514,
},
["Herrería kultirana"] = {
264448,
264449,
},
["Armas de plata de tormenta"] = {
264450,
264513,
},
["Armaduras de plata de tormenta"] = {
264451,
264517,
},
["Armaduras de platino"] = {
264452,
264516,
},
["Armas de platino"] = {
264453,
264515,
},
["Encantamiento de Terrallende"] = {
264460,
264461,
},
["Encantamiento de Rasganorte"] = {
264462,
264463,
},
["Encantamiento de Cataclysm"] = {
264464,
264466,
},
["Encantamiento de Pandaria"] = {
264467,
264468,
},
["Encantamiento de Draenor"] = {
264469,
264470,
},
["Encantamiento de Legion"] = {
264471,
264472,
},
["Encantamiento kultirano"] = {
264473,
264474,
},
["Agarre de las profundidades"] = {
264477,
264522,
264526,
336543,
},
["Ingeniería de Terrallende"] = {
264479,
264480,
},
["Ingeniería de Rasganorte"] = {
264481,
264482,
},
["Ingeniería de Cataclysm"] = {
264483,
264484,
},
["Ingeniería de Pandaria"] = {
264485,
264486,
},
["Ingeniería de Draenor"] = {
264487,
264488,
},
["Liberar a Malak"] = {
264489,
},
["Ingeniería de Legion"] = {
264490,
264491,
},
["Ingeniería kultirana"] = {
264492,
264493,
},
["Inscripción de Terrallende"] = {
264496,
264497,
},
["Inscripción de Rasganorte"] = {
264498,
264499,
},
["Inscripción de Cataclysm"] = {
264500,
264501,
},
["Inscripción de Pandaria"] = {
264502,
264503,
},
["Inscripción de Draenor"] = {
264504,
264505,
},
["Inscripción de Legion"] = {
264506,
264507,
},
["Inscripción kultirana"] = {
264508,
264509,
},
["Retroalimentación irregular"] = {
264511,
264512,
},
["[NOT USED] Ping Sethrin + Thrakne Guardians"] = {
264518,
},
["Serpiente cercenante"] = {
264520,
},
["Ping Raimond on Quest Start"] = {
264523,
},
["Extensor ocular de visión nocturna rojo incorpóreo"] = {
264524,
},
["Trampa de metralla"] = {
264525,
264527,
264529,
264531,
},
["Zarcillos contaminantes"] = {
264528,
264530,
264552,
268165,
268166,
268168,
},
["Joyería de Terrallende"] = {
264534,
264535,
},
["Joyería de Rasganorte"] = {
264537,
264538,
},
["Joyería de Cataclysm"] = {
264539,
264541,
},
["Joyería de Pandaria"] = {
264542,
264543,
},
["Joyería de Legion"] = {
264546,
264547,
},
["Joyería kultirana"] = {
264548,
264549,
},
["Fragmento destrozado"] = {
264550,
264551,
393686,
1236704,
1236713,
},
["Attack1H>CombatWound [DNT]"] = {
264554,
391582,
1262593,
},
["Sethrak - 1h Combat Ready (DNT)"] = {
264555,
},
["Golpe desgarrador"] = {
264556,
268007,
},
["Alimentar bebé"] = {
264559,
},
["Salmuera asfixiante"] = {
264560,
264703,
264714,
264773,
266920,
268194,
268196,
},
["Pregonero del pueblo"] = {
264567,
},
["Qiraji Warrior Fixate Controller"] = {
264570,
},
["Sethrak Cannon Aura"] = {
264575,
},
["Peletería de Terrallende"] = {
264579,
264580,
},
["Peletería de Rasganorte"] = {
264581,
264582,
},
["Peletería de Cataclysm"] = {
264583,
264584,
},
["Peletería de Pandaria"] = {
264585,
264586,
},
["Peletería de Legion"] = {
264590,
264591,
},
["Peletería kultirana"] = {
264592,
264593,
},
["Explosión de fuego rápido"] = {
264598,
},
["Barra de posadero"] = {
264605,
},
["Cerveza vigorizante de Puerto Libre"] = {
264608,
264715,
265056,
},
["Montar el viejo K'zlotec"] = {
264610,
},
["Mirada desviada"] = {
264611,
264612,
264614,
},
["Ping Event"] = {
264615,
265378,
},
["Sastrería de Terrallende"] = {
264618,
264619,
},
["Sastrería de Rasganorte"] = {
264620,
264621,
},
["Sastrería de Cataclysm"] = {
264622,
264623,
},
["Sastrería de Pandaria"] = {
264624,
264625,
},
["Sastrería de Legion"] = {
264628,
264629,
},
["Sastrería kultirana"] = {
264630,
264631,
},
["Cocina clásica"] = {
264632,
},
["Cocina de Terrallende"] = {
264634,
264635,
},
["Cocina de Rasganorte"] = {
264636,
264637,
},
["Cocina de Cataclysm"] = {
264638,
264639,
},
["Cocina de Pandaria"] = {
264640,
264641,
},
["Cocina de Draenor"] = {
264642,
264643,
},
["Cocina de Legion"] = {
264644,
264645,
},
["Cocina kultirana"] = {
264646,
264647,
},
["Client Scene - Spire Lightning"] = {
264653,
},
["Pegote fulminante"] = {
264655,
},
["Trotacaminos"] = {
264656,
378002,
},
["El barco entra al calabozo"] = {
264659,
},
["Vendas pútridas"] = {
264660,
264661,
},
["Sed predadora"] = {
264663,
284301,
1213511,
1215617,
1220714,
},
["Corazón del bosque"] = {
264665,
264666,
},
["Círculo de la vida"] = {
264668,
387228,
},
["Mandíbulas fétidas"] = {
264669,
264670,
},
["Don't Fixate Me Aura"] = {
264671,
},
["Arcano ancestral"] = {
264672,
264673,
304048,
},
["Client Scene Start: Korthek Fall"] = {
264674,
},
["Buscallamas"] = {
264675,
264676,
},
["Justicia indiscriminada"] = {
264677,
264685,
264687,
},
["Barco ingresa al calabozo"] = {
264678,
},
["Pisotón violento"] = {
264686,
},
["Colmillo sanguinario"] = {
264688,
},
["8.0 Town Crier - Offhand Goblin Wanted Poster"] = {
264692,
},
["Expulsión pútrida"] = {
264693,
264694,
264697,
264698,
264712,
268231,
},
["Barra temporizadora"] = {
264699,
},
["Escamas fortalecidas"] = {
264705,
},
["Escamas reflectantes"] = {
264706,
},
["Evento de brote"] = {
264708,
},
["Krag'wa"] = {
264709,
274970,
},
["Garras tóxicas"] = {
264711,
264713,
},
["Armor Visual - Grunt - Rank 1"] = {
264720,
},
["Consumo indiscriminado"] = {
264730,
264734,
295440,
295962,
297668,
},
["Guja cargada"] = {
264736,
264745,
},
["Eye Beam Stalker Transform"] = {
264738,
264865,
},
["Habilidad de tiempos de guerra"] = {
264739,
},
["Ride AFMOD (DNT)"] = {
264743,
},
["Festín sanguinario"] = {
264747,
264753,
264757,
},
["Channel Lightning From Staff - DO NOT USE"] = {
264748,
},
["Bálsamo de sanación del M.I.D.A.S.-V"] = {
264754,
},
["Event - Inquisitors Charge"] = {
264758,
},
["Pergamino bélico de intelecto"] = {
264760,
264766,
},
["Pergamino bélico de grito de batalla"] = {
264761,
264767,
},
["Paso de chispa"] = {
264763,
264765,
267287,
},
["Pergamino bélico de entereza"] = {
264764,
264769,
},
["Llega Genn"] = {
264770,
264771,
264772,
},
["Tinta ultramarina"] = {
264776,
},
["Tinta carmesí"] = {
264777,
},
["Tinta viridescente"] = {
264778,
},
["Bendición de Akunda"] = {
264780,
265774,
265775,
265776,
272329,
},
["Tragar agujero"] = {
264794,
},
["Ping Drone"] = {
264806,
},
["Abandonar el M.I.D.A.S.-V"] = {
264810,
},
["General Proc Aura"] = {
264817,
281826,
},
["Favor de la bruja: Selección de potenciamiento general"] = {
264819,
},
["Favor de la bruja: Selección de potenciamiento de motivación adicional"] = {
264821,
},
["Maldición de la bruja: Selección de potenciamiento de daño"] = {
264823,
},
["Conjunto: Placa de defensor Sha'tari"] = {
264826,
},
["Maldición de la bruja: Selección de potenciamiento de ira demorada"] = {
264827,
},
["Maldición de la bruja: Selección de potenciamiento de embriaguez"] = {
264828,
},
["Armor Visual - Grunt - Rank 2"] = {
264832,
},
["Armor Visual - Grunt - Rank 3"] = {
264833,
},
["Kill Credit: Krag'wa"] = {
264834,
},
["Conjunto: Equipo de batalla de los Lobo Gélido"] = {
264835,
},
["Talismán de vinculación"] = {
264836,
264860,
},
["Conjunto: Galas ceremoniales de Karabor"] = {
264837,
},
["Combat Player Damage Check"] = {
264841,
},
["Montar a Pa'ku"] = {
264845,
},
["Celeridad arcana"] = {
264847,
},
["Pináculo occidental activo"] = {
264861,
},
["Pináculo oriental activo"] = {
264862,
},
["Relámpago - Disolver"] = {
264866,
},
["Llevando una poción hedionda"] = {
264870,
},
["Testing Gunpowder (DNT)"] = {
264872,
},
["Cleanup Enraging Vapors"] = {
264873,
},
["Crow's Nest Scope (DND)"] = {
264876,
},
["Mira de Nido del Cuervo"] = {
264877,
264878,
264960,
264961,
264962,
},
["Construcción de horror óseo"] = {
264879,
},
["Muerte estática"] = {
264881,
},
["Dummy Aura: Small Fire"] = {
264882,
},
["Lesser Healing Potion (Not For Combat)"] = {
264883,
},
["Dummy Aura: Medium Fire"] = {
264884,
},
["Dummy Aura: Short Vertical Fire"] = {
264885,
},
["Invocar a Lorash"] = {
264886,
264887,
275297,
},
["Liquidación brutal"] = {
264893,
264906,
264907,
},
["Recolector de monedas magnético"] = {
264894,
},
["Horror óseo"] = {
264895,
},
["Semblante horroroso"] = {
264896,
1255584,
},
["Realmente malhumorado"] = {
264897,
},
["Jump To Dest"] = {
264901,
},
["Aguas en erupción"] = {
264903,
264911,
264912,
264913,
264941,
264943,
265030,
},
["Invocar horror óseo"] = {
264905,
},
["Bienes congelados"] = {
264909,
},
["Soltar cochinillo"] = {
264910,
},
["Trigger Raimond Conversation"] = {
264914,
264915,
},
["Relámpago espiralado"] = {
264917,
},
["Rescatado"] = {
264920,
},
["Mojo de visión de Talanji"] = {
264922,
},
["Mojo de sangre"] = {
264924,
},
["Invocar a Moxi Ganzúa"] = {
264925,
264926,
},
["Water Dissolve In"] = {
264929,
1253646,
},
["Destruir tentáculo"] = {
264930,
},
["Llamar sirviente"] = {
264931,
264936,
},
["Déjame en paz - Completa"] = {
264935,
267122,
},
["Cosmetic - Dragon Stomp"] = {
264937,
},
["AI Aggro VO Tag"] = {
264939,
},
["Arco sethrak"] = {
264946,
},
["Tajo truculento"] = {
264947,
},
["Consume Servant Ping"] = {
264948,
},
["Chispa de titán cosmética"] = {
264950,
},
["Chispa de titán"] = {
264954,
265061,
266470,
267019,
},
["Mira de prontitud de monalita"] = {
264957,
264959,
264964,
264966,
264967,
},
["Monelite Scope of Alacrity (DND)"] = {
264958,
},
["Order Vehicle to Eject All Passengers"] = {
264963,
},
["Ping Flynn Guardian 3"] = {
264965,
},
["Anular dolor"] = {
264968,
},
["Tromba de escarcha"] = {
264969,
264972,
264973,
264986,
264987,
264988,
264989,
264990,
264991,
264992,
264998,
264999,
387652,
387655,
449871,
449873,
1257605,
1257608,
1257614,
1257644,
1259277,
1260307,
1273023,
1273024,
1280104,
1280115,
1280117,
1280118,
1310270,
1310307,
},
["Old God FX"] = {
264974,
264976,
269587,
269618,
274647,
},
["Efecto retrospectivo"] = {
264975,
265459,
},
["Ayuda del soldado"] = {
264982,
},
["Human Corpse Visual"] = {
264983,
265068,
},
["Oración a los loa: Barrera"] = {
264994,
283977,
287465,
287466,
287581,
},
["Hacha de guerra ígnea"] = {
265000,
},
["Azote marino"] = {
265001,
},
["Consumir sirviente"] = {
265002,
},
["Bastón de Bosque del Ocaso"] = {
265003,
},
["Despiadado"] = {
265006,
358588,
358589,
358592,
358596,
358602,
358805,
},
["Signal Gryphons Credit"] = {
265008,
},
["Geyser Cosmetic"] = {
265012,
},
["Cosecha sangrienta"] = {
265015,
265016,
},
["Armor Visual - Axe Thrower - Rank 3"] = {
265017,
},
["Armor Visual - Axe Thrower - Rank 2"] = {
265022,
},
["Archeus"] = {
265025,
},
["Armor Visual - Axe Thrower - Rank 1"] = {
265026,
},
["Fitohoja"] = {
265027,
},
["Summon Taxi"] = {
265029,
},
["Armor Visual - Tauren Warrior - Rank 1"] = {
265033,
},
["Hoja oscura rúnica"] = {
265034,
},
["Elaboración de poción"] = {
265035,
265063,
},
["Garra del sombramántico"] = {
265036,
},
["Armor Visual - Tauren Warrior - Rank 2"] = {
265038,
},
["Armor Visual - Tauren Warrior - Rank 3"] = {
265039,
},
["Objetivo de Enfocar Fuego"] = {
265040,
},
["Sacrificio de sangre"] = {
265042,
265283,
268973,
268978,
269003,
269010,
1306517,
1306549,
1306550,
1306641,
1306657,
},
["Llamar crustáceo"] = {
265044,
265048,
265050,
},
["Orbes abrasadores"] = {
265045,
265047,
265049,
},
["Hidroplaneo"] = {
265051,
},
["Designación de líder bot"] = {
265053,
},
["Sostener flores"] = {
265055,
},
["Hacha curva sangrante"] = {
265057,
},
["Elaborar poción"] = {
265060,
265064,
},
["Dije de servidumbre"] = {
265062,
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
["Susurros de las profundidades"] = {
265077,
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
["Cerveza de Puerto Libre empoderadora"] = {
265085,
265086,
265088,
},
["Incendiary Ammunition (DND)"] = {
265090,
},
["Ofrenda de G'huun"] = {
265091,
265160,
},
["Llamas del profeta oscuro"] = {
265093,
265115,
265120,
265121,
265122,
},
["Frost-Laced Ammunition (DND)"] = {
265094,
},
["Munición escarchada"] = {
265095,
265096,
265100,
265101,
265102,
},
["Varita crepuscular encantada"] = {
265105,
},
["Varita umbría del encantador"] = {
265106,
},
["Cetro de hechicería del encantador"] = {
265110,
265111,
265112,
},
["World PvP Currency"] = {
265114,
},
["Mutacronías temporal inestable"] = {
265116,
283914,
283915,
283916,
348479,
},
["RP Trigger"] = {
265118,
},
["Hoja con la punta envenenada"] = {
265119,
1239237,
},
["Pillar FX"] = {
265123,
},
["Coin Missile 3"] = {
265125,
},
["Infección persistente"] = {
265127,
281080,
},
["Vector omega"] = {
265129,
265130,
265140,
265143,
267158,
267160,
267161,
267162,
267163,
267164,
267165,
267166,
267167,
267168,
267261,
276439,
277764,
277767,
},
["¡Explota!"] = {
265131,
},
["Armada y por explotar"] = {
265132,
},
["Moxi Bomb Comment"] = {
265134,
},
["Teletransporte: Presabrenna"] = {
265136,
},
["Modo investigación de Madrug-A"] = {
265141,
},
["Cosmetic - Mine Armed"] = {
265142,
},
["Explosión invernal"] = {
265146,
396447,
},
["Espirales constrictoras"] = {
265150,
},
["Inclemente"] = {
265152,
},
["Ping Area"] = {
265155,
},
["Francesco Test - Aura"] = {
265156,
},
["Portador de fatalidad"] = {
265162,
},
["Add Warp In Cosmetic"] = {
265164,
},
["Cornada veloz"] = {
265165,
265166,
},
["Cerveza cáustica de Puerto Libre"] = {
265168,
265171,
278467,
},
["Pico Darrow"] = {
265174,
},
["Martillo hielahuesos"] = {
265176,
},
["Aflicción evolutiva"] = {
265178,
},
["Invocar Trituradora"] = {
265179,
265293,
287898,
},
["Invocar tirano demoníaco"] = {
265187,
},
["Summon Shredder Reset Cooldown"] = {
265188,
},
["[DNT] Send Event - RTC Complete"] = {
265191,
},
["Clear Weapons"] = {
265195,
},
["Invocar orbe de sangre"] = {
265196,
},
["Normalidad"] = {
265197,
},
["Periodic Shield Beam"] = {
265198,
},
["Usar remedio"] = {
265199,
},
["Dummy Aura: Large Fire"] = {
265200,
},
["Dummy Aura: Smoke Cloud"] = {
265201,
},
["Palabra sagrada: Salvación"] = {
265202,
},
["Kill Credit Rock Wall"] = {
265203,
},
["Explosivos de Moxi"] = {
265204,
},
["Inmunosupresión"] = {
265206,
},
["Stormwind Burning"] = {
265207,
},
["Gestar"] = {
265208,
265209,
265212,
265215,
266077,
},
["Vuelo de Pa'ku"] = {
265210,
},
["Stage 5 Conversation"] = {
265213,
},
["Stage 7 Conversation"] = {
265214,
},
["Zandalar Finale Scenario - Opening Scene"] = {
265216,
},
["Invocar Roboalarma"] = {
265218,
265411,
},
["Poción energizante"] = {
265219,
},
["Poderío del rey drust"] = {
265220,
},
["Pirosangre"] = {
265221,
265226,
273104,
},
["Fabricación en masa"] = {
265222,
},
["Calabocero"] = {
265223,
},
["Forjada en llamas"] = {
265224,
},
["Whisper Threat List Points0"] = {
265228,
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
["Tell Cleardawn to Move to Gol Osigr"] = {
265242,
},
["Stage 1"] = {
265244,
},
["Teletransporte: Valle Canto Tormenta"] = {
265247,
},
["Quel'Serrar"] = {
265255,
},
["Moxi Magnet comment"] = {
265257,
},
["Rescate de Barbamugre"] = {
265262,
},
["AI Cast - Pterrodax Egg"] = {
265263,
},
["Espada de esprínter"] = {
265266,
},
["Baba cloacal"] = {
265271,
},
["Estallido de fuego demoníaco"] = {
265279,
},
["Géiser de sangre"] = {
265281,
265370,
265928,
277438,
},
["Hoja de infinidad"] = {
265285,
},
["Helm Visual"] = {
265286,
265289,
},
["Jinete del viento"] = {
265288,
265290,
376246,
},
["Liquefy Cancel Cosmetic"] = {
265291,
281103,
},
["[NOT USED] Summon Kiro Guardian"] = {
265298,
265505,
265526,
},
["[NOT USED] Summon Nisha Guardian"] = {
265302,
265500,
},
["Invocar esqueje"] = {
265304,
},
["Invocar planta mala"] = {
265305,
},
["Vis'kag el Flebotomista chamuscado"] = {
265310,
},
["Sombrero de pirata aterrador"] = {
265313,
},
["Quel'Serrar reluciente"] = {
265317,
},
["Surgimiento"] = {
265322,
276688,
316310,
317529,
337265,
337580,
354607,
359996,
367238,
370421,
400141,
409109,
412219,
414870,
426967,
427765,
431366,
432920,
442532,
445720,
448025,
454219,
454897,
457690,
457692,
457694,
463895,
463904,
463918,
466859,
1216960,
1219377,
1219378,
1232783,
1242600,
1290810,
},
["Quel'Serrar bruñido"] = {
265327,
},
["Wrath of Azshara Object"] = {
265329,
},
["Leyendo órdenes de liberación"] = {
265330,
},
["Vis'kag el Flebotomista templado"] = {
265331,
},
["Hocicazo"] = {
265337,
},
["Enjambre de diablillos"] = {
265339,
434474,
434476,
434479,
},
["Entierro deshonrado"] = {
265342,
},
["Horrorizado"] = {
265350,
343024,
346308,
},
["Añublo de sapo"] = {
265352,
265354,
},
["Invocar k'thir"] = {
265355,
},
["Limpiar mácula de Bardoma"] = {
265356,
},
["Engaño turbador"] = {
265358,
265360,
265361,
265363,
265369,
265402,
265437,
281473,
},
["Lamida podrida"] = {
265364,
},
["Sablazo fatídico"] = {
265365,
},
["Estallido de arena"] = {
265367,
275364,
279464,
279465,
},
["Defensa vivaz"] = {
265368,
},
["Golpe enfocado"] = {
265371,
472047,
},
["Cuchilla de las sombras"] = {
265372,
},
["En libertad"] = {
265373,
272117,
289188,
302489,
},
["Arañazo de Kimbul"] = {
265375,
},
["Trampa con garfios"] = {
265377,
1266374,
1266378,
1266381,
},
["8.0 Drustvar - Corlain - Summon Winston (Vehicle) - Blow Whistle - Audio"] = {
265380,
},
["Marching Death Trigger"] = {
265381,
},
["Oración a los loa: Regeneración"] = {
265382,
265647,
},
["Vientos de invierno"] = {
265383,
355724,
355733,
355735,
357348,
359387,
359423,
359424,
359425,
},
["De la muerte surge la vida"] = {
265384,
},
["Zona de dolor"] = {
265386,
},
["Sacrificio ritual"] = {
265387,
279966,
279968,
279972,
279974,
1259785,
1259786,
1259789,
1259794,
1265767,
1270245,
},
["Actitud sacrificatoria"] = {
265389,
},
["Desenfreno cárnico"] = {
265391,
265392,
265393,
},
["Trampas congelantes"] = {
265394,
},
["Warfront NPC"] = {
265395,
265398,
265399,
265400,
266161,
279514,
},
["Sauce petrificado"] = {
265409,
265413,
292823,
292824,
},
["Cortador de la perdición Puño Negro"] = {
265414,
292975,
},
["Sierra de fatalidad de Puño Negro"] = {
265416,
},
["Naga cazador"] = {
265417,
265564,
268597,
273574,
},
["Hoja sombría de Shahram"] = {
265419,
292991,
},
["Sauce goteante"] = {
265420,
265421,
},
["Planos adquiridos"] = {
265424,
},
["Ataque de tiburón"] = {
265430,
},
["Add Shield Block Flat"] = {
265432,
},
["Maldición fulminante"] = {
265433,
265468,
},
["Roiling Deceit Stalker Transform"] = {
265434,
265435,
},
["Kiro Complete"] = {
265436,
},
["Carne hedionda"] = {
265438,
},
["Tintura de poder fraccionario"] = {
265440,
},
["Scatter Shot Protection Aura"] = {
265441,
},
["Tintura de las mareas"] = {
265442,
},
["Tintura de las profundidades insondables"] = {
265443,
},
["Tintura del horizonte vasto"] = {
265444,
},
["Tintura de la resaca"] = {
265446,
},
["Encantamiento de serpientes"] = {
265447,
},
["Permanent Feign Death On Spawn"] = {
265448,
},
["Clonar niño"] = {
265453,
},
["Credit - Ring Looted"] = {
265457,
},
["Idioma gnómico binario"] = {
265460,
},
["Idioma goblin binario"] = {
265461,
},
["Idioma kalimag"] = {
265462,
},
["Idioma lechúcico"] = {
265463,
},
["Idioma múrloc"] = {
265464,
},
["Idioma shath'yar"] = {
265465,
},
["Idioma duende"] = {
265466,
},
["Idioma zombi"] = {
265467,
},
["Rak'jan Ride (DNT)"] = {
265471,
265472,
265548,
273976,
273985,
},
["Idioma shath'yar mod"] = {
265473,
},
["Encantamiento de relámpagos"] = {
265475,
265480,
},
["Summon Finale Vehicle"] = {
265479,
},
["Repulsión violenta"] = {
265481,
},
["Niño en fuga"] = {
265483,
},
["Explosión de Moxi"] = {
265484,
},
["Button Trigger"] = {
265485,
},
["Perímetro infantil"] = {
265486,
280904,
},
["Despawn Kid Ping"] = {
265492,
},
["Ping Trigger Target"] = {
265494,
268863,
},
["Disparar ballesta"] = {
265499,
276657,
329020,
376942,
377722,
},
["Forma de espinas"] = {
265501,
},
["[NOT USED] Summon Vorrik Guardian"] = {
265507,
},
["Vapores de ira cáustica"] = {
265508,
},
["Comer basura"] = {
265509,
},
["Credit - Ceremony Observed"] = {
265513,
},
["A Zandalar"] = {
265516,
265517,
},
["Garra del abismo"] = {
265518,
265520,
265521,
},
["Forma de raptor"] = {
265522,
271899,
283966,
285889,
},
["Invocar tótem de drenaje de espíritu"] = {
265523,
},
["Forma de cuernoatroz"] = {
265527,
284018,
},
["Fauces sangrientas"] = {
265533,
},
["Bilis podrida"] = {
265537,
265538,
265540,
265542,
},
["Stab1"] = {
265545,
},
["Stab2"] = {
265546,
},
["HitReact1"] = {
265547,
},
["Rak'jan Ride, Clear (DNT)"] = {
265549,
273981,
},
["Ping Summons (DNT)"] = {
265550,
284557,
1226332,
},
["Tromba de Vorrik"] = {
265551,
},
["Acometida eléctrica"] = {
265552,
265553,
265555,
},
["Summon Hatchling Questgiver [NOT USED]"] = {
265565,
},
["Arremetida abrumadora"] = {
265566,
270137,
368032,
368034,
368048,
368060,
},
["Augurio oscuro"] = {
265568,
265625,
},
["HitReact2"] = {
265571,
},
["AttackMelee1"] = {
265572,
},
["AttackCast1"] = {
265573,
},
["Revelación del pasado"] = {
265576,
},
["Descarga de burbujas"] = {
265581,
440501,
440502,
},
["Tromba de burbujas"] = {
265582,
440506,
440508,
440509,
445412,
445415,
456780,
456783,
456784,
1243790,
1243792,
1243794,
},
["Zarpa sujetadora"] = {
265583,
},
["Piel de camaleón"] = {
265585,
},
["Placeholder IGC"] = {
265586,
265587,
},
["Abandon WQ"] = {
265588,
265589,
265590,
265592,
},
["Marcador de objetivos"] = {
265593,
408452,
},
["Rocío de veneno"] = {
265594,
265720,
286525,
1216822,
1216825,
1308686,
1308687,
1308690,
},
["Scenario Start FTB"] = {
265595,
342622,
},
["Conversation: Temple Arrival"] = {
265599,
},
["Cosmético: Reclamando lanza"] = {
265600,
},
["Akunda"] = {
265605,
265623,
272212,
272214,
272215,
},
["Credit - Carved Stone Clue Five"] = {
265606,
},
["Llamar jóvenes"] = {
265613,
265616,
},
["Arremetida helada"] = {
265614,
265615,
},
["Barrido dentado"] = {
265618,
},
["Piscina de ahogados"] = {
265621,
265634,
265681,
},
["Fuego cobertor"] = {
265624,
},
["Misiles de agua"] = {
265626,
},
["Summon Vorrik (DNT)"] = {
265628,
},
["Enfermedad de mastín"] = {
265630,
},
["Victoria 1"] = {
265631,
},
["Rak'jan Ride, Clear, No teleport  (DNT)"] = {
265632,
},
["Transformación de cadáver"] = {
265635,
},
["Vapuleo rompehuesos"] = {
265636,
265638,
},
["Victoria 2"] = {
265637,
},
["Disolver cadáver"] = {
265640,
},
["Invocar limpiador"] = {
265641,
},
["Crujido enfermo"] = {
265642,
},
["Interacción de cofre de Maokka"] = {
265643,
},
["Crédito de muerte: Pide ayuda a Pa'ku"] = {
265645,
},
["Voluntad del corruptor"] = {
265646,
},
["Frase codificada"] = {
265652,
265756,
},
["Drenar objetivo"] = {
265653,
},
["Aliento negador"] = {
265654,
265667,
},
["Poder de Krag'wa"] = {
265655,
265657,
},
["Invocar espía"] = {
265659,
307330,
},
["Pacto del corruptor"] = {
265662,
},
["Fango hediondo"] = {
265663,
265665,
},
["¡Se aproxima un limpiador!"] = {
265671,
},
["Orb of Corruption Area Trigger"] = {
265672,
},
["Barra de crecimiento"] = {
265674,
265746,
265762,
265768,
268244,
275583,
275593,
275605,
},
["Varigg - Pasivo visual"] = {
265675,
},
["[DNT] WQ: 50786 General Trigger 3"] = {
265676,
},
["Dagas fugaces"] = {
265679,
329916,
389245,
},
["Maldición de dolor"] = {
265684,
344924,
},
["Desbloqueando"] = {
265685,
343964,
366593,
366600,
366601,
366602,
366603,
366604,
366605,
471160,
471162,
471163,
471164,
471165,
471166,
471167,
471168,
471169,
471170,
471190,
471193,
471197,
471198,
471199,
1281972,
1291564,
},
["Flag Quest and Add Rep"] = {
265692,
},
["Palo hincador"] = {
265699,
},
["Energía de azerita"] = {
265701,
265702,
265703,
267276,
298757,
298758,
298759,
298761,
299677,
299678,
299679,
299680,
300061,
300062,
300063,
300064,
302923,
302924,
302926,
302927,
},
["Sacude la tierra"] = {
265709,
},
["Marcar misión y sumar reputación"] = {
265710,
},
["Aura bloqueadora"] = {
265714,
280066,
314028,
314986,
351822,
362592,
362595,
362596,
362597,
368394,
375608,
409869,
418063,
418645,
426614,
432368,
451262,
1216154,
1219454,
1234032,
1271846,
1291420,
},
["Impacto de mareasangre"] = {
265717,
},
["7.3.5 Boost 110 - Artifact Quest Credit Per Spec [DNT]"] = {
265719,
265727,
265996,
282728,
},
["Prueba abisal"] = {
265728,
},
["Aluvión de granadas"] = {
265729,
265730,
265733,
265734,
265744,
},
["Mod Scale 115%"] = {
265731,
},
["Montura de Vorrik"] = {
265732,
},
["Pulso de corrupción"] = {
265736,
265738,
265740,
429028,
},
["Death Realm Phase Out"] = {
265739,
},
["Drenar esencia de alma"] = {
265741,
},
["Chatarreando"] = {
265742,
},
["Drenar esencia de goliat"] = {
265743,
},
["_JKL - item expansion test"] = {
265745,
},
["[DNT] WQ: 50613 General Trigger 1"] = {
265747,
},
["Cañón devastador"] = {
265751,
265752,
267172,
279516,
279517,
280324,
280325,
288289,
288327,
},
["Orbe recuperado"] = {
265755,
},
["Escupitajo de oro"] = {
265773,
290421,
1306736,
1312104,
},
["Sabor de drenaje de goliat"] = {
265777,
265778,
265779,
},
["Presteza arácnida"] = {
265780,
},
["Racha serpenteante"] = {
265781,
1296536,
1311987,
1311988,
},
["Presencia de azerita"] = {
265782,
288187,
},
["Abrir jaula improvisada"] = {
265784,
},
["Ping Crestfallen Villager"] = {
265785,
},
["Ping Nisha Guardian"] = {
265786,
},
["Alquimia zandalari"] = {
265787,
265788,
},
["Criatura de piedra despierta"] = {
265790,
},
["Tormenta de arena azul"] = {
265794,
},
["Captured Villager Channeled Beam"] = {
265797,
},
["Disolver la tormenta"] = {
265801,
},
["Herrería zandalari"] = {
265803,
265804,
},
["Encantamiento zandalari"] = {
265805,
265806,
},
["Ingeniería zandalari"] = {
265807,
265808,
},
["Inscripción zandalari"] = {
265809,
265810,
},
["Joyería zandalari"] = {
265811,
265812,
},
["Peletería zandalari"] = {
265813,
265814,
},
["Sastrería zandalari"] = {
265815,
265816,
},
["Cocina zandalari"] = {
265817,
265818,
},
["Herboristería de Terrallende"] = {
265822,
},
["Herboristería de Rasganorte"] = {
265824,
},
["Herboristería de Cataclysm"] = {
265826,
},
["Herboristería de Pandaria"] = {
265828,
},
["Herboristería de Draenor"] = {
265830,
},
["Herboristería zandalari"] = {
265836,
267458,
},
["Minería de Terrallende"] = {
265840,
},
["Minería de Rasganorte"] = {
265842,
},
["Minería de Cataclysm"] = {
265844,
},
["Minería de Pandaria"] = {
265846,
},
["Minería de Draenor"] = {
265848,
},
["Minería zandalari"] = {
265854,
267482,
},
["Desuello de Terrallende"] = {
265858,
},
["Desuello de Rasganorte"] = {
265860,
},
["Desuello de Cataclysm"] = {
265862,
},
["Desuello de Pandaria"] = {
265864,
},
["Desuello de Draenor"] = {
265866,
},
["Desuello zandalari"] = {
265872,
267486,
},
["Generic - Spawn Alpha (10%)"] = {
265873,
},
["Potenciar capitán"] = {
265874,
},
["Spy Transform"] = {
265875,
},
["Preparación de mortero"] = {
265884,
},
["Ataque con antorcha"] = {
265889,
},
["Zeth'jir Cannon Aura"] = {
265890,
},
["Corneado hasta la muerte"] = {
265891,
},
["Korthek Finale Scene (DNT)"] = {
265894,
},
["Blood Stain Credit"] = {
265897,
},
["Instantly Despawn Personal Phase (DNT)"] = {
265899,
},
["Atadura"] = {
265901,
265994,
267300,
267302,
268629,
268643,
268645,
1290665,
},
["Teleport for Korthek Scene (DNT)"] = {
265902,
},
["Escalera de cuerda"] = {
265903,
269225,
273849,
277196,
278048,
281151,
284680,
286327,
287427,
288444,
289784,
317555,
},
["Tablón"] = {
265904,
278047,
},
["Emote to Player: Stand var 1"] = {
265907,
},
["Liberar carga"] = {
265911,
325544,
327133,
1293475,
},
["Acumular carga"] = {
265912,
1293464,
1310739,
},
["Client Scene: Exposing Ashvane"] = {
265916,
},
["Client Scene Complete/Cancel"] = {
265917,
},
["Llamado de Lucre"] = {
265923,
},
["Estandarte vulpera"] = {
265929,
},
["Farol con armazón"] = {
265934,
},
["Crear VTT Xiwyllag"] = {
265935,
},
["Ofrecer pescado"] = {
265936,
},
["Chasis reforzado con monalita"] = {
265937,
},
["9.0 Blacksmithing - Crafted Reagent 05"] = {
265938,
},
["9.0 Blacksmithing - Crafted Reagent 06"] = {
265939,
},
["Ratonera"] = {
265941,
},
["Escalofrío incapacitante"] = {
265942,
},
["Credit - Flowers Placed"] = {
265944,
},
["Sobrevestes rituales"] = {
265946,
},
["Dentario"] = {
265948,
},
["Diente de demosaurio serrado"] = {
265950,
},
["Credit - Speak to Lord Waycrest"] = {
265951,
},
["Toque áureo"] = {
265953,
265954,
},
["Ping Roarke on Quest Accept"] = {
265955,
},
["En el descampado"] = {
265960,
},
["Cosmetic - Attack2H (Target CombatWound - Emote)"] = {
265961,
},
["Nivel de energía"] = {
265970,
265971,
265972,
366484,
},
["Inducción"] = {
265974,
265975,
397762,
1290531,
1291817,
1309525,
},
["Pináculo de relámpagos"] = {
265977,
265979,
265986,
265988,
265990,
274006,
1290367,
1290370,
1290378,
1290405,
1290442,
1291597,
1291598,
1291618,
1309413,
1309426,
1309488,
1309491,
},
["Galvanizar"] = {
265987,
1284525,
1284526,
1284527,
1284528,
1284529,
1284530,
1284532,
1284533,
1287199,
1287201,
1290862,
},
["Núcleo de energía"] = {
265989,
313104,
313106,
313107,
},
["Lustre"] = {
265991,
},
["Absorbing Lifeforce (DNT)"] = {
265993,
},
["Engendrar cresas"] = {
265997,
266003,
278437,
278438,
},
["Trueno robado"] = {
266000,
},
["Cargando..."] = {
266002,
},
["Propagar mugre"] = {
266004,
266006,
},
["Azerite Test Missile Chest"] = {
266007,
},
["Cavando..."] = {
266014,
},
["Fuente"] = {
266017,
428001,
},
["Toque del vudú"] = {
266018,
280926,
},
["Chispa caótica"] = {
266022,
325427,
326386,
},
["Explosión de baba"] = {
266023,
324795,
408719,
412483,
412485,
412549,
},
["Olor nauseabundo"] = {
266033,
},
["Hanging Corpse Visual"] = {
266038,
},
["Erupción cloacal"] = {
266039,
266043,
266044,
},
["Aullido motivador"] = {
266047,
},
["Hanging Corpse Rope Visual"] = {
266051,
},
["Grito de tortuga"] = {
266052,
},
["Decaying Corpse Visual"] = {
266057,
266084,
},
["Acechador de tumbas"] = {
266058,
},
["Charged Bolt Protection Aura"] = {
266060,
},
["Repulsión menor"] = {
266061,
352831,
},
["Reset Ping"] = {
266062,
266138,
280243,
319442,
},
["Imagen sombría"] = {
266073,
310662,
310762,
},
["Colocar pescado"] = {
266075,
},
["Invocar chatarra"] = {
266078,
},
["Credit - Lady Waycrest Found"] = {
266085,
},
["Portando una calavera"] = {
266088,
},
["Engendrar gusanos de cadáver"] = {
266090,
},
["Current Eat Target Tracker"] = {
266092,
},
["Jump Nearby Random"] = {
266093,
},
["Add 700 Rep"] = {
266094,
},
["Ordenar a los atacantes que se dispersen"] = {
266096,
},
["Destruir carga humeante"] = {
266098,
},
["Ping Barricade Guard"] = {
266100,
},
["Dormir en hamaca"] = {
266101,
},
["Taxi to the Golden Throne"] = {
266110,
},
["Colecta de armas"] = {
266111,
},
["Burbujas jabonosas"] = {
266112,
},
["Whispering Horror Spawn Cosmetics"] = {
266113,
},
["Escupitajo rocoso"] = {
266114,
266965,
275178,
361052,
1240561,
},
["Combatir"] = {
266116,
},
["Antorcha supercaliente"] = {
266117,
},
["Barrera vorticial"] = {
266119,
266290,
266292,
},
["Susurros distractores"] = {
266127,
},
["Regurgitar sombras"] = {
266130,
},
["Credit - Assassin Boss Killed"] = {
266131,
},
["¡Quémalo!"] = {
266132,
},
["Cuidar huevo"] = {
266133,
},
["Cosmetic - Goblin with a Flamethrower"] = {
266140,
},
["Ritobélico"] = {
266143,
},
["Rope Channel (current target, Chest caster, base target)"] = {
266148,
},
["Azerite Test Missile Bar"] = {
266149,
},
["Haz encantado"] = {
266150,
},
["Bomba de escarcha"] = {
266155,
266156,
266158,
314869,
314874,
386781,
386881,
386910,
390612,
390614,
1260171,
1260194,
},
["Sin cadenas"] = {
266160,
266300,
1266318,
},
["Poder rebosante"] = {
266163,
279634,
281853,
282474,
284517,
284518,
300835,
},
["Derritiendo nieve"] = {
266169,
},
["Clone Player Appearance"] = {
266179,
474022,
},
["Esencia del terror"] = {
266181,
266184,
272829,
},
["Misiles cruzados"] = {
266182,
266186,
284269,
284270,
},
["Fuego alquímico"] = {
266188,
266198,
266211,
},
["Aura de protección de Misiles cruzados"] = {
266193,
},
["Rope Channel (current target, Chest caster, Chest target)"] = {
266195,
},
["Rope Aura (current target, Chest caster, Chest target)"] = {
266197,
},
["AI Cast - Vorrik Release"] = {
266202,
},
["Kul Tiras: Tiragarde Sound; Region: Prison - Sodden Depths - Bloody Explosion Breath"] = {
266205,
},
["Frenesí maligno"] = {
266209,
},
["Invocar joven"] = {
266212,
},
["Cubrirse"] = {
266213,
267048,
267144,
272144,
272564,
},
["Otorgar fuego alquímico"] = {
266214,
266217,
266219,
},
["Eliminar todo"] = {
266215,
266218,
266272,
266274,
267092,
267095,
267097,
267098,
267100,
267145,
267146,
277171,
},
["Ping Juvie"] = {
266221,
},
["Positive Ping"] = {
266222,
267086,
},
["Avatar de Sethraliss"] = {
266223,
1301347,
1302942,
},
["Teletransporte de regreso a la percha"] = {
266224,
267094,
},
["Relámpago oscurecido"] = {
266225,
270464,
},
["Hermandad del duelista"] = {
266226,
266242,
266243,
272354,
272410,
273777,
},
["Area Trigger Visual - Positive 1"] = {
266227,
},
["Area Trigger Visual - Positive 2"] = {
266228,
},
["Raptor zombificado estrafalario"] = {
266229,
},
["Hacha severa"] = {
266231,
},
["Hermandad de duelistas"] = {
266236,
266239,
273180,
273386,
},
["Revés debilitante"] = {
266237,
266240,
266241,
},
["Perturbación sepulcral"] = {
266244,
266247,
266250,
266251,
},
["Completion Ping"] = {
266246,
266254,
272583,
},
["Faro olvidado"] = {
266249,
},
["Invocar esclavista necroimbuido"] = {
266258,
266260,
266264,
266266,
},
["Problemas de confianza"] = {
266259,
},
["Zona de turbulencias"] = {
266261,
},
["Negative Area Trigger Visual"] = {
266262,
},
["Drust King Portal Visual"] = {
266263,
},
["Abrazo maligno"] = {
266265,
},
["Ping Pterro"] = {
266268,
266270,
267088,
267091,
},
["Limpieza de simulador de granja"] = {
266271,
},
["Friendly Unit Monitor"] = {
266282,
},
["Carga viscosa"] = {
266287,
266289,
266293,
},
["El fin del guardián"] = {
266294,
},
["Cosmetic - Goblin Supply Pile"] = {
266295,
},
["Regreso al inicio"] = {
266296,
266297,
267113,
267114,
274187,
},
["Abandonar Sorpresa sáurida"] = {
266303,
},
["Tell Cleardawn and Webb to Move to Ashton"] = {
266305,
},
["Warn Players of Alchemical Fire"] = {
266307,
},
["Lanzallamas patentado de Pantoque"] = {
266310,
266313,
},
["Alma agotada"] = {
266316,
335474,
335737,
},
["Campo de arco voltaico"] = {
266318,
},
["Refrenar"] = {
266319,
334533,
},
["Necroimbuido"] = {
266453,
},
["Lanzando llamas"] = {
266455,
},
["Acquire Alchemist Phase Exclusion Aura"] = {
266456,
},
["Ataque necroimbuido"] = {
266457,
},
["Acquire Alchemist Phase Exclusion Aura Cancel"] = {
266458,
},
["Absorción de azerita"] = {
266461,
267655,
267656,
268340,
270330,
278126,
284976,
284977,
284978,
284979,
},
["Ping Sezahjin"] = {
266462,
},
["Cañonazo"] = {
266464,
},
["Invocar crecimiento óseo"] = {
266468,
},
["Lente mortífero"] = {
266474,
266475,
266478,
266482,
266485,
266489,
266724,
268202,
268203,
},
["Invocar enjambre"] = {
266476,
266477,
316021,
316022,
316023,
316024,
1296473,
},
["Habilidad Invocar enjambre"] = {
266481,
},
["Robar gorro de cocinero"] = {
266484,
},
["Infusión: batalla"] = {
266486,
},
["Explain to Ashton Credit"] = {
266487,
},
["Infusión: intelecto"] = {
266488,
},
["Infusión: entereza"] = {
266490,
},
["Ashton spoken to Credit"] = {
266492,
},
["Hundir"] = {
266495,
},
["Infusión: sabiduría"] = {
266496,
},
["Wisp Visual"] = {
266497,
},
["Fragmento de alma potenciado"] = {
266504,
},
["Garra sajadora"] = {
266505,
289848,
374865,
396476,
1258136,
},
["Restablecer fragmento de alma"] = {
266507,
},
["Capacitancia"] = {
266511,
306873,
1270724,
},
["Consumir carga"] = {
266512,
},
["Asalto coordinado"] = {
266779,
360952,
360969,
361735,
361736,
361738,
377572,
1249769,
1249986,
1249989,
},
["Spawn Silithid Warrior"] = {
266913,
},
["Invocar destrero Valiente"] = {
266914,
},
["Saurid Surprise Wrap Up"] = {
266915,
266916,
},
["Doug Test - Rep Bar"] = {
266919,
},
["Nacido para ser salvaje"] = {
266921,
},
["Montura subadulta"] = {
266922,
},
["Galvanizado"] = {
266923,
},
["Albatros alacieno"] = {
266925,
},
["Sobrecarga de electrochoque"] = {
266927,
},
["No se puede marcar a Benjin"] = {
266928,
},
["Totem Tell Player To Create Area Trigger"] = {
266930,
},
["¡Guau!"] = {
266931,
468449,
1238814,
1241247,
},
["Glóbulos de azerita"] = {
266936,
279955,
279956,
279958,
},
["¡Ya te olí!"] = {
266938,
},
["Barrilazo"] = {
266939,
266940,
266941,
266951,
429117,
429120,
429124,
429128,
429930,
1305749,
1305752,
1310760,
1310761,
},
["Relámpago robado"] = {
266945,
},
["Embestida sañosa"] = {
266946,
266947,
334939,
334942,
334945,
334953,
389054,
389055,
},
["Atavíos dientenegro"] = {
266950,
},
["Atavíos de rata de sentina"] = {
266952,
},
["Llevando a un criminal"] = {
266955,
},
["Tell Cleardawn to go back to Mayor"] = {
266956,
},
["Blood Gate Cinematic"] = {
266958,
266959,
},
["Making Alchemical Fire Failed: Jumping"] = {
266960,
},
["Saurid Quest Invisibility 1"] = {
266961,
},
["Vial de aroma"] = {
266966,
267232,
},
["Infusión de tormenta"] = {
266980,
278583,
},
["Invocar a Cornada"] = {
266983,
},
["Tirar de la cuerda"] = {
266984,
461503,
},
["Estatua derribada"] = {
266987,
266997,
},
["Rayo de estatua"] = {
266990,
},
["Reverse Cast Statue Beam"] = {
266991,
},
["Brawl Intro Conversation"] = {
266995,
281338,
},
["Estallido concentrado"] = {
267000,
267001,
},
["Cuchilla de la falla"] = {
267005,
},
["Cosmetic - SitGround and Cry Breakable"] = {
267006,
},
["Cry (Upper Body) Breakable Effect"] = {
267007,
},
["Sofrenar caballo"] = {
267011,
},
["Impacto de estatua"] = {
267012,
},
["Feign Death With Reverse Death AnimKit After"] = {
267016,
},
["Event - Treadward Appears"] = {
267017,
268000,
},
["Power Bar Test"] = {
267021,
},
["Parras asfixiadoras"] = {
267024,
267039,
},
["Trampa para animales"] = {
267025,
267042,
},
["Flor gigante"] = {
267026,
267043,
},
["Semilla reluciente"] = {
267029,
267040,
},
["Cajón pesado"] = {
267030,
267041,
286791,
},
["Destripado"] = {
267032,
},
["Susurros de poder"] = {
267034,
267037,
},
["Expectorar"] = {
267035,
},
["Puerta derribada"] = {
267036,
267073,
267074,
267075,
267076,
267078,
267679,
267681,
},
["Invocar subadulto"] = {
267046,
},
["Fragmento de falla"] = {
267052,
},
["Sables sombríos"] = {
267054,
270565,
},
["Shadowy Sabers - Visual"] = {
267056,
},
["Void Creature - Whirlwind - Area Trigger"] = {
267061,
},
["Failure: Aura Removal Delay"] = {
267062,
},
["Failure: Aura Cancellation"] = {
267063,
},
["Invocar ser del Vacío"] = {
267065,
},
["Abrir falla inestable"] = {
267067,
},
["Heart of Azeroth Scene (DNT)"] = {
267070,
268798,
},
["Plaga de G'huun"] = {
267080,
267103,
274723,
274725,
},
["Mazo de las mareas"] = {
267081,
276135,
},
["Mover a la arena"] = {
267082,
},
["Mazo de borrascas"] = {
267083,
276123,
},
["Minigame Failure Visual"] = {
267084,
},
["Mazo de profundidades"] = {
267085,
276176,
},
["Baraja de bloqueo"] = {
267087,
276202,
},
["Ping Sub"] = {
267093,
},
["Ping Vulpera Boss Fight Allies - End Fight"] = {
267106,
},
["Poder restablecido"] = {
267107,
},
["Crear Fortaleza: Zandalar"] = {
267109,
},
["Combustión súbita"] = {
267115,
},
["Pasos"] = {
267119,
},
["Acercarse"] = {
267128,
1262747,
1294585,
1294587,
1294588,
},
["Sostener martillo"] = {
267132,
279952,
1265374,
1312024,
},
["Patear botella"] = {
267135,
},
["Invocar Mecazancudo"] = {
267136,
},
["Lluvia de monedas"] = {
267138,
285014,
285027,
285046,
405493,
405616,
405617,
},
["Invocar vehículo pterrordáctilo"] = {
267142,
},
["Invocar a Raal y Ata"] = {
267143,
},
["Aura de Raal"] = {
267147,
267148,
267149,
},
["Desertor encontrado"] = {
267150,
},
["Inspiración oscura"] = {
267157,
274264,
},
["Fauces malignas"] = {
267170,
270569,
},
["Fuerza demoníaca"] = {
267171,
},
["Marca de finalización"] = {
267173,
},
["Tiburón muerto"] = {
267174,
},
["Reacción de niño tortollano"] = {
267175,
},
["SCS - SQL"] = {
267176,
},
["Elemental diminuto en un tarro"] = {
267177,
},
["Colocar incienso"] = {
267184,
355202,
400696,
},
["Misil de lluvia de monedas"] = {
267185,
},
["Cólera del tigre"] = {
267188,
267254,
},
["Tumaturgo Anub'ar - Invocar haz cosmético"] = {
267191,
},
["Spawn Nerubian Caster"] = {
267192,
278194,
278196,
},
["Barril rojo explosivo"] = {
267193,
272708,
},
["Venda de lino de pulverización marina"] = {
267201,
},
["Venda de las profundidades"] = {
267202,
},
["Plagahieles bombarderos"] = {
267211,
267212,
267213,
282248,
},
["Almas sacrificadas"] = {
267214,
272591,
},
["Consumo demoníaco"] = {
267215,
267971,
267972,
},
["Validate Isle 1 Complete"] = {
267219,
},
["Kneel/Use Standing Channel"] = {
267221,
},
["Encantamiento de calma"] = {
267223,
267224,
267225,
},
["N'Zoth Stalker Transform"] = {
267236,
},
["N'Zoth Ability Stalker Transform"] = {
267238,
},
["Recoger pergamino"] = {
267240,
},
["8.0 Carry Planks"] = {
267243,
},
["Zandalar Forever - Closing Scene"] = {
267245,
267247,
283883,
289366,
},
["Despawn Silithid Warrior"] = {
267249,
},
["Bombardeo de nave aérea"] = {
267250,
267289,
267378,
},
["Lanzar azerita"] = {
267252,
},
["Energía del Vacío"] = {
267255,
267260,
283173,
283174,
283179,
285973,
285980,
285982,
286314,
1225836,
1233771,
1233813,
1233998,
1234957,
1235498,
1235514,
1236143,
1236147,
1236149,
1238130,
1238150,
1238151,
1239478,
1239495,
1241895,
1241896,
1242124,
1242126,
1247040,
1253784,
1257097,
1259839,
1259840,
1260263,
1260725,
1261319,
1276169,
1281901,
},
["Terramuro"] = {
267256,
},
["Sujetar botín"] = {
267263,
},
["Arrojar botín"] = {
267265,
},
["Kua'fon"] = {
267270,
301841,
},
["Susurro de Jani"] = {
267272,
},
["Lobo temible mag'har"] = {
267274,
},
["Recuperación de la naturaleza"] = {
267277,
},
["Obstáculo de carro"] = {
267281,
281615,
},
["Derribo de obstáculo"] = {
267286,
},
["Teletransporte al comienzo"] = {
267294,
342669,
},
["Invocar perro fantasmal"] = {
267296,
},
["FTB"] = {
267297,
},
["Regreso de la flota"] = {
267298,
},
["Llamada abismal"] = {
267299,
267304,
267306,
},
["Tabla obstaculizadora"] = {
267307,
},
["Poderío del Vacío"] = {
267312,
1241715,
},
["Maestría: Sentencia del Alto señor"] = {
267316,
},
["Nazmir Template Fix"] = {
267317,
},
["Barcaza kultirana"] = {
267320,
},
["Obstáculo de montón de madera"] = {
267323,
},
["Dado cargado - Maestría"] = {
267325,
267326,
},
["Dado cargado - Celeridad"] = {
267327,
267329,
},
["Dado cargado - Golpe crítico"] = {
267330,
267331,
},
["El fantástico dado de Sweete"] = {
267337,
274835,
},
["Cancelar pergamino de combustión"] = {
267338,
},
["Disparo de Priscilla"] = {
267339,
},
["Soltar"] = {
267343,
346202,
347724,
372454,
},
["Baluarte de Vorrik"] = {
267347,
},
["Cólera de Vorrik"] = {
267349,
},
["Cerveza de rata de sentina"] = {
267351,
281357,
},
["Obstáculo de barril"] = {
267355,
281617,
},
["Fiesteros ratas de sentina"] = {
267358,
},
["Agarre de la Ciudad Sumergida"] = {
267360,
267425,
267442,
267444,
267542,
274556,
278209,
},
["Recarga de Vorrik"] = {
267361,
},
["Comunión velada"] = {
267362,
},
["[NOT USED] Lightning Orb Collector"] = {
267366,
},
["Silencio de los loa"] = {
267369,
},
["Protección del bosque"] = {
267374,
},
["Miel pegajosa"] = {
267375,
267379,
267399,
438980,
438997,
439003,
439005,
},
["Piedra de hogar de Zuldazar"] = {
267381,
},
["Imagen de Lord Canto Tormenta"] = {
267384,
},
["Interactuar (invocar krolusco de Korthek)"] = {
267386,
},
["Sostener taza de mendigo"] = {
267387,
},
["Witch Doctor Summon Visual"] = {
267388,
},
["¡Hora de luchar!"] = {
267389,
},
["Headhunter Summon Visual"] = {
267394,
},
["Berserker Summon Visual"] = {
267395,
},
["Cosmetic Pistol"] = {
267396,
},
["Pavise (DNT)"] = {
267400,
},
["Highlander (DNT)"] = {
267401,
},
["Glándula de veneno ponzoñoso"] = {
267402,
},
["AOE Knockback + Eject All Passengers"] = {
267403,
},
["Haymaker  (DNT)"] = {
267405,
},
["AOE Knockback"] = {
267411,
279950,
},
["Machaque descomunal"] = {
267412,
355806,
1230087,
1230089,
1230091,
1230144,
1231195,
1242095,
1242096,
1242097,
1242822,
1249206,
},
["Cosmetic Missile Transform"] = {
267413,
},
["Teletransportar objetivo hacia el taumaturgo"] = {
267414,
267415,
319517,
},
["Kill Credit to Tap List"] = {
267416,
},
["Carretilla de repollos"] = {
267417,
281626,
},
["Kill Credit AOE"] = {
267420,
},
["Invocar protección de Jangalar para Ben'jin"] = {
267421,
},
["Boss 1 Assist"] = {
267422,
},
["Cradle Baby"] = {
267424,
},
["Cradle Cat"] = {
267426,
},
["Cradle Basket"] = {
267429,
},
["Canalización de brutosaurio"] = {
267431,
},
["Activar meca"] = {
267433,
1213893,
},
["Send Witches on their way"] = {
267436,
},
["Boss 2 Assist"] = {
267437,
},
["Invocar protección de Jangalar para Maka'fon"] = {
267440,
269497,
},
["Hacha serrada"] = {
267441,
407120,
456653,
},
["Montar meca"] = {
267443,
},
["Waycrest Manor - Horde Intro RP"] = {
267446,
},
["JKL - Grow"] = {
267450,
},
["Ride Battle Krolusk - Player (Reverse Cast)"] = {
267451,
},
["Krolusko de batalla"] = {
267456,
272731,
},
["Waycrest Manor - Alliance Intro RP Part 01"] = {
267460,
},
["Luz del protector"] = {
267461,
},
["Erupción putrefacta"] = {
267462,
},
["Muerte por electrocución"] = {
267463,
},
["Waycrest Manor - Alliance Intro RP Part 02"] = {
267469,
},
["Chispas sueltas"] = {
267473,
267483,
267484,
267493,
268598,
271297,
273233,
273234,
273235,
273240,
274564,
274568,
1225638,
},
["Summon Debris Pile (PH)"] = {
267475,
},
["La X indica el lugar"] = {
267481,
333403,
},
["Destruction FX"] = {
267485,
},
["Reflejo gélido"] = {
267487,
267488,
},
["Topografía zandalari"] = {
267490,
},
["Berserker Assist Teleport"] = {
267491,
},
["Explosión de hidromiel"] = {
267492,
267507,
},
["Atravesar barril"] = {
267494,
},
["Dirigiendo"] = {
267497,
324798,
324800,
},
["Creación zandalari"] = {
267498,
},
["Excavando"] = {
267499,
267500,
291447,
315350,
403456,
421122,
421310,
432613,
432620,
464631,
467704,
},
["Cancel Elemental Aura"] = {
267502,
},
["Mil fauces"] = {
267509,
278827,
278830,
278834,
},
["Waycrest Manor - First Boss Defeated (Alliance)"] = {
267510,
},
["Waycrest Manor - First Boss Defeated (Horde)"] = {
267512,
},
["Waycrest Manor - Second Boss Defeated (Alliance)"] = {
267514,
},
["Waycrest Manor - Second Boss Defeated (Horde)"] = {
267516,
},
["Waycrest Manor - Third Boss Defeated (Alliance)"] = {
267518,
},
["Teletransporte de asistencia de médico brujo"] = {
267519,
273050,
},
["Waycrest Manor - Third Boss Defeated (Both)"] = {
267520,
},
["Oleada filosa"] = {
267522,
267523,
},
["La Ciudad Sumergida"] = {
267524,
267525,
},
["Cosmetic - WABound01 (With Shackles) Breakable"] = {
267527,
462839,
},
["Aplicar carga"] = {
267529,
},
["Bendición de la Naturaleza"] = {
267530,
},
["Remolino de sables"] = {
267531,
267533,
272374,
272377,
272397,
},
["Garras de miel"] = {
267532,
},
["Estupefacto"] = {
267534,
},
["Korthek's Lightning Aura"] = {
267536,
},
["Verificar progreso"] = {
267538,
},
["Kill Credit to Player"] = {
267539,
267540,
275739,
275750,
278461,
327938,
327939,
340862,
345221,
1242144,
1242145,
},
["Kul Tiran Cannon Visual"] = {
267541,
},
["Pagar"] = {
267546,
},
["Fondos insuficientes"] = {
267547,
},
["Despertar del Leviatán"] = {
267548,
},
["Enjambre de avispas"] = {
267550,
},
["Presencia divina inquietante"] = {
267552,
268275,
},
["Frenesí de polen"] = {
267553,
},
["_JKL - Item Enchantment Test"] = {
267554,
},
["_JKL - Item Enchantment Test - Enchantment A"] = {
267555,
},
["Aporta municiones"] = {
267561,
},
["Trituradora"] = {
267562,
351976,
},
["Campamento de médicos"] = {
267563,
},
["Gnomo mago"] = {
267564,
},
["Balas de cañón"] = {
267565,
},
["Shredder Credit"] = {
267566,
},
["Waycrest Manor - Waycrests Defeated (Horde)"] = {
267595,
267609,
},
["Disc Boss Phase One Token Dummy"] = {
267596,
},
["Waycrest Manor - Waycrests Defeated (Alliance)"] = {
267597,
},
["Disc Boss Default Token Dummy"] = {
267599,
},
["Disc Boss Phase Mythic  Token Dummy"] = {
267600,
},
["Rejuveneciendo"] = {
267608,
},
["Éxito de logro"] = {
267613,
270325,
333096,
},
["Potenciando rama"] = {
267614,
},
["Baba arrasadora"] = {
267616,
402209,
402212,
402214,
},
["Drenar fluidos"] = {
267618,
334748,
334749,
338690,
},
["Teletransporte: Silithus"] = {
267619,
269799,
453374,
},
["Venganza divina"] = {
267620,
267621,
267975,
},
["AI Cast - Destroy Suppression Gate"] = {
267623,
},
["Destruir puerta de represión"] = {
267624,
},
["Surging Darkness Energy Bar"] = {
267625,
267629,
},
["Marca de ceniza"] = {
267627,
},
["Mansión Tarjasenda - Acercamiento de Gorak Tul"] = {
267628,
},
["Misiones de mundo de Magni"] = {
267630,
},
["Kill Credit: Iron"] = {
267632,
275921,
},
["Arrebatar"] = {
267633,
},
["Caparazón salobre"] = {
267634,
},
["Introducción de Nazmir completa"] = {
267635,
},
["Ritual de tormenta"] = {
267636,
267640,
267644,
271037,
},
["Portal sombrío - Visual"] = {
267638,
},
["Quemar corrupción"] = {
267639,
1311956,
},
["Invocar falla sombría"] = {
267641,
},
["Misiles orgánicos"] = {
267643,
267646,
},
["Fragmento sombrío"] = {
267645,
},
["Absorbiendo azerita"] = {
267647,
268335,
269702,
269704,
277418,
284236,
},
["Knollden se une a la pelea"] = {
267651,
267652,
},
["Grix trabajando en la forja"] = {
267653,
},
["Muerte de fungimántico"] = {
267654,
},
["Contagio impuro"] = {
267657,
267659,
267660,
},
["Grix trabajando en el yunque"] = {
267658,
281608,
},
["Llamando peón"] = {
267661,
},
["Depósitos de hierro"] = {
267662,
267773,
282551,
},
["Portal: Zuldazar"] = {
267663,
268778,
271204,
299895,
},
["Velocidad vital"] = {
267665,
},
["Arremetida de Knollden"] = {
267668,
267670,
},
["Transformación cosmética de misil"] = {
267669,
},
["Vientos de guerra"] = {
267671,
269214,
270675,
},
["Corrección de plantilla de Nazmir"] = {
267673,
},
["Garras de espinas"] = {
267676,
},
["Niebla cegadora"] = {
267682,
},
["Venas de azerita"] = {
267683,
270673,
270674,
283311,
460944,
},
["Conversación de fin de persecución"] = {
267689,
},
["Ruinas gigantes"] = {
267690,
},
["Cabeza parlante de Priscilla 1"] = {
267691,
},
["Cabeza parlante de Priscilla 2"] = {
267692,
},
["Cabeza parlante de Priscilla 3"] = {
267693,
},
["Waycrest Manor - Lady Waycrest Approach Conversation"] = {
267694,
},
["Cargar balas de cañón"] = {
267695,
273601,
275815,
},
["Waycrest Manor - Gorak Tul Defeated"] = {
267696,
},
["Activador de área de alcance de arena 100 m/80 m"] = {
267699,
},
["Mirada de G'huun"] = {
267700,
275160,
},
["Protección de alcance"] = {
267701,
},
["Crédito de Clonk"] = {
267703,
},
["Crédito de Fixi"] = {
267704,
},
["Crédito de Kane"] = {
267705,
},
["Crédito de Klause"] = {
267706,
},
["Abrir ataúd"] = {
267758,
271290,
1316958,
1316960,
},
["Mácula"] = {
267759,
273677,
},
["Advertencia de protección de largo alcance"] = {
267760,
},
["Hacha espantosa"] = {
267762,
},
["Descarga maldita"] = {
267763,
},
["Luchar"] = {
267764,
},
["Enseñar taxinodo: Ferry - Estación Oriental"] = {
267765,
},
["Vacío salobre - Cosmético básico"] = {
267766,
},
["Ritual de momificación"] = {
267770,
267834,
},
["Agregar temporizador de Nova de las sombras"] = {
267776,
267777,
},
["Activador de área de alcance de arena 70 m/50 m"] = {
267779,
},
["Misil de celeridad arcana"] = {
267780,
},
["Xun Xun Question Credit"] = {
267781,
},
["Choque sagrado"] = {
267782,
271992,
272906,
289941,
295680,
451906,
458211,
},
["Rebosante de esencia"] = {
267784,
281186,
},
["Disparo atroz"] = {
267786,
},
["Golpe esterilizador"] = {
267787,
},
["Corrupción de azerita"] = {
267788,
267921,
268351,
271960,
272044,
272174,
275981,
276067,
},
["Bote de remos kultirano"] = {
267794,
270468,
271202,
277551,
},
["Disparo ardiente"] = {
267796,
},
["Advertencia de autodestrucción"] = {
267804,
},
["Bot AI Regroup Advert"] = {
267808,
},
["Red de defensa"] = {
267810,
267821,
267831,
267832,
267833,
279687,
279692,
1270741,
},
["Cosmetic Dark Etching"] = {
267811,
267812,
},
["Huésped sanguíneo"] = {
267813,
268099,
268103,
},
["Ocupante del primer cuarto"] = {
267814,
},
["Finalidad oscura"] = {
267815,
267816,
268074,
269507,
},
["Ocupante del segundo cuarto"] = {
267817,
},
["Estallido cortante"] = {
267818,
},
["Ocupante del tercer cuarto"] = {
267819,
},
["Canción de Nahjeen"] = {
267822,
},
["Herida de azerita"] = {
267823,
285629,
},
["Rasgar alma"] = {
267824,
},
["Cosmetic - WAHang01 (With Shackles) Breakable"] = {
267827,
},
["Botella de Zauljin"] = {
267828,
},
["Establecer mapa de piedra angular: Matorral Corazón Oscuro"] = {
267835,
1237297,
},
["Repulsión de derrumbe"] = {
267837,
},
["Marcar como enemigo"] = {
267843,
},
["Comprobar presencia de enemigos"] = {
267844,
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
["Yelmo reciclado"] = {
267876,
},
["Portal: Boralus"] = {
267877,
268969,
281400,
288621,
299651,
},
["En camino"] = {
267879,
},
["Sanaheridas"] = {
267880,
269085,
270677,
},
["Aura espiritual"] = {
267881,
},
["Alivio concentrado"] = {
267882,
272258,
272260,
},
["Salvador"] = {
267883,
269108,
270679,
441149,
441150,
441151,
},
["Calma vigorizante"] = {
267884,
272275,
272276,
272428,
272436,
},
["Recuperación efímera"] = {
267886,
272570,
272572,
289362,
},
["Resguardo de presteza"] = {
267888,
267890,
267891,
267902,
1248689,
1271317,
},
["Portentos benditos"] = {
267889,
271818,
271843,
280052,
},
["Crecimiento sinérgico"] = {
267892,
272089,
272090,
272091,
272092,
272093,
272094,
272095,
},
["Ping Bilgewater"] = {
267893,
},
["Arrojar dinamita"] = {
267895,
273385,
},
["Hendidura entorpecedora"] = {
267899,
},
["Dynamite Trigger"] = {
267900,
},
["Bendición de ladoférreo"] = {
267901,
},
["Resguardo reforzante"] = {
267903,
267904,
267905,
267952,
268186,
272001,
272002,
},
["Zombie Appear (DNT)"] = {
267906,
267908,
267909,
267910,
},
["Corazón de Azeroth"] = {
267913,
268338,
271170,
271184,
271378,
275824,
275825,
275828,
277253,
277282,
277286,
277287,
277293,
277336,
277384,
277412,
277413,
277419,
277442,
280027,
283189,
285628,
285630,
285649,
285651,
285657,
292125,
292126,
292136,
295053,
296709,
301991,
302869,
302908,
305260,
305270,
311981,
471443,
1264161,
1264163,
},
["Succionar calapinoso"] = {
267917,
267918,
},
["Guardián eterno"] = {
267922,
267923,
269351,
269361,
},
["Descanso eterno"] = {
267924,
},
["Pergamino de lomocuero"] = {
267925,
},
["Alpha Flagging Area Trigger Script"] = {
267927,
},
["Bastón"] = {
267928,
},
["Prepárate"] = {
267930,
1262603,
},
["Resguardos defensivos"] = {
267931,
},
["Partida de ferry"] = {
267932,
},
["Cosmetic Lord Waycrest Knockdown"] = {
267937,
},
["Ping Miranda"] = {
267939,
},
["Urok Dreadtick Burst (DNT)"] = {
267940,
},
["Maculado"] = {
267944,
274148,
},
["Reiniciar defensas"] = {
267957,
},
["Llamado de los muertos"] = {
267958,
267959,
346084,
357205,
},
["Siguiente túnel de viento: Este"] = {
267967,
},
["Siguiente túnel de viento: Oeste"] = {
267968,
},
["Esencia entrelazada"] = {
267979,
},
["Aura protectora"] = {
267981,
},
["Mirada protectora"] = {
267982,
},
["Invocar a príncipe Malchezaar"] = {
267986,
},
["Invocar sátiro illidari"] = {
267987,
},
["Invocar can del averno sañoso"] = {
267988,
},
["Invocar Ojos de Gul'dan"] = {
267989,
},
["Invocar terror del Vacío"] = {
267991,
},
["Invocar plagahiel"] = {
267992,
},
["Invocar can oscuro"] = {
267996,
},
["Disolución de Portal abisal"] = {
268002,
272443,
281311,
},
["Trepar muro"] = {
268003,
},
["Mutación bífida"] = {
268008,
},
["Electrocutado"] = {
268021,
291534,
355683,
358168,
396553,
396556,
413567,
1231544,
1235615,
1238947,
1240378,
1261905,
},
["Depósitos de hierro - Se pueden recoger"] = {
268026,
},
["Mareas de alivio"] = {
268030,
},
["Abandona a Krag'wa el Terrible."] = {
268032,
},
["Canasta cunera"] = {
268034,
268057,
268058,
268060,
268083,
},
["Vainas de esporas persistentes"] = {
268035,
268062,
268068,
278708,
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
["Almas ardientes"] = {
268045,
268047,
},
["Agregar afijo de piedra angular: Reforzando"] = {
268049,
},
["Ancla de vinculación"] = {
268050,
268059,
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
["Teletransporte a Nazmir"] = {
268064,
274186,
},
["Cancel Summons (DNT)"] = {
268066,
284562,
284607,
287445,
287452,
},
["Mantenimiento del espíritu de Torga"] = {
268069,
},
["Tell Cesi to Move into Cove"] = {
268073,
},
["Aura de apatía"] = {
268077,
268080,
},
["Purga purificadora"] = {
268089,
268095,
269051,
269057,
279200,
},
["Comulgar"] = {
268094,
424689,
424696,
424748,
424749,
424884,
424885,
427386,
427396,
430931,
436699,
},
["Error - Demasiado hierro"] = {
268096,
},
["Error - No hay hierro que recoger"] = {
268101,
},
["X-P1051V0"] = {
268128,
268282,
},
["Refresco Kaja'Cola"] = {
268129,
268130,
},
["Tamaño reducido"] = {
268131,
284168,
289574,
396234,
401074,
465157,
},
["Fuerza menguante"] = {
268140,
268144,
},
["Cleanup Rope Cannnon"] = {
268153,
},
["Carry Treasure Chest (Zandalari, Iron)"] = {
268158,
},
["Amarrar cañón"] = {
268167,
},
["Tormento del ritual"] = {
268170,
268672,
},
["Ritual atormentador"] = {
268171,
268673,
},
["Carry Gold Nugget (Large)"] = {
268172,
},
["Tentáculos de corrupción"] = {
268174,
},
["Atracador del Vacío"] = {
268175,
},
["Explosión eólica"] = {
268177,
},
["Carry Statue (Mogu Golden)"] = {
268179,
},
["Resguardo de presteza menor"] = {
268183,
268184,
},
["Spritzer helado"] = {
268185,
280604,
1214776,
},
["Percebe salobre"] = {
268191,
},
["Ritual del viento"] = {
268195,
274440,
297981,
298006,
},
["Catarata salobre"] = {
268197,
},
["Corrupción adherente"] = {
268198,
},
["Eclosionar huevos verdes"] = {
268199,
},
["Eclosionar huevos marrones"] = {
268200,
},
["Leer pergaminos"] = {
268205,
},
["Portal siniestro"] = {
268208,
},
["Presenciar una visión del pasado"] = {
268209,
268369,
268370,
268371,
},
["Resguardo reforzante menor"] = {
268211,
268212,
},
["General Trigger 'A\" (Self and Summons - 50 Yds)"] = {
268213,
},
["Cadena rocosa"] = {
268215,
},
["Ride Vehicle"] = {
268221,
273368,
275201,
275701,
276783,
276788,
276789,
276796,
276799,
276801,
278246,
278445,
278448,
278449,
278450,
278452,
279845,
279846,
280929,
280930,
282828,
283406,
283807,
283851,
283852,
283853,
283854,
284609,
285832,
289030,
289080,
289085,
289086,
289087,
289331,
289332,
290169,
307344,
368031,
},
["Cavar en la arena"] = {
268225,
},
["Carry Treasure Chest (Zandalari, Gold)"] = {
268227,
},
["Flagelo carmesí"] = {
268230,
},
["Recording Location"] = {
268232,
},
["Choque electrizante"] = {
268233,
},
["Explosión biliar"] = {
268234,
},
["Murciélago mensajero nazmani"] = {
268235,
268410,
},
["Tormenta rompebarcos"] = {
268236,
268239,
268242,
},
["Grito penetrante"] = {
268240,
1214144,
1214213,
},
["Contramaestre Jamboya"] = {
268241,
},
["Haz defensivo de Uldir"] = {
268245,
268253,
269827,
274921,
275228,
275432,
275441,
275445,
277717,
277742,
277961,
277973,
280436,
281412,
281642,
281644,
},
["Arena exterior"] = {
268247,
268269,
},
["Summon Stalker that Pings Summoner"] = {
268249,
},
["Phase 1"] = {
268250,
},
["Phase 2"] = {
268251,
},
["Invocar engendro de G'huun"] = {
268262,
268266,
268268,
271813,
},
["Herida de azerita grande"] = {
268267,
},
["Acorde desgarrador"] = {
268271,
268278,
},
["Wracking Bolt Ping"] = {
268272,
},
["Machaque profundo"] = {
268273,
268276,
268279,
},
["Arrojar comida podrida"] = {
268274,
},
["Fuerza de pureza"] = {
268286,
},
["Recuperando placas de soldados"] = {
268295,
},
["Morder al intendente"] = {
268297,
},
["Cambio de piel"] = {
268301,
1307117,
},
["Start Wave Event"] = {
268302,
},
["Cadencia discordante"] = {
268306,
268307,
268308,
},
["Oscuridad interminable"] = {
268309,
1241188,
},
["Favor del clamavendavales"] = {
268311,
268314,
281651,
},
["Disfraz cambiante"] = {
268312,
274305,
},
["Devoración de raptor"] = {
268313,
},
["Ráfaga de miel"] = {
268316,
},
["Destrozar mente"] = {
268317,
},
["Toque del ahogado"] = {
268322,
312537,
},
["Vuelo de los abejorros"] = {
268330,
268331,
268333,
268334,
},
["Cosmetic - WAHang01 (With Shackles + Chain) Breakable"] = {
268342,
},
["Estasis cristalina"] = {
268343,
},
["Supresión de azerita"] = {
268345,
},
["Salto de escape"] = {
268346,
269036,
272418,
},
["Cinta"] = {
268349,
},
["Furia del mar"] = {
268350,
},
["NLC Game Object Test"] = {
268360,
},
["Carga minera"] = {
268361,
268362,
268363,
268364,
268365,
280454,
418807,
418808,
},
["¿Vuela?"] = {
268372,
},
["Volar es difícil"] = {
268374,
},
["Detectar pensamientos"] = {
268375,
},
["Dark Young Summon Cosmetics"] = {
268381,
},
["Tentacle  Summon Cosmetics"] = {
268382,
},
["Ping Dread Captain"] = {
268383,
},
["Abandon Quest: Out Like Flynn"] = {
268384,
},
["Restos contagiosos"] = {
268385,
268387,
},
["Activar extractor"] = {
268389,
285835,
285853,
},
["Cleanup Water Bucket"] = {
268390,
},
["Asalto mental"] = {
268391,
296537,
},
["Pesca en arena"] = {
268395,
},
["Reverse Cast Ride Vehicle, Seat 3"] = {
268396,
},
["Template Secondary Stat Proc"] = {
268399,
},
["Template Secondary Stat Buff"] = {
268400,
},
["Template Primary Stat Proc"] = {
268401,
},
["Template Primary Stat Buff"] = {
268402,
},
["Montar bote de desembarco"] = {
268407,
272323,
},
["Cañón de mano de Disparo reductor"] = {
268409,
},
["Disparo reductor"] = {
268411,
},
["Máxima potencia"] = {
268415,
268417,
473214,
473227,
},
["Cañón de arena"] = {
268422,
},
["Bote de desembarco - Eyectar"] = {
268425,
},
["Vehicle - Switch to Seat 7"] = {
268426,
},
["Invocar a Victoria"] = {
268430,
},
["Gancho de agarre"] = {
268431,
286595,
286596,
286605,
286613,
286615,
286621,
286622,
286623,
286624,
286625,
291506,
292714,
292717,
292718,
292720,
292721,
292722,
295024,
308846,
308847,
308848,
308849,
311764,
311765,
313061,
313062,
313063,
324239,
324240,
324247,
324295,
324301,
324314,
324315,
324335,
324351,
333850,
335208,
335210,
347315,
347316,
347317,
347318,
347320,
347323,
347324,
347325,
347326,
347333,
347341,
352421,
352423,
352424,
404206,
404213,
404217,
404241,
406258,
406840,
406863,
407116,
408009,
408744,
412025,
413679,
413684,
413688,
413689,
413944,
414430,
414431,
414449,
431348,
439630,
441186,
441189,
441191,
441192,
441748,
458196,
458201,
458246,
459343,
464410,
470109,
474539,
1227011,
1241672,
1247581,
1259932,
},
["Fortificación de azerita"] = {
268435,
270658,
270659,
},
["Ballesta de Puñotormenta"] = {
268436,
},
["Semblante impasible"] = {
268437,
270117,
270654,
},
["Vibraciones benéficas"] = {
268439,
},
["Corazón elemental resonante"] = {
268441,
},
["Range Check Prevention"] = {
268442,
},
["Salva siniestra"] = {
268443,
268927,
268928,
268933,
268940,
268944,
273557,
273558,
273560,
273561,
273660,
273661,
273662,
273663,
279568,
324417,
339162,
},
["Protocolo de reparación de emergencia"] = {
268444,
1214708,
},
["Arrojar cubo"] = {
268448,
},
["Añublo persistente"] = {
268450,
},
["Comienzo de ola 1"] = {
268451,
},
["Shrapnel Ping"] = {
268457,
272604,
},
["Sed de aventura"] = {
268462,
},
["Sed de tesoros"] = {
268464,
},
["Descarga de posesión"] = {
268465,
268470,
268486,
},
["Sed de brebaje"] = {
268468,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 01"] = {
268471,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 01"] = {
268472,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 02"] = {
268476,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 02"] = {
268477,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 03"] = {
268478,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 03"] = {
268479,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 04"] = {
268480,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 04"] = {
268481,
},
["Invocar escoltados"] = {
268482,
},
["Arrojar tronco"] = {
268483,
},
["Equipar máscara"] = {
268485,
},
["Viejo Muerdehuesos"] = {
268490,
},
["Subirse a la caravana"] = {
268492,
},
["Poción volátil"] = {
268494,
284059,
},
["Piqueta"] = {
268499,
277865,
},
["Veneno de víbora"] = {
268501,
268552,
356730,
},
["Semilla de tormenta del ancestro"] = {
268503,
273936,
},
["¡Hora del té!"] = {
268504,
},
["Campanilla de vendavales"] = {
268506,
268518,
},
["Negociación de poder"] = {
268507,
268519,
},
["Reliquia de los creadores"] = {
268508,
268520,
},
["Zambullida en el lodo"] = {
268509,
268526,
},
["Melodía de la sirena"] = {
268512,
268528,
},
["Defensor del pueblo"] = {
268514,
},
["Espora temible"] = {
268516,
268524,
},
["Intimidatrols"] = {
268521,
},
["Kelpling del primalista"] = {
268522,
325687,
},
["Barrera de sonido"] = {
268531,
268532,
314323,
314332,
314384,
},
["Falta de anhelo"] = {
268533,
268534,
},
["La estrella del espectáculo"] = {
268535,
268536,
},
["Relámpago embotellado"] = {
268544,
},
["Exposición"] = {
268546,
268547,
347142,
},
["Orgullo de grifo"] = {
268550,
},
["Bote de aceite vivo"] = {
268553,
268554,
},
["Jarrón de miel luminoso"] = {
268557,
268558,
},
["Cuentas de ritual de Rikal"] = {
268566,
268567,
},
["Impedir la huida"] = {
268582,
},
["Información interactuable"] = {
268585,
},
["Combo de sables"] = {
268586,
268587,
268589,
268590,
268591,
269503,
1303205,
},
["Pasos largos"] = {
268594,
270621,
270653,
},
["Baluarte de las masas"] = {
268595,
270655,
270656,
270657,
309366,
},
["Piel de gemas"] = {
268596,
270576,
270579,
},
["Presteza vampírica"] = {
268599,
269238,
269239,
270652,
434028,
434029,
},
["Autosuficiencia"] = {
268600,
270660,
270661,
309352,
},
["Visión del maestro"] = {
268602,
268603,
},
["Catalizador goblin"] = {
268607,
},
["PH Crit Buff - Nazmir"] = {
268608,
},
["Manipulador de potencia"] = {
268609,
268610,
},
["Veneno dentebilis"] = {
268611,
},
["Maldición de entomorfeo"] = {
268612,
},
["Magia de moscásito"] = {
268613,
},
["Marejada de vudú"] = {
268616,
268617,
},
["Frenesí de diemetradón"] = {
268619,
268620,
},
["PH Verse Buff - Zuldazar"] = {
268621,
268622,
},
["Bomba de humo del ocupante del primer cuarto"] = {
268625,
},
["Invocar taladrador"] = {
268626,
},
["Reina roja - Primer cuarto"] = {
268631,
284585,
},
["2nd Room Occupant Smoke Bomb"] = {
268634,
},
["3rd Room Occupant Smoke Bomb"] = {
268636,
},
["Red Queen - Room Two"] = {
268637,
},
["Red Queen - Room Three"] = {
268638,
284592,
},
["Fracaso de comprobación de combate"] = {
268639,
},
["Comprobación de combate"] = {
268640,
},
["Lanzaenjambres ranishu"] = {
268642,
269038,
},
["Comprobación de combate aprobada"] = {
268644,
},
["Wave 2 Start"] = {
268646,
},
["Enjambre ranishu"] = {
268647,
},
["Encender luz"] = {
268648,
},
["Furia de tormentas"] = {
268653,
268654,
268655,
268656,
268657,
268658,
268659,
268660,
268662,
268663,
268671,
270129,
270130,
270131,
276914,
276915,
276917,
},
["Quemar canoa"] = {
268666,
},
["Portal al más allá"] = {
268674,
268685,
318534,
},
["Wave 3 Start"] = {
268675,
},
["Estallido del Vacío"] = {
268686,
276301,
312617,
457031,
1236697,
1236869,
1239776,
1245588,
1245935,
1247164,
1252375,
1258979,
1261223,
1280886,
1281340,
},
["Caña de arenopesca"] = {
268692,
},
["Revelación de Zul"] = {
268693,
268738,
},
["Invocar oveja negra"] = {
268694,
},
["Alimentar hiena"] = {
268695,
268802,
},
["Ofrecer chuchería"] = {
268696,
},
["Cancel Summon: Black Sheep"] = {
268697,
},
["Engendrar pólvora"] = {
268698,
},
["Hub Tour Conversation 04"] = {
268699,
},
["Sismo furioso"] = {
268702,
268704,
},
["Trigger Dive Bomb"] = {
268711,
},
["Bolsa de bombas"] = {
268712,
268713,
271171,
},
["Bombardeo en picada"] = {
268715,
268717,
272046,
272055,
346481,
346486,
347228,
364547,
364548,
364637,
377513,
377516,
377520,
377523,
377524,
377742,
377743,
449522,
449524,
449640,
449644,
449650,
1216463,
1216464,
1216683,
1216684,
1216685,
1216733,
1218081,
1218094,
1266366,
1279233,
1294655,
},
["Subirse al bote de Jamboya"] = {
268716,
268881,
},
["NOT USED"] = {
268719,
272714,
276704,
276706,
306207,
319936,
319939,
323410,
325023,
327888,
327890,
327892,
327894,
330020,
330061,
330074,
332167,
333908,
339972,
340112,
340116,
423037,
438768,
460616,
},
["Bote de Jamboya"] = {
268720,
},
["Seat 1 Jamboya's Boat"] = {
268726,
268729,
},
["Summon First Mate Jamboya Guardian"] = {
268731,
},
["Send Event - Pirates Swim to Boat"] = {
268733,
},
["Descompuesta"] = {
268734,
268735,
268736,
273078,
277206,
277215,
459443,
},
["Ataque de la Horda"] = {
268750,
275098,
},
["Desaparecer a Victoria"] = {
268751,
},
["Enemigo a la vista"] = {
268756,
268758,
268769,
},
["Conversation: Enter Harbormaster's Office"] = {
268759,
},
["_JKL - Spawn Spell Test"] = {
268760,
},
["Torrente arremolinado"] = {
268768,
268779,
},
["Saltar de la nave"] = {
268770,
},
["Catalejo de la Capitana siniestra"] = {
268771,
},
["Despawn Victoria & Taelia"] = {
268773,
},
["Artillería inestable"] = {
268774,
268963,
268976,
268986,
268995,
269015,
},
["Armadura de batalla amani"] = {
268776,
},
["Portal: Sala de Comunión"] = {
268780,
},
["Eyectar capitán del barco"] = {
268784,
},
["Transmutar: enemigo en pegote"] = {
268791,
268797,
},
["Cargar saco de granos"] = {
268799,
279563,
1232067,
},
["Conversation: First Dirt Pile Removed"] = {
268806,
},
["Martillo espiritual"] = {
268807,
268809,
268813,
268825,
},
["Mutación inestable"] = {
268810,
408788,
409876,
},
["Drustvar Dungeon WQ Controller"] = {
268814,
},
["Sangre enriquecida con azerita"] = {
268815,
},
["Canal de azerita"] = {
268817,
},
["Sablazo veloz"] = {
268818,
},
["Aura aterradora"] = {
268819,
},
["Leap 01"] = {
268820,
},
["Waycrest Manor - WQ Conversation 01 (Alliance)"] = {
268823,
},
["Waycrest Manor - WQ Conversation 02 (Alliance)"] = {
268824,
},
["Aliento rejuvenecedor"] = {
268826,
268848,
269498,
},
["Waycrest Manor - WQ Conversation 03 (Alliance)"] = {
268827,
},
["Sangre de mis enemigos"] = {
268828,
268836,
},
["Waycrest Manor - WQ Conversation 01 (Horde)"] = {
268829,
},
["Consiguiendo leche"] = {
268830,
276716,
},
["Waycrest Manor - WQ Conversation 02 (Horde)"] = {
268832,
},
["Sonando"] = {
268833,
279725,
308582,
309575,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
353440,
1266314,
},
["Conversation: Cyrus Scene"] = {
268834,
},
["Waycrest Manor - WQ Conversation 03 (Horde)"] = {
268835,
},
["Dolencia oscura"] = {
268837,
},
["Mochila de dinamita"] = {
268838,
},
["Ordeñado"] = {
268840,
},
["Temp Phase Aura (DNT)"] = {
268841,
},
["¡Cabra equivocada!"] = {
268845,
},
["Sable reverberante"] = {
268846,
473261,
},
["Desaparecer a Taelia"] = {
268847,
},
["Navegación versátil"] = {
268852,
268854,
268855,
268856,
268878,
268879,
},
["Clon de sangre corrupta"] = {
268853,
268871,
268875,
279675,
279694,
},
["Ala presta"] = {
268857,
268873,
},
["Waycrest Manor - WQ Conversation 03 Outro (Horde)"] = {
268859,
},
["Waycrest Manor - WQ Conversation 03 Outro (Alliance)"] = {
268860,
},
["Visual Test Dummy"] = {
268862,
},
["Waycrest Manor - WQ Conversation 02 Outro (Horde)"] = {
268864,
},
["Cañón de fuerza"] = {
268865,
268872,
},
["Waycrest Manor - WQ Conversation 02 Outro (Alliance)"] = {
268866,
},
["Activador de botón"] = {
268867,
340508,
362860,
},
["Ping Jamboya Guardian"] = {
268868,
},
["Waycrest Manor - WQ Conversation 01 Outro (Horde)"] = {
268869,
},
["Waycrest Manor - WQ Conversation 01 Outro (Alliance)"] = {
268870,
},
["Bridge FX"] = {
268874,
},
["Puente"] = {
268876,
},
["Mente estimulada"] = {
268880,
},
["Jamboya's Treasure (On Boat)"] = {
268882,
},
["Toca la flauta"] = {
268883,
268885,
333270,
409872,
},
["Rugido escalofriante"] = {
268886,
},
["Navegación célere"] = {
268887,
268888,
268893,
268894,
268895,
268897,
},
["Paquete de Marie recogido"] = {
268889,
},
["Navegación maestra"] = {
268898,
268899,
268900,
268901,
268902,
268903,
},
["Navegación letal"] = {
268904,
268905,
268906,
268907,
268908,
268909,
},
["Navegación robusta"] = {
268910,
268911,
268912,
268913,
268914,
268915,
},
["Oscuridad ascendente"] = {
268916,
274730,
275084,
275925,
297822,
297872,
297875,
297880,
306765,
306766,
306767,
},
["Invocar al contramaestre Jamboya"] = {
268920,
274170,
},
["Recoger tesoro"] = {
268929,
},
["Salto sísmico"] = {
268932,
268936,
273654,
273656,
320789,
390826,
392087,
392088,
435454,
435455,
435461,
435510,
435511,
435512,
435729,
435731,
435733,
435757,
435758,
435762,
1215242,
1303323,
1303324,
1303325,
1303326,
1303327,
1303328,
},
["First Mate Jamboya Spawn - Treasure Check"] = {
268937,
},
["Quartermaster Tulmac Spawn - Treasure Check"] = {
268939,
},
["Jukanga the Snitch Spawn - Treasure Check"] = {
268941,
},
["Gunner Bosanya Spawn - Treasure Check"] = {
268943,
},
["Invocar al intendente Tulmac"] = {
268946,
274181,
},
["Defender la retaguardia"] = {
268947,
},
["Invocar a la artillera Bosanya"] = {
268957,
274185,
},
["Invocar a Jukanga el Soplón"] = {
268961,
274183,
},
["Plantando semillas"] = {
268962,
398599,
418615,
},
["_BUG - Revert Across Schemas With Clobber"] = {
268964,
},
["Red de lino de pulverización marina"] = {
268965,
268982,
},
["Red de las profundidades con garfios"] = {
268966,
268983,
},
["Zarpa terránea"] = {
268967,
268970,
268974,
},
["Carry Gold Nugget (Large) - Anim Kit Upper Body"] = {
268968,
},
["Tótem segaalmas - Periódico"] = {
268977,
269074,
},
["Tótem segaalmas"] = {
268980,
269060,
269084,
},
["Secuencia de cañón"] = {
268981,
286326,
286387,
},
["Poción de carnificación"] = {
268985,
},
["Entrada al Campamento Tardoviento"] = {
268992,
},
["Los esqueletos se unen a los vulperas"] = {
268997,
},
["Alma iluminada"] = {
268998,
309608,
},
["Rama del fuego fardo"] = {
268999,
},
["Defender la izquierda"] = {
269000,
},
["Defender la derecha"] = {
269004,
},
["Controla el cañón"] = {
269008,
},
["Descarga eléctrica masiva"] = {
269009,
},
["Invocar carne"] = {
269013,
269018,
269019,
269020,
269024,
269025,
269026,
269027,
},
["Defend Active Aura"] = {
269016,
},
["Miel cristalizada"] = {
269017,
},
["Despertar del Vacío"] = {
269021,
269094,
269095,
269097,
294176,
294191,
294196,
},
["Canalizando"] = {
269022,
333966,
336283,
336309,
336312,
338617,
339283,
339313,
340069,
350817,
359491,
374474,
384952,
443309,
463255,
1285407,
1298321,
1298404,
1314419,
},
["Salpicadura de engendro de raptor"] = {
269023,
},
["Aura de guardián Cyrus"] = {
269028,
},
["Despejen la cubierta"] = {
269029,
},
["Aura de guardián de Genn"] = {
269030,
},
["Artillería pesada"] = {
269040,
273322,
273710,
273715,
273716,
273718,
273720,
273721,
277965,
280933,
280934,
441960,
441990,
442362,
442421,
442440,
442452,
442531,
464212,
},
["Clon de jugador"] = {
269041,
269042,
361669,
},
["Tiro abrasador"] = {
269047,
269048,
269052,
269053,
269061,
269070,
},
["Find Cyrus Objective Complete"] = {
269054,
},
["Visual de prelucha de Dazar"] = {
269055,
},
["Zul en forma de las sombras"] = {
269058,
},
["Jamboya's Treasure (On Land)"] = {
269059,
},
["Llave maestra de monalita"] = {
269062,
269064,
},
["Pergamino de la llave maestra"] = {
269063,
269065,
280493,
},
["Momia sumergida en oro"] = {
269066,
},
["Ritual de sombras"] = {
269067,
269076,
269078,
269079,
269081,
},
["Bomba de mojo bomba-sandi"] = {
269068,
269069,
},
["Momia espiritual"] = {
269071,
269075,
},
["Cólera de Viq'Goth"] = {
269073,
277527,
277528,
277529,
277534,
277535,
},
["Zul->Dazar Shadow Channel"] = {
269077,
},
["Reclutado"] = {
269083,
282559,
289954,
},
["Misil de Latigazo del vacío"] = {
269098,
},
["Vara de las mareas"] = {
269101,
269102,
269277,
269307,
276701,
278788,
},
["Quest Bang - Zone Choice Map"] = {
269105,
274053,
1235365,
},
["Scouting Map - Choice Complete"] = {
269106,
},
["Patear nido"] = {
269109,
367358,
367407,
367408,
367409,
},
["Orb of Corruption Soak Visual"] = {
269113,
269114,
269117,
},
["Cosmetic Missile Transform (Lady Waycrest)"] = {
269118,
},
["Escudo de plasma miniaturizado"] = {
269120,
},
["Cosmetic Beguiled"] = {
269121,
},
["Encantamiento de cinturón: Escudo de plasma miniaturizado"] = {
269123,
},
["Lanzar piqueta"] = {
269125,
269127,
420695,
421037,
421042,
421043,
421046,
460288,
460289,
460290,
},
["Encantamiento de cinturón: Escudo de plasma miniaturizado."] = {
269126,
},
["Cosmetic Beguiling Villager Channel"] = {
269128,
},
["Carga acumulada"] = {
269129,
1215761,
1215770,
1215774,
},
["Dominamentes antiguo"] = {
269131,
269309,
},
["Bonebeak Egg Trigger"] = {
269141,
},
["Adam's Clone Test"] = {
269147,
},
["Llamado de los caídos de Stromgarde"] = {
269148,
269152,
269161,
269165,
269166,
269167,
269171,
269173,
269280,
269283,
269284,
269285,
269286,
269287,
269288,
269322,
},
["Llevar fardo de heno"] = {
269149,
},
["Cosmetic - Lloyd with Leonard"] = {
269150,
},
["Cosmetic Witch Frog Usage"] = {
269151,
},
["Viajar a Vol'dun"] = {
269154,
273827,
},
["Amarrar mina marina"] = {
269156,
},
["Animar estado de Zul"] = {
269157,
},
["Invocar conejito de tobogán"] = {
269160,
},
["Hacha dentada"] = {
269169,
293089,
},
["Cosmético - Despegue de Osprey"] = {
269175,
},
["Marcar huevos"] = {
269178,
},
["Efecto de portal: Zuldazar"] = {
269181,
292890,
},
["Traslocador titánico"] = {
269183,
295439,
318381,
318384,
},
["Proyector de horrores holográficos"] = {
269186,
},
["Client Scene: A Nation Divided"] = {
269191,
},
["Invocar Bruto"] = {
269197,
},
["Invocar Lanzahachas"] = {
269198,
},
["Invocar Chamán"] = {
269199,
278964,
},
["Invocar Incursor lobo"] = {
269200,
},
["Crear Alfazaque"] = {
269202,
},
["Pulverizador de fuego"] = {
269206,
269486,
},
["Corte cosmético"] = {
269213,
},
["Abandonar: 51170"] = {
269215,
},
["Lumbre cosmética"] = {
269216,
},
["Alimentar a Rakataka"] = {
269219,
269223,
},
["Invocar a Gallywix"] = {
269224,
},
["Musgo estelar humeante"] = {
269229,
271196,
},
["Salto de cazador"] = {
269230,
269231,
269232,
270500,
270502,
270503,
277802,
277804,
277805,
1221676,
1303039,
1303155,
1310473,
1314883,
1314884,
1314885,
},
["Insuflar relámpagos"] = {
269234,
269237,
},
["Remando (estribor)"] = {
269236,
269240,
},
["Entrégate al Vacío"] = {
269242,
1261423,
1261442,
},
["Bastión del honrado"] = {
269245,
},
["Remando (babor)"] = {
269246,
},
["Andre Zaren"] = {
269263,
},
["Cancelar Andre Zaren"] = {
269264,
},
["Runa vantus: Taloc"] = {
269268,
269276,
},
["Runa vantus: MADRE"] = {
269269,
269405,
},
["Runa vantus: Zek'voz"] = {
269270,
269407,
},
["Runa vantus: Devorador fétido"] = {
269271,
269408,
},
["Runa vantus: Vectis"] = {
269272,
269409,
},
["Runa vantus: Zul"] = {
269273,
269411,
},
["Runa vantus: Mythrax"] = {
269274,
269412,
},
["Runa vantus: G'huun"] = {
269275,
269413,
},
["Discípulo de Vol'zith"] = {
269289,
},
["Atrapado en una trampa para osos"] = {
269290,
},
["Apariciones sangrientas"] = {
269291,
269292,
},
["Cosmético - Trampa armada"] = {
269294,
},
["Evento compartido"] = {
269296,
},
["Espadachín"] = {
269297,
438036,
},
["Pulverizador de aceite"] = {
269304,
269306,
331140,
331143,
331158,
331159,
},
["Contaminante"] = {
269308,
270627,
},
["Adiós de Keula"] = {
269311,
},
["Descarga sagrada"] = {
269312,
331811,
337085,
441392,
470230,
1263892,
1277361,
1297824,
},
["Explosión final"] = {
269313,
269314,
269315,
},
["Caballo"] = {
269316,
},
["Invocar lobo de montar"] = {
269317,
},
["Cubierto de aceite."] = {
269319,
},
["Vuelo al Altar de Putrefacción"] = {
269323,
},
["Crédito de misión: Copia de seguridad AdE"] = {
269326,
269327,
},
["Recolectando madera"] = {
269331,
},
["Invocar antárbol"] = {
269333,
},
["Doug Test - Client Scene Test"] = {
269337,
},
["Cancelar - Ayudante de Keula"] = {
269339,
},
["Escupitajo abrasivo"] = {
269340,
},
["Tomar la iniciativa"] = {
269343,
},
["Invocar Triciclo"] = {
269348,
},
["Invocar a todos"] = {
269350,
},
["Brasero"] = {
269353,
},
["Aura de guardián de Triciclo"] = {
269354,
},
["Aura de guardián de Eitrigg"] = {
269356,
},
["Aura de guardián de Gallywix"] = {
269358,
},
["Muerte por aliento de ácido"] = {
269359,
},
["Efecto de piso"] = {
269362,
269363,
},
["Cosmético de festín podrido"] = {
269364,
},
["Vuelo a Zul'jan"] = {
269365,
},
["Devorar festín"] = {
269367,
},
["Rugido letal"] = {
269369,
334708,
},
["Malabares con cuchillos"] = {
269370,
},
["El festín marca a Raal"] = {
269371,
},
["Cancelar aura de exclusión de fase mayor de jefa bruja"] = {
269374,
},
["Aura de exclusión de fase mayor de jefa bruja"] = {
269375,
},
["Controlador del patrón de púas"] = {
269377,
},
["Noche larga"] = {
269379,
269380,
270611,
389781,
},
["Efecto de creación de puente"] = {
269388,
},
["Cubierto en llamas"] = {
269397,
390914,
},
["Llevar festín"] = {
269398,
},
["Puerta Profunda"] = {
269399,
269419,
},
["Colocar festín"] = {
269400,
},
["Charco de aceite"] = {
269401,
},
["Manning a Cannon"] = {
269403,
},
["Feast Ping Revelers"] = {
269404,
},
["Cleanup Event"] = {
269410,
},
["Vapor siseante"] = {
269417,
},
["Purga corrompida"] = {
269418,
},
["Guanteletes de placas de Combatiente honorable"] = {
269421,
269422,
269423,
},
["Botas de placas de Combatiente honorable"] = {
269424,
269425,
269426,
},
["Espiral del vacío"] = {
269427,
},
["Fire Puddle - UNUSED"] = {
269428,
},
["Gryphon Ride Periodic Energize Trigger"] = {
269436,
},
["Gryphon Grip Periodic Controller Aura"] = {
269437,
},
["Gryphon Ride Grip Aura"] = {
269438,
},
["Incendiario"] = {
269440,
309983,
},
["Sujeción firme"] = {
269442,
356151,
},
["Ojo de Sethraliss"] = {
269443,
1225647,
1225650,
1225651,
},
["Grebas de placas de Combatiente honorable."] = {
269444,
269446,
269447,
},
["Corcoveo de grifo"] = {
269445,
},
["Guardarrenes de placas de Combatiente honorable"] = {
269448,
269449,
269450,
},
["Guardabrazos de placas de Combatiente honorable"] = {
269451,
269452,
269453,
},
["Recoger Matriz de poder"] = {
269455,
},
["Escudo de Combatiente honorable"] = {
269458,
269459,
269460,
},
["Alfanje de Combatiente honorable"] = {
269464,
269465,
269466,
},
["Azotacubiertas de Combatiente honorable"] = {
269470,
269471,
269472,
},
["Faca de Combatiente honorable"] = {
269476,
269477,
269478,
},
["Arma de asta de Combatiente honorable"] = {
269479,
269480,
269481,
},
["Cazador de mapirosas"] = {
269482,
277376,
277396,
277402,
277433,
278562,
},
["Hoguera"] = {
269483,
315334,
315335,
398818,
},
["Polimorfia: Planta"] = {
269485,
271013,
},
["Domador de potros"] = {
269491,
},
["Tirar de las riendas"] = {
269492,
368621,
},
["Cañón destruido"] = {
269494,
},
["Víctima de red selvática liberada"] = {
269499,
},
["Conversation and Summons"] = {
269500,
},
["Rata volátil"] = {
269501,
},
["Botines de cuero de Combatiente honorable"] = {
269516,
269517,
269518,
},
["Guanteletes de cuero de Combatiente honorable"] = {
269519,
269520,
269521,
},
["Leotardos de cuero de Combatiente honorable"] = {
269522,
269523,
269524,
},
["Guardarrenes de cuero de Combatiente honorable"] = {
269525,
269526,
269527,
},
["Guardabrazos de cuero de Combatiente honorable"] = {
269528,
269529,
269530,
},
["Botines de malla de Combatiente honorable"] = {
269531,
269532,
269533,
},
["Guanteletes de malla de Combatiente honorable."] = {
269534,
269535,
269536,
},
["Leotardos de malla de Combatiente honorable."] = {
269537,
269538,
269539,
},
["Guardarrenes de malla de Combatiente honorable"] = {
269540,
269541,
269542,
},
["Guardabrazos de malla de Combatiente honorable"] = {
269543,
269544,
269545,
},
["Arco de Combatiente honorable"] = {
269552,
269553,
269554,
},
["Tormento de tormentos"] = {
269555,
},
["Hilo de hechizo emplumado"] = {
269558,
279184,
},
["Hilo de hechizo discreto"] = {
269559,
279183,
},
["Explosión de mina terrestre"] = {
269560,
278944,
306209,
313667,
390578,
},
["Ataduras del destino"] = {
269561,
270649,
270650,
},
["Teletransporte a Gorak Tul"] = {
269562,
},
["Porcentajes de salud de Dazar"] = {
269563,
},
["Triciclo de guerra"] = {
269564,
269868,
},
["Explosión de madera (pequeña)"] = {
269565,
},
["Camino de sanación"] = {
269567,
},
["Gracia del asediador"] = {
269570,
},
["Beber copa kultirana"] = {
269572,
281876,
},
["Teletransporte a Sala del órgano"] = {
269573,
},
["Abandon Q:51229"] = {
269574,
},
["Invocar Elementalista Hierro Negro"] = {
269575,
},
["Mecer gato"] = {
269579,
},
["¡Leven anclas!"] = {
269580,
},
["Kill Credit: Report to Anduin"] = {
269581,
},
["Placeholder: Vision of Sailor's Memory"] = {
269582,
},
["Pisotón de larva"] = {
269586,
269589,
274726,
274727,
},
["Partes de repuesto"] = {
269588,
269948,
},
["Bengala meteórica"] = {
269590,
269594,
270647,
},
["Capa de satén de Combatiente honorable"] = {
269596,
269597,
269598,
},
["Botas de satén de Combatiente honorable"] = {
269599,
269600,
269601,
},
["Mitones de satén de Combatiente honorable"] = {
269602,
269603,
269604,
},
["Pantalones de satén de Combatiente honorable"] = {
269605,
269606,
269607,
},
["Cinturón de satén de Combatiente honorable"] = {
269608,
269609,
269610,
},
["Brazales de satén de Combatiente honorable"] = {
269611,
269612,
269613,
},
["Redención del Viento abandonada"] = {
269614,
},
["Aojamiento"] = {
269615,
},
["Zul Summon Visual"] = {
269619,
269623,
},
["Recoger cebolla"] = {
269620,
},
["Brebaje vigorizante"] = {
269621,
269622,
270639,
},
["Explosión de azerita"] = {
269630,
269631,
271748,
271751,
271753,
272032,
272033,
272343,
272735,
272736,
274734,
281441,
281442,
281451,
281458,
281459,
282694,
283211,
283362,
283363,
283367,
283384,
283405,
298207,
},
["Polimorfia retorcida"] = {
269643,
269645,
},
["Levando ancla"] = {
269646,
},
["Dile a Alborada y a Webb que vayan hacia el bosque"] = {
269653,
},
["Galletas frescas"] = {
269654,
270676,
},
["Bomba patogénica"] = {
269676,
},
["Quebradura"] = {
269677,
270539,
},
["Azerite - Poor Loot"] = {
269685,
},
["Player Force Cast - Azerite Poor Loot"] = {
269687,
270333,
},
["Lluvia de sapos"] = {
269688,
269689,
1257155,
1257156,
1257158,
1257160,
},
["Cautivo mental"] = {
269691,
273401,
},
["Vínculo fatal"] = {
269692,
1249287,
1329461,
1329466,
1329490,
1329491,
},
["Azerite - Rare Loot"] = {
269694,
},
["Azerite - Poor Loot, Current Target"] = {
269695,
},
["Azerite - Uncommon Loot"] = {
269697,
},
["Alerta de aceite"] = {
269699,
},
["Ping Golems"] = {
269705,
281046,
281047,
},
["Petrormenta"] = {
269706,
269711,
},
["Azerite - Common Loot, Current Target"] = {
269707,
},
["Polvo \"mágico\""] = {
269708,
},
["Azerite - Uncommon Loot, Current Target"] = {
269709,
},
["Azerite - Rare Loot, Current Target"] = {
269710,
},
["Santuario subterráneo"] = {
269714,
},
["Cetro de hechicería de Combatiente honorable"] = {
269715,
269716,
269719,
},
["PH Crit Buff - Zuldazar 2"] = {
269717,
269718,
},
["Descombobulador de Combatiente honorable"] = {
269724,
269725,
269726,
},
["Destructor de aceromenta de Combatiente honorable"] = {
269727,
269728,
269729,
},
["Teletransporte a Drustvar"] = {
269730,
},
["Bastón intuitivo de Combatiente honorable"] = {
269734,
269735,
269736,
},
["Depredador alfa"] = {
269737,
},
["Event - Spawn Villagers"] = {
269738,
},
["Vasija grabada de Combatiente honorable"] = {
269740,
269741,
269742,
},
["¡Invoca abejas!"] = {
269749,
},
["Aromatic Pollen - Dummy Kill Credit"] = {
269750,
},
["Recolección aceitosa"] = {
269758,
},
["Aluvión gélido"] = {
269763,
269764,
269768,
},
["Invocar a Samuel Williams"] = {
269765,
272447,
},
["Escolta armada"] = {
269772,
},
["Teletransportarse fuera de la nave"] = {
269775,
281460,
},
["Inyección infestadora"] = {
269780,
},
["Potenciación de kaja'mita"] = {
269783,
},
["Ola sangrienta"] = {
269796,
274040,
274050,
274206,
462268,
1225117,
1225146,
1225156,
1226527,
},
["Mirada perforaalmas"] = {
269797,
269798,
278665,
278795,
},
["Despertar pútrido"] = {
269800,
},
["Andarríos arenero aceitoso"] = {
269801,
},
["Sin tiempo de reutilización de Fuego salvaje"] = {
269802,
},
["Phase 3"] = {
269803,
},
["No Wildfire Cooldown Proc Trigger"] = {
269804,
},
["Corrupción explosiva"] = {
269805,
272504,
272505,
272506,
272508,
274262,
275756,
275759,
275781,
277082,
277083,
277088,
},
["Infección fúngica"] = {
269806,
269809,
269830,
427172,
442197,
446405,
446406,
454199,
1258406,
},
["Dejar para ir a la cola de espera de Lordaeron"] = {
269807,
},
["Portal: Asedio de Lordaeron"] = {
269811,
},
["Wicker Army Client Scene Aura"] = {
269812,
},
["Cancel Grip Checker"] = {
269814,
},
["Burbuja de tortuga"] = {
269815,
270826,
},
["Machaque atronador"] = {
269816,
},
["Azerite Empowerment - Finish"] = {
269818,
},
["Vómito periódico"] = {
269819,
},
["Player Force Cast - Azerite Poor Loot, Demon Creator"] = {
269820,
},
["Azerite - Poor Loot from Empowerment"] = {
269821,
},
["Poción explosiva"] = {
269825,
},
["Conversation: Nisha's Bargain"] = {
269826,
},
["Teletransporte: Thalyssra"] = {
269829,
276290,
},
["Fango tóxico"] = {
269831,
458835,
},
["Esqueleto de ráfaga de las sombras"] = {
269832,
},
["Cancelar barra de agarre"] = {
269835,
},
["Patada fugaz"] = {
269837,
},
["Misión de galleta iniciada"] = {
269839,
},
["Sujetar galletas"] = {
269841,
},
["Hierro endurecido"] = {
269851,
},
["Bendición de la profundidad"] = {
269854,
},
["Scrap Helper (DO NOT DISPLAY)"] = {
269857,
},
["Armonización con el desguazador"] = {
269858,
},
["Teletransportarse a Jaina"] = {
269865,
288627,
},
["Invocar perro de mimbre"] = {
269867,
},
["Cosmetic - Vulpera Mining"] = {
269870,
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
["Azerite Empowerment - Finish, Cosmetic Only"] = {
269877,
},
["Esporas gélidas"] = {
269878,
269881,
269892,
},
["Golpe abrumador"] = {
269882,
274511,
},
["Poder desatado de Zem'lan"] = {
269883,
269884,
},
["Saña residual"] = {
269885,
269886,
},
["Tiempo abrasador"] = {
269887,
269888,
},
["Puñetazo frenético"] = {
269890,
},
["Selección de lanzamiento de espora"] = {
269895,
},
["Vigor embrionario"] = {
269896,
},
["Raíces revitalizadoras"] = {
269902,
},
["Haz de polimorfia"] = {
269903,
},
["Comunión con el mar"] = {
269904,
271584,
},
["Zul Trash Event State"] = {
269905,
},
["Florecimiento fúngico"] = {
269906,
287543,
287545,
287546,
287549,
317501,
317502,
320156,
320164,
320254,
339935,
415250,
415251,
415297,
415368,
415369,
1221637,
1222473,
1271870,
},
["Hongo en descomposición"] = {
269909,
269913,
269915,
},
["Espías gélidos"] = {
269910,
269912,
},
["Beber leche tibia"] = {
269920,
270466,
},
["Desplazamiento vertical"] = {
269925,
276722,
},
["Defensa alerta"] = {
269928,
1257546,
},
["Caos de MADRE"] = {
269929,
280982,
},
["Invocar Elemental de Flamavil"] = {
269930,
},
["Ráfaga cortante"] = {
269931,
269932,
1296541,
},
["Brennadam Square Phasing"] = {
269933,
},
["Atado por las sombras"] = {
269935,
273432,
},
["Flamavil"] = {
269939,
269940,
},
["Brocheta de pescado"] = {
269944,
},
["Ping Hartman"] = {
269946,
},
["Send General Trigger 90"] = {
269953,
270109,
},
["Aspecto del horror"] = {
269957,
273433,
},
["Hut A Credit"] = {
269959,
},
["Hut B Credit"] = {
269961,
},
["Hut C Credit"] = {
269962,
},
["Hut D Credit"] = {
269963,
},
["Hut E Credit"] = {
269964,
},
["Foso del desespero"] = {
269965,
273434,
276031,
},
["Montar telescopio"] = {
269971,
},
["Salva del maleficio"] = {
269972,
},
["Sujetando partes de repuesto"] = {
269974,
},
["Destroy Boat Ping"] = {
269982,
},
["Liberar partes de repuesto"] = {
269983,
},
["Láser de cianita agrandador"] = {
269985,
269987,
269989,
269991,
269992,
},
["De pie"] = {
269988,
269990,
275526,
},
["Sujetando cañón"] = {
269993,
},
["Liberar cañón"] = {
269995,
269997,
},
["Embate de supresión"] = {
270002,
270003,
},
["Fijarse en Kisha"] = {
270004,
},
["Raíz de tallo marino"] = {
270011,
},
["Tromba de defensa"] = {
270012,
282755,
288753,
},
["Teletransporte a Zuldazar"] = {
270014,
275049,
279510,
285575,
1321389,
},
["Diablos de polvo"] = {
270015,
270018,
},
["Inhibidores liberados"] = {
270016,
},
["Golpe de ejecución"] = {
270017,
},
["Bomba de harina"] = {
270020,
},
["Erupción gélida"] = {
270023,
},
["Pulso psiónico"] = {
270024,
426905,
},
["Witch FX"] = {
270027,
270401,
},
["Golpear el tambor"] = {
270031,
270077,
270082,
270093,
270095,
270096,
270097,
270098,
270102,
270105,
270106,
270134,
},
["Senda de chispas"] = {
270039,
1222936,
},
["Salto aplastador"] = {
270040,
270043,
275374,
275375,
},
["Summon Spark Bunny"] = {
270041,
},
["Abandonar misión: La corte de Lady Katherine"] = {
270046,
},
["Recuento de cañón"] = {
270048,
},
["Invocar Abominación"] = {
270050,
},
["AI Cast - Give Shield"] = {
270055,
},
["Aumento con cicatrices de batalla"] = {
270058,
317065,
},
["Tiene escudo"] = {
270060,
},
["Cuchillos ocultos"] = {
270061,
270070,
280718,
},
["Kill Credit: Helmet Found"] = {
270072,
},
["Kill Credit: Banner Found"] = {
270074,
},
["Kill Credit: Shield Found"] = {
270076,
},
["Despertarse en Tol Dagor"] = {
270081,
281057,
281332,
},
["Hachas dentadas"] = {
270084,
},
["Clic derecho"] = {
270101,
},
["Engendro de espora putrefacta"] = {
270104,
},
["Fijación sobre espora putrefacta"] = {
270107,
},
["Espora putrefacta"] = {
270108,
},
["Cosmetic - SitMed and Drink Breakable (Zandalari Bottle)"] = {
270114,
},
["Tiempo de reutilización de Campana de almas"] = {
270115,
},
["Muerte putrefacta"] = {
270116,
},
["Más inteligente que la media"] = {
270118,
},
["¡Adiós a su cabeza!"] = {
270124,
},
["Explosión de plomo"] = {
270125,
},
["Revés potente"] = {
270132,
271448,
277295,
},
["Ojo agudo"] = {
270143,
},
["General PVP Damaged Aura"] = {
270144,
},
["Ping Raven"] = {
270147,
},
["Crecimiento siniestro"] = {
270148,
},
["Door FX"] = {
270154,
},
["Corazón marchito"] = {
270157,
272468,
},
["Pilar de almas"] = {
270158,
270159,
},
["Desempacar ratas"] = {
270163,
},
["The Siren's Call: Teleport 1"] = {
270164,
},
["Invocar Mero voraz"] = {
270172,
},
["El llamado de la sirena: Reproducir escena"] = {
270175,
280060,
},
["Teletransporte de Magni"] = {
270180,
},
["Disparar incendiario"] = {
270188,
},
["Cien golpes"] = {
270190,
270191,
},
["Portal Effect: Silithus"] = {
270192,
278490,
},
["Portal: Silithus"] = {
270193,
305296,
},
["Erupción eólica"] = {
270194,
},
["Tótem de burbujas"] = {
270195,
270366,
297723,
297742,
297902,
},
["Vínculos elementales"] = {
270196,
297713,
},
["Micropropulsor GG-118"] = {
270198,
296420,
296426,
},
["Propulsor de salto"] = {
270199,
296383,
404215,
},
["Impacto ígneo"] = {
270200,
296392,
296442,
},
["Fuerza eólica"] = {
270203,
},
["Miniaturizador"] = {
270209,
428792,
},
["Miedo a las ratas"] = {
270211,
},
["No NPC Damage Below 75%"] = {
270214,
},
["No NPC Damage Below 50%"] = {
270216,
},
["No NPC Damage Below 25%"] = {
270217,
1299008,
},
["Disolución sangrienta"] = {
270218,
281563,
},
["Golpe rápido doble"] = {
270219,
270220,
},
["No NPC Damage Below 5%"] = {
270221,
281961,
},
["Sombras de muerte"] = {
270223,
},
["Devastador sanguinario"] = {
270225,
270321,
270326,
270337,
307521,
307523,
307526,
},
["Trigger Conversation Bunny"] = {
270226,
},
["Marcar a Nisha"] = {
270228,
},
["Montar carreta"] = {
270229,
319356,
375603,
1235621,
},
["Comunicación con Magni"] = {
270230,
},
["Resguardo vil"] = {
270235,
270236,
298020,
},
["Desinvocar a Sam Williams"] = {
270240,
},
["Desinvocar a Taelia"] = {
270242,
},
["Desinvocar al hermano Pike"] = {
270243,
},
["Rasgasombras"] = {
270244,
},
["Montando un taladro"] = {
270268,
},
["Abordar vehículo"] = {
270271,
272961,
286659,
},
["Reorganizador de atuendos desplegable - Cosmético"] = {
270274,
},
["Conversación: Amigos en lugares extraños"] = {
270275,
},
["Haz de purificación"] = {
270284,
270289,
},
["Tierra enferma"] = {
270286,
270287,
},
["Efecto especial de zona de brujas"] = {
270291,
},
["Golpe purificador"] = {
270293,
},
["Apuñalado, Fantasmal"] = {
270294,
},
["Interdimensional Companion Repository Cosmetic"] = {
270307,
},
["Invocar oso holográfico"] = {
270309,
},
["Stand Loop"] = {
270311,
},
["Misil de azerita"] = {
270313,
},
["Prelanzamiento de azerita"] = {
270314,
},
["Lluvia de púas"] = {
270316,
270435,
},
["Invocar mina marina"] = {
270317,
270319,
},
["Bomba de feromonas"] = {
270323,
270327,
270329,
270332,
271015,
},
["Devoraserpientes"] = {
270324,
1287653,
1287677,
1287680,
1287681,
},
["Lingering Azerite Credit"] = {
270328,
},
["Invocar Gato holográfico"] = {
270344,
},
["Invocar Lobo holográfico"] = {
270345,
},
["Invocar Raptor holográfico"] = {
270346,
},
["Invocar Gallina mecánica holográfica"] = {
270347,
},
["Salva de bolas de fuego"] = {
270348,
348645,
404207,
444743,
1251531,
},
["Destruir Campana de almas"] = {
270350,
},
["Choque de Mordedura de Akunda"] = {
270357,
},
["Golpe de distanciamiento"] = {
270358,
270359,
},
["Golpe de taladro"] = {
270364,
1214804,
},
["Fuerza abrasadora"] = {
270367,
},
["Puñetazo ígneo"] = {
270371,
},
["Pizza de piñas"] = {
270372,
},
["Molinillo goblin"] = {
270375,
270376,
},
["Golpe de hendimiento"] = {
270378,
307577,
316859,
372158,
376429,
377900,
390548,
390718,
390720,
390721,
390724,
411439,
},
["Pico giratorio"] = {
270379,
},
["Zul Pre Boss 2 Convo"] = {
270382,
},
["Invocar a Ai'twen"] = {
270384,
270389,
},
["Cristalux"] = {
270387,
270390,
297224,
297227,
297259,
},
["Summon Ai'twen, Reset"] = {
270391,
},
["Play RTC: SSC"] = {
270393,
},
["Zarzafruta"] = {
270394,
270395,
},
["Carreta de prisioneros - Visual"] = {
270396,
},
["Aguas espirituales"] = {
270397,
270398,
297862,
297873,
297903,
},
["Raíces desatadas"] = {
270399,
297595,
},
["Largando vapor"] = {
270400,
},
["Vial ámbar"] = {
270402,
270403,
},
["Hojas filosas"] = {
270404,
},
["Espejo oscuro"] = {
270413,
},
["Espejo arcano"] = {
270417,
},
["Granada de fuego"] = {
270418,
270423,
},
["Disparo pétreo"] = {
270419,
},
["Defensa del templo iniciada"] = {
270420,
},
["Mordedura pulverizadora"] = {
270424,
270425,
270427,
},
["Fase de muerte"] = {
270429,
297169,
},
["Invocar Constrictor"] = {
270430,
},
["Invocar Azotador"] = {
270432,
270433,
},
["Mezcla explosiva"] = {
270439,
271844,
},
["Winter's Kiss - Quest Kill Credit"] = {
270441,
},
["Mezcla revitalizante"] = {
270442,
277288,
},
["Mordedura corruptora"] = {
270443,
270454,
},
["Kill Credit: Speak to James"] = {
270446,
},
["Corrupción creciente"] = {
270447,
},
["Golpe del inquisidor"] = {
270448,
},
["Descarga de plasma"] = {
270449,
271222,
271224,
271225,
278887,
278888,
278889,
},
["Tajo siniestro"] = {
270451,
276876,
278935,
1257920,
},
["Canal de bruja Omni"] = {
270452,
},
["Máscara de miedo"] = {
270455,
270456,
},
["Estocada desgarradora"] = {
270458,
},
["Erupción de piedra"] = {
270460,
273772,
273773,
273774,
369368,
377394,
387045,
},
["Fuerza sísmica"] = {
270461,
375011,
375015,
378053,
378058,
},
["Colmillos escarchados"] = {
270465,
},
["Aullido gélido"] = {
270467,
275040,
},
["Toque decrépito"] = {
270469,
},
["Hechizo de estatua de Zul'jin"] = {
270470,
},
["Invocar Lacayo"] = {
270472,
},
["Flechas serradas"] = {
270473,
418009,
},
["Misil espiritual"] = {
270475,
270476,
1214659,
1214661,
1214671,
1214788,
1214824,
1214825,
1214856,
1214858,
1214859,
1214881,
1214888,
1214901,
1214978,
1214979,
1214981,
1214982,
1215035,
1215038,
1219156,
1219159,
1219160,
1219168,
1219169,
1219170,
},
["Embestida violenta"] = {
270482,
270485,
},
["Acero aserrado"] = {
270486,
},
["Hoja cercenante"] = {
270487,
},
["Conversation: The Keepers' Keys"] = {
270489,
},
["Pescado muerto"] = {
270491,
},
["Tromba de veneno"] = {
270507,
270508,
401161,
401162,
401163,
449888,
449889,
1273011,
1316807,
1316808,
},
["Caricia invernal - Cambio"] = {
270512,
},
["Efusión de azerita"] = {
270513,
302799,
302800,
},
["Levantamiento sísmico"] = {
270514,
334338,
334498,
334500,
337595,
342569,
460364,
},
["Tromba de azerita"] = {
270515,
271707,
271933,
271934,
456896,
456897,
456977,
457044,
},
["Inicio de misión"] = {
270517,
400524,
416858,
426093,
426129,
426140,
426165,
432022,
433233,
436876,
},
["Aparición de paracaidista"] = {
270518,
},
["Move Ashton to proper phase"] = {
270519,
},
["Mordedura de Akunda - Cambio"] = {
270521,
},
["Akunda's Bite - Quest Kill Credit"] = {
270522,
},
["51402 Outro"] = {
270523,
},
["Corte en la cabeza"] = {
270524,
},
["Piedra de hogar de Gary"] = {
270525,
},
["Portal Effect: Kul'tiras"] = {
270530,
},
["Introducción de Magni"] = {
270534,
270541,
274757,
},
["Azeroth apuñalado"] = {
270537,
},
["Bliblotornado"] = {
270540,
277520,
},
["Mordedura maldita"] = {
270546,
},
["Uñagrieta de guerra feroz"] = {
270560,
},
["Invocar carnero umbriforja"] = {
270562,
},
["Surgimiento de tentáculo"] = {
270563,
308349,
316347,
316348,
},
["Invocar carnero lumiforja"] = {
270564,
},
["Velo desvaneciente"] = {
270566,
270567,
},
["Combinación de bomba destructora de robots"] = {
270570,
},
["Selección de zona de posición en Zandalar"] = {
270571,
},
["Lanzamiento de mina marina"] = {
270572,
},
["Maintain Summon Talanji's Ride (DNT)"] = {
270573,
},
["Lobociclo"] = {
270575,
},
["Congelamiento de Caricia invernal"] = {
270577,
},
["Burbujas bajo el agua"] = {
270578,
},
["Marcar grifo para montar"] = {
270580,
},
["Dentellada amplia"] = {
270582,
},
["Campeón de Azeroth"] = {
270583,
270584,
270586,
270643,
280710,
280712,
280713,
},
["Plantar retoño de Mordedura de Akunda"] = {
270585,
},
["Tiempo restante para defender"] = {
270587,
},
["Gemido del Vacío"] = {
270589,
},
["Partecascos"] = {
270590,
},
["Descarga pestilente"] = {
270593,
444414,
},
["Hojas espinosas"] = {
270594,
},
["Colmillos oscurecidos"] = {
270597,
305469,
},
["Fauces tóxicas"] = {
270598,
270600,
},
["Mordedura de las sombras"] = {
270599,
272944,
272945,
278732,
285239,
287974,
313929,
360861,
360874,
387322,
387327,
1217881,
1231356,
1231366,
1293101,
1296896,
},
["De vuelta a la naturaleza: Invocar avispa hambrienta"] = {
270602,
},
["Invocar demoledor"] = {
270605,
277454,
279586,
300735,
},
["Reproducir escena: Procesión de Jaina"] = {
270608,
},
["Cosecha de la muerte"] = {
270609,
},
["Toki Talk Intro"] = {
270612,
},
["Estela de la Tormenta"] = {
270616,
289354,
},
["Explosión psiónica"] = {
270620,
},
["Abrazo aplastante"] = {
270623,
270624,
270626,
280485,
292563,
292565,
292566,
292570,
292571,
292572,
301141,
328429,
328431,
328432,
329197,
329201,
329220,
329222,
329223,
329224,
329225,
329226,
329227,
329228,
334290,
335090,
345429,
},
["Invocar IU de hechizos de Ai'twen"] = {
270629,
},
["Global - 2h Ready"] = {
270630,
},
["Cristales incrustados"] = {
270631,
},
["Cristal incrustado"] = {
270632,
270633,
},
["Invocar equipo completo de Ai'twen"] = {
270636,
},
["Mareaqua hedionda"] = {
270644,
270645,
270646,
},
["Invocar equipo intermedio de Ai'twen"] = {
270664,
},
["Aporreo arcano"] = {
270669,
270670,
270671,
},
["Ritual de la bruja"] = {
270672,
},
["Read Scroll + Talk"] = {
270680,
},
["Llamando a... Atal'Gral"] = {
270681,
},
["Llamando a... puerto."] = {
270683,
},
["Esquirla de azerita"] = {
270684,
},
["Tifus"] = {
270686,
},
["Entrance Teleport"] = {
270687,
},
["Elevator Teleport"] = {
270688,
},
["Mythrax Teleport"] = {
270689,
},
["G'huun Teleport"] = {
270690,
},
["Aparición de espíritu de trol amigable"] = {
270691,
},
["Zul Despawn Cosmetic Trash"] = {
270692,
},
["Puyazo envenenado"] = {
270698,
271329,
},
["Void Dissolve Out"] = {
270699,
276692,
277050,
},
["Horror invocado"] = {
270700,
},
["Remolino espiritual"] = {
270704,
270718,
},
["Oleada congelada"] = {
270705,
288504,
},
["Ejército vinculado al alma"] = {
270707,
270708,
270709,
},
["Curse-bound Soul Cosmetic"] = {
270710,
},
["Águilas ratoneras voraces"] = {
270711,
},
["Invocar Águilas ratoneras"] = {
270713,
270714,
},
["Will of the Corruptor Beam"] = {
270717,
},
["Sobre un bote"] = {
270719,
},
["Orbe de las sombras"] = {
270720,
429937,
1222895,
1222896,
1238920,
},
["Teletransporte a Xibala"] = {
270721,
275287,
280214,
},
["Ping Buzzards"] = {
270724,
},
["Pertrechos del campamento"] = {
270727,
},
["Orbe de negación"] = {
270756,
},
["Set Self to Phase"] = {
270767,
},
["Vinculado al alma"] = {
270785,
},
["Gema de alma de Tejesombras"] = {
270809,
270810,
270812,
270827,
270867,
},
["Hidroerupción"] = {
270814,
},
["Fuerza de oleada"] = {
270815,
},
["Tajo borrascoso"] = {
270816,
},
["Atuendo de pirata"] = {
270820,
},
["Corsarios surcamar"] = {
270824,
},
["Púa venenosa"] = {
270831,
},
["Explosión de burbujas de tortuga"] = {
270832,
},
["Golpe ferviente"] = {
270833,
},
["Colmillos afilados"] = {
270836,
1236566,
1264774,
1264775,
},
["Rata de sentina"] = {
270837,
},
["Dissolve FX"] = {
270841,
},
["Colisión de vagoneta"] = {
270842,
459589,
},
["Pearl FX"] = {
270843,
},
["Asaltante mareaférrea"] = {
270844,
},
["Lanza goteveneno"] = {
270865,
},
["Punzador enjoyado"] = {
270866,
},
["Veneno persistente"] = {
270868,
270869,
439198,
},
["Enjoyado"] = {
270870,
},
["Corteza erosionada"] = {
270871,
270877,
270879,
},
["Caster Cosmetic"] = {
270873,
},
["Bombardear Stromgarde"] = {
270874,
},
["Cornada feroz"] = {
270878,
279136,
},
["Camorristas dientenegro"] = {
270881,
},
["Mordedura de Akunda cargada"] = {
270885,
},
["Invocar bandada"] = {
270899,
270902,
270903,
270904,
270905,
270960,
270961,
270962,
270963,
270964,
1214078,
1214084,
},
["Tiempo de reutilización de texto de Campana de almas"] = {
270900,
},
["Alivio profano"] = {
270901,
},
["Nautilo de Hadal"] = {
270908,
270910,
270921,
},
["Atar alma"] = {
270920,
330810,
},
["Caracola salobre"] = {
270933,
},
["Ofrenda de alga marina"] = {
270934,
},
["Buen bada bum"] = {
270935,
},
["Cerca de cueva"] = {
270936,
},
["R.A.D.A.R."] = {
270938,
270939,
270949,
},
["Ocultar puerta"] = {
270953,
},
["Nisha"] = {
270955,
},
["Phasing: Broken Tusk"] = {
270966,
},
["Nacido en las llamas"] = {
270969,
},
["Explosión de vides"] = {
270970,
1290485,
},
["Lanzamiento de tridente"] = {
270972,
},
["Carcajada maníaca"] = {
270975,
},
["Descarga pútrida"] = {
270977,
270978,
},
["Llamas de dracohalcón"] = {
270980,
270981,
},
["Bestia de guerra kodo"] = {
270983,
270984,
},
["Boomerang Test"] = {
270985,
},
["Llamado bestial"] = {
270987,
},
["Eco del llamado"] = {
270991,
},
["Apiratarse"] = {
270994,
},
["Pérdida de aceite"] = {
270996,
},
["Mordedura ponzoñosa"] = {
270997,
1251368,
1287032,
1287036,
},
["Cadena de mina marina de Ventura y Cía."] = {
271000,
},
["Hacha envenenada"] = {
271001,
},
["Bomba dispersiva robot"] = {
271002,
271011,
},
["Escena de aterrizaje de cohete"] = {
271003,
},
["Teletransporte de escena de aterrizaje de cohete"] = {
271004,
},
["Torrente rejuvenecedor"] = {
271006,
271010,
},
["Remolino sombrío"] = {
271007,
271008,
323927,
323928,
324072,
324108,
348749,
},
["Muerte rápida de Clamañublo"] = {
271012,
271018,
279403,
},
["Amenazante"] = {
271017,
},
["¡Invoca avispas!"] = {
271019,
},
["Kill Credit: Loot Potion"] = {
271021,
},
["Cambiar de asientos"] = {
271022,
285924,
286475,
287043,
287348,
287834,
322434,
322448,
322456,
322739,
322747,
322748,
333256,
348940,
348944,
348949,
1238809,
1238813,
1238828,
1238829,
1238830,
1238831,
1238832,
1238833,
1238835,
1238837,
},
["Espíritu del lince"] = {
271024,
},
["Tótem de sanación"] = {
271026,
},
["Furia del lince"] = {
271036,
271043,
},
["Teleport to Gorak Tul Area Trigger"] = {
271039,
},
["Teleport to Basement Area Trigger"] = {
271040,
},
["Mina marina activada"] = {
271041,
},
["Comer de pie"] = {
271042,
},
["Pasajero"] = {
271044,
},
["Túnel secreto"] = {
271051,
271056,
},
["Colmillos de esencia entrelazada"] = {
271054,
271058,
},
["Credit - Cairn Kill"] = {
271062,
},
["Carry Scroll Case"] = {
271063,
},
["Cosmetic Crossbow Shot"] = {
271068,
},
["Cerca de carreta"] = {
271069,
},
["Caracola de susurros oscuros"] = {
271071,
271072,
},
["Herida con sal"] = {
271077,
},
["Tubos flamígeros"] = {
271078,
271120,
277587,
277594,
277598,
},
["Cosmetic Focusing Iris Look"] = {
271079,
},
["Cosmetic Organ Missile Transform"] = {
271080,
},
["Decreto de Canto Tormenta"] = {
271083,
},
["Cosmetic - Human Male Kul Tiran Spyglass"] = {
271087,
},
["Fuente purificadora"] = {
271094,
},
["Agregar invocación mítica"] = {
271099,
},
["Ojo reluciente de Rezan"] = {
271102,
271103,
},
["Ojo del Carnicero"] = {
271104,
271105,
},
["Lustre dorado"] = {
271107,
},
["Pinchando"] = {
271108,
271114,
271186,
272378,
},
["Mecha del mago de ignición"] = {
271115,
271117,
},
["Caída de piedra"] = {
271138,
},
["Golpe de la plaga"] = {
271141,
295879,
295882,
295894,
317234,
400513,
445508,
445509,
},
["Maldición de los drust"] = {
271144,
},
["Rabalero escolta"] = {
271157,
},
["Pulso devastador"] = {
271163,
286388,
},
["Pulverización corrupta"] = {
271172,
},
["Desgraciado"] = {
271174,
},
["Salto devastador"] = {
271175,
271178,
313733,
313734,
333739,
333742,
442592,
},
["Deriva de tortuga"] = {
271177,
271179,
},
["Capitán pirata (verde)"] = {
271188,
},
["Capitán pirata (gris)"] = {
271189,
},
["Corredor de bala de cañón kultirano"] = {
271190,
271191,
271194,
271197,
},
["Presencia innombrable"] = {
271193,
275724,
},
["Carry Book Stack"] = {
271195,
},
["Gran explosión"] = {
271199,
348750,
397440,
411092,
463024,
},
["Maestro intendente pirata/Contraalmirante"] = {
271200,
},
["Maestro artillero pirata"] = {
271201,
},
["Portal Effect: Zuldazar"] = {
271203,
},
["Cancelación del sistema"] = {
271207,
},
["Efecto de portal: Kul Tiras"] = {
271208,
},
["Tripulación pirata (Bandana, roja)"] = {
271209,
},
["Portal: Kul Tiras"] = {
271210,
282609,
},
["Tripulación pirata (Bandana, negra)"] = {
271212,
},
["Llenar tanque"] = {
271218,
},
["No me interrumpas"] = {
271221,
},
["Asediar"] = {
271223,
},
["Barrera de disipación de Talanji"] = {
271226,
},
["Tripulación pirata (Bandana, azul)"] = {
271228,
},
["Canto purificador"] = {
271229,
},
["Baúl"] = {
271230,
},
["Amplificador de Toque de la muerte"] = {
271232,
271233,
},
["Escena de cliente: Cyrus y Genn"] = {
271234,
},
["Set Phase"] = {
271239,
273047,
273063,
},
["Restringir objetivo"] = {
271242,
313020,
},
["Crédito de efigie"] = {
271248,
},
["Maleficio maestro"] = {
271249,
},
["¡Has quedado expuesto!"] = {
271250,
271316,
},
["Crédito de muerte + Explosión de repulsión"] = {
271251,
},
["Ritual bestial"] = {
271255,
},
["Incertidumbre"] = {
271258,
271260,
271263,
271266,
271267,
},
["Modelo de acumulación de poder de azerita"] = {
271259,
271261,
271262,
},
["Lanzamiento de IA - Golpeando"] = {
271264,
},
["Burlándose"] = {
271265,
277350,
277351,
277354,
277355,
},
["Golpe serrado"] = {
271272,
315711,
325022,
329321,
342250,
344993,
358224,
1247058,
},
["Dile a Zallestrasza que comience"] = {
271275,
},
["Barrera de agua"] = {
271276,
277769,
391793,
400077,
},
["QA Visual Debug Enchant"] = {
271277,
},
["¡Fuera todos!"] = {
271280,
271284,
271311,
271312,
271860,
271861,
271862,
271863,
},
["Reliquia perdida"] = {
271281,
},
["Azote maldito"] = {
271283,
},
["Golpe dorado"] = {
271285,
},
["Azote atesorado"] = {
271286,
},
["Invocar cangrejo voraz"] = {
271289,
},
["Corrientes fluidas"] = {
271293,
271294,
271330,
329817,
},
["Cayada violenta"] = {
271296,
271519,
271636,
271714,
271811,
},
["Teletransporte a Canto Tormenta"] = {
271304,
},
["Cosmetic - SitGround and Drink Breakable (Zandalari Bottle)"] = {
271307,
},
["Corriente fluida"] = {
271313,
},
["Cosmetic - Teaching from a Book"] = {
271317,
272187,
292924,
},
["Collar de tropa de asalto"] = {
271318,
},
["¡Andando!"] = {
271320,
},
["Jump 01"] = {
271321,
271322,
271323,
271324,
},
["Jump 02"] = {
271325,
271326,
271327,
271328,
},
["Shadowy Ghost Visual - Sound"] = {
271331,
},
["Cosmetic - Taking Notes"] = {
271334,
397499,
424726,
},
["Púa de tentáculo"] = {
271335,
271336,
271339,
271481,
},
["Cosmetic - Reading over Table"] = {
271364,
},
["Regreso seguro"] = {
271365,
271366,
},
["Cancel Aura: Blind Eye"] = {
271368,
},
["Escudo de regreso"] = {
271370,
292182,
},
["¡Fallo!"] = {
271372,
271380,
271382,
271385,
271390,
271786,
271787,
271801,
299436,
391407,
1226243,
},
["Gran botón rojo de Razdunk"] = {
271374,
271376,
286603,
358833,
},
["Pasaje abierto"] = {
271375,
},
["Ramo"] = {
271377,
},
["Juego de caparazones"] = {
271379,
},
["Kill Credit: Question Sister Adrianna"] = {
271383,
},
["Kill Credit: Question Brother Darrel"] = {
271386,
},
["Kill Credit: Question Sister Celicia"] = {
271387,
},
["Kill Credit: Question Brother Alen"] = {
271388,
},
["Expulsión hórrida"] = {
271389,
271392,
},
["Travel to Monastery Kill Credit"] = {
271391,
},
["Echando pólvora"] = {
271399,
},
["PvP Supply Drop Open"] = {
271400,
},
["Travel to Stormsong Kill Credit"] = {
271402,
},
["Wedding Gift Credit"] = {
271403,
},
["PvP Supply Drop Open - Alliance Wins (Drustvar)"] = {
271404,
},
["Dialog"] = {
271405,
271407,
271408,
271413,
271414,
271415,
271417,
271418,
271419,
271420,
271421,
271422,
271423,
271424,
271425,
271426,
271453,
271454,
271458,
271459,
271460,
278327,
278329,
278330,
278331,
278333,
278335,
278336,
278337,
278339,
278340,
278342,
278348,
278352,
278358,
278360,
278361,
278362,
278363,
},
["Diluvio torrencial"] = {
271409,
271410,
271412,
271416,
},
["PvP Supply Drop Open - Horde Wins (Drustvar)"] = {
271427,
},
["Latigazo de energía"] = {
271428,
},
["Spawn Neutral Crate On Ground"] = {
271429,
},
["Misil de prueba"] = {
271430,
271432,
415884,
},
["Regreso sereno"] = {
271431,
271433,
},
["Tic, tic, tic"] = {
271435,
289033,
392434,
},
["Spawn Air Drop (Crate with Parachute)"] = {
271436,
},
["¡Fuera bombas!"] = {
271438,
275545,
275546,
1262561,
},
["Lanzamiento de bomba"] = {
271439,
282730,
282731,
286616,
286617,
287021,
},
["Pico en remolino"] = {
271441,
},
["Apaleo"] = {
271442,
273604,
},
["Láser de minería"] = {
271445,
},
["Aplastamiento descendente"] = {
271449,
277294,
},
["Credit - All Offerings"] = {
271461,
},
["Muñeco de vudú de corteza podrida"] = {
271462,
271465,
271468,
},
["Marcador de Colocar ofrenda"] = {
271463,
},
["Barrera luminosa"] = {
271466,
},
["Disparar cañón de mano"] = {
271480,
271766,
},
["Antorcha de sobrestante"] = {
271488,
},
["Mirada intimidatoria"] = {
271489,
},
["Crear bomba destructora de robots"] = {
271490,
},
["Crear objeto: Colgante"] = {
271499,
274735,
},
["Usar"] = {
271500,
332130,
366784,
},
["Tajo cosechador"] = {
271508,
},
["Aumento según cantidad de jugadores"] = {
271511,
271533,
271620,
},
["Cosmetic - Carry Sail Canvas"] = {
271518,
},
["Shul-Nagruth Tentacle Visuals"] = {
271520,
},
["Volar a Valle Canto Tormenta"] = {
271530,
},
["Maestría: Gracia"] = {
271534,
},
["Destrucción de cadenas de mina marina"] = {
271535,
},
["Caparazón cristalino"] = {
271536,
271537,
271538,
271539,
},
["Máscara de gas resistente al añublo"] = {
271541,
},
["¡Que vengan!"] = {
271546,
271547,
271548,
271550,
324872,
369606,
369608,
369609,
},
["Kill Credit: Blockade Cleared"] = {
271549,
},
["Amparo resplandeciente"] = {
271557,
271559,
},
["Surgencia"] = {
271558,
271560,
274963,
274964,
},
["Gemido de los lamentos"] = {
271561,
271562,
},
["Líquido de embalsamar"] = {
271563,
1306083,
},
["Fluido persistente"] = {
271564,
},
["Salpicar fluido"] = {
271565,
271566,
},
["Bomba de trabajador de petróleo"] = {
271567,
},
["Transform: Invisible Stalker"] = {
271570,
},
["Actualizar interacciones - Objetivo actual"] = {
271573,
},
["Caparazón salvaje"] = {
271574,
271575,
},
["Cosmetic - Pest Remover Fireball Always misses"] = {
271576,
},
["Pólvora negra especial"] = {
271583,
},
["¡Guía a Loh!"] = {
271587,
273013,
273014,
273015,
273016,
273017,
276195,
},
["Invocar a Loh"] = {
271589,
},
["Queue for Islands (Heroic Difficulty)"] = {
271591,
271592,
},
["Queue for Islands (Mythic Difficulty)"] = {
271593,
271594,
},
["Send Event - Quests Accepted - Shealds"] = {
271597,
},
["Golden Serpent Emerge State"] = {
271598,
},
["Desaparecer a Loh"] = {
271599,
279626,
},
["Girar a la derecha 30"] = {
271603,
},
["Girar a la izquierda 30"] = {
271604,
},
["Girar a la derecha 45"] = {
271606,
},
["Girar a la izquierda 45"] = {
271607,
},
["Pergamino de explosión"] = {
271608,
271781,
271938,
292149,
},
["Erupción de tentáculo"] = {
271609,
},
["Invocar combatiente kultirano"] = {
271610,
},
["¡Vamos, Loh!"] = {
271611,
271760,
},
["Brinco"] = {
271614,
271629,
275458,
},
["Credit - Northern Effigy"] = {
271619,
},
["Propagar fuego pequeño"] = {
271621,
},
["Propagar fuego vertical"] = {
271622,
},
["Propagar fuego mediano"] = {
271623,
},
["Caja de música de Lady Tarjasenda"] = {
271631,
271683,
},
["Dummy Aura: Tar Puddle"] = {
271635,
},
["Invocar elementales de escarcha"] = {
271637,
271638,
271641,
271643,
271644,
},
["Shul-Nagruth Eye Tentacle Visuals"] = {
271639,
},
["Revelación oscura"] = {
271640,
271684,
271967,
271968,
273365,
273435,
273437,
273438,
1298304,
1298317,
},
["Dummy Aura: Medium Fire Low Slow"] = {
271642,
},
["Can del núcleo Hierro Negro"] = {
271646,
},
["World - Meteor Unsoaked Visual (Self, Until Cancelled)"] = {
271647,
},
["Dummy Aura: Fire Low Area"] = {
271650,
},
["World - Meteor Soaked Visual (Self, Until Cancelled)"] = {
271651,
},
["No me apuntes"] = {
271653,
},
["Muerte de Fauces de Shul-Nagruth"] = {
271654,
},
["Corcho vil"] = {
271655,
},
["Pesca de Terrallende"] = {
271656,
271657,
},
["Pesca de Rasganorte"] = {
271658,
271659,
},
["Pesca de Cataclysm"] = {
271660,
271661,
},
["Pesca de Pandaria"] = {
271662,
271663,
},
["Cangrejo"] = {
271666,
},
["Banco de peces"] = {
271667,
},
["Acorde cacofónico"] = {
271671,
},
["Meta"] = {
271674,
276663,
276664,
292001,
372267,
1295293,
1295331,
},
["Pesca kultirana"] = {
271675,
271719,
},
["Pesca zandalari"] = {
271677,
271720,
},
["Luz sacra"] = {
271678,
271679,
},
["Dummy Aura: Smoldering Fire"] = {
271680,
},
["Acorde armónico"] = {
271682,
},
["Dummy Aura: Tall Vertical Fire"] = {
271687,
},
["Doblón del navegante"] = {
271688,
},
["Dummy Aura: Smoke Plume 2x"] = {
271690,
},
["Descargas arcanas"] = {
271694,
},
["Tiburón"] = {
271697,
},
["Fracaso - Restablecer posición"] = {
271699,
},
["Incendio de alquitrán"] = {
271703,
},
["Montar caballo de madera"] = {
271704,
},
["Tieing a Prisoner Cosmetic"] = {
271706,
},
["Vudú oscuro"] = {
271712,
},
["Embate elemental"] = {
271713,
},
["Expulsión volátil"] = {
271715,
271716,
},
["Jaina Talking Head"] = {
271717,
271718,
},
["Dissolve In"] = {
271721,
},
["Robar montura de Razdunk"] = {
271722,
},
["Extracción de retoño"] = {
271725,
},
["Extracción de retoño terminada"] = {
271727,
},
["Recuperar cayada"] = {
271728,
271729,
271864,
271885,
},
["Frenada estridente"] = {
271730,
},
["Conversation: Nisha Arrives"] = {
271736,
},
["Requisar máquina de guerra"] = {
271738,
},
["Decirle a Zallestrasza que se transforme"] = {
271739,
},
["Ping Dragon for Ride"] = {
271742,
},
["Brennadam Square Tank Phasing"] = {
271745,
},
["Return Home END Aura"] = {
271750,
},
["Ataque planeador"] = {
271754,
},
["Botín en mano"] = {
271755,
},
["Esencia del maestro de vuelo"] = {
271756,
},
["Aliento de azerita"] = {
271757,
},
["Recargar láser"] = {
271758,
},
["Reservas de cohetes"] = {
271761,
},
["Escupitajo de bolo"] = {
271762,
275611,
},
["Colmillos de escarcha"] = {
271765,
},
["Cajón"] = {
271767,
271773,
},
["Barra de energía de Rabieta"] = {
271771,
271775,
},
["Machaque de azerita"] = {
271779,
275456,
},
["Arrojar monedas"] = {
271784,
271785,
271796,
1217286,
},
["Protección de centinela"] = {
271789,
},
["Invocar espíritu de Zalazane"] = {
271791,
271792,
},
["Granada conmocionante"] = {
271793,
271794,
},
["Guja de Vol'jin"] = {
271795,
275713,
},
["Reparación en el campo de batalla"] = {
271797,
271800,
},
["Clin"] = {
271798,
},
["Clan"] = {
271799,
},
["Fundir plata de tormenta"] = {
271802,
},
["Andanada de Rez'okun"] = {
271804,
271805,
},
["Cuchillos destellantes"] = {
271806,
},
["Preparar tablero de juego"] = {
271807,
},
["Crescendo afligido"] = {
271808,
},
["Procesando"] = {
271809,
},
["Himno esperanzador"] = {
271810,
},
["Cántico de la sirena"] = {
271812,
},
["Infusión de sombras"] = {
271814,
409340,
409341,
410653,
},
["Reabastecimiento de combustible"] = {
271819,
},
["Definir fase"] = {
271820,
},
["Espada grande"] = {
271821,
},
["Acción 4"] = {
271825,
},
["Acción 5"] = {
271826,
},
["Envainar"] = {
271827,
},
["Elección: Zuldazar"] = {
271828,
},
["Elección: Vol'dun"] = {
271829,
},
["Elección: Nazmir"] = {
271830,
},
["Marchitado"] = {
271835,
},
["Salir del bote"] = {
271838,
273578,
273581,
},
["Cóctel tóxico"] = {
271845,
271846,
271849,
},
["Jugo de espinavid"] = {
271847,
},
["Return Home Remove END Aura"] = {
271848,
},
["Credit - Ferry Taken"] = {
271850,
},
["Summon Ai'twen, Exit End"] = {
271853,
},
["Victoria financiera"] = {
271859,
271867,
},
["Maldición del dominante"] = {
271870,
},
["Bendecir lingotes de plata de tormenta"] = {
271871,
274894,
},
["Aura de espíritu de hueso"] = {
271872,
},
["Imán de monedas"] = {
271874,
271898,
271903,
271904,
271905,
474665,
1217533,
1217551,
},
["Liberar a la bestia"] = {
271883,
},
["Tromba abisal"] = {
271887,
271888,
271891,
},
["Estática sanguina"] = {
271890,
271894,
271895,
272582,
},
["Terminar escolta"] = {
271892,
},
["Cosmetic - SitGround + UseStanding (Sethrak Crystal) Breakable"] = {
271897,
},
["Send Event - Quests Accepted - Maokka"] = {
271900,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab)"] = {
271901,
},
["Provocar al objetivo de Talanji"] = {
271908,
},
["Provocar al objetivo de Thalyssra"] = {
271909,
},
["Provocar al objetivo de Rokhan"] = {
271910,
},
["Provocar al objetivo de Sansa"] = {
271911,
},
["Provocar al objetivo de Nathanos"] = {
271912,
},
["Provocar al objetivo de Malcolm"] = {
271913,
},
["Nova estruendosa"] = {
271914,
},
["Teletransporte: Thros"] = {
271921,
1285987,
},
["Cañón de azerita"] = {
271925,
273378,
277750,
277751,
277752,
282689,
284398,
284576,
284577,
286915,
286916,
286917,
304188,
304191,
304200,
},
["Destino congelado"] = {
271927,
},
["Witch Power FX"] = {
271928,
},
["Dummy Frost Aura"] = {
271929,
},
["Autodestrucción preparada"] = {
271932,
},
["War Machine Cleanup"] = {
271935,
},
["Recuperando placas"] = {
271936,
},
["Elaborar placa"] = {
271937,
},
["Cabecera de playa"] = {
271940,
292060,
},
["Fin"] = {
271942,
292829,
293630,
395717,
395718,
395721,
395722,
},
["Surging Darkness VO"] = {
271943,
},
["Leave Combat VO"] = {
271945,
},
["Invocar saco del tesoro"] = {
271947,
},
["Kill Player VO"] = {
271949,
271950,
},
["Emboscada - Rexxar"] = {
271951,
},
["Defeated VO"] = {
271957,
},
["Marcar objetivo de cañón"] = {
271958,
},
["Aggro VO"] = {
271959,
271961,
},
["Montículo de tierra"] = {
271969,
},
["Dreadbite Cover Spell"] = {
271970,
},
["Engendrar tortugas"] = {
271972,
292075,
},
["Voluntad de Rezan"] = {
271975,
271976,
},
["Engendrar aves"] = {
271980,
},
["Voluntad de la Reina alma en pena"] = {
271981,
271982,
},
["Reversión temporal"] = {
271984,
369719,
},
["Diario de pesca"] = {
271990,
},
["Invocar niño vulpera (rosa)"] = {
271995,
},
["Invocar niño vulpera (rojo)"] = {
271996,
},
["Invocar niño vulpera (anaranjado)"] = {
271997,
},
["Invocar niño vulpera (blanco)"] = {
271998,
},
["Spawn"] = {
272000,
272048,
272943,
273011,
274184,
276853,
281864,
281865,
319739,
319793,
319801,
320795,
336565,
336589,
343544,
343545,
344586,
345664,
350613,
350662,
350663,
350664,
350666,
350668,
350669,
350670,
351347,
351610,
351616,
369511,
462125,
1232899,
},
["Devorar tortuga"] = {
272003,
272050,
292201,
292277,
292850,
},
["Furia de los vulperas"] = {
272007,
},
["Spawn Crabs"] = {
272010,
},
["Colmillos demoníacos"] = {
272013,
},
["Charco de oscuridad"] = {
272014,
272015,
272024,
273360,
273361,
1309385,
},
["Perdido en la oscuridad"] = {
272018,
274387,
339149,
389849,
425751,
},
["Invocar saco del tesoro - Activar"] = {
272020,
},
["Corruptor's Pact Previs and Whisper"] = {
272023,
},
["Send Event - Vorrik Runs to Rakjan Peak"] = {
272029,
},
["8.0 Town Crier - Just Scroll"] = {
272039,
},
["Post Boss 3 Cinematic"] = {
272049,
},
["Check if quests have all been accepted"] = {
272051,
},
["Ankunda's Bite Charging 1"] = {
272052,
},
["Ankunda's Bite Charging 2"] = {
272053,
},
["Serpiente"] = {
272054,
272070,
272085,
272086,
},
["Piezas sintéticas de AZ3-R1-T4"] = {
272056,
272057,
272058,
},
["Gafas girapiñones de AZ3-R1-T4"] = {
272059,
272060,
272061,
},
["Bifocales biónicos de AZ3-R1-T4"] = {
272062,
272063,
272064,
},
["Ópticas ortogonales de AZ3-R1-T4"] = {
272065,
272066,
272067,
},
["Rugido de Rezan"] = {
272071,
},
["Luz perseverante"] = {
272072,
272073,
},
["Previsualización de Gemido del Vacío"] = {
272074,
},
["Moving"] = {
272075,
},
["Coin Missile 1"] = {
272078,
},
["Drunk Cosmetic"] = {
272079,
},
["Mover a la izquierda"] = {
272081,
},
["Mover a la derecha"] = {
272082,
},
["Estandarte bendecido"] = {
272084,
272099,
},
["Synergistic Growth"] = {
272087,
},
["Equipar yelmo"] = {
272088,
},
["Golpe azotador"] = {
272098,
},
["Carrying Lumber"] = {
272105,
},
["Invocar a Parches"] = {
272108,
272194,
},
["Send Event - Quests Completed - Moxie"] = {
272112,
},
["Preparación de cañón"] = {
272113,
},
["Liberando un alma perdida"] = {
272116,
},
["Favor de Gonk"] = {
272118,
277236,
},
["Favor de Pa'ku"] = {
272119,
277124,
285976,
},
["Bendición del estandarte"] = {
272120,
},
["Favor de Akunda"] = {
272121,
277146,
},
["Favor de Kimbul"] = {
272123,
277163,
285978,
},
["Fruta dragón"] = {
272124,
},
["Atenuador de intromisiones mágicas"] = {
272126,
280732,
280733,
280734,
},
["Favor de Krag'wa"] = {
272128,
277119,
278297,
285979,
},
["Partir hacia Lordaeron"] = {
272129,
272130,
},
["Espacio"] = {
272134,
},
["Game Object Position Finder"] = {
272135,
},
["Salva férrea"] = {
272136,
272140,
272168,
272231,
272232,
272236,
272252,
277429,
277432,
277434,
277435,
277436,
277437,
},
["Reverse Ride Cannon SPECIAL"] = {
272138,
},
["Activar huevos míticos"] = {
272139,
},
["Visión borrosa"] = {
272145,
},
["Despawn Brother Alen"] = {
272152,
},
["AI Cast - Drain Power"] = {
272153,
},
["Send Event: Start Boss Fight"] = {
272154,
272155,
},
["Credit Dummy"] = {
272169,
},
["Multitajo"] = {
272172,
},
["Salto deslizante"] = {
272173,
},
["Esfera del olvido"] = {
272177,
272394,
272404,
272407,
272409,
284944,
435313,
435314,
435854,
435874,
436724,
},
["Flema del vacío"] = {
272180,
},
["El camino está despejado"] = {
272185,
},
["Estallido de azerita"] = {
272190,
272191,
274310,
277317,
277345,
283718,
285237,
},
["Mordedura glotona"] = {
272192,
},
["Shrink and regrow (2.5 sec)"] = {
272195,
},
["Carga de las sombras"] = {
272196,
272197,
452988,
},
["Invocar fantasma vengativo"] = {
272201,
},
["Investigation Target Visual"] = {
272204,
272217,
272218,
},
["Investigation Target Mirror Image"] = {
272206,
272208,
272210,
272219,
272220,
272221,
272222,
},
["Extracción de tubérculo"] = {
272207,
},
["Extracción de tubérculo terminada"] = {
272209,
},
["Tubérculo misterioso"] = {
272211,
},
["Farmhand Ping"] = {
272223,
},
["AI Cast - Unlocking Cage"] = {
272224,
},
["Desbloquear"] = {
272225,
403008,
1251085,
1251086,
1251087,
1251088,
},
["Protejan el nido"] = {
272235,
},
["Escupida tóxica"] = {
272242,
},
["Fauces de las profundidades"] = {
272243,
},
["Naufragar"] = {
272245,
},
["Invocar alma inestable"] = {
272247,
},
["Colmillos curvos"] = {
272249,
},
["Tierra quebradiza"] = {
272250,
272255,
},
["Teletransporte: Atal'Dazar"] = {
272256,
},
["Rencor enano"] = {
272259,
},
["Teletransporte: Reposo de los Reyes"] = {
272261,
1289778,
},
["Teletransporte: Puerto Libre"] = {
272262,
},
["Teletransporte: Santuario de la Tormenta"] = {
272263,
},
["Teletransporte: Asedio de Boralus"] = {
272264,
272265,
},
["Furia de la madreguerra"] = {
272266,
},
["Teletransporte: Templo de Sethraliss"] = {
272267,
1289782,
},
["Teletransporte: EL FILÓN"] = {
272268,
},
["Teletransporte: Bardoma"] = {
272269,
},
["Teletransporte: Tol Dagor"] = {
272270,
},
["Teletransporte: Mansión Tarjasenda"] = {
272271,
},
["Cuero de la tempestad endurecido"] = {
272278,
},
["Teletransporte: Uldir"] = {
272280,
},
["Aplastamiento oscuro"] = {
272283,
},
["Salir del cañón"] = {
272286,
},
["Recuerdo no deseado"] = {
272287,
272371,
},
["Teletransporte: MADRE"] = {
272288,
},
["Teletransporte: Elemental de sangre"] = {
272289,
},
["Teletransporte: Zek'voz"] = {
272290,
},
["Teletransporte: Devorador fétido"] = {
272291,
},
["Teletransporte: Zul"] = {
272292,
},
["Teletransporte: Mythrax"] = {
272293,
},
["Teletransporte: G'huun"] = {
272294,
},
["Premio con patas"] = {
272295,
272296,
},
["Cosmetic - Guard Stance while Walking"] = {
272298,
273268,
275258,
},
["Rakjan el Inquebrantable"] = {
272299,
273979,
},
["Regreso al Pico de Rakjan"] = {
272300,
273983,
280980,
},
["Lightning Bomb - NOT USED"] = {
272302,
},
["Carga de Vorrik"] = {
272305,
},
["Kill Credit: Burn Stockpiles"] = {
272306,
},
["Sethrak Missiles (Spiral Vortex)"] = {
272307,
},
["Sethrak Explosion (Final Barrier Death)"] = {
272308,
},
["Crear objetos"] = {
272309,
},
["Cabeza de Tongo"] = {
272310,
},
["Sello del destino implacable"] = {
272311,
272314,
363804,
},
["Vesania de Zul"] = {
272313,
363806,
},
["Tragar poción"] = {
272315,
},
["Teletransporte a Puente Leviatán"] = {
272316,
},
["Dragon RP Flight Exclusion Aura"] = {
272317,
},
["Dragon RP Flight Exclusion Aura Cancel"] = {
272318,
},
["Send Event - Vorrik Gets Charged Up"] = {
272319,
},
["Kill Credit: Meijani Protected"] = {
272321,
},
["Reaccionar"] = {
272327,
290744,
290867,
300039,
300041,
300046,
},
["Conversation: Akunda's Blessing"] = {
272330,
},
["Cancelar transporte"] = {
272334,
},
["Recuerdo fragmentado"] = {
272339,
},
["Post Boss 3 Convo"] = {
272340,
},
["Expulsión de azerita"] = {
272342,
},
["Explosión distorsionada"] = {
272344,
329379,
},
["Mordedura umbría"] = {
272345,
1222242,
1222341,
1227768,
},
["Tormento interior"] = {
272346,
},
["Ventilar azerita"] = {
272349,
272350,
},
["Puños del rompeador de asedio"] = {
272353,
},
["Emisión nociva"] = {
272355,
},
["Estruendos de comelodo"] = {
272357,
},
["Mod Scale -23%"] = {
272359,
},
["Rebosante de poder"] = {
272360,
},
["Polvo de comelodo"] = {
272362,
},
["Impacto potenciado de Vorrik"] = {
272363,
},
["Arrojar alquitrán"] = {
272364,
},
["Reclamación de alma"] = {
272365,
},
["Indicar a Zallestrasza que interrumpa la canalización"] = {
272372,
},
["Lanzamiento de dagas"] = {
272379,
},
["Ankunda's Bite Charging 0"] = {
272381,
},
["En cola"] = {
272386,
},
["Sujetar cañón"] = {
272389,
},
["Invocar crustájeos de guerra"] = {
272390,
272391,
},
["Llamar a crustájeos de guerra"] = {
272392,
},
["Hondonada Olvidada"] = {
272395,
},
["Kill Credit: Jamil"] = {
272400,
},
["Kill Credit: Jol"] = {
272401,
},
["Lanzamiento con rebote"] = {
272402,
},
["Sombra de Bwonsamdi"] = {
272403,
},
["Reform Visual"] = {
272405,
},
["Reformar estado"] = {
272406,
272408,
},
["Arrastrando arpón"] = {
272412,
272413,
272416,
},
["Akunda's Bite Spawn Dummy Visual"] = {
272414,
},
["Despawn Bwonsamdi and Torga Summons"] = {
272417,
272833,
},
["Teletransporte a cima del elevador"] = {
272419,
281598,
284953,
},
["Artillería de avistadores"] = {
272421,
272422,
272425,
272426,
304913,
471578,
471579,
471580,
},
["Invocar a la Liga de Arathor"] = {
272423,
272424,
},
["Kill Credit Bot Buster Bomb"] = {
272429,
},
["Effigy Credit"] = {
272430,
},
["Muerte de orbe"] = {
272431,
},
["Mordedura vil"] = {
272435,
},
["Hoja de trituradora"] = {
272437,
272444,
},
["Mordedura multifacética"] = {
272439,
},
["Satén de las profundidades bordado"] = {
272440,
},
["Arrojar cebolla"] = {
272442,
},
["Invocar personajes con misión"] = {
272448,
},
["Sables conductores"] = {
272452,
272453,
272454,
272455,
},
["Cielo borrascoso"] = {
272458,
},
["Goal (Kelp)"] = {
272459,
},
["Gancho óseo"] = {
272461,
},
["Invocar montura de krolusko"] = {
272465,
},
["Hoja Corazón Negro"] = {
272466,
},
["Fragmento de existencia"] = {
272467,
272480,
272487,
},
["Embate abisal"] = {
272469,
},
["Evasivo"] = {
272471,
315607,
315608,
315609,
},
["Murcipeste de Entrañas"] = {
272472,
},
["Llamado del colmillo"] = {
272473,
272474,
},
["Pergamino de expiación"] = {
272476,
},
["AE Credit"] = {
272479,
},
["Bestia de río de guerra feroz"] = {
272481,
},
["Aniquilación radicular"] = {
272486,
272489,
272490,
272493,
},
["Llamar a Ánima bruja"] = {
272494,
272500,
},
["Despejar barricada"] = {
272499,
272509,
272514,
},
["Return Home START Aura"] = {
272501,
},
["Return Home Remove START Aura"] = {
272503,
},
["Trampa herbácea - Naufragio"] = {
272510,
},
["Prisionero"] = {
272512,
325639,
325699,
325704,
},
["Corrupción virulenta"] = {
272513,
273486,
273540,
277081,
},
["Kill Credit: Pull Lever"] = {
272515,
},
["Salva de hoja de navaja"] = {
272516,
275774,
278045,
339921,
},
["Kill Credit: Get Dressed"] = {
272517,
},
["Mordedura carmesí"] = {
272518,
},
["Credit Conversation"] = {
272519,
},
["Fail Conversation"] = {
272521,
},
["Misil nuclear invisible"] = {
272522,
330936,
},
["Desmontar elevador"] = {
272524,
},
["Cortable"] = {
272529,
323964,
},
["Lanzar cebo"] = {
272531,
272534,
272548,
451854,
},
["Cancelar Malas marcas"] = {
272532,
},
["Ruina inminente"] = {
272533,
272536,
272541,
272543,
272544,
279566,
364348,
387158,
},
["Oscuridad sobrenatural"] = {
272537,
},
["Escudo de Rakera"] = {
272545,
},
["Furia banana"] = {
272546,
272547,
274936,
274941,
274942,
275132,
},
["Aura: Can Click Pot"] = {
272549,
},
["Aura: Can Click Small Bowls"] = {
272550,
},
["Aura: Can Click Powder"] = {
272551,
},
["Aura: Can Click Sea Urchin Brine"] = {
272552,
},
["Aura: Can Click Scroll"] = {
272553,
},
["Kill Credit: Big Jar"] = {
272555,
},
["Escena de Puerto del Puente"] = {
272556,
},
["Kill Credit: Scroll"] = {
272557,
},
["Kill Credit: Spices"] = {
272558,
},
["Kill Credit: Urchin Brine"] = {
272559,
},
["Kill Credit: Pot"] = {
272560,
},
["Invocar a Jol"] = {
272561,
},
["Cosmetic - WAHang01 Breakable - With Shackles"] = {
272562,
},
["Invocar a Jamil"] = {
272563,
},
["Toki Talk Leave End"] = {
272565,
},
["Pétalo navaja"] = {
272566,
278044,
339922,
},
["Combustible volátil"] = {
272568,
273199,
444355,
},
["Comer cebo"] = {
272569,
},
["Aguas asfixiantes"] = {
272571,
},
["Trigger Lilian"] = {
272573,
},
["Mordisco de crustájeo"] = {
272576,
},
["Señalizando"] = {
272578,
272580,
},
["Combustible inflamable"] = {
272584,
272586,
277735,
},
["Mordedura de acero"] = {
272585,
},
["Heridas putrefactas"] = {
272588,
},
["Sea Mine Toss Activate"] = {
272589,
},
["Tentáculo abisal"] = {
272592,
},
["A Ping"] = {
272595,
},
["B Ping"] = {
272596,
},
["Abandonar M:51696"] = {
272597,
},
["Sea Mine Activate Remove Aura"] = {
272598,
},
["Criteria 1 Complete"] = {
272599,
},
["Criteria 2 Complete"] = {
272600,
},
["Criteria 3 Complete"] = {
272601,
},
["Criteria 4 Complete"] = {
272602,
},
["Criteria 5 Complete"] = {
272603,
},
["Reverse Cast Ride Vehicle, Seat 2 (Do Not Face)"] = {
272606,
},
["Mirada enloquecedora"] = {
272609,
272635,
272653,
293957,
314205,
},
["Toki Talk Leave Early"] = {
272624,
},
["Invocar niño tortollano"] = {
272629,
272630,
},
["Maza brutal"] = {
272631,
},
["Teletransporte a Tiragarde."] = {
272636,
},
["Invocar a Kiro"] = {
272637,
317991,
},
["Cosmetic - Alpha State 20%"] = {
272638,
},
["Cosmetic - Alpha State 30%"] = {
272639,
},
["Cosmetic - Alpha State 35%"] = {
272640,
},
["Cosmetic - Alpha State 15%"] = {
272641,
275236,
},
["Patada de gallina"] = {
272645,
},
["Da vuelta esta batalla"] = {
272649,
272650,
},
["Orden de mascota"] = {
272651,
},
["Administrar poción"] = {
272656,
},
["Bilge Rat Party Intro Conversation"] = {
272660,
281340,
},
["Advertir a los jugadores de Cosecha de almas"] = {
272661,
},
["Anzuelo de hierro"] = {
272662,
454546,
},
["Blood Clone Cosmetic"] = {
272663,
340292,
},
["Burning Soul Cosmetic Visual"] = {
272666,
},
["Blood Clone Cosmetic Death"] = {
272667,
},
["Hemet Nesingwary"] = {
272671,
},
["Simulacro de sangre"] = {
272672,
272674,
},
["Anular Orden de mascota"] = {
272676,
},
["Entereza del oso"] = {
272679,
388035,
392956,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
