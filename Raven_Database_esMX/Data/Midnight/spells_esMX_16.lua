local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Maestría de tótems de agua"] = {
382030,
},
["Rannan mejora el D.A.R."] = {
382031,
},
["Cámara de eco"] = {
382032,
},
["Escudos emergentes"] = {
382033,
},
["M.A.S."] = {
382034,
},
["Summon Tinnak [DND]"] = {
382037,
},
["Elementos emergentes"] = {
382042,
382043,
},
["Olas ininterrumpidas"] = {
382046,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Corazón fisurado de Umbrelskul"] = {
382052,
},
["Quest Controls [DNT]"] = {
382057,
},
["Disturbios en Uldaman"] = {
382059,
},
["Defensa aérea"] = {
382060,
},
["Orden: Buscar"] = {
382061,
382070,
382077,
382121,
384982,
},
["Summon: Survey Disc [DNT]"] = {
382063,
},
["Croaker Name Override [DNT]"] = {
382064,
},
["Eyectar barril de croas"] = {
382065,
},
["Quitando croacito"] = {
382068,
},
["Energías tintineantes"] = {
382074,
},
["Energías zumbantes"] = {
382075,
},
["Energías cantantes"] = {
382076,
},
["Marca de tierra de encarnación"] = {
382078,
},
["Marca de escarcha de encarnación"] = {
382079,
},
["Marca de fuego de encarnación"] = {
382080,
},
["Inspirado por la tierra"] = {
382081,
},
["Inspirado por la escarcha"] = {
382082,
},
["Inspirado por la llama"] = {
382083,
},
["Fumigador de plagas"] = {
382084,
383079,
389146,
392624,
392625,
},
["Juramento primalista"] = {
382085,
},
["Choques eléctricos"] = {
382086,
382089,
},
["Improve Harpoon Rope [DND]"] = {
382088,
},
["Inspiración alquímica"] = {
382093,
},
["Fuerza de conmoción"] = {
382094,
},
["Weeding [DNT, UNUSED]"] = {
382099,
},
["Conducción de relámpagos"] = {
382100,
},
["Centinela arcano"] = {
382102,
401088,
},
["Tomo antiguo negro"] = {
382104,
384144,
385183,
385207,
},
["Cápsula vital rebosante"] = {
382108,
384646,
385999,
},
["Descarga de centinela"] = {
382111,
},
["Astilla infecciosa"] = {
382112,
385830,
385838,
},
["Geyser Knock Up"] = {
382115,
},
["Ídolo de descomposición pura"] = {
382116,
388603,
388606,
388608,
388611,
},
["[DNT] The Duck's Hat"] = {
382117,
},
["Bengala de segnollización frenética"] = {
382119,
395874,
395875,
},
["Fulminación primigenia"] = {
382120,
},
["Maligno de las sombras mejorado"] = {
382122,
},
["Red cristalina"] = {
382130,
394618,
},
["Trampa mortal de diamante"] = {
382132,
397405,
397407,
397510,
397511,
397746,
},
["Postura elemental: Hielo"] = {
382133,
},
["Carnada para criatura esquiva"] = {
382134,
383132,
},
["Cancelar repulsión"] = {
382138,
},
["Cuerno de ataque patriota"] = {
382139,
387777,
},
["Matriz resonante"] = {
382141,
383888,
384037,
384792,
},
["Baraja de infierno"] = {
382147,
},
["Egg Sparkles [DNT]"] = {
382158,
},
["Invocar alimaña agradecida"] = {
382159,
},
["Reloj de cuidador"] = {
382161,
},
["Invocar grupo de cacería"] = {
382163,
382164,
},
["[DNT] Pose"] = {
382165,
},
["[DND] Reclaimed Supplies Credit"] = {
382166,
},
["Croa de grupo"] = {
382170,
},
["Oveja del rebaño"] = {
382176,
},
["Machaque arcano"] = {
382179,
388332,
423688,
1230093,
1270356,
},
["Engendrar festín de alimañas"] = {
382180,
},
["Teleport to Embassy [DNT]"] = {
382181,
},
["Penumbra inminente"] = {
382182,
},
["Cuidado otorgado"] = {
382183,
},
["Blocker Aura: Primalists [DNT]"] = {
382184,
},
["Blocker Aura: Dragonriders [DNT]"] = {
382185,
},
["Blocker Aura: Djaradin [DNT]"] = {
382186,
},
["Return to Ground [DNT]"] = {
382187,
},
["Búsqueda de poder"] = {
382188,
},
["Invocar viento voraz"] = {
382189,
},
["Búsqueda de aliados"] = {
382190,
},
["Ola primordial mejorada"] = {
382191,
},
["Búsqueda de peligro"] = {
382192,
},
["Disco de inspección"] = {
382193,
},
["Afinidad de lobo ancestral"] = {
382197,
},
["Jump: Dragonriders (JDA)"] = {
382199,
},
["Start RTC: Dragonriders [DNT]"] = {
382200,
},
["Enfoque totémico"] = {
382201,
1249675,
},
["Jump Down (JDA)"] = {
382203,
},
["Jump: Djaradin (JDA)"] = {
382204,
},
["Jump: Primalists (JDA)"] = {
382205,
},
["Start RTC: Djaradin [DNT]"] = {
382206,
},
["Start RTC: Primalists [DNT]"] = {
382207,
},
["Clear CDs [DNT]"] = {
382210,
382211,
},
["Vientos de Al'Akir"] = {
382215,
382216,
},
["Gran pisotón"] = {
382233,
},
["Letalidad"] = {
382238,
1259922,
},
["Asesino a sangre fría"] = {
382245,
},
["Libro ardiente"] = {
382248,
},
["[DNT] Crystal Beam - East - 2 - UI Override Button"] = {
382254,
},
["[DND] Winter Veil Tree Area Trigger"] = {
382255,
},
["Polvareda arcana"] = {
382259,
},
["Pies veloces"] = {
382260,
},
["Orbe de devastación"] = {
382261,
382262,
418112,
},
["Dummy aura - argali clone applies aura that is despawn timer, 10 sec [DNT]"] = {
382263,
},
["Hurto temporal"] = {
382264,
382279,
},
["Arremetida vehemente"] = {
382265,
382267,
382274,
382276,
382277,
382278,
},
["Enlazar protodraco de regeneración"] = {
382271,
},
["[DNT] Console Activate"] = {
382273,
},
["Cuchilla consagrada"] = {
382275,
382522,
404834,
407475,
462970,
},
["[DNT] Spark Waiting"] = {
382283,
},
["[DNT] Flag Achievement Tracking Quest"] = {
382284,
},
["[DNT] Summon Trilvarus"] = {
382285,
},
["Colocar bandera"] = {
382287,
388269,
1275626,
},
["Bandera de cartógrafo"] = {
382288,
},
["Lucidez veloz"] = {
382297,
},
["[DNT] Ritual Olias Rivershaw"] = {
382304,
},
["Arcanocristalizado"] = {
382307,
382963,
},
["Pisotón potenciado"] = {
382308,
},
["Fisher Photo Eligibility [DNT]"] = {
382313,
382314,
},
["Arma de Vida terrestre mejorada"] = {
382315,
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
384434,
386507,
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
385939,
385942,
},
["Escáner térmico de alta intensidad"] = {
382326,
386152,
386153,
386154,
386156,
386157,
386158,
386159,
},
["Fardo de fuegos artificiales"] = {
382327,
},
["S.A.L.V.A.D.O.R."] = {
382328,
385817,
385819,
385820,
394109,
394114,
},
["Compadre de pesca de khaz'gorita"] = {
382329,
},
["Lata de combustión de criaturas"] = {
382330,
386690,
386691,
386768,
386771,
386776,
386790,
386792,
386835,
386836,
386837,
386838,
},
["P.A.T.O.Ñ.U.E.L.O."] = {
382331,
386273,
386279,
386313,
386315,
},
["Granada de distorsión pegajosa"] = {
382333,
384534,
384535,
384536,
384537,
384607,
384608,
386551,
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
384496,
384501,
384515,
384516,
384518,
384519,
},
["Artilugio: Circuito con descarga a tierra"] = {
382344,
},
["Fusibles de seguridad variados"] = {
382345,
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
385347,
415446,
},
["Botón Y.O.G.A.N.O. Mk10"] = {
382353,
384068,
384071,
},
["Cajón sospechosamente ruidoso"] = {
382354,
},
["Lata de combustión de criaturas para tontos"] = {
382355,
386839,
386840,
386841,
386842,
386843,
386844,
},
["Desplazador gravitacional para tontos"] = {
382356,
386582,
386584,
386585,
386587,
386588,
386589,
},
["Carga de deconstrucción primigenia para tontos"] = {
382357,
386521,
386523,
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
386322,
386324,
386364,
386365,
386366,
386367,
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
["Hurgar en la chatarra"] = {
382374,
},
["Puñado de tuercas de serevita"] = {
382375,
},
["Bobina con resorte eléctrico"] = {
382376,
},
["Pólvora explosiva siempreardiente"] = {
382377,
},
["Engranajes engrasados"] = {
382378,
},
["Condensador arcoluz"] = {
382379,
},
["Chasis de máquina reforzado"] = {
382380,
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
385765,
385860,
385885,
385886,
385891,
385892,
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
["Conversation Aura: Talk/Point/Roarr [DNT]"] = {
382409,
},
["Despertar helado"] = {
382414,
384694,
385811,
},
["Baile refrescante"] = {
382415,
384613,
384615,
384624,
384682,
384684,
},
["Black Dragon Ghost Cosmetic [DNT]"] = {
382420,
},
["Tentempié"] = {
382421,
382422,
382477,
473166,
},
["Descarga de tormenta rencorosa"] = {
382426,
},
["Gran banquete de los kalu'ak"] = {
382427,
},
["Arpón rubí"] = {
382429,
},
["Santificación"] = {
382430,
382492,
424616,
424622,
432977,
433671,
},
["[DND] Tool Visual"] = {
382432,
},
["Tótem de encantamiento putrefacto"] = {
382435,
},
["Porcupine Hide Emote [DNT]"] = {
382438,
},
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Encantamiento putrefacto"] = {
382444,
382448,
},
["[DNT] Launch Boulder"] = {
382451,
},
["Frasco de baba extra"] = {
382452,
383129,
},
["[DNT] Warn Flyer"] = {
382453,
},
["Golpe interruptor"] = {
382454,
1320361,
},
["Infierno llameante"] = {
382455,
},
["[DNT] Tuskarr Kite Master"] = {
382456,
},
["[DNT] Olias Finish Ritual"] = {
382457,
},
["Secuela resonante"] = {
382458,
},
["[DNT] Hit by Rock"] = {
382464,
},
["Herramienta potenciadora"] = {
382465,
},
["Comunión con las Islas"] = {
382466,
},
["[DNT] Summon Spark"] = {
382467,
},
["[DNT] Spark Maintain"] = {
382468,
},
["[DNT] Investigate Spark"] = {
382469,
},
["Oveja fugitiva"] = {
382470,
383566,
},
["Axebeak Holding Fruit [DNT]"] = {
382472,
},
["[DNT] Luna Periodic Test"] = {
382473,
},
["10.0 Quest - Plains - Toy - Rock of Appreciation - Summon - Feast of Appreciation - Feast"] = {
382475,
},
["Hielo rígido"] = {
382481,
},
["Corriente de vitalidad"] = {
382482,
},
["[DNT] Cancel Follow"] = {
382485,
382491,
},
["[DNT] Pandaren Kite Master"] = {
382486,
},
["Cosmetic: Wind Vortex [DNT]"] = {
382487,
385937,
},
["Tomo de Antonidas"] = {
382490,
},
["Tomo de Rhonin"] = {
382493,
},
["Channel: Earth to Multiple Targets [DNT]"] = {
382494,
},
["Cosmetic: Earth State [DNT]"] = {
382495,
},
["Detección de anomalías Mk I"] = {
382498,
382499,
},
["Target Objects [DNT]"] = {
382500,
},
["Anulación de mecanismo"] = {
382501,
382502,
},
["Brebaje oscuro"] = {
382504,
},
["Toddy's Torch [DNT]"] = {
382510,
},
["Remates sombríos"] = {
382511,
},
["Descubrir debilidad mejorada"] = {
382512,
},
["Sin rastro"] = {
382513,
},
["Arremetidas furiosas"] = {
382529,
390354,
},
["[DNT] Scaps Pot Stuck on Head"] = {
382531,
},
["Vehicle Defense (DNT)"] = {
382534,
382535,
382635,
382637,
},
["[DNT] Ooze Explosion"] = {
382540,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["Primalist Death [DNT]"] = {
382544,
421410,
},
["Tharohn canaliza hacia la consola"] = {
382546,
},
["Herramienta energizada"] = {
382547,
},
["[DNT] Charged Focus"] = {
382548,
},
["Dolor y beneficio"] = {
382549,
382551,
},
["Temporadas pasajeras"] = {
382550,
},
["Corteza de hierro mejorada"] = {
382552,
},
["Iratormenta"] = {
382555,
382556,
},
["Tranquilizada temporalmente"] = {
382557,
},
["Egg Wagon Post Summon Ping [DNT]"] = {
382560,
},
["Barrera de hielo masiva"] = {
382561,
},
["Sad Kits [DNT]"] = {
382562,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Reduplicación"] = {
382569,
},
["Tormenta de insectos"] = {
382570,
382572,
},
["Desdén de Tyr"] = {
382576,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Disparo instantáneo"] = {
382598,
382617,
384287,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Summons Wind Eagles (DNT)"] = {
382603,
},
["Toque espiritual"] = {
382605,
},
["Arcane Explosion - Rannan"] = {
382606,
},
["Camera Use Silence [DNT]"] = {
382608,
},
["[DNT] Conversation Ping"] = {
382610,
393409,
422472,
427571,
448289,
465441,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 1)"] = {
382619,
},
["[DNT] Ping Boat 1"] = {
382626,
},
["[DNT] Dropping Bronze Crystal"] = {
382629,
},
["Start Flowers Conversation [DNT]"] = {
382631,
},
["Start Seeds Conversation [DNT]"] = {
382633,
},
["Start Fruit Conversation [DNT]"] = {
382636,
},
["[DNT] Chance to Start Conversation"] = {
382641,
},
["Kill Credit: Deaddrop Dropped [DNT]"] = {
382643,
},
["Summon Spheres (DNT)"] = {
382651,
},
["Tempestad espiralada"] = {
382656,
382658,
},
["Cosmetic - Bear Swipe (DNT)"] = {
382659,
},
["Channel: Hold Dragon Tablet (+Broom) [DNT]"] = {
382660,
},
["Channel: Control Magical Tools (Arcane) [DNT]"] = {
382661,
},
["[DNT] Spark Transition"] = {
382664,
},
["Lightning Beam (DNT)"] = {
382665,
},
["Arcane Beam (DNT)"] = {
382666,
},
["Misil de Raszageth"] = {
382668,
},
["Raszageth Ping (DNT)"] = {
382669,
},
["Flecha de tempestad"] = {
382670,
386016,
386017,
386020,
386023,
386035,
386037,
392151,
},
["Storm Sphere (DNT)"] = {
382672,
382675,
},
["Explosión tormentosa"] = {
382673,
},
["Storm Target Ping (DNT)"] = {
382674,
},
["Invocar cría rubí"] = {
382680,
382681,
},
["[DNT] Tuskarr kid wearing gnoll backpack"] = {
382689,
},
["[DNT] Trainee Spawn RP"] = {
382690,
},
["Set Health 33%, Stop Regen - Self [DNT]"] = {
382691,
1224455,
},
["[DNT] Gnoll Kid Wear Glasses"] = {
382693,
},
["Embate de baluarte"] = {
382696,
},
["World RP Complete"] = {
382697,
382698,
383099,
393794,
394086,
394089,
},
["End of RTC: Raszageth [DNT]"] = {
382699,
},
["World RP Restriction Aura"] = {
382703,
},
["Sanar escamas"] = {
382704,
},
["World RP Cancel Aura"] = {
382706,
},
["Escudo volcánico"] = {
382708,
397010,
401858,
401866,
401867,
402066,
425030,
430029,
430031,
},
["Mazo: en tiempo de reutilización"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["Daño llameante"] = {
382719,
},
["[DNT] Call for help"] = {
382722,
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
["¡Congelación cerebral!"] = {
382730,
},
["Energía de fruta dragón"] = {
382733,
392721,
},
["Guardia aérea"] = {
382734,
},
["Zorig al rescate"] = {
382736,
},
["Reflejos defensivos"] = {
382741,
},
["Tómalos por sorpresa"] = {
382742,
385907,
430035,
},
["[DNT] Start Conversation 2"] = {
382743,
},
["[DNT] Chance to Start Conversation 2"] = {
382744,
},
["DNT Sanity Check Voracious Hunger"] = {
382745,
},
["Daga de guardamano mejorada"] = {
382746,
},
["Azote pegajoso"] = {
382749,
},
["Adicto al maná"] = {
382750,
},
["[DNT] Anti-Air in Range"] = {
382751,
401267,
},
["Baraja de la Luna Negra: General en tiempo de reutilización"] = {
382752,
},
["En la mira"] = {
382753,
},
["Temporal Attunement [DNT]"] = {
382754,
382770,
},
["Invocar a Zorig"] = {
382757,
},
["Conversation Aura: Talk Only [DNT]"] = {
382759,
},
["Conversation Amongst Everyone!"] = {
382760,
},
["Potencia aplastante"] = {
382764,
},
["¡Matar y hablar!"] = {
382769,
},
["¡Muerto... de amor!"] = {
382771,
},
["[DNT] Door Beam - 1 - Area Trigger"] = {
382772,
},
["[DNT] Door Beam - 2 - UI Override Button"] = {
382773,
},
["[DNT] Anti-Air Marker"] = {
382774,
},
["Create Fabric Scrap Conversation 1 [DNT]"] = {
382775,
},
["Niebla protectora"] = {
382777,
412972,
},
["Corteza ardiente"] = {
382778,
383060,
},
["Create Conversation [DNT]"] = {
382779,
383968,
409806,
410062,
410064,
410187,
467309,
467310,
1270647,
1306926,
},
["[DNT] Cancel Zorig Summons"] = {
382781,
},
["Transform: Visage -> Dragon (Red) [DNT]"] = {
382784,
382785,
},
["Garras de descomposición"] = {
382787,
},
["Control despierto"] = {
382788,
},
["¡Mátalos con amor!"] = {
382789,
},
["Canalización arcana de cuidador arcano"] = {
382793,
},
["Grupo inquieto"] = {
382794,
394801,
},
["Scene: Dragons Arrival [DNT]"] = {
382797,
},
["Contagio marchitante"] = {
382798,
382802,
382808,
383087,
},
["Oscurecido"] = {
382799,
411254,
411542,
412223,
1254758,
1254824,
1300246,
},
["Escudo acumulativo"] = {
382800,
},
["Signal Flare (Red Dragon) [DNT]"] = {
382804,
},
["Event Test [DNT]"] = {
382807,
},
["Kill Credit: Flare [DNT]"] = {
382809,
},
["Kill Credit: Arrival [DNT]"] = {
382810,
},
["Cría telafrío"] = {
382811,
},
["Wrathion & Ebyssian 01"] = {
382815,
},
["Wrathion & Ebyssian 02"] = {
382816,
},
["Vientoazotado"] = {
382817,
},
["Summon Lillistrazsa [DNT]"] = {
382818,
382819,
},
["Velocidad temporal"] = {
382824,
382826,
384360,
},
["Conducto de Fuerte Tyr"] = {
382825,
},
["Escoltando a Patito Feliz"] = {
382828,
},
["Expurgación arcana"] = {
382829,
},
["Summon Lunker (BIGGER Lava)"] = {
382831,
},
["Cosmetic - Breath Bubbles (Bigger)"] = {
382834,
},
["As de fuego"] = {
382835,
},
["Brutalizar"] = {
382836,
1300243,
1300244,
},
["Dos de fuego"] = {
382837,
},
["Tres de fuego"] = {
382838,
},
["Cuatro de fuego"] = {
382839,
},
["Cinco de fuego"] = {
382840,
},
["Seis de fuego"] = {
382841,
},
["Siete de fuego"] = {
382842,
},
["Ocho de fuego"] = {
382843,
},
["As de escarcha"] = {
382844,
},
["Dos de escarcha"] = {
382845,
},
["Tres de escarcha"] = {
382846,
},
["Cuatro de escarcha"] = {
382847,
},
["Cinco de escarcha"] = {
382848,
},
["Seis de escarcha"] = {
382849,
},
["Siete de escarcha"] = {
382850,
},
["Ocho de escarcha"] = {
382851,
},
["As de tierra"] = {
382852,
},
["Dos de tierra"] = {
382853,
},
["Tres de tierra"] = {
382854,
},
["Cuatro de tierra"] = {
382855,
},
["Cinco de tierra"] = {
382856,
},
["Seis de tierra"] = {
382857,
},
["Siete de tierra"] = {
382858,
},
["Ocho de tierra"] = {
382859,
},
["As de aire"] = {
382860,
},
["Dos de aire"] = {
382861,
},
["Tres de aire"] = {
382862,
},
["Cuatro de aire"] = {
382863,
},
["Cinco de aire"] = {
382864,
},
["Seis de aire"] = {
382865,
},
["Siete de aire"] = {
382866,
},
["Ocho de aire"] = {
382867,
},
["Partetierras"] = {
382868,
382870,
384960,
385193,
385339,
388095,
392115,
395904,
1217562,
1217563,
1217584,
1217603,
1299145,
},
["Cannon Sphere (DNT)"] = {
382869,
},
["Cañón arcano"] = {
382871,
},
["Unlock Chest Object [DNT]"] = {
382873,
398607,
405385,
},
["[DNT] Generic Pick a Spell by Random Luck"] = {
382874,
},
["Set Health 5%, Stop Regen - Self [DNT]"] = {
382875,
},
["Temporalmente desplazado"] = {
382879,
},
["Porción de pastel"] = {
382882,
},
["Succionar descomposición"] = {
382883,
382887,
},
["¡Qué delicia!"] = {
382885,
},
["Descomposición succionada"] = {
382891,
},
["Transform: Dragon -> Visage (Red) [DNT]"] = {
382892,
382893,
},
["Especialización en armas de una mano"] = {
382895,
},
["Especialización en armas de dos manos"] = {
382896,
},
["Transform: Visage -> Dragon (Blue) [DNT]"] = {
382898,
382901,
},
["Steria Knock Down [DNT]"] = {
382899,
},
["Especialización en doble empuñadura"] = {
382900,
},
["[DNT] Start Conversation 3"] = {
382902,
},
["[DNT] Chance to Start Conversation 3"] = {
382903,
},
["Transform: Visage -> Dragon (Black) [DNT]"] = {
382905,
382917,
},
["Water Elemental Visual [DNT]"] = {
382906,
},
["[DNT] Kill Credit - Sundered Flame Clue Found"] = {
382907,
},
["Construyendo estructura"] = {
382911,
},
["Portabaraja escamas bronce"] = {
382913,
},
["Defense Cleanup (DNT)"] = {
382914,
},
["Q70041 Abandoned (DNT)"] = {
382915,
},
["Transform: Visage -> Dragon (Green) [DNT]"] = {
382918,
382919,
},
["Transform: Visage -> Dragon (Bronze) [DNT]"] = {
382920,
382921,
},
["Aura de restricción"] = {
382922,
385758,
},
["Transform: Visage -> Dragon (Generic) [DNT]"] = {
382923,
382924,
},
["Transform: Dragon -> Visage (Blue) [DNT]"] = {
382926,
382927,
},
["Transform: Dragon -> Visage (Black) [DNT]"] = {
382928,
382929,
406061,
406062,
},
["Transform: Dragon -> Visage (Green) [DNT]"] = {
382930,
382931,
},
["Transform: Dragon -> Visage (Bronze) [DNT]"] = {
382933,
382934,
},
["Set Health 50%, Stop Regen - Self [DNT]"] = {
382935,
},
["Transform: Dragon -> Visage (Generic) [DNT]"] = {
382936,
382937,
},
["Lecciones adaptativas"] = {
382938,
},
["Placas reforzadas"] = {
382939,
},
["[DNT] Follow Me"] = {
382942,
},
["Experiencia en destreza"] = {
382944,
383295,
389308,
},
["Tomando sopa"] = {
382945,
388735,
412688,
412715,
424589,
1277452,
},
["Golpes feroces"] = {
382946,
392778,
},
["Defensa ancestral"] = {
382947,
},
["Desafío perforante"] = {
382948,
},
["[DNT] Sound - Force Anim Fidget Test"] = {
382951,
},
["Kill Credit: Majordomo [DNT]"] = {
382952,
},
["Conversation Aura: Talk/Point [DNT]"] = {
382955,
},
["Baraja de la Luna Negra: Inferno"] = {
382957,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Fishing KID"] = {
382962,
},
["Test Spell - Trigger"] = {
382964,
},
["Prospección de Kul Tiras y Zandalar"] = {
382973,
},
["Prospección de Legion"] = {
382975,
},
["Prospección de Pandaria"] = {
382977,
},
["Prospección de Cataclysm"] = {
382978,
},
["Prospección de Rasganorte"] = {
382979,
},
["Prospección de Terrallende"] = {
382980,
},
["Molienda de las Islas Dragón"] = {
382981,
},
["Molienda de Shadowlands"] = {
382982,
},
["Channel: Earth Pool + Throw Gems [DNT]"] = {
382983,
},
["Molienda de Kul Tiras y Zandalar"] = {
382984,
},
["Molienda de Legion"] = {
382986,
},
["Molienda de Draenor"] = {
382987,
},
["Molienda de Pandaria"] = {
382988,
},
["Molienda de Cataclysm"] = {
382989,
},
["Molienda de Rasganorte"] = {
382990,
},
["Molienda de Terrallende"] = {
382991,
},
["Channel: Earth Pool + Throw Gems - Missile [DNT]"] = {
382992,
},
["Molienda clásica"] = {
382994,
},
["Prospección clásica"] = {
382995,
},
["Exclusion Aura [dnt]"] = {
382999,
383000,
383001,
},
["Exclusion Aura Cancel [dnt]"] = {
383002,
383003,
383004,
},
["Bucle cronológico"] = {
383005,
},
["Kill Credit: Infirmary Firmed [DNT]"] = {
383006,
},
["Órbita elemental"] = {
383010,
},
["Núcleo de la creación"] = {
383012,
},
["Limpieza contraveneno"] = {
383014,
383015,
403922,
},
["Tótem piel de piedra"] = {
383017,
},
["Tótem de aire sosegado"] = {
383019,
},
["Aire sosegado"] = {
383020,
395129,
},
["Channel: Bronze Beam to Target (From Base to Base) [DNT]"] = {
383021,
},
["Tumbos temporales"] = {
383022,
},
["Spin! [DNT]"] = {
383023,
},
["time trouble [DNT]"] = {
383024,
},
["Almeja con espinas blandas"] = {
383026,
},
["Warning: Sendrax Despawned [DNT]"] = {
383028,
},
["Diligencia"] = {
383032,
},
["Rebobinar daño"] = {
383033,
},
["Lethanak's Sword [DNT]"] = {
383035,
},
["Ping: Convo 2 [DNT]"] = {
383036,
},
["Ping: Convo 3 [DNT]"] = {
383037,
},
["Strange Whispers [DNT]"] = {
383038,
383042,
},
["Susurros extraños"] = {
383039,
},
["Whispers [DNT]"] = {
383040,
383041,
394996,
394997,
394998,
394999,
},
["Paquete de naipes de la Luna Negra"] = {
383058,
},
["Cocinar banquete de delicias dracónicas en preparación"] = {
383063,
},
["Ventana de construcción: banquete de delicias dracónicas en preparación"] = {
383064,
},
["Siesta con patito"] = {
383065,
},
["Aura: Jeb's Climbing Gear [DNT]"] = {
383066,
},
["Furia fraternal"] = {
383067,
},
["Solidaridad fraternal"] = {
383068,
},
["Impacto devastador"] = {
383070,
383073,
},
["Play RTC: Alexstrasza Meet [DNT]"] = {
383074,
},
["Otorgar habilidades de fila"] = {
383077,
},
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["Olla de cocina maruuk"] = {
383081,
},
["Entrenamiento bárbaro"] = {
383082,
},
["Romper prisión"] = {
383083,
},
["Oleada de agua"] = {
383084,
},
["[DND] Quest Complete"] = {
383085,
},
["Cebo de pez dragón alerón"] = {
383090,
383093,
},
["[DND] Summon Mover"] = {
383091,
},
["Protección arcana"] = {
383092,
},
["Cebo de dorado de aleta insular"] = {
383094,
383095,
},
["Golpe de fango"] = {
383097,
},
["[DNT] Decay Beam"] = {
383100,
387882,
1315973,
1315999,
},
["Alga enredadora"] = {
383102,
383105,
411394,
411396,
448162,
448166,
448167,
448173,
},
["[DNT] Decay Channeler"] = {
383109,
},
["Contribute Ingredients - Hoard of Draconic Delicacies (DNT)"] = {
383110,
383111,
383114,
383117,
383118,
383119,
383120,
383122,
383123,
383125,
383126,
383127,
},
["[DNT] RP Ping"] = {
383112,
383134,
383140,
433484,
},
["Ritual de extracción"] = {
383113,
},
["Golpes de conmoción"] = {
383115,
383116,
383124,
},
["[DNT] Honorary Dryad"] = {
383131,
},
["Llamado de vida"] = {
383133,
383135,
},
["Velocidad de vuelo"] = {
383137,
383437,
383438,
397214,
421983,
1264115,
},
["Channel: Hold Molten Ore in Tongs [DNT]"] = {
383142,
},
["Maldición de debilitamiento"] = {
383143,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Banquete de delicias dracónicas terminado"] = {
383146,
},
["Infusión de descomposición"] = {
383147,
383156,
383161,
},
["Chispa divina"] = {
383153,
},
["Golpes de barrido mejorados"] = {
383155,
},
["[DNT] Despawn Clones - 2"] = {
383157,
},
["Prisión pegajosa"] = {
383158,
383752,
},
["Tsunami devastador"] = {
383159,
383204,
383218,
387357,
387598,
387599,
387634,
388712,
427888,
427893,
},
["Amplificación arcana azur"] = {
383166,
},
["[DND] Area Trigger Triggered Spell"] = {
383167,
},
["Amplificación azur"] = {
383168,
},
["Herradura de la suerte"] = {
383169,
},
["Attack1H>Death [DNT]"] = {
383170,
383176,
},
["Salute>SitGround Cycle [DNT]"] = {
383175,
},
["Shout>CustomSpell01 [DNT]"] = {
383179,
},
["ReadyUnarmed>ReadyUnarmed [DNT]"] = {
383180,
},
["Bow>Sleep Cycle [DNT]"] = {
383181,
},
["Excavar hacia la libertad"] = {
383183,
},
["Conversation Aura: Centaur with Dog [DNT]"] = {
383184,
},
["Alivianamiento místico"] = {
383186,
383189,
383190,
384258,
384293,
387721,
387722,
387725,
387727,
},
["Yeti Sitting [DNT]"] = {
383187,
},
["Caparazón personal"] = {
383188,
},
["Suelas cargadas"] = {
383201,
},
["Conversation Aura: Talk/Exclamation [DNT]"] = {
383207,
},
["Dummy Aura - For Sound - Apply Aura [DNT]"] = {
383209,
1222416,
},
["Channel: Read Floating Book (Dragon) (RedFX) [DNT]"] = {
383210,
},
["Dummy Aura - For Sound - Cancel Aura [DNT]"] = {
383211,
},
["Lamentablemente bien alimentado"] = {
383212,
},
["\"Refrigerio\""] = {
383213,
},
["Khadgar Beam (DNT)"] = {
383214,
},
["Channel: Hold Planter [DNT]"] = {
383215,
},
["Golpes estimulantes"] = {
383219,
383226,
391960,
391962,
},
["Churnbelly Tea Vomit Effect (DNT)"] = {
383220,
383221,
},
["Justicia inmediata"] = {
383228,
},
["Explosión de caracol"] = {
383229,
},
["[DND] Mover Periodic and Visual"] = {
383230,
},
["[DNT] AIcast Throw Rock"] = {
383234,
383239,
383246,
},
["Salva de saliva"] = {
383236,
383238,
383240,
395860,
395861,
395862,
450428,
450430,
470845,
470846,
470847,
},
["Tajo de magma"] = {
383237,
},
["See Time Capsule [DNT]"] = {
383244,
},
["Canalización de energía temporal"] = {
383245,
},
["Conversation Aura: Talk/Roar/Laugh [DNT]"] = {
383247,
},
["[DNT] Summon Bronze Crystal Chunks - 4a"] = {
383248,
},
["Roar>Laugh [DNT]"] = {
383250,
},
["[DNT] Summon Bronze Crystal Chunks - 2a"] = {
383251,
},
["[DNT] Summon Bronze Crystal Chunks - 1"] = {
383252,
},
["[DNT] Weapon Rack Selector"] = {
383253,
},
["[DNT] In Gauntlet"] = {
383255,
},
["[DNT] Summon Bronze Crystal Chunks - 2b"] = {
383258,
},
["Cruzado ágil"] = {
383259,
},
["[DNT] Summon Bronze Crystal Chunks - 2c"] = {
383260,
},
["Cuchilla de condenación"] = {
383263,
},
["Invocar bakar"] = {
383265,
383266,
396382,
396385,
},
["Dragon Riding: AdvFlyRoll [DNT]"] = {
383267,
},
["Barca colmillarr"] = {
383268,
383279,
},
["[DNT] Gauntlet Controller Aura"] = {
383273,
},
["Invocar ohuna"] = {
383277,
383278,
388720,
388763,
395193,
395198,
},
["Oportunidad oculta"] = {
383281,
},
["Montando dragón"] = {
383284,
},
["Transmisión sanguínea"] = {
383287,
385703,
385704,
1265406,
},
["[DNT] Summon Sled"] = {
383288,
383289,
392313,
404692,
404702,
466136,
},
["Golpes desgarradores"] = {
383293,
},
["Summon Sled, Reset"] = {
383294,
},
["Pensamiento crítico"] = {
383297,
389306,
392776,
},
["Marca fundida"] = {
383298,
383301,
421597,
421606,
421608,
},
["Ondas de rafting"] = {
383299,
},
["Arma vorágine mejorada"] = {
383303,
},
["Create Time Capsule [DNT]"] = {
383306,
},
["Armamentos reforzados"] = {
383308,
},
["Alijo obsidiana"] = {
383309,
},
["[DNT] Kid Ride Sled (with you)"] = {
383318,
},
["Dracoequitador hidalgo"] = {
383319,
},
["Invocar niño"] = {
383320,
},
["[DND] Summon Visual"] = {
383321,
},
["Portabaraja de la Luna Negra: Inferno"] = {
383325,
},
["Dracoequitador temerario"] = {
383326,
},
["En transporte"] = {
383330,
},
["Portabaraja escamas de ascuas"] = {
383333,
},
["Gracia interna"] = {
383334,
383335,
},
["Portabaraja escamazur"] = {
383336,
},
["Portabaraja escamas céleres"] = {
383337,
},
["Valor en la victoria"] = {
383338,
},
["Portabaraja escamas sabias"] = {
383339,
},
["Cuchilla sagrada"] = {
383342,
},
["Dracoequitador aventurero"] = {
383348,
},
["Dragon Riding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
383349,
},
["Energía inagotable"] = {
383352,
},
["[DNT] Kill Credit - Wounded Soldier Healed"] = {
383355,
},
["[DNT] Giant Despawn"] = {
383357,
},
["Cargas de cielonáutica"] = {
383359,
},
["Furia de Liadrin"] = {
383361,
383362,
},
["Invocar cría esmeralda"] = {
383364,
383370,
},
["Invocar cría azur"] = {
383365,
383372,
},
["Anular Eyectar"] = {
383368,
},
["¡Lanzar bola de nieve!"] = {
383369,
},
["Controles de girocóptero"] = {
383371,
386969,
},
["Time Portal [DNT]"] = {
383373,
383393,
383400,
383413,
},
["Goulash qalashi"] = {
383374,
383376,
383403,
},
["Tu yo vil"] = {
383377,
383398,
383408,
383589,
},
["Control"] = {
383378,
442390,
1257999,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["Costas del Despertar"] = {
383382,
455269,
},
["Oleada de putrefacción"] = {
383385,
383387,
383390,
383392,
383399,
},
["Trecho Azur"] = {
383386,
455268,
},
["Siente el calor"] = {
383391,
383395,
},
["[DNT] Centaur Hyped"] = {
383402,
},
["Celebration [DNT]"] = {
383411,
469971,
},
["Encogedor de Pananotl"] = {
383416,
},
["Exposition - Area Trigger [DNT]"] = {
383417,
},
["Elemental de hielo primigenio"] = {
383422,
},
["Dracthyr Wings Close [DNT]"] = {
383425,
},
["Chasquido mágico"] = {
383426,
383428,
},
["Conexión de recolector de cristales"] = {
383431,
},
["Llamas selladoras"] = {
383432,
383433,
383435,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["R.A.D. Kill bunny"] = {
383436,
},
["Instrumentos contundentes"] = {
383442,
},
["Cambio de rumbo"] = {
383444,
383448,
},
["Entrenamiento de cría"] = {
383450,
383453,
383475,
383483,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Dragonriding: AdvFlyFlapBig [DNT]"] = {
383464,
},
["R.A.D.D.E.R. Kill bunny"] = {
383467,
},
["Furia vigorizante"] = {
383468,
385174,
},
["Decreto radiante"] = {
383469,
384052,
},
["Grilletes estáticos"] = {
383477,
},
["Trufa silvestre"] = {
383480,
383487,
392749,
},
["Machacar tu yo vil"] = {
383488,
},
["[DNT] Ping Dragon"] = {
383494,
},
["[DNT] Dragon Crystal Reverse Missile - West"] = {
383495,
},
["Tormenta potenciada"] = {
383496,
387191,
391713,
},
["Yo vil machacado"] = {
383497,
},
["Reaction Minigame (DNT)"] = {
383498,
383500,
383505,
383557,
398934,
},
["[DNT] Set Health 50%, Stop Regen - Self"] = {
383506,
},
["Botón 01"] = {
383507,
},
["Botón 02"] = {
383508,
},
["Botón 03"] = {
383509,
},
["Manojo de naipes: Islas Dragón"] = {
383512,
},
["[DNT] Time Pull Complete - West"] = {
383514,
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
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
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
385581,
385582,
385583,
396142,
396143,
396144,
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
["Antler Strike Tree (DNT)"] = {
383537,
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
["Dracthyr Wings Close R ONLY [DNT]"] = {
383553,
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
["Dracthyr Wings Close L ONLY [DNT]"] = {
383559,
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
["[DNT] Push Loot"] = {
383568,
463299,
464882,
469280,
473302,
473498,
473499,
473501,
473717,
1242700,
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
454928,
454929,
454930,
},
["Contrato: Expedición Dragontina"] = {
383593,
384468,
384469,
384470,
},
["Fishing Pool - VFX [DNT]"] = {
383594,
},
["Tormenta envolvente"] = {
383600,
383601,
},
["Agostar mejorado"] = {
383604,
383608,
},
["Aluvión frenético"] = {
383605,
},
["Invocar armaduronte anciano esquivo"] = {
383607,
},
["[DNT]Titan Ward Orb Reactivation Impact"] = {
383609,
},
["DESTRIPAR VÉRTEBRA"] = {
383611,
383612,
},
["Invocar oso zarpaglacial esquivo"] = {
383615,
},
["Invocar dracovulpis anciano esquivo"] = {
383617,
},
["[DNT] Override Security"] = {
383619,
},
["Invocar colmillorroca anciano esquivo"] = {
383620,
},
["Invocar tormentagarto esquivo"] = {
383621,
},
["Invocar salamantra primigenia esquiva"] = {
383622,
},
["Shiverweb Queen Cosmetic [DNT]"] = {
383623,
},
["Invocar magmamut dominante esquivo"] = {
383624,
},
["Duck Alarm [DNT]"] = {
383625,
},
["Invocar dracovulpis esquivo"] = {
383626,
},
["Invocar nutruk esquivo"] = {
383627,
},
["Invocar observador pétreo esquivo"] = {
383628,
},
["Invocar alce dominante esquivo"] = {
383629,
},
["Invocar cristalespín esquivo"] = {
383630,
},
["Invocar zancacuernos esquivo"] = {
383631,
},
["Invocar ohuna esquiva"] = {
383632,
},
["Invocar bakar feral esquivo"] = {
383633,
},
["Invocar colmillorroca esquivo"] = {
383635,
},
["Duck Feathers [DNT]"] = {
383636,
},
["Channel: Water Spout [DNT]"] = {
383638,
},
["Invocar boca de dragón esquivo"] = {
383639,
},
["Invocar graznaterror ardiente esquivo"] = {
383640,
},
["Invocar magmamut esquivo"] = {
383641,
},
["Invocar fénix de lava esquivo"] = {
383642,
},
["Invocar truenagarto esquivo"] = {
383643,
},
["Invocar protodragón esquivo"] = {
383644,
},
["Invocar vorquin esquivo"] = {
383645,
},
["Invocar salamantra esquiva"] = {
383646,
},
["Invocar protodragón primigenio esquivo"] = {
383647,
},
["Refinar serevita |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383649,
},
["Ejército de arrabio"] = {
383651,
383656,
385831,
},
["Misiles arcanos mejorados"] = {
383661,
},
["¡Juego completado!"] = {
383662,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting"] = {
383664,
},
["Estallidos incendiarios"] = {
383665,
},
["Holding Bottles [DNT]"] = {
383667,
},
["[DND] Area Trigger Tripped Impact"] = {
383672,
},
["[DND] Area Trigger Low Display"] = {
383674,
},
["Cosmetic - Cancel -  Reading Book, Dragon Tome, No frills, Sitting"] = {
383678,
},
["Aliento de granito"] = {
383683,
383688,
383689,
},
["Orbe de poder"] = {
383686,
399311,
422684,
},
["Invocar ohuna de guerra"] = {
383690,
},
["Patada oscura mejorada"] = {
383695,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting, 20 seconds [DNT]"] = {
383699,
},
["Marca fatal"] = {
383704,
383706,
},
["[DNT] Set Health 75-85%, Stop Regen - Self"] = {
383708,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Cadáveres en llamas"] = {
383716,
},
["Acorralado"] = {
383717,
403256,
},
["Agonizante"] = {
383718,
},
["[DNT] Kill Credit - Night Elf Healed"] = {
383723,
},
["Gresca"] = {
383725,
383867,
1217794,
1217801,
},
["[DNT] Temporal Deceleration - NPC - 1"] = {
383727,
},
["[DNT] Archmage Cleary Area Trigger"] = {
383732,
},
["Sentarse un rato"] = {
383734,
383737,
383740,
384091,
},
["Artillería lista"] = {
383738,
386095,
},
["Explosión de tortuga"] = {
383742,
},
["[DNT] Temporal Deceleration - Crystal - 1"] = {
383744,
},
["Caballete de artista"] = {
383746,
384125,
384131,
384544,
385178,
},
["Invocar mensajero de la Sociedad de Artesanos"] = {
383747,
},
["Botella de vientos espiralados"] = {
383751,
},
["[DNT]Investigate Wards Kill Credit"] = {
383755,
},
["Vientos espiralados"] = {
383756,
},
["Reducción por acumulación de Vientos espiralados"] = {
383758,
},
["Tratado dracónico sobre inscripción"] = {
383759,
},
["Llamavida destapada"] = {
383761,
},
["Inmunidad amarga"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Portabaraja de la Luna Negra: Helada"] = {
383767,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["Portabaraja de la Luna Negra: Baile"] = {
383770,
},
["S.E.L.F.I.E."] = {
383771,
},
["Portabaraja de la Luna Negra: Vigía"] = {
383772,
},
["Algeth'ar Puzzle Box Trigger"] = {
383777,
},
["[DNT] Dispel Rowdy in small radius"] = {
383778,
},
["Acariciar cría de dracovulpis"] = {
383779,
},
["Acertijo de Algeth'ar"] = {
383781,
},
["[DNT] Focusing"] = {
383784,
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
["Refinar serevita |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383792,
},
["Refinar draconio |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383793,
},
["Impartir órdenes a Taivan"] = {
383794,
},
["Refinar draconio |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383795,
},
["Refinar khaz'gorita |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383796,
},
["Refinar khaz'gorita |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383797,
},
["Silbato de entrenador esmeralda"] = {
383798,
398396,
},
["¡Hora de brillar!"] = {
383799,
},
["¡Entrenador estrella!"] = {
383803,
},
["Barrera lazollama"] = {
383804,
1308636,
},
["Lazollama"] = {
383805,
},
["[DNT] Kill Credit - Crowd Healed"] = {
383806,
},
["Channel: Tinker Titan Orb Seated [DNT]"] = {
383807,
},
["[DNT] Rift Channel"] = {
383808,
},
["Create Conversation - Peppers [DNT]"] = {
383809,
},
["Caparazón de cría rubí"] = {
383812,
389843,
},
["Calor soñoliento rubí"] = {
383813,
},
["Lanzar nova de fuego"] = {
383814,
390234,
},
["Prisma onírico"] = {
383815,
},
["Surcasueños"] = {
383816,
414271,
},
["Brújula de Matagolpe"] = {
383817,
},
["¿¿El camino a la salvación??"] = {
383818,
},
["[DNT] Sentry Visuals"] = {
383822,
},
["Alienta al clan"] = {
383823,
383824,
},
["In Fishing Hole: River [DNT]"] = {
383826,
},
["Tier 1 Lootable [DNT]"] = {
383827,
386900,
387087,
387100,
},
["Tier 2 Lootable [DNT]"] = {
383828,
386899,
387088,
387099,
},
["Net Cooldown Aura [DNT]"] = {
383829,
386898,
387089,
387098,
},
["Possess Yanikkutte [DND]"] = {
383830,
},
["Transform: Yanikkutte [DND]"] = {
383831,
},
["Possess Korave [DND]"] = {
383834,
},
["Transform: Korave [DND]"] = {
383835,
},
["Reconstrucción acelerada"] = {
383836,
},
["Barrera ablativa"] = {
383840,
384020,
389726,
},
["Tratado dracónico sobre ingeniería"] = {
383844,
},
["Tiempo de reutilización de Taivan"] = {
383847,
},
["Enfurecer frenético"] = {
383848,
},
["Cuásar corrupto"] = {
383850,
383851,
383983,
},
["Desenfreno mejorado"] = {
383856,
},
["Derribo vigorizante"] = {
383857,
383859,
385472,
},
["Hipertermia"] = {
383860,
383874,
1242220,
},
["Salud inicial"] = {
383861,
},
["Invocar gota"] = {
383864,
},
["Dardo de lava"] = {
383866,
},
["Parcialmente digerido"] = {
383875,
},
["Sentencia sin restricciones"] = {
383876,
383970,
403064,
405278,
},
["Invocación de vómito"] = {
383878,
},
["Ordenar a Taivan que arree"] = {
383879,
},
["Ordenar a Taivan que enfrente"] = {
383881,
386972,
},
["Armamentos enfurecidos"] = {
383889,
388049,
},
["Potenciación del Vacío"] = {
383900,
403284,
403287,
403303,
403304,
403305,
403306,
403308,
404557,
404564,
406915,
406916,
406917,
406920,
406922,
408577,
410631,
450138,
450150,
1237083,
1238919,
1238921,
1238922,
},
["[DNT] Dragonspawn Holding Paper"] = {
383914,
},
["Aniquilador"] = {
383915,
383916,
},
["Plumira furiosa"] = {
383920,
387800,
389407,
},
["Cosmetic - Player Move To"] = {
383923,
},
["Create Nightborne Wine [DNT]"] = {
383924,
383933,
383938,
383943,
383946,
},
["Vinculación con el fuego y la llamarada"] = {
383926,
},
["Antorcha de hierro del caminante"] = {
383929,
},
["Merithra's Watch to Shady Sanctuary Taxi Down"] = {
383930,
},
["Globo de hielo serrado"] = {
383931,
388931,
433824,
},
["Forja del Guardián de la Tierra"] = {
383932,
},
["Corazón palpitante de agua"] = {
383934,
432692,
},
["Shady Sanctuary to Merithra's Watch Up"] = {
383937,
},
["Antorcha sanadora"] = {
383939,
},
["Poder derruido"] = {
383941,
},
["[DNT] Activate All Buildings"] = {
383942,
},
["[DNT] Dragonspawn Painting"] = {
383945,
383973,
},
["Quest End Scene (DNT)"] = {
383947,
},
["Lunedane to Shady Sanctuary Taxi Up"] = {
383948,
},
["Shady Sanctuary to Lunedane Taxi Down"] = {
383949,
},
["Equipamiento de juegos dracónicos"] = {
383950,
386692,
386708,
386709,
386711,
386712,
386713,
},
["Chispa reactiva"] = {
383952,
383955,
},
["Conversación privada"] = {
383961,
383962,
383963,
},
["[DNT] Conversation: Brawl"] = {
383964,
},
["Quemadura lenta"] = {
383967,
393036,
393037,
},
["Bombas de granizo"] = {
383972,
383982,
384022,
384024,
396042,
},
["Invocar tempestad incipiente"] = {
383975,
1264338,
},
["Pezuñazo"] = {
383976,
},
["Tempo arcano"] = {
383980,
383997,
},
["Relámpago calamitoso"] = {
383981,
},
["Invocar draco anciano esquivo"] = {
383987,
},
["Invocar pielfrígida anciano esquivo"] = {
383988,
},
["Aura de restricción del lanzamiento de misión"] = {
383990,
},
["Invocar proyección de Tyr"] = {
383998,
},
["[DNT] Sandy Death"] = {
383999,
384000,
},
["Oleada enana"] = {
384003,
384004,
},
["Summon Peppers [DNT]"] = {
384008,
},
["Pimientos zandali crudos"] = {
384009,
390482,
},
["Dracthyr Wings Close R ONLY Seated [DNT]"] = {
384010,
},
["Create Charred Peppers [DNT]"] = {
384011,
},
["Reabastecer peces"] = {
384012,
386887,
},
["Race Opponent Scene"] = {
384013,
},
["Oleada estática"] = {
384014,
384015,
384016,
384021,
},
["Channel: Tinker Titan Orb [DNT]"] = {
384023,
},
["Salpicadura de agua de Plumasalvaje"] = {
384025,
},
["Expulsar fragmentos"] = {
384026,
384031,
384032,
},
["Fuego del cielo"] = {
384033,
384035,
384038,
406689,
},
["Proyectil de pez"] = {
384034,
},
["Force Cast Fish Missile"] = {
384040,
},
["Estratega"] = {
384041,
},
["Supercolision-A-Trón"] = {
384044,
384061,
384735,
385021,
454749,
},
["Fragmentación de núcleo"] = {
384048,
384054,
384096,
384251,
},
["Atroz"] = {
384049,
},
["Precio del poder"] = {
384050,
},
["[DNT] Kill Credit: Get Raw Peppers"] = {
384055,
},
["Zandalari Male Hold Peppers [DNT]"] = {
384059,
},
["Pensamientos iluminados"] = {
384060,
},
["Velocidad de caza"] = {
384062,
384084,
385469,
},
["Prontitud perdurable"] = {
384063,
},
["Cuarzo aplastante"] = {
384065,
},
["Vigor concentrado"] = {
384067,
},
["Muro impenetrable"] = {
384072,
},
["Summon Pet Wind Eagle - Stablemaster"] = {
384075,
},
["[DNT] Firestorm"] = {
384078,
},
["Machaque de cristal"] = {
384079,
450037,
1251532,
},
["Desplazador de planos"] = {
384081,
454748,
},
["Lanzamiento titánico"] = {
384090,
},
["Charge Target Creature"] = {
384093,
},
["Translocation Book Cosmetic"] = {
384094,
},
["Torreta de alarma"] = {
384098,
384119,
384122,
454747,
},
["Grito de rabia"] = {
384100,
384102,
},
["Barrera arcana interrumpida"] = {
384101,
},
["[DNT] Reset Counter"] = {
384103,
},
["[DNT] Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
384105,
},
["Energía de escudos"] = {
384108,
},
["Lanzamiento aniquilador"] = {
384110,
394354,
},
["Compás del cartógrafo"] = {
384112,
},
["Tajotempestuoso"] = {
384113,
384117,
},
["Explosión de precisión"] = {
384114,
},
["Murmuro vestigial"] = {
384116,
},
["[DNT] Attack"] = {
384123,
384188,
384189,
429624,
1253695,
1253701,
1266152,
1266155,
1266156,
1266164,
1266189,
1287921,
},
["Restauración de precisión"] = {
384126,
},
["[DNT] Detect Scorchling"] = {
384127,
},
["Ráfaga tétrica"] = {
384128,
},
["Prontitud aviaria"] = {
384130,
},
["Energía abrumadora"] = {
384132,
384625,
},
["[DNT] Timeline: Primalist RP"] = {
384133,
},
["Interactuar  (Invocar magmamut entrenado)"] = {
384137,
},
["Invocar agostizos"] = {
384139,
384140,
},
["[DNT] Despawn Clones - 1"] = {
384142,
},
["Vorágine rebosante"] = {
384143,
384669,
410681,
},
["Vorágine concentrada"] = {
384146,
},
["Phase Blocker For Walk Back to Original Position [DNT]"] = {
384147,
},
["Vorágine iracunda"] = {
384149,
},
["Mentoría shikaar: Celeridad"] = {
384156,
},
["Doble ataque"] = {
384157,
384177,
},
["Mota de combustión"] = {
384158,
384161,
},
["Mentoría shikaar: Golpe crítico"] = {
384159,
},
["Voluntad del verdugo"] = {
384162,
384173,
406937,
406940,
},
["Aliento de las llanuras"] = {
384163,
},
["Create Conversation - Spawn Crabs [DNT]"] = {
384164,
},
["Favor de las llanuras"] = {
384165,
},
["Scene Transition (DNT)"] = {
384167,
},
["Mentoría shikaar: Versatilidad"] = {
384168,
},
["Mentoría shikaar: Maestría"] = {
384169,
},
["[DNT]Refti Run Away"] = {
384170,
},
["Crear objeto: Vapores"] = {
384171,
},
["Furia terránea"] = {
384172,
387864,
388292,
},
["Maestro de la llama"] = {
384174,
1217750,
},
["Holding Cooked Meat [DNT]"] = {
384175,
},
["[DNT] Channel Arcane Beam"] = {
384180,
384439,
389643,
},
["Peppers Name Override [DNT]"] = {
384181,
},
["Brisa purificadora"] = {
384182,
384281,
384282,
384285,
385440,
},
["Vientos protectores"] = {
384183,
387081,
},
["Vendaval acelerante"] = {
384184,
387080,
},
["[DNT] Channel Staff"] = {
384190,
},
["Punta de flecha de cazadora shikaar"] = {
384191,
},
["Runa vantus: Eranog"] = {
384192,
384195,
384200,
384201,
384202,
384203,
},
["Habilidad de cazadora shikaar"] = {
384193,
},
["Descarga de cenizas"] = {
384194,
384197,
1305860,
},
["Channel: Read Floating Book (Dragon) (BronzeFX) [DNT]"] = {
384196,
409191,
},
["Ping Dracthyr (DNT)"] = {
384204,
},
["Runa vantus: Terros"] = {
384205,
384206,
384207,
384208,
384209,
384210,
},
["Runa vantus: El consejo primigenio"] = {
384211,
384212,
384213,
384215,
384216,
},
["Runa vantus: Amirdrassil"] = {
384214,
425358,
},
["Runa vantus: Sennarth, el Aliento gélido"] = {
384217,
384218,
384219,
384220,
384221,
384222,
},
["Runa vantus: Dathea, Ascendida"] = {
384224,
384225,
384226,
384227,
384228,
384229,
},
["Runa vantus: Vigilante del linaje Diurna"] = {
384230,
384231,
384232,
384233,
384234,
384235,
},
["Runa vantus: Kurog Tótem Siniestro"] = {
384236,
384237,
384238,
384239,
384240,
384241,
},
["Runa vantus: Raszageth"] = {
384242,
384243,
384244,
384245,
384246,
384247,
},
["Lanzamiento de magma"] = {
384250,
384253,
},
["10.0 Sound Effect Aura 1 - Strangle - Vehicle Test"] = {
384254,
},
["Cambiar talentos"] = {
384255,
},
["Olla de magma"] = {
384256,
},
["Recoger fragmento de núcleo"] = {
384259,
},
["Botón de aplicar potenciación"] = {
384263,
},
["Circuito con descarga a tierra"] = {
384266,
395598,
395599,
395600,
},
["Pena esmeralda"] = {
384270,
},
["Teletransporte de regreso a la estatua"] = {
384274,
400326,
},
["[DNT] Cancel Emerald Grief"] = {
384275,
},
["Poder en cascada"] = {
384276,
},
["Fragmento de núcleo"] = {
384278,
},
["Polvo vigorizante"] = {
384280,
},
["[DNT] Dead - Resurrect Aura"] = {
384283,
434445,
},
["[DNT] Arcane Stack Aura"] = {
384288,
},
["Emboscada de Smorf"] = {
384290,
},
["Explosión de tormenta alfa"] = {
384291,
},
["Emboscada de Siki"] = {
384294,
},
["Golpe con punta de relámpago"] = {
384296,
},
["Arremetida zen"] = {
384299,
384301,
384387,
384429,
384504,
384570,
},
["Emboscada de vómito"] = {
384302,
384325,
386168,
},
["Mini Pet Heart [DNT]"] = {
384303,
},
["Vuelos artificiales negros"] = {
384310,
384313,
},
["Vuelos artificiales bronce"] = {
384311,
384314,
},
["[DNT] Rejuvenation"] = {
384322,
},
["Lanzar caracol"] = {
384323,
384407,
},
["Projection Activates (Cosmetic)"] = {
384324,
385785,
},
["[DNT]Water Elemental Channel Titan Temple"] = {
384326,
},
["Oleada final"] = {
384329,
384332,
384333,
},
["Muerte instantánea de Pez fuera del agua"] = {
384330,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["No NPC Damage Below Override Points% - Test (ERR)"] = {
384335,
},
["Fusibles de seguridad para artilugios"] = {
384338,
},
["OnLunkerr Handler (Harpooned Cosmetic!)"] = {
384339,
},
["Witness Rellen [DNT]"] = {
384342,
384563,
384589,
},
["Tiro a las vísceras"] = {
384343,
384353,
},
["Devastación eléctrica"] = {
385064,
385065,
387623,
388115,
391940,
},
["[DNT]Water  Elementals Throwing Things"] = {
384344,
},
["[DNT] Cauldron Vis"] = {
384345,
},
["Armas elementales"] = {
384355,
408390,
},
["Vorágine espiral"] = {
384359,
},
["[DNT] Time-Crazed"] = {
384381,
},
["¡Ahh! ¡Ratas!"] = {
384383,
},
["Error miniatura"] = {
384384,
},
["Flagelo helado"] = {
384385,
},
["Aura Required [DNT]"] = {
384386,
392824,
446633,
},
["Observar a Rellen"] = {
384389,
384564,
384588,
},
["Oleada de energía de arcoluz"] = {
384393,
},
["Sacar batería"] = {
384394,
384399,
},
["Cancel - Aura Required [DNT]"] = {
384395,
},
["[DNT] Crafting a card"] = {
384398,
},
["Ingredientes volátiles"] = {
384401,
},
["Vorágine primigenia"] = {
384405,
},
["Attack2H>CombatWound [DNT]"] = {
384408,
},
["Sparring Aura: Attack2H/1H/Wound/Dodge"] = {
384409,
},
["Eat Cooked Meat [DNT]"] = {
384410,
384432,
1217200,
},
["Acumulación estática"] = {
384411,
384437,
},
["Kill Credit: Energy Captured"] = {
384413,
},
["Capturando energía"] = {
384414,
398044,
},
["[DNT] Dismount"] = {
384417,
400324,
434864,
},
["Crear objeto: Botella energizada"] = {
384420,
},
["[UNUSED] Blaze of Glory"] = {
384431,
384433,
},
["Vino torbellino"] = {
384435,
},
["Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
384436,
},
["[DNT] Cauldron Vis - Cleansed"] = {
384440,
},
["Invocación de Thorim"] = {
384444,
1219461,
},
["Linaje de médico brujo"] = {
384447,
},
["Burning - Periodic Damage [DNT]"] = {
384453,
},
["Pararse + pescar"] = {
384458,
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
["Cerdas de arrabio"] = {
384471,
392218,
},
["Burbuja potenciadora"] = {
384475,
},
["Refuerzo de barrera"] = {
384478,
},
["Reviviendo el relato de Tapionnuq"] = {
384480,
},
["[DNT] Periodic WS Check"] = {
384482,
386917,
388030,
},
["Mayordome Selistra"] = {
384483,
},
["Cosmetic Spear Stack"] = {
384484,
384488,
},
["Zapatos de goma"] = {
384485,
},
["Revestimiento de capacitador con resorte"] = {
384489,
384491,
},
["Colisión de khanes"] = {
384497,
},
["Just JumpCharged"] = {
384500,
1263603,
},
["[DNT] Ghost Disappear"] = {
384502,
},
["[DNT] Ping Celormu 4"] = {
384505,
418285,
},
["[DNT] Ballista Checked"] = {
384506,
},
["Nube de oro"] = {
384509,
},
["Llama primigenia"] = {
384511,
384514,
384523,
397114,
},
["Hold Bucket [DNT]"] = {
384513,
},
["Quest Accept: Cover [DNT]"] = {
384517,
437058,
},
["[DNT] Backup Teleport Item"] = {
384521,
443279,
},
["Bendición de Ohn'ahra"] = {
384522,
393088,
},
["Puño titánico"] = {
384524,
},
["Dar explicaciones"] = {
384525,
384526,
384527,
},
["Bendición del vigía"] = {
384532,
384560,
},
["Mimar"] = {
384533,
397575,
},
["Alimentar a Kilpi"] = {
384538,
},
["Trompeta de Taivan"] = {
384539,
},
["Cargar poni flotador"] = {
384540,
},
["Invocar a Kilpi"] = {
384541,
},
["[DNT] Become Teera"] = {
384542,
},
["Pelaje acogedor"] = {
384543,
},
["Repulsión de cabezazo de cabra"] = {
384545,
},
["Force Cast Goat Headbutt"] = {
384546,
},
["Conseguir mariscos para Kilpi"] = {
384549,
},
["[DNT] Maintain Summon Teera Vehicle"] = {
384551,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["Crear selección de atributos de Dracoequitación"] = {
384557,
},
["[DND] Banner Planted Credit"] = {
384559,
},
["[DNT] Forge Inspection"] = {
384562,
},
["Versatilidad de destrozadracos"] = {
384565,
},
["[DNT]Sit Ground and Cheer"] = {
384567,
},
["Rugido territorial"] = {
384571,
},
["[DNT]Cancel Bottle Drinking Aura"] = {
384572,
},
["Channel: Look Through Spyglass (Undead Female) [DNT]"] = {
384573,
},
["Invocar monstruo marino"] = {
384574,
},
["Periodic Damage - Generic [DNT]"] = {
384576,
},
["[DNT] Near the Dim Forge"] = {
384578,
},
["Ráfagas letales"] = {
384580,
384584,
384650,
384654,
},
["Dummy ping [DNT]"] = {
384582,
384593,
386358,
401259,
},
["Greet Kilpi [DND]"] = {
384586,
},
["Martillo djaradin"] = {
384587,
},
["[DND] Summon Planted Banner"] = {
384592,
},
["Sangre de guardia de khanes"] = {
384594,
384598,
384605,
},
["Bomba antimagia"] = {
384595,
384596,
384601,
},
["Ready [DNT]"] = {
384600,
},
["[DNT]Earth Elemental Channel Titan Temple"] = {
384602,
},
["Channel: Carry Explorers Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
384603,
},
["Llevar caracol"] = {
384606,
},
["Tier 1 Rank Testing (DNT)"] = {
384609,
},
["Conversation: Wrathion Getting Ready [DNT]"] = {
384610,
},
["Sabiduría prodigiosa"] = {
384612,
},
["Estatua de dragón ornamentada"] = {
384614,
384618,
},
["Tiempo por la culata"] = {
384617,
},
["Channel: Water Spout and Earth Spikes [DNT]"] = {
384619,
},
["Ataque de cuac"] = {
384621,
},
["Borrasca de relámpagos"] = {
384622,
384626,
384634,
384642,
384647,
},
["Pisotón de forja"] = {
384623,
},
["Acariciando al vástago"] = {
384627,
},
["Comando alfa"] = {
384629,
},
["Llamada de la ama"] = {
384633,
384638,
387788,
387802,
387803,
1224810,
},
["Consumir cápsulas"] = {
384636,
},
["Zona de velocidad de Pezuñas arrolladoras"] = {
384639,
},
["Moribundo"] = {
384640,
},
["Ascuas abrasadoras de Kyrakka"] = {
384649,
},
["Sobrenatural"] = {
384658,
},
["Niebla de descomposición"] = {
384659,
},
["Fuerza incapacitante"] = {
384660,
384677,
},
["Escama resistente de Granyth"] = {
384661,
433000,
434064,
434270,
},
["Rabia: Frenesí"] = {
384668,
},
["[DNT] Cosmetic - Sleep Zzz"] = {
384670,
1236801,
1236823,
},
["Rabia: Acechador de la selva"] = {
384671,
},
["Propagación de putrefacción"] = {
384672,
384673,
},
["Belongings Acquired [DNT]"] = {
384676,
},
["Totem Acquired [DNT]"] = {
384681,
},
["Depósito de draconio"] = {
384688,
},
["Depósito de draconio fundido"] = {
384690,
},
["Depósito de serevita"] = {
384692,
},
["Depósito de draconio abundante"] = {
384693,
},
["Especialización en herrería aprendida"] = {
384695,
},
["Rugido cristalino"] = {
384696,
384697,
384699,
},
["Especialización en alquimia aprendida"] = {
384700,
},
["Especialización en encantamiento aprendida"] = {
384701,
},
["Especialización en ingeniería aprendida"] = {
384702,
},
["Especialización en herboristería aprendida"] = {
384703,
},
["Especialización en joyería aprendida"] = {
384705,
},
["Especialización en desuello aprendida"] = {
384708,
},
["Especialización en sastrería aprendida"] = {
384709,
},
["Escudo contra hechizos ilusorios"] = {
384710,
},
["Pergamino de hechizos ilusorios: Proyectil de magma"] = {
384711,
},
["[DNT] Check Summon Artisan's Courier"] = {
384712,
},
["[DNT] Summon Lava Snail"] = {
384714,
440027,
},
["Cubierto de plumas"] = {
384715,
384920,
386950,
399338,
399340,
399341,
},
["[DNT] Summon Magma Pot"] = {
384718,
},
["[DNT] Summon Hammer"] = {
384719,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
},
["Hambre frenética"] = {
384724,
384725,
384764,
388473,
388474,
388954,
455281,
458920,
467137,
},
["Storm Add Summon"] = {
384727,
384729,
},
["Uncommon, Rename Me"] = {
384731,
},
["Common, Rename Me"] = {
384732,
},
["Epic, Rename Me"] = {
384733,
},
["Smoky poof - Self [DNT]"] = {
384734,
},
["[DNT] Ping Boss"] = {
384737,
412759,
},
["Planeador"] = {
384739,
387566,
401643,
},
["Viento tempestuoso"] = {
384744,
},
["[DNT] Blacksmith Spec Point Mentor"] = {
384746,
},
["[DNT] Enchanting Spec Point Mentor"] = {
384747,
},
["[DNT] Engineering Spec Point Mentor"] = {
384748,
},
["[DNT] Herbalism Spec Point Mentor"] = {
384749,
},
["[DNT] Inscription Spec Point Mentor"] = {
384750,
},
["[DNT] Jewelcrafting Spec Point Mentor"] = {
384751,
},
["[DNT] Leatherworking Spec Point Mentor"] = {
384753,
},
["[DNT] Mining Spec Point Mentor"] = {
384754,
},
["[DNT] Skinning Spec Point Mentor"] = {
384755,
},
["[DNT] Tailoring Spec Point Mentor"] = {
384756,
},
["Invocar clamatruenos"] = {
384757,
},
["[DNT] Mirror Image"] = {
384762,
427424,
1217313,
},
["Reflejado"] = {
384763,
384807,
},
["Cuac"] = {
384766,
384767,
},
["Cargar juguete descartado"] = {
384769,
},
["Soltar juguete descartado"] = {
384770,
},
["Wild Arcana Summon (DNT)"] = {
384771,
384772,
},
["On Death - Proc Wild Magic"] = {
384774,
},
["Investigación de calderos"] = {
384785,
384786,
384788,
},
["Recolectando naipes de la Luna Negra"] = {
384787,
},
["Fragmentos filosos"] = {
384790,
385638,
388998,
},
["Death - instant - self [DNT]"] = {
384793,
},
["Gusano de seda de sorpresa"] = {
384794,
},
["[DND] Summon Enchanted Debris"] = {
384795,
},
["Evasión de cazador"] = {
384799,
},
["Reparando tambor"] = {
384800,
384814,
},
["Llave resonante"] = {
384802,
},
["[DNT] Ping Soldier to Attack"] = {
384805,
},
["Empujar tesoro de alquimia"] = {
384806,
},
["Viento guardián"] = {
384808,
385753,
},
["Sello de caridad"] = {
384810,
384815,
},
["[DNT] Humming Crystal 01"] = {
384811,
},
["[DNT] Humming Crystal 02"] = {
384812,
},
["[DNT] Humming Crystal 03"] = {
384813,
},
["Jugar con la comida"] = {
384816,
},
["Convertirse en juguete"] = {
384817,
},
["Mente perspicaz"] = {
384818,
},
["Slime Chest [DNT]"] = {
384819,
},
["Darkmoon Card Credit"] = {
384822,
},
["Compasión de jinete celestial"] = {
384824,
388376,
},
["Arrojar hierba para gatos"] = {
384825,
},
["[DND] Summon Faintly Enchanted Remains"] = {
384826,
},
["Invocar hienas"] = {
384827,
384929,
385435,
394536,
394540,
},
["[DND] Crystal Visual"] = {
384833,
},
["Cosmetic Flavor[DNT]"] = {
384835,
1234759,
},
["[DNT] Aura - Rocket Base"] = {
384836,
},
["Invocar cachorro agrandado"] = {
384843,
},
["Spawn Chest [DNT]"] = {
384844,
384846,
390291,
397073,
397074,
401404,
},
["[DNT]Slimed Cub Effect"] = {
384845,
},
["Cartera del Relicario sin fondo"] = {
384849,
},
["¡Bofetada con pez!"] = {
384853,
384854,
},
["Desempolvar"] = {
384855,
},
["[DND] Enchanted"] = {
384856,
},
["[DNT] Curious Glyph. Remove Item and Cancel Aura (MJS)"] = {
384857,
},
["Tromba de orbes"] = {
384858,
384859,
384860,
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
["Tótem forzatormenta"] = {
384881,
384888,
386427,
},
["Relámpagos forzatormenta"] = {
384882,
384883,
},
["Overcharged Tesla Coil Active [DND]"] = {
384884,
},
["Cortando cable de alimentación"] = {
384885,
384886,
384887,
},
["Colocar tótem"] = {
384889,
400932,
408697,
},
["Pagaré"] = {
384890,
},
["Cables de arranque convincentemente realistas"] = {
384893,
384895,
384902,
384903,
447366,
},
["Disparo al galope"] = {
384896,
384898,
384900,
},
["Sello de piedad"] = {
384897,
384906,
},
["Salva de rayo de huesos"] = {
384899,
},
["Create Book [DNT]"] = {
384912,
404486,
},
["Nesingwary Conversation Trigger [DNT]"] = {
384915,
},
["Asfixia I"] = {
384923,
},
["Asfixia II"] = {
384925,
},
["Fyrakk encarcelado"] = {
384928,
},
["[DND] Banner Target"] = {
384932,
},
["Cancelar Asfixia I"] = {
384934,
},
["Contrarrestado"] = {
384938,
391956,
},
["Cancelar Asfixia II"] = {
384939,
},
["Fortuna floreciente"] = {
384948,
},
["Fortuna serena"] = {
384949,
},
["Slime Spawn Aura (Dummy)"] = {
384950,
},
["Slime Spawn Aura Remove Stack (Dummy)"] = {
384951,
},
["Dragon Taxi to Throne"] = {
384954,
392402,
},
["[DNT] Crates Visual"] = {
384956,
},
["Semilla miasmática"] = {
384957,
384962,
395247,
395249,
},
["[DNT] Attach Rope to Hornswog"] = {
384959,
},
["Vorquin guardián"] = {
384963,
},
["Ataque demoledor"] = {
384967,
},
["Repulsión de Ataque demoledor"] = {
384968,
},
["Palabras atronadoras"] = {
384969,
},
["Carne perfumada"] = {
384970,
},
["[DNT] Trigger Ruriq to Despawn"] = {
384983,
},
["Conversation Cleanup [DNT]"] = {
384985,
},
["Portar estandarte"] = {
384988,
388150,
388179,
388191,
},
["Invocar dragón bronce"] = {
384990,
},
["Mirada desgarradora"] = {
384993,
},
["Buena sopa"] = {
384998,
},
["Infundido con escarcha"] = {
385001,
},
["Voluntad puesta a prueba"] = {
385002,
},
["Infundido con tierra"] = {
385004,
},
["Sanación acelerada"] = {
385015,
},
["Near Garden Water [DNT]"] = {
385018,
},
["Mordedura hedionda"] = {
385023,
385024,
},
["Velocidad mecánica"] = {
385030,
},
["Disparo de viento"] = {
385031,
},
["Reiniciar tiempos de reutilización"] = {
385034,
},
["Potenciación azur"] = {
385035,
406534,
},
["Aura Barrier (DNT)"] = {
385040,
},
["Infundido con descomposición"] = {
385048,
},
["Infusión de energías titánicas"] = {
385049,
},
["Cosmetic [DNT]"] = {
385050,
418267,
472254,
472256,
1215839,
1239429,
},
["Permanent Feign Death (Cosmetic Only, Sleep Anim) [DNT]"] = {
385057,
},
["Furia de Odyn con mano izquierda"] = {
385061,
},
["Ambición ardiente"] = {
385063,
},
["Carga de salto de escarcha a tierra"] = {
385066,
},
["Carga de salto de tierra a escarcha"] = {
385067,
},
["Atendiendo a los vástagos"] = {
385070,
},
["Lección de campo"] = {
385071,
},
["Invocar emulador ambiental"] = {
385085,
},
["Mantener Día pacífico"] = {
385087,
},
["Forjado en la batalla"] = {
385088,
},
["Modo de fotografía arcana"] = {
385089,
},
["Día pacífico"] = {
385091,
452656,
},
["Summon Tuskarr Totem - Sound Only"] = {
385094,
397396,
},
["S.E.L.F.I.E. arcana"] = {
385095,
},
["Orbe de ráfaga de viento"] = {
385096,
},
["Onda de choque atronadora"] = {
385099,
},
["[DNT] Lava Beam"] = {
385101,
396755,
},
["Patear máquina"] = {
385105,
},
["Semilla drenadora"] = {
385108,
},
["Espira temblorosa"] = {
385109,
385124,
385158,
395242,
},
["Eagle Carrying Duckling [DNT]"] = {
385110,
},
["Mantener Tormenta Vil"] = {
385112,
},
["Invocar a Toluiqi"] = {
385113,
385114,
},
["Vorquin majestuoso blindado"] = {
385115,
},
["Sorpresa de seda"] = {
385116,
},
["[DNT] Ping Image"] = {
385117,
},
["[DNT] Proc Combat Ping Image"] = {
385118,
},
["Aire arcano"] = {
385121,
},
["Ciclón apacible"] = {
385123,
},
["Mantener Ciclón apacible"] = {
385128,
},
["Vorquin zancaley blindado"] = {
385131,
},
["Arcane Air Area Trigger (DNT)"] = {
385132,
},
["Vorquin veloz blindado"] = {
385134,
},
["Mantener Corona de Hielo"] = {
385136,
},
["Aliento de esquisto"] = {
385137,
},
["Telar de entramado dracónico antiguo"] = {
385139,
385150,
},
["Espiras temblorosas"] = {
385147,
},
["Cielos ardientes"] = {
385151,
427417,
427419,
427420,
427421,
},
["Mantener Cielos ardientes"] = {
385152,
},
["Vórtice chisporroteante"] = {
385153,
385159,
385267,
},
["Mantener Vacío Abisal"] = {
385162,
},
["Seal of the Crusader [NYI]"] = {
385165,
},
["Escarcha eterna"] = {
385167,
},
["[DNT] Summon Warden"] = {
385175,
},
["Ancient Dragonweave Loom Credit"] = {
385180,
},
["Croar abrumador"] = {
385181,
385187,
},
["La Bóveda de las Encarnaciones"] = {
385182,
},
["Sujeta un juego de té"] = {
385184,
1232522,
},
["Orden de disparo"] = {
385191,
},
["Escamas de piedras"] = {
385192,
},
["Nova de podredumbre marchitante"] = {
385194,
},
["Repulsión de bola de nieve"] = {
385195,
},
["Sin implementar"] = {
385196,
},
["Lista de materiales del cohete bumthyr"] = {
385201,
},
["Susurro de las profundidades"] = {
385210,
385220,
385221,
385301,
385673,
456595,
458863,
},
["Susurro del destino"] = {
385213,
385219,
385222,
385358,
385664,
},
["Susurro de caos"] = {
385214,
385218,
385223,
385663,
},
["Susurro de ira"] = {
385216,
385217,
385658,
},
["[DNT] Trigger Lava Beam"] = {
385224,
385287,
385288,
},
["Toque de ira"] = {
385225,
385370,
},
["Lava Spray [DNT]"] = {
385226,
},
["[DNT] Rising Tempest Spawn"] = {
385227,
},
["[DNT] Kill Credit: Brawl Complete"] = {
385230,
},
["[DNT] Kill Credit (Flowery 2)"] = {
385231,
},
["On Death Effect (Cosmetic)"] = {
385232,
},
["[DNT] Always Sheathed"] = {
385235,
},
["[DNT] Respawn Geode"] = {
385236,
},
["Viento impetuoso: Inicio"] = {
385237,
},
["Taxinodo: Ciudadela Obsidiana"] = {
385238,
},
["placeholder"] = {
385240,
},
["[DNT] Summon Wraith"] = {
385241,
},
["[DNT] Teleport FROM Seat of the Aspects"] = {
385242,
},
["Sujetando tablilla"] = {
385244,
406947,
},
["Fijación de Vórtice chisporroteante"] = {
385245,
},
["[DNT] Despawn Geode"] = {
385259,
},
["Ohuna avizora concedida"] = {
385260,
},
["Ohuna alaocaso"] = {
385262,
},
["Ataque de arremetida"] = {
385263,
385264,
},
["Prole zenet"] = {
385266,
},
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["Aturdir: Crescendo de aire"] = {
385269,
},
["Temblor fracturante"] = {
385270,
385280,
385284,
385355,
386680,
},
["[DNT] Respawn Counter"] = {
385271,
},
["[DNT] Kill Credit (Flowery)"] = {
385272,
},
["Código de los estrados"] = {
385274,
},
["Sostener pelota"] = {
385275,
},
["Arrojar poni flotador"] = {
385282,
465173,
},
["Lleva un barril explosivo"] = {
385289,
},
["Trineo de nieve mágico"] = {
385297,
385298,
},
["Item Purchase Credit [DNT]"] = {
385299,
},
["Trampa dentada"] = {
385302,
385303,
1292848,
1292901,
1292903,
1293374,
1293406,
},
["Refabricar equipamiento"] = {
385304,
389190,
389191,
389192,
389193,
389194,
389195,
389196,
425136,
425137,
425138,
425139,
425140,
425142,
425143,
434019,
471040,
471041,
471042,
471043,
471044,
471045,
471046,
471047,
},
["Create Fabric Scrap Conversation 2 [DNT]"] = {
385306,
},
["Create Fabric Scrap Conversation 3 [DNT]"] = {
385307,
},
["Aluvión violento"] = {
385329,
},
["Detonating Crystal Near Death Cosmetic"] = {
385332,
},
["Montar tienda de la Expedición Dragontina"] = {
385333,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["Sigilo arcano"] = {
385335,
},
["Lugar para el postre"] = {
385336,
},
["Conjurar postre"] = {
385337,
},
["Miedo arcano"] = {
385341,
},
["Pisotón arcano"] = {
385344,
},
["[DNT] Hearthstone Bind Reporting"] = {
385345,
},
["Dardo sanador"] = {
385350,
385375,
},
["Arrastre arcano"] = {
385351,
385353,
},
["Crystal Titan Ping"] = {
385357,
},
["Enfermedad pútrida"] = {
385361,
},
["Descender a la fuente"] = {
385362,
},
["Make Gem [DNT]"] = {
385364,
385381,
},
["Portal de lanzaportales"] = {
385365,
385366,
385367,
},
["Anulación de bendición"] = {
385369,
},
["Apariencia arcana"] = {
385371,
385372,
405367,
405368,
},
["Invisibilidad arcana"] = {
385373,
},
["[DNT] Disappear"] = {
385374,
},
["Sendrax Smash [DNT]"] = {
385376,
},
["Projection Visual (Cosmetic)"] = {
385378,
},
["Estasis arcana"] = {
385379,
388852,
393315,
393321,
393441,
393442,
393446,
393448,
403586,
460162,
1244365,
1251164,
},
["Knockback Small [DNT]"] = {
385385,
},
["Coletazo en punta"] = {
385386,
385905,
},
["Invocar a la exploradora Tomul"] = {
385388,
},
["Golpe a las piernas"] = {
385390,
},
["Deslices temporales"] = {
385397,
},
["[DNT] Chance to Hiccup"] = {
385398,
},
["Destrucción desatada"] = {
385399,
388804,
},
["Invocar guardia de khanes 1"] = {
385400,
},
["Correctores vitales de Arcoluz"] = {
385403,
385404,
393795,
},
["Geoinercia"] = {
385407,
},
["¡Auch, auch, auch!"] = {
385409,
},
["Imagen persistente"] = {
385414,
391309,
400745,
431875,
},
["Aspiración de divinidad"] = {
385416,
385417,
},
["[DNT] Alter Time Poof Visual"] = {
385418,
},
["Construir orbe de defensa"] = {
385419,
},
["Frenesí del destructor"] = {
385420,
385699,
},
["Sello de prontitud"] = {
385425,
},
["[DNT] Defense Orb Creation"] = {
385428,
},
["Salud arcana"] = {
385429,
},
["Ataque de gólem arcano"] = {
385431,
},
["Efluvio tóxico"] = {
385442,
385451,
},
["Suerte arcana"] = {
385444,
},
["¡Tu profesión es herrería!"] = {
385448,
385454,
},
["Sello de poderío"] = {
385450,
},
["¡Tu profesión es alquimia!"] = {
385452,
385453,
},
["¡Tu profesión es encantamiento!"] = {
385455,
385458,
},
["Mapa explosivo"] = {
385456,
385651,
385697,
385698,
},
["Sword Rested on Shoulder [DNT]"] = {
385457,
},
["¡Tu profesión es ingeniería!"] = {
385459,
385592,
},
["¡Tu profesión es herboristería!"] = {
385460,
385599,
},
["Storm Punch [DNT]"] = {
385461,
},
["¡Tu profesión es inscripción!"] = {
385465,
385596,
},
["Ping Warpcaster Delandra"] = {
385466,
},
["Invocar vermis de maná"] = {
385467,
},
["Entrando al saltarín"] = {
385468,
},
["[DNT] Maintain Summons - Murloc Hopper"] = {
385470,
},
["Invocar a la lanzaportales Delandra"] = {
385471,
},
["Deleite de locura"] = {
385473,
},
["Quest Cleanup"] = {
385474,
386068,
396705,
431759,
},
["Entrando en razón..."] = {
385477,
},
["Shady Sanctuary to Lunedane Taxi Down [PERSONAL]"] = {
385480,
},
["Descansar sobre arma"] = {
385485,
},
["[DNT] Summon - Murloc Hopper"] = {
385487,
},
["[DNT] Quest Complete: Send Event"] = {
385488,
},
["La tempestad iracunda"] = {
385490,
386916,
},
["Arrojar pastel de cría de dragón conjurado"] = {
385491,
},
["Ayuda cobalto"] = {
385494,
},
["Invocar bombardero tempestuoso"] = {
385495,
},
["Tyr's Shield (Area Trigger)"] = {
385496,
},
["Drink Potion [DNT]"] = {
385497,
1251318,
1252032,
1304122,
},
["Tyr's Shield (Visual)"] = {
385498,
},
["[DNT] Position Script"] = {
385499,
},
["Crear mapa: Llanuras de Ohn'ahra"] = {
385500,
},
["[DNT] Timeline: Balakar Mystic"] = {
385502,
},
["Despertar peñasco"] = {
385506,
385516,
386059,
},
["Aliento de Neltharion"] = {
385519,
385520,
},
["[DNT] Maruuk War Stomp AI Aura"] = {
385521,
},
["Dracthyr Reaction Ping Orgrimmar [DNT]"] = {
385522,
},
["Dracthyr Reaction Aura Orgrimmar [DNT]"] = {
385523,
},
["Miasma constrictor"] = {
385527,
},
["Fishing (Nat Pagle Pole + Murloc  Bobber) [DNT]"] = {
385529,
},
["Cristales detonantes"] = {
385530,
},
["Pezuñas arrolladoras"] = {
385533,
392908,
},
["Ayuda de Celormu"] = {
385534,
385535,
},
["Tromba ígnea"] = {
385536,
385567,
385568,
448947,
448950,
448957,
448963,
1305865,
1310625,
},
["Sanando"] = {
385542,
387639,
391421,
},
["Tapionnuq Cuddles Kilpi [DND]"] = {
385550,
},
["Channel: Lava Ball (With Pool) (VISUAL HIGHER UP) [DNT]"] = {
385552,
},
["[DNT] Centaur Spirits Ultimate AI Aura"] = {
385554,
},
["Oso arrollador"] = {
385556,
385557,
385877,
385878,
},
["Golpes de fuerza del viento"] = {
385559,
385560,
},
["Relámpago concentrado"] = {
385561,
385563,
385564,
},
["[DNT] Cancel Centaur Ultimate AI Aura"] = {
385562,
},
["Cerca de Raszageth"] = {
385565,
},
["[DNT] Teera Repelling Wind AI Aura"] = {
385566,
},
["Prisiones titánicas"] = {
385570,
},
["Abrumar mejorado"] = {
385571,
},
["Golpe Mortal mejorado"] = {
385573,
},
["Ala tempestuosa"] = {
385574,
388659,
388665,
388876,
471564,
471565,
},
["Orbe ancestral"] = {
385578,
385579,
385781,
},
["Pergamino de hechizos ilusorios: Viento espeluznante"] = {
385584,
},
["Pergamino de hechizos ilusorios: Ráfaga arcana"] = {
385585,
},
["¡Tu profesión es joyería!"] = {
385586,
385593,
},
["¡Tu profesión es peletería!"] = {
385587,
385594,
},
["¡Tu profesión es minería!"] = {
385588,
385595,
},
["¡Tu profesión es desuello!"] = {
385589,
385597,
},
["¡Tu profesión es sastrería!"] = {
385590,
385598,
},
["Disparar bengala de señalización"] = {
385602,
},
["Aprendiz profesional"] = {
385614,
},
["Pergamino de hechizo ilusorio: Brisa torbellino"] = {
385615,
},
["20% de salud"] = {
385617,
419973,
},
["Invocar primalistas"] = {
385618,
385630,
},
["Invocar luchador primalista"] = {
385619,
},
["Invocar taumaturgo primalista"] = {
385620,
},
["[DNT] A Gift for Miguel - Clean Up"] = {
385622,
385623,
},
["Eat a Marmoset [DNT]"] = {
385624,
},
["Perdición de reyes"] = {
385627,
394095,
},
["Auras del resuelto"] = {
385633,
},
["PvP Flare Gun (DNT)"] = {
385637,
385642,
385647,
385653,
},
["Auras de venganza veloz"] = {
385639,
},
["Enemy Projection Visual (Cosmetic)"] = {
385640,
},
["[DNT/Unused] Present Jar"] = {
385654,
},
["Threat Ping"] = {
385661,
},
["Gracia de Ohn'ahra"] = {
385665,
},
["Cerveza rejuvenecedora"] = {
385693,
},
["[DNT/Unused] Present Dagger"] = {
385694,
},
["Forestal"] = {
385695,
},
["Estado de flujo"] = {
385696,
390148,
1249540,
1331597,
},
["Crumbling Elemental [DNT]"] = {
385702,
412170,
},
["[DNT/Unused] Present Watering Can"] = {
385705,
},
["Crear mapa: Thaldraszus"] = {
385708,
386308,
386311,
},
["Concentración extrema"] = {
385709,
},
["Eco de tormenta"] = {
385714,
},
["[DNT] Ping - Deathwing Dead"] = {
385715,
},
["Knockback Area Trigger Aura"] = {
385717,
},
["Merodeador despiadado"] = {
385718,
470068,
470070,
},
["Bolsillos explotados"] = {
385720,
},
["Conjurar tentempié"] = {
385721,
},
["Tormenta silenciosa"] = {
385722,
385727,
},
["Force Cast Elemental Boss Kill"] = {
385729,
},
["Invocar bocadillo"] = {
385730,
},
["Elemental Boss Kill Aura"] = {
385731,
},
["¡Zuuum!"] = {
385732,
1257917,
},
["Kill Random Target"] = {
385733,
},
["Descarga de vapor"] = {
385734,
391948,
},
["Garracielo temperamental"] = {
385738,
},
["Muerte coordinada"] = {
385739,
389879,
},
["Impacto ovino"] = {
385740,
},
["[DNT] Flight Over - Murloc Hopper"] = {
385741,
},
["Hambrieeento"] = {
385743,
1253981,
},
["[DNT] Cancel Summons - Murloc Hopper"] = {
385746,
},
["Always Malfunction (DNT)"] = {
385749,
},
["[DNT] Teleport Check - Murloc Hopper"] = {
385750,
},
["[DNT] Cancel Everything - Murloc Hopper"] = {
385751,
},
["Arrojar dulce de jabalí conjurado"] = {
385760,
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
["Furious Dragon Ping Djaradin"] = {
385780,
},
["Voltear mesa"] = {
385782,
385790,
386206,
386214,
},
["Pelaje enmarañado"] = {
385786,
385787,
},
["[DNT] Permanent Feign Death"] = {
385788,
},
["Panecillo conjurado"] = {
385789,
},
["Scalecracker Bonus Objective [DNT]"] = {
385791,
},
["Invocar emisor de precipitaciones centralizadas"] = {
385792,
},
["Channel: FlySitGround [DNT]"] = {
385801,
},
["Arco de caza"] = {
385804,
391194,
391213,
391214,
391216,
391994,
},
["Torbellino violento"] = {
385805,
388046,
},
["Teletransporte a Valdrakken"] = {
385808,
408574,
408746,
},
["Invocar S.A.L.V.A.D.O.R."] = {
385809,
385968,
385969,
},
["Furia temible"] = {
385810,
},
["Latigazo aéreo"] = {
385812,
},
["Enfermo y agonizante"] = {
385815,
},
["Pergamino de hechizos ilusorios: Talismán de amor"] = {
385822,
},
["Pergamino de hechizos ilusorios: Orbe de las sombras"] = {
385823,
},
["Ráfaga de descomposición"] = {
385828,
423687,
423692,
423694,
},
["Anular indicador de energía"] = {
385829,
},
["Send Event: Summon Mana Wyrm"] = {
385837,
},
["Captain Exposition Flavor [DNT]"] = {
385839,
},
["Valentía arcana"] = {
385841,
},
["Ecualizador arcano"] = {
385844,
385845,
385846,
385847,
397091,
},
["Liberar pez"] = {
385852,
392828,
},
["Soltar pez desde las alturas"] = {
385853,
},
["Extra Button [DNT]"] = {
385854,
},
["[DNT] Professions Onboarding Skip"] = {
385855,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Descargas de pescado"] = {
385859,
385861,
386167,
386339,
386557,
},
["Explosión tóxica de pez globo"] = {
385862,
},
["Forjatormentas alertado"] = {
385863,
385866,
385873,
},
["Explosión de pez globo arcana"] = {
385865,
},
["Burbuja de tinieblas"] = {
385867,
},
["Arremetida de los azmúrlocs"] = {
385869,
385870,
},
["[DNT] Azmurloc Charge Called"] = {
385872,
},
["[DNT] Summon Azmurloc - 3a"] = {
385874,
},
["[DNT] Summon Azmurloc - 3b"] = {
385875,
},
["[DNT] Summon Azmurloc - 3c"] = {
385876,
},
["Espira fracturada"] = {
385879,
},
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["Enseñanzas de la Cosecha Oscura"] = {
385881,
},
["Soy un arbusto"] = {
385882,
},
["Mantenimiento"] = {
385883,
392331,
1227334,
1227335,
},
["Garfa de alteración temporal"] = {
385884,
},
["Duro como la piedra"] = {
385888,
385890,
},
["Iniciado agitado"] = {
385894,
385895,
385896,
},
["Devastación terránea"] = {
385898,
385913,
},
["Kill Credit: Injured Whelp Interact"] = {
385900,
},
["[DNT] Summon Companions"] = {
385901,
},
["Corazón fracturado de Umbrelskul"] = {
385902,
432699,
},
["Enfermedad cristalina"] = {
385903,
433522,
433768,
433786,
},
["[DNT] Ready2HL Arms only"] = {
385904,
},
["Destrozar cristales"] = {
385906,
},
["Savia de árbol"] = {
385908,
385932,
},
["Tormenta pluvial"] = {
385909,
434285,
434288,
434289,
},
["Mantener tormenta pluvial"] = {
385910,
},
["Mantener tormenta de nieve"] = {
385915,
},
["Pisotón tectónico"] = {
385916,
397219,
1228308,
},
["Yo y mi otro yo"] = {
385917,
},
["Grow and Image (DNT)"] = {
385918,
},
["Estrella danzante"] = {
385919,
385921,
},
["Goliat alertado"] = {
385920,
385922,
385927,
},
["[DNT] Murloc Pilot Attire"] = {
385924,
},
["Mantener tormenta de arena"] = {
385926,
},
["Precipitación de ceniza"] = {
385928,
},
["Mantener precipitación de ceniza"] = {
385929,
},
["Explosión devastadora"] = {
385930,
416819,
},
["Fishing (Chief Telemancer Oculeth + Portal) [DNT]"] = {
385933,
},
["[DNT] RP Chat Bubble"] = {
385934,
424930,
424932,
424933,
424934,
424935,
435271,
436403,
441339,
443296,
443849,
445182,
446157,
450122,
463787,
469216,
469217,
469218,
469219,
1223636,
1226496,
1226902,
1226992,
1227101,
1227169,
1231780,
1231985,
1232092,
1232455,
1232602,
1232656,
1232658,
1232977,
1233294,
1233648,
1233696,
1233816,
1238955,
1239291,
1243688,
1243730,
1243750,
1247302,
1249978,
1250017,
1250018,
1250030,
1250245,
1260895,
1260920,
1260924,
1260925,
1277478,
1277481,
1278075,
1278077,
1278080,
1278801,
1278988,
1279620,
1289318,
1295012,
},
["[DNT] Injured Kneeling"] = {
385935,
},
["[DNT] Apply Aura"] = {
385936,
388208,
433980,
439485,
440453,
},
["Waygate Travel"] = {
385938,
386435,
},
["Escolta de Patito Suertudo"] = {
385941,
},
["Projectile Propulsion Pinion Windup (DNT)"] = {
385943,
},
["Spawn Chest Missile [DNT]"] = {
385944,
},
["Martillo de pimienta"] = {
385945,
},
["Mrltrgglgl flmrgle"] = {
385947,
385950,
},
["Barrera disipadora"] = {
385955,
},
["Expulsión arcana"] = {
385958,
1214081,
1223859,
1227631,
1242071,
1242088,
1249133,
1283395,
},
["Portal a entrada de la Bóveda Azur"] = {
385961,
},
["Cosmetic - SitGround and WAGuard03 Breakable"] = {
385962,
},
["Cosmetic - Kneel and Channel - Green"] = {
385964,
},
["[DND] Telemantic Fishing"] = {
385967,
},
["Infusión: Escarcha"] = {
385972,
},
["Infección ley"] = {
385975,
},
["Vórtice atronador"] = {
385978,
385980,
385986,
},
["Maldición de envejecimiento"] = {
385979,
386078,
1290985,
},
["Infusión: Tierra"] = {
385982,
},
["Infusión: Descomposición"] = {
385984,
},
["Infusión: Titán"] = {
385985,
},
["Rebosamiento arcano"] = {
385987,
386177,
390321,
390324,
390486,
390489,
390499,
390501,
390505,
390509,
390525,
390527,
390564,
390566,
405266,
405268,
},
["Transición de fase"] = {
385989,
441425,
1235601,
},
["[DNT]Strunraan's Tempest"] = {
385991,
387742,
},
["Beneficio de velocidad de Pezuñas arrolladoras"] = {
385992,
},
["Ocular revelador"] = {
385993,
},
["Ojo de dragón revelador"] = {
385994,
385996,
},
["Resonancia inexorable"] = {
386000,
386001,
386087,
433772,
},
["Contrarresonancia"] = {
386002,
},
["Defensa inexorable"] = {
386003,
433770,
},
["Invocar guardia de khanes 2"] = {
386004,
},
["Invocar guardia de khanes 3"] = {
386005,
},
["Trigger Self and Summons + Phase Shift"] = {
386006,
},
["Tabla de surf górloc"] = {
386010,
386048,
},
["Especialización en escudos"] = {
386011,
},
["Invocar borrasca"] = {
386015,
},
["Dispersión violenta"] = {
386018,
386019,
386021,
},
["Borrasca inestable"] = {
386022,
},
["Defensas resistentes"] = {
386027,
},
["Preparación para el impacto"] = {
386029,
386030,
},
["Disfraz de tiburón"] = {
386032,
},
["¡¡Tiburón!!"] = {
386036,
},
["Cancel Quest Auras [DNT]"] = {
386038,
},
["Peces"] = {
386043,
},
["Kill Credit: Otter [DNT]"] = {
386044,
},
["Cólera y furia"] = {
386045,
392936,
392937,
},
["Phase Disqualifier"] = {
386047,
},
["Infusión en masa"] = {
386050,
},
["Combat Phase 2 Aura"] = {
386052,
},
["El obsequio de la hija"] = {
386054,
},
["[DNT] Summon Bronze Crystal Chunks - 4b"] = {
386055,
},
["S.A.V.I.O.R. Sass (DNT)"] = {
386062,
},
["Rugido atemorizador"] = {
386063,
},
["[DNT] Maruuk Frightful Roar AI Aura"] = {
386064,
},
["Aura Kill [DNT]"] = {
386065,
},
["Quitando púa"] = {
386066,
},
["Ping Summons to Despawn"] = {
386069,
},
["Conjurar comida para dragón"] = {
386072,
},
["Carga con escudo mejorada"] = {
386073,
},
["Channel: Storm to Targets [DNT]"] = {
386074,
},
["Storm Stunned [DNT]"] = {
386080,
},
["[DNT] Validate on Boat"] = {
386083,
},
["[DNT] Ballistae Kill Credit"] = {
386086,
},
["Pastel de cría de dragón"] = {
386089,
},
["Energía expansiva"] = {
386090,
},
["[DNT] Teera Stop Jumping AI Aura"] = {
386091,
},
["Resonador inexorable"] = {
386092,
432995,
433759,
},
["Recoger a Pirópato"] = {
386094,
},
["Invocar colmititán feroz esquivo"] = {
386098,
},
["Invocar lagarto de la tempestad esquivo"] = {
386099,
},
["Summon Expanding Bunny"] = {
386100,
},
["Marca de arpía"] = {
386102,
386103,
},
["Tomo perdido de Tyr"] = {
386104,
},
["Maldiciones de debilitamiento"] = {
386105,
},
["Mod Scale +25% [DNT]"] = {
386109,
},
["Zancada maligna"] = {
386110,
},
["Acuerdo vil"] = {
386113,
},
["Invocar salamantra aguahonda esquiva"] = {
386114,
},
["Bastón de prehistoria"] = {
386115,
},
["Restrained - Radza (DNT)"] = {
386117,
},
["Invocar saboteador"] = {
386119,
386125,
386126,
386320,
386747,
386748,
},
["Primalist Binding Eagle [DNT]"] = {
386123,
},
["Engranaje de propulsión de proyectiles"] = {
386127,
386136,
},
["Sparring Aura: DragonSpit (from Victim) [DNT]"] = {
386140,
},
["Proto-whelp Torment Rabbit [DNT]"] = {
386142,
},
["Invocar protoaterracielos esquivo"] = {
386143,
},
["Create Letter [DNT]"] = {
386145,
449299,
},
["Crear comida en masa"] = {
386146,
},
["Energía devorada"] = {
386148,
},
["Invocar vorquin morarriscos esquivo"] = {
386151,
},
["Leer las runas"] = {
386161,
386169,
386171,
386189,
386190,
},
["Transferencia de arcana"] = {
386162,
},
["Invocar brotespín floreciente esquivo"] = {
386166,
},
["Bombas de maná"] = {
386173,
},
["Entrenamiento annihilan"] = {
386174,
386176,
},
["Ídolo de pezuñas arrolladoras"] = {
386175,
},
["Override Area"] = {
386183,
},
["[DNT]Dapper"] = {
386184,
387454,
424711,
},
["Conocimiento demoníaco"] = {
386185,
},
["[DNT] Tell Summoner to Shoot Bird"] = {
386186,
},
["Eagle Bound By Primalist [DNT]"] = {
386191,
},
["Abrir recipiente"] = {
386193,
},
["Fuego rápido de Nesingwary"] = {
386197,
},
["Acero y vileza"] = {
386200,
},
["Maná corrompido"] = {
386201,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
},
["Incienso molido"] = {
386212,
},
["Piedra de cueva"] = {
386215,
},
["[DNT] Answer Correct"] = {
386218,
},
["Anulación de poder"] = {
386220,
387592,
389103,
},
["Tormented [DNT]"] = {
386221,
},
["Garrote de relámpagos"] = {
386227,
386228,
},
["Extracción primigenia: Fuego"] = {
386230,
},
["Crossing Fate - Quest Launch [DNT]"] = {
386231,
},
["Thunderous Roar - TEST"] = {
386235,
},
["2h Combat Ready - Quest Vis (DNT)"] = {
386236,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["It's Just A Coin, What Could it Cost? - Quest Launch [DNT]"] = {
386241,
},
["Invocar guardián de almas"] = {
386244,
386256,
1264329,
},
["Limpiando caparazón"] = {
386249,
},
["Piedra de cueva liberada"] = {
386250,
},
["Entrenamiento shikaar"] = {
386257,
},
["Reanimando"] = {
386258,
386317,
},
["Carcaj de cohetes absolutamente seguros"] = {
386260,
386299,
386305,
},
["Baluarte de tempestad"] = {
386263,
386287,
},
["Combustión de alma"] = {
386265,
},
["Sobras de pescado salado"] = {
386267,
386278,
},
["Cohete absolutamente seguro"] = {
386271,
386298,
386302,
401537,
401538,
401564,
407854,
408778,
},
["Cólera titánica"] = {
386272,
397870,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["[DNT] Summon Honey Plum"] = {
386281,
386314,
},
["Kit Auras Removed [DNT]"] = {
386282,
},
["Catalizar"] = {
386283,
399241,
},
["Poder del campeón"] = {
386284,
386286,
},
["Slyvern Kit Jump [DNT]"] = {
386288,
},
["Invocación ardiente"] = {
386289,
386291,
},
["[DNT] Releasing"] = {
386290,
},
["Explosión de cohete absolutamente seguro"] = {
386296,
386297,
386301,
},
["Crear mapa: El Trecho Azur"] = {
386300,
386303,
386307,
},
["Bendición de Merithra"] = {
386304,
386326,
394704,
1256577,
1256579,
1256581,
1256682,
1256688,
1256689,
},
["Explosión de barrera"] = {
386310,
},
["Barrera explosiva"] = {
386312,
400977,
400978,
400979,
400980,
},
["Curiosidad de gato"] = {
386318,
395172,
},
["Ráfagas envolventes"] = {
386319,
},
["[DNT] Cancel Blessing of Merithra"] = {
386321,
},
["Disparo de \"puntería\""] = {
386325,
},
["Baluarte de campeón"] = {
386328,
},
["Ilusión de arena"] = {
386334,
},
["Hit Self With Fruit [DNT]"] = {
386343,
},
["Revealed [DNT]"] = {
386345,
},
["Legado de ónice"] = {
386348,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Iridiscencia: Rojo"] = {
386353,
},
["Convocatoria temblorosa"] = {
386354,
386370,
},
["Marea de sangre"] = {
386357,
},
["Vertex Color Black (100%) [DNT]"] = {
386359,
},
["Polymorphic Encyclopedia Cosmetic"] = {
386362,
393779,
},
["Channel: Read Floating Book (Dragon) Inherits Effects [DNT]"] = {
386369,
},
["Ilusión arcana"] = {
386372,
},
["4ta elección de poder de Arcana salvaje"] = {
386373,
},
["¡Fulminación!"] = {
386374,
},
["Convocatoria tormentosa"] = {
386375,
386376,
},
["Generar agujero de vermis"] = {
386379,
},
["Montar la ola"] = {
386382,
},
["¡Portal a cualquier parte!"] = {
386384,
448127,
1247405,
},
["Portal a las Costas del Despertar"] = {
386385,
393331,
393335,
},
["Portal a las Llanuras de Ohn'ahra"] = {
386386,
},
["Portal al Trecho Azur"] = {
386387,
400477,
474465,
},
["Portal a Thaldraszus"] = {
386388,
},
["Ojo del inquisidor"] = {
386389,
},
["Portal a región activa"] = {
386390,
},
["Muerte de Ilusión de arena"] = {
386391,
},
["Fishing (Mysterious Fisher Pole + Default  Bobber) [DNT]"] = {
386392,
},
["Ojos del inquisidor"] = {
386393,
386396,
},
["Veterano marcado por la batalla"] = {
386394,
386397,
456447,
457965,
457966,
},
["Destruir objeto: Recipiente de arcana energizada"] = {
386395,
},
["Iridiscencia: Azul"] = {
386399,
399370,
},
["Dragonwhelp Carry Dragonfruit [DNT]"] = {
386406,
},
["Dragonwhelp Wear Hat: Explorer's League [DNT]"] = {
386407,
},
["Eperlano a la pimienta"] = {
386412,
},
["Pescados picantes"] = {
386413,
386420,
},
["Surtido de algas"] = {
386414,
386421,
},
["Trozo de grasa"] = {
386415,
386422,
},
["Té famoso de Nappa"] = {
386416,
386423,
},
["Leche de orca hirviente"] = {
386417,
386424,
},
["Anchovas"] = {
386418,
386425,
},
["Hueso de leviatán diminuto"] = {
386419,
386426,
},
["[DNT] Teera Energize"] = {
386428,
},
["[DNT] Maruuk Energize"] = {
386429,
},
["Temporada de aparición"] = {
386430,
},
["[DNT] Centaur Spirits Max Energy Aura"] = {
386431,
},
["Selección de habilidades de Granyth"] = {
386432,
},
["Aura de Son del viento"] = {
386433,
},
["Rastreo de balista"] = {
386434,
},
["Convocatoria glacial"] = {
386440,
},
["Festín de la comunidad"] = {
386441,
},
["Magma redoblante"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
},
["Protovermis razaescarcha"] = {
386452,
},
["Teletransporte de generador de agujero de vermis"] = {
386453,
},
["Transportando ciruelas dulces"] = {
386458,
},
["[DNT] Spawn Honey Plum Randomly Nearby"] = {
386472,
},
["Oleada primordial"] = {
386474,
387622,
396484,
408686,
},
["Atrincherarse"] = {
386480,
386483,
1286033,
1296226,
},
["¡Pinchazo en el dedo!"] = {
386481,
},
["KC: Destroy Totem Placed [DNT]"] = {
386484,
},
["Portales antiguos"] = {
386485,
},
["Kill Credit: Repair the Statue"] = {
386487,
},
["Administrando medicación"] = {
386489,
},
["Chispas arcanas"] = {
386492,
},
["Gran premio arcano"] = {
386494,
},
["Apuntar con la balista"] = {
386496,
},
["Baraja del destino"] = {
386497,
},
["Gran Kinook"] = {
386505,
},
["10.0 - FX Test -  Breath MaxA"] = {
386506,
},
["Pato director de orquesta mecánico"] = {
386508,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["Arcana crítica"] = {
386513,
},
["Consumo arcano"] = {
386515,
386516,
},
["[DNT] Interrupt Immunity"] = {
386517,
},
["¡Basta!"] = {
386518,
386520,
},
["[DNT] Ch 4 - Combat Phase Aura Negate"] = {
386519,
},
["Orquestrión de pato director de orquesta"] = {
386522,
},
["[DNT] EAB Add"] = {
386524,
},
["Pisotón anulador"] = {
386526,
386536,
},
["Fractalizador de materia predestinado"] = {
386528,
},
["[DNT] Change Companion Color"] = {
386529,
},
["Lanza matadragones"] = {
386530,
386538,
},
["[DNT] EAB Area Trigger"] = {
386531,
},
["[DNT] Frost Shield"] = {
386550,
},
["[DNT] Summon Teera Vehicle"] = {
386552,
},
["Portal de relámpagos"] = {
386555,
},
["Ascensión de la tormenta"] = {
386558,
},
["Montando a Taivan"] = {
386560,
},
["Báculo del expedicionario desgastado - Celeridad"] = {
386570,
},
["Activación de báculo del expedicionario desgastado"] = {
386572,
},
["Aplicar botón de arpón"] = {
386573,
},
["Elección de esencia arcana"] = {
386574,
},
["Lubín"] = {
386575,
},
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
},
["Sesión de entrenamiento"] = {
386578,
389616,
},
["Quitar botón de arpón"] = {
386580,
},
["[DNT] Get out of the Pot"] = {
386590,
386591,
386938,
},
["[DNT] Teera Exit Vehicle Spell"] = {
386592,
},
["Amuleto de plumas de ceniza"] = {
386599,
386605,
},
["Cólera maligna"] = {
386601,
386702,
},
["Llamar carámbano"] = {
386602,
},
["Bzzzzt"] = {
386607,
},
["Primalist Binding Ohn'ahra [DNT]"] = {
386616,
},
["Pacto desesperado"] = {
386619,
},
["Pluma de ceniza"] = {
386622,
},
["Helada del despertar"] = {
386623,
386624,
},
["Carámbano frío"] = {
386625,
},
["Cosmetic: Slow Fly (20%) [DNT]"] = {
386626,
},
["Challenge Defender [DNT]"] = {
386629,
},
["Invocar tótem de purificación"] = {
386636,
},
["Keep Totem Handy [DND]"] = {
386637,
412503,
},
["Pergamino de hechizo ilusorio: Torrente acuático"] = {
386638,
},
["Cadáver purificado"] = {
386639,
},
["Turning the Wheel - Quest Launch [DNT]"] = {
386641,
},
["Fate's Finale - Quest Launch [DNT]"] = {
386642,
},
["Discard Totem [DND]"] = {
386643,
},
["Desterrar superior"] = {
386651,
},
["Fisura en erupción"] = {
386660,
394154,
439021,
},
["Convocación glacial"] = {
386661,
},
["Picking Up Vehicle Aura"] = {
386663,
},
["Icor de diablos"] = {
386664,
},
["Artilugio: Amplificador de polaridad"] = {
386667,
},
["[DNT]Centaur Spirits Fight Area Visual"] = {
386668,
},
["Oleada atmosférica"] = {
386669,
386673,
386706,
},
["Granada de grasa para tontos"] = {
386670,
387903,
392614,
392615,
},
["Mantener polaridad"] = {
386674,
},
["Cronodescarga"] = {
386675,
},
["Fishing (Abu'Gar Pole + Boat Bobber) [DNT]"] = {
386676,
},
["Activar imán"] = {
386681,
},
["[DNT]Lord Basilton Summon Zone Aura Version"] = {
386683,
},
["[DNT]Lord Basilton Guardian Zone Aura Version"] = {
386684,
},
["Donante frecuente"] = {
386686,
},
["Unidad shikaar"] = {
386687,
},
["Pacto de gula"] = {
386689,
},
["[DNT] Trade Duck for Orchestrion"] = {
386695,
},
["Hielo pulverizador"] = {
386700,
1291706,
},
["[DNT] 10FX Ice Beam"] = {
386703,
},
["Convocatoria primigenia"] = {
386707,
386755,
386766,
386774,
386824,
396480,
396491,
396498,
396505,
},
["Fire Wall [DNT]"] = {
386710,
},
["Cabeza de pescado"] = {
386717,
386764,
},
["Salado"] = {
386725,
},
["[DNT] 10FX Ice Beam -> STATE_OMNI"] = {
386727,
},
["Alimentar a Sal"] = {
386728,
},
["Bocadillos de Sal"] = {
386729,
},
["Poder desmedido"] = {
386735,
},
["Wounded Centaur [DNT]"] = {
386736,
},
["Hiperimpacto"] = {
386737,
386808,
},
["Aura de cachorro de nutria"] = {
386740,
},
["Vientos polares"] = {
386741,
386743,
},
["[DNT] Summon Rift - 5a - Arakkoa"] = {
386742,
},
["Carne de pescado"] = {
386750,
386767,
},
["[DNT] Summon Rift - 1c - Quillboar"] = {
386751,
},
["[DNT] Summon Rift - 5b - Arakkoa + Timeling"] = {
386753,
},
["Cuerpo de pescado"] = {
386758,
386769,
},
["Frío congelante"] = {
386763,
386770,
394255,
431772,
},
["Acariciar Bruto cueroesquirla"] = {
386772,
},
["[DNT] Spawn Kazoo Orchestrion"] = {
386779,
},
["Llevar nutria deshidratada"] = {
386780,
},
["Cristal detonante"] = {
386783,
},
["Soltar cachorro de nutruk deshidratado"] = {
386784,
386788,
},
["Huyendo con temor"] = {
386785,
},
["Soltar cachorro de nutruk hidratado"] = {
386789,
},
["T.A.C."] = {
386793,
},
["Peñasco despierto"] = {
386794,
},
["Transferencia primigenia"] = {
386795,
},
["Channel: Carry Explorers League Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
386797,
},
["Cobardía contagiosa"] = {
386798,
386799,
386800,
},
["Fuerza de las montañas"] = {
386801,
},
["50% de salud"] = {
386804,
},
["Dar un paseo a la cría"] = {
386805,
},
["Propulsiones de nitro revolucionadas"] = {
386806,
},
["Puntas de acero penitente"] = {
386818,
388293,
388294,
388400,
},
["Caída libre"] = {
386819,
424277,
},
["Almavidente fracturado"] = {
386820,
388297,
388299,
388388,
388403,
388414,
},
["Mandilete de la reina condenada"] = {
386821,
388285,
388390,
388391,
388408,
388415,
},
["Acompañar a Zorig"] = {
386822,
},
["Barreras energizadas"] = {
386827,
386828,
},
["Event [DNT]"] = {
386829,
386830,
},
["[DNT]Assisting"] = {
386832,
},
["Channel: Hammer Molten Ore in Tongs (DWARF MALE) [DNT]"] = {
386834,
},
["Desafío de carnero"] = {
386846,
},
["Net Placed Controller [DNT]"] = {
386847,
},
["Membresía de rompemundos"] = {
386848,
},
["[DNT] Talking Head Conversation 1"] = {
386851,
},
["[DNT] Talking Head Conversation 2"] = {
386852,
},
["[DNT] Talking Head Conversation 3"] = {
386853,
},
["[DNT] Talking Head Conversation 4"] = {
386854,
},
["[DNT] Talking Head Conversation 5"] = {
386856,
},
["[DNT] Talking Head Conversation 6"] = {
386857,
},
["Work on Molten Ore (Dwarf Male) [DNT]"] = {
386863,
386926,
386935,
386939,
419565,
1217587,
},
["Esbirro iracundo"] = {
386864,
},
["Jugo venenoso"] = {
386866,
387348,
393859,
393861,
},
["Temple vil"] = {
386869,
},
["Compañero brutal"] = {
386870,
},
["[DNT] Necromancy Cosmetic Aura"] = {
386871,
386882,
},
["Obtención de energía pasiva"] = {
386873,
387593,
},
["Sorbemaná"] = {
386886,
386892,
},
["Pez escorpión lomogélido"] = {
386888,
386893,
},
["Anodín"] = {
386889,
386894,
},
["Pez garrote"] = {
386890,
386895,
},
["Blénido lakkamuk"] = {
386891,
386896,
},
["Desbloquear red adicional"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["Vaciar la caja"] = {
386906,
},
["¡Sí, chef!"] = {
386907,
386908,
},
["Patear roca"] = {
386909,
},
["Nube de forzatormenta"] = {
386912,
},
["Tótems forzatormenta"] = {
386915,
},
["Relámpago enfurecido"] = {
386918,
386919,
386920,
},
["Corrupción agonizante"] = {
386922,
},
["Channel: Work on Molten Ore (Dwarf Male) [DNT]"] = {
386924,
},
["[DNT] Play Kazoo Song"] = {
386925,
},
["Revolver la sopa"] = {
386933,
386934,
},
["Destapar"] = {
386936,
},
["Yunque y bastón"] = {
386937,
},
["[DNT] Bakar Pet"] = {
386944,
},
["Cancelar Empalar"] = {
386952,
},
["Salto de pato"] = {
386955,
387030,
},
["Gratitud del viento"] = {
386960,
386961,
},
["Cruzado sagrado"] = {
386967,
403665,
},
["Montar girocóptero"] = {
386968,
},
["Cancelar Impartir órdenes a Taivan"] = {
386970,
},
["[DNT] Impact"] = {
386983,
1321838,
},
["Viento amistoso"] = {
386984,
},
["Chip"] = {
386985,
},
["Cosmetic - Holding a Tiny Stick"] = {
386987,
},
["¡Presión de vapor!"] = {
386989,
387008,
387451,
},
["¡Presión de agua!"] = {
386990,
387163,
387507,
},
["Vómito de magma"] = {
386991,
392283,
},
["Emanación tóxica"] = {
386994,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["Pacto de la Madre de los diablillos"] = {
387001,
387003,
387005,
387032,
387541,
},
["Vómito de descomposición"] = {
387006,
},
["Cosmetic - Throw Stick [DNT]"] = {
387007,
},
["Pulso de detección de jugador"] = {
387010,
414911,
417451,
430364,
461768,
1216234,
},
["[DNT] Area Trigger - Flavor Conversation Template"] = {
387015,
},
["Cosecha de las tinieblas"] = {
387016,
387018,
1257052,
1257056,
1257065,
1270426,
},
["Tirar del centauro"] = {
387020,
},
["Dardo de viento"] = {
387021,
},
["Brasas ardientes"] = {
387028,
387036,
397376,
1243630,
1243631,
1243632,
1243633,
1243634,
},
["Haz de Tirar del centauro"] = {
387031,
},
["[DNT] Awakened"] = {
387033,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Flight Master"] = {
387034,
},
["Giro ardiente"] = {
387037,
},
["Furia de los nokhud"] = {
387039,
389947,
},
["Pacto de los annihilan"] = {
387042,
1270693,
},
["Chisporroteo ferviente"] = {
387044,
},
["Rencor de los annihilan"] = {
387048,
},
["Liberando crías"] = {
387051,
},
["Cargar potrillo"] = {
387053,
},
["Cangrejo para cenar"] = {
387054,
},
["Mob Channel[DNT]"] = {
387055,
},
["Soltar potrillo"] = {
387057,
},
["Pacto de los eredar"] = {
387061,
387062,
1270695,
},
["Bolsa de vientos furiosos"] = {
387068,
387094,
387117,
388239,
},
["Liderazgo alentador"] = {
387069,
},
["Abrazo de llamas"] = {
387072,
},
["Liderazgo severo"] = {
387074,
},
["Crescendo atormentado"] = {
387075,
387077,
387079,
},
["Liderazgo"] = {
387076,
},
["Diseño del brujo supremo"] = {
387084,
},
["Inmolar mejorado"] = {
387093,
},
["Pisotear Ermitaño de caparazón amargo"] = {
387104,
},
["Aura de Ermitaño de caparazón amargo"] = {
387105,
},
["[DNT] Supplies Destroyed"] = {
387107,
1272250,
},
["Tormenta arcana"] = {
387111,
387112,
397653,
397654,
397655,
397656,
397657,
397658,
412814,
412815,
412816,
1227785,
},
["Invocación de piloto"] = {
387114,
},
["Invocar propulsor"] = {
387115,
},
["Invocar Pedazos"] = {
387116,
},
["Start Conversation, 1A and 1B Completed"] = {
387119,
408249,
},
["Start Conversation, 1A and 1B Accepted"] = {
387120,
},
["Barrera conjurada"] = {
387122,
},
["[DNT] Instakill Rider"] = {
387126,
},
["[DNT] Teera Weapon Visual"] = {
387128,
},
["[DNT] Maruuk Weapon Visual"] = {
387129,
},
["Invocar grupo de lanceros"] = {
387131,
387132,
387133,
},
["Atún escarchaleta podrido"] = {
387136,
},
["Mover viga pesada"] = {
387137,
},
["Cancelar Moviendo escombros pesados"] = {
387138,
},
["Mover viga"] = {
387139,
},
["Cronotela hilada"] = {
387140,
393818,
393993,
},
["Fracción de tiempo"] = {
387141,
},
["Tiempo desatado"] = {
387142,
},
["Sobrecarga totémica"] = {
387145,
387146,
387147,
387148,
},
["Devastación helada"] = {
387151,
387152,
},
["Solo quedarán cenizas"] = {
387153,
387154,
},
["¡Lanceado!"] = {
387155,
},
["Ritualista maestro"] = {
387165,
},
["Fuego demoníaco iracundo"] = {
387166,
},
["Favor de los pactos"] = {
387168,
387169,
387617,
},
["Legado empíreo"] = {
387170,
387178,
387441,
1241358,
},
["Ascuas endemoniadas"] = {
387173,
},
["Steamy [DNT]"] = {
387175,
},
["Bajar croacuerno agotado"] = {
387182,
},
["Rodar croacuerno"] = {
387183,
},
["Golpe reductor"] = {
387186,
},
["Vagabundo de burbujas"] = {
387188,
},
["[DNT] Bone Piles Visual"] = {
387190,
},
["Golpe atrapante"] = {
387192,
},
["Tallado de viento"] = {
387193,
387194,
},
["Cólera del ejecutor"] = {
387196,
1265570,
1265575,
},
["[DNT] Brazier Visual"] = {
387197,
},
["Bendición grandiosa"] = {
387198,
},
["Tempestad de Strunraan"] = {
387199,
},
["Chispa de salvajismo"] = {
387201,
},
["Despertar intenso"] = {
387202,
},
["[DNT] Self Heal 100%"] = {
387203,
1224515,
},
["Invocar a Luni"] = {
387204,
},
["Desgarre de pico"] = {
387205,
},
["Tomar muestra"] = {
387206,
387562,
389052,
},
["[DNT] Necro Ash Visual"] = {
387213,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Inn - Expedition Trio"] = {
387214,
},
["[DNT] Hidden Damage Reduction"] = {
387215,
},
["Agua electrizante"] = {
387216,
468661,
468723,
468741,
},
["Aceleración bronce"] = {
387222,
},
["Infligidor de muerte"] = {
387223,
387235,
408376,
},
["Deshacer herida"] = {
387224,
391542,
394806,
},
["Fortaleza primigenia"] = {
387225,
},
["Marcar comentario"] = {
387226,
},
["Fluidez de movimiento"] = {
387230,
},
["Armaduronte granizotormenta"] = {
387231,
},
["Saeta onírica"] = {
387232,
397300,
419520,
419521,
425290,
425291,
1251266,
},
["Enseñar taxinodos"] = {
387233,
},
["Crecimiento veloz"] = {
387236,
391837,
},
["Zancada elegante"] = {
387240,
},
["Apply Visual Until Canceled"] = {
387242,
},
["Mrgl grgl"] = {
387243,
},
["Subyugado."] = {
387244,
},
["Vitalidad robada"] = {
387250,
387260,
},
["Invocar tsunami"] = {
387253,
},
["Salida elegante"] = {
387254,
387256,
},
["Rompiendo el hielo..."] = {
387258,
},
["Irritado"] = {
387262,
399777,
441848,
442034,
},
["Erupción marchita"] = {
387264,
454588,
},
["Armamento natural"] = {
387267,
},
["Legado de Gelidar"] = {
387270,
},
["Tauren Female - Holding Duck [DNT]"] = {
387272,
},
["Visionario malévolo"] = {
387273,
453233,
},
["Throw Infused Egg [DNT]"] = {
387274,
},
["Caos encarnado"] = {
387275,
},
["Azote fundido"] = {
387277,
},
["Botón para aplicar Recoger el sedal"] = {
387292,
1263606,
},
["Alma embrujada"] = {
387301,
387310,
},
["Lanzar núcleo elemental"] = {
387309,
},
["Recolector de telas dracónicas de las Islas Dragón"] = {
387313,
},
["Fuego carmesí"] = {
387315,
},
["Calor rubí"] = {
387316,
391896,
},
["Zona de concentración"] = {
387336,
},
["Escudo tectónico"] = {
387337,
389779,
390979,
},
["Golpe inmenso"] = {
387341,
387344,
},
["Púa tectónica"] = {
387343,
398012,
},
["Diablillos lazosangriento"] = {
387349,
},
["Llama carmesí"] = {
387352,
394275,
},
["Turn-In Ping Summons [DNT]"] = {
387358,
},
["Carne para la sopa"] = {
387361,
387367,
387370,
},
["Glóbulo infundido"] = {
387362,
387363,
387466,
387469,
387472,
387474,
},
["[DNT] Meat Explosion"] = {
387364,
387365,
404312,
},
["[DNT] Gravelord Safety Area Visual"] = {
387372,
},
["[DNT] Maruuk RP Visual"] = {
387374,
},
["Punta de arpón de serevita"] = {
387375,
},
["[DNT] Teera RP Visual"] = {
387376,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["Refrescarse"] = {
387379,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Montar tienda de mercado"] = {
387382,
},
["Pisotón magmático"] = {
387388,
389423,
},
["[DNT] Gracus' Children"] = {
387389,
},
["Autolevel up to 68 (DNT)"] = {
387404,
},
["Hungry Whelp Reverse Cast Ride Vehicle"] = {
387405,
},
["Tierra en erupción"] = {
387410,
395056,
395057,
428092,
428094,
428100,
},
["Salva de rayo de muerte"] = {
387411,
387412,
455839,
},
["[DNT] Sewing Hat"] = {
387415,
},
["Buff Clearer [DNT]"] = {
387421,
},
["Despertar espíritus"] = {
387428,
387438,
},
["Rugido profanador"] = {
387429,
387440,
},
["Pacto vil"] = {
387432,
387437,
},
["Fuerza de las islas"] = {
387433,
},
["Agua en caída"] = {
387442,
},
["[DNT] Ping Soldiers to Final Locations"] = {
387443,
},
["[DND] Balloon Control"] = {
387444,
},
["Jefe de banda de diablillos"] = {
387445,
387458,
1250768,
1250772,
},
["[DNT]Falling Water - Targeting"] = {
387446,
},
["S.I.L.L.A."] = {
387447,
},
["Recordar historia"] = {
387448,
387449,
387453,
387498,
},
["[DNT] Summon Falling Water"] = {
387450,
387470,
},
["Cebo de tormenta versátil"] = {
387459,
387460,
387461,
},
["Grandes dientes afilados"] = {
387473,
},
["Arrancados a través del portal"] = {
387485,
},
["Sabuesos de guerra"] = {
387488,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["Armamentos antorianos"] = {
387494,
387496,
1250921,
1251000,
},
["Protocolo de defensa"] = {
387497,
},
["Tirar de los intestinos"] = {
387500,
416159,
},
["Pull Intestines Beam"] = {
387503,
},
["Golpe de borrasca"] = {
387504,
454687,
},
["Pescado para la sopa"] = {
387511,
387514,
387515,
387516,
387517,
387518,
},
["Lluvia de carne"] = {
387513,
},
["[DNT] Otter on Head"] = {
387519,
},
["Paso furtivo"] = {
387520,
},
["Volver al libro"] = {
387523,
},
["Volición de Ner'zhul"] = {
387526,
421970,
},
["Spell [DNT]"] = {
387527,
388493,
399723,
399724,
399725,
399726,
401511,
463930,
1223232,
1223245,
1225379,
1225663,
1226510,
1226513,
1226514,
1226522,
1226523,
1226524,
1226526,
1226540,
1226629,
1226631,
},
["Cuero reflectante"] = {
387528,
387529,
},
["Bathoras makes potion [DNT]"] = {
387531,
},
["Bathoras holding potion [DNT]"] = {
387532,
},
["Kolgar holding gem [DNT]"] = {
387533,
391418,
},
["Animar tierra"] = {
387534,
},
["[DNT]Summon Meat"] = {
387536,
416188,
420228,
},
["Orden infernal"] = {
387549,
387552,
},
["Despertar violento"] = {
387550,
387553,
387558,
397213,
},
["Territorial"] = {
387554,
473066,
473096,
473110,
},
["Waterbolt: Target Selector [DNT]"] = {
387555,
},
["Glóbulos infundidos"] = {
387559,
388610,
388619,
},
["Vapores místicos"] = {
387564,
},
["Inundación concentrada"] = {
387571,
},
["Trinchante qalashi"] = {
387572,
},
["Montar Girocóptero goblin"] = {
387575,
387577,
},
["Ambición de Gul'dan"] = {
387578,
387590,
},
["Give Earned Week 1 Credit"] = {
387586,
},
["Dummy ping - pings shrine invis bunny to start precast vfx [DNT]"] = {
387591,
},
["Asta de arpón de troncoferro reforzada"] = {
387594,
},
["Erupción necrótica"] = {
387608,
387609,
387610,
387611,
387612,
395032,
474084,
474085,
474087,
474152,
1216242,
1225377,
},
["Canto de los muertos"] = {
387614,
396376,
},
["Agarre de los muertos"] = {
387615,
387616,
1252586,
1252631,
},
["Réplica eólica"] = {
387627,
387793,
391382,
395501,
395624,
395725,
395736,
395742,
463499,
463500,
},
["Viento de podredumbre"] = {
387629,
436841,
},
["Quemar alma: Drenar vida"] = {
387630,
394810,
},
["Inspirar admiración"] = {
387631,
},
["Quemar alma: Círculo demoníaco"] = {
387633,
},
["Quemar alma: Piedra de salud"] = {
387636,
},
["Veredicto sellado"] = {
387640,
387643,
},
["Quemar alma: Cauce de salud"] = {
387641,
419000,
419050,
},
["[DNT] Tuskarr Rescue Event - 001"] = {
387649,
},
["[DNT] Tuskarr Rescue Event - 002"] = {
387650,
},
["[DNT] Tuskarr Rescue Event - 003"] = {
387651,
},
["Sobrecarga de magia loca"] = {
387653,
},
["Salto rompeterra"] = {
387659,
387675,
387681,
387720,
387737,
393807,
},
["Capa de muchas caras"] = {
387661,
395130,
},
["[DND] Air Elemental Channel Audio"] = {
387662,
},
["[DNT] Tuskarr Rescue Event - 004"] = {
387663,
},
["Permanent Feign Death ( Large Dark Blood Pool, no anim)"] = {
387665,
},
["Kitten Time Bubble [DNT]"] = {
387666,
},
["Tierra volátil"] = {
387668,
387684,
},
["Insignia de cazador de tormentas"] = {
387671,
},
["Salto de tormenta"] = {
387672,
395784,
},
["[DNT] Cancel Caravan 1"] = {
387676,
393080,
},
["Flrgl sprgl"] = {
387677,
},
["Cacería de dracoequitador"] = {
387678,
388339,
},
["Estudiando notas sobre la granada de grasa para tontos"] = {
387679,
},
["Misdirection [DNT]"] = {
387682,
},
["Entusiasta de las carreras bronce"] = {
387685,
},
["Hechizo de oscuridad de Steria"] = {
387686,
},
["[DNT] Blubberwall's Fury"] = {
387687,
},
["[DNT] Blubberwall's Charge"] = {
387688,
},
["Estudiando notas de Carga de deconstrucción primigenia para tontos"] = {
387689,
},
["Confluencia elemental inestable"] = {
387690,
387767,
387790,
387863,
387865,
387866,
387874,
387876,
387877,
388037,
388242,
},
["Estudiando notas de Desplazador gravitacional para tontos"] = {
387692,
},
["Descarga electromagnética 2000"] = {
387694,
388054,
},
["Bandera"] = {
387695,
},
["Kneel [DNT]"] = {
387700,
},
["Say To Player [DNT]"] = {
387701,
387702,
390476,
},
["Centaur Use Sitting [DNT]"] = {
387704,
},
["[DNT] Cancel Caravan 2"] = {
387705,
393081,
},
["[DNT] Cancel Caravan 3"] = {
387706,
393082,
},
["Beber copa de dragón"] = {
387707,
},
["Cólera de Tyr"] = {
387708,
387711,
387714,
387717,
387858,
387900,
400459,
1248710,
1248718,
1248721,
1272484,
1276831,
},
["[DNT] Treemouth defeated"] = {
387709,
},
["Llevar trinchante"] = {
387710,
},
["[DNT] Gutshot defeated"] = {
387712,
},
["[DNT] Three bosses defeated"] = {
387713,
},
["Esto va a doler"] = {
387718,
},
["Soplando"] = {
387724,
387731,
},
["Mucosa resbaladiza"] = {
387729,
},
["Ping Duckling Summons Universal (This One Works) [DNT]"] = {
387733,
},
["Tromba tectónica"] = {
387734,
388393,
388396,
},
["Reverse Cast Ride Seat 1 - Rescue Centaur 1"] = {
387735,
},
["Eagle VFX [DNT]"] = {
387741,
},
["Llamar a Taivan"] = {
387744,
},
["Ping sheep and summon dog - player uses whistle [DNT]"] = {
387745,
},
["Lava Emerge [DNT]"] = {
387747,
},
["[DNT] Cause a Hearth Cast"] = {
387751,
},
["Kill Credit: Historical Event"] = {
387753,
},
["Furia de Muro de sebo"] = {
387754,
387756,
},
["[DNT] Player Catch Fire - Area Trigger"] = {
387757,
},
["Panacea"] = {
387761,
387763,
},
["Combat Phase 1 Aura"] = {
387771,
},
["[DNT] I Am Beam"] = {
387772,
},
["Activando ubicador de artefactos"] = {
387773,
},
["[DND] Jump Credit"] = {
387774,
},
["[DNT] Talk to Freshscale: Random Response"] = {
387776,
},
["Luz imponente"] = {
387781,
},
["Barricada de tormenta"] = {
387783,
},
["Whirlpool Visual Spell [DNT]"] = {
387785,
},
["Magia regenerativa"] = {
387787,
},
["Páginas errantes"] = {
387789,
387799,
},
["Atisbo divino"] = {
387805,
},
["¡Splash!"] = {
387806,
387809,
},
["Manipulación temporal"] = {
387807,
},
["Rocas gigantescas"] = {
387811,
387813,
387822,
387850,
387856,
},
["Timing Aura [DNT]"] = {
387816,
387817,
387818,
387819,
387820,
},
["Arma infundida con alma"] = {
387824,
},
["Amuleto de espinas de pescado volador"] = {
387827,
},
["Red de pesca iskaareña"] = {
387828,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Controlador de energía maruuk"] = {
387830,
},
["Arpón iskaareño"] = {
387831,
},
["Hacha de hielo iskaareña"] = {
387832,
},
["Brazalete de basalto pulido"] = {
387833,
},
["Barrier Cosmetic"] = {
387834,
},
["Barrier Cosmetic Small"] = {
387835,
},
["Asta de arpón de troncoferro"] = {
387836,
},
["[DNT] Cancel Centaur Spirits Max Energy Aura"] = {
387837,
},
["Targeting Test [DNT]"] = {
387840,
},
["[DNT] Azmerloth Teleport - Out of Bounds"] = {
387841,
},
["Bomba astral"] = {
387843,
},
["Nova astral"] = {
387848,
},
["Tormenta coalescente"] = {
387849,
387857,
},
["Channel: Commune with Elements [DNT]"] = {
387853,
},
["Barrera del destino"] = {
387854,
387855,
},
["Tirando de cría"] = {
387860,
},
["Pulso disruptor"] = {
387862,
},
["Llevar suministros"] = {
387871,
},
["Cosmetic - Beaver Kit Holding a Log [DNT]"] = {
387872,
},
["Repulsión de atracador vil"] = {
387883,
},
["Invocar a la sanadora Selbekh"] = {
387884,
},
["[DNT] Dismount Gerithus"] = {
387887,
},
["Repeler atracador"] = {
387888,
},
["Tácticas de líder de caza"] = {
387889,
387890,
},
["Hijos de Gracus"] = {
387892,
},
["Catástrofe"] = {
387897,
419229,
419230,
419231,
419232,
1234556,
1234561,
1235770,
1235771,
1236163,
1236164,
1253769,
1255662,
1255663,
1256667,
1256676,
1258021,
1258039,
1273068,
},
["Resguardo"] = {
387899,
},
["Ingot Leaves - Condition Check [DNT]"] = {
387901,
},
["Consume Primal Deconstruction Charge Q2 On Fail (DNT)"] = {
387908,
},
["Torbellino astral"] = {
387910,
387932,
1270331,
1270340,
1270346,
1270349,
1279630,
},
["[DNT]Warding Console Activation"] = {
387925,
},
["[DNT] Nokhud Force Reaction"] = {
387926,
},
["Alivianamiento persistente"] = {
387927,
},
["Artifact Fragments (DNT)"] = {
387929,
},
["Motas del destino"] = {
387936,
},
["[DNT] Check for Quest"] = {
387938,
},
["Anular hechizos"] = {
387939,
},
["Delayed Cast Override Spells"] = {
387940,
},
["Esencia desviada"] = {
387943,
387982,
387997,
388029,
388198,
388202,
397431,
},
["Arrojar oso"] = {
387944,
},
["Construyendo"] = {
387946,
387959,
387961,
388000,
388001,
388002,
1271420,
1272118,
1272129,
1272131,
1272135,
1285756,
1293012,
},
["[PH] Wind Proto-Drake"] = {
387948,
},
["Escudo celestial"] = {
387955,
},
["Arrojar proyectil de oso"] = {
387963,
},
["[DNT] Tuskarr Support"] = {
387964,
},
["Waterwhirl [DNT]"] = {
387967,
},
["[DND] Area Trigger Med Display"] = {
387968,
},
["[DND] Area Trigger High Display"] = {
387969,
},
["Abstinencia celestial"] = {
387970,
},
["Enseñanzas de los sátiros"] = {
387972,
},
["Vehicle Activate Ladder"] = {
387978,
},
["Llevar osezno"] = {
387980,
},
["Jump to Center [DNT]"] = {
387981,
},
["Sujeción"] = {
387990,
1300547,
1300555,
1300558,
1300574,
1300577,
1300651,
},
["Luz inmortal"] = {
387998,
394709,
1271221,
},
["Golpes trituradores"] = {
388004,
393931,
},
["Salvador resplandeciente"] = {
388005,
},
["Avenging Wrath: Might (NYI)"] = {
388006,
},
["Defensas disueltas"] = {
388016,
},
["Cancelar viaje en Taivan"] = {
388021,
},
["Enseñanzas ancestrales"] = {
388023,
388024,
388025,
},
["Enseñanzas de fuego de jade"] = {
388026,
467293,
},
["Sobreviviente solitario"] = {
388039,
},
["Robustez de la naturaleza"] = {
388042,
},
["Búho centinela"] = {
388045,
},
["[DNT] Waiting for High Five"] = {
388050,
},
["Time Punch: Force Normal [DNT]"] = {
388051,
395734,
},
["Adormilada"] = {
388053,
},
["Vestimentas de entramado azur"] = {
388055,
393768,
393987,
},
["Percepción del centinela"] = {
388056,
393774,
},
["Protección del centinela"] = {
388057,
393777,
},
["Vestimenta de entramado azur"] = {
388061,
388064,
},
["¡Corre, Pirópato, corre!"] = {
388062,
},
["Runa de bóveda"] = {
388063,
388065,
388072,
},
["[DNT] Hold Cauldron"] = {
388066,
},
["[DNT] Hold Meat"] = {
388071,
388073,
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
["Ring Out Bubble"] = {
388078,
388087,
388120,
390671,
},
["Conjunto: Ropas de Valdrakken verdes"] = {
388079,
},
["Conjunto: Ropas de Valdrakken bronce"] = {
388080,
},
["Jump to Platform [DNT]"] = {
388082,
},
["Escudo glacial"] = {
388084,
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
["[DNT] Centaur Spirits RP Visual"] = {
388093,
},
["Viento destructor"] = {
388100,
388101,
},
["[DNT] Out of Bounds - Safe"] = {
388102,
},
["Ritual de profanación"] = {
388104,
389029,
395680,
},
["[DNT] Gravelord Area Trigger"] = {
388105,
},
["Cicatriz de alma"] = {
388106,
390181,
},
["Iniciativa"] = {
388108,
391215,
1261044,
1261108,
},
["Corazón de fuego vil"] = {
388109,
},
["Miseria en la derrota"] = {
388110,
391369,
},
["Como sea necesario"] = {
388114,
394486,
395020,
395039,
395040,
395041,
395042,
},
["[DNT] Charge to Random Nearby Loc"] = {
388117,
},
["Conoce a tu enemigo"] = {
388118,
},
["Mirada de miracielo"] = {
388119,
388142,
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
["[DNT] OnAccept Line - 1 - Ping Hopper"] = {
388143,
},
["Heard: Story 1 [DNT]"] = {
388144,
},
["Heard: Story 2 [DNT]"] = {
388145,
},
["Heard: Story 3 [DNT]"] = {
388146,
},
["Heard: Story 4 [DNT]"] = {
388147,
},
["Heard: Story 5 [DNT]"] = {
388148,
},
["Heard: Story 6 [DNT]"] = {
388149,
},
["Roca resbaladiza"] = {
388153,
389426,
396087,
},
["Slippery Rock: Target Selector [DNT]"] = {
388154,
},
["Unlock Next Story [DNT]"] = {
388155,
},
["Slippery Rock: Lose Grip [DNT]"] = {
388156,
},
["[DNT] Speak Line - 2 - Ping Pilot"] = {
388160,
},
["Próximo relato de Tarjin"] = {
388161,
},
["Invocar añoñador - Croa'ranka"] = {
388162,
},
["[DNT] Hold SOUP"] = {
388164,
},
["Reliquia de los Centauros Maruuk"] = {
388165,
388169,
},
["Artefacto de la Expedición Dragontina"] = {
388166,
388170,
},
["Artefacto de los Colmillarr de Iskaara"] = {
388167,
388171,
},
["Reliquia del Acuerdo de Valdrakken"] = {
388168,
388172,
},
["Dragonriding Unlocks"] = {
388174,
},
["[DNT] OnSummon Line - Ping Pilot"] = {
388176,
413831,
413833,
},
["[DNT] Test Floating Accuracy"] = {
388178,
},
["Explosión de bóveda"] = {
388180,
},
["Tirar de cristalespín"] = {
388181,
},
["Escudo de esquirlas"] = {
388185,
388192,
},
["[DNT] Summon Pet Musken - Stablemaster"] = {
388186,
},
["Aprender talentos de dracoequitación"] = {
388187,
},
["Patear escarabajo de montaña"] = {
388188,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["[DNT] Kid Eat SOUP"] = {
388190,
},
["Pisotón de fuego de jade"] = {
388193,
388195,
388196,
388197,
388199,
388201,
388203,
388204,
388205,
388207,
457974,
1248812,
1248815,
1268808,
},
["Shard Shield Periodic [DNT]"] = {
388194,
},
["Shard Shield Death [DNT]"] = {
388200,
},
["Stay Awhile Available [DNT]"] = {
388209,
},
["[DNT] Decay Missile Visual"] = {
388210,
},
["Don de los Celestiales"] = {
388212,
},
["Sobrecargar depósito elemental"] = {
388213,
},
["Arbusto de ocultamiento"] = {
388214,
401524,
},
["Cargar hachas"] = {
388217,
},
["Coalescencia reconfortante"] = {
388218,
388219,
388220,
},
["Aura de rastreo de alfazaque"] = {
388221,
},
["Bola de nieve gigante"] = {
388225,
},
["Summon Emberthal [DNT]"] = {
388226,
388227,
403554,
407450,
},
["Muñeco de entrenamiento colmillarr"] = {
388229,
},
["Energizar a Vexamus"] = {
388230,
388462,
},
["Desgaste con el uso"] = {
388231,
},
["Tablet 1 Ghosts Killed Ping Summons [DNT]"] = {
388232,
},
["Explosión de girocóptero"] = {
388233,
},
["Dummy Copy 01"] = {
388234,
},
["Dummy Copy 02"] = {
388236,
},
["Sana y feliz"] = {
388237,
},
["Channel: Storm Eagle Drain Life [DNT]"] = {
388238,
},
["Anguila de cabeza dracónica"] = {
388240,
},
["Víbora marina ahumada"] = {
388241,
},
["Indigestión..."] = {
388244,
},
["Engendrar transportista tarasek"] = {
388246,
},
["Fragmento en mano"] = {
388247,
},
["Punta de arpón de serevita dentada"] = {
388249,
},
["Cuerda de arpón de vid marina"] = {
388250,
},
["Cuerda de arpón de vid marina trenzada"] = {
388251,
},
["Plomadas para red de draconio"] = {
388252,
},
["Plomadas para red de draconio denso"] = {
388253,
},
["Nudo de Imbu"] = {
388254,
},
["Nudo de Imbu doble"] = {
388255,
},
["[DNT] Whelp Sauna"] = {
388256,
},
["Conjunto: Armadura de cuero de comerciante colmillarr"] = {
388257,
},
["Olla para sopa de viaje colmillarr"] = {
388258,
},
["Disparate de pescador"] = {
388259,
395743,
395746,
395749,
395757,
395762,
395795,
395800,
395897,
395927,
},
["Cabeza de pescado gomosa"] = {
388261,
},
["Puf con cobertor azul"] = {
388262,
},
["Trineo grupal de Iskaara"] = {
388263,
},
["Cofres mágicos de las Islas Dragón"] = {
388264,
},
["Tesoro enterrado y las pistas necesarias"] = {
388265,
},
["Send Event - Bellocq"] = {
388266,
},
["Herramientas de peritaje de segunda mano"] = {
388267,
},
["Insecto escurridizo negro"] = {
388268,
},
["Mensaje sellado con magia"] = {
388270,
},
["Baluarte de Nefarian"] = {
388271,
},
["Mochilas de explorador de expedición perdidas"] = {
388272,
},
["Venganza de Nefarian"] = {
388273,
},
["Extracción: Fuego despierto"] = {
388274,
},
["Brújula del orientador"] = {
388275,
},
["Expediciones de catalogación"] = {
388276,
},
["Expedicionario intrépido"] = {
388278,
},
["Pala de expedición robusta"] = {
388279,
},
["Extracción: Escarcha despierta"] = {
388280,
},
["Extracción: Tierra despierta"] = {
388281,
},
["Extracción: Aire despierto"] = {
388282,
},
["Invocar lingote"] = {
388286,
388287,
},
["Test - Burning Chain"] = {
388289,
},
["[DND] Attempted to Reclaim Supplies"] = {
388298,
},
["Secándose"] = {
388300,
},
["Ráfaga iracunda"] = {
388302,
388306,
388309,
},
["Reliquias de titán"] = {
388303,
},
["Atropello congelado"] = {
388305,
},
["OnLunkerr Handler (Harpooned!) (Pacify)"] = {
388307,
},
["Tablet 3 Ghost Killed Ping Summons [DNT]"] = {
388311,
},
["Tablet 3 Ping Summons [DNT]"] = {
388312,
},
["Kalec Glowy [DNT]"] = {
388313,
},
["Taivan en movimiento"] = {
388315,
},
["Caja de yesca"] = {
388319,
},
["Ayuda de Kalecgos"] = {
388320,
394760,
396403,
},
["Espiras fracturadas"] = {
388321,
388333,
},
["Invoca el reflejo exacto de Kalecgos"] = {
388322,
},
["Keep Leather Ball Handy [DND]"] = {
388325,
},
["Taivan se ha detenido"] = {
388326,
397183,
397201,
},
["Discard Ball [DND]"] = {
388327,
},
["Rodando"] = {
388329,
408506,
},
["Cultivos de dracoequitador"] = {
388330,
388338,
},
["Aroma de planta aromática"] = {
388331,
},
["Overload - Hardened (DNT)"] = {
388336,
388394,
388554,
},
["Égida crepuscular"] = {
388343,
},
["Cosmetic Taxi Path Stalker"] = {
388344,
},
["Añoñador: Seereel"] = {
388351,
},
["Añoñador: Moth'go"] = {
388352,
},
["[DND] Temporary Elemental Vessel Turn In at AT"] = {
388372,
388419,
},
["Chirrido horroroso"] = {
388374,
400057,
433728,
},
["Compasión de dracoequitador"] = {
388380,
},
["Puñetazo colmillarr"] = {
388383,
},
["Degradando"] = {
388387,
443223,
443224,
443225,
443226,
445892,
},
["Lección monótona"] = {
388392,
},
["Atascado por viga pesada"] = {
388395,
},
["[DNT] Dead Marker"] = {
388397,
388422,
388423,
},
["[DNT] Remove Pinned by Heavy Beam"] = {
388404,
388405,
388406,
},
["Salto a la olla"] = {
388417,
},
["Naufragio"] = {
388420,
388486,
388507,
388515,
388522,
388526,
388527,
},
["Marejadas coalescentes"] = {
388421,
},
["Velo ruinoso"] = {
388431,
398817,
},
["Sopa de Iskaara"] = {
388434,
388441,
388442,
388443,
388444,
388445,
},
["Espíritu de compartir"] = {
388435,
388436,
388437,
388438,
388439,
388440,
},
["Furia del clamatormentas"] = {
388446,
388450,
388451,
388453,
398696,
398700,
},
["Antorcha lanzallamas"] = {
388464,
388465,
433178,
433433,
433707,
473036,
},
["Reapply Carrying Kit Aura and Stealth [DNT]"] = {
388466,
},
["Charred (DNT)"] = {
388470,
},
["Spark Banish - Visual Only"] = {
388476,
},
["Shaman 1 Kill Credit (DNT)"] = {
388482,
},
["Shaman 2 Kill Credit (DNT)"] = {
388483,
},
["Shaman 3 Kill Credit (DNT)"] = {
388484,
},
["Cosechadora de bellotas"] = {
388487,
},
["Investigador dragontino asustado"] = {
388489,
},
["Rescate de investigador dragontino"] = {
388490,
},
["Montando en compañía"] = {
388501,
390106,
390107,
390108,
390109,
390110,
417771,
422797,
423827,
423828,
423829,
427495,
427496,
428018,
428020,
428080,
440744,
440752,
440774,
456869,
474226,
},
["Astilla infecciosa de Faucefronda"] = {
388503,
395175,
395178,
},
["Proliferación reparadora"] = {
388508,
388509,
388510,
},
["Té de la abundancia"] = {
388517,
388524,
388525,
393988,
},
["Té de serenidad"] = {
388518,
388519,
388520,
393460,
},
["Rompiendo trampa"] = {
388521,
},
["Dragons! [DNT]"] = {
388530,
396892,
},
["Send Event, 3A and 3B Accepted"] = {
388531,
},
["Kolgar holding drink [DNT]"] = {
388533,
},
["Player holding drink [DNT]"] = {
388534,
},
["Sacudida salvaje"] = {
388535,
388552,
449298,
449321,
449451,
},
["Croacanción"] = {
388538,
},
["Rugido gigante"] = {
388542,
394362,
},
["Rompecortezas"] = {
388544,
},
["Vendando a Lubín"] = {
388553,
},
["Disparo simple"] = {
388556,
},
["Tomo de poder inestable"] = {
388559,
388560,
388583,
389343,
391290,
432777,
433915,
433954,
433956,
433957,
433958,
434233,
},
["[DNT] Player Vehicle Summon"] = {
388561,
},
["Niebla acumulativa"] = {
388564,
388566,
},
["Arco de entrenamiento de potrillo"] = {
388565,
},
["Ramificación"] = {
388567,
388622,
388623,
388624,
388625,
388626,
388630,
},
["Overload - Molten (DNT)"] = {
388570,
},
["Gran bola de nieve"] = {
388573,
},
["Misiles de carne"] = {
388575,
388584,
388605,
388971,
389273,
},
["[DNT] Push Quest - Siege on Dragonbane Keep"] = {
388576,
},
["Arcane Subterfuge [DNT]"] = {
388579,
},
["Restricción con pinzas"] = {
388585,
},
["Arcane Escape [DNT]"] = {
388586,
},
["Montar en compañía"] = {
388588,
388598,
388599,
388600,
388602,
422785,
427487,
427490,
428079,
440734,
440751,
440773,
456820,
474227,
},
["Gnoll Back Banner [DNT]"] = {
388589,
},
["Lanzar \"bocadillo\" de acertijo"] = {
388590,
},
["Mezclar \"bocadillo\" de acertijo"] = {
388591,
},
["Curación pacífica"] = {
388593,
},
["Hielo inmovilizante"] = {
388595,
388757,
388767,
388769,
389953,
389954,
389960,
},
["[PH] Skill Increase"] = {
388597,
},
["Reverberación resonante"] = {
388604,
},
["[DNT] Decay Gnoll Beam"] = {
388607,
},
["MINI Projection Activates (Cosmetic)"] = {
388612,
},
["Marcar enemigos"] = {
388613,
388614,
},
["Unujaak water bubble [DNT]"] = {
388617,
},
["Almatormenta"] = {
388621,
},
["Asignar vehículo"] = {
388627,
},
["Transporte"] = {
388628,
392568,
},
["Anular pasajero"] = {
388632,
},
["Corriente volátil"] = {
388638,
388643,
388645,
388646,
388647,
388692,
389507,
389582,
389698,
389699,
},
["Saco regurgitado de tesoros de croa"] = {
388639,
},
["Atún escarchaleta congelado"] = {
388640,
},
["Recognize Iskaaran Fishing Net [DND]"] = {
388641,
},
["Delayed Cast Recognize Iskaaran Fishing Net [DND]"] = {
388642,
},
["Estocada violenta"] = {
388644,
},
["Retoño volátil"] = {
388654,
},
["Cosmetic - SitChairMed (Lower Body Anim Kit) - Breakable [DNT]"] = {
388655,
},
["Vestimenta minera"] = {
388658,
},
["Presencia reconfortante"] = {
388664,
424526,
424530,
1234549,
},
["Channel: Sharpen Sword (T3) [DNT]"] = {
388666,
},
["Colmillos congelados"] = {
388669,
},
["Aire pesado"] = {
388671,
},
["Iniciativa de jinete celestial"] = {
388672,
},
["Ferocidad de Xuen"] = {
388674,
},
["Múrloc"] = {
388675,
388678,
1291227,
1291228,
1291229,
1291230,
1292324,
},
["First bee warning [DNT]"] = {
388677,
},
["Nieblas elusivas"] = {
388681,
},
["Listo para disparar"] = {
388687,
},
["Gran Mrgrglhjorn"] = {
388689,
396963,
396965,
396966,
396968,
},
["Alentar"] = {
388690,
},
["Hidden Key [DNT]"] = {
388693,
388995,
388999,
},
["Estampida múrloc"] = {
388694,
388695,
388719,
},
["Dragon Chair Object Activation [DNT]"] = {
388697,
},
["Carrera frenética"] = {
388698,
388708,
388714,
390207,
390355,
390496,
390502,
390531,
390537,
390593,
391739,
},
["Ping Duckling Summons (This One Works) [DNT]"] = {
388700,
390141,
390143,
390146,
},
["Transferencia arcana"] = {
388704,
},
["[DNT] Remove Quest Item"] = {
388705,
389528,
},
["Cargando fardo de pieles"] = {
388709,
},
["Saeta embrujadora"] = {
388715,
},
["Water Vortex [DNT]"] = {
388718,
},
["[PH] Perception Increase"] = {
388723,
},
["Fish jump to net [DNT]"] = {
388725,
},
["[PH] Finesse Increase"] = {
388726,
},
["Caminafuegos"] = {
388729,
388733,
},
["\"Golosina\" de górloc"] = {
388730,
},
["[DNT] Cosmetic Phase Aura - Drakonid"] = {
388732,
},
["[DNT] Brazier Necro Flame"] = {
388734,
},
["[DNT] Cosmetic Phase Aura - Djaradin"] = {
388736,
},
["[DNT] Brazier Soul Flame"] = {
388738,
},
["Descomposición pura"] = {
388739,
393935,
},
["Concordancia antigua"] = {
388740,
389391,
},
["[DNT] I Am Pelt Bundle"] = {
388742,
},
["Inercia arcana"] = {
388746,
388753,
388864,
},
["Kill Credit: Destroy Half Arch 1 [DNT]"] = {
388748,
},
["Kill Credit: Destroy Bone Pile [DNT]"] = {
388749,
},
["Kill Credit: Destroy Dragon Rubble [DNT]"] = {
388751,
},
["Kill Credit: Destroy Dragon Table 1 [DNT]"] = {
388752,
},
["10.0 Lowlands - Smoldering Perch - Q03 - Boss - Cygenoth Transformation (CCC)"] = {
388754,
},
["Flecha buscaalmas"] = {
388755,
},
["[DNT] Escape Rope"] = {
388756,
},
["Olas violentas"] = {
388758,
388760,
388786,
388788,
},
["[DNT] Post Tyrhold Aura"] = {
388761,
},
["Agarre violento"] = {
388764,
1270432,
},
["Kill Credit: Destroy Half Arch 1a [DNT]"] = {
388765,
},
["Montar ohuna"] = {
388766,
},
["Kill Credit: Destroy Dragon Table 2a [DNT]"] = {
388768,
},
["Miasma opresivo"] = {
388770,
388773,
388777,
},
["Kill Credit: Destroy Dragon Brazier [DNT]"] = {
388771,
},
["Descangrejado"] = {
388774,
},
["[DNT] Granyth Energy"] = {
388776,
},
["[DNT] Granyth Energize (Fills in 27s)"] = {
388778,
},
["Camino de la Grulla"] = {
388779,
389325,
389328,
},
["Forma múrloc"] = {
388780,
413808,
},
["Disarm Aura [DNT]"] = {
388783,
},
["Weapon Visual Kolgar [DNT]"] = {
388784,
},
["Weapon Visual Duroz [DNT]"] = {
388785,
},
["Quest Abandon: Climb (Dirt) (JDA)"] = {
388787,
},
["Azotador inerte"] = {
388789,
},
["Mensaje urgente de Doc Nanner"] = {
388790,
},
["Maintain Aura: Doc Nanners [DNT]"] = {
388791,
},
["Despawn Instantly [DNT]"] = {
388792,
391010,
391355,
391364,
410665,
425520,
1279793,
},
["Kill Credit: Healed Whelp Interact"] = {
388793,
},
["Run Away [DNT]"] = {
388794,
391007,
391354,
391362,
410547,
425514,
1279782,
},
["Cargado con un fardo de pelaje"] = {
388795,
},
["Receta dracónica embotellada"] = {
388800,
},
["Receta embotellada añeja"] = {
388802,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Sobrestimulado"] = {
388805,
},
["Catch [DND]"] = {
388806,
},
["Muro de tormenta"] = {
388807,
388808,
},
["Gracia de la grulla"] = {
388811,
},
["Vivificación vivaz"] = {
388812,
392883,
},
["Fortificación diligente"] = {
388813,
},
["Brebaje de caparazón de hierro"] = {
388814,
},
["Ampliación arcana"] = {
388818,
},
["Compactación arcana"] = {
388819,
},
["Cosmetic - Baby Turtle Sitting on a Log [DNT]"] = {
388823,
},
["Channel: Watering Plants [DNT]"] = {
388824,
425256,
},
["Invocación de habilidad: Erupción arcana"] = {
388826,
},
["Potencial iluminado"] = {
388828,
},
["Elementos explosivos"] = {
388829,
},
["Osoria habla"] = {
388831,
},
["Llamas escaldantes"] = {
388832,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["Invocación de habilidad: Rugido cristalino"] = {
388834,
388836,
388837,
},
["Gemido de luto"] = {
388835,
},
["[DNT] Summon Flame Sentry"] = {
388838,
},
["Invocación de habilidad: Destrucción desatada"] = {
388839,
},
["Invocación de habilidad: Muerte de jugador"] = {
388840,
388842,
},
["Arma hechizada"] = {
388841,
1270098,
},
["Giro expansivo"] = {
388846,
},
["Difusión rápida"] = {
388847,
},
["Vórtice de grulla"] = {
388848,
},
["Arresto arcano"] = {
388851,
},
["Puños destellantes"] = {
388854,
},
["Miniatura de piedra cantora"] = {
388855,
388860,
388878,
388879,
388880,
388881,
396588,
},
["Toque del tigre"] = {
388856,
},
["Carga de salto de infusor"] = {
388859,
},
["RP Skip [DNT]"] = {
388861,
390125,
397821,
419704,
422749,
437087,
1287709,
},
["Cadenas de mrgrlación"] = {
388869,
},
["[DNT] Decay Gnoll Creature Death"] = {
388871,
},
["Depuración mejorada"] = {
388874,
},
["Kill Credit: Coneflower [DNT]"] = {
388890,
},
["Kill Credit: Shallowlily [DNT]"] = {
388891,
},
["Kill Credit: Water Vial [DNT]"] = {
388892,
},
["Cancelar Estasis arcana"] = {
388893,
},
["Cepillando"] = {
388896,
1249545,
1249546,
1254957,
},
["Falla arcana"] = {
388901,
388902,
1279418,
},
["Nokhudon Proving Grounds VO Cooldown Aura"] = {
388904,
},
["Caprichos del destino"] = {
388905,
},
["Cleanup: Coneflower [DNT]"] = {
388907,
},
["Cleanup: Shallowlily [DNT]"] = {
388908,
},
["Incisión cercenante"] = {
388911,
388912,
},
["Tormenti"] = {
388913,
},
["Push Potion [DNT]"] = {
388915,
},
["Playtest Teleport to Valdrakken"] = {
388916,
},
["Embozo congelado"] = {
388918,
388920,
388949,
390306,
},
["Arcane Arrest Cancel"] = {
388919,
},
["Duroz Axe Stalker Appearance [DNT]"] = {
388921,
},
["Acuerdo de Valdrakken"] = {
388922,
},
["Brote violento"] = {
388923,
},
["Tótems robados"] = {
388926,
},
["Aliento desesperado"] = {
388927,
},
["Negasalto"] = {
388928,
388936,
},
["Frío paralizador"] = {
388929,
389058,
389278,
389285,
389286,
},
["Escrito de golpe crítico"] = {
388930,
},
["[DNT] Summon Riding Bakar"] = {
388932,
388938,
388989,
388990,
388992,
388994,
391838,
391839,
391841,
},
["Damage Taken Reduced by 90% [DNT]"] = {
388937,
1245524,
},
["Detectado"] = {
388939,
},
["Emboscada sañosa"] = {
388940,
388942,
388982,
388984,
},
["Reposo de Weyrns: primera vez"] = {
388943,
},
["Asedio del Fuerte Matadragones"] = {
388945,
},
["Misiones de mundo de dracoequitación"] = {
388947,
},
["Romper el hielo"] = {
388948,
389317,
389319,
389323,
},
["Push Vessel [DNT]"] = {
388950,
},
["Energía descontrolada"] = {
388951,
},
["Suministros de bonificación I"] = {
388955,
},
["Línea de misiones: Línea de misiones de Valdrakken 1"] = {
388956,
},
["Aliento de falla"] = {
388957,
388958,
388976,
},
["Festines de la comunidad"] = {
388961,
},
["Mordisco hediondo"] = {
388962,
},
["Relatos de los campeones colmillarr"] = {
388964,
},
["Cuerno de nadomagma eterno"] = {
388966,
},
["Línea de misiones: Línea de misiones de Valdrakken 2"] = {
388967,
},
["Puntos de pesca"] = {
388968,
},
["Nokhudon Proving Grounds Reaction Trigger - Low Health"] = {
388969,
},
["Nokhudon Proving Grounds Reaction Trigger"] = {
388970,
},
["Suministros de bonificación II"] = {
388972,
},
["Llamado familiar"] = {
388974,
420776,
424701,
424787,
},
["Invocar salamantra"] = {
388977,
},
["Una alianza con los dragones"] = {
388978,
},
["Teletransporte titánico"] = {
388983,
390398,
},
["Alijos de pesca"] = {
388985,
},
["Hit By \"Treat\" [DNT]"] = {
388986,
},
["Weapon Visual Duroz- Hand [DNT]"] = {
388987,
},
["Bloqueo tormentoso"] = {
388991,
389013,
389015,
},
["Alia Scene (DNT)"] = {
388993,
389004,
},
["Erupción de energía"] = {
388996,
},
["[DNT] Throw Ingots"] = {
389000,
},
["[DNT] Throw Ingot"] = {
389003,
},
["Núcleo de poder de Irideus"] = {
389005,
398052,
},
["Cancelar hechizos"] = {
389006,
},
["Credit: Attune the Power Core"] = {
389008,
},
["[DNT] Ping Angry Swog"] = {
389009,
},
["Kill Credit: Shallowlily Spawn [DNT]"] = {
389010,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["Modificador de Furia de Odyn"] = {
389014,
},
["Disonancia de longitud de onda"] = {
389016,
},
["Regresa a Maruukai"] = {
389017,
},
["Day Blocker Aura [DNT]"] = {
389018,
},
["Tormenta de balas"] = {
389019,
389020,
468880,
471419,
471574,
},
["De Iskaara"] = {
389021,
},
["Núcleo de poder completamente armonizado"] = {
389023,
},
["Relatos de los campeones de las Islas Dragón"] = {
389024,
},
["Dual Weapon Visual Kolgar [DNT]"] = {
389025,
},
["Kill Credit: Stone With Hole [DND]"] = {
389026,
},
["Kill Credit: Strong Sea Kelp [DND]"] = {
389027,
},
["Viento primigenio"] = {
389034,
},
["Vientos rencorosos"] = {
389037,
389038,
389039,
},
["Invocar trozos de geoda"] = {
389041,
389042,
389043,
},
["Semilla en incubación"] = {
389049,
389053,
389311,
389329,
389331,
389334,
389520,
},
["Suerte de principiante"] = {
389051,
},
["Portal titánico"] = {
389057,
389127,
390400,
},
["[DNT] Summon Scale"] = {
389060,
},
["Bandas de ayuda"] = {
389061,
},
["Kolgar Axe Stalker Appearance [DNT]"] = {
389062,
},
["Núcleo al 20% - Iniciar conversación"] = {
389063,
},
["Núcleo al 60% - Iniciar conversación"] = {
389064,
},
["Núcleo al 100% - Iniciar conversación"] = {
389065,
},
["Apply Pull Button"] = {
389066,
},
["¡Tira! (cap)"] = {
389069,
},
["Kolgar Drink Beer [DNT]"] = {
389070,
},
["Trigger Summons and Cancel Hunting Party"] = {
389071,
},
["Una colección de mi persona"] = {
389072,
389087,
389091,
389115,
},
["Grabación de holograma de fuego"] = {
389073,
},
["Granada de goblin generoso"] = {
389074,
},
["Zombificado"] = {
389075,
413830,
},
["Chose Ale [DNT]"] = {
389076,
},
["Chose Wine [DNT]"] = {
389077,
},
["Chose Tea [DNT]"] = {
389078,
},
["Chose Fruity [DNT]"] = {
389079,
},
["Explosión de monedas"] = {
389083,
389111,
},
["Un último trago"] = {
389084,
389085,
},
["Mordedura de bakar"] = {
389086,
},
["Conjunto de jinete de dragón"] = {
389088,
389102,
},
["Grabación de holograma de hielo"] = {
389089,
},
["Olor insoportable"] = {
389090,
389107,
},
["Tirón de bandas de ayuda"] = {
389093,
},
["Grabación de holograma de viento"] = {
389094,
},
["Grabación de holograma de tierra"] = {
389095,
},
["Descarga de escarcha maldita"] = {
389096,
},
["Descarga arcana maldita"] = {
389098,
},
["Kite Fall [DNT]"] = {
389100,
},
["Calamidad de Valthrux"] = {
389101,
},
["Botón de aplicar núcleo de poder"] = {
389105,
},
["Kite Rope - Tuskarr [DNT]"] = {
389108,
},
["Colmillo"] = {
389112,
},
["Bendición del Ventajo"] = {
389114,
},
["Talismán del Ventajo"] = {
389116,
},
["Ala"] = {
389119,
},
["[DNT] End Story Ping"] = {
389121,
},
["Esquilado"] = {
389122,
},
["Esquilando"] = {
389123,
},
["Insertar el núcleo de poder"] = {
389124,
},
["Lazo de zancacuernos"] = {
389130,
394296,
},
["Souls Freed Scene (DNT)"] = {
389132,
},
["Escrito de celeridad"] = {
389135,
},
["Escrito de maestría"] = {
389136,
},
["[DNT] End Story Ping - Scary"] = {
389137,
},
["Prisión primalista"] = {
389140,
389142,
389156,
},
["Fishing Net In Bounds [DNT]"] = {
389141,
},
["Eco de la cueva"] = {
389143,
},
["Tormento llameante"] = {
389144,
389148,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["[DNT]Accelerated Aging"] = {
389147,
389299,
389309,
},
["Escrito de versatilidad"] = {
389151,
},
["Ofreciendo"] = {
389152,
394242,
},
["Butterfly Visual [DNT]"] = {
389155,
},
["Tormenta glacial"] = {
389158,
389159,
389287,
389289,
},
["Crear equipo de batalla nokhud"] = {
389162,
397802,
397803,
},
["Visión intemporal"] = {
389165,
389169,
},
["Crab Visual [DNT]"] = {
389167,
},
["Marcial nokhud"] = {
389168,
},
["Capucha del Soplafuegos"] = {
389171,
389173,
},
["Carne de musken abundante"] = {
389174,
},
["Esencia llameante"] = {
389175,
389233,
389235,
389236,
},
["Puaj"] = {
389177,
},
["Campo de poder"] = {
389180,
389181,
},
["Llamas erráticas"] = {
389182,
389183,
389184,
389188,
391705,
},
["First Rune Touched (DNT)"] = {
389185,
},
["Rune Drawing (DNT)"] = {
389186,
},
["Kill Credit: Burden Console [DNT]"] = {
389189,
},
["Kill Credit: Vigilance Console [DNT]"] = {
389197,
},
["Kill Credit: Judgment Console [DNT]"] = {
389198,
},
["Cristales górloc"] = {
389199,
},
["Pigmento de campanula blanca"] = {
389200,
},
["Descongelamiento veloz"] = {
389204,
389205,
},
["[DNT] Transform"] = {
389206,
389207,
389208,
444613,
454707,
1300401,
},
["Piedra portal congelada"] = {
389209,
},
["Invocar behemoth congelado"] = {
389210,
389211,
389212,
},
["Llama saltarina"] = {
389213,
},
["Conjured Goods [DNT]"] = {
389215,
},
["Conjured Goods Stolen Area Trigger [DNT]"] = {
389216,
},
["[DNT] Bleeding Out"] = {
389217,
},
["Conjured Goods Stolen Proc [DNT]"] = {
389218,
},
["Aparato de contención"] = {
389219,
},
["Expulsión de vendaval"] = {
389221,
},
["[DNT]Plant a Flower"] = {
389222,
389224,
389225,
389226,
389227,
389228,
389230,
389231,
},
["Conjured Goods Stolen Proc Event [DNT]"] = {
389223,
},
["Plantar una flor"] = {
389232,
389238,
},
["[DNT] Flower Planted"] = {
389237,
},
["[DNT] Sabellian Rep Turn-In"] = {
389241,
389256,
},
["Golpe de trueno"] = {
389242,
},
["Arcane Mana [DNT]"] = {
389248,
389252,
389340,
},
["Pétalos dentados"] = {
389251,
389253,
},
["[DNT] Wrathion Rep Turn-In"] = {
389254,
389305,
},
["Wall Melted - Start Conversation"] = {
389259,
},
["[DNT]Give Fang Flap Fire Achievement"] = {
389265,
},
["IGC: Raszageth the Storm-Eater (Replay)"] = {
389281,
},
["[DNT] Incense Bowl"] = {
389282,
},
["Arrojar pato de juguete"] = {
389283,
389288,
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
["Horror tocado por el Vacío"] = {
389307,
389310,
},
["Explosión de nulidad"] = {
389314,
1264295,
},
["[DNT] Yuma Stopped Walking"] = {
389315,
},
["[DNT] Teleport to Random Dragon Isles Location"] = {
389316,
389332,
389333,
389335,
389336,
389337,
389338,
389339,
389341,
389342,
389344,
389345,
389346,
389347,
389349,
389350,
389352,
389354,
389355,
390226,
},
["Ping Emberthal Summon Tablet 1 [DNT]"] = {
389318,
},
["Ping Emberthal Summon Tablet 2 [DNT]"] = {
389320,
},
["Ping Emberthal Summon Tablet 3 [DNT]"] = {
389321,
},
["Regresión instantánea"] = {
389322,
401465,
},
["[DNT] Sound - Activate Test Sound Aura"] = {
389326,
},
["RP Scene Leymor Approach Convo"] = {
389330,
},
["Assassin Summon Spell Event Push"] = {
389348,
},
["RP Scene Leymor Defeat Convo"] = {
389351,
},
["[DNT] Teleport Target"] = {
389356,
},
["Eco del infierno"] = {
389363,
},
["RP Scene Azureblade Defeat Convo"] = {
389365,
},
["Sinergia vil"] = {
389367,
389372,
},
["RP Scene Books of Translocation Convo"] = {
389369,
},
["RP Scene Telash Defeat Convo"] = {
389370,
},
["RP Scene Umbrelskul Defeat Convo"] = {
389371,
},
["[DNT] I Am Sheep or Taivan"] = {
389373,
},
["RP Scene Wild Magic Convo"] = {
389374,
},
["Experimento #302.5 de tercer año"] = {
389375,
},
["[DNT] Summon Pickup"] = {
389377,
},
["Eco de las profundidades"] = {
389378,
},
["RP Scene Telash Greywing Approach Convo"] = {
389379,
},
["RP Scene Umbreskul Approach Convo"] = {
389380,
},
["FALLO de arpón"] = {
389381,
},
["RP Scene Azureblade Approach Convo"] = {
389382,
},
["[DNT] Kill Credit - Yak Milk Pudding Purchased"] = {
389383,
},
["Eco de las alturas"] = {
389384,
},
["Bendición de Im'bunata"] = {
389385,
},
["Emberthal Fire Channel [DNT]"] = {
389386,
},
["Campo de energía mágica"] = {
389388,
},
["Ira de Im'bunata"] = {
389392,
389408,
395060,
},
["¡Guerra de dinero!"] = {
389393,
},
["Invocar añoñador: Seereel"] = {
389394,
},
["Invocar añoñador: Moth'go"] = {
389396,
},
["Sobre riquezas"] = {
389399,
},
["Evasión grácil"] = {
389403,
389624,
389625,
389626,
},
["Robo de vida regenerativo"] = {
389404,
389984,
389995,
389998,
},
["Velocidad hogareña"] = {
389405,
390001,
390002,
390004,
},
["Depósito de draconio titánico"] = {
389406,
},
["Depósito de draconio primigenio"] = {
389409,
},
["Estadísticas reanimadas"] = {
389410,
},
["Cristales en crecimiento"] = {
389411,
},
["Depósito de draconio endurecido"] = {
389413,
},
["Spider Ambient Scene (DNT)"] = {
389415,
},
["Agilidad acelerada"] = {
389416,
390112,
390113,
390114,
},
["Reserva de intelecto"] = {
389417,
390116,
390117,
390119,
},
["Fuerza sostenida"] = {
389419,
390120,
390121,
390122,
},
["Depósito de draconio furibundo"] = {
389420,
},
["Examine Explosives Clue (DNT)"] = {
389421,
},
["Compañera ohuna"] = {
389429,
},
["Llama disuasiva"] = {
389431,
},
["Crear chispa de ingenio"] = {
389432,
391331,
},
["Maldición de dentoscuro"] = {
389435,
},
["Ice Visual [DNT]"] = {
389436,
},
["Armonizando el núcleo de poder"] = {
389437,
},
["[DNT] Test - Wolf Mask"] = {
389440,
},
["Recalibrando..."] = {
389444,
1217248,
},
["Nuevo núcleo instalado"] = {
389445,
},
["Pulso de anulación"] = {
389446,
454600,
},
["Radio de advertencia"] = {
389447,
},
["RP Scene Telash Defeat Teleport"] = {
389451,
},
["RP Scene Umbreskul Defeated Teleport"] = {
389452,
},
["Ice Power [DNT]"] = {
389453,
389454,
},
["[DNT] Teleporter to Academy - Area Trigger Visual"] = {
389455,
},
["Teletransporte a la torre"] = {
389456,
},
["Rodeado de energía mágica"] = {
389457,
},
["Veta de draconio"] = {
389458,
},
["Depósito de serevita fundida"] = {
389459,
},
["Depósito de serevita abundante"] = {
389460,
},
["Depósito de serevita titánico"] = {
389461,
},
["Depósito de serevita primigenia"] = {
389462,
},
["Depósito de serevita endurecida"] = {
389463,
},
["Depósito de serevita furibunda"] = {
389464,
},
["Veta de serevita"] = {
389465,
},
["Steamy Romance Novel Signing [DNT]"] = {
389470,
},
["Toxina de croa caliente"] = {
389472,
389473,
389476,
},
["Aquanova"] = {
389474,
389475,
},
["Inundación gélida"] = {
389477,
389482,
},
["Llamada al más allá"] = {
389478,
},
["Brisa de correllanuras"] = {
389479,
390098,
390099,
390100,
},
["Aval de jinete"] = {
389480,
390102,
390103,
390104,
},
["Meta de la llama ardiente"] = {
389481,
},
["Meta de los vientos impetuosos"] = {
389483,
},
["Marga de vigía"] = {
389484,
},
["[DNT] Spirit Form"] = {
389485,
},
["Cauterización"] = {
389487,
},
["RP Scene Telash Defeated Teleport"] = {
389491,
},
["Viento en contra"] = {
389495,
393550,
393551,
},
["Chispa de los primigenios"] = {
389498,
390529,
390546,
390579,
392038,
},
["Disyunción mental"] = {
389499,
},
["Insignia de la Expedición Dragontina"] = {
389500,
389664,
395658,
396830,
},
["Prendedor de juramento del Vuelo Rojo"] = {
389501,
},
["Insignia de los Colmillarr de Iskaara"] = {
389502,
389667,
395659,
396832,
},
["Compañero bakar"] = {
389503,
396532,
396648,
},
["Insignia de los Centauros Maruuk"] = {
389504,
389668,
395660,
396835,
},
["Tajo descuartizador"] = {
389505,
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
["Aleteo arcano"] = {
389509,
},
["Rodeado de magia"] = {
389510,
},
["Prendedor de juramento del Vuelo Bronce"] = {
389512,
},
["Delicadeza dracónica"] = {
389513,
},
["Prendedor de juramento del Vuelo Negro"] = {
389516,
},
["Salto pesado"] = {
389517,
389524,
389529,
},
["Ingenio dracónico"] = {
389519,
},
["Prendedor de juramento del Vuelo Azul"] = {
389521,
},
["Percepción dracónica"] = {
389525,
},
["Mazazo de piedra"] = {
389526,
},
["Escamas resistentes"] = {
389527,
389535,
396590,
},
["Inventiva dracónica"] = {
389530,
},
["Ráfaga de escamas"] = {
389533,
434069,
},
["Pisotón de fuego"] = {
389534,
},
["Prendedor de juramento del Vuelo Verde"] = {
389536,
},
["Escrito ardiente"] = {
389537,
390164,
390165,
390167,
390168,
396768,
},
["Kill Credit: Makko Journal Page"] = {
389538,
},
["Escrito terráneo"] = {
389540,
390170,
390172,
390183,
390190,
396784,
},
["Escrito sapiencial"] = {
389542,
390215,
390216,
390217,
390219,
396791,
},
["Escrito congelado"] = {
389543,
390242,
390243,
390244,
390246,
396816,
},
["Escrito flotante"] = {
389546,
390247,
390248,
390249,
390251,
396818,
},
["Devoción ardiente"] = {
389547,
390339,
390340,
390341,
390342,
390375,
396822,
},
["Devoción terránea"] = {
389549,
390345,
390346,
390347,
390348,
396824,
},
["Devoción sapiencial"] = {
389550,
390222,
390224,
390227,
390229,
396811,
},
["Devoción congelada"] = {
389551,
390350,
390351,
390352,
390353,
396826,
},
["RTC: PAA (DNT)"] = {
389554,
},
["Devoción flotante"] = {
389558,
390357,
390358,
390359,
390360,
396848,
},
["Hielo intenso"] = {
389560,
},
["Mordisco venenoso"] = {
389564,
},
["[DNT] Shell basket"] = {
389565,
421372,
},
["Summon Lunker - Snufflegust"] = {
389566,
},
["Flagelo inmenso"] = {
389567,
},
["Summon Lunker - Skald"] = {
389568,
},
["[DNT] Bazual Flying Knockback"] = {
389569,
},
["¡Arréalos tú!"] = {
389571,
389573,
},
["Vivirás en mi corazón"] = {
389574,
389684,
},
["Pinta generosa"] = {
389575,
389685,
},
["Trato profano"] = {
389576,
394747,
},
["Puños resonantes"] = {
389578,
391400,
},
["Sálvalos a todos"] = {
389579,
},
["Cancel Herd Yourself"] = {
389580,
},
["[DNT]Goblin Wine Visuals"] = {
389585,
},
["[DNT] Orb Visual 2"] = {
389591,
},
["[DNT] Orb Visual 3"] = {
389593,
},
["[DNT] Yuma Turns Settogosa in to a Welp"] = {
389595,
},
["Kill Credit: Stone Fragment"] = {
389596,
},
["[DNT] Stubborn Ram Zone"] = {
389598,
},
["Kill Credit: Stone Fragment from HORNSWOG"] = {
389607,
},
["Caminante abisal"] = {
389609,
389614,
},
["Auxilio aéreo"] = {
389610,
},
["Amigos pequeños"] = {
389611,
},
["Skybox Master"] = {
389622,
},
["Determinación de Sanguino"] = {
389623,
},
["Mentoría shikaar"] = {
389628,
},
["Relajación"] = {
389629,
400592,
415842,
427679,
1298312,
},
["Gula del devorador de almas"] = {
389630,
},
["Cría insignificante"] = {
389632,
},
["Charco de sopa"] = {
389635,
389642,
390128,
390150,
},
["[DNT] Drakonid Wearing Fancy Sunglasses"] = {
389639,
},
["Summon Bubbled Duckling 2 [DNT]"] = {
389646,
389647,
},
["Cubierto de sangre"] = {
389649,
395774,
},
["Domador experto"] = {
389654,
424558,
},
["Summon Bubbled Duckling 3 [DNT]"] = {
389656,
389657,
},
["Summon Bubbled Duckling 4 [DNT]"] = {
389658,
389661,
},
["Mordedura de serpiente"] = {
389660,
1288879,
1293046,
1293146,
1295838,
1295840,
1295844,
1295876,
1295905,
1305872,
1306847,
1312876,
},
["Summon Bubbled Duckling 5 [DNT]"] = {
389662,
389663,
},
["Misiles corruptos"] = {
389665,
389666,
},
["[DNT]Tina's Little Top Hat"] = {
389670,
},
["Espiral corrupta"] = {
389671,
},
["Hasta siempre, amigo"] = {
389672,
},
["Yugo aprisionador"] = {
389679,
389681,
},
["Teleport Taken Ping Summons [DNT]"] = {
389680,
},
["Loc 2 Net 1 Controller Aura [DNT]"] = {
389689,
},
["Set Fishing Net [DNT]"] = {
389690,
},
["Collect Fishing Net [DNT]"] = {
389691,
},
["Sigilos extendidos"] = {
389697,
},
["Sobrecargar depósito fundido"] = {
389700,
},
["Sobrecargar depósito endurecido"] = {
389701,
},
["Sobrecargar depósito primigenio"] = {
389702,
},
["Sobrecargar depósito titánico"] = {
389703,
},
["Sobrecargar depósito furibundo"] = {
389704,
},
["Ola abrasadora"] = {
389710,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["Cadenas de furia"] = {
389715,
},
["Machaque tremendo"] = {
389716,
},
["Crystallized Horror Spell [DNT]"] = {
389719,
},
["Pinchos calcificados"] = {
389720,
391171,
},
["Pinchos extendidos"] = {
389721,
},
["Puño de fuego vil"] = {
389724,
1265751,
1265759,
},
["Cosmetic - SitHigh and Drink Breakable (10.0 Explorers Tankard)"] = {
389730,
},
["Removedor de cristales"] = {
389731,
389735,
389739,
389740,
389742,
408430,
408432,
408433,
408436,
408437,
461178,
},
["Llamas sofocantes"] = {
389732,
},
["Canción de vida"] = {
389733,
393290,
393291,
393292,
393293,
},
["RTC: RTE (DNT)"] = {
389736,
},
["Destruir el mal"] = {
389737,
},
["Kill Credit: Watcher Log Create Item Only"] = {
389738,
},
["[DNT] Primalist Tomorrow Wave 01 Start"] = {
389744,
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
436533,
441562,
449004,
453050,
464288,
464289,
464675,
1252743,
1319262,
1319263,
1319264,
1319265,
1319266,
1319267,
1319268,
1326537,
},
["Fuerza de armas"] = {
389757,
400198,
400803,
},
["[DNT] Primalist Tomorrow Wave 02 Start"] = {
389758,
},
["[DNT] Primalist Tomorrow Wave 03 Start"] = {
389759,
},
["[DNT] Primalist Tomorrow Wave 04 Start"] = {
389760,
},
["Aflicción maléfica"] = {
389761,
389845,
},
["Ilusión: Maestría primigenia"] = {
389768,
390839,
},
["Desencantar jugador"] = {
389769,
},
["Portal to Azure Vault Boss 02"] = {
389770,
},
["Cosmetic Aura: Lasso [DNT]"] = {
389771,
1270783,
},
["[DNT] Dissolve"] = {
389772,
419119,
1314282,
},
["Portal to Azure Vault Boss 03"] = {
389773,
},
["Toque siniestro"] = {
389775,
389868,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["Activación ilusoria: fundida"] = {
389777,
},
["Tiburón escalfado"] = {
389780,
},
["Adorno ilusorio: Fuego"] = {
389782,
390951,
393457,
},
["Oscuridad total"] = {
389783,
473740,
473769,
},
["[DNT] Flying Aura"] = {
389784,
},
["Fragmento de Irideus"] = {
389785,
},
["Portal de atajo"] = {
389786,
},
["Abusar de los débiles"] = {
389788,
389806,
},
["Evento privado"] = {
389793,
389795,
392679,
392680,
},
["Sigilos precisos"] = {
389799,
389828,
},
["Start Timer [DNT]"] = {
389800,
401483,
},
["Amalgama sapiencial"] = {
389801,
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
},
["Tomo pesado"] = {
389804,
},
["Sigilo de cadenas"] = {
389807,
1214200,
1223592,
1223599,
1223621,
1223624,
1223637,
1223639,
1240890,
1240891,
1240897,
1240900,
1241210,
1245529,
},
["Instintos depredadores"] = {
389808,
},
["Sigilo de la miseria"] = {
389813,
1223443,
1223451,
1223452,
1225303,
},
["Eyección piroclástica"] = {
389814,
389825,
389826,
389829,
389830,
389851,
389854,
},
["Sigilo de maldad"] = {
389815,
389858,
389860,
390163,
},
["Disparo de fuego"] = {
389816,
389839,
},
["Soplo curativo"] = {
389817,
390896,
},
["Aliento reparador"] = {
389818,
390941,
},
["Bajo alas rojas"] = {
389820,
},
["Llevando piedra rúnica"] = {
389821,
403563,
},
["Uldaman: Push Dungeon Quest [DNT]"] = {
389822,
},
["[DNT] Hands on Hips!"] = {
389832,
},
["Cosmetic Aura: Watering Can [DNT]"] = {
389833,
394839,
},
["10.0 Dragonriding - Lithragosa Enable Passengers"] = {
389834,
},
["10.0 Dragonriding - Lithragosa Disable Passengers"] = {
389836,
},
["Kill Credit: Tuskarr Incense [DNT]"] = {
389837,
},
["Kill Credit: Fish Offering [DNT]"] = {
389838,
},
["[DNT] Dragonspawn Holding Paper - Breakable"] = {
389852,
},
["Facility Escape Door Close [DNT]"] = {
389857,
},
["Raining [DNT]"] = {
389862,
},
["Baby's Gore Burst [DNT]"] = {
389863,
},
["Ipko Spirit [DNT]"] = {
389864,
},
["Tromba de Brisaveloz"] = {
389866,
},
["Crear cebo"] = {
389867,
389986,
},
["Disparos dentados"] = {
389882,
},
["Runa flotante"] = {
389883,
389884,
389885,
},
["Fire Burst (DNT)"] = {
389888,
389891,
389892,
389893,
389894,
},
["Lava Orb Summon (DNT)"] = {
389889,
},
["Croacuerno obstruido"] = {
389895,
},
["Broken Fishing Pole Stalker Appearance [DNT]"] = {
389897,
},
["Convergencia arcana"] = {
389898,
1226260,
1232413,
1232414,
1232415,
1232590,
1232596,
1232598,
1232645,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["Desenergización de prisión titánica"] = {
389925,
},
["Orb Visual Updater [DNT]"] = {
389939,
},
["[DNT] Clap Ping"] = {
389940,
},
["Invocar añoñador (festín futuro, escalfado)"] = {
389941,
},
["[DNT] Shock Water"] = {
389944,
},
["Recovering Lost Luggage [DNT]"] = {
389945,
},
["Expulsión en arco"] = {
389951,
390295,
},
["Illusion Despawn Visual [DNT]"] = {
389955,
},
["Invocar añoñador (cangrejo)"] = {
389961,
},
["[DNT] Fetter"] = {
389974,
},
["Ignición en masa"] = {
389979,
389980,
389981,
},
["Shocking Blow [NYI]"] = {
389982,
},
["[DNT] Ambush Event Conclusion"] = {
389983,
},
["Trituración de almas"] = {
389985,
1242284,
},
["Poder primigenio"] = {
389987,
},
["[DNT] Grounding Spear"] = {
389989,
389993,
390494,
},
["[DNT] Summon Magic Broom"] = {
389990,
},
["Conocimiento y poder"] = {
389991,
},
["Alcance macabro"] = {
389992,
389996,
390097,
},
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["Furia cortante"] = {
389997,
},
["Vórtice agostador"] = {
389999,
},
["Motocicleta"] = {
390000,
},
["Ciclón de escarcha"] = {
390006,
390111,
390118,
},
["+4 en herrería"] = {
390067,
},
["Salvación universal"] = {
390105,
},
["Tormento del rabioso"] = {
390123,
},
["Cetro de espectáculo: Fuego"] = {
390124,
390149,
391196,
},
["Portal antiguo: Tramo Rusza'thar"] = {
390126,
},
["Tormento del titán"] = {
390135,
},
["Tormento del maestro del acero"] = {
390138,
},
["Tormento del señor de la guerra"] = {
390140,
},
["Cazador inquieto"] = {
390142,
390212,
},
["Embate volcánico"] = {
390151,
},
["Explosión de convergencia"] = {
390153,
390208,
390214,
},
["Golpes supurantes"] = {
390162,
},
["Maestría de pestes"] = {
390166,
},
["En Campamento Antonidas, Khadgar se reúne con Brasathal y Vientogrís"] = {
390174,
},
["[DNT] Ping Mushroom"] = {
390199,
},
["Shielding players [DNT]"] = {
390201,
},
["[DNT] Shrinking"] = {
390206,
},
["Activate Vault Rune [DNT]"] = {
390209,
},
["Sobrecarga de sangre"] = {
390211,
},
["Garras congelantes"] = {
390223,
},
["Invocaciones arcanas"] = {
390233,
},
["Cetro de espectáculo: Hielo"] = {
390235,
390273,
391197,
},
["Explosión de vísceras"] = {
390236,
1247379,
1280645,
},
["Plantar champiñón"] = {
390237,
},
["Inactive Vault Rune [DNT]"] = {
390238,
},
["Entrenamiento de águila"] = {
390240,
390250,
},
["Materia fúngica"] = {
390252,
},
["[DNT] Zorig goes home"] = {
390254,
},
["Trigger Explosives (DNT)"] = {
390257,
392616,
},
["Comandante de los muertos"] = {
390259,
390260,
390264,
},
["Tiempos de la carrera de dracoequitación"] = {
390261,
390429,
},
["Espiral de devastación"] = {
390270,
390271,
},
["Contagio nauseabundo"] = {
390279,
},
["Elevarse mejorado"] = {
390280,
390356,
390877,
390878,
392564,
},
["Descansando con tu águila"] = {
390281,
390282,
},
["Bubbled Duckling Weekly Blocker [DNT]"] = {
390284,
},
["Descansando con tu halcón"] = {
390285,
},
["Surgimiento de agua"] = {
390293,
441746,
},
["Forma reductora"] = {
390300,
},
["Endurecimiento de escamas"] = {
390301,
397516,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Disyunción arcana"] = {
390305,
},
["Schedule Mail [DNT]"] = {
390307,
},
["Géiseres gélidos"] = {
390323,
390327,
390328,
390331,
390332,
390333,
390334,
},
["Bird Intro Conversation"] = {
390325,
},
["Baño gélido"] = {
390326,
},
["Artificiero Manivela"] = {
390349,
},
["Brisa compañera"] = {
390363,
390391,
390395,
},
["[DNT] Apply Override"] = {
390369,
390477,
390729,
390733,
390737,
390741,
},
["Estabilización de arcana"] = {
390372,
390728,
390732,
390736,
390740,
},
["Sacudir frasco"] = {
390374,
390478,
390503,
390726,
390727,
390730,
390734,
390738,
390742,
441961,
},
["Placeholder Talent"] = {
390376,
},
["Potenciador de elevación autorizado"] = {
390379,
},
["[DNT] Titan Holographic Memory"] = {
390383,
397542,
},
["Fragmento de orbe ancestral"] = {
390384,
390461,
390462,
},
["Furia de los Aspectos"] = {
390386,
397744,
431286,
},
["Cancel Drink Auras [DNT]"] = {
390387,
},
["Sobrecargar hierba elemental"] = {
390392,
},
["Water Funnel [DNT]"] = {
390394,
},
["Energía de portal"] = {
390396,
},
["Channel: Elemental Beam [DNT]"] = {
390402,
},
["10.0 Explorers - Ch1Q6 - NPCs Move for Ch2"] = {
390405,
},
["Disipar conducto"] = {
390409,
},
["Descomposición controlada"] = {
390418,
},
["Artefacto titánico restaurado"] = {
390420,
},
["Aniquilación glacial"] = {
390422,
390424,
390425,
390431,
390432,
390433,
394466,
394468,
394469,
394471,
394472,
394474,
},
["Pétalos gélidos"] = {
390423,
},
["10.0. Blues flying to Thladrazsuz (YGR) [DNT]"] = {
390426,
},
["A todo o nada"] = {
390428,
},
["Piel muy cómoda"] = {
390444,
},
["Begin Misty Vale Stage 2 Quests"] = {
390445,
},
["Nuevo amigo"] = {
390446,
397178,
},
["Hall of Aspects Quest Accept Ping"] = {
390447,
},
["Activación completa"] = {
390448,
},
["Spray Water [DNT]"] = {
390452,
1219703,
},
["Pilón de pieles cómodas"] = {
390453,
},
["Escudo titánico"] = {
390454,
},
["Conversation: Zeppelin Master [DNT]"] = {
390455,
},
["Holding Crab [DNT]"] = {
390456,
},
["Velocidad titánica"] = {
390457,
},
["Domatorrentes"] = {
390458,
390459,
390517,
},
["Caparazón del clamatorrentes"] = {
390460,
390497,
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
["Garras glaciales"] = {
390469,
390470,
394479,
},
["Marca del Ártico"] = {
390471,
390472,
},
["Afluencia helada"] = {
390473,
},
["Add Vigor [DNT]"] = {
390475,
},
["Portal antiguo: Observatorio Cimacielo"] = {
390491,
},
["Potenciación de cobalto"] = {
390493,
},
["Venderthvan Name Override [DNT]"] = {
390495,
},
["Portal antiguo: Vakthros"] = {
390498,
},
["Portal antiguo: Algeth'era"] = {
390504,
},
["Marchitamiento y descomposición"] = {
390508,
},
["[DNT] Entrance RP Convo"] = {
390510,
},
["Ascenso azur"] = {
390516,
390618,
390621,
},
["Kill Credit: Watcher Log Collected + Create Item ALT"] = {
390519,
},
["[DNT] Hold Nezzie"] = {
390520,
},
["Portal antiguo: Periferia de los Eones"] = {
390522,
},
["Martillo de reprensión"] = {
390523,
405397,
},
["Destello caliente"] = {
390533,
},
["Clamatorrentes"] = {
390540,
},
["Impulso de avance destacado"] = {
390550,
},
["Ascenso al cielo destacado"] = {
390555,
},
["[DNT] Tremors - Targeting"] = {
390556,
},
["Tromba fluvial"] = {
390560,
391737,
},
["Mirada de Diurna"] = {
390561,
390569,
},
["Pet Saver Area Trigger"] = {
390562,
},
["La Guarida de la Nidada"] = {
390573,
394212,
},
["Llevar lanza"] = {
390574,
},
["Paladin Hotfix Test A"] = {
390575,
390629,
},
["Paladin Hotfix Test B"] = {
390576,
390630,
},
["Exit Wrathion Check"] = {
390582,
},
["Cortatroncos"] = {
390583,
391736,
},
["Equipar lanza"] = {
390585,
},
["Llevar escudo"] = {
390590,
},
["Piedra de ritual de monarca"] = {
390592,
390638,
390643,
390646,
390652,
390764,
390827,
390828,
390829,
390830,
390862,
390863,
390866,
390867,
390884,
390886,
390887,
390890,
},
["[DNT] Humanoid Holding Paper"] = {
390594,
},
["Capullo de telarañas"] = {
390609,
390791,
},
["Overload - Decay (DNT)"] = {
390611,
},
["Frenesí de huesos"] = {
390613,
390624,
390805,
390819,
390836,
},
["Luz entre las sombras"] = {
390615,
390617,
},
["Rapsodia"] = {
390622,
390636,
425500,
},
["Llamado a la acción"] = {
390623,
},
["Domesticación de nutruks"] = {
390631,
},
["Purificar mejorado"] = {
390632,
},
["Alarido sísmico"] = {
390633,
396646,
},
["Grant +1 Currency: Renown 8"] = {
390634,
},
["Lluvia de destrucción"] = {
390635,
390639,
390647,
390683,
390688,
1297093,
1297102,
1297104,
1297105,
1297107,
1297118,
},
["Archivo Azur: Brasathal y Telash se encuentran con Sindragosa"] = {
390637,
},
["Facción azur"] = {
390640,
},
["Fuegos artificiales azur"] = {
390641,
},
["Puño monolítico"] = {
390644,
394443,
396317,
428047,
},
["Grant +1 Currency: Renown 10"] = {
390645,
},
["Remove Pepper Override Spell [DNT]"] = {
390648,
},
["Tierra resurgente"] = {
390650,
390653,
},
["Cristal inestable"] = {
390654,
},
["Bendición de la tortuga de piedra"] = {
390655,
},
["Grant +1 Currency: Renown 13"] = {
390656,
},
["Unstable Crystal (DNT)"] = {
390657,
},
["Grant +1 Currency: Renown 15"] = {
390658,
},
["Grant +1 Currency: Renown 17"] = {
390659,
},
["Arcana explosiva"] = {
390660,
},
["In Fishing Hole: Roaring Dragonsprings [DNT]"] = {
390662,
},
["In Fishing Hole: Tyrhold [DNT]"] = {
390663,
},
["In Fishing Hole: Burning Ascent [DNT]"] = {
390664,
},
["Grant +1 Currency: Renown 20"] = {
390665,
},
["Grant +1 Currency: Renown 23"] = {
390666,
},
["Desvanecerse mejorado"] = {
390670,
},
["Escombros monolíticos"] = {
390672,
390673,
394446,
394448,
396318,
396320,
428061,
428063,
},
["Caza tectónica"] = {
390678,
390679,
390680,
390681,
390801,
394430,
394431,
394432,
394433,
394434,
},
["Pupila brillante"] = {
390684,
},
["Castigo doloroso"] = {
390686,
},
["Chispa volátil"] = {
390690,
},
["Loc 2 Net 2 Controller Aura [DNT]"] = {
390694,
},
["Loc 3 Net 1 Controller Aura [DNT]"] = {
390695,
},
["Loc 3 Net 2 Controller Aura [DNT]"] = {
390698,
},
["Loc 4 Net 1 Controller Aura [DNT]"] = {
390699,
},
["Loc 4 Net 2 Controller Aura [DNT]"] = {
390700,
},
["Loc 5 Net 1 Controller Aura [DNT]"] = {
390701,
},
["Loc 5 Net 2 Controller Aura [DNT]"] = {
390702,
},
["Tallo carnoso"] = {
390703,
},
["Hidrosemilla vital"] = {
390704,
},
["Equilibrio crepuscular"] = {
390705,
390706,
390707,
},
["Falla flamígera"] = {
390715,
390717,
394832,
},
["Tarasek flamascama"] = {
390716,
},
["Red adicional - Termas de los Dragones Rugientes"] = {
390723,
},
["Overload - Frozen (DNT)"] = {
390748,
},
["Overload - Frigid (DNT)"] = {
390751,
390754,
390768,
390769,
},
["Escarcha sobrecargada"] = {
390758,
},
["Turtle's Ritual Stone Earth Check"] = {
390762,
},
["Energía atronadora"] = {
390763,
390817,
},
["Aplastamiento de mamut"] = {
390766,
},
["Recuperación bendita"] = {
390767,
390771,
},
["Invocador del vacío"] = {
390770,
391218,
},
["Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390773,
},
["[DNT] Teleport to Camp Aylaag A"] = {
390774,
},
["[DNT] Teleport to Camp Aylaag B"] = {
390775,
},
["[DNT] Teleport to Camp Aylaag C"] = {
390776,
},
["Archivos Azur: Sindragosa y Telash discuten"] = {
390779,
},
["Caparazón de tortuga primigenia"] = {
390785,
},
["Escupitajo eléctrico"] = {
390788,
},
["Invocar añoñador - Oso de hielo primigenio"] = {
390789,
},
["10.0 Unique - Azure Span - Tuskarr - Triggered - Elite - Ice Bear (PN)"] = {
390793,
},
["Cancel Aura - Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390795,
},
["Primal Avatar Cosmetic"] = {
390796,
},
["[DNT] Summon Spiderlings"] = {
390797,
390803,
456121,
463812,
},
["Destruir objeto de misión: Reconocimiento 8"] = {
390799,
},
["Embestido"] = {
390804,
},
["Destruir objeto de misión: Reconocimiento 10"] = {
390807,
},
["Sangre ígnea volátil"] = {
390808,
392997,
},
["Destruir objeto de misión: Reconocimiento 13"] = {
390810,
},
["Destruir objeto de misión: Reconocimiento 15"] = {
390812,
},
["Destruir objeto de misión: Reconocimiento 17"] = {
390813,
},
["Destruir objeto de misión: Reconocimiento 20"] = {
390814,
},
["Destroy Quest Item: Renown 23"] = {
390815,
},
["Anim Replace [DNT]"] = {
390816,
1239425,
},
["Create Imitation Crab [DNT]"] = {
390820,
},
["Abalanzarse con poder"] = {
390821,
390822,
391733,
},
["Vara de draconio con runas"] = {
390823,
},
["Overload - Windswept (DNT)"] = {
390824,
390841,
390843,
},
["Vara de khaz'gorita rúnica"] = {
390825,
},
["Purgación"] = {
390832,
390844,
},
["Turtle's Ritual Stone Fire Check"] = {
390833,
},
["Desgarro primigenio"] = {
390834,
391734,
},
["Bendición de la tortuga de llamas"] = {
390835,
},
["Ira de tortuga primigenia"] = {
390838,
},
["Veneno de tenaza"] = {
390840,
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
["Vara de desencantamiento de Khadgar"] = {
390855,
},
["Esporas vigorizantes"] = {
390856,
415252,
415375,
415377,
415383,
},
["[DNT] Drake Grotto WQ - 1 - Kill Credit"] = {
390857,
},
["Invocar añoñador - Elemental de agua primigenio"] = {
390858,
},
["Event Ping [DNT]"] = {
390859,
},
["Llevado por el viento"] = {
390860,
},
["Aluvión alado"] = {
390861,
466820,
466840,
},
["Turtle's Ritual Stone Water Check"] = {
390868,
},
["Bendición de la tortuga marina"] = {
390869,
},
["Dance! [DNT]"] = {
390870,
390871,
390901,
},
["Pinzas podridas"] = {
390873,
390940,
},
["Abriendo cartera"] = {
390875,
},
["Deslizadores acuáticos de Iskaara"] = {
390876,
},
["Coro curativo"] = {
390881,
390885,
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["Vigorización elemental"] = {
390891,
},
["Aliento de forja"] = {
390892,
390897,
},
["Burbujas de jabón"] = {
390894,
},
["Turtle's Ritual Stone Wind Check"] = {
390898,
},
["Bendición de la tortuga de viento"] = {
390899,
},
["Arrojar ramo"] = {
390907,
427700,
},
["Carga persistente"] = {
390911,
},
["Semillas de detonación"] = {
390912,
390915,
},
["Salva aberrante"] = {
390916,
390922,
390923,
390924,
392135,
395654,
},
["Toque de tortuga primigenia"] = {
390917,
},
["Detonación de semilla"] = {
390918,
454312,
},
["Ráfaga electrificante"] = {
390920,
390921,
397341,
},
["Invocar sabueso cinéreo 2"] = {
390928,
390931,
},
["Invocar sabueso cinéreo 3"] = {
390929,
},
["Garras ventosas"] = {
390930,
},
["Escupitajo resbaladizo"] = {
390934,
391740,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
},
["Deseo de tortuga primigenia"] = {
390936,
},
["[DNT] Watergliders - Override Button"] = {
390937,
},
["Invocar añoñador (Próximo festín)"] = {
390939,
},
["Picadura fugaz"] = {
390942,
390944,
},
["Cataclismo eléctrico"] = {
390943,
390957,
390958,
390959,
390960,
390963,
390965,
391036,
},
["[DNT] Carefree Drakerider Rider"] = {
390945,
},
["Frozen Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
390946,
},
["Dragonriding: Reset [DNT]"] = {
390950,
},
["Gestión de crisis"] = {
390954,
},
["[DNT] Cancel Spells - Eclipse Lake WQ 02"] = {
390966,
},
["Ecos prismáticos"] = {
390967,
},
["Frenesí famélico"] = {
390968,
},
["Break Chains (DNT)"] = {
390973,
},
["Invocación primigenia"] = {
390975,
390986,
391075,
391076,
391122,
},
["Reticle [DNT]"] = {
390976,
},
["Rezos de los virtuosos"] = {
390977,
},
["Pontífice"] = {
390980,
390989,
},
["[DNT] Cancel Net - Eclipse Lake WQ 02"] = {
390985,
},
["Tierra devastadora"] = {
390990,
390997,
},
["Voz de armonía"] = {
390994,
},
["RTC [DAO] Dracthyr Arrive at Orgrimmar [DNT]"] = {
390998,
},
["RTC [DAS] - Dracthyr Arrive at Stormwind [DNT]"] = {
390999,
},
["Invocar descompositos"] = {
391002,
391003,
},
["Fixate Demon Creator"] = {
391004,
},
["Negativa a morir"] = {
391006,
},
["Mensaje urgente de Heraldo"] = {
391008,
},
["Maintain Aura: Herald Flaps [DNT]"] = {
391009,
},
["Corsario"] = {
391012,
},
["Torrente gélido"] = {
391019,
391020,
391021,
391022,
395873,
},
["Arcana algo estabilizada"] = {
391023,
391025,
},
["Orbe de arcana"] = {
391024,
},
["Barrera nubormenta"] = {
391031,
},
["Garras primigenias"] = {
391037,
393617,
},
["Ventisca localizada"] = {
391038,
},
["Atmósfera convergente"] = {
391039,
391040,
},
["Channel: Earth Orb [DNT]"] = {
391041,
},
["Piedra de hogar de sabio de los vientos ohn'ir"] = {
391042,
},
["Giratajos"] = {
391043,
391044,
},
["Sangrado espantoso"] = {
391045,
},
["Pistola"] = {
391046,
391819,
},
["Fiesta colmillar dichosa"] = {
391048,
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Escudo de tormenta tempestuosa"] = {
391050,
391130,
1306373,
1306375,
1310355,
1310361,
1310363,
1311769,
},
["Anillo de la Tierra"] = {
391051,
},
["Fiesta de pesca colmillar dichosa"] = {
391052,
391053,
391059,
391060,
391061,
391062,
391063,
391064,
391065,
},
["Domador de bestias"] = {
391080,
391349,
401913,
401924,
},
["Brote protector"] = {
391081,
},
["Fragmented Memory Missile [DNT]"] = {
391087,
},
["Refinar hierbas - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
391088,
438811,
},
["Refinar hierbas - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
391089,
438812,
},
["Selección de daño"] = {
391096,
418124,
},
["Empalamiento perforador"] = {
391098,
391788,
},
["Evangelización oscura"] = {
391099,
},
["Evitar selección"] = {
391100,
},
["Empujar bola de nieve"] = {
391103,
},
["Presencia siniestra"] = {
391107,
445268,
445275,
473206,
1258804,
1288624,
1288635,
},
["Cancel Axe [DNT]"] = {
391108,
},
["Duroz Axe Stalker Appearance 2 [DNT]"] = {
391111,
},
["Vientos punzantes"] = {
391113,
391114,
391116,
391741,
},
["Protección de los dragones caídos"] = {
391117,
392255,
},
["Aliento frioarcano"] = {
391118,
391120,
},
["[DNT] Snowball Size"] = {
391119,
},
["Cutting Winds [DNT]"] = {
391121,
},
["Sombras penetrantes"] = {
391125,
391128,
1316791,
1316802,
1316803,
1316804,
1316805,
},
["Arañazo doble"] = {
391700,
},
["Conversation Aura: Talk/Cheer/Laugh [DNT]"] = {
391126,
},
["Conversation Aura: Talk/Laugh [DNT]"] = {
391127,
},
["[DNT] Area Aura - Drake Grotto"] = {
391131,
},
["Invocación suprema"] = {
391132,
},
["Fish Bolts Away (cosmetic)"] = {
391135,
},
["Embate de hombro"] = {
391136,
391143,
436652,
},
["[DNT] Centaur Chef's Hat"] = {
391139,
},
["Fish Bolts Away (cosmetic, lava)"] = {
391141,
},
["Dechado del zelote"] = {
391142,
},
["[DNT] Dryad Waiter"] = {
391145,
},
["[DNT] Destroy Snowball"] = {
391146,
391342,
},
["Nidada de huevos obsidiana"] = {
391148,
391155,
395437,
},
["[DNT] Tremor"] = {
391149,
391150,
},
["Mente maestra"] = {
391151,
},
["[DNT] Free Guard - Ping"] = {
391153,
},
["Alivio sagrado"] = {
391154,
391156,
},
["Bola rodante"] = {
391157,
391360,
},
["Cría obsidiana"] = {
391162,
391163,
391164,
391167,
391168,
391169,
391317,
391332,
391334,
395439,
},
["Bisquius Visual [DNT]"] = {
391170,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["Rabia: Corazón del león"] = {
391174,
},
["Cosmetic - Hold Meat"] = {
391175,
},
["Varita de crispacorteza encantada"] = {
391176,
},
["Salva de llama ancestral"] = {
391177,
391180,
391182,
},
["Antorcha de despertar primigenio"] = {
391179,
},
["Landing RTC Blocker Aura [DNT]"] = {
391181,
},
["[DNT] Area Painting Aura - Rebellious Cliffs"] = {
391183,
},
["Landing RTC Blocker Aura Cancel [DNT]"] = {
391184,
},
["Extracto de invocación primigenia"] = {
391185,
},
["Llama de cría"] = {
391193,
395315,
411735,
},
["Hervir"] = {
391195,
},
["Transformación de huevo obsidiana"] = {
391199,
391201,
},
["Rupturas sísmicas"] = {
391204,
391206,
391217,
391220,
467066,
},
["[DNT] Icy Boulder"] = {
391207,
},
["Rezos revitalizantes"] = {
391208,
},
["Marcar cría obsidiana"] = {
391210,
391211,
391212,
},
["[DNT] Storms - Not Valid For Storms"] = {
391219,
},
["Armonizar con Aguasbajas"] = {
391222,
},
["Seated (Med Chair) Talk>Talk [DNT]"] = {
391224,
},
["Conversation Aura: Seated Talk/Exclamation [DNT]"] = {
391225,
},
["Begin Ritual Position [DNT]"] = {
391227,
},
["Toque enloquecedor"] = {
391228,
391232,
},
["Exclamation>Yes (Seated Med Chair) [DNT]"] = {
391229,
},
["Cólera de Tarjin"] = {
391231,
},
["Servicio divino"] = {
391233,
},
["Dispositivo de inmortalidad limitada"] = {
391239,
},
["Inmortalidad limitada"] = {
391241,
397013,
},
["Cargado con suministros"] = {
391245,
},
["Find Supply Laden Humanoids (DNT)"] = {
391248,
},
["Roll For Supply Laden (DNT)"] = {
391249,
391250,
391258,
391259,
},
["Máquina de Tyr electrificada"] = {
391252,
},
["Robustas"] = {
391254,
},
["Find Supply Laden Beasts  (DNT)"] = {
391256,
},
["Segadora"] = {
391260,
436749,
436757,
436759,
436762,
1245040,
1245041,
1245042,
1245043,
1250845,
1250846,
1250847,
1250848,
},
["Throw Orb [DNT]"] = {
391262,
},
["Ice Hole Freezing [DND]"] = {
391263,
},
["Herido 30%"] = {
391266,
},
["Punición de tierra"] = {
391268,
391269,
},
["Reflejos perfeccionados"] = {
391271,
1271964,
},
["Tempestad frígida"] = {
391272,
391376,
391425,
},
["Hoja acelerada"] = {
391275,
},
["Generic - Scale NPC by 70%"] = {
391276,
},
["[DNT] Snowman!"] = {
391277,
},
["Dracthyr Starting Experience - Stormwind Gate Scene Cancel [DNT]"] = {
391278,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene Cancel [DNT]"] = {
391279,
},
["Espíritus atormentados"] = {
391284,
},
["Armadura golpeada por el trueno"] = {
391285,
},
["Riesgo resbaladizo"] = {
391287,
},
["Dolor por la muerte"] = {
391288,
391371,
},
["Ofrenda de Merithra"] = {
391289,
},
["Chamuscado por crías"] = {
391292,
391533,
411734,
},
["Zarpa de alteración temporal"] = {
391293,
},
["Sombras dominadas"] = {
391296,
},
["Catarsis"] = {
391297,
391314,
391321,
405029,
},
["Fragmentación cristalina"] = {
391302,
},
["Fragmentación elemental"] = {
391304,
},
["Radiación infundida"] = {
391306,
391592,
396351,
396412,
396538,
},
["Aparición cercana de Cathan"] = {
391307,
},
["Envuelto en envolturas"] = {
391312,
},
["Reacción explosiva"] = {
391322,
396365,
},
["Nokhudon Proving Grounds VO Cooldown Aura Player Death"] = {
391325,
},
["Salva sísmica"] = {
391326,
391328,
391329,
391333,
391856,
391858,
391859,
},
["Camp Antonidas Primalist Attack Teleport"] = {
391335,
},
["Lanzamiento inverso"] = {
391336,
412385,
},
["Renovar potenciado"] = {
391339,
430538,
},
["Llamar cría obsidiana"] = {
391340,
},
["Ráfaga poderosa"] = {
391341,
},
["The Boulder[DNT]"] = {
391343,
},
["[DNT] Snowball Periodic Scale"] = {
391344,
},
["La Roca"] = {
391346,
391350,
391666,
391670,
391678,
391684,
391742,
},
["Destripar y desgarrar"] = {
391347,
468633,
1214614,
1231388,
1240436,
1287650,
},
["Side Platform Knockback Target"] = {
391351,
},
["Receiving Fallingwater Boon Cancel"] = {
391352,
},
["Impactado"] = {
391353,
431283,
},
["Mensaje desde los maruuk"] = {
391357,
},
["Maintain Aura: Hunting Bird [DNT]"] = {
391358,
},
["[test] Fire Breath RTPC"] = {
391361,
},
["Mensaje de Iskaara"] = {
391365,
},
["Maintain Aura: Rowie [DNT]"] = {
391366,
},
["Camouflage Visual"] = {
391372,
},
["Apply Button for Creating the Spark"] = {
391373,
},
["[DNT] Conditioned Shiny Visual"] = {
391375,
391377,
391379,
},
["Tiempos desesperados"] = {
391381,
},
["Suelas endurecidas"] = {
391383,
},
["Pira magmática"] = {
391384,
},
["Desgarro fundido"] = {
391385,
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
["Weapon Visual Kolgar 2 [DNT]"] = {
391394,
},
["Corazón vil errático"] = {
391397,
},
["Ojos amenazantes"] = {
391398,
},
["Oleada de demencia"] = {
391399,
409129,
},
["Tortura mental: demencia"] = {
391401,
391403,
},
["Cubierto de descomposición"] = {
391404,
391463,
},
["Kolgar Conditional Transform [DNT]"] = {
391405,
},
["Hochenblume"] = {
391406,
},
["[test] Empowered Spells RTPC v2"] = {
391408,
},
["Armonía de fuego de jade"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
},
["Yugo del mar"] = {
391414,
461781,
},
["Hochenblume exuberante"] = {
391415,
},
["[DNT] Salute!"] = {
391416,
1316701,
},
["Movimiento del océano"] = {
391417,
391426,
391744,
461784,
},
["Loreweaver's Shield TBD"] = {
391420,
},
["Ocean's Motion[DNT]"] = {
391422,
},
["Hochenblume ventobarrida"] = {
391431,
},
["Saxifraga"] = {
391441,
},
["[DNT] Gelikyr Overlook Ice Beam"] = {
391442,
},
["Wrath of the Sea[DNT]"] = {
391443,
391573,
461801,
},
["Amapola de burbujas"] = {
391444,
},
["Ira del mar"] = {
391445,
391449,
461785,
461789,
},
["Crispacorteza"] = {
391447,
},
["Pick Renown Quest Giver Maintain Aura [DNT]"] = {
391448,
},
["Carta invocada"] = {
391451,
},
["Limpiapaladares"] = {
391453,
},
["Wrath of the Sea [DNT]"] = {
391455,
391456,
391462,
391464,
391465,
391466,
391467,
391468,
391469,
391478,
391483,
391484,
391486,
391487,
391490,
391494,
391569,
},
["Potenciación de lava"] = {
391457,
403235,
},
["Suelo sanguíneo"] = {
391458,
391459,
},
["Hochenblume gélida"] = {
391460,
},
["Cristal ligeramente glacial"] = {
391461,
},
["Esporas purificadoras"] = {
391471,
391577,
414883,
414884,
},
["Fabricación de equipo de pesca de Tavio"] = {
391473,
},
["Area Trigger Death Count TEST"] = {
391474,
},
["Inhalación obsidiana"] = {
391482,
},
["Cancel Maintain Auras [DNT]"] = {
391485,
1279784,
},
["Polvo reactivo"] = {
391488,
391570,
},
["Obsidian Inhale Trigger"] = {
391489,
},
["Embate escabroso"] = {
391491,
},
["Hochenblume en descomposición"] = {
391492,
},
["Mena humeante"] = {
391493,
},
["Hochenblume titánica"] = {
391496,
},
["Diversión de cría"] = {
391497,
411736,
},
["Hochenblume furibunda"] = {
391498,
},
["Saxifraga furibunda"] = {
391499,
},
["Saxifraga en descomposición"] = {
391500,
},
["Saxifraga gélida"] = {
391501,
},
["Saxifraga exuberante"] = {
391502,
},
["Saxifraga titánica"] = {
391503,
},
["Saxifraga ventobarrida"] = {
391504,
},
["Amapola de burbujas furibunda"] = {
391505,
},
["Crispacorteza furibunda"] = {
391506,
},
["Amapola de burbujas en descomposición"] = {
391507,
},
["Crispacorteza en descomposición"] = {
391508,
},
["Amapola de burbujas gélida"] = {
391509,
},
["Crispacorteza gélida"] = {
391510,
},
["Amapola de burbujas exuberante"] = {
391511,
},
["Crispacorteza exuberante"] = {
391512,
},
["Amapola de burbujas titánica"] = {
391513,
},
["Crispacorteza titánica"] = {
391514,
},
["Amapolas de burbujas ventobarridas"] = {
391515,
},
["Crispacorteza ventobarrida"] = {
391516,
},
["Guepardo cazador"] = {
391522,
391575,
},
["Guepardo huidizo"] = {
391523,
391579,
391580,
},
["Annoying Protowhelp: Target Selector [DNT]"] = {
391524,
},
["Fauce enorme de Algeti"] = {
391525,
},
["Protocría molesta"] = {
391526,
},
["Camuflaje superior"] = {
391529,
},
["Fire Breath: Target Selector [DNT]"] = {
391530,
417199,
},
["Cortar mano"] = {
391531,
},
["Emboscada encubierta"] = {
391532,
},
["Reponiendo trampa"] = {
391536,
},
["Guía de Ashamane"] = {
391538,
391548,
421440,
421442,
1244546,
},
["Erupción de veneno"] = {
391539,
391611,
391617,
},
["[DNT] [IGC] Return to the Seat of the Aspects"] = {
391543,
},
["Marcha de la oscuridad"] = {
391546,
391547,
},
["Sobrecargar hierba titánica"] = {
391557,
},
["Sobrecargar hierba furibunda"] = {
391558,
},
["Sobrecargar hierba ventobarrida"] = {
391560,
},
["Sobrecargar hierba frígida"] = {
391562,
},
["Fishing (Tuskarr Pole + Giant Bobber) [DNT]"] = {
391563,
},
["Sobrecargar hierba descompuesta"] = {
391564,
},
["Escalofrío insidioso"] = {
391566,
391568,
},
["Alienación"] = {
391567,
},
["Resguardo penumbroso"] = {
391571,
},
["Tintura dracónica"] = {
391574,
391662,
},
["Aura de amenaza reducida"] = {
391576,
},
["Trigger Self and Summons 6"] = {
391578,
},
["[DNT] RP Combat aura - periodic"] = {
391583,
},
["Desaparición de hielo"] = {
391587,
},
["Lit [DNT]"] = {
391588,
},
["Costillar al carbón"] = {
391589,
},
["Porter asada"] = {
391590,
},
["Té de hojaplata y limón"] = {
391594,
411178,
},
["Té de flor de ceniza y canela"] = {
391596,
},
["Huevo rubí en eclosión"] = {
391597,
391604,
391606,
391607,
394417,
394418,
394419,
394421,
394422,
},
["[DNT] Start PT Chest Scenario"] = {
391598,
},
["[DNT] Spawn PT Lootable Chest"] = {
391601,
},
["Tarta de bayas de Aruunem"] = {
391603,
},
["Disfraz de centauro barato"] = {
391605,
391608,
},
["Crear infusión primigenia concentrada"] = {
391609,
},
["Vientos inmovilizadores"] = {
391610,
},
["Estática acumulada"] = {
391612,
},
["Moho trepador"] = {
391613,
},
["Brocheta de cosecha del Espolón"] = {
391615,
},
["Ensalada soñada druídica"] = {
391618,
412533,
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
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["Arcavino añejo raro"] = {
391624,
},
["Aliento de sombra"] = {
391625,
},
["Siluro caramelizado del capitán"] = {
391626,
},
["Patada en el polvo"] = {
391627,
},
["Cóctel de gamba mantis"] = {
391628,
},
["KC: Campfire [DNT]"] = {
391630,
},
["Leche de cabra de Venrik"] = {
391635,
412535,
},
["[DNT] Dust Kick-up Passenger"] = {
391636,
},
["Esencia de la sombra de Solethus"] = {
391637,
},
["[DNT] Cancel Dust Kick-up Passenger"] = {
391638,
},
["Amenaza para todos los jugadores"] = {
391639,
},
["[DNT] Start PT Timer"] = {
391640,
},
["Fideos de niebla marina asados"] = {
391641,
},
["Burrito de emperador frito"] = {
391643,
},
["Frostbite's KC: Campfire Catch Up Aura [DNT]"] = {
391644,
},
["Pimientos rellenos con queso roquefort"] = {
391645,
412536,
},
["Channel: Red Magic [DNT]"] = {
391646,
},
["Channel: Red Magic Enchant [DNT]"] = {
391647,
},
["Lanzabalas"] = {
391648,
},
["Bombas pegajosas"] = {
391650,
404439,
404442,
1262384,
1321570,
},
["Disparo veloz"] = {
391651,
},
["Portal antiguo: Santuario Umbrío"] = {
391652,
},
["Pastel de poma picante"] = {
391653,
412537,
},
["Channel: Red Magic - Moving [DNT]"] = {
391654,
},
["[DNT] Elemental Spawn"] = {
391655,
394534,
},
["Delicia de panna cotta de ñipa"] = {
391657,
},
["Recogiendo Tintura dracónica"] = {
391658,
},
["Flujo de hielo"] = {
391659,
},
["Estalagmita"] = {
391660,
},
["Channel: Carry Bookstack [DNT]"] = {
391661,
391663,
},
["Espresso especial de Moira"] = {
391664,
},
["[DNT] Squish Bug"] = {
391665,
},
["Arrojar Tintura dracónica"] = {
391667,
},
["Suministros corrompidos"] = {
391672,
391674,
},
["Won't Light Until RP Is Done [DNT]"] = {
391675,
},
["Destroy Foci (DNT)"] = {
391676,
},
["Mutación dracónica"] = {
391677,
},
["Brújula embrujada"] = {
391679,
},
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["Poderío obsidiana"] = {
391681,
},
["Crear Infusión primigenia"] = {
391682,
},
["Eating Fish [DNT]"] = {
391687,
},
["Elimina 1 p. de energía de portal"] = {
391692,
},
["Bandeja de quesos taladorianos finos"] = {
391693,
412534,
},
["Purgar entradas"] = {
391694,
391699,
},
["Corriente letal"] = {
391696,
391711,
411001,
413562,
},
["[DNT] Self Healing Aura"] = {
391698,
},
["Fire Wall Protection (DNT)"] = {
391701,
},
["Gryphon Goggles & Engineering Gear [DNT]"] = {
391708,
},
["Ferocidad desenfrenada"] = {
391709,
391710,
},
["Sostener carta de Hearthstone"] = {
391712,
},
["Channel: Look Through Spyglass (Gnome Female) [DNT]"] = {
391721,
},
["Cristal un poco glacial"] = {
391728,
},
["Cristal moderadamente glacial"] = {
391729,
},
["Cristal muy glacial"] = {
391730,
},
["Golpe de tifón"] = {
391732,
400355,
},
["Kill Credit: Watcher Log Collected + Create Item - OG"] = {
391745,
},
["Kill Credit: Watcher Log Collected Credit Only"] = {
391746,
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
["Maldición del tesoro dracónico"] = {
391762,
},
["Extracto titánico"] = {
391763,
},
["Extracto titánico magenta"] = {
391764,
},
["Caparazón de magma"] = {
391765,
419546,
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
["La erupción del dragón"] = {
391769,
391770,
391771,
391772,
391773,
392540,
},
["¿Qué huele tan bien? ¿Eres tú?"] = {
391775,
},
["Ropero de capas infinitas"] = {
391776,
391777,
391789,
392003,
},
["[DNT] Flag Tracking Quest: Garden Party - 0X - Start"] = {
391778,
},
["[DNT] Flag Tracking Quest: Garden Party - XX - End"] = {
391779,
},
["Armario de capas de Wrathion"] = {
391780,
},
["Abrir heridas abiertas"] = {
391785,
391786,
},
["[DNT] Fish Food"] = {
391787,
},
["Pisadas sísmicas"] = {
391790,
391794,
391795,
391801,
391820,
391826,
391827,
391829,
391830,
393340,
},
["Capa de grulla fabulosa"] = {
391796,
},
["Dragonwhelp Wear Hat: Witch [DNT]"] = {
391797,
},
["Cetro de espectáculo: Aire"] = {
391806,
393353,
393356,
},
["Cetro de espectáculo: Tierra"] = {
391807,
393369,
393370,
},
["Cetro de espectáculo: Orden"] = {
391808,
393373,
393375,
},
["Adorno ilusorio: Escarcha"] = {
391809,
393410,
},
["Adorno ilusorio: Aire"] = {
391810,
393415,
},
["Adorno ilusorio: Tierra"] = {
391811,
393422,
},
["Adorno ilusorio: Orden"] = {
391812,
393440,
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
["Réplica de sudario de determinación"] = {
391822,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Réplica de Xing-Ho, Aliento de Yu'lon"] = {
391831,
},
["Velocidraco vendaval: Armadura plata y azul"] = {
391832,
},
["Draco de las Tierras Altas: Armadura plata y azul"] = {
391834,
},
["Xing-Ho, Aliento de Yu'lon"] = {
391835,
391843,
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
["Réplica de Jina-Kang, Amabilidad de Chi-Ji"] = {
391847,
},
["Velocidraco vendaval: Armadura naranja de acero"] = {
391848,
},
["Jing-Kang, Amabilidad de Chi-Ji"] = {
391857,
},
["Réplica de Qian-Le, Coraje de Niuzao"] = {
391862,
},
["Qian-Le, Coraje de Niuzao"] = {
391863,
},
["Capa de malas decisiones"] = {
391868,
},
["Desgarro de tendón"] = {
391871,
},
["Tenacidad del tigre"] = {
391872,
391873,
391874,
},
["Ímpetu frenético"] = {
391875,
391876,
},
["Cancel (DNT)"] = {
391884,
391887,
391902,
397390,
397404,
468722,
1214900,
1266304,
},
["Capa energizada"] = {
391886,
392079,
},
["Estalagmítica"] = {
391893,
391895,
391899,
391905,
391907,
391912,
391917,
391920,
391921,
391922,
391923,
391924,
391925,
391927,
391928,
391929,
391930,
391931,
391932,
391933,
391935,
391936,
391937,
391938,
391941,
391942,
391943,
391945,
},
["Capa poderosa púrpura"] = {
391897,
},
["Fist Weapon Visual - Drakonid Breaker [DNT]"] = {
391901,
},
["[DNT] Shrink"] = {
391904,
},
["Conjunto de capa y caperuza negras"] = {
391906,
},
["Carga carcajeante"] = {
391913,
391919,
},
["Emboscada elemental"] = {
391914,
},
["Flor feérica mágicamente mágica"] = {
391949,
},
["Capa ligeramente corrupta"] = {
391950,
},
["Escudo feérico mágicamente mágico"] = {
391952,
},
["Yugo helado"] = {
391953,
},
["Velocidad feérica mágicamente mágica"] = {
391954,
},
["Arrojar trampa de agua"] = {
391963,
392244,
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
},
["Colgante célebre custodio de Chispita"] = {
391968,
},
["Escudo de aire custodio de Chispita"] = {
391973,
},
["Pipspark's Wind Shield of Protection Dummy"] = {
391976,
},
["Sobrecarga de oleada"] = {
391977,
445030,
},
["Destripavenas"] = {
391978,
},
["Carry Rock [DNT]"] = {
391981,
},
["Invocar portal primalista"] = {
391984,
},
["Dragon Isles All Creatures Spawn Spell (DNT)"] = {
391986,
391987,
},
["Carga tormentosa"] = {
391989,
394572,
394581,
},
["Carga concentrada"] = {
391992,
394582,
},
["Carga dispersa"] = {
391993,
392196,
394583,
395781,
},
["Boleadoras enredadoras"] = {
391999,
},
["Raszageth Phase Transition Info Dummy"] = {
392000,
},
["Patito bien alimentado"] = {
392001,
392004,
392005,
392157,
},
["Recompensa de serie de misiones: Esencia embotellada"] = {
392002,
},
["Cuerno dentado de Bronquillo"] = {
392008,
},
["Carga de Bronquillo"] = {
392009,
392011,
},
["Cabra sorpresa"] = {
392010,
392064,
},
["Machaque de gólem"] = {
392013,
442924,
442928,
452009,
1239731,
},
["Persecución sísmica"] = {
392014,
392015,
392016,
392017,
},
["Clima flameante"] = {
392018,
392028,
},
["Punto de ebullición"] = {
392021,
392022,
1265790,
1265968,
1265982,
},
["Djaradin sentado"] = {
392024,
},
["[DNT] Aggro VO Check"] = {
392026,
},
["Anulación de indicador de energía"] = {
392029,
},
["Chorros hirvientes"] = {
392033,
392035,
392037,
392043,
},
["Vendaval condensado"] = {
392034,
392048,
392049,
},
["Arrastrar orbe destrozado"] = {
392039,
392040,
},
["Espíritu libre"] = {
392042,
},
["Clima gélido"] = {
392044,
392045,
},
["[Raszageth Debug] Denergize Titan Prisons by 10%"] = {
392047,
},
["Clima terrenal"] = {
392052,
392056,
},
["Batalla dracónica"] = {
392057,
},
["Réplica de Gong Lu, Fuerza de Xuen"] = {
392067,
},
["Wind - centaur flavor [DNT]"] = {
392068,
392102,
392107,
392112,
},
["Gong Lu, Fuerza de Xuen"] = {
392069,
},
["Marcar espíritu caído"] = {
392070,
},
["Flores de spa"] = {
392071,
},
["Capa de plumas fabulosa"] = {
392074,
},
["[DNT] Ping Softpaw"] = {
392076,
},
["[DNT] Generic Sound Squisher - Object Obliterator"] = {
392077,
1294001,
},
["Gélido"] = {
392078,
},
["[DNT]Energy Display Override Aura"] = {
392081,
},
["Celda arcana inestable"] = {
392090,
392100,
392104,
392148,
},
["Serie de misiones: Montañismo"] = {
392092,
},
["Serie de misiones: Catalogación"] = {
392095,
},
["Arenas erosionantes"] = {
392097,
},
["Machacador férreo"] = {
392098,
397432,
397442,
397443,
397444,
},
["Letargo protector"] = {
392099,
392101,
392103,
},
["Arenas ensordecedoras"] = {
392106,
392113,
},
["Wearing Hot Springs Lei [DNT]"] = {
392109,
},
["[DNT] Summon Snowman Base"] = {
392114,
},
["Duramen regenerador"] = {
392116,
392117,
},
["[DNT] Achievement Credit - Earth"] = {
392121,
},
["[DNT] Match Size"] = {
392122,
},
["Anca extrasazonada"] = {
392123,
412531,
},
["Abrazo del sueño"] = {
392124,
392146,
392147,
},
["Libro de teletransporte"] = {
392130,
392139,
},
["Dentellada vil"] = {
392131,
392132,
},
["Wearing a Mud mask [DNT]"] = {
392134,
},
["Bola arcana inestable"] = {
392136,
392137,
392138,
},
["[DNT] Achievement Credit - Air"] = {
392140,
},
["Correntadas de lava"] = {
392141,
392145,
},
["[DNT] Achievement Credit - Fire"] = {
392142,
},
["[DNT] Achievement Credit - Water"] = {
392143,
},
["[DNT]Gazebo Junk Kill Credit Spell"] = {
392144,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
1295344,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["Patito aventurero"] = {
392158,
392246,
},
["Ejército represor"] = {
392159,
392161,
},
["Piedra de poder azur"] = {
392164,
392165,
392166,
},
["Ropa formal de Tirisgarde"] = {
392169,
},
["Rosa del valle"] = {
392170,
392171,
},
["DNT - Dragonscale Expedition - Rank 02 Unlock Quest"] = {
392172,
},
["DNT - Dragonscale Expedition - Rank 03 Unlock Quest"] = {
392173,
},
["DNT - Dragonscale Expedition - Rank 04 Unlock Quest"] = {
392174,
},
["DNT - Dragonscale Expedition - Rank 05 Unlock Quest"] = {
392175,
},
["DNT - Dragonscale Expedition - Rank 07 Unlock Quest"] = {
392176,
},
["DNT - Dragonscale Expedition - Rank 09 Unlock Quest"] = {
392177,
392178,
},
["DNT - Dragonscale Expedition - Rank 11 Unlock Quest"] = {
392179,
},
["DNT - Dragonscale Expedition - Rank 13 Unlock Quest"] = {
392180,
396930,
},
["DNT - Dragonscale Expedition - Rank 14 Unlock Quest"] = {
392181,
},
["DNT - Dragonscale Expedition - Rank 15 Unlock Quest"] = {
392182,
},
["DNT - Dragonscale Expedition - Rank 16 Unlock Quest"] = {
392183,
},
["DNT - Dragonscale Expedition - Rank 17 Unlock Quest"] = {
392184,
},
["DNT - Dragonscale Expedition - Rank 19 Unlock Quest"] = {
392185,
},
["DNT - Dragonscale Expedition - Rank 20 Unlock Quest"] = {
392186,
},
["DNT - Dragonscale Expedition - Rank 21 Unlock Quest"] = {
392187,
},
["DNT - Dragonscale Expedition - Rank 22 Unlock Quest"] = {
392188,
},
["DNT - Dragonscale Expedition - Rank 24 Unlock Quest"] = {
392189,
396932,
},
["DNT - Dragonscale Expedition - Rank 25 Unlock Quest"] = {
392190,
},
["Vínculo ancestral"] = {
392197,
392198,
},
["Talismán de Sargha"] = {
392200,
392209,
392210,
},
["Barrido ventoso"] = {
392207,
},
["Pluma del olvidado"] = {
392208,
},
["[DNT] Get Bone"] = {
392211,
392212,
},
["[DNT] Teleport Visuals"] = {
392213,
},
["Curso de entrenamiento nokhudon"] = {
392215,
},
["Regalo de grifo"] = {
392216,
},
["[DNT] Duckling"] = {
392219,
},
["Pisotón primigenio"] = {
392222,
},
["Salva de lava"] = {
392227,
392229,
392230,
},
["[DNT] Fishing Rod Kill Credit"] = {
392231,
},
["[DNT] Carry Sack"] = {
392234,
},
["Trofeo de cazador experto"] = {
392237,
},
["[DNT] Dracthyr Painting"] = {
392238,
},
["[DNT] Blue Dragon Missile Low"] = {
392240,
},
["Vendaval protector"] = {
392241,
},
["[DNT] Wave Plush"] = {
392242,
},
["Planeador del spa sereno"] = {
392245,
393800,
},
["[DNT] Get Plush"] = {
392249,
392251,
392252,
},
["Florecimiento armónico"] = {
392256,
},
["Botas sísmicas"] = {
392258,
392260,
},
["Caught in Water Trap [DNT]"] = {
392259,
392266,
},
["En busca de añoñadores"] = {
392270,
},
["Cazador contra la naturaleza"] = {
392271,
},
["Giro potente"] = {
392273,
392278,
},
["El mejor amigo del cazador"] = {
392275,
},
["Cancelación de En busca de añoñadores"] = {
392276,
},
["Vigilia del linaje"] = {
392277,
392292,
},
["Torrente de piedras"] = {
392280,
392289,
392307,
392308,
392309,
392314,
392662,
392668,
},
["Zigzag"] = {
392282,
392291,
},
["¡Añoñador encontrado!"] = {
392286,
},
["Esplendor de la naturaleza"] = {
392288,
},
["Tromba acuática"] = {
392293,
392294,
392295,
},
["Escupitajo chispeante"] = {
392298,
},
["Tope de floración"] = {
392301,
},
["Tirando del trineo"] = {
392311,
},
["Tierra exuberante"] = {
392315,
},
["Water Trap Visual [DNT]"] = {
392316,
},
["Nado en el río"] = {
392317,
392320,
392321,
},
["Embate alado devastador"] = {
392323,
},
["Retirada cataclísmica"] = {
392324,
},
["Ultrafloración"] = {
392325,
392329,
},
["Cuerno sangriento"] = {
392330,
392332,
},
["Water Beam [DNT]"] = {
392333,
},
["Infusión tormentosa"] = {
392335,
392339,
},
["Flagelo potente"] = {
392338,
392341,
},
["Puñetazo cataclísmico"] = {
392340,
392359,
392376,
},
["Despejando"] = {
392342,
412220,
459442,
1248676,
},
["Beber Ohn Light"] = {
392343,
},
["[DNT] Read Book"] = {
392344,
},
["[DNT] Get Book"] = {
392345,
},
["Questline Sinfall Completer [DNT]"] = {
392346,
},
["Embate de lava"] = {
392347,
392472,
},
["[DNT] Have Book"] = {
392348,
},
["Dracthyr Wearing Sunglasses [DNT]"] = {
392350,
},
["Máscara de lodo viva"] = {
392351,
},
["Cólera de tormenta"] = {
392352,
},
["[DNT] Paige Test appearance"] = {
392353,
},
["Kill Credit: Dragonriding [DNT]"] = {
392354,
},
["Reforestación"] = {
392356,
392360,
},
["Kill Credit: Spear [DNT]"] = {
392358,
},
["Ya consumido"] = {
392362,
},
["[DNT] Subscribed to Hyena Facts"] = {
392363,
},
["Storyteller Available [DNT]"] = {
392367,
},
["Heard: Sendrax Story [DNT]"] = {
392368,
},
["[DNT] Drakonid Magic Painting"] = {
392371,
},
["[DNT] Create Item - The Black Locus"] = {
392374,
},
["Arma terránea"] = {
392375,
},
["[DNT] Dracthyr Initial Login (Template Only)"] = {
392377,
},
["Cura de la naturaleza mejorada"] = {
392378,
},
["Lady Plúmaz"] = {
392380,
},
["Tirón impactante"] = {
392383,
392385,
392386,
392387,
},
["Brebaje fatal"] = {
392384,
},
["Fauces de fuego"] = {
392394,
395292,
},
["Mandíbula tronadora"] = {
392395,
395303,
},
["Rebuscar tela de las Islas Dragón"] = {
392396,
},
["Expositor de pergaminos"] = {
392397,
},
["Detonación nubormenta"] = {
392398,
392399,
1313127,
},
["Cápsula de maná sellada con viento"] = {
392409,
392421,
},
["Empujón de alfazaque"] = {
392411,
392412,
},
["Carga de alfazaque"] = {
392413,
392414,
392416,
},
["Acumulaciones gélidas"] = {
392417,
},
["Aflojando el sello"] = {
392418,
},
["Arco de Sartaq impuro"] = {
392419,
},
["Ayuda a Haab"] = {
392422,
392429,
},
["Controlador de bote flotador con ruedas"] = {
392427,
},
["Despertar tierra"] = {
392436,
403209,
},
["[DNT] Shield Equipped"] = {
392437,
},
["Patito"] = {
392439,
392441,
},
["Desuello de cuero"] = {
392440,
},
["Ira de embestida"] = {
392442,
},
["Desuello de escamas"] = {
392445,
},
["Azote térreo"] = {
392449,
},
["Conjunto: Cota de malla de dracoequitador glorioso"] = {
392450,
},
["Awoken"] = {
392453,
},
["Venas ígneas"] = {
392454,
},
["Cabezazo de ira"] = {
392455,
392458,
},
["Piar"] = {
392456,
},
["Carrera iracunda"] = {
392459,
392460,
392461,
392462,
392464,
},
["[DNT] Fear Self"] = {
392463,
},
["[DNT] Growlbossify Success"] = {
392468,
},
["Colocación de cebo"] = {
392470,
},
["Infundir tierra"] = {
392474,
392519,
},
["Setting Bait Catch-Up [DNT]"] = {
392477,
392478,
392479,
},
["Giro de lava"] = {
392480,
},
["Flema de escarcha"] = {
392482,
411159,
1262735,
1262739,
1277000,
},
["[DNT] Bow of Sartaq visual"] = {
392485,
},
["Bombardeo de espíritus"] = {
392492,
392497,
392512,
},
["[DNT] Summon Bread"] = {
392494,
},
["[DNT] Throw Bread"] = {
392495,
},
["Conjunto: Atavío del señor de las runas corrupto"] = {
392499,
},
["Conjunto: Placa de batalla de protector de Val'sharah"] = {
392500,
},
["[DNT] Achievement Credit - Nesingwary 001"] = {
392501,
},
["Conjunto: Cueros del acechador silvano"] = {
392502,
},
["Patito alimentado"] = {
392504,
},
["Boat on Water Check"] = {
392506,
},
["Portavoz de la muerte"] = {
392507,
},
["[DNT] Entrance Convo"] = {
392515,
},
["[DNT] Full Absorb Storm Damage"] = {
392516,
},
["Patito relleno"] = {
392517,
},
["[DNT]Grimrail Assault Skip Protection"] = {
392518,
},
["Bebiendo té"] = {
392520,
392702,
1270881,
1282991,
},
["Invocar erupción de dragón"] = {
392521,
},
["Conjunto: Malla de anillas del clamamareas"] = {
392522,
},
["Decharge Essence [DNT]"] = {
392523,
},
["Descarga de esencia"] = {
392524,
1261997,
1262001,
},
["Carga de salto de croacito"] = {
392525,
},
["Conjunto: Vestiduras del Vacío"] = {
392526,
},
["[DNT] Climbing Gear"] = {
392527,
392544,
392546,
392547,
392548,
392549,
392550,
392552,
392553,
392554,
392555,
392556,
405310,
405311,
405312,
405314,
420308,
420309,
420310,
420311,
446316,
448181,
453610,
457661,
1255543,
1255544,
1289612,
},
["Achievement Counter"] = {
392528,
},
["Lanza de Tolui impura"] = {
392531,
},
["[DNT] Spear of Tolui visual"] = {
392532,
},
["Helping A Haab Cancel [DNT]"] = {
392534,
},
["[DNT] Shikzar Talked To"] = {
392535,
},
["Angustia e ira"] = {
392538,
},
["Erupción terránea"] = {
392539,
392545,
397466,
412249,
412260,
412263,
412580,
412581,
},
["Hacha de guerra de Berke impura"] = {
392541,
},
["Conjunto: Equipo de batalla del Vacío"] = {
392551,
},
["Regreso al libro"] = {
392557,
},
["[DNT] Find Bread (Quest)"] = {
392558,
},
["Inicio de circuito inminente"] = {
392559,
},
["Count Harpooners (DNT)"] = {
392560,
},
["Destrucción giratoria"] = {
392561,
392563,
392565,
},
["[DNT] War Axe of Berke visual"] = {
392567,
},
["Sangre de magma"] = {
392569,
392570,
407706,
410643,
410651,
1306111,
},
["Ironwrought Smasher Cosmetic"] = {
392571,
},
["Invocar nimbos primigenios"] = {
392573,
392574,
392575,
1307502,
1307511,
},
["Ráfaga atronadora"] = {
392576,
435222,
435607,
435615,
436793,
},
["Salto rompepiedras"] = {
392579,
392582,
392583,
402899,
},
["[DNT] Lean with Tuskarr LAdle"] = {
392580,
},
["[DNT] Achievement Credit - Hunt Steps"] = {
392581,
},
["Detector de esencia"] = {
392584,
},
["[DNT] Kill Credit: Chest Event"] = {
392585,
},
["[DNT] Cobalt Assembly Achievement Tracker"] = {
392587,
},
["[DND] Great Shot"] = {
392591,
},
["[DNT] Achievement Credit - Complete Grand Hunt"] = {
392593,
400426,
},
["Enardecer armamentos"] = {
392594,
},
["Navegar a Iskaara"] = {
392595,
},
["Nado en río"] = {
392596,
394028,
},
["Colocar código de anulación"] = {
392598,
},
["[DND] Legendary Shot"] = {
392600,
392602,
392605,
392606,
392607,
392608,
392609,
},
["Conjunto: Atuendo del velador solemne"] = {
392601,
},
["Compendio de amor"] = {
392603,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Cosmetic Fire Nova with Battle Roar (DNT)"] = {
392610,
},
["[DNT] Stop Looping Anim Kit"] = {
392611,
},
["Dragonspawn Channel Omni 50%, Blue [DNT]"] = {
392617,
407862,
},
["Disfrutando de aperitivos"] = {
392618,
423222,
},
["Disfrutando de una bandeja de frutas"] = {
392619,
423218,
},
["Bebiendo vino"] = {
392620,
},
["Escamas relucientes"] = {
392622,
},
["Transport Duration [DNT]"] = {
392623,
392771,
393980,
395100,
397102,
},
["[DNT]Cancel Achievement Auras"] = {
392628,
},
["Greeter Flowers Off [DNT]"] = {
392630,
},
["Aliento pulverizador"] = {
392631,
392633,
392635,
},
["Greeter Flowers On [DNT]"] = {
392632,
},
["A la espera de El Dragontina Rústico"] = {
392634,
},
["[DNT] Dragonspawn Cooking"] = {
392637,
},
["Cauterizando heridas"] = {
392638,
},
["Wearing Hot Springs Sunglasses [DNT]"] = {
392639,
},
["¡Cuánto estilo!"] = {
392643,
},
["Cosmetic Aura: Wind Swirl [DNT]"] = {
392644,
},
["Cosmetic Aura: Earth Swirl [DNT]"] = {
392645,
},
["Targeting Dummy [DNT]"] = {
392646,
},
["Néctar de brilloeterno"] = {
392647,
},
["Especialización en inscripción aprendida"] = {
392652,
},
["Especialización en peletería aprendida"] = {
392654,
},
["Especialización en minería aprendida"] = {
392655,
},
["[DNT] Flying from Archives to Assembly"] = {
392658,
392664,
392667,
},
["Brinco devastador"] = {
392660,
},
["Máscara trofeo de djaradin"] = {
392661,
392690,
},
["Liberando cometa de la esperanza"] = {
392674,
392696,
392711,
392713,
392715,
392716,
392717,
392719,
392720,
392722,
},
["Salpicadura masiva"] = {
392675,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Vórtice de hielo"] = {
392681,
392682,
392684,
},
["Kite Rope [DNT]"] = {
392683,
},
["Explosión ensordecedora"] = {
392686,
392688,
392704,
},
["[DNT]Breath of Life AI Aura"] = {
392689,
},
["Cracktooth's Trophies [DNT]"] = {
392691,
},
["Orgullo jabaespín"] = {
392692,
},
["Arrojar flor de amapola"] = {
392693,
},
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["Cadenas heladas"] = {
392695,
},
["Jaula de almas vacía"] = {
392697,
},
["Semilla de almas renovadas"] = {
392700,
},
["[DNT] Frost Tomb Warning Aura"] = {
392705,
392723,
},
["Unique Creature Ping - 2 (DNT)"] = {
392706,
},
["Conjunto: Armadura de malla de equipo de batalla dracthyr obsidiana"] = {
392707,
},
["[DNT] Dragonspawn Taking Notes"] = {
392710,
},
["Escupitajo frígido"] = {
392724,
},
["Té somnícolo"] = {
392726,
},
["Té de amapola de burbujas"] = {
392727,
},
["Corte de barrido"] = {
392734,
404945,
},
["Sanando heridas"] = {
392743,
},
["AICast: Sanar"] = {
392745,
},
["Efecto de sanación"] = {
392746,
},
["Conjunto: Armadura de tela Vestimentas de Sabellian"] = {
392747,
},
["Love Heart - Generic, Low [DNT]"] = {
392748,
},
["[DNT] Training Course Tracking"] = {
392751,
392753,
392756,
392853,
},
["Potenciación de lanzamiento"] = {
392752,
392886,
},
["Invocar tótem de descomposición"] = {
392754,
392755,
},
["Aliento de tempestad"] = {
392757,
1293154,
1293155,
1293167,
1293175,
1293176,
1293178,
},
["Fragmentación elemental: Aire"] = {
392761,
},
["Salto de carnero"] = {
392762,
392764,
392765,
392766,
},
["FX - Test - ScreenEffect - SK"] = {
392767,
},
["Cancel Aura and Update Phase Shift"] = {
392769,
},
["A la espera de El Dragontina Rebelde"] = {
392770,
},
["Vendaval glacial"] = {
392772,
392773,
392774,
392804,
},
["Cover: Gossip Option [DNT]"] = {
392775,
392805,
392809,
392813,
},
["Golpes crueles"] = {
392777,
},
["Rabioso salvaje"] = {
392792,
392793,
},
["Unique Creature Ping - 3 (DNT)"] = {
392798,
},
["Yelmo de ayuda de Hornswald"] = {
392799,
},
["Unique Creature Ping - 4 (DNT)"] = {
392801,
},
["Devoratormentas localizada"] = {
392802,
},
["Cabra perturbadora"] = {
392806,
392874,
},
["Disruptive Goat: Target Selector [DNT]"] = {
392807,
},
["Unique Creature Area Trigger (DNT)"] = {
392811,
},
["Fragmentación elemental: Tierra"] = {
392812,
},
["[DNT] Create Timed Item"] = {
392814,
},
["[DNT] Destroy Timed Item"] = {
392815,
},
["Unique Creature - Aura (DNT)"] = {
392818,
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
["Tirar del arpón, Lava"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["Pandilla supercaparakhan"] = {
392825,
392827,
},
["Interact  (Summon Trained Magamammoth )"] = {
392830,
392831,
392834,
},
["Baño de barro"] = {
392832,
392833,
392835,
392836,
395941,
},
["[DNT] Toy Spell Visual"] = {
392837,
},
["[DNT] Block Test Phys/Ranged"] = {
392839,
},
["[DNT] Block Test Phys/Magic"] = {
392840,
},
["[DNT] Block Test Phys+Fire/Magic"] = {
392842,
},
["[DNT] Block Test Phys+Fire/Ranged"] = {
392843,
},
["[DNT] Block Test Phys+Fire/Melee"] = {
392844,
},
["[DNT] Block Test Fire/Melee"] = {
392845,
},
["[DNT] Block Test Fire/Ranged"] = {
392846,
},
["[DNT] Block Test Fire/Magic"] = {
392847,
},
["[DNT] Block Test Fire/Magic - Unblockable"] = {
392848,
},
["[DNT] Block Test Phsyical/Magic - No Defense"] = {
392849,
},
["Conjunto: Cadenas del Vacío"] = {
392850,
},
["[DNT] QA Test +5% Block Chance"] = {
392851,
},
["Embestida mortal"] = {
392854,
},
["Invocar añoñador (cangrejo gélido)"] = {
392861,
},
["[DNT] Cancel Conversation 1"] = {
392865,
},
["Balido infernal"] = {
392867,
392870,
},
["Conjunto: Placa de guerra del Vacío"] = {
392868,
},
["[DNT]Pull Centaur Interrupted"] = {
392872,
},
["Disruptive Goat Trigger [DNT]"] = {
392873,
},
["Pyrotechnics, Fire [DNT]"] = {
392875,
},
["[DNT] Block Test Fire/Magic - Ignores Armor"] = {
392877,
},
["[DND] Elemental Air Storm"] = {
392878,
},
["[DND] Elemental Earth Storm"] = {
392879,
},
["[DND] Elemental Fire Storm"] = {
392880,
},
["[DND] Elemental Water Storm"] = {
392881,
},
["Pyrotechnics, Storm [DNT]"] = {
392882,
},
["Búsqueda frenética"] = {
392884,
},
["Bar Gossip Suppression [DNT]"] = {
392887,
},
["Pánico en el picnic"] = {
392889,
392892,
392893,
},
["Channel: Blue Beam to Target [DNT]"] = {
392890,
},
["[DNT] Kul Tiras Tankard Cosmetic"] = {
392895,
},
["Endurecer montaña"] = {
392896,
393756,
393758,
397185,
},
["Cosmetic Water Chain Restraint - Right (DNT)"] = {
392897,
},
["Cosmetic Water Chain Restraint - Left (DNT)"] = {
392898,
},
["Expulsión vigorosa"] = {
392900,
},
["Channel: Spell Practice - Blue [DNT]"] = {
392901,
},
["[DNT]Stun Boss"] = {
392905,
408906,
},
["Engendro de la montaña"] = {
392909,
},
["Impugnación profunda"] = {
392910,
},
["Lightning Shield Bunny [DNT]"] = {
392912,
},
["Goblin Trap Appearance [DNT]"] = {
392913,
},
["Introspección divina"] = {
392914,
},
["Surgimiento incendiario"] = {
392926,
},
["Temperamento doble"] = {
392927,
},
["Devoción de Tirion"] = {
392928,
414720,
415299,
},
["Fire Storm Trigger (DNT)"] = {
392929,
},
["[DNT] OOB Visual"] = {
392930,
397750,
},
["Avanzada salvaje"] = {
392932,
392933,
392934,
},
["Veneración"] = {
392938,
392939,
414407,
414408,
414411,
},
["Conversation Aura: Talk Only - upper body [DNT]"] = {
392942,
396209,
},
["Tratado dracónico sobre desuello"] = {
392944,
},
["Caos abrasador"] = {
392945,
392971,
392977,
392981,
392984,
},
["Lanzar sal"] = {
392946,
392947,
},
["[DNT] Ping Slurpo to Spawn"] = {
392948,
},
["[DNT] Toss Salt"] = {
392949,
},
["Salvación infinita"] = {
392951,
},
["Patada desafiante"] = {
392957,
},
["Viaje en portales"] = {
392960,
},
["Infusiones imbuidas"] = {
392961,
},
["[DNT] Timed Aura"] = {
392968,
},
["Hold Bowl of Meat [DNT]"] = {
392969,
},
["[DNT] Spawn Enkine"] = {
392974,
},
["[DNT] Timed Aura - Check"] = {
392976,
},
["Cebo picante"] = {
392978,
},
["[DNT] Standing in Fishing Spot"] = {
392980,
},
["Trecho Celestial"] = {
392991,
393048,
},
["Lava silenciosa"] = {
392992,
},
["Camino de jade"] = {
392994,
},
["Provisiones arcanoestabilizadas"] = {
392998,
},
["Estómago bramante"] = {
393003,
393015,
},
["Marea agresiva"] = {
393006,
393011,
393012,
393013,
393023,
393025,
393026,
393033,
393046,
},
["Piel sensible"] = {
393008,
},
["Maestría: Invocación astral"] = {
393014,
},
["[DNT] Council Aggro 1"] = {
393016,
},
["[DNT] Council Aggro 2"] = {
393017,
},
["[DNT] Council Aggro 3"] = {
393018,
},
["Completa maravillosidad"] = {
393021,
},
["Imposición de manos mejorada"] = {
393027,
},
["Conjunto: Cueros de explorador kvaldir"] = {
393028,
},
["Lanzamientos furiosos"] = {
393029,
},
["Escudo sagrado mejorado"] = {
393030,
},
["Conjunto: Placa de guerra de rabioso Helarjar"] = {
393032,
},
["Té de llamas serenas"] = {
393034,
},
["Fuerza en la adversidad"] = {
393038,
393071,
},
["Toque celestial"] = {
393047,
405044,
},
["Agotamiento de Toque celestial"] = {
393050,
},
["Piraña milmordiscos"] = {
393059,
},
["Pez espinoso cerúleo"] = {
393060,
},
["Pez dragón alerón"] = {
393061,
},
["Cabeza dracónica temporal"] = {
393062,
},
["Macarela panzaescamosa"] = {
393063,
},
["Dorado de aleta insular"] = {
393064,
},
["Tesoros resplandecientes"] = {
393065,
},
["Atún escarchaleta"] = {
393066,
},
["Trillador de magma"] = {
393067,
},
["Saltador prismático"] = {
393068,
},
["[DNT] Ride Minecart Ready"] = {
393069,
},
["New Class Order"] = {
393070,
},
["Mejorar equipo JcJ"] = {
393073,
},
["Medalla de honor"] = {
393075,
432163,
},
["Misaligned [DNT]"] = {
393077,
393078,
},
["[DNT] Caravan 1 Kill Credit"] = {
393084,
},
["[DNT] Caravan 2 Kill Credit"] = {
393085,
},
["[DNT] Caravan 3 Kill Credit"] = {
393086,
},
["Complete Ley Line Crystal Cave Puzzle [DNT]"] = {
393090,
},
["[DNT] Drake Grotto WQ - 2 - Visual"] = {
393091,
},
["Twister Visual DNT"] = {
393092,
},
["Flex>Applaud[DNT]"] = {
393093,
},
["Realineación de líneas ley"] = {
393094,
},
["Kiss>Kiss[DNT]"] = {
393095,
},
["Conversation Aura: Talk/Question/Flex/Laugh/Kiss [DNT]"] = {
393096,
},
["[DNT] Opening Aggro - Kadros - PAH"] = {
393097,
},
["Técnica prohibida"] = {
393098,
393099,
},
["[DNT] Opening Aggro - Embar - PAH"] = {
393100,
},
["[DNT] Opening Aggro - Opalfang - PAH"] = {
393101,
},
["[DNT] Opening Aggro - Dathea - PAH"] = {
393102,
},
["Aligned [DNT]"] = {
393103,
},
["[DNT] Failure - Kadros - PAH"] = {
393104,
},
["[DNT] Failure - Embar - PAH"] = {
393106,
},
["[DNT] Failure - Opalfang - PAH"] = {
393109,
},
["[DNT] Failure - Dathea - PAH"] = {
393110,
},
["[DNT] Gender Swap"] = {
393111,
},
["Draenei Male Jewel Aura [DNT]"] = {
393113,
},
["Defensor candente mejorado"] = {
393114,
},
["OnLunkerr Handler (Harpooned!) (threat reduction)"] = {
393119,
407575,
},
["Ciclón ambulante"] = {
393122,
393204,
393211,
},
["Erupción de lodo"] = {
393143,
393148,
393149,
393207,
393209,
},
["[DNT] Expedition Backpack"] = {
393146,
},
["Centaur Sign Language: Continue On>No [DNT]"] = {
393147,
},
["Centaur Sign Language: Quest Accept>Quest Turn In [DNT]"] = {
393150,
},
["Coronilla de tormenta"] = {
393151,
},
["Centaur Sign Language: Give Order>Salute [DNT]"] = {
393164,
},
["Centaur Sign Language: Present>AttackBow/Shout [DNT]"] = {
393165,
},
["Conversation Aura: Centaur Sign Language [DNT]"] = {
393166,
},
["DNT - Knowledge Purchase - Valdrakken Accord"] = {
393200,
},
["DNT - Knowledge Purchase - Dragonscale Expedition"] = {
393201,
},
["DNT - Knowledge Purchase - Iskaara Tuskarr"] = {
393202,
},
["DNT - Knowledge Purchase - Maruuk Centaur"] = {
393203,
},
["Harpoon Beam Test"] = {
393205,
},
["Agotamiento elemental"] = {
393208,
},
["Transportando huevo de ohuna"] = {
393210,
},
["Tormenta ardiente"] = {
393213,
393215,
393217,
},
["[DNT] Stalker: Achievement Visual"] = {
393214,
},
["Begin Misty Vale Stage 7AB Quests"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["Depositar huevo"] = {
393220,
},
["Senda del legado del guardián"] = {
393222,
},
["¡Todos vitorean!"] = {
393223,
},
["[DNT] Drakonid Lifting"] = {
393247,
393257,
393260,
396871,
396878,
},
["Alzar compañero hediondo"] = {
393250,
},
["Aceleración frenética"] = {
393251,
},
["Aprendiz iskaareño"] = {
393254,
393255,
},
["Senda del defensor de la nidada"] = {
393256,
},
["Dirigir aprendiz"] = {
393261,
},
["Senda de las llanuras azotadas por el viento"] = {
393262,
},
["[DNT] Dracthyr Visage F Painting"] = {
393264,
},
["Saeta fantasmal"] = {
393265,
},
["Aliento de roca"] = {
393266,
408622,
413993,
413996,
414001,
414007,
414009,
},
["Senda del bosque pútrido"] = {
393267,
},
["Happy Hornswog [DNT]"] = {
393269,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 3"] = {
393272,
},
["Senda del diploma dracónico"] = {
393273,
},
["[DNT] Worldstate Event periodic"] = {
393275,
},
["Senda del tesoro obsidiana"] = {
393276,
},
["Senda de secretos arcanos"] = {
393279,
},
["[DNT] Instruct Apprentice - Override Button"] = {
393281,
},
["Senda de la reserva titánica"] = {
393283,
},
["[DNT] Eclipse Lake - WQ 01 - Accept"] = {
393284,
},
["[DNT] Eclipse Lake - WQ 01 - Abandon/Complete"] = {
393286,
},
["[DNT] Achievement: Vista 10"] = {
393287,
},
["[DNT] Achievement: Vista 01"] = {
393288,
},
["Sabiduría de Khadin"] = {
393294,
},
["Dominador fraguahielo"] = {
393295,
},
["Punición de escarcha"] = {
393296,
393297,
},
["Sollozo"] = {
393301,
},
["Puño flamígero"] = {
393302,
426869,
},
["Barrera terránea"] = {
393305,
},
["Punición de llamas"] = {
393309,
393310,
393311,
393312,
393313,
},
["Erradicador forjallamas"] = {
393314,
},
["[DNT]Arctic Slam AI Aura"] = {
393316,
},
["Huevos conseguidos"] = {
393317,
},
["Spineshell [DNT]"] = {
393318,
},
["Skullshell [DNT]"] = {
393319,
},
["Crustosteo's Skull Helmet [DNT]"] = {
393320,
},
["Incubación de ohunas"] = {
393322,
},
["[DNT] Tuskarr Apprentice Collecting"] = {
393323,
},
["Carga nokhud"] = {
393324,
393325,
},
["Escarcha maldita"] = {
393326,
},
["Aliento congelado"] = {
393327,
},
["Despawn Missiles (DNT)"] = {
393329,
},
["Protocría obsidiana"] = {
393330,
},
["Agresión implacable"] = {
393334,
393348,
393358,
393407,
},
["Tormenta concentrada"] = {
393337,
393532,
393533,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 4"] = {
393338,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 5"] = {
393342,
},
["Course Debug"] = {
393343,
446211,
},
["Marcha de los patitos"] = {
393345,
393346,
393347,
393352,
},
["En el área del escenario"] = {
393349,
},
["[DNT] Jump to Pedestal"] = {
393354,
},
["Espíritu tranquilo"] = {
393357,
},
["[DNT] Aura: In Area Trigger"] = {
393360,
397328,
397344,
},
["Esencia de tormenta concentrada."] = {
393365,
},
["Deshidratación"] = {
393366,
},
["Aliento desgarratierra"] = {
393367,
393385,
},
["Protocolo de desestabilización"] = {
393368,
},
["Guía de Cenarius"] = {
393371,
393374,
393381,
393418,
},
["Bien alimentado nutritivamente"] = {
393372,
},
["Kill Credit: Rostrum [DNT]"] = {
393376,
},
["Checking If Player is on Rostrum: Periodic [DNT]"] = {
393377,
},
["Checking If Player is on Rostrum [DNT]"] = {
393378,
},
["[DNT] Get on the Pedestal or so help me"] = {
393383,
},
["Tracking Quest for Naming Whelp 01"] = {
393388,
},
["Tracking Quest for Naming Whelp 02"] = {
393389,
},
["Tracking Quest for Naming Whelp 03"] = {
393391,
},
["Tracking Quest for Naming Whelp 04"] = {
393392,
},
["Tracking Quest for Naming Whelp 05"] = {
393393,
},
["Filo abrasador"] = {
393396,
},
["Brote de chi"] = {
393400,
393786,
},
["Cancel Convo [DNT]"] = {
393401,
408236,
408352,
408353,
408354,
408360,
408361,
408455,
409078,
409082,
409084,
409097,
409098,
409100,
409101,
409103,
409104,
409105,
409106,
409107,
409108,
409113,
409114,
409115,
420032,
424380,
425504,
429383,
429388,
432191,
432193,
432195,
432197,
432207,
432208,
432209,
432210,
432211,
432212,
432213,
432214,
432215,
444289,
445534,
449399,
1217822,
1217824,
1217830,
1220585,
1221664,
1222998,
1255840,
1255911,
1320961,
1320962,
1326848,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT]"] = {
393402,
422473,
},
["Protector de draconio"] = {
393404,
},
["Llama robada"] = {
393405,
},
["Arremetida de viento"] = {
393408,
393412,
},
["Danza de viento"] = {
393413,
},
["Guía de Ursoc"] = {
393414,
},
["Gran hacha de draconio"] = {
393416,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["[DNT] Ping Crystalspine Winner"] = {
393424,
},
["Garras sucesivas"] = {
393427,
},
["[DNT] Ping Crystalspine Winner's pet"] = {
393428,
},
["Punición de tormenta"] = {
393429,
393431,
393452,
},
["Aumento dracónico"] = {
393438,
},
["Ráfaga fuerte"] = {
393439,
},
["Crow's Nest [DNT]"] = {
393445,
393473,
},
["On Rugged Dragonscale [DNT]"] = {
393447,
},
["Oteador voluntario"] = {
393450,
393474,
},
["Escamas endurecidas"] = {
393453,
441180,
},
["Aliento fundido"] = {
393454,
},
["Ensoñación esmeralda"] = {
393455,
},
["Expoliador creatormentas"] = {
393459,
},
["Disarm (visual)"] = {
393461,
},
["Anuncio de hora de carrera"] = {
393462,
393529,
},
["Represalia salvaje"] = {
393465,
},
["Don't Fight Me [DNT]"] = {
393466,
},
["Oteador de El Dragontina Rústico"] = {
393468,
},
["Regreso a cubierta"] = {
393469,
393477,
},
["Oteador de El Dragontina Rebelde"] = {
393475,
},
["Demolición extrema"] = {
393476,
393478,
1266275,
1266286,
},
["On Defiant Dragonscale [DNT]"] = {
393479,
},
["Zona de matanza"] = {
393480,
459919,
459921,
1232952,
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
["Trampa inversa"] = {
393507,
393508,
},
["[DNT] Whelpling Conditional Name Override"] = {
393509,
393664,
393732,
393736,
393737,
},
["Magma volcado"] = {
393510,
393511,
393512,
393526,
408635,
409091,
413075,
},
["Pretensión de inestabilidad"] = {
393515,
393516,
},
["Event if Q03a/b Both Done [DNT]"] = {
393517,
394039,
},
["Pisotón acalorado"] = {
393521,
393522,
393524,
393525,
393552,
},
["Trampa de podredumbre"] = {
393527,
393535,
393545,
},
["Channel: Carry Bookstack Upper [DNT]"] = {
393530,
},
["Atmósfera congelante"] = {
393531,
393544,
},
["[DNT] Scalewatch Caverns - WQ 01 - Kill Credit"] = {
393534,
},
["Camino de fuego"] = {
393537,
393539,
393546,
393548,
393567,
393577,
393578,
393581,
},
["10.0 Sound"] = {
393541,
},
["Flagelo de vendaval"] = {
393547,
},
["Inspiración primigenia"] = {
393549,
},
["Aliento de cadena de relámpagos"] = {
393556,
393557,
393559,
393560,
393564,
},
["Encendedor de cenicita"] = {
393573,
393576,
},
["Encendedor de llamas"] = {
393582,
},
["Martillo de maestro"] = {
393583,
393853,
396958,
455533,
1224093,
},
["Flagelo de cuerno"] = {
393584,
},
["Desaparición de objetos de vendedor"] = {
393591,
},
["Vendedor"] = {
393594,
1218097,
1262247,
},
["Expulsar energía"] = {
393599,
393602,
},
["Invocar núcleo de energía fragmentado"] = {
393600,
},
["Lanza de la montaña"] = {
393601,
393610,
393615,
393616,
393619,
},
["Combustión violenta"] = {
393604,
393612,
393749,
398204,
398985,
422484,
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
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["Death Knight Unholy Class Set 2pc"] = {
393626,
},
["Death Knight Unholy Class Set 4pc"] = {
393627,
394896,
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
["Ruptura montañosa"] = {
393667,
393669,
393671,
393676,
393680,
393687,
393694,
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
["Conjurar caldera"] = {
393696,
394079,
394113,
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
["Warrior Arms Set 4pc"] = {
393706,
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
["Trozacorazones"] = {
393718,
},
["Tierra abrasada"] = {
393720,
393723,
},
["Descenso de vendaval"] = {
393722,
393772,
393773,
},
["Rogue Assassination Class Set 2pc"] = {
393724,
},
["Rogue Assassination Class Set 4pc"] = {
393725,
},
["Water Missile [DNT]"] = {
393726,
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
["Aullido de batalla"] = {
393731,
},
["Dracthyr: Azure Strike [DNT]"] = {
393733,
},
["Martillo abrasador"] = {
393735,
393739,
393743,
393747,
},
["Ping Fish [DNT]"] = {
393738,
},
["Dracthyr: Pyre (Impact) [DNT]"] = {
393740,
},
["Dracthyr: Pyre [DNT]"] = {
393741,
},
["Expulsiones ardientes"] = {
393742,
393754,
},
["Floración lánguida"] = {
393744,
393750,
393753,
},
["Dracthyr: (TimeSpiral>ObsidianScales) [DNT]"] = {
393745,
},
["Sparring Aura: AzureStrike/Pyre/TimeSpiral/ObsidianScales [DNT]"] = {
393746,
},
["Engendros de la montaña"] = {
393748,
},
["Fully Repair (DNT)"] = {
393757,
396604,
},
["Senda de la valía demostrada"] = {
393764,
},
["Senda de la Gran Magistrix"] = {
393766,
},
["Event if Expansion Live [DNT]"] = {
393770,
},
["Modo aventura"] = {
393788,
},
["Artilugio: Correctores vitales de Arcoluz"] = {
393796,
},
["Sistemas de defensa activados"] = {
393798,
},
["[DNT] Coulisa Flavor - Entrance"] = {
393805,
},
["Torrente terráneo"] = {
393806,
393808,
},
["Rocío congelante"] = {
393810,
396738,
},
["Ola sagrada"] = {
393811,
456100,
456940,
},
["Telaraña congelada"] = {
393813,
},
["Water Spout (DNT)"] = {
393814,
},
["Protocolo de observación"] = {
393816,
},
["Fragmentos endurecidos"] = {
393817,
},
["Vaivén de cuerno"] = {
393820,
},
["Putting on Hot Springs Sunglasses [DNT]"] = {
393821,
},
["Lucha interna"] = {
393822,
},
["Correctores vitales de Arcoluz recargándose"] = {
393829,
},
["Tajo fundido"] = {
393830,
393842,
},
["Veneno congelante"] = {
393835,
393843,
},
["Caracola asfixiante"] = {
393836,
395652,
395655,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["Trituraalas qalashi"] = {
393839,
394390,
},
["Cólera de Ashkaz"] = {
393840,
393841,
},
["[DNT] Area Trigger - Flavor Conversation A"] = {
393844,
393845,
},
["[DNT] Area Trigger - Flavor Conversation B"] = {
393846,
393847,
},
["[DNT] Area Trigger - Flavor Conversation C"] = {
393848,
393849,
},
["[DNT] Area Trigger - Flavor Conversation D"] = {
393850,
393851,
},
["[DNT] Blind Visual"] = {
393852,
},
["Plataforma de salto titánica desactivada"] = {
393854,
},
["Llamar centinelas"] = {
393855,
393946,
393947,
393948,
},
["Water Elemental Stomp (DNT)"] = {
393857,
},
["Water Elemental Stomp - Jump Land (DNT)"] = {
393858,
},
["[DNT]Liang Test"] = {
393860,
},
["Plataforma de salto titánica - Tierra a fuego"] = {
393863,
},
["Trampa con dientes"] = {
393864,
393865,
393867,
},
["Orbe de la escama obsidiana"] = {
393866,
393893,
393896,
},
["Sanación relámpago mejorada"] = {
393870,
},
["[DNT] Ruby Gardener - Cosmetic"] = {
393871,
394107,
394397,
},
["Pick Renown Breadcrumb Quest Giver [DNT]"] = {
393872,
},
["Through the Nether (DNT)"] = {
393873,
},
["Procesión de centauros de la Isla Esmeralda"] = {
393874,
},
["Summon Reverse Polymorphic Rune [DNT]"] = {
393875,
},
["[DNT] Ruby Gardener - Digging Action"] = {
393877,
393878,
},
["Llamas arrasadoras"] = {
393880,
393881,
393882,
},
["Plataforma de salto titánica - Fuego a tierra"] = {
393883,
},
["Desencadenado"] = {
393884,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["Desesperación llameante"] = {
393886,
393892,
},
["Plataforma de salto titánica - Tierra a escarcha"] = {
393887,
},
["Plataforma de salto titánica - Escarcha a tierra"] = {
393889,
},
["Revertir daños de carta"] = {
393891,
},
["Yelmo sacralizado"] = {
393900,
},
["Portal to Azure Vault Boss 01"] = {
393902,
},
["[DNT] All Whelpling Conditional Name Override"] = {
393904,
},
["Fragmentación titánica"] = {
393907,
393908,
393909,
393910,
393911,
393912,
},
["Create Item [DNT]"] = {
393913,
459395,
461907,
464517,
464948,
468983,
469254,
471461,
471462,
471464,
471466,
1214510,
1219069,
1219109,
1235536,
1236297,
1236567,
1240487,
1240489,
1262031,
},
["[DNT]Molten Slash AI Aura"] = {
393916,
},
["Órdenes de guerra"] = {
393933,
},
["Barrera averiada"] = {
393937,
},
["Comiendo banana"] = {
393938,
},
["Tejestrellas"] = {
393940,
},
["Distorsión de tejestrellas"] = {
393942,
},
["Trama de tejestrellas"] = {
393944,
},
["Alborotar las estrellas"] = {
393954,
},
["Crepúsculo menguante"] = {
393956,
393957,
},
["[DNT] Drakonid Sitting/Reading - Left Hand"] = {
393975,
},
["Slyvern Mount Bought [DNT]"] = {
393976,
},
["Arenas efímeras"] = {
393977,
},
["Desarenado"] = {
393978,
},
["Arenas mercuriales"] = {
393979,
},
["[DNT]Stealth"] = {
393986,
393990,
393996,
394099,
394105,
},
["Arenas de encierro temporal"] = {
393989,
},
["[DNT] Hold Bomb"] = {
393992,
},
["Arenas agotadoras"] = {
393994,
},
["Choque en circuito"] = {
393998,
},
["Galas de cuero esculturales"] = {
394001,
},
["Chispa de locura"] = {
394003,
},
["[DNT] Delayed Conditional Name"] = {
394004,
394020,
},
["Colores de un cultivador"] = {
394005,
},
["Equipo de minería tenaz"] = {
394006,
},
["Una demostración de máximo rendimiento"] = {
394007,
},
["El encanto de un observador"] = {
394008,
},
["Pescador de atención"] = {
394009,
1303610,
},
["Vehículo planeador"] = {
394012,
},
["Un ojo brilloso"] = {
394015,
},
["Pertenencias de artista"] = {
394016,
},
["Técnicas de las sombras mejoradas"] = {
394023,
},
["[DNT] Throw Bomb"] = {
394024,
},
["[DNT] Drop Bomb"] = {
394025,
},
["Diversión detectada"] = {
394040,
394042,
},
["Paracaídas de carroña"] = {
394041,
},
["[DNT] Scalewatch Caverns - WQ 01 - Give Key"] = {
394051,
},
["DNT - Iskaara Tuskarr - Rank 02 Unlock Quest"] = {
394052,
},
["Rastreador de las Islas Dragón"] = {
394053,
394077,
},
["Bendición de Aguasbajas"] = {
394054,
},
["Determinación de la vanguardia"] = {
394056,
},
["DNT - Iskaara Tuskarr - Rank 15 Unlock Quest"] = {
394057,
},
["Conocimiento anatómico"] = {
394059,
},
["Picadura de abeja"] = {
394060,
},
["[DNT] Kill Credit - Cirrus Flower"] = {
394064,
},
["Habitante del Sueño"] = {
394065,
394076,
},
["DNT - Valdrakken Accord - Rank 02 Unlock Quest"] = {
394071,
},
["[DNT] Garden Flavor - B"] = {
394075,
},
["Freno de golpe"] = {
394078,
394857,
395063,
397824,
},
["Amigo de los feéricos"] = {
394081,
394083,
},
["[DNT] Flappucino Aura"] = {
394091,
},
["Esperando al Viejo Belfyr"] = {
394092,
},
["Polvo en el viento"] = {
394093,
},
["Firmamento hendido"] = {
394094,
394103,
394106,
394108,
},
["[DNT] Garden Flavor"] = {
394096,
},
["[DNT] Garden Flavor - A"] = {
394097,
},
["[DNT] Garden Flavor - C"] = {
394098,
},
["[DNT] Garden Flavor - D"] = {
394100,
},
["Carga aérea"] = {
394102,
394129,
394368,
394687,
},
["[DNT] Flappuccino Spell Aura"] = {
394117,
},
["Event (DNT)"] = {
394118,
396057,
},
["Carrying Flowers [DNT]"] = {
394134,
},
["Holding Jar [DNT]"] = {
394135,
},
["Erupción de la forja"] = {
394141,
},
["Heard [DNT]"] = {
394143,
394145,
394146,
394147,
394148,
394149,
},
["[DNT] Blazebound"] = {
394151,
},
["Puños de roca"] = {
394157,
394158,
394159,
},
["Zona aceptada"] = {
394163,
},
["[DNT] Cygenoth's True Form"] = {
394166,
},
["[DNT] Gelikyr Kids Flavor Convos"] = {
394169,
},
["Plantar semilla de las Islas Dragón"] = {
394170,
},
["Al punto débil"] = {
394173,
},
["Morcilla de Bivigosa"] = {
394174,
},
["Entramado azur"] = {
394176,
394177,
394178,
},
["[DNT] Pick Hooves"] = {
394179,
},
["Entramado temporal"] = {
394180,
394181,
394182,
},
["Botellón de nidal artesanal"] = {
394184,
394185,
394196,
394197,
},
["Plantar semilla en descomposición de las Islas Dragón"] = {
394188,
},
["Vara de serevita con runas"] = {
394189,
},
["Protección de Pesce"] = {
394202,
},
["Restauración de Bendición de Aguasbajas"] = {
394204,
},
["Tenacidad de Tseg"] = {
394205,
},
["[DNT] Pickaxe Attack 1h Snow Poof"] = {
394206,
},
["Transmutación"] = {
394207,
},
["Plantar semilla propagadora de las Islas Dragón"] = {
394208,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Propagando lanzamiento de esqueje"] = {
394213,
394231,
394236,
394247,
394248,
394249,
394250,
394251,
394252,
},
["Inspiración cruel"] = {
394215,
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
["Abertura sombría"] = {
394235,
440208,
},
["[DNT] Gelikyr Flavor - Self Ping"] = {
394241,
},
["Abertura de caos"] = {
394243,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 01"] = {
394245,
},
["Epifanía cruel"] = {
394253,
},
["Degollador de cobalto"] = {
394258,
394259,
},
["Lanzar trampa para cangrejos"] = {
394261,
394266,
394270,
},
["Ira del Rompemundos"] = {
394262,
394267,
394268,
394269,
},
["Rajadura sañosa"] = {
394263,
394264,
394265,
},
["[DNT] Ensnaring Trap"] = {
394271,
},
["Trampa para cangrejos"] = {
394272,
},
["Plantar semilla agitada de las Islas Dragón"] = {
394273,
},
["Pose de gólem"] = {
394274,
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
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 02"] = {
394279,
},
["Crear orden inquieto"] = {
394280,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 03"] = {
394281,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 04"] = {
394282,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 05"] = {
394283,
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
["Ensartador acuático"] = {
394288,
},
["Marcado para la mrrrghhte"] = {
394291,
},
["Desestabilización de llamas"] = {
394293,
394295,
},
["Bubbled [DNT]"] = {
394297,
406721,
},
["Orden letal"] = {
394298,
},
["Llama inestable"] = {
394299,
394300,
394301,
394302,
},
["Recuerdo de un mariscal atormentado"] = {
394304,
394305,
},
["Objeto inamovible"] = {
394307,
},
["Muerte inmediata"] = {
394309,
},
["Instigar"] = {
394311,
},
["Juego de té de hueso de ballena"] = {
394317,
},
["Juego de té de dragón"] = {
394318,
},
["Estratagema secreta"] = {
394320,
},
["Estratagema engañosa"] = {
394321,
},
["Explosivos de la expedición"] = {
394322,
},
["Carga liberadora"] = {
394323,
},
["Brillo tenue"] = {
394335,
},
["Púa salada"] = {
394336,
},
["Lecho reactivo"] = {
394340,
394347,
},
["Drenar agua"] = {
394345,
394348,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["Zarpa helada"] = {
394355,
},
["[DNT] Alvin the Anvil is, in fact, an Anvil"] = {
394363,
394364,
},
["Puntería afilada"] = {
394366,
},
["[DNT] 10FX Earth Beam"] = {
394370,
},
["En el blanco"] = {
394371,
},
["[DNT] Eating Dragonfruit"] = {
394372,
},
["¡Cuánto estilo, de nuevo!"] = {
394379,
},
["Pegote de descomposición"] = {
394381,
394382,
394383,
},
["Mira concentrada"] = {
394384,
},
["Zeldis Sunglasses stolen [DNT]"] = {
394387,
},
["Tromba bestial"] = {
394388,
},
["[DNT] Taivan has Stopped Self Version"] = {
394389,
},
["Melodías olvidadas"] = {
394392,
},
["[DNT] Hold Watering Can"] = {
394396,
},
["Rugido voraz"] = {
394399,
},
["Potencial sin límites"] = {
394402,
},
["Anulación de pasajero secundario"] = {
394407,
},
["Concentración estelar"] = {
394412,
},
["Tocar el cosmos"] = {
394414,
394451,
450356,
450360,
},
["Recién templado"] = {
394420,
},
["¡Regado!"] = {
394424,
},
["Carga invertida"] = {
394425,
394549,
},
["Estabilizar llama"] = {
394427,
394482,
},
["Ira de nokhud salvaje"] = {
394429,
},
["[DNT] Ping Gerithus"] = {
394445,
},
["Toxinas paralizadoras"] = {
394450,
},
["Llamarada de la vigilante del linaje"] = {
394452,
394453,
},
["Barrera de la vigilante del linaje"] = {
394455,
394456,
},
["Resonancia de glifo de dragón"] = {
394458,
394515,
394517,
394518,
394521,
394522,
394523,
394526,
394529,
394537,
394538,
394539,
394541,
394542,
394543,
394545,
394546,
394547,
394548,
394551,
394553,
394554,
394555,
394556,
394557,
394592,
394594,
394600,
394601,
394605,
394611,
394612,
394626,
394627,
394629,
394630,
394631,
394632,
394633,
394634,
394635,
394636,
394637,
394638,
394650,
394655,
394656,
394657,
403266,
403310,
403312,
403314,
403316,
403322,
403324,
403328,
404998,
405023,
405026,
405027,
405031,
405033,
405034,
405037,
425984,
425985,
425987,
425988,
425989,
425990,
425991,
425993,
},
["Inspirado por escarcha y fuego"] = {
394460,
},
["Inspirado por fuego y tierra"] = {
394461,
},
["Inspirado por escarcha y tierra"] = {
394462,
},
["Rugido ardiente"] = {
394464,
395427,
398981,
},
["Erupción de tierra"] = {
394470,
394473,
394476,
},
["Life Pools Landing Timeline Scene Cancel [DNT]"] = {
394481,
},
["Review Box Used [DNT]"] = {
394484,
},
["Ráfaga bramante"] = {
394485,
394838,
454945,
454948,
},
["Devastación abrasadora"] = {
394487,
394488,
394489,
},
["No es el bote que buscas"] = {
394490,
394491,
},
["Pisotón eruptivo"] = {
394492,
394494,
394508,
394665,
1214190,
1221383,
},
["Brote volcánico"] = {
394496,
394499,
394501,
394502,
394503,
462317,
462318,
462469,
},
["Sanación sangrienta"] = {
394504,
},
["Códice elemental de máximo poder"] = {
394505,
},
["Magma giratorio"] = {
394506,
394535,
},
["Placa abrasadora"] = {
394509,
},
["Erupciones del Vacío"] = {
394512,
394513,
394516,
394519,
394524,
417890,
417891,
417893,
},
["Arroyo impetuoso"] = {
394525,
394530,
},
["Llama rebosante"] = {
394528,
394560,
394561,
394562,
},
["Licuadora temporal"] = {
394544,
},
["Fuerza luminosa"] = {
394550,
},
["Detonación de llamas"] = {
394558,
394619,
},
["Sangrevida vigorosa"] = {
394559,
394570,
},
["Rugido violento"] = {
394563,
},
["Crecimiento crítico"] = {
394565,
},
["Sangrevida floreciente"] = {
394571,
},
["Furia frígida"] = {
394573,
394708,
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
},
["Resucitar sabueso"] = {
394591,
},
["Rugido doloroso"] = {
394598,
},
["Entramado de luz"] = {
394609,
},
["Sunglasses stolen slime pulse [DNT]"] = {
394613,
},
["Zeldis Ooze found [DNT]"] = {
394617,
},
["Torques de tiempo pasado"] = {
394621,
},
["Escudo de absolución"] = {
394624,
},
["Carga rápida"] = {
394639,
},
["Embate congelado"] = {
394641,
},
["Croa tóxico"] = {
394642,
},
["Cornada despiadada"] = {
394647,
},
["Rocío putrefactor"] = {
394649,
394654,
394659,
},
["Acumulación sísmica"] = {
394651,
},
["Enfermedad de intestinos grasosos"] = {
394658,
},
["Cosecha venenosa"] = {
394660,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["Vómito de tripas"] = {
394662,
},
["Expulsar babas"] = {
394663,
394666,
394668,
394690,
394691,
},
["Chispa de luz"] = {
394667,
},
["Maestría elemental"] = {
394670,
},
["Force: Teleport to Docks [DNT]"] = {
394671,
394742,
398440,
},
["Vorágine de elementos"] = {
394677,
},
["[DNT] Inside The Tower"] = {
394678,
},
["Vorágine de caos"] = {
394679,
},
["Orb Lightning Run Away"] = {
394682,
394684,
},
["Oleada fundida"] = {
394685,
394688,
394694,
},
["Escarcha rebosante"] = {
394686,
394710,
394711,
394712,
},
["Despertar el alma"] = {
394692,
},
["Storm Announcement [DNT]"] = {
394695,
},
["Detonación de escarcha"] = {
394705,
394706,
},
["Recuerdo de Tyr"] = {
394713,
},
["Aliado de la Luz"] = {
394714,
394715,
},
["Ira del río"] = {
394717,
},
["Mención de Tutaqan"] = {
394718,
},
["Aplastadiques"] = {
394721,
},
["Luz deflectora"] = {
394727,
},
["Tierra rebosante"] = {
394728,
394732,
394734,
394735,
},
["Enfoque de rezo"] = {
394729,
},
["Inspiración totémica"] = {
394733,
},
["Exp"] = {
394736,
},
["Dientes de sable sañoso"] = {
394737,
394738,
},
["Raszageth Convo (DNT)"] = {
394740,
},
["Showdown (DNT)"] = {
394741,
},
["Messy Eating [DNT]"] = {
394744,
},
["Tormenta rebosante"] = {
394748,
394751,
394752,
394753,
},
["Detonación de tormenta"] = {
394749,
394750,
},
["Breve excursión"] = {
394754,
},
["Sirviente de Khadgar"] = {
394759,
},
["Sin aura de montura"] = {
394761,
400539,
},
["Ráfaga fluida"] = {
394762,
394764,
},
["Tajo de revés"] = {
394763,
},
["Destrucción arcana"] = {
394767,
},
["Tormenta electrificada"] = {
394768,
394769,
394773,
},
["[DNT] Move Boss to Cosmetic Phase"] = {
394772,
},
["Cultivar"] = {
394774,
394798,
395015,
},
["Meteoro llameante"] = {
394776,
},
["Tifón de Ty'fón"] = {
394779,
394782,
},
["Cómo entrenar a tu dragonante"] = {
394788,
},
["Ritmo del cervecero"] = {
394797,
},
["Explosión de piedra"] = {
394800,
},
["Ciclón furibundo"] = {
394807,
394814,
394817,
},
["Puñetazo en llamas"] = {
394811,
},
["Desestabilización de escarcha"] = {
394818,
394825,
396898,
},
["Rugido intenso"] = {
394824,
396610,
},
["[DNT] Cancel Primalist RP"] = {
394830,
},
["¡Hora del peligro!"] = {
394831,
},
["Notificación de glifo"] = {
394835,
},
["Kill Credit: Hunt Complete"] = {
394836,
},
["Desestabilización de tierra"] = {
394837,
394841,
396903,
},
["Tierra inestable"] = {
394842,
394844,
394846,
394847,
426920,
},
["Avalancha de rocas"] = {
394843,
394853,
394865,
},
["Heridas sépticas"] = {
394845,
},
["Maddened By Storm [DNT]"] = {
394850,
},
["Kill Credit: Dragonbane Keep Complete"] = {
394851,
},
["Bonificación de enfrentamiento superado"] = {
394852,
395044,
395046,
395047,
395048,
},
["Desestabilización de tormenta"] = {
394856,
394859,
396905,
},
["Tormenta inestable"] = {
394860,
394862,
394866,
394867,
396821,
},
["Descenso en picada bronce"] = {
394861,
},
["Infusión de vileza"] = {
394863,
},
["Machaque de huesos"] = {
394869,
394886,
},
["Estabilizar escarcha"] = {
394870,
394874,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Kill Credit: Feast Complete"] = {
394877,
},
["Estabilizar tierra"] = {
394878,
394880,
},
["Seguidilla salvaje"] = {
394879,
},
["Estabilizar tormenta"] = {
394881,
394883,
},
["Marcar a Kalendormu"] = {
394882,
394945,
},
["Arremetida fracturante"] = {
394887,
394891,
394897,
394901,
394905,
394907,
394911,
},
["Oportunista brutal"] = {
394888,
},
["Omisión de Ciudadela Obsidiana"] = {
394889,
},
["Phase: NEVER [DNT]"] = {
394892,
},
["Cayada flamígera"] = {
394893,
394898,
},
["Hojas punzantes"] = {
394894,
},
["Arremetida colosal"] = {
394895,
394900,
434920,
436200,
436203,
436217,
436220,
436255,
436256,
443293,
443299,
443382,
443412,
443493,
443495,
443497,
443768,
443776,
},
["Infusión macabra"] = {
394899,
},
["Embate ardiente"] = {
394903,
415408,
415409,
},
["Erupción escalofriante"] = {
394912,
},
["Old Gods! [DNT]"] = {
394913,
},
["Mining Gear Equipped (DNT)"] = {
394914,
},
["Reserve Shard: Transport (Horde) [DNT]"] = {
394915,
},
["[DNT] Searing Meat"] = {
394916,
},
["Reserve Shard: Transport (Alliance) [DNT]"] = {
394919,
},
["Destrucción sísmica"] = {
394921,
394922,
},
["Luz de la creación"] = {
394927,
395998,
},
["Némesis del cielo"] = {
394928,
397118,
397119,
397478,
},
["Baile doble"] = {
394930,
},
["Cazaemociones"] = {
394931,
},
["Caos bullente"] = {
394934,
},
["Eye of the Storm VFX"] = {
394939,
},
["Croar miserable"] = {
394940,
394941,
394942,
},
["Patadas de ímpetu fluido"] = {
394944,
},
["Puños de ímpetu fluido"] = {
394949,
394951,
},
["[DNT] Homeward Hound Vehicle Safety"] = {
394955,
},
["Dracthyr Stylish Hat [DNT]"] = {
394957,
},
["Almas decrépitas"] = {
394958,
},
["[DNT] Earth Dissolve In"] = {
394960,
413400,
},
["Congregación de sombras"] = {
394961,
},
["[DNT] Frost Dissolve In"] = {
394962,
},
["Ensueños oscuros"] = {
394963,
},
["Explosión de carámbano"] = {
394977,
},
["Estalactitas impactantes"] = {
394982,
394987,
394989,
},
["Puyazo ligero"] = {
394983,
},
["Piercing Whispers [DNT]"] = {
394990,
},
["Observing Whispers [DNT]"] = {
394991,
},
["Maddening Whispers [DNT]"] = {
394992,
},
["Toque de hielo"] = {
394994,
},
["QA Combat Test Trinket 2 (On Use Effect)"] = {
394995,
},
["[DNT] Update Player Phase/Auras After 14 Sec"] = {
395000,
},
["[DNT] Transport: Create Area Trigger"] = {
395002,
},
["Remate maestro"] = {
395003,
},
["Energía detonante"] = {
395006,
},
["[DNT] Bud Check"] = {
395011,
},
["Espada de vanguardia"] = {
395014,
},
["Dispersión de lava"] = {
395016,
395017,
},
["Infusión de las tormentas"] = {
395029,
1258889,
},
["[DNT] Flying Aggro Trigger"] = {
395030,
},
["[DNT] Flyer Enters Combat - Land Near Target"] = {
395031,
452248,
},
["[DNT] Scene 02 - Conversation"] = {
395033,
},
["[DNT] Ready Dragon"] = {
395034,
},
["[DNT] Not Ready"] = {
395036,
},
["[DNT] Force to Summon Dragon"] = {
395038,
},
["Alma consumida"] = {
395045,
},
["Ahuyentar"] = {
395049,
},
["Rocío de brebaje de carámbano"] = {
395050,
},
["Keep Icicle Brew Handy [DND]"] = {
395051,
},
["Channel: Earth to Target (Stunned) (Between Hands) [DNT]"] = {
395053,
},
["Fuego fundido"] = {
395054,
395243,
},
["[DNT] Conversation Aura"] = {
395055,
1303305,
},
["Piedra cegadora obsidiana"] = {
395058,
},
["Vínculo de tierra"] = {
395061,
},
["[DNT] Granyth Energy Drain"] = {
395070,
},
["conversation test [DNT]"] = {
395071,
},
["Infinito"] = {
395074,
401218,
404159,
404163,
404377,
404390,
404398,
404399,
404401,
404412,
404414,
404416,
404567,
405653,
407257,
408021,
410510,
410815,
412028,
412335,
412336,
413624,
413659,
415478,
416276,
416277,
416960,
421685,
427924,
},
["[DNT] Tuskarr Holding Lantern"] = {
395075,
},
["Desembuchar lava"] = {
395079,
395080,
395082,
395084,
395086,
395094,
},
["[DNT]Corrupt Soul"] = {
395083,
},
["[DNT] Khadgar Ready State"] = {
395089,
},
["Vástago"] = {
395095,
},
["Garfas flamígeras"] = {
395097,
},
["Esperando a Quelonia Errante"] = {
395098,
},
["Cazador de ofertas"] = {
395099,
},
["Franja de suela"] = {
395103,
395104,
395105,
395106,
395107,
},
["Sola Mors"] = {
395108,
},
["Machaque nefasto"] = {
395109,
},
["Cielos divididos"] = {
395110,
},
["Mandilava"] = {
395112,
395113,
},
["Eructo flamígero"] = {
395115,
},
["Can Have Fallingwater Blessing Outside Misty Vale [DNT]"] = {
395120,
},
["Temblor estruendoso"] = {
395121,
395125,
420149,
428140,
428143,
},
["DNT - Iskaara Tuskarr - Rank 03 Unlock Quest"] = {
395138,
},
["DNT - Iskaara Tuskarr - Rank 04 Unlock Quest"] = {
395139,
397062,
},
["DNT - Iskaara Tuskarr - Rank 06 Unlock Quest"] = {
395140,
},
["DNT - Iskaara Tuskarr - Rank 07 Unlock Quest"] = {
395141,
},
["DNT - Iskaara Tuskarr - Rank 09 Unlock Quest"] = {
395142,
},
["DNT - Iskaara Tuskarr - Rank 10 Unlock Quest"] = {
395143,
},
["DNT - Iskaara Tuskarr - Rank 11 Unlock Quest"] = {
395144,
397064,
},
["DNT - Iskaara Tuskarr - Rank 12 Unlock Quest"] = {
395145,
},
["DNT - Iskaara Tuskarr - Rank 13 Unlock Quest"] = {
395146,
},
["DNT - Iskaara Tuskarr - Rank 16 Unlock Quest"] = {
395147,
},
["Llamado del viento"] = {
395148,
},
["Poder de ébano"] = {
395152,
395296,
404269,
411349,
412707,
413654,
423803,
426404,
},
["Saco inmaculado de tesoros de croa"] = {
395155,
},
["Saco pesado de tesoros de croa"] = {
395156,
},
["¡Puñetazo inesperado!"] = {
395161,
},
["Prototemblor"] = {
395163,
395164,
395165,
395166,
},
["Cancel Pulling Weeds [DNT]"] = {
395170,
},
["Wearing Several Hot Springs Lei [DNT]"] = {
395171,
},
["Pellizco ardiente"] = {
395173,
395177,
},
["Display Campaign (DNT)"] = {
395176,
},
["¡Cuiiic!"] = {
395179,
},
["Reconocimiento con la Expedición Dragontina"] = {
395181,
},
["Defensa adepta"] = {
395182,
},
["Abandono temerario"] = {
395183,
396749,
},
["Herbalism Tool Equipped (DNT)"] = {
395185,
},
["Ráfaga de tormenta"] = {
395203,
395204,
395206,
},
["Reconocimiento con el Acuerdo de Valdrakken"] = {
395209,
},
["Sangrado temerario"] = {
395212,
},
["[DNT] Trapped Warden Cosmetic"] = {
395218,
},
["In Upper Seat of the Aspects [DNT]"] = {
395219,
},
["Llama destrozadora"] = {
395222,
395224,
395225,
395226,
395227,
395228,
},
["Reaparición de vendedor"] = {
395223,
},
["[DNT] Kill Credit: Watched SotA IGC"] = {
395229,
},
["Tuskarr Weapon Ready [DNT]"] = {
395230,
},
["Carga espiritual"] = {
395231,
395234,
395237,
395238,
1288300,
},
["[DNT] Colossal Causality - Death Cosmetic"] = {
395232,
},
["[DNT] Bloodelf hurt"] = {
395233,
1257109,
},
["Set All Profession Skills to 100"] = {
395235,
},
["Fiebre de Enkine"] = {
395240,
},
["Descarga verde"] = {
395244,
395245,
},
["Check Threat List for Wranglers [DNT]"] = {
395251,
},
["Tempestad agitada"] = {
395254,
395259,
395262,
},
["Orbes atronadores"] = {
395256,
},
["Orbe atronador"] = {
395260,
426748,
426757,
436742,
436789,
436794,
},
["Potenciado por el aire"] = {
395264,
},
["Mena iridiscente"] = {
395269,
},
["Arremetida arcana"] = {
395270,
395271,
395279,
395406,
395412,
395586,
395665,
395666,
395670,
395671,
395676,
395677,
395678,
395679,
},
["Intensidad de la tormenta"] = {
395272,
395341,
},
["Aluvión eléctrico"] = {
395273,
395278,
},
["Flor onírica"] = {
395275,
},
["Turn in Convo [DNT]"] = {
395276,
},
["Teletransporte: Valdrakken"] = {
395277,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["Cuero curioso"] = {
395282,
},
["Explosión electrificada"] = {
395285,
},
["Portal: Valdrakken"] = {
395286,
395289,
},
["Efecto de portal: Valdrakken"] = {
395287,
},
["Capa del fuego interior"] = {
395290,
},
["Capa de vida deforme"] = {
395293,
},
["Explorers Wagon Light Load [DNT]"] = {
395294,
},
["Embate titánico"] = {
395299,
395301,
},
["Catástrofe azur"] = {
395300,
395302,
395304,
395309,
395310,
395312,
395314,
395334,
395337,
395338,
395339,
},
["Fishing [DNT]"] = {
395305,
397439,
},
["[DNT] Water Channel"] = {
395307,
},
["Area Trigger: Turn In (Circle + Arrow) [DNT]"] = {
395308,
451468,
466549,
1256034,
1259642,
},
["Emanación arcana"] = {
395319,
395343,
395348,
395597,
395740,
395741,
},
["[DNT] RP Bed Jump"] = {
395320,
},
["Skinning Tool Equipped (DNT)"] = {
395335,
},
["Domando protodracos"] = {
395340,
},
["Remove Visible Aura [DNT]"] = {
395344,
},
["Trampas explosivas"] = {
395346,
395347,
395359,
395361,
},
["Ser fragmentado"] = {
395351,
395352,
395353,
},
["[DNT] Cancel Player Stormbuff"] = {
395356,
},
["Channel: Show-Off (Multiple Elements) [DNT]"] = {
395357,
},
["Reconocimiento con los Centauros Maruuk"] = {
395358,
},
["Colmillarr libre"] = {
395360,
},
["Heridas con sal"] = {
395362,
395364,
},
["[DNT] Drop Toy"] = {
395365,
},
["Campo eléctrico"] = {
395366,
395367,
},
["Defensor de repetición"] = {
395368,
395370,
},
["Fishing Tool Equipped (DNT)"] = {
395369,
},
["Boss Emote to Wranglers [DNT]"] = {
395371,
},
["Proteger a Flynn"] = {
395373,
},
["Vendaval arremolinado"] = {
395377,
395379,
395380,
395381,
395382,
395383,
},
["Estampida primigenia"] = {
395378,
397085,
397086,
397087,
},
["Fatalidad giratoria"] = {
395385,
395386,
395387,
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
["Prelanzamiento de aliento"] = {
395403,
},
["[DNT] Destroyer Death Ping"] = {
395405,
},
["Iridikron encarcelado"] = {
395409,
},
["[DNT] Destroyer Spawn Ping"] = {
395410,
},
["Vyranoth encarcelado"] = {
395411,
},
["Marca de fuego de jade"] = {
395413,
395414,
},
["Medicina de contacto"] = {
395416,
395428,
},
["Subidón de adrenalina mejorado"] = {
395422,
395424,
},
["El gran ladrón de mamuts"] = {
395425,
405751,
405752,
405759,
},
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["Moldear tempestad"] = {
395433,
395435,
},
["Botas pistopez"] = {
395436,
},
["Explosión de botas pistopez"] = {
395438,
},
["Ranas viscosas"] = {
395440,
395444,
395445,
},
["[DNT] Gunfish Boots - Override Button"] = {
395441,
},
["[DNT] Obtain Primal Bear Cub"] = {
395443,
},
["Sigilos de alma"] = {
395446,
},
["Rugido de vórtice"] = {
395448,
395450,
395453,
395454,
},
["Interceptor"] = {
395452,
1300582,
},
["DNT - Dragonscale Expedition - Rank 06 Unlock Quest"] = {
395455,
},
["DNT - Dragonscale Expedition - Rank 08 Unlock Quest"] = {
395456,
},
["Quest Highlight Control [DNT]"] = {
395462,
},
["Estallido de corriente ascendente"] = {
395464,
395480,
395486,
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
["Vientos incesantes"] = {
395489,
395491,
395759,
},
["Celeridad desdeñosa"] = {
395492,
395495,
395498,
},
["Relámpago salvaje"] = {
395493,
395497,
395503,
395508,
474015,
474016,
474017,
474018,
474019,
1214327,
},
["[DNT] Back to the Seat of the Aspects"] = {
395502,
},
["Caos atronador"] = {
395504,
395509,
395511,
395513,
395514,
},
["Adoración perezosa"] = {
395505,
395516,
395517,
395518,
395532,
395535,
},
["Descarga de tiempo"] = {
395506,
395507,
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
["Devoratormentas"] = {
395548,
395818,
395884,
395885,
395887,
395889,
},
["Inferno viviente"] = {
395551,
395553,
395554,
395556,
},
["[DNT] Cosmetic Spawn State"] = {
395566,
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
["[DNT] Generic - 10s Fear"] = {
395582,
},
["Conjunto: Armadura de tela de Gladiador desencadenado"] = {
395583,
},
["Reconocimiento con los Colmillarr de Iskaara"] = {
395584,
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
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["Tiempo preparado"] = {
395601,
395602,
395603,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["Chillido de flacirabajo"] = {
395606,
},
["Arcane Energy [DNT]"] = {
395607,
},
["Cerradura congelada"] = {
395608,
},
["Cerradura ígnea"] = {
395610,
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
["Aliado plumazul"] = {
395622,
395623,
},
["Agrandando caracol"] = {
395626,
395632,
},
["[DNT] Send Event: Personal Clones"] = {
395631,
},
["[DNT] Card - Self (YGR)"] = {
395633,
},
["Horrific Conjuration [DNT]"] = {
395634,
},
["Scene [dnt]"] = {
395635,
},
["[DNT]Hunting Party - Zone 2 - Aura - Timer"] = {
395636,
},
["[DNT]Hunting Party - Zone 3 - Aura - Timer"] = {
395637,
},
["[DNT]Hunting Party - Zone 4 - Aura - Timer"] = {
395638,
},
["Conjuro horroroso"] = {
395639,
395640,
395641,
395642,
395643,
395645,
395649,
},
["Forjado en la escarcha"] = {
395646,
},
["Estallido ígneo"] = {
395647,
},
["Estallido acuático"] = {
395648,
},
["Tormento arcano"] = {
395650,
395651,
1278280,
1278777,
1278781,
1278787,
1278904,
1278905,
1278931,
1278972,
1279016,
},
["Soltar pelota"] = {
395657,
},
["Shatter Illustrious Insight (DNT)"] = {
395662,
},
["Combine Lesser Illustrious Insight (DNT)"] = {
395663,
},
["[DNT] Spawn State"] = {
395664,
},
["[DNT] Active State"] = {
395672,
430425,
},
["Dummy Aura Spawn [DNT]"] = {
395673,
398822,
399936,
},
["Preparación para la batalla"] = {
395675,
},
["Testing [DNT]"] = {
395682,
400609,
},
["Animar núcleo terráneo"] = {
395683,
395684,
},
["Bramido bruto"] = {
395685,
},
["Brute Energize Aura [DNT]"] = {
395689,
},
["Relámpagos infundidos"] = {
395691,
408387,
},
["Brutalidad salvaje"] = {
395692,
395697,
395699,
395704,
395708,
395709,
395710,
395711,
395712,
395713,
395714,
395747,
396017,
396244,
396245,
},
["Brute Energize Aura Viz [DNT]"] = {
395693,
},
["Mordisco sorpresivo"] = {
395695,
},
["Pulverización de las Islas Dragón"] = {
395696,
},
["Pellejo con escamas lustrosas"] = {
395700,
},
["Arcanocristales surtidos"] = {
395705,
},
["Cuero denso"] = {
395706,
},
["Ascensión primigenia"] = {
395707,
395783,
},
["Insertar moneda"] = {
395716,
},
["Tierras de las Sombras seleccionadas"] = {
395719,
397733,
},
["Place Toy 01 T1"] = {
395720,
},
["Toy - onSpawn"] = {
395723,
},
["Cañón arcoluz"] = {
395724,
395729,
397885,
},
["Gain Prize -  Toy  01"] = {
395726,
},
["Teletransporte: Valle de Alterac"] = {
395727,
},
["Anim Replacement Set"] = {
395731,
395732,
395733,
395748,
},
["Explorer Cat Hat [DNT]"] = {
395738,
},
["Regreso del Fin"] = {
395739,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Salva de descargas de magma"] = {
395756,
},
["Forja refundida"] = {
395763,
395764,
395765,
},
["Equipo arcoluz"] = {
395770,
},
["Prospectar núcleo rúnico"] = {
395772,
},
["Soltar pez en el hielo"] = {
395782,
},
["In Fishing Hole: Over Water [DNT]"] = {
395785,
},
["Estanques de Vida Rubí"] = {
395786,
},
["[DNT]RP Player Range Check Area Trigger"] = {
395788,
},
["Teletransporte: Bastión Lobo Gélido"] = {
395790,
},
["Tabla de surf espantosa"] = {
395791,
},
["Piedra de hogar de Thrall"] = {
395792,
398099,
},
["¡Robo!"] = {
395794,
395858,
},
["Channel: Hold Surfboard Overhead (Kid) [DNT]"] = {
395801,
},
["Iniciar selección del jugador"] = {
395806,
419532,
},
["Caperuza añejada de perito"] = {
395807,
},
["Channel: Hold Surfboard On Side [DNT]"] = {
395808,
},
["Cordón añejado de perito"] = {
395809,
},
["Golpe triturahuesos"] = {
395810,
395811,
},
["Guantes añejados de perito"] = {
395813,
},
["Pantalones añejados de perito"] = {
395814,
},
["Sobrehombros añejados de perito"] = {
395815,
},
["Núcleo magmático"] = {
395816,
},
["Barrera de escarcha"] = {
395817,
395820,
396005,
},
["Furia inmortal"] = {
395819,
},
["Bendición de escarcha"] = {
395821,
395898,
},
["[DNT] Show Menu"] = {
395822,
},
["[DNT] Contribution Made (10)"] = {
395823,
},
["Cortes dentados"] = {
395824,
395832,
},
["onInteract with Toy (cap)"] = {
395825,
},
["Cornada cercenante"] = {
395827,
},
["Beso de Ohn'ahra"] = {
395830,
},
["Relámpago desgarrador"] = {
395833,
},
["Almófar fortalecido de trotallamas"] = {
395839,
},
["Channel: Surfboard On Back [DNT]"] = {
395840,
},
["Giro salvaje"] = {
395841,
395842,
1243462,
1243464,
1243782,
1315567,
1315568,
},
["Cinturón de anillas fortalecido de trotallamas"] = {
395844,
},
["Mandiletes fortalecidos de trotallamas"] = {
395845,
},
["Musleras fortalecidas de trotallamas"] = {
395847,
},
["Pinchos fortalecidos de trotallamas"] = {
395851,
},
["Caída de piedras"] = {
395854,
395856,
395857,
423912,
423915,
423916,
},
["Azote mugriento"] = {
395855,
},
["Grito mortificador"] = {
395859,
},
["Cinturón experto del pionero"] = {
395863,
},
["Capucha experta del pionero"] = {
395864,
},
["Guantes expertos del pionero"] = {
395865,
},
["Leotardos expertos del pionero"] = {
395867,
},
["Hombreras expertas del pionero"] = {
395868,
},
["Soliloquio soporífero"] = {
395872,
},
["Wakeboarding Rope [DNT]"] = {
395876,
},
["[DNT] Spirit of Thunder Ridge Wisp Visual"] = {
395877,
},
["Guanteletes expertos de expedicionario"] = {
395879,
},
["Bufas expertas de expedicionario"] = {
395880,
},
["Grebas expertas de expedicionario"] = {
395881,
},
["Yelmo experto de expedicionario"] = {
395883,
},
["Coselete de placas de expedicionario"] = {
395886,
},
["Surf Exit [DNT]"] = {
395890,
},
["[DNT] Hornswog Chorus Event Timer - Sound Only"] = {
395891,
},
["Lecho en erupción"] = {
395893,
395894,
395895,
395896,
398067,
},
["Pisotón helado"] = {
395899,
},
["Pies firmes"] = {
395900,
},
["[DNT] Restrict Player Targeting"] = {
395901,
},
["Paso escalofriante"] = {
395902,
395903,
},
["Corte congelante"] = {
395924,
},
["Rencor de la tormenta"] = {
395929,
395930,
},
["Aire lúcido"] = {
395932,
},
["Auto-Grant Talent [DNT]"] = {
395933,
395945,
},
["Invocar tótem necrótico"] = {
395934,
395935,
},
["Escarcha lúcida"] = {
395940,
},
["Mutilación arrasadora"] = {
395942,
},
["Moco agostador"] = {
395943,
},
["Aura abrumadora"] = {
395944,
},
["Ráfaga purulenta"] = {
395947,
395949,
395950,
},
["Baba abrasadora"] = {
395948,
},
["Escoria de babosa"] = {
395951,
},
["Tejido de maná"] = {
395954,
395955,
395956,
395957,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
},
["Guardamuñecas aliadas de compañerismo"] = {
395959,
},
["Tierra lúcida"] = {
395960,
},
["[DNT] Cancel All Private Conversations"] = {
395966,
},
["Trituradora de acero"] = {
395967,
},
["Hielo desmoronado"] = {
395969,
395970,
},
["Bendición de cronomántico"] = {
395971,
},
["Aceleramiento temporal"] = {
395972,
},
["Edge Highlight (Yellow) + Transparency [DNT]"] = {
395973,
},
["Lleva unas gafas de sol para la nieve."] = {
395978,
},
["[DNT] Kill Credit - Harleen Cued"] = {
395979,
},
["Armamentos sobrecalentados"] = {
395982,
},
["Armamentos de la escama purificadores"] = {
395983,
},
["Soparvisión adecuada"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["Armamentos de calor virulento"] = {
395989,
},
["Colisión torrencial"] = {
395991,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["Demostración territorial"] = {
396001,
396003,
},
["Picotazo sañoso"] = {
396007,
456147,
},
["Lágrimas de dolor"] = {
396008,
396009,
396010,
},
["Corriente descendente"] = {
396012,
396014,
396015,
},
["Ataque de ira"] = {
396018,
},
["Barrera dorada"] = {
396020,
396021,
396029,
},
["Púas fundidas"] = {
396022,
},
["Rugido incinerador"] = {
396023,
},
["Púa fundida"] = {
396024,
396025,
396026,
396028,
},
["Fisuras fundidas"] = {
396030,
},
["Fisura fundidas"] = {
396031,
},
["Falla flamígera mayor"] = {
396033,
396094,
396099,
},
["Aura tranquilizante"] = {
396034,
},
["Aluvión tempestuoso"] = {
396036,
},
["Explosión electrificante"] = {
396037,
396038,
},
["Capitán flamascama"] = {
396039,
},
["Defensa adamantina"] = {
396041,
1227345,
1240833,
},
["Hermanos de nido"] = {
396043,
},
["Explosión de granizo"] = {
396044,
1307297,
},
["Corazón retorcido"] = {
396046,
},
["[DNT] Untargetable VFX"] = {
396048,
},
["[DNT] Play Movie - Dragonflight IKE"] = {
396049,
1240582,
},
["Carnada para tortugas"] = {
396053,
396095,
},
["Fuego lúcido"] = {
396055,
},
["Bandera de victoria de destructor"] = {
396058,
},
["Tótem de enfoque acuático"] = {
396059,
},
["Tótem de enfoque acuático - Desactivar"] = {
396060,
},
["Tótem de enfoque genérico - Desactivado"] = {
396064,
},
["Tótem potenciado"] = {
396066,
},
["Púas terráneas"] = {
396069,
},
["Siesta felina"] = {
396073,
},
["[DNT] Abandon Quest - Cancel Conversation"] = {
396080,
},
["Edema elemental"] = {
396084,
},
["Unidad transportadora de Kaja'Cola"] = {
396086,
396427,
466391,
471916,
471919,
471954,
},
["[DNT] Conversation - Avethyra"] = {
396090,
},
["Expendedora de Kaja'Cola"] = {
396096,
396097,
},
["Kaja'Cola: Carrera"] = {
396100,
},
["Kaja'Cola: Daño"] = {
396103,
},
["Kaja'Cola: Defensa"] = {
396104,
},
["Llamas hambrientas"] = {
396107,
},
["Update Phase Shift and Zone Auras (Demon Creator)"] = {
396110,
},
["Lluvia fétida"] = {
396115,
396116,
396117,
},
["Visión de vorquin esquivos"] = {
396118,
},
["Duplicador de S.E.G.U.R.O. 76C"] = {
396119,
401312,
},
["[DNT] Generic Sound Squisher - RTC Audio Annihilator"] = {
396120,
},
["Teletransporte: Grim Batol"] = {
396121,
},
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["Teletransporte: El Ataque Nokhud"] = {
396123,
},
["Teletransporte: La Bóveda Azur"] = {
396125,
},
["Teletransporte: Academia Algeth'ar"] = {
396126,
},
["Teletransporte: Uldaman: Legado de Tyr"] = {
396127,
},
["Teletransporte: Neltharus"] = {
396128,
},
["Teletransporte: Hondonada Frondacuero"] = {
396129,
},
["Teletransporte: Salas de Infusión"] = {
396130,
},
["Teletransporte: Templo del Dragón de Jade"] = {
396132,
473457,
473567,
},
["Raciones de calefacción personal"] = {
396133,
396404,
},
["Summon Predator (DND)"] = {
396134,
},
["Dispositivo de desviación de bananas"] = {
396135,
},
["Pensamientos peligrosos"] = {
396136,
396137,
396138,
396139,
},
["Inspiración artística"] = {
396140,
},
["Completando obra maestra"] = {
396141,
},
["Sensación de superioridad"] = {
396149,
396150,
396151,
396153,
396154,
},
["Sensación de inferioridad"] = {
396152,
},
["Arma afilada primigenia"] = {
396155,
396156,
396157,
},
["[DNT] Clear Beaver Dam"] = {
396160,
},
["Khaz'gorita"] = {
396162,
},
["Dragon Isles Blacksmithing Knowledge (DNT)"] = {
396163,
},
["Spirit Totem Cosmetic Effect [DNT]"] = {
396165,
},
["Piedra con carga elemental"] = {
396169,
},
["Tomar sol"] = {
396170,
},
["Polen infundido"] = {
396171,
},
["Todo lo que brilla es oro"] = {
396172,
396210,
},
["Hueso saturado"] = {
396173,
},
["Arenas de perfección temporal"] = {
396176,
},
["Dispositivo de hombre muerto"] = {
396181,
466313,
466520,
},
["Barriga llena del Festín Rubí"] = {
396184,
},
["Evocador de aumento"] = {
396186,
462074,
1256942,
},
["Foco temporal"] = {
396190,
},
["Dilatación de tiempo"] = {
396194,
},
["Mejora de ingeniería"] = {
396199,
},
["[DNT] Ruby Food Check"] = {
396202,
},
["¡Arrojar comida!"] = {
396203,
},
["Estimulante tóxico"] = {
396208,
396218,
},
["Montón de oro interesante"] = {
396213,
396214,
396215,
},
["Tormenta acechadora"] = {
396219,
},
["[DNT] Beaver Stuck Tracker"] = {
396221,
},
["Escurrirse"] = {
396224,
},
["Control de presencia"] = {
396225,
},
["[DNT] Beaver Stuck Tracker - Set Five Stacks"] = {
396227,
},
["Hold Fish (DNT)"] = {
396228,
396619,
397009,
},
["[DNT] Beaver Stuck Tracker - Remove One Stack"] = {
396229,
},
["Cometa de Yennu"] = {
396236,
},
["Slip Away Land (DNT)"] = {
396237,
},
["Armonización primigenia"] = {
396241,
396242,
396243,
397532,
},
["Tierra"] = {
396246,
396247,
396248,
405656,
405657,
},
["Estandarte de expedicionario"] = {
396255,
396256,
396257,
408319,
409870,
},
["Petroembate detonante"] = {
396264,
},
["Detonación petroembate"] = {
396265,
},
["Sufrimiento mortal"] = {
396266,
},
["Petroembate mortal"] = {
396267,
396268,
396269,
396271,
},
["DNT - Iskaara Tuskarr - Rank 17 Unlock Quest"] = {
396270,
},
["DNT - Iskaara Tuskarr - Rank 18 Unlock Quest"] = {
396272,
},
["DNT - Iskaara Tuskarr - Rank 19 Unlock Quest"] = {
396273,
},
["DNT - Iskaara Tuskarr - Rank 21 Unlock Quest"] = {
396274,
},
["DNT - Iskaara Tuskarr - Rank 23 Unlock Quest"] = {
396276,
},
["[DNT] Cancel Ruby Aura"] = {
396277,
},
["DNT - Iskaara Tuskarr - Rank 24 Unlock Quest"] = {
396279,
},
["Fish Out of Water (DNT)"] = {
396280,
},
["DNT - Iskaara Tuskarr - Rank 25 Unlock Quest"] = {
396281,
},
["DNT - Iskaara Tuskarr - Rank 27 Unlock Quest"] = {
396283,
},
["DNT - Iskaara Tuskarr - Rank 28 Unlock Quest"] = {
396285,
},
["DNT - Iskaara Tuskarr - Rank 29 Unlock Quest"] = {
396293,
},
["DNT - Iskaara Tuskarr - Rank 30 Unlock Quest"] = {
396294,
},
["Maintain Aura: Squire Torrick [DNT]"] = {
396295,
},
["Mensaje clandestino"] = {
396296,
},
["Dragons Reunited Fade (DNT)"] = {
396297,
},
["Need Sparks of Life [DNT]"] = {
396298,
},
["Barril de pólvora"] = {
396301,
1298916,
},
["Bomba de pólvora"] = {
396307,
396308,
},
["Conjunto de la Guardia del león"] = {
396309,
},
["[DNT] Trigger Conversation + Ping Summon"] = {
396312,
1256082,
},
["Propagar descomposición"] = {
396314,
},
["Salva de boleadoras"] = {
396316,
},
["[DNT] Under Lion's Pride"] = {
396321,
},
["[DNT] Teleport to Outside Titan Facility"] = {
396324,
},
["Enterramiento de escarcha"] = {
396326,
396327,
396329,
396331,
396335,
396374,
},
["Pulso tembloroso"] = {
396328,
},
["Golpe tormentoso"] = {
396330,
},
["Periodic Test [DNT]"] = {
396334,
},
["Fábrica de bolsillo"] = {
396336,
396337,
1214986,
1214993,
1216210,
1216258,
1216259,
1216351,
1216352,
1216547,
1216548,
1216549,
1216550,
},
["Dentellada fatal"] = {
396353,
},
["[DNT] Has Turtle Bait"] = {
396354,
},
["Disipación azur"] = {
396356,
396373,
},
["Más en onda que tú"] = {
396358,
},
["Tajo cegador"] = {
396360,
},
["Bomba de semillas"] = {
396362,
},
["Marca de viento"] = {
396364,
},
["Tormento frígido"] = {
396366,
},
["Rocío tóxico"] = {
396367,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["Marca de relámpago"] = {
396369,
},
["Destrucción glacial"] = {
396370,
399653,
},
["Semillas reunidas"] = {
396371,
},
["Poder convocado"] = {
396375,
},
["[DNT]Root Creature for Seed Bomb"] = {
396378,
},
["Salmón escurridizo"] = {
396381,
},
["Carnada de bakar"] = {
396383,
396387,
},
["Cristales endurecidos"] = {
396384,
},
["Rocío de magma"] = {
396386,
401342,
401345,
405673,
},
["Estrellamiento glacial"] = {
396388,
},
["Granizo glacial"] = {
396393,
396394,
},
["Raro"] = {
396396,
},
["Rustling Bush (DNT)"] = {
396397,
396433,
396636,
396655,
},
["Ventisca frígida"] = {
396399,
396400,
396401,
},
["[DNT] Scene 07 - Conversation"] = {
396405,
396408,
},
["Velocidad escurridiza"] = {
396407,
},
["Sobrecarga primigenia"] = {
396411,
},
["Dolphins [DNT]"] = {
396413,
},
["Explosión de huracán"] = {
396415,
},
["Portal al Bosque de Jade"] = {
396416,
},
["Highlight (DNT)"] = {
396419,
396420,
396422,
406537,
412016,
445543,
445592,
445595,
},
["Slippery Salmon Despawn Timer (DNT)"] = {
396421,
},
["Llamas primigenias"] = {
396432,
},
["Reclutar esbirro"] = {
396436,
},
["Tecnología resbaladiza"] = {
396437,
},
["[DNT] Test: Area Trigger Print"] = {
396440,
},
["Sombrero de expedicionario enorme"] = {
396443,
396444,
},
["Invasor de espacio personal"] = {
396446,
},
["Voraxian visits a boat [DNT]"] = {
396448,
},
["Flashy Rocks Aura"] = {
396449,
},
["Farol de mariposas"] = {
396450,
},
["[DNT] Butterfly Lantern"] = {
396453,
396456,
396458,
},
["Rocío cristalizador"] = {
396454,
},
["Poción de velocidad absurda"] = {
396457,
},
["[DNT] Major Storms Cooldown Timer"] = {
396459,
},
["Whelp Sitting on Head [DNT]"] = {
396461,
},
["DNT - Valdrakken Accord - Rank 03 Unlock Quest"] = {
396465,
},
["Manantial rejuvenecedor derretido"] = {
396466,
396472,
},
["Ruptura térrea"] = {
396467,
396474,
396488,
396489,
396495,
396496,
396503,
},
["Brecha de barrera"] = {
396469,
},
["DNT - Valdrakken Accord - Rank 05 Unlock Quest"] = {
396470,
},
["Stop Kal Highlight (DNT)"] = {
396471,
},
["Stop Dispel Highlight (DNT)"] = {
396473,
},
["Trozo de venda primordial"] = {
396481,
},
["Seleccionar bebida"] = {
396482,
},
["Colisión de burbujas"] = {
396486,
396492,
},
["Fuego convocado"] = {
396487,
},
["DNT - Valdrakken Accord - Rank 06 Unlock Quest"] = {
396490,
},
["Escarcha convocada"] = {
396494,
},
["DNT - Valdrakken Accord - Rank 07 Unlock Quest"] = {
396497,
},
["Highlight Check (DNT)"] = {
396499,
},
["Lanzar sombrero"] = {
396500,
421669,
},
["Runa perforapiedras"] = {
396501,
},
["Tierra convocada"] = {
396502,
},
["Relámpago convocado"] = {
396508,
},
["Experiencia desoxigenada"] = {
396509,
},
["Clear Highlights (DNT)"] = {
396510,
},
["Dragonriding Debug Glyph Test [DNT]"] = {
396516,
},
["¡Lanzamiento de lanza!"] = {
396528,
396531,
396838,
396841,
396842,
},
["[DNT] Throw Spear!"] = {
396533,
396534,
396843,
},
["Baila hasta morir"] = {
396539,
},
["Hombros gélidos"] = {
396540,
},
["[DNT] Near Raven Hill Mansion"] = {
396542,
},
["Bolsa de monedas perdida"] = {
396543,
},
["Suelo calcinado"] = {
396544,
},
["Ipko Ghost Transform [DNT]"] = {
396547,
},
["[DNT] Send Event: Play ARTC"] = {
396554,
},
["Estandarte de guerra de ira"] = {
396555,
396594,
397186,
},
["Cielos atronadores"] = {
396559,
},
["[DND] Quest Flag"] = {
396561,
},
["[DNT] Molten Boulder"] = {
396564,
},
["Dragons Reunited Cancel Fade (DNT)"] = {
396567,
},
["¡Tirón de soga!"] = {
396569,
396570,
396572,
396574,
},
["Escamas templadas"] = {
396571,
},
["DNT - Valdrakken Accord - Rank 09 Unlock Quest"] = {
396573,
},
["Arcane Ice [DNT]"] = {
396576,
},
["Cuerno de prontitud"] = {
396577,
396579,
396584,
396585,
396586,
396587,
},
["[DNT] Crystallized Steelshard Cosmetic Desaturate"] = {
396583,
},
["Bebiendo kafa"] = {
396589,
},
["Teletransporte: Costa Enjoyada"] = {
396591,
},
["Soñando con Glicinia"] = {
396593,
},
["Escarcha entumecedora"] = {
396595,
},
["Ecos de la tormenta"] = {
396597,
},
["DNT - Valdrakken Accord - Rank 10 Unlock Quest"] = {
396598,
},
["[DNT]Leave Area, play RTC2"] = {
396602,
},
["Balido estridente"] = {
396605,
},
["Piñardiente"] = {
396606,
396622,
},
["Account Unlock Garrison Talents"] = {
396612,
},
["Mordedura destructora"] = {
396613,
},
["Veneno pétreo"] = {
396614,
1298417,
1298418,
},
["Desgarro tempestuoso"] = {
396617,
},
["Tilapia retozante"] = {
396621,
},
["Polimorfia - Silla lujosa"] = {
396623,
},
["Fisura de tormenta"] = {
396624,
396649,
396779,
396801,
},
["Salpicadura de toxina"] = {
396625,
1292755,
1292757,
1292767,
1292770,
1292772,
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["Revisar bolsa de bienes útiles"] = {
396627,
456663,
},
["DNT - Valdrakken Accord - Rank 12 Unlock Quest"] = {
396628,
},
["Mordisco pútrido"] = {
396629,
1244931,
},
["DNT - Valdrakken Accord - Rank 13 Unlock Quest"] = {
396630,
},
["DNT - Valdrakken Accord - Rank 17 Unlock Quest"] = {
396632,
},
["Invocar añoñador (cangrejo gélido) - pesca en hielo"] = {
396633,
},
["Rustling Bush [DNT]"] = {
396634,
396662,
},
["DNT - Valdrakken Accord - Rank 18 Unlock Quest"] = {
396635,
},
["Brinco sangriento"] = {
396637,
396639,
411809,
427173,
427175,
427182,
},
["DNT - Valdrakken Accord - Rank 19 Unlock Quest"] = {
396638,
},
["Invocar croacitos"] = {
396642,
},
["[DNT] Timeless Sight"] = {
396644,
},
["Instinto salvaje"] = {
396645,
},
["Somnolencia esmeralda"] = {
396647,
},
["[DNT]Ice Bomb Area Trigger Spell Visual"] = {
396652,
},
["DNT - Valdrakken Accord - Rank 20 Unlock Quest"] = {
396656,
},
["DNT - Valdrakken Accord - Rank 15 Unlock Quest"] = {
396657,
},
["Saetas estruendosas"] = {
396659,
396660,
396661,
},
["DNT - Valdrakken Accord - Rank 21 Unlock Quest"] = {
396663,
},
["DNT - Valdrakken Accord - Rank 23 Unlock Quest"] = {
396664,
},
["Explosión candente"] = {
396665,
401340,
},
["Cuando está mojado, es escurridizo"] = {
396666,
396668,
},
["Tener muchas cartas de Hearthstone"] = {
396669,
},
["[DNT] Tuskarr Wear Bling Glasses"] = {
396670,
},
["DNT - Valdrakken Accord - Rank 25 Unlock Quest"] = {
396673,
},
["Tajo destructor"] = {
396674,
404907,
},
["Desgarro hemorrágico"] = {
396675,
},
["[DNT] ] Chargath Teleport"] = {
396677,
},
["Vendaval final"] = {
396681,
396691,
396929,
},
["La Quelonia Errante"] = {
396683,
},
["Tormenta de insectos veloz"] = {
396684,
396685,
},
["Nova de magma"] = {
396689,
},
["Vuelo ambiguo"] = {
396690,
},
["DNT - Valdrakken Accord - Rank 27 Unlock Quest"] = {
396692,
},
["Polimorfia - Farol"] = {
396693,
},
["Fire Infusion [DNT]"] = {
396694,
},
["Golpes partetierra"] = {
396695,
396696,
396697,
},
["Cápsula de prontitud ofensiva"] = {
396700,
},
["DNT - Valdrakken Accord - Rank 28 Unlock Quest"] = {
396701,
},
["DNT - Valdrakken Accord - Rank 29 Unlock Quest"] = {
396702,
},
["Ofrecer barril"] = {
396703,
396994,
397736,
397739,
},
["DNT - Valdrakken Accord - Rank 30 Unlock Quest"] = {
396704,
},
["[DNT]Volcano Spawn"] = {
396707,
},
["Garra glacial"] = {
396708,
},
["[DNT]Random Arcane Effect Trigger Spell"] = {
396711,
},
["Cortezastilla"] = {
396716,
},
["Flag Quest [DNT]"] = {
396726,
466227,
466228,
466229,
466230,
},
["Merodeadora de la bóveda"] = {
396728,
396730,
396732,
},
["Caminaaguas de Iskaara"] = {
396729,
},
["Cuarto del tesoro"] = {
396731,
398173,
408073,
1318775,
},
["[DNT] Waterwalkers - Override Button"] = {
396733,
},
["Velo de tormenta"] = {
396734,
},
["Cadáver hinchado"] = {
396735,
396745,
396750,
},
["[DNT]Volcanic Eruption"] = {
396736,
},
["Salto colosal"] = {
396739,
396740,
},
["Doble pellizco"] = {
396742,
},
["Taivan Test [DNT]"] = {
396744,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Colmillos glaciales"] = {
396751,
396759,
},
["Visión de un Sueño"] = {
396753,
400736,
},
["Replay Conversation [DNT]"] = {
396754,
},
["Giro temporal"] = {
396757,
415303,
1255166,
},
["Dream Manifest [DNT]"] = {
396763,
},
["Usando caminaaguas"] = {
396764,
},
["Vuelo icariano"] = {
396765,
396772,
},
["Usando deslizadores acuáticos"] = {
396766,
},
["Desacoplar artilugio"] = {
396767,
},
["Clear Tracking"] = {
396773,
397589,
397591,
397614,
},
["Escudo sísmico"] = {
396774,
},
["Brutalidad terránea"] = {
396775,
},
["Frasco de renovación poderosa"] = {
396776,
},
["Equipo de desacople de artilugios"] = {
396777,
},
["Breakable Standing Scrubbing (Actually Loops)"] = {
396778,
},
["Escudo congelado"] = {
396780,
},
["Motor de transposición plena"] = {
396781,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["Persecución escalofriante"] = {
396786,
396797,
396810,
397088,
397089,
397090,
},
["Resguardo protector de llamas"] = {
396787,
396803,
},
["Escarcha rafagosa"] = {
396788,
396789,
396792,
396794,
396795,
},
["Picadura cáustica"] = {
396796,
},
["Foco arcano"] = {
396799,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
},
["Manantial congelado"] = {
396804,
432775,
},
["Rugido partetímpanos"] = {
396805,
1271755,
},
["Shape Earth"] = {
396806,
},
["Cornada salvaje"] = {
396807,
},
["Aerodeslizador arcano"] = {
396808,
},
["Invisibilidad personal"] = {
396809,
},
["Agresión congelada"] = {
396814,
396820,
1227501,
1227503,
1227518,
},
["Polimorfia - Protocría"] = {
396815,
},
["Moco congelante"] = {
396823,
396828,
396829,
},
["Descarga del invierno"] = {
396825,
},
["[DNT] Quest Accept: Start Conversation"] = {
396831,
1227203,
},
["[DNT]Open Arcane Tome"] = {
396833,
},
["[DNT] Summon Cecilia"] = {
396839,
396840,
},
["Golpe tormenta"] = {
396844,
396846,
451453,
},
["[DNT] Despawn Tomul Clone"] = {
396845,
},
["[DNT] Chasing the Wind backup Convo Started"] = {
396847,
},
["Extrayendo conocimiento"] = {
396849,
},
["[DNT] Inside Raven Hill Mansion"] = {
396851,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["Rasgadura esencial"] = {
396854,
422559,
},
["Azureblade Leash Trigger"] = {
396855,
},
["Gas caliente"] = {
396858,
},
["Púa sísmica"] = {
396859,
},
["Garras potenciadas por el Sha"] = {
396860,
396862,
},
["Estallido de cristal"] = {
396861,
},
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["Té anchan cerúleo"] = {
396867,
},
["Explosión de burbuja de agua"] = {
396874,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["Chorro de vapor"] = {
396879,
},
["[DNT]Water Bubble Reduction"] = {
396880,
},
["Baluarte de vapor"] = {
396881,
396882,
},
["Estrago sísmico"] = {
396884,
396888,
},
["Small Fire (Cosmetic) (Medium)"] = {
396885,
},
["Suppress Transforms [DNT]"] = {
396886,
},
["Teletransporte de cadáveres"] = {
396893,
},
["Flame Destabilization"] = {
396894,
},
["Armamentos de la escama devastadores"] = {
396896,
},
["Armamentos frágiles"] = {
396897,
},
["Cancel Blocker Aura [DNT]"] = {
396900,
1308845,
},
["Account Unlock Garrison Talents Handler"] = {
396901,
},
["Soup Scene [DNT]"] = {
396902,
},
["Frost Infusion [DNT]"] = {
396913,
},
["Earth Infusion [DNT]"] = {
396914,
},
["Air Infusion [DNT]"] = {
396915,
},
["Water Infusion [DNT]"] = {
396916,
},
["Fracturing Charge"] = {
396922,
},
["Suministros de caza abandonados"] = {
396923,
},
["¡Invocar bakar!"] = {
396928,
},
["[DNT] Ping Cecilia - Raven Hill"] = {
396933,
},
["[DNT] Bakar Companion"] = {
396935,
},
["War Mode: Get Bloody Token [DNT]"] = {
396945,
},
["Bloody Token [DNT]"] = {
396948,
},
["Enormous Explorer's Hat [DNT]"] = {
396961,
},
["[DNT] In Bounds"] = {
396967,
400398,
},
["Descarga disuasiva"] = {
396969,
396971,
396974,
},
["[DNT] In Bounds Heartbeat"] = {
396970,
396973,
},
["Comida compartida"] = {
396972,
},
["Battle Ready"] = {
396976,
},
["Summon invis bunny [DNT]"] = {
396978,
},
["Event Skybox Master"] = {
396980,
},
["[DNT] Storm Cloud"] = {
396982,
},
["[DNT]10.0 Dungeon - Centaur - Story - Drop PC Combat"] = {
396985,
},
["Cave Whelp Conversation  Suppression [DNT]"] = {
396988,
},
["Wave Boss Spawn Ping for Event Start Backup [DNT]"] = {
396992,
397000,
},
["DNT - Valdrakken Accord - Rank 26 Unlock Quest"] = {
396996,
},
["Kill Credit: Lithragosa [DNT]"] = {
396998,
},
["Kill Credit: Celormu [DNT]"] = {
396999,
},
["Compañero fragmentizo"] = {
397001,
397002,
},
["¡Arrojar red!"] = {
397003,
397024,
},
["Despawn Summon [DNT]"] = {
397006,
},
["Lubina saltarina"] = {
397012,
},
["[DNT] Disable InGameNav Test"] = {
397015,
},
["White Out [DNT]"] = {
397016,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["Tormenta de hielo inestable"] = {
397019,
397021,
},
["Empowering Updraft Visual [DNT]"] = {
397020,
},
["Ping Generic (DNT)"] = {
397025,
},
["[DNT] Throw Net!"] = {
397026,
},
["Presión eólica"] = {
397027,
},
["Invocar hiena"] = {
397030,
397031,
465385,
},
["Arrojar comida para hienas"] = {
397032,
397033,
397042,
},
["DNT - Iskaara Tuskarr - Rank 26 Unlock Quest"] = {
397034,
},
["Alineación de materia"] = {
397035,
397036,
},
["Burbuja arcana"] = {
397038,
397039,
},
["Desgarro corpóreo"] = {
397040,
397041,
},
["[DNT] Summon Vanessa"] = {
397044,
397046,
},
["[DND] Alliance Firework"] = {
397047,
},
["[DND] The Storms Fury"] = {
397049,
},
["Crafting Order Vendor Controller"] = {
397053,
},
["[DNT] Freed the Tuskarr"] = {
397054,
},
["Té rooibus rubí."] = {
397055,
},
["Té de cebada ámbar"] = {
397056,
},
["Spawn Ping Backup [DNT]"] = {
397057,
},
["Spell Ping Backup [DNT]"] = {
397058,
},
["Té de hojas verdes"] = {
397060,
},
["Café negro"] = {
397061,
},
["DNT - Iskaara Tuskarr - Rank 05 Unlock Quest"] = {
397063,
},
["Lanza de huesos de ballena"] = {
397065,
397066,
},
["Té ancestral"] = {
397069,
},
["Silbato de cazador"] = {
397071,
},
["Complete (DNT)"] = {
397079,
397080,
397081,
397082,
397083,
397084,
397397,
446127,
},
["Cuerno empalador"] = {
397092,
397094,
},
["Trampa de algas"] = {
397093,
397095,
},
["Teletransporte a Asamblea Cobalto"] = {
397097,
},
["Teletransporte a Biblioteca de Cobalto"] = {
397098,
},
["A la espera del Joven Belvo"] = {
397101,
},
["Égida del defensor"] = {
397103,
},
["RP Scene Sundered Flame Intro"] = {
397106,
},
["RP Scene Ransacking the Vault"] = {
397107,
},
["Barrera mareal"] = {
397108,
},
["Explosión huracanada"] = {
397109,
},
["Devastación primigenia"] = {
397112,
},
["[DNT] Teach Taxi Nodes"] = {
397116,
},
["Cerveza tarasek"] = {
397120,
},
["Brebaje gritovuelo"] = {
397121,
},
["Fruta deliciosa"] = {
397122,
},
["Primal Blizzard [DNT]"] = {
397124,
397127,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["Atracción de gravilla"] = {
397128,
},
["[DNT] Boulder Roll"] = {
397136,
},
["Detonación demoledora"] = {
397142,
},
["Azureblade Player Check [DNT]"] = {
397148,
397152,
},
["[DNT] Despawn Boulder"] = {
397149,
},
["[DNT] T2 Power Two"] = {
397150,
},
["[DNT] Boulder Distance Check"] = {
397153,
},
["Cosmetic Ice Chunks [DNT]"] = {
397154,
},
["[DNT]Boulder Spawn"] = {
397158,
},
["[DNT] Boulder Vehicle Aura Area Trigger (OJF)"] = {
397159,
},
["[DNT] Boulder Explosion Aura Area Trigger"] = {
397160,
},
["[DNT] Dirt Cloud Spell Visual"] = {
397162,
},
["[DNT] T3 Power Two"] = {
397164,
},
["Teach Taxi Node"] = {
397165,
397166,
397167,
397168,
397169,
397170,
397171,
397172,
},
["Spawn Viz [DNT]"] = {
397173,
397211,
398470,
406241,
406242,
411416,
411603,
411609,
},
["[DND] Horde Firework"] = {
397176,
},
["Estallido de estalagmita"] = {
397177,
},
["Flag Weekly Tracking Quest [DNT]"] = {
397184,
},
["Water 2.0 Test 000"] = {
397196,
},
["[DNT] Static Discharge"] = {
397197,
},
["Vulnerabilidad sónica"] = {
397210,
},
["Clear Sonic Vulnerability (DNT)"] = {
397212,
},
["[DNT] Storm Bolt"] = {
397218,
},
["Potenciado con fuego"] = {
397220,
},
["Potenciado con tierra"] = {
397221,
},
["Potenciado con agua"] = {
397222,
},
["Spawn Area Trigger [DNT]"] = {
397263,
},
["[DNT] Major Storm Weather"] = {
397282,
},
["[DNT] T3 Power One"] = {
397283,
},
["[DNT] T3 Power Three"] = {
397284,
},
["[DNT] T2 Power One"] = {
397285,
},
["[DNT] T2 Power Three"] = {
397286,
},
["[DNT] T1 Power One"] = {
397287,
},
["[DNT] T1 Power Two"] = {
397288,
},
["[DNT] T1 Power Three"] = {
397289,
},
["Refunfuño"] = {
397330,
397332,
397333,
397339,
397340,
397467,
},
["[DNT] Life Infusion"] = {
397355,
},
["[DNT] Nature Infusion"] = {
397357,
},
["Start Race: Short Duration [DNT]"] = {
397360,
},
["Upward Draft"] = {
397362,
397365,
},
["Conjunto: Ajuar rosado de errante"] = {
397368,
},
["Conjunto: Ropas rosadas de vagabundo"] = {
397371,
},
["Draft"] = {
397372,
397373,
},
["[DNT] Clear Empower Cooldown"] = {
397374,
},
["Is Target Facing Me"] = {
397375,
},
["Velo destructor"] = {
397382,
},
["Velo destruido"] = {
397384,
},
["El Antro del Errante"] = {
397388,
},
["[DNT] Penalty Countdown"] = {
397389,
},
["Trueno fatal"] = {
397394,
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
["Spawn FX [DNT]"] = {
397408,
},
["Dead FX [DNT]"] = {
397409,
},
["Conjunto: Ajuar anaranjado de errante"] = {
397413,
},
["Conjunto: Ropas anaranjadas de vagabundo"] = {
397414,
},
["[DND] Mount Spawn Check"] = {
397415,
},
["Exit Vehicle [DNT]"] = {
397416,
},
["Khadgar Arrival [DNT]"] = {
397417,
},
["Fall Down [DNT]"] = {
397418,
},
["[DNT] Storm Buff Air Visual"] = {
397422,
},
["[DNT] Storm Buff Earth Visual"] = {
397423,
},
["[DNT] Storm Buff Fire Visual"] = {
397424,
},
["[DNT] Storm Buff Water Visual"] = {
397425,
},
["[DND] Mount Despawn Check"] = {
397426,
},
["Esencia de las llamas"] = {
397428,
},
["Esencia de la tierra"] = {
397429,
},
["Esencia del agua"] = {
397430,
},
["[DNT] Despawn Gust"] = {
397436,
},
["Post Climbing [DNT]"] = {
397437,
},
["[DNT] Kill Credit: In Primalist Future"] = {
397438,
},
["Tocado por el hielo"] = {
397441,
},
["Manifestación del aire"] = {
397445,
},
["Manifestación del agua"] = {
397446,
},
["Manifestación de la tierra"] = {
397447,
},
["Manifestación del fuego"] = {
397448,
1231013,
},
["[DNT] Eagle Healing Spell"] = {
397449,
397460,
397461,
397469,
},
["[DNT] Clessington Cast Nova"] = {
397452,
},
["Defias Westfall Force Reaction (DNT)"] = {
397453,
},
["Influencia de pirodraco"] = {
397454,
398311,
},
["Rociar ácido"] = {
397455,
},
["DEPRECATED"] = {
397456,
},
["(DNT) - Generic - Water Walk - No Visual"] = {
397459,
},
["Rugido abrasador"] = {
397468,
408620,
408624,
458675,
},
["[DNT] Summon Fire Lt"] = {
397472,
},
["[DNT] Summon Frost Lt"] = {
397473,
},
["[DNT] Storm Clickable Small"] = {
397484,
},
["[DNT] Wind Buff Aura"] = {
397485,
},
["Entrar a Bastión Lobo Gélido"] = {
397489,
},
["Cancelar Oscuridad de Isla Calavera de Dragón"] = {
397490,
},
["Trigger Self and Summons 5"] = {
397504,
},
["Meditación fundida"] = {
397507,
},
["Caos de magma"] = {
397509,
406868,
408588,
},
["[DNT] Kagni Energy Controller"] = {
397512,
412097,
},
["[DNT] Ride Ignara"] = {
397513,
412201,
412734,
412736,
},
["Inmolación desesperada"] = {
397514,
405473,
409359,
},
["Hendidura devastadora"] = {
397515,
397534,
408109,
408967,
},
["Escalofriante odioso"] = {
397518,
397519,
397520,
397531,
},
["Serenidad rencorosa"] = {
397525,
400314,
},
["Channel: Fire Missiles 2. [DNT]"] = {
397529,
},
["Channel: Fire Missiles [DNT]"] = {
397530,
},
["Equipamiento básico"] = {
397536,
},
["Escombros de cueva"] = {
397537,
400450,
406452,
406522,
407927,
408107,
},
["Égida de los elementos"] = {
397538,
397539,
397540,
397541,
},
["Channel: Frost Missiles 2. [DNT]"] = {
397543,
},
["Channel: Frost Missiles [DNT]"] = {
397544,
},
["Moco antiguo"] = {
397547,
397548,
397552,
},
["Disabled [T1] [DNT]"] = {
397549,
},
["Disabled [T2] [DNT]"] = {
397550,
},
["Disabled [T3] [DNT]"] = {
397551,
},
["Teleport Self"] = {
397554,
},
["[DNT]Liang Test Spell 2"] = {
397555,
},
["[DNT]Cancel Aura Spell for Basilton"] = {
397561,
},
["[DNT]Kill Order"] = {
397572,
},
["Invocar soldado"] = {
397584,
397585,
},
["Invocar pícaro"] = {
397586,
397587,
},
["Channel: Frost Orb [DNT]"] = {
397588,
},
["Channel: Flame Thrower [DNT]"] = {
397590,
},
["Channel: Multiple Elements - Fire + Frost Orbs [DNT]"] = {
397594,
},
["Combat Phase [DNT]"] = {
397595,
414527,
463854,
466851,
},
["[DNT] Vexamus Voiceline Aura"] = {
397597,
},
["[DNT] Vancleef's Elixir of Speed"] = {
397606,
},
["Elixir de velocidad de VanCleef"] = {
397607,
},
["[DNT] Good Students' Reward Chest"] = {
397615,
},
["Huesos perturbados"] = {
397616,
397617,
},
["Intensidad legendaria"] = {
397618,
},
["[DNT] Player Pet Battle Storm Aura"] = {
397699,
},
["[DNT] Scene 08B - Conversation"] = {
397703,
},
["[DNT] Storm Fodder Beaten"] = {
397706,
},
["[DNT] Treant Freeze"] = {
397707,
},
["Transocular celestial"] = {
397719,
398838,
398854,
},
["[DNT]Summon Servant"] = {
397724,
},
["Emberthal Guardian Cancel"] = {
397731,
398706,
},
["Palabra de un aliado digno"] = {
397734,
},
["[PH] Leave Tirisfal"] = {
397737,
412542,
},
["[PH] Finish Tirisfal"] = {
397738,
},
["Rastreo"] = {
397741,
404923,
406605,
423477,
431844,
474095,
},
["[DNT] Give Kill Credit - TEMP"] = {
397742,
},
["Intensidad épica"] = {
397748,
},
["Intensidad rara"] = {
397749,
},
["Incense [DNT]"] = {
397751,
},
["[DNT] Hide Pet Boss"] = {
397756,
},
["[DNT] Storm Recharging Aura"] = {
397757,
},
["[DNT] Wratheye RP Missiles"] = {
397758,
397759,
397763,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["Manipulador cargado con tormenta"] = {
397767,
},
["Roca reverberante"] = {
397772,
397773,
397774,
},
["Fixate On Laser (DNT)"] = {
397776,
},
["[DNT]Quick Shot"] = {
397778,
397847,
},
["Charco de olas"] = {
397784,
397787,
},
["Géiser corrupto"] = {
397788,
397789,
397790,
397791,
397792,
397793,
397800,
},
["[DNT] Tainted Waters"] = {
397794,
},
["Vórtice corrupto"] = {
397796,
397797,
397798,
397799,
},
["Cancel [DNT]"] = {
397805,
},
["Aplastamiento de avalancha"] = {
397806,
397809,
397811,
397813,
397814,
397869,
398256,
398257,
398258,
398260,
398261,
398265,
398682,
398683,
398684,
398685,
398686,
398687,
398688,
398689,
},
["Orden: Agresión"] = {
397807,
401347,
401349,
401352,
},
["[DNT] Dragonwhelp Wear Glasses 2"] = {
397808,
},
["Event Pre Start [DNT]"] = {
397816,
},
["[DNT] Hit Flash"] = {
397817,
},
["Contribute: Thumper Part (1) [DNT]"] = {
397818,
},
["Contribute: Dragon Isles Supplies (20) [DNT]"] = {
397819,
},
["Open Window: Explorer- Seismic Survey Site [DNT]"] = {
397820,
},
["Ingresar a la habitación del tesoro"] = {
397822,
},
["Salir de la bóveda"] = {
397823,
400692,
},
["Corchos muy grandes"] = {
397827,
},
["[DNT] Cosmetic Building Effects"] = {
397831,
},
["Suplicar a Ursoc"] = {
397832,
},
["[DNT] Coalescing Storm"] = {
397833,
},
["Rustpine Cone Visibility Aura [DNT]"] = {
397834,
},
["[DNT] Raging Burst"] = {
397838,
},
["[DNT] Crosswinds"] = {
397842,
397852,
},
["[DNT] Jin'yu 2.0 Player Tester"] = {
397849,
397850,
},
["Azure Span Ch. 1 Complete"] = {
397851,
},
["Esencia de forja de acero impresionante"] = {
397853,
},
["[DNT] Aerial Buffet"] = {
397854,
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
["[DNT] Zephyr Slam"] = {
397868,
},
["Event Start Conversation [DNT]"] = {
397873,
},
["Cascada glacial"] = {
397874,
397893,
397896,
397900,
397901,
398211,
398212,
398216,
},
["Mote Conversation [DNT]"] = {
397877,
},
["Ola corrupta"] = {
397878,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["Inundación impetuosa"] = {
397880,
397881,
},
["Key Visual"] = {
397884,
},
["Patada del sol poniente"] = {
397904,
},
["Clear Disabled (DNT)"] = {
397906,
},
["3 portals convo blocker [DNT]"] = {
397909,
},
["Toque ruinoso"] = {
397911,
397936,
},
["Niebla profanadora"] = {
397914,
},
["Portal Reactivated convo blocker [DNT]"] = {
397915,
},
["Boss convo blocker [DNT]"] = {
397920,
},
["Tecnoráculos"] = {
398013,
414539,
417726,
},
["Gafas curiosas de la curiosidad"] = {
398014,
417727,
},
["Análisis"] = {
398015,
438802,
},
["VFX - questgiver npc summons portal [DNT]"] = {
398028,
},
["Rustpine Cone Area Trigger Aura [DNT]"] = {
398029,
},
["Rustpine Cone Kill Credit Giver [DNT]"] = {
398030,
},
["Just In Time [DNT]"] = {
398035,
},
["Furbolg wearing Flowers [DNT]"] = {
398043,
},
["Furbolg wearing Glasses [DNT]"] = {
398046,
},
["[PH] Maintain Summons Vehicle Tyr"] = {
398047,
},
["[DNT] - Summon Vehicle Tyr"] = {
398050,
},
["Furbolg wearing Hat [DNT]"] = {
398051,
398053,
},
["Haz de ruptura"] = {
398055,
},
["Talk to player [DNT]"] = {
398056,
},
["Talk to Player [DNT]"] = {
398057,
},
["[PH] Enter Vehicle Tyr - Empty"] = {
398058,
},
["[DNT] Frostwolf Fight Engaged"] = {
398059,
},
["[PH] Exit Vehicle Tyr - Empty"] = {
398060,
},
["[PH] Forced Exit Vehicle Tyr - Empty"] = {
398062,
},
["Mejora de la llama y la tormenta"] = {
398065,
},
["Mejora del hielo y la tierra"] = {
398076,
},
["Poder de los elementos"] = {
398078,
},
["[DNT] Remove Frostwolf Buffs"] = {
398080,
},
["Fuente de calor apagada"] = {
398083,
},
["Rolling Out"] = {
398085,
},
["Rolling Out Speed Tier 1 (DNT)"] = {
398087,
},
["Rolling Out Speed Tier 2 (DNT)"] = {
398088,
},
["Rolling Out Speed Tier 3 (DNT)"] = {
398089,
398122,
},
["Fuente de calor - Activada"] = {
398090,
},
["Activar señal"] = {
398091,
},
["Información"] = {
398108,
},
["[DNT] Test Object"] = {
398114,
},
["Terminar hechizo"] = {
398119,
},
["Call Aethas [DNT]"] = {
398124,
},
["Trading Post Customer 2 [DNT]"] = {
398125,
},
["Trading Post Customer 3 [DNT]"] = {
398126,
},
["Trading Post Customer 4 [DNT]"] = {
398127,
},
["Trading Post Customer 5 [DNT]"] = {
398128,
},
["Trading Post Customer 1 [DNT]"] = {
398129,
},
["Call Gob Squad [DNT]"] = {
398136,
},
["Call Mankrik [DNT]"] = {
398137,
},
["Call Skeletal Trolls [DNT]"] = {
398138,
},
["Call Gamon [DNT]"] = {
398139,
},
["Engarce de medallón con niveles - Mejora"] = {
398143,
398144,
411615,
411616,
411617,
412206,
412208,
412280,
412281,
427273,
427274,
427275,
427277,
427278,
427279,
427280,
453986,
453987,
453993,
453994,
453995,
},
["Enfoque siniestro"] = {
398151,
1331714,
},
["Grito de angustia"] = {
398152,
398153,
398154,
1305650,
},
["Forma de fúrbolg pielnevada"] = {
398155,
398157,
398158,
398168,
},
["[DNT] Drakefire Torrent"] = {
398156,
},
["Colocar tienda gnoll"] = {
398159,
398162,
398308,
},
["Rastro arcano"] = {
398161,
398171,
398172,
398174,
398177,
1303858,
},
["Dale indicaciones a Dionaessa"] = {
398167,
},
["Derivezno"] = {
398170,
},
["[DNT]The Raging Tempest Player Check"] = {
398175,
398176,
},
["Suplicar a Ursol"] = {
398178,
},
["Call Pascal [DNT]"] = {
398179,
},
["Call Max [DNT]"] = {
398180,
},
["Call Sully [DNT]"] = {
398181,
},
["Call Cleardawn [DNT]"] = {
398182,
},
["Call Flynn [DNT]"] = {
398183,
},
["Tacha"] = {
398184,
398185,
},
["Barrera congelada"] = {
398187,
},
["Mota primigenia destructora"] = {
398188,
},
["[DNT]Cleansing Flames Mead Hall"] = {
398190,
398191,
398192,
},
["La voz del amo"] = {
398193,
},
["Jeb"] = {
398194,
398195,
},
["[DNT] Move sand"] = {
398201,
},
["Teleport arrive visual [DNT]"] = {
398202,
},
["Invisibility aura - cosmetic [DNT]"] = {
398203,
407029,
410893,
448307,
450165,
1256760,
},
["[DNT] Void Hover"] = {
398207,
},
["[DNT] Whelp - Black"] = {
398210,
},
["[DNT] Whelp Energy Power Bar"] = {
398214,
},
["Summon Convo NPC [DNT]"] = {
398215,
398272,
398405,
448295,
470832,
470837,
1282603,
},
["Llamar jinetes del viento"] = {
398217,
},
["[DNT] Whelp Energy Cache"] = {
398218,
},
["[DNT] Whelp Energy Charging"] = {
398219,
},
["[DNT] Fire One Ability One"] = {
398220,
},
["[DNT] Whelp Energy Ground Recharge"] = {
398221,
},
["[DNT] Whelp Daycare - Whelp Racing - Black - Launch (OJF)"] = {
398222,
},
["[DNT] Hellfire Barrage"] = {
398223,
},
["[DNT] Hide Crafting Equipment"] = {
398224,
398242,
},
["Teleport out visual [DNT]"] = {
398226,
},
["[DNT] Discovered"] = {
398227,
398229,
398550,
},
["Montando jinete del viento"] = {
398230,
},
["Place Toy 01 T2"] = {
398231,
},
["Place Toy 01 T3"] = {
398232,
},
["[DNT] Hide Gathering Equipment"] = {
398237,
398243,
},
["[DNT] Hide Fishing Equipment"] = {
398239,
398244,
},
["[DNT] Summon Kids' Wind Rider"] = {
398240,
},
["Place Toy 03 T1"] = {
398245,
},
["Place Toy 02 T1"] = {
398246,
},
["[DNT] Fae Sign R Discovered"] = {
398247,
},
["Place Toy 02 T2"] = {
398248,
},
["Place Toy 02 T3"] = {
398249,
},
["Defensor de los pielnevada"] = {
398250,
398252,
},
["Serpent Strike"] = {
398253,
},
["Machaque furioso de defensor pielnevada"] = {
398254,
},
["Fabricación"] = {
398268,
1304125,
},
["[DNT] Remove Inert"] = {
398269,
},
["Face Nearest Toy"] = {
398270,
},
["Golpe de defensor pielnevada"] = {
398271,
},
["Primacía invernal"] = {
398276,
398317,
398319,
398321,
398546,
398547,
398691,
398692,
398693,
398694,
398695,
399225,
399793,
400744,
},
["[DNT] Travard Channel Silver Scale"] = {
398277,
},
["[DNT] Koranos Channel Silver Scale"] = {
398278,
},
["[DNT] Cancel Wind Rider Aura"] = {
398279,
},
["Jade Serpent Strike"] = {
398282,
},
["Furbolg Option 1 [DNT]"] = {
398286,
398904,
},
["Furbolg Option 2 [DNT]"] = {
398287,
398907,
},
["Furbolg Option 3 [DNT]"] = {
398288,
398908,
},
["Furbolg Option 4 [DNT]"] = {
398289,
398910,
},
["[DNT] Ping Yzinia"] = {
398291,
},
["Tótem de Pielnevada"] = {
398292,
398322,
},
["Bendición de Pielnevada"] = {
398293,
410507,
},
["[DNT] Summon Sha"] = {
398297,
},
["[DNT] Sha of Doubt Teleport"] = {
398304,
},
["Furbolg Max Rep RP Event [DNT]"] = {
398305,
},
["[DNT] Drakefire Influence"] = {
398307,
},
["Señor del viento enfurecido"] = {
398310,
398312,
398313,
},
["Furbolg Language 1st Pass Info Dump [DNT]"] = {
398314,
398315,
398316,
},
["[DNT] Kill Credit + Create Item"] = {
398318,
},
["Furia de Pielnevada"] = {
398320,
},
["Deber del guardián"] = {
398324,
398666,
398668,
398672,
398673,
399785,
400741,
},
["Misiles de tormenta de viento"] = {
398325,
},
["Colocar tienda de mercado"] = {
398327,
398328,
398329,
},
["[DNT] To Tomb of Tyr"] = {
398330,
},
["Colocar tienda de la Expedición Dragontina"] = {
398332,
398333,
398334,
},
["Explosión de tormenta de viento"] = {
398336,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["Arrojar monedas de oro"] = {
398341,
},
["¡Sobornado!"] = {
398343,
},
["Focusing Aura [DNT]"] = {
398348,
},
["Tornado llameante"] = {
398366,
},
["Maligno de las sombras"] = {
398367,
1280172,
},
["Mordedura petrificante"] = {
398370,
398373,
},
["Gigaimpacto"] = {
398380,
},
["[DNT] Drakefire Control"] = {
398381,
},
["Azote totémico reparador"] = {
398393,
},
["Carga cornamentada"] = {
398394,
398553,
},
["Actualizando"] = {
398395,
398411,
398415,
398417,
398422,
398423,
398437,
},
["Garra sulfúrica"] = {
398398,
398399,
},
["Invocación furiosa"] = {
398400,
398401,
398412,
},
["Ride Wind of the Isles Kill Credit Giver [DNT]"] = {
398402,
},
["Persecución furiosa"] = {
398403,
},
["Corrección innecesaria"] = {
398404,
},
["Fuerza furiosa"] = {
398406,
398410,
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
["Arrojar poción"] = {
398419,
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
["[DNT]Shatter Soul"] = {
398433,
398439,
398442,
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
["Andar arcano"] = {
398446,
431517,
},
["[DNT] Amulet RP Kill Credit"] = {
398454,
},
["Alex and Kal Arrive (DNT)"] = {
398455,
},
["Eructo de guijarros"] = {
398464,
398465,
398467,
},
["[DNT] Clear Raszageth Auras on Players"] = {
398466,
},
["Vínculo fracturado"] = {
398468,
398469,
},
["Departing (DNT)"] = {
398472,
},
["Embate galvánico"] = {
398473,
398474,
398477,
398483,
},
["Llevar farol"] = {
398476,
408660,
},
["Eructo de sulfuro"] = {
398479,
398487,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["Throw Toy 01 T1"] = {
398485,
},
["Presencia sobrecogedora"] = {
398486,
398511,
398518,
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
["Aguja de magma"] = {
398494,
},
["Aguja de sulfuro"] = {
398496,
},
["Aguja de roca"] = {
398497,
456851,
1246773,
},
["Colmillo de lava"] = {
398500,
},
["Colmillo penetrante"] = {
398501,
449941,
},
["Rusziona está cerca"] = {
398502,
},
["Colmillo sulfúrico"] = {
398504,
398505,
},
["[DNT] Aura 1/2"] = {
398506,
},
["[DNT] Summon Rusziona"] = {
398510,
},
["[DNT] Summon Lasztak"] = {
398513,
398514,
},
["Teletransporte al Nexo"] = {
398516,
},
["Teletransporte a los Archivos Azur"] = {
398517,
399738,
399773,
407248,
407311,
410950,
},
["[DNT] Aura 2/3"] = {
398519,
},
["Polvo animado"] = {
398523,
},
["[DNT] Kill Credit: Bluebill Waddler"] = {
398524,
398525,
},
["[DNT] Aura 3/FIN"] = {
398529,
},
["Magma burbujeante"] = {
398541,
398542,
398543,
401202,
401203,
401204,
411395,
417924,
417925,
417929,
},
["Aura de apretujón"] = {
398548,
},
["[DNT] Ping Birds G02"] = {
398549,
400547,
},
["Sent Event [DNT]"] = {
398551,
398663,
398664,
},
["[DNT] Ghost Visual"] = {
398552,
},
["Bendición de Monte del Trueno"] = {
398555,
},
["[DNT] Conversation 1"] = {
398556,
},
["Cosmetic - Alpha State 1% (SMART)"] = {
398557,
},
["Malicia conductora"] = {
398559,
},
["Dummy Aura [DNT]"] = {
398561,
406942,
422267,
433392,
1217889,
1232520,
1232663,
1236304,
1236305,
1307678,
},
["Remove Dummy Aura [DNT]"] = {
398562,
},
["Elemental de ataque"] = {
398563,
398566,
398571,
398587,
},
["Dispositivo apocalíptico defectuoso"] = {
398572,
},
["Arrojar dispositivo apocalíptico"] = {
398573,
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Cargando un dispositivo apocalíptico"] = {
398576,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["Tromba amarga"] = {
398581,
398582,
398583,
398584,
398586,
},
["Día maldito"] = {
398585,
},
["Portal a Bosque Canto de Cristal"] = {
398588,
},
["Ecolocalizador"] = {
398593,
},
["Llevando una tortuga"] = {
398597,
},
["Abort Conversation [DNT]"] = {
398600,
399051,
400582,
403725,
406146,
422483,
422497,
423894,
424494,
438289,
452573,
454464,
467500,
468222,
469024,
469158,
474459,
1213651,
1213956,
1216900,
1219107,
1269178,
1269345,
1270107,
1300465,
1300472,
},
["[DNT] Sprout Trees"] = {
398601,
},
["[DNT] Trees Planted"] = {
398602,
},
["Complete Zone 01 Choice (DNT)"] = {
398605,
},
["Kill Credit for Zone Chosen (DNT)"] = {
398606,
398610,
399077,
400338,
403046,
},
["Escoria de llama de las sombras"] = {
398611,
398612,
398613,
398614,
398797,
},
["[DNT] Spirit of Thunder Ridge Eye Visual"] = {
398615,
},
["[DNT] Raszageth Berserk Timer"] = {
398616,
},
["Quebrar estasis"] = {
398617,
398619,
398621,
398622,
399716,
399717,
},
["FX Testing - Enchant Visual - Sarah King [DNT]"] = {
398623,
},
["[DNT] Generic Wildlife Trigger"] = {
398624,
},
["[DNT] Generic Wildlife Area Trigger"] = {
398626,
},
["¡Alarmado!"] = {
398627,
},
["Canalización de aire"] = {
398628,
398748,
},
["Mod Phase Shift [DNT]"] = {
398633,
443801,
1302318,
},
["Disparo artero explosivo"] = {
398634,
1217869,
1217873,
1217929,
},
["[DnT] destroy amulet"] = {
398638,
},
["[DNT] Spawn Onyxia Visual"] = {
398641,
},
["Obtener nuevo juguete"] = {
398642,
},
["Crear un libro"] = {
398645,
},
["Recogiendo sello"] = {
398661,
},
["[DND] Frozen Imbued Vision"] = {
398675,
},
["Punzada sangrienta"] = {
398677,
},
["Rescue Research [DNT]"] = {
398680,
},
["Agarre del invierno"] = {
398681,
},
["Contracorriente congelada"] = {
398690,
},
["ImmunePC"] = {
398697,
},
["[DNT] Ball Lightning"] = {
398701,
},
["[DNT] Encounter - Despawn unit if the summoner leaves combat (alive)"] = {
398702,
},
["\"Pesca\""] = {
398703,
},
["Armas hambrientas de batalla"] = {
398704,
},
["Arma hambrienta de batalla"] = {
398705,
},
["Dispositivo de arco"] = {
398714,
398774,
},
["Balista antigua"] = {
398717,
398718,
},
["Brebaje restaurador"] = {
398719,
398720,
},
["[DNT] Client Scene: Ambush SAM"] = {
398723,
},
["[DNT] Placeholder Broadcast: Finale"] = {
398724,
},
["[DNT] Give Kill Credit - Air"] = {
398725,
},
["[DNT] Give Kill Credit - Earth"] = {
398726,
},
["[DNT] Give Kill Credit - Fire"] = {
398727,
},
["[DNT] Give Kill Credit - Water"] = {
398728,
},
["[DNT] Summon Near Spike L"] = {
398731,
},
["[DNT] Summon Near Spike R"] = {
398732,
},
["[DNT] Summon Far Spike L"] = {
398743,
},
["[DNT] Summon Far Spike R"] = {
398744,
},
["onInteract Toy 01 T1"] = {
398745,
},
["Honor de la Guardia del león"] = {
398746,
398747,
},
["[DNT] Spotlight"] = {
398752,
1297888,
1297889,
1297890,
1318364,
1318365,
1318366,
1318445,
1318446,
1318447,
1318566,
1318567,
1318568,
1318579,
1318580,
1318581,
1323051,
1326881,
1326882,
1326883,
},
["Cadena de pinchos I"] = {
398758,
},
["onInteract Toy 01 T2"] = {
398761,
},
["onInteract Toy 01 T3"] = {
398762,
},
["+15 en pesca de las Islas Dragón"] = {
398763,
},
["onInteract Toy 02 T1"] = {
398764,
},
["onInteract Toy 02 T2"] = {
398765,
},
["Cadena de pinchos D"] = {
398766,
},
["onInteract Toy 02 T3"] = {
398767,
},
["Crear hoguera"] = {
398770,
},
["Marcar objeto de estudio"] = {
398775,
},
["Push Actionset [DNT]"] = {
398778,
},
["Dragonspawn Glasses [DNT]"] = {
398781,
},
["Cancel All Drakefire Influence (DNT)"] = {
398783,
},
["Adalid de los orcos"] = {
398785,
},
["[DNT] Inside Northshire Abbey"] = {
398802,
},
["Barrera incansable"] = {
398815,
398816,
420937,
421016,
421018,
421189,
421190,
},
["Semblante pintoresco"] = {
398819,
},
["Boss Is Active [DNT]"] = {
398820,
},
["Boss Is Inactive [DNT]"] = {
398821,
},
["Prueba de marcador de objeto de estudio"] = {
398823,
},
["[DNT] Karranisha Kill Credit"] = {
398824,
},
["[DNT] Raszageth Safe Fall"] = {
398825,
},
["Forzar reacción"] = {
398826,
},
["Arrojar pato"] = {
398827,
},
["[DNT] Beast Tracks Visual"] = {
398828,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Water"] = {
398831,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Air"] = {
398832,
},
["[DNT] Duck Toss"] = {
398833,
},
["Toys All Over [DNT]"] = {
398835,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Fire"] = {
398836,
},
["[DNT] Terrified Peon Kill Credit"] = {
398837,
},
["[DNT] Forbidden Reach Level Up Finished - Wrapper"] = {
398839,
},
["Crear delicia de pato asado"] = {
398840,
398841,
},
["Glakis Spawn Viz [DNT]"] = {
398843,
},
["[DNT] Injured Youth Kill Credit"] = {
398844,
},
["[DNT] Ping Rusziona"] = {
398846,
398847,
},
["Sorpresa triste"] = {
398848,
},
["[DNT] Bag of Cactus Apples Visual"] = {
398850,
},
["Comida..."] = {
398851,
},
["Elemental imbuido"] = {
398852,
},
["[DNT] Beast Tracks Kill Credit"] = {
398853,
},
["[DNT] Send Event <Points> On Removed"] = {
398855,
},
["Axe Acquired [DNT]"] = {
398859,
},
["Seismodor Spawn Viz [DNT]"] = {
398861,
},
["[Raszageth Debug] Denergize Titan Prisons by 1%"] = {
398863,
},
["Invocación: Protodraco"] = {
398864,
398865,
399002,
399003,
399011,
399012,
399026,
399027,
},
["Zalethgos está cerca"] = {
398866,
},
["[DNT] Summon Zalethgos"] = {
398867,
},
["Nimbulatus Spawn Viz [DNT]"] = {
398869,
},
["[DNT] Push Loot - Water Storm Essence"] = {
398877,
},
["[DNT] Push Loot - Fire Storm Essence"] = {
398878,
},
["[DNT] Push Loot - Air Storm Essence"] = {
398879,
},
["[DNT] Push Loot - Earth Storm Essence"] = {
398880,
},
["Necklace Acquired [DNT]"] = {
398881,
438568,
},
["Cancelar Invocación: Protodraco"] = {
398885,
},
["Dignified Masquerade [DNT]"] = {
398886,
398905,
398913,
},
["[DNT] Start Conditioned Event - Wave 1"] = {
398888,
},
["Headdress Acquired [DNT]"] = {
398889,
},
["[DNT] Start Conditioned Event - Wave 2"] = {
398890,
},
["[DNT] Start Conditioned Event - Wave 3"] = {
398893,
},
["Portal a Confín Prohibido"] = {
398894,
1258181,
},
["[DNT] Dragonwhelp Wear Sunglasses"] = {
398896,
},
["[DNT] Dragonwhelp Wear Glasses 3"] = {
398898,
},
["[DNT] Dragonwhelp Wear Glasses 4"] = {
398899,
},
["Punzada extra"] = {
398900,
398959,
},
["[DNT] Kill Credit: Try on Glasses"] = {
398903,
},
["Obtener primera moneda"] = {
398906,
},
["Usando gafas de sol con bisutería"] = {
398909,
},
["Estallamagma"] = {
398912,
398915,
410555,
},
["Pintura de sangre"] = {
398917,
},
["[DNT] Blood Pool Visual"] = {
398918,
},
["Observando destrucción de Theramore"] = {
398925,
},
["Usando gafas azul oscuro"] = {
398927,
},
["Usando gafas despampanantes"] = {
398928,
},
["[DNT] Timing Aura"] = {
398929,
398935,
},
["Jaula etérea"] = {
398930,
},
["Creación arcana"] = {
398931,
},
["Dados de la Luna Negra"] = {
398932,
},
["Hover Disk (DNT)"] = {
398937,
},
["Channel: Arcane to Target [DNT]"] = {
398942,
399016,
399718,
},
["Furia de Fyrakk"] = {
398943,
409477,
409486,
409498,
409501,
410090,
410091,
410092,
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
["[DNT] Switch Seats"] = {
398956,
398957,
},
["[DNT] Condition Check"] = {
398960,
417299,
430223,
},
["[DNT] Wallclimb"] = {
398964,
406218,
406261,
},
["[DNT] Summon Zhusadormu"] = {
398966,
},
["Zhusadormu está cerca"] = {
398967,
},
["[DNT] Vault"] = {
398968,
409234,
},
["Ataduras arcanas"] = {
398970,
1255224,
},
["[DNT] Summon Lt. 1"] = {
398971,
},
["[DNT] Summon Lt. 2"] = {
398973,
},
["[DNT] Summon Lt. 3"] = {
398974,
},
["Arcane Erupt Delay (DNT)"] = {
398979,
},
["Barrier (DNT)"] = {
398982,
},
["Initiate Spec Traits On Spec Swap [DNT]"] = {
398986,
},
["[DNT] Summon Posidriss"] = {
398992,
},
["Posidriss está cerca"] = {
398993,
},
["[DNT] Summon Belastrasza"] = {
398994,
},
["Belastrasza está cerca"] = {
398995,
},
["[DNT] Cancel Chomp"] = {
398996,
},
["Cosmetic Aura: Book Creature [DNT]"] = {
398999,
},
["[DNT] Ducky"] = {
399005,
},
["[DNT] Cushion"] = {
399006,
407325,
},
["Teletransporte a Osario Velado"] = {
399008,
},
["Actualizar fase - Demora de 10 s"] = {
399010,
},
["Ritual naga"] = {
399018,
},
["Red adicional - Boca del Río"] = {
399019,
},
["Red adicional - Colmigrima"] = {
399020,
},
["Red adicional - Fuerte Tyr"] = {
399021,
},
["Red adicional - Ascenso Ardiente"] = {
399022,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["Cenizasombra"] = {
399031,
},
["Campamento de Coalescencia: Ventoceniza"] = {
399032,
},
["Cangrejo con coco al curry"] = {
399034,
},
["Chuleta de talbuk braseada picante"] = {
399035,
},
["Salmón furia del sur grillado"] = {
399038,
},
["Festín para los ancestros"] = {
399040,
},
["Brújula perdida"] = {
399041,
},
["Remove Aura-Learn Special Recipes - Cooking Orc Heritage"] = {
399043,
},
["Pet Toy - Rubber Fish - Throw Ball"] = {
399046,
},
["Pet Toy - Fetch Ball - Has Rubber Fish"] = {
399048,
},
["Pet Toy - Fetch Ball - Change Action Trigger"] = {
399049,
},
["[DNT] Seeking Stormling"] = {
399055,
399056,
},
["Concentración indomable"] = {
399057,
},
["In Fishing Hole: Dragonskull Island [DNT]"] = {
399058,
},
["Loc 6 Net 1 Controller Aura [DNT]"] = {
399060,
},
["Agarrar cangrejo"] = {
399066,
436972,
436982,
},
["[DNT] Totem Visual"] = {
399070,
},
["Darting Sting Protection (DNT)"] = {
399072,
},
["[DNT] Warm Dragonfruit Pie"] = {
399074,
399075,
},
["Preparándose"] = {
399076,
1227656,
1243463,
},
["[DNT] Lava Orb Visual"] = {
399078,
408449,
},
["Fisura de caparazón"] = {
399079,
399080,
},
["Carga desintoxicante"] = {
399084,
},
["Descarga de lava de las sombras"] = {
399086,
},
["[DNT] Catch Fish"] = {
399227,
},
["[DNT] Cosmetic Elemental Binding Water Chain Restraint - Rebel Dragonkin"] = {
399231,
},
["Throw Toy 03 T1"] = {
399232,
},
["Place Toy 03 T2"] = {
399233,
},
["Place Toy 03 T3"] = {
399234,
},
["Throw Toy 03 T2"] = {
399235,
},
["Throw Toy 03 T3"] = {
399236,
},
["onInteract Toy 03 T1"] = {
399237,
},
["onInteract Toy 03 T2"] = {
399238,
},
["onInteract Toy 03 T3"] = {
399239,
},
["Cosmetic Aura: Subdued Book Creature [DNT]"] = {
399243,
},
["[DNT] Get Token"] = {
399244,
399302,
399307,
399313,
},
["[DNT] Summon Lt. 4"] = {
399245,
},
["Place Toy 04 T1"] = {
399246,
},
["Throw Toy 04 T1"] = {
399247,
},
["Place Toy 04 T2"] = {
399248,
},
["Place Toy 04 T3"] = {
399249,
},
["Place Toy 05 T1"] = {
399250,
},
["Place Toy 05 T2"] = {
399251,
},
["Place Toy 05 T3"] = {
399252,
},
["Place Toy 06 T1"] = {
399253,
},
["Place Toy 06 T2"] = {
399254,
},
["Place Toy 06 T3"] = {
399255,
},
["[DNT] Potion Heal Impact"] = {
399256,
},
["Place Toy 07 T1"] = {
399257,
},
["Place Toy 07 T2"] = {
399258,
},
["Place Toy 07 T3"] = {
399259,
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
["[DNT] Summon Lt. 5"] = {
399271,
},
["[DNT] Transition to Feast"] = {
399272,
},
["[DNT] Transition to Feast 2"] = {
399274,
},
["onInteract Toy 04 T1"] = {
399275,
},
["onInteract Toy 04 T2"] = {
399276,
},
["onInteract Toy 04 T3"] = {
399277,
},
["onInteract Toy 05 T1"] = {
399278,
},
["onInteract Toy 05 T2"] = {
399279,
},
["onInteract Toy 05 T3"] = {
399281,
},
["onInteract Toy 06 T1"] = {
399282,
},
["onInteract Toy 06 T2"] = {
399283,
},
["onInteract Toy 06 T3"] = {
399284,
},
["onInteract Toy 07 T1"] = {
399285,
},
["onInteract Toy 07 T2"] = {
399286,
},
["onInteract Toy 07 T3"] = {
399287,
},
["Rastro de olor 1"] = {
399288,
},
["[DNT] Cleansed Refti"] = {
399290,
},
["[DNT] - Unused Tyr Ability 4"] = {
399293,
},
["Luz de Tyr"] = {
399294,
},
["[DNT] - Unused Tyr Ability 5"] = {
399296,
},
["Scent Trail 1 area trigger"] = {
399297,
},
["[DNT] Conversation - Saurfang Message - Durak"] = {
399298,
},
["Señal de ensalmador"] = {
399300,
399320,
399784,
404990,
},
["Hotspot Visual 1"] = {
399301,
},
["[DNT] Conversation - Saurfang Message - Thrall"] = {
399303,
},
["[DNT] Conversation - Saurfang Message - Eitrigg"] = {
399305,
},
["[DNT] Get Treasure"] = {
399309,
},
["[DNT] Pick Fight Ping"] = {
399315,
},
["[DNT] Remove Guest of Honor & Booterang"] = {
399317,
},
["[DNT] Bronze Dragon Magic Burst"] = {
399318,
},
["Ensalmador dracthyr"] = {
399321,
399789,
},
["Create Mushroom Sample [DNT]"] = {
399323,
},
["Capture Aura [DNT]"] = {
399326,
},
["¡Poder del polen!"] = {
399327,
},
["Pollen Aura [DNT]"] = {
399328,
},
["Cancel Phase [DNT]"] = {
399329,
},
["Complete Zone 02 Choice (DNT)"] = {
399330,
},
["Complete Zone 03 Choice (DNT)"] = {
399331,
},
["Complete Zone 04 Choice (DNT)"] = {
399332,
},
["Complete Zone 05 Choice (DNT)"] = {
399333,
},
["Pollen Ping [DNT]"] = {
399334,
},
["Combo destructor"] = {
399335,
399336,
399343,
},
["Algo apestoso"] = {
399337,
},
["¡Cava!"] = {
399339,
},
["Visión insidiosa"] = {
399342,
},
["Enlazar caracol"] = {
399344,
},
["Maintain Summon - Kalecgos [DNT]"] = {
399345,
399350,
399490,
},
["Lazo para caracoles"] = {
399347,
},
["[DNT]Summon Slime Object"] = {
399348,
},
["[DNT] To Tyrhold"] = {
399351,
},
["Sopa explosiva"] = {
399489,
399499,
},
["Saza Option 1 [DNT]"] = {
399492,
},
["[DNT] Get Keg"] = {
399493,
},
["[DNT] Delete Items"] = {
399495,
},
["[DNT] Complete Clan Tracking Quest"] = {
399498,
},
["Aspiración profunda"] = {
399500,
},
["Recalibrado atómicamente"] = {
399502,
},
["Salva frígida"] = {
399504,
},
["[DNT] Mid-quest Clan Removal"] = {
399652,
},
["¡Pintura por todas partes!"] = {
399654,
},
["Ola de choque física"] = {
399655,
},
["Salva de lava de las sombras"] = {
399656,
},
["Costillas de uñagrieta suculentas"] = {
399657,
},
["Destruyendo ataduras"] = {
399658,
},
["Consume Pollen [DNT]"] = {
399659,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["Chuleta de talbuk grillada"] = {
399661,
},
["Géiser de lava de las sombras"] = {
399662,
399663,
399664,
},
["Bee Pollen Accept Aura [DNT]"] = {
399665,
},
["Encantamiento de resguardo"] = {
399666,
},
["Colas de centollo de oasis"] = {
399667,
},
["Chuletillas de quimerok con queso"] = {
399669,
},
["Patas de zancudo de llanura"] = {
399670,
},
["Jabalí asado"] = {
399671,
},
["Planeador morqut"] = {
399675,
},
["Nova de lava de las sombras"] = {
399678,
},
["Exhalación de Trueque de alma"] = {
399685,
},
["Magma embotellado"] = {
399687,
399688,
399689,
},
["[DNT]Slime Trail"] = {
399694,
},
["Lanzar comida para peces"] = {
399695,
399700,
},
["Convertirse en Olie"] = {
399696,
399697,
},
["Semblante pintoresco elegante"] = {
399705,
},
["[DNT] Conversation - Q0 Accept"] = {
399706,
},
["Armonización jurahechizos"] = {
399707,
},
["Salamantra tronaforjada"] = {
399708,
},
["Remolino arcano"] = {
399719,
424359,
},
["Vínculo elemental fallido"] = {
399720,
},
["Bombardeo azur"] = {
399721,
399722,
399739,
},
["[DNT] Summon Healing Wing"] = {
399727,
399728,
},
["Legado del león"] = {
399729,
399730,
399731,
399752,
},
["Legado de Draenor"] = {
399732,
399734,
399735,
399753,
},
["Timeline Scene  (DNT)"] = {
399733,
399751,
399775,
400046,
403847,
},
["Event if LQ07 Q01/02 Both Accepted [DNT]"] = {
399736,
},
["Teletransporte a los Archivos"] = {
399740,
1288928,
},
["[DNT] Summon Tank Wing"] = {
399741,
399742,
},
["Invocar cristal de distorsión"] = {
399744,
},
["Refuerzos distorsivos"] = {
399746,
399750,
},
["(DNT) Rolie Molie Olie: Override Spells"] = {
399747,
},
["Enter Scenario (DNT)"] = {
399749,
404055,
1239275,
1241231,
1248013,
},
["[DNT] Summon Red Dracthyr"] = {
399754,
399755,
},
["[DNT] Summon Blue Dracthyr"] = {
399756,
},
["[DNT] Summon Blue  Dracthyr"] = {
399757,
},
["Acompañamiento de Alexstrasza"] = {
399760,
},
["¡Salto de caracol!"] = {
399761,
},
["Contenida"] = {
399763,
},
["Flor volcánica"] = {
399765,
},
["Get Brew Ingredients Herbs [DNT]"] = {
399766,
},
["Get Brew Ingredients Lichen [DNT]"] = {
399767,
},
["Get Brew Ingredients Meat [DNT]"] = {
399768,
},
["[DNT] Fire Enchant Visual"] = {
399769,
},
["Invocar charco de caracol"] = {
399771,
},
["Invocar charco de baba"] = {
399772,
399776,
},
["Event if LQ07 Q01/02 Both Completed [DNT]"] = {
399778,
},
["[DNT] Boss Channel Knockback"] = {
399788,
},
["Portal Capture [DNT]"] = {
399934,
401332,
401333,
401334,
401682,
401686,
401694,
},
["Ride Vehicle - Break on Combat"] = {
399939,
},
["[DNT] Ping All Summons"] = {
399945,
},
["Interact Alpha [DNT]"] = {
399946,
},
["Llamas totémicas"] = {
399947,
411632,
},
["Captured Event [DNT]"] = {
399952,
},
["Dummy Despawn Aura [DNT]"] = {
399957,
},
["Dummy Despawn Aura Remove - Seis [DNT]"] = {
399958,
},
["Dummy Despawn Aura Remove - Modor [DNT]"] = {
399959,
},
["flag credits [dnt]"] = {
399964,
},
["Cesta de peces"] = {
399970,
400013,
410942,
},
["[DNT] First Rebel Conversation"] = {
399971,
},
["[DNT] Second Rebel Conversation"] = {
399972,
},
["[DNT] Third Rebel Conversation"] = {
399973,
},
["[DNT] Fourth Rebel Conversation"] = {
399974,
},
["[DNT] Fifth Rebel Conversation"] = {
399975,
},
["[DNT] Vehicle tells Climber to Abandon"] = {
399982,
},
["Ritual de clamallamas"] = {
399987,
},
["Summon Slime Game Object (DNT)"] = {
399988,
},
["[DNT] Complete Clean-up"] = {
399993,
},
["Llama energizante"] = {
400006,
},
["Aturdido por un pez"] = {
400007,
},
["Ursol's Wisdom [DNT]"] = {
400008,
},
["Cavar más rápido"] = {
400020,
},
["Cavar más profundo"] = {
400025,
411041,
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
["Senegos Goodbye (DNT)"] = {
400047,
},
["Catador de cerveza invernal"] = {
400049,
},
["Bee Aggro Ping [DNT]"] = {
400051,
439529,
},
["Estallido disonante"] = {
400052,
},
["Velo de orgullo"] = {
400053,
},
["Rapidez cósmica"] = {
400059,
},
["Recogiendo pluma"] = {
400061,
},
["Channel: Arcane to Target AoE [DNT]"] = {
400064,
},
["Polvo soporífero"] = {
400066,
},
["[DNT] Skull Cosmetic Aura"] = {
400072,
},
["Hojas pulverizadoras"] = {
400073,
400206,
},
["[DNT] Ping Whelp"] = {
400074,
},
["[DNT] Kill Credit: Habitat pieces"] = {
400075,
400309,
},
["[DNT] Hozen Pirate Cosmetic Aura"] = {
400076,
},
["Resultado diplomático"] = {
400087,
},
["(DNT) Rolie Molie Olie: Cancel Everything"] = {
400088,
},
["Lecciones de Shaohao"] = {
400089,
},
["Lección de duda"] = {
400097,
},
["Scent Trail 1 Area Fill"] = {
400098,
},
["Lección de desesperación"] = {
400100,
400116,
400117,
},
["Lección de miedo"] = {
400103,
},
["Lección de furia"] = {
400106,
400145,
400146,
},
["La diplomacia gana - Posibilidad de paz"] = {
400107,
},
["La diplomacia falla - Lucha hasta el final"] = {
400108,
},
["[DNT] Emote - Meditate Mists"] = {
400109,
},
["Por los Sinvuelo"] = {
400110,
},
["Teleport to Theramore and kill credit [DNT]"] = {
400114,
},
["Negociación diplomática"] = {
400115,
},
["Cólera elemental"] = {
400120,
},
["¡Furia de los caracoles!"] = {
400121,
},
["10.0.5 - Generic - Storm - Weapon Enchant - High"] = {
400122,
},
["[DNT] Silverpine"] = {
400123,
},
["Caminata forestal"] = {
400126,
400129,
},
["Ubicar a Myrrit"] = {
400130,
},
["Oler"] = {
400131,
411068,
},
["Llevando a Myrrit"] = {
400133,
},
["Trituradora de alas"] = {
400135,
400138,
400144,
400159,
400161,
},
["[DNT] Storm Clickable Medium - Water"] = {
400136,
},
["Amigo olfatopo"] = {
400137,
},
["Tempestad incesante"] = {
400140,
},
["[DNT] Cleanup Action: Despawn Clones"] = {
400147,
},
["[DNT] Storm Clickable Medium - Fire"] = {
400148,
},
["[DNT] Storm Clickable Medium - Earth"] = {
400149,
},
["[DNT] Storm Clickable Medium - Air"] = {
400150,
},
["Teleport - return to quest start [DNT]"] = {
400152,
},
["[DNT] Dig - Activate Objects"] = {
400156,
},
["Carroña salvaje"] = {
400157,
400162,
400164,
400172,
400173,
400230,
400234,
400436,
400940,
400942,
400945,
},
["Saeta de época"] = {
400165,
1254720,
1254721,
},
["Give Rep [DNT]"] = {
400166,
},
["[DNT] Summon Treasure Chest (LQM)"] = {
400168,
},
["[DNT] Collect Debris Kill Credit"] = {
400175,
},
["[DNT] Place Niffen"] = {
400176,
},
["Orbe de magma volátil"] = {
400177,
400179,
400186,
400245,
400246,
400247,
},
["Salva corrosiva"] = {
400180,
413606,
413607,
},
["[DNT] Follow - Summon"] = {
400182,
},
["Paseo con Rupert"] = {
400189,
400302,
},
["[DNT] Push Keys"] = {
400195,
},
["Producto del miedo"] = {
400196,
},
["[DNT] Drop Totem"] = {
400199,
},
["Remate abrumador"] = {
400205,
},
["Ursoc's Strength [DNT]"] = {
400217,
},
["Espinas de acero"] = {
400222,
400223,
},
["Any Artifact Collected [DNT]"] = {
400229,
},
["[DNT] Elemental Full of Snakes"] = {
400231,
},
["Create Orb Artifact [DNT]"] = {
400235,
},
["[DNT] Ebyssian Guardian"] = {
400236,
400238,
400503,
400504,
400780,
400782,
400907,
400910,
400988,
400989,
401036,
401037,
401062,
401063,
},
["Create Titan Artifact [DNT]"] = {
400237,
},
["Otro paseo con Rupert"] = {
400242,
401251,
409023,
409079,
409080,
409081,
},
["ClearAllDebuffs"] = {
400259,
},
["Polvo de supresión dracónica"] = {
400270,
400336,
},
["Noche cerrada"] = {
400278,
400360,
},
["Armadura de escoria"] = {
400279,
414815,
414816,
},
["[DNT] Release Snake Missile"] = {
400281,
},
["[DNT] Summon Relocated Watersnakes"] = {
400282,
},
["Quemar el dolor"] = {
400283,
400284,
400286,
},
["Frost Channel with small blue fireballs [DNT]"] = {
400285,
},
["Sabiduría infinita de Instructauro"] = {
400287,
},
["Hora de apalear"] = {
400289,
},
["Recoger serpiente de agua"] = {
400293,
},
["[DNT] Collect Watersnake"] = {
400294,
},
["Mod Speed Flight Bonus - Increase [DNT]"] = {
400297,
},
["A Room without a View [DNT]"] = {
400298,
},
["[DNT] Alexstrasza and Belaphon Conversation Credit"] = {
400299,
},
["Búmeran óseo"] = {
400300,
400348,
400349,
400350,
400354,
403173,
403174,
403175,
403176,
403177,
403178,
},
["Llegada del paseo con Rupert"] = {
400304,
},
["Idioma fúrbolg"] = {
400307,
},
["Visión de matadragones"] = {
400308,
408167,
408173,
},
["RP Party Timeline Scene [DNT]"] = {
400311,
417311,
},
["Diapasón armonizador para cristales"] = {
400312,
400812,
},
["Faltriquera de especias resplandeciente"] = {
400319,
400807,
},
["Piedra temblorosa amplificada"] = {
400323,
},
["Cangrejo que croa esquivo"] = {
400325,
},
["Marcador de cristal resplandeciente"] = {
400327,
400809,
},
["Cuero prístino reforzado"] = {
400328,
400814,
},
["Brebaje orco"] = {
400329,
},
["Avalancha despierta"] = {
400330,
400333,
400342,
},
["Trampas de púas"] = {
400334,
400335,
400344,
},
["[DNT] Djaradin Elder Energy Controller"] = {
400341,
},
["10.1 Ch.2 - Kill Credit Conversation - opening conversation"] = {
400343,
},
["Abrir árbol de atributos"] = {
400345,
400346,
400365,
400366,
},
["Crear configuración de atributos"] = {
400347,
413218,
467301,
1213236,
1224708,
1248638,
1248719,
1248722,
1298481,
},
["Semillas de flor de vida inertes"] = {
400351,
},
["Teleport to Winterspring and kill credit [DNT]"] = {
400352,
},
["Runa disipadora arcana"] = {
400353,
400811,
},
["Invocar sabueso humeante"] = {
400356,
432691,
},
["Tridente ceremonial antiguo"] = {
400357,
400808,
},
["Embate óseo"] = {
400358,
400362,
400371,
},
["Caja de voz gnómica"] = {
400359,
400810,
},
["Despawn Stormlings"] = {
400361,
},
["Banda de fuerza amalgamada"] = {
400364,
},
["Snowball Test"] = {
400369,
},
["Protección de piedra"] = {
400372,
400373,
400374,
400375,
400376,
400378,
400443,
},
["Raciones repartidas cronológicamente"] = {
400379,
},
["Protección de tormenta"] = {
400380,
},
["Desplazador posicional"] = {
400383,
400384,
400419,
400425,
400434,
},
["¡Enfréntame!"] = {
400385,
426561,
},
["Hueso de animal afilado"] = {
400388,
},
["[DNT] Raszageth - Corpse Transfer to Earth Platform"] = {
400389,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["Cometa morqut tradicional"] = {
400391,
400815,
},
["Baluarte de Voraxian"] = {
400396,
},
["Romper sello de pergamino"] = {
400399,
400401,
400402,
400403,
},
["[DNT] Shaw Vanessa Stay awhile"] = {
400404,
},
["[DNT] Chat Bubble"] = {
400406,
435993,
435995,
443188,
470449,
1225777,
},
["[DNT] Ping Vanessa"] = {
400408,
},
["[DNT] Shaw Vanessa Stay awhile START PING"] = {
400410,
400412,
400415,
},
["[DNT] Surigosa - Visage Transform"] = {
400414,
},
["Ojo atento de Voraxian"] = {
400416,
400423,
},
["[DNT] Wallclimb VFX"] = {
400418,
},
["[DNT] Growth Area"] = {
400421,
},
["Crecimiento espiritual"] = {
400422,
},
["Reubicación posicional"] = {
400424,
408285,
},
["Rayo infernal"] = {
400430,
400431,
400432,
402547,
},
["Carrera de dracoequitación"] = {
400433,
},
["Wild Scavenging Aura [DNT]"] = {
400437,
},
["Blandir el agua"] = {
400438,
},
["Hurgamiento húmedo"] = {
400440,
400444,
400446,
406187,
406189,
406191,
406193,
406195,
406197,
406199,
},
["Ardiente y caliente"] = {
400441,
},
["Hurgamiento acalorado"] = {
400442,
400445,
400447,
406188,
406190,
406192,
406194,
406196,
406198,
406200,
},
["Portal experimental"] = {
400448,
400451,
},
["[DNT] Call Climbers Center"] = {
400452,
409325,
},
["Snowball Vehicle Test"] = {
400457,
400458,
},
["Ira de los vientos"] = {
400460,
},
["Furia titánica"] = {
400462,
},
["Fin de observación"] = {
400464,
},
["Encantamiento de cinturón de objetos: Amplificador de espacio"] = {
400465,
},
["Bomba de sopa picante"] = {
400466,
400467,
},
["Invocar a Durak"] = {
400469,
400470,
},
["[DNT] Out of Bounds"] = {
400471,
1279405,
1280120,
1282447,
1286574,
},
["Recarga táctica"] = {
400472,
473522,
1301406,
},
["Lava Visual"] = {
400476,
},
["Elemental Empowerment [DNT]"] = {
400479,
},
["Rajadura destrozapiedras"] = {
400481,
400482,
},
["[NYI] Start With Gold"] = {
400485,
},
["Horno de fundición"] = {
400486,
400487,
400488,
400490,
462950,
462969,
462971,
463143,
469813,
},
["Plantar estandartes"] = {
400489,
400491,
407453,
},
["Grito de matadragones"] = {
400492,
},
["Viaje en planeador"] = {
400494,
400496,
},
["[DNT] Ride Taxi Drake"] = {
400495,
},
["[DNT] Sabellian Guardian"] = {
400505,
400506,
400779,
400781,
400909,
400912,
401038,
401040,
},
["[DNT] Windburst Missiles"] = {
400507,
400508,
400509,
400510,
},
["Wither Will"] = {
400511,
},
["Calor insoportable"] = {
400512,
400514,
404372,
},
["Maintain Summon - Sindragosa [DNT]"] = {
400520,
400521,
400522,
},
["Avance de los vendavales"] = {
400523,
},
["Anulación de mapa"] = {
400526,
400527,
},
["Líder de eliminaciones"] = {
400530,
},
["Flujo del bosque"] = {
400531,
470581,
},
["[DNT] Ping Birds G03"] = {
400532,
400548,
},
["Síntesis salvaje"] = {
400533,
400534,
422381,
},
["[DNT] Cutscene"] = {
400535,
467533,
467535,
},
["[DNT] Play Movie"] = {
400536,
427377,
1243091,
},
["Poción purificadora"] = {
400537,
400538,
},
["[DNT] Ping Birds G01"] = {
400546,
427902,
},
["Armadura de draco"] = {
400549,
},
["Notas de expedición de la Llama Hendida"] = {
400550,
},
["Summon Vile Spirits Visual Periodic [DNT]"] = {
400556,
},
["Permanent Feign Death ( Small Dark Blood Pool, no anim)"] = {
400557,
442423,
442425,
442426,
},
["¡Exploración de cuevas!"] = {
400561,
401153,
401154,
401155,
401409,
401410,
401411,
401412,
401414,
},
["Exploradores"] = {
400562,
},
["Eon Dummy [DNT]"] = {
400564,
},
["¡Otra exploración de cuevas!"] = {
400565,
},
["Autoenraizarse - con demora"] = {
400566,
410982,
},
["Fuente de calor"] = {
400568,
},
["Event Trigger [DNT]"] = {
400570,
},
["Vórtice arcano"] = {
400576,
400577,
1254342,
},
["Incense Burner Interacted [DNT]"] = {
400581,
},
["Invocación descontrolada"] = {
400583,
400584,
400607,
400611,
400612,
},
["Ritual VFX [DNT]"] = {
400590,
},
["[DNT] Elemental Summons in Area Trigger"] = {
400591,
},
["[DNT] Sawing"] = {
400595,
},
["[DNT] Map Marker"] = {
400596,
},
["Aniquilación infinita"] = {
400597,
401463,
401482,
},
["[DNT] Teleport Race 001"] = {
400599,
},
["[DNT] Teleport Race 002"] = {
400600,
},
["[DNT] Teleport Race 003"] = {
400601,
},
["[DNT] Teleport Race 004"] = {
400602,
},
["[DNT] Teleport Race 005"] = {
400604,
},
["Dragonwhelp Carry Cheese [DNT]"] = {
400617,
},
["[DNT]Room Center Area Trigger"] = {
400627,
},
["[DNT]Room Conduit 1 Area Trigger"] = {
400628,
},
["Espíritu del buey"] = {
400629,
},
["Dominio del mar"] = {
400631,
400633,
400664,
400793,
},
["Enter Breaking Ground"] = {
400637,
},
["Leave Breaking Ground"] = {
400638,
},
["Finish Breaking Ground"] = {
400639,
},
["Golpe divisor"] = {
400641,
408239,
408242,
},
["Succión de piedra de juramento"] = {
400642,
},
["[DNT] Get Ingredients"] = {
400648,
},
["Chispa de Tyr"] = {
400649,
400679,
400680,
400681,
400683,
},
["Spawn In Visual [DNT]"] = {
400652,
},
["Grant 375 Artisan's Consortium Rep (DNT)"] = {
400654,
},
["Grant 125 Artisan's Consortium Rep (DNT)"] = {
400658,
},
["Grant 250 Artisan's Consortium Rep (DNT)"] = {
400660,
},
["Grant 500 Artisan's Consortium Rep (DNT)"] = {
400661,
},
["Lanzamiento de atormentador"] = {
400662,
400663,
},
["Dracoequitación"] = {
400666,
},
["Crear bufas"] = {
400673,
421765,
1270705,
},
["Crear brazales"] = {
400674,
421760,
1270716,
},
["Entrar en la bóveda"] = {
400675,
400689,
},
["[DNT] Tied"] = {
400677,
},
["Lluvia de devastación"] = {
400685,
400687,
400688,
458780,
458781,
458782,
458784,
458785,
},
["[DNT]Missing Incense Ghost Aura"] = {
400694,
},
["Pez globo con pimienta"] = {
400695,
400701,
400703,
},
["Afectado por llama de las sombras"] = {
400697,
400753,
407867,
},
["Polvo multiuso para ornamentar de Griftah"] = {
400698,
463429,
},
["[DNT] VanCleef's Elixir of Speed"] = {
400699,
},
["Cerca de Shaw en Páramos de Poniente"] = {
400702,
},
["[DNT] Storm's Fury Event Completion"] = {
400704,
},
["[DNT] Grab Heat Source"] = {
400705,
},
["[DNT] Mark of Wind"] = {
400706,
},
["[DNT] Mark of Lightning"] = {
400707,
},
["Estela de magma"] = {
400712,
400713,
400714,
},
["Nube de nieve"] = {
400716,
},
["AI Need: Attack Friendly"] = {
400717,
},
["(DNT) Teleport to Zaralek Cavern"] = {
400718,
},
["(DNT) Falling"] = {
400720,
},
["Armamentos de la escama"] = {
400722,
},
["Trituradora cohete 9001"] = {
400733,
},
["[DNT] Fire Orb + Rocks Spinning"] = {
400738,
},
["Doma de caracoles"] = {
400739,
},
["[DNT]Cancel Snail Lasso Override Aura"] = {
400740,
},
["[DNT] WQ Suppression"] = {
400742,
},
["Seguridad para artilugios"] = {
400743,
},
["[DNT] Begin Blubberwall's Charge!"] = {
400749,
400754,
},
["[DNT] In Imbu"] = {
400750,
},
["[DNT] Refresh Antidote"] = {
400755,
},
["Botormenta"] = {
400757,
404851,
404890,
404891,
404892,
404894,
},
["Recoger botarang"] = {
400759,
},
["[DNT] Send Blue Crystal"] = {
400760,
},
["KCtP: Skip Funeral [DNT]"] = {
400765,
},
["KCtP: Lighting Pyre 1 [DNT]"] = {
400766,
},
["KCtP: Speak to Baine [DNT]"] = {
400767,
},
["Riquezas animadas"] = {
400770,
400771,
400772,
},
["Juramento eterno"] = {
400773,
},
["[DNT]Room Conduit 2 Area Trigger"] = {
400774,
},
["[DNT]Room Conduit 3 Area Trigger"] = {
400775,
},
["[DNT]Room Conduit 4 Area Trigger"] = {
400776,
},
["Precisión arterial"] = {
400783,
},
["Keep Funeral Active [DNT]"] = {
400784,
1281585,
},
["Aberrus Entrance RP Conversation Scene 1"] = {
400785,
},
["[DNT] Spawn Spirits Event"] = {
400786,
400787,
},
["Corrupción obsidiana"] = {
400790,
},
["[DNT] Conversation - Ancestor Spirits"] = {
400791,
},
["Espíritus de visita"] = {
400792,
},
["Lanzamiento de IA: Kalecgos abre un portal"] = {
400794,
},
["Gólem de piedra incompleto"] = {
400797,
400798,
400799,
},
["Portal a la Caverna Zaralek"] = {
400802,
411122,
},
["Paso irrefrenable"] = {
400804,
},
["Fricción temporal"] = {
400813,
},
["Funeral Pyre Fire VFX [DNT]"] = {
400817,
},
["Perturbación entrópica"] = {
400818,
400819,
400824,
},
["[DNT] Summon Toxic Watersnakes"] = {
400821,
},
["Lanzamiento de tótem"] = {
400823,
},
["Forma de dragón de Voraxian"] = {
400825,
},
["Arrojar núcleos"] = {
400826,
400827,
},
["KCtP: Lighting Pyre 2 [DNT]"] = {
400830,
},
["[DNT] Totem Activated"] = {
400831,
},
["KCtP: Lighting Pyre 3 [DNT]"] = {
400833,
},
["KCtP: Lighting Pyre 4 [DNT]"] = {
400834,
},
["Poder fluyente"] = {
400835,
400836,
},
["[DNT] Emberthal Scouts Kill Credit"] = {
400837,
},
["Infusión de la plaga"] = {
400838,
404734,
},
["Arma de fuego salvaje"] = {
400842,
400843,
400844,
400845,
400846,
},
["Lava turbia"] = {
400848,
400858,
400859,
400860,
},
["Haz de clamallamas"] = {
400850,
},
["Full [DNT]"] = {
400851,
},
["Expulsar poder"] = {
400852,
400853,
},
["Ayudar a Ebisio"] = {
400855,
400856,
400861,
},
["Bunny Cosmetic [DNT]"] = {
400862,
},
["Ebyssian Visual [DNT]"] = {
400863,
},
["Misiones secundarias"] = {
400865,
},
["Gran estornudo"] = {
400866,
400939,
400944,
400952,
},
["[NYI] Rerroller"] = {
400867,
},
["Maestro de artefactos"] = {
400868,
},
["[NYI] Resurrection Health Increase"] = {
400870,
},
["[DNT] Near Pringly"] = {
400871,
},
["Liberar culebras de agua"] = {
400872,
400873,
},
["[NYI] Potion Cooldown Reduction"] = {
400874,
},
["Resguardo azur"] = {
400875,
},
["Mordedura fracturante"] = {
400877,
},
["[NYI] Offensive Spell Slot"] = {
400880,
},
["[NYI] Utility Spell Slot"] = {
400881,
},
["Lava de las sombras burbujeante"] = {
400882,
400884,
400886,
},
["Agresividad avivada"] = {
400883,
400936,
},
["[DNT] Living Bomb"] = {
400888,
},
["Tótems del clarividente"] = {
400890,
},
["Vigoroso"] = {
400893,
},
["Levantar burbuja"] = {
400895,
},
["Crecimiento de marea"] = {
400896,
400906,
},
["Burbujas flotantes"] = {
400898,
},
["Burbuja persistente"] = {
400900,
447024,
},
["Quedarse un rato"] = {
400902,
400903,
404337,
404338,
410989,
417802,
436178,
441114,
449068,
453613,
},
["[DNT] Whelp Race Clean Up"] = {
400904,
},
["Espuma sofocante"] = {
400908,
400946,
400947,
},
["¡Te atraparé!"] = {
400911,
400914,
},
["Reloj de plata"] = {
400913,
},
["Poción de invisibilidad prestada"] = {
400915,
},
["[DNT] Return To Daycare"] = {
400917,
},
["Introspección fortuita"] = {
400919,
},
["Sello de cazatesoros"] = {
400923,
},
["Gladiador Sanguinario"] = {
400924,
},
["Mente mecánica"] = {
400925,
},
["Mejora de arsenal"] = {
400927,
},
["Gafas de sol chulas"] = {
400930,
404137,
},
["Drenar radiación"] = {
400937,
},
["Death Message [DNT]"] = {
400949,
},
["Aluvión de lava"] = {
400953,
400954,
},
["Arpeo caótico de zaqali"] = {
400955,
},
["Arpeo empalador"] = {
400956,
406558,
},
["Impacto furioso"] = {
400959,
},
["Quemadura inestable"] = {
400960,
400964,
},
["Placas de tinieblas duraderas"] = {
400962,
},
["[DNT] Titan Radiation"] = {
400967,
},
["Golpes sulfúricos"] = {
400971,
},
["Attack [DNT]"] = {
400973,
400983,
406769,
409172,
409189,
},
["Agonía fundida"] = {
400974,
},
["Bestia lunar resplandeciente"] = {
400976,
},
["Knockdown [DNT]"] = {
400981,
},
["Destruir bastón"] = {
400984,
},
["Energía drenada"] = {
400985,
},
["Blindaje de aceroinfernal"] = {
400986,
411919,
411920,
411922,
},
["Invocar proyección elemental"] = {
400987,
},
["Rastro de erupción"] = {
400991,
400992,
400993,
},
["Abandonar la carrera"] = {
400997,
},
["Spear [DNT]"] = {
400998,
},
["[DNT] Whelp Race Complete"] = {
401000,
},
["Recogiendo sello de cuerno"] = {
401002,
401021,
401064,
401066,
},
["Secreto retorcido"] = {
401003,
},
["[DNT] Whelp Race Fireworks"] = {
401008,
},
["[DNT] World - Generic Camera Pan - With UI"] = {
401009,
},
["[DNT] Elemental Projection Visual Effects"] = {
401011,
},
["Paso veloz"] = {
401013,
423683,
},
["Oleada 1"] = {
401014,
},
["Oleada 3"] = {
401016,
},
["Golpe calamitoso"] = {
401022,
401998,
406222,
410848,
412277,
},
["Changing Anims [DNT]"] = {
401023,
},
["Lazos remendados"] = {
401026,
401027,
},
["Justicia de Baine"] = {
401029,
413972,
},
["Help [DNT]"] = {
401031,
},
["Disparos en ráfaga"] = {
401033,
1277571,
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
["Recuperación milagrosa"] = {
401043,
440674,
459151,
},
["Conjunto: Armadura de tormenta de fuego"] = {
401044,
},
["Fire Stalker Visual - Small [DNT]"] = {
401052,
414769,
},
["Teleport to Questgiver [DNT]"] = {
401053,
},
["Fire Stalker Visual - Medium [DNT]"] = {
401054,
414772,
},
["Fire Stalker Visual - Large [DNT]"] = {
401055,
},
["[DNT] Minor Energy Visual"] = {
401056,
},
["[DNT] Major Energy Visual"] = {
401057,
},
["Energía menor"] = {
401058,
},
["Energía mayor"] = {
401059,
},
["Ojo de explorador"] = {
401060,
},
["A puñetazos limpios"] = {
401061,
},
["Ping Guardian [DNT]"] = {
401070,
},
["Barrido completo"] = {
401071,
401072,
},
["Ebyssian Mana [DNT]"] = {
401073,
},
["Roboalarma de proximidad 3000"] = {
401075,
},
["Cancel Guardian [DNT]"] = {
401076,
1214071,
},
["Guardián de agua"] = {
401081,
401082,
401083,
},
["Resguardo arcano reflector"] = {
401090,
401091,
},
["Disolvente de piedras"] = {
401093,
401094,
401196,
},
["Vórtice de llama de las sombras"] = {
401096,
401098,
},
["Susurros siniestros"] = {
401097,
402747,
402750,
402762,
402763,
402765,
403585,
403588,
410827,
},
["Sobrecarga de tormenta"] = {
401100,
443772,
443796,
443834,
1249380,
1289078,
1316422,
1316423,
},
["Chorro de lava de las sombras"] = {
401105,
401106,
401107,
401109,
},
["Acometida del fénix"] = {
401108,
405876,
407681,
},
["[DNT] Kat Test Spell"] = {
401111,
444444,
},
["Mordedura agonizante"] = {
401113,
},
["[DNT] Progress Selector"] = {
401114,
401221,
},
["[DNT] Summon Murlocs"] = {
401115,
},
["Kill Credit: Major Pylon"] = {
401117,
},
["[DNT] Snail Mount Speed 1"] = {
401120,
1279235,
},
["[DNT] Summon Enemies Objective 2"] = {
401121,
},
["Luna creciente"] = {
401122,
},
["Filotormenta salvaje"] = {
401123,
401336,
401337,
},
["Ejecución ferviente"] = {
401124,
404271,
404277,
404301,
408659,
},
["Bestias corrompidas"] = {
401125,
409161,
},
["Traición salvaje"] = {
401126,
},
["Grito desesperado"] = {
401127,
404520,
404565,
1290984,
},
["Agarre salvaje"] = {
401128,
},
["Tótem de elemental de sombra"] = {
401129,
402814,
409149,
},
["Espíritu, agua y descomposición"] = {
401132,
404788,
404801,
404808,
404809,
404814,
404827,
409121,
},
["Cambio salvaje"] = {
401133,
405171,
},
["Danza del caos"] = {
401134,
405284,
405285,
},
["Aliento salvaje"] = {
401135,
404402,
404428,
404429,
404430,
},
["Hielo ancestral"] = {
401136,
},
["[DNT] Snail Mount Speed 2"] = {
401137,
1279237,
},
["[DNT] Snail Mount Speed 3"] = {
401138,
1279238,
},
["[DNT] Snail Mount Speed 4"] = {
401139,
1279239,
},
["[DNT] Summon Snakes"] = {
401141,
},
["Portal activo"] = {
401144,
},
["Quedarse un rato e iniciar conversación"] = {
401146,
},
["Tierra sofocante"] = {
401147,
401156,
401160,
401175,
403289,
406861,
},
["[DNT] - Summon Big Fish"] = {
401151,
},
["Bronze Drakonid LT Off Hand"] = {
401157,
},
["Invocar matriz titánica"] = {
401158,
},
["[DNT] Snail Yeah"] = {
401159,
},
["Dracomandante Sarkareth"] = {
401164,
},
["Carrera"] = {
401166,
},
["Caras familiares"] = {
401172,
405279,
407504,
419340,
419364,
},
["[DNT] Elemental Snakes Check"] = {
401174,
},
["Luz azul"] = {
401177,
1282436,
},
["Corazón fundido de Rashok"] = {
401183,
402314,
426908,
},
["Radiancia fundida"] = {
401186,
409898,
},
["Derrame de Arrabio"] = {
401187,
},
["Cancel Quaking on Self"] = {
401188,
},
["Evento de Fyrakk - Llanuras de Ohn'ahra"] = {
401189,
401225,
},
["Guardián del Vacío"] = {
401190,
},
["Vórtice iraviento"] = {
401191,
401194,
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["Dispensador de bombas fuego de dragón"] = {
401201,
401208,
408667,
408671,
408675,
408682,
408694,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["Vacío interestelar"] = {
401215,
405833,
410667,
},
["Incienso vigorizante"] = {
401216,
},
["Chatarra aberrante"] = {
401220,
},
["Trabuco exageradamente complejo"] = {
401222,
},
["Cargado de electricidad"] = {
401223,
},
["[DNT] Objective 1"] = {
401224,
},
["Llamas aberrantes"] = {
401228,
},
["Cólera de Fyrakk"] = {
401229,
401234,
403034,
405227,
405231,
},
["Agilidad aberrante"] = {
401230,
},
["[DNT] Cameo Event Credit"] = {
401231,
},
["Vendemático"] = {
401235,
},
["Resguardo agónico"] = {
401238,
},
["Resguardo de ira ignota"] = {
401239,
},
["Moco dorado"] = {
401240,
},
["Golpe de arrabio"] = {
401241,
},
["Corrupción pulsante"] = {
401245,
401250,
},
["Oro supurante"] = {
401246,
},
["not sure"] = {
401247,
},
["Conversation: Ch05 Q02 Start [DNT]"] = {
401252,
},
["Estandarte atronador de los Aspectos"] = {
401253,
401262,
},
["En gesta"] = {
401255,
},
["Ira agónica"] = {
401257,
},
["Cayada pesada"] = {
401258,
408873,
},
["Frenada de piedra"] = {
401260,
},
["Voluntad terránea"] = {
401261,
},
["Fórmula experimental"] = {
401265,
},
["Aparición de relámpago"] = {
401266,
},
["Invocación corrupta"] = {
401268,
409160,
},
["Ebyssian Transform: Visage to Dragon [DNT]"] = {
401269,
401276,
411274,
},
["Guiso de gusano y tubérculos"] = {
401270,
},
["Presteza pielnevada"] = {
401271,
},
["Fuerza de la prole"] = {
401272,
},
["Quest Accepted [DNT]"] = {
401273,
404037,
444314,
},
["Mezcla extraña"] = {
401277,
1294242,
},
["Mezcla repugnante"] = {
401281,
},
["Línea temporal erosionada"] = {
401282,
},
["[DNT] Barrier Visual"] = {
401283,
},
["[DNT] Start Conditioned Event - Wave 4"] = {
401284,
},
["Oleada 4"] = {
401285,
},
["Llama potenciada"] = {
401287,
401288,
401290,
418216,
},
["Esencia intemporal"] = {
401291,
401298,
401302,
},
["Ebyssian Transform: Dragon -> Visage [DNT]"] = {
401294,
401295,
},
["Yunque de bolsillo de elementium"] = {
401303,
408513,
408534,
408535,
408536,
408537,
408538,
408539,
408540,
408584,
},
["¡Rompecombos!"] = {
401307,
},
["Contraalivio"] = {
401310,
401311,
},
["Carnicería de aceroinfernal"] = {
401316,
401318,
401319,
401328,
401331,
401335,
},
["Confiscar balista"] = {
401320,
},
["Revólver de disparo relámpago"] = {
401321,
},
["Cosmetic - Fish hits water Splash"] = {
401323,
},
["Deflagración resonante"] = {
401324,
},
["Eclosión de viboreznos"] = {
401341,
},
["Oscuridad interna"] = {
401344,
},
["Fauces incineradoras"] = {
401348,
401501,
401507,
401509,
401522,
404755,
404776,
404846,
408955,
408966,
},
["Ballista Destroy Self [DNT]"] = {
401351,
},
["Escupitajo maldito"] = {
401355,
1258159,
},
["Explosión de combustión"] = {
401362,
},
["Recuperación de época"] = {
401365,
411821,
416141,
416241,
416252,
},
["Propulsor dracónico experimental"] = {
401367,
401375,
},
["Unirse al equipo Dragontina"] = {
401369,
401371,
401372,
},
["Garras profundas"] = {
401370,
},
["Nueces tostadas"] = {
401376,
},
["Disparar balista"] = {
401379,
1227901,
},
["Enfoque llameante"] = {
401381,
410789,
410791,
},
["Aullido opresor"] = {
401383,
401384,
401386,
},
["[DNT] Forbidden Memoire"] = {
401387,
},
["Fyrakk Approaching [DNT]"] = {
401388,
},
["Water [DNT]"] = {
401389,
401429,
401433,
401436,
},
["Vasija de sombra abrasadora"] = {
401395,
},
["Earth [DNT]"] = {
401396,
401424,
401434,
401437,
},
["Brillo robótico"] = {
401402,
401406,
},
["Kill Credit: Djaradin Barricade [DNT]"] = {
401408,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["Portal KC Ping [DNT]"] = {
401415,
},
["Air [DNT]"] = {
401416,
401430,
401435,
401438,
},
["Conducto del Anciano"] = {
401419,
411709,
},
["Pisotón de arena"] = {
401420,
401421,
405813,
405817,
412907,
},
["Charco de arena marchito"] = {
401425,
401794,
412944,
418420,
},
["Ocultar jugador"] = {
401426,
},
["Llama de las sombras voraz"] = {
401428,
},
["[DNT]Conduit Energy WS Check"] = {
401439,
},
["Kill Credit: Djaradin Supplies [DNT]"] = {
401442,
},
["Salud de pilar - Menor"] = {
401446,
},
["Aura de tiempo de avizor obsidiana"] = {
401453,
},
["Torreta de avizor obsidiana"] = {
401454,
},
["Explosión obsidiana"] = {
401455,
425264,
425489,
},
["Tierra retorcida"] = {
401456,
401480,
401796,
402830,
402902,
407731,
409241,
409488,
},
["Kill Credit: Extinguish Fire [DNT]"] = {
401457,
406797,
},
["Fire [DNT]"] = {
401458,
405593,
409330,
442441,
},
["Bombero voluntario"] = {
401461,
406809,
},
["Contra rápida"] = {
401464,
},
["Vuelo aullante"] = {
401468,
401469,
},
["Salud de pilar - Mayor"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["Red para caracoles"] = {
401485,
401486,
},
["Aislamiento"] = {
401493,
1259438,
1259440,
},
["[DNT] Cannot use Sacrifice"] = {
401494,
},
["Rata"] = {
401497,
},
["Defensor persistente"] = {
401498,
},
["Bomba abrasadora"] = {
401500,
401527,
401528,
401531,
401598,
401603,
401621,
402165,
402171,
402172,
},
["Fisuras de la llama de las sombras"] = {
401510,
404431,
},
["Orbe cromático brillante"] = {
401513,
405620,
},
["Kill Credit: Primalist Portal [DNT]"] = {
401514,
},
["Resonancia cromática"] = {
401515,
},
["Resonancia rubí"] = {
401516,
},
["Resonancia bronce"] = {
401518,
},
["Resonancia azur"] = {
401519,
},
["Resonancia esmeralda"] = {
401521,
},
["Vial vacío"] = {
401523,
401526,
408267,
},
["Kill Credit if LQ07 Q05 Artifacts have been checked [DNT]"] = {
401529,
},
["Fire Shield [DNT]"] = {
401530,
},
["Replace Stand with Sleep"] = {
401535,
},
["Enterrado en la nieve"] = {
401540,
},
["Montón de nieve"] = {
401541,
},
["[DNT] Abandon Quest - Let the Healing Begin"] = {
401542,
},
["Restaurar presea hakkari"] = {
401544,
},
["Reliquias de un imperio caído"] = {
401546,
},
["[DNT] Return to Book"] = {
401548,
},
["Equipo de supervivencia"] = {
401557,
},
["Contador de muertes de criaturas"] = {
401569,
},
["Controller Kill Counter"] = {
401571,
},
["Luchando"] = {
401573,
},
["Aroma de fangoapestoso"] = {
401577,
},
["Espíritu vigilante"] = {
401584,
},
["Vitalidad dracónica"] = {
401614,
403267,
404576,
404577,
404637,
404638,
},
["Replace Me"] = {
401626,
},
["Investigar volumen"] = {
401637,
401782,
401783,
401784,
401786,
},
["Llaves del girocóptero"] = {
401654,
},
["Impulso de lanzamiento"] = {
401659,
},
["Trampas de tiempo"] = {
401665,
401666,
405920,
405923,
406180,
406479,
406481,
407666,
},
["Estasis temporal"] = {
401667,
402618,
417544,
},
["Aleteo ascendente"] = {
401671,
},
["Blandón de la Locura"] = {
401672,
401692,
},
["Tonel volado"] = {
401677,
1256058,
},
["Piedra esculpida por el viento"] = {
401678,
403071,
},
["Desintegrado"] = {
401718,
401801,
},
["Derrota ante la locura"] = {
401721,
},
["Glifo de la Guja elegida"] = {
401756,
408277,
},
["Guja elegida"] = {
401758,
},
["Glifo del Armamento pesado"] = {
401773,
408273,
},
["Demon Creator Despawn"] = {
401781,
},
["Ascenso flotante"] = {
401795,
1293119,
},
["Aterrizaje suave"] = {
401799,
465117,
465118,
467053,
1266289,
1297955,
},
["Sombra corruptora"] = {
401809,
401854,
406441,
406729,
407112,
},
["Oleada relumbrante"] = {
401810,
401811,
401819,
401822,
403047,
},
["Blindaje de acero acoplable"] = {
401887,
},
["Garras terroríficas"] = {
401898,
404743,
404744,
406597,
406601,
},
["Como un reloj"] = {
401909,
},
["Mascota"] = {
401935,
453809,
1223682,
},
["Compañero perdido"] = {
401938,
},
["Moco elástico"] = {
401979,
401983,
401985,
402295,
407165,
},
["Loción asquerosa"] = {
401989,
},
["Mejora de hechizo"] = {
402060,
},
["Investigación vengativa"] = {
402061,
},
["Succionar piedra de juramento"] = {
402070,
408768,
408782,
410245,
},
["Orden: Protección"] = {
402086,
402088,
402089,
402095,
},
["Área descubierta"] = {
402110,
},
["Fisura resonante"] = {
402115,
402116,
402117,
402127,
403272,
403288,
411369,
},
["Morrión gurubashi"] = {
402118,
},
["Tierra colapsada"] = {
402120,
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
["Experimento aceitoso"] = {
402153,
},
["Ornato gurubashi"] = {
402155,
},
["Calentadores ritualistas"] = {
402156,
},
["Torrente obsidiana"] = {
402170,
402188,
402225,
},
["Rayo de angustia"] = {
402187,
402191,
402207,
402219,
402253,
402260,
402299,
406303,
406550,
407150,
407218,
409256,
411925,
},
["[DNT] Cancel Cooking UI Aura"] = {
402199,
},
["Pepita de mena de oro"] = {
402202,
402218,
},
["Resonancia obsidiana"] = {
402221,
},
["Urna de conocimiento"] = {
402238,
402240,
402244,
},
["Cicatriz fundida"] = {
402420,
402421,
407517,
},
["Fragmento de aceroinfernal"] = {
402461,
404419,
404420,
404555,
404587,
404588,
404589,
404591,
407491,
407493,
},
["¡Defender!"] = {
402482,
},
["Nueva oleada"] = {
402504,
402530,
},
["Asumir la victoria"] = {
402509,
},
["[DNT] The Remains of Tyr - Ping Aggro"] = {
402535,
},
["Llevando correo caracol"] = {
402557,
},
["[DNT] - Exit Scenario on Delay"] = {
402559,
},
["An'shuul, el Errante cósmico"] = {
402574,
402583,
},
["Diadema energizada"] = {
402584,
402595,
},
["Ofrecer preseas hakkari azules"] = {
402586,
},
["[DNT] Cancel Snail Mail"] = {
402587,
},
["Ofrecer preseas hakkari amarillas"] = {
402588,
},
["Ofrecer preseas hakkari verdes"] = {
402590,
},
["Ofrecer preseas hakkari rojas"] = {
402591,
},
["(DNT) Play Scene"] = {
402593,
},
["Cordón de cabezas reducidas"] = {
402615,
},
["Vial de esencia esporífera"] = {
402636,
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
["Escupida de magma"] = {
402674,
},
["Acidez volcánica"] = {
402685,
},
["Las abrasadoras llamas del odio"] = {
402727,
402734,
},
["Golpes incineradores"] = {
402748,
},
["Derretirse"] = {
402759,
},
["Represalia brutal"] = {
402766,
402767,
},
["Destrozo de eones"] = {
402768,
402784,
402817,
403024,
403032,
403041,
403059,
403088,
413105,
413107,
413142,
413148,
418199,
438878,
},
["Entramado de parálisis"] = {
402769,
},
["Chillido horroroso"] = {
402772,
},
["Ataques explosivos"] = {
402787,
402797,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["Púa destrozadora"] = {
402800,
402805,
402807,
},
["Energía corrosiva"] = {
402812,
402815,
},
["Maretista ígnea"] = {
402813,
},
["Explosión volcánica"] = {
402831,
465097,
465225,
465229,
465234,
},
["Desbloquear tareas de enviado de la Expedición Dragontina"] = {
402873,
},
["Desbloquear tareas de enviado de los Colmillarr de Iskaara"] = {
402874,
},
["Desbloquear tareas de enviado de los Centauros Maruuk"] = {
402875,
},
["Desbloquear tareas de enviado del Acuerdo de Valdrakken"] = {
402876,
},
["Runa 02 activada"] = {
402878,
},
["Runa 01 activada"] = {
402879,
},
["Runa 04 activada"] = {
402880,
},
["Runa 03 activada"] = {
402882,
},
["Búsqueda del Vacío"] = {
402883,
},
["Atizar las llamas"] = {
402887,
402909,
402966,
},
["Agitación ardiente"] = {
402888,
402890,
402893,
402901,
402904,
402907,
402910,
402986,
406279,
},
["Centinela de piedra"] = {
402889,
},
["Pleamar ígnea"] = {
402894,
},
["Bajamar ígnea"] = {
402896,
},
["Furia ígnea"] = {
402897,
},
["Reflujo ígneo"] = {
402898,
},
["Marea alta ígnea"] = {
402903,
},
["Causa justa"] = {
402912,
402916,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 1 (JSS)"] = {
402923,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 2 (JSS)"] = {
402924,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 3 (JSS)"] = {
402925,
},
["Piedra infundida de tormenta"] = {
402928,
403087,
},
["Piedra de trueno resonante"] = {
402929,
403094,
},
["Piedra veteada con llamas"] = {
402930,
403225,
},
["Piedra de magma enfurecido"] = {
402931,
403232,
403253,
404741,
},
["Piedra humeante abrasadora"] = {
402932,
403257,
},
["[DNT] 10.1 UG - Ch01 - D1 - Sabellian Found (JSS)"] = {
402933,
},
["Piedra vil entrópica"] = {
402934,
},
["Piedra de tierra indomable"] = {
402935,
403336,
},
["Piedra de obsidiana brillante"] = {
402936,
404941,
},
["Piedra de hierro resplandeciente"] = {
402938,
403376,
405001,
},
["Piedra de agua torrentosa"] = {
402939,
403381,
},
["Piedra de hielo congelante"] = {
402940,
403391,
},
["Piedra de escarcha helada"] = {
402941,
403392,
403393,
405273,
},
["Piedra de vapor rebosante"] = {
402942,
403408,
405118,
},
["Piedra de maná reluciente"] = {
402943,
403503,
},
["Piedra de mojo arremolinado"] = {
402944,
403519,
403523,
},
["Piedra arcana zumbante"] = {
402947,
405206,
405209,
},
["Piedra musical armónica"] = {
402948,
405236,
},
["Piedra de espíritu salvaje"] = {
402949,
405235,
},
["Piedra de muerte nigromántica"] = {
402951,
405255,
405256,
},
["Piedra de plaga pestilente"] = {
402952,
405220,
405221,
405271,
},
["Piedra pastel difuminada"] = {
402955,
405257,
},
["Piedra deseosa de sangre"] = {
402957,
404911,
405272,
},
["Piedra profética del crepúsculo"] = {
402959,
},
["Q06b - Quest Push"] = {
402960,
},
["[DNT] Play Onyxia RTC"] = {
402962,
},
["Catalizador de tormenta"] = {
402963,
402965,
402967,
402970,
1291622,
1291677,
},
["Placas santificadas"] = {
402964,
},
["[DNT] Emberthal Guardian Despawn"] = {
402978,
},
["[DNT] 10.1 UG - Ch01 - D1 - Reach Wrathion (JSS)"] = {
402980,
},
["Self-Delete [DNT]"] = {
402982,
},
["[DNT] End Quest"] = {
402990,
402991,
},
["[DNT] Dismount Windrider"] = {
403001,
},
["Estofado zaqali"] = {
403006,
403007,
},
["Campeón bendito"] = {
403010,
},
["Foco de cristal"] = {
403011,
406518,
},
["Investigación olvidada"] = {
403013,
403014,
403015,
},
["Huevos endiabladamente endiablados"] = {
403018,
},
["Invocar a Pelimiel"] = {
403019,
403022,
403058,
407457,
},
["Test Rock Wall Phase"] = {
403023,
},
["Cruzada ardiente"] = {
403026,
405289,
},
["Escudo en erupción"] = {
403027,
403028,
},
["Cuerda de bucanero"] = {
403031,
403035,
403037,
468799,
},
["Indulto de cruzado"] = {
403042,
403044,
},
["Lanza infundida"] = {
403048,
403051,
403056,
},
["¡Brynnsahce está ayudando!"] = {
403050,
403053,
403060,
403062,
407263,
},
["[DNT] Listening to Conversation"] = {
403052,
},
["Rendirse ante la corrupción"] = {
403057,
407048,
409453,
},
["Detonación final"] = {
403061,
},
["Package Dropped - Kill Credit"] = {
403065,
},
["Forma de dragón de Ebisio"] = {
403068,
},
["Mecarrana dorada"] = {
403072,
},
["Nadando"] = {
403075,
},
["Martillo infundido"] = {
403079,
403080,
},
["[DNT] Summon Sprouting Trees"] = {
403083,
403085,
403086,
},
["[DNT] Clessington Encounter RP Kill Credit"] = {
403084,
},
["[DNT] 10.1 Ch 1 - Temp IGC"] = {
403089,
},
["[DNT] 10.1 - Ch 01 - IGC Ended"] = {
403091,
},
["Alto aéreo"] = {
403092,
403216,
403596,
},
["Recuperación aérea"] = {
403093,
},
["Charca de magma"] = {
403103,
403105,
409878,
},
["Despawn Clones [DNT]"] = {
403104,
423101,
},
["Residuo de eones"] = {
403106,
403255,
403486,
},
["Destrucción fundida"] = {
403113,
},
["[DND] Summon Vehicle"] = {
403114,
},
["[DND] Teleport to Caldera Instantly"] = {
403116,
},
["[DNT] 10.1 UG - Ch01 - A2 - Speak with the Aspects"] = {
403119,
},
["Invocar argali áurico esquivo"] = {
403121,
},
["Invocar pielámbar esquivo frenético"] = {
403122,
},
["Invocar argali esquivo"] = {
403123,
},
["[DNT] Test Sound Infinite Dragon Bolt"] = {
403124,
405018,
405019,
},
["Invocar argali anciano esquivo"] = {
403125,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["Estandarte de clan"] = {
403127,
},
["(DNT) Kill Credit - Dragon Nests Zone Inspected"] = {
403128,
},
["(DNT) Teleport to Dragon Nests"] = {
403129,
412077,
},
["[DND] Notify Player of Envoy Cooldown"] = {
403130,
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
["Formación astral"] = {
403484,
403490,
403493,
403496,
403497,
403510,
403527,
403623,
406974,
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
["Ola de sentencia"] = {
403169,
},
["Carga incontenible"] = {
403170,
403171,
},
["Embate profundo"] = {
403179,
},
["Water Phase Failure [DNT]"] = {
403180,
},
["Cubo de caracoles"] = {
403181,
},
["(DNT) Cancel Aura, End Client Scene"] = {
403182,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01"] = {
403183,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01 (2.00)"] = {
403184,
},
["[DNT] Create Clan Banner"] = {
403185,
},
["[DNT] Clear Clan and Set Frostwolf"] = {
403186,
},
["[DNT] Clear Clan and Set Warsong"] = {
403187,
},
["[DNT] Clear Clan and Set Blackrock"] = {
403188,
},
["[DNT] Clear Clan and Set Dragonmaw"] = {
403189,
},
["[DNT] Clear Clan and Set Bleeding Hollow"] = {
403190,
},
["[DNT] Clear Clan and Set Shattered Hand"] = {
403191,
},
["[DNT] Tar Pit"] = {
403198,
},
["Drones de expulsión"] = {
403201,
},
["Tajo de llamas"] = {
403203,
},
["Transform - Invisible [DNT] TO DEPRECATE"] = {
403204,
},
["Lava invasora"] = {
403206,
403229,
},
["Armonización dracónica"] = {
403208,
},
["Núcleo de erosión"] = {
403210,
},
["[DNT] Currency - DISABLED"] = {
403211,
},
["Moneda de bonificación"] = {
403220,
},
["[DNT] Remove Guest of Honor & Booterang & Fade Back"] = {
403226,
},
["[DNT] Transition to Feast Self"] = {
403227,
},
["Pisotear arañuelo deslizante"] = {
403230,
},
["Canalizar energía desconocida"] = {
403234,
403236,
403237,
403238,
},
["Abandon [DNT]"] = {
403242,
1232271,
1257083,
1284467,
1301773,
},
["Caja de herramientas automática volátil"] = {
403243,
},
["Aplicando antídoto"] = {
403254,
},
["Cristal chato"] = {
403260,
403261,
403262,
403263,
},
["Armonización negra"] = {
403264,
403295,
},
["Armonización de bronce"] = {
403265,
403296,
},
["Invocando elemental"] = {
403268,
},
["[DNT] Summoning Elementals"] = {
403269,
},
["[DNT] Cover Spell"] = {
403271,
404828,
452184,
465430,
468729,
1225856,
},
["Brynnsahce Hold [DNT]"] = {
403274,
},
["Oleada desatada"] = {
403275,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["[DNT] 10.1 - Ch 01 - C1 - A - Start Boss RP"] = {
403278,
},
["Transición de escenario - 1 - Teletransporte"] = {
403280,
},
["[DNT] Summon Stone"] = {
403281,
},
["Lleva una roca"] = {
403282,
409394,
},
["[DNT] Check Pet"] = {
403286,
403935,
411669,
411670,
411671,
411672,
411673,
411674,
411675,
411676,
411677,
411678,
411680,
411681,
411682,
},
["[DNT] Summon Fissure"] = {
403290,
},
["[DNT] Cancel Aura Nest Time"] = {
403291,
421870,
},
["[DNT] 10.1 UG - Ch01 - S1 - Battle RP Start"] = {
403293,
407137,
},
["Summon Monster [DNT]"] = {
403294,
424697,
424703,
1240255,
},
["Restaurar emblema de vástago"] = {
403297,
},
["Canje de vales"] = {
403298,
},
["Magma entrópico"] = {
403311,
},
["Restaurar emblema de llama de las sombras de draco"] = {
403313,
},
["Restaurar emblema de llama de las sombras de vermis"] = {
403315,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["Restaurar emblema de llama de las sombras de Aspecto"] = {
403318,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Fire Key"] = {
403320,
},
["Humo caótico"] = {
403321,
},
["Alas de extinción"] = {
403326,
403655,
},
["[DNT] 10.1 UG - Ch01 - C3 - C - Grand Fire Portal Destroyed"] = {
403330,
},
["S1 - Step Completed - Kill Credit"] = {
403331,
},
["[DNT] 10.1 UG - Ch01 - C4 - A - Earth Pylon Destroyed"] = {
403334,
},
["[DNT] 10.1 UG - Ch01 - C4 - B - Fire Pylon Destroyed"] = {
403335,
},
["[DNT] 10.1 - Ch 01 - C5 - A - Start Boss Fight RP"] = {
403337,
},
["Aberrus Entrance RP Conversation Scene 2"] = {
403340,
},
["[DNT] Inside Northshire Abbey (for barrier vis)"] = {
403341,
},
["Play RTC: Sarkareth [DNT]"] = {
403342,
},
["[DNT] Snail Speed!"] = {
403346,
},
["Garras del Vacío"] = {
403358,
403360,
403364,
403369,
408448,
411236,
411240,
411241,
411242,
456453,
},
["Llamado al caos de Neltharion"] = {
403366,
},
["Llamado al dominio de Neltharion"] = {
403368,
},
["Dragon transform swirly, blue [DNT]"] = {
403370,
},
["[DNT] Update Phases and Despawn Clones"] = {
403375,
},
["Llamado al dominio"] = {
403380,
408485,
},
["Llamado al sufrimiento de Neltharion"] = {
403385,
},
["Llamado al sufrimiento"] = {
403386,
408469,
},
["Vendas, vendas, vendas"] = {
403390,
},
["[DNT] Get Flower"] = {
403394,
},
["Golpe de Ariok"] = {
403395,
},
["Colección de pergaminos"] = {
403400,
403407,
},
["¡Ácido!"] = {
403401,
403411,
411804,
},
["¡Alcalino!"] = {
403402,
403410,
411805,
},
["Teletransporte diseminado"] = {
403406,
},
["Aberrus Entrance RP Conversation Scene 3"] = {
403409,
},
["Poder superimpresionante"] = {
403414,
},
["[DNT] All Terrain Snail Area Trigger"] = {
403420,
},
["Conducto viviente"] = {
403432,
405447,
},
["Pirate Time [DNT]"] = {
403438,
},
["[DNT]Elimination Protocol"] = {
403440,
},
["Barrera de enfoque"] = {
403441,
},
["[DNT] Ping Snail"] = {
403444,
},
["[DNT] Quest Push - D1"] = {
403447,
},
["Comer pollo"] = {
403448,
},
["Fango experimental"] = {
403449,
403682,
},
["Chisme"] = {
403451,
},
["Erupción catastrófica"] = {
403453,
408358,
408359,
411841,
},
["[DNT] Heritage Ceremony"] = {
403454,
403648,
},
["Liberarse de los cristales"] = {
403455,
403457,
403458,
404194,
411793,
412522,
},
["Vacío absorbente"] = {
403459,
403499,
403559,
409403,
},
["Bendición templeluz"] = {
403460,
403479,
406468,
407467,
},
["[DNT] Snail Up"] = {
403461,
},
["[DNT] Ping Emberthal 1"] = {
403463,
},
["Pulverización primordial"] = {
403464,
},
["[DNT] Ping Emberthal 2"] = {
403465,
},
["[DNT] Ping Emberthal 3"] = {
403466,
},
["[DNT] Ping Emberthal 4"] = {
403468,
},
["Introspección de Nasz'uro"] = {
403477,
403500,
403508,
405061,
405065,
411298,
},
["Olfateo maestro de Pelimiel"] = {
403482,
403485,
},
["Elementium inestable"] = {
403483,
},
["Voluntad inquebrantable de Hraxian"] = {
403491,
},
["Aura: Use Grinding Wheel [DNT]"] = {
403494,
},
["Sentencia de justicia"] = {
403495,
408383,
},
["Ascensión cósmica"] = {
403505,
403507,
403741,
403766,
403769,
403771,
403800,
403807,
403820,
403822,
403825,
461904,
461910,
},
["Fervor de zelote"] = {
403509,
403512,
},
["Eternidad devastadora"] = {
403513,
403618,
403625,
403626,
404205,
405591,
406538,
},
["Invisibilidad de tirolina"] = {
403514,
},
["Erupción astral"] = {
403515,
},
["Abrazo de la nada"] = {
403517,
403520,
403522,
403524,
403525,
403526,
405340,
},
["Liquidar"] = {
403535,
403810,
1284932,
1284934,
1286276,
},
["Embate abrasador"] = {
403536,
405819,
405821,
405822,
405854,
405902,
406162,
406164,
406186,
406273,
407642,
408684,
408691,
411377,
467223,
1213692,
1213696,
},
["Tarjeta perforada centelleante"] = {
403541,
},
["Siphon [DNT]"] = {
403544,
406458,
},
["Dragonira, el Reposo de Tarecgosa"] = {
403552,
},
["Reposo azur"] = {
403553,
},
["Comenzar ritual"] = {
403555,
405072,
405146,
405198,
405199,
406429,
408144,
408157,
408379,
408962,
412311,
427572,
},
["Maintain Summon: Emberthal [DNT]"] = {
403557,
407448,
},
["Aura: Emberthal in Trigger [DNT]"] = {
403558,
},
["Elementales de fulgor"] = {
403565,
},
["Liberación pírica"] = {
403566,
},
["Trampas de estasis"] = {
403567,
403568,
403569,
},
["Muros de fuego infernal"] = {
403571,
403574,
403989,
},
["Amarre completo"] = {
403576,
403577,
403580,
},
["[DNT] Return to Aberrus"] = {
403582,
},
["Spawn Tracking Test - Despawn Summons (ICR)"] = {
403590,
},
["Flema ardiente"] = {
403593,
},
["Traje de nobleza"] = {
403599,
},
["Disfraz de corsario"] = {
403606,
},
["Disfraz de aventurero"] = {
403609,
},
["Tomar glifos"] = {
403610,
},
["Preparar caldero de vial dracónico"] = {
403613,
406000,
406001,
},
["Disfraz de manitas"] = {
403614,
},
["Invocar Azshara a cuerda"] = {
403615,
403635,
},
["Ventana de construcción: Caldero de vial dracónico"] = {
403616,
},
["Magia de las sombras de tomaalmas"] = {
403620,
403624,
},
["Disfraz de vanguardia"] = {
403621,
},
["Disfraz de superviviente"] = {
403622,
},
["Disfraz de parca"] = {
403627,
},
["Aliento de eones"] = {
403631,
403755,
403758,
409632,
409990,
442204,
},
["Disfraz de llevaplaga"] = {
403633,
},
["Magia espiritual de tomaalmas"] = {
403637,
},
["Magia de ferocidad de tomaalmas"] = {
403638,
},
["[DNT] Kalecgos Casting"] = {
403639,
},
["Create Phial of Tepid Versatility Q1 (DNT)"] = {
403640,
},
["Create Phial of the Eye in the Storm Q1 (DNT)"] = {
403641,
},
["Create Phial of Still Air Q1 (DNT)"] = {
403642,
},
["Create Phial of Icy Preservation Q1 (DNT)"] = {
403643,
},
["Create Iced Phial of Corrupting Rage Q1 (DNT)"] = {
403645,
},
["Wounded Tauren [DNT]"] = {
403646,
},
["[DNT] Scenario Transition - Temp RTC"] = {
403647,
},
["Scenario Transition - 3 - Credit"] = {
403649,
},
["Create Phial of Charged Isolation Q1 (DNT)"] = {
403651,
},
["[DNT] Ceremony Flag Tracking Quest"] = {
403652,
},
["Idioma: Pielnevada"] = {
403660,
404600,
},
["Conocimiento: Pielnevada"] = {
403661,
},
["[DNT] Cancel Heritage Ceremony"] = {
403663,
},
["Hojas de luz"] = {
403664,
},
["Derrota"] = {
403669,
407893,
414651,
1245929,
},
["Pisotón abrumador"] = {
403671,
405105,
410199,
},
["Create Phial of Static Empowerment Q1 (DNT)"] = {
403672,
},
["Create Phial of Glacial Fury Q1 (DNT)"] = {
403673,
},
["Mezclamateria"] = {
403676,
403691,
404076,
},
["Sombra torrencial"] = {
403684,
403690,
403723,
403737,
},
["Celeridad de la Luz"] = {
403698,
},
["Player Choice: Envoy Quests [DNT]"] = {
403700,
},
["Choose Dragonscale Expedition [DND]"] = {
403701,
},
["Choose Iskaara Tuskarr [DND]"] = {
403702,
},
["Choose Maruuk Centaur [DND]"] = {
403703,
},
["Choose Valdrakken Accord [DND]"] = {
403704,
},
["Sarkareth"] = {
403707,
408480,
410521,
410522,
410527,
412548,
412558,
},
["[DNT] Start Public or Private Conversation 1"] = {
403708,
},
["Tromba arrasadora"] = {
403709,
403710,
403722,
405022,
405422,
405425,
405482,
405483,
405485,
405486,
405497,
411997,
},
["La reina escarlata"] = {
403711,
403712,
},
["[DNT] My Conversation 1 was public!"] = {
403715,
},
["[DNT] CANCEL:  My Conversation 1 was public!"] = {
403716,
},
["Apoyo de Sabellian"] = {
403717,
403719,
403720,
},
["[DNT] Start Public or Private Conversation 2"] = {
403721,
},
["Protección del Vuelo de Ébano"] = {
403726,
},
["Cosechar izquierdo"] = {
403731,
405228,
},
["La señora de los sueños"] = {
403732,
403733,
},
["Fuerza de Wrathion"] = {
403735,
403736,
403738,
},
["Rugido ígneo"] = {
403740,
403747,
404975,
409853,
409854,
413546,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Destroyed"] = {
403742,
},
["KCtP: Brave 1 Saved [DNT]"] = {
403744,
},
["Cuchilla de justicia mejorada"] = {
403745,
},
["Meteoro ardiente"] = {
403748,
404732,
407253,
},
["Destruir pilar de tierra"] = {
403750,
403764,
},
["Destruir juguete"] = {
403751,
},
["Llevando corazón de tierra"] = {
403754,
},
["Destruir misil de juguete"] = {
403757,
},
["Destruir pilar de fuego"] = {
403759,
403763,
},
["KCtP: Brave 2 Saved [DNT]"] = {
403761,
},
["Llevando corazón de fuego"] = {
403762,
},
["Void Blossom - Test FX Max A"] = {
403768,
},
["El Atemporal"] = {
403770,
403773,
},
["Machaque umbrío"] = {
403772,
403774,
},
["Emanaciones ácidas"] = {
403776,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Emanaciones alcalinas"] = {
403780,
},
["Pluma encendida"] = {
403786,
},
["Barrido sañoso"] = {
403790,
},
["Cosechar derecho"] = {
403794,
405230,
},
["Step 1D - Ending Conversation"] = {
403797,
},
["Step 2C - Ending Conversation - Boss"] = {
403798,
},
["KCtP: Brave 3 Saved [DNT]"] = {
403799,
},
["Step 3A - Fire Key Conversation"] = {
403802,
},
["Step 3C - Fire Portalkeeper Slain Conversation"] = {
403803,
},
["[DNT] Mining Boss Spawn Spell"] = {
403804,
},
["[PH] Conflagration"] = {
403806,
405952,
405954,
},
["Step 3B - Earth Key Acquired Conversation"] = {
403809,
},
["¡A investigar!"] = {
403811,
},
["Step 4 - First Pylon Destroyed Conversation"] = {
403812,
},
["¡Listo por hoy!"] = {
403813,
},
["Step 4C - Barrier Down Conversation"] = {
403817,
},
["Cuchilla de venganza"] = {
403826,
},
["Pisotón sombrío enloquecedor"] = {
403827,
},
["Step 5A - Boss Arena Entered Conversation"] = {
403829,
},
["[DNT] 10.1 UG - Ch01 - C4 - C1 - Pylons Destroyed"] = {
403849,
},
["[DNT] Fishing Boss Spawn Spell"] = {
403854,
},
["Alquitrán llameante"] = {
403855,
403856,
403857,
},
["Kill Credit: Ch05 Q05 End [DNT]"] = {
403865,
},
["[DNT] Call Climbers at all Locations"] = {
403882,
},
["Taivan al rescate"] = {
403886,
403887,
403888,
},
["[DNT] Lap Marker Kill Credit"] = {
403889,
},
["Difusión tóxica"] = {
403890,
403893,
},
["¡Más problemas!"] = {
403891,
403897,
403902,
404153,
},
["[DNT] Track Markers"] = {
403896,
},
["Hendidura de realidad"] = {
403903,
403908,
403964,
407936,
},
["Napalm garranegra"] = {
403906,
403907,
},
["(DNT) Play RTC"] = {
403909,
442339,
},
["Tiempo en descomposición"] = {
403910,
405672,
},
["[DNT] Enchanting Boss Spawn Spell"] = {
403911,
},
["Tiempo acelerado"] = {
403912,
405671,
415089,
},
["Absorción de recuerdos temporales"] = {
403913,
},
["Filón de oro de minería"] = {
403914,
404003,
},
["[DNT] Arcane Missile Spawn"] = {
403915,
},
["Cosmetic - Fire + Smoke Trail"] = {
403916,
468393,
},
["Skip Scene (DNT)"] = {
403917,
},
["Impartir recuerdo"] = {
403923,
},
["Titan Vault Personal Phase 1"] = {
403928,
},
["Ciclón abrasador"] = {
403940,
403947,
403948,
404317,
},
["Concentración galvánica"] = {
403941,
403943,
403950,
403959,
403974,
404004,
},
["Concentración profunda"] = {
403949,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["Martillo y yunque"] = {
403955,
433717,
433718,
433722,
1271674,
},
["Powering Shield [DNT]"] = {
403957,
},
["Excavador de oro"] = {
403958,
},
["Sosteniendo runa de tierra"] = {
403961,
403969,
403972,
403980,
},
["Vial alquímico"] = {
403965,
403990,
404020,
},
["Despertador mareaférrea"] = {
403966,
403967,
},
["Ira del inquisidor"] = {
403975,
403976,
},
["Fragmento mental"] = {
403979,
403983,
403984,
403987,
403997,
},
["Galvanic Focus [DNT]"] = {
403981,
403985,
404024,
},
["[DNT] Summon Wrathion (Inside Aberrus)"] = {
403982,
},
["[DNT] Summon Sabellian (Inside Aberrus)"] = {
403986,
},
["[DNT] Wrathion"] = {
403991,
},
["[DNT] Sabellian"] = {
403994,
},
["Shield [DNT]"] = {
403995,
},
["Comida de fogata"] = {
403996,
},
["Step 1C - Portal Destroy Clue Conversation"] = {
403998,
},
["Rotura de tanque"] = {
403999,
404006,
404025,
404031,
404032,
409184,
413030,
413088,
413255,
413256,
},
["[DNT] Tailoring Boss Spawn Spell"] = {
404001,
},
["Step 1C - Portal Destroy Clue Conversation Cancel"] = {
404005,
},
["Perdido en el espacio"] = {
404008,
},
["[DNT] Summon Scared Whelp"] = {
404009,
},
["(DNT) Start Conversation (Ignax)"] = {
404011,
1223257,
},
["Bocadillo de cría rubí"] = {
404012,
},
["Check Artifacts [DNT]"] = {
404013,
},
["Invocar aberraciones"] = {
404016,
},
["Bakar de pelaje negro"] = {
404018,
},
["Dominio de mareas"] = {
404019,
404072,
},
["Sosteniendo runa de fuego"] = {
404026,
404028,
404029,
404030,
},
["Yellow Beam [DNT]"] = {
404034,
},
["Aniquilación umbría"] = {
404038,
404045,
404068,
405433,
405434,
405436,
},
["Green Beam [DNT]"] = {
404041,
},
["Start Niffen Cave Dive Tutorial [DNT]"] = {
404044,
},
["Martillos benditos"] = {
404047,
404139,
404140,
410640,
},
["Matar al guardián del portal Cindra"] = {
404049,
},
["[DNT] Spear Throw Random Location"] = {
404050,
},
["Sosteniendo llave de fuego"] = {
404052,
404053,
404054,
},
["(DNT) Bomb Countdown"] = {
404058,
},
["Sosteniendo fragmento del guardián del portal de fuego"] = {
404061,
404339,
},
["Sosteniendo llave de tierra"] = {
404064,
404065,
404066,
},
["Matar a la guardiana del portal Bouldani"] = {
404067,
},
["(DNT) Kill Credit - Djaradin Ballista Destroyed"] = {
404069,
},
["[DNT] Skinning Boss Spawn Spell"] = {
404071,
},
["[DNT] Drakonid Vat Spawn Slimes Ping"] = {
404073,
},
["Bendición de la tormenta y la llama"] = {
404074,
},
["Tanque fisurado"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
},
["Bendición de la escarcha y la tierra"] = {
404078,
},
["Engendrar experimentos fallidos"] = {
404084,
404085,
},
["[DNT] End Scenario Transition - Kill Credit"] = {
404086,
},
["[DNT] Scenario Transition - Teleport"] = {
404087,
411845,
412587,
418541,
418542,
},
["Q05 - End Scenario RTC"] = {
404088,
407538,
412426,
},
["Medallón de piraña milmordiscos"] = {
404089,
404113,
},
["Trozos de añoñador"] = {
404090,
404114,
},
["Aceite de hígado de skrog"] = {
404091,
404115,
},
["Polvo de pescado \"multiuso\" de Norukk"] = {
404092,
404116,
},
["Pasta de caballa fermentada"] = {
404093,
404117,
},
["Tinta de calamismal"] = {
404094,
404118,
},
["Cecina de cangrejo de isla"] = {
404095,
404119,
},
["Ojo de lubina"] = {
404096,
404120,
},
["Brúfalo de siete especias"] = {
404097,
404121,
},
["Argali a la dracollama"] = {
404098,
404122,
},
["Costillas de mamut con triple calcinado"] = {
404099,
404123,
},
["Pato al volcán"] = {
404100,
404124,
},
["Bayas verdes"] = {
404101,
404125,
},
["Fruta dragón fresca"] = {
404102,
404126,
},
["Arbustina jugosa"] = {
404103,
404127,
},
["Congelia sagital seca"] = {
404104,
404128,
},
["Papa de Ohn'ahra exquisita"] = {
404105,
404129,
},
["Masa de pastelería hojaldrada"] = {
404106,
404130,
},
["Polvo de cacao thaldrasziano oscuro"] = {
404107,
404131,
},
["Mezcla cuatro quesos"] = {
404108,
404132,
},
["Raciones: sorpresa de escórpido"] = {
404109,
404133,
},
["Raciones: sopa de almejas de Minahonda"] = {
404110,
404134,
},
["Raciones: estofado de los Páramos de Poniente"] = {
404111,
404135,
},
["Raciones: ají aliento de dragón"] = {
404112,
404136,
},
["Cronodesvanecido"] = {
404141,
405478,
405696,
},
["Cronodesvanecer"] = {
404142,
404193,
405448,
},
["Lanza quitada"] = {
404145,
},
["[DNT] Rescue Aura Stack - Remove Single"] = {
404146,
},
["[DNT] Rescue Aura Stack"] = {
404147,
404150,
404151,
404174,
404175,
},
["[DNT] Rescue Obstacle Removed - Triple"] = {
404148,
},
["[DNT] Rescue Aura Stack - Rescued"] = {
404149,
},
["[DNT] Rescue Aura Stack - Remove Double"] = {
404155,
},
["[DNT] Rescue Aura Stack - Remove Triple"] = {
404156,
},
["Potenciar artefacto"] = {
404158,
404254,
},
["Void Missile (DNT)"] = {
404160,
},
["Step 2 complete (DNT)"] = {
404162,
},
["[DNT] Remove Object"] = {
404165,
},
["Carreta eliminada"] = {
404166,
405094,
},
["[DNT] Rescue Obstacle Removed - Double"] = {
404168,
},
["Desaparición del Vacío"] = {
404169,
1234079,
},
["[DNT] Rescue Obstacle Removed - Single"] = {
404170,
},
["Wagon Removed - No Stack Removal"] = {
404177,
},
["Invocación estática"] = {
404178,
404186,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["10.1 - Ch01 - B1 - Abandon Spell, Resets"] = {
404180,
},
["Black Dragon Missile (DNT)"] = {
404181,
},
["[DNT] 10.1 UG - Ch01 - B1 - Rescued Centaur"] = {
404182,
},
["Al ras del suelo"] = {
404183,
404184,
405280,
},
["Earth Beam [DNT]"] = {
404185,
409699,
},
["Lava Beam [DNT]"] = {
404187,
409701,
},
["Aullido piel de piedra"] = {
404189,
},
["Desafiar al hado"] = {
404195,
404196,
404197,
404240,
404381,
},
["[DNT] Inscription Boss Spawn Spell"] = {
404198,
},
["¡B-b-bombas! ¡¿En mi mochila?!"] = {
404201,
},
["[DNT] Herbalism Boss Spawn Spell"] = {
404202,
},
["Agarre arcano"] = {
404204,
},
["Estocada iónica"] = {
404209,
},
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["Tempestad de hechicería"] = {
404216,
404266,
404619,
1241108,
1241113,
},
["Fractura del Vacío"] = {
404218,
404246,
410642,
410648,
410650,
410698,
410700,
410701,
410703,
410704,
1296447,
1296455,
1296456,
},
["Soplo arcano"] = {
404220,
1241107,
},
["Sentencia imponente"] = {
404222,
},
["Grabación de Neltharion"] = {
404225,
404228,
404230,
},
["Pose (DNT)"] = {
404227,
},
["Cancel Pose (DNT)"] = {
404229,
},
["Hojas ensombrecidas"] = {
404233,
},
["Elemental Start-up [DNT]"] = {
404234,
},
["[DNT] Crash Site"] = {
404236,
},
["Step 4 complete (DNT)"] = {
404242,
},
["Bendición de la tierra"] = {
404243,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Teleport"] = {
404244,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Temp RTC"] = {
404245,
},
["Powering Shield 2 [DNT]"] = {
404247,
},
["[DNT] Engineering Boss Cosmetic Aura"] = {
404250,
},
["Arrastre profundo"] = {
404256,
404257,
404258,
},
["Nidada abrasadora"] = {
404259,
404267,
404279,
404282,
404284,
404298,
},
["Caída de paquete"] = {
404261,
404262,
404263,
404264,
407259,
407260,
407261,
407262,
409024,
},
["[DNT] Engineering Boss Spawn Spell"] = {
404268,
},
["Cosmetic - Stun (no Head Swirl) Self"] = {
404281,
},
["Squishable [DNT]"] = {
404285,
404287,
},
["[DNT] Kill Credit - Tell Ebyssian What Happened"] = {
404286,
},
["Coerción infinita"] = {
404288,
407496,
},
["Wearing Goggles [DNT]"] = {
404289,
},
["E1 - Tell Ebyssian What Really Happened - Kill Credit"] = {
404290,
},
["[DNT] Alchemy Boss Spawn Spell"] = {
404291,
},
["Susurros ahogados"] = {
404293,
404294,
404297,
404305,
404393,
404394,
404395,
},
["Buscar adentro"] = {
404295,
},
["Técnica de mano infinita"] = {
404296,
410239,
},
["Baba disolvente"] = {
404299,
404664,
},
["Troceable"] = {
404302,
404304,
},
["Árbitro divino"] = {
404306,
406975,
406983,
1306161,
1306162,
1306923,
1310461,
},
["[DNT] Cooking Boss Spawn Spell"] = {
404309,
},
["Quitando carne"] = {
404314,
},
["Esencia temporal"] = {
404315,
406523,
406528,
},
["[DNT] Jewelcrafting Boss Spawn Spell"] = {
404321,
},
["[DNT] Wall Crash"] = {
404323,
},
["Despawn Summons [DNT]"] = {
404324,
},
["S1 - Battle RP Starts, Companions Conversation"] = {
404325,
},
["Arrojar runa de tierra"] = {
404326,
},
["Arrojar runa de fuego"] = {
404327,
},
["Sosteniendo trozo de tierra"] = {
404328,
404329,
404330,
},
["Step 1D - Ending Conversation - Boss"] = {
404331,
},
["Step 2A - Pylon Clue Conversation"] = {
404332,
},
["Sosteniendo trozo de fuego"] = {
404333,
404334,
404335,
},
["(DNT) Explosion and Knockback"] = {
404336,
},
["(DNT) Explosion Trigger 01"] = {
404340,
},
["Sosteniendo fragmento del guardián del portal de tierra"] = {
404341,
404342,
},
["Abandon RP Conversation [DNT]"] = {
404343,
405758,
},
["(DNT) Explosion 02, Kill Credit"] = {
404355,
},
["(DNT) Explosion Trigger 02"] = {
404356,
},
["Rezo salvador"] = {
404357,
},
["Recoger la gema"] = {
404359,
404699,
406939,
},
["Acercarse de a poco"] = {
404360,
},
["Muy lejos"] = {
404361,
},
["Recoger gema"] = {
404362,
404397,
404700,
406938,
},
["Reloj de arena vacío"] = {
404369,
},
["Slime Spell U.I."] = {
404370,
404698,
},
["(DNT) Explosion 03, Kill Credit"] = {
404374,
},
["(DNT) Explosion 04, Kill Credit"] = {
404375,
},
["(DNT) Explosion 05, Kill Credit"] = {
404376,
},
["(DNT) Explosion Trigger 03"] = {
404378,
},
["(DNT) Explosion Trigger 04"] = {
404379,
},
["(DNT) Explosion Trigger 05"] = {
404380,
},
["Ayuda zaqali"] = {
404382,
408567,
410207,
411767,
412818,
412820,
},
["Florecimiento desolador"] = {
404384,
404403,
404405,
404417,
404422,
404425,
411030,
},
["(DNT) Cancel Aura - B-b-bombs! In My Backpack?!"] = {
404386,
},
["Costumer"] = {
404387,
},
["Eclosión llameante"] = {
404388,
},
["Arpón de cazador"] = {
404389,
},
["Free Kidnapped Niffen [DNT]"] = {
404391,
},
["Sangre de aparición"] = {
404407,
404424,
404783,
404784,
404789,
404793,
407488,
408132,
408133,
},
["S1 - Start/Player Load In Conversation"] = {
404410,
},
["Investigate Rubble [DNT]"] = {
404413,
},
["Hechizos aleatorios"] = {
404421,
},
["[DNT] 10FX Earth Energy Sphere"] = {
404432,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Down - Bouldani Ping"] = {
404434,
},
["Luz de justicia"] = {
404436,
},
["[DNT] Teleport to Lower Platform"] = {
404438,
},
["Salida de baba"] = {
404441,
404447,
},
["[DNT] 10.1 UG - Ch01 - C2 - B - Grand Fire Portal Down - Cimbra Ping"] = {
404444,
},
["Ola de calor abrasadora"] = {
404445,
404448,
},
["Restauración de columna"] = {
404446,
},
["Disfraz aromático"] = {
404450,
404495,
},
["[DNT] Starter Pirate Gear"] = {
404455,
},
["Shrink into Vial [DNT]"] = {
404457,
404484,
},
["Arma básica"] = {
404459,
},
["Cojín de preguntas"] = {
404460,
404462,
},
["S1 - Discuss The Plan Conversation"] = {
404463,
},
["Estilo de vuelo: Cielonáutica"] = {
404464,
},
["Buscar dentro"] = {
404466,
404649,
404662,
},
["Rugido provocador"] = {
404467,
423120,
},
["Estilo de vuelo: Estable"] = {
404468,
},
["Borrasca espiralada"] = {
404470,
404473,
404477,
404479,
404481,
404483,
404487,
404488,
404490,
404491,
404492,
404493,
404494,
},
["Cambiar estilo de vuelo"] = {
404471,
436854,
459987,
459988,
460002,
460003,
},
["Investigación de campo hostil"] = {
404475,
},
["Spawn Ghosts [DNT]"] = {
404476,
404625,
},
["Step 1C - Grand Earth Portal Destroy Clue Conversation Cancel"] = {
404478,
},
["Ataque de tierra"] = {
404482,
},
["[DNT] Cancel Summon Water Elemental Aura"] = {
404485,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Drop Crystal [DNT]"] = {
404497,
},
["Runibloque zafiro"] = {
404498,
},
["Drop Crystal Aura [DNT]"] = {
404500,
},
["Recuerdo vacuo"] = {
404505,
404689,
},
["Resplandor nulo"] = {
404507,
404691,
},
["Lluvia de cristales"] = {
404509,
},
["Eliminando imagen"] = {
404510,
411047,
},
["Anular olor olfatopo"] = {
404511,
},
["Furia del Alto señor"] = {
404512,
},
["Eclipse agostador"] = {
404513,
404515,
404516,
404517,
},
["Piedras primordiales"] = {
404518,
404861,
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
["Drop Rock  - Knockback  [DNT]"] = {
404524,
},
["Drop Rock [DNT]"] = {
404525,
},
["[DNT] Ground Shake"] = {
404527,
},
["Destello de las sombras"] = {
404528,
},
["[DNT] Carry basket"] = {
404531,
},
["[DNT] Tyr Silver Hand"] = {
404532,
},
["Trampa eruptiva"] = {
404534,
404536,
404537,
404765,
404771,
},
["[DNT] Throw Crystal"] = {
404535,
},
["[DNT] Ping Rebel"] = {
404538,
},
["Aguas resonantes"] = {
404539,
},
["Cruce de golpes"] = {
404542,
406833,
406834,
408385,
1226662,
1307499,
},
["Fragmentos de tiempo"] = {
404544,
404650,
405431,
},
["Sobrecarga elemental"] = {
404546,
},
["[DNT] Overcharged Squirrel Explosion"] = {
404549,
},
["Fragmentos de aceroinfernal"] = {
404553,
404593,
404595,
},
["Tracking Quest to Send Mailer [DNT]"] = {
404556,
},
["Runibloque musical"] = {
404559,
407945,
},
["Hundebarcos"] = {
404562,
},
["Recipe Rat Escape Attempt (DNT)"] = {
404569,
404571,
404599,
407367,
407368,
407370,
},
["Cecina cuestionable"] = {
404578,
},
["Create Jerky [DNT]"] = {
404580,
},
["Detonación de barrera"] = {
404585,
404687,
410876,
},
["Pisotón tormentoso"] = {
404586,
404601,
404624,
},
["[DNT] Snowball Animation Controller Aura"] = {
404590,
},
["Combinar fragmentos de receta"] = {
404592,
407373,
},
["[DNT] Snowball Animation - Freeze"] = {
404596,
},
["[DNT] Snowball Animation - Rotate"] = {
404597,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT]"] = {
404598,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT]"] = {
404602,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT]"] = {
404608,
},
["[DNT] Specimen Tank Breakout Spawns"] = {
404609,
},
["Equipo de rata gourmet"] = {
404614,
},
["Piedra impenetrable"] = {
404615,
404631,
},
["Vitalidad debilitada"] = {
404616,
},
["[DNT] Snowball - Critter Ride Vehicle"] = {
404618,
},
["Spawn Guard [DNT]"] = {
404623,
},
["Ciclón cortante"] = {
404626,
404627,
404629,
404630,
},
["Elemental de viento"] = {
404628,
},
["Energización de llama de las sombras"] = {
404632,
406719,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["[DNT] Wrathion Jump"] = {
404635,
},
["Vendaval explosivo"] = {
404639,
},
["Despojar lámina, exterior"] = {
404641,
},
["Succionar poder elemental"] = {
404642,
404696,
},
["Poderío de Gholna"] = {
404645,
},
["Puñetazo sónico"] = {
404648,
404659,
404665,
404678,
},
["Todo a babor"] = {
404653,
404654,
404675,
},
["[DNT] Cancel Pull Aura"] = {
404656,
},
["[DNT] Sabellian Jump"] = {
404668,
},
["Desenrollar lámina de plata"] = {
404670,
},
["Bomba de humo de Effervesta"] = {
404671,
},
["Agarrar golondrina"] = {
404674,
},
["Poderío de Vakan"] = {
404676,
},
["Pasarela"] = {
404677,
404679,
404685,
},
["Combinar baba"] = {
404680,
},
["[DNT] Ride Serpent Drake"] = {
404682,
},
["Quest Hand in [DNT]"] = {
404684,
},
["[DNT] Cheat to Phase 2"] = {
404686,
},
["[DNT] Kid hold sled"] = {
404693,
},
["(DNT) Start Conversation (To Dragon Nests)"] = {
404701,
},
["Rescisión"] = {
404705,
404711,
},
["Llamar a mascota tocada por el Vacío"] = {
404706,
},
["[DNT] Void Cosmetics"] = {
404714,
},
["Ebyssian Cleanup - Wrathion [DNT]"] = {
404716,
},
["Llamar a mascota tocada por la ira"] = {
404717,
},
["[DNT] Rage Cosmetics"] = {
404718,
},
["[DNT] Squirrel Missile"] = {
404719,
},
["Ebyssian Cleanup - Sabellian [DNT]"] = {
404720,
},
["Llama invocada"] = {
404723,
},
["Knockback + 1 sec stun Self  [DNT]"] = {
404725,
},
["Golpes azures"] = {
404726,
},
["Dracthyr Bully Name Override [DNT]"] = {
404729,
},
["[DND] Forbidden Racing: Reach North Complete Credit"] = {
404730,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["Corriente súbita"] = {
404737,
405215,
406025,
407255,
407256,
},
["Tromba salobre"] = {
404738,
404739,
},
["Pulverización de Cataclysm"] = {
404740,
},
["¡AUCH!"] = {
404742,
},
["Aura de Fyrakk"] = {
404749,
},
["Instrumento de reprensión"] = {
404752,
},
["Grito explosivo"] = {
404754,
},
["Salva de llama viva"] = {
404756,
},
["Shimmermaw Trigger [DNT]"] = {
404761,
},
["Destroy [DNT]"] = {
404763,
413132,
1213650,
1235837,
1235838,
1235839,
},
["Motivación codiciosa"] = {
404764,
404802,
404804,
412656,
412657,
412658,
412660,
1242381,
1242382,
1242383,
1242384,
1242386,
},
["Fuegos de Wrathion"] = {
404766,
404767,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["Golpe vacuo"] = {
404769,
},
["Curso intensivo"] = {
404770,
404772,
404773,
404774,
404777,
404781,
404795,
},
["[DNT] Summon Flying Squirrel"] = {
404775,
},
["Arremetida de verdugo"] = {
404778,
404782,
404785,
405428,
},
["Protocolo de reconstrucción"] = {
404779,
404799,
},
["Aplastamiento de tierra"] = {
404780,
404938,
404962,
},
["Fyrakk se aproxima"] = {
404790,
421621,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["Salva de energía"] = {
404807,
},
["[DNT] Invis Tyr"] = {
404810,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["Rayo sanador"] = {
404813,
},
["Saloma terrorífica"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["Fluir del agua"] = {
404818,
404824,
404826,
404914,
404915,
},
["[DNT] Ping Sabellian - Drained Djaradin Found Conversation"] = {
404822,
},
["[DNT]Trigger Queen to Walk"] = {
404823,
},
["Congelación estancada"] = {
404831,
},
["[DNT] Root Self Cancel (Sabellian)"] = {
404832,
},
["Aniquilación incandescente"] = {
404833,
},
["Poción brillante apestosa"] = {
404840,
405832,
},
["Gather Evidence [DNT]"] = {
404842,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["Resistencia al viento"] = {
404853,
},
["Aumento de aura de velocidad por daño"] = {
404856,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["Cuidador de esporas"] = {
404859,
405727,
405728,
405729,
405734,
},
["Belligerent Dracthyr Ping [DNT]"] = {
404860,
},
["Botarang de botormenta"] = {
404862,
404888,
404893,
404895,
},
["[DNT] Updraft Trigger"] = {
404887,
},
["Llama turbulenta"] = {
404896,
404897,
404910,
},
["Espejo del destino"] = {
404908,
412774,
413786,
},
["[DNT] Paint Pool"] = {
404918,
},
["Andanada de géiseres"] = {
404919,
404924,
404928,
404934,
},
["Deber del capitán"] = {
404922,
},
["Captain's Duty [DNT]"] = {
404926,
},
["Captain's Lament [DNT]"] = {
404927,
},
["Alas de ébano"] = {
404930,
},
["Ira del capitán"] = {
404932,
},
["Impulso ascendente"] = {
404933,
},
["Runibloque amatista"] = {
404937,
},
["[DNT]Conduit Stalker Visual Aura"] = {
404944,
},
["Elección de talento adicional"] = {
404946,
},
["Desgarro devastador"] = {
404947,
404951,
404978,
404979,
404980,
404981,
404982,
},
["Plano de lava"] = {
404950,
},
["Invocar investigador jefe Sytorian"] = {
404952,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Root Self Cancel (Wrathion)"] = {
404956,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["Cancel Quaking On All Players"] = {
404964,
},
["[DNT] Salute Cancel (Talonstalker Kavia)"] = {
404965,
},
["[DNT] Throw Rock Vehicle"] = {
404968,
},
["Arrojar fragmento infusor"] = {
404970,
},
["[DNT] Infuser Shard Impact"] = {
404971,
},
["Burst [DNT]"] = {
404974,
},
["[DNT] Cancel Rock Vehicle Aura"] = {
404976,
},
["Tiempo de reutilización de zapacelerador"] = {
404984,
},
["Activar tótem"] = {
404989,
404991,
404992,
404993,
},
["Captain's Demise [DNT]"] = {
404994,
404997,
404999,
},
["Step 2A1 - Destroy Fire Portal Clue Conversation"] = {
405000,
},
["Step 2B - Grand Fire Portal Destroy Clue Conversation"] = {
405002,
},
["Succionababas 2000"] = {
405006,
405032,
405038,
405054,
},
["Invocar a Voraxian"] = {
405007,
},
["Tirar de cometa"] = {
405015,
},
["[DNT] Pull Kite Beam"] = {
405017,
},
["Cólera de la orden"] = {
405020,
},
["[DNT] Shaman Elemental Totem Vis"] = {
405021,
},
["Ojo atento de Plagoso"] = {
405024,
},
["Channel: Shadowlava [DNT]"] = {
405028,
},
["[DNT] Kite Explode"] = {
405035,
},
["[DNT] Kite Missile - 001"] = {
405039,
},
["Ascenso ígneo"] = {
405040,
405041,
},
["Esencia inestable"] = {
405042,
405063,
405074,
405077,
407327,
407452,
407499,
408462,
408486,
408559,
412045,
413550,
1232577,
1232578,
1292506,
},
["Lanzamiento de llama de las sombras"] = {
405043,
405048,
},
["[DNT] Kite Missile - 002"] = {
405045,
},
["[DNT] Kite Missile - 003"] = {
405046,
},
["[DNT] Kite Missile - 004"] = {
405047,
},
["[DNT] Summon Wood Piece"] = {
405051,
},
["Aberrus Entrance RP Conversation Scene 5"] = {
405052,
},
["Test Spell - DJT"] = {
405053,
},
["Aberrus Entrance RP Conversation Scene 6"] = {
405060,
},
["Núcleo elemental oscurecido"] = {
405064,
},
["Núcleo de orbe zumbante"] = {
405066,
405211,
},
["Poder desbordante"] = {
405069,
405189,
405191,
1223650,
1223651,
1223663,
1225204,
1232112,
1232473,
1251892,
1252936,
},
["Area Trigger: Player Placement [DNT]"] = {
405071,
},
["Rompepiedras"] = {
405075,
405219,
405225,
405286,
1288484,
1288533,
1288538,
1289092,
1289153,
1289154,
1302772,
1310371,
},
["Corona de llama de las sombras"] = {
405076,
405764,
405765,
405766,
406753,
406764,
406770,
},
["Sombrero putrefacto"] = {
405081,
},
["Umbra persistente"] = {
405083,
405084,
},
["Aguas restauradoras"] = {
405101,
},
["Succionador de baba 2000"] = {
405104,
405190,
405200,
405217,
},
["[DNT] Play Scene - Raid Finale"] = {
405106,
412925,
},
["Suerte de invocador"] = {
405107,
405149,
405150,
405151,
405152,
405153,
405154,
405155,
405156,
405157,
405158,
405159,
405160,
405161,
405170,
405172,
405173,
405174,
405175,
405176,
405178,
405179,
405180,
405181,
405182,
405183,
},
["Escudo cauterizante"] = {
405109,
},
["Maleficio carcinológico"] = {
405115,
405122,
405137,
405143,
405283,
406675,
},
["Traslación de escarcha"] = {
405117,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["Depósito de serevita metamórfica"] = {
405120,
},
["Depósito de draconio metamórfico"] = {
405121,
},
["Hochenblume luminosa"] = {
405123,
},
["Amapola de burbujas luminosa"] = {
405124,
},
["Saxifraga luminosa"] = {
405126,
},
["Crispacorteza luminosa"] = {
405127,
},
["Sobrecarga de depósito metamórfico"] = {
405131,
405140,
},
["Sobrecarga de hierba luminosa"] = {
405134,
},
["Sentidos de can de guerra"] = {
405136,
},
["Generic Aura"] = {
405139,
423908,
423909,
424991,
426791,
426792,
426794,
1226686,
1226687,
1226688,
1227008,
1227015,
},
["[DNT] Critter Ping"] = {
405144,
},
["[DNT] Summon Chilled Squirrel"] = {
405145,
},
["Test Spell 1 [DNT]"] = {
405162,
415420,
1223653,
1231365,
},
["[DNT] Ping Sabellian - Djaradin Killed"] = {
405164,
},
["Núcleo elemental de bolsillo"] = {
405165,
},
["Fijación fatal"] = {
405166,
},
["Explosión de núcleo elemental oscurecido"] = {
405167,
},
["[DNT] Ping Wrathion - Before Final Room Conversation"] = {
405177,
},
["[DNT] Cosmetic State Dead"] = {
405186,
449719,
},
["[DNT] Play Scene - The Choosing"] = {
405188,
},
["[DNT] Portal Effect: Seat of the Aspects"] = {
405192,
},
["Portal: Trono de los Aspectos"] = {
405193,
},
["[DNT] Unstable Eruption"] = {
405195,
},
["[DNT] Credit: Portal taken to the Seat of the Aspects"] = {
405196,
},
["Intensificación de zumbido"] = {
405197,
},
["Orbe activado"] = {
405201,
405202,
},
["Oso disecado"] = {
405203,
405204,
},
["Marco cuadrado"] = {
405205,
},
["Choque de astillas"] = {
405207,
405213,
405214,
},
["[DNT] Mouse on Head"] = {
405208,
},
["[DNT] Intruders Become Aggressive (BRS)"] = {
405224,
},
["Adaptabilidad esporádica"] = {
405226,
405232,
406793,
406795,
},
["[DNT]Banish Nevroll"] = {
405234,
},
["Sytorian Death [DNT]"] = {
405239,
},
["Teleport to Reorient Player [DNT]"] = {
405254,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["Portal antiguo: El Confín Prohibido"] = {
405260,
},
["Favor de los dragontina"] = {
405261,
},
["Cancel Envoy Rep Buffs [DND]"] = {
405262,
},
["Favor de Iskaara"] = {
405263,
},
["Favor de Maruukai"] = {
405264,
},
["Favor de Valdrakken"] = {
405265,
},
["Kill Credit: Shadowflame Spark [DNT]"] = {
405270,
},
["Pesca en tanque asqueroso"] = {
405274,
},
["Pesca en tanque"] = {
405275,
},
["Triturador arcano"] = {
405281,
405306,
405315,
405341,
},
["Liberar susurros"] = {
405282,
},
["¡Chac, chac!"] = {
405288,
},
["Dummy Channel Aura [DNT]"] = {
405294,
},
["Crabby Totem Spawn [DNT]"] = {
405297,
405298,
405299,
},
["Invocar tanque asqueroso"] = {
405301,
},
["Patroclosa Dutiful Ping [DNT]"] = {
405302,
},
["s"] = {
405304,
},
["Erima se une a la conversación"] = {
405308,
},
["Phase: Not in Combat [DNT]"] = {
405309,
1218437,
},
["Potenciación de tótem"] = {
405313,
},
["Squishable Aura [DNT]"] = {
405318,
},
["Ping Passengers 1 and 2"] = {
405323,
},
["Virtuosismo oscuro"] = {
405327,
},
["Moldeando monedas"] = {
405328,
},
["Malicia exacerbada"] = {
405330,
},
["Protección del mar"] = {
405331,
},
["Rugido sísmico"] = {
405332,
405336,
405349,
},
["Potenciar piedra primordial"] = {
405335,
},
["Hold Shield [DNT]"] = {
405338,
},
["Tauren Name Change [DNT]"] = {
405339,
},
["Víbora de piedra agresiva"] = {
405342,
405344,
},
["Centaur Name Change [DNT]"] = {
405343,
},
["Bastón de Azuregos"] = {
405346,
},
["Infusión esmeralda"] = {
405351,
405352,
},
["Drop Shield [DNT]"] = {
405354,
},
["Vestimentas del Vuelo Negro"] = {
405356,
},
["Scout Ping [DNT]"] = {
405357,
},
["¡Vuela alto!"] = {
405358,
},
["Lanceable [DNT]"] = {
405369,
405370,
1218595,
1218596,
1264504,
1264507,
},
["Arcane Appearance (DNT)"] = {
405373,
},
["Flag Quests and Skip Campaign"] = {
405374,
},
["[DNT] Ground Shadow Aura"] = {
405376,
},
["Cadena para bajar"] = {
405377,
405379,
405380,
405384,
405386,
405387,
405399,
405400,
405401,
405402,
405403,
405404,
},
["Teletransporte al Confín Prohibido"] = {
405381,
},
["Patroclosa Guilty Ping [DNT]"] = {
405382,
},
["Contaminación de llama de las sombras"] = {
405394,
406779,
406780,
},
["Ira insaciable"] = {
405407,
438041,
},
["Resplandor verde"] = {
405408,
},
["[DNT] Mushroom Visual"] = {
405411,
414597,
},
["Tótem de chorro de agua"] = {
405417,
405647,
406756,
406759,
},
["Rocío de agua"] = {
405419,
},
["Infusión carmesí"] = {
405420,
405421,
},
["Succionar elementos"] = {
405424,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["Conflagración opresiva"] = {
405437,
405458,
405630,
407293,
},
["Destrucción táctica"] = {
405438,
405439,
406202,
406205,
406206,
406207,
406354,
406356,
406361,
406457,
406512,
406678,
413378,
},
["Teletransporte de portal"] = {
405442,
405443,
405445,
406803,
406808,
406810,
407306,
407307,
407308,
},
["Infusión temporal"] = {
405444,
405446,
},
["Infusión prismática"] = {
405449,
405451,
},
["Infusión primordial"] = {
405452,
405453,
},
["Infusión de piedra"] = {
405454,
405455,
},
["Trampas de fuego de dragón"] = {
405459,
405462,
405466,
405731,
405736,
406539,
406704,
406709,
409480,
411188,
417223,
417225,
417229,
},
["Escupitajo ascendente"] = {
405460,
},
["Salto 4"] = {
405465,
},
["Salto elevado"] = {
405467,
},
["En combate"] = {
405468,
425546,
1227387,
1227391,
1250104,
1250206,
1251217,
1251218,
1293105,
},
["Cría de gusano de roca"] = {
405469,
},
["Rockworm Hatchling: Target Selector [DNT]"] = {
405472,
},
["Gauntlet Checker [DNT]"] = {
405475,
},
["Acid Spit: Target Selector [DNT]"] = {
405476,
},
["Luz rubí"] = {
405477,
},
["[DNT] Ambergrease Visual"] = {
405479,
},
["Ayuda del Vuelo Verde"] = {
405480,
405481,
405489,
405495,
},
["Rindiéndose ante la corrupción"] = {
405484,
406562,
},
["Vuelo Rubí"] = {
405487,
},
["[DNT]Deactivate All Dragonfire Traps"] = {
405488,
},
["Chorro volátil"] = {
405492,
405586,
405599,
405600,
405601,
410019,
413068,
},
["[DNT] Disintegrate"] = {
405494,
},
["Luz obsidiana"] = {
405496,
},
["Vuelo Negro"] = {
405498,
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
["Elegir a Rosy"] = {
405506,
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
["Elegir a Baboso"] = {
405523,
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
["Elegir a Gregg"] = {
405529,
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
405544,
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
411097,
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
410191,
410694,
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
["Invocar a Rosy"] = {
405583,
405584,
},
["Invocar a Gregg"] = {
405587,
405588,
},
["Invocar a Baboso"] = {
405589,
405590,
},
["Recuperar piezas"] = {
405592,
408136,
},
["Luz glauca"] = {
405594,
},
["Derrame de magma"] = {
405595,
405596,
405675,
405676,
405678,
405679,
405689,
405690,
405691,
},
["Vuelo Verde"] = {
405598,
},
["Luz azur"] = {
405604,
},
["[DNT] Start Taxi Path"] = {
405605,
},
["Vuelo Azur"] = {
405606,
},
["Juez, jurado y verdugo"] = {
405607,
406157,
453433,
1253174,
1253175,
},
["Resonancia esmeralda menor"] = {
405608,
},
["Luz bronce"] = {
405609,
},
["Vuelo Bronce"] = {
405610,
},
["Resonancia azur menor"] = {
405611,
},
["Resonancia bronce menor"] = {
405612,
},
["Resonancia rubí menor"] = {
405613,
},
["Objetivo de moneda"] = {
405614,
},
["Resonancia obsidiana menor"] = {
405615,
},
["Furia de Ignara"] = {
405618,
406585,
},
["Black Dragonflight Cover [DNT]"] = {
405624,
},
["Vociferador de los cielos"] = {
405625,
},
["Cesta de huevos"] = {
405628,
},
["Desplegar vociferador de los cielos"] = {
405629,
},
["Ira tormentosa"] = {
405632,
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
["Combustión de penumbra"] = {
405640,
},
["Crepúsculo abrasador"] = {
405641,
405642,
405643,
},
["Calor envolvente"] = {
405644,
405645,
},
["Adorno ilusorio: Esporas"] = {
405650,
405658,
},
["Flag Quests and Skip Campaign - A Creche Divided"] = {
405662,
},
["Teletransporte al Confín Prohibido (Aldea Morqut)"] = {
405664,
},
["ICR - Fire Channeling"] = {
405666,
},
["Create Test Ring Test"] = {
405667,
},
["Odio inmutable"] = {
405670,
405681,
405685,
},
["Orden: Erupción"] = {
405693,
405694,
},
["Zarcillo"] = {
405697,
405701,
405767,
405831,
407737,
407742,
407743,
1290883,
1290885,
1290888,
1290889,
},
["Check for Players - 100 Yards - Checks Channel"] = {
405700,
},
["Llama de las sombras turbulenta"] = {
405702,
405704,
405709,
},
["Objeto cercano"] = {
405703,
405725,
},
["[DNT] Kill Credit: Nest Pieces"] = {
405706,
405710,
405711,
405712,
405713,
},
["Regalo de To'no"] = {
405714,
},
["Sosteniendo polvo extintor"] = {
405715,
},
["Arrojar polvo extintor"] = {
405716,
},
["Jarrón de gravilla"] = {
405718,
},
["Bomba fétida de los olfatopos"] = {
405719,
405724,
405749,
405762,
},
["Romper piedra primordial"] = {
405721,
405774,
405777,
405906,
408818,
},
["Guía básica para montar armadillos"] = {
405722,
},
["Aceleración frontal"] = {
405723,
408096,
408661,
},
["Acelerar motores"] = {
405726,
},
["Ofrecer presea hakkari de plata"] = {
405730,
},
["Ofrecer presea hakkari de oro"] = {
405732,
},
["Ofrecer presea hakkari de bronce"] = {
405733,
},
["Cannon Spawns [DNT]"] = {
405735,
405740,
405741,
405742,
405743,
405744,
405745,
},
["Revertir petrificación"] = {
405737,
},
["Ofrecer presea hakkari morada"] = {
405738,
},
["Ofrecer presea hakkari naranja"] = {
405739,
},
["Encantamiento de huevo"] = {
405747,
},
["Eclosión de huevo"] = {
405750,
},
["[DNT] Alexstrasza Advice Script"] = {
405753,
},
["Aceleración rodante"] = {
405754,
},
["Salto impulsivo"] = {
405755,
407755,
},
["Luz recóndita"] = {
405757,
},
["Andanada de bananas"] = {
405760,
405769,
405770,
406480,
406564,
406565,
406569,
406571,
406572,
406576,
406577,
406578,
406579,
406580,
406582,
406611,
406612,
406613,
406614,
406615,
406616,
406617,
406618,
406620,
406621,
406622,
406623,
406624,
406625,
406626,
406627,
406628,
406629,
406630,
406631,
406632,
406633,
},
["Rectitud del guardián titánico"] = {
405761,
},
["[DNT] Enable Dark Whispers"] = {
405771,
},
["[DNT] Enable Twisted Earth"] = {
405772,
},
["[DNT] Enable Calamitous Strike"] = {
405773,
},
["[DNT] Enable Sweeping Shadows"] = {
405775,
},
["[DNT] Enable Touch of Corruption"] = {
405776,
},
["[DNT] Enable Sunder Reality"] = {
405779,
},
["[DNT] Enable Quaking Fissure"] = {
405781,
},
["Carrying Body [DNT]"] = {
405782,
},
["Añejo acelerado"] = {
405783,
},
["[DNT] Enable Umbral Annihilation"] = {
405785,
},
["4 incendios"] = {
405786,
},
["3 incendios"] = {
405787,
},
["2 incendios"] = {
405788,
},
["¡Maloliente!"] = {
405789,
},
["Marcar desaparición"] = {
405791,
},
["Blue Dragonflight Cover [DNT]"] = {
405792,
},
["1 incendio"] = {
405793,
},
["Bronze Dragonflight Cover [DNT]"] = {
405794,
},
["Despertar mamut"] = {
405795,
},
["Green Dragonflight Cover [DNT]"] = {
405796,
},
["Summon Boarders [DNT]"] = {
405797,
},
["Luz armoniosa"] = {
405799,
},
["Chest Cover [DNT]"] = {
405800,
},
["Bordón de guardián de esporas"] = {
405803,
},
["Arrancar piedra primordial"] = {
405805,
406002,
},
["Kaboom! (DNT)"] = {
405806,
},
["Lección de Shaohao - Furia"] = {
405807,
},
["Lección de Shaohao - Duda"] = {
405808,
},
["Lección de Shaohao - Miedo"] = {
405809,
},
["Lección de Shaohao - Desesperación"] = {
405810,
},
["[DNT] Disperse Shadowflame"] = {
405811,
405895,
},
["Animar gólems"] = {
405812,
405816,
405877,
405878,
408194,
},
["Fortuna de las sombras de Sayge"] = {
405815,
},
["[DNT] Ring Visual"] = {
405818,
},
["Tajo cargado"] = {
405824,
1236348,
},
["Deflagración del conducto"] = {
405828,
},
["[DNT] Whelp - Bronze"] = {
405836,
},
["[DNT] Whelp - Blue"] = {
405837,
},
["[DNT] Whelp - Green"] = {
405838,
},
["[DNT] Whelp - Red"] = {
405839,
},
["[DNT] Totem Despawn"] = {
405841,
413722,
},
["Invocar jarrón de gravilla"] = {
405842,
411946,
411968,
411970,
411971,
},
["Invocar frasco"] = {
405843,
},
["[DNT] Whelp Daycare - Whelp Racing - Bronze - Launch (OJF)"] = {
405844,
},
["[DNT] Whelp Daycare - Whelp Racing - Blue - Launch (OJF)"] = {
405845,
},
["[DNT] Whelp Daycare - Whelp Racing - Green - Launch (OJF)"] = {
405846,
},
["Transmutar: dracotista"] = {
405847,
},
["[DNT] Whelp Daycare - Whelp Racing - Red - Launch (OJF)"] = {
405848,
},
["Obtener primera lámina"] = {
405852,
},
["Regalar ficha"] = {
405853,
},
["[DNT] Has Thrown Jar of Gravel Recently"] = {
405855,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["Give Need to Self + Emote [DNT]"] = {
405859,
406107,
},
["Egg Basket WD"] = {
405864,
},
["Egg Basket VD"] = {
405865,
},
["Egg Basket PD"] = {
405866,
},
["Verter agua"] = {
405872,
},
["[DNT] Periodic Summon"] = {
405875,
},
["Caldero de extracto de podredumbre"] = {
405879,
405892,
},
["Jump Aura [DNT]"] = {
405880,
405881,
},
["Abandonar partida"] = {
405882,
},
["Activar trampa de fuego de dragón"] = {
405883,
405884,
405886,
405891,
405912,
405919,
406130,
411125,
},
["[DNT] Fire Spot"] = {
405885,
},
["Torbellino mareal"] = {
405893,
456320,
},
["Llamas temblorosas"] = {
405894,
},
["Rolling Out End Callout (DNT)"] = {
405897,
},
["Invocar a Agrul"] = {
405898,
405899,
407152,
407153,
408819,
408820,
},
["¡A lanzar!"] = {
405900,
405942,
405945,
},
["Persii"] = {
405901,
},
["[DNT] Summon Area Denial"] = {
405903,
},
["[DNT] Periodic Summon Area Denial"] = {
405904,
},
["Mugre viscosa"] = {
405905,
473330,
473332,
473343,
},
["Visión eólica"] = {
405907,
},
["Rooted (DNT)"] = {
405910,
},
["Vulnerabilidad marchita"] = {
405914,
413597,
},
["Create Phial of Elemental Chaos Q1 (DNT)"] = {
405916,
},
["Tromba fantasmal"] = {
405917,
405921,
405922,
},
["Implosión ígnea"] = {
405918,
},
["Cronoburbuja"] = {
405924,
405927,
},
["[DNT]Golem Dissolve In"] = {
405928,
},
["Calcificación"] = {
405930,
},
["[DNT] Smelly Location Visual"] = {
405932,
},
["Create Sheridon Hastle Effects  [DNT]"] = {
405935,
},
["Sagacidad de Socrethar"] = {
405936,
},
["Matriz de entrenamiento titánica V"] = {
405937,
},
["Sombras derrumbadas"] = {
405939,
},
["Descenso iracundo"] = {
405940,
405961,
406059,
},
["Corte temporal"] = {
405944,
406408,
},
["Contragolpe cronológico"] = {
405946,
},
["Descenso aullante"] = {
405948,
},
["Neutralizar resguardos"] = {
405949,
},
["Técnica sargerei"] = {
405955,
},
["Desactivar trampa de fuego de dragón"] = {
405956,
},
["Flame Trail [DNT]"] = {
405958,
},
["[DNT] Bronk ride cart"] = {
405959,
},
["Premonición ancestral"] = {
405960,
},
["Aliento de tierra"] = {
405962,
416879,
416880,
},
["[DNT] Rare Announce"] = {
405964,
405973,
405975,
405978,
405979,
405980,
405981,
405982,
405983,
405984,
405985,
405986,
405987,
405988,
405989,
405990,
},
["Fragmentos de eón"] = {
405965,
405968,
405970,
406179,
},
["Abandon (DNT)"] = {
405966,
406117,
406181,
408456,
409336,
409407,
457960,
1290778,
},
["Salto alado"] = {
405967,
},
["Bloqueo de escama"] = {
405969,
},
["Entrenar con Amythora"] = {
405972,
},
["Bolsa de componentes hecha con zarpas de pielnevada"] = {
405974,
},
["Lanzamiento de escombros"] = {
405976,
},
["[DNT] Unearthed Smelly Visual"] = {
405977,
406037,
406039,
406040,
406048,
407626,
},
["[DNT] Carrying Sack"] = {
405991,
465013,
},
["Create Charged Phial of Alacrity Q1 (DNT)"] = {
406003,
},
["Create Phial of Tepid Versatility Q2 (DNT)"] = {
406004,
},
["Create Phial of the Eye in the Storm Q2 (DNT)"] = {
406005,
},
["Create Phial of Still Air Q2 (DNT)"] = {
406006,
},
["Create Phial of Icy Preservation Q2 (DNT)"] = {
406007,
},
["Create Iced Phial of Corrupting Rage Q2 (DNT)"] = {
406008,
},
["Create Phial of Charged Isolation Q2 (DNT)"] = {
406009,
},
["Create Phial of Static Empowerment Q2 (DNT)"] = {
406010,
},
["Create Phial of Glacial Fury Q2 (DNT)"] = {
406011,
},
["Create Phial of Elemental Chaos Q2 (DNT)"] = {
406012,
},
["Create Charged Phial of Alacrity Q2 (DNT)"] = {
406013,
},
["Create Phial of Tepid Versatility Q3 (DNT)"] = {
406014,
},
["Create Phial of the Eye in the Storm Q3 (DNT)"] = {
406015,
},
["Create Phial of Still Air Q3 (DNT)"] = {
406016,
},
["Create Phial of Icy Preservation Q3 (DNT)"] = {
406017,
},
["Create Iced Phial of Corrupting Rage Q3 (DNT)"] = {
406018,
},
["Create Phial of Charged Isolation Q3 (DNT)"] = {
406019,
},
["Create Phial of Static Empowerment Q3 (DNT)"] = {
406020,
},
["Create Phial of Glacial Fury Q3 (DNT)"] = {
406021,
},
["Create Phial of Elemental Chaos Q3 (DNT)"] = {
406022,
},
["Create Charged Phial of Alacrity Q3 (DNT)"] = {
406023,
},
["Air Rune [DNT]"] = {
406028,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
},
["Rune Lock Aura Clear All [DNT]"] = {
406030,
406063,
},
["Caída de roca"] = {
406031,
406035,
406667,
406683,
441798,
441799,
},
["Herramientas de joyero primordiales"] = {
406032,
},
["[DNT] Shell"] = {
406033,
},
["Yunque primordial"] = {
406034,
},
["Destrucción de roca"] = {
406036,
406038,
},
["Arena revitalizadora"] = {
406041,
406043,
406054,
},
["[DNT] Activate"] = {
406042,
},
["[DNT] Trigger VFX"] = {
406044,
406060,
},
["Earth Rune [DNT]"] = {
406045,
},
["Fire Rune [DNT]"] = {
406046,
},
["Water Rune [DNT]"] = {
406047,
},
["Gusano de piedra de ataque"] = {
406049,
},
["[DNT] Fire Storm Boss Cosmetic Idle"] = {
406050,
},
["[DNT] Wind Gust"] = {
406051,
},
["[DNT] Smelly Location Agrul Ping"] = {
406052,
},
["Invocar objeto oloroso"] = {
406053,
},
["Wounded [DNT]"] = {
406056,
410173,
},
["[DNT] Totem Summon"] = {
406070,
},
["[DNT] Summon Weekly (ZCS)"] = {
406071,
},
["[DNT] Summon Bogg (ZCS)"] = {
406072,
},
["Salta por los aires"] = {
406073,
406074,
},
["Dig Complete - ALL [DNT]"] = {
406075,
},
["Encontrado en el espacio"] = {
406076,
1288240,
},
["Cuerno de batalla obsidiana"] = {
406077,
},
["Guía básica para montar vociferadores de los cielos"] = {
406079,
},
["Ascensión rápida"] = {
406080,
},
["Mantener posición"] = {
406081,
},
["Desplegar alas de planeador"] = {
406082,
},
["[DNT] Launch Quest: Heritage Armors"] = {
406085,
},
["Apaciguar al lobo"] = {
406087,
406088,
406090,
406096,
413257,
},
["Air Marker [DNT]"] = {
406089,
},
["Earth Marker [DNT]"] = {
406091,
},
["Fire Marker [DNT]"] = {
406092,
},
["Water Marker [DNT]"] = {
406093,
},
["Potenciar pluma"] = {
406094,
},
["Rune Lock Aura Set Up [DNT]"] = {
406097,
},
["[DNT] Consume Buff"] = {
406099,
},
["Contragolpe temporal"] = {
406100,
429363,
},
["Marcar ubicación de Roboalarma"] = {
406103,
},
["¡Cava aquí!"] = {
406104,
},
["Drogbar servicial"] = {
406105,
},
["Caldero de vial dracónico"] = {
406106,
},
["Emblema de llama de las sombras de vástago encantado"] = {
406108,
},
["Azuregos Arrives (DNT)"] = {
406115,
},
["[DNT] Tracking Quest: Human Heritage"] = {
406118,
},
["[DNT] Tracking Quest: Orc Heritage"] = {
406119,
},
["Poderío de los titanes"] = {
406120,
},
["[DNT] Tracking Quest: Goblin Heritage"] = {
406121,
},
["[DNT] Tracking Quest: Worgen Heritage"] = {
406122,
},
["[DNT] Tracking Quest: Tauren Heritage"] = {
406123,
},
["Emitir vapor"] = {
406124,
},
["[DNT] Tracking Quest: Gnome Heritage"] = {
406126,
},
["[DNT] Tracking Quest: Blood Elf Heritage"] = {
406127,
},
["[DNT] Tracking Quest: Dwarf Heritage"] = {
406128,
},
["Ilusión terrorífica"] = {
406133,
},
["[DNT] Loot Specialist Spawn Visual"] = {
406134,
},
["Canalizar fuego"] = {
406138,
},
["Crisálida de chi"] = {
406139,
406220,
432772,
451299,
1260681,
},
["¡Botín robado!"] = {
406142,
473536,
},
["Inspeccionando botín"] = {
406143,
473535,
},
["Explosión de lava de las sombras"] = {
406145,
406332,
406333,
456711,
},
["KC: Papers 1 [DNT]"] = {
406148,
},
["KC: Papers 2 [DNT]"] = {
406149,
},
["KC: Papers 3 [DNT]"] = {
406150,
},
["Llama fatal"] = {
406151,
406152,
406153,
406322,
406851,
408857,
},
["Corazón del cruzado"] = {
406154,
},
["Enseñanzas de la Luz"] = {
406156,
},
["Auxilio divino"] = {
406158,
408386,
},
["Vórtice de lava"] = {
406160,
406321,
},
["[DND] Forbidden Racing: Reach 02 Complete Credit"] = {
406166,
},
["[DND] Forbidden Racing: Reach 03 Complete Credit"] = {
406167,
},
["[DND] Forbidden Racing: Reach 04 Complete Credit"] = {
406168,
},
["[DND] Forbidden Racing: Reach 05 Complete Credit"] = {
406169,
},
["[DND] Forbidden Racing: Reach 06 Complete Credit"] = {
406170,
},
["[DND] Kill Credit: Above Easy"] = {
406171,
},
["Cámara de catalogación dragontina"] = {
406174,
406175,
406176,
},
["Empoderamiento primigenio"] = {
406177,
406208,
406240,
406336,
},
["Tajo temporal"] = {
406183,
},
["[DNT] Talking Head Conversation Step 1"] = {
406184,
},
["Resguardo de llama de las sombras"] = {
406201,
},
["[DNT] Air Storm Boss Cosmetic Idle"] = {
406203,
},
["[DNT] Talking Head Conversation Step 2"] = {
406204,
406216,
},
["Lanza de viento"] = {
406209,
},
["Florecimiento sanador"] = {
406210,
},
["[DNT] Talking Head Conversation Step 20"] = {
406211,
},
["Refuerzo para armadura luminiscente"] = {
406214,
},
["Ráfaga de sanación"] = {
406217,
},
["Escamas de piedras adaptativas"] = {
406219,
406921,
406927,
406928,
},
["Scene Over [DNT]"] = {
406223,
406239,
406245,
},
["Arfus"] = {
406225,
},
["[DNT] Water Storm Boss Cosmetic Idle"] = {
406230,
},
["Bone Attachment Aura [DNT]"] = {
406232,
},
["[DNT] Scenario Abandon"] = {
406235,
},
["[DNT] Abandon HAO Q01 Clean-up"] = {
406236,
},
["Esporas de descomposición eterna"] = {
406244,
407087,
407090,
},
["S1 - Battle RP Starts, Boss Conversation"] = {
406249,
},
["Llama de las sombras agitada"] = {
406251,
406254,
406889,
412547,
},
["Evidence Marker [DNT]"] = {
406256,
},
["Guardahombros de colonia de esporas"] = {
406266,
},
["Guardabrazos adaptables de dracotista"] = {
406267,
},
["[DNT] Whelp Tag Aura"] = {
406270,
},
["[DNT] Tag Perimeter"] = {
406271,
},
["Cría fugitiva"] = {
406274,
406602,
},
["Parche de armadura templado con llama de las sombras"] = {
406275,
},
["[DNT] Summon Obsidian Hatchling"] = {
406277,
},
["On World Loot Object Click"] = {
406278,
},
["[DNT] Feeding"] = {
406281,
407333,
407334,
407335,
407336,
},
["Ráfaga de sueño"] = {
406282,
406288,
418095,
418113,
418114,
433832,
433850,
1246652,
},
["Pira ruinosa"] = {
406283,
406360,
},
["Charged Whirl [DNT]"] = {
406285,
406339,
},
["[DNT] Endless Recompense"] = {
406290,
},
["[DNT] Lose/Gain Clothes Sound"] = {
406292,
},
["Posición en el torneo asignada"] = {
406293,
},
["Aplicar refuerzo para armadura luminiscente"] = {
406295,
406298,
406299,
},
["Create Circle [DNT]"] = {
406296,
},
["Poder de fuego de dragón"] = {
406309,
},
["Delicia frutal dracthyr"] = {
406312,
410188,
},
["[DNT] Djaradin Elder Energy Color Override"] = {
406316,
},
["Quemar hasta los huesos"] = {
406319,
406821,
},
["[DNT]Djaradin Elder Energy Power Up Visual"] = {
406320,
},
["Portal Detonation [DNT]"] = {
406323,
406340,
},
["[DNT] Cancel Terrified!"] = {
406325,
},
["Portal 01 Scene [DNT]"] = {
406327,
406462,
},
["Portal 02 Scene [DNT]"] = {
406328,
406463,
},
["Portal 03 Scene [DNT]"] = {
406329,
406464,
},
["Ancestor Ghost Visual"] = {
406331,
},
["Q04 - Ashes on Fire"] = {
406335,
412518,
},
["[DNT] Earth Storm Boss Cosmetic Idle"] = {
406337,
},
["[DNT] Summon Azure Hatchling"] = {
406341,
},
["Aliento arcano"] = {
406345,
1237936,
1237937,
1240884,
},
["Fin temible"] = {
406346,
406347,
406352,
},
["Cadenas de los olvidados"] = {
406348,
406376,
},
["Corazón de vermis"] = {
406349,
406359,
},
["[DNT] DEBUG - Break Chain"] = {
406353,
},
["Totem Missiles [DNT]"] = {
406355,
406379,
},
["Salva de llama de las sombras"] = {
406366,
},
["Aliento de llama de las sombras"] = {
406368,
406369,
410223,
410225,
418468,
418469,
420994,
421925,
448564,
448566,
449443,
449494,
1291519,
},
["[DNT] DEBUG - Ignara Flight Paths"] = {
406371,
},
["Sujeto a su voluntad"] = {
406378,
},
["Maestría: Caminante del tiempo"] = {
406380,
},
["Crear chispa de llama de las sombras"] = {
406381,
},
["Core Beams [DNT]"] = {
406386,
},
["[DNT] Summon Emerald Hatchling"] = {
406387,
},
["[DNT] Summon Bronze Hatchling"] = {
406388,
},
["[DNT] Summon Ruby Hatchling"] = {
406389,
},
["Agilidad de giro"] = {
406392,
},
["[DNT] Elemental Projection Despawn Visual"] = {
406394,
},
["Public Objective Reward Tracker"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Zona de poder azur"] = {
406399,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["[DNT] Helped Moth"] = {
406403,
},
["Defensas olfativas"] = {
406404,
406405,
406406,
406407,
},
["[DNT] Choose Fire"] = {
406409,
},
["[DNT] Choose Air"] = {
406410,
},
["[DNT] Choose Earth"] = {
406411,
},
["[DNT] Choose Water"] = {
406412,
},
["Emblema de llama de las sombras de vermis encantado"] = {
406413,
},
["Poder azur"] = {
406414,
},
["Motas del olvido"] = {
406416,
406427,
406428,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["Emblema de llama de las sombras de aspecto encantado"] = {
406418,
},
["Tumba de lágrimas"] = {
406423,
406426,
},
["Impacto aplastante"] = {
406431,
406806,
},
["[DNT] Balloon Ride End"] = {
406437,
},
["Cartera de esporas sanadoras"] = {
406442,
406448,
406823,
},
["Raciones de filete ahumado"] = {
406450,
},
["Remove Meat Aura [DNT]"] = {
406451,
},
["Festín extraordinario de Rommen"] = {
406453,
},
["Esencia volátil"] = {
406454,
406455,
406460,
1248980,
},
["Remove Feast Aura [DNT]"] = {
406456,
},
["Incensando amistad"] = {
406459,
},
["Eliminación de intruso"] = {
406467,
406848,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["Sol de agujero negro"] = {
406472,
406473,
406474,
406475,
406482,
406486,
406503,
406654,
406658,
406665,
406668,
406672,
406673,
411679,
},
["Armadura Escarlata"] = {
406476,
},
["Incensario amistoso"] = {
406477,
},
["Saltos voraces"] = {
406478,
406493,
406499,
406500,
},
["Set Health 50%, No Regen - Self [DNT]"] = {
406483,
},
["Amigo alentador"] = {
406485,
406542,
},
["Amigo amoroso"] = {
406487,
406496,
406553,
},
["Amigo enojado"] = {
406488,
406584,
},
["Amigo comilón"] = {
406489,
406548,
},
["Bombardero de bananas"] = {
406495,
},
["[DNT] Summoned Hozen Pirate Cosmetic Aura"] = {
406501,
},
["Handy Stalactite [DND]"] = {
406502,
407481,
},
["10.1 Campaign -  Ch2 - Q1 - Kill Credit - Kickoff conversation"] = {
406505,
},
["[DNT] Enable P3 Tank Combo"] = {
406509,
},
["Coalescencia arcana"] = {
406510,
},
["Hora de las balas"] = {
406513,
},
["[DNT] Have Stolen"] = {
406515,
},
["Fallas aterradoras"] = {
406516,
407196,
407198,
407199,
407200,
},
["Falla aterradora"] = {
406517,
406525,
406526,
407046,
411926,
},
["[DNT] Wave Event Area Trigger Aura"] = {
406520,
447069,
464151,
1288039,
1288148,
1288352,
1288426,
1295801,
1295802,
},
["[DND] Riding Sled"] = {
406521,
},
["Baluarte arcano de Khadgar"] = {
406524,
},
["Asalto azur"] = {
406529,
},
["Quemadura de falla"] = {
406530,
},
["Esencia del tiempo"] = {
406533,
},
["Lanzamiento de escombros de cueva"] = {
406535,
},
["S4 - Complete"] = {
406536,
},
["[DNT] I'm on a Boat"] = {
406540,
425827,
426006,
},
["[DNT] Ping Boat"] = {
406546,
425828,
1216440,
},
["[DNT]Pipe Beams"] = {
406551,
},
["[DNT] Disembark"] = {
406552,
425831,
426002,
},
["Estalagmita de cristal"] = {
406555,
406556,
406560,
406606,
},
["Timeline Scene [DNT]"] = {
406563,
419135,
},
["[DNT] Enable P3 Corruption"] = {
406570,
},
["[DNT] Enable Shatter Reality"] = {
406573,
},
["Dragon Breath [DNT]"] = {
406574,
406575,
},
["Miasma ardiente"] = {
406587,
},
["Aniquilación de penumbra"] = {
406589,
},
["Llamar a Ignara (Norte)"] = {
406590,
},
["Llamar a Ignara"] = {
406591,
},
["Miasma ruin"] = {
406592,
407608,
408070,
},
["Daño de puerta"] = {
406595,
},
["FX Testing - Aura State - Max A"] = {
406596,
},
["Regeneración azur"] = {
406598,
},
["Protección del Guardián de la Tierra"] = {
406600,
410728,
410729,
410730,
},
["[DNT] Bronze Tag Perimeter"] = {
406603,
},
["Recuerdos antiguos de herrería"] = {
406604,
407191,
},
["Rutas aéreas hostiles"] = {
406608,
},
["Llevando un pedazo de roca"] = {
406609,
407983,
408279,
},
["Tabletas de alarde djaradin"] = {
406610,
406635,
406711,
406726,
},
["[DNT] Power Drain Visual"] = {
406619,
},
["[DNT] P2 Exit"] = {
406636,
},
["Armaduronte infernal"] = {
406637,
},
["[DNT] Have Disguise"] = {
406638,
},
["Sufrimiento digno"] = {
406640,
},
["Orbe purificador"] = {
406641,
406642,
406643,
406644,
},
["[DNT] Remove Disguise"] = {
406645,
442321,
},
["Golpes de templario"] = {
406646,
406648,
406656,
406693,
408275,
1266331,
},
["Tajo de templario"] = {
406647,
447142,
},
["[DNT] Give Disguise"] = {
406649,
},
["Kraku a todos"] = {
406652,
406666,
},
["[DNT] Ping Footsoldier"] = {
406655,
},
["Piroclasta de rebote"] = {
406659,
},
["Barrida de templario"] = {
406661,
},
["Erradicar enemigo"] = {
406671,
457046,
457048,
},
["Forjado a fuego"] = {
406682,
406686,
406694,
},
["10.1 - Professions - Blacksmithing - Legendary - Unlearn Crafter Legendary Recipe"] = {
406684,
},
["Marcado para la erradicación"] = {
406690,
},
["Reset Phase [DNT]"] = {
406700,
408527,
408701,
408874,
408877,
408879,
408880,
408882,
408884,
408890,
408892,
408895,
408896,
408898,
424837,
425854,
441499,
1217098,
},
["Comprobar jugadores - 100 m"] = {
406702,
406703,
1309566,
1309571,
},
["Construct (DNT)"] = {
406707,
},
["Invocar asistente"] = {
406708,
},
["Spawn Boss [DNT]"] = {
406710,
},
["La vencedora"] = {
406713,
},
["Pergamino de teletransportación: Bóvedas de Zskera"] = {
406714,
},
["Grieta de vapor"] = {
406724,
406727,
412979,
},
["Inestabilidad de crisol"] = {
406730,
},
["Paradoja espacial"] = {
406732,
406789,
407497,
415305,
},
["Invocar aventurero"] = {
406733,
},
["Fuera de lugar"] = {
406734,
407521,
411215,
1234552,
1234553,
1241540,
1248181,
1255271,
1304198,
1304199,
},
["Revela el Alma de Dragón"] = {
406737,
},
["[DNT] Sequenced Conversation"] = {
406738,
1292423,
1294950,
},
["[DNT] Arcane Teleport"] = {
406739,
},
["[DNT] First Taunt"] = {
406740,
},
["[DNT] Second Taunt"] = {
406741,
},
["[DNT] Third Taunt"] = {
406742,
},
["Gotícula sulfúrica suspendida"] = {
406743,
406747,
},
["Quemadura sulfúrica"] = {
406744,
},
["[DNT] Despawn Djaradin Elder World Bosses"] = {
406751,
},
["Cono de destrucción"] = {
406752,
},
["Magmabola"] = {
406757,
406761,
406762,
406815,
407157,
408516,
408517,
412160,
412161,
},
["Invocar maligno"] = {
406758,
406760,
},
["[DNT] Arcane Barrier"] = {
406763,
408695,
},
["Someter voluntad"] = {
406771,
},
["Open Window: Cave Dive Root [DNT]"] = {
406773,
},
["Patada espiritual voladora"] = {
406774,
406775,
406776,
},
["Agresión creciente"] = {
406778,
},
["[DNT] Arcane Spheres"] = {
406781,
1217230,
},
["Explosión de llama de las sombras"] = {
406783,
1257799,
1257802,
},
["Nube de esporas vigorizantes"] = {
406785,
},
["Canalización de primalista de tierra"] = {
406786,
412167,
412590,
412605,
},
["Cesta de huevos DR"] = {
406787,
},
["Epilogue Scene (DNT)"] = {
406790,
},
["Recuerdos antiguos"] = {
406791,
},
["Ráfaga volcánica"] = {
406792,
},
["Músculos levemente trabajados"] = {
406796,
},
["Enfoque depredador"] = {
406798,
406802,
448691,
448698,
},
["Prueba de Larry"] = {
406805,
},
["PRUEBA de Magmabola"] = {
406807,
},
["Músculos bien trabajados"] = {
406812,
},
["Músculos muy trabajados"] = {
406816,
411222,
},
["Mareas fundidas"] = {
406817,
406818,
406819,
406820,
406822,
406929,
},
["EOB Blocker"] = {
406825,
},
["S2 - Wrathion/Sabellian Banter A"] = {
406829,
},
["S3 - Wrathion/Sabellian Banter B"] = {
406830,
},
["S3 - Wrathion/Sabellian Banter C"] = {
406831,
},
["S4 - Wrathion/Sabellian Banter D"] = {
406832,
},
["Cólera de venganza"] = {
406835,
1241958,
},
["Handy Hook [DND]"] = {
406836,
407114,
408010,
},
["Marca de un campeón"] = {
406837,
},
["Canalización de primalista de fuego"] = {
406838,
412175,
412185,
412191,
412193,
412194,
412198,
412211,
412584,
},
["Wrathion Swoop - Kill Credit"] = {
406839,
},
["Handhold Mark [DND]"] = {
406841,
},
["[DND] Check Nearby Handhold Marks"] = {
406842,
},
["[DND] Remember Handhold Mark"] = {
406843,
406845,
406846,
},
["[DND] Forget Handhold Marks"] = {
406844,
},
["Comentarios negativos"] = {
406847,
410917,
410918,
410920,
410934,
},
["Campo de batalla"] = {
406850,
406959,
406960,
415217,
415218,
415219,
415220,
417859,
420733,
},
["Suffusion Camp WQ Conversation 02"] = {
406853,
},
["Suffusion Camp WQ Conversation 03"] = {
406855,
},
["[DNT] Smell Choices Active"] = {
406856,
},
["[DNT] Cancel Phase Aura"] = {
406857,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Marcar pasajero 4"] = {
406867,
},
["Respuesta de urgencia"] = {
406869,
},
["Mortero de ánade real"] = {
406870,
408230,
},
["Acometida airada"] = {
406873,
406874,
406875,
406876,
406903,
},
["[DNT] Sniff - No Targets"] = {
406877,
},
["Infusión corrosiva"] = {
406878,
406886,
407680,
408840,
},
["Presencia estimulante"] = {
406879,
406885,
},
["[DNT] Summon Kelp Elemental"] = {
406880,
},
["[DNT] Summon Lasher"] = {
406881,
417629,
},
["[DNT] Summon Mechanical"] = {
406882,
},
["[DNT] Summon Badger"] = {
406883,
},
["[DNT] Summon Sulfur Worm"] = {
406884,
},
["Llama de las sombras estimulada"] = {
406887,
},
["Acuerdo de fuego de jade"] = {
406888,
},
["Oleadas salvajes"] = {
406890,
},
["[DNT] Close to Smell"] = {
406892,
},
["[DNT] Close to Smell 2"] = {
406893,
},
["Self-Kill [DNT]"] = {
406894,
472284,
},
["Acuerdo feérico"] = {
406896,
},
["Vulcanismo"] = {
406904,
},
["Bomba de polaridad"] = {
406905,
406906,
407005,
},
["Quitina regenerativa"] = {
406907,
},
["Final de magma"] = {
406908,
406909,
406910,
406926,
},
["Cauterización brutal"] = {
406911,
},
["[DNT] Rune Effect"] = {
406912,
},
["Event if LQ07 Q03b/04 Both Accepted [DNT]"] = {
406913,
},
["¡Ignición!"] = {
406914,
},
["[DNT] Kill Credit: Clue"] = {
406932,
},
["[DNT] Paint Pool Green"] = {
406948,
},
["Pintado de rojo"] = {
406950,
},
["[DNT] Paint Pool Red"] = {
406952,
},
["[DND] Envoy Task Timer"] = {
406955,
},
["[DND] Envoy Task Timer Visible"] = {
406956,
},
["Portales del tiempo"] = {
406958,
406961,
409965,
410085,
412730,
413071,
413163,
413164,
413186,
413197,
413201,
413325,
413392,
413415,
413417,
413642,
413983,
413986,
414383,
415128,
415268,
415269,
415787,
415803,
415804,
415806,
415808,
416281,
416283,
417407,
417470,
417471,
417483,
417485,
417502,
417865,
418164,
419647,
419900,
419902,
419943,
420020,
420738,
420773,
421079,
424299,
454826,
},
["Preparar caldero para pociones de máximo poder"] = {
406963,
406964,
406965,
},
["Crear poción elemental fugaz de máximo poder"] = {
406966,
406967,
406968,
},
["Fuego de balista"] = {
406969,
406976,
411711,
411712,
411871,
},
["[DNT] Coalescing Soul"] = {
406987,
},
["Expulsión corrosiva"] = {
406994,
406995,
406998,
407026,
407027,
},
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["Invocar orbe de defensa automatizado"] = {
407004,
},
["Bomba de polaridad para tontos"] = {
407006,
407019,
407020,
},
["Vendaval vigoroso"] = {
407009,
407017,
},
["No es comestible"] = {
407013,
468482,
},
["Platija prohibida"] = {
407018,
},
["Kill Credit to Tap List [DNT]"] = {
407021,
},
["[DNT] Play Scene - UEP"] = {
407022,
413090,
},
["Tormenta de fuego llameante"] = {
407024,
407219,
407223,
407226,
},
["Bomba de alquitrán pegajoso"] = {
407028,
407031,
407032,
407033,
},
["Furia de los zaqali"] = {
407030,
},
["Invocar a Gelámbar"] = {
407034,
},
["Oculto en el Vacío"] = {
407036,
410200,
},
["Tocado por la realidad"] = {
407037,
411518,
},
["(DNT) Scouting Scope"] = {
407038,
},
["Potenciar sombras"] = {
407039,
},
["Plegaria cauterizante"] = {
407040,
407041,
407043,
},
["Disparar miko"] = {
407045,
},
["Arrojar ingrediente"] = {
407047,
1276072,
},
["[DNT] Summon Smelly Bag"] = {
407052,
414398,
},
["Infiltración de peste"] = {
407057,
407073,
407099,
407147,
445988,
},
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["Llamas reverentes"] = {
407060,
407061,
407062,
},
["Rocas en las rocas"] = {
407063,
407066,
},
["Sosteniendo ingrediente"] = {
407064,
1276069,
},
["Torrente de luz"] = {
407065,
407067,
},
["Rayos de angustia"] = {
407068,
407069,
},
["Q04 - Inspect Broken Spear - Kill Credit"] = {
407070,
},
["Q04 - Inspect Pile of Ashes - Kill Credit"] = {
407071,
},
["Q04 - Help Bury Centaur - Kill Credit"] = {
407072,
},
["Tracking Quest [DNT]"] = {
407075,
407076,
407078,
407079,
407083,
407084,
441842,
441843,
465734,
},
["Entierro de shikaar valiente"] = {
407081,
},
["Recuerdos de un herrero"] = {
407082,
},
["Cheddar caritativo"] = {
407089,
407100,
407515,
},
["Ambush Start 001"] = {
407091,
},
["Esporas de descomposición inmediata"] = {
407092,
},
["Ambush End 001"] = {
407094,
},
["(DNT) Carrying Crate"] = {
407103,
},
["[DNT] Summon Rock Worm"] = {
407104,
},
["Temblor violento"] = {
407107,
407108,
407110,
},
["[DNT] Runestone"] = {
407113,
},
["Shadowflame RP bolt [DNT]"] = {
407115,
},
["[DND] Sheathe Grappling Hook"] = {
407117,
},
["[DND] Grappling Hook Visual"] = {
407118,
},
["[DND] Launch Grappling Hook"] = {
407119,
},
["Armadura dracoforjada"] = {
407127,
},
["Drop Sword [DNT]"] = {
407128,
},
["Drop Helmet [DNT]"] = {
407133,
},
["[DNT] Bolster"] = {
407134,
},
["S1 - Battle RP Set Up - Credit"] = {
407135,
},
["Drop Breastplate [DNT]"] = {
407136,
},
["[DNT] RTC - TSC"] = {
407138,
},
["Drop Shoulder [DNT]"] = {
407139,
},
["Drop Gloves [DNT]"] = {
407141,
},
["Armas dracoforjadas"] = {
407143,
},
["Cachorro de pielámbar alegre"] = {
407145,
},
["[DNT] Tracking Quest Check"] = {
407151,
},
["[DNT] Test Sound VO with Stereo Sweetener"] = {
407155,
},
["[DND] Special Handhold"] = {
407158,
},
["Recuperación de peste"] = {
407159,
},
["Oscuridad desesperante"] = {
407160,
407182,
407207,
407210,
407220,
407221,
410984,
413230,
},
["Dracotista coalescente inmaculado"] = {
407161,
},
["Ambush Start 002"] = {
407162,
},
["Arrojar burbuja de olor"] = {
407163,
407190,
407349,
407352,
407423,
407425,
407435,
407438,
},
["Ambush End 002"] = {
407164,
},
["Recalibrador de orden inspirado"] = {
407170,
},
["10.1 - Professions - Engineering - Legendary - Unlearn Crafter Legendary Recipe"] = {
407171,
},
["[DNT] Ping Wave Controller (Start)"] = {
407172,
},
["Teletransporte a Bosque Canto de Cristal"] = {
407175,
},
["Recuerdos de un joyero"] = {
407178,
},
["Recuerdos de un ingeniero"] = {
407179,
},
["Atrapar burbuja de olor"] = {
407183,
407350,
407424,
407436,
},
["Arrojar sombrocío"] = {
407184,
},
["Kill Credit Backup [DNT]"] = {
407185,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["Kill Credit: Wave Start [DNT]"] = {
407188,
},
["Recuerdos antiguos de joyería"] = {
407194,
},
["Recuerdos antiguos de ingeniería"] = {
407195,
},
["Mortero volátil"] = {
407204,
407205,
407312,
419637,
},
["Portavelas"] = {
407206,
},
["[DNT] Mushrooms in Box Visual"] = {
407209,
},
["Yugo de garfa"] = {
407211,
407212,
407230,
},
["Pérdida de esencia"] = {
407217,
},
["[DNT] Total Progress"] = {
407224,
},
["[DNT] 1 Current Bounces"] = {
407225,
},
["[DNT] Carrying Black Egg"] = {
407227,
},
["[DNT] Cancel Carrying Black Egg"] = {
407228,
},
["[DNT] Award Credit"] = {
407229,
},
["[DNT] Carrying Obsidian Hatchling"] = {
407231,
},
["[DNT] Cancel Carrying Black Egg + Summon"] = {
407232,
},
["Teletransporte a Theramore"] = {
407233,
},
["Esporas sospechosas"] = {
407237,
407240,
407241,
},
["[DNT] Bunny Periodic Backup Check"] = {
407238,
},
["[DNT] Client Scene: EEE"] = {
407239,
},
["Favor de los Aspectos"] = {
407243,
},
["Favor del Aspecto Bronce"] = {
407244,
},
["Furia de los antiguos"] = {
407245,
407249,
407251,
407258,
},
["Remolino de bananas"] = {
407250,
1240350,
},
["Kill Credit: Wave Complete [DNT]"] = {
407252,
},
["Favor del Aspecto negro"] = {
407254,
},
["[DNT] Enable Rushing Darkness"] = {
407265,
},
["[DNT] Carrying Red Egg"] = {
407266,
},
["[DNT] Cancel Carrying Red Egg"] = {
407267,
},
["[DNT] Carrying Ruby Hatchling"] = {
407268,
},
["Event if LQ07 Q06 Ready to Turn in [DNT]"] = {
407269,
},
["[DNT] Cancel Carrying Red Egg + Summon"] = {
407270,
},
["[DNT] Carrying Bronze Egg"] = {
407271,
},
["[DNT] Carrying Green Egg"] = {
407272,
},
["[DNT] Carrying Blue Egg"] = {
407273,
},
["[DNT] Cancel Carrying Bronze Egg"] = {
407274,
},
["Amistoso con Bahía del Botín"] = {
407275,
},
["[DNT] Cancel Carrying Green Egg"] = {
407276,
},
["[DNT] Cancel Carrying Blue Egg"] = {
407277,
},
["[DNT] Carrying Bronze Hatchling"] = {
407278,
},
["[DNT] Carrying Emerald Hatchling"] = {
407279,
},
["[DNT] Carrying Azure Hatchling"] = {
407280,
},
["[DNT] Cancel Carrying Bronze Egg + Summon"] = {
407281,
},
["[DNT] Cancel Carrying Green Egg + Summon"] = {
407282,
},
["[DNT] Cancel Carrying Blue Egg + Summon"] = {
407283,
},
["[DNT] Garrison: Fix-Up Script"] = {
407286,
},
["Abanico de cuchillos salvajes"] = {
407289,
},
["Explosión de llamas de las sombras"] = {
407290,
},
["Wrathion Walkaway - Kill Credit"] = {
407291,
},
["Arrebato tenebroso"] = {
407292,
},
["Leave Vehicle Ping Summons [DNT]"] = {
407301,
},
["Explosión infundida"] = {
407302,
},
["Cosmetic - Void Elemental Spawn [DNT]"] = {
407305,
},
["Caparazón de metralla"] = {
407316,
407317,
},
["Erizo refulgente de Zaralek"] = {
407319,
},
["[DNT] Pressure Plate Activated"] = {
407322,
},
["Polvo refulgente de Zaralek"] = {
407326,
},
["Polvo estupidizante"] = {
407331,
407332,
},
["[DNT] Push Loot Key"] = {
407342,
409017,
},
["[DNT] Fenris Isle"] = {
407344,
},
["[DNT] 2 Current Bounces"] = {
407353,
},
["Pisotear garramagma bebé"] = {
407355,
},
["Aura de garramagma bebé"] = {
407356,
},
["Stasis [DNT]"] = {
407358,
},
["[DNT] Update"] = {
407360,
407727,
418111,
421584,
},
["S2 - Earth Portal 1 - Open"] = {
407361,
},
["S3 - Fire Portal 1 - Open"] = {
407362,
},
["S3 - Fire Portal 2 - Open"] = {
407363,
},
["Remanente errático"] = {
407364,
},
["S3 - Fire Portal 3 - Open"] = {
407365,
},
["Arrodillarse"] = {
407366,
},
["[DNT] Debug Nelth Phase"] = {
407374,
},
["Kill Credit: Shield 1 [DNT]"] = {
407375,
},
["Conversación con Voraxian"] = {
407376,
407384,
407386,
407387,
},
["Kill Credit: Shield 2 [DNT]"] = {
407377,
},
["Viaje tormentoso"] = {
407378,
},
["Invocar forestal"] = {
407380,
407383,
},
["Viaje ígneo"] = {
407381,
},
["Fin del Kosh'harg"] = {
407382,
},
["Viaje terráneo"] = {
407385,
},
["Destroy Quest Item: Renown 11 (Forbidden Reach)"] = {
407388,
},
["Cataloger's Camera [DNT]"] = {
407392,
},
["[DNT] Kite Piece Invis"] = {
407394,
},
["[DNT]Trigger Cinnam to Walk"] = {
407397,
},
["Conjunto: Atavío de diplomático olanato"] = {
407401,
},
["[DNT] Slow 60%"] = {
407403,
},
["[DNT] Ping Kite Piece 001"] = {
407407,
},
["[DNT] Ping Kite Piece 002"] = {
407408,
},
["[DNT] Ping Kite Piece 003"] = {
407409,
},
["Herramienta de minería titánica"] = {
407410,
},
["[DNT] Ping Kite Piece 004"] = {
407411,
},
["Tarjeta de control titánica"] = {
407418,
},
["Temblor rodante"] = {
407420,
},
["Descomposición de rocas"] = {
407422,
},
["[DNT] 3 Current Bounces"] = {
407427,
},
["Potenciada"] = {
407429,
},
["Cascarascuas inestable"] = {
407431,
},
["Atenuación de fuego"] = {
407434,
},
["[DNT] 4 Current Bounces"] = {
407439,
},
["Anillos de vinculación"] = {
407440,
},
["Left [DNT]"] = {
407443,
},
["Center [DNT]"] = {
407444,
},
["Right [DNT]"] = {
407445,
},
["Cascarascuas templada"] = {
407446,
},
["Honeypelt Hold Out Bait - Cosmetic"] = {
407447,
},
["Remove Visual [DNT]"] = {
407449,
},
["Tomando el cebo intenso"] = {
407451,
},
["[DNT] Award Credit 2"] = {
407454,
},
["[DNT] Ping Emberthal 5"] = {
407456,
},
["Q07a - Relic Name Override"] = {
407458,
},
["Q07a - Relic 1 - Kill Credit"] = {
407459,
},
["Q07a - Relic 2 - Kill Credit"] = {
407460,
},
["Q07a - Relic 3 - Kill Credit"] = {
407461,
},
["Water Wieldin' Inhibit [DNT]"] = {
407462,
},
["(DNT) Breadcrumb Blocker"] = {
407463,
},
["Horrores espectrales"] = {
407469,
},
["Ojo de la mente"] = {
407470,
},
["Titan Vault Personal Phase 2"] = {
407473,
},
["Despawn Personal Phase 2"] = {
407474,
},
["Golpe de templario"] = {
407480,
444722,
1260091,
},
["[DND] Fade To Black and Teleport to Caldera"] = {
407482,
},
["Mochila explosiva"] = {
407483,
407695,
},
["Perky Amberfur Pup: Target Selector [DNT]"] = {
407484,
},
["Obnoxious Assault [DNT]"] = {
407485,
},
["[DNT] Unlock"] = {
407489,
410846,
463756,
},
["Ataque de cachorro"] = {
407490,
},
["Roland"] = {
407492,
},
["[DNT] Lock Chest"] = {
407494,
},
["[DNT] Complete Tutorial"] = {
407495,
},
["[DNT] Periodic Say Random"] = {
407498,
},
["Enterrando a un shikaar caído"] = {
407500,
},
["Disruption [DNT]"] = {
407506,
},
["Recoger una muestra de mena curiosa."] = {
407510,
411213,
411214,
},
["Liberación de calor"] = {
407512,
},
["Complete and Reset [DNT]"] = {
407513,
},
["Descarga de pieza"] = {
407518,
407520,
407525,
407526,
},
["Llevar una pieza titánica"] = {
407519,
411176,
},
["Enfoque de clamafuegos"] = {
407523,
407524,
407536,
},
["Desplegar planeador"] = {
407527,
},
["Q05 - Finish Scenario - Kill Credit"] = {
407532,
},
["Party's Over [ DNT]"] = {
407533,
},
["Transición de escenario - 2 - EeTR"] = {
407534,
},
["Desplegar Zapadores goblin"] = {
407535,
407592,
},
["Explosión de clamafuegos"] = {
407537,
},
["[DNT] Mushrooms in Box Visual 1"] = {
407541,
},
["[DNT] Mushrooms in Box Visual 2"] = {
407557,
},
["[DNT] Mushrooms in Box Visual 3"] = {
407558,
},
["[DNT] Mushrooms in Box Visual 4"] = {
407559,
},
["[DNT] Mushrooms in Box Visual 5"] = {
407560,
},
["[DNT] Mushrooms in Box Visual 6"] = {
407561,
},
["Centella astral"] = {
407562,
407564,
407576,
},
["Rivalidad potenciada"] = {
407563,
407567,
},
["[DNT] Mushrooms in Box Visual 7"] = {
407565,
},
["Corriente llameante"] = {
407573,
407577,
407579,
407586,
465954,
465956,
466556,
466559,
},
["[DNT] Fenris Keep"] = {
407574,
},
["Local to 0 [DNT]"] = {
407578,
},
["Salto de sombra de Lilian"] = {
407583,
},
["Llamas amontonadas"] = {
407589,
},
["[DNT]Scent Trail 1 Area Fill"] = {
407598,
},
["Marco magmaforjado"] = {
407600,
},
["Finish Niffen Cave Dive Tutorial [DNT]"] = {
407603,
},
["Pressure Plate Niffen Cave Dive Tutorial Kill Credit [DNT]"] = {
407604,
},
["Convergencia de las sombras"] = {
407605,
407611,
407640,
},
["Lava espumosa"] = {
407606,
407607,
407609,
407622,
407629,
407633,
411825,
},
["Transferencia maligna"] = {
407612,
407616,
407623,
407630,
407637,
407825,
407826,
407830,
407860,
407923,
408355,
413416,
413422,
413454,
413457,
413463,
413466,
413468,
413469,
413471,
413472,
413535,
413537,
413543,
413614,
413615,
415085,
415097,
415099,
415106,
415108,
415109,
415114,
415116,
415118,
415120,
415121,
415122,
415123,
415124,
415125,
415126,
415127,
415139,
415576,
420247,
420249,
420258,
},
["Cave C Avoidance [DNT]"] = {
407625,
},
["Vuelo libre"] = {
407638,
},
["[DNT] Drummer Cosmetic Aura"] = {
407639,
},
["Cólera de Djaruun"] = {
407641,
},
["[DNT] Despawn Boss Time"] = {
407645,
1279736,
1280887,
},
["[DNT] Boss Time"] = {
407646,
1279732,
},
["Prerrogativa del zapador"] = {
407651,
419639,
},
["Propagar espora"] = {
407659,
},
["[DNT] Myrrit Vehicle Test"] = {
407660,
},
["Phase 1 Detector"] = {
407661,
},
["Aguas letales"] = {
407663,
407710,
407712,
407721,
},
["Phase 2 Detector"] = {
407664,
},
["Overload - Metamorphic (DNT)"] = {
407670,
},
["Earth Circle [DNT]"] = {
407671,
},
["Fire Circle [DNT]"] = {
407672,
},
["[DNT] Maintain Placed Myrrit"] = {
407674,
},
["Infusión de lava"] = {
407678,
407692,
428472,
428473,
428589,
},
["Infusión de tierra"] = {
407679,
407693,
},
["[DNT] Sniff Highlight"] = {
407683,
},
["[DNT] Cancel Sniff Highlight"] = {
407685,
},
["Wave 1 Complete [DNT]"] = {
407686,
},
["(DNT) Player's a Friendly"] = {
407687,
},
["(DNT) Cosmetic Ready2H"] = {
407688,
},
["Wave 2 Complete [DNT]"] = {
407689,
},
["Wave 3 Complete [DNT]"] = {
407690,
},
["Wave 4 Complete [DNT]"] = {
407691,
},
["Channeling Fire [DNT]"] = {
407694,
419625,
421071,
421472,
422247,
428426,
},
["Channeling Earth [DNT]"] = {
407696,
},
["¡Kabum!"] = {
407701,
407715,
407838,
407839,
448666,
448681,
},
["Parcialmente invocado"] = {
407702,
},
["Pellejo ígneo"] = {
407704,
407768,
407770,
},
["Bajo la protección de Aberrus"] = {
407707,
},
["[DNT]Aurantia Guardian Summon"] = {
407709,
},
["[DNT]Aurantia Guardian Maintain Aura"] = {
407711,
},
["Llevando un fragmento de pilar"] = {
407723,
408200,
408289,
},
["Earth Incomplete [DNT]"] = {
407724,
},
["Fire Incomplete [DNT]"] = {
407725,
},
["[DNT]Aurantia Pre Guardian Conversation"] = {
407726,
},
["Sombra separada"] = {
407728,
407842,
1244302,
1244303,
},
["Caída de fragmento de pilar"] = {
407729,
408292,
},
["Caída de piedra de altar"] = {
407730,
408189,
},
["Selecciona un jefe djaradin"] = {
407732,
},
["Olorvisión"] = {
407740,
415024,
},
["[DNT] Flag Niffen Cave Account Tracking"] = {
407744,
},
["talk to olaf credit [ DNT]"] = {
407746,
},
["Restauración de pilar"] = {
407747,
},
["Wave End Generate Event [DNT]"] = {
407748,
},
["Lamer cristales"] = {
407749,
},
["Selecciona a Vakan para energizarlo."] = {
407752,
},
["[DNT] Start rando convo"] = {
407753,
},
["Usando"] = {
407754,
457472,
},
["Selecciona a Gholna para energizarla."] = {
407759,
},
["Baleog Found credit [ DNT]"] = {
407761,
},
["Baleog Poked credit [DNT]"] = {
407762,
},
["Furia de la caldera"] = {
407763,
},
["Feeding [DNT]"] = {
407764,
},
["Shadowflame RP bolt dummy aura [DNT]"] = {
407766,
413600,
},
["Finish [DNT]"] = {
407769,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["(DNT) Fire Ballista A"] = {
407781,
},
["Fyrakk Laughing Head"] = {
407785,
},
["Muro de hechizos"] = {
407789,
},
["Separar sombra"] = {
407790,
407793,
},
["Rabieta llameante"] = {
407795,
407879,
407911,
411843,
},
["(DNT) Fire Ballista B"] = {
407807,
},
["(DNT) Fire Ballista C"] = {
407809,
},
["(DNT) Fire Ballista D"] = {
407810,
},
["Pupilo de Alexstrasza"] = {
407814,
},
["Baluarte fundido"] = {
407815,
407818,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Dar el visto bueno"] = {
407827,
},
["Q06a - Spot 1 All Clear"] = {
407828,
},
["Q06a - Spot 2 All Clear"] = {
407829,
},
["Q06a - Spot 1 - Mob Ping"] = {
407833,
},
["Q06a - Spot 2 - Mob Ping"] = {
407834,
},
["(DNT) Start Conversation (Ebyssian Start)"] = {
407843,
},
["Wake up! [ DNT]"] = {
407844,
},
["Rededicando"] = {
407846,
},
["[DNT] Instant Cooldowns"] = {
407849,
},
["¡Inspirado!"] = {
407850,
427578,
1264976,
},
["Channel: Carry Beastling [DNT]"] = {
407859,
},
["Roca de tierra"] = {
407865,
407868,
},
["Planear el futuro"] = {
407866,
420358,
},
["Anacronismo"] = {
407869,
},
["Atracción de los kóbolds"] = {
407871,
407873,
},
["Picture Taken [ DNT]"] = {
407872,
},
["talk to Eric credit [ DNT]"] = {
407875,
},
["Eric Found credit [ DNT]"] = {
407877,
},
["Tracker Aura [DNT]"] = {
407882,
},
["Success Ping + KC [DNT]"] = {
407883,
},
["Sound [DNT]"] = {
407885,
407889,
407934,
},
["Cámara de Eric"] = {
407886,
407887,
407901,
},
["Rocas de drogbar"] = {
407895,
407896,
},
["[DNT]Effie Clues Kill Credit"] = {
407898,
},
["Piedras de drogbar"] = {
407903,
407904,
407907,
},
["[DEP]"] = {
407905,
},
["¡Entrega!"] = {
407908,
407910,
474768,
},
["[DNT]Cancel Aurantia Guardian"] = {
407909,
},
["Poderío de los drogbar"] = {
407913,
407914,
407939,
},
["Caos de kóbolds"] = {
407916,
},
["Destrucción de ébano"] = {
407917,
408270,
408420,
},
["Liama"] = {
407918,
},
["Realidad hendida"] = {
407919,
411575,
},
["Ambare"] = {
407921,
},
["Whelpling Shadowflame Crest Fragment Acquisition Kill Credit [DNT]"] = {
407922,
},
["Reflujo"] = {
407924,
1271740,
},
["Croacito azur"] = {
407926,
},
["[DNT] Kiln Tempering"] = {
407928,
},
["Croacito esmeralda"] = {
407930,
},
["Annuna"] = {
407932,
414181,
},
["Croacito carmesí"] = {
407933,
},
["Croacito bronce"] = {
407935,
},
["(DNT) Kill Credit - Dragon Nests Cage Opened"] = {
407941,
},
["Enter Prototype (DNT)"] = {
407943,
},
["Lechuga"] = {
407946,
},
["Cohetes de llama de las sombras"] = {
407949,
408011,
454750,
},
["Byrn"] = {
407955,
},
["Barra de pociones"] = {
407970,
407971,
},
["Materiales coalescentes"] = {
407974,
},
["[DNT] Key in Mouth Visual"] = {
407976,
},
["Vientos necróticos"] = {
407978,
407996,
408003,
408006,
408007,
408008,
415254,
415259,
},
["Tierra hendida"] = {
407979,
407980,
407990,
},
["[DNT] Enable Ebon Destruction"] = {
407981,
},
["Lava caliente"] = {
407982,
},
["[DNT] Enable Sunder Shadow"] = {
407985,
},
["Krolusko perturbado"] = {
407987,
},
["Polvolilla perturbada"] = {
407997,
},
["Alaesquisto perturbado"] = {
407998,
},
["Statue Check [DNT]"] = {
407999,
},
["Fragmentos contaminados"] = {
408000,
},
["Piedritas contaminadas"] = {
408001,
},
["Locus tectónico"] = {
408002,
},
["Desfasaje de impulso"] = {
408004,
408005,
},
["Burning Eyes [DNT]"] = {
408012,
},
["Explosión de cohetes de llama de las sombras"] = {
408015,
},
["Burning Breath [DNT]"] = {
408016,
},
["Insecto escurridizo de jade"] = {
408023,
},
["Necroescarcha"] = {
408026,
408029,
408038,
408044,
408051,
408084,
413605,
415448,
},
["Lord Stantley"] = {
408027,
},
["Langostrok salvaje"] = {
408032,
},
["[DNT]Final Aurantia Move Spell"] = {
408033,
},
["Cheddar"] = {
408036,
},
["[DNT] Talking Head Conversation Step 2b"] = {
408037,
},
["Langostrok devorador"] = {
408039,
},
["[DNT] Talking Head Conversation Step 11"] = {
408040,
},
["[DNT] Talking Head Conversation Step 13"] = {
408041,
},
["Sombras debilitantes"] = {
408042,
},
["Extraída recientemente"] = {
408045,
},
["Recogiendo veneno"] = {
408046,
408066,
},
["Rondador abismal"] = {
408048,
},
["Artilugio: Cohetes de llama de las sombras"] = {
408052,
},
["Q07b - Bait Placed"] = {
408053,
},
["Colocando cebo intenso"] = {
408056,
},
["Q07b - Boss' Credit Catch Up"] = {
408057,
},
["Fixate [DNT]"] = {
408058,
},
["[DNT] Complete Treasure Mouse 1"] = {
408059,
},
["Obrero djaradin"] = {
408060,
408159,
408178,
408179,
},
["[DNT] Update Interactions"] = {
408061,
420198,
420208,
420209,
421238,
421270,
421500,
421730,
421742,
421743,
421786,
421802,
421822,
421824,
421874,
421895,
422317,
423589,
424244,
424245,
424246,
429044,
458742,
1320809,
},
["Rondador quijaforte"] = {
408062,
},
["[DNT] Complete Treasure Mouse 2"] = {
408065,
},
["Puño de mejores bruls para siempre"] = {
408067,
408231,
},
["[DNT] Complete Treasure Mouse 3"] = {
408068,
},
["[DNT] Complete Treasure Mouse 4"] = {
408069,
},
["Fervor de cambiaformas"] = {
408071,
},
["[DNT] Burrow Highlight"] = {
408074,
},
["[DNT] Cancel Burrow Highlight"] = {
408075,
},
["[DNT] Place Highlight"] = {
408077,
},
["[DNT] Cancel Place Highlight"] = {
408078,
},
["Paulie"] = {
408081,
},
["Burner Interact Blocked [DNT]"] = {
408082,
},
["Coalescencia de llama de las sombras"] = {
408085,
},
["Tomar llave de baúl"] = {
408086,
},
["Palabras debilitantes"] = {
408087,
},
["Rango"] = {
408088,
},
["Enfermedad debilitante"] = {
408089,
},
["Enjambre debilitante"] = {
408090,
},
["Fuego desencadenado"] = {
408094,
},
["[DNT] Apply Area Trigger"] = {
408098,
408174,
408369,
408841,
409068,
409102,
409117,
409120,
409123,
409133,
409135,
409138,
409140,
409142,
409143,
409144,
409145,
409150,
409151,
409153,
409154,
418434,
418546,
420590,
424977,
432668,
436804,
437225,
},
["Comenzar prueba de ritual"] = {
408099,
},
["Miloh"] = {
408100,
},
["Aura rodante"] = {
408101,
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
["Aberrus Entrance RP Conversation Scene 7"] = {
408111,
},
["Aberrus Entrance RP Conversation Scene 8"] = {
408112,
},
["Aberrus Entrance RP Conversation Scene 9"] = {
408113,
},
["[DNT] Inside Bubble Limiter"] = {
408114,
},
["Play Incense Music [DNT]"] = {
408115,
},
["Aberrus Entrance RP Conversation Scene 10"] = {
408116,
},
["Justicia caótica"] = {
408123,
},
["Cancel Fixate [DNT]"] = {
408125,
},
["Arcano caótico"] = {
408126,
},
["Furia dracónica caótica"] = {
408127,
},
["Furia caótica"] = {
408128,
},
["Jerrie"] = {
408130,
},
["Velo rasgado"] = {
408131,
410822,
},
["[DNT]Aura for POI Blob Condition A Bitter Pill to Swallow"] = {
408137,
},
["[DNT]Cancel Dead Swallow Aura"] = {
408138,
},
["Aliento pestilente incinerador"] = {
408139,
408140,
408141,
408177,
413596,
413616,
},
["Mostrar músculos"] = {
408143,
},
["[DNT] Crystal Visual"] = {
408145,
466156,
},
["Fusión infernal"] = {
408147,
},
["[DNT] Revert Tutorial status"] = {
408148,
},
["Diamaracol"] = {
408150,
},
["Aberrus Entrance RP Conversation Scene 11"] = {
408152,
},
["Timidín"] = {
408153,
},
["Aberrus Entrance RP Conversation Scene 13"] = {
408154,
},
["07b - final credit"] = {
408155,
408156,
},
["Timador"] = {
408158,
},
["Aberrus Entrance RP Conversation Scene 14"] = {
408162,
},
["Rosaracol"] = {
408163,
},
["Aberrus Entrance RP Conversation Scene 15"] = {
408164,
},
["Brulee"] = {
408165,
},
["Aberrus Entrance RP Conversation Scene 16"] = {
408166,
},
["[DNT] Snail Mount Speed 100"] = {
408168,
},
["Aberrus Entrance RP Conversation Scene 17"] = {
408170,
},
["Crisis existencial"] = {
408172,
},
["[DNT] Fight Credit"] = {
408175,
},
["[DNT] Cataloging Run Starting Point"] = {
408176,
},
["Burbuja de sulfuro"] = {
408180,
},
["Q06a - Stop Spot 3 Conversation"] = {
408181,
},
["Erupción convergente"] = {
408182,
408190,
408193,
408215,
408219,
408225,
},
["Helpful Elemental - Summon [DNT]"] = {
408185,
417372,
417996,
422453,
},
["Helpful Elemental - Maintain[DNT]"] = {
408186,
417373,
417997,
422454,
},
["Piedritas perturbadas"] = {
408187,
},
["Llevando una piedra resiliente"] = {
408188,
408192,
408300,
408301,
},
["Elemental enfurecido"] = {
408195,
408196,
408197,
},
["Restauración de altar"] = {
408198,
},
["Ping Clones [DNT]"] = {
408199,
},
["Piel agostada"] = {
408204,
},
["Aberrus Entrance RP Conversation Scene 18"] = {
408205,
},
["Aberrus Entrance RP Conversation Scene 19"] = {
408206,
},
["Aberrus Entrance RP Conversation Scene 20"] = {
408207,
},
["Aberrus Entrance RP Conversation Scene 21"] = {
408208,
},
["Aberrus Entrance RP Conversation Scene 22"] = {
408209,
},
["Aberrus Entrance RP Conversation Scene 23"] = {
408210,
},
["Aberrus Entrance RP Conversation Scene 25"] = {
408211,
},
["Aberrus Entrance RP Conversation Scene 26"] = {
408212,
},
["Aberrus Entrance RP Conversation Scene 27"] = {
408213,
},
["Aberrus Entrance RP Conversation Scene 28"] = {
408214,
},
["Destrucción convergente"] = {
408216,
},
["Remove DoTs"] = {
408217,
416134,
416136,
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
["Orbe convergente"] = {
408224,
},
["10GFX_VoidCosmic_Shader"] = {
408232,
},
["Otorgar piedra weyrn"] = {
408233,
410318,
410334,
410502,
410504,
410508,
410513,
},
["Activar piedra weyrn"] = {
408234,
},
["[DNT] Test Sound Infinite Dragon Channel Beam"] = {
408235,
},
["[DNT] Test Sound Infinite Dragon Nova Heavy"] = {
408237,
},
["[DNT] Totem Visual 2"] = {
408238,
},
["[DNT] Test Sound Infinite Dragon Channel Omni"] = {
408243,
},
["Portal Cosmetic (5 sec duration)"] = {
408244,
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
["Demonios dominantes"] = {
408256,
},
["Salverun"] = {
408257,
411721,
411722,
},
["Elementales dominantes"] = {
408259,
},
["Técnica dominante"] = {
408260,
},
["Bestias dominantes"] = {
408262,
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
["[DNT] Blue Crystal Visual"] = {
408274,
},
["Contrato: Olfatopos de Loamm"] = {
408278,
409664,
409665,
409666,
},
["Guardian Transition [DNT]"] = {
408280,
408286,
408295,
408348,
408349,
408350,
408351,
408362,
408363,
408364,
408365,
413213,
413215,
413217,
413234,
413235,
419313,
419314,
419316,
424239,
424240,
424242,
},
["Aleación ensombrecida"] = {
408282,
},
["Aniquilador arrasador ensombrecido"] = {
408283,
408711,
408753,
411024,
411594,
},
["[DNT] Water Bubble Channel Omni"] = {
408287,
},
["Broche de acero ensombrecido"] = {
408288,
409669,
409671,
409672,
},
["[DNT] Spawn Cosmetic Aura"] = {
408293,
439188,
},
["Revolviendo..."] = {
408294,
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
["Burning Ice Water Visual"] = {
408315,
},
["Venda de combate infundida con esporas"] = {
408316,
},
["Polilla lagrimal"] = {
408317,
},
["Esporicapa ondulante"] = {
408318,
408391,
410230,
410231,
410232,
410233,
415571,
426944,
428427,
},
["[DNT] Yellow Crystal Visual"] = {
408320,
},
["Línea temporal sagrada"] = {
408321,
},
["[DNT] Send Yellow Crystal"] = {
408322,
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
410227,
410228,
},
["Retroceso de hora de dormir"] = {
408327,
},
["Senega"] = {
408328,
},
["Axel"] = {
408330,
},
["Ping Passenger 2 [DNT]"] = {
408331,
},
["Kromos"] = {
408332,
},
["[DNT] Yellow Beam"] = {
408333,
},
["[DNT] Blue Beam"] = {
408334,
},
["[DNT] Encasing Crystal Shatter"] = {
408338,
},
["Sombras del depredador"] = {
408340,
},
["Able To Roll Aura"] = {
408346,
},
["Fuerza vampírica"] = {
408356,
},
["[DNT] Marron sent home"] = {
408357,
},
["[DNT] Web Attachment"] = {
408366,
},
["Corazón infernal"] = {
408367,
408370,
408372,
408373,
425388,
425390,
},
["Furia de la vermis de escarcha"] = {
408368,
},
["Teletransporte: La Cumbre del Vórtice"] = {
408371,
},
["Disfraz aromático demorado"] = {
408374,
},
["Infligidor de fatalidad"] = {
408377,
},
["Previsualización de cono de fuego"] = {
408378,
},
["En lugar para el ritual"] = {
408380,
},
["Cubierto de cristales"] = {
408381,
},
["Misil de ritual"] = {
408382,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
408764,
408772,
408774,
},
["Estatuilla del poder presagiado"] = {
408397,
},
["Figurilla de la tormenta inminente"] = {
408398,
},
["Cronotransportación"] = {
408401,
408402,
408405,
408406,
413860,
},
["[DNT] Summon Grummle Packer"] = {
408404,
},
["[DNT] Delay"] = {
408407,
421642,
1296187,
},
["Potenciación de traslación"] = {
408408,
},
["Colocar piedra ígnea"] = {
408410,
},
["Practicar"] = {
408413,
},
["Aceleración arcana"] = {
408415,
},
["Restauración acelerada"] = {
408416,
},
["Restauración de santuario"] = {
408417,
},
["Alert Security [DNT]"] = {
408418,
},
["Viento de la naturaleza"] = {
408421,
},
["Nube de brillo"] = {
408445,
408463,
},
["Tótem de sanación iskaareño"] = {
408450,
408451,
},
["¡Brillo!"] = {
408460,
},
["[DNT] Glimmerfish Trigger Area"] = {
408465,
412007,
412008,
},
["Ladronzuelo olfatopo"] = {
408467,
},
["Depredador revelado"] = {
408468,
411344,
},
["[DNT] Summon Yak Hide Stitcher"] = {
408489,
},
["Jump Forward [DNT]"] = {
408497,
},
["Mrrrgly Clrrrve"] = {
408499,
408502,
},
["[DNT] Summon Grummle Tanner"] = {
408500,
},
["Regeneración furiosa"] = {
408504,
},
["Supercalor"] = {
408509,
},
["Tótem de Minaoro"] = {
408512,
465080,
465101,
465182,
},
["Delicadeza del forestal"] = {
408518,
408579,
},
["[DNT] Water Float"] = {
408520,
},
["Guardián indomable"] = {
408522,
},
["Llamado al agua"] = {
408526,
},
["Patroclosa Ending Ping [DNT]"] = {
408529,
},
["[DNT]General Trigger Periodic"] = {
408545,
},
["Florecimiento tenaz"] = {
408546,
},
["Fragmentizo brillante"] = {
408547,
408564,
408565,
},
["Take Item (DNT)"] = {
408548,
408549,
420900,
420902,
420903,
},
["Estrangulación"] = {
408553,
408555,
408779,
},
["[DNT] Unstable Essence"] = {
408560,
},
["[DNT] Teleport for Vault failsafe"] = {
408561,
},
["Llevar carne"] = {
408563,
},
["[DNT]Stun"] = {
408566,
},
["[DNT] Add Vehicle"] = {
408569,
},
["Infusión floreciente"] = {
408571,
},
["Fogata de solsticio de verano"] = {
408573,
},
["Anillo de rescate"] = {
408580,
408814,
409286,
413395,
},
["Puntos de desafío"] = {
408590,
},
["Step 4 Combat Critical  (DNT)"] = {
408594,
},
["Combina fragmentos de dracotista"] = {
408595,
},
["Teletransporte a la llama de las sombras viviente"] = {
408596,
},
["Time of Day (DNT)"] = {
408597,
},
["Teletransporte a la Evolución de los dracthyr"] = {
408598,
},
["Teletransporte a la Invasión zaqali."] = {
408599,
},
["Teletransporte a Rashok"] = {
408600,
},
["Teletransporte a Zskarn"] = {
408601,
},
["Teletransporte a Magmorax"] = {
408602,
},
["Teletransporte a Neltharion"] = {
408603,
},
["Teletransporte al dracomandante Sarkareth"] = {
408604,
},
["Explosión de llamas vivas"] = {
408605,
},
["10.1 Underground - Campaign - Ch 6 - Wrathion Seated COSMETIC (SMART)"] = {
408606,
},
["Globo sondaluz"] = {
408607,
408984,
},
["Fragmento de cristal volátil"] = {
408609,
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
},
["Placa de rocaazote sólida"] = {
408612,
},
["Participante del desafío"] = {
408615,
},
["10.1 Underground - Campaign - Ch 6 - Sabellian Seated COSMETIC (SMART)"] = {
408617,
},
["[DNT] Spawn Credit Trigger"] = {
408618,
411999,
},
["Péndola de cristalespín fracturada"] = {
408625,
408903,
},
["Vientos de vida"] = {
408626,
},
["Alaesquisto ígneo"] = {
408627,
},
["Water Nova [DNT]"] = {
408628,
},
["[DNT] Whelp Dash"] = {
408629,
408759,
},
["[DNT] Test Sound Shadowflame Bolt"] = {
408630,
408720,
408721,
},
["Talismán de magma dracoforjado"] = {
408631,
409096,
},
["Atadura esmeralda"] = {
408632,
},
["Fallas temporales"] = {
408633,
},
["Regresar a la Reserva"] = {
408634,
},
["-"] = {
408638,
},
["Brasa del crepúsculo agitada"] = {
408641,
408644,
409067,
},
["Able To Boost Aura"] = {
408642,
},
["El Conciliador"] = {
408645,
},
["(DNT) Stun, No Casting, No Fall Dmg"] = {
408646,
1312169,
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
["Levantamiento de rocas"] = {
408656,
},
["Q06a - Spot 3 - Despawn Clones"] = {
408657,
},
["Able To Drift Aura"] = {
408658,
},
["Ride Aura Seat 1 - For Wrathion"] = {
408662,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["Ascuas carbonizadas"] = {
408665,
},
["Ride Aura Seat 1 - For Sabellian"] = {
408666,
},
["[DNT] Flag Remaining NPE Tutorial Complete"] = {
408669,
},
["Q07b - Start, Spawn Bait"] = {
408672,
},
["Calefacción"] = {
408673,
408674,
},
["Guardia de hierro"] = {
408676,
408677,
},
["Drop Chest [DNT]"] = {
408679,
},
["Minor Find - Bunny Visual [DNT]"] = {
408704,
},
["[DNT] Barrier"] = {
408705,
1314278,
1314279,
},
["[DNT] Channel to Artifact Bunny"] = {
408706,
},
["Fire Missiles to Shadowflame Vial [DNT]"] = {
408707,
408708,
},
["[DNT] Points Full Ping"] = {
408709,
411989,
},
["Pisotón de brul"] = {
408710,
},
["Llamas astilladas"] = {
408712,
408713,
408714,
},
["Sombra astillada"] = {
408715,
408716,
408717,
},
["[DNT] Open Treasure Chest"] = {
408722,
408733,
411563,
},
["Q07b - Placed Bait Invis Aura"] = {
408723,
},
["[DNT] Test Sound Shadowflame Channel Omni"] = {
408724,
},
["[DNT] Test Sound Shadowflame Nova Heavy"] = {
408725,
},
["[DNT] Test Sound Shadowflame Channel Beam"] = {
408726,
},
["[DNT] Test Sound Shadowlava Channel Beam"] = {
408727,
},
["[DNT] Test Sound Shadowlava Nova Heavy"] = {
408728,
},
["[DNT] Test Sound Shadowlava Channel Omni"] = {
408729,
},
["[DNT] Test Sound Shadowlava Bolt"] = {
408731,
408732,
408734,
},
["Recogiendo papel"] = {
408735,
},
["Furia hirviente"] = {
408737,
408757,
},
["¿Por qué saltarías desde aquí?"] = {
408739,
408741,
},
["Paradoja"] = {
408742,
413564,
414916,
417543,
417792,
},
["Fisura de la llama de las sombras"] = {
408743,
409223,
},
["Arqueólogo asistente"] = {
408745,
415914,
417676,
422161,
422694,
},
["Update Phases / Zone Auras - Nearby Units"] = {
408748,
},
["Mrrrgle Shrrlt"] = {
408749,
},
["Potencial bullente"] = {
408754,
},
["[DNT] Ignara Teleport to Kagni"] = {
408756,
},
["Vuelo Carmesí"] = {
408760,
},
["Agotamiento rubí"] = {
408761,
},
["Tótem volcánico"] = {
408767,
408786,
1228141,
1228162,
1230340,
1242036,
1262041,
},
["Destello de inspiración"] = {
408770,
408773,
},
["Escorpiones subterráneos"] = {
408771,
408803,
408810,
},
["Carga de ignición"] = {
408775,
},
["Dejar de mirar"] = {
408780,
},
["Q09/Q10 - Exit Clones - Event"] = {
408781,
},
["Ashkandur, Caída de la Hermandad"] = {
408790,
408791,
},
["Scareloc Viz Aura [DNT]"] = {
408792,
},
["Tentempiés de caracol"] = {
408794,
},
["[DNT] Sarkareth's Oathbinder"] = {
408796,
},
["¡Caracol relleno!"] = {
408797,
415048,
},
["Pulso de lava"] = {
408798,
408799,
},
["[DNT] Channel to Totem"] = {
408812,
},
["Djaruun, el pilar de la llama ancestral"] = {
408815,
408832,
408836,
},
["Scareloc Trigger [DNT]"] = {
408816,
},
["Tunneling Rockborer [DNT]"] = {
408823,
408826,
},
["Montar palanquín"] = {
408827,
},
["[DNT] Near Spores"] = {
408829,
},
["Colisión subterránea"] = {
408830,
},
["[DNT] Summon Glowspore"] = {
408837,
},
["Niebla de maná de Niebli"] = {
408842,
},
["Cosmetic RP"] = {
408843,
412141,
412142,
412143,
412144,
412145,
412203,
412204,
412243,
412481,
412696,
412728,
412883,
},
["[DNT] Summon Drums"] = {
408844,
},
["[DNT] Spore Loc Kill Credit"] = {
408845,
},
["Q11 - Cancel Spells"] = {
408846,
},
["Polen fúngico"] = {
408847,
408848,
},
["Marcar controlador NO ME USES"] = {
408849,
},
["Create Artifact Loot [DNT]"] = {
408852,
433090,
433091,
},
["Fe absoluta"] = {
408853,
410183,
},
["Create Red Herring loot [DNT]"] = {
408854,
},
["Shadow Missiles to Shadowflame Vial [DNT]"] = {
408859,
408860,
},
["Fire to Shadowflame Vial Missiles [DNT]"] = {
408861,
408862,
408863,
},
["Shadow to Shadowflame Vial Missiles [DNT]"] = {
408864,
408865,
408866,
},
["Estación de colación"] = {
408867,
408868,
408943,
},
["Escaneando..."] = {
408869,
},
["Voraxian Ping (DNT)"] = {
408870,
},
["[DNT] Aberrus - Sound Reducer - Sconce/Tank Volume Reduction"] = {
408871,
},
["Potenciación estimulante"] = {
408872,
},
["Misiones de mundo en la Caverna Zaralek"] = {
408876,
},
["Muestra de tejido"] = {
408886,
},
["Esterilización"] = {
408900,
},
["Llama de conmoción"] = {
408901,
408904,
},
["[DNT] Drums Visual"] = {
408902,
},
["[DNT] Cast Summon Drums"] = {
408905,
},
["Montar la diligencia del señor Sombra"] = {
408907,
409565,
},
["[DNT] Hold Potion"] = {
408908,
},
["[DNT] Excavation All Cooldown"] = {
408909,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Cebo de magma ancestral"] = {
408912,
408913,
408919,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["Cebo de magma"] = {
408915,
},
["Tocar tambores de cuero feral"] = {
408918,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["Llamas gemelas"] = {
408923,
408927,
409647,
409648,
},
["[DNT] Reverse Cast Ride Seat 1 - Wrathion"] = {
408925,
},
["Llamas incineradoras"] = {
408930,
408932,
408934,
},
["[DNT] Random Event Cooldown"] = {
408935,
},
["Recuperación del Guardián de la Tierra"] = {
408937,
},
["Presura medida de Garram"] = {
408938,
},
["[DNT] Reverse Cast Ride Seat 1 - Sabellian"] = {
408941,
},
["Escaneo completado"] = {
408942,
},
["Enter Prototype 02 (DNT)"] = {
408945,
},
["Aliento purificador"] = {
408946,
408947,
408957,
},
["Roggy"] = {
408949,
},
["Scan Me [DNT]"] = {
408951,
},
["[DNT] Push Loot: Hearthstone"] = {
408952,
},
["[DNT] Hold Raw Gems"] = {
408954,
},
["Calm Gumm"] = {
408958,
},
["Tomando vela"] = {
408963,
408965,
425110,
428568,
},
["Inspiración hermosa de Fanilly"] = {
408964,
},
["Sabellian Ch2 bridge to Ch3 Event"] = {
408968,
},
["Rayo de dragón"] = {
408970,
},
["Q09 - Market Event"] = {
408974,
},
["Dracorreptante de Gladiador obsidiana"] = {
408977,
},
["Q09 - Market Crystal Drop"] = {
408978,
408979,
408982,
},
["Q09 - Market - Kill Credit"] = {
408981,
},
["Armonía sondaluz"] = {
408983,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 1 [DNT]"] = {
408986,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 2 [DNT]"] = {
408990,
},
["Q09 - Myrrit - Kill Credit"] = {
408997,
409424,
409430,
409431,
},
["[DNT] Summon Rock Viper"] = {
408998,
},
["Kill Credit - Blue Racer Won"] = {
408999,
},
["Dummy Spell Event"] = {
409006,
},
["Q09 - Boxers - Fight Offer Ping"] = {
409008,
},
["[DNT] Holding Shovel"] = {
409015,
},
["Deshecho infectado"] = {
409018,
409042,
},
["Desenterrado por el terremoto"] = {
409019,
},
["Rambling with Rupert - WQ [DNT]"] = {
409020,
409021,
},
["Kill Credit - Teal Racer Won"] = {
409025,
},
["Kill Credit - Roggy Racer Won"] = {
409027,
},
["Kill Credit - Orange Racer Won"] = {
409028,
},
["Emergencia de olfatopo"] = {
409029,
},
["Hundimiento de olfatopo"] = {
409031,
},
["Caracol de guerra sañoso"] = {
409032,
409034,
},
["[DNT]Worldstate checker"] = {
409033,
},
["Saeta de desplazamiento"] = {
409036,
409037,
410737,
410776,
},
["Masa coagulada"] = {
409041,
410357,
410360,
410361,
},
["Threat Ping [DNT]"] = {
409043,
1283315,
},
["Realidad distorsionada"] = {
409044,
},
["Q06a - Abandon Cancels"] = {
409046,
},
["[DNT] Reset Myrrit to Entrance"] = {
409047,
},
["[DNT] RP"] = {
409048,
},
["Al rescate de Wrathion"] = {
409049,
},
["Q06a - Rescue Wrathion"] = {
409050,
},
["Aura al montar vehículo"] = {
409052,
},
["[DNT] Pick Up Object"] = {
409053,
409055,
409061,
409118,
409695,
411998,
},
["Lava rebosante"] = {
409058,
},
["[DNT] Invisibility Channel"] = {
409072,
},
["Objeto valioso de  los Olfatopos de Loamm"] = {
409074,
},
["Celeridad del crepúsculo"] = {
409077,
},
["[DNT] Whelp - Race - Black - Start - 001"] = {
409083,
},
["[DNT] Hold Up Shovel"] = {
409085,
},
["Sincera gratitud del maestro fogonero"] = {
409087,
},
["Q06a - Skip Ending RP"] = {
409088,
},
["Maestría: Mano de Luz"] = {
409089,
},
["Recuerdo de vínculos recuperados"] = {
409092,
},
["Invocaciones cristalinas"] = {
409110,
},
["Q07a - Conditional POI Aura - Relic 3"] = {
409111,
},
["Q07a - Conditional POI Aura - Relic 1"] = {
409112,
},
["Kill Credit: Objective Complete - AoE [DNT]"] = {
409116,
},
["[DNT] Summon Muster"] = {
409122,
},
["[DNT] Cast Summon Muster"] = {
409124,
},
["Brújula del expedicionario honorario"] = {
409125,
},
["Play Scene PH [DNT]"] = {
409130,
409131,
409162,
409178,
409180,
409182,
409208,
},
["[DNT] Holding Cloth"] = {
409132,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT] - PH"] = {
409134,
},
["Generosidad digna de Rossmar"] = {
409136,
},
["Q06a - Player Opening Invis"] = {
409137,
},
["Pestilencia salvaje"] = {
409139,
409183,
},
["[DNT] Cancel Stun"] = {
409141,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT] - PH"] = {
409146,
},
["Mitones para excavar de olfatopo"] = {
409147,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT] - PH"] = {
409148,
},
["Alex Test"] = {
409155,
},
["[DNT]Golem Clickable"] = {
409156,
},
["Q05 - Abandon Spell"] = {
409159,
},
["Bocadillos de Timidín"] = {
409167,
409176,
409181,
},
["Bocadillos de Astuto"] = {
409168,
409203,
409204,
},
["Niffen Diggin' Mits [DNT]"] = {
409169,
},
["Bocadillos de Brulee"] = {
409171,
409200,
409201,
},
["Bocadillos de Roggy"] = {
409173,
409206,
409207,
},
["Infusión de fuego"] = {
409175,
409185,
410671,
},
["Tiniebla acuciante"] = {
409177,
418134,
},
["[DNT] Kill Credit Ping"] = {
409179,
464738,
465359,
},
["Anim [DNT]"] = {
409186,
409202,
445170,
1216065,
1216103,
1216106,
1247561,
1279945,
1279947,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Ultravelocidad de elemental"] = {
409190,
},
["Totem - Periodic Energize Demon Creator [DNT]"] = {
409192,
},
["Q06a - Cancel Invis Phase"] = {
409194,
},
["Riverbed - Major Find - Clear All + Despawn [DNT]"] = {
409195,
},
["Q06a - Player Opening Invis Aura"] = {
409197,
},
["Cosmetic - Stealth [DNT]"] = {
409199,
},
["Cosmetic - Conversation [DNT]"] = {
409205,
},
["Marcar caracol"] = {
409209,
409344,
409376,
409380,
},
["Q06 - Accept Spell"] = {
409210,
409211,
409212,
411247,
411248,
},
["Saeta azul"] = {
409216,
},
["Destreza azur"] = {
409217,
},
["Conferir recuerdos antiguos"] = {
409218,
412255,
},
["[DNT] Room Screen Effect"] = {
409219,
409220,
409221,
},
["[DNT]Conduit Stalker Top Visual Aura"] = {
409222,
},
["Chasis de guantelete reclamado"] = {
409224,
},
["Ch04 - Everyone Go [DNT]"] = {
409225,
},
["Poder parasitante"] = {
409226,
},
["Cosmetic - Defender Spawn [DNT]"] = {
409227,
},
["Guía de Shalasar: Orbes"] = {
409229,
},
["Establecer misión"] = {
409236,
1234872,
},
["[DNT] Near Deephollow Lake"] = {
409237,
},
["Recuperar cabeza"] = {
409244,
414972,
414980,
414981,
},
["Soltar cabeza"] = {
409245,
},
["[DNT] Lifting"] = {
409246,
},
["Generic Blocker Aura [DNT]"] = {
409247,
460442,
464327,
},
["[DNT] Cave C Safety"] = {
409248,
409252,
},
["Head Respawn Trigger[DNT]"] = {
409253,
},
["Scareloc Quest Aura [DNT]"] = {
409254,
},
["[DNT] First Trip to Races"] = {
409255,
},
["Cebo de garramagma"] = {
409257,
409265,
409269,
409296,
},
["Personal Detection Area Trigger [DNT]"] = {
409262,
},
["Recuperar esfera"] = {
409264,
},
["Motas de posibilidad"] = {
409267,
409274,
419934,
419954,
},
["Púas terrestres desgarradoras"] = {
409283,
409287,
409288,
409297,
409590,
410903,
},
["Investigadores bajo fuego"] = {
409284,
},
["Spray Tutorial [DNT]"] = {
409289,
},
["[DNT] Cursed"] = {
409290,
},
["[DNT] Magma Puddle"] = {
409294,
},
["Recargar vigor"] = {
409295,
409302,
},
["Aberrus Entrance RP Conversation Scene 12"] = {
409300,
},
["Soltar esfera"] = {
409301,
},
["Sphere Respawn Trigger[DNT]"] = {
409303,
},
["[DNT] Zaralek Cavern - Ambience Controller for Loamm"] = {
409305,
},
["Pico llameante"] = {
409307,
},
["Cebo de rocaazote"] = {
409308,
409309,
},
["Q09 - Start Drogboxer Sparring"] = {
409310,
},
["Start Excavation Ping (DNT)"] = {
409312,
435221,
435226,
},
["Arrasa la tierra"] = {
409313,
},
["[DNT] Channel to Major Find"] = {
409314,
},
["Stop Excavation Ping (DNT)"] = {
409316,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Modo observación"] = {
409319,
},
["Soltar brazo"] = {
409321,
},
["Recuperar brazo"] = {
409322,
},
["Arm Respawn Trigger[DNT]"] = {
409323,
},
["[DNT] Smelly Location Agrul Dig"] = {
409327,
},
["Llama de las sombras volátil"] = {
409328,
},
["Pellejo reactivo"] = {
409329,
410256,
},
["Infusión sagrada"] = {
409342,
409343,
409681,
410680,
414214,
},
["Scareloc Spawn Viz [DNT]"] = {
409345,
},
["Tenacidad de rocaazote"] = {
409347,
},
["Restablecer posición"] = {
409350,
},
["Gafas de tela de Combatiente obsidiana"] = {
409351,
},
["Alas llameantes"] = {
409352,
409358,
409363,
},
["Gafas de cuero de Combatiente obsidiana"] = {
409353,
},
["Mareaquas"] = {
409354,
462424,
462425,
},
["Gafas de malla de Combatiente obsidiana"] = {
409355,
},
["Gafas de placas de Combatiente obsidiana"] = {
409356,
},
["[DNT] Buzzing Orbs charge"] = {
409357,
},
["In the Attunement Location [DNT]"] = {
409360,
},
["10.1.5 Warlock Expansion - Darkmoon Faire Teleport [DNT]"] = {
409366,
},
["Restaurado"] = {
409369,
423447,
},
["A sudar"] = {
409370,
},
["Border Check"] = {
409371,
409586,
409588,
},
["Tierra interrumpida"] = {
409373,
409415,
},
["Tierra en colapso"] = {
409377,
},
["Sombras y llamas"] = {
409385,
410808,
1221620,
1221634,
1221647,
1221695,
1221698,
1221746,
1221747,
1221831,
1222390,
},
["Lluvia torrencial"] = {
409391,
},
["Push Conversation [DNT]"] = {
409392,
},
["Estruendo sísmico"] = {
409398,
},
["Shadow Power [DNT]"] = {
409399,
},
["Flame Power [DNT]"] = {
409400,
},
["Fiery Meteor Timer [DNT]"] = {
409401,
},
["Coalescing Void Timer [DNT]"] = {
409402,
},
["Package Dropped"] = {
409409,
409481,
},
["¡Frenesí de rocas cargadas de caramelo!"] = {
409410,
},
["Searching Through Myrrit Treasure (DNT)"] = {
409419,
409421,
409426,
},
["Buscando tesoro"] = {
409420,
409422,
409427,
},
["Searching Through Bag - Crystal Drop (DNT)"] = {
409425,
},
["La estrella silenciosa"] = {
409434,
409600,
410762,
},
["Icor abrasador"] = {
409437,
},
["El llamado de la voz"] = {
409442,
},
["Voz de la estrella silenciosa"] = {
409443,
411780,
},
["Machaque piroclástico"] = {
409445,
},
["Inside Tank [DNT]"] = {
409446,
},
["Poder extraordinario"] = {
409447,
},
["Usurpado del más allá"] = {
409449,
},
["[DNT] Spellvis for Staff"] = {
409452,
},
["Leave Area Reset [DNT]"] = {
409454,
},
["Q09 - Boxers - Cancel Conversation"] = {
409458,
},
["Q09 - Classroom - Cancel Conversation"] = {
409460,
},
["Q09 - Market - Cancel Conversation"] = {
409461,
},
["Defensas reforzadas"] = {
409462,
},
["Espíritu maldito"] = {
409465,
},
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["Espíritu envenenado"] = {
409470,
},
["Yelmos de draco"] = {
409471,
},
["Espíritu enfermizo"] = {
409472,
},
["Purga de lava"] = {
409473,
409474,
409476,
},
["Alma afligida"] = {
409475,
409489,
1306913,
},
["Palabra inspirada"] = {
409479,
},
["Filos envenenados"] = {
409483,
409587,
},
["Convo [DNT]"] = {
409484,
409485,
447147,
447163,
},
["Insignia de los Olfatopos de Loamm"] = {
409490,
409643,
411580,
425591,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
},
["Grito afligido"] = {
409492,
},
["Disipación del Vacío"] = {
409496,
409505,
},
["[DNT] Spellvis for Ruby Observer"] = {
409497,
},
["[DNT] Spellvis for Hood"] = {
409500,
},
["Ascuas de Flama Oscura"] = {
409502,
},
["[DNT] Spellvis for Shoulders"] = {
409506,
},
["[DNT] Aura: Combat Phase"] = {
409508,
409556,
},
["Colocando vela"] = {
409509,
409548,
},
["Montar una chopper"] = {
409511,
409795,
},
["Acceso a Relicario"] = {
409513,
},
["[DNT]Incense Herbs Aura"] = {
409514,
},
["Llevando piezas de espantamúrlocs"] = {
409518,
},
["[DNT]Incense Herbs"] = {
409523,
},
["[DNT]Incense Slime Kill Credit and Aura Cancel"] = {
409529,
},
["FX Test Shader [DNT]"] = {
409531,
422531,
1249816,
},
["[DNT] Enable Repair"] = {
409533,
},
["Assemble Scareloc [DNT]"] = {
409536,
},
["Place Me (DNT)"] = {
409546,
},
["Tambor con escamas lustrosas"] = {
409555,
},
["Agresión aplastante"] = {
409558,
414075,
},
["Herida temporal"] = {
409560,
409722,
409992,
409993,
409994,
},
["Ataduras oscuras"] = {
409576,
409578,
409581,
409585,
413785,
413787,
},
["Boulder Visual"] = {
409577,
},
["Precarga de cancelación de bloqueo"] = {
409591,
},
["Haz elemental de fuego"] = {
409594,
410331,
410339,
410343,
},
["Fachada derruida"] = {
409595,
409596,
409597,
409598,
},
["Conjunto: Ropa de laboratorio de dragón negro ornamentada"] = {
409603,
},
["Desgarro de alma"] = {
409604,
},
["Atracaalmas"] = {
409605,
409836,
},
["Arrancaalmas"] = {
409606,
},
["Teletransporte: Azmerloth"] = {
409609,
},
["Teletransporte: Reserva de Fuerte Tyr"] = {
409610,
},
["Runa vantus: Eco de Neltharion"] = {
409617,
409618,
411490,
411491,
411536,
411537,
},
["Runa vantus: Kazzara, la Infernoforjada"] = {
409619,
409620,
411469,
411470,
411471,
411507,
411513,
},
["Runa vantus: Elemental de llama de las sombras"] = {
409621,
409622,
411476,
411477,
411514,
411515,
},
["Runa vantus: Los experimentos olvidados"] = {
409623,
409624,
411478,
411479,
411516,
411517,
},
["Runa vantus: Invasión zaqali"] = {
409625,
409626,
411480,
411481,
411523,
411526,
},
["Runa vantus: Rashok"] = {
409627,
409628,
411483,
411485,
411527,
411528,
},
["[DNT] World Generic Dismount Pulse"] = {
409631,
},
["Exhalación pulverizadora"] = {
409633,
409634,
409635,
409642,
409667,
409875,
417484,
},
["Runa vantus: Zskarn, el Auxiliar vigilante"] = {
409637,
409638,
411486,
411487,
411530,
411532,
},
["Runa vantus: Magmorax"] = {
409639,
409640,
411488,
411489,
411534,
411535,
},
["Runa vantus: Dracomandante Sarkareth"] = {
409641,
409644,
411492,
411493,
411538,
411539,
},
["Fuegos de vileza"] = {
409645,
},
["Compensación de expedición"] = {
409646,
},
["Preparando..."] = {
409650,
438979,
},
["Ascuas de fuego umbrío"] = {
409652,
},
["Afinar rastreador de objetos"] = {
409653,
},
["Afinar atizador de objetos"] = {
409655,
409656,
},
["Smelly Disturbed Dirt [DNT]"] = {
409657,
},
["Attune Item Ping (DNT)"] = {
409661,
409662,
409663,
},
["Modo oracular"] = {
409668,
431142,
},
["Rugido de dragón negro"] = {
409670,
409673,
409674,
},
["Cronoresguardo"] = {
409676,
409678,
},
["Esencia de fuego"] = {
409679,
411289,
411290,
},
["Encantamiento de fuego"] = {
409683,
},
["Esencia de escarcha"] = {
409684,
},
["Congelación de las sombras"] = {
409685,
411579,
},
["Esencia de sombra"] = {
409688,
},
["Encantamiento de sombra"] = {
409690,
},
["Estratega paciente"] = {
409692,
409729,
},
["A brazo partido"] = {
409694,
},
["Poderío fundido"] = {
409696,
},
["[DNT]Incense Crystals"] = {
409700,
},
["[DNT]Incense Crystals Aura"] = {
409702,
},
["Aliento de fuego aterrador"] = {
409703,
409704,
},
["Marca agro"] = {
409705,
433867,
433893,
1287216,
},
["¡Arrojar!"] = {
409707,
450953,
450954,
},
["Furia de Ruvaraad"] = {
409708,
},
["Fire Cast [DNT]"] = {
409709,
},
["Rastreador de recompensa semanal nivel 4 de Investigadores bajo fuego"] = {
409710,
},
["Earth Cast [DNT]"] = {
409712,
},
["Rastreador de recompensa semanal nivel 3 de Investigadores bajo fuego"] = {
409714,
},
["Rastreador de recompensa semanal nivel 2 de Investigadores bajo fuego"] = {
409715,
},
["Rastreador de recompensa semanal nivel 1 de Investigadores bajo fuego"] = {
409716,
},
["Q09 - End Drogboxer Sparring"] = {
409717,
},
["[DNT] Spell Fizzle"] = {
409718,
},
["Aura de amenaza"] = {
409719,
},
["[DNT] Enchant Hat"] = {
409720,
},
["Ensalmo de libertad"] = {
409721,
},
["Seguridad del hechizo de Polvorista"] = {
409723,
},
["Rito de Ruvaraad"] = {
409725,
},
["Invocar rocaazote esquivo"] = {
409726,
},
["Invocar garrapétrea esquiva"] = {
409727,
},
["Invocar picapedrero de vidriaescama esquivo"] = {
409728,
},
["Invocar víbora esquiva"] = {
409730,
409740,
},
["[DNT] Defender Aura"] = {
409732,
},
["Invocar dentelava esquivo"] = {
409733,
},
["Invocar cobra de magma esquiva"] = {
409734,
},
["Defensor de Brasathal"] = {
409735,
412541,
},
["Invocar zancaprofunda esquiva"] = {
409736,
},
["Invocar zancaprofunda colosal esquiva"] = {
409739,
},
["Invocar dentesquisto esquivo"] = {
409741,
},
["Invocar zancazufre esquivo"] = {
409742,
},
["Invocar zancazufre colosal esquivo"] = {
409743,
},
["Tempestad arrasadora"] = {
409745,
409747,
},
["Palabra de las sombras: perfidia"] = {
409746,
},
["Ataque frenético"] = {
409756,
},
["Ataque destrozador"] = {
409757,
},
["Montando un telecóptero"] = {
409764,
409770,
},
["Dolencia"] = {
409765,
458036,
458219,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["Temperamento glacial"] = {
409772,
411551,
},
["[DNT] Throw Seeds"] = {
409773,
},
["Fragmentos de obsidiana"] = {
409776,
},
["[DNT] Book Visual"] = {
409777,
},
["[DNT] Hold Magnifying Glass"] = {
409790,
},
["Fuerza volcánica"] = {
409833,
},
["Instintos de diablillo"] = {
409835,
},
["Equipo de vendajes médicos"] = {
409839,
409923,
},
["Draconic Phial Cauldron Tracker (DNT)"] = {
409840,
409871,
},
["Drop Potion (DNT)"] = {
409841,
},
["Drop Fire Candle (DNT)"] = {
409844,
},
["Drop Rock (DNT)"] = {
409845,
},
["Fragmentos llameantes"] = {
409848,
},
["Campo de Escarcha"] = {
409850,
413440,
440747,
440759,
455090,
},
["Recriminación"] = {
409877,
},
["Creaciones pulverizadoras"] = {
409879,
409882,
409883,
409884,
},
["Dispersión de piedras"] = {
409881,
409969,
},
["Pisotón desgarrador"] = {
409885,
},
["[DNT] Smell-o-vision"] = {
409886,
},
["[DNT] Teleport for Vault failsafe 2"] = {
409887,
},
["Ingenio maloliente de Scridorsa"] = {
409888,
},
["Ceniza de llama de las sombras ardiente"] = {
409891,
},
["Recolección de esencia"] = {
409896,
},
["Jugador"] = {
409897,
417800,
},
["Buff 1 [DNT]"] = {
409901,
},
["Buff 2 [DNT]"] = {
409902,
},
["Buff 3 [DNT]"] = {
409903,
},
["Atrapador"] = {
409912,
409926,
},
["Equipo de vendajes médicos: Primeros auxilios"] = {
409915,
},
["Ataque de aturdimiento"] = {
409921,
},
["Pinchazo dimensional"] = {
409927,
409937,
409939,
411224,
},
["[DNT] Burrow and Teleport"] = {
409948,
},
["Push Loot [DNT]"] = {
409950,
421100,
421108,
421113,
421114,
421116,
421117,
425764,
1217832,
1231802,
1249048,
1256594,
1257862,
1257971,
1257972,
1257973,
1257974,
1257975,
1257976,
1257977,
1257978,
1257979,
1258413,
1265413,
1269188,
},
["[DNT] Neltharion Stats"] = {
409970,
},
["Ira del infierno"] = {
409973,
409975,
409980,
},
["Montar hacia Tal'gurub"] = {
409982,
409985,
409986,
413838,
},
["Victoria simbólica"] = {
409987,
457062,
457167,
},
["Jugador abandonar"] = {
409989,
1269063,
},
["Flag Hat Negotiation Step 1 Complete [DNT]"] = {
409991,
},
["[DNT] Holding Fishing Rod"] = {
409995,
},
["[DNT] Practice Cast"] = {
409997,
},
["[DNT] Successful Cast"] = {
409998,
},
["[DNT] Burrow and Teleport 2"] = {
410000,
},
["Infusión de dentealma"] = {
410007,
},
["Espíritu viajero maravilloso de Scrybbil"] = {
410017,
},
["Fractura primigenia"] = {
410018,
},
["Celeridad natural"] = {
410022,
},
["Encantamiento umbrío"] = {
410024,
411708,
},
["Energy [DNT]"] = {
410066,
},
["Aiding the Accord - Cave - Quest Complete [DNT]"] = {
410067,
},
["Aiding the Accord - Suffusion - Quest Complete [DNT]"] = {
410068,
},
["Aiding the Accord - Researchers - Quest Complete [DNT]"] = {
410069,
},
["Desatar Llama de las sombras"] = {
410070,
},
["Senda del filibustero"] = {
410071,
},
["Energía de llama de las sombras"] = {
410073,
410075,
410077,
410084,
},
["Senda de podredumbre purulenta"] = {
410074,
},
["Senda del Guardián de la Tierra"] = {
410078,
},
["Senda del Dominio del viento"] = {
410080,
},
["Vitalidad de dentealma"] = {
410082,
},
["Disonancia del vacío"] = {
410087,
410088,
},
["Tambor de Dinn"] = {
410127,
},
["Beber drogbar"] = {
410128,
},
["En la feria a medianoche"] = {
410129,
},
["Tom"] = {
410130,
},
["Carretilla del investigador"] = {
410132,
},
["Jarra lanzada"] = {
410133,
},
["Protección de línea temporal"] = {
410134,
410136,
410314,
410316,
414330,
414332,
414333,
414363,
414365,
414654,
414655,
},
["Estofado picante de Fiary"] = {
410135,
},
["Escama de dragón perdida"] = {
410137,
410148,
},
["Avance aplastante"] = {
410138,
411639,
411703,
},
["[DNT] Eat Stew"] = {
410141,
},
["[DNT] Horseman Cackle"] = {
410143,
410146,
},
["Rescue credit [DNT]"] = {
410149,
},
["[DNT] Control Aura"] = {
410150,
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Flag Player can see Hat in Vendor [DNT]"] = {
410152,
},
["Espíritu de Llama de las sombras"] = {
410153,
410159,
},
["10.1 Zaralek - Glimmerogg - Drogbar - Carry Torch (MDE)"] = {
410154,
},
["[DNT] Capture Mode"] = {
410155,
},
["Flag Hat Negotiation Step 2 Complete [DNT]"] = {
410157,
},
["Flag Hat Negotiation Step 3 Complete [DNT]"] = {
410158,
},
["[DNT] Hold Grub"] = {
410160,
},
["[DNT] Throw Cage - Default"] = {
410161,
},
["[DNT] Myrrit Ride Vehicle"] = {
410162,
410171,
},
["[DNT] Hold Snail"] = {
410164,
},
["[DNT] Myrrit Guardian"] = {
410165,
},
["[DNT] Quit Throw Mode"] = {
410166,
},
["[DNT] Hold Root"] = {
410168,
},
["[DNT] Hot Head"] = {
410170,
},
["Ritual de magma"] = {
410172,
410177,
410178,
411205,
412264,
412287,
},
["Colapso inminente"] = {
410179,
410375,
410376,
410377,
410379,
410380,
410382,
410383,
410385,
410386,
410388,
410389,
410390,
410391,
410392,
410393,
410395,
410396,
410397,
410398,
410399,
410400,
410401,
410402,
410403,
410404,
410405,
},
["[DNT] Myrrit Interact"] = {
410180,
},
["Allowed in Caves [DNT]"] = {
410181,
},
["Escape de la cueva"] = {
410184,
},
["Eject Player [DNT]"] = {
410185,
},
["Chistera curiosa"] = {
410186,
410192,
},
["Lanzar misión de vuelo"] = {
410194,
},
["Lanzar misión de vuelo de la Horda"] = {
410195,
},
["Lanzar misión de vuelo de la Alianza"] = {
410196,
},
["[DNT] Oathbinder"] = {
410197,
},
["Haz elemental de hielo"] = {
410198,
410337,
410340,
410341,
},
["Haz elemental de tierra"] = {
410203,
410329,
410330,
410336,
},
["Haz elemental de aire"] = {
410204,
410335,
410338,
410342,
},
["Vale de tiempo compartido de Lumbrerrogg"] = {
410206,
},
["[DNT] Cudgel Screenshake"] = {
410208,
},
["Death Plane [DNT]"] = {
410210,
410212,
411009,
411010,
424149,
424151,
},
["Start Dig [DNT]"] = {
410211,
},
["[DNT] Wallclimb Indicator Visual"] = {
410213,
410237,
},
["Colega de excavación de Myrrit"] = {
410214,
},
["Burrow with Player [DNT]"] = {
410215,
},
["Tenacidad terránea"] = {
410218,
},
["Shadowflame Power [DNT]"] = {
410221,
},
["Gloom Conflagration Timer [DNT]"] = {
410222,
},
["[DNT] Test Spell for Area Fill"] = {
410224,
},
["Inmolación ensombrecida"] = {
410226,
},
["Rodela de impacto de aceroinfernal"] = {
410229,
455213,
},
["Crema de Ponzo"] = {
410242,
410281,
},
["Mente destrozada"] = {
410246,
410833,
},
["Pastor maestro"] = {
410248,
410259,
},
["Barrera radiante"] = {
410249,
414493,
415828,
1248847,
1248865,
1249595,
1261023,
},
["Destino peligroso"] = {
410253,
439606,
},
["Señor supremo"] = {
410260,
1281364,
1281365,
},
["Refrigerio atroz"] = {
410267,
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["Muñeco de pato tamaño caballo"] = {
410269,
},
["Vacío incesante"] = {
410270,
410271,
1257597,
1257599,
1257602,
1257604,
1257610,
},
["Invocar ayudante drogbar"] = {
410273,
410274,
410282,
410283,
},
["Trozo de Carne"] = {
410277,
410279,
410286,
},
["Ratón olfateador"] = {
410280,
},
["Por los cuernos"] = {
410284,
},
["Zarpa ruidosa"] = {
410288,
},
["Build"] = {
410293,
},
["Cadenas de acarreo"] = {
410299,
},
["Canal alfa"] = {
410300,
410826,
},
["Armadura forjada con sangre"] = {
410301,
410305,
},
["[DNT] Personal Aura Test"] = {
410312,
},
["[DNT] Submerge"] = {
410313,
},
["[DNT] Personal Aura A"] = {
410317,
},
["Antihechizos"] = {
410320,
},
["Pegote de brillaescama glutinoso"] = {
410322,
410323,
},
["Brillaescama glutinosa"] = {
410324,
},
["Llevando a un bebé múrloc"] = {
410325,
410378,
410384,
410744,
410796,
},
["[DNT] Personal Aura B"] = {
410326,
},
["Aceleración de la línea temporal"] = {
410327,
410332,
410394,
414496,
414600,
},
["Arrojar bebé múrloc"] = {
410328,
410381,
410387,
410746,
410794,
410797,
410799,
},
["Baba profunda"] = {
410333,
},
["Musculatura"] = {
410345,
},
["Rechazo de la línea temporal"] = {
410349,
410356,
410359,
413976,
},
["Cayada de llamas"] = {
410351,
410353,
410365,
410369,
410371,
},
["Extender tiempo"] = {
410352,
410355,
413924,
414356,
},
["Armonía desenfrenada"] = {
410354,
410406,
},
["[DNT] Personal Trainer Visual"] = {
410363,
},
["[DNT] Unearth Tablet"] = {
410366,
410367,
410368,
},
["Summon Shards [DNT]"] = {
410372,
},
["Beneficio de la línea temporal"] = {
410407,
410411,
410413,
410415,
410416,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
},
["Fundido a negro y Teletransporte"] = {
410409,
410422,
410425,
410428,
410431,
410434,
410437,
410441,
410443,
410446,
410449,
410452,
410455,
410458,
410461,
410464,
410467,
410470,
410473,
410476,
410479,
410482,
410485,
410488,
410491,
410494,
410524,
410975,
},
["Scale Block Self Ping [DNT]"] = {
410419,
},
["Remove 1 Stack: Progress + Reaction (Ping Clones+Summon) [DNT]"] = {
410420,
},
["Start Dig: Puzzle 25 [DNT]"] = {
410421,
410423,
},
["Start Dig: Puzzle 26 [DNT]"] = {
410424,
410426,
},
["Start Dig: Puzzle 27 [DNT]"] = {
410427,
410429,
},
["Start Dig: Puzzle 28 [DNT]"] = {
410430,
410432,
},
["Start Dig: Puzzle 01 [DNT]"] = {
410433,
410435,
},
["Start Dig: Puzzle 02 [DNT]"] = {
410436,
410438,
},
["Start Dig: Puzzle 03 [DNT]"] = {
410439,
410444,
},
["Start Dig: Puzzle 04 [DNT]"] = {
410440,
410442,
},
["Start Dig: Puzzle 05 [DNT]"] = {
410445,
410447,
},
["Start Dig: Puzzle 06 [DNT]"] = {
410448,
410450,
},
["Start Dig: Puzzle 08 [DNT]"] = {
410451,
410453,
},
["Start Dig: Puzzle 09 [DNT]"] = {
410454,
410456,
},
["Start Dig: Puzzle 10 [DNT]"] = {
410457,
410459,
},
["Start Dig: Puzzle 11 [DNT]"] = {
410460,
410462,
},
["Start Dig: Puzzle 12 [DNT]"] = {
410463,
410465,
},
["Start Dig: Puzzle 13 [DNT]"] = {
410466,
410468,
},
["Start Dig: Puzzle 14 [DNT]"] = {
410469,
410471,
},
["Start Dig: Puzzle 15 [DNT]"] = {
410472,
410474,
},
["Start Dig: Puzzle 16 [DNT]"] = {
410475,
410477,
},
["Start Dig: Puzzle 17 [DNT]"] = {
410478,
410480,
},
["Start Dig: Puzzle 18 [DNT]"] = {
410481,
410483,
},
["Start Dig: Puzzle 19 [DNT]"] = {
410484,
410486,
},
["Start Dig: Puzzle 20 [DNT]"] = {
410487,
410489,
},
["Start Dig: Puzzle 21 [DNT]"] = {
410490,
410492,
},
["Start Dig: Puzzle 22 [DNT]"] = {
410493,
410495,
},
["Área de descanso"] = {
410499,
},
["Despawn All Personal Phases [DNT]"] = {
410505,
},
["Embate demoledor"] = {
410506,
410516,
410535,
410540,
},
["Calor explosivo"] = {
410509,
451812,
},
["Tormento incesante"] = {
410511,
410515,
410517,
},
["In Personal Phase (Waiting for Clean Up) [DNT]"] = {
410512,
},
["[DNT] Time Traps Stalker - Manage Despawn Aura"] = {
410514,
},
["Varita de fuego"] = {
410519,
},
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["Humos de hongos hediondos"] = {
410533,
},
["Ascuas descendentes"] = {
410537,
410538,
410539,
421328,
421329,
421332,
421333,
421334,
427252,
},
["Introducción de Kazzara"] = {
410541,
},
["[DNT] P2 Energize"] = {
410545,
410619,
410628,
410656,
},
["[DNT] Follow - Summon - Puzzle 1"] = {
410548,
},
["[DNT] Myrrit Guardian - Puzzle 1"] = {
410549,
},
["[DNT] Follow - Summon - Puzzle 2"] = {
410550,
},
["[DNT] Follow - Summon - Puzzle 3"] = {
410551,
},
["[DNT] Myrrit Guardian - Puzzle 4"] = {
410552,
},
["[DNT] Follow - Summon - Puzzle 4"] = {
410553,
},
["[DNT] Myrrit Guardian - Puzzle 27"] = {
410554,
},
["[DNT] Myrrit Guardian - Puzzle 3"] = {
410556,
},
["[DNT] Follow - Summon - Puzzle 5"] = {
410557,
},
["[DNT] Myrrit Guardian - Puzzle 5"] = {
410558,
},
["[DNT] Follow - Summon - Puzzle 6"] = {
410560,
},
["[DNT] Myrrit Guardian - Puzzle 6"] = {
410561,
},
["[DNT] Follow - Summon - Puzzle 7"] = {
410562,
},
["[DNT] Myrrit Guardian - Puzzle 7"] = {
410563,
},
["[DNT] Follow - Summon - Puzzle 8"] = {
410564,
},
["[DNT] Follow - Summon - Puzzle 9"] = {
410565,
},
["[DNT] Follow - Summon - Puzzle 10"] = {
410566,
},
["[DNT] Follow - Summon - Puzzle 11"] = {
410567,
},
["[DNT] Follow - Summon - Puzzle 12"] = {
410568,
},
["[DNT] Follow - Summon - Puzzle 13"] = {
410569,
},
["[DNT] Follow - Summon - Puzzle 14"] = {
410570,
},
["[DNT] Follow - Summon - Puzzle 15"] = {
410571,
},
["[DNT] Follow - Summon - Puzzle 16"] = {
410572,
},
["[DNT] Follow - Summon - Puzzle 17"] = {
410573,
},
["[DNT] Follow - Summon - Puzzle 18"] = {
410574,
},
["[DNT] Follow - Summon - Puzzle 19"] = {
410575,
},
["[DNT] Follow - Summon - Puzzle 20"] = {
410576,
},
["[DNT] Follow - Summon - Puzzle 21"] = {
410577,
},
["[DNT] Follow - Summon - Puzzle 22"] = {
410578,
},
["[DNT] Follow - Summon - Puzzle 23"] = {
410579,
},
["[DNT] Follow - Summon - Puzzle 24"] = {
410580,
},
["[DNT] Follow - Summon - Puzzle 25"] = {
410581,
},
["[DNT] Follow - Summon - Puzzle 26"] = {
410582,
},
["[DNT] Follow - Summon - Puzzle 27"] = {
410583,
},
["[DNT] Follow - Summon - Puzzle 28"] = {
410584,
},
["[DNT] Myrrit Guardian - Puzzle 8"] = {
410585,
},
["[DNT] Myrrit Guardian - Puzzle 9"] = {
410586,
},
["[DNT] Myrrit Guardian - Puzzle 10"] = {
410587,
},
["[DNT] Myrrit Guardian - Puzzle 11"] = {
410588,
},
["[DNT] Myrrit Guardian - Puzzle 12"] = {
410589,
},
["[DNT] Myrrit Guardian - Puzzle 13"] = {
410590,
},
["[DNT] Myrrit Guardian - Puzzle 14"] = {
410591,
},
["[DNT] Myrrit Guardian - Puzzle 15"] = {
410592,
},
["[DNT] Myrrit Guardian - Puzzle 16"] = {
410593,
},
["[DNT] Myrrit Guardian - Puzzle 17"] = {
410594,
},
["[DNT] Myrrit Guardian - Puzzle 18"] = {
410595,
},
["[DNT] Myrrit Guardian - Puzzle 19"] = {
410596,
},
["[DNT] Myrrit Guardian - Puzzle 20"] = {
410597,
},
["Arrancamiento de alma"] = {
410598,
410615,
410616,
},
["[DNT] Myrrit Guardian - Puzzle 21"] = {
410599,
},
["[DNT] Myrrit Guardian - Puzzle 23"] = {
410600,
},
["[DNT] Myrrit Guardian - Puzzle 22"] = {
410601,
},
["[DNT] Myrrit Guardian - Puzzle 24"] = {
410602,
},
["[DNT] Myrrit Guardian - Puzzle 25"] = {
410603,
},
["[DNT] Myrrit Guardian - Puzzle 26"] = {
410604,
},
["[DNT] Myrrit Guardian - Puzzle 2"] = {
410605,
},
["[DNT] Myrrit Guardian - Puzzle 28"] = {
410606,
},
["Vasija de esencia"] = {
410607,
410649,
410660,
410661,
413973,
414513,
414514,
414515,
414895,
414896,
415421,
415422,
},
["Paquete de lava fundida"] = {
410610,
},
["Fin de existencia"] = {
410611,
410625,
},
["Marcador de Emanaciones alcalinas"] = {
410612,
},
["Marcador de Emanaciones ácidas"] = {
410613,
},
["[DNT]Soul Rip"] = {
410614,
410617,
410618,
410621,
},
["Send Myrrit prompt [DNT]"] = {
410620,
},
["Esencia de Galakrond"] = {
410622,
410624,
},
["[DNT] P2 Energy Color"] = {
410623,
},
["Mover Impulso de avance a la barra de acción"] = {
410627,
},
["Mover Ascenso al cielo a la barra de acción"] = {
410630,
},
["Mover Aceleración giratoria a la barra de acción"] = {
410632,
},
["Mover Bloqueo temporal bronce a la barra de acción"] = {
410633,
},
["Mover Alto aéreo a la barra de acción"] = {
410634,
},
["Fractura temporal"] = {
410635,
},
["Mover hechizos de dracoequitación a la barra de acción"] = {
410637,
},
["Providencia radiante"] = {
410638,
},
["Send prompt success [DNT]"] = {
410645,
},
["Send wrong prompt [DNT]"] = {
410646,
},
["¡Demasiado brillo!"] = {
410652,
},
["Zarpas azures"] = {
410655,
},
["[DNT] P1 Energy Controller"] = {
410663,
},
["[DNT] P3 Energy Controller"] = {
410666,
},
["¡Tienes correo!"] = {
410669,
},
["Maintain Aura: Newsy [DNT]"] = {
410670,
},
["[DNT] P1 Energy Color"] = {
410672,
},
["Perturbación de vasija"] = {
410682,
},
["Floración simbiótica"] = {
410685,
410686,
},
["Prolongar vida"] = {
410687,
},
["Conducto destrozado"] = {
410690,
410883,
410889,
},
["Expectación ardiente"] = {
410692,
410693,
},
["Umbral Detonation Lockout [DNT]"] = {
410695,
},
["Blistering Twilight Lockout [DNT]"] = {
410696,
},
["Invoca anomalía del flujo temporal"] = {
410702,
},
["Generic - Cancel Private Conversations"] = {
410707,
},
["Fusión de magma"] = {
410713,
410734,
},
["Light Powered Right [DNT]"] = {
410716,
},
["Black Dragon Ready Spell Cosmetic"] = {
410723,
},
["Marcador de acompañante"] = {
410727,
},
["Canal beta"] = {
410733,
410824,
},
["Ataque a los múrlocs"] = {
410735,
},
["Light Powered Left [DNT]"] = {
410736,
},
["Restablecer marcadores"] = {
410739,
},
["Prole renovada"] = {
410742,
},
["Summon Dark 01 [DNT]"] = {
410745,
},
["[DNT] Parachute"] = {
410763,
},
["Summon Dark 02 [DNT]"] = {
410765,
},
["Summon Dark elementals [DNT]"] = {
410766,
},
["Summon Light [DNT]"] = {
410768,
411595,
},
["Restablecer todo"] = {
410772,
},
["Esferas zen"] = {
410777,
1243554,
},
["Powered [DNT]"] = {
410778,
410779,
},
["[DNT] Wagon Area Trigger"] = {
410780,
},
["Congelación de tiempo"] = {
410783,
},
["Cargar a la fuerza al bebé murloc"] = {
410785,
410798,
},
["[DNT] Ignore Terrain Phase"] = {
410786,
},
["Geomancia"] = {
410787,
},
["Bien perfumada"] = {
410788,
},
["Temblores de la Tierra"] = {
410792,
411152,
},
["Marcador de objetivos de múrloc"] = {
410795,
},
["Hedor caótico"] = {
410800,
},
["Puertas de la fortaleza"] = {
410801,
},
["[DNT] Garrison Defender Aura"] = {
410802,
},
["Egg Visual"] = {
410810,
},
["Arrastrando huevo gigante"] = {
410811,
410818,
},
["Saeta temporal"] = {
410819,
},
["Canalización omega"] = {
410825,
},
["Progress Tracker [DNT]"] = {
410828,
},
["Beta Progress [DNT]"] = {
410830,
},
["Cancel Beta Progress [DNT]"] = {
410831,
},
["[DNT] Root and convo"] = {
410832,
},
["Omega Progress [DNT]"] = {
410834,
},
["Cancel Omega Progress [DNT]"] = {
410835,
},
["Pylon Progress [DNT]"] = {
410839,
},
["[DNT] Barrier Disabled"] = {
410844,
},
["[DNT] Credit: Onyx Laboratory Upper Platform Reached"] = {
410845,
},
["[DNT] Lock"] = {
410847,
410850,
},
["[DNT] Spell Visual"] = {
410849,
427322,
427338,
427491,
427577,
427647,
447426,
1216458,
},
["Guardian Protection [DNT]"] = {
410851,
},
["Movimiento del huevo"] = {
410852,
},
["[DNT] Ollie cast visual"] = {
410866,
},
["Sudario de Flama Oscura"] = {
410871,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["Golpe de desplazamiento"] = {
410875,
410890,
},
["Ebyssian Transform: Dragon -> Visage - NO ROAR VERSION [DNT]"] = {
410877,
},
["Mente fracturada"] = {
410878,
},
["Escalofrío persistente"] = {
410879,
},
["[DNT] ping ollie"] = {
410880,
},
["[DNT] Left Aura"] = {
410882,
},
["[DNT] Cancel Left"] = {
410884,
},
["[DNT] Right Aura"] = {
410885,
},
["[DNT] Cancel Right"] = {
410886,
},
["Event End [DNT]"] = {
410887,
},
["[DNT] Push Slime loot"] = {
410888,
446277,
},
["[DNT] Garrison Entrance"] = {
410892,
},
["Frost Breath [DNT]"] = {
410896,
},
["[DNT] Snail Slime Visual"] = {
410897,
},
["[DNT] Speed Increase"] = {
410898,
410899,
},
["Send Correct prompt D [DNT]"] = {
410902,
},
["Orbe del infinito"] = {
410904,
410905,
410906,
410907,
417403,
},
["Nova del infinito"] = {
410908,
},
["Soldado cronodesplazado"] = {
410911,
},
["[DNT] Geyser"] = {
410916,
410938,
},
["Montón de peces"] = {
410919,
},
["P.U., Apestoso"] = {
410930,
410932,
},
["Zarpa ruidosa vibrante"] = {
410931,
},
["Piel limosa"] = {
410933,
410936,
},
["Traslación etérea"] = {
410939,
410941,
},
["Piedra de alma de Señora Sombra"] = {
410940,
411286,
412234,
413964,
413965,
},
["Invoca la sabiduría de Senegos"] = {
410944,
},
["[DNT]Golem Dragonfire Power"] = {
410945,
},
["[DNT]Golem Power Bar Color"] = {
410946,
},
["Grimorio de Señora Sombra"] = {
410952,
},
["Corazón volcánico"] = {
410953,
410968,
413294,
},
["[DNT] Dirt Mound"] = {
410954,
},
["Newsy Balloon [DNT]"] = {
410956,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT] Grimoire Kill Credit"] = {
410959,
},
["Tótem buhíco de pruebas"] = {
410961,
},
["10.1.5 Warlock Expansion - Madam Shadow Teleport [DNT]"] = {
410963,
},
["Latido de corazón volcánico"] = {
410966,
},
["Irritated Visual"] = {
410967,
},
["[DNT] Enable Living Bomb"] = {
410969,
},
["[DNT] Return Smelly"] = {
410983,
},
["[DNT] Wrathion Bones Flying - Cosmetic"] = {
410985,
},
["[DNT] Q08 - Despawn Clone"] = {
410987,
},
["Aberrus Entrance RP Conversation Scene 4"] = {
410990,
},
["Cloud Prince VFX"] = {
410991,
},
["Wind Dissolve VFX"] = {
410992,
},
["Turbulent Squall VFX"] = {
410993,
},
["Explosión presurizada"] = {
410999,
},
["Nubarrón protector"] = {
411000,
},
["Turbulencia"] = {
411002,
411003,
1216044,
},
["Ciclón explosivo"] = {
411004,
411005,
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
["Estrella de hundecielos"] = {
411016,
},
["Kazzara entra al magma"] = {
411020,
},
["[DNT] Door"] = {
411026,
411027,
411033,
411042,
411086,
411147,
},
["[DNT] - VFX"] = {
411029,
},
["[DNT] Verify Solution"] = {
411031,
},
["[DNT] Check GUIDS"] = {
411035,
},
["Esfera de esperanza"] = {
411036,
},
["[DNT] Eject Self"] = {
411037,
},
["Esfera de desesperación"] = {
411038,
},
["Campamento de Coalescencia: Ardescarcha"] = {
411039,
},
["[DNT] Language Immunity"] = {
411040,
},
["Oro macizo"] = {
411045,
},
["Portal a Uldum"] = {
411046,
},
["Portal a Tierras Inhóspitas"] = {
411048,
},
["Portal a Canal de Tiragarde"] = {
411052,
462565,
},
["Airlock Test - Cancel/Unload"] = {
411053,
},
["Airlock Test - Preload"] = {
411054,
},
["Airlock Test - Transfer"] = {
411056,
},
["[DNT] Sweetly Scented"] = {
411058,
},
["Portal a Nazmir"] = {
411059,
},
["Nuevo tónico \"Olfatopo, no me olfatees\""] = {
411060,
},
["Viz Aura [DNT]"] = {
411061,
411175,
411202,
411206,
411208,
},
["[DNT] Chaotic Stench"] = {
411062,
},
["[DNT] Summon Buried Wealth"] = {
411064,
},
["Olor abrumador"] = {
411065,
},
["[DNT] Overwhelming Odor"] = {
411066,
},
["[DNT] Bell Toll - Ping"] = {
411072,
},
["Cancel Auras [DNT]"] = {
411074,
411358,
411699,
430579,
437001,
441024,
443350,
461973,
464935,
472798,
1225017,
1234704,
1235099,
1240477,
1240478,
1243001,
},
["Transportando un artefacto"] = {
411075,
411077,
},
["Teletransporte: Azagonía"] = {
411080,
},
["Presencia de Malygos"] = {
411081,
411089,
},
["[DNT] Bell Toll - Aura"] = {
411084,
412565,
},
["[DNT] Bell Toll - Audio"] = {
411085,
412567,
},
["Artefacto muy pesado"] = {
411087,
411088,
},
["DNT - Valdrakken Accord - Rank 26 - Winding Slitherdrake Armor Fixup"] = {
411090,
},
["Vigía de sanación de bebés múrlocs"] = {
411095,
},
["Soltar artefacto"] = {
411096,
},
["Golpes de Espíritu de tormenta"] = {
411098,
1250725,
},
["[DNT] Warnings"] = {
411099,
416228,
417363,
418428,
},
["Fragmentos de artefacto"] = {
411101,
},
["Complete Ch 5 and Delay for Ch 6 (DNT)"] = {
411104,
},
["[DNT]Aurantia Ping 1"] = {
411105,
},
["[DNT]Aurantia Ping 2"] = {
411106,
},
["[DNT]Aurantia Ping 3"] = {
411107,
},
["Idioma nativo"] = {
411108,
},
["[DNT] Levitating Prototype"] = {
411109,
},
["Primicia"] = {
411110,
},
["Liberación maloliente"] = {
411111,
},
["Bomba de olor"] = {
411112,
411114,
},
["Phase: Guards During Fire [DNT]"] = {
411121,
},
["Phase: Guards NOT During Fire [DNT]"] = {
411123,
422571,
422575,
},
["Campamento de Coalescencia completado"] = {
411135,
},
["Examinar dispositivo"] = {
411137,
},
["Conjunto: Galas de renovación azur"] = {
411139,
},
["[DNT] Summon Sovenir Bag (MDE)"] = {
411142,
},
["Burbujas"] = {
411145,
411168,
411169,
421484,
437600,
439954,
452485,
463209,
463233,
},
["Magma explosivo"] = {
411149,
411182,
411848,
},
["Presencia de Neltharion"] = {
411155,
411156,
},
["Escupitajo de arena"] = {
411158,
},
["Escupitajo de naturaleza"] = {
411160,
},
["Erupción de oro"] = {
411161,
},
["Escupitajo de tierra"] = {
411162,
},
["Llave grabada luminosa"] = {
411170,
411171,
411181,
411200,
411204,
411228,
411229,
411232,
411233,
411234,
411235,
411259,
411261,
411262,
411264,
411265,
411277,
411278,
411382,
411384,
411390,
411391,
411392,
},
["[DNT] Elemental Binding"] = {
411172,
411494,
},
["[DNT] Summon Skelethyr"] = {
411180,
},
["Invocar materia viscosa"] = {
411183,
},
["Arrojar parte"] = {
411185,
411190,
411192,
411193,
},
["Cancel Viz Aura [DNT]"] = {
411197,
411207,
411209,
},
["Acariciar a Raidon"] = {
411198,
},
["[DNT] Ethereal"] = {
411201,
462758,
},
["Sales de olor"] = {
411211,
},
["Cenizas fundidas"] = {
411219,
411221,
411223,
411303,
411305,
},
["La llama de Ignara"] = {
411230,
},
["¡Helado!"] = {
411243,
},
["[DNT]Snail Go Home Aura"] = {
411244,
},
["Summon Elementals[DNT]"] = {
411245,
},
["Maintain  Elementals[DNT]"] = {
411246,
},
["Equipo local"] = {
411250,
},
["Equipo visitante"] = {
411252,
},
["[DNT] Q06a - Despawn Clone"] = {
411255,
},
["Vientos de santuario"] = {
411256,
},
["[DNT]Cancel Smell-o-vision Aura"] = {
411257,
},
["[DNT] Attack Me"] = {
411258,
},
["Invocar espíritu djaradin"] = {
411260,
},
["[DNT] Remove Flag Aura"] = {
411268,
},
["[DNT] Neltharion Holo Recording"] = {
411271,
},
["[DNT] Warning"] = {
411273,
1247808,
},
["Transformación de Ebisio"] = {
411275,
},
["[DNT]Cancel Aurantia Guardian Delay"] = {
411276,
},
["Lazo de alimaña"] = {
411283,
411285,
411296,
411301,
411960,
},
["[DNT] Attackable Target"] = {
411287,
},
["Roedor raro"] = {
411292,
},
["Invocar matriz de conocimiento titánico."] = {
411293,
},
["[DNT] Whimsical Whiff"] = {
411294,
},
["Salva de rayo de pez"] = {
411300,
},
["Salva cósmica"] = {
411302,
},
["Murciélago ruidoso y enfadado"] = {
411304,
},
["Desembuche lítico"] = {
411306,
411310,
411313,
411321,
411324,
411328,
},
["[DNT] Random Events"] = {
411350,
416234,
417367,
418500,
421183,
},
["Tornillo expuesto"] = {
411351,
},
["Estallido del vacío"] = {
411352,
442605,
443143,
},
["La fuerza de Tyr"] = {
411353,
411371,
},
["Túnel de olfatopo"] = {
411356,
412369,
},
["Abrazhongo"] = {
411357,
411403,
},
["Lanzar orbe"] = {
411359,
412257,
},
["Reiniciando"] = {
411360,
},
["[DNT] Hugshroom"] = {
411361,
411362,
411363,
},
["[DNT] Summon Bolt 001"] = {
411365,
},
["Cancel All Private Conversations [DNT]"] = {
411366,
},
["Caracol de lava picante"] = {
411367,
413311,
},
["Alimentar a Magmorax"] = {
411368,
},
["Suelo bendito"] = {
411372,
411374,
},
["Invocar dúo de espíritus djaradin"] = {
411373,
},
["Vulnerabilidad a la llama de las sombras"] = {
411376,
},
["Imagen de Neltharion"] = {
411388,
411389,
},
["Escupitajo de agua"] = {
411393,
},
["Cristal vil potenciado"] = {
411398,
411456,
},
["Ráfaga salobre"] = {
411399,
},
["Bofetada espectral"] = {
411404,
},
["Ira espiritual"] = {
411405,
},
["Tromba espumosa"] = {
411407,
411596,
411597,
411604,
411610,
},
["Pesadilla centrada"] = {
411408,
},
["Soltar cristal vil"] = {
411410,
411420,
},
["[DNT] Shady Individual Kill Credit"] = {
411411,
},
["Té del señor Girasol"] = {
411412,
456854,
},
["Cristal inadvertido"] = {
411413,
411414,
412593,
412597,
},
["[DNT] Shadow Cosmetic"] = {
411415,
},
["Mr. Sunflower Reaction conversation [DNT]"] = {
411418,
},
["[DNT] Bolt Ride Peeved Vehicle"] = {
411419,
},
["Enter Delves (DNT)"] = {
411423,
},
["Invocar dúo de espíritus djaradin - B"] = {
411425,
},
["Urna de espíritus djaradin"] = {
411427,
},
["Ordenar escaneo"] = {
411428,
},
["Cronozigzag"] = {
411429,
411433,
411434,
},
["Porquería de caracol"] = {
411431,
},
["Scan Target [DNT]"] = {
411435,
},
["Laceraciones brutales"] = {
411437,
},
["[DNT] Slam Screenshake"] = {
411440,
},
["[DNT] Summon Bolt 002"] = {
411441,
},
["[DNT] Summon Bolt 003"] = {
411442,
},
["[DNT] Summon Bolt 004"] = {
411443,
},
["[DNT] Summon Bolt 005"] = {
411444,
},
["[DNT] Summon Bolt 006"] = {
411446,
},
["Ritual of Summoning - Summon Portal [DNT]"] = {
411447,
415241,
},
["Ysergle"] = {
411448,
},
["[DNT] Peeved Despawn Bolts Ping"] = {
411450,
},
["Cosmetic - Taking Notes, Drogbar"] = {
411451,
},
["Velocidad de caracol"] = {
411454,
411564,
},
["[DNT] Exposed Bolt Despawn"] = {
411455,
},
["Pasos babosos"] = {
411459,
},
["Baba de Azmerloth"] = {
411460,
},
["[DNT] Test Spell: Missile"] = {
411462,
},
["Ataques de Fyrakk: Precarga de humo"] = {
411463,
},
["Caracolitis"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Desactivar elementos"] = {
411472,
},
["Olor fétido"] = {
411473,
},
["Desechar guijarro"] = {
411474,
},
["Scan Target Cancel [DNT]"] = {
411475,
},
["Polvo de guijarro"] = {
411484,
},
["Tirar de tornillo expuesto"] = {
411495,
},
["Preparando girocóptero"] = {
411497,
},
["[DNT] Pull Exposed Bolt Beam"] = {
411498,
},
["Vuelos artificiales"] = {
411502,
},
["[DNT]Gold Spell Effect"] = {
411506,
},
["[DNT] Summon Smelly Object Trigger"] = {
411522,
},
["[DNT] Q07a - RP Finished Aura"] = {
411524,
},
["[DNT] Exit"] = {
411525,
448798,
},
["Aura de sonido"] = {
411529,
1246509,
},
["Círculo rejuvenecedor"] = {
411541,
411544,
414599,
},
["[DNT] Q07xa - On Accept"] = {
411543,
},
["Portal temporal a Lordaeron"] = {
411545,
},
["[DNT] Pressure Plate On"] = {
411546,
},
["[DNT] Pressure Plate Off"] = {
411548,
},
["Channel Interrupt Proxy [DNT]"] = {
411549,
},
["Entrégale el mapa a Myrrit"] = {
411553,
414403,
},
["[DNT] Drogbar Weights"] = {
411554,
},
["Portal temporal a Periferia de los Eones"] = {
411555,
},
["[DNT] Exposed Bolt 001 Removed Ping"] = {
411557,
},
["[DNT] Exposed Bolt 002 Removed Ping"] = {
411558,
},
["[DNT] Exposed Bolt 003 Removed Ping"] = {
411559,
},
["[DNT] Exposed Bolt 004 Removed Ping"] = {
411560,
},
["[DNT] Exposed Bolt 005 Removed Ping"] = {
411561,
},
["[DNT] Exposed Bolt 006 Removed Ping"] = {
411562,
},
["Escorpión de cristal vil"] = {
411565,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Lanzar cristal vil"] = {
411570,
411571,
},
["Cupón a la cueva Bandera comprado"] = {
411572,
},
["Magmomida"] = {
411573,
},
["Altar of Storms Teleport [DNT]"] = {
411574,
},
["Escarglotón"] = {
411581,
},
["Tormenta de dinamita"] = {
411585,
411586,
411587,
},
["Topodora 3000"] = {
411588,
411589,
},
["Recientemente escaneado"] = {
411592,
},
["[DNT] Stink Cloud"] = {
411598,
411963,
424554,
},
["[DNT] Kagni Visuals"] = {
411599,
},
["Olor horrible"] = {
411600,
},
["Símbolo de amistad"] = {
411602,
},
["Hervor"] = {
411607,
},
["Beta Despawn [DNT]"] = {
411611,
},
["[DNT] Anvil Visual"] = {
411612,
},
["Establecer mapa de piedra angular: La Cumbre del Vórtice"] = {
411613,
},
["Impacto elemental"] = {
411618,
},
["[DNT] Credit: Final Boss Room Entry Reached"] = {
411620,
},
["[DNT] Q08 - Wagon Entrance Scene"] = {
411621,
},
["Explosión ley"] = {
411625,
},
["[DNT] Q08 - Wagon Entrance Scene - Abandon"] = {
411627,
},
["Cadenas ardientes"] = {
411633,
},
["Escultor volcánico"] = {
411634,
},
["Huevo revuelto"] = {
411638,
},
["Capón empapado"] = {
411644,
},
["Frost Orb [DNT]"] = {
411645,
},
["Fire Orb [DNT]"] = {
411646,
},
["[DNT] Candle Visual"] = {
411651,
},
["Estandarte de pesadilla"] = {
411653,
},
["Seated (Ground) Talk>Talk [DNT]"] = {
411654,
},
["Conversation Aura: Seated Talk - Niffen [DNT]"] = {
411655,
},
["Recuperar bocetos"] = {
411656,
411662,
411663,
411665,
},
["Argumentos firmes"] = {
411658,
411667,
},
["Baa'lial"] = {
411660,
411791,
},
["Arrogancia dominante"] = {
411661,
},
["Flame intro bolt [DNT]"] = {
411664,
},
["[DNT] Scrolls Visual"] = {
411668,
},
["[DNT] Experiment Visual"] = {
411683,
},
["Invocar pluma"] = {
411685,
},
["Cancel Frost [DNT]"] = {
411686,
},
["Cancel Fire [DNT]"] = {
411687,
},
["[DNT] Shortcut Switch FX"] = {
411689,
},
["[DNT] Djrumming"] = {
411690,
},
["Progreso de objetivos"] = {
411691,
},
["[DNT] Summon Crystal Worm"] = {
411694,
},
["Extinguir escarcha"] = {
411696,
411702,
411768,
},
["Llama anticongelante"] = {
411698,
411705,
},
["Mordedura babeante"] = {
411700,
},
["Formar a Salverun"] = {
411706,
412013,
},
["Sentidos primigenios"] = {
411710,
},
["[DNT] RP Conduit Visual Aura"] = {
411723,
},
["Coraza obsidiana"] = {
411725,
},
["[DNT] Summon Hearthstone Card"] = {
411726,
},
["Conjunto: Capa y caperuza de animosidad"] = {
411727,
},
["Combinar fragmentos"] = {
411729,
411838,
450842,
},
["Invocar a Djaruun"] = {
411740,
},
["[DNT] Disarm"] = {
411741,
413609,
420662,
420675,
},
["Visión total"] = {
411745,
420845,
421141,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["Fragmentos de elementium"] = {
411747,
411748,
411749,
411750,
},
["[DNT] Trash Worldstate Check"] = {
411751,
},
["Flame Intro Explosion [DNT]"] = {
411752,
},
["Minister of Air VFX"] = {
411753,
},
["[DNT]Kill Trash"] = {
411757,
411758,
},
["Flame Intro Bolt Aura [DNT]"] = {
411759,
414810,
},
["Shadow intro bolt [DNT]"] = {
411760,
},
["Shadow Intro Bolt Aura [DNT]"] = {
411761,
414811,
},
["Shadow Intro Explosion [DNT]"] = {
411762,
},
["Explosión infinita"] = {
411763,
},
["Muuurrrrrrrrrrrrrrrrgle"] = {
411765,
},
["Visual: Wrathion Reading [DNT]"] = {
411766,
},
["[DNT] Wrathion Tome - Gives To Player"] = {
411771,
},
["[DNT] Wrathion Tome - Player Has"] = {
411772,
},
["Dejar pelota de lava"] = {
411776,
},
["[DNT] Q02 - Despawn Clone"] = {
411779,
},
["Cancel Fire Charge [DNT]"] = {
411781,
},
["Cancel Frost Charge [DNT]"] = {
411782,
},
["Piedra de alma en la cabeza"] = {
411783,
},
["¡Abordaje!"] = {
411786,
411790,
},
["Test Summon"] = {
411788,
},
["[DNT] Cancel Invis"] = {
411789,
},
["Castigo de pilón"] = {
411792,
},
["Anillo llameante de alarde"] = {
411794,
411826,
411827,
411831,
411833,
411846,
},
["[DNT] Pylon Knockback"] = {
411796,
},
["[DNT] Honeypelt Throws Bait"] = {
411797,
},
["Moco trepador"] = {
411798,
411799,
},
["Mota de Nasz'uro"] = {
411800,
412624,
412637,
},
["Escamas envolventes de Voraxian"] = {
411801,
},
["Verificación de jugador"] = {
411806,
1310091,
1310093,
},
["Frenesí de Fyrakk"] = {
411807,
411810,
411812,
},
["Eyección de baba"] = {
411808,
411811,
411813,
},
["[DNT] Neltharion Hologram Replay"] = {
411815,
},
["[DNT] Q07a - Sabellian Ping"] = {
411816,
},
["10.1 Fyrakk Assaults - Fyrakk is Approaching - Player Visual (ZTO)"] = {
411818,
},
["Transición a Zskarn dracónido mutado VO"] = {
411819,
},
["Transición a Zskarn dracthyr VO"] = {
411820,
},
["[DNT] Q07xa - Clear Aura"] = {
411822,
},
["[DNT] Interact: Instigator Aura"] = {
411823,
},
["Neutralizar cargas"] = {
411828,
411829,
},
["Guijarro de cueva"] = {
411834,
411835,
411836,
411840,
411870,
},
["Ruinas en llamas"] = {
411837,
411839,
411842,
},
["Q05 - Fin de escena EeTR"] = {
411844,
412616,
},
["Llamar al gusano de magma"] = {
411847,
},
["[DNT] Swimming in Lava"] = {
411857,
},
["Teletransporte a Sarkareth"] = {
411861,
},
["Bilis ácida"] = {
411862,
},
["Alta definición de sonido"] = {
411863,
},
["See 1 [DNT]"] = {
411864,
},
["See 2 [DNT]"] = {
411865,
412319,
},
["See 3 [DNT]"] = {
411866,
},
["See 0 [DNT]"] = {
411867,
},
["Map Hint [DNT]"] = {
411868,
},
["[DNT] Aberrus - Rashok - Sound Boost - Test"] = {
411869,
},
["Aterrizaje siniestro"] = {
411872,
411873,
411874,
411877,
},
["Aplica hebilla de acero ensombrecida"] = {
411897,
411898,
411899,
},
["Líquido umbrío"] = {
411900,
},
["Bote de sombras"] = {
411901,
411902,
411903,
411904,
},
["Hervor de llamarada"] = {
411905,
},
["Bote de llamas"] = {
411906,
411907,
411908,
411909,
},
["Consumir llama de las sombras"] = {
411912,
},
["Escape de llama de las sombras"] = {
411913,
},
["Grand Vizier Ertan VFX"] = {
411915,
},
["Golpe de fuego aterrador"] = {
411916,
},
["Emisión de fuego aterrador"] = {
411917,
411918,
},
["Aceroinfernal destrozado"] = {
411921,
413141,
},
["Fauces perforadoras"] = {
411923,
411924,
},
["Elevación cósmica"] = {
411927,
411928,
412599,
412600,
},
["Rocabatido de bayarraíz"] = {
411931,
},
["Imán de campo desesperado"] = {
411933,
},
["Motilidad magnética"] = {
411934,
},
["Arenas vigorizantes"] = {
411935,
411937,
},
["[DNT] Pylon Ping"] = {
411936,
},
["[DNT] Pylon Explosion"] = {
411939,
413792,
},
["[DNT] Robot Explosion"] = {
411941,
},
["<DNT> Main Console"] = {
411943,
},
["<DNT> Ore Processors"] = {
411945,
},
["Ayuda milenaria"] = {
411949,
411952,
412029,
},
["Tejeportal"] = {
411954,
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["Defensa milenaria"] = {
411969,
},
["Escamas recogidas"] = {
411984,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Cronofundición"] = {
411994,
412393,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
421433,
},
["Ataque cuerpo a cuerpo tempotenciado"] = {
412011,
412017,
},
["Temporción"] = {
412012,
412044,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
},
["Grímpola de obsidiana"] = {
412015,
},
["Acechando presa"] = {
412021,
412022,
415954,
1282382,
},
["[DNT] Test Sound VO Mono with Stereo Sweetener"] = {
412026,
},
["Quemadura cronal"] = {
412027,
},
["Light Trigger - Player"] = {
412037,
},
["¡Aparece el Goblin del tesoro!"] = {
412038,
},
["Carga de lava"] = {
412046,
412047,
423406,
423410,
423411,
},
["Light Maintain Aura - Player"] = {
412048,
},
["Desgarratiempo"] = {
412052,
412055,
412060,
412063,
412065,
412099,
412110,
412111,
412125,
412126,
},
["Vínculo infinito"] = {
412061,
},
["Análisis termal"] = {
412062,
},
["Proyectil de sangre"] = {
412068,
412071,
},
["[DNT]Deactivate Dragonfire Traps Aura"] = {
412070,
},
["DNT Treasure Goblin Portal"] = {
412076,
},
["[DNT] Deep Breath"] = {
412082,
412085,
},
["[DNT] Evil Chromie Trash Gun Robot Spawn - Add Gun"] = {
412086,
},
["Draco ala abisal de gruta"] = {
412088,
},
["Pisotear criatura"] = {
412094,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["Estudios sísmicos"] = {
412104,
412105,
412119,
412124,
},
["Resistencia magnética"] = {
412106,
},
["[DNT] Player Cast Robot Magnet Aura - Exit"] = {
412108,
},
["Paseo turístico"] = {
412112,
412654,
},
["Orbe de Contemplación"] = {
412128,
412129,
412130,
412131,
418418,
418435,
},
["Golpe temporal"] = {
412135,
412136,
412137,
412138,
},
["Agregar afijo de piedra angular: Con escudo"] = {
412150,
},
["Raíces sujetadoras profundas"] = {
412151,
412155,
412157,
412162,
412163,
412173,
},
["Oscuridad sombría"] = {
412152,
412154,
},
["Unmarred Lasher Visual"] = {
412153,
},
["Cancelar oscuridad"] = {
412158,
},
["Resiliencia luminosa"] = {
412168,
},
["Mordisqueo incesante"] = {
412172,
},
["Desvío de magma"] = {
412176,
},
["Vómito de piedritas"] = {
412177,
412186,
412187,
412213,
},
["Gigaexplosión de electricarga"] = {
412200,
412225,
},
["Tormenta de arena envolvente"] = {
412212,
412215,
412238,
412242,
412244,
412246,
412708,
412709,
414922,
},
["Colocando piedras"] = {
412216,
},
["Emberthal Ch2 Singed  on accept Event"] = {
412217,
},
["Ventaja oscura"] = {
412222,
},
["Baba babosa"] = {
412226,
412227,
},
["Vigía de sanación herido"] = {
412229,
},
["Salva de descargas de cohetes"] = {
412233,
412239,
},
["Espada envenenada"] = {
412235,
412240,
451758,
1239775,
},
["Carrera al cajón"] = {
412241,
},
["Desplazamiento arcano"] = {
412252,
412275,
412276,
},
["Puñetazo estático"] = {
412262,
},
["Luz persistente"] = {
412265,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["Levantamiento arcano"] = {
412284,
412289,
},
["Tormenta de flama oscura"] = {
412288,
412310,
412620,
},
["[DNT] Alt Faction You"] = {
412291,
412292,
412295,
},
["[DNT] Alt Faction Tabard"] = {
412297,
},
["Carnada para criatura colocada hace poco"] = {
412299,
},
["Haz limpiador de impurezas"] = {
412301,
},
["Plumas de flama oscura"] = {
412312,
412313,
412332,
},
["Limpiador de impurezas"] = {
412315,
},
["¡Salir volando!"] = {
412320,
},
["Forma"] = {
412321,
},
["Torpe"] = {
412323,
},
["[DNT]Zskarn Achievement Tracker"] = {
412327,
},
["Capitán celestial Kragg"] = {
412329,
},
["Veneno verde"] = {
412334,
},
["Iluminar objeto personal (5 cargas)"] = {
412347,
},
["Gasa temporal potenciada"] = {
412350,
412359,
421447,
},
["[DNT] Death Transformation"] = {
412357,
},
["[DNT] Madam Shadow's Soulstone NPC Cast"] = {
412358,
},
["Ráfaga calcificadora"] = {
412360,
412361,
},
["Luz de Attica"] = {
412363,
426361,
},
["Tierra destructiva"] = {
412366,
412370,
412372,
412394,
420476,
420477,
420481,
},
["Sondaluz cegadora"] = {
412368,
},
["Casquete de polvo"] = {
412371,
},
["Arenas mareantes"] = {
412378,
},
["[DNT]Curse Kill Credit"] = {
412380,
},
["Arrojar luz"] = {
412381,
412382,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Glup"] = {
412389,
},
["Aullidos aterrorizadores"] = {
412402,
},
["Amalgama volátil"] = {
412403,
413342,
},
["[DNT] Molten Vortex"] = {
412407,
},
["Fuera de juego"] = {
412408,
},
["Alquimia gastronómica"] = {
412414,
412415,
},
["Rádula cristalina"] = {
412420,
412459,
},
["Mugre asquerosa"] = {
412431,
},
["Evacuación gastronómica"] = {
412436,
},
["Salto largo"] = {
412441,
412444,
412446,
412460,
412463,
},
["DNT Countdown Timer"] = {
412445,
430559,
1238959,
1240032,
1320111,
},
["Garras desolladoras"] = {
412448,
412449,
},
["[DNT] Thomas Finds Stone Conversation"] = {
412451,
},
["Taladro arcano"] = {
412455,
412457,
412461,
412462,
412465,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["[DNT] Cover Death Transformation"] = {
412472,
},
["Sobrecarga volcánica"] = {
412474,
412476,
412482,
412490,
},
["Sombrero de criomántico"] = {
412484,
},
["Lenguas de llamas"] = {
412486,
},
["Sombrero de piromántico"] = {
412487,
},
["Pez barriga"] = {
412489,
},
["Sombrero de archimago"] = {
412491,
},
["Arbrazedón"] = {
412492,
412493,
412494,
},
["Piernas de acero"] = {
412495,
412496,
},
["Charco estancado"] = {
412497,
412498,
},
["Aura: aroma a canela"] = {
412512,
},
["[DNT] Summon Legion You"] = {
412515,
},
["Aura: aroma invisible"] = {
412517,
},
["[DNT] Cancel Legion You Aura"] = {
412520,
},
["Ganador - Pulso"] = {
412523,
},
["Grímpola de Leyenda obsidiana"] = {
412530,
},
["Senda de los Naaru"] = {
412555,
},
["Ganador - Pose"] = {
412561,
421062,
},
["Ganador - Pose b"] = {
412568,
},
["[DNT]Conduit Stalker Inactive Visual Aura"] = {
412575,
},
["[DNT] Kill Credit: Suzannah Soulstone"] = {
412576,
},
["[DNT] Thomas Reunites With Suzannah"] = {
412577,
},
["[DNT]Conduit Stalker Active Visual Aura"] = {
412578,
},
["(DNT) Travel Instantly to Valdrakken"] = {
412579,
},
["Reducción oculta"] = {
412585,
412586,
},
["[DNT] Cultist Stuns Thomas"] = {
412588,
414012,
},
["Liberando alma"] = {
412592,
413009,
413032,
},
["[DNT] Kill Credit: Gina Soulstone"] = {
412594,
},
["[DNT] Kill Credit: Joel Soulstone"] = {
412596,
},
["Sombrero de druida"] = {
412606,
},
["[DNT] Headless Horseman Spawn Cosmetic"] = {
412608,
},
["[DNT] Complete Quest Cancels"] = {
412615,
},
["[DNT] Shadowflame Tank Broken"] = {
412617,
},
["Paso de ébano"] = {
412618,
},
["Dummy - Interact Spell on Creature Record [DNT]"] = {
412619,
},
["Chorro de llama de las sombras"] = {
412622,
412627,
412628,
},
["Derrame de llama de las sombras"] = {
412625,
},
["Estandarte de la Llama Hendida"] = {
412626,
412631,
412633,
},
["[DNT] Laura's Test Spell"] = {
412630,
},
["Light Maintain Aura - Small"] = {
412634,
442506,
},
["Aportar remanente radiante"] = {
412635,
412638,
415778,
415780,
416073,
416074,
416100,
416859,
426045,
426083,
426092,
426119,
426128,
426135,
426139,
426163,
426164,
431254,
431257,
431260,
431261,
431262,
431945,
431947,
432019,
432020,
433208,
433209,
433210,
433321,
436872,
436873,
436877,
436912,
436914,
436915,
436916,
442523,
442524,
},
["Ajuste de tamaño"] = {
412639,
442504,
},
["Light Trigger - Small"] = {
412640,
442563,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Transfigurador etéreo"] = {
412643,
},
["Light Maintain Aura - Large"] = {
412646,
442514,
},
["Light Maintain Aura - Biggest"] = {
412647,
442515,
},
["Light Trigger - Large"] = {
412649,
442582,
},
["Light Trigger - Biggest"] = {
412650,
442586,
},
["[DNT] Legion You Gear"] = {
412659,
},
["Ola destructiva"] = {
412661,
},
["[DNT] Flame Additive"] = {
412663,
},
["[DNT] Shadow Additive"] = {
412664,
},
["Tomando oro"] = {
412665,
},
["Light Maintain Aura - Medium"] = {
412666,
442509,
},
["Light Trigger - Medium"] = {
412667,
442574,
},
["Pinzamiento pequeño"] = {
412669,
},
["[DNT] Base Sword visual"] = {
412670,
},
["Muchos pinzamientos"] = {
412672,
412674,
},
["[DNT] Sword Transform Trigger"] = {
412676,
},
["Aura Stack"] = {
412677,
442519,
},
["Pinzamiento grande"] = {
412678,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
