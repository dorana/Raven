local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["[DNT] On Death Effect"] = {
372342,
374896,
375095,
375799,
},
["[DNT] Aura Displayed"] = {
372344,
},
["Trapped in Fishing Net [DNT]"] = {
372347,
},
["[DNT] Aura Not Displayed"] = {
372348,
401587,
401590,
401592,
401593,
401618,
401622,
401623,
401624,
},
["Conductor sagrado"] = {
372350,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Rifle de francotirador"] = {
372352,
},
["Practicando"] = {
372353,
},
["Traslado en dragón a la cima"] = {
372356,
382961,
},
["Piedad del maná"] = {
372358,
372362,
},
["Ascuas crecientes"] = {
372360,
},
["Roca de cachiporrazos"] = {
372361,
},
["Apaleado"] = {
372365,
},
["Cosmetic Aura: Periodic Decay Missiles Create Puddles [DNT]"] = {
372367,
372401,
372402,
},
["Vendaval de salmos"] = {
372370,
},
["Romperescudos"] = {
372375,
372377,
},
["[DNT] Enable Basic Ranged Attack"] = {
372379,
},
["[DNT] Enable Signature Attack"] = {
372380,
},
["Cólera de la Naturaleza"] = {
372381,
420334,
423862,
423863,
470478,
474150,
1258976,
},
["[DNT] Enable Tank Hit"] = {
372382,
},
["[DNT] Enable Secondary Attack"] = {
372386,
},
["Traslado en dragón al suelo"] = {
372388,
},
["[DNT] Soak Training"] = {
372396,
},
["Estandarte de torneo"] = {
372403,
401182,
401184,
},
["Retirada rápida"] = {
372409,
401025,
},
["Desintegración en masa"] = {
372415,
401642,
401653,
401676,
401680,
401704,
402600,
402606,
403067,
411049,
411348,
411354,
411355,
436335,
436336,
},
["Controlador de Sentencia"] = {
372417,
},
["Poder predestinado: Barrera de protoforma"] = {
372418,
},
["Poder predestinado: Emisor de reconfiguración"] = {
372419,
},
["Infusión predestinada: Esencia replicante"] = {
372423,
},
["Poder predestinado: Esencia replicante"] = {
372424,
},
["Replicación"] = {
372425,
372426,
372429,
410026,
411659,
},
["Acompañado por Zera"] = {
372444,
372446,
},
["Testing Scene"] = {
372447,
},
["Púa carámbano"] = {
372448,
},
["Colmillo retorcido"] = {
372449,
},
["[DNT] Summon Bronze Temple Crystal"] = {
372451,
},
["[DNT] AC Testing - tuning test mctest face"] = {
372453,
},
["[DNT] Dragon Crystal Reverse Missile - East"] = {
372455,
},
["Magma imbuido"] = {
372461,
372472,
},
["Channel: Play Harp (Nightborne Female) [DNT]"] = {
372465,
},
["Invocar a Mags"] = {
372467,
372468,
},
["Adaptación escarlata"] = {
372469,
372470,
},
["Channel: Look at Map [DNT]"] = {
372471,
},
["[DNT] Time Pull Complete - East"] = {
372475,
},
["Haz de desestabilización temporal"] = {
372477,
372959,
373029,
382253,
383513,
},
["[DNT] Sonava's Conversation Ender"] = {
372479,
},
["[DNT] Kill Credit: Windyfin Corpse"] = {
372480,
},
["JustSpawned"] = {
372482,
},
["Kill Credit: Dissect Soggymaw [DNT]"] = {
372483,
},
["[DNT] RP Kill Credit"] = {
372493,
456907,
},
["Escarcha imbuida"] = {
372496,
},
["Channel: Look Through Spyglass (Nightborne Male) [DNT]"] = {
372498,
},
["Transportando cristal de bronce"] = {
372500,
},
["Misil de lanzamiento inverso de cristal de dragón de Siaszerathel"] = {
372504,
},
["Furia de Ursoc"] = {
372505,
377210,
},
["[DNT] Ping Beleaguered Explorers"] = {
372506,
},
["Varita de las Sombras"] = {
372508,
},
["Hand materials to Kuliqa [DNT]"] = {
372509,
},
["Kuliqa makes weapons [DNT]"] = {
372513,
},
["Libro sagrado"] = {
372515,
},
["Llamar a Zera"] = {
372518,
},
["Retirar a Zera"] = {
372520,
372521,
},
["Create Decay Puddle [DNT]"] = {
372525,
},
["Señor del tiempo"] = {
372527,
},
["Risa espantosa"] = {
372529,
},
["Lanza rubí"] = {
372533,
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["Cumbre de hielo"] = {
372539,
372540,
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["Acribillamiento agostador"] = {
372542,
372543,
372548,
373084,
373089,
},
["Dragon Crystal Dropoff Missile - Andantenormu"] = {
372547,
},
["Trampa de veneno"] = {
372558,
372560,
372562,
432152,
432153,
448536,
448543,
},
["Lanza vinculante"] = {
372561,
372583,
372605,
373540,
373541,
383774,
395540,
},
["Emboscada audaz"] = {
372566,
372570,
},
["[DNT] Lathos zapped"] = {
372569,
},
["Casco de cohete de elemento imbuido"] = {
372573,
372576,
382371,
},
["Conocimiento adivinatorio"] = {
372578,
},
["Escudo de Tormenta de Rynea"] = {
372579,
},
["Estudios ancestrales"] = {
372580,
373662,
},
["Golpe de lanza colmillarr"] = {
372582,
},
["Ritual olvidado"] = {
372584,
},
["Pezfranja azur"] = {
372585,
},
["Equipo de superviviente del Futuro Primalista"] = {
372586,
},
["Teleport Underwater (DNT)"] = {
372588,
},
["Runa de alivio"] = {
372599,
382721,
382728,
},
["Runa de Fuego"] = {
372602,
375419,
},
["Despertar prematuro"] = {
372603,
},
["Dragonflight"] = {
372604,
},
["Reposo del dragón"] = {
372606,
395116,
},
["Carga hacia delante"] = {
372608,
376743,
386449,
1227914,
},
["Ascenso hacia el cielo"] = {
372610,
376744,
386451,
1227916,
},
["Batalla lista"] = {
372612,
395793,
397476,
},
["Invocar estasis"] = {
372613,
},
["¡Hooooora del trampolíííííín!"] = {
372614,
},
["Alcance de brasas"] = {
372615,
},
["Llamarada empírea"] = {
372616,
372617,
},
["Carne vulnerable"] = {
372618,
},
["Eclosionar cría"] = {
372619,
373159,
},
["Fácil de perturbar"] = {
372620,
373808,
},
["Orbe resonante"] = {
372623,
372650,
372652,
372684,
382071,
},
["Esencia caótica"] = {
372625,
372626,
372627,
372628,
372630,
372631,
372633,
372634,
372640,
372641,
385020,
},
["Mota caótica"] = {
372635,
372636,
},
["Destrucción caótica"] = {
372638,
},
["Infusión predestinada: Esencia caótica"] = {
372639,
},
["Poder predestinado: Esencia caótica"] = {
372642,
},
["[DND] Create Node Proximity Trigger"] = {
372643,
},
["[DND] Player Approaches"] = {
372644,
},
["Otorga + 1 p. de energía de puerta"] = {
372645,
},
["Potenciar puerta ancestral"] = {
372646,
},
["Poder predestinado: Chispa de creación"] = {
372647,
},
["Frío generalizado"] = {
372648,
},
["[DNT] Client A - Obsidian Citadel"] = {
372649,
372651,
},
["Conversation Aura: Talk [DNT]"] = {
372653,
439280,
1236768,
},
["Possible Future You [DNT]"] = {
372654,
372655,
372658,
},
["[DNT] Beam on Eternus Bubble"] = {
372659,
373163,
376610,
},
["Cargar cebo"] = {
372666,
390568,
390571,
390588,
390589,
390596,
390602,
},
["Crystal Shatter [DNS]"] = {
372668,
372669,
372671,
},
["Lanzavirotes de djaradin"] = {
372670,
},
["Infundir corrupción"] = {
372674,
372711,
396101,
},
["[DNT] Phase Out"] = {
372675,
397545,
},
["[DNT] Plains Hunting Party"] = {
372679,
},
["Escena de Khadgar"] = {
372681,
},
["Escalofrío primigenio"] = {
372682,
373589,
},
["Garras frías"] = {
372683,
373803,
1305233,
1305234,
},
["Infusión primigenia"] = {
372693,
},
["Explosión excavadora"] = {
372696,
372710,
1305201,
},
["Tierra dentada"] = {
372697,
394924,
394925,
394926,
},
["[DNT] Condition check trigger convo delay"] = {
372699,
},
["[DNT] Tyrannikus Fight Animation"] = {
372708,
},
["Start: Boat Landing RP [DNT]"] = {
372712,
383050,
383051,
383052,
},
["Furbolg Smash (DNT)"] = {
372715,
},
["Dínamo antigua"] = {
372716,
},
["Fragmentos terráneos"] = {
372718,
415489,
},
["REUSEME"] = {
372720,
372752,
372889,
},
["Dragonscale Basecamp Waygate Recharging [DND]"] = {
372721,
},
["Recargando puerta de nodo 5"] = {
372722,
},
["Recargando puerta de nodo 6"] = {
372723,
},
["Unlearn Reset Cooldown [DND]"] = {
372724,
},
["Channel: Carry Crate (Reliquary 01) [DNT]"] = {
372729,
},
["[DNT] Placeholder RTC"] = {
372733,
},
["Toxic Phial Tracking Aura (DNT)"] = {
372734,
},
["Channel: Carry Barrel (Reliquary 01) [DNT]"] = {
372737,
},
["Channel: Carry Jar (Reliquary 02) [DNT]"] = {
372738,
},
["Channel: Carry Bookstack (Reliquary 03) [DNT]"] = {
372740,
},
["Channel: Carry Reliquary Supplies (Crate,Barrel,Jar,Books) [DNT]"] = {
372741,
},
["Escudo de hielo"] = {
372743,
372749,
384933,
1292220,
},
["Destruir carne"] = {
372745,
},
["Objetivo de Bombardeo"] = {
372746,
406109,
},
["[DNT] Decay Ancient Destroying"] = {
372747,
},
["Teleport To Safe Loc [DNT]"] = {
372748,
},
["Invocar pez de la suerte de Jean"] = {
372750,
},
["[DNT] Client B - Obsidian Citadel"] = {
372753,
372754,
},
["Post RTC Conversation [DNT]"] = {
372755,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Palabra divina"] = {
372760,
},
["Favor divino: condena"] = {
372761,
},
["Usar cristal azur agotado"] = {
372762,
},
["Gnoll Ambush Conversation"] = {
372767,
},
["Alineando"] = {
372769,
377620,
377636,
440749,
440753,
440755,
440756,
1232100,
1232101,
1232102,
1232132,
},
["Energía de jinete de dragones"] = {
372771,
372773,
},
["Teleport To Boat Loc [DNT]"] = {
372772,
},
["Training - Spell Visual (YGR)"] = {
372774,
},
["[DNT] Arcane Door"] = {
372776,
},
["Combat Phase Enabler [DNT]"] = {
372779,
},
["Colección de la Luna Negra: Ysera"] = {
372780,
372786,
},
["Favor divino: santuario"] = {
372783,
},
["Palabra divina: santuario"] = {
372784,
372787,
},
["Rastreador de mascotas de equipo equipado"] = {
372785,
},
["Disco resonante"] = {
372788,
},
["[DNT] Primalist Protection"] = {
372789,
},
["Uktulut Backwater - Force Reaction 1 [DNT]"] = {
372790,
},
["Favor divino: serenidad"] = {
372791,
},
["Knockback Big [DNT]"] = {
372792,
},
["Despejando los cielos"] = {
372805,
386563,
386566,
386715,
386716,
414451,
414502,
414528,
414852,
414983,
417213,
},
["Llevando a Ipko"] = {
372806,
},
["Cancelar alimentación"] = {
372807,
386567,
386718,
},
["Fragmento glacial"] = {
372808,
},
["Drop Ipko [DNT]"] = {
372813,
},
["Ipko soltada"] = {
372816,
},
["Veneno chorronocivo"] = {
372823,
},
["Barrera de fango"] = {
372828,
},
["Mezcla refrescante"] = {
372829,
},
["Ipko Not Returned [DNT]"] = {
372833,
},
["Mezcla inspiradora"] = {
372834,
},
["Conductor de Pozo de Luz"] = {
372840,
},
["Estabilización arquitectónica"] = {
372841,
},
["Arácnido de aliento de escarcha"] = {
372842,
372843,
373336,
},
["Activador de Pozo de Luz"] = {
372845,
},
["Rastreador de tótems de equipo equipado"] = {
372848,
},
["Inquieta"] = {
372849,
},
["Teleport [DNT]"] = {
372850,
372854,
389613,
397458,
397556,
397557,
397558,
397562,
397563,
397564,
400994,
400996,
401459,
404371,
407303,
414939,
423055,
428072,
428074,
435586,
439845,
440318,
440321,
447211,
448076,
451540,
456609,
461614,
472702,
474304,
1217890,
1217892,
1217893,
1217894,
1217898,
1217899,
1217900,
1217901,
1226778,
1230322,
1231183,
1231185,
1231186,
1243859,
1256910,
1257854,
1269488,
1280218,
},
["Salir de escena del Campamento de Antonidas"] = {
372852,
},
["Burbuja asfixiante"] = {
372862,
454524,
},
["Ritual de vinculación de llamas"] = {
372863,
372864,
372865,
1309540,
},
["Cargar cristal azur"] = {
372866,
},
["Fleeing! [DNT]"] = {
372890,
372942,
},
["Wingrest Embassy Waygate Recharging [DND]"] = {
372903,
},
["Afinidad de rubí"] = {
372904,
376889,
},
["Emerald Gardens Waygate Recharging [DND]"] = {
372905,
},
["Recargando puerta ancestral de las Afueras de Frondacuero"] = {
372906,
},
["Torghast Template [DNT]"] = {
372907,
},
["Afinidad de rubí x2"] = {
372909,
},
["Afinidad de rubí x3"] = {
372910,
},
["Afinidad esmeralda"] = {
372911,
},
["Afinidad esmeralda x2"] = {
372912,
},
["Afinidad esmeralda x3"] = {
372913,
},
["Afinidad azur"] = {
372914,
376890,
},
["Afinidad azur x2"] = {
372915,
},
["Afinidad azur x3"] = {
372916,
},
["Afinidad obsidiana"] = {
372917,
},
["Afinidad obsidiana x2"] = {
372918,
},
["Afinidad obsidiana x3"] = {
372919,
},
["Afinidad de bronce"] = {
372920,
},
["Afinidad bronce x2"] = {
372921,
},
["Afinidad bronce x3"] = {
372922,
},
["Sustento copioso"] = {
372923,
},
["Legado de sabiduría"] = {
372929,
404408,
},
["(Cosmetic) Blacksmithing"] = {
372930,
372931,
},
["Legado de conocimiento"] = {
372932,
},
["Legado de poder"] = {
372933,
},
["Recargando puerta de nodo 7"] = {
372934,
},
["Escama de adamantita desgastada"] = {
372935,
},
["Hollín avivado"] = {
372936,
372937,
},
["Égida arañada por garfas"] = {
372938,
},
["Cáscara de huevo palpitante"] = {
372939,
},
["Rugido en botella"] = {
372940,
373020,
},
["Salvajismo indomable"] = {
372943,
},
["Revigorización"] = {
372945,
1266740,
1266743,
},
["Membrana energizada"] = {
372946,
},
["Colmillo colosal"] = {
372948,
},
["Rescoldos abrasadores"] = {
372950,
},
["Haz de burbujas temporales"] = {
372952,
},
["Crecimiento implacable"] = {
372953,
},
["Crisol ígneo"] = {
372954,
372956,
},
["Piedra de juramento antigua"] = {
372958,
},
["Channel: Kirin Tor Falling Debris [DNT]"] = {
372962,
},
["Falling Debris Arcane Bubble [DNS]"] = {
372964,
},
["Hidden (DNT)"] = {
372967,
372968,
},
["Rayo Sagrado"] = {
372969,
1234583,
1234897,
1235193,
},
["Fire Cannon (DNT)"] = {
372977,
372982,
},
["Potenciar Fuego"] = {
372979,
},
["[DNT] Procession Kill Credit"] = {
372981,
},
["Avalancha de esencia"] = {
372983,
409899,
},
["[DNT]Lord Basilton Summon in Hay"] = {
372987,
},
["Baluarte de hielo"] = {
372988,
},
["Falling Debris Arcane Area [DNS]"] = {
372992,
},
["Draco espectral presto"] = {
372995,
},
["Chieftain Takes Ipko [DNT]"] = {
373000,
},
["Abandon Ipko [DNT]"] = {
373001,
},
["Disfrutar de la oscuridad"] = {
373003,
},
["Rebrote espectral"] = {
373005,
373008,
},
["End RTC: Proto-Dragon Arrival [DNT]"] = {
373006,
},
["Start RTC: Proto-Dragon Arrival [DNT]"] = {
373007,
},
["Salir de escena de Colinas del Gran Árbol"] = {
373009,
},
["Elemental Attack [DNT]"] = {
373012,
407716,
},
["[DNT] Release the Hounds Kill Credit Collars"] = {
373013,
},
["Salir de escena de avanzada de pesca"] = {
373014,
},
["Salva de llamas"] = {
373017,
},
["Invocar azotadores"] = {
373024,
373936,
383062,
},
["Soñar"] = {
373030,
421216,
427287,
429721,
},
["Potenciando defensor azur"] = {
373031,
},
["Salpicadura de barro"] = {
373034,
1254084,
},
["Protector de los débiles"] = {
373035,
373036,
},
["Despertar crías"] = {
373037,
373046,
374016,
374035,
374754,
375490,
384346,
385632,
385641,
396065,
1305839,
},
["Bastión sagrado"] = {
373038,
},
["Transformación de Alexstrasza"] = {
373039,
373044,
373246,
373247,
373306,
373337,
},
["[DNT] Titan Barrier Visual"] = {
373040,
},
["Gula profanada"] = {
373041,
},
["Cancel Ipko Dropped [DNT]"] = {
373045,
},
["[DNT] Time Beam Ping"] = {
373047,
},
["Desagravio"] = {
373050,
},
["Lección de humildad"] = {
373052,
},
["Ensoñación abisal"] = {
373054,
},
["Perversión"] = {
373058,
374358,
},
["S.U.P.E.R.C.H.A.C.H.I.G.U.A.Y."] = {
373061,
},
["[DNT] Timelings Spawn"] = {
373062,
},
["Soltar cuerda de una oatada"] = {
373064,
},
["Lanzando cuerda"] = {
373068,
383055,
},
["Desaparición de cuerda"] = {
373070,
},
["Latigazo de cuerda"] = {
373072,
373092,
373112,
},
["Summon Scavengers [DNT]"] = {
373073,
},
["Asalto listo"] = {
373076,
374326,
},
["Play RTC: Raszageth Entrance [DNT]"] = {
373078,
},
["Summon Timeless Causality - East"] = {
373081,
},
["Library of Alexstrasza Quest KC [DNT]"] = {
373082,
373992,
373993,
373994,
373995,
373996,
},
["Prólogo de Dragonflight - Inicio de misión de Uldaman"] = {
373083,
},
["Cambio de lealtades"] = {
373086,
},
["Summon Timeless Causality - West"] = {
373090,
},
["Play RTC: Raszageth Retreat [DNT]"] = {
373094,
},
["[DNT] Client C - Obsidian Bulwark"] = {
373095,
373096,
},
["Play RTC: Wrathion Argument [DNT]"] = {
373098,
},
["[DNT] Apply Auras"] = {
373101,
},
["[DNT] Client D - Obsidian Bulwark"] = {
373106,
373107,
},
["Recompensa: Golpe crítico"] = {
373108,
},
["[DNT]Fire Elemental Steam Effect"] = {
373109,
},
["Garfas de escoria"] = {
373111,
},
["Recompensa: Celeridad"] = {
373113,
},
["Recompensa: Maestría"] = {
373116,
},
["Evento S.U.P.E.R.C.H.A.C.H.I.G.U.A.Y."] = {
373120,
},
["Recompensa: versatilidad"] = {
373121,
},
["[DNT]Fire Elemental Beam Cosmetic"] = {
373126,
},
["[PH] Primalist Keystone"] = {
373127,
},
["Reprimenda oscura"] = {
373129,
373130,
400169,
400171,
400187,
1232592,
1232615,
},
["Súplica de las Escamas de Ébano"] = {
373135,
373138,
},
["Aliento de otorgavida"] = {
373140,
373141,
},
["Wildlife Name Override [DNT]"] = {
373145,
373146,
373147,
373148,
373149,
373150,
373691,
},
["Raszageth Ambience (DNT)"] = {
373151,
},
["[DNT] Storm POI Visual"] = {
373157,
397393,
},
["[DNT] Wind Lift Visual"] = {
373158,
},
["Absorber elementos"] = {
373160,
373161,
},
["Absorción elemental"] = {
373164,
373166,
373167,
373168,
373169,
373170,
1247253,
},
["Cosmetic Transform: Titan Watcher Maiden [DNT]"] = {
373165,
},
["Released (DNT)"] = {
373174,
383680,
},
["Disciplina severa"] = {
373180,
373183,
},
["Conversación liberada de Sandovren"] = {
373182,
},
["[DNT] Lathos sacrifice"] = {
373186,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["Atardecer"] = {
373188,
},
["Senda del sire"] = {
373190,
},
["Senda del alma atormentada"] = {
373191,
},
["Camino de los Primeros"] = {
373192,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["Chorro de viento"] = {
373201,
},
["[DNT] Activate Cage One"] = {
373205,
},
["Primera regla"] = {
373207,
},
["[DNT] Change Gnoll Name"] = {
373209,
},
["Glotón mental"] = {
373210,
},
["Kill Credit: Primalist Portal"] = {
373211,
397433,
397434,
397435,
},
["Vesania insidiosa"] = {
373212,
373213,
},
["Segunda regla"] = {
373214,
},
["[DNT] Tell Gnoll to go Aggro"] = {
373215,
},
["[DNT] Crystals Empower Player Staff"] = {
373216,
},
["Enseñanzas sanguinas"] = {
373218,
},
["[DNT] Activate Cage Two"] = {
373219,
},
["[DNT] Crystals Empower Player Staff - Bunny React"] = {
373220,
},
["Imprecación"] = {
373221,
453087,
},
["Invocar can de ceniza 1"] = {
373222,
373224,
},
["Diezmo de evasión"] = {
373223,
},
["[DNT] Gnoll says Probably"] = {
373225,
},
["Locura corrosiva"] = {
373229,
},
["Dispositivo de sabiduría almacenada"] = {
373230,
},
["Maestría del Vacío"] = {
373232,
373234,
1228203,
},
["Puñetazo de dragón sagrado"] = {
373235,
373236,
397647,
397648,
397649,
397650,
397651,
397652,
},
["Alvi Cave Approach Trigger - Nori Poisoned"] = {
373237,
},
["Tercera regla"] = {
373238,
},
["Cuarta regla"] = {
373240,
},
["Quinta regla"] = {
373241,
},
["Sexta regla"] = {
373242,
},
["Séptima regla"] = {
373243,
},
["Responde a una pregunta"] = {
373244,
},
["Haz de burbuja Eternus"] = {
373252,
373254,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["Cristal de drenaje de tiempo"] = {
373261,
},
["Senda del guardián caído"] = {
373262,
},
["Potencial predestinado"] = {
373264,
374653,
374654,
},
["Furia glacial"] = {
373265,
374087,
},
["Destino predestinado"] = {
373266,
374656,
374657,
},
["Ídolo de Yogg-Saron"] = {
373273,
373276,
},
["Senda del príncipe de los trastos"] = {
373274,
},
["Ídolo de N'Zoth"] = {
373280,
},
["Arcane Barrage (DNT)"] = {
373282,
},
["Kal Fly In (DNT)"] = {
373283,
},
["Kalec Assault (DNT)"] = {
373284,
},
["Dragons Reunited (DNT)"] = {
373285,
},
["Kal and Khadgar Leave (DNT)"] = {
373286,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["Recharge Waygate [DND]"] = {
373292,
},
["Invocar barrera"] = {
373294,
},
["Group Leaves (DNT)"] = {
373296,
},
["Oathstone Claimed (DNT)"] = {
373297,
},
["Departure Visual [DND]"] = {
373298,
},
["Caddy Leaves (DNT)"] = {
373302,
},
["Cancel 66671 (DNT)"] = {
373303,
},
["Disipar Crecimiento"] = {
373307,
373363,
373398,
374009,
406262,
},
["End Caster's Encounter If No Living Players [DNT]"] = {
373308,
373309,
},
["Ídolo de Y'Shaarj"] = {
373310,
373316,
},
["Whelp Eating [DNT]"] = {
373311,
},
["Channel: Whelp Eating [DNT]"] = {
373312,
},
["Burst! [DNT]"] = {
373313,
384742,
},
["[DNT] Time Bubble Beam"] = {
373314,
395221,
},
["Fijar bloqueo"] = {
373321,
},
["[DNT] Q04 - Abandon Event"] = {
373322,
},
["Spawn Whelp [DNT]"] = {
373333,
},
["Egg Reset [DNT]"] = {
373335,
},
["Conversation Aura: Talk/Roar/Laugh/Threaten [DNT]"] = {
373345,
376376,
},
["[DND] Focus Test"] = {
373346,
373350,
},
["Sigilador 54 estropeado"] = {
373351,
},
["Talk>React2 [DNT]"] = {
373352,
},
["Threaten>React1 [DNT]"] = {
373353,
},
["Disipar Crecimiento versión 2"] = {
373354,
},
["[DNT] Test"] = {
373355,
418250,
430110,
438001,
449362,
464459,
465327,
465876,
466293,
1223990,
1226309,
1230329,
1255782,
1264092,
1283963,
},
["Sacar enraizamiento"] = {
373356,
373365,
373402,
454568,
},
["Gorloc Wind Cast [DNT]"] = {
373357,
},
["DragonSpit>Dodge (Proto-Dragon Fire) [DNT]"] = {
373361,
},
["Sparring Aura: AttackUnarmed/DragonSpit [DNT]"] = {
373362,
},
["Garras vampíricas"] = {
373364,
},
["Channel: Perch [DNT]"] = {
373366,
},
["Destruir S.U.P.E.R.C.H.A.C.H.I.G.U.A.Y."] = {
373367,
},
["[DNT]Air Elemental Spawn on Sand Piles"] = {
373368,
},
["[DNT]Trigger Bloodfeaster Spawn"] = {
373369,
},
["Nube de pesadilla"] = {
373370,
373371,
373380,
373388,
},
["Muerte en caída (aturdir, imposible de rastrear, inmune)"] = {
373374,
},
["La senda primigenia"] = {
373378,
},
["Mentira de los Aspectos"] = {
373379,
},
["Don de las Encarnaciones"] = {
373382,
},
["Farol de Karkut"] = {
373385,
},
["Poder de Triza de Escarcha"] = {
373389,
},
["Disoriented [Unused/DNT/Not WAI]"] = {
373390,
},
["KCtP: Totem Placed [DNT]"] = {
373393,
},
["Jefe 4 derrotado"] = {
373396,
},
["Absorción de tiempo"] = {
373401,
},
["Ráfaga delicada"] = {
373403,
373405,
373407,
373408,
374017,
390800,
390802,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
373404,
},
["Invocar Zancalejana"] = {
373411,
373412,
374979,
374980,
},
["Whirling Updraft Alternate [DNT]"] = {
373413,
},
["Dragonriding: AdvFlyRight [DNT]"] = {
373414,
373956,
390948,
},
["Invocar Zancalejana, restablecer"] = {
373421,
},
["Dragonriding: AdvFlyRoll (+AdvFlyRollEnd) [DNT]"] = {
373422,
},
["Tutaqan confirm ritual start [DNT]"] = {
373423,
},
["Lanza derribadora"] = {
373424,
373433,
373652,
374476,
374479,
375057,
389160,
389161,
389164,
389166,
396424,
396672,
},
["Guía"] = {
373425,
373815,
},
["Tormento ineludible"] = {
373427,
373441,
373442,
},
["[DNT] Ruriq Ride Boat"] = {
373430,
},
["Can Have Guardian at Fishing Outpost [DNT]"] = {
373431,
},
["Ipko lantern removed [DNT]"] = {
373432,
},
["Mantener invocación: Norukk"] = {
373434,
},
["Invocar a Norukk"] = {
373436,
},
["Kirin Tor Mail Boxes Aura Cosmetic (DND)"] = {
373437,
},
["Invocar a Ruriq"] = {
373439,
373440,
},
["Hit By Mail [DNT]"] = {
373443,
384039,
},
["Lanzar correo"] = {
373444,
1285576,
},
["Resguardos elementales"] = {
373448,
381650,
},
["Kill Credit: Ipko ritual [DNT]"] = {
373449,
},
["Bendición de renovación"] = {
373455,
},
["Voluntad inflexible"] = {
373456,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash"] = {
373459,
},
["Invocar refuerzos primigenios"] = {
373460,
},
["Engendro de asesino hendido"] = {
373461,
},
["Esencia de agua concentrada"] = {
373463,
},
["Summon Edress"] = {
373472,
},
["invocar a la archivista Edress"] = {
373476,
},
["(DNT) RIVER RAPIDS RIDE: Override Spells"] = {
373480,
},
["Palabra de poder: vida"] = {
373481,
400054,
440678,
},
["Embate opulento"] = {
373485,
373486,
},
["¡Entregando correo!"] = {
373488,
},
["¡Abrásame!"] = {
373489,
},
["[DND] Scenario Area Trigger - Tirisfall"] = {
373491,
},
["[DND] Scenario Area Trigger - Un'Goro"] = {
373492,
},
["Conversation Launcher [DNT]"] = {
373496,
373522,
373525,
376401,
376402,
376403,
376404,
376405,
376406,
},
["Señal para la mayordoma Selistra"] = {
373501,
373566,
373567,
373568,
373865,
},
["Kill Credit: Corpses Examined [DNT]"] = {
373510,
},
["[DNT] Heart over Head Cast"] = {
373511,
},
["Portal a Mecandria"] = {
373517,
1269628,
},
["Carrying Bronze Egg [DNT]"] = {
373518,
},
["Carrying Ruby Egg [DNT]"] = {
373519,
},
["Carrying Green Egg [DNT]"] = {
373520,
},
["Semilla de fuego de llama perpetua"] = {
373523,
373529,
373538,
373539,
373624,
373625,
373870,
375480,
375481,
387510,
},
["[DNT] Centaur Sign Language"] = {
373524,
374376,
425789,
425791,
425818,
426252,
},
["Protector de la cámara animado"] = {
373530,
373533,
373536,
},
["Defensor reanimado"] = {
373531,
},
["Spawn Hunting Tracking Area Trigger"] = {
373534,
},
["Peces pescados"] = {
373537,
},
["Haz de bronce en portal"] = {
373542,
},
["[DNT/UNUSED] Receive Air Key"] = {
373543,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash FISH"] = {
373548,
},
["[DNT] Rymek's Disc"] = {
373550,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Murciélago hipnótico"] = {
373552,
373558,
373560,
},
["Columna glacial"] = {
373556,
373559,
384972,
384976,
},
["Fusionando fragmentos de llama"] = {
373564,
},
["Drenar mota temporal"] = {
373569,
},
["Hipnosis"] = {
373570,
373618,
},
["Guardia de Sendrax"] = {
373579,
},
["Maintain Summon: Sendrax [DNT]"] = {
373580,
},
["Invocar imagen dracónica"] = {
373582,
373658,
384223,
},
["Tutaqan responds to help [DNT]"] = {
373584,
},
["Vientos de las Islas"] = {
373586,
373596,
378392,
},
["Mail Aura Cancel"] = {
373587,
},
["Conseguir sello de la guarnición"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["Paso de aluvión"] = {
373592,
373600,
373604,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["Infección mustia"] = {
373595,
396303,
396304,
396305,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash BIG"] = {
373598,
},
["Invocar pargo de orilla"] = {
373599,
},
["Trabajo hecho"] = {
373601,
},
["Formación de fragmento cenizo"] = {
373603,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Spray"] = {
373605,
},
["Barrera sombría"] = {
373607,
},
["Kill Credit Egg [DNT]"] = {
373609,
},
["Kill Credit Egg 2 [DNT]"] = {
373610,
},
["Kill Credit Egg 3 [DNT]"] = {
373611,
},
["Kill Credit Egg 4 [DNT]"] = {
373612,
},
["Carrying Blue Egg [DNT]"] = {
373613,
},
["Nutriona territorial"] = {
373615,
373616,
},
["¡Embestida!"] = {
373617,
},
["Fragmento cenizo reanimado"] = {
373619,
},
["[DNT] Ping Dryad"] = {
373620,
},
["Cuidado de huevos extremo"] = {
373623,
},
["[DNT] Destroy Seeds"] = {
373626,
373673,
},
["[DNT] Seed Credit"] = {
373627,
},
["Aliento prestado"] = {
373629,
},
["Puñalada de puntilla"] = {
373632,
373789,
373792,
},
["Misericordia"] = {
373633,
},
["Lanzador de magma djaradin"] = {
373635,
},
["Golpe en salto"] = {
373638,
},
["[DNT] Area Damage"] = {
373639,
},
["[DNT] Allied Murloc - Parachute Down"] = {
373640,
},
["Nutrión pacífico"] = {
373641,
373642,
},
["Conducto de lava primigenia"] = {
373643,
376703,
},
["Nutrión obediente"] = {
373644,
373645,
},
["Summon Tracks Periodic Aura"] = {
373648,
},
["Invocar huella"] = {
373649,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["Stormsunder Crater Offensive Phase"] = {
373651,
},
["[DND] Storm Marker - Air - Prop Visual"] = {
373655,
},
["Decaying (DNT)"] = {
373656,
373669,
},
["Desaparición de todas las huellas"] = {
373657,
},
["Enfrentarse a objetivo de caza"] = {
373663,
},
["[DNT] Ping Titan Watcher Interior"] = {
373666,
397786,
},
["Cancel Ottuk auras [DNT]"] = {
373668,
},
["[DNT] Test - Upside Down Static Creature"] = {
373675,
},
["Teletransporte a: Campamento de Antonidas"] = {
373676,
},
["Sobrecarga de Escarcha"] = {
373680,
373686,
373688,
},
["[DNT]Water Elemental Beam Cosmetic"] = {
373682,
412042,
},
["Ping Battlefield Conditions [DNT]"] = {
373683,
373684,
},
["Calling the Hunting Party - Alert [DNT]"] = {
373685,
},
["[DNT] Gelikyr Overlook Water Beam"] = {
373687,
},
["[DNT] Test - Upside Down Basilisk"] = {
373689,
464088,
},
["Toque de descomposición"] = {
373698,
373804,
},
["[DNT]9.2.5 Season 4 - Boss Tracking Aura"] = {
373701,
},
["Murloc You - 2"] = {
373706,
373708,
},
["Tú murlificado"] = {
373707,
373709,
},
["Calling the Hunting Party - Quest Launch [DNT]"] = {
373711,
},
["Equipamiento para la caza"] = {
373712,
373987,
},
["Geoda zumbante"] = {
373713,
373714,
373715,
373716,
373717,
},
["Hunt Target Health Tracker Aura"] = {
373720,
},
["Holding Hunting Horn [DNT]"] = {
373721,
},
["Cancelar Guardián de tú murlificado"] = {
373723,
},
["Marca de maldición de dragón exánime"] = {
373726,
373728,
373730,
},
["[DNT] Sefin - Murloc Cosmetic"] = {
373731,
},
["Aggro Ping"] = {
373732,
373749,
373755,
373758,
},
["Golpe de dragón"] = {
373733,
373735,
384978,
},
["Anulación de compañero"] = {
373736,
},
["Spear Impact [DND]"] = {
373738,
},
["Channel: Decay Missiles (DNT)"] = {
373741,
373743,
},
["Vástago sañoso"] = {
373748,
373751,
},
["Dragonriding: Anim Replacements [DNT]"] = {
373750,
},
["Phase: Blacktalons Stealthed"] = {
373752,
},
["[DNT] Bronze Dragon Transform"] = {
373754,
},
["Dragonriding: AdvFlyFlapUp (One-Shot) [DNT]"] = {
373757,
},
["DNT] RIVER RAPIDS RIDE VFX: Fish Caught Splash"] = {
373759,
},
["Prueba del Vacío"] = {
373764,
400885,
},
["Burbuja temporal"] = {
373773,
},
["Deadly Poison"] = {
373774,
},
["Cronoestabilización"] = {
373775,
},
["Carrying Dolphin [DNT]"] = {
373776,
},
["Prisión de piedras"] = {
373777,
},
["[DNT] Time Bubble Broken"] = {
373778,
},
["Start Event: Ride to Life Pools [DNT]"] = {
373779,
},
["Weakening Poison"] = {
373784,
},
["Light Handle [DND]"] = {
373787,
},
["Traslado en dragón al campo de batalla"] = {
373788,
},
["¡Puntilla usable!"] = {
373790,
},
["Common Handle [DND]"] = {
373791,
},
["Don't Shoot Me [DNT]"] = {
373794,
},
["Invocación de Encontrar huellas"] = {
373795,
},
["Reproducir escena: Encuentro con la Alianza"] = {
373796,
},
["Reproducir escena: Encuentro con la Horda"] = {
373797,
},
["Rastreador dos"] = {
373806,
},
["Invocar cebo"] = {
373811,
},
["Lure Summon Area Trigger"] = {
373816,
},
["Trabajo perturbado"] = {
373819,
385102,
},
["[DNT] Murloc You (H) - Idle Summon"] = {
373821,
},
["Celosía celestial"] = {
373822,
373836,
},
["[DNT] Murloc You (H) - Idle Summon - 2"] = {
373825,
},
["[DNT] Murloc You - Idle Summon - 4"] = {
373828,
},
["Conversation on Approach"] = {
373829,
},
["[DNT] Murloc You (A) - Idle Summon - 2"] = {
373830,
},
["[DNT] Murloc You (A) - Idle Summon"] = {
373831,
},
["Signal Flare [DNT]"] = {
373832,
},
["Llamada de Ysera"] = {
373834,
},
["Escena de experimento de campo en la Orilla Górloc"] = {
373837,
},
["Create Fire Pylon Area Trigger [DNT]"] = {
373838,
},
["Invocar a familiar de Naleidea punto 1"] = {
373839,
},
["Ilusión celestial"] = {
373840,
373903,
},
["Summon Naleidea's Familiar Aura"] = {
373842,
},
["Create Large Scenario Kill Credit Area Trigger"] = {
373843,
},
["Carga de Tyr"] = {
373846,
},
["[DND] Elementally Imbued Vision"] = {
373850,
377737,
},
["[DNT] Teleport to Gleamlet"] = {
373853,
},
["AICast: Cauterizar"] = {
373856,
},
["Magmamut fiel"] = {
373859,
},
["Amella Carrying Red Egg [DNT]"] = {
373860,
},
["[DND] Create Area Trigger - Chilling Winds"] = {
373863,
},
["Kill Credit Egg 5 [DNT]"] = {
373864,
},
["Cargado de tiempo"] = {
373866,
374309,
386355,
},
["[DNT] Boss Health"] = {
373867,
},
["Sentencia de botín de Tyr"] = {
373871,
},
["Moco chorreante"] = {
373872,
375318,
381770,
390210,
},
["Vigilancia de Tyr"] = {
373874,
373900,
374225,
},
["Cosmetic - Chains (Base -> Chest, Thinner, Straight)"] = {
373875,
},
["Sentencia de Tyr"] = {
373876,
373885,
374223,
456115,
456118,
},
["Cosas que lanzan los múrlocs"] = {
373877,
373878,
373879,
373880,
373881,
373882,
373883,
373884,
},
["[DNT] Ward"] = {
373888,
},
["[DNT] Ward Periodic"] = {
373889,
},
["[DND] Create Area Trigger - Dustcloud"] = {
373891,
},
["[DNT] Earth Props"] = {
373892,
},
["[PH] Swipe"] = {
373894,
},
["Putrefacción marchitadora"] = {
373896,
},
["[DNT] Ping Scaleguard"] = {
373901,
},
["Camino helado"] = {
373904,
},
["Abrasamiento celestial"] = {
373908,
},
["Energía celestial"] = {
373910,
},
["[DNT] Finduin's Armor"] = {
373911,
},
["Putregolpe"] = {
373912,
373915,
373917,
},
["[DNT] Gillvanas Shoots Bow - Missile"] = {
373916,
415632,
},
["Carrera terminada"] = {
373922,
373951,
},
["Escalofrío proliferante"] = {
373930,
},
["Escarcha profunda"] = {
373931,
373934,
},
["Derrumbamiento de tierra"] = {
373935,
},
["Bendición de Tyr"] = {
373937,
374085,
394716,
},
["Crédito de muerte de Emboscada I"] = {
373938,
},
["Ráfaga de podredumbre"] = {
373939,
373940,
373941,
454583,
},
["Tótem de ráfaga de podredumbre"] = {
373942,
373944,
373950,
},
["Sparring Aura: Attack1H - Faster [DNT]"] = {
373948,
1216540,
1245047,
1284957,
},
["[DNT] Missile: Summon Time Motes"] = {
373949,
},
["[DNT] Summon Time Mote"] = {
373952,
},
["[DND] Warded"] = {
373953,
},
["Engendrar salamandra"] = {
373954,
},
["Invocar salamandras"] = {
373955,
},
["[DNT] Pick Up Time Mote"] = {
373957,
},
["[DNT] Time Mote Power Bar Empty"] = {
373958,
},
["Dragonriding: AdvFlyForwardGlide [DNT]"] = {
373959,
},
["Fuerza en descomposición"] = {
373960,
373961,
374186,
387106,
387210,
396161,
454585,
},
["[DNT] Add Aura Stacks - Time Power (AOE +1)"] = {
373962,
},
["[DNT] Add Aura Stacks - Time Power (1)"] = {
373963,
},
["[DNT] Time Power"] = {
373965,
},
["Brúfalo tocado por la tormenta"] = {
373967,
},
["Puñalada misericorde"] = {
373978,
},
["Talismán de gracia del ancestro"] = {
373979,
},
["Pago de recompensa"] = {
373981,
373982,
373983,
373984,
},
["Puntilla de la mano izquierda"] = {
373986,
},
["Transformación de plantilla de dragón"] = {
373989,
373990,
373991,
374003,
374004,
},
["[DNT] Fire Energy Controller"] = {
373997,
},
["[DNT] Earth Energy Controller"] = {
373998,
},
["[DNT] Frost Energy Controller"] = {
373999,
},
["[DNT] Storm Energy Controller"] = {
374001,
},
["Ira corruptora"] = {
374002,
},
["Credit [ DNT]"] = {
374006,
},
["Transformación de Sabellian"] = {
374007,
374008,
374012,
374014,
374832,
398961,
398962,
405253,
},
["[DNT] Summon Spider"] = {
374010,
1285151,
1295184,
},
["Ráfaga verdeante"] = {
374019,
391198,
},
["Matanza abrasadora"] = {
374022,
374023,
374024,
374025,
375452,
376972,
376973,
392149,
392150,
392152,
392192,
392871,
},
["Convo"] = {
374026,
396504,
396506,
396507,
396511,
396512,
396513,
396515,
396517,
396518,
396519,
396521,
396522,
396523,
396524,
396525,
396526,
396527,
396565,
396566,
425066,
425068,
425069,
425070,
425071,
425072,
425074,
425075,
425079,
425080,
425081,
425082,
429549,
429550,
429551,
429552,
445683,
445684,
445685,
445686,
445687,
445688,
445689,
445690,
445691,
445725,
445728,
445729,
445730,
445732,
445735,
445737,
445738,
445739,
445747,
445750,
445752,
445753,
445755,
445756,
445758,
445759,
445760,
445761,
445782,
445783,
1241537,
1241538,
1241541,
1241551,
1241554,
1241558,
1241766,
1241782,
1241789,
1241868,
1241870,
1241876,
1241879,
1241881,
1241882,
1241893,
1242529,
1242531,
1242581,
1266995,
1266998,
1268688,
1268689,
1268695,
},
["[DNT] Spawn Proto Whelp"] = {
374027,
},
["KCtP: Items Investigated [DNT]"] = {
374028,
},
["Escurriposa domesticada"] = {
374032,
},
["Energía terránea"] = {
374033,
397198,
397199,
},
["Escurriposa azur"] = {
374034,
},
["Hachas meteóricas"] = {
374036,
374038,
},
["Hacha meteórica"] = {
374039,
374041,
374043,
375091,
375214,
375248,
},
["Transformación de Nozdormu"] = {
374040,
374042,
374044,
374046,
},
["[DNT] Scout 1 Kill Credit + Conversation"] = {
374047,
},
["Escurriposa verdeante"] = {
374048,
},
["[DNT] Scout 2 Kill Credit + Conversation"] = {
374051,
},
["Punto de caza de cara"] = {
374054,
},
["[DNT] Summon Drake"] = {
374060,
439703,
1256012,
},
["Aparición de jefe de recolección"] = {
374069,
},
["Rayarenas legado"] = {
374071,
},
["[DNT] Add Aura Stacks - Time Power (10)"] = {
374077,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["Soplo fulminante"] = {
374080,
},
["Vientos de Godoloto"] = {
374081,
},
["Generic - Quest Credit on Heal Proc 01 - Trigger Spell Aura"] = {
374083,
},
["[DNT] Deploy Instrument"] = {
374086,
},
["[DNT] Summon Instrument 1 - Enchanted Pickaxe"] = {
374089,
},
["Salamantra anciana"] = {
374090,
},
["Hanging [DNT]"] = {
374094,
},
["Salamantra escamacoral"] = {
374097,
},
["Salamantra tormentera"] = {
374098,
},
["Dead Centaur Investigated [DNT]"] = {
374099,
},
["Sendrax Tanks Beam [DNT]"] = {
374101,
},
["Book Toss [DNT]"] = {
374105,
},
["Channel: SitChairMed + Read (Reliquary) [DNT]"] = {
374107,
},
["[DNT] Abandon Quest 66006"] = {
374108,
},
["Poderío de Thassarian"] = {
374111,
},
["Transformación de Theramus"] = {
374115,
374116,
374120,
374121,
},
["[DNT] Accept RP"] = {
374119,
374529,
},
["Channel: Inspect Artifact (Dragon Tablet) [DNT]"] = {
374127,
},
["Channel: Hold Compass + TalkQuestion (Reliquary) [DNT]"] = {
374128,
},
["Vigilancia de botín de Tyr"] = {
374130,
},
["Carga de botín de Tyr"] = {
374131,
},
["Extracción de tormenta"] = {
374132,
},
["Intención de ruptura"] = {
374134,
387464,
388680,
388684,
388685,
388707,
},
["Babosa hirviente"] = {
374138,
},
["Velador vigilante"] = {
374139,
},
["Large Fire Area - Cosmetic"] = {
374141,
},
["Diluvio"] = {
374145,
374146,
374147,
409386,
429196,
1229074,
},
["Channel: Hold Compass + TalkQuestion (Explorer) [DNT]"] = {
374148,
},
["Channel: Read Floating Book (Reliquary) [DNT]"] = {
374151,
413975,
},
["Channel: Read Floating Book (Dragon) [DNT]"] = {
374153,
},
["Caparazónido"] = {
374155,
},
["Caracolemental viscoso"] = {
374157,
},
["Llevando un huevo imbuido"] = {
374160,
},
["Brote de línea Ley"] = {
374161,
},
["Caracol chatarrero"] = {
374162,
},
["Channel: Drink Bottle (Reliquary) [DNT]"] = {
374168,
},
["Channel: Hold Lantern (Reliquary) (Undead Female Only) [DNT]"] = {
374171,
},
["Mamut de pesca legado"] = {
374172,
},
["Drop Infused Egg [DNT]"] = {
374177,
},
["Start Conversation [DNT]"] = {
374187,
374240,
374279,
375003,
375290,
375780,
376407,
376689,
382943,
398579,
399991,
403004,
418797,
419394,
419439,
419550,
422406,
433479,
433480,
436083,
439080,
439140,
439145,
453353,
453851,
454217,
},
["Arcane Crystal Channel [DNT]"] = {
374189,
378878,
},
["Sartén sobre la cabeza"] = {
374190,
},
["Fishing (Tuskarr Pole + Highmountain Bobber) [DNT]"] = {
374191,
},
["Pinchazo con jabalina"] = {
374193,
},
["Mamut musgoso"] = {
374194,
},
["Huevo imbuido caído"] = {
374195,
},
["Portador caminante de las llanuras"] = {
374196,
},
["Dragonriding: CustomSpell01 [DNT]"] = {
374198,
},
["Fly Kite (To Target) [DNT]"] = {
374199,
},
["Jarabe rejuvenecedor"] = {
374203,
375852,
375881,
},
["Bestia de carga petrapiel de expedicionario"] = {
374204,
},
["Fly Kite (SitGround)(To Target) [DNT]"] = {
374205,
},
["Gorloc Water Cast [DNT]"] = {
374208,
},
["Channel: Hold Jewelry Box(Dragon) + TalkQuestion [DNT]"] = {
374209,
},
["Channel: Hold Duck Plushie + TalkQuestion [DNT] (Large Races not WAI)"] = {
374210,
},
["Channel: Make Explosive Duck [DNT]"] = {
374211,
},
["[DNT] Bronze Cast Omni"] = {
374212,
375514,
441567,
},
["Channel: Hold Duck Plushie (Explosive) + TalkQuestion [DNT]"] = {
374213,
},
["Llama Murglrn"] = {
374222,
387762,
387886,
},
["[DNT] Build boat  Kill Credit"] = {
374226,
},
["[DND] Create Area Trigger - Freezing Rain"] = {
374230,
},
["Llama murglrn"] = {
374231,
},
["Piedra de llamas"] = {
374232,
},
["Escalofrío de las profundidades"] = {
374233,
374249,
374250,
},
["Dragonriding: AdvFlyDownStart to AdvFlyDown (5s Max) [DNT]"] = {
374234,
},
["Channel: Wind from Target  [DNT]"] = {
374242,
},
["Purificación de Tyr"] = {
374243,
},
["Arroyo putrefacto"] = {
374245,
},
["Lizi, caminante espinatrueno"] = {
374247,
},
["Cosmetic - Invisibility - Naleidea Clone 1 Ready1H Breakable (Out of Combat)"] = {
374252,
374665,
},
["Cancelar invisibilidad de Naleidea I"] = {
374253,
},
["Enviar evento del juego"] = {
374254,
},
["Summon Familiar Point 2"] = {
374256,
374674,
374814,
},
["Summon Familiar Point 3"] = {
374257,
374679,
374820,
},
["DNT] Hazard Tornado Water Splash"] = {
374260,
},
["Vínculo profano"] = {
374261,
},
["Zancacuerno inquieto"] = {
374263,
},
["Inercia profana"] = {
374265,
},
["Fiebre del oro"] = {
374270,
},
["[DNT] Gelikyr Overlook Arcane Beam"] = {
374274,
},
["Magmamut furibundo"] = {
374275,
},
["DNT] Hazard Tornado Wind Burst"] = {
374276,
},
["Golpe letal mejorado"] = {
374277,
},
["Magmamut renovado"] = {
374278,
},
["Cancelar invisibilidad de Naleidea II"] = {
374280,
},
["Cancelar invisibilidad de Naleidea III"] = {
374281,
},
["[DNT] Ping Ward Bunny"] = {
374282,
},
["[DNT] Create Ward (Quest)"] = {
374285,
},
["Fabricar: putrefacción purificada"] = {
374287,
},
["Putrefacción purificada"] = {
374288,
374291,
374293,
},
["La llamada"] = {
374289,
392206,
},
["¡Quemado!"] = {
374294,
},
["[DNT] Time Restored"] = {
374296,
},
["[DNT] Time Punch"] = {
374297,
},
["Conversation Starter"] = {
374298,
374415,
},
["Channel: Sleep Zzz (With Aggro Change) - Submerged (Scale 2, Up 2)"] = {
374310,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 2)"] = {
374312,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 3, Up 3)"] = {
374313,
},
["Channel: Sleep (With Aggro Change) [DNT]"] = {
374314,
374315,
474367,
1217139,
1217140,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 4, Up 3)"] = {
374316,
},
["Channel: Sleep (With Aggro Change) - WHELP [DNT]"] = {
374317,
},
["Vista de Jurascama"] = {
374318,
},
["Channel: Hold Blacksmith Hammer [DNT]"] = {
374319,
},
["Destrozando gravilla"] = {
374321,
},
["Test (DNT)"] = {
374325,
1285448,
},
["[DNT] Baine Blrrgfin Outfit"] = {
374328,
},
["[DNT] Kill Credit: Shikaar Provisions"] = {
374330,
},
["[DNT] Druid Transform Visual"] = {
374333,
},
["Consortium Scene Credit [DNT]"] = {
374336,
},
["Energizar a Magmacolmillo"] = {
374338,
},
["Summon Bubbled Duckling [DNT]"] = {
374340,
374344,
},
["Bomba de energía"] = {
374341,
374343,
374350,
374352,
454366,
},
["Llamarada de renovación"] = {
374348,
374349,
},
["Flaming Missile [DNT]"] = {
374351,
},
["Bank Scene Credit [DNT]"] = {
374353,
},
["Golpes ardientes"] = {
374355,
374395,
374397,
374517,
374533,
374534,
374535,
375291,
375306,
377822,
377858,
},
["Ed Test"] = {
374356,
},
["Inn Scene Credit [DNT]"] = {
374357,
},
["Brotes de línea Ley"] = {
374360,
374362,
374364,
},
["Trigger Earth Mound - Boulder"] = {
374369,
},
["Halo perverso"] = {
374371,
374385,
},
["Hazard Whirling Updraft Visual [DNT]"] = {
374374,
},
["Borrasca de viento"] = {
374378,
},
["Asimilación"] = {
374383,
374407,
1300618,
1300686,
1300698,
},
["Tragar toxina de Corno"] = {
374389,
374405,
},
["Cornisapito tóxico"] = {
374390,
},
["Restauración del cuidaescamas"] = {
374392,
},
["Pisotón elemental"] = {
374393,
382792,
},
["Cosmetic - Invisibility - Naleidea Clone 2 Ready1H Breakable (Out of Combat)"] = {
374394,
374675,
},
["Cosmetic - Invisibility - Naleidea Clone 3 Ready1H Breakable (Out of Combat)"] = {
374396,
374681,
},
["¡Y, de repente, ovejas!"] = {
374402,
384017,
384018,
},
["Salto Arcano"] = {
374403,
383960,
460312,
460314,
460322,
460323,
460325,
460327,
1286675,
},
["Trigger Earth Mound - Launch Salvo"] = {
374409,
},
["Tentáculo de magma"] = {
374410,
},
["Mostrar zona de impacto de roca"] = {
374411,
},
["Aceptar Cámara Petraescarcha"] = {
374413,
390962,
391016,
},
["[DNT] Ping Hourglass"] = {
374416,
},
["¡Peñasco!"] = {
374418,
394778,
},
["Launch Boulder (At me!)"] = {
374419,
},
["Summon Boulder Bunny"] = {
374420,
},
["[DNT] Close Rift A"] = {
374422,
},
["Agitación violenta"] = {
374430,
374431,
374432,
},
["Energizar convergencia"] = {
374433,
381578,
},
["10.0 Jewelcrafting - Recipe Template (DNT)"] = {
374436,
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
["Suelo en erupción"] = {
374471,
374854,
},
["Engaste de medallón escalonado"] = {
374472,
376381,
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
["Cadena derribadora"] = {
374482,
374487,
441399,
},
["Polvo de salvadera"] = {
374483,
},
["Garra"] = {
374484,
1232545,
1278149,
},
["Flujo de magma"] = {
374485,
374492,
374500,
374505,
392438,
394337,
394338,
394339,
394343,
394349,
394359,
409270,
409271,
409273,
409275,
},
["Ídolo de la Protectora"] = {
374486,
376642,
376837,
},
["Ídolo del Tejehechizos"] = {
374488,
376640,
376836,
},
["Ídolo de la Soñadora"] = {
374490,
376638,
376835,
},
["Ídolo del Guardián de la Tierra"] = {
374493,
376636,
376666,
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
376308,
},
["Reata elemental"] = {
374499,
375323,
},
["Gargantilla de protección"] = {
374501,
375218,
375285,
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
["Start: Boat Approach RP [DNT]"] = {
374513,
374515,
383044,
383045,
},
["Vástago ámbar con joyas"] = {
374516,
375710,
},
["Prisma de proyección"] = {
374518,
374957,
},
["Kill Credit: Shrub Pruned [DNT]"] = {
374520,
},
["[DNT] Digging"] = {
374521,
398733,
441900,
1304194,
},
["Ofrenda con joyas"] = {
374522,
},
["Picadura punzante"] = {
374523,
},
["Probando el orbe de piedra primigenia"] = {
374524,
},
["Prisma convergente"] = {
374525,
376088,
},
["[DNT] Channel the Earth Key Cancel"] = {
374527,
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
["Atando"] = {
374539,
440761,
1233302,
1290665,
},
["Lupa de margen magnífica"] = {
374540,
},
["Lentes de aumento de alexstraszita"] = {
374542,
},
["Ráfaga de descomposición"] = {
374544,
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
["Energizar fuego"] = {
374559,
374673,
403670,
406716,
},
["[DNT] Cancel All Channeled Spells"] = {
374560,
},
["Orbe relampagueante"] = {
374575,
374620,
391265,
391267,
394719,
394723,
394726,
395345,
395376,
},
["Spell Effect - Thunderstorm - Cosmetic"] = {
374576,
},
["Revoloteo evasivo"] = {
374578,
},
["Small Fire Area - Cosmetic"] = {
374580,
},
["Poder de la forja"] = {
374586,
374594,
374634,
374635,
374714,
374723,
},
["[DNT] Bound Shader"] = {
374589,
},
["Tirar con fuerza"] = {
374599,
1263586,
},
["Castaña"] = {
374600,
},
["Carga lateral de Wrathion"] = {
374601,
},
["[DNT]Titan Keeper 2 Stun"] = {
374602,
},
["[DNT]Remove Keeper 2 Aura"] = {
374603,
},
["Difusor de humo"] = {
374604,
},
["Permanent Feign Death (Burning)"] = {
374605,
},
["Calmado"] = {
374607,
},
["Channel: Fire Pillar (Small) [DNT]"] = {
374611,
421221,
},
["Borrasca creciente"] = {
374616,
374617,
},
["Espina afilada"] = {
374619,
},
["Ataduras de Escarcha"] = {
374623,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["Prospección de las Islas Dragón"] = {
374627,
},
["Neblina helada"] = {
374628,
},
["Crear calco de tablilla"] = {
374629,
},
["[DNT] Cross Over"] = {
374630,
},
["[DNT] Cancel All Convos"] = {
374636,
377968,
386442,
394610,
396426,
444813,
449243,
473049,
1233410,
1234089,
1238139,
1282239,
1282242,
1293566,
},
["Martillo llameante"] = {
374640,
374641,
},
["Transformación de fuego"] = {
374645,
},
["Transformación de hielo"] = {
374646,
},
["Transformación de tierra"] = {
374648,
},
["Transformación de tormenta"] = {
374649,
},
["Salva de microespinazo"] = {
374650,
},
["Nieve cegadora"] = {
374658,
},
["Bibelot del Vuelo Rojo"] = {
374660,
},
["Bibelot del Vuelo Bronce"] = {
374661,
},
["Bibelot del Vuelo Verde"] = {
374662,
},
["Bibelot del Vuelo Azul"] = {
374663,
},
["Summon Familiar Point 1 Q4"] = {
374664,
},
["Bibelot del Vuelo Negro"] = {
374666,
},
["Aniquilación de fuerza de vendaval"] = {
374667,
374796,
381915,
381918,
},
["[DNT] Add to Scenario"] = {
374668,
},
["¡Zumba libre!"] = {
374670,
374671,
},
["Near the Lake [DNT]"] = {
374672,
},
["Zorig ve la lanza"] = {
374676,
},
["Cancel Bee Release Aura [DNT]"] = {
374677,
},
["Selección definitiva"] = {
374680,
},
["Kill Credit: Wheel [DNT]"] = {
374682,
},
["Kill Credit: Weeds 01 [DNT]"] = {
374683,
},
["Kill Credit: Banner [DNT]"] = {
374684,
},
["Kill Credit: Fallen Leaves [DNT]"] = {
374685,
},
["Kill Credit: Repair Wagon [DNT]"] = {
374686,
},
["Ruptura sísmica"] = {
374687,
374689,
374691,
374693,
374694,
374696,
374705,
374707,
375453,
381638,
381639,
462541,
462552,
462554,
462558,
462562,
462578,
462579,
},
["Avance a la Cámara Petraescarcha"] = {
374688,
},
["Abandonar Cámara Petraescarcha"] = {
374690,
},
["Taxi hacia abajo desde el Santuario Sombreado hasta la Rama Ancestral"] = {
374692,
},
["Taxi hacia arriba desde la Rama Ancestral hasta el Santuario Sombreado"] = {
374695,
},
["Time Buddies! [DNT]"] = {
374697,
374698,
374700,
374827,
374828,
397067,
397068,
397070,
397072,
400056,
},
["Montando en Aronus"] = {
374701,
},
["Cancelar Montando en Aronus"] = {
374702,
},
["Nope! [DNT]"] = {
374703,
},
["Enfoque ígneo"] = {
374704,
375055,
375056,
375558,
384019,
384047,
396332,
396445,
437458,
},
["Ráfaga pirética"] = {
374706,
},
["Dragonriding: AdvFlyFlapUp [DNT]"] = {
374708,
},
["Brincárboles perdido en el tiempo"] = {
374710,
},
["[DNT] Clear Fiery Focus"] = {
374712,
},
["Golpe en el corazón mejorado"] = {
374717,
},
["Subducción de magma"] = {
374718,
374724,
},
["Pisotón acuciante"] = {
374720,
374727,
374729,
374731,
},
["Fortificación sangrienta"] = {
374721,
},
["On Abandon Cleanup [DNT]"] = {
374725,
},
["Evitar Ráfaga de velocidad"] = {
374726,
},
["Escena: Soplando el cuerno de dragón"] = {
374728,
},
["Bendición de la Devoradora de Tormentas"] = {
374730,
},
["Telaraña de aniquilación"] = {
374732,
},
["Pistacho"] = {
374734,
},
["Huesos reforzados"] = {
374737,
},
["Soltar red amplia"] = {
374738,
},
["Hunting Party 001 Aura"] = {
374740,
},
["Channel: Wind Orb (From Ground) [DNT]"] = {
374744,
},
["Fertile Soil Ping [DNT]"] = {
374746,
},
["Perseverancia de la Espada de Ébano"] = {
374747,
374748,
},
["[DNT] Net Visual"] = {
374749,
},
["On Fail, Reset Player [DNT]"] = {
374750,
},
["Espíritu de la marea"] = {
374751,
},
["[DNT] Fish Caught Aura"] = {
374752,
390889,
},
["Espíritu de polvo"] = {
374755,
},
["Bronze Beam on Soil [DNT]"] = {
374757,
},
["Ice Plow Visual"] = {
374758,
},
["Summon Soil Bunny [DNT]"] = {
374760,
},
["Beaver Setup [DNT]"] = {
374764,
},
["Regurgitar ácido"] = {
374765,
},
["Teleport to Black Wagon Flight [DNT]"] = {
374766,
},
["Watering Soil Bunny [DNT]"] = {
374768,
},
["Channel: Wind Pillar/Tornado [DNT]"] = {
374770,
},
["Soil Bunny Becomes Plant [DNT]"] = {
374771,
420570,
},
["Escamas brillantes"] = {
374778,
392622,
},
["Barrera primigenia"] = {
374779,
},
["Energizar tormenta"] = {
374780,
},
["Energizar hielo"] = {
374781,
},
["Energizar tierra"] = {
374782,
},
["10.0 Jewelcrafting Equipped Gem Tracker (DNT)"] = {
374783,
},
["Soil Bunny Growth [DNT]"] = {
374784,
},
["Soil Bunny Grows [DNT]"] = {
374785,
},
["[DNT] Flying Deathing - Wings"] = {
374786,
},
["Red Dragonflight WQ Complete [DNT]"] = {
374787,
},
["Ataque imbuido"] = {
374789,
},
["[DNT] Ordered Conversation Script"] = {
374791,
1255279,
1287022,
},
["First Anchor Conversation"] = {
374793,
},
["Second Anchor Conversation"] = {
374794,
},
["Third Anchor Conversation"] = {
374795,
},
["Permitir objetivos de bonificación de caza"] = {
374800,
},
["Kill Credit - Seeds Planted [DNT]"] = {
374801,
},
["Summon Familiar Point 1 Q5"] = {
374802,
},
["[DNT] Aggro Tarasek"] = {
374804,
},
["¡Atácame!"] = {
374805,
},
["[DNT] Start Gleamlet Story"] = {
374807,
},
["[DNT] Start Gleamfisher Story"] = {
374808,
},
["[DNT] Kill Credit - Locus Found"] = {
374815,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["Llamada de céfiro"] = {
374823,
374852,
374853,
},
["Bombardeo de viento"] = {
374824,
374829,
374831,
},
["Vaeros Carrying Whelp [DNT]"] = {
374830,
},
["Fallo en geoescáner"] = {
374833,
},
["[DNT] Send Conditioned Event"] = {
374834,
392373,
392379,
},
["Invocar buitre domesticado"] = {
374835,
400575,
},
["Espíritu de llamarada"] = {
374840,
},
["[DNT] RIVER RAPIDS RIDE: Boat Animation"] = {
374848,
},
["[DND] Water Elemental Channel"] = {
374850,
},
["Summon Vulture [DNT]"] = {
374851,
},
["[DNT] Grove Defense Conversation"] = {
374857,
},
["[DNT]Titan Lightball Deactivated Aura"] = {
374858,
},
["Cambio primigenio"] = {
374861,
},
["Carga de fuerza de vendaval"] = {
374863,
374890,
},
["Ruptura primigenia"] = {
374864,
},
["Restablecer jugador"] = {
374866,
},
["Ride with Gerithus Cover Spell [DNT]"] = {
374867,
385319,
},
["Invocar vehículo de Gerithus"] = {
374869,
385318,
},
["Forzar lanzamiento de controlador de Presa del castor"] = {
374870,
},
["Skip Race Quest [dnt]"] = {
374871,
374904,
374905,
374910,
},
["[DND] Summon Mini-Boss Water 01"] = {
374877,
},
["[DND] Summon Mini-Boss Earth 01"] = {
374878,
},
["[DND] Summon Mini-Boss Fire 01"] = {
374879,
},
["[DND] Summon Mini-Boss Branching"] = {
374880,
},
["Dominancia de llamas"] = {
374881,
396056,
396062,
396105,
396106,
},
["Misil de castor"] = {
374882,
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
["Invocar vehículo de Merithra"] = {
374891,
},
["Posesión más valiosa"] = {
374893,
},
["Luvvy"] = {
374895,
},
["Intermedio 01"] = {
374897,
},
["[DNT] AI Cast"] = {
374899,
403885,
403892,
403901,
403904,
404704,
422991,
450367,
474495,
1235046,
},
["Microexplosión"] = {
374900,
374911,
388782,
},
["[DNT]Reactivate Titan Lightball"] = {
374903,
},
["Enamorado"] = {
374906,
},
["Dominancia de escarcha"] = {
374916,
396072,
396074,
396108,
396109,
},
["Dominancia de tierra"] = {
374917,
396067,
396068,
396085,
396098,
},
["Dominancia de tormenta"] = {
374918,
396076,
396077,
396111,
396113,
},
["[DNT] Kill Credit: Totem Placed"] = {
374919,
},
["[DNT] Return Artifact"] = {
374920,
},
["Tirón de arpón"] = {
374924,
1263604,
},
["Establecer mapa de piedra angular: Puerto de Hierro"] = {
374925,
},
["Establecer mapa de piedra angular: Terminal Malavía"] = {
374926,
},
["Longitud de la cuerda de arpón"] = {
374928,
1263677,
},
["Encarnación llameante"] = {
374929,
374930,
374931,
427948,
427957,
427960,
},
["Exclusión de Encarnación llameante"] = {
374932,
},
["Encarnación congelada"] = {
374933,
374934,
374935,
},
["Exclusión de Encarnación congelada"] = {
374936,
},
["Encarnación tectónica"] = {
374937,
374938,
374939,
},
["Exclusión de Encarnación tectónica"] = {
374940,
},
["Encarnación atronadora"] = {
374941,
374942,
374943,
},
["Exclusión de Encarnación atronadora"] = {
374944,
},
["Beneficios primigenios"] = {
374945,
395009,
},
["Monstruos de intermedio eliminados"] = {
374946,
374947,
},
["Mover al centro"] = {
374948,
423676,
1227640,
1227963,
},
["Intermedio 02"] = {
374949,
},
["[DNT] Summon Scaleguard"] = {
374950,
397745,
},
["El pez contraataca"] = {
374952,
},
["Egg Wagon Encounter 01 Completed [DNT]"] = {
374955,
},
["Egg Wagon Encounter 02 Completed [DNT]"] = {
374956,
},
["Escudo de Sabellian"] = {
374958,
},
["Proyección prismática"] = {
374959,
},
["Channel: Wind to Target (Orb) [DNT]"] = {
374960,
},
["[DNT] Dummy Dest Select"] = {
374964,
408076,
},
["Channel: Wind Orb Move to Target [DNT]"] = {
374965,
},
["El pez se aleja"] = {
374967,
386349,
},
["Espiral temporal"] = {
374968,
375226,
375229,
375230,
375234,
375238,
375240,
375252,
375253,
375254,
375255,
375256,
375257,
375258,
},
["Forjatormenta"] = {
374969,
375209,
375211,
375212,
375213,
375241,
375243,
375244,
375957,
375958,
377994,
377995,
381698,
},
["[DNT] Periodic Summon Attackers"] = {
374972,
374973,
374974,
374976,
},
["Hunting Party 001 Phase Aura"] = {
374975,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["Hálito de muerte"] = {
374982,
375309,
375435,
375468,
375756,
386928,
469060,
469063,
},
["[DNT] Ohn'ahra Ritual"] = {
374984,
374987,
374988,
374995,
374996,
},
["Channel: Wind to Target (Chest to Chest) [DNT]"] = {
374985,
},
["Cerradura temporal bronce"] = {
374990,
375012,
},
["Viaje recién completado"] = {
374991,
},
["[DNT] Q2ABC Accept Conversation"] = {
374992,
429800,
},
["Furia de la forja"] = {
374993,
376043,
376089,
376090,
376124,
376125,
376157,
},
["Rebobinado bronce"] = {
374994,
375585,
},
["Impaled Furbolg Visual (DNT)"] = {
374997,
},
["Señor Trompetilla"] = {
374998,
},
["[DNT] Trigger Seshteng Clone"] = {
374999,
},
["Activación de tomo Arcano"] = {
375000,
},
["Charla de emociones"] = {
375002,
},
["Arcane Protector Knockback [DNT]"] = {
375004,
},
["[DNT] Hold Fish Bag"] = {
375006,
},
["[DNT] Energy Controller"] = {
375013,
376225,
387658,
420044,
421449,
436590,
442516,
471505,
474349,
1217202,
1219441,
1225414,
1239034,
1246122,
1257203,
1257511,
1257527,
1290425,
},
["Channel: Earthquake Punch [DNT]"] = {
375014,
},
["Senda de relámpagos"] = {
375016,
375018,
375020,
375022,
379050,
},
["Puñetazo terremoto"] = {
375017,
},
["Jeweler's Specs T2 Test"] = {
375023,
},
["Permanent Feign Death (Impaled)"] = {
375026,
},
["Summon: Egg Wagon [DNT]"] = {
375028,
},
["Channel: Earthquake Tremors [DNT]"] = {
375029,
},
["[DNT] Absorbing Boon"] = {
375030,
},
["Summon Random Gem (DNT)"] = {
375031,
},
["Asalto de Kurog"] = {
375032,
},
["Escolta de carromato"] = {
375034,
},
["Llamafantasmal"] = {
375035,
},
["Tomo turbulento"] = {
375036,
},
["[DNT] Imbu Headdress"] = {
375037,
},
["Make Sabellian Guardian Cast Shield [DNT]"] = {
375038,
},
["Dragon Shovel Long [DNT]"] = {
375039,
},
["Make Sabellian Guardian Stop Shield [DNT]"] = {
375040,
},
["Dragonspawn Herbalism Straw Hat [DNT]"] = {
375042,
381260,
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
["End Event [DNT]"] = {
375062,
392062,
},
["Gafas de sol \"con bisutería\""] = {
375063,
},
["Lanzamiento de magma"] = {
375064,
375067,
375068,
375071,
},
["Tuskarr Carry Wood [DNT]"] = {
375070,
},
["[DNT]Water Elemental Beam"] = {
375073,
},
["Progreso de la cacería de centauros pequeño"] = {
375077,
},
["Llave de la barrera de la cámara"] = {
375078,
},
["Furia giratoria"] = {
375079,
375080,
},
["[DNT]Water Elemental Area Trigger Visuals"] = {
375081,
},
["Arañita"] = {
375083,
452226,
},
["Aladeseo fénix"] = {
375084,
},
["Alacinérea"] = {
375085,
},
["Ira de dragón"] = {
375087,
375088,
},
["Gerald"] = {
375089,
},
["Iggy"] = {
375090,
408961,
},
["Cosmetic - Love - Mini Heart"] = {
375093,
1304236,
},
["Rasgar tendón"] = {
375094,
},
["Ballesta huesoforjado"] = {
375102,
},
["Botas de cuero de pionero"] = {
375103,
},
["Guardamuñecas de cuero de pionero"] = {
375104,
},
["Guerrera de cuero de pionero"] = {
375105,
},
["Botas de escamas de quemasendas"] = {
375106,
},
["Brazales de escamas de quemasendas"] = {
375107,
},
["Jubón de escamas de quemasendas"] = {
375108,
},
["Pechera ligada a la vida"] = {
375109,
},
["Botas ligadas a la vida"] = {
375110,
},
["Guantes ligados a la vida"] = {
375111,
},
["Gorro ligado a la vida"] = {
375112,
},
["Calzas ligadas a la vida"] = {
375113,
},
["Hombreras ligadas a la vida"] = {
375114,
},
["Cinturón ligado a la vida"] = {
375115,
},
["Ataduras ligadas a la vida"] = {
375116,
},
["Malla de anillas tocada por las llamas"] = {
375117,
},
["Botines tocados por las llamas"] = {
375118,
},
["Manoplas tocadas por las llamas"] = {
375119,
},
["Casco tocado por las llamas"] = {
375120,
},
["Musleras tocadas por las llamas"] = {
375121,
},
["Bufas tocadas por las llamas"] = {
375122,
},
["Cadena tocada por las llamas"] = {
375123,
},
["Puños tocados por las llamas"] = {
375124,
},
["Arco de los cazadores de dragones"] = {
375125,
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
375159,
377708,
},
["Parche de armadura intoxicado"] = {
375160,
},
["Refuerzo para armadura escarchado"] = {
375161,
},
["Refuerzo para armadura feroz"] = {
375162,
},
["Refuerzo para armadura reforzada"] = {
375164,
},
["Tambores forrados de cuero"] = {
375168,
},
["Tienda gnoll"] = {
375171,
},
["Puf colmillarr"] = {
375172,
376751,
},
["Pellejo de costrapétrea"] = {
375173,
},
["Pellejo de ricaciénaga"] = {
375174,
},
["Pellejo furioso"] = {
375176,
},
["Escamas de brillo terrestre"] = {
375178,
},
["Escamas de congelamiento"] = {
375179,
},
["Escamas furiosas"] = {
375180,
},
["Cesta de flores"] = {
375181,
},
["Paquete resistente"] = {
375182,
},
["Gorro de desollador"] = {
375183,
1237569,
},
["Protector de joyero"] = {
375184,
},
["Guantes protectores"] = {
375185,
},
["Guardapolvo resistente"] = {
375186,
},
["Delantal de herrería"] = {
375187,
},
["Sombrero de alquimista"] = {
375188,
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
375197,
377075,
377079,
381424,
},
["Tomo necromarchito"] = {
375199,
},
["Destripe de garfa"] = {
375201,
454613,
},
["[DNT] Fish Storytime Choice"] = {
375203,
},
["Magma líquido ardiente"] = {
375204,
},
["[DNT]Transform Water Elementals"] = {
375206,
},
["Elemental Stomp - Jump Land"] = {
375207,
382806,
},
["Protección contra lanzamiento de magma"] = {
375210,
},
["Berrido estridente"] = {
375216,
},
["[DNT]Water Walk Draenor Water Elementals"] = {
375217,
},
["Ataque Nokhud"] = {
375221,
},
["Pétalo"] = {
375223,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["Send Event Credit Large"] = {
375225,
},
["[DND] Earth Elemental Channel"] = {
375231,
},
["Elementos durmientes"] = {
375233,
},
["Salamantra perdida en el tiempo"] = {
375235,
},
["[DNT] Close Rift"] = {
375239,
435396,
},
["Salamantra rosa"] = {
375242,
},
["Vendimática n.º VI"] = {
375246,
},
["Rociado de lava"] = {
375247,
375251,
388296,
458636,
458638,
},
["Catarata"] = {
375250,
375274,
375275,
403529,
456274,
456277,
456280,
458452,
},
["Esencia de descomposición"] = {
375259,
},
["Materializar llamas"] = {
375265,
},
["Piloto"] = {
375266,
},
["Puliendo la guardia del Santuario Rubí"] = {
375269,
},
["Send Event - Bait"] = {
375271,
},
["Summon Area Trigger"] = {
375272,
},
["Polished! [DNT]"] = {
375277,
425224,
},
["Cañonazo abrasador"] = {
375279,
375280,
375281,
375282,
375283,
375286,
},
["Matar cordero perdido"] = {
375284,
},
["Fireball (TEST) - ML"] = {
375287,
},
["[DNT]Water Elemental Beam Aura Cancel"] = {
375288,
},
["Filo grabado"] = {
375289,
375293,
},
["[DNT] Summon Deep Wyrm"] = {
375294,
},
["Frasco de agua"] = {
375295,
},
["Golpe imbuido"] = {
375296,
375363,
},
["Mochila alada Garranegra"] = {
375298,
},
["Cadena del cofre del Guardián de la Tierra"] = {
375300,
375301,
375304,
375305,
376895,
393152,
},
["Aliento de ráfaga"] = {
375303,
375307,
375348,
375349,
376580,
377179,
377180,
384997,
},
["[DNT] Ping RP"] = {
375308,
375862,
},
["Cría de ánade real"] = {
375312,
},
["Fishing (Mechagon Pole + Azsuna Bobber) [DNT]"] = {
375314,
},
["[DNT] On Abandon, Reset"] = {
375315,
375334,
1220792,
},
["Conversation [DNT]"] = {
375316,
447928,
449894,
449898,
449899,
449900,
449901,
462649,
462650,
466430,
467136,
467147,
470150,
470151,
470180,
470181,
470191,
1213802,
1213806,
1213807,
1213808,
1213828,
1213880,
1213881,
1213944,
1213949,
1213962,
1241428,
1254361,
1256878,
1266186,
},
["C.U.A.C."] = {
375321,
382332,
},
["[DNT] Burst!"] = {
375325,
},
["Cofre del Guardián de la Tierra"] = {
375326,
393221,
393252,
},
["Aliento tectónico"] = {
375327,
375341,
376677,
},
["[DNT] Empty Energy"] = {
375328,
},
["Canalización de viento"] = {
375329,
},
["Reata elemental - Llama potenciada"] = {
375335,
},
["Patito perdido en el tiempo"] = {
375336,
},
["[DNT] Ping Rymek"] = {
375340,
},
["Reata elemental - Aire potenciado"] = {
375342,
},
["Reata elemental - Escarcha potenciada"] = {
375343,
},
["Pato veridiscente"] = {
375344,
},
["Reata elemental - Tierra potenciada"] = {
375345,
},
["Aliento oceánico"] = {
375351,
375353,
376670,
},
["[DNT] Kill the Wind"] = {
375354,
},
["Pato perdido en el tiempo"] = {
375355,
},
["Piedra de hogar de Caminante del Tiempo"] = {
375357,
},
["[DNT] Generic Sound Squisher - Creature Crusher"] = {
375362,
},
["[DNT] Generic Sound Squisher - Waterfall Silencer"] = {
375364,
},
["Regénesis"] = {
375365,
383191,
},
["[DNT] Instant Transform"] = {
375367,
},
["Cosmetic - Invisibility - Naleidea Clone 4 Ready1H Breakable (Out of Combat)"] = {
375368,
},
["Anillo de ánimo maravilloso"] = {
375369,
},
["Move On [DNT]"] = {
375371,
},
["Runa de truenos"] = {
375373,
},
["Morriña"] = {
375374,
},
["Activar runas"] = {
375375,
},
["Pezuñauxilio"] = {
375378,
},
["Humo de carbón"] = {
375380,
},
["Botiquín"] = {
375381,
},
["Kill credit: Ch 03 - 06 -  Funeral Offering"] = {
375382,
},
["[DNT] Ping Murloc"] = {
375383,
},
["[DNT] Hourglass Beam"] = {
375386,
},
["Lanza de esquisto"] = {
375387,
},
["Corriente pulsante"] = {
375388,
375389,
},
["Quitar malas hierbas"] = {
375390,
375531,
375532,
415165,
452941,
462611,
},
["Que nieve"] = {
375391,
},
["Pulling Weeds [DNT]"] = {
375392,
415162,
453418,
1270896,
},
["Corazón de fuego de llama perpetua"] = {
375393,
},
["Maravillosamente inactivo"] = {
375394,
},
["Chispa de fuego de llama perpetua"] = {
375395,
375396,
},
["Rearmar apresurado"] = {
375398,
},
["[DNT] - Invisible Suicide - Part 1"] = {
375400,
},
["Espíritu aventurero"] = {
375402,
},
["Desenfreno furioso"] = {
375403,
},
["Look for Things [DNT]"] = {
375404,
},
["[DNT] - Invisible Suicide - Part 2"] = {
375405,
},
["Baluarte Obsidiana"] = {
375406,
},
["Defensa lista"] = {
375407,
},
["[DNT] Summon Ysera"] = {
375410,
},
["Ave de nido plumanegra"] = {
375413,
},
["Acuagiro"] = {
375414,
},
["10.0 Thaldraszus - Main - Ch05 - Race - Speed bump LARGER - KRB"] = {
375415,
},
["Runa de Tierra"] = {
375418,
},
["Runa de Escarcha"] = {
375421,
},
["Garratormenta"] = {
375423,
},
["[DNT] Spawn Lasher"] = {
375425,
},
["Hálito vital"] = {
375426,
375427,
375523,
375743,
386927,
},
["Despertar las llamas"] = {
375428,
375429,
376922,
384118,
},
["Invocar a Puyazo Chispaplan"] = {
375440,
375442,
},
["Barrido apaleador"] = {
375443,
},
["Martillo cargado de magma"] = {
375444,
},
["Plumabrillante"] = {
375448,
},
["Invocar a Wimsy Chismepiñón"] = {
375454,
375456,
},
["Rabieta escalofriante"] = {
375457,
375458,
},
["Magma viscoso"] = {
375460,
},
["zOld - [PH] White Woodpecker (REUSE)"] = {
375464,
},
["Ofrenda de Sansok"] = {
375466,
},
["Ofrenda de la khanam Matra"] = {
375470,
},
["Pegote de magma"] = {
375471,
375483,
375489,
},
["Ofrenda de Tigari"] = {
375472,
},
["Nadaspalda roemadera"] = {
375473,
},
["Fogonazos cauterizantes"] = {
375485,
375487,
},
["Portal de bronce"] = {
375488,
},
["Somnius"] = {
375496,
414994,
},
["Vientos encantados"] = {
375497,
},
["Buckie"] = {
375499,
},
["Centinela de llamas"] = {
375503,
375575,
375578,
},
["Llamar a la tormentilla"] = {
375504,
},
["[DND] Create Area Trigger - Fire in the skies"] = {
375505,
},
["Rugido de exaltación"] = {
375507,
375508,
},
["Emmah"] = {
375511,
},
["Invocar a Dormilona"] = {
375512,
376779,
},
["Invocar a Cascarrabias Llavenigma"] = {
375513,
376026,
},
["Invocar a Maddoc Coseaguja"] = {
375515,
375516,
},
["Vuelo extendido"] = {
375517,
},
["Kill Credit: Weeds 02 [DNT]"] = {
375518,
},
["Kill Credit: Weeds 03 [DNT]"] = {
375519,
},
["Magia innata"] = {
375520,
},
["[DNT] Ping Dragons"] = {
375526,
},
["Forjador de montañas"] = {
375528,
},
["[DNT]Primalist Water Sphere FX"] = {
375530,
},
["Speed 1 [DNT]"] = {
375533,
},
["Patos"] = {
375536,
},
["[DNT] Channel: Water to Target"] = {
375540,
},
["Exuberancia"] = {
375542,
},
["Resistencia inherente"] = {
375544,
387227,
},
["Speed 2 [DNT]"] = {
375545,
},
["Speed 3 [DNT]"] = {
375546,
},
["Speed 4 [DNT]"] = {
375548,
},
["[DNT]Bunny Dummy Cave Aura"] = {
375552,
},
["Crinberilo"] = {
375553,
},
["Tótem de tormenta de viento"] = {
375555,
375559,
375571,
},
["Crecimiento exuberante"] = {
375561,
},
["Impaled by Djaradin Spear [DNT]"] = {
375563,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["Potrillo vorquin perdido en el tiempo"] = {
375567,
},
["Lanzar rastrillo"] = {
375570,
},
["¡Resbaladizo!"] = {
375572,
},
["Focos de vida"] = {
375574,
},
["Fuego interior"] = {
375577,
387017,
},
["Vapor hirviente"] = {
375579,
},
["Embate de céfiro"] = {
375580,
376099,
376106,
376107,
376109,
376111,
376114,
389790,
390136,
},
["Portal infinito"] = {
375584,
375588,
},
["Dragonriding: AdvFlyLeft [DNT]"] = {
375586,
},
["Resguardo de vapor"] = {
375587,
375594,
},
["[DNT] Rescuing Lukh"] = {
375589,
},
["Suelo de lava"] = {
375590,
375592,
375612,
452475,
452476,
462441,
},
["Ráfaga babosa"] = {
375591,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["Crecimiento errático"] = {
375596,
375602,
375606,
},
["Gran ventisca"] = {
375599,
375621,
376671,
},
["Pallibrius"] = {
375600,
414979,
},
["Astillar"] = {
375605,
383455,
},
["Magia azul hirviente"] = {
375607,
},
["Invocar suelo de lava"] = {
375611,
445905,
},
["Enfoque congelado"] = {
375617,
},
["Carga ionizada"] = {
375620,
375630,
375631,
375634,
375637,
376581,
381401,
},
["Egg Wagon Dies [DNT]"] = {
375623,
},
["Gain Egg Wagon Death Area Trigger [DNT]"] = {
375624,
},
["Orbes de llamas"] = {
375632,
410542,
429875,
},
["[PH] Orb Spell"] = {
375635,
375640,
375641,
375643,
},
["Egg Wagon Death Ping [DNT]"] = {
375639,
},
["Kobaldt"] = {
375642,
},
["[PH] Brown Flowered Porcupine"] = {
375644,
},
["Arenas flotantes"] = {
375646,
},
["Erupción salvaje"] = {
375647,
375650,
375652,
412413,
412417,
412419,
},
["Arenas potenciadoras"] = {
375648,
375651,
},
["Suelo imbuido"] = {
375649,
},
["Sacudida estática"] = {
375653,
375715,
381614,
467297,
471089,
1280960,
},
["Flying Creatures: FlySitGroundDown  [DNT]"] = {
375658,
},
["On Start [DNT]"] = {
375661,
395850,
},
["Egg Wagon Death Insurance Ping [DNT]"] = {
375662,
},
["Dragonriding: Settle (One-Shot) [DNT]"] = {
375663,
},
["[DNT] Ezrigeth Personal Phase"] = {
375665,
},
["Dragonriding : FlyToGroundSettle [DNT]"] = {
375666,
},
["Gnoll 01 Hit [DNT]"] = {
375667,
},
["Gnoll 02 Hit [DNT]"] = {
375668,
},
["[DND] Create Area Trigger - Turret"] = {
375669,
},
["Aterrizando"] = {
375670,
400894,
},
["Grillete de hielo"] = {
375671,
},
["Gnoll 03 Hit [DNT]"] = {
375673,
},
["Sneaky Phial Duration Enforcer (DNT)"] = {
375674,
},
["[DNT] Cancel Personal Phase"] = {
375675,
},
["Enviar familiar"] = {
375676,
},
["On Ready[DNT]"] = {
375677,
},
["Remove all Debuffs [DNT]"] = {
375678,
},
["Read Magical Tome(01) (ChannelDirected) [DNT]"] = {
375679,
},
["Aplicar tarro de especias"] = {
375680,
375681,
375723,
},
["Explorers Wagon Loaded with Dragon Crate [DNT]"] = {
375682,
},
["Tormenta alta"] = {
375683,
388650,
},
["Magia abrasante"] = {
375684,
},
["Generic Cast Bronze Magic[DNT]"] = {
375688,
434527,
},
["Event Conversation"] = {
375692,
375693,
375741,
375745,
376916,
376919,
376985,
376986,
},
["Salvajismo de tormenta"] = {
375694,
},
["[DNT] Lukh visibility"] = {
375695,
},
["Player Condition Test Aura [DNT]"] = {
375696,
},
["[DND] Fire Elemental Channel"] = {
375697,
},
["[DNT] Unused"] = {
375702,
},
["Vientos agostadores"] = {
375703,
},
["Kurog invoca la tormenta"] = {
375704,
},
["Spyragos"] = {
375707,
},
["Tormentilla primigenia"] = {
375713,
},
["Gran azote"] = {
375719,
387083,
1231049,
},
["Battlefield - While Running In [DNT]"] = {
375720,
},
["Explosión de esencia azur"] = {
375721,
},
["Remolino enfurecido"] = {
375730,
375752,
375770,
376176,
},
["Refinar pellejos - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
375731,
440929,
},
["Ritual de estasis"] = {
375732,
375738,
},
["Lanza bendecida por el viento"] = {
375734,
},
["[DNT] Create Healing Trigger"] = {
375735,
},
["[DNT] Create Debuff Trigger"] = {
375737,
},
["(Cosmetic) Blazing Hammer"] = {
375739,
375742,
},
["[DNT] Breath of Life"] = {
375744,
},
["[DNT] Summon Healing Bunny"] = {
375746,
},
["(Cosmetic) Might of the Forge"] = {
375747,
375755,
},
["Vapores de caldera"] = {
375753,
391427,
},
["Trampa de mamut"] = {
375754,
375803,
},
["Duración de la eternidad"] = {
375757,
},
["[DNT] Summon Debuff Bunny"] = {
375758,
},
["Martillo de madera gnoll"] = {
375759,
},
["[DNT] Breath of Death"] = {
375760,
},
["[DNT] Periodic Breath of Life"] = {
375761,
},
["[DNT] Periodic Breath of Death"] = {
375762,
},
["Refinar pellejos - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
375763,
440934,
},
["Aplicar cesta de especias"] = {
375764,
375765,
375766,
},
["Alaridos del Vacío"] = {
375767,
393919,
},
["Aplicar caldera de especias"] = {
375769,
375771,
375774,
},
["Cebo de caballa tripaescama"] = {
375773,
375779,
},
["[DNT] Strafe Test"] = {
375775,
},
["Causalidad"] = {
375777,
},
["Cebo de piraña milmordiscos"] = {
375781,
375782,
},
["Manantial de magia"] = {
375783,
408083,
411212,
},
["Cebo de cabezadragón temporal"] = {
375784,
375786,
},
["Cebo de pez espinoso cerúleo"] = {
375785,
375787,
},
["Conversation: Left A [DNT]"] = {
375788,
},
["Conversation: Left B [DNT]"] = {
375790,
},
["Despawn Summons - quest abandon spell [DNT]"] = {
375791,
},
["Presencia atronadora"] = {
375792,
396232,
396233,
},
["Esencia de arena"] = {
375793,
},
["Tónico de Shikaar"] = {
375794,
},
["Talismán de pluma de águila"] = {
375795,
},
["Poder acaparado"] = {
375796,
},
["Animosidad"] = {
375797,
},
["Conversation: Right [DNT]"] = {
375800,
},
["Channel: Carry Raw Meat [DNT]"] = {
375804,
408191,
},
["Cosmetic Timer Overhead"] = {
375807,
},
["Channel: Carry Cooked Meat [DNT]"] = {
375808,
424013,
},
["Vínculo de la vigilante de linaje"] = {
375809,
396175,
396177,
},
["Channel: Carry Dead Drakonid [DNT]"] = {
375811,
},
["[DNT] Summon tuskarr Warrior"] = {
375814,
},
["Amenaza de dragonante"] = {
375815,
},
["[DNT] Summon Tuskarr Warrior"] = {
375816,
},
["Transportando heridos"] = {
375817,
},
["[DNT] Channel: Water Orb"] = {
375818,
},
["Conversation: Wrathion Leaves [DNT]"] = {
375822,
},
["Vigilante de linaje"] = {
375823,
376733,
376995,
381429,
381431,
398953,
398975,
398976,
399976,
399977,
399978,
399989,
399992,
399994,
399995,
399996,
399997,
399998,
399999,
400001,
400002,
400003,
400005,
400041,
400042,
400044,
400045,
400211,
400212,
400213,
400214,
400216,
400545,
},
["Presencia devastadora"] = {
375824,
396220,
396222,
},
["Djaradin Execute [DNT]"] = {
375826,
},
["Presencia virulenta"] = {
375828,
396197,
396201,
},
["Ira de la vigilante del Nido Laberinto"] = {
375829,
},
["Aparición en erupción"] = {
375830,
375847,
375848,
375850,
375851,
},
["Gran bastón de la vigilante de linaje"] = {
375832,
375834,
375842,
375843,
375946,
379416,
380175,
380178,
380488,
381354,
392310,
},
["Carry Black Dragon Eggs [DNT]"] = {
375833,
},
["Execute Flavor Trigger [DNT]"] = {
375836,
},
["Virulencia"] = {
375838,
375840,
375841,
1297707,
1299899,
1300089,
1312189,
},
["Lapislázuli cristalino"] = {
375845,
},
["[DNT]Mara Channel"] = {
375849,
},
["Channel: Carry Dragon Crystal [DNT]"] = {
375853,
},
["[DNT] Throw Chakram"] = {
375854,
},
["Bote de bichos de Keshki"] = {
375855,
},
["[DNT] Conjure Sun Orb"] = {
375856,
},
["Channel: Throw Dragon Crystal [DNT]"] = {
375857,
},
["Kill Credit: Weapons [DNT]"] = {
375859,
},
["[DNT] Channel: Earth (ChannelCastOmni)"] = {
375861,
},
["Gran bastón de enfoque"] = {
375863,
381447,
1226487,
},
["Start RP [DNT]"] = {
375866,
399050,
403718,
418768,
422482,
422496,
423893,
},
["Garras pétreas mortales"] = {
375870,
378783,
378784,
380180,
},
["Furia de la vigilante de linaje"] = {
375879,
},
["[DNT] Generic Sound Squisher - Wind Silencer"] = {
375880,
},
["Cólera del gran bastón"] = {
375882,
375883,
375889,
390710,
398443,
},
["Plantar estandarte (lanzamiento)"] = {
375885,
},
["Perspicacia sombría"] = {
375888,
375981,
1287613,
},
["[DNT] Throw Meat"] = {
375895,
375897,
},
["[DNT]Cancel Mara's Beam"] = {
375896,
},
["Chorro de fuego"] = {
375898,
375899,
375934,
376248,
378130,
378131,
378132,
},
["Guardar GUID de gesta"] = {
375906,
},
["Atronando"] = {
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
["Mapa del tesoro: Orillas del Despertar"] = {
375918,
},
["Mapa del tesoro: Thaldraszus"] = {
375920,
387040,
},
["Llevando a la pequeña Ko"] = {
375921,
},
["Removing Egg [DNT]"] = {
375925,
},
["Mapa del tesoro: Las Tierras Azures"] = {
375926,
},
["Encogimiento oculto"] = {
375930,
412585,
412586,
},
["Feromonas embotelladas"] = {
375935,
383128,
},
["[DNT] Channel Water: Pylon"] = {
375940,
},
["Channel: Lava Beam [DNT]"] = {
375941,
},
["Descomponiéndose"] = {
375942,
376140,
378060,
383173,
383358,
},
["Carga trasera"] = {
375944,
375945,
},
["Oleada glacial"] = {
375951,
375952,
375954,
386559,
386562,
386612,
395426,
454668,
454671,
},
["Torreta de fuego"] = {
375959,
375975,
375977,
},
["Lava Trail [DNT]"] = {
375960,
},
["Diente de sable de imagen"] = {
375966,
},
["Escalofriante"] = {
375967,
375969,
375970,
},
["Zancacuerno de imagen"] = {
375980,
},
["[DNT]Visual"] = {
375987,
1264324,
},
["Flagelo certero"] = {
375988,
},
["Llamar a Merithra"] = {
375992,
376006,
376011,
},
["Semillas encantadas"] = {
375993,
376004,
376005,
376007,
376010,
376012,
},
["Aterrorizar inferior"] = {
375997,
375998,
},
["Frenesí inferior"] = {
375999,
376000,
},
["[DNT] Kill Credit (Eager)"] = {
376001,
},
["Reanimar a compañero"] = {
376002,
},
["Totem Binding Eagle [DNT]"] = {
376009,
},
["Incubación rápida"] = {
376016,
376073,
376074,
376077,
376160,
376198,
376214,
376255,
376256,
376592,
376599,
380181,
},
["[DNT] Boss Ward - Apply Max Stacks"] = {
376017,
},
["Invocar a la khanam Matra"] = {
376018,
376019,
376294,
390809,
390811,
},
["End RTC: Ruby Oathstone [DNT]"] = {
376021,
},
["Start RTC: Raszageth Arrival [DNT]"] = {
376022,
},
["Start RTC: Ruby Oathstone [DNT]"] = {
376023,
},
["Revitalización roja"] = {
376024,
},
["Invocar a Picajosa Chispatembleque"] = {
376025,
376028,
},
["Vuelo surcacielos"] = {
376027,
},
["Avatar de la Tormenta"] = {
376030,
376033,
437134,
},
["Informe de Belika"] = {
376040,
},
["Llamando a la tempestad"] = {
376046,
376097,
376332,
},
["\"Motivado\""] = {
376051,
},
["Aura de la tempestad"] = {
376052,
},
["[DNT]Water Elemental Channel"] = {
376057,
},
["Demonio del viento conjurado"] = {
376064,
},
["Raven Transform [DNT]"] = {
376065,
},
["Punición de la tempestad"] = {
376069,
},
["Channel: Red Dragon Magic (ChannelCastOmni) [DNT]"] = {
376071,
},
["[DNT] Kill Credit: Frogs Released"] = {
376072,
},
["Lanza del campeón"] = {
376079,
376080,
376081,
376083,
376084,
1261759,
1271980,
1271981,
1271982,
1298908,
1298909,
1298910,
1298915,
1298917,
},
["Cadena de lanza del campeón"] = {
376085,
},
["Inclinar prisma"] = {
376092,
},
["Informe de Tomul"] = {
376093,
},
["Ruina de Raszageth"] = {
376094,
376095,
},
["Informe de Seshteng"] = {
376096,
386067,
},
["Convergent Prism - Beam Visual (Red) (DNT)"] = {
376100,
},
["Life Pools Landing Timeline Scene [DNT]"] = {
376108,
},
["Attack2HL>CombatWound/Parry2HL"] = {
376110,
},
["Sparring Aura: Attack2HL (Wound/Parry)[DNT]"] = {
376112,
},
["Guardar"] = {
376113,
},
["Aliento de viento"] = {
376115,
463135,
465539,
1216765,
1217137,
},
["Cosmetic - Storm State and Name Override [DNT]"] = {
376116,
},
["Ignorar combate hasta el 90% de salud"] = {
376119,
},
["Contragolpe de baluarte"] = {
376123,
},
["End RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376130,
},
["Start RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376131,
},
["Regeneración de zancacuerno"] = {
376132,
},
["Life Pools Landing Timeline Scene End [DNT]"] = {
376135,
},
["Summon Laser Stalker (DNT)"] = {
376136,
},
["Nubepútrida asfixiante"] = {
376137,
376149,
376170,
454584,
454589,
},
["Ping Eagle [DNT]"] = {
376139,
},
["Invocar herramientas encantadas"] = {
376142,
},
["Talk>Salute [DNT]"] = {
376143,
},
["[DNT] Summon decay ooze"] = {
376145,
},
["Talk>Cheer [DNT]"] = {
376146,
},
["Conversation Aura: Talk/Salute/Cheer/Laugh [DNT]"] = {
376147,
},
["Claridad espiritual"] = {
376150,
},
["Silbato de mula de carga"] = {
376152,
},
["Rotar prisma"] = {
376155,
},
["Fauces expansivas"] = {
376156,
},
["Channel: Centaur Dig [DNT]"] = {
376161,
},
["Excavación de can del averno"] = {
376162,
},
["Arcana instintiva"] = {
376164,
},
["Autorrechazo 20-50"] = {
376165,
384077,
1213574,
},
["Legado dracónico"] = {
376166,
},
["Lanzar brebaje experimental"] = {
376169,
},
["Mareas refrescantes"] = {
376171,
},
["Activar/desactivar prisma"] = {
376172,
},
["Zona de eternidad"] = {
376177,
376271,
376273,
376325,
376350,
},
["Convergent Prism - Beam Visual (Green) (DNT)"] = {
376178,
},
["Ensalmador de fuerza de vida"] = {
376179,
},
["Convergent Prism - Beam Visual (Blue) (DNT)"] = {
376180,
},
["Invocar aliento de viento"] = {
376181,
},
["Afinidad primigenia"] = {
376187,
376574,
376575,
376577,
376578,
376579,
377329,
},
["Orbe de eternidad"] = {
376188,
376194,
376292,
376293,
376319,
376321,
},
["Descomposición en expansión"] = {
376190,
},
["Transformación en descomposición"] = {
376191,
376201,
},
["Invertir flujo temporal"] = {
376197,
376205,
376208,
376209,
376211,
455346,
},
["Detonación de llamas"] = {
376200,
},
["El poder del agua"] = {
376206,
376226,
},
["Retrasar daño"] = {
376207,
1239574,
},
["Encadenar alma de draco"] = {
376215,
},
["Informe de Merithra"] = {
376216,
},
["Estado de visión de fantasmal sombrío, azul y grilletes"] = {
376217,
},
["Salva de proyectil de vapor"] = {
376218,
376222,
376223,
376230,
},
["Dreadlord Transform Visual"] = {
376219,
},
["Camp Nowhere Quest Aura [DND]"] = {
376220,
},
["Descompuesto"] = {
376227,
},
["Gujas de guerra de Azzinoth"] = {
376228,
381618,
},
["Sentir energía de alma"] = {
376229,
},
["Rociada de descomposición"] = {
376231,
376797,
376811,
},
["Camp Antonidas Quest Aura [DND]"] = {
376232,
},
["Sortija de nuevos comienzos"] = {
376233,
},
["Iskaara Quest Aura [DND]"] = {
376234,
},
["Ronin's Shield Quest Aura [DND]"] = {
376235,
},
["Esfera resonante"] = {
376236,
},
["Enseñanzas de Nozdormu"] = {
376237,
},
["Período de gracia"] = {
376239,
},
["Magia intemporal"] = {
376240,
},
["Lanzamiento inverso: Desafiar a Garranegra"] = {
376243,
},
["Water Elemental Spell>Dodge [DNT]"] = {
376244,
},
["Sparring Aura: AttackUnarmed/Water Elemental Spell [DNT]"] = {
376245,
},
["Orden rúnica"] = {
376251,
},
["Vínculo vital"] = {
376252,
},
["[DNT] Spar"] = {
376253,
376254,
},
["[DNT/Unused] AI Cast Flowery"] = {
376261,
},
["[DNT] Kill Credit (Froggy)"] = {
376262,
},
["[DNT]Leave Area, play RTC1"] = {
376265,
},
["Golpe excavador"] = {
376266,
376272,
376274,
457455,
457458,
457461,
},
["Timeport to Temporal Conflux from race/Black Empire end [DNT]"] = {
376269,
},
["[DNT] Kill Credit (Caring)"] = {
376270,
},
["Channel: Water from Target, Steam on target [DNT]"] = {
376275,
},
["Embate de conmoción"] = {
376276,
376279,
378833,
381781,
383415,
387394,
390480,
1300660,
},
["Cazador alfa"] = {
376281,
376283,
385742,
},
["Prueba de destreza"] = {
376282,
376284,
},
["Cuerno de desafío"] = {
376286,
},
["Invocar a Taivan"] = {
376288,
381939,
381940,
387164,
387825,
387885,
388910,
388934,
389361,
389362,
397181,
397200,
397203,
},
["Summon Storm Elemental [DNT]"] = {
376289,
},
["Temor al vórtice"] = {
376290,
},
["Vórtice imparable"] = {
376291,
},
["[DNT]Podlings Throwing Things"] = {
376297,
},
["Exclamation>Laugh [DNT]"] = {
376298,
},
["Exclamation>No [DNT]"] = {
376299,
},
["Exclamation>Yes [DNT]"] = {
376301,
383206,
},
["Invocar a lord Albahácaton"] = {
376302,
},
["Conversation Aura: Talk/Point/Question/Exclaim [DNT]"] = {
376303,
459737,
},
["Channel: Water, swirl on target  [DNT]"] = {
376305,
},
["[DNT] Summon Eagle"] = {
376314,
},
["Carga fulminante"] = {
376315,
377467,
377755,
377881,
377885,
377886,
377888,
377889,
377893,
378829,
399346,
},
["Libro de hechizos de montar"] = {
376316,
376320,
},
["Portería de fuego"] = {
376317,
},
["Libro de hechizos de control"] = {
376318,
},
["Inicio de misión del puesto comercial - Tutorial y mensual"] = {
376322,
},
["Sulfuras, Mano de Ragnaros"] = {
376328,
376409,
376414,
376420,
376428,
},
["Kill Credit: Fly to Obsidian Bulwark [DNT]"] = {
376338,
},
["Drawing Eagle Magic [DNT]"] = {
376339,
},
["Channel: Frost Breath to Target [DNT]"] = {
376340,
421625,
},
["Despawn Guardians [DNT]"] = {
376341,
397395,
},
["Maintain Scenario (Power Struggle)"] = {
376342,
},
["Aprender facultades de caza Shikaar"] = {
376344,
},
["Haz de aire cosmético"] = {
376348,
},
["Escena: Activación de piedra de juramento"] = {
376352,
},
["Channel: Chain of Ice, Self [DNT]"] = {
376353,
},
["Haz de relámpagos cosmético"] = {
376358,
},
["Fireflies [DNT]"] = {
376360,
},
["Dragonspawn Red Flower Crown [DNT]"] = {
376364,
},
["Dragonspawn Glasses  [DNT]"] = {
376365,
},
["Reanimando..."] = {
376369,
},
["[DNT] Quest Shader"] = {
376371,
},
["Summon Brackenhide Romp Questgivers (DNT)"] = {
376373,
376477,
376479,
376480,
},
["Marca mortal de Arlin"] = {
376374,
},
["[DNT] Kill Credit + Fade"] = {
376375,
},
["Stand (Var 0 Only, LUltra Low Prio) [DNT]"] = {
376377,
},
["Channel: Arcane Chaos [DNT]"] = {
376378,
},
["Arcane Chaos [DNT]"] = {
376379,
},
["Sed de guerra"] = {
376380,
},
["Tiered Medallion Setting - Upgrade"] = {
376382,
376383,
376384,
376408,
376410,
376411,
376412,
376413,
},
["Time Punch Cover [DNT]"] = {
376386,
},
["[DNT] Ward Remove Stack"] = {
376387,
},
["[DNT] OOC Heal"] = {
376388,
376390,
376391,
},
["Corredor veloz"] = {
376393,
},
["[DNT] Ward Remove Proc Aura"] = {
376394,
},
["[DNT] Q2AB Completed Conversation"] = {
376395,
},
["Portería de viento"] = {
376396,
},
["[DNT] Q2AB Accept Conversation"] = {
376398,
},
["Arcane Blast (DNT)"] = {
376415,
376419,
},
["Hornswog Name Override [DNT]"] = {
376417,
},
["Time Punch [DNT]"] = {
376421,
376427,
376433,
376454,
376455,
376460,
376461,
376464,
376465,
376485,
376486,
377121,
377188,
377193,
377200,
377202,
377207,
377208,
377212,
377213,
377215,
377216,
377224,
377225,
377232,
377235,
377240,
377241,
377248,
377249,
377285,
377286,
377287,
377288,
377289,
377290,
377291,
377292,
377293,
377294,
377296,
377297,
377298,
377299,
377300,
377301,
377302,
377303,
377304,
377306,
377307,
386409,
388052,
388216,
389468,
389469,
389471,
394116,
394122,
394124,
394128,
394672,
394674,
394696,
394697,
394793,
394796,
394908,
394909,
395447,
395728,
395735,
},
["Dardo de agua"] = {
376426,
1240178,
},
["Tierra envolvente"] = {
376430,
391055,
391056,
},
["Disolviendo carne"] = {
376431,
},
["Emulsifying Wave"] = {
376432,
},
["Cosmetic - Attack 1H [DNT]"] = {
376436,
},
["Cuerno del cazador poderoso"] = {
376438,
},
["Carga de libro"] = {
376439,
},
["[DNT] Clans of the Plains - Quest Launch"] = {
376440,
},
["Puyazo dracónico"] = {
376441,
},
["Open Garrision Tree [DNT]"] = {
376443,
376476,
378853,
},
["Tiered Medallion Setting - No More Upgrades"] = {
376447,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Despawn All Clones [DNT]"] = {
376453,
397522,
397546,
407050,
1280216,
},
["Limpieza de Raszageth contra Ebyssian"] = {
376459,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["Engendrar babosas"] = {
376463,
},
["[DNT]Podlings Riding Vorquin"] = {
376466,
},
["Cazador herido"] = {
376468,
},
["Corriente furiosa"] = {
376469,
},
["Viaje salvaje de la mayordoma"] = {
376478,
},
["[DNT] Kill Credit: Khansguard Akato"] = {
376481,
},
["[DNT] Play RTC: MOK - Meeting of Khans"] = {
376482,
},
["Haz de espíritu Arcano"] = {
376632,
376633,
377568,
388587,
388592,
},
["[DNT]Fire Elementals Throwing Things"] = {
376483,
},
["Ritual corrupto"] = {
376488,
},
["Glowy [DNT]"] = {
376489,
377508,
},
["Scare Ducks [DNT]"] = {
376490,
},
["Caperuza de tiempo emergente"] = {
376492,
393825,
},
["Amito del Azul"] = {
376493,
387143,
387144,
},
["Ceñidor furioso de gesticulación"] = {
376494,
387134,
},
["Ataduras furiosas de posibilidad"] = {
376495,
387307,
387318,
387324,
387334,
},
["Suelas de dragón azul"] = {
376496,
383200,
},
["Guardamuñecas aliadas de dilatación temporal"] = {
376497,
},
["Toga de tejido azur"] = {
376500,
},
["Zapatillas de tejido azur"] = {
376501,
},
["Manto de tejido azur"] = {
376502,
},
["Guantes de cronotela"] = {
376503,
},
["Leotardos de cronotela"] = {
376504,
},
["Fajín de cronotela"] = {
376505,
},
["Capa a medida de perito"] = {
376506,
},
["Toga de tela de perito"] = {
376507,
},
["Botines de tela de perito"] = {
376508,
},
["Braciles de tela de perito"] = {
376509,
},
["Chal de tela salvaje vibrante"] = {
376510,
},
["Vestimentas de tela salvaje vibrante"] = {
376511,
},
["Zapatillas de tela salvaje vibrante"] = {
376512,
},
["Manijas de tela salvaje vibrante"] = {
376513,
},
["Cimera de tela salvaje vibrante"] = {
376514,
},
["Pantalones de tela salvaje vibrante"] = {
376515,
},
["Hombreras punzantes de tela salvaje vibrante"] = {
376516,
},
["Faja de tela salvaje vibrante"] = {
376517,
},
["Cubremuñecas de tela salvaje vibrante"] = {
376518,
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
["Bolsa de tela salvaje"] = {
376528,
},
["Mochila de expedición de tejido azur"] = {
376529,
},
["Venda de tela salvaje"] = {
376530,
},
["Estandarte de herbología de expedicionario"] = {
376531,
387218,
387229,
387249,
387251,
387255,
387257,
},
["Estandarte de geología de expedicionario"] = {
376532,
387909,
387911,
387933,
387934,
387935,
387937,
},
["Paño para pulir abrasivo"] = {
376533,
},
["Paño para pulir vibrante"] = {
376534,
},
["Hilo de bordado llameante"] = {
376535,
},
["Hilo de bordado cromático"] = {
376536,
},
["Hilo de bordado fulgurante"] = {
376537,
},
["Hilo de hechizo vibrante"] = {
376538,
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
387302,
387303,
387306,
},
["Forro de seda azul"] = {
376541,
387335,
387339,
396377,
},
["Envolturas de empuñadura broncíneas"] = {
376542,
388069,
388081,
388083,
396442,
},
["Toga de alquimista de tela salvaje"] = {
376543,
},
["Toga de alquimista de tela salvaje de maestro"] = {
376544,
},
["Abrigo de sastre de tela salvaje"] = {
376545,
},
["Vestimentas de sastrería de tela de dragón"] = {
376546,
},
["Gorro de cocinero de tela salvaje"] = {
376547,
},
["Gorro de cocinero de tela salvaje de maestro"] = {
376548,
},
["Sombrero de encantador de tela salvaje"] = {
376549,
},
["Sombrero de encantador de tela salvaje de maestro"] = {
376550,
},
["Gorro de pesca de tela salvaje"] = {
376551,
},
["Gorro de pesca de tela salvaje de maestro"] = {
376552,
},
["Sombrero de jardinería de tela salvaje"] = {
376553,
},
["Sombrero de jardinería de tela salvaje de maestro"] = {
376554,
},
["Rollo de tela salvaje"] = {
376555,
},
["Rollo de tejido azur"] = {
376556,
},
["Rollo de cronotela"] = {
376557,
},
["Rollo de tela salvaje vibrante"] = {
376558,
},
["Rollo de tela salvaje furiosa"] = {
376559,
},
["Bolsa de componentes de punto simple"] = {
376560,
},
["Bolsa de componentes de cronotela"] = {
376561,
},
["Comprensión de las Islas Dragón"] = {
376562,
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
["Tienda de mercado"] = {
376569,
},
["Tienda de expedición de la Expedición Dragontina"] = {
376570,
},
["Dragonriding: AdvFlyFlap (One-Shot) [DNT]"] = {
376572,
},
["Dragonriding: AdvFlySlowFall [DNT]"] = {
376573,
},
["Dentellada de Ebyssian"] = {
376576,
},
["Diamante ilimitado de expansión"] = {
376582,
377219,
377470,
377471,
377472,
},
["Ego creciente"] = {
376583,
376584,
},
["Retreat to Back"] = {
376586,
},
["Retreat to Escape"] = {
376587,
},
["[DNT] Summon Bronze Temple Crystal - No Timeling"] = {
376588,
},
["Start RTC: Alexstrasza Raszageth Fight [DNT]"] = {
376595,
},
["[DNT] Allow Power Crystal Re-Summon"] = {
376596,
},
["Activar objetivos de bonificación de caza"] = {
376597,
},
["[DNT] Ch 4 - Q03 - Despawn Chunks"] = {
376598,
},
["Arcanobomba"] = {
376600,
376607,
},
["Orgullo destrozado"] = {
376601,
},
["A sus órdenes"] = {
376603,
},
["Maintain Amella Outside Wingrest Embassy [DNT]"] = {
376606,
},
["Force Fly Anim Tier In Combat Aura"] = {
376608,
},
["Refinar cuero - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376611,
440937,
},
["Refinar cuero - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376612,
440938,
},
["Refinar escamas - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376613,
},
["Refinar escamas - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376614,
},
["El tercer vigía"] = {
376616,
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
["Start Conversation: Talking Heads 1 [DNT]"] = {
376625,
414498,
},
["Start Conversation: Talking Heads 2 [DNT]"] = {
376626,
415378,
},
["Start Conversation: Talking Heads 3 [DNT]"] = {
376627,
415380,
},
["Conversation Blocker: Dark Start [DNT]"] = {
376628,
},
["Killed 3 Shamans Convo (DNT)"] = {
376631,
},
["Lanza de hierro"] = {
376634,
376644,
376660,
376686,
376812,
},
["Inmunidad de tormenta"] = {
376639,
},
["Channel: Carry Rack Spear [DNT]"] = {
376641,
},
["Ofrenda de los Aspectos"] = {
376643,
},
["Conversation: Escort Start [DNT]"] = {
376645,
},
["Disfraz de goblin"] = {
376646,
},
["Summon Lunker (cap)"] = {
376647,
},
["[DNT] Summon Horse"] = {
376650,
},
["Manzana ácida"] = {
376662,
},
["Percha de ohuna"] = {
376664,
},
["Hall of Aspects Attacker Ping 1"] = {
376667,
},
["Conversation 02 [DNT]"] = {
376672,
},
["Conversation 03 [DNT]"] = {
376673,
},
["Conversation 04 [DNT]"] = {
376674,
},
["Conocimiento de Caminante del Tiempo"] = {
376675,
376682,
383034,
385625,
},
["Ráfaga temporal"] = {
376679,
384652,
385476,
431695,
431698,
},
["Tempestad de Raszageth"] = {
376680,
},
["Estampida de hierro"] = {
376683,
376684,
376685,
376687,
376688,
376761,
},
["Infusión primalista"] = {
376690,
},
["Égida de tiempo"] = {
376691,
376693,
},
["Sendrax: Run Away [DNT]"] = {
376692,
},
["Any Book Collected [DNT]"] = {
376694,
},
["Atrapado en el tiempo"] = {
376696,
},
["Conversation: Lava Pylon Warning [DNT]"] = {
376701,
},
["Sendrax is Tanking [DNT]"] = {
376702,
},
["Dead [DNT]"] = {
376704,
},
["Escudo crepitante"] = {
376705,
376724,
},
["Cancel Egg Aura + Despawn Egg [DNT]"] = {
376707,
},
["Xius [DNT]"] = {
376709,
},
["Akxall [DNT]"] = {
376710,
},
["Zahkrana [DNT]"] = {
376711,
},
["Mother Elion [DNT]"] = {
376712,
},
["Bring Majordomo in [DNT]"] = {
376713,
},
["Channel: Sharpen Sword [DNT]"] = {
376715,
},
["Bloqueado"] = {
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
["Transferencia de poder"] = {
376723,
},
["Vientos de tormenta"] = {
376726,
376728,
376729,
376730,
376732,
},
["Arcane Shield (DNT)"] = {
376740,
377774,
377778,
377799,
},
["[DNT] Card script"] = {
376741,
},
["Cancel: Invis [DNT]"] = {
376745,
400653,
},
["Spawn In Visuals (From Point) [DNT]"] = {
376746,
},
["Periodic Blasts (DNT)"] = {
376748,
},
["Make Invis [DNT]"] = {
376749,
},
["Explosión de draco"] = {
376750,
376752,
376789,
377319,
377873,
378318,
391423,
391424,
391452,
391454,
393403,
},
["Asalto de fuerza de vendaval"] = {
376758,
},
["Varita de negación"] = {
376762,
376773,
379020,
},
["Entrenamiento de principiante"] = {
376764,
},
["Channel: Lavastorm [DNT]"] = {
376765,
},
["Lavatormenta"] = {
376768,
376774,
},
["Holding Offering - Right Hand (DNT)"] = {
376775,
},
["Fundamentos del vuelo surcacielos"] = {
376777,
},
["Escudo de magma"] = {
376780,
379420,
},
["Autolevel up to 65 (DNT)"] = {
376782,
},
["Forma de rostro"] = {
376785,
376787,
379034,
382916,
},
["[DNT] Sit Ground Channel"] = {
376790,
},
["Montón de tesoro"] = {
376791,
},
["Cosmetic - Sleep Zzz Breakable (Djaradin)"] = {
376792,
},
["Lanzar ofrenda"] = {
376793,
},
["Generar pelota"] = {
376794,
376795,
},
["Carrying Argali  [DNT]"] = {
376796,
},
["OnLunkerr Handler (Harpooned!)"] = {
376798,
},
["Enfocar tierra"] = {
376799,
376800,
376803,
},
["Colmillo de colores de Ekrazathal"] = {
376801,
},
["Channel: Lava (ChannelCastDirected) [DNT]"] = {
376804,
},
["Cuerno de la gran cacería"] = {
376806,
376810,
},
["[DNT] Combat Tracker"] = {
376809,
},
["Drake Ping (DNT)"] = {
376813,
377872,
378320,
},
["Coraje líquido"] = {
376814,
},
["Summon Toddy (Aspects)"] = {
376816,
},
["Aplicar refuerzo para armadura escarchado"] = {
376819,
376845,
376847,
},
["Ping Toddy Entry (Aspects)"] = {
376820,
},
["Ping Toddy Starts Event"] = {
376821,
},
["Aplicar refuerzo para armadura feroz"] = {
376822,
376844,
376848,
},
["Golpeado por Ofrenda"] = {
376824,
},
["[DND] Summon Ice Block Test"] = {
376826,
},
["Ataque conductivo"] = {
376827,
},
["[DNT] Stage Two Visuals"] = {
376828,
},
["Inmune a Nieve cegadora"] = {
376830,
},
["Manifestar esencia"] = {
376833,
},
["Burning [DNT]"] = {
376838,
1236495,
},
["Aplicar refuerzo para armadura reforzada"] = {
376839,
376843,
376849,
},
["Sacudida aérea"] = {
376851,
391093,
},
["Desintegrándose"] = {
376852,
},
["[DNT] Ch 4 - Q01 - Chromie Area Trigger"] = {
376853,
},
["[DNT] Tell Gnoll 2 to go Aggro"] = {
376854,
},
["Llega Nozdormu"] = {
376856,
376979,
},
["Láser de seguridad"] = {
376857,
},
["Invocar montones de oro"] = {
376858,
},
["Abandon and Reset Personal Phase [DNT]"] = {
376859,
},
["Salva inestable"] = {
376860,
377003,
},
["Lanza de estática"] = {
376864,
376865,
376866,
376871,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["Esparcir tierra"] = {
376868,
},
["Concentración del águila"] = {
376870,
},
["Explosión de esencia rubí"] = {
376872,
},
["Otto"] = {
376873,
},
["Nutrión explorador marrón"] = {
376875,
},
["Creciendo..."] = {
376876,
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
["Salva de púas de las Sombras"] = {
376881,
376891,
},
["Retirando tesoro"] = {
376883,
},
["Ping - Earth Warden's Vault"] = {
376886,
398084,
},
["Agitación crepitante"] = {
376892,
376894,
376896,
},
["Rune Visual"] = {
376897,
376902,
376903,
376904,
},
["Nutrión de vanguardia legado"] = {
376898,
},
["Nube chisporroteante"] = {
376899,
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
["Púa de las Sombras"] = {
376914,
401422,
403699,
},
["[DND] Fire Beam"] = {
376917,
},
["Bola de nieve mágica"] = {
376918,
376932,
376944,
393620,
393982,
},
["Cerradura elemental"] = {
376923,
},
["Celeridad de Caminante del Tiempo"] = {
376926,
385482,
},
["Colocando ofrendas"] = {
376927,
},
["[DNT]Periodic Trigger for Basilton"] = {
376928,
},
["[DNT]Send Event for Basilton Squeaking"] = {
376929,
},
["Armonizado con el Sueño"] = {
376930,
},
["Encontrar objeto mágico"] = {
376936,
},
["Vim de Caminante del Tiempo"] = {
376939,
},
["Llevar antorcha"] = {
376940,
408464,
439821,
},
["Generar antorcha"] = {
376941,
376945,
},
["Ping Toddy - Security System Delay"] = {
376946,
},
["Lanzar elemental de agua embotellado"] = {
376948,
},
["Activar mapa: Fronda de la Cúspide"] = {
376949,
},
["Deliver Report [DNT]"] = {
376950,
},
["Weapon Spawner"] = {
376951,
},
["Ping Toddy Console 5 Complete"] = {
376952,
},
["Mareas henchidas"] = {
376954,
376959,
376991,
376994,
1312843,
},
["Crear mapa: Fronda de la Cúspide"] = {
376957,
},
["Bola de nieve engañosa"] = {
376958,
377028,
},
["Conversation Aura: Talk/Roar/Cower/Laugh [DNT]"] = {
376960,
},
["Lapisagos's Essence - Cosmetic on Spawn - ML"] = {
376964,
},
["Ráfaga de putrefacción"] = {
376966,
376967,
376968,
383163,
383164,
383165,
},
["Cosmetic - Spell Hands [DNT]"] = {
376969,
},
["Lapisagos's Essence - Cosmetic on Death - ML"] = {
376970,
},
["[DNT] Root Burst"] = {
376976,
},
["Habla Nozdormu"] = {
376983,
376984,
},
["Validate Legacy Achievement (DND)"] = {
376987,
},
["Poa Stops Listening (DND)"] = {
376988,
},
["Verify Molten Core Story (DND)"] = {
376989,
},
["Infusión de remontamiento"] = {
376990,
377758,
},
["Environmental Hazard: Lightning Storm [DNT]"] = {
376992,
},
["Andar mágico"] = {
376993,
},
["Caballo de guerra avezado"] = {
376996,
},
["Picotazo salvaje"] = {
376997,
},
["Channel: Bronze Beam to Target [DNT]"] = {
376998,
},
["Test Script Aura (DNT)"] = {
377000,
},
["[DNT] Condition check trigger convo - roots pulled"] = {
377007,
},
["Sello del templario"] = {
377016,
1263252,
},
["[DNT] Tracking Cleanup"] = {
377019,
392562,
},
["Summon Toddy (Samples)"] = {
377020,
},
["Ping Toddy Entry (Samples)"] = {
377021,
},
["Oro endurecido"] = {
377022,
},
["Lightning Strike [DNT]"] = {
377027,
},
["Proc de hechizo"] = {
377031,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["Empalamiento mortal"] = {
377033,
377040,
},
["Soplo abrumador"] = {
377034,
},
["10.0 Dungeon - Azure Vaults - Boss 2 - Draconic Illusion Rune 03 Visual"] = {
377037,
},
["Lightning Strike P0 [DNT]"] = {
377038,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 04 Boss Visual"] = {
377039,
},
["Summon Battleground Buff (DNT)"] = {
377041,
},
["Justificación"] = {
377043,
},
["Gnoll estoy"] = {
377044,
377051,
},
["Channel: Storm Directed [DNT]"] = {
377045,
},
["Lanzamiento de gema"] = {
377046,
377050,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["[DNT]Lasher Submerge/Emerge/Attack/Submerge Cosmetic"] = {
377052,
},
["Sello de represalia"] = {
377053,
1302139,
},
["Lanzamiento de esfera de gravedad"] = {
377058,
377151,
},
["Primalist Attack (DNT)"] = {
377064,
},
["Intuición eidólica"] = {
377068,
},
["Desbloquear progresión de contenido"] = {
377069,
397017,
434024,
434025,
1234839,
1234840,
},
["Ping Toddy Starts Samples Event"] = {
377070,
},
["Draco del gladiador carmesí"] = {
377071,
},
["Verdugo gélido"] = {
377073,
377074,
},
["Ira a sangre fría"] = {
377083,
},
["Derroche de vitalidad"] = {
377086,
377088,
},
["Holding a Shoe [DNT]"] = {
377089,
},
["Presteza de zancudo del horizonte"] = {
377090,
377143,
393762,
393983,
},
["Dentro del túnel de viento"] = {
377091,
},
["Congelamiento vigorizante"] = {
377092,
},
["Dentro del ciclón"] = {
377094,
},
["[DNT] Hold Ballista Arrow"] = {
377095,
},
["Golpe de esencia"] = {
377096,
},
["Anti-Summon Yoink [DNT]"] = {
377097,
},
["Crujehuesos"] = {
377098,
377101,
377103,
},
["Ráfaga estimulante"] = {
377100,
377102,
},
["Tirón de pescado"] = {
377104,
},
["Invocar a Osoria"] = {
377107,
377108,
},
["Ping Osoria"] = {
377109,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Fire Goal Throw Visuals"] = {
377113,
},
["Sumisión elemental"] = {
377118,
377157,
377158,
377160,
},
["Wind Goal Throw Visuals"] = {
377119,
},
["El pescado obtiene maná"] = {
377122,
},
["Despegue de dragón"] = {
377123,
377168,
377178,
421948,
},
["[DND] Cancel Stasis"] = {
377132,
},
["Damage Taken Reduced by 97% [DNT]"] = {
377133,
},
["Hall of Samples Attacker Ping"] = {
377136,
},
["Movimiento de Osoria"] = {
377139,
},
["Rociada sobrecalentada"] = {
377140,
},
["Cristal de drenaje bronce"] = {
377141,
},
["[DNT] Bronze Precast Visual"] = {
377144,
424716,
},
["Avance de zancudo del horizonte"] = {
377145,
377146,
},
["Start Event - Quest 66258 [DNT]"] = {
377147,
},
["Ping Naleidea Entry (Samples)"] = {
377148,
},
["Summon Naleidea (Samples)"] = {
377149,
},
["¡Retroalimentación!"] = {
377150,
},
["Deliberación titánica"] = {
377152,
377726,
},
["Contraataque con garras"] = {
377154,
377230,
},
["Juicio titánico"] = {
377155,
},
["[DNT] Toss Book"] = {
377156,
1271053,
1271054,
1271070,
1271071,
},
["Khadgar Air Defense (DNT)"] = {
377161,
377220,
377252,
377254,
377255,
377256,
377257,
377258,
377259,
377260,
377261,
377262,
377263,
377264,
377265,
377266,
377316,
377342,
377352,
377425,
},
["Blaster Visual (DNT)"] = {
377162,
},
["[DNT/Unused] Ceremony: Name Override (Flowery)"] = {
377181,
},
["¡A jugar a la pelota!"] = {
377182,
},
["Lanzamiento de Osoria"] = {
377189,
},
["Fuerza duradera"] = {
377190,
377192,
377195,
},
["[DNT] Toss Cupcake"] = {
377191,
},
["Toddy sabe qué hacer en la consola de estasis central"] = {
377196,
},
["Ping Toddy Delayed Conversation"] = {
377197,
},
["[DNT] Toss Staff"] = {
377198,
},
["Drakonid Tank Eyepatch [DNT]"] = {
377199,
},
["Fogón del dragón"] = {
377201,
377204,
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
},
["Maldición mortificadora"] = {
377205,
377209,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Sprint Pataneve"] = {
377217,
377218,
377236,
377246,
},
["[DNT] Summon Book"] = {
377221,
},
["Dominio congelado"] = {
377226,
377253,
},
["Hornswog Eating Sunglasses [DNT]"] = {
377227,
},
["Respiro restaurado"] = {
377229,
},
["Hornswog Wearing Sunglasses [DNT]"] = {
377231,
},
["Emoción de los cielos"] = {
377234,
383366,
1227961,
},
["Placeholder Scene"] = {
377239,
},
["Ayuda de la cría de Escarcha"] = {
377243,
377245,
377250,
},
["[DND] Air Beam"] = {
377247,
},
["Tiempo frenado"] = {
377267,
},
["Marea refrescante"] = {
377270,
377272,
448441,
},
["Knocked Off Cliff - 1 [DNT]"] = {
377271,
},
["Throw Offering at Ground (DNT)"] = {
377273,
},
["Captain Drine Event [DNT]"] = {
377276,
},
["Prototipo de armazón de barda regia"] = {
377280,
},
["Prototipo de armazón de barda de expedicionario"] = {
377281,
},
["Ohn'ahra Captured Visual Effects [DNT]"] = {
377282,
},
["Runestone Binding Ohn'ahra [DNT]"] = {
377283,
},
["Dispelling Runestone VFX [DNT]"] = {
377284,
},
["Fuerza de Yanikk"] = {
377295,
},
["Destreza de Yanikk"] = {
377305,
},
["Forget Tale of Yanikk (DND)"] = {
377308,
},
["Explosión de esfera de gravedad"] = {
377309,
377310,
},
["Init Yanikk's Stat (DND)"] = {
377311,
},
["Skill Check Stat One (DND)"] = {
377312,
},
["Clear Skill Check Flag (DND)"] = {
377313,
},
["Skill Check Stat Two (DND)"] = {
377314,
},
["Skill Check Stat Three (DND)"] = {
377315,
},
["Notas de armero Nokhud"] = {
377327,
},
["Knocked Off Cliff - 2 [DNT]"] = {
377330,
},
["Create Chieftain Offering (DNT)"] = {
377332,
},
["Llevar a Sassa"] = {
377333,
},
["Tensión de la cuerda de arpón"] = {
377334,
1263582,
},
["Knocked Off Cliff - 3 [DNT]"] = {
377336,
},
["[DND] Earth Beam"] = {
377337,
},
["Khadgar Warning (DNT)"] = {
377339,
378071,
},
["Ráfaga de borrasca"] = {
377340,
377343,
377354,
},
["Divergencia de marea"] = {
377341,
377348,
377370,
},
["Ping Hyena (DNT)"] = {
377345,
},
["Ráfaga de draco"] = {
377346,
},
["Ídolo de C'Thun"] = {
377349,
377355,
377357,
377358,
},
["Llevando a Sassa"] = {
377350,
},
["Borrasca pulsante"] = {
377353,
},
["Osezno garranieve"] = {
377361,
},
["Enviar a casa"] = {
377374,
1237589,
1299512,
},
["Escalofrío duradero"] = {
377376,
},
["Dragonspawn: Sit Talk>Talk [DNT]"] = {
377377,
},
["Sit Talk>Laugh [DNT]"] = {
377379,
},
["Sit Question>Yes [DNT]"] = {
377382,
},
["Chirrido furibundo"] = {
377389,
1276632,
},
["Ofrenda en la boca"] = {
377391,
},
["Tortuga muerdebichos"] = {
377392,
},
["[DNT] Play RTC: Centaur Caravan 1"] = {
377393,
},
["Sumidero de tiempo"] = {
377395,
377405,
},
["Sit Talk>No [DNT]"] = {
377396,
},
["Conversation Aura: Sitting Talk/Yes/No [DNT]"] = {
377397,
},
["Pavesa animada"] = {
377399,
},
["Cangrejo de diamante"] = {
377401,
},
["Barrera acuosa"] = {
377402,
},
["Desbloqueo de cerradura temporal bronce"] = {
377404,
},
["Cangrejo zafiro"] = {
377407,
},
["Escena de carga de primalista"] = {
377408,
},
["Commune with Ohn'ahra [DNT]"] = {
377412,
404925,
},
["Humo denso"] = {
377413,
},
["Ráfaga cinérea"] = {
377415,
},
["[DNT] Play RTC: Centaur Caravan 2"] = {
377416,
},
["Muerdeserpientes con rayas"] = {
377417,
},
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["Electrocución crepitante"] = {
377419,
395241,
},
["Llama azul abrasadora"] = {
377420,
},
["Gruñido aterrador"] = {
377421,
},
["Estertores de dolor"] = {
377422,
377427,
},
["Saltarín rosado"] = {
377423,
},
["Tutaqan Conditional Transform [DNT]"] = {
377428,
},
["[DNT] Play RTC: Centaur Caravan 3"] = {
377429,
},
["credit [dnt]"] = {
377431,
382645,
382646,
382647,
382649,
386610,
396603,
445894,
445895,
445896,
},
["Qipi Conditional Transform [DNT]"] = {
377433,
},
["Ping Summons  - Romp Done and Parked (DNT)"] = {
377434,
},
["Flecha pétrea"] = {
377435,
},
["Armamentos de clérigo"] = {
377436,
},
["Ping Summons  - Everyone in Position (DNT)"] = {
377437,
},
["Palabras del devoto"] = {
377438,
390933,
},
["Mejorando"] = {
377439,
377647,
377649,
377651,
377652,
388386,
391005,
391013,
391015,
401423,
402993,
403239,
403240,
403241,
403279,
403325,
403753,
406250,
410840,
410842,
412882,
412894,
417931,
422028,
422034,
422060,
422064,
422065,
422106,
430161,
430163,
430165,
430166,
430167,
430169,
430566,
430735,
430736,
430741,
430810,
430858,
431792,
433679,
440567,
442451,
443227,
443228,
443229,
443230,
445891,
452016,
460277,
464036,
464123,
464228,
464230,
464234,
464236,
1224384,
1224599,
1224605,
1224640,
1225288,
1225290,
1233514,
1269527,
1269528,
1269529,
1269530,
1269531,
1298569,
1306138,
1306139,
1306140,
1306141,
1311021,
},
["Crescendo aéreo"] = {
377441,
377555,
377556,
377558,
377569,
377766,
377767,
},
["Cubierto de fruta"] = {
377442,
},
["Lanzar frutadragón"] = {
377443,
},
["Trigger Throw Dragonfruit [DNT]"] = {
377446,
},
["Decoración de llama"] = {
377449,
382056,
382058,
394369,
394393,
394405,
394409,
397331,
397335,
397346,
397347,
397348,
397349,
397350,
397351,
397352,
397353,
},
["Globohelado conjurado"] = {
377450,
377451,
381824,
396391,
},
["Icono de Encarnación susurrante"] = {
377452,
},
["Favor de la Devoradora de Tormentas"] = {
377453,
382090,
382091,
382092,
},
["Rubí resonante"] = {
377454,
382095,
382096,
382097,
},
["Sangrehielo frenamuerte"] = {
377455,
382131,
},
["Senda de corrientes controladas"] = {
377456,
381966,
381967,
397621,
},
["Tótem multiusos del maestro"] = {
377457,
},
["Postura elemental: tierra"] = {
377458,
},
["Postura elemental: fuego"] = {
377459,
},
["Postura elemental: aire"] = {
377461,
},
["Promesa de la vigilante de linaje"] = {
377462,
382280,
394457,
},
["Penarígneo demente"] = {
377463,
382135,
382136,
382256,
382257,
394954,
395703,
396434,
},
["Invocación desesperada"] = {
377464,
377465,
382417,
382418,
395715,
},
["Tormenta rencorosa"] = {
377466,
394849,
396679,
},
["Arañazo en los ojos"] = {
377478,
},
["Corrupción de tormenta"] = {
377480,
377487,
377506,
381564,
400367,
400368,
},
["Kodethi/Dervishian Intro Conversation"] = {
377481,
},
["Látigo de caparazón"] = {
377484,
},
["Desbloqueo de Vientos de las Islas"] = {
377485,
378099,
},
["Hoja temporal"] = {
377486,
},
["Ataduras heladas"] = {
377488,
},
["[DNT] Decay Ancient Shield"] = {
377491,
},
["[DNT] Flag Tracking Quest: Garden Party - 1 - Tuesday"] = {
377492,
},
["[DNT] Flag Tracking Quest: Garden Party - 2 - Wednesday"] = {
377494,
},
["[DNT] Flag Tracking Quest: Garden Party - 3 - Thursday"] = {
377495,
},
["[DNT] Flag Tracking Quest: Garden Party - 4 - Friday"] = {
377496,
},
["[DNT] Flag Tracking Quest: Garden Party - 5 - Saturday"] = {
377497,
},
["[DNT] Flag Tracking Quest: Garden Party - 6 - Sunday"] = {
377498,
},
["[DNT] Flag Tracking Quest: Garden Party - 7 - Monday"] = {
377499,
},
["Atadura de Escarcha"] = {
377501,
},
["Enmrgl"] = {
377502,
},
["Escarcha condensada"] = {
377503,
},
["Devastación frenética"] = {
377505,
377507,
388409,
},
["Proyección onírica"] = {
377509,
377543,
377913,
378001,
381414,
},
["Babosa de arrabio"] = {
377512,
},
["Reiniciar misión de rastreo de grupo de caza 001"] = {
377517,
},
["Lanzamiento de lanza Shikaar"] = {
377518,
},
["Persecución ardiente"] = {
377521,
377522,
1253368,
1253511,
},
["Pellejos gruesos"] = {
377525,
},
["Esfera crepitante"] = {
377532,
377535,
},
["Harpoon Victory Pull Visual"] = {
377533,
1263587,
},
["[DNT] Rallied to Victory"] = {
377534,
},
["Controlador de aura maestra"] = {
377536,
},
["Putrefacción mortal"] = {
377537,
377540,
},
["Knockback Hint (DNT)"] = {
377541,
},
["Infusión de magia roja"] = {
377544,
377546,
377551,
377552,
},
["Controlador de fuego"] = {
377545,
},
["Controlador de tormenta"] = {
377548,
},
["Controlador de hielo"] = {
377549,
},
["Controlador de tierra"] = {
377550,
},
["Visage Combat Tracker [DNT]"] = {
377553,
},
["Látigo de vid"] = {
377559,
458493,
458497,
},
["Erupción temporal"] = {
377561,
377565,
393044,
393045,
394137,
},
["Vehículo de la galería de tiro"] = {
377564,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cheer [DNT]"] = {
377567,
},
["Golpe de tsunami"] = {
377570,
},
["[DND] Water Beam"] = {
377575,
},
["Collect Chieftain Offering (DNT)"] = {
377576,
},
["Ecos pútridos"] = {
377580,
},
["Corona del ganador"] = {
377581,
377797,
401572,
},
["Heridas regenerativas"] = {
377585,
},
["Frenesí macabro"] = {
377587,
377588,
377589,
},
["Morbidez"] = {
377592,
},
["Salto de cabeza"] = {
377595,
377604,
377660,
},
["Ancient Hint Convo (DNT)"] = {
377601,
},
["Desgarre de dragón"] = {
377609,
},
["Ala de huracán"] = {
377612,
377615,
377617,
381968,
1239364,
},
["Fragmento de tierra"] = {
377619,
390982,
397334,
},
["Suministros del Consorcio de Artesanía"] = {
377621,
},
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["Rabia: Agresión descontrolada"] = {
377623,
},
["Checkpoint"] = {
377625,
377626,
},
["Golpe parasitante"] = {
377629,
377633,
},
["Ping Toddy Ch2Q1 Accept"] = {
377630,
},
["[DNT] Decay Infection Kill Credit"] = {
377631,
},
["Ping Toddy Ch2Q1 Staff Received"] = {
377632,
},
["Wind Cast - generic, hands, 1.5 second cast [DNT]"] = {
377635,
},
["Aro de la suerte extremadamente lujoso"] = {
377638,
377639,
},
["Destrucción ósea"] = {
377640,
377642,
},
["Disintegration Halo TEST"] = {
377643,
},
["Sesiones de pruebas"] = {
377644,
388389,
388914,
404579,
427286,
},
["Miasma reforzadora"] = {
377646,
},
["Emanaciones caprichosas"] = {
377648,
},
["Energizar de señora de la guerra Sargha"] = {
377650,
},
["Battle Roar>Dodge [DNT]"] = {
377653,
},
["Sparring Aura: AttackUnarmed/Battle Roar [DNT]"] = {
377654,
},
["Corazón hendido"] = {
377655,
377656,
},
["[DNT] Guidance Visuals"] = {
377657,
378844,
},
["Fauces electrificadas"] = {
377658,
388815,
393898,
395906,
395907,
},
["Golpes tocados por la tierra"] = {
377661,
377669,
},
["Titan Door Beam 1"] = {
377664,
},
["Líneas temporales recursivas"] = {
377665,
},
["Holding Offering - Left Hand (DNT)"] = {
377666,
},
["[DNT] Gnoll Holding Meet/Channeling Emote"] = {
377667,
},
["Vínculo imperecedero"] = {
377668,
},
["[DNT] Nova Visual"] = {
377672,
439029,
},
["Time Mote Visual [DNT]"] = {
377673,
},
["Colocar trampa para patos"] = {
377679,
},
["Cosmetic - Stuck in a Trap"] = {
377681,
},
["Tablillas de lectura"] = {
377687,
},
["Mina reptadora reciclada"] = {
377689,
377690,
377701,
},
["Ábrete sésamo"] = {
377698,
},
["Wind Cast - generic, hands, 8 sec cast [DNT]"] = {
377706,
},
["Oleada giratoria desbloqueada"] = {
377709,
},
["Channel: Earth Pool + Throw Orbs - Missile [DNT]"] = {
377716,
},
["Channel: Earth Pool + Throw Orbs [DNT]"] = {
377717,
},
["Constitución antigua"] = {
377723,
},
["Vulnerabilidad sistémica"] = {
377724,
},
["[DNT] Tuskarr Hold Ladle"] = {
377725,
},
["DEPRECATE - Boy Are My Wings Tired [DNT]"] = {
377730,
},
["Látigo de lengua"] = {
377731,
},
["Spawn Hidden Creature - Event 001"] = {
377733,
},
["[DNT] Funeral Boat Base Visual"] = {
377734,
},
["[DNT] Funeral Boat Visuals"] = {
377735,
},
["[DNT] Funeral Boat QUEST Visual"] = {
377736,
},
["Recently Judged (DNT)"] = {
377740,
},
["Juzgado indigno"] = {
377744,
},
["Juzgado digno"] = {
377746,
},
["¡Alzaos, mugrosillos!"] = {
377747,
378121,
},
["Centaur Hunt Hidden Creature Area Trigger 001"] = {
377748,
},
["Mugrosillos pringosos"] = {
377750,
},
["Convergent Prism - Beam Visual (Yellow) (DNT)"] = {
377751,
},
["Construir trampa"] = {
377752,
},
["Partida del escamandante Sandovren"] = {
377753,
},
["Convergent Prism - Beam Visual (Orange) (DNT)"] = {
377754,
},
["Convergent Prism - Beam Visual (Purple) (DNT)"] = {
377756,
},
["Ráfaga titilante"] = {
377759,
},
["Congelación de trampa de burbuja de estasis"] = {
377764,
},
["Bocanada cargada"] = {
377765,
},
["Partida de la escamandante Viridia"] = {
377768,
},
["Marca de tormenta"] = {
377771,
},
["[DEPRECATED] Kill Credit: Key [DNT]"] = {
377773,
},
["Rabia: Perseverancia"] = {
377779,
},
["Fracturas esqueléticas"] = {
377780,
},
["Compresión temporal"] = {
377781,
},
["Visión desconcertante"] = {
377782,
},
["Alimentado con forraje salvaje"] = {
377783,
377869,
377899,
},
["Remove Aura [DNT]"] = {
377785,
377788,
},
["Disipar beneficio de jugador"] = {
377790,
},
["Beneficio de jugador"] = {
377794,
},
["Marcar embelesado"] = {
377795,
397271,
},
["Recuperación natural"] = {
377796,
},
["Haz de congelación"] = {
377798,
},
["Alimentado hace poco"] = {
377800,
},
["Knockdown + Event (DNT)"] = {
377803,
},
["Figurilla Kalu'ak"] = {
377804,
377823,
378091,
378092,
},
["Cosmetic - Earth Elemental Channel"] = {
377808,
},
["[DNT] AI Cast: 10Z1-WQ09"] = {
377815,
},
["Start Trail [DNT]"] = {
377816,
},
["Reanudación de estasis de burbuja"] = {
377817,
},
["Tajo persistente"] = {
377819,
},
["Consumido por la tierra"] = {
377820,
377821,
},
["Crack Open Ice Hole [DND]"] = {
377833,
},
["Marcar interactuación con Naleidea"] = {
377834,
},
["Don del Mare Magnum"] = {
377836,
378997,
},
["Descarga temporal"] = {
377840,
},
["Pulso de atracción de gusanos"] = {
377841,
},
["Sand Trap Appearance [DNT]"] = {
377843,
},
["Dracthyr Reaction Aura [DNT]"] = {
377845,
},
["Channel: Sleep Zzz Breakable (With Aggro Change"] = {
377846,
},
["Dracthyr Reaction Ping [DNT]"] = {
377848,
},
["Pato atrapado"] = {
377851,
},
["Tiempo inestable"] = {
377853,
389002,
},
["Cuchillada a la garganta"] = {
377854,
},
["Timeport [DNT]"] = {
377856,
},
["Flema infecciosa"] = {
377857,
377859,
377864,
450417,
},
["Interact (Summon Zip Line Bunny)"] = {
377863,
},
["Defense Lattice Appearance [DNT]"] = {
377866,
},
["Invocar a Gulchak"] = {
377870,
377871,
},
["Cercenador secuencial"] = {
377876,
},
["Cosmetic - Ancient of War plus Whelps [DNT]"] = {
377878,
},
["Can Place Net [DNT]"] = {
377882,
},
["Preparando red..."] = {
377883,
},
["Net Timer Aura [DNT]"] = {
377884,
387086,
387097,
},
["Junk Lootable [DNT]"] = {
377890,
386903,
387085,
387101,
},
["Net Looted [DNT]"] = {
377891,
386902,
387092,
387102,
},
["Congelar lava"] = {
377892,
},
["Ice Hole Visual [DND]"] = {
377894,
391274,
},
["Recraft Test"] = {
377898,
},
["[DNT] Fire Wave"] = {
377901,
},
["Summon Tuskarr Ghost Vendor (DNT)"] = {
377902,
},
["Colmillos paralizadores"] = {
377908,
378768,
},
["Expulsar intrusos"] = {
377912,
473383,
},
["Spawn Hidden Creature - Event 002"] = {
377914,
},
["Corazón en botella"] = {
377915,
377978,
377981,
377982,
377983,
377984,
377985,
377986,
377987,
377988,
377989,
381803,
381804,
381805,
381806,
381807,
381808,
381809,
381810,
381811,
381812,
381813,
},
["Cono de congelación"] = {
377917,
},
["Centaur Hunt Hidden Creature Area Trigger 002"] = {
377918,
},
["Aprendiz de jinete de dragones"] = {
377921,
},
["Más allá del infinito"] = {
377922,
},
["Témpanos de lava"] = {
377923,
},
["Llevar cachorro de castor"] = {
377935,
},
["Estiramiento dinámico"] = {
377938,
396756,
},
["Viajes restauradores"] = {
377939,
396758,
},
["Anhelo del cielo"] = {
377940,
396760,
456123,
},
["Searching Through Bag (DNT)"] = {
377942,
377944,
456665,
456668,
},
["Puzzle Boundaries [DNT]"] = {
377946,
},
["Rápidos de sanación superior"] = {
377947,
377950,
},
["Puntero de Gulchak"] = {
377953,
},
["Play Aggro Audio [DNT]"] = {
377958,
},
["Gulchak Move to Location Ping"] = {
377959,
},
["Gafas de lentes partidas"] = {
377960,
},
["Adicto a las emociones"] = {
377964,
456087,
},
["Delirasangre"] = {
377965,
},
["En el hogar volante"] = {
377967,
},
["Hacia las profundidades..."] = {
377971,
},
["Aman'thul Chest Shield [DNT]"] = {
377972,
},
["Soltar cachorro de castor"] = {
377973,
},
["Anomalous Mote Glow [DNT]"] = {
377974,
},
["Backup Kill Credit"] = {
377977,
},
["Quitar cachorro de castor"] = {
377979,
},
["Fervor del cazador de magos"] = {
377980,
378065,
},
["Tajo de tormenta"] = {
377991,
392712,
1218087,
},
["Soltar cachorro herido"] = {
377992,
},
["Vientos mortales"] = {
378003,
378011,
378103,
},
["Generosidad"] = {
378006,
378008,
378009,
},
["Fuego primigenio"] = {
378012,
397336,
421402,
424162,
1218113,
},
["Rallied to Victory (DNT)"] = {
378013,
},
["Inyección de veneno"] = {
378014,
393949,
},
["Frenesí de cuchilladas"] = {
378020,
378024,
378029,
393981,
454472,
},
["Consumiendo"] = {
378022,
381934,
1287897,
},
["Carcaj cargado"] = {
378023,
},
["Omisión Arcana"] = {
378025,
},
["Azure Archives Flight Button - East (DNT)"] = {
378031,
},
["Oliver on the Shoulder [DNT]"] = {
378042,
},
["Nozdormu Orb Hold [DNT]"] = {
378049,
},
["Newsh Test"] = {
378051,
},
["Wyrm Ping (DNT)"] = {
378059,
},
["Gancho Arcano"] = {
378061,
},
["Bañarse en llamas"] = {
378066,
378067,
},
["Summon Detector (DNT)"] = {
378068,
378069,
},
["Family Reunion (DNT)"] = {
378070,
},
["Khadgar Rescue (DNT)"] = {
378072,
378073,
},
["Debilitamiento"] = {
378079,
378080,
},
["Tormenta primigenia"] = {
378083,
386914,
417812,
1218047,
1218090,
1218125,
},
["[DNT] Wind Elevator Visual"] = {
378086,
},
["Vientos de ascenso"] = {
378087,
378088,
389035,
389044,
389045,
389046,
396013,
},
["Chocolate de bolsillo"] = {
378093,
},
["Atmósfera aplastante"] = {
378095,
378108,
385803,
385864,
386346,
},
["Kill Credit - Passion Q2/3 [DNT]"] = {
378096,
},
["Kill Credit - Passion Q3 [DNT]"] = {
378098,
},
["Newsh Test Two"] = {
378109,
},
["Salto de escarcha"] = {
378112,
378113,
},
["Tarasek transportando cajas"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["Alentados para la victoria"] = {
378134,
378139,
},
["Planeo falso"] = {
378147,
},
["Check Supplying the Consortium Already Complete [DNT]"] = {
378148,
},
["Caparazón de granito"] = {
378149,
},
["Capa inferno"] = {
378150,
378162,
},
["Mochila cohete robada"] = {
378171,
383614,
383653,
383654,
383657,
383658,
},
["Núcleo de Magma"] = {
378172,
},
["Esparciendo grano"] = {
378194,
},
["Making a Gift Bonus Reward Q2 [DNT]"] = {
378195,
},
["Hora dorada"] = {
378196,
378213,
},
["Marcado para la carnicería"] = {
378197,
378208,
378229,
378230,
378235,
},
["Invierno perpetuo"] = {
378198,
},
["Summon Toddy (Main Entry)"] = {
378200,
},
["Summon Naleidea (Main Entry)"] = {
378201,
},
["Ping Toddy Entry (Main)"] = {
378203,
},
["Ping Naleidea Entry (Main)"] = {
378204,
},
["Púas puntiagudas"] = {
378205,
},
["Acometida áurea"] = {
378206,
1225876,
},
["Tajo mortal"] = {
378207,
389448,
1250476,
},
["Experto en entrenamiento"] = {
378209,
},
["Objetivo del cazador"] = {
378210,
378215,
468219,
1220815,
},
["Botín dorado"] = {
378214,
378220,
378234,
378982,
},
["Follower Dismiss Ping [DNT]"] = {
378216,
},
["Intoxicado"] = {
378218,
378758,
433183,
},
["Vulnerabilidad de arrabio"] = {
378221,
},
["Bastón Ch2Q1 recibido"] = {
378224,
},
["Ayuda de espíritu anciano"] = {
378225,
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["Efectos visuales del hechizo de ataque automático de Dathea"] = {
378231,
},
["Tenacidad de Basran"] = {
378233,
378238,
398064,
},
["Summon Stephanie Turner [DNT]"] = {
378239,
},
["Tuskarr Fishing [DNT]"] = {
378240,
},
["Carry Sack [DNT]"] = {
378242,
399672,
},
["Sentidos de cobra"] = {
378244,
},
["Vuelve a intentarlo"] = {
378247,
378248,
378251,
378395,
378396,
378398,
378452,
381458,
381487,
381488,
},
["Ping Naleidea Entry (Aspects)"] = {
378249,
},
["Summon Naleidea (Aspects)"] = {
378250,
},
["Has Orb [DNT]"] = {
378252,
},
["Atraer protodragón"] = {
378253,
},
["Atrayendo a un protodragón"] = {
378254,
378303,
378304,
378305,
},
["Mirada maliciosa"] = {
378262,
421965,
421968,
421974,
},
["Fijar limpieza"] = {
378263,
},
["Making a Gift Bonus Reward Q3 [DNT]"] = {
378264,
},
["Raszageth Dissolve Aura"] = {
378267,
},
["[DNT] Magma Ball Invis Aura"] = {
378276,
},
["[DNT] Fire Wave Visuals"] = {
378284,
},
["Join Demon Creator's Spawn Group [DNT]"] = {
378288,
},
["Hunting Party 002 Aura"] = {
378289,
},
["Hunting Party 003 Aura"] = {
378290,
},
["Hunting Party 004 Aura"] = {
378291,
},
["Hunting Party 005 Aura"] = {
378292,
},
["Hunting Party 006 Aura"] = {
378293,
},
["Hunting Party 007 Aura"] = {
378294,
},
["Hunting Party 008 Aura"] = {
378295,
},
["Hunting Party 009 Aura"] = {
378296,
},
["Hunting Party 010 Aura"] = {
378297,
},
["Hunting Party 011 Aura"] = {
378298,
},
["Hunting Party 012 Aura"] = {
378299,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Chocolate pegajoso"] = {
378302,
},
["Lametón pegajoso"] = {
378307,
378309,
381908,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["[DNT] Summon Magma Rock"] = {
378313,
378389,
},
["Inspiración salvaje"] = {
378315,
},
["Putrefacción invocada por tomos"] = {
378391,
378393,
},
["Resguardo salobre"] = {
378394,
},
["Resguardo eléctrico"] = {
378400,
378403,
},
["Quest Aura Removal"] = {
378401,
},
["Marea invernal"] = {
378406,
},
["Iniciativa de jinete de dragones"] = {
378409,
388673,
389959,
396957,
},
["Letargo esmeralda"] = {
378424,
},
["Consejo de Uther"] = {
378425,
},
["Baba corrosiva"] = {
378426,
},
["Tercer vigía"] = {
378431,
},
["Vuelo sin cargas"] = {
378437,
},
["Llama asoladora"] = {
378438,
},
["Haz de puerta titánica 2"] = {
378439,
},
["Invocar morrocotudo enorme"] = {
378440,
388965,
},
["Instintos salvajes"] = {
378442,
424567,
},
["Coraje obsidiana"] = {
378444,
},
["Eject (DNT)"] = {
378447,
468719,
},
["Escarcha fracturada"] = {
378448,
},
["Crédito de instalación desbloqueada"] = {
378450,
},
["Tierra hendiente"] = {
378454,
455255,
455274,
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["Favor de rompemundos"] = {
378461,
378462,
},
["Velo anulador"] = {
378464,
383610,
383618,
1241352,
},
["[DNT] Eruption - Targetting"] = {
378598,
},
["Tormenta de nieve intensa"] = {
378731,
378746,
378754,
},
["Descarga titánica"] = {
378733,
378735,
},
["Ritual dracónico"] = {
378734,
},
["Orden de asesino"] = {
378740,
},
["Tiburón de lava"] = {
378741,
391133,
},
["Summon Illusion Draconic Ritual [DNT]"] = {
378742,
378763,
},
["Accediendo"] = {
378744,
409522,
},
["Manada temible"] = {
378745,
378747,
},
["Picadura de la cobra"] = {
378750,
392296,
},
["Ping Toddy - Hall of Aspects Quest Complete"] = {
378752,
},
["Fervor de Ferren Marcus"] = {
378762,
},
["Precisión asesina"] = {
378765,
},
["Puntería enfocada"] = {
378767,
391685,
},
["Arremetida mortal mejorada"] = {
378769,
},
["Carga rápida"] = {
378771,
378772,
385646,
},
["Purgar superior"] = {
378773,
},
["Inundar"] = {
378776,
378777,
388882,
},
["Domar protodraco"] = {
378778,
},
["Tajo febril"] = {
378780,
378781,
},
["Garras pétreas aplastantes"] = {
378787,
},
["Golpe de las tormentas"] = {
378792,
378793,
396844,
396846,
451453,
},
["Catch - Wait"] = {
378802,
},
["Catch - Hold"] = {
378806,
},
["Corredor de las sombras"] = {
378807,
},
["Embate de brasas"] = {
378811,
},
["Disfraz elemental"] = {
378814,
378887,
},
["Catch - Search"] = {
378817,
},
["Conflagración de magma"] = {
378818,
},
["Catch - Throwing"] = {
378822,
},
["Catch - Impact"] = {
378823,
},
["Ojo elemental"] = {
378830,
},
["Cercenar magia"] = {
378832,
},
["Descarga purulenta"] = {
378835,
392738,
392744,
},
["Presencia de esmeralda"] = {
378837,
},
["Bendición de inferno"] = {
378841,
410261,
410263,
410265,
},
["[DNT] Interact Corpse - Effects"] = {
378842,
},
["Enemistad enfocada"] = {
378845,
},
["Sed de frío"] = {
378848,
378849,
},
["Andanada Arcana"] = {
378850,
378851,
384452,
1216250,
1216253,
1242974,
1272965,
1293512,
1293513,
},
["Salir del Nido Bélico"] = {
378852,
},
["Golpe escalofriante"] = {
378873,
},
["Congelación exhaustiva"] = {
378886,
},
["Tirador certero"] = {
378907,
},
["Munición pesada"] = {
378910,
},
["Munición ligera"] = {
378913,
},
["Frío perforador"] = {
378919,
},
["Perforación ártica"] = {
378922,
},
["Invocar guardián céfiro"] = {
378926,
},
["Filos rebanadores"] = {
378948,
},
["Ventaja táctica"] = {
378951,
},
["Enfoque de lanza"] = {
378953,
},
["Compañero asesino"] = {
378955,
},
["Punta de lanza"] = {
378957,
},
["Generic - Quest Credit on Heal Proc 03 - Remove Aura"] = {
378960,
},
["Aliado energético"] = {
378961,
},
["Dúo mortal"] = {
378962,
397568,
},
["Bocanadas de Ohn'ahra"] = {
378967,
388367,
},
["NPC Self Cast Channel:Setting the Defence Quest [DNS]"] = {
378969,
},
["Acrobacia aérea"] = {
378970,
},
["Generic - Quest Credit on Heal Proc 00 - Aura Applicator"] = {
378972,
},
["Bastión de Luz"] = {
378974,
},
["Dracthyr Starting Experience - Stormwind Gate Scene [DNT]"] = {
378975,
},
["Barrera de la consola principal"] = {
378976,
},
["Vientos de huracán"] = {
378977,
378978,
},
["Splash [DNT]"] = {
378980,
418089,
},
["Final Conversation Credit"] = {
378981,
},
["Final Conversation Credit Delay"] = {
378985,
},
["Enseñanzas de Lycara"] = {
378988,
378989,
378990,
378991,
378992,
},
["Furia de la matriarca"] = {
378993,
},
["Carga mortal"] = {
378995,
},
["Cachiporra"] = {
379005,
394119,
},
["Fuerza de convicción"] = {
379008,
},
["Burbuja Arcana de consola"] = {
379016,
},
["Create Spicy Centaur Recipe (DNT)"] = {
379030,
},
["Lanzamiento de dragauro en consola"] = {
379031,
},
["Aullido sañoso"] = {
379033,
404898,
},
["Visage Form Override Aura [DNT]"] = {
379037,
},
["Manipulador Arcano canalizando hacia la consola."] = {
379038,
},
["Fe en la Luz"] = {
379041,
379043,
},
["Tajo parasitante"] = {
379044,
},
["Frío astillante"] = {
379049,
},
["Barrera helada"] = {
379052,
379080,
381590,
381591,
},
["Cerveza dracónica añeja"] = {
379076,
},
["Resguardo restaurador"] = {
379134,
381246,
391915,
391916,
},
["Potenciación de sello"] = {
379256,
},
["[DNT] Create Tuesday Item - Tea Leaves"] = {
379377,
},
["Invocación acelerada"] = {
379391,
},
["[DNT] Create Thursday Item"] = {
379392,
},
["[DNT] Create Sunday Item + Summon"] = {
379393,
},
["Espinas lanzadas"] = {
379395,
379403,
379405,
379407,
},
["Espinas prósperas"] = {
379396,
379422,
},
["Anomalía extravagante de las Ruinas de Karnthar"] = {
379398,
},
["Crédito de interacción con registro de vigía"] = {
379400,
},
["Lanzar lava"] = {
379404,
379406,
379408,
379410,
381329,
394969,
394970,
394971,
394972,
394973,
},
["Niebla en descomposición"] = {
379409,
379425,
},
["Invocar inyector volátil"] = {
379412,
396000,
},
["Cólera del gran bastón potenciada"] = {
379413,
379419,
380483,
390711,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
},
["Gran bastón potenciado"] = {
379417,
392194,
},
["Summon Toddy"] = {
379421,
},
["Presencia despierta"] = {
379423,
},
["Anomalía de las Ruinas de Karnthar"] = {
379424,
},
["Pulverizando"] = {
379492,
},
["Tormenta de vendaval"] = {
379493,
380161,
380163,
},
["Corriente protectora"] = {
379494,
381675,
385538,
},
["Lanza ósea Uktulut"] = {
379720,
},
["Summon Illusion Ritual [DNT]"] = {
379757,
},
["Cancel Tuskarr Spear Aura [DNT]"] = {
379787,
},
["Gnoll Daggers in Tuskarr Visual (DNT)"] = {
379890,
},
["[DNT] Fish Interact - Ping 1"] = {
379984,
},
["Veneno pujante"] = {
379985,
380148,
395630,
1311516,
1311521,
1311524,
},
["[DNT] Channel Floating Scroll"] = {
379988,
},
["Hall of Aspects Attacker Ping 2"] = {
379989,
},
["Hall of Aspects Attacker Ping 3"] = {
379990,
},
["Hall of Aspects Attacker Ping 4"] = {
379991,
},
["Hall of Aspects Attacker Ping 5"] = {
379992,
},
["Hall of Aspects Ping Construct"] = {
379997,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Dead)"] = {
379998,
},
["Subidón de celeridad"] = {
379999,
},
["Subidón de golpe crítico"] = {
380014,
},
["Subidón de maestría"] = {
380015,
},
["Ráfagas residuales"] = {
380016,
385346,
},
["Subidón de versatilidad"] = {
380017,
},
["Celeridad debilitada"] = {
380038,
},
["Golpe crítico debilitado"] = {
380061,
},
["Maestría debilitada"] = {
380083,
},
["Versatilidad debilitada"] = {
380115,
},
["Toddy del Salón de los Aspectos"] = {
380149,
},
["Blue Dragon Battle (DNT)"] = {
380150,
},
["Subcero"] = {
380154,
},
["Kill Credit: Dummy Destroyed [DNT]"] = {
380155,
},
["Cancelar putrefacción de banda"] = {
380156,
},
["Training Dummy Aura A [DNT]"] = {
380157,
},
["Training Dummy Aura B [DNT]"] = {
380158,
},
["Area Trigger: Staff [DNT]"] = {
380159,
},
["Training Dummy Aura D [DNT]"] = {
380160,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Summon Lunker (Lava)"] = {
380169,
},
["Gran bastón de la vigilante de linaje potenciado"] = {
380174,
380176,
380682,
381349,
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
["Resolución de cruzado"] = {
380188,
383843,
},
["Vermis devoradora"] = {
380482,
},
["Escalofrío profundo"] = {
380717,
381006,
381064,
391634,
},
["Channel: Cook Gorloc Eggs (Goblin Male) [DNT]"] = {
380751,
},
["FX Test Breath Channel [DNT]"] = {
380774,
},
["[DNT] Ping Baby"] = {
381236,
},
["Trastazo"] = {
381237,
},
["MAD WITH TREASURE!!!"] = {
381239,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["[DNT] MAD WITH TREASURE!!! - Periodic"] = {
381245,
},
["[DNT] Necromancer Cosmetic Aura"] = {
381247,
},
["Escamas eléctricas"] = {
381249,
381250,
389202,
470712,
470715,
1251538,
1251541,
},
["Latigazo eléctrico"] = {
381251,
391585,
},
["[DND] Call for Boss"] = {
381252,
},
["Tierra despierta"] = {
381253,
381315,
381486,
382537,
382595,
382776,
382812,
382823,
387347,
395686,
395960,
397764,
397779,
},
["Aura de bloqueo de Latigazo eléctrico"] = {
381254,
},
["Pergamino de ventas"] = {
381258,
384486,
384487,
385197,
},
["I'm a Template Character"] = {
381259,
},
["Ubicación de carga 001"] = {
381261,
},
["Cartel de artesano"] = {
381262,
381547,
},
["Ubicación de carga 000"] = {
381263,
},
["Ampolla aireada de manos rápidas"] = {
381264,
381270,
393665,
393689,
393692,
395802,
},
["Ubicación de carga 002"] = {
381265,
},
["Ubicación de carga 003"] = {
381267,
},
["Ubicación de carga 004"] = {
381268,
},
["Ubicación de carga 005"] = {
381269,
},
["Cancel Charge Auras"] = {
381271,
},
["Garra doblada de Segamuerte"] = {
381274,
},
["JR de bocadillo de chat sobre Merithra"] = {
381279,
},
["Kid Alert (DNT)"] = {
381283,
},
["Catalogando"] = {
381284,
},
["Summon Kid"] = {
381287,
},
["Pillar of Light"] = {
381291,
},
["Crab Shackle Chain Beam [DNT]"] = {
381295,
},
["Channel: Hold Lantern (Explorers, Uldaman) (Kul Tiran Female Only) [DNT]"] = {
381296,
},
["Oshigol Slap Aura"] = {
381297,
},
["[DNT] Carrying"] = {
381299,
},
["Tambores de pellejo feral"] = {
381301,
},
["Energía desenfrenada"] = {
381302,
381306,
384406,
397367,
1293612,
1293616,
},
["Repulsión de puñetazo gigante"] = {
381303,
},
["Aguas de las cascadas"] = {
381304,
381312,
},
["[DND] JZB Test Spell Channel"] = {
381309,
},
["[DNT] Channel: Read Floating Book (Dragon)"] = {
381314,
},
["[DND] JZB Test Spell Application Tracker"] = {
381316,
},
["Tienda gnoll de brea"] = {
381318,
},
["Dominar energía"] = {
381319,
},
["Canalización de actuación de haz de escáner"] = {
381324,
},
["Weapons in Mammoth Visual (DNT)"] = {
381325,
},
["[DNT] Teleport to Seat of the Aspects"] = {
381326,
},
["Forzar lanzamiento de puñetazo"] = {
381327,
},
["[DND] Locked Out"] = {
381330,
},
["Núcleo de infusión"] = {
381331,
381333,
381334,
381335,
},
["Remove lantern aura [DNT]"] = {
381336,
},
["[DNT] Channel Arcane"] = {
381337,
},
["Channel: A.F Kay Eat Cupcake [DNT]"] = {
381338,
},
["Atrapar alabrillantes joviales"] = {
381339,
},
["Red de alabrillantes"] = {
381340,
},
["El taumaturgo está canalizando hacia la consola"] = {
381341,
},
["Haz de sacudida de Lathos"] = {
381342,
},
["La máscara quitada"] = {
381343,
},
["Summon Ice Fishing Pool [DND]"] = {
381348,
},
["[DNT] Pushing Wind - Audio RTPC Aura"] = {
381350,
},
["[DNT] Pushing Wind - Cancel Audio Aura"] = {
381351,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene [DNT]"] = {
381355,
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
["Cancel Aura (DNT)"] = {
381374,
456482,
456672,
456888,
456949,
463809,
1239737,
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
["Sentidos en descomposición"] = {
381379,
381387,
381694,
454471,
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
["Gossip conversation [DNT]"] = {
381390,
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
["Púas heladas"] = {
381408,
},
["Training Dummy Aura C [DNT]"] = {
381409,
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
383141,
},
["Scanner Beam SPELL TRIGGER"] = {
381421,
},
["Generic Target Visual [DNT]"] = {
381422,
444832,
458405,
1262684,
},
["Breath Fire [DNT]"] = {
381425,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["Pillar of Flame Effect [DNT]"] = {
381428,
},
["Start Quest (DNT)"] = {
381433,
381443,
},
["Debug - Print Caster and Target [DND]"] = {
381434,
},
["Chieftain holding Ipko [DNT]"] = {
381435,
},
["Golpe hirviente"] = {
381438,
},
["[DNT] Teleport to Tyrhold"] = {
381445,
},
["Fishing (Chen Stormstout Pole + Ducky Bobber) [DNT]"] = {
381448,
},
["Aura: Zen Flight [DNT]"] = {
381449,
381456,
},
["Dragonspawn Cast While Moving, Blue [DNT]"] = {
381450,
},
["Principios del remontamiento"] = {
381451,
},
["[DNT] Monday Item - Send Event"] = {
381452,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["10.0 Explorers - Ch1Q3 - No Quest to Give - Ping Naleidea to Leave"] = {
381457,
},
["Create Yusa's Hearty Stew Recipe (DNT)"] = {
381459,
},
["Timoembrujo"] = {
381463,
381466,
},
["Dragonspawn Pink Sunlasses  [DNT]"] = {
381465,
},
["Personal Spotlight [DNT]"] = {
381467,
},
["Agarrar potrillo"] = {
381468,
},
["[DNT] Create Monday Item"] = {
381469,
},
["Tótem timoembrujo"] = {
381470,
},
["Fragmento de lanza en erupción"] = {
381471,
381475,
381484,
381586,
},
["[DNT] Ultimate Cover"] = {
381477,
},
["Dracthyr Reaction to Flight Ping [DNT]"] = {
381478,
},
["Dracthyr Reaction to Fire Breathing Ping [DNT]"] = {
381479,
},
["[DNT] Create Thursday Item - Summon Fish - 2"] = {
381480,
},
["[DNT] Create Thursday Item w/ Summon Spell"] = {
381481,
},
["Forjafuego"] = {
381482,
},
["Lloviendo"] = {
381489,
},
["Degradando"] = {
381490,
381491,
381492,
381493,
388387,
443223,
443224,
443225,
443226,
445892,
},
["Rugido del despertar"] = {
381497,
381507,
381511,
},
["[DNT] Get Scale"] = {
381498,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
383007,
},
["Olvidar jinete de dragones"] = {
381500,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Aprender jinete de dragones"] = {
381506,
381569,
381571,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["Golpetormentas"] = {
381512,
381513,
381514,
381515,
},
["Ráfaga de nubes interruptora"] = {
381516,
},
["Aliento de fuego rugidor"] = {
381525,
381526,
381969,
1312684,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Telix el Cuernotormenta"] = {
381529,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["Impactos pesados"] = {
381535,
381548,
},
["Mucosidad gélida"] = {
381537,
381538,
},
["[DNT] Passive Arcane Pedestal Visual"] = {
381541,
},
["[DNT] Create Sunday Item - Summon Toad"] = {
381546,
},
["[DNT] Create Sunday Item"] = {
381551,
},
["Stick in Mouth (DNT)"] = {
381554,
},
["Receptáculo elemental temporal"] = {
381555,
381581,
381715,
381767,
},
["Vientos concentrados"] = {
381556,
},
["Invocar águila de viento corrupta"] = {
381557,
},
["Temporary Elemental Vessel Quest Credit"] = {
381561,
381718,
},
["Recogiendo trufa"] = {
381563,
},
["[DNT] Enable Marked for Butchery"] = {
381565,
},
["[DNT] Enable Gash Frenzy"] = {
381566,
},
["[DNT] Enable Bladestorm"] = {
381567,
},
["[DNT] Enable Greater Healing Rapids"] = {
381568,
},
["Erosionar"] = {
381570,
},
["[DNT] 10FX Fire Beam -> STATE_OMNI"] = {
381572,
},
["[DNT] Passive Arcane Energy Visual"] = {
381573,
},
["Asalto sísmico"] = {
381576,
381595,
388883,
},
["Romper magia"] = {
381582,
},
["Aliento de relámpagos voladores"] = {
381583,
},
["Kyrakka"] = {
381589,
382478,
382479,
382480,
382520,
382521,
382677,
398294,
398295,
398299,
},
["Aplauso atronador"] = {
381593,
},
["[DNT] Enable Ult"] = {
381594,
},
["Flema infernal"] = {
381602,
381605,
381606,
381607,
381862,
381864,
382299,
384494,
1309548,
},
["Aceleración de reloj de bolsillo"] = {
381609,
},
["[DND] Summon Quaking Spike"] = {
381611,
},
["Guja de guerra Illidari"] = {
381616,
},
["Versatilidad de ladrón"] = {
381619,
},
["Emboscada mejorada"] = {
381620,
},
["Tacañería"] = {
381621,
},
["Precisión en el lanzamiento"] = {
381629,
},
["Garrote mejorado"] = {
381632,
392401,
392403,
},
["[DNT] In Training Area"] = {
381633,
},
["Venenos sañosos"] = {
381634,
},
["Ritual terráneo"] = {
381635,
386923,
},
["[DNT] Backup Renewed Proto-Drake"] = {
381636,
},
["Dosis letal"] = {
381640,
},
["Mage Portal"] = {
381642,
},
["Dragon Orb Tracker (DNT)"] = {
381643,
},
["Radiancia interior"] = {
381644,
386405,
450720,
},
["Estado caótico"] = {
381645,
},
["[DND] Elemental Artifact"] = {
381646,
381762,
},
["Trotaplanos"] = {
381647,
},
["[DND] Elemental Artifact Turn In"] = {
381648,
381717,
},
["Observatorio Cima Celestial"] = {
381651,
},
["Fallo sistemático"] = {
381652,
},
["Runa elemental"] = {
381656,
},
["Deceleración temporal"] = {
381660,
382801,
383726,
396211,
1230569,
},
["Cosmetic - Holding a Log"] = {
381661,
},
["Tempestad incandescente"] = {
381662,
381663,
381670,
},
["Veneno amplificador"] = {
381664,
383414,
394328,
},
["Cosmetic - Holding a Large Stick"] = {
381665,
},
["Conocimiento enfocado"] = {
381666,
381668,
},
["[DND] Elemental Artifact Interact"] = {
381671,
381763,
396926,
396931,
},
["Seguir la corriente"] = {
381678,
},
["Llevando energía inestable"] = {
381680,
},
["Acabar con la presa"] = {
381681,
},
["Volteando"] = {
381682,
},
["Puñalada presta"] = {
381683,
381692,
},
["Rebosante de vida"] = {
381684,
381689,
},
["Remolino viviente"] = {
381685,
381701,
384327,
384331,
396075,
},
["Vientos inestables"] = {
381688,
381980,
388557,
388562,
398331,
398335,
},
["Defensa de tempestad"] = {
381690,
},
["Energía Arcana estabilizada"] = {
381695,
383491,
},
["Event Timer [DNT]"] = {
381696,
},
["10.0 Explorers - Ch1Q4 - Ping Naleidea to Leave"] = {
381697,
},
["Forjatormenta prendido"] = {
381699,
381700,
},
["Haz de plataforma de salto de tierra en fuego"] = {
381702,
},
["10.0 Explorers - Ch1Q5 - Ping Naleidea to Leave"] = {
381703,
},
["Escama de magmamut mutada"] = {
381705,
381727,
},
["Cosmetic - Sleep Zzz - Very Small Zs"] = {
381710,
},
["Asustar cornisapitos"] = {
381711,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Eyectar bebés cornisapo"] = {
381713,
},
["Nube de lluvia triste"] = {
381714,
},
["Sombrero chulo"] = {
381716,
381719,
},
["[DNT] Vision of the Past"] = {
381722,
389172,
403792,
403960,
408613,
411387,
},
["Loot Supplies - No Spawn (DNT)"] = {
381723,
},
["[DNT] Summon Rift - 1a - Timelings"] = {
381728,
},
["[DNT] Summon Rift - 1b - Timeling + Quillboar"] = {
381730,
},
["[DNT] Summon Rift - 3a - Corgi"] = {
381733,
},
["Piedra del protector ancestral"] = {
381734,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["Crías capturadas"] = {
381736,
},
["[DNT] Summon Rift - 2a - Raptor"] = {
381739,
},
["[DNT] Summon Rift - 4a - Murloc"] = {
381744,
},
["Vínculo primordial"] = {
381755,
1279819,
},
["Embate de tentáculo mutado"] = {
381760,
},
["Maldición de escarcha permanente"] = {
381765,
},
["Botín de Neltharus"] = {
381766,
381768,
381954,
381955,
381956,
381957,
},
["Entereza de los Kalu'ak"] = {
381769,
},
["[DND] Summon Eruption"] = {
381771,
},
["Fusión de flujo"] = {
381776,
381777,
},
["Llamas del Señor del Fuego"] = {
381784,
},
["Incluso más allá"] = {
381787,
},
["Misil de tierra"] = {
381791,
},
["Carga de salto de fuego en tierra"] = {
381792,
},
["Inmunidades a la plataforma de salto de los titanes"] = {
381793,
},
["Eliminar inmunidades de plataforma de salto de los titanes"] = {
381794,
},
["Visión de plataforma de salto de los titanes"] = {
381795,
},
["Carga de salto de tierra en fuego"] = {
381796,
},
["Receta de Zoldyck"] = {
381798,
},
["Hojas templadas por los dragones"] = {
381801,
},
["Carnicería indiscriminada"] = {
381802,
385747,
385754,
},
["[DNT] Dragon Glyph"] = {
381814,
},
["Tótem de descomposición"] = {
381821,
382066,
},
["Raszageth Debug - Kill Elementals"] = {
381829,
},
["[DNT] Summon Rift - 2b - Raptor + Timeling"] = {
381831,
},
["[DNT] Summon Rift - 3b - Timelings + Corgi"] = {
381832,
},
["[DNT] Summon Rift - 4b - Timelings + Murloc"] = {
381833,
},
["Fuerza súbita"] = {
381836,
},
["Detonación de tierra"] = {
381837,
394730,
394731,
},
["[DND] Quest Tracking Data Storage"] = {
381841,
},
["Ice Burrow [DNT]"] = {
381842,
},
["Marcar escape de Naleidea"] = {
381844,
},
["Pistoletazos rápidos"] = {
381846,
},
["Prototipo de barda regia terminado"] = {
381848,
},
["Prototipo de barda de expedicionario terminado"] = {
381849,
},
["Vid tractora"] = {
381850,
412032,
413970,
414125,
414226,
},
["[DNT] Wiggly Plant Pully Thing Pull Complete"] = {
381851,
},
["Desplazándose..."] = {
381853,
381854,
381855,
385795,
385796,
385797,
385798,
385799,
385800,
},
["Murgafas"] = {
381856,
},
["Recolector de energía"] = {
381858,
},
["Dríade Honoraria"] = {
381859,
},
["[DNT]Summon Whelpling"] = {
381861,
381904,
381905,
381906,
381907,
},
["Tormenta de viento voraz"] = {
381863,
},
["Ascuas llameantes"] = {
381866,
381868,
384773,
1312669,
},
["[DNT] Pulling Wiggly Plant Pully Thing - Beam"] = {
381869,
},
["Cultivo de surcacielos"] = {
381870,
},
["Caza de jinete celestial"] = {
381871,
},
["Copiloto"] = {
381873,
},
["[DND] Stolen Supplies Target"] = {
381875,
},
["[DNT] Talk to Thomas - Wonders of the World"] = {
381876,
},
["Aguante en combate"] = {
381877,
},
["Maniobras hábiles"] = {
381878,
},
["Pérdida de inhibición"] = {
381879,
},
["[DND] Reclaimed Supplies"] = {
381880,
},
["[DNT] NPC Beam - 2 - UI Override Button"] = {
381886,
},
["[DNT] NPC Beam - 1 - Area Trigger"] = {
381889,
},
["[DNT] Photography Mode - Anim 1"] = {
381890,
},
["[DNT] Photography Mode"] = {
381891,
},
["Faltriquera podrida"] = {
381893,
},
["Ruined Wagon [DNT]"] = {
381896,
},
["Blaster Ping (DNT)"] = {
381897,
},
["¡Feliz!"] = {
381899,
},
["Dispensador de galletas"] = {
381902,
},
["Atrapado por Tormenta de viento voraz"] = {
381909,
},
["[DNT] Rira Energy Controller"] = {
381910,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Clone"] = {
381916,
},
["Prevent Kick (DNT)"] = {
381917,
},
["Holding Umbrella [DNT]"] = {
381919,
},
["Mote Disappears [DNT]"] = {
381920,
381963,
},
["Uróboros"] = {
381921,
387350,
},
["Artificiero temporal"] = {
381922,
},
["Inhalador de almas de zapacelerador"] = {
381924,
387246,
403879,
},
["Create Air Soul (DNT)"] = {
381925,
},
["Create Earth Soul (DNT)"] = {
381926,
},
["Create Fire Soul (DNT)"] = {
381927,
},
["Create Frost Soul (DNT)"] = {
381928,
},
["Cámara de magma"] = {
381932,
381933,
},
["Destello de relámpago"] = {
381936,
},
["[DNT] Ping Celormu 1"] = {
381942,
},
["[DNT] Ping Celormu 2"] = {
381943,
},
["[DNT] Ping Celormu 3"] = {
381944,
},
["Mareo de Ley"] = {
381947,
385973,
},
["[DNT] NPC Beam - 3 - Cancel Auras"] = {
381948,
},
["[DNT] TEST Pose Anim Kits"] = {
381961,
},
["[DNT] Teleport to Titan Door"] = {
381970,
},
["Defeated [DNT]"] = {
381972,
},
["Channel: Sandstorm [DNT]"] = {
381975,
},
["Perched Sideways on Tree (DNT)"] = {
381976,
},
["Manifest Evil Presence"] = {
381977,
},
["[DNT] Dragonspawn Casting - Crate Hold"] = {
381979,
384599,
},
["[DNT] Path Marker"] = {
381981,
383148,
388096,
398923,
},
["In Range of Dragonspawn Yelling [DNT]"] = {
381983,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["Cortes precisos"] = {
381985,
},
["Alchemical Breakthrough Bonus Potions (DNT)"] = {
381986,
},
["Alchemical Breakthrough Bonus Phials (DNT)"] = {
381987,
},
["Cortador presto"] = {
381988,
},
["Suerte prolongada"] = {
381989,
},
["Despachado sumariamente"] = {
381990,
},
["10.0 Explorers - Ch1Q3 - Naleidea Offers Next Steps and then Leaves"] = {
381992,
},
["10.0 Explorers - Ch1Q4 - Naleidea Offers Next Steps and then Leaves"] = {
381994,
},
["10.0 Explorers - Ch1Q5 - Naleidea Offers Next Steps and then Leaves"] = {
381995,
},
["Reunion Scene (DNT)"] = {
381997,
},
["Otter Water Jump (DNT)"] = {
381999,
},
["Dentellada hirviente"] = {
382002,
382005,
},
["Quaking Cavern [DNT]"] = {
382004,
},
["Cave In [DNT]"] = {
382006,
},
["Lanzando piqueta de Haephesta"] = {
382013,
},
["Abandon Q66729 (DNT)"] = {
382014,
},
["Acariciando..."] = {
382016,
},
["Tocado por el velo"] = {
382017,
},
["Desbordamiento de marea"] = {
382018,
},
["Arma de Vida terrestre"] = {
382021,
382022,
382023,
382024,
},
["Arma Lengua de Fuego mejorada"] = {
382027,
382028,
},
["Maestría de tótems de agua"] = {
382030,
},
["Rannan mejora el G.U.A.Y."] = {
382031,
},
["Cámara de eco"] = {
382032,
},
["Oleada de escudos"] = {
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
["Olas continuas"] = {
382046,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Corazón resquebrajado de Umbracráneo"] = {
382052,
},
["Quest Controls [DNT]"] = {
382057,
},
["Alteración de Uldaman"] = {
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
["Eyectar barril de cornisapos"] = {
382065,
},
["Tirando de cornisapito"] = {
382068,
},
["Energías tintineantes"] = {
382074,
},
["Energías tarareantes"] = {
382075,
},
["Energías cantarinas"] = {
382076,
},
["Marca de Tierra de Encarnación"] = {
382078,
},
["Marca de Escarcha de Encarnación"] = {
382079,
},
["Marca de Fuego de Encarnación"] = {
382080,
},
["Inspirado por la Tierra"] = {
382081,
},
["Inspirado por la Escarcha"] = {
382082,
},
["Inspirado por el Fuego"] = {
382083,
},
["Niebla de plaga"] = {
382084,
383079,
389146,
392624,
392625,
},
["Juramentado primalista"] = {
382085,
},
["Descargas electrificadas"] = {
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
["Tomo negro antiguo"] = {
382104,
384144,
385183,
385207,
},
["[DNT] Training"] = {
382105,
382107,
},
["Vaina de vida rebosante"] = {
382108,
384646,
385999,
},
["Saeta de centinela"] = {
382111,
},
["Astilla degenerativa"] = {
382112,
385830,
385838,
},
["Derribo de géiser"] = {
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
["Bengala gnoll de frenesí"] = {
382119,
395874,
395875,
},
["Fulminación primigenia"] = {
382120,
},
["Robo de poder"] = {
382126,
},
["Red cristalina"] = {
382130,
394618,
},
["Diamante frenamuerte"] = {
382132,
397405,
397407,
397510,
397511,
397746,
},
["Postura elemental: hielo"] = {
382133,
},
["Cebo de criaturas esquivas"] = {
382134,
383132,
},
["Cancelar derribo"] = {
382138,
},
["Cuerno de banda del hogar"] = {
382139,
387777,
},
["Matriz resonadora"] = {
382141,
383888,
384037,
384792,
},
["Colección inferno"] = {
382147,
},
["Egg Sparkles [DNT]"] = {
382158,
},
["Llamar a alimaña agradecida"] = {
382159,
},
["Vigilancia de cuidador"] = {
382161,
},
["Invocar grupo de caza"] = {
382163,
382164,
},
["[DNT] Pose"] = {
382165,
},
["[DND] Reclaimed Supplies Credit"] = {
382166,
},
["Cornisapo fiestero"] = {
382170,
},
["Pastorear oveja"] = {
382176,
},
["Machaque Arcano"] = {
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
["Cuidados recibidos"] = {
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
["Oleada primigenia mejorada"] = {
382191,
},
["Búsqueda de peligro"] = {
382192,
},
["Estudiar disco"] = {
382193,
},
["Afinidad con lobo ancestral"] = {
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
["Vientos de Al'akir"] = {
382215,
382216,
},
["Pisotón ancho"] = {
382233,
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
["Desempolvamiento Arcana"] = {
382259,
},
["Juego de pies rápido"] = {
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
["Robo temporal"] = {
382264,
382279,
},
["Carga vehemente"] = {
382265,
382267,
382274,
382276,
382277,
382278,
},
["[DNT] Ritual"] = {
382269,
},
["Regeneración de Domar protodraco"] = {
382271,
},
["[DNT] Console Activate"] = {
382273,
},
["Hoja consagrada"] = {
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
["Reflejos rápidos"] = {
382297,
1241851,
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
384434,
386507,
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
385939,
385942,
386127,
386136,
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
["Pescapeces de khaz'gorita"] = {
382329,
},
["Bote de combustión de criaturas"] = {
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
["T.R.A.M.P.A.T.O."] = {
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
384496,
384501,
384515,
384516,
384518,
384519,
},
["Modificación: circuitería conectada a tierra"] = {
382344,
},
["Fusibles de seguridad surtidos"] = {
382345,
},
["Cables sujetos de cualquiera manera"] = {
382346,
},
["Rayo marchitador"] = {
382347,
382410,
382412,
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
385347,
415446,
},
["Botón Y.O.G.A.N.O. MK 10"] = {
382353,
384068,
384071,
},
["Cajón sospechoso que hace tictac"] = {
382354,
},
["Bote de combustión de criaturas para tontos"] = {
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
386322,
386324,
386364,
386365,
386366,
386367,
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
["Rebuscar en la chatarra"] = {
382374,
},
["Puñado de tornillos de serevita"] = {
382375,
},
["Muelle de presión cargado"] = {
382376,
},
["Pólvora siempreardiente"] = {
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
385765,
385860,
385885,
385886,
385891,
385892,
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
["Conversation Aura: Talk/Point/Roarr [DNT]"] = {
382409,
},
["Escalofrío despierto"] = {
382414,
384694,
385811,
},
["Danza refrescante"] = {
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
["Descarga de tormenta rencorosa"] = {
382426,
},
["Gran banquete de los Kalu'ak"] = {
382427,
},
["Encono"] = {
382428,
388550,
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
456202,
456590,
},
["[DND] Tool Visual"] = {
382432,
},
["Tótem putrecanto"] = {
382435,
},
["Porcupine Hide Emote [DNT]"] = {
382438,
},
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Cantopútrido"] = {
382444,
382448,
},
["[DNT] Launch Boulder"] = {
382451,
},
["Tarro de baba sobrante"] = {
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
["Inferno al rojo vivo"] = {
382455,
},
["[DNT] Tuskarr Kite Master"] = {
382456,
},
["[DNT] Olias Finish Ritual"] = {
382457,
},
["Secuelas resonantes"] = {
382458,
},
["Spark - Visual Only"] = {
382460,
403653,
},
["[DNT] Hit by Rock"] = {
382464,
},
["Herramienta potenciadora"] = {
382465,
},
["Comunión con las islas"] = {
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
["Huida de oveja"] = {
382470,
383566,
},
["Axebeak Holding Fruit [DNT]"] = {
382472,
},
["[DNT] Luna Periodic Test"] = {
382473,
},
["Oleada de descomposición"] = {
382474,
},
["10.0 Quest - Plains - Toy - Rock of Appreciation - Summon - Feast of Appreciation - Feast"] = {
382475,
},
["Mordisqueando"] = {
382477,
},
["Hielo rígido"] = {
382481,
},
["Chorro viviente"] = {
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
["Detección de anomalías I"] = {
382498,
382499,
},
["Target Objects [DNT]"] = {
382500,
},
["Sortear mecanismos"] = {
382501,
382502,
},
["Ponzoña oscura"] = {
382504,
},
["Toddy's Torch [DNT]"] = {
382510,
},
["Remates de las Sombras"] = {
382511,
},
["Descubrir debilidad mejorado"] = {
382512,
},
["Ni rastro"] = {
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
["Tharohn canalizando hacia la consola"] = {
382546,
},
["Herramienta potenciada"] = {
382547,
},
["[DNT] Charged Focus"] = {
382548,
},
["Ganar es sufrir"] = {
382549,
382551,
},
["Sucesión de las estaciones"] = {
382550,
},
["Corteza de hierro mejorada"] = {
382552,
},
["Furiatormenta"] = {
382555,
382556,
},
["Pacificado temporalmente"] = {
382557,
},
["Egg Wagon Post Summon Ping [DNT]"] = {
382560,
},
["Barrera de hielo en masa"] = {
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
["Tormenta de bichos"] = {
382570,
382572,
},
["Buenaventura de Tyr"] = {
382573,
382578,
},
["Desdén de Tyr"] = {
382576,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Disparo de centella"] = {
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
["Tocado por los espíritus"] = {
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
["Play Movie"] = {
382634,
382711,
382714,
382715,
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
["Tempestad en espiral"] = {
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
["Proyectil de Raszageth"] = {
382668,
},
["Raszageth Ping (DNT)"] = {
382669,
},
["Flecha de vendaval"] = {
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
["Explosión de tempestad"] = {
382673,
},
["Storm Target Ping (DNT)"] = {
382674,
},
["Invocar vástago rubí"] = {
382680,
382681,
},
["Ala"] = {
382688,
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
},
["End of RTC: Raszageth [DNT]"] = {
382699,
},
["World RP Restriction Aura"] = {
382703,
},
["Aliviar escamas"] = {
382704,
},
["World RP Cancel Aura"] = {
382706,
},
["Guardia volcánica"] = {
382708,
397010,
425030,
430029,
430031,
},
["Baraja: en tiempo de reutilización"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["Daño humeante"] = {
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
["Energía de frutadragón"] = {
382733,
392721,
},
["Guardia aérea"] = {
382734,
},
["Zorig se ha unido"] = {
382736,
},
["Reflejos defensivos"] = {
382741,
},
["Pillarlos por sorpresa"] = {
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
["Latigazo pringoso"] = {
382749,
},
["Adicción al maná"] = {
382750,
},
["[DNT] Anti-Air in Range"] = {
382751,
401267,
},
["Colección de la Luna Negra: General en tiempo de reutilización"] = {
382752,
},
["En su punto de mira"] = {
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
["¡Matar y hablar!"] = {
382769,
},
["¡Muerto pero enamorado!"] = {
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
["Canalización Arcana de cuidador Arcano"] = {
382793,
},
["Tripulación inquieta"] = {
382794,
394801,
},
["Scene: Dragons Arrival [DNT]"] = {
382797,
},
["Contagio marchito"] = {
382798,
382802,
382808,
383087,
},
["Protección acumulativa"] = {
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
["Cría de red trémula"] = {
382811,
},
["Wrathion y Ebyssian 01"] = {
382815,
},
["Wrathion y Ebyssian 02"] = {
382816,
},
["Azotado por el viento"] = {
382817,
},
["Summon Lillistrazsa [DNT]"] = {
382818,
382819,
},
["Agraciado por el viento"] = {
382821,
},
["Velocidad temporal"] = {
382824,
382826,
384360,
},
["Conducto de Tyrhold"] = {
382825,
},
["Escoltando al pato feliz"] = {
382828,
},
["Expurgación Arcana"] = {
382829,
},
["Summon Lunker (BIGGER Lava)"] = {
382831,
},
["Cosmetic - Breath Bubbles (Bigger)"] = {
382834,
},
["As de Fuego"] = {
382835,
},
["Brutalizar"] = {
382836,
1300243,
1300244,
},
["Dos de Fuego"] = {
382837,
},
["Tres de Fuego"] = {
382838,
},
["Cuatro de Fuego"] = {
382839,
},
["Cinco de Fuego"] = {
382840,
},
["Seis de Fuego"] = {
382841,
},
["Siete de Fuego"] = {
382842,
},
["Ocho de Fuego"] = {
382843,
},
["As de Escarcha"] = {
382844,
},
["Dos de Escarcha"] = {
382845,
},
["Tres de Escarcha"] = {
382846,
},
["Cuatro de Escarcha"] = {
382847,
},
["Cinco de Escarcha"] = {
382848,
},
["Seis de Escarcha"] = {
382849,
},
["Siete de Escarcha"] = {
382850,
},
["Ocho de Escarcha"] = {
382851,
},
["As de Tierra"] = {
382852,
},
["Dos de Tierra"] = {
382853,
},
["Tres de Tierra"] = {
382854,
},
["Cuatro de Tierra"] = {
382855,
},
["Cinco de Tierra"] = {
382856,
},
["Seis de Tierra"] = {
382857,
},
["Siete de Tierra"] = {
382858,
},
["Ocho de Tierra"] = {
382859,
},
["As de Aire"] = {
382860,
},
["Dos de Aire"] = {
382861,
},
["Tres de Aire"] = {
382862,
},
["Cuatro de Aire"] = {
382863,
},
["Cinco de Aire"] = {
382864,
},
["Seis de Aire"] = {
382865,
},
["Siete de Aire"] = {
382866,
},
["Ocho de Aire"] = {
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
["Cañón Arcano"] = {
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
["Desplazado temporalmente"] = {
382879,
},
["Trozo de tarta"] = {
382882,
},
["Succionar descomposición"] = {
382883,
382887,
},
["¡Delicioso!"] = {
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
["Portabarajas de escamas bronce"] = {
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
["Enseñanzas adaptables"] = {
382938,
},
["Placas reforzadas"] = {
382939,
},
["[DNT] Follow Me"] = {
382942,
},
["Experiencia del hábil"] = {
382944,
383295,
389308,
},
["Comiendo sopa"] = {
382945,
388735,
412688,
412715,
424589,
1277452,
},
["Golpes descontrolados"] = {
382946,
392778,
},
["Defensa ancestral"] = {
382947,
},
["Desafío perforador"] = {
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
["Colección de la Luna Negra: Inferno"] = {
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
["Minería de Classic"] = {
382994,
},
["Prospección de Classic"] = {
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
["Cronobucle"] = {
383005,
},
["Kill Credit: Infirmary Firmed [DNT]"] = {
383006,
},
["Órbita elemental"] = {
383010,
},
["Núcleo de creación"] = {
383012,
},
["Purificación de veneno"] = {
383014,
383015,
403922,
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
["Caída en el tiempo"] = {
383022,
},
["Spin! [DNT]"] = {
383023,
},
["time trouble [DNT]"] = {
383024,
},
["Almeja espinosa blandas"] = {
383026,
},
["Warning: Sendrax Despawned [DNT]"] = {
383028,
},
["Ping: Enter Camp [DNT]"] = {
383029,
},
["Abandon Quest [DNT]"] = {
383030,
429497,
450010,
459172,
1219221,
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
["Sobre de mejora de la Luna Negra"] = {
383058,
},
["Prepara un tesoro de manjares dracónicos en crecimiento"] = {
383063,
},
["Agenda de construcción: Tesoro de manjares dracónicos en crecimiento"] = {
383064,
},
["Durmiendo con Patito"] = {
383065,
},
["Aura: Jeb's Climbing Gear [DNT]"] = {
383066,
},
["Pariente embravecido"] = {
383067,
},
["Solidaridad fraternal"] = {
383068,
},
["Impacto destrozador"] = {
383070,
383073,
},
["Play RTC: Alexstrasza Meet [DNT]"] = {
383074,
},
["Otorgar facultades de la fila"] = {
383077,
},
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["Olla de cocina Maruuk"] = {
383081,
},
["Entrenamiento de bárbaro"] = {
383082,
},
["Quebrantar prisión"] = {
383083,
},
["Oleada de agua"] = {
383084,
},
["[DND] Quest Complete"] = {
383085,
},
["Cebo de polilla marina con alerón"] = {
383090,
383093,
},
["[DND] Summon Mover"] = {
383091,
},
["Resguardos Arcanos"] = {
383092,
},
["Cebo de dorado islaaleta"] = {
383094,
383095,
},
["Golpe fangoso"] = {
383097,
},
["JR del mundo completado"] = {
383099,
393794,
394086,
394089,
},
["[DNT] Decay Beam"] = {
383100,
387882,
1315973,
1315999,
},
["Alga marina estranguladora"] = {
383102,
383105,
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
["Ritual succionador"] = {
383113,
},
["Ataques de conmoción"] = {
383115,
383116,
383124,
},
["[DNT] Honorary Dryad"] = {
383131,
},
["Velocidad de vuelo"] = {
383137,
383437,
383438,
397214,
421983,
1264115,
},
["Destruir objeto"] = {
383138,
},
["Channel: Hold Molten Ore in Tongs [DNT]"] = {
383142,
},
["Maldición de debilitación"] = {
383143,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Tesoro de manjares dracónicos completado"] = {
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
["Prisión de telaraña"] = {
383158,
383752,
},
["Tsunami aplastante"] = {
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
["Amplificador Arcano azur"] = {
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
["Cavar hasta la libertad"] = {
383183,
},
["Conversation Aura: Centaur with Dog [DNT]"] = {
383184,
},
["Iluminación mística"] = {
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
["Exageradamente alimentado"] = {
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
["Justicia presta"] = {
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
},
["Cuchillada fundida"] = {
383237,
},
["See Time Capsule [DNT]"] = {
383244,
},
["Canalizar energía temporal"] = {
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
["Cruzado presto"] = {
383259,
},
["[DNT] Summon Bronze Crystal Chunks - 2c"] = {
383260,
},
["Hoja de la condenación"] = {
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
["Bote colmillarr"] = {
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
["A lomos del dragón"] = {
383284,
},
["Natosangre"] = {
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
["Golpes segadores"] = {
383293,
},
["Invocar trineo, restablecer"] = {
383294,
},
["Pensamiento crítico"] = {
383297,
389306,
392776,
},
["Marca de magma"] = {
383298,
383301,
421597,
421606,
421608,
},
["Estela de rafting"] = {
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
["Alijo de obsidiana"] = {
383309,
},
["[DNT] Kid Ride Sled (with you)"] = {
383318,
},
["Jinete de dragones hidalgo"] = {
383319,
},
["Invocar niño"] = {
383320,
},
["[DND] Summon Visual"] = {
383321,
},
["Caja de la colección de la Luna Negra: Inferno"] = {
383325,
},
["Jinete de dragones temerario"] = {
383326,
},
["Portabarajas de escamas de ascuas"] = {
383333,
},
["Gracia interior"] = {
383334,
383335,
},
["Portabarajas escamazur"] = {
383336,
},
["Portabarajas de escamas azabache"] = {
383337,
},
["Valor en la victoria"] = {
383338,
},
["Portabarajas de escamas ancianas"] = {
383339,
},
["Hoja sagrada"] = {
383342,
},
["Jinete de dragones bravucón"] = {
383348,
},
["Dragon Riding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
383349,
},
["Energía incansable"] = {
383352,
},
["[DNT] Kill Credit - Wounded Soldier Healed"] = {
383355,
},
["[DNT] Giant Despawn"] = {
383357,
},
["Cargas de surcacielos"] = {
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
["Anular eyectar"] = {
383368,
},
["¡Lanzar bola de nieve!"] = {
383369,
},
["Controles del girocóptero"] = {
383371,
386969,
},
["Time Portal [DNT]"] = {
383373,
383393,
383400,
383413,
},
["Estofado qalashi"] = {
383374,
383376,
383403,
},
["Copia malvada"] = {
383377,
383398,
383408,
383589,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["Orillas del Despertar"] = {
383382,
455269,
},
["Oleada putrefacta"] = {
383385,
383387,
383390,
383392,
383399,
},
["Tierras Azures"] = {
383386,
455268,
},
["Siente el calor"] = {
383391,
383395,
},
["Explosión de Naturaleza"] = {
383397,
383401,
},
["[DNT] Centaur Hyped"] = {
383402,
},
["Celebration [DNT]"] = {
383411,
469971,
},
["Encogedor de Bogthwottle"] = {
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
["Dentellada mágica"] = {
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
["Girar las tornas"] = {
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
["Furia vigorizadora"] = {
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
["Trufa salvaje"] = {
383480,
383487,
392749,
},
["Triturar el mal"] = {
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
["Mal triturado"] = {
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
["Lote de cartas: Islas Dragón"] = {
383512,
},
["[DNT] Time Pull Complete - West"] = {
383514,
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
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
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
385581,
385582,
385583,
396142,
396143,
396144,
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
["Antler Strike Tree (DNT)"] = {
383537,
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
["Dracthyr Wings Close R ONLY [DNT]"] = {
383553,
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
["Dracthyr Wings Close L ONLY [DNT]"] = {
383559,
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
["Aluvión enloquecido"] = {
383605,
},
["Invocar rinoceronte blindado mayor esquivo"] = {
383607,
},
["[DNT]Titan Ward Orb Reactivation Impact"] = {
383609,
},
["ARRANCAR ESPINAZO"] = {
383611,
383612,
},
["Invocar oso zarpaescarcha esquivo"] = {
383615,
},
["Invocar astudraco mayor esquivo"] = {
383617,
},
["[DNT] Override Security"] = {
383619,
},
["Invocar colmillorroca mayor esquivo"] = {
383620,
},
["Invocar lagarto de tormenta esquivo"] = {
383621,
},
["Invocar salamantra primordial esquiva"] = {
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
["Invocar astudraco esquivo"] = {
383626,
},
["Invocar nutrión esquivo"] = {
383627,
},
["Invocar observador pétreo esquivo"] = {
383628,
},
["Invocar dominante esquivo"] = {
383629,
},
["Invocar espinacristal esquivo"] = {
383630,
},
["Invocar zancacuerno esquivo"] = {
383631,
},
["Invocar ohuna esquivo"] = {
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
["Invocar bocadragón esquivo"] = {
383639,
},
["Invocar graznaterror ígneo esquivo"] = {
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
["Invocar protodragón primordial esquivo"] = {
383647,
},
["Refinar serevita de calidad |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383649,
},
["Ejército fundido"] = {
383651,
383656,
385831,
},
["Llamas templadas"] = {
383659,
},
["Misiles Arcanos mejorados"] = {
383661,
},
["¡Juego completado!"] = {
383662,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting"] = {
383664,
},
["Erupciones incendiarias"] = {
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
["Ímpetu"] = {
383676,
383677,
393939,
1306861,
},
["Cosmetic - Cancel -  Reading Book, Dragon Tome, No frills, Sitting"] = {
383678,
},
["Aliento de granito"] = {
383683,
383688,
383689,
},
["Invocar a Ohuna de guerra"] = {
383690,
},
["Patada oscura mejorada"] = {
383695,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting, 20 seconds [DNT]"] = {
383699,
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
["En el corral"] = {
383717,
403256,
},
["[DNT] Kill Credit - Night Elf Healed"] = {
383723,
},
["[DNT] Temporal Deceleration - NPC - 1"] = {
383727,
},
["[DNT] Archmage Cleary Area Trigger"] = {
383732,
},
["Quédate un rato"] = {
383734,
383737,
383740,
384091,
400902,
400903,
404337,
404338,
410989,
416217,
417802,
436178,
441114,
449068,
453613,
1258030,
1258037,
1258063,
1277479,
1277521,
1287332,
1287334,
1287635,
1323978,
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
["Invocar mensajero del Consorcio de Artesanía"] = {
383747,
},
["Botella de vientos en espiral"] = {
383751,
},
["[DNT]Investigate Wards Kill Credit"] = {
383755,
},
["Vientos en espiral"] = {
383756,
},
["Disminución de acumulación de Vientos en espiral"] = {
383758,
},
["Tratado dracónico de inscripción"] = {
383759,
},
["Llama de vida desatada"] = {
383761,
},
["Inmunidad amarga"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Caja de la colección de la Luna Negra: Helada blanca"] = {
383767,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["Caja de la colección de la Luna Negra: Danza"] = {
383770,
},
["SELFI"] = {
383771,
},
["Caja de la colección de la Luna Negra: Vigía"] = {
383772,
},
["Algeth'ar Puzzle Box Trigger"] = {
383777,
},
["[DNT] Dispel Rowdy in small radius"] = {
383778,
},
["Cachorro astudraco mascota"] = {
383779,
},
["Puzle de Algeth'ar"] = {
383781,
},
["[DNT] Focusing"] = {
383784,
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
["Ráfaga de precisión"] = {
384114,
},
["Refinar serevita de calidad |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383792,
},
["Refinar draconio |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383793,
},
["Ordenar a Taivan"] = {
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
["¡Es la hora de lucirse!"] = {
383799,
},
["¡Entrenador estrella!"] = {
383803,
},
["Barrera vinculada a las llamas"] = {
383804,
1308636,
},
["Vinculada a las llamas"] = {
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
["Caparazón de vástago rubí"] = {
383812,
389843,
},
["Calidez rubí adormilada"] = {
383813,
},
["Nova de Fuego arqueada"] = {
383814,
390234,
},
["Prisma de paisaje onírico"] = {
383815,
},
["Camino en sueños"] = {
383816,
414271,
},
["Brújula de Matagolpe"] = {
383817,
},
["¿El camino a la supervivencia?"] = {
383818,
},
["[DNT] Sentry Visuals"] = {
383822,
},
["Reunir al clan"] = {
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
["Tratado dracónico de ingeniería"] = {
383844,
},
["Tiempo de reutilización de Taivan"] = {
383847,
},
["Furia frenética"] = {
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
["Sentencia sin límites"] = {
383876,
383970,
403064,
405278,
},
["Invocación con vómito"] = {
383878,
},
["Ordenar a Taivan que guíe"] = {
383879,
},
["Ordenar a Taivan que haga frente"] = {
383881,
386972,
},
["Furia del Rey del Sol"] = {
383883,
},
["Armamentos enfurecidos"] = {
383889,
388049,
},
["Test [DNT]"] = {
383890,
401185,
407126,
434971,
452083,
1233427,
1279440,
1279578,
},
["[DNT] Dragonspawn Holding Paper"] = {
383914,
},
["Aniquilador"] = {
383915,
383916,
},
["Plumira furioso"] = {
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
["Vinculado al fuego y la llama"] = {
383926,
},
["Antorcha de hierro de caminante"] = {
383929,
},
["Taxi hacia abajo desde la Vigilia de Merithra hasta el Santuario Sombreado"] = {
383930,
},
["Globo de hielo dentado"] = {
383931,
388931,
433824,
},
["Forja del Guardián de la Tierra"] = {
383932,
},
["Corazón palpitante del agua"] = {
383934,
432692,
},
["Del Santuario Sombreado a la Vigilia de Merithra hacia arriba"] = {
383937,
},
["Luz de antorcha sanadora"] = {
383939,
},
["Poder desmoronado"] = {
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
["Taxi hacia arriba desde Lunedania hasta el Santuario Sombreado"] = {
383948,
},
["Taxi hacia abajo desde el Santuario Sombreado hasta Lunedania"] = {
383949,
},
["Equipamiento de los juegos dracónicos"] = {
383950,
},
["Chispa reactiva"] = {
383952,
383955,
},
["Aullido angustioso"] = {
383953,
385479,
385636,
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
["Trampa apresadora"] = {
383974,
383979,
383986,
384148,
385356,
385359,
391226,
396124,
},
["Invocar tempestad creciente"] = {
383975,
1264338,
},
["Coz aplastante"] = {
383976,
},
["Tempo Arcano"] = {
383980,
383997,
},
["Relámpago calamitoso"] = {
383981,
},
["Invocar draco anciano esquivo"] = {
383987,
},
["Invocar gelipiel anciano esquivo"] = {
383988,
},
["Aura de restricción de inicio de misión"] = {
383990,
},
["Invocar proyección de Tyr"] = {
383998,
},
["[DNT] Sandy Death"] = {
383999,
384000,
},
["Tromba enana"] = {
384003,
384004,
},
["Summon Peppers [DNT]"] = {
384008,
},
["Chiles zandali crudos"] = {
384009,
390482,
},
["Dracthyr Wings Close R ONLY Seated [DNT]"] = {
384010,
},
["Create Charred Peppers [DNT]"] = {
384011,
},
["Reabastecer pescado"] = {
384012,
386887,
},
["Escena de oponente de carrera"] = {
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
["Salpicadura de agua de Plumasilvestre"] = {
384025,
},
["Expulsar fragmentos"] = {
384026,
384031,
384032,
},
["Cascada de fuego"] = {
384033,
384035,
384038,
406689,
1312068,
1312072,
1312073,
1312075,
1312076,
1312077,
},
["Misil de pescado"] = {
384034,
1266678,
},
["Forzar lanzamiento de Misil de pescado"] = {
384040,
},
["Estratega"] = {
384041,
},
["Supercolisionatrón"] = {
384044,
384061,
384735,
385021,
454749,
},
["Fragmentación del núcleo"] = {
384048,
384054,
384096,
384251,
},
["El precio del poder"] = {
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
["Rapidez de raptor"] = {
384062,
384084,
385469,
},
["Prontitud duradera"] = {
384063,
},
["Cuarzo aplastante"] = {
384065,
},
["Vigor enfocado"] = {
384067,
},
["Muro impenetrable"] = {
384072,
},
["Invocar mascota de águila de viento - Maestro de establos"] = {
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
["Desplazador interplanar"] = {
384081,
454748,
},
["Lanzamiento titánico"] = {
384090,
},
["Cargar hacia criatura objetivo"] = {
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
["Grito rabioso"] = {
384100,
384102,
1219209,
1227751,
},
["Barrera Arcana desestabilizada"] = {
384101,
},
["[DNT] Reset Counter"] = {
384103,
},
["[DNT] Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
384105,
},
["Energía de escudo"] = {
384108,
},
["Lanzamiento demoledor"] = {
384110,
394354,
},
["Calibradores del cartógrafo"] = {
384112,
},
["Tajatormentas"] = {
384113,
384117,
},
["Murmullo vestigial"] = {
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
["Blindado hasta los dientes"] = {
384124,
},
["Restauración de precisión"] = {
384126,
},
["[DNT] Detect Scorchling"] = {
384127,
},
["Ráfaga sobrenatural"] = {
384128,
},
["Velocidad de ave"] = {
384130,
},
["Energía abrumadora"] = {
384132,
384625,
},
["[DNT] Timeline: Primalist RP"] = {
384133,
},
["Interactuar (invocar magmamut adiestrado)"] = {
384137,
},
["[DNT] Despawn Clones - 1"] = {
384142,
},
["Vorágine implacable"] = {
384143,
410681,
1282364,
1282365,
1282368,
},
["Vorágine enfocada"] = {
384146,
},
["Phase Blocker For Walk Back to Original Position [DNT]"] = {
384147,
},
["Vorágine furibunda"] = {
384149,
},
["Ride Unamed Wat - Generic"] = {
384151,
},
["Tutelaje Shikaar: celeridad"] = {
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
["Tutelaje Shikaar: golpe crítico"] = {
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
["Tutelaje Shikaar: versatilidad"] = {
384168,
},
["Tutelaje Shikaar: maestría"] = {
384169,
},
["[DNT]Refti Run Away"] = {
384170,
},
["Crear objeto: vapores"] = {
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
["Vientos de resguardo"] = {
384183,
387081,
},
["Vendaval de aceleración"] = {
384184,
387080,
},
["[DNT] Channel Staff"] = {
384190,
},
["Punta de flecha de cazadora Shikaar"] = {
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
["Habilidad de cazadora Shikaar"] = {
384193,
},
["Descarga de ceniza"] = {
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
["Runa vantus: El Consejo Primigenio"] = {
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
["Runa vantus: Sennarth, El Frío Aliento"] = {
384217,
384218,
384219,
384220,
384221,
384222,
},
["Runa vantus: Dathea, ascendida"] = {
384224,
384225,
384226,
384227,
384228,
384229,
},
["Runa vantus: Vigilante de linaje Dyurna"] = {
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
["Lanzamiento de lava"] = {
384250,
384253,
},
["10.0 Sound Effect Aura 1 - Strangle - Vehicle Test"] = {
384254,
},
["Cambio de talentos"] = {
384255,
},
["Olla de magma"] = {
384256,
},
["Recoger trozo del núcleo"] = {
384259,
},
["Aplicar botón potenciador"] = {
384263,
},
["Circuitería conectada a tierra"] = {
384266,
395598,
395599,
395600,
},
["Pesar esmeralda"] = {
384270,
},
["Teletransportar de vuelta a la estatua"] = {
384274,
400326,
},
["[DNT] Cancel Emerald Grief"] = {
384275,
},
["Poder torrencial"] = {
384276,
},
["Trozo del núcleo"] = {
384278,
},
["Lanzar trozo"] = {
384279,
},
["Polvo vigorizador"] = {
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
["Carga zen"] = {
384299,
384301,
384387,
384429,
384504,
384570,
},
["Emboscada de Barf"] = {
384302,
384325,
386168,
},
["Mini Pet Heart [DNT]"] = {
384303,
},
["Petardo del Vuelo Negro"] = {
384310,
384313,
},
["Petardo del Vuelo Bronce"] = {
384311,
384314,
},
["Rugido de trueno"] = {
384318,
397364,
},
["[DNT] Rejuvenation"] = {
384322,
},
["Giro de caracol"] = {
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
["Muerte instantánea como pez fuera del agua"] = {
384330,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["No NPC Damage Below Override Points% - Test (ERR)"] = {
384335,
},
["Fusibles de seguridad de modificación"] = {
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
["Remolino de vorágine"] = {
384359,
},
["Chorro de sangre"] = {
384361,
384362,
1254826,
},
["[DNT] Time-Crazed"] = {
384381,
},
["¡Ay, ratas!"] = {
384383,
},
["Error en miniatura"] = {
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
["Presenciar a Rellen"] = {
384389,
384564,
384588,
},
["Oleada de energía arcoluz"] = {
384393,
},
["Retirar batería"] = {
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
["Aura de entrenamiento: Atacar a 2M/1M/Herir/Esquivar"] = {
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
391612,
1308442,
1308447,
1308486,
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
["Crear objeto: botella energizada"] = {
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
["Estar de pie + pesca"] = {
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
["Cerdas de magma"] = {
384471,
392218,
},
["Burbuja potenciadora"] = {
384475,
},
["Refuerzo de barrera"] = {
384478,
},
["Reviviendo la historia de Tapionnuq"] = {
384480,
},
["[DNT] Periodic WS Check"] = {
384482,
386917,
388030,
},
["Mayordoma Selistra"] = {
384483,
},
["Cosmetic Spear Stack"] = {
384484,
384488,
},
["Zapatos pegajosos"] = {
384485,
},
["Casquillo de condensador con resorte"] = {
384489,
384491,
},
["Choque de khanes"] = {
384497,
},
["Giro de martillo"] = {
384499,
384507,
},
["Just JumpCharged"] = {
384500,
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
["Explícate"] = {
384525,
384526,
384527,
},
["Bendición del vigía"] = {
384532,
384560,
},
["Alimentar a Kilpi"] = {
384538,
},
["Trompeta de Taivan"] = {
384539,
},
["Llevar poni flotador"] = {
384540,
},
["Invocar a Kilpi"] = {
384541,
},
["[DNT] Become Teera"] = {
384542,
},
["Pelaje calentito"] = {
384543,
},
["Repulsión por cabezazo de cabra"] = {
384545,
},
["Forzar lanzamiento de Cabezazo de cabra"] = {
384546,
},
["Conseguir marisco para Kilpi"] = {
384549,
},
["[DNT] Maintain Summon Teera Vehicle"] = {
384551,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["Crear conjunto de rasgos de jinete de dragones"] = {
384557,
},
["[DND] Banner Planted Credit"] = {
384559,
},
["[DNT] Forge Inspection"] = {
384562,
},
["Versatilidad de rompedracos"] = {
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
["Ráfagas mortíferas"] = {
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
["Resolución inquebrantable"] = {
384583,
384986,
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
["Sangre de la guardia del khan"] = {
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
["Llevando caracol"] = {
384606,
},
["Tier 1 Rank Testing (DNT)"] = {
384609,
},
["Conversation: Wrathion Getting Ready [DNT]"] = {
384610,
},
["Erudición prodigiosa"] = {
384612,
},
["Estatua de dragón ornamentada"] = {
384614,
384618,
},
["Fallo temporal"] = {
384617,
},
["Channel: Water Spout and Earth Spikes [DNT]"] = {
384619,
},
["Cuacataque"] = {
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
["Orden de alfa"] = {
384629,
},
["Consumir vainas"] = {
384636,
},
["Zona de velocidad de Pezuñas arrolladoras"] = {
384639,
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
["Escama duradera de Granyth"] = {
384661,
433000,
434064,
434270,
},
["Rabia: Frenesí"] = {
384668,
},
["Vorágine desbordante"] = {
384669,
},
["[DNT] Cosmetic - Sleep Zzz"] = {
384670,
1236801,
1236823,
},
["Rabia: Acechador de la selva"] = {
384671,
},
["Putrefacción en expansión"] = {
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
["Depósito rico en draconio"] = {
384693,
},
["Especialización de herrería aprendida"] = {
384695,
},
["Rugido cristalino"] = {
384696,
384697,
384699,
},
["Especialización de alquimia aprendida"] = {
384700,
},
["Especialización de encantamiento aprendida"] = {
384701,
},
["Especialización de ingeniería aprendida"] = {
384702,
},
["Especialización de herboristería aprendida"] = {
384703,
},
["Especialización de joyería aprendida"] = {
384705,
},
["Especialización de desuello aprendida"] = {
384708,
},
["Especialización de sastrería aprendida"] = {
384709,
},
["Escudo contra hechizos ilusorios"] = {
384710,
},
["Pergamino de hechizo ilusorio: Misil de magma"] = {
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
["Invocar esbirro de tormenta"] = {
384727,
384729,
},
["Inusual, ponme otro nombre"] = {
384731,
},
["Común, ponme otro nombre"] = {
384732,
},
["Épico, ponme otro nombre"] = {
384733,
},
["Smoky poof - Self [DNT]"] = {
384734,
},
["[DNT] Ping Boss"] = {
384737,
412759,
},
["Vientos enérgicos"] = {
384744,
},
["Propulsores delanteros"] = {
384745,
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
["Invocar clamador tormentoso"] = {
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
["Llevar juguete desechado"] = {
384769,
},
["Soltar juguete desechado"] = {
384770,
},
["Wild Arcana Summon (DNT)"] = {
384771,
384772,
},
["Al morir - Activación de Magia salvaje"] = {
384774,
},
["Investigador de calderas"] = {
384785,
384786,
384788,
},
["Reuniendo naipes de la Luna Negra"] = {
384787,
},
["Fragmentos cortantes"] = {
384790,
385638,
388998,
},
["Gran salva"] = {
384791,
388909,
400456,
},
["Death - instant - self [DNT]"] = {
384793,
},
["Gusano de seda sorpresa"] = {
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
["Te la juegan con"] = {
384817,
},
["Establecer conexiones"] = {
384818,
},
["Slime Chest [DNT]"] = {
384819,
},
["Darkmoon Card Credit"] = {
384822,
},
["Compasión de surcacielos"] = {
384824,
388376,
},
["Lanzar hierba gatera"] = {
384825,
},
["[DND] Summon Faintly Enchanted Remains"] = {
384826,
},
["Llamar hienas"] = {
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
["Invocar cachorro aumentado"] = {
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
["Bolsa del Relicario sin fondo"] = {
384849,
},
["¡Bofetada con pez!"] = {
384853,
384854,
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
["Tótem de oleada tormentosa"] = {
384881,
384888,
386427,
},
["Relámpago de oleada tormentosa"] = {
384882,
384883,
},
["Overcharged Tesla Coil Active [DND]"] = {
384884,
},
["Cortando el cable eléctrico"] = {
384885,
384886,
384887,
},
["Pagaré"] = {
384890,
},
["Desfibriladores convincentemente realistas"] = {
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
["Salva de descarga de hueso"] = {
384899,
},
["Create Book [DNT]"] = {
384912,
404486,
},
["Nesingwary Conversation Trigger [DNT]"] = {
384915,
},
["Asfixiándose I"] = {
384923,
},
["Asfixiándose II"] = {
384925,
},
["Fyrakk encarcelado"] = {
384928,
},
["[DND] Banner Target"] = {
384932,
},
["Cancelar Asfixiándose I"] = {
384934,
},
["Invocar Zancalejana, autorestablecer"] = {
384937,
},
["Contrarrestado"] = {
384938,
391956,
},
["Cancelar Asfixiándose II"] = {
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
["Traslado en dragón al trono"] = {
384954,
392402,
},
["[DNT] Crates Visual"] = {
384956,
},
["Semilla de miasma"] = {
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
["Erizar plumas"] = {
384967,
},
["Repulsión de Erizar plumas"] = {
384968,
},
["Palabras atronadoras"] = {
384969,
},
["Carne aromatizada"] = {
384970,
},
["[DNT] Trigger Ruriq to Despawn"] = {
384983,
},
["Conversation Cleanup [DNT]"] = {
384985,
},
["Portando un estandarte"] = {
384988,
388150,
388179,
388191,
},
["Invocar dragón de bronce"] = {
384990,
},
["Buena sopa"] = {
384998,
},
["Imbuido de Escarcha"] = {
385001,
409196,
409198,
410674,
},
["Resolución probada"] = {
385002,
},
["Imbuido de Tierra"] = {
385004,
},
["Llenando el vial"] = {
385010,
},
["Sanación acelerada"] = {
385015,
},
["Near Garden Water [DNT]"] = {
385018,
},
["Mordedura nauseabunda"] = {
385023,
385024,
},
["Velocidad mecánica"] = {
385030,
},
["Disparo de viento"] = {
385031,
},
["Restablecer tiempos de reutilización"] = {
385034,
},
["Potenciación azur"] = {
385035,
},
["Aura Barrier (DNT)"] = {
385040,
},
["Imbuido de Descomposición"] = {
385048,
},
["Imbuido de energías de los titanes"] = {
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
["Mano izquierda de Furia de Odyn"] = {
385061,
},
["Ambición ardiente"] = {
385063,
},
["Devastación de relámpagos"] = {
385064,
385065,
387623,
388115,
391940,
},
["Carga de salto de escarcha en tierra"] = {
385066,
},
["Carga de salto de tierra en escarcha"] = {
385067,
},
["Cuidando del vástago"] = {
385070,
},
["Formación en campamento"] = {
385071,
},
["Invocar emulador ambiental"] = {
385085,
},
["Mantener Día tranquilo"] = {
385087,
},
["Forjado en la batalla"] = {
385088,
},
["Modo de foto Arcana"] = {
385089,
},
["Día tranquilo"] = {
385091,
452656,
},
["Invocar tótem colmillarr - Solo sonido"] = {
385094,
397396,
},
["SELFI Arcana"] = {
385095,
},
["Orbe de ráfaga de viento"] = {
385096,
},
["Réplicas atronadoras"] = {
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
["Aguja estremecedora"] = {
385109,
385124,
385158,
395242,
},
["Eagle Carrying Duckling [DNT]"] = {
385110,
},
["Mantener Tormenta vil"] = {
385112,
},
["Invocar a Toluiqi"] = {
385113,
385114,
},
["Vorquin majestuoso acorazado"] = {
385115,
},
["Sorpresa sedosa"] = {
385116,
},
["[DNT] Ping Image"] = {
385117,
},
["[DNT] Proc Combat Ping Image"] = {
385118,
},
["Con reflejo exacto"] = {
385119,
},
["Aire Arcano"] = {
385121,
},
["Ciclón sosegado"] = {
385123,
},
["Mantener Ciclón sosegado"] = {
385128,
},
["Sello de orden"] = {
385129,
},
["Vorquin zancador Ley acorazado"] = {
385131,
},
["Arcane Air Area Trigger (DNT)"] = {
385132,
},
["Vorquin presto acorazado"] = {
385134,
},
["Mantener Corona de Hielo"] = {
385136,
},
["Aliento de esquisto"] = {
385137,
},
["Telar de tejido de dragón ancestral"] = {
385139,
385150,
},
["Agujas sísmicas"] = {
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
["Vórtice crepitante"] = {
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
["Escarcha imperecedera"] = {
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
["La Cámara de las Encarnaciones"] = {
385182,
},
["Sujetando el juego de té"] = {
385184,
1232522,
},
["Aliento apestoso"] = {
385186,
388060,
},
["Llamar al fuego"] = {
385191,
},
["Escamapiedras"] = {
385192,
},
["Nova de putrefacción marchitadora"] = {
385194,
},
["Repulsión de bola de nieve"] = {
385195,
},
["Sin implementar"] = {
385196,
},
["Lista de materiales para el cohete bumthyr"] = {
385201,
},
["Susurro de las profundidades"] = {
385210,
385220,
385221,
385301,
385673,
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
["Sujetando el libro"] = {
385229,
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
["Empujón inicial de Vientos impetuosos"] = {
385237,
},
["Nodo de taxi: Ciudadela Obsidiana"] = {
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
["Sujetando la tablilla"] = {
385244,
406947,
},
["Fijación de Vórtice crepitante"] = {
385245,
},
["[DNT] Despawn Geode"] = {
385259,
},
["Avistador ohuna legado"] = {
385260,
},
["Ohuna Alaocaso"] = {
385262,
},
["Asalto cargado"] = {
385263,
385264,
},
["Prole de Zenet"] = {
385266,
},
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["Aturdimiento de Crescendo aéreo"] = {
385269,
},
["Temblor fisurador"] = {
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
["Clave de rostrum"] = {
385274,
},
["Sujetando la pelota"] = {
385275,
},
["Llevando un barril explosivo"] = {
385289,
},
["Ráfaga inestable"] = {
385290,
385291,
385294,
458040,
},
["Trineo mágico"] = {
385297,
385298,
},
["Item Purchase Credit [DNT]"] = {
385299,
},
["Trampa de dientes"] = {
385302,
385303,
},
["Refabricar equipo"] = {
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
["Oleada violenta"] = {
385329,
},
["Detonating Crystal Near Death Cosmetic"] = {
385332,
},
["Montar tienda de expedición de la Expedición Dragontina"] = {
385333,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["Sigilo Arcano"] = {
385335,
},
["Sitio para el postre"] = {
385336,
},
["Conjurar postre"] = {
385337,
},
["Miedo Arcano"] = {
385341,
},
["Pisotón Arcano"] = {
385344,
},
["[DNT] Hearthstone Bind Reporting"] = {
385345,
},
["Dardo sanador"] = {
385350,
385375,
},
["Marca de titán de cristal"] = {
385357,
},
["Náusea putrefacta"] = {
385361,
},
["Descender al origen"] = {
385362,
},
["Make Gem [DNT]"] = {
385364,
385381,
},
["Portal de taumaturgo de distorsión"] = {
385365,
385366,
385367,
},
["Apresurado"] = {
385368,
},
["Anular bendición"] = {
385369,
},
["Apariencia Arcana"] = {
385371,
385372,
405367,
405368,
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
["Estasis Arcana"] = {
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
["Porrazo de cola"] = {
385386,
385905,
},
["Invocar a la exploradora Tomul"] = {
385388,
},
["Golpe a las piernas"] = {
385390,
},
["Hipo temporal"] = {
385397,
},
["[DNT] Chance to Hiccup"] = {
385398,
},
["Destrucción desatada"] = {
385399,
388804,
},
["Invocar guardián del khan 1"] = {
385400,
},
["Correctores vitales arcoluz"] = {
385403,
385404,
393795,
},
["Inercia terránea"] = {
385407,
},
["¡Ay, ay, ay!"] = {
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
["Frenesí del aniquilador"] = {
385420,
385699,
},
["Sello de prontitud"] = {
385425,
},
["Obstinación"] = {
385427,
},
["[DNT] Defense Orb Creation"] = {
385428,
},
["Salud Arcana"] = {
385429,
},
["Ataque de gólem Arcano"] = {
385431,
},
["Efluvios tóxicos"] = {
385442,
385451,
},
["Suerte Arcana"] = {
385444,
},
["¡Lo tuyo es la herrería!"] = {
385448,
385454,
},
["Sello de poderío"] = {
385450,
},
["¡Lo tuyo es la alquimia!"] = {
385452,
385453,
},
["¡Lo tuyo son los encantamientos!"] = {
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
["¡Lo tuyo es la ingeniería!"] = {
385459,
385592,
},
["¡Lo tuyo es la herboristería!"] = {
385460,
385599,
},
["Storm Punch [DNT]"] = {
385461,
},
["¡Lo tuyo es ser escriba!"] = {
385465,
385596,
},
["Ping Warpcaster Delandra"] = {
385466,
},
["Invocar vermis de maná"] = {
385467,
},
["Subiéndote al saltarín"] = {
385468,
},
["[DNT] Maintain Summons - Murloc Hopper"] = {
385470,
},
["Invocar a la taumaturga de distorsión Delandra"] = {
385471,
},
["Disfrutar de la locura"] = {
385473,
},
["Limpieza de misiones"] = {
385474,
386068,
431759,
},
["Entrando en razón..."] = {
385477,
},
["Taxi hacia abajo desde el Santuario Sombreado hasta Lunedania [PERSONAL]"] = {
385480,
},
["Descanso en arma"] = {
385485,
},
["[DNT] Summon - Murloc Hopper"] = {
385487,
},
["[DNT] Quest Complete: Send Event"] = {
385488,
},
["La Tempestad Enfurecida"] = {
385490,
386916,
},
["Lanzar pastel de cría de dragón conjurado"] = {
385491,
},
["Actualización de cobalto"] = {
385494,
},
["Invocar bombardeador de tormenta"] = {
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
["Risco despierto"] = {
385506,
385516,
386059,
386794,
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
["Tromba llameante"] = {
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
["Tapionnuq Cuddles Kilpi [DND]"] = {
385550,
},
["Channel: Lava Ball (With Pool) (VISUAL HIGHER UP) [DNT]"] = {
385552,
},
["[DNT] Centaur Spirits Ultimate AI Aura"] = {
385554,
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
["Golpe mortal mejorado"] = {
385573,
},
["Ala de tempestad"] = {
385574,
388659,
388665,
388876,
471564,
471565,
},
["Orbe antiguo"] = {
385578,
385579,
385781,
},
["Pergamino de hechizo ilusorio: Viento escalofriante"] = {
385584,
},
["Pergamino de hechizo ilusorio: Ráfaga Arcana"] = {
385585,
},
["¡Lo tuyo es la joyería!"] = {
385586,
385593,
},
["¡Lo tuyo es la peletería!"] = {
385587,
385594,
},
["¡Lo tuyo es la minería!"] = {
385588,
385595,
},
["¡Lo tuyo es el desuello!"] = {
385589,
385597,
},
["¡Lo tuyo es la sastrería!"] = {
385590,
385598,
},
["Disparar bengala de señalización"] = {
385602,
},
["Aprendiz profesional"] = {
385614,
},
["Pergamino de hechizo ilusorio: Brisa giratoria"] = {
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
["Invocar primalista luchador"] = {
385619,
},
["Invocar primalista taumaturgo"] = {
385620,
},
["[DNT] A Gift for Miguel - Clean Up"] = {
385622,
385623,
},
["Eat a Marmoset [DNT]"] = {
385624,
},
["Auras de resolución"] = {
385633,
},
["PvP Flare Gun (DNT)"] = {
385637,
385642,
385647,
385653,
},
["Auras de venganza presta"] = {
385639,
},
["Enemy Projection Visual (Cosmetic)"] = {
385640,
},
["[DNT/Unused] Present Jar"] = {
385654,
},
["Dragón dormido"] = {
385656,
},
["Quest"] = {
385659,
385660,
385662,
385666,
385667,
385668,
385669,
385670,
385671,
385672,
385674,
385675,
385676,
385677,
385678,
385679,
385680,
385682,
385683,
385684,
385685,
385686,
385687,
385688,
385689,
385690,
426020,
426021,
426022,
426023,
426024,
426025,
444381,
444382,
444383,
444385,
444386,
444387,
444388,
444389,
444390,
444391,
444392,
444393,
444394,
444395,
444396,
444397,
444398,
444399,
444400,
444402,
444403,
444404,
444405,
444406,
466688,
466689,
466690,
466691,
471806,
471807,
471808,
471809,
},
["Threat Ping"] = {
385661,
},
["Vendaval de Ohn'ahra"] = {
385665,
},
["Brebaje rejuvenecedor"] = {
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
1246922,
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
["Enfoque intenso"] = {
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
["Maleante implacable"] = {
385718,
470068,
470070,
},
["Bolsillos rebosantes"] = {
385720,
},
["Conjurar aperitivo"] = {
385721,
},
["Tormenta silenciosa"] = {
385722,
385727,
},
["Baluarte de fe"] = {
385724,
385726,
},
["Forzar lanzamiento de asesinato de jefe elemental"] = {
385729,
},
["Invocar aperitivo"] = {
385730,
},
["Aura de asesinato de jefe elemental"] = {
385731,
},
["¡Fium!"] = {
385732,
1257917,
},
["Kill Random Target"] = {
385733,
},
["Proyectil de vapor"] = {
385734,
391948,
},
["Garra del cielo temperamental"] = {
385738,
},
["Muerte coordinada"] = {
385739,
389879,
},
["Ráfaga de ovejas"] = {
385740,
},
["[DNT] Flight Over - Murloc Hopper"] = {
385741,
},
["Famélico y furioso"] = {
385743,
1253981,
},
["Cosmetic Lightning Beam"] = {
385744,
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
["Lanzar jabalí caramelizado conjurado"] = {
385760,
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
["Golosina conjurada"] = {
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
["Invocar a S.A.L.V.A.D.O.R."] = {
385809,
385968,
385969,
},
["Frenesí temible"] = {
385810,
},
["Enfermo y sufriendo"] = {
385815,
},
["Pergamino de hechizo ilusorio: Talismán de amor"] = {
385822,
},
["Pergamino de hechizo ilusorio: Orbe de las Sombras"] = {
385823,
},
["Chorro de descomposición"] = {
385828,
423687,
423692,
423694,
},
["Anular visualización de energía"] = {
385829,
},
["Send Event: Summon Mana Wyrm"] = {
385837,
},
["Captain Exposition Flavor [DNT]"] = {
385839,
},
["Valentía Arcana"] = {
385841,
},
["Ecualizador Arcano"] = {
385844,
385845,
385846,
385847,
397091,
},
["Devolver pescado"] = {
385852,
392828,
},
["Entrega aérea de peces"] = {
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
["Explosión de pez globo tóxico"] = {
385862,
},
["Tormentador alertado"] = {
385863,
385866,
385873,
},
["Pezplosión Arcana"] = {
385865,
},
["Burbuja turbia"] = {
385867,
},
["Carga de los azmúrlocs"] = {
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
["Aguja fracturada"] = {
385879,
},
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["Enseñanzas de la Cosecha Oscura"] = {
385881,
},
["Mato-rral"] = {
385882,
},
["Mantenimiento"] = {
385883,
392331,
1227334,
1227335,
},
["Garfa perforatiempo"] = {
385884,
},
["Duro como un clavo"] = {
385888,
385890,
},
["Iniciado perturbado"] = {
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
["Corazón fracturado de Umbracráneo"] = {
385902,
432699,
},
["Dolencia de cristal"] = {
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
["Mantener Tormenta"] = {
385910,
},
["Mantener Tormenta de nieve"] = {
385915,
},
["Pisotón tectónico"] = {
385916,
397219,
1228308,
},
["Yo y yo otra vez"] = {
385917,
},
["Grow and Image (DNT)"] = {
385918,
},
["Estrella del baile"] = {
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
["Mantener Tormenta de arena"] = {
385926,
},
["Mantener Caída de ceniza"] = {
385929,
},
["Ráfaga apabullante"] = {
385930,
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
["Viaje entre puertas"] = {
385938,
386435,
392960,
},
["Escoltando al pato de la suerte"] = {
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
["Mrltrgglgl Flmrgle"] = {
385947,
385950,
},
["Barrera disipadora"] = {
385955,
},
["Portal a la entrada a la Cámara Azur"] = {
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
["Infectado con energía Ley"] = {
385975,
},
["Vórtice de truenos"] = {
385978,
385980,
385986,
},
["Maldición de las edades"] = {
385979,
386078,
1290985,
},
["Infusión: tierra"] = {
385982,
},
["Infusión: descomposición"] = {
385984,
},
["Infusión: titán"] = {
385985,
},
["Efundir Arcana"] = {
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
["[DNT]Strunraan's Tempest"] = {
385991,
387742,
},
["Beneficio de velocidad de Pezuñas arrolladoras"] = {
385992,
},
["Ojo revelador"] = {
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
["Contrarrestar resonancia"] = {
386002,
},
["Defensa inexorable"] = {
386003,
433770,
},
["Invocar guardián del khan 2"] = {
386004,
},
["Invocar guardián del khan 3"] = {
386005,
},
["Trigger Self and Summons + Phase Shift"] = {
386006,
},
["Tabla de surf górloc"] = {
386010,
386048,
},
["Especialización de escudo"] = {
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
["Defensas duraderas"] = {
386027,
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
["Pescados"] = {
386043,
},
["Kill Credit: Otter [DNT]"] = {
386044,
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
["El regalo del niño"] = {
386054,
},
["[DNT] Summon Bronze Crystal Chunks - 4b"] = {
386055,
},
["S.A.V.I.O.R. Sass (DNT)"] = {
386062,
},
["[DNT] Maruuk Frightful Roar AI Aura"] = {
386064,
},
["Aura Kill [DNT]"] = {
386065,
},
["Marcar invocaciones a Desaparición"] = {
386069,
},
["Conjurar comida de dragón"] = {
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
["Mover a Ignogalletita"] = {
386094,
},
["Invocar colmillotitán feroz esquivo"] = {
386098,
},
["Invocar tempesgarto esquivo"] = {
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
["Relámpago periódico aleatorio (20 m, 1 s)"] = {
386106,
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
["Bastón de Prehistoria"] = {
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
394943,
},
["Primalist Binding Eagle [DNT]"] = {
386123,
},
["Arco energético"] = {
386135,
386141,
386240,
386242,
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
["Conjurar comida en masa"] = {
386146,
},
["Energía devorada"] = {
386148,
},
["Invocar vorquin habitarrisco esquivo"] = {
386151,
},
["Leer las runas"] = {
386161,
386169,
386171,
386189,
386190,
},
["Transfiriendo Arcana"] = {
386162,
},
["Invocar puaflor floreciente esquivo"] = {
386166,
},
["Someter espíritu"] = {
386170,
},
["Bombas de maná"] = {
386173,
},
["Entrenamiento aniquilador"] = {
386174,
386176,
},
["Ídolo de pezuñas pisoteadoras"] = {
386175,
},
["Anular área"] = {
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
["Salpicaduras de sangre"] = {
386187,
},
["Eagle Bound By Primalist [DNT]"] = {
386191,
},
["Abrir receptáculo"] = {
386193,
},
["Fuego rápido de Nesingwary"] = {
386197,
},
["Vileza y acero"] = {
386200,
},
["Maná corrupto"] = {
386201,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
},
["Moler para crear incienso"] = {
386212,
},
["Rocaverna"] = {
386215,
},
["[DNT] Answer Correct"] = {
386218,
},
["Anular poder"] = {
386220,
387592,
389103,
},
["Tormented [DNT]"] = {
386221,
},
["Escudo de Tormenta"] = {
386223,
386224,
386225,
386226,
},
["Cayada de relámpago"] = {
386227,
386228,
},
["Extracción primigenia: Fuego"] = {
386230,
},
["Crossing Fate - Quest Launch [DNT]"] = {
386231,
},
["Rugido de trueno - PRUEBA"] = {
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
["Rocaverna liberado"] = {
386250,
},
["Entrenamiento Shikaar"] = {
386257,
},
["Carcaj de cohetes totalmente seguros"] = {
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
["Trozos de pescado salado"] = {
386267,
386278,
},
["Misil de cohetes totalmente seguros"] = {
386271,
386298,
386302,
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
["Poderío del campeón"] = {
386284,
386286,
},
["Slyvern Kit Jump [DNT]"] = {
386288,
},
["Convocación ardiente"] = {
386289,
386291,
},
["[DNT] Releasing"] = {
386290,
},
["Explosión de cohetes totalmente seguros"] = {
386296,
386297,
386301,
},
["Crear mapa: Las Tierras Azures"] = {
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
["La curiosidad del gato"] = {
386318,
395172,
},
["Ráfagas turbulentas"] = {
386319,
1285447,
1285587,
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
["Legado ónice"] = {
386348,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Iridiscencia: rojo"] = {
386353,
},
["Convocación sísmica"] = {
386354,
386370,
},
["Cachivache"] = {
386356,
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
["Ilusión Arcana"] = {
386372,
},
["Cuarta elección de poder de Arcana salvaje"] = {
386373,
},
["¡Fulminación!"] = {
386374,
},
["Convocación tormentosa"] = {
386375,
386376,
},
["Generar agujero de vermis"] = {
386379,
},
["Surcar la ola"] = {
386382,
},
["¡Portal a cualquier lugar!"] = {
386384,
448127,
1247405,
},
["Portal a las Orillas del Despertar"] = {
386385,
393331,
393335,
},
["Portal a las Llanuras de Ohn'ahra"] = {
386386,
},
["Portal a Thaldraszus"] = {
386388,
},
["Portal a la región activa"] = {
386390,
},
["Muerte de ilusión de arena"] = {
386391,
},
["Fishing (Mysterious Fisher Pole + Default  Bobber) [DNT]"] = {
386392,
},
["Ojos del inquisidor"] = {
386393,
386396,
},
["Veterano con cicatrices de batalla"] = {
386394,
386397,
456447,
457965,
457966,
},
["Destruir objeto: receptáculo de Arcana energizado"] = {
386395,
},
["Iridiscencia: azul"] = {
386399,
399370,
},
["Dragonwhelp Carry Dragonfruit [DNT]"] = {
386406,
},
["Dragonwhelp Wear Hat: Explorer's League [DNT]"] = {
386407,
},
["Eperlanopimienta"] = {
386412,
},
["Pescado picante"] = {
386413,
386420,
},
["Surtido de algas"] = {
386414,
386421,
},
["Trozo de sebo"] = {
386415,
386422,
},
["Famoso té de Nappa"] = {
386416,
386423,
},
["Leche de orca muy caliente"] = {
386417,
386424,
},
["Boqueronios"] = {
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
["Temporada de desove"] = {
386430,
},
["[DNT] Centaur Spirits Max Energy Aura"] = {
386431,
},
["Selección de facultad de Granyth"] = {
386432,
},
["Aura de Son del Viento"] = {
386433,
},
["Seguimiento de balista"] = {
386434,
},
["Convocación glacial"] = {
386440,
386661,
},
["Festín comunitario"] = {
386441,
},
["Magma rodante"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
},
["Protovermis Razaescarcha"] = {
386452,
},
["Teletransporte de generador de agujeros de vermis"] = {
386453,
},
["Llevando ciruelas melosas"] = {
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
["Arenas del Reloj de Arena"] = {
386475,
},
["Tira fuerte"] = {
386480,
386483,
},
["KC: Destroy Totem Placed [DNT]"] = {
386484,
},
["Puertas ancestrales"] = {
386485,
},
["Kill Credit: Repair the Statue"] = {
386487,
},
["Desmantelar"] = {
386488,
386490,
390515,
},
["Administrando medicación"] = {
386489,
},
["Chispas Arcanas"] = {
386492,
},
["Premio gordo Arcano"] = {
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
["Pato maestro mecánico"] = {
386508,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["Arcana crítica"] = {
386513,
},
["Consunción Arcana"] = {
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
["Orquestrión de pato maestro"] = {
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
["Lanza de asesino de dragones"] = {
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
["Ascensión tormentosa"] = {
386558,
},
["Montando en Taivan"] = {
386560,
},
["Báculo de expedicionario curtido - Celeridad"] = {
386570,
},
["Proc de báculo de expedicionario curtido"] = {
386572,
},
["Aplicar botón de arpón"] = {
386573,
},
["Elección de esencia Arcana"] = {
386574,
},
["Loche"] = {
386575,
},
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
},
["Entrenado"] = {
386578,
389616,
},
["Eliminar botón de arpón"] = {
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
["Llamar a Carámbano"] = {
386602,
},
["10% de salud"] = {
386604,
1298115,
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
["Granizo gélido"] = {
386625,
},
["Cosmetic: Slow Fly (20%) [DNT]"] = {
386626,
},
["Challenge Defender [DNT]"] = {
386629,
},
["Purificar zona"] = {
386635,
412601,
},
["Invocar tótem de limpieza"] = {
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
["Convenio oscuro"] = {
386659,
},
["Recogiendo aura de vehículo"] = {
386663,
},
["Icor de demonios"] = {
386664,
},
["Modificación: amplificador de polaridad"] = {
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
["Cronoproyectil"] = {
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
["Donante habitual"] = {
386686,
},
["Unidad Shikaar"] = {
386687,
},
["Pacto de glotonería"] = {
386689,
},
["Equipamiento de los juegos dragónicos"] = {
386692,
386708,
386709,
386711,
386712,
386713,
},
["[DNT] Trade Duck for Orchestrion"] = {
386695,
},
["Hielo aplastante"] = {
386700,
1291706,
},
["[DNT] 10FX Ice Beam"] = {
386703,
},
["Convocación primigenia"] = {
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
["Cabeza de pez"] = {
386717,
386764,
},
["Ternera máxima"] = {
386725,
},
["[DNT] 10FX Ice Beam -> STATE_OMNI"] = {
386727,
},
["Alimentar a Ternera"] = {
386728,
},
["Tentempiés de ternera"] = {
386729,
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
["Bruto pellejosquirla mascota"] = {
386772,
},
["[DNT] Spawn Kazoo Orchestrion"] = {
386779,
},
["Llevar nutrión deshidratado"] = {
386780,
},
["Cristal detonante"] = {
386783,
},
["Dejar cachorro de nutrión deshidratado"] = {
386784,
386788,
},
["Encogido de miedo."] = {
386785,
},
["Dejar cachorro de nutrión hidratado"] = {
386789,
},
["T.A.A."] = {
386793,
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
["Engendrar criatura oculta - Evento 001"] = {
386803,
},
["50% de salud"] = {
386804,
},
["Dando un paseo al cachorro"] = {
386805,
},
["Propulsiones de nitro sobrecargadas"] = {
386806,
},
["Puntas de acero de penitente"] = {
386818,
388293,
388294,
388400,
},
["Caída libre"] = {
386819,
424277,
},
["Vista de alma fracturada"] = {
386820,
388297,
388299,
388388,
388403,
388414,
},
["Presa de la reina condenada"] = {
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
["Título de miembro de rompemundos"] = {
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
["Engendrar criatura oculta - Evento 002"] = {
386862,
},
["Work on Molten Ore (Dwarf Male) [DNT]"] = {
386863,
386926,
386935,
386939,
419565,
1217587,
},
["Esbirro colérico"] = {
386864,
},
["Zumo de veneno"] = {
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
["Chupamaná"] = {
386886,
386892,
},
["Pez escorpión lomohielo"] = {
386888,
386893,
},
["Grungle"] = {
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
["Desbloquear red extra"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["Vacía la caja"] = {
386906,
},
["¡Sí, chef!"] = {
386907,
386908,
},
["Patear piedra"] = {
386909,
},
["Nube de oleada tormentosa"] = {
386912,
},
["Tótems de oleada tormentosa"] = {
386915,
},
["Relámpago furibundo"] = {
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
["Remover sopa"] = {
386933,
386934,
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
["Cancelar Ordenar a Taivan"] = {
386970,
},
["[DNT] Impact"] = {
386983,
1321838,
},
["Amigo del viento"] = {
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
["Escupir magma"] = {
386991,
392283,
},
["Aliento helador"] = {
386992,
},
["Rociada de arena"] = {
386993,
392285,
395174,
},
["Emanación tóxica"] = {
386994,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["Pacto de la madre de diablillos"] = {
387001,
387003,
387005,
387032,
387541,
},
["Esputo de descomposición"] = {
387006,
},
["Cosmetic - Throw Stick [DNT]"] = {
387007,
},
["Pulso de detección de jugador"] = {
387010,
417451,
430364,
461768,
1216234,
},
["[DNT] Area Trigger - Flavor Conversation Template"] = {
387015,
},
["Cosecha siniestra"] = {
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
["[DNT] Spear Visual"] = {
387029,
},
["Haz de tirar del centauro"] = {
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
["Furia de los Nokhud"] = {
387039,
389947,
},
["Pacto del aniquilante"] = {
387042,
1270693,
},
["Titileo ferviente"] = {
387044,
},
["Maldad del aniquilante"] = {
387048,
},
["Liberando crías"] = {
387051,
},
["Llevar potrillo"] = {
387053,
},
["Cena de cangrejo"] = {
387054,
},
["Mob Channel[DNT]"] = {
387055,
},
["Soltando potrillo"] = {
387057,
},
["Pacto de los eredar"] = {
387061,
387062,
1270695,
},
["Bolsa de ciclón furioso"] = {
387068,
387094,
387117,
388239,
},
["Liderazgo de apoyo"] = {
387069,
},
["Aceptar las llamas"] = {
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
["Plan del gran brujo"] = {
387084,
},
["Inmolar mejorado"] = {
387093,
},
["Pisotear ermitaño conchamarga"] = {
387104,
},
["Aura de ermitaño conchamarga"] = {
387105,
},
["[DNT] Supplies Destroyed"] = {
387107,
1272250,
},
["Invocar piloto"] = {
387114,
},
["Invocar cohete"] = {
387115,
},
["Invocación de Piquitos"] = {
387116,
},
["Iniciar conversación, 1A y 1B Completado"] = {
387119,
},
["Iniciar conversación, 1A y 1B Aceptado"] = {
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
["Invocar dotación de lanza"] = {
387131,
387132,
387133,
},
["Atún hieloaleta podrido"] = {
387136,
},
["Moviendo viga pesada"] = {
387137,
},
["Cancelar movimiento de escombros pesados"] = {
387138,
},
["Moviendo viga"] = {
387139,
},
["Cronotela tejida"] = {
387140,
393818,
393993,
},
["Instante de tiempo"] = {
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
["Devastador gélido"] = {
387151,
387152,
},
["Reducción a cenizas"] = {
387153,
387154,
},
["¡Alanceado!"] = {
387155,
},
["Maestría en rituales"] = {
387165,
},
["Fuego demoníaco furibundo"] = {
387166,
},
["Favor de las curias"] = {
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
["Ascuas diabólicas"] = {
387173,
},
["Steamy [DNT]"] = {
387175,
},
["Dejar cornisapo agotado"] = {
387182,
},
["Hacer rodar cornisapo"] = {
387183,
},
["Ataque decreciente"] = {
387186,
},
["Náufrago de burbujas"] = {
387188,
},
["[DNT] Bone Piles Visual"] = {
387190,
},
["Golpe enredador"] = {
387192,
},
["Talla de viento"] = {
387193,
387194,
},
["Cólera del verdugo"] = {
387196,
1265570,
1265575,
},
["[DNT] Brazier Visual"] = {
387197,
},
["Favor grandioso"] = {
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
["Invocación de Luz Lunar"] = {
387204,
},
["Desgarro de pico"] = {
387205,
},
["Rapando"] = {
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
["Deshacer herida"] = {
387224,
391542,
394806,
},
["Entereza primigenia"] = {
387225,
},
["Marcar comentario"] = {
387226,
},
["Fluidez de movimientos"] = {
387230,
},
["Rinoceronte blindado de pedrisca"] = {
387231,
},
["Proyectil onírico"] = {
387232,
397300,
419520,
419521,
425290,
425291,
1251266,
},
["Enseñar nodos de taxi"] = {
387233,
},
["Crecimiento de espolón"] = {
387236,
391837,
},
["Zancada grácil"] = {
387240,
},
["Apply Visual Until Canceled"] = {
387242,
},
["Mrgl grgl"] = {
387243,
},
["Vitalidad incautada"] = {
387250,
387260,
},
["Invocar tsunami"] = {
387253,
},
["Salida grácil"] = {
387254,
387256,
},
["Rompiendo el hielo…"] = {
387258,
},
["Irritado"] = {
387262,
399777,
441848,
442034,
473165,
},
["Erupción marchita"] = {
387264,
454588,
},
["Armas naturales"] = {
387267,
},
["Kill Credit Delay"] = {
387268,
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
["Aplicar botón de tirar"] = {
387292,
389066,
1263606,
},
["Alma embrujada"] = {
387301,
387310,
},
["Lanzar núcleo elemental"] = {
387309,
},
["Carroñero de tela dracónica de las Islas Dragón"] = {
387313,
},
["Fuego carmesí"] = {
387315,
},
["Calidez rubí"] = {
387316,
391896,
},
["Zona de enfoque"] = {
387336,
},
["Escudo tectónico"] = {
387337,
389779,
390979,
},
["Golpe tremendo"] = {
387341,
387344,
},
["Púa tectónica"] = {
387343,
398012,
},
["Diablillos vinculados a la sangre"] = {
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
["Glóbulo imbuido"] = {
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
["Cabeza de arpón de serevita"] = {
387375,
},
["[DNT] Teera RP Visual"] = {
387376,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["Enfriándose"] = {
387379,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Colocar tienda de mercado"] = {
387382,
398327,
398328,
398329,
},
["Piedra fundida"] = {
387388,
389423,
},
["[DNT] Gracus' Children"] = {
387389,
},
["Llamada del terror"] = {
387391,
387392,
387393,
},
["Autolevel up to 68 (DNT)"] = {
387404,
},
["Lanzamiento inverso de montar en vehículo de cría hambrienta"] = {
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
["Salva de Descarga mortal"] = {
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
["Cataratas"] = {
387442,
},
["[DNT] Ping Soldiers to Final Locations"] = {
387443,
},
["[DND] Balloon Control"] = {
387444,
},
["Jefe de panda de diablillos"] = {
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
["Latente"] = {
387456,
390297,
392094,
392199,
392201,
392202,
392204,
},
["Cebo de tormenta versátil"] = {
387459,
387460,
387461,
},
["Dientes grandes y afilados"] = {
387473,
},
["Desgarro a través del portal"] = {
387485,
},
["Canes de guerra"] = {
387488,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["Armamento antoran"] = {
387494,
387496,
1250921,
1251000,
},
["Protocolo de defensa"] = {
387497,
},
["Tirar de intestinos"] = {
387500,
416159,
},
["Haz de tirar de intestinos"] = {
387503,
},
["Sacudida borrascosa"] = {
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
["Paso sigiloso"] = {
387520,
},
["Volver al libro"] = {
387523,
392557,
},
["Voluntad de Ner'zhul"] = {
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
["Pellejo reflectante"] = {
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
["Despertar brutal"] = {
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
["Glóbulos imbuidos"] = {
387559,
388610,
388619,
},
["Vapores místicos"] = {
387564,
},
["[DNT] Reset Ping Aura"] = {
387568,
},
["Inundación enfocada"] = {
387571,
},
["Talladora qalashi"] = {
387572,
},
["Montar girocóptero goblin"] = {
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
["Mango de arpón Troncoferro reforzado"] = {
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
["Cántico de los muertos"] = {
387614,
396376,
},
["Agarre de los muertos"] = {
387615,
387616,
1252586,
1252631,
},
["Viento putrefacto"] = {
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
["Sobrecarga mágica de locura"] = {
387653,
},
["Salto rompetierra"] = {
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
["Fingir muerte permanente (gran charco de sangre oscura, sin animación)"] = {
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
["Flrgl Sprgl"] = {
387677,
},
["Cacería del jinete de dragones"] = {
387678,
388339,
},
["Estudiando las notas de la granada de grasa para tontos"] = {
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
["Estudiando las notas de la carga de deconstrucción primigenia para tontos"] = {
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
["Estudiando las notas del desplazador gravitacional para tontos"] = {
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
["Beber de la copa de dragón"] = {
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
["Llevando talladora"] = {
387710,
},
["[DNT] Gutshot defeated"] = {
387712,
},
["[DNT] Three bosses defeated"] = {
387713,
},
["Esto te va a doler"] = {
387718,
},
["Soplando"] = {
387724,
387731,
},
["Mucosidad resbaladiza"] = {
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
["Asiento 1 de montura de Lanzamiento inverso - Rescatar centauro 1"] = {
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
["[DNT] Positive Ping"] = {
387749,
},
["[DNT] Negative Ping"] = {
387750,
},
["[DNT] Cause a Hearth Cast"] = {
387751,
},
["Kill Credit: Historical Event"] = {
387753,
},
["Furia de Muro de Sebo"] = {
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
["Activando localizador de artefactos"] = {
387773,
},
["[DND] Jump Credit"] = {
387774,
},
["[DNT] Talk to Freshscale: Random Response"] = {
387776,
},
["Luz de mando"] = {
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
["¡Salpique!"] = {
387806,
387809,
},
["Manipulación temporal"] = {
387807,
},
["Rocas enormes"] = {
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
["Arma imbuida de alma"] = {
387824,
},
["Tajo destructor"] = {
387826,
},
["Talismán de raspa de pez volador"] = {
387827,
},
["Red de pesca de Iskaara"] = {
387828,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Controlador de energía Maruuk"] = {
387830,
},
["Arpón de Iskaara"] = {
387831,
},
["Hacha de hielo de Iskaara"] = {
387832,
},
["Pulsera de basalto pulido"] = {
387833,
},
["Barrier Cosmetic"] = {
387834,
},
["Barrier Cosmetic Small"] = {
387835,
},
["Empuñadura de arpón Troncoferro"] = {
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
["Tormenta fusionada"] = {
387849,
387857,
},
["[DNT] Cosmetic Spawn State Dead"] = {
387851,
398936,
413591,
421412,
421906,
421907,
463462,
},
["Channel: Commune with Elements [DNT]"] = {
387853,
},
["Barrera de destino"] = {
387854,
387855,
},
["Tirando de cría"] = {
387860,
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
["Puntapié de atracador"] = {
387888,
},
["Tácticas del líder de caza"] = {
387889,
387890,
},
["Los hijos de Gracus"] = {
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
["Esclarecimiento persistente"] = {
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
["Lanzamiento retrasado de Anular hechizos"] = {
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
["Edificio"] = {
387946,
387959,
387961,
388000,
388001,
388002,
},
["[PH] Wind Proto-Drake"] = {
387948,
},
["Escudo celestial"] = {
387955,
},
["Lanzar misil de oso"] = {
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
["Activar escalera de vehículo"] = {
387978,
},
["Llevar cachorro"] = {
387980,
},
["Jump to Center [DNT]"] = {
387981,
},
["Agarrando"] = {
387990,
1282839,
},
["Luz incesante"] = {
387998,
394709,
1271221,
},
["Golpes masacradores"] = {
388004,
393931,
},
["Salvador fulgente"] = {
388005,
},
["Avenging Wrath: Might (NYI)"] = {
388006,
},
["Defensas disueltas"] = {
388016,
},
["Cancelar Montar en Taivan"] = {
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
["Superviviente solitario"] = {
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
["Vestimentas de tejido azur"] = {
388055,
393768,
393987,
},
["Percepción de centinela"] = {
388056,
393774,
},
["Defensa de centinela"] = {
388057,
393777,
},
["Vestimenta de tejido azur"] = {
388061,
388064,
},
["¡Corre, Ignogalletita, corre!"] = {
388062,
},
["Runa de la cámara"] = {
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
["Indumentaria: Vestimenta de Valdrakken carmesí"] = {
388075,
},
["Indumentaria: Vestimenta de Valdrakken azur"] = {
388076,
},
["Indumentaria: Vestimenta de Valdrakken negra"] = {
388077,
},
["Ring Out Bubble"] = {
388078,
388087,
388120,
},
["Indumentaria: Vestimenta de Valdrakken verde"] = {
388079,
},
["Indumentaria: Vestimenta de Valdrakken bronce"] = {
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
["Viento destructivo"] = {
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
["Corazón de fuego vil"] = {
388109,
},
["Angustia en la derrota"] = {
388110,
391369,
},
["Cueste lo que cueste"] = {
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
["Mirada del miracielos"] = {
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
["La siguiente historia de Tarjin"] = {
388161,
},
["Invocar a morrocotudo: Corni'ranka"] = {
388162,
},
["[DNT] Hold SOUP"] = {
388164,
},
["Reliquia de los Centauros Maruuk"] = {
388165,
388169,
},
["Artefacto de los Colmillarr de Iskaara"] = {
388167,
388171,
},
["Reliquia del Acuerdo de Valdrakken"] = {
388168,
388172,
},
["Desbloqueos de jinete de dragones"] = {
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
["Explosión de cámara"] = {
388180,
},
["Tirar de espinacristal"] = {
388181,
},
["Fragmento de escudo"] = {
388185,
388192,
},
["[DNT] Summon Pet Musken - Stablemaster"] = {
388186,
},
["Aprender talentos de jinete de dragones"] = {
388187,
},
["Pateando a un escarabajo de montaña"] = {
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
["Arbusto de encubrimiento"] = {
388214,
401524,
},
["Llevando hachas"] = {
388217,
},
["Coalescencia calmante"] = {
388218,
388219,
388220,
},
["Aura de seguimiento de alfazaque"] = {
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
["Energización de Vexamus"] = {
388230,
388462,
},
["Desgaste por uso"] = {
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
["Feliz y saludable"] = {
388237,
},
["Channel: Storm Eagle Drain Life [DNT]"] = {
388238,
},
["Anguila cabezadragón"] = {
388240,
},
["Víbora marina ahumada"] = {
388241,
},
["Indigestión..."] = {
388244,
},
["Generar transportista tarasek"] = {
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
["Pesos para red de draconio"] = {
388252,
},
["Pesos para red de draconio densos"] = {
388253,
},
["Nudo de Imbu"] = {
388254,
},
["Nudo doble de Imbu"] = {
388255,
},
["[DNT] Whelp Sauna"] = {
388256,
},
["Indumentaria: Armadura de cuero de comerciante colmillarr"] = {
388257,
},
["Olla de sopa colmillarr para viajes"] = {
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
["Puf cubierto de azul"] = {
388262,
},
["Trineo de bolsillo de Iskaara"] = {
388263,
},
["Cofres mágicos de las Islas Dragón"] = {
388264,
},
["Tesoros enterrados y pistas a tener en cuenta"] = {
388265,
},
["Send Event - Bellocq"] = {
388266,
},
["Herramientas de peritaje de segunda mano"] = {
388267,
},
["Escurrinsecto negro"] = {
388268,
},
["Mensaje ligado con magia"] = {
388270,
},
["Baluarte de Nefarian"] = {
388271,
},
["Mochilas de explorador de expedición perdida"] = {
388272,
},
["La venganza de Nefarian"] = {
388273,
},
["Extracción: Fuego despierto"] = {
388274,
},
["Brújula de buscarrutas"] = {
388275,
},
["Expediciones de catalogación"] = {
388276,
},
["Trepando"] = {
388277,
417664,
417670,
440041,
1293627,
1293642,
1293645,
1293648,
},
["Explorador Intrépido"] = {
388278,
},
["Pala de expedición resistente"] = {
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
["Rasgadura salvaje"] = {
388301,
},
["Ráfaga furibunda"] = {
388302,
388306,
388309,
},
["Reliquias titánicas"] = {
388303,
},
["Atropello congelador"] = {
388305,
},
["Cuando se agarre a un morrocotudo (¡arponeado!) (pacificar)"] = {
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
["Taivan se mueve"] = {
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
["Agujas fracturadas"] = {
388321,
388333,
},
["Invocar reflejo exacto de Kalecgos"] = {
388322,
},
["Keep Leather Ball Handy [DND]"] = {
388325,
},
["Taivan ha parado"] = {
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
["Cultivo del jinete de dragones"] = {
388330,
},
["Olor a planta aromática"] = {
388331,
},
["Overload - Hardened (DNT)"] = {
388336,
388394,
388554,
},
["Cultivo de jinete de dragones"] = {
388338,
},
["Égida crepuscular"] = {
388343,
},
["Cosmetic Taxi Path Stalker"] = {
388344,
},
["Invocar morrocotudo - Seereel"] = {
388351,
389394,
},
["Invocar morrocotudo - Polilla'go"] = {
388352,
389396,
},
["[DND] Temporary Elemental Vessel Turn In at AT"] = {
388372,
388419,
},
["Chirrido horripilante"] = {
388374,
400057,
433728,
},
["Compasión de jinete de dragones"] = {
388380,
},
["Puñetazo colmillarr"] = {
388383,
},
["Lección monótona"] = {
388392,
},
["Atrapado bajo viga pesada"] = {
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
["Saltar a la olla"] = {
388417,
},
["Lanzar lejos"] = {
388420,
388486,
388507,
388515,
388522,
388526,
388527,
},
["Marejadas aglomeradas"] = {
388421,
},
["Embozo ruinoso"] = {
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
["Furia de clamatormentas"] = {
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
["Cosechador de bellotas"] = {
388487,
},
["Investigador dragontino acobardado"] = {
388489,
},
["Rescatando investigador dragontino"] = {
388490,
},
["Administrando"] = {
388502,
388504,
},
["Astilla degenerativa de Bocaárbol"] = {
388503,
395175,
395178,
},
["Proliferación de alivio"] = {
388508,
388509,
388510,
},
["Té de abundancia"] = {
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
["Rompiendo la trampa"] = {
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
["Cornocanción"] = {
388538,
},
["Rugido gigante"] = {
388542,
394362,
},
["Rompecortezas"] = {
388544,
},
["Vendando a Loche"] = {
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
["Niebla en acumulación"] = {
388564,
388566,
},
["Arco de entrenamiento de potrillo"] = {
388565,
},
["Ramificar"] = {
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
["Bola de nieve grande"] = {
388573,
},
["Liberación (red)"] = {
388574,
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
["Cepo de garra"] = {
388585,
},
["Arcane Escape [DNT]"] = {
388586,
},
["Acompañar"] = {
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
["Lanzar \"golosina\" enigmática"] = {
388590,
},
["Mezclando \"golosina\" enigmática"] = {
388591,
},
["Alivio apacible"] = {
388593,
},
["Hielo apresador"] = {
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
["Tormentalma"] = {
388621,
},
["Asignar vehículo"] = {
388627,
},
["Transportador"] = {
388628,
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
["Saco regurgitado de tesoros de Corno"] = {
388639,
},
["Atún hieloaleta escarchado"] = {
388640,
},
["Recognize Iskaaran Fishing Net [DND]"] = {
388641,
},
["Delayed Cast Recognize Iskaaran Fishing Net [DND]"] = {
388642,
},
["Estocada sañosa"] = {
388644,
},
["Pimpollo volátil"] = {
388654,
},
["Cosmetic - SitChairMed (Lower Body Anim Kit) - Breakable [DNT]"] = {
388655,
},
["Preparado para la herrería"] = {
388658,
},
["Delicia del invocador"] = {
388661,
388663,
},
["Presencia calmante"] = {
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
["Iniciativa de surcacielos"] = {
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
["Brumas esquivas"] = {
388681,
},
["Lista para disparar"] = {
388687,
},
["Mrgrglhjorn superior"] = {
388689,
396963,
396965,
396966,
396968,
},
["Puré"] = {
388690,
},
["Hidden Key [DNT]"] = {
388693,
388995,
388999,
},
["Estampida de múrlocs"] = {
388694,
388695,
388719,
},
["Dragon Chair Object Activation [DNT]"] = {
388697,
},
["Escurridizo enloquecido"] = {
388698,
388708,
388714,
},
["Ping Duckling Summons (This One Works) [DNT]"] = {
388700,
390141,
390143,
390146,
},
["Transferencia Arcana"] = {
388704,
},
["[DNT] Remove Quest Item"] = {
388705,
389528,
},
["Llevando fardo de pieles"] = {
388709,
},
["Proyectil embrujador"] = {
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
["Reguero llameante"] = {
388729,
388733,
},
["\"Golosina\" górloc"] = {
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
["Kill Credit: Destroy Statue [DNT]"] = {
388737,
},
["[DNT] Brazier Soul Flame"] = {
388738,
},
["Descomposición en estado puro"] = {
388739,
393935,
},
["Concordancia ancestral"] = {
388740,
389391,
},
["[DNT] I Am Pelt Bundle"] = {
388742,
},
["Impulso Arcano"] = {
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
["Flecha de buscador de almas"] = {
388755,
},
["[DNT] Escape Rope"] = {
388756,
},
["Oleadas rebeldes"] = {
388758,
388760,
388786,
388788,
},
["[DNT] Post Tyrhold Aura"] = {
388761,
},
["Presa del vicio"] = {
388764,
1270432,
},
["Kill Credit: Destroy Half Arch 1a [DNT]"] = {
388765,
},
["Montar en ohuna"] = {
388766,
},
["Kill Credit: Destroy Dragon Table 2a [DNT]"] = {
388768,
},
["Miasma opresor"] = {
388770,
388773,
388777,
},
["Kill Credit: Destroy Dragon Brazier [DNT]"] = {
388771,
},
["Sin cangrejo"] = {
388774,
},
["[DNT] Granyth Energy"] = {
388776,
},
["[DNT] Granyth Energize (Fills in 27s)"] = {
388778,
},
["Senda de la Grulla"] = {
388779,
389325,
389328,
},
["Forma de múrloc"] = {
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
["Abandonar misión: Escalar (tierra) (JDA)"] = {
388787,
},
["Azotador durmiente"] = {
388789,
},
["Mensaje urgente del Dr. Nanners"] = {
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
["Cargado con un fardo de pieles"] = {
388795,
},
["Receta dracónica en una botella"] = {
388800,
},
["Receta envejecida en una botella"] = {
388802,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Sobreexcitación"] = {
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
["Fortificación expeditiva"] = {
388813,
},
["Brebaje de caparazón de hierro"] = {
388814,
},
["Aumento Arcano"] = {
388818,
},
["Reducción Arcana"] = {
388819,
},
["Cosmetic - Baby Turtle Sitting on a Log [DNT]"] = {
388823,
},
["Channel: Watering Plants [DNT]"] = {
388824,
425256,
},
["Alerta de facultad: Erupción Arcana"] = {
388826,
},
["Potencial iluminado"] = {
388828,
},
["Elementos explosivos"] = {
388829,
},
["Furia combativa"] = {
388830,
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
["Alerta de facultad: Rugido cristalino"] = {
388834,
388836,
388837,
},
["Lamento doliente"] = {
388835,
},
["[DNT] Summon Flame Sentry"] = {
388838,
},
["Alerta de facultad: Destrucción desatada"] = {
388839,
},
["Alerta de facultad: Muerte de jugador"] = {
388840,
388842,
},
["Arma hechizada"] = {
388841,
1270098,
},
["Remolino creciente"] = {
388846,
},
["Difusión rápida"] = {
388847,
},
["Vórtice grulla"] = {
388848,
},
["Arresto Arcano"] = {
388851,
},
["Piedra cantarina en miniatura"] = {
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
["Carga de salto de inyector"] = {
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
["Quiebracaparazones"] = {
388875,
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
["Cancelar Estasis Arcana"] = {
388893,
},
["Cepillando"] = {
388896,
1249545,
1249546,
1254957,
},
["Aura de tiempo de reutilización de VO del terreno de pruebas Nokhudon"] = {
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
["Tajo amputador"] = {
388911,
388912,
456265,
},
["Push Potion [DNT]"] = {
388915,
},
["Prueba de Teletransporte a Valdrakken"] = {
388916,
},
["Sudario congelado"] = {
388918,
388920,
388949,
390306,
},
["Cancelar Arresto Arcano"] = {
388919,
},
["Duroz Axe Stalker Appearance [DNT]"] = {
388921,
},
["Acuerdo de Valdrakken"] = {
388922,
},
["Ráfaga emanadora"] = {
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
["Frío ensartador"] = {
388929,
389058,
389278,
389285,
389286,
},
["Pliego de golpe crítico"] = {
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
["Reposo del Alascuadrón: primera vez"] = {
388943,
},
["Asedio en la Fortaleza de Ruinadragón"] = {
388945,
},
["Misiones del mundo de jinete de dragones"] = {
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
["Energía sin control"] = {
388951,
},
["Suministros bonus I"] = {
388955,
},
["Cadena de misiones: cadena de misiones de Valdrakken 1"] = {
388956,
},
["Aliento de falla"] = {
388957,
388958,
388976,
},
["Festines comunitarios"] = {
388961,
},
["Dentellada hedionda"] = {
388962,
},
["Relatos de campeones colmillarr"] = {
388964,
},
["Cuerno eterno de inmersión en lava"] = {
388966,
},
["Cadena de misiones: cadena de misiones de Valdrakken 2"] = {
388967,
},
["Agujeros de pesca"] = {
388968,
},
["Nokhudon Proving Grounds Reaction Trigger - Low Health"] = {
388969,
},
["Nokhudon Proving Grounds Reaction Trigger"] = {
388970,
},
["Suministros bonus II"] = {
388972,
},
["Llamar para la familia"] = {
388974,
420776,
424701,
424787,
},
["Llamar salamantra"] = {
388977,
},
["Aliado de los dragones"] = {
388978,
},
["Teletransporte tocado por los titanes"] = {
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
["Núcleo de energía de Irideus"] = {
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
["Regreso a Maruukai"] = {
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
["de Iskaara"] = {
389021,
},
["Núcleo de energía totalmente armonizado"] = {
389023,
},
["Relatos de campeones de las Islas Dragón"] = {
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
["Tóxico"] = {
389032,
425526,
},
["Viento primigenio"] = {
389034,
},
["Vientos maliciosos"] = {
389037,
389038,
389039,
},
["Invocar trozos de geoda"] = {
389041,
389042,
389043,
},
["Semilla incubadora"] = {
389049,
389053,
389311,
389329,
389331,
389334,
389520,
},
["Suerte del principiante"] = {
389051,
},
["Portal tocado por los titanes"] = {
389057,
389127,
390400,
},
["[DNT] Summon Scale"] = {
389060,
},
["Braciles de ayuda"] = {
389061,
},
["Kolgar Axe Stalker Appearance [DNT]"] = {
389062,
},
["Núcleo al 20%: Iniciar conversación"] = {
389063,
},
["Núcleo al 60%: Iniciar conversación"] = {
389064,
},
["Núcleo al 100%: Iniciar conversación"] = {
389065,
},
["¡Tira! (límite)"] = {
389069,
},
["Kolgar Drink Beer [DNT]"] = {
389070,
},
["Trigger Summons and Cancel Hunting Party"] = {
389071,
},
["Una colección de yoes"] = {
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
["Tirón de braciles de ayuda"] = {
389093,
},
["Grabación de holograma de viento"] = {
389094,
},
["Grabación de holograma de tierra"] = {
389095,
},
["Descarga de Escarcha maldita"] = {
389096,
},
["Descarga Arcana maldita"] = {
389098,
},
["Kite Fall [DNT]"] = {
389100,
},
["Calamidad de Valthrux"] = {
389101,
},
["Aplicar botón de núcleo de energía"] = {
389105,
},
["Kite Rope - Tuskarr [DNT]"] = {
389108,
},
["Bendición del Ventajo"] = {
389114,
},
["Talismán del Ventajo"] = {
389116,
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
["Insertar el núcleo de energía"] = {
389124,
},
["Cosmético: aliento de dragón"] = {
389126,
},
["Lazo de zancacuerno"] = {
389130,
394296,
},
["Souls Freed Scene (DNT)"] = {
389132,
},
["Pliego de celeridad"] = {
389135,
},
["Pliego de maestría"] = {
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
["Pliego de versatilidad"] = {
389151,
},
["Atrayendo"] = {
389153,
394239,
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
["Crear equipo de batalla Nokhud"] = {
389162,
397802,
397803,
},
["Visión atemporal"] = {
389165,
389169,
},
["Crab Visual [DNT]"] = {
389167,
},
["Marcial Nokhud"] = {
389168,
},
["Capucha de soplafuegos"] = {
389171,
389173,
},
["Plato de almizclo suculento"] = {
389174,
},
["Esencia llameante"] = {
389175,
389233,
389235,
389236,
},
["Asquito"] = {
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
["Pigmento de campana blanca"] = {
389200,
},
["Deshielo rápido"] = {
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
["Barrido de trueno"] = {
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
["Muro fundido: Iniciar conversación"] = {
389259,
},
["[DNT]Give Fang Flap Fire Achievement"] = {
389265,
},
["Cinemática: Raszageth la Devoradora de Tormentas (repetición)"] = {
389281,
},
["[DNT] Incense Bowl"] = {
389282,
},
["Lanzar pato de juguete"] = {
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
["Horror tocado por el Vacío"] = {
389307,
389310,
},
["Nulexplosión"] = {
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
["Regresión parpadeante"] = {
389322,
401465,
},
["[DNT] Sound - Activate Test Sound Aura"] = {
389326,
},
["Conversación de acercamiento de escena JR de Leymor"] = {
389330,
},
["Empuje de evento de hechizo de invocación de asesino"] = {
389348,
},
["Conversación de derrota de escena JR de Leymor"] = {
389351,
},
["[DNT] Teleport Target"] = {
389356,
},
["Eco del Inferno"] = {
389363,
},
["Conversación de derrota de escena JR de Filoazur"] = {
389365,
},
["Sinergia vil"] = {
389367,
389372,
},
["Conversación de escena JR de libros de traslado"] = {
389369,
},
["Conversación de derrota de escena JR de Telash"] = {
389370,
},
["Conversación de derrota de escena JR de Umbracráneo"] = {
389371,
},
["[DNT] I Am Sheep or Taivan"] = {
389373,
},
["Conversación de escena JR de magia salvaje"] = {
389374,
},
["Punto 5 de almohadilla 302 de experimento de tercer año"] = {
389375,
},
["[DNT] Summon Pickup"] = {
389377,
},
["Eco de las profundidades"] = {
389378,
},
["Conversación de acercamiento de escena JR de Telash Alagrís"] = {
389379,
},
["Conversación de acercamiento de escena JR de Umbracráneo"] = {
389380,
},
["Fallo de arpón"] = {
389381,
},
["Conversación de acercamiento de escena JR de Filoazur"] = {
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
["¡Pelea de pasta!"] = {
389393,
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
["Parasitar regenerador"] = {
389404,
389984,
389995,
389998,
},
["Velocidad confinada"] = {
389405,
390001,
390002,
390004,
},
["Depósito de draconio tocado por los titanes"] = {
389406,
},
["Depósito de draconio primigenio"] = {
389409,
},
["Estadísticas del despertar"] = {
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
["Depósito de draconio furioso"] = {
389420,
},
["Examine Explosives Clue (DNT)"] = {
389421,
},
["Bendiciones de Yu'lon"] = {
389422,
},
["Ohuna compañero"] = {
389429,
},
["Llama disuasoria"] = {
389431,
},
["Crear chispa de ingenio"] = {
389432,
391331,
},
["Maldición de Dientenegro"] = {
389435,
},
["Ice Visual [DNT]"] = {
389436,
},
["Armonizando el núcleo de energía"] = {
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
["Pulso anulador"] = {
389446,
454600,
},
["Radio de advertencia"] = {
389447,
},
["Teletransporte de derrota de escena JR de Telash"] = {
389451,
389491,
},
["Teletransporte de derrota de escena JR de Umbracráneo"] = {
389452,
},
["Ice Power [DNT]"] = {
389453,
389454,
},
["[DNT] Teleporter to Academy - Area Trigger Visual"] = {
389455,
},
["Teletransporte de torre"] = {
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
["Depósito rico en serevita"] = {
389460,
},
["Depósito de serevita tocada por los titanes"] = {
389461,
},
["Depósito de serevita primigenia"] = {
389462,
},
["Depósito de serevita endurecida"] = {
389463,
},
["Depósito de serevita furiosa"] = {
389464,
},
["Veta de serevita"] = {
389465,
},
["Steamy Romance Novel Signing [DNT]"] = {
389470,
},
["Toxina candente de Corno"] = {
389472,
389473,
389476,
},
["Acuanova"] = {
389474,
389475,
},
["Inundación congelada"] = {
389477,
389482,
},
["Brisa de correllanuras"] = {
389479,
390098,
390099,
390100,
},
["Tranquilidad del jinete"] = {
389480,
390102,
390103,
390104,
},
["Meta de la llamarada abrasadora"] = {
389481,
},
["Meta de los vientos impetuosos"] = {
389483,
},
["Marga del vigía"] = {
389484,
},
["[DNT] Spirit Form"] = {
389485,
},
["Viento en contra"] = {
389495,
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
["Insignia del Vuelo Rojo"] = {
389501,
},
["Insignia de los Colmillarr de Iskaara"] = {
389502,
389667,
395659,
396832,
},
["Bakar compañero"] = {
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
["Cuchillada desgarradora"] = {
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
["Aleteo Arcano"] = {
389509,
},
["Rodeado de magia"] = {
389510,
},
["Insignia del Vuelo Bronce"] = {
389512,
},
["Sutileza dracónica"] = {
389513,
},
["Insignia del Vuelo Negro"] = {
389516,
},
["Brinco pesado"] = {
389517,
389524,
389529,
},
["Inventiva dracónica"] = {
389519,
},
["Insignia del Vuelo Azul"] = {
389521,
},
["Percepción dracónica"] = {
389525,
},
["Gancho pétreo"] = {
389526,
},
["Escamas duraderas"] = {
389527,
389535,
396590,
},
["Ingenio dracónico"] = {
389530,
},
["Cosmetic - Reading Book, Standing"] = {
389531,
393603,
397765,
},
["Ráfaga de escamas"] = {
389533,
434069,
},
["Pisotón de fuego"] = {
389534,
},
["Promesa del Vuelo Verde"] = {
389536,
},
["Pliego ardiente"] = {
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
["Pliego terráneo"] = {
389540,
390170,
390172,
390183,
390190,
396784,
},
["Pliego sófico"] = {
389542,
390215,
390216,
390217,
390219,
396791,
},
["Pliego congelado"] = {
389543,
390242,
390243,
390244,
390246,
396816,
},
["Pliego del viento"] = {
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
["Devoción sófica"] = {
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
["Devoción del viento"] = {
389558,
390357,
390358,
390359,
390360,
396848,
},
["Hielo amargo"] = {
389560,
},
["Dentellada venenosa"] = {
389564,
},
["[DNT] Shell basket"] = {
389565,
421372,
},
["Invocar morrocotudo: Soplosorbo"] = {
389566,
},
["Gran barrido"] = {
389567,
},
["Invocar morrocotudo: Skald"] = {
389568,
},
["[DNT] Bazual Flying Knockback"] = {
389569,
},
["¡Guíalos!"] = {
389571,
389573,
},
["Cerca del corazón"] = {
389574,
389684,
},
["Generosidad al servir"] = {
389575,
389685,
},
["Trato profano"] = {
389576,
394747,
},
["Rebotar"] = {
389577,
390239,
1271484,
},
["Puños resonantes"] = {
389578,
391400,
},
["Sálvalos a todos"] = {
389579,
390105,
},
["Cancelar Guíalos"] = {
389580,
},
["Entrenando"] = {
389581,
411113,
},
["[DNT]Goblin Wine Visuals"] = {
389585,
},
["Fin de Disolver Reina del Invierno"] = {
389586,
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
["Caminante del abismo"] = {
389609,
389614,
},
["Ayuda desde el cielo"] = {
389610,
},
["Amiguitos"] = {
389611,
},
["Maestro de caja celeste"] = {
389622,
},
["Resolución de Sanguino"] = {
389623,
},
["Tutelaje Shikaar"] = {
389628,
},
["Relajado"] = {
389629,
400592,
415842,
1269152,
1269167,
1269168,
1269170,
1269171,
},
["Gula de devoraalmas"] = {
389630,
},
["Cría insignificante"] = {
389632,
},
["Toma sopa"] = {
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
1315935,
395774,
},
["Cuidador maestro"] = {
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
["Misiles corrompidos"] = {
389665,
389666,
},
["[DNT]Tina's Little Top Hat"] = {
389670,
},
["Espiral corrupta"] = {
389671,
},
["Se acabaron los amigos"] = {
389672,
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
["Sobrecargar depósito de magma"] = {
389700,
},
["Sobrecargar depósito endurecido"] = {
389701,
},
["Sobrecargar depósito primigenio"] = {
389702,
},
["Sobrecargar depósito tocado por los titanes"] = {
389703,
},
["Sobrecargar depósito furioso"] = {
389704,
},
["Ola ardiente"] = {
389710,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["Cadenas de ira"] = {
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
["Eliminador de cristales"] = {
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
["Envuelto en llamas"] = {
389732,
424986,
},
["Canción de la vida"] = {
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
["Fuerza de las armas"] = {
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
["Portal al jefe 02 de la Cámara Azur"] = {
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
["Portal al jefe 03 de la Cámara Azur"] = {
389773,
},
["Toque aterrador"] = {
389775,
389868,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["Ramito de ilusión: Magma"] = {
389777,
},
["Tiburón pochado"] = {
389780,
},
["Adorno ilusorio: Fuego"] = {
389782,
390951,
393457,
},
["Negro absoluto"] = {
389783,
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
["Ring Visual"] = {
389796,
},
["Sigilos precisos"] = {
389799,
389828,
},
["Start Timer [DNT]"] = {
389800,
401483,
},
["Amalgama sófica"] = {
389801,
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
},
["Tomo pesado"] = {
389804,
},
["Instintos depredadores"] = {
389808,
449895,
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
["Olorcillo sanador"] = {
389817,
390896,
},
["Aliento de alivio"] = {
389818,
390941,
},
["Bajo alas rojas"] = {
389820,
},
["Llevando una piedra rúnica"] = {
389821,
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
["Cornisapo atrapado"] = {
389895,
},
["Broken Fishing Pole Stalker Appearance [DNT]"] = {
389897,
},
["Convergencia Arcana"] = {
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
["Denergizar prisión titánica"] = {
389925,
},
["Orb Visual Updater [DNT]"] = {
389939,
},
["[DNT] Clap Ping"] = {
389940,
},
["Invocar a Morrocotudo (futuro festín, furtivo)"] = {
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
["Invocar morrocotudo (cangrejo)"] = {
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
["Machacaalmas"] = {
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
["Alcance implacable"] = {
389992,
389996,
390097,
},
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["Corte de furia"] = {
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
["+4 p. en herrería"] = {
390067,
},
["Tormento del rabioso"] = {
390123,
},
["Cetro del espectáculo: Fuego"] = {
390124,
390149,
391196,
},
["Puerta ancestral: Trecho de Rusza'thar"] = {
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
["Descarga de convergencia"] = {
390153,
390208,
390214,
},
["Golpes devoradores"] = {
390162,
},
["Maestría de plagas"] = {
390166,
},
["Barrido ardiente"] = {
390169,
},
["Campamento de Antonidas: Khadgar se reúne con Pavethal y Alagrís"] = {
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
["Sprint frenético"] = {
390207,
390355,
390496,
390502,
390531,
390537,
390593,
391739,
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
["Invocaciones Arcanas"] = {
390233,
},
["Cetro del espectáculo: Escarcha"] = {
390235,
390273,
391197,
},
["Vísceras quebradas"] = {
390236,
1247379,
1280645,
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
["Tiempos de carrera de jinete de dragones"] = {
390261,
390429,
},
["Shocking Cosmetic"] = {
390265,
390266,
},
["Espiral de devastación"] = {
390270,
390271,
},
["Remontar mejorado"] = {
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
["Descansando con tu falcón"] = {
390285,
},
["Emersión de agua"] = {
390293,
441746,
},
["Forma menguante"] = {
390300,
},
["Escamas endurecidas"] = {
390301,
393453,
397516,
441180,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Disyunción Arcana"] = {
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
["Conversación de introducción de pájaro"] = {
390325,
},
["Revestimiento gélido"] = {
390326,
},
["Metrallenivela acribilladora"] = {
390349,
},
["Compañero airoso"] = {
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
["Estabilizando Arcana"] = {
390372,
390728,
390732,
390736,
390740,
},
["Sacudir tarro"] = {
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
["Potenciador de remontamiento autorizado."] = {
390379,
},
["[DNT] Titan Holographic Memory"] = {
390383,
397542,
},
["Fragmento de orbe antiguo"] = {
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
["Energía de puerta"] = {
390396,
},
["Channel: Elemental Beam [DNT]"] = {
390402,
},
["10.0 Explorers - Ch1Q6 - NPCs Move for Ch2"] = {
390405,
},
["Conducto de disipación"] = {
390409,
},
["Descomposición controlada"] = {
390418,
},
["Artefacto titánico restaurado"] = {
390420,
},
["Arrastrado por el viento"] = {
390421,
},
["Exterminio por granizo"] = {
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
["Pelambre muy cómoda"] = {
390444,
},
["Comenzar las misiones de fase 2 de Valle Calígine"] = {
390445,
},
["Nuevo amigo"] = {
390446,
397178,
},
["Marca de aceptar misión del Salón de los Aspectos"] = {
390447,
},
["Activación completada"] = {
390448,
},
["Spray Water [DNT]"] = {
390452,
1219703,
},
["Montón de pelambres muy cómodas"] = {
390453,
},
["Escudo de los titanes"] = {
390454,
},
["Conversation: Zeppelin Master [DNT]"] = {
390455,
},
["Holding Crab [DNT]"] = {
390456,
},
["Velocidad de los titanes"] = {
390457,
},
["Portador de torrentes"] = {
390458,
390459,
390517,
},
["Caparazón de invocador de torrentes"] = {
390460,
390497,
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
["Zarpas glaciales"] = {
390469,
390470,
394479,
},
["Marca del ártico"] = {
390471,
390472,
},
["Emanación escalofriante"] = {
390473,
},
["Add Vigor [DNT]"] = {
390475,
},
["Carrerilla presta"] = {
390481,
390485,
391738,
392592,
392629,
},
["Puerta ancestral: Observatorio Cima Celestial"] = {
390491,
},
["Potenciador de cobalto"] = {
390493,
},
["Venderthvan Name Override [DNT]"] = {
390495,
},
["Puerta ancestral: Vakthros"] = {
390498,
},
["Puerta ancestral: Algeth'era"] = {
390504,
},
["Marchitamiento y descomposición"] = {
390508,
},
["[DNT] Entrance RP Convo"] = {
390510,
},
["Tierra en movimiento"] = {
390511,
390512,
390513,
390514,
390541,
390542,
390543,
},
["Alzamiento azur"] = {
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
["Puerta ancestral: Margen del Eón"] = {
390522,
},
["Destello caliente"] = {
390533,
},
["Invocador de torrentes"] = {
390540,
},
["Resaltar Carga hacia delante"] = {
390550,
},
["Resaltar Ascenso hacia el cielo"] = {
390555,
},
["[DNT] Tremors - Targeting"] = {
390556,
},
["Teleport Behind Target [DNT]"] = {
390557,
396357,
},
["Chorro fluvial"] = {
390560,
391737,
},
["Mirada de Dyurna"] = {
390561,
390569,
},
["Pet Saver Area Trigger"] = {
390562,
},
["El Nido Laberinto"] = {
390573,
394212,
},
["Llevando lanza"] = {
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
["Comprobación de salida de Wrathion"] = {
390582,
},
["Cortatroncos"] = {
390583,
391736,
},
["Equipar lanza"] = {
390585,
},
["Llevando escudo"] = {
390590,
},
["Piedra ritual de monarca"] = {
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
["Crisálida de telaraña"] = {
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
["De la oscuridad surge la luz"] = {
390615,
390617,
},
["Rapsodia"] = {
390622,
390636,
425500,
},
["Llamada a la acción"] = {
390623,
},
["Domesticar nutrión"] = {
390631,
},
["Purificar mejorado"] = {
390632,
},
["Rugido sísmico"] = {
390633,
396646,
},
["Otorgar + 1 divisa: renombre 8"] = {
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
["Archivo Azur. Pavethal y Telash se encuentran con Sindragosa"] = {
390637,
},
["Facción azur"] = {
390640,
},
["Fuegos artificiales azures"] = {
390641,
},
["Puño monolítico"] = {
390644,
394443,
396317,
428047,
},
["Otorgar + 1 divisa: renombre 10"] = {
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
["Otorgar + 1 divisa: renombre 13"] = {
390656,
},
["Unstable Crystal (DNT)"] = {
390657,
},
["Otorgar + 1 divisa: renombre 15"] = {
390658,
},
["Otorgar + 1 divisa: renombre 17"] = {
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
["Otorgar +1 divisa: renombre 20"] = {
390665,
},
["Grant +1 Currency: Renown 23"] = {
390666,
},
["Amparo de hechizos"] = {
390667,
},
["Desvanecerse mejorado"] = {
390670,
},
["Burbuja de resonancia"] = {
390671,
},
["Escombros de monolito"] = {
390672,
390673,
394446,
394448,
396318,
396320,
428061,
428063,
},
["Cacería tectónica"] = {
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
["Pupilo brillante"] = {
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
["Semilla de hidrovida"] = {
390704,
},
["Equilibrio crepuscular"] = {
390705,
390706,
390707,
},
["Tarasek flamaescama"] = {
390716,
},
["Red extra - Fuentes de Dragón Rugientes"] = {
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
["Comprobación de la tierra de la piedra ritual de la tortuga"] = {
390762,
},
["Energía atronadora"] = {
390763,
390817,
},
["Machaque de mamut"] = {
390766,
},
["Recuperación bendita"] = {
390767,
390771,
},
["Invocador del Vacío"] = {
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
["Archivo Azur. Discusión de Sindragosa y Telash"] = {
390779,
},
["Caparazón de la tortuga primigenia"] = {
390785,
},
["Babas eléctricas"] = {
390788,
},
["Invocar a morrocotudo: oso de hielo primigenio"] = {
390789,
},
["10.0 Unique - Azure Span - Tuskarr - Triggered - Elite - Ice Bear (PN)"] = {
390793,
},
["Cancel Aura - Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390795,
},
["Cosmético de avatar primigenio"] = {
390796,
},
["[DNT] Summon Spiderlings"] = {
390797,
390803,
456121,
463812,
},
["Destruir objeto de misión: renombre 8"] = {
390799,
},
["Embestido"] = {
390804,
},
["Destruir objeto de misión: renombre 10"] = {
390807,
},
["Sangre de llama volátil"] = {
390808,
392997,
},
["Destruir objeto de misión: renombre 13"] = {
390810,
},
["Destruir objeto de misión: renombre 15"] = {
390812,
},
["Destruir objeto de misión: renombre 17"] = {
390813,
},
["Destruir objeto de misión: renombre 20"] = {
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
["Abalanzamiento poderoso"] = {
390821,
390822,
391733,
},
["Vara con runas de draconio"] = {
390823,
},
["Overload - Windswept (DNT)"] = {
390824,
390841,
390843,
},
["Vara rúnica de khaz'gorita"] = {
390825,
},
["Expiar"] = {
390832,
390844,
},
["Comprobación del fuego de la piedra ritual de la tortuga"] = {
390833,
},
["Desgarre primigenio"] = {
390834,
391734,
},
["Bendición de la tortuga de llamas"] = {
390835,
},
["Ira de la tortuga primigenia"] = {
390838,
},
["Veneno de tenazario"] = {
390840,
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
["Vara de desencantar de Khadgar"] = {
390855,
},
["Esporas vigorizadoras"] = {
390856,
415252,
415375,
415377,
415383,
},
["[DNT] Drake Grotto WQ - 1 - Kill Credit"] = {
390857,
},
["Invocar a morrocotudo: elemental de agua primigenio"] = {
390858,
},
["Event Ping [DNT]"] = {
390859,
},
["Aluvión alado"] = {
390861,
},
["Comprobación del agua de la piedra ritual de la tortuga"] = {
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
["Agarradoras podridas"] = {
390873,
390940,
},
["Abriendo bolsa"] = {
390875,
},
["Planeadores acuáticos de Iskaara"] = {
390876,
},
["Coro sanador"] = {
390881,
390885,
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["Vigorización elemental"] = {
390891,
},
["Barrido de forja"] = {
390892,
390897,
},
["Comprobación del viento de la piedra ritual de la tortuga"] = {
390898,
},
["Bendición de la tortuga de viento"] = {
390899,
},
["Lanzar ramo"] = {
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
["Toque de la tortuga primigenia"] = {
390917,
},
["Detonación de semilla"] = {
390918,
454312,
},
["Ráfaga electrizante"] = {
390920,
390921,
397341,
},
["Invocar can de ceniza 2"] = {
390928,
390931,
},
["Invocar can de ceniza 3"] = {
390929,
},
["Zarpas de vendaval"] = {
390930,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
},
["Deseo de la tortuga primigenia"] = {
390936,
},
["[DNT] Watergliders - Override Button"] = {
390937,
},
["Invocar a morrocotudo (futuro festín)"] = {
390939,
},
["Aguijón arrojadizo"] = {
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
["Magma salpicado"] = {
390952,
390953,
390955,
390969,
390970,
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
["Rezos del virtuoso"] = {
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
["Tejeluz"] = {
390992,
390993,
},
["Voz de la armonía"] = {
390994,
},
["RTC [DAO] Dracthyr Arrive at Orgrimmar [DNT]"] = {
390998,
},
["RTC [DAS] - Dracthyr Arrive at Stormwind [DNT]"] = {
390999,
},
["Invocar descomposibabas"] = {
391002,
391003,
},
["Fijar creador de demonios"] = {
391004,
444706,
},
["Rechazo a la muerte"] = {
391006,
},
["Mensaje urgente del heraldo"] = {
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
["Arcana ligeramente estabilizada"] = {
391023,
391025,
},
["Orbe de Arcana"] = {
391024,
},
["Barrera de nubes de tormenta"] = {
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
["Piedra de hogar de sabio del viento Ohn'ir"] = {
391042,
},
["Torbellino de cuchillas"] = {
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
["Feliz megafiesta colmillarr"] = {
391048,
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Escudo de tempestormenta"] = {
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
["Feliz megafiesta del pescado colmillarr"] = {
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
["Brote conservador"] = {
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
["Salpicadura enorme"] = {
391091,
391629,
392675,
414626,
},
["Selección de daño"] = {
391096,
418124,
},
["Empalamiento perforador"] = {
391098,
391788,
},
["Proselitismo oscuro"] = {
391099,
},
["Evitar selección"] = {
391100,
},
["Empujar bola de nieve"] = {
391103,
},
["Cogiendo hacha"] = {
391105,
},
["Presencia espantosa"] = {
391107,
445268,
445275,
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
["Protección de los dragones caídos"] = {
391117,
392255,
},
["Aliento de Fríoarcano"] = {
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
["Embate con hombro"] = {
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
["[DNT] Free Guard - Ping"] = {
391153,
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
["Varita de pino retorcido encantada"] = {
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
["Plegarias revitalizantes"] = {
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
["Armonizar con la cascada"] = {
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
["Ira de Tarjin"] = {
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
["Cargado de suministros"] = {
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
["Motor de Tyr electrificado"] = {
391252,
},
["Recio"] = {
391254,
},
["Find Supply Laden Beasts  (DNT)"] = {
391256,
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
["Punición terránea"] = {
391268,
391269,
},
["Reflejos afilados"] = {
391271,
1271964,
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
["Energía descontrolada"] = {
391280,
392086,
},
["Espíritus atormentados"] = {
391284,
},
["Armadura golpeada por el trueno"] = {
391285,
},
["Peligro resbaladizo"] = {
391287,
},
["Dolor de la muerte"] = {
391288,
391371,
},
["Ofrenda de Merithra"] = {
391289,
},
["Chamuscado de cría"] = {
391292,
391533,
411734,
},
["Garra de perforación temporal"] = {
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
["Efecto colateral imbuido"] = {
391306,
391592,
396351,
396412,
396538,
},
["Generar a Cathan cerca"] = {
391307,
},
["Brisa en aumento"] = {
391311,
},
["Envuelto en tejido"] = {
391312,
},
["Aleteo en picado"] = {
391313,
391707,
391725,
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
["Teletransporte de ataque primalista en Campamento de Antonidas"] = {
391335,
},
["Renovar potenciado"] = {
391339,
430538,
},
["Soplo potente"] = {
391341,
393439,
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
["Objetivo de derribo de plataforma lateral"] = {
391351,
},
["Cancelar Recibiendo don de la cascada"] = {
391352,
},
["Mensaje de los Maruuk"] = {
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
["Aplicar botón para crear la chispa"] = {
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
["Rasgadura fundida"] = {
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
["Tirosangre"] = {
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
["Lumbreflor"] = {
391406,
},
["[prueba] Hechizos potenciados RTPC v2"] = {
391408,
},
["Armonía de fuego de jade"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
},
["Agarre del mar"] = {
391414,
461781,
},
["Lumbreflor exuberante"] = {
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
["Lumbreflor arrastrada por el viento"] = {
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
["Amapola burbuja"] = {
391444,
},
["Ira del mar"] = {
391445,
391449,
461785,
461789,
},
["Pino retorcido"] = {
391447,
},
["Pick Renown Quest Giver Maintain Aura [DNT]"] = {
391448,
},
["Carta invocada"] = {
391451,
},
["Purificador de paladar"] = {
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
},
["Arena sanguina"] = {
391458,
391459,
},
["Lumbreflor gélida"] = {
391460,
},
["Cristal ligeramente helado"] = {
391461,
},
["Golpe demoledor"] = {
391470,
1299493,
1299494,
1299495,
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
["Embate robusto"] = {
391491,
},
["Lumbreflor descompuesta"] = {
391492,
},
["Mena humeante"] = {
391493,
},
["Lumbreflor tocada por los titanes"] = {
391496,
},
["Explosión de cría"] = {
391497,
411736,
},
["Lumbreflor furiosa"] = {
391498,
},
["Saxifraga furiosa"] = {
391499,
},
["Saxifraga descompuesta"] = {
391500,
},
["Saxifraga gélida"] = {
391501,
},
["Saxifraga exuberante"] = {
391502,
},
["Saxifraga tocada por los titanes"] = {
391503,
},
["Saxifraga arrastrada por el viento"] = {
391504,
},
["Amapola burbuja furiosa"] = {
391505,
},
["Pino retorcido furioso"] = {
391506,
},
["Amapola burbuja descompuesta"] = {
391507,
},
["Pino retorcido descompuesto"] = {
391508,
},
["Amapola burbuja gélida"] = {
391509,
},
["Pino retorcido gélido"] = {
391510,
},
["Amapola burbuja exuberante"] = {
391511,
},
["Pino retorcido exuberante"] = {
391512,
},
["Amapola burbuja tocada por los titanes"] = {
391513,
},
["Pino retorcido tocado por los titanes"] = {
391514,
},
["Amapola burbuja aventada"] = {
391515,
},
["Pino retorcido arrastrado por el viento"] = {
391516,
},
["Guepardo de caza"] = {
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
["Buche enorme de Algeti"] = {
391525,
},
["Protocría molesta"] = {
391526,
},
["Camuflaje excelente"] = {
391529,
},
["Fire Breath: Target Selector [DNT]"] = {
391530,
417199,
},
["Mano cortada"] = {
391531,
},
["Cobertura de emboscada"] = {
391532,
},
["Recolocando trampa"] = {
391536,
},
["Guía de Crinceniza"] = {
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
["Marcha oscura"] = {
391546,
391547,
},
["Sobrecarga de hierba tocada por los titanes"] = {
391557,
},
["Sobrecargar hierba furiosa"] = {
391558,
},
["Sobrecarga de hierba arrastrada por el viento"] = {
391560,
},
["Sobrecarga de hierba gélida"] = {
391562,
},
["Fishing (Tuskarr Pole + Giant Bobber) [DNT]"] = {
391563,
},
["Sobrecarga de hierba descompuesta"] = {
391564,
},
["Escalofrío insidioso"] = {
391566,
391568,
},
["Resguardo luminiscente"] = {
391571,
},
["Tintura dracónica"] = {
391574,
391662,
},
["Aura de agro reducida"] = {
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
["Cerveza negra carbonizada"] = {
391590,
},
["Té de hojaplata con limón"] = {
391594,
411178,
},
["Té de flor de ceniza y canela"] = {
391596,
},
["Huevo rubí naciente"] = {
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
["Disfraz de centauro modesto"] = {
391605,
391608,
},
["Crear infusión primigenia concentrada"] = {
391609,
},
["Vientos vinculantes"] = {
391610,
},
["Moho reptante"] = {
391613,
},
["Brocheta de flores del Espolón"] = {
391615,
},
["Ensalada onírica druídica"] = {
391618,
412533,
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
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["Vino de arco añejo poco común"] = {
391624,
},
["Aliento de la sombra"] = {
391625,
},
["Siluro del capitán caramelizado"] = {
391626,
},
["Levantamiento de polvo"] = {
391627,
},
["Cóctel de gambas mantis"] = {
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
["Amenaza a todos los jugadores"] = {
391639,
},
["[DNT] Start PT Timer"] = {
391640,
},
["Fideos de niebla marina abrasados"] = {
391641,
},
["Rollitos de emperador fritos"] = {
391643,
},
["Frostbite's KC: Campfire Catch Up Aura [DNT]"] = {
391644,
},
["Pimientos rellenos de roquefort"] = {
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
},
["Fuego acelerado"] = {
391651,
},
["Puerta ancestral: Santuario Sombreado"] = {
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
["Delicia de panacota de bayas de cuervo"] = {
391657,
},
["Recogiendo tintura dracónica"] = {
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
["Bebedizo favorito de Moira"] = {
391664,
},
["[DNT] Squish Bug"] = {
391665,
},
["Lanzar tintura dracónica"] = {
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
["Brújula encantada"] = {
391679,
},
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["Poderío obsidiana"] = {
391681,
},
["Crear infusión primigenia"] = {
391682,
},
["Eating Fish [DNT]"] = {
391687,
},
["Elimina 1 p. de energía de puerta"] = {
391692,
},
["Tabla de quesos fina de Talador"] = {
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
["Arañazo doble"] = {
391700,
},
["Fire Wall Protection (DNT)"] = {
391701,
},
["Gryphon Goggles & Engineering Gear [DNT]"] = {
391708,
},
["Ferocidad rampante"] = {
391709,
391710,
},
["Sujetar carta de Hearthstone"] = {
391712,
},
["Channel: Look Through Spyglass (Gnome Female) [DNT]"] = {
391721,
},
["Cristal algo helado"] = {
391728,
},
["Cristal moderadamente helado"] = {
391729,
},
["Cristal muy helado"] = {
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
["Maldición del tesoro de dragón"] = {
391762,
},
["Extracto de orquídea titánica"] = {
391763,
},
["Extracto de orquídea titánica magenta"] = {
391764,
},
["Caparazón de magma"] = {
391765,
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
["Erupción del dragón"] = {
391769,
391770,
391771,
391772,
391773,
392540,
},
["¿Qué hay para comer?"] = {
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
["Rasgar heridas abiertas"] = {
391785,
391786,
},
["[DNT] Fish Food"] = {
391787,
},
["Pisotones sísmicos"] = {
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
["Cetro del espectáculo: Aire"] = {
391806,
393353,
393356,
},
["Cetro del espectáculo: Tierra"] = {
391807,
393369,
393370,
},
["Cetro del espectáculo: Orden"] = {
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
["Réplica del Velo de Resolución"] = {
391822,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Réplica de Xing Ho, Aliento de Yu'lon"] = {
391831,
},
["Velocidraco natoviento: armadura plateada y azul"] = {
391832,
},
["Draco de las Tierras Altas: armadura plateada y azul"] = {
391834,
},
["Xing Ho, Aliento de Yu'lon"] = {
391835,
391843,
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
["Réplica de Jina Kang, Amabilidad de Chi-Ji"] = {
391847,
},
["Velocidraco natoviento: armadura de acero y naranja"] = {
391848,
},
["Jina Kang, Amabilidad de Chi-Ji"] = {
391857,
},
["Replica de Qian Le, Coraje de Niuzao"] = {
391862,
},
["Qian Le, Coraje de Niuzao"] = {
391863,
},
["Capa de malas decisiones"] = {
391868,
},
["Rasgadura de tendón"] = {
391871,
},
["Tenacidad del tigre"] = {
391872,
391873,
391874,
},
["Inercia frenética"] = {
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
["Estalactorta"] = {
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
["Capa púrpura poderosa"] = {
391897,
},
["Fist Weapon Visual - Drakonid Breaker [DNT]"] = {
391901,
},
["[DNT] Shrink"] = {
391904,
},
["Caperuza y capa negras a juego"] = {
391906,
},
["Carga carcajeante"] = {
391913,
391919,
},
["Emboscada elemental"] = {
391914,
},
["Flor mágica de hada"] = {
391949,
},
["Capa ligeramente corrupta"] = {
391950,
},
["Escudo mágico de hada"] = {
391952,
},
["Velocidad mágica de hada"] = {
391954,
},
["Lanzar trampa de agua"] = {
391963,
392244,
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
},
["Colgante de custodia célebre de Chisparaz"] = {
391968,
},
["Escudo de viento de protección de Chisparaz"] = {
391973,
},
["Pipspark's Wind Shield of Protection Dummy"] = {
391976,
},
["Supersobrecarga"] = {
391977,
445030,
},
["Cortavenas"] = {
391978,
},
["Carry Rock [DNT]"] = {
391981,
},
["Invocar portal de los Primalistas"] = {
391984,
},
["Dragon Isles All Creatures Spawn Spell (DNT)"] = {
391986,
391987,
},
["Cargado de tormenta"] = {
391989,
394572,
439476,
},
["Carga enfocada"] = {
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
["Recompensa de cadena de misiones: esencia embotellada"] = {
392002,
},
["Cuerno mellado de Indomable"] = {
392008,
},
["Carga de Indomable"] = {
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
["Clima fogoso"] = {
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
["Anulación de visualización de energía"] = {
392029,
},
["Chorros escaldantes"] = {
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
["Arrastrando orbe destrozado"] = {
392039,
392040,
},
["Clima helado"] = {
392044,
392045,
},
["Clima tormentoso"] = {
392046,
392050,
},
["[Depurar Raszageth] Denergiza un 10% las prisiones titánicas."] = {
392047,
},
["Clima de tierra"] = {
392052,
392056,
},
["Batalla de dragón"] = {
392057,
},
["[DNT] Periodic"] = {
392059,
1249360,
1293573,
1298326,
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
["Flores de sauna"] = {
392071,
},
["Capa con plumas fabulosa"] = {
392074,
},
["[DNT] Ping Softpaw"] = {
392076,
},
["[DNT] Generic Sound Squisher - Object Obliterator"] = {
392077,
1294001,
},
["Helado"] = {
392078,
},
["[DNT]Energy Display Override Aura"] = {
392081,
},
["Célula Arcana inestable"] = {
392090,
392100,
392104,
392148,
},
["Cadena de misiones: escalarrocas"] = {
392092,
},
["Cadena de misiones: catalogando"] = {
392095,
},
["Arenas erosivas"] = {
392097,
},
["Machacador de hierro forjado"] = {
392098,
397432,
397442,
397443,
397444,
},
["Letargo de nutrición"] = {
392099,
392101,
392103,
},
["Arenas rugientes"] = {
392106,
392113,
},
["Wearing Hot Springs Lei [DNT]"] = {
392109,
},
["[DNT] Summon Snowman Base"] = {
392114,
},
["Duramen regenerativo"] = {
392116,
392117,
},
["Cancelar disfraz"] = {
392120,
},
["[DNT] Achievement Credit - Earth"] = {
392121,
},
["[DNT] Match Size"] = {
392122,
},
["Anca muy especiada"] = {
392123,
412531,
},
["Abrazo del Sueño"] = {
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
["Bola de Arcana inestable"] = {
392136,
392137,
392138,
},
["[DNT] Achievement Credit - Air"] = {
392140,
},
["Corrientes de lava"] = {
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
["Ejército de los maldiques"] = {
392159,
392161,
},
["Piedra azur de poderío"] = {
392164,
392165,
392166,
},
["Floreterna"] = {
392167,
1244286,
1244315,
1244331,
1244341,
1244470,
},
["Ropa de los domingos de la Guardia de Tirisfal"] = {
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
["[DNT] Entrance Convo"] = {
392515,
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
["Dije de Sargha"] = {
392200,
392209,
392210,
},
["Barrido de viento"] = {
392207,
},
["Pluma de los olvidados"] = {
392208,
},
["[DNT] Get Bone"] = {
392211,
392212,
},
["[DNT] Teleport Visuals"] = {
392213,
},
["Circuito de entrenamiento Nokhudon"] = {
392215,
},
["Regalo del grifo"] = {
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
["Trofeo de cazador avezado"] = {
392237,
},
["[DNT] Dracthyr Painting"] = {
392238,
},
["[DNT] Blue Dragon Missile Low"] = {
392240,
},
["Protección de vendaval"] = {
392241,
},
["[DNT] Wave Plush"] = {
392242,
},
["Planeador de la Sauna de Sueños Serenos"] = {
392245,
393800,
},
["[DNT] Get Plush"] = {
392249,
392251,
392252,
},
["Florecimiento armonioso"] = {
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
["HECHIZO DE PRUEBA"] = {
392261,
},
["Buscando morrocotudos"] = {
392270,
},
["El cazador contra lo salvaje"] = {
392271,
},
["Giro poderoso"] = {
392273,
392278,
},
["El mejor amigo del cazador"] = {
392275,
},
["Buscando morrocotudos, cancelar"] = {
392276,
},
["Vigilando al linaje"] = {
392277,
392292,
},
["Tromba de piedra"] = {
392280,
392289,
392307,
392308,
392309,
392314,
392662,
392668,
},
["Abrirse paso"] = {
392282,
392291,
},
["¡Morrocotudo encontrado!"] = {
392286,
},
["Tromba acuosa"] = {
392293,
392294,
392295,
},
["Flema chispeante"] = {
392298,
},
["Broza"] = {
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
["Nado de río"] = {
392317,
392320,
392321,
392596,
394028,
},
["Golpe alado devastador"] = {
392323,
},
["Atracción cataclísmica"] = {
392324,
},
["Verdeante"] = {
392325,
392329,
},
["Salida"] = {
392327,
1252447,
},
["Cuerno sangriento"] = {
392330,
392332,
},
["Water Beam [DNT]"] = {
392333,
},
["Baño de tormenta"] = {
392335,
392339,
},
["Flagelo poderoso"] = {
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
["Bebida Ohn ligera"] = {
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
["Machaque de lava"] = {
392347,
392472,
1259086,
},
["[DNT] Have Book"] = {
392348,
},
["Dracthyr Wearing Sunglasses [DNT]"] = {
392350,
},
["Mascarilla de barro viviente"] = {
392351,
},
["Cólera de la tormenta"] = {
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
["Traje mecánico"] = {
392357,
392361,
},
["Kill Credit: Spear [DNT]"] = {
392358,
},
["Se ha consumido"] = {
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
["Desmoronarse"] = {
392369,
392372,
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
["Lady Plumafortuna"] = {
392380,
},
["Impacto desgarrador"] = {
392383,
392385,
392386,
392387,
},
["Preparado letal"] = {
392384,
},
["Fauces ígneas"] = {
392394,
395292,
},
["Fauces de trueno"] = {
392395,
395303,
},
["Rebuscar tela de las Islas Dragón"] = {
392396,
},
["Expositor de pergaminos"] = {
392397,
},
["Detonación de nube de tormenta"] = {
392398,
392399,
1313127,
},
["Cápsula de maná sellada por el viento"] = {
392409,
392421,
},
["Avance de alfazaque"] = {
392411,
392412,
},
["Carga de alfazaque"] = {
392413,
392414,
392416,
},
["Acumulaciones heladas"] = {
392417,
},
["Aflojar el sello"] = {
392418,
},
["Arco corrupto de Sartaq"] = {
392419,
},
["Ayudando a Haab"] = {
392422,
392429,
},
["Mando del barquito flotador con ruedas"] = {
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
["Ira de carnero"] = {
392442,
},
["Combo"] = {
392443,
392444,
392446,
392447,
392483,
395026,
},
["Desuello de escamas"] = {
392445,
},
["Embate de terreno"] = {
392449,
},
["Indumentaria: Malla de jinete de dragones glorioso"] = {
392450,
},
["Venas ardientes"] = {
392454,
},
["Cabezazo enfadado"] = {
392455,
392458,
},
["Gorjear"] = {
392456,
},
["Sprint de enfado"] = {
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
["Colocando el cebo"] = {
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
["[DNT] Bow of Sartaq visual"] = {
392485,
},
["Carga lateral de espíritu"] = {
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
["Indumentaria: Atavío de señor de runas corrupto"] = {
392499,
},
["Indumentaria: Placa de batalla de protector de Val'sharah"] = {
392500,
},
["[DNT] Achievement Credit - Nesingwary 001"] = {
392501,
},
["Indumentaria: Cuero de acechador nemoroso"] = {
392502,
},
["Alimentar patito"] = {
392504,
},
["Comprobación de barco sobre agua"] = {
392506,
},
["Portavoz de la muerte"] = {
392507,
},
["[DNT] Full Absorb Storm Damage"] = {
392516,
},
["Patito de peluche"] = {
392517,
},
["[DNT]Grimrail Assault Skip Protection"] = {
392518,
},
["Probando té"] = {
392520,
392702,
1270881,
},
["Invocar Erupción de dragón"] = {
392521,
},
["Indumentaria: Malla de anillas de clamamareas"] = {
392522,
},
["Decharge Essence [DNT]"] = {
392523,
},
["Descarga de esencia"] = {
392524,
},
["Carga de salto de cornisapito"] = {
392525,
},
["Indumentaria: Vestiduras ligadas al Vacío"] = {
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
["Contador de logros"] = {
392528,
},
["Lanza corrupta de Tolui"] = {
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
["Triste y enfadado"] = {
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
["Hacha de guerra corrupta de Berke"] = {
392541,
},
["Indumentaria: Equipo de batalla ligado al Vacío"] = {
392551,
},
["[DNT] Find Bread (Quest)"] = {
392558,
},
["Inicio del recorrido"] = {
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
["Machacador de hierro forjado (cosmético)"] = {
392571,
},
["Invocar cumulonimbos primigenios"] = {
392573,
392574,
392575,
1307502,
1307511,
},
["Explosión de trueno"] = {
392576,
435222,
435607,
435615,
436793,
},
["Salto de rotura pétrea"] = {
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
["Incendiar armamento"] = {
392594,
},
["Navegar a Iskaara"] = {
392595,
},
["Colocar código de baipás"] = {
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
["Indumentaria: Atuendo de vigilante solemne"] = {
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
["Disfrutando de los aperitivos"] = {
392618,
423222,
},
["Disfrutando de una bandeja de fruta"] = {
392619,
423218,
},
["Probando vino"] = {
392620,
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
["Esperando a la Dragontina Robusta"] = {
392634,
},
["[DNT] Dragonspawn Cooking"] = {
392637,
},
["Wearing Hot Springs Sunglasses [DNT]"] = {
392639,
},
["¡Siempre a la moda!"] = {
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
["Néctar de resplandor eterno"] = {
392647,
},
["Especialización de inscripción aprendida"] = {
392652,
},
["Especialización de peletería aprendida"] = {
392654,
},
["Especialización de minería aprendida"] = {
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
["Máscara de trofeo djaradin"] = {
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
["Descarga ensordecedora"] = {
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
["Lanzar amapola"] = {
392693,
},
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["Cadenas de escarcha"] = {
392695,
},
["Prisión de almas vacía"] = {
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
["Indumentaria: Armadura de malla de batalla de dracthyr obsidiana"] = {
392707,
},
["[DNT] Dragonspawn Taking Notes"] = {
392710,
},
["Flema gélida"] = {
392724,
},
["Té de parra durmiente"] = {
392726,
},
["Té de amapola burbuja"] = {
392727,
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
["Indumentaria: Armadura de tela de vestimentas de Sabellian"] = {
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
["Iniciar potenciador"] = {
392752,
392886,
401659,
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
["Esperando a la Dragontina Desafiante"] = {
392770,
},
["Torbellino glacial"] = {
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
["Rabioso demente"] = {
392792,
392793,
},
["Unique Creature Ping - 3 (DNT)"] = {
392798,
},
["Escafandra de Cuernofronda"] = {
392799,
},
["Unique Creature Ping - 4 (DNT)"] = {
392801,
},
["Devoradora de Tormentas localizada"] = {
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
["Tirón de arpón, lava"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["Superpandilla de Shellkhan"] = {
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
["Dentellada hambrienta"] = {
392841,
392855,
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
["Indumentaria: Cadenas ligadas al Vacío"] = {
392850,
},
["[DNT] QA Test +5% Block Chance"] = {
392851,
},
["Embestida letal"] = {
392854,
},
["Invocar morrocotudo (cangrejo helado)"] = {
392861,
},
["[DNT] Cancel Conversation 1"] = {
392865,
},
["Balido infernal"] = {
392867,
392870,
},
["Indumentaria: Placas de guerra ligadas al Vacío"] = {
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
["Rebuscar con frenesí"] = {
392884,
},
["Bar Gossip Suppression [DNT]"] = {
392887,
},
["Pánico en el pícnic"] = {
392889,
392892,
392893,
},
["Channel: Blue Beam to Target [DNT]"] = {
392890,
},
["Disfrutando de una buena cerveza"] = {
392894,
},
["[DNT] Kul Tiras Tankard Cosmetic"] = {
392895,
},
["Endurecer la montaña"] = {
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
["Perspicacia divina"] = {
392914,
},
["Emergencia incendiaria"] = {
392926,
},
["El doble de temple"] = {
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
["Viaje salvaje"] = {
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
["Tratado dracónico de desuello"] = {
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
["Llama segadora"] = {
392953,
392955,
},
["Patada desafiante"] = {
392957,
},
["Infusiones imbuidas"] = {
392961,
},
["Bloqueo de hechizos"] = {
392966,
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
["Senda de jade"] = {
392994,
},
["Provisiones Arcanoestabilizadas"] = {
392998,
},
["Tripas burbujeantes"] = {
393003,
393015,
},
["Carga de marejada"] = {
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
["Maestría: Invocación Astral"] = {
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
["Fabulosidad total"] = {
393021,
},
["Imposición de manos mejorada"] = {
393027,
},
["Indumentaria: Cuero de explorador Kvaldir"] = {
393028,
},
["Lanzamientos furiosos"] = {
393029,
},
["Escudo Sagrado mejorado"] = {
393030,
},
["Indumentaria: Placas de guerra de rabioso Helarjar"] = {
393032,
},
["Té de llamas serenas"] = {
393034,
},
["Fuerza en la adversidad"] = {
393038,
393071,
},
["Toque celeste"] = {
393047,
405044,
},
["Agotamiento de toque celeste"] = {
393050,
},
["Piraña milmordiscos"] = {
393059,
},
["Pez espinoso cerúleo"] = {
393060,
},
["Polilla marina con alerón"] = {
393061,
},
["Cabezadragón temporal"] = {
393062,
},
["Caballa tripaescama"] = {
393063,
},
["Dorado islaaleta"] = {
393064,
},
["Tesoro centelleante"] = {
393065,
},
["Atún hieloaleta"] = {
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
["Realineación de línea Ley"] = {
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
["Cuando se agarre a un morrocotudo (¡arponeado!) (reducción de amenaza)"] = {
393119,
407575,
},
["Ciclón viviente"] = {
393122,
393204,
393211,
},
["Erupción de barro"] = {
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
["Corona de tormenta"] = {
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
["Prueba de haz de arpón"] = {
393205,
},
["Agotamiento elemental"] = {
393208,
},
["Transportando un huevo de ohuna"] = {
393210,
},
["Tormenta llameante"] = {
393213,
393215,
393217,
},
["[DNT] Stalker: Achievement Visual"] = {
393214,
},
["Comenzar las misiones de fase 7AB del Valle Calígine"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["Depositar huevo"] = {
393220,
},
["Senda del legado del vigía"] = {
393222,
},
["¡Que todos aplaudan!"] = {
393223,
},
["[DNT] Drakonid Lifting"] = {
393247,
393257,
393260,
396871,
396878,
},
["Alzar compañero nauseabundo"] = {
393250,
},
["Aceleración frenética"] = {
393251,
},
["Aprendiz de Iskaara"] = {
393254,
393255,
},
["Senda del defensor de la nidada"] = {
393256,
},
["Aprendiz directo"] = {
393261,
},
["Senda de las llanuras azotadas por el viento"] = {
393262,
},
["[DNT] Dracthyr Visage F Painting"] = {
393264,
},
["Acometida espectral"] = {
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
["Senda del bosque putrefacto"] = {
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
["Senda del botín obsidiana"] = {
393276,
},
["Senda de los secretos Arcanos"] = {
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
["Dominador hieloforjado"] = {
393295,
},
["Punición de Escarcha"] = {
393296,
393297,
},
["Sollozante"] = {
393301,
},
["Puño de llamas"] = {
393302,
426869,
},
["Barrera de tierra"] = {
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
["Huevos recogidos"] = {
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
["Carga de Nokhud"] = {
393324,
393325,
},
["Escarcha detestable"] = {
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
["Agresividad implacable"] = {
393334,
393348,
393358,
393407,
},
["Tormenta concentrada"] = {
393337,
393532,
393533,
471424,
471425,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 4"] = {
393338,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 5"] = {
393342,
},
["Depuración del recorrido"] = {
393343,
},
["Marcha de los patitos"] = {
393345,
393346,
393347,
393352,
},
["En la zona de la gesta"] = {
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
["Esencia de tormenta concentrada"] = {
393365,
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
["Bien alimentado desde el punto de vista nutricional"] = {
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
["Oleada de chi"] = {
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
["Defensor de draconio"] = {
393404,
},
["Llama robada"] = {
393405,
},
["Acometida de viento"] = {
393408,
393412,
},
["Danza del viento"] = {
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
["Zarpas flameantes"] = {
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
["Crow's Nest [DNT]"] = {
393445,
393473,
},
["On Rugged Dragonscale [DNT]"] = {
393447,
},
["Voluntario para otear"] = {
393450,
393474,
},
["Té onírico esmeralda"] = {
393455,
},
["Hurtador tronaforjado"] = {
393459,
},
["Disarm (visual)"] = {
393461,
},
["Anuncio de carrera contrarreloj"] = {
393462,
393529,
},
["Represalia salvaje"] = {
393465,
},
["Don't Fight Me [DNT]"] = {
393466,
},
["Oteador de la Dragontina Robusta"] = {
393468,
},
["Volver a la cubierta"] = {
393469,
393477,
},
["Oteador de la Dragontina Desafiante"] = {
393475,
},
["Apisonar"] = {
393476,
393478,
1266275,
1266286,
},
["On Defiant Dragonscale [DNT]"] = {
393479,
},
["Coto de caza"] = {
393480,
459919,
459921,
1232952,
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
["Trampa invertida"] = {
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
["Vertido de magma"] = {
393510,
393511,
393512,
393526,
408635,
409091,
413075,
},
["Sacar cubo"] = {
393514,
},
["Fingir inestabilidad"] = {
393515,
393516,
},
["Event if Q03a/b Both Done [DNT]"] = {
393517,
394039,
},
["Pisotón ardiente"] = {
393521,
393522,
393524,
393525,
393552,
},
["Trampa de putrefacción"] = {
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
["Sendero de fuego"] = {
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
["Barrido de vendaval"] = {
393547,
},
["Inspiración primigenia"] = {
393549,
},
["Vientos en contra"] = {
393550,
393551,
},
["Aliento de cadena de relámpagos"] = {
393556,
393557,
393559,
393560,
393564,
},
["Encendedor de fragmentos cenizos"] = {
393573,
393576,
},
["Prendellamas"] = {
393582,
},
["Martillo de maestro"] = {
393583,
393853,
396958,
455533,
1224093,
},
["Barrido de cuerno"] = {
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
["Invocar núcleo de energía fragmentada"] = {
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
["Energía Residual"] = {
393605,
393606,
},
["Tragar vida"] = {
393607,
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
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["Conjunto de clase de caballero de la Muerte Profano (2 piezas)"] = {
393626,
},
["Conjunto de clase de caballero de la Muerte Profano (4 piezas)"] = {
393627,
394896,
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
["Ruptura montañosa"] = {
393667,
393669,
393671,
393676,
393680,
393687,
393694,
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
["Fragmento destrozado"] = {
393686,
1236704,
1236713,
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
["Conjurar caldera"] = {
393696,
394079,
394113,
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
["Conjunto de clase de guerrero Armas (4 piezas)"] = {
393706,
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
["Perforacorazones"] = {
393718,
},
["Tierra abrasada"] = {
393720,
393723,
},
["Embate de vendaval"] = {
393722,
393772,
393773,
},
["Conjunto de clase de pícaro Asesinato (2 piezas)"] = {
393724,
},
["Conjunto de clase de pícaro Asesinato (4 piezas)"] = {
393725,
},
["Water Missile [DNT]"] = {
393726,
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
["Eyecciones llameantes"] = {
393742,
393754,
},
["Florecimiento lánguido"] = {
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
["Senda de la valía probada"] = {
393764,
},
["Senda de la Gran Magistrix"] = {
393766,
},
["Event if Expansion Live [DNT]"] = {
393770,
},
["Aliento de magma"] = {
393783,
393784,
},
["Modo aventura"] = {
393788,
},
["Modificación: correctores vitales arcoluz"] = {
393796,
},
["Sistemas de defensa activados"] = {
393798,
},
["[DNT] Coulisa Flavor - Entrance"] = {
393805,
},
["Torrente de tierra"] = {
393806,
393808,
},
["Vórtice de ráfagas"] = {
393809,
393812,
393819,
393823,
},
["Pulverización congelante"] = {
393810,
396738,
},
["Oleada sagrada"] = {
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
["Avería por cortocircuito"] = {
393815,
},
["Protocolo de observación"] = {
393816,
},
["Fragmentos endurecidos"] = {
393817,
},
["Golpe de cuerno"] = {
393820,
},
["Putting on Hot Springs Sunglasses [DNT]"] = {
393821,
},
["Pugna interna"] = {
393822,
},
["Correctores vitales arcoluz recargándose"] = {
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
["Concha asfixiante"] = {
393836,
395652,
395655,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["Trituradora qalashi"] = {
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
["Plataforma de salto de los titanes desactivada"] = {
393854,
},
["Convocar centinelas"] = {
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
["Plataforma de salto de los titanes: de Tierra a Fuego"] = {
393863,
},
["Trampa serrada"] = {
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
["Pisotón destructor"] = {
393876,
},
["[DNT] Ruby Gardener - Digging Action"] = {
393877,
393878,
},
["Llamas barredoras"] = {
393880,
393881,
393882,
},
["Plataforma de salto de los titanes: de Fuego a Tierra"] = {
393883,
},
["Desencadenado"] = {
393884,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["Desesperación encendida"] = {
393886,
393892,
},
["Plataforma de salto de los titanes: de Tierra a Escarcha"] = {
393887,
},
["Plataforma de salto de los titanes: de Escarcha a Tierra"] = {
393889,
},
["Revertir daño de las cartas"] = {
393891,
},
["Yelmo santificado"] = {
393900,
},
["Portal al jefe 01 de la Cámara Azur"] = {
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
["Comiendo un plátano"] = {
393938,
},
["Tejestrellas"] = {
393940,
},
["Urdimbre del tejestrellas"] = {
393942,
},
["Trama del tejestrellas"] = {
393944,
},
["Sacudir las estrellas"] = {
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
["Arenas huidizas"] = {
393977,
},
["Sin arena"] = {
393978,
},
["Arenas de mercurio"] = {
393979,
},
["[DNT]Stealth"] = {
393986,
393990,
393996,
394099,
394105,
},
["Arenas bloqueadas temporalmente"] = {
393989,
},
["[DNT] Hold Bomb"] = {
393992,
},
["Arenas cansadas"] = {
393994,
},
["Choque del circuito"] = {
393998,
},
["Astilla"] = {
394000,
408551,
426544,
},
["Galas de cuero entalladas"] = {
394001,
},
["Chispa de locura"] = {
394003,
},
["[DNT] Delayed Conditional Name"] = {
394004,
394020,
},
["Colores de cultivador"] = {
394005,
},
["Equipo de minería roquero"] = {
394006,
},
["Una muestra de producción"] = {
394007,
},
["Encanto del observador"] = {
394008,
},
["Pescar por la atención"] = {
394009,
1303610,
},
["Vehículo planeador"] = {
394012,
},
["Ojo para el brillo"] = {
394015,
},
["La mano del artista"] = {
394016,
},
["Puños"] = {
394019,
},
["Técnicas de las Sombras mejoradas"] = {
394023,
},
["[DNT] Throw Bomb"] = {
394024,
},
["[DNT] Drop Bomb"] = {
394025,
},
["Tirar hacia atrás"] = {
394034,
423199,
},
["Diversión detectada"] = {
394040,
394042,
},
["Paracaídas de carne"] = {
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
["Bendición de la cascada"] = {
394054,
},
["Determinación de vanguardia"] = {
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
["Ciudadano del Sueño"] = {
394065,
394076,
},
["DNT - Valdrakken Accord - Rank 02 Unlock Quest"] = {
394071,
},
["[DNT] Garden Flavor - B"] = {
394075,
},
["Parálisis por impacto"] = {
394078,
394857,
395063,
397824,
},
["Amigo de las sílfides"] = {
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
1287500,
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
["Erupción de forja"] = {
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
["Golpear puntos débiles"] = {
394173,
},
["Morcilla de Bivigosa"] = {
394174,
},
["Confección con tejido azur"] = {
394176,
394177,
394178,
},
["[DNT] Pick Hooves"] = {
394179,
},
["Confección con tejido temporal"] = {
394180,
394181,
394182,
},
["Fabricar graznador del nido"] = {
394184,
394185,
394196,
394197,
},
["Plantar semilla descompuesta de las Islas Dragón"] = {
394188,
},
["Vara de serevita rúnica"] = {
394189,
},
["Protección de Pesca"] = {
394202,
},
["Restauración de Bendición de la cascada"] = {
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
["Lanzamiento de esqueje propagador"] = {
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
["[DNT] Gelikyr Flavor - Self Ping"] = {
394241,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 01"] = {
394245,
},
["Epifanía cruel"] = {
394253,
},
["Verdugo del cobalto"] = {
394258,
394259,
},
["Lanzar trampa para cangrejos"] = {
394261,
394266,
394270,
},
["Cólera de rompemundos"] = {
394262,
394267,
394268,
394269,
},
["Tajos sañosos"] = {
394263,
394264,
394265,
},
["[DNT] Ensnaring Trap"] = {
394271,
},
["Plantar semilla perturbada de las Islas Dragón"] = {
394273,
},
["Postura de gólem"] = {
394274,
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
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 02"] = {
394279,
},
["Crear Orden reanimador"] = {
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
["Crear Escarcha reanimadora"] = {
394284,
},
["Crear Descomposición reanimadora"] = {
394285,
},
["Crear vesania reanimadora"] = {
394286,
},
["Brocheta acuática"] = {
394288,
},
["Marcado para la mgrlrggrt"] = {
394291,
},
["Desestabilización de Fuego"] = {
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
["Muerte rápida"] = {
394309,
1238286,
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
["Estratagema taimada"] = {
394321,
},
["Explosivos de expedición"] = {
394322,
},
["Carga de desescombro"] = {
394323,
},
["Brillo tenue"] = {
394335,
},
["Púa salada"] = {
394336,
},
["Lecho de roca reactiva"] = {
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
["Zarpa de helada blanca"] = {
394355,
},
["[DNT] Alvin the Anvil is, in fact, an Anvil"] = {
394363,
394364,
},
["Encontrar el objetivo"] = {
394366,
},
["[DNT] 10FX Earth Beam"] = {
394370,
},
["Golpear en el objetivo"] = {
394371,
},
["[DNT] Eating Dragonfruit"] = {
394372,
},
["¡Siempre a la moda! ¡Siempre!"] = {
394379,
},
["Pegote en descomposición"] = {
394381,
394382,
394383,
},
["Puntería centrada"] = {
394384,
},
["Zeldis Sunglasses stolen [DNT]"] = {
394387,
},
["Tromba Bestial"] = {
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
["Potencial ilimitado"] = {
394402,
},
["Anular pasajero secundario"] = {
394407,
},
["Soltarse"] = {
394408,
},
["Recolectando polvo estelar"] = {
394412,
},
["Ira hambrienta"] = {
394413,
1221133,
},
["Tocar el cosmos"] = {
394414,
394451,
450356,
450360,
},
["Templado recientemente"] = {
394420,
},
["¡Empapado!"] = {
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
["Ira de Nokhud salvaje"] = {
394429,
},
["[DNT] Ping Gerithus"] = {
394445,
},
["Toxinas paralizantes"] = {
394450,
},
["Llamarada de vigilante de linaje"] = {
394452,
394453,
},
["Barrera de vigilante de linaje"] = {
394455,
394456,
},
["Resonancia de glifo dracónico"] = {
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
["Inspirado por la Escarcha y el Fuego"] = {
394460,
},
["Inspirado por el Fuego y la Tierra"] = {
394461,
},
["Inspirado por la Escarcha y la Tierra"] = {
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
["Soplo bramante"] = {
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
["Este no es el barco que buscáis"] = {
394490,
394491,
},
["Pisotón eruptivo"] = {
394492,
394494,
394508,
394665,
},
["Agitación volcánica"] = {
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
["Códice elemental de poder definitivo"] = {
394505,
},
["Magma en espiral"] = {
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
["Corriente en avalancha"] = {
394525,
394530,
},
["Llama desbordante"] = {
394528,
394560,
394561,
394562,
},
["Reuse"] = {
394533,
395149,
396240,
408169,
414369,
473970,
474567,
},
["Doblegar el tiempo"] = {
394544,
},
["Fuerza luminosa"] = {
394550,
},
["Detonación flamígera"] = {
394558,
394619,
},
["Sangre de vida vigorosa"] = {
394559,
394570,
},
["Rugido violento"] = {
394563,
},
["Crecimiento crítico"] = {
394565,
},
["Sangre de vida floreciente"] = {
394571,
},
["Furia gélida"] = {
394573,
394708,
},
["Cargada de tormenta"] = {
394581,
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
},
["Quédate helado"] = {
394588,
394590,
394596,
420170,
},
["Resucitar sabueso"] = {
394591,
},
["Tajo amplio"] = {
394593,
394602,
400387,
446462,
},
["Rugido atroz"] = {
394598,
},
["Tromba furibunda"] = {
394604,
394606,
395612,
},
["Tejer luz"] = {
394609,
},
["Sunglasses stolen slime pulse [DNT]"] = {
394613,
},
["Zeldis Ooze found [DNT]"] = {
394617,
},
["Torque de tiempo pasado"] = {
394621,
},
["Escudo de absolución"] = {
394624,
},
["Carga veloz"] = {
394639,
},
["Chirrido paralizante"] = {
394640,
1235326,
},
["Machaque congelado"] = {
394641,
},
["Cornisapo tóxico"] = {
394642,
},
["Desestabilización total"] = {
394644,
394648,
},
["Cornada inmisericorde"] = {
394647,
},
["Pulverización putrefacta"] = {
394649,
394654,
394659,
},
["Acumulación sísmica"] = {
394651,
},
["Enfermedad de tripas grasientas"] = {
394658,
},
["Cosecha venenosa"] = {
394660,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["Vomito visceral"] = {
394662,
},
["Expulsar babosas"] = {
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
["¡Ráfaga!"] = {
394675,
1273102,
1273141,
1273305,
1273306,
},
["Vorágine de elementos"] = {
394677,
},
["[DNT] Inside The Tower"] = {
394678,
},
["Vorágine del caos"] = {
394679,
},
["Orb Lightning Run Away"] = {
394682,
394684,
},
["Ola fundida"] = {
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
["Despertar alma"] = {
394692,
},
["Storm Announcement [DNT]"] = {
394695,
},
["Detonación de Escarcha"] = {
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
["Triturapresas"] = {
394721,
},
["Luz deflectora"] = {
394727,
},
["Tierra desbordante"] = {
394728,
394732,
394734,
394735,
},
["Enfoque en la oración"] = {
394729,
},
["Inspiración totémica"] = {
394733,
},
["Exp"] = {
394736,
},
["Diente de sable sañoso"] = {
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
["Tormenta desbordante"] = {
394748,
394751,
394752,
394753,
},
["Detonación tormentosa"] = {
394749,
394750,
},
["Escapada breve"] = {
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
["Meteorito llameante"] = {
394776,
},
["Tifón de Ty'foon"] = {
394779,
394782,
},
["Cómo entrenar a tu dragonante"] = {
394788,
},
["Ritmo del maestro cervecero"] = {
394797,
},
["Ciclón furibundo"] = {
394807,
394814,
394817,
},
["Golpe de llamarada"] = {
394811,
},
["Desestabilización de Escarcha"] = {
394818,
394825,
396898,
},
["Rugido recalentado"] = {
394824,
396610,
},
["[DNT] Cancel Primalist RP"] = {
394830,
},
["¡Pongámonos peligrosos!"] = {
394831,
},
["Glyph Notify"] = {
394835,
},
["Kill Credit: Hunt Complete"] = {
394836,
},
["Desestabilización de Tierra"] = {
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
["Bonus por encuentro derrotado"] = {
394852,
395044,
395046,
395047,
395048,
},
["Desestabilización de Tormenta"] = {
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
["Picado de bronce"] = {
394861,
},
["Infusión infame"] = {
394863,
},
["Estabilizar Escarcha"] = {
394870,
394874,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Kill Credit: Feast Complete"] = {
394877,
},
["Estabilizar Tierra"] = {
394878,
394880,
},
["Continuación sañosa"] = {
394879,
},
["Estabilizar Tormenta"] = {
394881,
394883,
},
["Marca de Kalendormu"] = {
394882,
394945,
},
["Carga fracturadora"] = {
394887,
394891,
394897,
394901,
394905,
394907,
394911,
},
["Oportunismo brutal"] = {
394888,
},
["Omitir la Ciudadela Obsidiana"] = {
394889,
},
["Phase: NEVER [DNT]"] = {
394892,
},
["Cayada de llamas"] = {
394893,
394898,
},
["Filos aguzados"] = {
394894,
},
["Carga irresistible"] = {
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
["Erupción congelante"] = {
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
["Némesis celestial"] = {
394928,
397118,
397119,
397478,
},
["Baile doble"] = {
394930,
},
["Buscadrenalina"] = {
394931,
},
["Caos hirviente"] = {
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
["Patadas de inercia fluyente"] = {
394944,
},
["Puños de inercia fluyente"] = {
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
["Descarga de carámbanos"] = {
394977,
},
["Estalactitas abrumadoras"] = {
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
["Infusión de tormenta"] = {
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
["Provocar terror"] = {
395049,
},
["Pulverizar brebaje de carámbanos"] = {
395050,
},
["Keep Icicle Brew Handy [DND]"] = {
395051,
},
["Channel: Earth to Target (Stunned) (Between Hands) [DNT]"] = {
395053,
},
["Fuego de arrabio"] = {
395054,
395243,
},
["[DNT] Conversation Aura"] = {
395055,
1303305,
},
["Ceguera de obsidiana"] = {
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
["Puntas de escudo"] = {
395076,
395077,
},
["Vómito fundido"] = {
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
["Garfas llameantes"] = {
395097,
},
["Esperando a que llegue el Arvillo Perdido."] = {
395098,
},
["Cazagangas"] = {
395099,
},
["Embestida arrasadora"] = {
395103,
395104,
395105,
395106,
395107,
},
["Muerte solitaria"] = {
395108,
},
["Rechinamiento nefasto"] = {
395109,
},
["Grieta en el cielo"] = {
395110,
},
["Mandíbula de lava"] = {
395112,
395113,
},
["Can Have Fallingwater Blessing Outside Misty Vale [DNT]"] = {
395120,
},
["Temblor de tierra atronador"] = {
395121,
395125,
420149,
428140,
428143,
},
["Explosión de vapor"] = {
395122,
395123,
395159,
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
["Llamada del viento"] = {
395148,
},
["Poderío de ébano"] = {
395152,
395296,
404269,
411349,
412707,
413654,
423803,
426404,
},
["Saco inmaculado de tesoros de Corno"] = {
395155,
},
["Saco pesado de tesoros de Corno"] = {
395156,
},
["¡Puñetazo inesperado!"] = {
395161,
},
["Protoseísmo"] = {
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
["Renombre con la Expedición Dragontina"] = {
395181,
},
["Desenfreno temerario"] = {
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
["Renombre con el Acuerdo de Valdrakken"] = {
395209,
},
["Hemorragia temeraria"] = {
395212,
},
["[DNT] Trapped Warden Cosmetic"] = {
395218,
},
["In Upper Seat of the Aspects [DNT]"] = {
395219,
},
["Llama devastadora"] = {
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
["Asignar valor de 100 p. a todas las habilidades de profesión"] = {
395235,
450951,
1260024,
},
["Ira furibunda"] = {
395239,
},
["Fiebre de Enkine"] = {
395240,
},
["Acometida verdeante"] = {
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
["Intensidad de la tormenta"] = {
395272,
395341,
},
["Flor de ensueño"] = {
395275,
},
["Turn in Convo [DNT]"] = {
395276,
},
["Teletransporte a: Valdrakken"] = {
395277,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["Pellejo curioso"] = {
395282,
},
["Ráfaga electrificada"] = {
395285,
},
["Portal: Valdrakken"] = {
395286,
395289,
},
["Efecto de portal: Valdrakken"] = {
395287,
},
["Capa de fuego interno"] = {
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
["Emanación Arcana"] = {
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
["Renombre con los Centauros Maruuk"] = {
395358,
},
["Colmillarr liberado"] = {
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
["Defensor constante"] = {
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
["Vendaval en espiral"] = {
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
["Remolino de fatalidad"] = {
395385,
395386,
395387,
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
["Mamut a la fuga"] = {
395425,
405751,
405752,
405759,
},
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["Formar tempestad"] = {
395433,
395435,
},
["Botas pezpistola"] = {
395436,
},
["Explosión de botas pezpistola"] = {
395438,
},
["Sapos viscosos"] = {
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
["Ráfaga de corriente ascendente"] = {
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
["Encerrar"] = {
395479,
395484,
395485,
395494,
395500,
},
["Vientos implacables"] = {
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
["Adoración indolente"] = {
395505,
395516,
395517,
395518,
395532,
395535,
},
["Proyectil temporal"] = {
395506,
395507,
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
["Devoradora de Tormentas"] = {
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
["[DNT] Cosmetic Missile"] = {
395568,
395569,
395570,
395571,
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
["[DNT] Generic - 10s Fear"] = {
395582,
},
["Indumentaria: Armadura de tela de Gladiador desencadenado"] = {
395583,
},
["Renombre con los Colmillarr de Iskaara"] = {
395584,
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
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["Tiempo de preparación"] = {
395601,
395602,
395603,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["Chirrido de pelotero"] = {
395606,
},
["Arcane Energy [DNT]"] = {
395607,
},
["Cerradura congelada"] = {
395608,
},
["Protegida con llamas"] = {
395610,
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
["Conjuración horripilante"] = {
395639,
395640,
395641,
395642,
395643,
395645,
395649,
},
["Forjado en Escarcha"] = {
395646,
},
["Oleada ígnea"] = {
395647,
},
["Explosión acuosa"] = {
395648,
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
["Prepararse para el combate"] = {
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
["Bramido brutal"] = {
395685,
},
["Brute Energize Aura [DNT]"] = {
395689,
},
["Relámpago imbuido"] = {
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
["Dentellada asustada"] = {
395695,
},
["Trituración de las Islas Dragón"] = {
395696,
},
["Pellejo de escamas lustrosas"] = {
395700,
},
["Arcanocristales surtidos"] = {
395705,
},
["Pellejo denso"] = {
395706,
},
["Ascensión primigenia"] = {
395707,
395783,
},
["Insertar moneda"] = {
395716,
},
["Tierras Sombrías seleccionadas"] = {
395719,
397733,
},
["Colocar juguete 01 T1"] = {
395720,
},
["Juguete - Al aparecer"] = {
395723,
},
["Cañón arcoluz"] = {
395724,
395729,
397885,
},
["Obtener premio - Juguete 01"] = {
395726,
},
["Teletransporte a: Valle de Alterac"] = {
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
["Volver de lo irrevocable"] = {
395739,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Salva de descargas de magma"] = {
395756,
},
["Reforja de arrabio"] = {
395763,
395764,
395765,
},
["Equipamiento de arcoluz"] = {
395770,
},
["Prospectar núcleo rúnico"] = {
395772,
},
["Entrega de peces en hielo"] = {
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
["Tabla de surf tubular"] = {
395789,
},
["Teletransporte a: Bastión Lobo Gélido"] = {
395790,
},
["Tabla de surf nudosa"] = {
395791,
},
["Piedra de hogar de Thrall"] = {
395792,
398099,
},
["¡Robado!"] = {
395794,
395858,
},
["Muerdefrío"] = {
395797,
},
["Channel: Hold Surfboard Overhead (Kid) [DNT]"] = {
395801,
},
["Iniciar elección del jugador"] = {
395806,
419532,
},
["Caperuza de perito avezado"] = {
395807,
},
["Channel: Hold Surfboard On Side [DNT]"] = {
395808,
},
["Cordón de perito avezado"] = {
395809,
},
["Golpe triturahuesos"] = {
395810,
395811,
},
["Guantes de perito avezado"] = {
395813,
},
["Pantalones de perito avezado"] = {
395814,
},
["Sobrehombros de perito avezado"] = {
395815,
},
["Núcleo magmático"] = {
395816,
},
["Barrera de Escarcha"] = {
395817,
395820,
396005,
},
["Ira sin muerte"] = {
395819,
},
["Bendición de Escarcha"] = {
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
["Al interactuar con juguete (límite)"] = {
395825,
},
["Cornada mutiladora"] = {
395827,
},
["Beso de Ohn'ahra"] = {
395830,
},
["Relámpago desgarrador"] = {
395833,
},
["Almófar endurecido de quemasendas"] = {
395839,
},
["Channel: Surfboard On Back [DNT]"] = {
395840,
},
["Cinturón de anillas endurecido de quemasendas"] = {
395844,
},
["Mandiletes endurecidos de quemasendas"] = {
395845,
},
["Musleras endurecidas de quemasendas"] = {
395847,
},
["Pinchos endurecidos de quemasendas"] = {
395851,
},
["Lluvia pétrea"] = {
395854,
395856,
395857,
423912,
423915,
423916,
},
["Latigazo mugriento"] = {
395855,
},
["Alarido mortificador"] = {
395859,
},
["Cinturón acreditado de pionero"] = {
395863,
},
["Capucha acreditada de pionero"] = {
395864,
},
["Guantes acreditados de pionero"] = {
395865,
},
["Create Trigger"] = {
395866,
},
["Leotardos acreditados de pionero"] = {
395867,
},
["Hombreras acreditadas de pionero"] = {
395868,
},
["Soliloquio adormilado"] = {
395872,
},
["Wakeboarding Rope [DNT]"] = {
395876,
},
["[DNT] Spirit of Thunder Ridge Wisp Visual"] = {
395877,
},
["Guanteletes de expedicionario experto"] = {
395879,
},
["Bufas de expedicionario experto"] = {
395880,
},
["Grebas de expedicionario experto"] = {
395881,
},
["Yelmo de expedicionario experto"] = {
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
["Peñón en erupción"] = {
395893,
395894,
395895,
395896,
398067,
},
["Pisotón congelado"] = {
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
["Cuchillada congelante"] = {
395924,
},
["Maldad de la tormenta"] = {
395929,
395930,
},
["Aire despierto"] = {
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
["Escarcha despierta"] = {
395940,
},
["Golpe destrozador"] = {
395942,
},
["Mucosidad agostadora"] = {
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
["Babosa abrasadora"] = {
395948,
},
["Escoria de babosa"] = {
395951,
},
["Tejiendo maná"] = {
395954,
395955,
395956,
395957,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
},
["[DNT] Cancel All Private Conversations"] = {
395966,
},
["Trituradora de acero"] = {
395967,
},
["Taxi Nodes (DNT)"] = {
395968,
},
["Hielo desmoronado"] = {
395969,
395970,
},
["Bendición de cronomántico"] = {
395971,
},
["Acelerón temporal"] = {
395972,
},
["Edge Highlight (Yellow) + Transparency [DNT]"] = {
395973,
},
["Llevando gafas de sol para la nieve"] = {
395978,
},
["[DNT] Kill Credit - Harleen Cued"] = {
395979,
},
["Armamento recalentado"] = {
395982,
},
["Purificando armamentos de la escama"] = {
395983,
},
["Buena sopainspección"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["Armamento de calor virulento"] = {
395989,
},
["Colisión torrencial"] = {
395991,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["Exhibición territorial"] = {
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
["Arrebato de ira"] = {
396018,
},
["Barrera dorada"] = {
396020,
396021,
396029,
},
["Pinchos de magma"] = {
396022,
},
["Rugido incinerador"] = {
396023,
},
["Pincho de magma"] = {
396024,
396025,
396026,
396028,
},
["Fisuras de magma"] = {
396030,
},
["Fisura de magma"] = {
396031,
},
["Falla de llamas superior"] = {
396033,
396094,
396099,
},
["Aura calmante"] = {
396034,
},
["Torbellino de tormenta"] = {
396036,
},
["Explosión en oleada"] = {
396037,
396038,
},
["Capitán flamaescama"] = {
396039,
},
["Defensa de adamantita"] = {
396041,
1227345,
1240833,
},
["Compañeros de nido"] = {
396043,
},
["Ráfaga de granizo"] = {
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
["Cebo de tortuga"] = {
396053,
396095,
},
["Fuego despierto"] = {
396055,
},
["Bandera de la victoria de aniquilador"] = {
396058,
},
["Tótem de enfoque de agua"] = {
396059,
},
["Desactivar tótem de enfoque de agua"] = {
396060,
},
["Tótem de enfoque genérico desactivado"] = {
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
["Unidad de transporte de Kaja'Cola"] = {
396086,
396427,
466391,
471916,
471919,
471954,
},
["Salto feroz"] = {
396089,
396091,
396093,
1267650,
1267754,
1267894,
1269914,
1269915,
1299125,
1299133,
},
["[DNT] Conversation - Avethyra"] = {
396090,
},
["Dispensador de Kaja'Cola"] = {
396096,
396097,
},
["Kaja'Cola: velocidad"] = {
396100,
},
["Kaja'Cola: daño"] = {
396103,
},
["Kaja'Cola: defensa"] = {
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
["Avistamiento de vorquin esquivo"] = {
396118,
},
["Duplicador de SEGURIDAD 76C"] = {
396119,
401312,
},
["[DNT] Generic Sound Squisher - RTC Audio Annihilator"] = {
396120,
},
["Teletransporte a: Grim Batol"] = {
396121,
},
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["Teletransporte a: Ofensiva Nokhud"] = {
396123,
},
["Teletransporte a: La Cámara Azur"] = {
396125,
},
["Teletransporte a: Academia Algeth'ar"] = {
396126,
},
["Teletransporte a: Uldaman: Legado de Tyr"] = {
396127,
},
["Teletransporte a: Neltharus"] = {
396128,
},
["Teletransporte a: Hondonada Frondacuero"] = {
396129,
},
["Teletransporte a: Salas de Infusión"] = {
396130,
},
["Teletransporte a: Templo del Dragón de Jade"] = {
396132,
},
["Raciones autocalentables"] = {
396133,
396404,
},
["Summon Predator (DND)"] = {
396134,
},
["Dispositivo de desvío de plátanos"] = {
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
["Completando una obra maestra"] = {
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
["Piedra cargada por los elementos"] = {
396169,
},
["Recibiendo los rayos del sol"] = {
396170,
},
["Polen imbuido"] = {
396171,
},
["Disimulad, disimulad, malditos"] = {
396172,
396210,
},
["Hueso saturado"] = {
396173,
},
["Arenas de perfección temporal"] = {
396176,
},
["Interruptor de hombre muerto"] = {
396181,
466313,
466520,
},
["Empachado en el Festín Rubí"] = {
396184,
},
["Evocador Aumento"] = {
396186,
462074,
1256942,
},
["Espacio temporal"] = {
396190,
},
["Dilación temporal"] = {
396194,
},
["Mejora de ingeniería"] = {
396199,
},
["[DNT] Ruby Food Check"] = {
396202,
},
["¡Lanzar papeo!"] = {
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
["Tormenta persecutora"] = {
396219,
},
["[DNT] Beaver Stuck Tracker"] = {
396221,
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
["Estandarte de expedicionario"] = {
396255,
396256,
396257,
408319,
409870,
},
["Petromachaque detonante"] = {
396264,
},
["Detonación de petromachaque"] = {
396265,
},
["Sufrimiento mortal"] = {
396266,
},
["Petromachaque mortal"] = {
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
["Indumentaria de Guardaleón"] = {
396309,
},
["[DNT] Trigger Conversation + Ping Summon"] = {
396312,
1256082,
},
["Relámpago de descarga"] = {
396313,
},
["Propagar descomposición"] = {
396314,
},
["Barrera tormentosa"] = {
396315,
},
["Salva de boleadoras"] = {
396316,
},
["Sosteniendo una pelota"] = {
396319,
},
["[DNT] Under Lion's Pride"] = {
396321,
},
["¡Gol!"] = {
396323,
},
["[DNT] Teleport to Outside Titan Facility"] = {
396324,
},
["Entierro de Escarcha"] = {
396326,
396327,
396329,
396331,
396335,
396374,
},
["Pulso sísmico"] = {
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
["Descarga de centinela"] = {
396341,
},
["Dentellada mortal"] = {
396353,
},
["[DNT] Has Turtle Bait"] = {
396354,
},
["Disipación azur"] = {
396356,
396373,
},
["Mejor que a ti"] = {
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
["Tormento gélido"] = {
396366,
},
["Pulverización tóxica"] = {
396367,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["Marca de relámpagos"] = {
396369,
},
["Destrucción glacial"] = {
396370,
399653,
},
["Semillas recogidas"] = {
396371,
},
["Poder convocado"] = {
396375,
},
["[DNT]Root Creature for Seed Bomb"] = {
396378,
},
["Salmón resbaladizo"] = {
396381,
},
["Cebo para bakars"] = {
396383,
396387,
},
["Cristales endurecidos"] = {
396384,
},
["Chorro de magma"] = {
396386,
401342,
401345,
405673,
},
["Colisión glacial"] = {
396388,
},
["Granizada glacial"] = {
396393,
396394,
},
["Rustling Bush (DNT)"] = {
396397,
396433,
396636,
396655,
},
["Ventisca gélida"] = {
396399,
396400,
396401,
},
["[DNT] Scene 07 - Conversation"] = {
396405,
396408,
},
["Golpe de meteoro"] = {
396406,
396439,
396455,
396463,
396552,
396891,
},
["Velocidad resbaladiza"] = {
396407,
},
["Sobrecarga primigenia"] = {
396411,
},
["Dolphins [DNT]"] = {
396413,
},
["Descarga huracanada"] = {
396415,
397109,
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
["Tecnología de deslizamiento"] = {
396437,
},
["[DNT] Test: Area Trigger Print"] = {
396440,
},
["Sombrero de expedicionario enorme"] = {
396443,
396444,
},
["Infractor de espacio personal"] = {
396446,
},
["Voraxian visits a boat [DNT]"] = {
396448,
},
["Flashy Rocks Aura"] = {
396449,
},
["Farol de mariposa"] = {
396450,
},
["[DNT] Butterfly Lantern"] = {
396453,
396456,
396458,
},
["Pulverización cristalizante"] = {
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
["Fuente rejuvenecedora descongelada"] = {
396466,
396472,
},
["Ruptura terránea"] = {
396467,
396474,
396488,
396489,
396495,
396496,
396503,
},
["Brecha en la barrera"] = {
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
["Retales de vendas primordiales"] = {
396481,
},
["Seleccionando bebida"] = {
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
["Lanzamiento de sombrero"] = {
396500,
421669,
},
["Runa perforapiedra"] = {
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
["¡Lanzar lanza!"] = {
396528,
396531,
396838,
396841,
396842,
},
["Cuerdas con trampa electrificada"] = {
396529,
396530,
396535,
396548,
},
["[DNT] Throw Spear!"] = {
396533,
396534,
396843,
},
["¡Baila! ¡Baila hasta morir!"] = {
396539,
},
["Hombros fríos"] = {
396540,
},
["Cables trampa electrificados"] = {
396541,
},
["[DNT] Near Raven Hill Mansion"] = {
396542,
},
["Faltriquera de monedas extraviada"] = {
396543,
},
["Suelo carbonizado"] = {
396544,
},
["Ipko Ghost Transform [DNT]"] = {
396547,
},
["[DNT] Send Event: Play ARTC"] = {
396554,
},
["Estandarte de guerra de vesania"] = {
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
["¡Tirón de cuerda!"] = {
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
["Sorbitos de kafa"] = {
396589,
},
["Teletransporte a: Costa Enjoyada"] = {
396591,
},
["Soñando con Wistera"] = {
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
["Balido histérico"] = {
396605,
},
["Piña chispeante"] = {
396606,
396622,
},
["Talentos de ciudadela: desbloqueo ligado a la cuenta"] = {
396612,
},
["Veneno de piedra"] = {
396614,
1298417,
1298418,
},
["Desgarro de tempestad"] = {
396617,
},
["Tilapia saltarina"] = {
396621,
},
["Polimorfia: silla elegante"] = {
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
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["Buscar en la bolsa de cosas útiles"] = {
396627,
456663,
},
["DNT - Valdrakken Accord - Rank 12 Unlock Quest"] = {
396628,
},
["Dentellada pútrida"] = {
396629,
1244931,
},
["DNT - Valdrakken Accord - Rank 13 Unlock Quest"] = {
396630,
},
["DNT - Valdrakken Accord - Rank 17 Unlock Quest"] = {
396632,
},
["Invocar morrocotudo (cangrejo helado) - Pesca en hielo"] = {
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
["Llamar cornisapitos"] = {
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
["Descargas atronadoras"] = {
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
["Explosión llameante"] = {
396665,
401340,
},
["Mojada, es escurridiza"] = {
396666,
396668,
},
["Sostener muchas cartas de Hearthstone"] = {
396669,
},
["[DNT] Tuskarr Wear Bling Glasses"] = {
396670,
},
["DNT - Valdrakken Accord - Rank 25 Unlock Quest"] = {
396673,
},
["Desgarro de hemorragia"] = {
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
["Arvillo Perdido"] = {
396683,
},
["Tormenta de bichos veloz"] = {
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
["Polimorfia: farol"] = {
396693,
},
["Fire Infusion [DNT]"] = {
396694,
},
["Golpes rompesuelos"] = {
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
["Ofrecer barrica"] = {
396703,
396994,
397736,
397739,
},
["DNT - Valdrakken Accord - Rank 30 Unlock Quest"] = {
396704,
},
["Quest Cleanup"] = {
396705,
},
["[DNT]Volcano Spawn"] = {
396707,
},
["Zarpa glacial"] = {
396708,
},
["[DNT]Random Arcane Effect Trigger Spell"] = {
396711,
},
["Rajacorteza"] = {
396716,
},
["Cosmetic"] = {
396723,
397075,
397492,
398071,
398072,
398073,
429361,
472404,
472405,
472411,
472412,
472413,
472414,
472415,
472418,
472419,
472420,
1215152,
1215638,
1215788,
1215851,
1216115,
1216128,
1216888,
1216889,
1223181,
1223185,
1249175,
},
["Flag Quest [DNT]"] = {
396726,
466227,
466228,
466229,
466230,
},
["Rondador de la cámara"] = {
396728,
396730,
396732,
},
["Caminadores acuáticos de Iskaara"] = {
396729,
},
["Sala del tesoro"] = {
396731,
398173,
408073,
1318775,
},
["[DNT] Waterwalkers - Override Button"] = {
396733,
},
["Embozo tormentoso"] = {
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
["Pellizco doble"] = {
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
["Atisbo de un sueño"] = {
396753,
400736,
},
["Replay Conversation [DNT]"] = {
396754,
},
["Cronomutado"] = {
396757,
415303,
},
["Asiento 1 de la montura de Lanzamiento inverso (CREADOR DE DEMONIOS)"] = {
396761,
},
["Dream Manifest [DNT]"] = {
396763,
},
["Llevando unos caminadores acuáticos"] = {
396764,
},
["Vuelo icariano"] = {
396765,
396772,
},
["Llevando unos planeadores acuáticos"] = {
396766,
},
["Eliminar modificación"] = {
396767,
},
["Escudo sísmico"] = {
396774,
},
["Brutalidad terránea"] = {
396775,
},
["Frasco de renovación potente"] = {
396776,
},
["Kit de extracción de modificaciones"] = {
396777,
},
["Área de purificado rompible (en bucle)"] = {
396778,
},
["Escudo congelado"] = {
396780,
},
["Unidad de transposición plenaria"] = {
396781,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["Persecución gélida"] = {
396786,
396797,
396810,
397088,
397089,
397090,
},
["Resguardo de llamas protector"] = {
396787,
396803,
},
["Helada de ráfagas"] = {
396788,
396789,
396792,
396794,
396795,
},
["Picadura cáustica"] = {
396796,
},
["Foco Arcano"] = {
396799,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
},
["Fuente congelada"] = {
396804,
},
["Rugido estruendoso"] = {
396805,
1271755,
},
["Shape Earth"] = {
396806,
},
["Cornada salvaje"] = {
396807,
},
["Aeropatín Arcano"] = {
396808,
},
["Invisibilidad personal"] = {
396809,
},
["Detonación mística"] = {
396812,
},
["Velocidad vertiginosa"] = {
396813,
},
["Embate congelado"] = {
396814,
396820,
1227501,
1227503,
1227518,
},
["Polimorfia: protocría"] = {
396815,
},
["Mucosidad congelante"] = {
396823,
396828,
396829,
},
["Proyectil invernal"] = {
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
["Lágrima de esencia"] = {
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
["Garras potenciadas por el sha"] = {
396860,
396862,
},
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["Infusión de campanilla cerúlea"] = {
396867,
},
["Reventón de burbuja de agua"] = {
396874,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["Bocavapor"] = {
396879,
},
["[DNT]Water Bubble Reduction"] = {
396880,
},
["Baluarte de vapor"] = {
396881,
396882,
},
["Aniquilación sísmica"] = {
396884,
396888,
},
["Fuego pequeño (cosmético) (mediano)"] = {
396885,
},
["Suppress Transforms [DNT]"] = {
396886,
},
["Teletransportar cadáveres"] = {
396893,
},
["Flame Destabilization"] = {
396894,
},
["Rompiendo armamentos de la escama"] = {
396896,
},
["Armamento frágil"] = {
396897,
},
["Cancel Blocker Aura [DNT]"] = {
396900,
1308845,
},
["Gestor de talentos de ciudadela: desbloqueo ligado a la cuenta"] = {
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
["Vientos Favorables"] = {
396927,
},
["¡Llamar bakar!"] = {
396928,
},
["[DNT] Ping Cecilia - Raven Hill"] = {
396933,
},
["[DNT] Bakar Companion"] = {
396935,
},
["Visual [DNT]"] = {
396939,
404787,
405163,
405889,
406715,
409193,
409393,
409731,
409737,
409753,
409781,
409823,
409827,
410302,
410304,
410348,
410350,
411619,
411951,
411953,
412404,
412511,
413952,
416239,
422249,
422640,
433864,
433868,
454499,
463995,
464229,
470568,
471868,
472381,
472623,
474706,
474708,
1219669,
1223043,
1224016,
1224529,
1224530,
1224549,
1224648,
1226644,
1227354,
1227364,
1227374,
1231321,
1231647,
1232744,
1235124,
1243647,
1256886,
1257050,
1263162,
1265049,
1270642,
1270854,
1270878,
1270891,
1270892,
1285021,
1285023,
1287952,
},
["War Mode: Get Bloody Token [DNT]"] = {
396945,
},
["Bloody Token [DNT]"] = {
396948,
},
["Traguijón"] = {
396959,
},
["Enormous Explorer's Hat [DNT]"] = {
396961,
},
["Escudo repulsor"] = {
396964,
},
["[DNT] In Bounds"] = {
396967,
400398,
},
["Ráfaga disuasoria"] = {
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
["Maestro de caja celeste de evento"] = {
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
["¡Lanzar red!"] = {
397003,
397024,
},
["Despawn Summon [DNT]"] = {
397006,
},
["Lubina rebotadora"] = {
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
["Tormenta de Hielo inestable"] = {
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
["Presión del viento"] = {
397027,
},
["Invocar hiena"] = {
397030,
397031,
465385,
},
["Lanzar comida para hienas"] = {
397032,
397033,
397042,
},
["DNT - Iskaara Tuskarr - Rank 26 Unlock Quest"] = {
397034,
},
["Alineando materia"] = {
397035,
397036,
},
["Lágrima corpórea"] = {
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
["Controlador de vendedor de pedido de fabricación"] = {
397053,
},
["[DNT] Freed the Tuskarr"] = {
397054,
},
["Té rooibos rubí"] = {
397055,
},
["Infusión de cebada ámbar"] = {
397056,
},
["Spawn Ping Backup [DNT]"] = {
397057,
},
["Spell Ping Backup [DNT]"] = {
397058,
},
["Infusión herbácea verde"] = {
397060,
},
["Café negro"] = {
397061,
},
["DNT - Iskaara Tuskarr - Rank 05 Unlock Quest"] = {
397063,
},
["Lanza de hueso de ballena"] = {
397065,
397066,
},
["Infusión ancestral"] = {
397069,
},
["Silbato de cazador"] = {
397071,
},
["Debug (DNT)"] = {
397078,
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
["Agarre de alga"] = {
397093,
397095,
},
["Teletransporte a la Galería Cobalto"] = {
397097,
},
["Teletransporte a la Biblioteca Cobalto"] = {
397098,
},
["Esperando al Joven Belvo"] = {
397101,
},
["Égida del defensor"] = {
397103,
},
["RP Scene Sundered Flame Intro"] = {
397106,
},
["Escena de JR: Saquear la Cámara"] = {
397107,
},
["Barrera de mareas"] = {
397108,
},
["Devastación primigenia"] = {
397112,
},
["[DNT] Teach Taxi Nodes"] = {
397116,
},
["Jarabe tarasek"] = {
397120,
},
["Brebaje alachirrido"] = {
397121,
},
["Fruta exquisita"] = {
397122,
},
["Primal Blizzard [DNT]"] = {
397124,
397127,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["Gravillación"] = {
397128,
},
["[DNT] Boulder Roll"] = {
397136,
},
["Detonación de roca"] = {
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
["Tierra en el ojo"] = {
397161,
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
["Ráfaga de estalagmitas"] = {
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
["Rezongo"] = {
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
["Indumentaria: Ajuar rosado de errante"] = {
397368,
},
["Indumentaria: Ropas rosadas de vagabundo"] = {
397371,
},
["Draft"] = {
397372,
397373,
},
["[DNT] Clear Empower Cooldown"] = {
397374,
},
["El objetivo está frente a mí"] = {
397375,
},
["Entrega de suministros JcJ disponible - Victorias de la Alianza"] = {
397377,
440545,
},
["Entrega de suministros JcJ disponible - Victorias de la Horda"] = {
397378,
440547,
},
["Generic Camera Scene With Text"] = {
397379,
463887,
},
["Sudario de destrucción"] = {
397382,
},
["Sudario destrozado"] = {
397384,
},
["El Salto del Morador"] = {
397388,
},
["[DNT] Penalty Countdown"] = {
397389,
},
["Trueno mortal"] = {
397394,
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
["Spawn FX [DNT]"] = {
397408,
},
["Dead FX [DNT]"] = {
397409,
},
["Indumentaria: Ajuar zanahoria de errante"] = {
397413,
},
["Indumentaria: Ropas zanahoria de vagabundo"] = {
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
["Esencia de Viento"] = {
397421,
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
["Cosmetic - Channel Arcane"] = {
397427,
},
["Esencia de Tierra"] = {
397429,
},
["Esencia de Agua"] = {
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
["Manifestación de aire"] = {
397445,
},
["Manifestación de agua"] = {
397446,
},
["Manifestación de tierra"] = {
397447,
},
["Manifestación de fuego"] = {
397448,
1231013,
},
["[DNT] Eagle Healing Spell"] = {
397449,
397460,
397461,
397469,
},
["[DNT] Knockback"] = {
397451,
449122,
452330,
1222792,
1231114,
1237239,
1289972,
1308204,
},
["[DNT] Clessington Cast Nova"] = {
397452,
},
["Defias Westfall Force Reaction (DNT)"] = {
397453,
},
["Influencia Pirodraco"] = {
397454,
398311,
},
["Chorro de ácido"] = {
397455,
},
["DEPRECATED"] = {
397456,
},
["(DNT) - Generic - Water Walk - No Visual"] = {
397459,
},
["GENERIC - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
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
["Rugido llameante"] = {
397468,
458675,
},
["[DNT] Summon Fire Lt"] = {
397472,
},
["[DNT] Summon Frost Lt"] = {
397473,
},
["[DNT] Abandon"] = {
397481,
416282,
417206,
420651,
435444,
473058,
1265095,
},
["[DNT] Cooldown"] = {
397482,
},
["[DNT] Storm Clickable Small"] = {
397484,
},
["[DNT] Wind Buff Aura"] = {
397485,
},
["Disfrazado"] = {
397488,
1218508,
},
["Entrar en el Bastión Lobo Gélido"] = {
397489,
},
["Cancelar Oscuridad de la Isla Calavera de Dragón"] = {
397490,
},
["Cosmetic - Taking Notes"] = {
397499,
424726,
},
["Trigger Self and Summons 5"] = {
397504,
},
["Cavilación de magma"] = {
397507,
},
["Devastación de magma"] = {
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
["Hendimiento apabullante"] = {
397515,
397534,
408109,
408967,
},
["Escalofrío odioso"] = {
397518,
397519,
397520,
397531,
},
["Serenidad maliciosa"] = {
397525,
400314,
},
["Channel: Fire Missiles 2. [DNT]"] = {
397529,
},
["Channel: Fire Missiles [DNT]"] = {
397530,
},
["Equipo básico"] = {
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
1309983,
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
["Convulsionado"] = {
397705,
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
["Cancelar guardián de Pavethal"] = {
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
["Impacto de trueno"] = {
397740,
399507,
399605,
430013,
430038,
437717,
437719,
437730,
437743,
455094,
462763,
},
["[DNT] Give Kill Credit - TEMP"] = {
397742,
},
["Intensidad épica"] = {
397748,
},
["Intensidad poco común"] = {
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
["Manipulador cargado de tormenta"] = {
397767,
},
["Peñasco resonante"] = {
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
["Golpe de avalancha"] = {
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
["Orden: agresividad"] = {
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
["Entrar en el alijo"] = {
397822,
},
["Salir de la cámara"] = {
397823,
400692,
},
["Corchos descomunales"] = {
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
["Capítulo 1 de las Tierras Azures completado"] = {
397851,
1291047,
},
["Esencia de acero forjado impresionante"] = {
397853,
},
["[DNT] Aerial Buffet"] = {
397854,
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
["[DNT] Zephyr Slam"] = {
397868,
},
["Blocker [DNT]"] = {
397871,
397875,
399743,
411421,
419396,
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
["Onda corrupta"] = {
397878,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["Inundación impetuosa"] = {
397880,
397881,
},
["Visual de llave"] = {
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
["Toque de ruina"] = {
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
["Shortcut Summon (DNT)"] = {
397926,
},
["Cancel Vehicle Shortcut (DNT)"] = {
397929,
},
["Cancel Shortcut Summon (DNT)"] = {
397930,
},
["Tecnoadivinadores"] = {
398013,
414539,
417726,
},
["Gafas de bibelot curiosas"] = {
398014,
417727,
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
["Monitorizar"] = {
398048,
1218374,
1220409,
1237368,
1245208,
1249168,
1261696,
1267035,
1289420,
1293346,
1293450,
1296364,
1296365,
},
["[DNT] - Summon Vehicle Tyr"] = {
398050,
},
["Furbolg wearing Hat [DNT]"] = {
398051,
398053,
},
["Haz perforador"] = {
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
["Mejora de tormenta y llama"] = {
398065,
},
["Mejora de tierra y hielo"] = {
398076,
},
["Poderío de los elementos"] = {
398078,
},
["[DNT] Remove Frostwolf Buffs"] = {
398080,
},
["Fuente de calor apagada"] = {
398083,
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
["Fuente de calor activada"] = {
398090,
},
["Activar aviso"] = {
398091,
},
["Información"] = {
398108,
},
["[DNT] Test Object"] = {
398114,
},
["Acabar hechizo"] = {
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
["Engaste de medallón escalonado - Mejora"] = {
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
["Client Scene"] = {
398147,
398148,
},
["Concentración siniestra"] = {
398151,
},
["Grito de angustia"] = {
398152,
398153,
398154,
1305650,
},
["Forma de fúrbolg Pelaje Invernal"] = {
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
["Rastro Arcano"] = {
398161,
398171,
398172,
398174,
398177,
1303858,
},
["Instruir a Dionaessa"] = {
398167,
},
["Nevadizo"] = {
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
["Destruyendo mota primigenia"] = {
398188,
},
["[DNT]Cleansing Flames Mead Hall"] = {
398190,
398191,
398192,
},
["La voz del maestro"] = {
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
["Incorpóreo."] = {
398205,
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
["Montando en jinete del viento"] = {
398230,
},
["Colocar juguete 01 T2"] = {
398231,
},
["Colocar juguete 01 T3"] = {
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
["Colocar juguete 03 T1"] = {
398245,
},
["Colocar juguete 02 T1"] = {
398246,
},
["[DNT] Fae Sign R Discovered"] = {
398247,
},
["Colocar juguete 02 T2"] = {
398248,
},
["Colocar juguete 02 T3"] = {
398249,
},
["Defensor de los Pelaje Invernal"] = {
398250,
398252,
},
["Machaque furioso de defensor Pelaje Invernal"] = {
398254,
},
["Fabricando"] = {
398268,
1304125,
},
["[DNT] Remove Inert"] = {
398269,
},
["Orientarse hacia el juguete más cercano"] = {
398270,
},
["Golpe de defensor Pelaje Invernal"] = {
398271,
},
["Supremacía del invierno"] = {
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
["Pasos de barlovento"] = {
398280,
398283,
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
["Tótem Pelaje Invernal"] = {
398292,
398322,
},
["Bendición de Pelaje Invernal"] = {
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
["Señor del viento furibundo"] = {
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
["Furia Pelaje Invernal"] = {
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
["[DNT] To Tomb of Tyr"] = {
398330,
},
["Colocar tienda de expedición de la Expedición Dragontina"] = {
398332,
398333,
398334,
},
["Deflagración de tormenta de viento"] = {
398336,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["Lanzar monedas de oro"] = {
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
["Azote de tótem de alivio"] = {
398393,
},
["Carga y cornada"] = {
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
["Zarpa flamígera"] = {
398397,
},
["Zarpa sulfúrea"] = {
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
["Sobrecorregido"] = {
398404,
},
["Fuerza furiosa"] = {
398406,
398410,
},
["[DNT] Dummy"] = {
398407,
413932,
463475,
464205,
464522,
464574,
464576,
464577,
464910,
474677,
1222217,
1223547,
1223548,
1223580,
1233919,
1241049,
1242839,
1245847,
1256678,
1256799,
1264031,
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
["Eclosionar huevo"] = {
398420,
398421,
398646,
398647,
398649,
398650,
398651,
398652,
398653,
398654,
1292805,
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
["[DNT]Shatter Soul"] = {
398433,
398439,
398442,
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
["Zancada Arcana"] = {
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
["Embestida galvánica"] = {
398473,
398474,
398477,
398483,
},
["Llevar farol"] = {
398476,
408660,
},
["Eructo de azufre"] = {
398479,
398487,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["Lanzar juguete 01 T1"] = {
398485,
},
["Presencia arrolladora"] = {
398486,
398511,
398518,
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
["Aguja de magma"] = {
398494,
},
["Aguja de azufre"] = {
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
["Teletransporte al Archivo Azur"] = {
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
["Aura de estrujamiento"] = {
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
["Favor del Monte del Trueno"] = {
398555,
},
["[DNT] Conversation 1"] = {
398556,
},
["Cosmetic - Alpha State 1% (SMART)"] = {
398557,
},
["Malicia conductiva"] = {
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
["Elemental agresivo"] = {
398563,
398566,
398571,
398587,
},
["Dispositivo del juicio final defectuoso"] = {
398572,
},
["Lanzar dispositivo del juicio final"] = {
398573,
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Llevando dispositivo del juicio final"] = {
398576,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["Tromba de resentimiento"] = {
398581,
398582,
398583,
398584,
398586,
},
["Día del juicio"] = {
398585,
},
["Portal al Bosque Canto de Cristal"] = {
398588,
},
["Ecolocalizador"] = {
398593,
},
["Llevando tortuga"] = {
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
["Escoria de Pirosombra"] = {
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
["Romper estasis"] = {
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
["¡Sobresaltado!"] = {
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
["Artimaña explosiva"] = {
398634,
1217869,
1217873,
1217929,
},
["[DnT] destroy amulet"] = {
398638,
},
["[DNT] Clear Tracking Quests"] = {
398640,
417004,
422471,
},
["[DNT] Spawn Onyxia Visual"] = {
398641,
},
["Conseguir nuevo juguete"] = {
398642,
},
["Crear libro"] = {
398645,
},
["Recogiendo sello"] = {
398661,
},
["[DND] Frozen Imbued Vision"] = {
398675,
},
["Puñalada sangrienta"] = {
398677,
},
["Rescue Research [DNT]"] = {
398680,
},
["Yugo del invierno"] = {
398681,
},
["Explosión de humo congelada"] = {
398690,
},
["ImmunePC"] = {
398697,
},
["Update Phases / Zone Auras - Demon Creator - Long Range"] = {
398698,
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
["Armas con ansias de batalla"] = {
398704,
},
["Arma con ansias de batalla"] = {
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
["Interactuar con juguete 01 T1"] = {
398745,
},
["Honor del Guardaleón"] = {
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
["+15 p. en pesca de las Islas Dragón"] = {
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
["Marcar objetivo de estudio"] = {
398775,
},
["Push Actionset [DNT]"] = {
398778,
},
["Corte profundo"] = {
398780,
449584,
449585,
},
["Dragonspawn Glasses [DNT]"] = {
398781,
},
["Cancel All Drakefire Influence (DNT)"] = {
398783,
},
["Campeón de los orcos"] = {
398785,
},
["Embate de las mareas"] = {
398796,
},
["Dar caza"] = {
398800,
398946,
405705,
422655,
422667,
1277375,
},
["[DNT] Inside Northshire Abbey"] = {
398802,
},
["Barrera inflexible"] = {
398815,
398816,
},
["Rostro pintado"] = {
398819,
},
["Boss Is Active [DNT]"] = {
398820,
},
["Boss Is Inactive [DNT]"] = {
398821,
},
["Prueba de marcar objetivo de estudio"] = {
398823,
},
["[DNT] Karranisha Kill Credit"] = {
398824,
},
["[DNT] Raszageth Safe Fall"] = {
398825,
},
["Lanzar pato"] = {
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
["Enfriando"] = {
398845,
},
["[DNT] Ping Rusziona"] = {
398846,
398847,
},
["Triste sorpresa"] = {
398848,
},
["[DNT] Bag of Cactus Apples Visual"] = {
398850,
},
["Comida..."] = {
398851,
},
["Imbuido de elemental"] = {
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
["[Depurar Raszageth] Denergiza un 1% las prisiones titánicas"] = {
398863,
},
["Invocar: protodraco"] = {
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
["Cancelar invocación: protodraco"] = {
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
["Portal al Confín Olvidado"] = {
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
["Golpe extra"] = {
398900,
398959,
},
["[DNT] Kill Credit: Try on Glasses"] = {
398903,
},
["Ganar la primera moneda"] = {
398906,
},
["Llevando gafas de sol con bisutería"] = {
398909,
},
["Disparamagma"] = {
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
["Contemplando la destrucción de Theramore"] = {
398925,
},
["Cancel Viewing Destruction [DNT]"] = {
398926,
},
["Llevando gafas de sol azul oscuro"] = {
398927,
},
["Llevando anteojos deslumbrantes"] = {
398928,
},
["[DNT] Timing Aura"] = {
398929,
398935,
},
["Jaula etérea"] = {
398930,
},
["Creación Arcana"] = {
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
["Ataduras Arcanas"] = {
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
["Teletransporte al Osario Velado"] = {
399008,
},
["Actualizar fases y auras de zona"] = {
399009,
},
["Actualizar fase - Retraso 10 s"] = {
399010,
},
["Ritual naga"] = {
399018,
},
["Red extra - Boca del río"] = {
399019,
},
["Red extra - Colmigrima"] = {
399020,
},
["Red extra - Tyrhold"] = {
399021,
},
["Red extra - Ascenso Ardiente"] = {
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
["Campamento de Carga: Vienteniza"] = {
399032,
},
["Cangrejo al curry de coco"] = {
399034,
},
["Filete de talbuk picante a la brasa"] = {
399035,
},
["Salmón Furia del Sur a la parrilla"] = {
399038,
},
["Festín para los ancestros"] = {
399040,
},
["Brújula perdida"] = {
399041,
},
["Eliminar recetas especiales de aprendizaje de aura - Legado de cocina orca"] = {
399043,
},
["Juguete de mascota - Pez de goma - Lanzar pelota"] = {
399046,
},
["Juguete de mascota - Pelota - Tiene pez de goma"] = {
399048,
},
["Juguete de mascota - Pelota - Cambiar activador de acción"] = {
399049,
},
["[DNT] Seeking Stormling"] = {
399055,
399056,
},
["Concentración indómita"] = {
399057,
},
["In Fishing Hole: Dragonskull Island [DNT]"] = {
399058,
},
["Loc 6 Net 1 Controller Aura [DNT]"] = {
399060,
},
["Agarre de cangrejo"] = {
399066,
436972,
436982,
},
["Furia del señor de las mareas"] = {
399069,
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
["[DNT] Lava Orb Visual"] = {
399078,
408449,
},
["Brecha del molusco"] = {
399079,
399080,
},
["Carga desintoxicante"] = {
399084,
},
["Descarga de lava de las Sombras"] = {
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
["Rastro 1"] = {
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
["Orbe de poder"] = {
399311,
422684,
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
["Invocar diablillo salvaje"] = {
399319,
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
["¡El poder del polen!"] = {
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
["Combo devastador"] = {
399335,
399336,
399343,
},
["Algo oloroso"] = {
399337,
},
["¡Cava!"] = {
399339,
},
["Perspicacia insidiosa"] = {
399342,
},
["Echar el lazo al caracol"] = {
399344,
},
["Maintain Summon - Kalecgos [DNT]"] = {
399345,
399350,
399490,
},
["Lazo de caracoles"] = {
399347,
},
["[DNT]Summon Slime Object"] = {
399348,
},
["[DNT] To Tyrhold"] = {
399351,
},
["Caldo explosivo"] = {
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
["Olfateo profundo"] = {
399500,
},
["Recalibrado atómicamente."] = {
399502,
},
["[DNT] Death Plane P1"] = {
399503,
399506,
399508,
440442,
463732,
},
["Salva gélida"] = {
399504,
},
["[DNT] Mid-quest Clan Removal"] = {
399652,
},
["¡Está todo perdido de pintura!"] = {
399654,
},
["Ola de choque física"] = {
399655,
},
["Salva de lava de las Sombras"] = {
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
["Filete de talbuk a la parrilla"] = {
399661,
},
["Géiser de lava de las Sombras"] = {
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
["Muslitos de zancudo de llanura"] = {
399670,
},
["Jabalí asado"] = {
399671,
},
["Planeador de Morqut"] = {
399675,
},
["Nova de lava de las Sombras"] = {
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
["Rostro pintado elegante"] = {
399705,
},
["[DNT] Conversation - Q0 Accept"] = {
399706,
},
["Armonización con jurahechizos"] = {
399707,
},
["Salamantra imbuida de tormenta"] = {
399708,
},
["Vorágine Arcana"] = {
399719,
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
},
["[DNT] Summon Tank Wing"] = {
399741,
399742,
},
["Invocar cristal de distorsión"] = {
399744,
},
["Distorsionar refuerzos"] = {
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
["Alexstrasza se ha unido"] = {
399760,
},
["¡Salto de caracol!"] = {
399761,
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
["Cesta de pescado"] = {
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
["Ritual de invocallamas"] = {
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
["Medallón de combatiente carmesí"] = {
400026,
},
["Insignia de prontitud de combatiente carmesí"] = {
400027,
},
["Emblema de combatiente carmesí"] = {
400028,
},
["Senegos Goodbye (DNT)"] = {
400047,
},
["Catador de brebaje invernal"] = {
400049,
},
["Zarpazo desgarrador"] = {
400050,
},
["Bee Aggro Ping [DNT]"] = {
400051,
439529,
},
["Explosión disonante"] = {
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
["Polvo de adormecimiento"] = {
400066,
},
["Teleport To Current Target [DNT]"] = {
400070,
1314439,
1314443,
},
["[DNT] Skull Cosmetic Aura"] = {
400072,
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
["Salida diplomática"] = {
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
["Relleno de área de Rastro 1"] = {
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
["Lección de ira"] = {
400106,
400145,
400146,
},
["La diplomacia triunfa - Posibilidad de paz"] = {
400107,
},
["La diplomacia falla - Luchar hasta el final"] = {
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
["Debate diplomático"] = {
400115,
},
["Enfurecimiento elemental"] = {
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
["Paseo por el bosque"] = {
400126,
400129,
},
["Soltar a Myrrit"] = {
400130,
},
["Olfatear"] = {
400131,
411068,
431908,
431909,
431922,
431959,
431961,
431967,
432025,
432482,
432485,
432488,
432516,
432517,
432518,
432523,
432578,
432583,
432612,
432614,
432617,
432618,
432653,
432654,
432657,
432659,
432660,
432666,
432667,
432792,
433227,
433228,
433270,
449473,
1287178,
1295428,
},
["Transportando a Myrrit"] = {
400133,
},
["Triturador de alas"] = {
400135,
400138,
400144,
400159,
400161,
},
["[DNT] Storm Clickable Medium - Water"] = {
400136,
},
["Amigo niffen"] = {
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
["Rebuscar salvaje"] = {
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
["Proyectil de tiempo"] = {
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
["Andando con Rupert"] = {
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
["Espinas de hierro"] = {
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
["De vuelta a las andadas con Rupert"] = {
400242,
401251,
409023,
409079,
409080,
409081,
},
["Arremetida arrasadora"] = {
400254,
},
["ClearAllDebuffs"] = {
400259,
1313638,
},
["Polvo de supresión dracónico"] = {
400270,
400336,
},
["Noche sin luna"] = {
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
["Quemar dolor"] = {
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
["Recoger serpiente acuática"] = {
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
["Huesomerang"] = {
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
["Llegada de Andando con Rupert"] = {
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
["Diapasón de cristal"] = {
400312,
400812,
},
["Bolsa de especias chispeantes"] = {
400319,
400807,
},
["Piedra sísmica amplificada"] = {
400323,
},
["Cangrejo croador esquivo"] = {
400325,
},
["Marcapáginas de cristal resplandeciente"] = {
400327,
400809,
},
["Cuero prístino reforzado"] = {
400328,
400814,
},
["Cerveza orca"] = {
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
["Abrir árbol de rasgos"] = {
400345,
400346,
400365,
400366,
},
["Crear configuración de rasgos"] = {
400347,
413203,
413218,
467301,
1213236,
1224708,
1248638,
1248719,
1248722,
1298481,
},
["Semillas de flor de vida latentes"] = {
400351,
},
["Teleport to Winterspring and kill credit [DNT]"] = {
400352,
},
["Runa disipadora Arcana"] = {
400353,
400811,
},
["Llamar can humeante"] = {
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
["Contestador gnómico"] = {
400359,
400810,
},
["Desaparición de tormentillas"] = {
400361,
},
["Sortija de fuerza amalgamada"] = {
400364,
},
["Prueba de bola de nieve"] = {
400369,
},
["Protección de la piedra"] = {
400372,
400373,
400374,
400375,
400376,
400378,
400443,
},
["Raciones cronológicamente reubicadas"] = {
400379,
},
["Protección de tormenta"] = {
400380,
},
["Desplazador de posición"] = {
400383,
400384,
400419,
400425,
400434,
},
["Hueso de animal afiladísimo"] = {
400388,
},
["[DNT] Raszageth - Corpse Transfer to Earth Platform"] = {
400389,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["Cometa Morqut tradicional"] = {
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
["Explosión caótica"] = {
400407,
400411,
401198,
426171,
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
["Mirada vigilante de Voraxian"] = {
400416,
400423,
405024,
},
["[DNT] Wallclimb VFX"] = {
400418,
},
["[DNT] Growth Area"] = {
400421,
},
["Crecimiento de espíritu"] = {
400422,
},
["Reubicación de posición"] = {
400424,
408285,
},
["Haz infernal"] = {
400430,
400431,
400432,
402547,
404813,
},
["Carreras de jinetes de dragones"] = {
400433,
},
["Wild Scavenging Aura [DNT]"] = {
400437,
},
["Blandir el agua"] = {
400438,
},
["Rebuscar empapado"] = {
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
["Rebuscar ardiente"] = {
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
["Prueba de vehículo de bola de nieve"] = {
400457,
400458,
},
["Furia de los vientos"] = {
400460,
},
["Furia de los titanes"] = {
400462,
},
["Dejar de hacer de observador"] = {
400464,
},
["Encantamiento de cinturón de objetos: amplificador de espacio"] = {
400465,
},
["Bomba de caldo picante"] = {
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
["Tajo destruyepiedras"] = {
400481,
400482,
},
["[NYI] Start With Gold"] = {
400485,
},
["Horno de magma"] = {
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
["Montar en planeador"] = {
400494,
400496,
},
["[DNT] Ride Taxi Drake"] = {
400495,
},
["[DNT] Parachute Delay"] = {
400498,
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
["Calor imposible"] = {
400512,
400514,
404372,
},
["Maintain Summon - Sindragosa [DNT]"] = {
400520,
400521,
400522,
},
["Zancada de los vendavales"] = {
400523,
},
["Anular mapa"] = {
400526,
400527,
},
["Líder de muertes"] = {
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
["Fingir muerte permanente (pequeño charco de sangre oscura, sin animación)"] = {
400557,
442423,
442425,
442426,
},
["¡Zambullida en la cueva!"] = {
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
["¡Zambullida de regreso a la cueva!"] = {
400565,
},
["Autoenraizarse - con retardo"] = {
400566,
410982,
},
["Fuente de calor"] = {
400568,
},
["Event Trigger [DNT]"] = {
400570,
},
["Incense Burner Interacted [DNT]"] = {
400581,
},
["Invocación desenfrenada"] = {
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
["Transform [DNT]"] = {
400593,
431566,
465540,
467096,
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
["Entrar en Rompiendo el suelo"] = {
400637,
},
["Salir de Rompiendo el suelo"] = {
400638,
},
["Acabar Rompiendo el suelo"] = {
400639,
},
["Golpe divisorio"] = {
400641,
408239,
408242,
},
["Succionar piedra de juramento"] = {
400642,
402070,
408768,
408782,
410245,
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
["Lanzamiento de torturador"] = {
400662,
400663,
},
["Jinete de dragones"] = {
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
["Entrar en la cámara"] = {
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
["Crear collar"] = {
400690,
421772,
1270707,
},
["[DNT]Missing Incense Ghost Aura"] = {
400694,
},
["Pez globo a la pimienta"] = {
400695,
400701,
400703,
},
["Afectado por la Pirosombra"] = {
400697,
400753,
},
["Polvo embellecedor polivalente de Griftah"] = {
400698,
463429,
},
["[DNT] VanCleef's Elixir of Speed"] = {
400699,
},
["Cerca de Shaw en los Páramos de Poniente"] = {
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
["Despertar de magma"] = {
400712,
400713,
400714,
},
["Nube de nieve"] = {
400716,
},
["Necesidad de la IA: Atacar a amistoso"] = {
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
["Triturador cohete 9001"] = {
400733,
},
["[DNT] Fire Orb + Rocks Spinning"] = {
400738,
},
["Atrapando caracoles"] = {
400739,
},
["[DNT]Cancel Snail Lasso Override Aura"] = {
400740,
},
["[DNT] WQ Suppression"] = {
400742,
},
["Seguridad de modificación"] = {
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
["Tormenta de botas"] = {
400757,
404851,
404890,
404891,
404892,
404894,
},
["Coger botarang"] = {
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
["[DNT] Conversation Cover"] = {
400778,
400795,
},
["Precisión arterial"] = {
400783,
},
["Keep Funeral Active [DNT]"] = {
400784,
1281585,
},
["Escena 1 de conversación JR de la entrada de Aberrus"] = {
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
["Lanzamiento de la IA: Kalecgos abre un portal"] = {
400794,
},
["Gólem de piedra inacabado"] = {
400797,
400798,
400799,
},
["Portal a la Caverna Zaralek"] = {
400802,
411122,
},
["Zancada inquebrantable"] = {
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
["Lanzamiento cosmético"] = {
400832,
},
["KCtP: Lighting Pyre 3 [DNT]"] = {
400833,
},
["KCtP: Lighting Pyre 4 [DNT]"] = {
400834,
},
["[DNT] Emberthal Scouts Kill Credit"] = {
400837,
},
["Imbuido de peste"] = {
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
["Lava arrolladora"] = {
400848,
400858,
400859,
400860,
428388,
},
["Haz de invocallamas"] = {
400850,
},
["Full [DNT]"] = {
400851,
},
["Expulsar poder"] = {
400852,
400853,
},
["Ayudar a Ebyssian"] = {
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
["Revientaburbujas"] = {
400864,
400878,
400887,
400889,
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
["Maestro de artilugios"] = {
400868,
},
["[NYI] Resurrection Health Increase"] = {
400870,
},
["[DNT] Near Pringly"] = {
400871,
},
["Soltar serpientes acuáticas"] = {
400872,
400873,
},
["[NYI] Potion Cooldown Reduction"] = {
400874,
},
["Resguardo azur"] = {
400875,
},
["[NYI] Offensive Spell Slot"] = {
400880,
},
["[NYI] Utility Spell Slot"] = {
400881,
},
["Lava de las Sombras burbujeante"] = {
400882,
400884,
400886,
},
["Agresión en llamas"] = {
400883,
400936,
},
["[DNT] Living Bomb"] = {
400888,
},
["Tótems de clarividente"] = {
400890,
},
["Vigoroso"] = {
400893,
},
["Levantar burbuja"] = {
400895,
},
["Ascenso de la marea"] = {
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
["Pieza temporal de plata"] = {
400913,
},
["Poción de invisibilidad prestada"] = {
400915,
},
["[DNT] Return To Daycare"] = {
400917,
},
["Perspicacia fortuita"] = {
400919,
},
["Sello del cazatesoros"] = {
400923,
},
["Gladiador sanguinario"] = {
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
["Succionar radiación"] = {
400937,
},
["Death Message [DNT]"] = {
400949,
},
["Aluvión de lava"] = {
400953,
400954,
},
["Rezón de caos zaqali"] = {
400955,
},
["Rezón empalador"] = {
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
["Placas de tinieblas resistentes"] = {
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
["Bestia lunar reluciente"] = {
400976,
},
["Knockdown [DNT]"] = {
400981,
},
["Destruir bastón"] = {
400984,
},
["Energía succionada"] = {
400985,
},
["Blindaje de Aceroinfernal"] = {
400986,
411919,
411920,
411922,
},
["Invocar proyección elemental"] = {
400987,
},
["Rastro emergente"] = {
400991,
400992,
400993,
},
["Abandonar carrera"] = {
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
["Vínculos reparados"] = {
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
["Aluvión de disparos"] = {
401033,
1277571,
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
["Recuperación milagrosa"] = {
401043,
440674,
459151,
},
["Indumentaria: armadura de tormenta de fuego"] = {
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
["Mirada de explorador"] = {
401060,
},
["Boxeador"] = {
401061,
},
["Ping Guardian [DNT]"] = {
401070,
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
["Guardián del agua"] = {
401081,
401082,
401083,
},
["Invocar conejo láser centinela"] = {
401086,
405427,
},
["Resguardo Arcano reflectante"] = {
401090,
401091,
},
["Disolvente para piedras"] = {
401093,
401094,
401196,
},
["Vórtice de Pirosombra"] = {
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
["Escupir lava de las Sombras"] = {
401105,
401106,
401107,
401109,
},
["Carga de fénix"] = {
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
["Invocar a Gran Resbalón"] = {
401118,
1275699,
},
["Lanza de llamas"] = {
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
["[DNT] Snail Mount Speed 1"] = {
401120,
1279235,
},
["[DNT] Summon Enemies Objective 2"] = {
401121,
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
["Bestias corruptas"] = {
401125,
409161,
},
["Traición salvaje"] = {
401126,
},
["Alarido desesperado"] = {
401127,
404520,
404565,
},
["Agarre salvaje"] = {
401128,
},
["Tótem elemental de sombras"] = {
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
["Cambio de forma salvaje"] = {
401133,
405171,
},
["Danza caótica"] = {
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
["Hielo antiguo"] = {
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
["Quédate un rato e inicia la conversación"] = {
401146,
},
["Tierra asfixiante"] = {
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
["Arma de mano izquierda de teniente dracónido bronce"] = {
401157,
},
["Invocar matriz titánica"] = {
401158,
},
["[DNT] Snail Yeah"] = {
401159,
},
["Tromba ponzoñosa"] = {
401161,
401162,
401163,
1273011,
1316807,
1316808,
},
["Escamandante Sarkareth"] = {
401164,
},
["Carrera"] = {
401166,
},
["Rostros familiares"] = {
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
["Marcado por el Vacío"] = {
401179,
401180,
1280015,
1280016,
1280023,
1280024,
1282399,
},
["Corazón de magma de Rashok"] = {
401183,
402314,
426908,
},
["Radiancia fundida"] = {
401186,
409898,
},
["Desbordamiento Fundido"] = {
401187,
},
["Cancel Quaking on Self"] = {
401188,
},
["Evento de Fyrakk: Llanuras de Ohn'ahra"] = {
401189,
401225,
},
["Guardián del Vacío"] = {
401190,
},
["Vórtice de vientocólera"] = {
401191,
401194,
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["Dispensador de bombas de fuego de dragón"] = {
401201,
401208,
408667,
408671,
408675,
408682,
408694,
},
["Caparazón con pinchos"] = {
401209,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["Reflejo de cristal"] = {
401211,
401212,
},
["El vacío entre las estrellas"] = {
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
["Trabuco excesivamente complejo"] = {
401222,
},
["[DNT] Objective 1"] = {
401224,
},
["Llamas aberrantes"] = {
401228,
},
["Vesania de Fyrakk"] = {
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
["Vendimática"] = {
401235,
},
["Resguardo avieso"] = {
401238,
},
["Resguardo de ira ignota"] = {
401239,
},
["Moco dorado"] = {
401240,
},
["Golpe de magma"] = {
401241,
},
["Corrupción palpitante"] = {
401245,
401250,
},
["Oro rezumante"] = {
401246,
},
["no lo sé"] = {
401247,
},
["Ataque titánico"] = {
401248,
410240,
417339,
},
["Conversation: Ch05 Q02 Start [DNT]"] = {
401252,
},
["Estandarte atronador de los Aspectos"] = {
401253,
401262,
},
["Vesania aviesa"] = {
401257,
},
["Cayada pesada"] = {
401258,
408873,
},
["Parada de roca"] = {
401260,
},
["Voluntad terránea"] = {
401261,
},
["Fórmula experimental"] = {
401265,
},
["Aparición de relámpagos"] = {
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
["Estofado de gusanos y tubérculos"] = {
401270,
},
["Presteza de Pelaje Invernal"] = {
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
["Mezcla hedionda"] = {
401281,
},
["Vida temporal erosionada"] = {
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
["¡Liberar!"] = {
401286,
401378,
},
["Llama potenciada"] = {
401287,
401288,
401290,
418216,
},
["Esencia atemporal"] = {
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
["Carnicería Aceroinfernal"] = {
401316,
401318,
401319,
401328,
401331,
401335,
},
["Sabotear balista"] = {
401320,
},
["Revólver de ataque relámpago"] = {
401321,
},
["Cosmético: Salpicadura de pez en el agua"] = {
401323,
},
["Bengala en eco"] = {
401324,
},
["Eclosionar viperinas"] = {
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
["Flema maldita"] = {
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
["Mochila de dragón experimental"] = {
401367,
401375,
},
["Acompañar al equipo dragontino"] = {
401369,
401371,
401372,
},
["Garras profundas"] = {
401370,
},
["Piñones tostados"] = {
401376,
},
["Balista de fuego"] = {
401379,
},
["Foco llameante"] = {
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
["Recipiente de sombra abrasadora"] = {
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
["Poza de arena fulminante"] = {
401425,
401794,
412944,
418420,
},
["Ocultar jugador"] = {
401426,
},
["Pirosombra voraz"] = {
401428,
},
["[DNT]Conduit Energy WS Check"] = {
401439,
},
["Kill Credit: Djaradin Supplies [DNT]"] = {
401442,
},
["¡Cargado al máximo!"] = {
401444,
},
["Salud de pilón - Menor"] = {
401446,
},
["Aura de tiempo de centinela obsidiana"] = {
401453,
},
["Torreta centinela de obsidiana"] = {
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
["Labores de bombero"] = {
401461,
406809,
},
["Contraataque rápido"] = {
401464,
},
["Vuelo aullante"] = {
401468,
401469,
},
["Paseo energizado"] = {
401477,
},
["Salud de pilón - Mayor"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["Red atrapacaracoles"] = {
401485,
401486,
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
["Bomba agostadora"] = {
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
["Fisuras de Pirosombra"] = {
401510,
404431,
408743,
409223,
},
["Orbe cromático de luz trémula"] = {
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
["Reemplazar en pie con sueño"] = {
401535,
},
["Cohete totalmente seguro"] = {
401537,
401538,
401564,
407854,
408778,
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
["Restaurar joya Hakkari"] = {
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
["Contador de muertes de criatura"] = {
401569,
},
["Contador de muertes de controlador"] = {
401571,
},
["Aroma de Fangoapestoso"] = {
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
["Reemplázame"] = {
401626,
},
["Volumen de investigación"] = {
401637,
401782,
401783,
401784,
401786,
},
["Llaves del girocóptero"] = {
401654,
},
["Trampas temporales"] = {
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
["Blandón de la Locura."] = {
401672,
401692,
},
["Giro completo"] = {
401677,
1256058,
},
["Piedra esculpida por el viento"] = {
401678,
403071,
},
["¡Desintegrado!"] = {
401718,
401801,
},
["Rendido a la locura"] = {
401721,
},
["Glifo de la guja elegida"] = {
401756,
408277,
},
["Guja elegida"] = {
401758,
},
["Armamento arrojado"] = {
401772,
},
["Glifo del armamento arrojado"] = {
401773,
408273,
},
["Desaparición de creador de demonios"] = {
401781,
},
["Flotar hacia arriba"] = {
401795,
1293119,
},
["Aterrizaje suave"] = {
401799,
465117,
465118,
467053,
1266289,
},
["Sombra corruptora"] = {
401809,
401854,
406441,
406729,
407112,
},
["Oleada resplandeciente"] = {
401810,
401811,
401819,
401822,
403047,
},
["Escudo volcánico"] = {
401858,
401866,
401867,
402066,
},
["Roca destrozada"] = {
401873,
401883,
},
["Blindaje de acero acoplable"] = {
401887,
},
["Garras de terror"] = {
401898,
404743,
404744,
406597,
406601,
},
["Como un engranaje"] = {
401909,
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
["Abrasado"] = {
402052,
402053,
},
["Mejora de hechizo"] = {
402060,
},
["Investigación vengativa"] = {
402061,
},
["Orden: protección"] = {
402086,
402088,
402089,
402095,
},
["Área descubierta"] = {
402110,
},
["Fisura replicante"] = {
402115,
402116,
402117,
402127,
403272,
403288,
411369,
},
["Morrión Gurubashi"] = {
402118,
},
["Tierra colapsada"] = {
402120,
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
["Experimento oleoso"] = {
402153,
},
["Ornato Gurubashi"] = {
402155,
},
["Calentadores rituales"] = {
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
407068,
407069,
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
["Babosa emergente"] = {
402209,
402212,
402214,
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
["Fragmento Aceroinfernal"] = {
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
["¡Defiéndete!"] = {
402482,
},
["Nueva oleada"] = {
402504,
402530,
},
["Reclamar la victoria"] = {
402509,
},
["[DNT] The Remains of Tyr - Ping Aggro"] = {
402535,
},
["Llevando una cartacol"] = {
402557,
},
["[DNT] - Exit Scenario on Delay"] = {
402559,
},
["An'shuul, el Errante Cósmico"] = {
402574,
402583,
},
["Aro energizado"] = {
402584,
402595,
},
["Ofrecer joyas Hakkari azules"] = {
402586,
},
["[DNT] Cancel Snail Mail"] = {
402587,
},
["Ofrecer joyas Hakkari amarillas"] = {
402588,
},
["Ofrecer joyas Hakkari verdes"] = {
402590,
},
["Ofrecer joyas Hakkari rojas"] = {
402591,
},
["(DNT) Play Scene"] = {
402593,
},
["Cordón de cabezas marchitas"] = {
402615,
},
["Vial de esencia vinculada a esporas"] = {
402636,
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
["Llamas abrasadoras del odio"] = {
402727,
402734,
},
["Golpes incineradores"] = {
402748,
},
["Derretir"] = {
402759,
},
["Represalia brutal"] = {
402766,
402767,
},
["Destrozo de eón"] = {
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
["Tejido de parálisis"] = {
402769,
},
["Chillido horripilante"] = {
402772,
},
["Ataques demenciados"] = {
402775,
402776,
},
["Golpes explosivos"] = {
402787,
402797,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["Púa rompedora"] = {
402800,
402805,
402807,
},
["Energía corrosiva"] = {
402812,
402815,
},
["Piedramar ígnea"] = {
402813,
},
["Explosión volcánica"] = {
402831,
465097,
465225,
465229,
465234,
},
["Desbloqueo de tareas de enviado de la Expedición Dragontina"] = {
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
["Buscar el Vacío"] = {
402883,
},
["Avivar el fuego"] = {
402887,
402909,
402966,
},
["Agitación tórrida"] = {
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
["Efecto de desaparición de objeto del juego"] = {
402892,
469129,
470621,
},
["Marea de inundación ígnea"] = {
402894,
},
["Teletransportarse fuera de la cámara"] = {
402895,
},
["Marea baja ígnea"] = {
402896,
},
["Furia ígnea"] = {
402897,
},
["Marea de reflujo ígneo"] = {
402898,
},
["Marea alta ígnea"] = {
402903,
},
["Causa del honrado"] = {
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
["Piedra imbuida de tormenta"] = {
402928,
403087,
},
["Piedra de trueno resonante"] = {
402929,
403094,
},
["Piedra rozada por las llamas"] = {
402930,
403225,
},
["Piedra de magma furioso"] = {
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
["Piedra de tierra indómita"] = {
402935,
403336,
},
["Piedra obsidiana brillante"] = {
402936,
404941,
},
["Piedra de hierro reluciente"] = {
402938,
403376,
405001,
},
["Piedra de agua de diluvio"] = {
402939,
403381,
},
["Piedra de hielo congelante"] = {
402940,
403391,
},
["Piedra de escarcha fría"] = {
402941,
403392,
403393,
405273,
},
["Piedra de vapor humeante"] = {
402942,
403408,
405118,
},
["Piedra de maná chispeante"] = {
402943,
403503,
},
["Piedra de mojo arremolinado"] = {
402944,
403519,
403523,
},
["Piedra Arcana zumbante"] = {
402947,
405206,
405209,
},
["Piedra de música armónica"] = {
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
["Piedra pastel oscurecida"] = {
402955,
405257,
},
["Piedra de sangre de deseo"] = {
402957,
404911,
405272,
},
["Piedra crepuscular profética"] = {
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
["Olla zaqali"] = {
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
["Huevos rellenos de malicia"] = {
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
["Cruzada Ardiente"] = {
403026,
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
["Lanza imbuida"] = {
403048,
403051,
403056,
},
["¡Brynnsahce ayuda!"] = {
403050,
403053,
403060,
403062,
407263,
},
["[DNT] Listening to Conversation"] = {
403052,
},
["Sucumbir a la corrupción"] = {
403057,
407048,
409453,
},
["Detonación final"] = {
403061,
},
["Preparado para la batalla"] = {
403063,
405552,
405707,
406511,
406720,
407700,
409251,
409984,
410006,
410677,
414169,
420989,
423326,
423328,
423386,
427238,
427241,
427242,
429853,
429854,
430872,
431589,
437151,
464099,
464110,
1216470,
1216472,
1216873,
1217335,
1217792,
1224727,
1234834,
1241649,
1241654,
1241655,
},
["Package Dropped - Kill Credit"] = {
403065,
},
["Forma de dragón de Ebyssian"] = {
403068,
},
["Mecarrana dorada"] = {
403072,
},
["Burbuja frágil"] = {
403077,
},
["Martillo de infusión"] = {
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
["Freno aéreo"] = {
403092,
403216,
403596,
},
["Recuperación aérea"] = {
403093,
},
["Poza de magma"] = {
403103,
403105,
409878,
411701,
411707,
462984,
462985,
},
["Despawn Clones [DNT]"] = {
403104,
423101,
},
["Residuo de eón"] = {
403106,
403255,
403486,
},
["Destrucción de magma"] = {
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
["Invocar argalí dorado esquivo"] = {
403121,
},
["Invocar pelámbar enloquecido esquivo"] = {
403122,
},
["Invocar argalí esquivo"] = {
403123,
},
["[DNT] Test Sound Infinite Dragon Bolt"] = {
403124,
405018,
405019,
},
["Invocar argalí anciano esquivo"] = {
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
["Cubo del caracol"] = {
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
["Zánganos de expulsión"] = {
403201,
},
["Tajo de llamas"] = {
403203,
1296921,
},
["Transform - Invisible [DNT] TO DEPRECATE"] = {
403204,
},
["Lava invasora"] = {
403206,
403229,
},
["Armonizaciones dracónicas"] = {
403208,
},
["Núcleo de erosión"] = {
403210,
},
["[DNT] Currency - DISABLED"] = {
403211,
},
["Moneda extra"] = {
403220,
},
["[DNT] Remove Guest of Honor & Booterang & Fade Back"] = {
403226,
},
["[DNT] Transition to Feast Self"] = {
403227,
},
["Canalizar energía desconocida"] = {
403234,
403236,
403237,
403238,
},
["Potenciado con lava"] = {
403235,
},
["Abandon [DNT]"] = {
403242,
1232271,
1257083,
1284467,
1301773,
},
["Caja de herramientas autómata volátil"] = {
403243,
},
["Descarga de residuos"] = {
403259,
417480,
},
["Cristal plano"] = {
403260,
403261,
403262,
403263,
},
["Armonización negra"] = {
403264,
403295,
},
["Armonización bronce"] = {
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
["Transición de gesta - 1 - Teletransporte"] = {
403280,
},
["[DNT] Summon Stone"] = {
403281,
},
["Cargando un pedrusco"] = {
403282,
406609,
407983,
408279,
409394,
433678,
433702,
433703,
433704,
433705,
433706,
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
["Restaurar blasón de vástago"] = {
403297,
},
["Canje de vales"] = {
403298,
},
["Magma entrópico"] = {
403311,
},
["Restaurar blasón de Pirosombra de draco"] = {
403313,
},
["Restaurar blasón de Pirosombra de vermis"] = {
403315,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["Restaurar blasón de Pirosombra de Aspecto"] = {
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
["Escena 2 de conversación JR de la entrada de Aberrus"] = {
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
["[DNT] Despawn Clones"] = {
403354,
418822,
},
["Garras de Vacío"] = {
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
["Llamamiento al caos de Neltharion"] = {
403366,
},
["Llamamiento a la dominancia de Neltharion"] = {
403368,
},
["Dragon transform swirly, blue [DNT]"] = {
403370,
},
["[DNT] Update Phases and Despawn Clones"] = {
403375,
},
["Llamamiento a la dominancia"] = {
403380,
408485,
},
["Llamamiento al sufrimiento de Neltharion"] = {
403385,
},
["Llamamiento al sufrimiento"] = {
403386,
408469,
},
["Vendas, vendas, vendas"] = {
403390,
},
["[DNT] Get Flower"] = {
403394,
},
["Paliza de Ariok"] = {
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
["¡Base!"] = {
403402,
403410,
411805,
},
["Teletransporte desperdigado"] = {
403406,
},
["Escena 3 de conversación JR de la entrada de Aberrus"] = {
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
["Fango experimental"] = {
403449,
403682,
},
["Cotillear"] = {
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
["Cristales de huida"] = {
403455,
403457,
403458,
404194,
411793,
412522,
},
["Vacío aglomerado"] = {
403459,
403499,
403559,
409403,
},
["Bendición forjada por la Luz"] = {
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
["Pulverizador primordial"] = {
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
["Perspicacia de Nasz'uro"] = {
403477,
403500,
403508,
405061,
405065,
411298,
},
["Maestría de olfato de Pelimiel"] = {
403482,
403485,
},
["Elementium inestable"] = {
403483,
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
["Fervor del zelote"] = {
403509,
403512,
},
["Eternidad asoladora"] = {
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
["Tarjeta perforada centelleante"] = {
403541,
},
["Siphon [DNT]"] = {
403544,
406458,
},
["Llama anciana"] = {
403545,
408821,
},
["Dragonira, el Reposo de Tarecgosa"] = {
403552,
},
["Reposo azur"] = {
403553,
},
["Iniciar ritual"] = {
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
},
["Maintain Summon: Emberthal [DNT]"] = {
403557,
407448,
},
["Aura: Emberthal in Trigger [DNT]"] = {
403558,
},
["Llevar piedra rúnica"] = {
403563,
},
["Elementales de centella"] = {
403565,
},
["Piroliberación"] = {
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
["Cierre completo"] = {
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
["Esputo ígneo"] = {
403593,
},
["Traje de noble"] = {
403599,
},
["Explosión Azur"] = {
403601,
403602,
},
["Disfraz de corsario"] = {
403606,
},
["Disfraz de aventurero"] = {
403609,
},
["Glifos parlantes"] = {
403610,
},
["Disfraz de ninja"] = {
403611,
},
["Preparar caldera de ampollas dracónica"] = {
403613,
406000,
406001,
},
["Disfraz de manitas"] = {
403614,
},
["Invocar Azshara de relojería"] = {
403615,
403635,
},
["Agenda de construcción: Caldera de ampollas dracónica"] = {
403616,
},
["Magia de las Sombras de sorbealmas"] = {
403620,
403624,
},
["Disfraz de vanguardia"] = {
403621,
},
["Disfraz de superviviente"] = {
403622,
},
["Disfraz de segador"] = {
403627,
},
["Aliento de los eones"] = {
403631,
403755,
403758,
409632,
409990,
442204,
},
["Disfraz de portador de la peste"] = {
403633,
},
["Magia espiritual de sorbealmas"] = {
403637,
},
["Magia de ferocidad de sorbealmas"] = {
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
["Idioma: Pelaje Invernal"] = {
403660,
404600,
},
["Conocimiento: Pelaje Invernal"] = {
403661,
},
["[DNT] Cancel Heritage Ceremony"] = {
403663,
},
["Pisotón sobrecogedor"] = {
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
["Concha de tierra"] = {
403681,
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
["Tromba de acometida"] = {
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
["La Reina Escarlata"] = {
403711,
403712,
},
["Presentamos"] = {
403714,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
