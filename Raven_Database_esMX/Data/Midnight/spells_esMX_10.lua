local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Águila en picado"] = {
219397,
390241,
390253,
390278,
},
["Valor del Comandante"] = {
219410,
219565,
219567,
219568,
219634,
219650,
},
["Desgarrador de dimensión"] = {
219415,
457025,
},
["Marca del castigador"] = {
219427,
219428,
219429,
219430,
219433,
},
["Escalar aura de Hati"] = {
219435,
},
["Grimorio de las shivarra"] = {
219437,
225556,
},
["El Ojo del Cuervo: conversación privada"] = {
219438,
},
["Kramer Test MC Summon"] = {
219439,
},
["Grimorio del señor del vacío"] = {
219446,
225558,
},
["Grimorio del abisal"] = {
219460,
225553,
},
["Orbe explosivo"] = {
219462,
219464,
240445,
249439,
},
["Canal de crisálida"] = {
219465,
},
["Grimorio del guardia de cólera"] = {
219468,
225559,
},
["Invocar orbes explosivas"] = {
219469,
},
["Agitación eterna: visual de engendro fantasma"] = {
219473,
},
["General Trigger 99"] = {
219474,
255576,
275120,
},
["Barrendero"] = {
219475,
219477,
219482,
219483,
219488,
219496,
219498,
},
["Infernal de vínculo vil"] = {
219479,
},
["Traje de velo de invierno desechable"] = {
219485,
222368,
},
["Activador de área explosión de ilusiones"] = {
219489,
},
["Explosión de ilusión"] = {
219491,
},
["Cosmetic Exit"] = {
219499,
},
["Cosmetic Arrival No Portal"] = {
219500,
},
["Vuelo a Infralar - Cancelar escena"] = {
219501,
},
["Ventisca escarcha vil"] = {
219505,
219506,
},
["Nova Corazón Oscuro"] = {
219507,
},
["Reuniendo a los tejesueños: abandonar"] = {
219508,
},
["Relámpago crepitante de buey"] = {
219509,
219511,
},
["Glifo de relámpago crepitante de buey"] = {
219510,
232274,
},
["Relámpago crepitante de grulla"] = {
219512,
219514,
},
["Artifact Upgrade Transition Test - 4 - Arms Warrior"] = {
219516,
},
["Rakeesh reacciona a los portales"] = {
219517,
219667,
},
["No es fácil pescar diablillos"] = {
219519,
},
["Invocar Señor de la ira vínculo vil"] = {
219522,
219541,
219576,
},
["Peste podrida"] = {
219524,
412990,
},
["Saludo de Arluin en cambio de fase"] = {
219526,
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
["Lanzar masa de la Pesadilla"] = {
219539,
219545,
219566,
},
["Diálogo de finalización de Arluin"] = {
219543,
},
["Diálogo de inicio de Arluin"] = {
219547,
},
["Niskara - Odyn - Cabeza parlante 01"] = {
219550,
},
["Conversación - Égida se entrega"] = {
219552,
},
["Follaje atormentador"] = {
219554,
219579,
},
["Glifo de la gracia de Yu'lon"] = {
219557,
225547,
},
["Gracia de Yu'lon"] = {
219558,
414131,
414143,
},
["Buscar a Timirgos"] = {
219564,
},
["Lanzar chatarra"] = {
219569,
223179,
241914,
265390,
294035,
294298,
337354,
440551,
461315,
474438,
1291933,
1291934,
1291935,
1306014,
1306127,
1306137,
1306145,
},
["Aura de prueba de imagen de Mimiron"] = {
219570,
},
["Descarga mortal de escarcha vil"] = {
219571,
},
["Arrojar diablillo llama vil"] = {
219575,
241917,
241918,
},
["Baba de sombra"] = {
219577,
346751,
346752,
346753,
346754,
346755,
},
["¡Ese es mío!"] = {
219578,
219590,
219637,
219640,
219652,
460154,
},
["Polen tormentoso"] = {
219580,
},
["Agitación eterna: Misil de alma 02"] = {
219581,
},
["Agitación eterna: Misil de alma 01"] = {
219582,
},
["Visual de aparición del Invasor de la Legión (choque contra el suelo)"] = {
219584,
},
["Efecto de Trogg devastado"] = {
219587,
},
["Colapso de los cimientos"] = {
219591,
219600,
},
["Glifo de Abrasar"] = {
219592,
225546,
},
["Lanzar diablillo timador"] = {
219593,
241921,
},
["Desbloquear misiones de Mimiron"] = {
219599,
},
["Quitanieves"] = {
219601,
219602,
219610,
219612,
219625,
},
["Reputación de jefe del calabozo Valarjar"] = {
219605,
},
["Estallar Troggs"] = {
219606,
},
["Reputación de jefe del calabozo de la tribu de Altamontaña"] = {
219607,
},
["Reputación de jefe del calabozo de los guardianes"] = {
219609,
},
["Infusión de ley"] = {
219611,
219836,
225976,
226002,
},
["Aura cerca de Rax"] = {
219613,
},
["¡Cruce de cables!"] = {
219614,
219618,
219623,
219628,
219629,
243926,
},
["Mejora 2.0 [Todos] - Al hablar con Dechado"] = {
219615,
},
["Crear cargamento - Tropa - Brujo - Diablillo - Tutorial de diablillo"] = {
219621,
},
["Poción experimental"] = {
219622,
219723,
219725,
219726,
219730,
219731,
219841,
219842,
219845,
219862,
219863,
219864,
219988,
},
["Lanza de corrupción emergente"] = {
219627,
},
["Glifo de proporciones polimórficas"] = {
219630,
225545,
},
["Enciende la mecha"] = {
219631,
223215,
268412,
428464,
441545,
},
["Proporciones de Polimorfia"] = {
219632,
219641,
},
["Cohetes C-A-O-S"] = {
219635,
219639,
219833,
219838,
},
["Corrupción en erupción"] = {
219636,
},
["¡¡¡¡¡FATALIDAAAAAAAAAAAAAAD!!!!!"] = {
219649,
},
["Conversación de jefe final de Ulduar"] = {
219658,
},
["Entregando partes"] = {
219662,
},
["Armas heroicas"] = {
219663,
222351,
},
["Entregar cambiador de esencia"] = {
219664,
},
["Corrupción controlada"] = {
219665,
219675,
},
["Coloca la carga"] = {
219666,
},
["Desaparición fantasmal"] = {
219670,
},
["Addie Chisparisma"] = {
219671,
},
["Estado de cristal"] = {
219672,
},
["Glifo de destello cegador"] = {
219678,
225549,
},
["Cancelar aura del ojo"] = {
219684,
},
["Cosmetic Nightborne Small Arcane Bomb"] = {
219685,
},
["Invocar Cristal de pesadilla"] = {
219695,
},
["Visual de vehículo del Hechicera eredar"] = {
219696,
},
["El ataque de Emmarel"] = {
219698,
219699,
},
["Invocar a Emmarel Velasombra"] = {
219700,
},
["Descifrando la carta: Escena del cliente"] = {
219701,
},
["Invocar hermanas"] = {
219702,
219703,
219704,
},
["Portal demoníaco a Dalaran"] = {
219705,
221318,
},
["Conversación - Fin del escenario"] = {
219706,
219927,
},
["Test Enslave"] = {
219707,
},
["Cráneo del demonio"] = {
219708,
},
["Visual de aparición del Invasor de la Legión (hermanas)"] = {
219709,
},
["Entrega de Artefacto vetusto"] = {
219710,
},
["Almas tocadas por la vileza"] = {
219714,
},
["Tierra oscurecida"] = {
219717,
219718,
},
["Opresión del horror"] = {
219719,
219720,
},
["Husmeando un poco"] = {
219722,
},
["Campaña: tutorial - construcción de tropas"] = {
219728,
},
["Construir tropa - Diablillo - Tutorial"] = {
219732,
},
["Carga de la naturaleza"] = {
219733,
219734,
219735,
219736,
219737,
219738,
},
["Crear carga - Tropa - Chamán - B - Tutorial de Elementales inferiores"] = {
219743,
},
["Glifo de almas tocadas por maná"] = {
219744,
225529,
},
["Armar tropa - Chamán - Tutorial de Elementales inferiores"] = {
219745,
},
["Almas tocadas por maná"] = {
219746,
},
["Conversación: Helcular"] = {
219747,
219749,
219750,
219751,
219752,
219753,
219754,
219755,
220299,
220300,
220301,
220302,
220303,
220305,
220307,
220309,
220310,
220311,
220312,
220313,
220314,
220315,
220316,
220317,
},
["Seguidor: Calia Menethil"] = {
219756,
},
["Seguidor: Suma sacerdotisa Ishanah"] = {
219757,
},
["Seguidor: Zabra Hexx"] = {
219758,
},
["Seguidor: Yalia Murmullo Sabio"] = {
219759,
},
["Seguidor: Engendro de luz"] = {
219761,
},
["Seguidora: Mariella Ward"] = {
219762,
},
["Seguidor: Natalie Seline"] = {
219763,
},
["Seguidor: Alonsus Faol"] = {
219764,
},
["Crear carga - Tropa - Monje - Niuzao - Tutorial de Iniciado del buey"] = {
219765,
},
["Construir tropa - Estudiante de Niuzao - Tutorial del iniciado del buey"] = {
219766,
},
["Conversación de Caminante del valle 2"] = {
219768,
},
["Conversación del Caminante del valle 3"] = {
219769,
},
["Conversación del Caminante del valle 4"] = {
219770,
},
["Conversación del Caminante del valle 1"] = {
219771,
},
["Cordura prolongada"] = {
219772,
},
["Hechizo de refugio Rama cristalizada"] = {
219773,
},
["Crear cargamento - Tropa - Guerrero - Tutorial de Aspirante de Valarjar"] = {
219776,
},
["Construir tropa - Guerrero - Tutorial de Aspirante de Valarjar"] = {
219777,
},
["Invocar al Caminante del valle"] = {
219778,
},
["Marcha de los Malditos"] = {
219779,
280011,
280143,
280149,
363116,
363133,
363233,
364020,
1316728,
1316797,
},
["Inmunidad de marcha de los Malditos"] = {
219780,
},
["Crear cargamento - Tropa - Pícaro - Tutorial de bandidos"] = {
219781,
},
["Construir tropa - Pícaro - Tutorial de bandidos"] = {
219782,
},
["Crear cargamento - Tropa - Paladín - Tutorial de escuderos de la Mano de plata"] = {
219783,
},
["Construir tropa - Tutorial de escuderos paladines de la Mano de plata"] = {
219784,
},
["Angustia liberada"] = {
219785,
},
["Osario"] = {
219786,
219788,
},
["Crear cargamento - Tropa - Mago - Tutorial de los elementales de agua"] = {
219787,
},
["Construir tropa - Tutorial del mago de los elementales de agua"] = {
219789,
},
["Crear carga - Tropa - Cazador - Tutorial de los arqueros"] = {
219790,
},
["Construir tropa - Tutorial de los arqueros cazadores"] = {
219791,
},
["Crear cargamento - Tropa - Druida - Tutorial del antárbol"] = {
219792,
},
["Construir tropa - Tutorial del antárbol druida"] = {
219793,
},
["Sendaluz"] = {
219794,
219795,
219798,
},
["Crear carga - Tropa - Cazador de demonios - Tutorial de los guerreros lengua de ceniza"] = {
219796,
},
["Construir tropa - Cazador de demonios - Tutorial de los guerreros lengua de cenizas"] = {
219797,
},
["Erupción corrupta"] = {
219799,
219800,
219804,
219805,
},
["Crear Cargamento - Tropa - Caballero de la Muerte - Tutorial de necrófagos"] = {
219801,
},
["Construir tropa - Caballero de la muerte - Tutorial de necrófagos"] = {
219802,
},
["Lanzamiento de hielo"] = {
219803,
},
["Inicializar - Heroico"] = {
219806,
},
["Cronomatón"] = {
219808,
},
["Lápida"] = {
219809,
},
["Absorber piedras ley"] = {
219813,
},
["Orbes temporales"] = {
219815,
},
["Bomba de mecha corta"] = {
219817,
219997,
219999,
220000,
220001,
},
["Activador de área del barco"] = {
219822,
},
["Cosmetic Nightborne Large Arcane Bomb"] = {
219825,
},
["¡Estoy en un barco!"] = {
219828,
},
["Escena de cetro de Brujo "] = {
219829,
},
["Cetro de Sargeras"] = {
219839,
},
["Luz de A'dals"] = {
219840,
},
["Invocar hipogrifo de montar"] = {
219844,
},
["La fuerza de la Mano de plata"] = {
219853,
},
["Vínculo de fuego fatuo"] = {
219856,
},
["Ascenso del fantasma purificado"] = {
219857,
},
["Encontrar víctima"] = {
219867,
},
["Víctima encontrada"] = {
219868,
},
["Kill Credit: Listened to Gul'dan"] = {
219870,
},
["Cristal de enfoque vil"] = {
219871,
},
["Saltar a la víctima"] = {
219872,
},
["Aura de reverencia"] = {
219873,
},
["Volar al final"] = {
219877,
219917,
},
["Acólito"] = {
219878,
219879,
219880,
},
["Planta la semilla del sueño"] = {
219881,
224471,
},
["Crear carga - Tropa - Sacerdote - Dechados"] = {
219886,
},
["Construir tropa - Sacerdote - Dechados"] = {
219887,
},
["Crear carga - Tropa - Sacerdote - Tutorial de acólitos"] = {
219888,
},
["Construir tropa - Sacerdote - Tutorial de acólitos"] = {
219889,
},
["Zelote"] = {
219896,
},
["Zelot"] = {
219897,
219898,
},
["Zelote oscuro"] = {
219899,
219900,
219901,
},
["Crear carga - Tropa - Sacerdote - Zelotes oscuros"] = {
219903,
},
["Construir tropa - Sacerdote - Zelotes oscuros"] = {
219905,
},
["Aura de Deshonra"] = {
219909,
},
["Deshonra"] = {
219911,
},
["[DND] Leave"] = {
219912,
223913,
272703,
272781,
},
["Abandonar misión - Ubicación del Brujo - Ritual arruinado"] = {
219918,
219919,
},
["Sobrecargar el portal"] = {
219920,
219923,
},
["Lanzar vegetal"] = {
219921,
},
["Vehículo de lanzamiento de vegetal"] = {
219922,
},
["Impacto vegetal"] = {
219924,
},
["Salpicadura de estofado"] = {
219925,
},
["Sostener vegetal"] = {
219928,
},
["Recarga"] = {
219929,
232866,
287766,
386921,
412189,
430002,
455031,
461796,
464587,
1214053,
1214060,
1217666,
1223026,
1242805,
1287475,
1287490,
},
["Cancelar sostener vegetal"] = {
219931,
},
["Vehículo de lanzamiento de cangrejos"] = {
219933,
},
["Meteoro de las Sombras"] = {
219934,
219939,
219940,
219944,
223066,
223119,
},
["Lanzar cangrejo"] = {
219935,
},
["Impacto del cangrejo"] = {
219936,
},
["Sostener cangrejo"] = {
219937,
},
["Cancelar sostener cangrejo"] = {
219938,
},
["Conversación de Caminante del valle 5"] = {
219942,
},
["Vehículo de lanzamiento de grano"] = {
219945,
},
["Lanzar granos contundentes"] = {
219946,
},
["Impacto del grano"] = {
219947,
},
["Sostener granos"] = {
219948,
},
["Cancelar sostener granos"] = {
219949,
},
["Mantener invocación del caminante del valle"] = {
219953,
},
["Marcar al caminante del valle 1"] = {
219954,
},
["Conversación de Ysera Malfurion"] = {
219955,
},
["Marcar al caminante del valle 2"] = {
219956,
},
["Marca de Baldrazar"] = {
219957,
219958,
},
["Marca explosiva"] = {
219959,
374567,
374570,
374582,
},
["Mente atrofiada"] = {
219963,
405631,
},
["Force Add Advert"] = {
219968,
219971,
219972,
219973,
219974,
224898,
224961,
224962,
224963,
224964,
224965,
224966,
},
["Lanzar misión: Madre Ozram"] = {
219969,
},
["Investigación de conocimiento del artefacto"] = {
219976,
222454,
222455,
222456,
222457,
222458,
222459,
222460,
222461,
222462,
222463,
222464,
235765,
237255,
237256,
237257,
237258,
237259,
237262,
237263,
237264,
237265,
237266,
237267,
237268,
},
["Consumir Guardapelo carbonizado"] = {
219977,
},
["Piroexplosión vil"] = {
219980,
},
["Pronostico de Piroexplosión vil"] = {
219981,
},
["Arañazo vil"] = {
219987,
},
["Invocar a Cañonero Dargal"] = {
219989,
220009,
228199,
},
["Invocar al Comandante Jarod Cantosombrío"] = {
219993,
219994,
220055,
220056,
226685,
226686,
},
["Canibalismo cosmético"] = {
219996,
225476,
},
["Cronista"] = {
219998,
},
["Soltar trampas estáticas"] = {
220002,
220003,
},
["Armonía arcana"] = {
220004,
332769,
332777,
384455,
1244328,
},
["Armonía de escarcha"] = {
220007,
411649,
},
["Peznado"] = {
220008,
},
["Burbuja mágica"] = {
220014,
},
["Barrera anula magia."] = {
220015,
},
["Burbuja de vuelo flotante"] = {
220019,
228185,
},
["Marca de Iadreth - En combate"] = {
220020,
},
["Festín de los Bajos Fondos"] = {
220021,
220025,
},
["La magia del vuelo"] = {
220023,
},
["Finalizar misión."] = {
220026,
228899,
230407,
230900,
},
["Descarga de energía ley"] = {
220027,
},
["Cancelar a Jace invocada"] = {
220028,
},
["Estallido (Largo)"] = {
220029,
},
["Estallido (Medio)"] = {
220030,
},
["Estallido explosivo (corto)"] = {
220031,
},
["Marca de Iadreth - Charla"] = {
220033,
},
["Recuperar artefacto arcano"] = {
220034,
},
["Artefacto arcano"] = {
220035,
},
["Cabra comiendo"] = {
220036,
},
["Conversación: Orbes de comunicación"] = {
220038,
},
["Restaurar barrera"] = {
220039,
},
["Barrera a la deriva"] = {
220041,
},
["Cosmético del vendedor de pesca drodgar"] = {
220042,
},
["Carga conductiva"] = {
220043,
220048,
220049,
220053,
220059,
223920,
223921,
396983,
396993,
397051,
397052,
},
["Teletransporte: Corte de Estrellas"] = {
220052,
},
["Eliminar barreras de auras"] = {
220054,
},
["Invocar a Jarod y a la montura"] = {
220057,
},
["Imagen de Khadgar"] = {
220061,
},
["Ilusión mejorada"] = {
220063,
},
["Latido de corazón de artefacto en Playa Vetusta"] = {
220068,
},
["Artefacto desgastado"] = {
220069,
},
["La estatua despierta"] = {
220072,
},
["Baba del vacío"] = {
220074,
},
["Marcar a Boros"] = {
220077,
},
["Romper hechizo"] = {
220081,
},
["Repique de trueno"] = {
220082,
263365,
},
["Maldición de Ursaaj"] = {
220084,
},
["Rocío estancado"] = {
220089,
},
["Conversación - Caminata de Rogers"] = {
220090,
220091,
},
["Potenciación de Escarcha"] = {
220092,
},
["Potenciación de Fuego"] = {
220093,
},
["Cubierta Multidisparo"] = {
220096,
},
["Nieblas pútridas"] = {
220097,
220100,
220102,
220105,
},
["Muñeco AOE de Emmarel Velasombra"] = {
220099,
},
["Exposición Arcana"] = {
220114,
},
["Arnés de rata semental"] = {
220123,
220124,
220218,
},
["Asistencia de la archimaga Modera"] = {
220126,
},
["Tempestad resonante"] = {
220129,
220130,
220132,
220133,
1238873,
1238874,
1238875,
1238878,
},
["Detonador"] = {
220131,
},
["Colocando bombas"] = {
220137,
220215,
220216,
220217,
474546,
1233414,
},
["Event - Salute Dragoons"] = {
220142,
},
["Trampa de flecha"] = {
220147,
298295,
298297,
},
["Corte espiral"] = {
220148,
220192,
},
["Una distracción ardiente: Temporizador explosivo"] = {
220149,
},
["Alas fangosas"] = {
220158,
},
["Descarga masiva"] = {
220162,
},
["Salto chillón"] = {
220163,
220167,
},
["Embate violento"] = {
220168,
},
["Campeona: Valeera Sanguinar"] = {
220172,
},
["Cambio cruzado"] = {
220175,
},
["Cobertura de Sombras"] = {
220180,
},
["Bananas doradas"] = {
220181,
},
["Invocar Temerario"] = {
220182,
},
["Pedido de ayuda de Nobundo"] = {
220183,
},
["¡Vamos, vamos, vamos!"] = {
220185,
322447,
},
["Aura de objetivo de Nythendra"] = {
220189,
},
["Flamas andantes de Floki"] = {
220190,
},
["Tajo cruzado"] = {
220191,
220204,
220220,
},
["Invocar Engendro de luz"] = {
220193,
},
["Plan maestro"] = {
220195,
},
["Flama andante de Floki"] = {
220196,
},
["Embate ártico"] = {
220197,
220199,
220200,
392709,
},
["Visual de Paquete de paracaídas"] = {
220202,
},
["Interacción de Nobundo"] = {
220206,
},
["Retroceder"] = {
220207,
234791,
234792,
296101,
},
["Arneses de ratas sementales"] = {
220208,
220229,
},
["Beneficio de amenaza"] = {
220209,
},
["Rebobinar"] = {
220214,
363534,
363558,
384089,
395012,
395013,
421554,
436146,
436147,
436149,
442583,
},
["Ruptura desgarradora"] = {
220222,
},
["Heir Kill Credit W/Validator"] = {
220223,
},
["Heir Kill Credit - Force Cast"] = {
220224,
},
["Glifo de alas viles"] = {
220225,
220228,
225527,
},
["Alas viles"] = {
220230,
231981,
},
["Alas raídas"] = {
220231,
},
["Invocar a Astrix"] = {
220235,
},
["Tortugas de guerra mutantes jóvenes"] = {
220236,
},
["Cebo vil"] = {
220237,
},
["Glifo de enemigos viles"] = {
220240,
225528,
},
["Enemigos viles"] = {
220241,
},
["Glifo de enemigos de las sombras"] = {
220244,
225530,
},
["Enemigos de las sombras"] = {
220245,
},
["Lanza crocoliscos"] = {
220253,
},
["Reproducir escena: Cenarius perdido"] = {
220254,
},
["Arco iris en caída"] = {
220255,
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
["Disolver pesadilla - Escena de Cenarius"] = {
220270,
},
["Conversación - Caminata de Sylvanas"] = {
220271,
220290,
},
["Una distracción ardiente: escena del cliente"] = {
220272,
227076,
},
["Varita de maná salvaje"] = {
220273,
},
["Charla de Sylvanas"] = {
220274,
},
["Detención de la charla de Sylvanas"] = {
220275,
},
["Invocar acechador de desechos"] = {
220277,
},
["Protector de la Luz"] = {
220278,
},
["Glifo de Incendio"] = {
220279,
225548,
},
["Libre para todos JcJ"] = {
220282,
},
["Tajo de Luz"] = {
220283,
},
["Humo de caída períodica de sprint de pícaro"] = {
220284,
},
["Conductor de facción"] = {
220286,
},
["Invocar Ignoto"] = {
220287,
},
["Control mental múrloc"] = {
220292,
},
["Rescatar a Yalia"] = {
220294,
},
["Event - Tattersail Talk"] = {
220296,
},
["Munición arcana"] = {
220297,
220298,
},
["Atraído hacia las sombras"] = {
220306,
},
["Conversación de introducción de las Ruinas de Xuen 01"] = {
220319,
},
["Conversación de introducción de las Ruinas de Xuen 02"] = {
220320,
},
["Conversación de introducción de las Ruinas de Xuen 03"] = {
220321,
},
["Conversación de introducción de las Ruinas de Xuen 04"] = {
220322,
},
["Conversación de introducción de las Ruinas de Xuen 05"] = {
220323,
},
["Barrera de energía vil"] = {
220324,
},
["Masticar jaula"] = {
220326,
},
["Garfas en caída"] = {
220332,
220333,
220336,
},
["Aura de barrera de energía vil"] = {
220334,
220353,
},
["Golpe de desechos"] = {
220340,
220367,
1247653,
},
["Reiniciar objetivos de bonificación"] = {
220345,
220466,
375900,
},
["Escombros dentados"] = {
220352,
},
["Muerte de Skarn"] = {
220355,
},
["Marca de la grulla"] = {
220357,
228287,
},
["Golpes de ciclón"] = {
220358,
},
["El maestro espía cautivo: invocar a Taoshi"] = {
220359,
},
["Taoshi"] = {
220360,
},
["Cosmetic - Water Splash on Landing Interrupt 02 - Splash"] = {
220362,
},
["Lanzamiento de IA: monedas malditas"] = {
220363,
},
["Maldición del Tártaro"] = {
220366,
},
["Garra doble"] = {
220372,
220376,
},
["Cosmético de Golpe de desechos"] = {
220373,
},
["Portal demoníaco al Alto de Krasus"] = {
220374,
},
["Reiniciar objetivos de bonificación a cero"] = {
220375,
},
["Expansión de la colonia"] = {
220377,
220386,
220416,
},
["7.0 - Class Hall - All - Seal of Fate"] = {
220380,
},
["Radio cosmético de Golpe de desechos"] = {
220382,
},
["Llamar babosa de huesos ondulante"] = {
220385,
},
["Kalec llega"] = {
220389,
220392,
220393,
220398,
222148,
222150,
222151,
222152,
225398,
225400,
},
["Llamada del capitán"] = {
220399,
220400,
220401,
220402,
220406,
},
["Oleada de corrupción"] = {
220403,
1302826,
1314158,
},
["Caja enigmática"] = {
220407,
},
["El maestro espía cautivo: limpiar tiempo de reutilización de Desvanecerse"] = {
220408,
},
["Bendición de Helya"] = {
220409,
220411,
220414,
277062,
277063,
277064,
356892,
356897,
},
["Montar lanzador de boleadoras"] = {
220413,
},
["Iniciador de misión"] = {
220423,
},
["Mejora 2.0 - Sanador - Limpiar Especial de infantería"] = {
220424,
},
["Mejora 2.0 - Límpiame"] = {
220425,
},
["Golpe de garras"] = {
220426,
},
["Inspirar tripulación"] = {
220428,
220431,
},
["Activar llave de invocación"] = {
220430,
},
["Invocar demonio poco común"] = {
220432,
},
["Red del anillo de los magos"] = {
220435,
220449,
220450,
220451,
220452,
220453,
220463,
220464,
220465,
223429,
223430,
},
["Paliza revientacráneos"] = {
220436,
},
["Estela de Sombra"] = {
220441,
},
["Estela de Sombras"] = {
220443,
},
["Metralla cristalina"] = {
220445,
220523,
},
["Kill Credit: Velen's Vision"] = {
220446,
},
["Aura de marca de interrogatorio"] = {
220448,
},
["Visión de Velen"] = {
220461,
},
["Luz despertada"] = {
220473,
220898,
220905,
},
["Forúnculo de espalda"] = {
220475,
220476,
220477,
220478,
},
["Escenario de calentamiento del Templo del Tigre"] = {
220479,
},
["Destrero de la Muerte de la Espada de Ébano"] = {
220480,
},
["Orbe desestabilizado"] = {
220481,
220482,
220498,
220500,
220502,
},
["Destrero de la Muerte de Nazgrim"] = {
220484,
},
["Dragón enojado"] = {
220486,
},
["Destrero de la Muerte de Aterratrols"] = {
220488,
},
["Destrero de la Muerte de Melenablanca"] = {
220489,
},
["Destrero de la Muerte de Morgraine"] = {
220491,
},
["Toque de lo oculto"] = {
220492,
},
["Nube vil"] = {
220494,
220495,
231828,
231829,
},
["Dragón feliz"] = {
220496,
},
["Atraer a Jorhuttam"] = {
220497,
},
["7.0 DK Order Hall Mount Dummy"] = {
220499,
},
["Última carga de Nobundo fallida"] = {
220503,
},
["Cargador de la Mano de plata"] = {
220504,
220507,
},
["Kodo de la Mano de plata"] = {
220505,
},
["Elekk de la Mano de plata"] = {
220506,
},
["7.0 Paladin Order Hall Mount Dummy"] = {
220508,
},
["Manta de montura de tótem de sangre"] = {
220510,
220511,
233046,
},
["Poca salud quebrada"] = {
220512,
220573,
},
["Winter Veil Krosus"] = {
220518,
290339,
290341,
290342,
290343,
290345,
290349,
290443,
},
["Escala de modificación 25%"] = {
220520,
},
["Conjurar brebaje"] = {
220522,
},
["Charla de Rogers"] = {
220527,
},
["Buscando pelea: Rayo vil"] = {
220528,
},
["Objetivo alcanzado"] = {
220529,
220531,
},
["Golpe de colmillos gemelos"] = {
220530,
},
["Reducción"] = {
220532,
224433,
},
["Mordisco insaciable"] = {
220534,
},
["Animar mezclas"] = {
220535,
},
["Detención de charla de Rogers"] = {
220536,
},
["Crear un charco de brebajes"] = {
220537,
},
["Invocar un elemental de brebaje"] = {
220544,
},
["Cosmético de Pelofirme insaciable"] = {
220546,
},
["Druid Root - Ground"] = {
220554,
},
["Montar sable de maná"] = {
220556,
},
["Druid Root - Flying Target"] = {
220557,
},
["Descarga cargada"] = {
220569,
220581,
220597,
259744,
266056,
288128,
288129,
303607,
368294,
},
["Invocar hielo"] = {
220571,
251562,
},
["Niebla corrupta"] = {
220572,
397795,
},
["Visión de baja salud del sanador"] = {
220574,
},
["Caída de las Sombras"] = {
220575,
220576,
220578,
},
["Cosmetic Use Standing"] = {
220577,
},
["Cosmetic Kneel Down to Stand Up"] = {
220579,
},
["Mostrar Dominancia"] = {
220580,
},
["Rayo de esquirlas"] = {
220583,
},
["Emanación de los vientos"] = {
220584,
},
["Explosión estancada"] = {
220585,
277041,
},
["Buscando pelea: Teletransporte de salida de cloaca"] = {
220588,
},
["Por Ben"] = {
220589,
},
["Temporizador de habla 01"] = {
220590,
},
["Temporizador de habla 02"] = {
220591,
},
["Abrir caja enigmática"] = {
220592,
},
["Apariencia oculta desbloqueada - Pícaro, combate"] = {
220593,
},
["Invocar Su'esh"] = {
220595,
220614,
},
["Prelanzamiento - Funeral - Ventormenta - Volar 3"] = {
220598,
},
["Expulsión de veneno"] = {
220606,
220608,
220613,
1297313,
1297314,
},
["Leer las Estrellas"] = {
220618,
},
["Cargar aura de fase de Observación de espíritu"] = {
220619,
},
["Martillo de paladín"] = {
220620,
},
["Instantly Despawn Personal Phase - Hunter"] = {
220621,
},
["Golpe descompuesto"] = {
220622,
277043,
313213,
330697,
},
["Devorar demonio"] = {
220624,
221254,
},
["Adivino Estelar Etraeus"] = {
220629,
},
["Adivino Etraeus"] = {
220630,
},
["Hoja de Hechizo Aluriel"] = {
220633,
220634,
},
["Pisotón de guardián"] = {
220635,
},
["Haz de erradicación"] = {
220639,
220641,
},
["Cubierta de carga plumanívea"] = {
220643,
},
["Ánima tortuosa de las almas"] = {
220645,
},
["Autoaturdimiento eterno - Emoción de aturdimiento"] = {
220649,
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
["Marcar guardián"] = {
220659,
1228106,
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
257793,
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
["Furia de Kalecgos"] = {
220680,
220906,
220912,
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
["Noble sofisticado"] = {
220697,
},
["Poción de astucia de Valeera"] = {
220698,
},
["Centella del exarca caído"] = {
220699,
},
["Elixir de velocidad de Taoshi"] = {
220700,
},
["Corazón de la Corrupción"] = {
220701,
},
["Desbocado"] = {
220702,
220725,
287510,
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
["Tónico de agilidad de Tess"] = {
220711,
},
["La maza de guerra de Shirvallah"] = {
220712,
},
["Mezcla para la batalla de Jorach"] = {
220714,
},
["Espiral de la reina ahogada"] = {
220715,
},
["Ritual del verdugo"] = {
220718,
224834,
224835,
224844,
},
["Mezcla evasiva de Garona"] = {
220722,
},
["Semblante del primer heraldo"] = {
220724,
},
["Página del diario de Aponi"] = {
220726,
},
["Escupitajo ardiente"] = {
220728,
220736,
252526,
252528,
252531,
252533,
},
["La joya ardiente de Sargeras"] = {
220729,
},
["Poción de energía interminable de Tethys"] = {
220730,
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
["Apariencia oculta desbloqueada - Caballero de la Muerte, Sangre"] = {
220737,
},
["Apariencia oculta desbloqueada - Caballero de la Muerte, Escarcha"] = {
220740,
},
["Apariencia oculta desbloqueada - Caballero de la Muerte, Profano"] = {
220742,
},
["Apariencia oculta desbloqueada - Cazador de demonios, Caos"] = {
220744,
},
["Apariencia oculta desbloqueada - Cazador de demonios, Venganza"] = {
220745,
},
["Pergamino de teletransportación: Ravenholdt"] = {
220746,
},
["Apariencia oculta desbloqueada - Druida, Equilibrio"] = {
220747,
},
["Apariencia oculta desbloqueada - Druida, Feral"] = {
220748,
},
["Apariencia oculta desbloqueada - Druida, Guardián"] = {
220749,
},
["Apariencia oculta desbloqueada - Druida, Restauración"] = {
220750,
},
["Apariencia oculta desbloqueada - Cazador, Maestro de bestias"] = {
220751,
},
["Apariencia oculta desbloqueada - Cazador, Tirador"] = {
220752,
},
["Apariencia oculta desbloqueada - Cazador, Supervivencia"] = {
220753,
},
["Apariencia oculta desbloqueada - Mago, Arcano"] = {
220754,
},
["Apariencia oculta desbloqueada - Mago, Fuego"] = {
220755,
},
["Apariencia oculta desbloqueada - Mago, Escarcha"] = {
220756,
},
["Apariencia oculta desbloqueada - Monje, Maestro cervecero"] = {
220757,
},
["Apariencia oculta desbloqueada - Monje, Tejedor de niebla"] = {
220758,
},
["Apariencia oculta desbloqueada - Monje, Viajero del viento"] = {
220759,
},
["Apariencia oculta desbloqueada - Paladín, Sagrado"] = {
220760,
},
["Apariencia oculta desbloqueada - Paladín, Protección"] = {
220761,
},
["Apariencia oculta desbloqueada - Paladín, Retribución"] = {
220762,
},
["Agregar engendrador heroico"] = {
220763,
220788,
},
["Línea de gancho"] = {
220764,
220769,
220772,
220775,
},
["Embestida sombría"] = {
220765,
220894,
},
["Apariencia oculta desbloqueada - Sacerdote, Disciplina"] = {
220766,
},
["Teletransportación: Niskara"] = {
220767,
},
["Apariencia oculta desbloqueada - Sacerdote, Sagrado"] = {
220768,
},
["Apariencia oculta desbloqueada - Sacerdote, Sombra"] = {
220770,
},
["Apariencia oculta desbloqueada - Pícaro, Asesinato"] = {
220771,
},
["Apariencia oculta desbloqueada - Pícaro, Sutileza"] = {
220773,
},
["Apariencia oculta desbloqueada - Chamán, Elemental"] = {
220774,
},
["Apariencia oculta desbloqueada - Chamán, Encantamiento"] = {
220776,
},
["Apariencia oculta desbloqueada - Chamán, Restauración"] = {
220777,
},
["Apariencia oculta desbloqueada - Brujo, Aflicción"] = {
220778,
},
["Apariencia oculta desbloqueada - Brujo, Demonología"] = {
220779,
},
["Apariencia oculta desbloqueada - Brujo, Destrucción"] = {
220780,
},
["Apariencia oculta desbloqueada - Guerrero, Armas"] = {
220781,
},
["Apariencia oculta desbloqueada - Guerrero, Furia"] = {
220782,
},
["Apariencia oculta desbloqueada - Guerrero, Protección"] = {
220783,
},
["Conocimiento de Artefacto de libro robado"] = {
220784,
},
["Bendición del Alto vindicador"] = {
220785,
},
["Machaque doble"] = {
220786,
468579,
468580,
1267082,
},
["Teletransportación: Acceso de Llamarada Vil"] = {
220787,
},
["Bendición del Espíritu de águila activada"] = {
220789,
},
["7.0 World Quests - Launch Faction Quest Unlock"] = {
220790,
},
["Kill Credit: Eagle Blessing"] = {
220791,
},
["Vigía de la Luz"] = {
220792,
220887,
},
["Invocar calcomanía de Suelo santificado"] = {
220793,
},
["Invocar a Aponi"] = {
220794,
},
["Muñeco AOE de Emmarel Velasombra Plumanívea"] = {
220796,
},
["Krosus - Guardián de mascotas"] = {
220799,
220802,
220848,
222702,
},
["Mano helada"] = {
220817,
},
["Glifo de metamorfosis aterradora"] = {
220831,
},
["Vigilia"] = {
220842,
220843,
},
["PNJ se une a tu grupo"] = {
220846,
},
["Cajón sospechoso"] = {
220856,
},
["Talixae Corona del Festival de Invierno"] = {
220861,
},
["Winter Veil King Deepbeard"] = {
220862,
},
["Caja sospechosa"] = {
220865,
},
["Cancelar forma de espíritu"] = {
220869,
},
["Invocar Forma de vuelo espiritual"] = {
220870,
220900,
226290,
},
["Winter Veil Illysanna Ravencrest"] = {
220873,
},
["Conversación del ataque de Sylvanas - Introducción 03"] = {
220884,
},
["Conversación del ataque de Sylvanas - Salida 02"] = {
220885,
},
["Conversación del ataque de Sylvanas - Salida 03"] = {
220886,
},
["Conversación del ataque de Cringris - Introducción 03"] = {
220888,
},
["Conversación del ataque de Cringris - Salida 03"] = {
220889,
},
["Teletransportación + Aplicar Ilusión"] = {
220891,
},
["Teletransporte a taberna"] = {
220892,
},
["Gesta de calentamiento para la adquisición del Cazador de Supervivencia"] = {
220899,
},
["Sonido cosmético de Pisotón de Guardián"] = {
220902,
},
["Engendrar Thunderaan"] = {
220904,
},
["Desaparecer Thunderaan"] = {
220909,
},
["Suelo corrompido"] = {
220911,
220916,
221967,
221980,
363965,
363970,
363982,
1282643,
1282656,
},
["Corte"] = {
220913,
231006,
270544,
272502,
277483,
285681,
},
["Liberación abrumadora"] = {
220918,
220919,
220922,
},
["Incubar abominación"] = {
220921,
},
["Compañero animal"] = {
220923,
267116,
},
["Compañero animal - Misha"] = {
220927,
},
["Compañero animal - Leokk"] = {
220929,
},
["Información de la Legión"] = {
220935,
},
["Cubrir dagas"] = {
220940,
},
["Veneno tóxico"] = {
220941,
},
["Conversación: Salvar a Arator"] = {
220960,
222154,
},
["Conversación: Salvar a Delas"] = {
220962,
},
["Marcar misión despojada de bóveda de pícaro"] = {
220965,
221763,
221765,
},
["Junturas petrificadas"] = {
220969,
},
["Arco torbellino"] = {
220970,
},
["Invocar insecto"] = {
220978,
},
["Aliento de maná"] = {
220980,
},
["Ronda 1, ¡Lucha!: Aura de guardián Brazapopa"] = {
220988,
},
["Thal'kiel's Consumption SKULL TEST"] = {
220990,
},
["Voto decisivo"] = {
220991,
220992,
},
["Arcanista Shal'iman - Nivel 3"] = {
220993,
},
["Arcavellus - Nivel 3"] = {
220994,
},
["Brogozog - Nivel 3"] = {
220995,
},
["Capitán Volo'ren - Nivel 3"] = {
220996,
},
["Señor de la calamidad Kazrok - Nivel 3"] = {
220997,
},
["Señor infernal - Nivel 3"] = {
220998,
},
["Inquisidor Tivos - Nivel 3"] = {
220999,
},
["Normantis el Derrocado - Nivel 3"] = {
221000,
},
["Syphonus - Nivel 3"] = {
221001,
},
["Vorthax - Nivel 3"] = {
221002,
},
["Belisario Mox'na - Nivel 3"] = {
221003,
},
["Bodash el Acaparador - Nivel 3"] = {
221004,
},
["Oscuridad devoradora - Nivel 3"] = {
221005,
},
["Gurbog el Azotador - Nivel 3"] = {
221006,
},
["Shara Aliento Vil - Nivel 3"] = {
221007,
},
["Egyl el Sempiterno - Nivel 3"] = {
221008,
},
["Fathnyr - Nivel 3"] = {
221009,
},
["Glimar Puño de Hierro - Nivel 3"] = {
221010,
},
["Hannval el Carnicero - Nivel 3"] = {
221011,
},
["Isel la Maza - Nivel 3"] = {
221012,
},
["Rey sin nombre - Nivel 3"] = {
221013,
},
["Thane Irglov - Nivel 3"] = {
221014,
},
["Tiptog el Perdido - Nivel 3"] = {
221015,
},
["Urgev el Despellejador - Nivel 3"] = {
221016,
},
["Madre de linaje Shu'malis - Nivel 3"] = {
221017,
},
["Cyrilline - Nivel 3"] = {
221018,
},
["Sanaar - Nivel 3"] = {
221019,
},
["Vis'ileth - Nivel 3"] = {
221020,
},
["Kiranys Susurro del Amanecer - Nivel 3"] = {
221021,
},
["Perrexx - Nivel 3"] = {
221022,
},
["Skul'vrax - Nivel 3"] = {
221023,
},
["Theryssia - Nivel 3"] = {
221024,
},
["Thondrax - Nivel 3"] = {
221025,
},
["Gancho de mano secundaria"] = {
221026,
},
["Disparo de Cerdo callejero"] = {
221027,
},
["Descomposición inestable"] = {
221028,
221029,
221030,
},
["Cerdo callejero Ult"] = {
221031,
221032,
},
["Enjambre pútrido"] = {
221033,
221034,
221035,
221036,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 01"] = {
221037,
},
["Marca de gancho de Cerdo callejero"] = {
221038,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 02"] = {
221039,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 03"] = {
221040,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 04"] = {
221041,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 05"] = {
221042,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 06"] = {
221044,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 07"] = {
221045,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 01"] = {
221046,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 02"] = {
221047,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 03"] = {
221048,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 04"] = {
221049,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 05"] = {
221050,
},
["Salto de agarre"] = {
221051,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 06"] = {
221052,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 07"] = {
221053,
},
["Invocar gancho de Cerdo callejero"] = {
221054,
},
["Jalar de gancho de Cerdo callejero"] = {
221055,
},
["Gancho de cadena de Cerdo callejero"] = {
221056,
221060,
},
["Fuerza de gancho de Cerdo callejero"] = {
221058,
},
["Oleada de descomposición"] = {
221059,
265668,
278789,
382474,
},
["Reversa de gancho de Cerdo callejero"] = {
221061,
},
["Machaque de martillo"] = {
221069,
266933,
266962,
272188,
},
["Protección de escudo"] = {
221070,
},
["Disparo Grimm"] = {
221075,
221076,
},
["Lanzar pistolas"] = {
221082,
221083,
221084,
},
["Cosmetic - Human Male Kneeling + Spyglass"] = {
221085,
},
["Cosmetic Eat Cake"] = {
221086,
},
["La cubierta de la Oscuridad: Teletransporte a la Ciudad de Ventormenta"] = {
221088,
},
["Cosmetic Drink Wine"] = {
221091,
},
["Fase cosmética final de Reserva de mascotas"] = {
221099,
},
["Cosmetic Arcane Rune Base"] = {
221101,
},
["Cosmético - Golpe de relámpagos"] = {
221102,
},
["Bailarín ilusorio pequeño natonocturno"] = {
221103,
},
["Bailarina ilusoria natonocturna pequeña"] = {
221104,
},
["Invocar a Randril"] = {
221118,
},
["Engendro de baba"] = {
221123,
},
["Agregar Invocar babosa"] = {
221124,
},
["Sobrecarga arcana"] = {
221131,
221132,
222215,
222216,
388284,
388288,
388291,
404634,
404636,
404651,
404667,
404673,
409022,
422979,
422980,
422981,
470010,
470012,
470014,
470020,
470059,
1220497,
1220511,
1224432,
1231408,
1231469,
1238367,
1238369,
1238370,
1238446,
1238449,
1238450,
1238453,
1238454,
1238536,
1238537,
1238540,
1238541,
1238554,
1238555,
1241019,
1241022,
1241024,
1241030,
1241031,
1242237,
1242238,
1242241,
1242242,
1253597,
1253648,
},
["Lanzar La Legión ha vuelto"] = {
221136,
225763,
},
["Misión de lanzamiento de parche de prelanzamiento de Legion"] = {
221137,
},
["Invocar a Saepher"] = {
221138,
},
["Velen a O'ros"] = {
221150,
},
["Velen sostiene el Corazón de la Luz"] = {
221152,
},
["Liberar el Vacío"] = {
221156,
221158,
},
["Comprimir el Vacío"] = {
221160,
221162,
},
["Misión habilitada para apariencia de armas"] = {
221161,
},
["Pisotón de salto"] = {
221163,
221165,
},
["Fulminar"] = {
221164,
},
["Estallido de maná"] = {
221166,
221174,
},
["Fallo de llenar área rect."] = {
221167,
},
["Misión de Helgar disponible"] = {
221168,
},
["Desparramo"] = {
221173,
221189,
221191,
286894,
},
["Tormenta temporal"] = {
221185,
221192,
221194,
},
["Activador de área del Diario del Putricida"] = {
221190,
221195,
},
["Oveja detonante"] = {
221198,
},
["Ymiron Gossip Credit"] = {
221201,
},
["Activador de correa"] = {
221203,
221248,
},
["Soy el bastón de Adelee"] = {
221207,
},
["Soy el diario de Adelee"] = {
221214,
},
["Rocío de bilis"] = {
221215,
221218,
452651,
},
["Libro de reforma"] = {
221224,
221229,
},
["Arcanist Rescue Kill Credit"] = {
221233,
},
["Dar Deslizador de seguridad de portal"] = {
221234,
},
["Machaque de cuchilla"] = {
221243,
221244,
301818,
},
["Maldición del Guardia de la Fatalidad"] = {
221246,
},
["Conversación sobre pista 02"] = {
221252,
},
["¡Ánimo!"] = {
221257,
311926,
},
["¡Aplauso!"] = {
221258,
},
["Invocar a Timolain"] = {
221259,
},
["Teletransporte: Shal'aran"] = {
221260,
},
["Flujo temporal"] = {
221261,
234302,
299146,
299147,
299458,
305818,
305820,
310068,
310069,
395024,
395025,
395062,
395064,
395065,
395066,
395068,
395069,
395311,
408950,
413580,
414086,
414090,
414096,
415851,
417477,
417478,
417479,
},
["Inspeccionar cajón"] = {
221263,
},
["Transformar cajón"] = {
221264,
},
["Apagar Nobundo"] = {
221266,
},
["Seleccionar capitán"] = {
221272,
},
["Activador de saludo de Su'esh"] = {
221273,
},
["Rescatar apóstata"] = {
221274,
},
["Puerto de salida de aventura de Su'esh"] = {
221275,
},
["Iniciar Nobundo"] = {
221276,
},
["Llamar escudo"] = {
221277,
},
["Compañero animal - Huffer"] = {
221278,
},
["Cosmetic - Arcane Lightning"] = {
221279,
},
["Compañero animal - Espíritu"] = {
221280,
},
["Kill Credit: Onslaught Apostate"] = {
221281,
},
["Secretos del Kirin Tor"] = {
221282,
221321,
},
["Instantly Despawn Personal Phase - Warlock - Tomb of Sargeras"] = {
221286,
},
["Golpe de marea"] = {
221287,
},
["Llamar golpe"] = {
221288,
},
["Medidor de poder del brebaje despejado - Personal"] = {
221291,
},
["Escudo nocturno"] = {
221292,
},
["Torrente de FX de árbol"] = {
221294,
},
["Baluarte de Azzinoth"] = {
221299,
221408,
221414,
},
["Explosión de O'ros."] = {
221301,
},
["Condicionamiento mental"] = {
221302,
398077,
},
["Chisporroteo de tormenta de maná"] = {
221305,
},
["Perspicacia de Leokk"] = {
221310,
221332,
},
["El impostor: Interactuar con punto de agarre 01"] = {
221311,
},
["Potenciación apocalíptica"] = {
221315,
221334,
},
["El impostor: Interactuar con el primer punto de agarre 02"] = {
221316,
},
["Semilla del caos"] = {
221317,
221326,
221336,
221337,
221382,
},
["Succionar Fuente de la Noche"] = {
221319,
221340,
},
["Efecto de árbol de chisporroteo de tormenta de maná"] = {
221320,
},
["Invocar a infernal Llamafantasma"] = {
221323,
},
["Rugido brutal"] = {
221328,
},
["Orbe de aniquilación"] = {
221329,
221333,
221344,
221345,
299108,
299110,
299111,
},
["Invocar a Mariella"] = {
221330,
},
["Mariella está cerca"] = {
221331,
},
["Intelecto Arcano del Archimago Vargoth"] = {
221335,
},
["Machaque de pilar"] = {
221338,
},
["Misión aceptada: Un cambio de temporadas"] = {
221339,
},
["El impostor: misión aceptada"] = {
221342,
},
["Unas gafas diminutas"] = {
221346,
},
["Liberar energía de la Fuente de la Noche"] = {
221347,
},
["¡A la carga!"] = {
221348,
221350,
228826,
228827,
289572,
323965,
325271,
325273,
357760,
357763,
357764,
382431,
1259633,
1264243,
},
["Corta el flanco"] = {
221352,
},
["Conversación: Consejo de guerra"] = {
221359,
},
["Habla con Delas"] = {
221361,
},
["Veneno de ruptura"] = {
221363,
221371,
},
["Osa hambrienta"] = {
221365,
221367,
},
["Cancelar conversación: Consejo de guerra"] = {
221366,
},
["Marca de Su'esh - Listo"] = {
221369,
},
["El impostor: IV:7 - Fase personal no compartible"] = {
221370,
},
["Marca de Malfurion - Puf"] = {
221373,
},
["Marca de Malfurion - Sátiro 2"] = {
221374,
},
["Marca de Malfurion - Druida muerto"] = {
221375,
},
["Invocar ratas apestadas"] = {
221377,
},
["Invocar a sátiro"] = {
221379,
},
["Aluvión cortante"] = {
221383,
221384,
},
["Se busca: ¡Muerto!"] = {
221385,
},
["El levantamiento de Skovald"] = {
221387,
221390,
},
["Aspecto de caminarrisco"] = {
221392,
},
["Conversación - Cierre del Sacerdote de las Sombras de la Banda de la Pesadilla"] = {
221393,
},
["Tromba piroclasta vil"] = {
221394,
230114,
},
["Muda venenosa"] = {
221395,
},
["Capitán seleccionado"] = {
221396,
222957,
},
["Explotar ratas"] = {
221401,
},
["Explosión de ratas"] = {
221406,
},
["Cosméticos de aparición de infernal"] = {
221410,
224174,
240367,
},
["Invocar Mortero espectral"] = {
221411,
},
["Ejército de ranas"] = {
221412,
},
["Aspecto de lobotormenta"] = {
221413,
},
["Aspecto de Venado de la tormenta"] = {
221415,
},
["Aspecto de oso de guerra"] = {
221416,
},
["Conversación - Mejora del monje"] = {
221417,
},
["Implacable"] = {
221419,
324725,
324728,
324734,
335303,
370086,
386332,
457529,
1248169,
1249646,
1265385,
1265386,
1265387,
1298870,
},
["UNUSED - Summon Shadow Dagger History Bunny"] = {
221426,
},
["Visión de Odyn"] = {
221427,
},
["Marca de murciélago - Regresar"] = {
221428,
},
["Replicar: Regalo de Mannoroth"] = {
221439,
221444,
221459,
221610,
},
["Disparo de mortero espectral"] = {
221442,
},
["Escarcha aullante"] = {
221443,
},
["Llamado de hielo"] = {
221446,
373818,
},
["Bajo la cubierta de la Oscuridad/El impostor: Invocar a francotirador de la IV:7"] = {
221448,
},
["Tyrande se aproxima a Shala'nir"] = {
221449,
},
["Aproximación de primer objetivo (solo Malf)"] = {
221450,
},
["UNUSED - Shadow Dagger History - Bunny Talks"] = {
221451,
},
["Primer objetivo completado"] = {
221452,
},
["Salida de primer objetivo"] = {
221453,
},
["Cuarto objetivo completado - A"] = {
221454,
},
["Cuarto objetivo completado - H"] = {
221455,
},
["Segundo objetivo completado"] = {
221456,
},
["Salida de segundo objetivo"] = {
221457,
},
["Tercer objetivo completado"] = {
221458,
},
["Energías caóticas"] = {
221460,
221464,
221465,
},
["Marca de Malfurion - Sátiro 1"] = {
221466,
},
["Conversación - Mejora de Caballero de la Muerte"] = {
221469,
},
["Conversación - DH - Mejora de Altruis"] = {
221470,
},
["Conversación - DH - Mejora de Kayn"] = {
221471,
},
["Conversación - Mejora de druida"] = {
221473,
},
["PE de artefacto"] = {
221475,
},
["Sondaluz"] = {
221477,
},
["El impostor: Disparo de francotirador de la IV:7 01"] = {
221479,
},
["El impostor: Disparo de francotirador de la IV:7 02"] = {
221480,
},
["El impostor: Fardo de heno - 01. Interactuar con carga"] = {
221481,
},
["El impostor: Fardo de heno - 02. Activador de área"] = {
221482,
},
["Oculto y protegido"] = {
221483,
},
["Lanzamiento de hechizos"] = {
221485,
},
["Esencia purificada"] = {
221486,
227013,
},
["Llamado a las estrellas"] = {
221487,
},
["Esencia de destrucción"] = {
221489,
},
["Lirio de agua hipnótico"] = {
221492,
},
["Llamado de las llamas"] = {
221493,
251411,
251412,
251413,
},
["Conversación - Mejora del cazador"] = {
221494,
},
["Conversación - Mejora del mago"] = {
221495,
},
["Vanessa VanCleef"] = {
221497,
},
["Conversación - Mejora del paladín"] = {
221498,
},
["Conversación - Mejora del sacerdote"] = {
221499,
},
["Conversación - Mejora del pícaro"] = {
221500,
},
["Conversación - Mejora del chamán"] = {
221501,
},
["Conversación - Mejora del brujo"] = {
221503,
},
["Conversación - Mejora del guerrero"] = {
221505,
},
["El impostor: Interactuar con segundo punto de agarre 02"] = {
221506,
},
["El impostor: Círculo de detección de sigilo de Guardia de la ciudad de Ventormenta"] = {
221508,
},
["Regresa al Bastión del Cielo"] = {
221509,
},
["Llamado de magia"] = {
221511,
277056,
},
["Teletransporte: Templo Luz Abisal"] = {
221513,
},
["Niskara - Hymdall - Cabeza parlante 01"] = {
221517,
},
["Alarido de los muertos - Construir tropa aleatoria"] = {
221518,
},
["Corazón de Zin-Azshari"] = {
221520,
},
["Canal del juglar"] = {
221522,
},
["Atrapado por Nagaz"] = {
221523,
},
["Brebaje de transporte rápido"] = {
221526,
},
["Haz comunión con las estrellas"] = {
221529,
},
["Espíritu de encantamiento"] = {
221530,
221531,
221532,
221537,
221538,
221539,
221555,
},
["Objeto - 7.0 Sala de orden - Fuerza - Conjunto de clase - Bonificación 6P"] = {
221533,
},
["Objeto - 7.0 Sala de orden - Intelecto - Conjunto de clase - Bonificación 6P"] = {
221534,
},
["Objeto - 7.0 Sala de orden - Agilidad - Conjunto de clase - Bonificación 6P"] = {
221535,
},
["Redirigir"] = {
221541,
221542,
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
["Saeta de arco"] = {
221552,
221554,
241290,
283097,
},
["Regalo de Mannoroth"] = {
221556,
},
["Brebaje de nutria encantadora"] = {
221558,
},
["Hechizo de refugio Barril giratorio"] = {
221559,
},
["Activar ensamblajes"] = {
221560,
221612,
},
["Toque enervante"] = {
221563,
225201,
},
["Maestría mágica"] = {
221564,
},
["Conejito general de invocar Daga de las Sombras"] = {
221565,
228236,
},
["Detonar: Regalo de Mannoroth"] = {
221566,
221568,
221609,
221611,
},
["General Trigger 1 to Shadow Dagger Bunny"] = {
221569,
},
["Escudo de distorsión energizado"] = {
221572,
},
["Escudo de distorsión"] = {
221573,
},
["Kill Credit: Queen Bretta"] = {
221574,
},
["Misión de bandera - Escenario de árbol 02"] = {
221575,
},
["El ascenso de Skovald"] = {
221576,
},
["Misión de bandera - Escenario de árbol 03"] = {
221578,
},
["Hojas viles giratorias"] = {
221579,
},
["Logro de Anillo de esmeralda completado"] = {
221583,
},
["Haz que caiga el cielo"] = {
221584,
},
["Vientos esmeralda"] = {
221585,
221631,
421024,
421027,
421097,
},
["General Trigger 2 to Shadow Dagger Bunny"] = {
221590,
},
["Balancear arma"] = {
221591,
221604,
221614,
},
["Misión de bandera - Escenario de árbol 04"] = {
221593,
},
["UNUSED - Shadow Dagger Kill - Attempt Buff"] = {
221594,
},
["Caminarriscos de Dominios de Tormenta"] = {
221595,
},
["Marca del heredero"] = {
221598,
},
["Flag Paladin Charger Mount"] = {
221601,
},
["General Trigger 3 to Shadow Dagger Bunny"] = {
221607,
},
["Vigorización heroica"] = {
221615,
221616,
},
["Entereza heroica"] = {
221617,
},
["Fortaleza heroica"] = {
221618,
223338,
},
["Aura no conseguida"] = {
221619,
},
["Poder del Señor de la muerte"] = {
221620,
221621,
},
["Excelentes amigos"] = {
221622,
},
["Flag DK Dreadsteed Mount"] = {
221623,
},
["Vindicador Boros"] = {
221626,
},
["Géiser torrencial "] = {
221627,
221629,
221685,
},
["Fervor vil"] = {
221632,
221633,
},
["Vigorización Esmeralda"] = {
221636,
221637,
},
["Prontitud Esmeralda"] = {
221638,
221639,
},
["Beneficio de velocidad de movimiento"] = {
221640,
},
["Ferocidad del Maestro de caza"] = {
221642,
221643,
},
["Sabiduría del Gran maestro"] = {
221651,
221652,
},
["Bendición de la Mano de plata"] = {
221653,
221654,
},
["Cólera del Vindicador"] = {
221657,
},
["Reset Mana"] = {
221658,
},
["Avidez del Acechasombras"] = {
221662,
221663,
},
["El poder de la Vorágine"] = {
221664,
221665,
},
["Ventilar maná"] = {
221666,
226019,
226057,
226077,
226080,
},
["Furia del Señor Abisal"] = {
221667,
221668,
},
["Mano de Odyn"] = {
221669,
221670,
},
["Oso de guerra de Dominios de Tormenta"] = {
221671,
},
["Gran venado de Dominios de Tormenta"] = {
221672,
},
["Huargo de Dominios de Tormenta"] = {
221673,
},
["Beneficio de daño de Cielo"] = {
221674,
},
["Recolectar esencia"] = {
221675,
229681,
338002,
1287718,
1309979,
},
["Aguas calmadas"] = {
221677,
221678,
},
["Beneficio de salud"] = {
221679,
},
["Fanático de la Horda"] = {
221683,
},
["Entusiasta de la Alianza"] = {
221684,
},
["Barrigaburbuja"] = {
221686,
},
["Lluvia arcana"] = {
221687,
221693,
221697,
},
["Detonación abrumadora"] = {
221688,
},
["Beneficio de burbuja"] = {
221689,
},
["Bálsamo plateado"] = {
221690,
221691,
221692,
},
["Furia del Dios salvaje"] = {
221695,
},
["Disparo de agua"] = {
221698,
},
["Teletransporte de pasajero a Vashj'ir"] = {
221700,
},
["Detonar constructo"] = {
221702,
},
["Círculo de lanzamiento"] = {
221703,
221705,
236800,
236801,
},
["Fuerza del Vindicador"] = {
221707,
},
["Terror del Vindicador"] = {
221708,
},
["Efectos de sonido de Girocóptero"] = {
221709,
},
["Drenaje de esencia"] = {
221711,
221715,
255289,
265658,
265660,
265664,
265666,
275553,
275554,
330407,
444426,
1224458,
1228085,
},
["Arator el Redentor"] = {
221714,
},
["7.0 Stormheim - Nashal's Watch - Achievement Trigger - TSH"] = {
221718,
},
["Redentor"] = {
221722,
},
["Explotar saco de huevos"] = {
221726,
223438,
},
["Calabozos de Daga de las Sombras - Intenta hablar"] = {
221735,
},
["Aura de letargo"] = {
221736,
221738,
},
["Abominación"] = {
221737,
224831,
},
["Traslación de maná"] = {
221739,
},
["Bandera 1"] = {
221740,
},
["Mirada de la sentencia"] = {
221742,
221743,
221745,
221747,
226912,
},
["Animar: Regalo de Mannoroth"] = {
221746,
},
["Carga giratoria"] = {
221749,
},
["Mostrar pergamino poco común de bóveda"] = {
221750,
},
["Mostrar cajón poco común de bóveda"] = {
221751,
},
["Marcar objetivo actual"] = {
221755,
243891,
},
["Invocar a Melenablanca"] = {
221756,
444251,
454389,
},
["Estampida oscura"] = {
221757,
221761,
},
["Puñalada emplumada"] = {
221759,
},
["El impostor: Teletransporte demoníaco 02"] = {
221760,
},
["Invocar a Aterratrols"] = {
221762,
444254,
454390,
},
["Tormenta, Tierra y Fuego: Fijar"] = {
221771,
},
["Garfas de hierro"] = {
221773,
},
["Afinidad sanguinaria"] = {
221775,
},
["El Impostor: Teletransporte de vuelta a Dalaran"] = {
221776,
},
["Escribiendo una leyenda"] = {
221777,
},
["Campeón: Taoshi"] = {
221778,
},
["Campeón: Maestro Mathias Shaw"] = {
221779,
},
["Suelo desolado"] = {
221781,
},
["Supresión de Aliado de combate"] = {
221782,
228953,
},
["Instinto sanguinario"] = {
221786,
},
["Crear leyenda"] = {
221788,
},
["Lanzamiento de IA - Conjurar"] = {
221789,
},
["Huesos sagrados"] = {
221790,
221793,
},
["El surgimiento de los Helarjar"] = {
221794,
},
["El surgimiento de los helarjar"] = {
221795,
},
["Vial envenenado"] = {
221797,
},
["Invocar a Garona Semiorco"] = {
221798,
},
["Vendaval violento"] = {
221800,
221802,
},
["Impacto de Deflagración Arcana"] = {
221801,
},
["Pestilencia absorbente"] = {
221805,
},
["El poder de la Legión"] = {
221808,
221809,
252932,
},
["Bandera 2"] = {
221810,
},
["Enjambre plagado"] = {
221811,
221812,
326135,
326136,
},
["Bandera 3"] = {
221813,
},
["Bandera 4"] = {
221814,
},
["Bandera 5"] = {
221817,
},
["Conversación: D"] = {
221818,
},
["Conversación: E"] = {
221819,
},
["Alas de guardián"] = {
221820,
},
["Bandera A"] = {
221821,
},
["Bandera B"] = {
221822,
},
["Bandera C"] = {
221823,
},
["Bandera D"] = {
221824,
},
["Bandera E"] = {
221825,
},
["Bandera F"] = {
221826,
},
["Bandera G"] = {
221827,
},
["Bandera H"] = {
221828,
},
["Visual de Fantasma sombrío, luminosa"] = {
221829,
},
["Gas desorientador"] = {
221830,
221832,
221838,
},
["Disparo sobrecargado"] = {
221831,
221833,
},
["Micología de Pesadilla"] = {
221835,
},
["Sombras del Vacío"] = {
221836,
},
["Burbuja de Erunak"] = {
221840,
},
["Luz de Veraguardia"] = {
221841,
},
["Ciclón de tormento"] = {
221845,
221857,
221865,
},
["Colmillos de las sombras"] = {
221856,
236740,
},
["Conversación de regreso de misión"] = {
221858,
},
["Sombras cristalinas"] = {
221862,
},
["Viaje abisal"] = {
221875,
},
["Fijar Sombras retorcidas"] = {
221877,
},
["Conversación: B"] = {
221881,
},
["Aliento de Thal'kiel"] = {
221882,
},
["Brazos cruzados"] = {
221884,
},
["Eliminar misión de Bóveda de pícaro"] = {
221896,
},
["Llegada imperial"] = {
221898,
},
["Cancelar Aura de montar"] = {
221899,
221905,
},
["Fuego fatuo purificador"] = {
221903,
221992,
},
["Recuento de la población de Playa Vetusta"] = {
221904,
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
["Conversación: Paladín aparece"] = {
221910,
},
["Uber prelanzar Sagrado"] = {
221911,
},
["Chamuscado vil"] = {
221912,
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
["Rakeesh provoca a Velen"] = {
221995,
},
["Cosmetic - Moonwell Visual State"] = {
221996,
},
["El sacrificio de la tormenta"] = {
221999,
222000,
},
["Bufante"] = {
222002,
222003,
222007,
222009,
222011,
280333,
},
["Inquietante"] = {
222005,
222006,
},
["Machaque de relámpago"] = {
222008,
},
["El regalo del Profeta"] = {
222014,
222137,
},
["Infusión de Naturaleza"] = {
222020,
397356,
},
["Recoger envío"] = {
222033,
},
["Aura de prevención de Escudo oscuro"] = {
222034,
},
["Frenesí de la Reina"] = {
222038,
},
["Sigilo de alumno"] = {
222044,
},
["Huevo de araña"] = {
222045,
222047,
1216760,
1216762,
1216763,
},
["Solicitar potenciación"] = {
222048,
},
["Quemado vil"] = {
222051,
},
["Santificar suelo"] = {
222053,
233797,
234687,
},
["Atado al cielo"] = {
222057,
222058,
},
["Caminante de red"] = {
222063,
},
["Bandera I"] = {
222064,
},
["Golpe con arco"] = {
222065,
387135,
},
["Recupera el aliento"] = {
222066,
},
["Bandera J"] = {
222067,
},
["Zabra Hexx"] = {
222071,
},
["Cosmético tejedor vil."] = {
222073,
},
["Colgado"] = {
222077,
245319,
250549,
255159,
255160,
326416,
440305,
},
["Espada infernal"] = {
222078,
},
["Reprimenda llena de odio"] = {
222082,
222085,
222086,
222103,
222104,
},
["Trepando"] = {
222093,
359817,
359842,
359857,
359872,
},
["Alonsus Faol"] = {
222094,
222095,
},
["El jugador está luchando"] = {
222097,
},
["Beneficio de Respiración subacuática"] = {
222105,
},
["Beneficio de Caminar sobre el agua"] = {
222106,
},
["Llama agitada"] = {
222108,
222111,
},
["Destello del cielo"] = {
222109,
225992,
},
["Polen vigorizante"] = {
222114,
252056,
},
["Niebla de la Pesadilla"] = {
222115,
},
["Niebla horrorífica"] = {
222121,
223016,
},
["Abandonar misión, Ubicación del Brujo, Escenario"] = {
222123,
},
["Cosmético - Duerme Zzz"] = {
222124,
323771,
367386,
},
["Fauce corrosiva"] = {
222125,
222126,
222136,
222374,
241109,
241111,
241113,
241117,
241278,
250548,
},
["Aura del piso, sagrada"] = {
222127,
},
["Información de la IV:7"] = {
222129,
222132,
222147,
223309,
223310,
223360,
},
["Fase 2 Conversación"] = {
222130,
},
["Falla de nada"] = {
222131,
222153,
232692,
},
["Fase 3 Conversación"] = {
222133,
},
["Fase 4 Conversación"] = {
222134,
},
["Veredicto de recuento de la población de Playa Vetusta"] = {
222135,
},
["Invocar Elemental Naga desatado"] = {
222139,
},
["Runa de estado, sagrada"] = {
222144,
},
["Explosión mental masiva"] = {
222145,
249260,
},
["Solicitar invocación"] = {
222146,
},
["Domo de brillo, sagrado"] = {
222158,
},
["Disolver vileza y Escala aleatoria (90-120)"] = {
222159,
},
["Ke'lorin liberado"] = {
222160,
225691,
},
["Spawn Arcanist Ke'lorin Buff Trigger"] = {
222163,
},
["Extremidades horrorosas"] = {
222166,
222167,
},
["Embate horroroso"] = {
222168,
},
["Conversación: G"] = {
222170,
222767,
},
["Susurro de muerte de Il'gynoth"] = {
222173,
},
["Baluarte con entramado Ley"] = {
222174,
222176,
},
["Muerte desde las sombras"] = {
222177,
},
["Conjunto de reemplazo de la animación de la Mano de plata"] = {
222181,
},
["Bomba de draco"] = {
222185,
222404,
},
["Invocar legión de diablillos"] = {
222186,
222188,
222195,
},
["Icor volátil"] = {
222187,
222191,
222194,
222197,
},
["Nube sofocante"] = {
222189,
222190,
222193,
},
["Espina"] = {
222198,
222199,
222213,
222217,
1296120,
1296145,
1296146,
1296152,
1296153,
1296154,
1296156,
1296157,
1296159,
1296176,
1296177,
1296178,
1296179,
},
["Prórroga del sanador del espíritu"] = {
222201,
},
["Trotador de bronce prestigioso"] = {
222202,
},
["Invocar efecto de portal"] = {
222203,
},
["Marca de Thassarian"] = {
222204,
222205,
222226,
222245,
222308,
222313,
222317,
},
["Jugando con cerillos"] = {
222206,
},
["En la sala del jefe"] = {
222210,
},
["Revisión periódica de Filotormentero"] = {
222214,
},
["Atontamiento por la runa de trampa"] = {
222218,
},
["Entrar al Vrykul"] = {
222220,
},
["Impacto de Hargol"] = {
222221,
},
["Aliento llameante"] = {
222224,
222229,
226690,
226691,
241180,
252673,
402344,
405626,
409093,
409094,
409238,
410684,
},
["Fertilizar"] = {
222225,
222433,
223104,
255875,
},
["Expulsar"] = {
222227,
362316,
374045,
403270,
403309,
403371,
403427,
448143,
448146,
448147,
448151,
450137,
450149,
451405,
451408,
451410,
463247,
463248,
470259,
470261,
470262,
1218610,
1271142,
},
["¡Oh, Barco!"] = {
222228,
},
["Sazón de veneno"] = {
222231,
},
["¡Ah, un barco!"] = {
222232,
},
["Aparición de Aniquilador vil"] = {
222234,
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
["Puños de fragmento de hielo"] = {
222243,
222244,
},
["El ping daña a los Murlocs"] = {
222248,
},
["Port de grupo de Joyatrón"] = {
222249,
},
["Rugido irruptor"] = {
222250,
342135,
},
["Portador de tormentas"] = {
222251,
},
["La invasión de Niskara: Paso 07, desaparición de Kil'jaeden"] = {
222254,
},
["Rocket Fishing Credit"] = {
222261,
},
["Resolución lúgubre"] = {
222267,
222278,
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
227747,
},
["Presencia tranquila"] = {
222272,
222294,
},
["Ventaja sutil"] = {
222273,
},
["Totalmente retorcido"] = {
222274,
222302,
},
["Bendición"] = {
222275,
227727,
227728,
287643,
333946,
340421,
455059,
},
["Brujería de Wanton"] = {
222276,
},
["Albaluz"] = {
222277,
431377,
431380,
431381,
431382,
431399,
431460,
431522,
431581,
},
["Escupitajo deshonrado"] = {
222279,
222280,
},
["Nido de Puntapié"] = {
222281,
},
["Machaque de Escarcha"] = {
222282,
},
["Vamos por los ojos"] = {
222288,
},
["¡Auch! ¡Mis ojos!"] = {
222289,
},
["Invocar mascota cangrejo"] = {
222290,
},
["7.0 - Class Hall - Tech Tree - Death Knight - WQ Nuke"] = {
222296,
},
["Anular animación - FlyAttackUnarmed -> AttackUnarmed"] = {
222297,
},
["Proc Polimorfia, Azsuna"] = {
222298,
},
["Temporizador de dos horas de los susurros del calabozo de Aluneth"] = {
222299,
},
["Enloquecido por las runas"] = {
222300,
},
["Salir del Vrykul"] = {
222303,
},
["Habla con Liadrin"] = {
222307,
},
["Aura breve, púrpura"] = {
222309,
},
["Aniquilación vil de O'ros"] = {
222310,
},
["Conversación, DH, selector"] = {
222314,
},
["Soltar el hacha de Helgar"] = {
222316,
},
["Armonía del Vacío"] = {
222319,
282913,
},
["Teletranspórtate: Meredil"] = {
222327,
},
["Velen sana a O'ros"] = {
222328,
},
["Hacha Filotormentosa de Hargal"] = {
222331,
},
["Despawn Axe"] = {
222332,
},
["Cristal de maná ancestral"] = {
222333,
233126,
},
["Fragmentos de maná ancestral"] = {
222334,
238541,
238542,
238546,
},
["Gema de maná ancestral"] = {
222335,
222336,
},
["Proc Polimorfia, Altamontaña"] = {
222337,
},
["Proc Polimorfia, Val'Sharah"] = {
222339,
},
["Sanación de la vorágine"] = {
222342,
},
["Golpe Múrloc"] = {
222343,
},
["Proc Polimorfia, Stormheim"] = {
222344,
},
["Proc Polimorfia, Suramar"] = {
222347,
},
["Invocar oveja volátil"] = {
222349,
222352,
},
["Invocar Altruis"] = {
222350,
},
["Invocar a Kayn"] = {
222353,
},
["Sello de Ravenholdt"] = {
222357,
222717,
},
["Disfraces de fiestas"] = {
222360,
},
["¿Oveja negra?"] = {
222361,
},
["El salto final de Hargal"] = {
222363,
},
["Beneficio de caída lenta"] = {
222364,
},
["Invocar a Koltira Tejemuerte"] = {
222366,
},
["Cofre de ropa: Conjuntos de vacaciones desechables"] = {
222367,
},
["El conjunto Furia de la tierra"] = {
222369,
},
["Recolectar veneno"] = {
222371,
222375,
222413,
222415,
222470,
296246,
},
["Despawn Riders"] = {
222373,
},
["Lothraxion: Cadena vil"] = {
222376,
222377,
},
["Aumento de moneda - Alimentar a Shal'Aran"] = {
222380,
},
["Aumento de moneda - La carga del Caminante del Valle"] = {
222381,
},
["Gusano"] = {
222382,
},
["Aumento de moneda - La morada de Thalyssra"] = {
222383,
},
["Aumento de moneda - Cómo se hace: Arcavino"] = {
222384,
},
["Aumento de moneda - Deja tu huella"] = {
222385,
264454,
},
["Lente de las mareas"] = {
222386,
},
["Explosión de roca"] = {
222388,
},
["7.0 - Class Hall - Tech Tree - Warlock - WQ Nuke"] = {
222391,
},
["Mordedura ácida"] = {
222394,
263863,
},
["Susurros de Dalaran de Aluneth (Voz)"] = {
222395,
},
["Invocar al conejito de Dalaran de Aluneth"] = {
222398,
},
["Dar un puntapié a un Múrloc"] = {
222400,
},
["Control de los susurros de Dalaran de Aluneth"] = {
222401,
},
["Palabra de poder: Aegis"] = {
222403,
},
["Cresa"] = {
222406,
},
["Leyenda no escrita"] = {
222408,
},
["Temporizador de cuatro horas para los susurros de Dalaran de Aluneth"] = {
222412,
},
["Destello solar"] = {
222419,
},
["Lanzamiento de IA - Observando"] = {
222420,
},
["¡Aterrorizado!"] = {
222421,
325426,
371842,
406326,
1233788,
1234800,
1236609,
1251885,
1265020,
1286549,
},
["¡Rodeado por Trols!"] = {
222422,
},
["Temporizador de una hora para los susurros de Gran general Aluneth"] = {
222423,
},
["Portalizar"] = {
222425,
},
["Susurros OOM de Aluneth (Voz)"] = {
222426,
},
["Invocar al conejito OOM de Aluneth"] = {
222427,
},
["Lanzar Miedo sobre Trols"] = {
222428,
},
["Susurros de Invis de Aluneth (Voz)"] = {
222430,
},
["Invocar al conejito de Invis de Aluneth"] = {
222431,
},
["Senda oculta"] = {
222432,
},
["Mejora 2.0 [Caballero de la Muerte|Profano] - En Golpe de la Plaga con Heridas degenerativas"] = {
222434,
},
["7.0 - Class Hall - Tech Tree - Mage  - WQ Nuke"] = {
222436,
},
["Mejora 2.0 [C. de la muerte|Profano] - Combate bás - Heridas degenerativas/Golpe de la Plaga - Vigía"] = {
222437,
},
["Mirada de Alaceniza"] = {
222446,
222447,
222448,
},
["Aparición de gusanos"] = {
222450,
},
["Pisotón suavizante"] = {
222467,
},
["Escupitajo corrosivo"] = {
222473,
222474,
387012,
391800,
394620,
394622,
1217633,
1218066,
1218067,
1228198,
},
["Gemido vengativo"] = {
222477,
344776,
345559,
},
["Reflejo sombrío"] = {
222478,
222479,
222481,
222485,
},
["Tajo hediondo"] = {
222484,
277035,
396325,
},
["Advertir a los jugadores sobre el maremoto"] = {
222486,
},
["Mentalidad de manada"] = {
222489,
222490,
222492,
392248,
452157,
472358,
},
["Golpe cortador"] = {
222494,
222499,
},
["Conversación: Liberar al extraño"] = {
222497,
},
["Agitamiento del sable"] = {
222501,
412346,
},
["Destellos de acero"] = {
222502,
222503,
},
["Llamada de los Mares"] = {
222504,
},
["Rakeesh entra en el Aniquilador"] = {
222505,
222506,
},
["Flujo volátil"] = {
222507,
222508,
222510,
222511,
},
["Frenesí salvaje"] = {
222509,
274240,
274837,
274838,
412269,
412271,
412279,
451276,
},
["Aliados de la naturaleza"] = {
222512,
},
["Ojos de flujo"] = {
222513,
222515,
},
["Aparición de Invasión de la Legión cosmético"] = {
222514,
},
["Enviar evento de engendrar oveja"] = {
222516,
225670,
},
["Bendición de Antiguo purificado"] = {
222517,
},
["Bendición de Fuego fatuo purificado"] = {
222518,
},
["Bendición de Hermana purificada"] = {
222519,
},
["Aliento de Draco purificado"] = {
222520,
},
["Precargar fase de Misión de mundo de TRex"] = {
222521,
},
["Introducción de Rakeesh"] = {
222522,
},
["Invocar Ojo debilitante"] = {
222523,
},
["Géiser explosivo"] = {
222524,
222528,
222530,
},
["Estallido debilitante"] = {
222526,
222527,
},
["Teletransportación de recuperación de Il'gynoth"] = {
222531,
},
["Verificador de clase"] = {
222534,
222613,
},
["Interrogatorio corrupto"] = {
222535,
},
["Congelándose"] = {
222536,
},
["7.0 - Class Hall - Monk - Troop Unlock - Ox Initiate - Destroy Item Creator"] = {
222539,
},
["Esparcidor de vileza"] = {
222540,
222544,
222554,
223006,
},
["Corruptor vil"] = {
222541,
223005,
},
["Teletransportación: Dominios de Lunastre"] = {
222545,
},
["Teletransportación: Terrenos de desfiles"] = {
222546,
},
["Teletransportación: Tel'anor"] = {
222547,
},
["Teletransportación: Guardia lunar"] = {
222548,
},
["Teletransportación: Sagrario de la orden"] = {
222549,
229237,
},
["Teletransportación: Bastión Almavil"] = {
222550,
},
["7.0 - Class Hall - Rogue - Troop Unlock - Lonika Stillblade - Destroy Item Creator"] = {
222551,
},
["Favor del corruptor vil"] = {
222552,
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
["7.0 - Class Hall - Tech Tree - Paladin - WQ Nuke"] = {
222574,
},
["7.0 - Class Hall - Priest - Tech Tree - Prayer of Fortitude"] = {
222577,
},
["Bendición de la orden"] = {
222578,
},
["7.0 - Class Hall - Tech Tree - Warrior  - WQ Nuke"] = {
222579,
},
["7.0 - Class Hall - Tech Tree - Demon Hunter  - WQ Nuke"] = {
222580,
},
["Empalado vil"] = {
222581,
},
["Favor del guardián"] = {
222583,
},
["Amenaza 5000%"] = {
222584,
},
["Amenaza 10000%"] = {
222585,
},
["Cubierta de sanación"] = {
222586,
},
["Cubierta de rejuvenecimiento"] = {
222587,
},
["Reemplazo de animación de guja"] = {
222589,
},
["Conjunto Las diez tormentas"] = {
222590,
},
["Orbe de esencia"] = {
222591,
222592,
222593,
222595,
222597,
332191,
},
["Conjunto del Clamatormentas"] = {
222598,
},
["Revil aparecido"] = {
222599,
},
["Susurros de alimento de Aluneth (Voz)"] = {
222601,
},
["Invocar al Conejito de comida de Aluneth"] = {
222602,
},
["El Trizaterrador"] = {
222603,
},
["Crear cargamento - Tropa - Druida - Ancestro de la guerra"] = {
222606,
},
["Anciano de la Guerra"] = {
222607,
},
["Construir tropa - Ancestro de la guerra"] = {
222608,
},
["Susurros robahechizo de Aluneth (Voz)"] = {
222609,
},
["Invocar al Conejito robahechizos de Aluneth"] = {
222610,
},
["Susurros del portal de Aluneth (Voz)"] = {
222611,
},
["Invocar al conejito del portal de Aluneth"] = {
222612,
},
["Conjunto de Ciclón"] = {
222614,
},
["Botón de encendido"] = {
222616,
},
["Los campeones de la orden aparecen"] = {
222618,
},
["Vanguardia de sangre"] = {
222619,
222621,
},
["Invocar Caballero de sangre (Izquierda 1)"] = {
222624,
},
["Beneficio de rodar"] = {
222625,
},
["Invocar Caballero de sangre (Izquierda 2)"] = {
222626,
},
["Invocar Caballero de sangre (Derecha 1)"] = {
222627,
},
["Invocar Caballero de sangre (Derecha 2)"] = {
222628,
},
["Pira del caos"] = {
222629,
222631,
},
["Cuerno vrykul tronaforjado"] = {
222630,
},
["Guardias protectores de Martillo maldito"] = {
222632,
},
["Credit Check"] = {
222633,
},
["Conjunto de Cataclismo"] = {
222635,
},
["Aura de las ciudades capitales de Martillo maldito"] = {
222638,
},
["Conjunto del Devastador del Cielo"] = {
222639,
},
["Seleccionador del flautista"] = {
222640,
},
["Encanto del flautista"] = {
222641,
228512,
},
["[DND]Threat"] = {
222642,
},
["Conjunto de Rompeterra de Héroes"] = {
222643,
},
["Vigor de la naturaleza"] = {
222644,
},
["Conjunto de Rompemundos valerosos"] = {
222645,
},
["Seguidor de la luz"] = {
222646,
},
["Conjunto de conquista de Nobundo"] = {
222647,
},
["Virtudes de la luz"] = {
222648,
},
["Thal'kiel Main Area Talk Buff"] = {
222649,
},
["Invocar al conejito del Gran general Thal'kiel"] = {
222651,
},
["General Trigger 2 to Thal'kiel Bunny"] = {
222653,
},
["Conjunto de conquista de Thrall"] = {
222654,
},
["Conjunto de Bruja de Escarcha"] = {
222655,
},
["Controlador del tiempo de combate"] = {
222657,
222666,
223012,
},
["Calabozos de Thal'kiel - Intenta hablar"] = {
222659,
243585,
243586,
},
["Invocar al conejito de la historia de Thal'kiel"] = {
222660,
228387,
},
["Guadaña de Elune Visual"] = {
222661,
},
["Beneficio del flautista"] = {
222664,
},
["Consumir locura"] = {
222665,
},
["Tonel explosivo"] = {
222667,
},
["Tiempo de combate finalizado"] = {
222668,
222669,
},
["Corrupción óptica"] = {
222671,
222672,
222673,
222674,
222675,
},
["Precipitación de las Sombras"] = {
222678,
},
["Fuego fatuo de salida"] = {
222680,
},
["Activador de agrupador"] = {
222684,
},
["Vínculo fantasma"] = {
222685,
},
["Piedra de hogar de Dalaran"] = {
222695,
450410,
1245828,
},
["Tur Patafuria"] = {
222696,
222697,
222752,
222762,
222763,
},
["Sonido del Gjallahorn"] = {
222701,
},
["Sueños envenenados"] = {
222705,
222706,
222711,
222715,
},
["Invocar a Thalyssra"] = {
222712,
228697,
229263,
300640,
301778,
301781,
},
["Conversación en sueños 1"] = {
222713,
},
["Conversación en sueños 2"] = {
222714,
},
["Tromba del terror"] = {
222716,
},
["Ensuciamiento"] = {
222719,
222725,
222760,
},
["Introducción de Xavius"] = {
222726,
},
["Ingresar al Templo Luz Abisal"] = {
222727,
},
["Hacer crecer árbol"] = {
222728,
418094,
},
["Otorgar honor"] = {
222730,
275379,
275473,
299649,
1262703,
1270835,
},
["Conversación - Azsuna Diablillo"] = {
222733,
},
["Conversación - Azsuna Abisario"] = {
222735,
},
["Conversación, Azsuna Súcubo"] = {
222741,
},
["Aniquilador vil OnEnterCombat"] = {
222744,
},
["Conversación - Azsuna"] = {
222746,
},
["Muerte de Rakeesh"] = {
222748,
},
["Conversación de Thal'kiel"] = {
222749,
222825,
222844,
222869,
222899,
222921,
239576,
},
["Portal: Templo Luz Abisal"] = {
222754,
},
["Conjunto de Vestiduras de Cenarion"] = {
222759,
},
["Vapores feroces"] = {
222764,
222769,
222770,
},
["Conjunto de Vestiduras de Tempestira"] = {
222766,
},
["Heridas letales horrorosas"] = {
222771,
},
["Asustar oso"] = {
222772,
},
["Baba cargada"] = {
222774,
222778,
222788,
},
["Rugido de pesadilla"] = {
222776,
},
["Conjunto de Vestiduras génesis"] = {
222777,
},
["Regresar al Templo Luz Abisal"] = {
222779,
},
["Vestiduras de Caminasueños"] = {
222780,
},
["Tintura nociva"] = {
222781,
222784,
},
["Conjunto de Malorne"] = {
222792,
},
["Mirada tortuosa"] = {
222793,
222824,
329376,
329377,
},
["Respuesta del terror"] = {
222794,
},
["Conversation - Azsuna Felguard"] = {
222800,
},
["Hay que alcanzarlos"] = {
222801,
222898,
},
["Rakeesh huye"] = {
222803,
},
["Conversación - Shivarra de Azsuna"] = {
222804,
},
["Rakeesh muere"] = {
222805,
},
["Conversación - Guardia terrorífico de Azsuna"] = {
222806,
},
["Conversación - Señor del vacío de Azsuna"] = {
222808,
},
["Conversación - Observador de Azsuna"] = {
222811,
},
["Conjunto de Nordrassil"] = {
222812,
},
["Conjunto de Corazón Atronador"] = {
222815,
},
["Teletransportación: Shal'Aran"] = {
222816,
},
["Cosmetic Felstalker Eat"] = {
222818,
},
["Consumido por la vileza"] = {
222819,
},
["Chispitas atrapado"] = {
222823,
},
["Dvalen runa férrea"] = {
222828,
},
["Cosmetic Brimstone"] = {
222830,
},
["Conjunto de Caminasueños de los héroes"] = {
222831,
},
["Turbax atrapado"] = {
222832,
},
["Conversación - Diablillo de Altamontaña"] = {
222833,
},
["Conversación - Abisario de Altamontaña"] = {
222834,
},
["Conversación - Súcubo de Altamontaña"] = {
222835,
},
["Conversation - Highmountain Felguard"] = {
222836,
},
["Conversación - Shivarra de Altamontaña"] = {
222837,
},
["Conversación - Guardia terrorífico de Altamontaña"] = {
222838,
},
["Conversación - Señor del vacío de Altamontaña"] = {
222839,
},
["Conversación - Observador de Altamontaña"] = {
222840,
},
["Invocar sombra de Akama"] = {
222841,
},
["Conversación - Altamontaña"] = {
222843,
},
["Chasquiazote atrapado"] = {
222845,
},
["Llamarada atrapada"] = {
222846,
},
["Furtivo atrapado"] = {
222847,
},
["Atrapado de forma pegajosa"] = {
222848,
},
["Conversación: final"] = {
222849,
},
["Conversación - Diablillo de Stormheim"] = {
222850,
},
["Favor del recuperador"] = {
222851,
222854,
},
["Favor del Buscamaná"] = {
222852,
222855,
},
["Favor del Cazador de sangre"] = {
222853,
222856,
},
["Disfraz elegante"] = {
222857,
},
["Caballeros de la Muerte aturdidos"] = {
222858,
},
["Conversación - Abisario de Stormheim"] = {
222860,
},
["Conversación - Súcubo de Stormheim"] = {
222861,
},
["Conversation - Stormheim Felguard"] = {
222862,
},
["Conversación - Shivarra de Stormheim"] = {
222864,
},
["Conversación - Guardia terrorífico de Stormheim"] = {
222865,
},
["Conversación - Señor del vacío de Stormheim"] = {
222866,
},
["Conversación - Observador de Stormheim"] = {
222867,
},
["Conversación - Stormheim"] = {
222868,
},
["_JKL - Healer Damage Me"] = {
222870,
},
["Disco"] = {
222874,
226635,
},
["Conjunto de Arrullanoche valeroso"] = {
222878,
},
["Demosaurio de pesadilla"] = {
222879,
},
["Saeta Inferno"] = {
222880,
222895,
227615,
227621,
228249,
228958,
},
["Conversación - Diablillo de Val'Sharah"] = {
222882,
},
["Conversación - Abisario de Val'sharah"] = {
222884,
},
["Conversación - Súcubo de Val'Sharah"] = {
222885,
},
["Conversation - Val'sharah Felguard"] = {
222886,
},
["Conversación - Shivarra de Val'sharah"] = {
222887,
},
["Conversación - Guarda terrorífico de Val'sharah"] = {
222888,
},
["Conversación - Señor del vacío de Val'sharah"] = {
222890,
},
["Conversación - Observador de Val'sharah"] = {
222893,
},
["Conversación - Val'sharah"] = {
222894,
},
["Conjunto de conquista de Malfurion"] = {
222896,
},
["Conversación - Diablillo de Suramar"] = {
222901,
},
["Juglar pasivo"] = {
222904,
},
["Juglar periódico"] = {
222905,
},
["Hoja de azufre"] = {
222906,
},
["Espejo de Narcissa"] = {
222907,
},
["Rakeesh entra al combate"] = {
222908,
},
["Teletransporte al Señor del Terror"] = {
222909,
222910,
},
["Conversación - Abisario de Suramar"] = {
222911,
},
["Mod escama 175%"] = {
222912,
},
["Cosa arcoíris"] = {
222913,
},
["Conversación - Súcubo de Suramar"] = {
222914,
},
["Conversation - Suramar Felguard"] = {
222915,
},
["Conversación - Shivarra de Suramar"] = {
222916,
},
["Conversación - Guarda terrorífico de Suramar"] = {
222917,
},
["Conversación - Señor del vacío de Suramar"] = {
222918,
},
["Conversación - Observador de Suramar"] = {
222919,
},
["Conversación - Suramar"] = {
222920,
},
["Conjunto de conquista de Tótem de Runa"] = {
222922,
},
["Conjunto de tejeazote"] = {
222923,
},
["Golpe titánico"] = {
222926,
401248,
410240,
417339,
},
["Invocar a Altruis el Sufridor"] = {
222927,
},
["Danza de la muerte"] = {
222928,
222952,
274441,
274442,
274443,
390713,
459567,
459572,
},
["Pesadilla creciente"] = {
222932,
222934,
},
["Congelación apresurada de Hodir"] = {
222933,
},
["Cambio de escenario"] = {
222937,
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
["Capitán Revis"] = {
222949,
},
["200 de maná ancestral"] = {
222950,
},
["Velen y Rakeesh"] = {
222953,
},
["Baliza de telemancia avanzada 1 (Ciudadanos)"] = {
222959,
},
["Conjunto de armadura de acechagigantes"] = {
222960,
},
["Kill Credit: \"Leying Lines: 02\""] = {
222961,
},
["Kill Credit: \"Leying Lines: Moonwhisper Gulch\""] = {
222962,
},
["Kill Credit: \"Leying Lines: 05\""] = {
222963,
},
["Invocar a Belath Hojalba"] = {
222965,
},
["Baliza de telemancia avanzada 2 (Bazar)"] = {
222966,
},
["Teletransportación: Bóveda de Eyir"] = {
222967,
},
["Baliza de telemancia avanzada 3 (Vigilia)"] = {
222968,
},
["Conjunto de armadura de acechadragón"] = {
222969,
},
["Conjunto de atuendo de asediador"] = {
222970,
},
["Armadura de acechacriptas"] = {
222972,
},
["Conjunto de armadura de acechademonios"] = {
222974,
},
["General Trigger 1 to Thal'kiel Bunny"] = {
222975,
},
["Conjunto de armadura de acechador de falla"] = {
222976,
},
["Baliza de telemancia avanzada"] = {
222978,
222982,
223070,
223078,
},
["Conjunto de armadura de acechagronns"] = {
222979,
},
["Conjunto de equipo de batalla de acechacriptas de los héroes"] = {
222980,
},
["Conjunto de equipo de batalla de acechador de la Plaga valiente"] = {
222989,
},
["Equipo de batalla de Brisaveloz de conjunto de conquista"] = {
222990,
},
["Persecución de Brisaveloz de conjunto de conquista"] = {
222991,
},
["Triunfo de la luz"] = {
222992,
},
["Conjunto de equipo de batalla de cazador de sangre Ahn'Kahar"] = {
222993,
},
["Reunión de vientos"] = {
222998,
222999,
223000,
},
["Conversación: Gallywix"] = {
223001,
223003,
223004,
223080,
223081,
223083,
223085,
223086,
223087,
223088,
223090,
223092,
223096,
223097,
223099,
223103,
223105,
223106,
223123,
223124,
223125,
223127,
223128,
223129,
},
["Crecimiento lento del loto negro"] = {
223002,
},
["Emboscada maldita"] = {
223009,
223013,
223014,
223015,
223020,
223022,
223023,
223024,
223026,
223028,
223029,
},
["Daga de veneno"] = {
223010,
},
["Eructo vil"] = {
223011,
223017,
226976,
248157,
248158,
276316,
276317,
},
["Morador de las profundidades"] = {
223018,
},
["Llamar Crecimiento extraño"] = {
223019,
},
["La cubierta de la Oscuridad: Aceptar misión"] = {
223025,
},
["Garra voraz"] = {
223027,
},
["Activador de pestilencia"] = {
223032,
},
["Invocar esferas del caos"] = {
223034,
},
["El impostor: el antiguo cuartel - Fase personal no compartible"] = {
223035,
},
["Esfera del caos"] = {
223036,
},
["Terror en erupción"] = {
223038,
},
["El jugador ingresa a Claro de la Luna"] = {
223040,
},
["Remanente Arcano de Falanaar"] = {
223041,
},
["Invocar a Meryl"] = {
223042,
224331,
},
["Buscar dos Vargoths"] = {
223043,
},
["Bastón de Vargoth activo"] = {
223044,
},
["Marcar a Meryl"] = {
223046,
224337,
},
["Golpe refractante"] = {
223047,
},
["Vargoth y conversación de Vargoth"] = {
223053,
},
["Meryl clonado"] = {
223059,
},
["Susurro a los jugadores"] = {
223063,
},
["Saquear la caleta: botín del cofre del tesoro"] = {
223095,
},
["Meryl apareció"] = {
223102,
},
["Cría de río"] = {
223110,
},
["Conejito del vacío"] = {
223113,
},
["Suelten a los canes"] = {
223115,
223116,
223118,
},
["Sopor final"] = {
223121,
},
["Sobrecarga de luz"] = {
223126,
},
["Cólera de los Titanes"] = {
223133,
},
["Poder colosal de Thorim"] = {
223135,
},
["Caricia de madre"] = {
223136,
223137,
},
["Muerte del Señor del Terror"] = {
223141,
},
["Ocultar NPC de 2da opción"] = {
223142,
},
["Baratija prismática"] = {
223143,
},
["Invocar a Graddoc"] = {
223144,
225442,
225444,
},
["Estado de Fuego fatuo del vacío"] = {
223145,
},
["Cosmetic Boss Intro Stance"] = {
223146,
},
["Iniciar conversación pisotear fruta Margaux"] = {
223150,
},
["Interrogar al libertino de Stelleris"] = {
223151,
},
["Ola de choque trituradora de tierra"] = {
223155,
},
["Conjunto de Atavío de arcanista"] = {
223156,
},
["Cosmetic Fel Bolt"] = {
223157,
},
["Vehículo para montar del jefe"] = {
223162,
},
["Regalo de Argus"] = {
223163,
223164,
223165,
223173,
},
["Sobrecargado con luz"] = {
223166,
},
["Conjunto de Atavío viento abisal"] = {
223168,
},
["El festín de un Jarl"] = {
223172,
},
["Un festín Jarl"] = {
223174,
},
["Juego limpio"] = {
223176,
},
["Regalo de Emeriss"] = {
223178,
},
["Regalo de Lethon"] = {
223180,
},
["Regalo de Taerar"] = {
223181,
},
["Hendidura de guja"] = {
223182,
},
["Conjunto de Atavío Fuego de Escarcha"] = {
223183,
},
["Cuervo de tormenta"] = {
223184,
},
["Storm Crow"] = {
223185,
},
["Conjunto de Atavío de los Aldor"] = {
223186,
},
["Conjunto de Atavío Tirisfal"] = {
223187,
},
["Conjunto de Atavío de tempestad"] = {
223188,
},
["Conjunto de Atuendo Fuego de Escarcha de los héroes"] = {
223189,
},
["Renacer de O'ros"] = {
223190,
},
["Conjunto de Atuendo del Kirin Tor valiente"] = {
223191,
},
["Conjunto de Atavío de Khadgar de conquista"] = {
223192,
},
["Conjunto de Atavío de Caminante del Sol de conquista"] = {
223194,
},
["Conjunto de Atavío de mago sangriento"] = {
223195,
},
["Aura de detención del tiempo"] = {
223207,
},
["Efecto mortal de O'ros"] = {
223208,
},
["Portal de Suramar 01"] = {
223209,
223229,
},
["Montón de barro plantado 1 Rastreo de aura"] = {
223211,
},
["Montón de barro plantado 2 Rastreo de aura"] = {
223212,
},
["Teletransporte a la falla"] = {
223216,
223217,
223237,
225811,
},
["Cervecería"] = {
223218,
},
["Invocar Esferas caóticas de naturaleza"] = {
223219,
},
["Bendecido"] = {
223220,
278680,
},
["7.0 - Class Hall - Warrior - Loyalty of the Valarjar Troop Grant"] = {
223224,
},
["Conjunto de Armadura de Justiciero"] = {
223231,
},
["Conjunto de Armadura de la sentencia"] = {
223238,
},
["Portal de Suramar 02"] = {
223245,
223257,
},
["Armadura de redención"] = {
223247,
},
["Conjunto de Justicar"] = {
223252,
},
["Conjunto de forjacristal"] = {
223255,
},
["Conjunto del Iluminado"] = {
223262,
},
["Conjunto de redención de los héroes"] = {
223263,
},
["Efecto columna del portal de Suramar"] = {
223264,
225997,
},
["Conjunto de Égida valiente"] = {
223265,
},
["Conjunto de conquista de Turalyon"] = {
223266,
},
["Conjunto de conquista de Liadrin"] = {
223267,
},
["Conjunto de Juraluz"] = {
223268,
},
["Dibujo rúnico: arcano 01"] = {
223278,
},
["Dibujo rúnico: arcano 02"] = {
223279,
},
["Dibujo rúnico: arcano 03"] = {
223280,
},
["Dibujo rúnico: arcano 04"] = {
223281,
},
["Dibujo rúnico: fuego 01"] = {
223282,
},
["Dibujo rúnico: fuego 02"] = {
223283,
},
["Dibujo rúnico: fuego 03"] = {
223284,
},
["Dibujo rúnico: fuego 04"] = {
223285,
},
["Dibujo rúnico: escarcha 01"] = {
223286,
},
["Dibujo rúnico: escarcha 02"] = {
223287,
},
["Dibujo rúnico: escarcha 03"] = {
223288,
},
["Dibujo rúnico: escarcha 04"] = {
223289,
},
["Hoja de Pellizcapiernas"] = {
223290,
},
["Pata de cangrejo"] = {
223303,
},
["Encontrar hueso"] = {
223305,
},
["Ofrecimiento de fe"] = {
223306,
343618,
},
["Abrasamiento de carne"] = {
223307,
223308,
},
["Rajadura meteórica"] = {
223312,
359812,
360378,
},
["Portal de Suramar 03"] = {
223313,
223314,
},
["Entrar a Illidari: Shivarra - Sacrificio de Sevis Llama Brillante 03"] = {
223315,
},
["Rompersam"] = {
223317,
},
["Cuerda del maestro de canes"] = {
223318,
},
["Absorbiendo esencia"] = {
223322,
223451,
},
["Activar el pilón investigador del norte"] = {
223324,
},
["Activar el pilón investigador del oeste"] = {
223325,
},
["Activar el pilón investigador del este"] = {
223326,
},
["Activar el pilón investigador del sur"] = {
223327,
},
["Explosión de guja"] = {
223333,
226670,
240958,
241714,
242780,
244623,
250913,
},
["Actualización de Hambriento caído de la noche"] = {
223334,
263159,
},
["Huésped de Odyn"] = {
223335,
},
["Cría de murciélago de fuego"] = {
223339,
},
["Consumir fruta de prueba"] = {
223340,
},
["Caballo de guerra gilneano feroz"] = {
223341,
},
["Iniciar misión de retorno"] = {
223342,
},
["Fruta en la mano"] = {
223343,
},
["Lápiz encantado periódico"] = {
223345,
},
["Lápiz encantado pasivo"] = {
223346,
},
["Curado"] = {
223347,
},
["Invocar burbuja a Vashj'ir"] = {
223348,
},
["Determinar el destino de la burbuja"] = {
223353,
},
["Triciclo de guerra feroz"] = {
223354,
},
["Baliza para invocar a Khadgar"] = {
223356,
},
["Corgnelius"] = {
223359,
},
["Zancudo de guerra feroz"] = {
223363,
},
["Invocar la burbuja de Erunak a Vashj'ir"] = {
223369,
},
["Transformación de lentes de teletransportación"] = {
223370,
},
["Afinidad abisal"] = {
223371,
223372,
},
["Yaksam"] = {
223373,
223374,
223391,
223401,
223403,
223404,
},
["Planta aleatoria plantada en barro 1 Aura"] = {
223375,
223453,
},
["Planta aleatoria plantada en barro 2 Aura"] = {
223376,
223454,
},
["Planta aleatoria plantada en barro 3 Aura"] = {
223377,
223456,
},
["Planta aleatoria plantada en barro 4 Aura"] = {
223378,
223457,
},
["Planta aleatoria plantada en barro 5 Aura"] = {
223379,
223458,
},
["Planta aleatoria plantada en barro 6 Aura"] = {
223380,
223459,
},
["Cólera horrible"] = {
223381,
},
["Planta aleatoria plantada en barro 7 Aura"] = {
223382,
223460,
},
["Planta aleatoria plantada en barro 8 Aura"] = {
223383,
223461,
},
["Planta aleatoria plantada en barro 9 Aura"] = {
223384,
223462,
},
["Planta aleatoria plantada en barro 10 Aura"] = {
223385,
},
["Naturaleza caótica"] = {
223386,
223387,
223389,
},
["Salva de cólera del terror"] = {
223392,
},
["7.0 Artefactos - Caballero de la Muerte"] = {
223398,
},
["Sangrepétalo máculo"] = {
223400,
},
["Marcar a todos"] = {
223405,
},
["7.0 Artefactos - Protección del 2do y 3er artefacto"] = {
223406,
},
["Energía de pesadillas"] = {
223408,
223410,
223482,
224200,
},
["Lagan"] = {
223409,
},
["Nexo de teletransporte"] = {
223413,
},
["Cosmetic Nightmare Shadowy Appearance"] = {
223416,
},
["Invocar espíritu del terror"] = {
223417,
},
["Plato de festín"] = {
223418,
},
["Carga del terror"] = {
223419,
223504,
},
["Embate estruendoso"] = {
223420,
420128,
428130,
},
["Rastro de sangre"] = {
223426,
223520,
423054,
1284567,
},
["Conjunto de Vestimentas de profecía"] = {
223436,
},
["Desplome de la noche"] = {
223437,
},
["Celebrado más de la cuenta"] = {
223439,
},
["Corromper"] = {
223441,
245040,
},
["Devolución de la baliza de telemancia móvil"] = {
223444,
},
["Máscara de fiesta casera"] = {
223446,
},
["Núcleo de depravación"] = {
223447,
223513,
223514,
223515,
223516,
223517,
},
["Conjunto de Vestimentas de trascendencia"] = {
223448,
},
["Vestimentas de fe"] = {
223449,
},
["Conversación de Helya - Post Helheim para los guerreros de furia"] = {
223464,
},
["Conjunto de Encarnación"] = {
223465,
},
["Conjunto de Avatar"] = {
223466,
},
["Conjunto de Absolución"] = {
223467,
},
["Conjunto de Fe"] = {
223468,
},
["Conjunto de Santificación"] = {
223469,
},
["Conjunto de conquista de Velen"] = {
223470,
},
["Conjunto de conquista de Zabra"] = {
223471,
},
["Conjunto de Acólito Carmesí"] = {
223472,
},
["Presentar respetos"] = {
223475,
251372,
472782,
1293465,
1300043,
1300054,
},
["Conjunto de Armadura de Destripador Nocturno"] = {
223477,
},
["Levanta la copa"] = {
223478,
},
["Insulto"] = {
223479,
225659,
},
["Conjunto de Armadura Colmillo de Sangre"] = {
223480,
},
["Conjunto de Armadura Segahuesos"] = {
223481,
},
["Conjunto de Filo abisal"] = {
223483,
},
["Conjunto de Manto de la Muerte"] = {
223484,
},
["Conjunto de Armadura de destripador"] = {
223485,
},
["Conjunto de Equipo de batalla Segahuesos de los héroes"] = {
223486,
},
["Conjunto de Equipo de batalla hoja de terror valiente"] = {
223487,
},
["Viento Caído"] = {
223488,
},
["Tótem Viento Caído"] = {
223491,
223493,
},
["Conjunto de Equipo de batalla de VanCleef de conquista"] = {
223492,
},
["Atiesh a Khadgar"] = {
223494,
},
["Conjunto de Equipo de batalla de Garona de conquista"] = {
223495,
},
["Conjunto de Equipo de batalla de Hoja Oculta"] = {
223496,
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
["Invocar al Grifo de Khadgar"] = {
223501,
},
["Panfleto"] = {
223505,
241997,
},
["Impacto del terror"] = {
223506,
},
["Ídolo puñobrul"] = {
223507,
223594,
},
["IAAD"] = {
223508,
224003,
},
["Fuego fatuo"] = {
223509,
223510,
276240,
1265882,
},
["Fango para escalar"] = {
223511,
},
["Propagar corrupción"] = {
223519,
},
["Ola de depravación"] = {
223521,
},
["Parcela para plantas del Salón de la orden de los druidas 1 Saqueada"] = {
223523,
},
["Oreth el Vil - Nivel 3"] = {
223524,
},
["Maestro de asedio Aedrin - Nivel 3"] = {
223525,
},
["Guardián Thor'el - Nivel 3"] = {
223526,
},
["Mal'Dreth el Corruptor - Nivel 3"] = {
223527,
},
["Cadraeus - Nivel 3"] = {
223529,
},
["Boticario Faldren - Nivel 3"] = {
223530,
},
["Magister Phaedris - Nivel 3"] = {
223531,
},
["Teniente Strathmar - Nivel 3"] = {
223532,
},
["Hertha Grimdottir - Nivel 3"] = {
223533,
},
["Shal'an - Nivel 3"] = {
223534,
},
["Pesadilla esparciéndose"] = {
223541,
},
["Parcela para plantas del Salón de la orden de los druidas 2 Saqueada"] = {
223542,
},
["Furia de los Vrykul"] = {
223543,
},
["Conjunto de Vestiduras Corazón Oscuro"] = {
223544,
},
["Hora del día en el Fuerte Torre Oscura"] = {
223545,
},
["Conjunto de Vestiduras de la Némesis"] = {
223546,
},
["Conjunto de Ropajes de clamacondenas"] = {
223547,
},
["Vestiduras corazón de peste"] = {
223548,
},
["Lanzar arcafuego"] = {
223549,
223556,
},
["Conjunto de Vestiduras de corazón vacío"] = {
223550,
},
["Conjunto de Vestiduras de corruptor"] = {
223551,
},
["Conjunto de Vestiduras maléficas"] = {
223552,
},
["Conjunto de Atuendo corazón de peste de los héroes"] = {
223553,
},
["Conjunto de Atuendo libramorte valiente"] = {
223554,
},
["Conjunto de Atavío de Kel'Thuzad de conquista"] = {
223555,
},
["Conjunto de Atavío de Gul'dan de conquista"] = {
223558,
},
["Conjunto de Atavío del aquelarre oscuro"] = {
223560,
},
["Libera a Kayn y Altruis: nuevo"] = {
223563,
},
["Torch TEST"] = {
223566,
},
["Cielo en caída"] = {
223567,
223568,
223597,
},
["Conjurar Frasco de arcafuego"] = {
223570,
},
["Bayas espirituales"] = {
223573,
},
["Elekk de guerra feroz"] = {
223578,
279150,
279155,
},
["Finna, Falange personal"] = {
223580,
},
["Hongo en crecimiento"] = {
223581,
},
["Finna recientemente invocada"] = {
223583,
},
["Explosión mística"] = {
223585,
223588,
396812,
1278011,
1278012,
},
["Caída oscura"] = {
223589,
223590,
223596,
},
["Fruta del sol"] = {
223595,
},
["Cuerdas de maná"] = {
223598,
},
["Presencia marchita"] = {
223599,
223632,
},
["Bayas oníricas"] = {
223602,
},
["Introducir libro: Kóbold A"] = {
223604,
},
["Introducir libro: Kóbold B"] = {
223605,
},
["Introducir libro: Kóbold C"] = {
223606,
},
["Introducir libro: Skrog A"] = {
223607,
},
["Introducir libro: Skrog B"] = {
223608,
},
["Introducir libro: Skrog C"] = {
223609,
},
["Introducir libro: Dragón A"] = {
223610,
},
["Introducir libro: Dragón B"] = {
223611,
},
["Introducir libro: Dragón C"] = {
223612,
},
["Rayos de la noche cambiante"] = {
223623,
223624,
223627,
223628,
223634,
223646,
223708,
},
["Escudo de la Legión"] = {
223626,
227142,
},
["Efecto de Aparición del ensamblaje arcano"] = {
223629,
},
["Lanzar lirio de agua hipnótico"] = {
223631,
},
["Golpe babosón"] = {
223633,
},
["Visual de objeto estrellado vinculado a la luz"] = {
223638,
},
["Propagador vil de bolsillo"] = {
223639,
},
["Glóbulo de vileza"] = {
223640,
223642,
223644,
223645,
},
["Ráfaga fantasmal"] = {
223647,
223650,
},
["Carga supurante"] = {
223655,
223668,
223671,
223674,
234585,
},
["Corriendo a tierra"] = {
223656,
223663,
},
["Detén a Gul'dan: Aceptar misión"] = {
223661,
},
["No marcharse"] = {
223664,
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
["Lanzamiento al revés: Revelar"] = {
223672,
},
["Flor de miera perfecta"] = {
223676,
},
["75 de maná ancestral"] = {
223677,
},
["Una estrella fugaz"] = {
223679,
223694,
},
["Cancelar Cólera Sagrada"] = {
223683,
},
["Cancelar Barra Arcana"] = {
223684,
},
["Energía noctívaga estable"] = {
223685,
223686,
223688,
223689,
},
["Demencia repentina"] = {
223687,
},
["Una estrella fugaz para Dan"] = {
223690,
},
["Caos verdadero"] = {
223693,
},
["Marcar ciudadanos del puerto"] = {
223696,
},
["Existencia marchita"] = {
223698,
223702,
},
["Conjunto de Equipo de batalla de poderío"] = {
223700,
},
["Rajar truculento"] = {
223704,
324323,
},
["Conjunto de Equipo de batalla de la cólera"] = {
223705,
},
["Fragmento de maná inestable"] = {
223707,
},
["Conjunto de Equipo de batalla de conquistador"] = {
223709,
},
["Babosa explosiva"] = {
223710,
223712,
223714,
223716,
223718,
},
["Equipo de batalla acorator"] = {
223711,
},
["Más... ¡MÁS, MÁS, MÁS!"] = {
223715,
223723,
223725,
223737,
},
["Conjunto de Armadura de belisario"] = {
223717,
},
["Estado cosmético de muerte"] = {
223721,
},
["Polen de Flor de Sol"] = {
223722,
},
["Destrozar extremidad"] = {
223731,
},
["Rama antigua"] = {
223733,
},
["Cosmetic - Carrying Basket 1"] = {
223738,
},
["Conjunto de Armadura de destructor"] = {
223739,
},
["Aumentar daño"] = {
223740,
},
["Cosmetic - Carrying Basket 2"] = {
223741,
},
["Conjunto de Masacre"] = {
223743,
},
["Invocar arrastrapiés marchito"] = {
223744,
},
["Conjunto de acorazado de los héroes"] = {
223746,
},
["Conjunto de rompedor de asedio valiente"] = {
223749,
},
["Conjunto de conquista de Wrynn"] = {
223752,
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
["Conjunto de conquista de Grito Infernal"] = {
223759,
},
["Conjunto de señor Ymirjar"] = {
223760,
},
["Daño aumentado"] = {
223761,
},
["Incrementa 2.0 [Todo] - Verificar si hay mascota"] = {
223763,
},
["Conjunto de Vestimentas Enigma"] = {
223765,
},
["Incrementa 2.0 [Todo] - Verificar si hay veneno"] = {
223767,
},
["Lanzar caca"] = {
223769,
},
["Conjunto de Equipo de batalla del Vengador"] = {
223770,
},
["Conjunto de Prendas del oráculo"] = {
223771,
},
["Abrazo de mortífero"] = {
223772,
},
["En un libro"] = {
223773,
223774,
},
["Detonación de trampa Arcana"] = {
223786,
232990,
},
["Pensamientos oscuros"] = {
223802,
223994,
1240388,
},
["La Legión ataca"] = {
223803,
224043,
},
["Viajes dimensionales avanzados"] = {
223805,
223806,
223807,
223808,
223809,
223810,
223811,
223812,
},
["Quest Credit: Legion Attacks"] = {
223813,
},
["Extractor de madera mecanizado"] = {
223814,
},
["Propósito divino"] = {
223817,
223819,
408458,
408459,
},
["Calmar al zorro"] = {
223825,
},
["Rama de Arcan'dor"] = {
223826,
223827,
223845,
223871,
},
["7.0 Artefactos - Druida"] = {
223830,
},
["Tracking Quest - Stormheim Teleport"] = {
223834,
},
["Tracking Quest - Azsuna Teleport"] = {
223835,
},
["Tracking Quest - Val'sharah  Teleport"] = {
223836,
},
["Tracking Quest - Suramar Teleport"] = {
223837,
},
["Teletransporte a Karazhan"] = {
223838,
},
["Roca mascota"] = {
223839,
},
["Toxina atrayente"] = {
223843,
223873,
},
["Proyecto de arqueología"] = {
223844,
223846,
223848,
223849,
223850,
223851,
223852,
223853,
223854,
223855,
223856,
223857,
223858,
},
["Marchito embelesado avanzado"] = {
223847,
},
["Temporizador de aura de guardián marchito avanzado"] = {
223862,
},
["Azuregos invocado"] = {
223863,
},
["Cancelar Azuregos invocado"] = {
223864,
},
["Misiles piroarcanos"] = {
223866,
223869,
},
["Invocar aura cosmética de acechador"] = {
223870,
},
["Llamar a los asesinos"] = {
223874,
223924,
223925,
223926,
},
["Conversión de aliado"] = {
223892,
223943,
},
["Ceder ante la oscuridad"] = {
223898,
},
["Aspecto ilusorio"] = {
223901,
223931,
},
["Canal de Azuregos"] = {
223908,
},
["Cráneo del Aura del Manari Errante"] = {
223917,
},
["Tótem corrupto"] = {
223918,
},
["Ritual de la fatalidad"] = {
223922,
224235,
224677,
227892,
342601,
342607,
342609,
1223521,
1224070,
1273004,
},
["Nova retorcida"] = {
223923,
},
["Luz de cueva"] = {
223928,
228548,
228557,
1301271,
1301279,
1303724,
1315029,
1315030,
1315031,
},
["Disolución de alma"] = {
223932,
},
["Alianzas vacilantes"] = {
223934,
},
["Aliado de la oscuridad"] = {
223935,
},
["Canciones de la Horda"] = {
223937,
223940,
},
["Canciones de la Alianza"] = {
223938,
223941,
},
["Murkmouth sostiene el Corazón de la Luz"] = {
223942,
},
["Trilliax de muerte cosmético"] = {
223945,
},
["Erupción de fango"] = {
223955,
223958,
},
["Vitriolo liberado"] = {
223957,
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
["Vuela a Acherus"] = {
223962,
},
["Oscuridad corruptora"] = {
223965,
223966,
1250686,
},
["Kill Credit: \"The Fox and the Hound, Part 2, Defend Fox\""] = {
223969,
},
["Kill Credit: \"The Fox and the Hound, Part 2, Confront Fox Starter\""] = {
223970,
},
["Carga del cazador"] = {
223971,
247145,
},
["[DND] Resume Step Pointer"] = {
223973,
},
["Mirada del maldito"] = {
223974,
},
["Colocar"] = {
223976,
436096,
},
["Cosmetic - Reading Book"] = {
223977,
417397,
425593,
435565,
441838,
448184,
450339,
1214683,
1224600,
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
["Conjunto de Vástagos de la Plaga de los héroes"] = {
223981,
},
["Conjunto de Runaoscura valiente"] = {
223982,
},
["Conjunto de conquista de Thassarian"] = {
223983,
},
["Conjunto de conquista de Koltira"] = {
223984,
},
["Conjunto de Señor de la Plaga"] = {
223986,
},
["Conjunto de placas de magma"] = {
223988,
},
["Conjunto de placamuerte de elementium"] = {
223989,
},
["Conjunto de placas óseas necróticas"] = {
223990,
},
["Amenaza 1 - 15 m."] = {
223991,
},
["Conjunto de la catacumba perdida"] = {
223992,
},
["Conjunto de las fauces absorbentes"] = {
223993,
},
["Conjunto de pavor ciclópeo"] = {
223995,
},
["Aumento profanado"] = {
224001,
284307,
},
["Conversación: misión completada"] = {
224002,
},
["Amenaza 1 - 40 m."] = {
224006,
},
["Conjunto de la grulla roja"] = {
224011,
},
["Conjunto del talismán de fuego"] = {
224012,
},
["Invocación del corredor del sol"] = {
224013,
},
["Conjunto de los siete sellos sagrados"] = {
224014,
},
["Animkit: arrodillarse y acariciar"] = {
224016,
},
["Conjunto de mirada sombría"] = {
224017,
},
["Ojo del huracán"] = {
224019,
},
["Cazador de demonios nivel 19"] = {
224022,
},
["Virinya desbloqueada"] = {
224027,
225693,
},
["Spawn Tempomancer Virinya Buff Trigger"] = {
224029,
},
["Gracia del Tempomante"] = {
224030,
},
["100% de reducción de daño"] = {
224031,
},
["Transformar temporizador"] = {
224032,
},
["7.0 - Class Hall - Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
224034,
},
["7.0 - Class Hall - Warlock - Tech Tree Unlock - Destroy Item Creator"] = {
224038,
},
["Haz ultraoscuro"] = {
224039,
224040,
},
["Puños viles"] = {
224041,
224042,
},
["Ovin desbloqueado"] = {
224045,
225696,
},
["Spawn Flameweaver Ovin Buff Trigger"] = {
224046,
},
["Furia del Tejedor de fuego"] = {
224047,
},
["Vacío succionador"] = {
224049,
224053,
},
["Retoño"] = {
224050,
},
["Sumersión de Krosus"] = {
224051,
},
["Cosmetic - Warden Cave Light (Scale x0.15)"] = {
224052,
},
["Cosmetic - Warden Orange Cave Light (Scale x0.50)"] = {
224054,
},
["Explosión de sangre"] = {
224056,
1248711,
1248714,
},
["Estampida de Demosaurio"] = {
224059,
224060,
224061,
},
["Despojar cadáver"] = {
224063,
},
["Despertar de la sangre"] = {
224067,
224069,
224070,
249259,
249263,
249264,
},
["Rompemundos valeroso"] = {
224068,
},
["Luz de vela"] = {
224071,
420250,
420256,
420296,
420307,
420316,
422807,
424714,
424721,
426125,
426866,
435270,
441994,
449487,
464059,
1217779,
1266684,
},
["Mordedura de Demosaurio"] = {
224073,
224074,
},
["Correa eléctrica de Demosaurio"] = {
224076,
224078,
},
["Eliminar error"] = {
224083,
},
["Exterminar error"] = {
224084,
},
["Arruinamente"] = {
224087,
224088,
},
["Narcolepsia"] = {
224091,
249257,
},
["Objeto vinculado a la luz descubierto"] = {
224097,
},
["Poder de los Jinetes"] = {
224099,
224100,
224101,
224104,
},
["Velen tumba a Rakeesh"] = {
224102,
},
["Claridad de visión"] = {
224106,
},
["Tomar"] = {
224108,
},
["Instantly Despawn Personal Phase - Warlock - Caer Darrow"] = {
224110,
},
["Salchicha en brocheta"] = {
224113,
369912,
},
["Armado de Aura de Ráfaga de relámpagos"] = {
224117,
},
["Control de Ráfaga de relámpagos"] = {
224118,
},
["Aliento de ley"] = {
224120,
},
["Aura de Ráfaga de relámpagos"] = {
224121,
},
["Marca de la cierva"] = {
224123,
},
["Sanando Cosmético"] = {
224124,
},
["Filo gélido"] = {
224126,
247240,
},
["Oleada crepitante"] = {
224127,
},
["Ráfaga roja"] = {
224129,
},
["Pergaminos, sigilos y el camino de los nato nocturnos"] = {
224130,
},
["Cosmetic Watering"] = {
224131,
},
["Ataduras rúnicas retorcidas"] = {
224132,
},
["Aura salvaje"] = {
224134,
224581,
224587,
224597,
224628,
224636,
},
["Bruma fluida"] = {
224141,
224142,
},
["Caza veloz"] = {
224143,
},
["Arcanum de la Fuente de la Noche"] = {
224146,
224147,
},
["Estratagema de Jacin"] = {
224148,
224149,
},
["Juramento del traidor"] = {
224150,
224151,
},
["Instantly Despawn Personal Phase - Frost Mage"] = {
224152,
},
["Conceder ruta de vuelo"] = {
224156,
},
["Absorbiendo poder"] = {
224159,
224360,
436138,
1228500,
1228531,
1241141,
1241168,
},
["Sable de maná curioso desbloqueado"] = {
224163,
225698,
},
["Mole de Ettin"] = {
224164,
224165,
224167,
},
["Marcar palanquín"] = {
224168,
},
["Infusión del Maestro de la Caza"] = {
224169,
224170,
224172,
224173,
},
["Corre a lo loco"] = {
224176,
},
["Instantly Despawn Personal Phase - Holy Paladin"] = {
224180,
},
["Colisión estelar"] = {
224181,
224194,
1226879,
1254291,
1254292,
1254293,
1254297,
},
["Activar misión: un enemigo olvidado"] = {
224183,
224220,
},
["Activar misión: los ojos del dragón"] = {
224184,
224221,
},
["Refuerzo de personaje con misión Gelidar"] = {
224185,
},
["Caminar con distorsión"] = {
224186,
224187,
},
["Maestría de línea ley"] = {
224189,
224565,
},
["Supresión de cargamento de tropas de engendros."] = {
224190,
},
["Lanzador de Legado de Cresta Cuervo"] = {
224191,
},
["Polilla"] = {
224192,
},
["Dragón nimbo"] = {
224195,
},
["Medusa"] = {
224198,
271669,
299587,
299613,
1272858,
1302962,
},
["Destrozar ley"] = {
224199,
},
["Gatito de maná"] = {
224202,
},
["Espíritu de la Senda del Sueño"] = {
224203,
224207,
},
["Destrozar formación de arco"] = {
224205,
},
["Pez"] = {
224208,
443066,
},
["Bendición de la Incineración"] = {
224210,
},
["Activar misión: dominando el Fuego Sagrado"] = {
224212,
},
["Activar misión: liberando la sentencia"] = {
224213,
},
["Activar misión: la bóveda del Nexo"] = {
224215,
224224,
},
["Activar misión: acumulando lo arcano"] = {
224222,
},
["Activar misión: lo arcano desatado"] = {
224223,
},
["Bendición de la montaña"] = {
224226,
},
["Bendición de la presteza"] = {
224228,
},
["Decidir destino"] = {
224229,
},
["Hechizo de Talfurion"] = {
224231,
},
["Aura de rastreo del minijuego del viñedo"] = {
224237,
},
["Eliminar pila del aura de rastreo del minijuego del viñedo"] = {
224238,
},
["7.0 Order Campaign - Dalaran Aura"] = {
224240,
},
["Grietas de las Sombras"] = {
224241,
},
["Regresa al Martillo Vil: Asha Cantocuervo 02 - Invocación"] = {
224244,
},
["Rastreando al enemigo A"] = {
224245,
},
["Pozo del Arco"] = {
224246,
},
["Invocar a Danica la Recolectora"] = {
224250,
},
["Rastreando al enemigo B"] = {
224251,
},
["Rastreando al enemigo C"] = {
224252,
},
["Cosmético: Impacto de Tromba Arcana"] = {
224254,
},
["Regresa al Martillo Vil: misión aceptada 01"] = {
224255,
},
["Activación del gólem"] = {
224256,
},
["Disparo de disco"] = {
224265,
},
["Sanar lento"] = {
224267,
},
["Semilla del vacío"] = {
224268,
224269,
276297,
},
["Celestial"] = {
224270,
224271,
224272,
},
["Teletransporte: crisol Lunar"] = {
224273,
},
["Kill Credit: Meet Khadgar in Karazhan"] = {
224275,
},
["Demonio de las Sombras"] = {
224277,
},
["Cosmetic Dissolve - Farthing"] = {
224283,
},
["Regresa a la Cámara de las sombras: Valeera Sanguinar 02 -  Invocación"] = {
224286,
},
["Regresa a la Cámara de las sombras: misión aceptada 01"] = {
224288,
},
["Abandonar misión - Sacerdote - Luz y vacío"] = {
224295,
},
["Energía nocturna"] = {
224299,
224303,
},
["Prueba de Owen"] = {
224300,
},
["Brotesol"] = {
224301,
},
["Empujar objeto: cuero pestilente de Nythendra"] = {
224308,
233902,
},
["Tótem sin terminar"] = {
224309,
228494,
},
["Ruta de transporte"] = {
224318,
308187,
323773,
},
["Invocación de diablillo"] = {
224319,
},
["¡Embate con escudo!"] = {
224324,
},
["Cosmetic Arc Well Look"] = {
224325,
},
["Invocar acólito"] = {
224338,
},
["Invocar Sacerdote encapuchado"] = {
224339,
},
["Solemnidad"] = {
224346,
224347,
},
["Guardia Umbría potenciada"] = {
224348,
},
["Cancelar Noches"] = {
224357,
},
["Haz de Chronos"] = {
224359,
224366,
224383,
},
["Polimorfia volátil inconcebible"] = {
224362,
},
["Precargar fase de apariencia personal JcE"] = {
224367,
},
["Instantly Despawn PvE Appearance Personal Phase"] = {
224368,
},
["Rayo luminoso"] = {
224378,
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
["Invocación de habilidad de esbirro maniático"] = {
224386,
},
["Golpe estelar"] = {
224387,
225374,
},
["Aura de calor resplandeciente"] = {
224388,
224389,
},
["Bomba en arco"] = {
224390,
224394,
},
["Apariencia de Ulthalesh"] = {
224395,
224396,
224405,
224651,
224652,
224653,
228646,
},
["Peluche de elekk de recuerdo"] = {
224397,
},
["Recoge un elekk"] = {
224398,
},
["Conversation: TEST"] = {
224400,
},
["Peluche de raptor de recuerdo"] = {
224401,
},
["Recoge un raptor"] = {
224402,
},
["Escriba de la corte"] = {
224403,
},
["Mejórame - Caminar con distorsión"] = {
224404,
},
["Sopa de fideos patarremo"] = {
224406,
},
["Queso añejo a la parrilla y mariscón de El Arco"] = {
224407,
},
["Palitos de pescado"] = {
224408,
},
["Musken picado enrollado en maíz"] = {
224409,
},
["Tostada de levadura de vinicultor y pasta de especias"] = {
224410,
},
["Pan frito redondo con queso individual "] = {
224411,
},
["Almuerzo del Demosaurio"] = {
224412,
},
["Mejórame - Maestría de línea ley 01"] = {
224414,
},
["Mejórame - Maestría de línea ley 02"] = {
224415,
},
["Mejórame - Maestría de línea ley 03"] = {
224416,
},
["Mejórame - Maestría de línea ley 04"] = {
224417,
},
["Mejórame - Maestría de línea ley 05"] = {
224418,
},
["Mejórame - Maestría de línea ley 06"] = {
224419,
},
["Mejórame - Maestría de línea ley 07"] = {
224420,
},
["Mejórame - Maestría de línea ley 08"] = {
224421,
},
["Suprimir runas Vantus"] = {
224422,
},
["Hacha antigua"] = {
224426,
224427,
},
["Espada antigua"] = {
224428,
},
["Explosión en arco"] = {
224436,
},
["Cosmetic Use Standing Loop"] = {
224439,
},
["Cambio de facción"] = {
224443,
},
["Escupiendo veneno"] = {
224464,
224465,
},
["Aura de energía"] = {
224470,
},
["Estado de aura de energía 02"] = {
224472,
},
["Pellejo venenoso"] = {
224481,
},
["Revertir heridas"] = {
224488,
},
["Estallido distorsionado"] = {
224515,
},
["Teletransporte fuera del lago Conquista del Invierno"] = {
224517,
},
["Ataque guja"] = {
224518,
},
["Teletransporte - AUS"] = {
224520,
},
["Furia de la sombra"] = {
224529,
224530,
1269653,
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
["Marca a los Defensores de hierro"] = {
224545,
},
["Conversación de Huargen"] = {
224546,
},
["Hambre de Zevrim"] = {
224550,
},
["Charco gélido"] = {
224558,
224559,
},
["Enseña celestial"] = {
224560,
224561,
},
["Potenciar Vermis de maná"] = {
224562,
},
["Arma coronada de llamas"] = {
224567,
224569,
260062,
260064,
},
["Suprimir masa"] = {
224568,
},
["Advertencia de calentamiento"] = {
224592,
},
["Carrerilla vil"] = {
224596,
224600,
1293021,
1293022,
1293023,
},
["Guja de guerra L"] = {
224622,
224623,
},
["Colisión celestial"] = {
224632,
224638,
},
["Pisotón hacia el frente"] = {
224646,
},
["Actualizar títulos"] = {
224648,
},
["Astrólogo nato nocturno mira los planetas"] = {
224655,
},
["Misil de fuego vil"] = {
224656,
384657,
},
["Llamado del Linaje"] = {
224659,
224661,
225227,
438877,
438879,
438883,
},
["Veneno de arañuelo sañoso"] = {
224662,
224663,
},
["Teletransporte: Falanaar"] = {
224669,
},
["Teletransporte: el cuarto menguante"] = {
224670,
},
["Teletransporte: viñedos del Crepúsculo"] = {
224674,
},
["Marcar a Ranzana"] = {
224676,
},
["Energía vil condensada"] = {
224679,
},
["Cosmetic - Stun (Permanent - Head Swirl Only, Attached to Top of Head)"] = {
224686,
},
["Choque celestial"] = {
224689,
224694,
},
["Ráfaga azul"] = {
224690,
},
["Ráfaga verde"] = {
224691,
374019,
391198,
},
["Tajo flechado"] = {
224698,
},
["Fuente de lava"] = {
224702,
},
["Sentencia expedita"] = {
224704,
},
["Lanzar desechos"] = {
224707,
224708,
224709,
1243275,
},
["Ráfaga de fuente de lava"] = {
224710,
},
["Marcar muñeco Ailen"] = {
224714,
},
["Falsifica los libros"] = {
224716,
},
["Guadaña giratoria"] = {
224718,
},
["Tajo del vacío"] = {
224723,
251034,
},
["Verdugo fantasma"] = {
224725,
224727,
224728,
},
["Drenar tiempo"] = {
224731,
},
["Caballería a la carga"] = {
224732,
},
["Espadas de llama vil"] = {
224734,
},
["Encantamiento: viento"] = {
224739,
},
["Encantamiento: llamas"] = {
224741,
},
["Bribe Arluin Credit/Mana Spend 2"] = {
224742,
},
["Analizar"] = {
224743,
261376,
261377,
329904,
370874,
},
["Libros de contabilidad vivientes"] = {
224745,
224746,
},
["Huesos desgarradores"] = {
224751,
224752,
},
["¡El mar!"] = {
224753,
},
["Ave de rapiña"] = {
224764,
},
["Ave rapaz"] = {
224765,
},
["Resguardo de la Primera Arcanista"] = {
224772,
},
["Llamado del verdugo"] = {
224776,
224778,
224779,
},
["Marcar esqueleto"] = {
224780,
},
["+15 de pesca"] = {
224781,
},
["Disparo oscuro"] = {
224782,
},
["Kalecgos se va"] = {
224784,
},
["Visual de equitación de Daglop"] = {
224785,
},
["Antárbol de la Pesadilla"] = {
224786,
},
["Aura: enfriamiento interrogado"] = {
224789,
},
["Tratado sobre Verdad"] = {
224791,
},
["Destello arcano"] = {
224792,
},
["Estasis de Corazón de la Luz"] = {
224793,
224802,
},
["Rastro de fango"] = {
224794,
224798,
224799,
},
["Golpe astral"] = {
224795,
},
["Cría celestial pasiva "] = {
224796,
},
["Cría celestial periódica"] = {
224797,
},
["Aliento astral"] = {
224801,
374361,
387401,
454361,
},
["Cría celestial visual"] = {
224808,
},
["¡Por la Horda!"] = {
224811,
251500,
261586,
264299,
289061,
425747,
472305,
},
["Montón de huesos y partes - construir aberración"] = {
224813,
},
["Cosmetic Nightborne Reading Book"] = {
224814,
},
["Pisotón enfurecido"] = {
224817,
},
["Arrebato del pozo"] = {
224820,
},
["Consejo de Cristal de escenario 1"] = {
224822,
},
["Ráfaga de peste"] = {
224823,
1254552,
},
["Campo de contención"] = {
224825,
224829,
332452,
347254,
366171,
366173,
366179,
373780,
373781,
373783,
373968,
},
["Invocar Tierra"] = {
224826,
},
["Mejórame - Resguardo de la Primera Arcanista"] = {
224828,
},
["Portal: Salón del Guardián (Teletransportación)"] = {
224836,
},
["Faja de protoescama prístina"] = {
224837,
224852,
},
["Invocar Illidari"] = {
224838,
},
["Llamar a la Tormenta"] = {
224839,
224842,
224846,
224847,
224848,
224856,
224857,
224858,
224859,
246243,
},
["Visual de orbe de maná"] = {
224840,
},
["Gracia del mar"] = {
224841,
},
["Cazadores de demonios invocados del Puesto illidari: teletransportación visual"] = {
224843,
},
["Encarcelamiento abisal"] = {
224851,
224853,
224855,
224872,
224884,
224887,
224892,
},
["Transformación de raptor elemental"] = {
224854,
428470,
},
["Estado visual del Fantasma sombrío, azul."] = {
224864,
264067,
283907,
},
["Teletransporte: Dalaran - Islas Quebradas"] = {
224869,
},
["Registra el cuerpo"] = {
224870,
224876,
224883,
},
["Portal: Dalaran - Islas Quebradas"] = {
224871,
224873,
},
["Radiancia de Luz"] = {
224874,
},
["Credit - Essence of the Executioner"] = {
224875,
},
["Teletransporte a Un'Goro"] = {
224877,
},
["Teletransporte a la Cima del Trueno"] = {
224878,
},
["Teletransporte a la Senda del Sueño Esmeralda"] = {
224879,
},
["Teletransporte a las Colinas pardas de pesadilla"] = {
224880,
},
["Luminosidad abrumadora"] = {
224882,
},
["Misil de canal arcano"] = {
224885,
},
["El poder de Trol'kalar"] = {
224886,
},
["Raja Trol'kalar"] = {
224888,
},
["Teletransporte desde Un'Goro"] = {
224889,
225589,
},
["Destrozar prisión vil"] = {
224890,
},
["Teletransporte desde Cima del Trueno"] = {
224891,
},
["Teletransporte desde Senda del Sueño Esmeralda"] = {
224893,
294057,
},
["Teletransporte desde Colinas pardas de pesadilla"] = {
224894,
},
["Grito de entrada de Azgalor"] = {
224899,
},
["Conversación sobre tierras de Azgalor"] = {
224906,
},
["Enjambre de meteorito vil"] = {
224908,
224912,
224913,
},
["Conversación de combate de Azgalor"] = {
224909,
},
["Conversación con Azgalor 25%"] = {
224910,
},
["Conversación de la muerte de Azgalor"] = {
224911,
},
["Cola para la Ciudad amurallada"] = {
224915,
},
["Cola para el Santuario arcano"] = {
224916,
},
["Cola para El levantamiento del Imperator"] = {
224917,
},
["Cola para los Rescoldos"] = {
224918,
},
["Cola para la Forja Negra"] = {
224919,
},
["Cola para la Asamblea de Hierro"] = {
224920,
},
["Cola para el Crisol de Puño Negro"] = {
224921,
},
["Cola para la Brecha infernal"] = {
224922,
},
["Cola para las Galerías Sangrientas"] = {
224923,
},
["Cola para el Bastión de las Sombras"] = {
224924,
},
["Cola para el Ascenso del Destructor"] = {
224925,
},
["Cola para la Puerta Oscura"] = {
224926,
},
["Invocar Chamán del Anillo de la Tierra"] = {
224927,
},
["Invocar Rebanacabezas Lanza Negra"] = {
224928,
},
["Activadores de rechazo de Il'gynoth"] = {
224929,
},
["Rechazo Il'gynoth"] = {
224930,
},
["Invocar Illidan"] = {
224931,
224932,
226792,
},
["Succión arcana"] = {
224934,
225300,
225304,
227073,
227074,
227075,
227590,
288957,
1295980,
},
["Monta a Lomocoral"] = {
224935,
},
["Cristal de poder corrupto"] = {
224936,
},
["Pesadilla temida"] = {
224937,
},
["Peor pesadilla"] = {
224938,
},
["Convertirse en Pesadilla"] = {
224939,
},
["CAMBIA EL MUNDO FINAL FIJAR UBICACIÓN A 1220 Teletransporte desde el Legado de Cresta Cuervo"] = {
224940,
},
["En la Puerta de la Muerte"] = {
224941,
},
["La voluntad de la Legión"] = {
224944,
},
["Mover a la conversación de Sylvanas"] = {
224946,
},
["Force Add Brain"] = {
224949,
},
["Conversación sobre la pista del cristal de Thrall"] = {
224950,
},
["Invoca el Valiente de Cima del Trueno"] = {
224952,
},
["Invoca a las Forestales oscuras"] = {
224954,
},
["Cañones de Fuego infernal periódicos 1"] = {
224956,
},
["Abismo infinito"] = {
224974,
224975,
224976,
224978,
},
["Gujas"] = {
224980,
225197,
289465,
},
["Eco de Falanaar"] = {
224986,
224987,
224989,
},
["Proyección de un futuro fal'dorei"] = {
224992,
},
["En cola para el escenario de El Arco"] = {
224994,
},
["Supresión oscura"] = {
224995,
},
["Potenciación de Iridi"] = {
224999,
},
["Lanzamiento de araña"] = {
225000,
},
["Araña"] = {
225002,
225007,
225008,
225009,
225010,
225011,
225012,
225013,
225014,
225251,
},
["Bajo la cubierta"] = {
225004,
},
["Aluneth es un aura hostil"] = {
225015,
},
["Vuelo hacia la Arboleda de los Sueños"] = {
225016,
},
["¡Arañas!"] = {
225017,
},
["Energía abrasadora"] = {
225019,
},
["Los cristales de vinculación de Aegwynn"] = {
225020,
225027,
225028,
225030,
},
["Ve lo que quieras"] = {
225021,
},
["Limpieza de bichos"] = {
225022,
225024,
},
["Colocando el Pergamino antiguo de Meitre"] = {
225023,
225025,
225026,
},
["Invocar a Verstok"] = {
225029,
},
["Caparazón viviente"] = {
225033,
},
["Mantener invocación: Iadreth"] = {
225034,
},
["Égidajalmur, los guardabrazos de admiración"] = {
225036,
225056,
},
["Mancha de la Pesadilla"] = {
225048,
},
["Enfoca los sentidos"] = {
225049,
},
["Sentidos concentrados"] = {
225051,
},
["Podar"] = {
225052,
},
["Illidan Test Spell 01"] = {
225053,
225054,
},
["Estallárbol"] = {
225058,
},
["Armadura mejorada"] = {
225059,
225060,
},
["Campeón: Marin Tragonublo"] = {
225061,
},
["Tormenta de árbol 1"] = {
225063,
},
["Tormenta de árbol 2"] = {
225064,
},
["Tormenta de árbol 3"] = {
225065,
},
["Aplicar aura de tormenta de árbol"] = {
225066,
},
["Veneno corruptor"] = {
225067,
},
["Imbuido de esencia de vida"] = {
225068,
},
["Conversación con Krosus 75%"] = {
225069,
},
["Conversación con Krosus 50%"] = {
225070,
},
["Conversación con Krosus 25%"] = {
225071,
},
["Calentamiento para el escenario de la adquisición del Guerrero de protección"] = {
225072,
},
["Raíces saqueadoras"] = {
225073,
},
["Fija interfaz del jugador"] = {
225074,
},
["Vacío mental"] = {
225076,
},
["Campeón: Almirante de la flota Tethys"] = {
225077,
},
["Diluvio de mugre"] = {
225079,
225081,
},
["Calentamiento para el escenario de la adquisición del Guerrero de armas"] = {
225086,
},
["Campeón: Lord Ravenholdt"] = {
225088,
},
["Aura: avance de Hodir 1"] = {
225090,
},
["Abrazo de los Aspectos"] = {
225092,
},
["Portal: saliendo de Ulduar (Teletransporte)"] = {
225097,
},
["Horde Aggro Area Trigger Large"] = {
225098,
},
["Alliance  Aggro Area Trigger Large"] = {
225099,
},
["Estación de carga"] = {
225100,
},
["Teletransporte vil"] = {
225103,
},
["Liberación arcana"] = {
225105,
225583,
},
["Conversación de muerte con Krosus"] = {
225106,
},
["Etapa 5 de conversación de la sima"] = {
225109,
},
["Conversación de Tyrande"] = {
225111,
},
["Salto celestial a Val'sharah"] = {
225114,
225115,
},
["Asalto Arcano"] = {
225119,
},
["_JKL - SQL Reference"] = {
225121,
},
["Ola de choque cristalina"] = {
225123,
225716,
1224414,
1226823,
1233411,
1233416,
1243721,
1279371,
},
["Acelerando"] = {
225125,
225719,
227380,
},
["¡Un pastel delicioso!"] = {
225126,
225723,
231290,
},
["Flagelo arcano"] = {
225127,
225721,
385343,
},
["Tranquilidad de la Fuente de la Noche"] = {
225128,
225724,
225725,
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
409311,
410089,
},
["Contrato infernal"] = {
225140,
},
["Ira enloquecida vil"] = {
225141,
225777,
},
["Pacto nefario"] = {
225142,
225774,
},
["Entra la Horda de Costa Quebrada"] = {
225143,
},
["Entra a la Costa Quebrada"] = {
225144,
},
["Ve lo que no quieras"] = {
225151,
},
["Apostar todo: teletransporte a Oculeth"] = {
225154,
},
["Dedotrampa de Frizzo"] = {
225155,
281262,
},
["Misión aceptada: apostar todo"] = {
225159,
},
["Salto celestial a Azsuna"] = {
225162,
225163,
},
["Invoca a los perros de fuego"] = {
225164,
225165,
225174,
225175,
},
["Erupción de llamarada vil"] = {
225166,
225169,
225171,
},
["Pacto del diablillo"] = {
225167,
},
["Invocar al Señor del Fuego"] = {
225172,
225178,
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
["Cosmético de saco de huevo en crecimiento"] = {
225204,
225259,
},
["Teletransporte a Acherus"] = {
225206,
},
["Asalto inquebrantable"] = {
225207,
225208,
},
["Abandonar misión - prelanzamiento de Grommash"] = {
225209,
},
["Inmunidad - Arcano"] = {
225210,
},
["Hechizo de mejora de vehículo - cancelar inmunidad"] = {
225211,
},
["Trigger Shadefruit Visual"] = {
225213,
},
["Trigger Purified Water Visual"] = {
225216,
},
["Trigger Night Lily Visual"] = {
225217,
},
["Multidisparo oscuro"] = {
225218,
},
["Salto celestial a Stormheim"] = {
225219,
225220,
},
["Rebanada malvada"] = {
225222,
344226,
},
["¡Cohetes!"] = {
225228,
225229,
277458,
457432,
460864,
},
["Salto celestial a Suramar"] = {
225232,
225233,
},
["Conversación final"] = {
225234,
225236,
225242,
277266,
},
["¡Llamas!"] = {
225235,
225237,
},
["Conversación terminada de ola 1"] = {
225239,
},
["Turbo rajar"] = {
225240,
225241,
},
["Verificador del soborno de Arluin"] = {
225244,
225245,
},
["Activa nodos de línea ley cercanos"] = {
225246,
},
["Verificador de alimentación Theryn"] = {
225248,
},
["Deflagración liberadora de Aluneth"] = {
225253,
},
["Gasto de maná de conjuro de IA"] = {
225257,
},
["Invocar arañuelo venenoso"] = {
225260,
225261,
225262,
},
["Terror persistente"] = {
225263,
},
["Gasto de maná de conjuro de IA 2"] = {
225264,
},
["IA conjura Alimentar a Theryn"] = {
225265,
},
["Laboratorio secreto de putrefacción"] = {
225276,
225295,
},
["Mordedura llameante"] = {
225286,
},
["Multitud"] = {
225288,
},
["Canción de la llama"] = {
225290,
1228226,
},
["Hechizo de salida de vehículo voluntario - cancelar inmunidad"] = {
225293,
},
["Jadeo pútrido"] = {
225296,
},
["Cancelar aura: recolectando energía"] = {
225299,
},
["Escena de la tumba del brujo"] = {
225301,
},
["Tumba de Sargeras: caída al teletransportarse de regreso"] = {
225303,
},
["Escribiendo"] = {
225305,
},
["Cosmetic - Chaos Portal"] = {
225314,
},
["Enseñar nódulos de taxi de águila"] = {
225315,
},
["Descarga de caos aleatoria"] = {
225318,
},
["La Cólera de Drake"] = {
225324,
225325,
225329,
},
["Captura escamosa"] = {
225326,
},
["Golpe escamoso de pez"] = {
225327,
},
["Consuelo en la Luz"] = {
225328,
},
["Visual elegido"] = {
225330,
},
["Mantener invocación: guardián de Thalyssra 01"] = {
225331,
},
["Invocar guardián de Thalyssra 01"] = {
225332,
},
["Invocar guardián de Arluin 01"] = {
225333,
},
["Mantener invocación: guardián de Arluin 01"] = {
225334,
},
["Illidan Tempestira"] = {
225336,
},
["Activador de área 01 de Arluin"] = {
225337,
},
["Activador de área 01 de Thalyssra"] = {
225338,
},
["Safety in the Shadows"] = {
225339,
},
["Ojos invidentes"] = {
225342,
},
["Cadáver succionado"] = {
225345,
},
["Libro de Aura 1"] = {
225351,
},
["Libro de Aura 2"] = {
225352,
225353,
},
["Guardia lunar máxima"] = {
225354,
},
["Rugido amenazador"] = {
225358,
},
["Eco de Aura 1"] = {
225359,
},
["Aura de eco 2"] = {
225360,
225361,
},
["Rastreador de energía transformación de ave inicial"] = {
225364,
},
["No puede atontar"] = {
225367,
},
["Aura de barrera 1"] = {
225369,
},
["Aura de barrera 2"] = {
225370,
225371,
},
["Rastreador de energía transformación de ave"] = {
225375,
},
["Hechizo de transformación en araña"] = {
225376,
},
["Escenario 02: los guardianes corren hacia la puerta"] = {
225377,
225378,
},
["Escupir sangre"] = {
225379,
225380,
225381,
225382,
225383,
225384,
225385,
474008,
},
["Hechizo de transformación en ave"] = {
225386,
},
["Rastreador de energía transformación en araña"] = {
225387,
},
["Escudo protector"] = {
225389,
225391,
225399,
1226097,
},
["Luz verde vil"] = {
225392,
},
["Salto celestial - estado del vehículo hecho - JMC"] = {
225394,
},
["Montar el sable de maná"] = {
225401,
},
["Colocando..."] = {
225402,
449461,
1283828,
},
["Marcar víctima de traslación"] = {
225403,
},
["Fusión de comida"] = {
225405,
225406,
},
["Aullido afligido"] = {
225407,
},
["Salva marchita"] = {
225410,
},
["Succión de masa"] = {
225412,
},
["Maldición de los nocturnos"] = {
225414,
225415,
},
["Drenar a los vivos"] = {
225420,
},
["El juramento de Delas"] = {
225421,
},
["Peluche mágico"] = {
225422,
},
["Levántate, paladín"] = {
225423,
225426,
},
["Encuentra al objetivo furioso"] = {
225424,
},
["Furia voraz"] = {
225425,
225509,
225511,
},
["Portal al pueblo: Shala'nir"] = {
225428,
},
["Auto-aturdir + Visual"] = {
225431,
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
["Cosmético de vientos violentos"] = {
225437,
225438,
225439,
225441,
},
["Portal al pueblo: Lian'tril"] = {
225440,
},
["Extraer sangre de Sargeras"] = {
225443,
},
["La marcha del Alto Señor"] = {
225455,
},
["Tajo salvaje"] = {
225466,
255931,
},
["Estado de espera de Eco del tiempo - Anillo arcanético"] = {
225471,
},
["Montar el cañón vil"] = {
225477,
},
["¡Todo está en llamas!"] = {
225479,
},
["Pergamino mágico"] = {
225480,
},
["Desgarre doloroso"] = {
225484,
427635,
446779,
},
["Selecciona el Aura de exclusión"] = {
225486,
},
["Libro mágico"] = {
225491,
},
["Activar escenario del Templo de Elune"] = {
225492,
},
["Llorian desbloqueado"] = {
225493,
227086,
},
["Estado de espera de Eco del tiempo - Haces delfúricos"] = {
225494,
},
["Artefacto para saquear"] = {
225496,
},
["Infusión corrupta"] = {
225497,
225503,
},
["Ritual erróneo para hechizo de lata"] = {
225498,
},
["Conversación - Introducción de Havi el guerrero"] = {
225499,
},
["Cancelar las heridas a tu alrededor"] = {
225504,
},
["Regalo de los elementos"] = {
225506,
},
["Estado de espera de Eco del tiempo - Tormento permeliativo"] = {
225507,
},
["Estado de espera de Eco del tiempo - Orbe epoquérico"] = {
225508,
},
["Disparo alerta"] = {
225510,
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
233059,
},
["Metamorfosis de sangre"] = {
225562,
},
["Invocar acechador frenético"] = {
225566,
},
["Distintivo de honor"] = {
225567,
},
["Transformación de lentes de teletransportación PEQUEÑO"] = {
225569,
},
["Acechar a hambriento marcado"] = {
225570,
},
["Portal de Suramar 04"] = {
225571,
225582,
},
["No se pudo invocar a la oveja."] = {
225572,
},
["Campeón: Thassarian"] = {
225575,
},
["Cresta Viento Risueño"] = {
225576,
},
["Campeón: Nazgrim"] = {
225577,
},
["Beber de la fuente de la noche"] = {
225579,
},
["Campeón: Koltira"] = {
225580,
},
["Brebaje de tormenta: abandonar"] = {
225581,
},
["Prevención del portal a Suramar 04"] = {
225584,
},
["Conjurar agua de glaciar"] = {
225586,
},
["Campeón: Thoras Aterratrols"] = {
225587,
},
["Objetivo prioritario"] = {
225591,
1242343,
},
["Teletransporte al asechador de hordas"] = {
225594,
},
["Silla mágica"] = {
225612,
},
["Marca de saco de huevos retorcido"] = {
225618,
},
["Flag Credit: Aerodel"] = {
225625,
},
["Pedestal del caballero de la muerte"] = {
225626,
},
["Invocar a Aerodel"] = {
225628,
},
["Colocando P.E.M."] = {
225629,
},
["Estado visual de P.E.M."] = {
225630,
225631,
225632,
226022,
},
["Castañeta de Thal'kiel - Invocación de calavera"] = {
225633,
225634,
225636,
225639,
225640,
225641,
},
["Escena del cliente Ataque de demonio"] = {
225644,
},
["Habla con Allari"] = {
225648,
},
["Visión de la Sombra"] = {
225649,
},
["Reyerta de Torre Oscura - Teletransportarse fuera"] = {
225651,
},
["Tesoro"] = {
225652,
257826,
},
["Saludos"] = {
225656,
461559,
},
["Amenaza a un gnomo"] = {
225658,
},
["Poder de héroe"] = {
225660,
},
["Cancelar la cinemática final"] = {
225661,
},
["Quejidos"] = {
225663,
1294165,
},
["Pelaje brillante"] = {
225664,
},
["Portal a Suramar 05"] = {
225665,
},
["Prevención del portal a Suramar 05"] = {
225666,
},
["Portal de Suramar 05"] = {
225667,
},
["¡Zuuuuum!"] = {
225668,
},
["Calidad mejorada"] = {
225669,
},
["Revertir el lanzamiento de Roc Trigger (CREADOR DE DEMONIOS)"] = {
225671,
},
["Portal de Suramar 06"] = {
225673,
225675,
},
["Prevención del portal a Suramar 06"] = {
225674,
},
["Alimentar a nato nocturno maldito"] = {
225677,
225690,
},
["Marcador"] = {
225681,
229939,
278475,
345080,
423422,
423444,
423450,
423454,
},
["Promesas de N'ero"] = {
225683,
},
["Observa, un arma de los ancestros."] = {
225684,
},
["Nada que ver aquí"] = {
225685,
},
["Reacción a arma de druida"] = {
225686,
},
["Recoge un múrloc"] = {
225687,
},
["Recuerdo múrloc relleno"] = {
225688,
},
["Chat de guadaña"] = {
225689,
},
["Campeona: Alta inquisidora Melenablanca"] = {
225692,
},
["Claws of Ursoc Chat"] = {
225694,
},
["Chat de Colmillos de Ashamane"] = {
225695,
225709,
},
["Chat de G'hanir"] = {
225697,
225714,
},
["Campeón: Rottgut"] = {
225701,
},
["Contener demonio"] = {
225702,
},
["Campeón: Amal'thazad"] = {
225703,
},
["Rechazo del fondo de Dargrul"] = {
225704,
},
["Campeón: Darion Mograine"] = {
225705,
},
["Cosmetic - Imp Summon"] = {
225706,
},
["Chat de Garras de Ursoc"] = {
225707,
},
["Invoca a Asher"] = {
225708,
},
["Estado de espera de Eco del Tiempo - Ráfaga conflexiva"] = {
225711,
},
["Estado de espera del Eco del Tiempo - Singularidad abarcativa"] = {
225712,
},
["Dar refrigerio conjurado"] = {
225715,
},
["Encantamiento en llamas"] = {
225726,
253582,
253583,
253654,
253664,
},
["Activar al búho guardián"] = {
225728,
463466,
},
["Encantamiento de escarcha"] = {
225729,
409686,
},
["Encantamiento arcano"] = {
225730,
},
["Burbuja de Quejidos"] = {
225740,
},
["Eliminar la burbuja de Quejidos"] = {
225741,
},
["Conversación de portal de salida"] = {
225742,
},
["Portal de la legión Niskara"] = {
225745,
},
["Teletransporte a Lanza de guerra"] = {
225747,
},
["Teletransporte a Escudo de la tormenta"] = {
225748,
},
["Signo del hipopótamo"] = {
225749,
},
["Ansiedad por la batalla"] = {
225750,
225751,
},
["Signo de la liebre"] = {
225752,
},
["Signo del dragón"] = {
225753,
},
["Dalaran Portamorta"] = {
225754,
},
["Quejido pasivo"] = {
225755,
},
["Encontrar objetivo de Quejidos"] = {
225756,
},
["Quejidos marcado como objetivo"] = {
225757,
},
["Visuales de Ysera"] = {
225758,
},
["Teletransporte a salida de seguridad"] = {
225759,
226060,
274682,
275024,
},
["Salida del barril de Ebacuerno"] = {
225760,
},
["Meteoro de Nether"] = {
225764,
},
["Hipogrifo de pluma ley"] = {
225765,
},
["Matriz de defensa desbloqueada"] = {
225773,
225775,
},
["Deuda demoníaca"] = {
225776,
},
["Conversación Introducción de trabajador Ebacuerno"] = {
225779,
},
["Filo de hechizo"] = {
225780,
225781,
225784,
},
["Canal cosmético"] = {
225782,
231433,
1267034,
},
["Cosmetic Channel Visual"] = {
225783,
},
["Ataque de aliado 01"] = {
225785,
},
["Ataque de aliado 02"] = {
225786,
225789,
225791,
225793,
},
["Signo del guerrero"] = {
225787,
},
["Ataque de aliado 03"] = {
225792,
},
["Ebacuerno se va"] = {
225794,
},
["Mojo extra grueso"] = {
225798,
},
["Distorsión temporal mayor"] = {
225800,
},
["Magia sellada"] = {
225801,
225802,
225803,
},
["Pilares de la noche"] = {
225804,
225805,
225806,
225807,
},
["Zarzas de pesadilla"] = {
225808,
},
["Retroceso en el tiempo"] = {
225809,
},
["Agostador"] = {
225812,
225813,
256467,
270241,
},
["Catalizador de maná"] = {
225818,
},
["Crear cuenca de maná"] = {
225819,
},
["Lavado arcano"] = {
225820,
},
["Crear ducha arcana"] = {
225821,
},
["Brillante"] = {
225822,
},
["Desplegar globo de luz"] = {
225824,
},
["Invocar a Anomalía astral"] = {
225825,
},
["Cervato disperso"] = {
225827,
253715,
},
["Abriendo polvera"] = {
225828,
},
["Invocar infernal colosal"] = {
225830,
},
["Muñeco infernal colosal"] = {
225831,
},
["Fuego fatuo de resplandor nocturno"] = {
225832,
225836,
},
["Sueño lúcido"] = {
225835,
225838,
225839,
278513,
278958,
378935,
378959,
392221,
392223,
},
["Reflejo resplandeciente"] = {
225840,
},
["Donde Arthas mató a su padre"] = {
225841,
},
["Tornado de efectos de tormenta de maná"] = {
225842,
},
["Chisporroteo de efectos de tormenta de maná"] = {
225844,
},
["Destino elegido"] = {
225845,
225846,
},
["Envía o recomienza el evento"] = {
225849,
},
["Choque contra el suelo de Illidan"] = {
225850,
},
["Repelente de fuerza"] = {
225851,
},
["Zarzas venenosas"] = {
225856,
225858,
},
["Torrente de agua"] = {
225859,
},
["Presiona la facultad activa para obstruir"] = {
225860,
225862,
225863,
225864,
225865,
225866,
225867,
225868,
225869,
225870,
225872,
225873,
225874,
225875,
225876,
225877,
225878,
225879,
225880,
225881,
225882,
225883,
225884,
225885,
225886,
225887,
225888,
225889,
225890,
225891,
225892,
225893,
225894,
},
["Prospección en masa de piedra ley"] = {
225902,
},
["Prospección en masa de laja vil"] = {
225904,
},
["Veneno del alma"] = {
225908,
225909,
},
["Ruptura interna"] = {
225917,
},
["Evento de llegada"] = {
225918,
},
["Teletransporte: Altar de Kron"] = {
225920,
},
["Cosmetic - Chef's Hat visual for Hozen"] = {
225922,
},
["_JKL - Global Player Test"] = {
225924,
},
["Arru - Nivel 3"] = {
225930,
},
["Peloferoz - Nivel 3"] = {
225931,
},
["Crawshuk el Hambriento - Nivel 3"] = {
225932,
},
["Infusión espiritual"] = {
225934,
},
["Sekhan - Nivel 3"] = {
225935,
},
["Letargo - Nivel 3"] = {
225936,
},
["Cosmético iris"] = {
225937,
},
["Vetecuerno majestuoso - Nivel 3"] = {
225941,
},
["Teletransporte al Sueño Esmeralda"] = {
225949,
},
["Cosmetic - Secret Weapon Channeling"] = {
225950,
},
["Cosmetic Spirit Font Look"] = {
225952,
},
["Esencia absorbida"] = {
225953,
},
["Teletransporte de Xavius al Sueño Esmeralda"] = {
225954,
},
["Tracking Quest - W2 - Dalaran - Talked to Khadgar"] = {
225957,
},
["Abandonar - Completar misión"] = {
225959,
226345,
232282,
},
["Lanzamiento de IA - Libro mágico del reposo de Vargoth"] = {
225961,
},
["Salto sanguinario"] = {
225962,
225963,
},
["Llegada a la Forja de Odyn"] = {
225964,
},
["Conejito de invocación de Quejidos"] = {
225965,
},
["7.0 - Class Hall - All - Armaments - Hunter"] = {
225966,
},
["7.0 - Class Hall - All - Armaments - Death Knight"] = {
225967,
},
["7.0 - Class Hall - All - Armaments - Demon Hunter"] = {
225968,
},
["7.0 - Class Hall - All - Armaments - Druid"] = {
225969,
},
["7.0 - Class Hall - All - Armaments - Mage"] = {
225970,
},
["7.0 - Class Hall - All - Armaments - Monk"] = {
225971,
},
["7.0 - Class Hall - All - Armaments - Paladin"] = {
225972,
},
["7.0 - Class Hall - All - Armaments - Priest"] = {
225974,
},
["7.0 - Class Hall - All - Armaments - Rogue"] = {
225975,
},
["7.0 - Class Hall - All - Armaments - Shaman"] = {
225977,
},
["7.0 - Class Hall - All - Armaments - Warlock"] = {
225978,
},
["7.0 - Class Hall - All - Armaments - Warrior"] = {
225979,
},
["7.0 - Class Hall - All - Seal of Fate - Death Knight"] = {
225980,
},
["7.0 - Class Hall - All - Seal of Fate - Demon Hunter"] = {
225981,
},
["7.0 - Class Hall - All - Seal of Fate - Druid"] = {
225982,
},
["7.0 - Class Hall - All - Seal of Fate - Hunter"] = {
225983,
},
["7.0 - Class Hall - All - Seal of Fate - Mage"] = {
225984,
},
["7.0 - Class Hall - All - Seal of Fate - Monk"] = {
225985,
},
["7.0 - Class Hall - All - Seal of Fate - Paladin"] = {
225986,
},
["7.0 - Class Hall - All - Seal of Fate - Priest"] = {
225987,
},
["Códice de la mente tranquila"] = {
226234,
226241,
226248,
227239,
227240,
},
["7.0 - Class Hall - All - Seal of Fate - Rogue"] = {
225988,
},
["7.0 - Class Hall - All - Seal of Fate - Shaman"] = {
225989,
},
["7.0 - Class Hall - All - Seal of Fate - Warlock"] = {
225990,
},
["7.0 - Class Hall - All - Seal of Fate - Warrior"] = {
225991,
},
["Saliendo de la entrada"] = {
225993,
},
["Eliminado del Círculo"] = {
225994,
},
["Cría celestial pasiva 2"] = {
225996,
},
["Evacuar"] = {
226000,
278684,
278753,
279114,
279116,
290514,
290515,
434244,
434245,
},
["Eliminación de cría celestial pasiva 2"] = {
226001,
},
["Testeo de energizar"] = {
226004,
},
["Cosmetic Ley Ward Visual"] = {
226007,
},
["Salida del Templo del Dragón de Jade"] = {
226008,
},
["Conversación de introducción de Elerethe"] = {
226009,
},
["Fangoterror - Nivel 3"] = {
226010,
},
["Sombra Oscura - Nivel 3"] = {
226011,
},
["Seersei - Nivel 3"] = {
226012,
},
["Bahagar - Nivel 3"] = {
226013,
},
["Regreso del arcano"] = {
226016,
},
["Transformación inicial de druida"] = {
226017,
},
["Escudo del mago"] = {
226023,
226024,
},
["Forma druida"] = {
226025,
},
["Defensa arcana"] = {
226033,
},
["Aura de fuego sagrada - Cosmético"] = {
226035,
},
["Mensaje enojado"] = {
226040,
},
["Ver misión de invisibilidad 1"] = {
226041,
},
["Voz del trueno - abandonar teletransporte"] = {
226042,
},
["Voz del trueno - abandonar"] = {
226043,
},
["Simetría Shivarra"] = {
226045,
226318,
},
["Transformación de druida"] = {
226046,
},
["Mensaje feliz"] = {
226047,
},
["Mensaje pensativo"] = {
226048,
},
["Martillo en las profundidades - abandonar"] = {
226049,
},
["Martillo en las profundidades - abandonar teletransporte"] = {
226050,
},
["Comprobación de placa ardiente del Rompemundos"] = {
226053,
},
["Calavera del ejecutado"] = {
226054,
},
["Rugir"] = {
226056,
286318,
454610,
454611,
454612,
466500,
470778,
1311659,
},
["Radio de interacción de anulación - 15 m"] = {
226058,
},
["Guardianes: conversación de cierre (Humanoide)"] = {
226059,
},
["Colisión arqueada"] = {
226061,
226066,
},
["Ayudando a los elementos"] = {
226064,
},
["Puerto de transporte de Joel"] = {
226065,
},
["Llamado estridente"] = {
226070,
226079,
},
["Expulsión de zarzal"] = {
226074,
},
["Pesadillas lúcidas"] = {
226075,
},
["Tierra teñida de sombras"] = {
226081,
},
["Tierra teñida de llamas"] = {
226082,
},
["Permitir aura de Embate en el suelo"] = {
226086,
},
["Electrosacudida XLC"] = {
226087,
},
["Colocar carga de seforio - Horda"] = {
226090,
},
["Interactuar con Arluin"] = {
226092,
},
["Colocar carga de seforio - Alianza"] = {
226094,
},
["Forjar dientes de sable"] = {
226095,
},
["Forjar hipogrifo"] = {
226097,
},
["Trampa de la Celadora"] = {
226098,
226099,
},
["Armas heroicas: Paladín"] = {
226101,
},
["Saeta nocturna"] = {
226102,
431303,
463455,
},
["Guantes de escamas livianas"] = {
226105,
},
["Brazales de escamas livianas"] = {
226106,
},
["Cinturón de escamas livianas"] = {
226107,
},
["Chaleco de escamas livianas"] = {
226108,
},
["Botas de escamas livianas"] = {
226109,
},
["Botines chamánicos"] = {
226110,
},
["Pantalones de escamas livianas"] = {
226111,
},
["Camisote de anillas"] = {
226112,
},
["Botas de malla"] = {
226113,
},
["Peto de escamas crepitantes"] = {
226114,
},
["Leotardos de malla azules"] = {
226115,
},
["Brazales de anillas"] = {
226116,
},
["Leotardos de malla"] = {
226117,
},
["Guanteletes de anillas"] = {
226118,
},
["Cinturón de malla"] = {
226119,
},
["Hombreras de escamaduende"] = {
226120,
},
["Espaldares de anillas"] = {
226121,
},
["Mandiletes elementales"] = {
226122,
},
["Guanteletes de escamas pesadas"] = {
226123,
},
["Brazaletes de escamas pesadas"] = {
226124,
},
["Pantalones de escamaduende"] = {
226125,
},
["Pantalones de escamas pesadas"] = {
226126,
},
["Cincho de escamaduende"] = {
226127,
},
["Camisa de escamas pesadas"] = {
226128,
},
["Espaldares de escamas pesadas"] = {
226129,
},
["Justillo de escamaduende"] = {
226130,
},
["Guantes de escamaduende"] = {
226131,
},
["Cinturón de escamas pesadas"] = {
226132,
},
["Brazaletes de escamaduende"] = {
226133,
},
["Botas de escamas pesadas"] = {
226134,
},
["Capucha de escamas pesadas"] = {
226135,
},
["Diadema de escamaduende"] = {
226136,
},
["Botas de escamaduende"] = {
226137,
},
["Dar la piedra demoníaca a Jugador"] = {
226138,
},
["Reforjar familiar"] = {
226140,
},
["Conversación: entrena a la tropa A"] = {
226143,
},
["Refugio infusión de ley"] = {
226147,
},
["Electrosacudida XLH"] = {
226148,
},
["Electrosacudida XLR"] = {
226149,
},
["Electrosacudida XLA"] = {
226151,
},
["Marca infusión de ley"] = {
226152,
},
["Mejora 2.0 [Cazador|Bestia] - Pacificar mascota"] = {
226154,
},
["Mejora 2.0 [Especial de infantería] - Forzar abandono de combate"] = {
226155,
},
["Marca del Espíritu lunar"] = {
226156,
226157,
226158,
},
["Reparación máxima"] = {
226159,
229877,
},
["Llegada a Meredil"] = {
226160,
226161,
},
["La vasija perdida: Abandonar"] = {
226162,
},
["Refugio infusión espiritual"] = {
226163,
},
["Marca infusión espiritual"] = {
226164,
},
["Estática"] = {
226165,
253866,
264785,
},
["Todos los misiles"] = {
226166,
226167,
226168,
},
["Engendro Omegaplugg"] = {
226171,
},
["Kill Credit: Lord Maxwell Tyrosus"] = {
226173,
},
["Vial de masa verde"] = {
226175,
},
["Forceitem Owlcat Feather"] = {
226176,
},
["Torrente liberado"] = {
226177,
226181,
226195,
226196,
},
["Rodar activador"] = {
226179,
226418,
},
["Energizar a Xavius Fase 1"] = {
226184,
},
["Energizar a Xavius Fase 3"] = {
226185,
},
["Cosmetic Naga Weapon Rack Form"] = {
226188,
},
["Gesta final de El Arco: entrar a Shal'Aran"] = {
226189,
},
["7.0 Paladin Order Hall Cosmetic - See World Quest Nuke Templar"] = {
226190,
},
["Energizar a Xavius Inicio"] = {
226192,
},
["Energizar a Xavius Fase 2"] = {
226193,
},
["Galerías retorcidas"] = {
226194,
},
["Invoca a la cabeza de Khadgar"] = {
226201,
226202,
},
["Cosmetic - Large Arcane Explosion"] = {
226204,
},
["Reconstitución arcana"] = {
226206,
},
["Miasma oscura"] = {
226207,
335699,
335711,
337180,
1246231,
},
["Aliado de combate - Cancelar"] = {
226208,
},
["Arrasar o cancelar aura"] = {
226213,
},
["Manifestación"] = {
226218,
286529,
288688,
323871,
355701,
355845,
355906,
429043,
450875,
1257647,
1259816,
1264221,
1286140,
1286141,
1286219,
1286642,
},
["Forceitem First Book"] = {
226223,
},
["Forceitem Reward Book"] = {
226224,
},
["Resonancia volátil"] = {
226229,
1228446,
1228453,
},
["Esperanza de desmayo"] = {
226231,
},
["Stefan Barbagélida - Rechazar"] = {
226235,
},
["Vacío marchito"] = {
226246,
},
["Rechaza a Stefan Barbagélida"] = {
226247,
},
["Cuerno del Cielo"] = {
226252,
226255,
226260,
226268,
},
["Cancelar aura de plumanívea"] = {
226253,
},
["Tracking Quest - W2 - Dalaran - Talked to Brann"] = {
226254,
},
["Efecto de columna del Portal a Suramar (Cobertizo para botes)"] = {
226261,
},
["Caja celeste de Xe'ra"] = {
226265,
},
["Mensaje final: Haz sagrado"] = {
226266,
},
["Removedor de desastres poderoso"] = {
226267,
226270,
},
["Códice de comando: Cadenas"] = {
226272,
},
["Liberar sable de maná vínculo vil"] = {
226280,
226289,
},
["Lanzamiento de IA - Portal vil"] = {
226282,
},
["1,000,000 Daño de asedio"] = {
226283,
},
["Teletransporte de la Horda"] = {
226286,
},
["7.0 Demon Hunter Order Hall Cosmetic - See World Quest Nuke Core"] = {
226288,
},
["Notas de investigación perdidas"] = {
226297,
},
["Puntero de alma en pena"] = {
226299,
},
["Sable de maná aliado"] = {
226306,
},
["Corrupción de piedra ley"] = {
226307,
},
["Mascota venado"] = {
226308,
},
["Módulo potenciado"] = {
226310,
226461,
},
["Forma de espíritu de águila"] = {
226319,
},
["Llama de alma de fortificación"] = {
226322,
226323,
},
["Llama de alma de prontitud"] = {
226325,
226333,
},
["Llama de alma de perspicacia"] = {
226326,
226334,
},
["Llama de alma de rejuvenecimiento"] = {
226327,
226335,
},
["Llama de alma de castigo"] = {
226329,
226336,
},
["Beneficio del cazador de demonios 6"] = {
226330,
},
["Implementación del cazador de demonios 6"] = {
226337,
},
["Implementación del cazador de demonios 7"] = {
226338,
},
["Beneficio del cazador de demonios 7"] = {
226341,
},
["Abrecaminos de las Islas Quebradas"] = {
226342,
233368,
329288,
},
["Cosmetic Nightborne Goober Visual"] = {
226343,
},
["Destrozapiedras"] = {
226347,
394795,
},
["Dusty Boot Credit"] = {
226348,
},
["Muerte del venado"] = {
226356,
},
["Escape the Menagerie Credit"] = {
226358,
},
["7.0 Paladin Order Hall Cosmetic - See World Quest Nuke - Shipment State"] = {
226360,
},
["Tracking Quest - W2 - Dalaran - Jaina Leaves"] = {
226363,
},
["Usando la guja"] = {
226365,
},
["Gujas grabadas con vileza"] = {
226367,
226454,
},
["Sujetando las lágrimas de Elune"] = {
226373,
},
["A la Gran oscuridad del más allá"] = {
226374,
226375,
},
["Mascota mecánica"] = {
226391,
},
["Hidra mascota"] = {
226395,
},
["Rylak mascota"] = {
226397,
},
["Bestia del río mascota"] = {
226398,
},
["Cuernoatroz mascota"] = {
226399,
},
["Uñagrieta mascota"] = {
226400,
},
["Caja celeste escena de Dalaran - Legión"] = {
226402,
},
["Caja celeste escena de Dalaran - Despejar"] = {
226403,
},
["Flagelo brasal"] = {
226406,
315740,
},
["Maldición de la noche"] = {
226407,
},
["Fuego nocturno"] = {
226408,
231436,
357451,
357454,
422535,
422536,
},
["Cancelar miga del sacerdote"] = {
226410,
226413,
},
["Invocar víctima"] = {
226411,
},
["Conversación frente a la puerta de la bóveda de Cuerno de Ébano"] = {
226416,
},
["Portal de pirofrío preparado"] = {
226417,
},
["Detección de ubicación de cofre del tesoro"] = {
226419,
},
["Tierra de magma"] = {
226425,
226426,
226427,
289513,
289514,
358464,
358465,
369117,
369118,
},
["Malevolencia de fuego fatuo corrupto"] = {
226446,
},
["Lanzamiento de IA - Cristal de pesadilla"] = {
226449,
},
["Dominando"] = {
226450,
326260,
326267,
345180,
345181,
359710,
360697,
373493,
},
["Cosmetic Nightborne Goober Visual (Closed)"] = {
226453,
},
["Tallado ley"] = {
226455,
},
["Lanzamiento de IA - Agua inferno"] = {
226456,
},
["Traumatizador arcano"] = {
226458,
226460,
},
["Agua inferno"] = {
226469,
226478,
},
["Icor sanguino"] = {
226489,
226510,
226512,
340299,
340324,
342073,
},
["Guja grabada con vileza 2"] = {
226501,
},
["Reproducir escena en el cliente del juego: Broxigar se destroza la cara"] = {
226502,
},
["Protección oculta: abandonar"] = {
226507,
},
["Teletransportar comida"] = {
226508,
},
["Enemigos del aire: abandonar"] = {
226509,
},
["Anochecer"] = {
226511,
236556,
259349,
267169,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 01"] = {
226523,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 02"] = {
226524,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 03"] = {
226525,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 04"] = {
226526,
},
["¡LADRÓN!"] = {
226527,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 01"] = {
226533,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 02"] = {
226535,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 03"] = {
226536,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 04"] = {
226538,
},
["Visual de comida"] = {
226540,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 01"] = {
226550,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 02"] = {
226552,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 03"] = {
226553,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 05"] = {
226555,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 02"] = {
226557,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 03"] = {
226558,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 04"] = {
226560,
},
["Transformación de carne"] = {
226562,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 01"] = {
226564,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 01"] = {
226565,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 02"] = {
226566,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 03"] = {
226567,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 04"] = {
226568,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 05"] = {
226569,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 01"] = {
226570,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 02"] = {
226571,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 03"] = {
226572,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 01"] = {
226573,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 02"] = {
226574,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 03"] = {
226575,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 04"] = {
226576,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 01"] = {
226577,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 02"] = {
226578,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 03"] = {
226579,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 04"] = {
226580,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 05"] = {
226581,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 01"] = {
226582,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 02"] = {
226583,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 03"] = {
226584,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 04"] = {
226585,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 05"] = {
226586,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 01"] = {
226587,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 02"] = {
226588,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 03"] = {
226589,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 04"] = {
226590,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 05"] = {
226591,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 06"] = {
226592,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 07"] = {
226593,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 08"] = {
226594,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 01"] = {
226595,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 02"] = {
226599,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 03"] = {
226600,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 04"] = {
226603,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 01"] = {
226605,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 02"] = {
226607,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 03"] = {
226608,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 01"] = {
226610,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 02"] = {
226611,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 03"] = {
226613,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 04"] = {
226615,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 01"] = {
226618,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 02"] = {
226619,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 03"] = {
226621,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 04"] = {
226622,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 05"] = {
226624,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 05"] = {
226625,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 02"] = {
226626,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 03"] = {
226627,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 04"] = {
226629,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 01"] = {
226636,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 01"] = {
226637,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 02"] = {
226638,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 03"] = {
226639,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 01"] = {
226640,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 02"] = {
226641,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 03"] = {
226642,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 04"] = {
226643,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 01"] = {
226644,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 02"] = {
226645,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 03"] = {
226646,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 04"] = {
226647,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 05"] = {
226648,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 01"] = {
226649,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 02"] = {
226652,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 03"] = {
226653,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 04"] = {
226654,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 05"] = {
226655,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 01"] = {
226656,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 02"] = {
226657,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 03"] = {
226658,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 04"] = {
226659,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 05"] = {
226660,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 06"] = {
226661,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 07"] = {
226662,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 08"] = {
226663,
},
["Vileza concentrada"] = {
226668,
},
["Kill Credit: Prophet Velen"] = {
226669,
},
["Transformación de sirviente"] = {
226677,
},
["Teleport Self - Visual Only"] = {
226678,
},
["Arremetida debilitadora"] = {
226679,
311019,
},
["Dedos viles"] = {
226680,
},
["Bola de sabiduría maravillosa"] = {
226682,
},
["Consumiendo noche"] = {
226687,
262809,
},
["Marca de alerta máxima por demonio"] = {
226697,
},
["En una misión"] = {
226701,
},
["Ver objetivo corto A"] = {
226702,
},
["Ver objetivo corto B"] = {
226703,
},
["Ver objetivo corto C"] = {
226704,
},
["Ver interruptor corto"] = {
226705,
},
["Ver objetivo alto A"] = {
226706,
},
["Ver objetivo alto B"] = {
226707,
},
["Ver objetivo alto C"] = {
226708,
},
["Ver interruptor alto"] = {
226709,
},
["Habla con Sylvannas"] = {
226711,
},
["Invocar a Broxigar el Rojo"] = {
226712,
226714,
},
["Detonación corrupta"] = {
226713,
},
["Marca de tope"] = {
226715,
},
["General Trigger 1 to Self"] = {
226721,
},
["Respuesta de Khadglobe"] = {
226723,
},
["Ira de Ettin"] = {
226737,
},
["Bengala de pedida de ayuda"] = {
226748,
},
["Kill Credit: Plan Made"] = {
226758,
},
["Sangre nueva: abandonar"] = {
226762,
},
["Estabilizar portal"] = {
226764,
234818,
235023,
352411,
},
["Golpe con empuñadura"] = {
226770,
},
["Genérico - Desvanecimiento en 2 s"] = {
226777,
},
["Cosmetic Knockback"] = {
226781,
1228475,
},
["Recorrido en escalera"] = {
226789,
},
["Rompedor de alas"] = {
226794,
226796,
233229,
},
["Despawn Greathoof"] = {
226800,
},
["Regresado de la Gran oscuridad del más allá"] = {
226811,
},
["El Hundimiento"] = {
226812,
},
["Cervato rescatado"] = {
226813,
},
["Escudo de Reinhardt"] = {
226825,
},
["Bilis de vermis"] = {
226837,
},
["Lanzador de setas explosivas magnetizadas"] = {
226841,
},
["Conversación - Introducción de Mograine"] = {
226844,
},
["Sangre de nuestro enemigo: abandonar"] = {
226849,
},
["Cuando hay disposición, hay solución: abandonar"] = {
226850,
},
["Siguiendo sus huellas: abandonar"] = {
226851,
},
["Revelación del Señor del foso completada"] = {
226853,
},
["Revelación del Señor del foso"] = {
226854,
228117,
},
["Suministro de línea ley de Shal'Aran"] = {
226856,
},
["Entendido de arcavino"] = {
226857,
},
["Kill Credit: Dreadlord"] = {
226858,
},
["Kill Credit: Pit Lord"] = {
226859,
},
["Conversación de Thrall y demonio"] = {
226861,
},
["Amplificación arcana"] = {
226862,
},
["Forzar al jugador a iniciar una conversación"] = {
226864,
},
["Toque de Arcan'dor"] = {
226865,
},
["Haz de maná"] = {
226868,
},
["Frasco de maná de Durant"] = {
226869,
},
["Cancelar transformación de dragón"] = {
226871,
},
["Estallido carbonizado"] = {
226874,
},
["Llamado de Xe'ra"] = {
226875,
226878,
},
["Plucky"] = {
226876,
},
["Harpoon Kill Credit"] = {
226883,
},
["Ceras de Thrall"] = {
226886,
},
["Forzar al jugador a iniciar Encerado de Thrall"] = {
226887,
},
["TEMP"] = {
226891,
226892,
226893,
226894,
226895,
226896,
226897,
226898,
226899,
},
["Bugfix"] = {
226904,
},
["Kill Credit: Campfire"] = {
226913,
},
["Forceitem Dalaran Hearhstone"] = {
226914,
},
["Kill Credit: Sword"] = {
226915,
},
["Kill Credit: Statue"] = {
226916,
},
["Erunak y Adelee hablan sobre el cetro"] = {
226917,
},
["Meryl enferma"] = {
226918,
},
["Aliado de combate - Cancelar beneficios de bonificaciones pasivas"] = {
226919,
},
["Chispazo de energía"] = {
226931,
},
["Conversación: Khadgar - Demora"] = {
226933,
},
["Vomitar icor"] = {
226936,
271498,
304799,
304800,
304804,
304806,
317500,
},
["Camino de la zanja"] = {
226938,
},
["Búsqueda de maná ancestral"] = {
226941,
226945,
226946,
},
["Detonar 2.0"] = {
226949,
},
["Cosmetic - Drink Mug"] = {
226952,
},
["Expulsión de parásitos"] = {
226955,
1242850,
1242864,
1242865,
1254199,
1265015,
1265016,
1275554,
1275555,
1275556,
1275557,
1275558,
1283297,
1283298,
},
["Llamar a Xe'ra"] = {
226956,
226962,
226964,
226968,
226973,
228309,
},
["Recuerdo antiguo"] = {
226957,
226961,
226965,
226969,
226972,
},
["Visiones del Titán oscuro"] = {
226975,
226979,
226980,
226982,
226988,
227002,
227004,
227007,
227008,
227014,
227015,
227016,
227018,
227019,
227020,
227021,
227024,
227025,
227031,
227032,
},
["Destruir portal de demonios"] = {
226984,
},
["Objeto - Proc Agilidad"] = {
226990,
},
["Ferocidad demoníaca"] = {
226991,
},
["Mejora 2.0 [Druida|Equilibrio] - Esperar por Fuego lunar"] = {
227003,
},
["Mejora 2.0 [Druida|Equilibrio] - Esperar por Poder astral de cólera solar"] = {
227012,
},
["Chispa ley"] = {
227023,
231941,
},
["Patada furiosa"] = {
227033,
},
["Neutralizar energías anómalas"] = {
227039,
},
["Tomo de la mente tranquila"] = {
227041,
227043,
},
["Ataque automático de Illidan"] = {
227044,
},
["Tormenta infernal"] = {
227047,
},
["Reparar portal"] = {
227048,
227050,
},
["Portal de Suramar"] = {
227049,
},
["Murky legionario"] = {
227051,
},
["Capitán caballero Murky"] = {
227052,
},
["Emoción de fracaso del jugador"] = {
227053,
},
["Fuente de poder"] = {
227054,
227055,
},
["Maquinaciones viles: Vórtice de almas"] = {
227056,
},
["Dejar para la cola de la Costa Quebrada"] = {
227058,
},
["Invocar acólito de la Guardia lunar"] = {
227059,
227060,
227062,
227063,
227064,
227066,
227604,
227605,
227606,
227607,
},
["IGC Sarg spell test"] = {
227065,
},
["Dominación vil"] = {
227072,
333889,
474380,
},
["Esencia de lo arcano"] = {
227077,
227387,
227608,
227609,
227705,
},
["Caída lunar"] = {
227082,
227083,
415188,
415190,
},
["Bomba de hechizo cargada"] = {
227088,
227092,
},
["Comprobador de maná"] = {
227090,
},
["Colmillo de nieve"] = {
227093,
},
["Fijación de Maligno de las Sombras"] = {
227101,
},
["Tempestira"] = {
227102,
227104,
},
["Activate [DNT]"] = {
227105,
},
["Visual de eco arcano débil"] = {
227109,
},
["Visual de eco arcano intermitente"] = {
227110,
},
["Visual de eco arcano palpitante"] = {
227111,
},
["Botín de Huevo del Conejito del Jardín Noble"] = {
227112,
},
["7.0 Raid World Boss Bonus Roll"] = {
227117,
227118,
227119,
227120,
227121,
227122,
227123,
227124,
227125,
227126,
227127,
},
["7.0 Raid World Boss - Bonus Roll Prompt"] = {
227128,
227129,
227130,
227131,
227132,
227133,
227134,
227135,
227136,
227137,
227138,
},
["Arcano potenciado +4"] = {
227144,
},
["Arcano potenciado +12"] = {
227145,
},
["Arcano potenciado +30"] = {
227146,
228207,
},
["Área protegida"] = {
227147,
},
["Centella-l"] = {
227149,
},
["Prueba de activador periódico"] = {
227152,
227163,
227552,
},
["Desvío enfocado"] = {
227153,
},
["Furia del cosmos"] = {
227154,
227232,
},
["Arcano potenciado +16"] = {
227159,
},
["Halcón de guerra"] = {
227160,
227231,
},
["Vacío en cambio de fase"] = {
227162,
},
["Arcano potenciado +8"] = {
227165,
},
["[DNT] Cosmetic - Heart State - Love Canoe"] = {
227166,
},
["Invocar a Alodi"] = {
227167,
},
["Mejorar 2.0 [Chamán|Mej] - Combate avanzado B - Vigía"] = {
227175,
},
["Mejorar 2.0 [Druida|Equilibrio] - Combate avanzado B - Vigía"] = {
227176,
},
["Oscuridad amplificada"] = {
227178,
},
["Ryan's Test Aura"] = {
227182,
},
["[UNUSED]The Right Weapon for the Job: In Oceanus Cove Cave Micro"] = {
227204,
},
["Fase 04 completada"] = {
227205,
},
["2.º portal abierto"] = {
227210,
},
["Usar la furia del cosmos"] = {
227211,
},
["Semana de los Niños - Conversión de Magni"] = {
227222,
},
["Invisibilidad del Fuerte Grommash"] = {
227223,
},
["Semana de los Niños - Conversión de Sylvanas"] = {
227224,
},
["Rugido corrupto"] = {
227233,
227234,
227235,
},
["Rompedor de asedio"] = {
227237,
227328,
280772,
280773,
},
["Teletransporte al piso de arriba"] = {
227244,
227245,
},
["Teletransporte al piso de abajo"] = {
227246,
227247,
},
["Aura de oscuridad de Segacedi"] = {
227248,
},
["Crear campo de oscuridad de Segacedi"] = {
227249,
},
["Montura rápida"] = {
227252,
},
["Activador de área de Veraguardia"] = {
227258,
364956,
},
["Comandante marchito"] = {
227261,
},
["Invocar energía volátil"] = {
227267,
234416,
},
["Pasiva de energía volátil"] = {
227268,
},
["Abandonar misión - Prelanzamiento de Karazhan"] = {
227271,
},
["Radio de interacción de anulación - 4 m"] = {
227273,
},
["Derrame de perfume atrayente concentrado - Test visual"] = {
227275,
},
["Varita Gwindle cosmética"] = {
227276,
},
["Descarga de poder"] = {
227278,
227279,
227285,
227289,
227465,
306317,
308959,
308961,
309415,
319682,
327940,
331526,
345389,
345626,
345896,
},
["Invocar Orbe de la noche"] = {
227282,
227283,
},
["Cáscara escurridiza"] = {
227292,
},
["Unirse al poder"] = {
227297,
230210,
230212,
230225,
},
["Erupción arcanética"] = {
227300,
},
["Misiones de mundo"] = {
227303,
273743,
273746,
304905,
304906,
338946,
344241,
},
["Energía ley"] = {
227305,
},
["DNT - Pista de baile de Rudaux"] = {
227309,
},
["Avances de Cresta Cuervo"] = {
227311,
},
["Energía interrumpida"] = {
227312,
},
["Punzada venenosa"] = {
227319,
227325,
228065,
},
["Invocar a Mackay Barbafuego"] = {
227324,
},
["Gula"] = {
227327,
227330,
264004,
349627,
},
["Silbato del maestro de vuelo"] = {
227334,
227343,
248906,
253937,
272863,
299200,
299319,
},
["Cosmetic Quest Highlight [INTERNAL ONLY]"] = {
227335,
},
["Sin jinete"] = {
227338,
},
["Mezair"] = {
227339,
227693,
254644,
},
["Saeta destellante"] = {
227341,
},
["Invocar a Thalanor"] = {
227342,
},
["Ola nebulosa"] = {
227344,
},
["Magia magnífica"] = {
227346,
227347,
227538,
227776,
232235,
},
["IGC dissolve test"] = {
227352,
},
["[DNT] Perma Stunned Till Death"] = {
227355,
},
["Capturar el portal: abandonar"] = {
227357,
},
["Explosión de maná"] = {
227364,
},
["Carga espectral"] = {
227365,
227367,
227587,
227645,
288959,
288960,
306818,
306822,
306823,
329753,
329757,
},
["Mod Scale +10% [DNT]"] = {
227369,
},
["Aura de vínculos de encuentro (Sala Tábida)"] = {
227371,
},
["La aflicción de la madre"] = {
227372,
},
["Misión de lanzamiento: rastros de Suramar"] = {
227373,
},
["Emoción"] = {
227374,
465298,
},
["Primera mano"] = {
227388,
233428,
},
["Letal a bordo"] = {
227389,
227390,
},
["La moneda"] = {
227392,
227395,
},
["La mejor carta"] = {
227393,
227396,
},
["Mano completa"] = {
227394,
227397,
},
["Desafiar a la gravedad"] = {
227405,
227406,
227444,
227447,
},
["Controlador de energía de Odyn - sagrado"] = {
227407,
},
["Nuevo crecimiento"] = {
227408,
227409,
},
["Radiancia maravillosa"] = {
227410,
227416,
},
["Controlador de energía de Odyn - trueno"] = {
227411,
},
["Poción de amor n.° 13"] = {
227412,
},
["Vendaval de llamas gallardas"] = {
227449,
227452,
227453,
227467,
227471,
},
["Alas asistentes desgarradas"] = {
227450,
},
["Energizar devorador de maná"] = {
227451,
232066,
},
["Lanzar \"Cosas\""] = {
227461,
},
["Borde giratorio"] = {
227463,
227469,
227472,
227473,
},
["[DNT] Fire"] = {
227464,
413811,
466398,
1224510,
1224513,
1253629,
1253651,
1253653,
1253655,
1253659,
1253671,
1253681,
},
["Absorber maná suelto"] = {
227466,
},
["[DNT] Kill Credit - Prot Ritual Complete"] = {
227470,
},
["Desmontado"] = {
227474,
269318,
401278,
1295040,
},
["Conversación de introducción de Vandros"] = {
227476,
},
["Vendaval de llamas"] = {
227480,
230213,
230215,
230226,
231952,
231963,
231978,
},
["Vacío explosivo"] = {
227492,
269104,
314612,
},
["Sombrero de vela"] = {
227497,
},
["Atuendo de criada"] = {
227505,
},
["Esencia exterminadora"] = {
227507,
},
["Arrepentimiento masivo"] = {
227508,
},
["Cabezas múltiples"] = {
227512,
227642,
},
["Colmillos destellantes"] = {
227514,
256390,
256391,
269624,
269625,
269787,
270651,
},
["Emoción de jefe"] = {
227515,
228996,
246841,
313353,
314393,
330998,
401691,
},
["Mejora 2.0 - Misión de abandonar costa quebrada 3b"] = {
227516,
},
["Mejora 2.0 - Misiones de banderas de introducción 1 y 2 completas"] = {
227517,
},
["Vacío de energía"] = {
227523,
227524,
227528,
},
["Teleport from Lost Wisp [DNT]"] = {
227533,
},
["Dialogo de confirmación de especificación de adquisición"] = {
227534,
228033,
228034,
228035,
228036,
228037,
228038,
228039,
228040,
228041,
228042,
228043,
228044,
228045,
228046,
228047,
228081,
228082,
228083,
228084,
228085,
228087,
228089,
228090,
228091,
228092,
228093,
228094,
228095,
228096,
228097,
228098,
228099,
228100,
228101,
228103,
},
["[DNT] Kill Credit - Allaris Killed"] = {
227537,
},
["Flema ígnea"] = {
227539,
228758,
232777,
357619,
357634,
357640,
},
["Cubierta de mejora H"] = {
227540,
},
["Saeta sombría"] = {
227543,
},
["Escudo ablativo"] = {
227548,
271540,
271542,
271543,
271544,
},
["Guadaña vil"] = {
227550,
227551,
227554,
227557,
227571,
227574,
228163,
243518,
243521,
},
["Protección de aterramagos"] = {
227553,
},
["Furia de los viles"] = {
227556,
},
["Escrito de la mente clara"] = {
227561,
227563,
},
["Códice de la mente clara"] = {
227562,
227564,
227565,
227569,
},
["Esputo salado"] = {
227566,
228768,
232798,
357620,
357636,
357644,
},
["Barrido de pierna ardiente"] = {
227568,
},
["Descarga siniestra"] = {
227570,
228769,
232800,
357626,
357635,
357643,
461843,
461844,
},
["Aliento del guardián"] = {
227573,
227658,
227660,
227666,
227667,
227669,
227673,
228187,
232773,
232774,
232775,
232776,
232801,
232802,
232803,
232804,
232805,
232806,
232807,
232808,
232809,
232810,
232811,
},
["Advertir a los jugadores sobre la magnificencia mágica"] = {
227589,
},
["Cebo básico"] = {
227599,
},
["Intermedio"] = {
227601,
1273410,
},
["Sin límite"] = {
227613,
},
["Armas potenciadas"] = {
227616,
},
["La ópera sucia de Karazhan entra al combate."] = {
227619,
},
["Prueba de Odyn"] = {
227626,
228911,
},
["Misiles perforadores"] = {
227628,
227641,
227644,
},
["Explosión infalible"] = {
227629,
229644,
230989,
230990,
231277,
231278,
303878,
},
["Cubierta de oscuridad"] = {
227635,
357419,
},
["Golpe montado"] = {
227636,
272523,
},
["Torbellino de hierro"] = {
227637,
227643,
227646,
227651,
},
["Sello"] = {
227638,
227640,
259527,
},
["Vinculado a la luz"] = {
227656,
227822,
227829,
228900,
},
["_JKL - SQL Helper"] = {
227668,
},
["Vuelo arcano"] = {
227671,
},
["Alma de Illidan"] = {
227674,
227677,
231213,
231226,
231256,
231262,
231263,
231264,
},
["Jarod Dummy [DNT]"] = {
227708,
},
["Broxigar Dummy [DNT]"] = {
227710,
},
["Elementos combinados"] = {
227720,
227721,
227735,
},
["Piedra de adivinación de maná"] = {
227723,
},
["Cúmulo de maná ancestral resplandeciente"] = {
227729,
},
["Llamando al consejo"] = {
227740,
},
["Crédito de espía seguido"] = {
227748,
},
["Mod escama 0%"] = {
227770,
},
["Global - Reemplazar Levantarse con Alistarse1h (aparición)"] = {
227771,
},
["Global - Reemplazar Levantarse con Alistarse2h (aparición)"] = {
227772,
},
["Global - Reemplazar Levantar con Alistar Rifle (aparición)"] = {
227773,
},
["Global Reemplazar Levantar con Alistar Arco (aparición)"] = {
227774,
},
["Ritual del trueno"] = {
227777,
227780,
230222,
230224,
230228,
},
["Invierno incesante"] = {
227779,
227806,
228222,
228232,
228588,
},
["7.0 - Sala de la orden - Chamán - Árbol mecánico desbloqueado - Destruir creador de objetos"] = {
227784,
},
["Terreno sagrado"] = {
227789,
227793,
227848,
},
["Teletransportación nivel 2"] = {
227791,
227792,
},
["Escena de ejecución"] = {
227801,
227803,
},
["Tormenta de justicia"] = {
227802,
227807,
227808,
227959,
232250,
238021,
},
["Haz de Caballero de la Muerte"] = {
227814,
},
["Inmunidad de Lanza de luz"] = {
227815,
},
["Carga frontal"] = {
227816,
227833,
228344,
229480,
},
["Baluarte sagrado"] = {
227817,
253072,
432459,
432496,
432607,
432800,
},
["Credit"] = {
227818,
272147,
273379,
273749,
274833,
274854,
276246,
276247,
276661,
276662,
280775,
444453,
452266,
452290,
452920,
1225568,
1225815,
1233576,
1252419,
1252421,
1252423,
1252424,
},
["Marcar vieja bruja"] = {
227819,
},
["Venda bendita"] = {
227820,
228760,
259483,
259484,
},
["Montar escoba"] = {
227821,
},
["Guardarropa"] = {
227832,
227844,
227845,
227846,
227851,
},
["Ya tiene artefacto"] = {
227842,
227849,
262852,
},
["Conocimiento de artefacto"] = {
227850,
238562,
},
["Vulnerabilidad epoquérica"] = {
227856,
},
["Escena de transportación de Dalaran vista"] = {
227857,
},
["Legion Launch Day - Auto Teleport"] = {
227858,
227859,
228934,
228968,
228969,
},
["Reproducir escena de transportación de Dalaran"] = {
227861,
},
["7.1 Opera Naughty Intro Conversation"] = {
227864,
},
["Introducción de Odyn completada"] = {
227865,
},
["Estado de prelanzamiento de Khadgar"] = {
227866,
},
["Investigación de cocina - Macarela plateada"] = {
227867,
},
["Abanico de seis plumas"] = {
227868,
227869,
},
["Descarga de viento"] = {
227870,
410760,
},
["En un abrir y cerrar de ojos"] = {
227871,
319651,
},
["Purga espantosa"] = {
227872,
},
["Corceles caídos: abandonar"] = {
227873,
},
["Consecución profana: abandonar"] = {
227874,
},
["Misión de lanzamiento del parche de lanzamiento de Legion"] = {
227875,
281351,
},
["Vientos"] = {
227878,
},
["Trabajando con las Celadoras: abandonar"] = {
227879,
},
["Preparativos para la invasión: Abandonar"] = {
227880,
},
["Saltar hacia la batalla"] = {
227882,
228688,
},
["Saltar rugiendo"] = {
227883,
227894,
227902,
229350,
},
["Reversor"] = {
227884,
},
["Despertando la Luz: abandonar"] = {
227885,
},
["Susurro de toque de poder"] = {
227888,
},
["Lanzando a la IV:7 fuera del camino: abandonar"] = {
227890,
},
["¿Dónde se esconde Mathias?: abandonar"] = {
227893,
},
["Regreso a las Tierras de Fuego: abandonar"] = {
227895,
},
["Potenciando al alma: abandonar"] = {
227897,
},
["Vendaje de caldera"] = {
227898,
},
["El león caído"] = {
227899,
},
["Trampa fantasma"] = {
227900,
227908,
227909,
227960,
228685,
228691,
228692,
228693,
232685,
},
["Preparación para la guerra: abandonar"] = {
227901,
},
["Destino de la Horda"] = {
227911,
},
["El manantial de Freya: Abandonar"] = {
227916,
},
["Embate de poesía"] = {
227917,
},
["Vínculo estático"] = {
227919,
227928,
227932,
227935,
},
["Telón final"] = {
227925,
},
["Bajo el foco"] = {
227931,
312926,
},
["Despejar efectos temporales"] = {
227936,
},
["Saltar introducción de la Costa Quebrada"] = {
227951,
227952,
},
["Cuerno de Gjallar"] = {
227953,
228136,
},
["Tortuga de guerra arcadiana"] = {
227956,
},
["Cría de llamas ígnea"] = {
227964,
},
["Vale por un puñetazo"] = {
227965,
},
["Aliento de aguabilis"] = {
227967,
228851,
230216,
230229,
},
["Desaparecer energía volátil"] = {
227968,
},
["Invocar al sirviente mejorado de Khadgar 1"] = {
227969,
},
["Fango de aguabilis"] = {
227970,
227972,
},
["Invocar al sirviente mejorado de Khadgar 2"] = {
227971,
},
["Tormenta de libros"] = {
227978,
334686,
334716,
334720,
},
["Activador general 1 (AE)"] = {
227979,
},
["Reducción de aguabilis"] = {
227982,
},
["Fanático rabioso"] = {
227983,
},
["Armadura dentada"] = {
227985,
},
["Dragón de tormenta del Gladiador vindicativo"] = {
227986,
},
["¡Campanilla de la cena!"] = {
227987,
},
["Dragón de tormenta del Gladiador audaz"] = {
227988,
},
["Dragón de tormenta del Gladiador cruel"] = {
227989,
},
["Licuefacción de aguabilis"] = {
227990,
227992,
227993,
228984,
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
["Corrosión de aguabilis"] = {
227998,
},
["Monedas del cielo"] = {
227999,
228000,
228001,
228008,
228009,
},
["Invocar al sirviente mejorado de Khadgar 3"] = {
228002,
},
["El secreto de Sephuz"] = {
228005,
234867,
},
["Donativo de caridad"] = {
228010,
228017,
},
["Aerosol de sopa"] = {
228011,
},
["En quiebra a muerte"] = {
228014,
},
["Sobras"] = {
228015,
228019,
244819,
244820,
254895,
},
["Unión de valarjar"] = {
228016,
228018,
229469,
229529,
229530,
},
["Infusión de niebla"] = {
228021,
228627,
228854,
},
["Poder de Val'kyr"] = {
228022,
},
["Poder de Valarjar"] = {
228024,
},
["Ya tiene llave"] = {
228031,
},
["Guardián de la Reina olvidada"] = {
228048,
228049,
},
["Explosión manchada"] = {
228053,
},
["Orbe de Corrosión"] = {
228056,
228057,
228058,
228059,
228060,
228061,
228062,
228063,
230267,
232496,
},
["Aura: Entrada a la habitación de Hodir Thorim"] = {
228071,
},
["Aura: Salida de la habitación de Hodir Thorim"] = {
228072,
},
["Advertencia: Anarquía"] = {
228116,
1306585,
},
["[DNT] Suramar Nightborn At Attention"] = {
228118,
228119,
231655,
},
["Gesta continua de calentamiento"] = {
228122,
228123,
228124,
228126,
228129,
},
["Lanzador de niebla"] = {
228125,
231736,
231852,
232327,
},
["Preparación de calabozo"] = {
228128,
},
["Conversación de introducción inicial de jefe 2"] = {
228134,
},
["Favor del vacío"] = {
228138,
228139,
},
["Observando el cosmos"] = {
228140,
},
["Incensario gigante de Marfisi"] = {
228141,
},
["Tierra de nadie"] = {
228157,
},
["En el depósito"] = {
228158,
},
["En Riel siniestro"] = {
228159,
},
["Cae el martillo"] = {
228164,
},
["(DNT) Tyrande Talks to Elothir 1"] = {
228169,
},
["Teletransportar desde Destino incompleto"] = {
228170,
},
["Espera 3 para el cambio de fase"] = {
228172,
},
["Cosmético - Estado alfa 75%"] = {
228176,
},
["[DNT] Check for Shadow Artifact"] = {
228179,
},
["Warden Tower PvP Flag"] = {
228181,
},
["Kill Credit: Ancient Mana Node"] = {
228183,
},
["Tenebrosas"] = {
228186,
228188,
228189,
},
["Objetivo despejado IA"] = {
228191,
294330,
},
["Growing Egg Sac Cosmetic [DO NOT TRANSLATE]"] = {
228192,
},
["Llamado a la batalla"] = {
228194,
299745,
304224,
},
["Descontrolado"] = {
228201,
},
["Crear piedra de adivinación de maná"] = {
228203,
},
["Tablilla arcana de Falanaar"] = {
228211,
241228,
},
["Marcador de área de inicio de arena"] = {
228212,
},
["Polvareda severa"] = {
228213,
228215,
228221,
232165,
},
["Solucionando un acertijo"] = {
228214,
},
["Energía protegida"] = {
228217,
},
["Bloqueador de hechizos"] = {
228219,
},
["Luz preservadora"] = {
228223,
},
["Calor sensual"] = {
228225,
},
["7FX Nightborne Arcane Portal State"] = {
228230,
},
["Cebo de rastro"] = {
228237,
},
["Gemido aterrorizador"] = {
228239,
},
["Toque maldito"] = {
228241,
},
["Marca rúnica, limpieza"] = {
228242,
},
["Lengüetazo de escarcha"] = {
228246,
228247,
228248,
},
["Lengüetazo de sombras"] = {
228250,
228251,
228253,
},
["Parásito de almas"] = {
228254,
228255,
228974,
},
["Cosmético - Estado alfa 0 %"] = {
228258,
},
["Forma del Vacío"] = {
228260,
253253,
259404,
277605,
296549,
318538,
427168,
435080,
1228072,
1235796,
1241877,
1244537,
},
["Rehgar Intro [DNT]"] = {
228263,
},
["Expulsión de alma"] = {
228267,
1253909,
1279514,
1279517,
},
["Cosmético de Mae Stance"] = {
228268,
},
["Recolección de muestras"] = {
228271,
401397,
},
["Grilletes de servidumbre"] = {
228277,
},
["Huevo personal"] = {
228290,
},
["Rajadura abisal"] = {
228293,
},
["Fase 1 - Tronaforjado periódico"] = {
228296,
},
["Fase 1 - Extraer poder periódico"] = {
228297,
},
["Vacío purificador"] = {
228299,
},
["Alivio abisal"] = {
228304,
1258347,
},
["Desgarro implacable"] = {
228305,
},
["Aprender Abrecaminos de las Islas Quebradas"] = {
228311,
233367,
},
["Lluvia del vacío"] = {
228314,
228315,
},
["Descarga abisal"] = {
228316,
},
["Blandón cercano"] = {
228317,
},
["Carga volátil"] = {
228320,
228328,
228331,
228333,
283507,
283557,
283570,
283574,
287640,
287642,
287645,
287648,
291184,
291185,
368959,
368960,
368969,
},
["Escudo de Krota"] = {
228323,
},
["Imagen del guardián"] = {
228334,
228338,
228339,
},
["Descargar esencia"] = {
228337,
230239,
},
["Tomar fuego"] = {
228341,
228359,
},
["Disolver Arcano"] = {
228343,
},
["Misión de rastreo - W1 - Introducción a los Illidari completa"] = {
228347,
},
["Escalofrío invernal"] = {
228358,
361156,
371776,
385305,
},
["Corazón de la Luz"] = {
228367,
231242,
231243,
231244,
231245,
},
["Aliento del Terror"] = {
228368,
228370,
228371,
},
["Niebla de Helheim"] = {
228372,
},
["Horror de los ahogados"] = {
228374,
},
["Cadáver del tesoro"] = {
228375,
228392,
},
["Ancla"] = {
228376,
258873,
259397,
273694,
280993,
283380,
436334,
446202,
446207,
446210,
},
["Glifo del Trueno descendente"] = {
228378,
228381,
},
["Trueno descendente"] = {
228379,
},
["General Trigger 1 al conejito Thal'kiel"] = {
228385,
},
["Vincular res de espíritu"] = {
228393,
},
["Marca del pellejo pesado"] = {
228398,
228399,
228402,
228403,
228404,
},
["Marca de la sacerdotisa ancestral"] = {
228400,
228401,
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
["Marca de merodeadores guardia vil."] = {
228412,
},
["Aura de área de fuente arcana"] = {
228419,
},
["Efectos de fuente Arcana - Mediana"] = {
228420,
},
["Hechizo invalidado: ficha de la Primera Arcanista"] = {
228427,
},
["Azote arrojado"] = {
228431,
},
["Cosmético: omnilanzamiento nato nocturno"] = {
228432,
},
["El impostor: Fardo de heno - 03. Deflagración de fardo de heno."] = {
228433,
},
["Aura usada en cadena"] = {
228434,
},
["Muñeco de zona de altar"] = {
228435,
},
["Marcha de la Legión"] = {
228445,
228446,
},
["Viaje a través del tiempo"] = {
228447,
},
["Fortaleza del Nato Nocturno"] = {
228448,
228449,
},
["Energía estabilizada"] = {
228450,
228451,
228452,
228453,
228454,
228455,
228456,
228457,
228458,
228459,
228460,
},
["El sabor del maná"] = {
228461,
},
["Sello de Melandrus"] = {
228462,
233001,
233005,
},
["Brysngamen, Torc de Helheim"] = {
228463,
228464,
},
["Los instintos de Bjorn"] = {
228465,
},
["Fragmentos de poder"] = {
228467,
228468,
},
["Actualizar interacciones"] = {
228471,
238589,
239063,
241945,
287223,
319040,
336671,
350386,
448372,
1223915,
1301503,
},
["Buena ficha pasada (DNT)"] = {
228480,
},
["Log Visual"] = {
228482,
},
["Corazón de demonio flameante"] = {
228483,
228489,
},
["Corazón de demonio sombrío"] = {
228484,
228490,
},
["Corazón de demonio coactivo"] = {
228485,
228491,
},
["Corazón de demonio susurrante"] = {
228486,
228492,
},
["Corazón de demonio inmenso"] = {
228487,
228493,
},
["Cólera de nato nocturno"] = {
228495,
},
["7.0 - Class Hall - Mage - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228500,
},
["7.0 - Class Hall - Death Knight - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228501,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228502,
},
["7.0 - Class Hall - Paladin - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228503,
},
["7.0 - Class Hall - Warlock - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228504,
},
["7.0 - Class Hall - Warrior - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228505,
},
["Conversation: Hakkar Appears"] = {
228506,
},
["Esporas de la Pesadilla"] = {
228509,
},
["Conversation: Hakkar Attacks"] = {
228510,
},
["Conversation Complete"] = {
228511,
},
["Transformarse en ave"] = {
228513,
},
["Asegurar resguardo"] = {
228517,
},
["Embate de ancla"] = {
228519,
230997,
283190,
},
["Cazador de demonios: hechizo inicial"] = {
228520,
298915,
},
["Transformarse en araña"] = {
228523,
},
["Flirtear"] = {
228526,
},
["Ysera Corruption Movie"] = {
228531,
},
["Marca de Aquaos"] = {
228538,
},
["Reformar visual"] = {
228558,
},
["Perfume encantador"] = {
228559,
},
["Reformar estado visual 1"] = {
228568,
},
["Reformar estado visual 2"] = {
228569,
},
["Engullir poder"] = {
228577,
},
["Sylendra Talking Head"] = {
228586,
},
["Punta glacial"] = {
228600,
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
["Resucitar muertos"] = {
228620,
},
["Salvar al Supervisor Olento: haz desaparecer al ettin subyugado en el Kill Credit [DNT]"] = {
228623,
},
["Urna embrujada"] = {
228626,
348723,
},
["Invocar vehículo de la basura de Karazhan volteado"] = {
228677,
},
["IGC_Movie_test"] = {
228679,
},
["Demonio cuestionado"] = {
228682,
},
["Espuma volátil"] = {
228684,
228809,
228817,
228824,
},
["Gnome Male Mask"] = {
228689,
},
["Principios de guerra"] = {
228696,
},
["Globo de luz Kal'dorei"] = {
228704,
228705,
},
["Error de canal"] = {
228711,
},
["Vuelve al Templo Oscuro: Reproducir película"] = {
228721,
},
["Ataque de tentáculo"] = {
228728,
228730,
228767,
1262008,
},
["AICast Dye Fabric [DNT]"] = {
228732,
},
["Transición de lanza - Sagrado"] = {
228734,
},
["Transición de Lanza - Trueno"] = {
228740,
},
["Espuma volátil llameante"] = {
228744,
228794,
},
["Conjunto de caños de goblin"] = {
228764,
},
["Caños de goblin"] = {
228765,
286109,
},
["Abordar ciudadanos"] = {
228771,
},
["Golpear al civil"] = {
228774,
},
["Crear conversación: Cierre de la Carga del caminante del valle"] = {
228777,
},
["Inmune a todo"] = {
228779,
326701,
},
["Fluido de poder"] = {
228789,
270638,
270640,
270641,
},
["Encender alma"] = {
228796,
228800,
237188,
237189,
403403,
404385,
},
["Tentáculo agarrador"] = {
228797,
228828,
229334,
},
["Teletransporte al acechador de la Horda"] = {
228798,
290400,
},
["Teletransporte al acechador de la Alianza"] = {
228799,
290398,
},
["Efectos de distorsión"] = {
228802,
},
["Tormenta en formación"] = {
228803,
},
["Espuma volátil salobre"] = {
228810,
228811,
},
["Fuego en la mecha"] = {
228816,
228822,
228823,
1264333,
1264334,
},
["Espuma volátil sombría"] = {
228818,
228819,
},
["Voluntad del Rey de la Montaña"] = {
228825,
},
["Huesos ardientes"] = {
228829,
228830,
228844,
},
["Mod Scale Increase"] = {
228831,
228832,
},
["Fragmentos dentados"] = {
228834,
},
["Drenaje de maná cosmético"] = {
228840,
},
["Descenso en rappel"] = {
228841,
263705,
},
["Escudo de huesos destrozados"] = {
228845,
},
["Detonación de escudo de huesos destrozados"] = {
228848,
},
["Furia de los Huargen"] = {
228850,
},
["Alce a la carrera"] = {
228855,
228856,
228857,
228860,
228866,
},
["Generador de maná activo"] = {
228861,
},
["Escudo principal activo"] = {
228865,
},
["Está encendido"] = {
228867,
},
["Nova corrosiva"] = {
228872,
},
["Arremetida no consagrada"] = {
228875,
},
["Encadenados"] = {
228876,
312383,
324194,
},
["Frente de la fila"] = {
228878,
},
["Juicio profano"] = {
228883,
228884,
},
["Mostrar sigilo"] = {
228886,
},
["_JKL - DEBUG - Print Success"] = {
228888,
},
["Resaca oscura"] = {
228889,
},
["Pulverizador gélido"] = {
228891,
},
["_JKL - History Test"] = {
228901,
},
["Controlador de activador de área"] = {
228907,
366145,
366146,
366147,
},
["Examinar baliza"] = {
228908,
228989,
228990,
},
["Fingir muerte permanente (Quemado, PS parcial, Vil)"] = {
228909,
},
["Lanza tronaforjada"] = {
228914,
228915,
228918,
228932,
239142,
},
["Patineta de aguaoscura"] = {
228919,
},
["Recolectar jarrón"] = {
228922,
229000,
},
["Marca de liberación de jaula"] = {
228926,
240791,
},
["Clue 3"] = {
228939,
},
["Profanación de cadáver"] = {
228941,
},
["Disponible"] = {
228943,
1247553,
},
["Prueba de proc visual periódico"] = {
228945,
228946,
},
["Invocar fragmento de alma"] = {
228950,
},
["Invocar góndola natonocturna"] = {
228951,
},
["Grito de muerte de corresueños"] = {
228965,
},
["Mensaje de Oculeth"] = {
228966,
},
["Evan O'Shivers, Aura quemada"] = {
228970,
},
["Teletransporte: Cuarto Menguante"] = {
228971,
},
["Asedio a la puerta, cinemática"] = {
228972,
},
["Aparición de Acechador Bruma Fría"] = {
228976,
},
["Aparición de red de Acechador Bruma Fría"] = {
228980,
},
["Lanzar orbe de agua"] = {
228982,
},
["Charco cáustico"] = {
228993,
228994,
},
["Veneno cáustico"] = {
228995,
1286000,
1290036,
},
["Lenguavermis comiendo carne"] = {
228997,
228999,
},
["Cancel Maintain Summon: Thalyssra"] = {
229001,
},
["Cancel Maintain Summon: Arluin"] = {
229002,
},
["Cosmético - Explosión de cristal vil"] = {
229003,
},
["Recolectar esencia de alma"] = {
229007,
},
["Transformar: maestra de asedio Mar'tak"] = {
229008,
},
["Fijando objetivo: fijando"] = {
229011,
},
["Transformar: Kormrok"] = {
229014,
},
["Paseo en el bote nato nocturno"] = {
229015,
},
["Cabeza parlante de Aargoss"] = {
229016,
},
["Conversación de finalización de Un problema élfico"] = {
229017,
229073,
},
["2H - Preparar remo"] = {
229019,
},
["Escudo de ascuas"] = {
229025,
},
["Transformar: Kilrogg Ojo Muerto"] = {
229033,
},
["Gesta de calentamiento para Asedio de Suramar"] = {
229034,
},
["Transformar: Gurtogg Sangre Hirviente"] = {
229036,
},
["Transformar: Velhari la Tirana"] = {
229040,
},
["Bolsa de filoseda imbuida"] = {
229041,
229043,
229045,
229062,
},
["Transformar: Xhul'horac"] = {
229046,
},
["Transformar: Mannoroth"] = {
229057,
},
["Transformar: Archimonde"] = {
229058,
},
["Viaje en bote"] = {
229059,
229061,
229549,
},
["Puerta"] = {
229063,
232909,
233475,
253771,
253772,
253773,
253774,
254464,
334270,
339417,
341339,
344641,
},
["Invocar Fulgor"] = {
229065,
},
["Cancelar aura: carga a Oculeth"] = {
229067,
},
["Una cara conocida, aceptar conversación"] = {
229069,
},
["Eco de Medivh"] = {
229074,
234508,
234820,
},
["Presencia de Medivh"] = {
229077,
},
["Masacre de lenguavermis"] = {
229080,
229081,
},
["Lanzar arcavino"] = {
229082,
},
["Dummy Spell"] = {
229084,
279401,
279402,
279405,
279427,
279430,
280500,
280501,
280503,
280504,
280505,
280506,
280507,
280508,
280509,
280510,
304040,
1287396,
},
["Crédito de estructura"] = {
229088,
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
1286653,
},
["Fulgor revividor"] = {
229111,
229143,
229146,
},
["BUG - Immune: Knockback causing grey cast bars"] = {
229118,
},
["Disparo potente"] = {
229120,
229123,
229124,
229125,
229127,
270535,
},
["Asedio de la puerta - Escena posterior"] = {
229128,
},
["Resbaladizo asesinado"] = {
229130,
},
["Invocar a Resbaladizo"] = {
229131,
401118,
1275699,
},
["Interacción con Medivh"] = {
229132,
},
["Recientemente fijado"] = {
229135,
},
["Inversión arcana"] = {
229145,
},
["Desintegrar"] = {
229151,
229153,
229933,
356995,
362355,
362357,
366738,
366739,
369093,
369503,
369694,
369787,
369819,
369841,
369842,
377214,
387189,
405391,
405392,
405413,
405423,
405457,
424128,
430825,
1236949,
1239288,
1264151,
1264159,
1264196,
},
["Siéntate"] = {
229152,
},
["A la hora señalada"] = {
229154,
278505,
279070,
},
["Enviar evento Carcelero"] = {
229155,
},
["Campo de escudo"] = {
229156,
229893,
},
["Invocar marchitos enfadados"] = {
229158,
229203,
},
["Sombras caóticas"] = {
229159,
},
["Transformar: Sanguino"] = {
229167,
},
["Prueba para los jugadores"] = {
229168,
229169,
},
["Instalando resguardo"] = {
229170,
},
["Transformar: Señor vil Zakuun"] = {
229172,
},
["Limpieza de salva"] = {
229173,
},
["Runa Vantus: Odyn"] = {
229174,
229177,
229180,
229183,
229186,
},
["Runa Vantus: Guarm"] = {
229175,
229178,
229181,
229184,
229187,
},
["Runa Vantus: Helya"] = {
229176,
229179,
229182,
229185,
229188,
},
["Arcanymo invertido"] = {
229190,
},
["Portal de la Legión - Crédito"] = {
229191,
},
["Oleada de gravitones"] = {
229192,
},
["Activador de la reacción de la multitud Nagrand"] = {
229193,
229194,
},
["Teletransportar a calabozo de BDG: Ojo de la eternidad"] = {
229196,
},
["Iluminar baldosa"] = {
229202,
229289,
229295,
229296,
229297,
},
["Iluminar baldosas negras"] = {
229204,
},
["Nagrand Low Health Cooldown Aura"] = {
229205,
},
["Poción de poder prolongado"] = {
229206,
229217,
229218,
229220,
},
["Disolver marchitos"] = {
229208,
301810,
},
["Iluminar baldosas blancas"] = {
229210,
},
["Arena Nagrand: equipo Grito de Guerra"] = {
229211,
},
["Arena Nagrand: equipo Lobo Gélido"] = {
229212,
},
["Lanzar Orbe de telemancia"] = {
229213,
230839,
231094,
},
["Inicializar baldosas"] = {
229214,
},
["Electrificando la pista de baile"] = {
229215,
229223,
229227,
229232,
229316,
229317,
229318,
229319,
229320,
229321,
229322,
229324,
229625,
229626,
229628,
229629,
229630,
229631,
229632,
229633,
229634,
229635,
229636,
229637,
229638,
229640,
229641,
229642,
229686,
236033,
236034,
236035,
236036,
236037,
236038,
236039,
236040,
236041,
236042,
},
["COLISIÓN DE LLAMAS SIGUIENTE"] = {
229216,
},
["OJO DE GUL'DAN SIGUIENTE"] = {
229219,
},
["Onda de sonido"] = {
229221,
231710,
},
["Abandonar misión: Escenario final de Suramar"] = {
229222,
},
["Asedio completado"] = {
229224,
},
["Transformación de nocturno"] = {
229226,
},
["Holograma"] = {
229229,
231696,
237741,
250664,
275498,
290650,
313537,
326453,
340514,
342524,
356964,
466883,
467255,
474042,
1221340,
},
["Cosmético - Estado de aturdimiento"] = {
229230,
},
["Identificar recuerdo"] = {
229233,
229234,
229235,
},
["Conceder recursos de la orden (200)"] = {
229238,
},
["Pergamino misterioso con vínculo rúnico"] = {
229239,
229240,
229268,
229274,
229440,
230391,
230394,
},
["Ordenar: Haz Vil"] = {
229242,
},
["Visual del Haz vil"] = {
229245,
229246,
},
["Tormenta arqueada"] = {
229254,
229255,
229256,
},
["Cosmético de Fauces Temibles"] = {
229257,
229259,
},
["Moroes"] = {
229260,
},
["Presencia de la Primera Arcanista"] = {
229266,
},
["Mente imbuida"] = {
229267,
},
["Cosmético snóbold"] = {
229271,
229272,
},
["Cosmético de Cría de ira de magma"] = {
229275,
229276,
},
["Cosmético de Cría de ira Invernal"] = {
229277,
229278,
},
["Cosmético de Sirviente Runaforjado"] = {
229280,
229281,
229282,
},
["Ordenar: Bombardeo"] = {
229284,
},
["Movimiento de Caballo"] = {
229292,
229298,
229562,
229563,
229564,
229565,
},
["Acceso Concedido"] = {
229299,
},
["Invisibilidad del arcanista"] = {
229301,
229881,
},
["Resucitación de no-muerto"] = {
229302,
},
["Cosmético de fragmento de hueso"] = {
229303,
229304,
},
["Explosión de generador de maná"] = {
229306,
},
["Sombras reverberantes"] = {
229307,
},
["Agazapándose"] = {
229308,
381959,
442431,
453858,
},
["Cosmético de peste"] = {
229309,
229310,
},
["Cosmético de Bracero necrófago"] = {
229311,
229312,
},
["Cosmético de Polvo estelar"] = {
229314,
229315,
},
["Pisa aquí"] = {
229323,
229405,
229513,
},
["Horizontal Dummy"] = {
229325,
},
["Vertical Dummy"] = {
229326,
},
["Movimiento de enroque"] = {
229329,
229331,
229335,
229567,
229568,
229569,
229570,
},
["Disfraz lenguavermis"] = {
229332,
231046,
},
["7.1 - Class Hall - Build Troop - Moroes - Random Dinner Guest"] = {
229338,
},
["Marcar de Thalyssra en la Caminata superior"] = {
229340,
},
["Marca de Thalyssra en la Entrada a la ciudad"] = {
229341,
},
["Marca de Thalyssra en la Terraza de la orden"] = {
229342,
},
["Marca de Thalyssra en la Galería del artesano"] = {
229343,
},
["Marca de Thalyssra en el Bazar"] = {
229344,
},
["Marca de Thalyssra en Cuarto Menguante"] = {
229345,
},
["Acceso obtenido"] = {
229348,
},
["Make Dazzle Visible"] = {
229351,
},
["Artillería flamígera"] = {
229352,
229354,
},
["Alimentando aves"] = {
229353,
},
["Dazzle Fixate"] = {
229357,
},
["Relámpago vil"] = {
229359,
229360,
231526,
239953,
243233,
247439,
247442,
248700,
248769,
1214650,
},
["Teletransporte: Faro"] = {
229361,
},
["Escena de cierre del escenario de asedio"] = {
229362,
},
["Broma de Khadgar y Oculeth"] = {
229368,
},
["Teletransporte de Andaris"] = {
229369,
},
["Movimiento de alfil"] = {
229371,
229372,
229544,
229545,
229546,
229557,
229558,
229559,
229560,
229561,
},
["Disco prismático del Archimago"] = {
229376,
},
["Buscador juraluz del Sumo sacerdote"] = {
229377,
240981,
},
["Movimiento de reina"] = {
229380,
229382,
229384,
229392,
229411,
},
["Ban-Lu, compañero del Gran maestro"] = {
229385,
240963,
},
["Lobohalcón leal del Maestro de caza"] = {
229386,
239829,
},
["Vencedor vilretama del Señor de la muerte"] = {
229387,
241411,
},
["Vermis de guerra sanguinario del Señor de la batalla"] = {
229388,
241491,
},
["TEMP Vashj'ir Intro Workaround"] = {
229390,
},
["Conversación de Rando 01"] = {
229391,
},
["Cosmético - Teletransporte"] = {
229397,
231577,
238689,
},
["7.X - Ajusta a los personajes mejorados que abandonan la Costa Quebrada"] = {
229399,
},
["Escudo de fuerza de Andaris"] = {
229401,
229885,
},
["Charca de lava"] = {
229402,
458662,
},
["Lanzar Semilla de la ruina"] = {
229403,
229406,
229412,
},
["[DNT] Withered Drain Andaris"] = {
229409,
},
["Tormenta repentina"] = {
229413,
},
["Adquirir la apariencia"] = {
229414,
234765,
},
["Triunfo del contendiente"] = {
229415,
229416,
229418,
229907,
229932,
229970,
234764,
},
["Chillón quiebrevil del Destripador"] = {
229417,
241856,
},
["Kill Credit - Secured Breach"] = {
229421,
},
["Movimientos de Rey"] = {
229423,
},
["Movimiento de Rey"] = {
229424,
},
["Tajo real"] = {
229425,
229426,
229427,
229429,
229574,
},
["Volar a la Cumbre de Thorim"] = {
229431,
},
["Teletransporte: Puerto de Astravar"] = {
229432,
},
["Nube encantada"] = {
229433,
463615,
463617,
463618,
},
["Ciudadano rebelde armado"] = {
229434,
233234,
},
["Teletransportar de regreso a Shal'Aran"] = {
229436,
},
["Kill Credit - Spoke with Valtrois"] = {
229437,
},
["Lobohalcón feroz del Maestro de caza"] = {
229438,
},
["Lobohalcón temible del Maestro de caza"] = {
229439,
},
["Pieza de ajedrez"] = {
229442,
229467,
229470,
},
["Pandaren asesinado"] = {
229447,
},
["Recuerdo de Huln: Invocar vehículo - PRUEBA"] = {
229448,
},
["Teletransporte desde Recuerdo de Huln - PRUEBA"] = {
229449,
},
["Gana el carro del jugador"] = {
229450,
235816,
},
["Gana el carro del enemigo"] = {
229452,
},
["Montar nube"] = {
229453,
},
["Tirar de la Carreta Cerveza fría"] = {
229460,
229464,
229497,
},
["Teletransporte - Acertijo nimbo"] = {
229462,
},
["A bailar"] = {
229465,
311113,
311773,
},
["Mover pieza"] = {
229468,
},
["Teletransporte de Andaris v2"] = {
229473,
},
["Bloquear la Carreta Cerveza fría"] = {
229475,
229476,
},
["Mítico: Agregar llamada"] = {
229478,
},
["Crédito de muerte"] = {
229484,
229551,
229648,
229973,
230365,
230380,
230675,
231373,
232615,
232888,
233082,
233083,
233084,
233085,
233086,
233088,
233121,
233123,
233156,
233330,
233456,
234088,
234198,
234215,
234218,
234306,
234520,
234614,
239394,
239488,
240221,
240233,
240601,
241279,
241336,
242120,
242158,
242986,
243063,
243636,
250835,
250836,
251072,
251138,
251198,
253848,
253957,
254982,
256147,
280088,
280089,
280794,
280808,
283817,
286189,
287040,
287041,
287781,
299236,
299282,
299444,
299620,
299695,
299701,
300097,
300099,
300114,
300202,
302374,
303869,
304903,
304973,
305021,
305706,
305762,
305765,
305823,
305890,
306976,
307304,
319599,
319926,
321172,
333017,
342089,
342090,
342091,
342092,
342095,
342096,
342097,
342098,
342115,
342164,
343989,
343990,
344040,
344054,
344056,
344082,
344083,
344084,
344086,
344102,
344103,
344104,
344106,
344152,
344173,
344175,
344176,
344184,
344185,
344186,
344188,
344189,
344190,
344191,
344192,
344193,
344194,
344195,
344196,
344197,
344198,
344199,
344200,
344534,
344539,
344540,
344541,
344542,
344547,
344554,
344573,
347558,
347567,
347568,
347570,
347571,
347584,
347866,
347867,
348440,
359007,
360749,
368717,
368727,
368730,
368833,
368836,
368877,
370395,
371819,
},
["Oso de guerra feroz"] = {
229486,
229487,
},
["Armas natonocturno: Bastón"] = {
229488,
},
["Realeza"] = {
229489,
303348,
458027,
464941,
464942,
},
["La corte del Rey"] = {
229490,
229493,
},
["Patada del maestro cervecero"] = {
229491,
229492,
},
["Medianoche"] = {
229499,
248959,
259350,
361175,
1242486,
1250088,
1250094,
1263514,
1266382,
1266622,
1266623,
},
["Teletransporte: El salón púrpura"] = {
229500,
},
["León de guerra feroz"] = {
229512,
},
["[DNT] Shield Link"] = {
229514,
},
["Tocar campanilla"] = {
229516,
335055,
335200,
346845,
346874,
346883,
346884,
346885,
346886,
346887,
346888,
346889,
346890,
},
["Lanza de la montaña creciente"] = {
229517,
},
["Orgullo enano"] = {
229518,
229519,
230363,
},
["Crédito de muerte: Hablar con Kalec"] = {
229520,
},
["Crédito de muerte: Hablar con Meryl"] = {
229521,
},
["Desaparecer Clon de ave"] = {
229523,
},
["Crédito de muerte: Hablar con Ari"] = {
229525,
},
["Aprende Rastrear mecánicos"] = {
229536,
},
["Colocar vino"] = {
229537,
},
["Sosteniendo grog"] = {
229539,
},
["Boss Aura"] = {
229540,
},
["Vertiendo grog"] = {
229542,
229547,
},
["Armas de natonocturno, Rompedor de hechizos"] = {
229543,
},
["Teletransportarse al faro"] = {
229548,
229550,
},
["Trampa arqueológica - Altonato - Misión"] = {
229553,
},
["Dar Grog"] = {
229554,
},
["Invocar espíritu de roca enfadado"] = {
229555,
},
["Despejar tablero"] = {
229566,
230908,
},
["Mover piezas"] = {
229572,
},
["Movimientos con estilo"] = {
229573,
229578,
229586,
},
["Risa burlona"] = {
229585,
},
["El baño de Ogron"] = {
229587,
},
["Explosión disparada"] = {
229588,
},
["Indecisión"] = {
229589,
},
["Efecto especial vil"] = {
229590,
},
["Transformación de portal"] = {
229598,
},
["Inanimado"] = {
229606,
},
["Invocar rebelde natonocturno"] = {
229624,
},
["Invocar rebelde caído de la noche"] = {
229627,
},
["Entrenar rebeldes"] = {
229643,
},
["Portal de energía"] = {
229650,
229651,
},
["Fuego gélido"] = {
229652,
},
["Kill Credit - Big Talk Done"] = {
229653,
},
["Sombrero del aprendiz"] = {
229654,
},
["Logro de Odyn - Decir púrpura"] = {
229656,
},
["Poder de hipopótamo"] = {
229657,
},
["Logro de Odyn - Decir rojo"] = {
229658,
},
["Logro de Odyn - Decir amarillo"] = {
229659,
},
["Logro de Odyn - Decir azul"] = {
229660,
},
["Logro de Odyn - Decir verde"] = {
229661,
},
["Prendiendo"] = {
229662,
237552,
243470,
255343,
},
["Manto del aprendiz"] = {
229663,
},
["Toga del aprendiz"] = {
229664,
},
["Togas en llamas"] = {
229666,
230961,
230963,
},
["Resguardo de telemancia"] = {
229667,
},
["Eliminar aura de prueba"] = {
229675,
},
["Inmolación jubilosa"] = {
229679,
229680,
229682,
229683,
229943,
229949,
},
["Cría Plumavieja"] = {
229687,
237356,
237359,
},
["Marcar a Medivh"] = {
229688,
},
["Arañar"] = {
229692,
256337,
257258,
277623,
316511,
328291,
330399,
},
["Colmillo venenoso"] = {
229693,
265722,
308949,
389515,
432030,
1254032,
1299187,
},
["Haz arcano de Natonocturno (Cosmético)"] = {
229695,
},
["Empollando a un Plumavieja"] = {
229699,
},
["Fuego de cobertura"] = {
229701,
258864,
278012,
1277749,
},
["Engendrar holograma"] = {
229702,
},
["Salvar a Wienhaus"] = {
229707,
229708,
},
["Extend Hatchling Duration"] = {
229709,
},
["Salpicadura de desuello"] = {
229710,
},
["Seguidor: Moroes"] = {
229712,
},
["Rastrear esencia"] = {
229713,
},
["Teletransportar objetos"] = {
229718,
},
["DPS cuerpo a cuerpo"] = {
229721,
},
["AdE"] = {
229722,
},
["Finalizar marca de ritual"] = {
229724,
},
["Marca de prueba - Viñeta 1"] = {
229727,
},
["Marca de ritual 1 completo"] = {
229728,
},
["Marca de ritual 2 completo"] = {
229729,
},
["Colocar queso"] = {
229732,
},
["Puño demoníaco explosivo"] = {
229733,
},
["Colocar Asado de costillas"] = {
229734,
},
["Sonny/Wes asesinado"] = {
229736,
},
["Estrella en cascada"] = {
229738,
229739,
229740,
229741,
423617,
},
["Canalizar energía de la tierra"] = {
229748,
},
["Escudo de la puerta de la banda"] = {
229749,
},
["Escudo de arco fortificado"] = {
229750,
},
["Anulación Arcana"] = {
229751,
},
["Aparición de General Zeonar"] = {
229752,
},
["Cargar portal"] = {
229753,
},
["Teletransporte: Ciudadela Violeta"] = {
229754,
},
["Advertencia de hechizo"] = {
229757,
229758,
229759,
229760,
229761,
229762,
229763,
229764,
268942,
327415,
},
["Burlándose: Kill Credit"] = {
229765,
},
["Programación con fallas"] = {
229768,
229769,
229770,
229821,
},
["Gema imbuida de sombra"] = {
229771,
},
["Gema imbuida de fuego"] = {
229772,
},
["Gema imbuida de arcano"] = {
229773,
},
["Guardia de la ciudad voluntario"] = {
229774,
231163,
231193,
},
["Gema imbuida de escarcha"] = {
229777,
},
["Fango de bracero"] = {
229797,
},
["Expulsión de bracero"] = {
229802,
},
["Salto celestial a Helheim"] = {
229808,
236618,
},
["Saeta de bracero"] = {
229809,
271143,
},
["Aura: 7.2 Helheim"] = {
229810,
},
["Salva de saetas de bracero"] = {
229812,
},
["Sombra activada"] = {
229815,
},
["Explosión de bracero"] = {
229816,
},
["Fuego activado"] = {
229817,
},
["Arcano activado"] = {
229818,
},
["Escarcha activada"] = {
229819,
},
["Caja astillada"] = {
229820,
229966,
},
["Fuerza de voluntad salvaje"] = {
229822,
},
["Boost 2.0 [Mage|Frost] - Watch for Flurry and  Brainfreeze"] = {
229823,
},
["Boost 2.0 [Mage|Frost] - On Flurry with Brainfreeze"] = {
229824,
},
["Rescatar a refugiado"] = {
229827,
229909,
229916,
229919,
},
["Crear misiles"] = {
229828,
},
["Volar al Fuerte Torre oscura"] = {
229829,
},
["Vino colocado"] = {
229830,
},
["Carne colocada"] = {
229831,
234066,
},
["Queso colocado"] = {
229832,
},
["Activar Aracnodron"] = {
229833,
},
["Manchado con aceite"] = {
229835,
229867,
229868,
},
["Fluido de bracero"] = {
229836,
229869,
229870,
},
["Grandes rayos rojos"] = {
229837,
229871,
229872,
},
["Rayo de muerte arcano"] = {
229838,
},
["Aura rastreadora de refugiado"] = {
229839,
},
["Cancelar un aura rastreadora de refugiado"] = {
229840,
},
["Acertijo fallido"] = {
229841,
},
["Introducción de Moroes"] = {
229842,
},
["Volar arriba al Fuerte Torre oscura"] = {
229844,
},
["Armas antiaéreas"] = {
229845,
229846,
},
["Invocación de habilidad de Moroes Guardarropa"] = {
229847,
229848,
},
["Invocación de habilidad de Moroes Purga espantosa"] = {
229849,
229850,
},
["Tormenta, Tierra, Fuego"] = {
229853,
229855,
229856,
236177,
236178,
236179,
},
["Conjunto: Armadura ennegrecida Defias"] = {
229863,
},
["Momento zen"] = {
229865,
229866,
},
["Prueba de Temblor de cámara"] = {
229873,
229874,
},
["Orbe Zen"] = {
229878,
229884,
},
["Volar a la Fuerte Torre Oscura"] = {
229879,
},
["Terminar"] = {
229886,
229887,
229889,
1266472,
1285472,
},
["Zarpa saltarina"] = {
229888,
229890,
},
["Fragmentos destruidos"] = {
229894,
},
["Graznido de advertencia"] = {
229895,
},
["Invocar arma"] = {
229903,
},
["Gresca: Revuelta Grito de Guerra"] = {
229908,
},
["Visual de Cosechadora de almas"] = {
229911,
},
["¡Ya llegó Khadgar!"] = {
229913,
229914,
},
["Tormento infernal"] = {
229917,
},
["Camino de la desesperación"] = {
229918,
229926,
},
["Defensas temporales"] = {
229920,
},
["Tierra de Lunelli/Canal de viento"] = {
229922,
},
["Desgarre de garfa"] = {
229923,
263852,
},
["Encauzar energía"] = {
229928,
},
["Force Reaction 1"] = {
229930,
},
["Teletransporte: Volver a Khadgar post asedio"] = {
229931,
},
["Puntas quemadas"] = {
229934,
},
["Progression Conversation"] = {
229935,
},
["Carta de reyerta: Guardián de las penas"] = {
229936,
},
["Instalar sigilo"] = {
229941,
},
["El especial Oculeth"] = {
229942,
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
["Entre los tiempos"] = {
229958,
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
["Protegido por Khadgar"] = {
229964,
},
["Invocar escudo"] = {
229965,
},
["¡Pasa el orbe!"] = {
229977,
229978,
},
["\"Órdenes de madre\" completa"] = {
229979,
},
["Activador general 10 a Khadgar"] = {
229981,
},
["Consola de la Legión"] = {
229982,
229986,
},
["Orbe atravesado"] = {
229987,
},
["Baldosa ardiente"] = {
229988,
229989,
},
["Cuerno de Helya"] = {
229991,
233883,
233975,
233980,
233984,
240186,
},
["Lanzagranadas de fragmentación"] = {
229993,
229994,
234683,
},
["Controlar Mortero vil"] = {
229995,
},
["Disparo de fuego infernal"] = {
229997,
230005,
233881,
233882,
233952,
},
["Risa con locura"] = {
229998,
302181,
},
["Invocando brumas"] = {
229999,
279731,
},
["Llamar prisioneros"] = {
230000,
230106,
},
["Seccionar llameante"] = {
230002,
},
["Revisar el escudo activo"] = {
230004,
230006,
230053,
},
["Devorar vil"] = {
230008,
230009,
230845,
230848,
230971,
230973,
},
["Verificación temporal"] = {
230010,
230049,
},
["Garrote cruel"] = {
230011,
},
["Eyectar prisioneros del bote"] = {
230014,
},
["Viajes gratis en zepelín"] = {
230018,
},
["Hechizo de aparición Madre de los diablillos"] = {
230021,
},
["¡Bebidas gratis!"] = {
230023,
},
["¡Pociones gratis!"] = {
230025,
},
["Ángel de la Resurrección del luchador"] = {
230027,
},
["Incentivo financiero a la participación"] = {
230029,
},
["Tocar la campanilla de la servidumbre"] = {
230030,
},
["Peleas aleatorias"] = {
230033,
},
["Plaga volátil"] = {
230034,
230096,
230097,
},
["Conversación a la llegada"] = {
230037,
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
["Hoja de fuerza"] = {
230050,
},
["Marca de prueba de Silgryn y Kal"] = {
230051,
},
["Lanza de energía"] = {
230057,
},
["Frenesí del Falcosaurio"] = {
230059,
230400,
},
["Remo de barco"] = {
230062,
},
["Flema sombría"] = {
230066,
230067,
},
["Invocar prisionero natonocturno"] = {
230071,
230099,
},
["Prole Plumanívea"] = {
230073,
230433,
},
["Prole Picotemible"] = {
230074,
230434,
},
["Prole Garfafilada"] = {
230075,
230435,
},
["Prole Observasangre"] = {
230076,
230437,
},
["Objetivo de invasión completo"] = {
230077,
},
["Anulación"] = {
230083,
230094,
230098,
230115,
313460,
410031,
1279657,
},
["Estabilizar falla"] = {
230084,
230086,
230089,
230258,
},
["Revigorizado"] = {
230087,
},
["Dentro de área de fase de santuario"] = {
230092,
},
["Invocar cristal vil"] = {
230093,
230111,
230112,
230192,
},
["[DNT] Cosmetic - Heart State - Love Canoe - Periodic"] = {
230095,
},
["Aprender Prole Plumanívea"] = {
230100,
},
["Campanilla de la cena"] = {
230101,
239990,
265407,
345553,
},
["Bastante satisfecho"] = {
230102,
230103,
230104,
230105,
},
["Invocar góndola de rescate"] = {
230107,
},
["Aprender Prole Garfafilada"] = {
230108,
},
["Aprender Prole Picotemible"] = {
230109,
},
["Aprender Prole Observasangre"] = {
230110,
},
["Agro de aprendiz"] = {
230113,
},
["Héroe Ogrewatch asesinado"] = {
230116,
},
["Marcar Cristal"] = {
230117,
},
["Teletransporte: Karazhan"] = {
230118,
373515,
},
["Portal activado"] = {
230119,
1242877,
},
["Familiar del guardián"] = {
230121,
230166,
},
["Celadoras: Conversación de introducción (Falcosaurios)"] = {
230126,
},
["Celadoras: Conversación de cierre (Falcosaurios)"] = {
230137,
},
["Sorpresa"] = {
230138,
472725,
1222228,
},
["Disparo de hidra"] = {
230139,
230143,
232753,
240427,
242997,
},
["Precargar fase personal"] = {
230145,
281307,
473639,
},
["Administrador fiel"] = {
230155,
},
["Activador de Madre de los diablillos"] = {
230158,
},
["Estocada de poder"] = {
230160,
},
["Invocar horda de diablillos"] = {
230163,
230164,
230165,
230351,
230359,
236681,
242995,
242998,
242999,
243000,
243001,
},
["Iniciando prueba"] = {
230193,
230492,
},
["Aguas oscuras"] = {
230197,
},
["Casa impecable"] = {
230199,
},
["Sueño de falcosaurio"] = {
230200,
},
["Maldición desgarradora"] = {
230201,
230214,
234747,
},
["Invocar Abisario"] = {
230202,
},
["Efectos especiales de hechizo Hexágono"] = {
230204,
},
["Kill Credit: Portal Activated"] = {
230205,
},
["Mejora vil"] = {
230217,
},
["Jugando al Embrujaminas"] = {
230220,
},
["Maná absorbido"] = {
230221,
},
["Aura de misión sin falcosaurio"] = {
230230,
},
["Oro del Luchador"] = {
230231,
},
["Activador general 1 en Falcosaurio"] = {
230233,
},
["Activador general 2 en Falcosaurio"] = {
230234,
},
["Activador general 3 en Falcosaurio"] = {
230235,
},
["Mordisco de las sombras"] = {
230237,
230238,
},
["Kill Credit: Nightborne Prisoner"] = {
230243,
},
["Segador arcano"] = {
230244,
232665,
232667,
},
["Unir almas"] = {
230247,
},
["Corrupción de las sombras"] = {
230248,
456718,
},
["Bolso de contendiente"] = {
230250,
},
["Almas unidas"] = {
230251,
230254,
},
["Druida herido - Aura de crédito"] = {
230253,
},
["Druida herido - Crédito de muerte"] = {
230256,
},
["Carrerilla de aire"] = {
230263,
230346,
232039,
245072,
245074,
320535,
471074,
},
["Crear rubí de Roca Negra"] = {
230264,
},
["Sanación de heridas"] = {
230266,
326969,
330012,
},
["Imbuido de energía vil"] = {
230269,
},
["Corredor Tuercespina"] = {
230272,
},
["Profundidades oscuras"] = {
230273,
230274,
240273,
240274,
},
["Manipulación de línea ley"] = {
230275,
},
["Mandíbulas de las profundidades"] = {
230276,
240275,
},
["Portada de la conversación de introducción"] = {
230283,
230428,
231364,
},
["Portada de la conversación de cierre"] = {
230284,
230432,
231368,
},
["Piel de lava"] = {
230286,
},
["Tanque"] = {
230287,
},
["Blindaje vil"] = {
230289,
},
["PRUEBA KMS"] = {
230290,
},
["Taxi de Stellagosa"] = {
230291,
},
["Activar campos de energía"] = {
230293,
230453,
230454,
230455,
230456,
},
["Accesorio de ascua llameante"] = {
230295,
},
["En el Vacío Abisal"] = {
230298,
},
["DPS de largo alcance"] = {
230322,
},
["Jefe doble"] = {
230326,
},
["Campo de energía negativa"] = {
230328,
},
["Hidalgo"] = {
230332,
},
["Volver a la posición de inicio"] = {
230334,
},
["CM"] = {
230335,
},
["Marcar nave"] = {
230337,
},
["Campo de energía de meta"] = {
230338,
},
["Cometa aplastante"] = {
230339,
230345,
232249,
232254,
233024,
244548,
244580,
244581,
244582,
},
["Híbrido"] = {
230340,
},
["Forzar a creador de demonios a montarme"] = {
230341,
288310,
430386,
1287920,
},
["Introducción de Venganza de la Garfa completada"] = {
230349,
},
["Furia de Agatha"] = {
230350,
242878,
242879,
242880,
242885,
},
["Cadenas cosméticas"] = {
230352,
},
["Portada de conversación JR de jefe"] = {
230353,
},
["Colocarse en fase acorazado"] = {
230354,
},
["Conversación JR de fuego"] = {
230355,
},
["Garfa de marfil"] = {
230357,
},
["Choque atronador"] = {
230358,
230360,
230362,
237068,
237069,
},
["Cosmético de asiento de vehículo"] = {
230361,
},
["Arcovalla"] = {
230371,
231948,
231968,
231969,
},
["Saeta gimiente"] = {
230377,
},
["Tablero de Embrujaminas"] = {
230378,
},
["Marca de la presa"] = {
230381,
282208,
282209,
1231992,
},
["Cacería exitosa"] = {
230382,
},
["Cazado"] = {
230383,
284586,
313193,
315043,
346188,
1235030,
1235035,
1237918,
1293476,
1296161,
},
["Hambre acuciante"] = {
230384,
230855,
230920,
234459,
234661,
467237,
467239,
},
["Has pisado una mina"] = {
230386,
},
["Construir nido"] = {
230387,
},
["Manto de Phloem"] = {
230388,
},
["Crear manto"] = {
230395,
230447,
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
["A Winner Is You"] = {
230406,
230448,
230449,
230450,
230451,
320672,
},
["Misiones de mundo de Helarjar"] = {
230408,
},
["Aparición de Portarrunas"] = {
230415,
},
["Invasión de la Legión - Aparición (diablillo)"] = {
230417,
},
["Salto de Velo de Bruma"] = {
230424,
230425,
},
["Liberando poder vil"] = {
230431,
},
["Amante celoso"] = {
230436,
},
["Púa infernal"] = {
230439,
233019,
233021,
233050,
233055,
233514,
241872,
},
["Puesto de control"] = {
230440,
272975,
328615,
},
["Escudero obediente"] = {
230443,
},
["Brutito obediente"] = {
230444,
},
["Marcar marchitos"] = {
230445,
231699,
},
["Pequeño fracaso"] = {
230446,
},
["Marcar aprendiz"] = {
230457,
},
["Iniciando una partida de Embrujaminas"] = {
230459,
230460,
230461,
230462,
230463,
293516,
},
["Rompe la Lanza Negra"] = {
230467,
},
["Forja la Lanza Negra"] = {
230470,
},
["Crédito de muerte: Energía vil agotada"] = {
230473,
},
["Tracking Quest"] = {
230474,
230874,
230909,
230933,
231868,
231933,
231934,
232823,
247027,
247077,
247115,
247140,
247169,
247204,
247337,
277319,
277320,
277321,
277322,
277323,
277324,
277325,
277326,
277327,
277328,
277329,
277393,
277830,
277831,
277832,
277833,
277834,
277835,
277836,
277837,
277838,
277839,
277840,
277841,
277842,
277843,
277844,
277845,
277846,
277847,
277848,
277849,
277850,
277851,
277852,
277853,
277854,
277855,
277856,
277857,
277858,
277859,
277860,
277861,
278276,
278279,
278280,
278281,
332198,
332588,
343829,
343926,
343943,
350866,
350867,
350868,
350869,
350870,
357754,
359465,
403674,
403675,
430702,
438423,
438424,
438425,
438426,
438427,
438428,
438429,
438430,
438431,
438432,
438433,
470833,
},
["Toga de Raethas"] = {
230478,
},
["Lancha"] = {
230479,
230480,
230481,
230483,
},
["Golpe estruendoso"] = {
230482,
},
["Suelo estruendoso"] = {
230488,
317808,
406026,
},
["Destruir cristal vil"] = {
230489,
},
["Cosmético - Arrodillarse y usar"] = {
230497,
},
["Sombrero de Lobos"] = {
230498,
},
["Bendición de purificación"] = {
230499,
},
["Boost 2.0 - Default Talent Driver"] = {
230503,
},
["Draco capturado"] = {
230506,
},
["Canal vanidoso"] = {
230507,
},
[""] = {
230508,
269039,
278838,
280230,
303635,
303637,
303638,
303639,
303640,
303641,
303642,
303643,
303645,
303646,
303647,
303648,
303649,
303650,
303652,
303653,
303654,
303655,
303656,
303658,
303659,
303660,
303661,
303662,
303663,
303664,
303665,
303666,
303667,
303668,
303669,
303670,
303671,
303711,
303745,
303768,
303771,
303773,
303774,
303775,
303776,
303787,
303798,
303804,
303858,
305028,
306281,
309529,
319501,
319534,
328694,
328695,
328696,
328697,
328698,
328699,
333144,
333147,
333149,
338499,
338699,
338700,
338701,
340453,
341144,
341613,
342558,
345199,
346571,
348163,
348181,
348186,
348193,
348196,
348198,
348199,
348203,
348228,
348229,
348230,
348263,
348264,
348306,
348310,
348352,
348388,
348393,
348394,
348441,
348636,
348693,
348696,
348751,
348831,
353816,
369150,
399322,
399714,
399715,
414785,
416675,
416706,
416815,
421179,
421180,
421801,
430341,
430347,
430484,
},
["Destruir cañón vil"] = {
230670,
242721,
},
["Experimentos almavil"] = {
230671,
},
["Invocar marchitos"] = {
230673,
230674,
230850,
230851,
230853,
230854,
231026,
231027,
231028,
231865,
},
["Luz sagrada"] = {
230676,
234318,
236756,
250342,
263319,
268926,
294356,
295698,
295733,
301719,
315534,
315535,
324471,
343151,
367799,
400752,
415304,
417011,
422972,
459421,
459463,
1304113,
},
["Gorgrond - Maddening Whorl Visual - PRK"] = {
230677,
},
["Shadowmoon Dungeon - Ner'zhul - Ritual of Bones Area Trigger - CRT"] = {
230678,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 4 - CRT"] = {
230679,
},
["Demon Vanguard - Boss - Malevolent Crash 2. Create Fel Pool"] = {
230680,
},
["Mage - Arcane Orb"] = {
230681,
},
["Foundry Raid - Beastmaster - Flame Infusion - KLH"] = {
230682,
},
["Foundry Raid - Beastmaster - Superheated Shrapnel - KLH"] = {
230683,
},
["Foundry Raid - Beastmaster - Inferno Breath - KLH"] = {
230684,
},
["Foundry Raid - Iron Maidens - Rogue - Withering Shadows 3. Area Trigger"] = {
230685,
},
["Gorgrond 6.0: zto - Goren Acid Pool"] = {
230686,
},
["Talador - Zorkra's Fall - Shadow Rift"] = {
230687,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic) - CRT"] = {
230688,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 2 (Cosmetic) - CRT"] = {
230689,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic) - CRT"] = {
230690,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic SIDEWAYS) - CRT"] = {
230691,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic SIDEWAYS) - CRT"] = {
230692,
},
["Talador 6.0 - Mage Tower - Nature Resist Mushroom - GJC"] = {
230693,
},
["Talador 6.0 - Mage Tower - Launch Up Mushroom - GJC"] = {
230694,
},
["Frostfire Ridge - Gronn Grotto - Slowfall - KLH"] = {
230695,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Left - MRN"] = {
230696,
},
["TEST GJC"] = {
230697,
},
["Shadowmoon Valley 6.x:LWB - The Shimmering Mor - Vignette - The Crystal Blade of Torvath - Area Tri"] = {
230698,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Right - MRN"] = {
230699,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Left - MRN"] = {
230700,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Right - MRN"] = {
230701,
},
["Ostrich - Tier 3 - Flap - 01 Area Trigger - MRN"] = {
230702,
},
["Highmaul Raid - DEBUG - Arena Teleport"] = {
230703,
},
["Auchindoun 6.0 - Azzakel - Demon Pool"] = {
230704,
},
["Blackrock Train Depot - Environment - Teleport To Train Trigger - KJD"] = {
230705,
},
["Spires of Arak:(LWB) - Vignette - The Egg of Varasha - Active VFX"] = {
230706,
},
["Shadowmoon Rune Trap - MRN"] = {
230707,
},
["Spires of Arak:(LWB) - Incense VFX"] = {
230708,
},
["6.0 Ashran - Toy - Proxy Bot"] = {
230709,
},
["Overgrown Outpost - Boss 1 - Trash Cosmetics - 0Xb Area Trigger - MRN"] = {
230710,
},
["Highmaul Raid - House Fire"] = {
230711,
},
["Shadowmoon POI - Safe Area - 5-man Zone - MRN"] = {
230712,
},
["Shadowmoon POI - Safe Area - Entry Point - MRN"] = {
230713,
},
["Shadowmoon POI - Safe Area - 3-man Area - MRN"] = {
230714,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230715,
},
["Legendary 6.0 - Trail of Garona"] = {
230716,
},
["Sparring Arena - Thundering Heartbeats"] = {
230717,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Horde)"] = {
230718,
},
["Everbloom - Big Fire"] = {
230719,
},
["Everbloom - Small Fire"] = {
230720,
},
["The Coliseum - Teleport to Coliseum Floor Battle Not Started"] = {
230721,
},
["Stormheim: (DLA) - Intro - Static Field Trap"] = {
230722,
},
["Isle of Conquest- Graveyard Immunity - Hallowed Ground (Horde)"] = {
230723,
},
["Isle of Conquest - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230724,
},
["6.2 Hellfire Raid - Gorefiend - Stomach Exit Trigger - MRN"] = {
230725,
},
["Spires of Arak - Lost Veil Anzu - Entrance Area Trigger"] = {
230726,
},
["6.2 Tanaan - Treasure 000 - Shadow Effect - LWB"] = {
230727,
},
["Broken Shore 7.0 - Ashbringer - Dest Avoidance - Fel Fire Area Trigger - GJC"] = {
230728,
},
["Legion Dungeon - Fel Stream Visual"] = {
230729,
},
["Legion Dungeon - Fel Stream Visual 2"] = {
230730,
},
["Legion Dungeon - Portal Visual"] = {
230731,
},
["6.2 Hellfire Raid - Kilrogg Deadeye - Fel Pool"] = {
230732,
},
["7.0 Legion - Fel - Fel Slagblast"] = {
230733,
},
["Foundry Raid - Hanz & Franz - Smoke Visual"] = {
230734,
},
["7.0 Kirin Tor Shore - Protective Dome - CRT"] = {
230735,
},
["Legion Dungeon - Fel Fire Visual"] = {
230736,
},
["7.0 Azsuna - Rift 01 - East Chasm -> West Chasm"] = {
230737,
},
["7.0 Azsuna - Rift 01 - West Chasm -> East Chasm"] = {
230738,
},
["7.0 Legion Invasion - Impassible Shield"] = {
230739,
},
["7.0 Highmountain - Thunder Totem - Teleport top to base"] = {
230740,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Entrance - GJC"] = {
230741,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Exit - GJC"] = {
230742,
},
["Fel Fire Area Trigger"] = {
230743,
},
["7.0 - Azsuna - Demon Invasion - Fel Beam - CRT"] = {
230744,
},
["7.0 Artifacts - Icecrown - Mal'Ganis Movement Aura - LWB"] = {
230745,
},
["7.0 Naga Dungeon - Wrath of Azshara - Tidal Wave - KLH"] = {
230746,
},
["Warden Dungeon - Trash - Boss 4 - Elune's Light - Ambient"] = {
230748,
},
["7.0 Artifacts - Monk - Start Order Formation - Dust Fall VFX"] = {
230749,
},
["7.0 Artifact - Demon Hunter - Varedis - Throw Glaive (2) Area Trigger 2 - CRT"] = {
230750,
},
["7.0 Artifacts - Druid Shrine - Toy - Aviana's Feather - GJC"] = {
230751,
},
["7.0 Artifacts - Hunter - Surv - Mist Damage - JMC"] = {
230752,
},
["Item - Stormheim - Static Field Trap"] = {
230753,
},
["7.0 Professions - Herbalism - Foxflower Scraps"] = {
230754,
},
["7.0 Artifacts - Frost Mage - Ebonchill Power - Frozen Orb Area Trigger"] = {
230755,
},
["Warden Dungeon - Trash - Spiderling - Barbed Web"] = {
230756,
},
["Creature - Holy Word: Sanctuary"] = {
230757,
},
["Legion Invasion - Legion Creep Test"] = {
230758,
},
["7.0 Artifact - Fury Warr - Thick Fog Area Trigger - CRT"] = {
230759,
},
["Valhallas - Teleporter - From Hunting Grounds - MRN"] = {
230760,
},
["Avenger's Shield (Creature, Scalable, Area Trigger Out and Return)"] = {
230761,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals A - KJD"] = {
230762,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals B - KJD"] = {
230763,
},
["Broken Shore Scenario 7.0 - Area Effects X"] = {
230764,
},
["Warden Dungeon - Boss 4 - Walkway"] = {
230765,
},
["Warden Dungeon - Boss 4 - Door Balcony"] = {
230766,
},
["7.0 Artifacts - Hunter - Surv - Boss Damage Mists - JMC"] = {
230767,
},
["7.0 Suramar: (DLA) - Teleporter Puzzle - Drift Charge"] = {
230768,
},
["7.0 Artifacts - Deadwind Harvester (Warlock) - Ariden Knockback Trigger - TSH"] = {
230769,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
230771,
},
["PvP Talent - Monk - Ride the Wind"] = {
230772,
},
["7.0 Professions - Fishing - Drop Fish"] = {
230773,
},
["Darkbrul Arena - Deep Shadows"] = {
230774,
},
["7.0 Adventure - PvP Towers - Arcane Orb - DWAB"] = {
230775,
},
["Darkbrul Arena Exit"] = {
230776,
},
["Darkbrul Arena Exit (Visual Only)"] = {
230777,
},
["7.0 Highmountain - Adventure (\"Mists Take You\", Mistladen Windfury 00, Area Trigger ) - ZtO"] = {
230778,
},
["Azsuna Finale - Khadgar's Shield - PRK"] = {
230779,
},
["7.0 Artifact - Druid - Rest - Acquisition - Emerald Dream - Choking Fog Area Trigger - GJC"] = {
230780,
},
["7.0 Artifacts - Nexus Vault - Heated Ground Trigger - TSH"] = {
230781,
},
["Suramar Raid - Dooomlord - Treasure Trest Visuals - MRN"] = {
230782,
},
["7.0 Artifacts - Druid - Guardian - Claws of Ursoc Barrier - Active VFX - LWB"] = {
230783,
},
["7.0 Artifacts - Nexus Vault - Arcane Ground Trigger (Narrow) (CSA)"] = {
230784,
},
["7.0 Artifacts - Nexus Vault - Unstable Ground Trigger (CSA)"] = {
230785,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 1 - Center Damage Trigger - GJC"] = {
230786,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 4 - Center Damage Trigger - GJC"] = {
230787,
},
["7.0 Val'Sharah - Temple of Elune - Moonbeam Visual (JAK)"] = {
230788,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Large - SBV"] = {
230789,
},
["7.0 Artifacts - Monk - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230790,
},
["7.0 Artifact - Holy Paladin - Light Sphere - CRT"] = {
230791,
},
["7.0 - Destiny Unfulfilled - Raid Marker Red  - CRT"] = {
230792,
},
["7.0 - Destiny Unfulfilled - Raid Marker Blue  - CRT"] = {
230793,
},
["7.0 - Destiny Unfulfilled - Raid Marker Purple - CRT"] = {
230794,
},
["Stormheim - Southern Coast - Drake Food - RZN"] = {
230795,
},
["7.0 Highmountain: zto - Skyhorn Strafing Run"] = {
230796,
},
["7.0 Artifacts - Rogue - Assass - Acquisition - Stage All - Crowd Concealment - GJC"] = {
230797,
},
["Stormheim - Gates of Valhallas - Holy Fog (Small)"] = {
230798,
},
["Stormheim - Gates of Valhallas - Holy Fog (Large)"] = {
230799,
},
["7.0 - Destiny Unfulfilled - Raid Marker Orange - CRT"] = {
230800,
},
["7.0 Suramar - Moon Guard - Bubble Visual (JAK)"] = {
230801,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - 03 Area Trigger - Right - KLH"] = {
230802,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - Left - KLH"] = {
230803,
},
["Mage - Frozen Orb <PvP Talent Version>"] = {
230804,
},
["7.0 Artifacts - Priest - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230805,
},
["7.0 Val'sharah: zto - \"Lost Wisp\" - Grouper Trigger"] = {
230806,
},
["7.0 Artifacts - Warrior - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230807,
},
["7.0 Artifacts - Shaman - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230808,
},
["7.0 Artifacts - Warlock - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230809,
},
["7.0 Val'sharah - Fog Beast Spawn Area Trigger (RKS)"] = {
230810,
},
["Mage - Frozen Orb"] = {
230811,
},
["7.0 Artifacts - Deadwind Executioner - Weapon Visual - TSH"] = {
230812,
},
["7.0 Artifacts - Paladin - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230813,
},
["7.0 Artifacts - DH - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230814,
},
["7.0 Nightmare Raid - UnGoro Trash - Nightmare Pool - SAN"] = {
230815,
},
["7.0 Nightmare Raid - Trash - Tainted Bloodpetal Lasher - Spores 1. Area Trigger - SAN"] = {
230816,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 1 (CSA)"] = {
230817,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 2 (CSA)"] = {
230818,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 3 (CSA)"] = {
230819,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Rune - SBV"] = {
230820,
},
["7.0 Artifacts - DK - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230821,
},
["7.0 Artifacts - Rogue - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230822,
},
["7.0 Artifacts - Mage - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230823,
},
["7.0 Professions - Fishing - Margoss' Retreat - Glow - PRK"] = {
230824,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier - SBV"] = {
230825,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier Large - SBV"] = {
230826,
},
["7.0 Suramar - City - Chapter Four - Lightning Cloud Spell Visual (JAK)"] = {
230827,
},
["Suramar Raid - Doomlord - Fel Goop - MRN"] = {
230828,
},
["7.0 Artifacts - Order Hall Portal - Warrior (CSA)"] = {
230829,
},
["7.0 Val'Sharah - Black Rook Rumble - Damage Powerup "] = {
230830,
},
["7.0 Val'Sharah - Black Rook Rumble - Speed Powerup "] = {
230831,
},
["7.0 Val'Sharah - Black Rook Rumble - Defense Powerup "] = {
230832,
},
["7.0 Val'Sharah - Black Rook Rumble - Healing Powerup "] = {
230833,
},
["7.0 Val'Sharah - Black Rook Rumble - Stealth Powerup "] = {
230834,
},
["7.0 Suramar: (DLA) - Arcway Scenario - Thalyssra's Barrier"] = {
230835,
},
["7.0 Artifacts - Druid - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230836,
},
["7.0 Artifacts - Hunter - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230837,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap - SBV"] = {
230838,
},
["Invocar marchitados hambrientos"] = {
230840,
},
["Invocar marchitos hambrientos"] = {
230841,
},
["Inicio de la ronda"] = {
230842,
},
["Comenzar experimento"] = {
230843,
230969,
},
["Basilisco fornido de luchador"] = {
230844,
},
["Abalorio de escudero vanidoso"] = {
230846,
},
["Abalorio de brutito vanidoso"] = {
230847,
},
["Crear sombrero"] = {
230849,
},
["Descarga de caos"] = {
230852,
235951,
243300,
295420,
394244,
394246,
418558,
434589,
474375,
1217169,
1240170,
1257298,
1275781,
},
["Cancelar la partida"] = {
230858,
},
["Aura de experimento 1"] = {
230868,
},
["Lazos infernales"] = {
230869,
},
["Aura de experimento 2"] = {
230870,
},
["Aura de experimento 3"] = {
230871,
},
["Tiempo restante"] = {
230872,
230885,
230886,
230887,
231668,
232557,
293510,
452815,
},
["Torm ataca puerta 2h"] = {
230873,
},
["Barril correcto seleccionado"] = {
230877,
},
["Barril incorrecto seleccionado"] = {
230878,
},
["Torm ataca puerta 1h"] = {
230880,
},
["Seleccionar barril"] = {
230882,
},
["Experimentación avanzada"] = {
230883,
},
["Iniciar una ronda"] = {
230884,
230891,
},
["En misión"] = {
230893,
231640,
},
["Poni vanidoso"] = {
230894,
},
["Alma Vil"] = {
230901,
},
["Éxito en la ronda"] = {
230902,
},
["Lobo vanidoso"] = {
230904,
},
["Juego completado"] = {
230907,
231959,
231960,
231961,
231962,
},
["Fracaso en la ronda"] = {
230910,
},
["Conversación: Ingresar a la zona de estudio"] = {
230918,
},
["Conversación: Estudio completado"] = {
230919,
},
["Crédito - Aprendiz interrogado"] = {
230921,
},
["Conversación: Experimentos completados"] = {
230922,
},
["Tiempo bonificado"] = {
230923,
},
["Crédito - Kyla interrogada"] = {
230924,
},
["Crédito - Elaine interrogada"] = {
230925,
},
["Crédito - Girrum interrogado"] = {
230926,
},
["Crédito - Ku'ash interrogado"] = {
230927,
},
["Crédito - Wix interrogado"] = {
230928,
},
["Crédito - Kimzi interrogada"] = {
230929,
},
["Crédito - Neal interrogado"] = {
230930,
},
["Invocar esbirro Arcano"] = {
230931,
231261,
},
["Orbe"] = {
230932,
265315,
265348,
269487,
269756,
326713,
326769,
326770,
329249,
334774,
423277,
423278,
423279,
423280,
423281,
423282,
423283,
423284,
423285,
459829,
1232134,
1303580,
1303583,
},
["Tambores de la montaña"] = {
230935,
230936,
230954,
230955,
},
["Desactivar cristales"] = {
230937,
},
["Libro"] = {
230940,
465654,
},
["Mú"] = {
230942,
},
["Invocar Sirviente diablillo"] = {
230943,
230944,
},
["Llamar sirvientes"] = {
230945,
274255,
274256,
},
["Sonda de maná"] = {
230946,
230948,
},
["Efecto de terreno de sonda"] = {
230949,
},
["Oscuridad oculta"] = {
230950,
230959,
},
["Prerrequisito - Torre de Xylem"] = {
230952,
},
["Relámpago ley"] = {
230953,
},
["Cuerno de toro"] = {
230957,
},
["Cadenas de destierro"] = {
230958,
231147,
231155,
231157,
231158,
},
["El nivel secreto de la vaca"] = {
230964,
230965,
},
["Fingir muerte permanente (AnimKit quemado, vil, ahogado)"] = {
230967,
},
["Desterrar sombras"] = {
230968,
232750,
},
["Resistencia vil"] = {
230970,
},
["Prontitud temporal"] = {
230975,
252472,
},
["Canalización de Xylem"] = {
230977,
},
["Invocar portal al nivel Vaca"] = {
230979,
},
["Aura de prueba de diablillo"] = {
230983,
},
["Contador de diablillos"] = {
230984,
},
["Aura de prueba: EN UNA BARCA"] = {
230985,
},
["Entra"] = {
230986,
},
["Sable de maná del arcanista"] = {
230987,
},
["Escorpión de guerra feroz"] = {
230988,
},
["Crédito - Xylem escapa"] = {
230991,
},
["Gafas de visión ley"] = {
230998,
},
["La vasija del maestro"] = {
231000,
},
["Hechizo cosmético de aparición de trampa de las sombras"] = {
231001,
},
["Garras espinosas"] = {
231003,
},
["Emanaciones arcanas"] = {
231005,
},
["Ping Summons"] = {
231010,
286676,
322241,
},
["Instructor de marchitos"] = {
231014,
},
["Saco de suministros de mascota rasgado"] = {
231015,
},
["Águila ratonera albina"] = {
231017,
},
["Impacto congelante"] = {
231029,
},
["Recrecimiento mejorado"] = {
231032,
},
["Sanación persistente"] = {
231040,
},
["Seleccionador de hechizo"] = {
231045,
},
["Fuego solar mejorado"] = {
231050,
},
["Acechar mejorado"] = {
231052,
405834,
},
["Analizando energía ley"] = {
231062,
},
["Garras despiadadas"] = {
231063,
},
["Reflejos de Relámpago"] = {
231065,
},
["Golpe de roca"] = {
231086,
231124,
},
["Invocar marchitos resistentes"] = {
231090,
231093,
},
["Configuración del cazador de demonios"] = {
231104,
},
["Tesoros de Costa Quebrada"] = {
231115,
},
["Flor púrpura"] = {
231129,
},
["Paquete pequeño"] = {
231142,
300933,
},
["Cuchara sucia"] = {
231143,
},
["Dientes falsos"] = {
231144,
},
["Aura de escudo vil"] = {
231145,
},
["Escudo vil de criatura"] = {
231153,
},
["Languidez arcana"] = {
231174,
},
["Radiación vil menor"] = {
231186,
},
["Cañón de fuego vil"] = {
231187,
231189,
231216,
231217,
231218,
231219,
231220,
231221,
},
["Matriarca de vendas"] = {
231191,
231197,
231198,
231199,
},
["Invocar invasor"] = {
231192,
},
["Prelanzamiento de teletransporte"] = {
231202,
237661,
361505,
},
["Cosmético de Robo de alma"] = {
231206,
},
["Comandar marchitos"] = {
231207,
},
["Estado de runa lunar"] = {
231210,
231236,
231239,
},
["Estado de runa sombría"] = {
231211,
231235,
231238,
},
["Drenar vil"] = {
231212,
231232,
231234,
231240,
},
["Prole de dracosolar"] = {
231215,
},
["Golpes en cascada"] = {
231222,
231225,
231233,
231514,
231518,
},
["Marcar runa"] = {
231224,
243860,
},
["Cambio rúnico"] = {
231227,
231237,
231246,
243858,
243864,
243867,
},
["TEMP - CAMBIAR"] = {
231241,
},
["Encantamiento reforzado"] = {
231248,
231250,
},
["Runa desgarradora"] = {
231251,
},
["Meteoro arcano"] = {
231254,
231258,
231406,
231407,
231408,
},
["Tiene esbirro"] = {
231259,
},
["Leche de cabra agria y caliente"] = {
231260,
},
["Conversación: Misión completada"] = {
231268,
},
["Niebla de guerra"] = {
231275,
239469,
284312,
286851,
301197,
354076,
},
["Visual de Activador de área - Portal vertical persistente del Martillo Crepuscular"] = {
231276,
},
["Aceptar cobertura"] = {
231289,
},
["Marcar a Arluelle"] = {
231292,
},
["Conversación de Thalyssra y Arluelle"] = {
231294,
},
["Proyectiles"] = {
231301,
},
["Caja de herramientas"] = {
231302,
},
["Alma de la clarividencia"] = {
231306,
},
["Invocar Sirviente óseo"] = {
231312,
},
["Desaparición de mascota"] = {
231313,
},
["Azotes arcanéticos"] = {
231314,
231316,
},
["Compulsión halagadora"] = {
231315,
231331,
},
["Automuerte instantánea"] = {
231320,
296832,
326096,
455323,
1253906,
1255709,
},
["Girocóptero"] = {
231322,
},
["Tomo"] = {
231323,
433920,
433921,
433922,
434007,
434008,
434009,
434011,
434012,
434013,
434461,
},
["Piroexplosión final"] = {
231324,
},
["Bilis cáustica"] = {
231325,
231327,
275156,
275159,
275170,
},
["Recuperar tarjeta perforada"] = {
231326,
},
["Explosión terminal"] = {
231330,
231332,
231528,
},
["Bastión del Cielo"] = {
231335,
},
["Inmersión vil"] = {
231336,
},
["Montar Sable de la noche"] = {
231347,
},
["Regresar a Bastión del cielo"] = {
231348,
},
["Punición radiante"] = {
231350,
231355,
},
["Descarga de la Fuente de la Noche"] = {
231352,
231737,
231741,
231742,
233545,
},
["Eco de resplandor"] = {
231357,
},
["Transformar Valarjar"] = {
231360,
231451,
},
["Salida: créditos por muerte ocultos al jugador al ingresar Aura de Área asignada"] = {
231371,
},
["Poder del señor supremo"] = {
231372,
},
["Invocar Cubo de memoria"] = {
231375,
},
["Golpe centinela"] = {
231381,
278214,
278215,
424217,
424241,
},
["Viento desgarrador"] = {
231382,
},
["Retribución divina"] = {
231383,
406155,
},
["Rayo divino"] = {
231385,
246130,
251614,
},
["Activar Embate con tentáculo"] = {
231386,
},
["Soul Shield Prevention Aura"] = {
231387,
232760,
},
["_JKL - test merge"] = {
231389,
},
["Cortar el vínculo"] = {
231391,
},
["Sirvienta esclava"] = {
231394,
231398,
},
["Erupción ardiente"] = {
231395,
233025,
381774,
},
["Aura de teletransportación"] = {
231399,
231402,
},
["Teletransporte: Terraza Siempreluna"] = {
231400,
231401,
},
["Alma esclavizada"] = {
231409,
},
["Descarga de escarcha"] = {
231411,
242316,
245291,
248487,
259015,
266974,
270606,
271485,
271816,
276162,
277733,
279564,
284703,
284705,
288548,
291343,
295011,
295012,
300609,
300616,
303300,
303756,
304189,
315952,
317792,
318141,
318162,
318163,
320008,
320336,
321139,
326429,
328496,
329202,
333602,
340768,
341882,
343177,
351173,
362843,
371383,
371984,
382597,
400079,
405366,
427863,
428103,
432151,
439545,
439566,
439567,
439574,
442636,
455058,
470206,
1219634,
1281762,
1289724,
1290634,
1292107,
1305340,
1322115,
},
["Talismán pequeño de vida"] = {
231415,
1239922,
1239923,
},
["Cercenador corrosivo"] = {
231416,
231417,
231418,
231420,
},
["Talismán pequeño de inercia"] = {
231422,
1239917,
1239918,
},
["Talismán de fuerza"] = {
231423,
1239915,
1239916,
},
["Talismán de maña"] = {
231424,
1239913,
1239914,
},
["Larry Soul"] = {
231425,
},
["Vermis de ascuas humeantes"] = {
231428,
},
["Augurio mortífero de la Hoja de las sombras"] = {
231434,
240982,
},
["Destrero dorado del Alto señor"] = {
231435,
241853,
},
["Forma alalunar del Archidruida"] = {
231437,
241857,
243612,
243616,
243619,
243719,
},
["Descarga arcana"] = {
231438,
233923,
237031,
242170,
247746,
252144,
252150,
252237,
262732,
262854,
264343,
277009,
295151,
323735,
337346,
342936,
343040,
371306,
372799,
382101,
395545,
395546,
405925,
406302,
430008,
430011,
439578,
468962,
470926,
471048,
1221555,
1222815,
1227029,
1242187,
1244075,
1244972,
1270108,
1271474,
1271477,
1279626,
1279627,
},
["Descarga de las sombras"] = {
231439,
232993,
235252,
237030,
237890,
238592,
239548,
239927,
241809,
242663,
242940,
244348,
248279,
248488,
249748,
251960,
252065,
254287,
257231,
258956,
259013,
259016,
260264,
265037,
265070,
265269,
266514,
270923,
270998,
272281,
273627,
274755,
282670,
285228,
288546,
288798,
305913,
308459,
314998,
317791,
319294,
323720,
333298,
333999,
368823,
368824,
368897,
373852,
389433,
394238,
405050,
409174,
428086,
431659,
433411,
443111,
450536,
455934,
456745,
457118,
457134,
459850,
460070,
464872,
468597,
470213,
470591,
472722,
472724,
473657,
1218458,
1227629,
1232369,
1240168,
1248327,
1255889,
1255975,
1256015,
1256078,
1256524,
1257774,
1258431,
1260830,
1265491,
1266568,
1270464,
1272984,
1277182,
1278917,
1278932,
1279106,
1282059,
1288673,
1288957,
1293521,
1299711,
1299713,
1307173,
1318194,
},
["Tempestad iracunda del Clarividente"] = {
231442,
241852,
},
["Impacto desafiante"] = {
231448,
},
["Oro de vista previa de armadura"] = {
231449,
},
["Tromba radiante"] = {
231452,
231455,
},
["Destruir Aguja de la aflicción"] = {
231457,
},
["Cuchilla arcana"] = {
231461,
252276,
372218,
372222,
},
["Lluvia de granizos"] = {
231464,
231467,
231469,
231552,
},
["Teletransporte de Elisande"] = {
231470,
},
["Salva de nieve"] = {
231487,
},
["Aparición de cosechador"] = {
231490,
317129,
},
["Aguja de la aflicción - Efecto de daño"] = {
231492,
231517,
},
["Sala de clase - Camorristas - Lucha 01 - Crédito de recompensa por encima del máximo"] = {
231494,
},
["Desbloqueo"] = {
231495,
243028,
},
["Esclavizar alma"] = {
231497,
233874,
240235,
},
["Haz de Aguja de la aflicción"] = {
231498,
231516,
},
["Gran talismán de serpiente"] = {
231502,
1239909,
1239911,
},
["Gran talismán de adepto"] = {
231503,
1239903,
1239905,
},
["Portal al pueblo"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Haz del Caballero de la muerte"] = {
231506,
},
["Colocación de bomba"] = {
231508,
},
["Talismán de veneno"] = {
231510,
},
["Mejorar experiencia: temporizador de seguridad del grifo"] = {
231511,
},
["Mejorar experiencia: temporizador de seguridad del grifo - Teletransporte"] = {
231515,
},
["Conversación: Aparece Nerus"] = {
231520,
},
["Aparición de cosmético de armadura"] = {
231521,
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
["Bolavolcada morada"] = {
231529,
},
["Runa de tortura"] = {
231531,
},
["Rayo electrificante"] = {
231532,
},
["Aparición de invasión de la Legión"] = {
231533,
},
["Interrumpir runa"] = {
231534,
},
["Golpe castigador"] = {
231535,
346629,
354857,
1297675,
1297677,
},
["Escena temporal"] = {
231536,
234237,
},
["Force Reaction Demons"] = {
231537,
},
["Cable trampa"] = {
231539,
231540,
231553,
1242834,
},
["Exaltación mejorada"] = {
231546,
},
["Espada divina"] = {
231547,
251605,
},
["Arpón mejorado"] = {
231550,
},
["Activador de largo alcance"] = {
231557,
},
["Romper foco"] = {
231559,
231563,
231920,
243820,
243821,
243822,
},
["Helyatosis"] = {
231561,
235130,
},
["Arco arrasador"] = {
231564,
},
["Progress Update"] = {
231566,
},
["Kro'nak Appears"] = {
231569,
},
["Aliento de draco"] = {
231570,
231571,
231572,
231573,
231574,
231575,
},
["Escultural"] = {
231576,
231591,
231597,
231599,
285948,
},
["Teletransporte - Calabozo de BDG"] = {
231585,
232526,
232536,
233379,
233380,
234517,
284249,
306975,
324186,
337212,
361511,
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
["Conversación de introducción de Victoire"] = {
231593,
},
["Colocación de ofrenda"] = {
231600,
1239490,
},
["Lanzamiento de IA - Colocación de ofrenda"] = {
231601,
},
["Vivificar mejorado"] = {
231602,
},
["Capítulo 5: Evento introductorio completo"] = {
231607,
231693,
},
["Cosmético - Despegar"] = {
231613,
},
["Invocar a Karam"] = {
231614,
231615,
},
["Desinvocar a Karam"] = {
231616,
},
["Activador de área de caída lenta"] = {
231617,
},
["Amenazas ocultas"] = {
231621,
},
["Remolino de ilusión"] = {
231622,
},
["Shot Taken Marker"] = {
231624,
},
["Activador de onda de sonido"] = {
231625,
},
["Bonificación de peto"] = {
231626,
},
["Cuerno del vermis de escarcha"] = {
231628,
231629,
363344,
},
["¡Acelera el ritmo! Onda"] = {
231631,
},
["Fuente de esencia"] = {
231633,
353937,
},
["Anotación"] = {
231636,
},
["Conjunto: vestiduras del Muerto Elegido"] = {
231638,
231671,
231672,
231673,
},
["Crear manifiesto"] = {
231641,
},
["Torre de radiancia"] = {
231642,
},
["¡Acelera el ritmo! Activador"] = {
231643,
},
["Simular vida"] = {
231649,
231734,
233144,
},
["Encestar - Alcance - Activador"] = {
231650,
},
["Encestar"] = {
231651,
},
["[DNT] Albergar natonocturno en Atención"] = {
231654,
},
["Long Range Override"] = {
231658,
},
["Dunk Range Override"] = {
231660,
},
["¡Acelera el ritmo!"] = {
231662,
},
["Diseñar vida"] = {
231664,
231936,
231983,
232008,
232009,
},
["Rozzeleth está cerca"] = {
231666,
},
["Embate radiante"] = {
231667,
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
["Sprint mejorado"] = {
231691,
},
["Vuelo a Costa Quebrada"] = {
231695,
},
["JR visto"] = {
231697,
},
["Cosmético de Almas al alza"] = {
231700,
},
["Elementos de fuego"] = {
231704,
},
["Evento de Ari"] = {
231706,
},
["Haz arcano (cosmético)"] = {
231707,
235204,
236337,
},
["Corte abrasador"] = {
231708,
},
["Pasiva de onda de sonido"] = {
231711,
},
["¡Acelera el ritmo! Pasiva"] = {
231713,
},
["Cosmético - Escudo de caparazón visual"] = {
231715,
},
["Dispersión de energía de fuego"] = {
231717,
237279,
},
["Nervios entumecidos"] = {
231719,
},
["Inspeccionar Orbe de visión de la Guardia Umbría"] = {
231720,
},
["Vida simulada"] = {
231724,
231767,
232355,
232362,
232363,
232365,
232366,
232367,
232369,
232370,
234172,
},
["invocar Jefe asesino"] = {
231728,
},
["Humo desorientador"] = {
231730,
},
["Bomba aturdidora"] = {
231731,
419750,
419752,
419770,
},
["Marcar Karam - Jefe asesino"] = {
231733,
},
["Sentencia del Alto señor"] = {
231738,
231790,
383271,
383921,
449198,
},
["Marcar Karam - Correr a Costa Quebrada"] = {
231739,
},
["Teletransporte al Crisol Lunar"] = {
231740,
},
["Piedra de alma vil de Natonocturno - Cautivo"] = {
231745,
},
["Vientos arcanos"] = {
231747,
231759,
},
["Espera de sentencia"] = {
231751,
},
["Portal: La Costa Quebrada"] = {
231757,
},
["Recordar jugador"] = {
231758,
},
["Listo para Costa Quebrada"] = {
231760,
},
["Disipar runas"] = {
231761,
},
["Portal: La Costa Quebrada (teletransporte)"] = {
231762,
},
["Efecto de portal: La Costa Quebrada"] = {
231763,
},
["Sensores de precisión"] = {
231764,
},
["Escudo infernal"] = {
231769,
},
["Kill Credit del Mensajero Plumanegra"] = {
231776,
},
["Ira demoniaca"] = {
231778,
},
["Albóndiga tiene hambre"] = {
231779,
231782,
},
["Enjambre alavil"] = {
231781,
},
["Fase de asesinato"] = {
231783,
244525,
},
["Tónico \"Kura todo\" de La Corona, S.L."] = {
231784,
},
["Encestada"] = {
231789,
},
["Conflagrar mejorado"] = {
231793,
},
["Ola de fuego 01"] = {
231797,
},
["kill Credit"] = {
231798,
},
["Mensaje de Ly'leth 1"] = {
231801,
},
["Mensaje de Ly'leth 2"] = {
231802,
},
["Mensaje de Ly'leth 3"] = {
231803,
},
["Mensaje de Ly'leth 4"] = {
231804,
},
["Ola de fuego 02"] = {
231805,
},
["Ola de fuego 03"] = {
231806,
},
["Ola de fuego 04"] = {
231807,
},
["Ola de fuego 05"] = {
231808,
},
["Drenaje de memoria"] = {
231810,
},
["Invocar Elemental de fuego - Ola 01"] = {
231812,
},
["Bolavolcada verde"] = {
231813,
},
["Bolavolcada naranja"] = {
231814,
},
["Cultista - Ahogar"] = {
231815,
},
["Cultista - Jalar"] = {
231816,
},
["El juicio espera: Criatura invis"] = {
231819,
},
["Ubicación de Levia - Crédito"] = {
231820,
},
["Información de Levia - Crédito"] = {
231821,
},
["Mata a los cultistas"] = {
231822,
},
["Sacudiendo"] = {
231823,
307743,
314878,
},
["Canal sagrado"] = {
231825,
245688,
279250,
468602,
},
["Marcar Karam - Correr a la 3ra ubicación"] = {
231826,
},
["Espada de cólera"] = {
231832,
281178,
},
["Colocar bomba arcana"] = {
231839,
231840,
},
["Bomba arcana"] = {
231841,
296735,
296737,
296746,
304025,
304026,
304027,
304936,
366617,
366619,
376600,
376607,
},
["El arte de la guerra"] = {
231843,
267344,
317912,
406064,
406086,
1299636,
},
["Explosión arcana"] = {
231845,
231899,
231902,
236652,
236657,
241122,
243306,
246207,
255643,
270543,
275217,
275383,
277828,
289662,
291316,
291332,
291334,
291335,
291336,
326482,
376389,
376818,
377268,
377269,
377691,
378312,
378314,
382638,
382639,
382872,
394566,
394569,
394720,
396340,
396345,
400569,
427885,
1239718,
1251215,
1251216,
},
["Mordedor de Guarm"] = {
231846,
235900,
},
["Usar gema"] = {
231849,
},
["Caída de dimensión"] = {
231851,
},
["Ira desenfrenada"] = {
231854,
231881,
231896,
247403,
1286945,
1286946,
1301000,
1301007,
},
["Teletransporte - Ciudadela Violeta"] = {
231855,
},
["Teletransporte - Vacío Abisal"] = {
231857,
237663,
361504,
},
["Erupción sombría"] = {
231862,
231863,
267310,
267311,
},
["Gema activada"] = {
231864,
232268,
232269,
232270,
},
["Protección marchita"] = {
231866,
},
["Filtración desagradable"] = {
231867,
231875,
231879,
231884,
},
["Vínculo makaku"] = {
231869,
},
["Soltar el hueso"] = {
231874,
231913,
232036,
235737,
},
["Dispersión de energía de fuego - Haz de fuego"] = {
231877,
},
["Teletransporte - Nuevo Dalaran"] = {
231880,
},
["Teletransporte - Costa Quebrada"] = {
231882,
},
["Ola ígnea 01 - Misil 01"] = {
231891,
},
["Ola ígnea 01 - Misil 02"] = {
231892,
},
["Ola ígnea 01 - Misil 03"] = {
231893,
},
["Ola ígnea 01 - Misil 04"] = {
231894,
},
["Transformación enloquecida vil"] = {
231897,
},
["Disco ígneo - Efecto sin interacción"] = {
231898,
},
["Boca seca"] = {
231901,
242395,
},
["Cambios de ánimo"] = {
231903,
231905,
},
["Tratar heridas"] = {
231904,
239950,
},
["Flagelo de albóndiga"] = {
231908,
},
["Cancelar aplicación de elementos de fuego"] = {
231909,
},
["Choque prismático"] = {
231914,
},
["Fingir muerte permanente (Arcano quemado v2)"] = {
231918,
},
["Escudo de mina terrestre"] = {
231919,
},
["Implantes oculares"] = {
231921,
},
["Invocar Elemental de fuego - Ola 02"] = {
231922,
},
["Ola ígnea 02 - Misil 01"] = {
231923,
},
["Teletransportar demonio"] = {
231927,
465783,
},
["Centella de maná"] = {
231939,
},
["Chispeante"] = {
231940,
231965,
},
["Potenciar portal"] = {
231942,
334994,
353540,
358684,
},
["Capacitador del Arco oscilante"] = {
231943,
},
["Colocando interruptor"] = {
231944,
},
["Arco inferior"] = {
231945,
},
["Arco parejo"] = {
231946,
},
["Arco superior"] = {
231947,
},
["Azsuna 03 - Actualización"] = {
231949,
},
["Energía de línea Ley"] = {
231950,
},
["Arinor Appears"] = {
231951,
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
["7.1.5 Class Hall - Brawlers - Fight One Success - Kill Credit"] = {
231964,
},
["Caja celestial"] = {
231970,
281846,
},
["Invocar Disco ígneo"] = {
231972,
},
["Invocar Disco gélido"] = {
231973,
},
["Invocar Disco arcano"] = {
231974,
},
["Aterrizaje brusco"] = {
231977,
275777,
371315,
},
["Sala de clase - Camorristas - Lucha 02 - Crédito de recompensa por encima del máximo"] = {
231979,
},
["Aceleración temporal"] = {
231980,
348062,
348171,
363379,
383418,
396195,
396204,
417581,
467768,
1230571,
},
["Barrera arcana de Reposición"] = {
231982,
},
["Pendiente de Piedramácula"] = {
231984,
},
["Elementos de arcano"] = {
231986,
},
["Disco arcano - Efecto sin interacción"] = {
231987,
},
["Cancelar aplicación de elementos arcanos"] = {
231988,
},
["Destrucción sagrada"] = {
231989,
232001,
},
["Sala de clase - Camorristas - Lucha 03 - Crédito de recompensa por encima del máximo"] = {
231991,
},
["Elementos de escarcha"] = {
231992,
},
["Disco gélido - Efecto sin interacción"] = {
231993,
},
["Cancelar aplicación de elementos de escarcha"] = {
231994,
},
["Glifo de corcel leal"] = {
231996,
232275,
},
["Corcel leal"] = {
231997,
},
["Abrasión dentada"] = {
231998,
},
["Sala de clase - Camorristas - Lucha 04 - Crédito de recompensa por encima del máximo"] = {
232002,
},
["Cancelar Diseñar vida"] = {
232005,
},
["Sala de clase - Camorristas - Introducción - Crédito de recompensa"] = {
232010,
},
["Invocar Elemental de fuego - Ola 03"] = {
232011,
},
["Invocar Elemental de fuego - Ola 04"] = {
232012,
},
["Vuelo a Mardum"] = {
232013,
},
["Ola ígnea 03 - Misil 01"] = {
232014,
},
["Ola ígnea 03 - Misil 02"] = {
232015,
},
["Ola ígnea 03 - Misil 03"] = {
232016,
},
["Ola ígnea 04 - Misil 01"] = {
232018,
},
["Ola ígnea 04 - Misil 02"] = {
232019,
},
["Invocar Elemental de fuego - Ola 05"] = {
232022,
233252,
},
["Ola ígnea 05 - Misil 01"] = {
232024,
},
["Capa de runas resplandecientes"] = {
232025,
241048,
241062,
},
["Ola gélida 01"] = {
232029,
},
["Ola gélida 02"] = {
232030,
},
["Ola gélida 03"] = {
232031,
},
["Ola gélida 04"] = {
232032,
},
["Ola gélida 05"] = {
232033,
},
["Dispersión de energía de escarcha"] = {
232034,
237283,
},
["Campo de lanzamiento"] = {
232041,
245081,
},
["Hueso astillado"] = {
232048,
232050,
},
["Agarre pútrido"] = {
232051,
232052,
232053,
},
["Muro energético"] = {
232058,
},
["Piso de energía"] = {
232059,
},
["Atraer"] = {
232061,
247026,
309001,
321826,
351060,
441481,
1249626,
1280043,
1281413,
1283696,
},
["Potenciación sagrada"] = {
232067,
},
["Espíritu liberado"] = {
232069,
},
["Libro archivado"] = {
232070,
},
["Libro demasiado grande"] = {
232071,
},
["Crédito de muerte: Portal de la Legión cerrado"] = {
232078,
},
["Erupción arácnida"] = {
232080,
},
["Terrie - Prueba de calcomanía"] = {
232081,
},
["Activar baliza pulsoley"] = {
232082,
},
["Archivar"] = {
232083,
350704,
350705,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 01"] = {
232088,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 02"] = {
232089,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 03"] = {
232090,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 04"] = {
232091,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 05"] = {
232092,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 06"] = {
232093,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 07"] = {
232094,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 08"] = {
232095,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 09"] = {
232096,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 10"] = {
232097,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 11"] = {
232098,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 01"] = {
232099,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 02"] = {
232100,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 03"] = {
232101,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 04"] = {
232102,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 05"] = {
232103,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 06"] = {
232104,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 07"] = {
232105,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 08"] = {
232106,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 09"] = {
232107,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 10"] = {
232108,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 11"] = {
232109,
},
["Find Dash Target"] = {
232110,
},
["Dar fruta"] = {
232112,
},
["Portal de las Tierras de Fuego"] = {
232115,
232116,
232119,
232120,
},
["Marca de Thalyssra completa actual"] = {
232117,
},
["Visual de corona"] = {
232122,
},
["Hydmall Agro VO"] = {
232131,
},
["Hyrja Agro VO"] = {
232132,
},
["Transformar: Vil"] = {
232133,
232140,
},
["Golpe rápido sangriento"] = {
232135,
},
["Trinches destellantes"] = {
232137,
232142,
232144,
},
["Engendro de araña reptarrocas"] = {
232138,
},
["Invocar Elemental de escarcha - Ola 01"] = {
232139,
},
["Ola gélida 01 - Misil 01"] = {
232141,
},
["Sentidos demoníacos"] = {
232143,
},
["Ola gélida 01 - Misil 02"] = {
232145,
},
["Ola gélida 01 - Misil 03"] = {
232146,
},
["Ola gélida 01 - Misil 04"] = {
232147,
},
["Ola gélida 01 - Misil 05"] = {
232148,
},
["Ola gélida 01 - Misil 06"] = {
232149,
},
["¡Kara Kazham!"] = {
232153,
232154,
},
["Activador de área de fase de biblioteca"] = {
232155,
},
["Servicio espectral"] = {
232156,
},
["Iniciar conversación: Martillo vil en problemas"] = {
232164,
},
["Teletransportar a la Salón de la orden de los Cazadores de demonios"] = {
232170,
},
["Lanzamiento de IA - Puerta illidari"] = {
232171,
},
["Carga de rabia"] = {
232173,
},
["Descarga helada"] = {
232174,
},
["Invocar conejo láser centinela"] = {
232175,
401086,
405427,
},
["Arremeter"] = {
232177,
232178,
233334,
235693,
265403,
271824,
272356,
275087,
275651,
292703,
297243,
299091,
300643,
305093,
312646,
313700,
313701,
320661,
320679,
321627,
321628,
328944,
328945,
329987,
334100,
338308,
342251,
342820,
411770,
413815,
417302,
427310,
427312,
427313,
},
["Conversación completa del Refugio menguante"] = {
232179,
},
["Investigar ritual - Crédito"] = {
232181,
},
["Fauces voraces"] = {
232183,
232184,
},
["Investigar notas de Levia - Crédito"] = {
232187,
},
["Investigar Libro de los súcubos - Crédito"] = {
232188,
},
["Evento Ola de cristal - Crédito"] = {
232189,
},
["_JKL - Targeting Test"] = {
232190,
},
["Rugido de orden"] = {
232192,
239425,
239426,
239427,
448847,
1300220,
1300229,
1300245,
},
["Invocar elementales de tiempo pequeños"] = {
232193,
232194,
},
["Bola de energía extraña"] = {
232195,
},
["Partículas viles"] = {
232196,
},
["Templo de rabia"] = {
232197,
232224,
},
["Teletransportación: Cámara de prueba de Oculeth"] = {
232201,
},
["Invocar Ensalmadores de marea"] = {
232204,
},
["Desaparecer Elementales de escarcha - Ola 01"] = {
232205,
},
["Corte demoníaco"] = {
232212,
},
["Martillo vil de hierro"] = {
232213,
},
["Digno"] = {
232214,
355794,
356415,
},
["Trampa de haz de alma"] = {
232218,
},
["Golpes viles"] = {
232220,
232221,
232223,
},
["Desborde"] = {
232225,
295346,
299704,
299713,
422815,
422820,
422821,
},
["Cerrar falla inestable"] = {
232228,
},
["Desgarro espiritual"] = {
232231,
232236,
232237,
1259255,
1273097,
1297110,
},
["En alerta máxima"] = {
232234,
1224465,
},
["Sepultando"] = {
232238,
275166,
},
["Dominar alma"] = {
232246,
},
["Guitarra de doce cuerdas"] = {
232247,
232592,
232596,
232597,
232598,
232599,
},
["Salida: Explosión en la prisión Illidari"] = {
232248,
},
["Invocar marchitos malos"] = {
232251,
},
["Carrerilla de dinosaurio"] = {
232252,
232261,
232267,
1259083,
1259085,
},
["Fuerza al invocador a invocar marchitos malos"] = {
232253,
},
["Esencia de titán"] = {
232255,
232258,
258040,
},
["Ataque de magia vil"] = {
232259,
},
["7.1 Suramar Chapter Quests"] = {
232262,
},
["Encontrar objetivo detrás del jugador"] = {
232263,
},
["Dash Buff"] = {
232266,
},
["Sangre mácula vil"] = {
232272,
},
["Engranaje motorizado en sentido horario"] = {
232276,
},
["Rayo de escarcha"] = {
232279,
269748,
377112,
377114,
377115,
377116,
},
["Engranaje en sentido antihorario"] = {
232280,
},
["Teletransporte a Elisande"] = {
232281,
232284,
},
["Engranaje en sentido horario"] = {
232283,
},
["Atontamiento de dinosaurio"] = {
232285,
},
["Teletransporte a las cámaras"] = {
232286,
232287,
},
["Teletransporte a Gul'dan"] = {
232291,
232292,
},
["Determinación de dinosaurio"] = {
232293,
},
["Viaja a El Ojo de la Eternidad"] = {
232296,
},
["Hablar con Kalec - Crédito"] = {
232298,
},
["Distancia de visión"] = {
232299,
},
["Cancelar distancia de visión"] = {
232300,
},
["Prueba de los Elegidos"] = {
232301,
},
["Disolución de vileza"] = {
232302,
235664,
237765,
256583,
},
["Azsuna 04 - Actualización"] = {
232303,
},
["Interno"] = {
232304,
},
["Aplastamiento abisal"] = {
232305,
232306,
1240352,
1293959,
1293981,
},
["Conversación - Introducción de Experimentos almavil"] = {
232311,
},
["Conversación: Campeón de Nerus"] = {
232312,
},
["Conversación - Final de Experimentos almavil"] = {
232313,
},
["Controlador de V.O"] = {
232314,
},
["Explosión de llama vil"] = {
232315,
},
["Escupitajo de llama vil"] = {
232316,
232317,
232318,
232319,
232320,
},
["Tomo diabólico vinculante"] = {
232323,
},
["Contagio vil"] = {
232326,
233070,
233074,
233376,
235860,
},
["Asedio de la puerta - Introducción"] = {
232328,
},
["Asedio de la puerta - Introducción, Limpieza"] = {
232329,
},
["Bengala antigua"] = {
232332,
},
["Invocar Elemental de escarcha - Ola 02"] = {
232335,
},
["Ola gélida 02 - Misil 01"] = {
232336,
},
["Ola gélida 02 - Misil 02"] = {
232337,
},
["Ola gélida 02 - Misil 03"] = {
232338,
},
["Ola gélida 02 - Misil 04"] = {
232339,
},
["Tótem de canal de sanación"] = {
232343,
232383,
232396,
},
["Tótem de resguardo"] = {
232344,
232377,
},
["Tótem estimulante"] = {
232345,
232387,
},
["Concentración de los Kvaldir"] = {
232346,
},
["Invocar a Kor'vas"] = {
232347,
},
["Kor'vas Espinosangriento está cerca"] = {
232348,
},
["Tótem de ferocidad"] = {
232349,
232380,
},
["Invocar a Vandel"] = {
232351,
},
["Lady S'theno"] = {
232353,
235506,
235507,
235508,
235509,
},
["Scott's Fireball"] = {
232356,
},
["Puño de magma"] = {
232360,
298969,
298971,
338331,
372311,
372372,
393520,
393528,
},
["Scott's Fire Nova"] = {
232372,
},
["Ventisquero aguijonante"] = {
232373,
},
["Reflejo oscuro"] = {
232374,
232386,
232388,
232390,
324094,
},
["Ola glacial"] = {
232376,
},
["Armonía astral"] = {
232378,
},
["Reunir energía"] = {
232379,
253407,
1228108,
1228140,
},
["Cosmético de Reflejo oscuro"] = {
232389,
},
["Hueso favorito de Guarm"] = {
232391,
232393,
},
["Battle Camera"] = {
232392,
},
["Invocar evento de oleada - Controlador"] = {
232395,
},
["Sablellama primigenio"] = {
232405,
},
["Caja celeste de la Legión"] = {
232407,
},
["Corcel iracundo caótico del Señor abisal"] = {
232412,
241851,
},
["Líneas Ley perturbadoras"] = {
232413,
},
["Lento"] = {
232417,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 01"] = {
232424,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 02"] = {
232426,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 03"] = {
232427,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 04"] = {
232428,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 05"] = {
232429,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 06"] = {
232430,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 07"] = {
232431,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 08"] = {
232432,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 09"] = {
232433,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 10"] = {
232434,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 01"] = {
232436,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 02"] = {
232437,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 03"] = {
232438,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 04"] = {
232439,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 05"] = {
232440,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 06"] = {
232441,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 07"] = {
232442,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 08"] = {
232443,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 09"] = {
232444,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 10"] = {
232445,
},
["Axión corrupto"] = {
232449,
232450,
232452,
},
["Suena el Mrgrglhjorn"] = {
232454,
},
["Salir de instancia perfecta"] = {
232456,
},
["Teletransportación: La Fortaleza Nocturna"] = {
232457,
232539,
},
["Invocar a Minerva"] = {
232458,
236456,
},
["Marcar madre"] = {
232459,
},
["Minerva está cerca"] = {
232460,
},
["Disco planeador del aprendiz"] = {
232461,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 01"] = {
232462,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 02"] = {
232463,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 03"] = {
232464,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 01"] = {
232466,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 02"] = {
232467,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 03"] = {
232468,
},
["Teletransportación: Entrada de banda"] = {
232470,
},
["Conversación de la Fortaleza Nocturna"] = {
232475,
},
["Play Scene 1"] = {
232480,
232486,
},
["Cancel Auras and Clean Up"] = {
232481,
},
["Camera 01 Aura - Graveyard"] = {
232487,
},
["Odio oscuro"] = {
232488,
},
["Camera 02 Aura - North Road"] = {
232489,
},
["Switch Camera"] = {
232490,
232524,
},
["Oleada temporal"] = {
232491,
},
["Brian's LFG Dungeon Teleport"] = {
232492,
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
["Activador de área de misiles"] = {
232503,
},
["Invocar Antorcha de las Sombras"] = {
232505,
},
["Activador de área de las Sombras"] = {
232506,
},
["Encuentra las Antorchas de las Sombras"] = {
232507,
},
["Missile Charge to Torch"] = {
232509,
},
["Play Scene 2"] = {
232515,
232516,
},
["Resucitar a Daumyr"] = {
232517,
236415,
},
["Cancelar barra temporal"] = {
232518,
},
["Gusano abisal"] = {
232519,
},
["Consigue una unidad de jugador"] = {
232522,
233508,
234363,
},
["Tortuga de guerra feroz"] = {
232523,
232525,
},
["Estrellas moribundas"] = {
232546,
410544,
410559,
},
["Astromancer Stars Pre-Combat Visual [DO NOT TRANSLATE]"] = {
232550,
},
["Teleport from Ship [DNT]"] = {
232558,
234203,
},
["Copiar si la misión se completó"] = {
232560,
},
["Minerva - Montar Madre de linaje"] = {
232561,
},
["Play Scene 3"] = {
232562,
232563,
},
["Jaque de Cañón de cubierta del Abrasacielos"] = {
232564,
},
["Forzar lanzamiento: Jaque de Cañón de cubierta del Abrasacielos"] = {
232565,
},
["Activación de consola de control"] = {
232566,
232591,
},
["Ola ígnea 01 - Misil 05"] = {
232567,
},
["Ola ígnea 01 - Misil 06"] = {
232568,
},
["Lluvia de ascuas"] = {
232574,
232634,
236921,
236929,
236934,
},
["Cerrojo de la puerta"] = {
232575,
},
["Visual de canal del Tótem de canal de sanación"] = {
232576,
},
["Visual de canal del Tótem revigorizante"] = {
232577,
},
["Visual de canal del Tótem de ferocidad"] = {
232578,
},
["Visual de canal del Tótem de resguardo"] = {
232579,
},
["Teletransporte de Odyn"] = {
232580,
232581,
},
["Teletransporte escogido"] = {
232582,
232583,
},
["Play Scene 4"] = {
232589,
232590,
},
["Listo para despegue"] = {
232595,
},
["Disipar aura de invocación de Jarod"] = {
232600,
},
["Prisma de almas de los Illidari"] = {
232607,
},
["Visual de la Aparición de Illidan en Helheim"] = {
232611,
},
["Crédito de misión"] = {
232612,
},
["Boya de pepe de madera"] = {
232613,
},
["Visual del Prisma de Almas"] = {
232616,
},
["Kor'vas en Visibilidad de balcón"] = {
232619,
},
["Kor'vas en Visibilidad de balcón - Cancelar aura"] = {
232620,
},
["Manipular fragmento de alma"] = {
232626,
232627,
},
["Seguidor: Lady S'theno"] = {
232628,
},
["Calabozo de duelo de mascotas: Cuevas de los Lamentos"] = {
232629,
},
["Caída media de Caída de dimensión"] = {
232630,
},
["Gesta: Alimañas gemebundas"] = {
232631,
},
["Lluvia de ascuas - Creador de área"] = {
232638,
},
["Mascarada: Sable de maná"] = {
232641,
},
["Disfraz de Sable de maná del arcanista"] = {
232644,
},
["Roedor de tamaño normal"] = {
232648,
},
["Aturdimiento de fragmento de alma"] = {
232651,
232655,
},
["Poder fenomenal"] = {
232656,
267179,
280351,
361364,
},
["Teletransporte: El Martillo Vil"] = {
232657,
},
["Paranoide"] = {
232658,
233292,
290021,
},
["Una Noche en Karazhan"] = {
232663,
},
["Tromba arcana"] = {
232673,
241128,
241241,
263163,
263578,
270542,
272449,
279546,
289984,
289985,
289986,
289987,
289998,
290000,
290001,
290007,
291318,
295676,
304049,
321529,
337437,
377324,
377325,
377326,
387300,
419165,
450499,
450500,
472785,
473222,
473223,
473226,
473230,
1239671,
1250934,
1250935,
1250936,
1250952,
1284060,
1284061,
1284062,
1284063,
},
["Título de Rector"] = {
232676,
},
["Cosmética de Equipo fantasmal"] = {
232686,
},
["Ping Soul Well 0"] = {
232688,
},
["Ping Soul Well 1"] = {
232689,
},
["Ping Soul Well 2"] = {
232690,
},
["Ping Soul Well 3"] = {
232691,
},
["Ping Soul Well 4"] = {
232693,
},
["Ping Soul Well 5"] = {
232694,
},
["Cosmética de Haz fantasmal"] = {
232695,
232715,
232716,
},
["Teletransporte al Patio"] = {
232702,
232703,
},
["Teletransporte a las Catacumbas"] = {
232704,
232705,
},
["Cercenar el alma"] = {
232706,
},
["Transformación: Jefe de Guerra"] = {
232710,
},
["Transformación: Necrólito"] = {
232711,
},
["Transformación: Brujo"] = {
232712,
},
["Transformación: Lobo"] = {
232713,
},
["Jefe vrykul- Montar draco"] = {
232714,
},
["Tornado cortante"] = {
232722,
232723,
232732,
234547,
234548,
234809,
234821,
},
["Hinchazón de bilis"] = {
232726,
},
["Portón de la muerte de Foso de Saron"] = {
232727,
},
["Volar a la Costa Quebrada"] = {
232728,
233134,
233518,
233953,
},
["Ola ígnea 03 - Misil 04"] = {
232734,
},
["Ola ígnea 03 - Misil 05"] = {
232735,
},
["Ola ígnea 03 - Misil 06"] = {
232736,
},
["Ola ígnea 03 - Misil 07"] = {
232737,
},
["Ola ígnea 03 - Misil 08"] = {
232738,
},
["Visual de portal"] = {
232744,
233165,
235448,
},
["Fauces devoradoras"] = {
232745,
232819,
232884,
232886,
233389,
234621,
244561,
247116,
247117,
247120,
287509,
},
["Llamar a Sarukel"] = {
232746,
},
["Ácido de hidra"] = {
232754,
234332,
},
["Invocar a Ossunet"] = {
232756,
},
["Llamar a Vellius"] = {
232757,
},
["Mente dominada"] = {
232759,
},
["Ping Dreadlord"] = {
232762,
},
["Reducir Escudo de alma"] = {
232763,
},
["Kill Credit - Entered Breach Portal"] = {
232766,
},
["Mascarada completada: revisión de criterios"] = {
232768,
},
["Piedramácula reclamada"] = {
232778,
232815,
232817,
},
["Primeros auxilios: Crédito de Nota chamuscada"] = {
232783,
},
["Primeros auxilios: Crédito de Carta chamuscada"] = {
232784,
},
["Primeros auxilios: Crédito de Súplica chamuscada"] = {
232785,
},
["Primeros auxilios: Crédito de Nota febril"] = {
232786,
},
["Primeros auxilios: Crédito de Carta febril"] = {
232787,
},
["Primeros auxilios: Crédito de Súplica febril"] = {
232788,
},
["Primeros auxilios: Crédito de Plegaria febril"] = {
232789,
},
["Primeros auxilios: Crédito de Solicitud febril"] = {
232790,
},
["Primeros auxilios: Crédito de Carta arrugada"] = {
232791,
},
["Primeros auxilios: Crédito de Nota arrugada"] = {
232792,
},
["Primeros auxilios: Crédito de Favor desmoronado"] = {
232793,
},
["Primeros auxilios: Crédito de Carta sangrienta"] = {
232794,
},
["Primeros auxilios: Crédito de Nota sangrienta"] = {
232795,
},
["Primeros auxilios: Crédito de Súplica sangrienta"] = {
232796,
},
["Primeros auxilios: Crédito de Oración sangrienta"] = {
232797,
},
["Primeros auxilios: Crédito de Solicitud sangrienta"] = {
232799,
},
["Enfermo con magia vil"] = {
232812,
},
["Aura de Piedramácula"] = {
232813,
},
["7.0 Raid Nighthold - Determination Line Push Loot - Boss 06"] = {
232816,
},
["¡Te elijo a ti!"] = {
232828,
232831,
},
["Restablecer Apariencia de Hati"] = {
232830,
},
["Resplandor curioso"] = {
232847,
},
["Chocaste puños"] = {
232854,
},
["Montar a Vethir"] = {
232855,
},
["Aterrizaje seguro"] = {
232856,
338335,
},
["Golpe colérico"] = {
232858,
},
["Furia de los cielos"] = {
232859,
232860,
232861,
340708,
384656,
},
["Vuelo completo - Activador de charla"] = {
232862,
},
["Vuelo completo"] = {
232863,
232864,
},
["Borrar medidor de poder - Auto"] = {
232865,
},
["Galleta"] = {
232867,
232871,
},
["Invocar activador de área de arrastre"] = {
232868,
234690,
234691,
250816,
255603,
255604,
326000,
326001,
},
["Invocar activadores de área de contaminación vil"] = {
232869,
},
["Teletransporte: Costa Quebrada"] = {
232870,
},
["7.1 Raid Trial of Valor - Artifact Power - Boss 01"] = {
232873,
},
["Pistola de bengalas - Aura"] = {
232874,
232875,
},
["Esencia de Niuzao"] = {
232876,
232877,
},
["Quitar a Galleta"] = {
232878,
},
["Carga completa"] = {
232880,
401169,
409539,
},
["Devorar entero"] = {
232885,
240430,
240438,
243005,
},
["Activador de área de muro"] = {
232887,
},
["Teletransporte: Prueba de valor"] = {
232892,
},
["[DND] Cleanup"] = {
232895,
252318,
},
["Disparo de fuego vil"] = {
232897,
233733,
233753,
},
["Bombardeo de fuego vil"] = {
232898,
233743,
233751,
1297693,
1297694,
1297695,
},
["Efecto de pantalla: saturado"] = {
232900,
},
["Efecto de pantalla: visión nocturna"] = {
232901,
},
["Tinta contaminante"] = {
232902,
232903,
232905,
232913,
232916,
232918,
233302,
234178,
},
["Ocultar a Kor'vas"] = {
232904,
},
["Iniciar conversación: Cervecería del Trueno en problemas"] = {
232906,
},
["Nube de nevada"] = {
232907,
},
["Nube de nevada (grande)"] = {
232908,
},
["Volar a Cervecería del Trueno"] = {
232910,
},
["[DNT] Arluelle Interact"] = {
232911,
},
["Tinta asquerosa"] = {
232919,
},
["Generic Winter Veil Hat Red"] = {
232920,
},
["Viajar a la Cervecería del Trueno en cometa"] = {
232926,
},
["Boost 2.0 [Hunter|Survival] - Watcher"] = {
232927,
},
["Invocar el Cometa de Tak-Tak (TO - Gesta de Cervecería del Trueno)"] = {
232928,
},
["Establecer plantilla de hechizo"] = {
232953,
},
["Plaga"] = {
232972,
269686,
326041,
355853,
},
["Forma de las sombras"] = {
232973,
237662,
254235,
269320,
284439,
304909,
450009,
1227459,
1251209,
},
["Consumir sombras"] = {
232975,
267015,
},
["Something's Not Quite Right Cleanup"] = {
232976,
},
["D'Bynn"] = {
232980,
233541,
236560,
},
["Pisotear larva adácica"] = {
232981,
},
["Sombrero de la Fiesta de la Cerveza"] = {
232983,
},
["Canalización natural"] = {
232985,
262736,
275766,
417505,
419440,
464010,
},
["Cosmético - Lanzamiento de naturaleza"] = {
232989,
},
["Cosmetic - Magic Channel Omni"] = {
232992,
},
["Draw Power - Mythic - Clean Up"] = {
233002,
},
["Aura de llama vil"] = {
233004,
241990,
242012,
251414,
251418,
252013,
253611,
},
["Señalamiento"] = {
233007,
387778,
391541,
422992,
},
["Invocar Tonelero pandaren"] = {
233014,
},
["Temp Sombreador vil"] = {
233026,
},
["Meñique afuera"] = {
233027,
},
["Contención de cadáver"] = {
233029,
233033,
},
["7.1 PTR Only Suramar Catchup"] = {
233032,
},
["Viloc"] = {
233034,
233040,
233041,
233114,
237547,
},
["Cazador viloc"] = {
233039,
},
["Invocar a Murgulis"] = {
233047,
233049,
},
["Explosión de puerta de cervecería"] = {
233051,
},
["[DNT] Quest Fix for Broken Warlock Dest Artifacts"] = {
233056,
},
["Quemadura infernal"] = {
233062,
233078,
419510,
},
["Cazador aéreo vil-loc"] = {
233063,
},
["Saludo de Campeón"] = {
233069,
},
["Armadura abrasiva"] = {
233071,
},
["Bacalao corrupto"] = {
233072,
},
["Bacalao corrupto - Verificación de área"] = {
233073,
},
["Ocultar resguardo A"] = {
233076,
},
["Visual de Resguardo"] = {
233077,
},
["Marcar Almai"] = {
233079,
},
["¡Que ardan!"] = {
233080,
},
["Aura de aparición de Goroth"] = {
233081,
},
["Ojo de Aman'thul de resguardo rastreando"] = {
233087,
},
["Legión - Aparición de explosión"] = {
233089,
},
["Aura de aparición"] = {
233090,
},
["Fuego sagrado"] = {
233094,
242194,
273770,
290099,
291351,
315417,
318159,
430219,
468601,
1233989,
1255187,
1309090,
1309093,
1309094,
},
["Palabra de las sombras"] = {
233095,
},
["Cura sin probar"] = {
233099,
233100,
233105,
233106,
},
["Pez detectado"] = {
233109,
},
["Soltar comida de múrloc"] = {
233115,
233116,
},
["Recordatorio incierto"] = {
233117,
234814,
},
["Malfurion - Montar a Malorne"] = {
233118,
},
["Bacalao corrupto ardiente"] = {
233120,
},
["Zemorath aparece"] = {
233125,
},
["Transformación de mascota de duelo"] = {
233130,
},
["Ojos del Triunvirato"] = {
233136,
},
["Lleno de brebaje de tormenta"] = {
233137,
233139,
},
["Misiones de arqueología"] = {
233138,
233149,
},
["Teletransporte de salida secreto"] = {
233151,
233152,
},
["Marcar Bruto naga"] = {
233157,
},
["Semilla de oscuridad"] = {
233164,
233248,
},
["Temporizador de aparición"] = {
233166,
},
["Mago - Aura de visibilidad de seguidor"] = {
233169,
},
["Destrucción del portal de la Legión"] = {
233170,
},
["Destrucción mental"] = {
233171,
233174,
233186,
233187,
233212,
},
["Invocar a Cervecera Almai"] = {
233172,
},
["Cervecera Almai"] = {
233173,
},
["Marcar Almai - Escaleras arriba 1"] = {
233178,
},
["Erizado"] = {
233179,
},
["Marcar Almai - Escaleras arriba 2"] = {
233180,
},
["Marcar Almai - Escaleras abajo 1"] = {
233181,
},
["Marcar Almai - Escaleras abajo 2"] = {
233182,
},
["Marcar Almai - Puerta de fase 3"] = {
233183,
},
["Marcar Almai - Fase 3 - Listo para salir"] = {
233184,
},
["Engendro de Gzzaj"] = {
233185,
233197,
233198,
233199,
},
["Bebiendo Brebaje de tormenta"] = {
233188,
},
["Marcar Almai - Inicio de fase 3"] = {
233189,
},
["Agitación demoníaca"] = {
233196,
233201,
233205,
233963,
236370,
243152,
243161,
243164,
243165,
243168,
},
["Desvanecimiento sombrío"] = {
233206,
234705,
239428,
239429,
239454,
},
["Invocar a Sigryn"] = {
233207,
233208,
240397,
240503,
},
["Meteoros de fragmento vil"] = {
233213,
235855,
247925,
},
["Meteoro de fragmento vil"] = {
233214,
233216,
235853,
235854,
247924,
247926,
1247011,
1270409,
},
["Marcar Almai - Inicio de fase 4"] = {
233215,
},
["Estallido de incineración"] = {
233220,
254256,
270370,
423467,
},
["Legado de Skovald"] = {
233222,
},
["Opción de chisme 1 - Aura"] = {
233223,
},
["Persecución terrorífica"] = {
233224,
233225,
233226,
233227,
236110,
236111,
},
["Red de asesino"] = {
233230,
},
["Koi de escamas ley"] = {
233232,
},
["Salto de balcón"] = {
233233,
233238,
},
["Aparición demoníaca"] = {
233240,
241409,
251298,
},
["Beber Brebaje de tormenta"] = {
233241,
},
["Tregua provisoria"] = {
233251,
236683,
},
["Añadir fuego - Ola 05 - Misil 01"] = {
233253,
},
["Añadir fuego - Ola 05 - Misil 02"] = {
233254,
},
["Añadir fuego - Ola 05 - Misil 03"] = {
233255,
},
["Añadir fuego - Ola 05 - Misil 04"] = {
233256,
},
["Añadir fuego - Ola 05 - Misil 05"] = {
233257,
},
["Añadir fuego - Ola 05 - Misil 06"] = {
233258,
},
["Añadir fuego - Ola 05 - Misil 07"] = {
233259,
},
["Añadir fuego - Ola 05 - Misil 08"] = {
233260,
},
["Crédito - Hablar con la Sacerdotisa"] = {
233262,
},
["Abrazo del eclipse"] = {
233263,
233264,
},
["Gracia de Aviana"] = {
233265,
},
["Lluvia de azufre"] = {
233266,
233285,
238587,
238588,
238659,
},
["Aura sin interacción - Jefe de fuego"] = {
233267,
},
["Estrella destrozadora"] = {
233269,
233272,
233274,
233279,
233281,
233289,
233290,
235943,
1265804,
},
["Efecto de pantalla: rojo"] = {
233271,
},
["Glifo de Brote crepuscular"] = {
233275,
233278,
},
["Efecto de pantalla - blanco y& negro"] = {
233276,
},
["Brote crepuscular"] = {
233277,
},
["Nova destrozadora"] = {
233283,
304228,
304229,
304230,
},
["Detonación umbría"] = {
233284,
405016,
405036,
405082,
},
["Deslizador"] = {
233286,
233287,
},
["Disco ígneo - Disolver en"] = {
233300,
},
["Abrir falla"] = {
233303,
235446,
235447,
235456,
235457,
235525,
237563,
239130,
239214,
240020,
240906,
243982,
333020,
336868,
337001,
337008,
337010,
337012,
352472,
352493,
367528,
416882,
1262240,
1262244,
1262246,
1262248,
1263546,
1264465,
1264496,
1264499,
1264512,
},
["Ritmo penoso"] = {
233307,
233308,
233309,
},
["Cobertura de efecto de pantalla"] = {
233311,
},
["Behemoth extraño"] = {
233313,
},
["Efecto de pantalla: pluma y tinta"] = {
233320,
},
["Efecto de pantalla: vacío"] = {
233321,
},
["Efecto de pantalla: muerte"] = {
233322,
},
["Efecto de pantalla: amarillo"] = {
233323,
},
["Suministros para mascotas mojados"] = {
233325,
},
["Efecto de pantalla: púrpura"] = {
233326,
},
["Efecto de pantalla: helado"] = {
233327,
},
["Artilugio de distracción de bombeo"] = {
233329,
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
["Conversación - Entrar a la bóveda"] = {
233336,
},
["Controlador visual"] = {
233338,
},
["Controlador visual - Cancelar"] = {
233339,
},
["Es druida"] = {
233340,
},
["Marcar Almai - Fase 5, activador 1"] = {
233341,
},
["Estabilización"] = {
233342,
247414,
284298,
284739,
284742,
284975,
360173,
435393,
},
["Desaparecer clones"] = {
233347,
269293,
283611,
334281,
339330,
339416,
341336,
341400,
341634,
342037,
344636,
384155,
425859,
448260,
458807,
464572,
472757,
1230703,
},
["Disipar aura - Fuego"] = {
233349,
},
["Verificación de misión"] = {
233350,
233352,
237678,
237679,
286785,
},
["Disipar aura - Arcano"] = {
233351,
},
["Disipar aura - Escarcha"] = {
233353,
},
["Conversación - Eyir JR"] = {
233354,
233846,
233847,
},
["Sigryn - Correr y arrodillarse"] = {
233355,
},
["Sigryn - Borrar JR"] = {
233356,
},
["Sigryn - Bóveda de escape"] = {
233357,
},
["Alfombra voladora con entramado Ley"] = {
233364,
},
["Reiniciar computadora"] = {
233369,
},
["Barril de pólvora con fuga"] = {
233370,
},
["Mirada de Aman'thul"] = {
233373,
233378,
},
["Mirada de Aman'Thul"] = {
233375,
233377,
},
["Prerrequisito de fase - Vidente de runas"] = {
233381,
},
["Brebaje vil"] = {
233384,
233385,
243641,
},
["Ejército extraño"] = {
233386,
233387,
},
["Destello de luz"] = {
233391,
234319,
460918,
},
["Caballo extraño"] = {
233392,
},
["Protección mítica"] = {
233393,
},
["Arma de runas potenciada"] = {
233394,
},
["Furia de Gul'dan"] = {
233398,
},
["Eliminar Contaminación vil"] = {
233399,
239147,
},
["Aluvión vil"] = {
233405,
233407,
251322,
251323,
465606,
465607,
},
["Último baile"] = {
233412,
},
["Barril de cerveza - Activador periódico"] = {
233418,
},
["Guadaña ósea"] = {
233420,
233423,
},
["Dispersión de energía arcana"] = {
233424,
237271,
},
["Barrido de guadaña"] = {
233426,
},
["Fase de muerte - Vidente de runas"] = {
233427,
},
["Golpes gélidos"] = {
233429,
233520,
233548,
233553,
},
["Tormento insoportable"] = {
233430,
243324,
},
["Plumas calcificadas"] = {
233431,
233432,
233435,
},
["Prerrequisito de fase - Drekirjar"] = {
233437,
},
["Aplicar antídoto"] = {
233438,
},
["[DNT] Cosméticos de Viltótem"] = {
233439,
},
["Humo eléctrico"] = {
233440,
233442,
},
["Cabeza parlante de Kalec - Primera oleada completa"] = {
233445,
},
["Reformación oscura"] = {
233449,
},
["Activar Minerva"] = {
233450,
237673,
},
["Invocar Barrica de brebaje de tormenta"] = {
233452,
},
["Barrica de brebaje de tormenta"] = {
233453,
235818,
237331,
},
["Fase de muerte - Drekirjar"] = {
233454,
},
["Mirada de Sargeras"] = {
233457,
258068,
},
["Battle Pet Companion Resummon"] = {
233470,
233471,
},
["Ira de Kruul"] = {
233472,
237381,
237382,
},
["Resguardo sagrado"] = {
233473,
234682,
240521,
},
["Azote del Corruptor vil"] = {
233474,
},
["Gesta de muerte"] = {
233480,
233501,
233793,
234400,
},
["Arrojar libro"] = {
233489,
316716,
473512,
1239289,
},
["Crédito de muerte: Hablar con Maximilian"] = {
233491,
},
["Devolver poder"] = {
233492,
},
["Crédito de muerte: Arrodíllate ante Maximilian"] = {
233493,
},
["Aflicción inestable - Contagio"] = {
233494,
285149,
},
["Marcador de cronoviaje de las brumas"] = {
233495,
233840,
},
["Rastreador de muerte"] = {
233500,
},
["Sobrecargar generadores de motor"] = {
233505,
},
["Teletransporte - Torre de Xylem"] = {
233510,
},
["Conversación: Convertirse en campeón"] = {
233513,
},
["Cenizas aplastantes"] = {
233515,
233516,
233519,
},
["Barril rodante - Cosmético"] = {
233517,
},
["Aliento de Brebaje de tormenta"] = {
233521,
},
["Visual de Teletransportado adentro"] = {
233522,
},
["Escalada"] = {
233523,
263817,
388277,
},
["Cuerda de paracaídas"] = {
233525,
},
["Ciénaga torrencial"] = {
233526,
233530,
},
["Pongámonos raros de verdad"] = {
233527,
233536,
},
["Conversation - Part II"] = {
233528,
},
["Devolución de poder"] = {
233531,
233533,
233552,
},
["Cancel Aura Stack (Override Points)"] = {
233532,
},
["Llamada de la sirena"] = {
233535,
},
["Sostener libro"] = {
233538,
338341,
},
["¡BUM!"] = {
233546,
448529,
448608,
448625,
473747,
},
["Canalización de las sombras"] = {
233549,
246434,
264838,
306886,
323849,
329651,
},
["Interacción"] = {
233554,
243909,
265713,
266291,
268294,
270234,
271444,
274094,
274158,
274486,
274512,
275855,
282066,
282076,
282185,
282402,
283114,
287191,
304602,
304855,
309682,
310211,
385007,
},
["Activar Pilón"] = {
233555,
},
["Matriz corrupta"] = {
233556,
},
["Noromonde aparece"] = {
233557,
},
["Invocar a clon durmiente"] = {
233561,
},
["Clonar jugador"] = {
233562,
255571,
255572,
255573,
262594,
},
["Champiñón extraño"] = {
233565,
459684,
},
["Incitar pánico"] = {
233568,
233569,
233570,
237178,
},
["Aplicación de Raíz de maná"] = {
233571,
},
["Ola gélida 01 - Misil 07"] = {
233574,
},
["Ola gélida 01 - Misil 08"] = {
233575,
},
["Ola gélida 01 - Misil 09"] = {
233576,
},
["Conjunto: Armadura de anillas de Gladiador infame"] = {
233578,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador infame"] = {
233580,
},
["Envuelto en llamas"] = {
233581,
233582,
251974,
},
["Actualización de misión"] = {
233587,
239329,
},
["Conjunto: Equipo de placas de tinieblas de Gladiador infame"] = {
233588,
},
["Detonación de Llamarada vil"] = {
233593,
},
["Disfraz de cabeza de dragón rojo"] = {
233594,
},
["Piedra de alma de Natonocturno"] = {
233595,
233621,
235223,
},
["Disfraz de cuerpo de dragón rojo"] = {
233598,
},
["Disfraz de cola de dragón rojo"] = {
233599,
},
["Inmunidad a Incitar pánico"] = {
233600,
},
["Infusión de poder vil"] = {
233601,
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
["Visual de objeto: máscara de Katoom"] = {
233616,
},
["Conjunto: Armadura de piel de hierro de Gladiador severo"] = {
233617,
233655,
},
["Conjunto: Armadura de cuero de Gladiador severo"] = {
233618,
233656,
},
["Almas para la Piedra de alma: Marcar Piedra de alma"] = {
233619,
},
["Almas para la Piedra de alma: Misil de almas"] = {
233622,
},
["Conjunto: Equipo de placas de Gladiador severo"] = {
233624,
233657,
},
["Conjunto: Armadura de cota guarnecida de Gladiador severo"] = {
233625,
233658,
},
["Tess está cerca"] = {
233627,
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
["Invocar a Tess"] = {
233637,
291975,
291976,
292216,
292457,
292467,
292468,
428720,
428722,
},
["Invocar a Lilian"] = {
233638,
273875,
},
["Lilian está cerca"] = {
233639,
},
["Limpieza completa"] = {
233640,
},
["Comandante de Legión caída"] = {
233641,
},
["Costa Quebrada - Proc de asistencia"] = {
233642,
},
["Renovación vilnata"] = {
233645,
},
["Crédito - Torvald encontrado"] = {
233646,
},
["Excavador"] = {
233647,
},
["Ira vilnata"] = {
233648,
},
["Naxxy"] = {
233649,
},
["Petrhogar"] = {
233650,
},
["Cosmético - Canalización de bola vil"] = {
233661,
},
["Barrera glacial"] = {
233667,
},
["Volar abajo al Fuerte Torre oscura"] = {
233668,
},
["Noche de cena"] = {
233669,
233671,
233676,
},
["Vulnerable al fuego"] = {
233672,
},
["Guardián de lo alto de la rampa"] = {
233678,
},
["Residuo arcano"] = {
233681,
233682,
233683,
1214089,
1282053,
},
["Disolver teletransporte"] = {
233684,
},
["Anular color de barra de energía"] = {
233685,
272625,
272626,
272627,
272830,
284225,
284429,
290273,
290392,
290536,
292658,
299970,
301659,
301660,
301661,
321255,
341160,
360944,
388184,
},
["Invocar Elemental de escarcha pequeño - Ola 03"] = {
233686,
},
["Ola gélida 03 - Misil 01"] = {
233687,
},
["Ola arcana 03 - Misil 04"] = {
233934,
},
["Invocar Elemental de escarcha grande - Ola 03"] = {
233688,
},
["Ola gélida 03 - Misil 02"] = {
233689,
},
["Ola gélida 03 - Misil 03"] = {
233691,
},
["Ola gélida 04 - Misil 03"] = {
233692,
233715,
},
["Ola gélida 05 - Misil 03"] = {
233694,
},
["Ola gélida 06 - Misil 03"] = {
233695,
},
["Invocar Elemental de escarcha - Ola 04"] = {
233711,
233712,
},
["Ola gélida 04 - Misil 01"] = {
233713,
},
["Ola gélida 04 - Misil 02"] = {
233714,
},
["Ola gélida 04 - Misil 04"] = {
233716,
},
["Ola gélida 04 - Misil 05"] = {
233717,
},
["Ola gélida 04 - Misil 06"] = {
233718,
},
["Ola gélida 04 - Misil 07"] = {
233720,
},
["Ola gélida 04 - Misil 08"] = {
233721,
},
["Bomba viva mejorada"] = {
233727,
233728,
233742,
233787,
233788,
},
["Saltar a Salones del valor"] = {
233729,
233730,
},
["Guía de Eyir"] = {
233731,
233869,
},
["Invocar sirviente"] = {
233734,
233776,
239505,
241445,
395674,
},
["Transformar: Reina"] = {
233735,
233745,
},
["Código de autodestrucción A"] = {
233736,
},
["Código de autodestrucción B"] = {
233738,
},
["Activar Fallo"] = {
233749,
},
["Armadura Plumahierro"] = {
233752,
},
["Guardia celestial"] = {
233754,
234081,
},
["Arrebatar arma"] = {
233759,
},
["Saeta glacial"] = {
233760,
259324,
},
["Invocar Elemental de escarcha grande - Ola 05"] = {
233761,
},
["Ola gélida 05 - Misil grande"] = {
233762,
},
["Invocar Ira de escarcha"] = {
233763,
},
["Invocar Elemental de escarcha pequeño - Ola 05"] = {
233764,
},
["Control de brumas"] = {
233765,
233766,
233954,
},
["Ola gélida 05 - Misil pequeño - Norte"] = {
233767,
},
["Ola gélida 05 - Misil pequeño - Sur"] = {
233768,
},
["Ola gélida 05 - Misil pequeño - Este"] = {
233769,
},
["Ola gélida 05 - Misil pequeño - Oeste"] = {
233770,
},
["Invocar Chispas de escarcha"] = {
233771,
},
["Invocar jefe final - Ola 05"] = {
233772,
},
["Ola gélida 05 - Misil 01"] = {
233773,
},
["Desdispersar"] = {
233774,
},
["Quitar barril de pólvora con fuga"] = {
233775,
},
["Asalto de fuego vil"] = {
233777,
233778,
240517,
240819,
240823,
243117,
245376,
245377,
252502,
252503,
},
["Conversación - Grito de Tótem de sangre"] = {
233779,
},
["Canalización piromántica"] = {
233780,
},
["Campeones: Invocar vehículo TEST"] = {
233781,
},
["Crédito de muerte - Jefe final encontrado afuera [DNT]"] = {
233789,
},
["Invocar a Eitrigg"] = {
233790,
269222,
277385,
277386,
305920,
},
["Invocar a Lord Darius"] = {
233791,
},
["Ataque"] = {
233794,
270127,
275239,
362880,
431619,
431621,
440058,
447188,
1216716,
1267030,
1267039,
1318590,
1318591,
1318592,
},
["El regalo del profeta"] = {
233796,
},
["Crédito de muerte: Congregar a las tropas"] = {
233802,
234540,
234541,
},
["Añadir fuego - Ola 05 - Devolver misil"] = {
233803,
},
["Teletransportar a la gesta de jefe doble [DNT]"] = {
233804,
},
["Desastroso"] = {
233805,
},
["Jefe de fuego - Reformar"] = {
233806,
},
["Atacar barrera"] = {
233807,
233809,
264330,
264331,
},
["Teletransportar a la gesta de jefe doble gratis [DNT]"] = {
233808,
},
["TEST DNT"] = {
233811,
},
["Cosmético de Desastroso"] = {
233813,
233815,
233819,
},
["Horde War Effort Credit"] = {
233814,
},
["Línea Ley"] = {
233817,
},
["_JKL - Transform suppression test"] = {
233818,
},
["Moco vil corrosivo"] = {
233820,
},
["Controlador de música de Banda de la tumba"] = {
233824,
},
["Raíz de maná"] = {
233829,
},
["Nido ardiente"] = {
233833,
},
["Maximillian de Villanorte"] = {
233834,
233972,
234868,
234870,
234871,
234872,
},
["Activador general 99 a Navarroggs"] = {
233836,
},
["[DNT]Teletransporte: A Navarrogg"] = {
233837,
},
["Fractura de línea Ley"] = {
233841,
},
["Basura"] = {
233842,
324354,
1253980,
},
["Clones a la cueva"] = {
233843,
},
["Convocación"] = {
233844,
243486,
251542,
},
["Transformar - Sigryn normal"] = {
233848,
},
["Infección virulenta"] = {
233850,
},
["Eitrigg"] = {
233853,
234904,
234905,
234906,
234908,
},
["Lord Darius Crowley"] = {
233854,
},
["Protocolo de purificación"] = {
233856,
234755,
241008,
295293,
295305,
295310,
295317,
295333,
295351,
295363,
299316,
299317,
299318,
299320,
299343,
299346,
316970,
316971,
316972,
319349,
319350,
319351,
349954,
},
["Eitrigg rescatado"] = {
233857,
},
["Explotar Nido de falcosaurio"] = {
233858,
},
["Disipar camuflaje"] = {
233859,
},
["Crédito - Sigryn"] = {
233860,
},
["Sombrero canela"] = {
233861,
},
["Aliento de dragón mejorado"] = {
233862,
233863,
233871,
233880,
237677,
},
["Despacho"] = {
233864,
},
["Bruto Cicatriz espiral - Construir tropa"] = {
233865,
},
["Saltar a Bóveda de Eyir"] = {
233866,
233867,
},
["[DNT] Crédito de muerte - Gesta de jefe doble completo"] = {
233870,
},
["Guerrero tótem siniestro - Construir tropa"] = {
233875,
},
["Conversación - Fin JR"] = {
233876,
},
["Haz vinculante"] = {
233877,
233878,
240628,
},
["[DNT]Teletransporte: Fuera de gesta de jefe doble"] = {
233879,
},
["Disco ígneo - Pista"] = {
233884,
},
["Niebla de los kvaldir"] = {
233887,
240172,
},
["Priest Mount Scenario"] = {
233888,
},
["Invocar kvaldir"] = {
233891,
240175,
},
["Rabioso kvaldir"] = {
233892,
},
["Pata de conejo de la suerte"] = {
233893,
},
["Oscuridad sofocante"] = {
233894,
233895,
233901,
422393,
449217,
1286944,
1286947,
1286954,
1286955,
1286958,
1300247,
1302949,
1302951,
1303165,
1303392,
1310730,
},
["Lord Darius rescatado"] = {
233896,
},
["Suelo protegido"] = {
233897,
},
["Aplastar cucaracha - Aura"] = {
233898,
},
["Pisotear cucaracha"] = {
233899,
},
["Detonación infernal"] = {
233900,
},
["Cabeza parlante de Kalec - Segunda oleada de fuego completa"] = {
233904,
},
["Cabeza parlante de Kalec - Cuarta oleada de fuego completa"] = {
233905,
},
["Cabeza parlante de Kalec - Segunda oleada de escarcha completa"] = {
233906,
},
["Cabeza parlante de Kalec - Cuarta oleada de escarcha completa"] = {
233907,
},
["Cabeza parlante de Kalec - Segunda oleada arcana completa"] = {
233908,
},
["Cabeza parlante de Kalec - Cuarta oleada arcana completa"] = {
233909,
},
["Invocar Elemental arcano - Ola 01"] = {
233910,
},
["Ola arcana 01 - Misil 01"] = {
233911,
},
["Arcane Wave 01"] = {
233912,
},
["Arcane Wave 02"] = {
233913,
},
["Arcane Wave 03"] = {
233914,
},
["Arcane Wave 04"] = {
233915,
},
["Arcane Wave 05"] = {
233916,
},
["Ola arcana 01 - Misil 02"] = {
233918,
},
["Ola arcana 01 - Misil 03"] = {
233919,
},
["Ola arcana 01 - Misil 04"] = {
233920,
},
["Ola arcana 01 - Misil 05"] = {
233921,
},
["Ola arcana 01 - Misil 06"] = {
233922,
},
["Poder arcano"] = {
233924,
290038,
321739,
343208,
374736,
452548,
},
["Deflagración arcana"] = {
233926,
262962,
277012,
303777,
376831,
386133,
394411,
405062,
406554,
414381,
424314,
461508,
1252448,
1261262,
1270609,
1270610,
1278269,
1285445,
1285450,
1293828,
},
["Invocar Elemental arcano - Ola 02"] = {
233927,
},
["Ola arcana 02 - Misil 01"] = {
233928,
},
["Invocar Elemental arcano - Ola 03 - Pequeña"] = {
233929,
},
["Invocar Elemental arcano - Ola 03 - Grande"] = {
233930,
},
["Ola arcana 03 - Misil 01"] = {
233931,
},
["Ola arcana 03 - Misil 02"] = {
233932,
},
["Ola arcana 03 - Misil 03"] = {
233933,
},
["Ola arcana 03 - Misil 05"] = {
233935,
},
["Invocar Elemental arcano - Ola 04"] = {
233936,
},
["Ola arcana 04 - Misil 01"] = {
233937,
},
["Ola arcana 04 - Misil 02"] = {
233938,
},
["Invocar Elemental arcano - Ola 05"] = {
233939,
},
["Ola arcana 05 - Misil 01"] = {
233940,
},
["Dominio de lo arcano"] = {
233941,
},
["Dominio de fuego"] = {
233942,
},
["Dominio de escarcha"] = {
233943,
},
["Teletransporte: Las Mil Agujas"] = {
233947,
},
["Prisión de luz - Disolver"] = {
233948,
},
["Llamar a kvaldir"] = {
233949,
233967,
233969,
234652,
},
["Convocar al trabajo"] = {
233951,
},
["Potenciación de matriz"] = {
233961,
},
["Invocar Guardia de honor"] = {
233968,
},
["Kam Xi'raff"] = {
233978,
233997,
281457,
},
["Saltar a los Pantalanes"] = {
233982,
233985,
233988,
},
["Angustia resonante"] = {
233983,
},
["Escena: Llega Mephistroth"] = {
233986,
},
["Marcar kvaldir"] = {
233987,
233990,
233991,
},
["Invocar llaves"] = {
233989,
},
["Desestabilizar portales"] = {
233993,
},
["Cabeza parlante de Kalec - Primer disco completo"] = {
233998,
},
["Cabeza parlante de Kalec - Dos discos completos"] = {
233999,
},
["Cabeza parlante de Kalec - Todos los discos completos"] = {
234000,
},
["Concentración persistente"] = {
234002,
},
["Expulsión vil"] = {
234003,
234005,
250950,
251326,
269813,
269836,
269838,
269842,
269843,
},
["Energía resonadora - Aura cosmética 01"] = {
234004,
},
["Toque de Sargeras"] = {
234008,
234009,
234012,
234013,
239057,
239058,
239204,
239205,
239206,
239207,
239287,
240827,
240834,
240840,
243280,
243281,
},
["Energía resonadora - Aura cosmética 02"] = {
234010,
},
["Explosión de las sombras"] = {
234011,
234018,
234413,
235391,
236233,
236242,
236278,
241049,
241788,
242913,
242914,
251028,
323780,
323782,
323783,
417694,
418284,
427011,
427014,
427015,
427017,
436360,
441800,
441801,
444351,
444364,
444378,
447949,
447950,
448136,
448142,
460686,
461476,
474228,
474229,
474230,
474233,
1253755,
1253757,
1279186,
1279288,
1317993,
},
["Frostbolt"] = {
234014,
},
["Ráfaga atormentadora"] = {
234015,
},
["Asalto empecinado"] = {
234016,
234039,
234128,
240789,
},
["Energía resonadora - Cosmético - Enviar evento"] = {
234017,
},
["Engendrar Montura arcana"] = {
234020,
},
["Lanzar blasón abisal"] = {
234024,
},
["Forzar lanzamiento de jugador - Invocar montura"] = {
234027,
},
["Favor de Odyn"] = {
234030,
396908,
396909,
},
["Arena Low Health Cooldown Aura"] = {
234031,
},
["Activador de reacción de Arena Filospada"] = {
234032,
},
["Evento de juego de Arena Filospada"] = {
234033,
},
["Sombra de Mephistroth - Cosmético"] = {
234034,
},
["Engendrar Montura de fuego"] = {
234035,
},
["Engendrar Montura de escarcha"] = {
234036,
},
["Viaja al Salón de la orden de los Magos"] = {
234037,
},
["El Ojo de Odyn se posa sobre ti"] = {
234040,
},
["Remanente de corrupción"] = {
234041,
},
["Avatar de Odyn"] = {
234043,
234044,
},
["Attack Ping"] = {
234050,
},
["Salva de flechas"] = {
234051,
234058,
},
["Crédito de muerte - Pantanal encontrado [DNT]"] = {
234056,
},
["Caos desatado"] = {
234057,
234059,
234062,
239482,
275144,
275147,
275148,
347461,
347462,
},
["Enviar activador"] = {
234064,
},
["Aliado de Odyn"] = {
234070,
},
["Ruptura de realidades"] = {
234074,
234085,
234090,
235413,
235471,
235572,
236419,
239132,
239152,
},
["Salto tronaforjado"] = {
234086,
234091,
234092,
234093,
234096,
234097,
234098,
234099,
234100,
},
["Confrontado"] = {
234095,
},
["Reprimenda espinosa"] = {
234106,
234108,
},
["Vergüenza"] = {
234109,
282115,
},
["Peso del poder"] = {
234119,
234121,
234327,
451035,
451049,
},
["Teletransportar a la Costa Quebrada"] = {
234123,
},
["Hendidura profunda"] = {
234129,
},
["Viajar a Stratholme"] = {
234130,
},
["A casa"] = {
234132,
},
["Talla vil"] = {
234133,
234135,
238310,
},
["Aturdimiento vil"] = {
234136,
},
["AI Cast AoE"] = {
234139,
280221,
280224,
280226,
280231,
280233,
280234,
280235,
280237,
280242,
280247,
280266,
280272,
280281,
280648,
280649,
280650,
280651,
280652,
280994,
280997,
280999,
281002,
281004,
281005,
281006,
281010,
281016,
281017,
281018,
281019,
281020,
413834,
413896,
413900,
428461,
428785,
428793,
430475,
445785,
448180,
1226424,
1253645,
1258596,
1258854,
1258863,
1266559,
1266988,
1286838,
1308373,
1308374,
1308397,
1321603,
1326068,
},
["Banda: final de Gul'dan"] = {
234147,
},
["No puede interactuar"] = {
234151,
},
["Hacer explotar babosa - Aura"] = {
234156,
},
["Shwayder Test"] = {
234159,
234164,
},
["Fase normal"] = {
234160,
},
["Prueba de arte técnico"] = {
234162,
},
["Pisotear babosa"] = {
234163,
},
["Set Target to Normal Phase"] = {
234166,
},
["Invocar Nave Velas negras"] = {
234173,
234174,
234201,
},
["Teletransportar desde nave Velas negras"] = {
234176,
},
["Intro Start"] = {
234181,
},
["Toga de cultor Crepuscular"] = {
234182,
},
["Azsuna 01 - Actualización"] = {
234183,
},
["Capucha de cultor Crepuscular"] = {
234184,
},
["Manto de cultor Crepuscular"] = {
234185,
},
["Congregación de los valarjar"] = {
234187,
},
["Fuera del charco"] = {
234190,
},
["Indulto"] = {
234193,
355459,
},
["Escupitajo helado"] = {
234194,
271858,
275973,
277826,
341883,
},
["7.2 Broken Shore - Hub - Mage - Flavor - Hammer NPC (JAK)"] = {
234197,
},
["Montar hipogrifo"] = {
234200,
234209,
332635,
},
["_JKL - Test Visual Placer"] = {
234202,
},
["Invocación infernal"] = {
234206,
234210,
235029,
},
["7.2 Class Hall - Maximillian of Northshire - Acquisition - Kickoff Mail"] = {
234211,
234212,
},
["Dummy string ID"] = {
234223,
},
["Sobrecargar energía"] = {
234224,
239157,
},
["Escudero, clase peón"] = {
234227,
},
["Crédito de muerte: Progreso de entrenamiento de escuderos - 5"] = {
234228,
},
["Regresar a casa"] = {
234229,
272495,
272496,
},
["Ping Beholder"] = {
234232,
},
["Catgar"] = {
234234,
},
["Trabajador de Forja vil - Elegir"] = {
234238,
},
["Brann Response"] = {
234255,
},
["Piedra de la muerte potenciada"] = {
234258,
234260,
},
["Seguidor: Maximillian de Villanorte"] = {
234259,
},
["Plataforma de salida"] = {
234261,
234262,
},
["Armadura derretida"] = {
234264,
242217,
242219,
401399,
403782,
},
["Seguidora: Almai"] = {
234265,
},
["Tormenta ciclónica"] = {
234266,
234271,
234272,
},
["Embelesado"] = {
234268,
253996,
},
["Llama hambrienta"] = {
234269,
234284,
234285,
},
["Viaja a la Costa Quebrada en cometa"] = {
234273,
},
["Invocar Cometa de Tak-Tak (TO Costa Quebrada)"] = {
234274,
},
["Estado de llamamiento"] = {
234276,
},
["Efecto de Suelo sagrado"] = {
234277,
234279,
},
["Infusión de luz"] = {
234281,
235213,
235214,
240218,
241315,
242621,
250389,
253093,
253098,
253099,
356717,
458213,
1230304,
1258661,
1266837,
},
["Protección contra lo arcano"] = {
234287,
373291,
373293,
373295,
393089,
395154,
},
["Visión oscura"] = {
234288,
310195,
},
["Canal de las sombras"] = {
234289,
1308656,
},
["Carne en polvo"] = {
234290,
},
["Navaja de almas"] = {
234292,
234293,
236010,
338088,
},
["Lluvia de armagedón"] = {
234295,
234309,
234310,
240832,
},
["Ping Warlock"] = {
234296,
},
["Puño de Justicia"] = {
234299,
},
["Sacudida enérgica"] = {
234303,
},
["Conversación: Revelada"] = {
234304,
},
["Salto pardo"] = {
234305,
234361,
234365,
234371,
},
["Posesión oscura"] = {
234312,
333360,
},
["Garrastrofóbico"] = {
234313,
},
["Llamar a \"Precioso\""] = {
234314,
234315,
},
["Invocar Guardián - Vindicador Dran'aan"] = {
234321,
},
["Vindicador Dran'aan"] = {
234322,
},
["Gesta completa"] = {
234324,
286662,
342657,
1286378,
},
["Teletransportar a la costa"] = {
234325,
234328,
},
["Centro vil - Cosmético"] = {
234331,
},
["Invocar Guardián - Fiona Fosormenta"] = {
234333,
},
["Invocar Guardián - Vindicadora Edhri"] = {
234334,
},
["Invocar Guardián - Kralgon Barbaluz"] = {
234335,
},
["Invocar Guardián - Phillip Fosormenta"] = {
234336,
},
["Invocar Guardián - Thelsia Testarroble"] = {
234337,
},
["Invocar Guardián - Rasean Infraluz"] = {
234338,
},
["Invocar Guardián - Alawa Sabioestribo"] = {
234339,
},
["Invocar Guardián - Guldek Petroescudo"] = {
234340,
},
["Invocar Guardián - Nalenn Atracacorazones"] = {
234341,
},
["Invocar Guardián - Melhen Iraluz"] = {
234342,
},
["Invocar Guardián - Tayen Lomoacero"] = {
234343,
},
["Alawa Sabioestribo"] = {
234344,
},
["Fiona Fosormenta"] = {
234345,
},
["VPP Phasing"] = {
234347,
},
["Misil de erupción vil"] = {
234348,
234381,
},
["Guldek Petroescudo"] = {
234349,
},
["Kralgon Barbaluz"] = {
234350,
},
["Prueba periódica de lava"] = {
234351,
},
["Melhen Iraluz"] = {
234352,
},
["Nalenn Atracacorazones"] = {
234353,
},
["Phillip Fosormenta"] = {
234354,
},
["Rasean Infraluz"] = {
234355,
},
["Tayen Lomoacero"] = {
234356,
},
["Thelsia Testarroble"] = {
234357,
},
["Vindicadora Edhri"] = {
234358,
},
["Mirada de Illidan"] = {
234359,
234393,
},
["Telégrafo de erupción vil"] = {
234366,
234367,
234368,
},
["Retirar a Fiona Fosormenta"] = {
234372,
},
["Retirar a Kralgon Barbaluz"] = {
234373,
},
["Retirar a Phillip Fosormenta"] = {
234374,
},
["Retirar a Thelsia Testarroble"] = {
234375,
},
["Retirar a Vindicador Dran'aan"] = {
234376,
},
["Retirar a Vindicadora Edhri"] = {
234377,
},
["Fijación voraz"] = {
234378,
},
["Ensañamiento voraz"] = {
234379,
},
["Activador periódico vil"] = {
234380,
234383,
234386,
},
["Misil periódico de lava"] = {
234384,
234387,
},
["Mordida consuntiva"] = {
234385,
},
["Cosmético - Haz terráqueo"] = {
234403,
},
["Piedra en polvo"] = {
234404,
},
["Fisura sagrada"] = {
234408,
},
["Bomba oscura"] = {
234409,
234411,
},
["Abrir jaula de Legión"] = {
234410,
},
["Cosmético - Canal de Elemental de tierra"] = {
234412,
},
["Cosmético - Canal de Elemental de agua"] = {
234414,
},
["Permitir intercambio de talentos"] = {
234415,
},
["Lluvia del Destructor"] = {
234417,
234418,
236674,
240396,
241036,
241039,
241040,
},
["Convertido en escudero"] = {
234419,
},
["Liberar ciudadano de Suramar"] = {
234420,
},
["Mirada inquisidora"] = {
234425,
234426,
234427,
},
["Cosmético - Sanación"] = {
234429,
},
["Cosmético - Canalización de rayo de fuego"] = {
234430,
234436,
240108,
},
["Cosmético - Canalización de rayo de agua"] = {
234431,
},
["Cosmético - Canalización de rayo de tierra"] = {
234433,
},
["[DNT] Crédito de muerte - Huevo de gusano vil"] = {
234435,
},
["Crédito de muerte: Progreso de entrenamiento de escuderos - 10"] = {
234438,
},
["Crédito de muerte: Progreso de entrenamiento de escuderos - 20"] = {
234439,
},
["Barrido de las sombras"] = {
234440,
234441,
234920,
234922,
238315,
257317,
443837,
},
["Crédito de muerte: Entrenamiento de escuderos - Subir nivel a Aprendiz"] = {
234442,
},
["Crédito de muerte: Entrenamiento de escuderos - Subir nivel a Oficial"] = {
234443,
},
["Crédito de muerte: Entrenamiento de escuderos - Subir nivel a Cabo segundo"] = {
234444,
},
["Carga arrasadora"] = {
234446,
234451,
267408,
272732,
1240060,
1240108,
1240109,
1240114,
1241360,
1241361,
1241362,
1241363,
},
["Navegando"] = {
234449,
1261691,
1261791,
1261792,
},
["Pisotón arrasador"] = {
234454,
},
["Escudero, clase aprendiz"] = {
234455,
},
["Escudero, clase oficial"] = {
234456,
},
["Entrenamiento de escuderos"] = {
234457,
},
["Día de bote"] = {
234458,
},
["Visual de navegación"] = {
234460,
},
["Garras psíquicas"] = {
234461,
},
["Velen - Visual"] = {
234462,
},
["Golpe fulminante"] = {
234472,
234473,
},
["Infernal Spike Protection Aura"] = {
234475,
},
["Retirar a Alawa Sabioestribo"] = {
234477,
},
["Retirar a Guldek Petroescudo"] = {
234478,
},
["Retirar a Melhen Iraluz"] = {
234479,
},
["Retirar a Nalenn Atracacorazones"] = {
234480,
},
["Retirar a Rasean Infraluz"] = {
234481,
},
["Retirar a Tayen Lomoacero"] = {
234482,
},
["Rugido de escopeta"] = {
234489,
234492,
},
["Rayo de fuego vil"] = {
234497,
237865,
242355,
251044,
340760,
342534,
423464,
},
["Interrogación vil"] = {
234498,
},
["Launch Val'sharah DS Scenario"] = {
234499,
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
["Engendro vil"] = {
234516,
},
["Invocar Murciélago vil (a Tumba de Sargeras)"] = {
234519,
},
["Escudero, primera clase"] = {
234522,
},
["Crédito para quedárselo"] = {
234524,
},
["Invocar NPC Murciélago vil (A Tumba de Sargerus)"] = {
234525,
},
["Hacia arriba"] = {
234526,
},
["Activar grupo de engendración"] = {
234530,
},
["Congregar a las tropas"] = {
234538,
241055,
241056,
},
["Elección: Pícaro"] = {
234551,
},
["Elegir Salón de la orden"] = {
234552,
},
["Elección: Mago"] = {
234553,
},
["Cancelar: Invocar murciélago vil (a Tumba de Sargeras)"] = {
234554,
},
["Prole infinita"] = {
234555,
},
["Espíritu de paradoja"] = {
234556,
},
["Elección: Guerrero"] = {
234557,
},
["Elección: Sacerdote"] = {
234558,
},
["Poción de sanación insular"] = {
234564,
},
["Activador de área lunar"] = {
234565,
},
["Disco flotante de rakeeshi"] = {
234567,
234569,
},
["Cosmético - Senda de Cenarius"] = {
234568,
},
["Elección: Paladín"] = {
234570,
},
["Cosmético - Tranquilidad"] = {
234571,
},
["Cosmético - Canal arcano"] = {
234572,
},
["Cosmético - Aspecto de portal"] = {
234574,
},
["Unbeleyvable Cleanup"] = {
234575,
},
["Elección: Chamán"] = {
234576,
},
["Cosmético - Pared arcana - Visual"] = {
234577,
},
["Elección: Cazador de demonios"] = {
234578,
},
["Visual de runa (Rux)"] = {
234579,
},
["Teletransportar a nave"] = {
234580,
251381,
},
["Choque de tierra (Prueba: pequeña)"] = {
234581,
},
["Choque de tierra (Prueba: intermedia)"] = {
234582,
},
["Choque de tierra (Prueba: grande)"] = {
234583,
},
["Choque de tierra (Prueba: Final)"] = {
234584,
},
["Permanent Feign Death (Desaturate, Fel Dissolve)"] = {
234586,
},
["Activador de área lunar menguante"] = {
234587,
},
["Francotirador paciente"] = {
234588,
234610,
},
["Visual de runa (Zrul)"] = {
234589,
},
["Visual de runa (Talar)"] = {
234591,
},
["Montar transporte"] = {
234592,
245787,
268991,
269037,
269046,
272623,
278429,
278430,
278544,
278554,
278560,
278566,
278581,
278585,
278596,
278611,
278618,
278622,
278628,
278640,
278646,
278648,
278649,
278652,
278653,
279988,
279999,
},
["Visual de runa (Dregla)"] = {
234594,
},
["Elección: Druida"] = {
234596,
},
["CooldownAll"] = {
234597,
},
["Talismán con inscripción"] = {
234598,
},
["Elección: Cazador"] = {
234599,
},
["Elección: Monje"] = {
234600,
},
["Elección: Brujo"] = {
234603,
},
["Elección: Caballero de la muerte"] = {
234604,
},
["7.1 Tavern District Peaceful Phase"] = {
234608,
},
["7.1 Tavern District Attack Phase"] = {
234609,
},
["Atracador vil - Fase de prueba"] = {
234612,
},
["Visual de runa (Taam)"] = {
234613,
},
["Visual de runa (Cyiq)"] = {
234615,
},
["Tomar Atracador vil"] = {
234616,
234624,
234625,
234627,
234640,
},
["Visual de runa (Xiur)"] = {
234617,
},
["Visual de runa (Igannok)"] = {
234618,
},
["Soplo de humo"] = {
234620,
},
["Ventilación"] = {
234633,
234698,
310648,
310649,
},
["¡A jugar!"] = {
234638,
},
["Desaparición de cachorros adoptados"] = {
234641,
},
["La Costa Quebrada (teletransporte)"] = {
234642,
235553,
},
["Obtención de azerita"] = {
234643,
271605,
277098,
277099,
277100,
277101,
277102,
277103,
277104,
281037,
},
["Acercamiento de bote"] = {
234645,
},
["Trampa de huesopúa"] = {
234646,
244908,
},
["Carpintería naval"] = {
234647,
},
["Teletransporte a cripta mogu"] = {
234649,
250613,
},
["Comenzar misión"] = {
234651,
},
["Resolución de Saruan"] = {
234653,
},
["Reproducir escena - Nave de la Legión de Val'sharah"] = {
234656,
},
["Activador de área lunar - Lado oscuro"] = {
234657,
},
["Aura: Eliminación de guardián"] = {
234658,
236227,
},
["Activador de área lunar - Lado oscuro menguante"] = {
234659,
},
["Haz aterrador"] = {
234660,
},
["El lado iluminado de la Luna"] = {
234664,
},
["Desbloqueo de atributo de artefacto"] = {
234667,
234681,
},
["El lado oscuro de la Luna"] = {
234668,
239306,
239307,
},
["Adquirir regalo"] = {
234670,
234679,
},
["Efecto de puerta - Cosmético"] = {
234671,
},
["Pisotón abisal"] = {
234672,
234673,
234674,
234675,
1291508,
},
["Cancelar/Completar escena - Desbloqueo de atributo de artefacto"] = {
234684,
},
["Seguidor: Eitrigg/Darius"] = {
234688,
},
["Ruptura de las sombras"] = {
234694,
322564,
322566,
322571,
424493,
431299,
},
["Asalto de Val'sharah - Conversación"] = {
234697,
},
["Reproducir escena - Desbloqueo de artefacto de Maximillian"] = {
234706,
},
["Motivos ocultos de Rammal"] = {
234710,
234711,
},
["Caída vil"] = {
234718,
},
["Puesto de avanzada"] = {
234719,
234727,
235088,
292067,
},
["Regata"] = {
234720,
234721,
},
["¡Fiesta de barcos!"] = {
234722,
},
["Truco de barco genial"] = {
234726,
},
["Aniquilación arcana"] = {
234728,
242386,
242394,
245263,
245265,
272927,
272929,
272930,
272931,
},
["Conjunto: Armadura de anillas de gladiador orgulloso"] = {
234729,
234753,
},
["Haz ruido"] = {
234730,
},
["Carga de profundidad de celebración"] = {
234731,
},
["Conjunto: Armadura de pellejo de dragón de gladiador orgulloso"] = {
234732,
234754,
},
["Conjunto: conjunto de placas de tinieblas de Gladiador orgulloso"] = {
234733,
234757,
},
["Polvo desvanecedor prestado"] = {
234734,
234778,
234779,
},
["Conjunto: Armadura de tejido vil de gladiador orgulloso"] = {
234735,
234759,
},
["Cuasisigilo"] = {
234736,
},
["Aura de efectos de ritual"] = {
234737,
},
["Conjunto: Armadura de piel de hierro de gladiador orgulloso"] = {
234738,
234760,
},
["Conjunto: Armadura de cuero de gladiador orgulloso"] = {
234739,
234766,
},
["Disco volador"] = {
234740,
238602,
},
["Portal: Zarzal carmesí (teletransporte)"] = {
234742,
},
["Efecto de portal: Zarzal carmesí"] = {
234743,
},
["Portal: Zarzal carmesí"] = {
234744,
},
["Disco volador de rakeeshi"] = {
234745,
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
["Gigante"] = {
234758,
456648,
459050,
459054,
459059,
472185,
1232624,
},
["Caparazón huesudo"] = {
234763,
},
["Ritual sagrado - Cosmético"] = {
234772,
},
["Crédito - Tienda de varita"] = {
234773,
},
["Dinomojo"] = {
234781,
},
["Ritual sagrado - Cosmético (lanzamiento corto)"] = {
234782,
},
["Aliento flamígero pequeño"] = {
234785,
},
["Administrador de seguidor"] = {
234787,
},
["Invocar Barredores"] = {
234788,
234789,
},
["A mi lado"] = {
234795,
234796,
},
["Visual de Biescarcha"] = {
234799,
},
["Salto celestial - Cosmético"] = {
234800,
},
["Drenaje de energía vil"] = {
234806,
},
["Ojos del tormento"] = {
234810,
234811,
},
["Soledad oscura"] = {
234817,
234819,
234824,
234830,
},
["Ascuas enfurecidas"] = {
234825,
234826,
},
["Rastreador de evento de oleada"] = {
234828,
},
["Inicio de evento de oleada"] = {
234829,
},
["Teletransporte de globo"] = {
234831,
},
["Evento de oleada completo"] = {
234840,
243066,
243067,
243068,
},
["Aliento moribundo de Maraad"] = {
234848,
234862,
340458,
340459,
388018,
388019,
},
["Alzamiento esquelético"] = {
234860,
},
["Jarod Climb Tower Conversation"] = {
234861,
},
["Jarod - Eliminar teniente - Conversación"] = {
234863,
},
["Conversación de transporte de nave de Cenarius"] = {
234865,
},
["Cosmético - Garra relámpago"] = {
234866,
},
["Chispa del Titán oscuro"] = {
234873,
239309,
242883,
},
["Succión necrótica"] = {
234874,
347062,
},
["Abrazo de la muerte"] = {
234876,
333875,
334728,
334729,
346599,
347102,
1250542,
1251597,
1251601,
1251792,
1251793,
1251794,
1251889,
1251996,
1252018,
1252634,
1299396,
},
["Desgracia de las sombras"] = {
234877,
236615,
},
["Conjunto: Armadura de anillas de gladiador tiránico"] = {
234883,
234924,
},
["Conjunto: Armadura de pellejo de dragón de gladiador tiránico"] = {
234887,
234925,
},
["Invocar Inquisidor"] = {
234888,
},
["Ira de los creadores"] = {
234891,
234896,
234917,
235014,
236432,
236433,
237339,
},
["Activar: Zrul"] = {
234900,
},
["Desactivar: Zrul"] = {
234902,
},
["Cosmético - Canal central vil"] = {
234903,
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
["Darius Crowley"] = {
234913,
234914,
234915,
234916,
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
["Invocar globo: Uldum"] = {
234937,
},
["Atraer grulla"] = {
234938,
},
["Marca ardiente cosmética"] = {
234939,
},
["Conjunto: Armadura de seda de gladiador malévolo"] = {
234940,
},
["Esperando un globo"] = {
234941,
},
["Conjunto: Conjunto escamado de Gladiador malévolo"] = {
234942,
},
["Conjunto: Conjunto de placas de Gladiador malévolo"] = {
234943,
},
["Globo: Encontrar jugadores"] = {
234944,
},
["Conjunto: Armadura de piel de hierro de gladiador malévolo"] = {
234945,
},
["Montar en globo"] = {
234947,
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
["Invocación esquelética"] = {
234956,
},
["Invocación de figura sombría"] = {
234957,
},
["Gesta - Escudo pavés"] = {
234958,
},
["Desintegración vil"] = {
234959,
236277,
241589,
},
["Comportamiento grosero"] = {
234965,
},
["Varita disipadora"] = {
234966,
243043,
},
["Activar: Talar"] = {
234967,
},
["Desactivar: Telaar"] = {
234968,
},
["Activar: Rux"] = {
234969,
},
["Desactivar: Rux"] = {
234970,
},
["Activar: Dregla"] = {
234971,
},
["Desactivar: Dregla"] = {
234972,
},
["Activar: Taam"] = {
234973,
},
["Desactivar: Taam"] = {
234974,
},
["Activar: Cyiq"] = {
234975,
},
["Desactivar: Cyiq"] = {
234976,
},
["Activar: Xiur"] = {
234977,
},
["Desactivar: Xiur"] = {
234978,
},
["Activar: Igannok"] = {
234979,
},
["Desactivar: Igannok"] = {
234980,
},
["Abandonar gesta - Portal de salida"] = {
234986,
},
["Invocar globo: Suramar"] = {
234993,
},
["Infusión lunar"] = {
234995,
242543,
},
["Infusión umbría"] = {
234996,
363497,
},
["Iniciar introducción de Costa Quebrada"] = {
234997,
240476,
243588,
},
["Purificación astral"] = {
234998,
},
["Fantasma corpóreo"] = {
234999,
},
["Protección férrea"] = {
235003,
235006,
},
["Esclavizar demonio mejorado"] = {
235004,
235010,
},
["Invocación de jefe esquelético"] = {
235005,
},
["Precio del progreso"] = {
235011,
235012,
1233429,
},
["Invocación de jefe esquelético - 02"] = {
235013,
},
["Melon-colía"] = {
235015,
235016,
},
["Forúnculo en fermentación"] = {
235017,
235018,
},
["Iniciativa del maestro asesino"] = {
235022,
235027,
},
["Baluarte titánico"] = {
235028,
236069,
413024,
413026,
413027,
},
["Invocar a Syaith"] = {
235030,
},
["Demonio prestado"] = {
235031,
},
["Vuelo de introducción"] = {
235032,
},
["Marcar Controlador"] = {
235034,
},
["Guardián quebradizo"] = {
235037,
254702,
},
["Empujar cajón"] = {
235038,
},
["Caricia de X'oni"] = {
235039,
235040,
},
["Látigo doloroso"] = {
235041,
241801,
262656,
},
["Colocación"] = {
235042,
241513,
242610,
251932,
254340,
1221270,
1237328,
1251292,
1251324,
1251325,
},
["Tácticas de manada"] = {
235043,
260224,
321014,
367510,
367511,
469766,
469771,
},
["Lanzamiento de IA - Colocación"] = {
235044,
},
["Restablecer ritual"] = {
235045,
},
["Retroalimentación vil"] = {
235051,
},
["Condensador del emperador"] = {
235053,
235054,
337291,
393039,
},
["Canalización sagrada"] = {
235056,
248351,
301178,
315366,
319931,
428789,
1227023,
1270886,
},
["Singularidad de ruptura"] = {
235058,
235059,
312724,
1226649,
1226710,
},
["Lamer las heridas"] = {
235060,
},
["Taxi"] = {
235063,
235102,
236301,
337456,
350813,
384289,
384300,
384307,
384308,
384309,
397463,
397464,
397465,
397470,
397471,
397491,
397508,
415805,
431393,
431396,
437303,
438477,
1243086,
},
["Can manáfago comiendo"] = {
235068,
235069,
},
["LÁSER DE NAVE"] = {
235073,
235075,
},
["Nave de la Legión"] = {
235074,
241214,
},
["Bombardeo de nave"] = {
235076,
},
["Invocar can"] = {
235079,
256912,
},
["Advertir a los jugadores sobre el Bombardeo vil"] = {
235086,
},
["Bombardero vil - Cosmético - Visual"] = {
235087,
},
["Mortal Strike"] = {
235090,
},
["Energías sombrías"] = {
235091,
},
["Reproducir escena - Nave de la Legión de Stormheim"] = {
235096,
},
["Skorn"] = {
235097,
},
["Invocar globo: Stormheim"] = {
235098,
},
["Dispel Magic"] = {
235101,
},
["Engendración cosmética - Portal de las sombras interno"] = {
235104,
},
["Invocar Aberración"] = {
235108,
},
["Horrores abisales"] = {
235110,
},
["Potenciamiento"] = {
235111,
235115,
251357,
251581,
251586,
257877,
263653,
276223,
276224,
276225,
278427,
280303,
334634,
346298,
407542,
420891,
465339,
469069,
},
["Infernal abrasador"] = {
235112,
},
["Barrera espiritual"] = {
235113,
235620,
235732,
235734,
},
["Portal: La Espira de Dalaran (teletransporte)"] = {
235116,
},
["Efecto de portal: La Espina de Dalaran"] = {
235118,
},
["Invocaciones de diablillo"] = {
235119,
},
["Llama aterradora en erupción"] = {
235120,
},
["Escudo potenciado"] = {
235121,
},
["Asalto de la Legión"] = {
235122,
},
["Invocar Manáfago"] = {
235123,
237854,
285232,
},
["Portal: Espira de Dalaran"] = {
235124,
236231,
},
["Engendrar Fhambar"] = {
235126,
},
["Invocar globo: Altamontaña"] = {
235127,
},
["Vehicle Talk 1"] = {
235128,
},
["Arsenal: Armas de Gladiador malévolo"] = {
235129,
},
["Invocar globo: Azsuna"] = {
235131,
},
["Teletransporte a: Faronaar"] = {
235132,
},
["Arsenal: Armas de Gladiador tiránico"] = {
235134,
235135,
},
["Invocar globo: Bosque Canto de Cristal"] = {
235136,
},
["Arsenal: Armas de Gladiador orgulloso"] = {
235137,
235141,
},
["Venganza de Agatha"] = {
235140,
},
["Arsenal: Armas de Gladiador severo"] = {
235142,
235144,
},
["Geist - Colgar en muro"] = {
235143,
},
["Cordana"] = {
235150,
},
["Dantalionax"] = {
235151,
},
["Bertrug"] = {
235152,
},
["Sael'orn"] = {
235153,
},
["Barco a Escape de torre"] = {
235154,
},
["Transfusión de vida potenciada"] = {
235156,
235157,
},
["Invocar globo: Nagrand"] = {
235158,
},
["Grebas de acero demoníaco"] = {
235162,
},
["Fragmento de cristal vil"] = {
235168,
},
["Odio resurgido de Archimonde"] = {
235169,
235188,
},
["Reanudar escolta - Baja"] = {
235172,
},
["Al alcance"] = {
235174,
243750,
},
["Activador de 1ra parada"] = {
235177,
},
["Activador de 2da parada"] = {
235178,
},
["Activador de 3ra parada"] = {
235179,
},
["Invocar a Fhambar"] = {
235180,
235181,
},
["Desinvocar a Fhambar"] = {
235182,
},
["Invocar Sable de maná"] = {
235183,
},
["Potenciado con energía vil"] = {
235186,
239495,
},
["Cristales viles vacíos"] = {
235187,
},
["Investiga la Costa Quebrada: abandonar"] = {
235190,
},
["Saeta vil"] = {
235191,
235906,
237578,
239022,
240921,
423587,
},
["Crac crac crac"] = {
235192,
235193,
},
["Teletransportar a Gesta de sanador gratis [DNT]"] = {
235194,
},
["Piedra de alma de Natonocturno vil - Protegida - Grande"] = {
235195,
},
["Sarah - Probar haz"] = {
235196,
},
["Invocación de geist"] = {
235197,
},
["Prueba de aura"] = {
235200,
333187,
423784,
},
["Crecimiento de Fshu"] = {
235202,
},
["Orbe de corrosión"] = {
235206,
},
["Levia encadenada"] = {
235211,
},
["Ira de Agatha"] = {
235212,
},
["Invocación de geist - Misil"] = {
235217,
},
["Mordedura de frío"] = {
235219,
269771,
321699,
358894,
358897,
358898,
358899,
},
["Evento - Engendrar Madre de los diablillos"] = {
235225,
},
["Dalaran armada - Marcador"] = {
235226,
},
["La hora del hielo"] = {
235227,
},
["Ilusión rota"] = {
235229,
},
["Borrasca vil"] = {
235230,
235236,
235237,
},
["Daño directo"] = {
235231,
},
["Raemien - Esfumarse"] = {
235234,
},
["Cuchillada sombría"] = {
235241,
235242,
},
["Seguidor: Aelthalyste"] = {
235243,
},
["Esporagio"] = {
235258,
},
["Explosión de lava vil"] = {
235259,
235261,
},
["Trufa acre"] = {
235260,
235264,
1232260,
},
["Acechavidas fúngico"] = {
235265,
},
["Inestabilidad en masa"] = {
235267,
243243,
243266,
},
["Fantasma lunar"] = {
235268,
},
["Hongo escarchado"] = {
235269,
},
["Fantasma lunar (gato)"] = {
235270,
},
["Remanente de esperanza"] = {
235272,
235293,
235295,
235301,
241604,
243560,
248739,
},
["Espiral de gravedad"] = {
235273,
},
["Seguidor: Aethas Atracasol"] = {
235274,
},
["Reforzado tres veces"] = {
235275,
},
["Estado oscuro"] = {
235277,
},
["Zona de las sombras - Estado"] = {
235278,
},
["Seguidor: Thisalee"] = {
235279,
},
["Invocación de jefe geist"] = {
235280,
},
["Invocación de jefe geist - 02"] = {
235281,
},
["Seguidor: Nerus Dienteluna"] = {
235283,
},
["Aparición de Maligno de las sombras"] = {
235284,
},
["Invocación de jefe zombi - 02"] = {
235287,
},
["Invocación de jefe zombi"] = {
235288,
},
["En el Reino de las sombras"] = {
235289,
},
["Saco de esporas sanadoras"] = {
235292,
},
["Domo de las sombras"] = {
235294,
},
["Tormento infinito"] = {
235296,
235298,
275476,
275485,
326039,
328673,
},
["Aislamiento glacial"] = {
235297,
},
["Yunque y Bastón"] = {
235299,
235300,
236605,
},
["Seguidor: Kanrethad Crinébano"] = {
235302,
},
["Colección ósea"] = {
235303,
},
["Seguidor: Cazadora nocturna Syrenne"] = {
235304,
},
["El Prisionero de la Legión"] = {
235305,
247174,
},
["Alas óseas dentadas"] = {
235306,
235307,
},
["Llamada de socorro"] = {
235310,
},
["Aura de aparición de Engendro sombrío"] = {
235312,
},
["Barrera flameante"] = {
235313,
235314,
255714,
255715,
295238,
295239,
414662,
1265927,
},
["Invocar a Murgly"] = {
235315,
},
["Seguidor: Minerva"] = {
235318,
},
["Domo sagrado"] = {
235319,
},
["Invocar guardián - Grisillo Quiebrasombras"] = {
235320,
},
["Lord Grisillo Quiebrasombras"] = {
235321,
},
["Invocar a Birbit"] = {
235322,
},
["Invocar a Larvero"] = {
235323,
},
["Invocar a Gribbl"] = {
235324,
},
["Invocar a Burbuja"] = {
235325,
235769,
235770,
},
["Invocar a Bloop"] = {
235326,
},
["Invocar a Flops"] = {
235327,
},
["Invocar a Salado"] = {
235328,
},
["Invocar a Lrmrgrmr"] = {
235329,
},
["Invocar a Escamas"] = {
235330,
},
["Invocar a Minibriny"] = {
235331,
},
["Invocar a Schmurky"] = {
235332,
},
["Invocar a Golpeador"] = {
235333,
},
["Invocar a Sploosh"] = {
235334,
},
["Invocar a Loogie"] = {
235335,
},
["Invocar a Pequebranquias"] = {
235336,
},
["Invocar a Loco"] = {
235337,
},
["Invocar a Glr-Glr"] = {
235338,
},
["Invocar a Salpiquito"] = {
235339,
},
["Invocar a Tim"] = {
235340,
},
["Invocar a Steve"] = {
235341,
},
["Invocar a Murky Jr."] = {
235343,
},
["Invocar a Berbert"] = {
235344,
},
["Invocar a Bjorrgl"] = {
235345,
},
["Invocar a Ariel"] = {
235346,
},
["Invocar a Lalla"] = {
235347,
},
["Invocar a Coral"] = {
235348,
},
["Invocar a Glrglia"] = {
235349,
},
["Invocar a Shelly"] = {
235350,
},
["Invocar a Dorgly"] = {
235351,
},
["Invocar a Grrlgmr"] = {
235352,
},
["Portal de la taberna"] = {
235372,
},
["Kanrethad Crinébano"] = {
235386,
235387,
235388,
235389,
},
["Magatha Tótem siniestro"] = {
235392,
235393,
235394,
235395,
},
["Lilian Voss"] = {
235397,
235398,
235399,
235400,
},
["Activador lunar de precombate"] = {
235401,
},
["Tess Cringrís"] = {
235402,
235403,
235404,
235405,
},
["Aelthalyste"] = {
235407,
235408,
235409,
235410,
},
["Poder de las sombras"] = {
235411,
1266544,
},
["Teletransportar a Estrangulado [DNT]"] = {
235412,
},
["Seguidor: Magatha"] = {
235414,
},
["Retirar a Grisillo Quiebrasombras"] = {
235415,
},
["Retirar invocación de Grisillo - Engendrar Grisillo 02"] = {
235416,
},
["Fragmento de alma de Curator"] = {
235417,
},
["Fragmento de alma de los aposentos de los invitados"] = {
235418,
},
["Fragmento de alma de la sala de banquetes"] = {
235419,
},
["Munición vil"] = {
235420,
235423,
},
["Fragmento de alma de las alcobas de los sirvientes"] = {
235421,
},
["Fragmento de alma de la sala de la ópera"] = {
235422,
},
["Mirada iravil"] = {
235425,
235561,
235562,
235566,
},
["Dragón naciente"] = {
235426,
},
["Anim Replacement - Idle -> Stun"] = {
235427,
},
["Sombrero vikingo"] = {
235430,
},
["Jabalí erizapúas"] = {
235431,
},
["Sombrero calamar"] = {
235432,
},
["Efecto de sombra - Pila esquelética - Cosmético"] = {
235433,
},
["Bigote"] = {
235434,
},
["Bálsamo de raíz de maná"] = {
235436,
},
["Infectado con energía vil"] = {
235438,
235504,
235517,
},
["Barrera prismática"] = {
235450,
414663,
1239672,
1240881,
},
["Nerus Dienteluna"] = {
235451,
235452,
235454,
235455,
},
["Canal arcano 2"] = {
235453,
},
["Ensalmador de Legión caída - Engendrar"] = {
235459,
},
["Prisma"] = {
235460,
235461,
235462,
235473,
235474,
235475,
},
["Almai"] = {
235464,
235465,
235466,
235467,
},
["Seguidor: Lilian o Tess"] = {
235468,
},
["Robar Égida - JR - Final"] = {
235472,
241382,
241384,
},
["Fragmento de creación - Cosmético"] = {
235477,
},
["Earth Dust Cloud, Small"] = {
235478,
},
["Fragmento de desintegración - Cosmético"] = {
235479,
},
["PH - Soul Fragments Reduce Cooldown of Empower Wards"] = {
235480,
},
["Aullador Colmilloroca"] = {
235483,
},
["Entre los ojos mejorado"] = {
235484,
},
["El Gran Akazamzarak"] = {
235488,
235489,
235490,
235491,
},
["Aethas Atracasol"] = {
235492,
235493,
235494,
235495,
236219,
},
["Cazadora nocturna Syrenne"] = {
235496,
235497,
235498,
235499,
},
["Halcón pico sangrante"] = {
235505,
},
["Erupción lumínica"] = {
235510,
235511,
235512,
235518,
235520,
464047,
},
["Minerva Cuervotriste"] = {
235513,
235514,
235515,
235516,
},
["Fragment Pop Cover"] = {
235521,
},
["Chamán en el núcleo"] = {
235522,
},
["Espíritu de la Llama de la Oscuridad"] = {
235524,
235543,
235551,
337541,
337542,
337543,
},
["[DNT] Crédito de muerte - Gesta de sanador completa"] = {
235526,
},
["Teletransporte - Guarida de la Madre de los diablillos"] = {
235527,
237660,
361506,
},
["Potenciamiento titánico"] = {
235528,
315793,
315808,
315858,
316451,
372719,
384999,
408183,
},
["Chispa potenciada"] = {
235529,
},
["Druida en el núcleo"] = {
235530,
},
["Merodeador de vínculo vil"] = {
235531,
},
["Jabalí de vínculo vil"] = {
235532,
},
["Aguja - Visual - Conejo - Estado"] = {
235533,
},
["Gracia del Creador"] = {
235534,
},
["Cazador de demonios en el núcleo"] = {
235535,
235610,
},
["Pícaro en el núcleo"] = {
235537,
},
["Vigor del demonio"] = {
235538,
1250230,
},
["Flight Escape Fade"] = {
235539,
},
["Escape de vuelo"] = {
235540,
235541,
},
["Reaparición no-muerta - Cosmético"] = {
235544,
},
["Fragmento de creación - Explosión (cosmético)"] = {
235554,
},
["Fragmento de desintegración - Explosión (cosmético)"] = {
235555,
},
["Marcha mortal"] = {
235556,
},
["Teletransportar a Gesta de sanador [DNT]"] = {
235557,
},
["Hemostasia de flor de cráneo"] = {
235558,
},
["Hemostasia"] = {
235559,
},
["Invocar Sombramelena"] = {
235563,
},
["Colocar gualdrapa"] = {
235564,
},
["Contiene a Sombramelena"] = {
235565,
},
["Grisillo - Colocar agua bendita"] = {
235567,
},
["Puerto al Salón de la orden Paladín"] = {
235568,
},
["Martillo de la creación"] = {
235569,
241624,
241635,
},
["Montar Bruto"] = {
235570,
},
["Criatura: Forma de vuelo épica (elfo de la noche)"] = {
235571,
},
["Martillo de la desintegración"] = {
235573,
241634,
241636,
250793,
},
["7.1.5 Test Bonus Roll Prompt"] = {
235574,
235575,
},
["7.1.5 Test Bonus Roll Loot"] = {
235576,
},
["Agarre del más allá"] = {
235578,
443031,
443042,
443053,
443061,
},
["Invocar Taxi hipogrifo"] = {
235579,
},
["Mano del más allá"] = {
235580,
235602,
235607,
235609,
235619,
237562,
},
["Aura de espada"] = {
235582,
},
["[DNT]Teletransporte: A Cantosombrío"] = {
235584,
},
["Hacer milagros"] = {
235587,
},
["Entregar"] = {
235588,
},
["Presencia espiritual"] = {
235589,
235629,
1213779,
1213780,
1250990,
1265128,
},
["Reino corpóreo"] = {
235590,
},
["Desvanecimiento completo"] = {
235591,
},
["Caballero de la muerte en el núcleo"] = {
235598,
},
["Sentencia de Delas"] = {
235600,
},
["Monje en el núcleo"] = {
235601,
},
["Paladín en el núcleo"] = {
235604,
},
["Núcleo frío del consorte"] = {
235605,
},
["Mago en el núcleo"] = {
235606,
},
["Guerrero en el núcleo"] = {
235608,
},
["Brujo en el núcleo"] = {
235611,
},
["Carga de salto a plataforma"] = {
235613,
},
["Sin armadura"] = {
235615,
235961,
},
["TEMP TELEPORT"] = {
235616,
},
["Conversación de evacuación de nave de Cenarius"] = {
235618,
},
["Llave"] = {
235627,
265256,
339458,
341337,
344640,
},
["Velo del más allá"] = {
235631,
},
["AI Brain - AI Advert - Add Advertisement - Allow Dupes (Override Points)"] = {
235640,
},
["Zancadas furiosas"] = {
235641,
235642,
},
["Crédito de muerte: Reliquias recogidas"] = {
235648,
},
["Fundido a negro - A transición"] = {
235649,
263421,
},
["Adaptación: piel venenosa"] = {
235654,
},
["Adaptación: adrenalina"] = {
235655,
},
["Adaptación: pies pesados"] = {
235656,
},
["Adaptación: esporas"] = {
235658,
},
["Adaptación: sangre cáustica"] = {
235659,
},
["Adaptación: inestabilidad cronométrica"] = {
235660,
},
["Llama iravil"] = {
235663,
},
["Alcaloide lipofílico"] = {
235666,
},
["¡Conejo explosivo!"] = {
235669,
235683,
235792,
},
["Onda de choque"] = {
235673,
},
["Aparición de acechador - Visual"] = {
235674,
},
["Esporas explosivas"] = {
235675,
235676,
235677,
269872,
269880,
269893,
1245662,
1291881,
1291883,
1291884,
1291895,
1291900,
},
["Permanent Feign Death (Flies)"] = {
235678,
321196,
365932,
},
["Intangible"] = {
235684,
235707,
235708,
419844,
},
["Asalto de Stormheim - Conversación"] = {
235687,
235690,
238607,
},
["¡Elige una carta!"] = {
235688,
235689,
235790,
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
["Carta cargada"] = {
235709,
},
["Golpe de artefacto"] = {
235710,
},
["Cronocambio"] = {
235711,
236298,
236299,
},
["Estabilización giroscópica"] = {
235712,
},
["Protección de Rin"] = {
235719,
235750,
281301,
},
["Arqueólogo de ruinas"] = {
235720,
},
["El manto de comando"] = {
235721,
247993,
},
["Asistente de herrería"] = {
235723,
},
["Launch Stormheim DS Scenario"] = {
235724,
},
["Marcar Stheno"] = {
235729,
},
["Favor del constructor"] = {
235731,
237293,
},
["Enviar evento: Martillo vil en problemas"] = {
235733,
},
["Liberación de draco"] = {
235735,
},
["Aviso: Soy un jugador"] = {
235738,
255490,
},
["Carga de salto - Terreno objetivo"] = {
235740,
235741,
},
["Restablecer"] = {
235742,
241020,
261064,
265137,
265180,
265184,
345768,
361740,
373906,
397457,
403560,
406541,
407101,
407105,
407106,
407130,
409349,
412817,
417578,
1225565,
1234437,
1246634,
},
["Escena de bombardeo completa 2"] = {
235743,
},
["Escena de bombardeo completa"] = {
235744,
},
["Rayo de choque"] = {
235745,
},
["Aplastamiento de madera"] = {
235751,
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
["Rastreador de restablecimiento de runa"] = {
235760,
},
["Invocar Centro de mando"] = {
235763,
},
["Manarraya espora sombría"] = {
235764,
},
["Ropas finas de la taberna"] = {
235773,
235776,
235925,
236394,
236395,
236396,
236397,
236398,
236399,
236400,
236401,
236402,
236403,
236404,
236405,
236406,
236407,
236408,
236409,
236410,
236411,
236412,
236413,
236414,
},
["Batería de Atraquito recargable"] = {
235775,
},
["Premeditación"] = {
235777,
343160,
343170,
343173,
},
["Esquema: Batería de Atraquito recargable"] = {
235779,
},
["Nave de la Legión - Cosmético"] = {
235782,
},
["Energía vil codiciosa"] = {
235784,
},
["Energía vil gaseosa"] = {
235791,
},
["Ola iniciada"] = {
235793,
},
["Favor del cuidador de zoológico"] = {
235794,
235795,
},
["Tótem crepuscular"] = {
235814,
},
["Embate crepuscular"] = {
235815,
235846,
},
["Cubrir con fuego vil"] = {
235819,
},
["Deshabilitación"] = {
235820,
240933,
251684,
},
["Cosmético - Legión - Pantalla de consola"] = {
235821,
},
["Start Wave 01"] = {
235822,
},
["Activador de portal 01"] = {
235827,
243458,
},
["Golpe flebotómico"] = {
235832,
241070,
},
["Invocar Esbirro arcano"] = {
235834,
},
["Disparo mortojo"] = {
235837,
241066,
270506,
},
["Alexius derrotado"] = {
235848,
},
["Aflicción vil"] = {
235851,
},
["Oleada crepuscular"] = {
235856,
},
["Fragmentos de esencia"] = {
235859,
236061,
250500,
},
["Start Wave 02"] = {
235862,
},
["Start Wave 03"] = {
235863,
},
["Open Portal 04"] = {
235864,
},
["Furia de Alexstrasza"] = {
235870,
334277,
},
["Conjuro de las sombras"] = {
235871,
},
["Lilian Response"] = {
235872,
236005,
},
["Demon Ship Point Marker"] = {
235880,
},
["Activador de portal 02"] = {
235881,
},
["Activador de portal 03"] = {
235882,
243140,
},
["Activador de portal 04"] = {
235883,
},
["Fisura derrumbada"] = {
235885,
235889,
235890,
235907,
},
["Invocar manada"] = {
235886,
235887,
235888,
},
["Voluntad quebrada"] = {
235891,
235946,
357160,
},
["Illidari original"] = {
235893,
},
["Área flotante arcana"] = {
235895,
},
["Poción de putrefacción cárnica"] = {
235896,
},
["Fe de la Hermandad"] = {
235897,
235898,
},
["Grabado vil"] = {
235901,
},
["Guard Points Driver"] = {
235902,
},
["Inspiración demoníaca"] = {
235908,
235909,
386858,
386861,
},
["Pesas de drogbar - Ejercicio de bíceps"] = {
235911,
},
["Pesas de drogbar - Levantamiento sobre la cabeza"] = {
235912,
},
["Detonación de trampa arcana"] = {
235918,
},
["Golpes enloquecidos"] = {
235926,
235928,
},
["Viaja a Salones del valor"] = {
235929,
1277827,
},
["Viaje en barril - Marcar"] = {
235936,
},
["Paño de ignición de Pyrotex"] = {
235940,
},
["Maestro y comandante"] = {
235941,
},
["Consumir putrefacción"] = {
235942,
},
["Invocar vándalos"] = {
235948,
235949,
},
["Jaula ósea"] = {
235952,
},
["Furia del Sol"] = {
235953,
235954,
235955,
236423,
},
["Visión del futuro de Velen"] = {
235966,
235967,
},
["Oscuridad codiciosa"] = {
235968,
458099,
},
["A Salones del valor"] = {
235971,
235972,
},
["Furia Sangre vil"] = {
235977,
},
["Paso de las sombras"] = {
235980,
237845,
242486,
245002,
252784,
270312,
270528,
275368,
277298,
277900,
281912,
295677,
296264,
301786,
301867,
305334,
310829,
322797,
329913,
373185,
377996,
381872,
385043,
394932,
394935,
401360,
412839,
412840,
412841,
412842,
412843,
412845,
413049,
413051,
450564,
450566,
459515,
466254,
1217696,
1231106,
1250765,
1255223,
1258490,
1259726,
1278026,
1297361,
},
["Cosmético - Canalizar portal"] = {
235981,
235987,
},
["Bombardeo vil - Proyectil"] = {
235986,
},
["Gritos atormentados"] = {
235988,
235989,
236011,
236065,
238018,
238570,
},
["Toxina fértil"] = {
235990,
},
["Anhelo ardiente de Kil’Jaeden"] = {
235991,
235999,
236062,
},
["Salva de veneno"] = {
235993,
235995,
235996,
460008,
460031,
1298253,
},
["Cosmético - Orbe vil"] = {
235994,
},
["Tortuga camaleónica"] = {
235997,
},
["Semblante de terror"] = {
236003,
242668,
242677,
},
["Lucha de Damrul - Escena"] = {
236004,
},
["Salones del valor"] = {
236006,
},
["Escena de cliente - Fundir"] = {
236007,
},
["Lucha de Damrul - Preparar"] = {
236009,
},
["Presteza de Malorne"] = {
236012,
236147,
},
["Salón VIP gratuito"] = {
236013,
},
["Teletransportar jugador"] = {
236016,
246089,
272114,
305326,
305597,
316718,
319082,
347277,
347295,
},
["Teletransportar a Damrul"] = {
236017,
},
["Fuerza de lo salvaje"] = {
236019,
236440,
236716,
289045,
},
["Herida feroz"] = {
236020,
236021,
},
["Lucha de Damrul - Comenzar lucha"] = {
236022,
},
["Abolir corrupción"] = {
236024,
236643,
},
["Amputación encolerizada"] = {
236025,
236026,
},
["Damrul derrotado"] = {
236028,
},
["Cosmético - El jugador se mueve a"] = {
236029,
},
["Lucha de Omanawkwa - Escena"] = {
236030,
},
["Lucha de Omanawkwa - Preparar"] = {
236031,
},
["Lucha de Omanawkwa - Comenzar lucha"] = {
236032,
},
["Omanawkwa derrotado"] = {
236043,
},
["Asrea derrotado"] = {
236044,
},
["Lucha de Asrea - Escena"] = {
236045,
},
["Lucha de Asrea - Preparar"] = {
236046,
},
["Lucha de Asrea - Comenzar lucha"] = {
236047,
},
["Damrul desafiado"] = {
236048,
},
["Omanawkwa desafiado"] = {
236049,
},
["Larva"] = {
236054,
236055,
236057,
},
["Conversation Intro"] = {
236056,
243645,
243989,
246498,
},
["Velocidad frenética"] = {
236058,
236060,
294264,
338395,
},
["Control de energía vil"] = {
236059,
},
["Cosmético - Canal de draco"] = {
236063,
236064,
},
["Momento de claridad"] = {
236068,
307530,
360428,
},
["Polen vil"] = {
236070,
236071,
236073,
236074,
},
["Asistencia de Cantosombrío"] = {
236078,
236079,
},
["Barco aparecido"] = {
236082,
},
["Cenizas al polvo"] = {
236106,
383283,
383300,
},
["Costa Quebrada - Conversación de introducción"] = {
236107,
},
["Vid cristalina"] = {
236108,
},
["Reproducir escena - Nave de la Legión de Stormheim - Aparecer"] = {
236109,
},
["Invite to Bizmo's Brawlpub [DNT]"] = {
236112,
},
["Invite to Brawl'gar Arena [DNT]"] = {
236113,
},
["Cosechar y sembrar"] = {
236114,
281494,
},
["Teletransporte incorpóreo"] = {
236115,
236224,
},
["Cosmético - Canal de runas"] = {
236116,
236117,
},
["Cosmético - Chispas viles"] = {
236118,
237390,
},
["Energizar parra"] = {
236119,
},
["Consumir parra"] = {
236120,
236124,
},
["Cosmético - Canal de altar"] = {
236121,
236122,
},
["Cosmético - Orbe de relámpagos viles"] = {
236123,
},
["Conversación - Listo para el asalto"] = {
236125,
},
["Esporas energizadas"] = {
236128,
},
["Permanent Feign Death (Burned, Fel)"] = {
236130,
},
["Reiniciar"] = {
236132,
236134,
413322,
423795,
},
["Aura de energía de diablillo"] = {
236136,
},
["Corrompido por magia vil"] = {
236137,
},
["Jeremy's Flight Aura"] = {
236139,
},
["Sobrecarga de diablillo de fuego"] = {
236140,
236143,
},
["Explosión de atracador"] = {
236141,
},
["Maestro en cambio de forma"] = {
236144,
236185,
236187,
236188,
289237,
290640,
295966,
411143,
411144,
411146,
411231,
411266,
411267,
411269,
411270,
},
["Gancho de Puntos"] = {
236146,
236159,
},
["Velocidad rugiente"] = {
236148,
},
["Cosmético - Periódico - Agostador vil"] = {
236149,
236151,
},
["Frenesí iracundo"] = {
236153,
236665,
},
["Zona de peste"] = {
236161,
236163,
243095,
},
["[DNT] Crédito de muerte - Entró al Descanso de los héroes"] = {
236166,
},
["Cosmético - Cañón vil - Canal"] = {
236168,
236169,
},
["Haz lunar central"] = {
236171,
},
["Lecciones sobre lo espaciotemporal"] = {
236174,
236176,
281496,
},
["Atracador de llamas"] = {
236175,
236223,
},
["Atracador solar"] = {
236182,
236225,
},
["Infusión demoníaca"] = {
236189,
},
["Invocar Pterodáctilo"] = {
236192,
},
["_JKL - Local Game Event Test"] = {
236195,
},
["Vomitar bilis"] = {
236197,
236210,
236211,
},
["Lealtad del heraldo"] = {
236199,
236200,
281495,
},
["Bolso de luchador - Ash'katzuum"] = {
236201,
},
["Bolso de luchador - Cajón"] = {
236202,
},
["Bolso de luchador - Una gaviota"] = {
236203,
},
["Bolso de luchador - Bruce"] = {
236205,
},
["Bolso de luchador - Cocosangre"] = {
236206,
},
["Bolso de luchador - Unguloxx"] = {
236207,
},
["Bolso de luchador - Hexos"] = {
236208,
},
["Poner en disponibilidad"] = {
236209,
},
["Asrea desafiada"] = {
236212,
},
["Vigía de la Muerte"] = {
236213,
},
["Invocar Triceratops"] = {
236214,
},
["Recoger pulso de unidades"] = {
236216,
},
["Invocar a Aethas Atracasol"] = {
236218,
},
["Convertir almas"] = {
236228,
252689,
},
["Grito primigenio"] = {
236230,
},
["Launch Scenario"] = {
236232,
236350,
},
["Revelación de bruto"] = {
236234,
},
["Podredumbre de alma"] = {
236235,
236241,
237588,
323693,
323718,
323733,
323734,
325640,
331623,
337444,
340655,
358272,
386997,
386998,
440348,
1251828,
1251833,
},
["Escudo del protector"] = {
236240,
},
["Bug 485783 - Positioner difference depending on caster"] = {
236246,
},
["Escalar niveles"] = {
236254,
},
["Cantosombrío sale corriendo"] = {
236265,
},
["Campamento contaminado - Todos muertos"] = {
236267,
},
["Sobrecarga de diablillo de las sombras"] = {
236269,
236274,
236275,
},
["Infusión de caos"] = {
236272,
},
["Prisionero de Belac"] = {
236283,
},
["Lavadero de yaks portable"] = {
236284,
},
["Tylarr Gronnden"] = {
236285,
},
["Cabeza parlante de Odyn - Damrul derrotado"] = {
236286,
},
["Cabeza parlante de Odyn - Omanawkwa derrotado"] = {
236287,
},
["Cabeza parlante de Odyn - Asrea derrotado"] = {
236288,
},
["Cabeza parlante de Odyn - Lucha final 01"] = {
236289,
},
["Cabeza parlante de Odyn - Lucha final 02"] = {
236290,
},
["Cabeza parlante de Odyn - Lucha final 03"] = {
236291,
},
["Lucha de Hrefna - Escena"] = {
236292,
},
["Lucha de Hrefna - Preparar"] = {
236293,
},
["Lucha de Hrefna - Comenzar lucha"] = {
236294,
},
["Hrefna derrotada"] = {
236295,
},
["Pozo de alquitrán"] = {
236297,
259035,
},
["Disparo incorpóreo"] = {
236304,
236305,
236306,
237570,
248911,
},
["Tormenta de destrucción"] = {
236308,
424597,
},
["Lanzamiento de IA - Cristal de aguja de Dalaran"] = {
236313,
},
["Infiltrarse"] = {
236314,
236315,
236316,
},
["Kit de preparación para entusiastas de los globos"] = {
236318,
236323,
},
["Viaja al Salón de la orden de los Guerreros"] = {
236319,
},
["Fantasma corpóreo (montura)"] = {
236324,
},
["Quemadura estelar"] = {
236329,
},
["Vulnerabilidad astral"] = {
236330,
},
["Absorber alquitrán"] = {
236335,
236339,
243931,
},
["Endurecer alquitrán"] = {
236336,
},
["Hervir alquitrán"] = {
236338,
},
["Aplastar mente"] = {
236340,
241566,
},
["Salto filoso"] = {
236344,
236345,
},
["Schnottz tiene que irse"] = {
236346,
236349,
236371,
},
["Esencia vinculada"] = {
236351,
238580,
238585,
363728,
365337,
365339,
},
["Tranquilo"] = {
236352,
},
["Llamas de Xoroth"] = {
236354,
236355,
236356,
244607,
429657,
},
["Fuente de Elune"] = {
236357,
},
["Ataque de alquitrán"] = {
236358,
},
["Babosa vil"] = {
236359,
},
["Atrapado en alquitrán"] = {
236360,
},
["Cadenas del espíritu"] = {
236361,
239923,
294363,
301674,
329467,
},
["Invocar Pestevil"] = {
236362,
},
["Veneno de Fauces viles"] = {
236372,
},
["Reflejo de las sombras: Gemido"] = {
236378,
},
["Gemido triste"] = {
236381,
241564,
241597,
},
["Información de introducción"] = {
236382,
236383,
},
["Flagelo colosal"] = {
236387,
},
["Avatar de Eyir"] = {
236390,
238434,
},
["Último aviso"] = {
236391,
236392,
242684,
468942,
468945,
468949,
468952,
470974,
1250126,
},
["Raise Daumyr Spawn"] = {
236416,
},
["Objetos perdidos: sombreros"] = {
236417,
},
["Resguardo de Aegwynn"] = {
236420,
241565,
241569,
241593,
},
["Barra de poder de la Égida"] = {
236421,
},
["Égida drenada"] = {
236424,
},
["Odyn Free Drakes Conversation"] = {
236425,
},
["Odyn Bombing Run Conversation"] = {
236426,
},
["Odyn Sabotage Ship Conversation"] = {
236427,
},
["Odyn Weaken Ship Conversation"] = {
236428,
},
["Odyn Final Congrats Conversation"] = {
236429,
},
["Terreno ardiente"] = {
236434,
},
["Salva crepuscular"] = {
236442,
236516,
},
["Crear cargamento - Tropa - Mago - Guardianes"] = {
236443,
},
["Construir tropa - Guardián mago"] = {
236444,
},
["Delantal de huesos de carnicero"] = {
236446,
236447,
},
["Vínculo de alma"] = {
236449,
236454,
236455,
236459,
236464,
236465,
245611,
245612,
422994,
},
["Protocolo de fortificación"] = {
236450,
},
["Comandante Lord Alexius - Aparición - Provocación - Conversación"] = {
236451,
},
["La revancha del conserje"] = {
236452,
236453,
},
["Cosmético - Lluvia de estrellas - Estado - Canal"] = {
236462,
},
["Stormheim Scenario In Phase 2"] = {
236463,
},
["Almeja perlada"] = {
236467,
265135,
},
["Esencia de las pesadillas"] = {
236470,
},
["Invocar globo: Valle de los Cuatro Vientos"] = {
236472,
},
["Iniciar Esfera mortal"] = {
236473,
},
["Reflejo gemebundo"] = {
236475,
252715,
},
["Salto de fuego vil"] = {
236476,
},
["Quods patéticos de Roblezón"] = {
236478,
236479,
},
["Tormenta de guja"] = {
236480,
239378,
239379,
239381,
239382,
239383,
239384,
239385,
239386,
1264586,
1264588,
1264589,
1264630,
},
["Final de activador de portal"] = {
236481,
},
["Ride Freed Drake & Set Phase"] = {
236485,
},
["Alma de demonio potenciada"] = {
236492,
},
["Desolar"] = {
236494,
329455,
329574,
},
["Descubrir una historia de Odyn"] = {
236495,
},
["Reflejo de las sombras: Maligno"] = {
236498,
},
["Última radiancia"] = {
236499,
},
["Reflejo maligno"] = {
236500,
},
["Clamamareas"] = {
236501,
236502,
},
["Absorbedor de esencia demoníaca"] = {
236503,
},
["Nova de fuego"] = {
236506,
245191,
333974,
333977,
343105,
358239,
408047,
411982,
411987,
411988,
464367,
465093,
466622,
1260666,
},
["Óbito"] = {
236507,
236595,
236673,
236678,
242620,
449634,
},
["Descubrir una historia de Valarjar"] = {
236508,
},
["Armadura Jaula de huesos"] = {
236513,
},
["Encierro pétreo"] = {
236514,
},
["Quemadura lunar"] = {
236518,
236519,
},
["Esporas venenosas"] = {
236524,
244338,
269871,
269879,
269894,
308279,
373761,
},
["Despetrificar"] = {
236525,
},
["Azotadores fulminantes"] = {
236527,
236592,
239756,
},
["Guja crepuscular"] = {
236529,
236541,
237561,
},
["Mod Scale +25%"] = {
236530,
},
["Incendio de nave"] = {
236531,
},
["Revertir muerte"] = {
236532,
},
["Saco de rescate"] = {
236535,
},
["Crédito de muerte: Fuente de energía"] = {
236536,
},
["Soltar saco de rescate"] = {
236538,
},
["Cosmético - Vista del portal de Stormheim"] = {
236539,
},
["Maldición hendedora"] = {
236542,
236563,
236564,
},
["Mella de alma vil"] = {
236543,
239352,
},
["Hendidura maldita"] = {
236544,
236567,
236568,
},
["Exterminatus de Zek"] = {
236545,
236546,
},
["Guja lunar"] = {
236547,
282269,
282271,
286274,
},
["Descorporizar"] = {
236550,
},
["Velo del falsario"] = {
236555,
241983,
242696,
},
["Tormenta elemental"] = {
236558,
392768,
},
["Grilletes de los Illidari"] = {
236559,
236576,
},
["Cosmético - Ejército de muertos - Canal"] = {
236565,
240012,
},
["Arremetida de la celadora"] = {
236569,
236609,
},
["Cosmético - Ejército de muertos - 2 - Efecto periódico"] = {
236570,
},
["Hojas de las sombras"] = {
236571,
236573,
236577,
236591,
236593,
236604,
237666,
238460,
239419,
239422,
240970,
241588,
242004,
245281,
245290,
246329,
246374,
253263,
253264,
253265,
255819,
255846,
255847,
255856,
255857,
255870,
255880,
255881,
255882,
255883,
255884,
255903,
255904,
255905,
255906,
255907,
257702,
258932,
273547,
279043,
1280918,
},
["Detección de Alma de demonio"] = {
236578,
},
["Oleada ácida"] = {
236582,
236583,
236587,
},
["Aliento de fuego"] = {
236588,
242687,
262406,
270952,
288815,
299279,
317494,
325577,
325578,
325579,
330907,
342999,
357208,
357209,
363898,
366903,
366904,
366905,
367106,
367995,
369416,
382266,
387297,
393797,
404735,
407847,
407848,
412499,
413902,
417733,
431164,
431165,
444249,
463531,
1217762,
1217763,
1253907,
1283718,
1283719,
1307096,
1307679,
},
["Angustia maligna"] = {
236597,
236631,
244392,
},
["Charge"] = {
236599,
240180,
},
["Frost Nova"] = {
236601,
},
["Angustia del alma"] = {
236602,
},
["_JKL - Collect Game Objects"] = {
236621,
},
["Salto celestial a Costa Quebrada"] = {
236624,
},
["Fulminación floral"] = {
236627,
238673,
240839,
},
["Traslocación de tesoro"] = {
236629,
},
["Teletransporte: Vorágine"] = {
236635,
},
["Demonificado"] = {
236636,
},
["Neutral"] = {
236637,
244531,
},
["Transformación en lenguavermis"] = {
236638,
},
["Azotadores suculentos"] = {
236639,
},
["Savia tóxica"] = {
236640,
239037,
},
["Destrozo vil"] = {
236642,
},
["Dorado"] = {
236648,
466240,
},
["Púrpura"] = {
236649,
},
["Demonificar"] = {
236661,
},
["Invocahielo"] = {
236662,
},
["Autopolimorfia"] = {
236664,
},
["Magia mogu"] = {
236667,
},
["Dispara a un murciélago"] = {
236676,
},
["Salto de Arruinador"] = {
236680,
},
["Huesos lisos"] = {
236686,
},
["Cadenas demoníacas"] = {
236687,
},
["Fragmento de creación - Cosmético - Misil"] = {
236690,
},
["Muñeco - Interrogar"] = {
236691,
},
["Open Portal 05"] = {
236692,
},
["Cosmético - Invocar brujo -Canalización"] = {
236693,
},
["Invocar a Zarpaluna"] = {
236694,
},
["Activador de portal 05"] = {
236695,
},
["Chirrido mortal"] = {
236697,
448468,
448469,
},
["Fragmento de desintegración - Cosmético - Misil"] = {
236708,
},
["Reflejo de las sombras: En erupción"] = {
236710,
},
["Reflejo en erupción"] = {
236711,
},
["Faro lunar"] = {
236712,
},
["Tromba lunar"] = {
236717,
236726,
237351,
},
["Kill Credit: \"El zorro y el sabueso, Parte 3, Calma al zorro\""] = {
236718,
},
["Opened Power Up"] = {
236721,
},
["Bendición del emperador"] = {
236722,
},
["Auditoría"] = {
236729,
},
["Amenaza de ritual"] = {
236734,
},
["Cosmético - Haz vil"] = {
236739,
},
["Blade's Edge Arena King VO Cooldown Aura"] = {
236744,
},
["Huesos lisos - Descarga"] = {
236749,
},
["Sostener pose de lanzamiento"] = {
236750,
},
["Huesos lisos - Descarga terrenal"] = {
236755,
},
["Plaga pustulosa"] = {
236761,
},
["Crédito - Montero interrogado"] = {
236764,
},
["Crédito - Sacerdotisa interrogada"] = {
236765,
},
["Crédito - Vigía interrogado"] = {
236767,
},
["Fuerza mental"] = {
236771,
},
["Caballero de la Mano de plata - Bendición de reyes - Activador"] = {
236774,
},
["Trampa altamente explosiva"] = {
236775,
236776,
236777,
},
["Transition to Battlefield"] = {
236778,
},
["7.2 Sala de clase - Maximillian - Adquisición - Inicio - Recoger objeto"] = {
236779,
},
["Refuerzos illidari"] = {
236780,
237196,
238015,
},
["Explosión de pastel 01"] = {
236781,
},
["Explosión de pastel 02"] = {
236782,
},
["Explosión de carne 01"] = {
236784,
},
["Explosión de carne 02"] = {
236786,
},
["Colisión tóxica"] = {
236793,
236794,
236796,
236808,
236809,
},
["Colisión inferno"] = {
236795,
},
["7.2 Sala de clase - Maximillian de Villanorte - Adquisición - 03 - Forzar finalización"] = {
236797,
},
["Colisión furiosa"] = {
236798,
236799,
},
["Invocar Zombis de peste"] = {
236803,
236805,
},
["¡No llevar vela!"] = {
236804,
236844,
1291938,
},
["Nudo apestoso"] = {
236811,
},
["Salva de descarga de las sombras"] = {
236814,
236815,
240006,
241288,
241784,
241808,
242056,
243171,
243712,
244346,
249463,
249464,
265487,
274815,
313222,
314586,
315019,
316620,
329975,
353769,
404409,
412914,
413178,
419223,
420808,
453176,
455899,
464331,
474685,
1215231,
1265950,
1266424,
1266565,
1273031,
1277559,
1299938,
1317992,
1318167,
1318168,
},
["Sangría de Sargeras"] = {
236821,
396592,
},
["Escudo Pezuñacero"] = {
236828,
238039,
},
["Embate de Pezuñacero"] = {
236829,
236830,
236831,
},
["Senda de Eyir"] = {
236834,
236835,
236836,
237094,
238465,
},
["Carga solar"] = {
236837,
236838,
236843,
236895,
236901,
1265151,
1265155,
1265163,
1265172,
1265192,
1265262,
1265292,
},
["Cosmético - Bomba vil"] = {
236852,
236853,
236865,
},
["Seat 1"] = {
236858,
},
["Sky Jump 01"] = {
236866,
236867,
},
["Sky Jump 02"] = {
236868,
236869,
},
["Sky Jump 03"] = {
236870,
236871,
},
["Sky Jump 04"] = {
236872,
236873,
},
["Klunk"] = {
236875,
236886,
236894,
236913,
236914,
236932,
},
["Invocar Agostizos"] = {
236888,
236889,
236890,
236891,
236892,
},
["Cosmético - Relámpago vil - Canal (auto)"] = {
236902,
},
["Fuerza crepitante"] = {
236907,
236909,
},
["Corredor de la Horda"] = {
236920,
},
["Rebote hacia arriba"] = {
236923,
},
["Rebote hacia abajo"] = {
236924,
},
["Pelota en juego"] = {
236926,
},
["Corredor de la Alianza"] = {
236928,
},
["Capture Point 1"] = {
236931,
},
["Lanzamiento de caos"] = {
236947,
},
["Lanza sinuosa"] = {
236948,
236972,
238448,
238449,
238450,
238451,
238453,
378950,
},
["Colmillos siniestros"] = {
236952,
236954,
},
["Muerte llameante"] = {
236966,
},
["Territorio controlado por la Alianza"] = {
236968,
},
["Capture Point 2"] = {
236976,
},
["Pat Test Frostbolt"] = {
236977,
},
["Alivio ancestral"] = {
236982,
},
["Ira de las eras"] = {
236983,
},
["Tormenta de fuego"] = {
236984,
236985,
236986,
237098,
277967,
277968,
277970,
277972,
300245,
300251,
300257,
300369,
300370,
301575,
301592,
301662,
301715,
301815,
301817,
301823,
333097,
333100,
368847,
369372,
369374,
375506,
375700,
375701,
376446,
376448,
376449,
376781,
389602,
389619,
389636,
389965,
389970,
390179,
390185,
390189,
390204,
394072,
395190,
404845,
417617,
417620,
417621,
418436,
418440,
418443,
418444,
418445,
419058,
419060,
419061,
419094,
419095,
419505,
419506,
420313,
421488,
422135,
426952,
428146,
429565,
429566,
432071,
432072,
440865,
450114,
450115,
450116,
456657,
1221029,
1221030,
1221033,
1221035,
1225008,
1243574,
1243579,
1254295,
1254296,
1254298,
},
["Lanza sinuosa - Visual"] = {
236990,
},
["Golpe del Vacío"] = {
236992,
},
["Calabozo de duelo de mascotas: Minas de la Muerte"] = {
237003,
},
["Lanza glacial"] = {
237004,
237005,
237012,
237026,
},
["Mod Scale 90-100%"] = {
237007,
},
["Fragmento cortante"] = {
237033,
},
["Invocar chispas"] = {
237040,
237041,
237042,
237043,
237044,
},
["Escupitajo abrasador"] = {
237055,
237056,
252637,
1307600,
1307603,
},
["7.2 Broken Shore - Buildings - Mage Tower - Set Tracking Currency to 0"] = {
237065,
},
["Regresando"] = {
237066,
273482,
292764,
374292,
1287705,
},
["Nave de la Legión Ardiente"] = {
237072,
},
["Vitalidad mística"] = {
237076,
},
["Clasificando correo"] = {
237081,
261854,
},
["Launch Azsuna DS Scenario"] = {
237126,
},
["Investigación disponible"] = {
237128,
237387,
237389,
},
["Research Available"] = {
237133,
},
["7.2 Broken Shore - Buildings - Enable Mage Tower Buff for Player"] = {
237135,
},
["General Trigger 19 (Target Self and Summons)"] = {
237136,
},
["Conocedor"] = {
237137,
},
["NINGUNO"] = {
237140,
240978,
240983,
240984,
240990,
},
["Frenesí de murciélagos"] = {
237172,
},
["Explosión vil inestable"] = {
237173,
237174,
237654,
},
["Explorador resucitado"] = {
237177,
237185,
},
["Aterrado"] = {
237179,
237182,
333215,
},
["Ojos tímidos"] = {
237180,
237181,
},
["Mago resucitado"] = {
237184,
},
["Arquero resucitado"] = {
237186,
},
["Danza de hojas: Ataques cosméticos"] = {
237195,
},
["Refuerzos illidari: Marcar Latido"] = {
237214,
237999,
},
["Aparición con aturdimiento (hasta que se cancele) - Con animación de aturdimiento"] = {
237219,
},
["Cosechar cristal"] = {
237240,
237241,
},
["Cristal cosechado"] = {
237242,
},
["Desmantelamiento"] = {
237243,
248566,
248593,
248594,
248595,
251834,
1254825,
},
["Visual de Barrera de draco"] = {
237248,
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
["Ardor arcano"] = {
237253,
},
["Traslación de las sombras"] = {
237260,
},
["Jefe arcano - Misil"] = {
237269,
},
["Invocar Jefe arcano"] = {
237272,
},
["Cayada pulverizadora"] = {
237276,
},
["Invocar Jefe de fuego"] = {
237277,
},
["Jefe de fuego - Misil"] = {
237278,
},
["Portal de corcel nefasto"] = {
237280,
},
["Invocar Jefe de escarcha"] = {
237281,
},
["Jefe de escarcha - Misil"] = {
237282,
},
["Melee Override [DNT]"] = {
237284,
},
["Hyena Mount White (PH)"] = {
237285,
},
["Carroñero de las dunas"] = {
237286,
},
["Hiena de alabastro"] = {
237287,
},
["Riendas de la hiena de guerra ónice"] = {
237288,
288378,
},
["Regresar a Xoroth"] = {
237289,
},
["Acarreo de botín"] = {
237290,
271613,
},
["Acarreo de suministros"] = {
237292,
},
["Chisporrotear"] = {
237294,
},
["Complete Artifact Research (Do not Localize)"] = {
237310,
237311,
237313,
237314,
237315,
237316,
237317,
237318,
237319,
237321,
237322,
237323,
},
["Create Artifact Knowledge Shipment - Hunter (Do Not Localize)"] = {
237329,
},
["Energización de Goroth"] = {
237333,
},
["Viaje en barril - Crédito de logro"] = {
237348,
},
["Resguardo celestial de Kirin Tor"] = {
237350,
},
["Explosión celestial"] = {
237352,
},
["Explosión concentrada"] = {
237353,
330755,
},
["Create Artifact Knowledge Shipment - Death Knight (Do Not Localize)"] = {
237358,
},
["Create Artifact Knowledge Shipment - Demon Hunter (Do Not Localize)"] = {
237360,
},
["Create Artifact Knowledge Shipment - Druid (Do Not Localize)"] = {
237361,
},
["Create Artifact Knowledge Shipment - Mage (Do Not Localize)"] = {
237362,
},
["Create Artifact Knowledge Shipment - Monk  (Do Not Localize)"] = {
237363,
},
["Create Artifact Knowledge Shipment - Paladin (Do Not Localize)"] = {
237364,
},
["Create Artifact Knowledge Shipment - Priest (Do Not Localize)"] = {
237365,
},
["Create Artifact Knowledge Shipment - Rogue (Do Not Localize)"] = {
237366,
},
["Create Artifact Knowledge Shipment - Shaman (Do Not Localize)"] = {
237367,
},
["Create Artifact Knowledge Shipment - Warlock (Do Not Localize)"] = {
237368,
},
["Create Artifact Knowledge Shipment - Warrior (Do Not Localize)"] = {
237369,
},
["Rotura planar"] = {
237370,
},
["Toque doloroso de las gemelas"] = {
237373,
},
["Complete Artifact Knowledge Shipments - Master (Do Not Localize)"] = {
237374,
},
["Cosmético - Canal de ensamblaje"] = {
237378,
},
["Cosmético - Canal de cristal"] = {
237380,
},
["Lanzamiento de IA - Destrucción"] = {
237385,
},
["Tajo con espinas"] = {
237386,
},
["Aroma atrayente"] = {
237391,
242022,
},
["Cosmético - Canal de cristal potenciado por Ley"] = {
237392,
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
["Sarah - Prueba"] = {
237549,
},
["Adentrarse en el Vacío"] = {
237551,
},
["Kirin Tor - Resguardo celestial - Aura"] = {
237553,
},
["Escala de modificación -25%"] = {
237554,
},
["FX Test - Terrie - EdgeFade Hack"] = {
237555,
},
["Rejuvenecimiento vil"] = {
237558,
},
["Hunter Mount Scenario"] = {
237559,
},
["Lluvia virulenta"] = {
237565,
237566,
237567,
237568,
},
["Realización de ritual"] = {
237572,
321072,
321075,
321087,
},
["Celeridad ardiente"] = {
237573,
237577,
237583,
},
["Quemadura vil (cosmético)"] = {
237579,
},
["Crédito - Chisme de Sangredoble"] = {
237580,
},
["Tocado por energía vil"] = {
237582,
239407,
1231982,
},
["Esposas de sombra"] = {
237584,
253625,
},
["Sangre vil - Cosmético"] = {
237586,
},
["Reflejo de las sombras: Desesperanza"] = {
237590,
},
["Ciclón de tierra - Visual"] = {
237592,
},
["Canalización de relámpagos"] = {
237593,
262995,
265515,
265673,
269382,
272175,
314987,
390777,
},
["Cosmético - Canal de agua"] = {
237594,
},
["Elemental de aire - Canal"] = {
237595,
},
["Asustado - Cosmético"] = {
237597,
},
["Imprimir amenaza por objetivo - Periódico"] = {
237598,
},
["Invocar Águila de guerra"] = {
237603,
},
["Rayo de luz - Sonido - Conejo"] = {
237604,
},
["Teletransportar a La Badea de los cielos"] = {
237605,
},
["Protección de Cuerno del Cielo"] = {
237606,
},
["Cerveza - Llevar"] = {
237608,
},
["Llamar a Águila de guerra"] = {
237609,
},
["Invocar Cervecero de Cerveza de trueno"] = {
237610,
237612,
237614,
},
["Cervecero de Cerveza de trueno"] = {
237611,
237613,
237615,
},
["Marcar pasajero"] = {
237617,
303754,
307171,
366464,
444988,
},
["Marcar Cervecero 1"] = {
237619,
},
["Marcar Cervecero 2"] = {
237620,
},
["Marcar Cervecero 3"] = {
237621,
},
["Teletransportar a la gesta de la Reina divina [DNT]"] = {
237622,
237664,
},
["Hechizo modelo"] = {
237625,
},
["Muñeco - Marcar defensor"] = {
237626,
},
["Disparo de las sombras"] = {
237630,
258212,
261998,
1226949,
},
["Guja espectral"] = {
237633,
},
["Cosmético - Bola de fuego"] = {
237639,
},
["Cosmético - Piroexplosión"] = {
237640,
},
["Cosmético - Explosión de fuego"] = {
237641,
},
["Cosmético - Meteoro"] = {
237642,
},
["Cosmético - Explosión arcana"] = {
237643,
},
["Cosmético - Tromba arcana"] = {
237644,
},
["Cosmético - Misil arcano (misil)"] = {
237645,
},
["Cosmético - Misil arcano (canalización)"] = {
237646,
},
["Cosmético - Orbe arcano"] = {
237647,
},
["7.2 Scenario - Azsuna - Fel Fireball Stalker Cosmetic - RZN"] = {
237648,
},
["Cosmético - Descarga de escarcha"] = {
237649,
},
["Cosmético - Lanza de hielo"] = {
237650,
},
["Cosmético - Aluvión"] = {
237651,
},
["Generar guantelete de diablillos viles"] = {
237653,
},
["Radiación vil mayor"] = {
237655,
},
["Radiación vil mortal"] = {
237656,
},
["reutilizar"] = {
237659,
},
["Anhelo ardiente de Kil'jaeden"] = {
237665,
},
["Eyector de fuego vil - 3 piezas - Cosmético"] = {
237667,
},
["Amalgama de mago"] = {
237668,
},
["Atar a los huesos"] = {
237669,
},
["Eyección de fuego vil"] = {
237671,
237672,
},
["Marcar Almai - WI"] = {
237682,
},
["Profanador"] = {
237683,
},
["Controlador de Eyector de fuego vil"] = {
237684,
},
["Portación de Llama de Thorim"] = {
237685,
},
["Sostener vertical"] = {
237686,
},
["Fenryr - Comiendo - Estado"] = {
237687,
},
["Gobbo"] = {
237693,
},
["CQ - Modo de misión de mundo"] = {
237707,
},
["Odyn - Cerveza - Estado"] = {
237709,
},
["Granada de aturdimiento arcano"] = {
237711,
237714,
237721,
},
["Marcar Almai - Balcón 1"] = {
237719,
},
["Retorno"] = {
237722,
239314,
243304,
248812,
267836,
267838,
267841,
267842,
273706,
290025,
},
["Reflejo desesperanzado"] = {
237724,
},
["Mirada desdeñosa"] = {
237726,
},
["Alas lóbregas"] = {
237730,
237759,
237761,
237769,
237772,
237833,
239089,
469184,
469188,
469189,
469193,
469198,
469202,
469204,
},
["Defensa de Altamontaña"] = {
237734,
},
["Lanzar gesta"] = {
237735,
},
["Hotmogu"] = {
237738,
},
["Invocar vehículo de Daumyr"] = {
237749,
237885,
},
["Farondis - Asistir a los dracos azules - Conversación"] = {
237750,
237753,
},
["Eclosión"] = {
237751,
240319,
241560,
241561,
254135,
255506,
255513,
264233,
264239,
264240,
266178,
267244,
271815,
273713,
298112,
298117,
368035,
368037,
368039,
432656,
436408,
446769,
458898,
459554,
1215406,
1289205,
1296738,
1303022,
1303024,
1303029,
1303030,
1303033,
1303034,
1308863,
},
["Farondis - Órdenes - Extracción - Conversación"] = {
237754,
},
["Xeritas - Etapa 4 - Órdenes - Tejedor vil - Conversación"] = {
237756,
},
["Xeritas - Etapa 5 - Provoca al grupo - Conversación"] = {
237757,
},
["La sombra se disuelve en"] = {
237758,
244331,
},
["Teletransporte: Plataforma de invocación"] = {
237767,
},
["Detonación lunar"] = {
237782,
},
["Marcar Ensamblaje"] = {
237783,
},
["Runa vantus: Avatar caído"] = {
237795,
237820,
},
["Runa vantus: Goroth"] = {
237796,
237821,
},
["Runa vantus: Hermanas de la Luna"] = {
237797,
237822,
},
["Runa vantus: Doncella de vigilancia"] = {
237798,
237823,
},
["Runa vantus: Harjatan"] = {
237799,
237824,
},
["Runa vantus: Kil'jaeden"] = {
237800,
237825,
},
["Runa vantus: Maestra Sassz'ine"] = {
237801,
237826,
},
["Runa vantus: La Hueste desolada"] = {
237802,
237827,
},
["Runa vantus: Inquisición demoníaca"] = {
237803,
237828,
},
["Marcar Almai - Jefe muerto"] = {
237835,
},
["Almai - Guardiana - Eliminación"] = {
237836,
},
["Vrykul - Cerveza - Estado"] = {
237837,
},
["Ensañado con Goldrinn"] = {
237839,
},
["Gesta: Las Minas de la Muerte"] = {
237840,
},
["Perseverancia del Mártir de ébano"] = {
237844,
},
["Fantasma azul"] = {
237848,
},
["Torre de ogro mago"] = {
237852,
},
["Cañones de cubierta"] = {
237853,
243589,
},
["Demora de diálogo de Cólera"] = {
237856,
},
["Escena de cliente: Todos los PNJ festejan"] = {
237858,
},
["Borrar todos los Cambios de forma, Transformaciones y Reflejos exactos. A continuación, montar"] = {
237859,
},
["Conversation"] = {
237860,
252225,
244889,
245043,
245116,
245117,
246987,
246988,
246990,
247822,
247823,
247824,
248282,
248283,
248284,
248285,
248286,
248287,
248431,
248432,
248433,
248434,
250129,
250518,
250561,
250562,
250563,
250564,
250565,
250566,
250667,
250668,
251250,
251252,
251255,
251256,
251343,
252058,
252059,
252069,
252160,
252161,
252218,
252223,
252224,
252226,
252227,
252228,
252229,
252898,
252899,
252900,
252901,
252999,
253225,
253315,
253316,
253388,
253389,
253392,
253393,
255962,
263836,
263837,
264601,
264602,
264695,
264696,
264707,
264716,
264717,
264718,
264719,
264721,
264722,
264723,
264724,
264726,
264727,
264728,
264729,
264781,
264782,
264808,
264809,
264822,
264824,
264850,
264851,
264932,
264933,
264934,
265058,
265059,
265406,
265795,
265796,
267123,
267124,
267125,
267126,
267151,
267352,
267353,
267363,
267365,
267829,
267946,
268090,
268092,
268093,
268097,
268098,
268100,
268102,
268104,
268105,
268106,
268107,
268108,
268109,
268110,
268111,
268112,
268113,
268114,
268115,
268116,
268117,
268118,
268119,
268120,
268121,
268123,
268124,
268132,
268133,
268134,
268135,
268136,
268137,
268138,
268139,
268141,
268142,
268143,
268145,
268146,
268147,
268149,
268150,
268151,
268152,
268154,
268155,
268156,
268157,
268159,
268160,
268161,
268162,
268163,
268164,
268181,
268182,
268189,
268190,
268318,
268319,
268320,
268321,
268323,
268324,
268325,
268326,
268327,
268328,
268367,
268368,
268379,
268380,
268404,
268406,
268445,
268449,
268453,
268454,
268455,
268456,
268487,
268488,
268588,
268601,
268606,
268614,
268628,
268630,
268633,
268635,
268687,
268688,
268821,
268822,
269012,
269014,
269158,
269159,
269488,
269489,
270712,
270715,
270716,
270725,
270726,
270728,
270729,
270730,
270731,
270732,
270733,
270735,
270736,
270737,
270738,
270739,
270740,
270741,
270743,
270744,
270745,
270746,
270747,
270748,
270749,
270750,
270751,
270752,
270753,
270754,
270755,
270761,
270762,
270763,
270764,
270765,
270766,
270768,
270769,
270770,
270771,
270772,
270773,
270774,
270775,
270776,
270777,
270778,
270779,
270780,
270781,
270782,
270783,
270784,
270786,
270787,
270788,
270789,
270790,
270791,
270792,
270793,
270794,
270795,
270796,
270797,
270798,
270799,
270800,
270801,
270802,
270803,
270805,
270806,
270807,
270821,
270822,
270840,
270847,
270848,
270849,
270850,
270851,
270852,
270853,
270854,
270855,
270856,
270857,
270858,
270859,
270860,
270861,
270862,
270863,
270864,
270880,
270883,
270884,
270906,
270907,
270909,
270911,
270912,
270913,
270914,
270915,
270916,
270917,
270918,
270919,
271081,
271082,
271085,
271086,
271088,
271089,
271090,
271091,
271235,
271236,
271469,
271470,
271471,
271472,
271473,
271474,
271475,
271476,
271477,
271478,
271506,
271507,
271512,
271513,
271514,
271515,
271516,
271517,
271521,
271522,
271523,
271524,
271525,
272198,
272199,
273442,
273582,
273584,
273585,
273586,
273588,
273589,
273590,
273591,
273592,
273593,
273594,
273595,
273596,
273648,
273649,
273722,
273723,
273879,
273880,
273881,
273882,
273894,
274622,
274640,
274641,
274666,
274667,
274668,
274669,
274670,
274672,
274673,
274674,
274675,
274677,
274678,
274679,
274681,
274863,
274864,
274865,
274866,
274867,
274868,
274869,
274870,
274871,
274872,
274873,
274874,
274875,
274876,
274877,
274878,
274879,
274880,
274881,
274882,
274883,
274884,
275075,
275938,
275939,
275941,
275942,
275943,
275944,
275945,
275946,
275947,
275948,
275949,
275950,
275951,
275952,
278238,
278451,
278453,
278586,
278590,
279188,
279192,
279279,
279280,
279625,
279627,
281500,
281645,
281646,
281647,
281649,
281693,
281697,
281967,
281972,
282639,
282640,
282641,
282643,
282644,
282645,
282646,
282647,
282648,
282649,
282650,
282651,
282652,
282653,
282654,
282655,
282656,
282657,
282658,
282659,
282660,
282661,
283115,
283116,
283119,
283120,
283154,
283155,
283355,
283356,
283568,
283569,
283702,
283703,
283820,
283821,
283822,
286013,
286014,
286507,
286513,
286678,
286679,
287148,
287248,
287422,
287426,
287489,
287555,
287577,
287584,
287618,
288367,
288762,
288805,
288886,
289008,
289010,
289020,
289029,
289046,
289049,
289056,
289227,
289231,
289309,
292546,
292548,
292549,
292554,
295103,
295104,
295105,
295106,
297884,
297885,
297886,
297887,
298506,
298773,
298775,
298778,
298780,
299633,
299634,
299635,
299636,
299637,
299638,
299639,
299640,
299641,
299642,
299643,
299644,
300089,
300094,
300592,
300725,
303066,
316681,
316682,
323082,
323083,
323084,
323085,
323086,
327033,
327034,
327035,
327036,
327333,
331184,
331720,
331724,
338440,
339592,
344514,
1229004,
},
["Arrojar hacha"] = {
237870,
237879,
237880,
237881,
237882,
237886,
244206,
252324,
262152,
262153,
},
["Niebla vil"] = {
237872,
240907,
},
["Montar vehículo - Prefijado"] = {
237873,
305112,
},
["Activador general 1 a sí mismo"] = {
237874,
},
["Poción de sanación valerosa"] = {
237875,
},
["Poción de armadura valerosa"] = {
237876,
},
["Envenenado con energía vil"] = {
237887,
},
["Carga desdeñosa"] = {
237891,
238462,
238469,
},
["Choque sombrío"] = {
237892,
237893,
237894,
237895,
237896,
237901,
237902,
},
["Espíritu calmo"] = {
237897,
},
["Cólera de Daumyr"] = {
237898,
237899,
237905,
237906,
238001,
},
["Tótem oleada vil"] = {
237903,
243224,
},
["Cosmético- Estado de aura de fantasma rojo"] = {
237904,
},
["Escudo de corrupción"] = {
237907,
},
["Detonación rúnica"] = {
237908,
237910,
237911,
237912,
237914,
239021,
},
["Iniciar canalización"] = {
237909,
},
["Inundación de Daumyr"] = {
237915,
},
["\"¡Cabalgamos!\" - Completo - Muñeco"] = {
237916,
},
["Mareas vivas"] = {
237918,
237920,
241892,
258787,
460436,
},
["Persecución"] = {
237938,
257407,
285632,
320654,
363952,
366545,
366558,
398800,
398946,
405705,
417023,
422655,
422667,
434532,
434533,
1213252,
1213323,
1256816,
1260228,
1260235,
1260236,
1260393,
1260394,
1260395,
1260396,
1260397,
1260399,
1260400,
1260401,
1260402,
1260403,
1260404,
1260405,
1260406,
1260407,
1260408,
1260409,
1260410,
1260412,
1260413,
1260414,
1260415,
1260416,
1260417,
1260418,
1260419,
1260420,
1260421,
1260422,
1260423,
1277375,
1298123,
1298125,
1302329,
1302330,
1302331,
1302332,
1307057,
},
["Tótem Nexo terrestre vil"] = {
237942,
},
["Escena de cliente: Todos los PNJ festejan - IGC"] = {
237944,
},
["Sangre del padre"] = {
237945,
237946,
},
["Ira del rabioso"] = {
237947,
1236727,
1236728,
1241723,
},
["Choque de escarcha"] = {
237948,
258690,
263999,
270499,
289439,
290441,
385963,
404437,
429659,
},
["Conocimiento ancestral"] = {
237949,
237952,
},
["Ídolo drogbar"] = {
237951,
237953,
237954,
237955,
},
["Reducción de daño de caída"] = {
237956,
274236,
},
["Ancestro Pezuñacero"] = {
237974,
237976,
237992,
238022,
238023,
238025,
},
["Refuerzos raros"] = {
237993,
},
["Remanencia de luz"] = {
237994,
238028,
},
["Zapador mediocre"] = {
237995,
},
["Llama vil abrasadora"] = {
237996,
238000,
238003,
1216945,
1287627,
},
["Savia débil"] = {
237997,
},
["Espíritu - Visual - Estado"] = {
238002,
238663,
},
["Nova de fuerza cataclísmica"] = {
238005,
},
["Vehículo - Muñeco 1"] = {
238007,
},
["Vehículo - Muñeco 2"] = {
238008,
},
["Minerva - Montar Daumyr - Bomba va"] = {
238009,
},
["Invoca Chamán Crin de río"] = {
238013,
},
["Orbe de valor"] = {
238014,
238017,
238019,
238020,
243584,
},
["Advertir a los jugadores de Nova de fuerza"] = {
238016,
},
["Águilas de Cuerno del Cielo preparadas"] = {
238034,
},
["Ecos de luz"] = {
238035,
238037,
238041,
238311,
},
["Canalización de Mor'zul"] = {
238036,
},
["Festín de carroñeros"] = {
238042,
},
["Congelamiento de runa"] = {
238043,
},
["Látigo de las sombras"] = {
238044,
},
["Ojos bien abiertos"] = {
238045,
},
["Calvario interminable"] = {
238046,
},
["Luz de la estrella vespertina"] = {
238047,
},
["Garras pulverizadoras"] = {
238048,
405300,
},
["Luz lunar centelleante"] = {
238049,
},
["Recuperación eterna"] = {
238050,
},
["Serpientes reptantes"] = {
238051,
},
["Flechas certeras"] = {
238052,
},
["Fauces de la mangosta"] = {
238053,
},
["Intensidad de Aegwynn"] = {
238054,
},
["Precalentamiento"] = {
238055,
273331,
273332,
273333,
},
["Lanza obsidiana"] = {
238056,
},
["Jarabe de oscuridad"] = {
238057,
},
["Tentáculos reanimadores"] = {
238058,
},
["Personalidad múltiple"] = {
238059,
316473,
316481,
316484,
316510,
316528,
316529,
316536,
316600,
},
["Munificencia de Tyr"] = {
238060,
},
["Sentencia justiciera"] = {
238062,
238996,
267610,
267611,
},
["Indulgencia"] = {
238063,
},
["Caricia de los naaru"] = {
238064,
},
["Oscuridad demoníaca"] = {
238065,
},
["Estrangulador"] = {
238066,
},
["Métricas del sable"] = {
238067,
},
["Desestabilización elemental"] = {
238069,
},
["Martillo fulgurante"] = {
238070,
},
["Levantamareas"] = {
238071,
},
["Aventador"] = {
238072,
},
["La mano izquierda de la oscuridad"] = {
238073,
238998,
},
["Huracán de espadas"] = {
238075,
261581,
261583,
385512,
388903,
439601,
},
["Pulso de la batalla"] = {
238076,
},
["Bastión de los Aspectos"] = {
238077,
},
["Escalofríos rúnicos"] = {
238079,
},
["Heraldo de la muerte"] = {
238080,
},
["Almas en erupción"] = {
238082,
243160,
},
["Crecer y menguar"] = {
238083,
239952,
},
["Furia de Ashamane"] = {
238084,
240670,
},
["Remiendo muscular"] = {
238085,
},
["Alegría de primavera"] = {
238086,
240484,
},
["Trueno azotador"] = {
238087,
243234,
},
["Pies eólicos"] = {
238088,
240777,
},
["Garras enlazadas"] = {
238089,
},
["Avaricia de Aluneth"] = {
238090,
},
["Calor del fénix"] = {
238091,
240671,
},
["Lluvia helada"] = {
238092,
240555,
270232,
270233,
373131,
389604,
389620,
389637,
389966,
389971,
390180,
390186,
390191,
390205,
394074,
395191,
},
["Soltar báculo"] = {
238093,
},
["Nieblas efundidas"] = {
238094,
},
["Maestro de la combinación"] = {
238095,
240672,
},
["Defensor de la verdad"] = {
238097,
240059,
},
["Bendición de la Crematoria"] = {
238098,
242981,
},
["Tiranía del dolor"] = {
238099,
242094,
},
["Misericordia del ángel"] = {
238100,
},
["Estimulación mental"] = {
238101,
240673,
},
["Brebaje espeso"] = {
238102,
240523,
240525,
},
["Vigor de Hoja terrorífica"] = {
238103,
},
["Vorágine creciente"] = {
238105,
381707,
},
["Vientos de cambio"] = {
238106,
381517,
381518,
383059,
},
["Semillas siniestras"] = {
238108,
},
["Fauces de las sombras"] = {
238109,
242922,
},
["Alma de la matanza"] = {
238111,
240432,
},
["Sangre prometida"] = {
238112,
},
["Escamas resplandecientes"] = {
238113,
},
["Bebedor de almas"] = {
238114,
240558,
},
["Rompetronos"] = {
238115,
},
["Garras negras"] = {
238116,
},
["Embate caótico"] = {
238117,
},
["Invocación circadiana"] = {
238119,
240606,
240607,
},
["Fragilidad del flebotomista"] = {
238120,
},
["Se anuncia lluvia de garras"] = {
238121,
},
["Comandante Cobra"] = {
238123,
243042,
},
["Ráfagas de ciclón"] = {
238124,
242712,
},
["Ecos de Ohn'ara"] = {
238125,
},
["Espacio-tiempo"] = {
238126,
240689,
240692,
},
["Vuelo ígneo"] = {
238127,
260287,
},
["Erupción glacial"] = {
238128,
242851,
},
["Trago rápido"] = {
238129,
383764,
388505,
},
["Susurros de Shaohao"] = {
238130,
242400,
},
["Amanecer sagrado"] = {
238132,
243174,
},
["Adepto bendito"] = {
238133,
242869,
},
["Juez indigno"] = {
238134,
},
["Barrera eterna"] = {
238135,
},
["Onda cósmica"] = {
238136,
243241,
},
["Látigo de demencia"] = {
238137,
240843,
344838,
},
["Circulación siniestra"] = {
238138,
},
["Dado cargado"] = {
238139,
240837,
256170,
256171,
1216708,
},
["Frenesí voraz"] = {
238140,
240836,
242705,
243454,
243455,
253295,
253804,
253857,
254003,
254016,
254148,
255585,
255593,
255605,
260087,
278529,
279607,
297896,
297897,
298424,
298428,
305915,
323546,
323557,
337045,
355315,
1307765,
1307768,
},
["Tormenta sísmica"] = {
238141,
},
["Llamas lacerantes"] = {
238142,
240842,
334046,
334168,
},
["Aguas profundas"] = {
238143,
276816,
295530,
295531,
295570,
301875,
301877,
301879,
301882,
313173,
313186,
313187,
313190,
1284945,
1284952,
},
["Desgarro de almas"] = {
238144,
242834,
324012,
336749,
1259677,
1259682,
1259683,
1259684,
},
["Ascensión de Thal'kiel"] = {
238145,
242832,
},
["Falla llameante"] = {
238146,
242983,
243045,
423874,
423884,
1280875,
},
["Precisión de verdugo"] = {
238147,
242188,
262128,
272866,
272867,
272870,
386633,
386634,
},
["Muerte y gloria"] = {
238148,
},
["Trueno de Neltharion"] = {
238149,
243016,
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
238215,
238216,
238217,
238218,
238219,
238220,
238221,
238222,
238223,
238224,
238225,
238226,
238227,
238228,
238229,
238230,
238231,
238232,
238233,
238235,
238236,
238237,
238238,
238239,
238240,
238241,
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
238278,
238279,
238280,
238281,
238282,
238283,
238284,
238285,
238286,
238287,
238288,
238289,
238290,
238291,
238292,
238293,
238294,
238295,
238296,
238297,
238298,
238436,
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
239910,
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
271733,
305183,
306454,
449788,
},
["Haz de pilón"] = {
238244,
238335,
240630,
},
["Cadena atrapante"] = {
238253,
},
["Invocar Espíritu tauren enfadado"] = {
238299,
},
["Terreno difícil"] = {
238300,
369336,
369337,
},
["Invocar Espíritu altonato dócil"] = {
238301,
},
["Fel Rain"] = {
238306,
238307,
238312,
238313,
},
["Insignia de prueba"] = {
238308,
},
["Escala de modificación 100%"] = {
238309,
362346,
},
["Invocar Nodo lucrativo"] = {
238314,
238404,
},
["Remanencia vil"] = {
238316,
238408,
},
["Transformación de altonato"] = {
238317,
},
["Prisión arcana"] = {
238318,
238320,
238321,
238322,
238323,
398947,
1237728,
},
["Remolino tormentoso"] = {
238319,
238326,
238327,
238334,
},
["Calabozo de duelo de mascotas: Gnomeregan"] = {
238324,
285637,
286154,
},
["Destierro blanco - Estado - Sin sonido"] = {
238325,
},
["Invocar Espíritu altonato perturbado"] = {
238409,
238411,
238412,
238414,
},
["Aura de cobertura de jugador"] = {
238413,
},
["Invocar Fosa común"] = {
238415,
},
["Ecos viles"] = {
238416,
238417,
238419,
238420,
},
["Invocar Diario"] = {
238421,
},
["Tribus de Altamontaña"] = {
238423,
},
["Aura de cobertura de jugador - Marcar sanación"] = {
238425,
},
["7.2 Broken Shore: zto - Drogbar Fists (RKS)"] = {
238426,
},
["Llamado"] = {
238427,
335477,
337100,
435227,
},
["Llama aterradora explosiva"] = {
238429,
238430,
238455,
340796,
342560,
},
["Cinemáticas - Prueba - Iluminación"] = {
238433,
},
["Megapatada"] = {
238437,
},
["Aura de cobertura de jugador - Marcar resurrección"] = {
238438,
},
["Invocar Súcubos"] = {
238439,
238440,
238441,
},
["Dar antídoto"] = {
238444,
},
["Invocar Señor del foso reanimado"] = {
238447,
},
["Corcel iracundo de azufre del Señor abisal"] = {
238452,
},
["Corcel iracundo detestable del Señor abisal"] = {
238454,
},
["Invocar Cráneo de Señor del foso"] = {
238456,
},
["Invocar Cuerno"] = {
238457,
},
["Invocar Gusano"] = {
238458,
265478,
},
["Residuo de almas"] = {
238459,
358495,
},
["Runa de valor"] = {
238466,
},
["Luz de los Tejesueños"] = {
238467,
},
["Escamas endurecidas por energía vil"] = {
238471,
243184,
},
["Extinguir vida"] = {
238472,
238475,
},
["Endurecer escamas viles"] = {
238473,
},
["CA"] = {
238474,
},
["Escamas debilitadas"] = {
238476,
},
["Biblioteca maravillosa"] = {
238477,
238479,
243488,
243489,
243490,
243491,
243492,
243493,
243600,
243601,
243602,
243603,
243606,
243607,
243608,
243823,
},
["A las Tierras de las sombras"] = {
238478,
},
["Ficción obstaculizante"] = {
238480,
},
["Invoca un corcel vil"] = {
238481,
},
["Biografía encantadora"] = {
238483,
238484,
},
["¡Ventaja!"] = {
238485,
239221,
239223,
239224,
239227,
377060,
377061,
377062,
},
["Introducción completa"] = {
238491,
},
["Invocar Nodos demoníacos"] = {
238494,
238495,
238496,
},
["Sigilo de lirio crepuscular"] = {
238497,
238507,
238508,
},
["Piedra de terror"] = {
238498,
},
["Golpe de las sombras"] = {
238499,
243960,
253323,
253324,
255861,
257644,
283442,
313994,
404415,
407796,
407797,
407801,
407856,
408160,
443162,
461814,
1253316,
1254236,
1254935,
1261726,
1264748,
1296054,
1296055,
},
["Maestro de las sombras"] = {
238500,
},
["Llama aterradora concentrada"] = {
238502,
238505,
},
["Descarga de terror concentrada"] = {
238503,
},
["Arcane Dissolve Out"] = {
238504,
255976,
},
["Resistencia - Disolución"] = {
238506,
},
["Marcha de los Marchitos"] = {
238509,
238510,
238511,
238512,
},
["Lanzar cajón de lenguavermis"] = {
238520,
238522,
},
["Marca de la Resistencia"] = {
238521,
},
["Carrera de caballos - Portal - Visual"] = {
238525,
},
["Trampa arqueológica - Tauren de Altamontaña"] = {
238528,
},
["Viaje a Cornisa Alavil"] = {
238529,
},
["Trampa arqueológica - Demoníaco"] = {
238531,
},
["Transposición"] = {
238532,
246141,
246866,
},
["Absorbiendo poder de Elune"] = {
238533,
},
["Lubricar engranajes"] = {
238534,
},
["Lanzar gesta de Altamontaña DS"] = {
238536,
},
["Preparar gesta de Brillo de Aviana"] = {
238539,
},
["Alivio demoníaco"] = {
238543,
},
["Gusano enterrado - Ensañar"] = {
238544,
},
["Clara - Desaparición de espíritu"] = {
238545,
},
["Robar Corcel vil"] = {
238547,
},
["Nota de investigación de artefacto despojada"] = {
238548,
},
["Comenzar fase 2"] = {
238549,
},
["Brebaje salvaje"] = {
238550,
},
["Festín del Cazador"] = {
238551,
},
["Arrojar hueso"] = {
238552,
238553,
},
["Invocar Águila de guerra introductoria"] = {
238554,
},
["Runa vantus: Tumba de Sargeras"] = {
238555,
238577,
238578,
238579,
},
["[DNT] Activar forja de artefacto oculto"] = {
238556,
},
["Conversación - Parte I"] = {
238557,
},
["Cuello anillado"] = {
238561,
},
["Bilis negra"] = {
238563,
},
["Aura de guardián JR"] = {
238564,
},
["Envenenado por energía vil"] = {
238565,
},
["Cuidadora de murciélagos - Alavil salvaje con cadenas"] = {
238567,
},
["Lanzamiento de la gesta de la Advertencia de Azeroth"] = {
238571,
},
["Teletransportar a Pantanal"] = {
238581,
},
["Arruinamentes"] = {
238584,
316711,
316713,
},
["Machaque odioso"] = {
238586,
251626,
253613,
},
["Trato oscuro"] = {
238591,
267407,
267409,
273405,
273406,
442184,
},
["Hoja desgarradora"] = {
238594,
253610,
},
["Taxi en girocóptero"] = {
238596,
},
["Salto 01"] = {
238597,
238638,
},
["Salto 02"] = {
238599,
},
["Latidos lentos"] = {
238600,
},
["Saludo de Vethir"] = {
238604,
},
["Erupción arcana"] = {
238605,
238606,
299072,
375749,
385037,
385041,
385075,
385076,
385077,
385078,
385079,
398978,
398980,
474414,
1228264,
1246208,
},
["Crédito de muerte final"] = {
238608,
},
["Montar Alavil salvaje - Seguro"] = {
238609,
},
["Crédito de gesta completa"] = {
238610,
},
["Viaja al Martillo vil"] = {
238611,
},
["Primer crédito de muerte"] = {
238612,
},
["Segundo crédito de muerte"] = {
238613,
},
["Sangrado periódico"] = {
238614,
238615,
},
["Saludar a Lobohalcón"] = {
238625,
},
["Maldición de gusanos"] = {
238626,
238628,
238629,
},
["Prueba de Doug - hechizo nuevo "] = {
238631,
},
["Prueba de Doug - hechizo nuevo para visuales"] = {
238632,
},
["Fiesta nocturna"] = {
238633,
238635,
},
["Cosmético - Puño drogbar - Bloqueador"] = {
238634,
},
["Cosmético - Lanzamiento de naturaleza (instantáneo)"] = {
238636,
},
["IAQ - Botín"] = {
238640,
},
["Marcar Ryanna"] = {
238644,
},
["Ola de las sombras"] = {
238650,
238652,
238653,
238654,
238655,
238656,
458873,
458874,
458875,
458876,
1222964,
1222965,
1281552,
1281553,
1281555,
1281557,
1283636,
1283638,
1283783,
},
["Bramido salvaje"] = {
238657,
241758,
1303951,
},
["Espíritu salvaje"] = {
238658,
328520,
},
["Flagelo salvaje"] = {
238660,
289384,
401366,
1237889,
},
["Aparición salvaje"] = {
238664,
238665,
238670,
238671,
},
["Escape de Tugar"] = {
238667,
},
["Haz arcano vil (cosmético)"] = {
238672,
},
["Ensañar"] = {
238674,
239280,
239556,
241657,
},
["Vientos salvajes"] = {
238676,
238680,
241755,
357896,
357903,
357907,
357908,
385748,
428816,
428907,
428915,
428918,
},
["Sátira asfixiante"] = {
238678,
},
["Actualización"] = {
238683,
},
["Lanza de venganza"] = {
238690,
238691,
},
["Colocación de explosivo"] = {
238699,
},
["Thisalee está cerca"] = {
238702,
239119,
239202,
},
["Transformar Gusano enterrado"] = {
238703,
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
["Bolsillos polvorientos"] = {
238986,
},
["Jugadores en verificación de instancia"] = {
238987,
346150,
},
["Espinas punzantes"] = {
238990,
238991,
},
["Ira de los vrykul"] = {
238992,
},
["Efecto especial de muerte"] = {
238993,
288542,
288556,
},
["Fuego vil fulminante"] = {
238994,
},
["Sacerdote - Flotar - Prueba"] = {
238997,
},
["Biología arcana"] = {
239000,
243307,
},
["Corpóreo"] = {
239002,
464371,
},
["Disonancia"] = {
239006,
239007,
239014,
239015,
288572,
312855,
343090,
364447,
409126,
1249584,
1249585,
1267201,
1268666,
1295191,
},
["Invocar Águila de guerra de tauren cautivo"] = {
239009,
},
["8.0 Prototype - Despawn Ecology Controller"] = {
239011,
},
["RShwayder Test 01"] = {
239012,
},
["Engranaje bélico templeluz"] = {
239013,
250830,
251486,
251487,
254808,
},
["Palidez de alma"] = {
239016,
239978,
},
["Destruir nave de la Legión"] = {
239017,
241543,
241682,
},
["Cosméticos de guardián"] = {
239018,
},
["Marcar Thisalee - Personaje con misión"] = {
239019,
239127,
},
["Lanza a la espalda"] = {
239020,
},
["Cuidado"] = {
239023,
},
["Combate cosmético de Illidan"] = {
239024,
243271,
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
["Concordancia de Legión caída"] = {
239042,
242583,
242584,
242586,
243096,
},
["Arsenal: Armas de Gladiador salvaje"] = {
239043,
},
["Ofrenda para Aviana colocada"] = {
239044,
},
["Lasan - Etapa 0 - Conversación de introducción"] = {
239045,
},
["Mayla - Etapa 2 - Conversación de solicitud de asistente"] = {
239046,
},
["Krolusko de obsidiana"] = {
239049,
},
["Aura: Listo para el portal"] = {
239051,
},
["Llamado de araña"] = {
239052,
239053,
},
["Pisotón - Crédito"] = {
239055,
},
["Madeja vil"] = {
239056,
363299,
363301,
},
["Guardia condenado - LT - Emboscada - Conversación"] = {
239059,
},
["Niebla vil - Invisible"] = {
239060,
},
["\"Lobo solitario\" aceptado"] = {
239061,
},
["Lasan y Mayla - Fase 5 - Escolta - Conversación"] = {
239066,
},
["Explosión de fragmento"] = {
239068,
239069,
239071,
248801,
},
["Saltos hozen"] = {
239897,
242670,
},
["Lasan, Mayla y Comandante - Fase 9 - Eliminar conversación"] = {
239073,
},
["Conducto sombrío"] = {
239084,
239085,
},
["Crédito de muerte: Ubicación de avistador"] = {
239087,
},
["Corrompido con energía vil"] = {
239088,
239444,
},
["Sombrero gigante"] = {
239090,
},
["Lasan y Mayla - Fase 6 - Revisar órdenes - Conversación"] = {
239091,
},
["_JKL - Async"] = {
239092,
},
["Arrojar tomo arcano"] = {
239101,
239113,
240429,
242836,
242837,
},
["Creación espontánea - Aparición"] = {
239105,
},
["Matar jefe demoníaco"] = {
239108,
},
["Desintegración espontánea - Aparición"] = {
239111,
},
["Asalto de Altamontaña - Conversación"] = {
239115,
},
["Lasan - Etapa 10 - Escape - Conversación"] = {
239116,
},
["Búsqueda de tesoros - Rastreo de misión"] = {
239121,
},
["_JKL - Async Test"] = {
239122,
},
["Portal - Llamado"] = {
239123,
},
["Conversación - Arax'ath - TH"] = {
239124,
},
["Activador de retorno"] = {
239125,
},
["Goldrinn - Llamado"] = {
239126,
},
["Viaje a Muro celeste"] = {
239128,
},
["_JKL - Async Setup"] = {
239133,
},
["Lasan - Etapa 6 - Se va - Conversación"] = {
239134,
},
["Erupción atormentada"] = {
239135,
239136,
239144,
},
["Esenciavil"] = {
239137,
},
["Mejora de Esenciavil"] = {
239138,
239139,
239140,
239141,
},
["Libro del invierno eterno"] = {
239145,
239156,
242838,
},
["Arrojar tomo de escarcha"] = {
239146,
240380,
240384,
242839,
},
["Thisalee - Regresar a Santuario"] = {
239148,
239241,
},
["Fragmentación espontánea"] = {
239153,
239158,
239159,
241697,
241728,
},
["Apretón de gravedad"] = {
239154,
239155,
},
["Vil - Disolución"] = {
239160,
254220,
},
["Tomo del silencio interminable"] = {
239161,
239162,
240556,
242840,
},
["Arrojar tomo del silencio"] = {
239163,
240554,
242841,
},
["Elegir libro"] = {
239165,
},
["\"Avance de la naturaleza\" aceptado"] = {
239170,
},
["Energía vil fundida"] = {
239172,
239178,
240249,
240363,
240364,
241556,
241557,
250907,
},
["Lluvia de fuego"] = {
239173,
239176,
240095,
240096,
241291,
242638,
249398,
249399,
249400,
270548,
308801,
308807,
335189,
371913,
407122,
407123,
418554,
418555,
442950,
447403,
1214467,
1293522,
1293523,
1293524,
},
["Aplicar fase de combate de Claro de la Luna"] = {
239174,
},
["Extracción"] = {
239181,
239183,
239195,
251866,
316066,
318222,
321107,
385032,
400315,
400841,
407051,
407054,
412603,
412604,
435110,
1286789,
},
["Cosmético - Zona de fuego - Visual"] = {
239182,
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
["Escena final"] = {
239198,
239200,
239497,
239498,
239499,
240181,
277512,
},
["Charco de ácido"] = {
239208,
239209,
239210,
313672,
316047,
316049,
438956,
},
["Oscuridad persistente"] = {
239212,
323347,
323365,
323378,
419670,
419671,
420588,
442577,
442580,
442581,
457056,
457273,
1280075,
},
["Combustión vil"] = {
239213,
},
["Mirada cegadora"] = {
239215,
239217,
239232,
},
["Teletransportar a Cueva supersecreta"] = {
239218,
},
["Teletransportar desde la Cueva supersecreta"] = {
239219,
},
["Protección de Thunderaan"] = {
239222,
},
["Crear cargamento - Tropa - Guerrero - Fuerza de ataque"] = {
239228,
},
["Construir tropa - Guerrero - Fuerza de ataque"] = {
239229,
},
["Volar a zona segura"] = {
239231,
},
["Destrucción concentrada"] = {
239235,
239236,
239237,
239238,
},
["Cosmético - Torbellino"] = {
239239,
},
["Salto de plataforma - Este > Norte"] = {
239240,
},
["Salto de plataforma - Norte > Este"] = {
239252,
},
["Salto de plataforma - Este > Sur"] = {
239257,
},
["Salto de plataforma - Norte > Oeste"] = {
239258,
},
["Salto de plataforma - Oeste > Norte"] = {
239259,
},
["Salto de plataforma - Oeste > Sur"] = {
239260,
},
["Salto de plataforma - Sur > Oeste"] = {
239261,
},
["Salto de plataforma - Sur > Este"] = {
239262,
},
["Salto de plataforma - Tierra - Cosmético"] = {
239263,
},
["Tormenta de veneno"] = {
239265,
239266,
239268,
239269,
452881,
1309418,
},
["Detonación flamígera"] = {
239267,
},
["Puragua"] = {
239270,
298290,
310557,
1328463,
},
["Crear cargamento - Tropa - Caballero de la muerte - Atracahielos caballero de ébano"] = {
239273,
},
["Construir tropa - Caballero de la muerte - Atracahielos caballero de ébano"] = {
239274,
},
["Fuego vil aterrador"] = {
239275,
},
["Torrente rugiente"] = {
239277,
239279,
},
["Redes viscosas"] = {
239278,
239281,
},
["Lanzar glóbulo"] = {
239284,
239286,
},
["Hebras ardientes"] = {
239288,
},
["Crédito de muerte: Fuego"] = {
239289,
},
["Cruzado justo"] = {
239293,
239294,
},
["Transformación de Karla"] = {
239299,
},
["Regreso a Puragua"] = {
239300,
298308,
},
["Teletransporte: Sombrero de Akazamzarak"] = {
239303,
},
["Puñetazo torrencial"] = {
239310,
},
["\"Lazo arbóreo\" aceptado"] = {
239311,
},
["Crear cargamento - Tropa - Cazador de demonios - Shivarra"] = {
239312,
},
["Construir tropa - Cazador de demonios - Shivarra"] = {
239313,
},
["Crear cargamento - Tropa - Druida - Celadores de la Arboleda"] = {
239318,
},
["Construir tropa - Druida - Celadores de la Arboleda"] = {
239319,
},
["Crear carga - Tropa - Cazador - Cazadores Natonocturno"] = {
239321,
},
["Construir tropa - Cazador - Cazadores Natonocturno"] = {
239322,
},
["Crear cargamento - Tropa - Monje - Maestros de la serenidad"] = {
239324,
},
["Construir tropa - Monje - Maestros de la serenidad"] = {
239325,
},
["Cuerno de Helya - Cauce de almas"] = {
239328,
},
["Estallido infernal"] = {
239330,
},
["Filtrar energía vil"] = {
239331,
},
["Desterrar Pesadillas"] = {
239334,
},
["Ice Lance"] = {
239335,
},
["Presencia purificadora"] = {
239336,
},
["Invocar campeón"] = {
239341,
239346,
},
["Invocar a Daglop"] = {
239342,
},
["Demonio acompañante"] = {
239343,
239353,
},
["Infazzar escapó"] = {
239345,
},
["Energía vil curiosa"] = {
239351,
},
["Demonio acompañante - Limpieza"] = {
239354,
},
["Apostador - Conversación de introducción"] = {
239355,
},
["Mordida de campeón"] = {
239356,
},
["Invocación de portal"] = {
239357,
258614,
306799,
},
["Estallido angustioso"] = {
239358,
},
["Cosmético de la luz aberrante"] = {
239359,
},
["Aberrance Pop Cover"] = {
239360,
},
["Cosmético vil aberrante"] = {
239361,
},
["Pez globo delicioso"] = {
239362,
239369,
239375,
239388,
239393,
239403,
},
["Hipogrifo espectral presto"] = {
239363,
},
["Crear cargamento - Tropa - Paladín - Cruzados de la Mano de plata"] = {
239365,
},
["Construir tropa - Paladín - Cruzados de la Mano de plata"] = {
239366,
},
["Crear carga - Tropa - Sacerdote - Sacerdotes encapuchados"] = {
239367,
},
["Construir tropa - Sacerdote - Sacerdotes encapuchados"] = {
239368,
},
["Crear cargamento - Tropa - Pícaro - Asesinos de Ravenholdt"] = {
239370,
},
["Construir tropa - Pícaro - Asesinos de Ravenholdt"] = {
239371,
},
["Lanzar hechizo de las sombras de Elune"] = {
239372,
},
["Crear cargamento - Tropa - Chamán - Protectores del Anillo de la Tierra"] = {
239373,
},
["Construir tropa - Chamán - Protectores del Anillo de la Tierra"] = {
239374,
},
["Construir tropa - Brujo - Demonios guardianes viles"] = {
239377,
},
["Vinculado al Fragmento ancestral"] = {
239380,
239437,
},
["Transportando cubo"] = {
239387,
239397,
272333,
1239523,
},
["Soltar cubeta"] = {
239389,
239410,
},
["Fragmento ancestral de vinculación"] = {
239390,
},
["Beneficio de un 20%"] = {
239395,
},
["Beneficio de mitigación de un 10%"] = {
239396,
},
["Preparar gesta No puedes quitarme el cielo"] = {
239400,
},
["Punzadas de culpa"] = {
239401,
},
["Vórtice punzante"] = {
239402,
239405,
239406,
240919,
240920,
240922,
242482,
},
["Tocado por la luz"] = {
239408,
},
["Celumbra, la Dicotomía nocturna"] = {
239412,
},
["Refugio eterno de la centinela"] = {
239413,
241331,
241846,
},
["Percha de la vigilancia"] = {
239414,
241332,
242066,
},
["Valor inalterable de Rethu"] = {
239415,
241330,
242597,
242599,
242601,
},
["Crédito de muerte de Thunderaan"] = {
239416,
},
["Vientos negros"] = {
239417,
239418,
241988,
242002,
242008,
242017,
},
["Eventos de final"] = {
239421,
},
["Tiburón aterrador"] = {
239423,
239424,
239430,
239434,
239435,
239436,
},
["Cosmético - Círculo demoníaco gigante"] = {
239440,
},
["Portal a Acherus"] = {
239443,
239445,
},
["Rescatar"] = {
239447,
268296,
321938,
474222,
},
["Sonido de portal"] = {
239449,
},
["Tempestad de escarcha"] = {
239450,
239595,
239640,
239641,
239896,
},
["Vendaval helado"] = {
239451,
239452,
239527,
},
["Destruir cubo"] = {
239463,
},
["Hide Player Scene"] = {
239464,
285779,
},
["Sentimiento inexplicable"] = {
239465,
},
["Invocar Guía de visión"] = {
239466,
},
["Ciclón de tormenta de arena - Aleatorio"] = {
239467,
},
["Aura de idioma"] = {
239470,
},
["Crédito de muerte de Rohash"] = {
239472,
},
["Libera tu espíritu"] = {
239475,
},
["Crédito de muerte de Nezir"] = {
239478,
},
["Crédito de muerte de Anshal"] = {
239479,
},
["Escena de iceberg"] = {
239480,
},
["Espectro gélido"] = {
239481,
},
["Agarre de cámara"] = {
239483,
},
["Aparición de Illidan"] = {
239484,
},
["Desaparición de Illidan"] = {
239485,
},
["Erupción caótica"] = {
239486,
241004,
241005,
245017,
},
["Lobo comiendo"] = {
239490,
257295,
},
["Scenario Quest Available"] = {
239493,
},
["Colmillo envenenado"] = {
239504,
},
["Fingir muerte permanente (quemado, vil)"] = {
239512,
241337,
},
["Lethecus Kill Credit"] = {
239516,
},
["Reaction Aura"] = {
239517,
},
["Conversación con dragón de bronce"] = {
239518,
},
["Enviar evento - PNJ atemorizado"] = {
239521,
},
["Activador general 1 a Jarod"] = {
239542,
},
["Ingredientes preparados"] = {
239550,
},
["Visual de Caos controlado"] = {
239551,
239552,
239553,
},
["Conversación con dragón rojo 2"] = {
239555,
},
["Gesta de montura de Caballero de la Muerte 1"] = {
239557,
},
["Flagelo de las sombras"] = {
239558,
330437,
1235497,
1235584,
1235585,
1235586,
1265352,
},
["Charco de géiser vil"] = {
239562,
},
["Percepción demoníaca"] = {
239564,
},
["Salida de Gesta de montura de Caballero de la Muerte 1"] = {
239571,
},
["Te encontraste con Thisalee"] = {
239572,
},
["Globo de energía vil"] = {
239574,
},
["Bloqueador"] = {
239578,
243910,
253348,
274298,
276735,
280183,
280261,
406824,
465786,
465788,
465794,
1217192,
1217196,
1217197,
1218099,
1218100,
1218101,
1271771,
1271774,
1272150,
1272151,
1286085,
1293179,
1308090,
},
["Conversación - Costa Quebrada 1"] = {
239585,
},
["Conversación - Costa Quebrada 2"] = {
239588,
},
["Conversación - Costa Quebrada 3"] = {
239593,
},
["Conversación - Costa Quebrada 4"] = {
239594,
},
["Invocar un Ojo que todo lo ve"] = {
239623,
},
["Lanzamiento de misión del parche 7.2 de Legion"] = {
239624,
},
["Conversación - Costa Quebrada 5"] = {
239626,
},
["Conversación - Costa Quebrada 6"] = {
239627,
},
["Conversación - Costa Quebrada 7"] = {
239628,
},
["Conversación - Costa Quebrada 8"] = {
239629,
},
["Conversación - Costa Quebrada 9"] = {
239630,
},
["Esencia redimida"] = {
239638,
239757,
},
["Jefes - Regeneración de energía"] = {
239643,
},
["Tesoros viles"] = {
239645,
},
["Cazador épico"] = {
239647,
},
["Fuerzas de la orden"] = {
239648,
},
["Azote ley"] = {
239654,
239655,
239657,
},
["Mephistroth derrotado"] = {
239658,
},
["Enviar evento de derrota de Mephistroth por brujo de demonología"] = {
239659,
},
["Invocar tótem siniestro"] = {
239662,
239664,
239678,
239679,
239680,
},
["Detonación de alma"] = {
239666,
256899,
},
["Maldición del pirómano"] = {
239667,
239670,
},
["Llamada de la manada"] = {
239669,
239671,
},
["Explosión de fuego fatuo"] = {
239672,
},
["¿Pescaste algo?"] = {
239673,
},
["Conversación con tono de apostador"] = {
239682,
239683,
239684,
239685,
239686,
},
["Arrojar bolsa"] = {
239690,
},
["Campamento de la Legión infiltrado"] = {
239691,
239692,
},
["Embudo vital"] = {
239694,
239768,
239771,
},
["Sobreveste de alma"] = {
239697,
},
["Marca oscura"] = {
239739,
239742,
239819,
239824,
239825,
239828,
240398,
256915,
341900,
341903,
},
["Explosión caótica"] = {
239740,
426171,
},
["Explosión de Nihil"] = {
239746,
},
["Kil'jaeden derrotado"] = {
239747,
239763,
},
["Enviar demonología - Evento de Kil'jaeden derrotado"] = {
239748,
},
["Oleada de energía vil"] = {
239754,
239755,
239761,
239762,
239788,
239789,
239791,
239792,
239793,
239794,
246655,
246663,
246676,
249968,
249969,
249970,
250910,
},
["Reacción de hacha"] = {
239758,
},
["Enviar DK de Sangre - Evento de Kil'jaeden derrotado"] = {
239764,
},
["Tanque de guerra qiraji azul"] = {
239766,
},
["Tanque de guerra qiraji rojo"] = {
239767,
},
["Tanque de guerra qiraji morado"] = {
239769,
},
["Tanque de guerra qiraji negro"] = {
239770,
},
["Sin aliento"] = {
239775,
431958,
},
["Kvaldir Reparamares"] = {
239777,
},
["No puedes invocar Embudo vital"] = {
239779,
},
["Abalanzamiento vil"] = {
239780,
239783,
},
["Explosión de esencia"] = {
239781,
},
["Flagelo enorme"] = {
239782,
},
["Alimañas adicionales - Invocar cosmético"] = {
239784,
},
["Obelisco demoníaco"] = {
239785,
239852,
},
["Animación profana"] = {
239786,
},
["Céfiros de rejuvenecimiento"] = {
239787,
},
["Podredumbre de huesos inestable"] = {
239790,
},
["Cosmético - Pájaro en la boca"] = {
239799,
},
["Canal de lanzaorbe"] = {
239800,
},
["Carry Bag"] = {
239803,
},
["Marcar altar"] = {
239805,
},
["Armadura de la jaula de almas"] = {
239808,
},
["Disipado"] = {
239809,
},
["Criatura telúrica de Therazane"] = {
239815,
239831,
239832,
},
["Pico ensangrentado"] = {
239817,
},
["Gesta de montura de Caballero de la Muerte 3"] = {
239820,
},
["Explosión de runa profanada"] = {
239821,
239836,
},
["Alas de murciélago vil raídas"] = {
239826,
245779,
246465,
},
["¡Te están golpeando!"] = {
239827,
239830,
},
["Intro"] = {
239847,
},
["Esfera fulminante"] = {
239871,
},
["Cancelar Marea de sanación"] = {
239881,
},
["Bendición de Thunderaan"] = {
239882,
},
["Haz vil y de escarcha"] = {
239883,
},
["Arcane Channeling"] = {
239886,
239888,
},
["Haz vil y de aire"] = {
239892,
},
["Haz vil y de fuego"] = {
239893,
},
["Aura infernal"] = {
239898,
},
["Brebaje potenciador"] = {
239899,
},
["No-muerto feral invocado"] = {
239900,
239901,
},
["Haz de introducción"] = {
239903,
239904,
},
["Garrocha hozen"] = {
239905,
242065,
},
["Granadas Brebaje de tormenta"] = {
239906,
},
["Caja celeste de glaciar"] = {
239911,
},
["Escena"] = {
239912,
260706,
260707,
261031,
265351,
315716,
316231,
},
["Aura de acechador central"] = {
239913,
239914,
},
["Alijo de lenguavermis escondido despojado"] = {
239916,
},
["Protocolo de contención vil"] = {
239917,
239925,
239985,
239986,
},
["Resplandor"] = {
239918,
239919,
239921,
239924,
285369,
336066,
348286,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit"] = {
239922,
},
["Cancelar aura de Empapado"] = {
239926,
},
["Cancelar aura de introducción (Derecha)"] = {
239929,
},
["Santuario ancestral"] = {
239933,
},
["Fortaleza antigua"] = {
239934,
},
["Devolver bastón"] = {
239935,
},
["Sabiduría antigua"] = {
239936,
},
["Vientos antiguos"] = {
239937,
},
["Cancelar aura de introducción (Izquierda)"] = {
239938,
},
["Quemadura corrupta"] = {
239940,
},
["Aliento de escarcha"] = {
239941,
239947,
239948,
239992,
239993,
240281,
243789,
259336,
261558,
271764,
282404,
294266,
296568,
300548,
325831,
325834,
329211,
329212,
337578,
337579,
370072,
372727,
388696,
392484,
392491,
394070,
394816,
396762,
1278984,
1278985,
1278986,
},
["Temporizador de persecución de gusano enterrado"] = {
239942,
},
["Visual aleatorio de runa de JcJ"] = {
239945,
242756,
},
["Invocar arañuelo"] = {
239946,
260892,
260893,
266141,
},
["Reproducir escena: Torre de los magos desbloqueada"] = {
239949,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit and Cinematic"] = {
239955,
},
["Reproducir escena: Centro de mando desbloqueado"] = {
239956,
},
["Ciclón de Thunderaan"] = {
239957,
242401,
242402,
242403,
242404,
242405,
242406,
242407,
},
["Ciclón cosmético"] = {
239958,
},
["Potenciación de brebaje vil"] = {
239959,
},
["Aparición de Zarpaluna"] = {
239960,
},
["7.2 Broken Shore - Buildings - Nether Disruptor - Unlock Kill Credit and Play Scene"] = {
239961,
},
["Reproducir escena: Disruptor abisal desbloqueado"] = {
239962,
},
["Esfuerzo de guerra"] = {
239966,
},
["Sella tu destino"] = {
239967,
},
["El destino te sonríe"] = {
239968,
},
["Tormenta Abisal"] = {
239969,
258515,
258583,
},
["Tiempo de reutilización de campaña"] = {
239972,
},
["Teletransporte al Punto de liberación"] = {
239973,
244591,
},
["Secretos dracónicos - Aceptar conversación"] = {
239979,
},
["Conversación de todos los dragones listos"] = {
239980,
},
["DEBUG - Output PvP Template"] = {
239984,
},
["Lectura de códice - Crédito de muerte"] = {
239987,
},
["Invocar Vermis de escarcha"] = {
239989,
},
["Invocar a un Aleifir que pueda montarse"] = {
239994,
},
["Invocar a un Hrafsir que pueda montarse"] = {
239996,
},
["Invocar a un Erilar que pueda montarse"] = {
239997,
},
["Runa mística"] = {
239998,
240000,
},
["Conversación de lectura de códice"] = {
239999,
},
["Teletransportarse a Salón de la orden - Chamán"] = {
240001,
},
["Estado de orbe de fuego cosmética"] = {
240002,
},
["Ride Stage 2 Bombing Drake"] = {
240003,
},
["pattymack - Test - Hunter - Cobra Shot"] = {
240007,
},
["Cría de murciélago vil asustada"] = {
240008,
},
["Aullido del más allá"] = {
240009,
},
["Costa Quebrada - Cosmético - Ejército de muertos - 2 - Efecto periódico"] = {
240011,
},
["Escudo de Xeritas"] = {
240016,
},
["7.2 Broken Shore - Buildings - Activation Buff - Manager"] = {
240022,
},
["Invocar a Magatha"] = {
240023,
},
["AI Test - Nearby Unit Tracker"] = {
240025,
},
["Bug - Area Trigger Server Crash"] = {
240026,
},
["Lanzar Roca - Daño"] = {
240027,
},
["Counterspell"] = {
240029,
},
["Magatha está cerca"] = {
240030,
},
["Reproducir escena - Nave de la Legión de Azsuna"] = {
240031,
},
["Insignia de la Tribu de Altamontaña"] = {
240035,
},
["Multi-Shot"] = {
240038,
},
["Insignia de Legión caída"] = {
240039,
1249740,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (2v2)"] = {
240041,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (2v2)"] = {
240042,
},
["Corriente ley"] = {
240043,
},
["Escudo óseo cosmético"] = {
240046,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (3v3)"] = {
240047,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (3v3)"] = {
240048,
},
["Descarga ley"] = {
240050,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (10v10)"] = {
240051,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (10v10)"] = {
240052,
},
["Azotador fulminante"] = {
240054,
},
["Encender luz dorada"] = {
240055,
},
["Secreción suculenta"] = {
240061,
240063,
240065,
},
["Huesos"] = {
240064,
},
["Bloqueo de Fragor de sombra"] = {
240067,
},
["Aparición propia y de las invocaciones 1"] = {
240068,
},
["Aparición propia y de las invocaciones 2"] = {
240069,
},
["Aparición propia y de las invocaciones 3"] = {
240070,
},
["El honorable"] = {
240072,
},
["Ice Barrier"] = {
240074,
},
["Disparo cuidadoso"] = {
240075,
},
["Aparición propia y de las invocaciones 4"] = {
240076,
},
["Aparición propia y de las invocaciones 5"] = {
240077,
},
["Aparición propia y de las invocaciones 6"] = {
240078,
},
["Aparición propia y de las invocaciones 7"] = {
240079,
},
["PattyMack - Test - Shoot"] = {
240080,
},
["Aparición propia y de las invocaciones 8"] = {
240082,
},
["Usar el telar de gracia de la reina"] = {
240092,
},
["La piedra de la muerte"] = {
240093,
240142,
},
["Crear tejido de estrellas y paño de las sombras."] = {
240094,
241430,
},
["Maldición abrasadora"] = {
240100,
},
["Visiones caóticas"] = {
240103,
240104,
},
["Cosmético - Canalización de rayo de relámpago"] = {
240106,
},
["Salva de peste"] = {
240110,
240115,
369135,
369158,
},
["Reproducir escena - Nave de la Legión de Altamontaña"] = {
240118,
},
["Arrojar Bomba vil"] = {
240119,
},
["Retirar campeón"] = {
240122,
},
["Portal de dominación"] = {
240123,
},
["Reacción antaen"] = {
240124,
},
["Enseña oscura"] = {
240127,
},
["El seguidor se une al grupo"] = {
240128,
},
["Enseña de las sombras"] = {
240131,
297054,
297146,
297148,
310024,
310025,
319304,
319305,
},
["Hypothermia"] = {
240132,
},
["Ice Block"] = {
240133,
},
["Polymorph"] = {
240134,
246597,
255349,
255350,
259150,
},
["Triaje"] = {
240137,
442316,
},
["Polvo"] = {
240139,
240140,
240141,
246032,
249989,
},
["Magni Conversation"] = {
240143,
240289,
240291,
240292,
240557,
243522,
},
["Pepita"] = {
240144,
},
["Autoactivación e invoca 9"] = {
240145,
},
["Magni Communication Crystal"] = {
240146,
},
["Afinación"] = {
240153,
240178,
240179,
362281,
362284,
362285,
362289,
},
["Escena introductoria"] = {
240155,
},
["Entrar a la Gesta Costa Quebrada"] = {
240156,
},
["Smite"] = {
240159,
},
["Holy Fire"] = {
240160,
},
["Transferencia perfecta a Gesta Costa Quebrada"] = {
240161,
240189,
243582,
},
["Transferencia de preparación a la Gesta Costa Quebrada"] = {
240162,
},
["Flash Heal"] = {
240163,
},
["Renew"] = {
240164,
},
["Curación de heridas"] = {
240165,
},
["Purify"] = {
240166,
},
["Prayer of Healing"] = {
240167,
},
["Autoactivación e invoca 10"] = {
240174,
},
["Llamar kvaldir"] = {
240177,
},
["Ping"] = {
240182,
251489,
251507,
265260,
266917,
267826,
268228,
268238,
268354,
268386,
268560,
268785,
268786,
268787,
269852,
272607,
272608,
275238,
275307,
275308,
276668,
281968,
281969,
281970,
281971,
283286,
283287,
283293,
283294,
283300,
283301,
283302,
283303,
283304,
283305,
283712,
283713,
283714,
283715,
283716,
283717,
283721,
283723,
283724,
283726,
283727,
283728,
283729,
283730,
283731,
283732,
283733,
283734,
283735,
283737,
283738,
283739,
283742,
283743,
283746,
283747,
283748,
283749,
283750,
283751,
283753,
283754,
283755,
284096,
284166,
285963,
286528,
287205,
290077,
290078,
290079,
290080,
291321,
291785,
292193,
292647,
292960,
294207,
294447,
294531,
295994,
296109,
298003,
299097,
299270,
308563,
308918,
311602,
311652,
311656,
311661,
311664,
311666,
311667,
311668,
315064,
318411,
318412,
318414,
318415,
318416,
318417,
319604,
319677,
320745,
321971,
329718,
331684,
331740,
332622,
332623,
332624,
332625,
334088,
335281,
335380,
335385,
335386,
336466,
343586,
343587,
343639,
},
["Colossus Smash"] = {
240184,
},
["Sobrecarga de Piedra de la muerte"] = {
240185,
},
["Autoactivación e invoca 11"] = {
240187,
},
["Gracia de Elune"] = {
240192,
241002,
241204,
241206,
443046,
},
["Execute"] = {
240193,
},
["Invocar Propagador vil"] = {
240194,
240195,
},
["Hamstring"] = {
240196,
},
["Disengage"] = {
240197,
},
["Pummel"] = {
240198,
},
["Visual de Rayo de luna"] = {
240200,
240977,
},
["Invocar Espíritu de vínculo vil"] = {
240201,
},
["Bladestorm"] = {
240203,
240204,
},
["Salva vil"] = {
240205,
240206,
240208,
251408,
},
["Aura de reacción"] = {
240207,
},
["Montar a Daumyr"] = {
240211,
},
["Squelch Fel Reaver Warning Sound"] = {
240214,
},
["Loa Visual - Gold"] = {
240215,
},
["Crear Pellejoanciano tocado por fuego fatuo"] = {
240220,
},
["¿Pescaste algo? (OCULTO)"] = {
240223,
},
["Usar Morada de Hrul"] = {
240234,
},
["Ira ciega"] = {
240236,
257739,
257741,
343371,
343372,
420525,
420531,
420604,
422139,
455549,
455551,
455555,
},
["Play Scene: Village Intro"] = {
240239,
},
["Ira ciega - Niebla ligera"] = {
240241,
},
["Ira ciega - Niebla intermedia"] = {
240242,
},
["Ira ciega - Niebla densa"] = {
240243,
},
["Transformar: Dragón rojo"] = {
240244,
},
["Resguardo de Aegwynn - Visual"] = {
240255,
},
["Capturar búho"] = {
240257,
},
["Incinerar heridas"] = {
240259,
},
["Sagrario infiltrado - Conversación"] = {
240260,
},
["Cosmético - Entrada acuática"] = {
240261,
},
["Invocar Súcubo vil"] = {
240263,
},
["Invocar Súcubo sombrío"] = {
240266,
},
["Escena de Iceberg - Crédito de muerte"] = {
240267,
},
["Orbe de la tentadora vil"] = {
240268,
},
["Grimorio del súcubo sombrío"] = {
240271,
240272,
},
["Impulso apocalíptico"] = {
240277,
244152,
253300,
},
["Conversación de introduccción"] = {
240282,
240320,
240407,
240489,
240587,
240597,
240615,
240617,
240619,
240714,
240722,
240756,
},
["Espíritu capturado del Patriarca de los búhos"] = {
240284,
},
["Transportar muerto"] = {
240286,
},
["Crédito de muerte - Pilón antiguo"] = {
240287,
250216,
},
["Capturar búho - Respuesta"] = {
240290,
},
["Stormheim 03 - Actualización"] = {
240296,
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
["Banda: Final de Gul'dan"] = {
240316,
},
["Alma reductora"] = {
240317,
240324,
240325,
240326,
240348,
240356,
240358,
240359,
240365,
},
["Masacre de dragones"] = {
240318,
},
["Puñalada vil"] = {
240323,
},
["Conjunto: Placa de batalla de la Mano de plata"] = {
240328,
},
["Engendro de anomalía titánica"] = {
240330,
240351,
},
["Activador general 4 a sí mismo"] = {
240334,
},
["Matar a todos los Brutos naga - Agregados"] = {
240336,
},
["Activador general 5 a sí mismo"] = {
240338,
},
["Activador de área inicial"] = {
240341,
},
["Activador de área inferior"] = {
240342,
},
["Marcar Huevos míticos - Controlador"] = {
240343,
},
["Activador de área superior"] = {
240344,
},
["Eclosionar huevo mítico rojo"] = {
240345,
},
["Salir volando"] = {
240346,
242654,
347576,
420197,
},
["Advertir a los jugadores de los huevos en incubación"] = {
240347,
},
["Crear Martillo de los héroes olvidados"] = {
240353,
},
["Kill Credit - Shield Power Crystal"] = {
240355,
},
["Eclosionar renacuajo múrloc rojo mítico"] = {
240360,
},
["Engendrar cangrejo"] = {
240362,
},
["Matar Legión caída - Cosmético"] = {
240371,
240373,
},
["Otorgar agua bendita"] = {
240372,
},
["Aparición de visión inquietante"] = {
240374,
},
["Pesadillas absorbentes"] = {
240375,
},
["Escudo llama vil"] = {
240376,
240377,
1270411,
1270412,
},
["Logro completo"] = {
240382,
355284,
},
["Usar aura de Piedra del firmamento"] = {
240383,
},
["Mascota de prueba de Arne - Invocación"] = {
240385,
},
["Crear escamadora primordial"] = {
240386,
},
["Usar aura de Celea"] = {
240387,
},
["Aprender mascota de prueba de Arne"] = {
240388,
},
["Teletransportación"] = {
240389,
241767,
246888,
246896,
247214,
258927,
258928,
1222981,
1222983,
},
["Cuerno vrykul"] = {
240391,
},
["Cosmetic - Vision Orb State"] = {
240392,
},
["Activador de escolta 01"] = {
240399,
},
["Núcleo podrido"] = {
240400,
240401,
240403,
240404,
},
["Puro brillo"] = {
240402,
245987,
},
["Reactivador genérico"] = {
240405,
},
["Activador de escolta 02"] = {
240409,
},
["Crear hombreras"] = {
240416,
242863,
252893,
254637,
254638,
254639,
254773,
289027,
289090,
289092,
289142,
289143,
289144,
454412,
469456,
},
["Crear collar"] = {
240419,
242861,
252894,
254784,
400690,
421772,
1270707,
},
["AI Gulch"] = {
240424,
},
["Impacto de faro"] = {
240425,
},
["Piedra de alma de Tehd"] = {
240426,
},
["Llegada del Ejército de la Luz"] = {
240434,
},
["Bufé de mariscos"] = {
240435,
},
["Invocar monstruosidad"] = {
240439,
242942,
242944,
243107,
1266486,
},
["Advertir a los jugadores sobre múrlocs atacantes - Agregados"] = {
240440,
},
["Magni Cosmetic"] = {
240441,
240442,
},
["Explosivos"] = {
240444,
243110,
243175,
243180,
341671,
},
["Sismo"] = {
240448,
},
["Descarga acuática profanada"] = {
240451,
},
["Listo para volar a la nave de la Legión"] = {
240452,
240610,
},
["Barril salobre"] = {
240453,
240454,
},
["Explosión de fuego vil"] = {
240456,
240457,
242356,
242357,
},
["Gemido fantasmal"] = {
240460,
},
["Potenciación de rabia - Visual"] = {
240461,
},
["Potenciación de velocidad - Visual"] = {
240462,
},
["Potenciación de comida - Visual"] = {
240463,
},
["Vómito de diablillos"] = {
240468,
},
["Enseñar taxinodo: Vindicaar"] = {
240469,
},
["Ovoexplosión"] = {
240472,
240473,
240490,
240519,
243660,
},
["Flight Path: Exodar -> Broken Village"] = {
240474,
},
["Forzar invocador a montar vehículo"] = {
240481,
258827,
302158,
1226787,
},
["Montar tobogán de agua"] = {
240482,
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
["Cosmetic - Archimonde Fel Orb State"] = {
240486,
},
["Tobogán de agua"] = {
240488,
},
["Ping Passing Villagers"] = {
240492,
},
["Ping Passing Villagers - 2"] = {
240493,
},
["Consumición vil"] = {
240495,
},
["Devolver al remitente"] = {
240496,
240499,
1270067,
1270068,
},
["Extracción energética"] = {
240497,
250497,
252042,
261351,
261356,
261357,
261358,
307014,
310016,
371449,
371540,
},
["Babosa de caverna pegajosa"] = {
240498,
},
["Ping Passing Villagers - 3"] = {
240500,
},
["Colocar bomba"] = {
240502,
240697,
},
["AI Gulch Start"] = {
240504,
},
["AI Gulch Stop"] = {
240505,
},
["Flight Path: Broken Village -> Exodar"] = {
240506,
},
["Ni el viento ni la lluvia..."] = {
240507,
},
["Crear expectativas"] = {
240520,
},
["Creciente"] = {
240526,
},
["¡Bingo!"] = {
240527,
240530,
240531,
240535,
240536,
240537,
240538,
1217769,
1217798,
1218033,
1218612,
1219034,
},
["Menguante"] = {
240528,
351605,
1315300,
},
["Haz de luz lunar"] = {
240529,
240532,
},
["Megahaz"] = {
240533,
},
["Genérico - Engendrar alfa (70%)"] = {
240534,
},
["Mrrgrlrgr agresivo"] = {
240540,
},
["Bombas de maná adquiridas"] = {
240541,
},
["Exterminadores: Marca del cazador"] = {
240542,
},
["Explosión de megahaz"] = {
240544,
},
["Burbuja de Velen"] = {
240545,
},
["Kill Credit: \"Whispers of a Frightened World\""] = {
240546,
},
["Whispers of a Frightened World Push"] = {
240549,
},
["Magni Sholazar Conversation"] = {
240552,
},
["Aura de pies para Ely"] = {
240553,
},
["North Barrens 4.x - DGK - Quest Caravan \"Crossroads Caravan Pickup\" - Hold Rifle (ELM)"] = {
240565,
},
["Concussive Shot"] = {
240566,
},
["Kill Command"] = {
240567,
240568,
},
["Counter Shot"] = {
240569,
},
["Call Pet"] = {
240570,
},
["Freezing Trap"] = {
240571,
240572,
240574,
},
["Rugido trémulo"] = {
240577,
},
["Acometida ofídica"] = {
240580,
240592,
},
["Molestia"] = {
240584,
302893,
326756,
457425,
},
["Entregar fichas"] = {
240590,
240730,
240731,
240732,
240733,
240734,
320244,
},
["Liberar al prisionero"] = {
240591,
241438,
},
["Ilyssia de las aguas"] = {
240593,
},
["Ban-Lu Intro"] = {
240596,
},
["Abrazo de las mareas"] = {
240599,
240604,
},
["Portal inestable - Estado - Visual"] = {
240600,
},
["Teletransporte al interior del Monasterio del Shadopan"] = {
240602,
},
["Teletransporte a Nave de mando intermedia"] = {
240603,
},
["Portal abisal disruptivo"] = {
240605,
},
["Explosión de escarcha"] = {
240611,
257784,
265175,
304640,
304645,
308689,
308690,
338604,
338612,
348756,
348758,
348759,
348760,
353000,
357928,
358999,
362569,
394676,
411719,
415142,
415143,
427758,
464525,
464527,
1257897,
},
["Conversation: Player Arrives in Stormwind Throne Room"] = {
240612,
},
["Activar pilones"] = {
240614,
},
["Pies furiosos"] = {
240621,
},
["Matriz corrompida"] = {
240623,
240631,
240675,
240746,
240748,
240758,
240760,
},
["Expulsión de furia"] = {
240624,
},
["Bendición de Rezan"] = {
240625,
271726,
},
["Pegote"] = {
240626,
},
["Pisotón de bruto"] = {
240627,
},
["Grito de bruto"] = {
240632,
},
["Lluvia de vileza"] = {
240637,
240642,
240652,
248326,
248329,
248332,
250554,
},
["7.2 Raid - Tomb of Sargeras - Push Loot - Boss 09"] = {
240639,
},
["La sombra del Sentinax"] = {
240640,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 01"] = {
240641,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 02"] = {
240643,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 03"] = {
240644,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 04"] = {
240645,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 05"] = {
240646,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 06"] = {
240647,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 07"] = {
240648,
},
["Marcar (Radio de 20 m)"] = {
240649,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 08"] = {
240650,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 09"] = {
240651,
},
["Expulsión de furia - Misiles pequeños"] = {
240654,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 01"] = {
240655,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 02"] = {
240656,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 03"] = {
240657,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 04"] = {
240658,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 05"] = {
240659,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 06"] = {
240660,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 07"] = {
240661,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 08"] = {
240662,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 09"] = {
240663,
},
["Tomar bombas"] = {
240664,
412247,
},
["Expulsión de furia - Misil grande"] = {
240665,
},
["Expulsión de furia - Invocar Sha"] = {
240666,
},
["Cancelar acumulaciones de pies furiosos"] = {
240667,
},
["Invocar combatiente de la Legión caída"] = {
240668,
},
["Marcar invocador"] = {
240669,
249282,
316352,
},
["Akule Cuerno de Río"] = {
240677,
},
["Diablillus"] = {
240678,
},
["Guardiana Raynae"] = {
240679,
},
["Sha'leth"] = {
240680,
},
["Corbyn"] = {
240681,
},
["Ping Brute"] = {
240682,
},
["Visuales de bruto"] = {
240683,
},
["Huella 1"] = {
240684,
},
["7.2 Broken Shore - Buildings - Enable Command Center Buff for Player"] = {
240685,
},
["7.2 Broken Shore - Buildings - Enable Nether Disruptor Buff for Player"] = {
240686,
},
["Trampa de Aegwynn"] = {
240690,
240700,
240704,
240705,
240822,
240825,
},
["Huella 2"] = {
240691,
},
["Huella 4"] = {
240693,
},
["Huella 3"] = {
240694,
},
["Comunión con el agua"] = {
240695,
},
["Fuegos de fatalidad"] = {
240696,
240702,
240703,
240799,
},
["Ave invocada - Khadgar - Conversación"] = {
240699,
},
["Resguardo arcano"] = {
240706,
1234367,
1234368,
1234369,
1234370,
1234371,
1242202,
1242204,
1242205,
1242207,
1242209,
1296546,
1296948,
},
["Teleporter Activation Sequence"] = {
240708,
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
["Advertir jugadores sobre múrlocs atacantes"] = {
240724,
},
["Inmunidad a Ráfaga acuosa"] = {
240726,
},
["Tótem de furia tectónica de Norgabbon"] = {
240729,
},
["Bomba de polimorfia"] = {
240735,
240737,
418585,
418589,
418591,
418614,
418717,
418720,
418740,
418757,
421541,
425410,
427258,
427259,
427262,
429121,
429123,
},
["Mano de Arax'ath"] = {
240736,
240750,
240751,
240752,
240753,
},
["Mephistroth - Disolver"] = {
240738,
241817,
241909,
243384,
},
["Furia tectónica"] = {
240739,
240740,
240755,
},
["Explosión de máquina de almas"] = {
240741,
},
["Bestia de carga"] = {
240743,
297181,
},
["Aumentar conocimiento de artefactos"] = {
240745,
243176,
243177,
243178,
243182,
243183,
243187,
245133,
},
["Conversación de introducción de fase 3 de calabozo"] = {
240747,
},
["Conversación de cierre de fases de Maiev de calabozo"] = {
240749,
},
["Kill Eredar"] = {
240762,
},
["Semilla de Xoroth"] = {
240764,
240767,
240769,
240829,
240830,
240831,
},
["Advertir jugadores de ingreso de nagas"] = {
240765,
},
["Magia disonante"] = {
240766,
},
["Zurra sagrada"] = {
240768,
},
["Advertir a jugador con ensañamiento"] = {
240771,
},
["Exterminadores: Energizar"] = {
240772,
},
["Planta - Botánico alimentador - JR"] = {
240773,
240779,
240787,
},
["Exterminadores: Desenergizar"] = {
240775,
241791,
},
["pattymack - test - Hunter - Aimed Shot"] = {
240776,
},
["xxOLD -Beast of Burden"] = {
240778,
},
["Final del Maestro Bu"] = {
240783,
240785,
},
["Inmunidad de Asalto empecinado"] = {
240792,
255483,
},
["Ban-Fu, vástago de Ban-Lu"] = {
240794,
},
["Misión de asalto iniciada"] = {
240795,
},
["Citadel -> Nexus Teleport"] = {
240796,
},
["Nexus -> Citadel Teleport"] = {
240797,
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
["Escenario 5 - Llegada de Illidan"] = {
240805,
},
["Rostro del bosque"] = {
240806,
},
["Escenario 2 - Asegurar la playa"] = {
240807,
},
["Escenario 3 - Toma del punto de liberación"] = {
240808,
},
["Escenario 3 - Inicio de lucha contra jefe"] = {
240809,
},
["Escenario 4 - Inicio"] = {
240810,
},
["Escenario 4  - Llegada de Maiev/Velen"] = {
240811,
},
["Escenario 4 - Arganoth 1"] = {
240812,
},
["Escenario 4 - Arganoth 2"] = {
240813,
},
["Escenario 4 - Arganoth 50%"] = {
240814,
},
["Escenario 4 - Muerte de Arganoth"] = {
240815,
},
["Escenario 4 - Inicio de combate de Arganoth"] = {
240816,
},
["Escenario 6 - Puerta"] = {
240817,
},
["Exterminadores: Invocar"] = {
240818,
241820,
241825,
249047,
},
["Escenario 7 - Introducción de bomba arcana"] = {
240820,
},
["Prevención"] = {
240821,
},
["Escenario 7 - Llegada del cuervo"] = {
240826,
},
["Martillo de Odyn"] = {
240828,
240861,
},
["Escenario 8 - Inicio de Mephistroth"] = {
240833,
},
["Escenario 8 - Alistamiento"] = {
240835,
},
["Escenario 3 - Jefe muerto"] = {
240838,
},
["Escenario 3 - Final"] = {
240841,
},
["Marcar Comerciante trol"] = {
240844,
},
["Ver Comerciante trol"] = {
240845,
},
["Muro de la fatalidad"] = {
240846,
240847,
240848,
240849,
241298,
241299,
241300,
241301,
},
["Salpicaduras"] = {
240850,
},
["Zona de destrucción del Sentinax"] = {
240852,
240865,
},
["Maestro Bu"] = {
240853,
},
["Aplicador de mayal"] = {
240856,
240863,
},
["Wyrmtongue  RP"] = {
240859,
},
["Crear mejora de armadura"] = {
240860,
},
["Libro de diablillo - JR"] = {
240864,
240892,
240905,
},
["Brebaje hediondo"] = {
240868,
240869,
252925,
},
["Gas pútrido"] = {
240870,
240871,
},
["Transición de Puerto de Ventormenta a Boralus"] = {
240872,
240873,
240876,
240881,
269767,
293939,
293941,
},
["Catalizador volátil"] = {
240880,
240883,
},
["Colisión de la Luz"] = {
240890,
240893,
240925,
241000,
},
["Cosmético - Explosión vil"] = {
240894,
},
["Nieve del Maestro Bu"] = {
240896,
},
["¡Despierta!"] = {
240897,
259594,
415174,
415177,
},
["Exterminadores: Acumulaciones"] = {
240898,
},
["Velen Conversation 01"] = {
240899,
},
["Velen Conversation 02"] = {
240900,
},
["Velen Conversation 03"] = {
240901,
},
["Conversación de Jakra'zet"] = {
240902,
},
["Exterminadores: Aumentar acumulaciones"] = {
240904,
},
["Explosión de armagedón"] = {
240908,
},
["Tormenta de armagedón"] = {
240911,
240912,
240915,
240916,
},
["Fantasma lunar - Vapulear - Montura"] = {
240917,
},
["Fantasma umbrío - Vapulear - Montura"] = {
240918,
},
["Crecimiento vil"] = {
240924,
240926,
240927,
},
["Misión Rastro de Ban-Lu - Aceptar"] = {
240929,
240930,
240931,
},
["Fase de muerte - Torre de Xylem"] = {
240932,
},
["Corte ardiente"] = {
240935,
},
["Cosmetic - Velen Phase Transition"] = {
240938,
},
["Introducción de Maestro Bu - Crédito de muerte"] = {
240940,
},
["Revelar espíritus"] = {
240941,
},
["Cinemática final de Monje"] = {
240942,
},
["Hoja vil"] = {
240945,
241197,
},
["Conversación de cierre de fase 3 de calabozo"] = {
240949,
},
["Cobra Shot"] = {
240950,
},
["Simulación"] = {
240953,
1301143,
1301144,
1301147,
1301152,
},
["Quitar Caparazón endurecido"] = {
240957,
},
["Prueba de Andrew"] = {
240959,
},
["Prueba de conversación"] = {
240960,
},
["Start Event"] = {
240961,
},
["Teletransportación posterior al viaje en barco"] = {
240964,
},
["Vileza espumosa"] = {
240965,
240966,
},
["Electrotransporte"] = {
240967,
240969,
},
["Aura de escudo"] = {
240968,
},
["Kill Self and Ping Shield"] = {
240975,
},
["Riendas reforzadas"] = {
240985,
241540,
},
["Campeones dignos"] = {
240986,
},
["Bien preparado"] = {
240987,
},
["Teletransporte: Catedral de la Noche eterna"] = {
240988,
},
["Mejorado notablemente"] = {
240989,
},
["Teletransporte: Tumba de Sargeras"] = {
240991,
},
["Teletransporte: Harjatan, el golpeador"] = {
240992,
},
["Teletransporte: Maestra Sassz'ine"] = {
240993,
},
["Teletransporte: Hermanas de la Luna"] = {
240994,
},
["Teletransporte: La Hueste desolada"] = {
240995,
},
["Teletransporte: Inquisición demoníaca"] = {
240996,
},
["Teletransporte: Doncella de vigilancia"] = {
240997,
},
["Teletransporte: Avatar caído"] = {
240998,
},
["Teletransporte: Kil'jaeden"] = {
240999,
},
["Domatrax - Disolver"] = {
241001,
},
["La liberación de los Sha"] = {
241003,
241061,
},
["En límites - Verificador"] = {
241012,
},
["Legion 7.3 Patch Quest Launch"] = {
241013,
246048,
},
["Aluvión sombrío"] = {
241014,
241015,
243389,
243390,
253235,
253236,
253509,
253510,
404747,
404748,
404750,
},
["Invocar tauren Crin de río"] = {
241016,
241017,
},
["Fortaleza de la Espada de Ébano"] = {
241018,
},
["Transformación de naga"] = {
241022,
},
["Holy Precast Base"] = {
241026,
},
["Desolación de la luna"] = {
241027,
241028,
241032,
},
["Algarabía de carrusel - Detener"] = {
241035,
},
["Detonación arcana"] = {
241041,
291231,
300518,
300519,
358519,
371605,
371609,
371610,
371614,
371615,
371625,
372180,
372182,
372183,
372184,
372185,
372186,
378316,
378317,
378319,
384252,
384261,
405363,
405364,
405365,
406132,
406390,
406415,
406419,
406736,
406755,
},
["Explosión lunar"] = {
241043,
},
["Detonación taurina"] = {
241044,
},
["Recoger tambor"] = {
241046,
},
["Ferocidad de la Espada de Ébano"] = {
241047,
},
["Astucia de la Espada de Ébano"] = {
241050,
},
["Tromba de estrellas"] = {
241057,
241058,
241059,
241060,
},
["Liberar Sha - Invocar Sha"] = {
241063,
},
["Golden Retriever"] = {
241072,
},
["Orbe de vuelo de Velen"] = {
241078,
},
["Engendro del foso"] = {
241081,
},
["Disco volador de Khadgar"] = {
241084,
},
["Tormento vil"] = {
241087,
},
["Vuelo de Illidan"] = {
241089,
},
["Ferocidad de los Illidari"] = {
241090,
},
["Durabilidad de los Illidari"] = {
241091,
},
["Filo ardiente"] = {
241095,
313085,
},
["Radiancia del Círculo Cenarion"] = {
241099,
},
["Ferocidad del Círculo Cenarion"] = {
241100,
},
["Fortaleza del Círculo Cenarion"] = {
241101,
},
["Gracia del Círculo Cenarion"] = {
241102,
},
["Avatar - Doblaje de transición"] = {
241103,
},
["Colmillo vil"] = {
241106,
},
["Teleport to God Queen Scenario [DNT]"] = {
241107,
},
["Arpón empalador"] = {
241108,
241116,
271893,
1213168,
},
["Vínculo de la Senda oculta"] = {
241110,
},
["Cosmético - Orientación - Canal"] = {
241112,
},
["Agudeza de la Senda oculta"] = {
241114,
},
["Ferocidad de la Senda oculta"] = {
241115,
},
["Invocar eco"] = {
241119,
},
["Montura genérica - Activador de amor de mascota"] = {
241120,
241135,
241137,
241138,
241143,
},
["Intensidad de Tirisgarde"] = {
241121,
},
["Inestabilidad de Tirisgarde"] = {
241124,
},
["Frialdad de Tirisgarde"] = {
241125,
},
["Portal a Altamontaña"] = {
241129,
},
["Robustez del Templo Quebrado"] = {
241131,
},
["Nieblas del Templo Quebrado"] = {
241134,
},
["Ferocidad del Templo Quebrado"] = {
241136,
},
["Portal a Val'sharah"] = {
241139,
429286,
433025,
},
["Portal a Stormheim"] = {
241140,
417836,
},
["Vapuleo resonante"] = {
241141,
},
["Portal a Suramar"] = {
241142,
259125,
1234254,
},
["Luz de la Mano de plata"] = {
241145,
},
["Baluarte de la Mano de plata"] = {
241146,
},
["Ferocidad de la Mano de plata"] = {
241147,
},
["Voluntad del cónclave"] = {
241148,
},
["Luz del cónclave"] = {
241149,
},
["Oscuridad del cónclave"] = {
241150,
},
["Silencio de los Descoronados"] = {
241152,
},
["Bravuconería de los Descoronados"] = {
241153,
},
["Sombras de los Descoronados"] = {
241154,
},
["Destrucción umbría"] = {
241168,
241169,
},
["Bomba lunar"] = {
241170,
241171,
241172,
},
["Mella umbría"] = {
241173,
},
["Salto astral"] = {
241174,
},
["Herida astral"] = {
241175,
},
["Gran mella"] = {
241179,
303453,
},
["Sujeción del rey del foso"] = {
241185,
241194,
},
["Ocultar a los Elegidos de la Luz"] = {
241188,
},
["Audiencia con el rey"] = {
241199,
273061,
},
["Poder del Anillo de la Tierra"] = {
241202,
},
["Fuerza del Anillo de la Tierra"] = {
241203,
},
["Eco del Anillo de la Tierra"] = {
241205,
},
["Transformación de Daumyr"] = {
241209,
},
["Conversación de introducción antes del final"] = {
241210,
},
["Invocación de la Horda"] = {
241211,
284196,
},
["Disparo astral"] = {
241213,
},
["Orbe estático"] = {
241215,
265482,
265493,
265495,
286833,
286838,
303375,
},
["Play Scene: Exodar Arrives"] = {
241217,
},
["Zona estática"] = {
241220,
},
["Remanente arcano de Falanaar"] = {
241232,
},
["Disparo de oscurecimiento"] = {
241234,
},
["Regreso a casa"] = {
241236,
271747,
274249,
321572,
325738,
332639,
365638,
369282,
383151,
},
["Marcar perro del cuartel - Misión"] = {
241239,
},
["Mgarglgargl"] = {
241240,
},
["Enjambres de la Cosecha Oscura"] = {
241252,
},
["Llamas de la Cosecha Oscura"] = {
241253,
},
["Dedos gélidos terroríficos"] = {
241254,
241258,
},
["Degradación de la Cosecha Oscura"] = {
241257,
},
["Niebla persistente"] = {
241259,
241261,
},
["Bonificación de reclutamiento"] = {
241260,
},
["Borrasca chocante"] = {
241263,
241265,
241285,
},
["Armas de los Valarjar"] = {
241264,
},
["Congregar - Visual"] = {
241266,
},
["Furia de los Valarjar"] = {
241269,
},
["Protección de los Valarjar"] = {
241270,
},
["Lamento de los malditos"] = {
241275,
363179,
},
["Tumba gélida"] = {
241276,
},
["Campeón: El Gran Akazamzarak"] = {
241277,
},
["Hiendealmas"] = {
241280,
},
["Pozo lleno de niebla"] = {
241281,
241286,
},
["Silenciar a Akazamzarak"] = {
241282,
241493,
},
["Dejar sin efecto el silencio de Akazamzarak"] = {
241283,
},
["Pozos llenos de niebla"] = {
241289,
},
["Grito perforador"] = {
241293,
241790,
},
["Gota vil"] = {
241294,
},
["Desafío de Naxxramas"] = {
241296,
},
["Contingencia"] = {
241302,
241303,
247966,
},
["Arrojar relámpagos"] = {
241306,
241312,
},
["Aplastamiento de almas"] = {
241310,
},
["Salva de cadena espiritual"] = {
241311,
},
["Cosmético - Quemadura ácida"] = {
241314,
},
["Primer símbolo"] = {
241318,
},
["Configurar Daumyr para fase"] = {
241319,
},
["Esencia de los rojos"] = {
241321,
241341,
241359,
241383,
241412,
},
["Hechizo de prueba de Luis"] = {
241322,
},
["Mella falsa"] = {
241323,
},
["Cosmético - Minitormenta de relámpagos"] = {
241327,
},
["Exterminators: Searchlight Visual"] = {
241328,
},
["Tormenta de invocación"] = {
241329,
377414,
377426,
},
["Exterminators: Area Trigger Aura"] = {
241333,
},
["La Dicotomía nocturna"] = {
241334,
242600,
},
["Exterminadores: Advertencia"] = {
241338,
},
["Escupitajo de bilis"] = {
241343,
241344,
260641,
267997,
316254,
316257,
320593,
320651,
320673,
320676,
326746,
326747,
326748,
326749,
426574,
426576,
1213376,
},
["Gemido ensordecedor"] = {
241347,
241348,
},
["Rastreador de misiones"] = {
241349,
},
["Borrar rastreador de misiones"] = {
241350,
},
["Cover Spell - Kill Credit"] = {
241352,
},
["Maldición de agotamiento masiva"] = {
241354,
},
["Teletransporte de Asrea"] = {
241356,
},
["Encuentro - Final - Error"] = {
241357,
},
["Aura de logro Gran Fin-aleta"] = {
241361,
},
["Invocar malignos"] = {
241364,
},
["Martillo - Colocado - Doblaje"] = {
241365,
241366,
},
["Golpe angustioso"] = {
241367,
241385,
360284,
360287,
360288,
362711,
366629,
366631,
366632,
},
["Lágrimas - Colocadas - Doblaje"] = {
241368,
241370,
},
["Maretista - Colocada - Doblaje"] = {
241372,
241373,
},
["Barrera luminiscente"] = {
241374,
241379,
},
["Todos los pilares - Colocados - Doblaje"] = {
241376,
241378,
},
["Regresar con Aegwynn - Doblaje"] = {
241380,
},
["Ala naga - Introducción - Doblaje"] = {
241386,
},
["Ala de elfo de la noche - Doblaje"] = {
241388,
},
["De la vida a la muerte"] = {
241389,
241391,
1258906,
},
["Roca de escoria"] = {
241390,
},
["Frozen"] = {
241392,
},
["Estalactita - Efecto visual arremolinado"] = {
241395,
},
["Efecto visual de portal del Sentinax"] = {
241397,
},
["Láser del Sentinax"] = {
241399,
241400,
241403,
241404,
241405,
241406,
241407,
},
["Teleport to"] = {
241402,
241410,
},
["Cabeza parlante de Odyn - Lucha final 04"] = {
241408,
},
["Ira del ancestro"] = {
241415,
241416,
},
["Sentinax - Portal - Disolver"] = {
241418,
},
["Sentinax - Portal - Disolver: Jefe"] = {
241419,
},
["Profúrloc"] = {
241420,
},
["7.2 Broken Shore - Buildings - Command Center - Buff - Follower Token - Tracking Quest"] = {
241421,
},
["Lanza ardiente"] = {
241422,
},
["Maretista de Golganneth"] = {
241423,
},
["Matar a todos los múrlocs activos"] = {
241425,
},
["Disruptor abisal - Disolver"] = {
241426,
},
["Bendición de la Madre Tierra"] = {
241427,
241428,
},
["Escenario 02: Las hordas ardientes"] = {
241435,
},
["Golpe de onda sónica"] = {
241436,
},
["Escenario 01: La marcha del guardia vil"] = {
241437,
},
["Velen Escort 1"] = {
241443,
},
["Fingir muerte permanente (congelado)"] = {
241444,
},
["Favor de Eyir"] = {
241450,
241451,
},
["¡Hacia Argus!"] = {
241454,
243785,
},
["Posición de firme"] = {
241457,
474053,
},
["Potenciamiento arcano"] = {
241460,
241462,
1286727,
},
["Unstable Nether Portal Activated"] = {
241467,
},
["Matriz de reconstitución"] = {
241468,
241469,
},
["Explosión sagrada"] = {
241470,
315369,
448150,
1240333,
1249115,
},
["Roca de fuego vil"] = {
241473,
241475,
241477,
241502,
241523,
243570,
},
["Grieta profunda"] = {
241474,
},
["Elemental de vapor"] = {
241478,
},
["Invocar elemental de vapor"] = {
241480,
361083,
361123,
},
["Explosión de vapor"] = {
241481,
241485,
395122,
395123,
395159,
419823,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 2 - Trackin"] = {
241482,
},
["Regreso a Acherus"] = {
241483,
},
["Override Energy Bar Color"] = {
241486,
245029,
245753,
},
["Iniciar Desafío de estilos"] = {
241487,
},
["Aura de aparición de Infernal de azufre"] = {
241488,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 3 - Trackin"] = {
241489,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 1 - Trackin"] = {
241490,
},
["Drenaje abisal"] = {
241495,
},
["Misiles de fuego vil"] = {
241497,
241498,
241503,
241506,
241507,
241508,
253912,
253914,
},
["Brecha tormenta vil"] = {
241499,
241500,
},
["Fragmento adherente"] = {
241505,
241510,
},
["Desplegar matriz de reconstitución"] = {
241512,
},
["Compromiso real"] = {
241519,
},
["Verificación de frenesí"] = {
241520,
},
["Reconstitución desgarradora"] = {
241521,
},
["Verificación de púa de cristal"] = {
241522,
},
["Angustia explosiva"] = {
241524,
},
["Objective Complete: Lady Katherine's Court"] = {
241525,
},
["Teletransporte a Tol Dagor"] = {
241526,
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
["No puedes quitarme el cielo"] = {
241539,
241541,
},
["Tótem de Norgabbon"] = {
241542,
241553,
},
["Flecha del Vacío"] = {
241544,
243388,
253232,
306756,
306758,
306861,
},
["Holy Dissolve Out"] = {
241547,
245626,
},
["Flight Path: Exodar -> Darkfall Ridge"] = {
241548,
},
["Flight Path: Darkfall Ridge -> Exodar"] = {
241550,
},
["Llamada del Abismo"] = {
241551,
},
["Canalización arcana"] = {
241552,
245351,
246016,
246034,
251074,
294676,
298163,
335343,
},
["Eclosionar huevo mítico azul"] = {
241558,
},
["Eclosionar huevo mítico verde"] = {
241559,
},
["Eclosionar renacuajo múrloc azul mítico"] = {
241562,
},
["Eclosionar renacuajo múrloc verde mítico"] = {
241563,
},
["Absorber conocimiento antiguo"] = {
241567,
241575,
245143,
245144,
245145,
245146,
},
["Player Detected"] = {
241571,
247177,
247178,
},
["Detección con reflectores"] = {
241572,
},
["Calado hasta los huesos"] = {
241573,
241574,
},
["Fuente espiritual"] = {
241576,
241577,
1260511,
1260565,
1260670,
1260677,
1260680,
},
["Summon Wave 1"] = {
241578,
},
["Restablecer reto"] = {
241579,
},
["Start Wave 2"] = {
241580,
},
["Summon Krokul 1"] = {
241581,
},
["Start Wave 3"] = {
241582,
},
["Start Wave 4"] = {
241583,
},
["Summon Void Broken 1"] = {
241584,
},
["Summon Wave 4"] = {
241585,
},
["Reto completo"] = {
241586,
},
["Verificación sin interacción"] = {
241596,
},
["Ensañamiento enfermizo"] = {
241600,
},
["Marcar cultista"] = {
241601,
241602,
},
["Emisión podrida"] = {
241603,
},
["Cosmetic - Velen's Staff"] = {
241605,
},
["Crescendo"] = {
241606,
328214,
328217,
330723,
336161,
336162,
336396,
336444,
341662,
341663,
351734,
},
["Presencia abrasadora"] = {
241607,
241609,
251800,
251801,
251802,
1258480,
1258481,
1258482,
},
["Invocar bastón de Velen"] = {
241612,
},
["Summon Wave 2"] = {
241614,
},
["Summon Krokul 2"] = {
241615,
},
["Summon Krokul 3"] = {
241616,
},
["Summon Void Broken 2"] = {
241617,
},
["Summon Wave 3"] = {
241618,
},
["Velen Channel 1"] = {
241621,
},
["Perdición inminente"] = {
241622,
},
["Energía virulenta"] = {
241625,
241626,
},
["Velen Channel 2"] = {
241628,
},
["Velen Channel 3"] = {
241630,
},
["Velen Channel 4"] = {
241631,
},
["Aguas densas"] = {
241637,
},
["Ráfaga de capacitancia"] = {
241638,
241639,
241641,
241642,
242699,
242700,
},
["Escala de modificación -40% a -60%"] = {
241643,
},
["Invocar faro"] = {
241647,
248612,
},
["Aparición de portal de alma"] = {
241648,
},
["Vórtice de sueño"] = {
241649,
241663,
},
["Gesta Azsuna - Comandante derrotado - Crédito"] = {
241650,
},
["Gesta Val'sharah - Comandante derrotado - Crédito"] = {
241651,
},
["Gesta Altamontaña - Comandante derrotado - Crédito"] = {
241652,
},
["Gesta Stormheim - Comandante derrotado - Crédito"] = {
241653,
},
["Glifo de súcubo sombrío"] = {
241658,
},
["Portal al Sagrario de Alturus"] = {
241659,
},
["Portal a Karazhan"] = {
241660,
},
["Camada de Senegos"] = {
241670,
241684,
},
["Aguas salpicadas"] = {
241680,
},
["Alturus - Crédito"] = {
241692,
},
["Protección de la corte"] = {
241695,
241699,
},
["Inicio de evento"] = {
241696,
},
["Purga arcana"] = {
241700,
},
["Alma sombría desestabilizada"] = {
241702,
242074,
},
["_JKL - Search Test word1word2"] = {
241707,
},
["Campo de furia"] = {
241709,
},
["Piedra de agua"] = {
241710,
},
["Reactivo arcano"] = {
241711,
},
["Bendición de la luz"] = {
241712,
},
["Ensañamiento de fragmentación espontánea"] = {
241713,
241727,
},
["Tridisco de escarcha - Cosmético"] = {
241715,
},
["Furia de Jormog"] = {
241719,
},
["Mirada invidente de Illidan"] = {
241721,
},
["RPP - Truco de vuelo"] = {
241726,
},
["Alma devastada"] = {
241729,
327649,
},
["Lasan y Mayla - Fase 5 - Escolta - Conversación - Pt. 2"] = {
241730,
},
["Heroico - Activador - Maestra hablando con nagas"] = {
241736,
},
["Maldición de Gul'dan"] = {
241742,
},
["Harjatan - Conversación de introducción"] = {
241744,
},
["Activador - Maestra hablando con Harjatan - Muerte"] = {
241745,
},
["Escondite de Dresanoth"] = {
241747,
241777,
},
["Lechuza alalunar"] = {
241754,
},
["Holy Fade In (Spawn)"] = {
241756,
},
["Exterminator Brute Spawn"] = {
241757,
},
["Ruta de vuelo a Costa Quebrada"] = {
241761,
},
["Orbe de jade"] = {
241762,
241765,
241770,
241771,
},
["Vista maldita"] = {
241768,
},
["Aullido sobrenatural"] = {
241772,
251341,
300858,
},
["Colmillos tocados por energía vil"] = {
241778,
},
["Lanza de valkyra"] = {
241779,
241783,
241800,
241802,
},
["Exterminadores"] = {
241781,
241821,
241826,
},
["Cosmetic - Nightmare State"] = {
241782,
245004,
},
["Invocar a Alleria"] = {
241786,
251382,
251384,
258930,
258931,
439073,
468564,
1233163,
1233164,
},
["Post Gauntlet RP"] = {
241789,
},
["Acometida tenaz"] = {
241792,
241793,
},
["Atravesar el Vacío"] = {
241796,
},
["Ping Clones"] = {
241805,
},
["[DNT] Nazmir Trail Beacon Visual"] = {
241806,
},
["Invocar falla del Vacío"] = {
241812,
},
["Espíritu del Lobohalcón"] = {
241813,
},
["Lobohalcón - Visual de final"] = {
241814,
241816,
},
["Aparición de Dresanoth"] = {
241815,
},
["Step 3 Conversation"] = {
241818,
},
["Step 5 Conversation"] = {
241819,
},
["Sombras asfixiantes"] = {
241822,
414144,
420472,
422806,
422811,
424728,
425581,
431293,
431294,
},
["Consola - Escena - Activa"] = {
241823,
},
["Guía de Talanji"] = {
241824,
241827,
242590,
},
["Escoltando a Talanji"] = {
241830,
241832,
257091,
},
["Togas de precompetencia"] = {
241834,
},
["Luz estelar de Celumbra"] = {
241835,
},
["Sombra de Celumbra"] = {
241836,
},
["Basura flotante"] = {
241837,
241838,
243777,
},
["Valkyra aspirante - Aparición"] = {
241839,
},
["En el escenario"] = {
241844,
243100,
243530,
292401,
},
["Protocolo de sedación de sueño"] = {
241845,
},
["Valkyra"] = {
241847,
},
["Teletransportación - Izquierda del escenario"] = {
241848,
},
["Valkyra aspirante - Abandonar"] = {
241850,
},
["Disco prismático de Archimago"] = {
241854,
287982,
},
["Teletransportación - Derecha del escenario"] = {
241865,
},
["Votando"] = {
241866,
},
["Azote óseo"] = {
241867,
321807,
},
["Voto: Participante A"] = {
241868,
},
["Voto: Participante B"] = {
241870,
},
["Pezuña férrea"] = {
241882,
241883,
258801,
},
["Vacío susurrante"] = {
241884,
},
["¡Votar!"] = {
241886,
},
["Cuerno caótico"] = {
241890,
},
["Equino del caos"] = {
241891,
},
["Invocar Gusano enterrado"] = {
241893,
},
["Chamán Crin de río"] = {
241895,
},
["Muestra de fuerza"] = {
241898,
241899,
241906,
241908,
339818,
339825,
385842,
385843,
},
["Invocar Alma sombría"] = {
241901,
},
["Alma sombría - Aviso - Visual"] = {
241905,
},
["Ojo del Kirin Tor"] = {
241910,
241911,
},
["Círculo de selección: Izquierda"] = {
241912,
},
["Círculo de selección: Derecha"] = {
241913,
},
["Dummy - Hanging Broken"] = {
241916,
},
["Nexus -> Eonar"] = {
241922,
},
["Eonar -> Nexus"] = {
241923,
},
["Abrazo amargo"] = {
241924,
},
["Jormog - Autoaturdimiento"] = {
241925,
},
["Prueba de aura de Owen"] = {
241926,
},
["Celadora"] = {
241927,
241929,
241930,
},
["Salto celestial a la Costa Quebrada"] = {
241928,
241931,
},
["Batalla por Azsuna - Completa"] = {
241938,
},
["Inyectar huevos"] = {
241939,
241940,
},
["Explosión de ácaros"] = {
241941,
241944,
},
["Latidos rápidos"] = {
241942,
},
["Hielahuesos"] = {
241943,
},
["Engineer -> Shivan"] = {
241948,
},
["Shivan -> Engineer"] = {
241949,
},
["¡Gigante despierto!"] = {
241957,
},
["Arcano - Visual"] = {
241967,
},
["Usando simulador de invasión de la Legión"] = {
241968,
},
["Antigravedad"] = {
241971,
1226703,
},
["Cañón vil"] = {
241974,
241975,
241977,
},
["Contendiente - Limpiar"] = {
241976,
},
["Motores a toda potencia"] = {
241978,
},
["Lluvia de fuego vil"] = {
241985,
242026,
338409,
338410,
344546,
1215200,
1215201,
1216555,
1287454,
1294882,
1294884,
1294894,
1294895,
1294896,
},
["Antorcha de cremación"] = {
241992,
250353,
},
["Montura de disco"] = {
241993,
},
["7.2 Broken Shore - Buildings - Activation Buff - Mage Tower - Knowledgeable - On Loot Effect"] = {
241995,
},
["7.2 Broken Shore - Buildings - Activation Buff - Mage Tower - Knowledgeable - On Loot Create Item"] = {
241996,
},
["Teleport Players to TK Arcatraz"] = {
241998,
},
["Teleport Players to Argus Vindicaar"] = {
241999,
},
["Objeto - Caballero de la muerte T20 Sangre 2P Bonificación"] = {
242001,
},
["Ráfaga de chi inmortal"] = {
242007,
242011,
},
["Objeto - Caballero de la muerte T20 Sangre 4P Bonificación"] = {
242009,
},
["Guardián de la tumba"] = {
242010,
},
["Fase de muerte - Desterrados"] = {
242020,
},
["Nova de friosombra"] = {
242021,
242023,
},
["Transformarse en huevo con cólicos"] = {
242027,
},
["Transformarse en huevo goteante"] = {
242030,
},
["Transformarse en huevo enfermizo"] = {
242031,
},
["Invocar Reflejo de las sombras: En erupción"] = {
242032,
},
["Escupitajo cáustico"] = {
242033,
256362,
276945,
276946,
294552,
294553,
308932,
465870,
},
["Mirada pétrea"] = {
242038,
242042,
},
["Aura de huevo con cólicos"] = {
242039,
},
["Aura de huevo goteante"] = {
242040,
},
["Aura de huevo enfermizo"] = {
242041,
},
["Pescado bomba"] = {
242043,
242046,
242048,
242052,
242054,
},
["Crédito - Jarl Velbrand"] = {
242045,
},
["Hijo de Skum"] = {
242047,
},
["Bendición de luz"] = {
242049,
279827,
},
["Player Taxi"] = {
242053,
},
["Potenciado con runas"] = {
242057,
},
["Objeto - Caballero de la muerte T20 Escarcha 2P Bonificación"] = {
242058,
},
["Demon Bloodhound Master Search"] = {
242059,
},
["Sangre vil - Efecto de vapor"] = {
242060,
},
["Objeto - Caballero de la muerte T20 Escarcha 4P Bonificación"] = {
242063,
},
["Objeto - Caballero de la muerte T20 Profano 2P Bonificación"] = {
242064,
},
["Cosmetic - Shadow Portal"] = {
242067,
},
["Mirada caótica"] = {
242069,
242077,
309817,
309821,
309826,
},
["Forma de espíritu de búho"] = {
242070,
242072,
242105,
242110,
},
["¡Diablillos!"] = {
242071,
242073,
242075,
253692,
253693,
253696,
},
["Apertura"] = {
242078,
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
252302,
252555,
253019,
253024,
253025,
253027,
253747,
253748,
254009,
254314,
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
410841,
411576,
},
["Vuelo de murciélago vil - Introducción"] = {
242079,
},
["Vuelo de murciélago vil - Cierre"] = {
242080,
},
["Mirador de Oro 7.2: Inicio de evento"] = {
242082,
},
["NPC Taxi Effect"] = {
242083,
},
["Participante de la izquierda"] = {
242086,
},
["Participante de la derecha"] = {
242087,
},
["Laser State"] = {
242089,
},
["Teletransporte al centro del escenario"] = {
242091,
},
["Seguridad de la égida garantizada"] = {
242097,
},
["Gesta - Fin"] = {
242101,
},
["Explosión de fuego apocalíptico"] = {
242102,
242145,
},
["Luis - Prueba 01"] = {
242104,
},
["Hechizo de prueba de Luis - Ojos"] = {
242106,
},
["Activación de Polimorfia - Val'sharah"] = {
242115,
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
["Títulos"] = {
242127,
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
["Tomar piedra del vindicador"] = {
242143,
},
["Legion Ship Visual"] = {
242144,
242333,
},
["Primer lugar"] = {
242146,
},
["Segundo lugar"] = {
242147,
},
["Tercer lugar"] = {
242148,
},
["Premio consuelo"] = {
242149,
},
["_JKL - Prueba de movimiento - Vigía"] = {
242150,
},
["Ráfaga cáustica"] = {
242153,
242156,
242157,
242161,
242162,
1318849,
1318850,
1318851,
},
["Afinidad híbrida"] = {
242155,
},
["Daglop - Montar vehículo"] = {
242163,
},
["Spawn Ambush"] = {
242169,
},
["Misiones de mundo de la Costa Quebrada"] = {
242180,
},
["Luz flagelante"] = {
242185,
250340,
},
["Golpear estalactita"] = {
242187,
243674,
243692,
},
["Cenarius - Centro vil - Conversación"] = {
242198,
},
["Cenarius - Provocar Legión - Conversación"] = {
242200,
},
["Piel infernal"] = {
242207,
242209,
},
["Cenizas infernales"] = {
242215,
242218,
},
["Objeto - Caballero de la muerte T20 Profano 4P Bonificación"] = {
242225,
},
["Objeto - Cazador de demonios T20 Caos 2P Bonificación"] = {
242226,
},
["Objeto - Cazador de demonios T20 Caos 4P Bonificación"] = {
242227,
},
["Objeto - Cazador de demonios T20 Venganza 2P Bonificación"] = {
242228,
},
["Objeto - Cazador de demonios T20 Venganza 4P Bonificación"] = {
242229,
},
["Sigilo de versatilidad"] = {
242230,
},
["Objeto - Druida T20 Equilibrio 2P Bonificación"] = {
242231,
},
["Aceleración astral"] = {
242232,
1299499,
1299500,
1299501,
},
["Objeto - Druida T20 Equilibrio 4P Bonificación"] = {
242233,
},
["Objeto - Druida T20 Feral 2P Bonificación"] = {
242234,
},
["Objeto - Druida T20 Feral 4P Bonificación"] = {
242235,
},
["Objeto - Druida T20 Guardián 2P Bonificación"] = {
242236,
},
["Objeto - Druida T20 Guardián 4P Bonificación"] = {
242237,
},
["Objeto - Druida T20 Restauración 2P Bonificación"] = {
242238,
},
["Objeto - Cazador T20 Maestría de bestias 2P Bonificación"] = {
242239,
},
["Objeto - Cazador T20 Maestría de bestias 4P Bonificación"] = {
242240,
},
["Objeto - Cazador T20 Puntería 4P Bonificación"] = {
242241,
242242,
},
["Puntería crítica"] = {
242243,
},
["Objeto - Cazador T20 Supervivencia 2P Bonificación"] = {
242244,
},
["Objeto - Cazador T20 Supervivencia 4P Bonificación"] = {
242245,
},
["Objeto - Mago T20 Arcano 2P Bonificación"] = {
242246,
242248,
},
["Presencia mortal"] = {
242247,
},
["Objeto - Mago T20 Fuego 2P Bonificación"] = {
242249,
},
["Objeto - Mago T20 Fuego 4P Bonificación"] = {
242250,
},
["Objeto - Mago T20 Escarcha 2P Bonificación"] = {
242252,
},
["Masa gélida"] = {
242253,
},
["Objeto - Mago T20 Escarcha 4P Bonificación"] = {
242254,
},
["Objeto - Monje T20 Maestro cervecero 2P Bonificación"] = {
242255,
},
["Objeto - Monje T20 Maestro cervecero 4P Bonificación"] = {
242256,
},
["Objeto - Monje T20 Tejedor de niebla 2P Bonificación"] = {
242257,
},
["Objeto - Monje T20 Tejedor de niebla 4P Bonificación"] = {
242258,
},
["Objeto - Monje T20 Viajero del viento 2P Bonificación"] = {
242259,
},
["Objeto - Monje T20 Viajero del viento 4P Bonificación"] = {
242260,
},
["Objeto - Sacerdote T20 Sagrado 2P Bonificación"] = {
242261,
242270,
},
["Objeto - Sacerdote T20 Sagrado 4P Bonificación"] = {
242262,
242271,
},
["Objeto - Paladín T20 Protección 2P Bonificación"] = {
242263,
},
["Objeto - Paladín T20 Protección 4P Bonificación"] = {
242264,
},
["Protección del Vengador"] = {
242265,
},
["Objeto - Paladín T20 Reprensión 2P Bonificación"] = {
242266,
},
["Objeto - Paladín T20 Reprensión 4P Bonificación"] = {
242267,
},
["Objeto - Sacerdote T20 Disciplina 2P Bonificación"] = {
242268,
},
["Objeto - Sacerdote T20 Disciplina 4P Bonificación"] = {
242269,
},
["Objeto - Sacerdote T20 Sombras 2P Bonificación"] = {
242272,
},
["Objeto - Sacerdote T20 Sombras 4P Bonificación"] = {
242273,
},
["Item - Rogue T20 Assassination 4P Bonus"] = {
242274,
},
["Item - Rogue T20 Assassination 2P Bonus"] = {
242275,
},
["Objeto - Pícaro T20 Forajido 2P Bonificación"] = {
242276,
},
["Objeto - Pícaro T20 Forajido 4P Bonificación"] = {
242278,
},
["Objeto - Pícaro T20 Sutileza 2P Bonificación"] = {
242279,
},
["Objeto - Pícaro T20 Sutileza 4P Bonificación"] = {
242280,
},
["Objeto - Chamán T20 Elemental 2P Bonificación"] = {
242281,
},
["Objeto - Chamán T20 Elemental 4P Bonificación"] = {
242282,
},
["Objeto - Chamán T20 Mejora 2P Bonificación"] = {
242283,
},
["Objeto - Chamán T20 Mejora 4P Bonificación"] = {
242285,
},
["Relámpago atronador"] = {
242286,
},
["Objeto - Chamán T20 Restauración 2P Bonificación"] = {
242287,
},
["Objeto - Chamán T20 Restauración 4P Bonificación"] = {
242288,
},
["Objeto - Brujo T20 Aflicción 2P Bonificación"] = {
242290,
},
["Objeto - Brujo T20 Aflicción 4P Bonificación"] = {
242291,
},
["Aceleración demoníaca"] = {
242292,
},
["Objeto - Brujo T20 Demonología 2P Bonificación"] = {
242293,
},
["Objeto - Brujo T20 Demonología 4P Bonificación"] = {
242294,
},
["Objeto - Brujo T20 Destrucción 2P Bonificación"] = {
242295,
},
["Objeto - Brujo T20 Destrucción 4P Bonificación"] = {
242296,
},
["Objeto - Guerrero T20 Armas 4P Bonificación"] = {
242297,
},
["Objeto - Guerrero T20 Armas 2P Bonificación"] = {
242298,
},
["Objeto - Guerrero T20 Furia 2P Bonificación"] = {
242299,
},
["Sed rabiosa"] = {
242300,
},
["Objeto - Guerrero T20 Furia 4P Bonificación"] = {
242301,
},
["Objeto - Guerrero T20 Protección 2P Bonificación"] = {
242302,
},
["Zancarruinas azabache"] = {
242305,
},
["Caos fundido"] = {
242306,
242308,
242309,
},
["Activar dispositivo falso del Exodar"] = {
242310,
},
["Tromba salada"] = {
242311,
242312,
242314,
},
["Objeto - Druida T20 Restauración 4P Bonificación"] = {
242313,
},
["Floración en ciernes"] = {
242315,
},
["Conciencia culpable"] = {
242325,
242327,
424856,
},
["Carga espantosa"] = {
242326,
242328,
242329,
242330,
},
["Criatura - Aceleración"] = {
242331,
242332,
},
["Respaldo - Crédito de muerte"] = {
242341,
},
["Escisión abrasadora"] = {
242358,
},
["Lanza llameante"] = {
242360,
299419,
401119,
401400,
401401,
401407,
401452,
405686,
405835,
405849,
409749,
427290,
427294,
427318,
427321,
},
["[DNT] General Trigger 1"] = {
242361,
},
["[DNT] General Trigger 10"] = {
242362,
},
["[DNT] General Trigger 15"] = {
242363,
},
["[DNT] General Trigger 25"] = {
242364,
},
["Portal: Darnassus (Sarah's Test Teleport)"] = {
242365,
},
["Tótems de la Madre Tierra - Visual"] = {
242369,
},
["Cosmético - Tornado"] = {
242371,
},
["Vuelo de Torando - Introducción"] = {
242372,
},
["Objeto - Guerrero T20 Protección 4P Bonificación"] = {
242373,
},
["Cabeza parlante de Thunderaan - Introducción"] = {
242374,
},
["Kil'jaeden - Despegue - Sonido"] = {
242377,
},
["Invocar Escupebilis"] = {
242379,
243167,
},
["Altamontaña - Escena - Visual"] = {
242380,
},
["Vientos de las sombras"] = {
242382,
242388,
271868,
271869,
},
["Cosmetic - Void Shader"] = {
242383,
281446,
},
["Fase de las sombras"] = {
242392,
},
["Barrera de llamas"] = {
242393,
426990,
467655,
467657,
},
["Consumición de Vacío"] = {
242397,
242466,
},
["Brawl Quest Marker"] = {
242399,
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
["Expulsar sombras - Conversación finalizada"] = {
242456,
},
["Expulsar sombras - Conversación iniciada 01"] = {
242457,
},
["Abrazo del océano"] = {
242459,
242460,
242461,
242462,
242463,
242464,
242465,
242467,
242474,
303301,
},
["Escupir bilis"] = {
242468,
242472,
242566,
},
["Saeta oscura"] = {
242471,
252438,
253932,
274102,
277189,
},
["Galleta de animal"] = {
242473,
},
["Expulsar sombra"] = {
242475,
242476,
},
["Aceite de pétalo vil"] = {
242477,
},
["Saeta deslumbrante"] = {
242481,
},
["Cabeza parlante de Sobrechispa"] = {
242483,
242484,
},
["Golpe ponzoñoso"] = {
242488,
257436,
257437,
},
["Lamento de las almas perdidas"] = {
242494,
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
["Confirmación"] = {
242522,
310190,
311572,
313504,
313505,
372077,
372094,
},
["Paso acelerado"] = {
242523,
242527,
},
["Terror de las profundidades"] = {
242524,
242525,
246560,
251526,
251531,
270625,
275621,
278286,
279897,
279901,
313231,
313241,
313242,
313244,
1233592,
1233594,
1233595,
1233596,
1234397,
1234398,
1234399,
1234400,
1234401,
1261118,
},
["Rescatar cachorros"] = {
242529,
242727,
},
["[DNT] General Trigger 30"] = {
242531,
},
["[DNT] General Trigger 35"] = {
242532,
},
["Hambre interminable"] = {
242536,
1222310,
},
["[DNT] General Trigger 40"] = {
242537,
},
["Mezcla del vacío"] = {
242538,
},
["Horde Flag Glow Visual"] = {
242539,
},
["Cáliz de luz de luna"] = {
242541,
},
["Fel-touched Herb Cosmetic"] = {
242546,
},
["Exigencia del Vacío"] = {
242547,
},
["Trueno justiciero"] = {
242548,
},
["Foco vil"] = {
242551,
1215355,
1215360,
1215387,
1215388,
1215708,
},
["Prisión sangrienta"] = {
242552,
},
["Tormenta de guja umbría"] = {
242553,
242556,
242561,
364271,
},
["Explosión de Llama de las sombras"] = {
242554,
242555,
242565,
242643,
242644,
},
["Gujas umbrías devastadoras"] = {
242557,
},
["Ráfaga de las sombras"] = {
242558,
245868,
245869,
245870,
269833,
313260,
319373,
440779,
440780,
440793,
440795,
441802,
441811,
444379,
448144,
448145,
1241812,
1242075,
1242076,
1242089,
1263336,
1263348,
1265832,
1282060,
1315579,
1315580,
1315581,
1315582,
},
["Desplegar objetivos terrestres"] = {
242559,
242787,
},
["Alliance Flag Glow Visual"] = {
242562,
},
["Invocar elemental de tierra"] = {
242563,
361551,
361552,
},
["[DNT] General Trigger 50"] = {
242567,
},
["Trasmutación de mundo parcial"] = {
242569,
},
["Búho espectral"] = {
242570,
},
["Saeta espectral"] = {
242571,
255999,
270493,
315076,
318773,
388741,
1295122,
1295125,
},
["Orbe de inmolación"] = {
242574,
242576,
242577,
242578,
},
["Kill Credit - Examine Crystal"] = {
242579,
},
["Escupefuego"] = {
242580,
242581,
373272,
375698,
397625,
397626,
397627,
397628,
397629,
397630,
410843,
410865,
410867,
410869,
},
["Diablillo suelto"] = {
242587,
242588,
242589,
242594,
},
["Acechador vil suelto"] = {
242591,
242592,
242593,
},
["Escape demoníaco"] = {
242595,
252309,
},
["Cabezas parlantes de Arkhaan"] = {
242596,
},
["Cúmulo del vacío"] = {
242598,
242627,
},
["Insignia superior de Legión caída"] = {
242603,
},
["Earthquake Camera Shake 10s"] = {
242604,
},
["Vigor demoníaco"] = {
242611,
242612,
},
["Fragmento de vigor"] = {
242613,
242614,
243627,
243628,
243629,
243630,
244584,
244585,
244586,
244587,
},
["Golpe sagrado"] = {
242615,
259557,
1250733,
1252606,
1295036,
},
["Gracia de los creadores"] = {
242616,
242617,
},
["Baluarte de gracia"] = {
242618,
},
["Matriz purificadora"] = {
242619,
},
["Mano guía"] = {
242622,
248747,
},
["Lucubraciones fructíferas"] = {
242623,
},
["Astucia del falsario"] = {
242628,
242629,
242630,
},
["Sickly Fixate Hidden Aura"] = {
242631,
},
["Stolen Warriors Visible"] = {
242634,
},
["Angustia abrumadora"] = {
242641,
},
["Toque febril"] = {
242650,
},
["Golpeteo"] = {
242652,
},
["Fuera"] = {
242656,
},
["Last Call Aura"] = {
242657,
242658,
},
["Teletransporte al centro de la arena"] = {
242659,
},
["Almas desvanecientes"] = {
242661,
},
["Rebotar"] = {
242664,
242665,
242671,
242672,
242678,
308118,
},
["Rebotín"] = {
242666,
},
["Anillo de valor"] = {
242667,
},
["Escupitajo vil"] = {
242669,
242674,
250947,
260143,
319898,
328534,
328537,
423471,
1302936,
},
["Palabra de las sombras: dolor"] = {
242673,
262387,
284401,
295679,
314107,
317301,
318154,
332707,
344714,
348604,
435397,
436195,
},
["Cosmetic - Memory Crystal State"] = {
242681,
},
["Summon Talanji's Ride (DNT)"] = {
242682,
},
["Reverse Cast Ride Seat 1 (Talanji)"] = {
242683,
},
["Disipación de manifestación"] = {
242689,
255460,
},
["Efusión del Vacío"] = {
242691,
242692,
302394,
302395,
},
["Disipación de las sombras"] = {
242695,
},
["Aliento de fuego potenciado"] = {
242698,
},
["Corte mental"] = {
242704,
243289,
302979,
},
["[DNT] General Trigger 55"] = {
242706,
},
["Susurro de las sombras"] = {
242707,
},
["Mirada siniestra"] = {
242708,
242709,
242710,
242713,
},
["Llamarada sagrada"] = {
242715,
},
["Invocación de Arkhaan"] = {
242716,
},
["Invocación de Alleria"] = {
242718,
},
["Cover Spell - Arkhaan's Plan"] = {
242719,
},
["Refuerzo rápido"] = {
242722,
},
["Alarido aterrador"] = {
242724,
303543,
},
["Fuerzas de choque"] = {
242725,
242731,
242732,
242736,
242737,
242738,
},
["Rey Anduin"] = {
242726,
},
["Tajo de garfa"] = {
242735,
263144,
271873,
386107,
},
["Destino: Superficie de Argus"] = {
242746,
244805,
},
["Quitar hombreras"] = {
242748,
},
["Quitar yelmo"] = {
242749,
353385,
},
["Quitar escudo"] = {
242750,
},
["Bruto guardia vil"] = {
242751,
242752,
242753,
},
["Escudo de vengador superior"] = {
242754,
242757,
},
["Aparición - Cosmético"] = {
242755,
},
["Aplastamiento torpe"] = {
242760,
},
["Protectores del Anillo de la Tierra"] = {
242761,
242762,
242763,
},
["Asesinos de Ravenholdt"] = {
242764,
242765,
242766,
},
["Elección de zona de Kul Tiras"] = {
242771,
},
["Raíces viles"] = {
242772,
242779,
242792,
333214,
333217,
},
["Wave 1 Event"] = {
242773,
},
["Wave 2 Event"] = {
242774,
},
["Wave 3 Event"] = {
242775,
},
["Sacerdote encapuchado"] = {
242776,
242777,
242778,
},
["Cruzados de la Mano de plata"] = {
242781,
242782,
242783,
},
["Destino: Eredath"] = {
242784,
244809,
},
["Tromba santificada"] = {
242785,
242786,
},
["Maestros de la serenidad"] = {
242789,
242790,
242791,
},
["Guardianes del Kirin Tor"] = {
242793,
242794,
242795,
},
["Eco de Ohn'ara"] = {
242798,
},
["Cazadores natonocturno"] = {
242802,
242803,
242804,
},
["Ilusión: Tiranía demoníaca"] = {
242806,
242835,
},
["Celadores de la Arboleda"] = {
242807,
242809,
242810,
},
["Destino: Núcleo del mundo"] = {
242808,
244810,
},
["Quest Accept Conversation"] = {
242814,
},
["Mil latigazos"] = {
242815,
242816,
},
["Atracahielos Caballero de ébano"] = {
242817,
242819,
242820,
},
["Escort Conversation 1"] = {
242818,
},
["Escort Conversation 2"] = {
242821,
},
["Escort Conversation 3"] = {
242822,
},
["¡Descubre!"] = {
242826,
},
["Complete Conversation"] = {
242827,
245541,
250343,
},
["Vapuleo temible"] = {
242828,
},
["Ping Alleria"] = {
242829,
},
["Sacos de vileza abultados"] = {
242830,
},
["Camino del Cuervo"] = {
242843,
242844,
},
["Mod Scale 175%"] = {
242845,
309994,
},
["Vacío potenciado"] = {
242846,
306733,
},
["Batalla por Altamontaña completa"] = {
242849,
},
["Batalla por Val'sharah completa"] = {
242850,
},
["Enloquecido por el Vacío"] = {
242853,
},
["Crédito - Torvald asesinado"] = {
242865,
},
["Cura"] = {
242870,
},
["Criteria Complete Conversation"] = {
242871,
243541,
246939,
},
["Sentinax Cooldown"] = {
242872,
},
["La Tormenta vil"] = {
242873,
},
["Vetecuerno de Altamontaña"] = {
242874,
},
["Corresueños salvaje"] = {
242875,
},
["Expulsión sangrienta"] = {
242877,
1302013,
1302048,
1302695,
},
["Hipogrifo alanube"] = {
242881,
},
["Alatormenta valarjar"] = {
242882,
},
["AI Test - Ability Test"] = {
242888,
},
["Zorro de guerra feroz"] = {
242896,
242897,
},
["Salva de ráfaga de las sombras"] = {
242901,
},
["Conversación de introducción de Kil'jaeden"] = {
242902,
},
["Furia de arco"] = {
242903,
242905,
},
["Infernal - Cosméticos"] = {
242907,
},
["Palillos"] = {
242908,
},
["Esporas descarriadas"] = {
242916,
},
["Haz abrasador"] = {
242918,
242920,
1216414,
1216415,
1294422,
},
["Peligros: Efectos visuales de tormenta"] = {
242919,
},
["Abanico de cuchillos virulentos"] = {
242926,
},
["Micrófono"] = {
242932,
},
["Disfrazado"] = {
242933,
251833,
251835,
254045,
256026,
256028,
276773,
373785,
397488,
413258,
1218508,
1244216,
1244219,
},
["Actualizar cambio de fase (propio) y aura de zona (propio)"] = {
242941,
},
["Papilla de múrlocs"] = {
242945,
242946,
},
["Kanrethad - Barra de poder"] = {
242947,
},
["Kanrethad - Energizar aura"] = {
242948,
242949,
},
["Corrupción potenciada"] = {
242954,
318970,
},
["Saeta demoníaca"] = {
242955,
418539,
},
["Drenar alma superior"] = {
242956,
},
["Arcane Blast"] = {
242957,
},
["Haz sagrado - Visual"] = {
242959,
},
["Misión de gresca JcJ"] = {
242961,
243673,
246267,
306738,
306739,
369856,
369857,
1286457,
},
["Uno con el Vacío"] = {
242962,
242963,
},
["7.2 Raid World Boss Bonus Roll"] = {
242965,
242966,
242967,
242968,
},
["7.2 Raid World Boss - Bonus Roll Prompt"] = {
242969,
242970,
242971,
242972,
},
["Rayo de tormenta vil"] = {
242974,
242979,
242982,
243869,
243886,
243889,
},
["Plato volador mágico"] = {
242975,
},
["Plato volador - Eliminado"] = {
242976,
242977,
},
["Pulso del Vacío"] = {
242980,
450960,
1238879,
1238881,
1281373,
1281374,
},
["Seguridad de Soledad oscura garantizada"] = {
242991,
},
["Refuerzos"] = {
242992,
242993,
354328,
},
["Niebla pútrida"] = {
243004,
},
["Completando construcción"] = {
243007,
243008,
243009,
},
["Manifiesto"] = {
243010,
261783,
},
["Conversation DNT"] = {
243013,
},
["Prevention Aura DNT"] = {
243014,
243015,
243343,
},
["Apoyo de Alleria"] = {
243019,
243020,
245314,
253055,
253056,
253057,
},
["Gusano mental del acertijo"] = {
243025,
},
["Locus Walker Convo 1"] = {
243026,
},
["Escudo de las sombras"] = {
243027,
264993,
446726,
},
["[DNT] Spawn Holograms"] = {
243030,
},
["Locus Walker Convo 2"] = {
243031,
},
["Locus Walker Convo 3"] = {
243032,
},
["Locus Walker Convo 4"] = {
243033,
},
["Enter Combat Conversation"] = {
243034,
},
["Titán vil - Introducción - Doblaje"] = {
243036,
},
["Set Can't Talk to 1"] = {
243040,
},
["Set Can't Talk to 0"] = {
243041,
},
["Captain Yathae Becomes Active Conversation"] = {
243044,
},
["Descargas abrasadoras"] = {
243046,
423885,
1280879,
},
["Lunaspyre Becomes Active Conversation"] = {
243047,
},
["Ultimate Time Conversation"] = {
243048,
},
["Kasparian Kill Conversation A"] = {
243051,
},
["Kasparian Kill Conversation B"] = {
243052,
},
["Kasparian Kill Conversation C"] = {
243053,
},
["Teletransporte a las Cuevas de los Lamentos"] = {
243054,
},
["Caparazón endurecido por la sal"] = {
243055,
},
["MoonStrike Kill Conversation A"] = {
243056,
},
["MoonStrike Kill Conversation B"] = {
243057,
},
["MoonStrike Kill Conversation C"] = {
243058,
},
["Lunaspyre Kill Conversation A"] = {
243059,
},
["Lunaspyre Kill Conversation B"] = {
243060,
},
["Lunaspyre Kill Conversation C"] = {
243061,
},
["Summon Unstable Portal Boss DNT"] = {
243064,
243065,
243076,
243077,
243078,
243080,
243081,
243082,
243083,
243084,
243085,
},
["Atadura inestable"] = {
243069,
},
["Evocation"] = {
243070,
},
["Victory Conversation"] = {
243071,
246087,
246088,
},
["Death Conversation"] = {
243072,
329617,
},
["Relámpago sísmico"] = {
243073,
},
["Nether Dissolve Out DNT"] = {
243075,
},
["4 Second Can't Talk"] = {
243079,
},
["Rastreador de tumbas"] = {
243087,
},
["Detection Aura"] = {
243088,
},
["Bailando"] = {
243089,
305757,
307537,
},
["Disuelve la sombra de Mephistroth"] = {
243090,
},
["Líder de escuadrón"] = {
243097,
243103,
243105,
},
["AI Test - Skill Marker Aura"] = {
243098,
},
["Desplegar escuadrón 1"] = {
243099,
},
["Teletransporte fuera del escenario"] = {
243101,
243528,
248241,
248242,
},
["Desplegar escuadrón 2"] = {
243102,
},
["Desplegar escuadrón 3"] = {
243104,
},
["Squad Leader - SPAWNS ARE NOT DONE YET, USE AT OWN RISK"] = {
243106,
},
["Flor de florecimiento"] = {
243109,
},
["Aura de muerte de emisión podrida"] = {
243115,
},
["Veneno mortífero"] = {
243120,
243121,
},
["Garrote pesado"] = {
243124,
243153,
},
["Tumba de Sargeras - Thal'kiel - 01"] = {
243125,
243130,
},
["Murciélago vil huérfano"] = {
243136,
},
["Activador de portal 02 (Rojo)"] = {
243137,
},
["Pies felices"] = {
243138,
246050,
},
["Disfraz de Celadora"] = {
243139,
},
["Tumba de Sargeras - Thal'kiel - 02"] = {
243141,
243142,
},
["Tumba de Sargeras - Thal'kiel - 03"] = {
243143,
243144,
},
["Tumba de Sargeras - Thal'kiel - 04"] = {
243145,
243146,
},
["Tumba de Sargeras - Thal'kiel - 05"] = {
243147,
243148,
243151,
},
["Pilar cosmético"] = {
243149,
},
["Tumba de Sargeras - Thal'kiel - 06"] = {
243150,
},
["Fase de asesinato - Desterrados"] = {
243155,
},
["Conversación - Comienzo de la ola"] = {
243162,
},
["Tumba de Sargeras - Thal'kiel - 07"] = {
243169,
243170,
},
["Portal de Tehd"] = {
243172,
},
["Sombras asoladoras"] = {
243173,
},
["Viejo K'zlotec"] = {
243181,
243186,
},
["Hozen Vaulting DNT"] = {
243185,
},
["Gracia del danzante de espadas"] = {
243188,
},
["Conocimiento perdido descubierto"] = {
243189,
},
["[DNT] Aluneth - Whispers About Aegwynn"] = {
243191,
243204,
243206,
243250,
243253,
243263,
243268,
},
["Agresivo"] = {
243192,
243193,
243557,
243559,
},
["Intro Conversation DNT"] = {
243194,
},
["Outro Conversation DNT"] = {
243195,
},
["Guitarra"] = {
243196,
350654,
},
["Get Wyrmtongue's Cache Key DNT"] = {
243198,
},
["Odyn"] = {
243199,
},
["Dragón de tormenta del Gladiador demoníaco"] = {
243201,
},
["Resguardo de Legión caída"] = {
243202,
},
["Shadow Dome State"] = {
243207,
},
["Piedra lunar creciente"] = {
243208,
},
["Barredor saqueado"] = {
243209,
243222,
},
["Cañón de cólera"] = {
243211,
243235,
243437,
},
["Invocar trol de sangre"] = {
243213,
},
["Escala de K'zlotec"] = {
243216,
},
["World - Send General Trigger 1 To Self - 5s"] = {
243218,
},
["Desdén de Helya"] = {
243223,
},
["Ascenso militar - El jugador mató al enemigo"] = {
243225,
},
["Ascenso militar"] = {
243226,
439403,
},
["Elixir de matanza de demonios eximia"] = {
243227,
},
["Gloria de Odyn"] = {
243228,
},
["Oficial"] = {
243230,
},
["Saliva imbuida de energía vil"] = {
243238,
},
["Kill Credit - Activate Drop Pod"] = {
243239,
},
["Estandarte de Legión caída"] = {
243240,
},
["Una saga romántica tórrida"] = {
243244,
},
["Fragmento dimensional extraño"] = {
243246,
},
["Parche de ojo elegante"] = {
243247,
},
["Invocar barril de parches de ojo"] = {
243248,
},
["Rastreador de parches de ojo elegantes"] = {
243249,
},
["Levemente entretenido"] = {
243256,
},
["Un poco conmovido"] = {
243258,
},
["Bastante emocionado"] = {
243259,
},
["Totalmente atrapado"] = {
243261,
},
["Potenciación de Elune"] = {
243262,
},
["Piedra de fatalidad"] = {
243265,
},
["Luz de Velen"] = {
243267,
1227286,
},
["Teletransporte: Isla Bruma Azur"] = {
243270,
247215,
247217,
},
["Palabra sagrada: Serenidad"] = {
243272,
265173,
267570,
290111,
},
["Introducción de Aegwynn JR"] = {
243273,
},
["Invocación cosmética de Khadgar"] = {
243274,
},
["Antídoto de contagio"] = {
243277,
},
["Expulsa a todos los jugadores de la nave de la Legión."] = {
243278,
243279,
},
["Palabra sagrada: Santificar"] = {
243283,
265177,
},
["Cosmetic Fel Beam"] = {
243287,
},
["Cosmetic Holy Beam"] = {
243288,
},
["Furia de las eras"] = {
243290,
347490,
},
["Beam Conflict State"] = {
243291,
},
["Cercenador vil"] = {
243292,
243293,
243294,
243295,
243296,
243297,
},
["Látigo de dominación"] = {
243298,
},
["13.º aniversario de WoW"] = {
243305,
},
["Virtos"] = {
243308,
},
["Ascenso militar - Ascender a los generales"] = {
243309,
},
["Teletransporte a Punto del Éxodo"] = {
243310,
254664,
},
["General del frente de batalla"] = {
243311,
},
["Stage 4 Conversation"] = {
243312,
265211,
},
["Espíritus eredar post mortem"] = {
243314,
},
["Stage 2 Room 1 Conversation"] = {
243316,
},
["Disfraz de trogg"] = {
243317,
281298,
},
["Bony Xuk Backup DNT"] = {
243318,
},
["Disfraz de Jabaespín"] = {
243319,
},
["Disfraz de yeti mecánico tranquilo"] = {
243321,
},
["Afilar arma"] = {
243322,
322749,
322762,
333484,
369521,
},
["Oso de batalla marrón"] = {
243323,
},
["Arrojar ficha"] = {
243325,
},
["Start Conversation"] = {
243326,
257353,
257360,
257361,
257362,
257365,
270135,
270138,
277127,
279106,
279107,
279113,
281483,
289130,
289136,
289455,
290018,
290126,
301801,
301932,
301967,
302785,
304195,
332715,
340775,
341211,
342336,
343471,
344409,
352437,
352770,
352989,
352990,
410921,
410922,
410923,
410924,
410925,
410926,
410927,
410928,
410929,
},
["Arenga de guerra"] = {
243327,
},
["Espíritus sombríos"] = {
243329,
243330,
243331,
},
["Post Trash Explosion Effect"] = {
243332,
},
["All Phases [DNT]"] = {
243335,
},
["Teletransporte: El Exodar"] = {
243336,
},
["Portal a Mando de Vanguardia"] = {
243337,
243340,
},
["Portal: Mando de Vanguardia"] = {
243338,
},
["Teletransporte a Fin del Triunvirato"] = {
243339,
},
["Legión caída"] = {
243341,
},
["Campana de la nave"] = {
243342,
},
["Faro de ataque"] = {
243345,
243350,
243351,
243352,
243353,
},
["Amalgama de terror"] = {
243346,
},
["Venciendo al terror"] = {
243349,
},
["Sin chistar"] = {
243355,
},
["Arsenal: Armamentos de la Espada de ébano"] = {
243366,
},
["Arsenal: Armamentos de la Mano de plata"] = {
243367,
},
["Ping Player Aura - 10 seconds DNT"] = {
243368,
},
["Drain Life"] = {
243369,
},
["Larry Test, Lightbloom"] = {
243372,
},
["Arremetida del Vacío"] = {
243392,
276779,
276780,
},
["Hechizo de prueba 1"] = {
243394,
},
["Trampa sombría"] = {
243395,
243396,
},
["Summon Nethershard Mass"] = {
243403,
},
["Invocar Reflejo de las sombras: Desesperanza"] = {
243404,
},
["Alimento para el azotador"] = {
243406,
},
["Invocar Reflejo de las sombras: Maligno"] = {
243407,
},
["Invocar Reflejo de las sombras: Gemebundo"] = {
243408,
},
["Summon Demon"] = {
243412,
243413,
243414,
243415,
243417,
243418,
243420,
243421,
243422,
243423,
243424,
},
["Invocar prole de cuernoatroz"] = {
243426,
274348,
},
["Llamas apagadas"] = {
243429,
},
["Reproducir escena - Barco de la Legión de Val'sharah"] = {
243430,
243545,
},
["Alcance de Taeshalach"] = {
243431,
244675,
245990,
252584,
},
["Prole de cuernoatroz"] = {
243432,
243434,
273817,
},
["The Beam (DNT)"] = {
243436,
},
["Agua limpia"] = {
243440,
},
["Activador de susurros"] = {
243441,
243442,
},
["Descarga de seguridad de la piedra del vindicador"] = {
243443,
},
["Guardián cuernoatroz"] = {
243445,
243446,
243447,
},
["Phase Update Aura"] = {
243449,
},
["Phase Update + Fire Event"] = {
243450,
},
["Infección pútrida"] = {
243451,
243452,
},
["Marcar prole de cuernoatroz"] = {
243453,
},
["Bug 485783 - Positioner difference depending on caster 7.2"] = {
243457,
},
["Whispers of a Frightened World Phasing"] = {
243462,
},
["Saeta pútrida"] = {
243463,
243464,
243465,
395946,
},
["Remolino de descarga de las sombras"] = {
243467,
243468,
243485,
243500,
243517,
243539,
},
["Entrenamiento de cuernoatroz - Invocar vehículo"] = {
243475,
},
["Infusión caótica"] = {
243476,
243483,
330408,
},
["Actualizar"] = {
243478,
431791,
},
["Hombre oso"] = {
243479,
243595,
},
["Cosmetic Shadow Sky"] = {
243480,
},
["Sholazar Guardian Conversation"] = {
243481,
243482,
},
["Teletransporte mayor en masa"] = {
243495,
243496,
},
["Fuego de artificio de Dalaran"] = {
243501,
},
["Noche"] = {
243502,
414789,
417680,
},
["Aura de evasión de murciélago infernal chillón"] = {
243504,
},
["Accept Conversation"] = {
243507,
243537,
},
["Presencia del Vacío"] = {
243508,
431239,
434208,
},
["Vacío inescapable"] = {
243511,
},
["Cazaestrellas radiante"] = {
243512,
},
["Quest Abandon DNT"] = {
243515,
},
["[DNT] General Trigger 53"] = {
243519,
},
["¡Montar!"] = {
243520,
},
["Sombra giratoria"] = {
243529,
},
["Fontana de Luz"] = {
243532,
},
["Vistazo al Vacío"] = {
243535,
},
["Erupción persistente"] = {
243536,
},
["Aprender Tanque de guerra qiraji negro"] = {
243538,
},
["Orbe en erupción"] = {
243542,
},
["Teletransporte a Incursión de los Guardias de las Sombras"] = {
243543,
},
["Invocar diablillo humeante"] = {
243547,
},
["Facción"] = {
243548,
249707,
249751,
253673,
260913,
},
["Desafío de estilos"] = {
243549,
470923,
},
["Destruir portal de la Legión"] = {
243550,
},
["Bruto de la Horda"] = {
243551,
281584,
},
["Arrojar lanza - Fijación de objetivo"] = {
243552,
},
["Misiles sagrados"] = {
243555,
},
["Objective 3 Complete"] = {
243558,
},
["Q:47241 - 47244 Abandon"] = {
243562,
245123,
},
["Idle Actions DNT"] = {
243565,
},
["Cosmetic - Skull Hat DNT"] = {
243567,
},
["Llevar cesta de plantas"] = {
243569,
243572,
},
["Lanzar dardo"] = {
243575,
1253745,
1262025,
1262367,
},
["Estrella marina pegajosa"] = {
243576,
264742,
},
["Create Speed Trigger"] = {
243583,
},
["Calabozo - Conversación de final"] = {
243591,
},
["Beneficio de prueba de refriega"] = {
243594,
},
["Cancel Aura DNT"] = {
243609,
},
["Tomb Scene [DNT]"] = {
243614,
},
["Palomitas de maíz"] = {
243617,
},
["Bienvenido a Zuldazar"] = {
243620,
273059,
},
["Esperanza persistente"] = {
243621,
},
["Malignidad persistente"] = {
243622,
},
["Restos malignos"] = {
243623,
},
["Gemido persistente"] = {
243624,
},
["Agarre gemebundo"] = {
243625,
243626,
},
["Runa mogu"] = {
243632,
248005,
248006,
248007,
248008,
248009,
248010,
248126,
},
["Runa mogu - Visual"] = {
243633,
250621,
},
["Teleporter Arrival"] = {
243634,
243787,
},
["Caja celeste espiritual"] = {
243635,
},
["Cementerio investigado"] = {
243638,
},
["Sisters Intro Conversation"] = {
243640,
},
["Conversation Outro"] = {
243646,
243990,
246499,
},
["Comer comida"] = {
243647,
254929,
255124,
263557,
},
["Ur'zul encadenado"] = {
243651,
},
["Maligno vil"] = {
243652,
},
["Sacrificar el alma"] = {
243653,
},
["Miedo amenazante"] = {
243654,
243670,
},
["Te estaré vigilando."] = {
243655,
},
["VPP Glide Mount Test"] = {
243676,
},
["Ángeles"] = {
243677,
},
["Sostener antorcha"] = {
243679,
247256,
261692,
261772,
282578,
314644,
318431,
406084,
424548,
424678,
430245,
},
["Escala de modificación -25% - -35%"] = {
243685,
},
["Mochila - Visual"] = {
243686,
},
["Carcaj - Visual"] = {
243691,
},
["Invocar lectura"] = {
243695,
},
["Invocar escolta"] = {
243696,
1289982,
},
["Entender lechúcico lunar"] = {
243697,
},
["Instrucción de combate de cuernoatroz"] = {
243698,
},
["Invocar a Mace"] = {
243701,
245271,
},
["Launch Personal Phase Event"] = {
243703,
},
["Invocar a Abby Lewis"] = {
243704,
},
["Abby está cerca"] = {
243706,
},
["Garras oscuras"] = {
243716,
243717,
252360,
343504,
343509,
343521,
345832,
436687,
443586,
443595,
},
["Arsenal: Las gujas de guerra de Azzinoth"] = {
243721,
},
["Velonieve"] = {
243724,
396514,
},
["Reflejo en masa"] = {
243739,
},
["Activar aura para burlar a la muerte"] = {
243748,
},
["Aura de estatua roja"] = {
243752,
252903,
},
["Aura de estatua azul"] = {
243753,
252902,
},
["Aura de estatua amarilla"] = {
243754,
252904,
},
["Elección de zona de Zandalar"] = {
243756,
},
["Interact - Apply/Remove Red"] = {
243758,
243760,
252865,
252866,
},
["Azul"] = {
243761,
261138,
},
["Interact - Apply/Remove Blue"] = {
243763,
243764,
252859,
252860,
},
["Interact - Apply/Remove Yellow"] = {
243768,
252873,
},
["Interact- Apply/Remove Yellow"] = {
243769,
252872,
},
["Orange Aura Bun"] = {
243772,
},
["Green Aura Bun"] = {
243773,
},
["Purple Aura Bun"] = {
243774,
},
["Objective 3 - Ambush"] = {
243776,
},
["Disolver Reflejo de desesperanza"] = {
243778,
},
["Vacío arcano"] = {
243784,
243788,
},
["Crédito - Agatha"] = {
243786,
},
["Alma maldecida"] = {
243794,
243803,
243827,
243838,
243839,
243847,
243884,
247118,
287017,
353453,
},
["Buscavenas saltador"] = {
243795,
},
["Bomba volcánica vil"] = {
243796,
},
["Estallido volcánico vil fundido"] = {
243797,
},
["Marcador de mapa"] = {
243801,
},
["Marcador de mapa (100 m)"] = {
243802,
},
["Temp Fire Visuals"] = {
243804,
},
["Destruyendo ídolo"] = {
243807,
},
["Resistencia a la naturaleza"] = {
243815,
},
["Escolta de convoy"] = {
243817,
},
["Invocar mascota de duelo favorita al azar"] = {
243819,
},
["Outro Scene (DNT)"] = {
243824,
},
["Defendiendo al capitán Martilargo"] = {
243826,
},
["Espectral"] = {
243828,
243904,
244132,
290506,
344739,
346603,
},
["Sprint aterrador"] = {
243830,
},
["Crecimiento rápido"] = {
243831,
243832,
246881,
282500,
319367,
338853,
347528,
353787,
353832,
353833,
353834,
},
["Alimentando..."] = {
243833,
244020,
274235,
},
["Laser Field - L to R"] = {
243834,
},
["Las muertes de Cromi"] = {
243836,
245930,
245947,
},
["Laser Field - Visual"] = {
243837,
246789,
},
["Invocar cuernoatroz joven"] = {
243840,
},
["Cuernoatroz joven"] = {
243841,
},
["Laser Field"] = {
243842,
},
["Resplandor de alma"] = {
243844,
243845,
},
["Entrenamiento de cuernoatroz - Teletransportar tras abandono de vehículo"] = {
243848,
245697,
},
["Spawn Bunny"] = {
243850,
},
["Laser Field - Targeted"] = {
243851,
},
["Arma maldecida - Marcar"] = {
243852,
},
["1ra emboscada"] = {
243854,
},
["Activador de inicio de escolta"] = {
243856,
},
["Safe Rune State 02"] = {
243857,
},
["Hazard Rune State 02"] = {
243863,
},
["Hazard Rune State 01"] = {
243866,
},
["Safe Rune State 01"] = {
243868,
},
["Hazard Rune State 03"] = {
243871,
},
["Safe Rune State 03"] = {
243872,
},
["Convo - 1st Ambush"] = {
243873,
},
["Catapulta de disparo"] = {
243874,
},
["Sabiduría de las eras"] = {
243877,
},
["¡Aterrado!"] = {
243881,
442436,
},
["2da emboscada"] = {
243882,
},
["Volar dracoleón"] = {
243885,
},
["Invocar a Yorrick"] = {
243887,
},
["Poni flotador azul"] = {
243888,
347874,
347887,
347891,
},
["Invocar acechasombras"] = {
243890,
248305,
254588,
254589,
254590,
},
["Conversación: Escoltar a Kaja"] = {
243892,
},
["Hacia el otro lado"] = {
243894,
243895,
244951,
},
["Aura de escarcha"] = {
243897,
243898,
243899,
243900,
351472,
},
["Marca de escarcha"] = {
243901,
294711,
295284,
302588,
1260316,
},
["Larva de espantácaro"] = {
243902,
},
["Teletransporte a Andorhal"] = {
243905,
},
["Teletransporte a Stratholme"] = {
243907,
302185,
321674,
},
["Teletransporte al Pozo de la Eternidad"] = {
243911,
246179,
},
["Poni flotador anaranjado"] = {
243913,
},
["Poni flotador verde"] = {
243914,
},
["REUSE ME"] = {
243916,
259865,
293073,
298610,
307198,
356884,
},
["Rayos"] = {
243917,
253867,
},
["Teletransporte a Reposo del Dragón"] = {
243918,
247195,
247992,
},
["Pterrordáctilo"] = {
243919,
246244,
262818,
264306,
264307,
264731,
270258,
305241,
305242,
305243,
1266370,
},
["Maldición de Alma esclava"] = {
243924,
},
["Acelerón de velocidad de Poni flotador"] = {
243933,
},
["Salpicadura de saqueo"] = {
243940,
244011,
},
["Corrupción artera"] = {
243941,
},
["Sanidad extraída"] = {
243942,
},
["Cuernoatroz"] = {
243944,
},
["Tomo de cordura quebrantada"] = {
243952,
250998,
},
["Un pirata temible"] = {
243955,
},
["Aura de control"] = {
243957,
243975,
},
["Dormido"] = {
243958,
246043,
327456,
335864,
336357,
373634,
384085,
387456,
390297,
392094,
392199,
392201,
392202,
392204,
426987,
426988,
},
["Distance Check"] = {
243959,
},
["Perturbador"] = {
243962,
},
["Solo en la oscuridad"] = {
243963,
244326,
},
["Tormento de llamas"] = {
243967,
243968,
},
["Temp Torment Flame Visual"] = {
243969,
},
["Temp Torment Frost Visual"] = {
243970,
},
["Temp Torment Fel Visual"] = {
243971,
},
["Temp Torment Shadow Visual"] = {
243972,
},
["Tormento de sombras"] = {
243973,
243974,
},
["Tormento de escarcha"] = {
243976,
243977,
},
["Tormento de vileza"] = {
243979,
243980,
},
["Mundo en colapso"] = {
243983,
243984,
},
["Kill Credit: Moonkin Dance Instructor"] = {
243985,
},
["Kill Credit: Moonkin Moonfire Instructor"] = {
243986,
},
["Kill Credit: Moonkin Naptime Instructor"] = {
243987,
},
["Medallón Furia abrasadora"] = {
243988,
243991,
243992,
},
["Decapitado"] = {
243993,
},
["Demoledor empíreo"] = {
243994,
243996,
},
["Calmed State"] = {
243995,
},
["Calming Wave Override"] = {
243997,
},
["Test - BJI"] = {
243998,
},
["Tromba tormenta vil"] = {
244000,
244001,
244004,
},
["Erupción oscura"] = {
244006,
248642,
296751,
296753,
296754,
304316,
304321,
361553,
456712,
456713,
456715,
},
["Marcando..."] = {
244009,
},
["Invocar a Notley"] = {
244010,
283398,
},
["Brea llameante"] = {
244012,
255247,
255258,
255294,
255783,
255784,
255788,
396975,
},
["Varas de baile verdes"] = {
244014,
},
["Varas de baile púrpuras"] = {
244015,
},
["Portal: Xoroth"] = {
244017,
244073,
244075,
244111,
244112,
244319,
244320,
244393,
244488,
248538,
254507,
254508,
257939,
},
["Guiapétrea del Profeta"] = {
244018,
},
["Oscuridad explosiva"] = {
244021,
303630,
303633,
314777,
314792,
314796,
},
["Invocar mascota de señor del vacío"] = {
244022,
},
["Bombardeo de nave de mando"] = {
244030,
244031,
},
["Desgarro flamígero"] = {
244033,
244208,
245463,
254654,
256216,
},
["Colmillo oscuro esmeralda"] = {
244034,
244035,
},
["Instructor de siesta"] = {
244036,
},
["[DNT] General Trigger 16"] = {
244039,
},
["Presa marcada"] = {
244042,
244068,
244522,
257156,
322563,
},
["Invocar vagoneta A"] = {
244045,
},
["Invocar vagoneta B"] = {
244046,
},
["Invocar vagoneta C"] = {
244047,
},
["Mine Cart FX"] = {
244048,
},
["Bendición del Destructor"] = {
244049,
244050,
},
["Crear equipo"] = {
244052,
285433,
},
["Toque de alma"] = {
244053,
251444,
332550,
},
["Tocado por las sombras"] = {
244055,
264679,
264680,
284556,
453619,
},
["Inflamación de corrupción"] = {
244057,
244471,
},
["Mirada desolada"] = {
244064,
244441,
244442,
244768,
},
["Locura del Traidor"] = {
244066,
244067,
},
["Peso de la oscuridad"] = {
244069,
244071,
244679,
254429,
254444,
340691,
340692,
},
["Cazador de las sombras"] = {
244070,
252105,
},
["Toque de arrabio"] = {
244072,
244084,
244086,
244092,
244095,
244099,
244100,
249119,
249227,
249241,
},
["Reino físico"] = {
244074,
},
["Instructor de fuego lunar"] = {
244076,
},
["Instructor de baile"] = {
244079,
},
["Criatura - Invocar prole de cuernoatroz"] = {
244080,
},
["Aura resplandeciente"] = {
244081,
},
["Physical Realm (Cosmetic)"] = {
244087,
},
["Sacudimiento de pantalla"] = {
244088,
278233,
345525,
},
["Eredar Brute After Death"] = {
244090,
},
["Abrazo necrótico"] = {
244093,
244094,
244097,
},
["Mine Cart FX End"] = {
244096,
},
["Blindaje grueso"] = {
244101,
},
["Frentes de batalla - Baldíos - Gerente del día"] = {
244102,
},
["Invocar a Rifu"] = {
244104,
},
["Esfera consumidora"] = {
244107,
244115,
244131,
244159,
254403,
},
["Entrenamiento cuernoatroz - Restablecer curso"] = {
244117,
},
["Recuerdo de Tyrande"] = {
244120,
244134,
},
["Estado larval"] = {
244121,
},
["Kill Credit - Beacon Placed"] = {
244123,
},
["Conversation - Notley Grabbed"] = {
244127,
},
["Portal: Rancora"] = {
244129,
244136,
244137,
244138,
244139,
244404,
244725,
244730,
244734,
246083,
246084,
248539,
254510,
254511,
257941,
},
["Detonación consumidora"] = {
244130,
251366,
258013,
},
["Bwu'ja - Inspirado"] = {
244140,
},
["Entrar a cápsula"] = {
244141,
},
["Cielos hostiles"] = {
244143,
},
["Portal: Nathreza"] = {
244144,
244145,
244146,
244148,
244149,
244401,
246155,
246159,
248537,
254514,
254515,
257942,
},
["Proles de lechúcico lunar"] = {
244151,
244155,
244157,
244158,
},
["Aprender hechizo"] = {
244156,
244207,
246039,
435312,
},
["Llamarada de arrabio"] = {
244160,
244162,
244163,
244169,
},
["7.2.5 Raid World Boss - Bonus Roll Prompt"] = {
244164,
244165,
244166,
244182,
244183,
244184,
},
["Abandon - Q47242"] = {
244167,
244462,
244463,
},
["7.2.5 Raid World Boss Bonus Roll"] = {
244168,
244170,
244171,
244185,
244186,
244187,
},
["Asalto psíquico"] = {
244172,
314077,
},
["Fijando muñeco cercano como objetivo"] = {
244173,
244181,
},
["Incursión aérea"] = {
244174,
291874,
291880,
291916,
291918,
291922,
291930,
361595,
361596,
371090,
381677,
384380,
},
["Alimentar a prole de lechúcico lunar"] = {
244188,
},
["Anulación de facción (Equipo púrpura)"] = {
244192,
},
["Anulación de facción (Equipo dorado)"] = {
244196,
},
["Runa de velocidad de carrera"] = {
244198,
468984,
1285615,
},
["Sopa de múrloc"] = {
244199,
},
["Necrópolis - Invocar a Bwu'ja"] = {
244201,
},
["Brote de lirio sanador"] = {
244203,
251122,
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
["Borrado de escena"] = {
244285,
},
["Rompeadversarios"] = {
244291,
245458,
254655,
256224,
258686,
},
["Inquebrantable"] = {
244292,
431870,
457468,
},
["Velen Escort 2"] = {
244295,
},
["Conceder recursos de la orden (4000)"] = {
244301,
},
["Convo - 2nd Ambush"] = {
244306,
},
["Arremetida aplastante"] = {
244307,
245718,
245719,
1234888,
1234889,
1234890,
1234917,
1234924,
},
["Teletransporte a Minas de la Muerte"] = {
244311,
},
["Forjagolpe"] = {
244312,
254919,
257978,
},
["Mina de fuego"] = {
244313,
},
["Portal potenciado: Xoroth"] = {
244316,
244318,
244487,
},
["Trampa espiritual"] = {
244322,
244323,
},
["Ojos del cazasombras"] = {
244324,
},
["Invocar a Rokhan"] = {
244325,
262138,
262139,
262140,
285776,
285777,
},
["Reverberación de las llamas"] = {
244328,
},
["El campamento está en disputa"] = {
244333,
244702,
244703,
},
["3ra emboscada"] = {
244334,
},
["Brillo eléctrico"] = {
244339,
},
["Inspeccionar"] = {
244342,
258116,
395870,
396032,
410189,
412632,
471327,
1226691,
1229291,
1229748,
1235090,
1235093,
1235095,
1240410,
1245378,
1245439,
1246358,
1264570,
1264617,
1280536,
},
["Arrojar juguete"] = {
244343,
296983,
},
["Minicañón"] = {
244345,
},
["Marcador de fin"] = {
244347,
},
["Juguete de mascota - Pelota - Ven aquí"] = {
244349,
},
["Violación de propiedad"] = {
244350,
1245416,
1245436,
1245761,
},
["Necrópolis - Mantener a Bwu'ja"] = {
244351,
},
["Barrera destruida"] = {
244380,
},
["Bendición de Karabor"] = {
244381,
244386,
},
["Despawn All"] = {
244382,
262561,
272567,
276080,
283351,
},
["Zarzas punzantes"] = {
244384,
},
["Cicatriz psíquica"] = {
244388,
253306,
253417,
},
["Inyector vil"] = {
244390,
244414,
},
["La barrera se rompe"] = {
244394,
245192,
},
["Tromba abrasadora"] = {
244395,
244398,
244400,
246360,
246368,
246369,
246373,
396865,
396866,
396868,
397100,
454867,
454868,
},
["Exterminación"] = {
244399,
244410,
244448,
244449,
245338,
245768,
245770,
245771,
245772,
245790,
246686,
246687,
246689,
246690,
246691,
252793,
252795,
252796,
252797,
252798,
254946,
254948,
306740,
315769,
387176,
387180,
454873,
456985,
457555,
},
["_JKL - Copy in place example"] = {
244409,
},
["Final de curso de preparación"] = {
244413,
},
["Instrucción cuernoatroz - Curso completo"] = {
244417,
},
["Pulso caótico"] = {
244418,
244419,
244420,
257972,
257973,
257974,
257976,
257977,
},
["Desfasaje umbrío"] = {
244433,
247576,
274665,
},
["Tricorno"] = {
244440,
},
["Arco flamígero"] = {
244443,
244714,
},
["Escape"] = {
244444,
246787,
279332,
300102,
300177,
1218691,
1235313,
1248184,
},
["Instrucción de cuernoatroz - Auras actualizados"] = {
244446,
},
["Plataforma: Nexo"] = {
244450,
},
["Cargar madera"] = {
244453,
258648,
268469,
329640,
},
["Plataforma: Xoroth"] = {
244454,
244455,
251144,
},
["Credit - Captain Read"] = {
244456,
},
["Interacting with Wardkeeper Malo"] = {
244461,
},
["Segamascotas 50"] = {
244466,
},
["Despedido"] = {
244474,
},
["Determinación esencial"] = {
244475,
244619,
244633,
244634,
244637,
},
["Toque anulador (DESVALORIZADO)"] = {
244478,
},
["Palma anuladora (DESVALORIZADO)"] = {
244479,
244483,
244503,
},
["Credit - Quartermaster Notley"] = {
244482,
},
["Credit - Ensign Yorrick"] = {
244484,
},
["Credit - Lieutenant Mace"] = {
244485,
},
["Instrucción de cuernoatroz - Completo"] = {
244491,
},
["Antídoto de beso de luna"] = {
244493,
244495,
244496,
247409,
},
["Grid Test"] = {
244498,
},
["Kill Credit - Training Course Complete"] = {
244499,
},
["Vínculo de Manapuf: Páramos de Poniente"] = {
244502,
},
["Vínculo de Manapuf: Cuevas de los Lamentos"] = {
244506,
},
["Hermandad de las Sargerei"] = {
244509,
},
["Ola calmante"] = {
244510,
},
["Plataforma: Rancora"] = {
244512,
244515,
251145,
},
["Plataforma: Nathreza"] = {
244513,
245055,
245060,
251146,
},
["Infestado por el Vacío"] = {
244519,
251649,
296692,
300204,
304166,
307279,
1306868,
},
["Convo - Walk Through Gate"] = {
244520,
},
["Prevención visual"] = {
244521,
},
["Vis Prevention - Cancel"] = {
244523,
},
["Tambor ceremonial"] = {
244524,
244527,
244528,
},
["Saludo de Rastakhan"] = {
244534,
258384,
},
["Conversación de aproximación al trono de Rastakhan"] = {
244535,
},
["Personaje con misión"] = {
244542,
},
["Invocar fruta espinosa"] = {
244545,
},
["Mortal Strike Test"] = {
244546,
},
["Cromi"] = {
244549,
},
["¡El futuro!"] = {
244550,
},
["Bendición de Akunda - TEMP"] = {
244553,
},
["Muerte de Restos del alma"] = {
244558,
},
["Q: 47248 Accepted"] = {
244564,
},
["Q: 47248 Objective"] = {
244565,
},
["Q: 47248 Chipped Urn"] = {
244566,
},
["Q: 47248 Weathered"] = {
244567,
},
["El amor muere completada"] = {
244568,
244569,
},
["Tambor espiritual"] = {
244573,
},
["Cosmetic - Raptor Plushie Hat DNT"] = {
244577,
},
["Succionado"] = {
244583,
248819,
327624,
327960,
392253,
1244511,
},
["Fango del Vacío"] = {
244588,
1251534,
1251533,
},
["Senda desolada"] = {
244589,
244767,
244825,
244831,
244833,
},
["Energía vil al rojo vivo"] = {
244590,
},
["Credit - Escape into Gol Inath"] = {
244592,
},
["Desafío"] = {
244594,
283789,
459803,
},
["Alma succionada"] = {
244595,
244600,
244615,
},
["Expulsión oscura"] = {
244599,
249994,
358241,
1290434,
},
["Vacío fusionado"] = {
244602,
246139,
1277350,
},
["Coalesced Void Spawn In"] = {
244603,
},
["Ryuli - Clone Prevention Aura"] = {
244604,
},
["Ryuli Area Trigger Aura"] = {
244605,
},
["[DNT] - Credit Ritualists Dead"] = {
244606,
},
["Invocar espíritu - Golpe de tambor"] = {
244609,
},
["DEBUG"] = {
244611,
},
["Llamas eternas"] = {
244612,
244613,
244661,
244664,
245153,
245211,
245277,
},
["Alzar escudo"] = {
244617,
},
["Liberar energía del Vacío"] = {
244618,
},
["Sostener arma de asta levantada"] = {
244622,
},
["Descarga cerrada"] = {
244625,
244626,
244627,
257257,
},
["Potenciación esencial"] = {
244629,
338924,
338928,
347054,
347055,
347058,
353744,
353745,
356854,
356855,
},
["Dolor ardiente"] = {
244631,
},
["Retroceder el tiempo"] = {
244632,
404070,
415562,
},
["Aplicar bálsamo"] = {
244636,
1226636,
1238193,
},
["Previsión"] = {
244642,
253728,
342968,
345324,
345345,
384861,
384862,
384863,
384864,
384865,
424293,
},
["Fixate Phase Aura"] = {
244646,
},
["Ping Player"] = {
244648,
},
["Máscara de Gee'dae"] = {
244658,
},
["Legion Cruiser Cosmetic"] = {
244660,
},
["Send Event: Alleria Appears"] = {
244662,
},
["Brasa de Azzinoth"] = {
244665,
},
["Calmando a engendro de cristal draenei"] = {
244666,
},
["Boss DEBUG Script"] = {
244669,
},
["Visión de Gee'dae"] = {
244671,
},
["Arena ralentizadora"] = {
244672,
244707,
244726,
377838,
},
["Alleria Peers into the Void"] = {
244673,
250677,
},
["Debug Weather"] = {
244674,
},
["Regreso de la oscuridad"] = {
244676,
},
["Portal de transporte"] = {
244677,
244687,
244689,
244692,
244706,
245485,
245486,
246192,
246194,
},
["Enjambre meteórico"] = {
244678,
244680,
244686,
245767,
245769,
245919,
245920,
414433,
414436,
414437,
},
["Destello ardiente"] = {
244681,
245021,
431285,
431288,
431295,
431353,
431643,
431700,
},
["[DNT] - Credit Talk To Tokka"] = {
244683,
},
["[DNT] - Credit Talk To Javani"] = {
244685,
},
["Técnica de Taeshalach"] = {
244688,
256208,
},
["Kill Credit - Inspect Abandoned Altar"] = {
244691,
},
["Despertar de las llamas"] = {
244693,
244718,
244736,
247158,
254257,
},
["Mira de artillería"] = {
244696,
},
["Acumulación de energía"] = {
244697,
280467,
280557,
280572,
382062,
396431,
404561,
408411,
408446,
409574,
409579,
422983,
440613,
445999,
464949,
1217173,
},
["Kill Credit - Inspect Naaru Figurine"] = {
244698,
},
["Teleport To Scenario DNT"] = {
244700,
},
["Kill Credit - Inspect Wall Scrawling"] = {
244701,
248862,
},
["Calming Beam Helper Version"] = {
244708,
},
["Invocar batería templeluz"] = {
244710,
255314,
255315,
},
["P'terrorala espectral"] = {
244712,
},
["Q: 47250 Accepted"] = {
244715,
244723,
},
["Portal potenciado: Rancora"] = {
244717,
246081,
246082,
},
["Cierre de Kil'jaeden"] = {
244719,
246240,
},
["AI Cast - Unlocking"] = {
244720,
244727,
244873,
244876,
},
["Expulsión umbría"] = {
244731,
244732,
1269408,
1270212,
1272074,
1286735,
1286736,
1286737,
},
["Tormento de Khaz'goroth"] = {
244733,
250333,
259066,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Luz perforadora"] = {
244738,
244739,
254302,
254303,
254312,
278236,
278237,
288488,
289128,
},
["Tormento de Norgannon"] = {
244740,
250334,
259069,
},
["Ingresar a Zo'bal"] = {
244741,
},
["Drekal está cerca"] = {
244746,
},
["Invocar a Drekal"] = {
244747,
248832,
},
["Caza de las sombras"] = {
244749,
246658,
},
["Oscuridad aullante"] = {
244751,
245538,
},
["Volar a Zul'jan"] = {
244752,
},
["Plegarias de Arkhaan"] = {
244754,
244755,
244757,
244759,
244760,
244822,
},
["Tormento de Golganneth"] = {
244756,
249793,
259070,
},
["Conversación de Gallywix y Nathanos - Zócalo"] = {
244765,
},
["Ligar el alma - Comienzo"] = {
244766,
},
["Tentáculos umbríos"] = {
244769,
1263537,
1263538,
1263539,
1268722,
},
["Invocar tentáculos"] = {
244770,
245038,
417683,
},
["Summon Tentacle Immunity"] = {
244771,
},
["Remove Summon Tentacle Immunity"] = {
244772,
},
["Corte crujiente"] = {
244776,
260651,
388897,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 01"] = {
244777,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 02"] = {
244778,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 03"] = {
244779,
},
["Area Farclip Override"] = {
244780,
245258,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 04"] = {
244781,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 01"] = {
244782,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 02"] = {
244783,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 03"] = {
244784,
},
["Guja hambrienta"] = {
244785,
257938,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 04"] = {
244786,
},
["Cabeza parlante de Rokhan"] = {
244788,
},
["Entrenamiento de cuernoatroz - Abandono de vehículo - Marcar controlador"] = {
244791,
},
["Voluntad ardiente de Taeshalach"] = {
244792,
},
["\"Tu próxima jugada\" - Abandono"] = {
244796,
},
["Crías viajeras"] = {
244797,
},
["Inferno penumbroso"] = {
244798,
244801,
},
["Reemplazo de animación - Nuevo borracho"] = {
244807,
},
["Grito de todos - Muñeco AOE"] = {
244815,
},
["Campo distorsivo"] = {
244821,
244824,
},
["Agujas"] = {
244829,
244830,
340666,
340668,
},
["Vendaval abisal"] = {
244834,
},
["Vacío pulsante"] = {
244841,
244842,
244843,
428428,
1262521,
1262522,
},
["8.0 Town Crier - Offhand Scroll"] = {
244848,
274049,
},
["8.0 Town Crier - Offhand Scroll Open"] = {
244851,
274048,
},
["Detonación cáustica"] = {
244853,
244864,
329748,
},
["Azote destrozador"] = {
244854,
244857,
244858,
},
["8.0 Carry Barrel New Anim"] = {
244863,
},
["Knockdown Area Trigger Ping Creator"] = {
244865,
},
["Knockdown Area Trigger"] = {
244866,
},
["8.0 Carry Sack New Anim"] = {
244867,
},
["Scrubbing Floor (w/ brush + bubbles)"] = {
244868,
},
["Q47529 Abandon"] = {
244871,
},
["8.0 Carry Crate New Anim"] = {
244874,
303500,
},
["Golpe hendedor"] = {
244882,
254317,
},
["Embestida temeraria"] = {
244884,
244885,
},
["Égida corrompida"] = {
244894,
254022,
},
["Visiones de la oscuridad"] = {
244895,
},
["Ritual condenado"] = {
244896,
252462,
},
["Update Interactions DNT"] = {
244897,
},
["Presencia catalizadora"] = {
244901,
244903,
},
["Emisor escudovil"] = {
244902,
255140,
},
["Activar escudo vil"] = {
244907,
},
["Óbito oscuro"] = {
244911,
244913,
244917,
},
["Succión esencial"] = {
244915,
244918,
246805,
},
["Azote del Vacío"] = {
244916,
248733,
255284,
429728,
1264576,
1264581,
1264583,
1271976,
1272295,
1280326,
},
["Conversación: En las dunas"] = {
244919,
246649,
246651,
246652,
246665,
280354,
},
["Hellfire Rune Visual"] = {
244921,
},
["Umbral Lasher Base Visual"] = {
244924,
},
["Envoltura de sedavil"] = {
244926,
244942,
244946,
244948,
244949,
244952,
},
["Distorsión del Vacío"] = {
244934,
244940,
1242840,
1282348,
},
["Invocar tentáculos potenciados"] = {
244943,
245037,
},
["Invocar piromántico"] = {
244944,
},
["Invocar defensor"] = {
244947,
318031,
},
["Entrada grandiosa"] = {
244950,
330708,
330709,
454769,
},
["Muro gemebundo"] = {
244953,
244954,
244955,
245001,
},
["Contador de refuerzos"] = {
244958,
},
["Planicies Reptantes"] = {
244960,
244961,
},
["Peregrinación de almas"] = {
244963,
},
["Arrastrando vagón"] = {
244964,
},
["Núcleo del vacío"] = {
244965,
},
["Consumo sombrío"] = {
244966,
},
["Invocar Núcleo del vacío"] = {
244967,
},
["Sumisión a la oscuridad"] = {
244968,
},
["Entregado al Vacío"] = {
244970,
},
["Orbe de almas"] = {
244977,
},
["Alma absorbida"] = {
244978,
},
["Mounting Check Aura"] = {
244981,
},
["Habilitar talentos de JcJ"] = {
244983,
},
["Azerite Credit"] = {
244990,
},
["Plant Bomb Trigger"] = {
244995,
246354,
246355,
246356,
},
["Kill Bat Trigger"] = {
244997,
},
["Plantar anulación de bomba"] = {
245003,
},
["Activación de tentáculo del vacío"] = {
245006,
},
["¡Resbalón!"] = {
245008,
},
["Cáscara resbalosa"] = {
245009,
245012,
},
["Alma de la Hoja de las sombras"] = {
245011,
247509,
},
["Equilibrio del maestro cervecero"] = {
245013,
},
["Elección loa de Nazmir"] = {
245019,
},
["Invocación sombría"] = {
245020,
},
["Restos ardientes"] = {
245022,
245023,
326456,
},
["Fuego fulminante"] = {
245027,
245033,
245085,
245103,
245292,
347928,
353513,
353514,
353515,
466990,
466991,
},
["Aglomeración del Vacío"] = {
245028,
249346,
},
["Acordes extasiantes"] = {
245031,
245032,
245140,
},
["Extasiado"] = {
245034,
288933,
},
["Invocar brasa"] = {
245042,
245056,
245057,
},
["Blood Dissolve In"] = {
245044,
},
["Explosión oscura potenciada"] = {
245045,
},
["Cosmetic - Raptor Eating - DNT"] = {
245047,
},
["Sanar grifo"] = {
245048,
},
["Crear libro de códigos del Ejército de la Luz"] = {
245051,
},
["Llamado de las sombras"] = {
245052,
245054,
331993,
},
["Crear segunda misiva"] = {
245053,
},
["Destrucción oscura"] = {
245059,
245064,
341865,
},
["Fanático casual"] = {
245063,
},
["Fan leal"] = {
245065,
},
["Fan incondicional"] = {
245066,
},
["Estela de sombras"] = {
245069,
245083,
245087,
329841,
329845,
},
["Penumbra famélica"] = {
245075,
},
["Cicatriz sombría"] = {
245077,
245100,
245149,
245151,
},
["Portal: Templo Oscuro"] = {
245079,
245111,
245173,
245411,
},
["Retirar vagón de pilluelos"] = {
245084,
},
["Spawn Cosmetics"] = {
245088,
263443,
295107,
297562,
301016,
302083,
345265,
346791,
},
["Ola arcana"] = {
245090,
1239716,
},
["Water Boss Cosmetic"] = {
245091,
},
["Polvoriento"] = {
245092,
},
["Ola demoníaca"] = {
245095,
},
["Liberación de espíritu"] = {
245096,
254041,
},
["Fan número uno"] = {
245102,
},
["Cúmulo sombrío"] = {
245104,
245118,
},
["Salto rockero"] = {
245105,
246701,
246702,
470094,
470095,
470099,
470100,
},
["Desfasaje"] = {
245106,
245107,
245109,
245390,
346613,
346614,
1223215,
1223229,
1223231,
1223255,
1223256,
1223303,
1223309,
1223377,
1223411,
1234796,
1234814,
1234818,
1242880,
},
["Embate devastador"] = {
245108,
447204,
447232,
447243,
1233583,
},
["[DNT]Conversation - Post Fight With Jhasan"] = {
245110,
},
["[DNT] - Credit Rescue Mutumba"] = {
245112,
},
["Sangrevil"] = {
245114,
},
["Ruptura ruin"] = {
245115,
},
["Recibiendo mensaje"] = {
245120,
},
["Explosión entrópica"] = {
245121,
246638,
253290,
371823,
371826,
1269378,
},
["Abandon - Q47241 - 47244"] = {
245122,
},
["Selector de cañón"] = {
245124,
},
["Transformar cañón invisible"] = {
245125,
},
["De pie, antaen"] = {
245132,
},
["Tromba de arena"] = {
245141,
},
["Tesoro maldito de Zem'lan"] = {
245147,
},
["En la multitud"] = {
245148,
},
["¡Qué bien!"] = {
245152,
},
["¡Oh sí!"] = {
245154,
},
["¡Guooooo!"] = {
245155,
},
["Luz siempreardiente"] = {
245157,
},
["Kill Credit TK Lahzarrun"] = {
245158,
},
["Mina entrópica"] = {
245159,
245161,
245304,
257262,
},
["Bajo"] = {
245160,
},
["Penumbra opresiva"] = {
245163,
245240,
},
["Fragmento de desesperación"] = {
245164,
245165,
245177,
1261647,
},
["Set Vignette Record Override Points DNT"] = {
245171,
},
["Invocar faro disruptor"] = {
245174,
255147,
},
["Haz de Vacío"] = {
245175,
250591,
287229,
302633,
304214,
304215,
304216,
311338,
311363,
311366,
312597,
413431,
431633,
443925,
1220961,
1220970,
1220984,
1224352,
1237252,
1242831,
1242832,
1266026,
},
["Apertura de grieta del Vacío"] = {
245176,
},
["Desesperación en erupción"] = {
245178,
},
["Intro Convo DNT"] = {
245182,
},
["En Reposo del Dragón"] = {
245183,
},
["Crash Targeting Aura"] = {
245187,
},
["Crear cáscara resbalosa"] = {
245195,
},
["Cielo del Vacío"] = {
245196,
1296936,
},
["Void Tendrils 01"] = {
245197,
},
["Void Tendrils 02"] = {
245198,
},
["Zambullida de fuego solar"] = {
245199,
251219,
},
["Marcar Mace"] = {
245201,
},
["Void Tendrils 03"] = {
245202,
},
["Void Tendrils 04"] = {
245203,
},
["Cruce"] = {
245205,
245213,
250841,
},
["Exterminación abisal"] = {
245206,
},
["Attack2H"] = {
245207,
},
["Send Portal Open Event"] = {
245209,
},
["Dummy Ping Boss"] = {
245210,
},
["Boss Stalker Transform"] = {
245212,
},
["Q: 47248 Battered"] = {
245214,
},
["Crash Targeting Aura (No Players)"] = {
245216,
},
["Q: 47248 Broken Urn"] = {
245217,
},
["Q: 47248 Dusty Urn"] = {
245220,
},
["Cannon Shield State"] = {
245222,
},
["Q: 47248 Waterlogged"] = {
245223,
},
["Tomar el control"] = {
245227,
245229,
},
["Ligar al alma - Mambu"] = {
245232,
},
["Ligar al alma - Gee'dae"] = {
245233,
},
["Desde el Vacío"] = {
245235,
245236,
247911,
},
["Void Despair Visual Aura"] = {
245238,
},
["Resto de angustia"] = {
245241,
245242,
245244,
249057,
249058,
1263543,
1263544,
1263545,
},
["Resonancia oscura"] = {
245246,
245247,
245487,
307357,
343089,
},
["Cancelar caminata del Vacío"] = {
245248,
253034,
},
["La hora del té"] = {
245251,
},
["Kill Credit: Any Cannon Destroyed"] = {
245252,
255261,
255262,
},
["Palidez letal"] = {
245255,
},
["Cólera del profeta"] = {
245262,
246222,
},
["Cosechando..."] = {
245269,
},
["Controlador visual de Mace"] = {
245273,
},
["Cancelar controlador visual de Mace"] = {
245274,
},
["Trampa de vacío"] = {
245278,
245873,
246027,
},
["Credit - Crossbows Active"] = {
245279,
},
["Colapso del Vacío"] = {
245280,
245282,
245347,
267008,
306881,
307632,
309466,
309771,
329569,
1228052,
},
["Cromi JR: Todas las conversaciones escuchadas"] = {
245283,
},
["Pico de minería"] = {
245284,
},
["Aniquilación potenciada"] = {
245287,
245288,
245354,
1294639,
1294641,
},
["Exterminación potenciada"] = {
245294,
},
["Hervor de sombras"] = {
245295,
255223,
},
["Event - Guards Attack"] = {
245297,
},
["Forma arcana"] = {
245299,
245300,
1244364,
},
["Tempestad abrasadora"] = {
245301,
246014,
254653,
256225,
},
["Create Arena Trigger"] = {
245306,
265940,
},
["Tormenta de oscuridad"] = {
245307,
245337,
245350,
245444,
252861,
252919,
253020,
254018,
254574,
255232,
},
["Sospechoso"] = {
245308,
309746,
338580,
},
["Sirviendo té"] = {
245309,
},
["Pedestal GDI - Vendedor de paño"] = {
245311,
},
["Q: 47248 Ancient Urn"] = {
245313,
},
["Bomba de fuego"] = {
245316,
256375,
256377,
256381,
256639,
257006,
257008,
263167,
263176,
263177,
263178,
263179,
263378,
266151,
266152,
266153,
270956,
270958,
273479,
273485,
273495,
314806,
314807,
415045,
415046,
455052,
460595,
1214352,
1214355,
1214357,
1214364,
1216978,
1216979,
1216980,
1217123,
1284577,
1297673,
},
["Q: 47248 Guranteed Urn"] = {
245318,
},
["Pedestal GDI - Vendedor de cuero"] = {
245320,
},
["Pedestal GDI - Vendedor de malla"] = {
245321,
},
["Pedestal GDI - Vendedor de placa"] = {
245322,
},
["Pedestal GDI - Vendedor de abalorio"] = {
245323,
},
["Pedestal GDI - Vendedor de accesorios"] = {
245324,
},
["Pedestal GDI - Vendedor de legendarios"] = {
245326,
},
["La leyenda del hada y el mago"] = {
245327,
},
["Alteración abisal"] = {
245332,
1223426,
},
["Aparición - Fingir muerte"] = {
245333,
},
["Escudo de orbe vil"] = {
245334,
},
["Bombardeo sagrado"] = {
245335,
245336,
},
["Pedestal GDI - Vendedor de reliquias"] = {
245339,
},
["Pedestal GDI - Vendedor general"] = {
245340,
},
["Pedestal GDI - Vendedor de encantamiento"] = {
245341,
},
["Feed Moonkin Hatchling (Visual)"] = {
245342,
},
["Feed Moonkin Hatchling (Visual - Poo)"] = {
245345,
},
["Concentración titánica"] = {
245346,
245704,
245825,
251086,
},
["Pulso titánico"] = {
245348,
245349,
},
["Ancient Troll Spirit - Visual"] = {
245352,
},
["Pedestal GDI - Vendedor de niveles"] = {
245353,
},
["Secuelas del rebanacabezas Jo"] = {
245356,
},
["Desesperación creciente"] = {
245360,
245362,
329619,
329623,
336182,
},
["Pozo del Vacío"] = {
245361,
245365,
245373,
},
["Gran tromba"] = {
245366,
245368,
},
["Recoger alebrilla"] = {
245367,
246096,
340097,
},
["Estandarte secundario"] = {
245369,
},
["Cresta Caída Oscura"] = {
245370,
245371,
250546,
250547,
},
["Mod para Artefacto de cronoviaje"] = {
245372,
},
["Blood Spirit Cosmetic Spell with Hover"] = {
245374,
},
["Haz de mojo"] = {
245375,
},
["Haz de barrera de mojo"] = {
245378,
},
["Activador de acercamiento de bote"] = {
245380,
},
["Precisión de Flynn"] = {
245381,
245619,
},
["Oscura oscuridad"] = {
245386,
},
["Cuchilla tóxica"] = {
245388,
245389,
257281,
257282,
},
["Lamento de los Naaru"] = {
245393,
245396,
248535,
},
["¡Marcado para atacar!"] = {
245398,
},
["¡Al ataque!"] = {
245399,
245400,
277702,
292151,
292154,
354339,
392274,
392290,
392428,
392431,
392433,
432511,
444424,
459920,
461409,
1233584,
1239678,
1253137,
1253138,
1262291,
1295669,
},
["Credit - Captain Denholm"] = {
245401,
},
["Conversation - Enter Drustvar"] = {
245407,
},
["Destruyendo jarra de almas"] = {
245409,
},
["Invocar controlador de entrenamiento"] = {
245427,
},
["Patch - Mod Aura Vision - Quest Zone-Specific 1"] = {
245428,
},
["Maintain Controller Bunny"] = {
245429,
},
["Hechizo canalizado (plantilla)"] = {
245430,
},
["Parche - En pie"] = {
245432,
},
["Invocar combate 1 - Puerta de entrada"] = {
245433,
},
["Cancel Aura and Update Phase"] = {
245434,
},
["Abrir combate 1 - Puerta de entrada"] = {
245435,
},
["Invocar combate 1 - Puerta de salida"] = {
245436,
},
["Señal de nave"] = {
245437,
},
["Prayer of Healing (Sarah's Precast Missile Test)"] = {
245438,
245448,
},
["Estado de falla del Vacío"] = {
245439,
},
["Billboard - JR"] = {
245441,
},
["Conversation - Billboard"] = {
245443,
},
["Torre infernal 1"] = {
245447,
},
["Invocar demosaurio"] = {
245450,
267282,
},
["Prayer of Mending"] = {
245451,
245452,
245453,
},
["Curso de entrenamiento - Marcar demosaurio y adiestradores"] = {
245454,
},
["Disipar acción"] = {
245455,
},
["Lanzar trampa de escarcha"] = {
245456,
245457,
},
["Trampa de escarcha"] = {
245459,
252265,
252266,
282410,
282414,
341919,
341920,
341922,
341923,
},
["Invocar adiestrador 1"] = {
245460,
},
["Invocar adiestrador final"] = {
245461,
},
["Invocar adiestrador 3"] = {
245462,
},
["Presentando ofrenda al loa rana"] = {
245464,
},
["Buscando a Zulsan"] = {
245465,
},
["Zulsan invocado"] = {
245466,
},
["Máscara espiritual"] = {
245469,
248675,
},
["Montículo de arena"] = {
245476,
280298,
280357,
280414,
280471,
},
["Conversación de introducción de Aegwynn"] = {
245480,
},
["Experimentación oscura"] = {
245483,
252680,
252681,
252683,
252684,
252685,
},
["[DNT] Frog Loa Offering Event Tracking Aura"] = {
245488,
},
["La sombra se disuelve en (Lento)"] = {
245490,
},
["Liberar alebrillas"] = {
245491,
},
["Pedestal GDI - Vendedor de piedra angular"] = {
245492,
},
["Haz etéreo"] = {
245493,
461141,
1227305,
1227306,
1245450,
},
["Evento de ofrenda fallido"] = {
245494,
},
["Trigger Remove Stack of Throw Meat"] = {
245496,
},
["Trigger Remove Stack of Release Glowflies"] = {
245497,
},
["Colisión dracónica"] = {
245501,
245503,
},
["Remove Stack of Offering Event Aura"] = {
245502,
},
["Sombras aullantes"] = {
245504,
249212,
},
["Big Water Bubbles Aura"] = {
245506,
},
["Relámpago - Atrapado"] = {
245507,
},
["Infernal Tower Visual"] = {
245508,
},
["Vacío corruptor"] = {
245510,
246591,
246592,
249077,
254614,
284395,
},
["Poderío umbrío"] = {
245512,
245517,
245519,
1229084,
},
["Eyección de cañón exterminador"] = {
245515,
},
["Restablecer encuentro"] = {
245516,
},
["Update Phase - Delay 10s"] = {
245521,
},
["Niebla entrópica"] = {
245522,
254613,
1232287,
},
["Canto"] = {
245524,
},
["Eyección de cañón aniquilador"] = {
245527,
},
["[DNT] Trigger Remove Meat"] = {
245528,
},
["[DNT] Trigger Remove Flies"] = {
245529,
},
["Update Phase - SendEvent + UpdatePhase"] = {
245531,
},
["Cosmetic Transform"] = {
245534,
253847,
253853,
},
["Aura exánime"] = {
245535,
},
["Desinvocar escolta"] = {
245536,
},
["Forjar cristal de almas"] = {
245537,
},
["Interacción con Cromi OK"] = {
245539,
},
["Adaptación vil"] = {
245542,
},
["Pedestal GDI - PNJ de teletransporte"] = {
245545,
},
["50,000 de oro"] = {
245547,
},
["Pedestal GDI - Vendedor de oro"] = {
245548,
},
["[DNT] Summon a Bunch of Glowflies"] = {
245553,
},
["[DNT] Trigger Throw Meat Visual"] = {
245554,
},
["[DNT] Throw Meat Visual"] = {
245555,
},
["Abrir combate 1 - Puerta de salida"] = {
245560,
},
["Golpe agresivo"] = {
245561,
},
["Cola para cronoviaje: Templo Oscuro"] = {
245562,
},
["Mordida juguetona"] = {
245563,
},
["Machacar a Reade"] = {
245564,
},
["Combate cercano 1 - Puerta de entrada"] = {
245567,
},
["Krokuun"] = {
245568,
245569,
},
["Llegada de faro templeluz"] = {
245570,
},
["Machacar a otros"] = {
245576,
},
["Aura de Señor del terror"] = {
245577,
},
["Aura de sátiro"] = {
245578,
},
["Aura de dios del vacío"] = {
245579,
},
["Aura de verificación de jugador"] = {
245580,
},
["Llamas de Taeshalach"] = {
245581,
245582,
245583,
},
["Difusión del Vacío"] = {
245584,
245585,
249078,
249079,
254615,
254616,
},
["Teletransporte: Regreso a Karazhan"] = {
245588,
},
["Combate cercano 1 - Puerta de salida"] = {
245589,
},
["Destripamiento energético"] = {
245591,
},
["AI Regen / Crit"] = {
245594,
264071,
281824,
284397,
292578,
292657,
292758,
292780,
295235,
295334,
296952,
297414,
420130,
420181,
430526,
472912,
},
["Pyresoul Rune Visual"] = {
245596,
},
["Cañón piroalma"] = {
245598,
},
["Colapso implosivo"] = {
245599,
245602,
},
["Agresión acelerada"] = {
245600,
247750,
247760,
247902,
247904,
},
["Descarga umbría"] = {
245601,
249350,
254621,
448912,
1221207,
1236186,
1237745,
1242824,
1246881,
1259227,
1262510,
1263264,
1271094,
1275583,
1277360,
},
["Determinación de dragón"] = {
245604,
},
["Dummy AoE"] = {
245606,
258472,
273517,
},
["Cronocarisma - Pasivo"] = {
245607,
},
["Cubrir hechizo"] = {
245608,
250053,
250055,
250057,
250059,
254449,
255054,
255132,
256868,
273838,
283879,
296098,
296427,
307173,
314705,
},
["Broken Shore Treasure Daily [DNT]"] = {
245609,
},
["Monedas de aire"] = {
245616,
245645,
},
["Isla completa"] = {
245618,
},
["Encarcelamiento de sangre"] = {
245620,
},
["Techo - Descenso arácnido"] = {
245624,
},
["Sable giratorio"] = {
245627,
245629,
245630,
245634,
246486,
},
["Llama desenfrenada"] = {
245631,
245632,
246060,
},
["Cosmetic - Question Mark White"] = {
245633,
},
["Equipo púrpura de la Alianza"] = {
245635,
},
["Absuelto"] = {
245637,
},
["Combo de shurikens"] = {
245639,
245640,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
