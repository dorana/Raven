local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["[DNT]Complete Beetle Ranch Tracking Quests"] = {
434262,
},
["Aroma sanguino"] = {
434263,
},
["Erupción de Tragoceniza"] = {
434264,
},
["Rope Beam [DNT]"] = {
434265,
},
["Cambiar enfoque"] = {
434266,
},
["Salpicadura patuna"] = {
434268,
434269,
},
["Golpe de lanza de Faerin"] = {
434277,
},
["10.2.5 Ann de HS - Mesa de HS - Taburete - Sentarse en taburete"] = {
434278,
},
["Sujetando la mecha"] = {
434279,
450651,
450652,
450653,
},
["Eco de Renilash"] = {
434281,
434299,
},
["Convertirse en sombra"] = {
434283,
},
["[DNT]Ping Beetle Aura"] = {
434286,
},
["Leyendo el catálogo"] = {
434292,
},
["Bombardeos"] = {
434300,
434301,
434319,
434473,
434481,
441661,
442161,
443788,
},
["[DNT]Scarab Lord Energy"] = {
434302,
},
["Hospitalidad oriental"] = {
434303,
},
["[DNT]Scarab Lord Power Bar Color"] = {
434304,
},
["Arañita territorial"] = {
434311,
440396,
1277788,
},
["[DNT] Actor Dispute Delay 01D"] = {
434328,
},
["[DNT] Actor Dispute Delay 02D"] = {
434329,
},
["[DNT] Ping Guardian"] = {
434337,
441389,
442326,
443587,
445939,
448320,
448945,
471224,
1238268,
1261479,
1268968,
},
["[DNT] 11.0 Z1 - Theater - Build the Set Increment (RPS)"] = {
434338,
},
["Cristal de Cargahonda"] = {
434339,
},
["[DNT] Currency Reward"] = {
434340,
434341,
},
["Apply Poultice Poison Splash [DNT]"] = {
434349,
},
["Invocar patos"] = {
434351,
434352,
},
["Ataduras sureki"] = {
434353,
441584,
441667,
442384,
442449,
442632,
442814,
442863,
},
["Destello de ascuas"] = {
434360,
434362,
434363,
},
["[DNT] CTF Turn In Circle Visual"] = {
434368,
},
["[DNT] Horde Capture"] = {
434375,
},
["Barrica de hidromiel de Tragoceniza"] = {
434378,
437172,
},
["¡Ayuda!"] = {
434379,
434386,
},
["Sobrescribiendo proyectores de sombras"] = {
434380,
},
["[DNT] Holographic Emitter Projection"] = {
434389,
},
["Escudando"] = {
434394,
},
["Ácido rodante"] = {
434401,
434406,
434407,
434410,
434441,
439786,
439789,
439790,
439791,
455399,
459648,
},
["Event if Ch3 Q08a/b Both Accepted [DNT]"] = {
434411,
},
["Banda despierta"] = {
434417,
},
["[DNT] Grave Res Monitor"] = {
434419,
},
["Segadora revolucionada"] = {
434421,
},
["Carga de relámpago"] = {
434432,
434439,
434466,
457347,
457352,
},
["Golpe de garfio"] = {
434437,
468587,
},
["Waterworks Final Lever Activation Credit [DNT]"] = {
434440,
},
["Forma oculta"] = {
434448,
},
["Rescue Arathi Villager  [DNT]"] = {
434450,
434472,
},
["Jefe del mundo: Strunraan"] = {
434451,
},
["Jefe del mundo: Basrikron"] = {
434452,
},
["Colocar cenizamiel pegajosa"] = {
434453,
},
["Jefe del mundo: Bazual"] = {
434455,
},
["Jefe del mundo: Liskanoth"] = {
434456,
},
["Jefe del mundo: ancianos zaqali"] = {
434457,
},
["Jefe del mundo: Aurostor"] = {
434458,
},
["Rinoceronte blindado infinito"] = {
434462,
},
["Rescue Arathi Villager [DNT]"] = {
434463,
},
["Colocar Tragoceniza hirviente"] = {
434464,
},
["Colocar polen explosivo"] = {
434467,
},
["Garfasueño sañoso"] = {
434470,
434477,
},
["[DNT] RP Chat Bubble on Wrathion"] = {
434478,
},
["[DNT] Finale Client Scene - Unit Kill Credit"] = {
434480,
},
["Airship Client Scene"] = {
434483,
434797,
},
["Escenas relativas"] = {
434490,
437144,
},
["[DNT] Scene Complete"] = {
434491,
1261257,
},
["Summon Spiders on Infested Worm Death [DNT]"] = {
434494,
},
["Marca de la luna"] = {
434496,
434497,
434499,
434501,
},
["[DNT] Serving Cinderbrew"] = {
434502,
},
["Engullir Tragoceniza"] = {
434505,
},
["Hasta arriba de Tragoceniza"] = {
434507,
},
["[DNT] Ladder Interact Kill Credit"] = {
434509,
},
["11.0 Z2 - Nivel máximo - Cap. 3 - Estación de Bombeo - Tornado de agua"] = {
434510,
},
["Defense Credit [DNT]"] = {
434511,
},
["[DNT] Teleport Out Of Scenario"] = {
434513,
434515,
464530,
},
["Meadery Defense [DNT]"] = {
434514,
},
["Pausar preparativos"] = {
434517,
},
["Eliminar defensa"] = {
434525,
},
["Canal de WAShovelLoop w/ Shovel"] = {
434529,
1251327,
},
["Cosmetic Dead Drowned (DNT)"] = {
434531,
},
["Ámbar sólido"] = {
434536,
},
["Ámbar mortal"] = {
434537,
},
["Ámbar rápido"] = {
434538,
},
["Ámbar magistral"] = {
434539,
},
["Ámbar versátil"] = {
434540,
},
["Esmeralda mortal"] = {
434541,
},
["Esmeralda rápida"] = {
434542,
},
["Esmeralda magistral"] = {
434543,
},
["Esmeralda versátil"] = {
434544,
},
["Ónice mortal"] = {
434545,
},
["Ónice rápido"] = {
434546,
},
["Ónice magistral"] = {
434547,
},
["Ónice versátil"] = {
434548,
},
["Rubí mortal"] = {
434549,
},
["Rubí rápido"] = {
434550,
},
["Rubí magistral"] = {
434551,
},
["Rubí versátil"] = {
434552,
},
["Zafiro mortal"] = {
434553,
},
["Zafiro rápido"] = {
434554,
},
["Zafiro magistral"] = {
434555,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 3 (RPS)"] = {
434556,
},
["[DNT] RP Chat Bubble on Kalecgos"] = {
434557,
},
["Huevo de reptador"] = {
434558,
},
["Zafiro versátil"] = {
434563,
},
["[DNT] Spider Vehicle"] = {
434564,
},
["Disparar telaraña"] = {
434571,
1232646,
},
["Adjust Credit [DNT]"] = {
434572,
},
["Empujar vagoneta vacía"] = {
434575,
},
["Estupor ácido"] = {
434576,
439787,
},
["Reset Credit [DNT]"] = {
434580,
},
["Charcos minerales"] = {
434581,
448314,
},
["Cancel Defense Scene [DNT]"] = {
434585,
},
["[DNT] Spiderling Summon"] = {
434590,
434591,
434592,
},
["[DNT] RP Chat Bubble on Shaw"] = {
434594,
},
["[DNT] Self Web Spinning"] = {
434596,
},
["Defense Blocker [DNT]"] = {
434597,
},
["Trampas de acero"] = {
434598,
434642,
434679,
434680,
434681,
434682,
434683,
434684,
449137,
449138,
449181,
449189,
449195,
450579,
1226270,
},
["[DNT] RP Chat Bubble on Emberthal"] = {
434601,
},
["[DNT] Summon Vehicle"] = {
434605,
436212,
},
["Teleport Down [DNT]"] = {
434616,
},
["Pluma de tormengrajo"] = {
434625,
},
["[DNT] Mask Carved"] = {
434626,
454569,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 5 (RPS)"] = {
434629,
},
["Event if Ch3 Q02a/b Both Accepted [DNT]"] = {
434641,
435225,
},
["Baño de minerales"] = {
434646,
434647,
434648,
},
["Bombas arathi"] = {
434653,
434655,
434726,
},
["[DNT] Summon Nerubian"] = {
434658,
},
["Jump to Random Location [DNT]"] = {
434660,
},
["Cosmetic Blue Aura [DNT]"] = {
434663,
},
["View Telescope [DNT]"] = {
434665,
},
["Bomba arathi chispeante"] = {
434668,
},
["Soltar bomba arathi"] = {
434669,
},
["Dardo necrótico"] = {
434673,
},
["[DNT] Drink Tray"] = {
434685,
},
["Miedo de explorador"] = {
434686,
},
["Coraje de explorador"] = {
434687,
},
["Soltar bebidas"] = {
434692,
434694,
470006,
470007,
},
["Favor de los tormengrajos"] = {
434696,
434708,
434843,
461849,
461868,
465354,
},
["Llevar terráneo"] = {
434699,
434719,
434720,
},
["Desenfundado rápido"] = {
434701,
},
["Lanzamiento de Tragoceniza"] = {
434704,
434706,
434707,
},
["Ablandado"] = {
434705,
},
["Cancel Carry Earthen [DNT]"] = {
434716,
},
["Zekvir"] = {
434718,
463425,
464114,
470782,
},
["(DNT) Swirling Debris"] = {
434729,
},
["[DNT] Summon Rock Elementals"] = {
434730,
},
["Feromonas de Azj-Kahet"] = {
434733,
434977,
434978,
434980,
434981,
434982,
434983,
443240,
443248,
443295,
},
["P2 Health Trigger"] = {
434735,
434976,
},
["Bomba de fuego antihongos"] = {
434736,
},
["Elogios del chef"] = {
434743,
434745,
},
["Lanzar silla"] = {
434756,
434758,
1264263,
1264310,
1264315,
1264320,
},
["[DNT] Summon Elemental Visual"] = {
434759,
},
["[DNT] Aggro Ping"] = {
434760,
434810,
434811,
434812,
},
["TBD Earthen DPS Trinket effect"] = {
434764,
},
["Marca de segador"] = {
434765,
436304,
439594,
439843,
448473,
},
["TBD Earthen DPS Trinket Spell"] = {
434768,
},
["Discurso apocalíptico"] = {
434769,
434770,
},
["Transcendencia: Espíritus vinculados"] = {
434774,
},
["Competición carnívora"] = {
434776,
434778,
434799,
434803,
441155,
449268,
457668,
458129,
458458,
470667,
},
["Air Sand Elemental Channel [DNT]"] = {
434780,
},
["Destruir la telaraña"] = {
434781,
434783,
434785,
442227,
442243,
},
["Polen explosivo"] = {
434784,
},
["Ground Credit [DNT]"] = {
434787,
},
["Large Credit [DNT]"] = {
434788,
},
["Play ATU Client Scene"] = {
434789,
434809,
474185,
},
["Flying Credit [DNT]"] = {
434790,
},
["Play ATU ARTC part 2"] = {
434791,
},
["Saltito"] = {
434792,
},
["Tromba resonante"] = {
434793,
434796,
439347,
},
["Cuerda de la Liga de Expedicionarios"] = {
434794,
443458,
444733,
444734,
444738,
444739,
446021,
459223,
1217163,
1220720,
1220722,
1247736,
},
["[DNT] Cancel Minigame"] = {
434795,
446037,
},
["Retroceso de pinchoenjambre"] = {
434798,
446036,
},
["Berrido horripilante"] = {
434802,
},
["[DNT] Passenger Ping"] = {
434820,
434823,
},
["Attack Blocker [DNT]"] = {
434825,
},
["Cancel Attack Blocker [DNT]"] = {
434826,
},
["Adoctrinamiento vociferante"] = {
434829,
434832,
},
["10.2.5 HSAnn - HS Spell  - Wounded"] = {
434836,
},
["10.2.5 HSAnn - HS Minion  - Transform - Charged Devilsaur"] = {
434840,
},
["[DNT] 11.0 Z1 - Max Level - 01B - Phasing Undo"] = {
434845,
},
["Generic - WAHammer"] = {
434847,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Triage Conversation"] = {
434850,
},
["TBD Earthen Flower"] = {
434852,
},
["[DNT] 11.0 Z1 - Max Level - Triage Conversation Ends"] = {
434853,
},
["[DNT] Void Zone - Teleport - Game - With Fall"] = {
434861,
},
["[DNT] Void Zone - Teleport - Game - With Glide"] = {
434862,
},
["¡Aterrizaje forzoso!"] = {
434863,
},
["[DNT] Fall - Land- Explosion"] = {
434866,
},
["[DNT] 11.0 Z1 - Max Level - Lufsela Cornered"] = {
434870,
},
["[DNT] Void Zone - Ride Squad Leader Vehicle"] = {
434872,
},
["[DNT] Webbed Up Visual"] = {
434873,
},
["[DNT] 11.0 Z1 - Max Level - Lufsela Recruitment Conversation Ends"] = {
434874,
},
["Canalización de trabajo con piqueta"] = {
434875,
},
["[DNT] Player Vehicle Aura - Barrel"] = {
434878,
},
["[DNT] Ride Party Leader"] = {
434879,
},
["Bomba estrella"] = {
434880,
434892,
434894,
434908,
434972,
434975,
435029,
435030,
435031,
435032,
435033,
435034,
1215075,
1215085,
},
["[DNT] Teleport to Party Leader"] = {
434885,
},
["Objeto de prueba A"] = {
434886,
434891,
},
["Objeto de prueba B"] = {
434887,
434893,
434895,
434897,
434899,
},
["[DNT] Barrel Glider"] = {
434902,
},
["Segador nefasto"] = {
434905,
441733,
443761,
},
["DNT In the game!"] = {
434911,
},
["Cheat to Hunger Phase"] = {
434913,
},
["Sombrero de fumigador"] = {
434916,
},
["Zirix Credit [DNT]"] = {
434917,
},
["¡Acaba con Zirix!"] = {
434918,
},
["Rápido y doloroso"] = {
434919,
443560,
469169,
},
["Descarga sin calibrar"] = {
434921,
435516,
},
["Influencia persistente"] = {
434923,
434926,
},
["Sacudido recientemente"] = {
434925,
},
["Void Swirl Visual [DNT]"] = {
434952,
},
["[DNT] Lufsela Guardian"] = {
434955,
},
["[DNT] Lufsela Guardian Aura"] = {
434956,
},
["[DNT] 11.0 Z1 - Max Level - 01C - Phasing Undo"] = {
434958,
},
["Firmeza de los picos"] = {
434970,
437152,
456303,
},
["P3 Health Trigger"] = {
434984,
434985,
},
["Olisquear trufas"] = {
434989,
},
["[DNT] 11.0 Z1 - Max Level - 01D - Phasing Undo"] = {
434991,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Phasing Undo"] = {
434992,
},
["[DNT]Generic One-off Heart Visual"] = {
434997,
},
["Filetes al punto"] = {
434998,
434999,
435000,
435003,
435004,
},
["Ataque asfixiante"] = {
435005,
},
["Torrente de muerte gélida"] = {
435010,
439539,
},
["[DNT] Hold"] = {
435019,
474099,
1216187,
1216857,
1217007,
1217319,
},
["[DNT] Absorb Time"] = {
435026,
},
["Desenredándose"] = {
435028,
446926,
458494,
1292242,
1296386,
1296390,
1296393,
1314014,
1314070,
},
["Vial de aceite esencial"] = {
435035,
435055,
455009,
},
["El abrazo del Vacío"] = {
435041,
},
["Disco dorado"] = {
435044,
},
["Quemanieblas mogu"] = {
435082,
},
["Surfista del cielo"] = {
435084,
},
["Bendición de la Llama sagrada"] = {
435088,
435093,
},
["Event if Ch3 Q08a/b Both Completed or ready to hand in [DNT]"] = {
435089,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Fly and Talk Conversation"] = {
435090,
},
["[DNT] 11.0 Z1 - Shraubendre Corkscrew (RPS)"] = {
435092,
},
["(DNT) dont use"] = {
435094,
},
["Machacar ladrillo de arcilla"] = {
435096,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["Corcel del viento gallardo"] = {
435103,
},
["Corcel del viento del bosque"] = {
435107,
},
["Corcel del viento de tormenta"] = {
435108,
},
["Surfista emplumado"] = {
435109,
},
["Sin propietario"] = {
435114,
},
["Quilen de mármol"] = {
435118,
},
["[DNT]Feral Beetle Dig Visual"] = {
435121,
},
["Grulla de montar lujosa"] = {
435124,
},
["Grulla de montar tropical"] = {
435125,
},
["Grulla de montar plateada"] = {
435126,
},
["Grulla de montar rosada"] = {
435127,
},
["Grulla de montar pálida"] = {
435128,
},
["Condimento del chef"] = {
435129,
435130,
435311,
},
["Cabra de montar de las nieves"] = {
435131,
},
["Cabrita de montar roja"] = {
435133,
},
["Delicioso"] = {
435135,
},
["Latigazo ponzoñoso"] = {
435136,
},
["[DNT] Player In Ulgrax Arena"] = {
435137,
},
["Entrar en la máquina - Abandonar"] = {
435140,
},
["Pacto del Libramorte"] = {
435141,
440476,
443920,
},
["Entrar en la máquina - Abandonar - Teletransporte"] = {
435142,
},
["Vociferador de cielos sangriento"] = {
435145,
},
["Pterrorala nocturno"] = {
435146,
},
["Pterrordáctilo de jade"] = {
435147,
},
["Gigante cobalto"] = {
435149,
},
["Gigante férreo vil"] = {
435150,
},
["Tigre de montar del Shadopan púrpura"] = {
435153,
},
["Sosteniendo miel ígnea"] = {
435155,
},
["Expulsión de Luz"] = {
435156,
},
["Mushan caminarríos"] = {
435160,
},
["Bestia mushan pellejopálido"] = {
435161,
},
["[DNT] Bronze Hands"] = {
435170,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Phasing Undo"] = {
435171,
435554,
},
["[DNT] Spark"] = {
435172,
1285712,
},
["[DNT] Growing"] = {
435174,
},
["[DNT] Timerunning Spawn"] = {
435176,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Despawn Clones"] = {
435181,
},
["[DNT] Champion of Eternus"] = {
435182,
},
["[DNT] Summon Eternus"] = {
435183,
},
["[DNT]Niffen Researcher"] = {
435184,
},
["Shadow Whirl Visual"] = {
435194,
},
["[DNT] Fall - Land - Explosion - Damage"] = {
435202,
},
["Waterworks - Wax Left Destruction Credit [DNT]"] = {
435207,
},
["[DNT] Unwind Injury - Cover"] = {
435209,
},
["[DNT] Void Zone - Teleport with Facing Script Effect"] = {
435216,
},
["Sloshmuck Wet Impact Dummy"] = {
435220,
},
["Luz cristalizada"] = {
435228,
435269,
},
["[DNT] Helm Credit - Dragonkin"] = {
435229,
},
["Blasfemita perspicaz"] = {
435230,
435488,
},
["Invocar a ZZ-01-47"] = {
435231,
435236,
441581,
441582,
441753,
441754,
},
["Domamiedo"] = {
435238,
435240,
435242,
},
["Frenesí putrefacto"] = {
435239,
},
["Eco cronológico"] = {
435263,
},
["Holoactivación de Dagran"] = {
435264,
},
["11.0 Z2 - Cap. 3 - M8 - Holocreación de Dagran"] = {
435266,
},
["Cosmetic Swirl"] = {
435267,
},
["Desatar vientofrey"] = {
435273,
435773,
},
["Carrying Plank [DNT]"] = {
435277,
},
["Carrying Plank B [DNT]"] = {
435281,
},
["Masa skardyn"] = {
435282,
},
["Shadowvein Power Substation Activation Credit [DNT]"] = {
435284,
},
["Modificadores de tanque"] = {
435285,
1266066,
1266073,
},
["Indumentaria: Carga de justicia implacable resplandeciente"] = {
435299,
},
["Indumentaria: Carga de justicia implacable de luz de luna"] = {
435300,
},
["Emisión tóxica"] = {
435301,
},
["Emisión tóxica (daño)"] = {
435302,
},
["Kill Credit and Summon"] = {
435303,
},
["Propagar sombras"] = {
435304,
435305,
435307,
435309,
},
["Eternal Flame Corrupted [DNT]"] = {
435306,
},
["Carrerilla ligera"] = {
435308,
441804,
453563,
1248158,
},
["Cepo de vid"] = {
435310,
},
["Speech Client Scene"] = {
435315,
},
["[DNT] Speech Client Scene - Unit Kill Credit"] = {
435316,
},
["Blasfemita culminante"] = {
435318,
435500,
},
["Blasfemita esquiva"] = {
435319,
435501,
},
["Sangrita duradera"] = {
435320,
435550,
435551,
},
["Sangrita cognitiva"] = {
435321,
},
["Sangrita decidida"] = {
435322,
},
["Vial dorado"] = {
435323,
},
["Tallador de gemas grabado"] = {
435324,
},
["Lente decorativa"] = {
435325,
},
["Piedra veteada"] = {
435326,
},
["Prisma invertido"] = {
435327,
},
["Colisión descomunal"] = {
435328,
435341,
435342,
437824,
437841,
445123,
445290,
445291,
445292,
},
["Arena de cueva tamizada"] = {
435329,
},
["Cristal de energía ominoso"] = {
435330,
},
["Lente de enfoque elemental"] = {
435331,
461177,
461180,
461185,
461190,
461191,
461192,
461193,
},
["Piedra nula prismática"] = {
435332,
435992,
436023,
},
["Luz estelar capturada"] = {
435333,
460521,
460527,
460529,
},
["Engarce de joyero magnífico"] = {
435334,
438737,
},
["Prisma de ámbar algariano"] = {
435337,
},
["Prisma de esmeralda algariano"] = {
435338,
},
["Prisma de rubí algariano"] = {
435339,
},
["[DNT] Play Faerin Rallying Speech RTC"] = {
435340,
},
["Plantar semilla de Khaz Algar"] = {
435343,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["Mezclar miel y arcilla"] = {
435347,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Totem Backpack (RPS)"] = {
435364,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Remove Totem (RPS)"] = {
435365,
},
["Interactuar con el mortero"] = {
435368,
},
["Prisma de ónice algariano"] = {
435369,
},
["Prisma de zafiro algariano"] = {
435370,
},
["Lentes de aumento radiantes"] = {
435371,
},
["Lentes de aumento extravagantes"] = {
435372,
},
["Fragmento de embrujamiento"] = {
435373,
},
["Cristal de encantador"] = {
435374,
},
["Lupa para mano derecha"] = {
435375,
},
["Inspector de fuente de forjador"] = {
435376,
},
["Gafas de narrador"] = {
435377,
},
["Lentes de novelista"] = {
435378,
},
["Sortija maleable"] = {
435379,
},
["Colgante maleable"] = {
435380,
},
["Anillo de vinculación"] = {
435382,
},
["Guardapelo de gema fracturada"] = {
435383,
},
["Anillo de artesanía terránea"] = {
435384,
},
["Amuleto de artesanía terránea"] = {
435385,
},
["Sello de competidor algariano"] = {
435386,
},
["Amuleto de competidor algariano"] = {
435387,
},
["Iris de embellecimiento"] = {
435391,
435608,
},
["Blasfemia cúbica"] = {
435392,
438874,
},
["Noche sin estrellas"] = {
435405,
435411,
435413,
435414,
435415,
436705,
438113,
440709,
},
["Detonación de champiminas"] = {
435409,
},
["Agarrando al enemigo"] = {
435412,
},
["Presión subiendo..."] = {
435416,
},
["Trigger Aura"] = {
435417,
},
["Y subiendo..."] = {
435421,
},
["Selección azul"] = {
435422,
},
["Fuse Warning [DNT]"] = {
435424,
},
["[DNT] Override Honey In Hands"] = {
435429,
},
["[ECC]"] = {
435433,
},
["El cristal cambia"] = {
435434,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Saved (RPS)"] = {
435435,
},
["Battery Ping [DNT]"] = {
435436,
435497,
435498,
},
["Aparición de Fingir muerte (cubierto de insectos)"] = {
435438,
},
["Battery Visible [DNT]"] = {
435441,
},
["Micopsicósis"] = {
435453,
},
["Soltar miel ígnea"] = {
435456,
},
["Barril de Tragoceniza"] = {
435458,
},
["Contramaestre"] = {
435460,
438029,
1257559,
},
["(DNT) Cancel Aura - Cinderbrew Keg"] = {
435464,
},
["Flauta de amigo fúngico"] = {
435479,
},
["(DNT) Nerubian Burrow Explosion"] = {
435480,
},
["Tejido de anillas sedoso"] = {
435482,
439897,
},
["[DNT] Area Target Aura"] = {
435483,
},
["Bomba detonaferro"] = {
435485,
435499,
},
["Regicidio"] = {
435486,
435534,
436596,
436606,
436663,
436664,
436665,
436666,
436671,
436677,
436787,
440676,
},
["Suero de placer desenfrenado"] = {
435487,
438592,
},
["Silbato de Huberta"] = {
435490,
},
["Brebaje: beso de la muerte"] = {
435493,
440235,
},
["¡Mucha mierda!"] = {
435494,
436686,
},
["Cinturón de viales"] = {
435496,
},
["Cuchillo de ritual vinculasombras"] = {
435502,
440389,
},
["Encuadernación"] = {
435503,
},
["Botella de Tragoceniza"] = {
435504,
435505,
451970,
},
["Ambush Phase"] = {
435506,
},
["Apply Override Button (DNT)"] = {
435507,
},
["[DNT] NPC Credit"] = {
435508,
},
["Cosmetic - WASit01 and Talk Breakable"] = {
435509,
},
["Exclamation>Talk [DNT]"] = {
435517,
},
["Conversation Aura: Talk/Laugh/Exclaim [DNT]"] = {
435518,
},
["Canalización: cocina (sartén arathi)"] = {
435519,
},
["Random Picker [DNT]"] = {
435521,
465280,
},
["Aplicar bálsamo de miel"] = {
435528,
},
["[DNT] 11.0 Z1 - Max Level - 03 Phasing"] = {
435553,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Undo All (RPS)"] = {
435555,
},
["Ver zona de aterrizaje en el Lago Quebrado"] = {
435559,
},
["¡A repartir amor!"] = {
435560,
435566,
435567,
439517,
452705,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Original"] = {
435574,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Purple"] = {
435575,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Red"] = {
435576,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Blue"] = {
435577,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Green"] = {
435578,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Red"] = {
435580,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - Blue"] = {
435581,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - Original"] = {
435582,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - White"] = {
435587,
},
["[DNT] Cinderbrew Bomb"] = {
435588,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Green"] = {
435589,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Purple"] = {
435590,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Red"] = {
435591,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Blue"] = {
435592,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Green"] = {
435593,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Red"] = {
435594,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Blue"] = {
435595,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Original"] = {
435596,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Purple"] = {
435597,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Green"] = {
435598,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Red"] = {
435599,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Tan"] = {
435600,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Blue"] = {
435601,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Dark"] = {
435602,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Original"] = {
435603,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Discipline"] = {
435604,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Shadow"] = {
435605,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Holy"] = {
435606,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Green"] = {
435612,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Purple"] = {
435613,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Red"] = {
435614,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Brown"] = {
435616,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Purple"] = {
435617,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Grey"] = {
435618,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Gold"] = {
435619,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Red"] = {
435621,
},
["¡Que reviente!"] = {
435622,
436958,
442482,
442483,
442484,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Blue"] = {
435623,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Black"] = {
435624,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Blue"] = {
435625,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Yellow"] = {
435626,
},
["Ensemble: 5.0 - CLOTH_SHADOWPAN_A_01 - Dark"] = {
435627,
},
["Ensemble: 5.0 - CLOTH_SHADOWPAN_A_01 - Original"] = {
435628,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Black"] = {
435629,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Original"] = {
435630,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Red"] = {
435631,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Yellow"] = {
435632,
},
["Constricción fúngica"] = {
435633,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Dark"] = {
435634,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Light"] = {
435635,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Original"] = {
435636,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Red"] = {
435637,
},
["[DNT] Blow Up!"] = {
435639,
},
["[DNT] Shoot Bomb"] = {
435640,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Black"] = {
435641,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Brown"] = {
435642,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Crimson"] = {
435643,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Indigo"] = {
435644,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - Blue (No Head / Shoulder)"] = {
435645,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - Red (No Head / Shoulder)"] = {
435646,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - White (No Head / Shoulder)"] = {
435647,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Blue"] = {
435648,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Brown"] = {
435650,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Red"] = {
435652,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Aqua"] = {
435653,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Yellow"] = {
435654,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Red"] = {
435656,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Green"] = {
435658,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Red"] = {
435659,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Blue"] = {
435660,
},
["¡Explosión de Tragoceniza!"] = {
435661,
435788,
435797,
435804,
436900,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Dark"] = {
435662,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Original"] = {
435663,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Light"] = {
435664,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - White"] = {
435665,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - Brown"] = {
435666,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - Black"] = {
435667,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Yellow"] = {
435668,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Black"] = {
435669,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Red"] = {
435670,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Blue"] = {
435671,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Original"] = {
435672,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Red"] = {
435673,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - Blue"] = {
435674,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - Black"] = {
435675,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - White"] = {
435676,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - Original"] = {
435677,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - Shadow"] = {
435678,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - White"] = {
435679,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Green"] = {
435680,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Blue"] = {
435681,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Red"] = {
435682,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Black"] = {
435683,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Gold"] = {
435684,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Jade"] = {
435685,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Cool"] = {
435686,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Warm"] = {
435687,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Yellow"] = {
435688,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Black"] = {
435689,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Gold"] = {
435690,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Green"] = {
435691,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - White"] = {
435692,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Blue"] = {
435693,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Purple"] = {
435694,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Red"] = {
435695,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Green (No Head / Shoulder)"] = {
435696,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Red (No Head / Shoulder)"] = {
435697,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Yellow (No Head / Shoulder)"] = {
435698,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Blue"] = {
435699,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Brown"] = {
435700,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Red"] = {
435701,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Yellow"] = {
435702,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Original"] = {
435703,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Black"] = {
435704,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Red"] = {
435705,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Red"] = {
435706,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Green"] = {
435707,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Blue"] = {
435708,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Grey"] = {
435709,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Black"] = {
435710,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Red"] = {
435711,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Green"] = {
435712,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Black"] = {
435713,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Red"] = {
435714,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Red"] = {
435715,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Black"] = {
435717,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Bronze"] = {
435719,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Green"] = {
435720,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Blue"] = {
435721,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Orange"] = {
435722,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Dark"] = {
435723,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Light"] = {
435724,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Original"] = {
435725,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Blue"] = {
435726,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Gold"] = {
435727,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Silver"] = {
435728,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Green"] = {
435730,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Purple"] = {
435732,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Red"] = {
435734,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Yellow"] = {
435735,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Black"] = {
435736,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Phasing Undo"] = {
435738,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Blue"] = {
435739,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Green"] = {
435740,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Red"] = {
435741,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Brown"] = {
435743,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Green"] = {
435744,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Red"] = {
435745,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Yellow"] = {
435746,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - Blue"] = {
435747,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - Green"] = {
435748,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - White"] = {
435749,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Blue"] = {
435750,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Original"] = {
435751,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Red"] = {
435752,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Green"] = {
435753,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Red"] = {
435754,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Blue"] = {
435755,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Green"] = {
435756,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Blue"] = {
435759,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Red"] = {
435760,
},
["Canalización de miel de llamas"] = {
435765,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - Red"] = {
435766,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - Black"] = {
435767,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - White"] = {
435768,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - White"] = {
435769,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - Gold"] = {
435770,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - Silver"] = {
435771,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Blue"] = {
435772,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Original"] = {
435774,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Dark"] = {
435775,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Gold"] = {
435776,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Black"] = {
435777,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Red"] = {
435778,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Silver"] = {
435779,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Gold"] = {
435780,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Silver"] = {
435781,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Dark"] = {
435782,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Purple"] = {
435783,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Red"] = {
435784,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Brown"] = {
435785,
},
["Goteo de miel de llamas"] = {
435786,
},
["Conversación - Preparación parte 1"] = {
435787,
},
["Conversación - Preparación parte 2"] = {
435790,
},
["Ráfaga pegajosa"] = {
435793,
439792,
439793,
},
["Conversación en curso"] = {
435795,
},
["Cancelar aura de conversación en curso"] = {
435796,
},
["Cancelar todas las conversaciones y auras"] = {
435798,
},
["Bombardeo con Fuego Sagrado"] = {
435799,
},
["Conversación - Preparación parte 3"] = {
435805,
},
["Manipulado"] = {
435807,
},
["Refugio - Preparación parte 3"] = {
435808,
},
["Refugio - Preparación parte 2"] = {
435809,
},
["Refugio - Preparación parte 1"] = {
435810,
},
["Micoflor"] = {
435811,
},
["Micoflor exuberante"] = {
435812,
},
["Refugio - Familia Faerin"] = {
435814,
},
["Conversación - Familia Faerin"] = {
435815,
},
["Destruir evento"] = {
435817,
},
["Cebo mortal"] = {
435821,
},
["Orbínida"] = {
435822,
},
["Flor de la bendición"] = {
435823,
},
["Conversación - Imperio Faerin"] = {
435824,
},
["Refugio - Imperio Faerin"] = {
435825,
},
["Lanza de Arathor"] = {
435826,
},
["Cebo mortal exuberante"] = {
435829,
},
["Orbínida exuberante"] = {
435830,
},
["Flor de la bendición exuberante"] = {
435834,
},
["Lanza de Arathor exuberante"] = {
435836,
},
["Micoflor cristalizada"] = {
435838,
},
["Micoflor alterada"] = {
435840,
},
["Micoflor irradiada"] = {
435843,
},
["Conversación - Juegos de mesa de Anduin"] = {
435845,
},
["Refugio - Juegos de mesa de Anduin"] = {
435846,
},
["Micoflor imbuida de esporas"] = {
435850,
},
["Micoflor camuflada"] = {
435851,
},
["Conversación - Juegos de mesa de Anduin parte 2"] = {
435852,
},
["Refugio - Juegos de mesa de Anduin parte 2"] = {
435853,
},
["Conversación - Juegos de mesa de Anduin parte 3"] = {
435855,
},
["Refugio - Juegos de mesa de Anduin parte 3"] = {
435856,
},
["Cebo mortal cristalizado"] = {
435857,
},
["Cebo mortal alterado"] = {
435858,
},
["Cebo mortal irradiado"] = {
435859,
},
["Cebo mortal camuflado"] = {
435860,
},
["Cebo mortal imbuido de esporas"] = {
435861,
},
["Orbínida cristalizada"] = {
435862,
},
["Paracaídas derribado"] = {
435863,
},
["Orbínida alterada"] = {
435864,
},
["Orbínida irradiada"] = {
435865,
},
["Orbínida camuflada"] = {
435866,
},
["Orbínida imbuida de esporas"] = {
435867,
},
["Flor de la bendición cristalizada"] = {
435870,
},
["Flor de la bendición irradiada"] = {
435871,
},
["Flor de la bendición camuflada"] = {
435872,
},
["Flor de la bendición imbuida de esporas"] = {
435873,
},
["Conversación - Anduin Ventormenta"] = {
435875,
},
["Refugio - Anduin Ventormenta"] = {
435876,
},
["Lanza de Arathor cristalizada"] = {
435877,
},
["Lanza de Arathor irradiada"] = {
435878,
},
["Lanza de Arathor camuflada"] = {
435879,
},
["Lanza de Arathor imbuida de esporas"] = {
435880,
},
["Vela con aroma a café"] = {
435882,
435885,
435889,
},
["Conversación - Anduin Wrathion"] = {
435887,
},
["Refugio - Anduin Wrathion"] = {
435888,
},
["Tomándose tiempo"] = {
435987,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall CDI Swap (RPS)"] = {
435988,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig CDI Swap (RPS)"] = {
435989,
},
["Parasitic Infestation Jump Dummy"] = {
435990,
},
["Grumete salado"] = {
436005,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["[DNT] Conversation Begin"] = {
436010,
},
["¡Cáspita!"] = {
436012,
},
["[DNT] Conversation Finish"] = {
436015,
},
["[DNT] PvP Pit Recovery Stun Aura"] = {
436016,
},
["¡Lanzamiento!"] = {
436017,
436018,
436020,
436080,
440715,
440745,
440746,
},
["Gambito de la Luz"] = {
436019,
448612,
457033,
457040,
457332,
},
["[DNT] Anvil Spark"] = {
436021,
436022,
},
["Potenciador"] = {
436028,
455670,
464125,
464127,
464128,
464129,
464130,
464131,
464132,
464133,
464134,
464135,
471755,
1215073,
1215074,
1215078,
},
["Cadenas de cazador"] = {
436029,
436031,
436049,
436052,
436062,
436173,
436174,
436211,
436213,
436215,
436223,
436224,
436229,
436231,
436232,
436233,
436234,
436240,
436241,
436242,
436243,
436244,
443253,
443778,
443780,
443782,
443789,
},
["Invocar pieza de juego 0"] = {
436034,
},
["Explorador Wayshelm - Aura de aparición"] = {
436038,
},
["Invocar pieza enemiga 1"] = {
436040,
457035,
457335,
},
["Publicitando el \"sombrero de fumigador\""] = {
436045,
},
["Explosión divina"] = {
436051,
448427,
},
["Asalto sagrado"] = {
436054,
436056,
436057,
436060,
449190,
},
["[DNT] Keg Leg Pose"] = {
436055,
},
["Arcane Debuff [DNT]"] = {
436058,
},
["Avance del cazador"] = {
436061,
436063,
436144,
436225,
436226,
436227,
436235,
436236,
436237,
436245,
436247,
436248,
},
["TalkNoSheathe>TalkNoSheathe [DNT]"] = {
436066,
},
["Conversation Aura: TalkNoSheathe/Exclamation [DNT]"] = {
436067,
},
["[DNT] Salty Sima Pose"] = {
436071,
},
["Aparición de flecha de balista"] = {
436077,
440713,
},
["[DNT] Pincushion Pose"] = {
436079,
},
["Vincular anillo de vinculación"] = {
436085,
436088,
},
["Guardián de Bowblayze"] = {
436086,
436092,
},
["[DNT] Jib Pirate Pose"] = {
436087,
},
["Anillo de vinculación vinculado"] = {
436089,
},
["Desvincular anillo de vinculación"] = {
436090,
},
["[DNT] Gretchen Pose"] = {
436093,
},
["Dejar pieza de juego"] = {
436095,
448594,
448767,
},
["Colocar abajo"] = {
436096,
},
["Fuego Sagrado colocado"] = {
436099,
},
["Holding Healthstone [DNT]"] = {
436101,
},
["Fel Cosmetic [DNT]"] = {
436102,
},
["Burrow Spawn [DNT]"] = {
436105,
463265,
},
["Base de arena"] = {
436107,
},
["Generic Beam [DNT]"] = {
436109,
1282569,
},
["Haz de agua burbujeante"] = {
436110,
},
["Sandstorm Beam [DNT]"] = {
436111,
461619,
},
["[DNT] Cosmetic Lightning Beam"] = {
436113,
},
["Desgarro de causalidad"] = {
436117,
},
["Fragmentación inexplicable"] = {
436118,
436121,
436122,
436125,
436839,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall Rename (RPS)"] = {
436119,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig Rename (RPS)"] = {
436120,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall Axe Swap (RPS)"] = {
436123,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig Hammer Swap (RPS)"] = {
436126,
},
["Bengala de humo"] = {
436127,
},
["Purgar sombras"] = {
436130,
1218018,
1218019,
},
["Bendición vinculante"] = {
436132,
},
["Pico rompetierra"] = {
436133,
436134,
436151,
},
["Extrayendo poder"] = {
436138,
1228500,
1228531,
1241141,
1241168,
},
["Arcane Missile [DNT]"] = {
436140,
},
["Corriente terrestre"] = {
436148,
},
["Poderío de Thorim"] = {
436152,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Weapon Swaps (RPS)"] = {
436154,
},
["Acciones enemigas"] = {
436155,
457070,
457391,
},
["Bendición de vinculación"] = {
436159,
},
["Mímica..."] = {
436160,
},
["Descargas tormentosas"] = {
436162,
},
["Jaina Teleport [DNT]"] = {
436163,
449029,
},
["Screen Shake [DNT]"] = {
436169,
},
["Cavapozos de túnel"] = {
436170,
436171,
473948,
},
["Empapado de feromonas de agresividad"] = {
436175,
441623,
},
["Vial de feromonas hostiles"] = {
436176,
441670,
455949,
456629,
},
["[DNT] Barrel Glider - Gravity Force"] = {
436184,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Post RTC (RPS)"] = {
436185,
},
["Very Dead [DNT]"] = {
436187,
},
["Ataque terrestre de mole"] = {
436188,
},
["[DNT] Trigger RTC"] = {
436196,
},
["[DNT] RP Spawn Trigger"] = {
436199,
},
["Pisotón feroz"] = {
436205,
436246,
459229,
459230,
},
["[DNT] Spawn Jump"] = {
436206,
439065,
1217329,
1217363,
},
["[DNT] Vehicle Anim"] = {
436210,
},
["Vehicle Power Bar [DNT]"] = {
436218,
436221,
436259,
},
["Cola de lanzamiento: Égida de Forjaz"] = {
436219,
},
["Cambiar pieza"] = {
436222,
},
["[DNT] Create Conversation"] = {
436228,
441030,
441069,
441194,
444637,
447452,
447454,
447455,
448321,
453272,
457488,
467191,
467192,
467193,
471498,
471501,
471502,
471503,
1296482,
},
["[DNT[ Vomit"] = {
436253,
},
["Pezñetazo tóxico"] = {
436254,
436298,
436307,
436308,
436309,
436310,
436311,
436312,
443991,
443994,
443996,
443997,
},
["Atisbo de Renilash"] = {
436260,
436262,
436264,
},
["Telaraña de acechador"] = {
436261,
439502,
441451,
441452,
},
["Flema glutinosa"] = {
436263,
439459,
439498,
439504,
441575,
},
["Fuegoscuro"] = {
436265,
436267,
436269,
},
["¡Has ganado!"] = {
436266,
457584,
457585,
1227452,
},
["¿Has perdido?"] = {
436268,
448539,
458005,
},
["¡Has perdido!"] = {
436270,
457582,
457583,
1227455,
},
["Salpicadura de gigante montés"] = {
436273,
},
["Despertar resonante"] = {
436275,
},
["Transform: Visage -> Dragon (Eternus, Infinite) [DNT]"] = {
436290,
},
["[DNT] Infinite Breath"] = {
436291,
},
["Eco infinito"] = {
436292,
},
["Tensión acuática"] = {
436294,
},
["[DNT] Kobold Carry"] = {
436296,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Summoning Conversation Triggers (RPS)"] = {
436297,
},
["[DNT] Alt Skip - Teleport"] = {
436299,
},
["Aplicar bálsamo elemental"] = {
436302,
436845,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Remove Summoning Conversation Triggers (RPS)"] = {
436303,
},
["Acelerón ligero"] = {
436305,
455669,
},
["Botas ligeras"] = {
436313,
436317,
436318,
},
["Carga de luz"] = {
436314,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Rook Ritual Approach Convo (RPS)"] = {
436315,
},
["Embate ligero"] = {
436316,
},
["Volver a aplicar Acelerón ligero"] = {
436319,
},
["[DNT] Da'kash Idle Pose"] = {
436320,
},
["[DNT] Time Anomaly"] = {
436328,
},
["[DNT]Summon"] = {
436331,
1246967,
1259095,
1280325,
},
["[DNT] Trigger RP"] = {
436337,
},
["Hiperproductividad"] = {
436339,
},
["Armazón titánico"] = {
436340,
},
["Consumir minerales"] = {
436341,
460840,
},
["Oleada de azerita"] = {
436344,
451897,
451903,
451940,
452128,
},
["Kill Credit - XSmall [DNT]"] = {
436350,
},
["Gema de recuerdos olvidada"] = {
436352,
},
["Presenciar momentos finales"] = {
436354,
},
["Rupturas de tierra"] = {
436356,
},
["Memory Gem Visual"] = {
436357,
},
["Marcar trampiñón"] = {
436361,
},
["[DNT]Summon Bloodfeasters"] = {
436362,
},
["[DNT] Void Zone Tutorial Proc Aura"] = {
436363,
},
["Presencia camuflada"] = {
436366,
},
["[DNT] Void Zone Tutorial - Use Item Kill Credit"] = {
436369,
},
["[DNT] Abandon Q6"] = {
436384,
},
["[DNT] 11.0 Z1 - Max Level - 06A - Trigger Sparring (RPS)"] = {
436388,
},
["[DNT] Void Zone Tutorial Complete"] = {
436389,
},
["[DNT] Alliance Movie + Port"] = {
436396,
},
["[DNT] 11.0 Z1 - Max Level - 07A - Trainee Rename (RPS)"] = {
436397,
},
["¡ARGH!"] = {
436401,
},
["[DNT] Detection Aura"] = {
436402,
458897,
},
["[DNT] Summon Ghost"] = {
436406,
442544,
},
["Summon Spiders on Egg Trap [DNT]"] = {
436407,
},
["[DNT] Ghost Spawn Spell"] = {
436409,
},
["[DNT] 11.0 Z1 - Max Level - Fight Circle Chosen (RPS)"] = {
436410,
},
["[DNT] Kobold Back Dynamite"] = {
436411,
},
["[DNT] Ghost Copy Appearance"] = {
436415,
},
["Feromonas de camuflaje"] = {
436416,
},
["Kobyss Killed [DNT]"] = {
436417,
436418,
},
["Bowblayze Armaments [DNT]"] = {
436423,
439063,
1250977,
},
["[DNT] Revived Spell"] = {
436424,
},
["Anular Extraer gema"] = {
436522,
},
["Anular Arenas desentrañantes"] = {
436525,
},
["Combinar gemas"] = {
436535,
436544,
436546,
436547,
436548,
436549,
436550,
436551,
436552,
436553,
436554,
436555,
436556,
436557,
436558,
436559,
436560,
436561,
445307,
445308,
445309,
445310,
445313,
445315,
},
["Recuerdo de venganza"] = {
436583,
436584,
436585,
},
["Esparcir luciérnagas"] = {
436591,
},
["Cañón de dinero"] = {
436592,
436598,
436599,
436600,
436624,
436977,
436978,
436989,
},
["[DNT] Damage Proc Value Print"] = {
436593,
},
["[DNT] Coin Ricochet"] = {
436594,
},
["Cohetes de pegamento goblin"] = {
436601,
436602,
436603,
436604,
},
["[DNT] Captain Hozen Idle"] = {
436607,
},
["[DNT] Big Jim Idle"] = {
436613,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL1 (RPS)"] = {
436615,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL2 (RPS)"] = {
436616,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL3 (RPS)"] = {
436617,
},
["(DNT) Kill Credit: Burrow Collapsed"] = {
436618,
},
["La emboscada"] = {
436625,
436626,
436632,
436648,
436744,
436747,
436754,
436798,
443073,
443074,
},
["[DNT]Wayward Niffen Kill Creddit"] = {
436628,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B1 (RPS)"] = {
436629,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B2 (RPS)"] = {
436630,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B3 (RPS)"] = {
436631,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B0 (RPS)"] = {
436633,
},
["[DNT] Starter Pirate Gear - Offhand"] = {
436635,
},
["Conversación de tutorial"] = {
436636,
436638,
},
["Rebote ardiente"] = {
436637,
436640,
436642,
436644,
436646,
436647,
436662,
437857,
},
["[DNT] Wargame Tutorial pt 1 kill credit"] = {
436639,
},
["(DNT) Wargame: Knight Spell Override"] = {
436649,
},
["[DNT]Ping Niffen to Talk"] = {
436650,
},
["Objeto de prueba C"] = {
436651,
},
["Disparar moneda"] = {
436654,
},
["Duración de tarea de retirada"] = {
436656,
},
["[DNT] Learn Timerunning Utility Spells"] = {
436658,
},
["(DNT) Wargame: Cleric Spell Override"] = {
436659,
},
["(DNT) Wargame: Castle Spell Override"] = {
436660,
},
["Glaseado y abrasado"] = {
436661,
},
["Lanzar miel ígnea"] = {
436681,
},
["Indicar al enemigo que comience acciones"] = {
436682,
},
["Nav Aura [DNT]"] = {
436683,
},
["[DNT] Invis Transform"] = {
436684,
},
["Garfas Oscuras"] = {
436687,
},
["Seda reparadora"] = {
436688,
},
["Pinchos devastadores"] = {
436697,
436698,
436745,
436746,
436769,
},
["Engarce de joyero sañoso"] = {
436700,
1261765,
},
["Engarce de joyero sañoso - Mejora"] = {
436701,
436702,
436725,
436726,
436727,
1280773,
1280775,
1280776,
},
["Engarce de joyero sañoso - No más mejoras"] = {
436703,
},
["Oscuridad invasora"] = {
436704,
},
["Zi-Zi investiga el puesto de energía"] = {
436716,
},
["Cebo de arañita"] = {
436717,
},
["AdE enorme"] = {
436719,
},
["Escáner ZZ de Zi-Zi"] = {
436721,
},
["Holograma de Dagran - Puesto de Energía de Vetasombría"] = {
436729,
},
["[DNT] Cosmetic Bite"] = {
436733,
},
["[DNT] Cosmetic Bite (Jump)"] = {
436734,
},
["[DNT] RP Detection Aura"] = {
436738,
1238032,
},
["Esencia de maná"] = {
436740,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Shield (RPS)"] = {
436752,
},
["Solidaridad pirata"] = {
436753,
},
["<DNT> Spawn Portal"] = {
436755,
},
["<DNT> Teleport"] = {
436756,
439607,
440200,
440284,
440302,
445008,
445009,
445010,
445011,
447493,
449041,
451057,
463308,
1223508,
1228300,
1228307,
1240261,
1270978,
1270984,
1270986,
1270987,
1300070,
1300498,
1311617,
1311621,
1311623,
1311625,
},
["[DNT] Sonic Channel RP"] = {
436760,
436761,
436767,
},
["On Quest Accept - Korgran"] = {
436765,
},
["[DNT]Taking it to go"] = {
436772,
},
["[DNT] Maintain Stasis"] = {
436773,
},
["[DNT]Wrapping it up"] = {
436774,
},
["Patas de araña"] = {
436775,
},
["Golpe de arbusto"] = {
436776,
436786,
},
["Void Crystal [DNT]"] = {
436780,
1218397,
},
["Enjambre infestador"] = {
436781,
436782,
436783,
436784,
},
["[DNT] Cosmetic Explosion"] = {
436788,
},
["Holding Bottle [DNT]"] = {
436790,
},
["Holding Mead Mug [DNT]"] = {
436791,
439015,
442720,
457734,
},
["On Quest Accept - Urtago"] = {
436797,
},
["Liquefy"] = {
436801,
440883,
440885,
},
["[DNT] Override Button 2"] = {
436803,
},
["Ácido"] = {
436805,
437077,
437078,
441087,
449816,
449823,
452376,
},
["Rugido de ánimo"] = {
436808,
},
["Infusing Honey [DNT]"] = {
436809,
},
["Carrying Keg [DNT]"] = {
436810,
},
["[DNT] Harmot Elemental Channel"] = {
436811,
},
["Donar remanente destrozado"] = {
436814,
436815,
},
["[DNT] Hold Earth Magic"] = {
436832,
464183,
464185,
},
["[DNT] Summon Elemental"] = {
436838,
465313,
1285463,
1285464,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Rifle (RPS)"] = {
436840,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Fire (RPS)"] = {
436842,
},
["Vignette Jump Aura [DNT]"] = {
436843,
},
["[DNT] Brew Pick Ups"] = {
436846,
},
["Vignette Send Event Spawn [DNT]"] = {
436847,
},
["charco de baba"] = {
436856,
},
["Aviso de canalización de descomposición"] = {
436857,
},
["Raining Gold Visual (DNT)"] = {
436860,
},
["Gemas fracturadas"] = {
436869,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Rifle (RPS)"] = {
436871,
},
["Gemas latentes"] = {
436875,
},
["Esmeralda potenciada"] = {
436878,
},
["Ónice potenciado"] = {
436879,
},
["Rubí potenciado"] = {
436880,
},
["Zafiro potenciado"] = {
436881,
},
["Estruendo extraño"] = {
436883,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Shield (RPS)"] = {
436884,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Sword (RPS)"] = {
436885,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Axe (RPS)"] = {
436886,
},
["Accept Ping [DNT]"] = {
436887,
439635,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Sword (RPS)"] = {
436888,
},
["Vignette Boss Rumble [DNT]"] = {
436894,
},
["Play Convo [DNT]"] = {
436898,
468254,
},
["Hilo desgarrador"] = {
436905,
436910,
436911,
436921,
},
["Túnel de acceso"] = {
436913,
436983,
451993,
},
["Strange Rumbling Visual [DNT]"] = {
436918,
},
["Tejiendo"] = {
436922,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Axe (RPS)"] = {
436924,
},
["Tejido"] = {
436925,
},
["Comprobación de vida de jefe de aventura [HCR]"] = {
436947,
},
["On Quest Accept - Fallside Outpost -  Q11"] = {
436948,
},
["Old God Aura stack = 1"] = {
436953,
},
["Old God Aura stack = 2"] = {
436954,
},
["Warband Bank Summon CD Reduction 1 (DNT)"] = {
436955,
},
["Old God Aura stack = 3"] = {
436957,
},
["Old God Aura stack = 4"] = {
436960,
441188,
},
["Old God Aura stack = 5"] = {
436961,
},
["[DNT] Award Approval"] = {
436962,
437453,
},
["[DNT] Bullet Ricochet"] = {
436965,
},
["Desenterrar amigo verde"] = {
436967,
},
["Strange Rumble Periodic Aura [DNT]"] = {
436974,
},
["Warband Bank Summon CD Reduction 2 (DNT)"] = {
436976,
},
["Plumaje de la esperanza"] = {
436984,
437007,
437065,
437092,
},
["Herramienta arathi"] = {
436988,
},
["Estandarte de guerra sureki"] = {
436991,
436994,
436995,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 01"] = {
436992,
},
["Formación"] = {
436997,
},
["[DEPRECATED][DNT] Random Summon Cover"] = {
437000,
},
["Acompañando"] = {
437004,
},
["[DNT] Ushering"] = {
437006,
},
["Tormenta de vida"] = {
437011,
437014,
437016,
437064,
437084,
437125,
438313,
438829,
438831,
443338,
443340,
},
["Jaula para cangrejos"] = {
437012,
437015,
},
["¡Pilla-pilla!"] = {
437013,
1255972,
},
["Recoger menas"] = {
437017,
451027,
},
["Estandarte de guerra kaheti"] = {
437019,
437020,
437021,
},
["Nerubian Swarmer - Carry Mine [DNT]"] = {
437022,
},
["Temp Explosion [DNT]"] = {
437026,
},
["Blasfemita latente"] = {
437034,
},
["[DNT] Portal to the Windward Isle"] = {
437035,
},
["[DNT] Portal to Paw'don Village"] = {
437036,
},
["[DNT] 11.0 Z1 - Max Level - 06A - Go Away Aura (RPS)"] = {
437037,
},
["Final de teletransporte"] = {
437038,
},
["[DNT] Acquire Renewed Proto-Drake"] = {
437039,
},
["[DNT] Acquire Windborne Velocidrake"] = {
437040,
},
["[DNT] Acquire Highland Drake"] = {
437041,
},
["[DNT] Acquire Cliffside Wylderdrake"] = {
437042,
},
["Asfixiando vida"] = {
437044,
437046,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Chosen (RPS)"] = {
437045,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Rifle (RPS)"] = {
437047,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by 2H (RPS)"] = {
437048,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by S&B (RPS)"] = {
437049,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Unarmed (RPS)"] = {
437050,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Fight Circle (RPS)"] = {
437051,
},
["¡Luz de vela!"] = {
437052,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Load (RPS)"] = {
437056,
},
["Niños arathi"] = {
437060,
437080,
1303863,
},
["[DNT] Dragonriding Tutorial 1"] = {
437061,
},
["Recrecimiento baboso"] = {
437062,
},
["[DNT] Containment - Cover - Gliding"] = {
437066,
},
["Amigo fúngico verde"] = {
437069,
437196,
},
["Corroded Veins"] = {
437070,
437071,
},
["Leyendo diseños"] = {
437076,
437085,
},
["Cielos brillantes"] = {
437079,
},
["[DNT] Containment - Aura"] = {
437081,
},
["[DNT] Dragonriding Tutorial 2"] = {
437082,
},
["[DNT] Containment - Gliding Force"] = {
437083,
},
["Noxious Rupture"] = {
437086,
437456,
},
["[DNT] Dragonriding Tutorial 3"] = {
437088,
},
["Cosmetic Channel - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
437091,
},
["[DNT] Dragonriding Tutorial 4"] = {
437094,
},
["Lanzar pegamento"] = {
437096,
},
["Mero sombraceguera"] = {
437097,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 01 (RPS)"] = {
437098,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 02 (RPS)"] = {
437099,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 03 (RPS)"] = {
437100,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 04 (RPS)"] = {
437101,
},
["RP Chat Bubble on Umbric"] = {
437109,
},
["Cañoneo de Patabarril"] = {
437110,
437112,
437113,
437117,
437126,
437128,
437133,
437135,
437136,
},
["Instrucción de los Valarjar"] = {
437111,
},
["RP Chat Bubble on Locus-Walker"] = {
437115,
},
["[DNT] Dragonriding Alt Skip"] = {
437119,
},
["RP Chat Bubble on Khadgar"] = {
437120,
},
["Mensajero de la muerte"] = {
437122,
440422,
440447,
441511,
},
["Adorno"] = {
437127,
},
["Hates nerubians [DNT]"] = {
437130,
},
["Hates kobyss [DNT]"] = {
437131,
},
["Saludar a jugador"] = {
437137,
1239781,
},
["Desenterrar amigo azul"] = {
437139,
},
["Desenterrar amigo rojo"] = {
437140,
},
["Amigo fúngico azul"] = {
437141,
438702,
},
["Amigo fúngico rojo"] = {
437142,
438800,
453024,
},
["[DNT] Korgran Lantern"] = {
437145,
},
["[DNT] Keg Leg's Cannonade Exclusion Aura"] = {
437150,
},
["[DNT] Beat Up"] = {
437154,
469607,
},
["¡Realinea la consola!"] = {
437155,
437973,
},
["¡Aprieta la tubería!"] = {
437156,
437947,
},
["[DNT] Korgran Horn"] = {
437157,
},
["¡Comprueba las lecturas!"] = {
437158,
437975,
},
["¡Libera la presión!"] = {
437159,
437977,
},
["Reparaciones completadas"] = {
437160,
},
["Polly, el loro pirata"] = {
437162,
},
["Aprender hechizo: Polly, el loro pirata"] = {
437164,
},
["[DNT] Korgran Shutdown"] = {
437166,
},
["Conversation: NPCs Move"] = {
437178,
443366,
},
["[DNT] Spotlight On Me"] = {
437208,
},
["Gallinero letal"] = {
437263,
437273,
437274,
437279,
437282,
437290,
441225,
441226,
},
["[DNT] Horde Movie + Port"] = {
437288,
},
["[DNT] Portal to Honeydew Village"] = {
437297,
},
["[DNT] Client - Harvestbot - Rush"] = {
437298,
437408,
},
["Summary Text [DNT]"] = {
437308,
},
["Extrayendo glándulas de veneno"] = {
437318,
},
["Azote de reinas"] = {
437342,
437343,
437469,
448862,
463273,
463276,
470503,
},
["Fantasma abisal"] = {
437371,
438748,
471174,
1235278,
1235279,
},
["Faltriquera de munición de disparo veloz"] = {
437373,
},
["[DNT] Jetpack"] = {
437414,
461893,
461999,
1219056,
},
["[DNT] Rigged Chest Stalker"] = {
437422,
},
["Minero invocado"] = {
437437,
441233,
},
["Balanceo de telaraña"] = {
437447,
437448,
},
["Bolsa de aperitivos"] = {
437460,
437591,
437879,
},
["[DNT] Cleaning Mug"] = {
437466,
444817,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Complete - Horde (RPS)"] = {
437484,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Complete - Alliance (RPS)"] = {
437485,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Started - Horde (RPS)"] = {
437486,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Started - Alliance (RPS)"] = {
437488,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Conversations - Start (RPS)"] = {
437492,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Conversations - End (RPS)"] = {
437493,
},
["Holograma de Dagran - Aceptar misión - Puesto de Energía de Vetasombría"] = {
437494,
},
["Elementos transformadores"] = {
437495,
437655,
437727,
437750,
437929,
437979,
437989,
438005,
438120,
438384,
438389,
438390,
438484,
438489,
},
["Bolsa saqueada de cupones"] = {
437507,
},
["Cofre saqueado de cupones"] = {
437510,
},
["Aprender hechizo: Semental de mareas plateado"] = {
437516,
},
["Aprender hechizo: Plumamar real"] = {
437517,
},
["Toxina reactiva"] = {
437534,
437586,
437592,
437602,
440462,
441622,
451321,
451324,
452219,
452220,
452258,
452278,
453786,
453787,
454044,
454866,
455946,
455950,
456012,
456623,
460820,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Quest Accept Conversation"] = {
437536,
},
["Marca a una criatura con una ID de segmento de \"Está cerca de ti\""] = {
437548,
},
["Litificado"] = {
437550,
},
["Se puede atrapar"] = {
437578,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["[DNT] Duck Boss Summon"] = {
437599,
},
["Pompas"] = {
437600,
439954,
452485,
463209,
463233,
},
["Petrogilito"] = {
437601,
439955,
},
["Dechado del saqueo"] = {
437606,
},
["[DNT] 11.0 Z1 - Max Level - 07 - Stray Kill Credit (RPS)"] = {
437608,
},
["Despejar escombros"] = {
437612,
1224424,
1224425,
1224426,
},
["Reactive Froth"] = {
437614,
},
["Pulling Overgrowth KC [DNT]"] = {
437623,
},
["Tirar de vegetación"] = {
437624,
437626,
},
["Reacción tóxica"] = {
437625,
460133,
},
["Bengala de señalización de Santificación"] = {
437628,
437643,
},
["Toxina espumosa"] = {
437632,
451703,
464638,
},
["Bengala de señalización de la Intrépida"] = {
437636,
},
["Zi-Zi investiga la sala de tuberías"] = {
437667,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Pipe Room Conversation"] = {
437672,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Small"] = {
437675,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Medium"] = {
437676,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Large"] = {
437678,
},
["Explosivo susurrante"] = {
437681,
},
["[PH] Explosive"] = {
437687,
},
["Embate tembloroso"] = {
437700,
438512,
438515,
447271,
447273,
447275,
},
["Oleadas tóxicas"] = {
437704,
438475,
438481,
441740,
457981,
464669,
464673,
},
["El guardián cancela"] = {
437706,
},
["Cosmetic - Healing"] = {
437712,
},
["Llamas hirvientes"] = {
437721,
437733,
453909,
453989,
454318,
454319,
},
["Disfrazador de pato"] = {
437726,
},
["Explosivos despojados"] = {
437759,
},
["Cofre de batalla"] = {
437770,
437771,
437772,
},
["Agravio de aire"] = {
437777,
437798,
438814,
438815,
438816,
438817,
438818,
438819,
},
["(DNT) Kill Credit: Log Entry Found"] = {
437782,
},
["Atomizados"] = {
437786,
437790,
1225444,
1225445,
1225448,
1231092,
1245758,
1245760,
1310026,
},
["Bombardeo de Luz"] = {
437815,
},
["[DNT] Client - Airship Bombardment"] = {
437816,
437946,
},
["0% a losen 0,6 s"] = {
437826,
},
["[DNT] Containment Knockback - Cover"] = {
437827,
},
["[DNT] Containment Knockback - Knockback"] = {
437828,
},
["11.0 Z2 - Nivel máximo - Cap. 3 - M3 - Desmoquificador de Zi-Zi"] = {
437836,
441586,
},
["Haz desmoquificador"] = {
437842,
},
["Creating Storm [DNT]"] = {
437858,
437980,
},
["Timer [DNT]"] = {
437895,
1252182,
},
["Desbloquear disfraz de pato negro"] = {
437903,
},
["Desbloquear disfraz de pato marrón"] = {
437910,
},
["Desbloquear disfraz de ánade real"] = {
437911,
},
["Get New Job [DNT]"] = {
437940,
},
["Fail Job [DNT]"] = {
437941,
},
["[DNT] Teleport - Distract - Face Center of Map"] = {
437942,
},
["[DNT] Break My Leg"] = {
437945,
},
["Inferno en erupción"] = {
437956,
},
["Emisor de arco"] = {
437962,
},
["[DNT] Player Spawn Mount - Cancel Aura"] = {
437966,
},
["Desbloquear disfraz de pato rosa"] = {
437967,
},
["Desbloquear disfraz de pato blanco"] = {
437970,
},
["Desbloquear disfraz de pato amarillo"] = {
437974,
},
["Grumete"] = {
438007,
},
["Bramidos hambrientos"] = {
438012,
458073,
458074,
},
["Marcado por la Luz"] = {
438015,
},
["Hora de picotear"] = {
438025,
438593,
438651,
1227444,
1227695,
},
["Bucanero"] = {
438034,
},
["Espadachín"] = {
438036,
},
["Marinero de cubierta"] = {
438037,
},
["Tricornio emplumado diminuto"] = {
438055,
},
["Void Aura [DNT]"] = {
438060,
},
["Rannan and the party are heading to the island [DNT]"] = {
438067,
},
["Masacre crepuscular"] = {
438139,
438141,
438145,
438153,
438245,
440685,
1237106,
1237107,
1237108,
1237109,
},
["Llamar a Roevelas"] = {
438174,
},
["[DNT] Timerunning Safe Zone"] = {
438209,
},
["Shadowvein - Rubble Cleared Credit [DNT]"] = {
438213,
},
["Cadena del Vacío"] = {
438232,
},
["Marca de vagoneta"] = {
438242,
},
["Señor del enjambre"] = {
438247,
},
["[DNT]Peaceful Beetle"] = {
438251,
},
["Portador potenciado"] = {
438253,
440978,
},
["¡Viento en popa a toda fiesta!"] = {
438264,
},
["[DNT] On Fire!"] = {
438265,
446266,
},
["Granada de olor"] = {
438274,
},
["[DNT] Fire Trail"] = {
438278,
},
["Invocar bola de pelo"] = {
438281,
438284,
},
["Ping Orb [DNT] (reuse)"] = {
438311,
},
["[DNT]Niffen Kill Credit Spell"] = {
438315,
},
["Lluvia venenosa"] = {
438343,
438353,
438656,
454350,
},
["Entropía cataclísmica"] = {
438355,
460629,
460630,
},
["Antitoxina"] = {
438357,
441887,
},
["[PH] Antitoxin"] = {
438359,
},
["[DNT] Out of Bounds!"] = {
438373,
443719,
452667,
},
["Nube de esporas corruptoras"] = {
438392,
},
["Brebaje de salud"] = {
438407,
439354,
439399,
},
["[DNT] Match Quest Started"] = {
438411,
},
["[DNT] Match Quest Ended"] = {
438412,
},
["[DNT] Daily Bonus Quest Started"] = {
438417,
},
["[DNT] Daily Bonus Quest Ended"] = {
438418,
},
["Aura de tiempo de pulverizador de Inferno"] = {
438444,
438500,
},
["Torreta de pulverizador de Inferno"] = {
438445,
},
["[DNT] Fire Explosion"] = {
438448,
},
["Asiento 1 de montura de Lanzamiento inverso"] = {
438460,
438461,
438462,
438463,
438464,
438465,
438466,
438467,
438468,
438469,
438470,
1303444,
},
["Mordedura voraz"] = {
438471,
438945,
438949,
438950,
439200,
},
["Irrupción delicada"] = {
438473,
438954,
438958,
438959,
438960,
438966,
},
["Berrido de alerta"] = {
438476,
438494,
438495,
439040,
439046,
439059,
},
["Pulverizador de Inferno"] = {
438483,
},
["Renombre de botín con la Tripulación de Patabarril"] = {
438485,
},
["Sentido de los temblores"] = {
438486,
},
["En batalla"] = {
438492,
449843,
449844,
450207,
450208,
450209,
450210,
462978,
462979,
462981,
463060,
465179,
465180,
1232997,
1232998,
1232999,
1233000,
1233001,
1233002,
1254065,
1254072,
1262399,
1263844,
1264641,
1301573,
},
["Dama del Lago"] = {
438496,
},
["Tropezón de vísceras"] = {
438502,
438503,
438504,
438632,
438657,
456764,
},
["Rannan y Tuberros están entusiasmados con el orbe titánico"] = {
438509,
},
["Fracaso de interacción con orbe"] = {
438510,
},
["Éxito de interacción con orbe"] = {
438511,
},
["[PH] Pheromones"] = {
438518,
438616,
},
["Feromonas violentas"] = {
438519,
},
["Señal de advertencia atezada"] = {
438546,
},
["Rainstorm [DNT]"] = {
438559,
468770,
},
["Agarre de asaltante temporal"] = {
438566,
438570,
},
["Clases de vuelo"] = {
438573,
},
["Objetivo de misil"] = {
438577,
},
["La pala en la piedra"] = {
438578,
},
["Avisar a Kelestra"] = {
438580,
},
["Gorjeando"] = {
438582,
},
["[DNT] Honey Barrel Spawn Cosmetics/Trigger"] = {
438585,
},
["Granizo ácido"] = {
438586,
439673,
441184,
441195,
441200,
441202,
},
["Erupción en masa"] = {
438587,
438588,
},
["Mantén los pies en el suelo"] = {
438590,
438591,
},
["Exceso de Fuego"] = {
438595,
438624,
},
["Pinchazo sangrante"] = {
438599,
1242153,
},
["Exceso de Escarcha"] = {
438600,
438611,
},
["Hologema draénica"] = {
438606,
},
["[DNT] Flight Aura Removals"] = {
438610,
470273,
470513,
},
["Itchy Waters Warning Visual"] = {
438613,
},
["[DNT] Sessile"] = {
438614,
},
["[DNT]Niffen Ride Vehicle"] = {
438617,
},
["Navío antitormentas"] = {
438619,
438791,
438836,
},
["Oleada sangrienta"] = {
438620,
438658,
438824,
443275,
443641,
461510,
461512,
461519,
461596,
461880,
461881,
461920,
},
["[DNT]Niffen Exit Spell"] = {
438621,
},
["¡Amplificación!"] = {
438622,
464119,
466364,
473555,
473641,
473748,
1216111,
1216122,
1216230,
1216262,
},
["Ruptura tóxica"] = {
438623,
438675,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Aura"] = {
438627,
},
["Toque amistoso"] = {
438630,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Spell"] = {
438631,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shed Treasure"] = {
438655,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shrink Aura"] = {
438661,
},
["[DNT] Summon Bees Passive"] = {
438663,
438665,
},
["NPC Teleport [DNT]"] = {
438664,
438666,
},
["Condenación regia"] = {
438667,
438970,
438974,
438976,
438983,
439028,
441213,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shrink and Damage"] = {
438668,
},
["Abort Conversation + Reset Choice [DNT]"] = {
438670,
1248673,
},
["Sepsis negra"] = {
438679,
438682,
438696,
445582,
},
["El dolor es un tesoro"] = {
438681,
438705,
438712,
},
["Toque pensativo"] = {
438684,
},
["Alborotando"] = {
438685,
453022,
},
["[DNT] Client Scene: Meeting The High Speaker"] = {
438686,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Attack - Treasure Missile 2a Items"] = {
438703,
},
["[DNT] Client - Gate B"] = {
438707,
},
["[PH] Pheromone Ping"] = {
438709,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Attack - Treasure Missile 2b Spells"] = {
438711,
},
["Create Conversation, conditioned [DNT]"] = {
438729,
},
["Premonición de piedad"] = {
438733,
},
["[DNT] Lufsela Supercharges Rooks"] = {
438736,
},
["Engarce de joyero magnífico - Mejora"] = {
438738,
438739,
438741,
438742,
438743,
},
["Engarce de joyero magnífico - No más mejoras"] = {
438740,
},
["Montar en abehículo"] = {
438745,
},
["Indumentaria: Armadura andrajosa de Gladiador"] = {
438746,
},
["Indumentaria: Armadura destrozada de Gladiador"] = {
438747,
},
["Fijación de escarabajo"] = {
438749,
465172,
},
["Web Channel [DNT]"] = {
438750,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Self Damage"] = {
438752,
},
["Cuerno de la declaración"] = {
438753,
},
["[DNT]George Beetle Summon"] = {
438754,
},
["Sacar trufas con Helioceros"] = {
438755,
},
["[DNT]Paul Beetle Summon"] = {
438756,
},
["Sacar trufas con Rafflesian"] = {
438757,
},
["[DNT]John Beetle Summon"] = {
438758,
},
["Sacar trufas con Titannirum"] = {
438759,
},
["[DNT]Ringo Beetle Summon"] = {
438760,
},
["Sacar trufas con Bulbophyll"] = {
438761,
},
["[DNT]Stuart Beetle Summon"] = {
438762,
},
["¡Carga de abeja!"] = {
438763,
438797,
438813,
439418,
},
["Sacar trufas con Durania"] = {
438764,
},
["[DNT]Yoko Beetle Summon"] = {
438765,
},
["Sacar trufas con Stapellia"] = {
438766,
},
["Minando"] = {
438767,
450846,
451103,
451105,
451106,
1215464,
},
["[DNT] Client - Gate C"] = {
438774,
},
["Agujito"] = {
438775,
},
["[DNT] Maintain Summons 01"] = {
438776,
470441,
},
["[DNT] Summon - 01"] = {
438777,
470442,
},
["[DNT]Change Soil to Mushroom"] = {
438778,
},
["10.2.0 Mount Unlock - Flag Tracking Quest 77759"] = {
438779,
},
["Hold Opal Tongs [DNT]"] = {
438780,
},
["[DNT] DEBUG - Repel - AC"] = {
438782,
},
["Doblones explosivos"] = {
438783,
},
["Despawn Grubtender [DNT]"] = {
438785,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Teleport to Start"] = {
438786,
},
["[DNT] Client - Gate D"] = {
438788,
},
["[DNT] Wearing Quiver"] = {
438790,
},
["Marca de feromonas"] = {
438792,
},
["[DNT] Emote Salute"] = {
438793,
},
["Destrozador de cáscaras"] = {
438794,
},
["Ignite Hot Spring [DNT]"] = {
438796,
},
["[DNT] Candle King Ambushes Player at Dungeon"] = {
438798,
445589,
459241,
460018,
},
["[DNT] Magical Weapons"] = {
438799,
},
["Rastro corrupto"] = {
438803,
438984,
438986,
1214853,
1232105,
},
["Cosmetic - WASit02 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
438805,
},
["[DNT]Ping Eels"] = {
438806,
},
["Hay que brillar"] = {
438808,
438809,
438810,
},
["[DNT]Cancel Bug Auras"] = {
438820,
},
["Dos duros"] = {
438821,
},
["Diablillo diabólico"] = {
438822,
},
["Descarga diabólica"] = {
438823,
},
["Oscuridad rezumante"] = {
438837,
438838,
438839,
438841,
438842,
439339,
461570,
461572,
461587,
1214371,
1214372,
1214401,
},
["Toss Dice [DNT]"] = {
438840,
1220507,
1249167,
1253097,
1253100,
},
["Lots of Box on board [DNT]"] = {
438843,
},
["Espuma reactiva"] = {
438844,
438846,
451312,
451701,
452242,
452257,
452277,
452287,
452300,
452370,
453768,
453811,
454305,
454308,
455953,
455954,
455955,
460150,
460791,
460794,
464642,
464723,
464922,
},
["Desaparición de amigo verde"] = {
438851,
},
["Premonición de clarividencia"] = {
438855,
440725,
},
["Tejido umbrío"] = {
438860,
439323,
439324,
440803,
446717,
446718,
446719,
459877,
459881,
},
["[DNT] Target Emote Salute"] = {
438867,
},
["[DNT] Flavor Conversation"] = {
438869,
438876,
},
["[DNT] Conversation and Prevention Aura"] = {
438870,
},
["Lanzar bomba arathi"] = {
438875,
438946,
464911,
},
["[DNT] Push Socket Gem Tutorial"] = {
438882,
},
["[DNT] Socket Gem Tutorial Credit"] = {
438884,
},
["Subirse rata al hombro"] = {
438887,
},
["Leotardos de tela de competidor algariano"] = {
438889,
},
["Hombreras de tela de competidor algariano"] = {
438890,
},
["Botines de tela de competidor algariano"] = {
438891,
},
["Braciles de tela de competidor algariano"] = {
438892,
},
["Caperuza de tela de competidor algariano"] = {
438893,
},
["Guantes de tela de competidor algariano"] = {
438894,
},
["Guerrera de tela de competidor algariano"] = {
438895,
},
["Fajín de tela de competidor algariano"] = {
438896,
},
["Capa de tela de competidor algariano"] = {
438897,
},
["Botas de cuero de competidor algariano"] = {
438898,
},
["Pechera de cuero de competidor algariano"] = {
438899,
},
["Máscara de cuero de competidor algariano"] = {
438900,
},
["Hombreras de cuero de competidor algariano"] = {
438901,
},
["Cinturón de cuero de competidor algariano"] = {
438902,
},
["Calzas de cuero de competidor algariano"] = {
438903,
},
["Guantes de cuero de competidor algariano"] = {
438904,
},
["Cubremuñecas de cuero de competidor algariano"] = {
438905,
},
["Botines de anillas de competidor algariano"] = {
438906,
},
["Malla de anillas de anillas de competidor algariano"] = {
438907,
},
["Capucha de anillas de competidor algariano"] = {
438908,
},
["Cubrehombros de anillas de competidor algariano"] = {
438909,
},
["Faja de anillas de competidor algariano"] = {
438910,
},
["Leotardos de anillas de competidor algariano"] = {
438911,
},
["Guanteletes de anillas de competidor algariano"] = {
438912,
},
["Puños de anillas de competidor algariano"] = {
438913,
},
["Coraza de placas de competidor algariano"] = {
438914,
},
["Escarpes de placas de competidor algariano"] = {
438915,
},
["Guanteletes de placas de competidor algariano"] = {
438916,
},
["Yelmo de placas de competidor algariano"] = {
438917,
},
["Grebas de placas de competidor algariano"] = {
438918,
},
["Espaldares de placas de competidor algariano"] = {
438919,
},
["Guardarrenes de placas de competidor algariano"] = {
438920,
},
["Guardabrazos de placas de competidor algariano"] = {
438921,
},
["Gafas de tela de competidor algariano"] = {
438922,
},
["Gafas de cuero de competidor algariano"] = {
438923,
},
["Gafas de malla de competidor algariano"] = {
438924,
},
["Gafas de placas de competidor algariano"] = {
438925,
},
["Brazales de tela de competidor algariano"] = {
438926,
},
["Brazales de cuero de competidor algariano"] = {
438927,
},
["Brazales de malla de competidor algariano"] = {
438928,
},
["Brazales de placas de competidor algariano"] = {
438929,
},
["Situación peliaguda"] = {
438931,
438932,
438933,
},
["Push Loot - Nebb's Improved Poultice [DNT]"] = {
438936,
},
["Fog Wither Runaway Ping [DNT]"] = {
438939,
},
["Apply Poultice Healing Splash [DNT]"] = {
438943,
},
["Sobrecargar hierba cristalizada"] = {
438952,
},
["Sobrecarga hierba alterada"] = {
438953,
},
["Sobrecargar hierba irradiada"] = {
438955,
},
["Charcos de ácido"] = {
438957,
439776,
439777,
457444,
457467,
},
["Sobrecargar hierba imbuida de esporas"] = {
438961,
},
["Tripas instantáneas (propio)"] = {
438964,
},
["Abusar del canal"] = {
438967,
},
["Aguijón triturador"] = {
438971,
438975,
441410,
441413,
},
["Cliente C"] = {
438972,
},
["Kobold Insta-Gib Name Change [DNT]"] = {
438977,
},
["[DNT] Push Scrapping Tutorial"] = {
438978,
},
["Cliente B"] = {
438981,
},
["Cliente D"] = {
438982,
},
["Arco del capitán forestal"] = {
438985,
},
["[DNT] Talk to Momentus"] = {
438991,
},
["Box on board [DNT]"] = {
438992,
441819,
450067,
1277433,
},
["Explosión tóxica"] = {
438999,
439012,
439024,
},
["Acid"] = {
439000,
439943,
440130,
},
["Acurrucarse cap.01->cap.02"] = {
439004,
},
["Domada"] = {
439006,
},
["[DNT] Flight Course Complete"] = {
439007,
},
["Alyza Ping (DNT)"] = {
439008,
},
["Purga destructiva"] = {
439009,
},
["Kill Credit: Improved Poultice Acquired [DNT]"] = {
439011,
},
["[DNT] Missile Range Complete"] = {
439013,
},
["[DNT] Bombing Run Complete"] = {
439014,
},
["Aceptar portavoz ausente"] = {
439018,
},
["Canal de Vacío skardyn"] = {
439019,
},
["Viaje doloroso"] = {
439020,
439033,
},
["[DNT] Summon - 02"] = {
439022,
449653,
},
["[DNT] Maintain Summons 02"] = {
439023,
449654,
},
["[DNT] Summon - 03"] = {
439025,
},
["[DNT] Maintain Summons 03"] = {
439026,
},
["[DNT] Spawn Eggs"] = {
439027,
439034,
439039,
453216,
453222,
453224,
},
["Run From Fog Drogher Ping [DNT]"] = {
439030,
},
["Gancho por lo bajo"] = {
439031,
},
["[DNT] Endless Possbility Fixup Flag Account Quest"] = {
439032,
},
["[DNT] Screenshake"] = {
439035,
1217866,
1242569,
1266600,
1271395,
1275966,
1278153,
},
["Royal Condemnation"] = {
439036,
441235,
},
["Armonización de Azeroth"] = {
439038,
441369,
},
["Portal cristalino"] = {
439043,
439055,
441371,
441373,
},
["Terráneo - Talla"] = {
439049,
},
["Gema meta"] = {
439052,
},
["Gema de engranaje"] = {
439053,
},
["[DNT] Bomb Target Strike"] = {
439057,
},
["Ala de piedra del despertar"] = {
439058,
},
["Ala de rubí del despertar"] = {
439060,
},
["Polishing [DNT]"] = {
439062,
},
["Activar gólem"] = {
439064,
},
["Jump to box [DNT]"] = {
439071,
457037,
457074,
461864,
},
["Invocar mantenimiento"] = {
439074,
},
["Cajón nada sospechoso"] = {
439075,
457038,
457358,
},
["[DNT] Summon Vignette"] = {
439076,
},
["Condemned"] = {
439136,
},
["Reorganizar las fuerzas"] = {
439137,
},
["Salvajizo viajero"] = {
439138,
},
["Influencia Arcana"] = {
439139,
439169,
439185,
439186,
},
["Terráneo - Herrería"] = {
439142,
449183,
},
["Terráneo - Pala"] = {
439144,
},
["Terráneo - Minería"] = {
439146,
},
["[DNT] Stormrook Overloaded Override - Wider Cone"] = {
439150,
},
["¡Pompas!"] = {
439152,
},
["Glamur"] = {
439153,
},
["[DNT] Summon T3 Skardyn"] = {
439160,
},
["[DNT] Bronze Doorway"] = {
439161,
},
["Invocar a Pelines"] = {
439162,
439163,
},
["¡Sujeta esto!"] = {
439167,
439173,
},
["[DNT] Summon arcane visual"] = {
439168,
},
["Sobrecarga de mutágeno"] = {
439172,
441538,
},
["Cubierto de tierra"] = {
439174,
439213,
},
["Covered in Dirt"] = {
439175,
439212,
},
["Tirando de la seda"] = {
439178,
439180,
439184,
439206,
},
["[DNT] Cooking Pot"] = {
439179,
},
["Repulsión de Carga de topo"] = {
439181,
},
["Carga de topo"] = {
439182,
},
["Gear Palanquin Cosmetic"] = {
439187,
},
["Duplicación Arcana"] = {
439189,
439190,
},
["Duplicación Arcana - Micoflor"] = {
439192,
},
["Clase - Caballero de la Muerte - Invocar - Bestia de sangre"] = {
439193,
},
["Duplicación Arcana - Orbínida"] = {
439194,
},
["Duplicación Arcana - Cebo mortal"] = {
439195,
},
["Duplicación Arcana - Flor de la bendición"] = {
439196,
},
["Duplicación Arcana - Lanza de Arathor"] = {
439197,
},
["Fermentación ardiente"] = {
439202,
439325,
439330,
},
["[DNT] Lobby Pirate Weapon Visual Swap"] = {
439204,
},
["[DNT] Lobby Pirate Weapon Idle"] = {
439207,
},
["Recién ascendido"] = {
439211,
},
["[DNT] Fog Beast Red Visual"] = {
439225,
440039,
},
["[DNT] Fog Beast Black Visual"] = {
439227,
},
["Reloj de arena fugaz"] = {
439228,
},
["Piedra de bronce acelerada"] = {
439229,
},
["Cronógrafo desacelerado"] = {
439230,
},
["Hiperesfera efímera"] = {
439231,
},
["Hebra temporal sincrónica"] = {
439232,
},
["Ídolo de la Madre Tierra"] = {
439237,
439256,
439668,
439818,
458916,
458917,
458918,
458919,
458921,
458922,
458923,
458924,
458925,
458926,
458927,
458928,
},
["[DNT] Lobby Pirate Weapon Disarm Ranged"] = {
439240,
},
["[DNT] Lobby Pirate Weapon Disarm Melee"] = {
439242,
},
["FX Poison Wave Test - SK [DNT]"] = {
439253,
},
["[DNT] Player Appearance Aura - Tier 1"] = {
439255,
},
["[DNT] Player Appearance Aura - Tier 2"] = {
439259,
},
["[DNT] Player Appearance Aura - Tier 3"] = {
439264,
},
["Corona de velas"] = {
439279,
439322,
439346,
439351,
},
["Hojas de telarañas"] = {
439299,
439306,
439315,
439334,
439359,
439387,
439417,
439427,
439444,
439525,
439526,
439535,
439536,
439751,
439759,
},
["[DNT] Underwater Mount Rope Beam"] = {
439326,
},
["Ídolo tocado por la Luz"] = {
439327,
439329,
439674,
458966,
458967,
458968,
458969,
458970,
458971,
458972,
458973,
458974,
},
["Tembloroso"] = {
439328,
441711,
},
["Combat Ping [DNT]"] = {
439340,
},
["Ensamblamiento"] = {
439341,
},
["[DNT] Combat Protection"] = {
439344,
439345,
},
["Mira de caza"] = {
439348,
439352,
439353,
439374,
445598,
459025,
459026,
459027,
459030,
459031,
459032,
459035,
459036,
459037,
},
["Aprender transfiguración: yelmo de Adalid del Botín"] = {
439355,
},
["Periodic Bow Shoot [DNT]"] = {
439356,
439357,
},
["10.2.5 Ann de HS - Mesa de HS - Taburete - Nombre de espejo"] = {
439358,
},
["Subidón imbuido de esporas"] = {
439360,
439466,
},
["¡Ahora soy Zi-Zi!"] = {
439361,
},
["Periodic Smite [DNT]"] = {
439362,
439363,
},
["Ready Bow [DNT]"] = {
439364,
},
["Cerveza tostada en erupción"] = {
439365,
439645,
439649,
439650,
439652,
439654,
439657,
439988,
439991,
439997,
440019,
440020,
442042,
},
["¡Reunid a las tropas!"] = {
439366,
439367,
},
["Aprender transfiguración: toga de Adalid del Botín"] = {
439370,
},
["Aprender transfiguración: pies de Adalid del Botín"] = {
439372,
},
["Aprender transfiguración: cinturón de Adalid del Botín"] = {
439373,
},
["Aprender transfiguración: muñecas de Adalid del Botín"] = {
439375,
},
["Aprender transfiguración: manos de Adalid del Botín"] = {
439377,
},
["Aprender transfiguración: piernas de Adalid del Botín"] = {
439378,
},
["Aprender transfiguración: capa de Adalid del Botín"] = {
439379,
},
["Aprender transfiguración: sobrehombros de Adalid del Botín"] = {
439380,
},
["Convocando al enjambre"] = {
439381,
},
["Aprender transfiguración: bastón de Adalid del Botín"] = {
439382,
},
["Aprender transfiguración: espada de Adalid del Botín 1"] = {
439383,
},
["Aprender transfiguración: espada de Adalid del Botín 2"] = {
439384,
},
["Aprender transfiguración: hacha de Adalid del Botín"] = {
439386,
},
["Aprender transfiguración: pistola de Adalid del Botín"] = {
439388,
},
["Aprender transfiguración: daga"] = {
439389,
},
["Aprender transfiguración: espada 1"] = {
439390,
},
["Aprender transfiguración: espada 2"] = {
439391,
},
["Aprender transfiguración: hacha"] = {
439392,
},
["Aprender transfiguración: pistola 1"] = {
439393,
},
["Aprender transfiguración: pistola 2"] = {
439394,
},
["Invocar a Zi-Zi para convertirse en vehículo"] = {
439400,
},
["Anomalías cambiantes"] = {
439401,
439415,
439481,
439483,
439486,
439501,
439513,
},
["Abandon ZZ Vehicle and Return [DNT]"] = {
439402,
},
["[DNT] Assent Bloke"] = {
439404,
},
["[DNT] Agree Gentleman"] = {
439405,
},
["[DNT] Concur Sir"] = {
439406,
},
["Vísceras oscuras"] = {
439408,
439409,
1232116,
1232118,
},
["Redes endurecidas"] = {
439412,
455831,
},
["Coraje intrépido"] = {
439413,
},
["Llamar a jinete de la tormenta"] = {
439416,
439425,
439433,
},
["Red de acechador"] = {
439419,
440987,
455816,
},
["Ring Visual [DNT]"] = {
439421,
1225674,
1226789,
1227273,
},
["Ring Credit [DNT]"] = {
439422,
453117,
1223738,
},
["Lightning Trail [DNT]"] = {
439424,
},
["Infusión de cristales"] = {
439426,
},
["Turbo Boost Cosmetic"] = {
439442,
},
["Aprender transfiguración: yelmo 1"] = {
439445,
},
["Aprender transfiguración: yelmo 2"] = {
439446,
},
["Aprender transfiguración: pies 1"] = {
439448,
},
["Aprender transfiguración: pies 2"] = {
439450,
},
["Aprender transfiguración: piernas 1"] = {
439451,
},
["Aprender transfiguración: piernas 2"] = {
439452,
},
["Aprender transfiguración: torso"] = {
439453,
},
["Aprender transfiguración: camisa"] = {
439454,
},
["Aprender transfiguración: capa 1"] = {
439455,
},
["Aprender transfiguración: capa 2"] = {
439456,
},
["Aprender transfiguración: guantes 1"] = {
439457,
},
["Aprender transfiguración: guantes 2"] = {
439458,
},
["Tendencia descendente"] = {
439467,
439468,
439474,
},
["Reliquia del buscador de antaño"] = {
439470,
439690,
459086,
459087,
459088,
459089,
459090,
459091,
},
["Aprender hechizo: Feliz"] = {
439475,
},
["Aprender hechizo: Pompas"] = {
439477,
},
["Aprender hechizo: Petrogilito"] = {
439478,
},
["[DNT] Failsafe Match Teleport (OJF)"] = {
439487,
},
["Void Beam - Cosmetic [DNT]"] = {
439489,
443690,
444512,
},
["Aprender juguete: señal de advertencia"] = {
439490,
},
["Tromba de Fuego Sagrado"] = {
439496,
439549,
439554,
1312162,
1312201,
1312202,
},
["[DNT] Maintain Teleport and Ride Aura"] = {
439499,
},
["Interact Blocker [DNT]"] = {
439508,
453354,
},
["Floritura del capitán"] = {
439511,
},
["[DNT] Cancel Pandaria Event Shard"] = {
439514,
},
["Invocar estela de sombra"] = {
439515,
439516,
443460,
1240990,
},
["[DN] Saltar al suelo"] = {
439519,
439533,
441308,
441310,
},
["Paso sinérgico"] = {
439522,
439534,
439983,
439985,
439989,
440049,
440153,
441381,
441384,
},
["Fallecimiento del ocaso"] = {
439523,
},
["Crecimiento boyante"] = {
439528,
},
["Florecimientos simbióticos"] = {
439530,
},
["Vides buscasangre"] = {
439531,
},
["Update Interactions [DNT]"] = {
439532,
440454,
},
["[DNT] Fog Beast Green Visual"] = {
439537,
},
["Escaneo activo"] = {
439538,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - 1. Ping Area Trigger Creator"] = {
439541,
},
["¡Motín!"] = {
439544,
},
["Web Blades"] = {
439547,
},
["Montar sobre vehículo y cambiar reacción"] = {
439550,
},
["Asiento 1 de la montura de Lanzamiento inverso (CREADOR DE DEMONIOS) - ÚNICO"] = {
439551,
},
["Adalid del Botín"] = {
439552,
},
["Sentido del deber"] = {
439556,
},
["11.0 Z2 - Nivel máximo - Cap. 3 - M2 - Patada detectora goblin"] = {
439557,
},
["Nube de esporas infecciosas"] = {
439561,
442372,
442381,
},
["Pit Lord - Cosmetic - Portal"] = {
439562,
441337,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - INSIDE POI 2. PING BACK TO VEHICLE"] = {
439563,
},
["Periodic duck despawn [DNT]"] = {
439564,
},
["Residuo devorador"] = {
439569,
450905,
1252064,
1252065,
},
["Residuo voraz"] = {
439570,
450903,
},
["Residuo famélico"] = {
439571,
450904,
},
["Lanzador de bengalas centinela"] = {
439572,
439573,
},
["Dagas del Nexo"] = {
439576,
440149,
440197,
1245219,
1245240,
1245241,
1245242,
1245291,
1246203,
1250849,
1250850,
1250853,
1250854,
1250855,
1250938,
},
["Orador silenciado"] = {
439577,
457144,
},
["Niebla carmesí"] = {
439579,
440063,
},
["Wild Magic [DNT]"] = {
439580,
},
["Drenar energía periódicamente"] = {
439582,
},
["[DNT] Can Start Q01/02 Conversation"] = {
439583,
},
["[DNT] Start Q01/02 Conversation"] = {
439585,
},
["Polinizar, inmolar"] = {
439592,
},
["[DNT] Flamethrower Trigger"] = {
439593,
},
["Recogiendo un lanzallamas"] = {
439596,
},
["Colegabeja"] = {
439597,
},
["Asignar"] = {
439602,
},
["[DNT] Flamethrower Visual"] = {
439603,
},
["Niebla verde"] = {
439604,
},
["Niebla oscura"] = {
439605,
},
["Flower Cosmetic"] = {
439609,
450701,
450702,
450703,
450704,
450705,
},
["Desplegar feromonas"] = {
439610,
},
["Reunir a tus fuerzas"] = {
439611,
439612,
439613,
439614,
},
["[DNT]Valdrakken Citizen Kill Credit Spell"] = {
439615,
},
["¡Que arda todo!"] = {
439616,
439698,
},
["Tromba de cohetes (línea)"] = {
439617,
439618,
439622,
},
["Gema de recuerdos despojada"] = {
439619,
},
["[DNT] Hit Reaction - VFX - Damage"] = {
439620,
},
["Tajo sombrío"] = {
439621,
439686,
439687,
1267225,
1267227,
1268873,
1280304,
},
["Lanzatelarañas"] = {
439628,
440695,
},
["[DNT] Hit Confirmation - VFX - Damage"] = {
439631,
},
["[DNT] Hit Reaction - VFX - Poison"] = {
439633,
},
["Indumentaria: Calzas de bucanero intrépido"] = {
439634,
},
["[DNT] Hit Reaction - VFX - Knockback"] = {
439636,
},
["Sombra resonante"] = {
439637,
439647,
439746,
439752,
447254,
1227006,
1227010,
},
["[DNT] Hit Reaction - VFX - Stun"] = {
439638,
},
["[DNT] Hit Reaction - VFX - Pull"] = {
439639,
},
["[DNT] Hit Reaction - VFX - Slow"] = {
439641,
},
["[DNT] Hit Reaction - VFX - Silence"] = {
439642,
},
["Proceso de eliminación"] = {
439644,
439646,
439763,
439764,
},
["Thrall Leap [DNT]"] = {
439653,
439656,
},
["Distorsión de llama de las Sombras"] = {
439658,
439660,
},
["Summon Lilian [DNT]"] = {
439662,
},
["Summon Y'tekhi [DNT]"] = {
439664,
},
["Maintain Lilian + Y'tekhi Guardians [DNT]"] = {
439665,
},
["Stormrook Takeoff [DNT]"] = {
439666,
},
["Ídolo de hierro irrompible"] = {
439669,
439837,
439883,
440997,
452727,
458046,
458939,
458940,
458941,
458942,
458943,
458945,
458946,
458947,
458948,
458949,
458951,
458952,
458953,
458954,
458955,
},
["Invocar a Miral Zarpasesina"] = {
439675,
439676,
},
["[DNT] Timerunning Test Spell"] = {
439677,
},
["[DNT] Summon Test Aura 2"] = {
439678,
},
["[DNT] Return to Dragonriding Tutorial"] = {
439679,
},
["Anochecedor"] = {
439692,
439695,
439696,
439697,
},
["[DNT] Hit Reaction - Camera Shake - Extra Small"] = {
439699,
},
["[DNT] Hit Reaction - Camera Shake - Small"] = {
439700,
},
["[DNT] Catch"] = {
439701,
},
["Misiles del Vacío"] = {
439702,
439706,
439730,
1282109,
1282112,
},
["Bismuto"] = {
439705,
},
["Aqirita"] = {
439707,
},
["Colmilloférreo"] = {
439708,
},
["Bismuto rico"] = {
439709,
},
["Aqirita rica"] = {
439710,
},
["Colmilloférreo rico"] = {
439711,
},
["Veta de bismuto"] = {
439712,
},
["Veta de aqirita"] = {
439713,
},
["Veta de colmilloférreo"] = {
439714,
},
["Bismuto cristalizado"] = {
439715,
},
["Aqirita cristalizada"] = {
439716,
},
["Colmilloférreo cristalizado"] = {
439717,
},
["Bismuto supurante"] = {
439718,
},
["Aqirita supurante"] = {
439719,
},
["Colmilloférreo supurante"] = {
439720,
},
["Bismuto de mina sencilla"] = {
439721,
},
["Aqirita de mina sencilla"] = {
439722,
},
["Colmilloférreo de mina sencilla"] = {
439723,
},
["Bismuto camuflado"] = {
439724,
},
["Aqirita camuflada"] = {
439725,
},
["Colmilloférreo camuflado"] = {
439726,
},
["Bismuto enmarañado"] = {
439727,
},
["Aqirita enmarañada"] = {
439728,
},
["Colmilloférreo enmarañado"] = {
439729,
},
["Temática: ricos"] = {
439735,
},
["Temática de veta"] = {
439736,
},
["Temática: cristalizados"] = {
439737,
},
["Temática: supurantes"] = {
439738,
},
["Temática: de mina sencilla"] = {
439739,
},
["Temática: camuflados"] = {
439740,
},
["Temática enmarañada"] = {
439741,
},
["Sobrecargar cristalizados"] = {
439742,
},
["Sobrecargar supurantes"] = {
439743,
},
["Sobrecargar explosivos"] = {
439744,
},
["Sobrecargar depósito enmarañado"] = {
439747,
},
["Aurora"] = {
439760,
},
["Silken Tomb"] = {
439762,
439769,
439835,
439846,
439847,
440665,
441929,
},
["Desequipar"] = {
439772,
},
["Desgarro de telaraña"] = {
439794,
439795,
445494,
},
["Caída ralentizada"] = {
439802,
},
["[DNT] Celormu Up"] = {
439803,
},
["[DNT] Celormu Down"] = {
439804,
},
["Hablar con Vanathia"] = {
439805,
},
["[DNT] Restart Tutorial"] = {
439806,
},
["[DNT] Restart Tutorial No Breadcrumb"] = {
439807,
},
["[DNT] Archaios is Alive"] = {
439810,
},
["Pulverización erosiva"] = {
439811,
440191,
448887,
448888,
451471,
451479,
451499,
},
["Engendro infestado"] = {
439812,
439815,
439817,
455284,
455373,
459658,
},
["Tumba de seda"] = {
439813,
439814,
439825,
439827,
439829,
439852,
439865,
439869,
439932,
439934,
439935,
440229,
},
["Ondear antorcha"] = {
439816,
},
["Vela de sangre negra"] = {
439819,
},
["[DNT] Push Essence Tutorial"] = {
439828,
},
["Miasma sangriento"] = {
439832,
1305735,
1305745,
1305769,
1305778,
},
["Calabacín despojado A"] = {
439833,
441446,
},
["Réplica fría"] = {
439834,
439836,
439840,
},
["Calabacín despojado B"] = {
439839,
},
["Calabacín despojado C"] = {
439844,
},
["Gemas de recuerdos despojadas"] = {
439849,
},
["[DNT] Storm Sudden Death Aura - Intensity One"] = {
439850,
439936,
},
["[DNT] Storm Sudden Death Aura"] = {
439853,
439909,
439937,
439938,
},
["Bota vieja despojada"] = {
439855,
},
["Relámpago violento"] = {
439856,
1257565,
1257566,
1257569,
1257576,
},
["Sermón oscuro"] = {
439857,
439858,
439861,
1301145,
1301146,
1301155,
},
["[DNT] Push Thread Tutorial"] = {
439863,
},
["[DNT] Scare Spiderlings"] = {
439864,
},
["Elemental enfadado"] = {
439866,
},
["Cazar bajo cielos despejados"] = {
439868,
},
["Perseverancia de acechador salvaje"] = {
439874,
},
["KC: Tab News Delivered [DNT]"] = {
439876,
},
["KC: Bosh [DNT]"] = {
439877,
},
["KC: Tab Cleared [DNT]"] = {
439878,
},
["KC: Innkeeper [DNT]"] = {
439879,
},
["Florecimiento resistente"] = {
439880,
},
["[DNT] Reverse Cast Mirror Image"] = {
439881,
},
["Red de raíces"] = {
439882,
439887,
439888,
},
["Infusión estratégica"] = {
439890,
439891,
},
["Bombing Credits [DNT]"] = {
439892,
},
["Vórtice enredador"] = {
439895,
},
["[DNT] Client Scene: Brinthe Becomes High Speaker"] = {
439896,
465025,
},
["Invocar cavapozos de cueva bicéfalo"] = {
439898,
},
["Puerta del gusano"] = {
439899,
439900,
},
["Caminar florido"] = {
439901,
439902,
},
["KC: Shalea [DNT]"] = {
439906,
},
["KC: Valyka [DNT]"] = {
439907,
},
["KC: Svart [DNT]"] = {
439908,
},
["KC: Coal Delivered [DNT]"] = {
439910,
},
["KC: Tools Delivered [DNT]"] = {
439911,
},
["[DNT] Storm Sudden Death Aura - Intensity Two"] = {
439912,
},
["[DNT] Storm Sudden Death Aura - Intensity Three"] = {
439913,
},
["Montar en el gusano"] = {
439914,
439916,
439923,
439925,
},
["[DNT] Storm Sudden Death Aura - Intensity Four"] = {
439915,
},
["Daga letal"] = {
439919,
},
["Arma predeterminada"] = {
439921,
},
["Cuchilla de hierro sangrienta"] = {
439922,
},
["Mandoble calcificado"] = {
439924,
},
["Poder de acechador salvaje"] = {
439926,
},
["Sable de acero negro"] = {
439927,
},
["Sigilo dorado de Adalid del Botín"] = {
439928,
},
["Vínculo con la naturaleza"] = {
439929,
},
["Estoque refinado de Adalid del Botín"] = {
439930,
},
["Alfanje de plata de Adalid del Botín"] = {
439931,
},
["Rebanacuellos de Adalid del Botín"] = {
439933,
},
["Paso de sombra"] = {
439940,
439941,
440417,
440418,
},
["Escudo de expulsión"] = {
439948,
440739,
},
["Cañón de mano de Adalid del Botín"] = {
439949,
},
["Cañón de cobre"] = {
439950,
},
["Multidisparo maravilloso"] = {
439951,
},
["Pistola predeterminada"] = {
439952,
},
["Decoy_OLD [DNT]"] = {
439957,
},
["[DNT] Niffen Clone"] = {
439962,
443289,
455579,
},
["Misiones diarias: Desembarco del León"] = {
439963,
439965,
},
["Misiones diarias: Punto de Dominio"] = {
439964,
439966,
},
["Misiones diarias: Klaxxi"] = {
439967,
439969,
},
["[DNT] Reverse Cast Copy Brann"] = {
439968,
},
["[DNT] Undead Clone Shimmer"] = {
439970,
},
["Misiones diarias: Orden del Dragón Nimbo"] = {
439972,
439973,
},
["Misiones diarias: Isla Intemporal"] = {
439974,
439975,
},
["Misiones diarias: Isla del Trueno"] = {
439976,
439977,
439978,
439979,
},
["Invocar clon zombi"] = {
439980,
},
["Barrera flamígera"] = {
439984,
},
["Lluvia llameante"] = {
439986,
440000,
},
["[DNT] Free Priest"] = {
439993,
},
["Invocar a Profundo"] = {
439994,
439999,
},
["Telarañas apresadoras"] = {
440001,
464748,
},
["Motor fantástico"] = {
440003,
},
["Fiebre de sangre"] = {
440005,
440769,
},
["Lluvia terránea"] = {
440007,
440101,
440102,
},
["Atisbar la paz"] = {
440008,
440016,
},
["Cepillo polvoriento"] = {
440009,
},
["Blood Burst [DNT]"] = {
440011,
},
["[DNT] Priest Follow"] = {
440017,
},
["Eliminador de telarañas"] = {
440018,
},
["Beguiling Lure Aura [DNT]"] = {
440024,
},
["Cebo cautivador"] = {
440025,
},
["[DNT] Barrel Explosion - Cancel"] = {
440029,
},
["Vínculo de oscuridad"] = {
440031,
443532,
},
["Agarre tenaz"] = {
440033,
440035,
},
["Reduced Wild Wallop Damage [DNT]"] = {
440038,
},
["Crueldad de Xalan"] = {
440040,
},
["Alma ennegrecida"] = {
440043,
441638,
445731,
445736,
},
["Ferocidad de Xalan"] = {
440044,
},
["Marca de Peroth'arn"] = {
440045,
},
["Marca de Xavius"] = {
440046,
},
["Actividad despierta semanal"] = {
440047,
},
["Rituales Odio Feroz"] = {
440048,
},
["Tácticas Almaumbrías"] = {
440051,
},
["Semillas de su desaparición"] = {
440055,
},
["Maldición del sátiro"] = {
440057,
442804,
},
["Aura de debilitamiento"] = {
440059,
449587,
},
["Resiliencia de Zevrim"] = {
440065,
},
["Boceto de Pezuña Enferma"] = {
440070,
},
["Remove Validation [DNT]"] = {
440075,
},
["[DNT] Pet Test"] = {
440076,
},
["Rezumando miel"] = {
440082,
440087,
441171,
441179,
449702,
},
["Bolsa grande de blasones de ensueño de draco"] = {
440088,
},
["Paso de esquisto"] = {
440099,
440100,
},
["Faltriquera grande de blasones despiertos de vástago"] = {
440103,
},
["Flight Aura [DNT]"] = {
440115,
460471,
1215271,
1256804,
},
["Constitución armoniosa"] = {
440116,
},
["Brotes gemelos"] = {
440117,
},
["Trepadores vigorosos"] = {
440119,
},
["Crecimiento detonante"] = {
440120,
440121,
440122,
},
["[DNT] Desecrated Ground"] = {
440125,
},
["Consagrar suelo"] = {
440126,
},
["[DNT] Command Priest Override Aura"] = {
440127,
},
["[DNT] Consecrate Ground"] = {
440128,
},
["Hoces de hielo"] = {
440129,
440132,
440135,
440136,
440145,
440218,
440234,
440238,
},
["[DNT] Call Priest"] = {
440133,
},
["Marinado con miel"] = {
440134,
440138,
440140,
440141,
463746,
},
["Web Muck"] = {
440142,
440144,
},
["[DNT] Fire Impact Visual"] = {
440146,
},
["Explosión de bomba férrea"] = {
440152,
449750,
},
["[DNT] Parrot Glider"] = {
440155,
},
["[DNT] Fall - Land- Explosion - Parrot"] = {
440157,
},
["Charco de sangre nerubiana"] = {
440165,
},
["Glifo de Pisotón de silfelino"] = {
440170,
},
["Recolector de esporas"] = {
440173,
440174,
},
["Listo para alimentarse"] = {
440177,
},
["Impacto temerario"] = {
440178,
},
["Potenciación cristalina"] = {
440183,
},
["¡Choca esos cinco!"] = {
440186,
440198,
440199,
447014,
447015,
447459,
447463,
447505,
447534,
458653,
},
["[DNT] Player Vehicle Aura - Parrot"] = {
440190,
},
["Erosión persistente"] = {
440193,
463428,
},
["[DNT] Ping Portal"] = {
440201,
},
["Línea de bombardeo"] = {
440203,
},
["Infligir muerte"] = {
440205,
470593,
},
["Notes Event Started Ping [DNT]"] = {
440209,
},
["[DNT] Summon Lava Slug"] = {
440211,
},
["Corroer telarañas"] = {
440214,
},
["Veneno horripilante"] = {
440215,
},
["Fingir muerte (Sin animación, personal)"] = {
440216,
},
["[DNT] Juiced Up"] = {
440223,
440536,
},
["[DNT] Nature Beam"] = {
440228,
445267,
},
["Una bota vieja"] = {
440230,
},
["[DNT] Air Root Then Boost"] = {
440237,
},
["Cubierto de arañas"] = {
440239,
},
["Liberar de la telaraña"] = {
440240,
},
["[DNT]Survey the Surveyors Kill Credit"] = {
440241,
},
["Event Ended Ping [DNT]"] = {
440242,
},
["<DNT> Despawn"] = {
440243,
1245460,
1287695,
},
["Carretilla"] = {
440244,
},
["Escoba"] = {
440245,
},
["Red kóbold"] = {
440248,
445925,
},
["Glifo de Lanza de Bastión"] = {
440250,
},
["Glifo de La caza"] = {
440251,
},
["Glifo de Pasto de las llamas"] = {
440255,
},
["Glifo de Decreto elisio"] = {
440256,
},
["Glifo de Juegos mentales"] = {
440257,
},
["Glifo de Extremidad abominable"] = {
440258,
},
["Glifo de Chakram de muerte"] = {
440261,
},
["Glifo de Poder cambiante"] = {
440262,
},
["Glifo de Chispa radiante"] = {
440264,
},
["Glifo de Armas de orden"] = {
440265,
},
["Glifo de Estrago divino"] = {
440267,
},
["Glifo de Bendición de las estaciones"] = {
440268,
},
["Glifo de Reprimenda resonante"] = {
440270,
},
["Glifo de Sepsis"] = {
440272,
},
["Glifo de Flagelación"] = {
440275,
},
["Glifo de Oleada primigenia"] = {
440276,
},
["Enfado poderoso"] = {
440277,
},
["Glifo de Putrefacción de alma"] = {
440278,
},
["Abrir rejilla"] = {
440280,
},
["Placas rúnicas grabadas"] = {
440282,
440289,
440290,
},
["Glifo de Convocar a los espíritus"] = {
440286,
},
["Glifo de Enjambre adaptable"] = {
440287,
},
["Aullido potenciador"] = {
440288,
},
["Peculiar Fungi"] = {
440294,
},
["Hongos peculiares - Inspeccionado"] = {
440298,
},
["Alchemy Event Started Ping [DNT]"] = {
440303,
},
["Ráfagas de las Sombras"] = {
440308,
},
["Infiltrándose"] = {
440319,
},
["Exfiltración"] = {
440320,
},
["Invocar dispositivo de veneno 01"] = {
440322,
440323,
440325,
},
["Regalo de Xal'atath"] = {
440328,
1216944,
1221061,
1221063,
},
["Pergamino intemporal de intelecto"] = {
440354,
},
["Pergamino intemporal de entereza"] = {
440355,
},
["[DNT] Tank"] = {
440356,
},
["Arrebato Arcano"] = {
440357,
441312,
},
["[DNT] Assist"] = {
440358,
},
["Pergamino intemporal de lo salvaje"] = {
440361,
},
["Pergamino intemporal de grito de batalla"] = {
440364,
},
["Visión mejorada"] = {
440365,
},
["Cañón platanero de Dingue Ookem"] = {
440369,
440374,
},
["Visiones imbuidas de esporas"] = {
440371,
440379,
},
["Trituradoras del Vacío"] = {
440377,
440403,
440407,
440413,
440521,
440566,
453683,
},
["Explosión imbuida de esporas"] = {
440378,
},
["Elekk rosa: Vehículo"] = {
440382,
},
["Rociado con polvo de latigampiñón"] = {
440383,
},
["Cubierto de polvo de latigampiñón"] = {
440385,
},
["[DNT] Storm Sudden Death Aura - V2"] = {
440392,
},
["Ventaja de asaltante temporal"] = {
440393,
},
["Carga de elekk rosa"] = {
440394,
},
["Tainted"] = {
440404,
440405,
},
["[DNT] Negatively Charged"] = {
440410,
},
["Montar en elekk rosa"] = {
440415,
440423,
},
["Shunpo sombrío"] = {
440419,
440425,
440434,
440437,
},
["Paranoia oscura"] = {
440420,
441285,
441286,
441391,
},
["Dosis experimental"] = {
440421,
440435,
442526,
442659,
442660,
},
["[DNT]Red Flower Kill Credit Spell"] = {
440428,
},
["Disfrazado correctamente"] = {
440429,
443348,
},
["[DNT]Blue Flower Kill Credit Spell"] = {
440430,
},
["[DNT]Green Flower Kill Credit Spell"] = {
440431,
},
["[DNT]Bronze Flower Kill Credit Spell"] = {
440432,
},
["[DNT]Black Flower Kill Credit Spell"] = {
440433,
},
["Escondite"] = {
440436,
440542,
448524,
448753,
448796,
1303800,
1303814,
1305377,
},
["Force Cast Ceaseless Flame [DNT]"] = {
440441,
},
["Forzar lanzamiento de Piropuñetazo"] = {
440443,
},
["Comealmas de Zovaal"] = {
440444,
},
["Desbloqueo terráneo"] = {
440450,
440463,
},
["Evidence Credit [DNT]"] = {
440455,
},
["Kobold Mini-boss Jump Charge Approach [DNT]"] = {
440457,
},
["[PH] Rescuing"] = {
440461,
},
["Web Beam - Left Hand [DNT]"] = {
440464,
},
["Hide and Seek Ping (DNT)"] = {
440465,
448535,
468333,
468334,
468335,
1303782,
1305355,
},
["Terror de la muerte"] = {
440466,
440469,
},
["Daga helada"] = {
440468,
441295,
441305,
},
["Congelación de la sangre"] = {
440470,
441298,
441433,
},
["Web Beam - Right Hand [DNT]"] = {
440475,
},
["[DNT] Kill Credit - Provide Rations"] = {
440478,
},
["[DNT] Investigate Override Aura"] = {
440480,
},
["Teleport + Kill Credit [DNT]"] = {
440482,
},
["Invocar 1 alfazaque nerubiano"] = {
440485,
},
["[DNT] Investigate Fail Ping"] = {
440500,
456315,
},
["Erupción empaladora"] = {
440503,
440504,
},
["Púa empaladora"] = {
440507,
},
["11.0 Z2 - Nivel máximo - Cap. 3 - M2 - Acceso a tubería 1 Taxi"] = {
440512,
},
["<DNT> Start Conversation>"] = {
440515,
},
["Bolsa de aire"] = {
440516,
},
["[DNT] Air Pocket Visuals"] = {
440517,
},
["<DNT> Play Scene"] = {
440518,
441593,
442155,
444955,
446026,
446855,
446875,
448196,
},
["¡Te encontré!"] = {
440525,
448799,
1303808,
},
["<DNT> Phase Shift"] = {
440530,
1226958,
},
["Escama del despertar"] = {
440532,
440537,
440572,
440573,
},
["Fire Blink Visual [DNT]"] = {
440534,
440540,
},
["11.0 Z2 - Nivel máximo - Cap. 3 - M2 - Acceso a tubería - Versión FPath"] = {
440535,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Ingress - Teleport Version [DNT]"] = {
440539,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Ingress - Teleport Version [DNT]"] = {
440541,
},
["Abeja de fuego"] = {
440544,
440546,
440548,
440565,
440568,
},
["Sujetar suministros"] = {
440550,
},
["Kobold Lt Death Ping [DNT]"] = {
440554,
},
["Invocar cebo kobismal"] = {
440555,
},
["<DNT> Anduin Follow"] = {
440556,
440559,
},
["<DNT> Send Anduin to Turn in Spot"] = {
440570,
},
["Volador nerubiano"] = {
440571,
},
["Desbloqueo de mascota de WOTLK"] = {
440575,
},
["Cuchillada abismal"] = {
440576,
440577,
},
["Desbloqueo de montura de WOTLK"] = {
440578,
},
["Towing Egg Movement Check [DNT]"] = {
440582,
443462,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Presencia acre"] = {
440607,
440608,
445281,
},
["[DNT] Positively Charged"] = {
440611,
},
["Cauldron as Spell Focus (DNT)"] = {
440612,
},
["[DNT]Intel Report Kill Credit Spell"] = {
440614,
},
["Misil de telaraña"] = {
440619,
},
["Faro"] = {
440621,
},
["Luz de la lámpara"] = {
440635,
442048,
},
["Invocación de sangre negra"] = {
440644,
},
["Luciérnagas"] = {
440645,
440646,
442055,
},
["Prueba y error"] = {
440647,
},
["Órdenes dadas"] = {
440649,
},
["Llama impetuosa"] = {
440652,
440653,
},
["Completar misión de rastreo"] = {
440654,
},
["¡Potenciado!"] = {
440655,
1217564,
1217797,
1218233,
1220988,
},
["Visión perfecta"] = {
440661,
},
["Medidas preventivas"] = {
440662,
},
["Plumas divinas"] = {
440670,
},
["Cuidado preventivo"] = {
440671,
},
["Sin perder el tiempo"] = {
440681,
},
["[DNT] Holding Mug"] = {
440682,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["Salva de miel"] = {
440687,
},
["[DNT]Emberthal Turn-in Conversation Aura"] = {
440688,
},
["Noche eterna"] = {
440689,
442275,
442276,
442277,
442278,
442584,
464923,
},
["Bombardeo alquímico"] = {
440691,
440694,
},
["Combinar piedra nula"] = {
440698,
},
["Arcane Spell Visual"] = {
440706,
},
["Arcane Spell Visual 2"] = {
440708,
},
["Balista"] = {
440714,
1244182,
1244213,
1244615,
1254395,
1254396,
},
["Varita de sintonización"] = {
440716,
445550,
},
["Resguardo cerca"] = {
440717,
},
["[DNT] Node Kill Credit"] = {
440718,
1232053,
},
["Brinthe Takeoff [DNT]"] = {
440719,
},
["Alinear nodo"] = {
440723,
440736,
440737,
},
["Vendas recogidas"] = {
440729,
},
["Asegurar estantes"] = {
440732,
},
["Estantes sueltos"] = {
440733,
},
["Aumentar modificador de apariencia"] = {
440735,
},
["Circunstancias previstas"] = {
440738,
},
["[DNT] Cancel Beckon Conversation"] = {
440740,
},
["Visión doble"] = {
440742,
},
["Dominadestinos"] = {
440743,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Decoy Detected - 1. Ping Area Trigger Creator"] = {
440750,
},
["[DNT] Void Zone - Grant Experience - Pirate Loot"] = {
440758,
},
["Teletransporte a alguna parte"] = {
440765,
446148,
},
["Seguridad garantizada"] = {
440766,
},
["Arrastrando a un lugar seguro"] = {
440767,
440770,
},
["Transporte a casa de Alekk"] = {
440787,
},
["Arsenal: armamento tocado por el Vacío"] = {
440797,
},
["[DNT] Wenren Helped Kill Credit"] = {
440799,
},
["Machaque de falla oscura"] = {
440805,
440806,
440807,
458849,
458850,
},
["Invocar llave"] = {
440808,
440811,
},
["Portador de pergaminos"] = {
440814,
},
["No NPC Damage Below 100%"] = {
440816,
},
["Disparo de esquife"] = {
440819,
},
["Hilo de experiencia"] = {
440831,
443196,
443206,
443215,
452592,
452600,
452608,
452616,
},
["Amabilidad de Chi-Ji"] = {
440834,
440839,
},
["Ira despectiva"] = {
440849,
},
["[DNT] Unlearn Timerunning Utility Spells"] = {
440850,
},
["Pergamino intemporal de caos"] = {
440851,
},
["Pergamino intemporal de poder místico"] = {
440852,
},
["Oración de desesperación purgada"] = {
440853,
},
["Oración de duda purgada"] = {
440854,
},
["Oración de miedo purgado"] = {
440855,
},
["Pipe Cap [DNT]"] = {
440863,
},
["Aparición de bloqueo de runas"] = {
440866,
},
["Puerta Principal de Nerub-ar"] = {
440867,
},
["Fauces babeantes"] = {
440869,
},
["Aura de tromba"] = {
440871,
440894,
},
["Put Me in the Water Aura [DNT]"] = {
440872,
440979,
},
["Sagrario de Nerub-ar"] = {
440875,
},
["Lluvia de miel"] = {
440876,
440880,
440881,
440887,
},
["Kill Trigger"] = {
440877,
},
["Cuartel de Nerub-ar"] = {
440878,
},
["Puente de Nerub-ar"] = {
440879,
},
["Viaje a las Madrigueras"] = {
440889,
440890,
440893,
440960,
},
["[DNT] Mount Up Kill Credit"] = {
440901,
},
["[DNT] Advance Objective and Start Client Scene"] = {
440902,
},
["Llévame al agua"] = {
440905,
440980,
},
["[DNT] Fearbreaker Aura"] = {
440907,
443627,
},
["Cámaras de Evolución de Nerub-ar"] = {
440908,
},
["Phase: Murmuring Guards [DNT]"] = {
440909,
},
["Salón Opulento de Nerub-ar"] = {
440910,
},
["Charcos de sangre de Nerub-ar"] = {
440911,
},
["Caos intemporal"] = {
440916,
},
["Fist Weapons [DNT]"] = {
440918,
},
["Toque intemporal"] = {
440920,
},
["Campo de hielo"] = {
440933,
},
["Atracción de Escarcha"] = {
440939,
},
["Violencia purgada"] = {
440940,
},
["Refinar quitina - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440942,
},
["Refinar quitina - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440943,
},
["Indumentaria: Placas del Vengador sagrado"] = {
440944,
},
["Indumentaria: Sedas del culto abisal"] = {
440946,
},
["Indumentaria: Uniforme de ónice ígneo"] = {
440947,
},
["Indumentaria: Vestimentas de renacimiento de Ela'lothen"] = {
440948,
},
["Indumentaria: Llamas de blasfemo Aldrachi"] = {
440949,
},
["Indumentaria: Disfraz de vigía del Shadopan"] = {
440950,
},
["Indumentaria: Joyas de la llamada de la tentación"] = {
440952,
},
["Indumentaria: Trofeos de campeón fanático"] = {
440953,
},
["Indumentaria: Exoesqueleto forjado con almas enredado"] = {
440954,
},
["Indumentaria: Atavío de magister sin'dorei"] = {
440955,
},
["Indumentaria: Escamas del acaparador de oro"] = {
440956,
},
["Indumentaria: Camuflaje de cazador graznaterror"] = {
440957,
},
["Indumentaria: Inminencia de discípulo de Krag'wa"] = {
440958,
},
["Arsenal: armamentos del Vengador sagrado"] = {
440959,
},
["Arsenal: secretos del culto abisal"] = {
440961,
},
["Arsenal: hojas de ónice ígneo"] = {
440962,
},
["Arsenal: bendición de renacimiento"] = {
440963,
},
["Arsenal: gujas de blasfemo Aldrachi"] = {
440964,
},
["Arsenal: arsenal de vigía del Shadopan"] = {
440965,
},
["Arsenal: instrumentos de la llamada de la tentación"] = {
440966,
},
["Arsenal: agresión de campeón fanático"] = {
440967,
},
["Arsenal: armamento forjado con almas enredado"] = {
440968,
},
["Arsenal: encantamiento de magister sin'dorei"] = {
440969,
},
["Arsenal: tesoro del acaparador de oro"] = {
440970,
},
["Arsenal: preferencia de cazador graznaterror"] = {
440971,
},
["Arsenal: herramientas de discípulo de Krag'wa"] = {
440973,
},
["Vela derritiéndose"] = {
440974,
},
["Recógeme"] = {
440976,
},
["Afilar cuchillo"] = {
440977,
1223388,
},
["Destroy Fish On Abandon [DNT]"] = {
440982,
},
["Ofensiva: Flecha de hielo"] = {
440983,
},
["Derribo de la Orden de la Noche"] = {
440984,
440985,
440986,
},
["Cosmetic - EmoteWave Sitting"] = {
440988,
},
["Agarrándose"] = {
440991,
441017,
},
["Tiemblatierra"] = {
440992,
},
["Vitalidad de veterano"] = {
440993,
},
["Pulso envenenado"] = {
440999,
441145,
},
["Vista mejorada"] = {
441000,
},
["¡Mírame!"] = {
441002,
1260813,
},
["Llevando capa"] = {
441006,
},
["Llevando unos guantes"] = {
441007,
},
["Llevando un dispositivo de los titanes"] = {
441009,
},
["Holding Weapons [DNT]"] = {
441013,
},
["Feromonas reconstituyentes"] = {
441015,
},
["Feromonas rabiosas"] = {
441016,
},
["Feromonas rancias"] = {
441019,
441021,
},
["Cadenas de prendelámparas"] = {
441020,
},
["Prendelámparas"] = {
441022,
464575,
},
["Feromonas nerubianas"] = {
441023,
441428,
441430,
441507,
441508,
441690,
441696,
441700,
},
["Dressing [DNT]"] = {
441025,
},
["Dar capa"] = {
441026,
},
["Dar guantes"] = {
441027,
},
["Dar armas"] = {
441028,
},
["Entregar dispositivo de los titanes"] = {
441029,
441854,
},
["Botella despojada"] = {
441031,
},
["Deliver Cinderbrew KC [DNT]"] = {
441034,
},
["[DNT] Create Cinderbrew Sampler"] = {
441036,
},
["Feromonas volátiles"] = {
441037,
441038,
441039,
441040,
},
["Odio purgado"] = {
441046,
},
["Orgullo purgado"] = {
441048,
},
["Ira purgada"] = {
441050,
},
["Guerrera con runas marcadas"] = {
441051,
},
["Chanclos con runas marcadas"] = {
441052,
},
["Mandiletes con runas marcadas"] = {
441053,
},
["Caperuza con runas marcadas"] = {
441054,
},
["Perneras con runas marcadas"] = {
441055,
},
["Manto con runas marcadas"] = {
441056,
},
["Pretina con runas marcadas"] = {
441057,
},
["Bandas con runas marcadas"] = {
441058,
},
["Coraza con glifos grabados"] = {
441059,
},
["Apisonadoras con glifos grabados"] = {
441060,
},
["Guanteletes con glifos grabados"] = {
441061,
},
["Disfraz con glifos grabados"] = {
441062,
},
["Quijotes con glifos grabados"] = {
441063,
},
["Cubrehombros con glifos grabados"] = {
441064,
},
["Ataduras con glifos grabados"] = {
441065,
},
["Avambrazos con glifos grabados"] = {
441066,
},
["[DNT] Cancel Stealth"] = {
441071,
},
["Imán de recuerdos"] = {
441075,
441078,
441095,
},
["Tambores intemporales"] = {
441076,
},
["Vial de asaltante temporal"] = {
441079,
},
["Recuperación de gema"] = {
441085,
441086,
453472,
453473,
},
["Ráfaga magnética"] = {
441098,
441101,
441104,
441105,
},
["[DNT]Send Event - Ping Kalecgos and Cindrethresh to Walk"] = {
441102,
},
["Lances Visual"] = {
441107,
},
["Jarabe de poder de asaltante temporal"] = {
441108,
},
["Jarabe de salud de asaltante temporal"] = {
441109,
},
["Estratagemas antiguas"] = {
441111,
},
["Golosina de draco"] = {
441117,
1225965,
},
["Abejazuca"] = {
441119,
441123,
441344,
},
["Invocar arañas en la cara"] = {
441121,
},
["[DNT] Combat Section 1!"] = {
441122,
447530,
},
["Escudo de luz"] = {
441127,
441132,
},
["Gorjeo de la prole saciada"] = {
441131,
460613,
},
["Huevo pequeño"] = {
441138,
444332,
452661,
453962,
457547,
},
["Weapon Visual [DNT]"] = {
441139,
},
["Ronchas"] = {
441141,
},
["Huevo mediano"] = {
441142,
442723,
446400,
452664,
453968,
458956,
},
["Fundamentos de surcacielos"] = {
441143,
},
["¿Abejas?"] = {
441148,
},
["Vale de Nostwin"] = {
441154,
1225967,
},
["Normal de respuesta de Zi-Zi ZZ-01-47"] = {
441156,
},
["Brusco de respuesta de Zi-Zi ZZ-01-47"] = {
441158,
},
["Zi-Zi ZZ-01-47 - Bipbop de respuesta"] = {
441159,
},
["Sabiduría de las eras"] = {
441167,
},
["Pergamino de invocación"] = {
441169,
},
["Huevo grande"] = {
441174,
442691,
452665,
453969,
},
["Cebo skardyn"] = {
441178,
441218,
441220,
},
["Furia de rectitud"] = {
441197,
441198,
441199,
},
["Líder alado"] = {
441206,
},
["Mártir sagrado"] = {
441207,
441208,
441209,
441210,
},
["Batalla prolongada"] = {
441212,
},
["Derramar bebida"] = {
441214,
},
["Aura palpitante"] = {
441217,
},
["Study the Altar [DNT]"] = {
441223,
441349,
441350,
},
["Amiga tejedora"] = {
441227,
465376,
465720,
465721,
},
["Cosmetic - EmoteTalk Upper"] = {
441232,
441234,
},
["Clave: golpe crítico"] = {
441236,
},
["Clave: celeridad"] = {
441237,
},
["Clave: maestría"] = {
441238,
},
["Clave: versatilidad"] = {
441239,
},
["¿Muestras gratuitas?"] = {
441242,
},
["Asedio implacable"] = {
441246,
441248,
},
["Reset Combat [DNT]"] = {
441249,
},
["Espejos"] = {
441250,
},
["Kit de reparación"] = {
441251,
446113,
},
["Volador ágil"] = {
441253,
},
["Miel rejuvenecedora"] = {
441254,
441311,
441627,
441646,
},
["Kill Ping [DNT]"] = {
441258,
},
["Arpón de telaraña"] = {
441261,
},
["Boss Ping [DNT]"] = {
441262,
},
["Distracciones astutas"] = {
441263,
},
["Desenfreno gigante"] = {
441264,
},
["Criatura de las cavernas"] = {
441267,
},
["Sudario estático"] = {
441269,
},
["Zap [DNT]"] = {
441271,
463861,
},
["Golpes sorprendentes"] = {
441273,
},
["Golpes desorientadores"] = {
441274,
},
["Kóbold oculto"] = {
441278,
},
["Kóbold invocado"] = {
441279,
},
["Skardyn invocado"] = {
441280,
},
["Catalyzing Froth"] = {
441291,
441293,
},
["[DNT] Burning Flames"] = {
441292,
441393,
},
["Inscribir piqueta"] = {
441296,
},
["Correo urgente"] = {
441301,
1285160,
},
["11.0 Z2 - Nivel máximo - Cap. 3 - M02 - Período de gracia de detección"] = {
441309,
},
["Herida lacerada"] = {
441314,
},
["Frenesí de saltos"] = {
441316,
441319,
441341,
441343,
},
["Extraction [DNT]"] = {
441317,
},
["Forma impecable"] = {
441321,
441326,
},
["[DNT] Investigation Success"] = {
441322,
},
["[DNT] Vehicle Test Spell"] = {
441323,
},
["Grifo dorado recordado"] = {
441324,
},
["Jinete del viento recordado"] = {
441325,
},
["Vehículo de silla de posada"] = {
441328,
},
["Huevo delicioso"] = {
441330,
},
["Spawn Sound [DNT]"] = {
441331,
},
["[DNT] Attack2HL>CombatWound"] = {
441332,
},
["Esporas corruptoras"] = {
441333,
442694,
},
["Despertar explosivo"] = {
441334,
},
["[DNT] Zarein Zaps Victims"] = {
441338,
},
["Mil cortes"] = {
441346,
},
["Cólera zumbante"] = {
441351,
441353,
},
["[DNT] Time Bubble"] = {
441356,
1241140,
},
["Escuchar su canción"] = {
441358,
},
["[DNT] Mechanohog Water Check"] = {
441361,
},
["Waterworks - Left Waterwheel Credit [DNT]"] = {
441363,
},
["Waterworks - Right Waterwheel Credit [DNT]"] = {
441364,
},
["Waterworks - Wax Right Destruction Credit [DNT]"] = {
441365,
},
["Propaganda de la Orden de la Noche"] = {
441366,
},
["Vendaval ágil"] = {
441367,
459497,
},
["Aturdido por esporas"] = {
441374,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Post RTC (RPS)"] = {
441386,
441411,
},
["Temor a la oscuridad"] = {
441390,
441633,
},
["Veneno de abeja"] = {
441394,
441397,
},
["Frío concentrado"] = {
441396,
441400,
441402,
},
["Sin escrúpulos"] = {
441398,
},
["Qué astuto"] = {
441403,
},
["Enloquecido por las Sombras"] = {
441405,
},
["[DNT] Countdown Aura"] = {
441407,
},
["No levantes sospechas"] = {
441415,
},
["Brote mortal"] = {
441422,
},
["Phase Transition P2 -> P1"] = {
441427,
},
["Nubosidad"] = {
441429,
441587,
},
["Aplicando feromonas"] = {
441431,
445014,
},
["Lote fallido"] = {
441434,
441496,
441501,
441505,
},
["Lanza de luz"] = {
441435,
442124,
448053,
448054,
},
["Modo Aracnofobia"] = {
441437,
},
["Taberna clandestina de los Mecaoradores"] = {
441438,
},
["Spawn Machine Speaker [DNT]"] = {
441440,
},
["Botín de la Luz"] = {
441442,
},
["Mejillón sabroso"] = {
441443,
},
["Saco de especias"] = {
441444,
},
["Phase Transition P1 -> P2"] = {
441445,
1230231,
},
["Empuñadura de arma bendita"] = {
441460,
443743,
447005,
},
["Banda de armadura temblorosa"] = {
441461,
443902,
},
["[DNT] Infinites Disguise"] = {
441463,
441468,
},
["[DNT] Cosmetic Black Shadow Edge Glow"] = {
441473,
},
["Important Location [DNT]"] = {
441474,
},
["Ferogénesis"] = {
441476,
},
["Start Conversation if conditions are true[DNT]"] = {
441484,
453330,
453449,
461813,
466942,
1225920,
},
["Winter Veil Suit [DNT]"] = {
441486,
},
["Aspirador"] = {
441488,
},
["¡La historia ha terminado!"] = {
441494,
446746,
},
["Aspirado"] = {
441495,
441500,
441516,
441603,
},
["Terapia de esporas"] = {
441503,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Cubertería"] = {
441521,
},
["Invocar cubertería"] = {
441523,
441524,
441528,
},
["Web Beam - Between Bombs [DNT]"] = {
441525,
},
["[DNT] Spellvis for Clogged Delve Drain"] = {
441526,
},
["Voluntad de Xalan"] = {
441531,
},
["[DNT] Move to Shooting Vehicle"] = {
441533,
1216658,
},
["Noblegarden Suit [DNT]"] = {
441535,
},
["[DNT]Summon Husband"] = {
441536,
},
["[DNT]Husband Maintain Summons"] = {
441537,
},
["Indumentaria: Lealtad de los Lanza Negra"] = {
441539,
},
["Visión del archimago"] = {
441541,
},
["Desatascar drenaje"] = {
441542,
441550,
},
["Eliminar cadenas"] = {
441544,
},
["Tirón de telaraña"] = {
441546,
441547,
441548,
450900,
450901,
},
["Tiro de drenaje completado"] = {
441549,
},
["Drain Area Trigger [DNT]"] = {
441552,
},
["Trauma de reacción"] = {
441554,
441692,
461638,
464628,
},
["Invocar jefe de algas"] = {
441555,
},
["Vapor de reacción"] = {
441556,
441703,
451275,
451315,
},
["Controlador de Remy"] = {
441563,
},
["Sobrecarga cifrada"] = {
441573,
},
["Golpe sureki"] = {
441579,
441611,
441621,
},
["Aspiración potenciada"] = {
441580,
},
["Old God Aura stack = 0"] = {
441588,
},
["<DNT> KC"] = {
441592,
457131,
457499,
460844,
},
["Cúpula de relámpagos"] = {
441608,
},
["Eliminar aura de dios antiguo"] = {
441610,
},
["Descarga maléfica"] = {
441612,
450394,
450395,
450522,
465175,
},
["Vórtice de telaraña"] = {
441624,
441626,
441634,
441644,
441788,
457327,
},
["Motherlode Accept - Ping ZZ"] = {
441629,
},
["Holograma de Dagran - Aceptar misión de la veta"] = {
441632,
},
["[DNT]Ping Wife to Eat Husband"] = {
441637,
},
["Zarparrío recordado"] = {
441643,
449777,
},
["Ansia de sangre antinatural"] = {
441645,
},
["[DNT]Kill and Eat Husband"] = {
441648,
},
["KC: Shinies Collected [DNT]"] = {
441649,
},
["[DNT] Summon Monster"] = {
441650,
441712,
441755,
441998,
441999,
447531,
448083,
},
["Inicio de historia"] = {
441651,
442246,
442546,
442978,
443072,
462299,
462302,
462323,
462324,
462325,
},
["Shadowvein Mine Final Lever Activation Credit [DNT]"] = {
441655,
},
["Temblor de pantalla propia retardado"] = {
441658,
},
["¿Magni?"] = {
441660,
},
["Granada de feromonas"] = {
441663,
},
["Vela enmarañada"] = {
441664,
},
["Baeny Barril"] = {
441665,
},
["Fuente de fuerza"] = {
441675,
},
["Plataforma de salto de elekk"] = {
441677,
},
["Maestría de la forma salvaje"] = {
441678,
441685,
441686,
441688,
},
["El dios antiguo te odia"] = {
441687,
},
["Cambio de forma potenciado"] = {
441689,
},
["Oleada de poder salvaje"] = {
441691,
441704,
442562,
},
["Vacío opresivo"] = {
441693,
441699,
441706,
442192,
1226952,
},
["Motherlode Complete - Ping ZZ"] = {
441694,
},
["Potencial osuno"] = {
441695,
441698,
},
["Holograma de Dagran - Misión de la veta completada"] = {
441697,
},
["Potencial felino"] = {
441701,
441702,
},
["Poderío del Vuelo Negro"] = {
441705,
},
["Imágenes extrañas"] = {
441707,
441710,
},
["Cancelar a Magni"] = {
441708,
},
["Interrumpir control"] = {
441709,
},
["Miembro de expedición invocado"] = {
441713,
},
["Paso del vencedor"] = {
441714,
},
["Caída enredada"] = {
441715,
},
["Anim Replacement"] = {
441716,
},
["[DNT] Q6 Client Scene"] = {
441718,
},
["Emboscada con artimaña"] = {
441720,
},
["[DNT] Shraubendre Supercharge"] = {
441723,
},
["Correa de telaraña"] = {
441724,
},
["[DNT] Robot Attack Complete"] = {
441729,
},
["Proyectil ensombrecido"] = {
441730,
},
["[DNT] 11.0 Z1 - Max Level - 15 - Teleport to Start"] = {
441734,
},
["Dinamita de mina sencilla"] = {
441736,
441737,
441738,
441750,
441901,
441902,
441903,
},
["[DNT] Damage Titan Construct"] = {
441743,
470509,
},
["Trampa para ranas de Piedraserena"] = {
441756,
441761,
},
["[DNT] Pass Damage"] = {
441758,
470510,
},
["11.0 Z2 - Nivel máximo - Cap. 3 M11 - Interactuar con gólem en desuso"] = {
441768,
},
["Haz de mantenimiento"] = {
441770,
441864,
442748,
},
["Activación de trampa"] = {
441771,
},
["Tromba entrópica"] = {
441775,
460599,
460600,
},
["[DNT] \"Go Loud\" Explosion Timeline Scene"] = {
441778,
},
["Encerrado en piedra"] = {
441779,
},
["Hebras de la realidad"] = {
441780,
441782,
445510,
},
["Hoja in crescendo"] = {
441786,
},
["Erupción enterrada"] = {
441791,
460360,
},
["Pterrordáctilo ámbar"] = {
441794,
},
["Velo de feromonas"] = {
441795,
442178,
442185,
},
["11.0 Z2 - Nivel máximo - Cap. 3 M11 - O1 - Oleada final preparada"] = {
441797,
},
["Desprendimiento"] = {
441798,
441799,
},
["Explosivos de las Sombras"] = {
441803,
},
["Reliquia de las Sombras"] = {
441805,
},
["Casco resistente"] = {
441807,
},
["Herida espantosa"] = {
441809,
441812,
451177,
},
["Accidente relacionado con una piqueta"] = {
441813,
},
["Agresividad despiadada"] = {
441814,
441817,
},
["Lanza lumínica"] = {
441815,
441816,
441818,
},
["Recinto de las Sombras"] = {
441820,
},
["Play Conversation [DNT]"] = {
441826,
},
["11.0 Z2 - Nivel máximo - Cap. 3 M11 - O2 - Oleada final preparada"] = {
441828,
},
["Desgarrar heridas"] = {
441829,
},
["Send Event, conditioned [DNT]"] = {
441830,
459823,
459824,
464822,
1223920,
1238312,
1238314,
1251103,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 Ping to ZZ Interact"] = {
441831,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 Ping to ZZ Interact"] = {
441832,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 Ping to ZZ Interact"] = {
441833,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 Ping to ZZ Interact"] = {
441834,
},
["Garras frenéticas"] = {
441835,
},
["11.0 Z2 - Nivel máximo - Cap. 3 M11 - O3 - Oleada final preparada"] = {
441836,
},
["11.0 Z2 - Nivel máximo - Cap. 3 M11 - O4 - Oleada final preparada"] = {
441837,
},
["Tumbona playera colorida"] = {
441839,
},
["Fuerza bestial"] = {
441841,
},
["Aguante de la manada"] = {
441844,
},
["Directo al corazón"] = {
441845,
458724,
},
["Abajo con los poderosos"] = {
441846,
},
["[DNT] Finich combat section 1"] = {
441858,
},
["Grilletes reales"] = {
441859,
441860,
441865,
441867,
441870,
441877,
441881,
441882,
},
["Marcar a ZZ para la batería"] = {
441863,
},
["[DNT] Finish combat either section"] = {
441866,
442121,
442148,
447525,
},
["Ojo del despertar"] = {
441871,
},
["Crisálida real"] = {
441872,
},
["Marioneta"] = {
441879,
},
["Carrying Y'tekhi[DNT]"] = {
441886,
},
["Fire - cosmetic [DNT]"] = {
441888,
},
["Marcar batería para que explote"] = {
441889,
},
["Explosión de batería"] = {
441890,
},
["Mina de telaraña nerubiana colgante larga"] = {
441892,
},
["Decaimiento"] = {
441894,
},
["[DNT] Whiskerlash Skull Hat"] = {
441898,
},
["Bomba de Tragoceniza"] = {
441906,
441925,
442053,
},
["Aplastado por piedras"] = {
441926,
},
["Comida gratis"] = {
441950,
},
["Disfraz invisible"] = {
441952,
},
["Atrapar mariposas"] = {
441953,
},
["Mariposas traviesas"] = {
441954,
},
["<DNT> Play Conversation"] = {
441956,
442189,
451182,
451184,
451186,
451192,
1226078,
1226750,
1238146,
1272117,
1272386,
1272963,
1276297,
1276955,
},
["Seda enredadora"] = {
441957,
441958,
460182,
460184,
460187,
460203,
464593,
468690,
468693,
},
["Tarro de chispabichos"] = {
441962,
442094,
442099,
442101,
442106,
},
["Facultad de Pacto"] = {
441963,
},
["Técnicas antiguas"] = {
441965,
},
["Salvajismo ancestral"] = {
441967,
},
["Presteza ancestral"] = {
441968,
443454,
448861,
448866,
},
["Poder ancestral"] = {
441969,
},
["Ofensiva: Rompesuelos"] = {
441970,
},
["Ofensiva: Remolino de fuego"] = {
441971,
},
["Ofensiva: Escudo Sagrado"] = {
441972,
},
["Ofensiva: Esfera de maná"] = {
441973,
},
["Ofensiva: Hacha abrasadora"] = {
441974,
},
["Ofensiva: Vientos cortantes"] = {
441975,
},
["Ofensiva: Bomba estrella"] = {
441976,
},
["Hambre ancestral"] = {
441977,
1233463,
1233464,
1233466,
},
["Ofensiva: Pezñetazo tóxico"] = {
441978,
},
["Utilidad: Abrojos explosivos"] = {
441979,
},
["Utilidad: Fundido a sombra"] = {
441980,
},
["Maniobras ancestrales"] = {
441981,
},
["Utilidad: Forma de sílfide"] = {
441982,
},
["Utilidad: Cadenas de cazador"] = {
441983,
},
["Utilidad: Salto sísmico"] = {
441984,
},
["Utilidad: Repeler"] = {
441985,
},
["Utilidad: Ventisquero"] = {
441986,
},
["Indumentaria: Máscara de Lukou"] = {
441987,
},
["Indumentaria: Máscara de Kevo ya Siti"] = {
441988,
},
["[DNT] Drain Cosmetic Phase"] = {
441989,
},
["Una luz en las tinieblas"] = {
441991,
},
["Acceso al laboratorio"] = {
441992,
},
["Maintain Pheromone Aura [DNT]"] = {
441993,
},
["Utilidad: Trampas de acero"] = {
441995,
},
["Utilidad: Tormenta de viento"] = {
441996,
},
["[DNT] Combat Section 2!"] = {
442000,
},
["[DNT] Finish combat section 2"] = {
442035,
},
["Detectar ilusión"] = {
442036,
},
["Crisálida tejida"] = {
442039,
442040,
442303,
442305,
442323,
},
["Mejunje inestable: somnolencia"] = {
442044,
},
["Machacar ilusiones"] = {
442046,
444095,
},
["[DNT] Splash Visual"] = {
442051,
},
["Tajoférreo hendidor"] = {
442052,
},
["Objeto: Tiempo embotellado"] = {
442057,
},
["Objeto: Barril giratorio"] = {
442070,
},
["Objeto: Gallinero letal"] = {
442071,
},
["Objeto: Lanzador de gravedad gnómico"] = {
442072,
},
["Objeto: Cohetes de pegamento goblin"] = {
442073,
},
["Objeto: Cañoneo de Patabarril"] = {
442074,
},
["Objeto: Meca-jarly"] = {
442075,
},
["Objeto: Tentempiés de loro"] = {
442076,
},
["Comanda lista"] = {
442079,
},
["Objeto: Cofre manipulado"] = {
442080,
},
["Objeto: Bomba de humo"] = {
442081,
},
["Objeto: Navío antitormentas"] = {
442082,
},
["Objeto: Muñeco de nieve extraño"] = {
442083,
},
["Objeto: La emboscada"] = {
442085,
},
["Generar trozos de mena"] = {
442086,
442087,
442088,
442089,
442090,
442091,
},
["Fragmento despojado"] = {
442093,
},
["Desatar esencia vital"] = {
442105,
},
["[DNT] Summon Parrot"] = {
442109,
},
["Web Beam - Left Leg [DNT]"] = {
442110,
},
["Web Beam - Right Leg [DNT]"] = {
442112,
},
["[DNT] Summon Parrot - Only Summoner"] = {
442113,
},
["Muerte de las Sombras"] = {
442114,
442115,
},
["Espumosa"] = {
442117,
442122,
},
["Cavar demasiado arriba"] = {
442118,
442165,
},
["[DNT] Awakening The Machine End/Teleport/Failstate"] = {
442120,
},
["A la orden"] = {
442123,
},
["First Ascended Name Override [DNT]"] = {
442127,
},
["Mejunje inestable: marchitamiento"] = {
442128,
},
["Mejunje inestable: ejecución"] = {
442129,
},
["Mejunje inestable: rejuvenecimiento"] = {
442130,
},
["Mejunje inestable: sufrimiento"] = {
442131,
},
["Mejunje inestable: indomable"] = {
442132,
},
["Mejunje inestable: voraz"] = {
442133,
442202,
},
["Fragmento resplandeciente"] = {
442136,
},
["<DNT> Placeholder Text"] = {
442137,
472799,
473884,
1220652,
1223369,
1227871,
1235680,
1262285,
},
["Salva de relámpagos"] = {
442142,
442922,
442943,
450925,
451129,
458958,
458959,
},
["[JR]Bola de Vacío"] = {
442143,
442151,
},
["Infección micótica"] = {
442146,
},
["<DNT> Send Event"] = {
442152,
},
["<DNT> Placeholder text"] = {
442160,
},
["Luz suave"] = {
442167,
},
["Oscurecimiento sombrío"] = {
442169,
},
["Honrar a terráneo inerte"] = {
442170,
},
["Extracción elemental"] = {
442171,
},
["Ceguera de la luz"] = {
442172,
442173,
},
["Extracción de arena"] = {
442174,
442181,
},
["Extracción de algas"] = {
442175,
},
["Extracción de agua"] = {
442176,
},
["Exorcizar"] = {
442179,
},
["Extracción marina"] = {
442182,
},
["Extracción acuática"] = {
442183,
},
["Cielos amenazados"] = {
442187,
},
["[DNT]Cancel Husband Nerubian Summon"] = {
442195,
},
["¡Vía libre!"] = {
442196,
},
["Ayudando a Klaskin"] = {
442198,
},
["Channel: Dark Water Magic to Target and cosmetic stun"] = {
442199,
},
["Summon Webslinger [DNT]"] = {
442200,
461340,
},
["Jeringa de contaminador"] = {
442205,
},
["Telaraña reactiva"] = {
442208,
442228,
442229,
442230,
442231,
442232,
442234,
},
["¡Empujad!"] = {
442209,
},
["Ataduras sedosas"] = {
442210,
},
["[DNT] Player Mounts Shraubendre - 12"] = {
442220,
},
["Reprimenda desesperante"] = {
442237,
},
["Estandarte dracónico de los Aspectos"] = {
442240,
},
["Encendiendo incienso"] = {
442244,
1300835,
},
["Small Distraction - Credit"] = {
442245,
},
["Llamar a mago arácnido"] = {
442249,
},
["[DNT] Cosmetic Spawn State Emerge Freeze"] = {
442252,
},
["[DNT]Hailing Klaskin"] = {
442256,
},
["[DNT] Clothing Shifter"] = {
442258,
},
["[DNT]Cancel Hail Klaskin Root Aura"] = {
442260,
},
["Engendrar parásitos"] = {
442261,
},
["Energía a 100 p."] = {
442262,
1311506,
},
["Mutación: Acelerado"] = {
442263,
458207,
},
["Despawn Me (DNT)"] = {
442265,
},
["Erupción de champiminas"] = {
442266,
442273,
442279,
},
["Ansia de sangre del contaminador"] = {
442267,
},
["Sangre contaminada"] = {
442268,
},
["Golpe contaminante"] = {
442280,
},
["[DNT]Player Aura for Combat Tracking"] = {
442281,
},
["[DNT]Husband Aura for Combat Tracking"] = {
442282,
},
["[DNT]Cancel Combat Tracking Aura on Husband"] = {
442283,
},
["Revestimiento corrupto"] = {
442285,
},
["[DNT]Coast is Clear Kill Credit"] = {
442286,
},
["Aluvión ascendido"] = {
442287,
},
["Prueba de enfundar arma"] = {
442288,
},
["Final sangriento"] = {
442289,
},
["Arte de la guja"] = {
442290,
444661,
444810,
},
["Guja de atracador"] = {
442294,
444686,
444764,
1283344,
},
["[DNT]Returned Husband Kill Credit Spell"] = {
442298,
},
["[DNT] Cosmetic Spell"] = {
442302,
},
["Atrapado en una telaraña"] = {
442304,
442309,
453317,
453318,
453349,
453818,
459041,
},
["Explorar ubicación"] = {
442307,
442311,
442313,
},
["Explorar Bazar Umbrío"] = {
442308,
442310,
},
["Explorar la Garganta Espasmódica"] = {
442312,
},
["[DNT] Haimaz Flower Hat"] = {
442314,
},
["Ríos conjurados"] = {
442315,
455493,
1282440,
},
["Triaje"] = {
442316,
},
["[DNT] 11.0 Z1 - Max Level - Stormriders Assessed"] = {
442317,
},
["Una simple historia"] = {
442318,
442322,
},
["[DNT] Healer Threat Reduction"] = {
442320,
},
["[DNT] Trigger Shraubendre"] = {
442325,
},
["Ensamblaje recordado"] = {
442327,
},
["Refinar bismuto |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442328,
},
["Refinar bismuto |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442329,
},
["Refinar aqirita |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442330,
},
["Refinar aqirita |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442331,
},
["Refinar mena de colmilloférreo |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442332,
},
["Refinar mena de colmilloférreo |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442333,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Egress - Teleport Version [DNT]"] = {
442335,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Egress - Teleport Version [DNT]"] = {
442336,
},
["Engendro recordado"] = {
442337,
},
["[DNT] Launch Quest"] = {
442338,
442351,
442354,
443365,
443367,
443368,
469570,
469571,
470001,
470002,
470003,
1228253,
1228255,
1228256,
1228257,
1228258,
1228259,
1228385,
1228387,
1228388,
1228389,
1228390,
1228391,
1228392,
1228393,
1228394,
1228395,
1228396,
1228397,
1228398,
1228399,
1228400,
1228401,
1228402,
1228403,
1228404,
1228405,
1228406,
1228407,
1228408,
1228409,
1228410,
1228411,
1228412,
1228413,
1228414,
1228415,
1228416,
1228417,
1228418,
1228419,
1228420,
1228421,
1228422,
1228423,
1228424,
1228425,
1228426,
1228427,
1228428,
1229085,
1229086,
1229087,
1229088,
1229089,
1229090,
1229091,
1229092,
1229093,
1229094,
1229095,
1229096,
1229097,
1229098,
1229099,
1229100,
1229101,
1229102,
1229103,
1229104,
1229105,
1229106,
1229107,
1229108,
1229109,
1229110,
1229111,
1229112,
1229113,
1229250,
1229251,
1229252,
1229253,
1229254,
1229257,
1229273,
1229277,
1229349,
1229351,
1229356,
1229357,
1229358,
1229359,
1229360,
1229361,
1235856,
1242651,
1242652,
1242653,
1242655,
1242656,
1242657,
1242658,
1242659,
1242660,
1242661,
1242663,
1252969,
1252970,
1252971,
1252972,
1301556,
1301557,
1301558,
1310048,
1310049,
1310050,
1310057,
1310063,
1310066,
1310067,
1310068,
1310069,
1318528,
1318530,
1318531,
1318533,
1318534,
1326877,
},
["Lanzar Islas Dragón"] = {
442340,
},
["[DNT]Ping Guardian Klaskin to Despawn"] = {
442341,
},
["Lanzar Caverna Zaralek y falla temporal"] = {
442342,
},
["Lanzar Sueño Esmeralda"] = {
442343,
},
["[DNT]Ping Snack Klaskin to Teleport"] = {
442344,
},
["La venganza de la tormenta"] = {
442345,
442355,
442456,
460190,
460194,
},
["[DNT] Hearing Whispers"] = {
442346,
},
["Disparar el cañón"] = {
442347,
},
["Dummy Interact with Point Anim"] = {
442349,
},
["[DNT]Cancel Maintain Aura Klaskin"] = {
442350,
},
["Gossip NPC Appearance - Noblegarden"] = {
442352,
},
["Gossip NPC Appearance - Love is in the Air [DNT]"] = {
442353,
},
["[DNT]Ping Husband and Wife to Clone for RP"] = {
442356,
},
["[DNT] Talk and Fly Delay"] = {
442357,
},
["Mecatraje de la Petrocámara"] = {
442358,
},
["[DNT]Aura for Player to see Snack Husband"] = {
442359,
},
["[DNT]Cancel Snack Husband Aura"] = {
442360,
},
["Salida cercana aleatoria"] = {
442361,
},
["[DNT] Despawn Personal Clones"] = {
442365,
471708,
1265503,
1265946,
1278015,
},
["Invocar a Elmo Corasemilla"] = {
442368,
442370,
},
["Baluarte de relámpagos"] = {
442371,
442379,
442380,
442402,
442403,
442404,
442405,
442406,
442407,
442409,
442410,
442411,
443239,
},
["Water - Cosmetic - 0d rotation"] = {
442374,
},
["Water - Cosmetic - 0d rotation - Red 1"] = {
442375,
},
["Water - Cosmetic - 0d rotation - Yellow 2"] = {
442376,
},
["Water - Cosmetic - 0d rotation - Blue 3"] = {
442377,
},
["<DNT> Choice"] = {
442383,
1261392,
1296066,
1301559,
1310051,
1310070,
},
["[DNT]Feign Death"] = {
442386,
},
["Lanzamiento de Brillo de estrella"] = {
442388,
},
["Brillo de estrella"] = {
442389,
},
["<DNT> Delay Test"] = {
442394,
},
["Burrow Effect [DNT]"] = {
442398,
},
["Escrito dracónico del despertar"] = {
442401,
},
["Don de la Presagista"] = {
442408,
},
["Utilidad: Baluarte de relámpagos"] = {
442413,
},
["Abraza las sombras"] = {
442417,
},
["Lanza de tejido de hierro"] = {
442418,
},
["Can oscuro"] = {
442419,
},
["[DNT] Player Tracker - Teammate In Storm"] = {
442420,
},
["Mecha de fuego salvaje"] = {
442429,
442801,
},
["Ingerir sangre negra"] = {
442430,
442432,
442437,
446848,
449128,
450545,
453953,
466895,
},
["Galleta del Festival de Invierno"] = {
442433,
},
["Arconte de tormenta"] = {
442434,
442445,
442485,
442486,
442494,
442550,
442551,
442552,
442575,
442594,
442597,
442598,
442599,
442600,
442601,
442816,
442819,
442820,
442821,
442822,
442823,
442824,
442825,
442826,
442827,
442828,
442829,
442830,
442831,
442832,
442833,
442834,
442835,
442836,
442837,
442838,
442839,
442840,
442841,
442842,
442843,
442844,
442845,
442846,
442855,
442856,
442857,
442858,
442859,
442860,
442861,
442862,
442864,
442865,
442866,
442867,
442868,
442869,
},
["Aluvión de gujas"] = {
442435,
},
["Caja de cosas pateables"] = {
442444,
},
["Compañero de las profundidades"] = {
442446,
},
["KC: Helped Small [DNT]"] = {
442447,
},
["Jaula de tejido nefasto"] = {
442453,
442455,
442457,
442493,
450754,
},
["Cuerno de piedra de la Mano de Plata"] = {
442454,
},
["[DNT] Lightning Absorb"] = {
442458,
},
["Poder de la sangre negra"] = {
442464,
},
["[DNT] Die Already"] = {
442467,
},
["[DNT] Summon Reward"] = {
442468,
457952,
457954,
458231,
458232,
458234,
458236,
458237,
458239,
458240,
458241,
458242,
},
["Hacer cola para La Caída de Theramore"] = {
442469,
442471,
},
["KC: Helped Large [DNT]"] = {
442481,
},
["Hilos de resguardo"] = {
442489,
},
["Hoja incisiva"] = {
442492,
},
["[DNT]Trash RP Fear"] = {
442496,
},
["Compromiso profundo"] = {
442497,
},
["Cruel [DNT]"] = {
442499,
442500,
},
["Descarga férrea tejida"] = {
442501,
442510,
},
["Hambre de hoja de guerra"] = {
442502,
442503,
442507,
463765,
},
["Limpiar terráneo musgoso"] = {
442513,
},
["Aspereza"] = {
442517,
453038,
},
["[DNT]Control Hulk"] = {
442520,
},
["Hora feliz"] = {
442525,
442542,
442545,
},
["Iluminación brillante"] = {
442529,
},
["Llama ardiente"] = {
442533,
442534,
},
["Explosión de tejido nefasto"] = {
442536,
},
["[DNT] Summon Sweets-smelling mole"] = {
442537,
},
["Cosmetic Piece"] = {
442538,
442554,
442555,
442556,
442557,
1248618,
1248634,
1248635,
1248654,
1248656,
1248778,
},
["[DNT] Batzvara - Terrace Randoms - START PING"] = {
442541,
},
["[DNT] Push Actionset"] = {
442547,
},
["Corromper sombras"] = {
442553,
},
["Centelleo titilante"] = {
442564,
},
["Quitina penumbrosa"] = {
442566,
},
["Cuero cargado de tormenta"] = {
442567,
},
["Convo Launcher - Midpoint [DNT]"] = {
442568,
},
["Caparazón del sol ausente"] = {
442569,
},
["Maintain Summon - Batzvara [DNT]"] = {
442570,
442571,
},
["Pellejo atronador"] = {
442572,
},
["[DNT] Time Boss Non Interactable"] = {
442576,
},
["Fingir muerte (sentado + blandir arma)"] = {
442588,
},
["Cera de abeja"] = {
442589,
},
["Storm Energy [DNT]"] = {
442590,
442591,
},
["Deshacer tejido nefasto"] = {
442596,
},
["Sello reinante"] = {
442602,
},
["Teleport and sound Only [DNT]"] = {
442610,
},
["Despertar los sentidos"] = {
442614,
},
["Feromonas reveladoras"] = {
442618,
},
["Marca de atracador"] = {
442624,
442679,
},
["Filo habilidoso"] = {
442626,
1226060,
},
["Filo maestro"] = {
442630,
1226061,
},
["Hemorragia escupidora"] = {
442631,
442635,
442656,
442987,
445936,
454848,
464223,
},
["Corte habilidoso"] = {
442637,
},
["Corte experto"] = {
442639,
},
["Corte maestro"] = {
442640,
},
["Sorpresa enjambradora"] = {
442641,
442995,
},
["¿Qué es eso?"] = {
442642,
442653,
},
["Cebo de pez arcoíris especular"] = {
442644,
451523,
},
["Cebo de lubina de río tranquila"] = {
442645,
451525,
},
["Cebo de lucio de Dorn"] = {
442646,
451526,
},
["Cebo de pez martillo de Arathor"] = {
442647,
451527,
},
["Cebo de buscapescadores rugiente"] = {
442648,
451528,
},
["Infusión: cristal"] = {
442649,
},
["Infusión: esporas"] = {
442650,
},
["Infusión: temblorosa"] = {
442651,
},
["Cebo de criatura esquiva"] = {
442652,
442680,
},
["Rastro de cebo de bestias"] = {
442654,
442807,
},
["Cebo de bestia supremo"] = {
442655,
460482,
},
["Delve Key Pickup Credit"] = {
442658,
},
["Telaraña restauradora"] = {
442661,
442662,
},
["Hacer cola para ¡Abajo la Muralla!"] = {
442667,
442668,
},
["Hacer cola para Muelle Aguaturbia"] = {
442669,
},
["Hacer cola para Asalto a Shaol'mara"] = {
442670,
},
["Hacer cola para Asalto a Zeb'tula"] = {
442671,
},
["Hacer cola para ¡Hacia los Cielos!"] = {
442672,
442673,
},
["Hacer cola para La Caída de Shan Bu"] = {
442674,
442675,
},
["Hacer cola para Los Tesoros del Rey del Trueno"] = {
442676,
},
["Mole Target [DNT]"] = {
442677,
},
["Marker Guide [DNT]"] = {
442681,
},
["Infusión cristalina"] = {
442682,
},
["Tácticas Aldrachi"] = {
442683,
},
["Infusión temblorosa"] = {
442684,
},
["Imbuida de esporas"] = {
442685,
},
["Emoción del combate"] = {
442686,
442688,
442695,
1227062,
},
["Guía de Xuen"] = {
442687,
},
["Alleria Timeline [DNT]"] = {
442692,
},
["Nacimiento de araña colosal"] = {
442696,
442697,
},
["AlleriaRemovedVoidBubble [ DNT]"] = {
442698,
443187,
},
["Larva jugosa"] = {
442700,
},
["Espíritu de fuego vengativo"] = {
442701,
443099,
443100,
443102,
},
["AlleriaVacío"] = {
442707,
},
["¡Nada de visitantes!"] = {
442709,
},
["11.0 Z2 - Nivel máximo - Cap. 3 - M11 - Relajación sin visitas"] = {
442712,
},
["Q06 Cancel [DNT]"] = {
442713,
},
["Ejército personal"] = {
442714,
},
["Hacer cola para El Ingrediente Secreto"] = {
442716,
},
["Hacer cola para La hora de los fideos"] = {
442717,
},
["Furia de los Aldrachi"] = {
442718,
444806,
},
["Nacimiento de gusano voraz"] = {
442721,
442722,
},
["Explosión de horno"] = {
442725,
469815,
},
["Nacimiento de parásitos de sangre"] = {
442727,
442732,
442733,
442734,
442737,
463634,
},
["Parásitos de sangre"] = {
442728,
},
["[DNT] Cosmetic Dust Visual Attack No Target"] = {
442729,
},
["Espíritu incorruptible"] = {
442736,
442788,
},
["Cesta de huevos de salvajizo"] = {
442741,
},
["Entrenamiento en templo"] = {
442743,
},
["¡Aperitivo potente!"] = {
442746,
442751,
},
["Indumentaria: Conocimiento de educador rojo cardenal"] = {
442753,
},
["Indumentaria: Conocimiento de educador lila"] = {
442754,
},
["Indumentaria: Conocimiento de educador verde hoja"] = {
442755,
},
["Indumentaria: Conocimiento de educador cobalto"] = {
442756,
},
["Indumentaria: Conocimiento de educador de medianoche"] = {
442757,
},
["Indumentaria: Atuendo de diario de color arena"] = {
442758,
},
["Indumentaria: Atuendo de diario granate"] = {
442759,
},
["Indumentaria: Atuendo de diario de color tierra"] = {
442760,
},
["Indumentaria: Atuendo de diario ocre oscuro"] = {
442761,
},
["Indumentaria: Atuendo de diario gris topo"] = {
442762,
},
["Indumentaria: Elegancia de cliente bermellón"] = {
442763,
},
["Indumentaria: Elegancia de cliente real"] = {
442764,
},
["Indumentaria: Elegancia de cliente verdeante"] = {
442765,
},
["Indumentaria: Elegancia de cliente celestial"] = {
442766,
},
["Indumentaria: Elegancia de cliente de la corte"] = {
442767,
},
["Indumentaria: Abalorios de vendedor ambulante versátiles"] = {
442768,
},
["Indumentaria: Abalorios de vendedor ambulante Arcanos"] = {
442769,
},
["Indumentaria: Abalorios de vendedor ambulante curiosos"] = {
442770,
},
["Indumentaria: Abalorios de vendedor ambulante peculiares"] = {
442771,
},
["Indumentaria: Abalorios de vendedor ambulante ocultos"] = {
442772,
},
["Indumentaria: Uniforme caqui de trabajador tenaz"] = {
442773,
},
["Indumentaria: Uniforme ocre de trabajador tenaz"] = {
442774,
},
["Indumentaria: Uniforme borgoña de trabajador tenaz"] = {
442775,
},
["Indumentaria: Uniforme beige de trabajador tenaz"] = {
442776,
},
["Indumentaria: Uniforme azul marino de trabajador tenaz"] = {
442777,
},
["Indumentaria: Talento de artesano moldeado"] = {
442778,
},
["Indumentaria: Talento de artesano tejido"] = {
442779,
},
["Indumentaria: Talento de artesano fundido"] = {
442780,
},
["Indumentaria: Talento de artesano manchado"] = {
442781,
},
["Indumentaria: Talento de artesano tiznado"] = {
442782,
},
["Indumentaria: Orientación de cartógrafo azafranada"] = {
442783,
},
["Indumentaria: Orientación de cartógrafo oceánica"] = {
442784,
},
["Indumentaria: Orientación de cartógrafo carmesí"] = {
442785,
},
["Indumentaria: Orientación de cartógrafo profunda"] = {
442786,
},
["Indumentaria: Orientación de cartógrafo musgosa"] = {
442787,
},
["11.0 Z2 - Cap. 3 - M11 - Jefe - 2. Mantener"] = {
442791,
},
["Emblema de terráneo estimado"] = {
442792,
443238,
},
["Desbordamiento sanguino"] = {
442795,
442799,
442802,
442810,
463067,
463071,
463096,
463295,
463318,
},
["[DNT] Summon Guidebian"] = {
442797,
},
["Quest Accept Timeline [DNT]"] = {
442798,
},
["11.0 Z2 - Cap. 3 - M11 - Jefe - 1. Mantener"] = {
442805,
},
["Presa herida"] = {
442806,
442808,
474339,
},
["Ofensiva: Arconte de tormenta"] = {
442809,
},
["[DNT] War Golems Awaken [WGA]"] = {
442815,
},
["Dinastía augusta"] = {
442818,
442850,
},
["Plantar semilla de Khaz Algar cristalina"] = {
442854,
},
["Plantar semilla de Khaz Algar irradiada"] = {
442888,
},
["Plantar semilla de Khaz Algar imbuida de esporas"] = {
442889,
},
["[DNT] Ping Beast Captive"] = {
442899,
},
["Keep Ending Scene Active [DNT]"] = {
442907,
},
["Cleave Trigger"] = {
442916,
},
["[DNT] The Water Flows"] = {
442920,
},
["Teletransporte a: Priorato de la Llama Sagrada"] = {
442923,
},
["Teletransporte a: El Grajero"] = {
442925,
},
["Teletransporte a: La Petrocámara"] = {
442926,
},
["Teletransporte a: Ciudad Tejida"] = {
442927,
},
["Teletransporte a: Ara-Kara, Ciudad de los Ecos"] = {
442929,
},
["Teletransporte a: Grieta de Flama Oscura"] = {
442930,
},
["Teletransporte a: El Rompealbas"] = {
442931,
},
["Teletransporte a: Lagar de Tragoceniza"] = {
442932,
},
["Establecer mapa de piedra angular: Priorato de la Llama Sagrada"] = {
442933,
},
["Establecer mapa de piedra angular: El Grajero"] = {
442934,
},
["Establecer mapa de piedra angular: La Petrocámara"] = {
442935,
},
["Establecer mapa de piedra angular: Ciudad Tejida"] = {
442936,
},
["11.0 Z2 - Nivel máximo - Clímax - PERSONAL - Gólem de guerra despierto"] = {
442937,
},
["Establecer mapa de piedra angular: Ara-Kara, Ciudad de los Ecos"] = {
442938,
},
["Establecer mapa de piedra angular: Grieta de Flama Oscura"] = {
442939,
},
["Establecer mapa de piedra angular: El Rompealbas"] = {
442940,
},
["Establecer mapa de piedra angular: Lagar de Tragoceniza"] = {
442941,
},
["[DNT] Robot Attack Conversation 04"] = {
442954,
},
["[DNT] Robot Attack Conversation 05"] = {
442955,
},
["[DNT] Robot Attack Conversation 06"] = {
442956,
},
["[DNT] Robot Attack Conversation 07"] = {
442957,
},
["[DNT] Robot Attack Conversation 08"] = {
442958,
},
["[DNT] Giant Robot Health Thresholds"] = {
442959,
},
["Antorcha de patrulla"] = {
442962,
442963,
},
["[DNT] Ludwin VFX"] = {
442964,
},
["[DNT] Camera flash"] = {
442965,
1217569,
},
["[DNT] Fog 1"] = {
442966,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Lufsela Rename (RPS)"] = {
442967,
},
["[DNT] Bronze Channeling"] = {
442979,
},
["Tutela de la Tejedora"] = {
442981,
},
["Falange del general"] = {
442982,
442999,
443026,
},
["Astucia del visir"] = {
442983,
},
["[DNT] Test Sound Honey Bolt"] = {
442985,
442991,
442993,
},
["Mantillo mágico"] = {
442988,
443019,
1221179,
1223396,
},
["Mantillo imbuido"] = {
442989,
443023,
1221180,
1223395,
},
["Mantillo potenciado"] = {
442990,
443024,
1221181,
1223394,
},
["Enjambre desatado"] = {
442994,
443063,
443064,
},
["Reavivar recuerdo"] = {
442997,
},
["Ráfaga de tejido nefasto"] = {
442998,
450675,
},
["Descarga de telaraña tóxica"] = {
443001,
456868,
},
["Faerin Combat Name Override [DNT]"] = {
443008,
},
["Faerin Override Force Reaction (DNT)"] = {
443009,
},
["Cronoestabilizándose"] = {
443010,
443096,
1241269,
},
["Hilo"] = {
443011,
},
["Pasar la intemporalidad en compañía"] = {
443013,
443025,
},
["Vaina fúngica ardiente"] = {
443018,
},
["Tornado de tejehierro"] = {
443027,
443036,
},
["Conducto celestial"] = {
443028,
443038,
443039,
448380,
1248989,
1248992,
},
["Tentáculo del más allá"] = {
443031,
443042,
443053,
443061,
},
["[DNT] Weaver - Level 1 Unlock"] = {
443033,
},
["(DNT) Kill Credit: Horde Banner Placed"] = {
443035,
},
["[DNT] Weaver Minus 1500"] = {
443045,
},
["Sobrecargador experto"] = {
443047,
449025,
1223016,
1225600,
},
["Embate de distorsión"] = {
443052,
},
["Embate de depredador"] = {
443054,
443057,
},
["[DNT] Invisible"] = {
443055,
1266671,
1290623,
1314304,
},
["Santuario de jade"] = {
443059,
448508,
},
["Bastón de recolección"] = {
443062,
},
["Patear ayudante"] = {
443067,
},
["Erupción de pinchos"] = {
443068,
443071,
443081,
443089,
443090,
443091,
443092,
451329,
451330,
451331,
},
["Pozo de fuego"] = {
443069,
443075,
443080,
},
["Invocar ayudantes"] = {
443077,
443078,
},
["Coraje del Tigre Blanco"] = {
443087,
443088,
443106,
457917,
460127,
},
["[DNT] End Q03/04 Conversation"] = {
443094,
},
["[DNT] Can Start Q03/04 Conversation"] = {
443095,
},
["Almeja"] = {
443097,
},
["[DNT] Ausgazur - Wax Gossip - START PING"] = {
443098,
},
["Tirar del huevo dorado"] = {
443101,
443103,
443307,
},
["[DNT] Set Thread Count to Expected"] = {
443104,
},
["[DNT] Brewery Cosmetic RP - Feed Bees"] = {
443108,
},
["Micelio retorcido radiante"] = {
443109,
},
["Carga de carnero"] = {
443114,
443185,
},
["Ram Charge"] = {
443115,
},
["Carga de alce"] = {
443116,
443146,
},
["Moose Charge"] = {
443117,
},
["[DNT] Winter Veil Cracker - Push Loot"] = {
443121,
},
["Gula abisal"] = {
443124,
446067,
455162,
},
["Mandato de la reina loca"] = {
443128,
},
["Atrezo de \"Derrota\""] = {
443129,
},
["Sin llave ardiente"] = {
443131,
},
["[DNT] See Bonus Objective"] = {
443132,
},
["Arma de fuego automática"] = {
443133,
},
["Cohete automático"] = {
443134,
443135,
},
["[JR]Aparición de jefe"] = {
443136,
443257,
443261,
443262,
443266,
},
["Pulso protector"] = {
443138,
443151,
443156,
443172,
},
["Invocar ayudantes podridos"] = {
443139,
443140,
443141,
},
["Invocar yeti"] = {
443142,
},
["Invocar muñeco de nieve diminuto"] = {
443144,
443145,
},
["Invocar Grinch peque"] = {
443148,
443149,
},
["[DNT] Remove Threat"] = {
443152,
},
["Desbloquear ayudante podrido"] = {
443153,
},
["[DNT] Player Appearance Aura - Force Worgen Form"] = {
443155,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Kill Increment"] = {
443160,
},
["Desbloquear yeti de bola de nieve"] = {
443161,
},
["Desbloquear muñeco de nieve diminuto"] = {
443164,
},
["Desbloquear Grinch peque"] = {
443165,
},
["Disipar forma"] = {
443166,
},
["Separar hilo"] = {
443167,
},
["Consunción oscura"] = {
443170,
443171,
443175,
},
["Grant Kill Credit: Fog sample collected - ANY [DNT]"] = {
443173,
},
["[UNUSED] Viscous Darkness"] = {
443174,
},
["Hojas profanadoras"] = {
443179,
443181,
443182,
},
["(DNT) Kill Credit: Horde Decorations Placed"] = {
443180,
},
["SMAAAAASH! (Creature) [DNT]"] = {
443186,
},
["Feromonas reveladas"] = {
443190,
444905,
},
["Anub'zekt Insect RP [DNT]"] = {
443191,
},
["Lluvia carmesí"] = {
443203,
443305,
459953,
459955,
459956,
459969,
},
["Ajustando equipo"] = {
443219,
},
["Estela de corrupción"] = {
443222,
},
["¡Alabada sea la Llama!"] = {
443231,
},
["Ungüento gelatinoso"] = {
443241,
443269,
443310,
},
["Elixir enturbiado"] = {
443242,
443268,
443271,
},
["Filtro maloliente"] = {
443243,
443270,
},
["Membrana vulnerable"] = {
443245,
443258,
443298,
443304,
446003,
446016,
},
["Golpes profanados"] = {
443246,
443247,
},
["Prepare and Port"] = {
443249,
443251,
},
["Preparar y teletransportar"] = {
443250,
443252,
445903,
454035,
454036,
454038,
454039,
454520,
},
["Vuelo de la grulla roja"] = {
443255,
443263,
443272,
443611,
443614,
457459,
},
["Regalo de titán"] = {
443264,
},
["[DND] Neutral Firework"] = {
443267,
},
["Agarre perdido"] = {
443277,
443306,
452994,
},
["Invocar a Caspa"] = {
443280,
443281,
},
["[DNT] Ping POI blob bunny"] = {
443283,
1224483,
},
["Flechas sombrías"] = {
443284,
443285,
443286,
443288,
},
["Embate umbrío"] = {
443292,
},
["Corazón del dragón de jade"] = {
443294,
443421,
443424,
443506,
443616,
456368,
1238904,
},
["Corriendo en sueños"] = {
443301,
457026,
},
["Skardyn Jump [DNT]"] = {
443313,
454664,
},
["Peligro para escaladores"] = {
443314,
443477,
},
["[DNT] Timerunning - Set Bind to Hub 1"] = {
443317,
},
["[DNT] Tell Seagulls to Move"] = {
443318,
},
["SMAAAAASH! (Quest Object) [DNT]"] = {
443319,
},
["[DNT] Tell Seagulls to Disembark"] = {
443321,
},
["[DNT] Tell Seagulls to Board"] = {
443322,
},
["SMAAAAASH! (Helpful Spell-Giving Object) [DNT]"] = {
443323,
},
["Munición de nave"] = {
443326,
},
["Lanzar munición"] = {
443327,
},
["[DNT] Cancel Sleep"] = {
443332,
},
["Teleport Outside (DNT)"] = {
443335,
},
["Pluma de tormengrajo cargada"] = {
443337,
448892,
460469,
},
["[DNT]Trash RP Sleep"] = {
443339,
},
["Enjambre skardyn - Aterrizaje de Carga de salto"] = {
443341,
},
["Disfraz de elemental de viento"] = {
443343,
},
["Map Icon Debug"] = {
443349,
},
["Colocar recolector de niebla"] = {
443370,
},
["[JR]Aturdimiento JR de monstruos"] = {
443372,
},
["Faerin Vertex Alpha 0 [DNT]"] = {
443373,
},
["Aprender transfiguración: tabardo de Adalid del Botín"] = {
443375,
},
["Aprender transfiguración: parche de Adalid del Botín"] = {
443376,
},
["[DNT]Trash RP Cocoon"] = {
443377,
},
["Sello de concordancia algariana"] = {
443378,
452310,
452318,
452325,
452457,
452459,
452496,
452498,
},
["[DNT] Fog Collector summon"] = {
443379,
},
["Núcleo skardyn entrópico"] = {
443380,
449259,
449267,
},
["Jarra de Tragoceniza"] = {
443381,
446648,
446866,
450493,
450502,
450610,
},
["Aguja de tejido profético"] = {
443384,
},
["Salpicaduras de penumbra"] = {
443386,
443390,
443391,
443396,
},
["Zumbón de miel voraz"] = {
443387,
448903,
448904,
448909,
450038,
456830,
469579,
},
["Enclave de poder"] = {
443389,
443408,
443410,
443413,
443417,
443426,
1316427,
1316430,
1316431,
},
["Birraterializador sinergético"] = {
443393,
449376,
449381,
449490,
},
["Bilis séptica"] = {
443398,
443402,
443777,
},
["Escena de torre oscura"] = {
443400,
443406,
471096,
},
["Fragmento de Skarmorak"] = {
443407,
443409,
449799,
},
["Lanzador de equiporang"] = {
443411,
449842,
},
["Sinfonía de cantachatarra"] = {
443414,
450002,
},
["Acrecentamiento de alto orador"] = {
443415,
450921,
450922,
451247,
462035,
},
["Reverberación elemental"] = {
443418,
},
["Llevando bobina de telaraña"] = {
443419,
},
["Compañía ancestral"] = {
443423,
},
["Inercia del caminaespíritus"] = {
443425,
},
["Atadura de seda"] = {
443430,
443431,
443432,
},
["Retorcer pensamientos"] = {
443433,
443434,
443435,
},
["Golpes energizantes"] = {
443439,
443440,
},
["Comunión terránea"] = {
443441,
},
["Comunicación rutinaria"] = {
443445,
},
["Llamada final"] = {
443446,
},
["Supremacía de vorágine"] = {
443447,
},
["Capacidad primordial"] = {
443448,
},
["Sabiduría latente"] = {
443449,
},
["Ofrenda del más allá"] = {
443451,
},
["Oración de ira purgada"] = {
443455,
},
["Oración de orgullo purgado"] = {
443456,
},
["Oración de odio purgado"] = {
443457,
},
["Aviso de girocóptero"] = {
443466,
},
["[DNT] Oil well go dark"] = {
443470,
},
["Marcar misión de prueba"] = {
443474,
},
["[DNT] Korgran CDI change"] = {
443476,
},
["Fingir muerte permanente (Charco de sangre + flechas)"] = {
443479,
},
["Suicidio lento"] = {
443480,
443481,
},
["Oración de violencia purgada"] = {
443483,
},
["[DNT] Summon - South"] = {
443484,
},
["[DNT] Maintain Summons - South"] = {
443485,
},
["Ciclo de muerte"] = {
443488,
1290864,
},
["[DNT] Safety Teleport"] = {
443489,
},
["[DNT] Q01 - Accept Cover Spell"] = {
443490,
},
["Erupción cristalina"] = {
443494,
},
["[DNT] Giant Robot Calls Sundraskeld"] = {
443496,
},
["Establecer mapa de piedra angular: Grim Batol"] = {
443501,
},
["[DNT] Beehive Stalker Aura"] = {
443504,
},
["[DNT] Beehive"] = {
443505,
448243,
448254,
},
["Aguas enfurecidas"] = {
443508,
},
["Florallamas 7000"] = {
443512,
},
["Flujollamas 7000"] = {
443513,
443514,
},
["[DNT] Mount Up on Supercharged Rook - North"] = {
443517,
},
["[DNT] Giant Robot Calls Austraskeld"] = {
443521,
},
["[DNT] Giant Robot Calls Nurdraskeld"] = {
443522,
},
["Silbato de conductor de vela"] = {
443525,
450416,
450458,
450459,
450460,
},
["Cera del Llamakon tallada"] = {
443527,
},
["Punzón del Rey Vela"] = {
443529,
451808,
451856,
462044,
},
["Remanente de oscuridad"] = {
443530,
451602,
},
["Luz reforzadora"] = {
443531,
},
["Tomo de devoción de la Luz"] = {
443533,
443535,
450674,
},
["Fragmento de luz detonante"] = {
443536,
450916,
450930,
},
["Piedra del pacto del Vacío"] = {
443537,
450962,
},
["Cristal potenciador de Anub'ikkaj"] = {
443538,
},
["Campana de Mereldar"] = {
443539,
450551,
450561,
450641,
},
["Saco eclosionador de Ara-Kara"] = {
443541,
},
["[DNT] Summon - East"] = {
443542,
},
["[DNT] Maintain Summons - East"] = {
443543,
},
["Módulo de agresión refractante"] = {
443544,
451779,
},
["Glándula de enjambre incesante"] = {
443545,
},
["[DNT] Summon - North"] = {
443547,
},
["[DNT] Maintain Summons - North"] = {
443548,
},
["Oración opresiva"] = {
443552,
451015,
},
["Repulsión de Carga de alce"] = {
443553,
},
["Instrumentos de colmillos gemelos"] = {
443556,
450044,
450157,
450204,
},
["Coágulo viscoso"] = {
443557,
},
["Membrana coagulada"] = {
443558,
},
["Brebaje cirroso"] = {
443559,
452368,
452371,
},
["Llevando jeringa sospechosa"] = {
443561,
},
["Llevando tijeras de costura"] = {
443562,
},
["Soltar ácaros de óxido"] = {
443563,
},
["Muerte dolorosa"] = {
443564,
},
["Presteza de Chi-Ji"] = {
443566,
443569,
},
["Farol petrificado"] = {
443570,
453265,
},
["Brújula interna"] = {
443571,
},
["Estilo del buey"] = {
443574,
455068,
455071,
},
["Estilo del dragón"] = {
443576,
},
["Tejiendo el destino"] = {
443578,
443579,
443580,
443581,
443582,
454360,
454363,
454398,
454399,
454400,
454401,
},
["Vertiendo toxina"] = {
443583,
},
["Dolor predestinado"] = {
443585,
},
["Garfas oscuras"] = {
443586,
443595,
},
["Unidad interior"] = {
443589,
443591,
443592,
},
["Disfraz de elemental de agua"] = {
443597,
},
["Ira sin control"] = {
443598,
},
["Lanzar jarabe paralizante"] = {
443599,
443600,
443601,
},
["Swimmer Aura [DNT]"] = {
443607,
},
["[DNT] Ping Celle"] = {
443610,
},
["Regurgitar truculento"] = {
443612,
444363,
459801,
463968,
},
["Dornogal Portal Cosmetic [DNT]"] = {
443618,
},
["Disfraz de bruto del ejército"] = {
443619,
461974,
},
["Disfraz de civil de Dornogal"] = {
443624,
461975,
},
["Conocimiento de Yu'lon"] = {
443625,
},
["Impacto sanador"] = {
443628,
},
["Impacto escudado"] = {
443629,
},
["[DNT] Fog Collector Override Aura"] = {
443633,
},
["Saludado recientemente"] = {
443642,
},
["Arma antiaérea titánica"] = {
443644,
444899,
},
["Arma antiaérea titánica - Iniciar"] = {
443645,
},
["[DNT] Giant Robot Cosmetic Cannon"] = {
443648,
},
["[DNT] Homing Missile Aura"] = {
443651,
},
["[DNT] Shield"] = {
443652,
1253693,
},
["Mensajero encantador"] = {
443660,
},
["Fervor nerubiano"] = {
443661,
},
["Explosión de penumbra infectada"] = {
443667,
443718,
},
["Victoria brillante"] = {
443669,
443671,
},
["[DNT] Weaver - Level 2 Unlock"] = {
443674,
},
["[DNT] Weaver - Level 3 Unlock"] = {
443675,
},
["[DNT] Weaver - Level 4 Unlock"] = {
443676,
},
["[DNT] General - Level 1 Unlock"] = {
443677,
},
["[DNT] General - Level 2 Unlock"] = {
443679,
},
["[DNT] General - Level 3 Unlock"] = {
443680,
},
["[DNT] General - Level 4 Unlock"] = {
443681,
},
["[DNT] Vizier - Level 1 Unlock"] = {
443682,
},
["[DNT] Vizier - Level 2 Unlock"] = {
443683,
},
["[DNT] Vizier - Level 3 Unlock"] = {
443684,
},
["[DNT] Vizier - Level 4 Unlock"] = {
443686,
},
["Cementerio de Dragones - Aura de gesta de Sseratus"] = {
443687,
},
["Vela sagrada"] = {
443688,
},
["Victoria tóxica"] = {
443689,
443711,
},
["Chaleco de cuero de espeleólogo"] = {
443695,
},
["Escarpines de cuero de espeleólogo"] = {
443696,
},
["Mitones acreditados de espeleólogo"] = {
443697,
},
["Sombrero acreditado de espeleólogo"] = {
443698,
},
["Calzones acreditados de espeleólogo"] = {
443699,
},
["Sobrehombros acreditados de espeleólogo"] = {
443700,
},
["Fajín acreditado de espeleólogo"] = {
443701,
},
["Braciles de cuero de espeleólogo"] = {
443702,
},
["Camisote quitinoso de rastreador"] = {
443703,
},
["Galochas quitinosas de rastreador"] = {
443704,
},
["Manoplas endurecidas de rastreador"] = {
443705,
},
["Casco endurecido de rastreador"] = {
443706,
},
["Ligas endurecidas de rastreador"] = {
443707,
},
["Guardahombros endurecidos de rastreador"] = {
443708,
},
["Faja endurecida de rastreador"] = {
443709,
},
["Puños quitinosos de rastreador"] = {
443710,
},
["Glamrok Pet Unlock <DNT>"] = {
443712,
},
["Title Unlock <DNT>"] = {
443713,
},
["Pepe Unlock <DNT>"] = {
443714,
},
["Toy Unlock <DNT>"] = {
443715,
},
["Quest Unlock <DNT>"] = {
443716,
},
["Prole de la penumbra"] = {
443720,
443723,
443726,
443728,
443733,
464936,
},
["Rastreador de bestias de niebla"] = {
443721,
},
["Astilla de Escarcha"] = {
443722,
},
["Tesoro secreto"] = {
443732,
},
["Ascuas unificadoras"] = {
443735,
447303,
},
["Chispa de Beledar"] = {
443736,
446224,
446234,
},
["Llama ritual"] = {
443737,
1218411,
1218431,
},
["11.0 Llevar cajón - Arathi"] = {
443738,
},
["Hechicería astillada"] = {
443739,
},
["Protección de Sseratus"] = {
443741,
443746,
},
["[DNT] Play Fight"] = {
443744,
},
["Ping Stormguard Death [DNT]"] = {
443756,
},
["On Quest Accept - Urtago to Outpost"] = {
443757,
},
["Aumento suprarrenal"] = {
443762,
446108,
455571,
},
["Astilla Arcana"] = {
443763,
},
["Abrazo de la cenizabeja"] = {
443764,
451698,
451699,
451980,
451983,
},
["[DNT] Scorpion Boss Summon"] = {
443765,
},
["Glow Visual [DNT]"] = {
443767,
},
["Disfraz de civil de Gundargaz"] = {
443769,
461972,
},
["Tejevientos"] = {
443770,
443771,
443787,
},
["Furia del tormengrajo"] = {
443773,
449440,
449441,
},
["Tormenta de astillas"] = {
443783,
1247908,
},
["Bendición de recogida"] = {
443791,
},
["Sin terminar"] = {
443792,
},
["Fallo de la consola"] = {
443799,
443800,
443802,
},
["[DNT] Summon Niffen"] = {
443805,
},
["Descarga de memoria"] = {
443810,
443811,
445955,
445957,
},
["Sustento de Freya"] = {
443814,
460657,
},
["[DNT] 11.0 Z1 - Ultra Rare Robot Attack - On Quest (RPS)"] = {
443815,
},
["[DNT] Cosmetic - Sleeping Giants"] = {
443817,
443821,
},
["[DNT] Giant Robot Fight Aura Removals"] = {
443818,
470512,
},
["[DNT] ARTC - ALW"] = {
443820,
},
["[DNT] Kill Credit Sheep"] = {
443822,
},
["Comunión afótica"] = {
443832,
445138,
449986,
450020,
450051,
450054,
450072,
450073,
450166,
450174,
461078,
461218,
},
["Tormentas llameantes"] = {
443835,
},
["Oleada de desolación"] = {
443839,
443840,
443841,
},
["Reuse [DNT] - DJT"] = {
443843,
},
["Dispersión del purificador de aire"] = {
443844,
},
["Gleaming [DNT]"] = {
443845,
},
["Recientemente alimentado"] = {
443857,
},
["Dragonblight - Purge Corpses - Scenario Aura [DNT]"] = {
443859,
},
["Aire purificado"] = {
443860,
443862,
1217812,
},
["Llevando motas de fuego"] = {
443865,
},
["Lanzar combustible"] = {
443867,
},
["Crear tótem"] = {
443874,
443875,
1217842,
1217860,
},
["¡¿Qué me ha dado?!"] = {
443876,
},
["[DNT] Remove Giant Auras"] = {
443883,
443884,
443885,
},
["[DNT] Slow"] = {
443890,
},
["Void Touched"] = {
443893,
443922,
},
["[DNT] Death Board Conversation"] = {
443894,
},
["Portalkeeper Visual [DNT]"] = {
443904,
1218711,
1238025,
},
["[DNT] Cover Spell Nourishment"] = {
443912,
},
["Astillas metálicas"] = {
443913,
},
["Conducto abisal"] = {
443915,
443919,
444306,
444309,
444310,
444356,
444429,
444456,
444460,
444495,
444690,
450850,
454028,
463667,
465007,
471319,
1217199,
},
["Garrote de tejehierro"] = {
443924,
443926,
},
["[DNT] Disable Player Auto Attack"] = {
443927,
},
["[DNT] Player Idle Anim Replacement"] = {
443928,
},
["Escarabajos buscadores"] = {
443929,
443943,
450364,
450365,
},
["[DNT] Deviate Fish Scenario Marker"] = {
443932,
},
["Spirit Transform [DNT]"] = {
443946,
443989,
444003,
444012,
},
["Spirit Visual [DNT]"] = {
443947,
},
["Cubremuñecas de pluma de grajo"] = {
443949,
},
["Garfas de impacto de trueno enturbiadas"] = {
443950,
},
["Jubón de frente de la tormenta curtido"] = {
443951,
},
["Soul Burst [DNT]"] = {
443955,
},
["Hebilla de laboriosidad"] = {
443958,
},
["Voladores de pelambre reforzados"] = {
443960,
},
["Camisote de polen humeante"] = {
443961,
},
["Brigada sagrada"] = {
443962,
443963,
443965,
450909,
450964,
},
["Guardians: Baron (DNT)"] = {
443966,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
443967,
444025,
},
["Guardianes"] = {
443968,
443974,
},
["Rastreador de niebla"] = {
443970,
},
["Toxina helasangre"] = {
443978,
443981,
445974,
},
["Atiborrado de miel"] = {
443983,
},
["Sobre Arcano"] = {
443985,
},
["Summon: Disc [DNT]"] = {
443987,
},
["Tejido de gasa"] = {
443998,
444000,
444029,
444030,
},
["[DNT] Talk To Me"] = {
444004,
1215607,
1224470,
1261314,
1265796,
1273012,
1280619,
},
["Adalid de los Jinetes"] = {
444005,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Teleport to HIllside (2s Delay) [DNT]"] = {
444007,
},
["El más pálido"] = {
444008,
444932,
444936,
445163,
448936,
455044,
},
["[DNT] Normal Phase"] = {
444013,
444014,
},
["Chest Blocker [DNT]"] = {
444015,
},
["Administrando suero antiparalizante"] = {
444021,
451574,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - South"] = {
444026,
},
["Cultivo de nubes"] = {
444027,
},
["[DNT] Cloud Farming Credit"] = {
444028,
},
["Llama perversa"] = {
444031,
},
["[DNT] Aggro Puppets"] = {
444032,
},
["Hambruna de Melenablanca"] = {
444033,
},
["Sed hambrienta"] = {
444037,
},
["Hora del Apocalipsis"] = {
444040,
444244,
},
["Poderío de Mograine"] = {
444047,
444505,
},
["Conquista de Nazgrim"] = {
444052,
},
["Kill Credit: Drills Powered [DNT]"] = {
444053,
},
["[DNT] Shadowy Fog Beast"] = {
444058,
449478,
},
["[DNT] Giant Robot Fight Accessibility Aura Removals"] = {
444060,
},
["Despedirse con la mano"] = {
444061,
444062,
},
["Despawn Shadeling [DNT]"] = {
444064,
},
["[DNT]Fireworks Celebration"] = {
444065,
},
["Contrato de segador del Vacío"] = {
444067,
448621,
448643,
},
["Avambrazos de oscuridad creciente"] = {
444068,
},
["Furia de los Jinetes"] = {
444069,
},
["Cinto de aumento suprarrenal"] = {
444070,
},
["Perniles de la llama unificadora"] = {
444071,
},
["Mandiletes de portador de antorcha santificados"] = {
444073,
},
["Ayuda de los Jinetes"] = {
444074,
},
["Pellejo reforzado con caparazón"] = {
444075,
},
["Pellejo de cristal imbuido"] = {
444076,
},
["Pellejo tembloroso"] = {
444077,
},
["Pellejo cubierto de esporas"] = {
444078,
},
["Pellejo imbuido de esencia Ley"] = {
444079,
},
["[DNT] King Mosh Scenario Marker"] = {
444080,
},
["Pacto del Apocalipsis"] = {
444083,
444726,
453773,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - East"] = {
444084,
},
["Banda de armadura quitinosa"] = {
444086,
},
["Cubrearmas tocado por la tormenta"] = {
444087,
},
["Dragonblight - Rescue Tadpoles - Scenario Aura [DNT]"] = {
444092,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - North"] = {
444093,
},
["Granizada cáustica"] = {
444094,
456762,
456841,
456853,
},
["Jaula de renacuajo Aleta Invernal abierta - Lanzamiento de jugador"] = {
444096,
},
["Furia gélida de Aterratrols"] = {
444097,
444834,
},
["Amenaza jurafauces"] = {
444099,
},
["Conquista fúngica"] = {
444100,
},
["Refuerzo para armadura vinculado a la tormenta"] = {
444102,
},
["Refuerzo para armadura de defensor"] = {
444103,
},
["Refuerzo para armadura de doble capa"] = {
444104,
},
["Gorro de boticario"] = {
444105,
},
["Sombrero de alquimista nerubiano"] = {
444106,
},
["Delantal de forjador de acero"] = {
444107,
},
["Delantal de maestro de forja terráneo"] = {
444108,
},
["Guantes de maestro desguazador"] = {
444110,
},
["Guanteletes cargados de maestro desguazador"] = {
444111,
},
["Cesta de jardinero"] = {
444112,
},
["Morral de herborista petrificado"] = {
444113,
},
["Delantal del tallador de gemas"] = {
444114,
},
["Protector de joyero terráneo"] = {
444115,
},
["Protector de moldeapieles"] = {
444116,
},
["Guardapolvo de peletero arathi"] = {
444117,
},
["Mochila del buscapieles"] = {
444118,
},
["Mochila de rastreador de las profundidades"] = {
444119,
},
["Sombrero del buscapieles"] = {
444120,
},
["Gorro de rastreador de las profundidades"] = {
444121,
},
["Tambores atronadores"] = {
444122,
444257,
},
["[DNT] Summon Guardian: Noli Marlen"] = {
444125,
444126,
},
["Espíritu incansable"] = {
444128,
444136,
444137,
455126,
},
["[DNT] Fog Tracer Override Aura"] = {
444129,
},
["Water Heal [DNT]"] = {
444130,
444133,
},
["Hoja de distorsión de segador del Vacío"] = {
444135,
},
["[DNT] King Gordok Scenario Marker"] = {
444138,
},
["Tiempos de carrera: Desvío de Dornogal"] = {
444141,
},
["Tiempos de carrera: Giro de la Guardia de la Tormenta"] = {
444142,
},
["Tiempos de carrera: Contorno de la Cuenca"] = {
444143,
},
["Tiempos de carrera: Carrera por las colinas"] = {
444144,
},
["Detonación descontrolada"] = {
444145,
444173,
444175,
},
["Tiempos de carrera: Trazado de Tronatesta"] = {
444146,
},
["Tiempos de carrera: Maratón de Minarroca"] = {
444147,
},
["Tiempos de carrera: Paso del Taller Terráneo"] = {
444148,
},
["Tiempos de carrera: Paseo por las Cavernas Resonantes"] = {
444149,
},
["Tiempos de carrera: Circuito de las Cavernas Chasqueadoras"] = {
444150,
},
["Tiempos de carrera: Recorrido del Río de las Cataratas"] = {
444151,
},
["Tiempos de carrera: Trote de Taelloch"] = {
444152,
},
["Tormenta de añublo"] = {
444153,
444160,
444172,
444174,
444177,
444180,
},
["Tiempos de carrera: Paseo del Punto Oportunidad"] = {
444154,
},
["Tiempos de carrera: Desvío de Dunelle"] = {
444155,
},
["Tiempos de carrera: Tramo de Tenir"] = {
444156,
},
["Tiempos de carrera: Descenso del Baluarte de la Luz"] = {
444157,
},
["Tiempos de carrera: Palmo de Piedraserena"] = {
444158,
},
["Tiempos de carrera: Meandro de Mereldar"] = {
444159,
},
["Tiempos de carrera: Vuelo de Velhan"] = {
444161,
},
["Tiempos de carrera: Carrera de la Ciudad Tejida"] = {
444162,
},
["Tiempos de carrera: Descenso de la Hondura Delirante"] = {
444163,
},
["Tiempos de carrera: Ala de la Tejedora"] = {
444164,
},
["Instrumentos crueles de Ky'veza"] = {
444166,
},
["Tiempos de carrera: Recorrido de Rak-Ahat"] = {
444167,
},
["Tiempos de carrera: Descenso del foso"] = {
444168,
},
["Tiempos de carrera: Serpenteo del Fuerte Asedio"] = {
444169,
},
["Engendro de cornaconcha voraz"] = {
444170,
444179,
},
["Llama itinerante"] = {
444176,
},
["Molienda de Khaz Algar"] = {
444181,
},
["Tratado algariano de herboristería"] = {
444182,
},
["Tratado algariano de minería"] = {
444183,
},
["Tratado algariano de herrería"] = {
444184,
},
["Tratado algariano de peletería"] = {
444185,
},
["Tratado algariano de sastrería"] = {
444186,
},
["Tratado algariano de alquimia"] = {
444187,
},
["Tratado algariano de encantamiento"] = {
444188,
},
["Tratado algariano de joyería"] = {
444189,
},
["Monteverde codificado"] = {
444190,
},
["Clave sin límite"] = {
444191,
},
["Sigilo de la Luna Negra: Ascensión"] = {
444192,
},
["Sigilo de la Luna Negra: Resplandor"] = {
444193,
},
["Sigilo de la Luna Negra: Simbiosis"] = {
444194,
},
["Sigilo de la Luna Negra: Vivacidad"] = {
444195,
},
["Antorcha de inquisidor"] = {
444196,
},
["Antorcha de vagabundo"] = {
444197,
},
["Muleta cuidadosa de vagabundo"] = {
444198,
},
["Bastón delimitador de vagabundo"] = {
444199,
},
["Muleta de inquisidor"] = {
444200,
},
["Bordón de inquisidor"] = {
444201,
},
["Runa vantus: Palacio Nerub'ar"] = {
444203,
457609,
458642,
458667,
458668,
458674,
458694,
},
["Pluma de escriba ligero"] = {
444204,
},
["Pluma de lengua plateada"] = {
444205,
},
["Vara de mezclado de alquimista apresurado"] = {
444206,
},
["Vara de mezclado de alquimista paciente"] = {
444207,
},
["Rodillo de chef quemado"] = {
444208,
},
["Rodillo de chef con inscripciones"] = {
444209,
},
["Misiva algariana de la aurora"] = {
444210,
},
["Misiva algariana de la llama febril"] = {
444211,
},
["Misiva algariana del fuegolátigo"] = {
444212,
},
["Misiva algariana del armonioso"] = {
444213,
},
["Misiva algariana del incomparable"] = {
444214,
},
["Misiva algariana de la navaja"] = {
444215,
},
["Contrato: Asamblea de las Profundidades"] = {
444217,
454934,
454935,
454936,
},
["Contrato: Arathi de Santificación"] = {
444218,
454937,
454938,
454939,
},
["Contrato: Los Hilos Cortados"] = {
444219,
454940,
454941,
454942,
},
["Contrato: Consejo de Dornogal"] = {
444220,
454931,
454932,
454933,
},
["Tinta sombría"] = {
444221,
},
["Tinta cálida"] = {
444222,
},
["Tratado algariano de ingeniería"] = {
444223,
},
["Conversión: Ascensión"] = {
444224,
},
["Conversión: Vivacidad"] = {
444225,
},
["Conversión: Simbiosis"] = {
444226,
},
["Conversión: Resplandor"] = {
444227,
},
["Misiva algariana de inventiva"] = {
444229,
},
["Misiva algariana de ingenio"] = {
444230,
},
["Misiva algariana de multifabricación"] = {
444231,
},
["Misiva algariana de velocidad de fabricación"] = {
444232,
},
["Misiva algariana de sutileza"] = {
444233,
},
["Misiva algariana de percepción"] = {
444234,
},
["Misiva algariana de destreza"] = {
444235,
},
["Tratado algariano de desuello"] = {
444236,
},
["[DNT] Gahz'rilla Scenario Marker"] = {
444237,
},
["Ingredient A Visuals"] = {
444239,
1246523,
},
["Ingredient B Visuals"] = {
444240,
1246525,
},
["Ingredient C Visuals"] = {
444241,
1246526,
},
["Orbes astillantes"] = {
444256,
},
["Quelícera de behemoth infecto"] = {
444258,
},
["[DNT] Spider Eyes Scenario Marker"] = {
444262,
},
["Veneno digestivo"] = {
444264,
},
["Brújula de la familia Barbabronce"] = {
444265,
444266,
444312,
},
["[DNT] Desk Jump"] = {
444267,
444268,
},
["La voz de Azeroth"] = {
444270,
},
["Coágulo reptante"] = {
444271,
444282,
},
["Ping: First fog trace hit [DNT]"] = {
444272,
},
["Arma de fuego de prendelámparas"] = {
444274,
444277,
},
["Jeringuilla truculenta"] = {
444276,
452839,
},
["[DNT] Spider Eyes Credit Normal"] = {
444279,
444300,
},
["Kobold Carry Scrap [DNT]"] = {
444281,
},
["Teletransporte de robot"] = {
444283,
463322,
},
["Archivando recuerdos"] = {
444287,
},
["Dardo de telarañas"] = {
444288,
},
["Autoridad de señor de enjambre"] = {
444292,
},
["PushActionset Spawn Kobold Scrounger [DNT]"] = {
444295,
},
["Offers Sargerite [DNT]"] = {
444299,
},
["Bajar del hilo"] = {
444305,
},
["Vial de escarcha"] = {
444308,
},
["Vial de feromonas"] = {
444311,
},
["[DNT] Cancel Beckon Conversation + Despawn Clones + Send Event"] = {
444315,
},
["Desmotivado"] = {
444317,
},
["[DNT] Rummaging"] = {
444320,
},
["[DNT] Become Active"] = {
444321,
},
["Ceniza viviente"] = {
444322,
444323,
},
["Corazón tormentoso"] = {
444324,
444325,
444326,
444411,
},
["Veneno nerubiano"] = {
444330,
444331,
},
["[DNT] Cloud Farming Time"] = {
444334,
},
["[DNT] Check for Mount"] = {
444335,
},
["Medallón de competidor algariano"] = {
444336,
},
["Insignia de prontitud de competidor algariano"] = {
444337,
},
["Emblema de competidor algariano"] = {
444338,
},
["[DNT] Spawn Shadeling Event"] = {
444339,
},
["[DNT] Summon Shadeling Periodic Aura"] = {
444340,
},
["[DNT] Spider Eyes Credit Large"] = {
444342,
444343,
},
["[DNT] Spider Eyes Credit Small"] = {
444344,
444345,
},
["Detonar cristales de combustible"] = {
444348,
},
["Activación al morir"] = {
444350,
},
["Need Sparks of War [DNT]"] = {
444352,
1305834,
},
["Chispa de guerra"] = {
444353,
1305835,
},
["(DNT) Zen Pilgrimage"] = {
444357,
},
["Luz del Profeta"] = {
444358,
444361,
},
["[DNT] Unkillable"] = {
444359,
},
["Fuerza de los krokul"] = {
444360,
444362,
},
["[DNT] Apply Volatile Fuel Periodic"] = {
444365,
},
["(DNT) Ride Earthen Power Suit"] = {
444367,
444371,
},
["[DNT] Volatile Fuel Dummy"] = {
444369,
},
["Vigilia oscura"] = {
444374,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex (HCR)"] = {
444375,
449814,
},
["Hematemesis"] = {
444376,
1269127,
},
["[DNT] Alleria Defend Dive"] = {
444384,
},
["Cólera del orador"] = {
444408,
444438,
444442,
444446,
444451,
444452,
},
["Grant Kill Credit: Photo taken [DNT]"] = {
444412,
},
["Carga feroz"] = {
444415,
444421,
444422,
1214529,
1214530,
},
["Open Lock, Trigger Rummaging [DNT]"] = {
444417,
},
["Ciudadano favorecido"] = {
444428,
458170,
},
["DNT Flag tracker"] = {
444437,
457755,
457812,
457823,
457824,
457825,
457826,
1279795,
1280735,
1280744,
1285663,
},
["[DNT] Event"] = {
444440,
1223233,
1223237,
1230107,
1244598,
1246373,
1300075,
},
["[DNT] Say"] = {
444441,
463524,
1266963,
},
["[DNT] Pause Idle Animation"] = {
444443,
},
["(DNT) Cancel Summons"] = {
444450,
1224103,
1231359,
1232476,
},
["Credit"] = {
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
["Dragonblight - Champion's Call - Scenario Aura [DNT]"] = {
444459,
},
["Wave Spawn Blocker [DNT]"] = {
444472,
},
["Chirrido histérico"] = {
444473,
},
["[DNT] Fog teleport"] = {
444475,
},
["Salva Fuegoscuro"] = {
444479,
},
["Instintos bajo control"] = {
444483,
444487,
444720,
454214,
463192,
},
["[DNT] Quilboar Scenario Marker"] = {
444485,
},
["Tormenta ventosa"] = {
444486,
},
["Órgano corrosivo de aterracielos"] = {
444488,
},
["Marcado con ácido"] = {
444489,
},
["Hidroburbuja"] = {
444490,
},
["Aspiradora de zángano de miel"] = {
444491,
444657,
444729,
444730,
444745,
444753,
},
["Gula espumosa"] = {
444492,
445422,
445491,
445506,
445511,
445531,
445535,
445539,
445561,
445574,
445585,
445632,
445719,
445724,
445763,
445777,
445778,
445790,
445797,
445818,
445820,
445946,
445947,
445948,
445950,
445952,
454014,
458056,
460043,
462020,
},
["Un PNJ se une a grupo de jugador"] = {
444493,
},
["Invocar terrores"] = {
444497,
444712,
},
["Lince arathi"] = {
444498,
444499,
},
["Leer la invitación del visir"] = {
444500,
444501,
},
["Colapso de conducto"] = {
444502,
},
["Turbocarga Forjafuego"] = {
444503,
},
["Eyecciones de conducto"] = {
444504,
444506,
444507,
444510,
},
["Dispensando feromonas"] = {
444514,
},
["Stay a While [DNT]"] = {
444516,
1235106,
1240473,
1252763,
},
["Delayed Update Zone Auras and Phase Shift and Start Convo"] = {
444560,
444562,
444564,
},
["Llevar antorcha arathi"] = {
444572,
444630,
},
["Avivar la Llama"] = {
444609,
444610,
444611,
444612,
460838,
460871,
460872,
},
["Calidez de la Llama eterna"] = {
444614,
},
["[DNT] Science Magic"] = {
444615,
},
["Luz purificadora potenciada"] = {
444617,
444618,
444619,
},
["Arma antiaérea titánica - Misil"] = {
444620,
},
["Égida de salvación"] = {
444621,
444622,
444628,
444693,
445055,
},
["Symbiosis: Dummy Spell"] = {
444623,
},
["Vivacity: Dummy Spell"] = {
444627,
},
["Evolution: Dummy Spell"] = {
444629,
},
["Shine: Dummy Spell"] = {
444632,
},
["No-muerte"] = {
444633,
444634,
},
["Aura - PushActionset Spawn Kobold Scrounger [DNT]"] = {
444635,
},
["Descarga de plasma titánico"] = {
444638,
},
["Trigger aggro {DNT}"] = {
444639,
},
["Flechas infinitas"] = {
444640,
444641,
444645,
444648,
444684,
},
["[DNT] Flame Emergence"] = {
444642,
},
["Hierba lincera"] = {
444650,
},
["Discard Junk [DNT]"] = {
444660,
},
["Fragmentos cambiantes"] = {
444675,
},
["Pellejo de piedra"] = {
444683,
1214697,
},
["Velocidad trepidante"] = {
444685,
1217500,
},
["Salto fisurador"] = {
444688,
444692,
444701,
},
["[DNT] Cave Escaped Credit"] = {
444689,
},
["Combinar ofrendas"] = {
444691,
},
["Herida salvaje"] = {
444697,
444702,
444704,
458067,
},
["[DNT] Summon Rare"] = {
444699,
},
["Invocar muerte"] = {
444700,
},
["Invocar orbe titánico"] = {
444708,
444811,
},
["Descarga de orbe"] = {
444709,
444710,
444714,
},
["Transportando miel ígnea"] = {
444711,
},
["Movimiento de Dorn"] = {
444718,
},
["Remolcando Dorn"] = {
444721,
444725,
},
["[DNT] Cave Escort ongoing"] = {
444723,
444724,
},
["Cólera del templario"] = {
444728,
},
["Objective Completed [DNT]"] = {
444742,
444744,
444748,
444750,
},
["[PH] Summoning Eligibility"] = {
444749,
},
["Lanzamiento resbaladizo"] = {
444752,
444754,
},
["Cera burbujeante"] = {
444755,
448000,
448001,
},
["Ahora me ves..."] = {
444756,
},
["Conquista apocalíptica"] = {
444763,
},
["Dominio del asesino"] = {
444767,
},
["Muerte próxima"] = {
444769,
445606,
},
["Ímpetu mortal"] = {
444770,
445630,
},
["Hojas arrolladoras"] = {
444772,
},
["Seguimiento feroz"] = {
444773,
458689,
},
["Cosechar la tormenta"] = {
444775,
446005,
},
["Agilidad salvaje"] = {
444777,
},
["Ciclón implacable"] = {
444778,
},
["Malicia de asesino"] = {
444779,
},
["Idle .5 sec - Explode [DNT]"] = {
444782,
1257686,
},
["Imagen fantasmal"] = {
444784,
},
["Perca sangrienta"] = {
444785,
},
["Esturión cristalino"] = {
444786,
},
["Rodeo de bismuto"] = {
444787,
},
["Pececillo mordedor"] = {
444788,
},
["Ojoestelar susurrante"] = {
444789,
456158,
},
["Trucha branquidorada"] = {
444790,
},
["Pez arcoíris especular"] = {
444791,
},
["Leucisco holgazán"] = {
444792,
},
["Lucio de Dorn"] = {
444793,
},
["Buscapescadores rugiente"] = {
444794,
},
["Pez martillo de Arathor"] = {
444795,
456584,
456585,
},
["Perca enana"] = {
444796,
},
["Tiburón de arrabal kaheti"] = {
444797,
},
["Pezcascarón pálido"] = {
444798,
},
["Pintarroja sanguina"] = {
444799,
},
["Cuervo marino con pinchos"] = {
444800,
},
["Pez señuelo de la reina"] = {
444801,
},
["Pez demonio maldito"] = {
444802,
},
["Celacanto despierto"] = {
444803,
},
["[DNT] Cancel All Convos + Update Phase + Zone Auras"] = {
444818,
},
["Arathi Carry Crate (DEPRECATED)"] = {
444819,
},
["Trampa de la forestal oscura"] = {
444820,
444824,
1228135,
},
["[DNT] Power Crystals Scenario Marker"] = {
444821,
},
["Vitoreo terráneo"] = {
444822,
},
["Grabando recuerdo"] = {
444823,
445897,
445898,
449632,
},
["Barrera reactiva"] = {
444827,
},
["Invocaciones de la reina"] = {
444829,
444833,
444907,
444908,
444910,
444911,
444940,
444965,
445037,
445045,
445047,
445049,
445050,
455288,
},
["Invocar vigía perdido"] = {
444830,
},
["Invocar presagista olvidado"] = {
444835,
},
["[DNT] Abandon Lamplighter's Duty"] = {
444837,
444838,
465149,
},
["[DNT] Abandon 2A or 2B"] = {
444839,
},
["Conducto ígneo"] = {
444843,
},
["Pulmones ampliados"] = {
444845,
},
["Demon Visual [DNT]"] = {
444847,
},
["Flame Visual [DNT]"] = {
444848,
},
["[DNT] Lightning Bolt - Target Lock - Cone - A1"] = {
444897,
},
["[DNT] Lightning Bolt - Target Lock - Aura"] = {
444898,
},
["[DNT] Flak Bunny Aura"] = {
444900,
},
["<DNT> Cover"] = {
444902,
445519,
1300062,
1300499,
1311618,
1311622,
1311624,
1311626,
},
["Bendición de la Llama"] = {
444912,
444914,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Poder de pilón"] = {
444924,
},
["Acción evasiva"] = {
444926,
444929,
},
["Dragonblight - Jaraxxus - Scenario Aura [DNT]"] = {
444930,
},
["Asalto implacable"] = {
444931,
},
["Disfraz de bicho impecable"] = {
444933,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone -12db"] = {
444934,
},
["Plantando bandera"] = {
444937,
},
["Ampollas especializadas"] = {
444939,
},
["[DNT] Bug Disguise - Flappy"] = {
444942,
},
["Trituración con garfas"] = {
444944,
470383,
1216056,
1295274,
},
["Restauración de cristal"] = {
444945,
},
["[DNT] Bug Disguise - Sturdy"] = {
444948,
},
["Cosecha de cristales"] = {
444952,
},
["Precipicio de la locura"] = {
444954,
444977,
444982,
444983,
1287686,
1290736,
},
["Red de maestro de espías"] = {
444958,
444959,
},
["Ira del archimago"] = {
444968,
},
["Competencia certera"] = {
444974,
444976,
444981,
},
["Ataque preventivo"] = {
444979,
444997,
},
["[DNT] Pheromone Cloud"] = {
444984,
444989,
444990,
},
["Bocado venenoso"] = {
444985,
1278987,
1295940,
},
["Enseñanzas de Fríoarcano"] = {
444986,
458411,
460568,
471742,
},
["[DNT] Web Rim Ring"] = {
444993,
},
["Priory Chest Spawn Ping [DNT]"] = {
444994,
},
["Tótem emergente"] = {
444995,
455593,
455630,
456356,
456359,
458600,
1221347,
1221348,
},
["Exoesqueleto tóxico"] = {
444998,
445015,
},
["<DNT> In Aegwynn's Chamber"] = {
444999,
},
["Ser pútrido"] = {
445001,
445005,
},
["Victoria en la oscuridad profunda"] = {
445002,
445003,
},
["<DNT> Start Conversation"] = {
445004,
445520,
445873,
471840,
1226931,
},
["PvP War Mode Event Chest [DNT]"] = {
445007,
},
["[DNT] Run Script"] = {
445012,
463430,
},
["Porra del recuerdo"] = {
445018,
445057,
445058,
},
["Victoria fúngica"] = {
445020,
445139,
445156,
},
["Detonación de la nada"] = {
445021,
445915,
461478,
},
["[DND]Kill Credit"] = {
445022,
},
["Torbellino de elementos"] = {
445024,
453399,
453400,
453403,
453404,
},
["Rebote totémico"] = {
445025,
458269,
458270,
},
["Tótems descomunales"] = {
445026,
458016,
},
["Regreso presto"] = {
445027,
457676,
457678,
457679,
457680,
},
["Dominio de la imbuición"] = {
445028,
},
["Núcleo de amplificación"] = {
445029,
456369,
},
["Barrera de viento"] = {
445031,
457387,
457390,
},
["Condensador de pulso"] = {
445032,
},
["Imbuiciones de apoyo"] = {
445033,
},
["Tótems vivaces"] = {
445034,
458101,
458221,
461242,
467306,
},
["Quiebracorriente"] = {
445035,
},
["Coordinación totémica"] = {
445036,
},
["Lean Anim [DNT]"] = {
445044,
},
["Esencia del acólito"] = {
445051,
445079,
445129,
445152,
445161,
445162,
445164,
445177,
445208,
451848,
},
["[DNT] Lazy Peons Scenario Marker"] = {
445056,
},
["Invocar niña misteriosa"] = {
445059,
445061,
},
["Quitando chatarra"] = {
445060,
},
["[DNT] Waxy Goo Aura"] = {
445062,
},
["Fighter Ping [DNT]"] = {
445063,
450775,
450970,
450996,
451013,
},
["Cementerio de Dragones - Aura de gesta de Thorim"] = {
445064,
},
["Huevo volátil de Ovi'nax"] = {
445066,
},
["Wax-coated [DNT]"] = {
445072,
},
["Moldear la llama"] = {
445074,
445075,
445134,
},
["Brocheta de filete"] = {
445082,
},
["Estofado sencillo"] = {
445083,
},
["Bistec sin condimentar"] = {
445084,
},
["Micoflor asada"] = {
445085,
},
["Micoflor a la sartén"] = {
445086,
},
["Chili de Santificación"] = {
445087,
},
["Kebab de la Vía del Núcleo"] = {
445088,
},
["Filete de destello ígneo"] = {
445089,
},
["Carne con patatas"] = {
445090,
},
["Plato contundente"] = {
445091,
},
["Albóndigas agridulces"] = {
445092,
},
["Cecina tierna del ocaso"] = {
445093,
},
["Bocaditos cítricos"] = {
445094,
},
["Palitos de pescado picantes"] = {
445095,
},
["Filete confitado con jengibre"] = {
445096,
},
["Viejo lobo de mar"] = {
445097,
},
["Hamburguesa de Aleta Profunda"] = {
445098,
},
["Sopa agripicante"] = {
445099,
},
["Especial de sushi"] = {
445100,
457302,
},
["Pescado con patatas fritas"] = {
445101,
},
["Marisco a la sal"] = {
445102,
},
["Solomillos marinados"] = {
445103,
},
["Asado a la miel crepitante"] = {
445104,
},
["Risotto de micoflor"] = {
445105,
},
["Pimientos de cueva rellenos"] = {
445106,
},
["Delicia del pescador"] = {
445107,
},
["Abundancia de Beledar"] = {
445108,
},
["Despedida de la emperatriz"] = {
445109,
},
["Tabla de bufón"] = {
445110,
},
["Provisiones de forastero"] = {
445111,
},
["Festín del día divino"] = {
445112,
457283,
},
["Festín de la mascarada de medianoche"] = {
445113,
457285,
},
["Estofado de ropa vieja"] = {
445115,
455960,
},
["Pescadito con patatitas"] = {
445116,
457301,
},
["Micoflor troceada"] = {
445117,
},
["Porción de carne"] = {
445118,
},
["Carne especiada"] = {
445119,
},
["Comida suculenta"] = {
445120,
1226167,
},
["Lanza de magma"] = {
445122,
},
["Mordisco flameante"] = {
445125,
},
["Filete fresco"] = {
445127,
},
["Exoesqueleto ígneo"] = {
445130,
445133,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile - 1 (RPS)"] = {
445137,
},
["(DNT) Rubble Explosion"] = {
445140,
},
["Kill Credit: Sturdy Disguise Chosen [DNT]"] = {
445141,
},
["Kill Credit: Spiky Disguise Chosen [DNT]"] = {
445142,
},
["Kill Credit: Flappy Disguise Chosen [DNT]"] = {
445143,
},
["[DNT] Clear Disguise Tracking Quests"] = {
445144,
},
["Carga de demolición arathi"] = {
445145,
445165,
446015,
},
["Pulverizador de feromonas"] = {
445146,
},
["[DNT] EAB Spot"] = {
445147,
},
["[DNT] Crawling Brawl"] = {
445150,
445224,
445225,
},
["[DNT] Credit Timer"] = {
445157,
448407,
459333,
463966,
1248189,
1264963,
},
["[DNT]4.0 Dungeon - Grim Batol - General Umbriss Cosmetic Visual - ML"] = {
445160,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile FX"] = {
445166,
},
["[DNT] Cute Animals Scenario Marker"] = {
445167,
},
["Victoria a la luz de las velas"] = {
445169,
445179,
},
["[DNT] Kill Credit: Speak to Nebb"] = {
445172,
},
["Horror manifiesto"] = {
445174,
445197,
},
["[DNT] Bug Disguise Area Aura"] = {
445175,
},
["Paseo astral"] = {
445176,
},
["Camorra reptante"] = {
445180,
454488,
454489,
},
["Aparición de fuego"] = {
445186,
},
["Salva prendemechas"] = {
445191,
445195,
},
["[DNT] Maintain Scrit Summon"] = {
445196,
},
["Arsenal infinito de Sikran"] = {
445203,
447970,
},
["Aguijonero fundente"] = {
445205,
445213,
},
["Picadura agostadora"] = {
445217,
445218,
},
["(DNT) Kill Credit: Rubble Destroyed"] = {
445219,
},
["[DNT]Boss spawn Fire ball"] = {
445221,
445226,
},
["(DNT) Throwing Coal"] = {
445228,
},
["[DNT] Teleport VFX"] = {
445229,
448016,
},
["Chest Spawn Ping [DNT]"] = {
445231,
445232,
445233,
},
["[DNT] Summon Brawl"] = {
445234,
445241,
445243,
},
["Picadura estática"] = {
445236,
},
["Irrupción resonante"] = {
445237,
445238,
445239,
445242,
445244,
445250,
},
["Dando paladas de carbón"] = {
445240,
},
["Tromba de bellotas viles"] = {
445245,
445254,
445258,
},
["Montura de carnero"] = {
445246,
},
["¡Explosión de agua!"] = {
445248,
},
["Pistola de agua extrema B.L."] = {
445249,
},
["Mordedora desgarradora"] = {
445251,
1270873,
1281713,
},
["Recuerdo del Alma-mundo"] = {
445256,
461913,
461941,
},
["Ídolo de punta de flecha de porcelana"] = {
445259,
445260,
446839,
458441,
458442,
458443,
458445,
458446,
458447,
458448,
458449,
458450,
},
["Senda de la fundición corrupta"] = {
445269,
},
["Lanza lumínica de Faerin"] = {
445271,
},
["[DNT]Flag Pixy Defeated"] = {
445274,
},
["[DNT] Open Web Barrier"] = {
445277,
},
["Lanzallamas de vela"] = {
445293,
},
["[DNT] Cancel All Conversations"] = {
445294,
464253,
},
["[DNT] Screen Smoke and Fire"] = {
445295,
},
["[DNT] Marker Aura - Dustwallow Marsh"] = {
445300,
},
["Aura de caja de yesca"] = {
445301,
},
["[DNT] Candle Credit"] = {
445302,
},
["Ola de choque despiadada"] = {
445304,
445305,
},
["¡Empapado extremo!"] = {
445306,
},
["Corte de pinzas"] = {
445311,
},
["(DNT) Autopilot Return"] = {
445316,
},
["Furia de jinete de la tormenta"] = {
445317,
449095,
449096,
449097,
449099,
},
["Aceite de la gracia de Beledar"] = {
445318,
451925,
451926,
451927,
451928,
451932,
451933,
},
["Encantamiento alegre - Orco"] = {
445319,
1236477,
},
["Celeridad radiante"] = {
445320,
},
["Fuerza de Juramentado"] = {
445321,
},
["Intelecto del consejo"] = {
445322,
449436,
449437,
449438,
},
["Vara de piedra nula con runas"] = {
445323,
462040,
},
["Varita de madera de lanza encantada"] = {
445324,
},
["Cántico de parasitar armado"] = {
445325,
},
["Encantamiento alegre - Trol"] = {
445326,
1236480,
},
["Adorno ilusorio: Cristal"] = {
445327,
463679,
},
["Sutileza algariana"] = {
445328,
},
["Encantamiento alegre - Vulpera"] = {
445329,
1236483,
},
["Cántico de velocidad armada"] = {
445330,
},
["Autoridad del aire"] = {
445331,
448830,
448831,
448832,
448833,
448834,
},
["Encantamiento alegre - Goblin"] = {
445332,
1236468,
},
["Resplandor cristalino"] = {
445333,
},
["Cántico de evasión armada"] = {
445334,
},
["Marcha de la caballería"] = {
445335,
449433,
449434,
449435,
},
["Autoridad de tormentas"] = {
445336,
449018,
449019,
449020,
449022,
449023,
449024,
},
["Adorno ilusorio: Sombra"] = {
445337,
463678,
},
["Aceite de maná algariano"] = {
445338,
451869,
451873,
451874,
},
["Autoridad de poder radiante"] = {
445339,
448623,
448710,
448714,
448716,
448730,
448744,
},
["Versatilidad brillante"] = {
445340,
},
["Autoridad de las profundidades"] = {
445341,
449218,
449221,
449222,
449223,
},
["Encantamiento alegre - Kul Tiras"] = {
445342,
1236471,
},
["Encantamiento alegre - Draenei forjado por la Luz"] = {
445343,
1236472,
},
["Arrullo de evasión sedosa"] = {
445344,
},
["Encantamiento alegre - Trol Zandalari"] = {
445345,
1236485,
},
["Aceite de toxinas profundas"] = {
445346,
451882,
451901,
451902,
451904,
451905,
451909,
451910,
451911,
451912,
},
["Blasón de la Presagista con runas encantado"] = {
445347,
},
["Arrullo de parasitar sedoso"] = {
445348,
},
["Versatilidad radiante"] = {
445349,
},
["Encantamiento alegre - No-muerto"] = {
445350,
1236481,
},
["Tenacidad de juramentado"] = {
445351,
449116,
449117,
449118,
449120,
},
["Encantamiento alegre - Humano"] = {
445352,
1236470,
},
["Agilidad de jinete de la tormenta"] = {
445353,
},
["Blasón de la Presagista dorado encantado"] = {
445354,
},
["Cetro de magia radiante"] = {
445355,
},
["Encantamiento alegre - Elfo del Vacío"] = {
445356,
1236482,
},
["Encantamiento alegre - Mecagnomo"] = {
445357,
1236474,
},
["Golpe crítico brillante"] = {
445358,
},
["Maestría maldita"] = {
445359,
448331,
448332,
448333,
},
["Adorno ilusorio: Runas"] = {
445360,
463677,
},
["Vara de bismuto con runas"] = {
445361,
},
["Encantamiento alegre - Gnomo"] = {
445362,
1236467,
},
["Encantamiento alegre - Elfo de la noche"] = {
445363,
1236475,
},
["Destreza algariana"] = {
445364,
},
["Encantamiento alegre - Pandaren"] = {
445365,
1236478,
},
["Encantamiento alegre - Tauren"] = {
445366,
1236479,
},
["Encantamiento alegre - Elfo de sangre"] = {
445367,
1236461,
},
["Marcha del explorador"] = {
445368,
},
["Atacar a Ctar'nis"] = {
445369,
},
["Encantamiento alegre - Orco Mag'har"] = {
445370,
1236473,
},
["Polvo de espejo"] = {
445371,
},
["Vara de colmilloférreo con runas"] = {
445372,
},
["Arrullo de velocidad sedosa"] = {
445373,
},
["Arrullo de parasitar armado"] = {
445374,
},
["Maestría radiante"] = {
445375,
},
["Arrullo de velocidad armada"] = {
445376,
},
["Encantamiento alegre - Tauren Monte Alto"] = {
445377,
1236469,
},
["Inventiva algariana"] = {
445378,
},
["Astucia del consejo"] = {
445379,
449055,
449056,
449059,
449088,
},
["Percepción algariana"] = {
445380,
},
["Maestría brillante"] = {
445381,
},
["Encantamento alegre - Terráneo"] = {
445382,
},
["Versatilidad maldita"] = {
445383,
448326,
448327,
448328,
},
["Celeridad brillante"] = {
445384,
455488,
},
["Arte vinculado a la piedra"] = {
445385,
449111,
449112,
449113,
449114,
},
["Cántico de gracia alada"] = {
445386,
449735,
449736,
449737,
},
["Golpe crítico radiante"] = {
445387,
},
["Celeridad maldita"] = {
445388,
448334,
448335,
448336,
},
["Cántico de rapidez enterradora"] = {
445389,
449743,
449744,
449752,
},
["Encantamiento alegre - Nocheterna"] = {
445390,
1236476,
},
["Encantamiento alegre - Draenei"] = {
445391,
1236465,
},
["Arrullo de evasión armada"] = {
445392,
},
["Cántico de colmillos parasitarios"] = {
445393,
449739,
449740,
449741,
},
["Golpe crítico maldito"] = {
445394,
448337,
448338,
448339,
},
["Concentrado de concentración"] = {
445395,
},
["Marcha del defensor"] = {
445396,
},
["Encantamiento alegre - Huargen"] = {
445397,
1236484,
},
["Ingenio algariano"] = {
445398,
},
["Blasón de la Presagista desgastado encantado"] = {
445399,
},
["Encantamiento alegre - Enano Hierro Negro"] = {
445400,
1236463,
},
["Adorno ilusorio: Resplandor"] = {
445401,
463680,
},
["Encantamiento alegre - Enano"] = {
445402,
1236466,
},
["Autoridad de resolución fiera"] = {
445403,
449209,
449210,
449211,
449212,
449213,
},
["¡As de la pistola de agua extrema!"] = {
445408,
},
["Alaridos estridentes"] = {
445410,
445413,
},
["Senda del buque insignia arathi"] = {
445414,
},
["Senda de la ascensión nerubiana"] = {
445416,
},
["Senda de la ciudad en ruinas"] = {
445417,
},
["Senda del puerto bajo asedio"] = {
445418,
464256,
},
["Invocar alaestridentes"] = {
445421,
445425,
445524,
445583,
},
["Vacío hambriento de Alleria"] = {
445423,
},
["Senda de la fortaleza crepuscular"] = {
445424,
},
["[DNT] Dread in the Den - Escape Aura"] = {
445427,
},
["Floritura sureki"] = {
445434,
},
["Senda del lagar llameante"] = {
445440,
},
["Senda de las velas de amparo"] = {
445441,
},
["Senda de los jinetes de la tormenta caídos"] = {
445443,
},
["Senda de la veneración de la Luz"] = {
445444,
},
["Encantamiento de prueba - MM"] = {
445445,
},
["Excavador quitinoso"] = {
445450,
},
["[DNT] Berrund Summon Maintain"] = {
445469,
},
["Telaraña de suspensión"] = {
445470,
445865,
459512,
464917,
},
["[DNT] Summon: Berrund"] = {
445471,
},
["Throw Rubble [DNT]"] = {
445473,
},
["Tromba sureki"] = {
445475,
},
["[DNT] Stop Berrund"] = {
445476,
},
["Néctar cinéreo"] = {
445479,
456574,
},
["Energizante"] = {
445480,
456575,
462148,
},
["Batido de avalancha"] = {
445482,
456413,
462176,
},
["Dulce pegajoso"] = {
445483,
456577,
},
["Barrita de cera derretida"] = {
445484,
456363,
},
["[DNT] Start Berrund"] = {
445485,
},
["Prole de arácnido"] = {
445486,
},
["Tejeraña nerubiana"] = {
445487,
},
["Malarañita"] = {
445488,
},
["Brincador de musgo"] = {
445493,
},
["[DNT] Blood Shader"] = {
445499,
},
["[DNT] Crawling Brawl Protection"] = {
445500,
},
["[DNT] Maintain Summon - Lisky"] = {
445502,
},
["Maintain Summon - Lisky [DNT]"] = {
445503,
},
["Cementerio de Dragones - Aura de gesta de ranas"] = {
445512,
},
["[DNT] Despawn Summons"] = {
445515,
1263413,
},
["Barrica de demolición arathi"] = {
445516,
},
["Generic Cart Explode Despawn [DNT]"] = {
445521,
445562,
445568,
},
["[DNT] Finale Client Scene - Alleria Ability Kill Credit"] = {
445526,
},
["[DNT] Quest Accept Bundle"] = {
445529,
},
["Ping Zirix [DNT]"] = {
445533,
},
["Swarm Visuals [DNT]"] = {
445536,
},
["Retador"] = {
445538,
},
["Cancelar todos los resaltados"] = {
445546,
},
["Shake [DNT]"] = {
445547,
},
["Ajustando defensas"] = {
445549,
},
["Incubación suspendida"] = {
445560,
},
["Delayed Shake [DNT]"] = {
445564,
},
["Añublo insólito"] = {
445570,
},
["Martillo omega"] = {
445572,
445576,
},
["Enjambre frenético"] = {
445577,
},
["Golpe de asesino"] = {
445579,
},
["[DNT] Void Arrow Patch"] = {
445580,
},
["Eliminación de basura"] = {
445586,
445590,
445596,
445604,
445612,
446290,
446302,
446323,
},
["[DNT] Carrying Keg"] = {
445587,
},
["[DNT] Play Scene ZKR"] = {
445588,
},
["Forjahechizos aberrante"] = {
445593,
445619,
452030,
452037,
452057,
452059,
452060,
452061,
452062,
452063,
452064,
452065,
452066,
452067,
452068,
452069,
452070,
452071,
452072,
452073,
},
["[DNT] Webbed"] = {
445599,
},
["Light Maintain Aura - Nisa Cindersteel"] = {
445600,
1223719,
},
["¡Liberación!"] = {
445601,
445602,
453357,
453358,
462624,
462633,
},
["Actualizar apariencia de capa"] = {
445605,
445607,
445608,
445609,
445610,
445611,
445613,
445614,
445615,
445617,
445618,
445620,
445634,
445635,
445636,
445637,
445638,
445639,
445640,
445641,
445642,
445643,
445644,
445645,
445646,
445647,
445648,
445649,
445650,
445651,
445652,
445653,
445654,
445655,
445656,
445657,
445658,
445659,
445660,
445661,
445662,
445663,
445664,
445665,
445666,
445667,
445668,
445670,
445671,
445672,
445673,
445674,
445675,
445676,
445677,
445678,
},
["[DNT] Clear Auras"] = {
445616,
1251808,
1284517,
1330881,
},
["Hilos de gula"] = {
445621,
445623,
},
["Precisión titánica"] = {
445625,
},
["[DNT] Despawn Nebb Guardian"] = {
445626,
},
["[DNT] Cleanup Auras"] = {
445627,
},
["Modificadores de sanador"] = {
445633,
1266070,
},
["[DNT] Alpha Complete"] = {
445679,
},
["Oblivion Wave - (Reuse)"] = {
445680,
445681,
445682,
},
["Sparring Aura: AttackUnarmed/CombatWound [DNT]"] = {
445692,
},
["[DNT] Throwing Junk Aura"] = {
445694,
},
["Summon Effect [DNT]"] = {
445697,
},
["<DNT> Area Trigger"] = {
445709,
445712,
445713,
463669,
},
["Aflojando"] = {
445711,
},
["Martillo de magma"] = {
445718,
},
["Eco radiante"] = {
445722,
450146,
450147,
450372,
450377,
450382,
450386,
450388,
450390,
450392,
},
["5 llaves de acorde radiante"] = {
445726,
},
["Desafío de acorde radiante"] = {
445727,
},
["[DNT] Spider Guardian Summon"] = {
445733,
},
["[DNT] Spider Guardian Summon Maintain"] = {
445734,
},
["Vómito gaseoso"] = {
445764,
},
["Aura de acechador"] = {
445767,
},
["Saliendo rana"] = {
445769,
},
["Oleada de burbujas"] = {
445771,
445772,
445776,
470590,
},
["Frenesí vapuleador"] = {
445774,
445805,
},
["Beso arriesgado"] = {
445784,
},
["[DNT] Hallowfall - Hidden Sound Aura"] = {
445786,
},
["[DNT] Caught by Candlefly"] = {
445787,
},
["[DNT] Scenario Reset Auras"] = {
445789,
},
["Despawn Trapper [DNT]"] = {
445792,
},
["Esencia destrozada - Ingenio"] = {
445802,
1239983,
},
["Pollo arathi"] = {
445803,
},
["Salto colmilludo"] = {
445804,
445807,
445808,
445810,
445829,
451792,
451793,
},
["Golpes babosos"] = {
445806,
},
["Invocar un puñofuerte trinchamundos"] = {
445814,
},
["Pollo de la pradera"] = {
445815,
},
["Tiberius"] = {
445823,
},
["Impacto de Nube de polvo (gigante)"] = {
445825,
},
["Vainilla"] = {
445826,
},
["Cementerio de Dragones - Señalar lanzamiento de emoción"] = {
445827,
},
["Argos"] = {
445828,
},
["[DNT] Send Event + Despawn"] = {
445831,
469287,
},
["Acumulación alquímica"] = {
445833,
445844,
},
["Ilusión ahogada"] = {
445834,
445840,
445854,
},
["Consecuencia alquímica"] = {
445835,
},
["Invocar un lomorrecio trinchamundos"] = {
445842,
},
["Invocar un sabio trinchamundos"] = {
445843,
},
["[DNT] Start Convo 1"] = {
445845,
},
["[DNT] Start Convo 2 Faerin"] = {
445847,
},
["[DNT] Start Convo 3 Alleria"] = {
445848,
},
["[DNT] Start Convo 4 End"] = {
445849,
},
["Ilusiones ahogadas"] = {
445851,
445860,
},
["Esencia destrozada - Inventiva"] = {
445852,
1239986,
},
["Abandonar La Venganza"] = {
445855,
},
["Summon Spider [DNT]"] = {
445856,
},
["Esencia destrozada - Multifabricación"] = {
445857,
1239984,
},
["Sinfonía de la experta en enjambres"] = {
445858,
},
["[DNT] Shine On"] = {
445859,
},
["[DNT]Stomp Barrage"] = {
445862,
445863,
},
["Armonía oscura"] = {
445866,
},
["[DNT]Beam"] = {
445869,
},
["Pistola de agua extrema P.K."] = {
445874,
},
["Vapor espumoso"] = {
445877,
445880,
460354,
463215,
},
["Precio oscuro"] = {
445878,
},
["Transformación de doncella del Lago Fresno"] = {
445881,
},
["Manitas mugrientas"] = {
445882,
445885,
},
["Surtidor de humo de Cutri"] = {
445884,
445893,
450865,
},
["Invocar un capitán trinchamundos"] = {
445887,
},
["Invocar a la comandante Artrude"] = {
445899,
},
["<DNT> Fog Test"] = {
445900,
},
["Soltar cuchillo"] = {
445906,
},
["Pistola de agua extrema P.R."] = {
445919,
},
["Putrefacción abisal"] = {
445920,
445921,
453345,
},
["Pistola de agua extrema Y.L."] = {
445924,
},
["Selector de pistolas de agua extremas"] = {
445930,
},
["Emboscada del Vacío"] = {
445932,
445933,
446041,
446043,
1234018,
},
["Veneno desgarracorazones"] = {
445935,
},
["Escaparate de pistolas de agua extremas"] = {
445938,
},
["Racha de asesinatos"] = {
445943,
462139,
1230153,
1230916,
},
["Instintos dracónicos"] = {
445958,
445959,
},
["Acelerar gestación"] = {
445962,
445963,
446641,
},
["Indumentaria: Atuendo de jinete de la tormenta profundo"] = {
445965,
},
["Indumentaria: Atuendo de jinete de la tormenta enloquecido"] = {
445966,
},
["Indumentaria: Atuendo de jinete de la tormenta campeón"] = {
445967,
},
["Indumentaria: Atuendo de jinete de la tormenta chispeante"] = {
445968,
},
["Indumentaria: Atuendo de jinete de la tormenta brillante"] = {
445969,
},
["Indumentaria: Atuendo de jinete de la tormenta electrizante"] = {
445970,
},
["[DNT] Collect Stormrider Color Variants - Normal"] = {
445971,
},
["[DNT] Collect Stormrider Color Variants - Mythic"] = {
445972,
},
["Infestación de ácaros"] = {
445973,
446111,
},
["Surtidor de humo"] = {
445977,
445978,
445979,
450624,
450673,
454602,
},
["Antorcha chisporroteante"] = {
445981,
},
["Antorcha casi apagada"] = {
445982,
},
["Arsenal: martillos de tormenta oscuros de jinete de la tormenta"] = {
445983,
},
["Conversation Aura - Sitting: Talk Only [DNT]"] = {
445986,
},
["Forgotten Shadecaster"] = {
445989,
445997,
446014,
},
["Arsenal: martillos de tormenta de bronce de jinete de la tormenta"] = {
445990,
},
["Bonus de experiencia"] = {
445991,
445993,
452720,
452721,
452722,
452723,
452724,
452725,
463056,
1228143,
},
["Arsenal: martillos de tormenta de plata de jinete de la tormenta"] = {
445992,
},
["Alebrilla santificada"] = {
446004,
},
["[DNT] Scrit Returns to Camp"] = {
446007,
},
["Ilusión: Corrupción del sha"] = {
446009,
1251395,
},
["[DNT] Phase Transition Effect"] = {
446010,
1224844,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone - Inverse Crusher"] = {
446011,
},
["Esencia marcada"] = {
446012,
},
["Fénix augusto"] = {
446017,
},
["Perturbación de cenizamiel"] = {
446020,
446028,
},
["Dragón del emperador astral"] = {
446022,
},
["Bolsa triunfal de blasones de la Presagista tallados"] = {
446023,
},
["[DNT] Q06 Accept Conversation"] = {
446025,
},
["Oop'lajax"] = {
446027,
},
["Sepíido berenjena"] = {
446030,
},
["Saltarín de pantano sombrío"] = {
446031,
},
["Sostener martillo de tormenta"] = {
446033,
446063,
},
["Faltriquera de celebración de blasones de la Presagista con runas"] = {
446038,
},
["Mininevera goblin"] = {
446042,
450189,
},
["Cúmulo glorioso de blasones de la Presagista dorados"] = {
446045,
},
["Hilador"] = {
446046,
},
["Anub'Rebonito"] = {
446047,
},
["Redecillas"] = {
446048,
},
["Picamordisco"] = {
446049,
},
["Sepíido verdeante"] = {
446050,
},
["Expulsión de lava"] = {
446051,
447257,
},
["Dirigible de explorador de profundidades"] = {
446052,
455563,
},
["Moquito cáustico"] = {
446055,
},
["Moquito sombrío"] = {
446057,
},
["Moco de retoño del Vacío"] = {
446058,
},
["Transmutagen tembloroso"] = {
446059,
},
["[DNT] Attack Me Aura"] = {
446061,
446062,
446116,
446118,
},
["[DNT] Skitterling Sitting & Eating Leech"] = {
446082,
},
["[DNT] Play Scene and timer"] = {
446083,
472978,
},
["Remate brutal"] = {
446085,
446918,
},
["[DNT] Awaken Golem"] = {
446110,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Trigger Stay a While (RPS)"] = {
446112,
},
["<DNT> Citizen of Dalaran"] = {
446114,
},
["Garrapata de sangre vil"] = {
446115,
},
["Garrapata de sangre frenética"] = {
446119,
},
["Mono de múrloc abrazaleta verde"] = {
446137,
},
["[DNT]Cancel Husband Nerubian Summon - DEMON CREATOR"] = {
446149,
},
["Mono de múrloc abrazaleta morado"] = {
446151,
},
["[DNT] Wenren Helped 2 Kill Credit"] = {
446152,
},
["Filomolar triturador"] = {
446154,
},
["(DNT) Nerubian Taxi to Dornogal"] = {
446161,
},
["[DNT]Cast Klaskin Summons Aura and Helping Klaskin"] = {
446175,
},
["Nivel 7"] = {
446178,
448929,
1260960,
1260961,
},
["Nivel 8"] = {
446180,
448930,
1260963,
1260965,
},
["Nivel 9"] = {
446181,
448931,
1260967,
1260968,
},
["Nivel 10"] = {
446182,
448932,
1260970,
1260971,
},
["Hebras Desgarradas"] = {
446184,
},
["[DNT] Threat Ping"] = {
446206,
1260601,
},
["Detección de anomalías"] = {
446208,
},
["Transmisor traicionero"] = {
446209,
},
["Course Debug"] = {
446211,
},
["[DNT] Kill Credit: Readying Interact"] = {
446216,
},
["[DNT] Bubbles"] = {
446218,
},
["Largo camino, ojos cansados"] = {
446223,
},
["(DNT) Teleport to Dornogal"] = {
446225,
},
["(DNT) Nerubian Taxi to Dornogal (MA)"] = {
446227,
},
["Distracción carroñera"] = {
446235,
},
["[DNT] Test Deadmines"] = {
446241,
},
["Conservar poder"] = {
446245,
},
["Caracol musgoso"] = {
446247,
446248,
},
["Masa consuntora"] = {
446249,
446251,
446329,
464621,
464624,
},
["Caracol marino musgoso"] = {
446250,
},
["Influencia de Beledar"] = {
446257,
446549,
452526,
452529,
},
["First Aid, Healing [DNT]"] = {
446259,
1315661,
},
["Arachnophobia Face Hider [DNT]"] = {
446262,
},
["[DNT] Berrund Stopped"] = {
446276,
},
["[DNT] Throw Glow Dust"] = {
446279,
},
["Nivel 11"] = {
446280,
448933,
472931,
1226371,
1260973,
1260975,
1313197,
},
["Galan's Edict"] = {
446283,
},
["10FX - Weapon Enchant - Sha - All Weapons"] = {
446284,
},
["Robosirviente terráneo"] = {
446291,
},
["Pólipos marfunda"] = {
446300,
446306,
446307,
446309,
446321,
},
["Descarga de tentáculos"] = {
446304,
},
["Cieno"] = {
446308,
},
["[DNT] Player Control - Aura - Disable Auto Attack"] = {
446318,
},
["[DNT] Player Control - Aura - Set Stats"] = {
446320,
},
["Titan Console"] = {
446324,
},
["Tormenta de plumas"] = {
446325,
},
["Turn In Convo [DNT]"] = {
446330,
},
["[DNT] Flyer Carrying Box"] = {
446331,
},
["Scrit Follower Summon 2 [DNT]"] = {
446333,
},
["Stone of The Unbound"] = {
446337,
},
["North Watcher"] = {
446340,
},
["[DNT] Light Nova Cosmetic"] = {
446341,
},
["Suero volátil"] = {
446342,
452816,
},
["South Watcher"] = {
446343,
},
["Claridad profunda"] = {
446345,
},
["Bolsa de blasones de la Presagista tallados"] = {
446346,
446407,
},
["Una calavera en una señal"] = {
446350,
},
["Erupción de telaraña"] = {
446351,
},
["Trituraolas relajado de Kezan"] = {
446352,
},
["Collapsed Tunnel"] = {
446353,
},
["Pira de sacrificios"] = {
446359,
446368,
446379,
1218149,
1225788,
1225816,
},
["[DNT] Camp Area Aura"] = {
446370,
},
["Submerged Sign"] = {
446371,
},
["Wax-Drenched Sign"] = {
446377,
},
["Worn-Down Sign"] = {
446380,
},
["[DNT] Toxic Fumes Proximity Warning"] = {
446381,
},
["[DNT] Kill cred for profession talk"] = {
446399,
},
["Protocolo de cortafuegos"] = {
446401,
},
["Chispa llameante de Beledar"] = {
446402,
},
["Llama del sacrificio"] = {
446403,
},
["<DNT> Dust"] = {
446411,
1295181,
},
["Dummy Area Aura"] = {
446412,
},
["Luminiscencia de veliérnaga"] = {
446413,
},
["<DNT> Impact"] = {
446414,
1295183,
},
["Secreción de sacarosa"] = {
446416,
446418,
446424,
446445,
446453,
},
["Destructible Explode (DNT)"] = {
446417,
},
["[DNT] Attack Ping"] = {
446421,
446443,
460784,
},
["Presa babeante"] = {
446422,
446425,
446760,
446765,
},
["Last Flight of The Soundness"] = {
446423,
},
["Cría de brincador infestador"] = {
446426,
446432,
446433,
},
["[DNT] Lisky Whistle 01 - Button"] = {
446428,
446600,
},
["Worn-Down Journal"] = {
446429,
},
["Volver a llamar a Lisky"] = {
446431,
},
["Pelines"] = {
446435,
},
["Cosmetic - Chain Lightning (single)"] = {
446436,
},
["<DNT> Abandon"] = {
446437,
446441,
446442,
},
["Saltarón"] = {
446438,
},
["A Weathered Tome"] = {
446439,
},
["Fleco"] = {
446440,
},
["Grito provocador"] = {
446447,
},
["Tirado"] = {
446449,
},
["Saltapaso cuellirrojo"] = {
446452,
},
["[DNT] Cancel Button"] = {
446455,
446602,
},
["A Tattered Letter"] = {
446457,
},
["Skippy"] = {
446463,
},
["Anadeo"] = {
446465,
1251806,
},
["Moco desintegrador"] = {
446469,
446476,
446479,
446480,
},
["A Scout's Journal"] = {
446471,
},
["Desintegración mayor"] = {
446473,
},
["Refuerzos de mocos"] = {
446474,
446484,
446485,
446488,
},
["Giro experto"] = {
446478,
},
["Protección real"] = {
446481,
446482,
448565,
},
["Desintegración menor"] = {
446486,
},
["Gusanoarado de ébano"] = {
446490,
},
["Gusano dominante kaheti"] = {
446491,
},
["Gusanoarado común"] = {
446492,
},
["Mascahuesos pequeño"] = {
446493,
},
["Espórbita"] = {
446496,
446497,
446499,
446502,
},
["Espórbita violeta"] = {
446498,
},
["Hemoespora"] = {
446500,
},
["Espórbita esmeralda"] = {
446501,
},
["Flawless Bug Disguise Instant [DNT]"] = {
446505,
},
["Mad Nerubian"] = {
446507,
},
["Arácnido alado"] = {
446510,
},
["Alaveneno"] = {
446512,
},
["Sceaduthax"] = {
446513,
},
["Bebehuesos nidopilar"] = {
446514,
},
["Bramido en estampida"] = {
446519,
},
["[DNT] Conduit Clues Kill Credit 01"] = {
446520,
},
["[DNT] Conduit Clues Kill Credit 02"] = {
446521,
},
["[DNT] Conduit Clues Kill Credit 03"] = {
446522,
},
["[DNT] Conduit Clues Kill Credit 04"] = {
446523,
},
["[DNT] Conduit Clues Kill Credit 05"] = {
446524,
},
["Pira desatada"] = {
446525,
},
["[DNT] Conduit Clues Kill Credit 06"] = {
446526,
},
["[DNT] Conduit Clues Kill Credit 07"] = {
446527,
},
["[DNT] Conduit Clues Kill Credit 08"] = {
446529,
},
["[DNT] Conduit Clues Kill Credit 09"] = {
446530,
},
["Relleno mohoso"] = {
446532,
},
["Portal: Dornogal"] = {
446534,
446538,
},
["Azjol-Nerub Survivor"] = {
446539,
},
["Teletransporte a: Dornogal"] = {
446540,
},
["Efecto de portal: Dornogal"] = {
446542,
1286852,
},
["[DNT] Player Control - Cast - Cancel All Helpful and Passive Auras"] = {
446544,
},
["Barril de Haimaz"] = {
446547,
},
["Tejiendo telarañas"] = {
446550,
448567,
453477,
454700,
454722,
454751,
457781,
},
["[DNT] Player Control - Aura - Disable and Clear Rest XP"] = {
446551,
},
["Teletransporte a Dornogal"] = {
446554,
446557,
1213558,
1218710,
1295614,
},
["[DNT] Player Control - Aura - Mod Speed"] = {
446561,
},
["[DNT] Player Control - Aura - Mod Health Regen"] = {
446568,
},
["[DNT] Player Control - Cast - Cancel All Non Control Auras"] = {
446569,
},
["Lanzando antorchas"] = {
446571,
},
["[DNT] Vomit"] = {
446574,
},
["Alebrilla chisparbecho"] = {
446583,
},
["Luciposa azur"] = {
446584,
},
["Alebrilla vibrante"] = {
446585,
},
["First Sabotage [DNT]"] = {
446588,
},
["Second Sabotage [DNT]"] = {
446589,
},
["[DNT] Ride Bunny"] = {
446599,
},
["Llamar a Lisky"] = {
446608,
},
["Shadecaster: Nefferess"] = {
446614,
446647,
},
["Llamar a los refuerzos"] = {
446615,
452444,
452578,
460223,
},
["[DNT] Character Control - Aura - Post Spell Recovery Stun"] = {
446616,
},
["[DNT] Character Control - Cast - Post Spell Recovery Stun - Cover"] = {
446617,
},
["[DNT] Aura Cleanup"] = {
446619,
},
["Salir de la pelota de las Sombras"] = {
446626,
},
["Worldbreaker Rampage [DNT]"] = {
446634,
},
["Códice prismático"] = {
446635,
446651,
449800,
454537,
462478,
1215222,
},
["Shadecaster: Anub'arak"] = {
446638,
},
["[DNT] Player Control - Aura - Jump Override"] = {
446642,
},
["[DNT] Player Control - Cast - Jump Override - Lock Jump"] = {
446643,
},
["[DNT] Player Control - Cast - Cancel All Control Auras"] = {
446644,
},
["Impacto doble"] = {
446646,
446664,
},
["Lanzamiento de antorcha (tierra) 2.0"] = {
446652,
},
["¡Blandones golpeados! 2.0"] = {
446654,
},
["<DNT> Invisible"] = {
446656,
467060,
},
["DUMMY - You're in Void! [DNT]"] = {
446659,
},
["Reducir a cenizas"] = {
446663,
},
["<DNT> Summon Bomb"] = {
446680,
446781,
446808,
1232753,
},
["Arrebato de la oscuridad"] = {
446682,
446683,
446684,
446688,
446692,
446843,
455902,
},
["Faltriquera de blasones de la Presagista desgastados"] = {
446686,
},
["Mutación: voraz"] = {
446690,
},
["Faltriquera de blasones de la Presagista con runas"] = {
446691,
},
["Feromonas frenéticas"] = {
446693,
459256,
},
["Mutación: Necrótico"] = {
446694,
},
["Ceravela"] = {
446734,
},
["[DNT] Clear Clues"] = {
446735,
},
["[DNT] Pilgrim Clue 01"] = {
446736,
},
["[DNT] Pilgrim Clue 02"] = {
446737,
},
["[DNT] Pilgrim Clue 03"] = {
446738,
},
["[DNT] Pilgrim Clue 03 Credit"] = {
446739,
},
["[DNT] Pilgrim Clue 02 Credit"] = {
446740,
},
["[DNT] Pilgrim Clue 01 Credit"] = {
446741,
},
["Reptador magmaconcha"] = {
446744,
},
["Champiñón veloz"] = {
446747,
},
["[DNT] Chest Opening"] = {
446748,
},
["Derrapillo"] = {
446750,
},
["Shimmering Crystal Summon (DNT)"] = {
446751,
1214429,
},
["On Death Proc (DNT)"] = {
446752,
465884,
465885,
465909,
},
["Medidor de lo profundo"] = {
446755,
},
["Knockdown and Quake [DNT]"] = {
446756,
},
["[DNT] Chest Closing"] = {
446757,
},
["Puntable Toy Summon CD [DNT]"] = {
446766,
},
["Dardopardo subterráneo"] = {
446767,
},
["Ranaglodita"] = {
446768,
},
["Carrying Bench [DNT]"] = {
446770,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - Cover"] = {
446774,
},
["Cambio de nombre de Zi-Zi"] = {
446775,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - OnHit"] = {
446777,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Spawn AreaTrigger"] = {
446778,
},
["Laringe de orador opresivo"] = {
446787,
446822,
},
["Saltarín a rayas"] = {
446791,
},
["[DNT] Cracker Open Visual"] = {
446795,
},
["Rocacordero fragante"] = {
446796,
},
["Lanamusgo de arenisca"] = {
446797,
},
["Lanamusguita Rosi"] = {
446798,
},
["Lanamusgo de cobalto"] = {
446799,
},
["Lanamusgo de esquisto"] = {
446800,
},
["Margoso"] = {
446801,
},
["Jugos sabrosos"] = {
446805,
},
["Serrado de equiporang"] = {
446811,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 01 (RPS)"] = {
446812,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 02 (RPS)"] = {
446813,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 03 (RPS)"] = {
446814,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 04 (RPS)"] = {
446815,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 05 (RPS)"] = {
446816,
},
["[DNT] Hold Lantern"] = {
446818,
},
["Tejeraña de Rak-Ush"] = {
446820,
},
["[DNT] Brennok Summon"] = {
446825,
},
["[DNT] Maintain Brennok Summon"] = {
446826,
},
["Inky Blackness [DNT]"] = {
446827,
},
["Coreway Speed-Up FX"] = {
446828,
},
["[DNT] Cancel Inky Black"] = {
446829,
},
["(DNT) Jaina and Thrall arrive in Dornogal"] = {
446830,
},
["Bilis infecciosa"] = {
446831,
446844,
446845,
446846,
},
["Infusión de veneno"] = {
446832,
1288781,
1288782,
1288783,
1288785,
1288786,
1289295,
1289303,
1290035,
1296184,
1296210,
1302935,
1304499,
1305686,
1305687,
1305688,
1305689,
1307817,
1315065,
1315187,
},
["Reliquia amorfa"] = {
446835,
456620,
459051,
459052,
459055,
459056,
459060,
459061,
472120,
472195,
},
["[DNT] Stranded Pilgrim Aura"] = {
446840,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Buddy (RPS)"] = {
446854,
},
["[DNT] Ping Rescuer"] = {
446856,
},
["Invocar tormengrajo"] = {
446857,
460615,
462790,
},
["Barrido giratorio"] = {
446862,
446863,
446872,
},
["Nido de polilla"] = {
446864,
},
["Apertura de botín desvinculado"] = {
446869,
},
["Detection (DNT)"] = {
446871,
},
["GENERIC - Cosmetic Use Standing Loop"] = {
446873,
},
["<DNT> Tracking"] = {
446874,
1299479,
},
["Alyza Ping - Go Home (DNT)"] = {
446876,
},
["Ki'katal la Cosechadora"] = {
446878,
},
["Imitar"] = {
446885,
},
["Entereza nerubiana"] = {
446886,
446887,
},
["Elemental Pearl"] = {
446892,
},
["Carrying [DNT]"] = {
446895,
},
["Fungarian Chest (DNT)"] = {
446900,
},
["[DNT] Stranded Pilgrim Fade"] = {
446903,
},
["[DNT] Stranded Pilgrim Trigger Fade"] = {
446904,
},
["Alyza Can go on adventures (DNT)"] = {
446905,
},
["Alyza Ping - Quest Complete (DNT)"] = {
446907,
},
["[DNT] Council of Dornogal Renown Unlock"] = {
446910,
},
["Marsuul en el hombro"] = {
446911,
},
["Dar perla elemental"] = {
446914,
},
["Start Conversation: Noblegarden - Spring Collector - Talking Heads [DNT]"] = {
446922,
447217,
},
["Rollo de tejido del ocaso"] = {
446927,
},
["Rollo de tejido del amanecer"] = {
446928,
},
["Rollo de tejetela"] = {
446929,
},
["Mandiletes del amanecer tejido"] = {
446930,
},
["Botines del amanecer tejido"] = {
446931,
},
["Guantes del ocaso tejido"] = {
446932,
},
["Zapatillas del ocaso tejido"] = {
446933,
},
["Brazales del alba cálido"] = {
446934,
457629,
},
["Brazales del atardecer frío"] = {
446935,
455524,
},
["Zapatillas consagradas"] = {
446937,
},
["Puños consagrados"] = {
446938,
},
["Cordón consagrado"] = {
446939,
},
["Capa consagrada"] = {
446940,
},
["Caperuza consagrada"] = {
446941,
},
["Toga consagrada"] = {
446942,
},
["Leotardos consagrados"] = {
446943,
},
["Manto consagrado"] = {
446944,
},
["Guantes consagrados"] = {
446945,
},
["Zapatillas de tela de pionero"] = {
446955,
},
["Puños de tela de pionero"] = {
446956,
},
["Cordón perfeccionado de pionero"] = {
446957,
},
["Capa perfeccionada de pionero"] = {
446958,
},
["Caperuza perfeccionada de pionero"] = {
446959,
},
["Toga de tela de pionero"] = {
446960,
},
["Leotardos perfeccionados de pionero"] = {
446961,
},
["Manto perfeccionado de pionero"] = {
446962,
},
["Guantes perfeccionados de pionero"] = {
446963,
},
["Sombrero de jardinería de tejetela"] = {
446964,
},
["Gorro de pesca de tejetela"] = {
446965,
},
["Sombrero de encantador de tejetela"] = {
446966,
},
["Abrigo de sastre de tejetela"] = {
446967,
},
["Toga de alquimista de tejetela"] = {
446968,
},
["Gorro de cocinero de tejetela"] = {
446969,
},
["Sombrero de jardinería de artesano"] = {
446970,
},
["Gorro de pesca de artesano"] = {
446971,
},
["Sombrero de encantador artesano"] = {
446972,
},
["Toga de alquimista artesano"] = {
446973,
},
["Gorro de cocinero artesano"] = {
446974,
},
["Abrigo de sastre artesano"] = {
446975,
},
["Bolsa de tejetela"] = {
446976,
},
["Bolsa de componentes de tejido del amanecer"] = {
446977,
},
["Bolsa de componentes de tejetela"] = {
446978,
},
["Bolsa de tejido del ocaso"] = {
446979,
},
["Bolso de preparador"] = {
446982,
},
["Bolsa de ignición"] = {
446983,
455663,
},
["Bolsa de trabajo de moldeapieles"] = {
446984,
455979,
},
["Mensajero mágicamente \"infinito\""] = {
446985,
456873,
},
["Caja de herramientas de prodigio"] = {
446986,
},
["Petate de la Luna Negra"] = {
446987,
455664,
464590,
},
["Bolsa de semillas de jardinero"] = {
446988,
456164,
},
["Escarcela de excavador"] = {
446989,
},
["Bolso de joyero"] = {
446990,
},
["Forro de hilo del alba"] = {
446991,
457665,
457666,
457667,
457669,
},
["Forro de hilo crepuscular"] = {
446992,
457674,
457675,
457677,
457681,
},
["Hilo de bordado conservante"] = {
446995,
},
["Paño para pulir lustroso"] = {
446996,
},
["Hilo de bordado de tejetela"] = {
446997,
},
["Paño para pulir áspero"] = {
446998,
},
["Hilo de hechizo de tejetela"] = {
446999,
457624,
457625,
457626,
},
["Hilo de hechizo del ocaso"] = {
447000,
457621,
457622,
457623,
},
["Hilo de hechizo del alba"] = {
447001,
457615,
457616,
457617,
457618,
457619,
457620,
},
["Venda de tejetela"] = {
447002,
462166,
},
["[DNT] Ausgazur Holding Gems"] = {
447004,
},
["Reins [DNT]"] = {
447006,
},
["Azotasangre manso"] = {
447008,
},
["Crecimiento de granja nocturna"] = {
447009,
},
["Amenaza del hongo fantasma"] = {
447010,
},
["Capullo de añublo"] = {
447012,
},
["Junk [DNT]"] = {
447013,
},
["Chester"] = {
447016,
},
["[DNT] Advance Waiting Miner"] = {
447017,
},
["Mandíbula agrietada"] = {
447018,
},
["Pescador partido"] = {
447020,
},
["[DNT] Miner Wait"] = {
447021,
},
["[DNT] Stop Waiting Miner"] = {
447022,
},
["Kobyss Chest (DNT)"] = {
447026,
},
["Indumentaria: Conjunto playero tropical negro"] = {
447027,
},
["Indumentaria: Tropical azul"] = {
447028,
},
["Indumentaria: Tropical rosa"] = {
447029,
},
["Indumentaria: Conjunto playero tropical soleado"] = {
447030,
},
["Forzar a invocador a montar en tormengrajo"] = {
447038,
453075,
462800,
},
["[DNT] Thunder Elemental Alpha"] = {
447039,
},
["[DNT]Lit up Candle"] = {
447045,
447048,
},
["Ingrediente secreto"] = {
447046,
447056,
447060,
447135,
447136,
447167,
447182,
447183,
},
["<DNT> Test"] = {
447052,
453293,
453295,
453297,
454580,
1245111,
},
["Vela enorme"] = {
447055,
},
["Cenizabeja humeante"] = {
447057,
},
["Toxina rompesangre"] = {
447062,
447070,
447071,
},
["Comenzar duelo"] = {
447063,
447065,
464146,
464147,
},
["(DNT) Horde Embassy Movers"] = {
447064,
},
["¡Ebrio de hidromiel!"] = {
447072,
},
["Equiparse con armaduras terráneas"] = {
447073,
447080,
447084,
447089,
447090,
447116,
447117,
447121,
447122,
447123,
447124,
447125,
447126,
},
["Rocas destrozadas"] = {
447074,
447078,
},
["Subir al taxi"] = {
447077,
463681,
463697,
},
["Start Conversation if Both Quests Accepted [DNT]"] = {
447079,
},
["Regresar a las Islas del Eco"] = {
447083,
},
["Hongo de Boscorraíz"] = {
447086,
},
["KCtP: Burial Stones Placed [DNT]"] = {
447087,
},
["NOT USED ANYMORE"] = {
447092,
},
["Escarabajo voraz"] = {
447093,
447097,
447134,
},
["Cámara espía"] = {
447094,
449642,
449643,
},
["Abandon Vehicle [DNT]"] = {
447096,
447209,
448074,
1255173,
},
["KCtP: Barrowstone 1 Collected [DNT]"] = {
447098,
},
["KCtP: Barrowstone 2 Collected [DNT]"] = {
447100,
},
["KCtP: Barrowstone 3 Collected [DNT]"] = {
447101,
},
["KCtP: Barrowstone 4 Collected [DNT]"] = {
447102,
},
["Paso sinérgico (acumulaciones)"] = {
447114,
},
["Paso sinérgico (aura de aumento)"] = {
447115,
},
["Paso sinérgico (aumento)"] = {
447118,
},
["Pegote de veneno"] = {
447127,
447129,
447133,
1227458,
},
["Vegetación boyante"] = {
447131,
447132,
},
["Feromonas de guerra"] = {
447137,
},
["Telarañas opresoras"] = {
447143,
447144,
447155,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Abejalagar planeador"] = {
447151,
},
["Hilos depredadores"] = {
447153,
447165,
447170,
447175,
447178,
450192,
450195,
450213,
456526,
456529,
456531,
456537,
460687,
460693,
460694,
461821,
461822,
461983,
},
["[PH] Firebee Mount (White Skin, White Saddle)"] = {
447156,
},
["Cenizabeja furibunda"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Poción de fuerza de muchas extremidades de brillosombra"] = {
447168,
},
["Máscara de muerte"] = {
447169,
448792,
449838,
464257,
},
["Polibrilla anciana"] = {
447173,
},
["Capa mortal"] = {
447174,
463597,
1245824,
1250402,
1250403,
},
["Polibrilla cian"] = {
447176,
},
["[DNT] Recitation Active"] = {
447179,
},
["Hebras asfixiantes"] = {
447180,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Enjambrille de aguamarina"] = {
447185,
},
["<DNT> Citizen"] = {
447186,
447191,
447196,
447197,
447199,
},
["Enjambrille de nido"] = {
447189,
},
["Enjambrille ensombrecido"] = {
447190,
},
["[DNT] Cancel Recitation Auras - Demon"] = {
447192,
},
["[DNT] Cancel Recitation Auras"] = {
447193,
},
["Enjambrille depredacielos"] = {
447195,
},
["[DNT] Test Stratholme Live-Side (Main Gate)"] = {
447198,
},
["Cosmetic Aura: Crab on Head [DNT]"] = {
447200,
},
["<DNT> Ping"] = {
447201,
1229366,
1237580,
1270922,
},
["Pheromone Aura - Visuals [DNT]"] = {
447212,
},
["Alunira"] = {
447213,
},
["[PH] Gryphon_Air_Mount (White Skin, Gold Saddle)"] = {
447214,
},
["Desenredar mente"] = {
447216,
451807,
},
["Ceremonia de invocación de jefe"] = {
447218,
447220,
},
["In the Clear [DNT]"] = {
447219,
},
["Seguir escuchando"] = {
447221,
},
["Start Conversation: Noblegarden - Spring Gatherer - Talking Heads [DNT]"] = {
447222,
},
["[DNT] Recitation Override"] = {
447225,
},
["LOS"] = {
447227,
},
["See Treasures (DNT)"] = {
447229,
},
["JR Aparición Skarden"] = {
447230,
451728,
},
["[DNT] Pause Recitation"] = {
447234,
},
["Lost Mosswool"] = {
447235,
447410,
447428,
448292,
},
["Palabra sacra"] = {
447246,
},
["Hold Torch [DNT]"] = {
447248,
1304436,
},
["Aura radiante"] = {
447250,
},
["[DNT] Summon Orweyna Q07b"] = {
447251,
447253,
},
["Expiación de la forja"] = {
447258,
},
["RP Chat Bubble [DNT]"] = {
447276,
470112,
470120,
470123,
},
["[DNT] Barrel Hat"] = {
447277,
},
["Creature Chest (DNT)"] = {
447305,
},
["Kobold Chest (DNT)"] = {
447306,
},
["Nerubian Chest (DNT)"] = {
447307,
},
["Arathor Chest (DNT)"] = {
447308,
},
["Buscar entre la chatarra"] = {
447310,
},
["Saquear las piezas"] = {
447311,
},
["Inventar"] = {
447312,
},
["Desmontar invento"] = {
447313,
},
["Expedidor de luminosidad estudioso"] = {
447314,
},
["Generador de ideas sobrecargado"] = {
447315,
},
["Potenciador de pensamientos supercargado"] = {
447316,
},
["Inhibidor de distracciones peligroso"] = {
447317,
},
["Brazales explosivos"] = {
447318,
},
["Avambrazos de descarga"] = {
447319,
},
["Cubremuñecas vibratorios"] = {
447320,
},
["Puños ruidosos"] = {
447321,
},
["Cortadores de tela de bismuto con resorte"] = {
447322,
},
["Cortadores de tela de aqirita con resorte"] = {
447323,
},
["Proyector de ondas cerebrales de bismuto"] = {
447324,
},
["Proyector de ondas cerebrales de aqirita"] = {
447325,
},
["Pescapeces de bismuto"] = {
447326,
},
["Pescapeces de aqirita"] = {
447327,
},
["Cepos de bismuto de lapidario"] = {
447328,
},
["Cepos de aqirita de lapidario"] = {
447329,
},
["Casco de minero de bismuto"] = {
447330,
},
["Casco de minero de aqirita"] = {
447331,
},
["Churumbele impulsado por bismuto"] = {
447332,
},
["Churumbele impulsado de aqirita"] = {
447333,
},
["Tesoro de bismuto de minero"] = {
447334,
},
["Tesoro de aqirita de minero"] = {
447335,
},
["Puñado de tornillos de bismuto"] = {
447336,
},
["Cableado caprichoso"] = {
447337,
},
["Engranaje giratorio"] = {
447338,
},
["Interruptor de seguridad"] = {
447339,
},
["Circuito de caos"] = {
447340,
},
["Potenciador de entropía"] = {
447341,
},
["Bomba de poción de velocidad"] = {
447342,
453040,
453051,
},
["Bomba de poción de recuperación"] = {
447343,
453162,
453166,
},
["Bomba de poción de poder"] = {
447344,
453205,
453245,
},
["Modificación: taladro de entrega terráneo"] = {
447350,
},
["Modificación: inyector de salud buscacorazones"] = {
447351,
},
["P.0.W. x2"] = {
447352,
},
["Engranaje dentado"] = {
447353,
},
["Engranaje revolucionado"] = {
447354,
},
["Engranaje impecable"] = {
447355,
},
["Engranaje ajustable"] = {
447356,
},
["Interruptor de seguridad recalibrado"] = {
447357,
},
["Dispositivo de redirección de la culpa"] = {
447358,
454450,
454454,
},
["Caja de fusibles complicada"] = {
447360,
454455,
},
["Faltriquera de granadas de bolsillo"] = {
447361,
453503,
453508,
},
["Módulo de caos oculto"] = {
447362,
},
["Baliza de redistribución de energía"] = {
447363,
455147,
455157,
455227,
455228,
},
["Botón rojo irresistible"] = {
447364,
453949,
453959,
453964,
},
["Pilón pausante"] = {
447365,
452993,
453003,
},
["Robot de reparación algariano 11O"] = {
447367,
453942,
},
["Proyector de posibilidades de profesión portátil"] = {
447368,
},
["Cápsula de escape defectuosa"] = {
447370,
452311,
},
["Cámara sin carrete"] = {
447371,
455023,
},
["Generador de agujeros de gusano: Khaz Algar"] = {
447372,
},
["Repartetundas 2-30"] = {
447373,
448186,
},
["Gafas de acólito"] = {
447375,
},
["Gafas de espeleólogo"] = {
447376,
},
["Gafas de rastreador"] = {
447377,
},
["Gafas de dragador"] = {
447378,
},
["P1STOL4 4UT0MÁT14"] = {
447379,
},
["Pesadilla fatal"] = {
447380,
447381,
447382,
447383,
462434,
462435,
},
["[DNT] Resting Miner Kill Credit"] = {
447384,
},
["Summon Goblin (DNT)"] = {
447387,
},
["Goblin Vignette Chest (DNT)"] = {
447388,
},
["Heptaedro de la suerte"] = {
447389,
},
["Reacciones aleatorias de Reno"] = {
447393,
},
["[DNT] Cosmetic - Excavate Mind"] = {
447394,
},
["(DNT) Kill Credit: Alliance  Banner Placed"] = {
447398,
},
["Enjambre centinela"] = {
447399,
},
["Fauces infestadoras"] = {
447400,
447404,
},
["[DNT]Slime Propagation"] = {
447402,
448037,
},
["Despellejador del cielo sañoso"] = {
447405,
449325,
},
["[DNT] Test Dire Maul East"] = {
447407,
},
["Trituraolas goblin perlescente"] = {
447413,
},
["[DNT] Cosmetic - Grimweave Cage"] = {
447414,
},
["[DNT]Slime Adherence"] = {
447416,
},
["Adherencia viscosa"] = {
447417,
448034,
448038,
448080,
},
["Escanear diagnósticos"] = {
447418,
},
["Scan Visual Test"] = {
447420,
},
["Invocar poza de agua - Jefe personal"] = {
447421,
},
["Invocar poza de agua - Cuerpo a cuerpo"] = {
447422,
},
["Invocar poza de agua - A distancia"] = {
447423,
},
["Invocar poza de agua - Taumaturgo"] = {
447424,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
},
["[DNT] Remove Items"] = {
447435,
},
["[DNT] Remove Item - Broken Venom Flask"] = {
447437,
},
["[DNT] Remove Item - Pheromones"] = {
447438,
},
["(DNT) Kill Credit: Alliance  Decorations Placed"] = {
447442,
},
["Falla entrópica"] = {
447444,
447445,
447448,
450193,
459314,
},
["Reguero de flores de cerezo"] = {
447446,
},
["[DNT] Kill Credit Scanner 1"] = {
447449,
},
["[DNT] Kill Credit Scanner 2"] = {
447450,
},
["[DNT] Kill Credit Scanner 3 Containment Break"] = {
447451,
},
["[DNT] Cosmetic - Nerubian - Channel Webbing Effect - ChannelDirected from Flyer"] = {
447453,
},
["Chirrido de madre de linaje"] = {
447458,
},
["Oleadas paralizantes"] = {
447462,
447492,
447529,
451607,
452086,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Indumentaria: Traje de baño tropical negro"] = {
447468,
},
["[DNT]Strength Potion Override"] = {
447470,
},
["Escáner cognitivo"] = {
447473,
},
["Programa de contención"] = {
447474,
},
["(DNT) Alliance Embassy Movers"] = {
447476,
},
["Armonizado con las profundidades"] = {
447479,
447489,
447904,
448241,
448242,
},
["[DNT] Containment Knockback - Cancel Vehicles"] = {
447481,
},
["[DNT] Play Scene 01"] = {
447484,
},
["[DNT] Cancel Play Scene 01"] = {
447488,
448523,
472979,
1217018,
},
["<DNT> Fade to Black"] = {
447494,
1300210,
1300331,
},
["Salpicadura de ácido volátil"] = {
447495,
},
["Escáner del despertar"] = {
447497,
},
["Cielos peligrosos"] = {
447498,
456486,
},
["Cabrolito de cobalto"] = {
447499,
},
["Quemadura necrótica"] = {
447500,
1277777,
},
["Cabrolito de granito"] = {
447501,
},
["Cargapiedras de alabastro"] = {
447502,
},
["Cargapiedras del lecho de roca"] = {
447503,
},
["Transportando sextante"] = {
447512,
},
["Dummy Area Aura 2"] = {
447514,
},
["[DNT] Summon: Haimaz"] = {
447515,
},
["[DNT] Maintain Summon: Haimaz"] = {
447516,
},
["Invocar costero - Cuerpo a cuerpo"] = {
447517,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Grimlurk Slain Ping"] = {
447520,
},
["Invocar costero - A distancia"] = {
447522,
},
["Invocar costero - Taumaturgo"] = {
447523,
},
["Invocar costero - Jefe personal"] = {
447526,
},
["Ocultar a otros jugadores"] = {
447535,
1323026,
1323028,
1328516,
},
["[DNT] Deactivate Scanner"] = {
447536,
},
["[DNT] Unseeming Shift - 5 Stacks"] = {
447541,
447543,
457268,
},
["[DNT] Destroy Extractor"] = {
447542,
},
["[DNT] Name Override: Haimaz"] = {
447552,
},
["Sincronizar gema de engranaje"] = {
447558,
},
["Sincronizar gema meta"] = {
447559,
},
["Sincronizar gema de manitas"] = {
447560,
},
["Healing"] = {
447574,
},
["Spotlight for Memory RP [DNT]"] = {
447575,
469015,
},
["Cancel RP and everything [DNT]"] = {
447576,
},
["Baluarte del Buey Negro"] = {
447592,
447593,
447594,
447595,
447596,
447597,
447598,
447599,
},
["Kah, Rey de las Zonas Profundas"] = {
447867,
},
["Tratado algariano de inscripción"] = {
447868,
},
["Polvo de huevo fino"] = {
447869,
},
["Pinchito de todo un poco"] = {
447870,
},
["Mejunje de proteínas"] = {
447871,
456576,
},
["Revuelto esponjoso"] = {
447872,
},
["Salsa secreta"] = {
447873,
},
["Galletas de coleguitas"] = {
447874,
},
["El especial de Azj-Kahet"] = {
447875,
456578,
},
["Delicia de pez demonio"] = {
447876,
},
["NYI NAME NEEDED"] = {
447877,
447879,
447880,
447881,
447882,
447883,
447884,
447885,
447886,
447887,
},
["Potaje imbuido de Sombras"] = {
447878,
},
["Bolsa del buscapieles"] = {
447888,
456864,
},
["[DNT] Rescued Lisky Teleport in"] = {
447897,
},
["Sir Sombra Mrgglton júnior"] = {
447902,
},
["Amalgama umbría"] = {
447903,
},
["[DNT] Recitation Complete - Demon"] = {
447905,
},
["Mortero de magma"] = {
447909,
447918,
449153,
449154,
453059,
},
["[DNT] Ping Miners"] = {
447919,
},
["Cargapiedras de arcilla"] = {
447933,
},
["Cabrolito de arenisca"] = {
447934,
},
["[DNT] Queue String 01"] = {
447936,
},
["[PH] CaveBorerWormMount (Blue Skin, Purple Saddle)"] = {
447938,
},
["[DNT] Queue String 02"] = {
447939,
},
["[DNT] Queue String 03"] = {
447940,
},
["[DNT] Queue String 04"] = {
447941,
},
["[DNT] Queue String 05"] = {
447942,
},
["[DNT] Queue String 06"] = {
447943,
},
["[DNT] Queue String 07"] = {
447944,
},
["[DNT] Queue String 08"] = {
447945,
},
["[DNT] Queue String 09"] = {
447946,
},
["[DNT] Queue String 10"] = {
447948,
},
["Weak Lionfish"] = {
447951,
},
["[PH] CaveBorerWormMount (Forest Skin, Blue Saddle)"] = {
447956,
},
["Reptafauces feroz"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Acompañar - Activado"] = {
447959,
},
["Acompañar - Inactivo"] = {
447960,
},
["Postura - Floritura sureki"] = {
447962,
},
["[DNT] Queue Advance"] = {
447964,
},
["Toque de penumbra"] = {
447965,
447967,
447972,
455086,
455091,
455099,
464055,
464056,
465111,
465112,
},
["Llamas unificadoras"] = {
447968,
},
["Chascapinzas regordete"] = {
447969,
},
["[DNT] Gems Vendor Spawn Spell - Init"] = {
447971,
},
["[DNT]Speed Potion Override"] = {
447973,
},
["Name Change [DNT]"] = {
447974,
1241354,
1241471,
1241472,
1241473,
1241474,
1241475,
1241476,
1241477,
1241478,
1241479,
1241480,
1241481,
1241482,
1241483,
1241484,
1241485,
1241486,
1241487,
1241488,
1241489,
1241490,
1241491,
1241492,
1241493,
1241494,
1241495,
1241496,
1241497,
1241498,
1241499,
1254356,
},
["Poción de velocidad de correteo de brillosombra"] = {
447975,
},
["Poción de defensa quitinosa de brillosombra"] = {
447976,
},
["[DNT]Defense Potion Override"] = {
447977,
},
["Postura - Exterminio sureki"] = {
447978,
},
["Explosión de penumbra"] = {
447983,
},
["Canción interior"] = {
447989,
},
["Protocolo de purga de anomalía"] = {
447992,
},
["Sueño adormilado - Alternativa de despellejador"] = {
447994,
},
["Penumbra emanadora"] = {
447999,
448006,
451445,
451459,
451460,
},
["Cosmetic - Submerged (Emerge on Cancel)"] = {
448003,
},
["Montar escritorio"] = {
448004,
},
["[DNT] Test Zul'Farrak"] = {
448007,
},
["Arrow Visual"] = {
448008,
458426,
458428,
},
["Saco de entrañas alquímicas"] = {
448009,
462572,
},
["Llamada"] = {
448010,
},
["[DNT] Conditional Send Event"] = {
448011,
},
["[DNT] Ping Miners - Demon"] = {
448019,
},
["Pez león débil"] = {
448022,
},
["Erupción de penumbra"] = {
448033,
448041,
448046,
448089,
448848,
456215,
457032,
457075,
457088,
457096,
457146,
457338,
457400,
463042,
},
["Postura - Tromba sureki"] = {
448036,
},
["tobedeleted (DNT)"] = {
448039,
},
["Otorgar luz"] = {
448040,
448086,
448087,
448088,
},
["[DNT] \"Here's the Plan\" - Bag of Betelsnax kill credit + conversation"] = {
448043,
},
["Delayed Credit [DNT]"] = {
448044,
448045,
},
["Sin ataque automático"] = {
448051,
},
["Cosmetic Aura: On Fire, No Smoke [DNT]"] = {
448052,
},
["Maldición de aborrecimiento"] = {
448060,
448099,
448100,
},
["Marcar esquife - Objetivo completado"] = {
448061,
},
["Clone Despawn [DNT]"] = {
448063,
},
["Flema de miel"] = {
448067,
},
["Pez león débil - Rastreo de tesoros"] = {
448073,
},
["[DNT] Jump"] = {
448075,
1215853,
1219646,
1220491,
1287597,
1300804,
1313137,
1313760,
1313964,
1314191,
1319274,
},
["[DNT] Haimaz Visible Aura"] = {
448079,
},
["Exterminio sureki"] = {
448090,
},
["Experiencia de jugador"] = {
448095,
448400,
1247234,
1260881,
1261502,
},
["Vórtice crepuscular"] = {
448101,
448103,
448104,
},
["[DNT] Throw Hammer and Shield - 1"] = {
448108,
},
["[DNT] Throw Hammer and Shield - 2"] = {
448110,
},
["[DNT] Throw Axe - 1"] = {
448112,
},
["[DNT] Throw Axe - 2"] = {
448113,
},
["[DNT] Throw Spear - 1"] = {
448114,
458156,
},
["[DNT] Throw Spear - 2"] = {
448115,
},
["[DNT] Throw Crossbow- 1"] = {
448117,
},
["[DNT] Throw Crossbow - 2"] = {
448118,
},
["Indumentaria: Traje de baño de amanecer tropical"] = {
448120,
},
["Indumentaria: Traje de baño tropical rosa"] = {
448121,
},
["Indumentaria: Traje de baño tropical soleado"] = {
448123,
},
["Succionar sangre negra"] = {
448125,
},
["Generar agujero de gusano"] = {
448126,
1247149,
},
["Portal a la Isla de Dorn"] = {
448128,
},
["Portal a las Cavernas Resonantes"] = {
448129,
},
["Portal a Santificación"] = {
448130,
},
["Portal a Azj-Kahet"] = {
448131,
},
["Portal a Minahonda"] = {
448132,
474404,
1222984,
},
["Teletransporte de generador de agujeros de gusano"] = {
448133,
},
["Desvanecer marca"] = {
448153,
},
["Temblores con onda de choque"] = {
448155,
},
["[DNT] Liadrin at End"] = {
448163,
},
["[DNT] Arathi's End - Q03 - Area - Summon Faerin Lothar"] = {
448164,
},
["[DNT] Shadow Dissolve In"] = {
448168,
},
["Decoración floral"] = {
448169,
},
["Orbes de penumbra"] = {
448171,
448175,
448176,
448178,
462976,
462982,
},
["Telaraña resistente"] = {
448174,
},
["Caparazón acorazado"] = {
448179,
},
["[DNT] Trollbane at End"] = {
448182,
},
["[DNT] Teleport to Boss Room"] = {
448183,
},
["Propagación de baba"] = {
448185,
},
["[DNT] Teleport Out Of Boss Room"] = {
448187,
464308,
},
["Unidad de defensa mecanizada 1-11"] = {
448188,
},
["[DNT] Front of the Line"] = {
448189,
},
["Lanzamiento de pegotes de lava"] = {
448190,
},
["Kill Credit: Priest Potion"] = {
448191,
},
["Kill Credit: Teacher Potion"] = {
448192,
},
["Kill Credit: Worker Potion"] = {
448193,
},
["Misiles cósmicos"] = {
448194,
448234,
448237,
460056,
460344,
460345,
460346,
460380,
460381,
},
["Shadow Teleport Visual Only"] = {
448198,
},
["[DNT] Axe Aura"] = {
448201,
},
["[DNT] Spear Aura"] = {
448202,
},
["[DNT] Crossbow Aura"] = {
448203,
},
["[DNT] Hammer and Shield Aura"] = {
448204,
},
["Equiparse con armas terráneas"] = {
448205,
459397,
},
["Obliterar prototipo"] = {
448206,
},
["Drill Activate Explosion [DNT]"] = {
448209,
},
["Expulsar telarañas"] = {
448211,
448213,
448215,
},
["Refugio de concha"] = {
448212,
},
["Equiparse con bolsas terráneas"] = {
448221,
448222,
},
["Pulverizador de mucosidad"] = {
448224,
},
["Friendly Thak"] = {
448236,
},
["Salva repugnante"] = {
448247,
448248,
},
["Spear Stalker Visual (Impact)"] = {
448252,
},
["[ASC] Escena intermedia de la nave atascada"] = {
448256,
},
["Arrebato enredador"] = {
448257,
},
["[DNT] Stop Earthen Trainee Duel"] = {
448258,
},
["[DNT] Arathi's End - Q03 - Area - Summon Monte Gazlowe"] = {
448264,
},
["[PH] Firebee Mount (Blue Variant)"] = {
448265,
},
["Thak amistoso - Rastreo de tesoros"] = {
448266,
},
["[DNT] Arathi's End - Q03 - Faerin Lothar Guardian Aura"] = {
448267,
},
["[DNT] Arathi's End - Monte Gazlowe Guardian Aura"] = {
448268,
},
["Carga excavadora"] = {
448269,
448270,
448271,
448274,
1299130,
1299135,
1300083,
},
["Marcar a Faerin"] = {
448273,
460266,
463144,
463424,
},
["Tiempo de reutilización de Luz"] = {
448275,
},
["Arsenal: armamento de fuego vil llameante"] = {
448277,
},
["Quietus interior"] = {
448278,
1271482,
},
["Herida del Vacío"] = {
448279,
1272936,
},
["Reorganizar notas"] = {
448280,
448282,
},
["Colgar"] = {
448284,
},
["Diario médico de expedicionario"] = {
448286,
454578,
},
["Diario de munición de expedicionario"] = {
448287,
454579,
},
["[DNT] Ready to Sabotage"] = {
448290,
},
["[DNT] Sabotage"] = {
448291,
448296,
448299,
},
["2 Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
448293,
},
["2 [DNT] Conversation Ping"] = {
448294,
},
["[DNT] Bombing Run Lockout Aura"] = {
448298,
},
["Conexión resonante"] = {
448300,
448303,
453990,
462692,
462693,
462698,
462699,
},
["Lost Mosswool - Treasure Tracking"] = {
448301,
},
["[DNT] Sabotaged"] = {
448302,
},
["Water Elementall - Treasure Tracking"] = {
448304,
},
["Ping Mount [DNT]"] = {
448316,
},
["[DNT] Teleport In - .5 sec In/Out Fade Black"] = {
448317,
},
["[DNT] Teleport Out - .5 sec In/Out Fade Black"] = {
448318,
464305,
},
["Mushroom Cap - Treasure Tracking"] = {
448319,
},
["Transportador rápido de nave"] = {
448322,
465200,
1230352,
},
["[DNT] Slagshell Aggro Ping"] = {
448330,
},
["¡Golpazo!"] = {
448341,
473149,
1217638,
},
["Colocar aperitivos"] = {
448342,
},
["\"BOOM Treats!\" - Summon Bomb Beetle"] = {
448344,
},
["Canalización: magia acuática oscura, prelanzamiento con manos, a uno mismo"] = {
448345,
},
["Telaraña cáustica"] = {
448346,
},
["Detonación glacial"] = {
448347,
449015,
},
["Carro en llamas"] = {
448348,
448353,
448374,
448375,
448376,
448377,
448410,
448411,
448412,
448417,
448421,
},
["Start Ch1 [DNT]"] = {
448349,
},
["Marrlok"] = {
448355,
},
["Guardians: Theleon (DNT)"] = {
448356,
},
["[DNT] Test Stratholme Dead-Side (Service Entrance)"] = {
448357,
},
["Bomba de bayazul"] = {
448360,
},
["Combo Tracker [DNT]"] = {
448361,
},
["Lanzamiento de telarañas"] = {
448362,
},
["Combo Tracker Cancel [DNT]"] = {
448363,
},
["Máscaras de muerte"] = {
448364,
},
["Majadería de mangoro"] = {
448367,
},
["Napalm de naranja"] = {
448368,
},
["Oleada de ostras"] = {
448369,
},
["Monstruo escalofriante"] = {
448371,
448382,
448453,
},
["Alta oradora Brinthe - Promoción - Cambio de título"] = {
448373,
},
["Unidos por el destino"] = {
448378,
448379,
448383,
448385,
462852,
462855,
},
["[DNT] Storm Circle Screen Effect"] = {
448386,
},
["Face Bunny"] = {
448387,
},
["Reputación"] = {
448388,
},
["Bolsa de semillas de la tormenta"] = {
448389,
},
["Experiencia de compañero"] = {
448393,
461172,
461173,
461174,
464873,
1217109,
1217110,
1217111,
1217548,
1228437,
1239894,
1258623,
1258625,
1258626,
1258805,
1258939,
1258942,
1260883,
1261503,
1270604,
1277957,
1279348,
1286055,
},
["[DNT] Player In Combat"] = {
448413,
},
["Vehicle Preview [DNT]"] = {
448419,
},
["Teleport to Starting Loc (2s Delay) [DNT]"] = {
448422,
1248295,
},
["Teleport to Starting Loc [DNT]"] = {
448423,
1248296,
},
["[DNT] \"BOOM Treats!\" - Nerurbian Bomb Beetle - Visual - Bomb on Back"] = {
448425,
},
["Precio de compra"] = {
448426,
},
["Gigaexplosión"] = {
448428,
449543,
469290,
469326,
469327,
471341,
471619,
1217953,
1218433,
},
["[DNT] 10FX Void Beam, Impact"] = {
448432,
},
["Gracia sureki"] = {
448433,
448436,
},
["[DNT] Leash Credit"] = {
448437,
},
["Teletransporte al interior"] = {
448439,
},
["Grilletes rúnicos"] = {
448444,
},
["[DNT] Scrit Combat Bark Ping"] = {
448454,
},
["[DNT] Player In Combat Periodic"] = {
448455,
},
["Apocalipsis cósmico"] = {
448458,
448460,
448461,
448464,
},
["Holohaz"] = {
448466,
},
["Chirrido de muerte"] = {
448468,
448469,
},
["ForceCast to Taplist (DNT)"] = {
448475,
448478,
452004,
452005,
},
["¡Monstruo asustado!"] = {
448479,
448481,
},
["Carnicería oscura"] = {
448480,
448484,
450665,
450666,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["Protección de adorador"] = {
448488,
448489,
448494,
448505,
448512,
448617,
462514,
},
["Cancelar - Fingir muerte"] = {
448490,
},
["[DNT]Guard Captain Suleyman Energy"] = {
448493,
},
["[DNT]High Priest Aemya Energy"] = {
448495,
},
["[DNT]Generic - Clear Energy"] = {
448497,
},
["[DNT] Cosmetic"] = {
448498,
449916,
452174,
464150,
1219302,
1221284,
1223427,
1223442,
1257985,
1297692,
1307580,
},
["[DNT]Generic Full Energy (15 sec)"] = {
448499,
},
["[DNT]Generic Full Energy (20 sec)"] = {
448500,
},
["[DNT]Generic Full Energy (25 sec)"] = {
448501,
},
["[DNT]Generic Full Energy (30 sec)"] = {
448502,
},
["[DNT]Generic Power Bar Color - Red/Rage"] = {
448503,
},
["[DNT]Generic Power Bar Color - Yellow/Energy"] = {
448504,
},
["[DNT]Generic Power Bar Color - Blue/Mana"] = {
448507,
},
["Skip Credit [DNT]"] = {
448513,
},
["Brutalidad sureki"] = {
448519,
},
["Libro de Inspiración de la Luz"] = {
448521,
448527,
},
["Storm Elemental Spawn VFX [DNT]"] = {
448525,
},
["¡BUM!"] = {
448529,
448608,
448625,
473747,
},
["DEPRECATED Switch Piece"] = {
448544,
},
["Arrow 1 [DNT]"] = {
448550,
},
["Arrow 2 [DNT]"] = {
448551,
},
["Arrow 3 [DNT]"] = {
448552,
},
["Arrow 4 [DNT]"] = {
448553,
},
["Arrow Marker 2 [DNT]"] = {
448556,
},
["Arrow Marker 1 [DNT]"] = {
448557,
},
["Arrow Marker 3 [DNT]"] = {
448558,
},
["Arrow Marker 4 [DNT]"] = {
448559,
},
["Lane Beam [DNT]"] = {
448563,
},
["Baba palpitante"] = {
448568,
448615,
448628,
},
["[DNT] Kill Cred for Bros"] = {
448578,
469163,
},
["Roca del Vacío"] = {
448583,
452379,
},
["El suelo es el Inframar"] = {
448587,
448605,
448611,
448801,
448804,
},
["Atraer zánganos"] = {
448588,
448599,
},
["[DNT] Heal Proc Value Print"] = {
448589,
},
["[DNT] Advance Waiting Trainee"] = {
448590,
},
["[DNT] Trainee Wait"] = {
448592,
},
["[DNT] Stop Waiting Trainee"] = {
448593,
},
["Jugando al Gambito de la Luz"] = {
448597,
},
["[DNT] Trigger Phase Transition Cover"] = {
448598,
1224843,
},
["Esferas Piroarcanas"] = {
448601,
449849,
},
["Esfera Piroarcana"] = {
448604,
452321,
452323,
452326,
452328,
452331,
},
["[DNT] Dynamite"] = {
448606,
},
["Susurro incitante"] = {
448607,
448616,
},
["Corrupción del Vacío"] = {
448609,
1214747,
},
["Envío imprudente"] = {
448619,
448920,
448935,
448983,
448987,
449090,
453827,
},
["[JR]Encender vela"] = {
448620,
},
["Canalización: magia acuática oscura sobre objetivo, objetivo potenciado"] = {
448626,
},
["Posición enemiga"] = {
448631,
},
["Escudo de estampida"] = {
448635,
448639,
448640,
448962,
448975,
464896,
},
["[DNT] Drill Explosion Delay"] = {
448636,
},
["Temblores excavadores"] = {
448644,
448650,
},
["¡Lo he conseguido!"] = {
448645,
},
["Floor is Lava Finished [dnt]"] = {
448646,
448844,
},
["[DNT] Correct Answer"] = {
448652,
},
["[DNT] The Assembly of the Deeps Renown Unlock"] = {
448654,
},
["Maldición skardyn"] = {
448655,
448690,
448713,
448715,
448780,
},
["[DNT] Remove Correct Answer Aura"] = {
448656,
},
["[DNT] Hallowfall Arathi Renown Unlock"] = {
448657,
},
["Invocación: fénix Arcano"] = {
448658,
},
["Fénix Arcano"] = {
448659,
},
["Descarga de ácido"] = {
448660,
448665,
449836,
},
["[DNT] Cosmetic Hearts"] = {
448661,
},
["Mochila armada"] = {
448662,
},
["Jaula kobismal"] = {
448664,
},
["¡Catapúm!"] = {
448666,
448681,
},
["Lluvia de combos"] = {
448667,
448668,
448670,
},
["Siega fantasma"] = {
448669,
},
["[DNT] Hammer and Shield"] = {
448671,
},
["[DNT] Spears"] = {
448676,
},
["[DNT] The Severed Threads Renown Unlock"] = {
448677,
},
["Infrarreptador de la viuda"] = {
448680,
},
["[PH] SpiderUndergroundMount (Green)"] = {
448682,
},
["[DNT] Axes"] = {
448683,
},
["Infrarreptador dinástico"] = {
448685,
},
["Infrarreptador de la corte real"] = {
448689,
},
["[DNT] Summon Chair"] = {
448719,
448720,
448721,
1252027,
1264960,
},
["Radiactividad ácida"] = {
448723,
448728,
},
["Purificar mugre"] = {
448727,
},
["Delayed Kill Credit [DNT]"] = {
448738,
448743,
},
["Mimic Treasure Chest (DNT)"] = {
448762,
},
["[DNT] Black Blood Burst"] = {
448778,
},
["Indumentaria: Traje de buzo profundo"] = {
448781,
},
["Indumentaria: Traje de buzo de la profundidad insondable"] = {
448782,
},
["[DNT] Swabbies Slain"] = {
448783,
},
["Indumentaria: Traje de buzo verde"] = {
448784,
},
["Indumentaria: Traje de buzo cobre"] = {
448785,
},
["Bobina de telaraña"] = {
448786,
448811,
448893,
449092,
449093,
449160,
449457,
449467,
},
["Viejos textos terráneos"] = {
448788,
},
["[DNT] Dakash Knockback Prevention"] = {
448789,
},
["Estrago sagrado"] = {
448791,
1246749,
},
["Guía de batalla desgastada"] = {
448795,
},
["Pociones conservadas"] = {
448797,
},
["GUR Port (DNT)"] = {
448800,
448802,
448806,
},
["Bloodlust Proc Aura [DNT]"] = {
448803,
448805,
453582,
},
["[DNT]Braunpyke Resurrection"] = {
448808,
},
["Potenciación de engullidor"] = {
448810,
},
["Vela de cauterización"] = {
448815,
448819,
},
["Zapato apestoso"] = {
448821,
448823,
450757,
450760,
},
["Zapatos apestosos"] = {
448822,
},
["Jaula de topo"] = {
448825,
448826,
448827,
448829,
},
["Arácnido"] = {
448836,
448838,
},
["Canalización: magia acuática oscura, prelanzamiento con manos, uso estático, a uno mismo"] = {
448839,
},
["Buscador de grupos"] = {
448840,
},
["<DNT> Missile"] = {
448841,
1244530,
1245542,
},
["Niños arathi - Modo difícil"] = {
448842,
},
["Montura pez azul de dios antiguo"] = {
448845,
},
["El Vigilante en las Olas"] = {
448849,
},
["Kah, Leyenda de las Zonas profundas"] = {
448850,
},
["Behemoth corrupto Sondaluz"] = {
448851,
},
["Arrebato profanador"] = {
448852,
},
["[DNT] Range Circles 10,15,30"] = {
448853,
},
["Soltar cargamento"] = {
448855,
},
["Baba de Salien atomizada"] = {
448856,
},
["Furia brutal"] = {
448859,
450777,
},
["Órdenes juramentadas"] = {
448867,
},
["Poción maldita de la suerte"] = {
448868,
459271,
},
["Feromonas extrañas"] = {
448869,
},
["Púa rocosa"] = {
448870,
448877,
448882,
},
["Invocar Cataratas Ancestrales - Taumaturgo"] = {
448871,
},
["Invocar Cataratas Ancestrales - A distancia"] = {
448872,
},
["Invocar Cataratas Ancestrales - Cuerpo a cuerpo"] = {
448874,
},
["Invocar Cantera Velamasa - Taumaturgo"] = {
448875,
},
["Escarpines fúngicos"] = {
448876,
448879,
448881,
},
["Invocar Cantera Velamasa - Cuerpo a cuerpo"] = {
448878,
},
["Invocar Cantera Velamasa - A distancia"] = {
448880,
},
["Invocar Cataratas Ancestrales - Jefe personal"] = {
448883,
},
["Invocar Cantera Velamasa - Jefe personal"] = {
448884,
},
["Frescura fúngica"] = {
448886,
},
["[DNT] Kick Hopper 1"] = {
448890,
},
["[DNT] Kick Hopper 2"] = {
448894,
},
["[DNT] Test Dire Maul West"] = {
448895,
},
["[DNT] Learn Evoker Quest Spells"] = {
448896,
},
["Empujón de cobardía"] = {
448897,
},
["[DNT] Drop memory gem"] = {
448899,
},
["Proyectil umbrío"] = {
448912,
1221207,
1236186,
1237745,
1242824,
1246881,
1263264,
1271094,
1277360,
},
["[DNT] Unseeming Shift Cosmetic - 20"] = {
448917,
},
["Potenciación de vela"] = {
448918,
},
["Llamavela"] = {
448919,
},
["Maravilla ojiplática"] = {
448924,
},
["Catalizador"] = {
448928,
1240814,
1266521,
1295818,
},
["Sombra de la Duda"] = {
448934,
},
["Sombrero fiable"] = {
448937,
448938,
454301,
},
["Sombra encadenada"] = {
448939,
},
["Proyectiles entrópicos"] = {
448940,
1228136,
1228142,
1272158,
},
["Engendro de Beledar"] = {
448941,
},
["Transportar barril de Tragoceniza"] = {
448943,
},
["[DNT] Ping Haranir"] = {
448951,
},
["Smoke Visual [DNT]"] = {
448954,
},
["Recording Data [DNT]"] = {
448958,
},
["Table Work [DNT]"] = {
448968,
},
["Lince imperial bermellón"] = {
448978,
},
["Lince imperial intrépido"] = {
448979,
},
["[PH] ArathiLynxMount (Gold Fur, Yellow Armor)"] = {
448980,
},
["[PH] ArathiLynxMount (White Fur, Purple Armor)"] = {
448981,
},
["[PH] ArathiLynxMount (Black Fur, Black Armor)"] = {
448984,
},
["Resonancia de glifo de surcacielos"] = {
448988,
},
["Recolectar magia"] = {
448991,
},
["Shoveling [DNT]"] = {
448992,
1233777,
},
["Tending to Souls [DNT]"] = {
448993,
},
["[DNT] Unseeming Shift - 10 Stacks"] = {
448996,
448997,
457269,
},
["[DNT] Destroy Storage Rack"] = {
448998,
},
["[DNT] Near Boss"] = {
449000,
},
["Eliminar purga"] = {
449002,
},
["<DNT> Channel Shield"] = {
449028,
},
["[DNT] Wax Giant Cosmetics"] = {
449030,
},
["Lanzar carretilla"] = {
449032,
},
["[DNT] Jaina Ice Beam"] = {
449035,
},
["Reparaciones urgentes"] = {
449036,
},
["Trishi"] = {
449046,
},
["[DNT] Waxy Goo Aura Big"] = {
449052,
},
["Invocar Fosa de Sacrificios - Taumaturgo"] = {
449054,
},
["Invocar Fosa de Sacrificios - A distancia"] = {
449057,
},
["Invocar Fosa de Sacrificios - Cuerpo a cuerpo"] = {
449058,
},
["Invocar Fosa de Sacrificios - Jefe personal"] = {
449060,
},
["Voluntad de Sataiel"] = {
449637,
},
["[DNT] Cosmetic - Thick Chains - Left Hand"] = {
449063,
},
["Pillaje"] = {
449066,
},
["[DNT] Cosmetic - Thick Chains - Right Hand"] = {
449067,
},
["Mecha llameante"] = {
449071,
449089,
450613,
450616,
450619,
},
["Invocar zángano"] = {
449074,
449077,
458273,
458274,
471398,
1216105,
},
["[DNT] Iceberg Aura (RPS)"] = {
449075,
},
["[DNT]Cosmetic - Invisible Channel Beam (No Interrupts)"] = {
449076,
},
["Ride Vehicle (DNT)"] = {
449079,
1236670,
},
["Conversation Aura: Talk/Point/Roarr to PET [DNT]"] = {
449082,
},
["¡Disparar balista!"] = {
449087,
449105,
},
["Gran destreza"] = {
449091,
},
["Empujar sin moverse"] = {
449101,
},
["Arsenal: hojas marinas de Quel'Serrar"] = {
449103,
},
["Arsenal: hojas natofuego de Quel'Serrar"] = {
449104,
},
["Barril de cerveza delicado"] = {
449106,
},
["Floritura artesanal"] = {
449108,
},
["Embate de cargador"] = {
449110,
},
["Tenacidad forjada"] = {
449115,
},
["[DNT] Giant Robot Coming Through (RPS)"] = {
449119,
},
["Sable de guerra Kor'kron"] = {
449126,
},
["Rotura de barrica"] = {
449127,
},
["Sable de guerra Roca Negra"] = {
449132,
},
["[DNT] Nerubian - Carry Empty Extractor Bulb"] = {
449134,
},
["Latigazo despiadado"] = {
449135,
449136,
449139,
},
["Lobo de guerra de centinela"] = {
449140,
},
["Defensor del Santuario de Goldrinn"] = {
449141,
},
["Lobo de guerra kaldorei"] = {
449142,
},
["Balista nerubiana"] = {
449144,
462034,
462523,
},
["[DNT] Ride Candlefly Dangling"] = {
449146,
},
["Fuego + Humo + Sonido"] = {
449147,
},
["Recogida de pertenencias terráneas"] = {
449150,
},
["[DNT] Despawn Candlefly Mount"] = {
449151,
},
["Protocolo de terminación"] = {
449155,
449157,
},
["Ráfaga de cargador"] = {
449156,
},
["Interpretando"] = {
449158,
449333,
453521,
453522,
453523,
453524,
453525,
453526,
453527,
453528,
453529,
453530,
453531,
453532,
453533,
453534,
453535,
453536,
453537,
453538,
453539,
453540,
453541,
453542,
453543,
453544,
453545,
453546,
453547,
453548,
453549,
453550,
453802,
453803,
455132,
466963,
466964,
466965,
466966,
466967,
466968,
466969,
466970,
466971,
466972,
473377,
1224273,
1224274,
1224275,
1224276,
1224277,
1224279,
1226426,
1226429,
1248425,
},
["Ping guardian (DNT)"] = {
449159,
},
["Recuerdos de Azeroth"] = {
449161,
},
["Gracia de la máquina"] = {
449163,
},
["Recompensas multiplicadas por cinco"] = {
449164,
},
["Reto mítico"] = {
449166,
},
["Establecer nivel de piedra angular: 2"] = {
449168,
1289311,
},
["Asistiendo a clase"] = {
449170,
},
["Establecer nivel de piedra angular: 6"] = {
449171,
},
["[DNT] Spawn Cosmetic"] = {
449172,
456053,
1268854,
1295937,
},
["Worgli el Aprensivo"] = {
449173,
},
["Establecer nivel de piedra angular: 4"] = {
449174,
},
["Establecer nivel de piedra angular: 5"] = {
449175,
},
["Establecer nivel de piedra angular: 7"] = {
449176,
},
["Establecer nivel de piedra angular: 8"] = {
449177,
},
["Forja interior"] = {
449178,
},
["Establecer nivel de piedra angular: 9"] = {
449179,
},
["Establecer nivel de piedra angular: 3"] = {
449180,
},
["Espíritu de Ursoc"] = {
449182,
},
["Instintos de la zarpa"] = {
449184,
},
["Conocimiento de la arboleda"] = {
449185,
},
["Isla de Dorn - Taumaturgo"] = {
449186,
},
["Isla de Dorn - Cuerpo a cuerpo"] = {
449187,
},
["Isla de Dorn - A distancia"] = {
449188,
},
["Piel de roble"] = {
449191,
},
["Esporas de olor dulce"] = {
449192,
},
["Forma fluida"] = {
449193,
},
["Invocar Islas de Dorn - Jefe personal"] = {
449194,
},
["Burbuja preciosa"] = {
449196,
},
["Arachnophobia Cancel [DNT]"] = {
449199,
},
["[DNT] \"Making of a Monster\" - Approach Queen Screen Shake & Kill Credit"] = {
449205,
},
["Skitterling - Carry Empty Extractor Bulb [DNT]"] = {
449206,
},
["Flight: Ground Mount Only [DNT]"] = {
449207,
},
["Flight: Ground + Flying Mount [DNT]"] = {
449208,
},
["[DNT] Ping Jaina"] = {
449214,
},
["[DNT] Signal Icebergs"] = {
449220,
},
["[DNT] Signal Bunny"] = {
449224,
},
["[DNT] finish Investigating pt. 3"] = {
449226,
},
["[DNT] Waves"] = {
449227,
},
["Larvas"] = {
449229,
},
["[DNT] Backflip Override Aura"] = {
449232,
},
["Colmillos cáusticos"] = {
449235,
449236,
},
["[DNT] Backflip Override Aura Cancel"] = {
449237,
},
["Maestría en transmutaciones de Khaz Algar"] = {
449238,
449949,
449950,
},
["Dagran - Hacia Vetasombría - Aceptar misión"] = {
449241,
},
["Tormenta de llamas"] = {
449242,
449249,
449252,
449255,
449263,
449266,
},
["Activar objeto - Abierto"] = {
449244,
449338,
449360,
462870,
},
["Floritura tóxica"] = {
449245,
},
["[DNT]Spiderling Ping Spell"] = {
449247,
},
["Toxina de embotamiento mental"] = {
449250,
},
["Arathi Captive Name Override [DNT]"] = {
449253,
},
["Reclamación entrópica"] = {
449254,
},
["Llamada de la Alianza"] = {
449256,
},
["Trompeta de recluta"] = {
449257,
},
["Rufus, el viejo topo"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Morrolodo carmesí"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Revestimiento de veneno"] = {
449273,
1307808,
1307809,
1307811,
},
["Fire Wall Visual [DNT]"] = {
449274,
},
["Potenciación naciente"] = {
449275,
},
["Wupi"] = {
449280,
},
["Puntería de los enanos de Hierro"] = {
449282,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Sigilo de Rasganorte curtido"] = {
449284,
},
["Babas digestivas"] = {
449285,
456910,
471176,
1217441,
1217446,
1217526,
1236643,
1239793,
},
["Mini Manny"] = {
449286,
},
["Cascada de maná"] = {
449293,
449314,
449322,
},
["Llevando suministros: tierra de Rak-Ush nitrogenada"] = {
449294,
},
["[DNT] Carrying Supplies, Interrupted"] = {
449296,
449548,
449552,
},
["Edicto de celeridad"] = {
449297,
},
["Thaumaturgy Decision Aura (DNT)"] = {
449301,
449302,
449303,
449304,
449305,
449306,
449307,
449309,
449310,
449311,
449312,
449313,
449391,
449392,
449393,
},
["[DNT] Player Control - Aura - Force Altered Form - Worgen"] = {
449315,
},
["[DNT] Player Control - Cast - Force Secondary  Form - Cover"] = {
449316,
},
["Sombras de discordia"] = {
449318,
},
["[DNT]Toxic Egg Sac"] = {
449320,
},
["Explosión química"] = {
449323,
464485,
},
["[DNT] Player Control - Aura - Force Visage Form - Dracthyr"] = {
449328,
},
["Un mero contratiempo"] = {
449330,
449336,
460565,
1246023,
},
["Edicto de aguante"] = {
449340,
},
["Edicto de prontitud"] = {
449341,
},
["Edicto de regeneración"] = {
449342,
},
["Edicto de ira"] = {
449343,
},
["[DNT] Thread - Stat Upgrade - Visual"] = {
449345,
452255,
},
["Gracia de la máquina - Daño de impacto"] = {
449348,
},
["Ejecución Furia del Sol"] = {
449349,
},
["Salto de portal del Vacío"] = {
449351,
449353,
},
["[DNT] Carrying Supplies, Delivery"] = {
449352,
449361,
449549,
449551,
449553,
449554,
},
["Colocar coraza y caja de yesca"] = {
449354,
},
["[DNT] Carrying Supplies, Delivery Aura"] = {
449357,
456282,
},
["[DNT] Security Protocol"] = {
449358,
},
["On Quest Accept - Fallside Outpost -  Q1"] = {
449363,
},
["Disfraz de Thrall"] = {
449364,
},
["¡Despejad la cubierta!"] = {
449365,
449368,
},
["Excavador pielrosada"] = {
449369,
},
["¡Sangre y truenos!"] = {
449370,
},
["PH.Jump"] = {
449372,
},
["Ping Adds [DNT]"] = {
449373,
},
["Mushroom Bounce Enabled (DNT)"] = {
449375,
},
["Códice de los Caminantes del Sol"] = {
449382,
},
["Ascended Add Name Override [DNT]"] = {
449384,
},
["¡Lanza las redes!"] = {
449385,
449387,
449388,
},
["Birraterialización sinergética"] = {
449386,
},
["[DNT] Name Override: Berrund"] = {
449389,
},
["Incandescencia gloriosa"] = {
449394,
451073,
451223,
},
["Disfraz de Illidan"] = {
449395,
1253947,
},
["No estáis preparados"] = {
449396,
},
["[DNT] Stormriders Despawn"] = {
449401,
},
["[DNT] Stormriders Fade"] = {
449402,
},
["Merodeador mascota"] = {
449403,
},
["[DNT] Stormriders Trigger Fade"] = {
449404,
},
["Vignette Chest Spawn (DNT)"] = {
449405,
},
["Cuerno de guerra de recluta"] = {
449406,
},
["Llamada de la Horda"] = {
449407,
},
["[DNT] Spy Trail"] = {
449408,
},
["Encanto de la bestia del subsuelo"] = {
449410,
449710,
},
["Expulsión incendiaria"] = {
449411,
451492,
},
["Saborear el momento"] = {
449412,
},
["Cabrolito de pizarra"] = {
449415,
},
["Cabrolito de pellejo de ébano"] = {
449416,
},
["Cabrolito de esquisto"] = {
449418,
},
["[PH] Proto Ram Earthen (White Skin, Grand Horns, White Saddle)"] = {
449419,
},
["[PH] Proto Ram Earthen (Sand Skin, Grand Horns, Dark Saddle)"] = {
449421,
},
["[DND] Generic Trading Post Quest Suppression"] = {
449423,
1232814,
},
["Teletransporte a Scholomance"] = {
449424,
473447,
473563,
},
["Teletransporte al Monasterio Escarlata"] = {
449428,
473446,
473562,
},
["[DNT] Player Mounts Shraubendre - 10"] = {
449442,
},
["Aluvión de arrabio"] = {
449444,
449446,
449448,
449449,
449470,
449471,
},
["[DNT] \"Here's the Plan\" - Faerin Wearing Shield"] = {
449445,
},
["[DNT] Boss Cave Effect Aura"] = {
449450,
},
["Corazón robado"] = {
449454,
},
["[DNT] Missing Object Gold Aura"] = {
449458,
},
["[DNT] Investigation Prompt"] = {
449460,
},
["[DNT] Isle of Dorn - Sound Squisher - Game Object"] = {
449462,
},
["Cosmetic - Reading Book [DNT]"] = {
449464,
},
["[PH] Silver Armored Fel Bat Gladiator Mount"] = {
449465,
},
["Murciélago vil de Gladiador forjado"] = {
449466,
},
["Corazón destrozado"] = {
449469,
449476,
},
["Olisqueador asustadizo"] = {
449472,
},
["Chispa de arrabio"] = {
449474,
},
["Olisquitos"] = {
449475,
},
["Guacamole"] = {
449477,
},
["Me quiere..."] = {
449480,
},
["No me quiere..."] = {
449481,
},
["[DNT] Boss Room Area Aura"] = {
449482,
},
["Charco de chispas de arrabio"] = {
449483,
},
["(DNT) Kill Credit: Nerubian Flyer Taken (MA)"] = {
449491,
},
["Llevando suministros: galletas asesinas de alimañas"] = {
449493,
},
["Llevando suministros: mapas topográficos no censurados"] = {
449500,
},
["Racimo de místico fungárico"] = {
449504,
449753,
449856,
},
["[DNT] Reverse Cast"] = {
449505,
},
["[DNT] Summon Adventurer"] = {
449506,
},
["[DNT] Image"] = {
449507,
},
["Servicio de retorno de Nostwin"] = {
449508,
449510,
1225968,
1225969,
},
["Aguijonero crepitante del Foldeceniza"] = {
449511,
},
["[DNT] Remove Mirror"] = {
449512,
},
["Cenizamiel aguijoneascuas"] = {
449513,
},
["[DNT]Lit up Candle02"] = {
449514,
},
["[DNT]Lit up Candle03"] = {
449515,
},
["[DNT]Lit up Candle04"] = {
449516,
},
["Steam Vent Channel [DNT]"] = {
449517,
},
["[DNT]Lit up Candle05"] = {
449518,
},
["[DNT]Lit up Candle06"] = {
449519,
},
["[DNT]Lit up Candle07"] = {
449521,
},
["[DNT]Lit up Candle08"] = {
449523,
},
["Teletransporte al Trono del Saber"] = {
449526,
},
["[DNT]Cosmetic Flavor"] = {
449529,
},
["[DNT] Fuel Loot Credit"] = {
449533,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Teleport to Start"] = {
449534,
},
["Cadena de magma"] = {
449535,
},
["Arrollado para saltar como un resorte"] = {
449537,
449538,
},
["[DNT]Ping Nearby Worms"] = {
449539,
},
["Garfio sangriento de cazador de lo profundo"] = {
449541,
449877,
449885,
449886,
},
["[DNT] Player Detection Aura"] = {
449544,
},
["Carga venenosa"] = {
449545,
449546,
},
["Llevando suministros: jarrete de kobismal a la sal"] = {
449547,
},
["Cría de zarpa lanuda"] = {
449550,
},
["[DNT] Cosmetic Bottle Throw"] = {
449557,
1227674,
},
["Incendiar el futuro"] = {
449558,
},
["Dardo nerubiano de punta envenenada"] = {
449563,
449892,
},
["Llamas reparadoras"] = {
449564,
},
["Filetear"] = {
449567,
},
["Hierbas mercúricas"] = {
449571,
},
["Hierbas agoreras"] = {
449572,
},
["Coalescencia mercúrica"] = {
449573,
},
["Coalescencia ominosa"] = {
449574,
},
["Coalescencia volátil"] = {
449575,
},
["Llevando suministros: troncos de larva"] = {
449576,
},
["Indumentaria: Expositor de capas de aspirante insepulto"] = {
449577,
449755,
449773,
},
["Incubación deliberada"] = {
449578,
},
["Talentos heroicos"] = {
449579,
},
["Llevando suministros: guerraseda de contrabando"] = {
449580,
},
["Incubación temeraria"] = {
449581,
449593,
449594,
449595,
},
["Más ligero que el aire"] = {
449582,
449586,
449590,
449609,
},
["Llevando suministros: material de chantaje difamatorio"] = {
449583,
},
["Indumentaria: Expositor de capas de Gladiador insepulto"] = {
449588,
},
["Llevando suministros: polvo nutritivo de octobayas"] = {
449589,
},
["Llevando suministros: Accesorios de caparazón modulares"] = {
449591,
},
["Web State VFX [DNT]"] = {
449592,
449652,
449656,
},
["Esferamancia"] = {
449596,
},
["Destripar y trinchar"] = {
449604,
},
["Llevando suministros: generadores de probabilidades poliédricos"] = {
449605,
},
["Llevando suministros: \"piezas de cerámica\" (INFLAMABLES)"] = {
449607,
},
["Llevando suministros: registros de la posada con notas"] = {
449608,
},
["Llevando suministros: ganado de babosas sangrientas"] = {
449611,
},
["Llevando suministros: riendas de brutosaurio"] = {
449612,
},
["Echoing Connection"] = {
449613,
452215,
},
["[DNT] Cosmetic - Woven Cocoon State"] = {
449618,
1232648,
},
["Recuerdo de Al'ar"] = {
449619,
},
["Enseñanzas de los necrólitos"] = {
449620,
450563,
},
["Combinar recuerdos"] = {
449621,
449623,
449628,
},
["Comunicación de telaraña"] = {
449622,
},
["Anatema del alma"] = {
449624,
450538,
},
["Cría de dragón del emperador astral"] = {
449626,
},
["Lecciones de debilitación"] = {
449627,
},
["Fervor demoníaco"] = {
449629,
},
["Siega perversa"] = {
449631,
449826,
},
["Imbuir recuerdos"] = {
449639,
},
["Swarm Area Trigger Visual [DNT]"] = {
449641,
},
["Bomba de asedio ígneo"] = {
449655,
449662,
449663,
},
["[DNT] Boss Defeat"] = {
449659,
},
["[DNT] Client Scene Start"] = {
449660,
},
["Reventón del Vacío"] = {
449664,
1218319,
},
["[DNT] Hold + Repair Titan Projector"] = {
449665,
},
["Aceite para armas antiguo"] = {
449666,
451302,
451437,
463198,
},
["Spider wearing Bucket Hat [DNT]"] = {
449683,
},
["Maza de magma"] = {
449687,
457539,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Despertar fundido"] = {
449689,
451965,
},
["[DNT] Summon - 03 - Done"] = {
449691,
},
["[DNT] Maintain Summons 03 - Done"] = {
449692,
},
["[DNT] Summon - Done"] = {
449694,
},
["[DNT] Maintain Summons - Done"] = {
449695,
},
["Ola terrorífica devastadora"] = {
449696,
449774,
},
["Hojas imbuidas"] = {
449697,
},
["Herida de hoja envenenada"] = {
449698,
},
["Amigos en la oscuridad"] = {
449703,
},
["Herida de hoja del Vacío"] = {
449705,
449732,
},
["Esclavitud eterna"] = {
449707,
},
["Baliza de enjambre"] = {
449711,
449713,
449716,
},
["Telarañas del abductor"] = {
449712,
},
["Larva comilona"] = {
449714,
449717,
449728,
},
["Invocar caja de herramientas"] = {
449718,
},
["Protección de guardatormenta"] = {
449721,
449724,
},
["[DNT] Hitsquad Summon"] = {
449723,
449725,
449727,
449760,
},
["Destello de Fuegoluz"] = {
449726,
},
["Destruir crisálida"] = {
449730,
449745,
449746,
449748,
449749,
},
["Espasmos de hambre"] = {
449733,
449751,
449754,
449757,
449758,
},
["Erupción ácida"] = {
449734,
452806,
462555,
},
["Limpieza de tuberías"] = {
449761,
},
["Comer hierba"] = {
449763,
1295094,
},
["Radiant Fuel Crystal [DNT]"] = {
449766,
459712,
},
["[DNT] Radiant Fuel Crystal Summon Visual"] = {
449775,
},
["Emboscada tóxica"] = {
449776,
449786,
},
["(DNT) Elemental Aura"] = {
449779,
},
["[DNT]Summon Worm"] = {
449787,
},
["Campo de entrenamiento de gusanos"] = {
449789,
},
["Coalescencia cristalina"] = {
449792,
},
["Alma suculenta"] = {
449793,
},
["Glintwick Candle Gems [DNT]"] = {
449794,
},
["Halo divino"] = {
449806,
},
["Cornaconcha con ojos de rubí"] = {
449807,
},
["Concha de batalla de Rak-Ush"] = {
449808,
},
["Cornaconcha verde"] = {
449809,
},
["Cornaconcha canela"] = {
449810,
},
["Rezar a la llama"] = {
449812,
449845,
},
["Arena abrasiva"] = {
449815,
},
["Llamada de auxilio"] = {
449817,
449818,
449829,
449831,
},
["[DNT] Shadow Power Suit Death"] = {
449819,
},
["Poderío descomunal"] = {
449821,
},
["Golpe revolucionado"] = {
449828,
},
["Saltajunglas de expedicionario"] = {
449833,
},
["Torrente hirviente"] = {
449834,
449835,
},
["[DNT] Volatile Fuel Barrel Smoke"] = {
449841,
},
["Impaling Spike Visual"] = {
449850,
},
["Contraseña rúnica de la taberna clandestina"] = {
449854,
},
["Evento si se completan ambos objetivos"] = {
449855,
},
["Lanzar MM + renombre"] = {
449863,
},
["Llevando objetos arathi"] = {
449867,
449868,
},
["Compresión de energía"] = {
449874,
},
["[DNT] 11.0 Z1 - Max Level - 12 - Teleport to Start"] = {
449875,
},
["Relámpago cargado de jade"] = {
449878,
},
["Pheromone Cast [DNT]"] = {
449897,
},
["[DNT] Shooting Over"] = {
449906,
449917,
},
["[DNT] Rear Ouchpatcher Anim Aura"] = {
449909,
},
["Detonate Fuel Crystals Timer [DNT]"] = {
449910,
},
["Horizonte oscurecedor"] = {
449912,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex - Geode (HCR)"] = {
449918,
},
["Aullido del alfa"] = {
449937,
},
["Caos reluciente"] = {
449938,
},
["Apocalipsis ácido"] = {
449940,
449943,
449944,
449945,
449959,
449962,
},
["Instrucciones crípticas"] = {
449946,
449948,
},
["Realineando convergencia divergente del Nexo"] = {
449947,
},
["(DNT) Arcane Puzzle Solved"] = {
449951,
},
["Emisión de forja de maná errante"] = {
449952,
462341,
},
["Cristal Arcano"] = {
449953,
},
["Enlace cargado etéreo"] = {
449954,
},
["Discussion - Available to Talk (DNT)"] = {
449955,
},
["Set Partner Var (DNT)"] = {
449956,
},
["Carnaza fresca"] = {
449960,
},
["Tácticas demoníacas mejoradas"] = {
449961,
453800,
},
["[DNT] Ride Trap Vehicle"] = {
449963,
},
["Descarga del pantano"] = {
449965,
470582,
},
["Cuerda de rescate"] = {
449968,
450300,
1289675,
},
["[DNT] Sinking Guard Rescued"] = {
449969,
},
["[DNT]Nexus Priestess Conversation"] = {
449971,
},
["[DNT] Rescue Guard Area Trigger Aura"] = {
449977,
},
["Energización de Anub'arash"] = {
449981,
},
["[DNT] PING"] = {
449984,
452824,
457789,
1217186,
1226881,
1245327,
1263432,
},
["Flag Blocker Quest [DNT]"] = {
449988,
},
["Aura de reinicio del rastreador de astillas"] = {
449989,
},
["[DNT]Raid Boss Conversation"] = {
449991,
},
["Rostro corrupto"] = {
449992,
},
["Ráfaga punzante"] = {
449993,
},
["Explosión sinfónica"] = {
450003,
},
["Chispa de magi"] = {
450004,
453898,
453911,
453912,
453925,
454016,
},
["Energización de Takazj Giramadeja"] = {
450008,
},
["Invocar profundidad enloquecedora - A distancia"] = {
450016,
},
["Invocar profundidad enloquecedora - Cuerpo a cuerpo"] = {
450017,
},
["Invocar profundidad enloquecedora - Taumaturgo"] = {
450018,
},
["Invocar profundidad enloquecedora - Jefe personal"] = {
450019,
},
["Normalizando el colector de energon del transportador"] = {
450025,
},
["Correteo y salto"] = {
450039,
450045,
450061,
},
["Explosión de tripas"] = {
450055,
},
["Iniciar exploración de la Isla de Dorn"] = {
450056,
},
["[DNT] Clear Webs"] = {
450057,
464579,
},
["Iniciar exploración de las Cavernas Resonantes"] = {
450058,
},
["Iniciar exploración de Santificación"] = {
450059,
},
["Iniciar exploración de Azj-Kahet"] = {
450060,
},
["Iniciar Teatro"] = {
450062,
},
["Iniciar Olfatear"] = {
450063,
},
["Lanzar Propagar la Luz"] = {
450064,
},
["Notoriedad"] = {
450065,
},
["[DNT] Backup Guardian"] = {
450068,
450069,
},
["Spawn Impact [DNT]"] = {
450070,
},
["Cancel Backup [DNT]"] = {
450071,
},
["Atrapado en una red"] = {
450075,
450076,
450808,
},
["Trabazón de lo profundo"] = {
450082,
450087,
},
["Maldición de entropía"] = {
450095,
},
["Angustia manifestada"] = {
450096,
454556,
},
["Sincronizar gema prismática"] = {
450099,
},
["[DNT] AFK Aura"] = {
450112,
},
["[DNT] Summon Fog Creature"] = {
450117,
},
["Golpe de las Sombras de Nx"] = {
450119,
},
["[DNT] Summon Loader"] = {
450120,
},
["Acometida de tempestad"] = {
450121,
450124,
},
["[DNT] Player Mounts Shraubendre - 15"] = {
450123,
},
["Aluvión de veneno"] = {
450125,
450126,
450127,
450764,
},
["Desolación entrópica"] = {
450129,
},
["Resbalón de babas"] = {
450130,
},
["Aluvión gélido"] = {
450134,
450135,
450136,
},
["Protocolos de inercia"] = {
450139,
},
["Tajo de Escarcha de Vx"] = {
450151,
450158,
450340,
},
["Carga barrifango"] = {
450153,
450177,
450178,
},
["Reflejos premurosos"] = {
450154,
450156,
},
["[DNT] Blocking Aura"] = {
450160,
},
["Eliminar Cambio de nombre de ZZ- 01-47 al abandonar"] = {
450164,
},
["[DNT]Generic Power Bar Color - Rage"] = {
450167,
450168,
},
["Resonancia del alma-mundo"] = {
450173,
},
["Convicción radiante"] = {
450179,
},
["[DNT] Generic Power Bar Color - Rage"] = {
450181,
},
["Salto burbujeante"] = {
450182,
450186,
468003,
},
["Alineación superior"] = {
450184,
},
["Zarpazos en salto"] = {
450196,
450200,
450205,
},
["Munición abisal"] = {
450206,
454004,
},
["Amplificación estelar"] = {
450212,
450214,
},
["Núcleo de aleación"] = {
450216,
},
["Aleación cargada"] = {
450217,
},
["Aleación santificada"] = {
450218,
},
["Aleación de colmilloférreo"] = {
450219,
},
["Escarpes de forja eterna"] = {
450220,
},
["Coraza de forja eterna"] = {
450221,
},
["Gran cinturón de forja eterna"] = {
450222,
},
["Defensor de forja eterna"] = {
450223,
},
["Yelmo de forja eterna"] = {
450224,
},
["Quijotes de forja eterna"] = {
450225,
},
["Avambrazos de forja eterna"] = {
450226,
},
["Espaldares de forja eterna"] = {
450227,
},
["Guanteletes de forja eterna"] = {
450228,
},
["Apuñaladora de forja eterna"] = {
450229,
},
["Daga de forja eterna"] = {
450230,
},
["Tizona de forja eterna"] = {
450231,
},
["Guja de guerra de forja eterna"] = {
450232,
},
["Maza de forja eterna"] = {
450233,
},
["Gran hacha de forja eterna"] = {
450234,
},
["Espada embrujada cargada"] = {
450235,
},
["Hacha rúnica cargada"] = {
450236,
},
["Machacacaras cargado"] = {
450237,
},
["Mandoble cargado"] = {
450238,
},
["Alabarda cargada"] = {
450239,
},
["Trituradora cargada"] = {
450240,
},
["Convocadora cargada"] = {
450241,
},
["Cercenadora cargada"] = {
450242,
},
["Pasos santificados"] = {
450245,
455211,
455212,
455214,
},
["Baluarte de Beledar"] = {
450246,
457591,
457592,
457593,
},
["Estilete succionador"] = {
450250,
453573,
458624,
458630,
},
["Estilete de colmilloférreo"] = {
450251,
},
["Dirk de colmilloférreo"] = {
450252,
},
["Espada de colmilloférreo"] = {
450253,
},
["Nudillos de colmilloférreo"] = {
450254,
},
["Gran maza de colmilloférreo"] = {
450255,
},
["Hacha de colmilloférreo"] = {
450256,
},
["Gran hacha de colmilloférreo"] = {
450257,
},
["Escarpes de placas de dragador"] = {
450258,
},
["Coraza de placas de dragador"] = {
450259,
},
["Gran cinturón desarrollado de dragador"] = {
450260,
},
["Defensor desarrollado de dragador"] = {
450261,
},
["Yelmo desarrollado de dragador"] = {
450262,
},
["Quijotes desarrollados de dragador"] = {
450263,
},
["Avambrazos de placas de dragador"] = {
450264,
},
["Espaldares desarrollados de dragador"] = {
450265,
},
["Guanteletes desarrollados de dragador"] = {
450266,
},
["Hoz competente"] = {
450267,
},
["Piqueta competente"] = {
450268,
},
["Cuchillo para desollar competente"] = {
450269,
},
["Juego de agujas competente"] = {
450270,
},
["Cuchillo de peletería competente"] = {
450271,
},
["Herramientas de peletería competentes"] = {
450272,
},
["Martillo de herrería competente"] = {
450273,
},
["Caja de herramientas de herrero competente"] = {
450274,
},
["Hoz de artesano"] = {
450275,
},
["Piqueta de artesano"] = {
450276,
},
["Cuchillo para desollar de artesano"] = {
450277,
},
["Juego de agujas de artesano"] = {
450278,
},
["Cuchillo de peletería de artesano"] = {
450279,
},
["Herramientas de peletería de artesano"] = {
450280,
},
["Martillo de herrería de artesano"] = {
450281,
},
["Caja de herramientas de herrero artesano"] = {
450282,
},
["Martillo de maestro terráneo"] = {
450283,
},
["Armazón forjado"] = {
450284,
},
["Piedra de afilar de colmilloférreo"] = {
450285,
},
["Piedra de amolar de colmilloférreo"] = {
450286,
},
["Contrapeso de colmilloférreo"] = {
450287,
},
["Armazón ajustable"] = {
450288,
},
["Armazón templado"] = {
450289,
},
["Martillo de reparaciones de forja de núcleo"] = {
450291,
455531,
},
["Llave esqueleto de forja de núcleo"] = {
450292,
455532,
},
["Grajero"] = {
450294,
450305,
450315,
473232,
},
["Monasterio"] = {
450295,
450306,
450316,
},
["Kóbold"] = {
450296,
450307,
450317,
},
["[DNT] Rescue Rope Ping"] = {
450298,
1289677,
},
["[DNT] Rescue Rope Beam"] = {
450299,
1289725,
},
["Ciudad Tejida"] = {
450301,
450309,
450320,
},
["Lagar de Tragoceniza"] = {
450302,
450310,
450321,
},
["Ara-Kara"] = {
450303,
450311,
450322,
},
["Rompealbas"] = {
450304,
450312,
450323,
463434,
463437,
463445,
},
["Máquina del Despertar"] = {
450314,
},
["Jefe del mundo + poco comunes"] = {
450326,
},
["Drinking Tea (Sitting) [DNT]"] = {
450327,
},
["Banda normal"] = {
450328,
},
["Banda heroica"] = {
450329,
},
["Frío de la muerte"] = {
450331,
454371,
454379,
},
["Ímpetu batiente"] = {
450334,
450335,
450342,
},
["Tejido real"] = {
450337,
450341,
},
["Lanzavelas"] = {
450344,
463577,
},
["[DNT] RP Chat Bubble on Merrix"] = {
450351,
},
["[DNT] End Conversation"] = {
450363,
450371,
471290,
471291,
},
["[DNT] RP Chat Bubble on Lufsela"] = {
450370,
},
["No mires atrás"] = {
450373,
451447,
},
["Disparos extrapolados"] = {
450374,
},
["Precisión de centinela"] = {
450375,
},
["Soltar y recargar"] = {
450376,
},
["Marginación"] = {
450378,
450845,
},
["Pulso vigorizante"] = {
450379,
451173,
},
["Ojos cerrados"] = {
450381,
},
["Arsenal sinfónico"] = {
450383,
451194,
},
["Wounded Militia Despawn Timer [DNT]"] = {
450396,
},
["Hoja despiadada"] = {
450400,
},
["+20 p. de pesca de Khaz Algar"] = {
450401,
},
["Anélido susurrante"] = {
450402,
},
["[DND] Talk"] = {
450413,
},
["Kill Credit: Warding Shadelings [DNT]"] = {
450415,
},
["Inspiración umbría"] = {
450418,
450419,
},
["[DNT] Puzzle Indicator Light Aura"] = {
450420,
450422,
450423,
},
["Goteo viscoso"] = {
450424,
450425,
450439,
},
["Competencia en chi"] = {
450426,
},
["Instintos marciales"] = {
450427,
},
["Descarga de saliva"] = {
450428,
450430,
},
["Colisión de conductor de vela"] = {
450429,
},
["Ascensión final"] = {
450435,
450436,
1292778,
1292779,
1292780,
1297075,
1297372,
1297380,
1298400,
},
["Percussive Maintanence [DNT]"] = {
450438,
},
["Spear Stalker Visual (Area Trigger)"] = {
450444,
},
["[DNT] Haywire Bot Knockback"] = {
450445,
},
["[DNT] Periodic Knockback Aura"] = {
450446,
},
["Paz y prosperidad"] = {
450448,
},
["Caparazón regenerativo"] = {
450449,
},
["Acometida salvaje"] = {
450450,
},
["Machaque con garras"] = {
450451,
455305,
},
["Rugido tectónico"] = {
450454,
450473,
},
["[DNT] Open Present"] = {
450455,
},
["[DNT] Present Selector"] = {
450456,
},
["[DNT] Present Visuals - Unopened"] = {
450465,
},
["Jersey cálido del Festival de Invierno"] = {
450467,
450525,
450649,
},
["Tripulación del Triturador"] = {
450468,
450549,
450555,
450556,
450557,
450562,
450768,
},
["Conjunto de armas del Gran Padre Invierno"] = {
450470,
450679,
450771,
},
["Conjunto de trenecitos veloces"] = {
450471,
},
["Arsenal: garrote de florinferno"] = {
450472,
},
["Arsenal: martillo de florinferno"] = {
450474,
},
["Arsenal: cuchillo de florinferno"] = {
450475,
},
["Arsenal: varita de florinferno"] = {
450476,
},
["Arsenal: arma de asta de florinferno"] = {
450477,
},
["Arsenal: escudo de florinferno"] = {
450478,
},
["Arsenal: bastón de florinferno"] = {
450479,
},
["Arsenal: arco de florinferno"] = {
450481,
},
["Arsenal: guja de guerra de florinferno"] = {
450482,
},
["Arsenal: espada de florinferno"] = {
450484,
},
["Arsenal: espada magna de florinferno"] = {
450485,
},
["Arsenal: hacha de florinferno"] = {
450486,
},
["Arsenal: rama de florinferno"] = {
450487,
},
["¡Beee!"] = {
450488,
450490,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Raise Fist and Kneel (Hufton)"] = {
450489,
},
["Levantando roca"] = {
450491,
},
["Rugido horrendo"] = {
450492,
},
["Channel: LootHold [DNT]"] = {
450494,
},
["[DNT] Rock Jump Knockback"] = {
450498,
},
["Babas debilitantes"] = {
450505,
472128,
},
["Aspecto de armonía"] = {
450508,
450521,
450526,
450531,
450567,
450711,
450763,
450769,
},
["Ira giratoria"] = {
450513,
450515,
},
["Alcance del viento"] = {
450514,
},
["Red de pescador"] = {
450519,
450524,
450537,
450540,
450544,
450676,
450682,
450685,
450691,
450693,
450725,
450727,
450733,
450735,
450736,
450737,
450745,
450758,
450773,
457881,
457887,
457921,
457922,
460661,
},
["Agilidad saltarina"] = {
450520,
},
["Triturar realidad"] = {
450530,
450543,
450582,
450822,
},
["[DNT] Push Quest"] = {
450533,
451134,
451135,
451136,
451138,
451139,
451140,
451141,
451142,
451143,
451144,
451145,
451146,
451147,
451148,
451149,
451150,
451151,
451152,
451153,
451154,
451155,
451156,
451157,
451158,
451159,
451161,
451162,
451163,
451164,
451165,
451166,
451167,
451168,
451170,
451171,
451172,
1246445,
},
["[DNT] Lure Credit"] = {
450539,
},
["Invocar gólems teledirigidos"] = {
450542,
},
["Égida enredada"] = {
450546,
},
["Al aceptar misión - Foldefrey - Al aceptar - M2"] = {
450547,
},
["Pasos de jade"] = {
450552,
450553,
},
["Armonía de los cielos"] = {
450558,
},
["Ráfaga de Churrusquito"] = {
450565,
452712,
452713,
},
["Llamar a terror de telarañas"] = {
450568,
457949,
472002,
472158,
472159,
},
["Flujo de chi"] = {
450569,
450571,
450572,
450574,
450581,
450584,
450586,
},
["Terror de telarañas"] = {
450573,
450575,
450578,
450592,
465878,
},
["Eyección de residuos"] = {
450605,
},
["Bala de Cano"] = {
450611,
452707,
452708,
},
["Aluviones de golpes"] = {
450615,
470670,
1309590,
1309591,
1309605,
1309621,
1309625,
},
["Cohete de Traguito"] = {
450621,
452718,
452719,
},
["Arte presto"] = {
450622,
450627,
},
["Reproducción completada"] = {
450623,
},
["Determinación celestial"] = {
450638,
},
["Toxified Veins"] = {
450660,
},
["Reacción cáustica"] = {
450661,
},
["Runas desintegradoras"] = {
450677,
450861,
450862,
450863,
},
["Púas dentadas"] = {
450681,
450710,
450712,
450714,
},
["Llevar cubo de menas"] = {
450683,
},
["Attack Duel [DNT]"] = {
450694,
},
["KCtP: Citizen Interviewed Tally [DNT]"] = {
450695,
},
["\"Los 50 versos del temple\""] = {
450696,
},
["\"Los 50 versos de la radiancia\""] = {
450699,
},
["Temple interior"] = {
450706,
},
["Furia enfocada"] = {
450707,
},
["Resguardo de devoción"] = {
450719,
},
["Vesania de devoción"] = {
450721,
},
["Poder explosivo"] = {
450726,
458302,
},
["Efusión de relámpagos"] = {
450729,
},
["Roca flamígera"] = {
450730,
450741,
450742,
450744,
},
["[DNT] Baelgrim's Fall Phase"] = {
450732,
},
["[DNT] Level 60 XP Amp"] = {
450740,
},
["Aullido abisal"] = {
450756,
464930,
},
["[DNT] Kill Credit: Readying"] = {
450765,
},
["Descarga de miel"] = {
450766,
},
["Galleta de superviviente"] = {
450770,
},
["Agua purificada de superviviente"] = {
450774,
},
["Sistema de profundidades - Tesoro despojado"] = {
450776,
},
["[DNT] Haimaz Dismount Ladder"] = {
450778,
},
["Chorro arremolinado"] = {
450779,
450785,
450788,
450797,
450799,
},
["Cheer [DNT]"] = {
450780,
},
["Conjunto de trenes veloces"] = {
450782,
450803,
},
["Lanzamiento de perfume"] = {
450783,
450784,
450791,
},
["Salva de venenoceniza"] = {
450786,
},
["[DNT] Ore stack cast visuals"] = {
450787,
},
["Descarga de entropía"] = {
450790,
450792,
450795,
},
["Poción de sanación de superviviente"] = {
450794,
},
["Poción de maná de superviviente"] = {
450802,
},
["Llamapresta"] = {
450807,
},
["Rifle de cohetes de jinete rojo"] = {
450809,
450815,
450816,
450829,
},
["Pluma cinérea"] = {
450813,
},
["Mina lanza"] = {
450817,
},
["Lluvia de luz de vela"] = {
450823,
},
["Proyector de sombras de exploración del visir."] = {
450825,
},
["Vesania de fuego"] = {
450831,
453385,
},
["Hold Broom [DNT]"] = {
450833,
459530,
},
["Cicatriz cósmica"] = {
450834,
},
["Proyector de sombras de exploración del general"] = {
450837,
},
["Succionar embozo de tormenta"] = {
450843,
},
["Proyector de sombras de exploración de la Tejedora"] = {
450844,
},
["[DNT] Robot Approach Convo"] = {
450868,
},
["[DNT] Robot Takeoff Convo"] = {
450869,
},
["Gambito armónico"] = {
450870,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
450871,
},
["Espinas inagotables"] = {
450872,
450873,
450886,
450887,
450898,
},
["Manifestación"] = {
450875,
},
["Sello del priorato"] = {
450877,
},
["Atravesando las sombras"] = {
450878,
450879,
},
["See Chest (DNT)"] = {
450880,
},
["Reforzado por la Luz"] = {
450882,
},
["Arrojar cenizaguijón"] = {
450885,
},
["[DNT] Trigger Convos"] = {
450888,
450894,
},
["Estratagema equilibrada"] = {
450889,
451508,
451514,
},
["Impacto de queso"] = {
450890,
},
["Lanzar queso"] = {
450891,
},
["Jarabe infinito"] = {
450892,
},
["Vehículo lanzaqueso"] = {
450893,
},
["Grumoso"] = {
450895,
},
["[DNT] Conversation Auras"] = {
450896,
},
["Llamar a la colmena"] = {
450899,
},
["Presa de algas"] = {
450906,
},
["Tornado de arena"] = {
450907,
},
["[DNT] Flap Upward Hint"] = {
450911,
},
["Senda del resurgimiento"] = {
450912,
451084,
},
["Caparazón imbuido de sangre"] = {
450914,
},
["Olor fresco"] = {
450918,
1217574,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - OmniCast and Cower (Hufton)"] = {
450919,
},
["Luz rebosante"] = {
450923,
450926,
450928,
},
["Agarre de la montaña"] = {
450924,
450929,
451696,
},
["Explosión de crías"] = {
450927,
},
["Spore Proc (DNT)"] = {
450932,
},
["Maldición del mártir"] = {
450933,
},
["Campana de hostigamiento"] = {
450939,
},
["Carga de cenizas"] = {
450941,
450946,
450948,
450955,
},
["Suelo carbonizado de ceniza"] = {
450957,
},
["Lo mejor de Cutri"] = {
450959,
},
["[DNT] Drop 1 ore"] = {
450963,
},
["Senda de los mil golpes"] = {
450965,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - OUTSIDE POI 2. PING BACK TO VEHICLE"] = {
450966,
},
["11.0 Z2 - Max Level - CH3 - Q2 - OUTSIDE POI - Goblin Detect Kick"] = {
450967,
},
["Machacador triturador"] = {
450968,
450971,
450975,
450977,
451012,
},
["Smash Crate [DNT]"] = {
450972,
},
["Vela escupechispas"] = {
450974,
450995,
},
["Old God Aura to Boss"] = {
450976,
},
["Orgullo de Pandaria"] = {
450979,
},
["Destrozar existencia"] = {
450980,
451016,
451080,
},
["Proteger y servir"] = {
450984,
},
["Liderar desde el frente"] = {
450985,
451058,
472743,
},
["Contra todo pronóstico"] = {
450986,
451061,
},
["Ojo de veterano"] = {
450987,
},
["Entrenamiento eficiente"] = {
450989,
},
["Precisión marcial"] = {
450990,
},
["Entrenamiento predictivo"] = {
450992,
451230,
},
["Vigilancia atenta"] = {
450993,
451233,
},
["Sabiduría de la muralla"] = {
450994,
451242,
452684,
452685,
452688,
1250493,
1250495,
1250530,
1250961,
1272821,
},
["Chispa de presagios fracturada"] = {
450997,
},
["Haz quiebravoluntades"] = {
450998,
451001,
451004,
451005,
451010,
},
["Blazing Oil Summon [DNT]"] = {
450999,
},
["Cocinando con los Golpeacero"] = {
451000,
451187,
452293,
},
["Aceite abrasador"] = {
451002,
},
["[DNT] Player Mounts Shraubendre - 11"] = {
451007,
},
["Debug"] = {
451009,
},
["Influencia de orador opresivo"] = {
451011,
},
["Propósito claro"] = {
451017,
451181,
},
["[DNT] Feign Death State"] = {
451019,
1224353,
},
["Carga de aluvión"] = {
451021,
1237196,
1262605,
},
["[DNT] Kill Credit  - To Bridge Earth and Sky"] = {
451022,
},
["[DNT] WQ Summon Skardyn T0"] = {
451025,
},
["[DNT] Ping Haimaz"] = {
451028,
},
["Mantra de tenacidad"] = {
451029,
},
["Mantra de pureza"] = {
451036,
451253,
451452,
},
["Alma Arcana"] = {
451038,
453413,
1223522,
},
["Vigor del tigre"] = {
451041,
},
["Rugido de los cielos"] = {
451043,
452701,
},
["Descarga de babamiel"] = {
451044,
},
["[DNT] Ore Timer Visual"] = {
451045,
},
["El don de regalar"] = {
451046,
451051,
451054,
451056,
},
["Absorción de salud"] = {
451047,
465568,
},
["[DNT] Dropped Ore Picked Up"] = {
451048,
},
["Vehículo lanzaagua"] = {
451053,
},
["Is Moving (DNT)"] = {
451059,
},
["Moving Check (DNT)"] = {
451062,
},
["A las puertas de la muerte"] = {
451063,
},
["Colegas melíferos"] = {
451064,
451065,
},
["<DNT> Push Loot"] = {
451066,
451068,
463137,
463139,
463159,
463160,
},
["Mazo sureki"] = {
451069,
451072,
451422,
451908,
},
["Buscador de bandas"] = {
451081,
},
["Telarañas entrópicas"] = {
451086,
},
["Delve Callout (DNT)"] = {
451087,
451088,
},
["Colocar bomba arathi"] = {
451091,
},
["Detonación de bomba arathi"] = {
451094,
},
["Fundiéndose"] = {
451095,
},
["Concha sedosa"] = {
451097,
},
["Nova pegajosa"] = {
451098,
},
["Hilos enrolladores"] = {
451099,
451100,
},
["Crisálida explosiva"] = {
451104,
451107,
},
["Ira del estratega"] = {
451112,
},
["Sombra coagulada"] = {
451114,
471662,
},
["Ojos de Immol'thar"] = {
451127,
},
["Desechar enclenques"] = {
451130,
451131,
451702,
},
["Sobrecarga de mantenimiento"] = {
451169,
},
["Trastabillando"] = {
451174,
},
["[DNT] Shadowvein Point Inn Area"] = {
451175,
},
["Contragolpe entrópico"] = {
451176,
},
["Estabilidad"] = {
451179,
},
["Machaque de 39,5 toneladas"] = {
451183,
451185,
451188,
451202,
451216,
451217,
451219,
451220,
},
["[DNT] Light Stumble Periodic"] = {
451189,
},
["Invocar Fuego 1"] = {
451191,
},
["Fílido marrón"] = {
451193,
},
["Desaparición de fuego"] = {
451195,
},
["[DNT] Medium Stumble Periodic"] = {
451196,
},
["Nada de fuego"] = {
451197,
},
["[DNT] Heavy Stumble Periodic"] = {
451198,
},
["Informe del maestro de espías"] = {
451199,
},
["Vine Cosmetic [DNT]"] = {
451200,
},
["[DNT] No Stumble dummy"] = {
451201,
},
["Fly Desync [DNT]"] = {
451205,
451206,
},
["[DNT] Cosmetic - Web Beam Channel --> Left Hand"] = {
451208,
},
["[DNT] Cosmetic - Web Beam Channel --> Right Hand"] = {
451209,
},
["Conducto de luz estelar"] = {
451211,
},
["[DNT] Remove all stumbles"] = {
451212,
},
["Carga del Vacío"] = {
451218,
451221,
451222,
451252,
451295,
460051,
1223164,
1229175,
1232619,
1232621,
1232622,
1232628,
1235308,
},
["Llama de las Sombras envolvente"] = {
451224,
},
["[DNT] Cosmetic - Web Beam Channel --> Special 1"] = {
451226,
},
["[DNT] Grant Kill Credit"] = {
451228,
457355,
458649,
460522,
460533,
460534,
460535,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Special 1"] = {
451229,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Right Hand"] = {
451231,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Left Hand"] = {
451232,
},
["Delves - Check Object (DNT)"] = {
451236,
},
["Cosmetic - Holding Light Orb [DNT]"] = {
451237,
},
["Acrecentamiento sombrío"] = {
451248,
},
["Pandemonio presente"] = {
451249,
451251,
451254,
451455,
451465,
451467,
451469,
451470,
451476,
451477,
451478,
451480,
451481,
451493,
451494,
451503,
451506,
451509,
451521,
452188,
},
["Oleada demoníaca"] = {
451258,
451263,
451266,
452402,
452416,
452435,
452443,
452449,
452452,
452462,
452463,
452489,
452491,
452492,
452493,
452499,
453323,
456641,
469995,
1238696,
1245496,
1245511,
1245514,
1245628,
1245630,
},
["Catalyzing Toxin"] = {
451260,
451282,
},
["Bota"] = {
451265,
},
["[DNT] Apply pickup trigger to dropped ore"] = {
451267,
},
["Holy Fire Flashbang - 1 [DNT]"] = {
451269,
},
["Secuelas de fuego rápido"] = {
451272,
451502,
},
["Tormenta de púas"] = {
451273,
451277,
451362,
},
["Toxina concentrada"] = {
451278,
460804,
464640,
464736,
},
["Arma sureki"] = {
451279,
451283,
452055,
452056,
},
["Carga putrefacta"] = {
451280,
451284,
451291,
},
["Lodo en podredumbre"] = {
451285,
451287,
},
["Holy Fire Flashbang - 2 [DNT]"] = {
451286,
},
["Baluarte negro"] = {
451288,
451305,
451310,
459186,
},
["Inercia estelar"] = {
451289,
},
["<DNT> Remembered"] = {
451290,
},
["<DNT> Name Override"] = {
451293,
1227201,
},
["Aumento de inercia"] = {
451294,
451297,
451298,
},
["Venom Reaction"] = {
451296,
},
["Visibility Aura 1"] = {
451300,
},
["Visibility Aura 2"] = {
451301,
},
["[DNT] - Flavor 1"] = {
451304,
},
["Order of Night Invisible [DNT]"] = {
451307,
},
["Ojo de la reina"] = {
451309,
},
["Kicked [DNT]"] = {
451316,
},
["Motor de magma"] = {
451317,
},
["Knockdown Dust [DNT]"] = {
451318,
},
["Motor errático"] = {
451319,
461325,
},
["Reactive Toxin"] = {
451320,
},
["Stolen Loader (DNT)"] = {
451322,
},
["Se teletransporta 5 m detrás del objetivo."] = {
451323,
},
["Kick [DNT]"] = {
451325,
},
["Generic Timer [DNT]"] = {
451326,
},
["Excursión del Vacío"] = {
451332,
451333,
451335,
451510,
},
["Esfuerzo fatigado"] = {
451334,
},
["Convertir sombrero de tentáculos"] = {
451336,
},
["Convertir almete Altopez"] = {
451337,
},
["Convertir sombrero para beber de Nat"] = {
451338,
},
["Convertir botas de la bahía"] = {
451339,
},
["Convertir sombrero de pesca desgastado"] = {
451340,
},
["Convertir botas de pescador extremo de Nat Pagle"] = {
451341,
},
["Convertir sombrero para pescar deteriorado por el tiempo"] = {
451342,
},
["Convertir gorro de Nat"] = {
451343,
},
["Convertir gorro de pesca de la Luna Negra"] = {
451344,
},
["Convertir apisonadoras del Artista del Anzuelo"] = {
451345,
},
["Convertir botas del Artista del Anzuelo"] = {
451346,
},
["Convertir botines del Artista del Anzuelo"] = {
451347,
},
["Convertir sandalias del Artista del Anzuelo"] = {
451348,
},
["Conversación de estación de bombeo restaurada"] = {
451363,
},
["Toxina diluida"] = {
451366,
451720,
451727,
453615,
},
["Consuelo de vela"] = {
451367,
451368,
},
["Oscuridad potenciadora"] = {
451369,
1237251,
1237593,
1238182,
1246912,
1261165,
1281454,
},
["[DNT] Stability new application"] = {
451370,
},
["[DNT] Remove Stability"] = {
451371,
},
["¡Estabilizar!"] = {
451372,
451373,
451374,
451375,
},
["¡Equilibrio perfecto!"] = {
451376,
},
["[DNT] Stabilize! Override"] = {
451377,
},
["Táctica temeraria"] = {
451379,
},
["[DNT] Big Stumble"] = {
451388,
},
["[DNT] Lose Stability (minor)"] = {
451390,
},
["Perforamentes"] = {
451391,
451392,
451393,
451394,
},
["[DNT] Lose Stability (medium)"] = {
451399,
},
["[DNT] Lose Stability (major)"] = {
451400,
},
["[DNT] WQ Summon Skardyn T2"] = {
451401,
},
["Invasive Sporecap (DNT)"] = {
451404,
},
["Blocker Aura 3 [DNT]"] = {
451416,
},
["Behemoth oscuro"] = {
451417,
},
["Manual de estrategia autografiado"] = {
451418,
},
["Solo una bolsa de cera"] = {
451419,
},
["Radiating Gloom"] = {
451420,
451450,
},
["Tromba de telarañas"] = {
451423,
451426,
451427,
451428,
451429,
},
["Trabajo conseguido"] = {
451424,
},
["11.0 Delves - Fungarian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
451431,
},
["Aclamación"] = {
451432,
451433,
},
["Majestad del fénix"] = {
451440,
453329,
},
["[DNT] Depositing Aura"] = {
451444,
},
["[DNT] Ore Deposited"] = {
451446,
},
["[DNT] Ore Deposit Visual"] = {
451449,
},
["Mezcla marcial"] = {
451454,
451457,
},
["¡Giramurgl!"] = {
451461,
451464,
},
["Elementos ordenados"] = {
451462,
451463,
451754,
},
["General Defensive Passive - Cloth"] = {
451472,
},
["Restauración viscosa"] = {
451473,
},
["¡Purgapurgl!"] = {
451474,
451475,
},
["Beetle Breach [DNT]"] = {
451482,
451537,
},
["Túnel perforador"] = {
451483,
},
["Intensidad de camorrista"] = {
451485,
},
["Cuchilla del cielo sureki"] = {
451486,
},
["Cuchilla del cielo readiestrada"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Cuchilla del cielo ascendente"] = {
451491,
},
["Impulso de valentía"] = {
451495,
},
["Embate anulador"] = {
451496,
451532,
451533,
451543,
},
["Emergiendo..."] = {
451497,
},
["¡Burglburgl!"] = {
451501,
},
["Golpes en secuencia"] = {
451515,
},
["Pillado"] = {
451516,
451517,
451519,
},
["[DNT] REMOVE Carrying Ore"] = {
451518,
},
["[DNT] Leper Gnome Setup"] = {
451520,
},
["Torbellino giratorio"] = {
451524,
},
["Conocimiento del Templo Quebrado"] = {
451529,
451859,
},
["Acero creciente"] = {
451530,
451531,
},
["[DNT] Ride Floating Vehicle"] = {
451535,
},
["Burbuja juguetona"] = {
451538,
},
["Invocar cuernoesquisto pezuñapresta esquivo"] = {
451541,
},
["Invocar cavapozos de las cavernas esquivo"] = {
451542,
},
["Guardia de centinela"] = {
451546,
451564,
},
["Invocar excavador kaheti esquivo"] = {
451547,
},
["Invocar tempestagrajo esquivo"] = {
451548,
},
["Invocar arácnido kaheti esquivo"] = {
451549,
},
["Invocar cenizabeja humeante esquiva"] = {
451550,
},
["Invocar infrarreptador kaheti esquivo"] = {
451551,
},
["Invocar cuernoesquisto esquivo"] = {
451552,
},
["Invocar gusano tormentaprofunda esquivo"] = {
451553,
},
["Invocar crolusco esquivo"] = {
451554,
},
["Invocar lobo de la tormenta esquivo"] = {
451555,
},
["Invocar rondador esquivo"] = {
451556,
},
["Invocar perforapiedras kaheti esquivo"] = {
451557,
},
["Invocar tormengrajo esquivo"] = {
451558,
},
["Invocar cavapozos garracero esquivo"] = {
451559,
},
["Invocar crolusco colmilloafilado esquivo"] = {
451560,
},
["Invocar lobo de la Vorágine esquivo"] = {
451561,
},
["Invocar cenizabeja esquiva"] = {
451562,
},
["Loot Enabler [DNT]"] = {
451563,
},
["Orbe de telaraña"] = {
451567,
},
["Resistencia refractante"] = {
451568,
},
["Embozo de tormenta protector"] = {
451570,
},
["Jade de enfoque singular"] = {
451573,
},
["Herida en batalla"] = {
451575,
},
["Comunión con el viento"] = {
451576,
},
["[DNT] Aggro Pull"] = {
451578,
},
["Lanzar chispasales"] = {
451586,
},
["Hold Book [DNT]"] = {
451587,
1250404,
1253167,
1258328,
1258412,
},
["Surveying [DNT]"] = {
451588,
},
["Manantial de Luz"] = {
451592,
451595,
451597,
},
["Haz de expulsión"] = {
451593,
451594,
451596,
451599,
451600,
451601,
452208,
464947,
468326,
471445,
471450,
},
["Cosmetic - Smoke / Spark - Base Attachment"] = {
451603,
},
["Llama sacra"] = {
451604,
451605,
451606,
},
["Pasos fluidos"] = {
451608,
},
["Objetivo de bomba de telaraña"] = {
451611,
},
["Llama Crepuscular"] = {
451612,
451613,
451617,
},
["Ascua crepuscular"] = {
451614,
451615,
451616,
},
["[DNT] Ausgazur Covered in Wax"] = {
451697,
},
["Energización de E.D.N.A."] = {
451705,
},
["Disfraz de mascota"] = {
451707,
451708,
},
["[DNT] Set Visual"] = {
451731,
},
["¡Alarma!"] = {
451732,
},
["Invocar lobo pielférrea de la Vorágine esquivo"] = {
451733,
},
["Membrana viscosa"] = {
451734,
451736,
},
["Interrupción exitosa"] = {
451735,
},
["[DNT] Fog Effect"] = {
451737,
},
["[DNT] Void area hazard visual"] = {
451739,
},
["Distintivo de vuelo de jinete de la tormenta"] = {
451742,
451748,
451750,
},
["Tabardo terráneo"] = {
451744,
451745,
451746,
451747,
451749,
},
["Perturbación del Vacío"] = {
451751,
},
["Ping Pet Feeder [DNT]"] = {
451756,
},
["Creacráteres"] = {
451757,
},
["Inventiva explosiva"] = {
451760,
},
["Food Toss [DNT]"] = {
451762,
},
["Llama radiante"] = {
451763,
451764,
1254658,
1254659,
1254660,
1254661,
1254662,
1254663,
},
["[DNT]Blue Dragon Teleport In Cosmetic"] = {
451765,
},
["Scanner Teleport [DNT]"] = {
451768,
451942,
451992,
},
["[DNT] Reset Gnomes"] = {
451772,
},
["Disparar bala de cañón"] = {
451775,
},
["Lanzar engranaje"] = {
451778,
},
["Shadowvein Power Substation INVESTIGATION Credit [DNT]"] = {
451780,
},
["Horror infinito"] = {
451782,
451790,
451791,
451794,
451795,
451796,
451801,
},
["Ritual en penumbra"] = {
451783,
451784,
451785,
451788,
451789,
},
["Destruir escombros"] = {
451786,
},
["[DNT]Braunpyke Res Cosmetic"] = {
451787,
},
["Convertir sombrero de tela salvaje"] = {
451797,
},
["Convertir sombrero de tela salvaje de maestro"] = {
451798,
},
["Conductos abisales"] = {
451802,
},
["Verde arsénico"] = {
451804,
451813,
},
["Estallido de hinchazón"] = {
451814,
451815,
},
["[DNT] hazard stop ping"] = {
451819,
},
["Tormenta pegajosa"] = {
451820,
451834,
451841,
},
["Aplicar refuerzo para armadura vinculado a la tormenta"] = {
451821,
451824,
451825,
},
["Embate pulverizador"] = {
451822,
},
["Doble amenaza"] = {
451823,
451835,
451839,
},
["Aplicar refuerzo para armadura de defensor"] = {
451826,
451827,
451828,
},
["Aplicar refuerzo para armadura de doble capa"] = {
451829,
451830,
451831,
},
["Evolución cataclísmica"] = {
451832,
452488,
},
["Llave de arca restaurada"] = {
451838,
453185,
1219467,
1239571,
1254739,
1269905,
1269906,
1280013,
},
["Devorar material"] = {
451840,
451847,
},
["Cohetes de techo"] = {
451842,
451852,
},
["Misión del Barranco de Cargahonda"] = {
451844,
},
["Prontitud aberrante"] = {
451845,
},
["Llave de las profundidades poco común de la Asamblea de las Profundidades comprada"] = {
451846,
},
["Púrpura real"] = {
451850,
451851,
},
["Rojo carmín"] = {
451853,
451863,
},
["[DNT]Holy Cosmetic Missiles"] = {
451855,
451858,
},
["[DNT] Aemyra Gossip Script"] = {
451857,
},
["Sombras aberrantes"] = {
451866,
},
["[DNT] Wagon Event Wave 1"] = {
451867,
451870,
},
["Temblor masivo"] = {
451871,
},
["Combustión espontánea"] = {
451875,
},
["Guía crustácea"] = {
451876,
},
["Relámpago azul"] = {
451877,
451885,
},
["[DNT] Wagon Event Active"] = {
451879,
},
["Ensamblar robot"] = {
451883,
451890,
},
["Ocre amarillento"] = {
451889,
451891,
},
["Orbe de tejido nefasto"] = {
451893,
451913,
451936,
452041,
452045,
},
["Potenciación aberrante"] = {
451895,
},
["[DNT]Grand Gluttony Energy"] = {
451899,
},
["Surekian Gavel (ground visual)"] = {
451907,
},
["[DNT] - Flavor 2"] = {
451919,
},
["Resguardo de cera"] = {
451924,
},
["Gracia de Beledar"] = {
451929,
451930,
451931,
},
["Oleada de azerita: III"] = {
451934,
},
["Diario de pesca - Aprender - Leucisco holgazán"] = {
451935,
},
["Viento umbrío"] = {
451939,
456539,
},
["[DNT] Wagon Event Credit"] = {
451941,
},
["Presteza de jade"] = {
451943,
},
["Diario de pesca - Aprender - Perca sangrienta"] = {
451944,
},
["Diario de pesca - Aprender - Esturión cristalino"] = {
451945,
},
["Diario de pesca - Aprender - Rodeo de bismuto"] = {
451946,
},
["Diario de pesca - Aprender - Lucio de Dorn"] = {
451947,
},
["Diario de pesca - Aprender - Lubina de río tranquila"] = {
451948,
},
["Diario de pesca - Aprender - Pez martillo de Arathor"] = {
451949,
},
["Diario de pesca - Aprender - Tiburón de arrabal de Azj-Kahet"] = {
451950,
},
["Diario de pesca - Aprender - Trucha branquidorada"] = {
451951,
},
["Diario de pesca - Aprender - Pececillo mordedor"] = {
451952,
},
["Diario de pesca - Aprender - Pezcascarón pálido"] = {
451953,
},
["Diario de pesca - Aprender - Perca enana"] = {
451954,
},
["Diario de pesca - Aprender - Buscapescadores rugiente"] = {
451955,
},
["Diario de pesca - Aprender - Pez arcoíris especular"] = {
451956,
},
["Diario de pesca - Aprender - Ojoestelar susurrante"] = {
451957,
},
["Diario de pesca - Aprender - Pintarroja sanguina"] = {
451958,
451967,
},
["Diario de pesca - Aprender - Cuervo marino con pinchos"] = {
451959,
},
["Diario de pesca - Aprender - Pez señuelo de la reina"] = {
451960,
},
["Diario de pesca - Aprender - Pez demonio maldito"] = {
451961,
},
["Diario de pesca - Aprender - Kah, Rey de las Zonas Profundas"] = {
451962,
},
["Diario de pesca - Aprender - Anotación"] = {
451969,
},
["Puño de lava"] = {
451971,
455136,
},
["Cancelar tropezón de vísceras"] = {
451973,
},
["Invocar monstruos kobismales"] = {
451979,
},
["Cerveza fuerte de Kreeg"] = {
451981,
},
["Practicar ataque devastador"] = {
451985,
451987,
451988,
},
["[DNT] Courier Hazard Knockdown"] = {
451986,
},
["[DNT] Apply knockdown area trigger"] = {
451990,
},
["Random Mount - Periodic [DNT]"] = {
451995,
},
["Forjar hacha"] = {
451996,
452017,
},
["Desbordamiento viscoso"] = {
451997,
},
["[DNT] Ride River Raft"] = {
451998,
},
["Fragmento de luz"] = {
451999,
452001,
453956,
454051,
454299,
},
["[DNT] Summon River Raft"] = {
452000,
},
["¡Motivar!"] = {
452002,
},
["Reiniciar puzle de tuberías"] = {
452006,
},
["[DNT] Shadowy Effect"] = {
452011,
},
["Recién motivado"] = {
452015,
},
["[DNT] Push Kobyss Loot"] = {
452020,
},
["Arcane Phoenix - Dissolve Spell - In"] = {
452021,
},
["Play Failure Sound - Sad or Annoyed"] = {
452022,
},
["Llamas opresivas"] = {
452023,
452024,
},
["Play Success Sound - Happy"] = {
452026,
},
["Indumentaria: Atavío terráneo de cobre"] = {
452029,
},
["Salto tempestuoso"] = {
452031,
452033,
452035,
452044,
},
["Barrido oscuro"] = {
452032,
1234524,
1234534,
},
["[DNT]Large Egg Collision"] = {
452038,
452856,
},
["Cosechando entrañas"] = {
452040,
},
["Arcane Phoenix - Dissolve Spell - State Out"] = {
452042,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay"] = {
452046,
},
["[DNT] Conversation Ping - Longer Delay"] = {
452047,
},
["[DNT] Bungee Jump 01"] = {
452051,
},
["[DNT] Bungee Jump 02"] = {
452052,
},
["[DNT] Bungee Jump"] = {
452053,
},
["Coagulación viscosa"] = {
452054,
},
["[DNT] Raft Motor Cosmetic"] = {
452074,
},
["Decapitadora sureki"] = {
452084,
452085,
452090,
452167,
},
["[DNT]Twilight Drake RP"] = {
452087,
},
["Zi-Zi reinicia el Puesto de Energía"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["Manipulación viscosa"] = {
452091,
},
["[DNT] Lisky is with Player"] = {
452092,
},
["[DNT] Cancel Lisky is with player aura"] = {
452093,
},
["[DNT] Drake Trap Area Trigger"] = {
452095,
},
["[DNT] Jump In Place"] = {
452097,
452102,
},
["Oscuridad coagulada"] = {
452099,
},
["Steam Summon [DNT]"] = {
452106,
452110,
},
["Marcador de Paseo en el tiempo de Classic"] = {
452107,
454925,
472070,
},
["En sincronía"] = {
452108,
},
["Defendido"] = {
452111,
},
["Recuerdo propio"] = {
452114,
},
["Colmillo lúgubre"] = {
452118,
},
["[DNT] \"Special Assignment: A Pound of Cure\" - Stalactite Rockets 03 - Stalactite Falls"] = {
452120,
},
["Animar sombras"] = {
452121,
452127,
452144,
452145,
},
["Seleccionar al azar una anguila de élite"] = {
452122,
},
["[DNT] Trigger Conversation"] = {
452123,
},
["Seleccionar al azar esqueleto de baba de élite"] = {
452124,
},
["Seleccionar al azar un cangrejo de élite"] = {
452125,
},
["[DNT]I'm Listening"] = {
452126,
},
["[DNT]Get outta here!"] = {
452129,
},
["Seleccionar al azar un makrura de élite"] = {
452131,
},
["Seleccionar al azar una salamantra de élite"] = {
452132,
},
["[DNT] Carrying Gear Aura"] = {
452138,
},
["[DNT] - Flavor 3"] = {
452139,
},
["¡Patéalos!"] = {
452142,
},
["Lápida nerubiana"] = {
452143,
},
["Saco de huevos"] = {
452146,
452251,
452842,
452846,
452847,
452848,
452850,
},
["[DNT]Stop Yapping"] = {
452147,
},
["Pinchazo riguroso"] = {
452151,
},
["¡Demasiado fácil!"] = {
452152,
},
["Escudo de luz de vela"] = {
452153,
},
["Horqueta furibunda"] = {
452158,
},
["Salpicadura química"] = {
452160,
},
["Telaraña sanadora"] = {
452162,
},
["Surekian Decapitator (ground visual)"] = {
452163,
},
["Réquiem de fatalidad"] = {
452164,
},
["Graznido ensordecedor"] = {
452169,
452176,
472980,
},
["Canto Sedoso"] = {
452171,
},
["Leche con miel ígnea imbuida"] = {
452172,
452182,
452202,
},
["[DNT] - Flavor 4"] = {
452173,
},
["[DNT] Placeholder Derby Aura"] = {
452175,
},
["Carga ferviente"] = {
452177,
452178,
},
["10.2.7 - Troll - Heritage - Northern Stranglethorn - Ward of Laze (ZCS)"] = {
452179,
},
["[DNT] Bubble Illusion"] = {
452180,
452181,
},
["Ingenio marchito"] = {
452183,
},
["Protocolo de expulsión"] = {
452186,
},
["Visión Ley"] = {
452187,
},
["Bolsa de hongos enfadados"] = {
452191,
452197,
452199,
452200,
},
["Bebedor de Ley"] = {
452196,
453758,
},
["Eureka"] = {
452198,
},
["Rebosante de luz"] = {
452203,
},
["[DNT]Black Blood Nozzle On"] = {
452211,
},
["Dragonflight seleccionado"] = {
452212,
452213,
},
["Escáner de anomalías"] = {
452214,
},
["[DNT] Player Can See Ausgazur's Gems - Aura"] = {
452216,
},
["[DNT] AFK Aura - Checking"] = {
452217,
},
["Thundo"] = {
452223,
},
["Cosmetic - Reading Book - All Races [DNT]"] = {
452224,
454034,
},
["[DNT]Medium Egg Collision"] = {
452234,
452853,
},
["Graznido de buscapresas"] = {
452235,
},
["[DNT] Spawn Fog Ambusher"] = {
452236,
},
["[DNT] REMOVE courier auras"] = {
452238,
},
["[DNT] Spooked Cow -  Ping Spell"] = {
452240,
},
["[DNT] Roaming Mongrel -  Ping Spell"] = {
452241,
456316,
},
["Build Stall [DNT]"] = {
452246,
460232,
},
["Acercamiento JR"] = {
452249,
},
["Vial de sangre negra"] = {
452261,
452262,
452263,
},
["Criatura comiendo/cortando"] = {
452264,
453001,
453004,
},
["Cancel all Auras [DNT]"] = {
452265,
},
["Nivel ??"] = {
452267,
1260977,
},
["[DNT]Personal Tabard Kill Credit Spell"] = {
452268,
},
["Rosa de arboleda profunda"] = {
452269,
},
["Artista del cambio rápido"] = {
452271,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Talk and Talk"] = {
452273,
},
["Visiones aberrantes"] = {
452279,
},
["[DNT] Theater Area Trigger"] = {
452281,
},
["Titan Containment [DNT]"] = {
452282,
},
["[DNT] Sit + Eat Meat"] = {
452283,
1294730,
},
["Transferencia de enclave"] = {
452286,
452292,
},
["Hebra del señor"] = {
452288,
},
["Esclavizar tierra"] = {
452294,
},
["[DNT] Z'kaxt Area Trigger"] = {
452295,
},
["[DNT] Tox Area Trigger"] = {
452296,
},
["[DNT] Van'atka Area Trigger"] = {
452297,
},
["[DNT] Kahtex Area Trigger"] = {
452298,
},
["Coincidencias de monturas"] = {
452302,
},
["Cosmetic - Sleep Zzz - Break on Combat"] = {
452303,
},
["Legado de los terráneos"] = {
452304,
},
["Esgrima bendita"] = {
452306,
452308,
452309,
},
["Señal del pasado"] = {
452307,
},
["Expulsión infectada"] = {
452314,
452317,
452320,
},
["[DNT] Dummy Aura - Ribbon obtained"] = {
452322,
},
["Ayuda de montura"] = {
452324,
452327,
},
["[DNT] Flap"] = {
452329,
},
["Lluvia de descargas"] = {
452334,
},
["Descarga de trueno"] = {
452335,
},
["Hebra del Ascendido"] = {
452337,
},
["[DNT] Kobyss Pause Animation"] = {
452338,
},
["Ola de luz"] = {
452339,
452340,
},
["[DNT] Arathi Pause Animation"] = {
452342,
},
["[DNT] Eyes Aura"] = {
452344,
},
["[DNT] Earthen Pause Animation"] = {
452345,
},
["Eyes Aura [DNT]"] = {
452346,
},
["Están observando..."] = {
452347,
},
["[DNT] Nerubian Pause Animation"] = {
452348,
},
["Horror aberrante"] = {
452350,
},
["[DNT] Human Pause Animation"] = {
452352,
},
["[DNT] Goblin Pause Animation"] = {
452353,
},
["[DNT] Orc Pause Animation"] = {
452354,
},
["[DNT] Player Control - Aura - Disable Health Regen"] = {
452355,
},
["[DNT] Draenei Pause Animation"] = {
452357,
},
["[DNT]Flag Personal Tabard Tracking Quest"] = {
452358,
},
["Hebra de la reina"] = {
452360,
},
["Hebra del Hendido"] = {
452361,
452365,
452366,
452800,
452801,
452804,
},
["Invocar garrasalvaje"] = {
452362,
},
["[DNT] DEPRECATED"] = {
452364,
},
["Hebra del sabio"] = {
452367,
},
["Not Attacking Aura [DNT]"] = {
452373,
},
["Golpe rígido"] = {
452378,
},
["Hacha de defensor de la tormenta"] = {
452381,
},
["[DNT]Void Rock smoke"] = {
452383,
},
["Combinar fragmentos de combustible"] = {
452385,
},
["Stomp Beetles - Damage Spell [DNT]"] = {
452386,
},
["Jinete del Apocalipsis - Disolver - Dentro - Escarcha"] = {
452387,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Special Egg"] = {
452388,
},
["Jinete del Apocalipsis - Disolver - Fuera - Escarcha"] = {
452390,
},
["Jinete del Apocalipsis - Disolver - Dentro - SANGRE"] = {
452391,
},
["Jinete del Apocalipsis - Disolver - Fuera - SANGRE"] = {
452393,
},
["Jinete del Apocalipsis - Disolver - Dentro - DESCOMPOSICIÓN"] = {
452394,
},
["[DNT] Wagon Event Wave 2"] = {
452396,
452397,
},
["[DNT] Wagon Event Wave 3"] = {
452398,
452399,
},
["[DNT] Create Gales"] = {
452400,
},
["Ola de debilitación"] = {
452403,
453263,
},
["Búsqueda de rabia"] = {
452404,
},
["Odio enfocado"] = {
452405,
},
["Prender fuego al dolor"] = {
452406,
453286,
},
["Desgarre de almas mejorado"] = {
452407,
},
["Transformación violenta"] = {
452409,
},
["Tormento persistente"] = {
452410,
453314,
},
["Furia desvinculada"] = {
452411,
1240025,
1240027,
},
["Estudiante del sufrimiento"] = {
452412,
453236,
453239,
},
["Alzamiento monstruoso"] = {
452414,
452550,
},
["Intensidad demoníaca"] = {
452415,
},
["Deflagración de escorpión"] = {
452417,
},
["[DNT] Dynamite Summon"] = {
452420,
},
["Explosivos terráneos"] = {
452421,
},
["Notas de estudio"] = {
452422,
},
["[DNT] Activate Console"] = {
452426,
},
["[DNT] Deactivate Console"] = {
452427,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Roar and Cower (Hufton)"] = {
452431,
},
["Salva de trombas Arcanas"] = {
452438,
},
["Alijos de tejerratas"] = {
452446,
},
["Tesoro: Alijos de tejerratas"] = {
452447,
},
["Invocación rápida"] = {
452450,
},
["Jinete del Apocalipsis - Disolver - Fuera - DESCOMPOSICIÓN"] = {
452453,
},
["Jinete del Apocalipsis - Disolver - Dentro - PROFANO"] = {
452455,
},
["Colocar bichófono"] = {
452465,
},
["Jinete del Apocalipsis - Disolver - Fuera - PROFANO"] = {
452467,
},
["Restaurando la tierra"] = {
452468,
},
["Reparando las grietas"] = {
452469,
},
["Cesta de flores dracónicas"] = {
452473,
},
["[DNT] Ward Stone Aura 01"] = {
452477,
},
["[DNT] Ward Stone Aura 02"] = {
452478,
},
["[DNT] Ward Stone Aura 03"] = {
452479,
},
["Flor rubí"] = {
452480,
},
["Lirio azur"] = {
452481,
},
["Flor veridiana"] = {
452482,
},
["Iris obsidiana"] = {
452483,
},
["Margarita tocada por el tiempo"] = {
452484,
},
["Desolación vil"] = {
452486,
},
["Fuego acuciante"] = {
452487,
456640,
},
["Sigilo de fatalidad"] = {
452490,
462030,
469991,
},
["Luchar en medio de las llamas"] = {
452494,
},
["Mirada abisal"] = {
452497,
},
["[DNT] Caught That Kills You"] = {
452500,
},
["Atrapado y muerto"] = {
452501,
},
["Fervor oscuro"] = {
452502,
},
["Asignación de interfaz"] = {
452504,
464242,
464243,
464244,
464245,
464246,
464247,
},
["Paquete de la Tejedora"] = {
452505,
},
["Cofre de guerra del general"] = {
452507,
},
["Homenaje a los héroes"] = {
452508,
},
["Recompensas y monumentos"] = {
452509,
},
["Colocar micrófono"] = {
452510,
},
["[DNT] Shalewing"] = {
452512,
},
["Vesania terránea"] = {
452514,
452518,
452890,
},
["[DNT] Greench Died"] = {
452517,
},
["Astucia de inventor"] = {
452519,
},
["Invocar coloso natopiedra"] = {
452520,
},
["Invocar déspota de la reina"] = {
452521,
},
["Arcas del visir"] = {
452522,
},
["Intercambio diplomático"] = {
452523,
},
["Perturbación y excavación"] = {
452525,
},
["Cocooned - TESTING [DNT]"] = {
452527,
},
["Invocar anciano T3"] = {
452531,
},
["Invocar vigía anciano"] = {
452534,
},
["Esfera etérea"] = {
452535,
452547,
452554,
},
["Mano del Destino"] = {
452536,
},
["Moneda vinculada al destino (cruz)"] = {
452538,
452917,
},
["Moneda vinculada al destino"] = {
452542,
452544,
452555,
452557,
452558,
452559,
452740,
452741,
452742,
453010,
453012,
453014,
453016,
},
["[DNT]Dead Red Dragon"] = {
452549,
},
["Temporizador de bandera"] = {
452551,
},
["Invocar alma corrupta"] = {
452553,
},
["Invocar centinela oscuro"] = {
452564,
},
["Intelecto truculento"] = {
452565,
},
["Vomitar residuos"] = {
452567,
},
["Eligibility Aura [DNT]"] = {
452569,
1312040,
},
["Start Event for Linked Quests [DNT]"] = {
452572,
454457,
467495,
468217,
469157,
474458,
1213953,
1216899,
1219106,
1269177,
1269344,
1270106,
},
["[DNT]Grim Batol Elementalist RP Channel"] = {
452577,
},
["Lumberjack Freed [DNT]"] = {
452579,
},
["[DNT]Rain of Fire RP"] = {
452580,
452581,
},
["[DNT] grant item: mangled taro"] = {
452582,
},
["Coger ñame"] = {
452585,
452587,
},
["[DNT] grant item: pristine taro"] = {
452586,
},
["[DNT]Lava Burst"] = {
452588,
452589,
452628,
452629,
452630,
452631,
},
["Grant Kill Credit + item: garlic collected [DNT]"] = {
452590,
},
["Bobina de hilo eterno"] = {
452591,
457985,
457989,
457992,
457994,
457995,
457996,
},
["[DNT]Lava Hand Visual"] = {
452627,
},
["Grant Kill Credit: Sous progress [DNT]"] = {
452632,
},
["Pelar ajo"] = {
452633,
},
["Cortar ñame"] = {
452634,
},
["Picar hierbas"] = {
452635,
},
["Cortar acelgas"] = {
452636,
},
["Preguntar por la cueva"] = {
452637,
},
["Preguntar por la receta"] = {
452638,
},
["Preguntar por las verduras"] = {
452639,
},
["[DNT] Sous override"] = {
452640,
},
["Grant Kill Credit: Question asked [any] [DNT]"] = {
452641,
},
["Hipogrifo Plumavieja"] = {
452643,
},
["Area Trigger visual (Circle + Arrow) [DNT]"] = {
452644,
},
["Oso de caza Amani"] = {
452645,
},
["[DNT] \"Here's the Plan\" - Listen to Faerin - Gossip Controller Aura"] = {
452646,
},
["Invocar proyector de posibilidades de profesión portátil"] = {
452647,
},
["KC: Helped Small - House [DNT]"] = {
452648,
},
["[DNT] Credit: Fog Dispersed"] = {
452652,
},
["Banco de laboratorio de alquimista"] = {
452655,
},
["Desnieblador"] = {
452657,
},
["¡Llamar a Klanker!"] = {
452658,
452659,
},
["Aparición de recuerdo"] = {
452660,
452663,
},
["Montar en Klanker"] = {
452662,
},
["[DNT]Cosmetic Black Blood Missile - Small"] = {
452668,
},
["[DNT] cooking done ping"] = {
452669,
},
["[DNT]Cosmetic Black Blood Missile"] = {
452670,
},
["Ráfaga concentrada"] = {
452671,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["Forja de herrero"] = {
452673,
},
["Atril de encantador"] = {
452674,
},
["Banco de trabajo de manitas"] = {
452675,
},
["Mesa de dibujo de escriba"] = {
452676,
},
["Banco de joyero"] = {
452677,
},
["Banco de herramientas de peletero"] = {
452678,
},
["Mesa de trabajo de sastre"] = {
452679,
},
["[DNT] Credit: Start Maintenance"] = {
452680,
},
["[DNT] Danagh Summon"] = {
452682,
},
["[DNT] Maintain Danagh Summon"] = {
452683,
},
["Event if Ch3 Q06.5 Both Completed [DNT]"] = {
452690,
},
["[DNT]Cosmetic Black Blood Missile - Medium"] = {
452691,
},
["[DNT]Cosmetic Black Blood Missile - Large"] = {
452692,
},
["[DNT] Spawn Ooze Send Event"] = {
452695,
},
["[DNT] Cancel Maintenance Auras"] = {
452696,
},
["Peligro de incendio de cocina"] = {
452697,
},
["[DNT] Volatile Barrel"] = {
452700,
},
["Cover Pulse (DNT)"] = {
452703,
452704,
},
["[DNT] Summon Guardian: Cave Chef"] = {
452709,
452710,
},
["Hociquín"] = {
452711,
},
["Arcane Phoenix - Dissolve Delay and Transport"] = {
452714,
},
["Cementerio de Dragones - Aura de gesta de cruzado enredado"] = {
452717,
},
["11.0 Delves - Kobyss - Slippery Syphoner - Submerge and Emerge (Hufton)"] = {
452726,
},
["[DNT] Player In Cave"] = {
452728,
},
["Cornada dominante"] = {
452730,
},
["Muerte de cruzado enredado - Invocar cruzado liberado"] = {
452731,
},
["[DNT] Shortcut 01"] = {
452732,
},
["Muerte de cruzado enredado - Invocar emboscador"] = {
452734,
},
["Asistencia de caminahierro"] = {
452735,
},
["[DNT] first taro pull ping"] = {
452744,
},
["Fake Bubble (DNT)"] = {
452747,
},
["Invocar escama tormentosa inmensa esquiva"] = {
452749,
},
["Burbuja necrótica"] = {
452750,
},
["[DNT]Dead Red Dragon Center"] = {
452751,
},
["Transform (DNT)"] = {
452756,
},
["Air Sanctuary (DNT)"] = {
452758,
453195,
},
["[DNT] Cosmetic - AI Face Target"] = {
452759,
},
["¡Escarbando!"] = {
452762,
453032,
},
["Golpe radiante"] = {
452764,
},
["Inyector de salud buscacorazones"] = {
452767,
452831,
452832,
452833,
452871,
452891,
452900,
},
["[PH] NerubianBeetleLargeMount (Blue)"] = {
452768,
},
["[DNT]Shadow Channel Beam (Sparring)"] = {
452770,
},
["[DNT] Cancel Gear Carry"] = {
452771,
},
["Invocar aguijolúgubre esquivo"] = {
452773,
},
["Test Slot"] = {
452775,
452783,
},
["Invocar aguijonero terrorala esquivo"] = {
452776,
},
["[PH] NerubianBeetleLargeMount (Green)"] = {
452777,
},
["Goliathus de marfil"] = {
452779,
},
["[PH] NerubianBeetleLargeMount (Purple)"] = {
452780,
},
["Ira de otro mundo"] = {
452785,
},
["Invocar tanque de batalla kaheti esquivo"] = {
452787,
},
["[DNT] Bountiful"] = {
452796,
463584,
463585,
463586,
463587,
463588,
463589,
463590,
463591,
463592,
463593,
463594,
466981,
469986,
1226982,
1240040,
},
["Catalizar mutación"] = {
452802,
453960,
},
["[DNT] Sparring Shadow Periodic Aura"] = {
452805,
},
["[DNT] Pause Wave Aura"] = {
452807,
},
["[DNT] Creator Pause Ping"] = {
452808,
},
["[DNT] Creator Start Ping"] = {
452809,
},
["Caparazón cambiante"] = {
452810,
452812,
452813,
},
["Saltar al punto"] = {
452811,
},
["[DNT] machine despawn ping"] = {
452814,
},
["Caballo de Melenablanca"] = {
452817,
},
["Glóbulo cáustico"] = {
452818,
1289201,
1289993,
1290338,
},
["Recuerdo de armas ancestrales"] = {
452819,
452859,
453554,
},
["Caballo de Mograine"] = {
452820,
},
["Memory VFX"] = {
452821,
},
["Caballo de Nazgrim"] = {
452822,
},
["Caballo de Aterratrols"] = {
452823,
},
["Z2 - World Boss Area Trigger Aura"] = {
452825,
},
["Emptiness of the Void Targeting [DNT]"] = {
452826,
},
["[DNT] DONATE 5 Carrying Ore"] = {
452827,
},
["Emptiness of the Void visual  [DNT]"] = {
452829,
},
["Showoff (Spark/Machine Speaker)>Applaud [DNT]"] = {
452836,
},
["AMP Unit Condition Test Spell [DNT]"] = {
452838,
},
["Entablar amistad con lince"] = {
452841,
},
["Invocar ámbar"] = {
452843,
452844,
},
["Repartir folleto"] = {
452849,
1306980,
},
["[DNT]Small Egg Collision"] = {
452854,
452855,
},
["Agarrar cara"] = {
452858,
452875,
452877,
},
["Corpse Catcher [DNT]"] = {
452861,
452864,
},
["Modificaciones"] = {
452863,
},
["[DNT] Honey Barrel Spawn Conditional Visuals"] = {
452866,
},
["Eco de Domamiedo"] = {
452867,
452872,
},
["Cámara SELFI sobrecargada"] = {
452869,
},
["Taladro de entrega terráneo"] = {
452870,
452929,
452944,
452948,
452949,
},
["[DNT] Workshop Area Trigger"] = {
452873,
},
["[DNT] Machine Console Explosion"] = {
452874,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Absorb Increment"] = {
452876,
},
["[DNT] Dead Dragon Visual"] = {
452879,
},
["Nova de vapor"] = {
452884,
},
["[DNT] Puppet"] = {
452885,
},
["[DNT] murroch inkeeper movekit replacement"] = {
452889,
},
["[DNT] Puppet Strings"] = {
452892,
452908,
455442,
},
["[DNT] Cosmetic - Nerubian Carriage Reins to Beetle"] = {
452893,
},
["Tácticas demoníacas"] = {
452894,
},
["[DNT] Player Vehicle for Mole"] = {
452899,
},
["Complete Objectives [DNT]"] = {
452901,
1303867,
},
["Artificio presto"] = {
452902,
},
["[DNT]Bugs Be Upon Ye"] = {
452906,
},
["Mandíbulas aplastantes"] = {
452910,
},
["Cariñoso"] = {
452911,
452931,
},
["Veneno de piedrasangre"] = {
452912,
},
["Protección de prendelámparas"] = {
452915,
452918,
},
["Moneda vinculada al destino (cara)"] = {
452923,
456479,
},
["[DNT] Cosmetic - Purple Web Beam"] = {
452925,
},
["Piedra de salud demoníaca"] = {
452930,
},
["Transformación de skardyn"] = {
452933,
},
["[DNT]Achievement Tracker"] = {
452935,
1246717,
1272859,
},
["Matriz de triangulación"] = {
452940,
},
["11.0 Delves - Kobold - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
452942,
},
["11.0 Delves - Kobold - NPCs Interact - Ad on Aura - Roar and Cower (Hufton)"] = {
452950,
},
["[DNT] Boss Golem Cosmetic"] = {
452951,
},
["[DNT] Murroch inkeeper ping"] = {
452952,
},
["Webbing [DNT]"] = {
452964,
},
["[DNT] Ogre Warlock Channel"] = {
452973,
},
["[DNT] AOE Cower"] = {
452974,
452975,
},
["Furia de las raíces"] = {
452977,
452983,
453031,
453106,
453368,
453415,
},
["[DNT] Corrupted Egg Periodic Aura"] = {
452979,
},
["Sismo del Vacío"] = {
452980,
452981,
},
["Crear piedra de salud demoníaca"] = {
452982,
452987,
},
["[DNT] Lisky and Skorthuz walk off (SRO)"] = {
452984,
},
["[DNT]Void Beam Channel"] = {
452991,
},
["Asistencia de andangranajes"] = {
452992,
},
["¡Llamar a R-K-MEDES!"] = {
452995,
},
["[DNT] Web Orb"] = {
452996,
},
["Familiar energizado"] = {
452997,
454020,
},
["Toque de los magi mejorado"] = {
453002,
},
["[DNT] Lihtgat Eating"] = {
453006,
},
["Nerubian Swarmer - Carry Spool [DNT]"] = {
453008,
},
["[DNT] Murroch repair dialogue 1"] = {
453011,
},
["[DNT] Energy Reading Override"] = {
453023,
},
["[DNT]  Energy Reading Area Trigger Aura"] = {
453026,
},
["Ira contenida"] = {
453027,
},
["Call Down Beam Visual"] = {
453033,
},
["Agonía volátil"] = {
453034,
453035,
},
["Deflagración de bomba de poción"] = {
453039,
},
["Despejando..."] = {
453047,
},
["[DNT] Mist Channel"] = {
453058,
},
["[DNT] Summon Cogwalker"] = {
453060,
},
["[DNT] Maintain Cogwalker Summon"] = {
453061,
},
["Embate teñido de Vacío"] = {
453062,
453064,
},
["Bandana [DNT]"] = {
453065,
},
["Aflicción inestable potenciada"] = {
453070,
453077,
},
["Salva pringosa"] = {
453073,
},
["Tortuga de cloaca de Dalaran"] = {
453076,
},
["Knockback + 3 sec stun [DNT]"] = {
453078,
},
["Descarga de las Sombras mejorada"] = {
453080,
},
["Renuncia"] = {
453083,
},
["Expulsar moco"] = {
453084,
453088,
453093,
},
["Summon Balloon [DNT]"] = {
453089,
453111,
453312,
460186,
460188,
460189,
},
["[DNT] Cosmetic - Ascended Nerubian Eating Leech"] = {
453104,
},
["Abrazo de invocador"] = {
453105,
},
["Roca dentada"] = {
453116,
453119,
453121,
},
["[DNT] Puppetmaster Web Beam"] = {
453127,
},
["Kobyss Puzzle (DNT)"] = {
453128,
},
["Lanzar pegote"] = {
453129,
453130,
473918,
473921,
473923,
473933,
},
["Pegote cáustico"] = {
453131,
},
["Corte de recompensas"] = {
453132,
},
["[DNT] Fury of N'Zoth"] = {
453133,
453186,
},
["[DNT] Q03 Draenei Conversation"] = {
453134,
},
["Bobina enroscada"] = {
453135,
1232286,
},
["[DNT] Q03 Goblin Conversation"] = {
453136,
},
["[DNT] Q03 Human Conversation"] = {
453137,
},
["[DNT] Q03 Orc Conversation"] = {
453138,
},
["Cancel Puzzle (DNT)"] = {
453139,
462932,
1216663,
},
["Noche en colapso"] = {
453140,
453141,
453153,
453154,
453171,
453173,
453184,
},
["[DNT] murroch saurolisk ping area"] = {
453143,
},
["Tromba de venenoceniza"] = {
453144,
453145,
},
["[DNT] Cogwalker Anim Replacement"] = {
453148,
},
["Telaraña de gasa"] = {
453149,
453152,
},
["[DNT] Cogwalker Mount Anim Replacement"] = {
453150,
},
["[DNT] Cogwalker Anim Replacement Auras"] = {
453151,
},
["Gafas chulas"] = {
453155,
},
["Armonización de Beledar"] = {
453156,
},
["Antorcha de espeleólogo"] = {
453163,
},
["Picadura necrótica"] = {
453164,
453174,
},
["Crueldad astuta"] = {
453172,
},
["Atacar punto de defensa"] = {
453178,
},
["Donar cera"] = {
453180,
},
["[DNT]Smokey Soil"] = {
453181,
},
["Riscos fisuradores"] = {
453187,
453188,
453190,
453192,
},
["Bola de Fuego fúngica"] = {
453191,
},
["Cetro de resquicio de esperanza"] = {
453193,
},
["Necro Warning (DNT)"] = {
453197,
},
["Temblor eyectante"] = {
453200,
1217608,
},
["[DNT] Q04 Beckon Conversation"] = {
453201,
},
["Aplastar tráquea"] = {
453202,
453203,
453262,
},
["[DNT] Cindering Wounds"] = {
453204,
},
["Efluvios persistentes"] = {
453211,
453377,
},
["Haz obsidiana"] = {
453212,
453213,
453214,
453275,
453310,
},
["Mención honorífica de la Hermandad del Torio"] = {
453215,
},
["Mención honorífica de la Tribu Zandalar"] = {
453217,
},
["Mención honorífica de los Rapiñadores"] = {
453218,
},
["Mención honorífica de la Liga de Arathor"] = {
453219,
},
["Mención honorífica de El Alba Argenta"] = {
453220,
},
["Mención honorífica del Bastión Fauces de Madera"] = {
453221,
},
["Mención honorífica de los Instructores de Sableinvernales"] = {
453223,
},
["Mención honorífica de los Instructores de Ravasaurios"] = {
453225,
},
["Mención honorífica del Clan Lobo Gélido"] = {
453226,
},
["Mención honorífica de la Guardia Pico Tormenta"] = {
453227,
},
["Mención honorífica de los Señores del Agua de Hydraxis"] = {
453228,
},
["Mención honorífica de los Escoltas Grito de Guerra"] = {
453229,
},
["Mención honorífica de los Centinelas Ala de Plata"] = {
453230,
},
["Mención honorífica del Linaje de Nozdormu"] = {
453231,
},
["[DNT] Player Can Move Through Cave Door"] = {
453238,
},
["Renovación de raíces"] = {
453242,
453252,
},
["Coágulo detonante"] = {
453247,
},
["Tortuga de batalla de ébano salvaje"] = {
453255,
},
["Ride [DNT]"] = {
453256,
459719,
},
["Levantar escarabajo no-muerto"] = {
453257,
},
["Llamitas"] = {
453266,
},
["[DNT] Fog Beast Effect"] = {
453269,
},
["Bomba de esporas de Trungal"] = {
453273,
453291,
453292,
},
["Restablecer tiempos de reutilización de alquimia"] = {
453274,
},
["Personal Phase Aura [DNT]"] = {
453276,
},
["Esporas de Trungal"] = {
453277,
},
["Bolsa de mensajero de Arathor"] = {
453281,
},
["Capitán de los sureki"] = {
453287,
453288,
},
["Ataque de cristal"] = {
453294,
453298,
},
["[DNT] Wicklighter Stand anim change"] = {
453296,
},
["Iniciar protocolos de retorno"] = {
453299,
},
["Invocar andangranajes"] = {
453300,
453301,
},
["Trozo de zafiro enorme"] = {
453304,
},
["Tied Up (DNT)"] = {
453308,
},
["Prisma pentáureo del profesor"] = {
453313,
},
["¡Cuánta abundancia!"] = {
453315,
},
["Eyectado de la ciudad"] = {
453316,
453351,
453819,
459043,
459044,
},
["Nerubian Swarmer - Carry Scroll [DNT]"] = {
453322,
},
["Champiñones de azúcar"] = {
453324,
},
["Botín abandonado"] = {
453325,
},
["Teletransporte a: Máquina del Despertar"] = {
453336,
460387,
},
["Teletransporte a: Vestíbulo del Despertar"] = {
453337,
},
["[DNT] Arbauch's Ward Visual"] = {
453347,
},
["Web Visuals Despawn [DNT]"] = {
453361,
},
["Clear Web Cocoon [DNT]"] = {
453363,
},
["Clear Web Visuals [DNT]"] = {
453364,
},
["Web Eject [DNT]"] = {
453365,
},
["Oyente de logros"] = {
453370,
},
["Awful [DNT]"] = {
453378,
},
["Shut Down Personal Phase [DNT]"] = {
453379,
},
["Poor [DNT]"] = {
453380,
},
["Pizarra pulida por la erosión"] = {
453381,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["Recuerdo de espinas"] = {
453386,
453390,
453396,
453559,
},
["[DNT] Ping Cogwalker - Walkoff"] = {
453389,
},
["Marca del erradicador"] = {
453391,
453392,
454666,
454673,
454677,
},
["[DNT] Tending the Bar"] = {
453397,
},
["Recuerdo de una batalla frenética"] = {
453401,
453410,
},
["[DNT] Final Vanishing Stalker Slain"] = {
453402,
},
["Torbellino de fuego"] = {
453405,
},
["Torbellino de tierra"] = {
453406,
},
["Torbellino de agua"] = {
453407,
465843,
},
["Torbellino de aire"] = {
453409,
},
["Launch Quest - The Dragon Isles Await [DNT]"] = {
453412,
453519,
465294,
465296,
},
["Finalize Dish [DNT]"] = {
453414,
},
["Quitando malas hierbas..."] = {
453417,
},
["Holograma de Trotecitos"] = {
453419,
},
["Shut Down set Ping Aura [DNT]"] = {
453421,
},
["Check for Players [DNT]"] = {
453422,
},
["[DNT] Scenario - Send Event - Progress Increment 3"] = {
453423,
},
["Sintiendo los efectos secundarios"] = {
453425,
453427,
},
["Racha afortunada"] = {
453428,
},
["Moco volátil"] = {
453429,
453431,
},
["Nerubian Priest - Hold Scroll [DNT]"] = {
453434,
},
["Torrente de lava"] = {
453435,
453437,
},
["Mina de hielo goblin"] = {
453436,
453438,
},
["Presencia inestable"] = {
453439,
453442,
},
["[DNT]Dummy Test"] = {
453446,
},
["Vanguardia de justicia"] = {
453451,
},
["Al límite"] = {
453457,
},
["Castigado hace poco"] = {
453463,
},
["Summon Rook [DNT]"] = {
453470,
},
["Speak to Shipwright [DNT]"] = {
453476,
},
["Remove Cocoon [DNT]"] = {
453479,
},
["[DNT] Summon Mineral Elemental"] = {
453480,
},
["Lo que el viento se llevó"] = {
453481,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
453483,
},
["Recuerdo de vida sostenida"] = {
453485,
453486,
453557,
},
["Fusibles de seguridad recalibrados"] = {
453488,
},
["[DNT] Drain Corpse"] = {
453489,
},
["Recuerdo de muerte burlada"] = {
453490,
453492,
453555,
},
["Teléfono del coche"] = {
453491,
},
["Mortacechador"] = {
453494,
},
["Decay Spread (DNT)"] = {
453495,
},
["[DNT] Questline Complete Send Event"] = {
453500,
},
["Shroom Destroyed (DNT)"] = {
453502,
},
["11.0 Delves - Nerubian - Submerge and Emerge (Hufton)"] = {
453504,
},
["Ondas de choque sureki"] = {
453507,
453509,
},
["Granada de bolsillo"] = {
453510,
453782,
},
["Remolino de descomposición"] = {
453511,
453512,
453514,
},
["Embate de descomposición"] = {
453513,
},
["[DNT] Summon Alternative Vignette Stalker"] = {
453515,
},
["[DNT] Start Scenario - Silithus"] = {
453516,
},
["Juguete acorde radiante"] = {
453517,
},
["Taumaturgo umbrío"] = {
453518,
},
["[DNT] Scenario - Send Event - Mid Boss Kill Credit"] = {
453520,
},
["Recuerdo de batalla frenética"] = {
453552,
},
["Tinte púrpura real"] = {
453558,
},
["Tinte rojo carmín"] = {
453561,
},
["Tinte verde arsénico"] = {
453566,
},
["Pacto de los ered'ruin"] = {
453568,
},
["[PH] Erupting Protection Seal"] = {
453569,
},
["[PH] Arathor Armor Patch"] = {
453570,
},
["[PH] Crystal Gazer's Gauntlets"] = {
453571,
},
["Bendición de Beledar"] = {
453572,
466607,
466608,
466612,
},
["[PH] Avoiding Grasp"] = {
453574,
},
["[PH] Entangled Claymore"] = {
453576,
},
["Alarido espeluznante"] = {
453577,
},
["[DNT] Get POI Bunnies"] = {
453578,
},
["Rasguño"] = {
453580,
1217677,
1277767,
},
["¡Zarpazo!"] = {
453588,
453591,
},
["Guardia apocalíptico"] = {
453590,
1251979,
},
["Caminar sangriento"] = {
453595,
},
["[DNT] The Black Blood Power Bar Color"] = {
453596,
},
["¡Extrae!"] = {
453597,
},
["Debilitación Arcana"] = {
453598,
453599,
},
["Armonización del éter"] = {
453600,
453601,
453602,
458388,
1243307,
},
["Ping Victory (DNT)"] = {
453603,
},
["Protocolo de exterminio"] = {
453611,
453612,
},
["Vela para mascotas"] = {
453621,
},
["Conjunto de clase de monje Maestro cervecero 11.0 (2 piezas)"] = {
453623,
},
["Conjunto de clase de monje Maestro cervecero 11.0 (4 piezas)"] = {
453624,
},
["Conjunto de clase de monje Viajero del viento 11.0 (4 piezas)"] = {
453625,
454505,
},
["Conjunto de clase de monje Viajero del viento 11.0 (2 piezas)"] = {
453626,
},
["Conjunto de clase de monje Tejedor de niebla 11.0 (4 piezas)"] = {
453627,
},
["Conjunto de clase de monje Tejedor de niebla 11.0 (2 piezas)"] = {
453628,
},
["Conjunto de clase de caballero de la Muerte Sangre 11.0 (2 piezas)"] = {
453629,
},
["Conjunto de clase de caballero de la Muerte Sangre 11.0 (4 piezas)"] = {
453630,
},
["Conjunto de clase de caballero de la Muerte Escarcha 11.0 (4 piezas)"] = {
453631,
},
["Conjunto de clase de caballero de la Muerte Profano 11.0 (4 piezas)"] = {
453632,
},
["Conjunto de clase de caballero de la Muerte Profano 11.0 (2 piezas)"] = {
453633,
},
["Conjunto de clase de caballero de la Muerte Escarcha 11.0 (2 piezas)"] = {
453634,
},
["Conjunto de clase de guerrero Armas 11.0 (2 piezas)"] = {
453636,
},
["Conjunto de clase de guerrero Armas 11.0 (4 piezas)"] = {
453637,
},
["Conjunto de clase de guerrero Furia 11.0 (4 piezas)"] = {
453638,
},
["Conjunto de clase de guerrero Furia 11.0 (2 piezas)"] = {
453639,
},
["Conjunto de clase de guerrero Protección 11.0 (2 piezas)"] = {
453640,
},
["Conjunto de clase de guerrero Protección 11.0 (4 piezas)"] = {
453641,
},
["Conjunto de clase de brujo Aflicción 11.0 (4 piezas)"] = {
453642,
},
["Conjunto de clase de brujo Aflicción 11.0 (2 piezas)"] = {
453643,
},
["Conjunto de clase de brujo Demonología 11.0 (2 piezas)"] = {
453644,
},
["Conjunto de clase de brujo Demonología 11.0 (4 piezas)"] = {
453645,
},
["Conjunto de clase de brujo Destrucción 11.0 (4 piezas)"] = {
453646,
},
["Conjunto de clase de brujo Destrucción 11.0 (2 piezas)"] = {
453647,
},
["Conjunto de clase de cazador Puntería 11.0 (2 piezas)"] = {
453648,
},
["Conjunto de clase de cazador Puntería 11.0 (4 piezas)"] = {
453650,
},
["Conjunto de clase de cazador Bestias 11.0 (4 piezas)"] = {
453651,
},
["Conjunto de clase de cazador Supervivencia 11.0 (2 piezas)"] = {
453652,
},
["Conjunto de clase de cazador Supervivencia 11.0 (4 piezas)"] = {
453653,
},
["Conjunto de clase de cazador Bestias 11.0 (2 piezas)"] = {
453654,
},
["Conjunto de clase de paladín Reprensión 11.0 (2 piezas)"] = {
453655,
},
["Conjunto de clase de paladín Reprensión 11.0 (4 piezas)"] = {
453656,
},
["Conjunto de clase de paladín Protección 11.0 (2 piezas)"] = {
453657,
},
["Conjunto de clase de paladín Sagrado 11.0 (2 piezas)"] = {
453658,
},
["Conjunto de clase de paladín Sagrado 11.0 (4 piezas)"] = {
453659,
},
["[DNT] Shortcut 1 Progress"] = {
453661,
},
["Conjunto de clase de paladín Protección 11.0 (4 piezas)"] = {
453662,
},
["Conjunto de clase de druida Guardián 11.0 (4 piezas)"] = {
453664,
},
["Conjunto de clase de druida Guardián 11.0 (2 piezas)"] = {
453665,
},
["Conjunto de clase de druida Equilibrio 11.0 (2 piezas)"] = {
453666,
},
["Conjunto de clase de druida Equilibrio 11.0 (4 piezas)"] = {
453667,
},
["Conjunto de clase de druida Restauración 11.0 (4 piezas)"] = {
453668,
},
["Conjunto de clase de druida Restauración 11.0 (2 piezas)"] = {
453669,
},
["Conjunto de clase de druida Feral 11.0 (2 piezas)"] = {
453670,
},
["Conjunto de clase de evocador Aumento 11.0 (4 piezas)"] = {
453671,
456220,
456221,
},
["Conjunto de clase de evocador Aumento 11.0 (2 piezas)"] = {
453672,
},
["Conjunto de clase de evocador Preservación 11.0 (2 piezas)"] = {
453673,
},
["Conjunto de clase de evocador Preservación 11.0 (4 piezas)"] = {
453674,
},
["Conjunto de clase de evocador Devastación 11.0 (4 piezas)"] = {
453675,
},
["Conjunto de clase de evocador Devastación 11.0 (2 piezas)"] = {
453676,
},
["Conjunto de clase de sacerdote Sagrado 11.0 (2 piezas)"] = {
453677,
},
["Conjunto de clase de sacerdote Sagrado 11.0 (4 piezas)"] = {
453678,
},
["Conjunto de clase de sacerdote Disciplina 11.0 (4 piezas)"] = {
453679,
},
["Conjunto de clase de sacerdote Disciplina 11.0 (2 piezas)"] = {
453680,
},
["Conjunto de clase de sacerdote Sombra 11.0 (2 piezas)"] = {
453681,
},
["Conjunto de clase de sacerdote Sombra 11.0 (4 piezas)"] = {
453682,
},
["Conjunto de clase de chamán Elemental 11.0 (2 piezas)"] = {
453684,
},
["Conjunto de clase de chamán Elemental 11.0 (4 piezas)"] = {
453685,
},
["[DNT] Accepting Donations"] = {
453686,
},
["Asesinato absoluto"] = {
453687,
453693,
},
["Ferocidad de F'harg"] = {
453704,
},
["Conjunto de clase de chamán Restauración 11.0 (2 piezas)"] = {
453705,
},
["Conjunto de clase de chamán Restauración 11.0 (4 piezas)"] = {
453706,
},
["Conjunto de clase de cazador de demonios Venganza 11.0 (2 piezas)"] = {
453707,
},
["Conjunto de clase de chamán Mejora 11.0 (4 piezas)"] = {
453708,
},
["Machaque acuoso"] = {
453709,
},
["Conjunto de clase de cazador de demonios Venganza 11.0 (4 piezas)"] = {
453710,
},
["Conjunto de clase de cazador de demonios Devastación 11.0 (2 piezas)"] = {
453711,
},
["Conjunto de clase de cazador de demonios Devastación 11.0 (4 piezas)"] = {
453712,
},
["Conjunto de clase de pícaro Asesinato 11.0 (2 piezas)"] = {
453713,
},
["Conjunto de clase de pícaro Asesinato 11.0 (4 piezas)"] = {
453714,
},
["Conjunto de clase de pícaro Forajido 11.0 (2 piezas)"] = {
453715,
},
["Conjunto de clase de pícaro Sutileza 11.0 (2 piezas)"] = {
453716,
},
["Conjunto de clase de pícaro Sutileza 11.0 (4 piezas)"] = {
453717,
},
["Conjunto de clase de pícaro Forajido 11.0 (4 piezas)"] = {
453718,
},
["Conjunto de clase de mago de Escarcha 11.0 (2 piezas)"] = {
453719,
},
["Conjunto de clase de mago de Escarcha 11.0 (4 piezas)"] = {
453720,
},
["Conjunto de clase de mago Fuego 11.0 (4 piezas)"] = {
453721,
},
["Conjunto de clase de mago Fuego 11.0 (2 piezas)"] = {
453722,
},
["Conjunto de clase de mago Arcano 11.0 (2 piezas)"] = {
453723,
},
["Conjunto de clase de mago Arcano 11.0 (4 piezas)"] = {
453724,
},
["[DNT] Bombing Run Drake Guard Tracking Aura"] = {
453725,
},
["Palabra de supremacía"] = {
453726,
},
["Ignición de llama perpetua"] = {
453727,
453734,
453762,
453764,
453765,
453796,
453797,
453836,
453837,
453838,
453839,
},
["Llegada por portal"] = {
453728,
},
["Alteración agudizada"] = {
453729,
},
["Partida por portal"] = {
453730,
},
["Canción radiante"] = {
453731,
},
["Vómito salobre"] = {
453732,
453733,
453747,
453748,
453757,
453760,
453761,
},
["Explosión de algas"] = {
453735,
453736,
453738,
453745,
453749,
458788,
},
["Patada a la sal"] = {
453739,
},
["Perro fiel"] = {
453741,
},
["Orbes de defensa aérea"] = {
453742,
453743,
453750,
453756,
453767,
},
["Kit de vela rápida Mechaveloz"] = {
453753,
453759,
},
["Aniquilación de Fuego Sagrado"] = {
453763,
},
["Nova de Fuego Sagrado"] = {
453766,
},
["Eco de bebedor de Ley"] = {
453770,
457507,
},
["Kill Credit: Kick Salt"] = {
453775,
},
["Llamas de los titanes"] = {
453776,
},
["Poder manifiesto"] = {
453783,
1245640,
},
["Cabrolito de ordenante terráneo"] = {
453785,
},
["[DNT] Nerubian Carry Food Tray 01"] = {
453794,
},
["Oleadas potenciadas"] = {
453799,
},
["Herramientas de recolección"] = {
453812,
463323,
},
["Componente de caos oculto"] = {
453813,
453817,
455326,
},
["[DNT] Cruisin' for a Bruisin'"] = {
453815,
453816,
453831,
},
["Hilo real"] = {
453820,
453825,
},
["Tiempo de reutilización de caos oculto"] = {
453823,
},
["Ciclo de energía"] = {
453828,
},
["Llamada del despertar"] = {
453840,
453841,
},
["Abort Conversations [DNT]"] = {
453842,
469374,
},
["Infusión concentrada"] = {
453844,
},
["Energía resonante"] = {
453845,
453846,
453850,
},
["Periodic Webbing Aura [DNT]"] = {
453853,
},
["Salto de montaña"] = {
453854,
453855,
},
["Víctima enredada"] = {
453856,
},
["Expiación del océano"] = {
453863,
453871,
455635,
},
["[DNT] Donating Aura"] = {
453866,
},
["Inspector comercial"] = {
453873,
},
["Regurgitar almas"] = {
453875,
453882,
453885,
453892,
453965,
455667,
},
["Verde militante"] = {
453876,
453878,
453879,
},
["Reserva de Tragoceniza"] = {
453877,
453971,
},
["[DNT] Alhainr Flower Aura"] = {
453881,
454604,
},
["Cancel Ribbon Spell Override Aura [DNT]"] = {
453886,
},
["Giroseda"] = {
453888,
453889,
},
["[DNT] Alhainr Ghost Effect"] = {
453890,
},
["Informando"] = {
453893,
},
["Púrpura de medianoche"] = {
453894,
},
["[DNT] REMOVE Donating Aura"] = {
453895,
},
["Transformación haranir"] = {
453896,
456427,
468982,
474041,
},
["Cantoespora"] = {
453897,
453945,
453946,
453976,
454417,
454597,
1222734,
1222738,
},
["See Harronir Transformed Phase"] = {
453903,
},
["[DNT] Tornado"] = {
453904,
},
["Patada de pie enorme"] = {
453906,
},
["Brutalidad demoníaca"] = {
453908,
},
["Tembleques"] = {
453913,
},
["Port to Zandalar [DNT]"] = {
453914,
462349,
},
["Port to Depot [DNT]"] = {
453915,
462345,
},
["Forma perfeccionada"] = {
453917,
},
["Gritos incesantes"] = {
453918,
453936,
453943,
},
["Infusión cósmica"] = {
453920,
},
["Cofre de galas soberanas"] = {
453922,
455871,
},
["Peniques"] = {
453923,
},
["[DNT] Shortcut 1 Activation"] = {
453928,
},
["Botín de equipo de batalla ligado a la banda guerrera de aventurero"] = {
453929,
},
["Indumentaria de rey esqueleto"] = {
453930,
},
["Superestrella"] = {
453932,
},
["Llave de arca restaurada a la venta"] = {
453933,
467093,
1224304,
},
["Llave de arca restaurada con descuento"] = {
453934,
467087,
},
["Eclosionando..."] = {
453937,
},
["Grilletes de telaraña"] = {
453941,
},
["[DNT] Highlight Me"] = {
453948,
},
["Mini ToS [DNT]"] = {
453952,
},
["Indumentaria de señor dorado"] = {
453961,
},
["Cúmulo de cristales de resonancia"] = {
453963,
467198,
},
["Indumentaria de aristocrático sanguino"] = {
453966,
},
["Grito de la matriarca de guerra"] = {
453967,
},
["Ira sanguina"] = {
453972,
},
["[DNT]Shadow Visual"] = {
453973,
},
["Web Beam - Guard to Prisoners[DNT]"] = {
453974,
},
["Bubble Visual [DNT]"] = {
453975,
},
["Invocar a P.E.R.R.E.T.E."] = {
453977,
},
["P.E.R.R.E.T.E."] = {
453978,
453979,
453988,
},
["Invocación en masa de arrumacos"] = {
453980,
},
["[DNT] Alhainr Nature Dissolve"] = {
453982,
},
["Administrar dosis con poción"] = {
453985,
},
["[DNT] Stomp Slime"] = {
453991,
},
["[DNT] Despawn Summoned Spores"] = {
453992,
},
["Dosis reciente"] = {
453996,
},
["Ráfaga quiebravoluntades"] = {
453997,
},
["Garra de Alhainr"] = {
453998,
},
["Potencia sostenida"] = {
454001,
454002,
},
["P.E.R.R.E.T.E. dormilón"] = {
454005,
},
["Lava hirviente"] = {
454013,
454215,
454216,
},
["[DNT] Faerin Sheathe"] = {
454018,
},
["[DNT] Nature Dissolve Out + Transform Invis Stalker"] = {
454031,
},
["Tarea especial desbloqueada"] = {
454041,
1240182,
1258416,
1271554,
1277255,
1278022,
1289808,
},
["Acordes radiantes"] = {
454043,
},
["Barrel Collected [DNT]"] = {
454045,
},
["Tunnel Collapsed [DNT]"] = {
454046,
},
["Generic Ride Aura Seat 1 (DNT)"] = {
454048,
},
["Luch Convo (DNT)"] = {
454054,
},
["Refrigerio copioso"] = {
454094,
454096,
462660,
1233738,
1233739,
1233740,
1233741,
1233742,
1233743,
1233744,
1233745,
1233746,
1233747,
1233748,
1233749,
1233750,
1233751,
1233752,
1233753,
1233754,
1233755,
1233756,
1233757,
1233758,
1233759,
1233760,
1233761,
1233762,
1233763,
1233764,
1233765,
1233766,
1233767,
1233768,
1233769,
1233770,
1305159,
},
["Copiosamente bien alimentado"] = {
454188,
462180,
462181,
462182,
462183,
462184,
462185,
462186,
462187,
462188,
462189,
462190,
462191,
462192,
462193,
462194,
462195,
462196,
462197,
462198,
462199,
462200,
462201,
462202,
462203,
462204,
462205,
462206,
462207,
462208,
462209,
462210,
1232076,
1232078,
1232080,
1232082,
1233703,
1233704,
1233705,
1233706,
1233707,
1233708,
1233709,
1233710,
1233711,
1233712,
1233713,
1233714,
1233715,
1233716,
1233717,
1233718,
1233719,
1233720,
1233721,
1233722,
1233723,
1233724,
1233725,
1233726,
1233727,
1233728,
1233729,
1233730,
1233731,
1233732,
1233733,
1284641,
1284642,
1284643,
1284644,
1284647,
1284648,
1284649,
1284650,
1285644,
1305150,
1305153,
1305155,
1305157,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Force Choke and Strangle (Hufton)"] = {
454190,
},
["Carga de mugre"] = {
454198,
454201,
454205,
454206,
454212,
454213,
454304,
},
["Llamar a la tormenta de truenos"] = {
454200,
454202,
},
["Presarraíz regenerativa"] = {
454211,
1308661,
},
["Cosmetic - Frozen Anim Book Read"] = {
454218,
},
["Teach Engineering Schematic (DNT)"] = {
454222,
454223,
454224,
454225,
454226,
454227,
454228,
454229,
454230,
454231,
454232,
454233,
454234,
454235,
454236,
454237,
454238,
454239,
454240,
454241,
454242,
454243,
454244,
454245,
454246,
454247,
454248,
454249,
454250,
454251,
454252,
454253,
454254,
454255,
454256,
454257,
454258,
454259,
454260,
454261,
454262,
454263,
454264,
454265,
454266,
454267,
454268,
454269,
454270,
454271,
454272,
454273,
454274,
454275,
454276,
454277,
454278,
454279,
454280,
454281,
459300,
461726,
},
["Lava furibunda"] = {
454283,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Destino tentado"] = {
454286,
},
["Void Missile - Cosmetic"] = {
454290,
454298,
1214007,
1214547,
1245590,
1258980,
},
["Tubería de fontanero terráneo"] = {
454291,
},
["[DNT] Cosmetic - Desaturate, Vertex (HCR)"] = {
454302,
},
["[DNT] Force Summoner to Cast Radiant Crystal"] = {
454303,
},
["[DNT] Clear"] = {
454306,
},
["[DNT]Check Aura"] = {
454307,
},
["Sujetar cofre"] = {
454309,
},
["Telas dentadas"] = {
454311,
},
["[DNT] Thunderstorm Allowance"] = {
454313,
},
["Standing on the Tracks [DNT]"] = {
454315,
},
["Silbato de felino grande"] = {
454320,
454490,
},
["Trampa de ciénaga"] = {
454340,
454724,
454742,
},
["[PH]Aura >=75"] = {
454346,
},
["[PH]75>Aura >=50"] = {
454347,
},
["[PH]50>Aura >=25"] = {
454348,
},
["Talismán de la Llama"] = {
454349,
454354,
454356,
},
["Gloria radiante"] = {
454353,
458359,
462048,
},
["Corrientes emergentes"] = {
454372,
454376,
},
["Fango abrasador"] = {
454374,
},
["Éxtasis maléfico mejorado"] = {
454378,
},
["Colisión estridente"] = {
454383,
454384,
454386,
},
["Restablecer tiempos de reutilización de ingeniería"] = {
454387,
},
["Piqueta maldita"] = {
454396,
454404,
454405,
461368,
},
["Rollo de tejetela exquisita"] = {
454397,
},
["Unga"] = {
454403,
454415,
454420,
454458,
},
["Clic en la larva de seda de araña"] = {
454406,
},
["[DNT] 11.0 Z5 - Cosmetic - 11GFX_Web_BuffChest_State"] = {
454407,
},
["Crear objeto para manos"] = {
454409,
},
["Crear objeto para cabeza"] = {
454410,
469458,
},
["Crear objeto para cintura"] = {
454413,
469455,
},
["Crear objeto para muñecas"] = {
454414,
469454,
},
["Grub fear aura [DNT]"] = {
454416,
454418,
},
["Negociar destino"] = {
454419,
454421,
},
["La bolsa cercenada"] = {
454431,
455548,
},
["Marcha inexorable"] = {
454432,
},
["Llegada de la Muerte"] = {
454433,
457333,
457343,
},
["Destino definido"] = {
454435,
},
["Vómito apestoso"] = {
454440,
},
["Convirtiéndose en un pescador algariano"] = {
454441,
},
["La habilidad en pesca y tú"] = {
454442,
},
["Lubina de río tranquila"] = {
454443,
},
["[DNT] WTF Storm"] = {
454444,
},
["[DNT] Droghun Cosmetic Cast"] = {
454449,
},
["[DNT] Highlight"] = {
454452,
1297325,
},
["[DNT] Clear the Bar"] = {
454456,
454459,
},
["[DNT] Gather Fuel Complete Credit"] = {
454460,
},
["Complete Event for Linked Quests [DNT]"] = {
454461,
469203,
},
["Bunga"] = {
454463,
},
["Flight Master (DNT)"] = {
454470,
},
["Nave: Alas 05 - Luz de alas"] = {
454473,
},
["Nave: Posterior 02 - Tubos de escape"] = {
454474,
},
["Nave: Frontal 05 - Farol"] = {
454475,
},
["Nave: Superior 03 - Zepelín"] = {
454476,
},
["Skardyn Jump - Rear Chasm 01 [DNT]"] = {
454477,
},
["Nave: Color de cuerpo 01 - Marrón"] = {
454478,
},
["Skardyn Jump - Rear Chasm 02 [DNT]"] = {
454479,
},
["Lluvia de la Cruzada"] = {
454481,
454486,
454487,
454500,
},
["[DNT] Wardstone Death"] = {
454482,
},
["Bendición augusta"] = {
454483,
454494,
},
["Uno con el viento"] = {
454484,
},
["Golpes de tigre"] = {
454485,
},
["Mero especiado crepuscular"] = {
454497,
455542,
},
["Ferocidad del tigre"] = {
454502,
454508,
},
["Hendimiento deforme"] = {
454521,
},
["[DNT] Skardyn Kill Counter"] = {
454532,
456837,
},
["Theater Troupe: CANCEL OPT-IN Aura [DNT]"] = {
454538,
},
["Pile of Barrels VFX [DNT]"] = {
454540,
},
["Rubble Spawned [DNT]"] = {
454545,
},
["Claves mejoradas"] = {
454547,
},
["Molienda mejorada"] = {
454548,
},
["Tintas mejoradas"] = {
454549,
},
["Contratos mejorados"] = {
454550,
},
["Misivas mejoradas"] = {
454551,
},
["Runas vantus mejoradas"] = {
454552,
},
["Cofre de actor aficionado"] = {
454553,
},
["Cofre de actor novato"] = {
454554,
},
["Cofre de actor experto"] = {
454555,
},
["Besando"] = {
454567,
},
["Lanzar cáliz"] = {
454572,
454573,
},
["Lanzar tapiz"] = {
454574,
454575,
},
["Waxbeard Charge No Provoke [DNT]"] = {
454581,
},
["Vuelo de esquife"] = {
454582,
},
["[DNT] Choice Complete Credit"] = {
454590,
463432,
},
["Persecución devoradora"] = {
454596,
454598,
454599,
},
["Llevando barril de petróleo"] = {
454601,
},
["Template Aura Fixer"] = {
454603,
},
["Kill Passenger [DNT]"] = {
454607,
},
["[DNT] Dead Shredder Flower Cosmetc"] = {
454608,
454623,
454624,
},
["Rugir"] = {
454610,
454611,
454612,
},
["Fallo mecánico"] = {
454614,
454615,
454643,
454644,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
454616,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
454626,
},
["[DNT] Extra Action Button"] = {
454627,
},
["Rapsodia de cuchillas"] = {
454628,
454665,
},
["Conmutar imán de chatarra"] = {
454631,
},
["Flag Tracking  Quest [DNT]"] = {
454635,
},
["Mediodía"] = {
454637,
},
["Coro devorador"] = {
454638,
},
["[DNT] Dead Shredder Flower Cosmetic"] = {
454640,
},
["[DNT] Question 1 Icon Highlight"] = {
454641,
},
["[DNT] Question 2 Icon Highlight"] = {
454642,
},
["[DNT] Question 3 Icon Highlight"] = {
454645,
},
["VFX - Pile of Barrels Explosion [DNT]"] = {
454646,
},
["[DNT] remove highlight auras"] = {
454648,
},
["VFX - Rocks Falling [DNT]"] = {
454651,
},
["Barrel Explosion [DNT]"] = {
454652,
},
["Mostrar radio de explosión"] = {
454654,
1232886,
1263829,
},
["[DNT] Alpha 12 Percent"] = {
454655,
},
["[DNT] Alpha 24 Percent"] = {
454656,
},
["[DNT] Alpha 36 Percent"] = {
454657,
},
["[DNT] Alpha 48 Percent"] = {
454658,
},
["[DNT] Alpha 60 Percent"] = {
454659,
},
["[DNT] Alpha 72 Percent"] = {
454660,
},
["[DNT] Alpha 84 Percent"] = {
454661,
},
["[DNT] Alpha 96 Percent"] = {
454662,
},
["[DNT] Summon Alhainr Ghost on Loot"] = {
454672,
},
["Skardyn Jump - Through Camp 02 [DNT]"] = {
454674,
},
["Nova de tierra"] = {
454675,
},
["Skardyn Jump - Through Camp 01 [DNT]"] = {
454676,
},
["Enjambre skardyn - Impacto en el suelo de Carga de salto"] = {
454678,
},
["<DNT> Arrow"] = {
454681,
455475,
},
["Micifuz tocado por las estrellas"] = {
454682,
},
["Teleport to Ground Floor [DNT]"] = {
454692,
},
["Alzarse de las cenizas"] = {
454693,
},
["[DNT] Alpha 0 Percent"] = {
454695,
},
["[DNT] Ping Spawngroup"] = {
454696,
1256511,
1290356,
},
["[DNT] Idle Check"] = {
454712,
456978,
457009,
},
["Can See Lynx Treasure [DNT]"] = {
454713,
},
["Cat on a Walk [DNT]"] = {
454717,
},
["Rabieta salvaje"] = {
454718,
454719,
},
["[DNT] Kill Me Ping"] = {
454723,
},
["Fragmentación de gravedad"] = {
454725,
1229033,
1231937,
1238713,
1238726,
},
["Lince con carne"] = {
454727,
},
["Descarga de actividad"] = {
454729,
454732,
454736,
458133,
},
["Calidez proveedora"] = {
454733,
},
["Bolsa de oro tintineante"] = {
454738,
1282128,
},
["[DNT] Cosmetic - Nerubian Carry Food Tray 04"] = {
454739,
},
["Tamaño amistoso"] = {
454740,
},
["Baboseante"] = {
454741,
},
["Repartiendo entrada"] = {
454743,
},
["Ascuatormenta"] = {
454744,
},
["[DNT] Cosmetic - Nerubian Carry Food Cocktails"] = {
454745,
},
["Cohetes de llama de las Sombras"] = {
454750,
},
["Mordedura sin querer"] = {
454764,
},
["Summoning (DNT)"] = {
454768,
},
["Teletransporte al Archivo (MA)"] = {
454773,
},
["Fusión de alma"] = {
454774,
},
["Teletransporte de vuelta a Dornogal (MA)"] = {
454775,
},
["[DNT] Cosmetic - Nerubian Mechanic - Suspension Web - Beam - 30' Range"] = {
454777,
},
["[DNT] Hallowfall Crystal Inverse Sound Squisher"] = {
454779,
},
["Powered Up (DNT)"] = {
454781,
1217854,
},
["Stomping Shoes (DNT)"] = {
454784,
},
["Desfibrilación"] = {
454791,
},
["Envoltura de relámpagos"] = {
454792,
},
["Free Lamplighter from Webs [DNT]"] = {
454797,
},
["Lectura mental"] = {
454798,
},
["Portallamas chisporroteante"] = {
454799,
454954,
454961,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["Bolsa de ingeniería"] = {
454801,
},
["Bolsa de alquimia"] = {
454802,
},
["Bolsa de joyería"] = {
454803,
},
["Bolsa de minería"] = {
454804,
},
["[DNT] Alhainr Summon Flowers"] = {
454805,
},
["[DNT] Alhainr Flower Aura - Targeting"] = {
454806,
},
["[DNT] Throw Mole"] = {
454811,
},
["[DNT] Mole Bite Cosmetic"] = {
454812,
},
["Vine Beam [DNT]"] = {
454814,
},
["Martillo de oportunidad"] = {
454817,
454849,
454850,
454852,
},
["Enjambre de alfazaques"] = {
454818,
460034,
460047,
460048,
460050,
},
["Stone Beam [DNT]"] = {
454819,
},
["[DNT] Mole Rides Player"] = {
454820,
},
["¡Te pillé!"] = {
454821,
454830,
},
["Agarre subyugador"] = {
454822,
454824,
},
["Mordisqueo sañoso"] = {
454825,
},
["[DNT] Kick Out Blocker Aura"] = {
454827,
},
["[DNT] Ping Mole Trap"] = {
454828,
},
["[DNT] Mole Trap Area Trigger"] = {
454829,
},
["Energía inicial del barón Braunpyke"] = {
454834,
},
["[DNT] Mole Rider Count"] = {
454836,
},
["Shaman Enhancement 11.0 Class Set 2pc"] = {
454838,
},
["Druid Feral 11.0 Class Set 4pc"] = {
454839,
},
["Zarpas infecciosas"] = {
454840,
454841,
},
["Ha ido de un pelo"] = {
454843,
454847,
},
["[DNT] Decrement Mole Count on Creator"] = {
454846,
},
["Caparazón vestigial"] = {
454851,
},
["[DNT] Beekeeper Room Audio Aura"] = {
454853,
},
["Can See Smuggler Treasure [DNT]"] = {
454854,
},
["Title Card [DNT]"] = {
454855,
},
["[DNT] Cancel Vicious Nibbling"] = {
454856,
},
["Herida infecciosa"] = {
454860,
472330,
},
["Vivacidad del Fuego"] = {
454862,
},
["Caparazón antimagia inferior"] = {
454863,
},
["Pinchos terráneos"] = {
454864,
454870,
454872,
},
["Create Key [DNT]"] = {
454869,
},
["<DNT> Cancel Arrow 1"] = {
454874,
},
["Telarañas takt'ik-as"] = {
454876,
},
["Descarga takt'ik-a"] = {
454877,
},
["Glifo de Atizar"] = {
454885,
468603,
},
["Tajo takt'ik-o"] = {
454888,
},
["[DNT] Kill Credit 02"] = {
454892,
},
["[DNT] Kill Credit 01"] = {
454893,
},
["[DNT] Kill Credit 03"] = {
454894,
},
["Levantar la mano"] = {
454895,
454896,
454898,
},
["Torre Tesla"] = {
454899,
},
["Látigo Tesla"] = {
454900,
},
["Cólera del Hendido"] = {
454901,
454902,
454903,
454904,
454906,
},
["Llevando bobina Tesla"] = {
454908,
},
["Desplegar bobina Tesla"] = {
454909,
},
["[DNT] Mole Nibble Effect"] = {
454913,
},
["[DNT] Remove Items 01"] = {
454914,
},
["[DNT] Remove Items 02"] = {
454915,
},
["[DNT] Remove Items 03"] = {
454916,
},
["[DNT] Low Harmony"] = {
454918,
},
["Oleada voltaica"] = {
454919,
},
["Acumulación de bilis"] = {
454927,
454944,
},
["Fuerza del tigre"] = {
454943,
},
["Rueca de vándalo de telaraña"] = {
454947,
454956,
},
["Ensartar carne"] = {
454951,
},
["Kill Credit: Tap List [DNT]"] = {
454952,
},
["Retumbo - Sonido"] = {
454955,
},
["Derribar la presa"] = {
454957,
},
["Spawn Shadow Reward [DNT]"] = {
454958,
454959,
},
["Rumble - Sound + Visual"] = {
454960,
},
["Nota armoniosa"] = {
454963,
454966,
458031,
458063,
458064,
},
["Nota armoniosa superior"] = {
454964,
454971,
},
["Espectáculo de un solo terráneo"] = {
454967,
},
["Escenario central"] = {
454968,
},
["Recuerdo del monasterio"] = {
454969,
454970,
},
["[DNT] Lightspark Report Choice"] = {
454972,
},
["Spoken to (DNT)"] = {
454973,
},
["Mushroom (DNT)"] = {
454974,
},
["Vivacidad de las Sombras"] = {
454975,
},
["Vivacidad de la Naturaleza"] = {
454976,
},
["Vivacidad de la Escarcha"] = {
454977,
},
["Vivacidad de la Luz"] = {
454978,
},
["Vivacidad de lo Arcano"] = {
454979,
},
["Vivacidad de la fuerza"] = {
454980,
},
["Vivacidad de la feria"] = {
454982,
},
["Alcance Arcano"] = {
454983,
},
["Summon Derill [DNT]"] = {
454984,
},
["Maintain Summon: Derill [DNT]"] = {
454985,
},
["[DNT] 11.0 Z1 - Giant Robot - Scorching Beam - 1 (RPS)"] = {
454992,
},
["[DNT] Surge Forward Hint"] = {
454993,
},
["[DNT] Whirling Surge Hint"] = {
454996,
},
["Piqueta de competidor algariano"] = {
454997,
},
["Daga de competidor algariano"] = {
454998,
},
["Cetro de competidor algariano"] = {
454999,
},
["Escudo de competidor algariano"] = {
455000,
},
["Hacha de competidor algariano"] = {
455001,
},
["Pincho de competidor algariano"] = {
455002,
},
["Espada magna de competidor algariano"] = {
455003,
},
["Espada de competidor algariano"] = {
455004,
},
["Rifle de competidor algariano"] = {
455005,
},
["Lámpara de competidor algariano"] = {
455006,
},
["Pilar de competidor algariano"] = {
455007,
},
["Bastón de competidor algariano"] = {
455008,
},
["Tenacidad de guardián"] = {
455011,
},
["<DNT> Marker"] = {
455014,
},
["[DNT] Scorching Beam Aura"] = {
455015,
},
["Cancelar auras por etiqueta"] = {
455017,
},
["[DNT] Force Cast Auras"] = {
455018,
},
["Aniversario de WoW"] = {
455020,
},
["[DNT] Q03a/b/c - Quest Accept Conversation"] = {
455024,
},
["Red apresadora"] = {
455026,
455032,
},
["Desaparición de invocación"] = {
455030,
470536,
},
["Oscuridad en la Luz"] = {
455033,
},
["Invocar a Pinchet"] = {
455035,
455036,
},
["Invocar a Peludín"] = {
455037,
455038,
},
["Invocar a Titilín"] = {
455039,
455040,
},
["Invocar a Gustavo"] = {
455041,
455042,
},
["Ataque matutino"] = {
455043,
},
["Recoger bandera"] = {
455045,
},
["Bendiciones del Vuelo Bronce"] = {
455050,
465631,
},
["Comenzar a trabajar"] = {
455055,
460809,
460922,
1224372,
},
["Eat Grub Achievement Aura [DNT]"] = {
455063,
},
["Tejido plañidero"] = {
455065,
},
["Ping Caterpillar [DNT]"] = {
455067,
},
["Descarga de telarañas voraces"] = {
455069,
},
["Poder del bosque"] = {
455070,
},
["Inyección rápida"] = {
455072,
},
["Infestado de esporas"] = {
455073,
},
["Festerbloom Call [DNT]"] = {
455074,
},
["Free Pets [DNT]"] = {
455076,
},
["Perseverancia del Señor Escarabajo"] = {
455078,
455080,
},
["Adepto del Buey Negro"] = {
455079,
},
["Guardia agudizada"] = {
455081,
},
["[DNT] Fog collector canceled warning"] = {
455082,
},
["Energización de escarabajo destrozacáscaras"] = {
455083,
},
["Portal NPC appearance - BC"] = {
455087,
455106,
},
["Incremento tormentoso"] = {
455088,
455089,
1268684,
},
["Montar en hilo"] = {
455092,
},
["Salva de descargas de Escarcha"] = {
455093,
},
["[DNT] Golf Ball + Arrows"] = {
455095,
},
["Descarga en arco"] = {
455096,
455097,
470532,
},
["Halo de Luz"] = {
455100,
},
["Olas de aplastamiento"] = {
455102,
455133,
455155,
},
["Portal NPC appearance - DF"] = {
455103,
},
["Portal NPC appearance - WoD"] = {
455105,
},
["Mota de energía"] = {
455107,
},
["Tromba agostadora"] = {
455108,
},
["[DNT] Goblin Mole Cosmetic"] = {
455109,
},
["Ultracarga"] = {
455110,
470398,
470406,
470409,
470412,
470414,
470415,
470416,
},
["Furia llameante"] = {
455111,
455116,
455119,
455121,
455124,
},
["Portal NPC appearance - MoP"] = {
455112,
},
["Portal NPC appearance - Legion"] = {
455113,
},
["Portal NPC appearance - BFA"] = {
455114,
},
["Portal NPC appearance - SL"] = {
455115,
},
["[DNT] Goblin Summon Mole Passenger"] = {
455118,
},
["Lanzas de escarcha permanente"] = {
455122,
460590,
},
["Energía conductiva"] = {
455123,
},
["Tormentas del despertar"] = {
455129,
455130,
462131,
1238133,
},
["Corazón de Sombras"] = {
455131,
},
["Bendición del fénix"] = {
455134,
455137,
},
["Magus amenazante"] = {
455135,
},
["Elixir de determinación"] = {
455139,
455179,
455180,
},
["[DNT]Truffle Scented"] = {
455142,
},
["Golpes acrobáticos"] = {
455143,
455144,
},
["[DNT] Collect Page"] = {
455145,
455151,
},
["Adoptar cabrolito coramármol"] = {
455146,
},
["Reiniciando la consola"] = {
455149,
},
["(DNT) Puzzle Solved, Credit"] = {
455150,
},
["Bocado sañoso"] = {
455153,
},
["[DNT]Energize Purple"] = {
455154,
},
["Neblina nocturna"] = {
455159,
},
["[DNT] Page Visual"] = {
455160,
},
["[DNT]Energize"] = {
455161,
460175,
1216506,
1216984,
1263535,
1283128,
},
["Venganza vivaz"] = {
455163,
},
["[DNT] EPE RTC"] = {
455165,
},
["Guía del submundo"] = {
455171,
455172,
},
["[DNT]Energize Start"] = {
455173,
460179,
1216507,
1216983,
},
["Colisión volcánica"] = {
455174,
455178,
455181,
},
["Succión mental"] = {
455184,
},
["Ola vivaz"] = {
455185,
},
["Destrucción vivaz"] = {
455187,
},
["Tromba de aniquilación"] = {
455188,
455196,
455198,
456148,
},
["[DNT] Necropolis Visuals"] = {
455189,
456857,
},
["Capullo mortífero"] = {
455190,
455192,
455230,
455231,
},
["[DNT] Thick Fog Aura"] = {
455193,
},
["Look At Me! (DNT)"] = {
455194,
},
["Mente absorbida"] = {
455197,
455283,
},
["[DNT] Antifogmatic Override Aura"] = {
455200,
},
["Carne del Vacío solidificada"] = {
455201,
},
["Machaque minero"] = {
455202,
455203,
},
["Avisar a seguidor"] = {
455205,
},
["Oleada desmontadora"] = {
455207,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["Poison Trap (DNT)"] = {
455210,
},
["Dando aperitivo"] = {
455215,
},
["Ataques de absorción"] = {
455223,
},
["[DNT] Tidal Guardian Lightning Cosmetic"] = {
455224,
},
["Cristales"] = {
455225,
455226,
},
["[DNT] Bunny Ping"] = {
455235,
},
["[DNT] Suspicious Rock Rumble"] = {
455240,
},
["Cumbres Tormentosas"] = {
455241,
},
["Dragonblight - Lumber - Scenario Aura [DNT]"] = {
455243,
},
["Mod velocidad 500%"] = {
455244,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Dyed Silk Spool - Random Color"] = {
455246,
},
["Llevando madera sospechosamente ligera"] = {
455247,
},
["Golpe de madera"] = {
455248,
},
["[DNT] Big Arrows"] = {
455254,
},
["Aglomerar"] = {
455256,
},
["Tormenheim"] = {
455257,
},
["Val'sharah"] = {
455258,
},
["Estrecho de Tiragarde"] = {
455259,
472122,
},
["Campo de esporas"] = {
455260,
455278,
455298,
455302,
},
["Drustvar"] = {
455261,
1262217,
},
["Valle Canto Tormenta"] = {
455262,
},
["Revendreth"] = {
455264,
},
["Ardenweald"] = {
455265,
},
["Zereth Mortis"] = {
455266,
},
["[DNT] Cask-cruncher Landing Knockback"] = {
455270,
},
["Llanuras de Ohn'ahra"] = {
455271,
},
["Ofrenda de llama pura"] = {
455272,
455429,
},
["Puñetazo abisal"] = {
455273,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Spool04"] = {
455276,
},
["[DNT] Spook Eagles - Ping Spell"] = {
455280,
},
["[DNT] Cask-cruncher Leap"] = {
455282,
},
["[DNT] High Jump"] = {
455285,
455286,
1217543,
},
["Eclipse dulce"] = {
455290,
455297,
455541,
},
["Ensamblaje anciano"] = {
455291,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 02"] = {
455292,
},
["Sanación total realizada"] = {
455294,
},
["Depositando..."] = {
455295,
455303,
},
["Daño total infligido"] = {
455296,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn06"] = {
455299,
},
["[DNT]Remove Potion Overrides"] = {
455300,
},
["Sanación personal realizada a Ícaro"] = {
455306,
},
["[DNT] Cogwalker Projection pt 2"] = {
455309,
},
["[DNT] Q01 - Abandon Cover Spell"] = {
455311,
},
["Daño personal infligido a Ícaro"] = {
455312,
},
["Veneno revitalizante"] = {
455313,
},
["[DNT] Cogwalker Projection pt 1"] = {
455319,
},
["Until Canceled Uber DoT"] = {
455320,
},
["Impacto de madera"] = {
455321,
},
["[DNT] Q03a/b - Accept Spell"] = {
455324,
},
["Estofado de talloscuro"] = {
455325,
455331,
455335,
},
["Mina de caos revelada"] = {
455327,
455328,
},
["Determinación de explorador"] = {
455329,
1249691,
},
["Maldición de Arroyoplata"] = {
455330,
},
["¡Abriéndose paso!"] = {
455333,
},
["¡Aúpa!"] = {
455336,
455342,
455343,
},
["Robar: cera burbujeante"] = {
455337,
},
["Interact 2 [DNT]"] = {
455341,
},
["Sanación total realizada a Ícaro"] = {
455347,
},
["Daño total infligido a Ícaro"] = {
455348,
},
["Interact 1 [DNT]"] = {
455349,
},
["Escarcha de Kx"] = {
455351,
},
["Púas óseas dentadas"] = {
455352,
},
["Invocar bocafilada de cueracero esquivo"] = {
455353,
},
["[DNT] Holding Bell"] = {
455356,
},
["Sombra de Nx"] = {
455361,
455362,
455364,
},
["Proclama de la reina"] = {
455363,
},
["Detonación oscura"] = {
455374,
461480,
},
["[DNT] Time Extra Action"] = {
455379,
455381,
455382,
},
["Puñetazo de piñones"] = {
455380,
},
["Toque tóxico"] = {
455384,
},
["Nubes de feromonas"] = {
455385,
},
["Mandato fatal"] = {
455386,
},
["Reverberación abisal"] = {
455387,
455416,
},
["Simbiosis"] = {
455392,
455534,
455535,
455536,
455537,
463232,
463610,
},
["Resplandor"] = {
455393,
},
["Infección repugnante"] = {
455396,
},
["Guadaña purulenta"] = {
455397,
458123,
458128,
459238,
1235165,
1241077,
1241719,
1241732,
},
["[DNT] Generic - RP - General Trigger: 32 - Area Trigger (ELM)"] = {
455405,
},
["11.0 Delves - Evolved Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
455407,
},
["Bandera terránea"] = {
455409,
},
["Blocker Aura 2 [DNT]"] = {
455410,
},
["Blocker Aura 1 [DNT]"] = {
455411,
1243377,
},
["Crystal Visual"] = {
455412,
},
["Degradación atrófica"] = {
455415,
455598,
},
["[DNT] Tadpole Freed Counter"] = {
455418,
},
["Vela menguante de espeleólogo"] = {
455419,
},
["Vela de espeleólogo"] = {
455420,
455427,
455440,
455444,
},
["Calmando..."] = {
455421,
},
["Renacuajos liberados"] = {
455422,
},
["[DNT] Test Mana-Tombs"] = {
455423,
},
["Músculo exquisitamente arrancado"] = {
455424,
},
["Invocar renacuajos"] = {
455425,
},
["Cebo kobismal ilusorio"] = {
455426,
},
["Difusión de barrera"] = {
455428,
},
["Impacto de arpón"] = {
455431,
1253047,
1293624,
1293638,
1293640,
1293643,
1293647,
},
["Insignia de Arathor brillante"] = {
455432,
455433,
455434,
},
["Confidente de vela"] = {
455435,
455445,
455448,
455453,
},
["Núcleo de traje de poder inestable"] = {
455436,
455441,
455454,
455455,
455456,
},
["Selección de objetivos restringida"] = {
455439,
},
["¡Encender!"] = {
455443,
455480,
},
["Marca de luz succionadora"] = {
455446,
},
["Llama no tan suave"] = {
455447,
455479,
},
["Marca de Shatug"] = {
455449,
},
["Marca de F'harg"] = {
455450,
},
["Truco rápido de paseo de Mechaveloz"] = {
455451,
},
["Emblema de tejesombras kaheti"] = {
455452,
455467,
},
["Preservación letal"] = {
455461,
455466,
455470,
455474,
},
["Ritual oscuro de tejesombras kaheti"] = {
455464,
},
["Invocar can umbrío"] = {
455465,
},
["Luz succionada"] = {
455468,
},
["Vela apestosa temible"] = {
455472,
},
["[DNT] Pause Anim"] = {
455473,
455492,
},
["<DNT> Cancel Arrow 2"] = {
455477,
},
["<DNT> Cancel All Arrows"] = {
455478,
460837,
1233032,
},
["Cera maloliente"] = {
455481,
},
["Poderío abrumador"] = {
455483,
},
["Colmillo desmontable"] = {
455484,
},
["Rechinador"] = {
455487,
1323192,
},
["Tajo de penumbra"] = {
455489,
455491,
},
["Desenfreno sangriento"] = {
455490,
},
["Colección de libros arathi"] = {
455494,
},
["Ansia profunda"] = {
455495,
},
["Delay Credit Trigger [DNT]"] = {
455497,
455498,
},
["Estratega experto"] = {
455499,
},
["Incensario de brillo dorado"] = {
455500,
},
["Continuación brutal"] = {
455501,
},
["[DNT] Summon Wasp"] = {
455505,
},
["Dummy Ping Gossip [DNT]"] = {
455510,
},
["Reliquia necrótica inerte"] = {
455511,
455512,
455514,
455516,
456699,
458279,
459092,
459093,
459094,
459095,
459096,
459097,
459098,
459099,
459100,
459101,
459102,
459103,
459104,
459105,
459106,
},
["Alba tejida"] = {
455521,
455522,
457627,
},
["Ocaso tejido"] = {
455523,
457628,
457630,
457655,
},
["Tejer el amanecer"] = {
455526,
455527,
},
["Tejer el ocaso"] = {
455529,
455530,
},
["[DNT] Test Underbog"] = {
455540,
},
["Manjar floreciente"] = {
455544,
},
["Espinas venenosas"] = {
455546,
},
["[DNT] Shurrai Weapon"] = {
455547,
},
["[DNT] Shredder Launch"] = {
455550,
},
["El Valle de los Cuatro Vientos"] = {
455553,
},
["[DNT] Ride Shredder"] = {
455556,
},
["[DNT] Ride Shredder - Aura"] = {
455557,
},
["Columna de viento"] = {
455558,
},
["Gran volatilidad"] = {
455559,
455560,
455562,
455565,
455567,
455568,
469386,
470033,
},
["Ira de la tierra"] = {
455564,
},
["Oblación maligna"] = {
455569,
},
["Gambito del maestro de canes"] = {
455572,
455611,
455615,
455621,
},
["Sombras dispuestas"] = {
455573,
},
["Sombras reforzadoras"] = {
455577,
},
["[DNT] Catch a Ride - Ping Prospera"] = {
455582,
},
["Fatalidad eterna"] = {
455585,
},
["Calavera de Alhainr"] = {
455591,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["Reliquia de tiempo perdido"] = {
455597,
456659,
459067,
459068,
459071,
459072,
459075,
459076,
},
["[DNT] Scenario: Codex of Chromie Queue"] = {
455600,
},
["Reliquia de sangre de Zekvir"] = {
455601,
456682,
456684,
456685,
456686,
459134,
459135,
459136,
459137,
459138,
459140,
459141,
459142,
459143,
459144,
459146,
459147,
459148,
459149,
459150,
},
["Reliquia de consciencia"] = {
455602,
456708,
459108,
459109,
459112,
459113,
459116,
459117,
},
["Ayuda de niffen"] = {
455606,
455612,
1242351,
1242354,
},
["[DNT] Shurrai Energy"] = {
455608,
},
["Asalto de cigüeñal"] = {
455613,
455644,
},
["Call Niffen (DNT)"] = {
455614,
},
["[DNT] Cosmetic - 11GFX Web Root State - Base"] = {
455616,
},
["Geezle Gigachispa"] = {
455618,
},
["Triangulando"] = {
455620,
},
["[DNT] Triangulating VFX Small"] = {
455623,
},
["[DNT] Q01ab Accept Event"] = {
455624,
},
["[DNT] Triangulating VFX Large"] = {
455625,
},
["Show Cinderhoney [DNT]"] = {
455627,
},
["[DNT] Q06ab Accept Conversation"] = {
455628,
},
["[DNT] Q07ab Accept Conversation"] = {
455629,
},
["Sombrerete brillibrilli"] = {
455632,
},
["[DNT] Summon Triangulation Matrix"] = {
455633,
},
["[DNT] Triangulation Enemies Ping"] = {
455637,
},
["[DNT] Triangulation Enemies Aura"] = {
455638,
},
["Sudario del ahogado"] = {
455639,
455642,
},
["Esencia ensombrecida"] = {
455640,
455643,
455653,
455654,
455966,
},
["[DNT] Widget Controller"] = {
455645,
},
["Despreocupado e hidratado"] = {
455646,
},
["Golpe de legión potenciado"] = {
455647,
},
["Apropiarse de esquife robado"] = {
455648,
455652,
},
["Ola sanguina"] = {
455655,
},
["Abrazo oscuro"] = {
455656,
},
["[DNT] Clean Up Q80566"] = {
455658,
},
["Montando en un esquife robado"] = {
455659,
},
["Buscador de historia"] = {
455665,
},
["[DNT] Cogwalker Close to Rubble Ping"] = {
455668,
},
["[DNT] Force Summoner to Ping Energy Reading Bunny"] = {
455672,
},
["[DNT] Ping Energy Reading Bunny + Cogwalker"] = {
455673,
},
["Eco de Azj'Aqir"] = {
455674,
},
["Scaling Skill Test (DNT)"] = {
455675,
},
["Asalto desde abajo"] = {
455676,
455682,
455686,
},
["Celosía umbría"] = {
455679,
},
["Bibelot"] = {
455680,
456522,
456525,
},
["Intuición"] = {
455681,
455683,
1223797,
1223798,
1223799,
},
["[DNT] Read Scroll Statue"] = {
455684,
},
["[DNT] Name Override: Dormant Golem"] = {
455685,
},
["Grant Kill Credit: History found (any) [DNT]"] = {
455687,
},
["Prof Gear Skill Bonus (DNT)"] = {
455688,
455689,
455690,
455691,
455692,
455693,
455694,
455695,
455696,
455697,
455698,
455699,
455700,
455701,
455702,
455703,
455704,
455705,
455706,
455707,
455708,
455709,
455710,
455711,
455712,
455713,
455714,
455715,
455716,
455717,
455718,
455719,
455720,
455721,
455722,
455723,
455724,
455725,
455726,
455727,
455728,
455729,
455730,
455731,
455732,
455733,
455734,
455735,
455736,
455737,
455738,
455739,
455740,
455741,
455742,
455743,
455744,
455745,
455746,
455747,
455748,
455749,
455750,
455751,
455752,
455753,
455754,
455755,
455756,
455757,
455758,
455759,
455760,
455761,
455762,
455763,
455764,
455765,
455766,
455767,
455768,
455769,
455770,
455771,
455772,
455773,
455774,
455775,
455776,
455777,
455778,
455779,
455780,
455781,
455782,
455783,
455784,
455785,
455786,
455787,
455788,
455789,
455790,
455791,
1234137,
1234138,
1234139,
1234140,
1234141,
1234142,
1234143,
1234144,
1234145,
1234146,
1234147,
1234148,
1234149,
1234150,
1234151,
1234152,
1234153,
1234154,
1234155,
1234156,
1234157,
1234158,
1234159,
1234160,
1234161,
1234162,
1234163,
1234164,
1234165,
1234166,
1234167,
1234168,
1234169,
1234170,
1234171,
1234172,
1234173,
1234174,
1234175,
1234176,
1234177,
1234178,
1234179,
1234180,
1234181,
1234182,
1234183,
1234184,
1234185,
1234186,
1234187,
1234188,
1237933,
1237934,
1237935,
},
["Voidfield (DNT)"] = {
455792,
1218001,
},
["Susurros de la Corte de la Seda"] = {
455794,
455796,
455798,
455807,
455811,
},
["[DNT] Void Dissolve + Transform Invis Stalker"] = {
455795,
},
["Poderío de Cenarius"] = {
455797,
455801,
},
["Maldición de zarcillos"] = {
455800,
455802,
455806,
},
["Llamar falla"] = {
455809,
},
["Machacar repollo"] = {
455812,
},
["Hold Bag [DNT]"] = {
455813,
1219444,
1253291,
},
["Cosechar repollo"] = {
455815,
},
["Manto de la Luz"] = {
455818,
},
["Interdicción de cosechador"] = {
455819,
},
["Tesoro inusual"] = {
455820,
455840,
},
["Inyección de interdicción"] = {
455821,
},
["Tesoro poco común"] = {
455826,
},
["Tesoro épico"] = {
455827,
},
["Estrobo algariano"] = {
455829,
455830,
455832,
456706,
},
["Give Severed Threads Rep [DNT]"] = {
455833,
},
["[DNT]Summon Neurbians"] = {
455834,
},
["Give Assembly of the Deeps Rep [DNT]"] = {
455835,
},
["Give Council of Dornogal Rep [DNT]"] = {
455836,
},
["Give Hallowfall Arathi Rep [DNT]"] = {
455837,
},
["[DNT]Unnamed Beetle Summon"] = {
455844,
},
["Sacar trufas con una cornaconcha"] = {
455845,
},
["Maltrecho y magullado"] = {
455847,
},
["Marca de paranoia"] = {
455849,
},
["Marca de ira"] = {
455850,
},
["Formación inestable"] = {
455854,
455856,
},
["Pisotón disolvente"] = {
455860,
},
["Bofetón de pez"] = {
455866,
},
["[DNT] Caustic Drone"] = {
455867,
},
["Espinas bioactivas"] = {
455870,
457599,
},
["Forma diminuta"] = {
455874,
},
["Nova de reformación"] = {
455878,
},
["Torrente resonante"] = {
455879,
455883,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["Buscar el alijo"] = {
455882,
456056,
456063,
456066,
456071,
456075,
456080,
456085,
456093,
456096,
456099,
456104,
463929,
},
["[DNT] Weave-Rat Control - Resume Ping"] = {
455886,
},
["Clamatormentas voltaico"] = {
455887,
455888,
},
["[DNT] Weave-Rat Control - Area Trigger"] = {
455889,
463996,
},
["[DNT] Weave-Rat Control - Summon"] = {
455890,
456055,
456062,
456065,
456070,
456074,
456079,
456084,
456092,
456095,
456098,
456103,
463993,
464012,
464013,
464014,
464015,
464016,
464018,
464019,
464020,
464021,
464022,
464023,
},
["Golpe de azerita"] = {
455893,
},
["Comprobador de marca"] = {
455897,
455898,
},
["Puñalada en la tripa"] = {
455901,
1283406,
},
["Baba filtrada"] = {
455904,
},
["Aliento escaldante"] = {
455909,
455913,
},
["Golpe de tormenta voltaica"] = {
455910,
},
["[DNT] Weave-Rat Control - Stop Ping"] = {
455911,
},
["[DNT] Weave-Rat Control - Summon Object"] = {
455919,
456054,
456060,
456064,
456067,
456073,
456077,
456082,
456090,
456094,
456097,
456102,
},
["Empalar con precisión"] = {
455923,
455925,
455926,
455930,
},
["Regreso a la guarida"] = {
455927,
455929,
459289,
},
["Aguijón de las Sombras"] = {
455937,
455938,
},
["Caparazón de comandante"] = {
455939,
456119,
},
["[DNT] Steam Aura"] = {
455942,
},
["Eructo corrupto"] = {
455943,
},
["Serenidad absoluta"] = {
455945,
456499,
1246517,
1250548,
1250581,
},
["[DNT] Patching SFX Aura"] = {
455947,
},
["[DNT] Patching SFX Periodic"] = {
455948,
},
["Bomba de Luz robada"] = {
455957,
455958,
},
["[DNT] Test Blood Furnace"] = {
455963,
},
["[DNT] Boss Cave Area Aura"] = {
455968,
},
["Piedra fracturada"] = {
455971,
},
["[DNT] Danagh Holding Mem Gem"] = {
455973,
},
["[DNT] Console Sparks"] = {
455980,
1221056,
},
["Reparando la consola"] = {
455981,
456001,
456002,
456004,
456005,
456006,
},
["Buscando un alijo"] = {
455982,
463933,
},
["Lluvia de fragmentos"] = {
455984,
455985,
455986,
456091,
},
["[DNT] Ping Chive: Dig Spot A"] = {
455988,
},
["Perdición de Escarcha"] = {
455993,
1228433,
1228436,
1228440,
1228443,
1229279,
1229310,
1229311,
1229520,
1264028,
},
["Fijado en el tiempo"] = {
455995,
},
["Escarcha destrozada"] = {
455996,
},
["Energía inicial de Anub'arash"] = {
455997,
},
["[DNT] Q05a+b Complete Ping"] = {
456000,
},
["Rastreador de progresión"] = {
456003,
},
["[DNT] Smoke and Sparks on Console"] = {
456007,
456029,
456030,
456031,
456032,
456033,
},
["Reparar proyector de posibilidades"] = {
456017,
},
["Hasta el infinito y más allá - Inicios"] = {
456020,
},
["[DNT] summon Chive"] = {
456022,
},
["[DNT] maintain summon Chive"] = {
456023,
},
["Batidor de competición"] = {
456024,
},
["[DNT] Set Pact Levels, All"] = {
456025,
},
["[DNT] Weave-Rat Control - Aura Cancel"] = {
456026,
},
["Trofeo de pesca"] = {
456034,
},
["Planeador de seguridad Zum-Zum"] = {
456035,
},
["Mochila propulsora Zum-Zum"] = {
456036,
456041,
},
["Influencia de Zekvir"] = {
456037,
464346,
},
["Picado Zum-Zum"] = {
456039,
456040,
},
["Hasta el infinito y más allá - Comodidad en las alturas"] = {
456042,
},
["Hasta el infinito y más allá - Más allá del infinito"] = {
456043,
},
["[DNT] Test The Botanica"] = {
456050,
},
["Misiones del mundo de cornaconchas de Rak-Ush desbloqueadas"] = {
456051,
},
["[DNT] Spawn Reverse Cast"] = {
456059,
},
["[DNT] Summoner Cosmetic Channel"] = {
456061,
},
["Naipe de la Luna Negra costroso"] = {
456068,
},
["Hilos pegajosos"] = {
456072,
460789,
460798,
460799,
460808,
},
["Languidez abisal"] = {
456101,
},
["Traducción polimórfica: nerubiano"] = {
456122,
},
["Buscacebos algariano"] = {
456126,
},
["Pescacebos algariano"] = {
456127,
},
["Lanzando especias"] = {
456129,
},
["Engendrar ilusiones"] = {
456130,
456131,
456132,
},
["Remove Electrifying [DNT]"] = {
456134,
},
["Aliento del océano"] = {
456135,
456136,
},
["Estallido volcánico"] = {
456142,
},
["¿Qué es un estrobo algariano?"] = {
456150,
},
["Diario de pesca - Aprender - ¿Qué es un estrobo algariano?"] = {
456151,
},
["Buscacebos"] = {
456152,
},
["Diario de pesca - Aprender - Buscacebos"] = {
456153,
},
["Pescacebos"] = {
456154,
},
["Diario de pesca - Aprender - Pescacebos"] = {
456155,
},
["Carnada habilidosa"] = {
456156,
1303623,
},
["Carnada ensangrentada"] = {
456157,
458864,
},
["[DNT] Summon History Holder"] = {
456160,
},
["A medio teletransportar"] = {
456163,
},
["[DNT] History attachment: brick"] = {
456165,
},
["Local - Routine Maintenance - Feign Death (Sitting) [DNT]"] = {
456166,
},
["[DNT] poof"] = {
456167,
},
["[DNT] Arbauch Holo Effect"] = {
456168,
},
["Erupción subterránea"] = {
456171,
456172,
},
["Escaneando anomalía"] = {
456173,
},
["[DNT]Grim Batol Death Plane Teleport"] = {
456175,
456196,
},
["Transposición errática"] = {
456176,
},
["[DNT] history de-summon ping"] = {
456178,
},
["Competición de pesca de Mereldar"] = {
456180,
},
["Diario de pesca - Aprender - Competición de pesca de Mereldar"] = {
456181,
},
["Furia de la Cruzada"] = {
456183,
},
["Empujar el botín + Completar misión"] = {
456185,
},
["[DNT] Golem Holding Memory Gem"] = {
456191,
},
["Vaelisia Ping (DNT)"] = {
456192,
},
["[DNT] Generic - Knockback (Points: 50, Horizontal Speed: 150) with Knockdown Visual"] = {
456199,
},
["Isla de Dorn"] = {
456200,
456588,
459835,
},
["Cavernas Resonantes"] = {
456201,
456589,
459814,
},
["Azj-Kahet"] = {
456203,
456591,
},
["Caja celeste del sha de la ira"] = {
456206,
456207,
},
["Pinzas dobles"] = {
456211,
},
["Marca de Gorribal"] = {
456214,
},
["Maldición de pez demonio"] = {
456216,
},
["[DNT] Arbauch Cogwalker Interact"] = {
456217,
},
["[DNT]Very Hungry Ploughworm"] = {
456218,
},
["Activar recombobulatrón"] = {
456225,
},
["Pasiva de defensa del general - Placas"] = {
456226,
463152,
1223210,
1226381,
},
["Pasiva de defensa del general - Malla"] = {
456227,
},
["Pasiva de defensa del general - Tela"] = {
456228,
},
["Oleaje oceánico"] = {
456229,
},
["Escupir carne del Vacío"] = {
456233,
},
["Contador de escalada"] = {
456234,
},
["Delirio punzante"] = {
456235,
456245,
},
["Cámara criogénica"] = {
456237,
456370,
456371,
},
["Hiperpirexia"] = {
456238,
458169,
},
["[DNT] kobold rummaging visual"] = {
456239,
},
["El largo invierno"] = {
456240,
},
["Discombobulado"] = {
456247,
1216627,
},
["Despawn Clones, Cancel Conversations, Update Phases"] = {
456248,
},
["Retumbar"] = {
456249,
456250,
470186,
},
["Accidente de teletransportador"] = {
456251,
456260,
},
["Corrupción en cadena"] = {
456253,
},
["Machaque de garras"] = {
456257,
456258,
},
["Baliza de luciérnagas"] = {
456259,
462638,
462639,
},
["[DNT] Final Sting"] = {
456264,
},
["Éxito de escalada"] = {
456266,
},
["¡Deprisa, deprisa!"] = {
456267,
},
["Comprobación de escalada"] = {
456268,
},
["Puño de algas"] = {
456269,
},
["Inducción rápida"] = {
456270,
},
["Arrow [DNT]"] = {
456279,
472277,
},
["Tajo heroico"] = {
456284,
},
["Obra de duelo completado"] = {
456285,
},
["Obra de odisea completada"] = {
456287,
},
["Obra de comedia completada"] = {
456288,
},
["Obra de melodrama completado"] = {
456289,
},
["Obra de tragedia completada"] = {
456290,
},
["Salva de sobrestante"] = {
456292,
456298,
},
["Sobrecargar depósito de menas enmarañado"] = {
456294,
},
["Invocar ruecarañas"] = {
456296,
},
["[DNT] Summon Superfan"] = {
456299,
},
["[DNT] Speed - Spawn Spell"] = {
456300,
},
["[DNT] Superfan Waiting"] = {
456304,
},
["[DNT]Despawn Ping"] = {
456305,
},
["Ruecaraña"] = {
456307,
},
["Fragmentación infernal"] = {
456310,
},
["\"Detector de historia\""] = {
456313,
},
["[DNT] History Finder override aura"] = {
456314,
},
["Bombardeo de tejido nefasto"] = {
456317,
456324,
456329,
},
["[DNT] Evil Goat Trigger Aura"] = {
456318,
},
["Golpe oscurecedor"] = {
456319,
},
["Nova de Fuegoscuro"] = {
456321,
},
["Pincho de veneno"] = {
456326,
},
["Grumo de cera"] = {
456331,
},
["[DNT] Say Chive found something"] = {
456334,
},
["[DNT] It's a...."] = {
456335,
},
["[DNT] Rock!"] = {
456336,
},
["[DNT] Debuff Kill Credit"] = {
456345,
},
["Invocar horda de zombis"] = {
456350,
456351,
},
["Delve Seaon Credit (DNT)"] = {
456353,
},
["[DNT] Achievement Credit: Wave 10"] = {
456354,
},
["[DNT] Q06b Kill Credit"] = {
456355,
},
["Potenciar esbirros"] = {
456362,
},
["Cancel Scene (DNT)"] = {
456365,
467581,
},
["Crear grumo de cera"] = {
456367,
},
["Normalizando"] = {
456390,
},
["[DNT] Cave Aura"] = {
456391,
},
["Normalizar"] = {
456392,
},
["Pescador cauteloso"] = {
456407,
},
["Lanzar pez demonio"] = {
456408,
},
["[DNT] Ping Chive: Dig Spot B"] = {
456415,
},
["[DNT] Ping Chive: Dig Spot C"] = {
456416,
},
["[DNT] Ping Chive: Dig Spot D"] = {
456417,
},
["[DNT] Ping Chive: Dig Spot E"] = {
456418,
},
["[DNT] Ping Chive: Dig Spot F"] = {
456419,
},
["Barrido destrozador"] = {
456420,
458277,
458295,
464442,
},
["Dilema arcaico"] = {
456421,
456422,
456423,
},
["[DNT] Titan Aura"] = {
456424,
},
["Vial vil de bilis kaheti"] = {
456431,
456442,
},
["[DNT] Old shell!"] = {
456432,
},
["[DNT] Clay pot!"] = {
456433,
},
["[DNT] Bit of wood!"] = {
456434,
},
["[DNT] Land mine!"] = {
456435,
},
["[DNT] Ping Fuel Bunny 01 for Credit"] = {
456436,
},
["[DNT] Rope?"] = {
456437,
},
["[DNT] Ping Fuel Bunny 02 for Credit"] = {
456439,
},
["[DNT] Ping Fuel Bunny 03 for Credit"] = {
456440,
},
["Bilis de vial vil"] = {
456444,
},
["RedBerry Credit [DNT]"] = {
456446,
},
["[DNT] History attachment: shells"] = {
456448,
},
["Cúpula Arcana"] = {
456450,
1293036,
1293038,
1293039,
1304372,
},
["[DNT] History attachment: clay pot"] = {
456454,
},
["[DNT] History attachment: wood"] = {
456455,
},
["[DNT] History attachment: land mine"] = {
456456,
},
["[DNT] History attachment: rope"] = {
456457,
},
["Advertencia de abandono de la zona"] = {
456460,
},
["[DNT]Abductor Web Beam"] = {
456462,
},
["Toque cítrico"] = {
456464,
},
["Nicky Wave Start Ping [DNT]"] = {
456465,
},
["Agotamiento de vagoneta"] = {
456466,
},
["Channel (DNT)"] = {
456467,
456500,
456527,
456528,
462900,
},
["Golpeacero - Aura de aparición"] = {
456469,
},
["[DNT] Clive tosses landmine"] = {
456475,
},
["Esencia de Pirofrío"] = {
456476,
456534,
},
["[DNT] Cosmetic - Fire Wings"] = {
456490,
},
["Elemental (DNT)"] = {
456495,
},
["Ídolo de fuerza bruta"] = {
456497,
456498,
456517,
456520,
457967,
458460,
458461,
458462,
458463,
458464,
458465,
458466,
458467,
458468,
458469,
458470,
458471,
458472,
458473,
458474,
459528,
},
["Huevo marcado con ácido"] = {
456501,
},
["Huevo distorsionado"] = {
456502,
},
["Huevo chasqueador"] = {
456503,
},
["Huevo inmundo"] = {
456504,
},
["[DNT] delayed kill credit: history found"] = {
456507,
},
["[DNT] Cosmetic - Body All Blue"] = {
456508,
},
["[DNT] Ping Chive: Dig Spot MONSTER"] = {
456510,
},
["KC: Invocar apoyo de gemelo malvado"] = {
456512,
},
["Prisión frágil"] = {
456518,
},
["Bibelots de combate"] = {
456542,
},
["Bibelots de utilidad"] = {
456543,
},
["Delicia de píleo"] = {
456572,
},
["Tartaleta de bolsillo sabrosa"] = {
456573,
},
["Carnada perceptiva"] = {
456586,
1303624,
},
["Carnada real"] = {
456587,
},
["Tesoro de pezcascarón"] = {
456592,
},
["¡Ralentizadlo!"] = {
456593,
},
["Susurros de las profundidades"] = {
456595,
458863,
},
["Bendición branquidorada"] = {
456596,
},
["Recolectando gema mate"] = {
456597,
},
["[DNT] Enemy Wave Alive Aura"] = {
456599,
},
["[DNT] Enemy Wave Alive Area Trigger"] = {
456600,
},
["[DNT] Question"] = {
456602,
},
["Grant Kill Credit: Gem treated [DNT]"] = {
456603,
},
["[DNT] Gem treatment override aura"] = {
456604,
},
["Tratamiento térmico"] = {
456605,
},
["Circuito vinculado"] = {
456606,
456607,
},
["[DNT] gem summon"] = {
456608,
},
["Calentar gema"] = {
456610,
},
["Hacer cola para la reina Ansurek"] = {
456613,
},
["[DNT] Gem Jump"] = {
456616,
},
["Winner Announcement [DNT]"] = {
456618,
},
["[DNT] Fouled Coolant Spawn"] = {
456621,
},
["[DNT] Memory Leak Spawn"] = {
456622,
},
["Colocar matriz"] = {
456624,
456631,
456633,
},
["Montar el Moledor"] = {
456625,
460112,
},
["Muchas balas"] = {
456627,
456630,
456634,
456689,
},
["[DNT] Ping Gem: Aura expired"] = {
456628,
},
["Telaraña real"] = {
456636,
456638,
456646,
456647,
},
["[DNT] Cosmetic - Submerge Emerge (Cave Borer)"] = {
456644,
},
["[DNT] Lava Summon"] = {
456645,
},
["Miniatura"] = {
456651,
459049,
459053,
459058,
472184,
},
["Oleada tormentosa voltaica"] = {
456652,
},
["Bolsa de cosas útiles"] = {
456660,
},
["[DNT] Root Mount"] = {
456661,
},
["Canalizar burbujas"] = {
456667,
},
["[DNT] Rallying Cry"] = {
456669,
},
["[DNT] Serrated Axe"] = {
456670,
},
["[DNT] Test Magisters' Terrace"] = {
456674,
},
["[DNT] Flag Intro Quests"] = {
456687,
},
["Bendición manchada de sangre"] = {
456688,
459133,
459139,
459145,
},
["[DNT] Gem pickup summon"] = {
456693,
},
["Pisotón de obsidiana"] = {
456696,
456697,
456701,
},
["Comandante profano"] = {
456698,
},
["[DNT] Codex Appearance"] = {
456705,
},
["Herida de las Sombras"] = {
456719,
},
["Trampa de frío"] = {
456722,
},
["[DNT] Fire the Missiles"] = {
456724,
463317,
},
["¡Poder de la amistad!"] = {
456726,
456923,
456924,
456925,
456926,
456928,
},
["¡Tropezón!"] = {
456727,
},
["¡Canes de guerra!"] = {
456731,
456732,
},
["[DNT] \"Here's the Plan\" - Faerin's Shield Worn by Invisible Stalker"] = {
456733,
},
["Regeneración de hidroconcha"] = {
456735,
},
["[DNT] Taxi Nodes Unlock"] = {
456738,
},
["Visión etérea"] = {
456739,
467633,
467634,
467636,
},
["[DNT] Achievement Credit: Wave 20"] = {
456741,
},
["[DNT] Achievement Credit: Wave 30"] = {
456742,
},
["[DNT] Achievement Credit: Wave 40"] = {
456743,
},
["[DNT] Achievement Credit: Wave 50"] = {
456744,
},
["Looted [DNT]"] = {
456749,
},
["Regresando a la Llama"] = {
456750,
},
["¡Superfogonazo!"] = {
456753,
},
["¡Rugido de batalla!"] = {
456755,
},
["Success [DNT]"] = {
456756,
1231337,
1231652,
1231678,
},
["Agarrar vísceras"] = {
456757,
},
["Cólera agudizada"] = {
456759,
},
["[DNT] Zone Selected"] = {
456761,
},
["¡Ira totémica!"] = {
456763,
},
["Viento Crepuscular"] = {
456765,
456769,
456773,
},
["[DNT] Zone 1 Selected"] = {
456768,
},
["Transportando el escudo de Faerin"] = {
456771,
},
["[DNT] Zone 2 Selected"] = {
456774,
},
["[DNT] Zone 3 Selected"] = {
456775,
},
["[DNT] Zone 5 Selected"] = {
456776,
},
["Versión de historia local de Gambito de la Luz"] = {
456785,
},
["[DNT] Flag Intro + TP to Dornogal"] = {
456787,
},
["¡Salpicadura!"] = {
456788,
456789,
456792,
456793,
472688,
1215906,
1215908,
1298522,
1298523,
1304370,
},
["Grímpola de Leyenda Forjada"] = {
456798,
},
["Parrillero de Suzie"] = {
456800,
},
["[DNT] Cosmetic Channel - Chromie Channels at Codex"] = {
456802,
},
["Colisión calamitosa"] = {
456803,
},
["Recolector de luz trémula"] = {
456805,
},
["Mochila cohete propulsora"] = {
456807,
456809,
},
["¡Poder totémico!"] = {
456808,
456821,
},
["Energía inicial de E.D.N.A."] = {
456814,
},
["Tromba de puñotemblor"] = {
456817,
456818,
},
["[DNT] Conversation: Codex Unstable"] = {
456819,
},
["Waxbeard RP Intro [DNT]"] = {
456822,
},
["Alas de Orweyna"] = {
456824,
456922,
460596,
460598,
461167,
},
["[DNT] Conversation: Codex Break Knockback"] = {
456825,
},
["Paint the Town [DNT]"] = {
456826,
},
["[DNT] Conversation: Cancel Chromie Cast at Codex"] = {
456827,
},
["[DNT] Conversation: Cancel Codex Unstable Cosmetic"] = {
456828,
},
["[DNT] TP to Dornogal Delver's Headquarters"] = {
456832,
},
["¡Burbuja de sanación!"] = {
456833,
},
["Pintar la ciudad"] = {
456834,
},
["Sudario del más allá"] = {
456843,
},
["[DNT] Glimmer Moth Despawn"] = {
456846,
},
["Patear tierra"] = {
456847,
},
["Masacre por macromisil"] = {
456856,
456903,
456934,
456935,
456944,
457106,
457138,
457141,
},
["[DNT] Hannan's Scythe"] = {
456860,
},
["Descarga de cerumen"] = {
456862,
},
["Bombas de Escarcha"] = {
456863,
456870,
456871,
},
["Telaraña derribadora"] = {
456867,
},
["Dolor de Azeroth"] = {
456872,
456887,
456890,
460807,
},
["Hidden Fear Aura [DNT]"] = {
456876,
},
["2 Martillo de oportunidad"] = {
456878,
},
["¡Enmrgl!"] = {
456883,
1257926,
},
["Alaseda real"] = {
456885,
},
["[DNT]Ping Swarms"] = {
456886,
},
["Transferencia dimensional"] = {
456894,
},
["Salva atrófica"] = {
456895,
},
["Forjar maza"] = {
456900,
456901,
},
["Forjar espadas"] = {
456902,
456904,
},
["Barrido cerebral"] = {
456905,
1218051,
},
["Necklace Visual [DNT]"] = {
456906,
},
["[DNT] Q07b Kill Credits"] = {
456908,
},
["Túnel kóbold destruido"] = {
456909,
457047,
},
["Kalec Anim [DNT]"] = {
456911,
},
["[DNT] Clean Up Q82143"] = {
456914,
},
["[DNT] Q80566 On Accept"] = {
456915,
},
["[DNT] Sparkles and Glow (SRO)"] = {
456916,
1226087,
},
["[DNT] Scout Mission Time"] = {
456919,
},
["[DNT] Zone 2 Bread Crumb Completed Organically"] = {
456929,
},
["[DNT] Zone 3 Bread Crumb Completed Organically"] = {
456930,
},
["[DNT] Scouting Map Zone 2 Abandon"] = {
456931,
},
["[DNT] Scouting Map Zone 3 Abandon"] = {
456932,
},
["Ira líquida"] = {
456933,
1304364,
},
["Mirada sombría"] = {
456938,
},
["Atrofia virulenta"] = {
456939,
},
["Crueldad maligna"] = {
456943,
1245633,
1245664,
},
["Maestría de Fuego demoníaco"] = {
456946,
},
["[DNT] Scouting Map Zone 1 Abandon"] = {
456953,
},
["Regalo del Rey del Sol"] = {
456954,
},
["[DNT] Zone 1 Bread Crumb Completed Organically"] = {
456955,
},
["Quedas bien alimentado"] = {
456961,
1219179,
},
["Teleport to Pocket Dimension (DNT)"] = {
456964,
},
["Screen Effect (DNT)"] = {
456974,
},
["[DNT] Nerubian Sage - Cosmetic - Read"] = {
457000,
},
["[DNT] Moth Killcredit"] = {
457011,
},
["[DNT] Complete Easy Tracking Quest"] = {
457014,
},
["[DNT] Complete Medium Tracking Quest"] = {
457015,
},
["[DNT] Complete Hard Tracking Quest"] = {
457016,
},
["Elección de evento de isla"] = {
457024,
459846,
},
["Caer en el anzuelo"] = {
457034,
},
["Cancel Ribbon votes aura [DNT]"] = {
457045,
},
["[DNT] Scenario - Send Event - Progress Increment 5"] = {
457050,
},
["[DNT] Scenario - Send Event - Progress Increment 10"] = {
457051,
},
["Marca de mortacechador"] = {
457052,
457129,
457157,
1273061,
},
["Cacería incesante"] = {
457054,
457193,
},
["Concentración singular"] = {
457055,
457236,
1269406,
},
["Noche cerrada"] = {
457058,
457280,
469637,
},
["Flame Rift [NYI]"] = {
457059,
},
["Lessons of Space-Time [NYI]"] = {
457060,
},
["Waxbeard Carts/Adds VO [DNT]"] = {
457061,
},
["Embozo de la noche"] = {
457063,
},
["Fallas inestables"] = {
457064,
},
["¿Has ganado?"] = {
457065,
},
["Impulso de desesperación"] = {
457067,
457115,
},
["Seguir el rastro de sangre"] = {
457068,
},
["Towel in Hand [DNT]"] = {
457069,
},
["Arma al hombro"] = {
457084,
1304363,
},
["<DNT> Arrow to Destination"] = {
457086,
457092,
457098,
460811,
460836,
463664,
464081,
464101,
470378,
470386,
470716,
470886,
470917,
470982,
471134,
471252,
471324,
471371,
471493,
471601,
472031,
473590,
473600,
473603,
473604,
473605,
473606,
473607,
473608,
473609,
473610,
473611,
474263,
474426,
474454,
474509,
1222339,
1222856,
},
["[DNT] Nerubian Sage - Cosmetic - Scrolls"] = {
457087,
},
["Waxbeard Shut Up Aura [DNT]"] = {
457089,
},
["Magma incipiente"] = {
457090,
457260,
},
["<DNT> Cancel Arrow to Destination"] = {
457095,
457099,
457100,
463665,
464084,
464102,
470380,
470389,
470717,
470891,
470919,
470983,
471135,
471253,
471325,
471372,
471494,
471602,
472032,
473591,
473601,
473612,
473613,
473614,
473615,
473616,
473617,
473618,
473619,
473620,
1222342,
1225206,
1233033,
1233034,
1233035,
1233036,
1233043,
1233045,
1233046,
1233047,
1233048,
1233052,
1233053,
1233054,
1233056,
1233057,
1233058,
1233059,
1233060,
1233061,
1233062,
1233064,
1233065,
},
["[DNT] Push Guard Signpost Bark"] = {
457109,
},
["Death Anim Waxbeard [DNT]"] = {
457113,
},
["Llamas indiscriminadas"] = {
457114,
},
["Objetivo en movimiento"] = {
457116,
474293,
474296,
},
["<DNT> Aura"] = {
457121,
},
["[DNT] Shurrai Jump"] = {
457139,
},
["Cañón de Aguasnegras"] = {
457140,
1213602,
},
["[DNT] Nerubian Sage - Cosmetic - Spools"] = {
457142,
},
["Furia del Aspecto"] = {
457145,
},
["[DNT] Wagon Beckon Ping"] = {
457147,
},
["Explosión de Aguasnegras"] = {
457148,
},
["Bandera de victoria forjada"] = {
457156,
},
["[DNT] Book Beetle - Cosmetic - Books"] = {
457182,
},
["[DNT] Summon Skitterlings Master"] = {
457184,
},
["[DNT] Summon Nerubians Master"] = {
457185,
},
["[DNT]Thread Beetle - Cosmetic - Spools"] = {
457188,
},
["Vigor helado"] = {
457189,
},
["[DNT] Collect Fragment"] = {
457190,
457197,
464145,
464148,
464169,
464170,
464171,
464172,
464173,
464174,
464175,
},
["[DNT] Clean Up Q80565"] = {
457194,
},
["[DNT] Q80565 On Accept"] = {
457195,
},
["[DNT] Scroll Beetle - Cosmetic - Spools"] = {
457196,
},
["Flujo de la batalla"] = {
457257,
457271,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Cancel Unseeming Enemy Aura"] = {
457262,
},
["Ira de Azeroth"] = {
457265,
457275,
457277,
457279,
},
["[DNT] Fragment Visual"] = {
457270,
1213184,
},
["Anub'zekt Insect RP 2 [DNT]"] = {
457274,
},
["¡Ahí va un empujoncito!"] = {
457276,
464168,
467063,
},
["[DNT] Fragment Event Dome Visuals"] = {
457278,
},
["Diente de tiburón serrado"] = {
457304,
},
["[DNT] send boss spawn event on fail"] = {
457318,
},
["[DNT] Shurrai Land"] = {
457320,
},
["Vórtice de ira"] = {
457328,
457337,
},
["[DNT] Shurrai Spawn Cleanup"] = {
457330,
},
["[DNT] Test The Nexus"] = {
457340,
},
["Hijos de la llama"] = {
457341,
457348,
},
["[DNT] Summon Hot Rod 1"] = {
457346,
},
["Marcado para la cosecha"] = {
457354,
457357,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn05"] = {
457356,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn04"] = {
457360,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn03"] = {
457392,
},
["Indumentaria: Pliegues de cobre de aventurero terráneo"] = {
457395,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn02"] = {
457396,
},
["Regurgitar miel"] = {
457398,
457462,
},
["Bocaditos cítricos suculentos"] = {
457401,
},
["Filete confitado con jengibre suculento"] = {
457402,
},
["Viejo lobo de mar suculento"] = {
457403,
},
["Hamburguesa de Aleta Profunda suculenta"] = {
457404,
},
["Sopa agripicante suculenta"] = {
457405,
},
["Pescado con patatas fritas suculento"] = {
457406,
},
["Marisco a la sal suculento"] = {
457407,
},
["Solomillos marinados suculentos"] = {
457408,
},
["Asado a la miel crepitante suculento"] = {
457409,
},
["Pimientos de cueva rellenos suculentos"] = {
457410,
},
["Delicia del pescador suculenta"] = {
457411,
},
["Plato contundente suculento"] = {
457412,
},
["Carne con patatas suculenta"] = {
457413,
},
["Albóndigas agridulces suculentas"] = {
457414,
},
["Cecina tierna del ocaso suculenta"] = {
457415,
},
["Pescadito con patatitas suculento"] = {
457416,
},
["Risotto de micoflor suculento"] = {
457417,
},
["Comida suculenta de nivel 1"] = {
457418,
},
["Comida suculenta de nivel 2"] = {
457419,
},
["Corrupción de Zekvir"] = {
457421,
},
["Grant Kill Credit: Earthen Tool [DNT]"] = {
457422,
},
["Invocar tormenta de arena"] = {
457423,
},
["Susurros inestables"] = {
457426,
},
["Invocando botín"] = {
457429,
463997,
},
["[DNT]Can Ride Hotrod"] = {
457433,
},
["Invocar remolino de arena"] = {
457434,
},
["Indumentaria: Galas radiantes de Adalid del Botín"] = {
457435,
},
["[DNT] Hotrod Disable"] = {
457439,
},
["Mareas tormentosas"] = {
457442,
},
["Devora"] = {
457445,
},
["Eyección viscosa"] = {
457451,
457460,
},
["Armas de conquista: controlador"] = {
457453,
},
["Weapons of Conquest: On Aura Removed Start Quest"] = {
457454,
},
["Agarre de Zekvir"] = {
457457,
},
["[DNT] Ride Recitation Seat Vehicle"] = {
457463,
},
["[DNT] Nerubian Sage - Cosmetic - Read - T3"] = {
457466,
},
["Fuente umbría"] = {
457470,
457498,
457501,
},
["Regreso de la reina Ansurek"] = {
457471,
1214080,
},
["Summon Ping [DNT]"] = {
457474,
457477,
},
["Guarda de clamamareas"] = {
457481,
457493,
457496,
},
["Comida suculenta de nivel 4.2"] = {
457482,
},
["[DNT] Maintain Stool Summon"] = {
457483,
},
["Maestro de manada de las Colinas Pardas"] = {
457485,
},
["[DNT] Recitation Stool Summon"] = {
457486,
},
["Estofado de ropa vieja suculento"] = {
457487,
},
["Alas de pena destrozada"] = {
457489,
},
["[DNT] Create Conversation + Give Item"] = {
457492,
},
["Desenredar hilo"] = {
457497,
457500,
457634,
457635,
},
["Rompecuellos"] = {
457506,
},
["[DNT] Cosmetic Elemental Shrink"] = {
457508,
457556,
},
["Tarro de pepinillos"] = {
457509,
},
["Disparo desgarrador del Vacío"] = {
457510,
457511,
1220779,
1220780,
},
["Estratagema sanguina"] = {
457512,
},
["Infestación de Zekvir"] = {
457516,
457519,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["Hold Teacup [DNT]"] = {
457527,
},
["Palitos de pescado picantes suculentos"] = {
457528,
},
["[DNT] Energize"] = {
457542,
},
["Ayuda de Alleria"] = {
457543,
457545,
},
["[DNT] Artifact Dig Treasure"] = {
457554,
457760,
457762,
457764,
457766,
457770,
457774,
457776,
457778,
457780,
457783,
457785,
},
["Crear globo de agua"] = {
457557,
},
["Conexión de la telaraña oscura"] = {
457564,
},
["Escupir globos de agua"] = {
457565,
},
["Confinamiento congelante"] = {
457567,
},
["Teleport Back (DNT)"] = {
457568,
},
["Revelación arcaica"] = {
457577,
457579,
457580,
},
["[DNT] Cosmetic - Nerubian Skitterling Eating Leech"] = {
457581,
},
["Lexicón de misterios"] = {
457587,
457596,
},
["Iniciar protocolo de defensa"] = {
457588,
},
["Envuelto en luz"] = {
457589,
457590,
457662,
462637,
462643,
463438,
463439,
463440,
463442,
},
["Vísceras empapadas en bilis"] = {
457597,
457598,
457900,
},
["Runa vantus: Ul'grax el Devorador"] = {
457610,
457611,
},
["Invocar reina - Solo sonido"] = {
457631,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Corriente ascendente de nubegrajo"] = {
457636,
457637,
},
["[DNT] In Recitation Seat"] = {
457638,
},
["[DNT] Cancel: In Recitation Seat"] = {
457639,
},
["[DNT] Ping Creator for In Seat Aura"] = {
457640,
},
["[DNT] Recitation Seat Sparkle"] = {
457644,
},
["Crocolisco dorado de Adalid del Botín"] = {
457650,
},
["Cámara de Gambito de la Luz"] = {
457653,
},
["Crocolisco radiante de Patabarril"] = {
457654,
},
["Crocolisco de medianoche de Adalid del Botín"] = {
457656,
},
["Ascua abrasadora"] = {
457657,
457658,
1254645,
1254649,
},
["Crocolisco curtido de Adalid del Botín"] = {
457659,
},
["[DNT] Excavating - Ping"] = {
457670,
470720,
},
["[DNT]Valion Charge To Ground"] = {
457671,
},
["[DNT] Steam and Fire Elemental Battle - Ping Spell"] = {
457672,
},
["[DNT] Excavating Treasure"] = {
457682,
457759,
457761,
457763,
457765,
457769,
457773,
457775,
457777,
457779,
457782,
457784,
},
["Insignia de zelote sureki"] = {
457683,
},
["Juramento de zelote sureki"] = {
457684,
457686,
},
["Valentía de Pantoque"] = {
457685,
457687,
},
["Claudio"] = {
457689,
},
["Efectos de nubegrajo recién nacido"] = {
457691,
},
["(DNT) Kill Credit: Portal Stabilized"] = {
457701,
},
["(DNT) Kill Credit: Portal 02 Stabilized"] = {
457702,
},
["(DNT) Kill Credit: Portal 03 Stabilized"] = {
457703,
},
["Other You [DNT]"] = {
457714,
1253073,
},
["Oleada de vorágine"] = {
457727,
},
["Cenizas chispeantes"] = {
457728,
457729,
},
["Viaje con éxito"] = {
457731,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Vial de traslación casero"] = {
457733,
},
["Fulgor de calor"] = {
457735,
458964,
},
["Shadow Teleport Visual Only [DNT]"] = {
457736,
},
["Saco de enjambre retorcido"] = {
457737,
457740,
},
["Daño vil"] = {
457741,
},
["[DNT] Excavating"] = {
457743,
},
["Bomba de fusión elemental"] = {
457757,
},
["Abandona este lugar"] = {
457758,
},
["EXPLOSIÓN"] = {
457768,
458421,
},
["Showoff (Arcane)>Applaud [DNT]"] = {
457772,
},
["Leyendo en voz alta"] = {
457786,
},
["Esquife robado"] = {
457790,
457798,
},
["Kill Credit: Bombing Run"] = {
457791,
},
["Invocar enjambrebot frenético"] = {
457793,
},
["Invocar enjambrebot táctico"] = {
457794,
},
["Invocar enjambrebot de utilidad"] = {
457795,
},
["Ataque feroz"] = {
457796,
},
["Reabastecido"] = {
457797,
},
["Suministros de batalla desplegables"] = {
457800,
458829,
},
["Quemadura ritual"] = {
457804,
457813,
1297624,
},
["[DNT] Unseeming Shift - Check"] = {
457807,
},
["Aguja canalizadora de viento"] = {
457808,
},
["[DNT] Nerubian - Carry Full Extractor Bulb"] = {
457809,
},
["Skitterling - Carry Full Extractor Bulb [DNT]"] = {
457810,
},
["[DNT] Cosmetic - Nerubian Beetle - Carry 11NB_Nerubian_Special_ExtractorMachine01_Bulb01"] = {
457811,
},
["Sello del pacto envenenado"] = {
457815,
457918,
},
["Cosmetic - Reading"] = {
457822,
},
["Transportando la baliza Mano de Gob"] = {
457837,
},
["Desplegar Mano de Gob"] = {
457838,
},
["Mano de Gob"] = {
457839,
457840,
457841,
},
["Beacon Laser - Cosmetic"] = {
457842,
},
["Incitar trabajadores"] = {
457853,
},
["Empalamiento acechante"] = {
457858,
457867,
457868,
457869,
},
["Caparazón ácido"] = {
457877,
},
["[DNT] Q07 Accept Event"] = {
457879,
},
["Infiltrarse"] = {
457883,
461166,
},
["Monumento kaheti"] = {
457888,
457889,
457890,
457891,
457892,
457893,
457894,
457895,
457896,
457897,
457898,
457899,
},
["[DNT] 11.0 Z3 Hallowfall - Wasp/Bear Fighting Trigger Spell"] = {
457903,
457905,
},
["[DNT] Have Played Light's Gambit"] = {
457904,
},
["Viento en popa"] = {
457913,
},
["Aguja canalizadora de viento desplegable"] = {
457916,
},
["[DNT]Empowered Blood Parasites"] = {
457923,
},
["Potencial venenoso"] = {
457925,
},
["Estación de recuperación desplegable"] = {
457926,
},
["Choque de veneno"] = {
457928,
},
["Barril de recuperación"] = {
457929,
},
["[DNT] Give Access Aura to Threat List"] = {
457930,
},
["[DNT] Access Aura"] = {
457931,
},
["Eco sofocante"] = {
457938,
},
["[DNT] Force Summon Reward to Threat List"] = {
457940,
},
["Terrores de telarañas"] = {
457943,
},
["[DNT] Delay Reward Summon"] = {
457944,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_BookStack01"] = {
457946,
},
["Tornado desgarraextremidades"] = {
457947,
457948,
},
["Mirada atenta de Zekvir"] = {
457951,
457955,
457962,
},
["Jaina Portal [DNT]"] = {
457953,
},
["Credit (DNT)"] = {
457956,
467577,
468056,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_ScrollStack01"] = {
457957,
},
["[DNT] World State Script - Skardyn Swarm - Breaker Complete Tally"] = {
457963,
},
["[DNT]Egg Glow"] = {
457964,
},
["[DNT] Summon Grimla"] = {
457970,
},
["Furia de Zekvir"] = {
457971,
457973,
},
["[DNT] Decrease Unseeming Enemy Aura"] = {
457976,
},
["Invocar cañón pesado"] = {
457980,
458851,
},
["Bobina de hilo eterno menor"] = {
457983,
},
["Bobina de hilo eterno inferior"] = {
457984,
},
["Bobina de hilo eterno superior"] = {
457986,
},
["Alucinación en masa"] = {
457987,
},
["Fragmento supurante"] = {
457988,
458013,
},
["Agitación glotona"] = {
457990,
457993,
458001,
458002,
458066,
1236576,
1236579,
1236580,
1236581,
1236582,
},
["[DNT] On Aura Removed Start Quest"] = {
457999,
},
["Garra mental"] = {
458003,
458004,
},
["[DNT] Cosmetic Spawn"] = {
458009,
458026,
},
["Haz aniquilador"] = {
458012,
},
["[DNT] Seeping Fragment"] = {
458014,
458159,
},
["Call adventurers [DNT]"] = {
458020,
},
["Call Liadrin [DNT]"] = {
458022,
},
["Guard Technique [DNT]"] = {
458023,
},
["Blade Technique [DNT]"] = {
458025,
},
["Toque maléfico"] = {
458029,
458131,
},
["Call Dezco [DNT]"] = {
458030,
},
["Call Kyron [DNT]"] = {
458032,
},
["Circle Visual"] = {
458033,
458042,
},
["Poseer mejorado"] = {
458034,
},
["Augurio maligno"] = {
458041,
458043,
},
["[DNT] Spook Beetles - Ping Spell"] = {
458047,
},
["Elixir de semilujo de Tragonublo"] = {
458049,
458052,
458484,
458485,
458486,
464297,
464299,
464300,
},
["Teleport to Azj-Kahet (DNT)"] = {
458051,
},
["Trituradora acuática"] = {
458057,
458058,
458059,
458060,
458061,
},
["[DNT] 11.0 Z1 - Opalcreg - Opalcreg Worker Saved (DRM)"] = {
458062,
},
["[DNT] 11.0 Z1 - Opalcreg - Q05 - Opalcreg Worker (DRM)"] = {
458065,
},
["Tempestad de furia marina"] = {
458069,
460072,
470516,
},
["Ráfaga de corteza"] = {
458077,
458084,
458085,
458108,
},
["Carga de jinete de la tormenta"] = {
458079,
458082,
458083,
458088,
458089,
458130,
458254,
},
["Embate elástico"] = {
458080,
458086,
},
["[DNT] Bile-Soaked Viscera"] = {
458081,
},
["Esgrima de acechador"] = {
458097,
},
["[DNT]Critter Despawn Aura"] = {
458100,
},
["Vidas restantes"] = {
458103,
},
["[DNT] NPC Ride Hotrod"] = {
458105,
},
["Tajo glacial"] = {
458106,
},
["Remote Warband Bank Summon CD Reduction 1 (DNT)"] = {
458109,
},
["Remote Warband Bank Summon CD Reduction 2 (DNT)"] = {
458110,
},
["[DNT] Wait a Minute Ping"] = {
458111,
},
["Rugido inquietante"] = {
458113,
1281545,
1290801,
},
["[DNT] Wait a Minute Distract"] = {
458114,
},
["Aporreo enredador"] = {
458115,
1281547,
},
["Dar puntapié a objeto"] = {
458118,
458121,
},
["Juego de pies de cazador"] = {
458122,
458124,
458126,
},
["[DNT] Summon Convoy Treasure"] = {
458127,
},
["Feromonas del cuadrado de seda"] = {
458132,
},
["[DNT] Test Sky"] = {
458134,
1284542,
},
["Ping Catnapper [DNT]"] = {
458135,
},
["[DNT] Pheromone SFX Aura"] = {
458137,
},
["Ferohuida"] = {
458140,
458142,
458144,
},
["[DNT] Ping Waiting Miner Queue"] = {
458143,
},
["Influencia del visir"] = {
458146,
},
["Cataplasma polimórfica"] = {
458155,
458162,
},
["Fachada de la Tejedora"] = {
458164,
},
["Gran Muralla"] = {
458167,
},
["Exfoliante de Venenos Dhan"] = {
458171,
},
["Call CFP [DNT]"] = {
458172,
},
["Perspicacia del general"] = {
458174,
},
["Pericia del general"] = {
458175,
},
["[DNT] Convoy Treasure - Dummy to PC"] = {
458177,
},
["Feromonas de la reina"] = {
458178,
459199,
},
["Mapa de rumores: espionaje"] = {
458179,
},
["Correa de telaraña para mascotas"] = {
458182,
},
["Mapa del tesoro: alijo de tejerratas"] = {
458186,
},
["Mapa de rumores: recompensa"] = {
458187,
},
["Mapa del tesoro: monumento olvidado"] = {
458188,
},
["Mapa de rumores: perturbación"] = {
458189,
},
["Mapa del tesoro: excavación kaheti"] = {
458190,
},
["Guardacoraza"] = {
458192,
458215,
458216,
},
["Ultraje maremoto"] = {
458193,
458206,
},
["Coraza de Vacío de Tala"] = {
458198,
458199,
},
["[DNT] Ouchpatcher Hock Hat Visual"] = {
458203,
},
["[DNT] Drendar Cosmetic Aura"] = {
458208,
},
["Láseres sobrecargados"] = {
458209,
458217,
458220,
458695,
},
["Bed [DNT]"] = {
458210,
},
["Protector's Bolt [DNT]"] = {
458227,
},
["Nido de alaseda real"] = {
458229,
458230,
},
["Ímpetu de Zekvir"] = {
458238,
458243,
},
["Protección cósmica"] = {
458247,
458262,
},
["Call Fareeya [DNT]"] = {
458251,
},
["Frost Channeling (DNT)"] = {
458255,
},
["Pulverización rabiosa"] = {
458256,
458260,
},
["Desgarrado de la realidad"] = {
458265,
458362,
460675,
},
["Proyectil irresistible"] = {
458266,
458267,
},
["Simulacro cósmico"] = {
458272,
458340,
460452,
460453,
},
["Chispas sin calibrar"] = {
458288,
},
["Marejada mortal"] = {
458289,
},
["Explosión de falla oscura"] = {
458293,
458304,
},
["<DNT> Stage 1"] = {
458294,
458330,
458334,
},
["Call Stelin [DNT]"] = {
458296,
},
["<DNT> Stage 2"] = {
458297,
458331,
458336,
},
["<DNT> Stage 3"] = {
458298,
458332,
458337,
},
["<DNT> Stage 4"] = {
458299,
458333,
458338,
},
["Ping Ball [DNT]"] = {
458300,
},
["Conducto de penumbra"] = {
458301,
458303,
458356,
468584,
},
["Capitana Garrick"] = {
458306,
},
["[DNT] Venomous Crunch"] = {
458307,
},
["Pesca de almejas"] = {
458308,
},
["Señora de la guerra Breka Hacha Macabra"] = {
458309,
},
["Crenna Hija de la Tierra"] = {
458313,
},
["Henry Garrick"] = {
458314,
},
["Aleatorio"] = {
458315,
458317,
458341,
458379,
458380,
},
["Ball Roll [DNT]"] = {
458316,
},
["Impacto titánico"] = {
458319,
458320,
458327,
458329,
},
["Seguidor"] = {
458324,
},
["Danza evasiva"] = {
458325,
},
["<DNT> Dummy"] = {
458326,
459324,
},
["[DNT] Summon Renzik"] = {
458328,
},
["Mecatraje de diamante"] = {
458335,
},
["[DNT] Summon Gazlowe"] = {
458339,
},
["Meredy Cazabuena"] = {
458342,
},
["Shuja Hacha Macabra"] = {
458346,
},
["Austin Huxworth"] = {
458348,
},
["Kybel"] = {
458349,
},
["Attack NPC [DNT]"] = {
458360,
},
["Invocar bólido, restablecer 1"] = {
458363,
},
["[DNT] \"Here's the Plan\" - Backup \"Listen to Faerin\" Conversation"] = {
458367,
},
["Espinado"] = {
458372,
458376,
458483,
459154,
},
["Defensa montada"] = {
458374,
},
["Eco de chispa de magi"] = {
458375,
},
["[DNT] Female Earthen/Dwarf Taking Notes"] = {
458385,
463562,
},
["Hasta tú tienes un límite"] = {
458386,
},
["Gases espantosos"] = {
458406,
458408,
},
["Cornear"] = {
458409,
},
["Despawn Clones, Cancel Conversations, Update Phases, Leave Vehicles"] = {
458420,
},
["¡Cortar!"] = {
458424,
},
["Looted Treasure (DNT)"] = {
458427,
472947,
472971,
472972,
1231246,
1232211,
1235217,
},
["Infusión de loto"] = {
458431,
},
["Cuerno oscuro"] = {
458434,
},
["Intelecto inspirado"] = {
458437,
},
["Control de tráfico aéreo de Nerub'ar"] = {
458440,
},
["[DNT] Awakening The Machine - Wave Reward"] = {
458453,
},
["Hobgoblin Crate Hold [DNT]"] = {
458457,
},
["Tintura detestable"] = {
458475,
},
["Tintura trombótica"] = {
458476,
},
["Anular color de la barra de maná (rojo)"] = {
458490,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["[DNT] 11.0 Z1 - Max Level - 05 - Lufsela Totem Backpack (RPS)"] = {
458506,
},
["Volviendo a encuadernar"] = {
458507,
},
["Desgarrón cósmico"] = {
458509,
},
["[DNT] Generic - Creature - Alpha Fade Out (1 sec) - Immune + Uninteractible - Combat/Move Interrupts"] = {
458511,
},
["[DNT] Faction Change Cleanup"] = {
458515,
},
["Piedra catalizadora nerubiana luminosa"] = {
458517,
},
["Montar en correteador"] = {
458518,
458546,
},
["[DNT] World State Script - Skardyn Swarm - Breaker EAST Complete"] = {
458519,
},
["[DNT] Faction Change Timeline Fix"] = {
458520,
},
["[DNT] World State Script - Skardyn Swarm - Breaker CENTER Complete"] = {
458521,
},
["[DNT] World State Script - Skardyn Swarm - Breaker WEST Complete"] = {
458522,
},
["Breaker ANY Complete Credit"] = {
458543,
},
["Peluche de Anub'arash"] = {
458562,
458622,
},
["Dulce favorito de Takazj"] = {
458596,
458779,
},
["Canción de cautiverio"] = {
458602,
458606,
458763,
458766,
},
["Resistir la canción"] = {
458607,
},
["Botón extra de peluche"] = {
458609,
},
["Faltriquera de piedras de valor de explorador de profundidades"] = {
458611,
},
["Faltriquera de componentes de explorador de profundidades"] = {
458612,
},
["Faltriquera de cristales de resonancia de explorador de profundidades"] = {
458613,
},
["Faltriquera de oro de explorador de profundidades"] = {
458614,
},
["Lanzar peluche"] = {
458615,
},
["Colmillos de magma"] = {
458616,
458625,
},
["[DNT]Slime Burst"] = {
458618,
},
["Como en casa, en ningún sitio"] = {
458619,
},
["Deja que se cocinen"] = {
458627,
},
["Frying Pan Spawn [DNT]"] = {
458640,
458647,
},
["[DNT] Party Test Spell"] = {
458641,
},
["¡Quema, quema, quema!"] = {
458644,
},
["Codificador sónico"] = {
458645,
458655,
458772,
},
["Girasol - Aura de aparición"] = {
458652,
},
["Auralia - Aura de aparición"] = {
458658,
},
["Bo"] = {
458660,
},
["Arathi capturado"] = {
458663,
},
["Colacera capturado"] = {
458664,
},
["Juramentada capturada"] = {
458665,
},
["Láseres arcanos"] = {
458686,
458693,
458700,
458716,
458787,
458794,
459235,
},
["Call Auralia [DNT]"] = {
458691,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 02 - Success --> Seat 3"] = {
458696,
},
["Runa vantus: El horror vinculado a la sangre"] = {
458701,
458709,
},
["Runa vantus: Sikran, capitán de los sureki"] = {
458702,
458710,
},
["Runa vantus: Rasha'nan"] = {
458703,
458711,
},
["Runa vantus: Tuercelinajes Ovi'nax"] = {
458704,
458712,
},
["Runa vantus: Princesa del Nexo Ky'veza"] = {
458705,
458713,
},
["Runa vantus: La Corte de la Seda"] = {
458706,
458714,
},
["Runa vantus: Reina Ansurek"] = {
458707,
458715,
},
["Call Sunflower [DNT]"] = {
458708,
},
["Call Skitter [DNT]"] = {
458723,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 01 - Periodic Dummy --> Seat 3"] = {
458727,
},
["Nivel ?"] = {
458732,
1260976,
},
["Caparazón tocado por el Vacío"] = {
458735,
},
["Call Rannan  [DNT]"] = {
458736,
},
["Disfraz de Ventura y Cía."] = {
458737,
},
["Vitriolo osificado"] = {
458744,
458745,
},
["[DNT] Elemental Channel"] = {
458751,
},
["Descarga sulfúrica"] = {
458770,
},
["Botón extra de dulces"] = {
458773,
},
["Lanzar dulces"] = {
458774,
},
["Aura de detección de amor"] = {
458789,
},
["Llamar crías de despedazador"] = {
458792,
},
["Llamar crías de devastador"] = {
458795,
},
["Cancelar Vínculo de amistad"] = {
458797,
},
["Tierra sobrecargada"] = {
458799,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 01 - Periodic Dummy --> Seat 4"] = {
458801,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 02 - Success --> Seat 4"] = {
458802,
},
["[DNT] 11.0 Z1 - Earthen Shoveling (RPS)"] = {
458803,
},
["Reprimenda abrasadora"] = {
458804,
},
["Destilar elixir de lujo de Tragonublo"] = {
458811,
},
["Elixir de Tragonublo eterno"] = {
458812,
},
["Interviewee Name Change [DNT]"] = {
458815,
},
["[DNT] Trigger Laugh"] = {
458817,
458892,
458893,
458895,
},
["Título: Testigo del Kirin Tor"] = {
458818,
},
["Reverse Ping Test [DNT]"] = {
458823,
458824,
},
["Visual: Unsheathe + Ready 2h"] = {
458825,
},
["Desenfreno etéreo"] = {
458826,
459002,
},
["Reverse Ping [DNT]"] = {
458827,
458828,
458847,
463595,
463596,
472665,
472666,
1229281,
1229282,
1249159,
1249160,
1255436,
1255437,
},
["¡Enloquecido por el hidromiel!"] = {
458830,
},
["Giro sombrío"] = {
458834,
458836,
},
["Ráfaga de supresión"] = {
458838,
458844,
458845,
},
["[DNT] 11.0 Z5 - Arathi's End - Cosmetic Void Channeling"] = {
458839,
},
["Administering Test"] = {
458852,
},
["Drenaje de las Sombras"] = {
458853,
1264328,
},
["Throw Weapon [DNT]"] = {
458858,
},
["Marca de competición"] = {
458859,
},
["IGNORE AI BRAIN"] = {
458861,
},
["Mochila cohete empaquetada"] = {
458865,
},
["Llamada acechante"] = {
458866,
458867,
458868,
458869,
458870,
458871,
},
["Libertad energizada"] = {
458887,
},
["[DNT] Spawn Ravageling Visual"] = {
458889,
},
["Frenesí devastador"] = {
458891,
},
["[DNT] Trigger Alliance Laughter"] = {
458894,
},
["[DNT] Trigger Horde Laughter"] = {
458896,
},
["[DNT] Ping Gem: Aura interrupted"] = {
458899,
},
["<Candles> [DNT]"] = {
458900,
},
["[DNT] gem treatment fail"] = {
458901,
},
["[DNT] Gem Jump to slime"] = {
458903,
},
["Egg Swell (DNT)"] = {
458906,
},
["[DNT] slime gem attachment"] = {
458908,
},
["Abandon Blocker Aura [DNT]"] = {
458914,
},
["Herramienta de colmilloférreo mejorada"] = {
458929,
458930,
458931,
},
["Arma de colmilloférreo afilada"] = {
458932,
458933,
458934,
},
["Arma de colmilloférreo equilibrada"] = {
458935,
458936,
458937,
},
["[DNT] Stormrook Overloaded Override - Narrow Cone"] = {
458957,
},
["Disolución de ilusiones"] = {
458977,
},
["Indumentaria: Gólem de la cosecha andrajoso"] = {
458981,
},
["[DNT] Test Gundrak"] = {
458995,
},
["[DNT] Slime drops gem visual"] = {
458997,
},
["Carga de la libertad"] = {
459001,
},
["Telaraña - Expandir y encoger"] = {
459014,
},
["Mochila cohete desempaquetada"] = {
459017,
459045,
463760,
},
["Animar a la Alianza"] = {
459018,
459019,
459020,
},
["Indumentaria: Gólem de la cosecha arreglado"] = {
459021,
},
["Bancal de Majestuosidad"] = {
459023,
},
["Websplode (DNT)"] = {
459040,
},
["Matar babosas"] = {
459042,
},
["Invocar vagoneta de mena"] = {
459057,
459062,
},
["Dejar caja"] = {
459063,
},
["Afectado por una distorsión temporal"] = {
459064,
459069,
459073,
},
["Backup Credit [DNT]"] = {
459077,
1255895,
},
["Rugido de la Horda"] = {
459078,
459079,
459080,
},
["Indumentaria: Gólem de la cosecha mugriento"] = {
459081,
},
["Indumentaria: Gólem de la cosecha maltrecho"] = {
459082,
},
["Clear All Shapeshifts, Transforms and Mirror Images - Self [DNT]"] = {
459084,
},
["[DNT] Wagon Bot Aura"] = {
459167,
},
["[DNT] Parachute Failsafe"] = {
459169,
},
["Masacre Val'kyr"] = {
459171,
459490,
459493,
},
["Añadir afijo de piedra angular: Enfocada"] = {
459174,
},
["Añadir afijo de piedra angular: Espinada"] = {
459175,
},
["Añadir afijo de piedra angular: Temeraria"] = {
459176,
},
["Añadir afijo de piedra angular: Armonizada"] = {
459177,
},
["[DNT] Earthen Laborer Carry Cosmetic"] = {
459180,
},
["[DNT] Wagon Hauler Summon"] = {
459181,
},
["[DNT] Wagon Maintain Hauler Summon"] = {
459182,
},
["Tejegemas nerubiano"] = {
459187,
},
["Mano de Reshkigaal"] = {
459193,
},
["[DNT] Summon Hot Rod 2"] = {
459201,
},
["[DNT]Summon Hot Rod 2"] = {
459202,
},
["[DNT] Summon Grimla 2"] = {
459203,
},
["[DNT] Summon Renzik 2"] = {
459204,
},
["[DNT] Summon Gazlowe 2"] = {
459205,
},
["Blindaje de cera reforzado"] = {
459206,
},
["Hologema parcialmente cargada"] = {
459211,
},
["[DNT] Wagon Test Aura"] = {
459212,
},
["[DNT] Ride Bot Hauler Wagon"] = {
459213,
},
["[DNT] Attack Players"] = {
459219,
459225,
},
["Pergamino de inercia"] = {
459222,
459227,
},
["Generando inercia"] = {
459224,
},
["[DNT] Dome Visuals"] = {
459226,
},
["Máxima inercia"] = {
459228,
},
["Impacto a gran velocidad"] = {
459231,
},
["[DNT] RP Chat Bubble on Alleria"] = {
459237,
460447,
},
["[DNT] Rappelling Cosmetic"] = {
459243,
},
["Guardia del convoy asesinado"] = {
459249,
},
["[DNT] Radlock End Battle Knockback 1. Target Discovery"] = {
459252,
},
["Repulsión 2 de batalla final de jefe."] = {
459253,
464208,
},
["Señal de cargador"] = {
459254,
459263,
},
["[DNT] Pause Aura"] = {
459257,
},
["Aturdir por derribo"] = {
459258,
464209,
464765,
1213820,
1226807,
1264166,
1276838,
1277454,
},
["[DNT] Ping Spawngroup 02"] = {
459259,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Alchemy_Glass01_Full01"] = {
459260,
},
["Correteador asesinado"] = {
459262,
},
["Kobold Carry Goods [DNT]"] = {
459265,
},
["Say Ping [DNT]"] = {
459268,
459270,
},
["Fragmentos cósmicos"] = {
459273,
},
["Coalescencia potenciadora"] = {
459281,
},
["Entrar en las Cavernas Resonantes"] = {
459287,
},
["[DNT] Ritual Preparation Visuals"] = {
459294,
},
["[DNT] Test Halls of Lightning"] = {
459297,
},
["[DNT] Ritual Summoning VFX"] = {
459298,
},
["Luminosidad embotellada"] = {
459299,
},
["[DNT] Lich Spawn Visuals"] = {
459301,
},
["[DNT] Teleport Out of Scenario Anytime"] = {
459304,
},
["KC: Candle Crown [DNT]"] = {
459306,
},
["Propagadores de telarañas"] = {
459307,
1224766,
},
["Tramo Ascendente"] = {
459311,
},
["Invocar bólido, restablecer 2"] = {
459317,
},
["[DNT] Pressure Plate Active VFX"] = {
459319,
},
["[DNT] Cancel Channel"] = {
459323,
},
["Arena de Kili-zar"] = {
459325,
},
["[DNT] Spawn Bubble"] = {
459326,
},
["[DNT] Summon Hot Rod 3"] = {
459327,
},
["[DNT] Bubble Aura"] = {
459328,
},
["[DNT]Summon Hot Rod 3"] = {
459329,
},
["[DNT] Summon Grimla 3"] = {
459330,
},
["[DNT] Summon Renzik 3"] = {
459331,
},
["[DNT] Summon Gazlowe 3"] = {
459332,
},
["[DNT] Despawn Bubble"] = {
459336,
},
["Maestría de asaltante temporal"] = {
459337,
},
["[DNT] Summoner Missile"] = {
459339,
},
["[DNT]Rappeling Rope Channel (current target, Spell Hand Left caster, Chest target)"] = {
459346,
},
["Grito de madre de linaje"] = {
459347,
459348,
459355,
},
["[DNT] Timeline Scene: Stay a While - Magni & Dagran"] = {
459351,
},
["Desaparición titánica"] = {
459353,
},
["Kordac Combat Start RP [DNT]"] = {
459356,
},
["Dejar de escalar"] = {
459357,
},
["Activando proyector de sombras"] = {
459363,
459364,
459366,
},
["[DNT] Acid Spit"] = {
459368,
},
["Glóbulo de sangre"] = {
459379,
1300981,
},
["Sombra fundida"] = {
459391,
},
["Condición crítica"] = {
459404,
},
["Aflicciones voraces"] = {
459440,
},
["Averiada"] = {
459443,
},
["Montando en la moto"] = {
459445,
},
["Escritorio de sobrestante"] = {
459446,
459447,
},
["Armadura acolchada"] = {
459450,
},
["<DNT> Burst of Experience"] = {
459451,
},
["[DNT] Shortcut 02"] = {
459454,
},
["Instintos de explorador"] = {
459455,
},
["[DNT] Shortcut 2 Progress"] = {
459458,
},
["[DNT] Shortcut 2 Activation"] = {
459459,
},
["Ataduras cubiertas de alquitrán"] = {
459460,
},
["Carga saltarina"] = {
459464,
},
["Traje de camuflaje"] = {
459466,
459468,
459470,
},
["Wild Magic Visual [DNT]"] = {
459476,
1304356,
},
["[DNT] Web Visual"] = {
459477,
},
["[DNT] Award Participation - 150"] = {
459480,
},
["[DNT] Quest Abandon"] = {
459482,
462605,
462977,
464573,
465793,
1239092,
1266138,
1266141,
1266416,
1266636,
1267109,
1277541,
1280080,
},
["[DNT] Mount Up on Supercharged Rook - South"] = {
459483,
470683,
},
["[DNT] Mount Up on Supercharged Rook - East"] = {
459484,
},
["Momento de oportunidad"] = {
459488,
1267208,
},
["[DNT] Ping Robot"] = {
459491,
},
["[DNT] Cancel Ping"] = {
459492,
},
["Raíz aleatoria de Reno"] = {
459500,
},
["Aturdimiento aleatorio de Reno"] = {
459501,
},
["Puntas dentadas"] = {
459502,
},
["Bomba aleatoria de Reno"] = {
459503,
},
["Bomba cáustica"] = {
459504,
459505,
459510,
459516,
},
["Bengala luminosa"] = {
459506,
},
["Instintos territoriales"] = {
459507,
462153,
},
["[DNT] Summon Infiltrator"] = {
459511,
},
["[DNT] Dueling Enemies"] = {
459513,
459514,
},
["Ungüento de emergencias"] = {
459517,
459521,
},
["Dismount Rider [DNT]"] = {
459518,
},
["Carga de salto cercana"] = {
459519,
},
["[DNT] Lower Stability by 2"] = {
459520,
},
["Telar de la Tejedora"] = {
459523,
},
["Flecha letal"] = {
459524,
459772,
459773,
},
["Ráfaga tejida"] = {
459525,
459526,
},
["Causas antinaturales"] = {
459527,
459529,
},
["Sudario de infiltrado"] = {
459531,
},
["Dedo en el gatillo"] = {
459534,
},
["[DNT] Test Shattered Halls"] = {
459536,
},
["[DNT] Test Forge of Souls"] = {
459540,
},
["Arsenal especializado"] = {
459542,
},
["[DNT] Test Utgarde Keep"] = {
459543,
},
["[DNT] Test Azjol-Nerub"] = {
459544,
},
["Sin rencor"] = {
459546,
459547,
},
["[DNT] Wold Shutdown"] = {
459548,
},
["[DNT] Explosion Cosmetic"] = {
459551,
459553,
1304355,
},
["[DNT] Gazlowe Throws Toolbox"] = {
459557,
459558,
},
["Alcance fantasmal"] = {
459559,
},
["Encontrar herramienta"] = {
459563,
1224323,
1224326,
},
["Megasalvavidas 21 aún-más"] = {
459568,
},
["[DNT]Rappeling Rope Channel (current target, Chest caster, Chest target)"] = {
459570,
},
["Collar de basilisco"] = {
459571,
459575,
459597,
},
["[DNT] Hail Wagon"] = {
459573,
},
["Gancho automático de Pantoque"] = {
459577,
463907,
},
["[DNT] Cosmetic - Balloon String - Base --> Chest Blood Back"] = {
459578,
},
["[DNT] Summon Stationary Murloc Balloon (ELM)"] = {
459579,
},
["[DNT] Deed Thrown"] = {
459580,
459581,
468220,
},
["Adquiriendo título de propiedad de El Gallagio"] = {
459582,
},
["[DNT] Acquire Deed"] = {
459583,
},
["Puntería fatal"] = {
459585,
},
["Megasalvavidas 21 aún-más en acción"] = {
459588,
1224351,
},
["Hacer que la gente hable"] = {
459629,
459630,
462598,
462599,
1227046,
1227047,
},
["Yunque nerubiano"] = {
459631,
459633,
},
["Holding Arathi Mug [DNT]"] = {
459634,
},
["Blindaje de quitina"] = {
459637,
459638,
},
["[DNT] Wounded"] = {
459639,
1231787,
},
["[DNT] Notoriety Treasures - Trading Post Hook"] = {
459641,
},
["[DNT] Notoriety Rumor Task - Trading Post Hook"] = {
459642,
},
["[DNT] Notoriety Caravan - Trading Post Hook"] = {
459643,
},
["[DNT] Waterbending"] = {
459644,
},
["Cosmetic - Slime Trash"] = {
459645,
},
["[DNT] Shortcut 03"] = {
459647,
},
["[DNT] Coreway Transition"] = {
459650,
1279942,
},
["[DNT] Zipline beam visual"] = {
459651,
},
["[DNT] Shortcut 3 Progress"] = {
459653,
},
["[DNT] Shortcut 3 Activation"] = {
459654,
},
["Joya real sureki"] = {
459655,
459664,
},
["[DNT] RP Chat Bubble on Anduin"] = {
459657,
},
["[DNT] Conversation: Start 01"] = {
459659,
},
["Mix Noggenfogger Deluxe Maintain [DNT]"] = {
459662,
},
["[DNT] Cancel Summon Veteran Slimediver"] = {
459663,
},
["[DNT] Broken Heart"] = {
459665,
},
["Derramar petróleo"] = {
459666,
459669,
459671,
459674,
459678,
468545,
},
["[DNT] cancel zipline aura"] = {
459675,
},
["Perfección demencial"] = {
459676,
},
["Jaula de fase"] = {
459677,
},
["[DNT] Map Purchase Check"] = {
459680,
},
["Uno con los hongos."] = {
459686,
459707,
},
["Veneno explosivo"] = {
459689,
},
["Pezuñas atronadoras"] = {
459693,
},
["Kill Credit: Delivery Goblin 1"] = {
459696,
},
["Kill Credit: Delivery Goblin 2"] = {
459697,
},
["Kill Credit: Delivery Goblin 3"] = {
459698,
},
["[DNT]Klaskin Is Close Enough"] = {
459704,
},
["Guardians Aura [DNT]"] = {
459708,
},
["[DNT]Cancel Klaskin Close Enough"] = {
459711,
},
["Summon Gazlowe [DNT]"] = {
459715,
},
["Summon Renzik [DNT]"] = {
459716,
470506,
},
["Caldera necrótica"] = {
459720,
},
["[DNT] Scatter Treasure"] = {
459721,
459723,
459763,
459764,
},
["Restablecer tuberías"] = {
459724,
},
["Brasas fundidas"] = {
459725,
},
["Llamada del maestro de caza"] = {
459730,
459731,
},
["[DNT] Investigate"] = {
459732,
474674,
474675,
474676,
},
["Invocar a Fenryr"] = {
459733,
459735,
},
["Invocar a Hati"] = {
459738,
459739,
},
["Phase Trap [DNT]"] = {
459740,
},
["Componentes contagiosos"] = {
459741,
},
["[DNT] Clear Paperwork"] = {
459742,
},
["Contenedor de sangre negra"] = {
459744,
},
["[DNT] Conversation: Start 02"] = {
459745,
},
["[DNT] Conversation: Start 03"] = {
459746,
},
["Teletransporte a los alrededores del Puerto de Ventormenta"] = {
459749,
459750,
459752,
},
["Bola bum"] = {
459754,
465484,
465557,
1221380,
},
["Teletransporte al Bloqueo Dranosh'ar"] = {
459765,
459766,
459767,
},
["[DNT] Earthen Carry Cosmetic Random"] = {
459770,
463612,
},
["[DNT] Trigger Spell"] = {
459774,
},
["Pop [DNT]"] = {
459775,
1233275,
1233276,
},
["Residuo cósmico"] = {
459782,
459785,
459831,
1239533,
},
["Disparos penetrantes"] = {
459783,
},
["Cenizas doradas de Al'ar"] = {
459784,
},
["Ash Pile [DNT]"] = {
459786,
1225799,
},
["[DNT] Horde Skiff Crates"] = {
459788,
},
["Desenfundar rápido"] = {
459794,
1279347,
},
["[DNT] Horde Carry"] = {
459795,
},
["Tromba de Fuego rápido"] = {
459800,
},
["Cazador de animalillos"] = {
459802,
},
["[DNT] Quest Phase Interaction"] = {
459804,
},
["Poder del Rey del Trueno"] = {
459809,
},
["Ayudando al goblin"] = {
459812,
459815,
459816,
459817,
},
["[DNT] Enter Coreway Hall"] = {
459813,
},
["Hebras cercenadas"] = {
459819,
462513,
462517,
462875,
474748,
},
["Send Events [DNT]"] = {
459820,
1232139,
1232912,
},
["[DNT] Ballista fire"] = {
459825,
},
["[DNT] Ballista area trigger"] = {
459826,
},
["Bolsillos forrados de azufre"] = {
459828,
459830,
459834,
},
["Absorbiendo ingenieros"] = {
459833,
459836,
},
["Huracán raudo"] = {
459839,
459841,
},
["Otorgar progreso de compañero"] = {
459840,
1222901,
},
["Golpe de vehículo"] = {
459842,
},
["Malabares con granadas"] = {
459843,
470488,
470492,
1253246,
},
["Púas ensartadoras"] = {
459849,
459852,
459853,
470388,
470399,
470402,
},
["[DNT] Credit send batch 2"] = {
459855,
},
["[DNT] Credit send Batch 3"] = {
459856,
},
["Añadir página"] = {
459857,
459858,
},
["Teleport - Earthcrawl Mines (DNT)"] = {
459860,
},
["Teleport - Fungal Folly (DNT)"] = {
459863,
},
["Teleport - Kriegval's Rest (DNT)"] = {
459865,
},
["Teleport - Dread Pit - (DNT)"] = {
459866,
},
["Teleport - The Waterworks- (DNT)"] = {
459867,
},
["Golpe despiadado"] = {
459868,
459870,
1217375,
1243770,
1249859,
},
["Teleport - The Sinkhole - (DNT)"] = {
459869,
},
["Teleport - Mycomancer Cavern - (DNT)"] = {
459871,
},
["Teleport - Nightfall Sanctum - (DNT)"] = {
459872,
},
["Vendor Stalker [DNT]"] = {
459873,
},
["Teleport - Skittering Breach - (DNT)"] = {
459874,
},
["Adrenalina simbiótica"] = {
459875,
},
["Teleport - Spiral Weave - (DNT)"] = {
459876,
},
["[DNT] High Hollows Proximity Convo"] = {
459879,
},
["Teleport - The Underkeep- (DNT)"] = {
459880,
},
["Teleport - Tak-Rethan Abyss - (DNT)"] = {
459882,
470816,
},
["[DNT] Block Out Of Bounds"] = {
459883,
},
["Ferocidad primigenia incansable"] = {
459922,
459962,
},
["Maldición de Sedaumbría"] = {
459923,
},
["Garras segadoras"] = {
459925,
},
["[DNT] Clear Hint Credit"] = {
459927,
462410,
463741,
465105,
465258,
468696,
469126,
472092,
},
["Transportando tablón"] = {
459928,
},
["[DNT] Horde Mug"] = {
459929,
},
["Escáner MCCM"] = {
459930,
},
["Escudriñando entre la mugre"] = {
459935,
},
["Veneno de Terrallende"] = {
459939,
459941,
459954,
},
["Llamar a moteros"] = {
459943,
},
["[DNT] Summon Bikers"] = {
459945,
},
["Paseo en mochila cohete"] = {
459946,
471596,
471597,
},
["[DNT] Update Phases and Zone Auras"] = {
459947,
},
["Reproducir escena [MMD]"] = {
459951,
460128,
},
["Wrest"] = {
459957,
459958,
},
["Ventaja del flanqueador"] = {
459964,
},
["Cambio de disfraz: Kóbold"] = {
459965,
},
["Cambio de disfraz: General terráneo"] = {
459966,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Cambio de disfraz: Prendelámparas"] = {
459968,
},
["[DNT] Alliance Carry"] = {
459970,
},
["[DNT]Rappeling Rope Cosmetic (caster hand left to caster hand right)"] = {
459972,
1304343,
},
["[DNT] cancel Carrying Plank aura"] = {
459973,
},
["¡Bomba voyage!"] = {
459974,
459978,
464841,
},
["Winner BCT [DNT]"] = {
459979,
},
["Pre-mount BCT [DNT]"] = {
459980,
},
["[DNT] Ping Clone"] = {
459981,
},
["Tranquilizante para kodos"] = {
459983,
},
["Kill Credit: Shipment Searched"] = {
459984,
},
["Manipulación"] = {
459985,
1262062,
},
["Enjambre impetuoso"] = {
459986,
},
["Tranquilizante para demosaurios"] = {
459991,
},
["Ruedas ardientes"] = {
459994,
459995,
459997,
459999,
460014,
460021,
460022,
466368,
466373,
1217853,
1217855,
1217858,
1217936,
1217939,
1217940,
},
["[DNT]Snail Drogbar 1"] = {
460000,
},
["[DNT] Boss Above Ground"] = {
460007,
},
["[DNT] Summon Skitterling 01"] = {
460009,
},
["[DNT] Summon Skitterling 02"] = {
460010,
},
["[DNT] Summon Skitterling 03"] = {
460011,
},
["[DNT]Snail Drogbar 2"] = {
460012,
},
["Rompecuellos G-99"] = {
460013,
1215279,
1215281,
1218373,
1218376,
1225618,
},
["[DNT] Clone Cleanup"] = {
460015,
},
["[DNT] Summon Nerubian 01"] = {
460016,
},
["[DNT] Summon Nerubian 02"] = {
460017,
},
["Cambio de disfraz: Kobismal"] = {
460019,
},
["Cambio de disfraz: Héroe terráneo"] = {
460025,
},
["Cambio de disfraz: Skardyn"] = {
460029,
},
["Celebratory FX [DNT]"] = {
460030,
},
["(DNT) Kalecgos Arrives"] = {
460032,
},
["Preguntar por la satisfacción laboral"] = {
460037,
460042,
},
["Mantenimiento de choque"] = {
460044,
460046,
460061,
460454,
460489,
469273,
469428,
1215374,
1215773,
1215791,
1215792,
},
["Phase Shift [DNT]"] = {
460052,
},
["Recogiendo el pico"] = {
460054,
},
["[DNT] Pickaxe Interact"] = {
460055,
460078,
},
["Azote con zarpas"] = {
460057,
},
["[DNT] Buried Object"] = {
460062,
460067,
460068,
460069,
460071,
},
["Embate aéreo"] = {
460063,
460065,
},
["[DNT] Torch Activation"] = {
460066,
},
["Tormenta de fatalidad"] = {
460075,
460193,
462394,
462450,
462463,
462464,
463051,
472449,
472450,
472452,
472454,
},
["AMP Test Spell 3 [DNT]"] = {
460079,
},
["Ranuras de minería"] = {
460080,
},
["Grímpola de Leyenda desvinculada"] = {
460082,
},
["Grímpola de Estratega desvinculada"] = {
460083,
},
["Cosa real"] = {
460088,
460117,
},
["[DNT] AOE Snap"] = {
460089,
},
["[DNT] AOE Snapping"] = {
460090,
},
["Comprobando clasificación"] = {
460091,
},
["[DNT] Check Leaderboard"] = {
460093,
},
["Por la Horda"] = {
460095,
1277849,
},
["¡Matad todo lo que se mueva!"] = {
460096,
},
["Disfraz de Vol'jin"] = {
460097,
},
["[DNT] Ride Boat"] = {
460098,
},
["[DNT] Detective Transition"] = {
460101,
},
["Embate de tierra"] = {
460102,
},
["Quemar cartel"] = {
460104,
},
["Colmillos de Mannoroth"] = {
460105,
},
["¿Qué clase de magia es esta?"] = {
460114,
},
["Desaparece"] = {
460115,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Debt Marker Collected"] = {
460121,
},
["Llevar bote"] = {
460125,
468668,
469892,
},
["Dar marcador de deuda"] = {
460131,
},
["Tesoro explosivo"] = {
460132,
},
["Devolver marcadores de deuda"] = {
460137,
460139,
460141,
1221439,
1221440,
},
["Enjambre de mina reptadora"] = {
460138,
},
["Disfraz de Khadgar"] = {
460147,
},
["¡Juntos en la lucha!"] = {
460148,
},
["Para ya"] = {
460149,
},
["Disfraz de Genn Cringrís"] = {
460151,
},
["¡Para mí!"] = {
460154,
},
["¡No puedes esconderte de mí!"] = {
460155,
},
["Mortero PEM"] = {
460159,
460163,
460165,
460178,
},
["Escape repugnante"] = {
460164,
469993,
},
["Disfraz de Gallywix"] = {
460166,
},
["¡Que te sirva de lección!"] = {
460167,
},
["Esta ciudad es mía"] = {
460168,
},
["¡Dile hola a mi amiguita!"] = {
460169,
},
["Línea de pago"] = {
460181,
460418,
460424,
460427,
460619,
460620,
460621,
460635,
460638,
460660,
460672,
460674,
460779,
467942,
469982,
471407,
471408,
471411,
471414,
471415,
1215351,
1215352,
1215353,
},
["Reproducir escena [MMC]"] = {
460192,
},
["Cometa prehistórico"] = {
460196,
460202,
460204,
460206,
460224,
460225,
460226,
460227,
},
["[DNT] Time Dissolve In"] = {
460197,
},
["[DNT]Priory Entrance Conversation"] = {
460207,
},
["[DNT]Priory Entrance Conversation B"] = {
460208,
},
["[DNT]Priory Entrance Conversation C"] = {
460209,
460210,
},
["[DNT]Priory Dailcry LTs Defeated"] = {
460211,
},
["[DNT]Priory Dailcry Defeated"] = {
460212,
},
["[DNT]Priory Braunpyke Defeated"] = {
460214,
},
["[DNT]Priory Braunpyke Defeated B"] = {
460215,
},
["[DNT]Priory Braunpyke Resurrected"] = {
460216,
},
["[DNT]Priory Murrpray Defeated"] = {
460217,
},
["Distorsión umbría"] = {
460218,
},
["[DNT]Priory Murrpray Defeated B"] = {
460219,
},
["Important NPC [DNT]"] = {
460231,
},
["Llevado a tierra"] = {
460233,
460236,
},
["[DNT] Summon Pit Crew"] = {
460237,
460238,
473643,
},
["Encender cerillo"] = {
460239,
},
["[DNT] Noggenfogger's Recommendation"] = {
460242,
460243,
468883,
},
["[DNT] Bungee Jump Summon"] = {
460244,
460274,
460384,
460441,
},
["[DNT] Bungee Jump Ride"] = {
460245,
},
["[DNT] Create Recommendation"] = {
460246,
},
["Velo de niebla"] = {
460250,
},
["Tormentáspera"] = {
460251,
},
["<DNT> Invisible then Fade In [Earth]"] = {
460252,
},
["[DNT] Gain Review Cards"] = {
460253,
},
["Solicitar tarjetas de opinión de las cenas"] = {
460255,
},
["[DNT] Bungee Jump Beam"] = {
460256,
460270,
},
["[DNT] Create Diner Card"] = {
460257,
460260,
},
["Recuperar tarjetas de la cafetería"] = {
460259,
},
["Mota de ira implacable"] = {
460261,
460263,
460272,
},
["[DNT] fog field visual"] = {
460264,
},
["<DNT> Invisible - Teleport FX on cast then Fade In [Earth]"] = {
460268,
},
["Teletransportándose a Silithus"] = {
460271,
},
["Barrido del dragón ascendente"] = {
460276,
460280,
},
["[DNT] Aemyra Gossip Reply"] = {
460279,
460284,
460292,
460293,
460294,
460295,
460296,
460297,
460299,
460300,
460301,
460302,
},
["[DNT] Stealth field Progress"] = {
460283,
},
["Botín de explorador de las profundidades"] = {
460285,
460823,
460824,
460825,
460826,
460829,
460830,
460831,
473218,
1246363,
},
["[DNT] Stealth field Activation"] = {
460287,
},
["[DNT] 11.0 Z1 - Max Level - Fight Circle Chosen - Kor (RPS)"] = {
460307,
},
["Fragmentos de expulsión"] = {
460308,
460311,
460315,
},
["Looted Priceless Pumpkin (DNT)"] = {
460309,
},
["[DNT] Ride Abandoned Minecart"] = {
460317,
},
["[DNT] Activate Dummy Scanner"] = {
460318,
},
["[DNT] Deactivate Dummy Scanner"] = {
460319,
},
["[DNT] Despawn Bungee Target Summon"] = {
460326,
},
["Montar en vehículo - Asiento 2 - Hierro Negro desde las alturas"] = {
460333,
},
["[DNT] Orweyna Bat Form Transform"] = {
460334,
1234234,
1234240,
},
["Ride Vehicle - Seat 3 - Dark Iron from Above [DNT]"] = {
460336,
},
["Pick Vehicle Seat Checking Creator [DNT]"] = {
460337,
},
["Efusión tóxica"] = {
460347,
460348,
460349,
460350,
},
["Mota de paranoia alterada"] = {
460356,
460357,
463502,
},
["Degeneración de Vacío"] = {
460358,
460359,
},
["Evasión de Correteo y salto"] = {
460361,
},
["Límites dimensionales"] = {
460378,
},
["Fuego trasero"] = {
460386,
460388,
1234014,
1234027,
1234029,
},
["Invocar a Orweyna"] = {
460397,
460398,
1264634,
},
["Disfraz de Varian Wrynn"] = {
460404,
},
["[DNT] Bungee Jump Cooldown"] = {
460405,
},
["Chispas volátiles"] = {
460409,
460420,
},
["Las reglas han cambiado"] = {
460410,
},
["¡Vuelve por donde has venido!"] = {
460411,
},
["[DNT] Interrogation Aura"] = {
460412,
},
["[DNT] In cave Entrance"] = {
460414,
},
["[DNT] Abandon Bungee and Jump"] = {
460419,
},
["(DNT) Complete Objectives, Clear Props"] = {
460421,
},
["Filo de telarañas apresadoras"] = {
460425,
},
["[DNT] Beledar's Influence"] = {
460428,
},
["Aceite para máquina"] = {
460429,
},
["Dissolve (DNT)"] = {
460434,
},
["[DNT] Found Scrapes"] = {
460437,
},
["¡Apostador!"] = {
460444,
},
["[DNT] Red Exclamation"] = {
460451,
},
["Activar A.V.E."] = {
460463,
},
["Desactivar A.V.E."] = {
460467,
},
["Mano de provocación"] = {
460468,
463161,
463164,
},
["El gran golpe"] = {
460472,
},
["Campo electrificado"] = {
460474,
460576,
461008,
461021,
471745,
471746,
1216655,
},
["(DNT) Complete Objectives, Clear Props 2"] = {
460479,
},
["(DNT) Complete Objectives, Clear Props 3"] = {
460483,
},
["Tirar ingredientes"] = {
460484,
460832,
460834,
1214692,
1214701,
},
["(DNT) Ingredients Credit"] = {
460488,
1214710,
},
["M.E.J.O.R.A."] = {
460491,
},
["Escaneo de conformidad con la seguridad de las armas"] = {
460493,
},
["Transfiriendo datos"] = {
460495,
},
["Sistema de Integridad y Medición"] = {
460497,
},
["De-Energize [DNT]"] = {
460498,
460919,
},
["Armadura de cubo"] = {
460518,
460519,
},
["Cubo de camuflaje"] = {
460520,
},
["Disfraz de Puño Negro"] = {
460524,
},
["Golpe de ladrón"] = {
460525,
},
["¡El horno os abrasará!"] = {
460526,
},
["[DNT] Maintenance"] = {
460528,
460617,
1304336,
},
["¿Esa es toda tu fuerza?"] = {
460530,
},
["Luz estelar dominada"] = {
460531,
},
["¡Arded! ¡ARDED todos!"] = {
460532,
},
["Luz estelar agotada"] = {
460536,
},
["Fuego con humo"] = {
460537,
},
["Disfraz de Gul'dan"] = {
460538,
},
["¡Libraos de estas alimañas!"] = {
460539,
},
["Cambio de disfraz: Nerubiano"] = {
460540,
},
["Cambio de disfraz: Mecaorador"] = {
460541,
},
["¡Que comience el desenlace!"] = {
460542,
},
["Lustre ilegal"] = {
460544,
},
["Disfraz de Velen"] = {
460546,
},
["Llevando llave de tuerca"] = {
460547,
},
["Todos se unen bajo la Luz"] = {
460548,
},
["¡Salid a la luz!"] = {
460549,
},
["Disfraz de Durotan"] = {
460552,
},
["[DNT] RP Chat Bubble on Turalyon"] = {
460554,
},
["¡Insensato!"] = {
460559,
},
["Disfraz de Kael'thas"] = {
460563,
},
["Esto es pan comido"] = {
460564,
},
["Disfraz de Arthas"] = {
460570,
},
["Tragoceniza de triple fuerza"] = {
460571,
460579,
460606,
},
["Agonía de Escarcha está hambrienta..."] = {
460572,
},
["¿Cuánto vais a aguantar?"] = {
460573,
},
["Adiós esperanza..."] = {
460574,
},
["Lince de batalla endurecido"] = {
460575,
},
["Disfraz de Tirion"] = {
460578,
},
["Debes portar... la Crematoria..."] = {
460580,
},
["Ayúdame..."] = {
460581,
},
["Hongo delictivo"] = {
460584,
},
["Disfraz de profesor Putricidio"] = {
460586,
},
["¡Excelentes noticias, amigos!"] = {
460588,
},
["¡Qué inesperado!"] = {
460589,
},
["Avería mecánica"] = {
460603,
},
["Contrabando sin vigilar"] = {
460604,
},
["[DNT] Cosmetic - Drink In Chair"] = {
460611,
},
["Disfraz de Garrosh Grito Infernal"] = {
460626,
},
["Es imposible vencerme"] = {
460627,
},
["Soy vuestra muerte"] = {
460628,
},
["[DNT] Kill Tracker Visual"] = {
460634,
},
["Disfraz de Chen Cerveza de Trueno"] = {
460644,
},
["¡Niños! ¡Comportaos!"] = {
460645,
},
["Oh, ¿ya hemos llegado?"] = {
460646,
},
["¡Rodarán cabezas!"] = {
460647,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Capitana Lancekat"] = {
460655,
460678,
460679,
465886,
465894,
},
["[DNT] Cosmetic Aura"] = {
460662,
460667,
460924,
460929,
467781,
467853,
467858,
1224651,
1224652,
1224686,
1227651,
1263896,
1270401,
1270410,
1270415,
1270417,
1270433,
1275628,
1275629,
1277253,
1277254,
1287457,
1301086,
},
["Lanzamiento de refrigerante"] = {
460668,
1214847,
1223814,
1239307,
},
["¡Gran badabum!"] = {
460669,
460781,
460854,
460867,
472664,
473524,
473526,
1221452,
1221454,
},
["Corriente terrestre de golpe de relámpagos"] = {
460670,
},
["Tienes que parar"] = {
460681,
},
["Disfraz de Anduin Wrynn"] = {
460682,
},
["¡SOCORRO!"] = {
460691,
},
["¡Este es el precio que pagaréis!"] = {
460695,
},
["Marcar simulacro cósmico"] = {
460696,
},
["¡ATRÁS!"] = {
460701,
},
["Marcar simulacro cósmico (movimiento)"] = {
460702,
},
["¡Esto es demasiado!"] = {
460704,
},
["Disfraz de Baine Pezuña de Sangre"] = {
460705,
},
["Disfraz de Cuerno de Ébano"] = {
460706,
},
["[DNT] Cover Summon Caretaker"] = {
460707,
},
["Deberíamos seguir avanzando"] = {
460708,
},
["¡Juntos disiparemos tu oscuridad!"] = {
460709,
},
["Disfraz de Colmillosauro"] = {
460710,
},
["Somos la auténtica fuerza de Kalimdor"] = {
460711,
},
["Estoy mayor para estas tonterías"] = {
460712,
},
["Disfraz de Tyrande"] = {
460714,
},
["Nuestros enemigos conocerán nuestra furia"] = {
460715,
},
["Elune-Adore"] = {
460716,
},
["Los mataremos a todos"] = {
460717,
},
["Disfraz de Magni"] = {
460718,
},
["Send Event, trigger spell with delay [DNT]"] = {
460719,
460721,
},
["Voy a necesitar mi martillo"] = {
460722,
},
["Eso no suena bien..."] = {
460723,
},
["Lucha por Azeroth"] = {
460729,
},
["¿Qué noticias traes?"] = {
460730,
},
["Disfraz de Bolvar"] = {
460731,
},
["Invocar vinculado a la piedra"] = {
460732,
},
["[DNT] Cover Summon Stonebound"] = {
460733,
},
["Invocar trabajador de las profundidades"] = {
460734,
},
["[DNT] Cover Summon Deeps Worker"] = {
460735,
},
["Invocar pacificador"] = {
460736,
},
["[DNT] Cover Summon Peacekeeper"] = {
460737,
},
["Invocar artesano"] = {
460738,
},
["[DNT] Cover Summon Artisan"] = {
460739,
},
["Invocar jinete de la tormenta"] = {
460740,
},
["[DNT] Cover Summon Stormrider"] = {
460741,
},
["Invocar mecaorador"] = {
460743,
},
["[DNT] Cover Summon Machine Speaker"] = {
460744,
},
["Invocar archivista"] = {
460745,
},
["[DNT] Cover Summon Archivist"] = {
460746,
},
["Invocar juramentado de Frey"] = {
460747,
},
["[DNT] Cover Summon Freysworn"] = {
460748,
},
["[DNT] Candle King Ambushes Player at Dungeon - Cancel"] = {
460775,
},
["[DNT] Summon Enzo"] = {
460777,
},
["[DNT] Maintain Summon: Enzo"] = {
460778,
},
["[DNT] Biker Wall Aura"] = {
460780,
},
["[DNT] Player Out of Bounds"] = {
460785,
},
["[DNT] Hologram On"] = {
460786,
1303003,
},
["[DNT] Delayed Torch Activation"] = {
460792,
},
["Emisor de hologramas"] = {
460796,
},
["Temblor de cámara - Pequeño, más sutil"] = {
460797,
},
["Theater Troupe: CANCEL FALLBACK TIMER Aura [DNT]"] = {
460801,
},
["Update Zone Auras [DNT]"] = {
460810,
},
["[DNT] Skip Level Up Campaign"] = {
460816,
},
["Marca de Orweyna"] = {
460817,
},
["Recompensa descubierta"] = {
460818,
},
["[DNT] Cosmetic Aura - Blood Smash"] = {
460828,
460833,
},
["Viento cosmético"] = {
460841,
},
["[DNT] Skip Level Up Campaign + Launch Bread Crumb"] = {
460843,
},
["Cauldron Explosion (DNT)"] = {
460849,
},
["[DNT] Summon Sandworm"] = {
460853,
},
["[DNT] Rocket Shooter"] = {
460855,
1215472,
1215476,
},
["[DNT] Nerubian Cosmetic Aura"] = {
460857,
},
["Surveillance Target [DNT]"] = {
460861,
},
["Enhance Enable [DNT]"] = {
460870,
},
["Beach Trigger [DNT]"] = {
460874,
},
["Platform Trigger [DNT]"] = {
460875,
},
["Cave Trigger [DNT]"] = {
460876,
},
["[DNT] Match Minigame Visuals"] = {
460877,
},
["[DNT] Glow - All Classes"] = {
460882,
},
["[DNT] Heroes of Old Bronze Shader"] = {
460888,
},
["Cosmetic - Teleport"] = {
460889,
1214985,
1286511,
},
["Bobina sobrecalentada"] = {
460891,
472938,
},
["Invocar cazador vil (MA)"] = {
460897,
},
["Inhibidor de distancia de banco de la banda guerrera"] = {
460905,
465226,
},
["<DNT> On Task"] = {
460908,
},
["<DNT> Start Job"] = {
460911,
460915,
},
["Learn Warband Bank Distance Inhibitor (DNT)"] = {
460917,
465207,
},
["Tejido inestable"] = {
460920,
},
["<DNT> Cancel Task"] = {
460921,
},
["[DNT] Cosmetic Blood Pool"] = {
460934,
1304333,
},
["Hablar con el eremita Cho"] = {
460935,
473765,
474136,
1215622,
},
["Salir del Paseo por la historia"] = {
460937,
467538,
472432,
1271818,
1285819,
},
["[DNT] Data Bank"] = {
460943,
},
["Veta de azerita"] = {
460944,
},
["[DNT] Data Brain"] = {
460947,
},
["[DNT] Check Paladins"] = {
460948,
},
["[DNT] Check Mages"] = {
460949,
},
["[DNT] Class Check Success"] = {
460950,
},
["[DNT] Check Warriors"] = {
460951,
},
["[DNT] Check Rogues"] = {
460952,
},
["[DNT] Check Hunters"] = {
460953,
},
["[DNT] Check Warlocks"] = {
460954,
},
["[DNT] Check Druids"] = {
460955,
},
["[DNT] Check Shamans"] = {
460956,
},
["[DNT] Check Priests"] = {
460957,
},
["[DNT] Boss Emote Passed Points 0 @ 300 yds"] = {
460958,
},
["[DNT] Spawn Warning"] = {
460959,
},
["Calibrar"] = {
460961,
},
["¡Destello!"] = {
460967,
460968,
},
["Examinar prototipo"] = {
460969,
},
["Saltar campaña de subida de nivel"] = {
460971,
1279190,
1291689,
},
["Brillar"] = {
460972,
},
["Loriga de forro oscuro"] = {
460973,
460985,
},
["Disfraz de Theotar"] = {
460978,
},
["¿Te apetece una taza de té?"] = {
460979,
},
["¡Qué grosería!"] = {
460980,
},
["Disfraz de Denathrius"] = {
460981,
},
["Risa agorera"] = {
460982,
},
["Bueno, ¿qué tenemos aquí?"] = {
460983,
},
["Clonar conjunto de acciones"] = {
460986,
},
["(DNT) Water Elemental - Summon"] = {
460987,
},
["[DNT]Kill everything"] = {
460993,
},
["Jaina Summons Water Elemental [DNT]"] = {
460994,
},
["[DNT] Teleport to Zee-Zee Start Location"] = {
460995,
},
["Disfraz de Wrathion"] = {
460996,
},
["Muy bien, acabemos con esto"] = {
460997,
},
["[DNT] Teleport + Fade to Black"] = {
460998,
468192,
468307,
},
["¡Puaj! Tengo mugre en las botas. ¡Qué asco!"] = {
460999,
},
["[DNT] Energy Override"] = {
461000,
},
["(DNT) Maintain Water Elemental"] = {
461001,
},
["Disfraz de Nozdormu"] = {
461002,
},
["En otro momento, quizá"] = {
461003,
},
["No hay tiempo que perder, adalid"] = {
461004,
},
["Disfraz de Kalecgos"] = {
461007,
},
["¡Hoy no!"] = {
461009,
},
["Cielos claros y vientos fuertes"] = {
461010,
},
["El robo de la piedra de hogar calentita - Al aceptar"] = {
461011,
},
["Screen Effect - Abandon ZZ Vehicle and Return [DNT]"] = {
461012,
},
["Cosmetic - Reading - Upper Only [DNT]"] = {
461014,
},
["Dark Iron From Above - Abandon [DNT]"] = {
461015,
},
["Controlando al elemental de agua"] = {
461016,
},
["Nodo de historias"] = {
461017,
},
["Nova de Escarcha potenciada"] = {
461018,
},
["[DNT] Skip NO - Brann Response"] = {
461023,
},
["Géiser de burbujas/Acaparador de reliquias"] = {
461024,
},
["[DNT] Skip YES - Brann Response"] = {
461025,
},
["(DNT) Summon Raging Gemsplitter"] = {
461026,
},
["Presentamos nuestros respetos"] = {
461042,
1243274,
},
["(DNT) Ping Elemental"] = {
461045,
},
["¡Gira para ganar!"] = {
461060,
471720,
472102,
472180,
472181,
472182,
},
["Contemplación tranquila"] = {
461063,
},
["Vela de operario"] = {
461066,
},
["¡Fraude detectado!"] = {
461068,
464776,
},
["Recompensa: Descarga y llama"] = {
461083,
464772,
},
["Recompensa: Descarga y bomba"] = {
461091,
464801,
},
["Disfraz de Jaina"] = {
461094,
},
["Os lo habéis buscado"] = {
461095,
},
["Géiser de burbujas"] = {
461096,
},
["Recompensa: Moneda y descarga"] = {
461101,
464809,
},
["Favor de los dioses antiguos"] = {
461112,
},
["Extensión Oscilante"] = {
461118,
461119,
467091,
},
["Favor perdido"] = {
461122,
},
["Cone of Webs - Silken Chain Weaver copy [DNT]"] = {
461136,
},
["Alleria's Void Portal [DNT]"] = {
461149,
},
["[DNT] Eye VFX"] = {
461157,
},
["[DNT] Eye Gouge"] = {
461159,
461160,
461161,
461162,
},
["[DNT] Lufsela speaks in unison"] = {
461169,
},
["(DNT) Kill Credit Repair Refiners"] = {
461171,
},
["Acaparador de reliquias"] = {
461175,
461182,
461184,
461186,
461204,
},
["Recompensa: Llama y bomba"] = {
461176,
464804,
},
["Hechizo de inicio de fase 2"] = {
461194,
},
["Hechizo de inicio de fase 3"] = {
461195,
},
["Energización de Anub'arash P2"] = {
461198,
},
["[DNT]11.0 Battle Pet Items and Unlock"] = {
461199,
},
["Energización de Takazj Giramadeja P2"] = {
461200,
},
["Energización de Takazj Giramadeja P3 primer bucle"] = {
461201,
},
["Distorsión temporal potenciada"] = {
461202,
},
["[DNT] Cancel Glow"] = {
461210,
},
["[DNT] Pre-Event Cosmetic Visuals"] = {
461211,
464093,
},
["Energización de Anub'arash P3"] = {
461212,
},
["Energización de Takazj Giramadeja P3 segundo bucle"] = {
461213,
},
["[PLANTILLA] IU de brindis de evento"] = {
461222,
},
["Light (DNT)"] = {
461234,
},
["Aparición de invocación"] = {
461236,
},
["Aparición de arañita sañosa"] = {
461238,
},
["Misiles cargados"] = {
461251,
1221926,
},
["(DNT) Kill Credit: Memento Placed"] = {
461255,
},
["Summon Boats (DNT)"] = {
461259,
},
["Adorno del Consorcio"] = {
461260,
},
["Inspiración mental"] = {
461261,
461531,
473304,
473307,
473309,
1214748,
1215423,
1215424,
1217227,
},
["Flujo abisal"] = {
461264,
1233443,
1233452,
1245498,
},
["La verdad vencerá"] = {
461273,
461529,
461546,
},
["Low Power Aura [DNT]"] = {
461274,
},
["Explode [DNT]"] = {
461275,
473755,
},
["Teleport to Undermine [DNT]"] = {
461277,
},
["Carrying Towels [DNT]"] = {
461286,
1304326,
},
["Emote Kneel Proto Ram [DNT]"] = {
461296,
},
["Transportando chatarra"] = {
461310,
},
["Coleccionista de chatarra"] = {
461311,
},
["[DNT] Fighting"] = {
461319,
},
["[DNT] Scrap VFX"] = {
461320,
},
["Recoger chatarra"] = {
461321,
},
["Start Conversation: Khadgar and Jaina Summon Boats (DNT)"] = {
461331,
},
["(DNT) Kill Credit: Player Picked Items"] = {
461332,
},
["Antorcha de Pyrreth"] = {
461356,
},
["Complete Tracking Quest"] = {
461360,
461363,
461364,
461405,
461406,
461426,
461484,
462392,
462393,
462403,
462674,
463352,
463353,
},
["Indumentaria: Vestiduras eternas de némesis"] = {
461365,
},
["Indumentaria: Armadura eterna de sentencia"] = {
461366,
},
["Indumentaria: Armadura eterna Colmillo de Sangre"] = {
461367,
},
["Indumentaria: Equipo de batalla eterno de cólera"] = {
461369,
},
["Indumentaria: Equipo de batalla eterno de acólito de los Augustos"] = {
461370,
},
["Indumentaria: Armadura eterna del Guardián de la Tierra"] = {
461371,
},
["Indumentaria: Armadura eterna de acechadragón"] = {
461372,
},
["Indumentaria: Armadura eterna de diez tormentas eternas"] = {
461374,
},
["Indumentaria: Vestimentas eternas de trascendencia"] = {
461375,
},
["Indumentaria: Atavío eterno de viento abisal"] = {
461376,
},
["Indumentaria: Armadura eterna de Tempestira"] = {
461377,
},
["Indumentaria: Armadura eterna de caminante abisal"] = {
461378,
},
["Indumentaria: Armadura eterna del Jinete Pálido"] = {
461379,
},
["Apply Phase [DNT]"] = {
461380,
},
["Cosmic Simulacrum Ping (Damage)"] = {
461385,
},
["Recompensa: Llama y moneda"] = {
461389,
464806,
},
["Llama y moneda"] = {
461390,
},
["Ventormenta"] = {
461393,
470994,
},
["Recompensa: Moneda y bomba"] = {
461395,
464810,
},
["[DNT][DNT] Sad Face Aura"] = {
461398,
},
["[DNT] UI Event Toast"] = {
461399,
461400,
461410,
461411,
461412,
461413,
461414,
461415,
461416,
1215264,
1215293,
1215294,
1215295,
1215296,
1215297,
1215298,
1215299,
1215300,
1215301,
1215302,
1215303,
},
["Nova en colapso"] = {
461401,
},
["Campaign [DNT]"] = {
461417,
},
["[DNT] Bounty Rumor - Completion"] = {
461418,
},
["[DNT] Bounty Rumor - Accept"] = {
461419,
},
["[DNT] Espionage Rumor - Accept"] = {
461420,
},
["[DNT] Espionage Rumor - Completion"] = {
461421,
},
["[DNT] Disruption Rumor - Accept"] = {
461422,
},
["[DNT] Disruption Rumor - Completion"] = {
461423,
},
["Convoy Conversation Timer [DNT]"] = {
461427,
},
["Quest Convo Push [DNT]"] = {
461428,
},
["Stagshell Pheromones - Triggered [DNT]"] = {
461429,
},
["Flyer Pheromone - Triggered [DNT]"] = {
461430,
},
["Panfletos contra Gallywix"] = {
461431,
},
["(DNT) Items Placed Kill Credit"] = {
461435,
},
["KC: Habla con Bocados"] = {
461436,
},
["Cera gratis"] = {
461440,
},
["Debug Vehicle Power [DNT]"] = {
461441,
},
["Portal a Dornogal"] = {
461443,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Leyendo panfleto"] = {
461448,
466422,
},
["(DNT) Toss Spanner Credit"] = {
461449,
},
["(DNT) Toss Bolts Credit"] = {
461450,
},
["Pedacito de rubí"] = {
461451,
},
["(DNT) Carry Kaja Credit"] = {
461452,
},
["Orbes resonantes"] = {
461453,
},
["Speed Bonus [DNT]"] = {
461455,
},
["Reconstitución de energía"] = {
461457,
},
["Calor en ascenso"] = {
461460,
},
["Objeto comprado"] = {
461462,
},
["Conditioned Kneel [DNT]"] = {
461468,
},
["Huida explosiva"] = {
461472,
461473,
},
["Chatarra rodante"] = {
461479,
461536,
464733,
465344,
465434,
465621,
465622,
465623,
465624,
465625,
465742,
465744,
465745,
465746,
465840,
465842,
467736,
1217684,
1217686,
1218325,
1218326,
1218327,
},
["Oración de Nola"] = {
461481,
},
["[DNT] Nola's Last Wish"] = {
461483,
},
["Venenos cultivados"] = {
461487,
461492,
461501,
461504,
461507,
461950,
},
["Esporas minipíleo"] = {
461488,
},
["Coger bomba"] = {
461494,
},
["Recoger baliza Mano de Gob"] = {
461495,
},
["Recoger Tesla"] = {
461497,
},
["Tirar de cuerda"] = {
461503,
},
["Flame [DNT]"] = {
461509,
},
["Mushroom Visual [DNT]"] = {
461514,
},
["Nube estática"] = {
461515,
},
["Water Visual [DNT]"] = {
461527,
},
["¡Visto!"] = {
461539,
},
["Montón de basura"] = {
461545,
464850,
464853,
464854,
464856,
464859,
},
["Eliminar armamento"] = {
461547,
},
["[DNT] Entry Sound"] = {
461548,
},
["Más basura"] = {
461549,
},
["[DNT][DNT] Detect Sad Face Aura"] = {
461550,
},
["Erupción de sangre"] = {
461553,
},
["Disfraz de Alexstrasza"] = {
461556,
},
["Aférrate a la esperanza"] = {
461557,
},
["¿Crees que doy buena imagen de madre?"] = {
461558,
},
["Saludos."] = {
461559,
},
["¿Es que no lo veis?"] = {
461560,
},
["Disfraz de Sylvanas"] = {
461561,
},
["Muy útil"] = {
461562,
},
["Haremos que la Alianza se arrodille ante nosotros"] = {
461563,
},
["Alyx Zone [DNT]"] = {
461568,
},
["[DNT] Achievement Dummy"] = {
461573,
},
["Machaque rezumante"] = {
461577,
461842,
461923,
461989,
},
["Control de tráfico aéreo nerubiano"] = {
461583,
},
["Favor del natoterra"] = {
461584,
461589,
},
["Corpse Catcher Teleport [DNT]"] = {
461585,
},
["Corpse Catcher Trigger [DNT]"] = {
461586,
},
["Ah, mi leal héroe"] = {
461592,
},
["Siempre doy en el blanco"] = {
461593,
},
["Mix Noggenfogger Deluxe Convo [DNT]"] = {
461595,
},
["Pudisteis escapar"] = {
461597,
},
["Sé lo que debe hacerse"] = {
461599,
},
["Catalogador completado"] = {
461603,
461609,
461610,
461611,
465617,
465618,
465619,
465620,
},
["Kill Credit - Basalteous"] = {
461612,
},
["Batalla difícil"] = {
461639,
},
["Sanación de Naturaleza"] = {
461703,
},
["(DNT) Summon Jazz Mokkitz"] = {
461732,
},
["[DNT] Despawn Enzo"] = {
461745,
},
["Varita ametralladora"] = {
461757,
461759,
461774,
},
["Lanzagranadas goblin de propulsión a cohete"] = {
461780,
461790,
461792,
461793,
1216038,
1216039,
1216040,
},
["Jump! (DNT)"] = {
461786,
},
["Reacción letal"] = {
461788,
},
["[DNT][DNT] Fear Face Aura"] = {
461794,
},
["[DNT][DNT] Mad Face Aura"] = {
461795,
},
["Glifo de terror"] = {
461799,
461831,
461834,
461846,
},
["¡Encogido!"] = {
461800,
463881,
466065,
1249009,
},
["[DNT][DNT] Detect Mad Face Aura"] = {
461802,
},
["[DNT][DNT] Detect Fear Face Aura"] = {
461803,
},
["[DNT][DNT] Need Item Aura"] = {
461804,
},
["[DNT][DNT] Detect Need Item Aura"] = {
461806,
},
["(DNT) Instakill T0"] = {
461811,
},
["Enviando señales"] = {
461816,
},
["Administrar elixir de lujo de Tragonublo"] = {
461823,
},
["Comprobación de bomba de telaraña"] = {
461832,
},
["(DNT) De-Summon QG Jazz"] = {
461835,
},
["[DNT] Whispers of Xal'atath"] = {
461837,
},
["Aturdimiento de fase"] = {
461838,
464121,
},
["Trigger Stun [DNT]"] = {
461840,
},
["[DNT]Xal'atath Keystone Start"] = {
461847,
},
["Actividad semanal"] = {
461848,
1239744,
},
["Traición de Xal'atath"] = {
461852,
},
["Trato de Xal'atath"] = {
461870,
},
["[DNT] Summon Ooze"] = {
461871,
},
["Transfusión supurante"] = {
461876,
},
["¡Disparar flecha!"] = {
461883,
461912,
},
["Controlar balista"] = {
461887,
},
["[DNT] Quest Complete"] = {
461889,
469857,
469858,
469859,
1239296,
1239298,
1239299,
1239301,
1239477,
1246448,
1248018,
1248671,
1248768,
1266009,
1277213,
1277217,
1277542,
1284594,
},
["Forjando un Pacto"] = {
461898,
},
["Credit Validation [DNT]"] = {
461901,
462651,
},
["Ensombreciendo"] = {
461908,
},
["[DNT]Xal'atath Timer Failed"] = {
461909,
},
["Pedir flecha cáustica"] = {
461915,
},
["Trato de Xal'atath: Ascendiente"] = {
461916,
461918,
461930,
461935,
461936,
1272893,
},
["[DNT]Xal'Atath Dissolve In"] = {
461952,
461987,
},
["Pedir flecha de esquirla helada"] = {
461954,
},
["Pedir flecha con púas"] = {
461955,
},
["Flecha cáustica"] = {
461963,
461964,
462002,
462024,
471178,
},
["[DNT] 11.0 Raid - Sound Squisher"] = {
461965,
471295,
},
["Disfrazado adecuadamente"] = {
461967,
},
["Cancelar Desvanecerse + Materializarse (Hasta que se cancele)"] = {
461969,
},
["[DNT]Xal'Atath Dissolve Out"] = {
461979,
461988,
},
["Contrato de banda guerrera"] = {
461991,
},
["[DNT] Hardhead Mole Defeated Cosmetic"] = {
461995,
},
["[DNT][DNT] You've Got Mail Aura"] = {
461996,
},
["[DNT][DNT] Detect You've Got Mail Aura"] = {
461997,
},
["[DNT] Jetpack Flames"] = {
462000,
},
["Chispa de los legados"] = {
462005,
},
["Flecha de esquirla helada"] = {
462006,
462016,
462025,
471179,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Flecha con púas"] = {
462017,
462018,
462026,
471180,
},
["(DNT) Weaken Enemy Spell Override"] = {
462019,
},
["Susurro de Azj-Kahet"] = {
462028,
462029,
},
["Trampa implosiva"] = {
462031,
462032,
462033,
},
["Mazmorra"] = {
462046,
1242420,
},
["Cosmetic Zaps [DNT]"] = {
462047,
},
["Guijarro Marea oscura"] = {
462051,
462060,
},
["Roca feliz"] = {
462052,
},
["Kill Credit: Queen Ansurek"] = {
462054,
},
["Vela de chispasol"] = {
462056,
462057,
},
["Vela de pirobicho"] = {
462120,
462124,
},
["Cultivo de micoflor burbujeante"] = {
462121,
},
["Polvo de pétalo"] = {
462122,
},
["Luz sofocada"] = {
462129,
},
["Canalizar arrodillarse"] = {
462133,
},
["Mapa de exploración de las Islas Dragón"] = {
462136,
},
["Despachar (Golpe de gracia)"] = {
462140,
462239,
462240,
},
["Cebo de lampíridos"] = {
462145,
},
["Reflujo de energía"] = {
462147,
},
["Afinación de movimiento"] = {
462152,
},
["Usar piedra de salud"] = {
462156,
},
["Grant Healthstone [DNT]"] = {
462157,
},
["Apariencia terrible"] = {
462158,
462159,
},
["Roca embarrada"] = {
462169,
},
["Invocar ordenado"] = {
462170,
},
["[DNT] Cover Summon Ordained"] = {
462171,
},
["Mejor amigo"] = {
462172,
462173,
},
["Comida y bebida"] = {
462177,
},
["Especial de sushi suculento"] = {
462211,
},
["Festín del día divino suculento"] = {
462212,
},
["Festín de la mascarada de medianoche suculento"] = {
462213,
},
["Llama de las Sombras ardiente"] = {
462216,
462219,
462220,
},
["[DNT][DNT] Happy Face Aura"] = {
462217,
},
["[DNT][DNT] Detect Happy Face Aura"] = {
462218,
},
["Babas corrosivas"] = {
462231,
462232,
462233,
1217633,
1228198,
1240565,
1240566,
1240567,
},
["Eviscerar (Golpe de gracia)"] = {
462241,
462242,
462243,
462244,
462247,
462248,
},
["Llevar flecha cáustica"] = {
462269,
},
["Llevando una flecha de esquirla helada"] = {
462270,
},
["Llevando una flecha con púas"] = {
462271,
},
["[DNT] Gun"] = {
462284,
},
["Corpse Phase Viewer Aura [DNT]"] = {
462288,
},
["Corpse Phase Enabler Aura [DNT]"] = {
462290,
},
["[DNT][DNT] Needs Information Aura"] = {
462291,
},
["[DNT][DNT] Detect Needs Information Aura"] = {
462292,
},
["Trigger Phase Trap"] = {
462296,
462297,
462298,
462304,
},
["Reflejos exactos de Kalecgos"] = {
462300,
},
["[DNT]Place Retainer - Dog"] = {
462301,
},
["[DNT][DNT] 95.0 - Housing - Summon Dog Aura (RPS)"] = {
462303,
},
["La Dimensión Insólita"] = {
462306,
},
["Buscando supervivientes"] = {
462313,
},
["Arachnophobia Confirmation [DNT]"] = {
462315,
},
["Cristalización ígnea"] = {
462320,
462326,
462328,
462329,
462330,
},
["Reflujo leve"] = {
462336,
},
["Flujo leve"] = {
462338,
},
["[DNT] Finale Client Scene - will watch cutscene kill credit"] = {
462339,
},
["Aro de Cyrce"] = {
462342,
468666,
1215495,
1281243,
},
["Ambush! (DNT)"] = {
462343,
},
["Magma viviente"] = {
462346,
462348,
469762,
469764,
},
["Bomba y cadena"] = {
462347,
462436,
462437,
462451,
},
["Otorgar caldera de cristal forjado"] = {
462350,
},
["Magma arrollador"] = {
462351,
462352,
},
["Resistencia elemental"] = {
462368,
462568,
},
["Trampa de fase"] = {
462382,
1246577,
1246724,
},
["Recogida de galas de Nerub'ar"] = {
462389,
462390,
},
["[DNT] Kill Credit - Progress Bar"] = {
462406,
464959,
465103,
465257,
},
["Poción para comprender a las ratas."] = {
462407,
},
["Runas ancestrales"] = {
462413,
462414,
462417,
},
["[DNT] Thoughtful Pursuits - Give Crystal Ocular Lenses"] = {
462420,
},
["[DNT]Q01 Proxy Convo"] = {
462421,
},
["[DNT]Q01 Accept Convo & Event Push"] = {
462427,
},
["[DNT] Gain Renown Rank"] = {
462431,
},
["Seahorn Credit [DNT]"] = {
462432,
462433,
},
["Primer ascendiente"] = {
462440,
},
["Cofre de suministros de las Ratas de Pantoque"] = {
462442,
},
["Preeminencia"] = {
462443,
},
["[DNT] Cancel Prismatic Codex"] = {
462444,
},
["[DNT] Thoughtful Pursuits - Give Thought Calculating Apparatus"] = {
462446,
},
["[DNT]Despawn self"] = {
462447,
},
["[DNT] Thoughtful Pursuits - Give Downy Helmet Liner"] = {
462448,
},
["RestartQuest [DNT]"] = {
462452,
},
["Resguardo reactivo"] = {
462454,
462477,
462479,
},
["[DNT] Earthen Metal Bar Cosmetic Aura"] = {
462456,
},
["[DNT]Q04 Copters Destroyed"] = {
462458,
},
["Emprendedores S. A."] = {
462465,
464720,
},
["[DNT] General - Level 5 Unlock"] = {
462466,
},
["[DNT] General - Level 6 Unlock"] = {
462468,
},
["[DNT] General - Level 7 Unlock"] = {
462470,
},
["[DNT] General - Level 8 Unlock"] = {
462471,
},
["[DNT] Vizier - Level 5 Unlock"] = {
462473,
},
["[DNT] Vizier - Level 6 Unlock"] = {
462474,
},
["[DNT] Vizier - Level 7 Unlock"] = {
462475,
},
["[DNT] Vizier - Level 8 Unlock"] = {
462476,
},
["Benatauk Zone [DNT]"] = {
462483,
},
["Nerubian Flyers Scene Static (DNT)"] = {
462487,
},
["[DNT] Weaver - Level 5 Unlock"] = {
462490,
},
["[DNT] Weaver - Level 6 Unlock"] = {
462491,
},
["[DNT] Weaver - Level 7 Unlock"] = {
462492,
},
["[DNT] Weaver - Level 8 Unlock"] = {
462493,
},
["[DNT] Ready to Interact"] = {
462496,
},
["Regalo rubí"] = {
462499,
},
["Energía de hierro imbuido"] = {
462500,
},
["[DNT] Summon Inventor"] = {
462502,
},
["[DNT] Maintain Summon Inventor"] = {
462503,
},
["[DNT] Cancel Summon Inventor"] = {
462507,
},
["Plegaria oscura"] = {
462508,
462510,
462511,
462640,
462663,
464291,
472235,
},
["[DNT][DNT] Hearts"] = {
462512,
},
["Aullido de la manada"] = {
462515,
471876,
471877,
471878,
472324,
472325,
},
["Cancel Rats Transform [DNT]"] = {
462524,
},
["Citrino de la reina guerrera rugidora"] = {
462526,
462964,
469397,
},
["Citrino de leviatán del fondo marino"] = {
462527,
462963,
468990,
},
["Citrino de capitán legendario"] = {
462528,
462962,
},
["Citrino santificado de marinero"] = {
462530,
462960,
},
["Citrino bárdico de lobo de mar"] = {
462531,
462959,
},
["Citrino de estancamiento tormentoso"] = {
462532,
462958,
468422,
},
["Citrino con runas de Vientocantor"] = {
462534,
465963,
},
["Citrino con runas de Moraprofundidades"] = {
462535,
465962,
},
["Citrino con runas de invocatormentas"] = {
462536,
465961,
},
["Citrino de sobrestante submarino"] = {
462538,
462953,
},
["Citrino de marinero de borrasca"] = {
462539,
462952,
},
["Citrino chisporroteante de señor del trueno"] = {
462540,
462951,
},
["Sin desaparición en combate"] = {
462544,
},
["[DNT] Can Start Q05 Conversation"] = {
462550,
},
["Flechas cáusticas"] = {
462551,
},
["[DNT] Start Q05 Conversation"] = {
462557,
},
["11.1 - LS03 - Ping Humphrey for Rat Transform Conv [DNT]"] = {
462559,
},
["[DNT] Dummy Visual"] = {
462561,
},
["Radiactividad cósmica"] = {
462564,
462566,
462567,
},
["[DNT] High Hollows NPC Convo Proximity"] = {
462571,
},
["Portal a Tierras Altas Crepusculares"] = {
462573,
},
["11.1 - LS03 - Ping Alley Rat for Gossip Response [DNT]"] = {
462574,
},
["[DNT]Q06 Proxy Convo"] = {
462575,
},
["Gafas aracnofílicas"] = {
462576,
},
["Agua blanca"] = {
462587,
},
["Modificar escala +80%"] = {
462591,
},
["Modificar escala +60%"] = {
462592,
},
["Novato Minaoro"] = {
462595,
},
["[DNT] In RP Combat"] = {
462597,
},
["Breakable WA2HIdle"] = {
462601,
},
["Modificar escala +20%"] = {
462602,
},
["[DNT] Arena Leash Trigger"] = {
462604,
},
["11.1 - LS03 - Ping Objective Rat for Quest Complete [DNT]"] = {
462606,
},
["Flechas con púas"] = {
462607,
},
["Flechas de esquirla helada"] = {
462608,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["¡Aquí, pececito!"] = {
462612,
},
["Puede cargar balista"] = {
462613,
},
["Signal Flare Cosmetic"] = {
462616,
},
["Perdiendo la cabeza"] = {
462617,
},
["Portal a Lunargenta"] = {
462618,
1234255,
1258128,
1262778,
1278017,
1286187,
},
["Olfateando"] = {
462622,
462677,
462678,
463026,
463027,
463028,
463029,
463030,
463031,
463032,
463033,
463034,
463035,
463036,
463037,
463038,
463039,
},
["Buscando dentro del portal"] = {
462625,
462731,
},
["Reduce Size - Cosmetic - Kevin Is Hungry"] = {
462626,
},
["RP Chat Bubble on Moira (MMD)"] = {
462629,
},
["Brocheta de perrito caliente"] = {
462641,
},
["Rodeado de oscuridad"] = {
462642,
462646,
463441,
463443,
},
["[DNT] Arena Leash Cosmetics"] = {
462645,
},
["[DNT] Dummy Cosmetic Aura (KGR)"] = {
462648,
471261,
},
["[DNT]Shield"] = {
462662,
1279221,
},
["[DNT]Despawn Explosion"] = {
462669,
},
["Trato de Xal'atath: Ligada al Vacío"] = {
462670,
462671,
462828,
463409,
463410,
1263417,
1263419,
1263422,
1272895,
},
["Agarrón de cera"] = {
462672,
462676,
},
["Aqua Beam [DNT]"] = {
462680,
},
["Cristal del olvido"] = {
462681,
463693,
463703,
463704,
463705,
463770,
464002,
465532,
474316,
474324,
},
["Llamando a Mechita"] = {
462682,
462683,
},
["Disoriented (DNT)"] = {
462688,
},
["Explosión espontánea"] = {
462690,
462706,
},
["Comulgar con Azeroth"] = {
462694,
462702,
463302,
},
["[DNT] Applying Honey Salve - Sound"] = {
462703,
},
["Mechita apagada"] = {
462705,
},
["Filón ceroso abundante"] = {
462732,
462738,
462749,
462751,
},
["Mechita"] = {
462733,
},
["Golpes imbuidos de sangre"] = {
462735,
},
["Herida de sangre negra"] = {
462737,
},
["(DNT) Complete Objectives, Clear Portals"] = {
462740,
},
["Resguardo de impacto de trueno"] = {
462742,
462757,
462760,
},
["Enjambre de skardyn"] = {
462743,
},
["Alice Grillspark Name [DNT]"] = {
462745,
},
["Furia de frecuencia"] = {
462747,
},
["Piedra y roca"] = {
462756,
462809,
462924,
},
["Frío opresor"] = {
462762,
1258862,
},
["Tormenta de nieve ártica"] = {
462764,
462765,
462767,
},
["RP Chat Bubble on Moira (MMC)"] = {
462766,
},
["Juicio de luz abrasadora"] = {
462768,
462783,
},
["RP Chat Bubble on Magni (MDH)"] = {
462769,
},
["Haz de reconocimiento"] = {
462770,
462771,
462776,
},
["Torreta de defensa averiada"] = {
462772,
462782,
462786,
462794,
462795,
},
["Note Read Credit"] = {
462773,
},
["Leyendo..."] = {
462774,
},
["Targeting Trigger (DNT)"] = {
462775,
462777,
462789,
1232063,
},
["Aire ascendente"] = {
462791,
},
["Imbuiciones mejoradas"] = {
462796,
},
["Send Event (DNT)"] = {
462798,
1236997,
1240346,
},
["Disipar polimorfia"] = {
462801,
},
["Rechazo hacia atrás"] = {
462804,
},
["Create Kaja Can [DNT]"] = {
462805,
},
["Supremacía del visir"] = {
462806,
},
["Prodigio de la Tejedora"] = {
462810,
},
["[DNT] Quiet Suicide"] = {
462812,
1232041,
},
["[DNT] Player Detection"] = {
462819,
1217757,
},
["Baluarte del general"] = {
462821,
462823,
},
["Caparazón agrietado"] = {
462822,
1279516,
1280275,
},
["Breakable WAGuardStand 02"] = {
462825,
},
["0.x.x - Quest - Template - Uproot Interact (Copy Me) [DNT]"] = {
462829,
},
["Escudo de Señor del Fuego"] = {
462836,
},
["Cosmetic - WABound02 (With Shackles) Breakable"] = {
462837,
},
["Cosmetic - WABound01 (With Shackles) Breakable"] = {
462839,
},
["Fusión de elementos"] = {
462840,
},
["Barrera de madre de linaje"] = {
462842,
},
["Baluarte del Rey Exánime"] = {
462849,
},
["Tiro sin apuntar"] = {
462859,
},
["Unidad elemental"] = {
462866,
},
["Elementos eternos"] = {
462867,
},
["Las arcas de la reina"] = {
462874,
},
["Abandon Titan Contaiment [DNT]"] = {
462876,
},
["Invocar a Crog el Hermoso"] = {
462878,
},
["Crog el Hermoso"] = {
462880,
},
["Enredo Arcano"] = {
462884,
},
["Cemetery Override (DNT)"] = {
462886,
},
["[DNT] Arcane Dome"] = {
462888,
1273122,
},
["[DNT] Idol Active But Mounted"] = {
462889,
},
["Crear ciudadela: artefacto, Alianza"] = {
462919,
},
["Crear ciudadela: artefacto, Horda"] = {
462920,
},
["[DNT] Medpack"] = {
462930,
},
["Lanzar botiquín"] = {
462931,
},
["Aracnoforma"] = {
462934,
},
["Mantenimiento rutinario"] = {
462936,
462938,
},
["Gizmo el Puro"] = {
462942,
},
["[DNT] Area Triggers"] = {
462945,
1267071,
},
["[DNT] Run Detection"] = {
462946,
},
["Engendro de Bael'Gar"] = {
462966,
462967,
},
["Corazón de magma"] = {
462968,
463115,
463130,
463149,
},
["Elemental de tormenta primigenio inferior"] = {
462990,
},
["Elemental de fuego primigenio inferior"] = {
462991,
},
["Elemental de fuego inferior"] = {
462992,
},
["Elemental de tormenta inferior"] = {
462993,
},
["Infusión de sangre negra"] = {
462998,
},
["Veta madre cerosa"] = {
463015,
463016,
463017,
463018,
463019,
463020,
463023,
},
["Ya has recibido la recompensa normal"] = {
463021,
},
["Grrloc colosal"] = {
463025,
},
["[DNT] Maintain Summon"] = {
463040,
1300724,
1300725,
},
["Kill Credit to Party [DNT]"] = {
463046,
},
["Kill Credit to Self [DNT]"] = {
463047,
},
["Machaque bramante"] = {
463052,
},
["Granada de duroacero"] = {
463055,
},
["Carcajada sanguinaria"] = {
463058,
463061,
464996,
},
["Potenciación entrópica"] = {
463062,
},
["Leal"] = {
463070,
},
["[DNT] You've done it now"] = {
463072,
},
["Motas del alma-mundo"] = {
463076,
463089,
},
["Parrlok"] = {
463079,
},
["Carga sacudetierra"] = {
463081,
463084,
463088,
463093,
463094,
463099,
},
["[DNT] Form Bounds Trigger"] = {
463091,
},
["[DNT] Applying Elemental Salve - Sound"] = {
463097,
},
["Salva de descargas del Vacío"] = {
463104,
1239448,
1239451,
1240722,
1240735,
},
["[DNT] Find Friend"] = {
463106,
463107,
},
["Cola de lanzamiento: Reliquia de Uldum"] = {
463114,
},
["Desenmarañando"] = {
463125,
},
["Tempestad de Llama fría"] = {
463133,
},
["Meadery Transition [DNT]"] = {
463147,
},
["Gomi"] = {
463148,
},
["Cola de lanzamiento: Huevo épico de Brann"] = {
463151,
},
["Correa mordedora"] = {
463153,
},
["Excavación kaheti"] = {
463166,
},
["A flote"] = {
463167,
1217135,
},
["Dinamita para tontos III"] = {
463169,
469796,
},
["Mana Bomb Channel - Scroll  (DNT)"] = {
463172,
},
["[DNT] Artifact Fragments Found"] = {
463174,
},
["Lanzamiento de venado"] = {
463176,
},
["(DNT) Mana Bomb Puzzle Solved"] = {
463180,
},
["Rebote ígneo"] = {
463182,
463183,
},
["Bombardeo masivo"] = {
463184,
463185,
},
["[DNT] Attempt Dig"] = {
463187,
},
["[DNT] See"] = {
463188,
},
["[DNT] Dig"] = {
463189,
},
["Cola de lanzamiento: Aceite para armas antiguo"] = {
463197,
},
["Protector de la niebla"] = {
463208,
},
["Max A fx Test - Defile"] = {
463211,
},
["Botín de expedicionario"] = {
463212,
463213,
},
["Romper caparazón"] = {
463216,
463222,
},
["Tajo de ánima"] = {
463217,
},
["Puerta de viento"] = {
463225,
},
["Abandon Vehicle and Return [DNT]"] = {
463226,
},
["Cubierto de astillas"] = {
463227,
},
["Cola de lanzamiento: Arnés de batalla de Gryphadin"] = {
463234,
},
["(DNT) Kill credit: Artifacts Destroyed"] = {
463235,
},
["Resguardo de niebla"] = {
463236,
463256,
463257,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - INSIDE BAY 2. PING BACK TO VEHICLE"] = {
463237,
},
["Inside Bay - Teleport and Screen Effect [DNT]"] = {
463238,
},
["Inside Bay - Teleport to Pipe 1 [DNT]"] = {
463239,
},
["Reducción del tiempo de reutilización de la facultad principal"] = {
463240,
463241,
},
["Agitabot 9000"] = {
463242,
},
["Propulsión a vapor"] = {
463243,
463246,
},
["Friobot 9000"] = {
463251,
},
["Ayudar a Orweyna"] = {
463259,
463279,
463282,
463284,
463421,
1219529,
},
["Ayudando a Orweyna"] = {
463260,
463280,
463281,
463283,
},
["Play Video [DNT]"] = {
463263,
474079,
},
["[DNT] Reward Credit: Wave 5"] = {
463264,
},
["[DNT] Reward Credit: Wave 10"] = {
463266,
},
["[DNT] Reward Credit: Wave 15"] = {
463267,
},
["[DNT] Reward Credit: Wave 20"] = {
463268,
},
["Desbloquear Pactos"] = {
463271,
},
["Nature Cosmetic [DNT]"] = {
463277,
},
["[DNT] Terrors of Old Bronze Shader"] = {
463286,
},
["[DNT] Pre-Event Cosmetic Visuals (Boss)"] = {
463287,
},
["[DNT] Kel'Thuzad Spawn In"] = {
463288,
},
["[DNT] Chromie Cast Cosmetic"] = {
463289,
},
["[DNT] No Fall Damage"] = {
463290,
1237185,
},
["[DNT] Collect Projection"] = {
463291,
463292,
},
["[DNT] Player Choice"] = {
463296,
1225212,
},
["[DNT] Complete Quest"] = {
463305,
463306,
463309,
},
["[DNT] Weave-Rat Cache Complete"] = {
463314,
},
["Shutdown Personal Phase"] = {
463319,
},
["Orweyna Roots Spell Maintain [DNT]"] = {
463321,
463337,
},
["[DNT] Grant Talent"] = {
463326,
},
["Vitalidad dudosa"] = {
463329,
},
["Ritual de Orweyna"] = {
463333,
463340,
},
["Facultad: Crisálida tejida"] = {
463343,
},
["Rumores de ciudad"] = {
463344,
463372,
463385,
},
["Feromonas: Cuencas Altas"] = {
463345,
463386,
},
["Tesoros: Alijos de tejerratas"] = {
463346,
},
["[DNT]Cancel Orweyna Summon Aura"] = {
463347,
},
["Petición de la Tejedora"] = {
463348,
},
["La notoriedad vale la pena"] = {
463349,
463378,
463390,
},
["Objetivo de IA encontrado"] = {
463350,
},
["Sobrecarga de tempestad"] = {
463351,
},
["Beneficio de mundo: Prodigio de la Tejedora"] = {
463354,
},
["Legado de la Tejedora"] = {
463355,
},
["Montura: infrarreptador de la viuda"] = {
463358,
},
["Título: Cantaseda"] = {
463359,
},
["Hilo cortado de maestro de espías"] = {
463360,
463493,
},
["Beneficio de mundo: Tutela de la Tejedora"] = {
463361,
},
["[DNT] Create Trait Config"] = {
463363,
463566,
463567,
1278802,
1279717,
1279726,
1284177,
1291789,
},
["Poción de emociones intensas"] = {
463364,
},
["Poción de la verdad"] = {
463368,
},
["Rasha'nan"] = {
463369,
463398,
},
["Marcador de prueba"] = {
463370,
},
["Facultad: Artillería pesada"] = {
463371,
},
["Feromonas: las Madejas"] = {
463374,
},
["Tesoros: Monumentos olvidados"] = {
463375,
},
["La orden del general"] = {
463376,
},
["Beneficio de mundo: Falange del general"] = {
463377,
},
["Beneficio de mundo: Baluarte del general"] = {
463379,
},
["Convicción del general"] = {
463380,
},
["Montura: infrarreptador dinástico"] = {
463381,
},
["Título: Anub"] = {
463382,
},
["Hilo cortado de señor de la cripta"] = {
463383,
463497,
},
["Facultad: Mejunje inestable"] = {
463384,
},
["Tesoros: Excavaciones kaheti"] = {
463387,
},
["Ruego del visir"] = {
463388,
},
["Beneficio de mundo: Astucia del visir"] = {
463389,
},
["Beneficio de mundo: Supremacía del visir"] = {
463391,
},
["Determinación del visir"] = {
463392,
},
["Montura: infrarreptador de la corte real"] = {
463393,
},
["Título: Mano del Visir"] = {
463394,
},
["Hilo cortado de ejecutor"] = {
463395,
463498,
},
["[DNT] Zone Aura: Data Clean Up"] = {
463401,
468567,
1217006,
},
["Reviverrocas"] = {
463405,
463623,
463947,
474679,
1216891,
1216896,
},
["Cosmetic - Teleport - Bomb (Bigger)"] = {
463411,
},
["Mono malo"] = {
463427,
463431,
464124,
},
["[DNT] Confirmation"] = {
463450,
463451,
463452,
463453,
463454,
},
["Enrage Countdown Hidden Aura [DNT]"] = {
463456,
},
["11.1 - LS03 - Ping Alice the Rat for Non Rat Gossip Response [DNT]"] = {
463458,
},
["Cumbre de entropía"] = {
463459,
},
["Has Aura 01 - Crystal (DNT)"] = {
463460,
},
["Vulnerabilidad entrópica"] = {
463461,
},
["Cancel Aura - 01 - Crystals (DNT)"] = {
463463,
},
["Vulnerabilidad sísmica"] = {
463464,
},
["[DNT] Flag quest"] = {
463467,
},
["[DNT] Fog Cave Teleport Safety"] = {
463468,
},
["Invocar géiser de llamas"] = {
463470,
463486,
463515,
},
["Centella agonizante"] = {
463472,
},
["[DNT] Dodge"] = {
463474,
},
["Has Aura 02 - Necklace (DNT)"] = {
463476,
},
["[DNT][DNT] Remove Beans from Inventory"] = {
463477,
},
["Has Aura 03 - Notes (DNT)"] = {
463478,
},
["Cancel Aura - 02 - Necklace (DNT)"] = {
463479,
},
["Cancel Aura - 03 - Notes (DNT)"] = {
463480,
},
["Piedra de hogar de los hilos famosos"] = {
463481,
},
["Sombrero de navegante de recuerdo"] = {
463483,
},
["[DNT] Gray Exclamation"] = {
463485,
},
["Cancel Aura - All Props (DNT)"] = {
463494,
},
["Viento agostador"] = {
463495,
463501,
463505,
463644,
463977,
},
["Umbral de visión"] = {
463508,
},
["Mesa de profesión de la Guarida de la Tejedora"] = {
463509,
463510,
},
["[DNT] Button"] = {
463511,
},
["Mapa de rumores"] = {
463513,
},
["Fardo de mapas de rumores"] = {
463514,
},
["Mapa del tesoro de Pacto"] = {
463516,
},
["Fardo de mapas del tesoro"] = {
463517,
},
["[DNT] Flavor - Holding Ingot"] = {
463521,
},
["Bendición prismática"] = {
463525,
},
["Bendición rubí"] = {
463526,
463528,
},
["[DNT] Earthen Pitchfork Shoveling"] = {
463527,
},
["[DNT] Flavor - Holding Gem"] = {
463530,
},
["Flex! [DNT]"] = {
463532,
},
["¡Saca músculo!"] = {
463533,
},
["Bendición obsidiana"] = {
463534,
},
["[DNT] Inspect Gem"] = {
463535,
},
["[DNT] Incorrect"] = {
463538,
463727,
},
["[DNT] Alarm Visual"] = {
463540,
},
["Bendición esmeralda"] = {
463541,
463542,
},
["[DNT]Kordac Energy"] = {
463544,
},
["Bendición azur"] = {
463545,
},
["Interferencia Arcana"] = {
463547,
},
["1"] = {
463549,
463551,
},
["<DNT> Flag Tracking Quest"] = {
463559,
1243964,
1277864,
1277865,
1277866,
1277867,
},
["[DNT] Update Name"] = {
463575,
},
["Mostrar barra de experiencia"] = {
463583,
},
["Health Balancer [DNT]"] = {
463601,
},
["Veneno aglomerado"] = {
463602,
463603,
},
["[DNT] UI Dummy Spell"] = {
463614,
},
["Café"] = {
463616,
},
["Tesoro de la Tejedora"] = {
463619,
},
["Invocar guijarros inquietos"] = {
463630,
},
["Delete Items (DNT)"] = {
463635,
463636,
},
["Inmunidad al vapor"] = {
463637,
},
["Reanimación elemental"] = {
463642,
},
["Derriba esta estatua tan estridente"] = {
463646,
1213781,
1224128,
},
["Void Stealth [DNT]"] = {
463647,
},
["Statue Kill Credit [DNT]"] = {
463648,
},
["Dummy Ping - Current Target [DNT]"] = {
463650,
1217465,
},
["AICast - Current Target [DNT]"] = {
463651,
1217466,
},
["[DNT] Coward Trigger"] = {
463653,
},
["Summon Hot Air Balloon [DNT]"] = {
463654,
1217467,
},
["Summon Aysa [DNT]"] = {
463655,
1217488,
},
["[DNT] Flag"] = {
463656,
464263,
464264,
464265,
464266,
1269781,
1282290,
1302814,
1302828,
1302855,
},
["[DNT] Unflag"] = {
463657,
1218065,
},
["Tesoro del general"] = {
463659,
},
["Reverse Cast Ride Vehicle, Seat 2 [DNT]"] = {
463660,
1217471,
},
["[DNT]Affix Version Picker"] = {
463662,
},
["[DNT] Silithus Skybox"] = {
463666,
},
["Tesoro del visir"] = {
463668,
},
["Play Conversation (DNT)"] = {
463671,
},
["Introducir secuencia"] = {
463672,
470840,
470841,
},
["¡Que caiga!"] = {
463675,
},
["[DNT]Enemy Targeter"] = {
463687,
},
["Vehicle Ride - Dummy Ping [DNT]"] = {
463688,
1217468,
},
["Vehicle Ride - Teleport [DNT]"] = {
463689,
1217492,
},
["[DNT]Orb Summoner"] = {
463690,
},
["Detección de minas: Aparición"] = {
463696,
},
["[DNT] Treasure Found"] = {
463702,
},
["2"] = {
463707,
463716,
},
["3"] = {
463708,
463717,
},
["4"] = {
463709,
463718,
},
["5"] = {
463710,
463719,
},
["6"] = {
463711,
463720,
},
["7"] = {
463712,
463721,
},
["8"] = {
463713,
463722,
},
["9"] = {
463714,
463723,
},
["[DNT] Kill Drone"] = {
463729,
},
["(DNT) Jaina Summons Boats"] = {
463735,
},
["[DNT] RP Chat Bubble on Moira"] = {
463739,
},
["Reverse Cast Ride Vehicle, Seat 3 [DNT]"] = {
463744,
1217472,
},
["Reverse Cast Ride Vehicle, Seat 4 [DNT]"] = {
463745,
1217477,
},
["[DNT] Profession Table"] = {
463747,
463783,
463788,
463791,
463792,
463793,
463794,
463795,
},
["Gafas estrelladas"] = {
463749,
},
["[DNT] NPC Cast Cosmetic - Transform"] = {
463751,
},
["Explosión huracanada"] = {
463753,
463754,
},
["Shrink Spark Missile Cover Targeting (DNT)"] = {
463759,
},
["Shrink Spark Missile Periodic Trigger (DNT)"] = {
463761,
},
["Accept Gazlowe Quests [DNT]"] = {
463763,
},
["Turn In Both Bilgewater Quests [DNT]"] = {
463764,
},
["Paquete ejecutivo"] = {
463769,
463899,
},
["Trato de Xal'atath: Olvido"] = {
463774,
463927,
463928,
472287,
472288,
472300,
},
["Skiffrider Knockback Area [DNT]"] = {
463776,
},
["Azote de relámpago"] = {
463798,
466178,
1217918,
1217933,
},
["Descarga de electrocución"] = {
463800,
463803,
470056,
470064,
470129,
474712,
},
["(DNT) Spanner Carry Credit"] = {
463801,
},
["(DNT) Hold Down Ray Gun"] = {
463802,
},
["Invocar piedras inquietas"] = {
463807,
},
["Arms Execute FX Test"] = {
463814,
463815,
},
["Fury Execute FX Test"] = {
463816,
463818,
},
["Fury Execute Off-Hand FX Test"] = {
463817,
},
["Charco de productos químicos"] = {
463831,
464473,
464489,
},
["Salva de tambores atronadores"] = {
463840,
463900,
463909,
463910,
463912,
463913,
466224,
474322,
},
["Sobrecarga de gólem"] = {
463852,
463853,
},
["Bird Scanning [DNT]"] = {
463857,
},
["Summon Chen [DNT]"] = {
463862,
1217489,
},
["Summon Li Li [DNT]"] = {
463863,
1217490,
},
["[DNT] Construct Table"] = {
463878,
},
["[DNT] Numbers"] = {
463879,
},
["Llevando kaja'mita"] = {
463880,
},
["Sosteniendo la pistola de rayos"] = {
463882,
},
["[DNT] Anima Echo"] = {
463885,
},
["Techo desmoronándose"] = {
463891,
},
["Chispa de cortocircuito"] = {
463894,
464531,
},
["[DNT] RTC + Teleport"] = {
463902,
},
["[DNT] Summon Maru"] = {
463915,
},
["[DNT] Maintain Summon: Maru"] = {
463916,
},
["Ping Release [DNT]"] = {
463917,
465974,
},
["Electricidad persistente"] = {
463919,
463925,
473991,
},
["Generic - Scale NPC by 50%"] = {
463920,
},
["Generic - Scale NPC by 20%"] = {
463921,
},
["Probando el taladro"] = {
463922,
},
["Elección de Paseo por la historia"] = {
463923,
},
["[DNT] Quest Start"] = {
463924,
469904,
469905,
469906,
469907,
469908,
469909,
469910,
469911,
469912,
469913,
469914,
},
["Iniciar a Xal'atath"] = {
463926,
463932,
467482,
467493,
472434,
472435,
1214051,
1285470,
1285737,
1285749,
1285850,
},
["Volver junto a Cromi"] = {
463934,
463935,
463937,
463938,
472149,
},
["Feromonas astutas de Dedal"] = {
463940,
463954,
},
["[DNT] Teleport to Tirisfal"] = {
463941,
473061,
},
["Paseo por la historia"] = {
463943,
467444,
467445,
1216497,
},
["Encogido parcialmente"] = {
463950,
},
["[DNT] Orweyna Transform to Bat"] = {
463953,
},
["Pegote ígneo"] = {
463956,
463974,
},
["Boss Emote [DNT]"] = {
463959,
463982,
463985,
463986,
464491,
1213861,
1222935,
1225628,
1225866,
1233031,
1237845,
1250560,
1269332,
1271236,
1271262,
},
["Hot Dog! [DNT]"] = {
463962,
},
["Periodic Emotes [DNT]"] = {
463963,
463964,
},
["[DNT] Orweyna Transform to Normal"] = {
463969,
},
["Buuu"] = {
463976,
463978,
463979,
},
["[DNT] Teleport to Nyalotha"] = {
463980,
473065,
},
["Responder a la llamada"] = {
463984,
1232933,
1290448,
},
["[DNT] Scenario - On Added"] = {
463990,
},
["Negación repartida"] = {
463992,
464030,
},
["Paquete caído"] = {
463994,
464712,
},
["Check for Player Distance (DNT)"] = {
463998,
},
["Trigger Play Scene Delay [DNT]"] = {
464017,
1225409,
1305915,
},
["Proc Test (DNT)"] = {
464026,
},
["Observación de A.V.E.S."] = {
464032,
464039,
},
["Fungal Footpads (DNT)"] = {
464033,
},
["Análisis en curso"] = {
464034,
464042,
},
["Tiempo fragmentado"] = {
464041,
464115,
},
["Hechizo para completar Cosas de calidad"] = {
464045,
},
["Goblin Crate Hold [DNT]"] = {
464048,
},
["Delayed Convo [DNT]"] = {
464053,
464054,
},
["[DNT] Trash Pile"] = {
464058,
464842,
},
["[DNT] Correct"] = {
464061,
1219426,
},
["Puñalada de Rubenstein"] = {
464064,
},
["[DNT] Conveyor Weapon FX Test"] = {
464066,
464068,
464085,
},
["[DNT][DNT] Rep with Meerah"] = {
464067,
464069,
464070,
464071,
},
["(DNT) Throw Spanner Dummy"] = {
464072,
},
["[DNT] Conveyor Weapon Cannon FX Test"] = {
464074,
464075,
464076,
},
["[DNT][DNT] Reset Rep with Meerah"] = {
464077,
},
["(DNT) Throw Spanner Collect"] = {
464078,
},
["(DNT) Throw Bolt Dummy"] = {
464079,
},
["(DNT) Throw Bolt Collect"] = {
464080,
},
["Arrojar perrito caliente"] = {
464082,
},
["Arrojar hamburguesa"] = {
464083,
},
["<DNT> teleport"] = {
464089,
},
["Wind Tunnel Visuals"] = {
464092,
464290,
464292,
464318,
464326,
464355,
1219306,
},
["(DNT) Replace Shrunk! with Partially Shrunk"] = {
464094,
},
["Knocked Out [DNT]"] = {
464095,
},
["[DNT]Q05 Cache Proxy Convo"] = {
464096,
},
["[DNT] Lorewalking Icon"] = {
464097,
},
["Carry Target Visual (Circle + Arrow) [DNT]"] = {
464098,
},
["Burger! [DNT]"] = {
464100,
},
["[DNT] Skyriding Treasure Test (DELETE ME WHEN DONE)"] = {
464103,
},
["Ayudando a Joel Ignocohete"] = {
464104,
},
["Ayudando a Cole Ignocohete"] = {
464105,
},
["Reliquia de conexiones cristalinas"] = {
464106,
},
["<DNT> Cancel Auras"] = {
464107,
},
["Arenas de poder"] = {
464111,
464118,
},
["Portal a las Islas Dragón"] = {
464117,
464137,
},
["Contaminación acústica"] = {
464120,
465570,
465573,
465795,
1216986,
1221226,
1221236,
},
["Explosión de fauces"] = {
464140,
465114,
469452,
},
["Minaópalo al aceptar"] = {
464143,
},
["[DNT]Reinforced"] = {
464144,
},
["[DNT]Vicious Bite"] = {
464152,
},
["Maintain Summon - Aysa [DNT]"] = {
464160,
464161,
},
["Maintain Summons - Aysa and Ji [DNT]"] = {
464162,
464864,
},
["[DNT] Floating Projections Jumpad Visuals"] = {
464167,
},
["[DNT] Dissolve Test"] = {
464177,
},
["[DNT] Worldsoul Memory Score Aura"] = {
464178,
},
["[DNT] Add 3 Points to Worldsoul Memory Score"] = {
464184,
},
["Counter Block [DNT]"] = {
464186,
},
["Summon Elemental Rumble (DNT)"] = {
464187,
},
["[DNT] Add 5 Points to Worldsoul Memory Score"] = {
464190,
},
["[DNT] Add 10 Points to Worldsoul Memory Score"] = {
464193,
},
["[DNT] Targeting Functionality Test Pt1 (DELETE ME)"] = {
464195,
},
["[DNT] Worldsoul Memory Reward"] = {
464196,
},
["RP Chat Bubble on Lufsela"] = {
464197,
},
["[DNT] Add 1 Point to Worldsoul Memory Score"] = {
464201,
},
["Fardo de mapas del tesoro de Pacto"] = {
464202,
464203,
464204,
},
["[DNT]Q013 Proxy Convo"] = {
464207,
},
["[DNT] RP Chat Bubble on Dagran in Vault of Mem"] = {
464211,
},
["[DNT] RP Chat Bubble on Merrix at Coreway"] = {
464213,
},
["Kill Credit and Push ActionSet [DNT]"] = {
464215,
},
["[DNT] Clean Up Worldsoul Memory Reward"] = {
464216,
},
["Activar trampa de fase"] = {
464217,
464221,
},
["Ray Gun Explodes Knockbback (DNT)"] = {
464219,
},
["Corazón oscuro"] = {
464235,
1233494,
1233498,
1233503,
1234332,
1234339,
1234340,
1234341,
1234342,
1234439,
1235511,
1235512,
1240845,
},
["Kaja Beam [DNT]"] = {
464237,
},
["Event + Convo [DNT]"] = {
464239,
},
["Basura ardiente"] = {
464248,
464249,
},
["[DNT] Stay Awhile"] = {
464252,
1224876,
1225770,
1250233,
1286646,
},
["Taladro cohete"] = {
464261,
},
["[DNT][DNT] Rep with Roasts and Boasts"] = {
464272,
},
["Golpeado por un poste giratorio"] = {
464273,
},
["KC: Joust Target [DNT]"] = {
464276,
},
["Corcel topo"] = {
464278,
464295,
464314,
},
["Season Widget (DNT)"] = {
464281,
1283626,
1283644,
1283675,
1283685,
},
["[DNT] No Placer Facing"] = {
464283,
},
["[DNT] Teleport to BfA"] = {
464284,
466484,
466485,
473062,
473063,
},
["[DNT] Weapons Stockpile Stalker"] = {
464293,
464303,
},
["Explosión de reserva de armas"] = {
464294,
},
["Arsenal: blasones del reino"] = {
464296,
},
["[DNT] GO"] = {
464316,
},
["[DNT] RESET"] = {
464317,
},
["[DNT]Kneel and Use - 2s"] = {
464321,
},
["Pringado en la justa"] = {
464322,
},
["[DNT]Carry Barrel"] = {
464323,
},
["Carry Barrel [DNT]"] = {
464324,
1253507,
},
["[DNT]Carry Torch"] = {
464325,
},
["[DNT] Jetpack Cosmetics"] = {
464328,
},
["Frío extremo"] = {
464340,
464341,
466326,
},
["Palabra de poder: respiro"] = {
464344,
},
["Abrir portales a las Tierras de Fuego"] = {
464372,
},
["Invocar espíritu ardiente"] = {
464373,
464374,
465000,
470486,
470487,
},
["Invocar caminallamas"] = {
464377,
464378,
},
["Invocar acelerador de ignición"] = {
464380,
464381,
},
["Impacto explosivo"] = {
464382,
464918,
1215025,
1215026,
1215042,
},
["Granada de ráfaga de Fuego"] = {
464394,
467415,
},
["Clasificación electromagnética"] = {
464399,
464559,
464589,
465453,
},
["[DNT] Durability Checker"] = {
464400,
},
["Llama de guardián"] = {
464417,
},
["Highlight Aura (DNT)"] = {
464419,
},
["Aura de autoridad"] = {
464425,
464426,
1316390,
1316391,
},
["Premonition (DNT)"] = {
464432,
},
["[DNT] High Durability"] = {
464433,
},
["[DNT] Medium Durability"] = {
464434,
},
["[DNT] Low Durability"] = {
464435,
},
["Cosmetic Sleep [DNT]"] = {
464440,
1223526,
},
["Orgrimmar"] = {
464441,
470995,
},
["Oso de saludos armoniosos"] = {
464443,
},
["Pequeño montón de basura"] = {
464447,
},
["[DNT] Haulbot Helmet"] = {
464454,
},
["[DNT] Anima Echo - No Fade"] = {
464455,
},
["[DNT][DNT] Rep with Lillistrasza"] = {
464457,
},
["Feeding Insurance [DNT]"] = {
464458,
},
["[DNT] Light"] = {
464461,
464462,
464463,
464464,
464465,
1280938,
1286632,
1318299,
},
["Misil fuera de control"] = {
464471,
1216288,
},
["[DNT] Anima Echo Area"] = {
464472,
},
["Símbolo de llama"] = {
464475,
472812,
},
["Símbolo de descarga"] = {
464476,
472813,
},
["Fanfarria"] = {
464479,
468360,
},
["[DNT]Death and Decay"] = {
464481,
464503,
},
["Símbolo de moneda"] = {
464482,
472811,
},
["Llenar cinta transportadora"] = {
464483,
},
["Símbolo de bomba"] = {
464484,
472809,
},
["(DNT) Knockback Self"] = {
464490,
1216098,
},
["[DNT] Quest Accept"] = {
464492,
464622,
1223274,
1223276,
1223279,
1223340,
1223463,
1223465,
1223833,
1224024,
1237704,
1265792,
1265811,
1277419,
},
["Languidez coagulante"] = {
464502,
464510,
},
["[DNT] A Winner Is You"] = {
464511,
},
["KC: Mole-nure [DNT]"] = {
464519,
},
["[DNT] Has Rope"] = {
464520,
},
["[DNT] Statue Interact"] = {
464521,
},
["Babas drenadora"] = {
464523,
464526,
},
["KC: Polish Treasure [DNT]"] = {
464524,
},
["Confalón del general"] = {
464533,
},
["[DNT]Ping Lumberjack"] = {
464535,
},
["Catalyst Widget (DNT)"] = {
464537,
},
["Desafío a un duelo"] = {
464539,
465131,
465134,
1214484,
1214496,
1230946,
1230947,
1254103,
},
["Portal a la Isla de Mecandria"] = {
464540,
},
["DNT Beledar's Blessing"] = {
464541,
464542,
464545,
464546,
},
["Shrink Spark Missile Cover (DNT)"] = {
464543,
},
["Victoria de entrenamiento"] = {
464544,
},
["Portal a Maldraxxus"] = {
464547,
1215143,
},
["Símbolo de negación"] = {
464549,
},
["Vehicle Ride - Fade to Black [DNT]"] = {
464550,
1217491,
},
["Ray Gun Explodes Visual (DNT)"] = {
464551,
},
["Fallecimiento electrizante"] = {
464552,
},
["Scatter Items Visual Spanner (DNT)"] = {
464553,
},
["Icono de descarga"] = {
464554,
472095,
},
["Scatter Items Visual Bolts (DNT)"] = {
464556,
},
["Open Delves Page (DNT)"] = {
464557,
1281718,
1281719,
1281720,
1284068,
1295047,
},
["[DNT] Clear Hint Credit - Day 2"] = {
464562,
},
["Dominar a los muertos"] = {
464563,
464564,
464565,
464566,
464567,
464568,
464569,
},
["Tajo a los dedos del pie"] = {
464570,
},
["Dance Aura (DNT)"] = {
464578,
},
["Hobgoblin Kaja Hold [DNT]"] = {
464580,
},
["Disparo de trabuco"] = {
464581,
},
["Trituraolas goblin poco fiable"] = {
464582,
},
["Spotlight [DNT]"] = {
464583,
},
["Nube sonora"] = {
464584,
1213817,
},
["Spotlight Small [DNT]"] = {
464585,
},
["[DNT] Echoes Visible Aura"] = {
464596,
},
["[DNT] Cancel: Echoes Visible Aura"] = {
464598,
},
["[DNT]Complete Tracking Quest"] = {
464599,
},
["Carga con lanza"] = {
464600,
},
["Bomba de grog"] = {
464601,
},
["[DNT][DNT] Remove Sacks from Inventory"] = {
464602,
},
["[DNT] Take Ring"] = {
464603,
},
["[DNT] Surveying Override"] = {
464606,
465358,
},
["Cosmetic - Chef Hat [DNT]"] = {
464617,
},
["Nota emitida"] = {
464632,
},
["Incienso espiritual"] = {
464634,
},
["Lanzamiento de cuchillo"] = {
464635,
},
["Llevar bomba"] = {
464637,
},
["Toxina persistente"] = {
464643,
464646,
},
["Hidroexplosión enérgica"] = {
464647,
},
["Rodillos giratorios"] = {
464648,
464654,
464656,
464680,
464681,
464683,
464684,
464685,
464686,
464867,
465314,
465315,
465316,
465317,
465819,
465984,
1214554,
1214561,
1215918,
},
["Pausa efectista"] = {
464649,
},
["Reanudar"] = {
464652,
},
["Rodillos de llama"] = {
464660,
},
["Ídolo lleno de ira"] = {
464661,
464662,
464664,
464665,
464693,
464694,
464695,
464777,
464778,
464781,
464782,
464783,
464784,
464785,
464786,
464787,
464788,
464789,
464790,
464791,
464792,
464793,
464794,
464795,
},
["11.1 - LS03 - Q05 Ping Humphrey Quest Complete [DNT]"] = {
464663,
},
["Rodillos de descarga"] = {
464668,
},
["Rodillos de monedas"] = {
464670,
},
["Rodillos de bomba"] = {
464671,
},
["Chillido desafiante"] = {
464672,
},
["Rodillos de negación"] = {
464674,
},
["Bakar Pup Summon [DNT]"] = {
464676,
469916,
},
["Rodillos de ira"] = {
464677,
},
["Channel: Carry Potion  [DNT]"] = {
464678,
},
["Alice Note Read Credit [DNT]"] = {
464687,
},
["Carry Dog Toy [DNT]"] = {
464688,
},
["Limpieza de escolta"] = {
464691,
},
["Ficha dorada"] = {
464698,
},
["Gólems desactivados"] = {
464699,
},
["Globo aerostático"] = {
464704,
464706,
},
["Reiniciar las ruletas"] = {
464707,
},
["Escuadrón de vuelo"] = {
464708,
},
["Cabezazo brutal"] = {
464710,
},
["[DNT]Ping Danath and Faerin"] = {
464713,
},
["[DNT]Danath Walk Kill Credit"] = {
464714,
},
["Tallatriza"] = {
464721,
},
["Skedgit Flequilloceniza"] = {
464722,
},
["Ethereal Teleport Out [DNT]"] = {
464724,
},
["Afilar espinas"] = {
464739,
},
["[DNT] Crystal Fragment"] = {
464740,
},
["Iniciar las ruletas"] = {
464742,
},
["Tajo de escorbuto"] = {
464744,
},
["Despejar las ruletas"] = {
464745,
},
["Tirar de pala"] = {
464747,
468227,
468230,
},
["[DNT] Echo Trail Aura"] = {
464751,
},
["Caída lenta de Tallatriza"] = {
464752,
468262,
},
["Convocar tripulación"] = {
464753,
},
["Escuadrón - Deshabilitado"] = {
464754,
},
["Escuadrón - Habilitado"] = {
464755,
},
["Bramido torvo"] = {
464757,
},
["Compañero"] = {
464758,
464759,
},
["[DNT]Ping Danath"] = {
464760,
},
["[DNT]Aura to See Danath"] = {
464762,
},
["[DNT]Cancel Danath Aura"] = {
464763,
},
["[DNT][DNT] Destroy Small Bag and Make Beans"] = {
464764,
},
["[DNT][DNT] Destroy Medium Bag and Make Beans"] = {
464766,
},
["[DNT][DNT] Destroy Large Bag and Make Beans"] = {
464767,
},
["Furia de las Tierras de Fuego"] = {
464769,
468304,
470493,
},
["[DNT]Ping Danath CLone"] = {
464770,
},
["Invocar anclas de portal"] = {
464771,
464812,
},
["[DNT]Ping Faerin"] = {
464774,
464832,
},
["Abrir portal a las Tierras de Fuego"] = {
464775,
},
["Reforzar arco de Cyrce"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Efecto colateral persistente"] = {
464799,
464800,
},
["Aceptar el remate"] = {
464807,
464813,
},
["Gill'el"] = {
464808,
},
["Asestar remate"] = {
464811,
464952,
464979,
468504,
468596,
},
["Vehículo de huida Minaoro"] = {
464814,
464816,
465218,
465220,
471556,
473079,
},
["[DNT] Kill and Knockback from Dest"] = {
464815,
464818,
464823,
464828,
},
["Radar de botín"] = {
464820,
},
["Target Ping [DNT]"] = {
464821,
},
["Skarmorak derrotado"] = {
464824,
},
["Gran montón de basura"] = {
464826,
466006,
},
["E.D.N.A. derrotada"] = {
464827,
},
["[DNT] Grant Quest from Gossip"] = {
464830,
},
["Gallybusto pulido"] = {
464833,
},
["Gallybusto oxidado"] = {
464834,
},
["Gallybusto dorado"] = {
464835,
},
["Gallybusto grasiento"] = {
464836,
},
["Gallybusto sangriento"] = {
464837,
},
["Root [DNT]"] = {
464838,
1239344,
1270519,
},
["Jinete de Fundisombras"] = {
464843,
464845,
1219508,
1219509,
},
["Mecaperseguidor de Fundisombras"] = {
464844,
464846,
},
["Mirar atrás"] = {
464848,
},
["Mirar hacia delante"] = {
464849,
470961,
470962,
},
["[DNT] Doomsplosive"] = {
464857,
},
["Explosivo destructor descartado"] = {
464858,
464863,
464865,
1217977,
},
["Maintain Summon - Ji [DNT]"] = {
464860,
464861,
},
["DNT Fishing Lure Dummy"] = {
464862,
},
["[DNT] Emote"] = {
464866,
1258373,
1258374,
1258375,
1258756,
1258758,
1258759,
1258760,
1258774,
1284951,
1286126,
1292329,
1292330,
1292331,
1298160,
1298162,
1298163,
1298169,
1298170,
1298171,
1298173,
1298174,
1298175,
1298178,
1298179,
1298180,
1298181,
1298186,
1298187,
1298188,
1298189,
1298190,
1298191,
1298192,
1298193,
1298194,
1298195,
1298196,
1298197,
1298198,
1298200,
1298201,
1298254,
1298255,
1298256,
1298259,
1298260,
1298275,
1298276,
1298283,
1298285,
1298286,
1298287,
1298310,
1298311,
1298316,
1298319,
1298320,
1298324,
1298342,
1298347,
1298350,
1298351,
1298352,
1298353,
1298354,
1298355,
1306442,
1306443,
1306444,
1306445,
1306446,
1315802,
1316090,
1316091,
1316095,
1316096,
1316282,
1316284,
1316285,
1316286,
1320884,
1320885,
1330342,
1330344,
1330347,
},
["Perforacorazones imbuido de sangre"] = {
464870,
464871,
},
["Bombas artificiales"] = {
464875,
},
["Goblin Drink  KajaCola [DNT]"] = {
464878,
},
["Amplificador neural"] = {
464886,
},
["Muro de telarañas"] = {
464897,
},
["Goblin Sign hold [DNT]"] = {
464899,
},
["[DNT] Grip"] = {
464914,
},
["Lantha Sombranato"] = {
464927,
},
["Golpe tenebroso"] = {
464928,
},
["Corriente potenciadora"] = {
464934,
},
["Operativo"] = {
464940,
},
["Desplazamiento cristalino"] = {
464953,
},
["[DNT] Complete Quest Nearby"] = {
464954,
},
["Implorar favor"] = {
464955,
464956,
464957,
464964,
464965,
465002,
},
["Lucas TEST Spell [DNT]"] = {
464960,
},
["[DNT] Send Event - Q02a+b Completed"] = {
464962,
},
["Corriente de miasma"] = {
464966,
},
["Write Letter Sound [DNT]"] = {
464971,
},
["Disable (DNT)"] = {
464974,
},
["[DNT] Q03 Accept"] = {
464975,
},
["Goblin hold luggage [DNT]"] = {
464976,
},
["[DNT] Burning Oil"] = {
464977,
},
["Emanación maléfica"] = {
464984,
},
["Introducir"] = {
464985,
464986,
},
["Pulso de distorsión"] = {
464990,
},
["[DNT] Goblin Hold Broom + Sweep"] = {
464994,
},
["Documentar"] = {
465001,
468209,
474054,
1221221,
1262502,
},
["Cámara de documentador"] = {
465004,
465005,
468058,
468060,
474055,
474056,
1221222,
1221223,
},
["Conversation Aura: Exclaim>Laugh/Yes/No [DNT]"] = {
465008,
},
["Mirada explosiva"] = {
465009,
465010,
466491,
467868,
467870,
},
["Goblin hold luggage or sack [DNT]"] = {
465014,
},
["Goblin Hold Clipboard/notes/paper [DNT]"] = {
465020,
},
["Goblin Hold Clipboard/notes/paper + write [DNT]"] = {
465021,
},
["Rugido balbuceante"] = {
465030,
465033,
},
["[DNT] Cleaning Rubble"] = {
465034,
},
["[DNT] Rat Tricks"] = {
465037,
465038,
465039,
465040,
},
["El Creapasta"] = {
465041,
},
["[DNT] Fortune Marker - 00 - Main"] = {
465044,
},
["[DNT] Fortune Marker - 01 - Suit: Air"] = {
465045,
},
["[DNT] Fortune Marker - 01 - Suit: Fire"] = {
465046,
},
["[DNT] Fortune Marker - 01 - Suit: Frost"] = {
465047,
},
["[DNT] Fortune Marker - 01 - Suit: Earth"] = {
465048,
},
["Aggro Radius [DNT]"] = {
465049,
},
["Trato de Xal'atath: Devorar"] = {
465051,
465052,
465185,
465187,
1272896,
},
["[DNT] Generic - Devourer Beam"] = {
465053,
},
["[DNT][DNT] Boss Emote at Self"] = {
465054,
},
["Se va a enterar"] = {
465055,
465058,
},
["Restallido de magma"] = {
465065,
465067,
465068,
465321,
},
["Marca de hierro"] = {
465070,
},
["Azote de hendimiento"] = {
465071,
465102,
},
["Lluvia de magma"] = {
465072,
465073,
465074,
465329,
},
["Llamar a guardia imperial"] = {
465077,
465078,
465556,
465558,
},
["Invocar embajador del Martillo Crepuscular"] = {
465079,
465081,
465126,
},
["Invocar destructor Piroguardia"] = {
465099,
465100,
},
["[DNT] AreaTrigger Visual"] = {
465104,
465227,
1287015,
1289988,
1294031,
1294520,
},
["[DNT] Skylance"] = {
465106,
465121,
},
["[DNT] Play Soundkit"] = {
465107,
1218251,
1224519,
1232217,
1242038,
1242077,
1291334,
},
["[DNT] War Tank Intro"] = {
465109,
},
["Ping Ringleader [DNT]"] = {
465113,
},
["HobGoblin KajaCola Hold [DNT]"] = {
465115,
},
["[DNT] Remove Reliquary Seal"] = {
465116,
},
["Dar cuerda"] = {
465120,
465127,
465128,
469675,
},
["Brocheta de rata"] = {
465125,
},
["Raza aliada: terráneos"] = {
465129,
},
["Oleada abrasadora"] = {
465130,
465446,
465466,
465467,
470223,
470301,
471694,
1222312,
},
["Brocheta de rata LARGUÍSIMA"] = {
465133,
},
["Esencia de falla"] = {
465136,
465140,
1280330,
},
["[DNT] Force Player Forward"] = {
465137,
},
["Eject Say [DNT]"] = {
465138,
},
["Dead Say [DNT]"] = {
465139,
},
["[DNT] Grilling"] = {
465142,
1224606,
},
["[DNT] Anima Echo v2"] = {
465143,
},
["[DNT] Conversation Ping - Longer Delay - Longer Range"] = {
465144,
},
["Preparar putter"] = {
465523,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay -Longer Range"] = {
465145,
},
["Colocando cebo..."] = {
465148,
},
["Impacto de dispositivo reductor"] = {
465150,
470318,
1221353,
},
["11.1 - LS04 - Teleport Up from Sewer"] = {
465151,
},
["[DNT]Dummy Ping"] = {
465152,
},
["Lanzar dispositivo reductor"] = {
465153,
465154,
470319,
470320,
1221354,
1221355,
},
["Moneda y bomba"] = {
465156,
465158,
},
["Llama y bomba"] = {
465159,
465160,
},
["[DNT]Cave Stalker Trigger"] = {
465161,
},
["Warp (DNT)"] = {
465162,
465164,
},
["Bandido manco"] = {
465163,
},
["Paliza severa"] = {
465166,
465168,
465174,
465177,
465189,
465272,
},
["[DNT]Drill Captain Say Random"] = {
465169,
},
["Pistola gravitacional goblin"] = {
465170,
465171,
},
["Espectáculo virulento"] = {
465176,
469415,
469417,
469420,
469422,
},
["[DNT]Ingest Black Blood"] = {
465178,
},
["Goblin Push Cart [DNT]"] = {
465181,
},
["[DNT] Footprint Credit - South"] = {
465197,
},
["[DNT] Southern Trail Credit"] = {
465198,
},
["[DNT] Footprint Credit - North"] = {
465199,
},
["Convo Launcher [DNT]"] = {
465206,
468822,
},
["[DNT] Shahata Stealth"] = {
465208,
},
["Avatar de Ragnaros"] = {
465209,
},
["Ruego al Señor del Fuego"] = {
465210,
466332,
470598,
},
["Rescue Tenant [DNT]"] = {
465215,
},
["Goldmine's Totems [NYI]"] = {
465216,
465217,
},
["Bolas bum"] = {
465219,
1219493,
},
["Bendición valiente"] = {
465222,
},
["Diezmo de sangre"] = {
465223,
1305444,
1306199,
1306200,
1306201,
1306305,
1306317,
1306727,
},
["Ruptura vascular"] = {
465228,
},
["Gran bum sónico"] = {
465232,
},
["Brutosaurio dorado de comerciante"] = {
465235,
},
["[DNT]Accept Tour Kill Credit"] = {
465241,
},
["[DNT]Tour Credit 2"] = {
465242,
},
["[DNT]Ping Faerin Nials Danath and Brewston to Walk"] = {
465243,
},
["[DNT]Ping Brewston Faerin to Walk Tour 2"] = {
465244,
},
["Aumento de peso gravitacional"] = {
465245,
465291,
465293,
},
["Desgarro de pierna"] = {
465247,
},
["Rejuvenecimiento sanguino"] = {
465249,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
465253,
},
["Informar a Monte Gazlowe"] = {
465254,
},
["Preséntate a Pimpollo."] = {
465255,
465409,
468194,
468202,
1223616,
},
["Cimientos 1 - Aura de aparición"] = {
465256,
},
["Configurar datos"] = {
465259,
465260,
467726,
467727,
467728,
467729,
469068,
469070,
469073,
469079,
469080,
469081,
469082,
472943,
472958,
472959,
472960,
472961,
472962,
473397,
474035,
474036,
474037,
474038,
474039,
474040,
474045,
474046,
474047,
474048,
474049,
474050,
474051,
474254,
1216578,
1216579,
1216580,
1216581,
1216582,
1216583,
1216584,
1216585,
1216586,
1216587,
1219674,
1220451,
1220452,
1220453,
1220454,
1220456,
1220457,
1220459,
1220460,
1220461,
1220462,
1220463,
1220464,
1220465,
1220466,
1220471,
1220473,
1220474,
1220475,
1220476,
1220477,
1220478,
1220479,
1220480,
1221118,
1221119,
1221120,
1221121,
1221122,
1221123,
1225241,
1226447,
1235989,
1253730,
1253737,
},
["Disparo al corazón"] = {
465271,
},
["Agua de presa"] = {
465279,
468261,
468975,
},
["Buscando contrabando"] = {
465282,
},
["Objetivo de la bola"] = {
465285,
},
["[DNT] Summon Crab"] = {
465288,
},
["¡Atrápalo!"] = {
465297,
},
["[DNT] Summon Gnome"] = {
465299,
},
["[DNT] Clean-Up Bikes"] = {
465300,
},
["Mostrando sello de Brewston"] = {
465303,
},
["¡Trampa ganadora!"] = {
465309,
},
["Protección de guardaespaldas"] = {
465310,
},
["[DNT] Ping Bikers"] = {
465311,
},
["Jugando a la pelota"] = {
465312,
473391,
1217088,
},
["Calor caliente"] = {
465322,
465325,
465388,
465457,
},
["[DNT]Send Event - End of Tour Quest"] = {
465331,
},
["Maintain Summon - Mr. Crane [DNT]"] = {
465332,
465333,
},
["[DNT]Aura to See Brewston Leave"] = {
465334,
},
["[DNT]Cancel Brewston See Aura"] = {
465335,
},
["Aspiradora de ánima"] = {
465336,
465340,
1221227,
1221228,
1249897,
1249905,
},
["[DNT] Final Echoes Visible"] = {
465342,
},
["Despedida sangrienta"] = {
465343,
1310571,
},
["[DNT] Jump Up"] = {
465345,
},
["En orden"] = {
465346,
1218180,
},
["Maintain Summon - Jojo [DNT]"] = {
465348,
465349,
465350,
},
["En el punto de reaparición"] = {
465353,
},
["[DNT] Summon Earthen Barricade"] = {
465355,
},
["[DNT] Build Barricade"] = {
465356,
},
["Lectura diaria"] = {
465357,
},
["[DNT] Attune Credit"] = {
465361,
},
["[DNT] Empower Credit"] = {
465364,
},
["Boss Emerge [DNT]"] = {
465367,
},
["Maldición de langostas"] = {
465369,
465373,
466164,
466166,
466181,
},
["Granada cegadora"] = {
465371,
465372,
465375,
465378,
},
["[ph] Tank Mechanic"] = {
465381,
465382,
465428,
465442,
465454,
465493,
},
["[DNT][DNT] Create Lawn Gnome"] = {
465383,
},
["Lazo reshii"] = {
465386,
},
["Misiles de racimo"] = {
465387,
},
["[DNT] Ossirian Crystal"] = {
465390,
},
["[DNT] Jump Back 2 yd"] = {
465391,
},
["Debilidad cristalina"] = {
465392,
466087,
},
["[DNT]Cain Tubal Event"] = {
465393,
},
["[DNT]Sheryl Grantower Event"] = {
465394,
},
["[DNT]Jacob Davis Event"] = {
465395,
},
["[DNT]Lily Gilbreath Event"] = {
465396,
},
["[DNT]Luma Noss Event"] = {
465397,
},
["[DNT]Matthew Fernigold Event"] = {
465398,
},
["[DNT][DNT] Create Tea Set"] = {
465399,
},
["[DNT]Eleanor Furthson Event"] = {
465400,
},
["[DNT] Jump Forward 2 yd"] = {
465401,
},
["[DNT] Player in Boss Cave"] = {
465405,
},
["Construcción rápida"] = {
465407,
465408,
},
["Maintain G.O.L.E.M. [DNT]"] = {
465415,
465416,
},
["[DNT] Spawn Crystal"] = {
465419,
},
["[DNT] Summon Echo Surveyor"] = {
465422,
},
["[DNT] Attuning Credit"] = {
465423,
},
["[DNT] Attuning Force Demon Creator Cast"] = {
465425,
},
["Lanzar ladrillo"] = {
465426,
},
["[DNT] World Quest Cooldown Aura"] = {
465427,
},
["[DNT] High Ground Cancel"] = {
465431,
1224904,
},
["Máquinas conectadas"] = {
465432,
465474,
465482,
473182,
473186,
473187,
473195,
474667,
1215347,
1215348,
1223399,
1223402,
},
["[DNT] Pet Saver"] = {
465433,
1222084,
},
["[DNT][DNT] Added to Calendar"] = {
465435,
},
["[DNT] Jump to Chair"] = {
465436,
},
["[DNT] Q07a+b Complete Ping"] = {
465437,
},
["[DNT]Send Event - Faerin Tour Accept"] = {
465443,
},
["Armadura definitiva Mk. II"] = {
465444,
},
["[DNT]Faerin Tour Accept Phase Kill Credit"] = {
465445,
},
["[DNT]Pickpocket Pouch Kill Credit"] = {
465450,
},
["Summon Water and Earth Spirits [DNT]"] = {
465452,
},
["Shovel Proc Counter [DNT]"] = {
465458,
},
["Dando paladas de basura"] = {
465460,
465465,
},
["CHATARRA iniciada"] = {
465473,
},
["Devolviendo objeto de valor..."] = {
465475,
},
["[DNT]Cower Aura"] = {
465476,
467104,
},
["Muere el maestro de canes"] = {
465477,
},
["[DNT]Ping Alveria to Fight"] = {
465479,
466645,
},
["[DNT] Riding the Bike"] = {
465480,
},
["[DNT] Bubbles Jump"] = {
465486,
},
["Machaque de burbujas"] = {
465487,
},
["Dig through Trash [DNT]"] = {
465490,
465491,
},
["Fire Event [DNT]"] = {
465494,
465525,
465526,
},
["Energy Controller [DNT]"] = {
465498,
470046,
},
["Cámara de paparazzi"] = {
465500,
},
["Cámara de documentación"] = {
465501,
1249945,
},
["[DNT]Faerin Caught Someone"] = {
465513,
},
["[DNT]Spar"] = {
465514,
},
["[DNT]Spar 1"] = {
465515,
},
["[DNT]Moving to Danath"] = {
465516,
},
["[DNT] Echo Surveyor Location Marker"] = {
465517,
},
["Arsenal: blasones dorados del reino"] = {
465518,
},
["Putter"] = {
465519,
},
["Increment Objective [DNT]"] = {
465520,
1213283,
1213774,
1213801,
},
["Observación intensa"] = {
465524,
},
["Caja de caddie"] = {
465527,
},
["Lluvia marchitadora"] = {
465529,
465530,
465531,
},
["Lectura de cristal"] = {
465533,
466585,
466586,
},
["[DNT]Joseph Say Random"] = {
465535,
},
["<DNT> WoW Anniversary"] = {
465536,
},
["[DNT]Joseph Speak"] = {
465537,
},
["Borrar papeleo"] = {
465543,
},
["[DNT] Teleport to Safe Loc"] = {
465544,
465691,
465797,
},
["Putt"] = {
465554,
},
["Drive"] = {
465555,
},
["[DNT]Move Downstairs Kill Credit"] = {
465560,
},
["[DNT]Move Upstairs Kill Credit"] = {
465564,
},
["Contribuir a la Cuenca Estremecedora"] = {
465565,
465578,
},
["[DNT] Marty Throws Deed"] = {
465566,
},
["Goblin Eat Hot Dog [DNT]"] = {
465569,
},
["Contribuir a El Sumidero"] = {
465572,
465669,
},
["Contribuir a la Guarida Anegada"] = {
465574,
465671,
},
["Modificación de escala 30%"] = {
465575,
},
["Hoyo en uno"] = {
465577,
465579,
},
["Pago desperdigado"] = {
465580,
465583,
473362,
473363,
473364,
473365,
473374,
473375,
},
["[DNT] Intro Quest Complete"] = {
465581,
},
["Premio explosivo"] = {
465587,
465687,
465688,
465690,
},
["Goblin Drink Pineapple Tiki [DNT]"] = {
465598,
1214005,
1225304,
},
["Descarga de batería"] = {
465599,
465602,
465603,
1214538,
1216607,
1216610,
1216611,
1216612,
},
["Choque de batería"] = {
465604,
},
["¡Arrollado!"] = {
465611,
},
["Eliminación de basuras"] = {
465612,
},
["Destroy Item [DNT]"] = {
465613,
},
["Disparo apresador"] = {
465615,
1218635,
},
["Título de la celebración bronce: Montañista de las Colinas Pardas"] = {
465629,
},
["Título de la celebración bronce: Superviviente de las Tierras de la Peste"] = {
465630,
},
["[DNT]Throngus Unsheath"] = {
465632,
},
["<DNT> Daily Credit"] = {
465633,
465634,
465635,
465636,
465640,
470950,
470955,
470959,
1248217,
},
["[DNT] Dummy Cosmetic Aura - Mounted  (KGR)"] = {
465637,
},
["Flotando por ahí"] = {
465638,
},
["Joya de Blizzard"] = {
465642,
},
["Globos del aniversario"] = {
465643,
},
["Globo azul claro"] = {
465644,
},
["Globo azul oscuro"] = {
465645,
},
["Globo dorado"] = {
465646,
},
["Reproducir escena [ETS]"] = {
465656,
},
["[DNT] Trash Delivery"] = {
465662,
465728,
465731,
465732,
},
["[DNT] Dump Trash"] = {
465665,
},
["Embate de chispas"] = {
465666,
},
["[DNT] Ground Pick Up"] = {
465667,
465670,
465678,
},
["[DNT][DNT] Rep with Flynn"] = {
465673,
},
["[DNT][DNT] Rep with Lillistrasza - No Hearts"] = {
465676,
},
["[DNT][DNT] Player Has Danced for Lilli"] = {
465677,
},
["[DNT][DNT] Gifted"] = {
465679,
},
["Inspección sorpresa"] = {
465680,
465681,
465682,
},
["[DNT] Talk to Chromie"] = {
465689,
},
["Modo desafío - Desactivar afijo periódico"] = {
465692,
},
["Custodio dracthyr - Aura de aparición"] = {
465695,
},
["Dispositivo de captura"] = {
465697,
471229,
471338,
},
["Película de dracthyr"] = {
465698,
},
["Llamada del carroñero"] = {
465701,
465704,
465705,
465707,
},
["AI Brain - Riding Vehicle (DNT)"] = {
465708,
1226335,
1226336,
1226337,
},
["Dracthyr Custodian - Spawn Aura - Alliance"] = {
465709,
},
["Invocar hiena desdichada"] = {
465711,
},
["Invocar cadáver de pájaro"] = {
465712,
},
["Vataje"] = {
465713,
},
["Anillo de prueba"] = {
465714,
},
["Ráfaga aturdidora"] = {
465715,
465772,
465773,
},
["Chillido espantoso"] = {
465718,
},
["Bendición de caminar sobre el agua"] = {
465722,
},
["Canción de discordia"] = {
465723,
},
["Cadenas de tormento"] = {
465724,
},
["Rugido resistente"] = {
465740,
465749,
},
["Vertedero"] = {
465741,
465743,
},
["Explosión destructora amortiguada"] = {
465747,
},
["Picotazo brutal"] = {
465751,
},
["Embate de foca"] = {
465752,
},
["Stunner Cosmetic"] = {
465753,
},
["Dracthyr en estasis - Aura de aparición"] = {
465756,
},
["Resguardo de concha"] = {
465758,
},
["Event if Still Upstairs [DNT]"] = {
465759,
},
["¡Amaña la partida!"] = {
465761,
465769,
},
["[DNT]Fox Friends"] = {
465762,
},
["Emanaciones agostadoras"] = {
465763,
},
["Ciclo de mantenimiento"] = {
465765,
},
["Carbón nuboso"] = {
465767,
465770,
},
["[DNT] Spawn Litterlings"] = {
465768,
},
["Danza de cangrejo"] = {
465771,
},
["Anular secuencia"] = {
465776,
465777,
467183,
},
["[DNT] Sniper Cosmetic"] = {
465778,
},
["Tragaperras"] = {
465792,
466089,
466214,
466216,
466217,
466218,
},
["Mandíbulas mascadoras"] = {
465796,
},
["Completar el objetivo de retorno"] = {
465800,
},
["Veneno tramorrisco"] = {
465804,
},
["Destruir magia"] = {
465805,
},
["[PH] Hover Loop"] = {
465809,
},
["[PH] Hover Loop Cancel"] = {
465810,
},
["Ira materna"] = {
465811,
},
["[DNT] Reset Factions"] = {
465812,
},
["Ponzoña aletargante"] = {
465813,
},
["Cuchilla guadaña"] = {
465815,
},
["[DNT] Client - Dauntless Bombardment"] = {
465816,
},
["Partida intrépida"] = {
465817,
472311,
},
["Spawned (DNT)"] = {
465818,
},
["Fuego cruzado"] = {
465822,
465824,
465826,
},
["Qué caña de cañas"] = {
465823,
465825,
},
["Distorsionar sangre"] = {
465827,
465830,
467906,
467937,
},
["[DNT] Scenario - Generic Object Interact - Credit"] = {
465831,
},
["Tenacidad porcina"] = {
465832,
},
["Choque colosal"] = {
465833,
465837,
465863,
465872,
465873,
468234,
469580,
469778,
469781,
469784,
469847,
470032,
470034,
470044,
473201,
473202,
1218441,
1219076,
1220626,
1220627,
1222074,
1222076,
},
["High Priest [DNT]"] = {
465834,
465987,
},
["Summon Ingredient Quest Giver [DNT]"] = {
465838,
},
["Maintain Ingredient Quest Giver [DNT]"] = {
465839,
},
["Cangrejo malhumorado"] = {
465844,
465845,
},
["Reproducir escena [ARS]"] = {
465846,
},
["Cangrejobús"] = {
465847,
466007,
1219588,
1219627,
1219628,
},
["[DNT] Temporal Distortion"] = {
465850,
467888,
1221671,
1235851,
},
["Dummy plant attack"] = {
465852,
},
["Traje de \"Prro-Saron\""] = {
465854,
},
["Coagular sangre"] = {
465862,
465866,
465867,
469088,
469092,
},
["[DNT] Start conversation"] = {
465868,
465892,
466057,
466257,
466321,
471277,
471278,
471279,
471280,
472425,
472426,
472807,
472879,
472945,
472969,
1218070,
1238280,
1262498,
1270387,
1272379,
1272449,
1286080,
1286259,
1286262,
1286412,
1286420,
1286979,
1287001,
1287052,
1287053,
1287308,
1287313,
1287340,
1287344,
1287346,
1287400,
1287467,
1291363,
1291364,
1292906,
1322752,
},
["Cañón arathi"] = {
465869,
},
["Flema cáustica"] = {
465870,
1246621,
1246653,
},
["Event if Player drops off before accepting quest [DNT]"] = {
465877,
},
["Iniciar a los Etéreos"] = {
465880,
468532,
468534,
468535,
468536,
469036,
1214124,
},
["Rugido destructivo"] = {
465881,
},
["[DNT] Summon Beholder"] = {
465883,
},
["Llama de animador arathi"] = {
465887,
465888,
466386,
1231504,
},
["[DNT][DNT] Roasts and Boasts Contribution"] = {
465890,
},
["[DNT] Check Death Knights"] = {
465895,
},
["[DNT] Check Monks"] = {
465896,
},
["[DNT] Check Demon Hunters"] = {
465897,
},
["[DNT] Check Evokers"] = {
465898,
},
["[DNT] - Destroy Item"] = {
465899,
465900,
466037,
466038,
},
["On Dance Proc (DNT)"] = {
465902,
465903,
},
["Vendaval abrasador"] = {
465904,
466375,
466888,
467040,
467041,
469611,
472124,
1217795,
},
["[DNT] Despawn Oil and Smoke"] = {
465906,
},
["[DNT] Cosmic Void"] = {
465908,
},
["Mugre gravitacional"] = {
465917,
},
["Montonazos de bombas enormes"] = {
465938,
465952,
466029,
466148,
467373,
467374,
467934,
1223862,
1223946,
1224115,
1230353,
},
["Agarre gravitacional"] = {
465942,
465950,
465951,
465955,
465958,
466048,
466051,
},
["Corriente ascendente flameante"] = {
465954,
465956,
466556,
466559,
},
["Ascuas prendidas"] = {
465957,
467120,
472118,
472121,
},
["[DNT] Generic Large Creature Poof"] = {
465959,
},
["[DNT] Bronze Vertical Impact"] = {
465960,
},
["[DNT] Bronze Nova Low"] = {
465965,
},
["Cargar baterías"] = {
465966,
},
["[DNT] Talking Head: Scenario"] = {
465970,
472129,
472131,
472132,
472134,
472135,
472136,
472137,
472138,
472139,
472140,
472141,
472142,
472143,
472144,
472145,
1215804,
1215805,
1215808,
1215811,
1215812,
},
["Turbodescarga"] = {
465978,
465980,
465982,
466088,
466121,
1219724,
},
["Rodillos del 7 de la suerte"] = {
465983,
},
["[DNT] - Flavor 5"] = {
465988,
},
["Ecológico"] = {
465989,
466763,
1214248,
1215326,
1223339,
},
["[DNT] - Flavor 6"] = {
465991,
},
["[DNT] Teleport to Netherstorm"] = {
465993,
},
["[DNT] Scrubbing"] = {
465995,
},
["[DNT] Fixate Enabled"] = {
465997,
},
["Rugidor acorazado carmesí"] = {
465999,
},
["Zampador de Fundisombras"] = {
466000,
},
["Aplastahuesos de Aguasnegras"] = {
466001,
},
["Rugidor acorazado violeta"] = {
466002,
},
["[DNT] Trigger Radius"] = {
466008,
},
["Flarendo el Furioso"] = {
466011,
},
["Casquillo de tambor atronador"] = {
466012,
},
["Cohete para envíos ocre"] = {
466013,
},
["Suministrador de Bonvapor"] = {
466014,
},
["Especial de Suprarrayador"] = {
466016,
},
["Investigador de innovaciones"] = {
466017,
},
["Demoledor Fundisombras"] = {
466018,
},
["Trituradora de Aguasnegras deluxe Mk. 2"] = {
466019,
},
["C.H.A.T.A.R.R.A.dor goblin personalizado"] = {
466020,
},
["Trituradora goblin violeta"] = {
466021,
},
["Coordinador de Ventura y Cía."] = {
466022,
},
["Defensor de recursos"] = {
466023,
},
["Bombardero de Pantoque"] = {
466024,
},
["Manipulador de márgenes"] = {
466025,
},
["Máquina voladora de muchimillonario goblin saqueada"] = {
466026,
},
["Ojo espía de Fundisombras"] = {
466027,
},
["Máquina voladora verde y malvada"] = {
466028,
},
["[DNT] Idol Disabled"] = {
466032,
},
["[DNT] Torch Disabled"] = {
466033,
},
["[DNT] Cap Disabled"] = {
466034,
},
["Respetando el teatro"] = {
466035,
},
["Aliento de perro no-muerto"] = {
466043,
},
["Fuego de cadáver"] = {
466044,
466045,
},
["Concentrar oleada"] = {
466050,
},
["Brann Barbabronce"] = {
466052,
},
["Robot"] = {
466053,
},
["Void Excursion [DNT]"] = {
466055,
},
["Cambio gravitacional"] = {
466056,
},
["Invocar cristal del Vacío"] = {
466059,
},
["Ráfaga de fuego mortal"] = {
466060,
},
["Pistola de fuego extrema"] = {
466067,
466068,
466069,
471703,
},
["Sombrero de baba"] = {
466070,
},
["Invocar fragmentos del Vacío"] = {
466074,
},
["name :D"] = {
466082,
},
["On Combat Proc (DNT)"] = {
466085,
466090,
466092,
1284750,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Play with Dog (Hufton)"] = {
466099,
},
["Carga de almizclo"] = {
466101,
466102,
},
["Destrozar armadura"] = {
466107,
},
["Petardillo"] = {
466110,
466112,
466119,
466180,
},
["Defensa de ficha roja"] = {
466114,
466162,
466163,
466184,
466281,
466292,
466360,
466363,
466399,
466439,
466450,
466458,
466461,
466478,
},
["Llevando envío"] = {
466115,
466567,
},
["[DNT] Lightning Floor Visuals"] = {
466120,
1225007,
},
["AI Brains - UseStanding Breakable (DNT)"] = {
466125,
},
["[DNT] Invisible Walls Visuals"] = {
466127,
},
["[DNT]Taskmaster Captain Say Random"] = {
466130,
},
["On Quest Accept - Outcast Hizfran"] = {
466131,
466318,
},
["Trotón de explorador de profundidades"] = {
466133,
},
["[DNT] Summon Mishi"] = {
466135,
466267,
466268,
466274,
466275,
466510,
466512,
471376,
471561,
472871,
472872,
1213888,
1213889,
1222138,
1222139,
1222171,
1222172,
1238131,
1239771,
1239772,
1240186,
1240209,
1258272,
1258274,
1292881,
1292883,
1293409,
1293410,
},
["Hacerle una pregunta al eremita Cho"] = {
466138,
},
["Murciélago vil de Gladiador preciado"] = {
466144,
},
["Electroanguila sañosa"] = {
466145,
466146,
},
["Tremenda tromba de bombas"] = {
466151,
1218546,
1218550,
1218554,
1218556,
},
["Bumbabum de acción retardada"] = {
466153,
},
["Quemaduras de explosión"] = {
466154,
},
["Bolsa de zapador"] = {
466155,
466158,
},
["[DNT] Spawn Crystal With Delay"] = {
466157,
},
["[DNT] Check Crystals"] = {
466159,
},
["Energía cristalina residual"] = {
466160,
},
["Torpedo de fogueo"] = {
466165,
466185,
466204,
466248,
466251,
468190,
468200,
},
["Defensa de ficha azul"] = {
466167,
466168,
466174,
466205,
466284,
466285,
466288,
},
["Defensa de ficha dorada"] = {
466170,
466171,
466176,
466209,
466238,
},
["Defensa de ficha morada"] = {
466172,
466173,
466175,
466207,
466278,
466280,
},
["Azulón"] = {
466179,
},
["Maldición hirviente"] = {
466182,
466186,
466187,
466191,
},
["Puñetazo de trueno"] = {
466188,
466189,
466190,
466197,
},
["FX - Test - ScreenEffect - Brennan"] = {
466192,
},
["AI Brains - Sit Breakable (DNT)"] = {
466194,
},
["Kill Credit - Priest Ritual"] = {
466198,
474705,
474707,
},
["AI Brains - Eat  Breakable (DNT)"] = {
466201,
},
["AI Brains - Kneel - Breakable (DNT)"] = {
466202,
},
["AI Brains - Talk - Breakable (DNT)"] = {
466206,
},
["AI Brains - Idle - Breakable (DNT)"] = {
466208,
1284803,
1284809,
},
["AI Brains - Kneel + UseStanding Breakable (DNT)"] = {
466210,
},
["Canalizando esencia del Vacío."] = {
466212,
},
["AI Brains - WALean Breakable (DNT)"] = {
466213,
},
["AI Brains - Read Breakable (DNT)"] = {
466215,
},
["[DNT] Jump to hiding spot"] = {
466221,
},
["AI Brains - Fishing Breakable (DNT)"] = {
466222,
},
["Jugando a bola bum"] = {
466225,
},
["Choice Menu [DNT]"] = {
466226,
},
["Bandera de agujero"] = {
466231,
},
["Clear All [DNT]"] = {
466232,
1230199,
},
["Transferencia de cable"] = {
466235,
1218418,
1218419,
},
["[DNT] Cast on Player - Jump and Hide"] = {
466237,
},
["Recogida de basura"] = {
466239,
466244,
470445,
470446,
},
["Gris"] = {
466241,
},
["Detonación enfocada"] = {
466246,
1217291,
},
["[DNT][DNT] Daily Hint Timeout"] = {
466250,
},
["[DNT][DNT] Daily Hint"] = {
466253,
},
["Rechazar 499"] = {
466260,
},
["Bombas Hierro Negro"] = {
466265,
},
["[DNT][DNT] Rain"] = {
466271,
},
["[DNT] Teleport to Vol'dun"] = {
466287,
466289,
},
["Drive explosivo"] = {
466290,
},
["[DNT] Rollable Garbage"] = {
466295,
466300,
},
["Garra cargada"] = {
466296,
466298,
},
["[DNT] More Rubbish"] = {
466297,
},
["[DNT] Teleport to Crucible of Storms"] = {
466301,
473064,
},
["Learn Warband Map to Everywhere All At Once (DNT)"] = {
466302,
466304,
},
["Zapbolt Visual 50% Alpha [DNT]"] = {
466305,
},
["[DNT] Avoidance Warning"] = {
466306,
},
["[DNT]Barrel of Tar Kill Credit"] = {
466309,
},
["Move Spot 01  (DNT)"] = {
466310,
},
["[DNT] Dormant"] = {
466315,
469698,
},
["[DNT] Show teleport option"] = {
466320,
},
["[DNT] Summon and sit in bench vehicle"] = {
466322,
466323,
1258858,
1258860,
},
["[DNT] Summon Bench"] = {
466324,
1239703,
1248059,
1289549,
},
["Volver a la historia"] = {
466325,
},
["Cerradura electrificada"] = {
466327,
1222872,
1222876,
1222877,
1222878,
},
["Cohetes acelerados"] = {
466338,
},
["Botes de dispersión"] = {
466340,
466345,
466419,
471603,
1213156,
},
["Botes explosivos"] = {
466341,
466344,
466489,
466577,
},
["Botes tic-tac"] = {
466342,
466578,
466580,
466581,
1223680,
1229328,
},
["Line Is Open (DNT)"] = {
466346,
},
["[DNT][DNT] Cosmetic - Hold Drink"] = {
466347,
},
["Move Spot 02  (DNT)"] = {
466348,
},
["Move Spot 03  (DNT)"] = {
466349,
},
["Move Spot 04  (DNT)"] = {
466350,
},
["Move Spot 05  (DNT)"] = {
466351,
},
["Presencia radiante"] = {
466352,
},
["Ping Line Owner (DNT)"] = {
466353,
},
["(DNT) Talk to Jazz Kill Credit"] = {
466358,
},
["Rocket Line Trigger"] = {
466359,
},
["[DNT] Idle"] = {
466361,
},
["Momento crepuscular"] = {
466371,
},
["Mandamás"] = {
466376,
466679,
468927,
471055,
1215785,
1218994,
1221858,
1222407,
},
["Moxie"] = {
466377,
466385,
},
["Tomar el control"] = {
466378,
466433,
},
["Piedra volcánica"] = {
466382,
470646,
470661,
470662,
470663,
470664,
470666,
},
["Arrived in Line (DNT)"] = {
466383,
},
["Portal a K'aresh"] = {
466384,
},
["[DNT] Big Wind"] = {
466389,
},
["[DNT]Crash Lightning"] = {
466392,
},
["[UNUSED] Fire Laser"] = {
466397,
},
["Bien alimentado e inspirado"] = {
466400,
},
["[DNT] Soul"] = {
466401,
},
["[DNT]Faerin Summon 1"] = {
466402,
},
["[DNT] Maw 1"] = {
466403,
},
["[DNT]Faerin Tour 1 Maintain Summons"] = {
466404,
},
["[DNT] Maw 2"] = {
466405,
},
["Move Spot 06  (DNT)"] = {
466406,
},
["[DNT]Cancel Faerin Summon 1"] = {
466407,
},
["Move Spot 07  (DNT)"] = {
466408,
},
["[DNT] Item"] = {
466409,
},
["Move Spot 08 (DNT)"] = {
466410,
},
["Move Spot 09 (DNT)"] = {
466412,
},
["Move Spot 10 (DNT)"] = {
466413,
},
["[DNT] Success"] = {
466414,
1266956,
1266958,
},
["[DNT] Spirit Satisfied"] = {
466415,
},
["Estasis efímera"] = {
466417,
466466,
},
["Line Advertisement (DNT)"] = {
466418,
466426,
},
["Cohete inestable"] = {
466423,
466481,
},
["Line Holder (DNT)"] = {
466424,
},
["Hotel Line Trigger"] = {
466425,
},
["[DNT] Clear Cooldowns"] = {
466428,
},
["Mordedura de sangre negra"] = {
466432,
},
["Cerradura recableada"] = {
466441,
1222871,
1222873,
1222874,
1222875,
},
["Mandamás: Mug"] = {
466459,
},
["Mandamás: Zee"] = {
466460,
},
["[DNT] Xal'aport"] = {
466463,
466465,
},
["Mochila cohete inestable"] = {
466464,
},
["Botas de escarcha fragmentada"] = {
466470,
466476,
1221079,
1223236,
1232971,
},
["[DNT]Brewston Area Trigger Kill Credit"] = {
466474,
},
["Lanza de escarcha fragmentada"] = {
466477,
466480,
1224674,
},
["[DNT]Ping Faerin when Meeting Brewston"] = {
466479,
},
["Ethereal Ghost Vis [DNT]"] = {
466482,
},
["[DNT]Bag of Parcels Spawntracking Credit"] = {
466483,
},
["[DNT] Cosmetic - Fire Wings, Small"] = {
466487,
466488,
},
["[Do not Use][DNT]Spinning Strike"] = {
466490,
466547,
466561,
466568,
466569,
466570,
466616,
468154,
},
["Mano de magma"] = {
466492,
466493,
},
["Frío de hidra"] = {
466495,
},
["[ph] Detonate Bomb"] = {
466497,
},
["Palabra de las Sombras: némesis"] = {
466502,
466504,
470604,
},
["Desfibriladores"] = {
466506,
},
["Detonar bomba de Fuego"] = {
466507,
},
["Pistola de dedo de furia de tormenta"] = {
466508,
466509,
467253,
470245,
1221302,
1223254,
1225931,
1225933,
},
["Nube de furia de tormenta"] = {
466515,
466516,
466517,
468052,
471023,
471031,
},
["Nudillos de oro fundido"] = {
466518,
466519,
467201,
},
["[DNT] Teleport to Drustvar"] = {
466522,
466523,
1238159,
1238160,
},
["Placa metálica"] = {
466524,
},
["Darle bombo a la banda"] = {
466527,
466534,
1218082,
1218083,
},
["Campeón inspirado"] = {
466529,
},
["Cohete guiado goblin"] = {
466532,
467379,
467380,
467381,
467418,
468817,
1216188,
},
["Minas reptadoras inestables"] = {
466536,
466537,
466538,
466539,
466540,
466541,
466573,
466597,
469061,
469062,
472061,
472339,
472446,
472458,
},
["[DNT]Speak With Citizen"] = {
466543,
},
["Ping Golem - Deliver Crates [DNT]"] = {
466548,
},
["[DNT]Guardian Faerin Leaves"] = {
466551,
},
["AI Brains - Rude (DNT)"] = {
466553,
},
["Soy un gnomo"] = {
466554,
},
["Cleanup After Cutscene FWO [DNT]"] = {
466557,
},
["[Do not Use][DNT]PH.Donut Shaped"] = {
466563,
},
["Ping Golem - Pick Up Crates [DNT]"] = {
466564,
},
["Agitar brazos"] = {
466566,
},
["Ping Golem - Open Slime Valve [DNT]"] = {
466572,
},
["Desastrito"] = {
466575,
},
["Mini Kazzak"] = {
466576,
},
["[DNT] Check for Tichs"] = {
466582,
},
["Reset Phase + Teleport out of Vault [DNT]"] = {
466584,
},
["[DNT][DNT] Cloudy"] = {
466587,
},
["Proyectil eléctrico"] = {
466588,
},
["Eliminación de artillería explosiva"] = {
466590,
466591,
466592,
},
["[DNT] All Complete"] = {
466598,
},
["Láser del Vacío"] = {
466602,
},
["[ph] Void Triple Laser Line"] = {
466605,
},
["Activando..."] = {
466614,
466894,
466912,
},
["Blindaje protector"] = {
466615,
471500,
},
["[DNT]Ping Mage to Open Portal"] = {
466617,
},
["Teletransporte a las Tierras Altas de Arathi"] = {
466618,
1260320,
},
["KCtP: Creating Portal [DNT]"] = {
466621,
},
["Worldsoul Memory Dismount [DNT]"] = {
466623,
},
["Combustible de la trituradora"] = {
466628,
466644,
466649,
},
["[DNT][Do not use]Wreckless Leap"] = {
466633,
466664,
1216863,
1216864,
1216865,
1216866,
},
["[DNT] Ping Cho"] = {
466635,
468385,
468386,
472966,
},
["[DNT]Geyarah Wall Walk"] = {
466636,
},
["[DNT]Geyarah Walk Kill Credit"] = {
466637,
},
["Test Aura"] = {
466639,
1236549,
1270729,
1270730,
},
["[DNT]Faerin Summon 2"] = {
466641,
},
["[DNT]Faerin Tour 2 Maintain Summons"] = {
466642,
},
["[DNT]Cancel Faerin Summon 2"] = {
466643,
},
["Silbato del foso de Vexie"] = {
466646,
},
["RP Chat Bubble on Arathi Crafter"] = {
466648,
},
["Teletransporte: Tanaris"] = {
466651,
},
["Fosobot Engranajo"] = {
466652,
},
["Poco combustible"] = {
466654,
},
["Sin combustible"] = {
466656,
},
["Tromba de cohetes del vacío"] = {
466657,
466659,
466660,
466661,
},
["[Do not Use][DNT]PH.Cone"] = {
466667,
466702,
466714,
467733,
469669,
},
["Chatarrador 9001"] = {
466671,
},
["Vórtice de Chatarrador"] = {
466673,
},
["Portal al Valle Canto Tormenta"] = {
466678,
},
["Castillo de naipes"] = {
466680,
466681,
},
["Tiempos de carrera: Esprint fulminante"] = {
466683,
},
["Tiempos de carrera: Paseo chatarrero"] = {
466684,
},
["Tiempos de carrera: Rally de la chatarra"] = {
466685,
},
["Tiempos de carrera: Recorrido del ricachón"] = {
466686,
},
["Traje a prueba de bombas cromobustible"] = {
466693,
466810,
1217184,
},
["Slime Spout [DNT]"] = {
466694,
},
["Faceless One [DNT]"] = {
466696,
472211,
472212,
1215309,
},
["Ping Golem - Defend Gart[DNT]"] = {
466697,
},
["[DNT]Leaving Fight STRING ID"] = {
466698,
},
["Ping Golem - Follow [DNT]"] = {
466699,
},
["Cargar eco"] = {
466700,
},
["[DNT]Danath Start Conversation"] = {
466701,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Mochila cohete al Mercado Exótico"] = {
466707,
470853,
},
["[DNT]Ping Guardian Faerin"] = {
466708,
},
["Dios antiguo"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] K'aresh Trust Renown Unlock"] = {
466720,
},
["Tótem centinela"] = {
466721,
466724,
466910,
466922,
466997,
467010,
471707,
471718,
473632,
473633,
474294,
474297,
474300,
474696,
},
["¡Explosión!"] = {
466722,
468026,
470405,
1221231,
},
["Salto sucio"] = {
466725,
466737,
466742,
466743,
},
["Conversation send if Condition Met [DNT]"] = {
466727,
467398,
467515,
1216768,
1216903,
1220523,
1223609,
1224578,
},
["[DNT] Leave"] = {
466729,
},
["Camino del elegido"] = {
466732,
466734,
466735,
466736,
467321,
471455,
471456,
472234,
472259,
1233662,
1237819,
},
["[DNT]Thoradin's Wall Send Event"] = {
466741,
},
["[DNT]Danath Faerin Wall Tracker Kill Credit"] = {
466744,
},
["Machaque del desguace"] = {
466750,
},
["Soltando calor"] = {
466751,
466752,
1216775,
1228032,
},
["Destrozar entrada de la cueva"] = {
466755,
},
["Kill Credit: Cave Collapse DNT"] = {
466757,
},
["Huida goblin"] = {
466758,
},
["Lanzamiento beta"] = {
466765,
},
["Indumentaria: Casco medianoche de merodeador"] = {
466766,
},
["[ph] Intermission Start Push"] = {
466767,
466780,
1225050,
},
["Ficha de casino roja"] = {
466768,
466770,
},
["Comunicadora de Ve'nari"] = {
466769,
466817,
467242,
467243,
},
["RP Chat Bubble on Angorla"] = {
466773,
},
["Indumentaria: Casco azur de merodeador"] = {
466775,
},
["Indumentaria: Casco sepia de merodeador"] = {
466776,
},
["Indumentaria: Casco verdeante de merodeador"] = {
466777,
},
["Indumentaria: Casco nebuloso de merodeador"] = {
466778,
},
["Indumentaria: Casco profundo de merodeador"] = {
466779,
},
["Indumentaria: Casco de camuflaje de merodeador"] = {
466781,
},
["Indumentaria: Casco anaranjado de merodeador"] = {
466782,
},
["Indumentaria: Casco vivaz de merodeador"] = {
466783,
},
["Indumentaria: Casco descolorido de merodeador"] = {
466784,
},
["Indumentaria: Casco gélido de merodeador"] = {
466785,
},
["Indumentaria: Casco rosa de merodeador"] = {
466786,
},
["Indumentaria: Casco naranja de merodeador"] = {
466787,
},
["Ficha de casino azul"] = {
466788,
466795,
},
["Indumentaria: Casco rosado de merodeador"] = {
466789,
},
["Indumentaria: Casco ciruela de merodeador"] = {
466790,
},
["Indumentaria: Casco carmesí de merodeador"] = {
466791,
},
["Indumentaria: Casco violeta de merodeador"] = {
466792,
},
["Indumentaria: Casco acuático de merodeador"] = {
466793,
},
["Indumentaria: Casco nevado de merodeador"] = {
466796,
},
["Indumentaria: Casco soleado de merodeador"] = {
466797,
},
["Ficha de casino morada"] = {
466798,
466801,
},
["Ficha de casino dorada"] = {
466803,
466805,
},
["Grifo forjado por el caos"] = {
466811,
},
["Hipogrifo forjado por el caos"] = {
466812,
},
["[DNT]Phase Out Marrin Conversation"] = {
466813,
466816,
},
["[DNT]Phase Out Faerin Gives Chase"] = {
466814,
466818,
},
["[DNT]Start Marrin Conversation"] = {
466815,
},
["Aleteo desenfrenado"] = {
466820,
466840,
},
["[DNT] Ping Guardian Earthen"] = {
466822,
472058,
},
["Viales experimentales"] = {
466825,
466828,
466829,
466830,
466833,
466839,
466844,
466847,
466848,
},
["[DNT] Debug Active Bikers"] = {
466826,
},
["Ping Golem - Golem Breaks [DNT]"] = {
466831,
},
["Start Conversation + Ping Guardian [DNT]"] = {
466832,
},
["Ráfaga de descargas"] = {
466834,
466955,
},
["Alatemible forjado por el caos"] = {
466838,
},
["Jinete del viento forjado por el caos"] = {
466845,
},
["Desgastado por el viento"] = {
466846,
},
["Tripulación de limpieza"] = {
466849,
},
["¡Estoy en el grupo!"] = {
466854,
},
["¡Luces!"] = {
466855,
474164,
474173,
474177,
474178,
},
["[DNT]Cancel Combat Phase"] = {
466861,
},
["[ph] Beam Trigger"] = {
466862,
},
["Summon Invasive Worms [DNT]"] = {
466864,
},
["Cántico resonante"] = {
466866,
},
["Especialización aviar"] = {
466867,
},
["Aliento de la Sombra"] = {
466868,
467218,
467220,
472217,
},
["Marca del observador"] = {
466872,
471429,
1215057,
1219616,
1223759,
},
["Añadir afijo de piedra angular: Trato de Xal'atath: Ascendiente"] = {
466873,
},
["Añadir afijo de piedra angular: Trato de Xal'atath: Ligada al Vacío"] = {
466874,
},
["Añadir afijo de piedra angular: Trato de Xal'atath: Olvido"] = {
466875,
},
["Añadir afijo de piedra angular: Trato de Xal'atath: Devorar"] = {
466876,
},
["Añadir afijo de piedra angular: Argucia de Xal'atath"] = {
466877,
},
["Borrasca marítima"] = {
466878,
466893,
},
["Añadir afijo de piedra angular: Temeridad de contendiente"] = {
466879,
},
["[DNT] Floating Projections Bronze Effects"] = {
466884,
},
["Torrente de sangre negra"] = {
466889,
467031,
},
["Más triangucampana"] = {
466897,
},
["Spell Cast if Condition Met [DNT]"] = {
466899,
467244,
474043,
474202,
1225180,
1225184,
1225185,
},
["Operaciones de pipa"] = {
466900,
},
["Grito de hostigador"] = {
466904,
},
["Frágil contacto con la realidad"] = {
466905,
},
["Estimulante"] = {
466908,
466929,
},
["NADA DE BISES"] = {
466911,
466915,
470469,
},
["Ojo de taumaturgo"] = {
466916,
466917,
470857,
470864,
470865,
470892,
471858,
472051,
473750,
473751,
},
["[DNT] Floating Projections Area Trigger"] = {
466923,
467067,
},
["Dispositivo N.U.C.E.L.A.R"] = {
466925,
466927,
467520,
},
["Kill credit [DNT]"] = {
466928,
1214242,
1219736,
1272184,
},
["[ph] Stop Belt Periodic"] = {
466933,
},
["Repetir golpe"] = {
466934,
},
["[Do not Use][DNT]Ferocious Groundbreaker"] = {
466935,
468196,
471730,
471748,
471848,
},
["Reproducir escena [GTS]"] = {
466936,
},
["Teletransportador de emergencia"] = {
466946,
},
["[DNT]Update Phase Self"] = {
466952,
},
["[DNT]Phase out Faerin"] = {
466953,
},
["Comprobación de ego"] = {
466956,
466958,
467011,
1222542,
1223995,
1225926,
},
["Descarga defectuosa"] = {
466961,
466979,
466984,
466989,
467020,
467044,
467048,
467075,
467108,
467113,
467123,
467131,
467133,
},
["[DNT] Maintain Phase"] = {
466962,
},
["Nudillos de oro"] = {
466976,
},
["RP Chat Bubble on Goblin Crafter"] = {
466988,
},
["[DNT]Ready 1H Breakable"] = {
466993,
},
["Pulso de fango"] = {
466994,
467000,
},
["Accept Gazlowe Quest [DNT]"] = {
466995,
},
["Launch Quest [DNT] NOT USED"] = {
466996,
},
["[DNT]Flagging Loyalist"] = {
466998,
},
["[DNT]Frightened Citizen"] = {
466999,
},
["[DNT]Destroy Weapon Caches"] = {
467001,
},
["Emergiendo del Vacío"] = {
467007,
},
["Ping Golem - Into Workshop[DNT]"] = {
467009,
},
["[DNT] Stone"] = {
467014,
},
["[DNT] Collect Legal Papers"] = {
467016,
},
["[DNT] Collect Legal Book"] = {
467017,
},
["[DNT] Collect Battle Plan"] = {
467018,
},
["[DNT] Moving Stone"] = {
467019,
},
["[DNT]Ambush Faerin Phase"] = {
467022,
},
["Generic - Alpha 0% [DNT]"] = {
467023,
},
["Transportador de Kaja'Cola"] = {
467024,
1214434,
1214698,
1214699,
1214700,
1214703,
1214705,
1214707,
1248402,
},
["Granada rebotadora goblomagnética"] = {
467026,
1215588,
1215594,
1215598,
1215627,
1215659,
1215795,
1215796,
1215797,
1215798,
1215799,
1215800,
1219018,
},
["[DNT]Phase Out Ambush"] = {
467027,
},
["Matriz de conversión de impactos"] = {
467029,
1215304,
1215308,
1215341,
1215359,
1215426,
1215530,
1215542,
1215587,
1215631,
1215861,
1215863,
1215864,
1215919,
1215921,
1215928,
1216075,
},
["Fuego de huevo"] = {
467032,
},
["D3SP-0-J4-D0-R"] = {
467033,
468187,
468233,
473679,
1213486,
1213487,
1213488,
1213493,
1213494,
1213495,
1219068,
},
["Bomba de la muerte goblin de ingeniería inversa"] = {
467034,
1214930,
1214932,
1214972,
1214975,
1214994,
1215105,
1215106,
1215107,
1215108,
1215109,
1215110,
1215111,
1215112,
1215114,
1215115,
1215116,
1215117,
1215118,
1215119,
1215120,
},
["Imán cómicamente grande"] = {
467035,
1215268,
1215273,
1215942,
1215946,
1215947,
1215948,
1215950,
1215951,
},
["Equipamiento propulsor de biocombustible"] = {
467036,
1214882,
1216676,
1216677,
1216678,
1216680,
1216681,
1216682,
},
["Chip de aumento marcado"] = {
467037,
1214502,
1214796,
1214802,
1214814,
1214827,
1214902,
1214903,
1214904,
1214905,
1214906,
1214907,
1227114,
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["Llevar basura (goblin)"] = {
467043,
},
["Charco de aguas residuales"] = {
467046,
467051,
},
["Resguardo de concha superior"] = {
467054,
},
["Modify Aura Stacks [DNT]"] = {
467062,
},
["Ego comprobado"] = {
467064,
1220835,
},
["Ira de los arrecifes"] = {
467065,
},
["Drenar cristal"] = {
467069,
},
["Últimas ascuas"] = {
467070,
},
["Camino al tribunal"] = {
467071,
467072,
467074,
471039,
},
["Nave goblin: Color de cuerpo 01 - Verde"] = {
467076,
},
["Entrega de paquete de Ve'nari"] = {
467078,
},
["Nave goblin: Parte superior 01 - Globo"] = {
467080,
},
["Nave goblin: Proa 01 - Arpón"] = {
467081,
},
["Nave goblin: Popa 01 - Tuberías"] = {
467082,
},
["Nave goblin: Alas 01 - Lanzallamas"] = {
467083,
},
["Botín de equipo de batalla ligado a la banda guerrera de veterano"] = {
467089,
1224320,
},
["Campamento de la banda guerrera - Sagrario del Ocaso"] = {
467092,
},
["Voltaje persistente"] = {
467094,
467128,
1216966,
1217120,
1217122,
1217126,
1219022,
},
["Arreglando el cristal"] = {
467095,
},
["Profundibot 7001"] = {
467097,
},
["[DNT]Flagging Soldier Visual"] = {
467102,
},
["[DNT]Ready 1H Aura"] = {
467110,
},
["Engarzar anillo"] = {
467111,
},
["Kill Credit: Socket Ring"] = {
467112,
},
["[DNT] Kill Credit: Unsocket Ring"] = {
467114,
},
["Desengarzar anillo"] = {
467115,
},
["Guardián de Alaenra"] = {
467118,
467119,
},
["Productos químicos permanentes"] = {
467121,
467124,
467138,
},
["[DNT] Dead"] = {
467122,
1256365,
1271891,
},
["Ignoto"] = {
467134,
},
["After Supply Crate, Ping Nearby Creature [DNT]"] = {
467139,
},
["Rayo sobrecargado"] = {
467148,
467149,
467150,
},
["Título de la celebración bronce: Entusiasta Clásico"] = {
467151,
},
["Título de la celebración bronce: Entusiasta de Terrallende"] = {
467152,
},
["Título de la celebración bronce: Entusiasta de Rasganorte"] = {
467153,
},
["Título de la celebración bronce: Entusiasta del Cataclismo"] = {
467154,
},
["Título de la celebración bronce: Entusiasta de Pandaria"] = {
467155,
},
["Título de la celebración bronce: Entusiasta de Draenor"] = {
467156,
},
["Título de la celebración bronce: Entusiasta de las Islas Abruptas"] = {
467157,
},
["Título de la celebración bronce: Entusiasta de Zandalar"] = {
467158,
},
["Título de la celebración bronce: Entusiasta de Kul Tiras"] = {
467159,
},
["Título de la celebración bronce: Entusiasta de las Tierras Sombrías"] = {
467160,
},
["Título de la celebración bronce: Entusiasta de las Islas Dragón"] = {
467161,
},
["Pulsando botón"] = {
467162,
},
["[DNT] Stink Smoke"] = {
467163,
},
["[DNT] Sparklesmoke"] = {
467164,
},
["[DNT] Aggro Enemy"] = {
467165,
471559,
1246255,
},
["Tromba machacahuesos"] = {
467168,
467169,
467170,
467171,
467172,
467173,
467174,
467175,
},
["Servicio de botellas"] = {
467178,
467179,
467180,
},
["Anular fallo"] = {
467185,
},
["Anular intento"] = {
467186,
},
["[DNT] Dramatic Failure"] = {
467187,
},
["¿Un huevo?"] = {
467188,
},
["[DNT] Bird's Tail Complete"] = {
467196,
},
["[DNT] Show Complete"] = {
467197,
},
["Botanist Ping (DNT)"] = {
467200,
},
["Goteo dorado"] = {
467202,
},
["Reino fundido"] = {
467210,
467212,
467213,
467215,
},
["Veloz como la caza"] = {
467222,
1215315,
1215316,
},
["Oro macizo"] = {
467225,
},
["Metiendo en un tarro"] = {
467228,
},
["Queen in a Jar [DNT]"] = {
467229,
},
["Disparo horrible"] = {
467231,
},
["Summon Queen [DNT]"] = {
467232,
},
["Oscuridad acribillada"] = {
467234,
467236,
467238,
},
["[DNT]Healing Potion Kill Credit"] = {
467240,
},
["[DNT] Cosmetic - Sleep Zzz Breakable Death Anim"] = {
467245,
},
["Descuento brutal"] = {
467246,
467247,
},
["Sigilo de rompehechizos"] = {
467248,
},
["Don Recogedor"] = {
467250,
467251,
474743,
474753,
},
["¡Cubierto de pringue!"] = {
467252,
},
["[DNT] Cosmetic Fel Transform"] = {
467254,
},
["Sanity Decrease (DNT)"] = {
467256,
467257,
467258,
},
["Cancelar Frágil contacto con la realidad"] = {
467261,
},
["Reduciendo la demencia"] = {
467262,
},
["Crisis de demencia"] = {
467272,
},
["Incinerando"] = {
467273,
},
["Victoria explosiva"] = {
467285,
467292,
},
["Mochila cohete experimental"] = {
467294,
467295,
469806,
469807,
469809,
469820,
1216418,
},
["[DNT] Cyan Beam"] = {
467296,
},
["Protection (DNT)"] = {
467298,
},
["[DNT]Signet Ring Answer Kill Credit"] = {
467299,
},
["¡Usa el invento!"] = {
467300,
},
["Invocación espectral"] = {
467302,
467313,
},
["¡Abierto!"] = {
467303,
1215801,
},
["[DNT] FX - Hype Hustle!"] = {
467305,
},
["Patada del viento impetuoso"] = {
467307,
468179,
1250554,
1250566,
1269159,
},
["Create Invention [DNT]"] = {
467308,
},
["[DNT]Refuge Joseph Say Random"] = {
467311,
},
["Alimentar a la reina"] = {
467314,
},
["[DNT] Debug - Blaring Drop"] = {
467315,
},
["Potenciación de jade"] = {
467316,
467317,
},
["Reacción incorpórea"] = {
467319,
},
["[DNT]Alveria STOP PLEASE"] = {
467322,
},
["[DNT]Alveria CALM YOURSELF"] = {
467323,
},
["Aflicción fantasmal"] = {
467327,
467336,
467337,
467338,
467391,
},
["Ping Pitz - Golem Breaks [DNT]"] = {
467339,
},
["[DNT] Knife"] = {
467340,
},
["Ingredient B - Invention [DNT]"] = {
467342,
},
["[DNT] Lorewalking Teleport to Capital"] = {
467344,
1238290,
},
["Botes"] = {
467371,
467372,
1230346,
},
["[DNT] Forging Hammer"] = {
467377,
},
["Colocar cebo del Vacío"] = {
467384,
},
["Caja de herramientas terráneas"] = {
467392,
},
["Deflagración de jefe del Vacío"] = {
467393,
},
["Planeagob"] = {
467395,
},
["[DNT] Battlefield Creature LOD Cover Spell"] = {
467396,
},
["Destierro persuasivo"] = {
467397,
467433,
467434,
467517,
473681,
},
["[DNT] Demon"] = {
467402,
},
["Grappling Hook"] = {
467403,
},
["Rastrear la señal"] = {
467406,
467408,
470518,
470519,
1218636,
1219648,
},
["[DNT] Enforce LOD 1 - Allow Dead"] = {
467416,
},
["[DNT] Enforce LOD 2 - Allow Dead"] = {
467417,
},
["Acechador capturado"] = {
467420,
},
["Creeper Lasso: Area Trigger Dummy"] = {
467421,
},
["Lazo de trepador: Hechizo de interacción"] = {
467429,
},
["Etiquetando"] = {
467431,
},
["[DNT] Abandoned"] = {
467435,
},
["Otro aterrizaje feliz"] = {
467436,
467438,
467439,
467462,
},
["[DNT] Scenario Completed Aura"] = {
467440,
},
["Zapatos de cemento"] = {
467441,
1219399,
1219400,
},
["Sin Cho"] = {
467455,
},
["[DNT] Scenario - Show Player Score"] = {
467456,
},
["Anillos de fuego"] = {
467458,
467463,
467464,
},
["Invocar Profundibot 7001"] = {
467465,
467470,
},
["Don Carga y Acecha"] = {
467469,
467485,
1215637,
},
["¡Yupi!"] = {
467481,
},
["Caja de cristal arathi"] = {
467490,
},
["Explosión de precisión"] = {
467492,
},
["Limpieza Pot-Ente"] = {
467496,
467618,
1220433,
},
["Destrucción masiva"] = {
467497,
1215733,
1249423,
1249424,
1249425,
1249433,
1249449,
1249453,
1251237,
},
["Aplastamiento sónico"] = {
467501,
467510,
467560,
467564,
467565,
},
["Marcador de objetivos N.U.C.E.L.A.R."] = {
467516,
471518,
},
["Caída estridente"] = {
467537,
467580,
467583,
467584,
467991,
467992,
473260,
1217928,
},
["Senda de la Estación de Bombeo"] = {
467546,
},
["Senda de la refinería de azerita"] = {
467553,
467555,
},
["[DNT]Ping Faerin Soldier and Beggar (LAG)"] = {
467556,
},
["[DNT]Ping Faerin Sermon"] = {
467557,
},
["Dínamo"] = {
467558,
},
["[DNT] Anima Echo w/ Sparkles"] = {
467569,
},
["[DNT] Debug - Clear Mythic Shield"] = {
467573,
},
["Nube mareante"] = {
467574,
467576,
},
["11.0.7 Zona de Vacío - Control de jugador - Toma las riendas"] = {
467579,
},
["Fragmento del Vacío volátil"] = {
467585,
467587,
},
["Listo para abalanzarse"] = {
467589,
467593,
},
["Iniciar a los elfos"] = {
467590,
467591,
467592,
1214128,
1229053,
1285851,
},
["Detonación de fragmento del Vacío"] = {
467594,
},
["Pisotón de zombi"] = {
467596,
467597,
},
["Antorcha de Forjatiniebla"] = {
467601,
467607,
467622,
},
["Cañón sónico"] = {
467602,
467606,
467615,
469380,
},
["[DNT] Laser Temp Cosmetics"] = {
467610,
},
["Barrera mental"] = {
467616,
},
["[DNT] Spellvis for Scent Trail"] = {
467617,
},
["[DNT] End of Any Story"] = {
467625,
},
["Listo para destripar"] = {
467626,
467628,
},
["[DNT] End of Story 01"] = {
467627,
},
["[DNT] End of Story 02"] = {
467629,
},
["[DNT] End of Story 03"] = {
467630,
},
["Redoblar la apuesta"] = {
467635,
},
["Aullido horrible"] = {
467639,
},
["Blandón de Forjatiniebla"] = {
467640,
467643,
467645,
467649,
469950,
},
["El repicar de las campanas"] = {
467644,
1232992,
},
["[Do not use][DNT]Whirlwind"] = {
467648,
467653,
467701,
468967,
471719,
471743,
},
["[DNT] Aggro Collector"] = {
467658,
},
["[DNT] Warning Collector"] = {
467660,
},
["Repulsión de advertencia"] = {
467662,
},
["Advertencia de recolector"] = {
467664,
},
["Marea henchida"] = {
467665,
},
["Indumentaria: Armadura de tela de aspirante carmesí"] = {
467668,
},
["Indumentaria: Armadura de cuero de aspirante carmesí"] = {
467669,
},
["Indumentaria: Armadura de malla de aspirante carmesí"] = {
467670,
},
["Indumentaria: Armadura de placas de aspirante carmesí"] = {
467671,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador carmesí"] = {
467672,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador carmesí"] = {
467673,
},
["Indumentaria: Armadura de druida de Gladiador carmesí"] = {
467674,
},
["Indumentaria: Armadura de evocador de Gladiador carmesí"] = {
467675,
},
["Indumentaria: Armadura de cazador de Gladiador carmesí"] = {
467676,
},
["Indumentaria: Armadura de mago de Gladiador carmesí"] = {
467677,
},
["Indumentaria: Armadura de monje de Gladiador carmesí"] = {
467678,
},
["Indumentaria: Armadura de paladín de Gladiador carmesí"] = {
467679,
},
["Indumentaria: Armadura de sacerdote de Gladiador carmesí"] = {
467680,
},
["Indumentaria: Armadura de pícaro de Gladiador carmesí"] = {
467681,
},
["Indumentaria: Armadura de chamán de Gladiador carmesí"] = {
467682,
},
["Indumentaria: Armadura de brujo de Gladiador carmesí"] = {
467683,
},
["Indumentaria: Armadura de guerrero de Gladiador carmesí"] = {
467684,
},
["Indumentaria de élite: Armadura de caballero de la Muerte de Gladiador carmesí"] = {
467685,
},
["Indumentaria de élite: Armadura de cazador de demonios de Gladiador carmesí"] = {
467686,
},
["Indumentaria de élite: Armadura de druida de Gladiador carmesí"] = {
467687,
},
["Indumentaria de élite: Armadura de evocador de Gladiador carmesí"] = {
467688,
},
["Indumentaria de élite: Armadura de cazador de Gladiador carmesí"] = {
467689,
},
["Indumentaria de élite: Armadura de mago de Gladiador carmesí"] = {
467690,
},
["Indumentaria de élite: Armadura de monje de Gladiador carmesí"] = {
467691,
},
["Indumentaria de élite: Armadura de paladín de Gladiador carmesí"] = {
467692,
},
["Indumentaria de élite: Armadura de sacerdote de Gladiador carmesí"] = {
467693,
},
["Indumentaria de élite: Armadura de pícaro de Gladiador carmesí"] = {
467694,
},
["Indumentaria de élite: Armadura de chamán de Gladiador carmesí"] = {
467695,
},
["Indumentaria de élite: Armadura de brujo de Gladiador carmesí"] = {
467696,
},
["Indumentaria de élite: Armadura de guerrero de Gladiador carmesí"] = {
467697,
},
["Arsenal: armas de aspirante carmesí"] = {
467698,
},
["Arsenal: armas de Gladiador carmesí"] = {
467699,
},
["Arsenal de élite: armas de Gladiador carmesí"] = {
467700,
},
["Traje mecánico ZX-11100"] = {
467705,
},
["[DNT]Refuge Point Entrance Kill Credit"] = {
467707,
},
["Pum cavador"] = {
467709,
},
["[DNT]Aelthayste Walk Event"] = {
467710,
},
["Golpe de rectitud"] = {
467717,
},
["Flechas desoladoras"] = {
467718,
467749,
},
["Tomar las riendas"] = {
467722,
467833,
467864,
},
["Línea de mecalagarto"] = {
467734,
467744,
},
["Canonizado"] = {
467750,
467759,
467761,
},
["Desplegar máquina topo"] = {
467755,
467756,
467757,
467758,
469955,
471465,
},
["[DNT] Debug - Spawn TRAP (Zero Power)"] = {
467760,
},
["Farol de vrykul descarriado"] = {
467767,
472360,
},
["[DNT] Debug - Spawn TRAP (Half Power)"] = {
467770,
},
["Vigor virtuoso"] = {
467771,
},
["Nuevo compañero de las profundidades"] = {
467772,
},
["Persecución piadosa"] = {
467773,
467779,
467780,
1224540,
1224541,
},
["Nudillos fundidos de capo"] = {
467774,
473626,
},
["Equipo Flarendo"] = {
467775,
1221293,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
