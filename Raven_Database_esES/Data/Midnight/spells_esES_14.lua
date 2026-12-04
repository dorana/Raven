local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["Huesos huecos"] = {
343221,
},
["Llamada del Rey del Sol"] = {
343222,
},
["Transfusión estigia"] = {
343224,
343613,
},
["Tótem Elemental de Fuego"] = {
343226,
},
["Paseo tranquilo"] = {
343227,
343234,
346704,
},
["Taxi azul"] = {
343229,
343254,
345938,
},
["Faltriquera ósea con resorte"] = {
343231,
},
["Triturar mejorado"] = {
343232,
},
["Remanente estigio"] = {
343236,
343623,
},
["Llagas de veneno hirviente"] = {
343237,
},
["Inflamación explosiva"] = {
343239,
},
["Rabia: Despedazar"] = {
343240,
},
["Medicina silvestre"] = {
343242,
384784,
},
["Proyección útil"] = {
343243,
},
["Disparos alteradores"] = {
343244,
459976,
},
["Inyectores de veneno de respaldo"] = {
343245,
},
["Escapada de la realidad"] = {
343249,
343250,
343539,
343543,
394110,
394112,
},
["Acometida envenenada"] = {
343251,
},
["Lanzador de Matanza"] = {
343255,
343256,
},
["Capítulo final"] = {
343258,
},
["Maldraxxus"] = {
343261,
343262,
343263,
343264,
343265,
343266,
343267,
343268,
343269,
},
["Botín del Pecado"] = {
343270,
},
["Abominación - Visual - Atrezo - Paquete de peste"] = {
343277,
},
["Abominación - Visual - Atrezo - Sombrero de mago"] = {
343284,
},
["Mesa de té"] = {
343286,
},
["Devorar rata de Las Fauces"] = {
343297,
},
["Antagonizar"] = {
343298,
343299,
},
["Estado de alma voladora"] = {
343300,
},
["Alas de granito"] = {
343302,
},
["Carta dictada"] = {
343305,
},
["Light Reading [DNT]"] = {
343307,
351175,
},
["Escudo sanguino"] = {
343309,
},
["Destrucción sanguina"] = {
343313,
},
["Despertar piedra"] = {
343314,
343315,
345308,
345309,
345310,
345311,
},
["Maldición de Hargitas"] = {
343316,
343317,
343318,
},
["Maldición de Caramain"] = {
343320,
343321,
},
["Maldición de Moldovaak"] = {
343322,
343323,
343324,
},
["Maldición de Sindrel"] = {
343325,
343326,
},
["¡Yo hambre!"] = {
343356,
},
["Empujón gaseoso"] = {
343357,
343358,
},
["Vapores gaseosos"] = {
343359,
},
["Golpes pútridos"] = {
343360,
343362,
},
["Preparar a Lia"] = {
343363,
},
["Horrores voraces"] = {
343365,
343367,
343368,
344761,
344762,
344764,
},
["Retirar dragador"] = {
343373,
348799,
},
["Presencia del rey"] = {
343376,
},
["Látigos con pinchos"] = {
343377,
},
["Cronómetro calibrado milimétricamente"] = {
343378,
},
["Dolor prolongado"] = {
343379,
},
["Vial de veneno sediento"] = {
343380,
},
["Bolsa de viales organizada"] = {
343381,
},
["Armamento de encaje sombrío"] = {
343382,
343383,
},
["Jaula de ánima desbordante"] = {
343385,
343387,
343388,
},
["Escarpines silenciosos"] = {
343389,
343390,
343391,
},
["Rastro de capa centelleante"] = {
343392,
343439,
},
["Rasgar ánima"] = {
343393,
343397,
},
["Corazón de una gárgola"] = {
343399,
343401,
},
["Tejer piedras"] = {
343400,
},
["Juego de té de sinvyr"] = {
343403,
},
["Soportar el trabajo"] = {
343404,
343405,
347523,
},
["Placas de armadura caninas"] = {
343406,
343407,
},
["Presteza del mensajero"] = {
343408,
343409,
},
["Desatar la tormenta de huesos"] = {
343411,
},
["Cortes arrepentidos"] = {
343412,
343413,
343414,
343437,
343438,
},
["¡Te sientes veloz!"] = {
343440,
},
["Semilla con resplandor tenue"] = {
343441,
},
["Chal de prisma envuelto"] = {
343442,
343444,
},
["¡Te sientes invulnerable!"] = {
343443,
},
["¡Te sientes ágil!"] = {
343445,
},
["Mezcla de mercurio"] = {
343446,
},
["¡Sintiéndose fuerte!"] = {
343447,
},
["¡Te sientes GRANDE!"] = {
343448,
},
["Envolturas de potencial fluido"] = {
343449,
347525,
},
["Arenas de somnolencia cargadas de terror"] = {
343450,
343779,
},
["Destripadores de venas"] = {
343451,
343770,
},
["Metrónomo amortiguado"] = {
343452,
343782,
},
["Lanzar una semilla con resplandor tenue"] = {
343453,
343457,
},
["Cadenas de armas celestiales"] = {
343454,
},
["Nudillazos cortantes"] = {
343456,
},
["Borceguíes de sílfide"] = {
343458,
},
["Balanza de orden"] = {
343461,
343825,
},
["Pisotones escalonados"] = {
343468,
},
["Escudo triturahuesos"] = {
343470,
344423,
},
["Llamada de Cromi"] = {
343485,
343486,
},
["Sombra rencorosa"] = {
343488,
343491,
},
["Proyección defensiva"] = {
343500,
},
["Ataduras incorpóreas"] = {
343501,
},
["Tormentosa"] = {
343516,
343517,
343520,
343522,
343533,
343732,
343733,
344429,
},
["Aquilon endurecido por la batalla"] = {
343550,
},
["Maldad insaciable"] = {
343553,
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
["Resonancia restauradora"] = {
343580,
},
["Teletransporte fuera de la necrópolis"] = {
343585,
},
["Blandiendo hacha"] = {
343592,
343596,
343598,
343600,
343602,
},
["Invocar garza subyugada"] = {
343595,
},
["Ráfaga estigia"] = {
343604,
343605,
1302487,
1302489,
},
["Activar runa"] = {
343609,
},
["Runa cruel"] = {
343611,
343612,
343615,
},
["Lamento estigio"] = {
343625,
343633,
},
["Rebuscar tela de las Tierras Sombrías"] = {
343634,
},
["Reprimenda cruel"] = {
343636,
},
["Misil de invocar a Valis"] = {
343637,
},
["Llegada cruel"] = {
343638,
},
["Solsticio"] = {
343647,
343648,
},
["Armonía celestial"] = {
343655,
1242405,
},
["Marca del artesano novato"] = {
343659,
343660,
343661,
343662,
343675,
343680,
343686,
343693,
},
["Rajar en cadena"] = {
343664,
},
["Alzar estandarte"] = {
343666,
344444,
},
["Frenesí de conquistador"] = {
343672,
},
["Maestría: Tejedura de las Sombras"] = {
343690,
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
["Lamento del heraldo"] = {
343705,
},
["Pena sobrecogedora"] = {
343706,
343709,
343710,
},
["Armonizar almas"] = {
343707,
},
["Descarga deprimente"] = {
343716,
},
["Mejor colega de Cabeza Pétrea"] = {
343719,
},
["Presagista de la humildad"] = {
343720,
},
["Juicio definitivo"] = {
343721,
343723,
},
["Lecciones aprendidas"] = {
343728,
},
["Reflexión interna"] = {
343729,
},
["Aliento reconfortante"] = {
343737,
},
["Rastreando suministros de cocina"] = {
343740,
},
["Brebaje purificador mejorado"] = {
343743,
},
["Sorpresa de plátano"] = {
343745,
},
["Respiradero de contención"] = {
343748,
347066,
347093,
},
["Chef de mente abierta"] = {
343756,
},
["Fallecimiento súbito"] = {
343769,
423136,
429844,
},
["Invitación: Choofa"] = {
343780,
},
["Invitación: gran maestro Vole"] = {
343781,
},
["Piedra de caída eterna"] = {
343788,
343789,
348722,
},
["Nube de plumas"] = {
343790,
343791,
343792,
},
["Viento embotellado"] = {
343793,
343794,
},
["Envolturas de muñecas del maestro zen"] = {
343795,
343796,
},
["Ánima concentrada de vida"] = {
343816,
},
["Talismán de invierno eterno"] = {
343817,
},
["Lazo celestial"] = {
343822,
343823,
343824,
},
["Tirar hacia abajo"] = {
343826,
404256,
404257,
404258,
},
["Gelatina fétida"] = {
343827,
},
["Hoja de gran peso"] = {
343828,
},
["Agarre dominante"] = {
343830,
},
["Misión del mundo completada - Alquimia de Ardenweald"] = {
343837,
},
["Mezcolanza"] = {
343839,
},
["Misión del mundo completada - Alquimia de Bastión"] = {
343841,
},
["Misión del mundo completada - Alquimia de Maldraxxus"] = {
343843,
},
["Misión del mundo completada - Alquimia de Revendreth"] = {
343844,
},
["Misión del mundo completada - Herrería de Bastión"] = {
343845,
},
["Misión del mundo completada - Herrería de Maldraxxus"] = {
343846,
},
["Misión del mundo completada - Herrería de Revendreth"] = {
343847,
},
["Misión del mundo completada - Herrería de Ardenweald"] = {
343848,
},
["Misión del mundo completada - Cocina de Revendreth"] = {
343849,
},
["Misión del mundo completada - Cocina de Bastión"] = {
343850,
},
["Misión del mundo completada - Cocina de Maldraxxus"] = {
343851,
},
["Misión del mundo completada - Cocina de Ardenweald"] = {
343852,
},
["Misión del mundo completada - Encantamiento de Bastión"] = {
343853,
},
["Misión del mundo completada - Encantamiento de Maldraxxus"] = {
343854,
},
["Misión del mundo completada - Encantamiento de Revendreth"] = {
343855,
},
["Misión del mundo completada - Encantamiento de Ardenweald"] = {
343856,
},
["Misión del mundo completada - Ingeniería de Ardenweald"] = {
343857,
},
["Misión del mundo completada - Ingeniería de Bastión"] = {
343858,
},
["Misión del mundo completada - Ingeniería de Maldraxxus"] = {
343859,
},
["Misión del mundo completada - Ingeniería de Revendreth"] = {
343860,
},
["Misión del mundo completada - Inscripción de Revendreth"] = {
343861,
},
["Misión del mundo completada - Inscripción de Maldraxxus"] = {
343862,
},
["Misión del mundo completada - Inscripción de Bastión"] = {
343863,
},
["Misión del mundo completada - Inscripción de Ardenweald"] = {
343864,
},
["Misión del mundo completada - Joyería de Revendreth"] = {
343866,
},
["Misión del mundo completada - Joyería de Maldraxxus"] = {
343867,
},
["Misión del mundo completada - Joyería de Bastión"] = {
343869,
},
["Misión del mundo completada - Joyería de Ardenweald"] = {
343870,
},
["Misión del mundo completada - Peletería de Revendreth"] = {
343871,
},
["Misión del mundo completada - Peletería de Maldraxxus"] = {
343872,
},
["Misión del mundo completada - Peletería de Bastión"] = {
343873,
},
["Misión del mundo completada - Peletería de Ardenweald"] = {
343874,
},
["Misión del mundo completada - Sastrería de Revendreth"] = {
343875,
},
["Misión del mundo completada - Sastrería de Maldraxxus"] = {
343876,
},
["Misión del mundo completada - Sastrería de Bastión"] = {
343877,
},
["Misión del mundo completada - Sastrería de Ardenweald"] = {
343878,
},
["Rasgadura dentada"] = {
343881,
},
["Aluvión odioso"] = {
343893,
343894,
},
["Almamácula"] = {
343895,
},
["Efigie almamácula"] = {
343898,
},
["Su ojo atento"] = {
343922,
},
["Vínculo de piedra del pecado"] = {
343960,
344354,
344355,
344356,
},
["Vínculo de Val'kyr"] = {
343963,
345928,
345929,
345930,
},
["Efectos mortales"] = {
343969,
343970,
343993,
},
["Congelado en el sitio"] = {
343980,
1265778,
},
["Llenado de barra de empuje"] = {
343991,
344085,
344105,
344187,
},
["Perforar carne"] = {
344003,
344004,
346305,
465261,
465370,
},
["Enseñar nodo de taxi: Reposo del Héroe"] = {
344010,
},
["Cohete prestado"] = {
344032,
},
["Cohete prestado de Tragonublo"] = {
344034,
},
["Armadura de batalla de elegido"] = {
344051,
},
["Vínculo fortalecido"] = {
344052,
344053,
344057,
344059,
344060,
344061,
344068,
344069,
344070,
344072,
344073,
344074,
344076,
344077,
344078,
344079,
344080,
344081,
344087,
344088,
344089,
344090,
344091,
344093,
353870,
353871,
353886,
353887,
354025,
354026,
354129,
354130,
354195,
354196,
354204,
354205,
354252,
354253,
354257,
354258,
},
["Activador de pena vagabunda"] = {
344055,
},
["[DNT] Ping Andira"] = {
344058,
},
["Pincho glotón"] = {
344063,
344153,
344154,
344155,
344158,
},
["Ataduras reforzadas"] = {
344066,
},
["Runas volátiles"] = {
344075,
},
["Sombrero de Dundae"] = {
344095,
},
["Conjunto de velas encantadoras"] = {
344096,
},
["Piojos de cadáver adiestrados"] = {
344097,
},
["Evento de pesca"] = {
344098,
},
["Gorro de chef"] = {
344100,
},
["Sombrero de huevo"] = {
344101,
},
["Sombrilla festiva"] = {
344107,
},
["Equipo de pesca"] = {
344108,
},
["Barril de peces"] = {
344110,
},
["Reacción sináptica"] = {
344117,
344118,
},
["Hoja presta poderosa"] = {
344128,
344130,
},
["Contención de babosas contagiosas"] = {
344147,
},
["Fórmula purificadora"] = {
344148,
344149,
344150,
},
["Vuelo a Calcis"] = {
344160,
},
["Vuelo a la Caldera de Zovaal"] = {
344161,
350396,
},
["Vuelo al Crisol"] = {
344165,
},
["Pedestal de camino de falla"] = {
344169,
},
["Fatiga de falla"] = {
344171,
},
["Grisgrís falso"] = {
344177,
},
["Honor y conquista"] = {
344182,
},
["Nivel 60"] = {
344202,
},
["Impacto de glóbulo"] = {
344203,
},
["Polilla de alivio"] = {
344205,
},
["Infusión consuntiva"] = {
344221,
344225,
344227,
344229,
},
["Can de guerra ligado a la batalla"] = {
344228,
},
["Añada sanguina"] = {
344231,
344232,
},
["Espejo vinculado al maná"] = {
344243,
344244,
344245,
},
["Sombras torvas"] = {
344313,
344315,
344830,
345556,
345557,
345558,
},
["Poción de velocidad de psicopompo"] = {
344314,
344316,
},
["Represalia funesta"] = {
344317,
344318,
},
["Glifo del camaleón presto"] = {
344335,
344336,
},
["El camaleón presto"] = {
344337,
},
["Glifo del camaleón acuático"] = {
344338,
344340,
},
["El camaleón acuático"] = {
344339,
},
["Glifo del camaleón aéreo"] = {
344341,
344342,
},
["El camaleón aéreo"] = {
344343,
},
["Centinela testarudo"] = {
344345,
347673,
},
["Plumas engrasadas"] = {
344350,
},
["Pulso de espíritu"] = {
344351,
},
["Polvo de serenidad"] = {
344353,
},
["Malicia antinatural"] = {
344358,
389811,
},
["Artes ancestrales"] = {
344359,
1268932,
1268936,
1268939,
1269163,
1269579,
1269584,
1269592,
},
["Siguiente planta"] = {
344367,
344368,
344369,
344370,
344371,
344372,
344373,
344374,
344605,
344728,
344842,
348341,
348342,
348343,
348344,
348345,
348346,
348347,
348348,
348690,
348951,
348952,
350338,
350660,
352019,
352021,
352022,
352023,
352025,
352026,
352028,
352029,
352030,
352031,
352032,
352034,
352035,
352036,
352038,
352039,
352040,
352041,
352042,
352043,
352044,
352045,
352046,
352048,
357742,
359580,
359630,
359631,
359632,
359633,
359634,
359635,
361867,
361870,
361871,
361872,
361874,
361875,
361876,
361877,
362232,
362236,
362237,
362238,
362239,
362240,
362241,
362242,
362243,
362244,
362245,
362246,
362247,
362248,
362249,
362250,
362251,
362252,
362253,
362254,
362255,
362256,
362257,
362258,
363788,
367372,
},
["Resolución del liberador"] = {
344395,
},
["Dar parasol"] = {
344406,
352284,
},
["Can de sombras embridado"] = {
344410,
},
["Llamar a los atormentados"] = {
344411,
346487,
},
["Cámara de la Enjuiciadora"] = {
344420,
351743,
},
["Cenizas posadas"] = {
344428,
},
["Lanzar cenizas"] = {
344430,
},
["Tormento gorgoano"] = {
344431,
358325,
},
["A tu servicio"] = {
344432,
},
["Impacto de cenizas"] = {
344433,
},
["Tormento gemebundo"] = {
344435,
},
["Tormento de erosión de recuerdos"] = {
344436,
},
["Extracción de recuerdos"] = {
344440,
},
["Escoria de alma"] = {
344449,
344458,
344460,
344462,
},
["Tejido de sombras"] = {
344471,
},
["Poder puro"] = {
344472,
346380,
},
["Player Is Near Forge of Bonds [DNT]"] = {
344476,
},
["Disipar visión"] = {
344490,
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
["Rastro del lado del cliente"] = {
344517,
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
["Edicto de los Eternos"] = {
344530,
344532,
344536,
344537,
},
["Poliedro polimórfico"] = {
344531,
},
["Olfato agudizado"] = {
344533,
},
["Etiqueta venthyr"] = {
344551,
},
["Protocolos maldraxxi"] = {
344555,
},
["Protocolo de Ardenweald"] = {
344556,
},
["Etiqueta de Bastión"] = {
344557,
},
["Tinte de mugre negro"] = {
344558,
},
["Tinte de mugre azul"] = {
344559,
345904,
},
["Tinte de mugre verde"] = {
344560,
},
["Tinte de mugre burbujeante"] = {
344561,
},
["Almófar de dragador de cuero"] = {
344562,
},
["Corte de pelo pincho"] = {
344563,
},
["Corte de pelo suelto"] = {
344564,
},
["Corte de pelo clásico"] = {
344565,
},
["Jubón de manga larga"] = {
344568,
},
["Jubón de manga corta"] = {
344569,
},
["Murciélago aterrador joven"] = {
344570,
},
["Poni correpecados"] = {
344571,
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
["Reflexión profunda"] = {
344580,
},
["Fragmentos de recuerdo desvaídos"] = {
344581,
344582,
344583,
},
["Teletransporte a: Oribos"] = {
344587,
},
["Enseñanzas andrajosas"] = {
344588,
},
["Fuera de zona (alerta)"] = {
344601,
344652,
428935,
449230,
},
["Efecto de portal: Oribos"] = {
344603,
359475,
},
["Crear escena"] = {
344604,
344826,
344940,
345167,
345177,
},
["Tirón de cadena de cámara"] = {
344607,
},
["Enseñar nodo de taxi"] = {
344609,
344610,
344611,
344612,
},
["Backup Spell [DNT]"] = {
344621,
358665,
358666,
358667,
358668,
358669,
358670,
358671,
358672,
358673,
358674,
359066,
359067,
359068,
396940,
396941,
396942,
397028,
397029,
400068,
426816,
426861,
},
["Potenciación de la Muerte"] = {
344625,
344626,
344629,
},
["Carretilla de carreras"] = {
344646,
},
["Iniciar la carrera"] = {
344647,
},
["Nova de escarcha de exánime"] = {
344650,
},
["Cuidador de muerte de Las Fauces"] = {
344654,
},
["Vulnerabilidad resonante"] = {
344655,
1228458,
},
["Falla de Pirosombra"] = {
344658,
344748,
},
["Engullidor voraz"] = {
344659,
},
["Frasco de desenredo"] = {
344671,
344672,
344673,
},
["Legionario pétreo"] = {
344686,
},
["Maleficio pestilente"] = {
344713,
},
["Escalofrío de sepultura"] = {
344715,
},
["Guardianes serpiente"] = {
344720,
},
["Aniquilación resonante"] = {
344721,
377057,
377166,
377645,
377865,
380151,
380152,
380153,
381775,
386277,
388337,
397420,
},
["Receptáculo de fuego aterrador"] = {
344732,
349857,
},
["Explosión resonante"] = {
344740,
1309148,
1309150,
1309151,
},
["Protección de pestilencia"] = {
344741,
},
["Acciones en Azeroth: Aura de guardián de misión de Alonsus completada"] = {
344749,
},
["Cría abisal tocada por la luna"] = {
344755,
},
["Nexo de almas: Pelagos"] = {
344756,
345645,
},
["Nexo de almas: Kleia"] = {
344757,
345646,
},
["Nexo de almas: Mikanikos"] = {
344758,
345648,
},
["Aprender facultad de clase distintiva kyriana"] = {
344763,
},
["Cabeza de calabaza"] = {
344765,
1258787,
},
["Hongo de calavera"] = {
344766,
},
["Corona indigna"] = {
344770,
},
["Conceder ánima de reserva"] = {
344780,
},
["Enjuiciadora de la vulgaridad"] = {
344785,
},
["Penitencia de vulgaridad"] = {
344786,
344787,
344788,
344789,
344790,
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
["Champiñones espalderos"] = {
344796,
},
["Mochila antigravedad de poca potencia"] = {
344797,
},
["Brotes de hombro"] = {
344798,
},
["Astucia angélica"] = {
344802,
},
["Reiniciar la historia alternativa de la curia"] = {
344804,
},
["Reiniciar TODA la historia de la curia"] = {
344805,
},
["Interruptor de reinicio de curia para alts"] = {
344807,
},
["Sílfides nocturnas - Interruptor de reinicio de curia para alts"] = {
344808,
},
["Kyrianos - Interruptor de reinicio de curia para alts"] = {
344809,
},
["Venthyr - Interruptor de reinicio de curia para alts"] = {
344810,
},
["Necroseñores - Interruptor de reinicio de curia para alts"] = {
344811,
},
["Sílfides nocturnas - Reiniciar TODO el historial de la curia"] = {
344812,
359349,
359819,
},
["Kyrianos - Reiniciar TODO el historial de la curia"] = {
344813,
359348,
359820,
},
["Venthyr - Reiniciar TODO el historia de la curia"] = {
344815,
},
["Necroseñores - Reiniciar TODO el historia de la curia"] = {
344816,
},
["Elegía discordante"] = {
344847,
344848,
},
["Ruptura de alma"] = {
344849,
437161,
439143,
440772,
},
["Desaparición de llamamiento de invocaciones"] = {
344877,
364286,
368889,
},
["Fin de Disolver necro"] = {
344898,
1285693,
},
["Corazón astillado de Al'ar"] = {
344900,
344907,
344909,
344910,
},
["Mechón de plumaje humeante"] = {
344915,
344916,
344917,
},
["Dolor concentrado"] = {
344925,
344926,
344927,
344928,
},
["Reposicionar"] = {
344929,
461092,
461097,
461116,
461117,
466604,
1217879,
1266207,
1266214,
},
["Entorno"] = {
344937,
},
["Taxi a Bastión"] = {
344960,
},
["Taxi a Maldraxxus"] = {
344961,
},
["Taxi a Ardenweald"] = {
344962,
},
["Taxi a Revendreth"] = {
344963,
},
["Reproducir cinemática de Shadowlands"] = {
344964,
},
["Nexo de almas: inventor de pestes Marileth"] = {
344967,
345650,
},
["Nexo de almas: Emeni"] = {
344968,
},
["Nexo de almas: herrera ósea Heirmir"] = {
344969,
345649,
},
["Esperanza perdida"] = {
344971,
344973,
344975,
},
["Lluvia de miseria"] = {
344986,
344987,
344988,
},
["Calcificar"] = {
345002,
},
["Maldraxxus 9.0 - Activador de seguridad de arena - Cancelar todas las auras de contención (MDE)"] = {
345006,
},
["Inquisición mortal"] = {
345011,
},
["Desactivar contenedores"] = {
345013,
},
["Depredador merodeador"] = {
345019,
345020,
345113,
},
["Lanzar contramaldición"] = {
345021,
345227,
},
["Atormentar alma JR"] = {
345022,
},
["Anillo de resguardo"] = {
345023,
345026,
345027,
345028,
345412,
345978,
},
["Escena: EeT"] = {
345033,
},
["Ensamblaje de almas fundidas: Abandonar vehículo"] = {
345041,
},
["Talking Head (DNT)"] = {
345043,
},
["Cayado de repuesto"] = {
345052,
},
["Lanzar una moneda"] = {
345053,
345055,
},
["Modo difícil"] = {
345065,
},
["Controlar ayudantes"] = {
345066,
},
["Alimento de alma"] = {
345068,
},
["Invocar despojable"] = {
345069,
345070,
},
["Invocar provisión de ánima volátil"] = {
345072,
},
["Invocar vaina de ánima inestable"] = {
345073,
},
["Invocar provisión de ánima explosiva"] = {
345074,
},
["Invocar alijo de ánima peligrosa"] = {
345075,
},
["Campo de ánima estoico"] = {
345076,
345084,
},
["Campo de ánima del maestro"] = {
345077,
345083,
},
["Campo de ánima del belicista"] = {
345078,
345082,
},
["Campo de ánima vigorizante"] = {
345079,
345081,
},
["Aprendiz listo"] = {
345085,
345087,
345088,
345089,
345090,
345091,
345092,
345093,
345094,
345095,
345096,
345097,
},
["Tiempo de reutilización del aprendiz"] = {
345086,
},
["Arsenal: armas de los Maestros de costura"] = {
345098,
},
["Traed a los grandullones"] = {
345100,
},
["Amigos emplumados"] = {
345107,
},
["Llamar a la Cacería"] = {
345110,
},
["Brezospinas"] = {
345111,
345207,
},
["Polvotitilo"] = {
345112,
345168,
345169,
},
["Atuendo del exiliado inescrutable"] = {
345124,
345125,
},
["Spell Reflect Test"] = {
345127,
},
["Reanimador espectrofásico desechable"] = {
345130,
345179,
348477,
},
["Nobleza obliga"] = {
345138,
345199,
345213,
345252,
345254,
345258,
345259,
345260,
345350,
345555,
},
["Fragmentos abrasadores"] = {
345142,
345143,
345151,
},
["Ecos de miseria"] = {
345145,
345146,
345148,
345149,
345150,
345152,
345153,
},
["Bendición agradecida"] = {
345155,
},
["Llamas enfriadas"] = {
345156,
345157,
},
["Desafío de Zo'sorg"] = {
345161,
345162,
345921,
345922,
345923,
},
["Derrota del desafío de Zo'sorg"] = {
345163,
345164,
},
["Efectos de entrega de artefacto"] = {
345165,
},
["Artefacto oculto descubierto"] = {
345171,
},
["Amuleto de Kel'Thuzad"] = {
345203,
},
["Prender fuego al alma"] = {
345211,
345214,
345251,
369197,
369215,
423611,
},
["Play Flute - Dredgers (DNT)"] = {
345222,
1222966,
1222972,
},
["Invocar administradores"] = {
345224,
},
["Invocar cazadores"] = {
345225,
},
["Invocar grandullón"] = {
345226,
},
["Arma rúnica"] = {
345233,
345234,
},
["Liberando almas"] = {
345240,
345276,
345277,
345278,
},
["Special1H>CombatWound [DNT]"] = {
345255,
},
["Tributo a Krexus"] = {
345256,
345257,
345269,
345270,
345271,
345272,
},
["Grito de batalla de Krexus"] = {
345274,
},
["Descarga de eternidad"] = {
345286,
345287,
},
["Lanzar garras"] = {
345293,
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
["Dentro de la necrópolis"] = {
345303,
},
["Lanzar vino"] = {
345304,
},
["Vigilia del Carcelero"] = {
345312,
},
["Sajacráneos"] = {
345315,
},
["Glifo de asimilación"] = {
345319,
345320,
345500,
},
["Tajo de cuello"] = {
345321,
},
["Bendición del campeón"] = {
345323,
},
["Prudencia"] = {
345325,
},
["Sacudiéndote 2020"] = {
345326,
},
["Silencio de la tumba"] = {
345328,
345329,
345331,
},
["Cargas"] = {
345338,
},
["Silencio absoluto"] = {
345340,
},
["Ímpetu natural"] = {
345341,
345342,
345343,
},
["Ánima debilitadora"] = {
345344,
},
["Tormento de gritos"] = {
345353,
},
["Cancelar cargas"] = {
345356,
},
["Cadena de odio"] = {
345357,
},
["Ira odiosa"] = {
345361,
},
["Infusión de fango"] = {
345364,
},
["En reparación..."] = {
345367,
345369,
},
["Decisiones sobre vertidos"] = {
345384,
},
["Semillas catalizadoras"] = {
345387,
},
["Dreamweaver Convo (DNT)"] = {
345388,
},
["Ilusión: Espíritu devoto"] = {
345392,
},
["Piedra de hogar kyriana"] = {
345393,
},
["Desafío del dechado"] = {
345398,
345399,
},
["Altar de Dominación"] = {
345405,
},
["Exponer orgullo"] = {
345415,
345418,
},
["Inquisidor piadoso"] = {
345419,
},
["Ostracismo"] = {
345421,
},
["Saw Bwonsamdi (DNT)"] = {
345430,
},
["Escudo simbiótico"] = {
345441,
},
["Desbloqueo de transbordador de Kul Tiras"] = {
345450,
},
["Calderón de hada guardiana"] = {
345451,
},
["Calderón de hada colérica"] = {
345452,
345456,
},
["Calderón de hada benévola"] = {
345453,
},
["Mordisco gigante"] = {
345461,
},
["Ampolla de putrefacción"] = {
345464,
345465,
},
["Moco licuado"] = {
345466,
},
["Realidad desatada"] = {
345482,
},
["Adelantar la información tiene un precio"] = {
345486,
},
["Aparato de realineación espacial"] = {
345487,
},
["Moco infinitamente divisible"] = {
345489,
345490,
},
["Adelantar interrogatorio a los lugareños"] = {
345491,
},
["Descarga nociva"] = {
345494,
345495,
427513,
428459,
444919,
444953,
444956,
1244455,
1269169,
},
["Botín de Contendiente pecaminoso"] = {
345510,
345511,
345512,
345513,
},
["Botín de Rival pecaminoso"] = {
345514,
345515,
345516,
345517,
},
["Grito de la multitud"] = {
345519,
},
["Machaque con guantelete"] = {
345520,
357081,
358748,
365723,
},
["Nova de Fuego superior"] = {
345523,
},
["Confusión de zahorí loco"] = {
345524,
},
["Batería de ánima sobrecargada"] = {
345530,
},
["Emisor de campo de ánima"] = {
345531,
345533,
345534,
},
["Llamas necróticas"] = {
345532,
},
["Oleada empírea"] = {
345541,
345544,
},
["Toxina de alacortada"] = {
345545,
345546,
345547,
},
["Gancho de carnicero de repuesto"] = {
345548,
},
["Filacteria cargada"] = {
345549,
},
["Restauración de filacteria"] = {
345550,
},
["Filacteria agitada"] = {
345551,
},
["Escudo estigio"] = {
345554,
407787,
407816,
413760,
},
["Vínculo de vida"] = {
345561,
371908,
},
["Cartera de esbirros desdichados"] = {
345567,
},
["Esbirro desdichado"] = {
345568,
345640,
346032,
},
["Cabeza arrancada"] = {
345579,
345597,
},
["Choque piroclástico"] = {
345594,
},
["Voracidad"] = {
345595,
},
["Cascarón inútil"] = {
345596,
},
["Lanzar una semilla"] = {
345599,
345605,
345621,
},
["Reposición de alma"] = {
345606,
345607,
},
["Tormenta estigia"] = {
345613,
345616,
},
["Bendición de serenidad"] = {
345615,
345620,
345634,
},
["Cabeza tomada"] = {
345619,
},
["Reproducir vídeo de introducción de la Enjuiciadora"] = {
345622,
},
["Ráfaga mortífera"] = {
345623,
345624,
345625,
},
["Remordimiento"] = {
345632,
},
["Abomiexplosión"] = {
345638,
},
["Nexo de almas: Niya"] = {
345641,
},
["Nexo de almas: Tejesueños"] = {
345643,
},
["Nexo de almas: capitana de caza Korayn"] = {
345644,
},
["Nexo de almas: princesa Emeni"] = {
345651,
},
["Nexo de almas: general Draven"] = {
345652,
372692,
},
["Nexo de almas: Theotar"] = {
345654,
372694,
},
["Toque de aspirante"] = {
345666,
345667,
345668,
},
["Infusión de carne"] = {
345672,
345673,
},
["Ventaja de los vencedores"] = {
345686,
345688,
345691,
},
["Ejemplo - Específico de montura"] = {
345692,
},
["Presteza de las sílfides"] = {
345694,
345696,
},
["Vial de esencia espectral"] = {
345695,
},
["Vísceras de odio fusionado"] = {
345697,
},
["Favor realizado"] = {
345702,
},
["Reponer requisas"] = {
345703,
},
["Ráfaga espectral"] = {
345704,
},
["[DNT] Spawn Boss"] = {
345707,
345708,
},
["Kit de herrero kyriano"] = {
345713,
},
["¡Atrás!"] = {
345717,
345718,
},
["Grupo reunido"] = {
345722,
},
["[DNT] Mikanikos Vehicle"] = {
345724,
},
["Adelantar explorar Torghast más a fondo"] = {
345733,
},
["Adelantar buscar a Thrall"] = {
345736,
},
["Unión con las Sombras"] = {
345737,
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
["[DNT] Gurney Visual"] = {
345752,
},
["Desplegar camilla"] = {
345753,
},
["Armadura personal de especulador"] = {
345756,
347993,
},
["Saca de correo de administrador"] = {
345757,
},
["Ábaco dorado"] = {
345760,
},
["[DNT] Reset Scenario and Teleport"] = {
345762,
1222891,
},
["Protocolo de contención"] = {
345766,
347925,
},
["Restablecer"] = {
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
},
["Guardián de las sílfides"] = {
345769,
345771,
},
["Incautación de contrabando"] = {
345770,
345996,
345997,
346006,
346096,
},
["Sanación de sílfide"] = {
345772,
},
["Bendición de sílfide"] = {
345773,
},
["Contemplar"] = {
345780,
},
["Cinturón de herramientas de artesano"] = {
345786,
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
345828,
345858,
345859,
345877,
},
["Predestinación"] = {
345829,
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
["Frenesí enfocado"] = {
345862,
1244544,
},
["Marca de pureza"] = {
345863,
},
["Susurro de muerte"] = {
345864,
345963,
},
["Medidas de seguridad"] = {
345869,
345870,
363164,
363165,
},
["[DNT] Spawn Note Periodic Controller"] = {
345873,
},
["Ola de muerte"] = {
345876,
345889,
351100,
357871,
},
["Carry Winter Veil Gift [DNT]"] = {
345888,
},
["Theotar - Winter Veil [DNT]"] = {
345890,
},
["Medallón de servicio"] = {
345894,
},
["Juguete favorito de Tembleque"] = {
345897,
345907,
345908,
},
["Tormentoso"] = {
345898,
1239203,
},
["Suministros de fiesta de Kevin"] = {
345899,
},
["Campana de vísperas de invocación"] = {
345912,
345916,
},
["Detención súbita"] = {
345926,
},
["Ruptura oscura"] = {
345932,
345933,
345934,
407294,
407296,
407297,
407298,
407299,
1278960,
1278963,
1278964,
1278967,
1278978,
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
["En crecimiento..."] = {
345961,
},
["Seguimiento de misiones de Croman"] = {
345969,
},
["Arsenal: armamento de aspirante reverente"] = {
345972,
},
["Genial"] = {
345974,
},
["Extracción de esencia"] = {
345980,
},
["Extractor de esencia"] = {
345981,
},
["Bolsa de tela velada"] = {
345985,
},
["Faltriquera de seda lóbrega"] = {
345986,
},
["Protocolo de ataque"] = {
345991,
345993,
345994,
345995,
},
["Seguridad armada"] = {
345992,
346195,
346201,
346204,
348274,
348366,
348731,
},
["Hacer inerte"] = {
345999,
1317846,
},
["Omitir tutoriales de curia"] = {
346015,
346016,
346017,
346018,
},
["Recetas de armadura de terror sombrío"] = {
346019,
},
["Recetas de joyas de terror sombrío"] = {
346020,
},
["Recetas de armadura de triturahuesos"] = {
346021,
},
["Recetas de armadura de pellejo umbrío"] = {
346022,
},
["Recetas de armadura de velo lúgubre"] = {
346023,
},
["Cesta sin fondo"] = {
346026,
},
["Descentrado"] = {
346038,
},
["Estrago de filacteria"] = {
346040,
},
["Romper cerrojos"] = {
346047,
},
["Armas de Las Fauces"] = {
346048,
346049,
346050,
346051,
346053,
346054,
346056,
354538,
},
["Seguridad de cifrado"] = {
346058,
},
["Tocar flauta"] = {
346059,
},
["Indicador de portal activo"] = {
346065,
1242879,
},
["Indicador de portal objetivo naranja"] = {
346066,
},
["Indicador de portal objetivo amarillo"] = {
346068,
},
["Indicador de portal objetivo verde"] = {
346069,
},
["Indicador de portal objetivo azul"] = {
346070,
},
["Indicador de portal objetivo morado"] = {
346071,
},
["Ver portal activo"] = {
346072,
},
["Ver indicador de portal objetivo naranja"] = {
346073,
},
["Ver indicador de portal objetivo amarillo"] = {
346074,
},
["Ver indicador de portal objetivo verde"] = {
346075,
},
["Perturbar"] = {
346076,
},
["Ver indicador de portal objetivo azul"] = {
346077,
},
["Ver indicador de portal objetivo morado"] = {
346078,
},
["Show Red Portal Area Trigger"] = {
346082,
},
["Show Orange Portal Area Trigger"] = {
346083,
},
["Show Yellow Portal Area Trigger"] = {
346085,
},
["Show Green Portal Area Trigger"] = {
346086,
},
["Show Blue Portal Area Trigger"] = {
346087,
},
["Show Purple Portal Area Trigger"] = {
346088,
},
["Armadura de dominación"] = {
346095,
},
["Globgrog festivo"] = {
346098,
},
["Area Trigger Friction Test"] = {
346099,
},
["Devos festiva"] = {
346100,
},
["Denathrius festivo"] = {
346101,
},
["Consejo de Sangre festivo"] = {
346102,
346110,
},
["Ajuste de dos manos de monje Viajero del viento"] = {
346104,
},
["Fatalidad mutiladora"] = {
346105,
346106,
346265,
346266,
346267,
350549,
},
["Abrazacaras"] = {
346109,
},
["Tejedura de las Sombras"] = {
346111,
},
["Pasivo de proc de mascota de Tejedura de las Sombras"] = {
346112,
},
["Golpes tajantes"] = {
346116,
346876,
346877,
},
["Vaciar entrañas"] = {
346117,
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
["Serpiente de baba"] = {
346141,
},
["Corrus festiva"] = {
346144,
},
["Lenguapodrida festiva"] = {
346146,
},
["Ramalarga festiva"] = {
346147,
},
["Zelgar festiva"] = {
346148,
},
["Thonar festivo"] = {
346149,
},
["Comprobación de jugadores en estancia"] = {
346150,
},
["Skoldus festivo"] = {
346153,
},
["Misil y a montar"] = {
346155,
},
["Masa de almas festiva"] = {
346156,
},
["Banquete de almas"] = {
346157,
},
["Kosarus festivo"] = {
346158,
},
["Malleare festivo"] = {
346159,
},
["Centinela festivo"] = {
346161,
},
["Vigías de la Muerte festivos"] = {
346162,
},
["Celador de almas festivo"] = {
346163,
},
["Vinculador Baritas festivo"] = {
346164,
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
["Sínodo festivo"] = {
346175,
},
["Secuestrado"] = {
346176,
346882,
1307160,
},
["Cromwell festivo"] = {
346178,
},
["Secuestrar"] = {
346180,
346892,
1307153,
1307155,
},
["\"Ascendido adorable\""] = {
346181,
},
["\"Hada voladora\""] = {
346182,
},
["Disparo de alma"] = {
346186,
346189,
},
["Lucy"] = {
346192,
},
["Abandonar tutorial"] = {
346199,
346200,
453420,
453430,
},
["Corresombras"] = {
346208,
457057,
},
["Adelantar disolvente"] = {
346213,
},
["Activar reserva del sagrario"] = {
346214,
},
["Acceso a Torghast: Pasillos Sinuosos"] = {
346217,
},
["Base de luz azul"] = {
346218,
},
["Base de luz amarilla"] = {
346220,
},
["Base de luz roja"] = {
346222,
},
["Sufrimiento fusionado"] = {
346224,
346225,
},
["Correa de mascota jurafauces"] = {
346226,
},
["Estigia humeante"] = {
346227,
346228,
346229,
},
["Envío urgente"] = {
346232,
346233,
346355,
346356,
346357,
346371,
},
["Portal Area Trigger Visual"] = {
346234,
},
["Area Trigger Movement Controller"] = {
346235,
},
["Tramposo spriggan"] = {
346236,
},
["Broker Teleport In (DNT)"] = {
346238,
},
["Atontamiento incalculable"] = {
346239,
346376,
},
["Quebrantar resolución"] = {
346243,
1228438,
1228439,
},
["Clic al portal de nave de guerra"] = {
346250,
},
["Acariciar cachorro"] = {
346258,
},
["Acariciar a Coraje"] = {
346259,
},
["Spriggan Hojainvernal"] = {
346260,
},
["Naturaleza más oscura"] = {
346263,
346264,
347837,
},
["Orbe de contención"] = {
346276,
346277,
346281,
346282,
346290,
},
["Líquidos peligrosos"] = {
346286,
},
["Envío postal: líquidos peligrosos"] = {
346287,
},
["Envío postal"] = {
346288,
346289,
346291,
346292,
346381,
346382,
},
["Torbellino postal"] = {
346293,
346294,
346741,
346742,
347346,
},
["Arcón"] = {
346299,
346300,
346302,
},
["Clamor violento"] = {
346303,
346314,
347537,
},
["Mordisquear carne"] = {
346307,
355392,
},
["Cuidar alma"] = {
346310,
},
["Bendición de kyriano"] = {
346311,
351992,
},
["Farol de fuerza"] = {
346315,
346319,
},
["Montón de almas"] = {
346317,
},
["Chamusquina de farol"] = {
346318,
},
["Toque de Maldraxxus"] = {
346321,
},
["Regalo de especulador"] = {
346326,
},
["Liberar especulador"] = {
346327,
},
["Líquidos derramados"] = {
346329,
346763,
},
["Una molestia de malignos"] = {
346332,
346394,
},
["Con ínfulas"] = {
346338,
},
["Onda de desintegración"] = {
346339,
},
["Ferocidad desenfrenada"] = {
346340,
},
["Queja"] = {
346344,
},
["Reproducir escena: Activar aventuras"] = {
346345,
346580,
346582,
346633,
},
["Rugido sibilante"] = {
346347,
346360,
},
["Marea de alimañas"] = {
346348,
},
["Bola de ratas"] = {
346349,
346350,
346351,
},
["Protector Comepiedras"] = {
346379,
},
["Misil de drenaje de ánima"] = {
346384,
},
["Trato dudoso"] = {
346392,
},
["Pickup Package Area Trigger"] = {
346401,
},
["Ride Vehicle Aura"] = {
346402,
},
["Mercancía inestable"] = {
346403,
346947,
347248,
352542,
356374,
369133,
369134,
1257733,
},
["Lanzar paquete"] = {
346404,
369138,
},
["Carga de salto de paquete"] = {
346405,
346406,
369140,
369141,
},
["Torbellino/Sueño/Especial de montura de mascota"] = {
346407,
},
["Especial de montura de mascota"] = {
346408,
},
["Torbellino de mascota"] = {
346409,
},
["Torrente salvaje"] = {
346410,
346411,
346413,
},
["[DNT] Package Ignore Gravity"] = {
346412,
},
["Acuerdo oscuro"] = {
346415,
},
["Trato hecho"] = {
346416,
},
["Paquete entregado"] = {
346420,
},
["Combate forzado"] = {
346425,
},
["Aviso de armamento vil"] = {
346426,
},
["Conocimiento titánico"] = {
346427,
},
["Aviso de sombramuertes"] = {
346430,
},
["Hojas diezmantes"] = {
346431,
346433,
346439,
},
["[DNT] Verify Code"] = {
346435,
},
["Aviso de la banda de Urtz"] = {
346443,
346445,
346448,
},
["Invocar a vidente de la muerte"] = {
346451,
},
["Aviso de la banda de Drolkrad"] = {
346452,
},
["Blanco"] = {
346454,
},
["Reparar espejo"] = {
346455,
},
["¡Quema!"] = {
346458,
},
["Cólera glacial"] = {
346459,
346469,
346525,
352999,
353808,
362566,
},
["Alma vengativa"] = {
346460,
},
["Aviso de la banda de Devmorta"] = {
346464,
},
["Aviso de la banda de Ti'or"] = {
346465,
},
["Actividad sospechosa"] = {
346470,
},
["Alternar comando"] = {
346471,
},
["Reproducir escena: Activar conductor de ánima"] = {
346472,
346595,
346641,
346645,
},
["[DNT] Code Display"] = {
346474,
346475,
346476,
346477,
346478,
},
["Explosión de fase"] = {
346480,
},
["Ráfaga dolorosa"] = {
346483,
},
["Llamada de los atormentados"] = {
346484,
346485,
},
["Guardia del aire espectral"] = {
346495,
},
["Cadena celestial"] = {
346496,
346546,
346552,
347226,
347230,
},
["Cebo: Miembros del grupo"] = {
346497,
},
["Reproducir escena: Activar camino de la ascensión"] = {
346498,
},
["Reproducir escena: Activar red de teletransporte"] = {
346501,
346568,
346583,
346646,
346647,
},
["Alma atribulada"] = {
346507,
},
["Lluvia de paquetes"] = {
346509,
},
["[DNT] Solution Display"] = {
346515,
346516,
346517,
346518,
346519,
346535,
346553,
346555,
346556,
346557,
},
["Recubrimiento de crúor"] = {
346520,
},
["Recubrimiento de pus"] = {
346521,
},
["Remornia mata"] = {
346533,
},
["Runa de olvido estigio"] = {
346539,
},
["Olvido estigio"] = {
346541,
},
["Cadena de ancla"] = {
346547,
},
["Cólera de Sin'dane"] = {
346549,
},
["Deslizador de carga de Tazavesh"] = {
346554,
},
["Glacial Spike Cosmetic"] = {
346559,
},
["Revestir arma"] = {
346564,
},
["Perspicacia robada"] = {
346565,
346566,
},
["Cadena celestial anclada"] = {
346569,
},
["Ajuste de PE"] = {
346571,
},
["[DNT] Credit: Listen to Bolvar"] = {
346573,
},
["Anchored Check (DNT)"] = {
346577,
},
["Chain Immune (DNT)"] = {
346581,
},
["Quitar de la gesta"] = {
346586,
},
["Vehículo de gato de baba"] = {
346587,
354528,
},
["Presa de la muerte"] = {
346599,
},
["Play Scene (DNT)"] = {
346600,
406718,
456357,
},
["Reproducir escena: Activar fábrica de abominaciones"] = {
346601,
},
["Toxina de perdición del alma"] = {
346604,
},
["Irradiar dolor"] = {
346607,
346610,
346611,
},
["Soul Ward State (DNT)"] = {
346609,
},
["Succionador fásico"] = {
346615,
},
["Tormento succionado"] = {
346616,
346626,
},
["Enseñar nodo de taxi: Reducto Lúgubre"] = {
346617,
},
["Enseñar nodo de taxi: Campamento de Refugiados"] = {
346618,
},
["Enseñar nodo de taxi: Refugioscuro"] = {
346620,
},
["[DNT] Credit: Siphoner Full"] = {
346621,
},
["Mordisqueo voraz"] = {
346624,
},
["Alma vaciada"] = {
346625,
},
["Enfurecer can de sombras"] = {
346627,
},
["Golpe lesivo"] = {
346629,
354857,
},
["Conocimiento de ruta de vuelo kyriana"] = {
346635,
},
["Conocimiento de ruta de vuelo venthyr"] = {
346636,
},
["Conocimiento de ruta de vuelo de los necroseñores"] = {
346637,
},
["Conocimiento de ruta de vuelo de las sílfides nocturnas"] = {
346638,
},
["Reproducir escena: Activar Corte de Ascuas"] = {
346640,
},
["Reproducir escena: Activar Invernadero de la Reina"] = {
346648,
},
["Travesuras mágicas"] = {
346649,
452533,
1236603,
},
["Erupción orgullosa"] = {
346655,
346656,
346657,
346658,
346660,
346661,
},
["Bombardeo estigio"] = {
346659,
346662,
346689,
346691,
},
["Fabricación: Cinturón de herramientas de artesano"] = {
346666,
},
["Fabricación: Talismán de discordia"] = {
346667,
},
["Fabricación: Talismán de enfoque"] = {
346668,
},
["Fabricación: Talismán de presura"] = {
346669,
},
["Fabricación: Refrigerio empíreo"] = {
346670,
},
["Fabricación: Ábaco dorado"] = {
346671,
},
["Fabricación: Medallón de servicio"] = {
346672,
},
["Fabricación: Ampolla de serenidad"] = {
346673,
},
["Fabricación: Anillo de resguardo"] = {
346674,
},
["Fabricación: Planeador zancudo volador"] = {
346675,
},
["Fabricación: Égida forjada con espíritus"] = {
346676,
},
["Fabricación: Saca de correo de administrador"] = {
346677,
},
["Fabricación: Campana de vísperas de invocación"] = {
346678,
},
["Fabricación: Vial de escarcha de exánime"] = {
346679,
},
["Fabricación: Escarpines del heraldo"] = {
346680,
},
["Púas de alma"] = {
346681,
346685,
346705,
346762,
346775,
346776,
346777,
346778,
},
["Oyente de daño de púas de alma"] = {
346682,
},
["Expulsión estigia"] = {
346688,
},
["Estocada de duelista"] = {
346690,
},
["Invocar auxiliar obediente"] = {
346692,
346695,
346696,
346698,
},
["Engendrar cosméticos"] = {
346697,
},
["Fabricar campana"] = {
346699,
},
["Exteriorizar reacción"] = {
346700,
},
["Invocar piedra del pecado"] = {
346702,
},
["Expiación del secuestrador"] = {
346707,
},
["Expiación de la profanadora"] = {
346708,
},
["Expiación del traidor"] = {
346710,
},
["Expiación del deshonrado"] = {
346711,
},
["Expiación de los vengativos"] = {
346712,
347284,
347288,
},
["Expiación del tirano"] = {
346713,
},
["Expiación de los archivistas"] = {
346714,
},
["Expiación de la conspiradora"] = {
346715,
},
["Expiación del depredador"] = {
346716,
},
["Expiación de la ascendida"] = {
346717,
},
["PH Wolf Serpent"] = {
346718,
},
["Serenata"] = {
346719,
365072,
},
["Área de oración"] = {
346720,
},
["Infección estigia"] = {
346722,
1294993,
1294994,
1295022,
1295080,
1298817,
1299950,
},
["Efectos de Garrosh"] = {
346726,
},
["Reparar campana"] = {
346730,
346872,
346893,
346895,
346897,
346899,
346901,
346903,
346905,
346907,
},
["Cadenas celestiales"] = {
346733,
},
["Mordisco resonante"] = {
346737,
},
["Fingir muerte permanente (charco de sangre oscura y moscas, sin animación)"] = {
346738,
},
["Celada"] = {
346747,
},
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["Putrefacto"] = {
346750,
},
["Baba de sombra"] = {
346751,
346752,
346753,
346754,
346755,
},
["Minar"] = {
346758,
},
["Puñetazo de dinero"] = {
346761,
},
["Ciclo de desinfección"] = {
346766,
366826,
366827,
},
["Abductor estigio"] = {
346767,
346769,
},
["Mordedura trituradora"] = {
346770,
},
["Abducción repentina"] = {
346771,
346773,
346779,
346780,
},
["Colocar cadenas celestiales"] = {
346772,
},
["Acopio de investigación"] = {
346781,
347019,
},
["Mensajero de piedras del pecado"] = {
346782,
},
["Llaves de las criptas"] = {
346783,
},
["Mirada del Carcelero: Abductores alados"] = {
346789,
},
["Hoja tocada por el pecado"] = {
346790,
346792,
346793,
346794,
},
["Ship Crash (DNT)"] = {
346797,
346799,
347654,
},
["Rugido desgarrador"] = {
346807,
355256,
1307109,
},
["Terrenos de caza"] = {
346820,
},
["Inicio de disolución de Las Fauces"] = {
346821,
},
["Golpe silencioso"] = {
346822,
},
["Cuchilla furiosa"] = {
346823,
},
["Teletransporte y desaparición"] = {
346825,
},
["Campo desinfectante"] = {
346828,
},
["Marca de alma"] = {
346835,
348177,
348178,
},
["Talismán de desafío destinado"] = {
346841,
346849,
346850,
346864,
},
["Residuo alquímico"] = {
346844,
},
["[DNT] Power Phase: 2"] = {
346851,
},
["[DNT] Power Phase: 3"] = {
346852,
},
["Open (DNT)"] = {
346860,
},
["Marca del Carcelero"] = {
346871,
346875,
348168,
348169,
348187,
},
["Abducción alada"] = {
346880,
346881,
},
["Dos pies izquierdos"] = {
346891,
346912,
346932,
},
["Sujetado"] = {
346909,
350569,
350665,
362352,
472005,
},
["Susurros infinitos"] = {
346914,
},
["Talismán estabilizador de almas"] = {
346917,
},
["Furia del castellano"] = {
346933,
346934,
346935,
},
["Dolor retorcido"] = {
346937,
346939,
},
["Sujetar mandíbulas"] = {
346941,
},
["Dolor manifiesto"] = {
346944,
346945,
},
["Envío postal: mercancía inestable"] = {
346946,
},
["Controlador de portal activo"] = {
346948,
},
["Engendro de ballesta"] = {
346951,
},
["Fuego purgador"] = {
346957,
346959,
346960,
346964,
347036,
348359,
348360,
359415,
},
["Fragmento naciente"] = {
346958,
346982,
},
["Campo de purga"] = {
346961,
},
["Giro postal"] = {
346962,
346966,
346967,
},
["Capa de activación de Modelar carne"] = {
346968,
346970,
},
["[DNT] Summon Vault Defender"] = {
346971,
},
["Embozo de alma"] = {
346972,
},
["Alma naciente"] = {
346977,
},
["Cadena de cartas"] = {
346979,
346981,
346984,
347025,
347071,
},
["Defensa potenciada"] = {
346980,
347015,
1234686,
},
["Armadura hecha pedazos"] = {
346986,
374642,
},
["Carne de baba reactiva"] = {
346989,
},
["Atormentar receptáculo JR"] = {
346993,
},
["Reubicación de alta tecnología"] = {
346994,
},
["Inicio de misión de Cromi"] = {
347004,
},
["Facultad de ensamblaje"] = {
347013,
},
["Reposición titánica"] = {
347014,
347028,
},
["Sigilo de lo oculto"] = {
347020,
},
["Costura apretada"] = {
347024,
347050,
},
["Cadena de cartas v2"] = {
347029,
347030,
347031,
347041,
347114,
347513,
},
["Misterios mortales - Completada"] = {
347040,
},
["Infusión estigia"] = {
347042,
},
["Giro de cadena de cartas"] = {
347043,
},
["Corrupción estigia"] = {
347044,
},
["Transfusión de runa estigia"] = {
347073,
},
["Esencia de caminarriscos encerrada"] = {
347080,
},
["Palabra de regreso"] = {
347086,
350687,
352763,
352764,
355318,
357919,
358713,
},
["Asalto cristalino"] = {
347090,
},
["Colisión titánica"] = {
347094,
},
["Detonación estigia"] = {
347095,
347096,
},
["Escudo de seguridad"] = {
347097,
},
["Crédito de muerte [DNT]"] = {
347099,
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
["Catalizador de apocalipsis"] = {
347112,
347133,
347144,
},
["Prisma ritual de fortuna"] = {
347113,
},
["Reclamar embajada - Cancelar escena"] = {
347126,
},
["Atacar al horror óseo"] = {
347127,
},
["Rotura de cascarón"] = {
347128,
},
["Garras ennegrecidas"] = {
347130,
347131,
},
["Exposición: derecha"] = {
347134,
},
["Exposición: arriba"] = {
347135,
},
["Exposición: izquierda"] = {
347136,
},
["Exposición: abajo"] = {
347137,
},
["Exposición: arriba a la derecha"] = {
347138,
},
["Exposición: arriba a la izquierda"] = {
347139,
},
["Exposición: abajo a la izquierda"] = {
347140,
},
["Exposición: abajo a la derecha"] = {
347141,
},
["Ola de agitación"] = {
347143,
347145,
347146,
},
["Conducto de miseria"] = {
347147,
347186,
},
["Técnica triple"] = {
347150,
347152,
348706,
348707,
352343,
1245751,
1245752,
1245756,
},
["Barrido con gancho"] = {
347151,
348058,
353595,
353596,
},
["Aversión enfocada"] = {
347154,
},
["Borrasca tormentosa"] = {
347156,
347157,
},
["Forjar runas"] = {
347158,
},
["Rugido construido"] = {
347161,
},
["Vientos del infinito"] = {
347162,
347382,
347383,
347398,
347401,
347521,
},
["Abominación - Mamá Tomalin"] = {
347169,
},
["Alerta de la esencia de tu curia escuchada"] = {
347171,
},
["Lanzar botella de Bastión"] = {
347172,
},
["Festín de pescado superazucarado"] = {
347174,
347175,
347176,
347177,
},
["Villancicos"] = {
347182,
347183,
},
["Obsequio festivo"] = {
347190,
347192,
},
["Extender el espíritu de las fiestas"] = {
347191,
},
["Sacrificio de anciano"] = {
347193,
},
["Protección del anciano"] = {
347195,
},
["Invocar a Stanikos"] = {
347196,
},
["Rosas infinitas de Theotar"] = {
347197,
347198,
},
["Velas románticas"] = {
347201,
},
["Iluminación romántica"] = {
347202,
},
["Colonia atrayente de Theotar"] = {
347203,
},
["Perfume atrayente de Theotar"] = {
347204,
},
["Cólera del Carcelero"] = {
347208,
1234582,
},
["Puño cosido"] = {
347209,
},
["Impulsado por la violencia"] = {
347213,
347214,
383103,
383104,
},
["Barrera fanática"] = {
347223,
},
["Paso lateral"] = {
347225,
351225,
},
["Rata de Las Fauces de velocidad inusual"] = {
347231,
},
["Miasma alterado por Las Fauces"] = {
347232,
348065,
},
["Inyector fantasmagórico"] = {
347233,
347234,
347235,
347236,
347237,
347238,
347239,
347240,
},
["Cadena de levitación animada"] = {
347241,
},
["Desgarro ensombrecido"] = {
347242,
},
["Grito hueco"] = {
347243,
},
["Corte abisal"] = {
347244,
},
["Vacío estigio"] = {
347245,
347246,
347247,
},
["Señor de los moscadáveres"] = {
347250,
},
["Alafilada rasante"] = {
347251,
},
["Activate Object - Open"] = {
347252,
},
["Activate Object - Close"] = {
347253,
},
["Croador de guerra sañoso"] = {
347255,
347256,
},
["Quest Launch: BFA (DNT)"] = {
347264,
},
["Reubicador"] = {
347268,
347272,
347275,
347276,
347300,
347301,
347302,
347303,
347309,
347310,
347311,
347312,
347729,
347730,
347731,
347732,
347803,
347804,
347805,
347806,
347821,
347823,
347824,
347825,
347838,
347994,
347996,
348261,
348262,
1245210,
},
["Cadenas de eternidad"] = {
347269,
347554,
347556,
350280,
354173,
},
["Machaque aniquilador"] = {
347274,
},
["Aullido de depredador"] = {
347283,
},
["Terror invencible"] = {
347286,
},
["Fingir muerte permanente (Charco de sangre)"] = {
347289,
},
["Alma fugitiva"] = {
347290,
},
["Eco del olvido"] = {
347291,
347292,
347454,
347512,
347518,
352997,
355386,
355387,
357621,
362568,
},
["Phylactery Death Cosmetic"] = {
347293,
347505,
},
["Hechizo de aparición de progenitor"] = {
347304,
},
["Drenaje de energía del guardián progenitor"] = {
347305,
},
["Fuego de fusión"] = {
347314,
},
["Refracción de energía: ataque"] = {
347321,
},
["Energy Core Cosmetics A"] = {
347328,
},
["Haz de amplificación: ataque"] = {
347330,
347331,
},
["Pulso de perturbación"] = {
347337,
387862,
},
["Realidad desintegrada"] = {
347361,
},
["Ojos del Carcelero"] = {
347369,
347939,
348313,
348314,
352342,
352344,
352346,
353630,
353636,
},
["Mano esquelética de dedos pegajosos"] = {
347378,
},
["[DNT] Energy Coloration"] = {
347380,
},
["Limbo"] = {
347384,
},
["Desplegar reubicadores"] = {
347392,
1245377,
1246898,
},
["Lanzar reubicadores"] = {
347396,
347397,
347997,
},
["Avalancha dimensional"] = {
347407,
347408,
347410,
347773,
},
["Búsqueda de recuerdos perdidos"] = {
347413,
},
["Random Package Visual (Thunderfury)"] = {
347415,
},
["Ira ilimitada"] = {
347416,
347417,
347519,
},
["Mares mortales"] = {
347422,
347423,
354497,
},
["Reubicadores"] = {
347426,
358783,
},
["Regreso a buen puerto"] = {
347430,
347431,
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
["Deidad genérica"] = {
347456,
},
["Mirada del Carcelero: sin nivel 5"] = {
347459,
},
["Shuri"] = {
347481,
347485,
347610,
352241,
354447,
1245579,
1245580,
1245583,
},
["Nocivoraz"] = {
347491,
},
["Nivel de objeto de JcJ sin puntuar"] = {
347492,
347503,
356141,
356142,
},
["Muerto esquelético"] = {
347502,
},
["Brisaveloz"] = {
347504,
347602,
347604,
347605,
347606,
347957,
350426,
350737,
351187,
352211,
352303,
356191,
357216,
358847,
358848,
358964,
358975,
358981,
358990,
358993,
359135,
359471,
},
["Revive Add"] = {
347507,
},
["Festín extralujoso de la Luna Negra"] = {
347508,
347509,
347510,
347511,
},
["Salva de francotirador"] = {
347516,
347517,
348551,
},
["Random Package Visual (Ardenweald)"] = {
347530,
},
["Random Package Visual (Bastion)"] = {
347531,
},
["Random Package Visual (Maldraxxus)"] = {
347532,
},
["Random Package Visual (Venthyr)"] = {
347533,
},
["Random Package Visual (Gold)"] = {
347534,
},
["Random Package Visual (Weapons)"] = {
347535,
},
["Magullador domado"] = {
347536,
},
["Comprobación de vuelo"] = {
347540,
347547,
},
["Disparo de forestal"] = {
347548,
1236622,
},
["Subir"] = {
347549,
398273,
},
["Arco de forestal"] = {
347560,
},
["Sprigganizar"] = {
347565,
347573,
},
["Neutralizador de centinelas"] = {
347596,
},
["Derribo de carruaje"] = {
347598,
358841,
},
["Rastreo de rubíes imbuidos"] = {
347600,
347601,
},
["Marca de alma en pena"] = {
347607,
467902,
},
["Sylvanas"] = {
347608,
348143,
349938,
350903,
350904,
350905,
350906,
350943,
351863,
351890,
351928,
352206,
352311,
352312,
352845,
353660,
353687,
354968,
354970,
355073,
355148,
355347,
355348,
355369,
355488,
355490,
355491,
355537,
356562,
356848,
356849,
356850,
356902,
357041,
357097,
357098,
357101,
357104,
357105,
357722,
357723,
357724,
357725,
357734,
357758,
357762,
357765,
357766,
357887,
358485,
358550,
358586,
358703,
358794,
358806,
358815,
358816,
358817,
358844,
358985,
359062,
359429,
359430,
359431,
366539,
400215,
421832,
},
["Hoja rauda"] = {
347623,
347744,
347780,
355830,
355831,
355832,
355833,
},
["Hoja de energía"] = {
347632,
347633,
},
["Shuriken de energía"] = {
347635,
347636,
},
["Fase: Guardias tras el rescate"] = {
347639,
},
["Invocar falince"] = {
347644,
},
["Privilegio de Denathrius"] = {
347649,
},
["Daga de las Sombras"] = {
347670,
348089,
353935,
467741,
467745,
},
["Bruma hambrienta"] = {
347671,
347679,
347683,
347712,
347715,
347733,
347737,
347740,
347747,
347755,
352987,
353058,
354080,
354087,
354093,
356064,
},
["Custodia necrótica"] = {
347674,
},
["[DNT] Maw VFX Test Controller"] = {
347689,
},
["[DNT] Maw VFX Test"] = {
347691,
347692,
347693,
347695,
347697,
347699,
},
["Poderío del general Draven"] = {
347698,
347700,
},
["Retirar reubicadores"] = {
347705,
347706,
347708,
347998,
},
["Abrecartas"] = {
347716,
},
["Núcleo de fisión"] = {
347717,
},
["¡Desbandada!"] = {
347727,
347728,
347743,
},
["Fin de disolver portal"] = {
347734,
358807,
},
["Abrir paquete"] = {
347738,
},
["Liberar animales"] = {
347739,
},
["Reliquia de los Primeros"] = {
347760,
},
["Urgente"] = {
347771,
},
["Zona de envíos urgentes"] = {
347772,
},
["Empty Energy [DNT]"] = {
347774,
},
["Filtro de spam"] = {
347775,
},
["Mano del Carcelero"] = {
347795,
353618,
},
["Flecha dentada"] = {
347807,
351000,
},
["Pellejosquirla de berilo"] = {
347810,
},
["Surcador del cielo de zafiro"] = {
347812,
},
["Fénix de pluma de fuego"] = {
347813,
},
["Disparo postal"] = {
347814,
347822,
},
["Catalizador cinéreo"] = {
347819,
390370,
390371,
},
["Línea de meta"] = {
347830,
1285729,
},
["Tiempo dilatado"] = {
347850,
358791,
},
["[DNT] Flash"] = {
347863,
},
["Pescar"] = {
347868,
360716,
},
["[DNT] Crowd Meter"] = {
347900,
},
["Aumento velado"] = {
347901,
},
["Correo basura"] = {
347902,
347903,
},
["Runecarver RTC - Breaking Free - Broadcast (DNT)"] = {
347911,
},
["Dummy Package Missile"] = {
347922,
},
["Cosmetic Letter Spit"] = {
347931,
347932,
},
["Lanzamiento de paquete machacado"] = {
347938,
347942,
},
["Destruir correo"] = {
347956,
347959,
},
["Protección del guardián"] = {
347958,
},
["Armadura personal rotativa"] = {
347964,
347992,
353422,
365745,
},
["Diez de torres"] = {
347988,
347990,
347991,
352787,
354172,
},
["El señor de la guerra carga contra la puerta"] = {
347995,
},
["Ha hablado hace poco"] = {
348000,
},
["Marcar cliente único aleatorio"] = {
348001,
348002,
},
["[DNT] Ride Vehicle"] = {
348004,
359445,
381667,
414281,
430586,
446893,
453074,
462799,
465410,
465413,
1225031,
1228484,
1233795,
1281731,
1290647,
1293882,
1296129,
},
["Sello postal"] = {
348008,
},
["Forestal (daga)"] = {
348010,
},
["Saco de contención"] = {
348015,
},
["Cosmetic Ground Sit/UseStanding Breakable - RZN"] = {
348016,
},
["Presa de la ira"] = {
348022,
},
["Descarga ocular"] = {
348054,
348070,
348737,
348981,
351141,
355747,
358271,
},
["Churumbele retorcido"] = {
348059,
},
["Churumbeleo positivo"] = {
348060,
348061,
},
["Tiempo apresurado"] = {
348062,
348171,
},
["Manos místicas incorpóreas"] = {
348063,
348068,
348073,
356919,
},
["Buscar juguetes y mascotas"] = {
348066,
},
["Fractura de alma"] = {
348071,
348072,
348076,
358611,
358613,
358616,
362565,
},
["Lanza asaltante"] = {
348074,
},
["Amplificación: matriz de defensa"] = {
348082,
},
["Eye of the Jailer: Add Points"] = {
348090,
},
["EOTJ Rare Trigger"] = {
348091,
},
["Llamada a la tierra"] = {
348092,
348093,
351840,
351841,
352842,
354575,
354576,
354577,
355064,
},
["Torre de ánima"] = {
348101,
348104,
348110,
348111,
348112,
351085,
},
["Succionando ánima..."] = {
348103,
},
["Torre de ánima A"] = {
348105,
},
["Poderes de Las Fauces"] = {
348106,
352276,
},
["Torre de ánima B"] = {
348113,
},
["Torre de ánima C"] = {
348114,
},
["Torre de ánima D"] = {
348115,
},
["Purgar poderes de Las Fauces"] = {
348116,
348120,
},
["Eyección estigia"] = {
348117,
348118,
350066,
},
["Invitado cortés"] = {
348119,
},
["Hechizo de montar derecho"] = {
348126,
353415,
},
["Rearmar derecho"] = {
348127,
},
["Rearmamento"] = {
348128,
},
["Body Armor Left Cosmetic"] = {
348129,
353423,
},
["Armadura personal"] = {
348130,
348282,
353220,
},
["Cantoral del camino"] = {
348135,
348140,
348141,
},
["Lira del propósito sagrado"] = {
348136,
348137,
},
["Campana Divina de instructor"] = {
348138,
348139,
367896,
},
["Escena de Jeremy con texto"] = {
348144,
},
["Desgarre"] = {
348145,
353375,
353417,
353418,
353419,
353504,
353510,
353519,
358431,
443921,
444045,
451378,
1233984,
1233986,
},
["Forma de alma en pena"] = {
348146,
350564,
352690,
353224,
359361,
},
["Canalizar hielo"] = {
348147,
348148,
351837,
351838,
352843,
354476,
354573,
354574,
355060,
},
["[DNT] Launch 8.3 Breadcrumb Quest"] = {
348158,
},
["Oleada coagulada"] = {
348160,
},
["Ancestro errante"] = {
348162,
},
["Tiempo aminorado"] = {
348173,
348174,
348695,
},
["Iniciar conversación privada"] = {
348184,
348185,
348188,
},
["Fase personal"] = {
348194,
},
["POI Information 001"] = {
348200,
},
["POI Information 002"] = {
348202,
},
["POI Information 003"] = {
348204,
},
["POI Information 004"] = {
348205,
},
["POI Information 005"] = {
348206,
},
["POI Information 006"] = {
348207,
},
["POI Information 007"] = {
348208,
},
["POI Information 008"] = {
348209,
},
["POI Information 009"] = {
348210,
},
["POI Information 010"] = {
348211,
},
["POI Information 011"] = {
348212,
},
["POI Information 012"] = {
348213,
},
["POI Information 013"] = {
348214,
},
["POI Information 014"] = {
348215,
},
["POI Information 015"] = {
348216,
},
["POI Information 016"] = {
348217,
},
["POI Information 017"] = {
348218,
},
["POI Information 018"] = {
348219,
},
["POI Information 019"] = {
348220,
},
["POI Information 020"] = {
348221,
},
["[DNT] Passenger Protection Aura"] = {
348223,
},
["Safety"] = {
348227,
},
["Remove Aura (DNT)"] = {
348235,
},
["Valentía latente"] = {
348236,
},
["Conversation (DNT)"] = {
348237,
348238,
348239,
348240,
351988,
372695,
373289,
394756,
1287506,
1287713,
1287918,
1292167,
1292168,
1292176,
1292181,
1292183,
1292186,
},
["Chromie Time Ejection"] = {
348248,
},
["Grid Init"] = {
348253,
},
["Atravesado por unas púas"] = {
348256,
348257,
},
["Animación de prelanzamiento de suelo de púas"] = {
348258,
},
["Animación de lanzamiento de suelo de púas"] = {
348259,
},
["Activar acechadores de púas"] = {
348260,
},
["[DNT] Leap Into Battle"] = {
348269,
},
["Aniquilación dirigida"] = {
348273,
348384,
},
["Purgar poderes"] = {
348287,
348288,
},
["Poder de Las Fauces"] = {
348289,
},
["Torre grande"] = {
348291,
},
["Torre pequeña"] = {
348292,
},
["[DNT] Boundary Fallback"] = {
348294,
},
["[DNT] Boundary Crowd Shove"] = {
348295,
},
["[DNT] Crowd Checker"] = {
348296,
},
["[DNT] Send Wave 01"] = {
348297,
},
["[DNT] Send Wave 02"] = {
348298,
},
["Golpe de forestal"] = {
348299,
},
["Onda de trampas de púas"] = {
348301,
},
["[DNT] Drumset EAB"] = {
348308,
},
["Patrón de púa 01: alternando tablero"] = {
348316,
},
["Wakeru"] = {
348326,
348333,
},
["¡Que llueva!"] = {
348330,
1214135,
1214453,
1214454,
1214455,
1214457,
},
["Anular lluvia"] = {
348332,
},
["Campo de refracción"] = {
348334,
348339,
348340,
348353,
},
["[DNT] Energy Regen"] = {
348336,
},
["Patrón de púa 02: casilla colapsable"] = {
348351,
},
["Bola con pinchos"] = {
348354,
348363,
350806,
350872,
},
["Suelo de celda de contención"] = {
348358,
},
["Mirror Teleport"] = {
348362,
},
["Jeremy's Test Path Spell"] = {
348368,
},
["Jeremy's Test Taxi Path Visual Start"] = {
348369,
},
["Jeremy's Test Taxi Path Visual End"] = {
348370,
},
["[DNT] Hit Notes"] = {
348375,
},
["[DNT] Despawn Timer"] = {
348376,
},
["[DNT] Hold Aura"] = {
348377,
},
["Hechizo de aparición de núcleo de energía"] = {
348378,
},
["Haz de amplificación: defensa"] = {
348379,
348380,
},
["Misiles de matriz de defensa"] = {
348381,
348382,
348383,
},
["Parachoques de púas"] = {
348390,
},
["Soul Shard Cosmetic"] = {
348395,
},
["Eliminación de aura de azerita"] = {
348396,
},
["[DNT] Check Stage Positions"] = {
348397,
359438,
},
["Llave de ojos"] = {
348408,
},
["Artesanía legendaria"] = {
348409,
},
["Recuerdo de N'Zoth"] = {
348416,
},
["Group Conversation: Ambush Exit [DNT]"] = {
348417,
348419,
348421,
},
["Force Demon Creator's Party to Cast Conversation [DNT]"] = {
348418,
348420,
348422,
},
["Copiar imagen"] = {
348429,
348430,
362419,
362420,
},
["Eliminar fragmento de alma"] = {
348431,
349021,
},
["[DNT] Orange Rune Pick Up"] = {
348435,
},
["Código de baipás: Helvete"] = {
348437,
},
["[DNT] Security Panel Trigger"] = {
348438,
},
["Código de baipás: Lys"] = {
348447,
},
["Código de baipás: Skog"] = {
348449,
},
["Código de baipás: Fryse"] = {
348450,
},
["Código de baipás: Morke"] = {
348451,
},
["[DNT] Yellow Rune Pick Up"] = {
348452,
},
["[DNT] Green Rune Pick Up"] = {
348453,
},
["[DNT] Blue Rune Pick Up"] = {
348454,
},
["[DNT] Purple Rune Pick Up"] = {
348455,
},
["Trampa presaflamígera"] = {
348456,
348460,
348461,
359261,
359487,
},
["Salto de taquiones izquierdo"] = {
348457,
},
["Salto de taquiones derecho"] = {
348458,
},
["Mina de alma"] = {
348462,
359110,
359111,
},
["Erupción presaflamígera"] = {
348463,
356870,
},
["Velo persistente de Ve'nari"] = {
348464,
348466,
},
["Capture Target Area Trigger"] = {
348469,
},
["Fuerza de movimiento periódica"] = {
348470,
348471,
350147,
350148,
350149,
350150,
},
["Defensor vigilante"] = {
348472,
},
["Yugo del tormento"] = {
348474,
350144,
350145,
350151,
},
["Fatalidad con pinchos"] = {
348475,
},
["Fallo de reanimación espectrofásica"] = {
348478,
},
["Sustitución de animación de parado"] = {
348480,
},
["Cabeza de hacha con muescas"] = {
348482,
},
["Medallón deslustrado"] = {
348483,
348484,
348485,
},
["Municiones detonantes"] = {
348497,
},
["Lanzamiento de tonel de pólvora"] = {
348499,
348500,
348705,
},
["Sello de venganza"] = {
348506,
348507,
},
["Martillo resonante"] = {
348508,
348513,
348520,
356317,
359035,
},
["[DNT] Green Verification Aura"] = {
348509,
},
["[DNT] Yellow Verification Aura"] = {
348510,
},
["Sanguijuela empachada de sangre"] = {
348511,
348512,
},
["[DNT] Orange Verification Aura"] = {
348514,
},
["[DNT] Blue Verification Aura"] = {
348515,
},
["[DNT] Purple Verification Aura"] = {
348516,
},
["[DNT] Bypass Channel Orange"] = {
348521,
},
["[DNT] Bypass Channel Yellow"] = {
348522,
},
["[DNT] Bypass Channel Green"] = {
348525,
},
["[DNT] Bypass Channel Blue"] = {
348526,
},
["[DNT] Bypass Channel Purple"] = {
348527,
},
["Teletransporte a: La Estela Necrótica"] = {
348529,
},
["Teletransporte a: Bajapeste"] = {
348531,
},
["Teletransporte a: Nieblas de Tirna Scithe"] = {
348533,
},
["Teletransporte a: Agujas de Ascensión"] = {
348535,
},
["Teletransporte a: Teatro del Dolor"] = {
348536,
},
["Teletransporte a: El Otro Lado"] = {
348537,
},
["Teletransporte a: Cavernas Sanguinas"] = {
348538,
},
["Rellenar elixir de la vida"] = {
348541,
348542,
348543,
},
["[DNT] Titan Console Display"] = {
348544,
},
["Orbe de reabastecimiento"] = {
348545,
348546,
348548,
1241956,
1254534,
1254570,
1254577,
1254752,
},
["[DNT] Break Free"] = {
348549,
},
["[DNT] Guitar EAB"] = {
348552,
},
["[DNT] Interact with Instrument"] = {
348553,
},
["Anular color de barra de energía (gris)"] = {
348555,
},
["Faltriquera de grúmel"] = {
348560,
},
["Cantarín"] = {
348561,
},
["Ondas de metal"] = {
348563,
},
["Lanzar bebida"] = {
348566,
},
["Dándolo todo"] = {
348567,
350319,
},
["Interludio infinito"] = {
348568,
},
["Machaque de alma"] = {
348578,
348579,
1302028,
},
["Activar púas"] = {
348583,
},
["Crédito de muerte: Nexo de almas con Tejesueños"] = {
348589,
},
["Crédito de muerte: Nexo de almas con Korayn"] = {
348590,
},
["Intermediario de patrón de púa"] = {
348598,
355110,
355527,
355531,
355532,
359193,
},
["Salto de enano"] = {
348601,
},
["Pudrir ánima"] = {
348603,
348743,
},
["Cerco de relámpagos"] = {
348606,
348608,
},
["Columna de relámpagos"] = {
348609,
348610,
},
["Descarga de las Tierras del Interior"] = {
348611,
348612,
348613,
},
["Martillo bumerán"] = {
348614,
348615,
348616,
348657,
348658,
348659,
},
["Misión de invisibilidad 10"] = {
348617,
},
["Ver invisibilidad en misión 10"] = {
348618,
},
["[DNT] Bron Driver Record Aura"] = {
348624,
},
["Teletraslación"] = {
348625,
},
["Disparo profanador"] = {
348626,
348627,
350652,
356377,
356378,
356379,
},
["Radiestesia de estigia"] = {
348628,
},
["Evocación oscura"] = {
348629,
348651,
352530,
354162,
355124,
355125,
355449,
},
["Succionar estigia"] = {
348633,
348713,
348714,
},
["GGO - Test Spell - Shield"] = {
348637,
},
["Retorno de los malditos"] = {
348638,
},
["Broker Curator Teleport Impact [DNT]"] = {
348641,
},
["Oscuridad arrolladora"] = {
348648,
348649,
348650,
1246584,
1246730,
},
["Recogida de fragmento de alma"] = {
348652,
348653,
},
["Salto al pedestal"] = {
348664,
},
["Patrón de trampa de púas de intermedio al entrar"] = {
348665,
},
["Test Spewl"] = {
348715,
},
["[DNT] Ride Strafe Vehicle"] = {
348719,
349020,
},
["[DNT] Cancel Tribute Tracking Aura"] = {
348720,
},
["Disparo mortífero"] = {
348726,
},
["Cosmetic Arm Left"] = {
348728,
},
["Cosmetic Arm Right"] = {
348729,
},
["Cosmetic Arms Both"] = {
348730,
},
["Lanzar Cámara de tormento: Thrall"] = {
348732,
},
["Gorm de guerra sañoso"] = {
348769,
348770,
},
["Esquirla glacial"] = {
348774,
348777,
},
["Cosmetic Spawn Spell"] = {
348781,
},
["Valoración de amenaza"] = {
348784,
},
["Entrar en la filacteria"] = {
348785,
351625,
351908,
352190,
354539,
},
["Barra de energía de ira"] = {
348786,
},
["Filacteria"] = {
348787,
348790,
352199,
},
["Protocierre cantárico"] = {
348792,
365840,
366107,
},
["Salir de la filacteria"] = {
348794,
351923,
351924,
352194,
354591,
},
["Granizo oscurecido"] = {
348797,
348798,
},
["Escudo oscuro estigio"] = {
348805,
},
["Cancelar todas las auras de vanidad"] = {
348832,
},
["Open Window: Tuskarr Foundation [DNT]"] = {
348849,
},
["Choice: Fishing Raft (Tuskarr) [DNT]"] = {
348850,
},
["Choice: Dummy [DNT]"] = {
348851,
},
["Balsa de pesca colmillarr"] = {
348852,
348854,
},
["Summon: Fishing Raft [DNT]"] = {
348853,
},
["Suero acre de foca"] = {
348855,
},
["Incienso ancestral"] = {
348857,
},
["Pesca durante el sueño"] = {
348858,
},
["Fishing Raft (Construction) [DNT]"] = {
348860,
},
["Site: Foundation (Tuskarr) [DNT]"] = {
348861,
},
["Summon: Platform (Tuskarr) [DNT]"] = {
348862,
},
["Summon: Banner (Tuskarr) [DNT]"] = {
348863,
},
["Summon: Spell Focus (Tuskarr) [DNT]"] = {
348864,
},
["Summon: Fish Rack (Tuskarr) [DNT]"] = {
348866,
},
["Cohesión necrótica"] = {
348867,
348873,
348880,
348883,
348886,
348887,
348889,
348890,
},
["Conductos"] = {
348869,
},
["Knockback All Nearby (Construction Site Spawn) [DNT]"] = {
348884,
},
["Dest Selector [DNT]"] = {
348888,
},
["Ampliación de rifle con mira extrema"] = {
348893,
},
["Rifle con mira extrema"] = {
348894,
348914,
348918,
348922,
348937,
348938,
348939,
348941,
348945,
348950,
348956,
348973,
},
["Summon: Fishing Pole (Tuskarr) [DNT]"] = {
348895,
},
["Summon: Small Basket (Tuskarr) [DNT]"] = {
348897,
},
["Summon: Large Basket (Tuskarr) [DNT]"] = {
348898,
},
["Summon: Tacklebox (Tuskarr) [DNT]"] = {
348899,
},
["Fishing Raft (Built) [DNT]"] = {
348901,
},
["Construction Done: Ping [DNT]"] = {
348902,
},
["Quitina desolada"] = {
348904,
},
["Construction Finished [DNT]"] = {
348906,
},
["Semilla silvestre etérea"] = {
348908,
348909,
},
["Semilla silvestre gélida"] = {
348910,
348911,
},
["Summon: Fishing Raft (Interact) [DNT]"] = {
348913,
},
["Summon: Tuskarr Fisher [DNT]"] = {
348917,
348920,
},
["Summon: Foreman (Tuskarr) [DNT]"] = {
348924,
},
["Comiendo pescado"] = {
348925,
},
["Summon: Fish Lamppost (Tuskarr) [DNT]"] = {
348927,
},
["Raft Launch [DNT]"] = {
348932,
},
["Periodic: On Water Check [DNT]"] = {
348934,
},
["Remove: 2 Infused Rubies [DNT]"] = {
348935,
},
["Reducción de rifle con mira extrema"] = {
348936,
348946,
},
["Extreme Scope Rifle (Visual Effect)"] = {
348954,
},
["Intro Phase 1 Conversation"] = {
348960,
},
["Granada de fragmentos de cadena"] = {
348963,
},
["Nido de Hilarruines"] = {
348964,
},
["Explosión de fragmentos de cadena"] = {
348965,
348966,
348967,
348968,
},
["Immune"] = {
348970,
},
["Niebla de aprensión"] = {
348971,
},
["Teletransporte a las Salas de la Expiación -> SUR"] = {
348975,
},
["Teletransporte a las Salas de la Expiación -> NORTE"] = {
348976,
},
["Grilletes de belicista"] = {
348985,
350415,
},
["Grillete de belicista"] = {
348986,
348987,
348988,
348989,
348990,
350485,
350778,
350927,
351133,
352769,
353197,
353198,
358842,
},
["[DNT] Energy Timer"] = {
349004,
},
["Pujar"] = {
349015,
},
["[DNT] Vehicle Check"] = {
349016,
349018,
},
["Botón de pujar"] = {
349017,
},
["Cancelar botón de pujar"] = {
349019,
},
["Summon: Choice Interact (Tuskarr) [DNT]"] = {
349023,
},
["Summon: Construction Interact (Tuskarr) [DNT]"] = {
349024,
},
["Summon: Vignette (Fishing Raft) [DNT]"] = {
349025,
},
["Riff de guitarra"] = {
349026,
},
["Mirada de la muerte titánica"] = {
349028,
349030,
349031,
349035,
352811,
352812,
352814,
352826,
},
["Objective: Collect Wood [DNT]"] = {
349032,
},
["Objective: Collect Rope [DNT]"] = {
349033,
},
["Objective: Collect Fishing Gear [DNT]"] = {
349034,
},
["Summon: Wood Pile (Tuskarr) [DNT]"] = {
349036,
},
["Summon: Rope (Tuskarr) [DNT]"] = {
349037,
},
["Summon: Fishing Gear (Tuskarr) [DNT]"] = {
349038,
},
["Check: Wood Pile (Tuskarr) [DNT]"] = {
349040,
},
["Check: Rope (Tuskarr) [DNT]"] = {
349041,
},
["Check: Fishing Gear (Tuskarr) [DNT]"] = {
349042,
},
["Free Conduit Energy [DNT]"] = {
349043,
},
["Transportista de zona de construcción"] = {
349044,
},
["Controller: Gathering [DNT]"] = {
349045,
},
["Planta helada"] = {
349050,
349053,
349139,
349150,
},
["[DNT] Listened to Briefing"] = {
349052,
},
["Invocar dragón mecánico"] = {
349062,
349078,
},
["[DNT] Portal Opened"] = {
349075,
},
["Portal a Tranquillien"] = {
349076,
},
["Granada neutralizadora"] = {
349087,
},
["Jaula de energía"] = {
349091,
357150,
357832,
},
["Darkmoon Dance Competition - Play Scene - Normal Difficulty"] = {
349094,
},
["Summon: Lord Renard[DNT]"] = {
349097,
},
["Disfrazarse"] = {
349098,
373011,
373785,
413258,
},
["Radiancia en arco"] = {
349101,
},
["Eco de las Tierras Sombrías"] = {
349102,
},
["Baile del pollo"] = {
349103,
349633,
},
["Giro enérgico"] = {
349104,
349635,
},
["Agitar puño"] = {
349105,
349636,
},
["Disfraz de humano elegante"] = {
349107,
365767,
},
["Salir por patas"] = {
349108,
},
["Gather: Check Materials [DNT]"] = {
349112,
},
["¡Teletransporte!"] = {
349116,
366105,
},
["Gather: Turn In Materials [DNT]"] = {
349126,
},
["Descenso del dragón mecánico"] = {
349128,
349227,
349491,
},
["Ascenso del dragón mecánico"] = {
349129,
349224,
349489,
},
["Generar visual"] = {
349138,
},
["Descarga radiante"] = {
349141,
},
["Llevando cuerda"] = {
349144,
},
["Llevando equipo de pesca"] = {
349148,
},
["Séquito de lord Renard"] = {
349151,
349252,
},
["Summon: Lord Renard [DNT]"] = {
349153,
},
["Dragón mecánico"] = {
349155,
},
["Mechanical Dragon - Climb Trigger"] = {
349165,
},
["Mechanical Dragon - Volume1 - Main"] = {
349173,
},
["Mechanical Dragon - Path X-2"] = {
349174,
},
["Mechanical Dragon - Upper to Mid Via Offramp"] = {
349175,
},
["Bendición sanguina"] = {
349176,
},
["[DNT] Southeast Arrival"] = {
349182,
},
["[DNT] Southwest Arrival"] = {
349183,
},
["[DNT] North Arrival"] = {
349188,
},
["Remove Disguise Allowed [DNT]"] = {
349245,
},
["Cancel All Auras [DNT]"] = {
349251,
},
["Cancel Entourage [ DNT]"] = {
349253,
},
["Disguise and Summon (dnt)"] = {
349254,
},
["Mechanical Dragon - Volume2"] = {
349255,
},
["Summon: Lady Renata [DNT]"] = {
349256,
},
["Mechanical Dragon - Path 2-3"] = {
349257,
},
["Phase 2 Intro Conversation"] = {
349268,
},
["Lanzar corcesca"] = {
349270,
},
["Corcesca preparada"] = {
349271,
},
["Preparar corcesca"] = {
349273,
},
["Phase 2 Robot Activation Conversation"] = {
349280,
},
["Construction Done: Remove Auras [DNT]"] = {
349281,
},
["Whistlewind Monitor [DNT]"] = {
349282,
349348,
},
["Whistlewind Hook [DNT]"] = {
349291,
349303,
349329,
},
["Invocar amalgama de cólera"] = {
349294,
},
["Edge of Annhiliation Cosmetic"] = {
349296,
},
["Garfio de Silbaviento"] = {
349300,
349378,
349430,
349462,
},
["Visuals: Carrying Rope [DNT]"] = {
349304,
},
["Visuals: Carrying Wood [DNT]"] = {
349312,
},
["Visuals: Carrying Fishing Gear [DNT]"] = {
349314,
},
["Garfio de vientocorriente"] = {
349315,
},
["¡Que te bigotizo!"] = {
349322,
349323,
349352,
349353,
349369,
349371,
349524,
349525,
349526,
366478,
366515,
366527,
},
["Edge of Annihilation Weapon Cosmetic"] = {
349333,
},
["Objective: Kill Attackers [DNT]"] = {
349334,
},
["Objective: Kill Boss [DNT]"] = {
349335,
},
["Controller: Defend [DNT]"] = {
349336,
},
["Guardia de zona de construcción"] = {
349338,
},
["Anillo de determinación"] = {
349342,
349343,
},
["[DNT] Ring of Determination - Down"] = {
349349,
},
["[DNT] Ring of Determination - Up"] = {
349350,
},
["[DNT] Entered Ring"] = {
349357,
},
["Viajar"] = {
349367,
349426,
},
["Acelerón de campana"] = {
349396,
349453,
},
["Mejorador de tránsito de los Especuladores"] = {
349397,
},
["Transformación de la corrupción"] = {
349405,
},
["Cadenas de dominación"] = {
349419,
349451,
349458,
352317,
352318,
352319,
356650,
356769,
},
["Check: Wave Attackers (Tuskarr) [DNT]"] = {
349421,
},
["Summon: Murloc (Melee) [DNT]"] = {
349423,
},
["Summon: Murloc (Caster) [DNT]"] = {
349424,
},
["Check: Boss (Tuskarr) [DNT]"] = {
349427,
},
["Summon: Murloc King [DNT]"] = {
349433,
},
["[DNT] Race Won"] = {
349442,
368176,
},
["Cancel Alleria Moustache override [DNT]"] = {
349454,
},
["Cancel Bird Moustache Override [DNT]"] = {
349455,
},
["[DNT] Race Started"] = {
349460,
},
["Invocar a Salandria"] = {
349465,
},
["Entrenar a Salandria"] = {
349466,
},
["Marcar a Vandellor"] = {
349468,
},
["Marcar a Salandria"] = {
349476,
},
["Anillo siniestro"] = {
349477,
349481,
},
["Festín glotón"] = {
349496,
349498,
349628,
349629,
350013,
},
["Indicador de viento"] = {
349503,
},
["Credit: Valley of Heroes 01 [dnt]"] = {
349509,
},
["Credit: Valley of Heroes 00 [dnt]"] = {
349511,
},
["Credit: Valley of Heroes 02 [dnt]"] = {
349513,
},
["Credit: Valley of Heroes 03 [dnt]"] = {
349514,
},
["Objective: Stomp Pests [DNT]"] = {
349516,
},
["Exterminador de zona de construcción"] = {
349517,
},
["Controller: Stomp [DNT]"] = {
349518,
},
["Check: Pests (Tuskarr) [DNT]"] = {
349519,
},
["Summon: Rat [DNT]"] = {
349520,
},
["Summon: Snail [DNT]"] = {
349521,
},
["Pisotear alimaña"] = {
349527,
349528,
},
["Cancel turalyon Moustache override [DNT]"] = {
349529,
},
["Bota de alimaña"] = {
349530,
349531,
},
["Site: Foundation (Gnoll Monster) [DNT]"] = {
349541,
},
["Choice: Cages (Gnoll Monster) [DNT]"] = {
349543,
},
["Cages (Construction) [DNT]"] = {
349545,
},
["Cages (Built) [DNT]"] = {
349546,
},
["Summon:  Platform (Gnoll) [DNT]"] = {
349548,
},
["[DNT] Brew 1"] = {
349549,
},
["[DNT] Ranseur Discussion"] = {
349550,
},
["Mantener escáner"] = {
349552,
},
["[DNT] Brew 2"] = {
349554,
},
["[DNT] Brew 3"] = {
349555,
},
["Propulsores de dragón mecánico"] = {
349557,
349668,
},
["[DNT] Brew 4"] = {
349558,
},
["[DNT] Brew 5"] = {
349559,
},
["Égida de protección"] = {
349562,
372298,
403654,
},
["Montar destrero"] = {
349567,
},
["Mechanical Dragon - Upper to Mid - Dive"] = {
349583,
},
["Mechanical Dragon - Upper To Mid - Dive"] = {
349592,
},
["Mechanical Dragon - Path 1-1b Cut Right"] = {
349596,
},
["Mechanical Dragon - Volume1 - Cut Right"] = {
349608,
},
["[DNT] Push Engraver"] = {
349611,
},
["Credit: General Hammond [dnt]"] = {
349622,
},
["Winthorpe Silbaviento"] = {
349631,
349649,
},
["Consumo glotón"] = {
349637,
},
["Presa del hambre"] = {
349653,
349658,
349663,
},
["Explosión de azerita de dragón mecánico"] = {
349665,
349673,
349732,
349742,
349758,
},
["[DNT] Final Strike"] = {
349670,
},
["[DNT] Ping Thurgaden"] = {
349676,
},
["Construction Started [DNT]"] = {
349743,
},
["Foundation Spawned  [DNT]"] = {
349745,
},
["Summon: Gnoll Foreman [DNT]"] = {
349749,
},
["Summon: Construction Table (Gnoll Monster) [DNT]"] = {
349751,
},
["Summon: Cage (Gnoll) [DNT]"] = {
349752,
},
["Summon: Banner (Gnoll) [DNT]"] = {
349756,
},
["Summon: Barrel (Gnoll) [DNT]"] = {
349763,
},
["Summon: Crate (Gnoll) [DNT]"] = {
349764,
},
["Summon: Bag (Gnoll) [DNT]"] = {
349765,
},
["Summon: Awning (Gnoll) [DNT]"] = {
349766,
},
["Objective: Workers [DNT]"] = {
349768,
},
["Controller: Workers (Monster) [DNT]"] = {
349769,
},
["Check: Gnoll Worker (Monster) [DNT]"] = {
349770,
},
["Solo de saxofón"] = {
349771,
},
["[DNT] Vocal EAB"] = {
349772,
},
["[DNT] Riding Aura"] = {
349773,
351276,
355341,
},
["[DNT] Trumpet EAB"] = {
349788,
},
["Glissando de trompeta"] = {
349789,
},
["Aura de iniciar misión"] = {
349791,
398575,
},
["Informe de valoración"] = {
349793,
},
["GGO - Test - Line Attack"] = {
349795,
},
["Quest Complete [DNT]"] = {
349796,
351087,
351105,
351106,
351107,
351176,
352893,
390818,
404948,
405840,
411875,
411876,
411878,
411879,
411880,
411881,
411882,
411883,
411884,
411885,
411886,
411887,
411888,
411889,
411890,
411891,
413020,
421689,
421745,
421779,
421780,
421787,
421789,
421790,
421792,
421793,
421794,
421795,
421796,
421797,
421798,
421799,
421800,
439942,
473722,
474680,
1223641,
1302388,
},
["Consumo copioso"] = {
349797,
349798,
349800,
349801,
349803,
349808,
},
["[DNT] Spawn Dissolve + Bats"] = {
349809,
},
["_JKL - test"] = {
349810,
},
["Pieza de centurión"] = {
349820,
349828,
349833,
},
["Pieza de ensamblaje"] = {
349821,
349822,
349825,
349829,
349830,
349831,
349832,
349834,
349835,
349837,
349838,
353764,
},
["Acechaguerras sañoso"] = {
349823,
349824,
},
["[DNT] Note spawning"] = {
349827,
},
["Boost 2.0 [Hunter] - Grant Generic Hunter Pet"] = {
349836,
},
["Matriz de barrera de energía"] = {
349839,
349841,
349913,
349930,
},
["Foreman Killed: Ping [DNT]"] = {
349842,
},
["Carga necrótica"] = {
349845,
},
["Controlar centuriano sobrecargado"] = {
349846,
},
["Invocar centurión sobrecargado"] = {
349847,
349849,
},
["Baluarte necrótico invocado: Abandonar vehículo"] = {
349848,
},
["Invocar baluarte necrótico (IU)"] = {
349851,
},
["Flor de ánima"] = {
349852,
350417,
350430,
350432,
350434,
},
["Ascensión pasopuro"] = {
349853,
},
["DNT - Test Spell for Descriptions"] = {
349856,
},
["Capucha de influencia"] = {
349859,
},
["Delirio de estigia"] = {
349864,
},
["Mantener almas"] = {
349870,
349871,
},
["Vara radiestésica de estigia"] = {
349872,
},
["Explosión completamente cargada"] = {
349874,
350288,
350289,
350425,
},
["[DNT] Rampart Loc 1"] = {
349875,
},
["[DNT] Rampart Loc 2"] = {
349876,
},
["Cono del dolor A"] = {
349879,
},
["Cono del dolor B"] = {
349880,
},
["Cono del dolor C"] = {
349881,
},
["Cono del dolor D"] = {
349882,
},
["[DNT] Rampart Loc 3"] = {
349883,
},
["Selección de cono del dolor"] = {
349888,
},
["[DNT] No Parry"] = {
349892,
},
["[DNT] Client A - Perdition Hold"] = {
349894,
349903,
},
["[DNT] Client B - Perdition Hold"] = {
349896,
349904,
},
["[DNT] Client C - Perdition Hold"] = {
349899,
349905,
},
["[DNT] Client D - Perdition Hold"] = {
349901,
},
["Desplazamiento rúnico"] = {
349906,
},
["Orbe de tormento"] = {
349908,
349909,
350676,
},
["Cadena de guardián"] = {
349910,
349920,
},
["[DNT] Uther Vehicle"] = {
349914,
},
["Test Sound - Broker Music Short Activate [DNT]"] = {
349915,
},
["Piedra rúnica desgastada"] = {
349916,
349917,
351074,
},
["Invocar asesinos"] = {
349922,
351124,
351125,
351126,
351127,
},
["Test Sound - Broker Music Short Activate B [DNT]"] = {
349925,
},
["Test Sound - Broker Music Hero Aura [DNT]"] = {
349926,
},
["Protocolo de flagelación"] = {
349933,
349934,
349940,
349942,
},
["Brúfalo noble"] = {
349935,
},
["Reproducir cinemática: Bastión"] = {
349936,
349937,
349946,
},
["Escurriposa de ámbar"] = {
349943,
},
["Horquilla de torio"] = {
349944,
349996,
},
["Cancelar aura: Bastión"] = {
349945,
},
["[DNT] Battle of Ardenweald Completed"] = {
349947,
},
["[DNT] Summon Shackler"] = {
349957,
349958,
349959,
349963,
349964,
},
["Finalizar la batalla de Ardenweald"] = {
349960,
359263,
},
["Salir de la batalla de Ardenweald"] = {
349961,
},
["Entrar en la batalla de Ardenweald"] = {
349973,
351736,
},
["Disparo de Zerekriss"] = {
349975,
349990,
350014,
350130,
357186,
},
["Cadenas arrastrantes"] = {
349978,
349979,
355180,
356009,
356010,
356073,
358609,
358760,
},
["Insertar página"] = {
349982,
349983,
349984,
},
["Erupciones atormentadas"] = {
349985,
352933,
},
["Protocolo de descarga"] = {
349987,
},
["Modificador 1"] = {
349991,
},
["Modificador 2"] = {
349992,
},
["Modificador 3"] = {
349993,
},
["Modificador enemigo 1"] = {
349994,
},
["Modificador enemigo 2"] = {
349995,
},
["Bruma densa"] = {
349998,
},
["Gloria del Bastión Celestial"] = {
350005,
},
["Empujado hacia abajo"] = {
350006,
350009,
},
["Mano destrozada de Gargolmar"] = {
350007,
},
["Alma desafiante"] = {
350011,
},
["Hoja eterna de Agatha"] = {
350012,
350016,
350017,
350018,
350024,
350027,
350031,
350032,
350700,
355551,
},
["[DNT] Attendant Work"] = {
350029,
},
["Alma fracturada"] = {
350034,
353069,
354002,
354004,
421873,
1221010,
},
["Mirada aplastante de Arthura"] = {
350036,
350038,
350039,
350040,
355670,
356075,
},
["Núcleo de ánima expuesto"] = {
350037,
},
["Hacer cola para Salas de Contención"] = {
350042,
},
["Hacer cola para Descenso Carmesí"] = {
350043,
},
["Hacer cola para Corazón de la Corrupción"] = {
350044,
},
["Ánima corrosiva"] = {
350045,
},
["Hacer cola para La defensa de Dazar'alor"] = {
350046,
},
["Hacer cola para Acuerdo con la Muerte"] = {
350047,
},
["Hacer cola para Victoria o muerte"] = {
350048,
},
["Hacer cola para El asedio de Dazar'alor"] = {
350049,
},
["Hacer cola para La caída del Imperio"] = {
350050,
},
["Hacer cola para El poder de la Alianza"] = {
350051,
},
["Hacer cola para Crisol de Tormentas"] = {
350052,
},
["Hacer cola para La gran recepción"] = {
350053,
},
["Hacer cola para Profundidades de los Devotos"] = {
350054,
},
["Hacer cola para El círculo de estrellas"] = {
350055,
},
["Hacer cola para Visión del Destino"] = {
350056,
},
["Hacer cola para Salas de devoción"] = {
350057,
},
["Hacer cola para Don de la carne"] = {
350058,
},
["Hacer cola para El sueño lúcido"] = {
350059,
},
["Restos antiguos"] = {
350060,
350061,
350063,
},
["Hoja de los Mareskorn"] = {
350065,
},
["Yugo de la malicia"] = {
350076,
350077,
350080,
350082,
350694,
353332,
355123,
357810,
357811,
},
["Golpe en caída de Aradne"] = {
350078,
350081,
350083,
350084,
350085,
350087,
350093,
350098,
350099,
350674,
355715,
355717,
355722,
355726,
355727,
355728,
},
["Aniquilación giratoria"] = {
350086,
350090,
},
["[DNT] Battle Ring"] = {
350092,
467650,
1236925,
1236929,
},
["[DNT] Battle Ring Attacker Ping"] = {
350094,
1236931,
},
["Ráfaga de agonía"] = {
350096,
350100,
350110,
350691,
},
["Cadenas de condenación"] = {
350101,
350102,
},
["Terminal"] = {
350103,
350563,
},
["Réquiem lastimero de Brynja"] = {
350104,
350107,
350109,
350111,
351139,
351142,
},
["Agente de"] = {
350105,
},
["Enclave pesaroso"] = {
350112,
350152,
},
["[NYI] Hot Streak"] = {
350113,
350115,
},
["Inicio de disolver necro"] = {
350114,
1296477,
1312046,
},
["Asesino de ratas de Las Fauces"] = {
350116,
350590,
},
["Alma de arconte"] = {
350117,
350119,
},
["Precognición"] = {
350124,
350135,
377360,
377362,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Fantasmatástico"] = {
350127,
},
["Poder fantasmatástico"] = {
350128,
},
["Técnica oscura"] = {
350129,
350131,
350133,
},
["Estandarte colocado"] = {
350139,
},
["Sello de ánima del Vacío"] = {
350140,
},
["Ánima del Vacío"] = {
350141,
350142,
358930,
451234,
451235,
455316,
1279165,
1279281,
},
["Égida brillante de Annhylde"] = {
350154,
350155,
350157,
350158,
355592,
355594,
},
["Defender ubicación"] = {
350156,
350194,
},
["Invocar carruaje del príncipe"] = {
350160,
},
["El carruaje del príncipe"] = {
350161,
353343,
353352,
353359,
},
["Conjunción predestinada"] = {
350167,
350169,
350207,
350355,
350421,
353043,
353425,
353426,
353427,
355509,
},
["Fantasmagorías robadas"] = {
350177,
350257,
},
["Impacto poderoso de Daschla"] = {
350179,
350183,
350184,
350185,
},
["Devolver fantasmagorías"] = {
350182,
350266,
359341,
},
["Accediendo al recuerdo"] = {
350186,
350187,
350192,
},
["Fantasmagorías inestables"] = {
350188,
},
["Barra de energía de tormento"] = {
350189,
},
["Invocar: ladrón de fantasmagorías"] = {
350190,
350420,
},
["Ataque interminable"] = {
350202,
350205,
},
["Flecha personal"] = {
350203,
},
["Tajo repetido"] = {
350206,
358644,
},
["Fijación rencorosa"] = {
350209,
},
["Previsualización del cono del dolor"] = {
350210,
350214,
350215,
350216,
},
["Misil de previsualización de cono del dolor"] = {
350211,
},
["Vinculación de runas"] = {
350212,
350213,
},
["Compasiva"] = {
350218,
350230,
352819,
353284,
354498,
},
["Magmaconcha"] = {
350219,
},
["Babosa de magma líquido ardiente"] = {
350220,
},
["Phase 2 Trigger"] = {
350221,
350222,
},
["Ch 3 Notes (DNT)"] = {
350224,
},
["Phase 3 Trigger"] = {
350225,
350226,
},
["Zona de misiles hacia el cielo"] = {
350227,
421646,
421661,
},
["Poción de putrefacción"] = {
350233,
350237,
},
["Toggle 20% Pass Notes (DNT)"] = {
350235,
350236,
},
["Previsualización del eco del cono del dolor"] = {
350244,
350245,
350246,
},
["Bobina Tesla agotada"] = {
350248,
},
["Quitarrunas"] = {
350250,
350251,
350253,
350256,
350258,
350259,
350589,
350593,
350594,
},
["Núcleo de elemental puro"] = {
350252,
350262,
350263,
},
["Gano yo"] = {
350254,
},
["Ritual de los ahogados"] = {
350261,
},
["Cancelar acumulaciones"] = {
350264,
350265,
},
["Resguardo de embrujamiento"] = {
350267,
350269,
},
["Transformación en jurafauces"] = {
350268,
},
["Objetivo de exclusión de la filacteria"] = {
350272,
},
["Invocar can de sombras feral"] = {
350274,
},
["Can de sombras feral"] = {
350275,
},
["Cascarón acorazado"] = {
350276,
},
["Conversión de jurainfierno"] = {
350279,
},
["Confirmación de asistencia permanente"] = {
350282,
},
["Explosión de almas"] = {
350283,
},
["[DNT] Attendant Hand Orb"] = {
350285,
},
["Canción de disolución"] = {
350286,
350287,
},
["Salto necrótico"] = {
350310,
},
["[DNT] Rampart Loc 4"] = {
350340,
},
["Masa informe"] = {
350342,
350343,
357154,
},
["Cancelar aura del vehículo"] = {
350344,
355233,
355235,
1224709,
},
["Alas de ira"] = {
350365,
350374,
352756,
352757,
},
["[DNT] Rampart Loc 5"] = {
350376,
},
["Estribillo resonante"] = {
350385,
350462,
352752,
352753,
},
["Procesión pesarosa"] = {
350388,
350390,
},
["Ráfaga de fragmentación"] = {
350389,
350391,
350492,
},
["Oculto a la vista"] = {
350395,
},
["Fabricación de estigia"] = {
350398,
},
["Barra de estigia"] = {
350399,
},
["Traducida"] = {
350405,
350406,
},
["Grito infernal"] = {
350411,
350797,
350798,
351946,
357776,
},
["Comprobación de energía"] = {
350412,
364918,
},
["[DNT] Eye Ping"] = {
350414,
},
["Cabalgada abisal: aura de guardián de caballito de mar abisal"] = {
350416,
},
["Fase del yunque"] = {
350418,
},
["Hojarruina"] = {
350422,
350448,
},
["Invocar rata de Las Fauces"] = {
350428,
350431,
},
["Búsqueda de huevos de Theotar"] = {
350429,
},
["Find Huln Credit [DNT]"] = {
350436,
},
["Conexión cortada"] = {
350438,
350538,
1287587,
1292858,
},
["Vinculado"] = {
350440,
1226440,
1231169,
1248669,
1251028,
},
["Amplificación de ataque"] = {
350444,
350445,
},
["Cancelar 350445"] = {
350446,
},
["Refracción de energía: defensa"] = {
350450,
350513,
},
["Diplomacia sensacioval"] = {
350451,
},
["Lente penetrante"] = {
350453,
350803,
358526,
},
["Conmociovado"] = {
350454,
},
["Sobrecarga inestable"] = {
350457,
},
["[DNT] Soul Shader"] = {
350460,
},
["Potenciar transformación"] = {
350463,
352611,
357008,
},
["Llamada de las Val'kyr"] = {
350467,
350744,
351288,
351301,
351304,
355597,
355713,
},
["Lealtad de Skyja"] = {
350472,
356066,
356067,
356068,
},
["Moratoria"] = {
350473,
350481,
},
["[DNT] Hopper Ping"] = {
350474,
},
["[DNT] Blocker Aura"] = {
350476,
464636,
},
["Activadores de distancia"] = {
350477,
},
["Proximidad"] = {
350478,
350526,
350533,
},
["Vector de archivista"] = {
350479,
},
["Canalización de Las Fauces"] = {
350480,
350696,
},
["[DNT] Ride Drum Vehicle"] = {
350484,
},
["Solicitar puntuación"] = {
350487,
},
["Malevolencia persistente"] = {
350489,
350490,
},
["Neutralización de amenaza"] = {
350496,
350498,
350502,
356090,
356092,
356098,
356101,
356103,
},
["[DNT] Relic Detector"] = {
350500,
},
["Speak with Khaliiq Credi [DNT]"] = {
350501,
},
["Marca de los Condenados"] = {
350505,
350837,
351376,
},
["Asalto necrótico"] = {
350508,
350509,
350510,
},
["[DNT] Empower Soul"] = {
350512,
},
["Tormento implacable"] = {
350518,
350520,
},
["Señor del Terror infiltrado"] = {
350521,
350527,
350531,
351511,
352431,
352432,
352433,
352447,
359943,
364876,
},
["[DNT] Push Horn"] = {
350522,
},
["[DNT] Kill Credit - Enter Altar of Domination"] = {
350528,
},
["Volver al frente"] = {
350535,
},
["Fragmentos del destino"] = {
350541,
350542,
350550,
352744,
356758,
356767,
},
["[DNT] Anim State: Hold"] = {
350543,
},
["Controlar la necrópolis"] = {
350547,
},
["Golpe funesto de alma en pena"] = {
350552,
},
["Esquirla del destino"] = {
350553,
350555,
357159,
},
["Llamada de la eternidad"] = {
350554,
350568,
350810,
350819,
350832,
351213,
353041,
353430,
356065,
357116,
357732,
357736,
},
["Cosmetic - Sleep (Zzz only) - Small Zs [Break on Movement/Combat]"] = {
350558,
},
["[DNT] Phicks Test Spell"] = {
350565,
},
["[DNT] Conversation Cancel"] = {
350566,
},
["Invocación inmaterial"] = {
350571,
},
["Necesita un cepillado"] = {
350573,
},
["Sostener cubo de agua"] = {
350574,
},
["Acaparador de huesos"] = {
350575,
350576,
350577,
350578,
},
["Salto de alma en pena"] = {
350581,
},
["Escudo de Kleia"] = {
350582,
},
["[DNT] Soul Mirror"] = {
350584,
},
["[DNT] Wooden Explosion"] = {
350585,
},
["Ojos de Zerekriss"] = {
350587,
},
["Detectar engaño"] = {
350591,
},
["Misión completada: diaria"] = {
350595,
359319,
},
["Invocar alacortada"] = {
350599,
350600,
},
["Speak with Vashj Credit [DNT]"] = {
350601,
},
["Marcar alacortada"] = {
350602,
},
["Horca ardiente"] = {
350603,
},
["Letargo desesperado"] = {
350604,
350606,
},
["Poderío de los Lobo Gélido"] = {
350607,
},
["¡Descubrir Señor del Terror!"] = {
350609,
},
["Ping to Start RP [dnt]"] = {
350611,
},
["Cancelar Invocar: alacortada"] = {
350612,
},
["Llamar a los jurafauces"] = {
350615,
},
["Herido de inmortalidad"] = {
350616,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["Invocar fantasma del dolor B"] = {
350622,
},
["Invocar fantasma del dolor C"] = {
350623,
},
["Invocar fantasma del dolor D"] = {
350624,
},
["Chase with Danica (DNT)"] = {
350626,
350755,
},
["Nova de agonía"] = {
350629,
},
["A dar saltitos"] = {
350630,
},
["Aura de Nova de agonía"] = {
350632,
},
["Té inspirador de Theotar"] = {
350634,
},
["PNJ antorcha de malabarismos (haciendo malabares)"] = {
350639,
},
["PNJ antorcha de malabarismos II"] = {
350640,
},
["Reverse Ride Danica (DNT)"] = {
350643,
},
["[DNT] Spawn Visuals"] = {
350645,
368952,
369167,
369253,
1219472,
},
["Marca de tormento"] = {
350647,
350648,
350736,
353746,
354293,
},
["Estoicidad"] = {
350650,
351773,
358053,
},
["[DNT] Instrument Rack Visuals"] = {
350651,
},
["Trompetista"] = {
350655,
},
["Saxofonista"] = {
350656,
},
["Baterista"] = {
350657,
},
["Barra de energía de fantasma del dolor"] = {
350659,
},
["Obligaciones de reposición"] = {
350667,
},
["Aura de maldad"] = {
350671,
350672,
354439,
354440,
354441,
354475,
354535,
354632,
},
["Comprobación de 100 p. de energía de fantasma del dolor"] = {
350673,
},
["Spawn Visual Spell"] = {
350677,
},
["[DNT] Cleanup"] = {
350678,
430651,
430886,
431323,
433545,
433692,
469181,
},
["Grupo de caza de Señores del Terror"] = {
350683,
},
["Invocar a Kael'thas"] = {
350684,
},
["Alma comestible"] = {
350685,
350686,
350688,
350697,
350699,
},
["Residuo de estigia"] = {
350690,
},
["Invocar a la baronesa Vashj"] = {
350693,
},
["[DNT] Kill Credit: Ceremony"] = {
350695,
},
["[DNT] Eye Bite Override"] = {
350698,
},
["Cadenas potenciadas"] = {
350702,
},
["Archivando"] = {
350704,
350705,
},
["Fuera de sí"] = {
350706,
350770,
350948,
351958,
},
["[DNT] Credit: Rare Relic Analyzed"] = {
350707,
},
["Iniciar las misiones de fase 2 del archivista"] = {
350709,
},
["Corrupción perezosa"] = {
350713,
351835,
},
["Misión diplomática"] = {
350714,
},
["Viaje baboso"] = {
350715,
350716,
350718,
},
["Kevin"] = {
350719,
351050,
},
["Heraldo de la llama de Theotar"] = {
350722,
},
["Bilis creciente"] = {
350723,
350724,
},
["Montura babosa"] = {
350725,
350728,
},
["Bendición de miradaoscura"] = {
350726,
},
["[DNT] Ready Spotlight"] = {
350729,
352137,
},
["[DNT] Start Note Sequence"] = {
350730,
358024,
},
["Improvisación con cuerno"] = {
350731,
359291,
},
["Patrón de eliminación"] = {
350735,
},
["Maw Power (Start at 45)  [DNT]"] = {
350739,
},
["Maw Power (Start at 00)  [DNT]"] = {
350740,
},
["Maw Power (Start at 80)  [DNT]"] = {
350741,
},
["Energize (Fills in 45s) [DNT]"] = {
350742,
},
["Energize (Fills in 70s/50s for N and LFR) [DNT]"] = {
350743,
},
["Avance de Skyja"] = {
350745,
},
["Proyectil de baba"] = {
350749,
350750,
357013,
},
["Volar al Bastión Celestial"] = {
350751,
},
["Attendant Wounded Visual (DNT)"] = {
350757,
350955,
350956,
351154,
},
["[DNT] Dummy Ping"] = {
350759,
350781,
450814,
460235,
465263,
467038,
1219693,
1221651,
1221656,
1221667,
1224347,
1224402,
1224518,
1250001,
},
["Mirada aniquiladora"] = {
350763,
350764,
351189,
351413,
351421,
},
["Fuerza de la maldita"] = {
350765,
},
["[DNT] Kill Credit: Kill Objective"] = {
350767,
350895,
354452,
},
["[DNT] Teleport to Bastion"] = {
350768,
354423,
354454,
357688,
},
["Drenar Val'kyr"] = {
350771,
},
["Send Event: Draka Leaves Loc 1 [DNT]"] = {
350774,
351046,
},
["[DNT] Instrument Sheath Visuals"] = {
350776,
},
["[DNT] Vehicle Invis - Hide Driver"] = {
350784,
},
["[DNT] Summon"] = {
350789,
350791,
350792,
350793,
350794,
350795,
368517,
368772,
368780,
368782,
368784,
368786,
368872,
368878,
368879,
368880,
369087,
369115,
369120,
369121,
369171,
375098,
375482,
399781,
399794,
399795,
399796,
399981,
406544,
407080,
408765,
408766,
411063,
417262,
418772,
419191,
419513,
421587,
425826,
425973,
426005,
431529,
434229,
435649,
435716,
436013,
436025,
437179,
437211,
437213,
437217,
441726,
444447,
456794,
456796,
459660,
463041,
1221333,
1225510,
1227138,
1227139,
1231785,
1250160,
1250410,
1267130,
1268712,
1279053,
1279386,
1279391,
1279393,
1281343,
1281367,
1281369,
1281430,
1287203,
1287218,
1297430,
1297434,
1297436,
1298356,
1298358,
1301828,
},
["[DNT] Vocal Area Trigger Visual"] = {
350790,
},
["Tiranía desatada"] = {
350801,
358843,
},
["Crowd (DNT)"] = {
350802,
359966,
},
["Energía en colapso"] = {
350804,
},
["Hora final"] = {
350805,
350811,
350838,
350841,
350843,
1253805,
},
["Angustia del Carcelero"] = {
350808,
350809,
352559,
355756,
},
["Angustia en expansión"] = {
350816,
351827,
355753,
355754,
},
["Bonus de botín: esencia oscurecedora"] = {
350818,
},
["Waygate Scene (DNT)"] = {
350821,
},
["[DNT] Personal Phase"] = {
350822,
},
["[DNT] Despawn Personal Phase"] = {
350823,
362570,
397728,
},
["Barrera animática"] = {
350824,
350825,
},
["Eco de la eternidad"] = {
350826,
},
["Vínculo mortal"] = {
350828,
351143,
351155,
354772,
},
["Alma incorpórea"] = {
350829,
354015,
354042,
},
["Start Stitching [DNT]"] = {
350833,
},
["Stitching [DNT]"] = {
350834,
350863,
350864,
350887,
350888,
357838,
},
["Ecos de dolor"] = {
350835,
357733,
},
["Decrement Aura Stack [DNT]"] = {
350836,
},
["[DNT] Death Plane"] = {
350840,
362386,
366746,
385600,
427195,
427196,
429985,
465059,
1234589,
1325797,
1325803,
},
["[DNT] Kill Credit: Champion Chosen"] = {
350845,
},
["Haz de desolación"] = {
350846,
350847,
355914,
358610,
},
["Invocar a Winslow Cisne"] = {
350848,
350879,
},
["Invocar a Atrapamoscas"] = {
350849,
350883,
},
["Invocar al maestro de la cocción Yetch"] = {
350850,
350881,
},
["Río de las Almas"] = {
350851,
},
["Invocar a Kearnen la Cortante"] = {
350852,
350859,
},
["Invocar a Tronchaleta"] = {
350853,
350886,
},
["Descarga de hiperluz"] = {
350854,
350856,
350858,
350860,
350875,
350885,
351080,
351493,
356499,
},
["Incursión de velocidad"] = {
350855,
},
["Sudario de alma en pena"] = {
350857,
},
["9.1 Maw Assault - Maldraxxus - Clean up Champion Quests (MDE)"] = {
350861,
},
["Poderío maldito"] = {
350865,
},
["Asesino de desafío"] = {
350871,
350873,
},
["Teletransporte a Exoramas"] = {
350874,
},
["[DNT] Sound Loop Intro"] = {
350878,
},
["Asesino de esbirros"] = {
350880,
350882,
},
["Inicio de disolución del Prelado"] = {
350890,
},
["[DNT] Conversation Timing Aura"] = {
350891,
},
["De caza con Khaliiq"] = {
350896,
350897,
},
["Animación"] = {
350898,
387730,
1303334,
},
["Ojo de tallador"] = {
350899,
351414,
},
["Drenar encantamiento"] = {
350900,
},
["Explosión por cocción"] = {
350907,
},
["[DNT] Ghost Timing Aura"] = {
350908,
},
["Bálsamo de alma"] = {
350909,
350910,
350911,
356775,
356776,
},
["Robar instrumento"] = {
350915,
},
["Embate de seguridad"] = {
350916,
359028,
},
["[DNT] Shield Visuals"] = {
350917,
},
["Campeón de la muerte"] = {
350918,
},
["Control de masas"] = {
350919,
350921,
},
["Reliquia de progenitor"] = {
350920,
354492,
},
["Grito amenazador"] = {
350922,
},
["Efectos de aparición de ladrón"] = {
350925,
},
["Succionar fantasmagorías"] = {
350928,
},
["Campeona de la muerte"] = {
350930,
},
["Resguardo fantasmagórico"] = {
350931,
},
["Portal de Las Fauces"] = {
350933,
354738,
355107,
470258,
472564,
472940,
},
["Efecto de aparición"] = {
350934,
},
["Coraza de hueso resucitado"] = {
350935,
351433,
},
["Equipo mnemónico"] = {
350936,
351687,
351697,
351698,
351699,
351700,
351703,
},
["Ve'nari Summon (DNT)"] = {
350937,
350938,
},
["Sentado y tragando"] = {
350939,
},
["Ve'nari Stealth Gauntlet (DNT)"] = {
350942,
},
["Tragando"] = {
350947,
},
["Korthia Scene (DNT)"] = {
350949,
},
["Ping Ve'nari (DNT)"] = {
350950,
},
["Eye of the Jailer Scene (DNT)"] = {
350953,
},
["Find Clue Credit [DNT]"] = {
350954,
},
["Ve'nari Check for Player Distance (DNT)"] = {
350957,
},
["Salvado"] = {
350963,
},
["Patrón de púa 03: cuatro cuadrantes"] = {
350965,
},
["Patrón de púa 04: cruz y a la inversa"] = {
350966,
},
["Réquiem de pavor"] = {
351043,
351044,
},
["Sonido de dolor"] = {
351045,
},
["Golpe mediato"] = {
351047,
352796,
},
["[DNT] Kill Credit: Incense"] = {
351048,
351784,
},
["[DNT] Kill Credit: Anima"] = {
351049,
},
["Muerte de la baba"] = {
351053,
},
["Toast: Amenities - Decoration 1 (Fires) [DNT]"] = {
351055,
},
["Reubicar reliquias"] = {
351061,
},
["Salir de las gestas"] = {
351065,
},
["Repulsión periódica"] = {
351069,
},
["Conmoción por descarga"] = {
351070,
},
["Invocar: alataxi"] = {
351071,
351072,
},
["Toast: Amenities - Refreshment 1 (Serve Tea) [DNT]"] = {
351076,
},
["Mawsworn Troops (DNT)"] = {
351079,
},
["Invocar: Kleia"] = {
351083,
351084,
352266,
352267,
},
["Vínculo con reliquia"] = {
351088,
},
["Muda de suela"] = {
351089,
351913,
351914,
351915,
351917,
},
["Acoso"] = {
351090,
},
["Costura resistente"] = {
351093,
351921,
351922,
},
["Fragmentación de energía"] = {
351095,
351096,
351098,
351099,
351101,
},
["Cancelar Invocar: Kleia"] = {
351097,
},
["Transición de fase"] = {
351102,
351104,
385989,
441425,
1235601,
},
["Tormenta de shurikens"] = {
351119,
351120,
351121,
351122,
},
["[DNT] Vehicle Channel"] = {
351128,
},
["Favor de dragón"] = {
351135,
352153,
352166,
352168,
352174,
352485,
352699,
354236,
354237,
354320,
},
["Cutscene Test (DNT)"] = {
351137,
},
["Códice del vigor renovado"] = {
351138,
},
["Patrón de púa 05: dirección al azar de las columnas"] = {
351144,
},
["Atrapar el alma"] = {
351145,
351206,
351209,
351210,
},
["Mejor en equipo"] = {
351146,
352498,
352527,
358879,
472357,
},
["Senda de los devotos"] = {
351147,
352874,
352875,
352876,
},
["Resolución renovada"] = {
351149,
352916,
352917,
352918,
},
["Llamar brutos"] = {
351150,
},
["[DNT] Impaled by a Spear"] = {
351151,
},
["Marcar a Kleia"] = {
351152,
352864,
},
["Invocar primera criatura"] = {
351164,
},
["Iniciar segunda oleada"] = {
351165,
351183,
351184,
},
["[DNT] Summon Kah-Than"] = {
351166,
351167,
351367,
351368,
},
["[DNT] Dismiss Kah-Than"] = {
351168,
351681,
},
["Lanza Corazón Veraz"] = {
351169,
351170,
351188,
351936,
356062,
356552,
356553,
358878,
},
["Portal Arrive (DNT)"] = {
351171,
357511,
},
["Bolvar Arrives (DNT)"] = {
351177,
},
["Golpe azotador"] = {
351178,
351179,
351181,
},
["Herida azotadora"] = {
351180,
},
["Patrón de púa 06: dirección al azar de las filas"] = {
351186,
},
["[DNT] Deny Aura"] = {
351192,
},
["Rayo de especulador potenciado"] = {
351196,
},
["Elevar horcas"] = {
351203,
},
["Grupo de presentación de Chelra"] = {
351204,
},
["Nal'ragas"] = {
351207,
},
["Limpieza del grupo de presentación de Chelra"] = {
351208,
},
["¡Enfurecido!"] = {
351211,
351243,
},
["Sufrimiento moribundo"] = {
351215,
351994,
},
["Bis de Tormento"] = {
351216,
351218,
351219,
351220,
351227,
351576,
351577,
351578,
351579,
352304,
352667,
354584,
},
["Crédito de muerte: Lanza de corazón sincero"] = {
351217,
},
["Odyn Informed Conversation [DNT]"] = {
351224,
},
["Alma esparcida"] = {
351229,
351230,
351231,
351232,
352066,
},
["Rostro"] = {
351239,
367996,
368437,
372014,
1253994,
1253995,
1254008,
},
["Aspirante"] = {
351242,
},
["[DNT] Nikolon and Uther are Near"] = {
351246,
},
["[DNT] Summon Nikolon"] = {
351247,
},
["Maintain Guardians [DNT]"] = {
351249,
},
["With Moonberry [dnt]"] = {
351250,
},
["With Cudgelface [dnt]"] = {
351251,
},
["[DNT] Kill Ping Kah-Than"] = {
351254,
},
["[DNT] Artifact Ping Kah-Than"] = {
351255,
351256,
351257,
351258,
},
["[DNT] Kah-Than Delay"] = {
351259,
},
["Cuerno de forja"] = {
351260,
},
["Forging Minigame Tracking Aura (DNT)"] = {
351261,
1221244,
1253481,
},
["Forging Minigame Failed (DNT)"] = {
351262,
1221248,
1253084,
},
["Add Flux (DNT)"] = {
351263,
},
["Add Bone Dust (DNT)"] = {
351264,
},
["Add Mead (DNT)"] = {
351265,
},
["Trigger Flux Visual (DNT)"] = {
351266,
1221294,
},
["Trigger Bone Dust Visual (DNT)"] = {
351267,
},
["Trigger Mead Visual (DNT)"] = {
351268,
},
["Remove a Stack of Forging Minigame Tracking Aura (DNT)"] = {
351269,
1221297,
1253170,
},
["Trigger Remove Flux (DNT)"] = {
351270,
},
["Trigger Remove Bone Dust (DNT)"] = {
351271,
},
["Trigger Remove Mead (DNT)"] = {
351272,
},
["Credit - Horn Bindings Placed [DNT]"] = {
351273,
},
["Bind Ilskahorn (DNT)"] = {
351274,
},
["Transportando objetos"] = {
351275,
},
["Darkmoon Dance Competition - Play Scene - Pro"] = {
351277,
},
["Darkmoon Dance Competition - Play Scene - Master"] = {
351278,
},
["Las Fauces"] = {
351279,
352902,
},
["Draka - Aura de aparición"] = {
351280,
},
["Send Event: Dredger Pickup [DNT]"] = {
351282,
},
["PH Leather Glove Cantrip"] = {
351283,
},
["PH Leather Gloves Cantrip"] = {
351284,
},
["Cólera de Renathal"] = {
351285,
351693,
},
["Ping Prisoners (DNT)"] = {
351286,
},
["Rearm Aura Check"] = {
351289,
},
["Ascuas de forja"] = {
351293,
351300,
383912,
},
["Evento del juego enviado a Engendrar clon"] = {
351294,
},
["Parasol anti-Fauces"] = {
351295,
},
["Ascuas virulentas"] = {
351296,
351298,
},
["[DNT] Ping Nikolon"] = {
351297,
351302,
},
["[DNT] Permanent Feign Death - Protector"] = {
351299,
},
["Escena: aparición de Mal'Ganis"] = {
351303,
},
["Vigor detestable"] = {
351307,
},
["Primera técnica"] = {
351308,
351316,
},
["[DNT] Sound Loop Middle"] = {
351309,
},
["[DNT] Sound Loop End"] = {
351310,
},
["Destroying (DNT)"] = {
351311,
},
["[DNT] Kill Credit: Offering"] = {
351312,
},
["[DNT] Set Music to Zero"] = {
351315,
},
["Orbe decrépito"] = {
351317,
351327,
},
["Dragging Attendant (DNT)"] = {
351318,
351321,
},
["[DNT] Cypher: Glyphic (Basic)"] = {
351322,
},
["Permanent Feign Death (Untrackable)"] = {
351325,
},
["Encantamiento natopiedra"] = {
351329,
},
["Invocar a Navrataal"] = {
351331,
},
["[DNT] Fractal Lore (Small)"] = {
351332,
},
["Montar en Navrataal"] = {
351333,
},
["[DNT] Credit: Small Console Activated"] = {
351335,
},
["[DNT] Activate Console: Lore (Small, Random)"] = {
351336,
},
["Retroalimentación"] = {
351339,
360466,
},
["No hay daño de caída"] = {
351342,
397777,
},
["El escriba del destino al descubierto"] = {
351344,
},
["Quest Launch - Birds of a Feather [DNT]"] = {
351346,
},
["[DNT] Set Music to One"] = {
351348,
},
["Invocar fantasma del dolor"] = {
351349,
351350,
351351,
351774,
351775,
351776,
351968,
},
["Transferal (DNT)"] = {
351352,
},
["Invocar orbes decrépitos"] = {
351353,
},
["Carry Fae Lamp [DNT]"] = {
351356,
352453,
},
["[DNT] Generic - Kyrian Ready Omni 50%"] = {
351361,
},
["Nueva partida"] = {
351370,
1252128,
},
["Llama imperecedera"] = {
351371,
351381,
},
["[DNT] Ping Kah-Than Quest Done"] = {
351373,
},
["[DNT] Nothing Happens"] = {
351374,
},
["[DNT] Fractal Lore (Very Small)"] = {
351375,
},
["Marca de los Corazongélido"] = {
351378,
},
["Marca de Skoldus"] = {
351379,
},
["Marca de las Cámaras de Fracturas"] = {
351382,
},
["Llama renacida"] = {
351385,
},
["Marca de las Forjas de Almas"] = {
351390,
},
["Ping - Everlasting Flame"] = {
351395,
},
["Marca de Mort'regar"] = {
351396,
},
["Marca de La Parte Alta"] = {
351397,
},
["Bastón hendido"] = {
351398,
},
["[DNT] Chain Pile Visual"] = {
351400,
},
["Protocierre mezzónico"] = {
351405,
366042,
366106,
},
["Líder de manada espinatrueno legado"] = {
351408,
},
["Actuate Lever on Staff"] = {
351411,
},
["Teletransporte a planta"] = {
351418,
351428,
352495,
},
["Cosmetic - Attack2HL (Target Parry)"] = {
351443,
},
["Teletransportador de flujo de ánima"] = {
351448,
},
["Réplica a la primera técnica"] = {
351450,
},
["Enfoque aletargante"] = {
351452,
},
["Reiniciar partida"] = {
351453,
351478,
351842,
351942,
352349,
},
["Grab [DNT]"] = {
351458,
},
["Maw Dead State (DNT)"] = {
351460,
},
["Senku"] = {
351461,
},
["[DNT] Dominate"] = {
351463,
365010,
},
["Stunned [DNT]"] = {
351464,
},
["Muy confuso"] = {
351465,
},
["Montar en centurión"] = {
351467,
351468,
},
["Aura de Las Fauces"] = {
351473,
},
["[DNT] Fade to Black"] = {
351474,
351475,
360055,
360056,
365580,
365581,
366208,
366209,
366973,
366997,
369445,
422408,
422411,
447184,
473865,
473866,
1223128,
1247586,
1247587,
1247589,
1247590,
1293629,
},
["Bendición del alma presta"] = {
351486,
},
["La esperanza nunca se pierde"] = {
351489,
353192,
},
["17.º aniversario de WoW"] = {
351490,
},
["La luz del camino"] = {
351491,
352981,
},
["Explosión de centurión"] = {
351494,
351508,
},
["[DNT] Force Demon Creator to Fade"] = {
351495,
},
["Señor del Terror - Tavian"] = {
351501,
},
["Hechizo de Burbuja y Marcar aliados"] = {
351515,
},
["Invocar jefe guardián"] = {
351526,
},
["Carga sobrenatural"] = {
351527,
351531,
351561,
},
["Lanzar rosa"] = {
351529,
},
["Heirmir Summon (DNT)"] = {
351530,
351532,
},
["Bendición del alma resistente"] = {
351534,
},
["Bendición del alma vengativa"] = {
351549,
354276,
},
["Golpes disminuidos"] = {
351550,
},
["Tiro lejano de ánima"] = {
351553,
351622,
},
["Pulsar el botón de la palanca"] = {
351558,
},
["Credit - Odyn Informed [DNT]"] = {
351560,
},
["[DNT] Entered Room"] = {
351563,
353838,
},
["Bastón hendido 2"] = {
351566,
},
["Bastón hendido 3"] = {
351568,
},
["¡Inténtalo todo!"] = {
351569,
},
["Truco de Bayalunar"] = {
351572,
351688,
351848,
352729,
353364,
},
["Señora del Terror - Solivane"] = {
351573,
},
["Señora del Terror - Nadras"] = {
351574,
},
["Previsualización de Bis de Tormento"] = {
351584,
351585,
351586,
351587,
},
["Receptáculo de tormento"] = {
351588,
},
["Ping Heirmir (DNT)"] = {
351590,
351595,
},
["First Anima Trail (DNT)"] = {
351604,
},
["[DNT] Kill Credit: Anima Channeler"] = {
351606,
},
["[DNT] Kill Credit: Anima Gate Controller"] = {
351608,
},
["Bombardeo de ánima"] = {
351609,
},
["[DNT] Loaded"] = {
351611,
},
["[DNT] Play Beam Scene"] = {
351614,
},
["[DNT] Summon Devourer Mauler"] = {
351617,
},
["[DNT] Dummy - Nothing Happens"] = {
351618,
},
["[DNT] Interact Anima Fissure - Effects"] = {
351619,
},
["Forma de dracthyr"] = {
351624,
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
["Leap to Battle (DNT)"] = {
351628,
},
["Daño enfriado o daño contra enemigos congelados"] = {
351635,
},
["Gusadorno de amatista perfecto"] = {
351636,
},
["[DNT] Generic Arbiter Vision Shader"] = {
351638,
},
["Soltar objetos"] = {
351645,
},
["Nova de hiperluz"] = {
351646,
351665,
},
["Primus's Message (DNT)"] = {
351648,
},
["[DNT] Periodic Riding Check"] = {
351656,
},
["Play RTC"] = {
351659,
351660,
},
["Tocar la campana"] = {
351674,
},
["Send Event: Move to Hub 2 [DNT]"] = {
351677,
352892,
},
["Teletransporte de campana"] = {
351678,
},
["Bolsa volátil"] = {
351679,
351682,
367901,
367902,
},
["Invocar destino"] = {
351680,
351685,
353044,
},
["Cicatrices del destino"] = {
351690,
},
["[DNT] Stone Gorging"] = {
351691,
351692,
},
["Teletransporte a: Espejo 1A"] = {
351695,
},
["Mercader"] = {
351704,
352124,
1320449,
1331605,
},
["Heal Self Max (DNT)"] = {
351705,
430004,
},
["[DNT] Summon Bell Loc A"] = {
351707,
},
["Sosteniendo un alma"] = {
351708,
},
["Teletransporte a: Espejo 1B"] = {
351709,
},
["[DNT] Summon Bell Loc B"] = {
351710,
},
["[DNT] Summon Bell Loc C"] = {
351711,
},
["Teletransporte a: Espejo 2A"] = {
351712,
},
["Teletransporte a: Espejo 2B"] = {
351713,
},
["Teletransporte a: Espejo 3B"] = {
351714,
},
["Teletransporte a: Espejo 4B"] = {
351715,
},
["Teletransporte a: Espejo 3A"] = {
351716,
},
["Leaving Scholar's Den (DNT)"] = {
351718,
},
["Teletransporte a: Espejo 4A"] = {
351720,
},
["Refuerzo: imparable"] = {
351721,
351722,
351725,
363245,
363246,
},
["Restauración de reliquia"] = {
351723,
352332,
356978,
356979,
356980,
356989,
356991,
356992,
356993,
356994,
356996,
356997,
356999,
357000,
357001,
357002,
357005,
357006,
357007,
357009,
357010,
},
["Invocar: vermis de ánima"] = {
351737,
351739,
},
["Gladiador de la torre"] = {
351738,
},
["Rotación de hechizos de especulador potenciado"] = {
351740,
},
["Cancelar invocación: vermis de ánima"] = {
351741,
},
["[DNT] Message to Player"] = {
351742,
355397,
355878,
},
["[DNT] End Fatescribe Phase"] = {
351745,
},
["[DNT] Reveal Abandon"] = {
351746,
},
["Siempre es la hora del té"] = {
351747,
353334,
},
["La vida no es más que el aperitivo"] = {
351748,
353365,
},
["Focused Light Beam [DNT]"] = {
351749,
351805,
351806,
351807,
351812,
351813,
351814,
351815,
354241,
},
["Detalle para los invitados"] = {
351750,
354024,
359040,
401048,
401049,
},
["Maldición de remanente de alma"] = {
351753,
},
["Baliza de la matriz"] = {
351754,
},
["Matrix Beacon (DNT)"] = {
351755,
387759,
},
["[DNT] Client A - Zovaal's Cauldron"] = {
351756,
351757,
},
["Mareahonda"] = {
351759,
},
["Caparazón congelado"] = {
351762,
},
["Phase 01"] = {
351763,
351764,
351765,
},
["[DNT] Dreadlord Change"] = {
351772,
},
["[DNT] Quest Accept Ping Kah-Than"] = {
351777,
},
["[DNT] Ready For Ruins"] = {
351778,
354437,
},
["Nova agonizante"] = {
351779,
351787,
351794,
},
["[DNT] Dummy Aura"] = {
351780,
395415,
403197,
410782,
431827,
432619,
436281,
450717,
450722,
450723,
450724,
456443,
458323,
459847,
464690,
464891,
464892,
464898,
464900,
464901,
464902,
464913,
1223575,
1223576,
1223577,
1224516,
1228286,
1233100,
1234715,
1235772,
1235773,
1235774,
1235823,
1240294,
1240467,
1240490,
1240491,
1240492,
1250464,
1250465,
1250466,
1253943,
1300972,
},
["[DNT] Cave Found Ping Kah-Than"] = {
351781,
},
["Portal from Korthia Hub to Ve'nari TEMP(DNT)"] = {
351782,
},
["[DNT] Kill Credit: Journal"] = {
351783,
},
["[DNT] Kill Credit: Search Complete"] = {
351785,
},
["[DNT] Is Search Complete"] = {
351786,
},
["Transfer Failure (DNT)"] = {
351788,
},
["[DNT] Journal Ping Kah-Than"] = {
351789,
},
["[DNT] Incense Ping Kah-Than"] = {
351790,
},
["[DNT] Ruins Complete Ping Kah-Than"] = {
351791,
},
["Protocolo de seguridad de transferencia"] = {
351792,
},
["Ver con claridad"] = {
351793,
},
["Credit - Aural Sequencer 1 Placed [DNT]"] = {
351795,
},
["Credit - Aural Sequencer 2 Placed [DNT]"] = {
351796,
},
["Credit - Aural Sequencer 3 Placed [DNT]"] = {
351797,
},
["Feathers Found [DNT]"] = {
351798,
},
["Ping Helya to React (DNT)"] = {
351800,
},
["Maw Power (Give +40 Energy)  [DNT]"] = {
351801,
},
["Poder sobrenatural"] = {
351809,
470433,
},
["Inicio de escena: Muerte del jefe de Las Fauces"] = {
351819,
},
["End RTC: Maw Boss Death [DNT]"] = {
351820,
},
["Aura bloqueadora"] = {
351822,
352921,
354327,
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
["Boss Dead [DNT]"] = {
351823,
},
["Acaparamiento de ánima"] = {
351828,
351829,
351830,
351831,
353225,
353226,
},
["[DNT] Revealed Ping Fatescribe"] = {
351839,
},
["Agrupando"] = {
351843,
},
["Hidden FX [DNT]"] = {
351846,
353054,
},
["Dinarratas de cola larga"] = {
351847,
},
["Capa etérea"] = {
351849,
457022,
},
["Enfermedad de dinarrata"] = {
351850,
},
["Ethereal Cloak Button [DNT]"] = {
351851,
},
["Explosión de dinarrata"] = {
351852,
351859,
},
["Hear Plan Credit [DNT]"] = {
351853,
},
["Disguise Obtained Credit [DNT]"] = {
351854,
},
["Interact (Send Event) [DNT]"] = {
351855,
359771,
362591,
362989,
397361,
},
["Cosmetic - Alpha State 0% (while Dead) (MDE)"] = {
351858,
},
["Portal de salida de la filacteria"] = {
351860,
},
["Aplastarrocas"] = {
351862,
357136,
357137,
357138,
357139,
},
["Alto ahí"] = {
351865,
},
["Brebajes caóticos"] = {
351866,
},
["Oleada inquietante"] = {
351869,
351870,
352271,
354070,
359134,
},
["Golpes parasitantes"] = {
351871,
382258,
},
["[DNT] Cancel Aura"] = {
351873,
356478,
369000,
369001,
369002,
369003,
369004,
398537,
399990,
424525,
426549,
452275,
453891,
453907,
455513,
458883,
465472,
467483,
467982,
471614,
472048,
1216917,
1226695,
1226938,
1235598,
1239365,
1268740,
1270374,
1270388,
1270389,
1270390,
1272291,
1284812,
1288755,
1290663,
1290693,
1291711,
1291829,
1291864,
1293595,
1294047,
1295194,
1296171,
1300592,
1302387,
1315463,
1318911,
1325498,
1325752,
},
["Destrucción vengativa"] = {
351875,
352292,
352293,
},
["Lanza de Korayn"] = {
351878,
},
["Force Cast [DNT]"] = {
351879,
},
["Jump to Caster [DNT]"] = {
351880,
},
["Cólera de rastreo"] = {
351881,
352005,
},
["Hacer sonar el cuerno"] = {
351894,
},
["Exaltación temporal"] = {
351896,
403540,
405926,
405941,
405943,
406243,
406284,
406367,
406393,
406396,
406492,
406498,
},
["Piel claveteada"] = {
351897,
},
["Limpieza de brebajes caóticos"] = {
351898,
},
["Pollo del río de almas"] = {
351899,
352919,
353996,
},
["Invocar a Gatamatos"] = {
351900,
351901,
351906,
},
["Invocar a Andira"] = {
351902,
},
["Recompensas"] = {
351903,
},
["In Scenario (DNT)"] = {
351904,
},
["Inspeccionar alma"] = {
351909,
351910,
},
["Alma digna"] = {
351911,
},
["Appear (DNT)"] = {
351925,
},
["Técnica secreta de So'leah"] = {
351926,
351927,
351952,
351953,
368509,
368510,
368512,
368513,
},
["Warm Up Primus Scenario - (STM)"] = {
351929,
},
["[DNT] Periodic Wave Spawn Control Aura"] = {
351930,
},
["Portadolor"] = {
351931,
358270,
},
["Mawsworn Invis (DNT)"] = {
351932,
},
["Interact (Summon Tubbins) [DNT]"] = {
351933,
},
["Teleport to Tremaculum Wall [DNT]"] = {
351934,
352298,
352544,
},
["¡Moche al rescate!"] = {
351935,
},
["Summon: Gubbins [DNT]"] = {
351940,
},
["[DNT] In Market Tracking Aura"] = {
351943,
},
["Puzle deslizante"] = {
351944,
},
["Clue 1 Credit [DNT]"] = {
351947,
},
["Clue 2 Credit [DNT]"] = {
351949,
},
["Clue 3 Credit [DNT]"] = {
351950,
},
["Clue 4 Credit [DNT]"] = {
351951,
},
["Maza de carga"] = {
351959,
},
["Maza estática"] = {
351961,
358919,
},
["Primus Beam (DNT)"] = {
351963,
},
["Ritual de la Corte de los Cosechadores"] = {
351964,
},
["Jailer Beam (DNT)"] = {
351965,
},
["Energías erráticas"] = {
351966,
351971,
351973,
351974,
353400,
453331,
453332,
453333,
453335,
},
["Realinear el destino"] = {
351969,
353428,
357739,
},
["Seguimiento de Sangría: Girs"] = {
351970,
},
["Sangre de la manada"] = {
351977,
},
["Seguimiento de Sangría: Frekki"] = {
351980,
},
["Seguimiento de Sangría: Hrodvetni"] = {
351981,
},
["Seguimiento de Sangría: Vargir"] = {
351982,
},
["Seguimiento de Sangría: Vanargun"] = {
351983,
},
["Credenciales fraudulentas"] = {
351986,
351987,
},
["Punch Repeatedly [DNT]"] = {
351990,
},
["Disparo con ancla"] = {
351995,
352345,
},
["Servir té"] = {
351996,
},
["Té de ascendiente de Theotar"] = {
351997,
},
["Medallón de cólera"] = {
351999,
356125,
357453,
358534,
},
["[DNT] Client B - Zovaal's Cauldron"] = {
352001,
},
["Invocar remanentes A"] = {
352006,
352007,
352008,
},
["Invocar remanentes B"] = {
352009,
352010,
},
["Invocar remanentes C"] = {
352011,
},
["Invocar remanentes D"] = {
352012,
},
["Angustiado"] = {
352014,
449125,
449204,
1250739,
},
["Seamless Transfer to Scenario (DNT)"] = {
352015,
},
["Torturador de almas"] = {
352016,
352037,
352074,
354165,
354166,
},
["Activar núcleo de energía A"] = {
352017,
},
["Invocación de lava"] = {
352018,
},
["Salto al fin del pedestal"] = {
352024,
},
["Magia perversa"] = {
352027,
352033,
363239,
},
["Cosmetic - Fireball Always misses"] = {
352050,
},
["Oleada necrótica"] = {
352051,
362778,
394698,
1257088,
},
["Bolas con pinchos"] = {
352052,
358989,
359400,
359495,
},
["Active Energy Core A Player Trigger"] = {
352053,
},
["Protocolo de vigilancia"] = {
352054,
354245,
355165,
},
["Aterrizaje de Xandria"] = {
352056,
},
["Generar dinero"] = {
352058,
},
["Cloud Visual (DNT)"] = {
352064,
},
["Convocar soldado"] = {
352068,
352078,
1221759,
1221761,
1221789,
},
["Cancel Active Energy Core Trigger Player"] = {
352071,
},
["Telar de destinos"] = {
352075,
352088,
352232,
352235,
352236,
352237,
352243,
352244,
352762,
352765,
352991,
353006,
353007,
353015,
353499,
353549,
353576,
353583,
353600,
356513,
356514,
359356,
},
["Elevador de subida"] = {
352076,
354967,
356555,
473581,
},
["[DNT] In Combat Ping"] = {
352077,
},
["[DNT] Out of Combat Ping"] = {
352079,
},
["[DNT] Cower Trigger"] = {
352080,
},
["Credenciales aceptables"] = {
352081,
352091,
},
["Pústulas convulsas"] = {
352086,
},
["Exit Arena (DNT)"] = {
352087,
},
["Enter Arena (DNT)"] = {
352089,
},
["Marcha de los Renegados"] = {
352090,
352092,
352094,
352096,
352899,
352900,
352901,
359354,
},
["Descarga kyriana"] = {
352093,
352111,
},
["Potenciación de Torghast"] = {
352101,
},
["Rastro viscoso"] = {
352108,
352427,
},
["Maniobras ondulantes"] = {
352109,
352561,
352562,
},
["Moquito de Kevin"] = {
352110,
352500,
358127,
},
["Recuperación en masa"] = {
352112,
},
["Libre de tormento"] = {
352113,
352114,
},
["Disfraz poco convincente"] = {
352115,
},
["Perseverancia potenciada"] = {
352118,
352577,
352594,
},
["[DNT] Ground Visuals"] = {
352119,
},
["[DNT] Merchant Trade Area Visuals"] = {
352120,
},
["[DNT] Prepurchase Glow"] = {
352121,
},
["[DNT] Player Trade EAB"] = {
352122,
},
["Objetos comerciables"] = {
352123,
},
["Ópalo mate"] = {
352125,
},
["Tela raída"] = {
352127,
},
["Pan duro"] = {
352128,
1280854,
},
["Especias baratas"] = {
352129,
},
["Frasco dañado"] = {
352130,
},
["Martillo de guerra agrietado"] = {
352131,
},
["Diario desgastado"] = {
352132,
},
["Tambor común"] = {
352133,
},
["Calavera polvorienta"] = {
352134,
},
["Grito de alma en pena"] = {
352141,
352142,
352143,
352144,
352147,
355935,
357330,
358023,
358026,
},
["Arenga"] = {
352145,
353215,
353260,
},
["Aire de ventilación"] = {
352157,
352982,
},
["¡Pillado!"] = {
352160,
353109,
353229,
353480,
370823,
424061,
1263120,
1287727,
},
["Vuelo en las Tierras Sombrías"] = {
352177,
},
["[DNT] Wrapper Phase 2"] = {
352178,
},
["Cosmetic - Sit and Chug (DNT)"] = {
352179,
},
["Núcleo de flamaforja"] = {
352181,
},
["Ping Vehicle (DNT)"] = {
352183,
376665,
},
["Espectrómetro de resplandor de alma"] = {
352186,
352938,
352939,
352940,
358379,
},
["Adaptación reactiva"] = {
352187,
352789,
352790,
352791,
352792,
},
["Acelerador de ánima expansivo"] = {
352188,
353248,
353349,
360277,
},
["Dentro de la filacteria"] = {
352191,
},
["[DNT] Teleport to Spires of Ascension"] = {
352193,
},
["Recoger trozo de alma"] = {
352196,
},
["Portal from Skyhold to Oribos (DNT)"] = {
352197,
},
["[DNT] Cancel Dummy Aura"] = {
352200,
},
["Bolsa a rebosar"] = {
352201,
359108,
1244017,
},
["Cancel Carrying Venari Bag (DNT)"] = {
352202,
},
["Asked Ve'nari About Bag (DNT)"] = {
352203,
},
["Quest Launch - Overhearing Here [DNT]"] = {
352204,
},
["Revelación de Mal'Ganis"] = {
352207,
},
["Got Newly Forged Horn (DNT)"] = {
352210,
},
["Mezcla espantosa"] = {
352214,
352216,
352220,
352238,
352257,
352258,
352269,
355155,
},
["Aullidos de los atormentados"] = {
352215,
358327,
},
["[DNT] Spirit Transform"] = {
352217,
352218,
352219,
352221,
352222,
358869,
358870,
},
["Pisotón torturado"] = {
352223,
358328,
},
["Salir de la gesta del Prelado"] = {
352224,
},
["Actitud de guardián"] = {
352226,
},
["Los Nathrezim - Al abandonar"] = {
352227,
},
["Carretilla del té"] = {
352228,
352294,
},
["Condena volátil"] = {
352229,
352234,
363249,
},
["Alma condenada"] = {
352231,
352233,
363250,
363251,
},
["Shift Phase [DNT]"] = {
352240,
354181,
422421,
},
["Vermis de ánima"] = {
352245,
352246,
361261,
362921,
362922,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["Derrota de Mal'Ganis"] = {
352253,
354213,
354221,
},
["Invocar: Marileth"] = {
352254,
352255,
},
["Select Conversation [DNT]"] = {
352256,
369108,
},
["Ritual de dolor"] = {
352259,
352262,
352264,
352265,
},
["Ping: Kill Credit [DNT]"] = {
352261,
353950,
},
["Sanación de primera clase"] = {
352270,
352273,
},
["Cancelar invocaciones"] = {
352272,
363900,
365363,
365364,
365589,
387696,
1215860,
1225124,
1226346,
1269362,
},
["Entrega de primera clase"] = {
352274,
},
["La Legión Pétrea"] = {
352275,
},
["Move to Front of Primus (DNT)"] = {
352277,
},
["Fuerte de corazón"] = {
352280,
},
["Bind Val'kyr to Ilskahorn (DNT)"] = {
352281,
},
["Fuerte de mente"] = {
352282,
},
["Parasol de batalla de Troche"] = {
352285,
},
["Surprised [dnt]"] = {
352286,
},
["Ping Gubbins [DNT]"] = {
352287,
},
["Llamada de Choofa"] = {
352289,
},
["Placeholder RTC Announce"] = {
352290,
352291,
355478,
},
["Interact (Summon Temel) [DNT]"] = {
352297,
},
["Misión de Temel"] = {
352299,
},
["Veneno de sangre de gorm"] = {
352302,
},
["[DNT] Inside Boss Death Plane"] = {
352305,
362387,
366747,
},
["Mano de Bahmethra"] = {
352309,
},
["Eslabones de Bahmeht"] = {
352310,
},
["Bellota de ánima"] = {
352315,
},
["Credit - Ve'nari Consulted About Maw [DNT]"] = {
352324,
},
["Ve'nari Consulted Conversation [DNT]"] = {
352326,
},
["Llamas de la Forja de Almas"] = {
352327,
352331,
355707,
355709,
},
["[DNT] Learn Bananas"] = {
352329,
},
["¡Subyugado!"] = {
352335,
},
["TALK TO sTONEWRIGHT cREDITt [DNT]"] = {
352339,
},
["Acometida valerosa"] = {
352347,
},
["Embestida de los malditos"] = {
352348,
},
["Damas maléficas"] = {
352351,
},
["Ping Ve'nari Debug (DNT)"] = {
352352,
},
["[DNT] Incoming Appearance"] = {
352353,
},
["Cólera inmortal"] = {
352355,
354848,
},
["Presencia de las Forjas de Almas"] = {
352360,
},
["Trompazo y bombazo"] = {
352361,
},
["Presencia de los Corazongélido"] = {
352364,
},
["Piel de piedra regenerativa"] = {
352365,
352802,
},
["Pasos ágiles"] = {
352366,
354050,
354051,
354052,
},
["Forma de fase"] = {
352367,
},
["Remanente de tormentos olvidados"] = {
352368,
352571,
352573,
352575,
352576,
352578,
352579,
},
["Camino a la llave de escudo"] = {
352369,
352412,
},
["Camino de la llave de escudo"] = {
352370,
},
["Defecto fatal"] = {
352373,
354053,
354054,
},
["Unstable Energy Trigger A"] = {
352376,
},
["Presencia de Mort'regar"] = {
352377,
},
["Remanente: Poder de La Parte Alta"] = {
352382,
352384,
352473,
353651,
353653,
353654,
353655,
353657,
},
["Activar núcleo de energía"] = {
352383,
},
["Vínculo energizante"] = {
352385,
},
["Remanente: Ecos de Mort'regar"] = {
352387,
352389,
352491,
353668,
353671,
353672,
353673,
353674,
},
["Agarre de atormentador"] = {
352388,
352425,
},
["Explosiones de falla"] = {
352390,
352393,
355331,
},
["Convocar vigilantes"] = {
352391,
},
["Remanente: Calor de las Forjas de Almas"] = {
352392,
352397,
352398,
353676,
353678,
353679,
353680,
353681,
358892,
},
["Agarre modificado"] = {
352396,
352401,
352413,
406255,
441731,
1243006,
},
["Protección pecaminosa"] = {
352405,
352882,
},
["Tácticas de intimidación"] = {
352415,
353210,
353211,
},
["Carga de salto de Al'dalil"] = {
352416,
},
["Presencia en el campo de batalla"] = {
352417,
352858,
},
["[DNT] Portal Visual"] = {
352418,
356525,
358479,
358685,
427697,
446560,
451020,
1226766,
1269294,
1318521,
},
["Kill Credit: Poison Enemy [DNT]"] = {
352428,
},
["Elemailtal minúsculo en un sobre"] = {
352429,
352436,
352452,
352540,
},
["Blocker: Already Poisoned [DNT]"] = {
352434,
},
["Lanzamiento maldraxxi"] = {
352438,
357780,
},
["Vestigio de los orígenes"] = {
352439,
352443,
352444,
352445,
},
["Lanzamiento despreocupado"] = {
352440,
},
["Rompepiernas de la Cacería Salvaje"] = {
352441,
},
["Corona de flores de dragador"] = {
352442,
},
["Revestimiento viscoso"] = {
352448,
352451,
},
["Missile: Random [DNT]"] = {
352454,
363011,
363896,
},
["Grieving Visuals (DNT)"] = {
352455,
},
["¡Fiesta sorpresa!"] = {
352456,
},
["Cancel Grieving (DNT)"] = {
352457,
},
["Credit - Tears of the Damned Collected  [DNT]"] = {
352458,
},
["Done: Ping Temel [DNT]"] = {
352459,
},
["Regalo de bienvenida personalizado de Bayalunar"] = {
352460,
352642,
},
["Regalo de bienvenida de Bayalunar"] = {
352461,
352640,
354711,
},
["On Upper Ramparts [DNT]"] = {
352462,
},
["[DNT] Death Plane Suicide"] = {
352464,
352466,
352467,
353943,
363081,
369263,
395208,
409996,
451729,
451753,
1222808,
},
["[DNT] Heart of the Tarragrue"] = {
352468,
},
["[DNT] Cosmetic Kyrian Flying Faked Attack"] = {
352487,
},
["[DNT] Ping Defender"] = {
352488,
},
["[DNT] Cosmetic Stoneborn Flying Faked Attack"] = {
352490,
},
["Altar Activate [DNT]"] = {
352499,
352525,
},
["Fuerzas de flaqueza"] = {
352502,
352857,
352861,
},
["Corazones unidos"] = {
352503,
352871,
352881,
},
["Lead Ritual Wagon [dnt]"] = {
352505,
355221,
},
["Leading wagon [dnt]"] = {
352507,
},
["[DNT] Cosmetic Abomination Faked Attack"] = {
352509,
},
["Bendición de la Reina del Invierno: Invocar criatura"] = {
352510,
},
["Cólera de Kevin"] = {
352520,
352528,
352533,
352534,
},
["[DNT] Kyrian AoE Heal"] = {
352521,
},
["[DNT] Cosmetic Venthyr Faked Attack"] = {
352529,
},
["Absorber Cólera de Kevin"] = {
352532,
},
["Ayuda de Kevin"] = {
352536,
},
["[DNT] Ire Visual"] = {
352537,
},
["Second Anima Trail (DNT)"] = {
352539,
},
["Criando a Apestoso"] = {
352541,
},
["Crecen tan rápido..."] = {
352543,
352712,
352713,
352714,
352715,
352716,
352717,
},
["Summon: Stinky [DNT]"] = {
352545,
352711,
},
["[DNT] Teleporter Visual"] = {
352548,
429341,
},
["Remátalo con estilo"] = {
352565,
},
["[DNT] Summon Bell Loc D"] = {
352566,
},
["[DNT] Summon Bell Loc E"] = {
352567,
},
["[DNT] Summon Bell Loc D - Delay"] = {
352568,
},
["[DNT] Summon Bell Loc E - Delay"] = {
352569,
},
["Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
352570,
360001,
389756,
431183,
},
["Cargar hacia delante"] = {
352581,
},
["Invocar a Tal-Galan"] = {
352582,
},
["Bastón de Niya"] = {
352583,
},
["Suministros de ritual"] = {
352585,
352586,
354826,
355195,
},
["Invocar a Kah-Rev"] = {
352587,
},
["Ruina eterna"] = {
352588,
},
["Tromba de centinela"] = {
352592,
352593,
},
["Desenfreno potenciado"] = {
352595,
352596,
},
["Invocar a Tal-Yor"] = {
352597,
352598,
},
["Invocar a Tal-Rahl"] = {
352599,
352600,
},
["Poder inexplicable"] = {
352601,
352602,
352603,
352604,
352605,
352606,
},
["Escena de revelación de Vashj"] = {
352608,
},
["Hora de divertirse"] = {
352609,
352618,
},
["Vista perfecta"] = {
352612,
},
["El artista que llevas dentro"] = {
352613,
352620,
},
["Con anteojos"] = {
352614,
352621,
},
["Pinta chula"] = {
352615,
352622,
},
["Un poco de lectura ligera"] = {
352616,
352623,
},
["Todos los gatos modernos"] = {
352617,
352624,
},
["Ping Gorm: Eat Me! [DNT]"] = {
352625,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Comiendo cadáveres"] = {
352627,
},
["Kill Credit: Eat Corpse [DNT]"] = {
352629,
},
["Gorm Chains [DNT]"] = {
352630,
},
["Misil de tormento A"] = {
352633,
352637,
},
["Misil de tormento B"] = {
352634,
352638,
353047,
},
["Misil de tormento C"] = {
352635,
352639,
353048,
},
["Misil de tormento D"] = {
352636,
352641,
353049,
},
["Ritual Set up Credit [DNT]"] = {
352643,
},
["Ritual ready to Start Credit [DNT]"] = {
352644,
},
["Ayudando"] = {
352645,
352646,
467002,
1227813,
1232135,
},
["Ayudar con el ritual"] = {
352647,
},
["Trigger Tyrande Combat"] = {
352648,
},
["Buscacorazones de forestal"] = {
352649,
352650,
352651,
352652,
352663,
443993,
444001,
444131,
},
["[DNT] Boss Spawn"] = {
352653,
},
["Torment Shackle Cosmetic"] = {
352654,
352656,
352657,
},
["Grilletes de tormento"] = {
352658,
},
["Cosmetic Pursuit Beam"] = {
352659,
},
["Crear centinela"] = {
352660,
},
["Attack Sentry Creature Visuals"] = {
352661,
},
["Escena de revelación de Vashj completada"] = {
352662,
},
["Fuego de centinela"] = {
352664,
352665,
365305,
365307,
385501,
385517,
385524,
},
["Visión de los cosechadores"] = {
352669,
},
["Collect Sigil Credit [DNT]"] = {
352670,
},
["Cover Spell (DNT)"] = {
352673,
1290608,
},
["Ping Rescuees (DNT)"] = {
352675,
},
["Criando a Pompito"] = {
352679,
},
["Criando a Raíces"] = {
352680,
},
["Criando a Arrastrín"] = {
352681,
},
["Criando a Lirón"] = {
352682,
},
["Criando a Sombra"] = {
352683,
},
["Summon: Shadow [DNT]"] = {
352685,
352706,
},
["Summon: Goo Goo [DNT]"] = {
352686,
352707,
},
["Summon: Roots [DNT]"] = {
352687,
352708,
},
["Summon: Creep [DNT]"] = {
352688,
352709,
},
["Summon: Bubbles [DNT]"] = {
352689,
352710,
},
["Ping Guardians (DNT)"] = {
352693,
},
["Cargar la hojarruna"] = {
352696,
},
["Conversación ascendida oscura ["] = {
352701,
},
["Intervención en incidente"] = {
352703,
352754,
},
["Redirección incidental"] = {
352705,
},
["Air Battle [DNT]"] = {
352721,
358743,
358756,
375228,
},
["Area Trigger: Circle Ground [DNT]"] = {
352722,
376695,
400058,
400060,
403258,
406338,
406350,
406383,
406384,
},
["Turn in Gorm [DNT]"] = {
352723,
},
["Dark Ascended Conversation"] = {
352726,
},
["Bubbles [DNT]"] = {
352727,
},
["Soul Devourer Conversation [DNT]"] = {
352730,
},
["Dreadbark Elder Conversation [DNT]"] = {
352731,
},
["Intercessor Conversation [DNT]"] = {
352732,
},
["Malleus Conversation [DNT]"] = {
352733,
},
["Deadsoul Mass Conversation [DNT]"] = {
352735,
},
["Ectoplasmic Devourer Conversation [DNT]"] = {
352736,
},
["Open Vault (DNT)"] = {
352739,
},
["Personal Phase (DNT)"] = {
352741,
},
["Can oscuro imperecedero"] = {
352742,
},
["Invocar dedos animados"] = {
352745,
352746,
352750,
352751,
352758,
352759,
},
["Ascua de las Forjas de Almas"] = {
352748,
352755,
352767,
354557,
358540,
},
["Más manos"] = {
352760,
352761,
1255591,
},
["Ascua explosiva"] = {
352768,
1242010,
1246574,
},
["Vengador"] = {
352771,
352783,
363183,
},
["[DNT] Summon Wild Hunt Guardian"] = {
352775,
352777,
352784,
352785,
},
["[DNT] Base Titanic Gaze Vis"] = {
352776,
},
["Sueños astutos"] = {
352782,
353472,
},
["Explorador de los sueños"] = {
352786,
353353,
353354,
},
["Piedra de falla desequilibrada"] = {
352788,
352795,
352915,
353628,
354799,
},
["Mayal de ascuas"] = {
352793,
},
["En calma"] = {
352794,
361217,
456858,
},
["Maw Blast (DNT)"] = {
352797,
352801,
},
["Salir de La Falla"] = {
352798,
355691,
},
["Conseguida"] = {
352799,
},
["Emboscada vorkai"] = {
352800,
353077,
353138,
353733,
353773,
},
["Quest Launch - Focusing the Eye [DNT]"] = {
352804,
},
["Estratagema de la Cacería Salvaje"] = {
352805,
353254,
353286,
353793,
},
["Euforia de la caza"] = {
352806,
353203,
},
["Enfoque de ánima"] = {
352807,
},
["Tiempo agotado"] = {
352808,
},
["Vínculos de hermandad"] = {
352810,
},
["Spectral Attendant [DNT]"] = {
352815,
},
["Truco de Bayalunar: Encoger"] = {
352817,
},
["Truco de Bayalunar: Agrandar"] = {
352818,
},
["Scholar Illusion [DNT]"] = {
352821,
353061,
},
["Teletransporte de Tal-Galan"] = {
352822,
},
["Scholar Casting FX [DNT]"] = {
352825,
352851,
},
["Orbe de escrutinio"] = {
352827,
},
["[DNT] Guard Stand"] = {
352828,
},
["Trampa del velo"] = {
352829,
},
["Llevando a Botones"] = {
352832,
},
["Bolvar Discussion (DNT)"] = {
352835,
},
["Encarcelar alma"] = {
352838,
358227,
},
["Recogiendo con cuidado"] = {
352839,
370778,
},
["Estrella"] = {
352840,
},
["Sombra madurativa"] = {
352841,
},
["Encarcelar almas"] = {
352847,
352850,
},
["Explosión asfixiante"] = {
352849,
},
["Moriaz la Roja"] = {
352853,
},
["Cosmetic - Helya Casting"] = {
352855,
},
["Cosmetic - Primus Casting"] = {
352856,
},
["Reunidos otra vez"] = {
352859,
},
["Botones"] = {
352860,
},
["Botín de Rival desencadenado"] = {
352862,
355026,
355033,
355036,
355040,
},
["Botín de Combatiente desencadenado"] = {
352863,
355028,
355034,
355037,
355042,
},
["Botín de Contendiente desencadenado"] = {
352866,
355025,
355031,
355035,
355038,
},
["Botín de Gladiador desencadenado"] = {
352867,
},
["Dentellada descomunal"] = {
352868,
},
["Botín de duelista desencadenado"] = {
352869,
},
["Atuendo de moquito"] = {
352870,
},
["[DNT] Summon Uther"] = {
352873,
},
["Runecarver Returns (DNT)"] = {
352877,
},
["Dócil"] = {
352880,
},
["Teach Taxi Node (DNT)"] = {
352889,
},
["Keeper's Respite Meeting (DNT)"] = {
352890,
},
["Planta 1"] = {
352894,
},
["Planta 2"] = {
352895,
},
["Planta 3"] = {
352896,
},
["Planta 4"] = {
352897,
},
["Planta 5."] = {
352898,
},
["Cañón de explosión"] = {
352903,
352906,
352907,
363483,
},
["I Can Drain This Devourer [DNT]"] = {
352904,
},
["Swap Auras on Corpse"] = {
352912,
},
["9.1 Soul River - FX - Chicken - Terragrue - Aura - EZ"] = {
352913,
},
["[DNT] Maw Blast Instakill"] = {
352920,
},
["[DNT] Maw Fire Instakill"] = {
352922,
},
["Zancacuerno pielceleste"] = {
352926,
},
["Recolectar magma"] = {
352934,
352935,
352945,
},
["Impasible"] = {
352937,
352941,
352942,
352943,
352944,
355332,
},
["Autorreposición"] = {
352946,
352947,
352948,
},
["Buenos reflejos"] = {
352949,
354590,
},
["Trampa de alambre cortante"] = {
352953,
},
["En armonía con el ánima"] = {
352959,
352960,
},
["Antiélites"] = {
352961,
352963,
352964,
},
["Entrometerse con el destino"] = {
352966,
352967,
352968,
356164,
},
["Desvalijador de ánima"] = {
352972,
355374,
355375,
355626,
},
["Puntuación heroica"] = {
352973,
},
["Nova potenciada"] = {
352975,
358000,
},
["Chapter 3 Notes (DNT)"] = {
352983,
},
["Potenciado por los elementos."] = {
352985,
},
["[DNT] Maw Dissolve"] = {
352986,
},
["Eye of the Jailer Personal Phase (DNT)"] = {
352992,
},
["Sombra de Bayalunar"] = {
352995,
353055,
353056,
},
["Maw Wall [DNT]"] = {
352996,
},
["Despawn Personal Phase"] = {
353002,
407400,
430781,
},
["AICast: Despawn Personal Phase [DNT]"] = {
353003,
},
["Play RTC: TEMP Helya Conversation (DNT)"] = {
353008,
},
["Play RTC: TEMP Helya Message (DNT)"] = {
353009,
},
["Play RTC: TEMP Helya (DNT)"] = {
353010,
},
["Credit - Ilskahorn Used  [DNT]"] = {
353011,
},
["Ira de Odyn"] = {
353012,
354128,
},
["Blow Ilskahorn [DNT]"] = {
353013,
},
["Mecanismo enérgico"] = {
353016,
353017,
},
["Periodic Push - Overhearing Here (DNT)"] = {
353018,
},
["Periodic Push - Birds of a Feather (DNT)"] = {
353019,
},
["Ping Maldraxxi Troop 1 (DNT)"] = {
353020,
},
["Ping Maldraxxi Troop 2 (DNT)"] = {
353021,
},
["Maldraxxi Troop Chatter [DNT]"] = {
353022,
},
["Wrath of Odyn Creation (DNT)"] = {
353024,
},
["Wrath of Odyn Creation Visuals (DNT)"] = {
353025,
},
["[DNT] Revendreth Anima"] = {
353026,
353027,
},
["Courier from Oribos to Skyhold (DNT)"] = {
353028,
},
["Periodic Push - Focusing the Eye (DNT)"] = {
353029,
},
["Invocar al erudito Roh-Suir"] = {
353034,
},
["Comealmas de Gladiador desencadenado"] = {
353036,
},
["Lluvia de estrellas cósmica"] = {
353038,
353062,
353074,
},
["Aura de fase de combate"] = {
353039,
},
["Misil de tormento de Garrosh"] = {
353046,
},
["Start RTC: Allies Captured [DNT]"] = {
353050,
},
["End RTC: Allies Captured [DNT]"] = {
353051,
},
["Memorial Interact"] = {
353052,
},
["Memorial Interact 2"] = {
353053,
},
["Mantener invocación de Invocar al erudito Roh-Suir"] = {
353057,
},
["Claustrofóbico"] = {
353059,
353060,
363708,
},
["Claustrofobia"] = {
353066,
1301310,
1301565,
1301929,
1301931,
1301932,
1301933,
},
["Trampa de cuchillas"] = {
353067,
353068,
},
["Abusar de los temerosos"] = {
353070,
},
["Seguimiento de misiones de Ve'lor"] = {
353078,
},
["[DNT] Periodic Dummy Ping + Threat Mod"] = {
353080,
},
["[DNT] AOE Taunt"] = {
353085,
1226154,
},
["Pulsar botón"] = {
353088,
},
["Armado - Ganancia de poder"] = {
353089,
},
["Coscorrón"] = {
353092,
},
["Botón preparado"] = {
353095,
353558,
},
["Palanca preparada"] = {
353096,
353559,
},
["Coscorrón preparado"] = {
353097,
353560,
},
["Tiempo de reutilización"] = {
353098,
374398,
436186,
436193,
436194,
},
["Golpe entumecedor"] = {
353100,
413538,
416809,
},
["Carterazo"] = {
353104,
},
["Summon: Moonberry [DNT]"] = {
353106,
},
["Mirada atenta"] = {
353108,
353270,
353441,
},
["Credit - Eye of the Jailer Defeated  [DNT]"] = {
353112,
},
["Ride with Danica to Korthia (DNT)"] = {
353113,
},
["Preservar la naturaleza"] = {
353114,
362486,
},
["Marea viviente"] = {
353115,
},
["Fórmula de mejora"] = {
353118,
},
["Tanatofobia"] = {
353119,
353121,
355712,
355714,
},
["Insensible"] = {
353120,
},
["Destino sombrío"] = {
353122,
353123,
},
["Orden de ejecución"] = {
353125,
370597,
},
["[DNT] Debug all Spikes up"] = {
353126,
355112,
},
["[DNT] Debug all Spikes down"] = {
353127,
},
["Arcanosfera"] = {
353128,
353129,
353132,
361382,
361383,
361384,
397622,
397623,
397624,
397689,
397690,
397693,
397694,
397697,
397698,
},
["Descarga de contención"] = {
353133,
353136,
},
["Rescatar prisionero"] = {
353135,
},
["Invocar acólito desafiante"] = {
353137,
},
["Asalto desesperado"] = {
353139,
},
["[DNT] Final Battle"] = {
353140,
},
["Summon: Bonesmith Heirmir [DNT]"] = {
353142,
},
["Mangante"] = {
353145,
353146,
353164,
353165,
353168,
353169,
353170,
353208,
355430,
355431,
},
["Maintain: Bonesmith Heirmir [DNT]"] = {
353148,
},
["Realineación: sentido de las agujas del reloj"] = {
353149,
358123,
},
["Realineación: sentido contrario a las agujas del reloj"] = {
353150,
},
["[DNT] Vehicle Record"] = {
353152,
},
["Summon: Lord Herne [DNT]"] = {
353153,
},
["Maintain: Lord Herne [DNT]"] = {
353154,
},
["Summon: Margrave Sin'dane [DNT]"] = {
353156,
},
["Maintain: Margrave Sin'dane [DNT]"] = {
353157,
},
["Summon: Thiernax [DNT]"] = {
353158,
},
["Maintain: Thiernax [DNT]"] = {
353159,
},
["Fragmento de destino"] = {
353160,
353162,
353179,
353182,
353507,
},
["[DNT] Summon Rune - Orange"] = {
353161,
},
["[DNT] Summon Plaguey"] = {
353163,
353166,
},
["Evocador"] = {
353167,
462075,
},
["Cazando con Huln"] = {
353171,
353172,
},
["Reached Boss Area [DNT]"] = {
353173,
359129,
},
["Bruma estigia"] = {
353174,
353175,
353183,
355595,
356653,
},
["Boss Killed [DNT]"] = {
353177,
},
["Remove All Guardians [DNT]"] = {
353180,
},
["Tejedor de paz"] = {
353181,
353313,
353319,
353331,
},
["Archivist Ritual Position [DNT]"] = {
353185,
},
["Ordenar a Apestín"] = {
353186,
},
["Mascota Apestín"] = {
353187,
},
["Armonizar el bastón de mina"] = {
353188,
},
["Ritual Participation [DNT]"] = {
353190,
374745,
391223,
},
["Destino extemporáneo"] = {
353193,
353194,
353195,
},
["Grillete de belicista superior derecho"] = {
353199,
},
["Cosmetic Chain Trigger"] = {
353200,
353437,
353438,
353439,
},
["Ilusión de distracción"] = {
353201,
},
["Pequeña abominación"] = {
353204,
},
["Empowering the Lodestaff, NPC [DNT]"] = {
353205,
},
["Miniabominación"] = {
353206,
},
["Empowering the Lodestaff, NPC - Large [DNT]"] = {
353207,
},
["Cancelar potenciación del bastón de mina"] = {
353212,
},
["Aura de llevar caja de los Especuladores"] = {
353213,
},
["Caminante de Las Fauces de verdad"] = {
353214,
},
["[DNT] Summon Rune - Yellow"] = {
353216,
},
["[DNT] Summon Rune - Blue"] = {
353217,
},
["[DNT] Summon Rune - Purple"] = {
353218,
},
["Ritmo de tambor"] = {
353221,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Bombardeo de hada"] = {
353228,
},
["Vermis de éter imbuida"] = {
353230,
},
["Cosmetic - Sit (WASit02) - RZN"] = {
353235,
},
["Read Book Credit [DNT]"] = {
353239,
353240,
353241,
353246,
},
["[DNT] Korthia - Sound Squisher"] = {
353249,
},
["[DNT] Weakened"] = {
353250,
},
["[DNT] Already Infected"] = {
353251,
},
["Yunque poderoso de Dashcla"] = {
353253,
355854,
},
["Controlar Aquilon"] = {
353257,
},
["Rally the Troops (DNT)"] = {
353258,
},
["[DNT] Teleport: Broker Camp"] = {
353261,
},
["Campo de comunicación permitida"] = {
353262,
353340,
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
["¡Libro trampa!"] = {
353267,
353268,
353320,
353471,
},
["Comunicación permitida"] = {
353269,
},
["Blocker Aura: No Watchers [DNT]"] = {
353271,
},
["Prueba de Tal-Galan"] = {
353274,
353275,
353282,
},
["Purging Protocol Pulse Visual"] = {
353276,
},
["[DNT] RTC Bastion"] = {
353277,
},
["Núcleo de teletransporte"] = {
353278,
},
["Dispersión de ánima"] = {
353281,
},
["Bendición del necroseñor"] = {
353287,
},
["Ráfaga purificadora"] = {
353312,
1253638,
},
["[DNT] Summon: Mawsworn"] = {
353318,
},
["Vista de lince"] = {
353321,
353322,
353323,
353376,
353377,
353399,
353482,
353483,
353484,
353485,
353486,
353488,
353497,
353522,
353524,
353533,
353537,
353538,
355075,
355078,
355083,
355084,
355086,
355088,
355091,
355092,
355093,
},
["Pisar al caracol"] = {
353324,
353326,
},
["Ruina de almas"] = {
353328,
},
["Truco de Bayalunar: Caracol"] = {
353333,
},
["Descripción"] = {
353335,
353337,
353338,
353339,
353341,
353344,
353345,
353346,
353347,
353356,
353357,
353358,
362231,
362233,
362234,
362235,
440513,
},
["[DNT] Chaineling"] = {
353336,
353342,
353370,
},
["Trampa rúnica"] = {
353348,
},
["Trap rp [KRB]"] = {
353351,
},
["Puertas de refuerzos"] = {
353355,
},
["Sueño Arcano"] = {
353360,
},
["Kill Credit: Use Wand [DNT]"] = {
353363,
},
["Reinforcements [DNT]"] = {
353369,
},
["Tranquilizar"] = {
353371,
353479,
353541,
355862,
},
["Misión completada: Torturador"] = {
353372,
},
["Astuto"] = {
353373,
353374,
353450,
},
["Extrapolación de ánima"] = {
353378,
},
["Poder expansivo"] = {
353379,
353382,
353383,
353384,
},
["Crédito de muerte: tesoro"] = {
353380,
},
["Llevando una vaina"] = {
353381,
},
["Impacto sombrío"] = {
353386,
},
["Quitar guantelete"] = {
353387,
},
["Anomalía de engendro de destino"] = {
353388,
353512,
},
["Quitar armadóseo"] = {
353389,
},
["Eye of the Jailer Summons (DNT)"] = {
353391,
353392,
353393,
},
["Descarga de la Mirada del Carcelero"] = {
353394,
353395,
},
["Descarga residual"] = {
353396,
353397,
353403,
353404,
},
["Descarga anómala"] = {
353398,
1225163,
1225166,
1225167,
1225172,
},
["Canalización de la Mirada del Carcelero"] = {
353401,
},
["Invocar aquilon interactuable"] = {
353405,
353407,
},
["Summon: Guard [DNT]"] = {
353408,
},
["Maintain: Guard [DNT]"] = {
353409,
},
["Técnicas de interrogatorio"] = {
353411,
355145,
},
["Invocación de jefe"] = {
353412,
},
["Escombros derruidos"] = {
353413,
},
["Medida de seguridad"] = {
353424,
},
["Carga del destino"] = {
353431,
353432,
353433,
353434,
353516,
353927,
353928,
354889,
356733,
356734,
},
["Dragonizo mecánico intemporal"] = {
353442,
},
["Profanación ardiente"] = {
353443,
353444,
},
["Frenesí de abominación"] = {
353447,
353546,
364754,
},
["Vermis de éter lomocobre"] = {
353451,
},
["Cancel Auras By Label (DNT)"] = {
353454,
353494,
354525,
354563,
354567,
357468,
},
["Transformar encadenador jurafauces potenciado"] = {
353455,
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
["[DNT] Uther Corrupted"] = {
353459,
},
["Gurgl"] = {
353460,
},
["Cancel Convo (DNT)"] = {
353461,
354509,
354523,
371262,
397506,
410370,
438648,
438649,
438650,
438652,
},
["Cancelar Transformar celador de almas jurafauces potenciado"] = {
353462,
},
["Template Trinket Proc Trigger"] = {
353463,
},
["Vínculo de teletransportador de flujo de ánima"] = {
353465,
},
["Regocijo sádico"] = {
353466,
357588,
358095,
359168,
},
["Trampa de ácido"] = {
353467,
1265551,
},
["¡Libro trampa de ácido!"] = {
353469,
353470,
},
["Template [DNT]"] = {
353473,
390484,
},
["[DNT] Ping Dests"] = {
353476,
},
["Blocker Aura: No Hint Conversation [DNT]"] = {
353478,
},
["Quemadura de nova"] = {
353481,
},
["In Darkness [DNT]"] = {
353487,
369760,
369761,
369764,
369766,
},
["Escrito nigromántico prohibido"] = {
353492,
356351,
},
["<DNT> Kel'Thuzad Mage Cheat Death"] = {
353495,
},
["Cancel Auras (DNT)"] = {
353496,
354014,
354301,
363285,
},
["Cancelar Cazando con Huln"] = {
353500,
},
["Cosmetic Maw Missile"] = {
353505,
},
["Summon: Cradle [DNT]"] = {
353520,
},
["Misión de rescate de Thiernax"] = {
353521,
},
["Entrega de espíritus de druidas"] = {
353523,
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
["Tráeme un gólem férreo"] = {
353534,
356422,
356426,
356430,
},
["Fail Conversation Trigger"] = {
353536,
353539,
353563,
353564,
353565,
},
["Rescatar espíritu"] = {
353543,
},
["Teletransporte a Korthia"] = {
353544,
},
["Eclosionado"] = {
353550,
372488,
1302252,
},
["Invocar tirano estoico"] = {
353551,
353552,
353626,
},
["Imbuir estoicidad"] = {
353554,
353562,
},
["Ventaja"] = {
353566,
385380,
385382,
386611,
},
["Desventaja"] = {
353567,
},
["Zumbón invasivo"] = {
353569,
},
["Aguijonero de amarantina"] = {
353570,
},
["NOMBRE"] = {
353571,
},
["Summon: Alpaca [DNT]"] = {
353572,
},
["Rescate de los perdidos"] = {
353575,
},
["Summon: Cat [DNT]"] = {
353579,
},
["Summon: Corgi [DNT]"] = {
353580,
},
["Summon: Frog [DNT]"] = {
353581,
},
["Portal del pánico"] = {
353582,
355819,
},
["Ride Cradle [DNT]"] = {
353585,
},
["Waiting for Cradle [DNT]"] = {
353586,
},
["Barrido con gancho (Montar sobre vehículo)"] = {
353593,
},
["Enviar a Thiernax"] = {
353597,
},
["Ping Druid Spirits (Despawn) [DNT]"] = {
353598,
},
["Cancel Ethereal Cloak (DNT)"] = {
353599,
},
["Sonda de adivino"] = {
353603,
353604,
353605,
},
["Cegar la Mirada"] = {
353606,
},
["Cleanup Spawns [DNT]"] = {
353612,
},
["Q03 - Quest Complete [DNT]"] = {
353613,
},
["Guard Stand 2/Ready 2HL"] = {
353615,
},
["Surging Orb 1"] = {
353616,
},
["Destruir orbe"] = {
353619,
},
["Plaga de insectos"] = {
353621,
353633,
},
["Surging Orb 2"] = {
353623,
},
["Surging Orb 3"] = {
353624,
},
["Ping Druid Spirits (Kill Credit) [DNT]"] = {
353625,
},
["Salto de cola"] = {
353634,
},
["Portal Test (DNT)"] = {
353637,
},
["Guantelete apresador"] = {
353638,
},
["Mano de hierro"] = {
353639,
},
["Mawsworn Missile (DNT)"] = {
353641,
},
["Campo vigorizante"] = {
353642,
354175,
},
["Ojo dorado"] = {
353644,
},
["Bocaditos"] = {
353645,
453604,
},
["Repulsión de Estrella en colapso"] = {
353647,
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
1213783,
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
["Descarga impelente"] = {
353667,
353669,
},
["[DNT] Guardian Stance"] = {
353670,
},
["[DNT] Burning"] = {
353675,
1306219,
1306237,
},
["Maw Beam [TBD / DNT]"] = {
353677,
353718,
},
["Reforjando"] = {
353683,
353684,
354232,
474698,
},
["Acumulación inestable"] = {
353685,
353693,
353696,
354966,
},
["Cambio de clima de especulador potenciado"] = {
353689,
356452,
},
["Worthy Check [DNT]"] = {
353698,
},
["Throw Ingredient (DNT)"] = {
353700,
1221262,
1253292,
},
["Anular/maximizar poder"] = {
353702,
353776,
},
["[DNT] Visual Only"] = {
353704,
357432,
},
["[DNT] Rage Gain"] = {
353705,
359025,
},
["Tumulto"] = {
353706,
383765,
},
["[DNT] Leap"] = {
353707,
413611,
413644,
447281,
455267,
},
["Hunting Mawsworn: Spawn Attackers [DNT]"] = {
353712,
},
["Motas de lava"] = {
353713,
},
["Perseguido por la droman Aliothe"] = {
353717,
},
["Extracción sanguina"] = {
353721,
353727,
353728,
353734,
353735,
353738,
353739,
353742,
},
["Blocker Aura: No Droman Aura [DNT]"] = {
353722,
},
["Azote de fatalidad"] = {
353724,
},
["Invocar conducto de fatalidad"] = {
353730,
353751,
},
["Refuerzo: conductos de fatalidad"] = {
353736,
353757,
363207,
},
["Rastreo de ánima de la cámara"] = {
353737,
},
["Gritos de angustia"] = {
353741,
353752,
353754,
1243811,
1243813,
1243819,
1255898,
},
["Oribos Assault (DNT)"] = {
353750,
},
["Carrying Ilskahorn (DNT)"] = {
353755,
},
["Zarpazo parasitante"] = {
353763,
},
["Kael'thas & Vashj Banter 001"] = {
353766,
353789,
},
["Kael'thas & Vashj Banter 002"] = {
353767,
},
["Kael'thas & Vashj Banter 003"] = {
353768,
353804,
},
["Kael'thas & Vashj Banter 004"] = {
353771,
},
["[DNT] Conduit Cleanup"] = {
353774,
},
["[DNT] Kill Credit: Place Soul Shard"] = {
353775,
},
["Efigie energizante"] = {
353784,
353785,
},
["Cancel Carrying Ilskahorn (DNT)"] = {
353790,
},
["Guard Stand 3/Ready 2HL"] = {
353792,
},
["Piezas de centurión"] = {
353794,
},
["Interact (Summon Krrprripripkraak) [DNT]"] = {
353795,
},
["Paseíto de Choofa"] = {
353796,
},
["Guard At Attention/Ready 2HL"] = {
353797,
},
["Done: Ping Krrprripripkraak [DNT]"] = {
353798,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["[DNT] Staff Visual"] = {
353805,
1288883,
},
["Summon Choofa [DNT]"] = {
353806,
},
["Summon Awool [DNT]"] = {
353809,
},
["Summon Slanknen [DNT]"] = {
353810,
},
["Summon Rury  [DNT]"] = {
353811,
},
["Sleeping [DNT]"] = {
353814,
},
["Dracohalcón negro"] = {
353815,
},
["¡Rapidito!"] = {
353817,
},
["Cancelar aura de disfraz"] = {
353818,
},
["Cancelar todas las auras"] = {
353819,
},
["Sentencia irrevocable"] = {
353822,
353823,
364748,
},
["Llevando una bebida"] = {
353826,
},
["[DNT] Lockout Aura"] = {
353827,
356327,
368816,
369882,
430954,
},
["Mensaje de Helya"] = {
353828,
},
["Deliver Helya's Message Button [DNT]"] = {
353829,
},
["Credit - Helya's Message Delivered [DNT]"] = {
353830,
},
["Cancel Helya Message Button (DNT)"] = {
353831,
},
["Misil de hiperluz"] = {
353836,
354297,
356303,
357196,
361027,
366182,
366706,
},
["[DNT] Eligible Aura"] = {
353837,
},
["[DNT] Cancel Entered Room"] = {
353839,
},
["Chapuzón salado de Slanknen"] = {
353841,
353848,
353849,
353990,
},
["Slanknen: Jump Charge [DNT]"] = {
353842,
},
["Slanknen: Bubble [DNT]"] = {
353844,
},
["Límite del encuentro"] = {
353847,
},
["Visuals [DNT]"] = {
353850,
353893,
353913,
354418,
},
["Slanknen: Area Trigger [DNT]"] = {
353851,
},
["Hilos de recuerdos"] = {
353852,
},
["Refuerzo: reflectante"] = {
353853,
353861,
353869,
363225,
363709,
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
["Challenge Finished (DNT)"] = {
353862,
},
["Announce Challenger (DNT)"] = {
353864,
},
["Cosmetic Broker Teleport [DNT]"] = {
353865,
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
["Blocker: No Kill Credit [DNT]"] = {
353874,
},
["Aquilon elisio"] = {
353875,
},
["Kill Credit: Help Ally [DNT]"] = {
353876,
},
["Aquilon abjurante"] = {
353877,
},
["Kill Credit: Hinder Enemy [DNT]"] = {
353879,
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
["Nal'ragas Chase 01"] = {
353888,
353889,
},
["Nal'ragas Chase 02"] = {
353890,
353891,
},
["Nal'ragas Chase 03"] = {
353892,
353895,
},
["Awool: Area Trigger [DNT]"] = {
353894,
},
["Vientos rejuvenecedores de Awool"] = {
353896,
353900,
353953,
},
["Awool: Fly [DNT]"] = {
353897,
},
["Awool: Jump Charge [DNT]"] = {
353898,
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
["Rury: Area Trigger [DNT]"] = {
353905,
},
["Rury: Slash [DNT]"] = {
353906,
},
["Indumentaria: Vestimentas de ayudante de Marileth"] = {
353907,
},
["Rury: Jump Charge [DNT]"] = {
353908,
},
["Indumentaria: Vestimentas de necromanto de iniciado"] = {
353909,
},
["Indumentaria: Vestimentas de nigromante de vanguardia"] = {
353910,
},
["Rabieta adormilada de Rury"] = {
353911,
353919,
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
["Azote de alma en pena"] = {
353929,
353930,
354374,
357882,
},
["Retorcer destino"] = {
353931,
354265,
354281,
},
["Play RTC: Defeat of EOTJ (DNT)"] = {
353932,
},
["Listening to Wrap Up (DNT)"] = {
353933,
},
["Good News Wrap Up (DNT)"] = {
353934,
},
["Té de enfoque atronador"] = {
353936,
407058,
},
["Crear objetos esenciales"] = {
353944,
442459,
},
["Refuerzo: orden"] = {
353945,
353946,
353947,
353949,
363203,
363205,
},
["Orden recibida"] = {
353948,
363204,
},
["Alarido de alma en pena"] = {
353951,
353952,
353955,
353956,
353957,
353958,
357720,
},
["Need Special Buff [DNT]"] = {
353959,
},
["Otorgar renombre"] = {
353960,
},
["[DNT] Spawn Portal"] = {
353961,
},
["Otorgar conductos"] = {
353962,
},
["Entrando"] = {
353963,
354793,
370557,
1276102,
},
["Almas de Agonía de Escarcha"] = {
353964,
},
["Buscacorazones de alma en pena"] = {
353965,
353966,
353967,
353968,
353969,
},
["Estocada valerosa"] = {
353971,
},
["Flechas de azote"] = {
353972,
354011,
},
["veronica test"] = {
353980,
},
["[DNT] Play RTC"] = {
353985,
420674,
420688,
431832,
},
["Mawsworn Hold Crate Visual (DNT)"] = {
353989,
},
["Muerte de abominación guardiana"] = {
353995,
},
["Inmovilizado y contenido"] = {
353997,
},
["Contrato: Avance de la Muerte"] = {
353999,
354000,
},
["Scene Linger (DNT)"] = {
354006,
357533,
361474,
},
["Troops March (DNT)"] = {
354007,
},
["Botín de Nathria"] = {
354013,
},
["Pequeño vial de babas"] = {
354019,
},
["Flag Quests"] = {
354020,
354155,
354156,
354157,
356441,
358753,
359901,
360421,
360630,
365370,
365377,
365378,
369255,
369256,
369259,
},
["¡Choofa enloquece!"] = {
354022,
354035,
},
["Choofa: Throw Acorn [DNT]"] = {
354028,
},
["Choofa: Ping Bunny [DNT]"] = {
354029,
},
["[DNT] Ping Harpoon"] = {
354031,
355094,
},
["Baldíos Helados"] = {
354033,
},
["Turn In Circle Visual"] = {
354034,
355781,
378100,
408515,
431853,
473554,
1219337,
1257776,
1257779,
},
["Recoger arpón"] = {
354044,
},
["Sigil Collected Credit [DNT]"] = {
354046,
},
["Arpón valeroso"] = {
354047,
354048,
354119,
},
["Cántico revitalizador de Krrprripripkraak"] = {
354056,
354057,
},
["Golosina"] = {
354058,
},
["¿Comida?"] = {
354059,
},
["50% Intermission Trigger"] = {
354064,
},
["Retraso de vínculo energizante"] = {
354065,
},
["Intermission Trigger"] = {
354066,
},
["Furia de alma en pena"] = {
354068,
357526,
357527,
357692,
},
["Acumulaciones de la alimaña"] = {
354069,
},
["[DNT] Kill Credit: Critter Fed"] = {
354071,
},
["Bloqueo de protocolo de purga"] = {
354072,
},
["Invocar carroñero"] = {
354073,
},
["Iniciar acumulaciones de la alimaña"] = {
354074,
354075,
354092,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
362007,
368590,
368881,
369102,
375101,
398954,
399792,
406547,
407657,
416099,
417266,
417283,
419424,
419425,
425829,
425980,
426007,
426812,
430301,
432312,
434235,
434751,
435543,
437210,
444238,
456920,
1231796,
1248477,
1249267,
1250234,
1250243,
1282854,
},
["[DNT] Jump Charge"] = {
354084,
1249612,
1295192,
1295204,
1295550,
1295551,
},
["Trabajando con la alimaña"] = {
354090,
},
["Kah-Rev Comments (DNT)"] = {
354095,
},
["Ofrecimientos a la alimaña"] = {
354096,
},
["Puntos de emotexto de jefe 0 en lista de amenaza"] = {
354100,
},
["Motivada por la comida"] = {
354101,
},
["Tormento incansable"] = {
354103,
354107,
354151,
354159,
355388,
355389,
355390,
355391,
358929,
358938,
358940,
358941,
},
["Añadir acumulaciones de la alimaña"] = {
354104,
354106,
},
["Alimaña muy feliz"] = {
354105,
},
["Carroñero muerto"] = {
354108,
},
["Indulgencia pecaminosa"] = {
354109,
364816,
},
["Ilskahorn Visuals (DNT)"] = {
354113,
},
["Afinidad gemela"] = {
354115,
355435,
355779,
357564,
364815,
},
["Pena insoportable"] = {
354116,
354117,
354127,
},
["Espíritus celestiales"] = {
354118,
364819,
},
["Buscando atención"] = {
354120,
},
["Ofrecer mascotas"] = {
354121,
},
["Esencia succionada"] = {
354122,
},
["Enjambre desenfrenado"] = {
354123,
364818,
391951,
},
["[DNT] Generic Ride"] = {
354126,
},
["Oleada pecaminosa"] = {
354131,
364933,
383241,
383242,
},
["Invocar a la Legión Pétrea"] = {
354132,
},
["Usar el Ilskacuerno"] = {
354133,
},
["AI Cast Horn (DNT)"] = {
354134,
},
["Bottom Barrier Visual"] = {
354135,
},
["Planeo de dragón"] = {
354136,
354144,
},
["Flecha de profanación"] = {
354145,
354146,
354147,
},
["Inmunidad del heraldo"] = {
354148,
},
["Óbito del heraldo"] = {
354149,
},
["Detección de psiquis almamuerta"] = {
354150,
},
["Maintain: Wasps [DNT]"] = {
354152,
},
["Summon Wasp 1 [DNT]"] = {
354153,
},
["Summon Wasp 2 [DNT]"] = {
354158,
},
["Illusion Effect [DNT]"] = {
354160,
},
["35% Intermission Trigger"] = {
354169,
},
["Nido de aguijoneadores enfadados"] = {
354171,
},
["Aguijoneadores enfadados"] = {
354174,
},
["Derrota incapacitante"] = {
354176,
},
["Cascarón necrótico"] = {
354177,
},
["Invocar: Aldermeigh"] = {
354182,
354183,
},
["Destroy Ilksahorn (DNT)"] = {
354184,
},
["Eco armónico"] = {
354186,
354189,
364853,
384683,
384685,
},
["Cancel Shift Phase [DNT]"] = {
354187,
},
["Pequeña piedra del pecado"] = {
354188,
},
["Marcar a Aldermeigh"] = {
354193,
},
["Cancelar invocación: Aldermeigh"] = {
354194,
},
["Pequeño par de alas"] = {
354214,
},
["[DNT] Generic - Devourer Gorger Beam"] = {
354217,
},
["Cobertura de hechizo de portal"] = {
354220,
},
["[DNT] Kill Credit: Plagued Grain Outer"] = {
354224,
},
["Esposas de alma"] = {
354231,
358865,
},
["Ritual de masacre"] = {
354240,
354246,
354247,
354248,
354249,
354251,
354254,
},
["Himno de duda"] = {
354242,
354244,
},
["Descarga bendita"] = {
354250,
372847,
},
["Succionar lealtad"] = {
354256,
354260,
},
["Escudo de discordia"] = {
354261,
},
["Tajo con arma de asta"] = {
354270,
354275,
},
["[DNT] Cancel Counter"] = {
354271,
},
["Invocar: instigadudas"] = {
354274,
354286,
363210,
363211,
},
["Medicar"] = {
354278,
1246316,
1246319,
},
["Succionando ánima"] = {
354279,
},
["Liberar fantasma"] = {
354282,
354290,
},
["[DNT] Omni Channel Cosmetic"] = {
354287,
},
["Miasma siniestro"] = {
354288,
354289,
359659,
359660,
},
["Hammering Time (DNT)"] = {
354292,
},
["Comprensión de la Muerte"] = {
354294,
364855,
},
["Power Hologram (DNT)"] = {
354296,
354300,
},
["talk to Cudgelface Credit [DNT]"] = {
354298,
},
["Dominance Keep Credit [DNT]"] = {
354299,
},
["Conjurar gemelo"] = {
354303,
354304,
354305,
},
["Bailar con el peligro"] = {
354307,
354323,
},
["[DNT] Spawn"] = {
354308,
421593,
468477,
1217720,
1258289,
1321835,
1321836,
},
["[DNT] Holy Cosmetic"] = {
354309,
},
["[DNT] Ping Summons"] = {
354310,
386948,
386953,
407540,
411636,
414734,
},
["Baile de llamas"] = {
354311,
354312,
354313,
354314,
354315,
354316,
354317,
354318,
},
["Invocar barcaza"] = {
354324,
},
["Instigadudas"] = {
354325,
363209,
},
["Barge Cosmetic"] = {
354326,
},
["Apoyo"] = {
354328,
},
["Dominance Keep Credit, Approach 3 RP [DNT]"] = {
354331,
},
["Bendición del alma traviesa"] = {
354332,
},
["Delicia pecaminosa"] = {
354333,
364854,
},
["¡Enganche!"] = {
354334,
},
["Horda de ratas de Las Fauces"] = {
354336,
354340,
},
["talk to agitated stoneborn first time Credit [DNT]"] = {
354337,
},
["Ping Revendreth guardians [DNT]"] = {
354338,
},
["Bendición del alma restitutoria"] = {
354342,
},
["Se ha abalanzado"] = {
354349,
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
["Augurio macabro"] = {
354363,
354364,
354365,
354367,
354368,
354369,
354370,
354371,
354372,
357677,
357678,
359326,
},
["Summon Rift (DNT)"] = {
354375,
355219,
},
["Patadas furiosas"] = {
354376,
354407,
},
["Multiboss Summon (DNT)"] = {
354377,
},
["Detector de ánima"] = {
354378,
},
["Rift Grow (DNT)"] = {
354379,
354380,
},
["Summon Devourer Boss  (DNT)"] = {
354381,
},
["Invocar a gato espía"] = {
354382,
},
["Runa vantus: Sagrario de Dominación"] = {
354383,
354394,
},
["Runa vantus: El Tarragrue"] = {
354384,
354399,
},
["Runa vantus: La Mirada del Carcelero"] = {
354385,
354398,
},
["Runa vantus: Las Nueve"] = {
354386,
354397,
},
["Runa vantus: Remanente de Ner'zhul"] = {
354387,
354396,
},
["Runa vantus: Desgarrador de almas Dormazain"] = {
354388,
354395,
},
["Runa vantus: Forjapenas Raznal"] = {
354389,
354404,
},
["Runa vantus: Guardián de los Primeros"] = {
354390,
354403,
},
["Runa vantus: Escriba del destino Roh-Kalo"] = {
354391,
354402,
},
["Runa vantus: Kel'Thuzad"] = {
354392,
354401,
},
["Runa vantus: Sylvanas Brisaveloz"] = {
354393,
354400,
},
["Recuerdo korthiano"] = {
354408,
354449,
},
["Guía de Fiona"] = {
354409,
},
["Alas efímeras"] = {
354411,
354413,
},
["Seguidor: Espora de Marasmius"] = {
354416,
},
["[DNT] Collected"] = {
354419,
},
["Seguidora: Ella"] = {
354421,
},
["Seguidora: ELGU - 007"] = {
354422,
354424,
},
["Seguidora: Ryuja Puñodescarga"] = {
354426,
},
["[DNT] Ping Uther"] = {
354427,
354853,
354854,
},
["Trucos y trampas"] = {
354428,
354491,
},
["Seguidora: Kinessa la Permeable"] = {
354429,
},
["Seguidor: Manosfirmes"] = {
354430,
},
["Seguidor: Lassik Doblaespinazos"] = {
354431,
},
["Rebosante de fantasmagoría"] = {
354433,
358729,
},
["¡O ya verás!"] = {
354434,
354442,
354443,
354445,
354446,
354448,
},
["Filacteria cinérea"] = {
354435,
},
["Rastreo de puntos"] = {
354436,
},
["[DNT] Ghost Spawn"] = {
354438,
},
["[DNT] Kill Credit: Scared Citizen Saved"] = {
354456,
},
["Ayudar a Bayalunar"] = {
354458,
},
["cancel Assisting Moonberry [DNT]"] = {
354459,
},
["Fuerza de los jurafauces"] = {
354460,
354542,
354565,
},
["Alma sin trabas"] = {
354461,
354487,
354564,
},
["Senda de los valientes"] = {
354462,
},
["Senda de los apestados"] = {
354463,
},
["Senda del bosque brumoso"] = {
354464,
},
["Senda de las almas pecaminosas"] = {
354465,
},
["Senda de los ascendientes"] = {
354466,
},
["Senda de los invictos"] = {
354467,
},
["Senda del loa conspirador"] = {
354468,
},
["Senda del celador de piedra"] = {
354469,
},
["Periodic: Cast Missile [DNT]"] = {
354470,
},
["Missile: Summon Manifestation [DNT]"] = {
354471,
},
["Summon Manifestation [DNT]"] = {
354472,
},
["Embate tóxico"] = {
354473,
364928,
},
["Rescate de dragón"] = {
354474,
},
["Despawn Summons: Maw Assault [DNT]"] = {
354477,
},
["Tamaño impresionante"] = {
354478,
354550,
354905,
},
["Portal a lo desconocido"] = {
354480,
354551,
354906,
354969,
354971,
404014,
404043,
404249,
404251,
},
["Niño interior"] = {
354481,
354546,
354902,
354910,
354912,
354913,
354916,
354919,
354920,
354924,
354942,
354944,
354945,
354948,
354949,
354951,
354953,
354955,
354957,
354958,
354961,
354962,
355522,
404224,
473138,
1273335,
},
["De etiqueta"] = {
354482,
354552,
354903,
355338,
355339,
355520,
355521,
358600,
},
["Asesino espectral"] = {
354483,
354543,
354566,
355328,
},
["[DND] Gossip Trigger"] = {
354485,
354502,
354504,
},
["Barrido de tortura"] = {
354490,
},
["Emergency Hook Display (DNT)"] = {
354499,
},
["Alma explosiva"] = {
354511,
},
["Activar restricción de zona de núcleo de energía"] = {
354520,
},
["Entrar en las sombras"] = {
354530,
1244473,
1244477,
1244859,
},
["[DNT] Protection"] = {
354536,
},
["Adepto búhico"] = {
354541,
357745,
},
["Runa de dominación"] = {
354544,
365147,
365150,
365151,
},
["Niebla adormecedora"] = {
354545,
354556,
},
["Fuerza de dominación"] = {
354553,
},
["Tesoro de ánima"] = {
354558,
354559,
354562,
354908,
354965,
},
["Invocar: vanguardia"] = {
354560,
354561,
},
["Poción potente"] = {
354569,
},
["Pociones potentes"] = {
354570,
},
["Salida prematura"] = {
354578,
354581,
354582,
},
["Recuerdos de tiempos mejores"] = {
354583,
},
["Cancelar: Invocar vanguardia"] = {
354585,
},
["Ceremonia de odio"] = {
354586,
354594,
354597,
354615,
354617,
354619,
},
["Raíces aferradoras"] = {
354587,
354588,
},
["Receive Relic Fragment (DNT)"] = {
354593,
},
["[DNT] Ride Vehicle Bunny"] = {
354598,
},
["Arrastrín"] = {
354600,
},
["Prisión de alma soltada"] = {
354601,
354651,
354652,
354803,
354813,
354814,
354817,
354818,
354819,
354820,
},
["[DNT] Uther Death Vehicle"] = {
354602,
},
["Consultar los huesos"] = {
354603,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["Cancelar auras de disfraces"] = {
354612,
},
["Cancelar De caza con Khaliiq"] = {
354613,
},
["Emboscada del arrastrador"] = {
354614,
},
["[DNT] Ping Arthas"] = {
354630,
357845,
},
["Colisión de barco de transporte"] = {
354633,
},
["[DNT] Fight Arthas Aura"] = {
354641,
},
["Falla de caos"] = {
354642,
354849,
354867,
354887,
},
["Gas de gorm"] = {
354643,
354646,
},
["Elementos astillados"] = {
354647,
354648,
364736,
},
["Colisión e invocación de barco de transporte"] = {
354650,
},
["Esencia de añublo"] = {
354653,
},
["Arboleda protectora"] = {
354654,
354704,
354789,
},
["Efectos de despertar de barco de los Especuladores"] = {
354655,
},
["Fin de Disolver barco de los Especuladores"] = {
354657,
},
["Detonación de añublo"] = {
354659,
},
["Runecarver - Memory Version Cosmetic (DNT)"] = {
354660,
},
["Espejismo de distracción"] = {
354661,
354665,
354669,
354670,
354673,
354689,
},
["Sentinel Conversation [DNT]"] = {
354662,
},
["Construct Conversation [DNT]"] = {
354664,
},
["Reparación automática"] = {
354668,
},
["Crusher Conversation [DNT]"] = {
354671,
},
["Giant Conversation [DNT]"] = {
354672,
},
["Espejismo de distracción: teletransporte"] = {
354674,
},
["Brincos potenciados"] = {
354675,
354698,
},
["Ráfaga de estrella"] = {
354681,
354885,
},
["Hide Rune (DNT)"] = {
354685,
},
["[DNT] Kill Credit: Meet Adrestes"] = {
354687,
},
["[DNT] Play RTC: TOD - Temple of Devotion"] = {
354688,
},
["Devourer Rift (DNT)"] = {
354691,
},
["Flauta de hueso pálido"] = {
354692,
354800,
},
["[DNT] Enter Rift - Dissolve"] = {
354693,
355469,
},
["Area Trigger: Draven Flight [DNT]"] = {
354699,
354700,
},
["Toss Relic (DNT)"] = {
354702,
},
["Escudo de esencia"] = {
354705,
},
["Valentía potenciada"] = {
354707,
354722,
},
["Regeneración potenciada"] = {
354708,
354725,
},
["Fantasmagoría potenciada"] = {
354709,
354727,
},
["Rare Boss Check (DNT)"] = {
354710,
},
["Senda del héroe"] = {
354714,
354715,
354716,
354717,
354718,
354719,
354720,
354721,
367414,
373196,
373263,
373275,
393246,
393258,
393263,
393268,
393274,
393277,
393280,
393285,
393765,
393767,
410072,
410076,
410079,
410081,
424145,
424154,
424164,
424168,
424189,
424199,
440846,
445429,
445430,
445432,
445433,
445437,
445438,
445446,
445447,
445448,
445449,
467547,
467552,
1216783,
1226483,
1239156,
1254401,
1254553,
1254556,
1254558,
1254560,
1254564,
1254574,
1256166,
1286802,
1286805,
1286808,
1286810,
1286813,
1286829,
1286832,
},
["Niya: Hold Tea + Gorm [DNT]"] = {
354734,
},
["Transformación de Nilganihmaht"] = {
354735,
},
["De servicio"] = {
354736,
},
["Cancelar activar restricción de zona de núcleo de energía"] = {
354737,
},
["Perdido en la Zona Intermedia"] = {
354739,
354740,
},
["Campo de radiación"] = {
354741,
},
["Fulgencio"] = {
354743,
},
["Toda la investigación"] = {
354744,
},
["Detección de fragmento"] = {
354745,
},
["Orbe de reabastecimiento propio"] = {
354746,
},
["Transformación de Rapidín IV"] = {
354758,
},
["Caramelo de roca porosa"] = {
354759,
354768,
},
["Giro y aturdimiento"] = {
354762,
},
["Playtesting"] = {
354763,
354771,
365113,
367370,
367371,
381494,
381495,
381502,
381503,
381504,
},
["Té crepuscular"] = {
354764,
},
["Pan de harina de hueso"] = {
354766,
},
["Orden para Blop"] = {
354773,
},
["Pequeña conmoción"] = {
354775,
},
["Matriz de tormenta de portales"] = {
354776,
354786,
354824,
},
["La Falla"] = {
354778,
354779,
},
["Mascota Blop"] = {
354781,
},
["Entregar reliquias"] = {
354782,
355904,
357844,
392862,
},
["[DNT] Summon Bloop"] = {
354783,
354785,
},
["[DNT] Test Sound - Cry Emote Sound"] = {
354784,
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
["Jaula sellada de dominación"] = {
354804,
},
["Saliendo"] = {
354806,
457935,
1282067,
},
["Cobertura de falla de Las Fauces"] = {
354807,
},
["Luz prismática"] = {
354808,
},
["Presteza potenciada"] = {
354809,
354810,
354811,
},
["Espejismo de distracción: ralentizar"] = {
354812,
},
["Transformación antigua"] = {
354816,
},
["Transformación de exánime"] = {
354822,
},
["Semilla de propagación"] = {
354823,
},
["Sosteniendo la caja de muchas cosas"] = {
354828,
},
["[DNT] Picked Up"] = {
354833,
},
["[DNT] Screen Effect"] = {
354834,
},
["[DNT] Note Break"] = {
354836,
},
["Claridad tonante"] = {
354837,
364925,
381622,
},
["Oculto en La Falla"] = {
354840,
355763,
},
["Salir de la falla"] = {
354842,
},
["Camorrista tenaz"] = {
354843,
354844,
354845,
354847,
},
["Carga de Rechazar 500"] = {
354846,
},
["La caja de muchas cosas"] = {
354850,
},
["[DNT] Cancel Ride"] = {
354855,
},
["[DNT] Any Identity"] = {
354856,
},
["Haz de vigilancia"] = {
354858,
},
["[DNT] Kneel and Guard Stand"] = {
354861,
},
["Una rendija en la armadura"] = {
354868,
},
["[DNT] Summon Ooz"] = {
354869,
354871,
},
["Atravesando La Falla"] = {
354870,
},
["Ráfaga de viuda"] = {
354873,
354882,
},
["[DNT] Threaten Steward"] = {
354874,
354891,
},
["Ráfaga de gloria"] = {
354875,
354881,
},
["Ordenar a Flemín"] = {
354876,
},
["Ráfaga de médula"] = {
354877,
354880,
},
["Reparar teletransportador"] = {
354878,
356547,
},
["Mascota Flemín"] = {
354879,
},
["Falla de caos: Sombras"] = {
354883,
},
["Área de botón de acción extra"] = {
354886,
},
["Correa animada"] = {
354888,
355184,
},
["Corona sombría"] = {
354892,
},
["Flotar como una mariposa"] = {
354897,
},
["Hacha flamígera"] = {
354898,
354899,
},
["Machaque hendiente"] = {
354904,
},
["Niña interior"] = {
354909,
354911,
354914,
354915,
354917,
354922,
354940,
354941,
354943,
354946,
354947,
354950,
354952,
354954,
354956,
354959,
354960,
404226,
1273334,
},
["Glifo de desintegración"] = {
354932,
355020,
},
["Fragmentos gélidos"] = {
354933,
354934,
354935,
},
["Tromba de cometas"] = {
354936,
354937,
354938,
},
["Explosión de la puerta del cuarto de correos"] = {
354939,
},
["[DNT] Vignette Elevator Up"] = {
354963,
},
["Afinidad rúnica"] = {
354964,
357113,
},
["Portal a algún lugar"] = {
354972,
354973,
354974,
354975,
354976,
354977,
354978,
354979,
354980,
354981,
354982,
354983,
354984,
354985,
354986,
354987,
354988,
354989,
354990,
354991,
354992,
354993,
354994,
354995,
354996,
354997,
354998,
354999,
355000,
355001,
355002,
355003,
355004,
355005,
355006,
355007,
355008,
355009,
355010,
355011,
355012,
355013,
},
["Sino cercenado"] = {
355014,
},
["Stealth and Invisibility Detection with Circle 1.0 [DNT]"] = {
355015,
},
["Stealth and Invisibility Detection with Circle 4.2 [DNT]"] = {
355016,
},
["[DNT] Shuriken Blitz Visuals"] = {
355018,
355019,
},
["[DNT] Aura Stun Upper With FX"] = {
355021,
},
["Seguimiento de misiones de la espora de Marasmius"] = {
355022,
},
["Chispa de perspicacia"] = {
355023,
355044,
377099,
},
["Evitar daño de caída"] = {
355024,
},
["Seguimiento de misiones de Ella"] = {
355027,
},
["Seguimiento de misiones de ELGU - 007"] = {
355029,
},
["Seguimiento de misiones de Kiaranyka"] = {
355030,
},
["Seguimiento de misiones de Kinessa la Permeable"] = {
355032,
},
["Seguimiento de misiones de Ryuja Puñodescarga"] = {
355039,
},
["Seguimiento de misiones de Lassik Doblaespinazos"] = {
355041,
},
["Seguimiento de misiones de Manosfirmes"] = {
355043,
},
["Hechizo de aparición de fantasma visual"] = {
355045,
},
["Revientacaparazones"] = {
355048,
},
["Invocar a Val'kyr"] = {
355051,
459155,
459156,
459157,
459179,
},
["Grito de Mrrggllrrgg"] = {
355057,
},
["Golpe aplastador"] = {
355063,
},
["Supresión auditiva"] = {
355065,
355068,
},
["Conjurando"] = {
355066,
355080,
355082,
},
["Marca mortal"] = {
355070,
},
["Concentración de guardián"] = {
355071,
},
["Explosión de dolor"] = {
355072,
},
["Agonía atroz"] = {
355074,
355077,
356050,
},
["Credits 01"] = {
355076,
},
["Credits 02"] = {
355079,
},
["Credits 03"] = {
355081,
},
["Pluma fina de alafilada"] = {
355085,
},
["Pluma perforadora"] = {
355087,
},
["Teleport: Mirror to Maw [DNT]"] = {
355089,
},
["Égida de oscuridad"] = {
355090,
},
["[DNT] Summon Pelagos"] = {
355095,
355096,
362013,
362015,
363664,
},
["[DNT] Create Spike Grid"] = {
355097,
},
["Resonancia divina"] = {
355098,
355455,
356890,
364724,
367662,
384027,
384028,
384029,
384030,
386730,
386731,
386732,
386738,
387893,
387895,
387896,
1266308,
},
["Mazo vinculado al deber"] = {
355099,
364719,
367664,
},
["Estaciones de abundancia"] = {
355100,
355949,
364715,
367665,
},
["Esparciendo flores"] = {
355101,
},
["Esparciendo flores aromáticas"] = {
355102,
355161,
},
["flower dummy spell [DNT]"] = {
355103,
},
["[DNT] Spikes Despawn"] = {
355106,
},
["[DNT] Spike Pattern Start"] = {
355108,
},
["[DNT] Spikes Up Anim"] = {
355109,
},
["[DNT] Spike Up Anim"] = {
355111,
355528,
355529,
355530,
},
["Barra de energía de Zo'phex"] = {
355115,
},
["Invocar: kyriano"] = {
355116,
355117,
},
["Salto mrrggrrglrrlr"] = {
355118,
355121,
},
["Cancelar invocación: kyriano"] = {
355120,
},
["Sentinel Creature Visuals"] = {
355122,
},
["Colocando cebo"] = {
355131,
355181,
},
["Palito de pescado vigorizador"] = {
355132,
},
["Embate en carrera"] = {
355134,
355186,
},
["Fuerza embestidora"] = {
355135,
},
["Despojador eficiente"] = {
355141,
355146,
355149,
356366,
356370,
356455,
},
["Límite de espacio de lucha"] = {
355142,
355143,
355144,
},
["Vigorización de pescado"] = {
355147,
},
["Formar centinela"] = {
355150,
},
["[DNT] So'leah Power Play"] = {
355156,
358961,
359002,
},
["[DNT] Rededication"] = {
355158,
355160,
},
["Estatua de piedra porosa"] = {
355159,
355187,
},
["Esparcir flores"] = {
355162,
355164,
355200,
},
["Cancelar Anular aura"] = {
355168,
},
["Contendiente Val'kyr digna"] = {
355170,
},
["[DNT] REUSE ME [MTMM]"] = {
355171,
},
["Estatua de piedra ensombrecida"] = {
355175,
355189,
},
["Llevar a herido"] = {
355176,
},
["Toalla de manos envuelta"] = {
355183,
},
["Nido caído"] = {
355185,
},
["Teleport: Mirror to Sinfall [DNT]"] = {
355190,
},
["Test Weather"] = {
355196,
},
["Llevar flores"] = {
355197,
},
["Llevar aceites rituales de las sílfides"] = {
355198,
},
["Llevar incienso de sílfides"] = {
355199,
},
["Cancelar aura de llevando flores"] = {
355201,
},
["Travesía a Las Fauces"] = {
355204,
},
["Colocar aceite"] = {
355205,
},
["Cancelar Llevar aceites"] = {
355206,
},
["Detener combate"] = {
355207,
},
["Hechizo de invocación de Rescate de dragón"] = {
355208,
},
["Teleport: Gateway to Maw [DNT]"] = {
355209,
},
["Gateway: Maw Visuals [DNT]"] = {
355210,
},
["Teleport: Gateway to Elysian Hold [DNT]"] = {
355211,
},
["Chuchería esquiva para mascotas"] = {
355215,
355271,
355354,
},
["Send Event: Fly to Necropolis [DNT]"] = {
355217,
},
["Refuerzo: seguidor de Klontzas"] = {
355220,
355237,
355239,
363216,
363217,
},
["Drenar erradicación"] = {
355222,
355247,
},
["Summon Maw Boss  (DNT)"] = {
355223,
},
["Subyugar espíritu inferior"] = {
355224,
},
["Subyugar esencia inferior"] = {
355226,
},
["Arm Walk Anim Replacement"] = {
355229,
},
["Subyugar alma inferior"] = {
355230,
},
["Desdén y vesania"] = {
355232,
},
["Pez globo volátil"] = {
355234,
355420,
},
["Aniquilación desdeñosa"] = {
355246,
},
["Amigo"] = {
355248,
},
["Tormentors EOTJ Trigger"] = {
355253,
},
["[DNT] Portal Teleport Tazavesh"] = {
355260,
357783,
},
["Fritz"] = {
355261,
},
["Logro listo"] = {
355266,
},
["Machaque paquetero"] = {
355267,
355268,
},
["Alijo descubierto"] = {
355279,
355286,
355292,
},
["[DNT] Portal Network Area Trigger Aura"] = {
355285,
},
["Invocación de Rescate de dragón"] = {
355287,
},
["Cadenas de contención"] = {
355296,
},
["Deber eterno"] = {
355298,
356511,
356526,
356535,
359045,
1246562,
},
["Explosión de cadenas"] = {
355299,
355300,
355302,
366818,
366821,
},
["Reliquia de los Baldíos Helados"] = {
355301,
},
["Llamada del Señor de la Escarcha"] = {
355303,
},
["Felino espectral"] = {
355304,
356134,
356140,
358247,
358716,
},
["Vaticinio intrusivo"] = {
355305,
355984,
355985,
},
["Deshacer destino"] = {
355309,
357247,
357252,
357581,
357629,
358715,
368205,
368206,
},
["Cancelar Llevar incienso"] = {
355310,
},
["REUSE ME - UNUSED SPELL"] = {
355311,
},
["Nigromancia prohibida"] = {
355312,
356212,
356213,
1232556,
},
["Glándula ocular titánica"] = {
355313,
},
["Égida de Annhylde"] = {
355316,
358712,
359152,
},
["[DND] Exit Vehicle - 01 - Update Zone Auras, Phase Shift, Combat Removal"] = {
355317,
357964,
},
["Una voz en la oscuridad"] = {
355319,
357184,
357237,
357249,
357491,
357493,
357494,
357569,
357577,
},
["Lógica de los cañones del Reloj de Arena"] = {
355320,
},
["Perspicacia atormentada"] = {
355321,
356326,
356334,
},
["Cañones del Reloj de Arena"] = {
355322,
},
["Decantador de aullido eterno"] = {
355323,
},
["Fragmento de potro de torturador"] = {
355324,
},
["Aura de exclusón JR"] = {
355325,
},
["Cancelar aura de exclusión JR"] = {
355326,
},
["Torno de alma de ébano"] = {
355327,
357558,
},
["Matriz de defensa reactiva"] = {
355329,
356813,
356857,
356868,
},
["Stonewright RP Exclusion Aura"] = {
355330,
},
["Amplificador de fusión recuperado"] = {
355333,
},
["Cancelar aura de exclusión JR de la Pedregosa"] = {
355334,
},
["LJS test"] = {
355337,
},
["[DNT] Make Player a Vehicle"] = {
355340,
},
["[DNT] Visuals"] = {
355342,
},
["[DNT] Instrument Periodic Check Self"] = {
355343,
},
["[DNT] Teleport Home"] = {
355344,
},
["[DNT] Cancel Auras"] = {
355345,
361970,
365429,
390385,
414175,
427227,
428437,
428925,
429155,
430650,
443420,
457933,
1217799,
1220420,
1265753,
1288892,
1318397,
1318448,
1318453,
1318565,
1318578,
1326880,
},
["Falla de esencia"] = {
355349,
355350,
355351,
355353,
355355,
366326,
366328,
366329,
},
["Energía titánica"] = {
355356,
381820,
381826,
381838,
381865,
385707,
404440,
},
["Ready for Finale [DNT]"] = {
355359,
},
["Reacción rúnica"] = {
355360,
356796,
},
["Fuerza sobrecargada"] = {
355361,
355362,
355364,
},
["[DNT] Combat Phase"] = {
355372,
417425,
424857,
},
["Cámara SELFI arramblada"] = {
355379,
355382,
},
["Vínculo de esencia"] = {
355380,
355381,
},
["[DNT] Tazavesh Portal Gossip Selector: Mailroom"] = {
355385,
},
["Colapso de esencia"] = {
355393,
355394,
355395,
355396,
},
["[DNT] Ping Clones"] = {
355399,
359441,
362004,
369242,
369245,
383702,
385433,
386337,
392852,
472669,
},
["[DNT] Kalisthene Name Change"] = {
355401,
355402,
},
["[DNT] Teleport to Seat of the Archon"] = {
355403,
},
["[DNT] Kill Credit: Ceremony Attended"] = {
355404,
},
["[DNT] Play RTC: BPA - Bastion Paragon Adrestes"] = {
355405,
},
["Vuelo potenciado"] = {
355408,
356167,
1285035,
1285037,
1285040,
},
["[DNT] Tutorial Message"] = {
355409,
384698,
},
["[DNT] Remove Crowd Meter"] = {
355410,
},
["[DNT] Tazavesh Portal Gossip Selector: Speakeasy"] = {
355411,
},
["[DNT] Tazavesh Portal Gossip Selector: Elevator"] = {
355412,
},
["[DNT] Tazavesh Portal Gossip Selector: Menagerie"] = {
355413,
},
["[DNT] Tazavesh Portal Gossip Selector: So'leah"] = {
355414,
},
["Pellejo afilado"] = {
355415,
355416,
356444,
356445,
},
["Empower Area (9.1 ch6 Ritual) [DNT]"] = {
355421,
},
["Night Warrior Ritual Beams [ DNT]"] = {
355424,
355523,
357482,
357483,
357656,
},
["Presteza del alma"] = {
355425,
358686,
358991,
},
["¡Flash!"] = {
355427,
},
["Grilletes jurafauces"] = {
355428,
355441,
357843,
},
["Pisotón de marea"] = {
355429,
},
["Chispa de supresión"] = {
355437,
355438,
355439,
355440,
356479,
},
["Golpe de sanación"] = {
355444,
355445,
},
["Ascuas radiantes"] = {
355447,
364722,
367663,
},
["Play RTC Scene [DNT]"] = {
355448,
},
["Fin de disolver Reina del Invierno"] = {
355452,
},
["Fantasmagoría vigorizadora"] = {
355457,
},
["Saltar capítulo 2 de la curia - Torghast"] = {
355460,
},
["Visión de relicario"] = {
355462,
359210,
359211,
},
["Jabalina espectral"] = {
355467,
},
["Maw Rift (DNT)"] = {
355468,
},
["Quest Abandon [DNT]"] = {
355470,
355471,
355472,
408142,
1298662,
},
["Minas de conmoción"] = {
355473,
355474,
355475,
355476,
1244211,
1244212,
},
["Mensaje urgente de Ardenweald"] = {
355481,
355482,
355483,
355484,
355497,
355498,
},
["Almas duraderas"] = {
355485,
},
["Maestría potenciada"] = {
355486,
},
["Panoplia"] = {
355493,
},
["Credit - Worthy Val'kyr Chosen [DNT]"] = {
355494,
},
["¡Cae con estilo!"] = {
355499,
355503,
},
["Barrera de luz electrocutadora"] = {
355500,
355501,
355502,
},
["Cadenas de acero sombrío"] = {
355504,
355505,
355506,
355518,
355524,
356847,
357721,
357740,
},
["Battling EOTJ (DNT)"] = {
355510,
},
["Almacenamiento de reorientación"] = {
355511,
355572,
355601,
355604,
355607,
355672,
},
["Cancel Everything [DNT]"] = {
355512,
368807,
368808,
419155,
463682,
1217968,
1218484,
1240762,
1245859,
1254255,
1255684,
1256895,
1256922,
1279797,
1282506,
1282774,
},
["Protocolo de supresión: 6"] = {
355513,
355514,
355515,
355516,
355517,
355679,
},
["Saltar misiones de progreso de la historia de Torghast"] = {
355519,
},
["Forjar arma"] = {
355525,
358922,
359081,
359201,
457664,
},
["Ascuas de acero sombrío"] = {
355534,
355535,
357716,
357755,
357936,
359116,
},
["Invocar horror de acero sombrío"] = {
355536,
},
["Caparazón escudo"] = {
355538,
355539,
},
["Embate carroñero"] = {
355542,
},
["Matriz de aprehensión"] = {
355543,
355557,
355565,
},
["Cámara de los Secretos"] = {
355547,
},
["Inmolación caótica"] = {
355548,
},
["Marcar kyriana"] = {
355549,
},
["Cancelar Cámara de los Secretos"] = {
355552,
},
["[DNT] Upstairs"] = {
355555,
},
["[DNT] Downstairs"] = {
355556,
},
["Cielos oscurecidos"] = {
355560,
},
["Enjambre durmiente"] = {
355562,
355563,
355564,
358802,
},
["Languidez descentrada"] = {
355566,
},
["Equinoccio"] = {
355567,
},
["Hacha cruciforme"] = {
355568,
355571,
355573,
356459,
359034,
},
["Foco de precisión"] = {
355569,
},
["Hechizo de aparición de teniente de Las Fauces"] = {
355570,
},
["Maw Lieutenant A Interact Condition Aura"] = {
355574,
},
["Saltar capítulo 3 de la curia - Atisbar la oscuridad"] = {
355576,
},
["Tótem de campo estático"] = {
355580,
},
["Pluma olvidada"] = {
355582,
},
["[DNT] Duel Sequence"] = {
355593,
},
["Cámaras de Adamantita"] = {
355600,
},
["Amplificación de fusión"] = {
355605,
},
["Eliminar poderes de ánima"] = {
355606,
},
["Colocar el huevo"] = {
355610,
355612,
},
["Huevo colocado"] = {
355611,
},
["Alcance avieso"] = {
355613,
},
["Llevando reliquias"] = {
355616,
},
["Lanzamiento de reliquia"] = {
355617,
355618,
},
["[DNT] Soul Siphon"] = {
355622,
},
["Ataque azur"] = {
355627,
362969,
430844,
1237211,
},
["Velo de viento"] = {
355630,
355634,
},
["Campo de falange"] = {
355640,
},
["Centellear"] = {
355641,
1231309,
},
["Andanada de hiperluz"] = {
355642,
355643,
355644,
},
["Lanza de descarga"] = {
355645,
},
["Cadena del arca de Zovaal"] = {
355647,
355650,
355651,
355661,
355671,
355685,
355687,
355750,
355751,
356113,
398098,
},
["Hechizo de aparición de renombrar subasta"] = {
355662,
},
["Apisonadoras de hierro inamovibles"] = {
355665,
},
["Entrando en La Falla"] = {
355666,
},
["Sandalias resueltas"] = {
355667,
},
["Invocar alafilada"] = {
355669,
},
["[DNT] Small Empowered Area"] = {
355674,
},
["Estoque de entrenamiento"] = {
355677,
},
["Alarido de falla"] = {
355682,
},
["[DND] Exit Vehicle - 02 - Teleport"] = {
355684,
357966,
},
["Exit the Rift [DNT]"] = {
355692,
},
["Asalto de precisión"] = {
355693,
355730,
355744,
},
["Nube de cenizas urticantes"] = {
355694,
355770,
356606,
},
["Estocada de cuchilla"] = {
355697,
},
["Presencia escalofriante"] = {
355710,
355711,
375825,
382036,
396207,
396212,
},
["Fragmento de Bek"] = {
355721,
},
["Fragmento de Jas"] = {
355731,
},
["Fundir alma"] = {
355732,
},
["Fragmento de Rev"] = {
355739,
},
["Fragmento de Cor"] = {
355741,
},
["Fragmento de Kyr"] = {
355743,
},
["Fragmento de Tel"] = {
355748,
},
["Dominio rúnico"] = {
355752,
},
["Fragmento de Dyz"] = {
355755,
},
["Fragmento de Oth"] = {
355757,
},
["Destruir estatua"] = {
355758,
},
["Caja de cadenas tintineantes"] = {
355760,
},
["Fragmento de Zed"] = {
355766,
},
["[DNT] Teleport to Elysian Hold"] = {
355777,
},
["Guadaña de hoja doble"] = {
355778,
355787,
355788,
356461,
359036,
},
["Fuerza multiplicada"] = {
355783,
},
["[DNT] Send Event <Points> On Enter Combat"] = {
355784,
},
["Armadura ennegrecida"] = {
355786,
358988,
},
["Mirada de falla"] = {
355795,
},
["Embate de falla"] = {
355799,
},
["Tortura atroz"] = {
355805,
},
["[DNT] Counter"] = {
355807,
355818,
458396,
},
["[DNT] Death Gate Visual"] = {
355809,
},
["Ráfaga residual"] = {
355810,
},
["Sin duda"] = {
355812,
355813,
355815,
},
["Test Random Conversations (DNT)"] = {
355816,
},
["Ráfaga sin obstáculos"] = {
355820,
},
["Jump [DNT]"] = {
355821,
355825,
356428,
356454,
391911,
400951,
1256912,
},
["Emboscada de devorador"] = {
355824,
},
["[DNT] Rapier Override"] = {
355837,
},
["[DNT] Kill Credit: Streak"] = {
355844,
},
["[DNT] Kill Credit: Perfect"] = {
355846,
},
["[DNT] Kill Credit: Miss"] = {
355847,
},
["[DNT] Kill Credit: Hit"] = {
355848,
},
["Dead Drop Quest Cleanup"] = {
355852,
},
["Stage 2 Started [DNT]"] = {
355856,
},
["Stage 3 Started [DNT]"] = {
355857,
},
["[DNT] Perfect Parry"] = {
355859,
},
["[DNT] Parry Cover"] = {
355860,
},
["[DNT] Perfect Repost"] = {
355863,
},
["Resolución de Krelva"] = {
355864,
},
["[DNT] Repost Cover"] = {
355865,
},
["[DNT] Ping: Site Au Event Start"] = {
355871,
},
["Mazo del celador"] = {
355872,
},
["[DNT] Perfect Lunge"] = {
355873,
},
["[DNT] Lunge Cover"] = {
355874,
},
["Usar lacayo"] = {
355876,
},
["Justa del presagista"] = {
355881,
},
["Cámaras de Adamantita abiertas"] = {
355884,
},
["Anims: ReadyUnarmed-> FlyReadyUnarmed"] = {
355885,
},
["Mirada de agonía"] = {
355886,
364827,
},
["Bordón de luz sólida"] = {
355888,
355889,
355963,
355964,
},
["Matanza llameante"] = {
355890,
355892,
364825,
},
["[DNT] Teleport Out"] = {
355895,
},
["Mejora metalúrgica"] = {
355896,
},
["Sombra interior"] = {
355898,
},
["Granada de alteración"] = {
355899,
355900,
355902,
355903,
355969,
355970,
355971,
355974,
364443,
364444,
364445,
1236971,
1236981,
1240577,
1240579,
1240581,
},
["Reiniciar fase"] = {
355905,
366874,
369827,
},
["Fuente de tormento"] = {
355907,
355908,
355910,
},
["Emboscada nerubiana"] = {
355912,
355933,
},
["Glifo de contención"] = {
355915,
},
["Rodeo"] = {
355917,
355918,
355940,
},
["Edicto de cosechador"] = {
355920,
443549,
451055,
451991,
},
["Tempestad de castigadora"] = {
355928,
355929,
355931,
},
["Quemadura de chispa"] = {
355930,
},
["Barrera de luz sólida"] = {
355934,
364422,
366185,
366186,
},
["Aliento onírico"] = {
355936,
355941,
363922,
376788,
382614,
400943,
423808,
},
["Salto sacudetierra"] = {
355938,
355981,
},
["Interrogatorio atroz"] = {
355939,
},
["Esferafauces explosiva"] = {
355947,
},
["Bola y cadena personales"] = {
355953,
355954,
355955,
355967,
},
["Maleficencia"] = {
355960,
355962,
355968,
},
["Maleficencia persistente"] = {
355965,
},
["Infundir vista de la muerte"] = {
355975,
358548,
358549,
},
["Orbes infundidos de Las Fauces"] = {
355976,
355977,
355978,
355979,
},
["Escudo de refracción"] = {
355980,
356549,
},
["[DNT] Expelling Force"] = {
355983,
},
["Ráfaga deslumbrante"] = {
355986,
},
["[DNT] Credit: O'ara"] = {
355988,
},
["Ping - Zovaal's Vault"] = {
355990,
},
["Juramento demoníaco"] = {
355996,
364826,
},
["Haz rebanador"] = {
355998,
356001,
356003,
356011,
},
["Cutter Beam Creature Visual"] = {
356000,
},
["Entrada de Renathal"] = {
356002,
},
["Beam Visual"] = {
356005,
},
["Sobrecarga de artefacto"] = {
356006,
356007,
356008,
356012,
356146,
},
["Dardos tranquilizantes"] = {
356015,
356016,
},
["Orbe de terror"] = {
356022,
356023,
},
["Desgracia"] = {
356024,
360864,
362189,
362190,
},
["Descarga funesta"] = {
356025,
356026,
356027,
356028,
},
["Desgraciado"] = {
356032,
356033,
},
["Delay: Cleanup Spawns [DNT]"] = {
356034,
},
["Destrucción de alma"] = {
356035,
},
["[DND] Make Cat Go"] = {
356036,
356038,
},
["[DND] Make Cat Go 3"] = {
356040,
},
["RP Chat Bubble on Shandris"] = {
356045,
},
["[DNT] Devourer Beam"] = {
356048,
},
["Repairing [DNT]"] = {
356049,
},
["Buscaespías"] = {
356054,
},
["Shandris/Tyrande RP Heard"] = {
356055,
},
["Cosmetic Shopping!"] = {
356056,
356057,
356058,
356059,
356060,
356061,
},
["[DNT] Carry Core"] = {
356063,
},
["[DNT] Ping: Run to Cradle Door"] = {
356069,
},
["Llamar sombra"] = {
356071,
356072,
},
["Start Event [DNT]"] = {
356074,
356376,
375060,
391908,
407587,
},
["Bombardeo explosivo"] = {
356078,
356080,
356081,
},
["[DNT] Pre-trash highlight"] = {
356079,
},
["[DNT] Start Recipe Convo"] = {
356082,
},
["[DNT] Credit: Information Found"] = {
356083,
},
["Luz y sombra interiores"] = {
356085,
},
["Spawn Enemy [DNT]"] = {
356086,
356681,
},
["Summon Enemy [DNT]"] = {
356087,
356682,
},
["Broker Energy Shield Cosmetic"] = {
356089,
},
["Threat Neutralization Stalker Cosmetics"] = {
356091,
},
["Absorción de energía"] = {
356093,
},
["Artillería corrupta"] = {
356094,
356095,
356096,
356097,
356123,
},
["Pisotón apabullante"] = {
356099,
1285498,
},
["Threat Neutralization Empty Dummy"] = {
356102,
},
["Lacayo utilizable"] = {
356104,
},
["Invocar lacayos"] = {
356106,
},
["Desestabilizar lacayos"] = {
356107,
},
["Detonar lacayo"] = {
356108,
},
["Compañero dragón"] = {
356114,
359744,
359791,
359973,
360324,
360325,
},
["[DNT] Hub RP"] = {
356116,
},
["[DNT] Cancel Hub RP"] = {
356117,
},
["Instrument Being Played [DNT]"] = {
356118,
},
["Play Harp [DNT]"] = {
356119,
},
["Play Drum [DNT]"] = {
356120,
},
["Play Horn [DNT]"] = {
356121,
},
["Tocando música"] = {
356122,
},
["RPP - Convertirse en necroseñor"] = {
356124,
},
["RPP - Convertirse en venthyr"] = {
356126,
},
["RPP - Convertirse en kyriano"] = {
356127,
},
["RPP - Convertirse en sílfide nocturna"] = {
356128,
},
["Wilderling Chains [DNT]"] = {
356131,
},
["Send Event [DNT]"] = {
356132,
357486,
365978,
371881,
374526,
375220,
376604,
383043,
387430,
390874,
398093,
398094,
398095,
398097,
398112,
400083,
400084,
400316,
400318,
401226,
403036,
408532,
410278,
410308,
410309,
419201,
425842,
429941,
439337,
439463,
449359,
453063,
453092,
453095,
453097,
453102,
458608,
459083,
459561,
1224471,
1224586,
1236508,
1236827,
1238061,
1238062,
1249124,
1253832,
1255659,
1277937,
1277958,
1277959,
1277960,
1277961,
1277962,
1277963,
1284776,
},
["Toque espectral"] = {
356136,
356143,
356184,
},
["Domesticar al salvajizo"] = {
356137,
},
["Potenciar lanza"] = {
356139,
},
["Phase 2 Trigger Hardmode"] = {
356144,
},
["Phase 3 Trigger Hardmode"] = {
356145,
},
["[DND] Clone Player"] = {
356147,
357980,
412432,
469067,
1282515,
},
["Need [DNT]"] = {
356148,
},
["[DND] Clone Player Hit by Spin"] = {
356149,
},
["Skip Torghast Story Progression - Back Up"] = {
356150,
},
["¡Agárrate bien!"] = {
356151,
368614,
},
["Roll For Relic Drop (DNT)"] = {
356152,
359109,
},
["Progress [DNT]"] = {
356153,
416763,
},
["Lanzamiento de espada"] = {
356154,
356157,
356162,
356163,
356165,
368661,
},
["RP Chat Bubble on Darion"] = {
356155,
},
["Mograines RP Heard"] = {
356156,
},
["Embate profanador"] = {
356158,
356159,
356160,
356183,
},
["[DND] Exit Vehicle - 03 - Player Clone Clean Up"] = {
356161,
357984,
},
["Hot Streak [DNT]"] = {
356166,
},
["Remove 1 Stack: Progress (Ping Clones+Summon) [DNT]"] = {
356168,
},
["Rugido apabullante"] = {
356169,
},
["Game Won: Ping Summons [DNT]"] = {
356170,
},
["Give Need to Self + Emote (JDA)"] = {
356171,
358262,
},
["Need: Ping Summons (Including Clones) [DNT]"] = {
356172,
},
["Speed Boost [DNT]"] = {
356173,
1292076,
},
["Rare 19: Loot [DNT]"] = {
356175,
},
["End Game [DNT]"] = {
356176,
358281,
406140,
},
["Start Escort [DNT]"] = {
356177,
},
["Send Local Event: Spawn Attackers [DNT]"] = {
356180,
},
["Punzada atroz"] = {
356181,
},
["Portal de falla"] = {
356182,
356196,
356197,
356497,
},
["Find Relic Gorgers (DNT)"] = {
356185,
},
["[DND] Gurgl Becomes Personal Clone"] = {
356187,
},
["Find Relic Holders (DNT)"] = {
356189,
},
["Pociones poderosas de Popo"] = {
356190,
},
["Poción de Popo"] = {
356192,
356193,
},
["Conversation In Progress [DNT]"] = {
356194,
1277710,
},
["Conversation Ended [DNT]"] = {
356195,
},
["Anillo de duplicidad"] = {
356199,
356202,
357741,
},
["[DND] Stringfellowe Personal Despawn"] = {
356201,
},
["[DND] Stringfellowe Trigger"] = {
356209,
356211,
},
["RP Chat Bubble on Astarii"] = {
356210,
},
["[DNT] Kill Credit: Defended"] = {
356217,
},
["Summon Enemy Check (DNT)"] = {
356219,
},
["[DNT] Emeni Ping"] = {
356220,
},
["Tyrande/Astarii RP Heard"] = {
356222,
},
["[DNT] From Emeni Ping"] = {
356223,
},
["Summon Invading Scavenger"] = {
356224,
},
["Carroñero de estigias"] = {
356226,
},
["[DNT] Under the Illusion RTC"] = {
356227,
},
["Invocar ácaro invasor"] = {
356228,
},
["Runas korthianas antiguas"] = {
356229,
},
["Invocar horror invasor"] = {
356230,
},
["Invocar sombra invasora"] = {
356232,
357885,
},
["[DNT] RTC Complete"] = {
356233,
356893,
376400,
},
["Corazón de sombra"] = {
356235,
},
["Tajo de resucitado"] = {
356236,
},
["Atraer fulgor de alma"] = {
356237,
356243,
356244,
},
["Corte necrótico"] = {
356238,
},
["Faceta de ranura almanata"] = {
356242,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Toast"] = {
356246,
356432,
356596,
356597,
357992,
357993,
357994,
358449,
358450,
},
["Inflamar alma"] = {
356247,
},
["Vinculación desde el más allá"] = {
356248,
},
["Celda de contención de hiperluz"] = {
356251,
356560,
357798,
465119,
},
["[DNT] Broker Dungeon - Speakeasy - Enable AMB Sound"] = {
356252,
},
["Terrobichos"] = {
356253,
356440,
356447,
356685,
},
["Cámara de contención hiperespacial"] = {
356256,
},
["Escarcha y hielo"] = {
356257,
},
["Fundefauces"] = {
356261,
},
["Cargando con un cadáver"] = {
356266,
356363,
},
["Cosmetic Combat"] = {
356267,
356268,
},
["Find Rifts (DNT)"] = {
356269,
},
["Aura Removed: Cover [DNT]"] = {
356270,
},
["Conducto enfocado"] = {
356271,
356275,
356278,
356286,
356293,
356601,
356602,
358314,
358315,
358316,
366176,
366177,
366178,
},
["Corpse Pile Visuals [DNT]"] = {
356272,
},
["Corpse Pile Counter [DNT]"] = {
356273,
},
["Copy Weapons"] = {
356274,
},
["Alma triturada"] = {
356276,
356281,
357785,
357788,
},
["Throw Corpse on Heap [DNT]"] = {
356279,
356371,
},
["Vigilancia de compañero dragón"] = {
356280,
},
["Throw Corpse on Ground [DNT]"] = {
356283,
},
["Disfraz del cambiante"] = {
356284,
356322,
},
["Mostrar champifauces sabroso"] = {
356287,
},
["[DNT] Summon Gurney"] = {
356288,
356289,
},
["[DNT] Summon Hipokos"] = {
356290,
356291,
},
["Retirar gato"] = {
356294,
},
["Asalto calculado"] = {
356295,
356600,
366175,
},
["Corazón descongelado"] = {
356296,
},
["Mascota"] = {
356297,
401935,
453809,
},
["Kill Credit: Rare"] = {
356301,
359320,
365264,
},
["Baluarte de luz sólida"] = {
356304,
},
["Erupción de hiperluz"] = {
356308,
},
["[DND] Speedy IV Transformation - Summon Vehicle"] = {
356311,
},
["[DND] Speedy IV Transformation - Summon Clone"] = {
356312,
},
["Descarga angustiosa"] = {
356313,
},
["[DND] Abandon Quest"] = {
356315,
},
["Paseo amistoso"] = {
356316,
},
["Grilletes penosamente insuficientes"] = {
356318,
356323,
},
["Renombrar hechizo de aparición"] = {
356319,
},
["Glifo de contención potenciado"] = {
356324,
356537,
},
["Draka and Thrall RP Heard"] = {
356325,
},
["Taunt Visual"] = {
356328,
},
["Toque asolador"] = {
356329,
},
["[DNT] Ping: Cave Found"] = {
356330,
},
["Alimentar a Magulladura oscura"] = {
356331,
},
["Find Relic Caches (DNT)"] = {
356333,
357883,
},
["Invocar a Gurgl"] = {
356338,
},
["Adalid de Gurgl"] = {
356339,
},
["Hold Torch (Necro)"] = {
356341,
},
["Fragmento de aniquilación"] = {
356342,
356344,
364936,
},
["Llevando a Baldomero"] = {
356347,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Sentidos sincronizados"] = {
356354,
},
["Estado de llevando a Baldomero"] = {
356355,
},
["Espada de cercenamiento"] = {
356357,
356360,
},
["Defensa sanguina"] = {
356359,
356361,
356365,
},
["Bolsa de alma putrefacta"] = {
356362,
356369,
364935,
},
["Eco de la Muerte"] = {
356367,
},
["Read Floating Necromancy Book [DNT]"] = {
356368,
},
["Fragmentos de las cornamentas antiguas"] = {
356375,
364742,
},
["[DNT] Start a Performance"] = {
356380,
},
["Cólera fusionada"] = {
356385,
},
["Garras de Sath'zuul"] = {
356389,
356394,
},
["Orden pálida"] = {
356390,
356418,
356466,
356467,
358364,
364916,
},
["Palabra de las Sombras: manipulación"] = {
356392,
357028,
364914,
},
["Furia sanguina"] = {
356393,
},
["Armonía de las esferas"] = {
356395,
364913,
},
["[DNT] Reverse Missile"] = {
356396,
1266046,
1266047,
},
["Fruta triturada"] = {
356397,
356401,
356402,
},
["Jaina and Uther RP Heard"] = {
356398,
},
["RP Chat Bubble on Uther"] = {
356399,
},
["[DNT] Cosmetic Wait"] = {
356400,
},
["On EOTJ Battle Platform (DNT)"] = {
356409,
},
["FX Test Decal"] = {
356410,
},
["Line Attack Reverse Cast Dummy"] = {
356412,
},
["[DNT] Weapon Picker"] = {
356416,
},
["¿Se podrá triturar?"] = {
356417,
},
["Juzgar alma"] = {
356419,
356420,
356421,
},
["[DNT] Emanating Heat Rez Check"] = {
356423,
},
["Calor emanante"] = {
356424,
},
["Resurrección de can del Núcleo"] = {
356425,
},
["RP Chat Bubble on Thrall"] = {
356429,
},
["Descarga profana"] = {
356431,
358543,
358544,
},
["Ráfaga estelar"] = {
356433,
356468,
356474,
356517,
356527,
356536,
358124,
358134,
405389,
406430,
421072,
1254384,
},
["Convoy de las curias"] = {
356434,
356435,
},
["Carne triturada"] = {
356436,
356437,
356438,
},
["Lanzar tentáculo"] = {
356439,
},
["Aguijonero envenenado"] = {
356442,
},
["Tormenta de picos"] = {
356448,
356449,
},
["Campana de vísperas de armonía"] = {
356451,
},
["[DNT] Broker Disc Mount"] = {
356462,
},
["Provocación grupal"] = {
356469,
},
["Escalofrío intenso"] = {
356470,
},
["[DNT] Ping Self"] = {
356473,
},
["Reverse Cast: Ride [DNT]"] = {
356476,
362604,
},
["[DNT] Ping Quest Complete"] = {
356477,
},
["Verdura podrida"] = {
356480,
356481,
},
["Dead: Hide Outline [DNT]"] = {
356483,
391246,
391255,
},
["Juguete triturado"] = {
356484,
356485,
356486,
},
["Arrojar juguete"] = {
356487,
},
["La historia de Sarge"] = {
356488,
},
["Enviar gato"] = {
356489,
356491,
},
["Palo brillante triturado"] = {
356493,
356494,
356495,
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
["Dulces sueños"] = {
356506,
356507,
356508,
1262372,
},
["Blocker Aura"] = {
356509,
374966,
383482,
},
["Huella caótica"] = {
356510,
},
["Impostor"] = {
356516,
356519,
356524,
},
["Heridas necróticas"] = {
356520,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - West  (MDE)"] = {
356529,
},
["Aterravínculo"] = {
356530,
356538,
356540,
356541,
356542,
356640,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - South (MDE)"] = {
356531,
},
["Máscara directa"] = {
356532,
},
["Protección aterradora"] = {
356533,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - East (MDE)"] = {
356534,
},
["[DNT] Anima Drop Target"] = {
356543,
},
["Heridas necróticas: sanación"] = {
356544,
},
["Desplegar ánima"] = {
356545,
356546,
},
["Pulso radiante"] = {
356548,
},
["Facultad de campeón"] = {
356550,
},
["[DNT] Send Event 78761 On Enter Combat"] = {
356551,
},
["[DNT] Drop Quest Complete?"] = {
356554,
},
["[DNT] Temporal Dragon Spawn In VFX"] = {
356556,
356557,
356558,
},
["¡De aquí no pasas!"] = {
356559,
357799,
},
["Inspeccionar huevo"] = {
356561,
},
["Grilletes de maldición"] = {
356565,
356566,
356567,
356568,
},
["Bajo tortura"] = {
356569,
358992,
},
["[DNT] Aura Vendor AreaTrigger"] = {
356570,
356574,
356575,
359442,
},
["[DNT] Ping: Place Animate Cores"] = {
356572,
},
["Seguidor: Chachi el Artista"] = {
356577,
},
["Seguidora: Madame Iza"] = {
356578,
},
["Seguidora: Lucía"] = {
356579,
},
["Seguidor: Hermestes"] = {
356580,
},
["Seguidor: Cromas el Místico"] = {
356581,
},
["Seguidora: espíritu guía áurica"] = {
356582,
},
["Seguidora: Sulanoom"] = {
356583,
},
["Seguidora: Elwyn"] = {
356584,
},
["Seguidora: Yanlar"] = {
356585,
},
["Seguidora: Lyra Pedrisca"] = {
356586,
},
["Seguidor: Enceladus"] = {
356587,
},
["Seguidor: Mortecolmillo"] = {
356588,
},
["Mostrando"] = {
356589,
1266346,
},
["Ira impenitente"] = {
356590,
},
["Brebaje generoso"] = {
356592,
364860,
386949,
},
["Energía descubierta"] = {
356593,
},
["Korrak's Revenge: On Aura Removed Start Quest"] = {
356595,
},
["[DNT] Credit: Relic Archived"] = {
356603,
},
["Marca del caos: Sombras"] = {
356604,
},
["Vindicación indulgente"] = {
356607,
},
["[DNT] Summon Al'firim"] = {
356609,
356610,
},
["[DNT] Ping: Relic Archived"] = {
356611,
},
["Tallador de modelado de aleaciones"] = {
356613,
},
["Posesión celosa"] = {
356614,
},
["Marca del caos: Fuego"] = {
356616,
},
["Faltriquera de fragmentos cortantes"] = {
356618,
356620,
364740,
},
["Marca del caos: Naturaleza"] = {
356621,
},
["Conversation: No Quiz [DNT]"] = {
356623,
},
["Marca del caos: Escarcha"] = {
356626,
},
["Betray Ve'nari Immediately [DNT]"] = {
356627,
},
["Otorgar poder: Asalto calculado"] = {
356628,
},
["Betray Ve'nari Eventually  [DNT]"] = {
356629,
},
["Loyal to Ve'nari [DNT]"] = {
356630,
},
["Invocar Air Blade"] = {
356631,
},
["Marca del caos: Arcano"] = {
356632,
},
["Lanzar brebaje viscoso"] = {
356633,
},
["Lightning Nitro"] = {
356635,
},
["Destroy Pylon [DNT]"] = {
356636,
},
["500 estigias"] = {
356637,
},
["Lanzar dosis saludable"] = {
356638,
},
["K.OS. Scatterpack"] = {
356639,
356644,
356645,
},
["Coser heridas"] = {
356642,
357769,
358403,
},
["Invocar a Vil'thras"] = {
356643,
},
["[DNT] Gate"] = {
356648,
},
["Moving [DNT]"] = {
356655,
1229289,
1250773,
},
["Huella caótica: Sombras"] = {
356656,
},
["Huella caótica: Arcano"] = {
356658,
},
["Huella caótica: Escarcha"] = {
356659,
},
["Huella caótica: Naturaleza"] = {
356660,
},
["Huella caótica: Fuego"] = {
356661,
},
["Escudo refractivo"] = {
356662,
},
["Ráfaga refractiva"] = {
356663,
},
["[DNT] Left Rein"] = {
356664,
375629,
381596,
382567,
1235626,
},
["[DNT] Right Rein"] = {
356665,
375628,
1235628,
},
["Refractado"] = {
356669,
},
["Escoltando suministros de asalto"] = {
356670,
},
["Otorgar poder: Escudo refractivo"] = {
356672,
},
["Garrafa oscura de Zovaal"] = {
356676,
356683,
356688,
},
["Cata de ánima"] = {
356677,
},
["[DNT] Trade"] = {
356678,
},
["Rogue Missiles"] = {
356679,
},
["Grito de guerra decantado"] = {
356687,
},
["Tercer aliento"] = {
356689,
},
["[DNT] Eligible To Trade"] = {
356691,
},
["Comerciante ocupado"] = {
356694,
},
["Complete Steps (DNT)"] = {
356698,
356782,
356861,
356872,
356906,
},
["Apply Phase"] = {
356700,
},
["Armonía de silfelino"] = {
356705,
364861,
},
["Reino salvaje"] = {
356707,
358250,
},
["Champifauces cuestionables"] = {
356708,
356709,
356715,
356754,
},
["Can I Leave Yet [DNT]"] = {
356710,
356725,
356728,
},
["Murmullos de Ner'zhul"] = {
356713,
},
["Daño del Rogue Missile"] = {
356718,
},
["Picadura quimérica"] = {
356719,
},
["Being Ambushed [DNT]"] = {
356724,
356726,
356729,
},
["Veneno de araña"] = {
356727,
},
["Carga de Grito Infernal"] = {
356731,
357045,
},
["Gain Conduit Energy [DNT]"] = {
356732,
},
["VK Plasma Rifles"] = {
356735,
},
["Daño del VK Plasma Rifle"] = {
356737,
},
["Apuesta del inocente"] = {
356740,
356779,
},
["Fedora de repuesto de Hips"] = {
356742,
},
["Sombrerito encantador"] = {
356743,
},
["Mod de velocidad de montura: velocidad de compañero dragón de nivel 1"] = {
356747,
},
["Mod de velocidad de montura: velocidad de compañero dragón de nivel 2"] = {
356748,
},
["Mod de velocidad de montura: velocidad de compañero dragón de nivel 3"] = {
356749,
},
["Ajustar arma"] = {
356750,
356752,
356753,
},
["Hechizo de aparición de tormento de jefe final"] = {
356755,
},
["[DNT] Carry Stuff"] = {
356756,
367297,
},
["BF's Slipsauce"] = {
356757,
357457,
},
["[DND] Oil Slicked"] = {
356761,
},
["[DNT] Carry Food Stuffs"] = {
356762,
},
["Escudo jurafauces"] = {
356764,
356928,
},
["[DNT] Serve Food"] = {
356765,
},
["Baluarte jurafauces"] = {
356770,
356804,
356805,
356807,
},
["Reparar carruaje"] = {
356771,
},
["Aro oscilante"] = {
356772,
356856,
},
["Exposición de sílfide"] = {
356773,
356774,
},
["Apuesta ganadora"] = {
356778,
},
["Atento"] = {
356786,
403883,
},
["[DND] Cosmetic - Spin Out"] = {
356787,
},
["Vórtice de campana de vísperas enfurecido"] = {
356789,
},
["Portal de Tazavesh"] = {
356792,
356793,
},
["Malganis Update Credit [DNT]"] = {
356797,
},
["Apuesta perdedora"] = {
356799,
},
["Play Scene [DNT]"] = {
356800,
377238,
377398,
377400,
377430,
400708,
401051,
405187,
406111,
406135,
406136,
406137,
412521,
413102,
416080,
421280,
421869,
424453,
425148,
426326,
428069,
433274,
433529,
434123,
435400,
436050,
440712,
449893,
449902,
449903,
449904,
449905,
459822,
460653,
461334,
461458,
462923,
462925,
462927,
462928,
462943,
462944,
463952,
464238,
466558,
468611,
468678,
469170,
470980,
1215041,
1216396,
1217229,
1217687,
1217809,
1217814,
1218361,
1223136,
1224206,
1224986,
1225169,
1225874,
1232563,
1235138,
1239998,
1256095,
1264208,
1266499,
1271917,
1280214,
1281599,
},
["Caminaluz sagrado"] = {
356802,
},
["Grab Bunny [DNT]"] = {
356806,
},
["Evocador Devastación"] = {
356809,
462076,
1256943,
1286123,
},
["Evocador Preservación"] = {
356810,
462078,
1256944,
},
["Dislocación frustrada"] = {
356812,
},
["Evocador inicial"] = {
356816,
},
["Embate de jurafauces"] = {
356817,
356819,
357114,
},
["Enseñanzas siniestras"] = {
356818,
364859,
},
["Llamas mortales"] = {
356820,
},
["Bear Claw Mine"] = {
356821,
},
["Daño de la Bear Claw Mine"] = {
356823,
},
["Zapatos de baile diminutos"] = {
356827,
357540,
360831,
},
["Colmillo goteante"] = {
356828,
356829,
356831,
},
["[DNT] Arm VFX Right"] = {
356830,
},
["[DNT] Arm VFX Left"] = {
356832,
},
["[DNT] Summon Tauralus"] = {
356833,
356834,
},
["[DNT] Cancel Tauralus"] = {
356836,
},
["[DNT] Ping Tauralus"] = {
356837,
},
["Emoción de la batalla"] = {
356838,
},
["[DNT] Area Trigger Visual"] = {
356839,
356841,
361642,
400938,
409390,
410347,
410817,
418411,
436813,
437459,
468793,
1239457,
1245548,
1251662,
1265514,
1269262,
1292134,
1293492,
1294196,
1302980,
1308782,
1312074,
},
["Maw Spirit (DNT)"] = {
356840,
},
["[DNT] Blood Stains"] = {
356842,
1232653,
},
["Llamas negras"] = {
356844,
},
["Esferafauces explosivas"] = {
356853,
},
["Phylactery Revives Kel'Thuzad Cosmetic"] = {
356859,
356876,
356879,
},
["Temas roqueros"] = {
356860,
},
["Resguardo de runa dominadora"] = {
356863,
356867,
},
["North Side  Rename Spawn Spell"] = {
356864,
},
["Muerte aplastante"] = {
356865,
356869,
356875,
},
["[DNT] Serve Drink"] = {
356866,
473534,
1226651,
},
["Runa dominadora"] = {
356871,
},
["Runas dominadoras"] = {
356873,
},
["Play Movie and Despawn Summons"] = {
356874,
},
["Corazón de las sílfides"] = {
356877,
356881,
364856,
},
["[DNT] Poorly Forged Security Credentials"] = {
356878,
},
["Vuelo tomado"] = {
356883,
},
["[DNT] Ghostly Appearance"] = {
356889,
},
["[DNT] RTC Maldraxxus"] = {
356891,
},
["Creación del sigilo de los venthyr"] = {
356895,
},
["[DNT] Passable Forged Security Credentials"] = {
356899,
},
["initial Khaliiq RP done [DNT]"] = {
356909,
},
["Cargado para la batalla"] = {
356910,
},
["Resonancia metálica"] = {
356911,
},
["Bayoneta de tauralus"] = {
356912,
},
["Fauces del gigante"] = {
356913,
},
["Cadena de custodia"] = {
356929,
356930,
356932,
357691,
},
["Entregar reliquia"] = {
356931,
356933,
356934,
356935,
356936,
356937,
356938,
356939,
356940,
1245757,
},
["Vientos de Corona de Hielo"] = {
356941,
356986,
},
["Emerger de las profundidades"] = {
356944,
356945,
356946,
},
["Maw Lieutenant A Interaction Marker Dummy [DNT]"] = {
356947,
},
["Maw Lieutenant B Interaction Marker Dummy [DNT]"] = {
356948,
},
["Maw Lieutenant C Interaction Marker Dummy [DNT]"] = {
356949,
},
["Maw Lieutenant D Interaction Marker Dummy [DNT]"] = {
356950,
},
["Desatar tormento"] = {
356951,
},
["Tormento perpetuo"] = {
356952,
356953,
},
["Ritual sombrafauces"] = {
356956,
},
["Investigación del Relicario"] = {
356960,
},
["Bestias afines"] = {
356962,
},
["Gritos de terror"] = {
356963,
356966,
356969,
},
["Furia jurafauces"] = {
356965,
},
["Revés de hiperluz"] = {
356967,
},
["Máscara embrujada"] = {
356968,
},
["Furia de otro mundo"] = {
356970,
},
["Embate del terror profanador"] = {
356981,
356982,
357364,
357365,
},
["[DNT] Party Aura"] = {
356983,
},
["Tormenta colérica"] = {
356987,
356988,
},
["Equipamiento de escalarrocas"] = {
356998,
},
["[DNT] Customs Entrance Teleport"] = {
357004,
},
["Consumir cólera"] = {
357011,
357015,
357017,
},
["Silbato agudo"] = {
357012,
},
["Conmoción consecutiva"] = {
357018,
357021,
357025,
},
["Retirada de fragmentos de luz"] = {
357019,
357197,
357200,
357201,
},
["Preparando equipo de ofrendas"] = {
357020,
},
["[DNT] Aura Update Interact"] = {
357022,
},
["[DNT] Ping The Gang"] = {
357024,
},
["[DNT] Ping: Main Console"] = {
357026,
},
["Bomba de hiperluz"] = {
357029,
357042,
},
["Fragmento ominoso de Bek"] = {
357031,
},
["Fragmento ominoso de Jas"] = {
357032,
},
["Fragmento ominoso de Rev"] = {
357033,
},
["Fragmento ominoso de Cor"] = {
357034,
},
["Fragmento ominoso de Kyr"] = {
357035,
},
["Fragmento ominoso de Tel"] = {
357036,
},
["Fragmento ominoso de Dyz"] = {
357037,
},
["Fragmento ominoso de Oth"] = {
357038,
},
["Fragmento ominoso de Zed"] = {
357040,
},
["Corazón templado"] = {
357044,
},
["Jump to End Point [DNT]"] = {
357048,
},
["Fragmento desolado de Bek"] = {
357049,
},
["Fragmento desolado de Jas"] = {
357050,
},
["Fragmento desolado de Rev"] = {
357051,
},
["Fragmento desolado de Cor"] = {
357052,
},
["Fragmento desolado de Kyr"] = {
357053,
},
["Fragmento desolado de Tel"] = {
357054,
},
["Fragmento desolado de Dyz"] = {
357055,
},
["Fragmento desolado de Oth"] = {
357056,
},
["Fragmento desolado de Zed"] = {
357057,
},
["Fragmento premonitorio de Bek"] = {
357058,
},
["Fragmento premonitorio de Jas"] = {
357060,
},
["Fragmento premonitorio de Rev"] = {
357061,
},
["Fragmento premonitorio de Cor"] = {
357062,
},
["Fragmento premonitorio de Kyr"] = {
357063,
},
["Fragmento premonitorio de Tel"] = {
357064,
},
["Fragmento premonitorio de Dyz"] = {
357065,
},
["Fragmento premonitorio de Oth"] = {
357066,
},
["Fragmento premonitorio de Zed"] = {
357067,
},
["Fragmento portentoso de Oth"] = {
357068,
},
["Fragmento portentoso de Bek"] = {
357069,
},
["Fragmento portentoso de Jas"] = {
357071,
},
["Fragmento portentoso de Rev"] = {
357072,
},
["Fragmento portentoso de Cor"] = {
357073,
},
["Fragmento portentoso de Kyr"] = {
357074,
},
["Fragmento portentoso de Tel"] = {
357075,
},
["Fragmento portentoso de Dyz"] = {
357076,
},
["Fragmento portentoso de Zed"] = {
357077,
},
["Templado de corazón"] = {
357078,
},
["Derramar el té"] = {
357079,
},
["Descarga negra"] = {
357083,
},
["Liberar sus gritos"] = {
357087,
357090,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["Rajar carne"] = {
357091,
357239,
},
["[DNT] Kill Credit: Situation"] = {
357092,
},
["[DNT] Bear Credit"] = {
357093,
},
["[DNT] Moar Bears"] = {
357095,
},
["Cosmetic - Carry Barrel"] = {
357099,
},
["Cosmetic - Carry Box"] = {
357100,
},
["Portal de banda: Oribos"] = {
357102,
},
["Arremetida apabullante"] = {
357108,
},
["Onda de estasis Arcana"] = {
357109,
},
["Cadenas de Las Fauces"] = {
357110,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["Fervor jurafauces"] = {
357115,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["Ofrenda final"] = {
357122,
},
["Aullido estremecedor"] = {
357123,
},
["Cosecha de agonía"] = {
357125,
357126,
357127,
},
["Ira del señor de la guerra"] = {
357130,
357131,
357132,
358862,
358864,
},
["[DNT] Anima Missile"] = {
357133,
357134,
},
["Bendición de monstruosidad"] = {
357141,
},
["Pincho de ascuas"] = {
357143,
},
["Detecting (DNT)"] = {
357151,
},
["[DNT] Kill Credit: Tea Shenanigans Done"] = {
357156,
},
["Teizado"] = {
357158,
},
["Comprensión estudiosa"] = {
357163,
357168,
},
["[DNT] You Did It"] = {
357164,
},
["Escrito sobre construcciones monstruosas"] = {
357169,
},
["Salva potenciada"] = {
357172,
357173,
357177,
},
["Odyn Wants Everyone Silent (DNT)"] = {
357175,
},
["[DNT] Ping Bear"] = {
357176,
},
["Energize (Fills in 70s) [DNT]"] = {
357178,
},
["Cancel Odyn Wants Everyone Silent (DNT)"] = {
357180,
},
["Fuerza de la lealtad"] = {
357185,
},
["Técnica doble"] = {
357188,
357189,
1245669,
1245677,
},
["Vulnerabilidad de las estrellas"] = {
357190,
357700,
},
["Catador de Theotar"] = {
357191,
},
["Aluvión oscuro"] = {
357192,
},
["Invocar Marauder"] = {
357193,
},
["Cancel Auras for Quest on Abort  (DNT)"] = {
357195,
},
["Theotar Gossip (JDA)"] = {
357202,
},
["Pira"] = {
357211,
357212,
373467,
373471,
373630,
393568,
431148,
431151,
431152,
1236970,
},
["Empowered Flight (Forced)"] = {
357215,
},
["Estrella errante"] = {
357226,
357228,
},
["Potenciador de cronoluz"] = {
357229,
},
["Púlsar errante"] = {
357238,
357256,
},
["Pulsar Visual"] = {
357241,
},
["Calor avivado"] = {
357242,
357257,
357258,
},
["Invocar a la Pedregosa"] = {
357244,
},
["Invocar a Uther"] = {
357246,
366486,
},
["Invocar a Bayalunar"] = {
357250,
},
["Reunir aliados de la curia"] = {
357251,
372041,
372042,
372043,
},
["Beber alma"] = {
357259,
357262,
357270,
},
["[PH] Test Vehicle Summon"] = {
357264,
},
["[DND] Summon - Vehicle - A Triangle Car"] = {
357265,
},
["Patada circular de cola de dragón"] = {
357266,
},
["Fuego infernal de Zovaal"] = {
357267,
357268,
357269,
357272,
357273,
357324,
},
["Caída de meteoritos"] = {
357271,
357274,
},
["Observación de las estrellas"] = {
357276,
},
["Desaparición del púlsar"] = {
357277,
},
["Fuente de dolor"] = {
357280,
},
["Tajo de energía"] = {
357281,
1231315,
1231759,
},
["Revigorizar"] = {
357284,
},
["[DNT] Ping Little Bear"] = {
357285,
},
["Agarre del río"] = {
357286,
357288,
},
["Bolsa de seguridad"] = {
357287,
},
["Espíritu de Ka-Sha"] = {
357293,
357318,
357326,
357335,
},
["Succión de calor"] = {
357294,
357297,
357303,
357304,
},
["[DNT] Test Spell"] = {
357296,
400151,
415647,
1294922,
},
["Presa aislada"] = {
357300,
357305,
357323,
388113,
},
["Dummy"] = {
357308,
357309,
357310,
357311,
357312,
357313,
357314,
357315,
357316,
357317,
370118,
370609,
391633,
427218,
464773,
1219326,
},
["Guja nocturna"] = {
357320,
357322,
357529,
357671,
},
["Corriente de calor"] = {
357321,
},
["Torrente de llama de alma"] = {
357327,
357328,
357329,
357331,
357333,
},
["Sundog Beams"] = {
357336,
},
["[[DND] Summon Tracking Missile 1"] = {
357338,
},
["[DND] Summon Tracking Missile 2"] = {
357339,
},
["[DND] Summon Tracking Missile 3"] = {
357342,
},
["Llamas del destino"] = {
357343,
357350,
357351,
357352,
357353,
},
["[DND] Summon Tracking Missile 1a - Area Trigger"] = {
357344,
},
["Sundog Beam"] = {
357346,
},
["Escudo del destino"] = {
357354,
},
["Ondas cinéreas"] = {
357356,
357357,
357422,
357423,
},
["Jaula del Carcelero"] = {
357358,
357363,
},
["Mangual ígneo"] = {
357359,
357360,
357361,
},
["Phase: Hide Korthia Intro Players [DNT]"] = {
357368,
},
["Afilar acero"] = {
357369,
},
["[DND] Tracking Missile Damage Dummy Signal"] = {
357372,
},
["Sentencia de destierro"] = {
357374,
357376,
357378,
357380,
357411,
},
["[DND] Target Lock"] = {
357375,
},
["Celda lujosa del Carcelero"] = {
357381,
357383,
},
["Desvelar secretos"] = {
357382,
357385,
357386,
},
["Cancel Aura Points 0 @ Demon Creator [DNT]"] = {
357384,
},
["Fragmentos de forja llameantes"] = {
357387,
357388,
357389,
357390,
},
["Primer encuentro con Tal-Galan"] = {
357393,
},
["Explosión angustiosa"] = {
357394,
357396,
357397,
357398,
},
["¡Sorpresa del sire Denathrius!"] = {
357401,
},
["Salva de descarga de alma"] = {
357402,
},
["Canción discordante"] = {
357404,
447521,
},
["Invocar Dirt Devil"] = {
357405,
},
["Invocar Battle Trak"] = {
357406,
},
["Invocar Havac"] = {
357407,
},
["Pinchos de caparazón teñidos de Escarcha"] = {
357409,
},
["Champifauces evolucionados"] = {
357410,
357433,
},
["Stop Scaring [DNT]"] = {
357412,
},
["Start Scaring [DNT]"] = {
357413,
},
["Ascuas de flamaforja"] = {
357414,
357415,
357416,
357417,
357418,
},
["Ping Theotar: Summon [DNT]"] = {
357420,
},
["Ping Theotar: Desummon [DNT]"] = {
357421,
},
["Conjurar visión"] = {
357424,
},
["Retirar visión"] = {
357425,
},
["Semillas de fuego"] = {
357429,
357430,
357435,
},
["Solo infeccioso"] = {
357436,
1244563,
},
["Plumón de administrador"] = {
357437,
357666,
},
["Raíces huecas"] = {
357441,
357449,
357455,
},
["Raíces hambrientas"] = {
357442,
357443,
},
["[DNT] Artifact Creation"] = {
357444,
357456,
},
["So'leah Death Effects [DNT]"] = {
357446,
},
["Baile"] = {
357452,
},
["Pérdida de control por mancha en el suelo"] = {
357458,
},
["Visión ocular de Las Fauces"] = {
357459,
},
["Reino de las Sombras en miniatura"] = {
357460,
357463,
357470,
357474,
357475,
357476,
357477,
},
["¡Atiborrado!"] = {
357461,
408747,
408750,
408751,
415032,
},
["Festín interminable de Theotar"] = {
357462,
},
["Campo de ralentización"] = {
357464,
},
["Paseo de Tal-Galan"] = {
357465,
},
["K.OS. Scatterpack preparado"] = {
357466,
},
["Daño de K.OS. Scatterpack"] = {
357467,
},
["Comilona interminable"] = {
357469,
},
["[DND] KO Scatterpack Trigger"] = {
357471,
},
["Reliquia estelar de atrezo"] = {
357472,
},
["[DNT] Artifact Collection"] = {
357473,
},
["Polvo de sombra"] = {
357478,
},
["Convocación de Elune"] = {
357479,
},
["[DNT] Sax"] = {
357484,
},
["Fijación musical"] = {
357485,
357572,
},
["Reforzar el asalto"] = {
357487,
357488,
357490,
},
["Linimento cinéreo"] = {
357489,
},
["Covenants Arrive (DNT)"] = {
357492,
},
["Parálisis perpetua"] = {
357495,
357500,
},
["Pincho de vida"] = {
357497,
},
["REUSE ME - Unused Spell"] = {
357501,
},
["Resguardo de centinela"] = {
357502,
357504,
},
["Restallido hielahuesos"] = {
357507,
357510,
},
["Redoble de tambor"] = {
357513,
357517,
412750,
412755,
},
["Tumba hielahuesos"] = {
357515,
358256,
358258,
358269,
},
["Transfiguración de almas"] = {
357516,
357521,
},
["Arrastre del Vacío"] = {
357518,
357651,
},
["[DNT] Sticks"] = {
357519,
},
["[DNT] Guitar"] = {
357523,
},
["Leyenda de la animapoza"] = {
357528,
358935,
358936,
358937,
358939,
},
["[DNT] Player Pings Emeni"] = {
357530,
},
["Enjambre de fatalidad"] = {
357535,
357536,
357539,
357561,
},
["[DNT] Disassemble"] = {
357537,
},
["Invocar abominación pequeña"] = {
357538,
},
["Rasgar acorde"] = {
357542,
},
["Presa de la fatalidad"] = {
357543,
},
["Fatalidad persistente"] = {
357544,
},
["Reliquia maldraxxi"] = {
357545,
},
["Personalizador de Racers 19.9.3"] = {
357546,
},
["Reliquia kyriana"] = {
357548,
},
["Fatalidad final"] = {
357551,
},
["Reliquia de la Cacería Salvaje"] = {
357552,
},
["Kit de autoembalsamamiento"] = {
357556,
},
["Reliquia de cosechador"] = {
357562,
},
["Siguiente color"] = {
357563,
},
["Guanteletes llameantes"] = {
357565,
357566,
},
["[DNT] Owl Visage"] = {
357568,
},
["[DNT] Emeni Clone Ping"] = {
357570,
},
["Fuego salvaje estigio"] = {
357573,
357576,
357578,
357580,
},
["Marca de campeón"] = {
357575,
},
["[DNT] Teleport to Font of Fealty"] = {
357579,
},
["Maestría de campeón"] = {
357582,
},
["Brutalidad de campeón"] = {
357584,
},
["Rendir tributo"] = {
357585,
358607,
358617,
358618,
358620,
358621,
},
["Ojos de Elune"] = {
357586,
},
["Sentencia de Elune"] = {
357587,
357597,
},
["Carga de divinidad"] = {
357589,
357773,
359003,
},
["Armamento durmiente"] = {
357590,
357592,
357593,
357594,
},
["Desgarro escalofriante"] = {
357591,
},
["Color anterior"] = {
357599,
},
["Seleccionar e invocar"] = {
357600,
},
["Hilos del destino expuestos"] = {
357602,
357611,
357612,
357613,
357614,
357615,
357686,
358546,
},
["Posición de rompedor de asedio"] = {
357604,
357607,
},
["[DNT] Emeni Done Ping"] = {
357606,
},
["Daga de heridas necróticas"] = {
357609,
},
["Niebla de Las Fauces"] = {
357622,
},
["Summon Test Bot"] = {
357624,
357625,
},
["Corriente de escalofrío mortal"] = {
357631,
357638,
},
["Consejo de la Guerrera Nocturna"] = {
357632,
},
["[DNT] Hammering State"] = {
357637,
},
["Resguardo de almaescarcha"] = {
357641,
},
["Parámetros de luz: Cámaras de Adamantita"] = {
357642,
},
["Clon de Uther activo"] = {
357645,
},
["Clon de Uther desaparecido"] = {
357647,
},
["Clon de Jaina activo"] = {
357648,
},
["Clon de Jaina desaparecido"] = {
357649,
},
["Siguiente modelo"] = {
357654,
},
["Modelo anterior"] = {
357655,
},
["Lanzar fragmentos de cristal"] = {
357658,
357659,
},
["Maintain: Dragon 1 [DNT]"] = {
357660,
},
["Summon: Dragon 1 [DNT]"] = {
357661,
},
["Clon de Bolvar activo"] = {
357662,
},
["Clon de Bolvar desaparecido"] = {
357663,
},
["Carne cristalina"] = {
357664,
357665,
},
["Cañón de cristal"] = {
357667,
357668,
357669,
357670,
372260,
390428,
},
["Poderío avieso"] = {
357672,
357673,
},
["Sujetar champiñón"] = {
357676,
},
["Sword of Severing (Sound Only)"] = {
357680,
},
["Cólera de quiebravoluntades"] = {
357682,
357683,
357684,
357685,
},
["Mirada atroz"] = {
357687,
},
["[DNT] Ping Lightning"] = {
357690,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Executioner's Idle [DNT]"] = {
357694,
},
["Falling Boulder [DNT]"] = {
357695,
},
["Soulcage [DNT]"] = {
357696,
},
["[DNT] Spike Ball Death"] = {
357698,
359093,
359095,
365538,
},
["Channeling [DNT]"] = {
357699,
},
["[DNT] Spike Ball Precast Swirl"] = {
357702,
},
["Tormenta de sombras"] = {
357703,
357704,
357705,
},
["Penacho volcánico"] = {
357706,
},
["[DNT] Spike Ball Teleport"] = {
357709,
},
["Horrores en cascada"] = {
357711,
357712,
357714,
357715,
358861,
},
["[DNT] Devourers Swarm"] = {
357713,
},
["[DNT] Anima Explosion"] = {
357717,
},
["[DNT] Intermission Cleanup"] = {
357718,
1218291,
},
["Blasfemia"] = {
357728,
357729,
357730,
357731,
361989,
361990,
361991,
361999,
364239,
366933,
367680,
387161,
},
["Grito final"] = {
357735,
359494,
},
["[DNT] Heat Gain"] = {
357737,
},
["Maw Power (Start at 15)  [DNT]"] = {
357744,
},
["[DND] RRR Set My Color"] = {
357746,
},
["Escachatrenes del Minigrue"] = {
357752,
},
["Sigilo de los kyrianos"] = {
357753,
},
["[DNT] Al'dalil Exit with Bow"] = {
357756,
},
["Sigilo de los venthyr"] = {
357767,
},
["Speed Talents Quests Clear"] = {
357770,
},
["Sigilo de los necroseñores"] = {
357771,
359838,
},
["Sigilo de las sílfides nocturnas"] = {
357772,
359828,
361800,
361802,
},
["[DND] Customizer - summon consoles"] = {
357774,
},
["Espejo roto"] = {
357778,
},
["Invocando Portón de la muerte"] = {
357779,
358113,
},
["Chillido de grómit"] = {
357787,
},
["[DNT] Aldalil Arrives"] = {
357789,
},
["Speed Talent 1 Quest Flag"] = {
357790,
},
["Speed Talent 2 Quest Flag"] = {
357791,
},
["Speed Talent 3 Quest Flag"] = {
357792,
},
["Duration Talent Quest 1 Flag"] = {
357793,
},
["Duration Talent Quest 2 Flag"] = {
357794,
},
["Duration Talent Quest 3 Flag"] = {
357795,
},
["Duration Talent Quest Unlimited Flag"] = {
357796,
},
["Fuego desde las alturas"] = {
357797,
359020,
359027,
359031,
453030,
},
["[DNT] Bounce Check"] = {
357800,
357801,
357802,
357803,
357804,
357805,
357806,
357807,
357808,
357809,
357909,
},
["Hongo regenerativo"] = {
357814,
359164,
},
["Cuerno de cazador"] = {
357817,
357818,
},
["Dije de mártir"] = {
357820,
358855,
},
["Martirio"] = {
357821,
362422,
363893,
},
["Boss Spawn Battleroar - SOUND ONLY [DNT]"] = {
357822,
},
["Candente"] = {
357823,
},
["Martirizado"] = {
357824,
},
["Vial de desesperación"] = {
357825,
357826,
},
["Mazo de juicio"] = {
357829,
357830,
},
["Mazo de juicio: receso"] = {
357831,
},
["Palabras de pureza"] = {
357833,
357836,
},
["Vademécum de protocolo irrespetuoso"] = {
357834,
},
["Interrupción grosera"] = {
357835,
},
["Abrevadero portátil"] = {
357842,
},
["Recolectando sigilos"] = {
357846,
},
["Estabilizando alambique de diamante"] = {
357847,
},
["Sello de refuerzo"] = {
357848,
},
["Reforzando el coraje"] = {
357850,
},
["Añadir muerto"] = {
357851,
358114,
},
["Refuerzo mortal"] = {
357852,
},
["Alambique de diamante"] = {
357853,
357855,
},
["[DNT] I'ma Let You Finish But--"] = {
357854,
},
["Activar potenciación"] = {
357857,
357861,
357868,
357874,
358804,
},
["¡Despójame!"] = {
357858,
},
["Molten Inferno!!!!!!!!"] = {
357859,
},
["Púas del rey estigio"] = {
357863,
357865,
},
["Hacha de batalla enfurecida"] = {
357864,
357866,
357867,
},
["Torrente pudrealma"] = {
357872,
357880,
},
["Explosión de coro pudrealma"] = {
357873,
357875,
357877,
357878,
357879,
357881,
},
["Sigilos conseguidos"] = {
357884,
},
["Esfera de ánima condensada"] = {
357888,
357945,
357946,
},
["Pedestal de soberbia absoluta"] = {
357889,
357892,
357894,
359119,
},
["Air: Summon Toy [DNT]"] = {
357893,
},
["En presencia de la soberbia"] = {
357895,
},
["Baluarte desmoronado"] = {
357897,
357898,
},
["Captura del céfiro"] = {
357899,
},
["Botella de icor sanguino"] = {
357900,
357901,
},
["Fragmento de armadura adaptable"] = {
357902,
357972,
357973,
},
["Hat [dnt]"] = {
357904,
429583,
},
["Play RTC: Maw Escape Helya (DNT)"] = {
357906,
},
["[DNT] Password Remind"] = {
357910,
},
["Earth: Summon Toy [DNT]"] = {
357911,
},
["Vínculo terráneo"] = {
357912,
357916,
357924,
},
["[DNT] Test Effect 1"] = {
357913,
357917,
357918,
},
["Desenfreno estigio"] = {
357915,
},
["Grómit finolfato"] = {
357922,
357923,
357939,
357942,
357962,
357968,
357982,
357998,
359009,
359010,
359012,
},
["Rompealmas"] = {
357925,
357927,
357929,
357931,
358273,
},
["Frenesí rebotador"] = {
357926,
357933,
},
["Progreso de los archivistas"] = {
357930,
},
["Vinculado a la tierra"] = {
357934,
},
["Códice de los Archivistas"] = {
357935,
1213428,
},
["Hechizo de aparición"] = {
357937,
},
["Lluvia estigia"] = {
357944,
357950,
357951,
},
["Clon de Thrall activo"] = {
357947,
},
["Clon de Thrall desaparecido"] = {
357948,
},
["Dark Evocation Cosmetic"] = {
357954,
},
["Resguardo de Aterramagos"] = {
357955,
357956,
},
["Aterramagos"] = {
357957,
},
["Water: Summon Toy [DNT]"] = {
357958,
},
["Water: Summon Toy (Summon) [DNT]"] = {
357960,
},
["Chorro resbaladizo"] = {
357965,
357974,
},
["Cadenas mortificadoras"] = {
357967,
357975,
358601,
},
["Grito inquietante"] = {
357970,
},
["[DND] Test Vehicle - Summon Clone"] = {
357976,
},
["Surfista resbaladizo"] = {
357978,
357989,
357997,
},
["Tormento en masa"] = {
357979,
357988,
},
["Energía aglomerada"] = {
357981,
},
["Saquear esperanza"] = {
357991,
357995,
358038,
},
["Teleport to Odyn's Hall (DNT)"] = {
357999,
},
["[DNT] Cosmetic Smoke Pillar"] = {
358001,
},
["Sirviendo"] = {
358002,
1213673,
1213680,
1213683,
1247588,
1291417,
},
["Tormenta de almas desatada"] = {
358004,
358005,
358006,
358007,
},
["Fire: Summon Toy [DNT]"] = {
358010,
},
["Tormento vinculante"] = {
358014,
},
["Prisma de enfoque"] = {
358016,
358019,
358022,
358036,
358141,
358142,
358143,
358145,
358150,
358151,
358152,
358153,
358156,
358157,
358158,
358159,
358163,
358166,
358172,
358173,
358174,
358175,
358176,
358177,
},
["[DND] Summon - Vehicle - B Muscle Car"] = {
358021,
},
["[DND] Summon - Vehicle - C Bug Car"] = {
358025,
},
["[DND] Summon - Vehicle - D Tank Car"] = {
358027,
},
["[DND] Summon - Vehicle - E Hover Car"] = {
358028,
},
["Esencia de Las Fauces"] = {
358029,
358030,
358031,
358032,
358033,
},
["Sino impecable"] = {
358035,
358037,
},
["Coagular babillas"] = {
358039,
358040,
358043,
358044,
358045,
},
["Tormenta furiosa"] = {
358041,
358049,
},
["[DNT] Fe'tajid Interact"] = {
358046,
},
["Romperreliquias"] = {
358047,
358051,
358054,
},
["Moco cáustico"] = {
358048,
358050,
358052,
},
["Oleadas de dolor"] = {
358055,
358057,
358061,
},
["Bombardeo jurafauces"] = {
358063,
358065,
358066,
},
["Bombardeo Niebla Negra"] = {
358064,
358067,
},
["Invocar sigilo de las sílfides nocturnas"] = {
358071,
},
["Ventisca vinculada"] = {
358072,
},
["Persecución de despellejador"] = {
358073,
358074,
358076,
358078,
},
["Invocar sigilo de los necroseñores"] = {
358077,
},
["Invocar sigilo kyriano"] = {
358080,
},
["Presentando sigilos"] = {
358081,
},
["Grito de desolación"] = {
358082,
},
["Invocar sigilo venthyr"] = {
358083,
},
["Player Running Back to Try Again (DNT)"] = {
358087,
},
["Embate despellejador"] = {
358088,
},
["Escrito sobre pecados veniales"] = {
358092,
358309,
360416,
360423,
360431,
360433,
360446,
360556,
360558,
},
["Sinfonía de desgracia"] = {
358096,
358097,
},
["Descarga de desgracia"] = {
358098,
},
["[DNT] Bounty Escapes"] = {
358099,
},
["Sigilos conseguidos (fin de la canalización)"] = {
358100,
},
["Niebla Negra"] = {
358101,
358102,
358103,
358104,
},
["Té preferido de Theotar"] = {
358111,
},
["Disparo vorkai"] = {
358115,
},
["Bendición de Krrprripripkraak"] = {
358119,
358120,
358121,
},
["Forja de progenitor"] = {
358128,
358132,
358133,
359692,
359693,
362388,
362389,
364125,
365287,
},
["[DNT] Cage up"] = {
358129,
},
["Surfing [DNT]"] = {
358137,
},
["Surfing: Tuskarr [DNT]"] = {
358138,
},
["Soltar prisma de enfoque"] = {
358139,
},
["Tal-Galan and Ve'nari RP Heard"] = {
358146,
},
["Surf"] = {
358147,
358246,
},
["RP Chat Bubble on Tal-Galan"] = {
358148,
},
["Interact (Summon Surfboard) [DNT]"] = {
358149,
},
["Invocar a la acusadora"] = {
358160,
},
["Kael'thas and Accuser RP Heard"] = {
358161,
},
["RP Chat Bubble on Kael'thas"] = {
358162,
},
["Teleport to Danica After Fight (DNT)"] = {
358169,
},
["Icenado"] = {
358179,
358180,
},
["Hojas de alma en pena"] = {
358181,
358182,
358183,
},
["Armas de alma en pena"] = {
358184,
358185,
},
["[DNT] Missile Visuals to Guardians"] = {
358186,
358187,
},
["Fantasmagoría persistente"] = {
358193,
358194,
358195,
},
["Guadaña ardiente"] = {
358196,
},
["Guadaña abrasadora"] = {
358197,
},
["Calor negro"] = {
358198,
358199,
},
["[DNT] Vent Precast Visual"] = {
358200,
},
["[DNT] Vents Controller Aura"] = {
358201,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Maestro de los fuelles"] = {
358203,
},
["Llamas del fuelle"] = {
358204,
},
["Tajo incinerador"] = {
358205,
},
["Arma de Las Fauces"] = {
358206,
358207,
358217,
358218,
358221,
358222,
},
["Alabarda de Las Fauces"] = {
358208,
358209,
358210,
},
["Hoja de Las Fauces"] = {
358211,
358212,
358223,
},
["[DNT] Auto-Attack Replacement"] = {
358213,
},
["Himno del fin"] = {
358215,
358216,
},
["[DNT] Blue Smoke"] = {
358233,
426453,
},
["[DNT] Smoke"] = {
358237,
},
["Invocar estigia ardiente"] = {
358240,
},
["Tabla de surf radical"] = {
358244,
},
["Grifo de núcleo de Firim"] = {
358248,
358275,
359562,
359681,
359682,
359683,
360523,
360534,
360540,
360559,
360563,
363366,
363375,
363381,
363389,
363391,
363395,
363397,
363401,
365584,
366760,
366764,
},
["Interact (Summon Restless Wave) [DNT]"] = {
358249,
},
["Cazaestelas Arvillo"] = {
358251,
},
["Adamant Vaults Bonus Toast"] = {
358253,
},
["Dentellada de baba"] = {
358254,
},
["Uso de ataque de puño de una mano desactivado"] = {
358257,
},
["Recuperar el equilibrio"] = {
358263,
},
["Ajustar punto de apoyo"] = {
358266,
},
["Neomota cargada"] = {
358276,
},
["Susurros de la siempreviva"] = {
358277,
},
["Olas inquietas"] = {
358280,
},
["See Reward [DNT]"] = {
358282,
},
["Reward Received [DNT]"] = {
358283,
},
["Añadir afijo de piedra angular: Atormentada"] = {
358284,
},
["Despawn Summons"] = {
358286,
},
["[DNT] Sound Success"] = {
358287,
358288,
358289,
358290,
358291,
420233,
420391,
},
["[DNT] Sound Fail"] = {
358292,
358293,
358294,
358295,
358296,
},
["Eyección de esencia"] = {
358297,
358300,
358303,
358310,
},
["Agotamiento de energía"] = {
358301,
},
["Ping Ve'nari To Move (DNT)"] = {
358304,
},
["Detonación entrópica"] = {
358307,
},
["¡A subir el ritmo!"] = {
358311,
359019,
},
["Caminamuerte de espíritu retorcido"] = {
358319,
},
["Poder \"prestado\""] = {
358320,
},
["Cadenas apresadoras"] = {
358323,
358330,
358331,
358332,
365857,
365897,
},
["Play IGC Scene [DNT]"] = {
358324,
},
["Vórtice de sufrimiento"] = {
358333,
358336,
358337,
},
["Left Arena of Glory (DNT)"] = {
358335,
},
["Wall (DNT)"] = {
358338,
},
["Cosmetic - ReadySpellDirected Breakable (Water)"] = {
358340,
},
["[DNT] Capture Visual Drab Gromit"] = {
358341,
},
["Púas brutales"] = {
358342,
358352,
358360,
358365,
},
["Grito alborotador"] = {
358344,
384365,
384367,
431896,
431897,
452418,
},
["[DNT] Strength to Weakness Abandon"] = {
358346,
},
["Embate sobrecogedor"] = {
358348,
},
["[DNT] Conversation"] = {
358350,
358351,
365114,
365115,
365116,
365118,
365164,
365197,
365415,
368933,
368934,
368988,
406224,
406228,
406679,
406748,
406749,
406750,
407328,
407861,
407863,
416280,
417849,
421610,
421611,
421735,
422537,
429366,
429368,
434390,
455964,
455998,
456008,
456013,
456018,
456483,
456582,
456583,
456734,
457885,
459288,
462396,
462397,
463546,
472608,
472609,
472610,
472611,
472942,
473835,
473879,
473888,
473894,
473905,
1216510,
1226878,
1226985,
1227188,
1227774,
1231789,
1238157,
1239381,
1239463,
1239473,
1239474,
1240096,
1241605,
1241681,
1241726,
1241802,
1241803,
1242809,
1243280,
1243283,
1243284,
1247634,
1247646,
1247694,
1248476,
1250883,
1259917,
1260234,
1260246,
1261582,
1261701,
1261848,
1262091,
1262296,
1262347,
1263024,
1264519,
1270912,
1276208,
1280885,
1282092,
1286095,
1286152,
1286195,
1286220,
1286227,
1286374,
1286392,
1286409,
1286546,
1286587,
1286660,
1287007,
1287037,
1292409,
1292410,
1292411,
},
["Efigie de tormento"] = {
358353,
358357,
358358,
358359,
358361,
},
["Falla comemundos"] = {
358363,
358374,
358375,
358996,
},
["Orbe comemundos"] = {
358370,
},
["Azote giratorio"] = {
358372,
358373,
358615,
358649,
},
["[DNT] Heirmir Teleport"] = {
358377,
},
["Cancel Aura - Movie"] = {
358378,
},
["channel beam visual [dnt]"] = {
358381,
},
["Ability Callout Enter Phase Start 01"] = {
358383,
},
["Summon Death Gate - Sound Only"] = {
358387,
},
["Ability Callout Enter Phase Start 02"] = {
358389,
},
["Ability Callout Enter Phase Start 03"] = {
358391,
},
["Ability Callout Phase End 01"] = {
358392,
},
["Ability Callout Phase End 02"] = {
358393,
},
["Ability Callout Phase End 03"] = {
358394,
},
["Pezuñas aplastantes"] = {
358396,
},
["Despawn Swagsnout Gromit (DNT)"] = {
358397,
},
["Visión extraña"] = {
358399,
},
["Ability Callout Phylactery Destroyed 01"] = {
358400,
},
["[DNT]Imposter Clean Up"] = {
358401,
},
["Fishing (Cosmetic)"] = {
358402,
},
["Prueba de la duda"] = {
358404,
},
["Ability Callout Phylactery Destroyed 02"] = {
358405,
},
["Ability Callout Dark Evocation 01"] = {
358406,
358513,
},
["Ability Callout Dark Evocation 02"] = {
358407,
358559,
},
["Ability Callout Demolish 01"] = {
358408,
},
["Ability Callout Demolish 02"] = {
358409,
},
["Channel: Lava (CustomSpell03) [DNT]"] = {
358413,
},
["Powerup: Summon Lava Orb [DNT]"] = {
358414,
},
["Powerup: Drop Lava Orb [DNT]"] = {
358415,
},
["Slowing Field"] = {
358416,
},
["Channel: Lava Orb (Can Move) [DNT]"] = {
358417,
378432,
},
["Channel: Lava to Target (Orb) [DNT]"] = {
358418,
},
["Channel: Lava Orb (From Ground) [DNT]"] = {
358419,
},
["Ability Callout Frost Blast 01"] = {
358420,
},
["Ability Callout Frost Blast 02"] = {
358421,
},
["Channel: Sleep Zzz (With Aggro Change) - Head"] = {
358422,
},
["Tempestad de Clamallamas"] = {
358424,
},
["Tempestad de llamas"] = {
358425,
358426,
358427,
},
["Cantar"] = {
358428,
358429,
},
["Refrescado"] = {
358430,
},
["Bebiendo agua mística"] = {
358432,
},
["Cuchillos de la muerte"] = {
358433,
358434,
358463,
358499,
358516,
},
["Escudo de almas coaguladas"] = {
358436,
},
["Iluminado"] = {
358441,
469416,
469421,
1236652,
1273512,
},
["Aliento forjado con almas"] = {
358444,
},
["Llama forjada con almas"] = {
358445,
},
["Jinetes caídos"] = {
358446,
359018,
},
["Tormenta de ascuas forjada con almas"] = {
358448,
358451,
358453,
358454,
358455,
},
["Jinete caído"] = {
358456,
358467,
},
["Ability Callout Glacial Wrath 01"] = {
358457,
},
["Ability Callout Glacial Wrath 02"] = {
358458,
},
["Codicia destructiva"] = {
358462,
359014,
},
["9.1 - Torghast Raid - Encounter - Tarragrue - SOUND ONLY [DNT]"] = {
358469,
},
["9.1 - Torghast Raid - Encounter - Eye - SOUND ONLY [DNT]"] = {
358470,
},
["9.1 - Torghast Raid - Encounter - The Nine - SOUND ONLY [DNT]"] = {
358471,
},
["9.1 - Torghast Raid - Encounter - Garrosh Dormazain - SOUND ONLY [DNT]"] = {
358472,
},
["9.1 - Torghast Raid - Encounter - Fatescribe - SOUND ONLY [DNT]"] = {
358473,
},
["9.1 - Torghast Raid - Encounter - Ner'zhul - SOUND ONLY [DNT]"] = {
358474,
},
["9.1 - Torghast Raid - Encounter - Painsmith - SOUND ONLY [DNT]"] = {
358476,
},
["9.1 - Torghast Raid - Encounter - Kel'Thuzad - SOUND ONLY [DNT]"] = {
358478,
},
["Lamento discordante"] = {
358481,
},
["Oleada espantosa"] = {
358483,
},
["9.1 - Torghast Raid - RP - SOUND ONLY [DNT]"] = {
358487,
},
["9.1 - Torghast Raid - Trash - SOUND ONLY [DNT]"] = {
358489,
},
["9.1 - Torghast Raid - MiniBoss - SOUND ONLY [DNT]"] = {
358490,
},
["9.1 - Torghast Tower - MiniBoss - SOUND ONLY [DNT]"] = {
358491,
},
["9.1 - Torghast Tower - RP - SOUND ONLY [DNT]"] = {
358492,
},
["9.1 - Torghast Tower - Trash - SOUND ONLY [DNT]"] = {
358493,
359213,
},
["Atraer a la jaula"] = {
358494,
},
["Hostilizar"] = {
358497,
358504,
},
["Extraer fragmento"] = {
358498,
},
["[DNT] The Fatescribe Revealed RTC"] = {
358500,
},
["Ability Callout Howling Blizzard 01"] = {
358502,
},
["Ability Callout Howling Blizzard 02"] = {
358503,
},
["Agarre putrefacto"] = {
358506,
},
["Ability Callout Oblivion's Echo 01"] = {
358507,
},
["Ability Callout Oblivion's Echo 02"] = {
358508,
},
["[DNT] Summon Taxi"] = {
358509,
358639,
446629,
},
["Vórtice de la Muerte"] = {
358510,
},
["[DNT] Cooldown Aura"] = {
358511,
},
["[DNT] Create Greater Phial"] = {
358512,
},
["Ability Callout Onslaught of the Damned 01"] = {
358514,
},
["Ability Callout Onslaught of the Damned 02"] = {
358515,
},
["Luz explosiva"] = {
358529,
358531,
358533,
358535,
358536,
358537,
},
["Lanzas valerosas"] = {
358530,
358799,
},
["Disfraz aceptable"] = {
358541,
358626,
},
["Jaina Conversation Post-RTC"] = {
358542,
},
["Aumento de obtención de reliquias"] = {
358545,
361848,
361850,
},
["Kill Credit: Compass Examined"] = {
358547,
},
["Elevador"] = {
358551,
},
["[DNT] Summon Pari"] = {
358554,
},
["Mi Obet"] = {
358555,
364807,
364809,
364810,
364813,
364817,
},
["[DNT] Dock Introductions"] = {
358557,
},
["Aliento de compañero dragón"] = {
358561,
},
["Tutela severa"] = {
358562,
358564,
358565,
358566,
358567,
358568,
358569,
358570,
358571,
358572,
359181,
359182,
359183,
359184,
359185,
},
["Escaneo de seguridad"] = {
358563,
358599,
},
["Explosión funesta"] = {
358573,
},
["Doble engañoso"] = {
358576,
358577,
358578,
358581,
},
["Hostigamiento atroz"] = {
358579,
},
["Avance jurafauces"] = {
358580,
358582,
},
["Tempestad del Desentrañador"] = {
358583,
358584,
358585,
},
["Bomba de esencia"] = {
358587,
1236792,
1236803,
},
["Inmisericorde"] = {
358588,
358589,
358592,
358596,
358602,
358805,
},
["[DNT] Dominated"] = {
358591,
},
["Hoja deslumbrante"] = {
358593,
358594,
358595,
420002,
420003,
420004,
},
["[DNT] Kleia Title Change"] = {
358597,
},
["Nova de dolor"] = {
358598,
},
["Descargar ánima"] = {
358603,
358604,
358606,
},
["Reset Ritual on Quest Abandon [DNT]"] = {
358605,
},
["Drew Test"] = {
358608,
},
["Gritos resonantes"] = {
358612,
358614,
},
["Embate desecado"] = {
358628,
},
["Marcas de la guía de mazmorras"] = {
358629,
},
["Carga erosiva"] = {
358636,
},
["Repique del trueno"] = {
358637,
358638,
},
["Brebaje de levitación"] = {
358643,
},
["Proyectiles ardientes"] = {
358645,
},
["Sin existencias"] = {
358647,
358650,
},
["[DNT] Nadjia Clone Ping"] = {
358651,
},
["Torturador derrotado"] = {
358652,
},
["[TEMP] Flight"] = {
358658,
},
["[DNT] Placeholder"] = {
358659,
358660,
358661,
358662,
},
["Completar misión de torturadores derrotados"] = {
358664,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["[DNT] Generic Spell"] = {
358676,
358677,
358678,
359460,
359461,
359485,
359735,
359736,
367539,
367540,
367541,
367542,
367543,
367544,
367545,
367546,
367547,
367548,
1288183,
1288898,
},
["[DNT] Necklace Swap"] = {
358680,
},
["Confirm [DNT]"] = {
358681,
},
["Jaithys, Hoja de la Prisión"] = {
358682,
},
["Penitencia del Rey Caído"] = {
358683,
},
["Lumbre del alma"] = {
358689,
359315,
},
["Oscuridad del alma"] = {
358690,
358692,
},
["Ira del alma"] = {
358691,
358693,
},
["Valerse de las Sombras"] = {
358695,
358697,
358698,
359253,
359262,
359264,
359266,
},
["Destino mortal"] = {
358699,
},
["Inscripción rúnica"] = {
358700,
358701,
358702,
},
["Autorréplica"] = {
358714,
},
["Mordedura presta"] = {
358725,
358730,
},
["Colmillo súbito"] = {
358726,
},
["[DNT] De-level Keystone"] = {
358754,
360058,
418452,
},
["Channel: Earth Orb (From Ground) [DNT]"] = {
358757,
},
["Destino destrozado"] = {
358758,
388116,
},
["Torbellino enfurecido"] = {
358762,
358763,
},
["Hambre rabiosa"] = {
358764,
358765,
},
["Bastón de aturdimiento"] = {
358766,
},
["Formar sombra"] = {
358767,
},
["[DNT] VO Area Trigger"] = {
358768,
},
["Alarido negro"] = {
358769,
},
["Dolor horroroso"] = {
358770,
},
["Ataduras de miseria"] = {
358773,
358774,
358775,
358776,
358777,
},
["[DNT] Target Check"] = {
358778,
358779,
358781,
358880,
358881,
451806,
},
["Atadura de miseria"] = {
358780,
358782,
},
["Spear of Bastion Visual"] = {
358785,
358789,
},
["Ping Critter"] = {
358786,
358787,
},
["[DNT] Set Keystone Map: The Necrotic Wake"] = {
358790,
},
["Check for Players - 60 Yards"] = {
358792,
},
["Xira la Furtiva"] = {
358796,
358797,
358798,
},
["[DNT] Set Keystone Map: Plaguefall"] = {
358808,
},
["[DNT] Set Keystone Map: Mists of Tirna Scithe"] = {
358809,
},
["[DNT] Set Keystone Map: Halls of Atonement"] = {
358810,
},
["[DNT] Set Keystone Map: Spires of Ascension"] = {
358811,
},
["[DNT] Set Keystone Map: Theater of Pain"] = {
358812,
},
["[DNT] Set Keystone Map: De Other Side"] = {
358813,
},
["[DNT] Set Keystone Map: Sanguine Depths"] = {
358814,
},
["[DNT] Create Rack Area Trigger"] = {
358818,
},
["Marca de misiones"] = {
358819,
394351,
},
["[DNT] Wave Tracking Aura"] = {
358821,
358822,
},
["Comprobar jugadores - 60 m"] = {
358824,
},
["Cosmetic - Hearts Zzz"] = {
358826,
},
["[DNT] Cooldown Reset and Energy Clear"] = {
358832,
},
["[DNT] Eye Death"] = {
358838,
},
["[DNT] Vision"] = {
358840,
},
["[DNT] Ping Heart"] = {
358846,
},
["[DNT] Anvil Visual Stuff"] = {
358849,
359363,
},
["Seguidor: Ben Howell"] = {
358850,
},
["Mirador del Ojo"] = {
358866,
},
["Vinagreto"] = {
358882,
},
["Osvaldo"] = {
358883,
},
["Sasafrás"] = {
358884,
},
["Goblin"] = {
358885,
},
["Crep"] = {
358887,
},
["Tortita"] = {
358888,
},
["Panacea imperfecta"] = {
358889,
358890,
358891,
},
["[DNT] Despawn Units"] = {
358893,
},
["Vial de sangre de Nurgash"] = {
358901,
},
["[DNT] Generic Door Collision Safety"] = {
358902,
},
["Historia de Maldraxxus"] = {
358903,
},
["Diario personal de Denathrius"] = {
358904,
},
["Rollo de seda"] = {
358905,
},
["Rollo de hilargénteo kyriano"] = {
358906,
},
["Plato de purianas maduras"] = {
358907,
},
["Pastel especial de Kleia"] = {
358908,
},
["Calavera demoníaca"] = {
358909,
},
["Huesos de Mortanis"] = {
358910,
},
["Trozo de jade"] = {
358911,
},
["Ojo de Valinor"] = {
358912,
},
["Flauta vulpera"] = {
358913,
},
["Arpa de Marasmius"] = {
358914,
},
["Especias aromáticas"] = {
358915,
},
["Especia especial de Myza"] = {
358916,
},
["Espada equilibrada"] = {
358917,
},
["Réplica perfecta de Remornia"] = {
358918,
},
["Portón de la muerte en estabilización"] = {
358921,
},
["[DNT] Hammer"] = {
358923,
359060,
359061,
1314195,
},
["[DNT] Encounter Success Sound/Music"] = {
358924,
},
["[DNT] Encounter Fail Sound/Music"] = {
358925,
},
["Vigilancia de guardia Nocheterna"] = {
358927,
},
["Dismiss [DNT]"] = {
358931,
358933,
},
["JZB Test - AT - Level 01"] = {
358932,
},
["[DNT] Scene 11 - Conversation"] = {
358942,
},
["Realign Fate"] = {
358944,
},
["JZB Test - AT - Re-direct"] = {
358946,
},
["Polvo eres y polvo serás"] = {
358948,
},
["JZB Test - AT - Level 02"] = {
358949,
},
["JZB Test - AT - Level 03"] = {
358950,
},
["Chaos Bane Visual Low"] = {
358952,
},
["Chaos Bane Visual High"] = {
358953,
},
["Revitalización"] = {
358954,
368910,
397363,
},
["JZB Test - AT - Self Damage"] = {
358955,
},
["JZB Test - AT - Self Damage Trigger"] = {
358956,
},
["Hide [DNT]"] = {
358957,
363702,
395374,
},
["Tendón de fuego fatuo psiquis"] = {
358958,
},
["Remera etérea"] = {
358959,
},
["Tortura eterna"] = {
358963,
},
["Oleada de terror"] = {
358971,
358972,
358973,
358994,
358995,
},
["Viento oscuro"] = {
358980,
},
["Alarido retorcido"] = {
358983,
},
["[DNT] OOC Visual"] = {
358984,
},
["[DPT] Comprobar Esfumarse"] = {
358987,
},
["JZB Test - AT - Level 04"] = {
359000,
},
["JZB Test - AT - Level 05"] = {
359001,
},
["Inicio de disolver forjado por la Luz"] = {
359006,
},
["JZB Test - AT - Player Damage"] = {
359008,
},
["Hipogrifo de Val'sharah"] = {
359013,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["[DNT] Raid Warning"] = {
359021,
359022,
359023,
359024,
},
["Cosmético de escudo de energía de los Especuladores"] = {
359026,
},
["Salto de compañero dragón"] = {
359029,
},
["Motivador de Firim"] = {
359037,
359047,
359055,
359088,
359089,
363057,
363064,
363069,
},
["Play Music (DNT)"] = {
359038,
369013,
373278,
388457,
407783,
413384,
413389,
413390,
425238,
464260,
},
["Ráfaga terrestre"] = {
359041,
460449,
1242556,
1242587,
1242588,
},
["JZB Test - Area Trigger Ricochet Object"] = {
359043,
},
["Automa motivado"] = {
359044,
363085,
},
["Kill Credit - POI (+ Conversation) [DNT]"] = {
359048,
},
["Q01 Conversation"] = {
359049,
375714,
},
["JZB Test - Area Trigger Ricochet - Visual Hit"] = {
359050,
},
["Test Aura - Purple Flame"] = {
359052,
},
["Test Aura - Purple Flame (No Icon)"] = {
359054,
},
["Cancelar misiles"] = {
359059,
},
["[DNT] Teleport Down"] = {
359063,
},
["[DNT] Teleport Up"] = {
359064,
366349,
400306,
},
["Legion Timewalking Marker"] = {
359069,
363386,
},
["Oleada de eternidad"] = {
359073,
359077,
359090,
382411,
387839,
431191,
431192,
431238,
431251,
},
["Carcasa de Automa controlada"] = {
359074,
359075,
359737,
359738,
359739,
359740,
},
["Smoke Bomb [DNT]"] = {
359080,
},
["Signo de la Legión"] = {
359082,
},
["[DND] RRR Set My Name - Car A"] = {
359083,
},
["[DND] RRR Set My Name - Car B"] = {
359084,
},
["[DND] RRR Set My Name - Car C"] = {
359085,
},
["[DND] RRR Set My Name - Car D"] = {
359086,
},
["[DND] RRR Set My Name - Car E"] = {
359087,
},
["[PH] Worm Boss Phase"] = {
359094,
},
["Carga caída"] = {
359096,
},
["[DNT] Credit: Nu-arak"] = {
359097,
},
["Hechizo de aparición cosmético"] = {
359107,
},
["[DNT] Activate GCD"] = {
359115,
391221,
},
["Aura de llevar cajón de los Especuladores"] = {
359120,
},
["[DNT] Kill Credit to Player Only"] = {
359121,
359814,
360359,
440036,
443567,
443797,
443798,
},
["Al'firim"] = {
359125,
},
["Saezurah"] = {
359126,
},
["[DNT] Ping: Automa Console"] = {
359127,
},
["[DNT] Ping: Pari Defended"] = {
359130,
},
["[DNT] Credit: Main Console"] = {
359131,
},
["Kill Credit: Q5 Visit [DNT]"] = {
359133,
},
["Open Window: Black Dragon - Assault Tent [DNT]"] = {
359136,
},
["Contribute: Writ of Construction (1) [DNT]"] = {
359137,
},
["Criptas Cósmicas 1"] = {
359139,
},
["Criptas Cósmicas"] = {
359140,
359141,
359268,
},
["Need: Resource 1 [DNT]"] = {
359142,
},
["Criptas Cósmicas 2"] = {
359143,
},
["Ping Add"] = {
359145,
},
["[DNT] Credit: Pari Defended"] = {
359146,
},
["Fase del bestiario"] = {
359148,
},
["Sin autorización"] = {
359149,
},
["[PH] Test: Summon"] = {
359153,
359157,
359161,
359162,
359200,
},
["Fuga de almas"] = {
359154,
},
["Choice: Black Dragon - Assault Forge [DNT]"] = {
359155,
},
["Choice: Black Dragon - Assault Barricade [DNT]"] = {
359160,
},
["Paso de gesta de Chutelandia"] = {
359163,
},
["Objective: Ritual [DNT]"] = {
359165,
},
["Escudo de rompedor de asedio"] = {
359166,
},
["Oleada salvaje"] = {
359179,
},
["Summon: Baron Flaka [DNT]"] = {
359186,
},
["Contribute: Tempered Djaradin Steel (5) [DNT]"] = {
359207,
},
["[DNT] Friendly Shader + Threat Increase"] = {
359209,
},
["Nube de progenio"] = {
359212,
},
["Asalto a la Fortaleza de Ruinadragón"] = {
359214,
},
["Franjas de tormento"] = {
359215,
},
["Asedio de lava"] = {
359216,
359217,
},
["Granadas obsidiana"] = {
359218,
},
["Herrero de asedio Thrasix"] = {
359219,
},
["Explosivo obsidiana"] = {
359220,
359221,
},
["Bolstering Visual [DNT]"] = {
359223,
359224,
},
["Open Window: Explorer- Climbing Gear (Dirt) [DNT]"] = {
359225,
},
["Looted Chest [DNT]"] = {
359227,
367344,
},
["Vombata sosegado"] = {
359229,
},
["Huelecristales curioso"] = {
359230,
365064,
},
["Vombata oscurecido"] = {
359231,
365065,
},
["Vombata adornado"] = {
359232,
365068,
},
["Rey del magma Darjonic"] = {
359234,
},
["Forma de recolección"] = {
359235,
360859,
362610,
368835,
},
["Forma de traslado"] = {
359236,
361557,
368950,
},
["Open Window: Blue Dragon - Teleport [DNT]"] = {
359239,
},
["Prisma de construcción"] = {
359240,
},
["Haz de receptáculo"] = {
359245,
359254,
},
["Red de teletransportes de los oteadores"] = {
359246,
},
["Cancelar revelado"] = {
359255,
359256,
},
["[DNT] Proto Avian Periodic Bird Call - Sound Only"] = {
359259,
},
["Desintegración enfocada"] = {
359265,
359269,
359270,
1282110,
},
["Criptas Cósmicas 4"] = {
359267,
},
["[DNT] Generic - Wind Channel Omni"] = {
359272,
},
["[DNT] Generic - Wind Missile with Precast"] = {
359273,
},
["[DNT] Generic - Wind Missile with Precast, Drunken"] = {
359274,
},
["Protovenado ungido"] = {
359276,
},
["Corcel de Zereth hendido"] = {
359277,
365042,
},
["Corremuerte"] = {
359278,
365045,
},
["Mota de génesis"] = {
359281,
},
["[DNT] Kill Credit: Scryer"] = {
359283,
},
["Mochila de Navarro"] = {
359307,
},
["Manifestar celosía de protoforma"] = {
359314,
},
["Wen Lo, Orilla del Río"] = {
359317,
},
["Tomo de hechizos de altos vuelos"] = {
359318,
},
["Central Circle Area Trigger Test"] = {
359331,
},
["Pillar Hole Area Trigger Test"] = {
359332,
},
["Tetera vacía de sopa de piedras"] = {
359333,
359340,
364567,
364608,
},
["Descarga de reformación"] = {
359334,
367549,
},
["Agenda de construcción: Caldero de sopa de piedras"] = {
359335,
},
["Preparar tetera de sopa de piedras"] = {
359336,
},
["Estrella de deconstrucción"] = {
359337,
},
["Deconstrucción"] = {
359338,
360246,
},
["Contribute Ingredients - Stone Soup (DNT)"] = {
359342,
359924,
359925,
359927,
},
["[DND] Dance Crew A - Represent!"] = {
359344,
},
["[DND] Dance Crowd Cheer"] = {
359345,
},
["Necroseñores - Reiniciar TODO el historial de la curia"] = {
359346,
359823,
},
["Venthyr - Reiniciar TODO el historial de la curia"] = {
359347,
359821,
},
["[DNT] Kodah Conversation"] = {
359351,
},
["[DND] Dance Crew B - Represent!"] = {
359352,
},
["[DND] Dance Crew C - Represent!"] = {
359353,
},
["[DNT] Sound Test - LotP Spell Attachment"] = {
359358,
},
["Explosión del techo"] = {
359360,
},
["Vespoide alabronce"] = {
359364,
365047,
},
["Credit - Animaflow Used  [DNT]"] = {
359365,
},
["Zumbiditos"] = {
359366,
365048,
},
["Malvolador forjado"] = {
359367,
365049,
},
["[DNT] Send Big Jellyfish Rise Event"] = {
359370,
},
["[DNT] Progenitor Hologram"] = {
359371,
360293,
},
["Accipítrido adaptado de Las Fauces"] = {
359372,
365051,
},
["Accipítrido planeador"] = {
359373,
365052,
},
["Resguardo de negación"] = {
359374,
359375,
359414,
},
["Helícido de bronce"] = {
359376,
365073,
},
["Prototipo de vainarrauda fallido"] = {
359377,
365074,
},
["Helícido escarlata"] = {
359378,
365076,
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
["[DNT] CastReagentSpell"] = {
359382,
},
["Barrera jurafauces"] = {
359386,
},
["[DND] Kill Credit: Easy Pass"] = {
359388,
},
["[DND] Kill Credit: Easy Victory"] = {
359389,
},
["[DND] Kill Credit: Medium Pass"] = {
359390,
},
["[DND] Kill Credit: Medium Victory"] = {
359391,
},
["[DND] Kill Credit: Hard Pass"] = {
359392,
},
["[DND] Kill Credit: Hard Victory"] = {
359393,
},
["[DND] Kill Credit: Fail"] = {
359394,
},
["Reptador de génesis"] = {
359401,
365055,
},
["Trepador tarácnido"] = {
359402,
365056,
},
["Arácnido inefable"] = {
359403,
365057,
},
["Caminamuerte distorsionado por los residuos"] = {
359407,
},
["Beso divino de Ohn'ahra"] = {
359408,
395644,
},
["Nutrión de comerciante de Iskaara"] = {
359409,
},
["Zona de negación"] = {
359410,
},
["[DNT] Summon Ambusher"] = {
359411,
396863,
397619,
405873,
1255841,
1256128,
1256220,
1267174,
},
["Bufónido de placas de oro"] = {
359413,
365058,
},
["Pelagos"] = {
359416,
359417,
365838,
365839,
},
["Aura to check for grouped interact(DNT)"] = {
359418,
},
["[DND] Automa Core"] = {
359419,
},
["Trampa de contención"] = {
359426,
359446,
359447,
359451,
359452,
359717,
360395,
360396,
360615,
365811,
368774,
1218997,
1218998,
1219003,
1219029,
1219031,
},
["Núcleo de Automa"] = {
359427,
359982,
359983,
},
["[DNT] Test Sound Progenitor Bolt"] = {
359428,
},
["[DNT] Ping Clones 2"] = {
359443,
},
["TEST [DNT]"] = {
359444,
},
["credit [DNT]"] = {
359448,
359449,
},
["Vezzeran Teleport [DNT]"] = {
359450,
},
["Datos de investigación recogidos"] = {
359456,
},
["[DNT] Sorceress MC Immunity"] = {
359457,
},
["Alcance de fase"] = {
359459,
},
["Recopilando datos"] = {
359462,
},
["Máquina de bailar"] = {
359464,
359466,
359468,
359469,
},
["Dispersión emergente"] = {
359474,
},
["Play IGC: Anduin"] = {
359476,
359477,
367159,
},
["[DNT] Play Conversation"] = {
359479,
359785,
361129,
361325,
361861,
363802,
363930,
363931,
364054,
364055,
364057,
364067,
364071,
364081,
365077,
365078,
365280,
367957,
367958,
368006,
368705,
368711,
368753,
368827,
368886,
369122,
371661,
373695,
373696,
373718,
373848,
373849,
374072,
374434,
374838,
374970,
377627,
383322,
383449,
383456,
384107,
386234,
389109,
389110,
394380,
414329,
418406,
421347,
429209,
429210,
429212,
429213,
429218,
434535,
435540,
435541,
440700,
440897,
441905,
470570,
470704,
470773,
1239341,
1247300,
1247369,
1249264,
1250237,
1262046,
1279017,
1279055,
1279388,
1279389,
1279390,
1281315,
1287158,
1288556,
1288827,
1320857,
},
["Núcleo de dominación"] = {
359480,
359481,
359483,
359484,
361110,
},
["[DNT] Generic Primus Image Shader"] = {
359482,
},
["Protocierre de fuga"] = {
359488,
366046,
366108,
},
["Moler primera flor en masa"] = {
359490,
},
["Prospección de progenio en masa"] = {
359492,
},
["Vínculo estigio"] = {
359493,
},
["[DNT] Test Sound Progenitor Nova"] = {
359497,
},
["[DNT] Test Sound Progenitor Big Cone"] = {
359498,
},
["[DNT] Test Sound Progenitor Big Bolt"] = {
359499,
},
["[DNT] Wave Event Cover"] = {
359501,
},
["[DNT] Ping Actors"] = {
359504,
359628,
412749,
},
["[DNT] Broker Flare Area Trigger"] = {
359506,
},
["Visibilizador"] = {
359507,
},
["[DNT] Ping Taelia"] = {
359508,
},
["Anima Cell Spawn Cover [DNT]"] = {
359509,
},
["[DNT] Fight Me"] = {
359516,
},
["[DNT] Ping Darion"] = {
359519,
361406,
361408,
},
["Interferencia de estática"] = {
359525,
},
["[DNT] Accept Quest Conversation"] = {
359529,
},
["18.º aniversario de WoW"] = {
359530,
},
["Agravado"] = {
359532,
359533,
},
["Catalizador de creación 1"] = {
359535,
},
["Catalizador de creación 2"] = {
359536,
},
["Embate disuasorio"] = {
359538,
},
["[DNT-TEST] Leg Day"] = {
359540,
},
["[DNT-TEST] Temporary Death Screen Effect"] = {
359541,
},
["[DNT-TEST] Time To Save Friends!"] = {
359542,
},
["Memorizando"] = {
359543,
367488,
},
["Baluarte imbuido"] = {
359544,
359547,
359567,
},
["Corcel de Zereth carcinizado"] = {
359545,
},
["[DNT] Shard Base FX"] = {
359552,
},
["[DNT] Shard of Domination 01"] = {
359553,
},
["[DNT] Shard of Domination 02"] = {
359554,
},
["[DNT] Shard of Domination 03"] = {
359555,
},
["[DNT] Shard of Domination 04"] = {
359556,
},
["[DNT] Shard of Domination Main"] = {
359557,
},
["Cebo de placodermo ancestral"] = {
359558,
},
["Invocar arquetipo del enfoque"] = {
359559,
},
["[DNT] First Fragment"] = {
359563,
359564,
359583,
},
["Confirmation Check [DNT]"] = {
359566,
},
["[DNT] Second Fragment"] = {
359568,
359569,
359586,
},
["[DNT] Third Fragment"] = {
359570,
359572,
359588,
},
["Mapa de exploración: Elección de Torghast completada"] = {
359574,
},
["[DNT] Cancel All Fragments"] = {
359576,
},
["[DNT] Cancel First Fragment"] = {
359577,
},
["[DNT] Cancel Second Fragment"] = {
359578,
},
["[DNT] Cancel Third Fragment"] = {
359579,
},
["Salto de Las Fauces a Torghast"] = {
359581,
359582,
},
["JDP - Test - Enchants"] = {
359584,
},
["Introduciendo"] = {
359585,
},
["Picotazo sangriento"] = {
359587,
366075,
},
["[DNT] Ping Librarian"] = {
359589,
359598,
},
["Desresolución"] = {
359590,
359608,
359610,
359686,
359687,
359694,
360375,
364345,
364391,
366365,
368741,
},
["[DNT] Ping Clones in Site Vo"] = {
359594,
},
["[DNT] Add Helm Aura"] = {
359595,
},
["[DNT] Award Kill Credit"] = {
359597,
371645,
405856,
407132,
407140,
407673,
414622,
419847,
421803,
422395,
423524,
465495,
468507,
1213281,
1213775,
1213800,
1225829,
},
["[DNT] Cancel Helm Override"] = {
359603,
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
["Kill Credit: Destroy Rubble 1 [DNT]"] = {
359611,
},
["Kill Credit: Find Fragment [DNT]"] = {
359612,
},
["Kill Credit: Destroy Rubble 2 [DNT]"] = {
359613,
},
["Ping Worker Automa [DNT]"] = {
359614,
},
["Kill Credit: Destroy Rubble 3 [DNT]"] = {
359615,
},
["[DNT] Progenitor Barrier"] = {
359616,
},
["[DNT] Ping Bolvar"] = {
359619,
359646,
},
["[DNT] Update Phases"] = {
359620,
368213,
418843,
440618,
440623,
453079,
1288753,
},
["Astudraco liberado"] = {
359622,
},
["Azote fulminante"] = {
359629,
361415,
361435,
},
["Consola de conocimiento"] = {
359636,
},
["[DNT] Summon Bolvar's Memories"] = {
359645,
364702,
364704,
364705,
364706,
364710,
364711,
},
["[DNT] Rana Frightened"] = {
359652,
},
["Tromba de dispersión"] = {
359653,
359684,
},
["[DNT] Reforge the Helm"] = {
359654,
},
["Égida de la Devoradora de Tormentas"] = {
359655,
369431,
},
["Ve'nish Flee at Max Level (DNT)"] = {
359656,
},
["Marca del artesano IV"] = {
359661,
359662,
359663,
359664,
359665,
359666,
},
["[DND] Guardian Pings Automa 01"] = {
359667,
},
["Mordedura frenética"] = {
359668,
},
["Marca del artesano de los Primeros"] = {
359669,
359670,
359671,
359672,
359673,
359674,
},
["[DND] Guardian Pings Automa 02"] = {
359675,
373898,
},
["[DNT] Pick Up Package"] = {
359676,
369124,
},
["[DND] Summoner Gossip"] = {
359677,
361494,
363310,
},
["Equiparse con hechizo"] = {
359678,
359719,
360131,
},
["Kit de refuerzo de escudo"] = {
359679,
},
["[DND] Awaken Visual"] = {
359680,
},
["Kill Credit: Q5 Door [DNT]"] = {
359695,
},
["Oleada de obliteración"] = {
359698,
359704,
},
["Imbuido de enigma"] = {
359699,
},
["Vestigios de los Eternos"] = {
359700,
359701,
359702,
359703,
},
["Progenityper"] = {
359705,
},
["{DNT} Cancel Shield Repair Aura"] = {
359707,
},
["[DNT] First Complex"] = {
359709,
},
["Invocar: gigante jurafauces"] = {
359711,
359712,
},
["Door Shield [DNT]"] = {
359718,
},
["Haz quiebraluz"] = {
359720,
360977,
360990,
361298,
361309,
361312,
364231,
364317,
367144,
373760,
},
["[DNT] Cancel Helm of Domination"] = {
359721,
},
["[DNT] Cancel Summoned Giant"] = {
359722,
},
["[DNT] Ping Summoned Giant"] = {
359723,
},
["Visual de girar en círculos"] = {
359724,
},
["Montar en Kbato"] = {
359726,
359730,
},
["Contrato: Los Iluminados"] = {
359731,
},
["Pisotón frenador"] = {
359733,
},
["Explosión de cráter"] = {
359734,
360010,
},
["Machaque rompedor"] = {
359743,
},
["Asalto resonante"] = {
359749,
359750,
360064,
},
["Energía divergente"] = {
359752,
359940,
},
["Quest Launch - Ch 6 Breadcrumb Quest Name TBD [DNT] - DEPRECATED"] = {
359753,
},
["Periodic Push - Breadcrumb Name TBD (DNT)"] = {
359754,
},
["[DNT] Damage Reduction"] = {
359757,
359759,
},
["[DNT] Kill Credit to Player"] = {
359758,
466468,
},
["Invocar arquetipo del descubrimiento"] = {
359760,
},
["Colocando natopiedra"] = {
359762,
},
["Kai de Kbato"] = {
359763,
},
["Puñetazo de Kbato"] = {
359764,
359765,
},
["Escarábido de Pocopoc"] = {
359766,
},
["[DNT] The Prince's Carriage - Clean Up"] = {
359767,
},
["Push Quest 2 [DNT]"] = {
359769,
},
["Enterramiento voraz"] = {
359770,
359777,
364893,
366399,
},
["Caza en las Madrigueras de las Bestias"] = {
359772,
},
["[DNT] Ping Wave Controller"] = {
359773,
365507,
},
["[DNT] Ongoing Wave"] = {
359774,
365508,
366169,
407180,
},
["[DNT] Wave 2 Complete"] = {
359775,
365512,
473500,
},
["[DNT] Wave 4 Complete"] = {
359776,
365514,
473516,
},
["Polvo de esencia efímera"] = {
359778,
360104,
360106,
},
["[DNT] The Nathrezim - Mal'Ganis Fight Trigger"] = {
359780,
},
["[DNT] Warning Aura B"] = {
359782,
},
["[DNT] Ping Wave Controller- Wave Complete"] = {
359783,
},
["[DNT] Mal'Ganis Defeat - Force Cast"] = {
359784,
},
["Contrato: Especuladores Iluminados"] = {
359786,
},
["[DNT] Warning Aura A"] = {
359787,
},
["Sistema hidráulico medio a bajo"] = {
359788,
},
["Sistema hidráulico bajo a medio"] = {
359789,
},
["Sistema hidráulico medio a alto"] = {
359790,
},
["Núcleo imbuido"] = {
359792,
359800,
359803,
360027,
},
["Esquejes aleteadores"] = {
359793,
361361,
},
["Sistema hidráulico alto a medio"] = {
359795,
},
["Sistema hidráulico bajo a alto"] = {
359796,
},
["Quest Launch - Ch 7 Breadcrumb Quest  \"Our Only Hope\" (MDE)"] = {
359798,
},
["Periodic Push - Breadcrumb Name \"Our Only Hope\""] = {
359799,
},
["Sistema hidráulico alto a bajo"] = {
359802,
},
["Murkastrasza"] = {
359805,
},
["[DNT] Second Complex"] = {
359806,
},
["[DNT] Third Complex"] = {
359807,
},
["[DNT] Dust Aura Trigger"] = {
359808,
},
["Cadenas de opresión"] = {
359809,
359811,
362631,
434691,
434710,
434712,
440310,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Invocar vombata tunelador"] = {
359813,
},
["Aura amenazadora"] = {
359815,
364874,
},
["Vuelo onírico"] = {
359816,
362361,
362362,
363502,
},
["Sigilo venthyr"] = {
359818,
},
["Crecimiento progenitor"] = {
359822,
362574,
364363,
},
["Autodesentrañarse"] = {
359825,
359827,
359840,
359864,
359865,
359885,
359887,
360401,
360402,
360546,
},
["Controlando el robot progenitor"] = {
359826,
},
["Progenitor Bot Area Trigger - Damage"] = {
359830,
},
["Tarácnido de Pocopoc"] = {
359831,
},
["Transportar orbe 9.2"] = {
359832,
},
["Salir de robot progenitor (teletransporte)"] = {
359833,
},
["Salir de robot progenitor (sin teletransporte)"] = {
359834,
},
["Builder Charge [DNT]"] = {
359835,
},
["Helícido de Pocopoc"] = {
359836,
},
["Credit - Fractal Formation A Examined  [DNT]"] = {
359837,
},
["Sigilo kyriano"] = {
359839,
},
["Usar orbe 9.2"] = {
359841,
},
["Tejesueños enredado"] = {
359843,
},
["[DND] Summon Guardian"] = {
359848,
},
["Columnas arriba"] = {
359849,
},
["Cosmetic - State Dead (Animation Kit) JIRO"] = {
359850,
},
["Arma improvisada"] = {
359851,
359852,
},
["Columnas al centro"] = {
359853,
},
["Columnas abajo"] = {
359854,
},
["Drakks"] = {
359855,
},
["Lanzamiento de \"arma\""] = {
359859,
359860,
},
["Invocar arquetipo del movimiento"] = {
359863,
},
["Vombata de Pocopoc"] = {
359866,
},
["Poción de sanación Cósmica"] = {
359867,
359870,
},
["Floritura de barrido"] = {
359871,
359873,
364144,
},
["Geomental de Pocopoc"] = {
359878,
},
["Lanzar robot"] = {
359880,
359886,
},
["Transportar robot 9.2"] = {
359884,
},
["Runa vantus: Sepulcro de los Primeros"] = {
359889,
359890,
},
["Runa Vantus: Sistema de defensa de los progenitores"] = {
359892,
359893,
},
["Invocar arquetipo de la animación"] = {
359898,
},
["Colisión de columna"] = {
359899,
359900,
369387,
369388,
},
["Mandíbulas de agujero de gusano"] = {
359908,
359913,
},
["Anima Cell A Summon [DNT]"] = {
359912,
},
["Anima Cell B Summon [DNT]"] = {
359914,
},
["Anima Cell C Summon [DNT]"] = {
359915,
},
["Anima Cell D Summon [DNT]"] = {
359916,
},
["Kill Credit: Q6 Console 1 [DNT]"] = {
359918,
},
["Kill Credit: Q6 Console 2 [DNT]"] = {
359919,
},
["Kill Credit: Q6 Console 3 [DNT]"] = {
359920,
},
["Kill Credit: Q6 Console 4 [DNT]"] = {
359921,
},
["Kill Credit: Q6 Console 5 [DNT]"] = {
359922,
},
["Marcar a Emeni"] = {
359926,
},
["In Area"] = {
359928,
},
["Dispensar códice de conocimiento"] = {
359931,
},
["[PH] Color Picker"] = {
359935,
},
["Alma de pollo"] = {
359938,
359939,
},
["[DNT] Console Visual"] = {
359941,
},
["Capa refractiva"] = {
359942,
},
["Revelar verdad"] = {
359944,
},
["Ignición de haces gemelos"] = {
359946,
},
["Haces gemelos"] = {
359947,
361890,
},
["Cólera de Automa"] = {
359948,
},
["Invocar: anélido"] = {
359952,
},
["Zampar"] = {
359953,
},
["[DNT] Damage Self"] = {
359954,
},
["``[DNT] Damage"] = {
359955,
},
["[DNT] Ping Wave Controller - Quest Accept"] = {
359957,
},
["Garras parasitantes"] = {
359960,
359964,
362714,
366549,
366550,
366553,
},
["Venas abiertas"] = {
359963,
366551,
},
["Alma de nutria"] = {
359968,
},
["Alma de gato"] = {
359974,
},
["Faucefalla"] = {
359975,
359976,
},
["Dismiss Core Bot (DNT)"] = {
359984,
},
["Impacto efímero"] = {
359985,
359986,
360023,
360024,
360029,
360094,
360129,
360130,
},
["Cascada de protoforma"] = {
359987,
363018,
364652,
368853,
},
["Zampado"] = {
359991,
},
["Invocar: conejo de pizcos"] = {
359993,
359994,
},
["[DND] Ride Customizer Vehicle"] = {
359995,
},
["[DND] Ping Customizer Vehicle for Indirect Ride"] = {
359997,
},
["[PH] Override Spells"] = {
360002,
},
["Cojinete de contención"] = {
360005,
360011,
360368,
360383,
360387,
},
["Nube de carroña"] = {
360006,
360008,
360012,
360015,
360017,
360181,
360182,
360189,
360386,
366573,
366574,
366575,
366578,
368033,
368063,
},
["Núcleo de Automa regulado con magia"] = {
360007,
360072,
360073,
360074,
},
["Cielos familiares"] = {
360009,
366646,
},
["Prototejido Cósmico"] = {
360013,
360045,
361020,
361394,
},
["Infusión: purificación de cadáveres"] = {
360014,
360046,
360065,
360942,
360943,
},
["Piedra de armonización del lascálico"] = {
360016,
},
["[DND] Leave Vehicle Customizer"] = {
360018,
},
["[DND] Ping Pocopoc to Leave Customizer Vehicle"] = {
360019,
},
["Identidad elegida"] = {
360022,
384590,
403617,
1253989,
1253991,
1253992,
},
["Zona efímera"] = {
360025,
},
["Marcar a Saezurah"] = {
360026,
},
["Encontrar el alijo del traidor"] = {
360030,
},
["Conejo de pizcos"] = {
360031,
},
["Cancelar invocación: conejo de polvo"] = {
360032,
360034,
},
["[DND] Aggressive Coroutines Activated"] = {
360033,
},
["[DNT] Ping Summoned Bunny"] = {
360035,
},
["Marcar a Peligos"] = {
360036,
},
["Fiery Death [DNT]"] = {
360038,
},
["Invocar protector"] = {
360039,
360040,
366546,
},
["Invocar hostigador"] = {
360041,
360042,
},
["Invocar ensalmador"] = {
360043,
360044,
},
["Corrutinas agresivas activadas"] = {
360048,
},
["Crecimiento explosivo"] = {
360049,
364344,
364347,
},
["Throw Explosive [DEPRECATED]"] = {
360051,
360052,
},
["Disparo encadenado"] = {
360059,
365353,
1243573,
},
["[DNT] Ping Kyrian"] = {
360060,
},
["[DNT] Cancel All the Things"] = {
360061,
361281,
},
["[DND] Core as Vehicle Mount - Passenger Visual"] = {
360062,
},
["Rodar de Pocopoc"] = {
360063,
},
["Alterado por Las Fauces"] = {
360066,
360294,
361471,
364982,
},
["Biting Cold [DNT]"] = {
360068,
},
["Machaque potente"] = {
360070,
},
["Carnage [DNT]"] = {
360071,
},
["Detonación regulada con magia"] = {
360075,
},
["Invocar a Pocopoc"] = {
360078,
362639,
},
["[DNT] Tank Combo"] = {
360079,
406221,
},
["[DNT] Dust Bunny Summoned Text"] = {
360085,
},
["Calibraciones del olvido"] = {
360087,
360091,
360099,
360116,
360309,
360310,
},
["Extensiones de travesía de aire puro"] = {
360088,
360367,
360975,
},
["Aullido inutilizador"] = {
360096,
},
["Mareo de distorsión"] = {
360098,
},
["Recipiente"] = {
360100,
},
["Núcleo misterioso"] = {
360103,
},
["Retirar núcleo de Automa"] = {
360105,
},
["Fisura efímera"] = {
360113,
360114,
361002,
367838,
},
["Máquina del olvido: intermedio A"] = {
360117,
},
["[DNT] Grant Keystone (Timeworn)"] = {
360118,
1255960,
},
["[DND] [Gossip] Catch a Ride"] = {
360119,
},
["Elegir ensalmador"] = {
360120,
},
["Elegir hostigador"] = {
360121,
},
["Elegir protector"] = {
360122,
},
["Estandarte atormentado de los oportunos"] = {
360123,
360124,
},
["Matriz de génesis errática"] = {
360126,
360370,
361287,
},
["School Absorb Test"] = {
360128,
},
["[DND] Mountable Automa Core"] = {
360132,
},
["Protocierre de tocata"] = {
360133,
},
["Máquina del olvido: intermedio en si"] = {
360136,
},
["Máquina del olvido: intermedio en do"] = {
360137,
},
["Peso de la creación"] = {
360138,
},
["Máquina del olvido: intermedio en re"] = {
360139,
},
["Máquina del olvido: intermedio en mi"] = {
360140,
},
["Máquina del olvido: intermedio en fa"] = {
360141,
},
["Sacrificio forzado"] = {
360143,
360147,
},
["Carga de la creación"] = {
360144,
},
["Agitación temerosa"] = {
360145,
360146,
366633,
366634,
},
["Terror rebosante"] = {
360148,
360212,
366474,
366475,
366635,
},
["Aura de confinamiento depravada"] = {
360152,
},
["Chest Unlocked"] = {
360153,
364401,
365290,
370679,
},
["Atrapado por el viento"] = {
360156,
},
["Mota inestable"] = {
360159,
362601,
362622,
362623,
362932,
364485,
366027,
366708,
366714,
},
["Inversión de densidad"] = {
360160,
360169,
360170,
360424,
},
["Resolución dividida"] = {
360162,
360256,
360257,
},
["Alas brillantes"] = {
360184,
},
["Sobrecarga Cósmica"] = {
360185,
1239578,
1239579,
1239582,
},
["Insaciable"] = {
360193,
446788,
446794,
446837,
1252863,
1252865,
},
["Marca letal"] = {
360194,
383704,
383706,
470679,
1248010,
},
["Protocierre glissandiano"] = {
360196,
360197,
365273,
},
["Unlock"] = {
360198,
364397,
364411,
},
["Púa de creación"] = {
360201,
360202,
360203,
360224,
},
["Deshacer forma"] = {
360210,
360211,
360217,
360219,
360220,
360221,
360222,
360225,
360226,
360230,
360805,
360938,
360939,
360940,
360941,
360993,
361026,
361518,
362890,
362900,
},
["Moldear"] = {
360227,
362005,
},
["Descarga Cósmica"] = {
360228,
366387,
366685,
470222,
1281764,
1286241,
},
["Salto de la Reina del Invierno"] = {
360231,
},
["Resolución dividida completada"] = {
360236,
},
["Forma colapsada"] = {
360240,
},
["Sueños perturbadores"] = {
360241,
360262,
},
["Salto del Prelado"] = {
360243,
360550,
370047,
},
["Salto de arconte"] = {
360245,
360544,
370048,
},
["Repulsión de Automa"] = {
360247,
},
["[DND] Stats Increased"] = {
360248,
364142,
},
["[DND] Stats Increased 1"] = {
360251,
},
["[DND] Stats Increased 2"] = {
360252,
},
["[DND] Stats Increased 3"] = {
360253,
},
["Interior Locus Formulation Visual (DNT)"] = {
360254,
},
["Teleport to Platform 0 (DNT)"] = {
360255,
364014,
},
["Descarga de penumbra"] = {
360259,
361251,
364240,
},
["[DNT] Automa Explosion"] = {
360263,
},
["Pilón de confluencia"] = {
360264,
360266,
360278,
360297,
},
["Maldición letárgica"] = {
360265,
457149,
},
["[DNT] Defective"] = {
360267,
},
["Sobrecarga de Automa"] = {
360268,
360280,
},
["Desintegración canalizada"] = {
360270,
360271,
360272,
360273,
},
["Runa de condenación"] = {
360279,
360281,
360282,
360336,
},
["[DNT] AIcast Summon Ambusher"] = {
360285,
},
["Teleport to Vessel Chamber (DNT)"] = {
360290,
},
["Credit - Vessel Obtained [DNT]"] = {
360291,
},
["[DNT] Sequence Started"] = {
360296,
},
["Teleport to Firim's Cave [DNT]"] = {
360298,
},
["[DND] Gossip - Pet to Dismount"] = {
360299,
},
["Enjambre de descomposición"] = {
360300,
360302,
},
["Establecer diseño de planta 1"] = {
360301,
},
["Enjambre de oscuridad"] = {
360303,
360304,
},
["Restablecer árbol de talentos"] = {
360305,
},
["Phase 3 Setup"] = {
360311,
},
["[DNT] Unending Hunger Trigger Check"] = {
360314,
360315,
},
["Piedra de esencia de devorador"] = {
360317,
360980,
360984,
368212,
},
["Abrillantador para armadura preservador"] = {
360318,
361118,
},
["Centinela de supresión"] = {
360320,
},
["Inicio de secuencia"] = {
360321,
360330,
360341,
360343,
360344,
360345,
360346,
360347,
},
["Potenciación Cósmica"] = {
360322,
361490,
},
["[DNT] Visible Invisibility Aura"] = {
360331,
},
["Erupción Cósmica"] = {
360335,
365882,
},
["Mod de velocidad de montura: montura voladora/acuática legendaria"] = {
360339,
},
["Mucosidad pegajosa"] = {
360340,
362897,
362899,
401205,
},
["Mantener invocación: Nadjia la Hojaniebla"] = {
360342,
},
["Caudal de reprocesador"] = {
360349,
360352,
360510,
},
["Visual Effect"] = {
360350,
375645,
},
["Barrera de concha"] = {
360351,
361447,
},
["Ritual de colágeno"] = {
360354,
},
["Conversión de energía"] = {
360355,
360357,
360361,
360362,
366687,
},
["Inicio de portal"] = {
360358,
385074,
},
["Repulsador de puerta"] = {
360363,
},
["Luz de agujero"] = {
360364,
},
["[DNT] Site Vo Lock Visual"] = {
360369,
},
["Armonización profana"] = {
360373,
360379,
364540,
364541,
367290,
367874,
369078,
},
["Enjambre arrasador"] = {
360374,
360376,
360377,
},
["Toque dominante"] = {
360382,
360430,
},
["WIDGET WORKSHOP Dummy Aura - (ADC)"] = {
360385,
},
["Mod de velocidad de montura: montura voladora/acuática épica"] = {
360388,
},
["Invocar arquetipo de la serenidad"] = {
360389,
},
["Mod de velocidad de montura: montura voladora/acuática estándar"] = {
360390,
},
["[DNT] Summon Al'dalil"] = {
360392,
},
["[DNT] Summon Al'dalil and Rana"] = {
360393,
},
["[DNT] Summon Rana"] = {
360394,
},
["Muerte en caída"] = {
360406,
},
["Eyectar núcleo"] = {
360410,
360413,
},
["Impacto neumático"] = {
360414,
},
["Infiltración del terror"] = {
360417,
360717,
366490,
},
["Destrozar mente"] = {
360420,
362202,
},
["[DNT] Skolex Beauty Stuff"] = {
360422,
},
["Suelo profano"] = {
360425,
374271,
},
["Tour privado"] = {
360426,
360434,
360435,
},
["Invocar vombata"] = {
360427,
},
["Kill Credit: Q4 Wave Start [DNT]"] = {
360436,
},
["Q4 Wave Start Backup [DNT]"] = {
360437,
},
["Q4 Wave 1 Conversation [DNT]"] = {
360438,
},
["Q4 Wave 2 Conversation [DNT]"] = {
360439,
},
["Q4 Wave 3 Conversation [DNT]"] = {
360440,
},
["Q4 Wave 4 Conversation [DNT]"] = {
360441,
},
["Kill Credit: Q4 Wave Complete [DNT]"] = {
360442,
},
["10.0 Dragon Companion - Racing Minigame - Race Start Gate"] = {
360443,
},
["Transportador de Mortis"] = {
360454,
360463,
360477,
360488,
},
["Respecting Jani"] = {
360455,
},
["Saurid Soul"] = {
360456,
},
["Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360460,
},
["CANCEL - Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360461,
},
["Soltar núcleo inestable"] = {
360462,
},
["Semillas mágicas"] = {
360464,
},
["Lanzar núcleo inestable"] = {
360465,
360469,
367630,
},
["Seguimiento de salud de Azeroth"] = {
360467,
},
["[DNT] Combo Breaker"] = {
360474,
},
["[DNT] Permanent Feign Death (NO Stun, Untrackable, Immune) - Conditioned Anim Visual"] = {
360487,
},
["Activar visibilidad de Azeroth"] = {
360507,
},
["Protomalla con pinchos"] = {
360508,
},
["Pinchos de protomalla"] = {
360509,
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
["[DNT] Abort Conversation"] = {
360519,
360642,
},
["Q4: Kill Credit Backup [DNT]"] = {
360520,
},
["Aura Test (DNT)"] = {
360522,
},
["Q4 Wave End Conversation [DNT]"] = {
360526,
},
["Agua Cósmica"] = {
360527,
},
["Mapa de exploración de las Islas Abruptas"] = {
360532,
},
["Melee Replacement Aura"] = {
360533,
},
["Palo para golpear del Carcelero"] = {
360535,
},
["Protección estigia"] = {
360536,
},
["Expulsión ruinosa"] = {
360538,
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
360545,
360547,
360554,
},
["Marca del cuervo alanoche"] = {
360548,
},
["Cuerno de ruina"] = {
360551,
360557,
},
["[DNT] Start Quest 03 Accept Convo"] = {
360552,
},
["Test Spell [DNT]"] = {
360553,
387726,
},
["[DNT] AIcast Start Q03 Accept Convo"] = {
360555,
},
["Trub'ul"] = {
360567,
},
["Agarre debilitador"] = {
360568,
360570,
360576,
},
["Forma desestabilizada"] = {
360573,
},
["Remachar"] = {
360574,
360575,
361587,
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
["Campo de deshidratación"] = {
360586,
360587,
360588,
360621,
360624,
360626,
},
["Spectral Feline"] = {
360592,
},
["Mapa de exploración de Zandalar y Kul Tiras"] = {
360593,
},
["[DNT] Injured Wombat Conditioned Anim Visual"] = {
360594,
},
["Materium fragmentado"] = {
360595,
},
["Mapa de exploración de Kalimdor"] = {
360598,
},
["Mapa de exploración de los Reinos del Este"] = {
360599,
},
["[DNT] Cancel SQ03 Convos"] = {
360605,
},
["Portal infernal"] = {
360607,
},
["Cosmético de invasión de la Legión"] = {
360611,
},
["Grifo de forja de Firim"] = {
360614,
},
["Guardia en pie"] = {
360616,
},
["Estratagema de ubicación remanente"] = {
360617,
366766,
},
["Tallar detalles"] = {
360619,
},
["Arma del Prelado"] = {
360620,
},
["Comandante inmortal periódico"] = {
360622,
},
["Centinela prefabricado"] = {
360623,
360651,
360658,
360840,
360846,
360848,
360849,
360870,
360871,
},
["[DNT] Pick Up & Carry Orb"] = {
360627,
},
["Toque mortal de grabador de runas"] = {
360636,
360687,
360688,
360698,
360700,
360877,
366893,
},
["Invocar demonios del comandante inmortal"] = {
360637,
},
["[DNT-TEST] Happy Balloon Day!"] = {
360639,
},
["[DNT] Summon Mount Set Training"] = {
360641,
},
["Alineamiento"] = {
360645,
},
["Reconfigurar"] = {
360649,
360650,
360887,
},
["Mapa de exploración: Elección de campos de batalla completada"] = {
360652,
},
["Escena: orgullo"] = {
360653,
},
["Dron de punto defensivo"] = {
360654,
360655,
360682,
},
["Materium volátil"] = {
360656,
360657,
360683,
365315,
368381,
},
["Threads of Fate: Battlegrounds Quest [DNT]"] = {
360660,
},
["Dominación temeraria"] = {
360661,
360675,
360681,
},
["Kill Credit: Glittering Nest Material"] = {
360663,
},
["Kill Credit: Forgotten Feather"] = {
360664,
},
["Kill Credit: Lost Memento"] = {
360665,
},
["Kill Credit: Dislodged Nest"] = {
360666,
},
["Kill Credit: Anima Laden Egg"] = {
360667,
},
["Kill Credit: Spectral Bound Chest"] = {
360668,
},
["Kill Credit: Displaced Relic"] = {
360669,
},
["Kill Credit: Jeweled Heart of Ezekiel"] = {
360670,
},
["Kill Credit: Infested Vestige"] = {
360671,
},
["Kill Credit: Offering Box"] = {
360672,
},
["Recordatorios agostadores"] = {
360673,
360679,
},
["Recordatorio agostador"] = {
360676,
},
["Llamas fugaces"] = {
360677,
},
["Botas de aprendiz de babamante"] = {
360685,
360686,
},
["Influencia de dominación"] = {
360689,
},
["Invocar arquetipo de la multiplicidad"] = {
360691,
},
["Coz de caballo de Las Fauces"] = {
360692,
},
["Reforzar voluntad"] = {
360694,
360696,
},
["Inmune al embeleso"] = {
360695,
},
["Resguardo de la Arconte"] = {
360699,
360847,
360853,
360886,
},
["[DNT] Void Zone - Player Control Aura"] = {
360701,
},
["Fallamuerte"] = {
360702,
360703,
360704,
360705,
360706,
360742,
},
["Retumbares"] = {
360713,
369887,
369891,
369892,
415155,
},
["Cuatro acumulaciones de Fallamuerte"] = {
360714,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Infusión inestable"] = {
360719,
360740,
443273,
443274,
446246,
450362,
450389,
450397,
},
["Consumo Cósmico"] = {
360721,
},
["Aparición de mano"] = {
360729,
360774,
361239,
},
["[DNT] Receive Lure"] = {
360745,
},
["[DNT] Receive Lure no Mats"] = {
360746,
},
["Desmontar de Kbato"] = {
360747,
},
["Cebo de aurélidos"] = {
360750,
368790,
369848,
369849,
},
["[DNT] Ping Conversation"] = {
360756,
360757,
},
["Alma ingrávida"] = {
360758,
},
["Tres acumulaciones de Fallamuerte"] = {
360761,
},
["Dos acumulaciones de Fallamuerte"] = {
360762,
},
["Una acumulación de Fallamuerte"] = {
360763,
},
["Expulsar esencia"] = {
360767,
},
["[DNT] Conversation Delay"] = {
360768,
360769,
366851,
378923,
443806,
},
["Nova fallamuerte"] = {
360770,
360771,
},
["[DNT] RTC"] = {
360772,
361956,
362439,
399691,
},
["Portal de Firim"] = {
360777,
362325,
362367,
362368,
362369,
362370,
362371,
362372,
362373,
362374,
362375,
362376,
362377,
362378,
362379,
362380,
},
["Cast Visual"] = {
360779,
},
["Golpe humillante"] = {
360780,
},
["Progenitor Power [DNT]"] = {
360781,
},
["Bloodthorn Infection [DNT]"] = {
360782,
360987,
360989,
},
["Progenitor Power Bar Empty [DNT]"] = {
360783,
},
["Cancel Aura Stacks - Progenitor Power (DNT)"] = {
360784,
},
["Cancel Aura Stacks - Progenitor Power - 20 (DNT)"] = {
360785,
},
["Kill Credit: Sigil Stone"] = {
360786,
},
["Add Aura Stacks - Progenitor Power (DNT)"] = {
360787,
},
["Add Aura Stacks - Progenitor Power + 5 (DNT)"] = {
360788,
},
["Kill Credit: Treasure"] = {
360789,
365820,
},
["Inestabilidad Cósmica"] = {
360790,
365383,
365989,
},
["Llamada de la ascensión"] = {
360791,
360792,
360793,
360794,
360795,
360796,
360797,
360798,
360838,
361066,
362277,
},
["Invocar arquetipo de la metamorfosis"] = {
360800,
},
["Vuelo al Bastión de la Perdición"] = {
360802,
360807,
},
["Vuelo a Desmotaeron"] = {
360803,
360809,
},
["Sonambulismo"] = {
360806,
},
["Señal para las fuerzas de invasión"] = {
360812,
},
["Manifestar Automa de adquisiciones"] = {
360813,
360815,
},
["Sintetizar"] = {
360814,
363032,
363033,
363068,
363130,
363305,
363564,
369789,
},
["Manifestar Automa certero"] = {
360816,
360817,
360818,
},
["Invocar comandante inmortal"] = {
360820,
360821,
},
["Aura de bloqueo de baliza A"] = {
360822,
},
["Naturalizar"] = {
360823,
},
["Summon Koh Shira [DNT]"] = {
360825,
},
["Escamas virulentas"] = {
360827,
360828,
1245013,
1289618,
},
["Conductor de Relámpago crepitante del tigre"] = {
360832,
},
["Cancel Dancing Shoes [DNT]"] = {
360833,
},
["Summon the Koh Jiro [DNT]"] = {
360834,
},
["Mucosidad persistente"] = {
360835,
},
["Summon Koh Riva [DNT]"] = {
360836,
},
["Summon Koh Tissa [DNT]"] = {
360837,
},
["Complete: Event (Perk) [DNT]"] = {
360839,
},
["Kill Credit: Perk 19 Toast [DNT]"] = {
360841,
},
["Kill Credit: Perk 17 Toast [DNT]"] = {
360844,
},
["Resguardo de Bastión"] = {
360845,
361067,
361299,
},
["Paliza de odio"] = {
360856,
},
["Frenesí bélico"] = {
360857,
},
["Miseria potenciada"] = {
360862,
},
["Reunir miseria"] = {
360863,
},
["Phase Slide"] = {
360865,
},
["Slide"] = {
360866,
},
["Celosía de protoforma de requisa"] = {
360867,
},
["Requisado"] = {
360869,
},
["Varita de Escarcha"] = {
360872,
},
["Machaque giratorio"] = {
360875,
},
["Destrucción inminente"] = {
360876,
370781,
411055,
459537,
459574,
},
["Reducción material"] = {
360878,
},
["Defensas ancestrales"] = {
360879,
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
["Lluvia de estrellas Cósmica"] = {
360890,
360892,
360893,
360894,
360896,
},
["Halo de creación"] = {
360891,
},
["Marca de la polilla sable de Arden"] = {
360899,
360900,
},
["Explosión refractada"] = {
360906,
366691,
366692,
366693,
},
["Disfraz de Señor del Terror"] = {
360911,
},
["In crescendo prestado"] = {
360916,
365387,
365390,
365397,
365404,
365414,
},
["Vientos tormentosos"] = {
360917,
},
["I Can Drain This Animate [DNT]"] = {
360925,
},
["Cazar revoloteador del valle"] = {
360926,
},
["Usar red de sílfide"] = {
360936,
},
["Polilla resplandeciente"] = {
360937,
},
["Sobrecarga de catalizador de creación"] = {
360945,
367170,
},
["Aura de 7 runas doradas"] = {
360946,
},
["Vista potenciada"] = {
360949,
},
["Draco de las Tierras Altas"] = {
360954,
},
["Pacto bestial"] = {
360955,
},
["Tromba abrumadora"] = {
360956,
360959,
360960,
360963,
360964,
360981,
360982,
360983,
360985,
361018,
361863,
361881,
361882,
364289,
367882,
},
["Ubicación de exploración"] = {
360962,
366319,
366320,
366321,
366322,
},
["Punta de Lanza"] = {
360966,
360972,
389881,
459690,
1221386,
},
["Escaneo de reliquia"] = {
360976,
},
["Invocar arquetipo de la depredación"] = {
360986,
},
["Volver a convertirse en kyriano"] = {
360991,
},
["Q9 Conversation [DNT]"] = {
360997,
},
["Oleada de desintegración"] = {
360998,
360999,
361000,
361001,
},
["Liberación de esencia efímera"] = {
361004,
},
["Quitafruta"] = {
361005,
361006,
361007,
361008,
361009,
361046,
},
["Destrucción forzada"] = {
361011,
361012,
},
["Teletransporte de sala"] = {
361013,
},
["Fruta envuelta"] = {
361014,
},
["Runa de bloqueo de condenación"] = {
361015,
},
["Centinela de agresividad"] = {
361016,
},
["Detectar poder"] = {
361021,
361022,
},
["Emboscada de luz sólida"] = {
361023,
},
["Espada de ladrón"] = {
361024,
},
["Asesinato de luz sólida"] = {
361042,
363124,
},
["Cuchillada sangrante"] = {
361049,
},
["Cosmetic - Progenitor Beam Channel (DNT)"] = {
361050,
},
["Explosión de energía de progenitor"] = {
361051,
},
["Babas rocosas"] = {
361052,
1240561,
},
["¡Fin de juego!"] = {
361054,
},
["Invocar salamandra"] = {
361068,
389552,
},
["Invocar elemental de algas"] = {
361070,
361087,
},
["Montar en nemásapo acelerado"] = {
361071,
361072,
361173,
361174,
},
["Brinco alto"] = {
361073,
},
["Invocar bestia fluvial"] = {
361075,
},
["Invocar hidra"] = {
361076,
},
["Invocar cantaespina"] = {
361079,
},
["Saltar a distancia"] = {
361080,
},
["Analizando falla"] = {
361081,
},
["Amaraje"] = {
361082,
},
["Caída de rana"] = {
361084,
361086,
},
["Estandarte encriptado de los oportunos"] = {
361085,
},
["Celeridad de hiperluz"] = {
361088,
367222,
},
["Recuerdo: libre albedrío 01"] = {
361089,
},
["Estandarte velado de los oportunos"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Recuerdo: libre albedrío 02"] = {
361092,
},
["Recuerdo: libre albedrío 03"] = {
361093,
},
["Reiniciar TODA la historia de redención de la curia"] = {
361094,
},
["Pilón de confluencia potenciado"] = {
361097,
361099,
361100,
361101,
361109,
361121,
361122,
},
["Lengua pegajosa"] = {
361124,
361159,
},
["Invocar cantaespinas"] = {
361125,
},
["Credit - Progenitor Power Bar Filled  [DNT]"] = {
361130,
},
["[DNT] Cancel Conversation"] = {
361131,
361862,
363803,
364056,
364260,
365079,
366481,
366482,
366483,
366485,
366487,
366502,
366568,
366569,
366570,
366572,
366761,
366772,
366783,
368752,
368834,
369228,
369441,
369449,
370116,
371474,
371481,
373697,
373719,
373847,
374078,
374435,
374464,
374843,
383324,
383360,
383966,
392857,
392975,
394360,
394374,
394510,
394511,
396837,
397345,
397944,
399955,
400560,
403055,
403343,
403572,
403581,
404081,
408240,
426100,
435099,
435346,
435530,
435562,
436301,
440690,
440692,
440693,
463400,
464254,
1221546,
1221547,
1221548,
1221669,
1224336,
1224361,
1224687,
1235103,
1236672,
1236673,
1308969,
},
["Recuerdo: libre albedrío"] = {
361133,
361134,
361674,
364767,
365302,
},
["Vórtice de aire"] = {
361148,
},
["Inicio de rodar - Fin de rodar"] = {
361153,
},
["[DNT] KC: Channel Rift"] = {
361154,
},
["Invocar arquetipo de la supervivencia"] = {
361157,
},
["[DNT] Accept Quest QID64778"] = {
361161,
},
["Vehículo"] = {
361163,
361984,
361985,
363315,
369094,
377171,
383367,
383743,
392590,
401565,
401639,
441276,
462520,
1237910,
},
["Volver al lugar alto"] = {
361164,
},
["Comandante contemplador periódico"] = {
361166,
},
["Invocar demonios del comandante contemplador"] = {
361167,
},
["Invocar taumaturgo eredar"] = {
361168,
},
["Calamidad controlada"] = {
361169,
361188,
361201,
},
["Descarga de llama vil"] = {
361170,
},
["Llamar a un bufónido saltarín"] = {
361171,
},
["Invocar luchador eredar"] = {
361172,
},
["Animaciones: desplazamiento aéreo"] = {
361177,
},
["Retornar en masa"] = {
361178,
461528,
},
["Sobresaltada"] = {
361179,
},
["Observar debilidad"] = {
361180,
},
["Blandiendo"] = {
361181,
},
["Not Enough Energy"] = {
361182,
},
["Mal'Ganis"] = {
361185,
},
["Kin'tessa"] = {
361186,
},
["Emboscada sombría"] = {
361189,
361191,
361192,
},
["[DNT] Flying Bot Friend for Jiro"] = {
361194,
},
["Caudal de reprocesador potenciado"] = {
361196,
361197,
361198,
},
["Pacificación Cósmica"] = {
361199,
},
["Realineación"] = {
361200,
368493,
382129,
},
["[DNT] Hello Darkness"] = {
361202,
361203,
363663,
},
["Dominio invasor"] = {
361210,
361214,
361216,
361225,
363399,
},
["Llamada de los cercenados"] = {
361218,
},
["Agarre doloroso"] = {
361221,
},
["Viajar al Crisol"] = {
361222,
},
["Apoyado por Ardenweald"] = {
361224,
},
["Manos arriba"] = {
361228,
361230,
},
["Mina castigadora"] = {
361231,
361232,
361236,
361257,
367998,
367999,
368001,
368002,
368004,
368005,
},
["Lanzar guantelete"] = {
361233,
},
["Automa Core Summoned by Oracle (DNT)"] = {
361240,
},
["Anular Paracaidismo"] = {
361247,
},
["[DNT] In the Grotto"] = {
361255,
},
["Apoyado por Maldraxxus"] = {
361256,
},
["Apoyado por Bastión"] = {
361258,
},
["Repulsión de mina castigadora"] = {
361260,
},
["Portal de pesca"] = {
361264,
361265,
361267,
361269,
361328,
361329,
361339,
361344,
361350,
361359,
},
["Montando en una vermis de ánima"] = {
361272,
},
["[DNT] Add All Fragments"] = {
361275,
},
["Salva inmovilizadora"] = {
361277,
361278,
362347,
362354,
365894,
},
["[DNT] Kill Credit: Librarian in Place"] = {
361279,
},
["Luchar"] = {
361280,
1228173,
1228195,
1228233,
},
["Salto de Denathrius"] = {
361283,
},
["Empapado por cataratas"] = {
361285,
},
["Salto de saliente de Denathrius"] = {
361290,
370051,
},
["Ráfaga final"] = {
361292,
},
["Chispas de poder"] = {
361293,
361295,
},
["Salto de saliente de la Reina del Invierno"] = {
361296,
370050,
},
["Consulted with Firim [DNT]"] = {
361297,
},
["Estampida salvaje"] = {
361301,
361302,
361303,
361304,
361305,
361604,
362381,
366914,
366915,
367337,
367340,
367341,
367357,
367397,
367398,
367399,
367400,
},
["Telaraña de ocultación"] = {
361306,
361307,
361308,
},
["Mandíbula ácida"] = {
361310,
361311,
},
["Comandante araña periódico"] = {
361314,
},
["Invocar demonios del comandante araña"] = {
361315,
},
["Estallido de luz"] = {
361316,
361393,
361654,
1230609,
1230612,
1230640,
1237284,
1246549,
1282897,
1284126,
1284176,
},
["Invocar araña ácida"] = {
361317,
},
["Invocar araña parasitante"] = {
361318,
},
["Invocar comandante de la Legión"] = {
361319,
},
["Invocar comandante araña"] = {
361320,
361321,
},
["Invocar comandante contemplador"] = {
361322,
361323,
},
["Receive Sylvanas (DNT)"] = {
361331,
},
["Zona de destrucción"] = {
361334,
361335,
},
["Núcleo invocado"] = {
361336,
361420,
},
["Núcleo de destrucción"] = {
361338,
361719,
},
["[DND] Create Cypher Anima Cell"] = {
361340,
},
["Núcleos de destrucción"] = {
361341,
},
["[DNT] Axolotl Color Transform"] = {
361345,
},
["[DND] Create Cypher Anima Cell - Aura"] = {
361346,
},
["[DND] Create Cypher Anima Cell Maintain Summon"] = {
361347,
},
["Hechizo de pilón de prueba del Carcelero"] = {
361349,
},
["Desaparición de núcleo"] = {
361352,
},
["[DNT] Hulk Damaged"] = {
361354,
361355,
},
["Perceptiálico"] = {
361356,
366353,
367172,
367262,
},
["Rigiálico"] = {
361357,
366352,
367171,
367261,
},
["Alacriálico"] = {
361358,
366355,
367096,
367260,
},
["[DNT] Generic - Centaur - Falconeer Aura"] = {
361360,
},
["Arco de obliteración"] = {
361362,
361363,
361366,
361367,
361403,
361418,
361513,
362861,
},
["[DNT] Buff Console Locked - A"] = {
361369,
},
["Golpe disuasorio"] = {
361387,
},
["Cosmetic - Progenitor Spawn Missile (DNT)"] = {
361388,
},
["Disuasión oscura"] = {
361390,
},
["[DNT] Buff Console Locked - B"] = {
361391,
},
["Carga sacra"] = {
361395,
361398,
361402,
361407,
361413,
1229246,
1229247,
},
["Reflejo exacto de Mal'Ganis"] = {
361397,
},
["Invocar arquetipo de la astucia"] = {
361400,
},
["[DNT] Summon Darion's Memories"] = {
361412,
361414,
364716,
364717,
364718,
364720,
364721,
},
["Explosión de descomposición"] = {
361417,
},
["[DNT] Fire Infused"] = {
361422,
},
["Creación"] = {
361424,
},
["[DNT] Blood Infused"] = {
361432,
},
["Carga de vida"] = {
361433,
},
["Credit - Fractal Formation B Examined  [DNT]"] = {
361436,
},
["Credit - Fractal Formation C Examined  [DNT]"] = {
361437,
},
["Misiles de sangre"] = {
361438,
},
["Play RTC: Oracle Vision (DNT)"] = {
361440,
},
["[DNT] Repository Entrance"] = {
361446,
},
["Revertir creación"] = {
361448,
},
["Teleport In Front of Target [DNT]"] = {
361449,
},
["Esputo endurecido"] = {
361450,
361452,
361453,
},
["Reambiguación en masa"] = {
361455,
},
["Magic Fractal Channel to Oracle Bunny (DNT)"] = {
361457,
},
["Cuásar en colapso"] = {
361461,
},
["Campo de cuásares en colapso"] = {
361462,
},
["[DNT] Summon Anduin's Memories"] = {
361464,
361465,
361472,
361496,
364725,
364726,
364728,
364729,
364730,
},
["[DNT] Ping Anduin"] = {
361466,
361467,
361645,
361649,
},
["Lanzamiento rápido"] = {
361470,
362039,
362040,
378940,
},
["[DNT] Cancel Anduin's Memories"] = {
361473,
},
["Buscando jugadores"] = {
361476,
393555,
393558,
},
["Invocar protector Automa"] = {
361477,
361478,
361480,
361482,
361483,
361484,
},
["[DNT] Enable Toss Shard Extra Button"] = {
361491,
},
["Lanzar esquirla de acero de Las Fauces"] = {
361493,
365737,
365741,
365753,
365755,
365757,
365782,
365787,
365792,
},
["[DND] Take Over Counter"] = {
361499,
},
["Fuerza de mente"] = {
361502,
},
["Teletransporte a la gesta de la Reina diosa"] = {
361503,
},
["Teletransporte a El Vacío Abisal"] = {
361504,
},
["Teletransporte a la guarida de la madre de diablillos"] = {
361506,
},
["Teleport to Healer Scenario Free [DNT]"] = {
361508,
},
["Teleport to Dual Boss Scenario Free [DNT]"] = {
361510,
},
["[DNT] Set Keystone Map: Neltharion's Lair"] = {
361521,
},
["[DNT] Set Keystone Map: Court of Stars"] = {
361522,
},
["[DNT] Set Keystone Map: Darkheart Thicket"] = {
361523,
},
["[DNT] Set Keystone Map: Vault of the Wardens"] = {
361524,
},
["[DNT] Set Keystone Map: Black Rook Hold"] = {
361525,
},
["[DNT] Set Keystone Map: Eye of Azshara"] = {
361526,
},
["Impacto ingémico"] = {
361531,
},
["Marcador Automa"] = {
361532,
361561,
},
["Invocar cuervo de fuego"] = {
361538,
361540,
390337,
},
["Desambiguación en masa"] = {
361539,
},
["Invocar caracol"] = {
361541,
361543,
367438,
},
["Reliquia seleccionadora"] = {
361542,
},
["Invocar magmamut"] = {
361545,
361547,
390330,
},
["Sistema hidráulico bajo a muy alto"] = {
361546,
},
["Invocar elemental de lava"] = {
361549,
361550,
},
["Invocar elemental de tierra"] = {
361551,
361552,
},
["[DND] Pocopoc Sad"] = {
361554,
},
["Sistema hidráulico muy alto a bajo"] = {
361555,
},
["Flema acre"] = {
361556,
362851,
362853,
},
["Marca de marcador de Automa"] = {
361558,
},
["Núcleo Cósmico"] = {
361559,
362770,
366614,
},
["Semilla marchita"] = {
361560,
},
["Descarga de Las Fauces"] = {
361563,
361564,
366180,
},
["[DNT] Die in Frost"] = {
361565,
},
["Semillas marchitas"] = {
361566,
361567,
361568,
},
["Invocar arquetipo de la malicia"] = {
361572,
},
["Sistema hidráulico medio a muy alto"] = {
361574,
},
["Nova marchitadora"] = {
361579,
361581,
},
["Oleada giratoria"] = {
361584,
376359,
442180,
447981,
1225962,
1227921,
},
["[DND] Override Spell - Wombat Ability Rank 00"] = {
361585,
},
["Potencia a la izquierda"] = {
361586,
},
["Ráfaga de esencia efímera"] = {
361588,
},
["[DND] Pocopoc is sad"] = {
361590,
},
["Energía de Pocopoc"] = {
361591,
},
["Potencia a la derecha"] = {
361592,
},
["Realineación de densidad"] = {
361594,
},
["Erupción de esencia efímera"] = {
361597,
},
["Matriz de carga"] = {
361599,
},
["Carga sísmica"] = {
361602,
368669,
368670,
368746,
},
["[DNT] Grid Test"] = {
361603,
369736,
369737,
},
["Hydrolics XHigh to Medium"] = {
361605,
},
["Sistema hidráulico alto a muy alto"] = {
361606,
},
["Sistema hidráulico muy alto a alto"] = {
361611,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Cosmético de exánime"] = {
361615,
},
["Puños de furia terránea"] = {
361622,
362349,
398378,
398379,
398382,
398383,
398389,
398390,
},
["Dominio inevitable"] = {
361624,
361644,
361653,
361722,
363490,
363827,
},
["Pringue ambistano"] = {
361627,
},
["Llevando esquirla de acero de Las Fauces"] = {
361631,
},
["Marca de destierro"] = {
361632,
361636,
},
["[DNT] Ambystan Goop Impact"] = {
361634,
},
["Phil Test Spell"] = {
361639,
},
["[DNT] Maw Infused"] = {
361640,
},
["Succionar reserva"] = {
361643,
},
["[DNT] Wave Event Area Visual"] = {
361646,
},
["[DNT] Summon Mawbound Monstrosity"] = {
361648,
},
["Barrera succionada"] = {
361651,
363779,
},
["[DNT] KCtP: Metal Fragment Thrown"] = {
361655,
},
["[DND] Summoner Gossip - Coreless JIRO"] = {
361656,
},
["[DNT] Blocking Invader"] = {
361659,
},
["[DNT] Progress Event"] = {
361662,
361665,
},
["Defendiendo a Kodah"] = {
361663,
},
["Pilón en uso"] = {
361664,
},
["Transportador de pilón fuera de combate"] = {
361666,
},
["Clone Target (DNT)"] = {
361668,
},
["[DNT] Axolotl Step Damage Aura"] = {
361670,
},
["Polvo de transportador de Mortis"] = {
361673,
},
["Misiles rompesuelos"] = {
361675,
361676,
361677,
362009,
362011,
365285,
369648,
369649,
369880,
369881,
},
["[DNT] Carrying Mawmetal Shard A (Flag)"] = {
361679,
},
["[DNT] Carrying Mawmetal Shard B (Flag)"] = {
361680,
},
["[DNT] Abandon Quest"] = {
361681,
468976,
470481,
1223584,
1224559,
1224571,
1260509,
1260510,
},
["Visual de estado de calamidad"] = {
361685,
},
["Lanzamiento de calamidad visual"] = {
361686,
361687,
},
["Zancada potente"] = {
361691,
361692,
361694,
},
["[DNT] Creature Color Transform - Kill Credit"] = {
361701,
},
["[DNT] Toad Color Transform"] = {
361706,
},
["Convertir Automa"] = {
361708,
},
["[DND] Cypher Console Decal - Numeric"] = {
361710,
},
["Tu reputación te precede"] = {
361711,
},
["[DNT] Wombat Color Transform"] = {
361713,
},
["[DNT] Stag Color Transform"] = {
361714,
},
["[DND] Cypher Console Decal - Verbal 1"] = {
361715,
},
["[DND] Cypher Console Decal - Glyphic"] = {
361716,
},
["[DND] Cypher Console Decal - Interface 1"] = {
361717,
},
["Contrails Test"] = {
361720,
},
["Glifo del champiñón salvaje"] = {
361721,
362412,
},
["Fragmento de calamidad"] = {
361723,
},
["Kill Credit: E'rnee"] = {
361725,
},
["[DNT] E'rnee Tiny Shrink Aura"] = {
361726,
},
["[DNT] Destination Marker"] = {
361729,
},
["Kill Credit: Toad"] = {
361731,
},
["Kill Credit: Wombat"] = {
361732,
},
["Kill Credit: Stag"] = {
361733,
},
["Infusión de renombre"] = {
361734,
370359,
},
["[DNT] Portal Effect"] = {
361737,
},
["Colocar fragmento"] = {
361747,
361812,
361823,
361826,
},
["Halo de desintegración"] = {
361750,
361751,
361752,
362418,
362805,
363198,
363199,
363200,
363890,
365373,
367236,
367450,
368020,
368223,
368224,
368225,
368229,
368231,
368232,
368233,
368234,
368794,
368943,
369322,
},
["Iniciador de portales"] = {
361754,
},
["Vuduizado"] = {
361755,
},
["Amistades comunes: Baronesa Vashj"] = {
361758,
},
["Comunión armónica"] = {
361759,
361763,
},
["Descarga de inspiración"] = {
361761,
361964,
},
["Amistades comunes: Lady Bayalunar"] = {
361764,
},
["Amistades comunes: Mikanikos"] = {
361765,
},
["Amistades comunes: La condesa"] = {
361766,
},
["Amistades comunes: Alexandros Mograine"] = {
361767,
},
["Amistades comunes: Capitana de caza Korayn"] = {
361768,
},
["Amistades comunes: Polemarca Adrestes"] = {
361769,
},
["Amistades comunes: Rendle y Caragarrote"] = {
361770,
},
["Amistades comunes: Choofa"] = {
361771,
},
["Amistades comunes: Guardacriptas Kassir"] = {
361772,
},
["Amistades comunes: Droman Aliothe"] = {
361773,
},
["[DNT] Prompt Glyph A"] = {
361774,
},
["Amistades comunes: Gran maestro Vole"] = {
361775,
},
["Amistades comunes: Kleia y Pelagos"] = {
361776,
},
["[DNT] Prompt Glyph B"] = {
361777,
},
["Amistades comunes: Inventor de pestes Marileth"] = {
361778,
},
["Amistades comunes: Sika"] = {
361779,
},
["Amistades comunes: Cabeza Pétrea"] = {
361780,
},
["Pocopoc Controlled (DNT)"] = {
361781,
},
["El heraldo de la fiesta supremo"] = {
361792,
},
["[DNT] E'rnee Avg Aura"] = {
361793,
},
["[DNT] E'rnee Big Aura"] = {
361794,
},
["Confirmation: Missing Guest RSVPs [DNT]"] = {
361795,
},
["Cover: Queue + Check if Missing Guests [DNT]"] = {
361796,
},
["Vessel Ping Pocopoc (DNT)"] = {
361797,
},
["Start Vision Quest (DNT)"] = {
361798,
},
["Fractal Channel Orb Bunny to Popopoc (DNT)"] = {
361799,
},
["Bendición de las sílfides nocturnas"] = {
361801,
},
["Sigilo de Bastión"] = {
361803,
361805,
},
["Bendición de Bastión"] = {
361804,
},
["Sigilo de Revendreth"] = {
361806,
361808,
},
["Prontitud de los venthyr"] = {
361807,
},
["Sigilo de Maldraxxus"] = {
361809,
361811,
},
["Poder de los necroseñores"] = {
361810,
},
["[DND] Coreless Jiro - Flag Tracking Quest"] = {
361824,
},
["Ruina del exiliado"] = {
361829,
},
["Ofrenda de los creatii"] = {
361831,
364879,
},
["Expulsión Cósmica"] = {
361833,
361835,
361838,
368097,
},
["[DNT] Crown of Wills"] = {
361837,
},
["[DNT] Assign Prompts"] = {
361840,
},
["Resistir dominación"] = {
361841,
},
["Channel from Pylon Bunny to Pocopoc (DNT)"] = {
361842,
},
["Mantener invocación: anciana Ara"] = {
361843,
},
["[DNT] Resist Domination Trigger"] = {
361844,
361845,
},
["[DNT] 1st Prompt"] = {
361846,
},
["[DNT] Aura Clean Up"] = {
361847,
},
["[DNT] Play Glyph A"] = {
361849,
},
["Invocar a la anciana Ara"] = {
361851,
},
["Temblor Cósmico"] = {
361853,
363994,
363996,
},
["Congoja de la calamidad"] = {
361855,
},
["Forja de protoformas"] = {
361856,
},
["[DND] Consume Currency"] = {
361857,
},
["[DNT] Shard FX"] = {
361858,
},
["[DNT] Spawn Random Wave"] = {
361859,
},
["[DND] Coreless Jiro - Push Reward"] = {
361860,
},
["[DNT] Inoculated"] = {
361865,
},
["Resguardo punzante"] = {
361868,
361896,
363819,
363821,
},
["Channel Pocopoc to Big Orbs (DNT)"] = {
361878,
},
["Cancelar poder nigromántico"] = {
361883,
},
["Haz de cuatro dedos"] = {
361885,
361893,
361894,
},
["10 ofrendas agradecidas"] = {
361886,
},
["Q4 Wave 3 Death Conversation [DNT]"] = {
361887,
},
["[DND] Coreless Jiro - Interact Visual"] = {
361888,
},
["[DNT] Waterfall Magic Impact"] = {
361892,
},
["Coger el fragmento de piedra angular"] = {
361899,
},
["Llevando fragmento de piedra angular"] = {
361900,
},
["[DNT] Progenitor Dissolve"] = {
361902,
},
["Manifestar sombras"] = {
361913,
361915,
364996,
367881,
},
["FX Test Spell [DNT]"] = {
361914,
406986,
},
["Prisma destrozado"] = {
361916,
368363,
368527,
368908,
},
["Pocopoc perceptivo"] = {
361917,
361926,
361927,
361928,
361968,
361969,
},
["Llevando matraz de agua"] = {
361919,
365331,
365432,
},
["Carga efímera"] = {
361922,
361939,
362051,
362314,
362315,
},
["¡DESPLIEGUE!"] = {
361936,
361942,
362868,
363786,
363808,
},
["Pilón dominado"] = {
361944,
361994,
},
["Formado por completo"] = {
361945,
},
["[DNT] Temp Raid Warning"] = {
361946,
},
["Cosmético: piedra angular de mano izquierda"] = {
361947,
},
["Verbal de idioma I"] = {
361948,
361961,
},
["1000 p. de ánima"] = {
361952,
},
["[DNT] Scene - Ch7"] = {
361954,
},
["[DNT] Post RTC RP Event"] = {
361955,
},
["[DNT] Tracking Action (from gossip)"] = {
361957,
},
["[DNT] Trigger Water Effects"] = {
361958,
365329,
365434,
},
["[DNT] Cancel Waterfall Aura"] = {
361959,
},
["Zona de veneno"] = {
361960,
361962,
},
["Incredible!"] = {
361963,
},
["Golpes imbuidos"] = {
361965,
361966,
374788,
406305,
406311,
406313,
406494,
407300,
1252117,
1260214,
},
["Infusión desatada"] = {
361967,
},
["[DND] Cooldown"] = {
361971,
},
["[DNT] Carrying Mawmetal Shard C (Flag)"] = {
361972,
},
["[DNT] Carrying Mawmetal Shard D (Flag)"] = {
361973,
},
["[DNT] Awakening Participation"] = {
361977,
},
["Despertar al servidor"] = {
361978,
},
["[DNT] Awakening Ritual Position"] = {
361980,
},
["[DNT] Ritual Effect"] = {
361982,
},
["Combo de ataque"] = {
361983,
},
["Himno de los Eternos"] = {
361988,
365382,
},
["Fin de disolución de pilón"] = {
361995,
},
["Inicio de disolución de pilón"] = {
361997,
},
["Piqueta de Automa"] = {
361998,
},
["Idioma metrial"] = {
362000,
},
["Trabajo de constructor"] = {
362001,
362002,
},
["Vulnerabilidad imbuida"] = {
362008,
},
["Fin de la Eternidad"] = {
362012,
363542,
363543,
365725,
},
["Blasphemy Success Visual"] = {
362014,
},
["[DNT] Ping: Approach comment"] = {
362017,
362026,
362029,
362032,
1225488,
},
["Ofrenda de los genesii"] = {
362022,
},
["Ofrenda de los nascii"] = {
362023,
},
["Dominación invencible"] = {
362024,
362028,
362030,
362058,
364250,
364288,
364292,
367851,
},
["[DND] Coreless Jiro - Summon Jump Point"] = {
362027,
},
["[DNT] Start Conversation"] = {
362031,
363071,
369321,
372698,
374901,
382642,
391879,
398263,
401995,
407109,
408409,
420595,
422647,
422825,
431071,
431072,
431073,
431074,
431355,
432435,
433120,
433866,
433924,
434468,
434775,
439176,
446076,
448538,
448540,
450350,
450368,
470496,
473082,
1214527,
1223025,
1223102,
1226580,
1226699,
1226713,
1226716,
1226726,
1226826,
1227647,
1234268,
1235296,
1235759,
1237367,
1237657,
1238934,
1239246,
1239253,
1240139,
1242451,
1244545,
1245753,
1245754,
1248846,
1258487,
1285710,
1285761,
1285771,
1285782,
1285789,
1285796,
1285814,
1285831,
1285832,
1285841,
1285843,
1285848,
1291489,
1294013,
1295005,
1316380,
1317522,
1317523,
1317524,
1317525,
1317526,
1317527,
1317529,
1317530,
1317531,
1317532,
1317533,
1317534,
1317535,
1317536,
1317537,
1317538,
1317539,
1317571,
1317573,
1317575,
1317576,
1317577,
},
["[DNT] AIcast Conversation"] = {
362033,
},
["Test cone attack :)"] = {
362034,
},
["Sessile Creature - Player Tester"] = {
362035,
362037,
},
["[DND] Power Bar - Mount"] = {
362036,
},
["Pocopoc rodante"] = {
362038,
365521,
},
["[DND] Cancel Pet Upgrades"] = {
362041,
},
["[DNT] Progenitor Heal Cosmetic"] = {
362044,
},
["[DNT] Despawn Ritual Clones"] = {
362045,
},
["Misiles rompeterra"] = {
362048,
369652,
369653,
369654,
369655,
369656,
369657,
},
["Ken's Test Spell"] = {
362050,
},
["Baluarte de voluntad"] = {
362053,
},
["Escarcha mordiente"] = {
362059,
362060,
388924,
},
["[DNT] Progenitor Visuals"] = {
362061,
},
["Memorizado"] = {
362062,
362094,
362097,
362100,
},
["Entender jiro"] = {
362063,
},
["[DNT] Cancel Memorize"] = {
362065,
},
["Idioma - Metrial"] = {
362066,
},
["Glífico de idioma I"] = {
362067,
},
["Language - Glyphic 1"] = {
362068,
},
["Language - Glyphic 2"] = {
362069,
},
["Language - Interface 1"] = {
362070,
},
["Language - Interface 2"] = {
362071,
},
["Understand Jiro - Text Aura |L291-Title test|l"] = {
362072,
},
["Otorgar fantasmagorías"] = {
362073,
},
["Eyección Cósmica"] = {
362077,
362081,
364992,
364994,
364995,
365343,
365344,
365345,
365346,
365347,
370159,
},
["Memorizar"] = {
362082,
362095,
362098,
362101,
},
["Conocimiento explosivo"] = {
362084,
},
["Ralentizar al lanzar hechizos"] = {
362087,
},
["Irregularidad Cósmica"] = {
362088,
},
["[DNT] Maw Visuals"] = {
362090,
},
["Coalescencia involuntaria"] = {
362092,
362280,
},
["[DNT] Progenitor Dissolve Out"] = {
362102,
},
["Piedras angulares visibles"] = {
362104,
},
["[DNT] Push RP Event"] = {
362105,
367304,
},
["Atizador de portal"] = {
362106,
362107,
},
["Portal Ping (DNT)"] = {
362108,
},
["Rastreador de portal"] = {
362109,
},
["Cosmic Energy Pool R8 (DNT)"] = {
362110,
},
["Add Aura Stacks - Progenitor Power + 3 (DNT)"] = {
362111,
},
["Add Aura Stacks - Progenitor Power +3 (TAP LIST) [DNT]"] = {
362112,
},
["Esencia efímera sobrecalentada"] = {
362114,
365389,
365994,
},
["Fragmentos efímeros"] = {
362116,
362117,
362118,
362119,
365416,
},
["Cuerpos detonantes"] = {
362120,
362121,
362122,
362123,
362124,
362126,
362127,
362128,
},
["Pasos sísmicos"] = {
362129,
362130,
362131,
369883,
393394,
393395,
393397,
393399,
},
["Refugio de ánima"] = {
362133,
362134,
362270,
364869,
364870,
364897,
364899,
},
["Golpes corruptos"] = {
362136,
362171,
362184,
364190,
},
["Herida corrupta"] = {
362137,
362138,
362172,
},
["Lanza desgarradora"] = {
362139,
362150,
362188,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
},
["Tacos con pinchos"] = {
362141,
},
["Blocker Aura: Ability 2 (Dirt) [DNT]"] = {
362142,
},
["Blocker Aura: Ability 3 (Dirt) [DNT]"] = {
362143,
},
["Blocker Aura: Ability 4 (Dirt) [DNT]"] = {
362144,
},
["Blocker Aura: Ability 5 (Dirt) [DNT]"] = {
362145,
},
["Blocker Aura: Ability 6 (Dirt) [DNT]"] = {
362146,
},
["Autoridad indiscutible"] = {
362147,
362159,
362160,
364024,
364025,
364028,
},
["Mano amiga"] = {
362148,
413237,
},
["Falange ascendida"] = {
362149,
},
["Recordatorio doloroso"] = {
362151,
},
["Maestría de las Sombras"] = {
362152,
},
["[DNT] Corpse Catcher Marker"] = {
362153,
},
["Tromba de duda"] = {
362155,
362156,
362157,
},
["Maestría en la descomposición"] = {
362158,
},
["Sistema de colegas"] = {
362167,
},
["Embate de expulsión"] = {
362168,
362175,
},
["Indumentaria: placa de batalla de Cresta Cuervo"] = {
362169,
},
["Initial Monk"] = {
362170,
},
["Monóculo de Jeb"] = {
362176,
},
["Tiza de agarre incansable"] = {
362185,
},
["[DNT] Ping Orb"] = {
362187,
362199,
},
["Gancho automático"] = {
362191,
367105,
},
["Desgracia implacable"] = {
362192,
},
["Poción de escudo"] = {
362197,
372010,
},
["Perforado"] = {
362200,
},
["[DNT] Cancel Orbs"] = {
362203,
},
["Fusión de poder"] = {
362204,
},
["La Singularidad"] = {
362207,
362213,
363634,
363773,
365667,
},
["¡Vomsalto!"] = {
362209,
362210,
362215,
},
["Iniciar las misiones de la fase 8 del capítulo 4"] = {
362223,
},
["Aura de invocar a Jaina"] = {
362225,
},
["Aura de invocar a Thrall"] = {
362226,
},
["Puerta demoníaca"] = {
362227,
1264230,
1264231,
1264264,
1264266,
},
["Invocar a Derviche"] = {
362229,
362230,
369730,
},
["Invocar a Tethalash"] = {
362259,
362260,
},
["Invocar a Nethalan"] = {
362262,
362263,
},
["Radiación de cuásar"] = {
362271,
362272,
362273,
362274,
},
["Colapso celestial"] = {
362275,
},
["Transformación de anfitrión lascivo"] = {
362286,
},
["Temblor imbuido"] = {
362287,
362288,
363964,
},
["Semana 8 de las claves"] = {
362290,
},
["Expulsión geoimbuida"] = {
362291,
362292,
362294,
},
["Semana 1 de las claves"] = {
362295,
},
["Semana 2 de las claves"] = {
362296,
},
["Semana 3 de las claves"] = {
362299,
},
["Semana 4 de las claves"] = {
362300,
},
["Semana 5 de las claves"] = {
362301,
},
["Transformación de dueño de la noche"] = {
362302,
},
["[DNT] Summon Overgrowth"] = {
362303,
},
["Semana 6 de las claves"] = {
362304,
},
["Semana 7 de las claves"] = {
362305,
},
["Desactivar barrera: este"] = {
362306,
},
["[DNT] Interact Console - Effects"] = {
362307,
},
["JDP - Test - ScreenEffect"] = {
362311,
},
["[DNT] Enable Energize Orb Extra Button"] = {
362322,
},
["Potenciar orbe"] = {
362323,
},
["Transformación de consorte entusiasta"] = {
362324,
},
["Florecimiento de la Devorapecados"] = {
362328,
362329,
},
["[DNT] KCtP: Orb Energized"] = {
362330,
},
["pscar test trinket"] = {
362332,
},
["Fuerza geoimbuida"] = {
362333,
},
["Fragmento de duda"] = {
362334,
362339,
},
["Tótem geometálico"] = {
362338,
},
["Conducto de supresión"] = {
362341,
},
["Carga de duda"] = {
362343,
},
["Modificar escala +100%"] = {
362346,
},
["Arma entorpecedora"] = {
362353,
},
["[DNT] Energized Orb A VFX"] = {
362356,
},
["Cosmic Energy Pool R10 (DNT)"] = {
362358,
},
["Cosmic Energy Pool R12 (DNT)"] = {
362359,
},
["[DNT] Energized Orb B VFX"] = {
362360,
},
["[DNT] Energized Orb C VFX"] = {
362364,
},
["[DNT] Energized Orb D VFX"] = {
362365,
},
["Desaparición de objetos de botín"] = {
362366,
381612,
},
["Radiación eterna"] = {
362382,
362384,
364701,
},
["Manifestar cosmos"] = {
362390,
},
["Lluvia de desesperación"] = {
362391,
362392,
362393,
362394,
362395,
362396,
},
["Compulsión"] = {
362397,
367198,
368732,
},
["Portal de los Especuladores de Firim"] = {
362398,
362443,
362446,
},
["Reflejo exacto de alma perdida"] = {
362402,
},
["Energía de alma"] = {
362404,
},
["Agonía del Rey está hambrienta"] = {
362405,
362406,
362407,
},
["Antumbra erosiva"] = {
362416,
362417,
362429,
},
["Fragmento de alma cosmético"] = {
362421,
},
["[DNT] Poco Scanning"] = {
362423,
},
["Recuperar fragmento de alma"] = {
362424,
1305798,
},
["Soul Shard Area Trigger"] = {
362425,
},
["Disolución de materia"] = {
362430,
362440,
364881,
366805,
},
["Talentos"] = {
362431,
},
["Barrera colapsada"] = {
362432,
},
["[DNT] Spells Equipped Counter - Offensive"] = {
362442,
},
["Transcribiendo"] = {
362450,
},
["Ping - Eye"] = {
362451,
},
["[DNT] Voice Glyph A"] = {
362452,
},
["Orbs Absorbed (DNT)"] = {
362454,
},
["Beneficio (AdE)"] = {
362455,
362571,
362756,
362758,
},
["[DNT] Voice Glyph B"] = {
362457,
},
["[DNT] Voice Glyph C"] = {
362458,
},
["[DNT] Voice Glyph D"] = {
362459,
},
["[DNT] Voice Glyph E"] = {
362460,
},
["[DNT] Voice Glyph F"] = {
362461,
},
["[DNT] Fallen Automa"] = {
362463,
},
["[DNT] Channel Domination"] = {
362464,
362465,
363390,
},
["[DNT] Domination Shaping"] = {
362466,
},
["Mirror Image Spawn (Ignore Phase Shift)"] = {
362473,
},
["Mirror Image (Ignore Phase Shift)"] = {
362474,
},
["Regresar a tu recipiente"] = {
362476,
},
["Detonación potenciada"] = {
362487,
},
["Mina castigadora potenciada"] = {
362488,
362489,
},
["Shade Phase Spawn Visual Cosmetics"] = {
362490,
},
["Invocar a Plumaliviana"] = {
362491,
},
["Cosméticos de clima sombrío"] = {
362493,
},
["Ceremonia de aparición de sombra"] = {
362496,
362497,
362500,
},
["Potencia crítica"] = {
362498,
},
["Teleport (INTERNAL)"] = {
362502,
362519,
362522,
},
["Flight (DNT)"] = {
362503,
362520,
362523,
},
["Yugo de la Dominación"] = {
362505,
365216,
365717,
365720,
365721,
369125,
},
["[DNT] Player Left Circle"] = {
362508,
},
["Cancelar a Plumaliviana"] = {
362509,
},
["[DNT] Enemy Entered Circle"] = {
362511,
},
["Consola de conocimiento: beneficio - Activador de área visual"] = {
362512,
},
["Aura de rampa de destrucción"] = {
362513,
},
["Parada forzada"] = {
362515,
362516,
},
["Kodah abrumado"] = {
362517,
},
["[DNT] Ping Firim"] = {
362518,
},
["[DNT] Remove Feared"] = {
362526,
},
["[DNT] Exit ZM"] = {
362527,
},
["Desactivar barrera: oeste"] = {
362528,
},
["Desactivar barrera: sur"] = {
362529,
},
["[DNT] Death Aura"] = {
362531,
},
["Primus Arrangement Locus Visual (DNT)"] = {
362533,
},
["Primus Arrangement Locus Gained - Player [DNT]"] = {
362536,
},
["Krav'rel to Azure Archives (DNT)"] = {
362544,
},
["Azure Archives to Camp Antonidas  (DNT)"] = {
362553,
},
["[DNT] Clear Tracking Quest"] = {
362557,
443555,
1232810,
1257020,
},
["[DNT] Tracking Quest Cover"] = {
362558,
},
["Poder progresivo"] = {
362560,
},
["\"We are Leaving\" Exit Trigger"] = {
362561,
},
["Floritura de pluma"] = {
362562,
362594,
},
["[DNT] Attuning"] = {
362563,
362564,
},
["Babas excesivas"] = {
362572,
},
["Peñasco"] = {
362573,
362586,
390619,
431264,
},
["[DNT] Fallen Mawsworn"] = {
362575,
},
["Bombing Run (DNT)"] = {
362577,
},
["Cosmético: en pie, 0%"] = {
362578,
},
["[DNT] Progenitor Defense Orb"] = {
362580,
},
["[DNT] Progenitor Defense Bolt"] = {
362583,
},
["Oscuridad aglomerada"] = {
362585,
},
["[DNT] Opening Portal"] = {
362588,
},
["Kalthraz Fortress to Azure Archives (DNT)"] = {
362589,
},
["Ecos de Stratholme"] = {
362593,
362609,
362764,
362765,
362767,
364034,
364036,
364037,
364072,
},
["[DNT] Summon Trap"] = {
362598,
411731,
},
["Aumento de velocidad de Poc"] = {
362600,
},
["Ride Gargoyle [DNT]"] = {
362602,
366774,
},
["Usar catalizador de creación"] = {
362606,
},
["Interior Locus Formation Gained - Player [DNT]"] = {
362607,
},
["Cambio de enclave"] = {
362608,
362642,
362648,
362676,
362677,
362678,
362679,
362680,
363385,
363474,
363507,
364413,
366839,
367289,
},
["Precursión"] = {
362611,
363693,
368178,
},
["Espada magna de visiones melancólicas"] = {
362616,
},
["Mina de proximidad de esencia efímera"] = {
362619,
362959,
},
["Jefe del mundo"] = {
362621,
372891,
372892,
372893,
372894,
372895,
372896,
},
["Manifestar mota"] = {
362624,
},
["Auravera"] = {
362627,
364872,
364875,
},
["Desfacedor"] = {
362629,
},
["Sobrevuelo de Kalecgos"] = {
362630,
},
["[DNT] Nesting Hawks Participation Aura"] = {
362632,
},
["[DNT] KC: Grant Talk Credit Exile"] = {
362635,
},
["[DNT] KC: Periodically Trigger KC"] = {
362636,
},
["Avidez"] = {
362637,
},
["Reliquia robada"] = {
362638,
},
["Invocar arquetipo de la satisfacción"] = {
362640,
},
["Teleport to Platform 1 (DNT)"] = {
362641,
},
["Teleport to Platform 2 (DNT)"] = {
362645,
},
["Secundus Arrangement Locus Gained - Player [DNT]"] = {
362646,
},
["Secundus Arrangement Locus Visual (DNT)"] = {
362647,
},
["Fuga Cósmica"] = {
362650,
},
["Absorbiendo energía Cósmica"] = {
362651,
},
["Intención"] = {
362652,
},
["Lanzar lepórido"] = {
362655,
},
["[DNT] Grab Bunny"] = {
362656,
},
["[DNT] Exile Name Change"] = {
362658,
},
["Cambio de alineación"] = {
362659,
},
["[DNT] Energizing Aura"] = {
362660,
},
["Teleport to Platform 3 (DNT)"] = {
362662,
},
["Teleport to Platform 4 (DNT)"] = {
362663,
},
["Teleport to Platform 5 (DNT)"] = {
362664,
},
["Teleport to Platform 6 (DNT)"] = {
362665,
},
["Teleport to Starting Chamber (DNT)"] = {
362666,
},
["Tertius Arrangement Locus Gained - Player [DNT]"] = {
362667,
},
["Quartus Arrangement Locus Gained - Player [DNT]"] = {
362668,
},
["Quintus Arrangement Locus Gained - Player [DNT]"] = {
362669,
},
["Ultimus Arrangement Locus Gained - Player [DNT]"] = {
362670,
},
["Tertius Arrangement Locus Visual (DNT)"] = {
362671,
},
["[DNT] Flag Tracking Quest - Exile Name Change"] = {
362672,
},
["Quartus Arrangement Locus Visual (DNT)"] = {
362673,
},
["Quintus Arrangement Locus Visual (DNT)"] = {
362674,
},
["Ultimus Arrangement Locus Visual (DNT)"] = {
362675,
},
["Ride Progenitor Orb One  (DNT)"] = {
362686,
},
["Add Aura Stacks - Progenitor Power + 12 (DNT)"] = {
362687,
},
["Add Aura Stacks - Progenitor Power +8 (TAP LIST) [DNT]"] = {
362688,
},
["Add Aura Stacks - Progenitor Power +5 (TAP LIST) [DNT]"] = {
362689,
},
["Fragmentos de agujero de gusano"] = {
362690,
362691,
362693,
},
["Agujero de gusano interdimensional"] = {
362692,
362733,
362734,
362760,
362762,
363167,
363168,
363169,
363170,
363599,
363601,
363602,
363604,
364307,
364387,
364388,
364389,
364390,
364669,
},
["Esencia efímera fúngica"] = {
362694,
},
["Celeridad efímera"] = {
362695,
},
["Summon Summon Energy Orb [DNT]"] = {
362696,
},
["Missile: Summon Cosmic Energy Orb [DNT]"] = {
362697,
},
["No Combat Credit [DNT]"] = {
362698,
},
["Resolución de Gladiador"] = {
362699,
366220,
366221,
366236,
},
["Ping Orb [DNT]"] = {
362703,
},
["Add Aura Stacks - Progenitor Power + 1 (AOE) (DNT)"] = {
362704,
},
["[DND] Cancel Pet Upgrades - Mount"] = {
362707,
},
["Corrutinas agresivas"] = {
362708,
365520,
},
["Hacer de observador"] = {
362709,
},
["Barrido en arco"] = {
362710,
},
["[DND] Cancel Pet Upgrades - Aggressive Coroutines"] = {
362713,
},
["Girar ciclo"] = {
362715,
362716,
},
["[DNT] Phase: Exile Not Battling Devourers"] = {
362718,
},
["Cosmético visual de fantasma"] = {
362719,
368977,
369016,
370833,
},
["Observar anterior"] = {
362720,
},
["Observar siguiente"] = {
362722,
},
["Area Trigger: Cosmic Leak [DNT]"] = {
362724,
366265,
},
["Energías en colisión"] = {
362726,
},
["Fallecimiento gemebundo"] = {
362727,
},
["Aura de caída segura"] = {
362728,
},
["[PH] Reset Pet Upgrades - Action Set Trigger"] = {
362729,
},
["Agujero de gusano interdimensional de B a A"] = {
362735,
363603,
},
["[DNT] Hungry Hawk Active Aura"] = {
362736,
},
["[DNT] Ping Wasps"] = {
362737,
},
["Pre-Prod Scene (DNT)"] = {
362742,
},
["[DNT] Eating"] = {
362744,
1277477,
},
["[DNT] Ping: Pause Position"] = {
362745,
},
["Error de canalización"] = {
362747,
},
["Elemental Cósmico"] = {
362748,
},
["Suspensión regenerativa"] = {
362751,
},
["Visita a Azurathel en el Cráter Hiendetormenta"] = {
362752,
},
["Injured (DNT)"] = {
362755,
},
["Conocimiento acelerado"] = {
362757,
},
["Conocimiento poderoso"] = {
362759,
369008,
},
["Agujero de gusano interdimensional de A a B"] = {
362761,
363600,
},
["Visual de desaparición de alma"] = {
362766,
},
["Eyección de taquiones"] = {
362768,
362769,
},
["Resolución maníaca"] = {
362780,
},
["La defensa de Pocopoc"] = {
362784,
362865,
},
["Idioma verbal II"] = {
362785,
362786,
},
["Aurélido colosal derrotado"] = {
362787,
362788,
},
["Interact (Summon Pocopoc) [DNT]"] = {
362789,
},
["Idioma glífico II"] = {
362790,
},
["Interfaz de idioma I"] = {
362791,
},
["Interfaz de idioma II"] = {
362792,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Haz central"] = {
362794,
},
["[DNT] Sand Disturbance"] = {
362796,
},
["Radiación Cósmica"] = {
362797,
362798,
364977,
1224401,
1228367,
1228368,
1232894,
1232895,
1237775,
1237776,
1239403,
1260766,
1260771,
1260777,
1260779,
1260781,
1260786,
1260814,
},
["Glifo de traslado"] = {
362801,
362802,
362803,
362833,
362834,
362835,
},
["Maw Blast Periodic (DNT)"] = {
362808,
},
["Pocodisparo"] = {
362809,
362812,
363384,
363387,
365198,
},
["Llave oculta"] = {
362810,
362813,
362816,
},
["Pocoexplosión"] = {
362811,
},
["Set Vignette Record Script Data (DNT)"] = {
362814,
},
["Credit - Ingress Phase Placed [DNT]"] = {
362815,
},
["Set Vignette Record (DNT)"] = {
362817,
},
["¡Pocobum!"] = {
362818,
363684,
},
["Pocoprotección"] = {
362821,
},
["Channel from Player to Door Bunny (DNT)"] = {
362822,
},
["Desbloqueado 01"] = {
362823,
},
["Desbloqueado 02"] = {
362824,
},
["Desbloqueado 03"] = {
362825,
},
["Aura 01 [DNT]"] = {
362826,
},
["Aura 02 [DNT]"] = {
362827,
},
["Aura 03 [DNT]"] = {
362828,
},
["Teleport to Out of Vessel Chamber (DNT)"] = {
362829,
},
["Channel from Pocopoc to Vessel (DNT)"] = {
362830,
},
["Pocopoc Activates Vessel [DNT]"] = {
362831,
},
["Cancel Aura Stacks - Progenitor Power - 99 (DNT)"] = {
362832,
},
["Explosión masiva"] = {
362836,
363527,
363531,
363533,
},
["Explosiones de falla fisuradoras"] = {
362838,
362839,
362840,
362842,
362846,
363631,
363691,
365615,
365617,
},
["Visual: Cosmic Leak [DNT]"] = {
362845,
},
["Estadísticas de JcJ - Plantilla de est. de especialización - Todas las esp. (torre de magos)"] = {
362847,
},
["Pocopoc Preview [DNT]"] = {
362848,
},
["Nova de chispas de hiperluz"] = {
362849,
362850,
363718,
363719,
370026,
},
["[DND] Override Spell - Spider Ability Rank 00"] = {
362852,
},
["[DNT] Ping: Comment"] = {
362854,
362856,
},
["Ambience Return (DNT)"] = {
362855,
},
["Ecos de Andorhal"] = {
362863,
362864,
363025,
363026,
},
["[DNT] Progenitor Energy Zap"] = {
362866,
},
["Brillo místico"] = {
362867,
},
["Exit (Fail) [DNT]"] = {
362869,
},
["[DNT] Ping Birds"] = {
362871,
384728,
432665,
1225002,
1236698,
},
["[DNT] Unstable Progenitor Energy"] = {
362872,
},
["Compresión del tiempo"] = {
362874,
362877,
},
["Can Have Elder Ara Guardian Outside Provis Esper [DNT]"] = {
362875,
},
["Ping Elder Ara Guardian [DNT]"] = {
362886,
},
["Oracle Missile (DNT)"] = {
362889,
},
["[DND] Override Spell - snail Ability Rank 00"] = {
362896,
},
["Portal del Prelado"] = {
362901,
},
["Open Catalyst Wards Door [DNT]"] = {
362902,
},
["Viajar al Círculo del Destino"] = {
362903,
},
["Comprobación de 100 p. de energía de conservador"] = {
362906,
},
["Barra de energía de conservador"] = {
362907,
},
["Cosmético de conservador de hiperluz"] = {
362908,
364027,
},
["Invocar arrastrapiés"] = {
362917,
},
["Cancelar maestro de vermis de ánima"] = {
362925,
},
["Despawn All Summons [DNT]"] = {
362927,
},
["Start RTC: Boss Arrives [DNT]"] = {
362929,
},
["End RTC: Boss Arrives [DNT]"] = {
362930,
},
["Huida de Pocopoc"] = {
362933,
362954,
},
["Conservadores de hiperluz"] = {
362937,
362949,
363252,
363576,
363595,
},
["[DND] Override Spell - Beetle Ability Rank 00"] = {
362938,
},
["Columna espinosa"] = {
362939,
},
["Is On Peak [DNT]"] = {
362950,
},
["[DND] Override Spell - Elemental Ability Rank 00"] = {
362953,
},
["[DNT] Carry Orb through Barrier"] = {
362958,
},
["Regeneración del infinito"] = {
362961,
},
["[DNT] Ping local Enemies"] = {
362964,
1232604,
1233421,
},
["Llevando orbe Cósmico"] = {
362966,
},
["Blocker: Can Get Credit [DNT]"] = {
362967,
},
["Turn-In Orb [DNT]"] = {
362968,
363007,
},
["Lightning Pools Visual"] = {
362971,
},
["Trigger Scene"] = {
362972,
362981,
},
["Rastreo de vermis"] = {
362974,
},
["Rastreo de Pelagos"] = {
362975,
},
["Maestría: Matagigantes"] = {
362980,
},
["¡Paralizado!"] = {
362983,
},
["Machaque del infinito"] = {
362984,
362985,
362992,
},
["[DND] Supportive Coroutine Engaged"] = {
362987,
},
["Luz restauradora"] = {
362990,
362991,
},
["Corrutinas de apoyo activadas"] = {
362993,
},
["[DND] Power Bar  - Aura - Supportive Coroutine"] = {
362996,
},
["Summon Orb [DNT]"] = {
362997,
367251,
},
["[DND] Cancel Pet Upgrades - Supportive Coroutine"] = {
362998,
},
["Oracle Missile To Ground (DNT)"] = {
362999,
},
["Ping Corpses [DNT]"] = {
363001,
},
["Oracle Awakens (DNT)"] = {
363002,
},
["Inmunidad a la parálisis"] = {
363003,
},
["[DNT] Delay for Immunity"] = {
363004,
},
["Kill Credit: Done!"] = {
363008,
},
["Bebiendo poción de progenitor"] = {
363010,
},
["Dropping Stuff [DNT]"] = {
363012,
},
["Exceso infinito"] = {
363013,
},
["Acercarse a la reliquia"] = {
363014,
},
["Wasps Everywhere [DNT]"] = {
363015,
},
["Ground Opens Up [DNT]"] = {
363016,
},
["Progenitor Drip [DNT]"] = {
363017,
},
["Zarpas necróticas"] = {
363019,
363020,
364329,
365437,
365438,
},
["Volver a Agonía del Rey"] = {
363021,
363022,
},
["Ceremonia de desaparición de sombra"] = {
363023,
},
["Detonación necrótica"] = {
363024,
},
["Descifrar reliquia"] = {
363034,
363139,
363258,
363575,
363594,
363961,
365577,
367711,
},
["Tethos Summon [DNT]"] = {
363035,
},
["Celo efímero"] = {
363036,
363037,
363100,
363101,
363111,
},
["Creando piedra angular"] = {
363038,
},
["Trigger Next Phase"] = {
363039,
443486,
},
["Brebaje caído"] = {
363041,
},
["Resguardo enredado"] = {
363042,
364354,
},
["Aura de seguimiento de minijuego de catalizador de creación"] = {
363043,
},
["Elaboración de piedra angular fallida"] = {
363050,
},
["Presionar pieza A"] = {
363051,
},
["Presionar pieza B"] = {
363052,
},
["Presionar pieza C"] = {
363053,
},
["Presionar pieza D"] = {
363054,
},
["Pieza de presión E"] = {
363055,
},
["Presionar pieza F"] = {
363056,
},
["Trigger Remove Tile A"] = {
363059,
},
["Trigger Remove Tile B"] = {
363060,
},
["Trigger Remove Tile C"] = {
363061,
},
["Trigger Remove Tile D"] = {
363062,
},
["Trigger Remove Tile E"] = {
363063,
},
["Trigger Remove Tile F"] = {
363065,
},
["Eliminar acumulación de aura de seguimiento de minijuego de catalizador de creación"] = {
363067,
},
["Presionando"] = {
363070,
367027,
367030,
367031,
367032,
},
["[DNT] AIcast Start Q4 Convo"] = {
363072,
},
["Contra de movilidad"] = {
363074,
},
["Contra defensiva"] = {
363076,
},
["[DNT] Spells Equipped Counter - Utility"] = {
363078,
},
["[DNT] Dragonsmeet to Emerald Gardens"] = {
363083,
},
["Torturador lóbrego"] = {
363086,
},
["Add Aura Stacks - Progenitor Power +1 (TAP LIST) [DNT]"] = {
363087,
},
["Cambio Cósmico"] = {
363088,
363090,
369005,
},
["Montar a Scorxia"] = {
363089,
},
["Invocar a Scorxia"] = {
363097,
},
["Reminiscencia: contraataque"] = {
363098,
},
["Nascence Attendant Ride (DNT)"] = {
363102,
363103,
},
["Nave"] = {
363104,
428758,
431964,
431965,
436030,
436114,
446187,
446546,
449772,
449790,
449791,
450457,
453376,
453847,
453849,
454344,
455589,
460140,
460142,
460221,
460222,
},
["Nascence Attendant Ride Cancel (DNT)"] = {
363105,
},
["Ejecutor celestial"] = {
363108,
363109,
363110,
},
["Supernova de génesis"] = {
363112,
363114,
},
["Kbato"] = {
363113,
363918,
},
["Campo de materia inestable"] = {
363115,
365563,
371168,
},
["Resolución escrupulosa de Gladiador"] = {
363117,
},
["Escape primordial"] = {
363118,
363119,
},
["Resolución resonante de Gladiador"] = {
363121,
},
["Fisura devoradora"] = {
363122,
},
["[DNT] Check for Paralyzed"] = {
363127,
},
["Nuclearizado"] = {
363131,
364945,
},
["Rata de Las Fauces Garra de Ébano colosal"] = {
363136,
},
["Fase 1 completada"] = {
363137,
},
["La Cicatriz Muerta"] = {
363138,
363140,
363180,
363187,
363188,
363189,
363190,
363192,
363193,
363196,
},
["Comprobación de 100 p. de energía de Xy'Mox"] = {
363141,
},
["Acercarse a la reliquia 1"] = {
363142,
},
["Dilatación ligera"] = {
363143,
},
["Dilatación mediana"] = {
363144,
},
["Dilatación potente"] = {
363145,
},
["Reminiscencia del Cráter Hiendetormenta"] = {
363146,
},
["Prueba de ataque de mayal"] = {
363147,
},
["Esfera de contención"] = {
363148,
363155,
},
["Invocar orbe de progenitor"] = {
363149,
363150,
},
["Checking Orb [DNT]"] = {
363151,
},
["Checking Orb (Return) [DNT]"] = {
363156,
},
["Cosmic Energy Visual (DNT)"] = {
363157,
},
["Ride Orb Interaction (DNT)"] = {
363160,
},
["Ejected from Progenitor Orb (DNT)"] = {
363161,
},
["Ride Progenitor Orb 2 (DNT)"] = {
363162,
},
["[DNT] Apply Customization"] = {
363163,
},
["Salto de esfera 1"] = {
363166,
},
["Maestro de salto de esfera"] = {
363171,
},
["Mecanismo del olvido"] = {
363174,
},
["Llamada del olvido"] = {
363175,
},
["Aparición de sombra de Las Fauces"] = {
363176,
},
["Rata de Las Fauces pellejo umbrío colosal"] = {
363178,
},
["Grito de los condenados"] = {
363179,
},
["Vengador (potenciado)"] = {
363181,
},
["Aura de carroña"] = {
363184,
},
["Claustrofóbico (potenciado)"] = {
363185,
},
["Rampa de Grito de los condenados"] = {
363197,
},
["Refuerzo: orden (potenciado)"] = {
363202,
},
["Refuerzo: conductos de fatalidad (potenciado)"] = {
363206,
},
["Apoyo (potenciado)"] = {
363208,
},
["Endurecido (potenciado)"] = {
363212,
},
["Refuerzo: seguidor de Klontzas (potenciado)"] = {
363215,
},
["A cal y canto (potenciado)"] = {
363218,
},
["Furibundo (potenciado)"] = {
363219,
},
["Establecer intermedio de diseño de planta"] = {
363221,
},
["Refuerzo: reflectante (potenciado)"] = {
363224,
},
["Poder sobrenatural (potenciado)"] = {
363226,
},
["Tanatofobia (potenciado)"] = {
363227,
},
["Sombras terroríficas"] = {
363232,
363235,
},
["[DNT] Set Values"] = {
363234,
},
["Trucos y trampas (potenciado)"] = {
363237,
},
["Magia perversa (potenciado)"] = {
363238,
},
["Fuerza retorcida (potenciado)"] = {
363240,
},
["Refuerzo: imparable (potenciado)"] = {
363244,
},
["Imparable (potenciado)"] = {
363247,
},
["Condena volátil (potenciado)"] = {
363248,
},
["Vombamochila"] = {
363255,
},
["Invocar a Saezurah"] = {
363260,
363261,
},
["Invocar a Firim"] = {
363262,
363263,
},
["Broken Shore Scene [DNT]"] = {
363268,
},
["Teletransporte temporal a la Costa Abrupta"] = {
363271,
},
["Teletransporte temporal a la Confluencia Temporal"] = {
363277,
},
["Teletransporte temporal a la Azmerloth"] = {
363280,
},
["Disipando corrupción"] = {
363283,
363284,
},
["[DNT] Low Progenitor Energy"] = {
363286,
},
["Espectadores"] = {
363287,
},
["Channel Pocopoc to Nascence Attendant Vehicle (DNT)"] = {
363288,
},
["Attendant Vehicle Found - Ping Pocopoc (DNT)"] = {
363289,
},
["Dentro del círculo"] = {
363290,
},
["On 1st Platform (DNT)"] = {
363291,
},
["Cancel On Third Platform (DNT)"] = {
363292,
},
["Machacador de roca"] = {
363293,
363294,
},
["Ping Rubble - Locus Shift  (DNT)"] = {
363295,
},
["Teletransporte temporal a las Guerras Gnoll"] = {
363296,
},
["Rata de Las Fauces trituraalmas colosal"] = {
363297,
},
["Constelar"] = {
363298,
363629,
363869,
363870,
363871,
365277,
365282,
365286,
365552,
367273,
},
["Motor de eternidad"] = {
363300,
363340,
363407,
363954,
368046,
368146,
368540,
368542,
368965,
},
["[DNT] Remove Aura"] = {
363308,
1222870,
1293796,
},
["[DNT] Cancel Summons and Debuffs"] = {
363309,
},
["Sigilo misterioso"] = {
363311,
363345,
363347,
363348,
},
["[DNT] Ping Summon"] = {
363312,
415786,
444809,
444814,
1249103,
1249150,
1249275,
1249289,
},
["Summon"] = {
363313,
},
["Roped Bird [DNT]"] = {
363314,
},
["[DNT] Console 1 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363316,
},
["Credit - Ingress Fragment 1 Acquired  [DNT]"] = {
363317,
},
["Credit - Ingress Fragment 2 Acquired  [DNT]"] = {
363318,
},
["Credit - Ingress Fragment 3 Acquired  [DNT]"] = {
363319,
},
["[DNT] Console 1 - Cypher No Longer Detected - Reopen Console"] = {
363320,
},
["Ping Rubble - Transport Symbol  (DNT)"] = {
363321,
},
["Ping Rubble - Ingress Phrase  (DNT)"] = {
363322,
},
["Clave activa"] = {
363326,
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
363429,
363430,
364311,
},
["Agarre inquebrantable"] = {
363332,
370718,
},
["Criatura"] = {
363335,
},
["Favor de Azeroth"] = {
363337,
363338,
363339,
},
["[DNT] Console 2 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363341,
},
["[DNT] Console 2 - Cypher No Longer Detected - Reopen Console"] = {
363342,
},
["Pocopoc elegante"] = {
363346,
366698,
},
["Carga sombría"] = {
363353,
389652,
389655,
},
["Activador de favor de Azeroth"] = {
363354,
},
["Desalineación de protoforma"] = {
363356,
},
["Conjurar esquema de protoforma"] = {
363357,
},
["[DNT] Console 1 - Cypher Detected - Inform Master Controller"] = {
363358,
},
["[DNT] Console 2 - Cypher Detected - Inform Master Controller"] = {
363359,
},
["Desafío completado"] = {
363360,
363361,
363362,
363363,
363364,
363365,
363367,
363368,
363369,
363370,
363371,
363372,
},
["Marcar nido"] = {
363373,
363383,
},
["Aspirando"] = {
363374,
},
["Pasajero guardián"] = {
363376,
364273,
},
["[DNT] High Progenitor Energy"] = {
363378,
},
["[DND] Cancel Auras"] = {
363380,
},
["Conjurar esquema de protovida"] = {
363382,
},
["Modo defensivo"] = {
363392,
},
["Convertir esquema"] = {
363393,
},
["Colisión creciente"] = {
363394,
},
["Embate discordante"] = {
363396,
},
["[DNT] Teleporter"] = {
363398,
},
["Forjas de progenitor"] = {
363404,
},
["Asalto ártico"] = {
363411,
364383,
364384,
456230,
},
["Anillos de predecesor"] = {
363412,
364393,
364394,
364395,
364465,
365467,
365593,
365603,
365607,
},
["Anillos de génesis"] = {
363413,
363418,
363419,
363520,
363662,
364385,
364604,
365468,
365606,
365609,
365610,
365618,
365619,
365711,
366754,
368892,
},
["Armazón fractal"] = {
363414,
364229,
368671,
},
["Energía fractal"] = {
363415,
363416,
},
["[DNT] Death Ping Boss"] = {
363417,
376731,
},
["[DNT] I Know Console 1 is Deactivated"] = {
363421,
},
["[DNT] I Know Wall Is Active"] = {
363422,
},
["[DNT] Energy Wall - Maintain Area Trigger for Active Wall Gossip"] = {
363423,
},
["[DNT] I Know Console 2 is Deactivated"] = {
363424,
},
["Una tarea sencilla"] = {
363425,
},
["Vela apagada"] = {
363427,
},
["Haz efímero"] = {
363431,
363514,
363515,
363516,
},
["Checking Golden Orb [DNT]"] = {
363432,
},
["Interferencia temporal"] = {
363434,
},
["Invocar vespoide"] = {
363436,
},
["Checking Golden Orb (Return) [DNT]"] = {
363437,
},
["Sombrero de Poc"] = {
363442,
},
["Activador general 22"] = {
363443,
},
["Activar prueba de fase de apoyo"] = {
363444,
},
["Poc Test"] = {
363445,
},
["Teletransporte temporal a la guerra del Mar de Dunas"] = {
363446,
},
["Cubierto de avispas"] = {
363450,
363452,
363454,
363459,
363461,
363473,
},
["Forja de protovida"] = {
363451,
},
["Teletransporte temporal a las Guerras Trols"] = {
363453,
},
["Teletransporte temporal a la Revolución Pandaren"] = {
363455,
},
["Desactivar salto"] = {
363456,
},
["Teletransporte a: Jefe de la muralla"] = {
363457,
},
["Teletransporte temporal al Imperio Negro"] = {
363458,
413931,
},
["Teletransporte a: Dausegne"] = {
363460,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["Teletransporte a: Consejo de la Muerte"] = {
363463,
},
["Teletransporte a: Lihuvim"] = {
363464,
},
["Teletransporte a: Skolex"] = {
363465,
},
["Núcleo pequeño"] = {
363467,
363468,
},
["Sombra viviente"] = {
363469,
363574,
363578,
368101,
373381,
373383,
373384,
1221230,
},
["Missile Delayed AoE Test"] = {
363470,
363472,
},
["Núcleo dominado"] = {
363476,
363551,
363553,
365632,
},
["Teletransporte a: Artificiero Xy'Mox"] = {
363477,
},
["Resonador de Gladiador"] = {
363481,
363489,
363491,
370037,
},
["Coger las riendas"] = {
363482,
363487,
363488,
363511,
366652,
368703,
368704,
},
["La élite del cártel"] = {
363485,
},
["Teletransporte a: Halondrus"] = {
363493,
},
["Hasta el amanecer"] = {
363494,
},
["Encarnación efímera"] = {
363495,
},
["Alineador del arquitecto"] = {
363496,
363789,
363793,
},
["Infusión umbría"] = {
363497,
},
["Hoz del león"] = {
363498,
363830,
},
["Teletransporte a: Anduin"] = {
363499,
},
["Avalancha ígnea"] = {
363500,
363508,
364476,
365199,
383634,
383637,
424343,
},
["Teletransporte a: Zovaal"] = {
363501,
},
["Teletransporte a: Señores del Terror"] = {
363504,
},
["Teletransporte a: Rygelon"] = {
363505,
},
["Disposición del Enclave Interior"] = {
363509,
},
["Maestría: la Protectora"] = {
363510,
},
["Materia inestable"] = {
363517,
363518,
365278,
366160,
366607,
368492,
},
["Barrera lumínica"] = {
363521,
443502,
1243968,
1243970,
1244014,
1304443,
},
["Égida eterna de Gladiador"] = {
363522,
},
["Creación maldita"] = {
363525,
},
["Embate de odio"] = {
363526,
363536,
},
["Establecer todos los pilones como dominados"] = {
363528,
},
["[DNT] Spike Ball Area Trigger"] = {
363529,
},
["Aplastado"] = {
363530,
441011,
1285405,
1285909,
1293730,
},
["Maldición devoradora de Gladiador"] = {
363532,
363581,
367746,
},
["Radiancia de protoforma"] = {
363537,
363538,
},
["Baluarte potenciado"] = {
363540,
363541,
411378,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian"] = {
363546,
369273,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 2"] = {
363547,
369272,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 3"] = {
363548,
369271,
},
["[DND] Ability 2 Aura"] = {
363549,
},
["Consola 01 activada"] = {
363550,
},
["Consola 02 activada"] = {
363552,
},
["Consola 03 activada"] = {
363554,
},
["Consola 04 activada"] = {
363555,
},
["Apagar consolas"] = {
363556,
},
["Rugido del León"] = {
363557,
363572,
},
["[DNT] Pretend Dead (Emerge Anim)"] = {
363559,
},
["Hora de la cosecha"] = {
363560,
363885,
363887,
364173,
364392,
367954,
},
["Desviar"] = {
363567,
},
["Trol"] = {
363568,
},
["[DND] Guardian Driver Enter"] = {
363570,
369491,
},
["[DNT] Blocked Chest Visual"] = {
363571,
367553,
},
["Descifradores Xy"] = {
363573,
363596,
},
["Jailer Moves Out Troops (DNT)"] = {
363577,
},
["[DND] Ability 3 Aura"] = {
363579,
},
["Contragolpe discordante"] = {
363580,
},
["Nos marchamos"] = {
363583,
363585,
},
["Teletransportador de progenitor"] = {
363584,
},
["Barrera de emergencia"] = {
363586,
},
["[DNT] Broker X - Maintain Area Trigger for Enter Cave/Area One Liner"] = {
363588,
},
["Vals de runa infinita"] = {
363590,
364197,
364399,
366008,
},
["Pelea"] = {
363591,
364667,
364668,
},
["Activador de tornado"] = {
363592,
364234,
364235,
364238,
364555,
364556,
},
["Antimateria inestable"] = {
363593,
363597,
363598,
365279,
},
["Consola activada"] = {
363605,
},
["Open Window: Explorer- Zip Line [DNT]"] = {
363606,
},
["Descarga de dominación"] = {
363607,
},
["Mota Cósmica"] = {
363612,
364337,
364338,
364564,
364566,
364586,
364599,
369695,
},
["Invocar vagarruinas forjado por la Luz"] = {
363613,
},
["[DNT] Initialize Customization"] = {
363614,
},
["Construction Done [DNT]"] = {
363615,
},
["[DNT] Random Glyph A"] = {
363616,
},
["Aparición de núcleo - Pequeño"] = {
363618,
363623,
365233,
},
["Haz de tirolina"] = {
363619,
},
["[DNT] Ping Vfx Bunny"] = {
363620,
},
["[DNT] Cancel Random Glyph Aura"] = {
363621,
},
["[DNT] Random Glyph B"] = {
363624,
},
["[DNT] Random Glyph C"] = {
363625,
},
["[DNT] Random Glyph D"] = {
363626,
},
["[DNT] Random Glyph E"] = {
363627,
},
["[DNT] Random Glyph F"] = {
363628,
},
["Asumir forma"] = {
363635,
363636,
363637,
363993,
366936,
},
["Trasladador ancestral"] = {
363638,
},
["Explosión de falla fisuradora"] = {
363639,
363643,
363651,
363692,
363694,
363695,
},
["Núcleo grande"] = {
363640,
363649,
},
["Aura de bloqueo de explosión de falla"] = {
363641,
},
["Actualizar configuración"] = {
363642,
},
["Aparición de núcleo - Grande"] = {
363645,
363647,
},
["Jailer's Attack on Zerith Mortis (DNT)"] = {
363654,
},
["Armonización de claves"] = {
363655,
},
["Tormento mental"] = {
363656,
366971,
},
["Aparición de núcleo - Inestable"] = {
363657,
363659,
367200,
},
["[DNT] Automa Nudged"] = {
363661,
},
["Frenesí asesino"] = {
363665,
363760,
364492,
1222698,
},
["Artimaña enfocada"] = {
363666,
364491,
},
["Bombardero loco"] = {
363667,
363805,
364490,
},
["Espíritu de tormenta"] = {
363668,
364473,
411100,
},
["Interact (Summon Zip Line Bunny) [DNT]"] = {
363670,
},
["Corazón de Fuego"] = {
363671,
364472,
364523,
460942,
},
["Sanar el alma"] = {
363672,
364470,
366779,
366780,
369064,
},
["Llegará el alba"] = {
363674,
364306,
364468,
364851,
},
["Propósito glorioso"] = {
363675,
364304,
364305,
},
["Energía deconstructiva"] = {
363676,
363795,
},
["Explosión deconstructiva"] = {
363681,
},
["Lucidez Arcana"] = {
363682,
363683,
363685,
364539,
},
["Embate de baba"] = {
363686,
363764,
413923,
413934,
464285,
464336,
},
["Drop Treasure [DNT]"] = {
363700,
},
["Bufónido paciente"] = {
363701,
365061,
},
["Prototipo de saltador"] = {
363703,
365062,
},
["Tesoro soltado"] = {
363705,
},
["Bufónido rojizo"] = {
363706,
365063,
},
["Diseño atormentado"] = {
363707,
363711,
363712,
363714,
},
["Vigorización vil"] = {
363713,
},
["Tormenta súbita"] = {
363716,
},
["Sobrecarga de los Distritos Catalizadores"] = {
363717,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["Tormento en bucle"] = {
363725,
363726,
},
["Conversación divina"] = {
363727,
},
["Té del gran brotar"] = {
363733,
},
["Potencial primordial"] = {
363734,
363911,
368686,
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
["Prontitud Cósmica"] = {
363739,
363741,
},
["Modify PE Timer [DNT]"] = {
363742,
},
["Tormentilla conjurada"] = {
363750,
373546,
},
["Modify PE Progress [DNT]"] = {
363751,
},
["Materializando..."] = {
363753,
473504,
},
["Channel: Lightning Storm [DNT]"] = {
363756,
386112,
419615,
},
["Channel: Water Orb [DNT]"] = {
363761,
},
["[DNT] Teleport Corpses"] = {
363762,
363763,
365863,
},
["Corrientes submarinas"] = {
363768,
363769,
363770,
},
["Soplos salvajes"] = {
363775,
363778,
},
["[DNT] Ongoing Boss"] = {
363776,
},
["[DNT] Ping Wave Controller Boss"] = {
363777,
},
["Rayo segador"] = {
363780,
},
["Primalist Amplifier - Storm"] = {
363781,
},
["Potenciando la tormenta"] = {
363783,
},
["[DND] Cypher Console Decal - Verbal 2"] = {
363784,
},
["Esclavizando la tormenta"] = {
363785,
},
["Misil de tormenta"] = {
363787,
},
["Interacción con Pocopoc"] = {
363790,
},
["Area Trigger: Tornado [DNT]"] = {
363791,
},
["Orden: destrucción"] = {
363797,
},
["[DNT] Elder Ara Missile"] = {
363798,
363807,
},
["Piedra de hogar dominada"] = {
363799,
},
["[DNT] Reforging RP"] = {
363801,
},
["Flor efímera"] = {
363813,
},
["Swimming"] = {
363815,
},
["Raíz abultada"] = {
363816,
365553,
372552,
},
["Calor infernal"] = {
363817,
},
["[DNT] Override Trigger"] = {
363820,
},
["Haz de raíz abultada"] = {
363822,
},
["Abrir la piedra de puerta"] = {
363824,
363825,
367326,
},
["[DNT] Kill Credit: Open Ancient Waystone"] = {
363826,
},
["[DNT] Ping Rare"] = {
363828,
},
["Alma sangrante"] = {
363831,
},
["Obrero maduro"] = {
363836,
363838,
},
["Desaparición de dragador"] = {
363841,
},
["Llevando artefacto"] = {
363845,
411075,
411077,
},
["Player Tester [DNT]"] = {
363846,
363847,
},
["Despawn Demons [DNT]"] = {
363848,
},
["Demon Tester [DNT]"] = {
363849,
363850,
},
["Invasion!"] = {
363851,
363852,
363853,
363854,
363855,
363856,
},
["Firim Stand [DNT]"] = {
363857,
},
["Visual: Shaper Interacting with Orb [DNT]"] = {
363860,
},
["Nube efímera"] = {
363861,
},
["Cancel - Carry Orb (DNT)"] = {
363864,
},
["Enclave de disposición del Prelado"] = {
363867,
},
["Extraído"] = {
363868,
},
["Invocar excavador"] = {
363874,
363875,
},
["Excavador Automa"] = {
363877,
363878,
},
["Analizar ofensas"] = {
363888,
},
["Analizado"] = {
363891,
},
["Arquetipo del descubrimiento"] = {
363894,
},
["Invocar a Bolvar"] = {
363901,
363902,
363903,
363904,
},
["Batiburrillo de solitarios"] = {
363905,
363908,
369691,
392133,
392794,
392795,
392796,
},
["[DND] Cypher Console Decal - Interface 2"] = {
363909,
},
["Amontonar"] = {
363913,
363917,
364553,
366769,
},
["Invocar montura de Firim"] = {
363914,
},
["Escamas obsidiana"] = {
363916,
},
["[DND] Cypher Console Decal - Glyphic 2"] = {
363921,
},
["Poder primordial"] = {
363924,
368685,
1272937,
1272950,
},
["Caza del tesoro"] = {
363925,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
},
["Detonación resonante"] = {
363938,
1228465,
},
["Yo del pasado"] = {
363940,
371803,
371869,
419430,
470785,
471109,
},
["[PH] Pocopoc Zone Ability Skill"] = {
363942,
},
["Crepúsculo manifiesto"] = {
363943,
},
["[DNT] Orb of Transference"] = {
363946,
},
["Técnica inmortal"] = {
363949,
364557,
364676,
},
["Avatar de destrucción"] = {
363950,
387159,
456975,
1245089,
},
["Pacto malicioso de diablillos"] = {
363951,
364198,
},
["Hostigamiento"] = {
363952,
},
["Crescendo calamitoso"] = {
363953,
364320,
364322,
},
["Salto de esfera 2"] = {
363956,
},
["Salto de esfera 3"] = {
363957,
},
["Acercarse al maestro de reliquias"] = {
363958,
},
["Acercarse a la reliquia 2"] = {
363959,
},
["Acercarse a la reliquia 3"] = {
363960,
},
["Égida cristalina"] = {
363962,
},
["Protección cristalina"] = {
363963,
},
["Terraformar"] = {
363967,
363974,
363980,
364048,
364051,
1239789,
1239797,
1250081,
1250091,
},
["Abrir trampilla"] = {
363969,
374055,
374056,
},
["Descarga de terraformación"] = {
363975,
363979,
364050,
},
["Cerrar trampilla"] = {
363978,
},
["SmokeTest - DO NOT TOUCH - Area Trigger Mastery Aura"] = {
363987,
},
["Cosmic Aura [DNT]"] = {
363988,
},
["Invocar a Ebyssian"] = {
363990,
363991,
364223,
364224,
377919,
377943,
},
["Cancelar a Stellagosa"] = {
363992,
},
["Alma bendita"] = {
363995,
},
["Pulso espantoso"] = {
363999,
364009,
},
["Cancelar Luz de agujero"] = {
364003,
},
["Enojo"] = {
364006,
386486,
1315375,
},
["Refuerzos de hiperluz"] = {
364008,
364016,
364017,
364018,
364019,
364021,
364046,
364047,
364049,
364052,
364976,
369626,
},
["[DND] Upgrades - Talent - Cooldown reduction 2"] = {
364011,
369457,
},
["[DND] Upgrades - Talent - Cooldown reduction 3"] = {
364012,
369458,
},
["Cambio de fundición"] = {
364013,
},
["Channel: Earth Spikes [DNT]"] = {
364022,
375412,
419617,
},
["Channel: Lava Ball [DNT]"] = {
364026,
},
["Alma herida"] = {
364029,
},
["Channel: Fire Pillar [DNT]"] = {
364032,
376295,
},
["Ascensión de hiperluz"] = {
364039,
364040,
367509,
},
["Aliothe"] = {
364042,
},
["[DNT] Stay Awhile RP"] = {
364053,
381277,
385931,
},
["Residuo efímero"] = {
364059,
},
["[DNT] First Conversation"] = {
364065,
},
["[DNT] Third Conversation"] = {
364066,
},
["[DNT] Second Conversation"] = {
364070,
},
["Degenerar"] = {
364073,
364092,
369668,
},
["Reacción de estasis"] = {
364074,
374633,
},
["Cosmético - Estado muerto (kit de animación)"] = {
364075,
},
["Channel Temporal Orb [DNT]"] = {
364076,
364077,
370362,
},
["Invocar a Trillaceniza"] = {
364078,
364079,
},
["[DNT] On Approach Conversation"] = {
364080,
},
["Marcar a los Fordragón"] = {
364083,
},
["Concentrado de té de cardo potente"] = {
364085,
},
["Arrebatar ventaja"] = {
364086,
364355,
},
["Bum Cósmico"] = {
364087,
364467,
},
["Espíritu de la marca esquiva"] = {
364088,
},
["Pisotón de Draven"] = {
364091,
368211,
},
["Haz degenerativo"] = {
364096,
},
["Borceguíes evasivos"] = {
364097,
},
["Channel: Carry Supplies (Sack01/02 + Crate01/02) [DNT]"] = {
364100,
},
["Channel: Carry Sack (Sack01/02) [DNT]"] = {
364102,
},
["Channel: Carry Crate (Crate01/02) [DNT]"] = {
364103,
364352,
366378,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["Imprimiendo"] = {
364109,
364110,
},
["Destrozar esfera"] = {
364111,
364114,
},
["Activadores de impresión"] = {
364112,
364113,
},
["Channel: Water [DNT]"] = {
364115,
},
["Channel: Storm [DNT]"] = {
364116,
},
["Channel: Lava [DNT]"] = {
364117,
},
["Channel: Fire [DNT]"] = {
364118,
1298177,
},
["Channel: Earth [DNT]"] = {
364119,
407938,
},
["Señores del Terror"] = {
364120,
364123,
},
["Channel: Earth to Target [DNT]"] = {
364121,
},
["Channel: Fire to Target [DNT]"] = {
364122,
421149,
},
["Channel: Lava to Target [DNT]"] = {
364124,
372714,
376855,
392906,
392967,
436627,
452570,
},
["Channel: Storm to Target [DNT]"] = {
364126,
},
["Channel: Water to Target [DNT]"] = {
364127,
371654,
},
["Channel: Water from Target [DNT]"] = {
364128,
},
["Channel: Storm from Target [DNT]"] = {
364129,
},
["Channel: Lava from Target [DNT]"] = {
364130,
},
["Channel: Fire from Target [DNT]"] = {
364131,
},
["Channel: Earth from Target [DNT]"] = {
364132,
},
["Channel: Eat From Bowl [DNT]"] = {
364135,
},
["[DNT] Geyser Bunny Spawn"] = {
364136,
},
["Cosmetic - Eat/Drink (Trigger Emote) (ANIM KIT)"] = {
364137,
},
["Channel: Eat From Bowl (SitGround) [DNT]"] = {
364139,
},
["Channel: Eat From Bowl (SitChairHigh) [DNT]"] = {
364140,
},
["Localizar mota de génesis"] = {
364141,
364143,
},
["Channel: Drink Bottle [DNT]"] = {
364145,
},
["Channel: Drink Bottle (SitGround) [DNT]"] = {
364146,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 2"] = {
364148,
},
["Channel: Drink Bottle (SitChairHigh) [DNT]"] = {
364149,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 3"] = {
364150,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 4"] = {
364151,
},
["Channel: Show-Off (Fire) [DNT]"] = {
364153,
1237854,
},
["Catalizar mota"] = {
364154,
364191,
},
["Reposo de la Muerte"] = {
364157,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 1"] = {
364158,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 1"] = {
364160,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 1"] = {
364166,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 2"] = {
364168,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 3"] = {
364169,
},
["Mota de génesis inestable"] = {
364170,
},
["Quemadura ácida encantada"] = {
364171,
},
["Channel: Show-Off (Lava) [DNT]"] = {
364172,
},
["Invocar dardo ambistano"] = {
364174,
},
["Invocar escarábido fiero"] = {
364176,
},
["Channel: Show-Off (Earth) [DNT]"] = {
364177,
},
["Invocar faisánido violento"] = {
364178,
},
["Channel: Show-Off (Storm) [DNT]"] = {
364179,
376174,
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
["Channel: Show-Off (Water) [DNT]"] = {
364188,
},
["[DNT] Door FX"] = {
364192,
369738,
369742,
369743,
411652,
},
["Invocar a Protocosquillas"] = {
364193,
},
["Pequeña Ko"] = {
364195,
375910,
384679,
},
["Channel: Read Scroll [DNT]"] = {
364199,
},
["Channel: Read Scroll (SitGround) [DNT]"] = {
364200,
1277280,
},
["Channel: Read Scroll (SitChairHigh) [DNT]"] = {
364201,
},
["Ping Self and Summons 1 [DNT]"] = {
364202,
},
["Channel: Scroll Ritual (Water) [DNT]"] = {
364203,
},
["Raíces aplastantes"] = {
364210,
364215,
},
["[DNT] Teleport Inside Storeroom (Quest)"] = {
364211,
},
["Channel: Scroll Ritual (Earth) [DNT]"] = {
364218,
},
["Golpe deconstructivo"] = {
364219,
},
["Channel: Scroll Ritual (Fire) [DNT]"] = {
364220,
419618,
},
["Channel: Scroll Ritual (Lava) [DNT]"] = {
364221,
},
["Channel: Scroll Ritual (Storm) [DNT]"] = {
364222,
},
["Cancelar a Ebyssian"] = {
364225,
},
["Fuerza de la manada"] = {
364230,
364232,
364233,
},
["Tumba eterna"] = {
364243,
364244,
364245,
364246,
},
["Celo oscuro"] = {
364247,
364248,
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
["[DNT] Hold Basket"] = {
364258,
370796,
},
["Invocar arquetipo de la renovación"] = {
364259,
},
["Rayo de fatalidad"] = {
364261,
},
["Abandonar Sobre la marcha"] = {
364264,
377607,
},
["Alivio primordial"] = {
364266,
364277,
},
["Descomposición estelar"] = {
364267,
364381,
364382,
368524,
368525,
},
["Oleada de crecimiento"] = {
364269,
364272,
364280,
364281,
364284,
364285,
},
["[DNT] Teleport Inside Storeroom"] = {
364274,
},
["[DNT] Transference"] = {
364275,
364279,
},
["Crecimiento carnívoro"] = {
364276,
},
["[DNT] Teleport Outside Storeroom"] = {
364278,
},
["[DNT] Oracle Dodecahedron VFX"] = {
364287,
},
["Naturaleza reforjada"] = {
364290,
364291,
364313,
364314,
364315,
364326,
364327,
},
["[DNT] Teleport Tahli"] = {
364293,
364294,
},
["[DNT] Inside Cradle"] = {
364295,
},
["[DNT] Inside Hallway"] = {
364296,
},
["Barrera efímera"] = {
364312,
365036,
366151,
368809,
},
["Esencia sobrecogedora"] = {
364318,
},
["Escorrentía Cósmica"] = {
364321,
364323,
},
["Channel: Carry Barrel (Barrel01) [DNT]"] = {
364324,
},
["Recombobulación avanzada"] = {
364328,
},
["Bendición de bronce"] = {
364342,
381732,
381741,
381746,
381748,
381749,
381750,
381751,
381752,
381753,
381754,
381756,
381757,
381758,
432652,
432655,
432658,
432674,
442744,
},
["[DNT] Hold Torch"] = {
364346,
},
["Ruina inevitable"] = {
364348,
387158,
},
["Ritual de ruina"] = {
364349,
364433,
387156,
387157,
},
["Burbuja de seguridad"] = {
364351,
},
["Bendición de Graal"] = {
364353,
},
["Lihuvim"] = {
364357,
367147,
367148,
369554,
370106,
},
["Llamada de dominación"] = {
364359,
364731,
365592,
},
["[DNT] Devourer Boss Transform"] = {
364360,
},
["Diseño del arquitecto"] = {
364362,
},
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["Florecimiento de renovación"] = {
364365,
364686,
},
["Crecimiento floreciente"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
},
["Tromba de nave de guerra"] = {
364373,
},
["Tromba de hiperluz"] = {
364376,
},
["Glimmercane Outside Untamed Verdure [DNT]"] = {
364377,
},
["Invocar a Varalumbre"] = {
364378,
},
["Mantener invocación: Varalumbre"] = {
364379,
},
["Colapso gravitacional"] = {
364386,
364419,
364420,
},
["Rasgadura de dimensión"] = {
364396,
},
["Channel: Carry Egg (Random color) [DNT]"] = {
364398,
},
["Channel: Carry Dragon Crystal Focus [DNT]"] = {
364400,
},
["Channel: Carry Egg (Black 01) [DNT]"] = {
364402,
},
["Channel: Carry Egg (Blue 01) [DNT]"] = {
364403,
},
["[DNT] Start Puzzle"] = {
364404,
364410,
364412,
},
["Channel: Carry Egg (Bronze 01) [DNT]"] = {
364405,
},
["Channel: Carry Egg (Green 01) [DNT]"] = {
364406,
},
["Channel: Carry Egg (Red 01) [DNT]"] = {
364407,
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
["Explosión desgarradora"] = {
364421,
},
["Pilar celestial"] = {
364423,
365478,
},
["Mente oscurecida"] = {
364424,
373226,
},
["Marca de cártel"] = {
364426,
366183,
},
["Conocimiento"] = {
364427,
469926,
1264999,
1265003,
1265614,
1265615,
1265616,
1265617,
1265618,
1265619,
1265620,
1265621,
1265713,
1265714,
1265715,
},
["Desde el ocaso"] = {
364428,
},
["Destello de hiperluz"] = {
364429,
366189,
},
["Ping Self and Summons 2 [DNT]"] = {
364430,
},
["Ping Self and Summons 3 [DNT]"] = {
364431,
},
["Fusión de núcleo de antimateria"] = {
364432,
},
["Ping Self and Summons 4 [DNT]"] = {
364434,
},
["Ping Self and Summons 5 [DNT]"] = {
364435,
},
["Arrancado del portal"] = {
364436,
},
["Malicia deliberada"] = {
364437,
387056,
},
["Establecer diseño de planta 2"] = {
364441,
},
["Golpe de hiperluz"] = {
364442,
},
["Desarmarse (2 s)"] = {
364450,
},
["Gnomelia Mecorazón"] = {
364451,
},
["Vituallas versátiles de Zovaal"] = {
364474,
364479,
364484,
},
["Teletransporte a: Centro Cósmico"] = {
364475,
},
["Resonancia de Pocopoc"] = {
364477,
365159,
},
["Visión de Zereth"] = {
364480,
},
["Coro atormentado"] = {
364482,
364483,
},
["[DNT] Summon Mi"] = {
364486,
},
["Drenar esperanza"] = {
364494,
364495,
364496,
},
["[DNT] Third Quest Started"] = {
364498,
},
["[DNT] Second Quest Started"] = {
364499,
},
["[DNT] Cancel Third Quest Aura"] = {
364500,
},
["[DNT] Cancel Second Quest Aura"] = {
364501,
},
["[DNT] First Quest Started"] = {
364505,
},
["[DNT] Cancel First Quest Aura"] = {
364506,
},
["Abrir ventana: área de fabricación de Vikthrus"] = {
364510,
},
["Sangre devoradora"] = {
364511,
364520,
364522,
364530,
364923,
},
["Aparición de emoción"] = {
364513,
},
["Subir al transporte"] = {
364515,
},
["Vituallas versátiles de Zovaal x2"] = {
364516,
},
["Vituallas versátiles de Zovaal x3"] = {
364517,
},
["Vituallas versátiles de Zovaal x4"] = {
364518,
},
["Haz de jiro"] = {
364519,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Reintegración de esquema: dardo ambistano"] = {
364524,
},
["[DNT] Despawn Will Farming"] = {
364526,
},
["Dardo ambistano"] = {
364527,
},
["Comer sopa"] = {
364529,
},
["[DNT] Memory Chamber"] = {
364532,
368991,
},
["[DNT] AICast: Despawn Personal Phase"] = {
364533,
},
["Choice: Set Enchanting State (DNT)"] = {
364534,
},
["[DNT] Submerged"] = {
364536,
368267,
374065,
464951,
1230360,
1251658,
1265926,
},
["[DNT] Broker Vanish"] = {
364537,
},
["Perspicacia del tirador"] = {
364538,
},
["Perspicacia del tirador x2"] = {
364542,
},
["Perspicacia del tirador x3"] = {
364543,
},
["Perspicacia del tirador x4"] = {
364545,
},
["Arquetipo de la metamorfosis"] = {
364549,
},
["[DNT] Summon Wind Eagle"] = {
364550,
},
["Arquetipo de la supervivencia"] = {
364551,
},
["Failed (DNT)"] = {
364552,
},
["[DNT] Cancel Memory Chamber"] = {
364560,
},
["Núcleo mediano"] = {
364561,
364619,
},
["Aparición de núcleo - Mediano"] = {
364562,
364565,
365254,
},
["Arquetipo del movimiento"] = {
364568,
},
["Arquetipo de la satisfacción"] = {
364570,
},
["Arquetipo de la animación"] = {
364571,
},
["Arquetipo del enfoque"] = {
364572,
},
["Arquetipo de la renovación"] = {
364573,
},
["Bloqueo de trampa de estasis"] = {
364574,
364575,
},
["Arquetipo de la multiplicidad"] = {
364576,
364677,
},
["Arquetipo de la vigilancia"] = {
364578,
},
["Arquetipo de la astucia"] = {
364580,
},
["Arquetipo de la depredación"] = {
364581,
},
["Arquetipo de la serenidad"] = {
364584,
},
["Arquetipo de la malicia"] = {
364585,
},
["Channel: Lava (ChannelCastOmni) [DNT]"] = {
364588,
376861,
},
["Invocar: conducto de alma"] = {
364589,
},
["Reverse Cast Ride Seat 1 (SUMMON RIDE ME)"] = {
364590,
},
["[DNT] Set Keystone Map: Tazavesh: Streets"] = {
364594,
},
["[DNT] Set Keystone Map: Tazavesh: Gambit"] = {
364595,
},
["[DNT] Light Infused"] = {
364596,
},
["[DNT] On Accept"] = {
364602,
1270442,
},
["Asalto unificado"] = {
364603,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 1"] = {
364605,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 2"] = {
364606,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 3"] = {
364607,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 1"] = {
364609,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 2"] = {
364610,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 3"] = {
364611,
},
["Bajarse del transporte"] = {
364612,
},
["Eco de destrucción"] = {
364614,
364615,
},
["Ecos de destrucción"] = {
364617,
},
["Activar escena"] = {
364618,
364969,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 1"] = {
364620,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 2"] = {
364621,
},
["Consumo final"] = {
364622,
364627,
},
["Matriz de hendimiento"] = {
364623,
},
["Abalorio imbuido de energía Arcana"] = {
364624,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 1"] = {
364625,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 2"] = {
364626,
},
["Alertar al rebaño"] = {
364628,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 3"] = {
364629,
},
["Infernal Core"] = {
364630,
364638,
},
["[DNT] Primus Cast"] = {
364631,
},
["Bastón encantado"] = {
364632,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 1"] = {
364633,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 2"] = {
364634,
},
["Revelar nodos de taxi"] = {
364635,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 3"] = {
364636,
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
["Odio creciente"] = {
364646,
364647,
364648,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 1"] = {
364651,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 2"] = {
364653,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq  - Rank 3"] = {
364654,
},
["[DNT] Librarian Quest Started"] = {
364655,
},
["[DNT] Completed Librarian Quest"] = {
364656,
},
["Portal al Refugio"] = {
364657,
},
["Teach Taxi Node - Resonant Peaks (DNT)"] = {
364659,
},
["Activar nodo de taxi de la Cuna de la Génesis Beta"] = {
364660,
},
["Infusión prolongada"] = {
364663,
},
["Escarábido fiero"] = {
364665,
},
["Erupciones subterráneas"] = {
364666,
364919,
364921,
364932,
365201,
},
["Channel: Lava Pool [DNT]"] = {
364671,
376070,
},
["Orbe de lava"] = {
364672,
412221,
424895,
424901,
427365,
427366,
427367,
427368,
427369,
427370,
},
["Channel: Earth (CustomSpell03) [DNT]"] = {
364673,
},
["Channel: Earth (ChannelCastOmni) [DNT]"] = {
364674,
},
["Muerte amenazante"] = {
364675,
},
["Multipollo"] = {
364679,
},
["Channel: Earth Orb (Can Move) [DNT]"] = {
364680,
},
["Channel: Earth Pool [DNT]"] = {
364682,
},
["Faisánido violento"] = {
364687,
},
["Geomental estabilizado"] = {
364688,
},
["Núcleo omnipotencial"] = {
364689,
},
["Protocosquillas"] = {
364691,
},
["Sombras repentinas rápidas"] = {
364692,
},
["Orbe de tierra"] = {
364694,
374084,
},
["Medusa del terror"] = {
364695,
},
["Lanzar remedio herbario"] = {
364696,
},
["Microlícido"] = {
364697,
},
["Conchita"] = {
364698,
},
["Amenaza vipérida"] = {
364699,
},
["Vombata tunelador"] = {
364700,
},
["Lepórido saltarín"] = {
364703,
},
["[DNT] Holding Orb"] = {
364708,
},
["Reintegración de esquema: escarábido fiero"] = {
364732,
},
["Vórtice de campana de vísperas enfurecida"] = {
364733,
},
["Agravado con hierbas"] = {
364737,
},
["Reintegración de esquema: multipollo"] = {
364744,
},
["Reintegración de esquema: faisánido violento"] = {
364745,
},
["Reintegración de esquema: geomental estabilizado"] = {
364746,
},
["Reintegración de esquema: núcleo omnipotencial"] = {
364747,
},
["Reintegración de esquema: eco resonante"] = {
364749,
},
["Reintegración de esquema: Protocosquillas"] = {
364753,
},
["Reintegración de esquema: medusa del terror"] = {
364756,
},
["Reintegración de esquema: lepórido saltarín"] = {
364757,
},
["Reintegración de esquema: microlícido"] = {
364759,
},
["Reintegración de esquema: Conchita"] = {
364760,
},
["Azurathel"] = {
364761,
364762,
},
["Reintegración de esquema: amenaza vipérida"] = {
364763,
},
["Reintegración de esquema: vombata tunelador"] = {
364764,
},
["Caza del lobo"] = {
364769,
364886,
},
["[DNT] Pick Up & Carry Orb In Front"] = {
364771,
},
["Hechizo de icono de cachivache de runa de progenitor 1 (ADC)"] = {
364772,
},
["Hechizo de icono de cachivache de runa de progenitor 4 (ADC)"] = {
364775,
},
["Hechizo de icono de cachivache de runa de progenitor 8 (ADC)"] = {
364776,
},
["Corpse Catcher Resonant Peaks [DNT]"] = {
364783,
},
["Cancel Aura Stacks - Progenitor Power - 30 (DNT)"] = {
364789,
},
["Force Learn Taxi Nodes from Area  [DNT]"] = {
364790,
},
["Treasure 1 Locus Gained - Player [DNT]"] = {
364793,
},
["Treasure 2  Locus Gained - Player [DNT]"] = {
364794,
},
["Treasure 3  Locus Gained - Player [DNT]"] = {
364795,
},
["Treasure 4  Locus Gained - Player [DNT]"] = {
364796,
},
["Treasure 5  Locus Gained - Player [DNT]"] = {
364797,
},
["Progenitor Rune 3 Widget Icon Spell (DNT)"] = {
364798,
},
["Progenitor Rune 2 Widget Icon Spell (DNT)"] = {
364799,
},
["Progenitor Rune 5 Widget Icon Spell (DNT)"] = {
364800,
},
["Progenitor Rune 6 Widget Icon Spell (DNT)"] = {
364801,
},
["Progenitor Rune 7 Widget Icon Spell (DNT)"] = {
364802,
},
["Progenitor Rune 9 Widget Icon Spell (DNT)"] = {
364803,
},
["Progenitor Rune 10 Widget Icon Spell (DNT)"] = {
364804,
},
["Progenitor Rune 11 Widget Icon Spell (DNT)"] = {
364805,
},
["Progenitor Rune 12 Widget Icon Spell (DNT)"] = {
364806,
},
["Efusión sobrecogedora"] = {
364808,
},
["Barrera de esencia"] = {
364811,
},
["Poder Cósmico"] = {
364821,
431125,
},
["Resguardo Cósmico"] = {
364822,
},
["Exiliado"] = {
364829,
},
["Golpes exiliadores"] = {
364830,
},
["Interés despertado"] = {
364831,
368051,
},
["Proyección pecaminosa"] = {
364839,
364840,
364865,
364866,
364867,
},
["Núcleo fracturado"] = {
364843,
364845,
},
["Desplegar"] = {
364846,
368801,
368804,
368887,
369119,
},
["Proyecciones pecaminosas"] = {
364850,
},
["Dismiss Real Core Bot (DNT)"] = {
364862,
},
["Revelar anomalía"] = {
364871,
},
["Marca de Poco del oeste"] = {
364887,
},
["Asalto ilusorio"] = {
364888,
364889,
364890,
364891,
},
["Channel: Lightning to Target PRECAST TEST [DNT]"] = {
364894,
},
["[DND] Cypher Currency - Aura Regen - MAIN"] = {
364896,
},
["[DNT] Skolex Beauty Stuff 2"] = {
364898,
},
["[DND] Cypher Currency - Cancel Aura Stacks"] = {
364901,
},
["Golpe Cósmico"] = {
364902,
},
["Marca de Poco del suroeste"] = {
364903,
},
["Haz de prelanzamiento"] = {
364907,
},
["Marca de Poco del sur"] = {
364909,
},
["Poder umbrío"] = {
364920,
365097,
},
["Alas arrastradas por el viento"] = {
364941,
365041,
},
["Montar en jiro primordial"] = {
364946,
364947,
},
["[DNT] AIcast Attuning"] = {
364958,
},
["Sobrecarga del núcleo"] = {
364962,
364963,
},
["Reminiscencia: libre albedrío 03"] = {
364964,
},
["[DNT] AIcast AiCast Attuning"] = {
364965,
},
["Jiro rescatado"] = {
364968,
},
["Deconstructora"] = {
364971,
365491,
},
["[DNT] Boss Emote - Jiro Will Not Leave"] = {
364973,
},
["Diquetormenta"] = {
364974,
393467,
},
["[DNT] Mine Visuals"] = {
364980,
},
["[DND] Pocopoc Energy"] = {
364981,
},
["Asiento 2 de montura de Lanzamiento inverso"] = {
364983,
},
["Heridas mordientes"] = {
364985,
},
["Añadir marca de comprobación"] = {
364989,
364990,
},
["Forma de energía"] = {
364991,
365004,
465379,
471555,
1214803,
1214817,
1214894,
1214895,
1214913,
1215306,
},
["Lanzar mota"] = {
364997,
364998,
},
["Cristalizado"] = {
364999,
},
["Test <DNT>"] = {
365003,
},
["Terror psíquico"] = {
365008,
369011,
},
["Atraer chispa"] = {
365009,
365016,
365192,
},
["Chispa Cósmica"] = {
365011,
},
["Palabra de dominación: escudo"] = {
365013,
},
["Estrella malvada"] = {
365017,
365021,
365024,
365030,
365112,
365992,
366674,
373057,
373060,
},
["Supernova efímera"] = {
365018,
},
["Baba paralizante"] = {
365020,
365225,
},
["Ejército del engaño"] = {
365022,
365025,
365026,
},
["Chef Pocopoc"] = {
365023,
366694,
},
["Pelagos de nuevo"] = {
365027,
365028,
},
["Hacia las estrellas"] = {
365031,
365032,
367776,
367777,
},
["Florecimiento vigorizante"] = {
365037,
365038,
365306,
365308,
366846,
},
["Reflejos lúgubres"] = {
365039,
365120,
365121,
365451,
},
["Pisotón imponente"] = {
365044,
365053,
},
["[DNT] Start KalirConvo"] = {
365054,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Tormenta cegadora"] = {
365060,
},
["Completar las misiones de la fase 8 del capítulo 4"] = {
365066,
},
["Calamidad abrumadora"] = {
365067,
365152,
365154,
365156,
},
["[DNT] Taelia Stand"] = {
365069,
},
["Reminiscencia: libre albedrío 02"] = {
365075,
},
["[DNT] Backup Award Kill Credit"] = {
365081,
365111,
},
["Reintegración de esquema: cérvido regio pálido"] = {
365082,
},
["Reintegración de esquema: corcel de Zereth hendido"] = {
365084,
},
["Reintegración de esquema: corremuerte"] = {
365085,
},
["Reintegración de esquema: aleteador vespoide"] = {
365086,
},
["Reintegración de esquema: vespoide alabronce"] = {
365087,
},
["Reintegración de esquema: Zumbiditos"] = {
365088,
},
["Reintegración de esquema: malvolador forjado"] = {
365089,
},
["Reintegración de esquema: cazador aladesierto"] = {
365090,
},
["Reintegración de esquema: accipítrido adaptado de Las Fauces"] = {
365091,
},
["Reintegración de esquema: accipítrido planeador"] = {
365092,
},
["Reintegración de esquema: reptador de génesis"] = {
365093,
},
["Reintegración de esquema: trepador tarácnido"] = {
365094,
},
["Reintegración de esquema: arácnido inefable"] = {
365095,
},
["Reintegración de esquema: bufónido de placas de oro"] = {
365096,
},
["Reintegración de esquema: bufónido paciente"] = {
365098,
},
["Reintegración de esquema: prototipo de saltador"] = {
365099,
},
["Reintegración de esquema: bufónido rojizo"] = {
365101,
},
["Reintegración de esquema: huelecristales curioso"] = {
365102,
},
["Reintegración de esquema: vombata oscurecido"] = {
365103,
},
["Reintegración de esquema: vombata adornado"] = {
365104,
},
["Reintegración de esquema: Serenata"] = {
365105,
},
["Reintegración de esquema: helícido de bronce"] = {
365106,
},
["Try To Say Something [DNT]"] = {
365107,
368929,
},
["Reintegración de esquema: prototipo de vainarrauda fallido"] = {
365108,
},
["Reintegración de esquema: helícido escarlata"] = {
365109,
},
["Mota efímera"] = {
365117,
368672,
368673,
368674,
368676,
368814,
368815,
369168,
},
["Ser efímero"] = {
365119,
},
["Dazzled Screen Effect (DNT)"] = {
365124,
},
["Dazzled Screen Effect Escalation (DNT)"] = {
365125,
},
["[DNT] Unequip Vambraces"] = {
365130,
},
["[DNT] Equip Long Vambraces"] = {
365131,
470806,
},
["[DNT] Equip Diamond Vambraces"] = {
365132,
},
["[DNT] Unequip Face Decoration"] = {
365133,
},
["[DNT] Equip Face Decoration"] = {
365134,
},
["[DNT] Unequip Core Shield"] = {
365135,
},
["[DNT] Equip Core Shield"] = {
365136,
},
["[DNT] Unequip Core Upgrade"] = {
365137,
},
["[DNT] Equip Core Upgrade"] = {
365138,
},
["Need: Resource 2 [DNT]"] = {
365139,
},
["Need: Resource 3 [DNT]"] = {
365140,
},
["Need: Resource 4 [DNT]"] = {
365141,
},
["Need: Resource 5 [DNT]"] = {
365142,
},
["Need: Resource 6 [DNT]"] = {
365143,
},
["Need: Resource 7 [DNT]"] = {
365145,
},
["Need: Resource 8 [DNT]"] = {
365146,
},
["Voluntad dominante"] = {
365153,
},
["Baba incapacitante"] = {
365155,
365165,
},
["Check: Construction Done [DNT]"] = {
365160,
},
["Construction Table Aura [DNT]"] = {
365163,
},
["Embate Cósmico"] = {
365168,
365171,
365251,
},
["Barrera contaminada"] = {
365173,
365293,
365295,
365633,
},
["Golpes de resguardo"] = {
365175,
365176,
},
["Voluntad"] = {
365177,
365217,
365228,
366848,
},
["[DNT] E'rnee Transform"] = {
365178,
365179,
},
["Orden de Neltharion"] = {
365186,
365498,
},
["Hoja de la Devoradora de Tormentas"] = {
365194,
365413,
375568,
391975,
},
["Quest Accept [DNT]"] = {
365195,
367962,
368981,
465760,
1225495,
1298493,
},
["Prisma de inversión"] = {
365200,
365202,
365266,
},
["Ping Self and Summons 6 [DNT]"] = {
365203,
},
["Ping Self and Summons 7 [DNT]"] = {
365204,
},
["Camino del Origen"] = {
365205,
},
["Energy 01 Scene (DNT)"] = {
365206,
},
["Energy 02 Scene (DNT)"] = {
365208,
},
["Pocopoc almirante"] = {
365211,
366699,
},
["Cancel Aura by Label - Dazzled (DNT)"] = {
365213,
},
["Cabezazo debilitador"] = {
365215,
},
["Esperanza de Anduin"] = {
365218,
},
["Angustia compartida"] = {
365223,
},
["Rompedor de cadenas"] = {
365224,
},
["Breaking the Oathmaker Conversation"] = {
365231,
},
["Escena: libre albedrío"] = {
365232,
},
["Ping Self and Summons 8 [DNT]"] = {
365234,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 2"] = {
365238,
},
["[DNT] Check for Players"] = {
365244,
464192,
1309573,
},
["Marcar Automa"] = {
365245,
},
["Núcleo"] = {
365247,
},
["[DNT] Backup Kill Credit"] = {
365248,
1291106,
},
["Despertar Cósmico"] = {
365249,
365250,
},
["Visuales de guardia"] = {
365253,
},
["[DNT] Hold Carpet Roll"] = {
365256,
},
["Formar Automa centinela"] = {
365257,
366026,
368868,
},
["Automa centinela"] = {
365258,
},
["RTC: Free Will Credit"] = {
365259,
},
["[DNT] Hold Crate"] = {
365260,
1216276,
1231826,
1254814,
},
["Flor esmeralda mejorada"] = {
365262,
},
["Esporas virulentas"] = {
365267,
365340,
365372,
365554,
},
["Golpes humillantes"] = {
365269,
365270,
365271,
365272,
366931,
},
["Malicia frenética"] = {
365274,
},
["Corpse Catcher Resonant Peaks - Interiors [DNT]"] = {
365275,
},
["Interior del teletransporte"] = {
365276,
},
["Temporizador de remanente"] = {
365291,
},
["Prisma aplastante"] = {
365294,
365297,
},
["[DNT] Throw Water"] = {
365296,
},
["Protocolo de eliminación"] = {
365299,
365301,
409942,
410764,
},
["[DNT] Ping Oracle"] = {
365303,
},
["Herida de fase"] = {
365309,
367176,
},
["Escalarrocas"] = {
365311,
},
["[DNT] Skip to Stormheim"] = {
365312,
},
["Falla de devorador cosmética"] = {
365313,
},
["[DNT] Return to Docks"] = {
365314,
370085,
},
["Saltar introducción de Zereth Mortis"] = {
365316,
},
["Rebel Leadership Back flag (Dragonspawn) [DNT]"] = {
365319,
},
["Rebel Leadership Back flag (Drakonid) [DNT]"] = {
365322,
},
["Invocar a E'rnee"] = {
365323,
365326,
365357,
365358,
365366,
366069,
},
["Global - Copy Me - Teleport to Transport Safe Loc"] = {
365327,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 1"] = {
365332,
},
["Rampa de Cadenas de angustia"] = {
365333,
},
["Depredador Cósmico"] = {
365334,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 2"] = {
365335,
},
["IGC: Raszageth the Storm-Eater"] = {
365341,
369205,
},
["Invocar íncubo"] = {
365349,
},
["Recarga de Pocopoc"] = {
365351,
},
["Pacto de íncubo"] = {
365355,
},
["Pacto de súcubo"] = {
365360,
},
["¡Brinco!"] = {
365365,
365367,
365375,
367214,
367215,
},
["Eco atormentador"] = {
365368,
365371,
},
["Cólera de la Devoradora de Tormentas"] = {
365374,
378755,
},
["Protocolo de cambio de tamaño"] = {
365376,
},
["[DND] Ping Pocopoc To Ride Customizer"] = {
365379,
},
["Check if 65330 and 65337 completed to auto complete 64889  (DNT)"] = {
365380,
},
["Nube nebulosa"] = {
365381,
},
["Inestabilidad cambiante"] = {
365384,
},
["Grito de aversión"] = {
365385,
},
["Descarga apocalíptica"] = {
365386,
},
["[DNT] E'rnee Scatter"] = {
365388,
365398,
365407,
365408,
365410,
},
["Activar guardián resonante"] = {
365391,
},
["[DND] Upgrades - Talent - Glyphic 2 - Crystalized Buff - Rank 1"] = {
365392,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 3"] = {
365393,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 3"] = {
365394,
},
["[DNT] Area Pulse"] = {
365395,
},
["Pulverizador enlodado"] = {
365399,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 1"] = {
365402,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 2"] = {
365403,
},
["[DNT] KC: Grant Meet Credit"] = {
365405,
},
["Golpeado por el relámpago"] = {
365417,
},
["Dominio total"] = {
365418,
365444,
365852,
},
["Encarnación del tormento"] = {
365419,
},
["Escape efímero"] = {
365421,
365422,
},
["Temblor sumergido"] = {
365424,
365440,
365442,
365574,
},
["Consumir vitalidad"] = {
365426,
365439,
365441,
365446,
},
["[DNT] Ping E'rnee"] = {
365427,
},
["Descifradores del Cártel Xy"] = {
365428,
},
["Test Gathered  Item 01"] = {
365430,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Fingir muerte permanente (desaturar, efectos especiales de Las Fauces)"] = {
365443,
},
["Visual de éxito de las piezas de Fuego"] = {
365448,
},
["[DND] Ping Customizer To Make Player Ping Automa"] = {
365449,
},
["[DND] Ping Pocopoc for Direct Ride"] = {
365450,
},
["Esencia efímera armonizada"] = {
365455,
365474,
},
["Piedra de armonización de esencia efímera"] = {
365456,
365457,
},
["Ola de odio"] = {
365458,
365463,
365739,
365744,
366142,
366143,
366144,
},
["Crédito de muerte: Agua rellenada"] = {
365460,
},
["Engendro de aparecido tormentoso"] = {
365461,
},
["[DNT] Channel on Orb"] = {
365462,
},
["Odio interior"] = {
365466,
},
["Semana 9 de las claves"] = {
365471,
},
["Abrazo umbrío"] = {
365473,
393760,
393763,
},
["Sol oscurecedor"] = {
365475,
},
["Luna oscurecedora"] = {
365476,
},
["[DNT] Inside Haven"] = {
365479,
},
["Raszageth contra Ebyssian"] = {
365480,
376452,
},
["[DND] Language - Interface 2"] = {
365481,
},
["Visual de éxito al activar pieza"] = {
365482,
365486,
365487,
365488,
365489,
365490,
},
["Esfuerzo"] = {
365483,
},
["Builder Almost Revives [DNT]"] = {
365484,
},
["Jaula de pasajero"] = {
365485,
},
["NoSight [DNT]"] = {
365492,
365493,
},
["Alerted Automa: Searchlight Visual [DNT]"] = {
365494,
},
["Recuerdo: última orden de Neltharion"] = {
365496,
},
["Memory: Neltharion's Final Command (Abandon)"] = {
365497,
},
["Resistir"] = {
365499,
1310550,
},
["Imponiendo libre albedrío"] = {
365500,
},
["Libre albedrío conseguido"] = {
365501,
},
["La última orden"] = {
365502,
},
["Invocar acechador de orden de Neltharion"] = {
365503,
},
["Orden de Neltharion cumplida"] = {
365505,
365506,
},
["[DNT] Ongoing Wave Event"] = {
365509,
},
["[DNT] Ping Controller - Wave 1 Complete"] = {
365510,
407166,
},
["[DNT] Wave 1 Complete"] = {
365511,
366167,
473488,
},
["[DNT] Wave 3 Complete"] = {
365513,
366168,
473510,
},
["Kill Credit: Wave End [DNT]"] = {
365515,
},
["[DNT] Ping Controller - Wave 2 Complete"] = {
365516,
407167,
},
["[DNT] Ping Controller - Wave 3 Complete"] = {
365517,
407168,
},
["[DNT] Ping Controller - Wave 4 Complete"] = {
365518,
407169,
},
["Corrutinas de apoyo"] = {
365519,
},
["Osmosiálico"] = {
365522,
366358,
367092,
367259,
},
["Mucosidad pegajosa resonante"] = {
365523,
},
["Flexiálico"] = {
365524,
366364,
367084,
367258,
},
["Fociálico"] = {
365527,
366359,
367094,
367257,
},
["Velociálico"] = {
365528,
366361,
367081,
367256,
},
["Summon Ch1 Ending [DNT]"] = {
365529,
},
["Invocar muchedumbre"] = {
365530,
365532,
365533,
365534,
365535,
365536,
365537,
},
["Cancel Ch1 Ending [DNT]"] = {
365531,
},
["Oscuriálico"] = {
365539,
366351,
367099,
367255,
},
["Potenciálico"] = {
365540,
366360,
367098,
367254,
},
["Constiálico"] = {
365541,
366363,
367085,
367263,
},
["Saniálico"] = {
365542,
366356,
367095,
367266,
},
["Toxiálico"] = {
365543,
366580,
367086,
367271,
},
["Desviálico"] = {
365544,
365968,
367091,
367265,
},
["Absorciálico"] = {
365545,
366362,
367083,
367264,
},
["Reflejiálico"] = {
365546,
366056,
366584,
367089,
367268,
},
["Extractiálico"] = {
365547,
366354,
367097,
367267,
},
["Fortiálico"] = {
365548,
366130,
366583,
367088,
367270,
},
["Robustiálico"] = {
365549,
366137,
366585,
367090,
367272,
},
["Fiabliálico"] = {
365550,
366357,
367093,
367173,
},
["Eficiálico"] = {
365551,
366582,
367087,
367269,
},
["RPP - preparado para el 9.2"] = {
365555,
},
["Atracción de raíces completada"] = {
365556,
},
["Lluvia de Mortis"] = {
365557,
365558,
365561,
365562,
365565,
365698,
},
["Comealmas de Gladiador Cósmico"] = {
365559,
},
["Agarrar conversación"] = {
365567,
},
["Aluvión forzado"] = {
365568,
365569,
},
["Command - Context Text 1"] = {
365573,
},
["Despierta"] = {
365575,
},
["Neltharion's Command - Re-issue"] = {
365578,
365579,
},
["[DND] Pocopoc Customizer - JZB"] = {
365586,
},
["Una invitación grabada"] = {
365587,
365588,
},
["Aparición de núcleo - Logro - Automa agotado"] = {
365590,
},
["[DND] Test Customizer - Spawn Visual"] = {
365595,
},
["Escena: huida del Confín Olvidado"] = {
365601,
372132,
},
["Emanación saniálica"] = {
365602,
},
["Añadir marca de comprobación de mítica"] = {
365604,
365605,
365611,
365612,
365620,
365621,
},
["Colapso de reliquia"] = {
365608,
365613,
365622,
365732,
365801,
},
["Oleada restauradora"] = {
365616,
},
["[DND] Test Customizer - Despawn Fake Bot"] = {
365623,
},
["[DNT] Beam Visual"] = {
365625,
},
["Barrera Cósmica"] = {
365626,
1246917,
1246918,
1246925,
1261287,
1261289,
},
["Zona de protección"] = {
365627,
365629,
},
["Depuración de Alma perdida"] = {
365630,
},
["¡Guía turístico!"] = {
365635,
},
["Adquisición de holograma Automa"] = {
365642,
},
["Láser de holograma Automa"] = {
365643,
369437,
},
["Putrefacción de banda de holograma Automa"] = {
365644,
},
["Abrasamiento Cósmico"] = {
365645,
},
["Materializar esquema"] = {
365649,
365665,
365675,
365676,
365678,
365679,
365690,
365691,
365692,
},
["Succionar aversión"] = {
365651,
365657,
365661,
365666,
},
["Poder activado"] = {
365653,
365655,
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
["Teletransporte 01 de oleada 02"] = {
365668,
},
["Teletransporte 02 de oleada 02"] = {
365669,
},
["Teletransporte 03 de oleada 02"] = {
365670,
},
["Teletransporte 01 de oleada 03"] = {
365671,
},
["Teletransporte 02 de oleada 03"] = {
365672,
},
["Teletransporte 03 de oleada 03"] = {
365673,
},
["Teletransporte 03 de oleada 04"] = {
365674,
},
["Herrería de las Islas Dragón"] = {
365677,
365699,
},
["Cosmético de sobrestante"] = {
365684,
},
["Embate profanado"] = {
365685,
365686,
},
["Sobrestantes del cártel"] = {
365687,
365689,
365694,
365695,
365696,
365697,
},
["Órdenes de sobrestante"] = {
365700,
365701,
},
["Luz de agujero dominada"] = {
365702,
},
["Rana onírica"] = {
365703,
},
["Actualizar auras de zona y cambio de fase y protegido"] = {
365706,
},
["Llamada de los Condenados"] = {
365709,
},
["Planeo de explorador"] = {
365710,
},
["Baluarte reflectante"] = {
365714,
365715,
365719,
366803,
},
["Corpse Use Test (DNT)"] = {
365716,
365718,
},
["[DND] Anim Kit Test"] = {
365724,
},
["[DNT] Carrying Mawmetal Shard E (Flag)"] = {
365726,
},
["FX Test Prop"] = {
365727,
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
["Aleación de magma primigenio"] = {
365735,
},
["Cerrar todas las trampillas"] = {
365736,
},
["[DNT] Enable Toss Shard B Extra Button"] = {
365738,
},
["[DNT] Enable Toss Shard E Extra Button"] = {
365742,
},
["Cosmético izquierdo de armadura personal"] = {
365746,
},
["Pocopoc pirata"] = {
365747,
366696,
},
["Veilwalking [DNT]"] = {
365748,
},
["Veil Gateway Open Credit [DNT]"] = {
365749,
},
["Teleport Visual [DNT]"] = {
365750,
},
["Escape ancestral"] = {
365751,
365752,
},
["[DNT] Enable Toss Shard A Extra Button"] = {
365754,
},
["[DNT] Enable Toss Shard C Extra Button"] = {
365756,
},
["[DNT] Enable Toss Shard D Extra Button"] = {
365758,
},
["Pocopoc aventurero"] = {
365759,
},
["Start [DNT]"] = {
365760,
407772,
445148,
},
["Artefacto extraño"] = {
365761,
1222222,
},
["[DNT] Shard E Successfully Tossed"] = {
365764,
},
["[DNT] Ping Bunny for Shard E"] = {
365765,
},
["Armonía extraña"] = {
365768,
},
["[DNT] Ping Bunny for Shard D"] = {
365769,
},
["[DNT] Shard D Successfully Tossed"] = {
365770,
},
["Invocar ensamblajes"] = {
365771,
365776,
},
["[DNT] Ping Bunny for Shard B"] = {
365772,
},
["[DNT] Shard B Successfully Tossed"] = {
365773,
},
["[DNT] Ping Bunny for Shard C"] = {
365774,
},
["[DNT] Shard C Successfully Tossed"] = {
365775,
},
["[DNT] Ping Bunny for Shard A"] = {
365777,
},
["[DNT] Shard A Successfully Tossed"] = {
365778,
},
["[DNT] Carrying Mawmetal Shard F (Flag)"] = {
365780,
},
["[DNT] Ping Bunny for Shard F"] = {
365781,
},
["[DNT] Enable Toss Shard F Extra Button"] = {
365783,
},
["[DNT] Shard F Successfully Tossed"] = {
365784,
},
["[DNT] Carrying Mawmetal Shard G (Flag)"] = {
365785,
},
["[DNT] Ping Bunny for Shard G"] = {
365786,
},
["[DNT] Enable Toss Shard G Extra Button"] = {
365788,
},
["[DNT] Shard G Successfully Tossed"] = {
365789,
},
["[DNT] Carrying Mawmetal Shard H (Flag)"] = {
365790,
},
["[DNT] Ping Bunny for Shard H"] = {
365791,
},
["[DNT] Enable Toss Shard H Extra Button"] = {
365793,
},
["[DNT] Shard H Successfully Tossed"] = {
365794,
},
["Jaula de los Iluminados"] = {
365804,
365808,
365812,
365836,
365843,
365845,
},
["Rompeesperanzas potenciado"] = {
365805,
365806,
},
["Summon Attacker (DNT)"] = {
365807,
365856,
365899,
365913,
},
["Disfraz de humano encantador"] = {
365809,
},
["Guardia Iluminado"] = {
365814,
365815,
365817,
365818,
},
["Fragmento de esperanza"] = {
365816,
365827,
365828,
365829,
365990,
366480,
},
["Checking Spawns (DNT)"] = {
365819,
365822,
},
["Cachiporra cruel"] = {
365825,
},
["Procedimiento destructivo"] = {
365830,
365831,
},
["[DND] Enhancement: Deflection"] = {
365832,
},
["Duda incapacitante"] = {
365833,
},
["Miedo a lo desconocido"] = {
365834,
},
["[DNT] Maw Channel Directed"] = {
365837,
},
["Tutorial completado"] = {
365842,
366043,
366113,
},
["[DNT] Kill Credit - Screechflight Nest Interact"] = {
365844,
},
["Reclamación"] = {
365850,
415364,
415388,
430485,
},
["Fabricar armamentos"] = {
365851,
365855,
365858,
},
["Protocolo de polinización"] = {
365859,
365860,
},
["Tutorial"] = {
365861,
365862,
365864,
365865,
365867,
365963,
365964,
365965,
365967,
366044,
366045,
366047,
366048,
366049,
366050,
366051,
366052,
366053,
366054,
366109,
366110,
366112,
367693,
367695,
},
["Armamentos explosivos"] = {
365866,
365919,
},
["Dolphin Swimming [DNT]"] = {
365868,
396299,
},
["Dolphin Jump [DNT]"] = {
365869,
396300,
},
["[DNT] Debug Do Not Trigger P2"] = {
365874,
},
["[DNT] Debug Do Not Trigger P3"] = {
365875,
},
["Polvo de alma"] = {
365876,
},
["Veil Gateway Open to Mechagon Credit [DNT]"] = {
365878,
},
["Creaciones rechazadas"] = {
365880,
365883,
},
["Domesticar primordial: Orixal"] = {
365881,
},
["Activar uno mismo e invocaciones 1"] = {
365884,
},
["Genérico - Temblor de cámara tras terremoto (pequeño) - 4 s - Solo lo ve el taumaturgo"] = {
365885,
},
["Expulsión de fotones"] = {
365886,
365887,
},
["Expulsión de Las Fauces"] = {
365888,
365889,
},
["Barrera de fotones"] = {
365891,
},
["Invocar a combatiente Automa"] = {
365892,
},
["Ráfaga oscurecida"] = {
365895,
},
["Disolución manifiesta"] = {
365898,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["Discord"] = {
365903,
},
["Esperanza rota"] = {
365904,
},
["Formar armamentos"] = {
365908,
365911,
365916,
},
["Ráfaga jurafauces"] = {
365918,
},
["Modelar realidad"] = {
365921,
365924,
365929,
365930,
365957,
},
["[DNT] Flight Orb Visual"] = {
365922,
},
["[DNT] Cancel Carrying Aura"] = {
365927,
365940,
365947,
},
["[DNT] Cancel All Auras"] = {
365931,
365951,
},
["Maestría aérea"] = {
365933,
},
["Poder rapiñado"] = {
365934,
},
["FX Test Instant"] = {
365936,
},
["Ascuas rubí"] = {
365937,
},
["Domesticar primordial: Hadeon el Rompepiedras"] = {
365941,
},
["Realidad en colapso"] = {
365942,
365948,
365949,
365952,
365953,
365954,
},
["Domesticar primordial: Garudeon"] = {
365956,
},
["Rope Coil in Hand [DNT]"] = {
365959,
},
["Ráfaga efímera"] = {
365975,
365976,
366639,
367100,
367119,
368675,
},
["Prueba del prototipo"] = {
365977,
},
["Despawn Clone [DNT]"] = {
365979,
367382,
},
["Teletransporte de gigante Automa"] = {
365980,
},
["Aumentar"] = {
365981,
},
["Teletransporte del Centro Cósmico"] = {
365982,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["All Ch 6 Symbols Found [DNT]"] = {
365988,
},
["aura debug"] = {
366000,
},
["Recrear"] = {
366001,
369181,
369182,
369189,
369190,
369191,
},
["Teleport to Camber Alcove (DNT)"] = {
366002,
},
["Teleport to Repertory Alcove (DNT)"] = {
366003,
},
["Teleport to Rondure Alcove (DNT)"] = {
366004,
},
["Teleport to Dormant Alcove (DNT)"] = {
366005,
},
["Teleport to Fulgor Alcove (DNT)"] = {
366006,
},
["Teleport to Inner Chamber - Treasure Access (DNT)"] = {
366007,
},
["Lluvia efímera"] = {
366009,
366010,
366011,
366013,
},
["Mota de terminal"] = {
366012,
},
["Gotita efímera"] = {
366015,
},
["Motor efímero"] = {
366016,
366366,
},
["Tiranía"] = {
366017,
366018,
366019,
366022,
366030,
366132,
376888,
1224822,
1224825,
},
["Marca de Tiranía"] = {
366020,
},
["Barrera de terminal"] = {
366021,
368936,
},
["Encriptado"] = {
366028,
366029,
366032,
366037,
366038,
366039,
366040,
366065,
366124,
366126,
366128,
366576,
},
["Embestida con mordedura"] = {
366031,
},
["[DNT] Vo Door Kill Credit"] = {
366033,
},
["Grabbing Jeb [DNT]"] = {
366034,
366036,
},
["Equipo de Jeb"] = {
366041,
},
["[DNT] Senses Sync Maintain"] = {
366055,
},
["Salvador del Sepulcro"] = {
366057,
366059,
366061,
366071,
366072,
366088,
},
["Residuo volátil"] = {
366058,
366070,
366090,
},
["Clave Vy codificada"] = {
366060,
},
["Reconstrucción completa"] = {
366062,
368917,
},
["Clave Wo codificada"] = {
366063,
},
["Clave Urh codificada"] = {
366064,
},
["Vientos hipersónicos"] = {
366066,
366067,
},
["[DNT] Kill Credit - Bluefeather Hatchling Plucked"] = {
366068,
},
["Polvo de ocultamiento"] = {
366074,
366076,
},
["Descenso y agarre"] = {
366077,
367323,
},
["[DNT] Crowd Scene in Oribos"] = {
366079,
},
["Purify (Channel)"] = {
366080,
},
["Conversación de escena 010 JR"] = {
366083,
},
["Pocopoc perverso"] = {
366084,
366700,
},
["Disfunción robustiálica"] = {
366085,
},
["Visión eterna"] = {
366089,
},
["Manastorm's Ego Credit [DNT]"] = {
366098,
},
["Manastorm's Reaction - Lay it on Thick [DNT]"] = {
366099,
},
["Manastorm's Reaction - Vague [DNT]"] = {
366100,
},
["Manastorm's Reaction - Too Awesome Not to be Me [DNT]"] = {
366101,
},
["Puños de polvo pétreo"] = {
366116,
366117,
366118,
366119,
366120,
},
["Matriz luminosa"] = {
366121,
},
["Descifrado"] = {
366122,
368070,
},
["Fragmento de Vy"] = {
366123,
},
["Fragmento de Wo"] = {
366125,
},
["Fragmento de Urh"] = {
366127,
},
["Disfunción fortiálica"] = {
366129,
},
["Resplandor de crecimiento"] = {
366135,
},
["Aparece el devorador"] = {
366138,
},
["Resguardo oscuro"] = {
366139,
},
["Cancel Spells (DNT)"] = {
366140,
},
["Liberar clave"] = {
366141,
},
["Controlador de activador de área"] = {
366145,
366146,
366147,
},
["Agarre de nacimiento"] = {
366149,
},
["[DND] Create Cypher Anima Cell Maintain Summon Crystalized"] = {
366154,
},
["Reversión"] = {
366155,
367364,
},
["Pocopoc pacífico"] = {
366157,
366695,
},
["Portal de devorador"] = {
366158,
},
["Salvaguardas impresas"] = {
366159,
366229,
},
["Emanación toxiálica"] = {
366184,
},
["Tajo emergente"] = {
366187,
},
["Celeridad potenciada"] = {
366192,
},
["Golpes de luz sólida"] = {
366193,
366194,
},
["Heraldo del cosmos"] = {
366195,
366311,
},
["Emboscada de taquiones"] = {
366196,
366197,
366198,
366200,
},
["Saquear reliquias"] = {
366201,
},
["Bombardeo Cósmico"] = {
366203,
366206,
},
["[DNT] Hand Over Flowers"] = {
366205,
1216091,
},
["Translocator - Spell Visual [DNT]"] = {
366207,
368262,
},
["Cambiar color"] = {
366212,
376203,
},
["Pisotón duplicado"] = {
366216,
},
["Botón de gravedad"] = {
366217,
366231,
366274,
},
["[DNT] Duplicate Squish"] = {
366218,
},
["[DNT] Crowd Scene in Crucible"] = {
366219,
},
["Invocar sayaad"] = {
366222,
474381,
},
["[DNT] Visual"] = {
366225,
366226,
369081,
369084,
420029,
420976,
425044,
437364,
442558,
463339,
463706,
463824,
463826,
463827,
463850,
465861,
1214241,
1233679,
1250945,
1269325,
1269333,
1301379,
1307625,
},
["Machaque voraz"] = {
366227,
366228,
},
["[DNT] Ping Pocopoc"] = {
366230,
},
["Purify (Cast)"] = {
366235,
366386,
},
["[DNT] Kill Credit: Chromatic Rosid"] = {
366237,
},
["Vanished (DNT)"] = {
366238,
},
["Peletería de las Islas Dragón"] = {
366239,
366249,
},
["Joyería de las Islas Dragón"] = {
366240,
366250,
},
["Inscripción de las Islas Dragón"] = {
366241,
366251,
},
["Herboristería de las Islas Dragón"] = {
366242,
},
["Pesca de las Islas Dragón"] = {
366243,
366253,
},
["Ingeniería de las Islas Dragón"] = {
366244,
366254,
},
["Encantamiento de las Islas Dragón"] = {
366245,
366255,
},
["Cocina de las Islas Dragón"] = {
366246,
366256,
},
["Alquimia de las Islas Dragón"] = {
366248,
366261,
},
["Sastrería de las Islas Dragón"] = {
366258,
366262,
},
["Desollando"] = {
366259,
438934,
451243,
451244,
1224824,
},
["Desuello de las Islas Dragón"] = {
366263,
},
["Minería de las Islas Dragón"] = {
366264,
},
["Channel: Earth from Target (Orb) [DNT]"] = {
366266,
},
["Runas de compulsión"] = {
366268,
366284,
366285,
},
["Cuerpo de bronce y oro de Pocopoc"] = {
366270,
},
["Spoken to Visage (DNT)"] = {
366271,
},
["¡Trabajad más rápido!"] = {
366272,
},
["Channel: Earth to Target (Orb) [DNT]"] = {
366273,
},
["Channel: Lava from Target (Orb) [DNT]"] = {
366276,
},
["Protocolo de seguridad"] = {
366277,
366278,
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
["Encadenar supresión"] = {
366287,
},
["Machaque de fuerza"] = {
366288,
366289,
},
["Cámara de catalogador"] = {
366290,
372817,
372822,
385025,
385635,
386070,
386504,
400043,
403115,
404936,
406237,
406238,
420670,
420716,
420896,
444009,
448448,
1221728,
1221734,
1248154,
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
["Catálogo"] = {
366294,
372815,
406246,
407888,
},
["Lanzamiento forzado"] = {
366296,
},
["Deconstruir"] = {
366297,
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
["Bonus Aura (Accepts Override Points)"] = {
366306,
},
["Grillete de esencia"] = {
366307,
366310,
},
["Haciendo malabares"] = {
366308,
366313,
},
["[DNT] Summon Mites"] = {
366314,
},
["Blocker Aura [DNT]"] = {
366317,
394127,
396899,
398016,
399951,
407414,
428533,
450684,
450686,
450687,
450688,
450689,
450690,
463955,
1224357,
1224376,
1248111,
1308837,
1311116,
},
["Reforzar pacto: súcubo"] = {
366323,
},
["Núcleo de malabares"] = {
366324,
},
["Reforzar pacto: íncubo"] = {
366325,
},
["Sayaad al azar"] = {
366330,
},
["Invocar portal de devorador"] = {
366331,
},
["Visuals (DNT)"] = {
366332,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Malabares"] = {
366338,
366679,
366683,
},
["Highlight Aura [DNT]"] = {
366340,
398017,
407894,
1279196,
},
["Portal Proximity - Close [DNT]"] = {
366341,
},
["Núcleo quebrado"] = {
366342,
},
["Summon: Raft [DNT]"] = {
366343,
385027,
385643,
386079,
386500,
387195,
387340,
387346,
387354,
404931,
420663,
420893,
432362,
432365,
447166,
448401,
449615,
449616,
465499,
465502,
1249944,
1265429,
1289996,
},
["Portal Proximity - Medium [DNT]"] = {
366344,
},
["Portal Proximity - Far [DNT]"] = {
366345,
},
["Cancel Bonus Aura [DNT]"] = {
366346,
},
["Buff: Pull Lava Orb From Target (+Damage) (10s) [DNT]"] = {
366347,
},
["Portal Located - Cancel Auras [DNT]"] = {
366348,
},
["Spoken to Ve'nari (DNT)"] = {
366350,
},
["Síntesis de protoformas (montura)"] = {
366367,
},
["Síntesis de protoformas (mascota de duelo)"] = {
366368,
},
["[DNT] Energy Gain"] = {
366370,
387752,
390842,
422982,
440604,
445998,
1217172,
1224576,
1224577,
1225231,
1225235,
1235415,
1235416,
1236167,
1236168,
1243830,
1243831,
1247528,
1247529,
1289859,
1289860,
1289864,
1289869,
1311536,
1315205,
},
["Channel: Carry Barrel [DNT]"] = {
366371,
},
["Trituramundos"] = {
366372,
366374,
366377,
},
["Mysterious Aura (DNT)"] = {
366373,
},
["Channel: Carry Bone Wrap [DNT]"] = {
366375,
},
["Channel: Carry Bag(01/02) [DNT]"] = {
366376,
},
["Sudario estelar"] = {
366379,
},
["Channel: Carry Cooking Pot [DNT]"] = {
366380,
},
["Channel: Carry Incense [DNT]"] = {
366382,
},
["Can Have Glow and Behold Tracker Aura [DNT]"] = {
366383,
},
["Crear collar con púas del íncubo"] = {
366384,
},
["Channel: Carry Bone Bin [DNT]"] = {
366385,
},
["[DNT] Kill Credit: Sphere"] = {
366388,
},
["Ráfaga Cósmica"] = {
366389,
},
["Explosión Cósmica"] = {
366390,
1246207,
},
["Explosión dirigida"] = {
366391,
366392,
},
["Mutilación abrasadora"] = {
366393,
366394,
},
["[DNT] Broke Rock 1"] = {
366395,
},
["[DNT] Broke Rock 2"] = {
366396,
},
["Crear collar con púas del súcubo"] = {
366398,
},
["Recuerdo roto"] = {
366400,
},
["Sangre de Azeroth"] = {
366401,
366404,
},
["Azerita impetuosa"] = {
366405,
366408,
366410,
},
["Haz de fusión"] = {
366409,
366415,
},
["Energía Cósmica"] = {
366411,
451704,
},
["Esputo paralizador"] = {
366412,
366413,
366425,
},
["Locris Esper"] = {
366416,
366417,
366426,
366427,
},
["Invocar: ensamblaje de venado rúnico"] = {
366420,
366421,
368484,
368485,
},
["Redistribuir energía"] = {
366422,
366424,
366431,
366432,
366433,
368854,
368855,
368856,
368857,
},
["Nova de desintegración"] = {
366423,
},
["[DNT] Jiro Repair Tool"] = {
366429,
},
["Torno de génesis"] = {
366436,
369786,
},
["Envuelto en terror"] = {
366437,
366521,
},
["Derrame efímero"] = {
366438,
366466,
366467,
366469,
366470,
366471,
366472,
},
["[DND] Enhancement: Avoidance"] = {
366440,
},
["Terror envolvente"] = {
366441,
366476,
},
["[DND] Enhancement: Robustness"] = {
366442,
},
["[DND] Enhancement: Rigidity"] = {
366443,
},
["[DND] Enhancement: Critical Strike"] = {
366444,
},
["[DND] Enhancement: Toxicity"] = {
366445,
},
["[DND] Enhancement: Fault-Tolerance"] = {
366446,
},
["Threat"] = {
366447,
},
["[DND] Enhancement: Absorption"] = {
366450,
},
["[DND] Enhancement: Efficiency"] = {
366451,
},
["[DND] Enhancement: Extraction"] = {
366452,
},
["[DND] Enhancement: Haste"] = {
366453,
},
["[DND] Enhancement: Leech"] = {
366454,
},
["[DND] Enhancement: Maintainability"] = {
366455,
},
["[DND] Enhancement: Mastery"] = {
366456,
},
["[DND] Enhancement: Power"] = {
366457,
},
["[DND] Enhancement: Reflection"] = {
366458,
},
["[DND] Enhancement: Reliability"] = {
366459,
},
["[DND] Enhancement: Speed"] = {
366461,
},
["[DND] Enhancement: Stamina"] = {
366462,
},
["[DND] Enhancement: Versatility"] = {
366463,
},
["Centauro Maruuk"] = {
366465,
},
["Activar armagedón de Azeroth"] = {
366468,
},
["Cancelar invocación: ensamblaje de venado rúnico mágico"] = {
366473,
},
["[DNT] Give Repair Tool, Get Hammer"] = {
366488,
},
["Ojo perceptivo"] = {
366489,
},
["[DNT] Cancel Rock Auras"] = {
366494,
},
["¡Escarabajo estrujado!"] = {
366495,
366496,
},
["Uther"] = {
366497,
},
["[DND] Create Cypher Anima Cell - Crystalized"] = {
366543,
},
["[DNT] Inside Guardian Area"] = {
366544,
},
["Escudos"] = {
366548,
},
["Foco celeste"] = {
366552,
},
["Impulso inicial"] = {
366557,
},
["Retirada enjambradora"] = {
366559,
367410,
},
["Haz de globos de agua"] = {
366561,
},
["Añadir afijo de piedra angular: Velada"] = {
366563,
},
["Nova ancestral"] = {
366564,
366610,
366655,
366858,
366859,
},
["Nodo aprendido terrestre 02"] = {
366577,
},
["Highmountain History credit [DNT]"] = {
366589,
},
["Dormant Chamber Treasure 01 [DNT]"] = {
366592,
},
["Dormant Chamber Treasure 02 [DNT]"] = {
366594,
},
["Dormant Chamber Treasure 03 [DNT]"] = {
366595,
},
["Dormant Chamber Treasure 04 [DNT]"] = {
366596,
},
["Dormant Chamber Treasure 05 [DNT]"] = {
366597,
},
["Dormant Chamber Treasure 06 [DNT]"] = {
366598,
},
["Dormant Chamber Treasure 07 [DNT]"] = {
366599,
},
["Plasma radiante"] = {
366606,
368075,
},
["Teletransporte a: Hogar Inmortal"] = {
366611,
},
["Extraer esencia efímera"] = {
366612,
366615,
366616,
366618,
},
["Gusano de teletransporte 1"] = {
366613,
},
["Gusano de teletransporte 2"] = {
366622,
},
["[DNT] Reset Fight Heartbeat"] = {
366623,
366624,
},
["Indumentaria: Exoplacas de autómata vil"] = {
366626,
},
["Moldeando"] = {
366628,
441849,
444278,
},
["RTC: Dracthyr Intro - Alliance"] = {
366638,
},
["Worm Trash Room Cleared"] = {
366640,
366641,
},
["[DNT] Set Achievement State"] = {
366642,
},
["[DNT] Cancel Summon Poco"] = {
366644,
},
["Dragón nimbo magenta"] = {
366647,
},
["RP Chat Bubble on Vereesa"] = {
366648,
},
["Windrunners RP Heard"] = {
366650,
},
["Partícula astral"] = {
366651,
},
["Gusano de teletransporte principal"] = {
366654,
},
["Ayudante prefabricado"] = {
366656,
368207,
368208,
368210,
},
["Progenitor Rune 3 Widget Icon Spell - Undiscovered (DNT)"] = {
366658,
},
["Hechizo de icono de cachivache de runa de progenitor 1 - Sin descubrir (ADC)"] = {
366659,
},
["Hechizo de icono de cachivache de runa de progenitor 8 - Sin descubrir (ADC)"] = {
366660,
},
["Progenitor Rune 10 Widget Icon Spell - Undiscovered (DNT)"] = {
366661,
},
["Hechizo de icono de cachivache de runa de progenitor 4 - Sin descubrir (ADC)"] = {
366662,
},
["Progenitor Rune 9 Widget Icon Spell - Undiscovered (DNT)"] = {
366663,
},
["Progenitor Rune 12 Widget Icon Spell - Undiscovered (DNT)"] = {
366664,
},
["Erupción profana"] = {
366665,
},
["Acceder a las reservas áuricas"] = {
366667,
},
["Recuperar la reserva de ánima portátil"] = {
366668,
},
["Generar especie codificada"] = {
366669,
},
["Restaurar potencias de génesis"] = {
366670,
},
["Mezclar componentes de utilidad"] = {
366671,
},
["Instrumento de combate complementario de síntesis"] = {
366672,
},
["Impacto de orbe errático"] = {
366673,
},
["Cancelación de anillo"] = {
366675,
},
["Empujón de esquema"] = {
366676,
},
["Quiebramundos"] = {
366677,
366678,
366776,
},
["Penguin Soul"] = {
366680,
},
["Va"] = {
366681,
},
["Errático"] = {
366682,
},
["Polvo de gusano"] = {
366686,
},
["[DNT] Ping Pocopoc Treasure"] = {
366688,
},
["Machaque Cósmico"] = {
366689,
},
["Play Movie [DNT]"] = {
366690,
},
["Pocopoc intrépido"] = {
366697,
},
["Fin de la gravedad"] = {
366701,
},
["Aurélido de Pocopoc"] = {
366702,
},
["Radiación de azerita"] = {
366703,
},
["Cosmético - Estado muerto - Vis condicionada"] = {
366705,
},
["Area Searched - Sound Only"] = {
366707,
},
["Descarga fétida"] = {
366710,
428889,
},
["Pocopovaliente"] = {
366711,
366718,
},
["Indumentaria: Vestimentas del Valarjar honorable"] = {
366715,
},
["Colapso espacial"] = {
366716,
},
["[DNT] Search"] = {
366717,
},
["A Fel Path Through Time: On Aura Removed Start Quest"] = {
366721,
},
["[DNT] Chest Mount Jelly"] = {
366722,
},
["Carnicería cavadora"] = {
366724,
366726,
366727,
366733,
},
["[DNT] Ping Chest"] = {
366728,
},
["Eyección arqueada"] = {
366729,
366730,
366731,
},
["[DNT] Architect's Barrier"] = {
366732,
},
["Pepepec"] = {
366734,
366735,
},
["Vuelo en Zereth Mortis"] = {
366736,
},
["Liberar a Azurathel"] = {
366737,
},
["[DNT] Dimensional Falls Cave"] = {
366740,
},
["Bien superior - Horda"] = {
366741,
},
["Bien superior - Alianza"] = {
366742,
},
["Mecanismo resplandeciente"] = {
366743,
},
["Portal a Torghast"] = {
366748,
},
["[DNT] Jiro Channel Visual"] = {
366751,
},
["Trampa de estasis del continuo"] = {
366752,
},
["Arsenal: armamento Hierro Negro"] = {
366756,
},
["Secretos arrebatados"] = {
366757,
366884,
},
["Asalto de hiperluz"] = {
366758,
366759,
},
["[DNT] Pet Creature"] = {
366762,
},
["Alma reconstituyente"] = {
366767,
366768,
},
["[DNT]Cancel Pet Creature"] = {
366770,
},
["Abandonar a Azurathel"] = {
366771,
},
["Amalgama espiritual"] = {
366773,
},
["Azerita consumida"] = {
366777,
366778,
369794,
},
["Azerita mancillada"] = {
366781,
366782,
},
["Sistema hidráulico alto a medio (Destrucción)"] = {
366785,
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
366793,
366794,
},
["[DNT] RP Chat Bubble on Taelia"] = {
366795,
},
["[DNT] Taelia/Bolvar RP Heard"] = {
366796,
},
["Haz potenciador"] = {
366797,
366798,
366804,
366964,
},
["Cypher Console Interact [DNT]"] = {
366811,
},
["Impulso de avance"] = {
366820,
},
["Núcleo radioactivo"] = {
366822,
366943,
},
["Patrón de evocación"] = {
366828,
366829,
366830,
366832,
366922,
},
["Pequeño Maka'jin"] = {
366833,
},
["Llave Arcana"] = {
366834,
},
["Bloqueo de teletransportador"] = {
366835,
366836,
366837,
366838,
},
["Teletransporte hacia arriba"] = {
366840,
367288,
},
["Pippin"] = {
366841,
},
["Drazka'zet el Colérico"] = {
366842,
},
["Anulación de cérvido"] = {
366843,
366844,
},
["Fuente corruptora"] = {
366845,
},
["Palabra de dominación: dolor"] = {
366849,
},
["Domination Word: Pain Lockout"] = {
366850,
},
["Throw Fruit: Target Selector [DNT]"] = {
366852,
},
["Travesura"] = {
366853,
396070,
1304551,
1304552,
1304553,
1304554,
1304830,
},
["[DNT] Screechflight Totem Channeling"] = {
366854,
367225,
},
["Bee Soul"] = {
366857,
},
["Esfera de cavilación de los Iluminados"] = {
366861,
},
["[DNT] Start Wave 1 Ping"] = {
366862,
},
["[DNT] Wave Event Reset Ping"] = {
366863,
},
["Ping Merl"] = {
366864,
},
["[DNT] Start Wave 2 Ping"] = {
366865,
},
["Destruir Automa"] = {
366868,
366968,
},
["[DNT] Start Wave 3 Ping"] = {
366870,
},
["[DNT] Start Wave 4 Ping"] = {
366871,
},
["Final infeliz"] = {
366872,
},
["[DNT] Start Wave 5 Ping"] = {
366873,
},
["[DNT] Orb Charging"] = {
366875,
},
["Hoja cauterizadora"] = {
366876,
366890,
},
["Pocopoc regio encantador"] = {
366877,
366883,
},
["Activador de área de impresora 3D"] = {
366878,
},
["[DNT] Orb Charged Explosion"] = {
366879,
},
["Impresora 3D corrupta"] = {
366880,
},
["Incienso de infinidad"] = {
366882,
},
["[DNT] Ping Wave Controller- Wave 1 Complete"] = {
366885,
},
["[DNT] Ping Wave Controller- Wave Complete 2"] = {
366887,
},
["[DNT] Ping Wave Controller- Wave 3 Complete"] = {
366888,
},
["[DNT] Ping Wave Controller- Wave 4 Complete"] = {
366889,
},
["Renombrar íncubo"] = {
366891,
},
["Engendrar bruto"] = {
366892,
},
["Exit [DNT]"] = {
366906,
448424,
},
["Barra de energía del prototipo de la absolución"] = {
366911,
},
["Pick Up Orb [DNT]"] = {
366912,
},
["Desaparición de ayuda"] = {
366913,
},
["Sinergia"] = {
366919,
366920,
366921,
},
["Fingir muerte permanente (durmiendo)"] = {
366923,
},
["Foco dorado"] = {
366924,
},
["Anduin and Greymane RP Heard"] = {
366925,
},
["Foco etéreo"] = {
366927,
},
["RP Chat Bubble on Greymane"] = {
366928,
},
["Un montón de agujeros de pesca"] = {
366929,
},
["Hito de nido"] = {
366930,
},
["Lor'themar and Greymane RP Heard"] = {
366932,
},
["RP Chat Bubble on Lor'themar"] = {
366934,
},
["Esfuerzo de Zereth Mortis"] = {
366935,
},
["Artilugios de Xy'rath"] = {
366937,
},
["Salva de hiperluz"] = {
366938,
},
["Red de utilidad de Xy'rath"] = {
366939,
366942,
366944,
},
["Piedra de hogar de los Iluminados"] = {
366945,
},
["Contactando"] = {
366948,
472213,
},
["Lor'themar and Baine RP Heard"] = {
366952,
},
["RP Chat Bubble on Baine"] = {
366954,
},
["Destrozamundos"] = {
366955,
367050,
367051,
367053,
367054,
},
["Desbloquear conocimiento contraltonio"] = {
366957,
},
["Pelagos and Kleia RP Heard"] = {
366958,
},
["RP Chat Bubble on Pelagos"] = {
366959,
},
["Test Reveal Taxi Nodes"] = {
366960,
},
["RP Chat Bubble on Tal-Inara"] = {
366961,
},
["Ash'adar, presagista del Alba"] = {
366962,
},
["Enclave Secundus revelado"] = {
366963,
},
["Engendrar Automa"] = {
366965,
},
["Bomba de humo de Xy'rath"] = {
366972,
},
["Builder Charge 2 [DNT]"] = {
366974,
},
["Gravid Repose Locus Used - Player [DNT]"] = {
366977,
},
["Cuásar inestable"] = {
366978,
366980,
366992,
367010,
370815,
},
["Quest UI Helper [DNT]"] = {
366981,
},
["Is Above Ground Level [DNT]"] = {
366982,
},
["[DNT] Wave Event Reset Controller Ping"] = {
366984,
},
["Teletransporte a Zereth Mortis"] = {
366985,
366986,
366987,
366988,
366989,
366990,
366991,
},
["Is in Inner Chamber [DNT]"] = {
366993,
},
["[DNT] Pet Safety Trigger"] = {
366998,
367012,
367023,
},
["Crédito - Eyectar"] = {
367005,
},
["Darion and Bolvar RP Heard"] = {
367008,
},
["RP Chat Bubble on Bolvar"] = {
367011,
370859,
},
["Matriz de traslado de los Especuladores"] = {
367013,
},
["[DNT] Clones Up"] = {
367018,
},
["[DNT] Cancel Clones Up"] = {
367019,
},
["Alijo bomba de Xy'rath"] = {
367021,
},
["[DNT] Pet Exclusion Aura"] = {
367022,
},
["Cosmético de Las Fauces disparando a Automa"] = {
367024,
367025,
},
["Alijo abierto de Xy'rath"] = {
367026,
},
["Teleporter Tile Visual [DNT]"] = {
367028,
367033,
367034,
367035,
},
["Corona de flores bonita"] = {
367029,
},
["Atuendo de repuesto de Xy'rath"] = {
367036,
453927,
},
["Teletransporte del láser de Las Fauces"] = {
367038,
367039,
367040,
367044,
367045,
367046,
},
["Teletransporte del láser de los Automa"] = {
367041,
367042,
367043,
367047,
367048,
367049,
},
["Exquisitez de terciopelo rojo"] = {
367052,
367057,
},
["Enlightened Pondering"] = {
367056,
},
["Paso de barrera Arcana"] = {
367072,
},
["[DNT] Around Genesis Fields"] = {
367074,
},
["Cepo primigenio"] = {
367076,
367077,
},
["Barrera de fase"] = {
367078,
},
["Temblores sísmicos"] = {
367079,
367080,
367082,
367949,
368744,
368907,
368985,
368987,
369247,
369248,
},
["Change Grip Aura Stacks (Current Target) [DNT]"] = {
367101,
},
["Change Grip Aura Stacks (Self) [DNT]"] = {
367102,
388158,
389428,
},
["[DNT] Senses Sync Area Limit"] = {
367103,
},
["[DNT]  Ping Firim Clone"] = {
367107,
},
["Tirar fruta"] = {
367111,
367175,
},
["[DNT] Ping Firim RTC Done"] = {
367112,
},
["[DNT] Ping Poco RTC Done"] = {
367113,
},
["[DNT] Destroy All Eggs!"] = {
367116,
},
["[DNT] Carrying Eggs"] = {
367118,
},
["Runa vantus: Skolex, el Saqueador Insaciable"] = {
367120,
367121,
},
["Runa vantus: Dausegne, el Oráculo Caído"] = {
367125,
367126,
},
["Runa vantus: Panteón de prototipos"] = {
367127,
367128,
},
["Runa vantus: Lihuvim, Arquitecto de Principios"] = {
367129,
367130,
},
["Runa vantus: Halondrus el Reivindicador"] = {
367131,
367132,
},
["Runa vantus: Anduin Wrynn"] = {
367133,
367134,
},
["Runa vantus: Señores del Terror"] = {
367135,
367136,
},
["[DNT] Pollinate"] = {
367137,
},
["[DNT] Scale Up"] = {
367138,
},
["Runa vantus: Rygelon"] = {
367139,
367140,
},
["Hazard Blocker Check [DNT]"] = {
367141,
387557,
388157,
389427,
391540,
397497,
},
["Runa vantus: El Carcelero, Zovaal"] = {
367142,
367143,
},
["[DNT] Pollinate Complete!"] = {
367145,
},
["Desprendimiento de escombros aleatorio"] = {
367146,
},
["[DNT] Summon Treasure"] = {
367149,
367396,
367452,
1284711,
},
["Crear Tierra despierta"] = {
367152,
},
["[DNT] Full Scale"] = {
367153,
},
["Guía del viento: truenagarto"] = {
367154,
},
["¡Percepción!"] = {
367155,
},
["¡Ingenioso!"] = {
367158,
},
["[DNT] Pollen Visual"] = {
367160,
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
["Cosmético de teletransporte de trasladador ancestral de PNJ"] = {
367164,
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
["Escena: ¡dragones!"] = {
367168,
375007,
},
["Servidor naciente derrotado"] = {
367169,
},
["Conversación de escena 0025 JR"] = {
367174,
369309,
369310,
},
["Construction Site Duration [DNT]"] = {
367182,
},
["Conversación de escena 0031 JR"] = {
367183,
},
["Conversación de escena 0032 JR"] = {
367184,
369057,
},
["Reproducir escena 031 o 032"] = {
367185,
},
["[DNT] Passed Through"] = {
367188,
},
["Robot de taller servicial"] = {
367189,
},
["JZB Test Mount"] = {
367190,
},
["Sable distintivo de Xy'rath"] = {
367191,
},
["Baluarte de progenitor"] = {
367193,
367194,
},
["Activador de área de trampilla"] = {
367195,
},
["Visual: Taunt [DNT]"] = {
367196,
},
["Aura de trampilla"] = {
367197,
},
["Reliquia de progenitor inestable"] = {
367199,
},
["Círculo musical de jiro"] = {
367202,
367203,
367204,
367205,
367207,
367208,
367209,
367210,
},
["Golpes corruptores"] = {
367211,
367212,
},
["Marcar Mi"] = {
367213,
367219,
},
["Marcar Fa"] = {
367216,
},
["Marcar Sol"] = {
367218,
},
["Esencia efímera inestable"] = {
367220,
367221,
},
["Portar la Luz"] = {
367223,
},
["Florecimiento espiritual"] = {
367226,
367230,
367231,
382731,
409894,
1244312,
},
["Tormento resonante"] = {
367227,
367228,
},
["Purificar radiancia"] = {
367229,
},
["Marcar beneficio de vigilancia"] = {
367232,
},
["Add Aura Stacks - Progenitor Power + 90 (DNT)"] = {
367233,
},
["Channel: Look Through Right Eye [DNT]"] = {
367234,
},
["Aura: Dirt Climber's Gear [DNT]"] = {
367235,
371800,
},
["Mochila de pociones portátil"] = {
367237,
},
["Summon [DNT]"] = {
367239,
367525,
401028,
425158,
463221,
1214061,
1234854,
1269359,
1279085,
},
["Establecer diseño de planta 3"] = {
367240,
},
["El primer sigilo"] = {
367241,
},
["Elegía de los Eternos"] = {
367246,
369438,
369439,
369544,
},
["El resguardo roto"] = {
367247,
},
["Ping Creatures [DNT]"] = {
367249,
},
["Foco viridiano"] = {
367250,
},
["Prueba diminuta"] = {
367252,
},
["Prueba enorme"] = {
367253,
},
["Reliquia de progenitor enorme"] = {
367274,
},
["Esencia efímera incapacitante"] = {
367275,
367276,
},
["Reliquia de progenitor corrupta"] = {
367277,
},
["Esencia efímera debilitante"] = {
367278,
367279,
},
["Activador de salud de P2"] = {
367280,
367282,
},
["Activador de salud de P3"] = {
367281,
367287,
},
["Quitar toda la sangre de Azeroth"] = {
367284,
},
["[DNT] Place Eggs Visual"] = {
367291,
},
["Ofrenda para los Primeros"] = {
367293,
},
["Sheep Soul"] = {
367295,
},
["Bat Soul"] = {
367296,
},
["Implosión Cósmica"] = {
367298,
},
["Donar: cajón de suministros de caza"] = {
367300,
},
["Suministros de cazador de las llanuras"] = {
367301,
},
["Quest Complete: Climb (Dirt) (JDA)"] = {
367302,
},
["Overload Cache"] = {
367305,
367334,
367335,
},
["Reproducir película: [FBA] final de la banda de Anduin"] = {
367306,
},
["Ingenio del arquitecto"] = {
367307,
368203,
368937,
368976,
},
["Reproducir película del final de la banda del Carcelero"] = {
367308,
},
["Reproducir escena/película: [IBC] introducción de la banda del Carcelero"] = {
367309,
},
["Bombardeo fulgurante"] = {
367310,
367312,
367313,
367314,
},
["[DNT] Abandon - Questgiver Returns"] = {
367311,
},
["Creación de prototipos de gasterópodo"] = {
367315,
},
["Andarín salvaje"] = {
367317,
367338,
},
["Aguijonero sobrecargado"] = {
367318,
},
["Lamido"] = {
367322,
367339,
},
["Cosmético de anillos"] = {
367324,
},
["Luminosidad prismática"] = {
367325,
},
["Brillantemente crítico"] = {
367327,
},
["Salto hacia delante"] = {
367328,
},
["Lanzamiento de caparazón"] = {
367329,
},
["Profusión efímera"] = {
367330,
},
["Círculo cantarín"] = {
367331,
},
["Aprendizaje positivo"] = {
367332,
367425,
},
["Protoforja de bolsillo"] = {
367333,
368710,
368723,
368726,
},
["Progenie del festín infinito"] = {
367336,
},
["Subrutinas adaptables"] = {
367342,
367343,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 3"] = {
367348,
},
["Indumentaria: Ajuar de medianoche de errante"] = {
367350,
},
["Orbe de logro"] = {
367359,
},
["Kill Credit: Archives Rescued"] = {
367360,
},
["Climb: Progression Aura [DNT]"] = {
367362,
},
["Reforging"] = {
367365,
367366,
367367,
},
["[DNT] Nest Hit Ground Validate"] = {
367368,
},
["[DNT] Summon Bees"] = {
367373,
},
["Pocopoc"] = {
367376,
},
["Ride Orb (DNT)"] = {
367378,
},
["Tormenta de follaje"] = {
367379,
367380,
},
["Andarines salvajes"] = {
367385,
},
["Glifo del lupino espectral"] = {
367387,
367389,
},
["Lupino espectral"] = {
367388,
},
["Glifo del vulpino espectral"] = {
367391,
367393,
},
["Vulpino espectral"] = {
367392,
},
["Efecto visual de logro Runa de condenación"] = {
367401,
},
["Is On Summit [DNT]"] = {
367402,
},
["Aprendizaje negativo"] = {
367403,
367423,
},
["Colección de logros"] = {
367404,
},
["Aumento eterno"] = {
367405,
},
["Quemaduras sódicas"] = {
367406,
},
["Descuajaringar armadura"] = {
367413,
368171,
368174,
368219,
},
["Senda del mercader espabilado"] = {
367416,
},
["[DNT] Boss Emote - Controller Siphoning Power"] = {
367417,
},
["Channel: Push Water Current [DNT]"] = {
367419,
377530,
},
["Conductos gratuitos"] = {
367421,
},
["Ritual de dominación"] = {
367432,
367437,
},
["[DNT] Kicked the Hornet's Nest"] = {
367434,
},
["[DNT] Set to Has Kicked Record"] = {
367435,
},
["[DNT] Cancel Kicked the Hornet's Nest"] = {
367436,
},
["Conversación - Íncubo de Suramar"] = {
367439,
},
["[DNT] Complete Tracking Quest"] = {
367441,
376589,
376590,
376591,
376594,
376649,
376651,
376652,
376653,
376654,
384555,
384716,
392156,
392588,
396185,
398639,
398644,
398648,
398662,
398670,
398674,
399758,
400048,
408118,
408135,
408329,
420057,
426353,
443002,
1225776,
},
["[DNT] Summon Nest"] = {
367442,
},
["Conversación - Íncubo de Azsuna"] = {
367443,
},
["Conversación - Íncubo de Monte Alto"] = {
367444,
},
["Conversación - Íncubo de Tormenheim"] = {
367445,
},
["Conversación - Íncubo de Val'sharah"] = {
367448,
},
["Minimizar"] = {
367453,
367497,
},
["Huevo de avispa"] = {
367454,
},
["Brillantemente magistral"] = {
367455,
},
["Pocopoc minimizado"] = {
367456,
},
["Brillantemente versátil"] = {
367457,
},
["Brillantemente raudo"] = {
367458,
},
["Huevo aplastado"] = {
367459,
},
["Avispa en eclosión"] = {
367460,
},
["Cancelar minimización"] = {
367461,
},
["[DNT] Nest Summon Gone Tracker"] = {
367462,
},
["[DNT] Summon Devourers"] = {
367463,
},
["Cara o cruz"] = {
367464,
},
["Cara"] = {
367466,
},
["Cruz"] = {
367467,
},
["Activar nodo de taxi de Anduin"] = {
367468,
},
["Instrumento de difusión de protector"] = {
367470,
367471,
367472,
},
["Barra de energía de Pocopoc"] = {
367474,
367475,
},
["Re"] = {
367477,
},
["[DNT] Do"] = {
367478,
},
["[DNT] Re"] = {
367479,
},
["[DNT] Mi"] = {
367480,
},
["Mordedura sangrienta"] = {
367481,
384136,
396654,
},
["[DNT] Fa"] = {
367482,
},
["[DNT] Sparkle  Rune"] = {
367483,
},
["Desgarre sañoso"] = {
367484,
367485,
384150,
},
["Ola de polvo"] = {
367486,
},
["La"] = {
367487,
},
["Mi"] = {
367490,
},
["Si"] = {
367491,
},
["Do"] = {
367492,
},
["Fa"] = {
367493,
},
["Pararrayos Shikaar"] = {
367498,
},
["Memoria silábica"] = {
367499,
},
["Carcajada espantosa"] = {
367500,
400386,
1214680,
},
["[DNT] Locks Visual"] = {
367501,
},
["Descarga persistente"] = {
367502,
367522,
},
["Estallido de hiperluz"] = {
367508,
},
["Suministro limitado"] = {
367513,
},
["Inspeccionando mercancías"] = {
367514,
},
["Eliminar acumulación de pociones"] = {
367515,
},
["Ping Creatures 2 [DNT]"] = {
367520,
},
["Descarga de hueso"] = {
367521,
382621,
472072,
},
["Poder insoportable"] = {
367523,
},
["Engendrar especulador"] = {
367524,
368400,
471194,
},
["Misil exterminador"] = {
367527,
},
["Escudo de salud desviado"] = {
367530,
368383,
368903,
},
["Portal de devorador sublime"] = {
367531,
},
["Succión de falla sublime"] = {
367532,
},
["Emersión de Skolex"] = {
367533,
},
["Succión de falla"] = {
367534,
},
["Cosmético de correteador"] = {
367535,
},
["Activación de extractor"] = {
367536,
},
["Destruir jurafauces"] = {
367537,
367538,
367654,
},
["[DNT] Cancel all Rune Auras"] = {
367550,
},
["[DNT] Complete Puzzle Tracking Quest"] = {
367552,
},
["Purga oscura"] = {
367554,
367569,
},
["Temperatura óptima del núcleo"] = {
367555,
},
["Dragonhawk Soul"] = {
367558,
},
["Elekk Soul"] = {
367559,
},
["Tallstrider Soul"] = {
367560,
},
["Pig Soul"] = {
367562,
},
["[DNT] Screechflight Beam Channeling"] = {
367564,
},
["Crear vesania despierta"] = {
367567,
},
["Transformación protopológica"] = {
367568,
},
["Bajo el fuego"] = {
367570,
},
["Baluarte de génesis"] = {
367573,
},
["Indumentaria: Campanillas de arlequín de la Luna Negra"] = {
367579,
},
["El combatiente detecta al jugador"] = {
367580,
367581,
},
["Indumentaria: Ropas violetas de vagabundo"] = {
367582,
},
["Indumentaria: Ajuar violeta de errante"] = {
367583,
},
["Descomposición ambiental"] = {
367584,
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
["Nudillos de draconio"] = {
367595,
},
["Puntilla de draconio"] = {
367596,
},
["Estilete de draconio"] = {
367597,
},
["Gran maza de draconio"] = {
367598,
},
["Espada de draconio"] = {
367599,
},
["Hacha de draconio"] = {
367600,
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
["Brazales de placas de expedicionario"] = {
367609,
},
["Botas de placas de expedicionario"] = {
367610,
},
["Cinto de expedicionario experto"] = {
367611,
},
["Guardamuñecas aliadas de camaradería"] = {
367614,
395959,
395965,
396174,
},
["Peto aliado de generosidad"] = {
367615,
},
["Botas de guerra furiosas de impunidad"] = {
367616,
371841,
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
["Estrella malvada potenciada"] = {
367621,
367631,
367632,
367634,
369353,
},
["Defensor de magma primigenio"] = {
367622,
},
["Escudo del hogar"] = {
367623,
372031,
372032,
},
["Aura de espejo"] = {
367626,
},
["Indumentaria: Munición de trampero"] = {
367627,
},
["Indumentaria: Cadenas del Valarjar honorable"] = {
367633,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
},
["Indumentaria: Ajuar azur de errante"] = {
367637,
},
["Indumentaria: Ropas azures de vagabundo"] = {
367638,
},
["Quitar a Plumaliviana"] = {
367639,
367640,
},
["Trigger P1 A Broadcast [DNT]"] = {
367641,
},
["Dominar manifestación"] = {
367642,
},
["Trigger P1 B Broadcast [DNT]"] = {
367644,
},
["Trigger P2 A Broadcast [DNT]"] = {
367645,
},
["Trigger P2 B Broadcast [DNT]"] = {
367646,
},
["Trigger P3 A Broadcast [DNT]"] = {
367647,
},
["Trigger P3 B Broadcast [DNT]"] = {
367648,
},
["Trigger P3 C Broadcast [DNT]"] = {
367649,
},
["Trigger P3 D Broadcast [DNT]"] = {
367650,
},
["Tenacidad del superviviente"] = {
367651,
},
["Dentellada de veneno"] = {
367652,
368155,
},
["[DNT] Pylon Activation Credit"] = {
367653,
},
["Captación de la Luz"] = {
367658,
},
["[DNT] Ping Pelagos"] = {
367660,
},
["Visual: Disappear [DNT]"] = {
367667,
},
["Visual: Time Ending [DNT]"] = {
367668,
},
["Manifestar patrón"] = {
367669,
},
["Lupino ligado al corazón"] = {
367673,
367704,
},
["Gran vermis atiborrada de esencia abisal"] = {
367676,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["Escalado"] = {
367678,
},
["Invocar blasfemia"] = {
367679,
387160,
},
["Cabezazo de vombata"] = {
367682,
367687,
367689,
},
["Monitor de salud de Azeroth"] = {
367683,
},
["Activador de salud de Azeroth"] = {
367685,
},
["[DNT] Afterlife Core Spawn"] = {
367690,
367691,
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
["Reintegración de esquema: lupino ligado al corazón"] = {
367703,
},
["Crisol"] = {
367706,
},
["Aleación de Pirofrío"] = {
367712,
},
["Aleación abrasada de obsidiana"] = {
367713,
},
["Aleación furiosa"] = {
367714,
},
["Key"] = {
367715,
},
["Tajo de lupino"] = {
367722,
367726,
},
["Aplicar barda Roca Negra"] = {
367725,
367727,
},
["Seguidores de Alamuerte: forzar reacción"] = {
367730,
},
["[DNT] Teleport Out of Vessel Chamber"] = {
367731,
},
["Egbob"] = {
367732,
},
["Sabiduría de accipítrido"] = {
367733,
367734,
},
["Hum A [DNT]"] = {
367736,
},
["Hum B [DNT]"] = {
367737,
},
["Hum C [DNT]"] = {
367738,
},
["Tití lazarillo"] = {
367743,
},
["Open Window: Explorers - Cataloger's Camp [DNT]"] = {
367744,
},
["Camera: UI Widget + Progression [DNT]"] = {
367745,
448447,
},
["Zumbi"] = {
367748,
},
["Película"] = {
367749,
},
["Blocker Aura: Ability 1 (Camera) [DNT]"] = {
367750,
},
["Blocker Aura: Ability 2 (Camera) [DNT]"] = {
367751,
},
["Blocker Aura: Ability 3 (Camera) [DNT]"] = {
367752,
},
["Blocker Aura: Ability 4 (Camera) [DNT]"] = {
367753,
},
["Blocker Aura: Ability 5 (Camera) [DNT]"] = {
367754,
},
["Blocker Aura: Ability 6 (Camera) [DNT]"] = {
367755,
},
["[DNT] Invis"] = {
367757,
},
["[DNT] See Ball"] = {
367758,
},
["Sacudida Cósmica"] = {
367760,
367761,
367762,
},
["[DNT] Create Item"] = {
367766,
418601,
418764,
418765,
418766,
422645,
422650,
422657,
422658,
422660,
422661,
422662,
422664,
451915,
1221554,
1259400,
1284749,
},
["[DNT] Destroy Item"] = {
367767,
397517,
413098,
432328,
433267,
462975,
},
["Garrlok"] = {
367768,
},
["Desterrar alma"] = {
367771,
},
["Reflejo exacto de engendro (ignorar Cambio de fase, cosmético de fantasma)"] = {
367772,
},
["Haz de agua 2"] = {
367773,
},
["Cancelar Alma perdida"] = {
367774,
},
["Alma exiliada"] = {
367775,
},
["Chascapezuña"] = {
367778,
},
["Formaciones Cósmicas"] = {
367779,
367780,
367781,
},
["Hidden Cooldown for Glimmer of Satisfaction [DNT]"] = {
367782,
},
["Award Glimmer of Satisfaction [DNT]"] = {
367783,
},
["Recargar película"] = {
367786,
},
["Blandir corcesca"] = {
367787,
},
["Shoo Pest [NYI]"] = {
367789,
},
["[DNT] Armored Dog Dissolve In"] = {
367790,
},
["Mejora de artilugio pictrónico"] = {
367791,
},
["Funda para películas de extracción rápida"] = {
367793,
},
["Roca de la suerte"] = {
367794,
},
["Vigía de la cazadora"] = {
367800,
},
["Fragmento de falla palpitante"] = {
367802,
368747,
368775,
},
["Alijo de tesoros adquiridos"] = {
367804,
367805,
},
["[DNT] Summon: Aethas"] = {
367806,
367845,
367856,
},
["Impacto de rompetierra"] = {
367808,
368634,
369068,
369069,
369070,
},
["[DNT] Ping Summons - SE"] = {
367809,
367810,
367812,
},
["[DNT] Maintain Summons: Aethas - SE"] = {
367811,
},
["Under Construction - Preview Visual (JDA)"] = {
367814,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
368876,
368882,
407722,
414736,
414737,
414738,
},
["Conversación iniciada de evento basura de escena JR 009"] = {
367817,
},
["[DNT] Ping Ward - SE"] = {
367818,
},
["Existencia blasfema"] = {
367819,
387162,
},
["Interacción genérica de oro alfa"] = {
367820,
},
["[DNT] Activating Ward"] = {
367821,
},
["[DNT] Summon: Rommath"] = {
367822,
367846,
367857,
},
["[DNT] Maintain Summons: Rommath - SE"] = {
367823,
},
["Conversación finalizada de evento basura de escena JR 009"] = {
367825,
},
["Tortuga de batalla verde salvaje"] = {
367826,
},
["Council Trash Room Cleared"] = {
367827,
367828,
},
["Corrupción deliberada"] = {
367831,
},
["Waterfall Splash [DNT]"] = {
367833,
385692,
385821,
385826,
386155,
391697,
391702,
391703,
391704,
391706,
},
["Elder Ara Leaves ZM [DNT]"] = {
367834,
},
["Núcleo de intensidad del Reivindicador"] = {
367835,
367836,
368894,
368932,
},
["Halondrus"] = {
367837,
},
["Visual: Reading [DNT]"] = {
367839,
407662,
1221514,
1251894,
},
["[DNT] Ping Summons - SW"] = {
367842,
367843,
367844,
},
["[DNT] Maintain Summons: Rommath - SW"] = {
367847,
},
["[DNT] Maintain Summons: Aethas - SW"] = {
367848,
},
["[DNT] Ping Ward - SW"] = {
367850,
},
["Teleport to Docks [DNT]"] = {
367852,
385028,
385648,
386084,
386502,
387207,
387418,
407760,
420681,
420904,
447158,
448420,
449657,
449658,
465551,
465552,
},
["[DNT] Ping Summons - N"] = {
367853,
367854,
367855,
},
["[DNT] Maintain Summons: Rommath - N"] = {
367858,
},
["[DNT] Maintain Summons: Aethas - N"] = {
367859,
},
["Elemental estabilizado"] = {
367861,
},
["[DNT] Ping Ward - N"] = {
367862,
},
["[DNT] Cancel Aethas Summons"] = {
367863,
367866,
367868,
},
["[DNT] Cancel Rommath Summons"] = {
367864,
367867,
367869,
},
["[DNT] On Abandon"] = {
367865,
368264,
373028,
374652,
396912,
1241510,
1241890,
1242099,
1244612,
1279018,
1279059,
1279737,
1281330,
1281380,
1287160,
1287335,
},
["Kodo de asedio acorazado"] = {
367875,
},
["[DNT] TEST LAUNCHER"] = {
367876,
},
["Componente opcional de Zereth Mortis"] = {
367878,
},
["Caja de pensamientos intrusiva"] = {
367885,
368785,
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
["[DNT] Side 10 - Pt 1 - Ping Wave Controller"] = {
367899,
},
["Infusión celestial"] = {
367907,
1241059,
},
["Restabilized Area (DNT)"] = {
367908,
},
["Ira resonante"] = {
367910,
367937,
},
["Gasa resonante"] = {
367911,
367938,
},
["Caparazón resonante"] = {
367912,
367939,
},
["Mucosidad resonante"] = {
367913,
367940,
},
["Recrecimiento resonante"] = {
367914,
367941,
},
["Invocar descomposición"] = {
367919,
367920,
367923,
},
["Eclipse sombrío"] = {
367924,
368645,
369287,
369294,
369318,
},
["Cicatrices de discordia fraternal"] = {
367929,
367930,
},
["Cadenas de Dominación"] = {
367931,
368643,
369045,
},
["Esperanza del león"] = {
367950,
368689,
},
["Desesperación de remanente"] = {
367951,
368690,
},
["Singularidad suprema"] = {
367952,
368845,
368863,
368865,
},
["Juicio retorcido"] = {
367953,
369046,
369067,
369071,
369097,
369163,
369165,
369183,
369238,
},
["[DNT] Frisson Fight"] = {
367956,
},
["Preservación"] = {
367959,
412889,
},
["[DNT] Trigger Berserk"] = {
367964,
},
["Indumentaria: Atuendo de batalla del Valarjar honorable"] = {
367967,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["Arenas prodigiosas"] = {
367971,
367972,
367973,
367977,
367978,
},
["Anular seguridad"] = {
367982,
367983,
},
["[DNT] On Complete Cover"] = {
367997,
368181,
},
["[DNT] Place Unpowered Keystone Sound"] = {
368008,
},
["Completar misión de introducción al Carcelero"] = {
368009,
},
["Completar misión de desenlace del Carcelero"] = {
368010,
},
["Completar misión de desenlace de Anduin"] = {
368011,
},
["Repulsión de Mina castigadora"] = {
368013,
},
["Charco de podredumbre hinchada"] = {
368014,
368015,
},
["Derribo de Mina castigadora"] = {
368017,
},
["Summon Vombata"] = {
368018,
368073,
},
["Resonancia cinética"] = {
368024,
368062,
},
["Resonancia hendiente"] = {
368025,
368061,
368441,
},
["Pocopoc Ride Vehicle"] = {
368026,
},
["Despawn Summoned Vehicle"] = {
368028,
},
["Bufónido rebotador"] = {
368029,
368030,
},
["Cera de Provis"] = {
368038,
},
["Reliquia Vy"] = {
368040,
},
["[DNT] Ping Console"] = {
368041,
},
["Bolsas de crías"] = {
368042,
368043,
368044,
},
["Pústulas infectadas"] = {
368045,
},
["Telaraña cósmica"] = {
368047,
368052,
},
["Reliquia Wo"] = {
368049,
},
["Integración de Automa"] = {
368050,
},
["Reliquia Urh"] = {
368053,
},
["[DNT] Console A"] = {
368055,
},
["[DNT] Console B"] = {
368056,
},
["[DNT] Console C"] = {
368057,
},
["[DNT] Console D"] = {
368058,
},
["[DNT] Console E"] = {
368059,
},
["Ensamblar Automa"] = {
368064,
368160,
},
["Ensamblar Automa Vy"] = {
368065,
},
["Ensamblar Automa Urh"] = {
368066,
},
["Ensamblar Automa Wo"] = {
368067,
},
["Contenedor de muestras de Firim"] = {
368068,
},
["Preservación o Devastación"] = {
368072,
},
["Campo a la deriva"] = {
368078,
},
["Campo de aceleración"] = {
368079,
368103,
368104,
},
["Cuásar oscuro"] = {
368080,
368082,
368084,
368393,
368461,
368462,
368467,
368468,
368469,
368470,
368471,
368472,
368473,
368474,
368475,
1279420,
1279436,
1281484,
1282469,
1282470,
1285559,
1285560,
1285561,
},
["Rugido fatigante"] = {
368085,
},
["Contenedor de espécimen de Firim"] = {
368086,
368088,
368107,
368108,
368109,
368110,
368111,
368112,
368113,
368114,
368116,
368118,
368121,
},
["Play RTC: Traitors! [DNT]"] = {
368102,
},
["Pesterrata de Las Fauces colosal"] = {
368105,
},
["Invocar reliquia Vy (A)"] = {
368106,
369306,
},
["Invocar reliquia Wo (B)"] = {
368115,
369307,
},
["Invocar reliquia Urh (C)"] = {
368117,
369308,
},
["Play RTC: Firing Squad [DNT]"] = {
368119,
},
["Kill Credit / Teleport for Firing Squad [DNT]"] = {
368120,
},
["[DNT] Orb Visual"] = {
368122,
386913,
389589,
1233624,
},
["Quest Complete: Camera (JDA)"] = {
368123,
},
["Pterrordáctilo dorado acorazado"] = {
368126,
},
["Rata de Las Fauces espectral colosal"] = {
368128,
},
["Kill Credit / Teleport for Exploding Through [DNT]"] = {
368131,
},
["[DNT] Ping Wave Controller - W1 Start Ping"] = {
368132,
},
["Play RTC: Exploding Through [DNT]"] = {
368133,
},
["Mantener invocación: Los Vikingos Perdidos: Invocar vikingos"] = {
368135,
},
["[DNT] Ping Wave Controller - Side 10 - Wave Reset Ping"] = {
368137,
},
["[DNT] Side 10 - Pt 2 - Ping Wave Controller"] = {
368138,
},
["Aura de arco"] = {
368139,
},
["[DNT] Ping Wave Controller - W2 Start Ping"] = {
368140,
},
["[DNT] Beetle Enhancement"] = {
368141,
},
["[DNT] Side 10 - Pt 3 - Ping Wave Controller"] = {
368142,
},
["[DNT] Ping Wave Controller - W3 Start Ping"] = {
368143,
},
["[DNT] Ongoing Wave Aura"] = {
368144,
},
["Play RTC: Schnottz So Fast [DNT]"] = {
368148,
},
["Play RTC: Tailgunner! [DNT]"] = {
368150,
},
["[DNT] Ping Wave Controller - W3 Complete Ping"] = {
368151,
},
["[DNT] Reset Teleport"] = {
368152,
},
["Tailgunner! Plane Section [DNT]"] = {
368154,
},
["Sobrestante de Zereth"] = {
368158,
},
["Campo de invisibilidad Wo"] = {
368162,
368244,
370448,
},
["[DNT] Finish Line"] = {
368164,
},
["[DNT] Summon Chest Cover"] = {
368165,
406424,
},
["Tromba cargada"] = {
368166,
368167,
368168,
368169,
433861,
},
["Dron defensivo"] = {
368170,
},
["Examinar poción"] = {
368173,
},
["Barrido defensivo"] = {
368175,
368177,
},
["[DNT] Racing Bell"] = {
368179,
},
["Cancelar fragmentos"] = {
368180,
},
["Protocolo de fortificación Vy"] = {
368183,
},
["Patrón de regeneración Wo"] = {
368184,
},
["[DNT] Conditioned Vis"] = {
368185,
},
["Play RTC: Fall of Neferset City [DNT]"] = {
368189,
},
["Teleport for Fall of Neferset City [DNT]"] = {
368190,
},
["Play RTC: Harrison Jones and the Temple of Uldum [DNT]"] = {
368201,
},
["Teleport for Harrison Jones and the Temple of Uldum [DNT]"] = {
368202,
},
["Armadura descuajaringada"] = {
368204,
},
["¡Machaque de huevos!"] = {
368214,
},
["[DNT] Goodbye"] = {
368217,
},
["Matar devoramundos retorcidos"] = {
368222,
368227,
},
["Indumentaria: Ataduras de corteza de la Pesadilla del archidruida"] = {
368236,
1218925,
},
["Invocar reliquias"] = {
368237,
368628,
369305,
},
["Clave Urh descifrada"] = {
368239,
},
["Clave Vy descifrada"] = {
368240,
368495,
368496,
368499,
},
["Clave Wo descifrada"] = {
368241,
},
["Locked"] = {
368242,
},
["Ansia de sangre resonante"] = {
368245,
},
["Escombros destrozados"] = {
368246,
368247,
369803,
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
["[DNT] Ceremony"] = {
368252,
368266,
375610,
},
["Lanzar excavadores mágicos"] = {
368253,
},
["[DNT] Cancel Ceremony"] = {
368254,
},
["Núcleo de sobrecarga"] = {
368255,
},
["Excavación mágica"] = {
368256,
382012,
},
["Sobrecarga de eternidad"] = {
368257,
368529,
368530,
369266,
},
["Añadir corona"] = {
368258,
},
["Guardián de reliquias"] = {
368268,
369304,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["Indumentaria: Ajuar carmesí de errante"] = {
368270,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["Indumentaria: Ropas carmesíes de vagabundo"] = {
368272,
},
["Invocar y mantener monarca gnoll, desmontado"] = {
368274,
},
["Sanaciones conjuntas"] = {
368275,
},
["Celemín de fruta misteriosa"] = {
368278,
368281,
368284,
368290,
368291,
368300,
368302,
},
["Invocar monarca gnoll, desmontado"] = {
368279,
},
["Barrera de profanación"] = {
368282,
},
["Retirar monarca gnoll"] = {
368285,
},
["Trampa tóxica"] = {
368286,
368287,
368296,
368297,
368299,
},
["Conversación de escamandante Viridia"] = {
368293,
},
["Centinela cargado"] = {
368295,
},
["Indumentaria: Placa de batalla del Valarjar honorable"] = {
368301,
},
["Invocar monarca gnoll, montado"] = {
368303,
},
["Invocar y mantener monarca gnoll, montado"] = {
368304,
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
["Activar HUEVOEXPLOSIÓN"] = {
368309,
368311,
368795,
},
["[DNT] Cancel Q5 Convos"] = {
368310,
},
["Arsenal: armamento de fuego vil de rubí"] = {
368312,
},
["[DNT] Mark Complete"] = {
368313,
430502,
},
["Trotecitos"] = {
368314,
},
["Núcleo de Automa infectado"] = {
368316,
},
["To'no está cerca"] = {
368317,
},
["Invocar a To'no"] = {
368318,
},
["Vine-Choked Protector Ping (DNT)"] = {
368319,
},
["Charco de ácido ligero"] = {
368321,
},
["Notas musicales"] = {
368323,
},
["Añadir afijo de piedra angular: Encriptada"] = {
368328,
},
["Invocar y mantener babosa de montar"] = {
368330,
},
["Invocar babosa de montar"] = {
368331,
},
["Engendrar cosméticos de logro de Anduin"] = {
368333,
},
["Recuerdo inolvidable"] = {
368335,
432892,
},
["[DNT] Wombat Enhancement"] = {
368336,
},
["[DNT] Snail Enhancement"] = {
368337,
},
["[DNT] Elemental Enhancement"] = {
368338,
},
["[DNT] Spider Enhancement"] = {
368339,
},
["Enredado en gasa"] = {
368340,
},
["Envenenado por gasa"] = {
368341,
},
["Recrecimiento geomental"] = {
368342,
},
["Destrozar Recrecimiento geomental"] = {
368343,
},
["Buscando amenazas"] = {
368344,
368345,
},
["Glifos omega"] = {
368346,
},
["Glifo omega"] = {
368347,
368348,
368349,
368350,
368351,
368352,
368353,
368354,
368358,
},
["Detonación omega"] = {
368355,
368356,
368357,
368359,
368360,
368361,
368362,
},
["Establecer diseño de planta abierto"] = {
368367,
},
["[DNT] Inside Decloaker Area"] = {
368369,
},
["[DNT] Grunt Glitch"] = {
368372,
},
["Hambre engullidora"] = {
368373,
368374,
},
["Suelo devorado"] = {
368378,
},
["Imbuido de elementos"] = {
368380,
400655,
400656,
},
["[DNT] Ability 00 - Periodic"] = {
368382,
373142,
375432,
375537,
377784,
378045,
378135,
378931,
},
["Cancelar activador de salud de P2"] = {
368384,
},
["Cancelar activador de salud de P3"] = {
368385,
},
["Enseñanzas de los ancianos"] = {
368389,
},
["Inicio del ritual del manantial"] = {
368390,
},
["Final del ritual del manantial"] = {
368391,
},
["Berrinche"] = {
368396,
368416,
368477,
449201,
449202,
},
["[DND] Spawn Visual State 00"] = {
368404,
373134,
374962,
375498,
},
["Últimos momentos"] = {
368410,
},
["Lanzamiento de miel"] = {
368411,
},
["Momento de necesidad"] = {
368412,
368415,
368435,
},
["Lanzamiento de carne"] = {
368414,
384415,
384416,
},
["Lanzamiento de tela"] = {
368417,
},
["[DNT] Proc On Combat"] = {
368419,
373136,
374981,
375534,
377775,
378044,
378133,
378930,
},
["Lanzamiento de protocarne"] = {
368421,
},
["Lanzamiento de tarta"] = {
368422,
},
["[DNT] Ping"] = {
368423,
368561,
368562,
368873,
369027,
369315,
369430,
369464,
396946,
396947,
396949,
396950,
396951,
396952,
396953,
396955,
396956,
412039,
418511,
419080,
420352,
421477,
423553,
424971,
428989,
434746,
435212,
435463,
435542,
441719,
441787,
442203,
443647,
445953,
445954,
445956,
456615,
456917,
457350,
457647,
457649,
459661,
459862,
463757,
467845,
467846,
467847,
468505,
468533,
469581,
1214365,
1214366,
1214942,
1221924,
1222885,
1225659,
1227021,
1227067,
1237914,
1238927,
1250911,
1254045,
1254068,
1254069,
1254091,
1256538,
1256539,
1256797,
1258859,
1260238,
1266334,
1266672,
1279702,
1300522,
1300700,
1300726,
1302389,
1306078,
},
["Lanzamiento de melón"] = {
368425,
},
["[DND] Area Trigger Visual"] = {
368426,
373132,
373890,
},
["[DNT] Turn Valve Sound"] = {
368427,
},
["Restaurar recursos"] = {
368436,
368438,
},
["Mareas cósmicas"] = {
368440,
368445,
368446,
368447,
368448,
368449,
},
["Infusión ritual"] = {
368442,
},
["Gemelo dimensional"] = {
368450,
},
["Baluarte de guardián"] = {
368457,
368458,
},
["Asalto de guardián"] = {
368459,
368460,
},
["Protocolo de destierro"] = {
368478,
},
["Q4 Start RP Conversation [DNT]"] = {
368479,
},
["[DNT] Proc On Death"] = {
368480,
373175,
374977,
375524,
377777,
378050,
378138,
378936,
},
["Cosmético- Canalizar"] = {
368481,
},
["[DNT] Proc On Death Effect"] = {
368482,
373176,
374983,
375527,
376416,
376423,
376424,
376425,
377792,
378052,
378140,
378942,
},
["Destrucción de vanguardia de Jaina"] = {
368489,
},
["Jaina Destroy Vanguard"] = {
368490,
},
["Decantador de potencial sin explotar"] = {
368491,
},
["Restauración Urh"] = {
368494,
},
["Depositar"] = {
368498,
},
["Escalar árbol"] = {
368500,
368501,
368503,
},
["Llamada de accipítrido"] = {
368502,
368504,
},
["Retirar monarca gnoll montado"] = {
368505,
},
["Ráfaga mortal"] = {
368506,
},
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["[DNT] Maintain Summons"] = {
368516,
368771,
368779,
368781,
368783,
368787,
368871,
369170,
375096,
375478,
399782,
399980,
417263,
419514,
434230,
435651,
435718,
436014,
436026,
437180,
437212,
437214,
437218,
441727,
444448,
456795,
1231783,
1258740,
1279054,
1279387,
1279392,
1279417,
},
["Aluvión de aguijonero"] = {
368522,
368523,
},
["Omitir misión y activar nodo de taxi de Anduin"] = {
368531,
},
["Destrucción de vanguardia de Thrall"] = {
368532,
368533,
},
["Destrucción de vanguardia de Sylvanas"] = {
368534,
368535,
},
["Destrucción de vanguardia de Uther"] = {
368536,
368537,
},
["Destrucción de vanguardia de Bolvar"] = {
368538,
368539,
},
["Armadura divina"] = {
368548,
368549,
368550,
},
["Agarre de alma en pena"] = {
368551,
368552,
368553,
},
["Retirar babosa de montar"] = {
368554,
},
["[DNT] Unleashed"] = {
368555,
},
["Generic RP Spell"] = {
368556,
368762,
369082,
369083,
369095,
369096,
369206,
369209,
369211,
369213,
369246,
369249,
369250,
369251,
369311,
369312,
369447,
369450,
369676,
369678,
369692,
},
["Otorgar clave"] = {
368557,
368558,
},
["Engendrar devorador"] = {
368559,
},
["Teletransporte: Yugo de la Dominación"] = {
368563,
},
["Bombardeo oscuro"] = {
368567,
368568,
368569,
},
["Subir al jugador y al monarca al vehículo"] = {
368571,
},
["Hélice devoradora"] = {
368572,
368608,
368617,
},
["[DNT] Complete Teleport"] = {
368574,
},
["Facultad de monstruo genérica"] = {
368576,
},
["[DNT] Changed Color"] = {
368577,
368578,
368579,
},
["Explosión de luz electrocutadora"] = {
368580,
368582,
368584,
},
["Abandonar misión de babosa de montar"] = {
368581,
},
["Aroma de almas"] = {
368585,
368725,
},
["[DNT] Kick Ready"] = {
368586,
368594,
},
["Dentellada devoradora rabiosa"] = {
368587,
},
["[DNT] Hold Tight Ready"] = {
368595,
},
["[DNT] Command Ready"] = {
368596,
},
["[DNT] Pull the Reins Ready"] = {
368597,
},
["[DNT] Reins Ready"] = {
368598,
},
["Disruptor jurafauces"] = {
368600,
},
["Mordisqueador escurridizo"] = {
368602,
},
["[DNT] Side 10 - Matriarch Lure Convo Over"] = {
368603,
},
["Charco de ácido mediano"] = {
368604,
},
["Charco de acidez alta"] = {
368605,
},
["¡Tour aéreo guiado!"] = {
368606,
},
["Pilón de luz electrocutadora"] = {
368607,
},
["[DNT] Side 10 - Abandon Event"] = {
368609,
},
["Owen Debug"] = {
368611,
},
["[DND] Ride Vehicle Immunities"] = {
368618,
},
["Veneno comemuerte"] = {
368619,
},
["Gracia de los Primeros"] = {
368622,
},
["[DNT] Kill Credit: Incense Placed"] = {
368625,
},
["Reliquias de contrabando"] = {
368627,
},
["[DNT] Tracking Aura"] = {
368629,
374423,
},
["[DNT] Burning Incense"] = {
368630,
},
["Cosmético electrizante"] = {
368631,
},
["La primera runa"] = {
368635,
368850,
},
["La segunda runa"] = {
368636,
},
["La tercera runa"] = {
368637,
},
["La cuarta runa"] = {
368638,
368639,
},
["La última runa"] = {
368641,
368642,
},
["Espada adquirida"] = {
368649,
368657,
},
["Hacha adquirida"] = {
368650,
368656,
},
["Maza adquirida"] = {
368652,
368655,
},
["Varita adquirida"] = {
368653,
368654,
},
["Teletransporte a Krev'rel"] = {
368658,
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
["Enviar a monarca gnoll a entregar"] = {
368680,
},
["Esencia efímera"] = {
368682,
368683,
369502,
},
["Favor de los Eternos"] = {
368687,
368688,
},
["Favor del invierno acechante"] = {
368693,
368698,
},
["Favor de la orden divina"] = {
368694,
368699,
369185,
},
["Favor de la esperanza cosechada"] = {
368695,
368701,
},
["Favor de la victoria asegurada"] = {
368696,
369186,
369187,
369188,
},
["Favor del fin"] = {
368697,
368702,
369196,
},
["[DNT] Cover Events"] = {
368719,
1293821,
1298529,
1302349,
1312660,
},
["[DNT] Loot Yugosa's Horn Signet"] = {
368721,
},
["Defensa protoforjada"] = {
368722,
},
["[DNT] Congress Begun"] = {
368728,
},
["[DNT] Cancel Congress"] = {
368729,
369494,
},
["[DNT] Congress Continued"] = {
368733,
},
["Alineación armónica"] = {
368738,
},
["Alineación melódica"] = {
368740,
},
["Cascada de resonancia"] = {
368742,
368751,
368754,
368884,
},
["Disfraz de alachirrido im-PÍO-cable"] = {
368743,
},
["Vivienda de contención"] = {
368749,
368870,
},
["Cascada de disonancia"] = {
368750,
},
["Cornered Credit"] = {
368761,
},
["[DNT] Quest Started"] = {
368769,
368770,
422462,
},
["[DNT] Cancel All Summons"] = {
368773,
407545,
},
["OMS [DNT]"] = {
368778,
},
["Piedra de hogar a Rémol"] = {
368788,
},
["Mascota grifo/dracoleón - Aura de comprobación de montura"] = {
368791,
},
["Incompareciente"] = {
368798,
462609,
1311694,
},
["[DNT] Block Test Phys/Melee"] = {
368799,
},
["Speakeasy Exclusion Aura"] = {
368803,
},
["Cancelar invocación: ensamblaje de venado rúnico mágico (taxi)"] = {
368805,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Barrera saqueada"] = {
368810,
},
["[DNT] Clear Auras on Transition"] = {
368817,
},
["Mota en colapso"] = {
368818,
368819,
368820,
},
["Eco quiebraluz"] = {
368821,
},
["Mailroom / Market RP Visibility Aura [DNT]"] = {
368825,
},
["[DNT] DC Formed"] = {
368829,
369243,
369244,
},
["Iniciar"] = {
368837,
368839,
410534,
423733,
424179,
431564,
449599,
449600,
449601,
449602,
449603,
449649,
452135,
452140,
452141,
452159,
1217943,
1230122,
1246458,
1248314,
1248315,
1248316,
1279986,
1317905,
1327605,
1327635,
1327636,
1327637,
},
["Aleteos pesados"] = {
368838,
},
["Protocolo de extracción"] = {
368846,
},
["Cosmético de arma"] = {
368851,
},
["Ping Children"] = {
368852,
},
["Dialogue - Decay Warning"] = {
368862,
},
["[DNT] Shield of Faith"] = {
368864,
},
["[DNT] Cancel Choking Gas"] = {
368869,
},
["Recoger muestra pura"] = {
368874,
368875,
},
["[DNT] Periodic Drop"] = {
368888,
},
["Explosión de destierro"] = {
368890,
},
["Reliquia de génesis"] = {
368891,
368900,
},
["Reptadraco sinuoso"] = {
368893,
},
["Transformación de cascarón"] = {
368895,
},
["Protodraco renovado"] = {
368896,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["Velocidraco natoviento"] = {
368899,
},
["Dracosalvaje del acantilado"] = {
368901,
},
["[DNT] On Final Boss"] = {
368902,
},
["Carga machacadora"] = {
368906,
1234888,
1234889,
1234890,
1234917,
1234924,
},
["Contrabandear con reliquias"] = {
368909,
},
["Depósito de reliquias"] = {
368911,
},
["[DNT] Tuskarr Wear Glasses"] = {
368916,
},
["Set Floor Layout P2 [DNT]"] = {
368919,
},
["Altered Form [DNT]"] = {
368922,
},
["Opening Trapdoor Warning [DNT]"] = {
368923,
},
["Boss Despawn Aura [DNT]"] = {
368926,
368928,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath"] = {
368927,
},
["Conflagración de las Sombras"] = {
368930,
368931,
},
["Efecto de emboscador gnoll"] = {
368935,
},
["Energizar Vals de runa infinita"] = {
368938,
},
["Romper el sello"] = {
368944,
368945,
368946,
368947,
368948,
368949,
392420,
},
["[DNT] Pickup Area Trigger"] = {
368953,
},
["Carga rompesuelos"] = {
368955,
},
["Cargas volátiles"] = {
368957,
},
["Detonación de carga"] = {
368958,
370131,
370380,
},
["Exposición a la carga"] = {
368961,
},
["Asiento 1 de aura de montar genérica"] = {
368971,
},
["Montar monarca"] = {
368974,
},
["Invocar babosa de montar monarca"] = {
368975,
},
["Cancelar Fuerza de voluntad"] = {
368978,
},
["Obligar al jugador a abandonar el vehículo"] = {
368979,
},
["Descarga de magma"] = {
368984,
424087,
425054,
464363,
464364,
464365,
},
["Llamas purgantes"] = {
368990,
368996,
369022,
387867,
392670,
392673,
455334,
462802,
462811,
472991,
1259471,
1259491,
},
["Aura de progresión de Anduin"] = {
368992,
},
["Activador de progresión de Anduin"] = {
368993,
},
["Invocar a Ayasanth"] = {
369007,
},
["Invocar Alluss"] = {
369009,
369010,
},
["Pez recogido"] = {
369014,
},
["Asistir al festín"] = {
369015,
},
["Objetivo de barrera - Solo sonido"] = {
369020,
1286064,
},
["[DNT] Splash"] = {
369021,
369023,
369024,
375860,
392952,
},
["Oleada de Fuego"] = {
369025,
},
["Máquina de calor"] = {
369026,
369029,
},
["[DNT] Absorb"] = {
369030,
},
["Barrera sagrada"] = {
369031,
},
["Comida colmillarr"] = {
369032,
},
["Activar centinelantes"] = {
369033,
369034,
369035,
},
["Jefe secundario"] = {
369037,
},
["Resguardo titánico"] = {
369038,
},
["[TBD] Shield Removal"] = {
369040,
},
["[DNT] Ping Alluss"] = {
369047,
369126,
},
["Buscando la llama"] = {
369048,
369049,
369052,
369053,
},
["Dialogue - Decay Okay Now"] = {
369065,
},
["[DNT] Despawn Walk of Faith"] = {
369085,
},
["[DNT] Walk of Faith"] = {
369086,
369469,
},
["[DNT] Collect Pure Sample"] = {
369092,
},
["Denergizar"] = {
369101,
1310724,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Difusión de infusión"] = {
369106,
},
["Set Health (Random 40%-60%)"] = {
369109,
},
["Ascuas inestables"] = {
369110,
369116,
369198,
404007,
404010,
404404,
405748,
408447,
1215371,
},
["Llamar a jinetes de murciélagos"] = {
369111,
369112,
},
["[DNT] Called"] = {
369113,
},
["Cosmético - Objetivo"] = {
369127,
},
["Invocar furia de lava"] = {
369129,
},
["Vientos del destino"] = {
369130,
369139,
369155,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Aura Test [DNT]"] = {
369136,
},
["Convo Starter [DNT]"] = {
369137,
373622,
},
["Baluarte terráneo"] = {
369151,
369176,
407097,
407098,
},
["Voz misteriosa"] = {
369152,
369153,
369154,
},
["[DNT] Final"] = {
369172,
},
["[DNT] Teleport Check"] = {
369173,
375100,
417265,
434234,
437209,
457449,
1231794,
1282068,
},
["[DNT] Flight Over"] = {
369174,
375219,
},
["Crear mapa del tesoro"] = {
369177,
375917,
375923,
375927,
},
["Transformar guardián"] = {
369179,
},
["Debug banner"] = {
369192,
},
["Sanación terrestre"] = {
369193,
1218080,
},
["Dragonflight (Temp)"] = {
369195,
},
["Erupción de brasas"] = {
369199,
1275845,
1275846,
1275851,
},
["Teletransporte temporal al Futuro Primalista"] = {
369203,
},
["Haz quiebraplanetas"] = {
369207,
369208,
369210,
370132,
},
["Azeroth Starter Aura (DNT)"] = {
369231,
},
["Aullido desmoralizador"] = {
369232,
369750,
},
["Rain - Light"] = {
369237,
},
["Generic Dismount Flyer Area Aura"] = {
369240,
},
["Ira mortal"] = {
369241,
},
["Broker City Intro RP Conversation [DNT]"] = {
369252,
},
["Lanzavirotes de asedio"] = {
369257,
369261,
369265,
369267,
369269,
407585,
412340,
412341,
412342,
412343,
},
["Reliquia corrupta"] = {
369258,
},
["Transportar munición de lanzavirotes"] = {
369262,
409375,
},
["Renown Level Up"] = {
369270,
},
["Equipar a la fuerza lanza montada de gnoll"] = {
369274,
},
["[TEST] Summon Test Vehicle Pt. 1"] = {
369275,
},
["[TEST] Summon Test Vehicle Pt. 2"] = {
369276,
},
["Esencia del despertar"] = {
369277,
369302,
},
["Wicked Star"] = {
369280,
},
["[DNT] Bronze Dragon Return Home START Aura"] = {
369281,
},
["Summon Bronze Dragon Spell U.I."] = {
369283,
},
["Summon Bronze Dragon, Reset"] = {
369284,
},
["Bronze Dragon End Aura - Return Home START Aura"] = {
369290,
},
["Invocar alasombría obsidiana"] = {
369293,
},
["Emboscada gnoll parte 2"] = {
369295,
},
["Alasombría obsidiana"] = {
369296,
},
["Anduin Progression Aura"] = {
369317,
369885,
},
["Summon Bronze Dragon, Reset Auras"] = {
369319,
},
["Clon de oveja"] = {
369320,
382471,
},
["Llama obsidiana"] = {
369332,
},
["Perímetro de ovejas"] = {
369333,
383172,
},
["Anims: MountFlight Anims = Run"] = {
369334,
},
["Embate de fisura"] = {
369335,
388310,
392364,
392365,
},
["Burbuja de seguridad temporal"] = {
369342,
},
["Casi congelado"] = {
369343,
},
["Ping Sheep for Finish"] = {
369344,
},
["[DNT] Temporal Destabilizing Beam"] = {
369345,
383521,
},
["Espíritu despertado"] = {
369346,
387428,
387438,
},
["Invocar y mantener barril"] = {
369355,
},
["Retirar barril"] = {
369356,
},
["[DNT] Ghostly Effect"] = {
369357,
},
["Aliento de vendaval"] = {
369359,
369506,
},
["Invocar a Buen chico"] = {
369360,
373763,
},
["Extracción de tiempo completada"] = {
369361,
373315,
},
["Tirando de burbuja temporal"] = {
369362,
},
["Relámpago primigenio"] = {
369364,
369442,
1218118,
},
["Atrapado en piedra"] = {
369366,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["Dejar burbuja temporal"] = {
369369,
},
["Ojo de infinidad"] = {
369375,
397565,
411165,
},
["Velo persistente del Exilio"] = {
369379,
369380,
},
["JAG Test Spell"] = {
369384,
},
["Channel: Work With Hammer [DNT]"] = {
369391,
376714,
},
["Vientos de Ohn'ahra"] = {
369392,
369393,
381996,
381998,
1215021,
},
["Encarnar tempestad"] = {
369394,
},
["Channel: Lava Ball (With Pool) [DNT]"] = {
369395,
},
["Resguardo terráneo"] = {
369400,
375270,
375273,
375276,
451274,
},
["Peso de la responsabilidad"] = {
369402,
},
["Mapa del tesoro: Llanuras de Ohn'ahra"] = {
369403,
378946,
379035,
},
["[DNT] LOS Plane"] = {
369413,
},
["Pedestal de cazador"] = {
369414,
},
["Cristales ralentizadores de tiempo"] = {
369436,
},
["Jade, el Vidente Brillante"] = {
369451,
},
["Vinculado en batalla"] = {
369452,
369453,
369454,
},
["Low Health Warning for Living Flame [DNT]"] = {
369460,
369461,
},
["[DNT] Water Spout"] = {
369462,
1213440,
},
["Granizo de piedra"] = {
369465,
369466,
},
["[DNT] Kill Credit - Tart Purchased"] = {
369467,
},
["[DNT] Conversation Start Spell"] = {
369468,
1293594,
1293666,
1293667,
1293668,
1293669,
},
["Moldear tierra"] = {
369470,
369471,
371471,
392685,
},
["[DNT] Display Aura Spell - Wish Luck"] = {
369472,
},
["Guisa de escombros"] = {
369473,
},
["[DNT] Non Display Aura Spell"] = {
369474,
},
["[DNT] Combo Spell - Kill Credit Sootscale + Talk to Nora"] = {
369475,
},
["Amalgama de ira"] = {
369476,
},
["Reinicio de taxi de Andante"] = {
369479,
},
["Saltapantanos cerúleo"] = {
369480,
},
["Andante Taxi, Reset - No Teleport"] = {
369482,
},
["[DNT] Left Walk of Faith"] = {
369485,
},
["Counter-Ritual Level Disintegrate"] = {
369486,
},
["Desintegrar dragón"] = {
369487,
},
["Invocar taxi de Andante, parte 2"] = {
369489,
},
["Invocar taxi de Andante, parte 1"] = {
369490,
},
["Desmontar y cancelar todos los cambios de forma"] = {
369493,
1246763,
1271314,
},
["Infusión de Aliento de Fuego"] = {
369495,
},
["Escamas de Ébano"] = {
369498,
},
["Chispa de creación"] = {
369505,
370382,
370475,
370487,
370581,
371839,
375050,
375051,
},
["Cosmetic - Chef's Hat visual for Tuskarr"] = {
369507,
},
["Paracaídas de emergencia de escalador"] = {
369509,
},
["Channel: Wind to Target [DNT]"] = {
369510,
374236,
374239,
374307,
385946,
426126,
},
["Spawn"] = {
369511,
462125,
1232899,
},
["Calentar"] = {
369512,
},
["Salud de caravana"] = {
369513,
369522,
},
["Invocar dragón negro"] = {
369515,
369669,
385107,
},
["Control rúnico"] = {
369517,
369518,
},
["Armadura de lava"] = {
369523,
},
["Climber's Emergency Parachute [DNT]"] = {
369527,
},
["Transferir"] = {
369539,
397846,
1260312,
1260313,
},
["Energy Form"] = {
369540,
},
["[DNT] Totem Visuals"] = {
369542,
},
["Alterar magia"] = {
369545,
},
["Sparring Aura: Attack1H/CombatAbility1HBig01 [DNT]"] = {
369547,
},
["Añadir gorro de cocinero"] = {
369551,
},
["Marcador Garranegra"] = {
369552,
369553,
369559,
},
["Sparring Aura: Attack1H [DNT]"] = {
369555,
369588,
1242739,
},
["Escena de burla de Kurog Tótem Siniestro"] = {
369556,
},
["Asesino Garranegra"] = {
369557,
},
["Cancel Beckon Trigger Conversation"] = {
369558,
},
["Conversation Aura: Talk/Question/Flex/Salute [DNT]"] = {
369560,
},
["Ver ritual @ Cráter Hiendetormenta"] = {
369561,
},
["CombatAbility1HBig01>CombatWound [DNT]"] = {
369562,
},
["Inexorable"] = {
369564,
372600,
372717,
372775,
372778,
},
["Talk>Talk [DNT]"] = {
369566,
370694,
392943,
396217,
434092,
449083,
1236769,
},
["Invocar vehículo volador de Andante, parte 2"] = {
369567,
},
["Invocar vehículo volador de Andante, parte 1"] = {
369568,
},
["Reinicio de vehículo volador de Andante"] = {
369569,
},
["Andante Flying Vehicle, Reset - No Teleport"] = {
369570,
},
["Consumida"] = {
369571,
369576,
},
["Flecha pesada"] = {
369572,
369573,
369582,
455242,
},
["Summon Temporal Mote Pt 2"] = {
369579,
},
["Summon Temporal Mote Pt 1"] = {
369580,
},
["Question>Yes [DNT]"] = {
369583,
434098,
457707,
},
["Question>No [DNT]"] = {
369584,
434101,
457710,
},
["Flex>Cheer [DNT]"] = {
369585,
},
["Salute>Salute [DNT]"] = {
369586,
},
["Roar>Applaud [DNT]"] = {
369587,
},
["Attack2H>CombatWound"] = {
369589,
},
["Sparring Aura: Attack2H [DNT]"] = {
369590,
},
["Summon Giant Temporal Mote Pt 2"] = {
369591,
},
["Summon Giant Temporal Mote Pt 1"] = {
369592,
},
["[DNT] Tuskarr Kid Fishing"] = {
369593,
},
["Conversation Aura: Talk/Point/Roar/Salute/Cheer [DNT]"] = {
369596,
},
["Baluarte defensivo"] = {
369597,
369601,
369602,
369603,
},
["Roar>Roar [DNT]"] = {
369598,
449085,
},
["Point>Talk [DNT]"] = {
369599,
434095,
449086,
},
["Cheer>Cheer [DNT]"] = {
369600,
434102,
},
["[DNT] Murloc Time Mote Ping"] = {
369604,
},
["Temblor fulminante"] = {
369610,
},
["Conversation Aura: Talk/Point/Question/Showoff(FIRE) [DNT]"] = {
369612,
},
["Showoff(Fire)>Applaud [DNT]"] = {
369613,
1300545,
},
["Temporal Mote Destroy"] = {
369614,
},
["Tótem de seísmo"] = {
369615,
369618,
369700,
382302,
382303,
382306,
},
["BVID"] = {
369616,
},
["Aura de Rabia"] = {
369617,
369634,
},
["Explosión temporal grande"] = {
369621,
},
["Giant Temporal Mote Loot"] = {
369624,
},
["Talk>Talk (Nearest Friendly Humanoid) [DNT]"] = {
369627,
},
["Guardia herido"] = {
369629,
},
["Channel: Show-Off (Air) [DNT]"] = {
369633,
},
["Channel: Show-Off (Ice) [DNT]"] = {
369635,
},
["Showoff(Air)>Applaud [DNT]"] = {
369636,
},
["Conversation Aura: Talk/Point/Question/Showoff(AIR) [DNT]"] = {
369637,
},
["Showoff(Earth)>Applaud [DNT]"] = {
369638,
},
["Conversation Aura: Talk/Point/Question/Showoff(EARTH) [DNT]"] = {
369639,
385957,
},
["Showoff(Ice)>Applaud [DNT]"] = {
369640,
},
["Conversation Aura: Talk/Point/Question/Showoff(ICE) [DNT]"] = {
369641,
},
["Showoff(Lava)>Applaud [DNT]"] = {
369642,
},
["Conversation Aura: Talk/Point/Question/Showoff(LAVA) [DNT]"] = {
369643,
},
["Showoff(Lightning)>Applaud [DNT]"] = {
369644,
},
["Conversation Aura: Talk/Point/Question/Showoff(STORM) [DNT]"] = {
369645,
},
["Showoff(Water)>Applaud [DNT]"] = {
369646,
},
["Conversation Aura: Talk/Point/Question/Showoff(WATER) [DNT]"] = {
369647,
},
["Aullasinestro"] = {
369666,
},
["Maestro médico"] = {
369672,
},
["Escudo rebotador"] = {
369677,
},
["Rastro fundido"] = {
369685,
369688,
369690,
369710,
385261,
400957,
400958,
456626,
458790,
458793,
},
["Channel: Hold Oar [DNT]"] = {
369689,
},
["[DNT] Jormungar carrying Beaver"] = {
369693,
},
["[DNT] Ping Prey"] = {
369698,
},
["[DNT] Ride Jormungar"] = {
369699,
},
["Miedo de rebaño"] = {
369701,
369702,
370096,
},
["Question>Exclamation [DNT]"] = {
369704,
457712,
},
["Talk>Exclamation [DNT]"] = {
369705,
457713,
},
["Conversation Aura: Talk/Question/Exclamation [DNT]"] = {
369706,
457704,
},
["Poción de experiencia"] = {
369707,
},
["Arcane Image: Furbolg [DNT]"] = {
369711,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["[DNT] Jormungar Eating"] = {
369718,
},
["Avance rápido"] = {
369720,
375521,
409039,
409040,
409837,
435474,
},
["Llama viva de Zara"] = {
369721,
},
["Extracción de cronocristal"] = {
369722,
},
["Vástago ónice con joyas"] = {
369723,
374514,
},
["Read Floating Reliquary Book [DNT]"] = {
369726,
},
["Dracthyr Login"] = {
369728,
},
["Dracthyr Login: Invisibility"] = {
369729,
},
["Mantener a Derviche"] = {
369731,
},
["Generic Ping 01"] = {
369732,
},
["Limpieza de Mantener a Derviche"] = {
369734,
},
["Activar objeto - Abrir"] = {
369739,
},
["Activar objeto - Cerrar"] = {
369741,
},
["Awaken, Dracthyr OnQuestAbandon"] = {
369744,
},
["Ojos cubiertos"] = {
369745,
370622,
},
["Reimbuir estasis"] = {
369752,
369800,
},
["Transportando cristal"] = {
369753,
369769,
369797,
371552,
},
["Colocar cristal"] = {
369755,
369798,
371553,
},
["Teleport to Docks (2s Delay) [DNT]"] = {
369757,
385033,
385649,
386085,
386503,
387209,
387419,
407765,
420682,
421181,
447159,
449633,
449635,
465550,
465553,
1249977,
1290056,
},
["Fin de la partida"] = {
369768,
},
["The War Creche - Upper Floor"] = {
369772,
},
["Fragmento de piedra de juramento"] = {
369773,
},
["[DNT] Laura Training Timeline"] = {
369778,
},
["Forja obsidiana"] = {
369783,
371235,
},
["Piedra de juramento obsidiana"] = {
369785,
370043,
378834,
},
["Ping - Boss Victims"] = {
369793,
369795,
},
["Saqueando suministros"] = {
369796,
},
["Desgaste por estasis"] = {
369801,
},
["Channel: Arcane (MagReadySpellCast) [DNT]"] = {
369812,
},
["Llamas vengativas"] = {
369813,
369815,
},
["Red versátil"] = {
369814,
369816,
},
["Aviso: Planear"] = {
369820,
},
["Invocar enjambre de fragmentizos"] = {
369829,
},
["Transportado por dragón negro"] = {
369832,
369833,
369837,
376334,
376335,
},
["Channel: Frost [DNT]"] = {
369834,
},
["Devolver suministros"] = {
369838,
},
["Channel: Frost to Target [DNT]"] = {
369839,
},
["Channel: Frost from Target [DNT]"] = {
369840,
},
["Lost Soul Tracker [DNT]"] = {
369843,
},
["Aliento de Fuego completado"] = {
369847,
},
["Channel: Scroll Ritual (Frost) [DNT]"] = {
369850,
},
["Esperando a un sanador"] = {
369851,
},
["Channel: Blizzard [DNT]"] = {
369858,
},
["Paquete de Rumble"] = {
369859,
},
["¡Banda de chalupa!"] = {
369861,
375072,
375074,
375075,
375076,
375092,
375208,
375313,
375322,
375887,
375924,
396216,
},
["Angry Outburst - anim kit [DNT]"] = {
369862,
},
["Blast"] = {
369863,
},
["Mod de velocidad de montura: montura terrestre/acuática épica"] = {
369869,
},
["Befouled Barrier Success [DNT]"] = {
369871,
},
["Mod de velocidad de montura: montura terrestre/acuática estándar"] = {
369872,
},
["Transportando vintas de colmillos"] = {
369874,
},
["Golpe coordinado"] = {
369875,
},
["Cosmetic - Hold Mug Kul Tiras Tankard"] = {
369877,
},
["Shiverweb Queen Death [DNT]"] = {
369886,
},
["[DNT] Tusk Outriggers on Ground"] = {
369888,
},
["Comienzo de la carrera"] = {
369893,
370014,
370326,
370329,
370419,
370426,
372239,
373495,
373571,
373578,
373851,
373857,
374088,
374091,
374143,
374144,
374182,
374183,
374244,
374246,
374412,
374414,
374592,
374593,
374825,
375236,
375261,
375262,
375356,
375358,
375477,
375479,
375810,
376062,
376195,
376366,
376805,
376817,
377025,
377026,
377692,
377745,
378415,
378430,
378753,
378775,
379036,
379397,
381978,
382000,
382632,
382652,
382717,
382755,
383473,
383474,
383596,
383597,
386211,
386331,
387548,
387563,
392228,
395088,
396688,
396710,
396712,
396714,
396934,
396943,
396960,
396977,
396984,
396997,
397050,
397129,
397131,
397141,
397143,
397147,
397151,
397155,
397157,
397175,
397179,
397182,
397187,
397189,
398027,
398034,
398049,
398054,
398100,
398107,
398113,
398116,
398120,
398123,
398141,
398213,
398228,
398264,
398309,
398326,
398408,
398428,
403192,
403205,
403502,
403533,
403679,
403729,
403746,
403784,
403795,
403830,
403884,
403898,
403934,
403992,
404002,
404558,
404640,
404644,
406234,
406257,
406294,
406297,
406398,
406400,
406401,
406420,
406421,
406422,
406438,
406439,
406440,
406506,
406507,
406508,
406696,
406697,
406698,
406766,
406767,
406768,
406799,
406800,
406801,
406923,
406924,
406925,
406943,
406944,
406945,
407214,
407215,
407216,
407529,
407530,
407531,
407593,
407594,
407595,
407619,
407620,
407621,
407717,
407718,
407719,
407756,
407757,
407758,
409713,
409738,
409758,
409759,
409760,
409761,
409762,
409763,
409766,
409768,
409774,
409775,
409778,
409780,
409782,
409783,
409786,
409787,
409791,
409792,
409793,
409794,
409796,
409797,
409799,
409800,
409801,
409802,
409803,
409804,
409807,
409808,
409811,
409812,
409814,
409815,
409817,
409818,
409820,
409821,
409855,
409857,
409859,
409860,
409861,
409862,
409863,
409864,
409865,
409866,
409867,
409868,
410748,
410749,
410750,
410751,
410752,
410753,
410754,
410755,
410756,
410757,
410758,
410759,
410853,
410854,
410855,
410856,
410857,
410858,
410859,
410860,
410861,
410862,
410863,
410864,
411311,
411312,
411314,
411315,
411316,
411317,
411318,
411319,
411320,
411322,
411323,
411325,
411326,
411327,
411329,
411330,
411331,
411332,
411333,
411334,
411335,
411336,
411337,
411338,
411339,
411340,
411341,
411342,
411343,
411345,
411346,
411347,
413655,
413690,
413695,
413778,
413779,
413780,
413851,
413852,
413854,
413940,
413941,
413942,
413966,
413967,
413968,
414016,
414017,
414018,
414349,
414350,
414351,
414368,
414372,
414374,
414616,
414617,
414618,
414740,
414741,
414742,
414751,
414755,
414756,
414773,
414774,
414775,
414829,
414830,
414831,
414891,
414892,
414893,
415587,
417042,
417043,
417044,
417226,
417230,
417231,
417604,
417605,
417606,
417758,
417760,
417761,
417869,
417870,
417871,
417948,
417949,
417950,
418026,
418027,
418028,
418142,
418143,
418144,
418287,
418288,
418289,
418461,
418465,
418466,
419432,
419433,
419434,
419679,
419680,
419681,
420157,
420158,
420159,
420742,
420917,
420965,
420975,
420988,
421060,
421437,
421438,
421439,
421451,
421452,
422015,
422017,
422018,
422020,
422021,
422174,
422175,
422176,
422178,
422179,
422400,
422401,
422402,
422403,
422404,
423378,
423380,
423381,
423382,
423383,
423562,
423568,
423577,
423579,
423580,
425090,
425091,
425092,
425333,
425334,
425335,
425449,
425450,
425452,
425597,
425598,
425601,
425740,
425741,
425742,
426038,
426039,
426040,
426109,
426110,
426111,
426347,
426348,
426349,
426583,
426584,
426585,
427231,
427234,
427235,
431833,
431834,
431835,
431898,
431899,
431900,
439233,
439234,
439235,
439236,
439238,
439239,
439241,
439243,
439244,
439245,
439246,
439247,
439248,
439249,
439250,
439251,
439252,
439254,
439257,
439258,
439260,
439261,
439262,
439263,
439265,
439266,
439267,
439268,
439269,
439270,
439271,
439272,
439273,
439274,
439275,
439276,
439277,
439278,
439281,
439282,
439283,
439284,
439286,
439287,
439288,
439289,
439290,
439291,
439292,
439293,
439294,
439295,
439296,
439298,
439300,
439301,
439302,
439303,
439304,
439305,
439307,
439308,
439309,
439310,
439311,
439313,
439316,
439317,
439318,
439319,
439320,
439321,
466395,
466619,
466624,
466626,
466629,
466631,
466632,
466634,
468954,
471625,
471626,
471627,
471628,
471629,
471630,
471631,
471632,
473850,
473851,
473852,
1227229,
1284967,
1284968,
1284969,
1284970,
1284971,
1284972,
1310769,
1310770,
},
["Visibilidad 1"] = {
369895,
},
["Fijando"] = {
369899,
369915,
},
["Trampa de lava"] = {
369900,
369946,
},
["Portal: Lunargenta"] = {
369902,
438381,
1224058,
1225676,
1248490,
},
["[DNT] Placed Tusk Outriggers"] = {
369905,
},
["Nexo de poder"] = {
369908,
},
["Garfas prolongadas"] = {
369909,
},
["Convergencia natural"] = {
369913,
},
["[DNT] Open Dog Cage"] = {
369918,
},
["Lanzar Despertad, dracthyr"] = {
369919,
},
["Crecimiento acelerado"] = {
369920,
},
["Pico ardiente"] = {
369925,
},
["Grungir Escapes [DNT]"] = {
369926,
},
["Rocas en colapso"] = {
369927,
369928,
400303,
400305,
401005,
405414,
},
["[DNT] Cypher Guardian Send Event Despawn Wall"] = {
369929,
369934,
},
["[DNT] Cypher Guardian Ensure Cyphers Exist"] = {
369930,
369933,
},
["Exposed Core"] = {
369931,
},
["[DNT] Have Goop"] = {
369937,
369940,
},
["Llamas saltarinas"] = {
369939,
370901,
370917,
394917,
403834,
403853,
404308,
404363,
404367,
404368,
404383,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["Conjurar guardián"] = {
369948,
},
["Pisotón desmesurado"] = {
369951,
},
["Visual Cleanup"] = {
369952,
419558,
},
["Salir del vehículo"] = {
369953,
370399,
372199,
},
["[DNT] Ghostly Awakening"] = {
369955,
},
["Relic Keeper"] = {
369964,
370017,
},
["Recuperando collar"] = {
369967,
370760,
},
["Cosmetic - Reciting a Spell - Arcane"] = {
369969,
},
["[DND] No Costume"] = {
369970,
},
["Rune of Compulsion [DNT]"] = {
369975,
369976,
369979,
370535,
},
["Medicina ornitológica"] = {
369991,
},
["Ira enana"] = {
369993,
369994,
369995,
375069,
381962,
},
["Fin de la carrera"] = {
369996,
370253,
370254,
370255,
370713,
371205,
371590,
},
["Lanzar carbón"] = {
370002,
1257945,
1257946,
1282650,
1282651,
},
["Compañero Shikaar"] = {
370006,
},
["Reiniciar carrera"] = {
370007,
471915,
},
["Pisotón de lava"] = {
370009,
370010,
370011,
370012,
370013,
458669,
},
["Favor de Al'dalil"] = {
370015,
370016,
},
["Lapisagos asesinado"] = {
370020,
370022,
},
["[DNT] Ancestor RP Kill Credit"] = {
370029,
},
["Toxina de alachirrido"] = {
370035,
},
["[DNT] Red Mist"] = {
370038,
},
["Llevar montón de libros"] = {
370041,
1271439,
},
["Intro de Lapisagos"] = {
370046,
370064,
},
["Stun"] = {
370052,
},
["Gota de magma"] = {
370054,
370055,
370056,
412693,
412694,
},
["Hanging on Rope [DNT]"] = {
370057,
},
["[DNT] FF3300 Part - Gears"] = {
370058,
},
["[DNT] FF3300 Part - Gasket"] = {
370059,
},
["[DNT] FF3300 Part - Exhaust Pipe"] = {
370060,
},
["[DNT] FF3300 Part - Bolts"] = {
370061,
},
["Aura: Carried by Proto-Whelps [DNT]"] = {
370063,
},
["[DNT] Challenge Blacktalon"] = {
370065,
},
["Lost Soul Grace Period Aura [DNT]"] = {
370068,
},
["\"Lapisagoz\" OnAbandon"] = {
370069,
},
["Lapisagoz Dead Phase"] = {
370070,
},
["A la caza del tesoro"] = {
370090,
370304,
370306,
},
["Atleta de pelota"] = {
370095,
},
["Combinar piezas"] = {
370098,
},
["Reposición de ancla"] = {
370103,
370107,
},
["Mejorar armamentos"] = {
370104,
421355,
},
["Invocar a Kodethi"] = {
370111,
},
["Mantener a Kodethi"] = {
370112,
},
["[DNT] Barrel on Back"] = {
370117,
},
["[DNT] Summon Ice Spiders!"] = {
370119,
},
["[DND] JZB Aura Cancel Test"] = {
370120,
},
["[DNT] Screechflight Harpy Egg Carry (With Hands)"] = {
370123,
},
["Remove Stick"] = {
370125,
},
["Alexstrasza"] = {
370126,
},
["[DNT] Red Fur Backpack"] = {
370127,
},
["Escudo pálido"] = {
370136,
},
["Llamar a salamandra"] = {
370139,
388975,
},
["Tromba de viento"] = {
370140,
391299,
391300,
391301,
429769,
429771,
},
["[DNT] Player Count Aura"] = {
370147,
370149,
370154,
410803,
410804,
410805,
414228,
414230,
414234,
415517,
415518,
415519,
415543,
415544,
415545,
},
["Piedra antigua"] = {
370152,
},
["Invocar vapoescupidor"] = {
370155,
},
["[DND] Refresh Max Energy"] = {
370157,
},
["Anduin Cleanup [DNT]"] = {
370158,
},
["Cancel Blasphemy [DNT]"] = {
370161,
},
["[DNT] Spirit of Water"] = {
370163,
},
["[DNT] Wind Spirit Visual"] = {
370164,
},
["Lanzar el \"huevo\""] = {
370167,
},
["[DNT] Screechflight Saucier - Send Event"] = {
370174,
},
["[DNT] Ruriq carrying Blessing"] = {
370177,
},
["[DNT] Toss the Egg - Aura"] = {
370178,
},
["[Prueba de Daon]Entrenamiento de duelo definitivo"] = {
370183,
},
["[DNT] Summon Gorloc Historian"] = {
370184,
},
["Column Collision (DNT)"] = {
370186,
},
["Retreat to Mid"] = {
370193,
},
["[DNT] Death Rage"] = {
370194,
},
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Throw Screechflight Necklace"] = {
370196,
},
["[DNT] Kill Credit - Screechflight Pendant Active"] = {
370197,
},
["Ola de viento"] = {
370198,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["Ping Guard"] = {
370202,
370210,
370214,
},
["[DNT] Re-Cast On Player - Screechflight Cursewive Disguise"] = {
370203,
},
["Colocando huesos"] = {
370206,
370227,
374798,
},
["Vórtice de magma"] = {
370208,
370212,
377963,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["[DNT] Cancel Client Scene"] = {
370215,
377818,
377855,
377976,
},
["Lanzando paracaídas"] = {
370219,
374817,
},
["Combat Detector{DNT}"] = {
370220,
370221,
},
["[Prueba de Daon]Piedra de entrenamiento de duelo de Bestia"] = {
370240,
},
["[Prueba de Daon]Piedra de duelo inmaculada de Elemental"] = {
370241,
},
["Cosmetic Race Flag Overhead"] = {
370243,
370394,
},
["Poción fallida"] = {
370245,
370248,
370250,
370365,
370366,
371207,
371216,
371222,
},
["Conversación de escena 0001 JR"] = {
370258,
471741,
471750,
},
["Estalagmita penetrante"] = {
370259,
},
["Ping - Comment"] = {
370261,
375278,
},
["Necesita sanación"] = {
370264,
370265,
},
["Conversation Test"] = {
370266,
370671,
},
["Sindragosa Appears Cosmetic"] = {
370267,
},
["Aura Test"] = {
370268,
},
["Balizas"] = {
370271,
},
["Abanico de Fuego"] = {
370274,
},
["Usar mira de reconocimiento"] = {
370275,
},
["[DND] Zoom 30"] = {
370277,
},
["[DND] Zoom 20"] = {
370278,
},
["Alejar"] = {
370279,
},
["[DND] Cancel Zoom"] = {
370280,
},
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["DND Aura Test"] = {
370284,
},
["[DNT] Screechflight Harpy Egg Carry (With Feet)"] = {
370285,
},
["Kill Credit + Conversation Test"] = {
370286,
},
["Freno de alachirrido"] = {
370302,
},
["Ejército en colapso"] = {
370305,
370328,
370416,
370461,
370502,
386247,
386248,
386266,
},
["El ejército de las llamas"] = {
370307,
},
["[DNT] Death Prevention"] = {
370313,
},
["[RTC] Flashes"] = {
370314,
370315,
370317,
},
["Training Conversation"] = {
370316,
},
["[DNT]Gazebo Junk Spell Visual Effect"] = {
370319,
},
["Hechizo de entrenamiento mejor de Vexagos"] = {
370321,
},
["Fire Breath Training Phase"] = {
370323,
},
["Ayuda de lord Albahácaton"] = {
370324,
},
["Hechizo supersecreto de Vexagos"] = {
370325,
},
["Baile múrloc"] = {
370327,
},
["Expedición Dragontina"] = {
370340,
},
["Llega Pavethal"] = {
370345,
370350,
},
["Comealmas de Gladiador eterno"] = {
370346,
},
["[DNT] Screechflight Butcher Swing"] = {
370351,
},
["Teletransporte a Jardines Esmeralda"] = {
370352,
},
["Malla imbuida de esencia efímera"] = {
370353,
},
["Tributo a los Iluminados"] = {
370356,
},
["Desencantando"] = {
370357,
1242447,
1242448,
1242449,
1242540,
1242541,
1254594,
1254598,
1254599,
1258267,
1258268,
},
["Rune of Compulsion Lockout{DNT}"] = {
370358,
},
["[DNT] Cancel Emerald Dream"] = {
370369,
371271,
375601,
},
["Cosmetic - Guard Torch Aura"] = {
370373,
},
["Poción reconfortante"] = {
370374,
370376,
370405,
371247,
371248,
371249,
371502,
},
["[DNT] Hold Tuskarr Child"] = {
370379,
},
["Most NPCs Dead - Give Kill Credit"] = {
370381,
},
["Herramientas"] = {
370384,
},
["Ascenso repentino"] = {
370388,
383869,
383870,
383897,
383898,
393580,
416828,
},
["Line Spacer"] = {
370392,
},
["Reproducir Vigía silencioso"] = {
370393,
},
["Apuntarse a la carrera"] = {
370396,
372229,
386210,
386327,
},
["Mando de carreras"] = {
370398,
372243,
386207,
386330,
},
["Protección de estrella malvada"] = {
370400,
},
["Transformación de Khadgar"] = {
370401,
},
["[DNT] Start"] = {
370402,
374102,
374165,
375025,
375598,
400220,
407338,
413817,
414081,
414083,
414085,
414088,
416803,
416805,
418105,
422828,
424864,
},
["[DNT] Play"] = {
370403,
383478,
456451,
456452,
456580,
456581,
457882,
463599,
1215212,
1215847,
1215931,
1223328,
1225462,
1233278,
1241923,
1241924,
1266736,
1271954,
1271957,
1271962,
},
["Infusión predestinada: Chispa de creación"] = {
370404,
},
["Blasphemy Grace Period Aura [DNT]"] = {
370407,
},
["Channel: Hold Camera [DNT]"] = {
370411,
},
["Channel: Hold Camera (Track Target)  [DNT]"] = {
370413,
400339,
412877,
},
["Fijar velocidad"] = {
370414,
},
["[DNT] Kill Credit: Cast a Spell"] = {
370422,
},
["Deslumbrante"] = {
370425,
},
["Has acariciado al perro"] = {
370428,
},
["RP Chat Bubble on Jaina"] = {
370429,
},
["Contador de caricia de Ellam"] = {
370430,
},
["Collapsing Army Trigger"] = {
370432,
397578,
},
["Compañerismo"] = {
370433,
},
["Ampolla del Ojo en la Tormenta"] = {
370438,
371354,
},
["¡Di algo!"] = {
370442,
},
["Aura of Training"] = {
370447,
},
["Aura of Aura Invisibility"] = {
370449,
},
["[DNT] Kill Credit: Cast a Spell and Conversation"] = {
370450,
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
371036,
},
["Ampolla congelada de ira corruptora"] = {
370457,
374000,
},
["Ampolla de aislamiento cargado"] = {
370460,
371385,
371386,
371387,
384713,
},
["Ampolla de furia glacial"] = {
370462,
373257,
374241,
},
["Ampolla de potenciación estática"] = {
370463,
370652,
},
["Ampolla de versatilidad tibia"] = {
370465,
371172,
},
["Tierra sísmica"] = {
370467,
},
["Teleport: Tazavesh"] = {
370469,
},
["Excavar tesoro"] = {
370471,
},
["Ampolla aireada de destreza"] = {
370472,
371458,
393700,
393712,
393713,
395803,
},
["Ampolla humeante de sutileza"] = {
370473,
371457,
393717,
393719,
393721,
395805,
},
["Cerrajería mágica"] = {
370474,
},
["Ampolla cargada de prontitud"] = {
370476,
371186,
},
["Teletransporte de Valdrakken a Ventormenta"] = {
370477,
},
["Poción de fatalidad congelada"] = {
370478,
371644,
371646,
371651,
371653,
},
["Ampolla cristalina de percepción"] = {
370483,
371454,
393714,
393715,
393716,
395804,
},
["[DNT] Bluefeather Egg Vehicle, Reset"] = {
370484,
},
["[DNT] Enormous Bluefeather \"Egg\", Spawn Vehicle"] = {
370485,
},
["[DNT] Enormous Bluefeather \"Egg\", Vehicle UI"] = {
370489,
},
["[DNT]Kill Credit Spell - Lord Basilton - Apply Aura"] = {
370491,
},
["Teletransporte de Valdrakken a Orgrimmar"] = {
370493,
},
["Portal a Valdrakken"] = {
370499,
393589,
393590,
429321,
},
["Ellam Ping"] = {
370500,
},
["[DNT] Killed by Frost"] = {
370503,
384070,
},
["Ampolla de caos elemental"] = {
370504,
371339,
},
["Yelmo de burbuja"] = {
370506,
},
["Forja"] = {
370508,
},
["Sabellian"] = {
370509,
},
["Poción de sanación refrescante"] = {
370511,
370539,
},
["Putrescencia embotellada"] = {
370521,
371991,
371993,
372046,
},
["Poción de enfoque congelado"] = {
370524,
371033,
},
["Poción de claridad enfriada"] = {
370525,
371052,
371149,
371151,
371152,
},
["Poción de vitalidad marchita"] = {
370528,
371039,
371850,
},
["Agente de canalización neuronal residual"] = {
370533,
371622,
371638,
},
["Suspensión delicada de esporas"] = {
370536,
371055,
},
["Cerrajería Arcana"] = {
370542,
370680,
370681,
},
["Poción elemental de poder definitivo"] = {
370543,
371028,
},
["Poción de maná aireada"] = {
370547,
370607,
},
["[DNT]Remove Lord Basilton's Aura"] = {
370549,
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
["Entrega de misión"] = {
370565,
},
["[DNT] Side 10 - Pt 4 - Ping Wave Controller"] = {
370566,
},
["Tierra amplificada"] = {
370567,
},
["Orejeras de enfoque sosegado"] = {
370568,
},
["Resguardo de tierra viviente"] = {
370574,
},
["Presencia elemental"] = {
370584,
},
["Predilecto de Elune"] = {
370586,
370588,
370602,
},
["Spawn Thorny Trapper"] = {
370587,
},
["Engendrar trampero con púas"] = {
370593,
370782,
371326,
},
["Asalto arrasador"] = {
370594,
371562,
},
["[DNT] Guardians On Dummy Aura"] = {
370599,
},
["[DNT] Cancel Aura - Guardians On Dummy Aura"] = {
370600,
},
["Soltar huevo en la olla"] = {
370601,
},
["Channel: Carry Crate on Shoulder (Explorer 01/02) [DNT]"] = {
370606,
},
["Channel: Carry Barrel (Explorer 01) [DNT]"] = {
370611,
},
["Read Magical Tome(01) [DNT]"] = {
370614,
},
["Tajo de magma"] = {
370615,
},
["Lanzar tarta"] = {
370616,
370937,
},
["Arcane Image Illusion Effect [DNT]"] = {
370617,
},
["Cancel Remorseless Winter [DNT]"] = {
370619,
},
["Halcón zancudo esmeralda esquivo"] = {
370620,
},
["Cohesión elemental"] = {
370623,
370624,
370625,
370629,
370632,
370643,
},
["Gases acres"] = {
370633,
370636,
},
["Resguardo elemental"] = {
370634,
},
["Descarga de púas"] = {
370635,
370639,
},
["Marca llameante"] = {
370640,
370642,
370658,
370659,
373053,
422589,
},
["Espejo furioso"] = {
370644,
},
["Gases nocivos"] = {
370645,
410816,
},
["[DNT] Test Spell - Positioner Documentation"] = {
370651,
},
["Magical Excavation(01) [DNT]"] = {
370655,
},
["Conteniendo"] = {
370656,
1259245,
},
["Aparición de tierra"] = {
370664,
377493,
},
["Poción de caldera de poder"] = {
370668,
371513,
371515,
371518,
371519,
371520,
371521,
},
["10.0 Alchemy Recipe Template (DNT)"] = {
370669,
},
["Aura de limpieza"] = {
370670,
},
["Poción de caldera de poder definitivo"] = {
370672,
371588,
371608,
371613,
},
["Caldera de los Poká"] = {
370673,
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
},
["Piedra de alquimista preservadora"] = {
370676,
372134,
375844,
},
["Piedra de alquimista de prontitud"] = {
370677,
375626,
396047,
},
["Indumentaria: Dedicación de Caballero de sangre"] = {
370686,
},
["Detector de metales de expedición"] = {
370687,
},
["Forzar inicio"] = {
370688,
},
["Administrador"] = {
370689,
},
["Manipular comida de la matriarca"] = {
370691,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
370693,
},
["Atrapando a una nutria"] = {
370698,
},
["Question>Cry [DNT]"] = {
370699,
},
["Magical Showoff(01) [DNT]"] = {
370702,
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
371234,
371241,
371250,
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
371463,
371467,
371493,
371494,
371497,
371499,
371500,
},
["Incienso ferviente"] = {
370728,
371496,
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
375166,
376699,
376700,
382381,
391202,
391781,
391782,
},
["Otter Ping Self"] = {
370736,
370737,
370769,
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
["Brebajes de reclamación"] = {
370748,
},
["Diseccionando..."] = {
370752,
372484,
},
["Whelp Cosmetic"] = {
370756,
},
["Channel: Green [DNT]"] = {
370758,
},
["[DNT] Release the Hounds Kill Credit"] = {
370762,
},
["Ruptura cristalina"] = {
370766,
},
["Planeador de costas colmillarr"] = {
370770,
},
["Potenciación estática"] = {
370772,
},
["Potenciación en movimiento"] = {
370773,
},
["Channel: Wind [DNT]"] = {
370774,
},
["Wind Missile to Target [DNT]"] = {
370775,
},
["[DNT] Kill Credit - Side 10 - Spawn Matriarch"] = {
370776,
},
["[DNT] Kill Credit - Side 10 - Sauce Egg"] = {
370777,
},
["Channel: Wind Missile to Target [DNT]"] = {
370779,
},
["Cuidador de fénix"] = {
370784,
},
["[DNT] Mirror Image Cast Visual"] = {
370786,
},
["Pirofrío inestable"] = {
370788,
},
["[DNT] Hold Sack"] = {
370791,
},
["Enfoque fulgurante"] = {
370792,
},
["[DNT] Apply Override Shimmering Focus"] = {
370793,
},
["Chispaescarcha persistente"] = {
370794,
},
["[DNT] Toss the Egg - To Player"] = {
370795,
},
["[DNT] Chef Self Knockback"] = {
370797,
},
["Injured Cub - AIcast [DNT]"] = {
370799,
},
["Saquear cofre"] = {
370800,
370804,
370882,
370883,
},
["Reforzar agarre"] = {
370801,
},
["[DNT] Hold Logs"] = {
370802,
},
["Usar obsequio de la reina"] = {
370805,
},
["Revelación fulminante"] = {
370816,
370817,
},
["Ascuas agostadoras"] = {
370819,
},
["Indumentaria: Atuendo de forestal oscuro"] = {
370822,
},
["Talk>Laugh [DNT]"] = {
370824,
371814,
},
["Laugh>Laugh [DNT]"] = {
370825,
},
["Death Plane Safety Aura (DNT)"] = {
370826,
},
["Roar>Cower [DNT]"] = {
370827,
},
["Conversation Aura: Talk/Laugh/Roar/Cower [DNT]"] = {
370828,
},
["Llamarada engullidora"] = {
370837,
},
["Invocar nutria"] = {
370838,
},
["Marejada de poder"] = {
370839,
376850,
},
["Empático"] = {
370840,
376138,
},
["Cosmético - Caja"] = {
370841,
},
["Dominancia del tejehechizos"] = {
370845,
},
["Dissecting Conversation [DNT]"] = {
370846,
},
["Cosmetic Death Animation (DNT) (OJF)"] = {
370847,
},
["Envío de Shiri"] = {
370848,
},
["Cosmético - Aturdir (2 s) Sin remolino sobre la cabeza"] = {
370849,
},
["Column Collision Ejector (DNT)"] = {
370850,
},
["Apertura de objeto de prueba de materiales"] = {
370855,
},
["Mats Test Close Object"] = {
370856,
},
["Heartbeat Test For All Enemies Killed"] = {
370857,
},
["Cancelar Invocar nutria"] = {
370860,
},
["Saturación Arcana"] = {
370861,
370862,
},
["[DNT] Gorloc Stolen Supplies - 1 box"] = {
370865,
},
["Spawn Chains [DNT]"] = {
370866,
},
["Iridiscencia"] = {
370867,
},
["RP Scene 0001 Transform"] = {
370875,
},
["Helada blanca despierta"] = {
370880,
386623,
386624,
},
["Consumir llaves"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["Flor generosa"] = {
370886,
},
["Flamabrasa"] = {
370887,
},
["Guardián gemelo"] = {
370888,
370889,
},
["Restoration [DNT]"] = {
370890,
370896,
370914,
},
["[DNT] Gorloc Stolen Supplies - 3 Boxes"] = {
370894,
374235,
},
["Pulmones abrasados"] = {
370895,
},
["[DNT] Gorloc Stolen Supplies - Pick One"] = {
370899,
},
["[DNT] Empty Cast"] = {
370900,
},
["¡Flota!"] = {
370906,
},
["Cosmetic - Fish"] = {
370907,
370974,
},
["Toxina triple"] = {
370908,
370920,
},
["Huida de elemental esclavizado toscamente"] = {
370918,
},
["[DNT] Abandon Quest - Destroy Item, Cancel Auras"] = {
370932,
},
["[DNT] Unused Tyrannikus Fight Animation"] = {
370945,
},
["Plant transform [DNT]"] = {
370959,
},
["Comunión esmeralda"] = {
370960,
370984,
},
["[PH] Teleport to Seat of the Aspects"] = {
370972,
},
["Portal a las Tierras Azures"] = {
370975,
386387,
400477,
474465,
},
["Disfraz de gnoll"] = {
370981,
371170,
371320,
},
["[DNT] Gorloc Shells - On Back"] = {
370983,
},
["Velocidad de carreras de dragones"] = {
370985,
370986,
370987,
370988,
370989,
370990,
371188,
371189,
371190,
371191,
371192,
371193,
},
["Dragonspawn Cast While Moving, Bronze [DNT]"] = {
370995,
},
["RONQ - Test - ScreenEffect"] = {
370996,
},
["Hit By Banana [DNT]"] = {
370997,
},
["Rifle de Maddy"] = {
371000,
},
["Catástrofe reciente"] = {
371001,
433066,
},
["Iniciar pesca"] = {
371004,
},
["Fragmentos astilladores"] = {
371005,
371007,
371021,
},
["Test Nova"] = {
371012,
},
["[DNT] Summon Gnoll Scent Cloud"] = {
371014,
},
["Presencia abrumadora"] = {
371016,
},
["Trono Obsidiana"] = {
371026,
376397,
},
["Infusión de Flor esmeralda"] = {
371027,
},
["Kill Credit + Convo Start [DNT]"] = {
371030,
},
["Terror de los cielos"] = {
371032,
372245,
},
["Sembrar destrucción"] = {
371034,
},
["[DNT]Sand Pile Spell Effect"] = {
371035,
},
["Tirar de vid"] = {
371037,
},
["Agresividad afinada"] = {
371038,
},
["Tirar de vid completado"] = {
371040,
},
["Sound"] = {
371041,
378212,
},
["Antídoto para toxina"] = {
371045,
375865,
400751,
407187,
},
["Elixir mágico de peón mareado"] = {
371050,
371051,
},
["Araña de hielo"] = {
371066,
},
["[DNT] Harleen Taxi, Reset"] = {
371067,
},
["[DNT] Summon Harleen's Taxi Pt. 1"] = {
371069,
371155,
},
["Podredumbre desde dentro"] = {
371070,
},
["[DNT] Summon Harleen's Taxi Pt. 2"] = {
371071,
},
["Completar las misiones de fase 2 de Pinoherrumbre"] = {
371073,
},
["Recoger sello de cuerno"] = {
371074,
371089,
375867,
375869,
},
["Cave Exit Conversation"] = {
371080,
},
["El autoplaneador de Chirridos"] = {
371083,
},
["Spawn Muck Elemental [DNT]"] = {
371086,
},
["Esporas restauradoras"] = {
371087,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Ciudadela Obsidiana"] = {
371094,
372607,
},
["Arpa rasgada"] = {
371097,
},
["[DNT] Harleen Taxi, Eject"] = {
371099,
},
["Disfraz de alachirrido im-PÍO-cable 2.0"] = {
371103,
},
["Soltar huevo en estofado"] = {
371111,
371284,
371285,
},
["[DNT] Pesca's Protection - Summon"] = {
371117,
},
["[DNT] Forcecast Summon 1"] = {
371118,
},
["Escudo disponible"] = {
371126,
},
["Activar escudo"] = {
371127,
},
["Invocar vides"] = {
371129,
},
["Marcar rastreo"] = {
371135,
371136,
371137,
371138,
401095,
404835,
404836,
455912,
456273,
456673,
456675,
456676,
457198,
457199,
457200,
457201,
457202,
457203,
457204,
457205,
457206,
457207,
457208,
457209,
457210,
457211,
457212,
457213,
457215,
457216,
457217,
457218,
457219,
457220,
457221,
457222,
457223,
457224,
457225,
457226,
457227,
457228,
457229,
457230,
457231,
457232,
457233,
457234,
457235,
457237,
457238,
457239,
457240,
457241,
457242,
457243,
457244,
457245,
457246,
457247,
457248,
457249,
457250,
457251,
457252,
457253,
457254,
457255,
458218,
458222,
458223,
458224,
458225,
473920,
473930,
473931,
473932,
1216727,
1216728,
1216730,
1216732,
1235183,
1248085,
1270975,
1270979,
1271110,
1271113,
1271115,
1271118,
1271120,
1271122,
1271123,
1271133,
1271140,
1271143,
1271148,
1271157,
1271165,
1271166,
1271167,
1271170,
1271174,
1271175,
1271176,
1271178,
1271179,
1271181,
1271182,
1271183,
1271185,
1271186,
1271187,
1271188,
1297189,
1297212,
1297218,
1297219,
1297221,
1297222,
1298345,
1300059,
1313826,
1313831,
1313868,
1313873,
1313876,
1313878,
1313879,
1313880,
1313881,
1313882,
1313883,
1313884,
1313885,
1313886,
1313887,
1313888,
1313889,
1313890,
1313891,
1313893,
1313894,
1313895,
1313898,
1313899,
1313900,
1313901,
1313902,
1313903,
1313904,
1313905,
1313911,
1313913,
1313914,
1313915,
1313916,
1313917,
1313919,
1313920,
1313921,
1313922,
1313954,
1313955,
1313956,
1320592,
},
["Teleport (Cosmetic)"] = {
371139,
},
["Desvanecimiento del Kirin Tor"] = {
371142,
},
["Whirling Updraft [DNT]"] = {
371143,
442491,
},
["Lanza colmillarr"] = {
371144,
},
["Comenzar las misiones de fase 2 de Pinoherrumbre"] = {
371145,
},
["Vine Aura"] = {
371153,
},
["[DNT] Summon Harleen's Taxi Down Pt. 2 - Summon Taxi"] = {
371156,
},
["Tic toc"] = {
371157,
},
["[DNT] Kill Credit 100yd"] = {
371162,
},
["Training - Kill Credit Spell"] = {
371165,
},
["Channel: Sleep Zzz (With Aggro Change) - Head (Scale 4,  Down 1)"] = {
371171,
},
["[DNT] Tseg's Tenacity - Summon"] = {
371174,
},
["[DNT] Ping Summon Dog"] = {
371175,
},
["Magmamut subterráneo"] = {
371176,
},
["[DNT] - Zephyr's Zeal - Summon"] = {
371177,
},
["Celo de céfiro"] = {
371178,
},
["Amistad de Fogl"] = {
371179,
},
["[DNT] Fogl's Friendship - Summon"] = {
371180,
},
["[DNT] Elaichi's Exaltation - Summon"] = {
371181,
},
["Exaltación de Elaichi"] = {
371182,
},
["Llama de comandante"] = {
371185,
},
["Whirling Updraft Visual [DNT]"] = {
371195,
},
["Test Set - Dracthyr Quest B"] = {
371196,
},
["Desaparición de pilar terráneo"] = {
371198,
},
["Brisa en oleada"] = {
371213,
373700,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["Fundir draconio"] = {
371224,
},
["Fundir serevita"] = {
371225,
},
["Emisor de reconfiguración"] = {
371226,
371254,
371273,
371275,
371697,
371840,
372629,
373233,
},
["[DNT] Transfer"] = {
371227,
371229,
},
["Ocho Patas de Furia"] = {
371230,
372497,
372501,
374406,
},
["Presencia de depredador"] = {
371238,
381901,
412583,
},
["Miedo depredador"] = {
371240,
381900,
412582,
},
["Portapapeles"] = {
371242,
453737,
467400,
},
["Embestida de carnero"] = {
371244,
},
["Tyler's Placeholder Aura (DNT)"] = {
371246,
},
["Preservación helada"] = {
371251,
},
["[DNT] Harpy - Side 10 - Abandon Spell"] = {
371252,
},
["Preservación destrozada"] = {
371253,
},
["[DNT] Glider Down - Aura"] = {
371256,
},
["Aliento renovador"] = {
371257,
381923,
},
["Catalizador onírico"] = {
371258,
},
["Corrupting Rage (OLD DNT)"] = {
371259,
},
["Iced Phial of Corrupting Rage (OLD DNT)"] = {
371260,
},
["Matar a jefe autómata"] = {
371261,
},
["Start Training Conversation"] = {
371263,
},
["Cancel Aura, self [DNT]"] = {
371265,
},
["Crystal King (DND)"] = {
371266,
372574,
372589,
},
["Cast Training Aura"] = {
371267,
},
["Banda predestinada"] = {
371278,
377593,
},
["Botella de agua de mar salobre"] = {
371279,
371323,
},
["Mercancía de Trenzamar"] = {
371281,
},
["Azure Archives Force Reaction (DNT)"] = {
371288,
380484,
},
["Despojando..."] = {
371292,
},
["Anular nombre de ensamblaje reparado"] = {
371293,
},
["Anular nombre de ensamblaje pacificado"] = {
371294,
},
["Invocar a Toluijin"] = {
371295,
371296,
},
["Tanque autorrecolector de excrementos de Chirridos"] = {
371300,
},
["Aguja de draconio"] = {
371302,
},
["Fijar cuerda"] = {
371303,
421509,
421523,
421524,
421529,
421530,
421531,
421533,
},
["Cuchillo para desollar de draconio"] = {
371304,
},
["Training - Conversation Spell"] = {
371307,
},
["[DNT] Scarab Missile"] = {
371308,
},
["Piqueta de draconio"] = {
371309,
},
["Comprobación de creación de carreras"] = {
371310,
},
["[DNT] Scarab Missile 3"] = {
371311,
},
["Ganchudos"] = {
371314,
374184,
},
["Hook Despawn (DNT)"] = {
371316,
},
["Erupción de reconfiguración"] = {
371317,
},
["Surging Breeze (Tracking Aura)"] = {
371324,
},
["Aura de tiempo de reutilización de VO de la Arena Enigma"] = {
371330,
},
["Cuchillo de peletería de draconio"] = {
371338,
},
["Training - Aura Spell"] = {
371342,
},
["Hoz de draconio"] = {
371343,
},
["Martillo de herrería de draconio"] = {
371344,
},
["Training - Not Displayed Aura Spell"] = {
371345,
},
["Training - Kill Credit Conversation Spell"] = {
371346,
},
["Caos elemental: Fuego"] = {
371348,
},
["Pinchos de armadura"] = {
371349,
372528,
378994,
396581,
},
["Caos elemental: Aire"] = {
371350,
},
["Caos elemental: Tierra"] = {
371351,
},
["Caos elemental: Escarcha"] = {
371353,
},
["Ojo en la Tormenta"] = {
371355,
},
["Herramientas de peletería de draconio"] = {
371360,
},
["Ilusión Arcana: gnoll"] = {
371363,
392964,
},
["Caja de herramientas de herrero de draconio"] = {
371364,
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
["Infusión predestinada: Emisor de reconfiguración"] = {
371381,
},
["Elementales aplacados"] = {
371382,
},
["[DNT] Gorloc Shells - Blowing Conch"] = {
371389,
},
["Llave maestra de serevita"] = {
371394,
371811,
},
["Martillo de reparación de serevita"] = {
371395,
371768,
},
["Can Hook (DNT)"] = {
371397,
},
["[DNT]Lord Basilton Summon"] = {
371400,
},
["Yunqui el yunque"] = {
371402,
},
["Yunquete el yunque"] = {
371403,
378738,
},
["[DNT]Lord Basilton Guardian"] = {
371404,
},
["[DNT] Cancel Screechflight Disguise"] = {
371408,
396082,
396083,
},
["[DNT]Remove Basilton Summon Aura"] = {
371409,
},
["[DNT] Taxi Engine Flame VFX"] = {
371411,
},
["Martillo de herrería de khaz'gorita"] = {
371412,
},
["[DNT] Matriarch Summoned - Aura"] = {
371414,
},
["Ataque de tos"] = {
371415,
},
["Prevenir salto"] = {
371418,
},
["Llama de otorgavida"] = {
371426,
371441,
371445,
},
["Gorro de calabaza"] = {
371429,
},
["End Climb [DNT]"] = {
371431,
},
["Bendición de baluarte"] = {
371432,
371437,
},
["Is On Upper Level [DNT]"] = {
371434,
},
["¡Burbuja!"] = {
371436,
374347,
},
["¡Sin aliento!"] = {
371440,
371460,
},
["Delicia de libélula"] = {
371442,
},
["Ping Hornswog"] = {
371443,
},
["Barrera de protoforma"] = {
371447,
371524,
371597,
371696,
371701,
371796,
371847,
373156,
373206,
},
["COSMETIC - Generic - Golden Torch Fire - (DNT)"] = {
371455,
},
["[DNT] Dismount Aura"] = {
371456,
1300396,
},
["Regeneración acuosa"] = {
371462,
},
["Tuskarr Whaler (DND)"] = {
371464,
},
["[DNT] Abandon Quest - Side 10 - Destroy Item, Cancel Auras"] = {
371468,
},
["Disfraz de arpía im-PÍO-cable de la profesora Chirridos"] = {
371470,
},
["[DND] Attempt Survey"] = {
371478,
},
["Invocar cristal de agua"] = {
371486,
},
["Frío entumecedor"] = {
371489,
389434,
396088,
397494,
397495,
397496,
436576,
},
["[DNT] House of Plagues"] = {
371503,
},
["¡Anegado!"] = {
371505,
},
["Invocar cofre cerrado con vides"] = {
371506,
},
["Tracker"] = {
371508,
373807,
},
["Rastreador"] = {
371510,
425702,
},
["Prueba de revelar nodos de taxi"] = {
371511,
371512,
},
["Remove Vine Aura Stack"] = {
371516,
},
["Dispara pelota"] = {
371517,
},
["Hoja del defensor abrasada"] = {
371522,
371523,
371530,
371531,
371532,
371533,
},
["Descifrando claves ancestrales"] = {
371525,
371574,
},
["Greñuda"] = {
371534,
},
["Preparar poción de caldera de poder definitivo"] = {
371535,
371606,
371611,
406963,
406964,
406965,
},
["[DNT] Safety Trigger"] = {
371536,
},
["[DNT] Safety Aura"] = {
371538,
},
["Lanzar putrefacción"] = {
371539,
},
["Bebida sospechosamente peluda"] = {
371541,
371546,
371547,
},
["Salto sospechoso"] = {
371542,
371544,
},
["¡Bonito y achuchable!"] = {
371543,
},
["Carrying Lionfish [DNT]"] = {
371545,
},
["Llevar bandeja de bebidas"] = {
371549,
386130,
1269901,
},
["Descarga de polvo"] = {
371551,
},
["Agenda de construcción: Poción de caldera de poder definitivo"] = {
371554,
371607,
371612,
},
["¡Estrella atrapada!"] = {
371557,
372165,
},
["Rescate de las Alas Sanadoras"] = {
371568,
},
["Fuerzas primigenias"] = {
371572,
371573,
371580,
},
["[DNT] Spell"] = {
371575,
411850,
411851,
411852,
411853,
411854,
411855,
411856,
412540,
412566,
412602,
414536,
1301235,
},
["Fuerza primigenia"] = {
371577,
},
["Tocado por la tormenta"] = {
371581,
388935,
389544,
389592,
389608,
},
["Pinchar la pelota"] = {
371586,
},
["Aura de pinchar la pelota"] = {
371589,
},
["Contactar espíritu"] = {
371592,
},
["[DNT] Summon Brena's Totem"] = {
371593,
371990,
},
["Wakyn"] = {
371594,
},
["Tormentas ambientales"] = {
371596,
},
["Freedom Charge [DNT]"] = {
371598,
},
["Desbloquear cofre con vides"] = {
371600,
},
["Activador de reacción de la Arena Enigma"] = {
371601,
},
["Activador de reacción de la Arena Enigma - Salud baja"] = {
371602,
},
["Martillo y clavo"] = {
371603,
},
["Despawn Vine Locked Chest Bunny"] = {
371619,
},
["High Society Duck [DNT]"] = {
371620,
},
["Invocar violencia violeta"] = {
371621,
},
["luke test (DNT)"] = {
371623,
},
["Marca conductiva"] = {
371624,
371631,
371634,
375331,
375332,
376807,
391595,
391600,
391686,
392759,
395281,
395295,
397487,
},
["Channel: Decay to Target [DNT]"] = {
371632,
},
["Invocar ranapato reservado"] = {
371636,
},
["G.U.A.Y."] = {
371637,
},
["ForceCast Summon"] = {
371639,
},
["Herramienta primigenia mejorada"] = {
371641,
371680,
371681,
},
["[DNT] Ping Tuskarr"] = {
371642,
383985,
395354,
},
["Duckling Ping [DNT]"] = {
371643,
},
["Arma de dracotista afilada"] = {
371647,
371649,
},
["10.0 Azure Span - Ruins of Karnthar - Quest - Dummy Aura (YGR)"] = {
371648,
},
["Piedra de afilar primigenia"] = {
371650,
},
["Ejecutado"] = {
371652,
1249010,
1249022,
},
["Invocar minimonstruo cristalino"] = {
371655,
},
["[DNT] Dragonwhelp Wear Glasses"] = {
371657,
},
["[DNT] Briefing"] = {
371660,
},
["[DNT] Forcecast Summon 2"] = {
371662,
},
["[DNT] Forcecast Summon 3"] = {
371663,
},
["[DNT] Forcecast Summon 5"] = {
371664,
},
["Sit on Belloc's Head [DNT]"] = {
371665,
},
["[DNT] Forcecast Summon 4"] = {
371667,
},
["Private Conversation [DNT]"] = {
371668,
372330,
398281,
405778,
405780,
406931,
411154,
1253619,
1254263,
1256698,
1256917,
},
["[DNT] Summon Tuskarr 1"] = {
371673,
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
["Wear Belloc's Hat [DNT]"] = {
371683,
},
["Entregando plátano"] = {
371685,
371686,
371687,
},
["Cetro Ley"] = {
371689,
371690,
371691,
},
["Buscando en la bolsa"] = {
371692,
371831,
456671,
},
["Bag Throw (DNT)"] = {
371693,
},
["Despawn Walls [DNT]"] = {
371694,
},
["Tail Lockout [DNT]"] = {
371695,
},
["Imbuing (DNT)"] = {
371698,
371699,
},
["Infusión predestinada: Barrera de protoforma"] = {
371703,
},
["Infusión de Flotar"] = {
371704,
371705,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Santificado"] = {
371708,
371780,
},
["[DNT] Convo 1"] = {
371719,
},
["Explosión de Barrera de protoforma"] = {
371720,
},
["Hold Bucket"] = {
371721,
},
["Cajón de suministros"] = {
371722,
},
["Preparar caldera de los Poká"] = {
371723,
371724,
371725,
},
["AttackUnarmed>CombatWound [DNT]"] = {
371730,
373360,
391584,
},
["Sparring Aura: AttackUnarmed [DNT]"] = {
371732,
371733,
428003,
1262214,
},
["Restoration - celina restores shrine [DNT]"] = {
371738,
},
["[DNT] Cancel Aura - Supply Crate"] = {
371739,
},
["Ingrávido"] = {
371741,
371820,
371821,
383088,
394854,
1223722,
},
["[DNT] Summon Tuskarr 2"] = {
371743,
},
["[DNT] Summon Tuskarr 3"] = {
371744,
},
["[DNT] Summon Tuskarr 4"] = {
371745,
},
["[DNT] Summon Tuskarr 5"] = {
371746,
},
["Recoger la corcesca"] = {
371748,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Ping Water Collector"] = {
371750,
},
["[DNT]Watery Essence"] = {
371752,
},
["Restoration - theramus restores shrine [DNT]"] = {
371754,
},
["Venas imbuidas de vileza"] = {
371755,
},
["Corazón entrópico"] = {
371758,
},
["Restoration - felina restores shrine [DNT]"] = {
371759,
},
["[DNT] Boss Ward Periodic"] = {
371760,
},
["Swapping"] = {
371765,
371809,
},
["Testing..."] = {
371766,
},
["Conversation Start [DNT]"] = {
371769,
},
["Ventisca primigenia"] = {
371774,
371836,
373059,
378751,
391593,
391599,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["Aura: Scenario Area [DNT]"] = {
371782,
},
["Send Area Trigger Event [DNT]"] = {
371785,
},
["[DND] Zoom Dummy"] = {
371795,
},
["[DNT] AIcast Dummy Interact"] = {
371810,
},
["[DNT] Ability 01 - Periodic"] = {
371813,
373143,
375434,
375538,
377786,
378046,
378136,
378932,
},
["Conversation Aura: Talk/Question/Flex/Laugh [DNT]"] = {
371815,
},
["Iniciar las misiones de la fase 2 del capítulo 2 de las Tierras Azures"] = {
371822,
},
["[DNT] Ability 02 - Periodic"] = {
371825,
373144,
375437,
375539,
377787,
378048,
378137,
378933,
},
["Fragmento de entropía"] = {
371833,
},
["Play Ambient Scene: Alexstrasza + Raszageth Fight [DNT]"] = {
371835,
},
["Channel: Decay from Ground [DNT]"] = {
371837,
},
["Lanzas escalofriantes"] = {
371860,
371864,
},
["[DNT] Holding Food - Fish Burger"] = {
371861,
},
["Ambitious Underboss Name Override + Banner [DNT]"] = {
371863,
},
["Eliminar pérdida de control"] = {
371870,
},
["Anular nombre de acechador oportunista"] = {
371873,
},
["Anular nombre de chamán conspirador"] = {
371874,
},
["Venganza furiosa"] = {
371876,
371886,
371911,
},
["[DNT] Decay Ancient"] = {
371880,
},
["Despawn summoned units [DNT]"] = {
371882,
387697,
},
["Reconocimiendo"] = {
371888,
},
["Summon Reclaimer"] = {
371895,
},
["Explosión de llamas vinculada"] = {
371896,
},
["Ecos Arcanos"] = {
371897,
423640,
423642,
423643,
},
["Display [DNT]"] = {
371898,
},
["Elemental de llamas esclavo"] = {
371899,
},
["Conoce a tu enemigo: protodragones"] = {
371902,
},
["Cancel Know Your Enemy: Proto-Dragons (DND)"] = {
371903,
},
["[DND] Elusive Gnome Found"] = {
371904,
},
["Tras el fuego salvaje"] = {
371905,
371982,
400734,
},
["Channel: MEGA Decay to Target [DNT]"] = {
371906,
},
["[DND] Dragonbane Keep Vista"] = {
371907,
},
["In Scenario Area Trigger [DNT]"] = {
371912,
},
["Invocar a Grititos"] = {
371925,
},
["Invocar bandada de cuervos"] = {
371926,
371928,
371931,
},
["Astudraco perdido en el tiempo"] = {
371930,
},
["Controlador de Piroexplosión"] = {
371932,
},
["[DND] Air Elemental Channel"] = {
371934,
413388,
},
["Ping Mags"] = {
371935,
371937,
371941,
371943,
372925,
372927,
372947,
372949,
},
["Controlador de Congelación profunda"] = {
371938,
},
["Alvi Initial Approach Trigger"] = {
371940,
},
["Display Aura Test"] = {
371945,
},
["Recuperar maná"] = {
371949,
},
["Rifle"] = {
371950,
},
["Controlador de Bloquear y cargar"] = {
371953,
},
["[DNT] Side - Gorloc Village - Final Quest Effects"] = {
371954,
},
["Misil de piedra"] = {
371956,
372802,
373458,
},
["Mecha viviente"] = {
371961,
403561,
403562,
403564,
407053,
},
["Charco de peste"] = {
371962,
371963,
371964,
371965,
},
["Cadena ardiente"] = {
371966,
371992,
372824,
374451,
387059,
},
["Olababas"] = {
371967,
371970,
371973,
372028,
372039,
},
["Retraso de lanzar a selección de objetivo"] = {
371969,
},
["Oleada elemental"] = {
371971,
371977,
371981,
397528,
},
["Expulsión de Escarcha"] = {
371979,
},
["Potenciar tótem"] = {
371980,
371997,
1300085,
1300086,
},
["Ráfaga repelente"] = {
371983,
371987,
371988,
372157,
373409,
373410,
},
["[DNT] Living Bomb Failure Warning"] = {
371985,
},
["Llamada de las tempestades"] = {
371986,
381558,
381560,
382622,
382627,
},
["[DNT] Bomb Exclusion Aura"] = {
371994,
},
["Restriction Aura"] = {
371998,
},
["Ciclo vicioso"] = {
371999,
372015,
372019,
},
["The Waking Shores Aura [DNT]"] = {
372001,
},
["Dragon Isles Aura [DNT]"] = {
372002,
1251205,
},
["Aromas calmantes"] = {
372003,
372025,
},
["Sueño manifiesto"] = {
372006,
427327,
},
["Fin de Disolver naturaleza"] = {
372007,
},
["[DNT] AIcast Placing"] = {
372017,
},
["Summon Vine Locked Chest Invisible Bunny"] = {
372021,
},
["Artefacto de la Expedición Dragontina"] = {
372022,
388166,
388170,
},
["Artefactos de la Expedición Dragontina"] = {
372023,
},
["Huele bien"] = {
372026,
},
["Llamarada fulminante"] = {
372027,
},
["Envuelto en telas de araña"] = {
372044,
374104,
374503,
},
["Tromba de acero"] = {
372047,
372794,
1309705,
},
["Rugido opresor"] = {
372048,
406971,
},
["Cooking sparkle smoke effect between hands [DNT]"] = {
372049,
},
["Arena Enigma"] = {
372050,
372069,
},
["Aliento de hielo"] = {
372051,
372228,
372230,
372765,
372830,
},
["Invocar cofre de roca cerrado"] = {
372054,
},
["Rock Aura"] = {
372062,
},
["Imagen persistente A"] = {
372066,
},
["Desbloquear cofre de roca"] = {
372070,
},
["Remove Rock  Aura Stack"] = {
372071,
},
["Despawn Rock Locked Chest Bunny"] = {
372072,
},
["Imagen persistente B"] = {
372073,
},
["Barrera de magma"] = {
372074,
382791,
382795,
383660,
397383,
409242,
409243,
},
["Imagen persistente C"] = {
372075,
},
["Imagen persistente D"] = {
372076,
},
["Tarea de expedición aceptada"] = {
372078,
372095,
},
["C.H.A.C.H.I.G.U.A.Y."] = {
372084,
},
["Carga en llamas"] = {
372087,
372088,
372796,
372797,
373114,
384430,
384445,
385393,
1305363,
1310157,
1310160,
},
["Protodraco renovado: escamas rojas"] = {
372091,
},
["Lanzador de estrellas"] = {
372092,
},
["Purificar charco"] = {
372096,
},
["Crear objeto: tarea"] = {
372097,
},
["A Ventormenta"] = {
372098,
},
["¡Eres una estrella!"] = {
372099,
},
["[DNT] Kill Credit - Tracking Quest - Bolor Collar"] = {
372100,
},
["Invocar entidad Arcana"] = {
372101,
},
["[DNT] Kill Credit - Tracking Quest - Zaya Collar"] = {
372102,
},
["Tarea abandonada"] = {
372103,
},
["Tutaqan starts conversation [DNT]"] = {
372104,
},
["[DNT] Scenario Border"] = {
372116,
374179,
383775,
388295,
418995,
419875,
420572,
420822,
1227394,
1233928,
1233939,
1234741,
1238842,
1240348,
1285924,
},
["Activar objetivos de roca"] = {
372117,
},
["Desactivar objetivos de roca"] = {
372118,
},
["Saborizante alquímico"] = {
372120,
},
["A Orgrimmar"] = {
372131,
},
["Machaque eruptivo"] = {
372135,
373406,
376186,
383928,
},
["¡Marchitándose!"] = {
372141,
378054,
},
["Chieftain RP Convo Start [DNT]"] = {
372145,
},
["Completar las misiones de la fase 2 del capítulo 2 de las Tierras Azures"] = {
372146,
},
["Lanza devastadora"] = {
372147,
374711,
},
["Tutaqan talk about stones [DNT]"] = {
372150,
},
["Convergencia elemental"] = {
372153,
375438,
},
["[DNT] Time Travelling"] = {
372154,
372159,
},
["[DNT] Lightning Rod"] = {
372156,
},
["Iniciar las misiones de la fase 3 del capítulo 2 de las Tierras Azures"] = {
372164,
},
["Despojar suministros"] = {
372166,
},
["[DNT] Interact Supplies - Effects"] = {
372167,
},
["[DND] Scenario Area Trigger - XXX"] = {
372168,
398037,
398038,
398039,
398040,
},
["¡Eureka!"] = {
372169,
424603,
},
["Start: Boat Boarding RP [DNT]"] = {
372171,
372172,
372175,
383046,
383047,
383048,
},
["Start: Boat Landing  RP [DNT]"] = {
372173,
372174,
372176,
383049,
},
["Stepping Stone"] = {
372177,
},
["Roca pisoteadora Arcana"] = {
372179,
378026,
},
["Arcane Detonation (DNT)"] = {
372181,
},
["Absorbing (DNT)"] = {
372189,
},
["Ojos Arcanos"] = {
372192,
},
["Desvanecimiento de Reflejo exacto"] = {
372193,
},
["Oathstone (DNT)"] = {
372194,
},
["Ping - Sentry"] = {
372196,
},
["Trompazo"] = {
372197,
},
["1. Shrine Restoration, strong blue green effects and impact [DNT]"] = {
372206,
},
["[DNT] Drakonid Wearing Half-Glasses"] = {
372207,
},
["Lava djaradin"] = {
372208,
398200,
},
["Goteo de lava"] = {
372209,
372210,
372211,
394966,
394967,
394968,
},
["Derrame de lava"] = {
372212,
372213,
394964,
394965,
},
["Estrella atrapada 2"] = {
372214,
},
["Placa fundida"] = {
372219,
372220,
},
["Placa obsidiana"] = {
372221,
},
["Arcilla aliviante"] = {
372223,
},
["Hacha de hueso de dragón"] = {
372224,
372225,
},
["[DNT] Ch 4 - End Phase Aura"] = {
372227,
},
["Invocar a Pavethal"] = {
372231,
372232,
373473,
373478,
397637,
397659,
398669,
},
["Bucle energético"] = {
372233,
372234,
},
["Rocas inertes"] = {
372236,
},
["Recogiendo pescado"] = {
372237,
},
["Llamar a arañitas"] = {
372238,
372242,
372770,
372975,
372976,
372978,
},
["Rocas activas"] = {
372240,
},
["Players Won - Summon Questgiver"] = {
372244,
},
["Sanar heridas"] = {
372247,
},
["Summon Fishing Net [DNT]"] = {
372249,
},
["Lanzar red de pesca"] = {
372250,
393734,
},
["Generic Ping to Self"] = {
372251,
372252,
372253,
372255,
1244495,
},
["Capa y daga"] = {
372254,
372256,
},
["[DNT] Play Scene"] = {
372258,
372974,
373110,
382008,
398452,
403082,
417211,
417444,
418190,
418841,
419046,
419070,
421502,
426153,
428782,
428804,
428813,
430768,
432559,
432810,
432822,
432824,
432832,
432836,
432863,
432865,
433221,
434209,
436064,
440300,
440481,
440523,
441773,
445183,
446155,
458621,
459233,
459656,
460109,
460241,
460445,
460550,
461442,
462055,
463552,
463624,
463625,
463728,
463752,
464189,
464191,
464194,
464397,
464716,
465549,
465858,
465864,
470346,
474306,
1214651,
1214652,
1223645,
1224062,
1224076,
1225764,
1226296,
1226899,
1226988,
1227098,
1227168,
1227172,
1227579,
1227608,
1227673,
1227790,
1230696,
1230945,
1231226,
1231658,
1231758,
1231986,
1232084,
1232945,
1233646,
1233805,
1239284,
1239290,
1243681,
1243719,
1243734,
1247535,
1257180,
1261505,
1279974,
1283847,
1285757,
1285776,
1295037,
1296321,
},
["Gorro de culinario novicio"] = {
372259,
},
["Perforar tuétano"] = {
372262,
372266,
},
["Gorro de culinario Bocado"] = {
372263,
},
["[DNT/Unused] Barrier Argument"] = {
372264,
},
["Revisar plan de batalla"] = {
372265,
372271,
372292,
},
["Permanent Feign Death (Electrocuted)"] = {
372269,
},
["Final amenazante"] = {
372276,
372349,
},
["Dragging Tuskarr (DNT)"] = {
372277,
372278,
},
["Embate de estrella 2"] = {
372282,
},
["Embate de estrella"] = {
372283,
},
["[DNT] Arrived"] = {
372285,
},
["Esencia replicante"] = {
372286,
372287,
372294,
372321,
372324,
372325,
372327,
372343,
372359,
372421,
372443,
372445,
},
["Batería incandescente"] = {
372293,
372295,
372296,
372297,
372316,
372317,
372391,
372393,
372400,
},
["Observar la ciudadela"] = {
372300,
},
["[DNT]Kill Credit"] = {
372304,
},
["Malicia cambiante"] = {
372306,
},
["Vehemencia ardiente"] = {
372307,
400370,
},
["Machaque glacial"] = {
372310,
},
["¡Puntuación!"] = {
372312,
376311,
},
["[DNT] Flex Anim"] = {
372318,
},
["[DND] Trigger Mini-Boss Spawn 01"] = {
372320,
},
["Spawn Djaradin Troops [DNT]"] = {
372326,
372328,
},
["El huevo hace bum"] = {
372333,
},
["Asediados"] = {
372337,
},
["Pause if Enemies Near [DNT]"] = {
372338,
},
["[DND] Summon Mini-Boss Air 01"] = {
372340,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
