local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Flagelo agitado"] = {
1298789,
},
["Pergamino de teletransporte de Ruma"] = {
1298793,
1299297,
},
["Reposicionar colas tanque"] = {
1298804,
},
["Trituraalmas corroído"] = {
1298808,
},
["Toxina inestable"] = {
1298812,
},
["Carga de Falange"] = {
1298834,
1298842,
1298973,
1300466,
},
["[DNT] Scan For Item"] = {
1298844,
1298857,
1299178,
},
["Erupción corrompida"] = {
1298859,
1298860,
},
["Bendición de Tok'Jara"] = {
1298863,
},
["[DNT] 12.0.5 Event - Prop Hunt - Game Over - End Score"] = {
1298864,
},
["[DNT] Energy Init"] = {
1298890,
1311545,
},
["[DNT] Energy Drain"] = {
1298892,
},
["[DNT] Energy Full Restore"] = {
1298893,
},
["[DNT] Vine Grip Gradual Slow Aura"] = {
1298895,
},
["[DNT]Brawler - Periodic For RP Swing"] = {
1298897,
1298898,
},
["Embates brutales"] = {
1298900,
1298901,
},
["Prueba de maestría"] = {
1298902,
},
["Prueba de robustez"] = {
1298903,
},
["Persuadir para salir"] = {
1298904,
},
["[DNT] Delete Item"] = {
1298918,
},
["Pedrero"] = {
1298926,
},
["Cascabeleo sincrónico"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["Dundunado"] = {
1298943,
1299019,
},
["Guadaña de cola"] = {
1298949,
},
["Dundunación"] = {
1298950,
},
["Shellman 195"] = {
1298954,
},
["Convenciendo a Rommath"] = {
1298960,
1298966,
1298977,
1298979,
1298980,
1298981,
},
["[DNT] Corruption Source"] = {
1298961,
},
["[DNT] Corruption Cancellation - 5 yd"] = {
1298964,
},
["[dnt] Block - Scan For Item"] = {
1298969,
},
["Runa brincosaltos"] = {
1298970,
1302209,
},
["12.1 Delves - HexTrolls01 - V04 - Springstep Rune: Delayed Trigger [Feather Fall]"] = {
1298975,
},
["12.1 Delves - HexTrolls01 - V04 - Rune: Spell Visual"] = {
1298982,
},
["12.1 Delves - HexTrolls01 - V04 - Rune: Interact [event]"] = {
1298983,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Rune: Interact, Missile"] = {
1298986,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Rune: Summon"] = {
1298987,
},
["Endurecer protocolos"] = {
1298989,
},
["Collar de injerto sombrío reconvertido"] = {
1298992,
1298993,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Interact [event]"] = {
1299006,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Spell Visual"] = {
1299007,
},
["[DNT] Elena Test Spell"] = {
1299012,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Summon"] = {
1299028,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Interact, Missile"] = {
1299029,
},
["Base de trofeos de cazapresa"] = {
1299034,
},
["Célebre déjenmelo a mí: Azta'rec"] = {
1299041,
1299681,
},
["Baluarte de Ula'tek"] = {
1299043,
},
["Recoger a Pepe"] = {
1299046,
},
["Cascabeleo mortal"] = {
1299053,
1299080,
},
["Chorro arqueado"] = {
1299073,
1299074,
},
["Colisión caótica"] = {
1299077,
1299078,
1299079,
},
["Puño arcano"] = {
1299087,
},
["Venolmillo vibrante"] = {
1299089,
},
["[DNT] Ancient Foe Slain Toast"] = {
1299102,
},
["[DNT] Medium Event Completed Toast"] = {
1299103,
},
["[DNT] Major Event Completed Toast"] = {
1299104,
},
["[DNT] Active Participant Check - Test"] = {
1299109,
},
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["Recoger habitación de la granja de Páramos de Poniente otoñal"] = {
1299150,
},
["Recoger habitación de la granja de Páramos de Poniente primaveral"] = {
1299151,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["Veneno sincronizado"] = {
1299154,
1299155,
1299189,
1299998,
1299999,
},
["Objetivo de llama purificadora"] = {
1299183,
1299198,
1299229,
1299231,
},
["Fragmentar mente"] = {
1299190,
1299191,
1299192,
},
["¡Mata por mí!"] = {
1299193,
1299217,
},
["Embate con cascabel"] = {
1299206,
},
["Decoración de Pepe"] = {
1299212,
},
["[DNT] Summon Treasure Dundun [N]"] = {
1299215,
},
["[DNT] Summon Treasure Dundun [E]"] = {
1299218,
},
["[DNT] Summon Treasure Dundun [S]"] = {
1299219,
},
["[DNT] Summon Treasure Dundun [W]"] = {
1299221,
},
["Tifón iracundo"] = {
1299234,
1299240,
1299244,
},
["Presencia indomable"] = {
1299251,
1299252,
},
["[DNT] Abundance - Impact Only"] = {
1299253,
},
["Abundancia - Devolver misil"] = {
1299254,
},
["Venenek'zali"] = {
1299255,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["Recoger habitación de la cocina de Ventormenta"] = {
1299265,
},
["Guillotina macabra"] = {
1299266,
1299267,
1299296,
1299390,
1299392,
1299410,
1307652,
},
["[DNT] Defenders Bark"] = {
1299278,
},
["[DNT] Corruption Cancellation - 7 yd"] = {
1299279,
},
["[DNT] Corruption Cancellation - 10 yd"] = {
1299280,
},
["Ejecución macabra"] = {
1299301,
},
["Visual Q2"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["Balacera arcana"] = {
1299307,
1299308,
1299309,
1299310,
},
["Muestra de Solsticio de Verano"] = {
1299311,
1299912,
1299928,
},
["[DNT] Cleansing Progress in Scenario"] = {
1299312,
},
["Ver puertas de lanzas"] = {
1299319,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: End Second Taxi"] = {
1299320,
},
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor/Gauntlet: Firenado"] = {
1299324,
},
["Colocar pelota"] = {
1299336,
},
["Patear pelota"] = {
1299338,
},
["Gol"] = {
1299355,
1299362,
},
["Tabardo de la Alianza temporal"] = {
1299384,
},
["Tabardo de la Horda temporal"] = {
1299385,
},
["Invocar tesoro en abundancia"] = {
1299386,
1299387,
1299388,
},
["Colmillo de cobra"] = {
1299389,
},
["Llevar báculo"] = {
1299394,
},
["Susurro de la muerte"] = {
1299401,
},
["Oleada astral"] = {
1299406,
},
["Corte de cobra"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["Recoger antorcha de rotación de Griftah"] = {
1299420,
},
["Recoger plataforma de transporte veloluz"] = {
1299424,
},
["Recoger estandarte de guerra de soldado luminante"] = {
1299426,
},
["Recoger barricada dorada de defensor luminante"] = {
1299429,
},
["Reparar resguardo"] = {
1299442,
},
["[DNT] Val - Ch2Q03 - Turn in Cosmetic Phase"] = {
1299450,
},
["[DNT]Amani Ghost Stalker Spawner Left"] = {
1299451,
1299452,
1299454,
},
["[DNT] Generic Timer (1 min)"] = {
1299453,
},
["[DNT]Amani Ghost Stalker Spawner Right"] = {
1299455,
1299456,
1299460,
},
["Atadura vinculada al entramado"] = {
1299457,
1299458,
1299543,
},
["Contador de sombrillas"] = {
1299459,
},
["Efluvio corrosivo"] = {
1299462,
1299463,
1303373,
},
["Angustia necrótica"] = {
1299466,
1299467,
},
["Controlador de fase"] = {
1299471,
},
["El jefe recupera vida entre fases"] = {
1299472,
},
["Fase del jefe sin vida"] = {
1299473,
},
["[DNT] Knock Backwards (movement force) [no visual]"] = {
1299474,
},
["[DNT] Over the Net!"] = {
1299475,
},
["AI Brains - Talk, Question, Yes, No [SITTING GROUND] - Pt 01 - Breakable [DNT]"] = {
1299476,
},
["Afijos de criaturas"] = {
1299478,
},
["(DNT) World Quests and Events"] = {
1299480,
1299482,
1299487,
1299489,
},
["(DNT) Rares and Elites"] = {
1299481,
1299483,
1299488,
1299490,
},
["Dominación de materia oscura"] = {
1299496,
1299497,
1299498,
},
["Simulación del Omnium Caminante del Sol"] = {
1299503,
1300727,
},
["Arsenal: Armamentos templeluz"] = {
1299505,
},
["Sentencia ancestral"] = {
1299506,
},
["Fungulino"] = {
1299508,
},
["Supremacía"] = {
1299509,
},
["Faro de hoguera veloluz"] = {
1299513,
1299514,
},
["Faro de regreso veloluz"] = {
1299515,
1299516,
1299517,
1300188,
1300189,
},
["Lector de runas veloluz"] = {
1299518,
},
["Matriz de adivinación de tecnomante"] = {
1299519,
},
["Esencia de Jan'alai"] = {
1299523,
},
["Corazón ponzoñoso"] = {
1299526,
1318312,
},
["[DNT] Queue for Cursed Keepsake"] = {
1299529,
1308061,
1308075,
1308114,
1308261,
1308276,
},
["Inframoneda abundante"] = {
1299537,
},
["Armadura de hielo"] = {
1299546,
},
["EXP de compañero abundante"] = {
1299553,
},
["Decoración abundante"] = {
1299554,
},
["Suministros abundantes"] = {
1299555,
},
["Asalto distorsivo"] = {
1299567,
1299568,
},
["Gasto vital"] = {
1299572,
},
["Tierras y aguas malditas"] = {
1299580,
},
["Ataques escalonados"] = {
1299593,
},
["[DNT] Kite Ping"] = {
1299599,
},
["Mensaje"] = {
1299603,
1299649,
1299652,
1299653,
1299654,
1299655,
},
["Venenos acumulados"] = {
1299617,
1299618,
1299619,
},
["Recoger consola de los templeluz de gran artificiero"] = {
1299662,
},
["Recoger rompedor de asedio templeluz sin energía"] = {
1299665,
},
["El Abrevadero"] = {
1299690,
},
["Liberar espíritu amani"] = {
1299704,
1299706,
1299708,
1299709,
1299712,
1299747,
1299748,
},
["Recoger vela de adoración amani"] = {
1299718,
},
["Recoger velas de ritual amani"] = {
1299720,
},
["Simulador de descifrado de datos"] = {
1299723,
},
["Ola de sanación superior"] = {
1299745,
},
["Azote espiritual"] = {
1299749,
},
["Maldición de enrollaalmas"] = {
1299750,
1300238,
1303159,
1310021,
},
["¡Fuerza!"] = {
1299751,
},
["[DNT]Morzahi Checker"] = {
1299752,
},
["[DNT]Morzahi Intro"] = {
1299753,
},
["[DNT]Spirits Exit"] = {
1299755,
},
["Incubación tóxica"] = {
1299757,
1299758,
1299759,
1299760,
1299761,
1299762,
1299763,
1299919,
1300011,
1311646,
1314845,
1314846,
},
["Favor de la madre"] = {
1299764,
},
["[DNT] Boss Delay"] = {
1299770,
1300377,
},
["[DNT] Return to Razorwind"] = {
1299771,
},
["12.1 Delves - All - Ula'tek Poison Pools: Aerial Conditioning"] = {
1299772,
},
["Teletransportar de regreso desde Recuerdo Maldito"] = {
1299774,
},
["Nubes tóxicas"] = {
1299777,
},
["Desenfreno osuno"] = {
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
},
["Ruptura de veneno"] = {
1299838,
},
["[DNT] Fireball Puddle Impact, Small"] = {
1299857,
},
["Vórtice de chispas"] = {
1299860,
1310690,
},
["[DNT] Water Splash"] = {
1299864,
},
["[DNT] Player Wave Tracker Hack"] = {
1299868,
},
["Veneno tortollano"] = {
1299878,
1299892,
1299895,
},
["Quest Accept - Update Phase Shift if NOT in Tokka's Landing [DNT]"] = {
1299889,
},
["Quest Accept - Update Phase Shift if NOT in The Forum [DNT]"] = {
1299894,
},
["Arrojar disco"] = {
1299903,
},
["Erupción nula"] = {
1299905,
1299913,
},
["Ilusión: Flor de sol de verano"] = {
1299923,
},
["Fel Secrets: Devourer Spec Chosen"] = {
1299931,
},
["Agresión vindicativa"] = {
1299940,
1300326,
},
["Inundación tóxica"] = {
1299960,
1299967,
1300126,
1300131,
1300137,
1300142,
1309275,
1309277,
1309279,
},
["Colmicielo de topacio"] = {
1299961,
},
["Colmicielo de lomo violeta"] = {
1299963,
},
["Colmicielo esmeralda"] = {
1299965,
},
["Bofetada venenosa"] = {
1299966,
},
["Núcleo ardiente"] = {
1299975,
},
["Sumersión de cabeza de Ula'tek"] = {
1299977,
},
["Espiral inmortal"] = {
1299988,
1300514,
1300521,
1300524,
1300976,
1301030,
1303157,
1308227,
1308239,
1308240,
1308241,
1308242,
1308243,
1308244,
1308248,
1308249,
1310020,
},
["Cosmetic - UseStanding Breakable (Holy)"] = {
1300007,
},
["Palabra de poder: escudo (Visión expansiva)"] = {
1300008,
},
["Escudo del Vacío (Visión expansiva)"] = {
1300009,
},
["Alcohol sin alcohol"] = {
1300021,
},
["Bilis reptante"] = {
1300036,
1300090,
1300251,
1300252,
1300253,
1300254,
1300255,
1300256,
1300257,
1300258,
},
["Invocar a Gal'fon"] = {
1300041,
},
["Vigilancia de Gal'fon"] = {
1300042,
1300159,
},
["Recoger barricada maruukai ancha"] = {
1300051,
},
["Invocar a Let'aka"] = {
1300056,
},
["Calidez de la presencia de Let'aka"] = {
1300057,
1300160,
},
["Pergamino de Aliento profundo"] = {
1300058,
},
["Basiliscos de Ula'tek"] = {
1300061,
},
["Gambito en la' sombras"] = {
1300064,
1300067,
1300078,
1300079,
1304638,
1304837,
},
["<DNT> Eligible for Storytime"] = {
1300066,
},
["Pergamino del pez vela"] = {
1300069,
},
["[DNT] Pathway Tile - Area Trigger"] = {
1300072,
},
["[DNT] Tile Activate"] = {
1300074,
},
["[DNT] Create Area Trigger - Cancel Nearby Player Baraat Guardian"] = {
1300077,
},
["Astucia de depredador"] = {
1300088,
1300101,
1300105,
1300120,
1300122,
1300198,
1300206,
1300218,
1300687,
1300765,
1301753,
1301761,
1301811,
1303625,
},
["[DNT] Create Capture Point Area Trigger"] = {
1300091,
},
["[DNT] Random Amani Guardian Summon"] = {
1300092,
1307598,
},
["[DNT] Invalidate Baraat Guardian Aura"] = {
1300093,
},
["[DNT] Ping Bone Pile"] = {
1300095,
},
["[DNT] Bone Pile Area Aura"] = {
1300096,
},
["Viento violento"] = {
1300099,
},
["Complete Corpesburster Achievement [DNT]"] = {
1300100,
},
["Prueba de mantener invocación"] = {
1300113,
},
["Maintain Summon Test 2. Summoning"] = {
1300115,
},
["Ráfaga torbellino"] = {
1300116,
1300117,
},
["12.1 Delves - Ethereals02 - V04 - Snake: Spawn [Periodic, FX + Area Trigger]"] = {
1300123,
},
["Push Hidden Aura Actionset [DNT]"] = {
1300129,
},
["12.1 Curse Surge - Hidden Aura - Thaze'ala"] = {
1300132,
},
["[DNT] Lost Arvillo Event"] = {
1300133,
},
["12.1 Curse Surge - Hidden Aura - Gal'fon"] = {
1300134,
},
["12.1 Curse Surge - Hidden Aura - Let'aka"] = {
1300135,
},
["[DNT] Ping Minchi - Heart"] = {
1300144,
},
["Fatalidad en eclosión"] = {
1300146,
1300194,
1300195,
1300201,
1306862,
},
["Pegote venenoso"] = {
1300150,
},
["Pisotón supurante"] = {
1300162,
1300166,
1300167,
},
["Revestimiento de baba"] = {
1300169,
},
["Runa vantus: Cienagadumbre"] = {
1300173,
1300174,
},
["[DNT]Area Trigger visual"] = {
1300190,
},
["RP Chat Bubble"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["Flujo elemental"] = {
1300219,
},
["Sismo subterráneo"] = {
1300227,
1300228,
},
["Poder devorador"] = {
1300250,
},
["Florecimiento oscuro"] = {
1300259,
1300260,
1300261,
1300262,
},
["Feromonas fataliescamas"] = {
1300264,
1300265,
},
["Recoger barricada maruukai"] = {
1300266,
},
["Recoger barricada maruukai estrecha"] = {
1300268,
},
["Recoger pelota favorita de bakar"] = {
1300270,
},
["Recoger mesa de madera maruukai"] = {
1300272,
},
["Recoger mesa de festín maruukai"] = {
1300274,
},
["Recoger estufa de chef maruukai"] = {
1300277,
},
["Recoger alfombra para siestas de bakar"] = {
1300279,
},
["Recoger alfombra de khanam ornamentada"] = {
1300281,
},
["Recoger alfombra de khanam ornamentada grande"] = {
1300283,
},
["Recoger cesta de almacenamiento maruukai"] = {
1300285,
},
["Recoger cesta de almacenamiento maruukai abierta"] = {
1300287,
},
["Recoger aperitivo de bakar"] = {
1300289,
},
["Recoger cena de bakar"] = {
1300291,
},
["Recoger bandeja de agua y comida para mascotas"] = {
1300293,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["Cáscara de fataliescama"] = {
1300310,
1300312,
1300314,
1305049,
},
["Soltar gran huevo"] = {
1300324,
1300444,
},
["Fataliescama voraz"] = {
1300325,
1303405,
},
["Sello de Akil'zon"] = {
1300348,
1313723,
1313740,
},
["[DNT] Send Soul"] = {
1300363,
},
["[DNT] Vine Grip Knockback"] = {
1300367,
},
["Fuerza de jinete implacable"] = {
1300369,
},
["[DNT]Cosmetic missile"] = {
1300371,
1300379,
1306336,
1306339,
1306344,
1310492,
},
["Tormenta en cierne'"] = {
1300374,
1300376,
1301993,
1304644,
},
["Vigilante vacío"] = {
1300386,
},
["Demostración"] = {
1300397,
},
["Escupitajo energizado"] = {
1300400,
1300408,
1300411,
1300420,
1301229,
1301552,
},
["[DNT] Vine Grip Movement Force"] = {
1300421,
},
["Hojas de trincheta"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["Zambullida de esporas"] = {
1300482,
},
["Fango supurante"] = {
1300483,
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["Huevos de fataliescama"] = {
1300489,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["Caza maliciosa"] = {
1300503,
1308781,
},
["Teletransporte al punto de inicio de la fase 03"] = {
1300533,
1300534,
1300583,
1300584,
1314455,
},
["[DNT] Salty Souvenir - In Position"] = {
1300535,
1300537,
1300539,
},
["Pergamino de recuerdo salado"] = {
1300536,
1300538,
1300540,
},
["[SNT] Recuerdo salado"] = {
1300542,
},
["Bendición ofrecida"] = {
1300559,
},
["Misil de bendición"] = {
1300572,
},
["Tromba supurante"] = {
1300596,
1300601,
},
["[DNT] Grant Feather"] = {
1300600,
},
["[DNT] Q01 Ch03 - Step 01 Credit"] = {
1300607,
},
["Desenrollado"] = {
1300612,
},
["[DNT] Despawn Split Snakes"] = {
1300619,
},
["Cancelar misión asociada"] = {
1300645,
},
["Confirmar"] = {
1300654,
1300657,
},
["Edicto implacable"] = {
1300662,
},
["Furia de Jan'alai"] = {
1300672,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["Mugre de maleficio"] = {
1300677,
1300684,
1302154,
},
["Traqueteo tóxico"] = {
1300679,
1300682,
},
["Escudo vengativo"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["Constrictor de almas"] = {
1300685,
},
["Castigo sangriento"] = {
1300690,
},
["Mugre de maleficios"] = {
1300695,
},
["Bloquear y cargar: Disparo explosivo"] = {
1300701,
},
["Azotasombras"] = {
1300702,
},
["Azote sombrío"] = {
1300708,
1300714,
},
["Prueba: Eliminar huevos"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["Llamado de la serpiente"] = {
1300746,
1300747,
1300748,
1300749,
1300751,
1304012,
1304269,
1304270,
1304271,
1308371,
1308465,
1308466,
1311056,
1315270,
1315353,
1315541,
1315805,
},
["Invocar tesoro amenazante"] = {
1300756,
},
["Marcar tesoro amenazante"] = {
1300757,
},
["Mojo errático"] = {
1300767,
},
["Presa rodeada"] = {
1300771,
1300772,
1300773,
1300774,
1300775,
1301510,
1301514,
},
["La nidada retorcida"] = {
1300776,
},
["Volutador venenoso"] = {
1300777,
},
["Horror enrollado índigo"] = {
1300778,
},
["Contortio rubí"] = {
1300779,
},
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
},
["Saltar por unos aros"] = {
1300796,
},
["[DNT] Health Pickup"] = {
1300799,
},
["[DNT] Ping Health Pickup"] = {
1300801,
},
["[DNT] Hide Health Pickup"] = {
1300802,
},
["Golpe corrompido"] = {
1300803,
1303446,
},
["[DNT] Open Player Choice"] = {
1300826,
},
["Extinguiendo incienso"] = {
1300836,
},
["Carga del penitente"] = {
1300843,
1300849,
1300850,
1300851,
1301141,
},
["Prueba: posiciones de Espirales espectrales"] = {
1300845,
},
["[DNT] Scenario Paused"] = {
1300852,
},
["[DNT] Offered Escape"] = {
1300854,
},
["Fuerza vital corrupta"] = {
1300869,
1300871,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["Ritual del colmillo"] = {
1300872,
1300876,
1300881,
1300885,
1300886,
1301063,
},
["[DNT] Open Portal"] = {
1300874,
},
["[DNT] Remove Escape Aura from Self"] = {
1300878,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Snake"] = {
1300880,
},
["Colmillo potenciado"] = {
1300888,
1300892,
},
["Reconfigurando..."] = {
1300889,
},
["Veneno de ritual"] = {
1300894,
1300901,
},
["Fuerza vital purificada"] = {
1300906,
1302857,
1302859,
1303134,
1303138,
1303148,
1314094,
1314095,
},
["Fuerza vital consumida"] = {
1300907,
},
["Consumir fuerza vital"] = {
1300908,
1300944,
1302895,
1302897,
},
["[DNT] Widget Showing"] = {
1300911,
},
["12.1 Delves - Ethereals02 - V04 - Ping: Current Target"] = {
1300914,
},
["[DNT] Vine Grip Personal Success State"] = {
1300917,
},
["[DNT] Scenario Over"] = {
1300921,
},
["12.1 Delves - Ethereals02 - V04 - Snake: Stun"] = {
1300923,
},
["[DNT] Widget Not Showing"] = {
1300929,
},
["Conjunto: Atuendo del fénix albafuego"] = {
1300978,
},
["Torrente sanguino"] = {
1300980,
1300982,
1300985,
1300997,
1306821,
1308540,
},
["Obtener percha del fénix albafuego"] = {
1300983,
},
["Máscara de la arena"] = {
1300989,
1300995,
1300998,
},
["[DNT] Ball Pop"] = {
1301004,
},
["Achievement Aura Fire"] = {
1301040,
1301042,
},
["Achievement Aura Shadow"] = {
1301044,
1301048,
},
["Ráfaga amolítica"] = {
1301049,
},
["[DNT] Reapply Splash!"] = {
1301055,
},
["Logro: Toque mortífero"] = {
1301056,
},
["Aliento de la peste"] = {
1301070,
},
["Invocar veneno de serpiente sólida"] = {
1301072,
},
["Aliento de la ruina"] = {
1301074,
},
["[DNT]Death Tracking Aura"] = {
1301082,
},
["Marca avizora: Fuego rápido"] = {
1301098,
},
["Conjunto: Vestimentas de elegido de Jan'alai"] = {
1301099,
},
["Conjunto: Equipo de batalla de elegido de Halazzi"] = {
1301100,
},
["Conjunto: Malla de anillas de elegido de Akil'zon"] = {
1301101,
},
["Conjunto: Placa de guerra de elegido de Nalorakk"] = {
1301102,
},
["[DNT]Visual Periodic"] = {
1301103,
},
["[DNT]Missiles"] = {
1301105,
},
["Ocho eclipses"] = {
1301108,
1301479,
1305870,
1305873,
1305874,
1305876,
1310731,
},
["[DNT]Impact Check"] = {
1301109,
},
["Aullido estigio"] = {
1301110,
},
["Frenesí de la serpiente"] = {
1301115,
},
["Colmillos atrapantes"] = {
1301117,
1301118,
1311588,
1311589,
1311611,
1311612,
1311613,
},
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["Apoteosis profana"] = {
1301148,
1301210,
1301295,
1329236,
},
["Congregación ansiaplasma"] = {
1301149,
1301151,
1308476,
1308478,
},
["Espina desenfrenada"] = {
1301157,
1310150,
1310213,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake"] = {
1301162,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Snake"] = {
1301164,
},
["[DNT] In Scenario"] = {
1301165,
},
["[DNT] Split Health"] = {
1301169,
},
["[DNT] Combine Health"] = {
1301171,
},
["Promotor de taberna"] = {
1301172,
},
["[DNT] Capture Point Summon Stacks"] = {
1301173,
},
["Descarga acuática venenosa"] = {
1301182,
},
["Oscuridad inestable"] = {
1301184,
1301194,
},
["[DNT] Summon Spirit"] = {
1301186,
1301239,
},
["Cambio de piel de las sombras"] = {
1301190,
1301196,
1301197,
1301213,
1304819,
1304824,
1304915,
1304923,
1304924,
1320150,
},
["Emisiones tóxicas"] = {
1301191,
1301193,
},
["Sacrificio venenoso"] = {
1301192,
1301631,
1301646,
1301652,
},
["Mácula profanadora"] = {
1301199,
1301202,
},
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["Agonía de Sethraliss"] = {
1301240,
1301245,
1301253,
1301254,
1301256,
},
["Arsenal: Armamentos de los loa"] = {
1301243,
},
["Elegidos de la Luz"] = {
1301244,
1313959,
1313960,
1313961,
1313962,
},
["[DNT] Miniboss Totem Interact"] = {
1301246,
},
["Dones corrosivos"] = {
1301266,
1304849,
1306440,
1310675,
1311162,
1311607,
},
["Membrana pútrida"] = {
1301268,
1308275,
},
["Códice corrosivo"] = {
1301269,
1301287,
1301290,
1301291,
1303004,
1303005,
1303006,
1310903,
1310913,
1310915,
1310916,
1310917,
1310918,
1310919,
1310920,
1310921,
1310922,
1310923,
1310924,
1311055,
1311091,
1311092,
1311093,
1311094,
1311095,
1311096,
1311097,
1311098,
1311099,
1311100,
1311101,
1311102,
1311103,
1311104,
1311105,
1311106,
1311107,
1311108,
1311109,
1311110,
1311111,
1311112,
1311113,
},
["Garras cruentas"] = {
1301286,
},
["Espíritu de Jan'alai"] = {
1301289,
1301300,
1301324,
1301344,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Entrance: Cancel Aura"] = {
1301297,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Midpoint: Cancel Aura"] = {
1301302,
},
["[DNT] Boss Controller"] = {
1301306,
1314903,
1314906,
},
["[DNT] Arena Controller"] = {
1301307,
},
["Serpientes"] = {
1301312,
1301368,
1301369,
1301370,
1301372,
1304263,
1304265,
1304266,
},
["Abrazo del rey"] = {
1301314,
1301356,
1301357,
1301358,
1301359,
},
["Príncipe inseélico"] = {
1301316,
1301352,
1313396,
},
["Acechadores nocturnos"] = {
1301318,
},
["Acechador nocturno"] = {
1301319,
1301381,
},
["Enjambrista corrupto"] = {
1301331,
},
["Prisión de fuego"] = {
1301332,
1301349,
1301371,
},
["Llamar arboliado"] = {
1301337,
1301338,
1301339,
},
["Invocaciones monstruosas"] = {
1301360,
1301363,
1301364,
1301365,
1322493,
},
["Égida amani"] = {
1301376,
1301380,
1301394,
},
["[DNT] Free Miniboss"] = {
1301377,
},
["[DNT] Cheat Death"] = {
1301382,
},
["Alatajo aqir"] = {
1301393,
},
["Tocar los tambores"] = {
1301398,
1301402,
1315981,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["Extirpar maldición"] = {
1301408,
1301412,
},
["Mutilahuesos"] = {
1301413,
1301416,
1301507,
1301508,
1301509,
},
["Ravenous Doomscale Cosmetic Spawn"] = {
1301472,
},
["[DNT] Large Rock Interact [3]"] = {
1301473,
},
["Patata caliente"] = {
1301477,
},
["Depósitos malditos"] = {
1301480,
},
["Espíritus arremolinados"] = {
1301485,
1301487,
},
["Plata brillante maldita"] = {
1301486,
},
["Ídolo de Ula'tek"] = {
1301489,
},
["Cobre refulgente maldito"] = {
1301492,
},
["Estaño umbrío maldito"] = {
1301494,
},
["Sobrecarga de depósitos malditos"] = {
1301495,
},
["Toxigénesis"] = {
1301497,
1301498,
1301499,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["Metamorfosis oscura"] = {
1301520,
1301521,
1301522,
1301523,
1301568,
1301570,
1301589,
1301602,
1301605,
1301608,
1329562,
1329570,
},
["12.1 Delves - Ethereals02 - V04 - Waygate: Spawn [FX]"] = {
1301543,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["Descarga de veneno acumulado"] = {
1301564,
1301595,
1302140,
},
["Dientes sueltos"] = {
1301586,
},
["Comenzar ritual fantasmal"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
},
["Recoger nido de pájaros acogedor"] = {
1301617,
},
["Hierbas malditas"] = {
1301643,
},
["Hojargenta maldita"] = {
1301647,
},
["Azerraíz maldita"] = {
1301649,
},
["Lirio de maná maldito"] = {
1301651,
},
["Sangrespina maldita"] = {
1301654,
},
["Flor de tranquilidad maldita"] = {
1301655,
},
["Sobrecarga de hierba maldita"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["Recoger incubadora de dracohalcón de Lunargenta"] = {
1301691,
},
["Eliminación"] = {
1301696,
1310740,
},
["Recoger jaula de mascota de Páramos de Poniente"] = {
1301698,
},
["Recoger jaula de mascota del Cruce"] = {
1301700,
},
["Recoger jaula de mascota rudimentaria"] = {
1301704,
},
["Recoger acuario de mascotas de Breanni"] = {
1301723,
},
["Recoger nenúfar de floraluz acogedor"] = {
1301725,
},
["Recoger plinto de acompañante leal"] = {
1301730,
},
["Palabra bendita"] = {
1301732,
1301739,
},
["Aerojos"] = {
1301740,
},
["Impide aturdimientos de ataque automático"] = {
1301772,
},
["Cenizas umbrías"] = {
1301775,
},
["Plataforma C destruida"] = {
1301795,
1311126,
},
["Plataforma B destruida"] = {
1301796,
1311124,
},
["Plataforma D destruida"] = {
1301797,
1311127,
},
["Plataforma E destruida"] = {
1301798,
1311129,
},
["Ráfaga ácida"] = {
1301800,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["Defensa de corazón"] = {
1301816,
1301820,
1317688,
},
["Alazarza impaciente"] = {
1301817,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 2. Aura"] = {
1301825,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 2. Aura"] = {
1301827,
},
["Cola líquida"] = {
1301829,
},
["Salva de saetas de luz"] = {
1301834,
},
["Fin de ofidio"] = {
1301835,
},
["Rugido del campeón"] = {
1301848,
},
["Aprender libro"] = {
1301850,
},
["Hacha sanguinaria"] = {
1301851,
1301964,
},
["Desgarro de espíritu"] = {
1301863,
},
["[DNT]Generic Power Bar Color - Green/Poison"] = {
1301884,
},
["[DNT] Push Bonus Objective"] = {
1301885,
1313554,
},
["[DNT]Generic Full Energy (60 sec)"] = {
1301886,
},
["Rescate de mascota"] = {
1301889,
1323513,
},
["[DNT] Recently Dreadmarched Aura"] = {
1301895,
},
["Recuperar corrupción"] = {
1301908,
},
["[DNT] Spawn Uncontained Corruption"] = {
1301924,
},
["Familiar encantador"] = {
1301935,
},
["[DNT] Grant Corruption Reward - Hack"] = {
1301936,
},
["Recoger urna de cuerescamas envuelta"] = {
1301939,
},
["Recoger urna heridavil rota"] = {
1301942,
},
["Recoger urna colmiampolla encantada"] = {
1301944,
},
["Exit Object - Return to Ghost Vehicle [DNT]"] = {
1301960,
},
["Veneno colmirraudo"] = {
1301971,
},
["[DNT] Corruption Creep - 3 yd"] = {
1301972,
},
["[DNT] Corruption Creep - 5 yd"] = {
1301973,
},
["[DNT] Corruption Creep - 7 yd"] = {
1301975,
},
["[DNT] Corruption Creep - 10 yd"] = {
1301976,
},
["[DNT] Skip Totem Objective"] = {
1301979,
},
["Veneno colmirascible"] = {
1301984,
},
["[DND] Pet Mount"] = {
1301992,
1302002,
},
["Veneno abrumador"] = {
1301995,
},
["Recoger expositor de armas heridavil"] = {
1302004,
},
["Familiar de archimago"] = {
1302008,
},
["[DNT] Mephitic Cloud"] = {
1302016,
},
["Abstinencia de veneno"] = {
1302018,
1302078,
},
["Pulverización de almas"] = {
1302028,
},
["¡Vengan, amani!"] = {
1302036,
},
["Engendrar nodos"] = {
1302041,
},
["Test Thisalee And Zen'Tabra Scene (DNT)"] = {
1302044,
},
["Regurgitación sangrienta"] = {
1302047,
},
["Agarre espiritual"] = {
1302052,
},
["Tertius"] = {
1302055,
},
["[DNT] Venom Pool"] = {
1302058,
},
["Secundus"] = {
1302060,
},
["Primus"] = {
1302061,
},
["[DNT] Darkness - Room Atmosphere"] = {
1302074,
},
["Pateando..."] = {
1302080,
},
["Espíritu deambulante"] = {
1302081,
},
["Babosón"] = {
1302083,
1302100,
1302280,
},
["Gatiramas"] = {
1302084,
},
["Gati'Thuzad"] = {
1302088,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["Miaukahen"] = {
1302094,
},
["Gatubisath"] = {
1302095,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["¡Cruac!"] = {
1302099,
},
["Recoger relicario serpentino sellado"] = {
1302103,
},
["|cnIQ4:Núclelo del Vacío nebuloso|h|R"] = {
1302116,
},
["Reacción por instinto"] = {
1302117,
},
["[DNT] Check Totals"] = {
1302125,
},
["[DNT] Cleanse Corruption"] = {
1302126,
},
["¡Tímido!"] = {
1302141,
1302146,
},
["[DNT] Spawn Health Pickup - 1"] = {
1302142,
},
["[DNT] Spawn Health Pickup - 2"] = {
1302143,
},
["[DNT] Cleansing Tracker Aura"] = {
1302148,
},
["¡Tentempiés!"] = {
1302149,
1302150,
1302159,
1302163,
},
["Maleficio latente"] = {
1302152,
1302153,
1311964,
1311979,
1311980,
1311981,
1311982,
},
["Hash'ey o no hash'ey"] = {
1302155,
1302156,
1305610,
},
["[DNT] Player Cleansing Tracker Hack"] = {
1302157,
},
["[DNT] Apply Cleansing Tracker to Players"] = {
1302162,
},
["[DNT] Player Wave Mult"] = {
1302169,
},
["[DNT] Player Cleansing Mult"] = {
1302171,
},
["12.1 Delves - Ethereals02 - V04 - Ula'tek Poison Pool, Summoned, Electrified: Spawn [FX]"] = {
1302188,
},
["Vela de maleficio"] = {
1302216,
},
["Bálsamo de moscas"] = {
1302221,
},
["Colocando cebo de hidra"] = {
1302234,
},
["Key to the Arcantina - KM Test [DNT]"] = {
1302235,
},
["Rezando"] = {
1302243,
},
["Folio del Omnium"] = {
1302265,
},
["Portador de la muerte"] = {
1302277,
},
["Oleada del tormento"] = {
1302287,
1302289,
},
["Absorber a los débiles"] = {
1302291,
1302292,
1302296,
1302298,
1302299,
1302300,
},
["Set Target 31 [DNT]"] = {
1302313,
},
["Set Target 32 [DNT]"] = {
1302314,
},
["Set Target 33 [DNT]"] = {
1302315,
},
["Set Target 34 [DNT]"] = {
1302316,
},
["Set Zone 5 [DNT]"] = {
1302317,
},
["Tejido del Vacío"] = {
1302333,
1302334,
1302335,
1302336,
},
["[DNT] Club Promoted"] = {
1302373,
},
["[DNT] Remove Auras from Vehicle"] = {
1302377,
},
["¡Visita la taberna bajo el mar!"] = {
1302395,
1302396,
},
["Generic - Kneel (Dismount, breaks on movement/combat/damage, Channeled) [DNT]"] = {
1302483,
},
["Ráfaga estigia"] = {
1302487,
1302489,
},
["Todos flotamos"] = {
1302494,
},
["Mezcla espumosa"] = {
1302499,
},
["Vínculo de Ula'tek"] = {
1302504,
1302505,
1302516,
1303189,
1303347,
1303440,
},
["Relato de Valeera"] = {
1302509,
1302678,
1302694,
1303229,
},
["[DNT] Wave Multiplier Hack Aura"] = {
1302512,
},
["[DNT] Cleansing Multiplier Hack Aura"] = {
1302515,
},
["Oscuridad etérea"] = {
1302519,
},
["Protección de ola de espuma de plaga"] = {
1302520,
},
["[DNT] Corruption Stacks Hack Aura"] = {
1302523,
},
["12.1 Delves - HexTrolls01 - V04 - Rune, Intro: Interact [no cast]"] = {
1302531,
},
["Obtener corrupción"] = {
1302546,
},
["<DNT> 100"] = {
1302575,
},
["Moco virulento"] = {
1302577,
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["Veneno maldito"] = {
1302580,
1302758,
1302763,
1303474,
},
["<DNT> 300"] = {
1302581,
},
["<DNT> 400"] = {
1302582,
},
["<DNT> 500"] = {
1302583,
},
["<DNT> 600"] = {
1302585,
},
["<DNT> 700"] = {
1302586,
},
["<DNT> 800"] = {
1302587,
},
["<DNT> 900"] = {
1302588,
},
["<DNT> 1000"] = {
1302589,
},
["Sudario crepuscular"] = {
1302590,
1302592,
},
["Géiser de miasma"] = {
1302600,
1302831,
1302840,
1302844,
1302845,
1303476,
},
["Plaga de corrosión"] = {
1302602,
1302776,
1303475,
},
["Bendición de Ula'tek"] = {
1302646,
},
["Abandonar historia"] = {
1302647,
1302651,
1303434,
},
["[DNT]I See You"] = {
1302685,
},
["[DNT]Teleport Players To Self"] = {
1302688,
1302690,
},
["Infusión venenosa"] = {
1302689,
1302693,
},
["[DNT]Place Skull Right"] = {
1302713,
},
["[DNT]Place Skull Left"] = {
1302714,
},
["Destroy Door Cosmetic"] = {
1302755,
1302784,
},
["Fuego rabioso"] = {
1302778,
},
["Ping Ofi [DNT]"] = {
1302786,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Spawn [FX]"] = {
1302789,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Interact"] = {
1302790,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Summon (Hufton)"] = {
1302792,
},
["Trampas pútridas"] = {
1302794,
1302795,
1302796,
1302802,
},
["Corriente abrasadora"] = {
1302804,
1302805,
},
["Flagelo venenoso"] = {
1302813,
},
["Cebo de cabeza de serpiente de Ula'tek"] = {
1302819,
1302820,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["Bloqueo de los loa"] = {
1302823,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["Quemadura tóxica"] = {
1302842,
1312262,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["Cuchillada infecciosa"] = {
1302856,
1302865,
1302867,
},
["Bloqueo de los loa: Halazzi"] = {
1302860,
},
["Bloqueo de los loa: Akil'zon"] = {
1302861,
},
["Bloqueo de los loa: Jan'alai"] = {
1302862,
},
["Bloqueo de los loa: Nalorakk"] = {
1302863,
},
["Fisura empaladora"] = {
1302872,
},
["¡Ve, mula!"] = {
1302879,
},
["Rugido de veneno"] = {
1302884,
1302914,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["Recoger tienda tortollana tradicional"] = {
1302899,
},
["Recoger tubo de pergamino tortollano antiguo"] = {
1302901,
},
["Recoger letrero tortollano azul"] = {
1302903,
},
["Recoger montón de algas amarillentas"] = {
1302905,
},
["Recoger expositor de pesca rústico"] = {
1302907,
},
["Recoger algas amarillentas colgantes"] = {
1302909,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["Encender el brasero de Jan'alai"] = {
1302928,
1308381,
},
["Baluarte refulgente"] = {
1302952,
},
["Count Big Eggs Destroyed"] = {
1302954,
},
["Cuidacontortios"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["Extraer veneno"] = {
1302969,
1302981,
1302984,
},
["Escupitajo virulento"] = {
1302971,
1302972,
1302979,
1302982,
1307408,
1307409,
1307410,
1311997,
1311998,
1311999,
1315298,
},
["josh test"] = {
1302975,
},
["[DNT] Curse of the Isle - Cancel"] = {
1302977,
},
["Presa: Maldición de la isla"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
},
["Participandi"] = {
1303032,
},
["Push Loot - Treasure Picker [DNT]"] = {
1303035,
},
["[DNT] Dead Civilians"] = {
1303038,
},
["[DNT] Cosmetic - Drink"] = {
1303040,
},
["[DNT] Cosmetic - Right Arm, Head - Eat"] = {
1303041,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Spawn [Area Trigger + FX]"] = {
1303043,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Boss"] = {
1303046,
},
["Tósigo"] = {
1303047,
1303128,
1303442,
1305931,
1305934,
1305938,
1305940,
1306004,
},
["[DNT]Submerge"] = {
1303055,
},
["Espada maldita de Jaktu"] = {
1303056,
},
["Maldición de Jaktu"] = {
1303058,
},
["Entra en la arena"] = {
1303061,
},
["[DNT]Emerge"] = {
1303064,
},
["[DNT]Writhe Ready"] = {
1303068,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
},
["The Imposter: Skip Stealth Gauntlet 02 [DNT]"] = {
1303076,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower Chest to Base"] = {
1303080,
},
["Spit out Rewards [DNT]"] = {
1303081,
},
["The Imposter: Skip Stealth Gauntlet 01 [DNT]"] = {
1303084,
},
["Ghostly Mixture [DNT]"] = {
1303088,
},
["Invocar Ula'tek secundario"] = {
1303096,
1303099,
1303100,
},
["La bendición de la isla"] = {
1303107,
},
["Desaparición de secundarios de Ula'tek"] = {
1303112,
1303123,
},
["[DNT]Pedestal Stalker Highlight Left"] = {
1303127,
},
["Activación de clase"] = {
1303137,
},
["[DNT]Pedestal Stalker Highlight Right"] = {
1303139,
},
["Stage 02 Ula'tek Rises"] = {
1303143,
},
["Contrato: Fuerzas de Zul'jarra"] = {
1303144,
1303146,
1303151,
},
["[DNT]Sarcophagus Checker"] = {
1303147,
},
["¡Esfúmate!"] = {
1303150,
1303152,
1303191,
1303213,
},
["[DNT] Val - Ch1 Q02 - Wave Combat Aura"] = {
1303158,
},
["[DNT] Power Bar Color"] = {
1303167,
1305045,
},
["Radiancia divina"] = {
1303168,
1303169,
1303188,
1313963,
1314098,
1314099,
},
["Runa vantus: Nek'zali, la Enrollaalmas"] = {
1303172,
1303180,
},
["Runa vantus: Centinelas sepultados"] = {
1303173,
1303181,
},
["Runa vantus: Exploradores tortollanos"] = {
1303174,
1303182,
},
["Runa vantus: Vashnik"] = {
1303175,
1303183,
},
["Runa vantus: Sszorak"] = {
1303176,
1303184,
},
["Runa vantus: Vexhul e Ithraz"] = {
1303177,
1303185,
},
["Runa vantus: Zul'jan"] = {
1303178,
1303186,
},
["Runa vantus: Ula'tek"] = {
1303179,
1303187,
},
["¡Busca al buscador en la costa!"] = {
1303203,
1303206,
},
["Ofrenda ardiente"] = {
1303221,
1303225,
},
["Lucas Test Gateway"] = {
1303231,
},
["Sofocación"] = {
1303257,
},
["Ofrenda misteriosa"] = {
1303259,
},
["Destrucción dorada"] = {
1303267,
1303268,
1303283,
1303288,
},
["[DNT] Time Remaining"] = {
1303277,
},
["La senda de la serpiente"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["Flujo acelerante"] = {
1303284,
},
["Nieblas de ocultamiento"] = {
1303285,
},
["KC: botines"] = {
1303287,
},
["Máscara amani ancestral"] = {
1303320,
},
["Génesis serpentina"] = {
1303330,
1311499,
1311500,
},
["Venomborne Boss Despawn [DNT]"] = {
1303341,
},
["[DNT] Cosmetic - Fishing"] = {
1303343,
},
["Estético de prisión del alma"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["Recoger espada de juguete de Arathor"] = {
1303363,
},
["Recoger velas colgantes de kóbold"] = {
1303370,
},
["Oro abrasador"] = {
1303372,
1303374,
},
["Baluarte espinoso"] = {
1303378,
1307346,
1307363,
1307538,
},
["[DNT]Hatchling Trigger Aura"] = {
1303384,
},
["[DNT]Hatchling Trigger Aura Right"] = {
1303387,
},
["[DNT]Hatchling Trigger Aura Left"] = {
1303390,
},
["Récord personal"] = {
1303395,
},
["Egg Destroyed Cosmetic"] = {
1303398,
},
["Ventana de construcción: Festín"] = {
1303404,
},
["Cornucopia amani abundante"] = {
1303407,
},
["Congregación de los loa abundante"] = {
1303408,
},
["Festín del conocimiento abundante"] = {
1303409,
},
["Defecto: debilitado"] = {
1303410,
},
["Cabeza líquida"] = {
1303413,
1311817,
},
["Picadura petrificante"] = {
1303414,
1303415,
1303416,
1305162,
1305163,
},
["De vuelta al inicio"] = {
1303438,
},
["Hoguera acogedora"] = {
1303439,
},
["Metralla venenosa"] = {
1303452,
1303453,
1303454,
},
["[DNT] Invisible Corruption Source - Spawn"] = {
1303462,
},
["[DNT] Test Transfer 01"] = {
1303463,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Invisible Corruption Source - Spread"] = {
1303466,
},
["Rencor sanguino"] = {
1303479,
},
["Bilis carmesí"] = {
1303483,
},
["Pisotón cáustico"] = {
1303486,
},
["Exhibición desgraciada"] = {
1303494,
},
["Puñalada brutal"] = {
1303496,
},
["Engendrar paneles"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["Alteración de la esencia"] = {
1303535,
},
["Inmune a la repulsión"] = {
1303536,
},
["Champiñones rebotadores"] = {
1303546,
},
["Portal de veneno"] = {
1303547,
},
["Hojas cambiantes"] = {
1303548,
},
["Aeroesporas"] = {
1303550,
},
["Revestimiento de Ula'tek"] = {
1303581,
1303582,
},
["Muda de piel"] = {
1303586,
1303601,
1303611,
1306480,
},
["Gancho forjaluz"] = {
1303597,
},
["Red de traslocador de forja de maná"] = {
1303600,
},
["Puentes de portal"] = {
1303602,
},
["Saltafallas"] = {
1303604,
},
["Mercancía de tecnomantes"] = {
1303605,
},
["Conjunto: Armadura pulida de cazapresa"] = {
1303606,
},
["Conjunto: Armadura rústica de cazapresa"] = {
1303607,
},
["Conjunto: Armadura delicada de cazapresa"] = {
1303608,
},
["Conjunto: Armadura refinada de cazapresa"] = {
1303609,
},
["Vientre tóxico"] = {
1303620,
1310718,
1310719,
1310736,
1310737,
1310738,
1311881,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["Lo mejor de lo salobre"] = {
1303630,
},
["Recoger tapa de cajón de Lunargenta sólido"] = {
1303636,
},
["Recoger candelabro sin'dorei misterioso"] = {
1303639,
},
["Recoger brújula de Lunargenta dorada"] = {
1303642,
},
["Recoger cajón de Lunargenta sólido"] = {
1303645,
},
["Recoger jarro sin'dorei tallado en piedra"] = {
1303654,
},
["Recoger cartera sin'dorei adornada"] = {
1303657,
},
["Recoger escudo decorativo de caballero de sangre"] = {
1303660,
},
["Recoger trampa de red con ganchos"] = {
1303663,
},
["Huevo crece y resplandece"] = {
1303668,
},
["Venomous Birthling Cosmetic"] = {
1303675,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Boss, Double Beam"] = {
1303718,
},
["Pez de tres ojos"] = {
1303722,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Stake, Double Beam"] = {
1303723,
},
["[DNT] Venom Snare Channel"] = {
1303725,
},
["Cosmetic Healing Touch Effect (Self)"] = {
1303792,
},
["Cosmetic Healing Touch (Channel)"] = {
1303795,
},
["Llevar lanzas"] = {
1303818,
},
["[DNT] Fire Beam Channel"] = {
1303825,
},
["Empuñar trinchante"] = {
1303828,
},
["Arrojar tierra"] = {
1303831,
},
["Equipo de fuerza: escudo de guardia elfo de sangre"] = {
1303836,
},
["Silla para dormir sentado"] = {
1303845,
},
["Fregar piso (con cepillo y burbujas) (Elfo)"] = {
1303850,
},
["[DNT] Frozen Anim Book Read, top only"] = {
1303855,
},
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["[DNT] Lamenting Spirit Phasing"] = {
1303919,
},
["Esfera de las sombras"] = {
1303935,
},
["Sombreador azul"] = {
1303937,
},
["[DNT] Ghostly Shader"] = {
1303949,
},
["Vinculación agitada"] = {
1303955,
},
["Explosión de rocas"] = {
1303963,
},
["Sombreador arcano"] = {
1303969,
},
["[DNT] Green Shader"] = {
1303970,
},
["Flag Fishing Daily Blocker [DNT"] = {
1303993,
},
["Tornado de veneno"] = {
1303995,
},
["Flag Fishing Daily Blocker + Clear All Quests [DNT]"] = {
1304011,
},
["Guardia de la Muerte"] = {
1304028,
1304030,
},
["Regeneración espantosa"] = {
1304033,
1304498,
1311082,
},
["Punzada de mente"] = {
1304035,
1304040,
},
["Horrores atroces"] = {
1304044,
1304045,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Energized FX"] = {
1304074,
},
["Patito de relojería clásico"] = {
1304105,
},
["Patito de relojería acuático"] = {
1304106,
},
["Pool Visual Aura"] = {
1304115,
},
["Preparando elixir"] = {
1304120,
},
["[DNT] Sit + Eat Fish"] = {
1304128,
},
["Reflejar escudo"] = {
1304135,
},
["Canalización de luz"] = {
1304211,
},
["[DNT] Keep Players In Combat"] = {
1304214,
},
["[dnt] gardener loop - spade dig"] = {
1304218,
},
["Arsenal: Armamentos perdidos de buscapresa"] = {
1304280,
},
["[DNT] Grid Test Spell"] = {
1304283,
},
["Recoger ataúd de asistente real"] = {
1304312,
},
["Aura visual de tumor maligno"] = {
1304329,
},
["Chillido nocivo"] = {
1304373,
1304374,
},
["Repudio sin sangre"] = {
1304378,
},
["Test Phase Transition Intermission 01 -> Stage 02"] = {
1304385,
},
["Arsenal: Armamentos perdidos de cazapresa"] = {
1304394,
},
["Cebo de colmimarchito"] = {
1304469,
},
["[DNT] Reset Totem Interacts Worldstate"] = {
1304476,
},
["Tortollan Eating Fish [DNT]"] = {
1304482,
},
["[DNT]Serpent Ward Aura"] = {
1304486,
},
["[DNT]Blood Beam"] = {
1304501,
},
["Flores inminentes"] = {
1304543,
1304544,
1304545,
},
["Hojas de navaja"] = {
1304556,
1304557,
1323027,
},
["Remanente enrollaalmas"] = {
1304581,
},
["Engendrar bloques"] = {
1304621,
1306001,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
},
["Coagulante"] = {
1304656,
},
["Perla cerúlea"] = {
1304657,
},
["Perla pecaminosa"] = {
1304663,
},
["Perla ámbar"] = {
1304665,
},
["Perla atada a la maldición"] = {
1304667,
},
["Perla contagiada"] = {
1304670,
},
["Retícula corrosiva"] = {
1304693,
},
["Recoger efigie escamada de cazapresa"] = {
1304700,
},
["Recoger efigie colmilluda de cazapresa"] = {
1304706,
},
["Recoger busto colmilludo de cazapresa"] = {
1304708,
},
["Recoger efigie de terror de cazapresa"] = {
1304711,
},
["Recoger busto escamado de cazapresa"] = {
1304713,
},
["Recoger busto de terror de cazapresa"] = {
1304715,
},
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
},
["[DNT] Ancient Foe Slain"] = {
1304739,
},
["Urn Vehicle Visuals [DNT"] = {
1304742,
},
["Baratija espeluznante"] = {
1304752,
},
["Invocar pez de tres ojos"] = {
1304786,
},
["Side 01"] = {
1304825,
1317236,
},
["Side 02"] = {
1304827,
},
["Pisotón rezumante"] = {
1304836,
1304838,
1304839,
},
["Arena espectral"] = {
1304852,
1306600,
},
["AI Brains - Attack 1H Breakable (DNT)"] = {
1304855,
},
["Gladiadores espectrales"] = {
1304856,
},
["Sumersión de hash'ey"] = {
1304891,
},
["Niebla totémica"] = {
1304894,
},
["Surgimiento de hash'ey"] = {
1304896,
},
["Invis de hash'ey"] = {
1304904,
},
["Poseer urna"] = {
1304919,
},
["Rajavacío"] = {
1304949,
1304950,
1304951,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["Espíritu corroído"] = {
1305004,
1310494,
},
["Controlar corrosión"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["Lanzamiento de veneno"] = {
1305066,
1305067,
1305068,
1307347,
1307364,
1307365,
},
["Reunir a la Corte Feérica"] = {
1305069,
1305073,
1307605,
1307606,
1307607,
1307608,
1307609,
1307610,
},
["Cardo"] = {
1305074,
1308709,
1308710,
1308712,
},
["Vientos espectrales"] = {
1305075,
},
["Despertar de la reina"] = {
1305082,
},
["Maestro de linaje"] = {
1305084,
},
["Hermana de la vid"] = {
1305088,
1305089,
1307627,
1307628,
1307629,
},
["Corredor de las Bóvedas"] = {
1305107,
},
["Llamado baboso"] = {
1305120,
1305121,
1305124,
},
["Broche de estrella de oro"] = {
1305146,
},
["Brillando con orgullo"] = {
1305147,
},
["R0CKY para llevar"] = {
1305148,
},
["Multirresguardo de Tokka"] = {
1305149,
},
["Salobre"] = {
1305160,
},
["Bendición enrollada"] = {
1305165,
1305166,
},
["Prof Gear Venom Bonus (DNT)"] = {
1305168,
},
["Malefiscama pálido"] = {
1305199,
},
["Imitahojas crestado de brasas"] = {
1305204,
},
["Imitahojas crestado aguamarina"] = {
1305206,
},
["Imitahojas crestado verde"] = {
1305207,
},
["Imitahojas crestado violeta"] = {
1305209,
},
["Golpes terraforjados"] = {
1305215,
1305217,
},
["Inspiración amani"] = {
1305218,
},
["Conjunto: Atuendo de asesino de Ravenholdt"] = {
1305221,
},
["Golpes tectónicos"] = {
1305223,
},
["Revoltijo estomacal"] = {
1305224,
1305354,
1305378,
1305380,
},
["Golpe tectónico"] = {
1305225,
},
["Conjunto: Atuendo de asesino de sombraespinosa"] = {
1305229,
},
["Poder divino"] = {
1305230,
},
["Conjunto: Atuendo de asesino colmillo de sangre"] = {
1305231,
},
["Conjunto: Atuendo de asesino de luz lunar"] = {
1305232,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador venenoso de élite"] = {
1305235,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador venenoso de élite"] = {
1305236,
},
["Conjunto: Armadura para druidas de Gladiador venenoso de élite"] = {
1305237,
},
["Conjunto: Armadura para evocadores de Gladiador venenoso de élite"] = {
1305238,
},
["Conjunto: Armadura para cazadores de Gladiador venenoso de élite"] = {
1305239,
},
["Conjunto: Armadura para magos de Gladiador venenoso de élite"] = {
1305240,
},
["Conjunto: Armadura para monjes de Gladiador venenoso de élite"] = {
1305241,
},
["Conjunto: Armadura para paladines de Gladiador venenoso de élite"] = {
1305242,
},
["Conjunto: Armadura para sacerdotes de Gladiador venenoso de élite"] = {
1305243,
},
["Conjunto: Armadura para pícaros de Gladiador venenoso de élite"] = {
1305244,
},
["Conjunto: Armadura para chamanes de Gladiador venenoso de élite"] = {
1305245,
},
["Conjunto: Armadura para brujos de Gladiador venenoso de élite"] = {
1305246,
},
["Conjunto: Armadura para guerreros de Gladiador venenoso de élite"] = {
1305247,
},
["Arsenal: Armas de Gladiador venenoso de élite"] = {
1305248,
},
["Conjunto: Armadura de tela de Hostigador venenoso"] = {
1305249,
},
["Conjunto: Armadura de cuero de Hostigador venenoso"] = {
1305250,
},
["Conjunto: Armadura de malla de Hostigador venenoso"] = {
1305251,
},
["Conjunto: Armadura de placas de Hostigador venenoso"] = {
1305252,
},
["Arsenal: Armas de Aspirante venenoso"] = {
1305253,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador venenoso"] = {
1305254,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador venenoso"] = {
1305255,
},
["Conjunto: Armadura para druidas de Gladiador venenoso"] = {
1305256,
},
["Conjunto: Armadura para evocadores de Gladiador venenoso"] = {
1305257,
},
["Conjunto: Armadura para cazadores de Gladiador venenoso"] = {
1305258,
},
["Conjunto: Armadura para magos de Gladiador venenoso"] = {
1305259,
},
["Conjunto: Armadura para monjes de Gladiador venenoso"] = {
1305260,
},
["Conjunto: Armadura para paladines de Gladiador venenoso"] = {
1305261,
},
["Conjunto: Armadura para sacerdotes de Gladiador venenoso"] = {
1305262,
},
["Conjunto: Armadura para pícaros de Gladiador venenoso"] = {
1305263,
},
["Conjunto: Armadura para chamanes de Gladiador venenoso"] = {
1305264,
},
["Conjunto: Armadura para brujos de Gladiador venenoso"] = {
1305265,
},
["Conjunto: Armadura para guerreros de Gladiador venenoso"] = {
1305266,
},
["Arsenal: Armas de Gladiador venenoso"] = {
1305267,
},
["Conjunto: Armadura de tela de Belicista venenoso"] = {
1305268,
},
["Conjunto: Armadura de cuero de Belicista venenoso"] = {
1305269,
},
["Conjunto: Armadura de malla de Belicista venenoso"] = {
1305270,
},
["Conjunto: Armadura de placas de Belicista venenoso"] = {
1305271,
},
["Arsenal: Armas de Belicista venenoso"] = {
1305272,
},
["[DNT]PTR Spotlight"] = {
1305298,
},
["[DNT]Dummy Despawn Ping"] = {
1305303,
},
["[DNT]Multiple Dummy Aura"] = {
1305326,
},
["[DNT]Place Skull Intro"] = {
1305345,
},
["Regalo de veneno"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["Prontitud de colmillo espiritual"] = {
1305360,
},
["Veneno de colmillo espiritual"] = {
1305361,
},
["Veneno malicioso"] = {
1305367,
1305368,
},
["Objetivo de Niños arathi 02"] = {
1305370,
},
["[DNT]Pedestal Stalker Highlight Intro"] = {
1305373,
},
["Devorar bocado"] = {
1305374,
},
["Fuerza devorada"] = {
1305376,
},
["Tempestad corrosiva"] = {
1305382,
1305383,
1305384,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["Desgarro necrótico"] = {
1305391,
},
["Brincarín"] = {
1305392,
},
["Recoger brasero crepuscular"] = {
1305401,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["Recoger farol colgante del Trueno"] = {
1305414,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["Gracia luminosa"] = {
1305428,
},
["Desterrar la oscuridad"] = {
1305429,
1305430,
},
["Recoger jarra dracthyr purificada"] = {
1305431,
},
["Recoger taza goblin purificada"] = {
1305436,
},
["Ritmo envenenado"] = {
1305440,
},
["Grrloc gigante"] = {
1305612,
},
["Alaespíritu de transporte"] = {
1305613,
},
["Disparador de muerte oculto"] = {
1305626,
},
["[DNT] Horizontal Jump Charge Vis"] = {
1305632,
},
["[DNT] Vertical Jump Charge Vis"] = {
1305636,
1305676,
},
["Oleada de espíritus"] = {
1305638,
},
["[DNT]Defeated Marker"] = {
1305652,
},
["Sacos de veneno inestable"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["Destrucción estética"] = {
1305681,
1305685,
},
["[DNT] Transform 12PM_Primitive_Defense_Hammer01"] = {
1305691,
},
["[DNT] Transform 12PH_Opulent_Candelabra02"] = {
1305693,
},
["[DNT] Transform 12BE_BloodElf_Lighting_Candle02"] = {
1305694,
},
["[DNT] Transform 12PH_Folk_Candelabra02"] = {
1305695,
},
["[DNT] Transform 12TR_Amani_Cooking_Pitcher01"] = {
1305696,
},
["Teletransporte de asistencia de Rabioso V2"] = {
1305707,
},
["Colección: Máscara mogu"] = {
1305708,
},
["Vapuleo desesperado"] = {
1305709,
},
["Marca del Titán oscuro"] = {
1305711,
},
["Colección: Máscara de bruja"] = {
1305719,
},
["Angustia errática"] = {
1305727,
},
["Colección: Máscara tol'vir"] = {
1305740,
},
["Plaquetas venenosas"] = {
1305741,
1305744,
},
["Colección: Máscara de abominación"] = {
1305743,
},
["Colección: Máscara de sha"] = {
1305746,
},
["Colección: Máscara de antárbol"] = {
1305747,
},
["[DNT] Squirrel Charge"] = {
1305750,
1305751,
1305760,
},
["Conjunto: Panoplia de surcapiras"] = {
1305755,
},
["Conjunto: Arnés de acechanieblas"] = {
1305756,
},
["Conjunto: Equipo de batalla de montavendavales"] = {
1305757,
},
["Conjunto: Placa de guerra de portajuramentos"] = {
1305758,
},
["Arsenal: Armas amani"] = {
1305759,
},
["Resguardo del Desenrollado"] = {
1305773,
1305830,
1305837,
1305838,
},
["[DNT] Carry Squirrel Aura"] = {
1305780,
1305807,
},
["Devolver fragmento de alma"] = {
1305798,
},
["[DNT] Squirrel Toss"] = {
1305800,
1305809,
},
["[DNT] Squirrel Charge - Pick Up"] = {
1305813,
1305814,
1305815,
},
["[DNT] Force Visible"] = {
1305816,
},
["Descenso sangriento"] = {
1305821,
1305822,
1305825,
},
["Doomscale Spawned Fail Stage 02"] = {
1305823,
},
["Descarga coagulante"] = {
1305826,
1305832,
1305833,
1307614,
},
["Pisotón de serpiente"] = {
1305851,
1305852,
},
["Malicia umbría"] = {
1305853,
},
["Malicia explosiva"] = {
1305854,
},
["Purga volátil"] = {
1305877,
1305878,
1306086,
1308464,
1312967,
1316355,
1316356,
1316357,
},
["Recoger criadero de huevos siseantes"] = {
1305879,
},
["[DNT] Roar"] = {
1305885,
1305886,
},
["AI Brain - Gnarldin - NPCs Interact: Initiator Behavior (Hufton)"] = {
1305892,
},
["AI Brain - Gnarldin - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1305899,
},
["[DNT] Set Energy to 80"] = {
1305905,
},
["Susurros de El Otro Lado"] = {
1305910,
},
["AI Brain - Gnarldin - NPCs Interact - Initiator: Submerge and AI Advert"] = {
1305925,
},
["[DNT] Large Rock Interact [1]"] = {
1305929,
},
["[DNT] Soulcoil FX - Uncoiling"] = {
1305932,
},
["Engendro ansiaplasma"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["Torbellino sombrío"] = {
1305945,
},
["Recuerdo olvidado"] = {
1305951,
},
["Conjunto: Conjunto de mechabruja invernal"] = {
1305953,
},
["Estandarte de la prole de Ula'tek"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["Gobio supurante"] = {
1305972,
1305984,
},
["Calavera risueña"] = {
1305973,
1305985,
},
["Esturión grotesco"] = {
1305975,
1305986,
},
["Platija de muchos ojos"] = {
1305976,
1305987,
},
["Núcleos del Vacío nebulosos"] = {
1305977,
},
["Trompetero de dos cabezas"] = {
1305978,
1305988,
},
["Rape repugnante"] = {
1305979,
1305989,
},
["Letrero de los vuelos"] = {
1305981,
},
["Conjunto: Conjunto de mechabruja musgosa"] = {
1306002,
},
["Recoger símbolo de Halazzi, loa de la caza"] = {
1306005,
},
["Conjunto: Conjunto de mechabruja de luz lunar"] = {
1306009,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["Conjunto: Conjunto de mechabruja escarlata"] = {
1306013,
},
["test proc spell"] = {
1306018,
},
["Conjunto: Conjunto de mechabruja otoñal"] = {
1306025,
},
["Recoger asteroideo apretado"] = {
1306027,
},
["Recoger vela de ritual de enrollaalmas"] = {
1306029,
},
["Recoger buzón de expedicionarios perdidos"] = {
1306032,
},
["Recoger fuente con colmillos venenosos"] = {
1306036,
},
["Recoger trofeo áureo del Abismo Venenoso"] = {
1306039,
},
["Recoger trofeo argénteo del Abismo Venenoso"] = {
1306041,
},
["Recoger trofeo resplandeciente del Abismo Venenoso"] = {
1306043,
},
["Recoger pilar de la Isla Serpenteante"] = {
1306045,
},
["Conjunto: Conjunto de mechabruja ruborizada"] = {
1306050,
},
["[DNT] Pathway Visual"] = {
1306066,
},
["Soltar roca"] = {
1306071,
1311720,
1311721,
},
["Estallido de alas salvaje"] = {
1306074,
},
["Implosión aislada"] = {
1306077,
1309532,
1309535,
},
["[DNT] Fairy Controller"] = {
1306091,
},
["Vigor renovado"] = {
1306118,
},
["Cadáver calcificado"] = {
1306119,
1318329,
},
["Título: Fiel a la Luz"] = {
1306123,
1307647,
},
["Marcador de eliminación de Levantamiento"] = {
1306130,
},
["Constreñido"] = {
1306132,
},
["Constreñida"] = {
1306134,
},
["Suelo necrótico"] = {
1306135,
},
["[DNT] Orweyna Grant EAB"] = {
1306146,
1306148,
1306149,
},
["Poder divino: Tormenta"] = {
1306159,
},
["AI Brain - Gnarldin, Boar - SpellVisual: EmoteWork w/ Dust Cloud"] = {
1306163,
},
["[DNT] GI Message Cleansing Complete"] = {
1306176,
},
["Ping Ritual Bunny [DNT]"] = {
1306179,
},
["[DNT] Playing"] = {
1306184,
1306188,
1306189,
1306190,
1306191,
},
["Despawn Ritual Bunny Clone [DNT]"] = {
1306187,
},
["[DNT] Trigger Orweyna VO Encounter Fail"] = {
1306196,
},
["Reptocolmillo"] = {
1306197,
},
["[DNT] Trigger Orweyna VO Player Killed"] = {
1306198,
},
["[DNT] Sounding"] = {
1306215,
1306238,
},
["Reunión del ancestro"] = {
1306220,
},
["Tragón desastroso"] = {
1306226,
1306227,
1306307,
1306330,
1306345,
},
["Lanzamiento pútrido"] = {
1306231,
1306233,
1306244,
1306254,
1306261,
},
["Not USED"] = {
1306236,
},
["[DNT] Find Walkable Pup - Perm"] = {
1306255,
},
["Invocar eco de Azta'rec"] = {
1306256,
},
["Gracia de Kulzi"] = {
1306259,
1306260,
},
["Modificar alcance de escala"] = {
1306263,
},
["Recoger pilar del altar colmilludo"] = {
1306276,
},
["Pasos pesados"] = {
1306278,
1306279,
},
["Nuevos venenos"] = {
1306290,
},
["Veneno tortuoso"] = {
1306293,
1306295,
1306298,
1306306,
1306310,
},
["[DNT] Pong"] = {
1306296,
},
["[DNT] Doorway"] = {
1306302,
},
["[DNT] Bone Pile Boundary Trigger"] = {
1306313,
},
["Conjunto: Vestiduras de dracohalcón toximaldito"] = {
1306321,
},
["Destruye los huevos de la plataforma central"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["Explosión podrida"] = {
1306347,
},
["Detenerse"] = {
1306348,
},
["Conjunto: Atuendo de lince toximaldito"] = {
1306354,
},
["Conjunto: Escamas de águila toximaldita"] = {
1306355,
},
["Conjunto: Guardia de oso toximaldito"] = {
1306358,
},
["Reflexión"] = {
1306360,
},
["Poseer cuenco"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["Derramar"] = {
1306372,
},
["Spill [UNUSED]"] = {
1306377,
},
["Hambre naciente"] = {
1306382,
1306383,
},
["Evolucionar"] = {
1306385,
1306386,
1311508,
},
["Cría grasienta"] = {
1306387,
1306388,
},
["Huevo grasiento"] = {
1306389,
1316950,
},
["Dedos de mantequilla"] = {
1306393,
},
["Logro comenzado"] = {
1306395,
},
["Fuego disonante"] = {
1306413,
1306414,
1306415,
},
["Completaste la misión \"Potencial prismático\""] = {
1306427,
},
["[DNT] Ghostly Visage"] = {
1306435,
},
["Poseer antorcha"] = {
1306436,
},
["Torch Vehicle Visuals [DNT"] = {
1306439,
},
["Recoger pergamino tortollano perdido"] = {
1306457,
},
["[DNT] Talking - Stage 03"] = {
1306479,
},
["[DNT] Talking - Stage 04"] = {
1306481,
},
["Maleficio: Dracohalcón"] = {
1306489,
1306491,
1307029,
},
["Recoger pino de Zul'Aman"] = {
1306493,
},
["Recoger guja de maestro de forja amani"] = {
1306496,
},
["Recoger estante de maestro de forja amani"] = {
1306497,
1306559,
},
["Recoger trucha de Canción Eterna encantada"] = {
1306500,
},
["Recoger disparo de anzuelo enrollado amani"] = {
1306501,
1306566,
},
["Recoger botella de capitán delicada"] = {
1306502,
},
["Recoger farol de campo de eterlumo"] = {
1306503,
1306570,
},
["Recoger lapislázuli amani penetrante"] = {
1306504,
1306574,
},
["Recoger mural amani grabado"] = {
1306505,
},
["Recoger tablilla amani tallada"] = {
1306506,
1309662,
},
["Recoger granate amani furioso"] = {
1306507,
1309668,
},
["Recoger exhibidor de piel de serpiente estirada"] = {
1306509,
1306587,
},
["Recoger ballena embalsamada"] = {
1306510,
1306589,
},
["Recoger ropa de cama enrollada"] = {
1306511,
},
["Recoger saco con bandolera tortollano"] = {
1306512,
1306595,
},
["[DNT] Increase Drumming"] = {
1306548,
1306593,
},
["[DNT] Er'inye Quest Complete"] = {
1306552,
1306577,
},
["Recoger lanza decorativa de maestro de forja amani"] = {
1306554,
},
["Recoger salpicadura venenosa artificial"] = {
1306557,
},
["Recoger máscara de maleficio aguda"] = {
1306561,
},
["Recoger pez de pozo del Vacío encantado"] = {
1306564,
},
["Recoger barco dentro de una botella Valiente"] = {
1306568,
},
["Recoger saco de dormir de la Daga Crepuscular"] = {
1306591,
},
["Recoger peridoto amani opalescente"] = {
1306598,
},
["Arsenal: Armas toximalditas"] = {
1306601,
},
["[DNT] Trigger Liadrin VO Ssscavenging"] = {
1306602,
},
["[DNT] Trigger Liadrin VO Fetid Roar"] = {
1306606,
},
["[DNT] Trigger Liadrin VO Regurgitate"] = {
1306612,
},
["[DNT] Trigger Liadrin VO Triple Shot"] = {
1306614,
},
["[DNT] Trigger Liadrin VO Encounter Failure"] = {
1306615,
},
["[DNT] Trigger Liadrin VO Encounter Success"] = {
1306616,
},
["[DNT] Trigger Liadrin VO Aggro"] = {
1306617,
},
["[DNT] Trigger Liadrin VO Player Killed"] = {
1306621,
},
["Guillotina perfeccionada"] = {
1306624,
},
["Tinte de vivienda púrpura"] = {
1306629,
},
["Fragmento toximaldito"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["Ráfaga de venolmillo"] = {
1306639,
},
["Tinte de vivienda negro"] = {
1306642,
},
["Serpiente derrotada"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["Sobreviviente"] = {
1306651,
},
["[DNT]Zul'jan Transform Amani Nuke"] = {
1306652,
},
["Amuleto de Naj'kula"] = {
1306654,
1306655,
1306656,
},
["[DNT] Boss 2 Trash Event Boss Invisible Cosmetic"] = {
1306658,
},
["[DNT] Boss 2 Trash Event Count Defeated Snakes"] = {
1306659,
},
["Spinning Weapon VFX"] = {
1306670,
1306671,
},
["Llamado de las olas"] = {
1306673,
1306674,
1309613,
},
["Pisotear detector"] = {
1306688,
1310034,
1311983,
},
["Ula'took"] = {
1306694,
},
["Tintura de viajero tortollano"] = {
1306702,
},
["Cofre de viajero tortollano"] = {
1306703,
},
["Fuego de cocina compacto"] = {
1306704,
},
["Olla caliente de medio caparazón"] = {
1306705,
},
["Recuerdos antiguos del mar"] = {
1306706,
},
["Baratija de vidrio marino"] = {
1306707,
},
["Farol de vidrio marino"] = {
1306708,
},
["Expositor tortollano vacío"] = {
1306709,
},
["Expositor tortollano de boticario"] = {
1306710,
},
["Expositor tortollano de mampostero"] = {
1306711,
},
["Expositor tortollano de coleccionista"] = {
1306712,
},
["Saco de cuero de foca"] = {
1306713,
},
["Cartera de cuero de foca"] = {
1306714,
},
["Carpa de lona tortollana"] = {
1306715,
},
["Registro de tortollano"] = {
1306716,
},
["Combinar fragmentos de máscara trol maléfica"] = {
1306733,
},
["Recoger mural \"Invocación de Ula'tek\""] = {
1306738,
},
["[DNT]Mor'zahi Possession"] = {
1306741,
1306745,
},
["Tótem maligno"] = {
1306746,
1306818,
1306819,
1306820,
},
["[DNT]Iku Transform"] = {
1306747,
},
["[DNT]Cover Despawn"] = {
1306748,
1306752,
},
["[DNT] Increase Max Health"] = {
1306766,
1308849,
},
["Recoger taza de té k'areshi"] = {
1306767,
},
["Recoger cáliz de roca draenei"] = {
1306771,
},
["Portal por cerrarse"] = {
1306774,
},
["Carga de salto al punto"] = {
1306782,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["Tinte de vivienda azul"] = {
1306796,
},
["Tinte de vivienda marrón"] = {
1306797,
},
["Tinte de vivienda verde"] = {
1306799,
},
["Tinte de vivienda naranja"] = {
1306801,
},
["Tinte de vivienda rojo"] = {
1306802,
},
["Tinte de vivienda blanco"] = {
1306803,
},
["Tinte de vivienda amarillo"] = {
1306804,
},
["Sello de Halazzi"] = {
1306805,
1313741,
},
["Sello de Nalorakk"] = {
1306806,
1313739,
},
["[DNT] Punch Tree"] = {
1306807,
},
["Sello de Jan'alai"] = {
1306808,
1313724,
},
["[DNT]Mummy Spawning"] = {
1306809,
},
["Vendaval inminente"] = {
1306822,
},
["Vientos de recuperación"] = {
1306823,
},
["Ráfaga emergente"] = {
1306830,
1306831,
},
["Recoger mural \"Ira de la encadenada\""] = {
1306832,
},
["Energía del Vacío inestable"] = {
1306834,
1306842,
1306843,
1306867,
},
["Recoger mural \"El hambre despierta\""] = {
1306839,
},
["Ritual totémico"] = {
1306844,
},
["Caparazones perforantes"] = {
1306848,
1306849,
1306850,
1306851,
},
["Oleada tóxica"] = {
1306852,
1306853,
},
["Rayo tóxico"] = {
1306854,
1306855,
1306856,
},
["Protección de la celadora"] = {
1306857,
1306858,
1306859,
1307405,
1307406,
1309824,
1311818,
1313155,
1313965,
1314285,
1314286,
1314287,
1314288,
1314289,
1314290,
},
["Caída devastadora"] = {
1306861,
},
["Poción de retorno venenoso"] = {
1306865,
1307435,
},
["Infestación del Vacío"] = {
1306869,
1307016,
},
["Pergamino tortollano hecho trizas"] = {
1306870,
},
["Tormenta sanguínea"] = {
1306872,
1306876,
1313532,
1313533,
},
["[DNT]Player leave combat trigger"] = {
1306874,
},
["[DNT] Circle Aura"] = {
1306882,
},
["[DNT]Zul'jan Ritual"] = {
1306883,
},
["[DNT]Amani Sacrifice"] = {
1306884,
1306885,
},
["Villadorada"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["Tótem inestable"] = {
1306890,
1306893,
},
["Fin de la fase 2"] = {
1306904,
},
["Entrañas"] = {
1306910,
1322545,
1322546,
},
["[DNT] Afflicted Soul Push Loot"] = {
1306917,
},
["[DNT] Tormented Soul Push Loot"] = {
1306918,
},
["[DNT] Drum Sound"] = {
1306921,
},
["Establecer campamento de Lunargenta"] = {
1306929,
},
["Recuerda el pasado de Lunargenta"] = {
1306938,
},
["Estandarte ilustre de campeón venenoso"] = {
1306978,
},
["[DNT] Earth Empower Beam to Shaman"] = {
1306986,
},
["[DNT] Summon Secret Souvenir 26"] = {
1306995,
},
["Pez pequeño"] = {
1306999,
1307046,
},
["¡ENJAMBRES!"] = {
1307010,
},
["[DNT] Masked"] = {
1307012,
},
["Aqir de élite"] = {
1307015,
},
["Tejedores de redes"] = {
1307017,
},
["[DNT]Orweyna Transform"] = {
1307034,
},
["Efectos de nacimiento de espíritu"] = {
1307041,
},
["Gran oleada"] = {
1307045,
1307047,
1307048,
1307049,
1307062,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["Condimento picante"] = {
1307078,
},
["Saquear armas"] = {
1307085,
},
["Agrandarse"] = {
1307087,
1307092,
},
["Azote mortífero"] = {
1307088,
},
["Peso de la codicia"] = {
1307091,
},
["[DNT] Stir Pot"] = {
1307094,
},
["Cielos aplastantes"] = {
1307102,
1307108,
1307113,
1307142,
1307150,
},
["Infusión venenosa superior"] = {
1307114,
1307115,
},
["Zarpa pútrida"] = {
1307119,
1307120,
},
["Lanzamiento de granada"] = {
1307121,
1307126,
1307128,
1307137,
1309741,
},
["Invocar cobras"] = {
1307122,
1307147,
},
["Disolver carne"] = {
1307131,
},
["Ráfaga viscosa"] = {
1307134,
1307138,
1307146,
},
["Ecos espectrales"] = {
1307139,
1307143,
},
["Celeridad de depredador"] = {
1307141,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["Zancada del Vacío"] = {
1307163,
1307217,
},
["Textos pomposos"] = {
1307164,
1307180,
},
["Abanico de colmillos"] = {
1307169,
1307280,
},
["Reposo grandilocuente"] = {
1307194,
1307196,
},
["Marca de vínculo con la tierra"] = {
1307202,
1307205,
},
["[DNT] Candle"] = {
1307219,
1307651,
},
["Salpicadura venenosa"] = {
1307222,
},
["Cosmetic Holy Healing Touch Effect (Self)"] = {
1307249,
},
["Ataque retributivo"] = {
1307281,
},
["Velo del Vacío aniquilador"] = {
1307283,
1307323,
},
["Rayo láser de línea ley"] = {
1307304,
1307422,
1307434,
},
["Recoger calavera de enrollaalmas"] = {
1307311,
},
["Recoger mandíbula de enrollaalmas"] = {
1307313,
},
["Recoger altar de corrosión"] = {
1307326,
},
["Claqui"] = {
1307328,
},
["Rostro enredado"] = {
1307353,
},
["Trigger Jeytha 02"] = {
1307355,
},
["¡QUÍTAMELO!"] = {
1307357,
},
["Solo gritar"] = {
1307360,
},
["Instintos asesinos"] = {
1307361,
},
["Tejido de red"] = {
1307368,
},
["[DNT] Ignited"] = {
1307377,
},
["Cola al corazón de Ula'tek"] = {
1307382,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["Todo pago"] = {
1307424,
},
["Línea ley"] = {
1307428,
},
["[DNT] Fare Paid - Hub"] = {
1307429,
},
["Acometida ferviente"] = {
1307438,
1307539,
1307540,
1307542,
1307550,
1312370,
1312371,
1312372,
1312373,
1312374,
},
["Falange militante"] = {
1307440,
1308807,
1320422,
1320468,
1320886,
},
["Himno de los indestructibles"] = {
1307441,
1307522,
1307523,
1307524,
1307525,
1307528,
},
["Piedra de veneno insidioso"] = {
1307442,
},
["Nacimiento venenoso"] = {
1307444,
1311917,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["Activar logro"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["Refinar vidrio cristalino |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307462,
},
["Refinar piedra ocasovelada |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307466,
},
["[DNT] Amani Windcaller Crouching"] = {
1307472,
},
["Pisoteador de trueno"] = {
1307476,
},
["[DNT] Spiritwalk Cosmetic Ping"] = {
1307477,
},
["12.1.5 Labyrinth - Breakable - Ice Wall - ZGS"] = {
1307495,
},
["Disección"] = {
1307498,
},
["Romper muro de hielo"] = {
1307533,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Spawn [FX]"] = {
1307534,
},
["[DNT] Puck Root"] = {
1307541,
},
["Máscara ardiente"] = {
1307545,
1307548,
},
["Golpes de espíritu"] = {
1307557,
1307563,
1307588,
1307595,
1307596,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["Envenenamiento masivo"] = {
1307567,
},
["Barrera enrollaalmas"] = {
1307578,
1307650,
},
["Campana emplumada"] = {
1307581,
1307582,
},
["Evolucionado"] = {
1307602,
},
["Caparazón nocivo"] = {
1307612,
1307613,
1307617,
},
["Recoger trofeo de cazador de aqir"] = {
1307620,
},
["Huevos inquietos"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["Salpicadura nociva"] = {
1307635,
},
["Inofensivo"] = {
1307636,
},
["Influencia de némesis"] = {
1307638,
},
["Purificador latente"] = {
1307640,
1307641,
1307767,
},
["[DNT] Energy Generation"] = {
1307642,
1307708,
},
["Influencia disruptiva"] = {
1307643,
1309811,
},
["(DNT) Vaults of Atal'Utek"] = {
1307645,
},
["Hoja de la matriarca de los Caballeros de sangre"] = {
1307646,
},
["[DNT]Check encounter"] = {
1307648,
},
["AI Brain - Ula'tek, T3 - Spell Visual: Sleep"] = {
1307681,
},
["Skeleton Pirate Name Override [DNT]"] = {
1307682,
1307683,
1307684,
1307685,
1307686,
1307687,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Fish: Summon"] = {
1307688,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Banana: Summon"] = {
1307691,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Banana"] = {
1307692,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Fish"] = {
1307695,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Fish"] = {
1307705,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Banana"] = {
1307706,
},
["[DNT] Energy Nil"] = {
1307709,
},
["[DNT] Play Music"] = {
1307744,
1308015,
1308016,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Poison"] = {
1307756,
},
["Campo de entrenamiento de Arena"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["Funda para hacha afilada"] = {
1307775,
1307776,
1307781,
},
["[DNT] Invisible Relocate"] = {
1307777,
1307783,
},
["Transferencia oscura"] = {
1307795,
},
["Jeytha Dummy 03 (DNT)"] = {
1307821,
},
["Cacería venenosa"] = {
1307823,
},
["Desborde de volatilidad"] = {
1307833,
},
["Animada"] = {
1307843,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["Recoger baldosa de madera pequeña"] = {
1307851,
},
["Recoger baldosa de madera grande"] = {
1307853,
},
["Recoger baldosa de madera triangular pequeña"] = {
1307855,
},
["Recoger baldosa de madera triangular grande"] = {
1307857,
},
["Recoger columna de madera redonda alta"] = {
1307859,
},
["Recoger columna de madera redonda baja"] = {
1307861,
},
["Recoger columna de madera cuadrada baja"] = {
1307863,
},
["Recoger columna de madera cuadrada alta"] = {
1307865,
},
["Recoger azulejo de madera pequeño"] = {
1307867,
},
["Recoger azulejo de madera grande"] = {
1307869,
},
["Recoger escalera de madera amplia"] = {
1307871,
},
["Recoger escaleras de madera espiraladas"] = {
1307873,
1323264,
},
["Rana dardo venenoso"] = {
1307875,
},
["Misiones de mundo de la Isla Serpenteante"] = {
1307877,
},
["Error de ritual"] = {
1307878,
},
["Tortollan Endeavor [DNT]"] = {
1307884,
},
["Kobold Endeavor [DNT]"] = {
1307886,
},
["Pisotón voraz"] = {
1307894,
1307899,
1307915,
1310413,
},
["[DNT] Uncoiling Energy - Rite Controller"] = {
1307898,
},
["Caldero a vela de las Madrigueras"] = {
1307900,
},
["Cavadera kóbold"] = {
1307901,
},
["Brebaje del caldero"] = {
1307902,
},
["Sentadora kóbold"] = {
1307903,
},
["Luz alta iluminadora"] = {
1307904,
},
["Vela de las Madrigueras pequeña"] = {
1307905,
},
["Golpe crítico de Maldición de veneno"] = {
1307906,
1307910,
},
["Vela de las Madrigueras mediana"] = {
1307907,
},
["Vela de las Madrigueras grande"] = {
1307908,
},
["Vela de las Madrigueras entriplicada grande"] = {
1307909,
},
["Vela enjaulada"] = {
1307911,
},
["Tesoro kóbold caliente"] = {
1307912,
},
["Kabaña de kóbold audaz"] = {
1307913,
},
["Cajón kóbold acogedor"] = {
1307914,
},
["Cuerda mechalarga"] = {
1307917,
},
["Cuerda mechalarga caída"] = {
1307918,
},
["Cuerda mechalarga colgante"] = {
1307920,
},
["Maestría maldita por el veneno"] = {
1307922,
1307923,
},
["Libro de la hora del cuento"] = {
1307925,
},
["Celeridad maldita por el veneno"] = {
1307927,
1307928,
},
["Peluche múrloc"] = {
1307929,
},
["Pasar el peluche"] = {
1307930,
1307932,
},
["Alegría"] = {
1307933,
},
["Alegre"] = {
1307934,
},
["[DNT] Check Cultists"] = {
1307935,
},
["[DNT] Missed"] = {
1307937,
},
["[DNT] Cosmetic FX"] = {
1307938,
},
["Recoger carpa de lona tortollana"] = {
1307947,
},
["Recoger cartera de erudito tortollano"] = {
1307950,
},
["Recoger saco de cuero de foca"] = {
1307953,
},
["Recoger expositor tortollano de coleccionista"] = {
1307955,
},
["Recoger expositor tortollano de mampostero"] = {
1307957,
},
["Recoger expositor tortollano de boticario"] = {
1307960,
},
["Recoger expositor tortollano vacío"] = {
1307963,
},
["Recoger farol de vidrio marino"] = {
1307965,
},
["Recoger baratija de vidrio marino"] = {
1307968,
},
["Recoger recuerdos antiguos del mar"] = {
1307970,
},
["Recoger olla caliente de medio caparazón"] = {
1307972,
},
["Recoger fuego de cocina compacto"] = {
1307974,
},
["Recoger cofre de viajero tortollano"] = {
1307976,
},
["Recoger tintura de viajero tortollano"] = {
1307978,
},
["Recoger caldero a vela de las Madrigueras"] = {
1307980,
},
["Recoger cavadera kóbold"] = {
1307982,
},
["Recoger sentadora kóbold"] = {
1307984,
},
["Recoger luz alta iluminadora"] = {
1307986,
},
["Recoger vela de las Madrigueras pequeña"] = {
1307988,
},
["Recoger vela de las Madrigueras mediana"] = {
1307990,
},
["Recoger vela de las Madrigueras grande"] = {
1307992,
},
["Recoger vela de las Madrigueras entriplicada grande"] = {
1307994,
},
["Recoger vela enjaulada"] = {
1307996,
},
["Recoger tesoro kóbold caliente"] = {
1307998,
},
["Recoger kabaña de kóbold audaz"] = {
1308000,
},
["Recoger cajón kóbold acogedor"] = {
1308002,
},
["Recoger cuerda mechalarga"] = {
1308004,
},
["Recoger cuerda mechalarga caída"] = {
1308006,
},
["Recoger cuerda mechalarga colgante"] = {
1308008,
},
["Mención de Abdumati"] = {
1308010,
},
["Piedra de Gral resbaladiza y viscosa"] = {
1308012,
},
["Salmón de medianoche de 50 lb"] = {
1308013,
},
["Vacialetas podrido"] = {
1308014,
},
["Gestación masiva"] = {
1308036,
1308037,
1308038,
},
["Nidada reptante"] = {
1308039,
1308040,
1308391,
},
["En la fosa"] = {
1308041,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["Empuje en masa"] = {
1308064,
1308078,
1320438,
},
["Jeytha Dummy 05 (DNT)"] = {
1308072,
},
["[DNT] Cursed Curios - Scenario Entry - Void"] = {
1308073,
},
["Jeytha Dummy 06 (DNT)"] = {
1308077,
},
["Excavadores aqir"] = {
1308083,
},
["Esfera del Vacío"] = {
1308085,
},
["Summon Affixes (DNT)"] = {
1308086,
},
["Golpe bajo envenenado"] = {
1308100,
},
["[DNT] Cursed Curios - Scenario Entry - Nerubian"] = {
1308112,
},
["Repeatable Treasure - Cover Spell [DNT"] = {
1308115,
},
["[DNT] Screen Effect - Nerubians"] = {
1308119,
},
["Decisor de afijos"] = {
1308126,
},
["Test Fire Dest Cone"] = {
1308134,
},
["Test Fire Target Cone"] = {
1308135,
},
["Malignos enredados"] = {
1308139,
},
["Citotoxina"] = {
1308148,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["Conducto onírico"] = {
1308176,
},
["[DNT] Cursed Curios - Scenario Entry - Dragonkin"] = {
1308260,
},
["(DNT)"] = {
1308262,
},
["[DNT] Cursed Curios - Scenario Entry - Old Gods"] = {
1308274,
},
["Recoger cajón de la Fiesta de la Cerveza"] = {
1308292,
},
["Recoger estandarte de la Fiesta de la Cerveza tradicional"] = {
1308294,
},
["Recoger cerca de la Fiesta de la Cerveza"] = {
1308296,
},
["Recoger poste de cerca de la Fiesta de la Cerveza"] = {
1308298,
},
["Recoger corona colgante de la Fiesta de la Cerveza"] = {
1308300,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, A"] = {
1308305,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, B"] = {
1308306,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, C"] = {
1308307,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, D"] = {
1308308,
},
["Malicia vengativa"] = {
1308311,
1308321,
1308323,
},
["Ping Reset to Trapped Spirits on Boss Despawn [DNT]"] = {
1308312,
},
["Ping Reset to Trapped Thaze'ala on Boss Despawn [DNT]"] = {
1308313,
},
["Ping Reset to Dead Phase 1 Boss on Phase 2 Boss Despawn [DNT]"] = {
1308314,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, Event"] = {
1308315,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, Periodic"] = {
1308316,
},
["[DNT] Destroy Water and Corruption"] = {
1308322,
},
["12.1 Delves - Fungarians03 - V04 - Altar, Dupe: Area Trigger, Periodic > Targeting > Missile"] = {
1308331,
},
["[DNT] Holiday - Outfit"] = {
1308347,
},
["Despertar a la prole"] = {
1308355,
1308356,
1308481,
1308482,
},
["Obispo sangriento"] = {
1308368,
1322480,
1329151,
},
["Ráfaga visceral"] = {
1308385,
1308386,
1308389,
},
["Mochila cohete de Pernoxidado perdida entre fases"] = {
1308395,
},
["Llamado respondido"] = {
1308399,
1308647,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
1308407,
},
["Cancelar: Propulsor"] = {
1308408,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 01 Complete"] = {
1308417,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 02 Complete"] = {
1308421,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 03 Complete"] = {
1308422,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 04 Complete"] = {
1308423,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 05 Complete"] = {
1308424,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 06 Complete"] = {
1308425,
},
["[DNT]Zul'jan Jump Charge"] = {
1308428,
1308431,
1308436,
},
["Misión del Campo de Entrenamiento"] = {
1308434,
1308654,
},
["Acumulación de estática"] = {
1308442,
1308447,
1308486,
},
["[DNT]Malacrass Intro"] = {
1308443,
},
["[DNT]Malacrass Transform"] = {
1308444,
},
["Oyente"] = {
1308448,
1308653,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Missile"] = {
1308498,
},
["[DNT] Amani Exile's Words"] = {
1308500,
},
["[DNT] Worn Tablet"] = {
1308501,
},
["[DNT] Abandoned Tablet"] = {
1308502,
},
["¡Maldita!"] = {
1308503,
},
["[DNT] Message in a Bottle"] = {
1308504,
},
["[DNT] Oily Black Stone"] = {
1308505,
},
["[DNT] Forum Rules"] = {
1308506,
},
["[DNT] Survival Journals"] = {
1308507,
},
["[DNT] Zandalari Logbook"] = {
1308508,
},
["[DNT] Profaned Plaque"] = {
1308509,
},
["Filo envenenado"] = {
1308512,
1308518,
},
["Espíritu guardián salvaje"] = {
1308522,
},
["[DNT] Ral'kala Treasure Table Push"] = {
1308525,
},
["Maldición expulsada"] = {
1308538,
1308549,
1308566,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["El Foso de la Masacre"] = {
1308544,
},
["Absorber maldición"] = {
1308552,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["Esquirla de fragmento sombrío"] = {
1308559,
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["Furia desenfrenada"] = {
1308583,
1308711,
},
["Poción de ultratumba líquida"] = {
1308590,
1308593,
1308594,
},
["Una escarcha antigua"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["Engendrar joyas"] = {
1308613,
},
["Escalofrío vigorizante"] = {
1308624,
},
["Crecimiento gigante: 300%"] = {
1308642,
},
["Ligarraíces hurgasangre"] = {
1308655,
},
["Congelahuesos"] = {
1308659,
},
["La sangre de los Antiguos"] = {
1308670,
},
["Fragmento de eclipse"] = {
1308671,
1308672,
1308673,
1308674,
1314849,
},
["Refulgencia perdida"] = {
1308675,
},
["Insignia maldita de los enrollaalmas"] = {
1308693,
},
["Escalofrío enervante"] = {
1308699,
},
["Brotes espirituales"] = {
1308717,
},
["Buen descanso"] = {
1308719,
},
["Raíces furibundas"] = {
1308722,
1308737,
1308747,
},
["Inmunidad de jefe de banda: purga efectos de inmunidad"] = {
1308723,
},
["Cerveza de ultratumba"] = {
1308734,
},
["Expulsar maldición"] = {
1308755,
},
["[DNT] Set Weekly Bit"] = {
1308759,
},
["[DNT]Zul'jan RP Completed Checker"] = {
1308774,
},
["[DNT] Scenario Entry Credit"] = {
1308776,
},
["[DNT] Scenario Entry Credit Aura"] = {
1308780,
},
["[DNT]Nek'zali Spawn Checker"] = {
1308783,
1308787,
},
["[DNT] Corruption Cancellation - Cover"] = {
1308795,
},
["Lluvia cáustica"] = {
1308801,
1308835,
1308839,
1308841,
},
["Familiar de máscara de maleficio llameante"] = {
1308804,
},
["Invocar familiar de máscara de maleficio llameante"] = {
1308805,
},
["Raizguardada"] = {
1308826,
},
["Extenuada"] = {
1308827,
},
["Cebo perturbador"] = {
1308829,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["Fin de lluvia de sangre"] = {
1308871,
},
["Puerta nula"] = {
1308872,
1308873,
1308874,
1308878,
1308879,
1310702,
},
["Fragmentos nulos"] = {
1308880,
1308881,
},
["[DNT] Death Teleport Checker"] = {
1308925,
},
["[DNT] Death Teleport - 1"] = {
1308926,
},
["Open Index of Anguish (DNT)"] = {
1308928,
},
["[DNT] Death Teleport - 2"] = {
1308932,
},
["Eliminar Agotamiento"] = {
1308938,
},
["[DNT] Decor Proxy"] = {
1308941,
},
["[DNT] Heart Beam"] = {
1308948,
1308950,
1308954,
},
["Faltriquera corroída de inframonedas de surcabismos"] = {
1308957,
},
["Familiar de máscara de maleficio congelada"] = {
1308967,
1309122,
},
["Familiar de máscara de maleficio atronadora"] = {
1308968,
},
["Invocar familiar de máscara de maleficio atronadora"] = {
1308972,
},
["Invocar familiar de máscara de maleficio congelada"] = {
1308981,
1309121,
},
["Vientos frígidos de Atal'Utek"] = {
1308984,
},
["Generic Spell"] = {
1308998,
1313420,
1313667,
1314381,
1314387,
1314394,
1314397,
1314434,
1314435,
1314451,
1314534,
1314535,
1314536,
1314537,
1314538,
1314539,
1314844,
1314909,
1315222,
1315223,
1315224,
1315225,
1315525,
1315786,
1315787,
1316706,
1316707,
1316739,
1316793,
1316795,
1316796,
1316798,
1317008,
1317009,
1317010,
1317287,
1317289,
1317568,
1318271,
1318272,
1318313,
1318382,
1319361,
1320151,
1320152,
1320167,
1320168,
},
["Agarre ineludible"] = {
1309006,
1309008,
},
["Baba persuasiva"] = {
1309022,
},
["Garra salpicadora"] = {
1309040,
1309055,
1309056,
},
["Recuperación de veneno"] = {
1309057,
},
["Interrupción de purga"] = {
1309065,
},
["[DNT] Cursed Curios - Get Status"] = {
1309084,
},
["[DNT] Cursed Sarcophagus Aura"] = {
1309087,
},
["[DNT] Curse Energy Deposit"] = {
1309095,
1309096,
},
["Recoger vela colorida"] = {
1309097,
},
["[DNT] Corruption Cancellation - 5"] = {
1309126,
},
["[DNT] Corruption Cancellation - 15"] = {
1309129,
},
["[DNT]Hidden Amani Spirit"] = {
1309130,
},
["[DNT] Corruption Cancellation - 25"] = {
1309131,
},
["[DNT] Corruption Cancellation - 35"] = {
1309132,
},
["[DNT] Corruption Cancellation - 45"] = {
1309133,
},
["[DNT] Corruption Cancellation - 55"] = {
1309134,
},
["[DNT] Corruption Cancellation - 65"] = {
1309136,
},
["[DNT] Corruption Cancellation - 75"] = {
1309137,
},
["Quest Generic - CoreFX Utility Stand Here - Quest Area Trigger [DNT]"] = {
1309138,
},
["Engaste de joyero venenoso"] = {
1309139,
1309156,
1309157,
1309160,
},
["[DNT] God Ray"] = {
1309155,
},
["Pista"] = {
1309167,
},
["[DNT] Cursed Energy Deposited"] = {
1309173,
},
["Secreción cáustica"] = {
1309174,
1309211,
1309218,
1309235,
},
["Chiquitín"] = {
1309175,
},
["Risita de calavera"] = {
1309188,
},
["Quiste virulento"] = {
1309255,
},
["Embate de sismo"] = {
1309260,
1309264,
},
["Piedra de veneno ascendente"] = {
1309282,
},
["Guardia del comandante"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["Forjado en ponzoña ascendente"] = {
1309290,
1309291,
1309292,
},
["[DNT] Disable Culture Interacts"] = {
1309294,
},
["[DNT]Su'mekaya Comforted"] = {
1309299,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Book_Troll_03.M2"] = {
1309301,
},
["[DNT] 12.1 Raid - Sound Squisher"] = {
1309306,
},
["[DNT]Rah'ven Comforted"] = {
1309307,
},
["[DNT]Babooi'jin Comforted"] = {
1309308,
},
["[DNT]Vola'ni Comforted"] = {
1309311,
},
["Talismán de inversión"] = {
1309312,
},
["[DNT]Momo'jin Comforted"] = {
1309313,
},
["[DNT]Haka'li Comforted"] = {
1309314,
},
["[DNT]Jino'ka Comforted"] = {
1309316,
},
["[DNT]Kora'man Comforted"] = {
1309317,
},
["Jinete de mechabruja invernal"] = {
1309340,
},
["Enjambre tormentoso"] = {
1309352,
1309361,
1309367,
1309383,
},
["[DNT]B'faloh Comforted"] = {
1309362,
},
["[DNT] Portal Part 1"] = {
1309363,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
},
["[DNT] Portal Part 2"] = {
1309370,
},
["[DNT] Portal Part 3"] = {
1309372,
},
["[DNT] Candle 2. Blue Flame"] = {
1309384,
},
["[DNT] Brewfest Serving Platter"] = {
1309386,
},
["Ahorcar serpiente"] = {
1309387,
},
["Inversión de ritual"] = {
1309390,
},
["Tortollan Glasses [DNT]"] = {
1309392,
},
["Pirate Crew (Bandana, Blue) [DNT]"] = {
1309393,
},
["Tortollan Eyepatch [DNT]"] = {
1309396,
},
["EXP de travesía de laberinto"] = {
1309409,
},
["[DNT] Torch 2. Blue Flame"] = {
1309411,
},
["Remolino virulento"] = {
1309415,
1309416,
},
["[DNT] Reverse Frog Missile"] = {
1309417,
},
["[DNT] Frog Storm"] = {
1309419,
1309650,
},
["[DNT] Plinth 2. Blue Flame"] = {
1309424,
},
["[DNT] Use Charm Indicator"] = {
1309427,
},
["[DNT] Miniboss Totem Check For Achievement Aura"] = {
1309433,
},
["Fragmento de escudo de portador de la Luz"] = {
1309434,
1309441,
1309526,
1309682,
},
["Nightmare I [DNT]"] = {
1309444,
},
["Hard I [DNT]"] = {
1309447,
},
["Nightmare II [DNT]"] = {
1309448,
},
["Hard II [DNT]"] = {
1309449,
},
["Nightmare III [DNT]"] = {
1309453,
},
["Hard III [DNT]"] = {
1309456,
},
["[DNT] Naga Boss - Entrance Spell 01 - Jump"] = {
1309458,
},
["Recoger edredón de Arroyo de la Luna enmarcado"] = {
1309460,
},
["Recoger cesta floral de Granja Jansen"] = {
1309464,
},
["Recoger mecedora de Colina del Centinela"] = {
1309466,
1309492,
},
["Recoger juguera de Huerto Demont"] = {
1309469,
},
["Derrame nocivo"] = {
1309471,
},
["Recoger farol de cosecha de Páramos de Poniente"] = {
1309473,
},
["Recoger silla de montar de Establos Maxwell"] = {
1309475,
},
["Recoger tractor Llave Dinamométrica"] = {
1309477,
},
["Recoger alfombra tejida de otoñal de Saldean"] = {
1309479,
},
["Recoger trío de calabazas de Granja Cejade"] = {
1309481,
},
["Recoger fila de maíz de Granja Molsen"] = {
1309484,
},
["Recoger hiedra insidiosa de Antiguo Arroyo de la Luna"] = {
1309486,
},
["Recoger cobertizo de granjero de Páramos de Poniente"] = {
1309489,
},
["Recoger ventana diurna de Antiguo Arroyo de la Luna"] = {
1309494,
},
["Reflejos refractivos"] = {
1309497,
},
["Piedras de veneno ascendentes"] = {
1309508,
},
["[DNT] Naga Boss - Entrance Spell 01 - Landing"] = {
1309510,
},
["[DNT] Naga Boss - Entrance Spell 02"] = {
1309516,
},
["Extraño"] = {
1309519,
},
["[DNT] Inverted Infusion Totem"] = {
1309528,
},
["[DNT] Devolving"] = {
1309537,
1309538,
1313161,
},
["[DNT] Naga Boss - Entrance Spell 03"] = {
1309542,
1309543,
},
["[DNT] Null Space Entry"] = {
1309560,
1309561,
},
["Paquete de niebloemblemas de héroe ligado a la tropa"] = {
1309600,
},
["Paquete de niebloemblemas de veterano ligado a la tropa"] = {
1309609,
},
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["Ira del hash'ey"] = {
1309632,
},
["Limpieza de peces"] = {
1309656,
},
["Recoger mural \"Mirada maldita de Ula'tek\""] = {
1309657,
},
["Recoger barricada de defensor venenosa"] = {
1309683,
},
["Invoca al mutagenitor amenazante - Solo sonido"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["Marca de Halazzi"] = {
1309717,
},
["Mutación virulenta"] = {
1309738,
1309742,
1310544,
1310554,
1310555,
1312487,
1312496,
1312565,
},
["[DNT] Speach Blocker"] = {
1309743,
},
["Arrodillarse y sujetar antorcha"] = {
1309750,
},
["Veneno mutagénico"] = {
1309758,
1309759,
1309953,
1309956,
1309959,
1310498,
1310691,
},
["Justicia de la Luz"] = {
1309762,
1309766,
1309782,
},
["Refracción"] = {
1309786,
1309787,
},
["Refracción amplificada"] = {
1309793,
},
["Tame Beast - DEBUG"] = {
1309800,
},
["Restos perturbadores"] = {
1309802,
1310094,
1310095,
},
["Ping Commander [DNT]"] = {
1309815,
},
["Push Loot - Corrosive Coin [DNT]"] = {
1309817,
},
["Blessed Victory [DNT]"] = {
1309825,
},
["Victoria bendita"] = {
1309826,
1309827,
},
["Rastro de Halazzi"] = {
1309828,
},
["Talismán de fuerza de Nalorakk"] = {
1309830,
},
["Plumas de Akil'zon"] = {
1309831,
},
["Base para recuerdos"] = {
1309839,
},
["Rito de llama de Jan'alai"] = {
1309844,
},
["Saeta mortal"] = {
1309845,
1315058,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["Sigilo del eclipse inminente"] = {
1309868,
},
["Baila a la vista de todos"] = {
1309902,
1309904,
},
["Evitar el final"] = {
1309909,
1309963,
},
["Componente de ritual"] = {
1309910,
},
["Starvation Effigy FX"] = {
1309911,
},
["[DNT] Tokens"] = {
1309912,
},
["<DNT> Enter Follower Dungeon - Altar of Fangs"] = {
1309915,
},
["Rugido frígido"] = {
1309919,
},
["[DNT] [NYI] Consecutive Bounce Count"] = {
1309920,
},
["[DNT] Fungal Missile"] = {
1309921,
1309922,
},
["Aplicando componente"] = {
1309923,
},
["Recoger recuerdos cautivadores del mar"] = {
1309929,
},
["Guillotinado"] = {
1309940,
1309944,
},
["Recoger tubo de pergamino tortollano protegido"] = {
1309942,
},
["Invierno crudo"] = {
1309947,
1309951,
1309964,
},
["Recoger primer borrador de buscador"] = {
1309948,
},
["[DNT] MawPowerTest"] = {
1309954,
},
["Limpiando derrames de cera"] = {
1309960,
},
["Cera limpiada"] = {
1309961,
},
["[DNT] Ping Wax Sculptor: Cool Rock [cost: 1]"] = {
1309966,
},
["[DNT] Ping Wax Sculptor: Boot [cost: 1]"] = {
1309968,
},
["[DNT] Ping Wax Sculptor: Cooler Rock [cost: 1]"] = {
1309971,
},
["[DNT] Ping Wax Sculptor: Cheese [cost: 1]"] = {
1309972,
},
["[DNT] Ping Wax Sculptor: Goblet [cost: 1]"] = {
1309974,
},
["[DNT] Spirit Cosmetic"] = {
1309977,
1310223,
},
["Perturbar huesos"] = {
1309983,
},
["[DNT] Summon Cursed Spirit"] = {
1309984,
},
["[DNT] Summon Uncursed Spirit"] = {
1309985,
},
["Elixir de mutación"] = {
1310012,
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["Ayuda del guardián ancestral"] = {
1310018,
},
["Persecución enloquecida"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["Ruptura de reliquia"] = {
1310027,
1310028,
1310031,
1311587,
},
["Máscara espeluznante"] = {
1310032,
},
["Teletransportarse al abandonar combate"] = {
1310035,
1310036,
1310037,
1310634,
},
["Teletransportarse cuando el encuentro es exitoso"] = {
1310038,
1310039,
1310040,
},
["Cebo espeluznante"] = {
1310061,
},
["[DNT] Necro Fade"] = {
1310065,
},
["Invocar al enjambre"] = {
1310082,
1310083,
},
["Plaga cría ácida"] = {
1310088,
},
["Explosión mácula"] = {
1310105,
},
["Daakajin Health Trigger"] = {
1310108,
},
["Baluarte Amani del Norte"] = {
1310125,
},
["Bengala de rastreo"] = {
1310127,
1310130,
},
["[DNT] Book Channel"] = {
1310135,
},
["Puesto de Avanzada Amani del Este"] = {
1310136,
},
["[DNT] Cutscene Viewed"] = {
1310145,
},
["[DNT] Flightmaster Interact"] = {
1310172,
1310174,
1310175,
1310176,
1310177,
1310178,
},
["Conjunto: Atuendo sombrío de cazador de brujas"] = {
1310182,
},
["Conjunto: Atuendo forestal de cazador de brujas"] = {
1310187,
},
["Conjunto: Atuendo ensangrentado de cazador de brujas"] = {
1310188,
},
["Flanquear"] = {
1311848,
1311849,
},
["Conjunto: Atuendo de marfil de cazador de brujas"] = {
1310192,
},
["Recoger tapete de BlizzCon"] = {
1310204,
},
["[DNT] Spirit Walk Cover"] = {
1310217,
},
["Altar de corrosión"] = {
1310218,
},
["[DNT] Check Cursed Status"] = {
1310220,
},
["Desafío a la naturaleza"] = {
1310224,
},
["[DNT] Warm Hands"] = {
1310231,
},
["Piedra de hogar del nacido en enjambre"] = {
1310234,
},
["[DNT] Zul'jan Mod Scale"] = {
1310235,
},
["[DNT] Zul'jan Remove Mod Scale"] = {
1310237,
},
["Transformación de piedra de hogar del nacido en enjambre"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["Recongelación veloz"] = {
1310248,
},
["Espada fénix luminiscente"] = {
1310252,
1310255,
1310258,
},
["Mezcla sin terminar"] = {
1310259,
},
["[DNT] Herald Boss - Player Effects"] = {
1310273,
},
["[DNT] Herald Boss - Entrance Spell 01 - Boss Cast"] = {
1310279,
},
["Llamas de Ula'tek"] = {
1310287,
},
["[DNT] Herald Boss - Entrance Spell 02 - Boss Void Visual"] = {
1310298,
},
["Botín de engendro"] = {
1310312,
},
["Vacío sanador"] = {
1310324,
},
["Cancelar escenas"] = {
1310351,
},
["Atrofia tóxica"] = {
1310358,
1310547,
1310666,
1310974,
},
["Las Bóvedas de Atal'Utek"] = {
1310359,
},
["Deuda de sangre"] = {
1310372,
},
["Misiones repetibles"] = {
1310375,
},
["[DNT] 12.1 - Housing - Endeavor - The Ringing Deeps - Teleport (REM)"] = {
1310379,
1313457,
1313458,
1313464,
1313465,
},
["Mod velocidad 100%"] = {
1310383,
},
["Conjunto: Uniforme de chef ejecutivo"] = {
1310399,
},
["Recoger sello de Kith'ix"] = {
1310400,
},
["Zarcillo de horror retorcido"] = {
1310404,
1310446,
1310830,
},
["Conjunto: Uniforme de asistente de chef"] = {
1310405,
},
["Conjunto: Uniforme de chef parrillero"] = {
1310406,
},
["Conjunto: Uniforme de chef pastelero"] = {
1310409,
},
["Conjunto: Uniforme de chef de salsas"] = {
1310410,
},
["Conjunto: Uniforme de chef principal"] = {
1310411,
},
["Poder devastador"] = {
1310414,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["Establecer como amistoso"] = {
1310432,
},
["Runa vantus: Nymrissa Clamaolas"] = {
1310437,
1310439,
},
["Desengendrar"] = {
1310453,
},
["Desvanecer"] = {
1310455,
},
["Spirit Burst [DNT]"] = {
1310464,
},
["[DNT] Channel Necromancy"] = {
1310465,
},
["Luz inferior de Jan'alai"] = {
1310471,
},
["[DNT] Enervating Chill Blocker"] = {
1310472,
},
["[DNT] Fear the Light"] = {
1310475,
},
["Fragmentos explosivos"] = {
1310487,
1310488,
1310489,
},
["Cascada tóxica"] = {
1310511,
},
["[DNT] Cancel Jeytha Aura"] = {
1310537,
1310538,
1310539,
1310540,
1310541,
1310542,
},
["Restablecer combate contra Mannoroth"] = {
1310545,
},
["El llamado de los skardyn"] = {
1310549,
},
["Barniz venenoso de conquistador"] = {
1310575,
},
["Laca venenosa de conquistador"] = {
1310578,
},
["[DNT] Cancel Eligible for Storytime"] = {
1310618,
},
["Arsenal: Armas del Equipo Siete Exploradores"] = {
1310620,
},
["Send Event - Boon Missile"] = {
1310626,
},
["[DNT] Icy Ghost Aura"] = {
1310635,
},
["Campo de Entrenamiento"] = {
1310637,
},
["[DNT] Spawn In Ice Block"] = {
1310664,
},
["Preparar sangre"] = {
1310665,
},
["Preparar fuego"] = {
1310670,
},
["Preparar sombra"] = {
1310672,
},
["Reclutamiento gélido"] = {
1310674,
1310682,
1310688,
},
["[DNT] Herald Boss - Entrance Spell 03 - Boss Essence Visual"] = {
1310685,
},
["Carcaj del Equipo Siete Exploradores"] = {
1310689,
},
["Choques estáticos"] = {
1310692,
1310693,
},
["Resonancia malévola"] = {
1310732,
1310733,
1310734,
1310744,
1312132,
},
["[DNT]Bronze Affix Block Marker"] = {
1310743,
},
["[DNT] Arrow Renderer"] = {
1310749,
},
["[DNT] Arrow"] = {
1310750,
},
["Energía necrótica"] = {
1310756,
1310757,
1310758,
},
["Ráfaga virulenta"] = {
1310763,
},
["Recoger lágrima de Jan'alai"] = {
1310768,
},
["Llevando una lágrima de Jan'alai"] = {
1310771,
1327707,
},
["Aperitivo crujiente"] = {
1310824,
1310825,
},
["Piedra de hogar de madera maldita"] = {
1310840,
},
["[DNT] Corrosive UI Test"] = {
1310896,
},
["Sopa suntuosa"] = {
1310952,
1310955,
},
["Pegote sabroso"] = {
1310956,
1310957,
},
["Recoger alfombra de piel de zhevra"] = {
1310965,
},
["Completaste la misión Desbloqueo de piedra de veneno"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["Postre tembloroso"] = {
1310977,
1310978,
},
["Aro de muerte"] = {
1310985,
1310986,
1310987,
1310988,
},
["Máscara de loa de los osos"] = {
1311005,
},
["Máscara de loa de los linces"] = {
1311006,
},
["Máscara de loa de los dracohalcones"] = {
1311008,
},
["[DNT] Toss Ball"] = {
1311009,
},
["[DNT] Herald Boss - Entrance Spell 06 - Boss Landing Jump"] = {
1311013,
},
["[DNT] Herald Boss - Entrance Spell 06 - Boss Landing Finish"] = {
1311016,
},
["Pesca maldita"] = {
1311030,
},
["[DNT] Malacrass Mask"] = {
1311036,
},
["Poseer a Hoji"] = {
1311066,
1311078,
},
["Recoger tomo de Uldaman antiguo"] = {
1311069,
},
["Recoger estatua de Uldaman rota"] = {
1311071,
},
["[DNT] I dropped you"] = {
1311076,
},
["Clavo filoso"] = {
1311136,
},
["[DNT] I dropped you 2.0"] = {
1311188,
},
["[DNT] Energy To Zero"] = {
1311538,
},
["Conjunto: Equipo de cabeza negro de narrador"] = {
1311548,
},
["Conjunto: Equipo de cabeza oscuro de narrador"] = {
1311549,
},
["Conjunto: Equipo de cabeza verde de narrador"] = {
1311550,
},
["Conjunto: Equipo de cabeza carmesí de narrador"] = {
1311552,
},
["Conjunto: Equipo de cabeza azul de narrador"] = {
1311553,
},
["Conjunto: Equipo de cabeza marrón de narrador"] = {
1311554,
},
["Conjunto: Equipo de cabeza blanco de narrador"] = {
1311555,
},
["Zul'jan"] = {
1311566,
},
["[DNT] Credit Visual Cover"] = {
1311577,
},
["[DNT] Credit Visual"] = {
1311578,
},
["Vena de añublo"] = {
1311600,
1311602,
1311609,
1317955,
},
["[DNT] AI Controller"] = {
1311636,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Invocar altar de abismo"] = {
1311713,
},
["Orbe de la perturbación"] = {
1311726,
1311747,
1311750,
1311752,
},
["Explosión perturbadora"] = {
1311730,
},
["Manos desempolvantes"] = {
1311761,
},
["Invocar arquero esquelético"] = {
1311773,
},
["Erupción de huesos"] = {
1311774,
1311775,
},
["Maldición de cooperación"] = {
1311795,
1311798,
1311800,
},
["Controlador de vínculo de máscara"] = {
1311796,
},
["Administrador de batalla"] = {
1311811,
1311813,
1311816,
},
["Recoger hilo veneno"] = {
1311824,
},
["Recoger glóbulo venenoso"] = {
1311828,
},
["Recoger hongo de Atal'Utek acre"] = {
1311831,
},
["Recoger hiedra de Atal'Utek"] = {
1311833,
},
["Anillo de sangre"] = {
1311843,
1311861,
1311867,
1330825,
1330826,
1330827,
},
["Animar carnicero"] = {
1311846,
1311847,
},
["[DNT] Birth"] = {
1311856,
1313987,
1313988,
1313989,
1313990,
1314006,
1314008,
1322690,
1322691,
1322692,
1322693,
1322694,
},
["Recoger pergamino de pared de ritual inquietante"] = {
1311878,
},
["[DNT] THIS IS A TEST"] = {
1311905,
},
["Oleadas oscuras"] = {
1311923,
1311933,
},
["Piedra de hogar de hilasombras"] = {
1311934,
},
["Ingresar al modo historia de la banda del Abismo Venenoso"] = {
1311939,
},
["Recoger alijo corrosivo"] = {
1311944,
},
["[DNT]Targeting CD"] = {
1311959,
},
["Atiborramiento hedónico"] = {
1311969,
},
["Recoger historia del primer Jefe de Guerra"] = {
1311970,
1311972,
},
["[DNT] Exit Vehicle Teleport"] = {
1311990,
1311991,
},
["[DNT] Cancel Staff"] = {
1311993,
1311994,
1311995,
1311996,
},
["Fase 02 completada"] = {
1312000,
},
["Random Doomscale Egg Dunk Emote"] = {
1312001,
},
["[DNT] Dust-Hands [Marker]"] = {
1312003,
},
["[DNT] Highlight Drop Icon"] = {
1312004,
},
["[DNT] Clear Dust-Hands [Marker]"] = {
1312005,
},
["[DNT] Cancel Force Visible"] = {
1312006,
},
["[DNT] Cancel Carry Auras"] = {
1312014,
},
["Luz de Jan'alai"] = {
1312018,
},
["[DNT] Shielded by Darkness"] = {
1312023,
},
["Rugido de alma"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["Choque de fuego"] = {
1312030,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["Cascada de fuego"] = {
1312068,
1312072,
1312073,
1312075,
1312076,
1312077,
},
["Primera transición"] = {
1312088,
1312094,
},
["[DNT] Wave Event bypass"] = {
1312100,
},
["Velo espiritual"] = {
1312131,
},
["Anular color de barra de maná - Sagrado"] = {
1312135,
},
["[DNT] No More Spells"] = {
1312136,
},
["Ácidos explosivos"] = {
1312138,
1312139,
1312140,
1312141,
1312142,
1312143,
},
["Embate del despertar"] = {
1312146,
1312148,
},
["[DNT]Summon Half-Finished Mummy"] = {
1312147,
},
["Yema rancia"] = {
1312150,
},
["Recoger atrapasueños infundido con ánima"] = {
1312186,
},
["[DNT] Shovel"] = {
1312239,
},
["[DNT] Lantern"] = {
1312247,
},
["Recoger pilón templeluz escudado"] = {
1312254,
},
["Dummy Cast on Area Trigger Creator"] = {
1312263,
},
["[DNT] Lighting"] = {
1312265,
},
["[DNT] Break Stone"] = {
1312322,
1312323,
},
["[DNT]Hoji Whirlwind"] = {
1312349,
},
["[DNT]Hoji Roll"] = {
1312350,
},
["[DNT]Hoji Confused"] = {
1312351,
},
["[DNT] DEBUG"] = {
1312365,
},
["Revestimiento miasmático"] = {
1312366,
},
["Espadas divinas"] = {
1312377,
1312379,
1312382,
1312383,
},
["Actitud de ataque"] = {
1312389,
},
["Purga de las bóvedas"] = {
1312393,
},
["Escudo imperfecto"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["Sobrecarga de motor"] = {
1312418,
},
["Seguidor de la máscara"] = {
1312419,
1312422,
},
["[DNT] Shadow Tumor Lockout"] = {
1312421,
},
["Detonación sísmica"] = {
1312423,
1312481,
1313027,
1313484,
},
["Infusión definitiva [PH]"] = {
1312426,
},
["Teletransportar"] = {
1312470,
1327183,
1327188,
1327191,
1327194,
1327196,
1327198,
},
["Preparar teletransporte"] = {
1312471,
1315411,
},
["[DNT] Teleport - 1a"] = {
1312494,
},
["[DNT] Teleport - 2a"] = {
1312497,
},
["[DNT] Teleport - 2b"] = {
1312498,
},
["[DNT] Teleport - 2c"] = {
1312499,
},
["[DNT] Teleport - 3a"] = {
1312500,
},
["[DNT] Teleport - 3b"] = {
1312501,
},
["[DNT] Teleport - 3c"] = {
1312502,
},
["[DNT] Teleport - 3d"] = {
1312503,
},
["[DNT] Teleport - 3e"] = {
1312504,
},
["[DNT] Wave Aimer"] = {
1312568,
},
["Embalsamar"] = {
1312569,
},
["[DNT] Targeted"] = {
1312601,
},
["Ula'tek Death Cosmetic"] = {
1312638,
},
["[DNT] Shadow Door"] = {
1312652,
},
["[DNT] Poison Door"] = {
1312654,
},
["[DNT] Absorb Souls"] = {
1312691,
1312703,
1312708,
1312711,
},
["[DNT] F Off Centaurs"] = {
1312742,
},
["Recoger pantalla holográfica templeluz decorativa"] = {
1312748,
},
["[DNT] VFX Ghost Gas"] = {
1312750,
},
["Cercenado"] = {
1312815,
},
["[DNT] Beacon"] = {
1312831,
},
["[DNT] Use Reagent Indicator"] = {
1312837,
},
["[DNT] Reagent Applied"] = {
1312844,
},
["Ordenar a ensamblajes"] = {
1312848,
1312911,
},
["Ritual de embalsamamiento"] = {
1312850,
},
["Recoger vela de Halloween simple"] = {
1312906,
},
["Puerta de alma"] = {
1312937,
},
["Recoger vela de Halloween encantada"] = {
1312941,
},
["Recoger vela Hiel de corazón"] = {
1312944,
},
["Recoger espantapájaros espeluznante"] = {
1312952,
},
["Recoger calabaza iluminada con velas sonriente"] = {
1312960,
},
["Recoger calabaza sonriente apagada"] = {
1312978,
},
["Observándote"] = {
1312989,
},
["Recoger sombrero de bruja con hebillas"] = {
1312990,
},
["Cólera impetuosa"] = {
1312998,
},
["Recoger cráneo iluminado potenciado eternamente"] = {
1313001,
},
["Recoger marcas de ritual de Hiel de corazón"] = {
1313004,
},
["Recoger estandarte de Hiel de corazón resplandeciente"] = {
1313006,
},
["Recoger atrapamuertes Hiel de corazón elaborado"] = {
1313008,
},
["Recoger atrapamuertes Hiel de corazón"] = {
1313011,
},
["Visual de roca"] = {
1313032,
1313485,
},
["Recoger estandarte templeluz colgante"] = {
1313036,
},
["Recoger torre holográfica templeluz"] = {
1313038,
},
["Recoger barricada holográfica templeluz"] = {
1313040,
},
["Recoger parapeto holográfico templeluz"] = {
1313042,
},
["Recoger escudo holográfico templeluz"] = {
1313045,
},
["Recoger altar de piedra dorado"] = {
1313048,
},
["Recoger forjaluz resplandeciente"] = {
1313050,
},
["Recoger farol de argunita colgante"] = {
1313052,
},
["Recoger aplique de argunita"] = {
1313054,
},
["Recoger lámpara de argunita de pie"] = {
1313056,
},
["Recoger banco de trabajo de artesano de Eredath"] = {
1313058,
},
["Recoger almacenamiento de cristal de argunita"] = {
1313060,
},
["Recoger suministros de argunita en bruto"] = {
1313062,
},
["Recoger suministros de argunita tallada"] = {
1313064,
},
["Recoger lata templeluz resplandeciente"] = {
1313066,
},
["Recoger piedra de molienda templeluz resplandeciente"] = {
1313068,
},
["Recoger faro de regreso templeluz"] = {
1313070,
},
["Recoger consola de control templeluz"] = {
1313073,
},
["Recoger réplica de la Corona del Triunvirato"] = {
1313075,
},
["Recoger cristal de argunita dorado"] = {
1313077,
},
["Recoger cristal de argunita celadón"] = {
1313079,
},
["Recoger cristal de argunita amatista"] = {
1313081,
},
["Recoger mosaico de empírium reforzado"] = {
1313083,
},
["Recoger rollo de tejido de luz decorativo"] = {
1313085,
},
["Recoger anillo de maná solar"] = {
1313087,
},
["Recoger estandarte templeluz ceremonial"] = {
1313089,
},
["Recoger mesa de trabajo de Eredath"] = {
1313091,
},
["[DNT] No Spells After Fight"] = {
1313122,
},
["Unidad oscura"] = {
1313123,
1313125,
1313126,
},
["Regreso de Vindicaar"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["Sellado por veneno"] = {
1313135,
},
["Recoger sombrero de bruja con arañas"] = {
1313159,
},
["Recoger cubo de manzanas"] = {
1313172,
},
["Recoger calabaza gritona iluminada con velas"] = {
1313175,
},
["Recoger calabaza de ogro iluminada con velas"] = {
1313177,
},
["Recoger cubo lleno de caramelos"] = {
1313179,
},
["Recoger calabaza gritona apagada"] = {
1313181,
},
["Recoger calabaza de ogro apagada"] = {
1313184,
},
["Recoger marcas de ritual de Hiel de corazón elaboradas"] = {
1313186,
},
["Recoger santuario de Hiel de corazón ominoso"] = {
1313188,
},
["Recoger círculo de piedra de Hiel de corazón"] = {
1313190,
},
["Recoger estandarte de Hiel de corazón"] = {
1313192,
},
["Marca de Ula'tek"] = {
1313213,
},
["[DNT] Vignette - Anise Bromel"] = {
1313214,
},
["[DNT] Vignette - Katarina Ovinya"] = {
1313215,
},
["Recoger efigie de Hiel de corazón amenazante"] = {
1313216,
},
["[DNT] Cycle Scenario Propping"] = {
1313251,
},
["Machacador tallado en piedra"] = {
1313280,
},
["Saltonírico otoñal"] = {
1313284,
},
["[DNT] Teach Flightpaths"] = {
1313285,
},
["Kill Credit: Ula'tek Defeated"] = {
1313308,
},
["Bosque de Cardoverde"] = {
1313323,
},
["Páramo de la Corte de la Noche"] = {
1313325,
},
["Amparo Umbrío"] = {
1313326,
1318344,
1318345,
},
["Expedición de Estelagris"] = {
1313327,
},
["Caldero fataliescama"] = {
1313355,
},
["Vigía de los bosques Garra sombría"] = {
1313363,
},
["Gracia divina"] = {
1313377,
1313427,
1313430,
},
["Recoger Pepe espantapájaros"] = {
1313383,
},
["Recoger cabeza espeluznante de El Jinete decapitado"] = {
1313385,
},
["Sangre diluida"] = {
1313422,
1314178,
1314273,
},
["Conjunto: Atuendo de contrabandista de Drustvar"] = {
1313434,
},
["Conjunto: Atuendo de contrabandista Marunido"] = {
1313435,
},
["Conjunto: Atuendo de contrabandista del muelle"] = {
1313436,
},
["Conjunto: Atavío de vigía de la aldea"] = {
1313437,
},
["[DNT] Fresh Meat Blood Decal"] = {
1313441,
},
["Puñado de golosinas"] = {
1313454,
},
["[DNT] Soloability Active"] = {
1313466,
},
["[DNT] VFX Ghost Gas Red"] = {
1313468,
},
["Víbora escamacorrupta estridente"] = {
1313473,
},
["Arremetida de taladro"] = {
1313492,
1313498,
1313501,
1313581,
1313631,
1313634,
1313637,
1320759,
},
["Holocruce draenei"] = {
1313520,
},
["Forjaluz resplandeciente"] = {
1313521,
},
["Banco de trabajo de artesano de Eredath"] = {
1313522,
},
["Rollo de tejido de luz decorativo"] = {
1313524,
},
["Lata templeluz resplandeciente"] = {
1313525,
},
["Farol de argunita colgante"] = {
1313526,
},
["Faro de regreso templeluz"] = {
1313527,
},
["Veneno ingerido"] = {
1313529,
},
["Expulsión ácida"] = {
1313531,
},
["Pesadillas ambulantes"] = {
1313564,
1313565,
1313567,
},
["Demolición de rocas"] = {
1313573,
},
["[DNT] Chop Wood"] = {
1313590,
},
["Recoger hongo de ánima feérico"] = {
1313595,
},
["[DNT] Storyteller Idle"] = {
1313599,
1332147,
1332148,
1332149,
1332210,
},
["[DNT] Begin Storyteller Encounter"] = {
1313600,
},
["Conjunto: Jubón otoñal del Proveedor"] = {
1313607,
},
["Conjunto: Atuendo formal del Proveedor"] = {
1313608,
},
["Conjunto: Jubón azul marino del Proveedor"] = {
1313609,
},
["Conjunto: Jubón roble del Proveedor"] = {
1313610,
},
["Conjunto: Jubón gris azulado del Proveedor"] = {
1313611,
},
["Conjunto: Jubón borravino del Proveedor"] = {
1313612,
},
["[DNT] Bar Sweep"] = {
1313635,
},
["Recoger fachada de la granja de Páramos de Poniente otoñal"] = {
1313651,
},
["Recoger fachada de la granja de Páramos de Poniente primaveral"] = {
1313655,
},
["Recoger ventana nocturna de Antiguo Arroyo de la Luna"] = {
1313663,
},
["Hechizo genérico"] = {
1313755,
1313966,
},
["Veneno hirviente"] = {
1313757,
1313758,
1315342,
1315343,
},
["Garfas de Akil'zon"] = {
1313759,
1313761,
1319080,
1319081,
},
["Peste infecta"] = {
1313769,
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
1313781,
1313782,
},
["Zancudo fúngico portaesporas"] = {
1313788,
},
["Basura mágica"] = {
1313800,
},
["Integridad de la barrera"] = {
1313802,
},
["Drenar barrera"] = {
1313803,
1313804,
},
["J'imothy"] = {
1313813,
},
["Engendrar bolsa antigua de Keyper"] = {
1313829,
1313830,
},
["Bajo llave"] = {
1313845,
},
["Presteza de Akil'zon"] = {
1313862,
1313937,
},
["[DNT] Sack Hold"] = {
1313869,
},
["[DNT] Storyteller Dissolve"] = {
1313870,
1323576,
},
["[DNT] Carry Book Stack"] = {
1313872,
},
["[DNT] Necromancer Spawn"] = {
1313874,
1313942,
},
["Ferocidad de Nalorakk"] = {
1313875,
1313938,
},
["[DNT] Barrel Hold"] = {
1313877,
},
["[DNT] Dread Bolt"] = {
1313909,
},
["[DNT] set seat 1 - 01 AH"] = {
1313930,
},
["Alivio de fatiga"] = {
1313931,
1313934,
},
["[DNT] Check and Set Passenger Type"] = {
1313933,
},
["[DNT] Necromancer Idle"] = {
1313976,
1314388,
},
["[DNT] set seat 1 - 02 Mailbox"] = {
1313999,
},
["[DNT] set seat 1 - 03 Vendor/Repair"] = {
1314000,
},
["[DNT] set seat 1 - 04 Transmog"] = {
1314001,
},
["[DNT] Plague Froth"] = {
1314155,
},
["Rastreador leal de destripador"] = {
1314164,
},
["Bollomotor de motocrós caliente 4000"] = {
1314165,
},
["Bollomotor de motocrós caliente 4200"] = {
1314166,
},
["Bollomotor de motocrós caliente 4400"] = {
1314168,
},
["Bollomotor de motocrós caliente 4600"] = {
1314169,
},
["Mensajero de inquisidor"] = {
1314175,
},
["Aterraplaneador cinéreo"] = {
1314189,
},
["Recoger zarzas nathrianas crecidas"] = {
1314217,
},
["Recoger zarzas nathrianas bifurcadas"] = {
1314219,
},
["Recoger raíz de zarza nathriana grande"] = {
1314221,
},
["Recoger raíz de zarza nathriana pequeña"] = {
1314223,
},
["Recoger zarza nathriana frondosa"] = {
1314225,
},
["Recoger cercado de zarzas nathrianas"] = {
1314227,
},
["Recoger pino solitario de Bosque del Flagelo"] = {
1314229,
},
["Recoger topiaria esférica nathriana"] = {
1314231,
},
["Recoger roble manchapecado nathriano"] = {
1314233,
},
["Recoger arbusto manchapecado nathriano"] = {
1314235,
},
["Recoger zarparbusto nathriano quemado por el brillo"] = {
1314237,
},
["Recoger raíz nathriana quemada por el brillo"] = {
1314239,
},
["Recoger arbusto de hiedras manchapecado nathriano"] = {
1314241,
},
["Recoger arbusto pegapecados de Pantano del Fin"] = {
1314243,
},
["Recoger floración de ánima de Pantano del Fin"] = {
1314245,
},
["Recoger pudrecasco fúngico nathriano"] = {
1314247,
},
["Recoger rosa pálida nathriana"] = {
1314249,
},
["Recoger hojarbusto nathriano grande"] = {
1314251,
},
["Recoger crecimiento nathriano de raíces de rubí"] = {
1314253,
},
["[DNT] set seat 2 - 01 AH"] = {
1314268,
},
["[DNT] set seat 2 - 02 Mailbox"] = {
1314270,
},
["[DNT] set seat 2 - 03 Vendor/Repair"] = {
1314271,
},
["[DNT] set seat 2 - 04 Transmog"] = {
1314272,
},
["[DNT] Naga - Cosmetic Eating"] = {
1314275,
},
["[DNT] Radiance"] = {
1314276,
1314277,
},
["Quemado hasta las cenizas"] = {
1314283,
},
["[DNT] Dissolving"] = {
1314284,
},
["Conducto de viento espiritual"] = {
1314332,
},
["Cuerda antigua"] = {
1314334,
1314360,
},
["Potenciación maligna"] = {
1314345,
},
["Conducto de tierra espiritual"] = {
1314346,
},
["Conducto de fuego espiritual"] = {
1314350,
1314351,
1327390,
1327392,
1327393,
1327394,
},
["Conducto de niebla espiritual"] = {
1314353,
1314355,
},
["Recoger lámpara de muro de ánima feérico"] = {
1314361,
},
["Sudario de Halazzi"] = {
1314367,
1314389,
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["Golpe de halcón"] = {
1314402,
1315111,
1315115,
},
["Recoger sombrarbusto de Sombraluna pequeño"] = {
1314477,
},
["Recoger arbusto de Valuun sobrecrecido"] = {
1314479,
},
["Recoger hojaescama del Barrizal Frondoso"] = {
1314481,
},
["Recoger borraja madura"] = {
1314483,
},
["Recoger árbol de haya de Embaari"] = {
1314485,
},
["Recoger sauce de Sombraluna pálido"] = {
1314487,
},
["Recoger grupo de flores del Pantano Nocturno"] = {
1314490,
},
["Recoger cercado de Karabor curvo"] = {
1314492,
},
["Recoger cercado de Karabor elaborado"] = {
1314494,
},
["Recoger cercado de Karabor"] = {
1314496,
},
["Recoger flores de lirio de las sombras"] = {
1314498,
},
["Recoger vaina brillante de penumbra"] = {
1314500,
},
["Recoger árbol de haya de Karabor"] = {
1314502,
},
["Recoger sauce de Sombraluna verdeante"] = {
1314504,
},
["Recoger árbol de haya de Caída de la Luna"] = {
1314506,
},
["[DNT] Fountain Channeling"] = {
1314518,
1314521,
},
["Agregar"] = {
1314571,
1314982,
},
["[DNT] Mod Max Health 99%"] = {
1314595,
},
["Recoger yunque potenciado con ánima"] = {
1314605,
},
["Recoger sigilo de los noctifeéricos restaurado"] = {
1314607,
},
["Recoger flor de farol feérica"] = {
1314610,
},
["Recoger arbusto de arboleda celestial"] = {
1314612,
},
["Recoger estandarte de guerra vulpera"] = {
1314614,
},
["Recoger frondasueño celestial floreciente"] = {
1314616,
},
["Recoger mesa ramalunar feérica"] = {
1314618,
},
["Recoger viñalunar resplandeciente pequeña"] = {
1314620,
},
["Recoger caravana vulpera de madera"] = {
1314622,
},
["Recoger barricada improvisada de nómada dañada"] = {
1314624,
},
["Recoger montón de hojas de arboleda salvaje"] = {
1314626,
},
["Recoger capullo ramalunar feérico"] = {
1314628,
},
["Recoger helecho de arboleda salvaje frondoso"] = {
1314630,
},
["Recoger calabacino de agua transposicionado de nómada"] = {
1314632,
},
["Recoger farol de acero de nómada"] = {
1314634,
},
["Recoger parrilla de fogata de nómada"] = {
1314636,
},
["Recoger trebejos para servir de nómada"] = {
1314638,
},
["Recoger cojín vulpera rojo largo"] = {
1314640,
},
["Recoger buzón vulpera"] = {
1314642,
},
["Recoger cojín redondo de nómada"] = {
1314644,
},
["Recoger pergamino ramalunar feérico"] = {
1314646,
},
["Recoger forja de acero de nómada"] = {
1314648,
},
["Recoger barricada improvisada de nómada fortalecida"] = {
1314650,
},
["Recoger mortero y majadero de nómada"] = {
1314652,
},
["Recoger cuenco para servir cubierto de nómada"] = {
1314654,
},
["Recoger cuenco para servir de nómada"] = {
1314656,
},
["Recoger jarro de piedra de nómada"] = {
1314658,
},
["Recoger juego de cuencos de nómada"] = {
1314660,
},
["Recoger barricada improvisada de nómada reforzada"] = {
1314662,
},
["Recoger percha de águila ratonera vacía"] = {
1314664,
},
["Recoger pergamino vulpera cerrado"] = {
1314666,
},
["Recoger farola de madera de nómada"] = {
1314668,
},
["Recoger calabacino de agua gastado de nómada"] = {
1314670,
},
["Recoger calabacino de agua de nómada"] = {
1314672,
},
["Recoger mesa de madera de nómada"] = {
1314674,
},
["Recoger urna de piedra de nómada"] = {
1314676,
},
["Recoger juego de refrigerios de nómada"] = {
1314678,
},
["Recoger cojín vulpera azul"] = {
1314680,
},
["Recoger cojín vulpera negro"] = {
1314682,
},
["Recoger pimpollo semillaestrella"] = {
1314684,
},
["Recoger semilla silvestre inerte"] = {
1314686,
},
["Recoger caravana vulpera ornamentada"] = {
1314688,
},
["Recoger semilla silvestre colgante"] = {
1314690,
},
["[DNT] Look At - AI - Advert - Kid - Social - Conversation Advertise"] = {
1314706,
},
["[DNT] Kid - Conversation Aura"] = {
1314710,
},
["[DNT] Wander"] = {
1314711,
},
["Conjunto: Atuendo mítico de Rexxar"] = {
1314712,
},
["[DNT] Ritual Summon"] = {
1314714,
1314746,
},
["Caminante bendecido por los loa"] = {
1314715,
},
["Recoger yunque de herrero de caravana"] = {
1314719,
},
["Recoger puerta ramalunar feérica"] = {
1314725,
},
["Recoger árbol de arboleda salvaje reclinado"] = {
1314730,
},
["Recoger hiedra de arboleda salvaje colgante"] = {
1314732,
},
["Recoger ramalunar celestial frondosa"] = {
1314734,
},
["Recoger orquídea celestial reclinada"] = {
1314736,
},
["Recoger círculo de hongo de ánima feérico"] = {
1314738,
},
["[DNT] Big Shield"] = {
1314740,
},
["Agresividad desanclada"] = {
1314745,
1314751,
},
["Armamento de los loa"] = {
1314756,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["Armamento de los loa bendecido"] = {
1314773,
1314812,
1314813,
1314814,
1314815,
1314816,
1314817,
1314818,
1314819,
1314820,
1314821,
},
["Recoger tomo del mar"] = {
1314786,
},
["Recoger origen de la Mano de plata"] = {
1314796,
},
["Recoger una breve historia de los titanes"] = {
1314801,
},
["Conjunto: Aspecto del ente del habitante del bosque"] = {
1314836,
},
["Veneno endurecido"] = {
1314837,
},
["Conjunto: Aspecto del ente del caminante del hielo"] = {
1314839,
},
["Conjunto: Aspecto del ente con ascuas"] = {
1314840,
},
["Conjunto: Aspecto del ente de la aparición de escarcha"] = {
1314841,
},
["[DNT] Teach Taxi Node"] = {
1314843,
},
["Conductos de espíritus de los loa"] = {
1314910,
},
["Cámaras del laberinto"] = {
1314915,
},
["Kindo'Jan"] = {
1314916,
1318593,
},
["Enfurecer ensangrentado"] = {
1314932,
},
["Poder de los loa"] = {
1314933,
},
["[DNT] Burrowing Charge Overflow Cosmetics"] = {
1314949,
},
["[DNT] Set Passenger Type Cooldown Seat 1"] = {
1314966,
},
["[DNT] Set Passenger Type Cooldown Seat 2"] = {
1314967,
},
["[DNT] Storyteller Transform"] = {
1314980,
1314981,
1323665,
1323784,
1323834,
1323835,
},
["Manifestación bajo maleficio"] = {
1315041,
},
["Erupción de peste"] = {
1315048,
1315049,
1315050,
},
["[DNT] Zzyg'ee"] = {
1315081,
},
["Pielférrea de osuno"] = {
1315082,
1315094,
1315096,
},
["Ojo de lince"] = {
1315084,
1315099,
},
["Golpes de halcón"] = {
1315100,
},
["Ojo del lince"] = {
1315121,
},
["Recoger cúmulo de tréboles de Nagrand"] = {
1315126,
},
["Recoger trigo silvestre de Nagrand"] = {
1315128,
},
["Recoger árbol centinela joven"] = {
1315131,
},
["Recoger árbol centinela Gran Magullador"] = {
1315133,
},
["Recoger árbol centinela errante"] = {
1315135,
},
["Recoger roble de fantasmadera maduro"] = {
1315137,
},
["Recoger tocón de roble de fantasmadera"] = {
1315139,
},
["Recoger raíz del árbol centinela"] = {
1315141,
},
["Recoger árbol centinela de Riscopétreo"] = {
1315143,
},
["Recoger lirio de Kalandrios"] = {
1315145,
},
["Recoger planta de vainas de Aborius"] = {
1315147,
},
["Recoger roca musgosa de Gordawg"] = {
1315149,
},
["Recoger hiedra corazón de Nagrand"] = {
1315151,
},
["Recoger árbol centinela de Son Celeste"] = {
1315153,
},
["Recoger parche de césped de Incineratus"] = {
1315155,
},
["[DNT] Gloombomb"] = {
1315157,
},
["Consumido por el resentimiento"] = {
1315202,
},
["Tratado de la matriarca"] = {
1315208,
},
["Alas de la matriarca"] = {
1315209,
},
["Glifo de alas de la matriarca"] = {
1315210,
},
["¡Doble salto!"] = {
1315219,
},
["Interrupción de ataques enemigos"] = {
1315220,
},
["Mantener presionado para lanzar hechizos"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["Regeneración espectral"] = {
1315264,
},
["Oculto por la niebla"] = {
1315266,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["Frenesí caótico"] = {
1315278,
1315279,
1315293,
},
["Impacto caótico"] = {
1315287,
},
["Yunque potenciado con ánima"] = {
1315292,
},
["[DNT] Nightmare Visuals"] = {
1315306,
},
["[DNT] Hold Feed"] = {
1315324,
},
["[DNT] set seat 1 - 00 Empty"] = {
1315329,
},
["[DNT] set seat 2 - 00 Empty"] = {
1315331,
},
["Pergamino ramalunar feérico"] = {
1315335,
},
["Recoger suelo boscoso del Sempibrote"] = {
1315337,
},
["Presa circunvoladora"] = {
1315341,
},
["Espectro tambaleante"] = {
1315370,
1315371,
1315374,
},
["Zyg'ee"] = {
1315373,
},
["[DNT] Ardenweald Screen and Weather Controller Spell - Cast"] = {
1315379,
},
["[DNT] Screen Effect 000"] = {
1315390,
},
["[DNT] Mount"] = {
1315404,
},
["[DNT] Sprite - Talk Loop"] = {
1315407,
},
["[DNT] Drained Vessel"] = {
1315415,
},
["Quest Completed (DNT)"] = {
1315418,
},
["[DNT] Kindo Fanfare"] = {
1315424,
},
["Parrilla de fogata de nómada"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["¡Arrollado!"] = {
1315430,
1315431,
1315432,
},
["[DNT] Broken Vessel"] = {
1315434,
},
["[DNT] Dancing Vessel"] = {
1315438,
1315441,
1315454,
1328399,
},
["Sombrero de bruja con arañas"] = {
1315440,
},
["[DNT] Clone Summoner, Ghostly"] = {
1315442,
},
["Cojín de nómada redondo"] = {
1315445,
},
["Pergamino vulpera cerrado"] = {
1315465,
},
["Forja de acero de nómada"] = {
1315468,
},
["[DNT] Bomb Crate Ping"] = {
1315470,
},
["Deambular"] = {
1315471,
},
["[DNT] Submerge - Emerge Loop"] = {
1315472,
},
["[DNT] Crucible - Void Shrine"] = {
1315477,
1315478,
1315724,
},
["Recoger piraña importada misteriosa"] = {
1315492,
},
["[DNT] Bomb Crate Lit"] = {
1315499,
},
["Manos de los perdidos"] = {
1315509,
},
["[DNT] Clear Cosmetic Auras"] = {
1315522,
},
["Recoger estatua \"Orgullo de Ventormenta\""] = {
1315529,
},
["Spectral Coils"] = {
1315542,
1315543,
1315544,
1315545,
1315546,
1315547,
1315548,
1315549,
1315702,
1315705,
1315706,
},
["Pasos sangrientos"] = {
1315558,
1315559,
1315560,
},
["[DNT] Crucible - Void Shrine Death"] = {
1315658,
},
["Recoger peluche de múrloc amado"] = {
1315668,
},
["Recoger peluche de nutruk amado"] = {
1315670,
},
["Recoger peluche de nutruuuuuuk amado"] = {
1315672,
},
["Recoger peluche de patito suertudo de Lillistrasza"] = {
1315674,
},
["Recoger muñeca de peluche amada"] = {
1315676,
},
["Peluche de patito suertudo de Lillistrasza"] = {
1315691,
},
["Invocar a Zah'ran"] = {
1315704,
},
["Peluche de nutruk amado"] = {
1315719,
},
["Juicio de almas"] = {
1315721,
},
["Peluche de nutruuuuuuk amado"] = {
1315728,
},
["Tiempo de reutilización para el intercambio del asiento derecho"] = {
1315743,
},
["Tiempo de reutilización para el intercambio del asiento izquierdo"] = {
1315745,
},
["Muñeca de peluche amada"] = {
1315757,
},
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["Peluche múrloc amado"] = {
1315766,
},
["Recoger cuadro \"La Goblin Lisa\""] = {
1315776,
},
["Nova de araña"] = {
1315833,
},
["Salto de araña"] = {
1315842,
},
["[DNT] Gnoll - Kicking Loop"] = {
1315860,
},
["<DNT> 12.0.7 Skip"] = {
1315888,
},
["[DNT] Hidden - Void Shrine"] = {
1315945,
1315951,
1316302,
1316309,
},
["Decreto de Shadra"] = {
1315949,
1316401,
1316411,
1316419,
},
["Recoger parrilla a fuego abierto amani"] = {
1315975,
},
["Recoger vela de maleficio amani"] = {
1315977,
},
["Recoger mural amani antiguo"] = {
1315979,
},
["Recoger aplique amani corroído"] = {
1315982,
},
["Recoger canoa amani con colmillos"] = {
1315984,
},
["Recoger botella de licor de Boralus"] = {
1316040,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["Transformación del compañero de Rexxar"] = {
1316093,
},
["Moneda de reabastecimiento de Valdrakken"] = {
1316100,
},
["Aspecto de Misha"] = {
1316155,
},
["Aspecto de Bufar"] = {
1316156,
},
["Recoger placa conmemorativa kyriana"] = {
1316161,
1316245,
},
["Recoger hiedra carmesí arqueada"] = {
1316163,
},
["Recoger raíz carmesí retorcida"] = {
1316165,
},
["Recoger cúmulo fluochampiñón de Drustvar"] = {
1316167,
},
["Recoger tocón de roble carmesí corto"] = {
1316169,
},
["Recoger tumulera marchitada"] = {
1316171,
},
["Recoger repiseta de Drustvar"] = {
1316173,
},
["Recoger pino nevado del Alto"] = {
1316175,
},
["Recoger brujelecho frondoso de Drustvar"] = {
1316177,
},
["Recoger roble carmesí marchitado"] = {
1316179,
},
["Recoger roble carmesí alto"] = {
1316181,
},
["Recoger roble escarlata de Drustvar"] = {
1316183,
},
["Recoger arbusto espinoso escarlata de Drustvar"] = {
1316185,
},
["Recoger tocón de roble corto de Drustvar"] = {
1316187,
},
["Recoger parche de hojas de Drustvar"] = {
1316189,
},
["Recoger montón de hojas de Drustvar"] = {
1316191,
},
["Recoger barril de huesomadera abierto"] = {
1316193,
},
["Recoger púa maldraxxi osificada"] = {
1316195,
},
["Recoger silla de huesomadera con respaldo alto"] = {
1316197,
},
["Recoger cristal de ánima maldraxxi"] = {
1316199,
},
["Recoger dispositivo de escudos maldraxxi"] = {
1316201,
},
["Recoger cráneo de bestia con cuernos maldraxxi"] = {
1316203,
},
["Recoger biblioteca de exánime levitante"] = {
1316205,
},
["Recoger pergamino de exánime suspendido en el aire"] = {
1316207,
},
["Recoger loto elíseo frondoso"] = {
1316209,
},
["Recoger loto del amor elíseo"] = {
1316211,
},
["Recoger florreina elísea glauca"] = {
1316213,
},
["Recoger florestanque elísea escasa"] = {
1316215,
},
["Recoger plumacielo elísea ventobarrido"] = {
1316217,
},
["Recoger arbusto elíseo ventobarrido"] = {
1316219,
},
["Recoger hiedra florida elísea colgante"] = {
1316221,
},
["Recoger arbusto de campanilla elísea exuberante"] = {
1316223,
},
["Recoger campanilla elísea"] = {
1316225,
},
["Recoger lirio elíseo frondoso"] = {
1316227,
},
["Recoger sauce elíseo ventobarrido"] = {
1316229,
},
["Recoger florespiral elísea ventobarrida"] = {
1316231,
},
["Recoger lirio de agua elíseo radiante"] = {
1316233,
},
["Recoger césped elíseo ventobarrido"] = {
1316235,
},
["Recoger frondacielo elíseo"] = {
1316237,
},
["Recoger horno kyriano potenciado con ánima"] = {
1316239,
},
["Recoger mantones estrechos kyrianos"] = {
1316241,
},
["Recoger efigie de auxiliar kyriano"] = {
1316243,
},
["Recoger relicario rúnico kyriano"] = {
1316247,
},
["Recoger estandarte ceremonial kyriano"] = {
1316249,
},
["Recoger plataforma de vidrio ornamentada kyriana"] = {
1316251,
},
["Recoger expositor de alquimia venthyriano"] = {
1316253,
},
["Recoger frasco de ánima de confesor"] = {
1316255,
},
["Recoger biblioteca arqueada de Caída del Pecado"] = {
1316257,
},
["Recoger horca de pecador"] = {
1316259,
},
["Recoger prisión de los Pecadores de Revendreth"] = {
1316261,
},
["Recoger ventana nathriana"] = {
1316263,
},
["Recoger cerca venthyriana"] = {
1316265,
},
["Recoger poste de cerca venthyriana"] = {
1316267,
},
["Recoger mesa de comedor de Caída del Pecado"] = {
1316269,
},
["Recoger ventana pequeña de Amparo Umbrío"] = {
1316271,
},
["[DNT] CustomSpell02 Shadow Channel"] = {
1316283,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Bear - Error"] = {
1316287,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Eagle - Error"] = {
1316292,
},
["[DNT] Drust Monster CustomSpell01"] = {
1316293,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Lynx - Error"] = {
1316294,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - DragonHawk - Error"] = {
1316295,
},
["Recoger estanque de lava obsidiano"] = {
1316298,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
1316301,
},
["[DNT] Hidden Void Shrine"] = {
1316304,
},
["Biblioteca de exánime levitante"] = {
1316306,
},
["[DNT] Void Corpse"] = {
1316312,
},
["[DNT] Clear Interact Blocker"] = {
1316320,
},
["[DNT] Teleport to Lor'themar"] = {
1316321,
},
["Expositor de alquimia venthyriano"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["Aura de autoridad"] = {
1316390,
1316391,
},
["Escarcha paralizadora"] = {
1316448,
1328989,
1332196,
},
["Deliberación de Shadra"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["Castigo de Shadra"] = {
1316499,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["Tormenta sagrada"] = {
1316505,
1316506,
1316507,
1316510,
1316512,
1316816,
},
["[DNT] Push Candy"] = {
1316525,
},
["Recoger tótem chillón ventoaleta"] = {
1316532,
},
["[DNT] NAGA SHRINE - ACTIVATED"] = {
1316538,
1316691,
},
["[DNT] OLD GOD SHRINE - ACTIVATED"] = {
1316539,
1325215,
},
["[DNT] Decomposer Flier Self Channel"] = {
1316546,
},
["Recoger dulcilusiones de Ayada"] = {
1316562,
},
["Recoger Charco de Sentencia de las Celadoras"] = {
1316572,
},
["[DNT] Dream Visuals"] = {
1316593,
},
["Aparecen en"] = {
1316603,
1316605,
1316607,
1316608,
},
["[DNT] Summon Mushroom Pad"] = {
1316627,
1316628,
1316630,
1316684,
},
["[DNT] Storm Channel"] = {
1316629,
1325203,
},
["Recoger mortero y majadero de investigador de ónice"] = {
1316633,
},
["Recoger cajones de suministros de la Liga de Expedicionarios"] = {
1316635,
},
["Recoger globo terráqueo de la Liga de Expedicionarios"] = {
1316637,
},
["Recoger lente de inspección de la Liga de Expedicionarios"] = {
1316639,
},
["Recoger cuerda enrollada de la Liga de Expedicionarios"] = {
1316641,
},
["Recoger cantimplora de la Liga de Expedicionarios"] = {
1316643,
},
["Recoger abanico de cartas de goblins reunidos"] = {
1316645,
},
["Recoger baraja de goblins reunidos"] = {
1316648,
},
["Recoger juego de dados de goblins y grúmel"] = {
1316650,
},
["Recoger dado de cuatro caras de goblins y grúmel"] = {
1316652,
},
["Recoger cubo de suministros de cártel vacío"] = {
1316654,
},
["Recoger cartel de escudo de Minahonda iluminado"] = {
1316656,
},
["Recoger farol de vela de Suramar levitante"] = {
1316658,
},
["Recoger maceta arcoluz de Suramar"] = {
1316660,
},
["Recoger bandeja de festín de Suramar"] = {
1316662,
},
["Recoger tablero de investigación de arcanista."] = {
1316664,
},
["Recoger estatua de tenacidad de la Arboleda de los Sueños"] = {
1316666,
},
["Recoger estatua de ferocidad de la Arboleda de los Sueños"] = {
1316668,
},
["Recoger estatua de equilibrio de la Arboleda de los Sueños"] = {
1316670,
},
["Recoger estatua de recrecimiento de la Arboleda de los Sueños"] = {
1316672,
},
["Recoger aplique de kraken de Canto Tormenta"] = {
1316674,
},
["La sangre de los dioses antiguos"] = {
1316679,
},
["[DNT] Knock Up"] = {
1316738,
},
["Hilos mortales"] = {
1316742,
1316747,
1316750,
1316784,
},
["Maldición de desespero"] = {
1316782,
},
["[DNT] Seasworn Ritual"] = {
1316789,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Area Trigger - Error"] = {
1316817,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Area Trigger - Party Memebr - Error"] = {
1316819,
1320830,
},
["Pisotón divino"] = {
1316820,
1316821,
},
["Oleada de convicción"] = {
1316822,
1316823,
1316824,
1316854,
1316859,
},
["Teleport (On Leave Combat)"] = {
1316834,
1316835,
},
["[DNT] Kill Credit: Potion"] = {
1316845,
},
["[DNT] Idle Aura"] = {
1316856,
},
["[DNT] 12.1.5 Labyrinth - (1) Door - Final Boss Room - Chamber Counter - Visual - 1)"] = {
1316867,
},
["[DNT] Area Trigger Visual Tester"] = {
1316874,
},
["[DNT] 12.1.5 Labyrinth - (2) Door - Final Boss Room - Chamber Counter - Visual - 2)"] = {
1316882,
},
["[DNT] 12.1.5 Labyrinth - (3) Door - Final Boss Room - Chamber Counter - Visual - 3)"] = {
1316883,
},
["[DNT] 12.1.5 Labyrinth - (4) Door - Final Boss Room - Chamber Counter - Visual - 4)"] = {
1316884,
},
["[DNT] 12.1.5 Labyrinth - (5) Door - Final Boss Room - Chamber Counter - Visual - 5)"] = {
1316885,
},
["Las garras del imperio"] = {
1319285,
1319287,
},
["[DNT] 12.1.5 Labyrinth - (6) Door - Final Boss Room - Chamber Counter - Visual - 6)"] = {
1316886,
},
["[DNT] 12.1.5 Labyrinth - (7) Door - Final Boss Room - Chamber Counter - Visual - 7)"] = {
1316887,
},
["[DNT] 12.1.5 Labyrinth - (8) Door - Final Boss Room - Chamber Counter - Visual - 8)"] = {
1316888,
},
["[DNT] 12.1.5 Labyrinth - (9) Door - Final Boss Room - Chamber Counter - Visual - 9)"] = {
1316889,
},
["[DNT] Blood Rain"] = {
1316944,
},
["[DNT] AreaTrigger Spell"] = {
1316948,
},
["[DNT] Hidden - Void Shrine - Complete (Void Missiles)"] = {
1316983,
},
["[DNT] Hidden - Void Shrine - Complete"] = {
1316987,
},
["Marcar como malo"] = {
1316988,
},
["Drust - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1317014,
},
["Golpe crítico maldito por el veneno"] = {
1317036,
},
["Recoger candelabro grande de Dalaran"] = {
1317203,
},
["Recoger paquete de calidad prefranqueado"] = {
1317210,
},
["Mass Gestation"] = {
1317237,
},
["[DNT] Hidden - Void Shrine - Complete (Ringing Bell)"] = {
1317267,
1317277,
1318157,
1324910,
},
["[DNT] Puck - Dance"] = {
1317312,
1328269,
1329180,
},
["[DNT] Tales of Valor"] = {
1317325,
},
["[DNT] Outfitter Supplies"] = {
1317326,
1327005,
},
["[DNT] Lost Relic"] = {
1317327,
},
["Armamento de los loa venerado"] = {
1317337,
1317339,
1317340,
1317342,
1317343,
1317344,
1317345,
1317346,
1317347,
1317348,
1317349,
1317350,
},
["Tablero de investigación de arcanista"] = {
1317428,
},
["Fragmento de alma mítica"] = {
1317439,
},
["Lanza de acechador"] = {
1317449,
},
["Recoger runa de fuego vil del clan Sombraluna"] = {
1317453,
},
["Recoger runa de estrella de la oscuridad del clan Sombraluna"] = {
1317455,
},
["Recoger farol de la Ciudadela Crepuscular"] = {
1317495,
},
["Recoger círculo de runas azur de cazador de magos"] = {
1317510,
},
["Ascensión maldita por el veneno"] = {
1317581,
1317582,
},
["[DNT] Death Checker"] = {
1317585,
},
["Recoger cofre del tesoro clásico"] = {
1317682,
},
["Recoger fuente zen de Pandaria"] = {
1317689,
},
["Recoger mesa de trabajo encantada de Ayada"] = {
1317701,
},
["Recoger arco ritual de Embaari"] = {
1317707,
},
["Toxic Incubation"] = {
1317723,
},
["Picacorazones"] = {
1317753,
1317754,
},
["Justicar déspota"] = {
1317764,
1328137,
},
["[DNT] Shoot Villager"] = {
1317872,
},
["[DNT] Cower"] = {
1317878,
},
["Plegaria colérica"] = {
1317884,
},
["[DNT] Die"] = {
1317886,
},
["[DNT] Guard - Kul Tiran - Male"] = {
1317891,
},
["Todas las minas son mías"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["Minas explosivas"] = {
1317950,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["Senda justiciera"] = {
1318019,
1318021,
1320649,
1320881,
1320882,
},
["[DNT] Crusader Kneel"] = {
1318042,
},
["[DNT] Purifier Channel"] = {
1318044,
},
["[DNT] 12.1.5 Labyrinth - Sound Squisher"] = {
1318091,
1318375,
},
["[DNT] Fresh Meat Warning Aura"] = {
1318116,
},
["El Big Bum Bum"] = {
1318122,
1318138,
},
["[DNT] Void Shrine - On Enter"] = {
1318141,
1318170,
},
["[DNT] Beg - Looping"] = {
1318142,
},
["Palazo explosivo"] = {
1318149,
},
["[DNT] Kill Commoner"] = {
1318152,
},
["[DNT] ArtMainLoop"] = {
1318156,
},
["[DNT] SkinningLoop"] = {
1318158,
},
["Atadura tóxica"] = {
1318180,
1318181,
},
["Pasajero de la oscuridad"] = {
1318195,
1318197,
1318198,
},
["Manifestación de mimbre"] = {
1318235,
1318239,
1318283,
1321033,
},
["[DNT] 12.1.5 Labyrinth - GENERIC - Rewards - Quest - Chamber Completion Tracker"] = {
1318241,
},
["[DNT] Backup Despawn"] = {
1318266,
},
["[DNT] Backup Despawn Check Aura"] = {
1318267,
},
["[DNT] Fall Damage Preventer"] = {
1318291,
},
["Bendición de protección de Liadrin"] = {
1318298,
},
["[DNT] Gargoyle Loop"] = {
1318354,
},
["[DNT] Ash Vampire Wall Cling"] = {
1318358,
},
["Página marcada"] = {
1318377,
},
["[DNT] March of the Damned"] = {
1318378,
1318387,
},
["[DNT] Jump Charge Backwards - 8y - Ash Vampire 1. Charge"] = {
1318381,
},
["[DND] In Your Neighborhood During Holiday - Hallow's End"] = {
1318383,
},
["[DNT] Jump Charge Backwards - 8y - Ash Vampire 2. Charge Finish"] = {
1318392,
},
["[DNT] Vampire Channel"] = {
1318399,
},
["Obtener equipo fantasmal"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["Fragmento de alma heroica"] = {
1318437,
},
["Célebre déjenmelo a mí: Kindo'jan"] = {
1318449,
},
["[DNT] Invis Transform + Stun"] = {
1318451,
},
["[DNT] Jump Charge - Forward - Rat Explosion"] = {
1318452,
},
["La arcanista"] = {
1318454,
},
["El proveedor"] = {
1318455,
},
["Negación"] = {
1318467,
1318468,
1320010,
},
["Restabilización explosiva"] = {
1318472,
1318473,
},
["[DNT] Giant Bat Eat"] = {
1318510,
},
["[DNT] Broom Deliveries - Customer"] = {
1318515,
},
["[DNT] Ultimate Controller"] = {
1318519,
1318546,
},
["[DNT] Vampire - Hold Skull"] = {
1318536,
},
["[DNT] Combat Controller"] = {
1318551,
},
["La anticuaria"] = {
1318564,
},
["El escriba"] = {
1318577,
},
["Recoger mansión olasiniestra vivaz"] = {
1318594,
},
["Égida de los Caballeros de sangre"] = {
1318606,
1318612,
},
["El jugador murió"] = {
1318717,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["Engendros"] = {
1318749,
1318750,
1318751,
1318752,
},
["Ataque agitado"] = {
1318796,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["Terratemblor"] = {
1318810,
1318817,
1318829,
1318831,
1318833,
1318834,
1318858,
},
["Engendro personalizado: rana"] = {
1318812,
1318845,
},
["Cuarto del tesoro de laberinto"] = {
1318816,
1318821,
1318830,
1319790,
1319880,
1320089,
1320599,
1320600,
1320601,
},
["Professions Sparks - Zone Aura: Delete Spark [DNT]"] = {
1318842,
},
["Engendro personalizado: araña"] = {
1318853,
1318854,
},
["[DNT] Conversation: Undead Defeated"] = {
1318862,
},
["Aquelarre"] = {
1318891,
1318962,
1318963,
1318964,
1318965,
1318967,
1318969,
1318972,
1318978,
1318979,
1318984,
1318989,
1318990,
1318992,
1318993,
1318996,
1318998,
1319007,
1319052,
1319055,
1319166,
1319167,
1320119,
},
["[DNT] Cleanse Beam"] = {
1318898,
},
["[DNT] Cosmetic Phase Workers"] = {
1318968,
},
["[DNT] Cosmetic Phase Boss"] = {
1318974,
},
["[DNT] Mask Cleansed"] = {
1318980,
},
["[DNT] Cancel Cosmetic Worker Aura"] = {
1318988,
},
["Coven's Spider"] = {
1318991,
},
["[DNT] Ping: Run to Door"] = {
1318997,
},
["Coven's Frogs"] = {
1318999,
},
["Coven's Storm"] = {
1319008,
},
["Flechazo sangriento"] = {
1319011,
1319015,
1319016,
},
["Hide sword [DNT]"] = {
1319018,
},
["Pepe espantapájaros"] = {
1319019,
},
["Coven's Raven"] = {
1319043,
},
["[DNT] Spider - Spray Web"] = {
1319059,
},
["[DNT] Leaving Neighborhood - Alliance"] = {
1319121,
},
["[DNT] Leaving Neighborhood - Horde"] = {
1319122,
},
["mc Labyrinth ScenarioCleanUp"] = {
1319139,
1319141,
},
["Play RTC [DNT]"] = {
1319186,
},
["Vórtice zumbante"] = {
1319192,
},
["[DNT] OJF - Override Geoset Visibility Test"] = {
1319194,
},
["Runa vantus: Kith'ix"] = {
1319284,
1319286,
},
["[DNT] Ghost Tank Interact"] = {
1319301,
},
["12.1.0 Acquisition Event - Winds of Mysterious Fortune - Daily Login"] = {
1319312,
},
["Conjunto: Atuendo común de terciopelo de viajero"] = {
1319346,
},
["Conjunto: Atuendo común de carbón de viajero"] = {
1319347,
},
["Conjunto: Atuendo común de lino de aldeano"] = {
1319349,
},
["Conjunto: Atuendo común de lana de aldeano"] = {
1319350,
},
["[DNT] Toad Sleep"] = {
1319372,
},
["Establecer cerradura segura"] = {
1319417,
},
["Conjunto: Colección de manto colorido de viajero"] = {
1319448,
},
["Conjunto: Galería de máscaras de la bruja del bosque maldita"] = {
1319449,
},
["Conjunto: Sombrero literario de noble"] = {
1319450,
},
["[DNT] Negation"] = {
1319546,
},
["[DNT] Botani Nature Channel"] = {
1319556,
},
["[DNT] Fungarian Submerge"] = {
1319559,
},
["[DNT] Fungal Lasher Submerge"] = {
1319564,
},
["Prueba de llave de arca restaurada"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["Fragmentos de alma de laberinto"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["Cuarto del tesoro de Laberinto"] = {
1319772,
},
["Can de caza"] = {
1319857,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["Llave amani arcaica"] = {
1319902,
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["Regresar a Tumbapluma"] = {
1319976,
1327201,
},
["<REUSE>"] = {
1319978,
},
["Recoger planta carnívora de Zuldazar"] = {
1320032,
},
["Recoger planta trampera de Zuldazar"] = {
1320034,
},
["Recoger palmera de abanico bendecida por los loa"] = {
1320036,
},
["Recoger capullo floreciente de Zuldazar"] = {
1320038,
},
["Recoger vid de emboscada de Zuldazar"] = {
1320040,
},
["Recoger hiedra estandarte de Zuldazar"] = {
1320042,
},
["Recoger vidraíz de Zuldazar en espiral"] = {
1320044,
},
["Recoger vidraíz enredadora de Zuldazar"] = {
1320046,
},
["Recoger musgo de muro zanchuli"] = {
1320048,
},
["Recoger palmera de Zuldazar en flor"] = {
1320053,
},
["Recoger palmera de Pa'ku"] = {
1320055,
},
["Recoger florblasón de Zuldazar"] = {
1320057,
},
["Recoger árbol coronaespina de Zuldazar"] = {
1320059,
},
["Recoger surtido de flortérrea de Zuldazar"] = {
1320061,
},
["[DNT] Reverse Blood Beam"] = {
1320118,
},
["[DNT] Channel Storm"] = {
1320165,
},
["[DNT] Story Mode"] = {
1320233,
},
["[DNT] Conversation: Wrong Door"] = {
1320406,
1320435,
},
["[DNT] Credit: Soul Jar Scenario Complete"] = {
1320414,
},
["[DNT] Credit: Soul Jar Boss Scenario Complete"] = {
1320415,
},
["[DNT] Conversation: Disrupt Vilebranch"] = {
1320423,
},
["[DNT] Conversation: Soul Jars"] = {
1320424,
},
["[DNT] Conversation: Soul Jars Complete"] = {
1320427,
},
["[DNT] Ping: Transition to Spawn"] = {
1320442,
},
["El mercader"] = {
1320449,
},
["Artesanos de Tumbapluma"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["Fijar enemigos como objetivos"] = {
1320481,
},
["Muerte y resurrección"] = {
1320500,
},
["Experiencia y niveles"] = {
1320502,
},
["[DNT] Ping: Den'zara Warning"] = {
1320506,
},
["[DNT] Conversation: Examine Effigy"] = {
1320507,
},
["[DNT] Move Target"] = {
1320515,
1320516,
1320517,
1320518,
1320519,
1320520,
1320521,
1320522,
1320524,
1320525,
},
["[DNT] Ultimate Cooldown Controller"] = {
1320539,
1320540,
1320542,
},
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["Habilidad definitiva"] = {
1320712,
},
["Vale de la Singularidad"] = {
1320729,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["Vale de la tribu Amani"] = {
1320744,
},
["Vale de los hara'ti"] = {
1320745,
},
["Vale de la Corte de Lunargenta"] = {
1320747,
},
["Vale de las Fuerzas de Zul'jarra"] = {
1320749,
},
["[DNT] Prelit Visual"] = {
1320767,
},
["Estegodón ancestral armonizado"] = {
1320798,
},
["Estegodón ancestral crepitante"] = {
1320801,
},
["Estegodón selvático rugiente"] = {
1320802,
},
["Estegodón primigenio atronador"] = {
1320803,
},
["[DNT] Murloc Channel"] = {
1320838,
},
["Ghostly Spawn In [DNT]"] = {
1320841,
},
["Pluma inspiradora de Kinduru"] = {
1320854,
},
["(DNT) Unseelie Prince Controller"] = {
1320920,
},
["Bump"] = {
1320926,
},
["Lump"] = {
1320950,
},
["Grump"] = {
1320954,
},
["Frump"] = {
1320959,
},
["Cancel Convo and Exit Scenario [DNT]"] = {
1320964,
},
["Arrojar lazo"] = {
1320966,
},
["Compañero níveo pequeño"] = {
1320982,
},
["No más lazos"] = {
1320999,
},
["[DNT] Tentacle Face Channel"] = {
1321011,
},
["[DNT] Intro Step 01"] = {
1321012,
},
["[DNT] Intro - Final Wave"] = {
1321015,
},
["[DNT] Faceless One Channel"] = {
1321018,
},
["[DNT] Umbral Champion"] = {
1321028,
},
["Monstruo del reino drust"] = {
1321035,
},
["Vaina"] = {
1321047,
1321048,
1321049,
1321050,
1321055,
1321061,
1322984,
},
["[DNT] Area Clear"] = {
1321129,
},
["Engendrador"] = {
1321729,
1321793,
1321799,
},
["[DNT] Remove Soulcatcher"] = {
1321736,
},
["[DNT] Funny Death Touch"] = {
1321753,
},
["[DNT] Shoot"] = {
1321837,
1321839,
1321840,
},
["¡Machaque de Mobog!"] = {
1321842,
1321872,
},
["Pino escarpado"] = {
1321852,
1321853,
1321856,
},
["[DNT] Thrall Personal Phase"] = {
1321939,
},
["Artilugio caña de caramelo potenciado con pino de Inverrrgl"] = {
1321944,
},
["[DNT] Wicker Man Channel"] = {
1321970,
},
["[DNT] Cancel Aura - Agitated Crystal"] = {
1321975,
},
["Recoger el ornamento de Midnight"] = {
1322033,
},
["Recoger cama de cabaña acogedora"] = {
1322035,
},
["Bruma de sangre"] = {
1322042,
},
["[DNT] Bramble Cooldown"] = {
1322048,
},
["[DNT] Swipe Cooldown"] = {
1322098,
},
["Recoger jarra de cabaña acogedora"] = {
1322105,
},
["[DNT] Exit Labyrinth"] = {
1322117,
},
["Recoger chimenea de cabaña acogedora"] = {
1322118,
},
["Recoger cama para mascotas de cabaña acogedora"] = {
1322121,
},
["Recoger sofá de cabaña acogedora"] = {
1322123,
},
["Recoger media de cabaña acogedora"] = {
1322125,
},
["Recoger guirnalda de luces amarillas de cabaña acogedora"] = {
1322127,
},
["Recoger cortina de cabaña acogedora"] = {
1322129,
},
["La oscuridad te envuelve"] = {
1322131,
},
["Recoger jacuzzi de escarcha invernal"] = {
1322132,
},
["Recoger trono de escarcha invernal"] = {
1322134,
},
["Recoger carámbano pequeño de escarcha invernal"] = {
1322136,
},
["Recoger carámbano grande de escarcha invernal"] = {
1322138,
},
["Recoger trozo de carámbano de escarcha invernal"] = {
1322141,
},
["Recoger muñeco de nieve de escarcha invernal"] = {
1322144,
},
["Recoger árbol nevado de escarcha invernal"] = {
1322146,
},
["Recoger ventana diurna de cabaña acogedora"] = {
1322148,
},
["Recoger ventana nocturna de cabaña acogedora"] = {
1322150,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["[DNT] Void Rings - 1. Aura Area Trigger"] = {
1322189,
},
["Invocar Invocamuertes"] = {
1322193,
},
["Grito"] = {
1322315,
},
["[DNT] Head Mason's Tablet"] = {
1322323,
},
["[DNT] Void Rings - 3. Cancel"] = {
1322391,
},
["Torrente odioso"] = {
1322494,
},
["[DNT] Knock Up - Vertical"] = {
1322504,
},
["[DNT] Boss's Intimidation"] = {
1322575,
1322576,
},
["[DNT] Player Checker"] = {
1322647,
},
["[DNT] Vampire Bishop FX"] = {
1322671,
1323037,
},
["[DNT] Drust King Shield"] = {
1322701,
},
["[DNT] Vampire Bishop RP Actions"] = {
1322723,
1322827,
1328737,
},
["Recoger guirnalda de luces blancas de cabaña acogedora"] = {
1322726,
},
["Recoger guirnalda de luces azules de cabaña acogedora"] = {
1322728,
},
["[DNT] Summon Li Li"] = {
1322737,
},
["[DNT] Floating Corpse"] = {
1322741,
1322811,
},
["[DNT] Vampire Bishop Progress RP"] = {
1322762,
},
["[DNT] Vampire Bishop Increment RP"] = {
1322763,
},
["Erupción maligna"] = {
1322896,
1322906,
1322907,
1322910,
},
["[DNT] Nightmare King Shade"] = {
1322920,
},
["Golpe de asedio"] = {
1322976,
},
["[DNT] Kneeling Corpse"] = {
1323040,
},
["Perico del infinito"] = {
1323203,
},
["[DNT] Sound - Test - RTPC - Alternate Power Bar"] = {
1323215,
},
["Recoger cortina elegante recogida del lado izquierdo"] = {
1323279,
},
["[DNT] Vampire Bishop Boss Intro"] = {
1323288,
1323317,
1323348,
1330557,
},
["[DNT] Vampire Bishop Boss Ready Channel"] = {
1323403,
},
["Tumores malignos"] = {
1323436,
},
["[DNT] Suppress Speed Limit"] = {
1323443,
},
["Eco de natovendaval"] = {
1323444,
1324713,
},
["Vinculo de natovendaval"] = {
1323450,
1323453,
1324718,
},
["[DNT] Weather and Screen Effects - Phase 2"] = {
1323531,
},
["[DNT] Clear Fatigue"] = {
1323653,
},
["[DNT] Warlord Idle"] = {
1323681,
},
["[DNT] Antiquarian Spotlight"] = {
1323896,
},
["[DNT] NPC Spotlight"] = {
1323981,
},
["Recoger cañón de la Cruzada Escarlata"] = {
1324010,
},
["Recoger escudo de cruzado Escarlata"] = {
1324012,
},
["Recoger tienda de mando de la Cruzada Argenta"] = {
1324018,
},
["Recoger estandarte de la Cruzada Escarlata"] = {
1324023,
},
["Recoger altar de catedral escarlata"] = {
1324025,
},
["Recoger yunque tallado colmillarr"] = {
1324027,
},
["Recoger tienda de campo de la Cruzada Argenta"] = {
1324029,
},
["Recoger pilas de la biblioteca de Karazhan"] = {
1324032,
},
["Recoger decorado de Romulo y Julianne"] = {
1324037,
},
["Recoger decorado de Caperucita Roja"] = {
1324039,
},
["Recoger decorado de la travesía de Dorothee"] = {
1324044,
},
["[DNT] Boneguard Idle"] = {
1324052,
},
["Recoger réplica de anciano de piedra"] = {
1324053,
},
["[DNT] Reveal Boneguard"] = {
1324057,
1324076,
},
["Recoger estatua de carnero ammun'ari"] = {
1324065,
},
["Recoger estatua de halcón rajh'ari"] = {
1324067,
},
["[DNT] Swamp Beast Dissolve Out"] = {
1324086,
1324089,
},
["[DNT] Reverse Drust Missile"] = {
1324091,
},
["Recoger estatua de chacal anub'ari"] = {
1324095,
},
["Recoger fuente de la pirámide de Ramkahen"] = {
1324104,
},
["Recoger fuente de pescador Aleta de Nácar"] = {
1324111,
},
["Recoger fuente de loto jinyu"] = {
1324113,
},
["Recoger buzón jinyu"] = {
1324115,
},
["Recoger farol burbujeante Aleta de Nácar"] = {
1324119,
},
["[DNT] Reverse Drust Missiles"] = {
1324132,
},
["Recoger cofre del tesoro azsh'ari"] = {
1324133,
},
["Recoger cuna de huevo de dragón de Valdrakken"] = {
1324141,
},
["Recoger huevo de dragón bronce decorativo"] = {
1324146,
},
["Recoger huevo de dragón negro decorativo"] = {
1324151,
},
["Recoger huevo de dragón verde decorativo"] = {
1324153,
},
["Recoger huevo de dragón rojo decorativo"] = {
1324155,
},
["Recoger huevo de dragón azul decorativo"] = {
1324157,
},
["Recoger fuente para servir del Palacio Eterno"] = {
1324159,
},
["Recoger pilar de biblioteca del Palacio Eterno"] = {
1324161,
},
["Recoger farola tallocoral nazjatari"] = {
1324163,
},
["Recoger muñeco de entrenamiento de aspirante kyrian"] = {
1324167,
},
["Recoger arco de necroseñor maldraxxi"] = {
1324170,
},
["Recoger fuente rúnica noctifeérica"] = {
1324172,
},
["Recoger farol venthyr infundido con ánima"] = {
1324174,
},
["Recoger arco con pasarela de Valdrakken"] = {
1324178,
},
["Recoger arco de cristal de Jardines de la Unidad"] = {
1324182,
},
["Recoger aplique de luz marina"] = {
1324377,
},
["Recoger cicatriz maléfica Hiel de corazón"] = {
1324519,
},
["Recoger marcador rúnico tallado por los drust"] = {
1324521,
},
["Recoger pilar con runas tallado por los drust"] = {
1324523,
},
["Recoger efigie de mimbre Hiel de corazón"] = {
1324525,
},
["Recoger mascarón de cobre izquierdo de maresabio"] = {
1324527,
},
["Recoger mascarón de cobre derecho de maresabio"] = {
1324529,
},
["Recoger marcas con maleficios Hiel de corazón"] = {
1324532,
},
["Recoger grabados con maleficios Hiel de corazón"] = {
1324534,
},
["Recoger anillo con piedra rúnica Hiel de corazón"] = {
1324536,
},
["[DNT] Boneguard Summons"] = {
1324589,
1324590,
1329122,
},
["12.1.5 Labyrinth - Chamber 2a - Scenario B - Drop Soul Jars - TSH"] = {
1324613,
},
["Recoger luz de vela Hiel de corazón"] = {
1324706,
},
["Recoger atrapamaleficios Hiel de corazón"] = {
1324709,
},
["Retroalimentación de natovendaval"] = {
1324715,
},
["Exclusion {DNT}"] = {
1324800,
},
["Collect Gift Bow"] = {
1324804,
},
["Recoger guirnalda de luces del Festival de Invierno"] = {
1324808,
},
["Recoger guirnalda larga de luces del Festival de Invierno"] = {
1324813,
},
["Recoger obsequio del Festival de Invierno grande y blanco"] = {
1324817,
},
["Recoger media del Festival de Invierno cosida"] = {
1324823,
},
["Recoger bastón de caramelo pequeño"] = {
1324828,
},
["Recoger obsequio del Festival de Invierno pequeño y verde"] = {
1324831,
},
["Recoger obsequio del Festival de Invierno grande y rojo"] = {
1324833,
},
["Recoger obsequio envuelto rojo y dorado"] = {
1324835,
},
["Recoger obsequio del Festival de Invierno pequeño y rojo"] = {
1324839,
},
["Recoger obsequio envuelto pequeño y verde"] = {
1324843,
},
["Recoger cortinas de teatro del almirante"] = {
1324845,
},
["Recoger cortinas de teatro gloriosas"] = {
1324847,
},
["Recoger cortinas de teatro majestuosas"] = {
1324849,
},
["Recoger cortinas de teatro improvisadas"] = {
1324851,
},
["Recoger cortinas de teatro ligeras"] = {
1324853,
},
["Recoger cortinas de teatro del estudiante"] = {
1324855,
},
["Recoger cortinas de teatro tradicionales"] = {
1324857,
},
["Recoger cortinas de teatro a rayas"] = {
1324859,
},
["Recoger cortinas de teatro arruinadas"] = {
1324861,
},
["Recoger cortinas de teatro raídas"] = {
1324863,
},
["Recoger poste con soga con colores de bastón de caramelo"] = {
1324866,
},
["Recoger línea de cuerdas con colores de bastón de caramelo"] = {
1324872,
},
["Recoger media del Festival de Invierno a rayas"] = {
1324874,
},
["Recoger trineo invernal ornamentado"] = {
1324880,
},
["Recoger corona del Festival de Invierno"] = {
1324882,
},
["Recoger obsequio envuelto dorado y negro"] = {
1324885,
},
["Runa de potenciación"] = {
1324888,
},
["Recoger caja de regalos dorada y negra"] = {
1324893,
},
["Recoger lazo de obsequio púrpura"] = {
1324901,
},
["Runa de masa crítica"] = {
1324904,
1325089,
1325140,
1325335,
1325357,
1325402,
1325427,
1325431,
1325432,
1325478,
1325540,
1325553,
1325566,
},
["Recoger muérdago del Festival de Invierno"] = {
1324907,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["Capítulo de Amparo Umbrío"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["Conjunto: Kit de cazador vagayermos"] = {
1325206,
},
["Relatos del narrador"] = {
1325221,
1325222,
1325223,
1325224,
},
["Raptor esquelético reanimado"] = {
1325226,
},
["Capítulo de Cardoverde"] = {
1325242,
},
["Capítulo de Estelagris"] = {
1325247,
},
["[DNT] Sound Cast - Sad"] = {
1325303,
},
["Indicaciones"] = {
1325378,
1325584,
},
["[DNT] Ambiance"] = {
1325437,
1325684,
1325702,
1326200,
1326219,
},
["Recompensa repleta de música"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["Capítulo de Corte de la Noche"] = {
1325621,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - Appear"] = {
1325640,
},
["[DNT] Woods Witch Cosmetic - Crossroads Event - State"] = {
1325649,
},
["[DNT] Woods Witch Cosmetic - Crossroads Event - Appear"] = {
1325652,
},
["[DNT] Woods Witch Wisp - State"] = {
1325657,
},
["[DNT] Wilds  Witch Wisp - State"] = {
1325660,
},
["[DNT] Evening"] = {
1325694,
},
["Nevada"] = {
1325695,
},
["[DND] Parachute Delay"] = {
1325698,
},
["[DNT] Unnerving Fixation"] = {
1325706,
},
["Regalo de la Brigada"] = {
1325741,
},
["[DNT] Sound Cast - Thinking"] = {
1325778,
},
["[DNT] Sound Cast - Tired"] = {
1325780,
},
["[DNT] Wave Spawner Sounds"] = {
1325796,
},
["[DNT] Convert Bound Silver"] = {
1326133,
},
["Poción de barrera"] = {
1326211,
1326214,
1331901,
},
["[DNT] Woods Witch - Arena FX"] = {
1326246,
1326254,
},
["[DNT] Woods Witch - Spotlight - Disable Aura"] = {
1326255,
},
["Recoger vela festiva roja"] = {
1326321,
},
["[DNT] Sound Cast - Annoyed"] = {
1326352,
},
["[DNT] Sound Cast - Giggle"] = {
1326353,
},
["[DNT] Nightmare Despawn"] = {
1326489,
1326491,
},
["[DNT] Dream Spawn"] = {
1326496,
},
["[DNT] Wilds Witch - Fake Boss Disappear"] = {
1326500,
},
["[DNT]A Slightly Damp Gift"] = {
1326518,
},
["[DNT] Wisp Aura"] = {
1326542,
},
["[DNT] Cosmetic Crow Circle"] = {
1326558,
},
["[DNT] Sound Cast - Confused"] = {
1326580,
},
["[DNT] Ducats"] = {
1326592,
1328687,
},
["Conjunto: Equipo deportivo rojo y verde Grinch"] = {
1326630,
},
["[DNT] Wilds Witch - Spawn"] = {
1326631,
1326913,
1326920,
},
["[DNT] Recovered Stolen Present - Canceled"] = {
1326759,
},
["Recoger espejo maldito del narrador"] = {
1326829,
},
["Recoger espejo del narrador"] = {
1326834,
},
["Recoger espejo sobrenatural"] = {
1326838,
},
["Recoger espejo sanguino"] = {
1326842,
},
["Recoger espejo embrujado"] = {
1326844,
},
["Recoger espejo feérico"] = {
1326846,
},
["[DNT] Wilds Witch - Crow Circle"] = {
1326855,
1327607,
},
["[DNT] Rifle Visual"] = {
1326873,
},
["[DNT] Open Chest"] = {
1326932,
},
["[DNT] Channel Ducats"] = {
1326935,
},
["[DNT] Ducat Missile"] = {
1326936,
},
["[DNT] Channel Silver"] = {
1326937,
},
["[DNT] Silver Missile"] = {
1326938,
},
["[DNT] Supply Missile"] = {
1326940,
1327215,
},
["[DNT] Supply Object"] = {
1326941,
},
["[DNT] Tale Object"] = {
1326943,
},
["[DNT] Tale Missile"] = {
1326944,
1327214,
},
["[DNT] Relic Object"] = {
1326945,
},
["[DNT] Relic Missile"] = {
1326946,
1327218,
},
["[DNT] Player Create"] = {
1326948,
1326949,
1326950,
},
["Recoger Pepe Plumamagna"] = {
1326956,
},
["Encantamiento de madera salvaje"] = {
1327117,
},
["[DNT] Scribe Currency"] = {
1327150,
},
["[DNT] Murder in a Row"] = {
1327151,
},
["[DNT] Antiquarian Currency"] = {
1327152,
},
["Tomo pequeño embrujado"] = {
1327156,
},
["Escuchar otro relato"] = {
1327160,
1327176,
1327189,
1327192,
1327195,
1327197,
},
["Oleada de sabiduría narrativa"] = {
1327239,
},
["[DNT] Hide Object"] = {
1327293,
},
["El destino de Tumbapluma"] = {
1327486,
},
["[DNT] Teleport Finish"] = {
1327643,
},
["[DNT] Ignored By Targeting"] = {
1328378,
},
["Recoger madriguera cabaña gélida"] = {
1328437,
},
["Recoger madriguera cabaña acogedora"] = {
1328439,
},
["[DNT] Crusader Boss Entrance FX"] = {
1328690,
},
["[DNT] Vampire Missile"] = {
1328743,
1330561,
},
["Pócima enturbiada"] = {
1328985,
1332154,
1332166,
1332167,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["Recoger guarida almavil"] = {
1329320,
},
["Recoger puesto de avanzada templeluz de Ventormenta"] = {
1329323,
},
["Conjunto: Armadura de plata brutal"] = {
1329374,
},
["Conjunto: Armadura de oro brutal"] = {
1329391,
},
["Conjunto: Armadura de hierro brutal"] = {
1329413,
},
["Conjunto: Armadura de acero brutal"] = {
1329423,
},
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["Miedo a las arañas"] = {
1329771,
},
["Miedo a dientes faltantes"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["Pociones de carga"] = {
1330028,
},
["Mezclas fortificantes"] = {
1330031,
},
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] End Combat Music"] = {
1330089,
},
["Rastreador de conteo de pociones"] = {
1330107,
},
["Defensa motivadora"] = {
1330134,
1330136,
},
["[DNT] Guarding Tree Tutorial - Dropped Present"] = {
1330877,
},
["[DNT] Bird Taxi"] = {
1330910,
1330915,
},
["[DNT] Asked How to Help"] = {
1330978,
},
["Enfoque vampírico"] = {
1331078,
},
["Reprensión vampírica"] = {
1331080,
},
["Sangre torrencial"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["Niebla feérica"] = {
1331313,
1331342,
1331371,
1331372,
},
["Libaciones feéricas"] = {
1331344,
},
["Portal a Z5"] = {
1331355,
},
["Protección feérica"] = {
1331361,
},
["Niebla invasiva"] = {
1331432,
},
["Niebla corrosiva"] = {
1331461,
1331462,
},
["Perdido en la niebla"] = {
1331468,
1331470,
},
["Azote siniestro"] = {
1331562,
1331571,
1331579,
},
["El Proveedor"] = {
1331586,
},
["Vitalidad siniestra"] = {
1331589,
},
["Orbe de enfoque"] = {
1331600,
1331603,
},
["La Arcanista"] = {
1331604,
},
["El Mercader"] = {
1331605,
},
["El Escriba"] = {
1331606,
},
["La Anticuaria"] = {
1331608,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["Embate frenético"] = {
1331731,
1331732,
},
["Potencial liberado"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["Temblores aterradores"] = {
1331800,
1331802,
},
["[DNT] Sheathe"] = {
1332074,
1332075,
},
["[DNT] Cancel Tutorial Spell Highlights - Attacks"] = {
1332173,
},
["[DNT] Spell Tutorial Highlight Aura"] = {
1332177,
1332178,
1332181,
1332182,
1332183,
1332184,
1332217,
1332220,
1332221,
1332228,
1332230,
1332231,
},
["[DNT] Tutorial Highlight Spells - Basic Attacks"] = {
1332185,
},
["[DNT] Tutorial Highlight Spells - Spell 04"] = {
1332214,
},
["[DNT] Tutorial Highlight Spells - Spell 07"] = {
1332227,
},
["[DNT] Restore"] = {
1332251,
},
["Gather Souls"] = {
1332607,
},
["[DNT] Beckon Periodic"] = {
1333093,
},
["Glass Cannon"] = {
1333209,
},
["Quickening Pulse"] = {
1333213,
1333217,
},
["Riposte"] = {
1333221,
1333222,
1333224,
},
["[DNT] The Heart - Supressed Aura"] = {
1333315,
},
["Recoger figurilla renegada de madera"] = {
1309251,
},
["Recoger figurilla humana de madera"] = {
1309253,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["Comunión con el alma del mundo"] = {
1302254,
},
["Destello del alma del mundo"] = {
1302263,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["Collect Full_Layout_HalloweenManor_Prefab_L01 room"] = {
1316945,
},
["Recoger mesa majestuosa olasiniestra"] = {
1317615,
},
["Recoger mesa auxiliar olasiniestra"] = {
1317618,
},
["Recoger silla del comedor olasiniestra"] = {
1317620,
},
["Recoger sillón olasiniestra"] = {
1317626,
},
["Recoger alfombra pequeña olasiniestra"] = {
1317628,
},
["Recoger alfombra olasiniestra"] = {
1317630,
},
["Recoger mesita de café olasiniestra"] = {
1317632,
},
["Recoger piano de cola olasiniestra"] = {
1317634,
},
["Recoger tentáculo olasiniestra"] = {
1317640,
},
["Recoger ancla olasiniestra"] = {
1317642,
},
["Recoger velas encantadas olasiniestras"] = {
1317644,
},
["Recoger candelabro olasiniestra"] = {
1317646,
1317653,
},
["Recoger aplique olasiniestra"] = {
1317650,
},
["Recoger biblioteca olasiniestra"] = {
1317655,
},
["Recoger escotilla olasiniestra"] = {
1317657,
},
["Recoger vela encantada grande olasiniestra"] = {
1317660,
},
["Recoger vela encantada olasiniestra"] = {
1317665,
},
["Recoger vela encantada pequeña olasiniestra"] = {
1317668,
},
["Recoger ventana olasiniestra nocturna"] = {
1318784,
},
["Recoger ventana olasiniestra diurna"] = {
1318786,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["Recoger pozo de viento"] = {
1282233,
},
["Recoger campanas de creador de vientos"] = {
1282234,
},
["Recoger estandarte shen'dorei"] = {
1282235,
},
["Recoger cortina azul céfirus"] = {
1282236,
},
["Recoger cojín shen'dorei hecho a mano"] = {
1283496,
},
["Cangrejo ermitaño colmillarr"] = {
1293028,
},
["Runa de aumento juramareas"] = {
1295329,
},
["Conjurar runa de aumento juramareas"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["El palanquín del sir"] = {
1266982,
},
["Conjunto: Ropa para el exterior de aventurero veterano"] = {
1306128,
},
["Agujero en el hielo"] = {
1294420,
1294446,
},
["Pesca en agujero en el hielo"] = {
1294463,
},
["[DNT] Ice Fishing Ride Vehicle"] = {
1294465,
},
["Tienda para pesca en el hielo colmillarr"] = {
1295126,
},
["Rosi"] = {
1297823,
},
["Lady escarlata"] = {
1267077,
},
["Contemplaojos"] = {
1315275,
},
["Delta"] = {
1295658,
},
["Espirhalcón sombrío"] = {
1299156,
},
["Conjunto: Atuendo de magíster shen'dorei"] = {
1289402,
},
["Conjunto: Atuendo de pacificador shen'dorei"] = {
1289407,
},
["Conjunto: Atuendo de vidente del cielo shen'dorei"] = {
1289417,
},
["Conjunto: Atuendo de zelote al'aketh"] = {
1289419,
},
["Acompañante leal de aventurero veterano"] = {
1309376,
},
["Malicia negra"] = {
1311627,
},
["Pozo de viento shen'dorei"] = {
1309196,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["Recoger foso de fuego colmillarr"] = {
1309118,
},
["Recoger parrilla colgante colmillarr"] = {
1309123,
},
["Recoger expositor de equipo de pesca colmillarr"] = {
1309127,
},
["Garrahonrada cerúlea"] = {
1309109,
},
["[PH] Purple Cat Mount"] = {
1309110,
},
["[PH] Brown Cat Mount"] = {
1309112,
},
["[PH] White Blue Cat Mount"] = {
1309114,
},
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
["Collect Coffer Chomper [DEPRECATED]"] = {
1315800,
},
["Recoger cofre sospechoso"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
database:RegisterSpellData(database.spellDataParts)
database.spellDataParts = nil
