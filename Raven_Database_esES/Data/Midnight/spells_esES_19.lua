local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["Bendición: Permanencia de abundancia"] = {
1243210,
1273457,
1273519,
1273535,
},
["Bendición: Festín temerario"] = {
1243211,
1274138,
},
["Bendición: Experiencia de mando"] = {
1243213,
},
["Blessing: Eagle-Pangolin (WIP)"] = {
1243214,
},
["Blessing: Eagle/Capybara (WIP)"] = {
1243215,
},
["Blessing: Eagle/Threshadon (WIP)"] = {
1243216,
},
["Blessing: Eagle/Snapdragon (WIP)"] = {
1243221,
},
["Blessing: Eagle/Mammoth (WIP)"] = {
1243223,
},
["Vereesa está cerca"] = {
1243224,
1243250,
},
["Blessing: Eagle/Spider (WIP)"] = {
1243225,
},
["Blessing: Eagle/Rat (WIP)"] = {
1243226,
},
["Blessing: Eagle/Shark (WIP)"] = {
1243227,
},
["Blessing: Eagle/Giant (WIP)"] = {
1243228,
},
["Blessing: Lynx/Pangolin (WIP)"] = {
1243230,
},
["Blessing: Lynx/Capybara (WIP)"] = {
1243231,
},
["Blessing: Lynx/Threshadon (WIP)"] = {
1243232,
},
["Blessing: Lynx/Snapdragon (WIP)"] = {
1243233,
},
["Blessing: Lynx/Mammoth (WIP)"] = {
1243234,
},
["Blessing: Lynx/Spider (WIP)"] = {
1243235,
},
["Blessing: Lynx/Rat (WIP)"] = {
1243236,
},
["Blessing: Lynx/Shark (WIP)"] = {
1243238,
},
["Blessing: Lynx/Giant (WIP)"] = {
1243239,
},
["Blessing: Dragonhawk/Pangolin (WIP)"] = {
1243240,
},
["Blessing: Dragonhawk/Capybara (WIP)"] = {
1243241,
},
["Blessing: Dragonhawk/Threshadon (WIP)"] = {
1243243,
},
["Blessing: Dragonhawk/Snapdragon (WIP)"] = {
1243244,
},
["Blessing: Dragonhawk/Mammoth (WIP)"] = {
1243245,
},
["Blessing: Dragonhawk/Spider (WIP)"] = {
1243246,
},
["Blessing: Dragonhawk/Rat (WIP)"] = {
1243247,
},
["Blessing: Dragonhawk/Shark (WIP)"] = {
1243248,
},
["Blessing: Dragonhawk/Giant (WIP)"] = {
1243249,
},
["Blessing: Bear/Pangolin (WIP)"] = {
1243252,
},
["Blessing: Bear/Capybara (WIP)"] = {
1243253,
},
["Blessing: Bear/Threshadon (WIP)"] = {
1243254,
},
["Blessing: Bear/Snapdragon (WIP)"] = {
1243255,
},
["Blessing: Bear/Giant (WIP)"] = {
1243256,
},
["Blessing: Bear/Shark (WIP)"] = {
1243257,
},
["Buscadores de flor de Luz"] = {
1243258,
1243260,
1243261,
},
["Blessing: Bear/Mammoth (WIP)"] = {
1243259,
},
["Blessing: Bear/Spider (WIP)"] = {
1243262,
},
["Blessing: Bear/Rat (WIP)"] = {
1243263,
},
["Inspeccionar zona"] = {
1243271,
},
["Ysera Corrupted (DNT)"] = {
1243276,
},
["Ysera Death  (DNT)"] = {
1243277,
},
["Ysera Rebirth  (DNT)"] = {
1243278,
},
["Vereesa está cerca (limpieza)"] = {
1243279,
},
["Entropía inestable"] = {
1243282,
},
["[DNT] Collect"] = {
1243303,
},
["Explosión de tormenta de la nada"] = {
1243304,
1243305,
},
["Escena de cliente de bombardeo"] = {
1243313,
},
["Aethas está cerca"] = {
1243321,
1243324,
},
["Introducción de K'aresh"] = {
1243322,
},
["Aethas está cerca (limpieza)"] = {
1243325,
},
["[DNT] Z1 Quest Accept"] = {
1243331,
},
["[DNT] Z4 Quest Accept"] = {
1243332,
},
["Manifestación del Vacío"] = {
1243333,
1243591,
},
["[DNT] The Silversun Compact - Completed"] = {
1243334,
},
["Compendio Platasol"] = {
1243335,
},
["Impregnación del Vacío"] = {
1243336,
1258534,
1264038,
},
["Zo'ya"] = {
1243337,
},
["[DNT] Torment Dragonhawk"] = {
1243341,
},
["Tormento de la Luz"] = {
1243342,
1254235,
},
["Buceador impávido"] = {
1243343,
},
["Sacudida de rotura de velo"] = {
1243346,
1243347,
1243508,
1250171,
1250173,
},
["A los cielos"] = {
1243349,
},
["Fenómeno floral"] = {
1243352,
},
["Añadir estandarte del Distrito de los Enanos"] = {
1243353,
},
["Añadir saco de dormir compacto grúmel"] = {
1243354,
},
["Añadir portavelas con colmillos"] = {
1243355,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_Basket01.m2"] = {
1243357,
1262125,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_HangingBasket01.m2"] = {
1243358,
1262126,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Stool01.m2"] = {
1243359,
},
["Añadir telón élfico grandioso"] = {
1243360,
},
["Añadir decantador de vino del Frontal de la Muerte"] = {
1243361,
},
["Añadir vinosol thalassiano autoservible"] = {
1243362,
},
["[DNT] Solentino go home"] = {
1243363,
},
["[DNT] Phase Lost Creeper"] = {
1243364,
},
["Hackeo descuidado I"] = {
1243365,
},
["Hackeo descuidado II"] = {
1243366,
},
["Hackeo descuidado III"] = {
1243367,
},
["[DNT] Excite Crowd Location Marker"] = {
1243378,
},
["[DNT] Targeting Trigger"] = {
1243382,
},
["¡Mantillo!"] = {
1243383,
1243384,
1243385,
},
["Previs Area Trigger"] = {
1243390,
},
["[DNT] Update Phase Delay"] = {
1243395,
},
["(DNT) Start Conversation"] = {
1243398,
1243547,
1247527,
1251802,
},
["Espiando al amo de las Sombras Vesheen"] = {
1243399,
},
["[DNT] Corpse Catcher"] = {
1243400,
1243402,
},
["[DNT] Ethereal Challenge Room - Initialization"] = {
1243401,
1252804,
},
["Furia resonadora"] = {
1243405,
1243408,
1243447,
1255485,
1261976,
1262063,
1265855,
},
["Saltar a la fase 02"] = {
1243406,
},
["Embestida devoradora"] = {
1243409,
1243470,
1243473,
},
["Saltar a la fase 03"] = {
1243410,
},
["Golpe de lanza de distorsión"] = {
1243411,
},
["Saltar a la fase final"] = {
1243420,
},
["Añadir cama a vapor gnómica"] = {
1243422,
},
["Añadir mesa de piñones gnómica"] = {
1243423,
},
["Añadir mesa de piñones dobles"] = {
1243424,
},
["Añadir plato de fideos con menta y caramelo"] = {
1243425,
},
["Añadir taza de té de dracthyr elegante"] = {
1243426,
},
["Añadir tarro de miel de ceniza decorativa"] = {
1243427,
},
["Añadir barra de mina cortada de Dorn"] = {
1243428,
},
["Añadir ladrillo de hospitalidad terráneo parecido al queso"] = {
1243429,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Food_CheeseBoard01.m2 - DO NOT USE - duplicate"] = {
1243430,
},
["Añadir rollo de almohada elegante"] = {
1243431,
},
["Teletransporte de fase"] = {
1243432,
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["Maestría de orbe"] = {
1243435,
1272960,
},
["Explosión de página"] = {
1243443,
1243446,
},
["Juramento de venganza"] = {
1243448,
},
["Convergencia del Vacío"] = {
1243453,
1247738,
1252112,
1270009,
1270263,
},
["Remolino salvaje"] = {
1243462,
1243464,
1243782,
},
["Prepararse"] = {
1243463,
},
["[DNT] Piloting Warframe Creature - Maintain"] = {
1243465,
},
["[DNT] Piloting Warframe Creature - Summon"] = {
1243466,
},
["Cabalgando en ensamblaje bélico"] = {
1243467,
},
["Decapisapo"] = {
1243471,
},
["[DNT] Jump Charge Into Arena"] = {
1243472,
1243475,
1243523,
1243524,
},
["Periodic Slow [DNT]"] = {
1243476,
},
["Slow Trigger [DNT]"] = {
1243477,
},
["Cancel Vehicle and Clientscene Auras [DNT]"] = {
1243481,
},
["Cazar a los débiles"] = {
1243482,
1243483,
1249998,
1249999,
},
["Técnica de Khadgar"] = {
1243492,
},
["Manos firmes"] = {
1243494,
1249432,
},
["LSH Test Heal Absorb"] = {
1243499,
},
["Puré de sapotata"] = {
1243501,
1243521,
},
["Técnica de Aegwynn"] = {
1243507,
},
["Carga final"] = {
1243536,
1243541,
1243546,
1243614,
},
["Perspicacia desbordante"] = {
1243542,
},
["El compendio Platasol - Limpieza"] = {
1243543,
},
["[DNT] Jump Charge Into Arena - Knockback"] = {
1243555,
1243558,
},
["Montaña abrasadora"] = {
1243556,
1243566,
1243567,
},
["Irrupción sobrecogedora"] = {
1243569,
1243585,
1243590,
1243607,
1243608,
1266160,
1285586,
1285588,
1297792,
1297793,
1297794,
1297795,
1298551,
},
["Revertir gravedad"] = {
1243571,
1243577,
1243580,
1243581,
},
["Sombrilince crepuscular"] = {
1243582,
},
["Sobrestante forjado en el Vacío"] = {
1243589,
},
["Sombrilince fiero"] = {
1243593,
},
["Sombrilince acecharraíces"] = {
1243597,
},
["Sombrilince de marfil"] = {
1243598,
},
["Por los aires"] = {
1243609,
1243617,
1243621,
1243662,
1243665,
1243666,
1243670,
},
["Widget Test"] = {
1243626,
},
["Tromba de explosión mental"] = {
1243639,
1243642,
},
["Añadir saco de dormir grúmel"] = {
1243650,
},
["Añadir silla de madera recia alta"] = {
1243651,
},
["(DNT) NPC Ride Vehicle"] = {
1243652,
},
["Golpes diestros"] = {
1243658,
},
["Última resistencia"] = {
1243659,
},
["Trigger Visual [DNT]"] = {
1243661,
},
["Echo Charging FX [DNT]"] = {
1243664,
},
["Maldición persistente"] = {
1243673,
1243674,
},
["Se busca: Los cazaalmas"] = {
1243675,
},
["Se busca: rey-nexo Salhadaar"] = {
1243676,
},
["Se busca: Tejeforjas Araz"] = {
1243677,
},
["Se busca: Horrores de la forja"] = {
1243678,
},
["Se busca: Dimensius el Devoratodo"] = {
1243679,
},
["Bolsa triunfante de blasones del alba de campeón"] = {
1243680,
},
["Mochila de celebración de blasones del alba de héroe"] = {
1243682,
},
["Cúmulo glorioso de blasones del alba de mito"] = {
1243683,
},
["Se busca: Loom'ithar"] = {
1243684,
},
["Faltriquera de blasones del alba de veterano"] = {
1243685,
1272085,
},
["Bolsa de blasones del alba de campeón"] = {
1243686,
},
["Mochila de blasones del alba de héroe"] = {
1243687,
},
["Espacio destrozado"] = {
1243689,
1243690,
1243692,
1243693,
1243694,
},
["Fragmento espacial"] = {
1243695,
1243696,
1243697,
1243698,
1243699,
},
["Canalizar Luz"] = {
1243706,
1243714,
1243718,
1243724,
1243735,
1252131,
1252160,
},
["Rotura de égida"] = {
1243707,
},
["[DNT] Jump Charge - Kicked"] = {
1243708,
1248024,
},
["Poción de arcanista"] = {
1243710,
1266554,
1326902,
1326922,
1329662,
},
["Barricada"] = {
1243715,
1301577,
1301578,
1301579,
1301580,
1301582,
1301583,
1301584,
1301585,
},
["<DNT> Despawn Target"] = {
1243716,
},
["Esporas inestables"] = {
1243725,
1243727,
1244177,
1245336,
1245337,
1245383,
},
["Tornado de esporas"] = {
1243728,
1243737,
},
["Dardo de Luz"] = {
1243733,
},
["Título: Aquel que para nada es un cultor"] = {
1243738,
},
["Temblor interruptor"] = {
1243743,
},
["Fingir muerte permanente (desaturar, disolver Vacío)"] = {
1243745,
},
["Marea gélida"] = {
1243751,
1243752,
},
["Abismo voraz"] = {
1243753,
1243766,
1243795,
1243825,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging01_Off_blue.m2 - DO NOT USE - no off li"] = {
1243756,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging02_Off_blue.m2 - DO NOT USE - no off li"] = {
1243757,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging03_Off_blue.m2 - DO NOT USE - no off li"] = {
1243758,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_blue.m2"] = {
1243759,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_blue.m2"] = {
1243760,
},
["Añadir blandón de maná colgante"] = {
1243761,
},
["Visión de Halazzi"] = {
1243762,
1243764,
},
["Buscadores de esporas"] = {
1243763,
},
["[DNT] Argus Campaign Skip"] = {
1243767,
},
["Small Test Memento"] = {
1243778,
},
["Cerca gnómica"] = {
1243780,
},
["Poste de cerca gnómico"] = {
1243783,
},
["12.0 Delves - DevouringHost01 - V01 - On Scenario Step 5 (Hufton)"] = {
1243785,
},
["[DNT] Animkit Safety (moving cancels)"] = {
1243786,
},
["Poste de luz gnómico mecánico"] = {
1243788,
},
["Cajón de movimiento perpetuo"] = {
1243793,
},
["Expositor de armamento de Mecandria"] = {
1243801,
},
["Distribuidor de sustento de mecagnomos"] = {
1243803,
},
["Polen revigorizante"] = {
1243806,
},
["Lavarse en las aguas de Har'kuai"] = {
1243809,
},
["Salir de ensamblaje bélico"] = {
1243816,
},
["Parapodia de Azhiccar"] = {
1243818,
},
["Hablar con Halazzi"] = {
1243826,
1243827,
},
["Ácaro de Azhiccar"] = {
1243828,
1243839,
1243849,
},
["(DNT) Kill Credit: Boat Destroyed (MA)"] = {
1243834,
},
["Un ácaro festín"] = {
1243843,
},
["Montando fogata"] = {
1243855,
},
["Aggro Boss [DNT]"] = {
1243858,
},
["Immune to Daze [DNT]"] = {
1243865,
},
["Ruptura de luz del Vacío"] = {
1243866,
},
["Fervor de batalla"] = {
1243871,
1246780,
1295735,
},
["Cosecha del Vacío"] = {
1243873,
1243874,
1243887,
1243901,
1243904,
1243910,
1243911,
1243912,
1243915,
1245002,
},
["Llamada de general forestal"] = {
1243876,
1258545,
},
["[DNT] TEMP!!! visuals"] = {
1243877,
},
["[DNT] AICast - Phase-Port"] = {
1243878,
1243884,
1243886,
1243888,
1243889,
1243891,
1243895,
1243896,
},
["Supresión de orbe de energía"] = {
1243882,
},
["Tejido de maleficio necrótico"] = {
1243883,
},
["[DNT] H loop 1 pre"] = {
1243885,
},
["[DNT] H loop 2 pre"] = {
1243890,
},
["[DNT] H loop 3 pre"] = {
1243893,
},
["[DNT] H loop 4 pre"] = {
1243894,
},
["Tormenta de púas fétidas"] = {
1243900,
1249474,
1249475,
1256157,
1256247,
},
["Poder de Azeroth"] = {
1243903,
1246714,
1246739,
},
["Large Test Memento"] = {
1243906,
},
["Objetivo de Frenesí aplastante"] = {
1243914,
1243918,
1243921,
1281856,
1281857,
1295278,
},
["Clima de la invasión del Vacío"] = {
1243923,
},
["Jarabe de poder"] = {
1243926,
},
["Añadir zona de champiñones de Zangar"] = {
1243930,
},
["Añadir banco de madera arqueado"] = {
1243932,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Spool01.m2"] = {
1243934,
},
["[DNT] Rowdy Crowd - Periodic"] = {
1243950,
},
["[DNT] Rowdy Crowd - Missile"] = {
1243951,
},
["[DNT] Intro Conversation"] = {
1243952,
1243953,
},
["[DNT] Conversation Blocker"] = {
1243955,
},
["Acecho putrefacto despiadado"] = {
1243961,
},
["Hendimiento radiante"] = {
1243963,
1243967,
},
["Mojando la pluma"] = {
1243971,
},
["Aplicar refuerzo para armadura de cazador del bosque"] = {
1243975,
1243976,
},
["Aplicar refuerzo para armadura de explorador thalassiano"] = {
1243977,
1243978,
},
["Aplicar refuerzo para armadura de Caballero de sangre"] = {
1243979,
1243980,
},
["Fisura radiante"] = {
1243987,
},
["Fisura cegadora"] = {
1243988,
},
["Reflejo exacto de clon parpadeante"] = {
1243990,
},
["Pluma de escritor inspirado"] = {
1243994,
},
["Singularidad Arcana"] = {
1244001,
},
["Materiales del Frontal de la Muerte"] = {
1244005,
1259297,
},
["Cosechador retorcido de la Guardia de las Sombras"] = {
1244007,
1246543,
1246544,
1246545,
1246868,
},
["Puerta abisal caótica"] = {
1244008,
1246637,
1246649,
1246837,
1246851,
},
["Tiempo de recarga"] = {
1244009,
},
["Completion [DNT]"] = {
1244010,
},
["Target Accept Shared [DNT]"] = {
1244011,
},
["Cajón de suministros k'areshi"] = {
1244013,
},
["Tazavesh, el Mercado Velado, modo difícil"] = {
1244018,
},
["Ascuas imperecederas"] = {
1244019,
1244022,
1272405,
},
["[DNT] Raid Warning - It Could Be Anything"] = {
1244020,
},
["Atavío de celador de raíces"] = {
1244021,
},
["Conjuración mejorada"] = {
1244025,
},
["Destino tejido"] = {
1244029,
1244057,
},
["Manipulación espacial"] = {
1244031,
},
["Transporte de cajón"] = {
1244032,
1244040,
},
["12.0 Delves - DevouringHost01 - V02 - Intro NPC: Spawn Spell (Hufton)"] = {
1244035,
},
["Clon parpadeante"] = {
1244038,
1244046,
1244050,
},
["Cajón de suministros de los Especuladores"] = {
1244065,
},
["Bandeja de muestras de elixires"] = {
1244067,
},
["Manifiesto del maestro de embarcadero"] = {
1244068,
},
["Barrera de hielo mejorada"] = {
1244069,
},
["Luz solar abrasadora"] = {
1244070,
},
["Lámpara de aduanas de Tazavesh"] = {
1244071,
},
["Mercancía de contrabando"] = {
1244073,
},
["Quandrix del Cártel Xy"] = {
1244074,
},
["Consola de enclave"] = {
1244076,
},
["Ola de choque rodante"] = {
1244077,
},
["Maqueta del ecodomo"] = {
1244081,
},
["Jaula de energía portátil"] = {
1244082,
},
["Jarrón de energía k'areshi"] = {
1244083,
},
["Misiva rúnica k'areshi"] = {
1244084,
},
["Puesto de los etéreos"] = {
1244085,
1248030,
},
["[DNT] Ethereal Beam Crawler"] = {
1244089,
},
["Realineación temporal"] = {
1244090,
1244092,
1244093,
},
["Gafas k'areshi ultracalibradas"] = {
1244099,
},
["¿Tinta?"] = {
1244103,
},
["Añadir prensa de kafa"] = {
1244104,
},
["Amuleto de Aegwynn"] = {
1244105,
},
["Tejiendo seda de maná"] = {
1244106,
},
["Amuleto de Medivh"] = {
1244107,
},
["Baluarte glacial"] = {
1244110,
},
["[DNT] Magic Paintbrush 1"] = {
1244111,
},
["Senda oculta del acechador de fase"] = {
1244113,
},
["[DNT] General Trigger 99"] = {
1244115,
},
["Añadir escrito sobre astucia de Forjatiniebla"] = {
1244117,
},
["Añadir escrito sobre sabiduría pandaren"] = {
1244118,
},
["Añadir escrito sobre fe draenei"] = {
1244119,
},
["Añadir notas de trabajo de escriba"] = {
1244120,
},
["Añadir cuadro \"Despensa acogedora\""] = {
1244121,
},
["Añadir cuadro \"Fruta del Arcan'dor\""] = {
1244122,
},
["Añadir cuadro \"Alzando la vista\""] = {
1244123,
},
["Añadir cuadro \"Conjuración saludable\""] = {
1244124,
},
["Añadir cuadro \"Los nenúfares\""] = {
1244125,
},
["Añadir cuadro \"Pasos rotos\""] = {
1244126,
},
["Añadir cuadro \"A través del portal\""] = {
1244127,
},
["Añadir cuadro \"Soles sonrientes\""] = {
1244128,
},
["Añadir cuadro \"La perspectiva de los Shu'halo\""] = {
1244129,
},
["Añadir cuadro \"El augurio del Sabiomar\""] = {
1244130,
},
["Añadir cuadro \"El destino de toda vida\""] = {
1244131,
},
["Añadir escrito sobre resistencia de los Renegados"] = {
1244132,
},
["Añadir cuadro \"Té y pecado\""] = {
1244133,
},
["Añadir cuadro \"Venganza de la Luz\""] = {
1244134,
},
["Añadir escrito sobre la dedicación del dragón abierto"] = {
1244135,
},
["Añadir escrito sobre el dragón perdido"] = {
1244136,
},
["Añadir escrito sobre perspicacia del Relicario"] = {
1244137,
},
["Añadir registros de escriba kaheti"] = {
1244138,
},
["Añadir escrito sobre directivas de los terráneos"] = {
1244139,
},
["Añadir banco cubierto por un pellejo ancho"] = {
1244140,
},
["Añadir espejo de pared del Ventajo"] = {
1244141,
},
["Añadir abrevadero de granjero"] = {
1244142,
},
["Añadir abrevadero recio lleno de paja"] = {
1244143,
},
["Añadir banco de piedra tallada"] = {
1244144,
},
["[DNT] [AUTOGEN] Collect Plush Cushioned Chair - DO NOT USE - new asset coming"] = {
1244145,
},
["Añadir blandón recio"] = {
1244146,
},
["Añadir farola del Punto de la Fundadora"] = {
1244147,
},
["Añadir poste de luz del Punto de la Fundadora"] = {
1244148,
},
["Añadir abrevadero recio"] = {
1244149,
},
["Collect [DNT] Unlit Tusked Sconce - DO NOT USE"] = {
1244150,
},
["Añadir aplique colgante con colmillos"] = {
1244151,
},
["Añadir barril con franjas y cuernos"] = {
1244152,
},
["Añadir barril con franjas y cuernos abierto"] = {
1244153,
},
["Añadir banco largo de Orgrimmar"] = {
1244154,
},
["Añadir cajón con franjas rudimentario"] = {
1244155,
},
["Añadir cajón con franjas rudimentario abierto"] = {
1244156,
},
["Play Movie (DNT)"] = {
1244159,
},
["Ojo gigante"] = {
1244164,
1310469,
},
["Erupción del Nexo"] = {
1244165,
1244170,
},
["Agitación entrópica"] = {
1244171,
},
["Sincronizando poder infinito"] = {
1244172,
},
["[DNT] Quest Completed"] = {
1244173,
},
["Promoción de la investigación"] = {
1244174,
1248762,
1248763,
1248764,
},
["Apariencia del buceador de fase"] = {
1244178,
},
["[DNT] Orange on Head"] = {
1244180,
},
["Kristy Test"] = {
1244185,
},
["Mercenario Mercasombra"] = {
1244194,
1244195,
1244199,
1252800,
1252801,
1272902,
},
["Indumentaria: Traje de baño ajustado del Vacío"] = {
1244197,
},
["Dimensius el Devoratodo - Modo historia"] = {
1244202,
},
["[DNT] Invisible model"] = {
1244206,
},
["Asedio etéreo"] = {
1244208,
1247731,
},
["Chispa de luz estelar fracturada"] = {
1244210,
},
["Disfrazándose"] = {
1244216,
1244219,
},
["Purga del Vacío"] = {
1244220,
},
["Aliento de pavor"] = {
1244221,
1244225,
1255595,
1255612,
1255979,
1257842,
1280242,
},
["Ventaja de devorador"] = {
1244222,
},
["Sillazo"] = {
1244227,
},
["Ultimátum oscuro"] = {
1244229,
},
["Tormento rodante"] = {
1244235,
1244237,
1277769,
},
["[DNT] Magic Paint"] = {
1244242,
},
["Elekk salpicado por el trueno"] = {
1244247,
},
["Cargar a través"] = {
1244249,
1244252,
1244265,
1244964,
},
["Explosión de asedio Arcana"] = {
1244251,
1244255,
},
["Contención de congelación profunda"] = {
1244257,
1244294,
},
["Elekk abrasado por las cenizas"] = {
1244259,
},
["Elekk devastado por el Vacío"] = {
1244260,
},
["Elekk forjado por la Legión"] = {
1244261,
},
["Foso de voracidad"] = {
1244262,
1244263,
},
["Investigación de Xoroth"] = {
1244266,
},
["Mordisco hiriente"] = {
1244267,
},
["Invocar monumento de jade"] = {
1244268,
},
["[DNT]Sigar Respawn"] = {
1244270,
},
["[DNT] Sync"] = {
1244273,
},
["Provocar al público"] = {
1244274,
},
["[DNT] In Ethereal Challenge Room"] = {
1244279,
},
["Arsenal: armamento etéreo"] = {
1244280,
},
["Caos practicado"] = {
1244284,
},
["Controlador de dentellada"] = {
1244292,
},
["Dulce sufrimiento"] = {
1244295,
},
["Montar en esquife"] = {
1244304,
},
["Conducto de fase"] = {
1244306,
1250111,
},
["Energía torrencial"] = {
1244308,
1244309,
1244311,
1244313,
1290703,
1290704,
},
["Butler [DNT]"] = {
1244322,
},
["Misiles abrumadores"] = {
1244329,
1277009,
},
["Corriente solar"] = {
1244333,
1260788,
},
["Kill Credit and Ping invis bunny wearing VFX aura [DNT]"] = {
1244342,
},
["Quemaduras eternas"] = {
1244344,
},
["Quemadura de la Luz"] = {
1244345,
1244348,
},
["Lanzamiento colosal"] = {
1244346,
1244366,
1252119,
1257835,
1259292,
1260733,
1261304,
},
["Sacudida de maldición de las Sombras"] = {
1244356,
1244357,
1244359,
},
["COSMETIC - Arcane Dissolve Out"] = {
1244360,
},
["[DNT] Test Sound Water Nova Large"] = {
1244361,
},
["Añadir mesa de madera cubierta pequeña"] = {
1244372,
},
["Añadir mesa de madera recia pequeña"] = {
1244373,
},
["Pipe Test Repro"] = {
1244375,
},
["Zona de la nada"] = {
1244380,
1244390,
1244672,
1254908,
1254909,
1256000,
1256013,
1256014,
1256045,
1286512,
1287010,
1287014,
},
["[DNT] Taunt Crowd - Ping"] = {
1244381,
},
["[DNT] Taunt Crowd - Override"] = {
1244382,
},
["[DNT] Taunt Crowd Circle"] = {
1244383,
},
["[DNT] Taunt Crowd - Aura Stack Credit"] = {
1244384,
},
["[DNT] Taunt Crowd - Aura Stack"] = {
1244385,
},
["[DNT] Taunt Crowd - Credit Event"] = {
1244386,
},
["Recuerdo de época resonante"] = {
1244387,
},
["Recuerdo de época perfeccionada"] = {
1244388,
},
["[DNT] Digging - Enemy Spawn Warning"] = {
1244391,
},
["[DNT] Dig Bunny Aura"] = {
1244392,
},
["Activar Dentellada"] = {
1244393,
},
["Desactivar Dentellada"] = {
1244394,
},
["Amenaza hacia"] = {
1244395,
},
["[DNT] Arcane Right Hand"] = {
1244399,
},
["Proyectil de balista"] = {
1244400,
1244616,
1254318,
1254320,
1254322,
},
["Impacto de balista"] = {
1244401,
},
["Ojo de cristal de cazador de esencia"] = {
1244402,
},
["Célula de éter forjada con maná"] = {
1244405,
1245397,
},
["Gasa de éter simbiótica"] = {
1244406,
1245429,
1245431,
},
["VFX Test"] = {
1244408,
1246507,
},
["Engullidor de esencia incorpóreo"] = {
1244410,
1247205,
1247207,
},
["Réquiem de la muerte"] = {
1244412,
1249615,
1249618,
1249620,
1249663,
1273158,
1273375,
1286915,
},
["Dentellada de la nada"] = {
1244413,
},
["Duende de maná retorcido"] = {
1244417,
1247081,
1247297,
1247500,
1247511,
},
["Pulso abrumador"] = {
1244419,
},
["Hechizo de aparición de estudiante"] = {
1244420,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool01.m2"] = {
1244422,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Spoon01.m2"] = {
1244423,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Barricade01.m2"] = {
1244424,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Barricade01_Destroyed.m2"] = {
1244425,
},
["Añadir jardinera fúngica magistral"] = {
1244426,
},
["Añadir tarro fúngico sellado"] = {
1244427,
},
["Añadir tarro fúngico abierto"] = {
1244428,
},
["Añadir cojín de asiento elegante"] = {
1244429,
},
["[DNT] Temp Lower Aggro Radius"] = {
1244430,
},
["Indumentaria: Atuendo azur de jinete vil"] = {
1244438,
},
["Indumentaria: Atuendo del vilciclista fanático"] = {
1244440,
},
["Indumentaria: Atuendo de fuego infernal de atracavil"] = {
1244442,
},
["Indumentaria: Atuendo Arcano de atracavil"] = {
1244445,
},
["¡Guardias, a mí!"] = {
1244448,
},
["eyectar (hufton)"] = {
1244450,
},
["Medidor social"] = {
1244454,
},
["Social Meter Drain [DNT]"] = {
1244457,
},
["Agotamiento social"] = {
1244458,
},
["Devastación mejorada"] = {
1244460,
},
["Invocar a las Sombras"] = {
1244461,
1244462,
1244464,
1244465,
},
["12.0 Delves - DevouringHost01 - V02 - Pickup and Carry: Summon (Hufton)"] = {
1244466,
},
["Núcleo de Tormentarion"] = {
1244467,
},
["Las Sombras"] = {
1244472,
1250052,
1250943,
},
["Argucia de pantera"] = {
1244475,
1280316,
1280352,
},
["Ecodomo Al'dani"] = {
1244479,
},
["Manos de lagarto"] = {
1244480,
},
["A Dog-eared Book"] = {
1244481,
},
["Erudición man'ari"] = {
1244490,
},
["Ira de la naturaleza"] = {
1244494,
1244503,
1244507,
1244508,
1244560,
1245118,
1245143,
1245149,
},
["Eco forjado"] = {
1244502,
},
["Sombras cambiantes"] = {
1244505,
1244509,
1244525,
1245003,
1247756,
},
["Mysterious Notebook"] = {
1244506,
},
["Multiversal Energy Dynamics and the Murmuration Paradox"] = {
1244512,
},
["Ba'key's Aromatic Broker Cookies Recipes"] = {
1244515,
},
["From Vengeance to Void"] = {
1244517,
},
["The Facets of K'aresh"] = {
1244518,
},
["Coins: An Oath We Exchange"] = {
1244520,
},
["I Have Become Void!"] = {
1244521,
},
["Portal a las Tierras Altas Crepusculares"] = {
1244524,
},
["<DNT> Spawn"] = {
1244526,
},
["Sangre salpicada"] = {
1244532,
},
["Colmillo de zarzas"] = {
1244538,
},
["[DNT] Test Sound Water Bubbling Channel Beam"] = {
1244539,
},
["[DNT] Market Adds Ping"] = {
1244540,
1244542,
},
["Hambre de batalla"] = {
1244547,
1244550,
1244553,
},
["Ofrecer fragmentos de cielo"] = {
1244548,
1244549,
1269912,
},
["Babas del Vacío"] = {
1244556,
},
["[DNT] Test Sound Water Channel Omni"] = {
1244558,
},
["[DNT] Become  Hostile"] = {
1244559,
},
["Inoculación del Vacío"] = {
1244564,
},
["[DNT] Test Sound Water Channel Beam"] = {
1244568,
},
["Añadir montón de empanadillas mushan"] = {
1244573,
},
["Añadir silla de Orgrimmar pequeña"] = {
1244574,
},
["Añadir bandeja de kebab de draco"] = {
1244575,
},
["Añadir bandeja de bestia fluvial asada"] = {
1244576,
},
["Añadir bandeja de frutaflor de Valdrakken"] = {
1244577,
},
["Añadir bandeja de costillas de brúfalo"] = {
1244579,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool02.m2"] = {
1244580,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_KnickKnacks01.m2"] = {
1244581,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_KnickKnacks02.m2"] = {
1244582,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Bowl01.m2"] = {
1244583,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Bowl02.m2"] = {
1244584,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Spear01.m2"] = {
1244585,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Shield01.m2"] = {
1244586,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_BlowGun01.m2"] = {
1244587,
},
["Añadir maceta de Harandar rústica"] = {
1244588,
},
["Añadir pudriñón luminoso"] = {
1244589,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Brazier01_Unlit.m2"] = {
1244590,
},
["[DNT] Test Sound Water Bubbling Bolt Medium"] = {
1244593,
},
["Nota estridente"] = {
1244596,
},
["Esporas prometedoras"] = {
1244614,
},
["Cristal del Vacío"] = {
1244617,
},
["¡Diezmar!"] = {
1244620,
},
["Fractura rúnica"] = {
1244623,
},
["Luz floreciente"] = {
1244628,
},
["Explosión de sonido"] = {
1244630,
1244633,
1244634,
},
["[DNT] Test Sound Water Boiling State Medium"] = {
1244635,
},
["Con cicatrices del Vacío"] = {
1244642,
},
["Buscadores radiantes"] = {
1244660,
},
["[DNT] Test Sound Water Bubbling State Medium"] = {
1244669,
},
["Cosmetic - Petalwing Kidnap Child"] = {
1244670,
},
["Montar en halcón zancudo ensillado"] = {
1244807,
},
["Aliento maloliente"] = {
1244834,
1258594,
},
["Vuelta triunfal"] = {
1244862,
},
["Estabilizador del Vacío"] = {
1244869,
},
["Mucosidad del Vacío"] = {
1244870,
1244888,
},
["Lago de Fuego"] = {
1244877,
1244885,
1244890,
1244918,
},
["Baliza del salvador"] = {
1244878,
1244893,
1245367,
1245368,
1245369,
1270083,
1270102,
1280173,
},
["Tenazas formainjertos"] = {
1244880,
1277820,
},
["Martillo formainjertos"] = {
1244881,
1277821,
},
["Cincel formainjertos"] = {
1244884,
1277822,
},
["Laureles etéreos"] = {
1244887,
},
["Llamada de acechadistorsiones"] = {
1244892,
},
["Early Death Transition [DNT]"] = {
1244894,
1244898,
},
["Mota de Vacío puro"] = {
1244895,
},
["<DNT> Scale Aura"] = {
1244899,
},
["¡Machaque violento!"] = {
1244901,
1277825,
},
["<DNT> Missile to Trigger scale"] = {
1244903,
},
["VO Testing"] = {
1244904,
},
["Herida rúnica"] = {
1244906,
1244910,
},
["Guja rúnica"] = {
1244907,
1270858,
},
["Cincel empalador"] = {
1244914,
1277824,
},
["Desgarro formainjertos"] = {
1244919,
1277823,
},
["Rapidez destructiva"] = {
1244928,
},
["Geologist Field Journal"] = {
1244930,
},
["Checklist of Minor Pleasures"] = {
1244932,
},
["Asustador de estudiantes"] = {
1244935,
},
["Reevaluate Quest [DNT]"] = {
1244937,
1244957,
1316611,
},
["Mota de energía primigenia"] = {
1244939,
},
["Mota de luz"] = {
1244940,
},
["Ira de Alythess"] = {
1244941,
1244947,
},
["Invocar a Shadra"] = {
1244946,
1244949,
1282655,
},
["Quiet Suicide [DNT]"] = {
1244950,
1244975,
},
["Añadir puerta tallada elegante"] = {
1244954,
},
["Añadir pérgola de vides de madera élfica"] = {
1244955,
},
["Shadra [DNT]"] = {
1244961,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["Recolector de anomalías"] = {
1244969,
1244971,
1244973,
},
["Embate de ciénaga pavorosa"] = {
1244974,
},
["Marca de Ruvaraad"] = {
1244977,
1244983,
1244990,
},
["Misil de anomalía"] = {
1244984,
1244995,
1245014,
},
["Dummy - Can Siphon [DNT]"] = {
1244987,
},
["Solicitar Martillo de tormenta"] = {
1244991,
},
["Añadir blandón de señales pandaren"] = {
1245016,
},
["Añadir atril de erudito pandaren"] = {
1245017,
},
["Añadir estantería de erudito pandaren"] = {
1245019,
},
["Añadir quemador de incienso del Templo de Jade"] = {
1245020,
},
["Añadir puerta de los apexis"] = {
1245021,
},
["Añadir pedestal de Dalaran"] = {
1245023,
},
["Añadir blandón titánico de MADRE"] = {
1245024,
},
["Argucia de errante"] = {
1245025,
},
["Añadir ojo capturado a N'Zoth"] = {
1245026,
},
["Añadir estantería de eremita"] = {
1245027,
},
["Añadir despensa pandaren"] = {
1245028,
},
["Masacre oscura"] = {
1245032,
1245033,
1245034,
1245035,
1245036,
1245037,
1245038,
1245039,
1245171,
1245203,
1246204,
1290002,
},
["Tentáculos contagiados"] = {
1245044,
},
["Caza"] = {
1245050,
1245054,
1252457,
1253219,
},
["[DNT] Despawn Sporbits"] = {
1245060,
},
["[DNT] Boss Whirlwind Cosmetic"] = {
1245061,
},
["Relic 04 - Area Trigger - Manifestation Discordance - 5 yards [DNT]"] = {
1245065,
1285014,
},
["Relic 04 - Area Trigger - Manifestation Discordance - 2.5 yards [DNT]"] = {
1245066,
1285015,
},
["Disonancia de manifestaciones"] = {
1245071,
},
["[DNT] Underwater Walking"] = {
1245082,
},
["Mirada vil persistente"] = {
1245090,
1245094,
1245116,
1245122,
1245163,
1245166,
1246913,
1246915,
},
["Charco de pintura"] = {
1245091,
},
["Jefe etéreo"] = {
1245096,
1245097,
1245169,
},
["Cosmetic - Haranir Reading Scroll"] = {
1245098,
1277285,
},
["[DNT] Painter Green"] = {
1245099,
},
["[DNT] Painter Random Picker"] = {
1245100,
},
["[DNT] Painter Purple"] = {
1245101,
},
["[DNT] Painter Blue"] = {
1245105,
},
["Show Aura [DNT]"] = {
1245115,
},
["[DNT] Painter Yellow"] = {
1245121,
},
["[DNT] Painter Red"] = {
1245124,
},
["[DNT] Placement"] = {
1245125,
},
["[DNT] Painter Monotone"] = {
1245127,
},
["[DNT] Painter Orange"] = {
1245128,
},
["[DNT] Painter Black"] = {
1245129,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["Dispositivo Arcano improvisado"] = {
1245134,
1245136,
1245137,
1283876,
1283877,
1283899,
1284488,
},
["[DNT] Hey, Free Artifact Weapon!"] = {
1245139,
},
["[DNT] Entry Door - Spawn Visual"] = {
1245144,
},
["Odio fracturamentes"] = {
1245148,
1245637,
1246378,
},
["Long Damage Visual Area Trigger"] = {
1245152,
1245170,
1245176,
1245179,
1245195,
1245196,
},
["Asolamiento del Vacío"] = {
1245153,
1245155,
},
["Gran entrada de Ky'veza"] = {
1245156,
},
["[DNT] Shell reward"] = {
1245159,
},
["Naturaleza depredadora"] = {
1245173,
1245174,
1245178,
1245180,
},
["Mota oscura"] = {
1245177,
1249847,
1249849,
1249850,
1250089,
1250102,
1250236,
1250246,
1250248,
1250755,
1250759,
1260614,
1260620,
1261052,
1261053,
1265760,
1266327,
},
["Putrefacción molesta"] = {
1245181,
1271960,
},
["[DNT] Combat Keeper"] = {
1245182,
},
["[DNT] Reinforced Barrier"] = {
1245184,
},
["Destrero escalofriante del Jinete decapitado"] = {
1245197,
},
["Destrero macabro del Jinete decapitado"] = {
1245198,
},
["Destrero ardiente del Jinete decapitado"] = {
1245202,
},
["Llevando efigies malditas"] = {
1245204,
},
["Destrero santificado del Jinete decapitado"] = {
1245205,
},
["[DNT] Bonus Collection - Player Choice"] = {
1245209,
},
["Añadir puerta Faucedraco de hierro"] = {
1245211,
},
["Añadir poste de piedra pandaren"] = {
1245212,
},
["Añadir poste de luz de piedra pandaren"] = {
1245213,
},
["Añadir cometa de la Grulla Roja"] = {
1245214,
},
["Añadir farolillos de papel colgantes"] = {
1245215,
},
["Añadir farol colgante de la suerte"] = {
1245216,
},
["Añadir olla de El Alcor"] = {
1245217,
},
["Añadir pozo Zarpa'don"] = {
1245218,
},
["Añadir banco de viajero afortunado"] = {
1245220,
},
["Añadir fuente de dragón del Templo de Jade"] = {
1245221,
},
["Añadir barrica de Cerveza de Trueno"] = {
1245222,
},
["Añadir alfombra de meandro pandaren"] = {
1245223,
},
["[DNT] [AUTOGEN] Collect Kun-Lai Lacquered Rickshaw - do not use - new asset"] = {
1245224,
},
["Añadir pedestal de Kotmogu"] = {
1245225,
},
["Añadir orbe de poder de Kotmogu"] = {
1245226,
},
["Añadir carromato de empanadillas intemporal"] = {
1245227,
},
["[DNT] [AUTOGEN] Collect Hanging Paper Lanterns - do not use - duplicate"] = {
1245228,
},
["Añadir bandera de duelos de la Alianza"] = {
1245229,
},
["Añadir bandera de duelos de la Horda"] = {
1245230,
},
["Añadir bandera de los Centinelas Ala de Plata"] = {
1245231,
},
["Añadir bandera de los Escoltas Grito de Guerra"] = {
1245232,
},
["[DNT] [AUTOGEN] Collect Kyrian Spirit Healer - DO NOT USE - NPC tech not ready yet"] = {
1245233,
},
["Añadir vagoneta de Reptaterra"] = {
1245234,
},
["Añadir cristal de Cargahonda"] = {
1245235,
},
["Añadir cañón de distorsión k'areshi desactivado"] = {
1245236,
},
["Añadir chimenea pandaren"] = {
1245237,
},
["Añadir bandera de duelos de contendiente"] = {
1245253,
},
["Añadir estandarte de campo de batalla de la Alianza"] = {
1245254,
},
["Añadir estandarte de la Alianza reforzado"] = {
1245255,
},
["Añadir estandarte de campo de batalla de la Horda"] = {
1245256,
},
["Añadir estandarte de la Horda reforzado"] = {
1245257,
},
["Añadir estandarte de campo de batalla no disputado"] = {
1245258,
},
["Añadir bandera del campo de batalla de Tormenta Abisal"] = {
1245259,
},
["Añadir potenciación de rabioso"] = {
1245260,
},
["Añadir cristal morado enigmático"] = {
1245261,
},
["Añadir potenciación de sanador"] = {
1245262,
},
["Añadir potenciación de asaltante"] = {
1245263,
},
["Añadir cama de sabio pandaren"] = {
1245264,
},
["Añadir potenciación de guardián"] = {
1245265,
},
["Añadir potenciación caótica"] = {
1245266,
},
["Añadir potenciación misteriosa"] = {
1245267,
},
["Añadir poste de luz de la Marisma de Zangar"] = {
1245268,
},
["Añadir pequeña zona de champiñones de Zangar"] = {
1245269,
},
["Añadir estante de Zangar recio"] = {
1245270,
},
["Añadir árbol de la Marisma de Zangar naranja"] = {
1245272,
},
["Añadir cuenco de champiñón de Zangar resplandeciente"] = {
1245273,
},
["Añadir taza de champiñón de Zangar resplandeciente"] = {
1245274,
},
["Añadir árbol de la Marisma de Zangar azul"] = {
1245275,
},
["Añadir árbol de la Marisma de Zangar verde"] = {
1245276,
},
["Añadir árbol de la Marisma de Zangar morado"] = {
1245277,
},
["Añadir árbol de la Marisma de Zangar marchito"] = {
1245278,
},
["Añadir árbol de la Marisma de Zangar marchito resplandeciente"] = {
1245279,
},
["Añadir champiñón de Zangar palpitante"] = {
1245281,
},
["[DNT] [AUTOGEN] Collect Orange Spore Light - endeavor canceled (inside only)"] = {
1245282,
},
["[DNT] [AUTOGEN] Collect Spore Light - endeavor canceled (inside only)"] = {
1245283,
},
["Añadir estandarte marcado por el Vacío galáctico"] = {
1245285,
},
["[DNT] Spawn LFR/N loop 1"] = {
1245293,
},
["[DNT] Spawn LFR/N loop 2"] = {
1245294,
},
["[DNT] Spawn LFR/N loop 3"] = {
1245295,
},
["[DNT] Spawn LFR/N loop 4"] = {
1245296,
},
["[DNT] LFR/N loop 1 pre"] = {
1245297,
},
["[DNT] LFR/N loop 2 pre"] = {
1245298,
},
["[DNT] LFR/N loop 3 pre"] = {
1245299,
},
["[DNT] LFR/N loop 4 pre"] = {
1245300,
},
["Olvido sobrecogedor"] = {
1245305,
1275058,
1275625,
},
["Long Damage Visual Area Trigger Mythic"] = {
1245307,
1245316,
1245317,
1245319,
},
["Rayo enfocado"] = {
1245308,
1245309,
1245310,
1245311,
1245312,
1245313,
1245314,
1245428,
1245434,
},
["Aguas agitadas"] = {
1245323,
1245328,
},
["Track Pets"] = {
1245325,
1245326,
},
["Activador de cachivache"] = {
1245329,
1245331,
1245334,
1245335,
},
["Vindicación gloriosa"] = {
1245332,
1245339,
1245353,
},
["Agua agitada"] = {
1245333,
1245382,
},
["[DNT]Relocator Visual - Circle"] = {
1245349,
},
["[DNT]Relocator Visual - Square"] = {
1245350,
1245352,
},
["[DNT]Relocator Visual - Triangle"] = {
1245351,
},
["Visión de santidad"] = {
1245354,
},
["Grifo de Norteron adornado"] = {
1245357,
},
["Grifo de nidal de alto chamán"] = {
1245358,
},
["Grifo de las tierras altas de plumas de ceniza"] = {
1245359,
},
["Guía del cielo alascuas"] = {
1245361,
},
["Perforación primigenia"] = {
1245362,
},
["Desafiando a un \"entrenamiento\""] = {
1245366,
},
["Brizancada malhumorado"] = {
1245370,
},
["[DNT] Override Spells"] = {
1245373,
},
["Cazador Arcano"] = {
1245376,
},
["[DNT]Portal Teleport"] = {
1245379,
},
["[DNT]DespawnRelocators"] = {
1245380,
},
["Frenado de flor de Luz"] = {
1245387,
},
["[DNT] Summon Petalwing"] = {
1245390,
},
["<DNT> Totem"] = {
1245399,
},
["Pipe Test Repro Copy 1"] = {
1245401,
},
["Pipe Test Repro Copy 2"] = {
1245403,
},
["Caída en picado voraz"] = {
1245404,
1245406,
1245839,
1248151,
1248153,
1257693,
1259403,
1259824,
},
["Grow +30% [DNT]"] = {
1245407,
},
["Grow +60% [DNT]"] = {
1245408,
},
["Grow +90% [DNT]"] = {
1245409,
},
["Asiento 1 de montura de Lanzamiento inverso (secuestro a la ID seleccionada)"] = {
1245415,
},
["Allanamiento"] = {
1245416,
1245761,
},
["[DNT] Roamer Noise"] = {
1245419,
},
["Zona de penumbra"] = {
1245420,
1245421,
},
["12.0 Delves - DevouringHost01 - V03 - Bomb: Summon (Hufton)"] = {
1245426,
1284476,
},
["[NYI] New Talent Pending"] = {
1245427,
},
["Spawn in VFX"] = {
1245432,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
},
["Allanada"] = {
1245436,
},
["Piedra del Vacío k'areshi"] = {
1245440,
},
["[DNT] Flying Timer"] = {
1245441,
},
["[DNT] Perma Portal Visual"] = {
1245442,
},
["Marcar morador celestial"] = {
1245444,
1245445,
},
["Devastación corrupta"] = {
1245446,
1245452,
1245462,
1245486,
1245541,
1272607,
1282856,
},
["<DNT> Summon Skeleton"] = {
1245448,
},
["(DNT) Knockback Self - Forward + Kill"] = {
1245449,
},
["[PH] Shieldbloom"] = {
1245454,
},
["Ráfaga de esporaplaga"] = {
1245456,
},
["[DNT] Holy Missile to Boss"] = {
1245457,
1245459,
},
["Move Cover Spell (DNT)"] = {
1245461,
},
["Move Forward 02 (DNT)"] = {
1245463,
},
["Move Forward03  (DNT)"] = {
1245464,
},
["Move Forward 04 (DNT)"] = {
1245465,
},
["Espora bomba"] = {
1245466,
1245468,
1245665,
1248033,
1248057,
1248067,
1248068,
},
["Cobro de la Parca"] = {
1245470,
1245523,
},
["[DNT] Boss Jump Charge"] = {
1245471,
},
["<DNT> Summon Totem"] = {
1245473,
1245475,
},
["Agresión de Erus"] = {
1245477,
1245561,
},
["Mugre asquerosa"] = {
1245482,
},
["12.0 Delves - DevouringHost01 - V03 - Delayed Cancel Aura P2 (Hufton)"] = {
1245487,
},
["Lente de enfoque"] = {
1245490,
},
["Rugido feral"] = {
1245492,
1245505,
},
["Cosmetic - Alpha State 0% - W/Sound"] = {
1245501,
},
["Comprobación de Patada del sol naciente"] = {
1245502,
},
["Comprobación de Patada giratoria de la grulla"] = {
1245503,
},
["Comprobación de Patada oscura"] = {
1245504,
},
["Comprobación de Palma del tigre"] = {
1245506,
},
["Poción de celeridad de Wenalo"] = {
1245507,
},
["Beneficio de maestría"] = {
1245513,
},
["Elixir de sutileza de Ilomai"] = {
1245515,
},
["Ungüento crítico de Nayeli"] = {
1245516,
},
["Volador del Vacío escarlata"] = {
1245517,
},
["Lower Move (DNT)"] = {
1245518,
},
["Upper Move (DNT)"] = {
1245519,
},
["[DNT] Haranir Children Buffs - Pick One"] = {
1245520,
},
["Send Nayeli's Buff Event (DNT)"] = {
1245525,
},
["Send Shao'mal's Buff Event (DNT)"] = {
1245526,
},
["Send Ilomai's  Buff Event (DNT)"] = {
1245527,
},
["Send Wenalo's  Buff Event (DNT)"] = {
1245528,
},
["Periodic Tap List Ping (DNT)"] = {
1245532,
},
["[DNT] Culling Malganis Convo Trigger - Conversation"] = {
1245533,
},
["[DNT] Culling Malganis Convo Trigger"] = {
1245534,
},
["Podremente fúngico"] = {
1245537,
},
["Move Right (DNT)"] = {
1245540,
},
["TIme to Move (DNT)"] = {
1245545,
},
["Reiniciar energía"] = {
1245546,
1292777,
},
["Move Aura (DNT)"] = {
1245547,
},
["Tocado por la penumbra"] = {
1245554,
1283711,
1283712,
},
["[DNT] Boss Emerge"] = {
1245555,
},
["[DNT] Player Jump Charge"] = {
1245556,
1245557,
},
["[DNT] Pyrotechnic Bunny Aura"] = {
1245558,
},
["[DNT] Pyrotechnic Effect"] = {
1245560,
},
["Recuerdo cristalizado"] = {
1245562,
1245566,
1245831,
1251835,
1251838,
1251839,
1251841,
1251842,
1251843,
1251844,
1251846,
1251848,
1251850,
},
["12.0 Delves - DevouringHost01 - V03 - Bomb: Spawn Spell (Hufton)"] = {
1245564,
},
["Garfas destrozadoras"] = {
1245565,
},
["[dnt] Meat to Cauldron"] = {
1245571,
},
["Cancelar armas"] = {
1245589,
},
["Extracto avieso"] = {
1245592,
1252451,
},
["[dnt] Signal Meat to Cauldron"] = {
1245600,
},
["Añadir puesto de mercader Nocheterna"] = {
1245601,
},
["Añadir coto de lujo de Suramar"] = {
1245603,
},
["Aurochs astral"] = {
1245604,
},
["Añadir biblioteca de Suramar"] = {
1245605,
},
["Añadir banco Nocheterna"] = {
1245606,
},
["Añadir mostrador de vino de arco"] = {
1245607,
},
["Kill Credit to Demon Creator (DNT)"] = {
1245620,
},
["Pigmentos del viento"] = {
1245621,
},
["Presión de polvo"] = {
1245629,
},
["Vendaval de sanguispinos"] = {
1245635,
},
["Ráfaga de lirios de maná"] = {
1245636,
},
["Vientos argénteos"] = {
1245642,
},
["Demencia Arcana"] = {
1245643,
},
["Colmillo de Ezzorak"] = {
1245645,
1245647,
1245652,
1264892,
1280355,
},
["[DNT] Fill Reliquary"] = {
1245648,
},
["¡Ensillado!"] = {
1245649,
},
["Cancel Saddled Up [DNT]"] = {
1245650,
},
["Subyugar monstruosidad"] = {
1245651,
},
["Añadir cajón lacado pandaren"] = {
1245655,
},
["Añadir tienda del Pico Serenidad"] = {
1245656,
},
["Añadir campana ceremonial de Shaohao"] = {
1245657,
},
["Inercia de cazador"] = {
1245658,
},
["Hawkstrider Vehicle - Ping Self and Summons [DNT]"] = {
1245661,
},
["Esporas bomba"] = {
1245662,
},
["Reverse Cast Taplist (DNT)"] = {
1245663,
},
["Regurgitar kóbold"] = {
1245667,
1245715,
},
["[Do not use]Soulweave Chrysalis"] = {
1245670,
},
["[Do not use][DNT]Machine go LT Mage"] = {
1245676,
},
["[DNT]time to spawn LT Mage"] = {
1245678,
},
["[DNT] Post-Wave Transition"] = {
1245679,
},
["Fractillus"] = {
1245688,
},
["[dnt] Mushrooms to Cauldron"] = {
1245691,
},
["Esporas hambrientas"] = {
1245696,
1245700,
1245702,
},
["Visión de Aln"] = {
1245698,
1264920,
1266686,
},
["Visual de piedra rúnica"] = {
1245699,
},
["[dnt] Signal Mushroom to Cauldron"] = {
1245701,
},
["Embozo de Aln"] = {
1245727,
1270820,
1276114,
},
["Plumas corruptas"] = {
1245728,
1245771,
1263436,
1263442,
},
["[Do not use]Final Offering"] = {
1245730,
},
["[DNT] Unstoppable Charge"] = {
1245731,
},
["Clone [DNT]"] = {
1245733,
},
["[DNT]Multi-Interrupt Initial Teleportation"] = {
1245744,
},
["Agotamiento inminente"] = {
1245745,
},
["Carne babosa"] = {
1245746,
},
["Energía de polvo de Aln"] = {
1245748,
},
["Azote champiañublo"] = {
1245749,
},
["Lentes de singularidad"] = {
1245750,
},
["Play Client Scene (DNT)"] = {
1245755,
1245783,
},
["[DNT] In Reality"] = {
1245762,
},
["Orden sangrienta"] = {
1245767,
1245779,
},
["Deuda sangrienta"] = {
1245769,
},
["Ruptura de raíz de añublo"] = {
1245772,
1245780,
1245790,
1245791,
},
["Podredumbre del Vacío"] = {
1245773,
},
["Furia de Aspore"] = {
1245774,
},
["[DNT]Technique Enabling Aura"] = {
1245776,
},
["Shadowy Fingers [DNT]"] = {
1245777,
1268902,
},
["Eco de depredación"] = {
1245792,
1245794,
1245795,
1246140,
1284079,
},
["[DNT] Lucia Yanks Player"] = {
1245793,
1245849,
},
["[dnt] Snack to Ground"] = {
1245797,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Pillow01_Destroyed.m2"] = {
1245802,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_BeanBag01_Destroyed.m2"] = {
1245803,
},
["Fuera del ring"] = {
1245825,
1245826,
1247670,
},
["Orbe Cósmico"] = {
1245829,
1245841,
1245851,
1255897,
},
["Generic: Camera Shake with Rumble Sound (Hufton)"] = {
1245833,
},
["[dnt] Snack to Player"] = {
1245836,
},
["Elección de piedra rúnica"] = {
1245837,
1245938,
1245939,
1245941,
1245943,
},
["[dnt] Summon Snack Emitter"] = {
1245838,
},
["[DNT] Moldering Fighter Explosion"] = {
1245840,
},
["Esencia canibalizada"] = {
1245842,
1245844,
1255546,
1280655,
},
["Escombros desmoronados"] = {
1245846,
},
["Zah'ran"] = {
1245850,
1272093,
1296394,
},
["[DNT] Cancel Aura + Clear Tracking Quest"] = {
1245853,
},
["Esencia de polvo de Aln"] = {
1245857,
1245919,
1254839,
1254959,
1262694,
1263026,
},
["[DNT] Flag Bunny"] = {
1245862,
},
["[DNT[ Summon Manifestations"] = {
1245864,
1245886,
1245914,
1249525,
},
["Atrapar (parte 1)"] = {
1245865,
1303834,
},
["Atrapar (parte 2)"] = {
1245866,
},
["Colocando un estandarte"] = {
1245868,
},
["Materia en órbita"] = {
1245874,
1245925,
1246001,
},
["Te están invocando"] = {
1245875,
},
["Catch Part 1 (Reverse Cast 2) (DNT)"] = {
1245878,
},
["Catch Part 2 (Reverse Cast 1) (DNT)"] = {
1245879,
},
["Indumentaria: Colección escalofriante del Jinete"] = {
1245880,
},
["Bendición menor de Halazzi"] = {
1245881,
},
["Bendición menor de Jan'alai"] = {
1245884,
},
["Bendición superior de Halazzi"] = {
1245885,
},
["Consuelo"] = {
1245891,
1245923,
},
["Añadir farol Nocheterna"] = {
1245894,
},
["Añadir poste de cerca de Suramar"] = {
1245895,
},
["Añadir aplique de Suramar"] = {
1245896,
},
["Añadir asiento shal'dorei"] = {
1245897,
},
["Añadir alfombra tradicional shal'dorei grande"] = {
1245898,
},
["Añadir mesa ornamental de Suramar"] = {
1245899,
},
["Añadir mesa ornamental de Suramar cubierta"] = {
1245900,
},
["Añadir mesa cuadrada de Suramar"] = {
1245901,
},
["Añadir mesa cuadrada de Suramar cubierta"] = {
1245902,
},
["Añadir mesa de Suramar cubierta pequeña"] = {
1245903,
},
["Añadir mesa de joyero Nocheterna"] = {
1245904,
},
["Añadir alfombra tradicional shal'dorei"] = {
1245905,
},
["Añadir alfombra circular shal'dorei"] = {
1245906,
},
["Añadir estante de muro Nocheterna"] = {
1245907,
},
["Añadir cerca de Suramar"] = {
1245908,
},
["Añadir celda de contención de Suramar"] = {
1245909,
},
["Añadir farola de Suramar"] = {
1245910,
},
["Añadir cajón de almacenamiento de Suramar"] = {
1245912,
},
["Lanzar fragmentos de cielo"] = {
1245915,
},
["Poder de Rasganoche"] = {
1245916,
1254007,
},
["Destrozo exhaustivo"] = {
1245922,
},
["Cápsula de armonización"] = {
1245927,
1245936,
1245942,
},
["Derrota"] = {
1245929,
},
["Play Air Battle Scene (DNT)"] = {
1245930,
},
["[DNT] Leap Timer"] = {
1245931,
},
["[dnt] Fidoficus Eats Snack"] = {
1245933,
},
["Acto de servicio"] = {
1245937,
},
["[DNT] Aln'sharan's Call"] = {
1245946,
},
["Límites desatados"] = {
1245947,
},
["Bendición efímera"] = {
1245950,
},
["Montar en Kalgorg"] = {
1245953,
},
["[DNT] Loot Spore - Spawn Warning"] = {
1245966,
},
["[DNT] Change Research Preferences"] = {
1245970,
},
["Cruzada valerosa"] = {
1245979,
1246042,
1246142,
},
["Esferas explosivas"] = {
1245980,
1245997,
1245999,
1246002,
},
["[DNT] NPC Ride Kalgorg"] = {
1245990,
},
["Bandeja de queso y mina de Dorn"] = {
1245993,
},
["Ladrillo de hospitalidad terráneo parecido al queso"] = {
1245994,
},
["Barra de mina cortada de Dorn"] = {
1245995,
},
["Ecos"] = {
1245996,
},
["Furia fúngica"] = {
1245998,
},
["Abriendo tesoro escondido"] = {
1246003,
},
["Arcane Portal [DNT]"] = {
1246004,
},
["Follow the Echo [DNT]"] = {
1246005,
},
["Ascua de la Luz"] = {
1246008,
},
["Ascua del Vacío"] = {
1246009,
},
["[DNT] Kill Manifestations"] = {
1246013,
},
["[DNT] Inside House Interior"] = {
1246018,
},
["Perdiendo masa"] = {
1246020,
},
["Perdiendo poder"] = {
1246021,
},
["Derrame armonizado"] = {
1246022,
},
["Engendro Destrozado"] = {
1246025,
},
["Push Loot Farstrider Rec (DNT)"] = {
1246034,
},
["Indumentaria: Colección macabra del Jinete"] = {
1246036,
},
["Desgarro degenerativo"] = {
1246038,
},
["Indumentaria: Colección ardiente del Jinete"] = {
1246039,
},
["Indumentaria: Colección santificada del Jinete"] = {
1246041,
},
["Llenar el tanque"] = {
1246044,
1246048,
},
["Alimentado con combustible omega"] = {
1246053,
},
["Quintaesencia"] = {
1246056,
1246094,
1246463,
1260753,
1261182,
},
["Unicorn Storybook Missile [DNT]"] = {
1246057,
},
["[DNT]Trigger protect soul"] = {
1246058,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Bone"] = {
1246060,
},
["Orden: Mostrar dominancia"] = {
1246061,
1246164,
1246253,
},
["Arma de asta abisal"] = {
1246065,
1246068,
},
["Filotormenta abisal"] = {
1246066,
1246067,
},
["Añadir ventana de Suramar"] = {
1246069,
},
["Añadir tienda abierta shal'dorei"] = {
1246070,
},
["[DNT] Moldering Fighter Aura"] = {
1246073,
},
["Añadir cabeza de dragón esquelético de Disparo certero"] = {
1246075,
},
["Grietaelin"] = {
1246076,
},
["Furia de Lunargenta"] = {
1246078,
1246079,
1246080,
},
["Push Loot Blood Knight Rec (DNT)"] = {
1246081,
},
["Cuartel de los Exploradores de las Profundidades"] = {
1246082,
1251977,
},
["Push Loot Magister Rec (DNT)"] = {
1246083,
},
["Triple Cast Rec Loot (DNT)"] = {
1246084,
},
["Cosmetic - Confused State (Head)"] = {
1246086,
},
["[DNT] Summon Chunks"] = {
1246090,
},
["Cosmetic - Void Teleport Away"] = {
1246091,
},
["Gran lealtad"] = {
1246099,
1247773,
},
["Portal Advert (DNT)"] = {
1246107,
1246109,
},
["Avisar a Vereesa"] = {
1246110,
},
["Cancel Extra Action Button [DNT]"] = {
1246111,
},
["Cleanup After Cutscene BSH [DNT]"] = {
1246114,
},
["Play Cutscene BSH [DNT]"] = {
1246115,
},
["La Llama Anecoica"] = {
1246116,
1246220,
1246251,
1255177,
},
["Amonestación de la Luz"] = {
1246117,
1246121,
},
["Atomizar"] = {
1246120,
1260890,
},
["Estasis de Suramar"] = {
1246123,
},
["Cuarzo chillón"] = {
1246124,
},
["[DNT]Waystone Visual"] = {
1246125,
},
["Llamada de Ohn'ahra"] = {
1246126,
},
["[DNT] Call for Help"] = {
1246127,
},
["Llamada al florecimiento"] = {
1246128,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Talk & Talk (Hufton)"] = {
1246129,
},
["Perjuicio de clon de las Sombras"] = {
1246130,
},
["Llamada de Al'Akir"] = {
1246131,
},
["Embozo de falla"] = {
1246132,
},
["Florecimiento de la flora"] = {
1246141,
},
["Toque de olvido"] = {
1246143,
1246145,
},
["Eliminar vinculación"] = {
1246144,
},
["Armadura de espinas"] = {
1246146,
1246147,
1260798,
1260799,
},
["Agitación de polvo de Aln"] = {
1246149,
1246654,
1246827,
1246829,
1246831,
1262289,
1262303,
1262305,
1262410,
1262422,
1266835,
1268920,
1282001,
1282073,
1282074,
1282137,
},
["Niebla sanadora"] = {
1246150,
},
["Invocar a Za'hran"] = {
1246153,
1247674,
1247675,
1247676,
1247677,
1269552,
},
["Tejido de raíz salvaje"] = {
1246154,
1246156,
1246157,
1263711,
1263714,
1263720,
1263741,
1263759,
},
["Posesiones recuperadas"] = {
1246159,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Elves"] = {
1246163,
},
["Valor humeante"] = {
1246166,
},
["Efigies ardientes"] = {
1246170,
1246177,
1257901,
},
["[DNT] Lucia Kalgorg Beam"] = {
1246171,
},
["Desenredo entrópico"] = {
1246175,
1247907,
1254018,
1254019,
},
["Eco de recuerdo"] = {
1246176,
},
["Eco de permanencia de recuerdo"] = {
1246178,
},
["Play Ship Cannons Scene (DNT)"] = {
1246180,
},
["Añadir muñeco-diana pandaren"] = {
1246181,
},
["Aura de alivio"] = {
1246184,
1246221,
},
["Portal parpadeante activado"] = {
1246187,
},
["Relic 04 - Attune to the Echoless Flame (CHANGE TO START MINI-GAME!) [DNT]"] = {
1246189,
},
["Cosmetic Belf Wine Glass"] = {
1246205,
},
["Chasquido brutal"] = {
1246209,
},
["Latigazo de raíz"] = {
1246212,
},
["Trizado congelante"] = {
1246216,
},
["Chisporroteo de maná"] = {
1246217,
},
["Terror súbito"] = {
1246218,
},
["Quemadura umbría"] = {
1246219,
},
["Estática de rebote"] = {
1246222,
},
["Susurros atroces"] = {
1246223,
},
["Tormentas sofocantes"] = {
1246226,
},
["Parras con púas"] = {
1246228,
},
["Helada angustiosa"] = {
1246232,
},
["Drenaje Arcano"] = {
1246233,
},
["Aflicción putrefacta"] = {
1246234,
},
["Sombra humeante"] = {
1246235,
},
["Trampabot invocado"] = {
1246236,
},
["Acechador del Vacío invocado"] = {
1246237,
},
["Trepador invocado"] = {
1246238,
},
["Oso de guerra invocado"] = {
1246239,
},
["Tormenta invocada"] = {
1246240,
},
["Dracohalcón invocado"] = {
1246241,
},
["Reptarboledas invocado"] = {
1246242,
},
["Engendro de luz invocado"] = {
1246243,
},
["Ánima del Vacío invocada"] = {
1246244,
},
["Abisario invocado"] = {
1246245,
},
["Necrófago invocado"] = {
1246246,
},
["Maligno de maná invocado"] = {
1246247,
},
["Saltadrusts invocado"] = {
1246248,
},
["Sombra invocada"] = {
1246249,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Critter"] = {
1246252,
},
["[DNT] Spawn H 3 loop"] = {
1246254,
},
["Añadir jarra tradicional de la Fiesta de la Cerveza"] = {
1246265,
},
["Añadir muñeco-diana venthyr"] = {
1246266,
},
["Añadir mesa de piedra dracónica"] = {
1246267,
},
["Añadir mesa de piedra pentagonal"] = {
1246268,
},
["Añadir aplique de Valdrakken"] = {
1246269,
},
["Añadir barril con franjas de Valdrakken"] = {
1246270,
},
["Añadir cajón de almacenamiento de Valdrakken"] = {
1246271,
},
["Añadir cajón de almacenamiento de Valdrakken largo"] = {
1246272,
},
["Añadir cerca de Valdrakken"] = {
1246273,
},
["Añadir poste de cerca de Valdrakken"] = {
1246274,
},
["Añadir jarrón verdeante de Valdrakken"] = {
1246275,
},
["Añadir fuente de jardín de Valdrakken"] = {
1246276,
},
["Añadir telescopio de Thaldraszus"] = {
1246277,
},
["Añadir cama nido dracónica"] = {
1246278,
},
["Collect [DNT] Valdrakken Bookcase - DO NOT USE - newer asset in place"] = {
1246279,
},
["Añadir candelabro de Valdrakken"] = {
1246280,
},
["Añadir escritos de dracthyr estudioso"] = {
1246281,
},
["Añadir literatura del Vuelo Azul"] = {
1246282,
},
["Añadir literatura del Vuelo Verde"] = {
1246283,
},
["Añadir literatura del Vuelo Rojo"] = {
1246284,
},
["Añadir alfombra circular dracónica"] = {
1246285,
},
["Añadir bandido manco no letal"] = {
1246286,
},
["Poción de sabio"] = {
1246679,
1296729,
1331902,
},
["[DNT] [AUTOGEN] Collect DuelingFlag_HousingProp.m2 - DO NOT USE - tester asset"] = {
1246287,
},
["Añadir el gran tesoro"] = {
1246288,
},
["Añadir portal a la condenación"] = {
1246289,
},
["Ingredient A (Steel Ingot) Visuals"] = {
1246292,
},
["Ingredient B (Water) Visuals"] = {
1246293,
},
["Ingredient C (Phoenix Feather) Visuals"] = {
1246294,
},
["Ingredient D (Wyrmdust) Visuals"] = {
1246297,
},
["Vincular a las Sombras"] = {
1246300,
},
["AI Advert - Endeavor - Mechagon -  Mechagnome Teleport"] = {
1246310,
},
["Acción de pulsación establecida en visitante mecagnomo"] = {
1246311,
},
["M3DDY de bolsillo"] = {
1246312,
},
["Invocar miniequipo médico"] = {
1246313,
},
["[dnt] Fear"] = {
1246314,
1277156,
},
["[dnt] Despawn (with Delay)"] = {
1246315,
},
["Meddy Dialogue (DNT)"] = {
1246317,
},
["Miniequipo médico"] = {
1246320,
1246321,
},
["Spotlight (Scaled to Creature)(50% Alpha)"] = {
1246322,
},
["Cortador de fase"] = {
1246323,
1246324,
1246328,
1247713,
},
["Rayador de fase"] = {
1246325,
},
["¡Mortificado!"] = {
1246326,
},
["First Vision Trigger"] = {
1246330,
},
["Segunda visión"] = {
1246331,
1246449,
},
["Tercera visión"] = {
1246332,
1246450,
},
["KC: Clues [DNT]"] = {
1246334,
},
["Invocar a Meddy"] = {
1246335,
},
["Has pulsado el botón"] = {
1246336,
},
["[DNT] 11.2.7 - Neighborhood - Intiaitive - Mechagon - Phase Aura - (JKM)"] = {
1246337,
},
["Profundidad de la Horda"] = {
1246340,
},
["Profundidad de la Alianza"] = {
1246341,
},
["Permitir que la gente se esconda"] = {
1246342,
},
["Poción de sangre de fase"] = {
1246344,
1246345,
1246346,
1248290,
1248291,
1248294,
1248303,
1248308,
},
["Poderío"] = {
1246347,
},
["Hambre del más allá"] = {
1246357,
1248322,
},
["Explosión galvánica"] = {
1246359,
},
["Astucia callejera"] = {
1246366,
},
["[DNT]Disqualified Aura"] = {
1246368,
},
["Cacería de fase"] = {
1246369,
1246371,
},
["Morta'ka contenido"] = {
1246370,
},
["Despertar la flor de Luz"] = {
1246372,
1246382,
1246527,
1246559,
},
["Vestigios de Conquista"] = {
1246374,
},
["Vestigios de Entropía"] = {
1246375,
},
["Hoja a medio formar"] = {
1246376,
1257506,
},
["Corazón del Devorador"] = {
1246377,
},
["En letargo"] = {
1246379,
},
["Escuchar el ansia de sangre"] = {
1246381,
1246383,
1246465,
1246467,
},
["Seekers 01 (DNT)"] = {
1246420,
},
["Mancillado por la flor de Luz"] = {
1246443,
},
["Update Interaction [DNT]"] = {
1246444,
},
["Reacción de la nada"] = {
1246446,
},
["Primera visión"] = {
1246447,
},
["Seekers 02 (DNT)"] = {
1246451,
},
["Seekers 03 (DNT)"] = {
1246452,
},
["[dnt] Void Channeling / Precast"] = {
1246459,
1270676,
},
["Tajo de falla"] = {
1246461,
1246462,
1258401,
},
["Hoja de zarza"] = {
1246468,
1260787,
},
["[DNT] Remix Intro"] = {
1246470,
},
["[DNT] Apparatus Missile"] = {
1246471,
},
["Autoridad empírea"] = {
1246481,
},
["Veredicto contundente"] = {
1246488,
},
["Acechador de sonido de tamiz arcanomátrico"] = {
1246489,
1246511,
},
["Paso de las zarzas"] = {
1246492,
},
["Cancel Holding Brew [DNT]"] = {
1246495,
1246498,
1246500,
1246501,
1246503,
1246504,
},
["Charge Straight Forward (DNT)"] = {
1246499,
},
["{DNT} Remove Extras"] = {
1246510,
},
["Despertar de raíz"] = {
1246518,
1246520,
},
["[DNT] Summon Cosmetics"] = {
1246519,
},
["Vehicle Casts: Saddled Up [DNT]"] = {
1246528,
},
["Vehicle Casts: Cancel Saddled Up [DNT]"] = {
1246529,
},
["Sigilos Arcanos"] = {
1246530,
1246531,
},
["[DNT]hit by soul orb"] = {
1246532,
},
["Unidad entrópica"] = {
1246536,
1246537,
},
["[DNT]Ok to break the machine"] = {
1246538,
},
["Atadura de la nada"] = {
1246541,
1246542,
},
["[DNT] Object Cosmetic"] = {
1246546,
1246548,
},
["Aniquilador empíreo"] = {
1246552,
1246755,
},
["Alma templada"] = {
1246555,
},
["Inmolación espontánea"] = {
1246556,
1292047,
},
["[DNT] Object Cosmetic - Destroyed"] = {
1246557,
},
["Abrazo de la guadaña"] = {
1246558,
},
["[ DNT]11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Area Aura"] = {
1246560,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Update Interactions"] = {
1246561,
},
["[DNT]Zo'phex Qualifying Aura"] = {
1246563,
},
["[DNT] Void Rift Audio"] = {
1246564,
},
["[DNT]Menagerie Qualifying Aura"] = {
1246567,
},
["[DNT]Mailroom Qualifying Aura"] = {
1246568,
},
["[DNT]Speakeasy Qualifying Aura"] = {
1246569,
},
["[DNT]Ninja Qualifying Aura"] = {
1246570,
},
["[DNT]Titan Qualifying Aura"] = {
1246571,
},
["[DNT]Pirate Dragon Qualifying Aura"] = {
1246572,
},
["[DNT] 12.1.7 GM3 - System - Arcanist"] = {
1246573,
},
["Mecabomba"] = {
1246575,
1246722,
},
["Vacío implosivo"] = {
1246576,
1246723,
},
["Rugido de Nalorakk"] = {
1246578,
1246725,
},
["Tótem conductivo"] = {
1246579,
1246726,
},
["Flechas buscacorazones"] = {
1246581,
1246727,
},
["Raíces apresadoras"] = {
1246582,
1246728,
},
["Erupción de la Luz"] = {
1246583,
1246729,
},
["Destrozo del Vacío"] = {
1246585,
1246731,
},
["Congelación súbita"] = {
1246586,
1246732,
},
["Maná salvaje"] = {
1246587,
1246733,
},
["Espinas detonantes"] = {
1246588,
1246734,
},
["[DNT]Empowered Broker Qualifying Aura"] = {
1246590,
},
["[DNT]Aura Checks"] = {
1246606,
},
["Haz de Luz concentrado"] = {
1246607,
1246751,
1253690,
1253694,
1276747,
1302809,
1302811,
},
["Master EAB Control [DNT]"] = {
1246608,
},
["Tallador celestial"] = {
1246610,
1246758,
},
["Precisión Arcana"] = {
1246611,
1246757,
},
["Astilla de energía"] = {
1246612,
1246754,
},
["Orden verdeante"] = {
1246617,
1246618,
1255371,
1255372,
1280661,
},
["Arsenal: armamento desgastado del Martillo Crepuscular"] = {
1246619,
},
["Sobrecargando la succión de maná"] = {
1246622,
},
["[DNT] Control Bunny Clickable Box"] = {
1246623,
},
["Furia del bosque"] = {
1246628,
1246629,
1246630,
},
["Kill Credit (DNT) - chose lie"] = {
1246631,
},
["[DNT] 12.1.7 GM3 - System - Outfitter"] = {
1246633,
},
["[DNT] 12.1.7 GM3 - System - Attributes"] = {
1246635,
},
["[DNT] 12.1.7 GM3 - System - Antiquarian"] = {
1246636,
},
["[DNT] Free Captive"] = {
1246638,
},
["Activación de predicción"] = {
1246639,
},
["Fireball [DNT]"] = {
1246640,
},
["Ingredient D Visuals"] = {
1246644,
},
["Ping Big Bloom [DNT]"] = {
1246647,
},
["[DNT] Overload Cage - Ping Bunny"] = {
1246648,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["Elixir de Yu'relen"] = {
1246655,
},
["Frasco sanador"] = {
1246659,
},
["Savialuz"] = {
1246660,
1246753,
},
["Rend [DNT]"] = {
1246662,
},
["Álulas infectadas"] = {
1246666,
},
["Hammer of Justice [DNT]"] = {
1246667,
},
["Holding Letter [DNT]"] = {
1246668,
},
["Catalizador sanguino"] = {
1246674,
},
["Tintura hechicera"] = {
1246676,
},
["Brebaje efervescente"] = {
1246688,
1251425,
},
["Poción de energía"] = {
1246707,
1319562,
1319597,
},
["Asustado."] = {
1246711,
},
["[DNT]check stack of aura visual"] = {
1246712,
},
["Votado"] = {
1246718,
},
["[DNT] Create Flower"] = {
1246721,
},
["[DNT] Breath Facing"] = {
1246743,
},
["Persuadir"] = {
1246748,
},
["Floating Teapot [DNT]"] = {
1246750,
},
["Maestría: Congelar y trizar"] = {
1246752,
},
["Grilletes mágicos"] = {
1246756,
1246997,
1247000,
1247001,
},
["Vacío residual"] = {
1246759,
},
["Medir corrupción"] = {
1246762,
},
["Fel Dampening Ward - Apply Shader Aura"] = {
1246766,
},
["Pruebas realizadas recientemente"] = {
1246770,
},
["¡Corrupto!"] = {
1246771,
},
["[DNT]hit by soul orb(current target)"] = {
1246772,
},
["Destrozapulso"] = {
1246775,
1250008,
},
["Té de flor fantasma"] = {
1246776,
1247739,
},
["Añadir mesa de almacenamiento del Ventajo"] = {
1246777,
},
["Volador del Vacío azur"] = {
1246781,
},
["Ping Corrupted Creature [DNT]"] = {
1246782,
},
["Vestiduras de caminaluz"] = {
1246785,
},
["Núcleo estelar"] = {
1246787,
1246930,
},
["[DNT] Collecting - AICast"] = {
1246788,
},
["[DNT] Galvanic Rifle Override"] = {
1246790,
},
["[DNT] Sky Rift"] = {
1246794,
1247304,
1247308,
1247309,
1247310,
},
["[DNT] Captive Comsetic Aura"] = {
1246795,
},
["Desgarrón temporal"] = {
1246796,
},
["[DNT] Infernal Spawn"] = {
1246800,
},
["Destrozo abisal"] = {
1246803,
},
["Invocando a Heka'tamos"] = {
1246808,
},
["Ritual Cosmetic"] = {
1246809,
1246812,
1246814,
},
["Beber té"] = {
1246810,
1249583,
1249586,
},
["Trizar mejorado"] = {
1246811,
},
["Espora del Vacío"] = {
1246813,
},
["El anillo 1"] = {
1246815,
},
["Ropero de invencibilidad"] = {
1246818,
},
["Magma abrasador"] = {
1246821,
1246825,
},
["Final del viaje (temporada 3)"] = {
1246824,
},
["Flecha buscarrodillas"] = {
1246826,
1246833,
},
["[DNT] Unstable Mixture Ping"] = {
1246828,
},
["Planta marchita - Azotador"] = {
1246830,
},
["Zapador de la Guardia de las Sombras"] = {
1246835,
},
["Botas de ceguera veloz"] = {
1246841,
1246844,
},
["Sobrecargar barrera Arcana"] = {
1246843,
},
["[DNT] Arcane Barrier Cosmetic"] = {
1246846,
},
["[DNT]Energy"] = {
1246848,
},
["Zarzas florecientes"] = {
1246849,
1246852,
},
["Baraja de varias cosas"] = {
1246850,
1246853,
1246854,
1246859,
},
["Fijar falso"] = {
1246857,
1246880,
},
["Esencia de flor de Luz"] = {
1246858,
1246866,
1247036,
1247160,
1308388,
},
["Martin Furia"] = {
1246861,
1246863,
},
["Void Elf Destroy Cannon [DNT]"] = {
1246864,
},
["Tirar de planta marchita"] = {
1246867,
},
["Akil'zon, loa de la victoria"] = {
1246869,
},
["[DNT]Relocator Cooldown Aura"] = {
1246873,
},
["Tarro de mayonesa infinita"] = {
1246876,
1246879,
},
["Abrumar presa"] = {
1246877,
1266249,
},
["[DNT] Talent Tree - Creat Trait Config"] = {
1246878,
1252929,
},
["[DNT] Fixating"] = {
1246883,
},
["[DNT] Ping Ent"] = {
1246885,
},
["Enormous Roar [DNT]"] = {
1246886,
},
["Impacto del pesar"] = {
1246887,
},
["Armilla ren'dorei tenebrosa"] = {
1246889,
},
["Lira sin'dorei enjoyada"] = {
1246891,
},
["Estatua de los Altonato esplendoroso"] = {
1246892,
},
["Réplica de mural haranir"] = {
1246893,
},
["Reloj de arena sin'dorei brillante"] = {
1246894,
},
["Arpa de fénix brillante"] = {
1246895,
},
["[DNT] Summon Spores"] = {
1246896,
},
["[DNT] Spawn Infernal"] = {
1246897,
1246900,
},
["[DNT] Infernal Check"] = {
1246899,
1246901,
},
["Pico sin'dorei animado"] = {
1246902,
},
["Depósito postal ren'dorei"] = {
1246903,
},
["Escoba embrujada"] = {
1246904,
},
["Fuente de agua reluciente"] = {
1246905,
},
["Martillo sin'dorei animado"] = {
1246906,
},
["Tomo de magias thalassianas hechizado"] = {
1246907,
},
["Hoguera de llamarraíz"] = {
1246908,
},
["Vinosol thalassiano autoservible"] = {
1246909,
},
["Niebla radiante"] = {
1246910,
},
["Cosmetic - Void Teleport In"] = {
1246911,
1266245,
1293822,
1296005,
1303931,
},
["Maleficio vinculante"] = {
1246914,
},
["Almohada de Lunargenta chic"] = {
1246919,
},
["Fade from Black - Loaded Into Wandering Isle zone [DNT]"] = {
1246920,
},
["Pilones de infusión"] = {
1246921,
1246990,
1246991,
1246993,
1247637,
1247663,
1247664,
1247665,
1247672,
1247971,
1247972,
1250103,
1252185,
},
["Indumentaria: Colección ceremonial de los Barbabronce"] = {
1246924,
},
["Indumentaria: Colección ceremonial del Portavoz"] = {
1246928,
},
["Alforja de zancavacío"] = {
1246929,
},
["Halazzi, loa de la caza"] = {
1246931,
},
["Jan'alai, loa de la magia"] = {
1246932,
},
["Nalorakk, loa de la guerra"] = {
1246933,
},
["Kulzi, loa de la medicina"] = {
1246934,
},
["Filo, loa de la infancia"] = {
1246935,
},
["Pahk, loa del abismo"] = {
1246936,
},
["Alfombra de pelaje sin'dorei estampada"] = {
1246937,
},
["Estante de muro haranir envuelto en cuero"] = {
1246938,
},
["Cama con dosel haranir"] = {
1246939,
},
["Mesa haranir sencilla"] = {
1246940,
},
["Alfombra haranir cosida"] = {
1246941,
},
["Silla haranir recia"] = {
1246942,
},
["Almohada de cuero haranir acolchada"] = {
1246943,
},
["Mot'amra, loa de la pestilencia"] = {
1246944,
},
["Activar emisor Arcano"] = {
1246945,
},
["Indumentaria: Colección ceremonial de los Martillo Salvaje"] = {
1246946,
},
["Oleada de lo Arcano"] = {
1246947,
},
["Indumentaria: Colección ceremonial de los Hierro Negro"] = {
1246951,
},
["Bilis floreciente"] = {
1246952,
1246953,
1260800,
1260801,
1285838,
1285883,
1285885,
1285892,
},
["Lameabismos"] = {
1246955,
},
["Eco primigenio"] = {
1246957,
},
["[DNT] Throw Missile"] = {
1246958,
},
["[DNT] Warp Stalker Catch"] = {
1246961,
1246964,
},
["Sudario psíquico"] = {
1246965,
1246968,
},
["Esencia umbría"] = {
1246966,
},
["Añadir baúl de Ventormenta"] = {
1246969,
},
["Añadir mesa de madera de Ventormenta grande"] = {
1246970,
},
["Añadir banco de madera de Ventormenta"] = {
1246971,
},
["Añadir taburete de madera de Ventormenta"] = {
1246972,
},
["Añadir mesa de madera de Ventormenta"] = {
1246973,
},
["Añadir peñasco redondeado por arriba"] = {
1246974,
},
["Añadir peñasco plano"] = {
1246975,
},
["Añadir peñasco cimacolina"] = {
1246976,
},
["Ojos vendados"] = {
1246980,
},
["Salva de lanzas venenosas"] = {
1246986,
1246987,
1247028,
1247030,
1253315,
1253326,
},
["[DNT] Rescue Bark - Ethereal"] = {
1247009,
},
["Presagista del fin de los días"] = {
1247010,
},
["[DNT] Rescue Bark - Void Elf"] = {
1247017,
},
["Invocado"] = {
1247019,
},
["[DNT] Bonfire - HWT"] = {
1247020,
},
["Trizar profundo"] = {
1247025,
},
["Nova de exceso"] = {
1247029,
},
["Arrebato fluorescente"] = {
1247039,
},
["Desafío de Astalor"] = {
1247041,
1248063,
},
["12.0 Max - Q02a/Q02b - Quest Accept VO"] = {
1247042,
},
["Hiperinfusión"] = {
1247045,
},
["Succión del Vacío"] = {
1247046,
},
["Escudo fluorescente"] = {
1247050,
},
["Poderío de flor de Luz"] = {
1247052,
},
["Enfoque gélido"] = {
1247055,
},
["Zarcillos electrizantes"] = {
1247056,
1247057,
},
["Golpe serrado"] = {
1247058,
},
["Fileteando"] = {
1247064,
},
["Trasladador"] = {
1247065,
1247079,
},
["Añadir letrero del Punto de la Fundadora"] = {
1247068,
},
["Añadir guja kaldorei ornamental"] = {
1247069,
},
["Añadir refinería de kafa grúmel"] = {
1247070,
1262463,
},
["Añadir tienda grúmel"] = {
1247071,
},
["Añadir montón de jarras de kafa"] = {
1247072,
},
["Añadir leche en polvo para kafa"] = {
1247073,
1262469,
},
["Añadir letrero del Salón Juego de Manos"] = {
1247074,
1262470,
},
["Añadir mesa de kafa de Dalaran"] = {
1247075,
1262474,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue02.m2"] = {
1247076,
},
["Pilón de estasis"] = {
1247083,
},
["Torbellino de Vacío"] = {
1247085,
},
["[DNT] Siphon Stave Trail - West"] = {
1247088,
},
["Cono de Escarcha"] = {
1247090,
},
["[DNT] Siphon Stave Trail - Central"] = {
1247092,
},
["Don del tecnomántico"] = {
1247093,
},
["[DNT] Siphon Stave Trail - Eastern"] = {
1247096,
},
["Pintando mural"] = {
1247108,
},
["¿Lindo?"] = {
1247128,
},
["¿Da miedo?"] = {
1247129,
},
["Plegarias eficientes"] = {
1247131,
},
["Ritual de transformación"] = {
1247134,
},
["¡Envío rápido de raíces!"] = {
1247135,
},
["Doblega las raíces para que cumplan la voluntad de Ruilla."] = {
1247148,
},
["Relic 06 - Wire Uncrossing Mini-Game 03 - Kill Credit to Player Only + Cancel Aura [DNT]"] = {
1247151,
},
["Aura de jugador"] = {
1247155,
1293467,
},
["Arcane Manifestation Death Cosmetic"] = {
1247158,
},
["Masacrar presa"] = {
1247161,
1247191,
},
["Void Manifestation Death Cosmetic"] = {
1247162,
},
["[DNT] Outsiders Leave"] = {
1247165,
},
["Enfoque en la sanación"] = {
1247166,
},
["Devolver pesar"] = {
1247167,
},
["Relic 06 - Area Trigger - Poison from Above [DNT]"] = {
1247172,
},
["[DNT]Cancel Root Dash Delivery Aura"] = {
1247173,
},
["Relic 06 - Poison from Above - Cancel Area Trigger Aura + Kill Credit with Label [DNT]"] = {
1247177,
},
["Pozo espiritual"] = {
1247178,
},
["[DNT] Hidden Altar - Door Visual"] = {
1247184,
},
["Rejuvenecer azotador chamuscado"] = {
1247185,
},
["Flecha angustiosa"] = {
1247196,
1247197,
},
["Calmar la tierra"] = {
1247203,
},
["[DNT] Brew Tea"] = {
1247204,
},
["Zarpa fractal"] = {
1247212,
1247213,
1247215,
},
["[DNT] Boss Channeling Visual - Wider Circle"] = {
1247222,
},
["[DNT] Siphon Stave Trail - Issam"] = {
1247223,
},
["[DNT] Om'taha to Player"] = {
1247225,
},
["[DNT] Sleeping"] = {
1247226,
},
["Dark Mojo Visual"] = {
1247228,
},
["[DNT] Bonfire - Horde"] = {
1247235,
},
["[DNT] Bonfire - Alliance"] = {
1247236,
},
["[DNT] Wastes Sparkle"] = {
1247250,
},
["Protegido por la naturaleza"] = {
1247255,
},
["[DND] Trading Post Activity - Credit"] = {
1247256,
},
["[DNT] Burning Writ-Weaver"] = {
1247257,
},
["[DNT] Goddess' Call"] = {
1247258,
},
["[DNT] Memorial Plaque"] = {
1247259,
},
["[DNT] Cancel All Barge Auras - Quest Abandon"] = {
1247260,
},
["[DNT] Bonfire - Goodbye"] = {
1247268,
},
["[DNT] Cancel All Barge Convos"] = {
1247269,
},
["Intervención de Russula"] = {
1247270,
},
["Raíz del Mundo"] = {
1247271,
},
["Llamada de On'ohia"] = {
1247272,
},
["[DNT] Bonfire - Silly"] = {
1247273,
},
["Esperanza del Cielo"] = {
1247274,
},
["[DNT] Bonfire - Nothing"] = {
1247276,
},
["Caos de asaltante temporal"] = {
1247283,
},
["[DNT] Test Targeting"] = {
1247286,
},
["Hex Guard Cosmetic - Hex Mask 01"] = {
1247292,
},
["Hex Guard Cosmetic - Tiki  Mask 01"] = {
1247293,
},
["Hex Guard Cosmetic - Tiki  Mask 02"] = {
1247294,
},
["Tambor de lazos renovados"] = {
1247311,
1247625,
1247626,
1247627,
1247628,
1247951,
1269166,
},
["Relic 06 - Accepting Guardianship 01 - Root + Client-Side Scene [DNT]"] = {
1247314,
},
["Relic 06 - Accepting Guardianship 02 - Kill Credit with Label to Player Only [DNT]"] = {
1247315,
},
["Npc Join Player Party"] = {
1247322,
1247558,
1249690,
},
["Añadir puesto de barricas de Ventormenta"] = {
1247323,
},
["Añadir cesta tejida de los Páramos de Poniente"] = {
1247324,
},
["Añadir glorieta de Ventormenta"] = {
1247325,
},
["Añadir pérgola y cuenca de Ventormenta"] = {
1247326,
},
["Añadir pérgola arqueada de Ventormenta"] = {
1247327,
},
["Añadir letrina de madera"] = {
1247328,
},
["Añadir estante de escriba kaldorei"] = {
1247329,
},
["Añadir hoguera para cocinar"] = {
1247331,
},
["Añadir palmera suculenta del Ventajo"] = {
1247332,
},
["Añadir cactus luchador del Ventajo"] = {
1247333,
},
["Añadir planta rodadora del Ventajo"] = {
1247334,
},
["Añadir palmera del Ventajo"] = {
1247335,
},
["Añadir arbusto de arándanos de Nagrand"] = {
1247336,
},
["Añadir arbusto de hosta de Los Baldíos"] = {
1247337,
},
["Añadir árbol lanzardiente de Azshara"] = {
1247338,
},
["Añadir zona de hierba resistente del Ventajo"] = {
1247339,
},
["Añadir cactus de Durotar en flor"] = {
1247340,
},
["Añadir acacia del Ventajo"] = {
1247341,
},
["Añadir pincelblanco de Elwynn"] = {
1247342,
},
["Añadir goblárbol del Ventajo"] = {
1247343,
},
["Añadir flores de aster del anochecer"] = {
1247344,
},
["Añadir pincel rosa del Ventajo"] = {
1247345,
},
["Añadir rosumbría"] = {
1247346,
},
["Añadir arbusto de baya ocaso"] = {
1247347,
},
["Añadir pincelsombra del Bosque del Ocaso"] = {
1247348,
},
["Añadir hiedra reptante de celosía"] = {
1247349,
},
["Añadir matorral de sicomoro del Bosque del Ocaso"] = {
1247350,
},
["Añadir florecimiento espiritual"] = {
1247351,
},
["Añadir rosa gilneana"] = {
1247352,
},
["Añadir arbusto de amanecer de Lunargenta"] = {
1247353,
},
["Añadir zona de hierba floreciente del Punto de la Fundadora"] = {
1247354,
},
["Añadir pila de hojas otoñales"] = {
1247355,
},
["Añadir castaño joven"] = {
1247356,
},
["Añadir pincelflama del Ventajo"] = {
1247357,
},
["Añadir piedra conmemorativa dracónica"] = {
1247358,
},
["Añadir espejo majestuoso de dragón"] = {
1247359,
},
["Añadir taburete de piedra de Valdrakken"] = {
1247360,
},
["Añadir trono dorado de Valdrakken"] = {
1247361,
},
["Añadir juego de té de dracthyr elegante"] = {
1247362,
},
["Añadir cofre de tesoro de dragón"] = {
1247363,
},
["Añadir tienda de mercado de Valdrakken"] = {
1247364,
},
["Añadir cajón de madera élfico"] = {
1247365,
},
["Núcleo negro"] = {
1247370,
1247375,
},
["Elegido de Nalorakk"] = {
1247374,
1267088,
1282836,
},
["Tótem volátil"] = {
1247376,
1247516,
1309924,
1309925,
},
["Xylem rezumante"] = {
1247377,
1247644,
},
["Relic 06 - Root Path Client-Side Scenes [DNT]"] = {
1247380,
},
["Relic 06 - PC BattleRoar Animkit to Chase away Poison from Above [DNT]"] = {
1247388,
},
["Añadir banco de trabajo de Ventormenta"] = {
1247389,
},
["Añadir escritorio de escriba de Villanorte"] = {
1247390,
},
["Añadir tienda de joyero"] = {
1247391,
},
["Añadir caseta de perro de madera"] = {
1247392,
},
["Añadir cama de soldado de la Alianza"] = {
1247393,
},
["Añadir carromato de vendedor ambulante de Ventormenta"] = {
1247394,
},
["Misión del mundo de K'aresh"] = {
1247398,
},
["[DNT]So'leah Great Vault Credit Aura"] = {
1247399,
},
["Portal al Bosque Canción Eterna"] = {
1247406,
},
["Portal a Z2"] = {
1247407,
},
["Portal a Z3"] = {
1247408,
},
["Portal a Z4"] = {
1247409,
},
["Portal a la diversión"] = {
1247410,
},
["Podredumbre de raíces"] = {
1247411,
},
["[DNT] Brain Channel - Nature Beam"] = {
1247414,
},
["Presa debilitada"] = {
1247415,
},
["Velo rojo, mano a punto"] = {
1247421,
},
["Valor agostador"] = {
1247422,
},
["Consunción de la nada"] = {
1247424,
},
["Acero afilado y frío"] = {
1247492,
},
["Fase de orador del Sino"] = {
1247502,
},
["Haz de flor de Luz"] = {
1247513,
1260803,
1285894,
},
["Raíz vil"] = {
1247517,
1259067,
},
["Summon Voidstalkers [DNT]"] = {
1247518,
},
["Combustión explosiva"] = {
1247522,
1247524,
},
["Pedacitos de alma grumosos"] = {
1247523,
},
["Hechicería esférica"] = {
1247525,
},
["[DNT] Rootways - Portal"] = {
1247530,
},
["[DNT] Rootway Burst - Portal"] = {
1247532,
},
["Glotón de almas"] = {
1247534,
},
["Ráfaga de flor de Luz"] = {
1247536,
},
["Instinto demoníaco"] = {
1247538,
},
["Refracción cristalina"] = {
1247544,
},
["Summon Voidstalkers - Portals [DNT]"] = {
1247545,
},
["Aggro Ping 50 [DNT]"] = {
1247546,
},
["[DNT] 11.2.7 Sound - Housing - Ambience - Test - Void - Enabler"] = {
1247548,
},
["[DNT] 11.2.7 Sound - Housing - Ambience - Test - Flavor - Enabler"] = {
1247552,
},
["Golpe crítico renovado"] = {
1247568,
},
["Celeridad renovada"] = {
1247569,
},
["Maestría renovada"] = {
1247570,
},
["Versatilidad renovada"] = {
1247571,
},
["Liberando a Nadia"] = {
1247572,
},
["[DNT] Feed Tea"] = {
1247573,
},
["Claridad de Akil'zon"] = {
1247577,
1301768,
},
["Presteza de Halazzi"] = {
1247578,
},
["Calidez de Jan'alai"] = {
1247579,
1308662,
},
["Resolución de Nalorakk"] = {
1247580,
},
["Sonido arcanomátrico descendiendo"] = {
1247585,
},
["[DNT] Create Bonfire"] = {
1247595,
},
["[DNT]Telekinetic Onslaught Ping"] = {
1247600,
},
["[DNT]Desaturate"] = {
1247602,
1247604,
},
["[DNT] Freedom"] = {
1247603,
},
["Ola de gravedad"] = {
1247611,
1247612,
1250836,
1250838,
},
["Equiparse con atuendo de transfiguración"] = {
1247613,
1263886,
1283376,
},
["Channel: Cosmic Void Beam to Target Base [DNT]"] = {
1247614,
},
["[DNT] Launch Housing Tutorial - 01"] = {
1247620,
},
["[DNT] Launch Housing Tutorial Aura - 01"] = {
1247621,
},
["[DNT] Housing Tutorial Tour Cred"] = {
1247622,
},
["Regalo de Shadra"] = {
1247624,
1248161,
},
["Estrella en un tarro"] = {
1247632,
1247681,
},
["[DNT] [Do not use] UX test break all machine"] = {
1247633,
},
["Prueba de Eternus: Arenas del tiempo"] = {
1247636,
1247643,
},
["Salva de espinas florecientes"] = {
1247641,
1260790,
},
["Venda de repuesto de Adarus"] = {
1247645,
1247656,
1247724,
},
["Summon Voidstalkers - Portal 1 [DNT]"] = {
1247647,
},
["Summon Voidstalkers - Portal 2 [DNT]"] = {
1247648,
},
["Summon Voidstalkers - Portals and Voidstalkers 1. Cover [DNT]"] = {
1247649,
1292528,
},
["Summon Voidstalker 1 [DNT]"] = {
1247650,
},
["Summon Voidstalker 2 [DNT]"] = {
1247652,
},
["[DNT] Capital City - Embassy"] = {
1247654,
},
["[DNT] Clear Quest"] = {
1247659,
1251769,
1252221,
},
["Añadir tumbona playera relajante goblin con soporte para la taza"] = {
1247660,
},
["Añadir taburete de Amirdrassil"] = {
1247661,
},
["Bombardero de la Fiesta de la Cerveza"] = {
1247662,
},
["Añadir estante élfico con encanto"] = {
1247666,
},
["Disparo de espora de Luz"] = {
1247669,
},
["No veo... nada de nada"] = {
1247671,
},
["[DNT] Taunt Crowd - On Channel Interrupted"] = {
1247678,
},
["[DNT] [Do not use] UX test break 1 machine"] = {
1247682,
},
["Pincho de espinas"] = {
1247685,
1247746,
},
["Trampa de traslación artesanal"] = {
1247687,
1247690,
},
["Enmoheciendo"] = {
1247688,
},
["Proteger y sanar Harandar"] = {
1247696,
},
["Cálculo de Moratari"] = {
1247702,
1247705,
1247710,
},
["[DNT] Boss 2 Approach"] = {
1247703,
1247709,
1247711,
1247715,
},
["[DNT]Shadow soul Edge Glow"] = {
1247714,
},
["[DNT]Arcane soul Edge Glow"] = {
1247717,
},
["Borrar Ponerse al día"] = {
1247718,
},
["Iniciar Ponerse al día con The War Within"] = {
1247722,
1247723,
1247725,
1247726,
},
["[DNT] Unit Condition Vis Test - A"] = {
1247732,
},
["[DNT] Unit Condition Vis Test - B"] = {
1247733,
},
["Cute Vote [DNT]"] = {
1247735,
},
["Scary Vote [DNT]"] = {
1247737,
},
["Lanzahielo"] = {
1247743,
},
["Tiempo inclemente"] = {
1247744,
},
["Indumentaria: Armadura de placas de capitán marcado por el Vacío"] = {
1247748,
},
["Indumentaria: Equipo de batalla de asediador marcado por el Vacío"] = {
1247749,
},
["Indumentaria: Atuendo de hoja marcada por el Vacío"] = {
1247750,
},
["Indumentaria: Envolturas de vidente marcado por el Vacío"] = {
1247751,
},
["Prueba de Eternus: Líneas temporales manifestadas"] = {
1247752,
1247755,
},
["Líneas temporales manifestadas"] = {
1247757,
1247758,
1247760,
1247761,
1255767,
},
["Armonización glacial"] = {
1247759,
},
["Desestabilizar líneas temporales"] = {
1247762,
},
["[DNT]Silkworm Power Bar Color"] = {
1247763,
},
["Desestabilizar el tiempo"] = {
1247764,
},
["[DNT][DO not use] UX test switch range ethereal"] = {
1247765,
},
["[DNT] Shade Pings Sideras"] = {
1247766,
},
["[DNT][DO not use] UX test switch melee ethereal"] = {
1247767,
},
["[DNT][DO not use] UX test switch LT ethereal"] = {
1247768,
},
["Indumentaria: Fardo de capas etéreas"] = {
1247772,
},
["Fin del invierno"] = {
1247775,
1280757,
},
["Indumentaria: Alijo de lazos k'areshi"] = {
1247776,
},
["¡Lluvia de cometas!"] = {
1247778,
},
["Indumentaria: Alijo de fajín de los etéreos"] = {
1247779,
},
["Añadir cerca de Elwynn"] = {
1247780,
},
["Añadir poste de cerca de Elwynn"] = {
1247781,
},
["Añadir carromato de comida de Villadorada"] = {
1247782,
},
["Añadir portavelas de errante de ciudad"] = {
1247783,
},
["Añadir barril de Villanorte"] = {
1247784,
},
["Añadir cajón de almacenamiento de madera"] = {
1247785,
},
["Añadir mesa de dibujo de arquitecto"] = {
1247786,
},
["Añadir expositor de armas de Ventormenta"] = {
1247787,
},
["Añadir zona de hierba de Elwynn"] = {
1247788,
},
["Añadir extensión de hierba de Elwynn"] = {
1247789,
},
["[DNT] [AUTOGEN] Collect Rugged Brazier - DO NOT USE - neighborhood use only"] = {
1247790,
},
["Collect [DNT] Standing Rugged Brazier - DO NOT USE - neighborhood use only"] = {
1247791,
},
["[DNT] [AUTOGEN] Collect Rugged Fire Pit - DO NOT USE - neighborhood use only"] = {
1247792,
},
["Añadir trofeo de colmipala de Nesingwary"] = {
1247793,
},
["Añadir trofeo de alce de Nesingwary"] = {
1247794,
},
["Añadir rotonda corrompida por el Vacío"] = {
1247795,
},
["Añadir silla de madera tosca"] = {
1247796,
},
["Añadir zona de hierba pequeña de Elwynn"] = {
1247797,
},
["[DNT] Hex Glow"] = {
1247801,
},
["Eco pulsante"] = {
1247802,
},
["Motas del Vacío"] = {
1247805,
1247806,
},
["Invocar a mercenario hambriento"] = {
1247811,
1247813,
1247821,
1247824,
1247866,
1247868,
},
["Explosión de vómito"] = {
1247812,
},
["[DNT] Altar - Auto-Collect"] = {
1247814,
1247815,
1247817,
1247818,
1247819,
1247820,
1247822,
1247823,
1251321,
1251322,
1251575,
1251576,
},
["Eco repulsivo"] = {
1247846,
},
["[DNT] Cancel Steward Guardian Aura"] = {
1247884,
},
["Tiempo estabilizado"] = {
1247901,
},
["[DNT] Heckle"] = {
1247903,
1247905,
1247915,
1248370,
1248371,
1248373,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Uninteractable Script (Hufton)"] = {
1247906,
},
["Eliminar transfiguraciones actuales"] = {
1247917,
},
["Recoger bayas"] = {
1247920,
1247941,
},
["Cancel Bombing Run Clientscene [DNT]"] = {
1247927,
},
["Purifying Beam (Impact Visual) [DNT]"] = {
1247936,
},
["Latigazo umbrío"] = {
1247937,
1248006,
1248007,
1252885,
1271388,
},
["[DNT] Close to Steward"] = {
1247950,
},
["Portal a Aguja del Odio"] = {
1247954,
1247959,
},
["Carga de pérdida"] = {
1247957,
},
["Devolver sentimiento de pérdida"] = {
1247958,
},
["Orador del Sino: opción 1"] = {
1247961,
},
["12.0 Max Campaign - Ch 1 - Technicians Servicing Warframe"] = {
1247962,
},
["[DNT] Ping Steward - Cover"] = {
1247964,
},
["Orador del Sino: opción 2"] = {
1247968,
},
["Orador del Sino: opción 3"] = {
1247969,
},
["[DNT] Healing Wave"] = {
1247970,
},
["Bengala de cicatriz de Luz"] = {
1247975,
1247976,
1247984,
1255699,
1261558,
1264429,
1264439,
1264450,
1264452,
1265954,
1265960,
1265984,
1265985,
1271433,
},
["Recoger micropozo"] = {
1247977,
1247986,
},
["Prueba de Eternus: Ocaso del Infinito"] = {
1247979,
1247980,
},
["Fanatismo extremo"] = {
1247982,
},
["Ocaso del Infinito"] = {
1247983,
},
["Espíritu resucitado"] = {
1247992,
1247995,
1247996,
1248005,
},
["Asesino motivado"] = {
1247993,
},
["Prueba de Eternus: Reflejos del crepúsculo"] = {
1247994,
1248051,
},
["Infusión volátil"] = {
1247999,
1289647,
},
["Disipador de calor"] = {
1248002,
},
["Terminal oscura"] = {
1248009,
},
["Adepto de lanzamiento doble"] = {
1248014,
},
["Exploración astral"] = {
1248015,
},
["[DNT] Lightbloom Beam"] = {
1248020,
},
["[DNT] Lightbloom Teleport"] = {
1248022,
},
["Bota de moco"] = {
1248023,
},
["[DNT] Log"] = {
1248025,
},
["[DNT] Test Chat Emote"] = {
1248029,
},
["Credit - Market Guardian [DNT]"] = {
1248031,
},
["Protocolos de reparación disponibles"] = {
1248034,
},
["[DNT] Ping Thornmaw"] = {
1248036,
},
["Añadir arqueta de dragón nimbo dorado"] = {
1248037,
},
["Elección de Ponerse al día"] = {
1248038,
},
["Añadir expositor de armas de los Cinco Albores"] = {
1248039,
},
["Añadir Santuario de los Cinco Albores del Pez Humeante"] = {
1248040,
},
["Añadir carromato de estofado Zarpa Férrea"] = {
1248041,
},
["Añadir farol de hierro con caperuza"] = {
1248042,
},
["Añadir poste de luz de Ventormenta"] = {
1248043,
},
["Añadir réplica de altar de sangrevil"] = {
1248044,
},
["[DNT] [AUTOGEN] Collect Dreadscar Battle Planning Map - do not use - new asset"] = {
1248045,
},
["Añadir mesa de planes de los Cinco Albores"] = {
1248046,
},
["Añadir estandarte de la Cosecha Oscura"] = {
1248047,
},
["Invocar tomo"] = {
1248048,
1257537,
},
["Consultar el tomo"] = {
1248049,
1255165,
},
["Rompeorbes"] = {
1248052,
},
["Reflejos del crepúsculo"] = {
1248053,
1248054,
1249912,
},
["[DNT] Massive Damage"] = {
1248056,
},
["Esencia fundida"] = {
1248064,
},
["Potenciador de traslado"] = {
1248066,
},
["Portal a la Aguja del Pesar"] = {
1248069,
},
["[DNT] Bomb Spore Cosmetic"] = {
1248072,
},
["Portal a Aguja del Pesar"] = {
1248075,
},
["[DNT] Cancel Clientscene + Abandon Vehicle + Return"] = {
1248079,
},
["[DNT] Follow Trail 01"] = {
1248088,
},
["TransportGUID"] = {
1248092,
},
["[DNT] Reroll"] = {
1248097,
1277475,
},
["[DNT] Dagger Visual"] = {
1248098,
},
["[DNT] Dead Thornmaw Cosmetic"] = {
1248101,
},
["[DNT] Ping Bomb Spore"] = {
1248103,
},
["Galas de corsario velosalobre"] = {
1248104,
},
["Esqueje deformado por el abismo"] = {
1248105,
1248107,
1248307,
},
["Extraer fibra"] = {
1248106,
},
["Contrato de sangre"] = {
1248108,
1248109,
1249932,
},
["[DNT] Cancel Trail 01"] = {
1248110,
},
["Singularidad inestable"] = {
1248112,
1248116,
1248121,
1248130,
1263984,
1264188,
1264191,
1282770,
},
["Portal a Foso del Rencor (Mazmorra: Arena Lacravacua)"] = {
1248113,
1248117,
},
["Espía Crepuscular"] = {
1248114,
1266712,
},
["Iniciar Presagista"] = {
1248118,
},
["[DNT] Cosmetic Attack"] = {
1248124,
1248125,
},
["Pago con sangre"] = {
1248126,
},
["Inicio de disolver Sagrado + Puf"] = {
1248127,
},
["Quédate un rato: drama familiar"] = {
1248135,
},
["{DNT} Teleport to Northrend"] = {
1248136,
},
["Summon: Mount [DNT]"] = {
1248144,
},
["[DNT] Kill Credit for House Already Owned"] = {
1248145,
},
["[DNT] Summon Flower"] = {
1248149,
1248160,
},
["Fuera de la zona"] = {
1248155,
1254406,
1254407,
},
["Lanzar rótulo"] = {
1248157,
},
["Entorpecer a presa"] = {
1248159,
},
["¿Qué hay para el almuerzo?"] = {
1248164,
},
["Añadir gong de monasterio"] = {
1248166,
},
["Añadir estantería de Cicatriz del Terror"] = {
1248167,
},
["Añadir estrado Cicatriz del Terror"] = {
1248168,
},
["[PH] Trigger Minigame"] = {
1248170,
},
["Daga al cuello"] = {
1248172,
1249933,
},
["Añadir máscara tiki furiosa"] = {
1248176,
1306499,
},
["Añadir máscara vudú misteriosa"] = {
1248177,
},
["Añadir máscara Amani tocada por los espíritus"] = {
1248178,
},
["Añadir mesa del Vacío Cósmico"] = {
1248179,
},
["Añadir estatua de los Altonato esplendorosa"] = {
1248180,
},
["[DNT] Slow Aura"] = {
1248183,
1295373,
},
["[DNT]anim swap overwrite"] = {
1248185,
},
["Teletransporte a: Frontal de la Muerte"] = {
1248186,
1253942,
1289775,
},
["Saludar de dolor"] = {
1248191,
},
["Llamar a Secacorteza"] = {
1248194,
1248198,
},
["[DNT] Follow Trail 02"] = {
1248199,
},
["[DNT] Follow Trail 03"] = {
1248200,
},
["[DNT] Follow Trail 04"] = {
1248201,
},
["[DNT] Cancel Trail 02"] = {
1248202,
},
["[DNT] Cancel Trail 03"] = {
1248203,
},
["[DNT] Cancel Trail 04"] = {
1248204,
},
["Veneno cristalino"] = {
1248205,
1270889,
},
["[DNT] Scorpion Tail"] = {
1248208,
1261019,
1272451,
},
["Tajo de fase"] = {
1248209,
1248211,
},
["Teleport to Entrance (DNT)"] = {
1248212,
},
["Jurasangre"] = {
1248214,
},
["Indumentaria: Mantones alados de centinela hueco"] = {
1248215,
},
["[DNT]Littler machine on"] = {
1248216,
},
["Indumentaria: Coberturas viles salvajes de sabueso calcinado"] = {
1248220,
},
["Indumentaria: Plumas del águila madre"] = {
1248221,
},
["Pillarlos"] = {
1248222,
1248731,
},
["Indumentaria: Capas rúnicas inmaculadas de tejehechizos"] = {
1248223,
},
["Indumentaria: Sudarios de heraldo de medianoche"] = {
1248224,
},
["Indumentaria: Genialidad efímera de augur"] = {
1248225,
},
["Indumentaria: Brisa de tormentas caídas"] = {
1248226,
},
["Invocar a Astre"] = {
1248227,
1248732,
},
["Indumentaria: Capas doradas del batallón luciente"] = {
1248228,
},
["Indumentaria: Recuerdos de una estrella moribunda"] = {
1248230,
},
["Indumentaria: Manteos del eclipse súbito"] = {
1248231,
},
["Indumentaria: Chales de furia canalizada"] = {
1248232,
},
["Indumentaria: Locura omnisciente de inquisidor"] = {
1248233,
},
["Indumentaria: Manteos de arma viviente"] = {
1248234,
},
["Vestiduras de zancavacío"] = {
1248235,
},
["Ira de vinculadora de almas"] = {
1248236,
},
["Añadir blandón colgante tauren"] = {
1248238,
},
["Quest Push"] = {
1248241,
1248242,
1248245,
1248246,
1248247,
1248248,
1248249,
1248250,
1248251,
1248252,
1248253,
1248254,
},
["Agro cerca"] = {
1248258,
},
["[DNT] House Denied from Tocho - 01"] = {
1248265,
},
["[DNT] House Denied from Tocho - 02"] = {
1248266,
},
["[DNT] House Denied from Tocho - 03"] = {
1248267,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 01 - Guardian"] = {
1248275,
},
["[DNT] House Hunting Time Out - 01"] = {
1248279,
},
["[DNT] House Hunting Time Out - 02"] = {
1248280,
},
["[DNT] Housing - Tutorials - Clear Auras"] = {
1248284,
},
["[DNT] Brightthorn Entrance"] = {
1248285,
},
["Navegar a Lunargenta"] = {
1248297,
},
["[DNT] House Purchased"] = {
1248306,
1265354,
},
["Crestacuerno Kalu'ak"] = {
1248309,
},
["Indumentaria: Vestiduras de vidente desvinculado"] = {
1248310,
},
["Indumentaria: Atuendo de espadachín desvinculado"] = {
1248311,
},
["Indumentaria: Equipamiento de asediador desvinculado"] = {
1248312,
},
["Indumentaria: Armadura de placas completa de capitán desvinculado"] = {
1248313,
},
["Toque inhibidor"] = {
1248319,
1248323,
1248333,
},
["Ethereal Chest (DNT)"] = {
1248326,
},
["Añadir planetario de la Cosecha Oscura"] = {
1248330,
},
["Haces de prisión"] = {
1248332,
},
["Loom'ithar[DNT]"] = {
1248336,
},
["Dispensador de bombalones automático dañado"] = {
1248340,
},
["Volar como un águila"] = {
1248341,
1248376,
},
["Pitched (DNT)"] = {
1248342,
},
["Landed (DNT)"] = {
1248346,
},
["[DNT] AICast - Killer Heckle"] = {
1248375,
},
["[DNT] Heckler Cosmetic"] = {
1248404,
},
["Hex Guard Cosmetic - Tiki  Mask 03"] = {
1248407,
},
["[DNT] Heckle Death"] = {
1248408,
},
["Oleada cósmica"] = {
1248418,
},
["[DNT] Haranir Allied Race Border"] = {
1248426,
},
["[DNT] Haranir Allied Race Border - Area Trigger"] = {
1248427,
},
["Error de impresión tridimensional"] = {
1248428,
1248429,
},
["Equipamiento propulsor de biocombustible dañado"] = {
1248431,
},
["[DNT] 11.2 Raid - Manaforge - Electric Pipe - Sound Squisher"] = {
1248441,
},
["Añadir aplique humeante"] = {
1248448,
},
["Aura de paz"] = {
1248451,
1248452,
1250812,
},
["[DNT] Cancel Weapon Visuals"] = {
1248454,
},
["Poder recíproco"] = {
1248457,
},
["Sobrecarga estelar"] = {
1248479,
},
["[DNT] Moldering Fighter Emerge"] = {
1248487,
},
["[DNT] Terrified Spectator Flees"] = {
1248488,
1248489,
},
["Pergamino del Templo de Zin-Malor"] = {
1248495,
},
["Hacer señal a Astre"] = {
1248496,
},
["[DNT]Tank Teleport"] = {
1248499,
1248502,
1248506,
},
["Veneno del maestro olvidado"] = {
1248501,
1248517,
1249934,
},
["[DNT] Shotgun Visual"] = {
1248503,
},
["Brillo de arma"] = {
1248504,
1248653,
},
["Bolsa sin fondo de entropía"] = {
1248507,
},
["RPE Intro Scene Done (DNT)"] = {
1248512,
},
["Gancho paravuelos"] = {
1248513,
},
["Título de la celebración bronce: Entusiasta de Khaz Algar"] = {
1248520,
},
["Lanzar antorcha del Solsticio de Verano"] = {
1248524,
},
["[DNT] Cancel Weapon Auras"] = {
1248563,
},
["Sin testigos"] = {
1248595,
1248793,
1249946,
},
["[DNT] Spores"] = {
1248596,
},
["[DNT] Spore Fog"] = {
1248600,
},
["Activación de Sin testigos"] = {
1248601,
},
["Moliendo hierbas de la ciénaga"] = {
1248608,
1248609,
1281519,
1281520,
},
["Proyector del Vacío ren'dorei"] = {
1248610,
},
["Poste de luz ren'dorei"] = {
1248611,
},
["Cristal cargado de éter ambiental"] = {
1248612,
},
["Ojoestelar ren'dorei"] = {
1248613,
},
["Lámpara de Telogrus pequeña"] = {
1248614,
},
["Armazón de fabricación ren'dorei"] = {
1248615,
},
["Orbe de distorsión ren'dorei"] = {
1248616,
},
["Tonel ren'dorei recio"] = {
1248619,
},
["Banco de bronce para descansar"] = {
1248620,
},
["Escrito tocado por el Vacío flotante"] = {
1248621,
},
["Estante hogareño sin'dorei"] = {
1248622,
},
["Pluma de compositor animada"] = {
1248623,
},
["Pergamino sin'dorei abierto"] = {
1248624,
},
["Libro de Canción Eterna dorado"] = {
1248625,
},
["Pluma de fénix sin'dorei"] = {
1248626,
},
["Estantes de muro hogareños"] = {
1248627,
},
["Pergamino colgante salvaje"] = {
1248628,
},
["Letrero de Harandar"] = {
1248630,
},
["Estantería altísima magnífica"] = {
1248631,
},
["[DNT] M'arla - Abandon"] = {
1248639,
},
["Catapult - Load (DNT)"] = {
1248641,
1248649,
1248657,
},
["Relic 07 - Back to your Body [DNT]"] = {
1248643,
},
["Honrar la llama"] = {
1248648,
},
["Montar ornato"] = {
1248651,
},
["[DNT] Sheathing/Unsheathing Test"] = {
1248658,
},
["Equipo fantasmal"] = {
1248660,
1263310,
},
["Cola de lanzamiento: Implacable"] = {
1248662,
},
["Exoesqueleto cósmico"] = {
1248666,
1248667,
1265844,
},
["Colocando runa"] = {
1248670,
},
["Verter mezcla de ritual de muerte"] = {
1248677,
1248678,
1248679,
1249487,
1249488,
1249489,
1249490,
1249491,
1249492,
1249493,
1249494,
1249495,
1281538,
1281539,
1281541,
1281568,
1281569,
1281570,
1281575,
1281576,
1281577,
},
["Resguardo acelerador"] = {
1248689,
1271317,
},
["Orden despótica"] = {
1248697,
1260808,
1260823,
1260835,
},
["Protección espiritual"] = {
1248702,
1305071,
},
["Talón de fuego celeste"] = {
1248704,
1248705,
1248712,
},
["Mandíbulas parasitantes"] = {
1248706,
1248708,
},
["Sujetando vino"] = {
1248707,
},
["Estallido de sangre"] = {
1248711,
1248714,
},
["Activando alarma"] = {
1248717,
},
["Vitalidad cósmica"] = {
1248720,
1248725,
1248729,
1248730,
1248733,
1248744,
},
["Soles agostadores"] = {
1248724,
1327760,
1327761,
},
["[DNT] Decimus Conversation Choice"] = {
1248727,
},
["Fragmento de Luz"] = {
1248740,
},
["Catalizador maligno"] = {
1248741,
1248742,
1282509,
1282516,
1282518,
1282525,
1282600,
1282624,
1282642,
1291736,
1294107,
1297226,
1297227,
1297291,
1297292,
1297294,
},
["Fragmentos de Luz"] = {
1248743,
},
["Puños aplastantes"] = {
1248747,
},
["Deriva ciclónica"] = {
1248749,
},
["Montón de cronoconsultas"] = {
1248769,
},
["Determinación férrea"] = {
1248774,
1248775,
},
["[DNT] Housing Tutorial Tidy Alliance Cred"] = {
1248780,
},
["Convo Trigger (DNT)"] = {
1248782,
},
["[DNT] Housing Tutorial Remove Junk Cred"] = {
1248783,
},
["Corromper la sangre"] = {
1248785,
},
["[DNT] Housing Tutorial Tidy Complete Cred"] = {
1248788,
},
["[DNT]Tazavesh Scenario Complete Check Aura"] = {
1248789,
},
["Complete Event [DNT]"] = {
1248790,
},
["Complete Event in Favor of N [DNT]"] = {
1248791,
},
["Complete Event in Favor of J [DNT]"] = {
1248792,
},
["Personal Phase - Aura [DNT]"] = {
1248794,
},
["Fragmento de arcanocristal oportuno"] = {
1248795,
},
["Rompepactos"] = {
1248798,
},
["[DNT] Flag Decor Tutorial Quests"] = {
1248801,
},
["Push Loot - Ethereal Energy Item [DNT]"] = {
1248804,
},
["[DNT] Container 2 Filled"] = {
1248810,
},
["[DNT] Container 3 Filled"] = {
1248811,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Soldier: Leave (Hufton)"] = {
1248814,
},
["Eco forjado del Vacío"] = {
1248816,
},
["{DNT} Teleport to Magni"] = {
1248821,
},
["Puños de fuego de jade"] = {
1248823,
},
["[DNT] Research Count"] = {
1248824,
},
["Ritmo aéreo"] = {
1248833,
1248835,
},
["Cámara del huracán"] = {
1248837,
},
["[DNT] Place Decor"] = {
1248841,
},
["[DNT] Bonfire - IR"] = {
1248850,
},
["[DNT] Bonfire - Quests"] = {
1248852,
},
["[DNT] Bonfire - Demons"] = {
1248854,
},
["[DNT] Bonfire - Power"] = {
1248855,
},
["Maldición de uróboros"] = {
1248856,
1248858,
1248859,
1248860,
1248903,
1295825,
1295836,
1295843,
1305627,
1305628,
1305629,
1315060,
1315159,
},
["Putrefacción espectral"] = {
1248857,
1253779,
1266723,
},
["Manto de estrellas"] = {
1248861,
1248862,
1248864,
1248866,
1248907,
1255768,
1255771,
1255772,
1255773,
1255774,
1266529,
1266530,
1266531,
},
["Recipiente atiborrado de muerte"] = {
1248863,
1248879,
1252864,
},
["Edicto del sagrario"] = {
1248867,
1248868,
1248869,
1248870,
1248911,
1265593,
1265780,
1265915,
1265916,
1265919,
},
["Kris entrópico abisal"] = {
1248871,
1248872,
1248873,
1248874,
1248915,
1266072,
1266077,
1266078,
},
["Lanzabilis corrosiva"] = {
1248875,
1248876,
1248877,
1248878,
1248919,
1295761,
1295762,
1305083,
1305642,
1305643,
1305644,
1315061,
1315162,
},
["Marea de la nada inmóvil"] = {
1248880,
1248881,
1248882,
1248883,
1248923,
1256628,
1266533,
1266534,
1266535,
1279997,
1315480,
1315481,
1315482,
1315483,
},
["Mandato de muerte sacra"] = {
1248884,
1248885,
1248886,
1248887,
1248927,
1261324,
1261341,
1262359,
1262364,
1262365,
},
["Corona de ébano de subyugación"] = {
1248888,
1248889,
1248890,
1248891,
1248931,
1261040,
1262376,
1262377,
1262378,
},
["Favor de Dundun"] = {
1248892,
1248893,
1248894,
1248895,
1248935,
1289519,
1296018,
1296019,
1296039,
1296041,
1296043,
1305673,
1305674,
1305675,
1315063,
1315183,
},
["Atrapasueños agrietalmas"] = {
1248896,
1248897,
1248898,
1248899,
1248939,
1296121,
1305682,
1305683,
1305684,
1315064,
1315185,
},
["Summon Interrupt Bot (DNT)"] = {
1248949,
1248953,
1249192,
},
["Mordedura floreciente"] = {
1248950,
},
["[DNT] Eternus Advances the Timeline"] = {
1248960,
},
["[DNT] Delve Entrance Clickable"] = {
1248964,
},
["Loot + Event [DNT]"] = {
1248966,
},
["Moneda de la suerte"] = {
1248970,
1248971,
},
["Pulcras calles de Dalaran"] = {
1248972,
},
["Astilla del Vacío"] = {
1248973,
},
["Disipación absoluta"] = {
1248975,
},
["[DNT] Test Interact Aura"] = {
1248978,
},
["Floritura floreciente"] = {
1248982,
1260797,
},
["Trabajo sin interrupción"] = {
1248984,
},
["Flor salvaje"] = {
1248987,
1249134,
1249140,
1249142,
1249143,
1249145,
1249146,
1249147,
},
["Indumentaria: Atuendo desgastado de cultor Crepuscular"] = {
1248993,
},
["[dnt] A Voice Inside: Voidcaster Ping"] = {
1248997,
},
["Varita de proporciones diminutas"] = {
1248999,
},
["Llamarada de flora"] = {
1249002,
1260785,
},
["Choque interrumpible"] = {
1249013,
1249021,
},
["Paso eclipsante"] = {
1249014,
1249020,
1249027,
1249043,
1252875,
1261560,
},
["Golpes elementales"] = {
1249016,
1249099,
1249161,
1249170,
},
["Grito temible"] = {
1249017,
1255156,
1265940,
},
["Bolita de ira"] = {
1249018,
},
["Juerguista musical"] = {
1249023,
},
["Descarga floreciente"] = {
1249025,
1255324,
1260795,
},
["Interrupt Check (DNT)"] = {
1249028,
},
["[DNT] Marker: Spawned Version of Creature"] = {
1249030,
},
["Barrera floreciente"] = {
1249031,
1260796,
},
["Con la izquierda"] = {
1249036,
},
["[DNT] Skyriding Area Trigger"] = {
1249038,
},
["Con la derecha"] = {
1249039,
},
["Reset Interrupt (DNT)"] = {
1249042,
},
["Ahora con la izquierda"] = {
1249045,
1331083,
},
["Ahora con la derecha"] = {
1249049,
1331084,
},
["Force Spawn [DNT]"] = {
1249050,
},
["Ping Eagles [DNT]"] = {
1249076,
1276790,
},
["Ping Spiders [DNT]"] = {
1249080,
},
["Añadir réplica de forja maldita de los Nathrezim"] = {
1249083,
},
["Añadir réplica de la Forja de Odyn"] = {
1249084,
},
["Añadir reposagujas Illidari"] = {
1249085,
},
["Añadir blandón del Bastión Celestial"] = {
1249086,
},
["Añadir mesa de guerra del Bastión Celestial"] = {
1249087,
},
["Añadir estandarte Illidari"] = {
1249088,
},
["Añadir centinela de cráneos Illidari"] = {
1249089,
},
["Añadir estandarte Valarjar"] = {
1249090,
},
["Añadir barrica de celebración Valarjar"] = {
1249091,
},
["Añadir muro de escudos Valarjar"] = {
1249092,
},
["Lanzamientos de monedas vinculadas al destino"] = {
1249093,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Quest Summons Pulse"] = {
1249096,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Corpse Return Void Missiles"] = {
1249097,
},
["Liberar a Umbric"] = {
1249098,
},
["[DNT] Summon Zul'jarra"] = {
1249101,
1249151,
1268708,
},
["¡Eliminado!"] = {
1249104,
},
["Make Interactible - Targeted"] = {
1249109,
},
["Recibir mantón"] = {
1249111,
},
["Reset RPE Cutscene (DNT)"] = {
1249117,
},
["[DNT] Taxi"] = {
1249120,
},
["[DNT] Channel Fel Energy"] = {
1249121,
},
["[DNT] Marker: Geoffrey at the Inn"] = {
1249125,
},
["Mana Wyrm Name Override [DNT]"] = {
1249129,
},
["Marcar a Zul'jarra"] = {
1249131,
},
["Quitarle el yelmo a Nanea"] = {
1249132,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Aura de bomba de humo de arena"] = {
1249139,
},
["Canalización: enfoque del Vacío sobre sí"] = {
1249153,
},
["Haz hacia una canalización Ley"] = {
1249158,
},
["Desubicado"] = {
1249162,
},
["[DNT] Summon Om'taha for Bark"] = {
1249163,
1249164,
},
["{DNT} Teleport to Coreway"] = {
1249166,
1257533,
},
["Activar a Nalorakk"] = {
1249177,
},
["Pergamino de poderío"] = {
1249178,
},
["Zarzal de flor de Luz"] = {
1249179,
},
["[DNT] Dummy Ping - Eagles"] = {
1249180,
},
["[DNT] Manaforge Vandals Rewards Renown Unlock"] = {
1249181,
},
["Boss Death Cosmetic"] = {
1249182,
1249184,
},
["Jurapactos"] = {
1249185,
},
["[DNT] Snow Storm"] = {
1249187,
},
["{DNT} Teleport to Meadery"] = {
1249188,
},
["Monedero rebosante"] = {
1249190,
},
["Fatalidad servida"] = {
1249194,
},
["Echo Death Cosmetic"] = {
1249199,
1249200,
},
["Festejos de los elegidos"] = {
1249201,
1249202,
},
["Acelerar lo inevitable"] = {
1249204,
1249208,
},
["{DNT} Teleport to Taelloch"] = {
1249205,
},
["Rugido discordante"] = {
1249207,
1255164,
},
["[DNT] Timewarped Obelisk Despawn Visual"] = {
1249210,
},
["Destino entrelazado"] = {
1249215,
},
["Añadir mapa de exploración del Martillo Vil"] = {
1249218,
},
["Esperanza restaurada"] = {
1249220,
},
["Submerge (DNT)"] = {
1249222,
},
["Dirt Credit [DNT]"] = {
1249224,
},
["Añadir incensario de valedor"] = {
1249225,
},
["Añadir expositor de armas dracthyr"] = {
1249226,
},
["Añadir alfombra elegante de evocador"] = {
1249227,
},
["Añadir estandarte de ópalo de potenciador"] = {
1249228,
},
["Añadir mesa de artesano dracónico"] = {
1249229,
},
["Añadir nidal de los Jinetes del Viento"] = {
1249231,
},
["Añadir expositor de lanzas del Bastión Celestial"] = {
1249232,
},
["Añadir espejo de pie élfico"] = {
1249242,
},
["Añadir estatua sin'dorei reverente"] = {
1249243,
},
["[DNT] Cloak Currency"] = {
1249244,
1249245,
},
["Sin límites"] = {
1249247,
1249248,
},
["Agitación oscura"] = {
1249251,
1259900,
1259903,
},
["[DNT] Lightbloom Critter"] = {
1249253,
},
["Cosmetic - SitGround and Eat Breakable (Eagle Egg, Right Hand)"] = {
1249254,
},
["Dundun"] = {
1249256,
1298951,
1299672,
},
["Brecha del Vacío"] = {
1249257,
1253798,
1253838,
},
["Misiles Arcanos potenciados"] = {
1249258,
},
["Apoyo de los hash'ey"] = {
1249259,
1249260,
},
["Colapso umbrío"] = {
1249261,
1249262,
1249265,
1249266,
1249309,
1249716,
1257697,
1260203,
1260206,
1265398,
},
["12.0 Delves - DevouringHost01 - V03 - Portal Stone: Spawn Spell (Hufton)"] = {
1249263,
1259189,
},
["Scour Thy Soul"] = {
1249268,
1332952,
1332954,
},
["Culpa"] = {
1249270,
1316458,
1316459,
1316460,
},
["Destructive Technique"] = {
1249278,
1332605,
},
["Hasta la médula"] = {
1249279,
1327339,
},
["Rastro de cenizas"] = {
1249280,
1326683,
1326688,
1326721,
},
["Gambito de despedida"] = {
1249281,
1326511,
1326512,
1326529,
},
["Cirujano infernal"] = {
1249282,
1326743,
},
["Bala de plata"] = {
1249284,
1326939,
1326942,
},
["Stygian Fireworks"] = {
1249285,
1332903,
},
["Recortada"] = {
1249286,
1326953,
},
["Lazo mortal"] = {
1249287,
1329461,
1329466,
1329490,
1329491,
},
["Bailar con el diablo"] = {
1249288,
1332628,
1332630,
1332631,
1332640,
},
["Cosmético de marcha"] = {
1249321,
1284667,
},
["[DNT] Check Armor"] = {
1249328,
1249329,
1249330,
},
["Salud máxima"] = {
1249331,
1249398,
1249399,
1249400,
1249401,
1249402,
1249403,
1249404,
1249405,
1249406,
},
["{DNT} Teleport to Bronzebeards"] = {
1249335,
},
["[DNT] Kill Credit: Loa Open Arena Door"] = {
1249337,
},
["Essence Siphon"] = {
1249346,
},
["Enfoque máximo"] = {
1249349,
1249350,
1249351,
1249352,
1249353,
},
["Probabilidad de golpe crítico"] = {
1249359,
1249407,
1249408,
1249409,
1249410,
1249568,
},
["Fatiga de entrenamiento"] = {
1249363,
},
["Stay Awhile Push [DNT]"] = {
1249364,
},
["Escena final de Argus"] = {
1249365,
1287397,
},
["Añadir réplica del Escrito de secretos viles"] = {
1249367,
},
["[DNT] Mor'duun Cosmetic Aura"] = {
1249368,
},
["Sal y azufre"] = {
1249370,
1327008,
},
["Minas arácnidas"] = {
1249371,
1327024,
},
["Saludar a vanguardia"] = {
1249375,
},
["Maleficio de zarzas"] = {
1249378,
1328400,
1328403,
1328405,
1328413,
1328436,
1328443,
1328444,
},
["Espinas de agonía"] = {
1249379,
1329613,
},
["Nocturno"] = {
1249383,
1329626,
1329629,
1329637,
1329642,
1329643,
1329646,
1329657,
1329660,
},
["Sapos hinchados"] = {
1249386,
1329184,
1329194,
1329195,
1329198,
1329201,
1329329,
},
["Polillas lunares"] = {
1249388,
1316399,
1332253,
1332257,
1332258,
},
["Presagio de la noche"] = {
1249389,
1316428,
1316429,
1328480,
1328500,
},
["Bendiciones de cruzado"] = {
1249392,
},
["Relicario sanguino"] = {
1249393,
},
["Caja de rompecabezas de heraldo"] = {
1249394,
},
["[DNT] Skip Credit"] = {
1249397,
1278088,
},
["Probabilidad de esquivar"] = {
1249417,
1249418,
1249419,
1249420,
1249421,
1249570,
},
["Pez oracular"] = {
1249426,
},
["Arpa de sátiro"] = {
1249427,
},
["Hoja del Árbol del Mundo"] = {
1249428,
},
["Familiar de la bruja"] = {
1249429,
},
["Brote de gigante"] = {
1249431,
1332124,
},
["Marcha sin carga"] = {
1249434,
1249435,
},
["Nova de fragmento estelar"] = {
1249454,
1251619,
1251627,
},
["Fragmento estelar"] = {
1249455,
1249456,
1254379,
1254382,
1254385,
},
["Ensoñación de flor fantasma"] = {
1249460,
},
["Create Translocator [DNT]"] = {
1249461,
},
["Trato: Cártel Zo"] = {
1249462,
1249463,
1291477,
},
["Trato: Cártel Ba"] = {
1249465,
1249466,
1291474,
},
["Trato: Cártel Om"] = {
1249467,
1249468,
1291475,
},
["Encantamiento alegre - Etéreo"] = {
1249469,
},
["Punto de entrega Zo"] = {
1249470,
},
["Punto de entrega Ba"] = {
1249471,
},
["Punto de entrega Om"] = {
1249472,
},
["Transmutador del cártel"] = {
1249473,
},
["Descenso en picado de carroñero"] = {
1249477,
1249478,
1249479,
1249481,
1249638,
1249669,
1249781,
1256387,
1286491,
},
["[DNT] Polygon Area Trigger"] = {
1249483,
},
["Recuerdo de Fuego"] = {
1249484,
},
["Seguir el camino de Awe'ohna"] = {
1249499,
},
["{DNT} Teleport to Halls of Awakening"] = {
1249527,
},
["Herramientas de trabajo"] = {
1249528,
1251603,
},
["Asalto ígneo"] = {
1249530,
},
["{DNT} Teleport to Dawntower"] = {
1249533,
},
["{DNT} Teleport to Memorial"] = {
1249535,
},
["[DNT] Waves On"] = {
1249537,
1301745,
},
["Pergamino de elementos"] = {
1249538,
},
["Pergamino de fluidez"] = {
1249541,
},
["Guardia mejorada"] = {
1249547,
1249548,
1249549,
1249551,
1319337,
},
["Mejora de barrera"] = {
1249552,
1249553,
1249554,
1249555,
},
["Carga de Evadir"] = {
1249556,
1249557,
1249559,
},
["Cargas de Evadir"] = {
1249571,
},
["{DNT} Teleport to Ship"] = {
1249577,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Ping (Hufton)"] = {
1249581,
},
["[DNT] Spell Ping"] = {
1249589,
1249597,
1249600,
1249767,
1249768,
},
["Relic 07 - \"Sky's Hope\" - Abandon Quest [DNT]"] = {
1249596,
},
["[DNT] Cosmetic AreaTrigger"] = {
1249598,
},
["Prey Killed Cleanup [DNT]"] = {
1249605,
},
["Indumentaria: La colección de invierno de noble"] = {
1249608,
},
["Toque del Lago Elrendar"] = {
1249610,
},
["Indumentaria: La colección de invierno de navegante"] = {
1249611,
},
["Indumentaria: La colección de invierno de Drustvar"] = {
1249614,
},
["Relic 07 - Awe'ohna's Flight Path Completed [DNT]"] = {
1249616,
},
["Arenas violentas"] = {
1249621,
},
["Indumentaria: Colección de invierno tocada por el Vacío"] = {
1249622,
},
["{DNT} Teleport to Orweyna"] = {
1249624,
},
["Cénit"] = {
1249625,
},
["{DNT} Teleport to Weaver"] = {
1249628,
},
["{DNT} Teleport to Overlook"] = {
1249636,
},
["Batería de maná"] = {
1249639,
1257124,
},
["Hendimiento de la nada"] = {
1249645,
1282745,
},
["Invocar a Cerul"] = {
1249647,
},
["Favor de los reshii"] = {
1249651,
},
["Tajo de la nada"] = {
1249652,
},
["Añadir saco de suministros Amani"] = {
1249653,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool03.m2"] = {
1249654,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Storage_Barrel01.m2"] = {
1249655,
},
["Añadir barril fungárico"] = {
1249656,
},
["Colazarpazo"] = {
1249657,
},
["En comunión con el Fuego"] = {
1249668,
},
["[DNT] Test Sound Lightbloom Bolt Stereo"] = {
1249672,
},
["[DNT] Test Sound Lightbloom Bolt"] = {
1249673,
1249677,
1249683,
},
["[DNT] Ping Other Fence Posts"] = {
1249676,
},
["[DNT] Bright trigger"] = {
1249678,
},
["Veneno de resaca"] = {
1249684,
},
["Telaraña cónica"] = {
1249685,
1288955,
},
["[DNT] Free Animal"] = {
1249687,
},
["Tejerred adorable"] = {
1249688,
},
["[DNT] Fire Beam End"] = {
1249692,
},
["{DNT} Teleport to Edicts"] = {
1249693,
},
["12.0 Delves - TwilightsBlade02 - V01 - Summoner: Spawn Spel, Smalll (Hufton)"] = {
1249694,
},
["Recibir fibras"] = {
1249703,
},
["[DNT] Test Sound Lightbloom Channel Omni"] = {
1249704,
},
["Summon Adds"] = {
1249706,
},
["[DNT] Dead Shredclaw"] = {
1249710,
},
["Eternus"] = {
1249715,
},
["[DNT] Test Sound Lightbloom Nova Heavy"] = {
1249717,
},
["[DNT] Test Sound Lightbloom Channel Beam"] = {
1249719,
},
["Relic 07 - Blessing Ceremony Witnessed - Kill Credit with Label to Player Only [DNT]"] = {
1249720,
},
["[DNT] Leash Beam"] = {
1249726,
1249729,
1250099,
1250101,
},
["Relic 07 - Sky's Hope Interact Controller [DNT]"] = {
1249727,
},
["[DNT] Test Sound Lightbloom State Large Stereo"] = {
1249732,
},
["[DNT] Test Sound Lightbloom State Large"] = {
1249733,
},
["Plumas imbuidas"] = {
1249741,
1267007,
1283587,
},
["Llamas de medianoche"] = {
1249748,
1250071,
},
["Esperando energía"] = {
1249752,
},
["Golpes de combo: Patada del sol naciente"] = {
1249753,
},
["Golpes de combo: Patada giratoria de la grulla"] = {
1249754,
},
["Golpes de combo: Palma del tigre"] = {
1249756,
},
["Golpes de combo: Patada oscura"] = {
1249757,
},
["Golpes de combo: Puños de furia"] = {
1249758,
},
["Golpes de combo: Vientos cortantes"] = {
1249759,
},
["Personal Phase - Spawn Boss [DNT]"] = {
1249760,
1281522,
},
["Golpes de combo: Tormenta, Tierra y Fuego"] = {
1249762,
},
["Golpes de combo: Pisotón cénit"] = {
1249763,
},
["Golpes de combo: Relámpago crepitante de jade"] = {
1249764,
},
["Golpes de combo: Puñetazo giratorio del dragón"] = {
1249765,
},
["Golpes de combo: Golpe del Señor del Viento"] = {
1249766,
},
["[DNT] Marker: Villager No Interactions"] = {
1249773,
},
["[DNT] Icy Death"] = {
1249776,
},
["{DNT} Play Movie"] = {
1249777,
1249785,
1249913,
1255787,
1255788,
1268906,
1283049,
},
["{DNT} Teleport to Battle"] = {
1249780,
},
["Flecha verdeante"] = {
1249782,
},
["[DNT] Test Sound Lightbloom State Medium"] = {
1249783,
},
["[DNT] Test Sound Lightbloom State Small"] = {
1249788,
},
["Golpes de combo: Conducto celestial"] = {
1249790,
},
["Golpes de combo: Toque de la muerte"] = {
1249791,
},
["12.0 Delves - TwilightsBlade02 - V01 - Spear Trap: Closed (Hufton)"] = {
1249794,
},
["Telaraña abombada"] = {
1249795,
1288947,
},
["Cielo destrozado"] = {
1249796,
1249797,
},
["Alambre cortante"] = {
1249802,
},
["{DNT} Teleport to Undermine"] = {
1249807,
},
["[DNT] Summon Own Spirit"] = {
1249808,
},
["Termina el trabajo"] = {
1249809,
1249810,
},
["Brigada de las Cañas de Caramelo"] = {
1249811,
1330937,
},
["Rito de la cacería"] = {
1249812,
},
["Llamar a la brigada"] = {
1249813,
1330988,
},
["Entrada de Taz'Rah"] = {
1249814,
1249835,
1249992,
},
["Salpicadura corrosiva"] = {
1249820,
},
["Donante de regalos del vecindario"] = {
1249826,
},
["Elemental Arcane Shader - Visual - KM"] = {
1249827,
1249830,
},
["Espiral obsidiana"] = {
1249832,
1249833,
},
["Añadir cartel del Punto de la Fundadora"] = {
1249842,
},
["Añadir señal de navegación del Punto de la Fundadora"] = {
1249843,
},
["Añadir blandón de devastador"] = {
1249844,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever (Hufton)"] = {
1249848,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Blocking Volume (Hufton)"] = {
1249853,
},
["Valeera Test Add Rep"] = {
1249855,
},
["[DNT] Arcane Charge Pickup"] = {
1249856,
},
["Vackpack [DNT]"] = {
1249861,
},
["Bendición de los rutaani"] = {
1249895,
},
["Bendición de los fungáricos"] = {
1249896,
},
["[DNT] Apply Area Triggers"] = {
1249909,
},
["[DNT] Arcane Deposit Trigger"] = {
1249910,
1255529,
},
["[DNT] Void Deposit Trigger"] = {
1249911,
},
["[DNT] Arcane Dunk Charge"] = {
1249928,
},
["Escoba de reparto"] = {
1249929,
},
["[DNT] Arcane Dunk Charge - Ping"] = {
1249935,
},
["[DNT] Void Dunk Charge - Ping"] = {
1249936,
},
["[DNT] Torch Visual"] = {
1249938,
},
["Relic 07 - Spoke with Tarati & Thornhat - Kill Credit with Label to Player Only [DNT]"] = {
1249939,
},
["Siega vampírica"] = {
1249953,
1249956,
1250821,
1285815,
1285818,
1285821,
1285825,
1290656,
1302591,
1302596,
},
["Orbe cosechado"] = {
1249969,
1302595,
},
["{DNT} Teleport to Taz'avesh"] = {
1249970,
},
["Recogiendo carga Arcana"] = {
1249971,
},
["Fuegos artificiales del Solsticio de Verano"] = {
1249972,
1250275,
1250300,
1250302,
1250304,
1250306,
1250308,
1252589,
1252591,
1252594,
1252596,
1252598,
1252600,
1252904,
1253968,
1254036,
1254143,
1254145,
1254147,
1254149,
1254151,
1254153,
1254155,
1254157,
1254160,
1254173,
1254177,
1254184,
1257333,
1258113,
1258188,
},
["[DNT] Midsummer Presence"] = {
1249973,
1250276,
1250301,
1250303,
1250305,
1250307,
1250309,
1252590,
1252592,
1252595,
1252597,
1252599,
1252601,
1252905,
1253969,
1254037,
1254144,
1254146,
1254148,
1254150,
1254152,
1254154,
1254156,
1254158,
1254161,
1254174,
1254178,
1254185,
1257336,
1258114,
1258189,
1258227,
1258228,
},
["Sirviendo raciones"] = {
1249974,
},
["Revitalización vampírica"] = {
1249975,
1302599,
},
["Teleport to Docks Start[DNT]"] = {
1249976,
1290057,
},
["[DNT] Area Denial Cosmetic"] = {
1249984,
},
["[DNT] Dunk Charge - Despawn Anomalies"] = {
1249987,
},
["{DNT} Teleport to K'aresh overlook"] = {
1249988,
},
["{DNT} Teleport to Eco-Dome Primus"] = {
1249994,
},
["Golpe de sombraflagelo"] = {
1249996,
1259220,
},
["Aura de puntos de Remix"] = {
1250003,
},
["{DNT} Teleport to Oasis"] = {
1250005,
},
["Difficulty Debugger (DNT)"] = {
1250006,
1250038,
1250039,
},
["Reviviendo"] = {
1250009,
1250193,
},
["Protección de caparazón"] = {
1250021,
},
["Tempestad giratoria"] = {
1250024,
},
["{DNT} Teleport to Shadow Point"] = {
1250025,
},
["Drink Wine [DNT]"] = {
1250028,
},
["Tiempo hasta resurrección"] = {
1250031,
},
["[DNT] Dummy Ping - Ogre"] = {
1250035,
},
["Golpe inspirador"] = {
1250036,
},
["Mochila de médico"] = {
1250037,
},
["Combo armónico"] = {
1250041,
},
["Técnica del eco"] = {
1250042,
},
["Presa del Vacío"] = {
1250054,
1250055,
},
["Broom Ride [DNT]"] = {
1250057,
},
["Atrapar fantasma"] = {
1250058,
},
["Rayo fantasmal"] = {
1250059,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [1]"] = {
1250066,
},
["Fantasmas conseguidos"] = {
1250072,
},
["[DNT] Remove 1 stack, add to tank"] = {
1250073,
},
["Prey Torment Clone Visuals [DNT]"] = {
1250076,
},
["[DNT] Boss 4 FX Stalker Cosmetics"] = {
1250080,
},
["(DNT) Teleport to Dalaran"] = {
1250082,
},
["Indumentaria: Atuendo forestal de aldeano"] = {
1250083,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01.m2"] = {
1250086,
},
["Añadir bienvenida dorada sin'dorei"] = {
1250092,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01_Unlit.m2"] = {
1250093,
},
["Resguardo de almas"] = {
1250096,
},
["[DNT] Skybox Test"] = {
1250097,
},
["Lengua fuera"] = {
1250100,
},
["[DNT] Rare FX"] = {
1250107,
},
["[DNT] Decor Tutorial Choice"] = {
1250108,
},
["Indumentaria: Atuendo costero de aldeano"] = {
1250109,
},
["Indumentaria: Atuendo rural de aldeano"] = {
1250112,
},
["Indumentaria: Atuendo urbano de aldeano"] = {
1250113,
},
["[DNT] Decor Player Choice"] = {
1250119,
},
["[DNT] Choose Decor Tutorials"] = {
1250122,
},
["[DNT] Choose Skip Tutorials"] = {
1250123,
},
["[DNT] Open Decor Player Choice"] = {
1250125,
},
["[DNT] Missile From Dead Animal"] = {
1250139,
1250140,
1253554,
},
["Envenenamiento secundario"] = {
1250141,
1250216,
},
["Vapores de vial carmesí"] = {
1250162,
1250166,
1250741,
1250822,
1289679,
1289684,
1289726,
},
["11.2 K'aresh - Devourer Attack - 3 - Boss - Harvester - COSMETIC [DNT]"] = {
1250165,
},
["Rayo gélido"] = {
1250168,
1250170,
1250382,
},
["[DNT]Energize Binder"] = {
1250174,
},
["[DNT]Energize Binder start"] = {
1250176,
},
["[DNT]Energize Binder Whole"] = {
1250177,
},
["Agilidad sin carga"] = {
1250187,
},
["Cólera ancestral"] = {
1250190,
},
["Wine Tray [DNT]"] = {
1250192,
},
["Aparición de sapos"] = {
1250199,
1250200,
},
["[dnt] 12.0 - Silvermoon - Jet Says A - Sig Roth B"] = {
1250202,
},
["[dnt] 12.0 - Silvermoon - Roth Says B - Sig Jet C"] = {
1250205,
},
["Matar burbujas"] = {
1250210,
},
["Colocando trampas"] = {
1250211,
},
["Sit + Hold Wine [DNT]"] = {
1250217,
},
["Purgar a los malvados"] = {
1250218,
1307439,
1307452,
1307453,
1307454,
1320475,
},
["Añadir taburete de pie de madera pequeño"] = {
1250219,
},
["Añadir expositor de armas con colmillos"] = {
1250220,
},
["Añadir bañera de Orgrimmar vacía"] = {
1250221,
},
["Añadir placa de piedra con runas"] = {
1250222,
},
["Nodo de taxi: Buceo de fase"] = {
1250235,
1255779,
},
["Runa vil de protección"] = {
1250244,
1250251,
1250258,
},
["Salir del buceo de fase"] = {
1250247,
1250255,
1257664,
1257665,
},
["Anomalía del Vacío"] = {
1250259,
1250523,
1251914,
1251916,
1253962,
},
["Carga resistente"] = {
1250270,
},
["Maestría con diablillos"] = {
1250280,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Send Event (Hufton)"] = {
1250281,
},
["[dnt] 12.0 - Silvermoon - Jet Says C - Sig Roth D"] = {
1250283,
},
["[dnt] 12.0 - Silvermoon - Roth Says D - Sig Jet E"] = {
1250284,
},
["Crestacuerno a prueba de ballenas"] = {
1250285,
},
["Crestacuerno zancatémpanos"] = {
1250287,
},
["Crestacuerno vadearriscos"] = {
1250288,
},
["Coffee Tray [DNT]"] = {
1250292,
},
["Ocultista"] = {
1250293,
},
["Hold Coffee [DNT]"] = {
1250294,
},
["Interfaz de hechizo de Invocar a Plumatormenta"] = {
1250311,
1290940,
},
["Floración fantasmal"] = {
1250314,
},
["Acondicionamiento de Escarcha"] = {
1250315,
},
["Floración fantasmal exuberante"] = {
1250317,
},
["Instinto de envenenador"] = {
1250318,
1250319,
},
["Regicidio recompensado"] = {
1250325,
1250331,
},
["Añadir expositor de armas del Refugio Alblanco"] = {
1250326,
},
["Añadir réplica del Tomo de los ancianos"] = {
1250327,
},
["Añadir mapa de planes de la Espada de Ébano"] = {
1250328,
},
["Añadir escrito de la Espada de Ébano"] = {
1250329,
},
["Añadir mesa de trabajo de Acherus"] = {
1250330,
},
["Añadir expositor de armas de la Espada de Ébano"] = {
1250332,
},
["Añadir cuadro \"Eterna dicha del otoño\""] = {
1250343,
},
["Añadir cuadro \"Corazón de Quel'Thalas\""] = {
1250344,
},
["Añadir cuadro \"Ciudadela del Vacío interminable\""] = {
1250345,
},
["Añadir cuadro \"Baluarte del bosque\""] = {
1250346,
},
["Añadir cuadro \"Sotosilva verdeante\""] = {
1250347,
},
["Añadir réplica de la forja de almas de Acherus"] = {
1250348,
},
["Añadir estandarte de la Espada de Ébano"] = {
1250349,
1256817,
},
["Depósito desolado"] = {
1250351,
},
["Añadir réplica del Altar de la Cacería Eterna"] = {
1250352,
},
["Añadir galería de arquero de la Senda Oculta"] = {
1250353,
},
["Añadir réplica de Historias de la caza"] = {
1250354,
},
["Añadir estandarte de la Senda Oculta"] = {
1250355,
},
["Depósito desolado rico"] = {
1250356,
},
["Avulsión"] = {
1250358,
},
["Golpes sagaces"] = {
1250359,
},
["Cría de ampollino"] = {
1250360,
},
["Reptaseda"] = {
1250361,
},
["Sapo lóbrego"] = {
1250362,
},
["Pangolitín"] = {
1250363,
},
["Tempo elemental"] = {
1250364,
},
["Cría de dracohalcón verde"] = {
1250365,
},
["Esporiélago azur"] = {
1250366,
},
["Sanguijuela morada de los pantanos"] = {
1250367,
1267222,
},
["Sanguijuela verde de los pantanos"] = {
1250368,
},
["Cría de chasquelagarto negra"] = {
1250369,
},
["Renacuatata canela"] = {
1250371,
},
["Intelecto vil"] = {
1250372,
},
["Reptarboledas canela"] = {
1250373,
},
["Volantón akil"] = {
1250374,
},
["Rituales practicados"] = {
1250375,
},
["Aura de vuelta a casa de Plumatormenta"] = {
1250376,
1290943,
},
["Eliminar aura de Volver a casa de Plumatormenta"] = {
1250377,
},
["Ilusión espectral"] = {
1250378,
1250385,
},
["Implosión mejorada"] = {
1250384,
},
["Añadir vela de la Guardia de Tirisfal"] = {
1250389,
},
["Añadir mapa de guerra de la Guardia de Tirisfal"] = {
1250390,
},
["Añadir blandón de la Guardia de Tirisfal"] = {
1250391,
},
["Añadir estandarte Tejesueños"] = {
1250392,
},
["Añadir esqueje de la Semilla de los Tiempos"] = {
1250393,
},
["Ranged Sheath [DNT]"] = {
1250397,
1252713,
},
["Generic - Freeze Animation (Combat Wound)"] = {
1250398,
},
["Asesino desvelado"] = {
1250399,
},
["Hold Sword [DNT]"] = {
1250400,
1254383,
},
["Light [DNT]"] = {
1250401,
},
["Hasta los topes de anguilas eléctricas"] = {
1250406,
},
["Show Off Fire [DNT]"] = {
1250407,
},
["Show Off Arcane [DNT]"] = {
1250408,
},
["[DNT] A"] = {
1250413,
},
["[DNT] B"] = {
1250414,
},
["[DNT] 12.1.7 GM3 - System - Scribe"] = {
1250429,
1250430,
1250431,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Spawn Spell (Hufton)"] = {
1250435,
},
["[DNT] Tutorial Guardian Accepted"] = {
1250436,
},
["[DNT] Trigger Convo for Steward Farewell"] = {
1250437,
},
["[DNT] Random Aura Picker"] = {
1250463,
},
["Montura en fase"] = {
1250469,
},
["[DNT] Tocho Guardian"] = {
1250470,
},
["[DNT] Tocho Guardian Aura"] = {
1250471,
},
["[DNT] Lyssabel Guardian"] = {
1250472,
},
["[DNT] Lyssabel Guardian Aura"] = {
1250473,
},
["[DNT] Steward Met"] = {
1250475,
},
["[DNT]Removing Disqualified Auras Cheat"] = {
1250479,
},
["Ur'zul vinculado a la bilis"] = {
1250481,
},
["Ur'zul espantoso"] = {
1250482,
},
["Visuals"] = {
1250483,
},
["Montura de buceo en fase"] = {
1250484,
},
["Bestia de gran valor"] = {
1250486,
},
["Buscar bestias de gran valor"] = {
1250491,
},
["Susurros atormentadores"] = {
1250492,
},
["[DNT] Release Eel Missile"] = {
1250496,
},
["[DNT] Summon Cosmetic Eel"] = {
1250497,
},
["[DNT] House Denied from Lyssabel - 01"] = {
1250498,
},
["[DNT] House Denied from Lyssabel - 02"] = {
1250500,
},
["[DNT] House Denied from Lyssabel - 03"] = {
1250501,
},
["Ola de calor de alascuas"] = {
1250508,
},
["Trotafase doméstico"] = {
1250517,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Guardian"] = {
1250522,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Guardian"] = {
1250525,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Guardian"] = {
1250526,
},
["Núcleo de aguja de Luz"] = {
1250527,
},
["Frasco de corredor de fletes"] = {
1250533,
},
["Eco de la maldición perpetua"] = {
1250541,
1264613,
1264626,
1264709,
},
["Sigilo de perforamentes"] = {
1250546,
},
["Rare 04 - Solo - The Grudge Pit - Fungarian - Cosmetic Channel [DNT]"] = {
1250556,
},
["Mandato de ejecución del Vacío"] = {
1250557,
},
["Garfio torcido de Trancón"] = {
1250561,
1254193,
1254328,
1255298,
1255379,
},
["Palabras inspiradoras"] = {
1250562,
},
["Estandarte de guerra de Kroluk"] = {
1250563,
1255816,
},
["Último rugido de Xathuux"] = {
1250564,
1254180,
},
["Toque angelical"] = {
1250565,
},
["Ira de Nalorakk"] = {
1250567,
1258222,
1258223,
},
["Brecha en el núcleo"] = {
1250568,
1257692,
},
["Ponerse el casco"] = {
1250569,
},
["Añadir réplica del Altar de los antiguos reyes"] = {
1250570,
},
["Añadir estandarte de la Mano de Plata"] = {
1250571,
},
["Añadir alfombra de pasillo del Sagrario de la Luz"] = {
1250572,
},
["Añadir réplica del Tratado de los Antiguos Reyes"] = {
1250573,
},
["Añadir candelabros del Sagrario de la Luz"] = {
1250574,
},
["Añadir tributo a los caídos de la Mano de Plata"] = {
1250575,
},
["Añadir expositor de armas de la Mano de Plata"] = {
1250576,
},
["Lomopizarra perdido en fase"] = {
1250578,
},
["Añadir estandarte de la Guardia de Tirisfal"] = {
1250579,
},
["Semilla de la naturaleza devoradora"] = {
1250580,
1259351,
1259352,
},
["Marca de la Luz"] = {
1250582,
1258226,
},
["Replicador de gelatina"] = {
1250584,
},
["Listo para responder"] = {
1250586,
},
["Llama vinculante"] = {
1250587,
1283373,
},
["Reserva de escarcha permanente"] = {
1250588,
1260321,
},
["Plaga reptadora"] = {
1250589,
1264146,
1264156,
},
["Medicina micólica"] = {
1250591,
1264293,
},
["Añadir lápida del Punto de la Fundadora"] = {
1250592,
},
["Añadir lápida del Punto de la Fundadora pequeña"] = {
1250593,
},
["Añadir lápida del Punto de la Fundadora alta"] = {
1250594,
},
["Añadir lápida del Punto de la Fundadora grande"] = {
1250595,
},
["Susurro del ánima del ocaso"] = {
1250596,
1263445,
},
["Corazón de viento"] = {
1250599,
},
["Ojo del Vacío ahogado"] = {
1250601,
1255476,
},
["Receptáculo de almas"] = {
1250602,
1265513,
},
["Pimpollo del albarraíz"] = {
1250604,
},
["[DNT] Console FX"] = {
1250605,
1250606,
},
["Desviando energía..."] = {
1250607,
1250609,
1250610,
1260303,
},
["Throw Gold Fabric [DNT]"] = {
1250608,
},
["Encendido de la consola"] = {
1250611,
},
["Throw Purple Fabric [DNT]"] = {
1250612,
},
["Fuerza anómala"] = {
1250614,
},
["[DNT] Repair spot triggers"] = {
1250629,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Close"] = {
1250631,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 01 - Close"] = {
1250632,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Close"] = {
1250633,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Close"] = {
1250634,
},
["Montura de buceo de fase"] = {
1250635,
},
["[DNT] Show Energy"] = {
1250642,
1250644,
},
["Ping Repeat Path (DNT)"] = {
1250649,
},
["[DNT] Endeavor Task Personal Highlight"] = {
1250651,
},
["[DNT]Disable Periodic Affix"] = {
1250652,
},
["[DNT] Remove Endeavor Task Personal Highlight"] = {
1250653,
},
["Hambre de enjambre"] = {
1250654,
},
["[DNT] Spawn N 1 Loop"] = {
1250656,
},
["[DNT] Channel Up Arcane Energy - Both Hands - No Anim"] = {
1250657,
},
["[DNT] Cosmetic Personal Responsibility Target and Target Rim"] = {
1250659,
1252227,
},
["[DNT] Spawn N2 Loop"] = {
1250660,
},
["[DNT] Spawn N 3 Loop"] = {
1250661,
},
["Agarre frenético"] = {
1250663,
},
["[DNT] N loop 1 pre"] = {
1250664,
},
["[DNT] Arcane Shield"] = {
1250667,
1297689,
},
["[DNT] N loop 2 pre"] = {
1250669,
},
["[DNT] N loop 3 pre"] = {
1250670,
},
["Tamiz arcanomátrico"] = {
1250671,
},
["[DNT] Channel Up Arcane Energy - Left Hand - No Anim"] = {
1250673,
},
["[DNT] Channel Up Arcane Energy - Right Hand - No Anim"] = {
1250674,
},
["Añadir pozo del Vacío del Cónclave de la Luz Abisal"] = {
1250677,
},
["Añadir pedestal del Cónclave"] = {
1250678,
},
["Añadir pozo de Luz de la Luz Abisal"] = {
1250679,
},
["Añadir altar conjurado del guardián"] = {
1250680,
},
["Añadir escrito del corrupto"] = {
1250681,
},
["Recompensa de coleccionista"] = {
1250683,
},
["Súplica radiante"] = {
1250684,
},
["Un Emisario Codicioso"] = {
1250685,
},
["Oscuridad sinuosa"] = {
1250686,
},
["Ambición de Eternus"] = {
1250687,
1250688,
},
["[DNT] Housing - Tutorials - TEMP Choice Unblocker"] = {
1250690,
},
["[dnt] Void Visions Projection"] = {
1250697,
},
["[DNT] Housing - Tutorials - 02 - Tidying Started"] = {
1250698,
},
["[DNT] Housing - Tutorials - 02 - Tidying Midpoint"] = {
1250699,
},
["[DNT] Housing - Tutorials - 02 - Tidying Complete"] = {
1250700,
},
["Encantando"] = {
1250702,
},
["[DNT] Housing - Tutorials - 03 - Decorating Started"] = {
1250703,
},
["[DNT] Housing - Tutorials - 03 - Decorating Midpoint"] = {
1250704,
},
["[DNT] Housing - Tutorials - 03 - Decorating Complete"] = {
1250705,
},
["Ritual Arcano"] = {
1250706,
1279710,
},
["Convergencia necrótica"] = {
1250708,
1250713,
1251139,
1251144,
1251611,
1256324,
1263735,
1277556,
},
["Reserva de vino de arco de lady Marilin"] = {
1250711,
1257810,
1257884,
},
["Cerca reparada"] = {
1250714,
},
["Kill Credit: Hieron Approached (DNT)"] = {
1250716,
},
["Atrapado... por ahora."] = {
1250720,
},
["Papeo imperecedero"] = {
1250721,
},
["Tromba de descargas de Fuego"] = {
1250722,
},
["Injertado con sombras"] = {
1250729,
1258365,
1259176,
1264202,
},
["[DNT] Summon Hunter"] = {
1250730,
},
["Injertado con Luz"] = {
1250731,
},
["Apagar farol"] = {
1250734,
},
["Angustia mental"] = {
1250735,
1250737,
},
["Encender farol"] = {
1250736,
},
["Draco Thorignir"] = {
1250740,
},
["FX - Helpers - Dawnwell - 01 - Pool - Aura - EZ"] = {
1250743,
},
["Aura de agudeza"] = {
1250745,
1250746,
},
["Reinicio de Invocar a Plumatormenta (PROPIO)"] = {
1250749,
1290953,
},
["Abrazo de la noche"] = {
1250761,
},
["Inhibir dolor"] = {
1250763,
1250823,
},
["Rare 08 - Solo - Blooming Lattice - Fish, Deep Sea - Speed Increase +Custom Spell 01 Animation [DNT]"] = {
1250771,
},
["Gamescom 2025 [DNT]"] = {
1250774,
},
["Crepúsculo destrozador"] = {
1250803,
1253024,
1253032,
1253911,
1262847,
1262912,
1262974,
1262989,
1263093,
1268992,
1271399,
1271739,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy"] = {
1250804,
},
["Falsa autonomía"] = {
1250806,
},
["Decisión ejecutiva"] = {
1250807,
},
["Veneno bebealmas"] = {
1250808,
1250826,
1251862,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy - Caster"] = {
1250809,
},
["Poder revelado"] = {
1250817,
},
["Fuerza de determinación"] = {
1250820,
},
["Tajos odiosos"] = {
1250824,
},
["Decimus revelado"] = {
1250827,
},
["Exposición al Vacío"] = {
1250828,
1250832,
1273001,
},
["Sapotata va"] = {
1250829,
1250831,
},
["[DNT] Cosmetic - Obliterum Forge - Despawn Enemy"] = {
1250830,
},
["Iluminación oscura"] = {
1250835,
},
["Throw Sequins[DNT]"] = {
1250841,
},
["Throw Shears [DNT]"] = {
1250852,
},
["Añadir trono de señor vrykul"] = {
1250856,
},
["Añadir comunicador holográfico de la Legión"] = {
1250858,
},
["Añadir cadena colgante de acero vil"] = {
1250859,
},
["Añadir antorcha vil de la Legión"] = {
1250860,
},
["Añadir pozo de corrupción"] = {
1250861,
},
["Añadir blandón vil de la Legión"] = {
1250862,
},
["Añadir afijo de piedra angular: Ocaso del Infinito"] = {
1250864,
},
["Añadir afijo de piedra angular: Líneas temporales manifestadas"] = {
1250865,
},
["Añadir afijo de piedra angular: Reflejos del crepúsculo"] = {
1250866,
},
["Piedra de hogar de asaltante temporal"] = {
1250878,
},
["Basilisco de piedra Ley"] = {
1250879,
},
["Basilisco de pizarra vil"] = {
1250880,
},
["Basilisco de aguamarina"] = {
1250881,
},
["Terracechador Illidari"] = {
1250882,
},
["Acechador maculado Illidari"] = {
1250884,
},
["Cuernoviejo de las Tierras Altas"] = {
1250886,
},
["Indumentaria: Guardahombros del vidente del páramo"] = {
1250890,
},
["Indumentaria: Manteos antiguos de los reshii"] = {
1250891,
},
["Cicatriz de Kathra'natir"] = {
1250892,
1250896,
1251118,
1279081,
1279084,
1322550,
},
["Lanzamiento de panfleto"] = {
1250893,
1250895,
},
["Comandante pertinaz"] = {
1250897,
1281559,
},
["El arcángel oscuro"] = {
1250898,
1251080,
1251331,
1251343,
1263266,
1276051,
1276052,
},
["Recuerdo de Ysera"] = {
1250906,
1250913,
},
["Esencia de Lenguavermis distorsionado por el tiempo"] = {
1250908,
},
["[PH] Void Ritual"] = {
1250909,
},
["Lenguavermis distorsionado por el tiempo"] = {
1250915,
},
["Resguardo del bosque"] = {
1250923,
},
["[DNT] Time Poof"] = {
1250930,
},
["12.0 - DawnWell - FX - Chicken - Aura - City Glow - EZ"] = {
1250933,
},
["[DNT] Remix - Legion - Intro - Q03 - Beckon - Talk to Momentus"] = {
1250960,
},
["Guardian: Valeera (DNT)"] = {
1250962,
},
["Frenesí bronce"] = {
1250963,
},
["Valeera"] = {
1250964,
},
["[DNT] Mote of Bronze"] = {
1250965,
},
["[DNT] Player Got Orb"] = {
1250970,
},
["Grilletes de la guerra"] = {
1250983,
},
["Golpes de combo: Patada del viento impetuoso"] = {
1250987,
},
["Radiación oscura"] = {
1250991,
1285211,
1285504,
},
["Rompespíritus"] = {
1250992,
1251023,
1251024,
1253765,
1253767,
},
["Phase Aura [DNT]"] = {
1250995,
},
["Mesa de guerra de Lunargenta"] = {
1251016,
},
["Estrujado"] = {
1251019,
},
["Aparición de falla"] = {
1251021,
1258610,
1258611,
1258622,
},
["Destruyendo altar"] = {
1251022,
},
["Perforación mental"] = {
1251029,
},
["Invocación dolorosa"] = {
1251030,
},
["Añadir cadena vertical de acero vil"] = {
1251031,
},
["[DNT] Drain Chosen"] = {
1251036,
},
["[DNT] Ping Potadpoles"] = {
1251037,
},
["[DNT] Drain Beam"] = {
1251038,
},
["12.0 - Darkwell - FX - Chicken - Pool - Aura - EZ"] = {
1251044,
},
["Sentencia de vindicador"] = {
1251045,
1251046,
1251049,
1251408,
1251427,
},
["Añadir tenedor prohibido"] = {
1251048,
1262486,
},
["Tu primer error"] = {
1251050,
1251051,
1251119,
},
["[DNT] Void Barricade Visual"] = {
1251052,
1254426,
},
["[DNT] Void Focus Cosmetic"] = {
1251057,
},
["Vinculatormentas"] = {
1251059,
1251069,
},
["[DNT] Val'Sharah Nightmare Fog"] = {
1251060,
},
["Desvaneciéndose"] = {
1251061,
1265530,
1286858,
},
["Disciplinas gemelas"] = {
1251077,
},
["Hojas manchadas de sangre"] = {
1251079,
1251081,
1251122,
},
["Maestro de canes infernal"] = {
1251090,
1251704,
},
["Golpes desangrantes"] = {
1251091,
1251683,
},
["[DNT] Witness"] = {
1251094,
},
["Lynx Visual [DNT]"] = {
1251095,
},
["Embozo de lince"] = {
1251096,
},
["Ataque desde las sombras"] = {
1251101,
1251102,
1251121,
},
["Toxina criptasangre"] = {
1251111,
1251113,
1251120,
1251997,
},
["Cancel {DNT}"] = {
1251117,
},
["[DNT] Ping Brightwing"] = {
1251124,
},
["Veneno y pureza"] = {
1251132,
},
["Minería de artesano"] = {
1251134,
1251135,
1251136,
1251137,
},
["[DNT] Antenorian Portal Cosmetic"] = {
1251142,
},
["Gloria otorgada"] = {
1251143,
},
["Esencia de decrepitud"] = {
1251145,
},
["Recolección de artesano"] = {
1251147,
1251148,
1251150,
1251151,
},
["Desencantamiento de artesano"] = {
1251152,
1257759,
},
["[DNT] Artisan Node"] = {
1251153,
1251154,
1251155,
},
["Desuello de artesano"] = {
1251156,
1251157,
1251158,
1251159,
1257758,
},
["[DNT] Event Bonus - Random Reward"] = {
1251171,
},
["Chillido aterrador"] = {
1251172,
1270857,
},
["Añadir aparato de tortura de la Legión"] = {
1251177,
},
["Añadir antorcha vil de señor Eredar"] = {
1251178,
},
["Añadir tapiz de cuero con colmillos"] = {
1251179,
},
["Añadir pelambre de estandarte del Ventajo"] = {
1251180,
},
["Añadir altar de las llamas corruptas"] = {
1251181,
},
["Añadir yunque de forjametales dracónico"] = {
1251182,
},
["Matriz de línea Ley"] = {
1251183,
1251558,
1251579,
1251626,
1251804,
1251832,
1255817,
1265841,
},
["Añadir réplica del martillo de Grathardormu"] = {
1251184,
},
["Añadir regadera de jardinero"] = {
1251185,
1262485,
},
["Añadir atril de subastador dracónico"] = {
1251186,
1262487,
},
["Añadir grímpola de Depositario Obsidiana"] = {
1251187,
1262488,
},
["Añadir grímpola de Garfa Oscura"] = {
1251188,
},
["Añadir pierna de carnero asada"] = {
1251189,
1262489,
},
["Añadir carro de comerciante dracónico al almacenamiento"] = {
1251190,
},
["Añadir balanza de artesano"] = {
1251191,
},
["Añadir cristal de aprendizaje del Nido Bélico"] = {
1251192,
1262491,
},
["Añadir aparato de alascuadrón antiguo"] = {
1251193,
},
["Lluvia de abundancia"] = {
1251194,
1251195,
1251197,
1251254,
1251256,
1270312,
1270327,
1270328,
1270329,
1270335,
1270336,
1270342,
},
["[DNT] Ribbons"] = {
1251196,
},
["Emergiendo desde el Vacío"] = {
1251199,
},
["Arrebatar fantasmas"] = {
1251201,
1251204,
},
["Abriendo un portal del Vacío"] = {
1251202,
},
["[DNT] Dummy Ping - Summoner"] = {
1251210,
},
["[DNT] Dummy Ping - Wranglers"] = {
1251212,
},
["[DNT] Stay A while - AAL Begin"] = {
1251239,
},
["[DNT] Torentia Flight Transform"] = {
1251241,
1251242,
},
["Águila Monte Alto de copa de árbol"] = {
1251255,
},
["Sable de maná de escarcha Ley"] = {
1251257,
},
["Desbloquear cofre abundante"] = {
1251258,
},
["Añadir afijo de piedra angular: Reforzada tiránica"] = {
1251259,
},
["Conversación de la oleada 1"] = {
1251261,
},
["Conversación de la oleada 2"] = {
1251262,
},
["Conversación de la oleada 3"] = {
1251263,
},
["Sable de maná de la Fuente de la Noche"] = {
1251264,
},
["Sable de maná de baya de arco"] = {
1251265,
},
["Raya de maná marcada por la vileza"] = {
1251279,
},
["[DNT] Kill Credit Prep Defense"] = {
1251280,
1276150,
},
["Raya de maná sangrediente"] = {
1251281,
},
["Raya de maná albina"] = {
1251283,
},
["Raya de maná luminosa"] = {
1251284,
},
["Trotador crepuscular"] = {
1251295,
},
["Trotasoles dorado"] = {
1251297,
},
["Trotador turquesa"] = {
1251298,
},
["Pesadilla penumbra oscura"] = {
1251300,
},
["[DNT] Explode + Dissolve"] = {
1251301,
},
["Todo listo para la succión"] = {
1251303,
},
["Iniciar conversación de preparación de evento"] = {
1251304,
},
["Corcel óseo del triunfo"] = {
1251305,
},
["Corcel óseo del derramamiento de sangre"] = {
1251307,
},
["[DNT] Abundance Tutorial - Q02 - Abandon Spell"] = {
1251308,
1251722,
},
["Corcel óseo de la peste"] = {
1251309,
},
["[DNT] RESET - Auras"] = {
1251310,
},
["Corcel óseo del olvido"] = {
1251311,
},
["Reclamado por el Vacío"] = {
1251317,
1255751,
1255752,
1255753,
1265478,
},
["Inmunidad narrativa"] = {
1251328,
1332067,
1332068,
},
["[dnt] tracking buff for Heals on Hand"] = {
1251330,
},
["Teletransporte del Vacío"] = {
1251332,
1293823,
1300994,
},
["Venda élfica"] = {
1251336,
},
["Haz de La Fuente de la Oscuridad"] = {
1251337,
},
["ABUNDANCIA GLORIOSA"] = {
1251339,
},
["Muestras de defensa"] = {
1251344,
},
["Resina de añublo"] = {
1251345,
},
["[DNT] Kill Cred: Stage 1"] = {
1251349,
},
["Almohada de la reina de las hadas"] = {
1251352,
},
["Añadir biombo de Lunargenta"] = {
1251353,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Screen02.m2"] = {
1251354,
},
["Añadir biombo de madera de Luz carmesí"] = {
1251355,
},
["Avance de las Sombras"] = {
1251358,
1251361,
1253312,
1253691,
1262776,
},
["Agonía sin fin"] = {
1251359,
1251360,
},
["Manos para sanar"] = {
1251363,
},
["Especialmente veloz"] = {
1251371,
},
["Bola de Fuego abrasadora"] = {
1251372,
},
["Desbordamiento suprarrenal"] = {
1251373,
},
["Cosecha macabra"] = {
1251374,
1252099,
1252427,
1292601,
1292605,
1292606,
1292610,
1292612,
1332627,
},
["Estimulante persistente"] = {
1251377,
1332066,
},
["Anomalía espacial"] = {
1251379,
},
["Combinar runas"] = {
1251382,
},
["Chowdown Seats Empty [DNT]"] = {
1251383,
},
["Prisma de salvaguarda"] = {
1251386,
1266508,
},
["Haz de La Fuente del Sol"] = {
1251387,
},
["Matriz de salvaguarda"] = {
1251388,
1251389,
1294321,
},
["Precipitación tormentosa"] = {
1251391,
1264788,
},
["Talbuk de sable cuernolargo"] = {
1251396,
},
["Vagarruinas granate"] = {
1251397,
},
["Talbuk uñalúgubre cuernolargo"] = {
1251398,
},
["Talbuk de Argus cuernolargo"] = {
1251399,
},
["Talbuk de berilo cuernolargo"] = {
1251400,
},
["[DNT] Mechagon Haze"] = {
1251401,
},
["Canalizar Vacío"] = {
1251403,
},
["Calibrar defensas"] = {
1251410,
},
["Activar posiciones de defensa"] = {
1251411,
},
["<DNT> Bear Mount"] = {
1251421,
},
["Armas expuestas"] = {
1251423,
1295929,
},
["Coger armas"] = {
1251424,
1295930,
},
["<DNT> Instakill"] = {
1251430,
},
["Flores ardientes"] = {
1251432,
},
["Plumasol Amani"] = {
1251433,
},
["Fotoprotección"] = {
1251435,
},
["Agente insensibilizador"] = {
1251441,
1332065,
},
["Añadir armario de boticario Descoronado"] = {
1251442,
},
["Añadir suministros de boticario Descoronado"] = {
1251443,
},
["Añadir estandarte de los Descoronados"] = {
1251444,
},
["Añadir mesa de planes de los Descoronados"] = {
1251445,
},
["Añadir réplica del Crisol de los Descoronados"] = {
1251446,
},
["Añadir copia robada del libro de sangre"] = {
1251447,
},
["Añadir estandarte del Cónclave de la Luz Abisal"] = {
1251449,
},
["Añadir réplica del Altar de Luz y Sombra"] = {
1251450,
},
["Añadir réplica de Palabra del Cónclave"] = {
1251451,
},
["Añadir pergamino del Cónclave"] = {
1251452,
},
["Añadir pérgola de jardín exuberante"] = {
1251453,
},
["Añadir huevo hongoso colorido"] = {
1251454,
},
["Añadir huevo con puntos colorido"] = {
1251455,
},
["Añadir huevo a rayas colorido"] = {
1251456,
},
["Añadir luz de techo de flor primaveral"] = {
1251457,
},
["Añadir estante de flor primaveral"] = {
1251458,
},
["Paralizante"] = {
1251462,
1332064,
},
["Catalizador sangriento"] = {
1251465,
1332061,
},
["El dolor es debilidad"] = {
1251466,
1332062,
1332063,
},
["Talento hechicero"] = {
1251467,
1332059,
1332060,
},
["Vehicle Invis [DNT]"] = {
1251480,
},
["Machaque rabioso"] = {
1251481,
1251502,
},
["Carrying Body - Blood Elf [DNT]"] = {
1251482,
},
["[DNT] Abundance - Collection Bar"] = {
1251494,
},
["Portal de emergencia"] = {
1251499,
1251909,
1254408,
1254409,
},
["Magic Hands [DNT]"] = {
1251501,
},
["Núcleo de Tormentarion de Selune"] = {
1251503,
},
["Energía del sol"] = {
1251504,
},
["[DNT] Tender Ping"] = {
1251505,
},
["[DNT] Spotlight Cosmetic"] = {
1251529,
1251561,
1251668,
1251702,
1253973,
1273000,
},
["Mordedura maligna"] = {
1251537,
},
["Invocar pilón de choque etéreo"] = {
1251540,
},
["Eco de los más valientes"] = {
1251542,
},
["[DNT] Tutorial Q02 - Area Trigger"] = {
1251546,
1251548,
},
["[DNT] Dundun Spawn Jump"] = {
1251547,
},
["Portal a Tazavesh"] = {
1251551,
},
["Plumas venenosas"] = {
1251556,
1251559,
},
["Valeera Sanguinar"] = {
1251557,
},
["[DNT] Dundun's Abundance"] = {
1251560,
1251580,
},
["Invocar ojo negro"] = {
1251564,
},
["Abundancia de Dundun"] = {
1251566,
},
["Agarre rabioso"] = {
1251571,
1251572,
1251573,
1251578,
},
["[DNT] Voidwalker Tank Energy Controller"] = {
1251577,
},
["[DNT] Tutorial - RESET POINTS"] = {
1251581,
1251582,
},
["Marcha de los infinitos"] = {
1251583,
1253271,
1253793,
1260980,
1260981,
1264962,
1270429,
1270514,
1270546,
1282091,
1282094,
1282187,
1282240,
1283975,
1283976,
1284007,
},
["Low Health Ping"] = {
1251584,
1264116,
},
["[DNT] Abundance Tutorial - Q02 - Quest Complete"] = {
1251587,
},
["[SIN USO]Torbellino"] = {
1251589,
},
["Brea colmillama"] = {
1251592,
1251595,
1251610,
1251614,
},
["Naloki"] = {
1251593,
},
["Iluminación Arcana"] = {
1251594,
1284782,
},
["Encuentros Infinitos con Moratari"] = {
1251596,
1251602,
},
["Embozo de muerte"] = {
1251598,
},
["Añadir columna de cristal carmesí"] = {
1251604,
},
["Añadir núcleo de cristal carmesí"] = {
1251605,
},
["Añadir fragmento de cristal carmesí"] = {
1251606,
},
["[DNT] Random Conversation - Enter"] = {
1251607,
},
["[DNT] Random Conversation - Midway"] = {
1251608,
},
["[DNT] Random Conversation - Exit"] = {
1251609,
},
["Iluminación radiante"] = {
1251613,
},
["Oleada de la luz"] = {
1251616,
1251621,
},
["[DNT] Abundant Tether"] = {
1251625,
1251710,
1251711,
1251712,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Breakable [DNT]"] = {
1251628,
},
["Clamavientos Amani"] = {
1251630,
},
["Indumentaria: Colección forestal de aldeano"] = {
1251631,
},
["Piroexplosión de distorsión temporal"] = {
1251632,
},
["Indumentaria: Colección costera de aldeano"] = {
1251633,
},
["[DNT] Active Conduit"] = {
1251634,
1265868,
},
["Indumentaria: Colección rural de aldeano"] = {
1251635,
},
["Indumentaria: Colección urbana de aldeano"] = {
1251636,
},
["Añadir forja de artesano dracónico"] = {
1251637,
},
["Añadir mesa de bar del Ventajo pequeña"] = {
1251638,
},
["Añadir altar elemental de la Vorágine"] = {
1251639,
},
["Añadir réplica de Palabras de viento y tierra"] = {
1251640,
},
["Añadir pedestal de la sabiduría de la Vorágine"] = {
1251641,
},
["Añadir pelajes de clarividente"] = {
1251642,
},
["Añadir estandarte de la Vorágine"] = {
1251643,
},
["Ping Wyrm [DNT]"] = {
1251646,
},
["Succionar seda"] = {
1251647,
},
["Cristal de la medianoche"] = {
1251650,
1251651,
1251652,
},
["Cristal del ocaso"] = {
1251653,
1251654,
1251655,
},
["Añadir aplique colgante con cuernos"] = {
1251656,
},
["Vincular ecos"] = {
1251659,
1251676,
},
["[DNT] Task Highlight Visibility"] = {
1251660,
1282572,
},
["[dnt] Prey Feature - Linear Quest - Q05 - Cleanup Buffs"] = {
1251661,
},
["Relic 05 - Spoke with Commanders - [DNT]"] = {
1251663,
},
["[DNT] Abundance Instructions"] = {
1251664,
},
["[DNT] Bonus Event - Active Aura"] = {
1251677,
},
["Visión de Russula"] = {
1251679,
},
["Glugluteador de las Tierras Altas"] = {
1251680,
},
["[dnt] Hold Crystal"] = {
1251681,
},
["Pavo estrafalario"] = {
1251685,
},
["Sombra desvinculada"] = {
1251686,
1251701,
},
["[DNT] - Fire"] = {
1251687,
},
["Pavo de guerra berenjena"] = {
1251689,
},
["Pavo preciado"] = {
1251690,
},
["[DNT] Boss 4 Ready Cosmetics"] = {
1251695,
},
["Perforanubes"] = {
1251696,
},
["Planearboledas caescarcha"] = {
1251697,
},
["Dolencia del invocador"] = {
1251709,
},
["Rabia embotellada"] = {
1251715,
1332058,
},
["Relámpago esférico"] = {
1251716,
},
["Atacar al unísono"] = {
1251717,
1251779,
},
["Dos contra muchos"] = {
1251718,
},
["[DNT] Fix Fence"] = {
1251719,
},
["[dnt] Hand Crystal"] = {
1251720,
},
["Vermis de maná morada"] = {
1251746,
},
["Brinco de renacuatata"] = {
1251761,
},
["Planearboledas hojaceniza"] = {
1251762,
},
["Planearboledas ramapenumbra"] = {
1251764,
},
["Planearboledas talloflor"] = {
1251765,
},
["Carga de reflujo"] = {
1251767,
1251772,
1251785,
1257836,
1264681,
1282915,
},
["Vermis de maná azul"] = {
1251770,
},
["Vermis de maná colérica"] = {
1251771,
},
["Persecución final"] = {
1251773,
1251775,
1251797,
1251811,
1256336,
1261361,
},
["Montón de bronce"] = {
1251776,
},
["Vermis de maná del Vacío"] = {
1251782,
},
["Presentar cristal"] = {
1251786,
},
["Disolución espectral"] = {
1251787,
},
["Fractura cósmica"] = {
1251789,
1251807,
},
["[dnt] Astalor Absorbs Blood Crystal"] = {
1251796,
},
["Tierra consuntora"] = {
1251799,
},
["[DNT] Create Purple Hawkstrider"] = {
1251816,
},
["Guion de la Compañía de la Luz"] = {
1251817,
1262496,
},
["Corazón de hambre ancestral"] = {
1251822,
1262753,
},
["Corriente ascendente de Akil'zon"] = {
1251827,
},
["Podredumbre del alma"] = {
1251828,
1251833,
},
["Núcleo explosivo"] = {
1251837,
1251845,
},
["Sentencia del honrado"] = {
1251840,
},
["[DNT] Create Amber Treeflitter"] = {
1251851,
},
["[DNT] Create Blue Mana Wyrm"] = {
1251852,
},
["Oscuridad manifiesta"] = {
1251853,
},
["[DNT] Create Purple Mana Wyrm"] = {
1251854,
},
["[DNT] Create Holy Red Mana Wyrm"] = {
1251856,
},
["[DNT] Create Green Dragonhawk"] = {
1251858,
},
["[DNT] Create Black Snaplizard"] = {
1251860,
},
["[DNT] Create Pangolil"] = {
1251861,
},
["[DNT] Create Striped Light Ferret"] = {
1251865,
},
["[DNT] Create Dark Swamp Frog"] = {
1251866,
},
["[DNT] Create Brown Amani Eagle"] = {
1251867,
},
["[DNT] Create Tan Potadpole"] = {
1251868,
},
["[DNT] Create Blue Baby Sporebat"] = {
1251869,
},
["[DNT] Create Tan Grovecrawler"] = {
1251870,
},
["[DNT] Create Caterpillar Pet"] = {
1251872,
},
["[DNT] Create Green Swamp Leech"] = {
1251873,
},
["[DNT] Create Void Mana Wyrm"] = {
1251874,
},
["[DNT] Create Blue Tick"] = {
1251875,
},
["Regalo de un guardián antiguo"] = {
1251876,
1251877,
},
["Añadir trozos de madera pintada"] = {
1251879,
},
["Añadir montón de trozos de madera pintada"] = {
1251880,
},
["Añadir arco Cenarion"] = {
1251881,
},
["Añadir mapa de exploración del Anillo de la Tierra"] = {
1251882,
},
["Añadir campanillas de viento de la Vorágine"] = {
1251884,
},
["Abrazo de la muerte"] = {
1251889,
1251996,
1252018,
},
["Indumentaria: Armadura de tela de belicista forjado"] = {
1251895,
},
["Indumentaria: Armadura de cuero de belicista forjado"] = {
1251896,
},
["Indumentaria: Armadura de malla de belicista forjado"] = {
1251897,
},
["Indumentaria: Armadura de placas de belicista forjado"] = {
1251898,
},
["Arsenal: armas de belicista forjado"] = {
1251899,
},
["Añadir mochila de viaje de Bel'ameth"] = {
1251901,
},
["Barrera de piedra del Vacío"] = {
1251903,
},
["[DNT] Ping Blight Bunny"] = {
1251910,
},
["[DNT] No Chronostabilizing"] = {
1251911,
},
["[DNT] Stabilizer Beam"] = {
1251913,
},
["Sustos del ocaso"] = {
1251917,
1251918,
1251921,
1251941,
1251949,
1281634,
1281637,
1282723,
1282724,
},
["Forjado por la Luz"] = {
1251920,
},
["Esmerrrgl"] = {
1251934,
},
["Raíz abisal"] = {
1251939,
},
["Hacer un brindis"] = {
1251943,
},
["Golpe de furia"] = {
1251952,
},
["Hacha ciclón"] = {
1251953,
1251982,
},
["Matriz protectora de piedra del Vacío"] = {
1251983,
1252022,
},
["[DNT] Grapple Point"] = {
1251985,
},
["[DNT] Valeera Bark - Charge"] = {
1251988,
},
["Examinando girasol..."] = {
1251999,
},
["[DNT] Dummy Sound Aura"] = {
1252001,
},
["Diablillos ancianos"] = {
1252002,
},
["Diablillo anciano"] = {
1252008,
},
["[DNT] Arcane Craft"] = {
1252016,
},
["Silla susurrante"] = {
1252019,
1252021,
1264957,
},
["Brewgarden - Horde [DNT]"] = {
1252020,
},
["[DNT] Void Breach"] = {
1252025,
1277019,
},
["[DNT] Cosmetic - Aln Dust Sparkles"] = {
1252028,
},
["¿Atormentado?"] = {
1252029,
1266270,
},
["[DNT] Potatoad Jump Charge"] = {
1252033,
1252581,
},
["Generic - SpellVisual: EmoteWork w/ Pickaxe, Inherit Alpha, Diffusion, and Materials (Hufton)"] = {
1252045,
},
["[DNT] Test Level Up Houses"] = {
1252051,
},
["Indumentaria: Armadura de tela de belicista preciado"] = {
1252052,
},
["Indumentaria: Armadura de cuero de belicista preciado"] = {
1252055,
},
["Indumentaria: Armadura de malla de belicista preciado"] = {
1252056,
},
["Indumentaria: Armadura de placas de belicista preciado"] = {
1252057,
},
["Arsenal: armas de belicista preciado"] = {
1252059,
},
["Cosmetic Portal"] = {
1252060,
},
["Sanguijuela entrópica"] = {
1252062,
},
["Generic: Hammering w/ Hammer, Inherit Alpha (Hufton)"] = {
1252063,
},
["Indumentaria: Armadura de tela de belicista astral"] = {
1252066,
},
["Graznido explosivo"] = {
1252067,
1277773,
1277774,
},
["Indumentaria: Armadura de cuero de belicista astral"] = {
1252068,
},
["Indumentaria: Armadura de malla de belicista astral"] = {
1252069,
},
["Indumentaria: Armadura de placas de belicista astral"] = {
1252070,
},
["Arsenal: armas de belicista astral"] = {
1252071,
},
["Atracción oscura"] = {
1252072,
1252074,
1252076,
1252134,
1280168,
},
["Brillando por la abundancia"] = {
1252080,
},
["[DNT] Material Node - Health Aura"] = {
1252082,
1252084,
1252118,
1252133,
1252139,
1252140,
1258190,
1273008,
},
["Desenredando circuitos"] = {
1252086,
},
["Retirar tomo"] = {
1252088,
},
["Indumentaria: Equipo de batalla cubierto por la marea"] = {
1252090,
},
["Maldición de terror"] = {
1252095,
1260197,
},
["Trueno severo"] = {
1252096,
},
["Cortar parras"] = {
1252109,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Marca de consunción"] = {
1252114,
1252115,
},
["[DNT] Exit Taxi"] = {
1252120,
1252123,
},
["Tablero de práctica de electricista de Minahonda"] = {
1252121,
},
["Escondrijo"] = {
1252124,
},
["Volver a vincular"] = {
1252125,
},
["Renacer del fénix"] = {
1252136,
1252143,
1252144,
},
["Find Crystals Ping (DNT)"] = {
1252142,
},
["Caza de cristales"] = {
1252145,
},
["[DNT] Throw Head"] = {
1252146,
1258977,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Implosión de Zona de la nada"] = {
1252157,
1285954,
},
["[DNT] Waygate Make Active"] = {
1252161,
},
["[DNT] Patram's Elite Guard"] = {
1252181,
},
["Invocar mantenimiento de Tormentarion"] = {
1252184,
},
["Fregar"] = {
1252187,
},
["Elegido de Odyn"] = {
1252193,
},
["Órdenes empíreas"] = {
1252198,
},
["[DNT]Generic Full Energy (120 sec)"] = {
1252201,
},
["Favor de bendiciones de Azeroth"] = {
1252202,
},
["Invocar confabulador de singularidad"] = {
1252203,
},
["Velo parasitario"] = {
1252204,
1252211,
1252213,
1252218,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Tripped (Hufton)"] = {
1252209,
},
["Sobrecogido por la angustia"] = {
1252210,
1254860,
1274306,
},
["12.0 Delves - TwilghtsBlade02 - V01 - Lever: Spawn Spell (Hufton)"] = {
1252212,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [5]"] = {
1252225,
},
["Enfoque de sombra"] = {
1252226,
},
["Clicador de mascota mágico"] = {
1252228,
},
["Entrance [DNT]"] = {
1252379,
1293663,
},
["Añadir choza abierta de Sombraluna"] = {
1252380,
},
["Añadir poste de cerca draénico"] = {
1252381,
},
["Añadir sofá sin respaldo draénico"] = {
1252382,
},
["Añadir carro de madera pandaren"] = {
1252384,
1262462,
},
["Añadir jarra para kafa de comandante"] = {
1252385,
1262467,
},
["Añadir jarra para kafa de cerámica"] = {
1252386,
},
["Añadir molinillo para kafa de Dalaran"] = {
1252387,
1262471,
},
["Golpe subyugador"] = {
1252390,
},
["Espíritu de K'aresh"] = {
1252394,
},
["Añadir tienda Embaari bordada"] = {
1252395,
},
["Añadir mesa de madera draénica"] = {
1252396,
},
["Añadir mesa cuadrada draénica"] = {
1252397,
},
["Añadir invernadero de Sombraluna"] = {
1252398,
},
["Añadir estante de muro de madera draénico"] = {
1252399,
},
["Añadir expositor de armamento de Elodar"] = {
1252400,
},
["Añadir telescopio de ojoestelar draenei"] = {
1252401,
},
["Añadir farol de draenetista"] = {
1252402,
},
["Añadir mosaico \"Esperanza del atardecer"] = {
1252403,
},
["Bramido pavoroso"] = {
1252406,
},
["Explosión de baluarte de la nada"] = {
1252414,
1252417,
1252425,
1252429,
},
["Nova de prodigio"] = {
1252416,
},
["Estallido de relámpagos (desatados)"] = {
1252431,
},
["Añadir fuente de Karabor pequeña"] = {
1252441,
},
["Añadir barril bendecido por la luna"] = {
1252442,
},
["Añadir cuenco draénico"] = {
1252443,
},
["Tormenta de flagelación"] = {
1252450,
1252621,
1252622,
1252628,
1282676,
1282677,
1282678,
1282679,
},
["Hilador (vehículo)"] = {
1252452,
},
["Teleport - Stormwind [DNT]"] = {
1252453,
},
["Teleport - Orgrimmar [DNT]"] = {
1252454,
},
["[DNT] Intro - Class - Choose Witch"] = {
1252462,
},
["[DNT] Intro - Class - Choose Monster Hunter"] = {
1252471,
},
["[DNT] Intro - Class - Choose Inquisitor"] = {
1252474,
},
["Spawn Treasure [DNT]"] = {
1252475,
1252476,
1277269,
1286087,
},
["Libre de las telarañas"] = {
1252478,
},
["Parra de escalada"] = {
1252479,
},
["[DNT] Interact Visual"] = {
1252480,
},
["[DNT] Oil Spill Clean Ping"] = {
1252483,
},
["[DNT] Summon Oil Spill p2"] = {
1252484,
},
["[DNT] Summon Oil Spill p1"] = {
1252485,
},
["Caza apresurada"] = {
1252486,
},
["Cacería concentrada"] = {
1252487,
},
["Caza magistral"] = {
1252488,
},
["Caza versátil"] = {
1252489,
},
["Limpiar vertido de aceite"] = {
1252490,
},
["[DNT] Clean Oil Spill Override"] = {
1252491,
},
["[DNT] Apply Oil Clean Override Area"] = {
1252492,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 02: Interact, Tripped (Hufton)"] = {
1252510,
},
["[DNT] Altar - Auto-Collect Missile"] = {
1252513,
1252520,
1252521,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 03: Interact, Tripped (Hufton)"] = {
1252518,
},
["Memory [DNT]"] = {
1252519,
1255961,
},
["Ráfaga orbicular"] = {
1252522,
1252701,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Tripped (Hufton)"] = {
1252523,
},
["Bendición de la capibara"] = {
1252524,
},
["Cosmetic Orb"] = {
1252528,
},
["Ingredientes reunidos"] = {
1252529,
},
["[DNT] Dak Departs"] = {
1252530,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 05: Interact, Tripped (Hufton)"] = {
1252531,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 06: Interact, Tripped (Hufton)"] = {
1252533,
},
["(DNT) Cosmetic - Sleep Zzz - Primal Dog"] = {
1252534,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 07: Interact, Tripped (Hufton)"] = {
1252538,
},
["Alma-mundo"] = {
1252540,
},
["Disociado"] = {
1252541,
},
["¡Trinchar!"] = {
1252542,
},
["[dnt] Silvermoon gardener loop - Shovel"] = {
1252547,
},
["Arrancar zanahoria"] = {
1252550,
},
["[DNT] Bomb Spore VFX"] = {
1252551,
1252553,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area"] = {
1252552,
},
["Caída de las sombras"] = {
1252555,
1252715,
1252886,
1252887,
},
["[dnt] Silvermoon gardener loop - spade dig"] = {
1252556,
},
["12.0 Z1 - Silvermoon Spawning - Cosmetic - Fire Beam Channel (RRN)"] = {
1252557,
},
["Entrar en el sueño"] = {
1252560,
1252570,
1252572,
1252580,
1252584,
1252585,
1252588,
1252608,
1252679,
1270967,
},
["[dnt] Cosmetic - Read Book"] = {
1252561,
},
["Acometida trituradora"] = {
1252564,
1252567,
},
["Enrollar canilla"] = {
1252574,
},
["Spent Wyrm Name Override [DNT]"] = {
1252579,
},
["[dnt] Silvermoon artist loop - painting actively"] = {
1252582,
1298365,
},
["Generación de orbe"] = {
1252593,
1252605,
},
["Rebuscar en barril"] = {
1252603,
1252619,
1252620,
},
["Muerte fusionada"] = {
1252611,
},
["Salir del sueño"] = {
1252615,
1252682,
1252689,
1252692,
},
["Sit (ground) + Hold Wine [DNT]"] = {
1252623,
},
["Atrayendo a la entidad..."] = {
1252626,
},
["¡Orden de emboscada!"] = {
1252629,
1252643,
1252644,
},
["Corona de Waverly"] = {
1252632,
},
["[DNT] Creature Blocker"] = {
1252636,
},
["Pirodraco azur"] = {
1252638,
},
["Añadir sillón reclinable de Telredor"] = {
1252639,
},
["Añadir parrilla de cocina del Ventajo"] = {
1252640,
},
["Sobreponerse"] = {
1252645,
1252695,
},
["Añadir alfombra circular de Argus"] = {
1252647,
},
["Añadir pérgola de granjero draenei"] = {
1252648,
},
["Añadir cerca draénica"] = {
1252649,
},
["Añadir emblema de la bendición del naaru"] = {
1252651,
},
["Añadir aplique de draenetista"] = {
1252652,
},
["Añadir lámpara de draenetista majestuosa"] = {
1252653,
},
["Lure Visual [DNT]"] = {
1252654,
1285808,
},
["[DNT] Death Sequence"] = {
1252657,
},
["[DNT] Treasure Hunting Beacon"] = {
1252658,
},
["[DNT] I am prepared to die"] = {
1252659,
},
["Escrito de instrucción de combate"] = {
1252671,
1253373,
},
["Machacar almas"] = {
1252672,
1252675,
1252676,
1252683,
1252704,
1252729,
1254347,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 08: Interact, Tripped (Hufton)"] = {
1252674,
},
["[DNT] Boss Whirlwind Knockback"] = {
1252677,
},
["Treasure - Unique, Simple 02 - The Cradle - Flavor - Throw Water 01 [DNT]"] = {
1252678,
},
["Treasure - Unique, Simple 02 - The Cradle - Flavor - Throw Water 02 [DNT]"] = {
1252680,
},
["12.0 Delves - TwilightsBlade02 - V01 - Summoner: Spawn Spell, Big (Hufton)"] = {
1252681,
},
["Cosmetic Void Cloud"] = {
1252684,
},
["Entrar en liza"] = {
1252685,
1252686,
1252687,
1252688,
1252694,
1252697,
},
["Oleada de vendaval"] = {
1252690,
1252691,
1252733,
1258216,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Tripped (Hufton)"] = {
1252693,
},
["Vanguardia de la nada"] = {
1252703,
},
["Emisor cósmico ilegal"] = {
1252705,
1252710,
1252711,
1252744,
1252747,
1252831,
},
["[DNT] Z Axis Check"] = {
1252707,
},
["[DNT] Scale - 600%"] = {
1252712,
},
["[DNT] Void Assaults - System - Minor Scenario Eligible"] = {
1252717,
},
["[DNT] Scale 500%"] = {
1252718,
1253753,
},
["Armonización micelar"] = {
1252719,
},
["[DNT] Mod Speed -80%"] = {
1252720,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player"] = {
1252721,
},
["Cell State 01"] = {
1252728,
},
["Cell State 02"] = {
1252730,
1252926,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Untripped (Hufton)"] = {
1252732,
},
["Senda de la mangosta"] = {
1252742,
},
["Conocimiento infinito"] = {
1252745,
},
["[DNT] Fishing (Brain channel version)"] = {
1252746,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 02: Interact, Untripped (Hufton)"] = {
1252748,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 03: Interact, Untripped (Hufton)"] = {
1252749,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Untripped (Hufton)"] = {
1252750,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 05: Interact, Untripped (Hufton)"] = {
1252751,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 06: Interact, Untripped (Hufton)"] = {
1252752,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 07: Interact, Untripped (Hufton)"] = {
1252753,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 08: Interact, Untripped (Hufton)"] = {
1252754,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Untripped (Hufton)"] = {
1252755,
},
["Ruptura orbicular"] = {
1252757,
1252758,
},
["Paso vinculado a la Luz"] = {
1252762,
1252764,
1252767,
1252808,
1252810,
1252838,
},
["[DNT] Force Reaction - Make Captured Creatures Appear Hostile"] = {
1252768,
},
["Prop Hunt - Player Aura - Player - Hiding"] = {
1252773,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player - Seeking"] = {
1252774,
},
["Learn Argent Pets [DNT]"] = {
1252775,
},
["Visualización de temporizador"] = {
1252778,
},
["[DNT]Energy Visual Override"] = {
1252781,
1263309,
},
["[DNT]Energize Aura"] = {
1252783,
1252869,
1253524,
1253546,
},
["[DNT] Food Looted"] = {
1252784,
1252785,
},
["Llévala a casa"] = {
1252789,
},
["12.0.5 Event - Prop Hunt - Player - Port out of play area"] = {
1252795,
},
["Aspiradora biológica"] = {
1252797,
1252799,
},
["Tajo de ola"] = {
1252798,
},
["Golpe de expurgación"] = {
1252802,
1252806,
},
["[DNT] Pathing Aura"] = {
1252812,
},
["Escalofrío de la muerte"] = {
1252813,
1252816,
},
["Llamas de Jan'alai"] = {
1252817,
},
["Grito de victoria de Akil'zon"] = {
1252818,
},
["Fardo hasta los topes de recompensas"] = {
1252822,
1252858,
},
["Reciprocidad debilitante"] = {
1252824,
1252826,
},
["Detener a Dundun"] = {
1252827,
},
["Cuchillada del Vacío"] = {
1252828,
1255434,
},
["Choque desolador"] = {
1252829,
},
["Dust Cloud (DNT)"] = {
1252830,
},
["Llamada a la guerra de Nalorakk"] = {
1252832,
1257183,
},
["[DNT] Ghost VFX"] = {
1252833,
},
["Añadir mapa de mando de Luz Abisal"] = {
1252835,
},
["Añadir soporte de armas con colmillos"] = {
1252836,
},
["Cosmetic - Void Beam [DNT]"] = {
1252837,
1253102,
1265050,
1266272,
},
["Añadir pérgola de Orgrimmar dentada"] = {
1252839,
},
["Añadir banco cubierto por un pellejo"] = {
1252840,
},
["Aguas serenas"] = {
1252841,
},
["[DNT] Green Spirit VFX"] = {
1252842,
},
["12.0.5 Event - Prop Hunt - Label Bunny - New Round"] = {
1252845,
},
["Tiranizar"] = {
1252846,
1252848,
1252860,
1252861,
1260216,
1260217,
1273084,
1273085,
1273086,
1281780,
1281783,
},
["Aprender mascotas argenta"] = {
1252847,
},
["Rugido desgarrador de almas"] = {
1252849,
1253788,
1253804,
1253809,
1253820,
1253822,
1253839,
1254266,
1254281,
},
["Energía tiranizante"] = {
1252856,
1260224,
1273087,
1281785,
},
["Arcane Leatherworking (DNT)"] = {
1252859,
},
["[DNT] Energy Visual Override"] = {
1252867,
1253526,
1253545,
},
["Rayo reductor múltiple"] = {
1252868,
},
["Añadir forja draénica"] = {
1252870,
},
["Luna roja"] = {
1252871,
1253582,
},
["[PH] Attacker Aura - Tree A"] = {
1252872,
},
["Lluvia reconfortante"] = {
1252874,
},
["Partida doble"] = {
1252882,
},
["Devorar a los indignos"] = {
1252883,
1252884,
1257980,
1259359,
1259360,
1259361,
1271684,
},
["[DNT] Death Prevention Aura"] = {
1252888,
1252889,
1254591,
1260465,
1286337,
1286347,
1286361,
1286362,
1286366,
1286370,
1286371,
1286372,
1286373,
1286375,
1286389,
1297732,
1313557,
1313626,
1313632,
1314363,
1314577,
1318371,
1320570,
1320585,
},
["Raíces del bosque"] = {
1252891,
},
["[DNT] Treasure Hunt Placement"] = {
1252892,
},
["[DNT] Remaining Creature Highlight"] = {
1252900,
},
["[DNT] Check if Treasure Spawned"] = {
1252901,
},
["Farstrider Weaponsmaster name override [DNT]"] = {
1252906,
},
["Hoja Arcana"] = {
1252909,
1252910,
1265561,
},
["[dnt] Carrying Crate 12BE_BloodElf_Storage_Crate01"] = {
1252913,
},
["Añadir poste de luz de draenetista"] = {
1252915,
},
["Añadir fuente de Karabor grande"] = {
1252916,
},
["Añadir fila de luces de draenetista"] = {
1252917,
},
["Abisario ansioso"] = {
1252918,
1252919,
1252930,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Rescue Baby Potadpole 02 [DNT]"] = {
1252921,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase"] = {
1252922,
},
["Etiqueta - Fase de búsqueda"] = {
1252923,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Game Over"] = {
1252924,
},
["Desbordamiento abundante"] = {
1252925,
},
["Cell Beam"] = {
1252932,
},
["Ruptura de la realidad"] = {
1252933,
1254836,
},
["Esparcir alpiste"] = {
1252934,
},
["Dentro de los límites del mapa"] = {
1252935,
},
["[DNT]  Treasure Hunt Refresh"] = {
1252937,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Ongoing Love from Spawned Rescued Baby Potadpole"] = {
1252938,
},
["Portal al Refugio Claro de Plata"] = {
1252940,
},
["Orbe absorbido"] = {
1252941,
1252944,
},
["Imbuir de fuego salvaje"] = {
1252943,
1252947,
1252966,
1252976,
},
["Comprobador de ubicación"] = {
1252946,
},
["Hold Gem [DNT]"] = {
1252948,
},
["[DNT] Void Sphere Cosmetic"] = {
1252949,
},
["[DNT] Radius Test"] = {
1252950,
},
["Cell Line Vertical"] = {
1252973,
},
["Atrapar halcón zancudo volantón"] = {
1253011,
1253012,
},
["[dnt] Carrying Hay Stack Bale 11EA_Earthen_Storage_HayStack01"] = {
1253013,
},
["Expulsión de agua"] = {
1253014,
},
["Pescadores del abismo: vehículo"] = {
1253017,
1253021,
},
["[DNT] Cancel Maintain"] = {
1253018,
},
["[DNT] Diver Suit - Visual"] = {
1253019,
1253020,
},
["Cristal del alba"] = {
1253022,
1253050,
1266624,
1266628,
1266732,
1285070,
1288058,
},
["Tríada de la arboleda"] = {
1253028,
},
["[dnt] Grooming Livestock"] = {
1253034,
},
["Ira dominada"] = {
1253035,
},
["Virote de roca"] = {
1253037,
},
["Nu'lan"] = {
1253038,
1253039,
},
["Cajón de reliquias vacío"] = {
1253042,
},
["Registrando cajón"] = {
1253043,
},
["Escamas"] = {
1253046,
},
["Crear fogata"] = {
1253049,
1253051,
1253075,
1253078,
1253083,
1266984,
},
["Summon Add 01"] = {
1253058,
1253061,
1253063,
},
["Maestría de la Luz"] = {
1253059,
},
["Precisión de la Luz"] = {
1253062,
1285656,
},
["Falange de las Sombras"] = {
1253076,
1264237,
1264322,
1264326,
1264754,
1265586,
1284786,
},
["Fundiendo"] = {
1253079,
},
["[DNT] Impact Visual"] = {
1253080,
1253513,
1253514,
1255403,
1258527,
1265331,
1270460,
1271321,
1271363,
1276689,
1276923,
1277150,
1277543,
1277926,
1291135,
1291388,
1291442,
1292365,
1292456,
1293278,
1303262,
1303292,
1304571,
1305220,
1308785,
1310658,
1313575,
1314047,
1314105,
1314107,
1314109,
1315595,
1316289,
1316290,
1316297,
1322985,
1323335,
1326582,
1328864,
1330279,
},
["[DNT] Ready Unarmed Animation"] = {
1253081,
},
["Add Ingredient 1 (DNT)"] = {
1253085,
},
["Add Ingredient 2 (DNT)"] = {
1253086,
},
["Presencia de tirano"] = {
1253087,
1253098,
},
["Add Ingredient 3 (DNT)"] = {
1253088,
},
["Add Ingrediant 4 (DNT)"] = {
1253091,
},
["Control de las corrientes"] = {
1253093,
},
["Añadir mirada de centinela Alaluna"] = {
1253095,
},
["Añadir fuente vil"] = {
1253096,
},
["Corriente veloz"] = {
1253099,
},
["Barrera Albaluz"] = {
1253103,
1253104,
1253770,
1253771,
1262751,
},
["Hold Bottle [DNT]"] = {
1253105,
},
["Hold Clipboard [DNT]"] = {
1253107,
},
["Dead Drunk [DNT]"] = {
1253109,
},
["Zarpa de saptor marchito"] = {
1253110,
1255226,
},
["Ídolo perdido de los hash'ey"] = {
1253111,
1282913,
},
["Huacrapuco nemoroso"] = {
1253112,
},
["Tratado de segador del Vacío"] = {
1253113,
},
["Fisura del Vacío en colapso eterno"] = {
1253114,
},
["Urna de caos sellado"] = {
1253115,
1259442,
1259443,
},
["Don de Luz"] = {
1253116,
1259228,
1259741,
},
["Cáliz consagrado"] = {
1253117,
1259988,
},
["Cáliz profanado"] = {
1253118,
},
["Orden de reprensor sagrado"] = {
1253119,
1260076,
1260079,
},
["Recuerdo de cruzado glorioso"] = {
1253120,
},
["Dispositivo liberador de esporas"] = {
1253121,
},
["Grisgrís de confianza"] = {
1253122,
},
["Trotador castaño"] = {
1253129,
},
["Trotador de azufre"] = {
1253130,
},
["Dispositivo explosivo inestable"] = {
1253133,
},
["Farstrider Bowmaster name override [DNT]"] = {
1253134,
},
["Trigger Remove Ingredient 1 Aura (DNT)"] = {
1253135,
},
["Cuerda de arpón - Canalización"] = {
1253139,
1260097,
1293632,
1293634,
},
["[DNT] Health Aura - Set to 5"] = {
1253141,
},
["[dnt] Cosmetic - Shoot Bow - Missile, Impact, At Inanimate Solid"] = {
1253142,
},
["[DNT] Health Aura - Set to 99"] = {
1253143,
},
["Burbuja de pez globo"] = {
1253145,
1288888,
1288890,
},
["[DNT] Pufferfish - Mod Scale"] = {
1253146,
},
["[DNT] Health Aura - Set to 3"] = {
1253147,
},
["12.0 Delves - TwilightsBlade02 - V02 - Cage: Teleport (Hufton)"] = {
1253150,
},
["[DNT] Health Aura - Set to 10"] = {
1253153,
},
["[DNT] Shark Attack - Provoke"] = {
1253154,
},
["Nether Visual [DNT]"] = {
1253156,
1253157,
},
["[DNT] Shark Attack - Vehicle Ride"] = {
1253158,
1278263,
1278264,
},
["[DNT] Shark Attack - Vehicle Cover"] = {
1253159,
},
["[DNT] Shark Attack - Danger Radius"] = {
1253160,
},
["Trigger Ingredient 1 Visual (DNT)"] = {
1253163,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Targets String ID"] = {
1253164,
},
["Hold Scroll [DNT]"] = {
1253178,
},
["Summon Add 02"] = {
1253179,
1253180,
1253181,
},
["[DNT] Do Nothing"] = {
1253184,
},
["Explosión de Generación de orbe"] = {
1253188,
},
["Metiendo la mano"] = {
1253198,
},
["[DNT] Sporbit Despawn - Cosmetic"] = {
1253215,
},
["Chispa de lirio solar"] = {
1253226,
},
["Misiles anulamagia"] = {
1253227,
1253228,
1253229,
1253230,
1253237,
},
["[DNT] Door VFX"] = {
1253235,
},
["Corrupción de los atiborrados"] = {
1253240,
},
["Summon Add 03"] = {
1253245,
1275788,
},
["[DNT] Scale -500%"] = {
1253247,
1253376,
},
["Ímpetu de lirio solar"] = {
1253252,
},
["Embate vorpal"] = {
1253254,
1281756,
},
["Elegir facultad de embate"] = {
1253258,
},
["Cell State 03"] = {
1253266,
1273135,
},
["Reventón de raíces"] = {
1253267,
},
["Cuchillada vorpal"] = {
1253269,
},
["Añadir adorno de prueba"] = {
1253273,
},
["Tinto de Elrendar de Areyn"] = {
1253282,
1257808,
1257863,
},
["Burdeos crepuscular de Zalene"] = {
1253287,
1257830,
1257894,
},
["Salir/Rendirse"] = {
1253289,
},
["Trigger Remove Ingredient 2 Aura (DNT)"] = {
1253293,
},
["Trigger Remove Ingredient 3 Aura (DNT)"] = {
1253294,
},
["Trigger Remove Ingredient 4 Aura (DNT)"] = {
1253295,
},
["Minimachacador 9000"] = {
1253296,
1253301,
},
["Aprender Sprint"] = {
1253297,
},
["Rosa risueña de Sheri"] = {
1253299,
1253300,
1257828,
1257892,
},
["Maldición de vértigo"] = {
1253302,
1253303,
},
["Kill Credit - Dead Scar (NJS)"] = {
1253309,
},
["Repartidor de ánimos"] = {
1253319,
1253323,
},
["Recrecimiento cruel"] = {
1253320,
},
["Corazón endurecido"] = {
1253322,
},
["Wagon Reigns to Hawkstrider [DNT]"] = {
1253324,
},
["Trigger Ingredient 2 Visual (DNT)"] = {
1253328,
},
["Valentía de cazador"] = {
1253329,
1254098,
},
["Infusión Arcana de Limien"] = {
1253330,
1253331,
1257817,
1257887,
},
["Trigger Ingredient 3 Visual (DNT)"] = {
1253334,
},
["Trigger Ingredient 4 Visual (DNT)"] = {
1253335,
},
["Imitación de Khadgar de Kryenna"] = {
1253336,
1253337,
1257809,
1258410,
1258411,
},
["Hold Gun [DNT]"] = {
1253338,
},
["Hold [DNT]"] = {
1253339,
},
["Hold Poison [DNT]"] = {
1253340,
},
["Hold Poisoned Weapon [DNT]"] = {
1253342,
},
["Cupcake Tray [DNT]"] = {
1253343,
},
["Jarabe de oscumelón de Landraelanis"] = {
1253344,
1253345,
1257811,
1257885,
},
["Visión de caminanubes de garza"] = {
1253347,
1256593,
1257801,
},
["Esencia de mariposa de Nara"] = {
1253350,
1257824,
1257889,
},
["Merlot danzante de Ocaso Marchito"] = {
1253352,
1257823,
1257888,
},
["Arcane Cupcake [DNT]"] = {
1253353,
},
["Blanco velofulgor de Vehn"] = {
1253354,
1257829,
1257893,
},
["Portal al Sagrario de la Luz"] = {
1253355,
},
["Sable del abismo"] = {
1253357,
1265822,
},
["Dualidad del tormento"] = {
1253358,
},
["Florete radiante"] = {
1253359,
1266012,
},
["Guardapelo de maná inestable"] = {
1253360,
},
["Asunto sanguino de Quarelestra"] = {
1253361,
1257826,
1257891,
},
["Ascenso meteórico"] = {
1253377,
},
["[dnt] Pet Livestock"] = {
1253390,
},
["Caída meteórica"] = {
1253391,
},
["[DNT] Spewing Deathcap Cosmetic"] = {
1253392,
},
["Camino hacia el olvido"] = {
1253399,
},
["[DNT] Lightbloom Arrival Cosmetic"] = {
1253401,
},
["Estado de materia"] = {
1253402,
},
["[DNT] Bird Despawn Spell"] = {
1253403,
1253405,
},
["Arcane Wine Glass [DNT]"] = {
1253406,
1304223,
},
["Aprender Escudo"] = {
1253412,
},
["Ecos celestiales"] = {
1253415,
1256312,
},
["Fishing (Tuskarr Pole + Bird Bobber) [DNT]"] = {
1253417,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Summon (Hiding)"] = {
1253420,
},
["Prop Hunt - Get Furniture - Chair"] = {
1253421,
},
["Prop Hunt - Get Furniture - 00 Random"] = {
1253422,
},
["Throw Special 12TB_TwilightsBlade_Decor_Skull01 [DNT]"] = {
1253423,
},
["Prop Hunt - Get Furniture - Table"] = {
1253430,
},
["Inmunidad de manada"] = {
1253431,
1253432,
1253434,
},
["Wila'ma, loa de los viajeros"] = {
1253437,
},
["Shadra, loa del subterfugio"] = {
1253438,
},
["Dundun, loa de la abundancia"] = {
1253439,
},
["Puul, loa del peligro"] = {
1253440,
},
["Oe, loa del crecimiento"] = {
1253441,
},
["Nova solar"] = {
1253448,
},
["[DNT] Lightbloom Arrival Cosmetic - Flower"] = {
1253450,
},
["12.0 Delves - TwilightsBlade02 - V02 - Hostage: Interact Spell (Hufton)"] = {
1253453,
},
["Smith's Apprentice name override [DNT]"] = {
1253457,
},
["12.0 Delves - TwilightsBlade02 - V02 - Hostage: Spawn Spell (Hufton)"] = {
1253458,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Cap"] = {
1253459,
},
["[dnt] Channel: Arcane Beam to Target"] = {
1253465,
1255242,
},
["Sosteniendo una sapotata"] = {
1253466,
},
["Cosmetic - WASit01 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
1253467,
1304130,
},
["[DNT] Health - UIWidget"] = {
1253468,
1290137,
},
["[DNT] Health - UIWidget - 1"] = {
1253469,
1255984,
},
["[DNT] Health - UIWidget - 2"] = {
1253470,
1255986,
},
["[DNT] Health - UIWidget - 3"] = {
1253471,
1255987,
},
["[DNT] Health - UIWidget - 4+"] = {
1253472,
1255988,
},
["Círculo devastador"] = {
1253482,
1253483,
1253484,
1253485,
1318985,
1320899,
1320900,
1320901,
1320902,
1320903,
},
["Eco funesto"] = {
1253489,
},
["Pergamino de logística"] = {
1253492,
},
["Corrupción alfa"] = {
1253493,
1261203,
},
["Añadir bandeja de festín de Canción Eterna"] = {
1253494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_LargePlatter02.m2"] = {
1253495,
},
["Añadir bandeja de postres de Canción Eterna"] = {
1253496,
},
["Añadir uvas de Bruma Dorada"] = {
1253498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Meat01.m2"] = {
1253499,
},
["Añadir tarta de bayas suntuosa"] = {
1253500,
},
["[DNT] [AUTOGEN] Collect Elegant Silvermoon Dessert Tray - DO NOT USE - duplicate"] = {
1253501,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Cheese01.m2"] = {
1253502,
},
["Throw Ingredient 1 (DNT)"] = {
1253503,
},
["Throw Ingredient 2 (DNT)"] = {
1253504,
},
["Throw Ingredient 3 (DNT)"] = {
1253505,
},
["Throw Ingredient 4 (DNT)"] = {
1253506,
},
["Hold Crystal Basket [DNT]"] = {
1253509,
},
["Romper el sol"] = {
1253510,
},
["[DNT] Airborne"] = {
1253512,
},
["Expiación de la vieja bruja"] = {
1253515,
1253516,
1253517,
1253518,
1255585,
1255586,
1255587,
1255588,
1330586,
},
["[DNT] Intro - Attributes - Player Choice"] = {
1253522,
},
["[DNT] Intro - Class - Player Choice"] = {
1253523,
},
["[DNT] Intro - Armor - Player Choice"] = {
1253525,
},
["[DNT] Team Name"] = {
1253533,
1253534,
1253535,
1253536,
},
["[dnt] - Show Ranged Weapon on  Back"] = {
1253537,
},
["Sello bendecido"] = {
1253547,
},
["Bastón recortado santificado"] = {
1253548,
},
["Raíz del mundo captaluz"] = {
1253549,
},
["Bastón recortado nulificado"] = {
1253550,
1253551,
},
["[DNT] Patram Cosmetic"] = {
1253553,
},
["[DNT] Skip First Housing Tutorial"] = {
1253555,
},
["[DNT] Borrow Gold from Lyssabel"] = {
1253557,
},
["[DNT] Borrow Gold from Tocho"] = {
1253559,
},
["[DNT] Dead Shredclaw Phase Shift"] = {
1253560,
},
["[DNT] Steward Money Check (RPS)"] = {
1253561,
},
["Increment NPE Status (DNT)"] = {
1253566,
},
["Núcleo de maná agotado"] = {
1253571,
},
["House Purchase Cover Spell [DNT]"] = {
1253572,
},
["El Valle Cegador"] = {
1253573,
1253576,
},
["[DNT] House Denied Convo - Repeat"] = {
1253578,
},
["[DNT] House Denied - 01"] = {
1253579,
},
["[DNT] Common Chest Missile"] = {
1253581,
1253587,
},
["[DNT] Treasure Missiles"] = {
1253583,
},
["[DNT] Epic Chest Missile"] = {
1253584,
1253586,
},
["12.0 Delves - TwilightsBlade02 - V02 - Door: Interact (Hufton)"] = {
1253585,
},
["[dnt] Carrying TB storage Crate"] = {
1253588,
1303822,
},
["Dominar la oscuridad"] = {
1253590,
1253591,
1253827,
1253845,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger"] = {
1253594,
},
["Ira lunar"] = {
1253600,
1253609,
},
["[DNT] HS"] = {
1253602,
},
["[DNT] Test HS"] = {
1253604,
1253613,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger - Summon Beam"] = {
1253606,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger - Beam"] = {
1253608,
},
["¡Impostor!"] = {
1253611,
},
["Trabajo en equipo"] = {
1253612,
1253633,
1253635,
1256636,
1256638,
1256641,
},
["Inundación Arcana"] = {
1253614,
1291020,
1293598,
},
["Compañero Brakko"] = {
1253615,
},
["Momento de compra de casa"] = {
1253617,
1260705,
},
["Llevando carne"] = {
1253620,
},
["[DNT] Alpha'd Out"] = {
1253622,
1254932,
},
["Sombras destrozadas"] = {
1253624,
},
["[DNT] HS Missile Spawn Spell - Beam Visual"] = {
1253627,
},
["[DNT] Distant Boss Cosmetic (HCR)"] = {
1253631,
},
["Compañero Tuktuk"] = {
1253632,
},
["Compañero Ziny"] = {
1253634,
},
["Caza de sombras"] = {
1253647,
},
["Tiro de las Sombras"] = {
1253650,
},
["[DNT] Flag House Purchased"] = {
1253658,
},
["Arrancamaleza malahierba"] = {
1253664,
1253666,
1253667,
1254708,
1254709,
},
["Borrado presto"] = {
1253668,
},
["Apuñalamiento del Vacío"] = {
1253670,
},
["Play Stay A While Scene (DNT)"] = {
1253673,
1278037,
1278038,
1278039,
1278040,
1278041,
1278042,
1278043,
1278044,
1278143,
1278144,
1278270,
1278745,
1278758,
1278881,
1278992,
1279404,
1279435,
1279460,
1281717,
1282191,
1282193,
1282195,
1282508,
1282957,
1283104,
1283108,
1291611,
1292475,
1293194,
1293500,
1293514,
1293859,
1293982,
1294056,
1294517,
1295000,
1295104,
1301525,
1302620,
1304934,
1308904,
1309021,
1309749,
1310350,
},
["[DNT] Let Go"] = {
1253674,
},
["Tortura mental masiva"] = {
1253677,
},
["Diario de Estelagrís"] = {
1253678,
},
["Void Add Spawn"] = {
1253679,
},
["[DNT] AADC Spell Override Aura"] = {
1253682,
},
["Protección de rechazahechizos"] = {
1253683,
1253686,
1278049,
1284466,
},
["Añadir estandarte fungárico"] = {
1253684,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Banner02.m2"] = {
1253685,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel_Fel_01.m2"] = {
1253687,
},
["[DNT] Block"] = {
1253689,
1253841,
},
["[DNT] Sword"] = {
1253692,
},
["[DNT] 1 Hit"] = {
1253699,
},
["[DNT] Attack Aura Override"] = {
1253702,
},
["Enlace neural"] = {
1253705,
1253707,
1253709,
1253710,
1253773,
1271429,
1280215,
},
["Añadir estante de muro cubierto por un pellejo"] = {
1253706,
},
["[DNT] Talking Head: Scenario C2 S1"] = {
1253708,
},
["Añadir candelabro con colmillos"] = {
1253713,
},
["Añadir aplique con colmillos"] = {
1253714,
},
["Añadir alfombra de pelambre de lobo"] = {
1253715,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table01.m2"] = {
1253716,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01.m2"] = {
1253717,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02.m2"] = {
1253718,
},
["Añadir saco fungárico"] = {
1253719,
},
["Añadir candelabro élfico elegante"] = {
1253720,
},
["Añadir candelabro dorado de Lunargenta"] = {
1253721,
},
["Punición superior"] = {
1253724,
1253725,
},
["[DNT] Shrink Portal"] = {
1253727,
},
["[DNT] Lysikas Stealth"] = {
1253728,
},
["Piedad de Rasganoche"] = {
1253729,
},
["[DNT] Housing - Tutorials - Send Goodbye Ping"] = {
1253731,
},
["Tormenta lunar"] = {
1253732,
1253733,
1253734,
},
["[DNT] Ping My Steward Guardian"] = {
1253735,
},
["Triturar carne"] = {
1253739,
},
["[DNT] Force React - All Friendly"] = {
1253742,
},
["Vulnerabilidad de falla"] = {
1253744,
},
["Ha aprendido una facultad de artefacto"] = {
1253747,
},
["Mirada estelar"] = {
1253750,
1253751,
},
["Unirse a la batalla"] = {
1253752,
},
["[DNT] Roll"] = {
1253758,
},
["Coger concentrador de líneas Ley"] = {
1253762,
},
["Ruptura Cósmica"] = {
1253764,
},
["Permitir combate en vehículo"] = {
1253766,
},
["Reparar conducto de líneas Ley"] = {
1253768,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 11: Interact, Untripped (Hufton)"] = {
1253776,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 11: Interact, Tripped (Hufton)"] = {
1253777,
},
["[DNT] Tutorial Q02 - Teleport NOT Available"] = {
1253778,
},
["[DNT] Training Dummy - Update Interactions"] = {
1253787,
1253791,
1253792,
1253814,
},
["Rugido hendiente"] = {
1253799,
1253982,
},
["Bulbiluz"] = {
1253801,
1253865,
},
["[DNT] Arcane Charge Pickup - Summoned"] = {
1253802,
},
["[DNT] Summon Arcane Charge - Missile"] = {
1253806,
},
["[DNT] Summon Arcane Charge"] = {
1253808,
},
["[DNT] Summon Arcane Charge - Multi"] = {
1253810,
},
["Gafas de técnico de líneas Ley"] = {
1253816,
1269720,
1277790,
},
["Enfoque de otro mundo"] = {
1253817,
},
["Cosméticos de Estrella oscura"] = {
1253818,
},
["Realinear líneas Ley"] = {
1253819,
},
["Exit Visual [DNT]"] = {
1253821,
},
["Añadir diván alado sin'dorei"] = {
1253829,
},
["No puedo fallar y no fallaré"] = {
1253830,
},
["Armamentos santificados"] = {
1253831,
1253836,
},
["[DNT] Block Stun"] = {
1253837,
1253849,
},
["Garfas Arcanas"] = {
1253846,
},
["Dispersión brillante"] = {
1253848,
1253855,
1253864,
1253886,
1253890,
1253910,
1255503,
1282790,
},
["Cadáver en flor"] = {
1253850,
},
["Teleport Impact [DNT]"] = {
1253853,
},
["[DNT] Ranged Attack"] = {
1253858,
},
["[DNT]Window Beam"] = {
1253861,
},
["Grito de putrefacción mental"] = {
1253863,
1253872,
},
["[DNT] Maintain Range"] = {
1253866,
},
["Lanza celestial"] = {
1253878,
1263970,
1266620,
1267049,
1286577,
},
["[DNT] Ping Area"] = {
1253885,
1272322,
},
["Acondicionamiento"] = {
1253887,
},
["Vigilia de explorador"] = {
1253892,
1286400,
},
["Consumidor de energía"] = {
1253893,
},
["Añadir macetero de madera"] = {
1253894,
},
["Añadir jardinera de madera"] = {
1253895,
},
["Añadir cerca del Punto de la Fundadora"] = {
1253896,
},
["Añadir cerca del Punto de la Fundadora larga"] = {
1253897,
},
["Añadir carretilla del Ventajo"] = {
1253898,
},
["Salva de estrellas del Vacío"] = {
1253900,
1253901,
1253904,
},
["Sit [DNT]"] = {
1253912,
},
["Gujas celestiales"] = {
1253915,
1253984,
1254076,
1254077,
},
["Gloria del imperador"] = {
1253917,
1253918,
1265487,
1265490,
1266255,
1270853,
},
["[DNT] Dunk Charge - Complete"] = {
1253920,
},
["[DNT] Dunk Charge - Transform Cover"] = {
1253921,
},
["Añadir banco de Forjaz ornamental"] = {
1253922,
},
["Alapétalo brillante"] = {
1253924,
},
["[DNT] Stabilizer Beam - Area Trigger"] = {
1253925,
},
["Alapétalo vibrante"] = {
1253927,
},
["Planeaesporas cerúleo"] = {
1253929,
},
["¡Pero me niego!"] = {
1253930,
},
["Sin completar"] = {
1253935,
},
["Planeaesporas rubicundo"] = {
1253938,
},
["Disparos de mangosta"] = {
1253945,
},
["Channel: Arcane Hands [DNT]"] = {
1253948,
},
["12.0.5 Event - Prop Hunt - Prop - Pick up Furniture (Drop)"] = {
1253949,
},
["Desgarramiento abrasador"] = {
1253950,
1253953,
1255208,
1255335,
1255348,
1257701,
1257721,
1257722,
1257736,
1257745,
1278803,
1278866,
1278878,
},
["Transición de fase P1 -> P2"] = {
1253952,
},
["Fauces de tamaño yak"] = {
1253957,
},
["Arcane Hands [DNT]"] = {
1253963,
},
["Marca de cicatriz de Luz"] = {
1253965,
},
["Vuelo del Vacío"] = {
1253970,
1255764,
1255766,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 10: Interact, Untripped (Hufton)"] = {
1253971,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 10: Interact, Tripped (Hufton)"] = {
1253972,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 12: Interact, Untripped (Hufton)"] = {
1253975,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 12: Interact, Tripped (Hufton)"] = {
1253976,
},
["Disparo de ráfaga de viento"] = {
1253978,
1253979,
1253986,
1253990,
1282966,
},
["[DNT] Bomb"] = {
1253983,
1253993,
1253997,
},
["Patada de makaku"] = {
1253988,
},
["Gritos de los caídos"] = {
1253996,
1254175,
1254200,
1259729,
1259731,
1259733,
},
["Lanzar al vacío"] = {
1253998,
},
["Sufrimiento eterno"] = {
1254010,
1254016,
1254025,
1254043,
},
["¡Explosión platanera!"] = {
1254013,
1254050,
},
["Alas del Vacío"] = {
1254020,
1270742,
},
["Flema de sangre"] = {
1254023,
},
["No hay tiempo para detenerse"] = {
1254034,
},
["Persecución de depredador"] = {
1254035,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Trampa platanera"] = {
1254052,
},
["[DNT] Override Name: Kalgorg"] = {
1254055,
},
["Lanzamiento de barro"] = {
1254058,
1254060,
1254062,
1254063,
1254067,
},
["Heredero del Cielo de Medianoche"] = {
1254061,
},
["Charco de barro"] = {
1254064,
},
["[DNT] Summoning Boss"] = {
1254070,
1254075,
1254082,
1254085,
1254095,
1254097,
},
["[DNT] Pistol Visual"] = {
1254071,
},
["Trucos del éter"] = {
1254074,
1254078,
},
["Proyección fracturada"] = {
1254081,
1254086,
},
["Fisura sombría"] = {
1254088,
1254299,
},
["Armonizado con lo abisal"] = {
1254092,
},
["Laceración del Vacío"] = {
1254093,
},
["Confiscar esencia"] = {
1254096,
1257268,
1284797,
},
["Añadir barril de Boralus"] = {
1254099,
},
["Añadir estantería de los Sabiomar"] = {
1254100,
},
["Añadir escritorio de madera cubierto"] = {
1254101,
},
["Añadir escritorio de madera recia"] = {
1254102,
},
["Añadir saco abierto de granos de kafa tostados"] = {
1254104,
1262468,
},
["Añadir saco cerrado de granos de kafa tostados"] = {
1254105,
},
["Añadir cafetera expreso de Dalaran"] = {
1254106,
},
["Añadir jarra trol purificada"] = {
1254107,
},
["Añadir matraz de cuerno Amani"] = {
1254108,
},
["Añadir taza de cuerno Amani"] = {
1254109,
},
["Añadir pérgola fúngica"] = {
1254110,
},
["Baliza de fase forjada por la Luz"] = {
1254117,
1254118,
},
["Colapso de singularidad"] = {
1254159,
1254410,
1254411,
},
["Dentelladitas"] = {
1254162,
},
["Dagas umbrías"] = {
1254163,
},
["Proliferación fracturada"] = {
1254169,
},
["[DNT] Fish"] = {
1254171,
},
["12.0 Delves - TwilightsBlade02 - V02 - Intro Enemy: Reset (Hufton)"] = {
1254190,
},
["Forcejeo de las Sombras"] = {
1254191,
1254204,
},
["Saul el Resbaladizo"] = {
1254201,
},
["Retirada estable"] = {
1254202,
},
["Maya Pescadora"] = {
1254207,
},
["Keith Palito de Pescado"] = {
1254208,
},
["[DNT] Scale +50%"] = {
1254209,
},
["Tejetierras"] = {
1254210,
},
["Eva Festiva"] = {
1254212,
},
["Bob abrigadito"] = {
1254213,
},
["[DNT] Give Me Swirly Ball"] = {
1254218,
},
["[DNT] Void Rift Decal"] = {
1254226,
},
["Desmaterialización errática"] = {
1254239,
},
["Ráfaga de vinculación"] = {
1254240,
1254241,
},
["Saltar sobre objetivo"] = {
1254242,
},
["Retroceso del Vacío"] = {
1254248,
1255700,
},
["[DNT] Area Trigger Cosmetic"] = {
1254249,
1292649,
},
["Lágrimas de L'ura"] = {
1254250,
1254257,
1254258,
1254259,
1254262,
},
["Void Portal Summon: Void Being [DNT]"] = {
1254260,
},
["Dardo del Vacío"] = {
1254261,
},
["Dagas de toque mortal"] = {
1254265,
},
["Colisión estelar"] = {
1254291,
1254292,
1254293,
1254297,
},
["Haz de cenizas"] = {
1254307,
1254310,
},
["Cosmetic - Fireball Always misses current Target"] = {
1254313,
},
["Read Scroll [DNT]"] = {
1254317,
},
["[DNT] Seal"] = {
1254319,
},
["[DNT] Seal!!"] = {
1254334,
},
["Aprender Evadir"] = {
1254335,
},
["Traición del éter"] = {
1254337,
1254340,
1254351,
1254352,
1254434,
1254445,
},
["Cristal de corazón vil inestable"] = {
1254339,
1255200,
1266821,
},
["Energía proyectada"] = {
1254343,
},
["[DNT] Victory!"] = {
1254349,
1254357,
1254371,
1254374,
1254936,
},
["(PH LEGION REMIX MOUNT)"] = {
1254363,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Grab More"] = {
1254366,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Drop"] = {
1254367,
},
["Propulsión umbría"] = {
1254370,
},
["Sapotata embrujado"] = {
1254376,
},
["Recortar"] = {
1254380,
},
["Compañero de celador volantón"] = {
1254381,
},
["Diluvio cósmico"] = {
1254387,
1254388,
1254389,
},
["[DNT] Summon Shade"] = {
1254390,
1254391,
},
["Lodo cósmico"] = {
1254392,
},
["[DNT]Inactive Book"] = {
1254393,
},
["Huevo de sapotata"] = {
1254394,
},
["Lanzamiento de sapotata"] = {
1254399,
},
["Senda de los Brisaveloz"] = {
1254400,
},
["Interrupt [DNT]"] = {
1254402,
},
["Periodic [DNT]"] = {
1254404,
},
["Talking [DNT]"] = {
1254405,
},
["Masas inquietas"] = {
1254441,
},
["12.0.5 Event - Prop Hunt - Furniture - Walking"] = {
1254454,
},
["Arrasamiento lacravacua"] = {
1254455,
1254456,
1254457,
1254561,
1254583,
1254769,
1286394,
1286397,
},
["[DNT] Boo!"] = {
1254458,
1254459,
1254467,
1254468,
1254469,
1254485,
1254501,
1254502,
1254503,
1254922,
1254923,
},
["[DNT] Kids Keep Talking 01"] = {
1254470,
},
["[DNT] Kids Keep Talking 02"] = {
1254471,
},
["[DNT] Kids Keep Laughing"] = {
1254472,
},
["[DNT] Kid Done Laughing"] = {
1254473,
},
["[DNT] Kid Done Talking 02"] = {
1254474,
},
["[DNT] Kid Done Talking 01"] = {
1254476,
},
["[DNT] Delay While Moving - 1 sec"] = {
1254481,
},
["[DNT] Done Delaying"] = {
1254482,
},
["[DNT] Random Delay Dummy Aura 1-3 Seconds"] = {
1254483,
},
["[DNT]Animate Codex"] = {
1254493,
},
["[DNT] Fragile Supplies"] = {
1254511,
},
["Guardián de las líneas temporales"] = {
1254513,
},
["Gelatina fusionada"] = {
1254514,
},
["Prop Hunt - Get Furniture - Tombstone"] = {
1254515,
},
["Marcar superviviente"] = {
1254519,
},
["Protección gelatinosa"] = {
1254520,
},
["[DNT] Destroy Explosion"] = {
1254522,
},
["¡Sobrecarga Arcana!"] = {
1254525,
},
["Debug Test"] = {
1254530,
},
["[DNT] Ping Arcane Charge Summon"] = {
1254535,
},
["[DNT]Bookcase Sparkle"] = {
1254536,
},
["[DNT]Book Missile"] = {
1254542,
1254544,
1254554,
},
["[DNT]Summon Arcane Tome"] = {
1254543,
},
["[DNT] Summon Arcane Charge on Death"] = {
1254547,
},
["Senda de deterioro oscuro"] = {
1254551,
},
["Senda de añublo implacable"] = {
1254555,
},
["Senda de la cumbre más alta"] = {
1254557,
},
["Senda de las cavernosas profundidades"] = {
1254559,
},
["Senda del núcleo fracturado"] = {
1254563,
},
["Chirrido temible"] = {
1254566,
1254569,
},
["[DNT] Spawn Drust Native Female"] = {
1254568,
},
["Senda del magisterio abnegado"] = {
1254572,
},
["[DNT]RP Fighting"] = {
1254587,
},
["Aparición de cristal"] = {
1254592,
},
["[DNT] Mysterious Iridescence - Contagion Checker"] = {
1254593,
},
["Liberación de energía"] = {
1254595,
},
["[DNT] Outro"] = {
1254597,
1261353,
1261406,
1261408,
1269083,
1269115,
},
["Añadir silla tapizada de almirantazgo"] = {
1254602,
},
["Añadir cerca de Boralus"] = {
1254603,
},
["Añadir poste de cerca de Boralus"] = {
1254604,
},
["Añadir cajón de transporte de los Valiente"] = {
1254605,
},
["Añadir mesa de Cascohogar pequeña"] = {
1254606,
},
["Añadir mesa de Cascohogar grande"] = {
1254607,
},
["Añadir candelabro de almirante"] = {
1254608,
},
["Añadir cómoda de Cascohogar"] = {
1254609,
},
["Añadir estantería de casco de proa"] = {
1254610,
},
["Añadir gallinero de Brennadam"] = {
1254611,
},
["Añadir farol de cobre de almirantazgo"] = {
1254612,
},
["Añadir picadora de Brennadam"] = {
1254613,
},
["Añadir bomba de agua de Canto Tormenta"] = {
1254614,
},
["Añadir estufa de Canto Tormenta"] = {
1254615,
},
["Añadir emblema de Tiragarde"] = {
1254616,
},
["Añadir estante de Boralus"] = {
1254617,
},
["Añadir estantes dobles de los Sabiomar"] = {
1254618,
},
["Añadir cama de almirante"] = {
1254619,
},
["Añadir silla de Cascohogar"] = {
1254620,
},
["Añadir candelabro bajo de almirante"] = {
1254621,
},
["Mirada vigilante"] = {
1254622,
},
["Añadir tienda de mercado de Boralus verde"] = {
1254623,
},
["Bendición radiante"] = {
1254624,
},
["Añadir antorcha enmarcada del Punto de la Fundadora"] = {
1254625,
},
["Añadir cerca del Punto de la Fundadora vieja y larga"] = {
1254626,
},
["Añadir cerca del Punto de la Fundadora vieja"] = {
1254627,
},
["Añadir poste de cerca del Punto de la Fundadora"] = {
1254628,
},
["Añadir poste de cerca del Punto de la Fundadora vieja"] = {
1254629,
},
["Añadir rueda hidráulica del Punto de la Fundadora"] = {
1254630,
},
["Botín de cazatesoros"] = {
1254631,
1293799,
},
["Añadir cerca del Punto de la Fundadora rota"] = {
1254632,
},
["Añadir cerca del Punto de la Fundadora rota y vieja"] = {
1254633,
},
["Disenchant [DNT]"] = {
1254634,
},
["Marea negra"] = {
1254635,
1263253,
1263255,
1263256,
1285719,
1287074,
},
["Añadir silla acolchada"] = {
1254636,
},
["Encendedor de núcleo solar"] = {
1254638,
1257988,
1257989,
},
["Añadir cuenco fúngico de jardín exuberante"] = {
1254639,
},
["Prisma de llamarada solar"] = {
1254640,
1255504,
},
["Glóbulo putrefacto"] = {
1254641,
1257925,
1257969,
},
["Fuente atronadora"] = {
1254642,
1254644,
},
["Desobediencia despertada"] = {
1254651,
},
["[DNT] Lost Balloon pt. 1"] = {
1254664,
},
["[DNT] Lost Balloon pt. 2 - Maintain Summon"] = {
1254665,
},
["Chakram con rebote"] = {
1254666,
},
["[DNT] Lost Balloon pt. 3"] = {
1254667,
},
["[DNT] Lost Balloon pt. 4 - Returned Balloon"] = {
1254668,
},
["Garfa ígnea"] = {
1254671,
1254672,
},
["Aurora llameante"] = {
1254673,
},
["[DNT] Lost Balloon pt. 5 - Balloon Pickup Trigger"] = {
1254674,
},
["[DNT] Lost Balloon pt. 6 - Balloon Invisibility Aura"] = {
1254675,
},
["Garras de viento"] = {
1254676,
1254677,
},
["Viento colérico"] = {
1254678,
1254679,
},
["[DNT] Lost Balloon pt. 7 - Cosmetic NPC Summon"] = {
1254680,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [20]"] = {
1254681,
},
["Sonmistral"] = {
1254682,
1254683,
1254684,
1254685,
},
["[DNT] Brain Channel - Applaud Anim - 3 sec"] = {
1254692,
},
["[DNT] Summon Invasive Roots"] = {
1254693,
},
["Arreglar mecanotanque"] = {
1254695,
},
["[DNT] Launch Quest - HWT"] = {
1254696,
},
["[DNT] Oil Spill Cooldown"] = {
1254698,
},
["Elixir de evasión"] = {
1254699,
1254700,
1261065,
},
["[DNT] Suspicious Rock"] = {
1254701,
},
["[DNT] Ping Rock"] = {
1254702,
},
["[DNT] Highlight Spectral Sight"] = {
1254703,
},
["[DNT] Summon Bonus Power"] = {
1254705,
1254765,
1254920,
1254930,
},
["Fervor de medianoche"] = {
1254711,
1254712,
},
["Nightborne Seamless Transfer Screen Effect (DNT)"] = {
1254713,
},
["Lluvia rejuvenecedora"] = {
1254714,
},
["Baluarte del crepúsculo"] = {
1254715,
1254718,
},
["[DNT] Dirt Cosmetic"] = {
1254717,
1254753,
},
["Velo anochecedor"] = {
1254722,
1254929,
},
["[DNT] Quest Complete, Push Quest"] = {
1254723,
},
["Devoción del crepúsculo"] = {
1254724,
1254891,
},
["Ojo de la revelación"] = {
1254731,
1254733,
1254751,
1254754,
1254755,
},
["Beber de jarra"] = {
1254732,
},
["[DNT] Kill Credit - Item Purchased"] = {
1254734,
},
["[DNT] Q03 - Quest Abandon"] = {
1254736,
},
["[DNT] Lockbox Destroyed"] = {
1254737,
},
["[TEST] Mysterious Opalescent Iridescence"] = {
1254749,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Enter Scenario Only"] = {
1254759,
},
["Golpe paranoico"] = {
1254760,
},
["Salva de proyectiles de tiempo"] = {
1254761,
1255423,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide And Seek Only"] = {
1254764,
},
["[DNT] Stealth"] = {
1254773,
},
["Fragmento de llave de arca"] = {
1254774,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler: Spawn Spell"] = {
1254776,
},
["Fregar el suelo (con esponja + burbujas) (Haranir)"] = {
1254778,
},
["[DNT] Arcane Blistercreep Cosmetic"] = {
1254781,
},
["Carga con garras"] = {
1254816,
},
["Descarga encadenadora"] = {
1254817,
},
["TEST - Material Orb"] = {
1254821,
},
["Oyente de brillo corazón"] = {
1254822,
},
["Desmantelando"] = {
1254825,
},
["12.0.5 Event - Prop Hunt - Prop - Hiding (invis to non hiders)"] = {
1254831,
},
["[TEST] Mysterious Opalescent Aura"] = {
1254835,
},
["Teletransporte a: Aguja Brisaveloz"] = {
1254840,
},
["Canción interminable"] = {
1254841,
1254843,
1255203,
1255204,
},
["[DNT] Storm LT Cosmetic Spawning"] = {
1254842,
1254845,
},
["Añadir pozo de Canto Tormenta de cobre"] = {
1254844,
},
["Añadir arqueta de Tiragarde"] = {
1254846,
},
["Añadir mantón verde de los Valiente"] = {
1254847,
},
["Añadir aplique de los Sabiomar de cobre"] = {
1254848,
},
["Sorpresa de suministros de expedición científica k'areshi"] = {
1254850,
},
["Añadir cortinas de cuero con nudo a la derecha"] = {
1254852,
},
["Establecer mapa de piedra angular: Aguja Brisaveloz"] = {
1254855,
},
["Nova devoradora"] = {
1254856,
},
["Añadir puerta principal del Punto de la Fundadora"] = {
1254859,
},
["Elección de zona realizada"] = {
1254861,
},
["Elección de zona reiniciada"] = {
1254863,
},
["Portal Astral"] = {
1254872,
1254873,
},
["[DNT]Deathless Chest Interaction Aura"] = {
1254875,
},
["[DNT]Cancel Deathless Chest Aura"] = {
1254876,
},
["Excedente de investigación"] = {
1254877,
1254878,
1254879,
1254880,
},
["[DNT] Riding Yak Pack Aura"] = {
1254881,
},
["Vientos estivales cálidos"] = {
1254882,
1254961,
1256928,
1256929,
1256930,
1256932,
},
["Portagallinas"] = {
1254883,
},
["[DNT] Riding Yak - Summon"] = {
1254885,
},
["Tajo crepuscular"] = {
1254886,
1255244,
1255245,
},
["[DNT] Riding Yak - Maintain Summons"] = {
1254887,
1287215,
},
["[DNT] Grab Hen"] = {
1254888,
},
["Poderío del crepúsculo"] = {
1254889,
1254890,
},
["[DNT] Hen Hop On"] = {
1254893,
},
["[DNT] Boss Temp Invis"] = {
1254895,
},
["[DNT] Riding Yak - Aura Removals"] = {
1254901,
},
["Viscoso"] = {
1254907,
1266464,
},
["Contador de gallinas"] = {
1254911,
},
["[DNT] Remove Hen Driver Buff Stack"] = {
1254912,
},
["Añadir cuadro \"El alto exarca\""] = {
1254913,
},
["Añadir cuadro \"La forestal del Vacío\""] = {
1254914,
},
["Añadir cuadro \"La Presagista\""] = {
1254915,
},
["Añadir cuadro \"El Redentor\""] = {
1254916,
},
["[dnt] Crystalline Vessel visuals"] = {
1254917,
},
["[DNT] Riding Hen Anim Replacement"] = {
1254919,
},
["[DNT] Riding Yak - Override"] = {
1254921,
},
["[DNT] Remove Hen Holder"] = {
1254924,
},
["Es un taumaturgo"] = {
1254931,
},
["Llamada totémica"] = {
1254933,
1254934,
1254948,
},
["[DNT] Ping Nomi"] = {
1254939,
},
["[dnt] Cast Ritual Override Aura"] = {
1254943,
},
["[DNT] Deposit Candy"] = {
1254946,
},
["Lanzando magia de ritual"] = {
1254947,
1255180,
},
["Comenzar ritual"] = {
1254949,
},
["[DNT] Salute"] = {
1254950,
},
["12.0 Delves - TwilightsBlade02 - V03 - Bound Loa: Xray Vision (Hufton)"] = {
1254952,
},
["Incinerar raíces"] = {
1254955,
},
["Tiro diestro llameante"] = {
1254956,
},
["[DNT] Berry Cluster"] = {
1254958,
},
["Ponerse al día"] = {
1254960,
},
["Recogida de baya"] = {
1254962,
},
["[DNT] Splat Spill"] = {
1255148,
},
["Cosmetic - SitMedium and Talk Breakable [DNT]"] = {
1255149,
},
["[DNT] Berry Splat Spill"] = {
1255150,
},
["[DNT] Trapped Aura"] = {
1255151,
},
["Rayo malicioso"] = {
1255152,
1261439,
1278899,
},
["Salir del resumen"] = {
1255153,
},
["Salir de Ponerse al día"] = {
1255154,
1255155,
1271820,
},
["Vertical Beam Cosmetic"] = {
1255157,
},
["Saciado por el Vacío"] = {
1255158,
},
["Prototipo de pantera mecánica Mk. 0"] = {
1255159,
},
["Fuente de penumbras"] = {
1255161,
1255167,
1255172,
1255444,
},
["Orb Visual [DNT]"] = {
1255162,
},
["Orb Transform [DNT]"] = {
1255163,
1255188,
1255189,
1255190,
1255191,
},
["Giro temporal"] = {
1255166,
},
["Disparo de dispersión explosivo"] = {
1255170,
1255171,
1255174,
},
["Prototipo de pantera de acero Mk. 0"] = {
1255179,
},
["Murciélago colgante"] = {
1255182,
},
["[dnt] Fettered Domanaar Dies"] = {
1255185,
},
["Marcha de Bellamy"] = {
1255193,
},
["Texto robado"] = {
1255197,
},
["Succionar maná"] = {
1255199,
1255209,
},
["Atraer dracohalcón"] = {
1255202,
1255206,
},
["Añadir cofre de almacenamiento demoníaco"] = {
1255212,
},
["Añadir campana marinera de Boralus"] = {
1255213,
},
["Añadir alfombra enmarcada de Dornogal"] = {
1255214,
},
["Añadir encimera de Piedraluz"] = {
1255215,
},
["Añadir sillón reclinable de los Manantiales del Peñascal"] = {
1255216,
},
["Añadir tina de los Manantiales del Peñascal"] = {
1255217,
},
["Tempestad de obsidiana"] = {
1255218,
},
["Montón de textos robados"] = {
1255219,
1255220,
},
["Housing Decor Placeholder"] = {
1255221,
},
["[DNT] Winter Veil Power Up"] = {
1255232,
1256135,
1262135,
},
["[DNT] Immune to Charging Thornmaw"] = {
1255233,
},
["Impacto de baya"] = {
1255234,
},
["[DNT] On Jump Passenger Aura"] = {
1255236,
1277951,
},
["Dracohalcón de invocallamas"] = {
1255237,
1255239,
},
["[DNT] Bee Hive"] = {
1255238,
},
["Draco abisal de chispa estelar"] = {
1255246,
},
["Teletransporte a: Cavernas de Maisara"] = {
1255247,
},
["Establecer mapa de piedra angular: Cavernas de Maisara"] = {
1255252,
},
["[DNT] Remove On Jump Auras"] = {
1255263,
},
["Destructor de estirpe vil rencorvil"] = {
1255264,
},
["Recogiendo bayas"] = {
1255266,
},
["Llamas incendiarias"] = {
1255267,
},
["Aojado"] = {
1255268,
},
["Catch Up - Return (DNT)"] = {
1255272,
1255273,
},
["[DNT] 1 Hen"] = {
1255274,
},
["[DNT] 2 Hen"] = {
1255275,
},
["[DNT] 3 Hen"] = {
1255276,
},
["Esencia vinculada a Aln"] = {
1255277,
1255460,
},
["Maraña de vides dinámicas"] = {
1255278,
1255296,
1255333,
1255357,
1255367,
},
["Conversación de primera ancla"] = {
1255280,
1255281,
1255282,
},
["Cicatriz radiante"] = {
1255310,
1255389,
1257746,
1277597,
},
["Bayabraza de río"] = {
1255331,
},
["Regalo de la flor"] = {
1255332,
},
["atormentado"] = {
1255334,
},
["[DNT] - Destroy Items"] = {
1255342,
},
["[DNT]Arakkoa Chakram Weapon Aura"] = {
1255355,
},
["AI Brain - Generic - Spell Visual: Submerge w/ Delay (Hufton)"] = {
1255356,
1286856,
},
["[DNT] Trap Disarmed"] = {
1255364,
},
["Establecer mapa de piedra angular: Foso de Saron"] = {
1255365,
},
["Teletransporte a: Foso de Saron"] = {
1255366,
},
["Grisgrís transportados"] = {
1255369,
1255670,
},
["{DNT} Teleport to Anduin"] = {
1255381,
},
["Atadura del Vacío"] = {
1255390,
1269545,
},
["Teletransporte a: Punto de Nexo: Xenas"] = {
1255391,
},
["12.0.5 Event - Prop Hunt - Furniture - In Scenario"] = {
1255395,
},
["Establecer mapa de piedra angular: Punto de Nexo: Xenas"] = {
1255396,
},
["Inmunidad al control"] = {
1255397,
},
["Soltar grisgrís"] = {
1255398,
1255400,
1255401,
1255405,
1255406,
1255407,
1255409,
},
["[DNT]On Enter Charge"] = {
1255404,
1255408,
},
["Ponche abrutado de sanación de camorrista"] = {
1255411,
},
["[DNT] Mecha Chicken Boost"] = {
1255412,
},
["12.0.5 Event - Prop Hunt - Furniture - NOT Walking"] = {
1255422,
},
["Establecer mapa de piedra angular: Bancal del Magister"] = {
1255430,
},
["Murciélago rencorvil de asesino"] = {
1255431,
},
["Tónico de lucha de fuerza de camorrista"] = {
1255432,
},
["Teletransporte a: Bancal del Magister"] = {
1255433,
},
["Invocar vehículo de balista"] = {
1255435,
},
["Tónico de lucha de agilidad de camorrista"] = {
1255439,
},
["Tónico de lucha de intelecto de camorrista"] = {
1255440,
},
["Añadir antorcha de pie del Punto de la Fundadora"] = {
1255442,
},
["Añadir maceta con franjas del Ventajo"] = {
1255443,
},
["Añadir trono grabado terráneo"] = {
1255445,
},
["Añadir banco del Foldefrey"] = {
1255446,
},
["Añadir estantería de Dornogal"] = {
1255447,
},
["Añadir plataforma de descanso de Villatrueno"] = {
1255448,
},
["Forma de alarrencor de druida vil"] = {
1255451,
},
["Martillo fervoroso"] = {
1255452,
},
["Oscuridad aviesa"] = {
1255454,
1255455,
1255457,
},
["Lobohalcón rencorvil"] = {
1255456,
},
["Disco rencorvil de archimago"] = {
1255463,
},
["[DNT]Spawn anim"] = {
1255464,
},
["Justicia inminente"] = {
1255466,
1255468,
1255469,
},
["Compañero de gran maestro rencorvil"] = {
1255467,
},
["Destrero de los altos señores rencorvil"] = {
1255471,
},
["Buscador rencorvil de los sumos sacerdotes"] = {
1255475,
},
["Presagio rencorvil de los Hojas de las Sombras"] = {
1255477,
},
["Tempestad rencorvil de los clarividentes"] = {
1255478,
},
["Corcel nefasto de los Señores abisales rencorvil"] = {
1255480,
},
["Vermis de guerra rencorvil"] = {
1255482,
},
["Reunión de bandada"] = {
1255483,
1255668,
1255832,
1255833,
1255835,
1255836,
1255837,
},
["Summon Voidwalkers [DNT]"] = {
1255486,
1255487,
1255488,
},
["Añadir farol inclinado"] = {
1255490,
},
["Añadir asiento del Foldefrey"] = {
1255491,
},
["Añadir mesa del Foldefrey"] = {
1255492,
},
["Añadir blandón de Dornogal"] = {
1255493,
},
["Añadir farol colgante de Dornogal"] = {
1255494,
},
["Añadir aplique colgante de Dornogal"] = {
1255495,
},
["Añadir poste de luz de centinela de la Vía del Núcleo"] = {
1255496,
},
["Rodador de nieve"] = {
1255498,
},
["Kill Credit and Cancel Scene [DNT]"] = {
1255502,
},
["Amenaza abrumadora"] = {
1255527,
1255528,
},
["[DNT] Jewelry Equipped"] = {
1255532,
},
["[DNT] Horde - Kun Lai - Climbing Gear"] = {
1255534,
},
["Encantamiento sin terminar de estudiante"] = {
1255535,
1255542,
1255545,
},
["[DNT] Horde - Kun Lai - Collectable Items"] = {
1255536,
},
["[DNT] Horde - Kun Lai - Starter Handhold"] = {
1255537,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Roar & Cower (Hufton)"] = {
1255538,
},
["[DNT] Alliance - Kun Lai - Climbing Gear"] = {
1255539,
},
["[DNT] Alliance - Kun Lai - Collectable Items"] = {
1255540,
},
["[DNT] Alliance - Kun Lai - Starter Handhold"] = {
1255541,
},
["Proyección de llamas"] = {
1255547,
},
["[DNT] PDE Reset"] = {
1255548,
},
["Cuaderno de hechizos garabateados"] = {
1255549,
1255551,
1255552,
},
["Texto antiguo copiado."] = {
1255553,
1255554,
1255589,
1255590,
},
["[DNT] Thornmaw Path Marker"] = {
1255555,
},
["Es un déspota"] = {
1255559,
},
["Caminando sobre el agua"] = {
1255560,
},
["Tormenta de cruzado"] = {
1255567,
},
["Intermedio 1"] = {
1255568,
1255571,
},
["Intermedio 2"] = {
1255572,
1255573,
},
["Intermedio 3"] = {
1255574,
1255575,
},
["Vacío rechinador"] = {
1255579,
1255680,
1255683,
},
["Expiación de la noche"] = {
1255580,
1255581,
1255582,
1255583,
1320932,
},
["Anulleus"] = {
1255592,
1255593,
},
["Tromba umbría"] = {
1255594,
1255624,
},
["Experimento de alquimia de estudiante"] = {
1255596,
1255597,
1255598,
},
["Aurora radiante"] = {
1255622,
1255623,
1255627,
},
["Residuo espectral"] = {
1255629,
},
["Sabiduría infinita de Moratari"] = {
1255630,
},
["[DNT] Cosmetic - Diver Suit"] = {
1255631,
},
["[DNT] Summon Domanaar Brute"] = {
1255664,
},
["Cosmetic - Void Teleport Away [DNT]"] = {
1255667,
},
["Paso espinoso"] = {
1255669,
1255673,
1255674,
1255675,
1255676,
1255748,
1318772,
},
["Portal de previsualización de la marcha infinita"] = {
1255679,
1285065,
1285069,
},
["12.0 Delves - DevouringHost - Voidwhisperer: Submerge (Hufton)"] = {
1255682,
},
["Protocolo de violencia"] = {
1255685,
},
["[DNT] Voidlust - Guarantee next kill"] = {
1255686,
},
["Protocolo de sustento"] = {
1255687,
},
["Protocolo de depredación"] = {
1255688,
},
["[DNT] Massive Smash"] = {
1255689,
},
["Agitación cristalina"] = {
1255690,
1255693,
1255695,
1255698,
},
["[DNT] Health Aura - Set to X"] = {
1255694,
},
["Catch Up - TWW - Abandon Wrapper 3 (DNT)"] = {
1255696,
},
["Potenciar orbe del Vacío"] = {
1255697,
1255908,
1255909,
1257210,
1257211,
1257213,
},
["Baluarte inclinado"] = {
1255702,
1271432,
},
["Llamar a babosa"] = {
1255703,
1255705,
},
["Añadir estante de muro de cadena terránea"] = {
1255714,
},
["Añadir tienda de almacenamiento de la Avanzada del Descenso"] = {
1255715,
},
["Añadir cerca algariana"] = {
1255716,
},
["Añadir poste de cerca algariano"] = {
1255717,
},
["Añadir fuente del Foldefrey"] = {
1255718,
},
["Añadir contenedores de mercado de las Tierras de la Forja"] = {
1255719,
},
["Añadir cajón de almacenamiento terráneo"] = {
1255720,
},
["Añadir cofre de almacenamiento del lagar"] = {
1255721,
},
["Añadir diana de contendiente terráneo"] = {
1255722,
},
["Añadir réplica de cápsula de estasis de máquina del despertar"] = {
1255723,
},
["Añadir barrica grande de Gundargaz"] = {
1255724,
},
["Añadir barril de almacenamiento del lagar"] = {
1255725,
},
["Añadir rosas gilneanas secas"] = {
1255726,
},
["Añadir parra de escalada de Hyjal"] = {
1255727,
1262464,
},
["Añadir pergamino de ritual Zandalari antiguo"] = {
1255728,
1262465,
},
["Añadir fragmento de pilón"] = {
1255729,
1262472,
},
["Añadir lámpara de filigrana lunar inactiva"] = {
1255730,
},
["Añadir ancla ornamental de la casa Valiente"] = {
1255731,
1262476,
},
["Añadir cama con dosel élfica elegante"] = {
1255732,
},
["Añadir cofre élfico con gemas"] = {
1255733,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01_Unlit.m2"] = {
1255734,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02_Unlit.m2"] = {
1255735,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Special_TargetDummy01.m2"] = {
1255736,
},
["Radiancia abrasadora"] = {
1255738,
1255739,
1258599,
1258603,
1258606,
1273071,
1273072,
1273073,
1276639,
1278092,
},
["Manifestación de la medianoche"] = {
1255763,
1258744,
1259275,
},
["Sostener pescado atravesado"] = {
1255769,
},
["Rechazado"] = {
1255775,
1255776,
},
["Guadaña del Aniquilador rencorvil"] = {
1255777,
},
["[DNT] Arcantina Location Aura"] = {
1255778,
},
["[DNT] On Jump Rocket Chicken"] = {
1255780,
},
["[DNT] Remove On Jump Rocket Chicken"] = {
1255781,
},
["Llave de la Arcantina"] = {
1255786,
1255801,
1255802,
1258080,
1258081,
1265364,
},
["Push Rogue Ring [DNT]"] = {
1255792,
1255913,
},
["Push Smuggler Ring [DNT]"] = {
1255794,
1255912,
},
["Push Soothsayer Ring [DNT]"] = {
1255796,
1255914,
},
["[DNT] 11.2.5 - Sound - Rostrum Mount - Panthera - Aura Test"] = {
1255799,
},
["Piedrasol radiante"] = {
1255804,
1255947,
},
["Núcleos energizados"] = {
1255807,
1255812,
1255818,
},
["[DNT] Orb Pondering"] = {
1255808,
},
["[DNT] Maintain Door Barrier"] = {
1255810,
1255811,
1255815,
1324184,
},
["[DNT] Rocket Chicken Holder"] = {
1255813,
},
["[DNT] On Jump Rocket Aura"] = {
1255814,
},
["Haz de la nada"] = {
1255819,
1255822,
1262623,
1262651,
1262656,
1262676,
1262688,
1262999,
1263057,
1283856,
},
["Channel Fel [DNT]"] = {
1255820,
},
["[DNT]Sun Talon Visual Channel"] = {
1255829,
},
["Hojas corruptas del Rey Caído"] = {
1255831,
},
["Carry Fel Basket [DNT]"] = {
1255834,
},
["Infectando"] = {
1255844,
},
["Catch Up - TWW - Abandon Wrapper 2 (DNT)"] = {
1255847,
},
["Catch Up - TWW - Abandon Wrapper 1 (DNT)"] = {
1255848,
},
["Catch Up - TWW - Abandon Wrapper 4 (DNT)"] = {
1255849,
},
["Encontrado"] = {
1255850,
},
["Portal de singularidad"] = {
1255852,
},
["Quemadura de alascuas"] = {
1255853,
1255856,
1255857,
},
["Vacioporte"] = {
1255858,
},
["Entrega de piedra rúnica"] = {
1255859,
1303821,
},
["Añadir tienda del Relicario"] = {
1255873,
},
["[DNT] [AUTOGEN] Collect Horde Warlord's Throne - DO NOT USE - new asset here"] = {
1255874,
},
["Añadir trono de señor de la guerra de la Horda"] = {
1255876,
},
["Añadir puerta principal de Bel'ameth"] = {
1255877,
},
["Añadir acuario de celebrante lunar"] = {
1255878,
},
["Misil cósmico"] = {
1255879,
},
["Baba atraída"] = {
1255880,
},
["Lost (DNT)"] = {
1255882,
},
["Haz umbrío"] = {
1255884,
1255885,
1269935,
1269936,
},
["Caparazón de olvido"] = {
1255886,
},
["Portal de Vacío de aparición aparece en"] = {
1255890,
},
["Disolver en un haz"] = {
1255892,
1255910,
1255915,
1258162,
},
["Devoción oscura"] = {
1255893,
1255896,
1256352,
},
["Añadir hoguera hueca de Tirisfal"] = {
1255900,
},
["Añadir vela Fuegoañublo"] = {
1255901,
},
["Añadir réplica de cápsula de taladro de los Yermos Ruinosos"] = {
1255902,
},
["Añadir candelabros de Gundargaz"] = {
1255903,
},
["Añadir cuna de celebrante lunar"] = {
1255904,
},
["Añadir rollo de almohada ancho de celebrante lunar"] = {
1255905,
},
["Añadir rollo de almohada de celebrante lunar"] = {
1255906,
},
["Añadir biombo de celebrante lunar"] = {
1255907,
},
["[DNT]Wind Beam"] = {
1255927,
},
["[DNT] Wind Orb"] = {
1255928,
},
["[DNT]Sun Beam"] = {
1255929,
},
["Enfocar objetivo"] = {
1255930,
},
["Activaciones por asesinato"] = {
1255940,
},
["[DNT] Mecha Chicken Returned"] = {
1255948,
},
["[DNT] Chicken Passenger Ping (turn-in)"] = {
1255958,
},
["[DNT] Hen Holder Cleanup"] = {
1255959,
},
["[DNT] Chains Visual"] = {
1255963,
},
["[DNT] Chicken Jump Charge"] = {
1255965,
},
["Recuerdo de Escarcha"] = {
1255967,
},
["Guadaña del Aniquilador"] = {
1255968,
1255977,
},
["TWW Lost Teleport - Dalaran (DNT)"] = {
1255970,
},
["Cambiar"] = {
1255971,
1264545,
1266608,
1293357,
},
["Prop Hunt - Furniture - Found"] = {
1255974,
},
["[DNT] Death Explosion"] = {
1255980,
},
["TWW Lost Teleport - Khaz Algar Beach (DNT)"] = {
1255981,
},
["Remove Lost (DNT)"] = {
1255982,
},
["TWW Lost Teleport - Dornogal (DNT)"] = {
1255983,
},
["Desenredar las raíces"] = {
1255985,
},
["Añadir espejo ornamental de celebrante lunar"] = {
1255991,
},
["Añadir estuche de celebrante lunar"] = {
1255992,
},
["Añadir bote de bambú de celebrante lunar"] = {
1255993,
},
["Añadir bandeja de té de celebrante lunar"] = {
1255994,
},
["Añadir taza de té de celebrante lunar"] = {
1255995,
},
["Añadir tetera de celebrante lunar"] = {
1255996,
},
["Añadir juego de té de celebrante lunar"] = {
1255997,
},
["Añadir jarrón con rama de arce de celebrante lunar"] = {
1255998,
},
["TWW Lost Teleport - Ringing Deeps (DNT)"] = {
1255999,
},
["Desvío de muro de sombra"] = {
1256007,
},
["Zona de la nada periódica"] = {
1256017,
1257329,
},
["[DNT] Kafanated Flier - Aura Removals"] = {
1256018,
},
["[DNT] Kafanated Gryphon - Summon 01"] = {
1256019,
},
["[DNT] Kafanated Gryphon - Maintain Summons 01"] = {
1256020,
},
["Fervor temerario"] = {
1256021,
1256540,
},
["TWW Lost Teleport - Hallowfall (DNT)"] = {
1256023,
},
["[DNT] Kafanated Gryphon - Summon 02"] = {
1256024,
},
["[DNT] Kafanated Gryphon - Maintain Summons 02"] = {
1256025,
},
["Poder aterrador"] = {
1256027,
1293726,
},
["[DNT] Tank Visual"] = {
1256028,
},
["Visiones acechantes"] = {
1256031,
},
["Medidor de respiración - Reducir en X"] = {
1256033,
},
["Medidor de respiración - Reducir en 5"] = {
1256036,
},
["Vacío de la nada"] = {
1256040,
},
["[DNT] Barrel Roll Aura"] = {
1256046,
},
["Distorsión del tiempo"] = {
1256048,
},
["Asesino resucitado"] = {
1256049,
},
["Trampa: arenas del tiempo"] = {
1256050,
},
["Agujero del Vacío"] = {
1256051,
1256131,
1256160,
1256162,
1256164,
1256165,
1256167,
},
["Hacer foto"] = {
1256054,
},
["Falcón Sigilo Máximo 90 con teleobjetivo"] = {
1256056,
1256057,
1269952,
},
["Cornada desgarradora"] = {
1256059,
1260754,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Interact (Hufton)"] = {
1256060,
},
["[DNT] Player Count Threshold 01"] = {
1256062,
},
["Indumentaria: Atavío rencorvil de comandante Sargerei"] = {
1256063,
},
["Indumentaria: Atavío vinculado a la Luz de comandante Sargerei"] = {
1256064,
},
["Indumentaria: Atavío infernoforjado de comandante Sargerei"] = {
1256065,
},
["Indumentaria: Atavío marcado por el Vacío de comandante Sargerei"] = {
1256066,
},
["[DNT] Player Count Threshold 02"] = {
1256067,
},
["[DNT] Player Count Threshold 03"] = {
1256068,
},
["[DNT] Player Count Threshold 04"] = {
1256069,
},
["[DNT] Player Count Threshold 05"] = {
1256070,
},
["Final de la cuerda de arpón"] = {
1256071,
1256098,
},
["[DNT] Player Count Threshold 01 - Cancel"] = {
1256072,
},
["[DNT] Player Count Threshold 02 - Cancel"] = {
1256073,
},
["[DNT] Player Count Threshold 03 - Cancel"] = {
1256074,
},
["[DNT] Player Count Threshold 04 - Cancel"] = {
1256075,
},
["[DNT] Player Count Threshold 05 - Cancel"] = {
1256076,
},
["General Trigger 1 [DNT]"] = {
1256077,
},
["Wagon Explode - Instakill [DNT]"] = {
1256080,
},
["Señal de las Tierras Sombrías"] = {
1256081,
},
["Ping Camera Spot (DNT)"] = {
1256085,
},
["Dummy - Vehicle Alive [DNT]"] = {
1256087,
},
["Generar montón de atrezo"] = {
1256089,
},
["TWW Lost Teleport - Azj'kahet: The Reckoning (DNT)"] = {
1256090,
},
["[DNT] Score - Catch Rating"] = {
1256091,
},
["TWW Lost Teleport - Azj'kahet: Weaver's Lair (DNT)"] = {
1256092,
},
["Aniquilación de velo de sombra"] = {
1256093,
1256107,
1256108,
1256747,
1256764,
1256766,
1256777,
1289670,
},
["[DNT] Panther Mount - Goblin - Helm - Flames"] = {
1256096,
},
["Drenando energía"] = {
1256097,
},
["[DNT] Panther Mount - Goblin - Audio"] = {
1256101,
},
["[DNT] Panther Mount - Goblin - Saddle - Flames"] = {
1256102,
},
["[DNT] Panther Mount - Goblin - Saddle - Coils"] = {
1256103,
},
["[DNT] Panther Mount - Goblin - Saddle - Amp"] = {
1256104,
},
["TWW Lost Teleport - Hallowfall Scenario Start (DNT)"] = {
1256109,
},
["Ilusión: Trizavil"] = {
1256110,
},
["Golosina deliciosa"] = {
1256111,
},
["Diver - CANCEL/RESET Points"] = {
1256113,
},
["[DNT] Panther Mount - Iron Horde - Audio"] = {
1256117,
},
["[DNT] Panther Mount - Iron Horde - Nape - Flames"] = {
1256120,
},
["[DNT] Panther Mount - Iron Horde - Saddle - Engine"] = {
1256122,
},
["{DNT} Teleport to Rookery Quest"] = {
1256123,
},
["Pensando en comer"] = {
1256127,
},
["Reset Custom Data [DNT]"] = {
1256129,
},
["Presencia gélida"] = {
1256134,
},
["Sit + Hold Coffee [DNT]"] = {
1256137,
},
["Indumentaria: Municiones de cazador Mareskorn"] = {
1256149,
},
["Indumentaria: Carcajes de Brisaveloz"] = {
1256152,
},
["Arsenal: armas del caballero de forja vil"] = {
1256156,
},
["Indumentaria: Mantos de la Fuente de la Noche"] = {
1256159,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Destroy (Hufton)"] = {
1256163,
},
["Semblante intimidatorio"] = {
1256169,
},
["Pulso excentromágico"] = {
1256171,
1266042,
},
["Ira umbría"] = {
1256174,
1256180,
},
["12.0.5 Event - Prop Hunt - Hider - Exit"] = {
1256175,
},
["[DNT] Energize Glorp"] = {
1256176,
},
["[DNT] Gloopness"] = {
1256177,
},
["Inmóvil"] = {
1256188,
1284069,
},
["Terminar buceo"] = {
1256190,
1256191,
1256211,
1259738,
1276961,
},
["Contorno de concentrador de líneas Ley"] = {
1256195,
},
["[DNT] Mark 11.2 Chapter 2 pre rep buff completion"] = {
1256199,
},
["[DNT] Mark 11.2 Chapter 4 pre rep buff completion"] = {
1256200,
},
["[DNT] Fixup - Grant K'aresh Rep"] = {
1256202,
},
["Diver - CANCEL AURAS"] = {
1256203,
},
["Prop Hunt - Get Furniture - Dining Chair"] = {
1256206,
},
["Instalar concentrador de líneas Ley"] = {
1256207,
},
["[DNT] Wound Cosmetic 01"] = {
1256209,
},
["Llevando un concentrador de líneas Ley"] = {
1256212,
},
["[dnt] 12.0 Z4 - Local 05 - Q02 - Quest complete"] = {
1256213,
},
["[DNT] WV- Cannot Damage Tree"] = {
1256215,
},
["Salir - Diálogo de confirmación"] = {
1256221,
},
["Medidor de respiración - Aumentar en X"] = {
1256226,
},
["Ascua del sol"] = {
1256237,
1256244,
1256271,
1256315,
},
["Agh y Puagh"] = {
1256246,
},
["[DNT] Port to K'aresh"] = {
1256249,
1271987,
1282167,
1282168,
},
["[DNT] Harbinger Conversation"] = {
1256250,
},
["[DNT] Harbinger Cover"] = {
1256251,
},
["[DNT] Harbinger Delay"] = {
1256252,
},
["[DNT] Mark 11.2 Chapter 1 pre rep buff completion"] = {
1256253,
},
["[DNT] Mark 11.2 Chapter 3 pre rep buff completion"] = {
1256254,
},
["Transportador de saronita"] = {
1256255,
},
["Barrera ritual"] = {
1256261,
1289227,
1289228,
1289626,
},
["{DNT} Teleport to Kill A Queen"] = {
1256262,
},
["[DNT] Spawn Present Stealer"] = {
1256263,
},
["[DNT]  About the Radiant Song Conversation"] = {
1256264,
},
["[DNT] Spawn Present Stealer Jump Loc"] = {
1256265,
},
["TWW Lost Teleport - Undermine Start (DNT)"] = {
1256266,
},
["Ruptura profana"] = {
1256267,
1256323,
1256327,
},
["[DNT] Accept Quest Credit - Legion Remix - Death Knight Optional Recruit Accept Cover"] = {
1256269,
},
["[DNT] Present - Shader"] = {
1256274,
},
["TWW Lost Teleport - K'aresh Start (DNT)"] = {
1256275,
},
["Regalo robado recuperado"] = {
1256277,
1272280,
},
["[DNT] Present - Player Returning - Interact"] = {
1256284,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging03_NonAnimated.m2"] = {
1256285,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging06_NonAnimated.m2"] = {
1256286,
1262493,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_StringlightsHanging03_NonAnimated.m2"] = {
1256287,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Spear01.m2"] = {
1256289,
},
["Añadir hacha rudimentaria purificada"] = {
1256290,
},
["Añadir mesa de piedraprofunda venerada"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Acepta el fin"] = {
1256294,
1256309,
},
["Aceleración en masa"] = {
1256295,
},
["Sobreimbuido"] = {
1256299,
},
["Detonación vil enorme"] = {
1256300,
},
["Meteoro de Caída del Vacío"] = {
1256303,
1266127,
},
["Meteoro de caída del Vacío"] = {
1256304,
1256305,
1256306,
},
["[DNT] Completed Home Purchase"] = {
1256314,
},
["Marea de la nada"] = {
1256317,
1256318,
1256629,
},
["[DNT] Dropping Berries"] = {
1256321,
},
["[DNT] Spawn Stolen Red Present"] = {
1256326,
},
["[DNT] Present - Cannot Spawn More Enemies"] = {
1256328,
},
["Soltar baya"] = {
1256329,
},
["Exit Exile's Reach (DNT)"] = {
1256330,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["Nigromancia"] = {
1256333,
1256385,
},
["Crear baya"] = {
1256335,
},
["[DNT] Talking Head: Scenario C4 S1"] = {
1256337,
},
["[DNT] Init Objective"] = {
1256339,
},
["[DNT]  Post echoes of compassion/Pre-Rookery Conversation"] = {
1256343,
},
["[DNT] Talking Head: Scenario C5 S1"] = {
1256346,
},
["[DNT] Post Rookery Nerubian attack conversation"] = {
1256347,
},
["[DNT] Test Knockback"] = {
1256348,
1256349,
},
["[DNT] Talking Head: Scenario C3 S1"] = {
1256350,
},
["Vaciedad del Vacío"] = {
1256351,
1280086,
},
["Asesino de mundos"] = {
1256353,
1256616,
1256617,
1256618,
1256619,
1266123,
},
["Erupción de no-muerto"] = {
1256354,
1256356,
1256357,
1256378,
1256381,
1256382,
1256383,
},
["Golpe implosionador"] = {
1256355,
1280087,
},
["Esencia devoradora"] = {
1256358,
1256359,
1280088,
},
["[DNT] To Taelloch"] = {
1256361,
},
["[DNT] Next Move/Find the Foreman"] = {
1256362,
},
["[DNT] Highspeakers Secret/Into the Machine"] = {
1256363,
},
["Desgarro dentado"] = {
1256366,
},
["[DNT] Kill Credit for Flier Riding"] = {
1256373,
},
["[DNT] Kill Credit for Yak Riding"] = {
1256374,
},
["[DNT] Kill Credit for Lost Luckydos"] = {
1256375,
},
["[DNT] Overkafanated Flier - Override"] = {
1256376,
},
["Pixiu propicio"] = {
1256380,
},
["Desgarro letal"] = {
1256388,
1312082,
},
["Haz de cadenas"] = {
1256390,
},
["El huevo eterno"] = {
1256391,
},
["Sellado de falla"] = {
1256395,
},
["Add NYI 12PH_Opulent_INE01_Partition_Pillar.wmo to storage"] = {
1256398,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_L.wmo to storage"] = {
1256399,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_S.wmo to storage"] = {
1256400,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_L_Arch.wmo to storage"] = {
1256401,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_L.wmo to storage"] = {
1256402,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_S.wmo to storage"] = {
1256403,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01.m2 to storage"] = {
1256404,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01_NoCloth.m2 to storage"] = {
1256405,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Tall01.m2 to storage"] = {
1256406,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_CrystalBall01.m2 to storage"] = {
1256407,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingBanner03.m2 to storage"] = {
1256408,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 to storage"] = {
1256409,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet03_Small.m2 to storage"] = {
1256410,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_Pillar.wmo - DO NOT USE - unfinished"] = {
1256411,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L.wmo - DO NOT USE - unfinished"] = {
1256412,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01.m2 to storage"] = {
1256413,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_S.wmo - DO NOT USE - unfinished"] = {
1256414,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 to storage"] = {
1256415,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L_Arch.wmo - DO NOT USE - unfinished"] = {
1256416,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus03.m2 to storage"] = {
1256417,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1256418,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf02.m2 to storage"] = {
1256419,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1256420,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2 to storage"] = {
1256421,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2 to storage"] = {
1256422,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2 to storage"] = {
1256423,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2 to storage"] = {
1256424,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01.m2 to storage"] = {
1256425,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus01.m2 to storage"] = {
1256426,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2 to storage"] = {
1256427,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus02.m2 to storage"] = {
1256428,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2 to storage"] = {
1256429,
},
["Añadir banco cubierto elegante"] = {
1256430,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2 to storage"] = {
1256431,
},
["Añadir banco tallado elegante"] = {
1256432,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Chair_Dining_Medium01.m2 to storage"] = {
1256433,
},
["Añadir estantería élfica grandiosa"] = {
1256434,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone04.m2 to storage"] = {
1256435,
},
["Añadir réplica de la Esperanza del Cielo"] = {
1256436,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2 to storage"] = {
1256437,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Decor_HangingBanner03.m2"] = {
1256438,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone02.m2 to storage"] = {
1256439,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 - DUPLICATE do not use"] = {
1256440,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone03.m2 to storage"] = {
1256441,
},
["Añadir cortinas de Lunargenta atadas"] = {
1256442,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Desk01.m2 to storage"] = {
1256443,
},
["Añadir fuente de Velorraíz"] = {
1256444,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Short01.m2 to storage"] = {
1256445,
},
["Add [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2 to storage"] = {
1256446,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 - DUPLICATE do not use"] = {
1256447,
},
["Añadir tapa de sarcófago Amani desenterrado"] = {
1256448,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Exterior01.m2 to storage"] = {
1256449,
},
["Añadir estante de muro haranir envuelto en cuero"] = {
1256450,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_IncenseBurner01.m2 to storage"] = {
1256451,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2"] = {
1256452,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Chair01.m2 to storage"] = {
1256453,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2"] = {
1256454,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 to storage"] = {
1256455,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2"] = {
1256456,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 to storage"] = {
1256457,
},
["Salto espinoso"] = {
1256458,
1256510,
1259110,
1289606,
1289607,
1289608,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2"] = {
1256459,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2 to storage"] = {
1256460,
},
["Añadir vaina de esporas rutaani"] = {
1256461,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 to storage"] = {
1256462,
},
["Añadir sarcófago maldito por un ritual"] = {
1256463,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 to storage"] = {
1256464,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2"] = {
1256465,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 to storage"] = {
1256466,
},
["Añadir base de sarcófago Amani desenterrado"] = {
1256467,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 to storage"] = {
1256468,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2"] = {
1256469,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2 to storage"] = {
1256470,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2"] = {
1256471,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_MagicalItem01.m2 to storage"] = {
1256472,
},
["Añadir silla acolchada elegante pequeña"] = {
1256473,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2 to storage"] = {
1256474,
},
["Añadir lápida sin'dorei magistral"] = {
1256475,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost02.m2 to storage"] = {
1256476,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Añadir piedra de honor sin'dorei"] = {
1256479,
},
["Añadir piedra de honor de diamante"] = {
1256482,
},
["Añadir escritorio élfico elegante"] = {
1256484,
},
["Añadir estantería élfica tallada"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Añadir banco élfico grandioso"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Añadir silla bordada Furiasolar"] = {
1256491,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 - DUPLICATE do not use"] = {
1256492,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 - DUPLICATE do not use"] = {
1256493,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2"] = {
1256494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 - DUPLICATE do not use"] = {
1256495,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 - DUPLICATE do not use"] = {
1256496,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 - DUPLICATE do not use"] = {
1256497,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 - DUPLICATE do not use"] = {
1256498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2"] = {
1256499,
},
["Añadir contenedor enraizado"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Añadir letrero de Harandar"] = {
1256502,
},
["SL Timewalking Marker"] = {
1256509,
1256517,
},
["Comunicación de las Sombras"] = {
1256512,
1256592,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["Laceración consuntora"] = {
1256519,
1256527,
},
["Bombona usada de buzo profundo"] = {
1256521,
},
["Maldición de duda"] = {
1256526,
},
["Quejido perturbador"] = {
1256528,
},
["[DNT] To Mereldar"] = {
1256529,
},
["[DNT] Pre Rise of the Reckoning"] = {
1256532,
},
["Shadowlands Timewalking Marker"] = {
1256534,
},
["[DNT] to the Weaver's lair conversation"] = {
1256536,
},
["[DNT] back to Dornegal conversation"] = {
1256541,
},
["[dnt] artist loop - painting actively"] = {
1256542,
},
["Trozo de carne gigante"] = {
1256545,
1256585,
},
["Saeta bendecida por la Luz"] = {
1256546,
1256559,
},
["Laceración de las Sombras"] = {
1256547,
},
["Trozo de carne"] = {
1256553,
1256560,
},
["Colapsar materia"] = {
1256555,
1256580,
},
["Medida disciplinaria"] = {
1256562,
1256631,
},
["Alzándose"] = {
1256567,
1256568,
1256569,
1256570,
1256571,
1256578,
1256582,
1256583,
},
["Sorber bebida"] = {
1256575,
},
["Sacrificio prohibido"] = {
1256576,
},
["Añadir cofre thalassiano"] = {
1256587,
},
["Añadir pipa de agua de Astalor"] = {
1256588,
},
["Añadir botella de exposición de vino tinto Quel'Lithien 590"] = {
1256589,
},
["Añadir dispositivo de dictado de la Academia Thalassiana"] = {
1256590,
},
["Añadir expositor de vino sin'dorei"] = {
1256591,
},
["Añadir ropero de Villadorada"] = {
1256595,
},
["Añadir tienda abierta de Iskaara"] = {
1256596,
},
["Añadir yunque de herrero de Iskaara"] = {
1256597,
},
["Añadir olla de Iskaara"] = {
1256598,
},
["Añadir lámpara de peces colgante de Iskaara"] = {
1256599,
},
["Añadir farol colgante de Iskaara"] = {
1256600,
},
["Añadir farol de pie de Iskaara"] = {
1256601,
},
["Añadir quemador de incienso para meditar colmillarr"] = {
1256602,
},
["Añadir cesta para cangrejos colmillarr"] = {
1256603,
},
["Añadir mesa de trabajo de Iskaara adornada con pieles"] = {
1256604,
},
["Añadir buzón en bolsa colmillarr"] = {
1256605,
},
["Añadir tetera de Iskaara con aletas"] = {
1256606,
},
["Añadir tabla de embutidos de Iskaara"] = {
1256607,
},
["Añadir olla de sopa legendaria del Gran Kinook"] = {
1256608,
},
["Añadir arco de Iskaara"] = {
1256609,
},
["Añadir lanza orca cicatrícea"] = {
1256610,
},
["Añadir alfombra de pellejo de uñagrieta"] = {
1256611,
},
["Añadir Historia de los jefes de guerra viejo"] = {
1256612,
},
["Añadir tapiz vulpera arenoso"] = {
1256613,
},
["Añadir aplique de mariposas de jardín exuberante"] = {
1256614,
},
["Añadir guirnalda de flor primaveral"] = {
1256615,
},
["Arsenal: espadas Mo'arg"] = {
1256620,
},
["Arsenal: guadañas de hueso"] = {
1256623,
},
["Arsenal: mazas de inmortal"] = {
1256624,
},
["Arsenal: mazas de cuerno Mo'arg"] = {
1256625,
},
["Arsenal: gemas de los draenei forjados por la Luz"] = {
1256626,
},
["[DNT] Boss Weapon"] = {
1256627,
},
["Avance amenazante"] = {
1256630,
},
["Kill Credit: Defenses Placed (DNT)"] = {
1256632,
},
["Contendiente Tuktuk"] = {
1256637,
},
["Contendiente Ziny"] = {
1256639,
},
["Pinchazo vampírico"] = {
1256640,
1297863,
},
["Contendiente Brakko"] = {
1256642,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["Cazador de fase cobalto"] = {
1256677,
},
["[DNT] Beckon Chicken-holding player"] = {
1256679,
},
["[DNT] Chicken Turn-In Ping"] = {
1256680,
},
["Tormenta de Aln"] = {
1256681,
1256684,
},
["Consumidor de campeones"] = {
1256685,
},
["Roca imperecedera"] = {
1256686,
},
["Devoración Arcana"] = {
1256691,
1256693,
},
["Buscar madera"] = {
1256697,
},
["[DNT] Timerunner's Might"] = {
1256699,
},
["12.0.5 Event - Prop Hunt - Location Bunny - Put a controller here!"] = {
1256700,
},
["[DNT] Legion Remix Dungeon Start"] = {
1256701,
},
["[DNT] Cancel Delivery Aura"] = {
1256715,
},
["[DNT] Void Assaults - System - Major Attack Eligible"] = {
1256718,
1292148,
1298074,
},
["[DNT] Pre Boardroom Cinematic"] = {
1256719,
},
["[DNT] Post Boardroom Cinematic"] = {
1256720,
},
["[DNT]Paladins Full Energy (165 sec)"] = {
1256722,
},
["Iniciar a Thrall"] = {
1256723,
1256725,
1256726,
1256735,
},
["[DNT] To K'aresh Conversation"] = {
1256724,
},
["[DNT] To Reshii Ribbons Conversation"] = {
1256728,
},
["DNT - Kill Credit"] = {
1256731,
},
["[DNT] More Reshii Ribbons Conversation"] = {
1256733,
},
["¡Listo para trabajar!"] = {
1256736,
},
["Agonía resonante"] = {
1256737,
},
["Tiempo de evento - Calcular en script"] = {
1256738,
1256767,
},
["Reset Custom Hunt [DNT]"] = {
1256742,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["Embestida asesina"] = {
1256749,
1256757,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Waiting Room"] = {
1256752,
},
["[DNT] Like a Knife Through Aether Conversation"] = {
1256756,
},
["[DNT] Epilogue Conversation"] = {
1256768,
},
["Potenciar angustia"] = {
1256771,
1256776,
1270993,
1270995,
},
["[DNT] Tree A - Present Marker"] = {
1256789,
},
["Vestigio rezumante del Dios Inconcebible"] = {
1256790,
},
["Template - Trinket - Use"] = {
1256791,
},
["[DNT] Present - Returned - Reward"] = {
1256794,
},
["Bendición de Aln'sharan"] = {
1256798,
},
["Don de Aln'sharan"] = {
1256801,
},
["[DNT] Present - Present Stealer - Visual"] = {
1256803,
},
["Indumentaria: Armadura de batalla del Corruptor de Mundos"] = {
1256805,
},
["Añadir armario de madera corto"] = {
1256806,
},
["Añadir estufa de carbón"] = {
1256807,
},
["Añadir palangana de madera recia"] = {
1256808,
},
["Añadir bañera de madera recia"] = {
1256809,
},
["Indumentaria: Armadura de batalla de lanzador vil ferviente"] = {
1256810,
},
["[DNT] Carry Lightwood"] = {
1256812,
},
["[DNT] Summon Dragonhawk Vehicle"] = {
1256815,
},
["Añadir tienda de exposición artesanal"] = {
1256818,
},
["Añadir vaso de cristal de Canción Eterna"] = {
1256819,
},
["Añadir vino tinto Quel'Lithien 590"] = {
1256820,
},
["Añadir cuadro \"Lunargenta en verano\""] = {
1256821,
},
["Añadir cuadro \"El último día del semestre\""] = {
1256822,
},
["Añadir cuadro \"Un puente sobre aguas tranquilas\""] = {
1256823,
},
["Añadir cuadro \"Retrato familiar\""] = {
1256824,
},
["Añadir cuadro sin marco \"Almuerzo y libro\""] = {
1256825,
},
["Añadir cuadro \"Canción Eterna en flor\""] = {
1256826,
},
["Añadir cuadro \"La fuerza de la naturaleza\""] = {
1256827,
},
["Añadir cuadro sin marco \"Protectores del río\""] = {
1256828,
},
["Añadir cuadro sin marco \"Aislamiento\""] = {
1256829,
},
["Añadir cuadro sin marco \"Los protectores caídos\""] = {
1256830,
},
["Añadir cuadro sin marco \"Canción Eterna otoñal\""] = {
1256831,
},
["Añadir cuadro sin marco \"Reclamación\""] = {
1256832,
},
["Añadir cuadro \"Almuerzo y libro\""] = {
1256833,
},
["Añadir cuadro \"Canción Eterna otoñal\""] = {
1256834,
},
["Añadir cuadro \"Aislamiento\""] = {
1256835,
},
["Añadir cuadro \"Reclamación\""] = {
1256836,
},
["Añadir cuadro \"La Luz florece\""] = {
1256837,
},
["Añadir cuadro \"Los protectores caídos\""] = {
1256838,
},
["Añadir cuadro \"Protectores del río\""] = {
1256839,
},
["Teleport - String ID [DNT]"] = {
1256840,
},
["[DNT] Berserker Control Metal"] = {
1256847,
1279132,
},
["[DNT] Domanaar Shackles"] = {
1256848,
},
["Nodo de taxi: Sagrario Matasoles"] = {
1256854,
},
["Autosofocarse"] = {
1256857,
},
["Presto"] = {
1256859,
1269651,
},
["Foco disipador"] = {
1256860,
1269649,
},
["Salto disipador"] = {
1256861,
1256885,
1269650,
},
["Flecha antimagia"] = {
1256862,
1257283,
1269652,
},
["Centinela de relojería"] = {
1256863,
1269654,
},
["Mobiliario casi encontrado"] = {
1256866,
},
["Bombona probada en lo profundo"] = {
1256868,
},
["Bombona de respiración de Nalorakk"] = {
1256869,
},
["Juntas reforzadas"] = {
1256871,
},
["Grasa de lo profundo"] = {
1256872,
},
["Aletas de zanja de Pahk"] = {
1256873,
},
["[DNT] Event End"] = {
1256877,
},
["[DNT] Spec Changed"] = {
1256879,
},
["Agotamiento agonizante"] = {
1256881,
1257015,
1257016,
1261028,
1261030,
},
["Llamarada disipadora"] = {
1256882,
},
["Template - Trinket - Passive Cover"] = {
1256889,
},
["Bruma discordante"] = {
1256890,
},
["Mirada del Alnvidente"] = {
1256896,
},
["Sellar cajón"] = {
1256898,
},
["[DNT] Void Portal Visuals"] = {
1256902,
},
["[DNT] Void Fissure - Periodic Summon Aura"] = {
1256920,
},
["Sobrecarga de chispanúcleo"] = {
1256921,
1257053,
1257126,
1276209,
},
["[DNT] Void Fissure - Summon Creature"] = {
1256923,
},
["Cargamento"] = {
1256924,
1256925,
},
["Ráfaga erizada"] = {
1256933,
1256934,
},
["Flanqueado"] = {
1256938,
},
["Player Leap [DNT]"] = {
1256954,
},
["Arcane Leap [DNT]"] = {
1256960,
},
["¡Realiza la entrega!"] = {
1256975,
1257007,
1257051,
1257060,
1257062,
},
["[DNT] Void Fissure - Cancel Summoning Aura"] = {
1256994,
},
["¡Entrega el cajón!"] = {
1256997,
},
["[DNT] Disable AI Brain"] = {
1256998,
},
["[DNT] Enable AI Brain"] = {
1256999,
},
["Shadow Leap [DNT]"] = {
1257000,
},
["[DNT] Yak Destination Spell Visuals"] = {
1257003,
},
["Artista herido"] = {
1257004,
1257096,
},
["[DNT] Riding Yak - Destination Reached"] = {
1257005,
},
["Esporas activas"] = {
1257006,
},
["[DNT] Bubble Attack Target Finder (DELETE ME)"] = {
1257008,
},
["Prop Hunt - Get Furniture - Blood Elf Chair"] = {
1257009,
},
["Prop Hunt - Get Furniture - Armillary Chair"] = {
1257012,
},
["Corrompiendo la madera de Luz"] = {
1257054,
},
["Carroña calamitosa"] = {
1257058,
},
["Conducto de chispanúcleo"] = {
1257063,
1265319,
},
["Lustre del honrado"] = {
1257064,
1257066,
},
["Vástago de fragmento estelar"] = {
1257069,
},
["Añadir estandarte vulpera arenoso"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Añadir martillo rudimentario purificado"] = {
1257073,
},
["Añadir lienzo en blanco"] = {
1257074,
},
["Añadir cuadro sin marco \"La Luz florece\""] = {
1257075,
},
["Venom Weapons [DNT]"] = {
1257076,
},
["Añadir cajón de madera recia abierto"] = {
1257077,
},
["Oleada de chispanúcleo"] = {
1257078,
1257079,
1257091,
1262499,
1265332,
1265334,
1284664,
},
["Carroña convaleciente"] = {
1257081,
},
["Escape fundido"] = {
1257084,
1257086,
},
["Miasma acuciante"] = {
1257085,
1257087,
1258202,
1272102,
},
["[DNT]Throw Meat"] = {
1257089,
},
["Miasma persistente"] = {
1257093,
1258192,
1276611,
},
["Pulverizado"] = {
1257094,
},
["Muerte confirmada"] = {
1257095,
},
["Empty Tray [DNT]"] = {
1257098,
},
["Electrocución errática"] = {
1257099,
1257105,
},
["Percepción de circuitos"] = {
1257100,
},
["Bola de Sombra resentida"] = {
1257104,
1260831,
},
["Hostigando"] = {
1257107,
},
["Anguish [DNT]"] = {
1257111,
},
["Empalamiento de chispanúcleo"] = {
1257112,
1257113,
1257114,
1257115,
},
["[DNT] Mechagon Jump Pad [normal]"] = {
1257131,
},
["[DNT] Mechagon Jump Pad"] = {
1257132,
},
["[DNT] Jump Pad Fire Visual"] = {
1257133,
},
["[DNT] Jump Pad Object Summon"] = {
1257134,
},
["[DNT] Jump Pad Trigger Aura [normal]"] = {
1257135,
},
["[DNT] Spawn Aura"] = {
1257136,
1316732,
1322501,
},
["Sapotata vil"] = {
1257161,
1257163,
1257164,
},
["Recogida de grisgrís"] = {
1257162,
},
["[DNT] Update Luck Stacks"] = {
1257165,
},
["Añadir los adornos de recompensa de Adiós a las armas al almacenamiento"] = {
1257166,
},
["Reliquia hundida"] = {
1257171,
1257184,
1257185,
},
["[DNT] Summon Drust Native Female"] = {
1257173,
1257205,
},
["[DNT] Summon Drust Realm Monster"] = {
1257174,
1257201,
1321036,
},
["Manifestación de sombras"] = {
1257175,
1257197,
1318256,
1318258,
1318281,
1321031,
},
["[DNT] Wave Listener Aura"] = {
1257176,
},
["Insignia de las Islas Abruptas"] = {
1257179,
},
["Cancelar quedarse un rato y escuchar"] = {
1257182,
},
["[DNT] Summon Maw Shade"] = {
1257194,
1318257,
1318259,
1318282,
1321032,
},
["[DNT] Summon Wicker Man"] = {
1257198,
1318236,
1318240,
1318284,
1321034,
},
["[DNT] Step 04 Wave Aura"] = {
1257199,
},
["Recoger criatura"] = {
1257214,
1257269,
1257270,
1282606,
1282607,
},
["Impacto astral"] = {
1257216,
1257220,
1257221,
},
["Imán grande"] = {
1257217,
},
["Reventar puerta"] = {
1257218,
1257219,
},
["Canvas Vendor Unlock [DNT]"] = {
1257276,
},
["[DNT] Ride Magnet"] = {
1257281,
},
["[DNT] Health - UIWidget - 0"] = {
1257297,
},
["Perdición del ojo"] = {
1257299,
1257322,
1257327,
1257341,
1262571,
},
["[DNT] Lost a Luckydo"] = {
1257300,
},
["Mota radiante"] = {
1257320,
1257323,
1257325,
},
["[DNT] Summon Tome"] = {
1257340,
1257353,
1257649,
1258015,
1267133,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Advance Next Step"] = {
1257342,
},
["Granadas Fundisombras"] = {
1257344,
},
["Granada Fundisombras"] = {
1257346,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Restart Scenario"] = {
1257347,
},
["[DNT]Tazavesh Entrance Teleport"] = {
1257351,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - End Scenario"] = {
1257352,
},
["Tromba erizada"] = {
1257354,
1257355,
},
["Claustro umbrío"] = {
1257357,
},
["Channel: Cosmic Void Beam to Target Chest [DNT]"] = {
1257358,
},
["[dnt] Ensnared Elves Reverse Cast - Channeled"] = {
1257360,
},
["12.0.7 Event - Prop Hunt - Label Bunny - Seeking"] = {
1257362,
},
["Radiancia deslumbrante"] = {
1257367,
1257618,
},
["[DNT] Create Void Fissures - Cosmetic (JTL)"] = {
1257498,
},
["[DNT] Victory Emote"] = {
1257499,
},
["[DNT] Storm Emote"] = {
1257501,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - Toggle Furniture Stacking"] = {
1257503,
},
["Explosión ruinosa"] = {
1257504,
1257510,
},
["Resguardo lúgubre"] = {
1257505,
1270079,
1270085,
},
["Kill Credit - Pull Boss (DNT)"] = {
1257507,
},
["Combat Name Override [DNT]"] = {
1257508,
1270689,
},
["Detonación de chispanúcleo"] = {
1257509,
1257512,
1257521,
1257523,
1257524,
1257525,
1257526,
1265873,
1265894,
1265895,
},
["Añadir caballete de artesano sin'dorei"] = {
1257513,
},
["[DNT] Debug - Deactivate Dest Conduit (x1)"] = {
1257515,
},
["[dnt] Boss Pull Ping (2) - 50m (DAS)"] = {
1257519,
},
["[dnt] Boss Die or Reset Ping - 50m (DAS)"] = {
1257522,
},
["Floración del bosque"] = {
1257531,
},
["[dnt] Boss Pull Ping Player Trigger (1) (DAS)"] = {
1257532,
},
["[DNT] Petalwing Taxi Interact Cosmetics"] = {
1257534,
},
["¡Acceso denegado!"] = {
1257539,
},
["Portal Illidari"] = {
1257547,
},
["Centella umbría"] = {
1257548,
},
["Trampa: humo y espejos"] = {
1257549,
},
["Kill Credit: Portal Summoned (DNT)"] = {
1257550,
},
["Recuerdo de los desafíos de época"] = {
1257555,
1282312,
},
["Égida de sacrificio"] = {
1257556,
1257587,
1257592,
1257873,
1260820,
1260821,
1260824,
},
["Hablar con Li Li"] = {
1257558,
1259855,
1285459,
1285944,
1286039,
},
["Suprimido por el Vacío"] = {
1257562,
1284950,
},
["Portal: Argus [DNT]"] = {
1257564,
},
["Astucia divina"] = {
1257567,
1257595,
1257601,
1257613,
1257687,
1268596,
1278137,
1278138,
},
["[DNT] Clone With  Name"] = {
1257571,
},
["Minería de abundancia artesanal"] = {
1257589,
},
["Marcar promoción de Midnight"] = {
1257590,
},
["[DNT] Summon Summoner"] = {
1257591,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["Afrontar la muerte"] = {
1257600,
},
["Golpe crepuscular"] = {
1257609,
1257637,
1260827,
1260829,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["Glóbulos a la deriva"] = {
1257651,
1263157,
1273030,
1281393,
1282537,
1309527,
},
["Salva de Fríosombra"] = {
1257653,
},
["Escarcha persistente"] = {
1257654,
},
["12.0.5 Event - Prop Hunt - Player Vehicle - Finder (Seeker) - Choice"] = {
1257656,
},
["Devastación indecorosa"] = {
1257658,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["[DNT] Door VFX, Small"] = {
1257662,
},
["Mermar"] = {
1257666,
1257680,
1257707,
},
["Barniz astral de conquistador"] = {
1257668,
},
["Laca astral de conquistador"] = {
1257669,
},
["Cosmetic - Beam [DNT]"] = {
1257672,
},
["[DNT] Snowroller Buff"] = {
1257683,
},
["Portador de la alegría"] = {
1257685,
},
["Añadir cama con colmillos de Orgrimmar pequeña"] = {
1257688,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Añadir puerta entramada con raíces"] = {
1257691,
},
["Perdido en la falla"] = {
1257694,
1257695,
1257696,
1258078,
},
["Ecos reavivados - Completo"] = {
1257702,
},
["Ghost Visual Spawn Spell"] = {
1257709,
1257772,
1262575,
},
["Esquirla centelleante"] = {
1257714,
1257718,
1257725,
1257731,
1257735,
1257794,
1257825,
},
["Burbuja atrayente"] = {
1257717,
1258038,
1258060,
1259626,
1260012,
1276710,
1284015,
1294159,
},
["KC: Eagle Feather Collected (DNT)"] = {
1257719,
},
["TEST - ABUNDANCE"] = {
1257726,
},
["Monstruo de cosquilláculos"] = {
1257730,
},
["12.0.7 Event - Prop Hunt - Player Vehicle - Finder - OnEnter"] = {
1257732,
},
["Erupción de fragmento"] = {
1257737,
},
["[DNT] Talking Head: Major 01 - Intro"] = {
1257741,
},
["Réplica del Exodar"] = {
1257742,
1288866,
},
["prueba"] = {
1257743,
},
["Observando la primera cura"] = {
1257744,
},
["Nova de chispanúcleo"] = {
1257748,
1257751,
1257752,
1257754,
},
["[DNT] Non-Player Furniture - Walking"] = {
1257749,
},
["[DNT] Non-Player Furniture - NOT Walking"] = {
1257750,
},
["Herboristería artesanal"] = {
1257756,
},
["Sastrería artesanal"] = {
1257760,
},
["Alquimia artesanal"] = {
1257761,
},
["Herrería artesanal"] = {
1257762,
},
["Ingeniería artesanal"] = {
1257763,
},
["[DNT] First Time Home Entry"] = {
1257764,
},
["Juego de ingredientes - Cubrir"] = {
1257765,
},
["[DNT] First Time Home Entry Credit"] = {
1257766,
},
["Peletería de artesano"] = {
1257767,
},
["Inscripción artesanal"] = {
1257768,
},
["Joyería de artesano"] = {
1257769,
},
["[DNT]Bubble trigger"] = {
1257773,
},
["Descargas de Halazzi"] = {
1257775,
},
["Dragonflight Catch Up Teleport (DNT)"] = {
1257778,
},
["Garfas trituradoras"] = {
1257780,
1257781,
1257782,
1265819,
1270822,
},
["Monstruosidad carnosa"] = {
1257783,
1257784,
},
["[DNT] First Time Neighborhood Entry Credit"] = {
1257785,
},
["[DNT]Suck the Murloc"] = {
1257793,
},
["[DNT]Fly to bubble"] = {
1257795,
1261307,
},
["Desfile de Lunargenta"] = {
1257796,
1259659,
},
["Trampa: esfera de Vacío"] = {
1257798,
},
["Ráfaga de llama de las Sombras"] = {
1257799,
1257802,
},
["Velador del Vacío fantasmal"] = {
1257803,
},
["Maleficio de aislamiento"] = {
1257806,
1257807,
1257813,
},
["Saeta pesada"] = {
1257815,
},
["Brazier Dance, Big [DNT]"] = {
1257837,
},
["Atropello ancestral"] = {
1257839,
1257847,
1257853,
1257879,
},
["Antorcha del recuerdo"] = {
1257846,
},
["Embate necrótico"] = {
1257855,
1257856,
1283703,
},
["Efigie maldita"] = {
1257861,
},
["Hostile Shader [DNT]"] = {
1257865,
},
["[DNT] Choose Trap"] = {
1257866,
},
["Observando la segunda cura"] = {
1257867,
},
["Observando la tercera cura"] = {
1257868,
},
["Histeria enloquecedora"] = {
1257869,
},
["Colocando urna"] = {
1257872,
},
["Potenciación de llama de las Sombras"] = {
1257874,
},
["12.0 Devourer - LLS - Q03 - Credit: Urn Placement [DNT]"] = {
1257876,
},
["Semillas antiguas"] = {
1257878,
1257905,
1257906,
1276152,
1276516,
1276517,
},
["Máscara destrozada"] = {
1257882,
},
["[DNT]Self Vehicle Check"] = {
1257883,
},
["Machaque ancestral"] = {
1257895,
1257898,
},
["Engendrar pesar"] = {
1257902,
},
["Drink Cover (DNT)"] = {
1257907,
},
["Reventón de carne"] = {
1257908,
1257912,
},
["[DNT]How many Murloc inside"] = {
1257909,
},
["[DNT] Profession Check"] = {
1257910,
},
["[DNT]1 Murloc in bubble"] = {
1257911,
},
["[DNT]2 Murloc in bubble"] = {
1257918,
},
["Patógeno natosangre"] = {
1257927,
},
["Añadir martillo de herrero del Ventajo"] = {
1257929,
},
["Añadir piqueta de minero del Ventajo"] = {
1257930,
},
["Añadir sierra de mano de ebanista del Ventajo"] = {
1257931,
},
["Añadir cincel de artesano del Ventajo"] = {
1257932,
},
["Añadir pala de peón del Ventajo"] = {
1257933,
},
["[DNT] Gold Enemy Stun"] = {
1257934,
},
["[DNT] 12.0 Z2 - Local 08 - Q05 - Bindings Released KC"] = {
1257935,
},
["¡Un festín!"] = {
1257937,
1264415,
},
["[DNT] Gold Enemy Flying"] = {
1257938,
},
["[DNT]10 Murloc in bubble"] = {
1257939,
},
["Tormento del Vacío"] = {
1257940,
},
["Curar infección de natosangre"] = {
1257941,
},
["Toque del archimago"] = {
1257942,
1257947,
1257950,
1258036,
1258134,
},
["Gólem vil"] = {
1257949,
},
["Añadir válvula de vapor de prueba triple"] = {
1257951,
},
["Añadir planos de científico loco"] = {
1257952,
},
["Añadir cableado eléctrico de seguridad"] = {
1257953,
},
["Añadir consola de control de Mecandria"] = {
1257954,
},
["Añadir palanca pegajosa"] = {
1257955,
},
["Añadir palanca turbo pro de doble acción"] = {
1257956,
},
["Añadir medidor mecánico"] = {
1257957,
},
["Añadir medidor mecánico dual"] = {
1257958,
},
["Añadir pistones vivaces"] = {
1257959,
},
["Añadir correa de transmisión recia"] = {
1257960,
},
["Añadir farol brillazul"] = {
1257961,
},
["Añadir dispositivo mecánico Z-205"] = {
1257962,
},
["Añadir piñón de máquina bien engrasado"] = {
1257963,
},
["Añadir acople eléctrico improvisado"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Añadir estación de carga en miniatura"] = {
1257966,
},
["Toque de hierba"] = {
1258402,
},
["Añadir dispositivo de almacenamiento y mantenimiento galvánico"] = {
1257967,
},
["Añadir silla colgante de flor primaveral"] = {
1257968,
},
["Borrón"] = {
1257982,
1257983,
},
["Energía naciente"] = {
1257984,
},
["Manterrangual"] = {
1257986,
},
["Invocar águila Vilrama"] = {
1258005,
},
["Refrenar"] = {
1258006,
1258007,
1258008,
},
["[DNT] Runic Binding Visual"] = {
1258012,
},
["{DNT} Teleport to Foundation Hall"] = {
1258013,
},
["Recitando palabras"] = {
1258014,
1258051,
},
["Bendición de loa"] = {
1258017,
},
["Poder floral"] = {
1258018,
},
["[DNT] Accept"] = {
1258022,
},
["Lokura de kafa"] = {
1258023,
},
["Incense Smoke Cloud [DNT]"] = {
1258024,
},
["[DNT]3 Murloc in bubble"] = {
1258025,
},
["[DNT]4 Murloc in bubble"] = {
1258026,
},
["[DNT]5 Murloc in bubble"] = {
1258027,
},
["[DNT]6 Murloc in bubble"] = {
1258028,
},
["[DNT]7 Murloc in bubble"] = {
1258031,
},
["[DNT]8 Murloc in bubble"] = {
1258034,
},
["[DNT]9 Murloc in bubble"] = {
1258035,
},
["[DNT] Boss 4 RP - Breath Channel"] = {
1258040,
},
["Asalto de enjambre"] = {
1258042,
1258052,
},
["[DNT] Boss 4 RP - Missile Area Units"] = {
1258048,
1258056,
},
["Carrying a Fish [DNT]"] = {
1258049,
},
["Portal: Argus to Voidstorm [DNT]"] = {
1258057,
},
["[DNT] Boss 4 RP - Stomp w/FX"] = {
1258061,
},
["War Within Catch Up Teleport Cover (DNT)"] = {
1258062,
},
["[DNT] Kafanated Wyvern - Summon 01"] = {
1258066,
},
["[DNT] Kafanated Wyvern - Maintain Summons 01"] = {
1258067,
},
["Efecto visual"] = {
1258068,
1258632,
1267005,
1268702,
1268715,
1268717,
1268720,
1268721,
1268723,
1268724,
1268726,
1268728,
1268732,
1268734,
1268736,
1268737,
1268738,
1268739,
1268743,
1268745,
1268746,
1268748,
1268751,
1268753,
1268754,
1268757,
1268758,
1268761,
1268762,
1268763,
1268765,
1268767,
1268768,
1268931,
1268934,
1268935,
1268937,
1268938,
1268940,
1268942,
1268943,
1268944,
1268945,
1285032,
1285155,
1291778,
1294468,
1294475,
1300789,
},
["[DNT] Kafanated Wyvern - Summon 02"] = {
1258069,
},
["[DNT] Kafanated Wyvern - Maintain Summons 02"] = {
1258070,
},
["Untando"] = {
1258071,
},
["Arator Teleport (DNT)"] = {
1258073,
},
["Celo del Vacío"] = {
1258074,
},
["[DNT] Wyvern Anim Replacements"] = {
1258075,
},
["Establecer valor de necesidad"] = {
1258076,
},
["Profanar cadáveres"] = {
1258077,
},
["[DNT] Too Kafa Krazed"] = {
1258083,
},
["Robar sombra"] = {
1258086,
},
["Reconstitución sobrenatural"] = {
1258092,
1258093,
1258095,
1258096,
1258097,
1258098,
},
["Trozo de hielo"] = {
1258099,
},
["[dnt] Runic Locks Bind Idago Right Hand"] = {
1258100,
},
["[DNT] Delay While Moving - 2 sec"] = {
1258101,
},
["[DNT] Delay While Moving - 3 sec"] = {
1258102,
},
["[DNT] Delay While Moving - 1.5 sec"] = {
1258103,
},
["[DNT] Delay While Moving - 2.5 sec"] = {
1258104,
},
["[DNT] Create  Square- Area Area-Trigger"] = {
1258105,
},
["[dnt] Runic Locks Bind Idago Left Hand"] = {
1258107,
},
["Elegido de Dundun"] = {
1258112,
},
["[dnt] Generic - ArtDualLoop - Neck Down - Looping (DAS)"] = {
1258115,
},
["[DNT]Knockback"] = {
1258116,
},
["[DNT]Tornado cosmic visual"] = {
1258117,
},
["Cada palo que aguante su vela"] = {
1258120,
},
["Housing Teleport (DNT)"] = {
1258123,
1258196,
1263365,
},
["Trampa elegida: Vacío"] = {
1258124,
},
["[DNT] WTF JUST END ALREADY"] = {
1258125,
},
["Trampa elegida: humo"] = {
1258126,
},
["Trampa elegida: arena"] = {
1258127,
},
["[DNT][No Visual]All Tornado despawn time"] = {
1258130,
},
["[DNT] Run Script to Pick Trap Delivery"] = {
1258132,
},
["Viento fusionado"] = {
1258140,
},
["[DNT] Send Event - Q0405 Complete"] = {
1258141,
},
["[DNT] Scale for Arator"] = {
1258143,
},
["Saw Content Tutorial (DNT)"] = {
1258144,
},
["Crítica de tres estrellas"] = {
1258145,
},
["Crítica de una estrella"] = {
1258146,
},
["Portal de pavor"] = {
1258147,
1258157,
1258167,
},
["Chakram de viento"] = {
1258148,
1258152,
1258160,
},
["¡Bofetón!"] = {
1258149,
},
["Dibujar círculo del ritual"] = {
1258151,
1258156,
},
["[DNT] Boss 1 RP Stalker Cosmetics"] = {
1258155,
},
["[DNT] Boss 1 RP Caster Cosmetics"] = {
1258165,
},
["Embate con salto"] = {
1258168,
1258173,
},
["Engendrar remordimiento"] = {
1258175,
},
["Decline Offer (DNT)"] = {
1258182,
},
["[DNT] Boss 1 Heavy Cosmetics"] = {
1258183,
},
["Cosmetic - Generic - AttackSpecial"] = {
1258184,
},
["[DNT]Summon LT"] = {
1258185,
1258186,
},
["Engendrar sentimiento de pérdida"] = {
1258194,
},
["Dummy Spell (DNT)"] = {
1258195,
},
["[DNT]Pop!"] = {
1258198,
},
["[DNT] - Add soup item after delay"] = {
1258203,
1258204,
},
["12.0.5 Event - Prop Hunt - Funiture - Anchor"] = {
1258208,
},
["[DNT] [AUTOGEN] Collect Sandy Vulpera Banner - do not use - duplicate"] = {
1258211,
},
["Añadir mesa cuadrada del Ventajo pequeña"] = {
1258212,
},
["Añadir calavera codiciada de campeón ogro"] = {
1258213,
},
["[DNT]Boss RP Aura"] = {
1258221,
},
["Cell Line Middle"] = {
1258224,
1258225,
},
["Palo de maleficios Vilrama"] = {
1258230,
1258246,
1258247,
},
["Otra vez no"] = {
1258240,
},
["Kill Credit - Remember the Sunwell (NJS)"] = {
1258261,
},
["[DNT] Clean Up Summons"] = {
1258266,
},
["[DNT] Riding Yak - Task Complete"] = {
1258269,
},
["[DNT] Count Loot"] = {
1258271,
},
["Letanía de cólera ciega a la Luz"] = {
1258275,
1263721,
1263727,
},
["[DNT] Overkafanated Commands"] = {
1258276,
},
["¡Hora de planear!"] = {
1258280,
},
["¡Arriba! ¡Arriba!"] = {
1258281,
},
["¡Haz un giro completo!"] = {
1258282,
},
["Baliza de cólera ciega a la Luz"] = {
1258283,
1263725,
},
["On Endeavor [DNT]"] = {
1258287,
1291589,
1310347,
},
["[DNT] Clear Trap"] = {
1258321,
},
["[DNT] Boss Emote Clear"] = {
1258322,
},
["Moldeamiento de metal"] = {
1258334,
},
["[DNT] Send Event - Q0203 Accepted"] = {
1258335,
},
["Acaparador"] = {
1258337,
},
["[DNT] Send Event - Q0203 Complete"] = {
1258341,
},
["Huida de Durnholde"] = {
1258342,
1260571,
},
["Recompensa de grisgrís"] = {
1258346,
},
["Alivio abisal"] = {
1258347,
},
["[DNT] Self Ping"] = {
1258348,
},
["Eliminar atrezo"] = {
1258349,
},
["Sharpen Blade [DNT]"] = {
1258350,
},
["[DNT] Bonus Event Aura - Giant Node"] = {
1258351,
1258352,
},
["Eliminar buscadores"] = {
1258353,
},
["[DNT] Puppet Beams"] = {
1258354,
},
["[DNT] Overkafanated Spline 01 - Alliance"] = {
1258355,
},
["[DNT] Overkafanated Spline 02 - Alliance"] = {
1258356,
},
["Afilando hoja"] = {
1258357,
1258405,
},
["Invocar señuelo de canto de pájaro"] = {
1258358,
},
["Iniciar a los loa"] = {
1258361,
1258363,
1258364,
1258368,
1261186,
1261188,
1261192,
},
["Trampa: canto de pájaro"] = {
1258362,
},
["[DNT] Tamed - Spline 01"] = {
1258370,
},
["[DNT] Tamed - Spline 02"] = {
1258371,
},
["[DNT] Lil' Exodar Aura Expired"] = {
1258382,
},
["Volver al castillo"] = {
1258383,
},
["Infección sobrecogedora"] = {
1258385,
},
["Rana enloquecida"] = {
1258386,
1258389,
},
["Maestría: Maestro armero"] = {
1258398,
},
["Aspecto del guepardo mejorado"] = {
1258407,
},
["Devolver libros"] = {
1258408,
1258415,
},
["Tajo tóxico"] = {
1258417,
},
["Añadir hacha de maderero del Ventajo"] = {
1258421,
},
["Marca de Llamarada radiante"] = {
1258422,
},
["Llamarada radiante"] = {
1258423,
1258424,
1258425,
1258427,
},
["Ascua radiante"] = {
1258426,
},
["Hoja atormentadora"] = {
1258432,
1258433,
},
["Golpe resquebrajador"] = {
1258435,
},
["Tajo de Perdición de Escarcha"] = {
1258439,
1258445,
1282170,
},
["Envilecimiento"] = {
1258440,
1258441,
1258442,
1258443,
1258444,
},
["Infusión nigromántica"] = {
1258448,
1259791,
},
["Vínculo inextinguible"] = {
1258454,
1258455,
1258456,
1258457,
1277258,
},
["Golpes de putrefacción"] = {
1258458,
1258459,
1262929,
1262930,
},
["Salpicadura de añublo"] = {
1258469,
1258470,
1259116,
1259155,
1282147,
},
["Esprint desgarbado"] = {
1258473,
},
["Teletransporte al Punto de la Fundadora"] = {
1258476,
},
["Draga de la Ciénaga del Pavor"] = {
1258479,
},
["Teletransporte a Costas del Ventajo"] = {
1258484,
},
["Aspecto de la tortuga mejorado"] = {
1258485,
},
["Agarre de Lodomugre"] = {
1258488,
},
["[dnt] Channel: Shadowlava Beam to Target"] = {
1258491,
},
["Hold Barrel [DNT]"] = {
1258492,
1258497,
},
["Siguiente silbido"] = {
1258493,
1258566,
},
["Succión marchitante"] = {
1258498,
1260742,
1261329,
},
["Barril"] = {
1258500,
},
["Rugido gutural"] = {
1258509,
},
["[DNT]Blind Ping"] = {
1258515,
},
["[DNT]Blind Trigger"] = {
1258516,
},
["[dnt] Lost Revantusk Reverse Cast - Channeled"] = {
1258517,
},
["Explosión devoradora"] = {
1258521,
1320906,
},
["[DNT] Bloody Explosion"] = {
1258524,
1318456,
},
["Cancelar Primeros auxilios"] = {
1258532,
},
["Impregnador de Vacío volátil"] = {
1258535,
},
["Entrar en el modo historia de la banda Aguja del Vacío"] = {
1258536,
},
["Invocar vermis"] = {
1258537,
1258538,
1258540,
},
["[DNT] Channel: Infuse Area With Shadow"] = {
1258542,
},
["Joyas preciosas"] = {
1258544,
},
["[dnt] Channel: Shadow Beam to Target"] = {
1258553,
},
["Ataque sorpresa"] = {
1258556,
},
["Do Not use Test"] = {
1258557,
},
["[DNT] Zoom Camera"] = {
1258568,
},
["Celestial Pezuña Trueno"] = {
1258573,
},
["Celestial dorado por la tormenta"] = {
1258574,
},
["[DNT] Vehicle Ping Test"] = {
1258584,
},
["Maleficio necrótico"] = {
1258590,
1258604,
1258845,
},
["Campo de restricción"] = {
1258595,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Current Target"] = {
1258600,
},
["¡Matanza!"] = {
1258601,
1258616,
},
["[dnt] Channel Aura on Self: Hold Elaborate Shadow"] = {
1258607,
},
["Maldición de Fríosombra"] = {
1258609,
},
["Indumentaria: Equipo de batalla de guardia superior del Triunvirato"] = {
1258612,
},
["Repulsión contundente"] = {
1258613,
1292135,
1320887,
},
["Indumentaria: Ropas del conservatorio olvidado"] = {
1258614,
},
["[PH] Attacker Aura - Heating Up - Tree A"] = {
1258615,
},
["Indumentaria: Atavío de buscador de la Luz de Eredath"] = {
1258617,
},
["¡Muy gruñón!"] = {
1258618,
1282633,
},
["Mención de la Corte de los Cosechadores"] = {
1258627,
},
["Mención de la Cacería Salvaje"] = {
1258629,
},
["Veneno voraz"] = {
1258630,
},
["Mención del Ejército Inmortal"] = {
1258631,
},
["Mención de los Ascendidos"] = {
1258633,
},
["Mención de Ve'nari"] = {
1258634,
},
["Mención de los Declarados"] = {
1258635,
},
["Mención de la Corte de la Noche"] = {
1258636,
},
["Mención de la Corte de Ascuas"] = {
1258637,
},
["Zarcillos trituradores"] = {
1258639,
1258641,
1258649,
1258663,
1258781,
1258789,
},
["Mención de los Maestros de costura"] = {
1258642,
},
["Añadir biombo mecánico ineficaz"] = {
1258643,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging02_NonAnimated.m2"] = {
1258644,
1262492,
},
["Mención de Marasmius"] = {
1258645,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_BBQRoaster01.m2"] = {
1258646,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Plate01.m2"] = {
1258647,
},
["Mención del Avance de la Muerte"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Añadir cuadro \"Farol de Canción Eterna"] = {
1258651,
},
["Mención del Códice de los Archivistas"] = {
1258652,
},
["Mención de los Iluminados"] = {
1258653,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01_Void.m2"] = {
1258654,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04_Void.m2"] = {
1258655,
},
["Imbuido de Luz"] = {
1258659,
1258662,
},
["[DNT]Light Infused"] = {
1258664,
},
["Descomposición mortal"] = {
1258667,
},
["Remolinos turbulentos"] = {
1258668,
1258669,
1258671,
1258673,
1258676,
1258677,
},
["Luz del crescendo cósmico"] = {
1258672,
},
["[DNT] Dundun Explodes Enemy"] = {
1258680,
},
["[DNT] Summon Callum"] = {
1258741,
},
["[DNT] Summon Imperia"] = {
1258742,
},
["[DNT] Ping Callum"] = {
1258743,
},
["[DNT] Cancel Summons Aura"] = {
1258745,
},
["Descomposición espacial"] = {
1258749,
},
["Estallido de sanguijuelas"] = {
1258750,
},
["[DNT] Channel: Draw Shadow Missiles from Target"] = {
1258765,
},
["Lanzacalabazas"] = {
1258778,
1258782,
},
["[DNT] Maintain Anais Summon"] = {
1258790,
},
["[DNT] Summon Anais"] = {
1258792,
},
["Muro de olores"] = {
1258794,
},
["Embate tricéfalo"] = {
1258797,
1258799,
1264248,
1264249,
1300706,
1300707,
},
["Aprender facultad de combate"] = {
1258800,
1258801,
},
["Pirotigma ritual"] = {
1258806,
1258813,
1258823,
1262411,
1262421,
},
["[DNT] Reevaluate Treasure Hunt Criteria"] = {
1258807,
},
["Machaque descomunal"] = {
1258808,
1258809,
},
["Pingüinos emperadores gemelos"] = {
1258810,
1258811,
},
["Torrente de miseria"] = {
1258817,
1258820,
1258826,
},
["Inscripción del Vacío"] = {
1258818,
},
["[DNT] Kill Blingtron Summons"] = {
1258825,
},
["[DNT] Remove Control Metal"] = {
1258828,
1258835,
1258842,
},
["Hojas implacables"] = {
1258831,
1258833,
},
["Erupción rancia"] = {
1258834,
1258839,
},
["[dnt] Death Ping - 30m (DAS)"] = {
1258841,
},
["Cólera de magma"] = {
1258843,
},
["[DNT] Flag Intro"] = {
1258848,
},
["Té de flor fantasma con fruta solar"] = {
1258850,
},
["Asistente de correos"] = {
1258852,
},
["Torrente de punición"] = {
1258853,
},
["[DNT][No visual]Tidepiercer's Rush"] = {
1258857,
},
["Aceptación"] = {
1258861,
},
["Añadir ventana entramada con raíces"] = {
1258864,
},
["[DNT] Ping Tap List"] = {
1258868,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas01.m2"] = {
1258871,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas04.m2"] = {
1258875,
},
["[DNT] Hold Head"] = {
1258879,
},
["Frenado necrótico"] = {
1258884,
1258888,
},
["Tenacidad de Teldrassil"] = {
1258885,
},
["Sagacidad de Nordrassil"] = {
1258886,
},
["Presteza de Amirdrassil"] = {
1258887,
},
["Fuerza de Shaladrassil"] = {
1258890,
},
["Mareas pulsátiles"] = {
1258894,
1271380,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_EnergyFocus01.m2"] = {
1258896,
},
["[DNT] Conversation event"] = {
1258898,
1283914,
1283915,
1283916,
1283917,
},
["Colapso tectónico"] = {
1258899,
},
["Reparado"] = {
1258900,
},
["Añadir glorieta del Ventajo grande"] = {
1258902,
},
["Atracción de la muerte"] = {
1258904,
},
["[DNT] Make Taplist Cast Summon"] = {
1258910,
},
["[DNT] Summon Zapgut Gland @ Eel Dest"] = {
1258933,
},
["[DNT] Ping Taplist"] = {
1258934,
1284055,
1289159,
1316939,
},
["Transición de fase P2 -> P3"] = {
1258965,
},
["Desgarro fúngico"] = {
1258966,
},
["Agresividad concentrada"] = {
1258967,
1258968,
1258972,
1272261,
1290575,
1290576,
},
["Taeshalach"] = {
1258970,
},
["Picoastroso"] = {
1258975,
},
["Arsenal: lanzas de Odyn"] = {
1258983,
},
["Cosmetic - ChannelCastOmni Breakable (10.x)"] = {
1258991,
},
["[dnt] Send Missiles at Target - Void Cosmic - WIP - Channeled"] = {
1258993,
},
["12.0 Devourer - LLS - Q05 Failed Portal [DNT]"] = {
1258994,
},
["Agarre en picado"] = {
1258995,
1258996,
1258997,
1258998,
1259071,
},
["[DNT] Give Totem"] = {
1259000,
1259237,
},
["Flagelo de raptor"] = {
1259003,
1259017,
1259019,
1262293,
1262343,
1262361,
},
["[DNT] Murloc Wave Heroic"] = {
1259018,
},
["[DNT] Test Spires of Ascension"] = {
1259022,
},
["Invocación de falla"] = {
1259023,
},
["[DNT] Step"] = {
1259024,
1259084,
1259097,
1265499,
1315750,
1315751,
1315752,
1315753,
1315754,
},
["Trampa: muerte de canto de pájaro"] = {
1259031,
},
["[DNT] Auto Attack Anim"] = {
1259032,
},
["Arco infernal"] = {
1259047,
},
["Favorecido por Kulzi"] = {
1259061,
},
["[DNT] Cast Necromancy Omni"] = {
1259063,
},
["[DNT] Change PDEC"] = {
1259070,
1259423,
1259462,
1286081,
1286083,
},
["[DNT] Test Plaguefall"] = {
1259072,
},
["[DNT] Test Necrotic Wake"] = {
1259074,
},
["[DNT] Test Halls of Atonement"] = {
1259075,
},
["[DNT] Test De Other Side"] = {
1259076,
},
["[DNT] Test Sanguine Depths"] = {
1259077,
},
["[DNT] Make Vulnerable"] = {
1259078,
},
["[DNT] Face Player"] = {
1259079,
},
["[DNT] Activate Object"] = {
1259082,
},
["¡Zurra de Zed!"] = {
1259087,
1259088,
},
["[DNT]Summon 1"] = {
1259094,
1259098,
},
["[DNT]Summon 3"] = {
1259099,
},
["[DNT]Summon 5"] = {
1259100,
},
["Rito de agonía"] = {
1259102,
},
["Envolturas de locura cósmica"] = {
1259103,
1259153,
1263475,
},
["Marcador de celda"] = {
1259105,
1259106,
1259107,
1259117,
},
["[DNT] Replace Auto Attack"] = {
1259108,
},
["Embate fisurador"] = {
1259111,
1259112,
1259115,
},
["[DNT]Player Update Interaction"] = {
1259114,
},
["[DNT] Alnsight Cosmetic Alpha"] = {
1259121,
},
["Golpe partehuesos"] = {
1259122,
},
["Start Tailoring Missile [DNT]"] = {
1259123,
},
["Explosión de esporas primigenias"] = {
1259128,
1259130,
},
["¡Entrega de regalo!"] = {
1259131,
},
["Añadir lámpara colgante de mecánico de Minahonda"] = {
1259136,
},
["Añadir aplique de callejón de Minahonda"] = {
1259137,
},
["Añadir barril de Lunargenta"] = {
1259138,
},
["Añadir manzano de Elwynn"] = {
1259139,
},
["Sacar de la puerta"] = {
1259140,
},
["El último núcleo"] = {
1259144,
},
["[DNT] Bunny Stacking Aura"] = {
1259150,
1260625,
1282582,
},
["Unstick Ogre (DNT)"] = {
1259151,
},
["Plans (DNT)"] = {
1259152,
},
["Gambito de agente de desafíos"] = {
1259156,
},
["Envolviendo un regalo alegre"] = {
1259157,
},
["[DNT] Challenge Cancel"] = {
1259159,
},
["[DNT][No Visual]Water Jet"] = {
1259160,
1280320,
},
["Añadir manzano del Punto de la Fundadora"] = {
1259161,
},
["Añadir señal con resorte"] = {
1259162,
},
["Añadir fuente ancestral de Zul'Aman"] = {
1259163,
},
["Añadir pozo de agua Amani"] = {
1259164,
},
["Añadir lámpara de mesa elegante"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Añadir aro trol purificado"] = {
1259167,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack05.m2"] = {
1259168,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle02.m2"] = {
1259169,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle03.m2"] = {
1259170,
},
["[DNT] Control Metal Foozle"] = {
1259177,
1264203,
},
["[DNT] Puppeteered"] = {
1259178,
1260020,
1260054,
1264015,
1264284,
1265083,
},
["[DNT] Q02 A+B Complete"] = {
1259179,
},
["\"Cabezazo\" de ogro"] = {
1259180,
},
["Haranir - Raza aliada - Sin montura"] = {
1259181,
},
["Ráfaga criogénica"] = {
1259185,
1259187,
1259188,
1259198,
1259199,
1259202,
},
["Teletransporte a: Ciudad de Lunargenta"] = {
1259190,
},
["Destroy Envelope (DNT)"] = {
1259191,
},
["Portal: Ciudad de Lunargenta"] = {
1259194,
1259200,
},
["Cama nido dracónica"] = {
1259195,
},
["Efecto de portal: Ciudad de Lunargenta"] = {
1259201,
},
["[DNT] Fatal Strike - Knockback"] = {
1259203,
},
["Transición de fase P4: estado fallido"] = {
1259204,
},
["Zona criogénica"] = {
1259205,
1264695,
},
["Oleada de zedling"] = {
1259206,
},
["Vadeo de fase"] = {
1259207,
},
["Highlight Whirling Surge (DNT)"] = {
1259208,
},
["Reanimación vil"] = {
1259209,
},
["Golpe fingido"] = {
1259210,
},
["Invocar orbes Sagrados"] = {
1259211,
},
["Highlight Surge Forward (DNT)"] = {
1259214,
},
["Highlight Skyward Ascent (DNT)"] = {
1259215,
},
["[DNT] Fatal Strike - Jump Charge"] = {
1259217,
},
["Descarga de la Devoración"] = {
1259218,
},
["[DNT] Fatal Strike - Jump Charge 02"] = {
1259219,
},
["Recuperar cabezas de gnarldin"] = {
1259222,
},
["Guardia glacial"] = {
1259223,
},
["Generic - No Healing Passive"] = {
1259224,
},
["Guardia concentrada"] = {
1259226,
1259254,
1259256,
1259279,
1259288,
1278754,
},
["Emisión umbría"] = {
1259227,
},
["Poder arrebatado"] = {
1259230,
},
["Tienda de mercado de Valdrakken"] = {
1259233,
},
["Alfombra circular dracónica"] = {
1259247,
},
["Acceder a fase B"] = {
1259248,
},
["En la fase B"] = {
1259249,
},
["[dnt] Boss Pull Ping AoE Ping (DAS)"] = {
1259250,
},
["Añadir torre Tesla gnómica"] = {
1259251,
},
["Añadir bolsa con broche lunar"] = {
1259252,
},
["Añadir lámpara de mesa del Incontinental"] = {
1259253,
},
["En la fase C"] = {
1259258,
},
["Acceder a la fase C"] = {
1259259,
},
["Heridas ulceradas de Vacío"] = {
1259260,
1259402,
},
["En la fase D"] = {
1259261,
},
["Acceder a la fase D"] = {
1259262,
},
["Chafarote del Frontal de la Muerte"] = {
1259264,
1259504,
},
["Golpes espectrales"] = {
1259270,
1259274,
},
["Arcanocristal ligeramente estabilizado"] = {
1259273,
1259503,
},
["Tónico sanador de emergencia"] = {
1259276,
1259508,
},
["Punto débil sin protección"] = {
1259278,
},
["Ampolla golpeveloz del Frontal de la Muerte"] = {
1259280,
1259591,
},
["Portal to the Isle of Thunder [DNT]"] = {
1259281,
},
["[DNT] Grant Item"] = {
1259282,
1299787,
},
["Terror del alma-mundo"] = {
1259283,
},
["Wind Cast [DNT]"] = {
1259285,
},
["Recuperación lenta"] = {
1259287,
},
["Inyección Cósmica"] = {
1259291,
},
["Mirada final de Vaelgor"] = {
1259293,
},
["[DNT]Vehicle Tracking Aura"] = {
1259295,
1259296,
},
["Orbes de medianoche"] = {
1259298,
},
["Añadir candelabro de hierro del Ventajo"] = {
1259312,
},
["Cinta del Peregrino"] = {
1259314,
},
["Añadir candelabro de hierro bajo del Ventajo"] = {
1259315,
},
["Añadir pérgola de Orgrimmar dentada pequeña"] = {
1259316,
},
["Tentación de caminafallas"] = {
1259317,
},
["Añadir canoa de las Costas del Ventajo"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Añadir urna antigua purificada"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Zona celestial"] = {
1259328,
1259329,
},
["[Do Not Use][testing]"] = {
1259331,
},
["[DNT] Ready State Anim"] = {
1259346,
},
["[DNT] Ping Zul'jarra Encounter Complete RP"] = {
1259350,
},
["[DNT] Summon Podlings"] = {
1259358,
},
["Rocamusgo grande"] = {
1259363,
1259366,
1266200,
},
["Trono dorado de Valdrakken"] = {
1259369,
},
["[DNT] Transform: Knight Anais"] = {
1259383,
},
["Cerca de Valdrakken"] = {
1259384,
},
["Poste de cerca de Valdrakken"] = {
1259386,
},
["Telescopio de Thaldraszus"] = {
1259404,
},
["Trozos de cristal"] = {
1259409,
1259413,
},
["Añadiendo pedazo"] = {
1259415,
},
["Asfixia en espiral"] = {
1259418,
1259419,
1259425,
1259426,
},
["[DNT] TESTER SPELL"] = {
1259420,
},
["Literatura del Vuelo Azul"] = {
1259422,
},
["Rostro de escarcha"] = {
1259424,
},
["Montón de bienes robados"] = {
1259427,
},
["Indumentaria: Atavío de pluma de fuego"] = {
1259428,
},
["Literatura del Vuelo Rojo"] = {
1259429,
},
["Indumentaria: Alas de duende dardo"] = {
1259430,
},
["Despertar de depredador"] = {
1259431,
},
["Literatura del Vuelo Verde"] = {
1259433,
},
["[DNT] Create Icy Patch"] = {
1259437,
},
["Barril con franjas de Valdrakken"] = {
1259441,
},
["Cortando en pedazos"] = {
1259446,
},
["Pasar del té"] = {
1259447,
},
["[DNT] Sense Callum"] = {
1259450,
},
["Cajón de almacenamiento de Valdrakken"] = {
1259451,
},
["Víctima con salud baja"] = {
1259453,
},
["Pista de hielo"] = {
1259456,
},
["Buscar la oportunidad"] = {
1259457,
},
["Mobiliario"] = {
1259458,
},
["Cajón de almacenamiento de Valdrakken largo"] = {
1259461,
},
["[DNT] Imperia Teleport Away"] = {
1259463,
},
["[DNT] Transform: Void Teleport"] = {
1259464,
},
["Subidón intensificado"] = {
1259465,
},
["Trampa desarmada"] = {
1259467,
},
["Indumentaria: Observador celestial"] = {
1259468,
},
["[DNT] Mail Countdown"] = {
1259470,
},
["Trampa rearmada"] = {
1259472,
1259706,
},
["Colección: alas del despertar"] = {
1259474,
},
["Ruego de fragmento de cielo"] = {
1259475,
1259476,
},
["Respuesta rápida"] = {
1259480,
},
["Dados de hueso de dragón"] = {
1259481,
},
["Colección: cascarabolsas de bebé múrloc"] = {
1259484,
},
["Zona helada"] = {
1259488,
},
["[PH] Summon Attacker Red (Ice)"] = {
1259490,
},
["Acero titilante"] = {
1259492,
1259493,
},
["Duelista experto"] = {
1259498,
},
["Violencia creciente"] = {
1259499,
},
["Carga fracturada"] = {
1259500,
},
["Play RTC: CH 1 Q02 Lady Liadrin and Lothemar (RRN) OLD DONT USE"] = {
1259501,
},
["Play RTC: CH 1 Q03 The Snakes Retreat (RRN)"] = {
1259505,
},
["Prop Hunt - Get Furniture - [Planter]"] = {
1259507,
1259509,
},
["Prop Hunt - Get Furniture - [BE Table 06]"] = {
1259510,
},
["Prop Hunt - Get Furniture - [BE Table 01]"] = {
1259511,
},
["Prop Hunt - Get Furniture - [Chest]"] = {
1259512,
},
["Prop Hunt - Get Furniture - [Easel]"] = {
1259513,
},
["Prop Hunt - Get Furniture - [Chair]"] = {
1259514,
},
["Prop Hunt - Get Furniture - [Bench]"] = {
1259515,
1259524,
},
["Prop Hunt - Get Furniture - [Chaise]"] = {
1259516,
},
["Prop Hunt - Get Furniture - [Brazier]"] = {
1259517,
},
["Sombra del réquiem empíreo"] = {
1259518,
1264325,
1268775,
},
["Prop Hunt - Get Furniture - [Beanbag]"] = {
1259519,
},
["Prop Hunt - Get Furniture - [Book Stack]"] = {
1259520,
},
["Prop Hunt - Get Furniture - [Magic Bauble]"] = {
1259521,
},
["Prop Hunt - Get Furniture - [Storage Bag]"] = {
1259522,
},
["Prop Hunt - Get Furniture - [Stool]"] = {
1259523,
},
["Prop Hunt - Get Furniture - [Harp]"] = {
1259525,
},
["Prop Hunt - Get Furniture - [BLANK]"] = {
1259526,
1259527,
1259528,
1259571,
1259572,
1259573,
1259574,
1259575,
1259576,
1259577,
1259578,
1259579,
1259580,
1259581,
1259582,
1259583,
1259584,
1259585,
1259586,
1259587,
1259588,
1259589,
1259590,
1259592,
1259593,
1259594,
1259595,
1259596,
1259597,
1259598,
1259599,
1259600,
1259601,
1259602,
1259603,
1259604,
1259605,
1259606,
1259607,
1259608,
1259609,
1259610,
},
["Prop Hunt - Get Furniture - BE Grapes"] = {
1259529,
},
["Prop Hunt - Get Furniture - BE Wine Flute]"] = {
1259530,
},
["Prop Hunt - Get Furniture - BE Food Platter"] = {
1259531,
},
["Prop Hunt - Get Furniture - BE Dessert Platter"] = {
1259532,
},
["Prop Hunt - Get Furniture - BE Pitcher"] = {
1259533,
},
["Prop Hunt - Get Furniture - BE Bottle"] = {
1259534,
},
["Prop Hunt - Get Furniture - BE Candelabra"] = {
1259535,
},
["Prop Hunt - Get Furniture - BE Candle"] = {
1259536,
},
["Prop Hunt - Get Furniture - [BE Pillow]"] = {
1259537,
},
["Prop Hunt - Get Furniture - [BE Incense Burner]"] = {
1259538,
},
["Prop Hunt - Get Furniture - [BE Lantern]"] = {
1259539,
},
["Prop Hunt - Get Furniture - [BE Hourglass]"] = {
1259540,
},
["Prop Hunt - Get Furniture - [BE Scroll]"] = {
1259541,
},
["Prop Hunt - Get Furniture - [BE Scroll Stack]"] = {
1259542,
},
["Prop Hunt - Get Furniture - [BE Paint Pot]"] = {
1259543,
},
["Prop Hunt - Get Furniture - [BE Barrel]"] = {
1259544,
},
["Prop Hunt - Get Furniture - [BE Storage Jar]"] = {
1259545,
},
["Prop Hunt - Get Furniture - [BE Storage Jar 2]"] = {
1259546,
},
["Prop Hunt - Get Furniture - [BE Sack]"] = {
1259547,
},
["Prop Hunt - Get Furniture - [BE Sundial]"] = {
1259548,
},
["Prop Hunt - Get Furniture - [BE Book Row]"] = {
1259549,
},
["Libro de hechizos"] = {
1259550,
},
["Prop Hunt - Get Furniture - [NB Bottle]"] = {
1259551,
},
["Prop Hunt - Get Furniture - [NB Basket]"] = {
1259552,
},
["Prop Hunt - Get Furniture - [NB Basket 2]"] = {
1259553,
},
["Prop Hunt - Get Furniture - [NB Spellbook 2]"] = {
1259554,
},
["Prop Hunt - Get Furniture - [NB Book Pile]"] = {
1259555,
},
["Prop Hunt - Get Furniture - [NB Candy Jar]"] = {
1259556,
},
["Prop Hunt - Get Furniture - [NB Centerpiece]"] = {
1259557,
},
["Prop Hunt - Get Furniture - [NB Fence Post]"] = {
1259558,
},
["Prop Hunt - Get Furniture - [NB Floor Pillow]"] = {
1259559,
},
["Prop Hunt - Get Furniture - [NB Pastry]"] = {
1259560,
},
["Prop Hunt - Get Furniture - [NB Fruit Basket]"] = {
1259561,
},
["Prop Hunt - Get Furniture - [NB Harp]"] = {
1259562,
},
["Prop Hunt - Get Furniture - [NB Jewelry Box]"] = {
1259563,
},
["Prop Hunt - Get Furniture - [NB Lantern]"] = {
1259564,
},
["Prop Hunt - Get Furniture - [NB Platter]"] = {
1259565,
},
["Prop Hunt - Get Furniture - [NB Scrollbag]"] = {
1259566,
},
["Prop Hunt - Get Furniture - [NB Wine Cask]"] = {
1259567,
},
["Caza de atrezo - Conseguir mobiliario - [Lámpara de cristal]"] = {
1259568,
},
["Caza de atrezo - Conseguir mobiliario - [Olla de cocina]"] = {
1259569,
},
["Caza de atrezo - Conseguir mobiliario - [Caja de herramientas vacía]"] = {
1259570,
},
["Persecución letal"] = {
1259612,
1259613,
1259614,
},
["Expansión Cósmica"] = {
1259616,
1260022,
1260023,
1260075,
},
["Añadir guantes de camorrista de campeón"] = {
1259617,
},
["Dolencia Cósmica"] = {
1259618,
1260033,
},
["Protección atiborrada"] = {
1259620,
},
["Vara de entrenamiento de Polimorfia"] = {
1259625,
},
["[DNT]Bubble of Reclamation"] = {
1259627,
1259628,
1259629,
1261308,
},
["Señor de la Plaga Tyrannus"] = {
1259634,
},
["Reunir refuerzos"] = {
1259635,
},
["Cautivo huido"] = {
1259637,
},
["[DNT] Magnetic Object Turn-in Self-Ping"] = {
1259639,
},
["[DNT] Magnetic Object Grant Credit"] = {
1259640,
},
["[DNT] Magnetic Object Deposit Visual"] = {
1259643,
},
["Tormentas de almas"] = {
1259651,
1259661,
1259663,
1259664,
1259665,
},
["Asado real imposible"] = {
1259654,
},
["Filete thalassiano"] = {
1259655,
},
["Frenesí de flora"] = {
1259660,
},
["Tina de los Manantiales del Peñascal"] = {
1259673,
},
["Banco atornillado oxidado"] = {
1259675,
},
["Cofre de almacenamiento con ruedas trituradoras"] = {
1259681,
},
["Vacío arremolinado"] = {
1259685,
},
["Caballo de arenero"] = {
1259687,
},
["Réplica de cápsula de estasis de máquina del despertar"] = {
1259690,
},
["Entrando en la realidad"] = {
1259711,
},
["Aplique colgante de Dornogal"] = {
1259715,
},
["Play RTC: Ch 1 Q08 Zul'jarra Brings Down the Wind (DNT)"] = {
1259717,
},
["Balista bendita por el sol"] = {
1259720,
},
["Fila de luces goblins ostentosas"] = {
1259724,
},
["Pasando el rato con Ani"] = {
1259760,
1259763,
},
["Llegar a la catarata con Ani"] = {
1259770,
},
["Réplica de cápsula de taladro de los Yermos Ruinosos"] = {
1259778,
},
["Contenedores de mercado de las Tierras de la Forja"] = {
1259784,
},
["Montar caballo de arenero"] = {
1259787,
},
["Doblegar escudo"] = {
1259788,
},
["Árbol quemado"] = {
1259793,
},
["Estantería de Dornogal"] = {
1259796,
},
["Invocar acechador cautivo"] = {
1259797,
},
["[DNT] Rally the Shadowguard"] = {
1259798,
1259800,
},
["Cofre de almacenamiento del Lagar"] = {
1259805,
},
["Periodic Attack (DNT)"] = {
1259806,
},
["Preparación de pruebas del acto 1"] = {
1259808,
},
["[DNT] Tree - Alive"] = {
1259809,
},
["Tótem destrozado"] = {
1259810,
},
["Pestilencia practicada"] = {
1259811,
},
["Frenesí tocado por Aln"] = {
1259814,
1259819,
},
["Fragmentos de alma potentes"] = {
1259815,
},
["Mesa del Foldefrey"] = {
1259818,
},
["Tierra perturbada"] = {
1259820,
},
["[DNT]Despawn Timer"] = {
1259828,
},
["[DNT] Summon Pinata"] = {
1259835,
},
["[DNT] Pinata Timer"] = {
1259836,
},
["[DNT] Sling-a-ma-jig Aura Maintain"] = {
1259837,
},
["Semillas de destrucción"] = {
1259838,
},
["Añadir silla con gemas de Lunargenta"] = {
1259841,
},
["Añadir banco de Lunargenta"] = {
1259843,
},
["Añadir poste de cerca de Lunargenta"] = {
1259844,
},
["Añadir catre sin'dorei"] = {
1259847,
},
["Añadir puerta principal de las Costas del Ventajo"] = {
1259849,
},
["Simulación plateada"] = {
1259851,
},
["[DNT] Challenge 01 Tracking"] = {
1259868,
},
["[DNT] Challenge 02 Tracking"] = {
1259871,
},
["[DNT] Challenge 03 Tracking"] = {
1259873,
},
["[DNT] Challenge 04 Tracking"] = {
1259874,
},
["[DNT] Challenge 05 Tracking"] = {
1259875,
},
["[DNT] Challenge 06 Tracking"] = {
1259877,
},
["[DNT] Challenge 07 Tracking"] = {
1259878,
},
["[DNT] Challenge 08 Tracking"] = {
1259879,
},
["[DNT] Challenge 09 Tracking"] = {
1259880,
},
["[DNT] Challenge 10 Tracking"] = {
1259881,
},
["Tambores de ritual"] = {
1259882,
1259887,
1261451,
1262900,
},
["Zumo de ciruela espinosa"] = {
1259899,
1259901,
1259902,
1259926,
},
["[DNT] Teleport to Zuldazar"] = {
1259916,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["[DNT] Teleport to Zim'Torga"] = {
1259920,
},
["[DNT] Teleport to Har'koa"] = {
1259924,
},
["Channel: Cosmic Void Breath [DNT]"] = {
1259927,
1259929,
1259931,
},
["Channel: Cosmic Void [DNT]"] = {
1259930,
},
["Flauta kaldorei"] = {
1259933,
1259934,
},
["Arcanocristal inestable"] = {
1259935,
},
["Inicio del modo desafío"] = {
1259952,
},
["Acrobacias Arcanas"] = {
1259978,
},
["[DNT] Air Control"] = {
1259982,
},
["Trigger Wrathion (DNT)"] = {
1259996,
},
["Gato saludador de la fortuna"] = {
1259999,
},
["Cerca algariana"] = {
1260005,
},
["Conversación sobre cocina con Ani"] = {
1260006,
},
["Enfoque funesto"] = {
1260008,
1260013,
},
["[DNT]Fortune's Waving Cat Expired"] = {
1260009,
},
["Prop Hunt - Player Aura - Player - Detect Hider (Practice)"] = {
1260011,
},
["Haces umbríos"] = {
1260015,
1260028,
1260029,
1260030,
1260204,
1266016,
1266017,
1266019,
1266021,
},
["Cheer Ani On EAB - [DNT]"] = {
1260016,
},
["Animar a Ani"] = {
1260017,
},
["Contragolpe de simulación"] = {
1260018,
1260019,
},
["Persecución más presta"] = {
1260021,
},
["[DNT][No Visual]Cancel Aura"] = {
1260025,
},
["[DNT] Personal Phase Aura - Mor'duun Fight"] = {
1260032,
},
["Poste de cerca algariano"] = {
1260044,
},
["[DNT] Level 80 Skip"] = {
1260045,
},
["Rugido primordial"] = {
1260046,
1260052,
},
["[DNT] Coiling Suffication - Blocker"] = {
1260047,
},
["[DNT] Stay Awhile Aura"] = {
1260049,
1277522,
1277524,
},
["Poliedro pentáureo del profesor"] = {
1260050,
},
["[DNT] Phase 1 Skip"] = {
1260051,
},
["Ani Jump [DNT]"] = {
1260056,
},
["Añadir aplique dracónico"] = {
1260067,
},
["Añadir horno de Valdrakken"] = {
1260068,
},
["Añadir cuenco de escriba dracónico"] = {
1260069,
},
["Añadir grimorio de los cinco Vuelos"] = {
1260070,
},
["Añadir cerca de Lunargenta"] = {
1260071,
},
["Añadir puerta principal de Lunargenta"] = {
1260072,
},
["[DNT] Netherstorm Horde Dresser"] = {
1260074,
},
["[DNT] Netherstorm Horde Chest"] = {
1260077,
},
["[DNT] Netherstorm Horde Crate"] = {
1260078,
},
["Flor protegida por la Luz"] = {
1260084,
1260195,
},
["[DNT]Tidepiercer's Rush"] = {
1260085,
},
["[DNT] Netherstorm Horde Barrel"] = {
1260087,
},
["Cataclismo de falla"] = {
1260088,
1260247,
1263843,
},
["[DNT] Caught Creature - Cosmetic Aura"] = {
1260090,
1294678,
},
["Ventana ocre octagonal"] = {
1260096,
},
["[DNT] Event Delay Push"] = {
1260098,
1260099,
},
["Candelabros de Gundargaz"] = {
1260172,
},
["Potenciación inestable"] = {
1260173,
1305774,
},
["[DNT] Drink Potion"] = {
1260211,
1260232,
1265375,
},
["Alfombra enmarcada de Dornogal"] = {
1260215,
},
["Añadir cajón de almacenamiento con placas oxidadas abierto"] = {
1260218,
},
["Añadir restos de comida a domicilio de Minahonda"] = {
1260219,
},
["Añadir colmillo de pie del Ventajo"] = {
1260220,
},
["Añadir cama de piedra de Kharanos"] = {
1260221,
},
["Añadir poste de luz Forjatiniebla"] = {
1260222,
},
["Protección de Jaina"] = {
1260225,
1260233,
1260242,
},
["[DNT] Air Control - Brake"] = {
1260231,
},
["Versatilidad de belicista"] = {
1260237,
},
["Recuperando abalorio"] = {
1260239,
},
["Añadir ropero enano ornamental"] = {
1260241,
},
["Ídolo de dardorrana fétida"] = {
1260244,
1260522,
1260734,
},
["Recuperando fuerza"] = {
1260245,
1260302,
},
["Distinción de belicista"] = {
1260249,
},
["Medidor de respiración - Reducir"] = {
1260252,
1293688,
},
["Medidor de respiración - Aumentar"] = {
1260253,
},
["Polvo embellecedor para tontos de Griftah"] = {
1260254,
},
["Bandera de seguimiento"] = {
1260255,
},
["Libro de sangre de los Descoronados"] = {
1260257,
1260258,
},
["Insignia iridiscente de capitán forestal"] = {
1260265,
},
["Disparo trucado golpeplata"] = {
1260266,
},
["Cosecha de la noche"] = {
1260271,
},
["Cenizas de inspiración"] = {
1260272,
},
["Añadir estofado qalashi"] = {
1260274,
},
["Añadir incensario de humo solar"] = {
1260275,
},
["Añadir silla de rellano del Ventajo"] = {
1260276,
},
["Añadir colgante trol purificado"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Paciente cero"] = {
1260285,
},
["Tromba Cósmica"] = {
1260286,
1260290,
1260301,
1260306,
1260741,
1263393,
1263614,
1263632,
},
["Forzando"] = {
1260304,
},
["Experimentar historia como trol"] = {
1260305,
1261109,
1261150,
1281858,
1281859,
1281860,
},
["Tirachinas"] = {
1260309,
1260487,
1260575,
},
["Enviar manacita"] = {
1260310,
},
["Enviar vantacita"] = {
1260311,
},
["Dummy - Consume Reagents [DNT]"] = {
1260314,
1260496,
},
["Demasiado pesado para patearlo"] = {
1260315,
},
["¡Estira el elástico!"] = {
1260317,
1260318,
1260486,
1260570,
},
["Asiento puf de Minahonda"] = {
1260326,
},
["Alfombra de piel de zhebra"] = {
1260328,
},
["[DNT] Boss Corpse Phase Shift"] = {
1260329,
},
["Bandeja de frutaflor de Valdrakken"] = {
1260331,
},
["[DNT] Netherstorm Horde Wagon"] = {
1260332,
},
["Bandeja de costillas de brúfalo"] = {
1260333,
},
["Plato de fideos con menta y caramelo"] = {
1260334,
},
["[DNT] Air Control - Forward Nudge"] = {
1260336,
},
["Bandeja de langosta al estilo de Boralus"] = {
1260337,
},
["Recalibrador atómico desactivado"] = {
1260349,
},
["Megabobina Tesla gnómica"] = {
1260352,
},
["Reptador de arboleda incólume"] = {
1260354,
},
["Eco de Aln'sharan"] = {
1260356,
},
["[DNT] Cancel sit in bench vehicle"] = {
1260357,
},
["Añadir silla de piedra Forjatiniebla"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Añadir blandón de señales de Reposo Alado"] = {
1260363,
},
["Añadir lámpara colgante de Valdrakken"] = {
1260364,
},
["Añadir poste de luz de Valdrakken"] = {
1260365,
},
["Añadir caldera colgante de Valdrakken"] = {
1260366,
},
["Bocanada de aire"] = {
1260398,
},
["Pulmones llenos"] = {
1260411,
},
["Sol artificial en miniatura de Mecandria"] = {
1260425,
},
["¡A la superficie!"] = {
1260426,
},
["Tajo dimensional"] = {
1260427,
1260448,
1260482,
1260506,
1260513,
1260838,
1260839,
},
["[DNT] Ritual Teleport - Interact"] = {
1260428,
},
["Exacción divina"] = {
1260429,
},
["[DNT] Ritual Teleport - Apply Root + Stun"] = {
1260430,
},
["[DNT] Ritual Teleport - Teleport"] = {
1260431,
1260471,
},
["[DNT] Ritual Teleport - Maintain Summon"] = {
1260434,
},
["[DNT] Ritual Teleport - Ride Vehicle, Reverse Cast"] = {
1260435,
},
["[DNT] Ritual Teleport - Ride Vehicle, Aura"] = {
1260436,
},
["[DNT] Ritual Teleport - Summon"] = {
1260442,
},
["[DNT] Ritual Teleport - Cancel All + Teleport"] = {
1260447,
},
["[DNT]Water Higher"] = {
1260457,
},
["Alfombra roja de Dazar'alor"] = {
1260458,
},
["Visión de la nada"] = {
1260459,
},
["[DNT] Ritual Teleport - Maintain Vis on Passenger"] = {
1260466,
},
["[DNT] Ritual Teleport - Shortsighted Darkness"] = {
1260467,
},
["[DNT] Ritual Teleport - Cancel All"] = {
1260472,
},
["[DNT] Chisel Bunny Cosmetic"] = {
1260473,
},
["[DNT] Ritual Teleport - Take Chisel, AICast"] = {
1260474,
},
["Tapiz Zanchuli"] = {
1260475,
},
["Aceptar el regalo"] = {
1260476,
},
["Regresomática de Umbric"] = {
1260477,
},
["[DNT] Sling-a-ma-jig Aura Cancel"] = {
1260479,
},
["[DNT] Fling Enemy Visual"] = {
1260481,
1260488,
1260573,
},
["Semilla rutaani verdeante"] = {
1260483,
},
["Cronobendición"] = {
1260484,
},
["Tambor ritual Zandalari"] = {
1260485,
},
["Squishable Stompable Aura [DNT]"] = {
1260489,
},
["Lámpara de cráneo de fuego Zandalari"] = {
1260492,
},
["[DNT] Callum Conditional Name"] = {
1260493,
},
["Purple Smoke Bubbly [DNT]"] = {
1260499,
},
["Flag Tracking Quest and Push Loot [DNT]"] = {
1260500,
},
["Mascara pequeña de Bwonsamdi, loa de las tumbas"] = {
1260501,
},
["Poste de cerca de Zuldazar"] = {
1260508,
},
["[DNT] Teleport to Durnholde"] = {
1260521,
},
["[DNT]Wind Orb Controller"] = {
1260563,
},
["Cerca de Zuldazar"] = {
1260564,
},
["Golpe aojador"] = {
1260567,
1260744,
},
["Ciclos de energía"] = {
1260568,
},
["Viento succionador"] = {
1260569,
1260572,
1260594,
},
["Mesa Zandalari dorada"] = {
1260577,
},
["Vigor nigromántico"] = {
1260579,
1260746,
},
["[DNT] Talking Head: Scenario C1 S4"] = {
1260580,
},
["[DNT]Show Energy"] = {
1260582,
},
["Barril de Boralus"] = {
1260583,
},
["Cancelar Oleada volátil"] = {
1260587,
},
["Arañazo de gato"] = {
1260589,
},
["Pluma radiante"] = {
1260592,
1260615,
1265806,
},
["Cajón de transporte de los Valiente"] = {
1260593,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["Estante de Boralus"] = {
1260596,
},
["Embate de espíritu"] = {
1260597,
},
["¡Entrega nevada!"] = {
1260598,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Leona Returns"] = {
1260613,
},
["Andanada Piroarcana"] = {
1260616,
},
["Aplazar elevado"] = {
1260619,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Desbloqueando consola..."] = {
1260622,
},
["[DNT] Set Worldstate value"] = {
1260623,
},
["Aterraescama salpicada de penumbra"] = {
1260627,
1260633,
1263141,
1263332,
},
["Hojas de alma"] = {
1260628,
},
["[DNT]Wind Gauntlet Off Visual Spell"] = {
1260629,
},
["Prontitud Vilrama"] = {
1260631,
},
["Impulso totémico"] = {
1260644,
},
["Aura de repulsión de pateo a gnomos"] = {
1260646,
},
["Gnome Punter Knockback Aura 01"] = {
1260649,
},
["Añadir forja de Ventormenta"] = {
1260651,
},
["Añadir archivo conjurado de la Guardia de Tirisfal"] = {
1260652,
},
["Añadir tienda Illidari"] = {
1260653,
},
["Añadir réplica del martillo de Khaz'goroth"] = {
1260654,
},
["Añadir vela grande de la Legión"] = {
1260655,
},
["Añadir vela pequeña de la Legión"] = {
1260656,
},
["Añadir réplica de La Crónica de los Tiempos"] = {
1260657,
},
["[DNT] Teleport to MyPoint"] = {
1260658,
},
["Añadir fuente cortante del Arcan'dor"] = {
1260659,
},
["Añadir fuente de la Aguja de la Noche"] = {
1260660,
},
["Añadir fuente de jardín de magistrix"] = {
1260661,
},
["[DNT] Gnome Punter Knockback Aura 02 - Knockback"] = {
1260662,
},
["Añadir muñeco de entrenamiento de Lunargenta"] = {
1260663,
},
["Añadir amuleto trol purificado"] = {
1260664,
},
["[DNT] Holiday Pole Visual"] = {
1260665,
},
["Creando la bola de nieve perfecta"] = {
1260672,
},
["Pirocosmos"] = {
1260673,
},
["Xal'atath"] = {
1260687,
},
["Picadora de Brennadam"] = {
1260691,
},
["Estufa de Canto Tormenta"] = {
1260692,
},
["Cerca de Suramar"] = {
1260693,
},
["[DNT] Ritual Circle Drawing - 01"] = {
1260694,
},
["Poste de cerca de Suramar"] = {
1260695,
},
["[DNT] Ritual Circle Drawing 01"] = {
1260696,
},
["[DNT] Portal Bunny Cosmetic"] = {
1260697,
},
["Olla de sopa tauren"] = {
1260698,
},
["Pasando al otro lado"] = {
1260699,
},
["Celda de contención de Suramar"] = {
1260700,
},
["Espíritu ren'dorei"] = {
1260702,
},
["(DNT) Summon Valeera For 10 Seconds"] = {
1260703,
},
["Cofre de almacenamiento tauren"] = {
1260704,
},
["[DNT] Shadow Chisel"] = {
1260706,
},
["[DNT] Q02ab Accepted"] = {
1260708,
},
["Picadura Vilrama"] = {
1260709,
1261658,
},
["Mesa cuadrada de Suramar cubierta"] = {
1260711,
},
["Cólera del olvido"] = {
1260712,
1260714,
1260716,
1260718,
1281728,
1281734,
1281735,
},
["[DNT] DEV - 12.0 Z2 Campaign NOT Complete"] = {
1260717,
},
["Mesa de joyero Nocheterna"] = {
1260719,
},
["Caminando por las raíces: Teldrassil"] = {
1260722,
},
["Disparo del Vacío"] = {
1260724,
},
["Cajón de almacenamiento de Suramar"] = {
1260730,
},
["Cómoda de Suramar"] = {
1260737,
},
["[DNT] Jump Charge, Shadow"] = {
1260739,
},
["[DNT] Jump Charge, Orin"] = {
1260740,
},
["Añadir cubo horádrico de Santuario"] = {
1260747,
},
["Dardo fétido"] = {
1260748,
},
["[DNT] Teleport to Deepholme"] = {
1260749,
},
["Malos sueños"] = {
1260751,
},
["Niño haranir"] = {
1260756,
},
["Ventana de Suramar ensombrecida"] = {
1260757,
},
["Niño haranir - Cancelar aura"] = {
1260759,
},
["Arco de competidor thalassiano"] = {
1260760,
},
["Cerca de cuero tauren"] = {
1260762,
},
["Edicto del guardián"] = {
1260763,
1260826,
1260832,
},
["[DNT] Scene Blocker"] = {
1260764,
},
["Poste de cerca tauren"] = {
1260765,
},
["Dibujando runas"] = {
1260767,
},
["[DNT] Void Rift Opens"] = {
1260768,
},
["Tienda abierta shal'dorei"] = {
1260769,
},
["Random Choice - Hard [DNT]"] = {
1260772,
},
["Random Choice - Nightmare [DNT]"] = {
1260773,
},
["Alfombra circular shal'dorei"] = {
1260774,
},
["Slingshot - Generic"] = {
1260775,
},
["Serrado de acechador"] = {
1260776,
},
["[DNT] Cosmetic - Fake Combat"] = {
1260782,
1260791,
1260804,
1260807,
1260817,
},
["Adorno de administrador"] = {
1260784,
1260809,
1260815,
},
["RPE - Return (DNT)"] = {
1260794,
},
["Caminando por las raíces: Amirdrassil"] = {
1260806,
},
["Ojos del centinela"] = {
1260810,
},
["[DNT] Void Swirls and Precast Hand"] = {
1260812,
},
["Fin de la Luz"] = {
1260816,
1284699,
},
["[DNT] Remove Item - A Tattered Ball"] = {
1260822,
},
["Trampa: esfera de Vacío [original]"] = {
1260825,
},
["[DNT] 12.0 Dungeon - Windrunner Spire - Sound Squisher"] = {
1260834,
1283555,
1284737,
1286560,
1297944,
1311114,
},
["Dissolve [DNT]"] = {
1260836,
1284983,
1285064,
},
["Lluvia abisal"] = {
1260837,
1260843,
1260847,
1260849,
1260865,
},
["[DNT] Quest Turn In"] = {
1260840,
1285907,
},
["[DNT] Cosmetic - Loa Dissolve In"] = {
1260844,
1292363,
},
["[DNT] Cosmetic - Loa Dissolve Out"] = {
1260854,
},
["Teleport Hakkar (DNT)"] = {
1260858,
1262419,
},
["[DNT] Cosmetic - Loa Channeling"] = {
1260863,
},
["Marca de dragador miserable"] = {
1260864,
},
["Pistola invernal extrema"] = {
1260869,
1262048,
},
["Oleada de humedal"] = {
1260870,
},
["¡Disparo invernal!"] = {
1260871,
1260882,
},
["[DNT] Cosmetic - Mor'duun Dies"] = {
1260872,
1260885,
1285192,
},
["Prop Hunt Power Up Visual: Speed"] = {
1260873,
},
["Catalizador primigenio"] = {
1260874,
1260880,
},
["Añadir poste de luz de humo"] = {
1260891,
},
["Añadir cajón con franjas gilneano"] = {
1260897,
},
["Añadir mesa gilneana pequeña"] = {
1260901,
},
["Añadir réplica del Escrito sobre artilugios malditos"] = {
1260903,
},
["Añadir laminador de joyero tauren"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Añadir candelabro de guerra Zandalari"] = {
1260915,
},
["[DNT] Teleport to Echo Isles"] = {
1260921,
},
["Añadir tapiz pentagonal de Valdrakken"] = {
1260926,
},
["Añadir expositor de herramientas de artesano Amani"] = {
1260927,
},
["Añadir caldera de caldo de corazón hash'ey"] = {
1260928,
},
["Añadir espetón de lancero Amani"] = {
1260929,
},
["Añadir caldera Amani vacía"] = {
1260930,
},
["Añadir ídolo tallado de Nalorakk, loa de la guerra"] = {
1260931,
},
["Añadir estandarte de la Tribu Amani"] = {
1260932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense01.m2"] = {
1260933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent01.m2"] = {
1260934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning02.m2"] = {
1260935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent02.m2"] = {
1260936,
},
["Añadir ídolo tallado de Jan'alai, loa del fuego"] = {
1260978,
},
["Añadir caldera hirviente Amani"] = {
1260979,
},
["Summon Add 04"] = {
1260982,
1260983,
},
["Barril de vino"] = {
1260985,
},
["[DNT] Name and Ranged Weapon Override: Ferocious Pitfighter"] = {
1260986,
},
["Forja de Muro de Hielo"] = {
1260987,
},
["Expositor de armas Roca Negra"] = {
1260988,
},
["[DNT] Infused"] = {
1260989,
},
["Blandón de señales ancestral"] = {
1260990,
},
["Fila de luces de draenetista"] = {
1261008,
},
["Beneficio teratológico"] = {
1261009,
},
["Beneficio de Salhadaar"] = {
1261010,
},
["Abanico de espinas"] = {
1261011,
1261013,
1261015,
},
["Transición de fase: ninguna"] = {
1261012,
1295074,
},
["Caminando por las raíces: Shaladrassil"] = {
1261018,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Untripped (Hufton)"] = {
1261020,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Tripped (Hufton)"] = {
1261021,
},
["Caminando por las raíces: Nordrassil"] = {
1261022,
},
["Bash Tree (DNT)"] = {
1261024,
},
["Telescopio de ojoestelar draenei"] = {
1261025,
},
["Mesa de arquitecto de Muro de Hielo"] = {
1261027,
},
["Blandón elevado de Muro de Hielo"] = {
1261032,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Untripped (Hufton)"] = {
1261033,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Tripped (Hufton)"] = {
1261034,
},
["[DNT] Mod Scale + Base"] = {
1261035,
},
["Poder pegajoso"] = {
1261036,
1261038,
},
["[DNT] Remove Item - A Lost Hunting Knife"] = {
1261037,
},
["Curiosidad extraviada"] = {
1261039,
},
["Cazador haranir"] = {
1261041,
},
["Cazador haranir - Cancelar aura"] = {
1261042,
},
["Adoración incondicional"] = {
1261043,
1261163,
1261164,
1261172,
1261178,
1261206,
1261207,
1261208,
1261209,
1261210,
1261211,
1261212,
1261213,
1261397,
1261398,
1261399,
1261400,
1261401,
1261402,
1261403,
1261404,
1261405,
1266791,
1266792,
1266793,
1266794,
},
["Cajón de transporte de madera"] = {
1261045,
},
["Eficiencia"] = {
1261047,
},
["Solo estoy calentando"] = {
1261048,
},
["Golpes amplios"] = {
1261049,
},
["Impulso poderoso"] = {
1261050,
},
["Filo táctico"] = {
1261051,
1261185,
},
["[DNT] Ramparts are Vulnerable Scene"] = {
1261055,
1284939,
},
["Combo aplastante"] = {
1261056,
1261189,
},
["Debilítalos"] = {
1261061,
1261220,
},
["Barril con franjas orco"] = {
1261066,
},
["Cuenco draénico"] = {
1261071,
},
["Loacito"] = {
1261072,
1276972,
},
["Códice alquímico de los Descoronados"] = {
1261073,
1261074,
},
["Aplique de draenetista"] = {
1261075,
},
["Manual de subterfugios de los Descoronados"] = {
1261076,
1261077,
},
["Etheric Victory [DNT]"] = {
1261078,
},
["Astillas imbuidas"] = {
1261080,
},
["Litera Roca Negra"] = {
1261081,
},
["Enfoque perfeccionado"] = {
1261082,
},
["Añadir estandarte de los exiliados bronce"] = {
1261084,
},
["Añadir yunque de herrero draenei"] = {
1261085,
},
["Añadir holoestrado draenei"] = {
1261086,
},
["Añadir holosenda draenei"] = {
1261087,
},
["Añadir forja de cristal draenei"] = {
1261088,
},
["Añadir yunque rúnico de Dalaran"] = {
1261089,
},
["Añadir poción negra tapada"] = {
1261090,
},
["Añadir horqueta gilneana"] = {
1261091,
},
["Añadir matraz de alquimista pandaren"] = {
1261092,
},
["Añadir caldera sangrevil orca"] = {
1261093,
},
["Añadir poza de visión estrellada"] = {
1261094,
},
["Anciano haranir"] = {
1261095,
},
["Añadir lámpara embotellada de Boralus"] = {
1261096,
},
["Añadir envío de botellas Zandalari"] = {
1261097,
},
["Añadir poza de meditación de aspirante"] = {
1261098,
},
["Añadir cáliz con joyas venthyr"] = {
1261099,
},
["Añadir bellota de ánima protegida por un velo"] = {
1261100,
},
["Añadir velas de pecamigrasa"] = {
1261101,
},
["Añadir botella con elixir de dragón"] = {
1261102,
},
["Añadir tapiz de los cinco Vuelos"] = {
1261103,
},
["Familiar armonizado"] = {
1261106,
},
["Anciano haranir - Cancelar aura"] = {
1261121,
},
["Catre de descanso orco"] = {
1261122,
},
["Avaro de las almas"] = {
1261147,
1261181,
},
["[DNT] Remove Item - A Rolled-Up Pillow"] = {
1261152,
},
["Rayatormenta aumentada"] = {
1261155,
},
["[DNT] Gift of the Cycle - Treasure Tracking"] = {
1261157,
},
["Gran teletransporte"] = {
1261162,
},
["Transformar acechador"] = {
1261167,
},
["[DNT] Challenge 02 Visual"] = {
1261170,
},
["Esputo de las Sombras"] = {
1261180,
},
["Piernas pegajosas"] = {
1261183,
1261184,
},
["[DNT] Cancel Scenes"] = {
1261187,
},
["Bocarda"] = {
1261193,
1261215,
},
["Añadir consola estelar de los Aldor"] = {
1261194,
},
["Añadir marca del ojo de los magos"] = {
1261195,
},
["Añadir bote de fuego crepuscular"] = {
1261196,
},
["Añadir lámpara de mesa pandaren"] = {
1261197,
},
["Añadir blandón mogu intenso"] = {
1261198,
},
["Añadir botella de ánimas venthyr"] = {
1261199,
},
["Añadir pozo cubierto del Ventajo"] = {
1261200,
},
["Añadir mesa de trabajo de boticario"] = {
1261201,
},
["Añadir portal de correos de Estampilla"] = {
1261204,
},
["Añadir matraz de alquimista nerubiano"] = {
1261205,
},
["Orbes de medianoche - En raza"] = {
1261214,
},
["RP Chat Bubble on Dezco [DNT]"] = {
1261225,
},
["RP Chat Bubble on Faol [DNT]"] = {
1261226,
},
["[DNT] Void Dragon Stomp"] = {
1261228,
},
["Cartuchos de fuego salvaje"] = {
1261229,
},
["Alfombra circular de Argus"] = {
1261231,
},
["Cama de Karabor"] = {
1261232,
},
["Matraz de alquimista pandaren"] = {
1261233,
},
["Chimenea pandaren"] = {
1261234,
},
["Blandón de señales pandaren"] = {
1261235,
},
["Olla de El Alcor"] = {
1261236,
},
["Farolillos de papel colgantes"] = {
1261237,
},
["Mesa de madera pandaren"] = {
1261238,
},
["Mesa cuadrada pandaren"] = {
1261239,
},
["Banco de viajero afortunado"] = {
1261240,
},
["Estantería de eremita"] = {
1261241,
},
["Fuente de dragón del Templo de Jade"] = {
1261242,
},
["Muro de piedra pandaren"] = {
1261243,
},
["Poste de piedra pandaren"] = {
1261244,
},
["Tienda del Pico Serenidad"] = {
1261245,
},
["Cama de sabio pandaren"] = {
1261248,
},
["Alfombra de meandro pandaren"] = {
1261250,
},
["Progreso del portal"] = {
1261252,
},
["Caldera gilneana"] = {
1261255,
},
["Horqueta gilneana"] = {
1261256,
},
["Resuelveproblemas gilneano"] = {
1261258,
},
["Mesa de madera gilneana"] = {
1261259,
},
["Liturgia oscura"] = {
1261260,
},
["Soplando fuelles"] = {
1261261,
},
["[DNT] Sideras Name Replace"] = {
1261263,
},
["Mecedora gilneana"] = {
1261278,
},
["Lanzaaguas"] = {
1261283,
1261284,
},
["[dnt] Kifaan Uses Tracking Device"] = {
1261285,
},
["Estante de muro gilneano"] = {
1261288,
},
["[DNT]Add 1 murloc to bubble"] = {
1261290,
},
["Dracohalcón ígneo"] = {
1261291,
},
["Dracohalcón peridoto"] = {
1261293,
},
["Dracohalcón umbrío"] = {
1261296,
},
["[DNT] Shadow Chisel Impact"] = {
1261297,
},
["Dracohalcón carmesí"] = {
1261298,
},
["Dracohalcón cobalto"] = {
1261302,
},
["Aplique humeante"] = {
1261305,
},
["Esporas apresadoras"] = {
1261306,
1261309,
},
["[DNT] Name Override: Mischievous Shadow"] = {
1261311,
},
["Gargelus"] = {
1261312,
},
["Garfafilada Amani"] = {
1261316,
},
["Tienda de expedición de Mechasur"] = {
1261317,
},
["[DNT] Orin Phase Shift"] = {
1261318,
},
["Otorgar mandato de muerte sacra"] = {
1261321,
},
["Halcón zancudo de Lunargenta carmesí"] = {
1261322,
},
["Halcón zancudo cerúleo"] = {
1261323,
},
["Yunque rúnico de Dalaran"] = {
1261327,
},
["[DNT]  Teleport - Red Visual"] = {
1261328,
},
["Holoestrado draenei"] = {
1261331,
},
["Lacerante brutocaso"] = {
1261332,
},
["Defensor de Tormentarion contenido"] = {
1261334,
},
["Soberbia del buscapresas"] = {
1261336,
},
["Ira del buscapresas"] = {
1261337,
},
["Pesadilla de buscapresas"] = {
1261338,
},
["Portal cósmico"] = {
1261339,
},
["Holosenda draenei"] = {
1261340,
},
["Caída en picado arrastrada por el viento"] = {
1261345,
1261346,
},
["Estandarte de los exiliados bronce"] = {
1261347,
},
["Excavador Amani bendito"] = {
1261348,
},
["Giganto Manis"] = {
1261349,
},
["Pango Secacorteza"] = {
1261351,
},
["Forbidden Reach Endeavor [DNT]"] = {
1261354,
},
["Oso Amani bendito"] = {
1261357,
},
["Forja de cristal draenei"] = {
1261359,
},
["Oso de guerra ancestral"] = {
1261360,
},
["Madre osa de guerra Secacorteza"] = {
1261362,
},
["Agitación nigromántica"] = {
1261363,
1261366,
1261367,
1261370,
1261371,
},
["[DNT] Challenge 03 Slow"] = {
1261365,
},
["Oso de maleficios Amani"] = {
1261369,
},
["Eversong Woods Endeavor [DNT]"] = {
1261380,
},
["Yunque de herrero draenei"] = {
1261383,
},
["Destrero escarlata abandonado"] = {
1261391,
},
["[DNT] xxSummon Square Area"] = {
1261394,
},
["Fuerza macabra"] = {
1261407,
},
["Kun Lai Endeavor [DNT]"] = {
1261410,
},
["Mareo de teletransporte"] = {
1261411,
},
["Armadura de almas"] = {
1261414,
},
["[DNT] Challenge 04 Throw Fruit"] = {
1261415,
1261455,
1261456,
1261457,
1261458,
1261654,
1261670,
},
["Mechagon Endeavor [DNT]"] = {
1261417,
},
["[DNT] Cosmetic Aura - Fish Basket"] = {
1261418,
},
["Salva de flor de Luz"] = {
1261419,
1262705,
1262709,
1262715,
1262716,
1262718,
},
["Trophy (DNT)"] = {
1261421,
},
["Faction Override - Alliance to Horde (DNT)"] = {
1261424,
1286351,
},
["Isle of Quel'Danas - Environment Set Default"] = {
1261426,
},
["Isle of Quel'Danas - Environment Set 00"] = {
1261427,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Wand Sheath [DNT]"] = {
1261430,
},
["Isle of Quel'Danas - Environment Set 01"] = {
1261431,
},
["Isle of Quel'Danas - Environment Set 02"] = {
1261432,
},
["[DNT]  Teleport - Green Visual"] = {
1261433,
},
["Isle of Quel'Danas - Environment Set 03"] = {
1261434,
},
["Isle of Quel'Danas - Environment Set 04"] = {
1261435,
},
["[DNT]  Teleport - Orange Visual"] = {
1261441,
},
["Buen estofado"] = {
1261445,
},
["[DNT]  Teleport - Purple Visual"] = {
1261447,
},
["Esencia refinada"] = {
1261452,
},
["Recolectando uvas"] = {
1261453,
},
["[DNT] RP Approach - Clone Attack"] = {
1261454,
1261471,
1261472,
},
["Reino de los caídos"] = {
1261460,
},
["Área"] = {
1261461,
1261462,
},
["[DNT] Summon Leona Q02"] = {
1261463,
1261464,
},
["Añadir icono de cristal naaru"] = {
1261465,
},
["Añadir Historia del penúltimo Rey Exánime"] = {
1261467,
},
["Añadir blandón de Elune grande"] = {
1261468,
},
["Añadir corazón oscuro drenado de Galakrond"] = {
1261469,
},
["Añadir pergamino sobre la caída de K'aresh"] = {
1261470,
},
["Añadir escrito del superviviente"] = {
1261473,
},
["Añadir pareja de adoquines de pizarra"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Añadir foco de energía de Lunargenta"] = {
1261488,
},
["Puntillas de tela de competidor thalassiano"] = {
1261490,
},
["Sandalias de cuero de competidor thalassiano"] = {
1261491,
},
["Calzado de malla de competidor thalassiano"] = {
1261492,
},
["Machacadoras de placas de competidor thalassiano"] = {
1261493,
},
["Poción negra tapada"] = {
1261495,
},
["[DNT] Channeling Ritual"] = {
1261496,
},
["Aplique de Forjatiniebla"] = {
1261497,
},
["Emblema de acero de Forjaz"] = {
1261499,
},
["Hoguera hueca de Tirisfal"] = {
1261501,
},
["Cama a vapor gnómica"] = {
1261504,
},
["Añadir adoquín de pizarra"] = {
1261506,
},
["Añadir ventana de madera con refuerzos de hierro"] = {
1261507,
},
["Añadir camino de adoquines de pizarra"] = {
1261508,
},
["Sierra de mesa Hierro Negro"] = {
1261509,
},
["Añadir trío de adoquines de pizarra"] = {
1261510,
},
["Añadir peldaño de Suramar"] = {
1261511,
},
["Phased (DNT)"] = {
1261512,
},
["Añadir antorcha de guerra Zandalari"] = {
1261513,
},
["Añadir escondrijo de comida del Refugio Alblanco"] = {
1261514,
},
["Añadir réplica de la Saga de los Valarjar"] = {
1261515,
},
["Añadir marco de narrador tauren"] = {
1261516,
},
["Añadir cuadro \"Retrato de artista como joven goblin\""] = {
1261517,
},
["Añadir blandón de guerra Zandalari"] = {
1261518,
},
["[DNT] Clean Up Corpses"] = {
1261519,
},
["Justicia Amani"] = {
1261520,
1261522,
},
["Race Completed [DNT]"] = {
1261521,
},
["Añadir marco de peletero de Monte Alto"] = {
1261523,
},
["Añadir estandarte Cuerno del Cielo"] = {
1261524,
},
["Enjuiciador de la Luz"] = {
1261525,
},
["[DNT] Race Completed"] = {
1261526,
},
["Añadir tapiz \"Unidad de espinas\""] = {
1261527,
},
["Añadir lámpara de lava de la Vorágine"] = {
1261528,
},
["Añadir botella de cristal de Piroleña"] = {
1261529,
},
["Artillería viviente"] = {
1261530,
1261532,
1261535,
1261536,
},
["Añadir expositor de pesca de la Bahía de Baradin"] = {
1261533,
},
["Phase- Never (DNT)"] = {
1261534,
},
["Añadir lámpara de humo"] = {
1261537,
},
["Añadir lámpara de humo de pie"] = {
1261538,
},
["Añadir barril gilneano tapado"] = {
1261539,
},
["Rompemenas"] = {
1261540,
1261546,
1261680,
1261966,
1275695,
1277170,
1278276,
},
["Añadir aplique ornamental sin'dorei"] = {
1261542,
},
["Añadir forja de artesano sin'dorei"] = {
1261544,
},
["Añadir fuente de la Aguja de Lunargenta"] = {
1261545,
},
["Añadir candelabro con joyas de Lunargenta"] = {
1261547,
},
["Añadir silla dorada Furiasolar"] = {
1261548,
},
["Tapa de ataúd de Rémol"] = {
1261549,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack02.m2"] = {
1261550,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent03.m2"] = {
1261551,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack01.m2"] = {
1261552,
},
["Muerte sacra"] = {
1261555,
},
["Set Health 10% (DNT)"] = {
1261556,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas03.m2"] = {
1261557,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas02.m2"] = {
1261561,
},
["Luz de Moira"] = {
1261563,
},
["Eclipses ascendentes"] = {
1261564,
1261565,
1261566,
},
["Ataúd de Rémol"] = {
1261572,
},
["[DNT] Teleport - Creature VFX"] = {
1261574,
},
["Águila plumavil embrujada"] = {
1261576,
},
["Convo Start (DNT)"] = {
1261578,
},
["Triturazarpa voraz"] = {
1261579,
},
["Triturazarpa insaciable"] = {
1261583,
},
["Triturazarpa merodeador"] = {
1261584,
},
["Triturazarpa frenético"] = {
1261585,
},
["Estantería de Kharanos"] = {
1261587,
},
["Respiración de final rápido"] = {
1261589,
},
["Chasquelagarto sañoso"] = {
1261629,
1261648,
},
["Mesa de madera de Forjaz"] = {
1261644,
},
["[DNT] Bubble Cosmetic"] = {
1261649,
},
["Sombrasegado"] = {
1261655,
},
["Candelabro de Forjaz"] = {
1261659,
},
["Hacer cola para el lugar de ritual: Reposo del Portavoz"] = {
1261662,
},
["Invocar sierpe de viento"] = {
1261666,
},
["Poste de luz Roca Negra"] = {
1261667,
},
["Salvajizo de bronce"] = {
1261668,
},
["Salir del lugar de ritual"] = {
1261669,
1265465,
1272259,
1290794,
},
["Aquilon de bronce"] = {
1261671,
},
["Alfombra de piel de oso de Loch Modan"] = {
1261672,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1261675,
},
["Carboncito"] = {
1261676,
},
["Moscadáver de bronce"] = {
1261677,
},
["[DNT] Lasher Spawn Buff Lockout"] = {
1261678,
},
["Alatumba de bronce"] = {
1261681,
},
["Tithe"] = {
1261682,
1333146,
1333161,
1333164,
1333172,
},
["[DNT] Infinite Knowledge"] = {
1261683,
1270148,
},
["[DNT] Interact - Witherbark Boat"] = {
1261685,
},
["[DNT] Teleport Sickness Error Message"] = {
1261686,
},
["Cenicita"] = {
1261687,
},
["Alfombra del Alto de los Ancestros"] = {
1261688,
},
["Fango desbordante"] = {
1261690,
1261705,
1261706,
1261708,
},
["Paseando en barco"] = {
1261691,
1261791,
1261792,
},
["Desenrollar"] = {
1261693,
},
["[DNT] Maintain Summon Rope Drop"] = {
1261694,
},
["Estandarte del Distrito de los Enanos"] = {
1261695,
},
["Impacto espectral"] = {
1261704,
},
["[DNT] Boat Vheicle - Spawn Visual"] = {
1261709,
},
["[DNT] Arcane Rope"] = {
1261711,
},
["[DNT] Tossing"] = {
1261712,
},
["[DNT] Summon Rope Drop"] = {
1261716,
},
["[DNT] Boat Vehicle - Movement"] = {
1261717,
1261786,
},
["Renombre con la Corte de Lunargenta"] = {
1261718,
},
["Añadir al yunque"] = {
1261721,
1266380,
1266399,
1266412,
},
["Marcar Leona - Picador derrotado"] = {
1261722,
},
["[DNT] Take Shortcut pt 1"] = {
1261725,
},
["[DNT] Take Shortcut pt 2"] = {
1261728,
},
["Indumentaria: Conquistador agostador"] = {
1261729,
},
["[DNT] Ring Area Trigger"] = {
1261730,
},
["Hueso"] = {
1261760,
},
["[DNT] Take Shortcut pt 3"] = {
1261761,
},
["Añadir anuncio \"Lo que siempre has necesitado\""] = {
1261767,
},
["Añadir conjunto de peldaños de Suramar"] = {
1261768,
},
["Bombardeo de burbujas"] = {
1261771,
},
["Fango de saronita"] = {
1261777,
1261799,
},
["Teletransporte necrótico"] = {
1261779,
1261783,
1261788,
1261790,
1280089,
1280124,
1280128,
1299579,
1299590,
1299591,
},
["<DNT> - Obelisk Destroyed Visual"] = {
1261789,
},
["Punta de hoja de porcelana"] = {
1261796,
1261803,
1261807,
1261822,
1261823,
1261824,
1261826,
1261827,
1261828,
},
["Iniciar Zul'Aman"] = {
1261798,
},
["[DNT] Event Boundary - Cancel All"] = {
1261801,
1284942,
},
["Ventaja de altura"] = {
1261802,
},
["Near Delve [DNT]"] = {
1261805,
},
["Frío succionador"] = {
1261806,
1261808,
},
["[DNT] Void Orb - Ground Effect - Spawning  (JTL)"] = {
1261814,
},
["Arma de fuego fantasmal"] = {
1261815,
1263765,
1263846,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["Núcleo de la nada desentrañado"] = {
1261831,
},
["Núcleo de la nada corrupto"] = {
1261832,
},
["Serrado"] = {
1261833,
},
["OnLunkerr Handler (Harpooned!) [DNT]"] = {
1261835,
},
["Núcleo de la nada fanático"] = {
1261837,
},
["Núcleo de la nada hambriento"] = {
1261838,
},
["Flor de falla"] = {
1261839,
},
["Iniciar Harandar"] = {
1261841,
},
["Iniciar Tormenta del Vacío"] = {
1261842,
},
["Pisotón criogénico"] = {
1261847,
},
["Añadir molino de viento gilneano pequeño"] = {
1261850,
},
["Añadir diván acolchado elegante"] = {
1261851,
},
["Añadir barril élfico elegante abierto"] = {
1261852,
},
["Añadir mesa curva elegante"] = {
1261853,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Añadir tótem aterrador de la tribu Avalancha"] = {
1261857,
},
["Añadir poción verde gilneana"] = {
1261858,
},
["Añadir buzón gilneano"] = {
1261859,
},
["Añadir mapa gilneano"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Conjure Refreshment - COSMETIC ONLY [DNT]"] = {
1261862,
},
["Ojohalcón de errante"] = {
1261866,
1262336,
1262337,
1262338,
1262339,
1262341,
1262344,
},
["Tres, uno detrás de otro"] = {
1261869,
},
["Matraz de alquimista nerubiano"] = {
1261878,
},
["Activar defensa"] = {
1261879,
1261880,
1261881,
},
["Botella con elixir de dragón"] = {
1261882,
},
["Estabilizando singularidad"] = {
1261883,
1262599,
},
["[DNT] Stabilize Singularity"] = {
1261884,
1261886,
1261887,
1262608,
},
["Jarrón verdeante de Valdrakken"] = {
1261885,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler Summon: Spawn Spell (Hufton)"] = {
1261889,
},
["[DNT] Stabilize Singularity - Cancel All"] = {
1261890,
},
["[DNT] Stabilize Singularity - Cancel All + Teleport"] = {
1261891,
},
["Caldera colgante de Valdrakken"] = {
1261892,
},
["Ojolince de contrabandista"] = {
1261893,
1262294,
1262295,
1262297,
1262298,
1262299,
1262300,
},
["Balarrápidas envenenadas"] = {
1261895,
1262056,
1262057,
1262108,
1262109,
1262110,
1262111,
},
["Blandón de señales de Reposo Alado"] = {
1261896,
},
["[DNT] Maella Attack"] = {
1261897,
},
["Armas malditas"] = {
1261898,
1261917,
1261928,
1261956,
1261957,
1261959,
1261963,
1278258,
},
["Ayuda de artefacto"] = {
1261900,
},
["Zonas de la Tormenta del Vacío"] = {
1261902,
},
["[DNT] Flight Ring Visual Only"] = {
1261904,
1264112,
},
["Hoja del Vacío devorador"] = {
1261906,
1261908,
1261932,
1261934,
1262004,
1262007,
1262168,
1262169,
1262198,
1262395,
},
["Neblina electrificada"] = {
1261909,
},
["Comenzar a mezclar ingredientes"] = {
1261910,
},
["[DNT] Ethereal Gate Attachment (inactive)"] = {
1261912,
},
["Balaexplosivas equilibradas"] = {
1261913,
1262120,
1262121,
1262123,
1262140,
1262141,
1262142,
1262146,
1262147,
},
["Fragmentos criogénicos"] = {
1261915,
1261916,
1261921,
},
["Grimorio de los cinco Vuelos"] = {
1261919,
},
["Entrando en el Espacio Desvinculado"] = {
1261920,
},
["[DNT] Stabilizing Singularity"] = {
1261922,
1261925,
1262601,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] Ethereal Gate Attachment (active)"] = {
1261926,
},
["[DNT] Player Clone Mod Phase"] = {
1261927,
},
["Cuenco de escriba dracónico"] = {
1261933,
},
["Huevo teratológico"] = {
1261935,
},
["Tapiz de los cinco Vuelos"] = {
1261940,
},
["[DNT] Kill Credit - Item Proxy"] = {
1261942,
},
["Desviando energía"] = {
1261944,
},
["B0P, conservador de bums"] = {
1261945,
1261968,
1262512,
},
["Invocar descarga"] = {
1261948,
1262702,
},
["Añadir cometa de flecha Cuerno del Cielo"] = {
1261949,
},
["Añadir cometa de flecha colgante"] = {
1261950,
},
["Añadir cometa de águila Cuerno del Cielo"] = {
1261951,
},
["Añadir estandarte Tótem Sangriento"] = {
1261952,
},
["Añadir alfombrilla del Campamento Narache"] = {
1261953,
},
["Bellota de ánima protegida por un velo"] = {
1261958,
},
["[DNT] Teleport Reset Treasure"] = {
1261960,
},
["[DNT] Speed Buff Cosmetic"] = {
1261962,
},
["[DNT] Cosmetic Anguish Beam"] = {
1261965,
},
["[DNT] Ping Vehicle - Stun"] = {
1261967,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Attack and Knockdown (Hufton)"] = {
1261969,
},
["Falla aplastante"] = {
1261970,
1261973,
1261986,
1261987,
},
["M0LL1, anomalía atómica"] = {
1261971,
},
["Velas de pecamigrasa"] = {
1261972,
},
["Derribado por pescado"] = {
1261974,
},
["[DNT] Phase Dive Bunny Area Trigger"] = {
1261975,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Snowroller Table Visual"] = {
1261978,
},
["Piedra de hogar de la Luz"] = {
1261979,
},
["Cáliz con joyas venthyr"] = {
1261980,
},
["Poza de meditación de aspirante"] = {
1261982,
},
["Sombra de Nathreza"] = {
1261984,
1261990,
1261992,
1262710,
},
["[DNT][No visual]Bubble pull bubble"] = {
1261989,
},
["Lanzar pétalo de sangre"] = {
1261991,
},
["Saeta de esencia"] = {
1261997,
1262001,
},
["Botella de ánimas venthyr"] = {
1261998,
},
["[DNT] Teleport to Nagrand"] = {
1261999,
},
["[DNT] Phase Wading on Remove"] = {
1262000,
},
["[dnt] Arcane Channeling / Precast"] = {
1262003,
},
["Lámpara embotellada de Boralus"] = {
1262005,
},
["[DNT]Bubble pull bubble"] = {
1262006,
},
["[DNT] Fear - Periodic"] = {
1262009,
},
["Caldera sangrevil orca"] = {
1262011,
},
["[DNT] Cheerbringer Table Visual"] = {
1262012,
},
["Leña al fuego"] = {
1262017,
1262035,
1262040,
1262159,
},
["Cell Chosen 001"] = {
1262018,
},
["Golpes colosales"] = {
1262020,
1262053,
1262059,
1262195,
1262197,
1262199,
},
["[DNT] Anguish Nova"] = {
1262021,
},
["Sobrecarga glacial"] = {
1262022,
1262029,
1262043,
1262098,
1275679,
1275687,
1275801,
1275809,
1275816,
1283835,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["Cólera de Nathreza"] = {
1262028,
1278047,
},
["[DNT] Knock Backwards (movement force)"] = {
1262030,
},
["Toast [DNT]"] = {
1262032,
},
["Regalo de lo Salvaje"] = {
1262034,
},
["(DNT) Send Event"] = {
1262037,
1263666,
},
["¡Entrega de pistola!"] = {
1262038,
},
["[DNT] Blaster Power Up"] = {
1262047,
},
["[DNT][No visual]Murloc cancel all aura"] = {
1262052,
},
["Eclipsado"] = {
1262055,
},
["Generic Run around and despawn Spell[DNT]"] = {
1262058,
},
["[DNT] Blaster Table Visual"] = {
1262061,
},
["Channel: Arcane Lightning to Target [DNT]"] = {
1262065,
},
["Ke'tan"] = {
1262066,
1262068,
},
["[DNT] Trap Pickup: Smoke"] = {
1262067,
},
["Colapso de flujo"] = {
1262074,
1262084,
1262088,
1262089,
1264026,
1264029,
1264037,
1264040,
1264048,
1264134,
},
["Imprecación aglomerada"] = {
1262075,
1262351,
},
["Granada de mano Sagrada rebotadora"] = {
1262076,
1262077,
1262078,
1262079,
1262080,
1262081,
1262082,
1262396,
1262397,
1262398,
1262400,
1262401,
1262402,
1292874,
},
["Impacto Sagrado"] = {
1262083,
1289366,
},
["Invocar alma desesperada"] = {
1262094,
},
["Crecimiento maldito"] = {
1262096,
},
["[DNT] Trap Pickup: Void"] = {
1262099,
},
["[DNT] Trap Pickup: Sand"] = {
1262100,
},
["[DNT] Trap Pickup: Song Bird"] = {
1262101,
},
["Recarga de trampas de caza de atrezo: humo y espejos"] = {
1262102,
},
["Recarga de trampas de caza de atrezo: esfera de Vacío"] = {
1262103,
},
["Añadir pétalos de sangre a la mezcla"] = {
1262104,
},
["Recarga de trampas de caza de atrezo: distorsión de arena"] = {
1262106,
},
["Recarga de trampas de caza de atrezo: canto de pájaro"] = {
1262107,
},
["Edicto de tiempo perdido"] = {
1262112,
1262220,
1262380,
1262381,
1262382,
1262383,
1262385,
1262386,
},
["Bombas del Vacío"] = {
1262115,
1262116,
1262118,
},
["Ingredientes de mezcla"] = {
1262117,
1262219,
1262225,
},
["Llenar faltriquera de arena"] = {
1262119,
},
["Añadir prensa de kafa de Dalaran"] = {
1262122,
},
["Lanzar hígado"] = {
1262127,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01_Off.m2"] = {
1262131,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_Off.m2"] = {
1262132,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_ChaiseLounge01.m2"] = {
1262133,
},
["[DNT] Drop Icy Patch"] = {
1262134,
},
["Añadir mosaico crepuscular de escamas"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["Evaluate Conditions [DNT]"] = {
1262138,
},
["Constelación oscura"] = {
1262148,
1266344,
1266353,
1266388,
1266584,
1266586,
1266587,
1271586,
1271777,
1271789,
1271790,
1271794,
1271795,
1276040,
1276041,
1289691,
1289692,
1289693,
1289694,
1289697,
1289698,
1289699,
},
["Envío de botellas Zandalari"] = {
1262151,
},
["Poza de visión estrellada"] = {
1262152,
},
["Fuente cortante del Arcan'dor"] = {
1262154,
},
["[DNT] Ping Vehicle - Speed"] = {
1262155,
},
["[DNT] Stun - Spawn Visual"] = {
1262158,
},
["Despertar a los caídos"] = {
1262162,
1262165,
1262171,
1262177,
},
["[DNT] Ping Shark - Stun"] = {
1262174,
},
["[DNT] SendEvent: Q02ab Accepted"] = {
1262175,
},
["[DNT] Ping Vehicle - Kill Credit"] = {
1262183,
},
["[DNT] SendEvent: Q03ab Accepted"] = {
1262190,
},
["[dnt] WMO Area Trigger"] = {
1262211,
},
["AttackUnarmed>Dodge [DNT]"] = {
1262213,
},
["[DNT] Mix 2nd Ingredient"] = {
1262221,
},
["[DNT] Mix 3rd  Ingredient"] = {
1262226,
},
["Canalizando energías del Vacío"] = {
1262235,
},
["Fuente de la Aguja de la Noche"] = {
1262238,
},
["Peso ligero"] = {
1262242,
1262260,
1262634,
},
["Rendirse a la cacería"] = {
1262251,
1262342,
1266158,
},
["Alarido desmoralizador"] = {
1262253,
},
["Trampa elegida"] = {
1262254,
},
["Esencia del Vacío persistente"] = {
1262255,
1262258,
},
["Engendrar sangrador en enjambre"] = {
1262264,
1268729,
1270420,
},
["[DNT] Hold Crystal in Hand"] = {
1262269,
},
["Marco de peletero de Monte Alto"] = {
1262273,
},
["[DNT] Force Demon Creator to Send Event"] = {
1262274,
},
["[DNT] Send Event: Enter Shooting Seat"] = {
1262277,
},
["Aguja del Vacío rebosante"] = {
1262278,
1262279,
1262282,
1262284,
1262387,
1262388,
1262389,
1262392,
1262393,
1262394,
1315484,
1315485,
1315486,
1315487,
},
["[DNT] Override Name: Hungering Voidwalker"] = {
1262280,
},
["[DNT] Air Control - Double Jump Hover"] = {
1262290,
},
["[DNT] Channeler Cosmetic Spell"] = {
1262292,
},
["Magnitud máxima"] = {
1262301,
},
["Blandón mogu intenso"] = {
1262302,
},
["Lámpara de mesa pandaren"] = {
1262306,
},
["Lámpara de humo de pie"] = {
1262308,
},
["[DNT]Despawn Portal"] = {
1262313,
},
["Bote de fuego crepuscular"] = {
1262318,
},
["Atadura abisal"] = {
1262320,
},
["Furia de raptor"] = {
1262323,
},
["Vaciar la bodega"] = {
1262329,
1262765,
1262768,
1263438,
},
["[DNT] Artificer Cosmetic Spell"] = {
1262330,
1276602,
},
["Botella de cristal de Piroleña"] = {
1262331,
},
["11.2.5 Remix - Legion - Debug/Internal - Stamina Test - Cheat Add Stamina"] = {
1262333,
},
["Destello de jade"] = {
1262334,
},
["Molino de viento gilneano pequeño"] = {
1262340,
},
["[DNT] Air Control Fall Safety"] = {
1262349,
},
["Lámpara de humo"] = {
1262357,
},
["[DNT] Create Cabbage"] = {
1262366,
},
["Tapiz \"Unidad de espinas\""] = {
1262370,
},
["Highlight Silence (DNT)"] = {
1262371,
},
["[DNT] Teleport to TB"] = {
1262374,
},
["Teletransporte a: Nazjatar"] = {
1262375,
1285607,
},
["[DNT] Teleport to the Maw"] = {
1262379,
1322719,
},
["Bombas adhesivas"] = {
1262384,
1321570,
},
["Bomba adhesiva"] = {
1262390,
1262391,
},
["Arrancar repollo"] = {
1262403,
},
["[DNT] Create Carrot"] = {
1262405,
},
["Desentrañando el Sueño"] = {
1262406,
},
["Calibración letal"] = {
1262408,
1262409,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Cancel Bot (DNT)"] = {
1262414,
},
["[DNT] Drustvar Quest Start"] = {
1262417,
},
["Chispa de radiancia"] = {
1262418,
1270579,
1283429,
},
["[DNT]  Quest Complete"] = {
1262420,
},
["Recolectando cocos"] = {
1262423,
},
["Cell Chosen By Function"] = {
1262426,
1270285,
},
["Soñando"] = {
1262428,
},
["Recolectando plátanos"] = {
1262430,
},
["Desdén de Astalor"] = {
1262431,
},
["Rebuscar en plátanos"] = {
1262432,
1262433,
1262434,
},
["Alquitrán de fuego salvaje"] = {
1262435,
},
["Recolectando piñas"] = {
1262440,
},
["[DNT] Ping Truffles"] = {
1262443,
},
["Arrancar repollo de torre"] = {
1262444,
},
["Collect [DNT] [AUTOGEN] ZANGARLAMPPOST01.M2"] = {
1262445,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOM05.M2"] = {
1262446,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMSHELF01.M2"] = {
1262447,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMTREE06.M2"] = {
1262448,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER02.M2"] = {
1262449,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER03.M2"] = {
1262450,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEBLUE03.M2"] = {
1262451,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEGREEN03.M2"] = {
1262452,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEPURPLE03.M2"] = {
1262453,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED01.M2"] = {
1262454,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED02.M2"] = {
1262455,
},
["[DNT] Create Lettuce"] = {
1262456,
},
["Collect [DNT] [AUTOGEN] EBONBLADE_BANNER01.M2"] = {
1262457,
},
["Collect [DNT] [AUTOGEN] G_SporeMushroom.m2"] = {
1262458,
},
["Collect [DNT] [AUTOGEN] SPORELIGHT01.M2"] = {
1262459,
},
["Collect [DNT] [AUTOGEN] SPORELIGHTYELLOW01.M2"] = {
1262460,
},
["[DNT] Truffle Mound"] = {
1262461,
},
["Ping Dirt [DNT]"] = {
1262466,
},
["[DNT] Ping Arfus"] = {
1262473,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ControlConsole01.m2"] = {
1262477,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart05.m2"] = {
1262478,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart07.m2"] = {
1262479,
},
["Collect [DNT] [AUTOGEN] 8DU_MECHAGON_LANTERN.m2"] = {
1262480,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_LargeMachine01_BLANK.m2"] = {
1262481,
},
["Añadir horno de reciclaje de Gnomeregan"] = {
1262482,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ChargingStation02.m2"] = {
1262483,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_JunkyardDoor01.m2"] = {
1262484,
},
["Añadir carro de artesano dracónico"] = {
1262490,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_Off.m2"] = {
1262495,
},
["Cadenas de subyugación"] = {
1262509,
1262537,
1262541,
1262704,
1277343,
1277345,
},
["Explosión horripilante"] = {
1262525,
},
["Mejora abisal"] = {
1262526,
1262527,
},
["[DNT]Transform"] = {
1262531,
},
["[DNT]Aura"] = {
1262538,
},
["[DNT]Jump Charge"] = {
1262539,
1262540,
},
["[DNT] Ping Spar Targets - AICast"] = {
1262543,
},
["[DNT] Stable Area Visual"] = {
1262544,
},
["[DNT] Highlight Enemy"] = {
1262545,
},
["[DNT] Highlight Enemy - Player Aura"] = {
1262546,
},
["Llevando una espora bomba"] = {
1262560,
},
["Fuerza de conexión"] = {
1262562,
},
["Don de la hoja"] = {
1262565,
},
["Arco de tormenta"] = {
1262569,
1262580,
1262586,
1262600,
1262614,
},
["12.0 Delves - Twilights Blade - NPCs Interact - Ad on Aura: CustomSpell04 + Cower (Hufton)"] = {
1262570,
},
["Indumentaria: Atuendo de medianoche de hechicero"] = {
1262572,
},
["Oración cinérea"] = {
1262573,
1267140,
},
["Indumentaria: Atuendo azur de hechicero"] = {
1262576,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1262578,
},
["Marca del señor de la Plaga"] = {
1262582,
1262596,
},
["Cell Chosen 002"] = {
1262583,
},
["Indumentaria: Atuendo sepia de hechicero"] = {
1262584,
},
["Indumentaria: Atuendo verdeante de hechicero"] = {
1262585,
},
["Cancel Highlights (DNT)"] = {
1262587,
},
["Attack1H>Dodge [DNT]"] = {
1262589,
},
["Aura de entrenamiento: 1M>Herir/1M>Esquivar (más rápido)"] = {
1262590,
},
["Indumentaria: Atuendo nebuloso de hechicero"] = {
1262591,
},
["Indumentaria: Atuendo profundo de hechicero"] = {
1262592,
},
["Cell Summon"] = {
1262597,
1270284,
},
["Cavar tumba"] = {
1262598,
1263400,
1276644,
1276645,
1276646,
1276647,
},
["Preparación permanente"] = {
1262603,
},
["Library [DNT]"] = {
1262606,
},
["[DNT] Untethered Visual"] = {
1262609,
},
["Armas de la muralla"] = {
1262610,
},
["Shado en el campo de batalla"] = {
1262612,
},
["Indumentaria: Atuendo de camuflaje de hechicero"] = {
1262613,
},
["Indumentaria: Atuendo ladrillo de hechicero"] = {
1262615,
},
["Highlight Disrupt  (DNT)"] = {
1262620,
},
["Highlight Wind Shear (DNT)"] = {
1262621,
},
["Highlight Mind Freeze (DNT)"] = {
1262622,
},
["Infusión de huesos"] = {
1262625,
1276648,
},
["Sapotatordo"] = {
1262626,
},
["Chof de saco de huevos"] = {
1262627,
},
["Espíritu del despertar"] = {
1262628,
1263631,
},
["Vertido Arcano"] = {
1262630,
1264042,
},
["[DNT] Untethered Tether Spawn Visual"] = {
1262631,
},
["Campo frangible"] = {
1262632,
1270246,
},
["Indumentaria: Atuendo vivaz de hechicero"] = {
1262639,
},
["Indumentaria: Atuendo descolorido de hechicero"] = {
1262640,
},
["Indumentaria: Atuendo zanahoria de hechicero"] = {
1262641,
},
["Indumentaria: Atuendo rosado de hechicero"] = {
1262642,
},
["Indumentaria: Vestiduras ciruela de hechicero"] = {
1262644,
},
["Tumbas poco profundas"] = {
1262646,
1262726,
1263115,
1276640,
},
["Apagar almas"] = {
1262648,
1262652,
1262663,
1262665,
},
["[DNT] Phase Visuals"] = {
1262657,
},
["Mordisco bien grande"] = {
1262658,
},
["Embate sofocante"] = {
1262660,
1262661,
},
["Texto RP de Falla de Vacío"] = {
1262666,
},
["Avatar de Yu'lon"] = {
1262667,
},
["[DNT] Check Auras for Kill Credit"] = {
1262671,
1320865,
},
["Sabiduría fluida"] = {
1262672,
1262682,
},
["[DNT] Set Housing Return Location"] = {
1262673,
},
["Indumentaria: Atuendo de danzarraíces hara'ti"] = {
1262677,
},
["Indumentaria: Vestimenta de celador de raíces hara'ti"] = {
1262685,
},
["Ethereal Prisoners Target Arrow [DNT]"] = {
1262686,
},
["12.0 Delves - Fungarians03 - V01 - Spell Visual: Dizzy (Hufton)"] = {
1262687,
},
["Indumentaria: Indumentaria de explorador hara'ti"] = {
1262689,
},
["Highlight Counterspell (DNT)"] = {
1262690,
},
["Highlight Kick (DNT)"] = {
1262691,
},
["Highlight Counter Shot (DNT)"] = {
1262692,
},
["Indumentaria: Armadura de guardián hara'ti"] = {
1262693,
},
["Highlight Muzzle (DNT)"] = {
1262696,
},
["Highlight Solar Beam (DNT)"] = {
1262698,
},
["Highlight Skull Bash (DNT)"] = {
1262700,
},
["Highlight Spear Hand Strike (DNT)"] = {
1262706,
},
["Highlight Quell (DNT)"] = {
1262708,
},
["Highlight Pummel  (DNT)"] = {
1262712,
},
["Tótem maldito"] = {
1262721,
},
["Indumentaria: Vestiduras carmesíes de hechicero"] = {
1262725,
},
["[DNT] Domanaar Void Orb Channel"] = {
1262727,
},
["Indumentaria: Vestiduras violetas de hechicero"] = {
1262728,
},
["Indumentaria: Vestiduras acuáticas de hechicero"] = {
1262729,
},
["Indumentaria: Vestiduras nevadas de hechicero"] = {
1262730,
},
["Alimentar - Anular"] = {
1262731,
},
["Indumentaria: Vestiduras soleadas de hechicero"] = {
1262732,
},
["Eco de la Luz en erupción"] = {
1262736,
},
["Eco del Vacío en erupción"] = {
1262737,
},
["Arathi Highlands Warlock Check (DNT)"] = {
1262741,
},
["Explosión de helada"] = {
1262742,
1262745,
1262750,
1262772,
1262842,
1263119,
1276191,
1276239,
1276511,
},
["Arrasando"] = {
1262743,
1262744,
},
["Complete Warlock Step (DNT)"] = {
1262748,
},
["Template - Trinket - Stat Effect"] = {
1262752,
},
["Plegaria de bendición"] = {
1262755,
1262758,
1262760,
1262763,
1262766,
},
["Estampida de los ancestros"] = {
1262756,
},
["Carga del escondido"] = {
1262759,
1262771,
1263134,
},
["Salva de barriles"] = {
1262764,
},
["Hider Burden - Attracting Attention"] = {
1262767,
1263135,
},
["Highlight Rebuke (DNT)"] = {
1262770,
},
["[DNT] Soothing Mist Held Item Test"] = {
1262780,
},
["Marca del ojo de los magos"] = {
1262824,
},
["Portal de correos de Estampilla"] = {
1262825,
},
["[DNT] Defense Position Base"] = {
1262826,
},
["Consola estelar de los Aldor"] = {
1262828,
},
["Mesa de trabajo de boticario"] = {
1262829,
},
["[DNT] Steward Tees Up Teleport"] = {
1262831,
},
["Prole esmeralda"] = {
1262832,
},
["[DNT] Teleport Removal Aura - Cover"] = {
1262833,
},
["Aguja de espiral dorada"] = {
1262837,
},
["[DNT] Inquisitive Bee - Self Spawn"] = {
1262839,
},
["Draco sangriento de Gladiador galáctico"] = {
1262840,
},
["[DNT] Teleport Removal Aura - For Realz"] = {
1262841,
},
["Dualidad"] = {
1262843,
},
["Frío fundido"] = {
1262844,
},
["Paliza espiritual"] = {
1262846,
1262848,
1262854,
1262858,
1262903,
1262913,
1262924,
1262927,
1263142,
1263143,
1263144,
1263145,
1263146,
1263147,
1269144,
},
["¡¡Largo!!"] = {
1262849,
},
["Pilar de espiral de trueno azur"] = {
1262850,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Sparring (Hufton)"] = {
1262851,
},
["FX - Helpers - VoidSpire - 01 - Pool - Aura - EZ"] = {
1262852,
},
["Tinta virulenta"] = {
1262855,
},
["Poción de sanación potente"] = {
1262857,
},
["[DNT] Talking Head: Scenario C1 S2"] = {
1262864,
},
["Añadir poste de encuadre de Nazjatar"] = {
1262867,
},
["Añadir anémonas espirituales"] = {
1262868,
},
["Añadir bandeja para postres elegante de Lunargenta"] = {
1262869,
},
["Añadir bandeja para fiestas de Canción Eterna"] = {
1262870,
},
["Añadir estantería de eremita vacía"] = {
1262871,
},
["Añadir bañera de Orgrimmar"] = {
1262872,
},
["Esencia de carroña"] = {
1262873,
},
["Cadenas Mk. 11"] = {
1262886,
},
["Haz de esporas"] = {
1262892,
},
["Stand Here Area Trigger Properties Visual [DNT]"] = {
1262893,
},
["Rehabilitar a Protestón"] = {
1262898,
},
["Cuchillo de peletería forjado por el sol"] = {
1262899,
},
["Rehabilitar a F'liks"] = {
1262904,
},
["Cuchillo de desuello forjado por el sol"] = {
1262905,
},
["Rehabilitar a T'omm"] = {
1262906,
},
["Rehabilitar a N'ala"] = {
1262907,
},
["Permanent Feign Death (Lightbloom, Dragonhawk) - COSMETIC AURA ONLY"] = {
1262909,
},
["Indumentaria: Atavío corrupto del cruzado"] = {
1262915,
},
["Permanent Feign Death (Lightbloom, Lynx) - COSMETIC AURA ONLY"] = {
1262917,
},
["[Do not use][DNT][UX ONLY]Bubble of Reclamation"] = {
1262918,
},
["Piqueta forjada por el sol"] = {
1262919,
},
["[Do not use][DNT][UX ONLY]Tidepiercer's Rush"] = {
1262921,
},
["[DNT] Domanaar Tower - Shield Effects + Collision"] = {
1262922,
},
["Do, hijo de Fi'lo"] = {
1262925,
},
["<DNT> 12.0.5 Sites - Generic - Corrupted Creature Spawn"] = {
1262931,
},
["Disable Initial Beckon [DNT]"] = {
1262932,
1275546,
},
["Enable Initial Beckon [DNT]"] = {
1262933,
1275545,
},
["[dnt] shadow power no stance"] = {
1262936,
},
["Cargando poder"] = {
1262940,
},
["Añadir estandarte de los Mag'har de Terrallende"] = {
1262944,
},
["Añadir espantapájaros arakkoa de señuelo"] = {
1262945,
},
["Añadir tótem del Rey Garra"] = {
1262946,
},
["Añadir pedestal con holoproyector draenei"] = {
1262947,
},
["Añadir cápsula criogénica del Castillo de la Tempestad"] = {
1262948,
},
["Añadir telar de tejedor draenei"] = {
1262949,
},
["Añadir transmisor draenei"] = {
1262950,
},
["Añadir letrero de cristal"] = {
1262951,
},
["Añadir mesa redonda draenei dorada"] = {
1262952,
},
["Añadir estantería de los Aldor"] = {
1262953,
},
["Añadir aplique de Shattrath"] = {
1262954,
},
["Añadir poste de luz de Shattrath"] = {
1262955,
},
["Añadir gran mantón de los exiliados"] = {
1262956,
},
["Añadir banco de Dalaran plateado"] = {
1262957,
},
["Añadir poste de Dalaran"] = {
1262958,
},
["Reaparición de encuentro"] = {
1262959,
},
["Añadir buzón en bolsa wolvar"] = {
1262960,
},
["Añadir estandarte de Dalaran dorado"] = {
1262963,
},
["Añadir estantería de erudito de Dalaran"] = {
1262964,
},
["Añadir candelabro solar del Kirin Tor"] = {
1262965,
},
["Añadir cajón del Kirin Tor"] = {
1262966,
},
["Añadir cartel callejero de Dalaran"] = {
1262968,
},
["Añadir mesa de cristal del Kirin Tor"] = {
1262969,
},
["Añadir orbe de sangre San'layn"] = {
1262970,
},
["Añadir bote de Peste de Corona de Hielo"] = {
1262971,
},
["Añadir equipo de alquimista pandaren"] = {
1262976,
},
["Añadir banco de Halaa"] = {
1262977,
},
["Añadir taladro de relámpagos mogu reconstruido"] = {
1262979,
},
["Loa de la guerra"] = {
1262986,
},
["Añadir barril de madera a la deriva"] = {
1262991,
},
["Añadir cabaña de madera a la deriva múrloc"] = {
1262992,
},
["Añadir montón de madera a la deriva"] = {
1262993,
},
["Añadir confalón Conchascama"] = {
1262994,
},
["Añadir campanillas de viento de múrloc"] = {
1262995,
},
["Pulso purulento"] = {
1262997,
1263000,
},
["Runa de Fuego desatado"] = {
1263002,
1279599,
1286970,
},
["Añadir estantes expositores de Dalaran"] = {
1263006,
},
["Añadir pilón detector de errores fallido"] = {
1263007,
},
["Añadir martillo automático de Dalaran"] = {
1263008,
},
["Añadir surtido de joyero de Suramar"] = {
1263009,
},
["Añadir bolsa de escamas de los nagas"] = {
1263010,
},
["Añadir premio eterno de Azshara"] = {
1263011,
},
["Añadir blandón de Azshara"] = {
1263012,
},
["Añadir silla de alma aspirante"] = {
1263013,
},
["Añadir poste de luz de Ardenweald"] = {
1263014,
},
["Añadir cajón maldraxxi"] = {
1263015,
},
["Añadir escrito sobre rituales maldraxxi"] = {
1263016,
},
["Añadir barril de ánima kyriano"] = {
1263017,
},
["Añadir santuario de la hoya de las sílfides nocturnas"] = {
1263018,
},
["Añadir mesa de maleficios de los Especuladores"] = {
1263019,
},
["Añadir cestas colgantes de Ardenweald"] = {
1263020,
},
["Añadir cajón de almacenamiento de Revendreth grande"] = {
1263021,
},
["Añadir alfombra de cuero cosido de margrave"] = {
1263022,
},
["Añadir estantería del Cártel Ta"] = {
1263025,
},
["Moverse rápidamente"] = {
1263027,
},
["Dummy - Active [DNT]"] = {
1263028,
1263967,
},
["Añadir cajón de captura del Cártel Xy"] = {
1263029,
},
["Indumentaria: Atavío crepuscular del cruzado"] = {
1263030,
},
["Añadir fuente titánica de Tyrhold"] = {
1263035,
},
["Añadir silla de cavador kóbold"] = {
1263037,
},
["Añadir trío de velas de kóbold"] = {
1263038,
},
["Añadir carro kóbold"] = {
1263039,
},
["Añadir toldo de madera adornado con velas"] = {
1263040,
},
["Añadir expositor de velas de maestro de la cera"] = {
1263042,
},
["Indumentaria: Atavío vengativo del cruzado"] = {
1263043,
},
["[DNT] Prop: IsFood"] = {
1263069,
},
["[DNT] Event Boundary - Safe"] = {
1263075,
},
["Azotador desarraigado"] = {
1263077,
1263087,
},
["Sombrilince irritado"] = {
1263081,
},
["Activar Buscar madera"] = {
1263084,
},
["Añadir tótem de Cima del Trueno"] = {
1263085,
},
["Añadir ídolo tallado de Halazzi, loa de la caza"] = {
1263088,
},
["Cancelar Esfumarse y reaparecer (con sonido)"] = {
1263091,
},
["Llamada fúngica"] = {
1263092,
1263094,
1263108,
},
["[DNT] Void Orb - Ground Effect - FX (JTL)"] = {
1263097,
},
["Latigazo de flor de Luz"] = {
1263101,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy04.m2"] = {
1263103,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy05.m2"] = {
1263105,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner03.m2"] = {
1263106,
},
["Añadir estatua gnomesca de jardín exuberante"] = {
1263112,
},
["[DNT] Clear Quest Test"] = {
1263116,
},
["Random Conversation (DNT)"] = {
1263117,
},
["Difundir la verdad"] = {
1263118,
},
["Fallecimiento sensiblero"] = {
1263121,
},
["Añadir estandarte de horizonte del Kirin Tor"] = {
1263122,
},
["Añadir jaula colgante de acero vil"] = {
1263123,
},
["Añadir expositor de pescador del Ventajo escaso"] = {
1263124,
},
["Añadir tendedero gilneano"] = {
1263125,
},
["Añadir red de pesca de pandaren"] = {
1263126,
},
["Añadir elekk de peluche muy querido"] = {
1263127,
},
["Añadir cometa de águila Cuerno del Cielo voladora"] = {
1263128,
},
["Añadir plataforma de teletransporte k'areshi"] = {
1263132,
},
["Añadir expositor de pescador del Ventajo"] = {
1263133,
},
["[DNT] Inquisitive Fly Swarm - Self Spawn"] = {
1263139,
},
["Indumentaria: Atavío piadoso del cruzado"] = {
1263140,
},
["Añadir blandón naakroano"] = {
1263150,
},
["Añadir pilón de recolección de la Guardia de las Sombras"] = {
1263151,
},
["Añadir portal del Protectorado K'areshi"] = {
1263152,
},
["Añadir sifón de energía de la Guardia de las Sombras"] = {
1263153,
},
["[DNT] Void Bait Blocker Aura"] = {
1263233,
},
["Fuente titánica de Tyrhold"] = {
1263237,
},
["Poste de luz de Ardenweald"] = {
1263238,
},
["Barril de ánima kyriano"] = {
1263239,
},
["Cajón de captura del Cártel Xy"] = {
1263240,
},
["Mesa de maleficios de los Especuladores"] = {
1263241,
},
["Pulso de tambores"] = {
1263242,
1263279,
1263283,
1263314,
1263340,
},
["Estantería del Cártel Ta"] = {
1263243,
},
["Corazón del Buey"] = {
1263245,
},
["Entablado"] = {
1263246,
},
["Cestas colgantes de Ardenweald"] = {
1263247,
},
["[DNT] Void Bait Extra Button"] = {
1263248,
},
["Abrasamiento astral"] = {
1263250,
},
["[DNT] Pinata Candy Despawn"] = {
1263254,
},
["[DNT] Pinata Candy Loot"] = {
1263258,
},
["[DNT] summon candy"] = {
1263259,
1319832,
},
["Vanguardia - Anular nombre de Hueste de la Devoración"] = {
1263267,
},
["[DNT] summon candy - Periodic"] = {
1263268,
},
["[DNT] Vanguard Cosmetic Phase"] = {
1263270,
},
["Perdiendo la aleta"] = {
1263271,
1263275,
1263281,
},
["Silla de alma aspirante"] = {
1263272,
},
["Hogares"] = {
1263273,
},
["[DNT] Spore Stalker Cosmetics"] = {
1263274,
},
["Solicitar martillo de tormenta"] = {
1263276,
},
["Cajón de almacenamiento de Revendreth grande"] = {
1263278,
},
["Escrito sobre rituales maldraxxi"] = {
1263285,
},
["Indumentaria: Lana de wendigo"] = {
1263286,
},
["Inspiración esperanzadora"] = {
1263287,
},
["Santuario de la hoya de las sílfides nocturnas"] = {
1263293,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Force Choke and Strangle (Hufton)"] = {
1263294,
},
["[DNT] Spawn Check: Population"] = {
1263295,
},
["Vacío aplastante"] = {
1263297,
1263304,
1279354,
1279437,
},
["[DNT] Fake Combat"] = {
1263298,
1318896,
},
["[DNT] Fake Attack"] = {
1263299,
1263300,
},
["[DNT] Murloc Wave"] = {
1263301,
},
["[DNT] Decorating - Disable All the Things - Decor Editor"] = {
1263303,
},
["Alfombra de cuero cosido de margrave"] = {
1263308,
},
["[DNT]Energy Aura"] = {
1263311,
},
["Cajón maldraxxi"] = {
1263313,
},
["Sujetando arma"] = {
1263315,
},
["[DNT] Decorating - Disable All the Things - Room Editor"] = {
1263316,
},
["El viento despertado"] = {
1263318,
},
["Martillo automático de Dalaran"] = {
1263319,
},
["Pilón detector de errores fallido"] = {
1263338,
},
["[DNT] Oubliette Cosmetic"] = {
1263341,
},
["Estantes expositores de Dalaran"] = {
1263344,
},
["Surtido de joyero de Suramar"] = {
1263351,
},
["AI Brain - Twilights Blade - NPCs Interact - Ad on Aura: ChannelCastOmni and Birth (Hufton)"] = {
1263354,
},
["Ejecución inminente"] = {
1263357,
},
["Act 1 - Q05 - Portal to K'aresh [DNT]"] = {
1263359,
},
["Elekk de peluche muy querido"] = {
1263360,
},
["[DNT]Add Speed Bump"] = {
1263362,
},
["Fuegos ascendentes"] = {
1263363,
},
["Act 1 - Q05 - Portal to K'aresh - Cast After Teleport [DNT]"] = {
1263366,
},
["3 del Vacío"] = {
1263367,
},
["2 del Vacío"] = {
1263368,
},
["Merodeador pieltitilo cielozarpa"] = {
1263369,
},
["1 del Vacío"] = {
1263370,
},
["0 del Vacío"] = {
1263371,
},
["Hiding Things (DNT)"] = {
1263379,
1282318,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Estrellas ascendentes"] = {
1263382,
1263401,
},
["Alacortada engendro oscuro"] = {
1263384,
},
["Trepar por escala"] = {
1263385,
1263386,
},
["Lupino carmesí"] = {
1263387,
},
["Cell Chosen 003"] = {
1263391,
},
["Cell Chosen 004"] = {
1263392,
},
["Cell Chosen 005"] = {
1263394,
},
["Cell Chosen 006"] = {
1263395,
},
["Cell Chosen 007"] = {
1263396,
},
["Cell Chosen 008"] = {
1263397,
},
["Cell Chosen 009"] = {
1263398,
},
["Embate rezumante"] = {
1263399,
},
["[DNT] Hold Hammer Aura - Default"] = {
1263404,
},
["[DNT] Hammers On Back Aura - Cosmetic"] = {
1263405,
},
["[DNT] Hold Hammer Aura - Berserker"] = {
1263409,
},
["Cosmetic Stabbing [DNT]"] = {
1263411,
},
["[DNT] Hold Hammer Aura - Weak"] = {
1263414,
},
["L'ura"] = {
1263421,
1263426,
1263428,
1263431,
1263433,
1263434,
1275540,
},
["[DNT] Hold Hammer Aura - Cleave"] = {
1263423,
},
["Microsingularidad"] = {
1263427,
},
["[DNT] Equip Random Hammers"] = {
1263429,
},
["[DNT] Teleport to Teleport Return"] = {
1263439,
},
["Infusión de ánima del ocaso"] = {
1263446,
1263447,
},
["Gancho gravitacional"] = {
1263451,
},
["Añadir dije sencillo de hueso atado"] = {
1263452,
},
["Añadir dije tribal de marca de viento"] = {
1263453,
},
["Añadir dije de soñador Amani"] = {
1263454,
},
["Añadir dije de cuerda con huesos"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Añadir anillo trol purificado"] = {
1263457,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01.m2"] = {
1263458,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02.m2"] = {
1263459,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03.m2"] = {
1263460,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04.m2"] = {
1263461,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05.m2"] = {
1263462,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope06.m2"] = {
1263463,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07.m2"] = {
1263464,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08.m2"] = {
1263465,
},
["Añadir piña Amani ardiente"] = {
1263466,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02_NoAnim.m2"] = {
1263467,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03_NoAnim.m2"] = {
1263468,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04_NoAnim.m2"] = {
1263469,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05_NoAnim.m2"] = {
1263470,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08_NoAnim.m2"] = {
1263471,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09_NoAnim.m2"] = {
1263472,
},
["[DNT] Toss Weapon - Impact on Guards"] = {
1263479,
},
["Añadir raptor de peluche muy querido"] = {
1263485,
},
["Añadir estandarte de diplomático Furiarena"] = {
1263486,
},
["Añadir tótem de los Sabiomar"] = {
1263487,
},
["Añadir vara de encantador Drust"] = {
1263488,
},
["Añadir cojín enrollado de aspirante kyriano"] = {
1263489,
},
["Quemadura de pie caliente"] = {
1263490,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09.m2"] = {
1263493,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07_NoAnim.m2"] = {
1263495,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope10_Long_NoAnim.m2"] = {
1263496,
},
["Añadir barrica de madera reforzada"] = {
1263497,
},
["Añadir barrica de madera reforzada abierta"] = {
1263498,
},
["Añadir silla fúngica de jardín exuberante"] = {
1263499,
},
["Añadir ventana de flor primaveral"] = {
1263500,
},
["Añadir glorieta de flor primaveral"] = {
1263501,
},
["Añadir cama de madera refinada"] = {
1263502,
},
["[DNT]Energy Controller"] = {
1263504,
},
["Carrerilla de fase"] = {
1263506,
1263509,
1263510,
1263511,
1263512,
1263516,
1263517,
1263518,
1263519,
1263520,
1263521,
1263522,
1277351,
1277352,
1277353,
1277354,
1277355,
1277356,
1280064,
1280065,
1280066,
1280067,
1280070,
1280889,
1284778,
1284790,
1284792,
1284793,
},
["Bomba del Vacío potenciada"] = {
1263507,
},
["Nova umbría"] = {
1263508,
},
["Aura de haz"] = {
1263513,
1263515,
},
["Tajo sangrante"] = {
1263527,
},
["Fuerza repulsiva"] = {
1263533,
},
["Residual del Vacío"] = {
1263540,
1263541,
},
["Infusión del Vacío en masa"] = {
1263542,
},
["Equipo de alquimista pandaren"] = {
1263548,
},
["Taladro de relámpagos mogu reconstruido"] = {
1263551,
},
["[DNT] Forgotten Oubliette - Interact, Increment PDE"] = {
1263552,
1263554,
1263555,
1263556,
1263607,
},
["Red de pesca de pandaren"] = {
1263553,
},
["[DNT] Forgotten Oubliette - Missile"] = {
1263557,
},
["Orbe de sangre San'layn"] = {
1263558,
},
["Bote de Peste de Corona de Hielo"] = {
1263559,
},
["[DNT] Forgotten Oubliette - Feeding Time - Eating Aura"] = {
1263560,
},
["[DNT] Forgotten Oubliette - Feeding Time - Periodic Missile"] = {
1263561,
},
["Banco de Dalaran plateado"] = {
1263562,
},
["Cartel callejero de Dalaran"] = {
1263564,
},
["[DNT] Forgotten Oubliette - Feeding Time - Final Meat Missiles"] = {
1263565,
},
["[DNT] Forgotten Oubliette - Feeding Time - Treasure Missile"] = {
1263567,
},
["Estantería de erudito de Dalaran"] = {
1263570,
},
["[DNT] Forgotten Oubliette - SendEvent + Blocker"] = {
1263571,
},
["Maldición de transformación"] = {
1263573,
},
["Cajón del Kirin Tor"] = {
1263574,
},
["Poste de Dalaran"] = {
1263575,
},
["Mesa de cristal del Kirin Tor"] = {
1263577,
},
["Player Action React (DNT)"] = {
1263578,
1265011,
},
["Destrozahelada"] = {
1263580,
1263585,
1263588,
1263590,
},
["Crecimiento de luz"] = {
1263581,
1263638,
1263645,
1263662,
1277293,
},
["OnGhost Handler (Harpooned Cosmetic!) [DNT]"] = {
1263584,
},
["Sombra etérea"] = {
1263589,
},
["Capón de propulsión"] = {
1263591,
},
["Detonación de helada"] = {
1263597,
},
["Sujetando una pluma"] = {
1263599,
},
["Solo salta cargado"] = {
1263603,
},
["Candelabro solar del Kirin Tor"] = {
1263605,
},
["Cosmetic Luminbulb [DNT]"] = {
1263608,
},
["Buzón en bolsa wolvar"] = {
1263613,
},
["Inversión nigromántica"] = {
1263616,
},
["[DNT]Cynosure Bubble"] = {
1263618,
},
["Ritual de asedio entrópico"] = {
1263619,
},
["Estandarte de Dalaran dorado"] = {
1263620,
},
["Forzar almas"] = {
1263621,
},
["Cosmosis"] = {
1263623,
1263626,
1263821,
},
["Falla del olvido"] = {
1263625,
1282133,
1282134,
1282135,
1282136,
},
["Estandarte de horizonte del Kirin Tor"] = {
1263627,
},
["Cogollo esparcidor"] = {
1263628,
1271385,
},
["Alfombrilla del Campamento Narache"] = {
1263633,
},
["Halcón zancudo espectral"] = {
1263635,
},
["Eructar esporas"] = {
1263636,
1263637,
1263639,
1263642,
},
["Cápsula criogénica del Castillo de la Tempestad"] = {
1263643,
},
["Semilla de esperanza radiante"] = {
1263644,
1263652,
1285918,
},
["Semilla con resplandor suave"] = {
1263648,
},
["En la realidad"] = {
1263649,
},
["Pedestal con holoproyector draenei"] = {
1263654,
},
["Housing Reaction Debug - Show Table - (STM)"] = {
1263655,
},
["Depredador oculto"] = {
1263657,
1263658,
1263660,
},
["Housing Reaction Debug - Erase Table"] = {
1263659,
},
["Transmisor draenei"] = {
1263663,
},
["Indumentaria: Legado de la Isla Errante"] = {
1263665,
1263719,
1272412,
},
["Summon Students [DNT]"] = {
1263668,
1263672,
},
["Gran mantón de los exiliados"] = {
1263669,
},
["Juicio del señor de la Plaga"] = {
1263671,
1263691,
1263695,
1263700,
1263701,
},
["[DNT] Sniper Rifle Vehicle - Summon Lysikas"] = {
1263673,
},
["[DNT] Summon Decimus"] = {
1263674,
1263689,
1266804,
1267076,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle, Aura"] = {
1263678,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle Reverse Cast"] = {
1263679,
},
["Esporas lumínicas"] = {
1263680,
},
["[DNT] Mirror Player"] = {
1263681,
},
["[DNT] Sniper Rifle Vehicle - Maintain Summon"] = {
1263684,
},
["Cincel"] = {
1263685,
},
["Void Energy [DNT]"] = {
1263686,
1263687,
1263694,
},
["[dnt] Summon spell casting bunny"] = {
1263688,
},
["[DNT] Cancel Decimus Aura"] = {
1263690,
},
["Telar de tejedor draenei"] = {
1263692,
},
["Eligiendo lápida"] = {
1263693,
1263749,
1263822,
1263830,
1263833,
1263836,
1263860,
1263862,
1306417,
1306422,
},
["KCtP: Speak to Delegate [DNT]"] = {
1263696,
},
["[DNT] Cosmetic - Loa Avatar Mask"] = {
1263703,
1263705,
1263706,
1263707,
},
["AI Mount Cover [DNT]"] = {
1263708,
},
["[DNT]Cosmic Water Visual"] = {
1263709,
},
["Aplastamiento hendiente"] = {
1263710,
},
["Cutscene ZQI - Cleanup [DNT]"] = {
1263712,
},
["Cutscene ZQI - Play [DNT]"] = {
1263713,
},
["Flor de esperanza radiante"] = {
1263715,
},
["Himno discordante"] = {
1263718,
1263722,
1263724,
1263728,
1263731,
1263732,
},
["[DNT] Pickup"] = {
1263734,
},
["Añadir manzano otoñal de Elwynn"] = {
1263736,
},
["Añadir manzano otoñal del Punto de la Fundadora"] = {
1263737,
},
["Escoba de Lunargenta"] = {
1263739,
},
["[DNT] Create Silvermoon Broom"] = {
1263740,
},
["Start Conversation if Condition is True[DNT]"] = {
1263742,
1263758,
},
["Camorra a puñetazos"] = {
1263745,
},
["Enjambre radiante"] = {
1263747,
},
["Start Conversation - Send to Q03b [DNT]"] = {
1263748,
},
["Start Conversation - Send to Q05 [DNT]"] = {
1263751,
1263757,
},
["Kill Credit [DNT] SELF"] = {
1263754,
},
["Start Conversation - Send to Q03a [DNT]"] = {
1263755,
},
["Cierre del Vacío"] = {
1263760,
},
["[DNT] Seeker Statue Cosmetic - Talk 01"] = {
1263761,
},
["Kill Credit [DNT] THREAT LIST"] = {
1263769,
},
["Kill Credit [DNT] PERIODIC AURA"] = {
1263771,
},
["[DNT] Seeker Statue Cosmetic - Talk 02"] = {
1263773,
},
["[DNT] Seeker Statue Cosmetic - Talk 03"] = {
1263776,
},
["Ráfaga sanguinaria"] = {
1263781,
1263786,
1263789,
},
["Caminar hacia la Luz"] = {
1263782,
1263963,
},
["Eco Sagrado"] = {
1263783,
1263785,
1266724,
},
["Resplandor infinito"] = {
1263787,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5]"] = {
1263790,
},
["Comunidad"] = {
1263791,
},
["Añadir remo de río del Ventajo"] = {
1263792,
},
["Añadir alfombra cosida adornada con colmillos"] = {
1263793,
},
["Añadir alfombra cosida pequeña"] = {
1263794,
},
["Añadir segmento de tubería de los etéreos"] = {
1263795,
},
["Añadir segmento de tubería de los etéreos en ángulo"] = {
1263796,
},
["Añadir segmento de tubería de los etéreos largo"] = {
1263797,
},
["Añadir segmento de tubería de los etéreos acodado"] = {
1263798,
},
["Añadir bañera de madera vacía"] = {
1263799,
},
["Embestida de la Luz"] = {
1263800,
1263801,
1263802,
1263803,
1263804,
1263805,
},
["Estantería de los Aldor"] = {
1263810,
},
["Mesa redonda draenei dorada"] = {
1263811,
},
["Banco de Halaa"] = {
1263812,
},
["Letrero de cristal"] = {
1263813,
},
["Tótem del Rey Garra"] = {
1263814,
},
["Poste de luz de Shattrath"] = {
1263815,
},
["Aplique de Shattrath"] = {
1263817,
},
["Espantapájaros arakkoa de señuelo"] = {
1263818,
},
["Estandarte de los Mag'har de Terrallende"] = {
1263819,
},
["Tajo oculto"] = {
1263827,
1263840,
1263884,
1263885,
1263890,
1271863,
},
["Daño cristalino"] = {
1263828,
1285687,
},
["[DNT] Instakill Other"] = {
1263845,
},
["<DNT> Void Obelisk Spawn"] = {
1263847,
},
["[DNT] Light Trail Scene"] = {
1263848,
},
["Indumentaria: Tejido mágico carbón elaborado"] = {
1263852,
},
["Cojín enrollado de aspirante kyriano"] = {
1263853,
},
["Indumentaria: Tejido mágico lavanda elaborado"] = {
1263854,
},
["Indumentaria: Tejido mágico rubí elaborado"] = {
1263856,
},
["Indumentaria: Tejido mágico dorado elaborado"] = {
1263857,
},
["Raptor de peluche muy querido"] = {
1263858,
},
["Estandarte de diplomático Furiarena"] = {
1263859,
},
["Tótem de los Sabiomar"] = {
1263870,
},
["Vara de encantador Drust"] = {
1263877,
},
["Obsequio de la naturaleza"] = {
1263879,
1264376,
},
["Alkahest"] = {
1263882,
},
["Añoranza melancólica"] = {
1263897,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Missiles to boss"] = {
1263899,
},
["Zarpazo oculto"] = {
1263902,
1263903,
1263904,
1263906,
1263908,
},
["[DNT] Rare Pet Cosmetic Sparkles"] = {
1263905,
},
["[DNT] Reputation"] = {
1263907,
},
["[DNT] Light Trail Blocker"] = {
1263910,
},
["Dardo de luna"] = {
1263911,
},
["[dnt] Channel: Capture Arcane"] = {
1263914,
},
["[DNT] Chloroceros Bud"] = {
1263915,
},
["Tiritaraña"] = {
1263916,
},
["Brazales de guardia apocalíptico"] = {
1263917,
},
["Misterioso"] = {
1263918,
},
["[DNT] Bird Direction"] = {
1263919,
1263921,
1263922,
1263923,
1263924,
1286559,
1286562,
1286565,
1286568,
1286569,
1286583,
1286584,
1318367,
1318368,
1318438,
1318439,
1318440,
1318441,
1318442,
1318443,
1318444,
1318557,
1318558,
1318559,
1318560,
1318561,
1318562,
1318563,
1318570,
1318571,
1318572,
1318573,
1318574,
1318575,
1318576,
1326871,
1326872,
1326874,
1326878,
1326884,
1326885,
1326886,
1331557,
1332968,
},
["Nacido bajo el sol"] = {
1263920,
1264050,
},
["Añadir colgante glorioso de Rukhmar"] = {
1263925,
},
["Añadir Escritos de Reshad el Desterrado"] = {
1263926,
},
["Añadir pergamino del Adepto"] = {
1263927,
},
["Añadir herramientas de alquimia de los arakkoa"] = {
1263928,
},
["Añadir mesa circular del Trecho Celestial"] = {
1263929,
},
["Añadir estante de biblioteca de los altos arakkoa"] = {
1263930,
},
["Añadir estante de alquimista de los altos arakkoa"] = {
1263931,
},
["Añadir estante de los altos arakkoa"] = {
1263932,
},
["Añadir estatua \"Gloria creciente de Rukhmar\""] = {
1263933,
},
["Añadir ojo incorrupto de Terokk"] = {
1263936,
},
["Teletransporte a la Ciudad de Lunargenta"] = {
1263937,
},
["Ansia del superdepredador oculto"] = {
1263939,
},
["Orbes del caos"] = {
1263940,
1263943,
1263950,
1263953,
1263958,
1264232,
},
["Rapidez infernal"] = {
1263941,
},
["Fus..."] = {
1263942,
},
["[DNT]Goods Tracker - Alchemy"] = {
1263944,
},
["[DNT]Goods Tracker - Books"] = {
1263945,
},
["[DNT]Goods Tracker - Cloth"] = {
1263946,
},
["Summon Students - Twilight Cult [DNT]"] = {
1263948,
1263960,
1264058,
},
["[DNT]Goods Tracker - Food"] = {
1263949,
},
["[DNT]Goods Tracker - Fossils"] = {
1263951,
},
["[DNT] Nanea Shoulders"] = {
1263952,
},
["[DNT]Goods Tracker - Gemstones"] = {
1263954,
},
["[DNT]Goods Tracker - Instruments"] = {
1263955,
},
["[DNT]Goods Tracker - Spices"] = {
1263956,
},
["[DNT]Goods Tracker - Weapons"] = {
1263957,
},
["Depredador acechante"] = {
1263962,
},
["Celo del Vacío portátil"] = {
1263966,
},
["Llevando antorcha"] = {
1263972,
},
["Añadir ventana de Cascohogar"] = {
1263973,
},
["Añadir segmento de tubería de los etéreos acodado expuesto"] = {
1263974,
},
["Añadir segmento de tubería de los etéreos largo expuesto"] = {
1263975,
},
["Near Key [DNT]"] = {
1263976,
},
["[DNT] Cheese Platter NOT USED"] = {
1263981,
},
["Masa condensada"] = {
1263983,
1285807,
1287450,
},
["[DNT] Passenger Shrink"] = {
1263990,
},
["[DNT] Remove Passenger Shrink"] = {
1263991,
},
["[DNT] Phase-Lost Player Vehicle"] = {
1263992,
},
["[DNT] Ride Player"] = {
1263993,
},
["[DNT] Avenging Wrath Cosmetic"] = {
1264002,
},
["Indumentaria: Vestiduras plateadas de guardia del sur"] = {
1264004,
},
["Ojo maligno"] = {
1264005,
1276730,
},
["Invocar Ojo de Gul'dan"] = {
1264006,
},
["Player Faction React (DNT)"] = {
1264007,
},
["Esperanza floreciente"] = {
1264008,
1264012,
},
["Indumentaria: Vestiduras doradas de guardia del sur"] = {
1264009,
},
["Entrar en el modo historia de la banda Marcha a Quel'Danas"] = {
1264010,
},
["Indumentaria: Vestiduras cobrizas de guardia del sur"] = {
1264011,
},
["Indumentaria: Vestiduras de hierro de guardia del sur"] = {
1264013,
},
["Rencor infernal"] = {
1264017,
1277151,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Hold Blood Elf Crate [DNT]"] = {
1264020,
},
["Añadir banco de madera acolchado"] = {
1264021,
},
["Añadir cajón de madera recia"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["La última luz"] = {
1264024,
1311977,
1317724,
},
["Cambio sombrío"] = {
1264027,
1264043,
1264051,
1264085,
1264088,
1264090,
1264099,
1264113,
1264162,
1264220,
1264241,
1264246,
1264252,
},
["Cauterizar toxinas"] = {
1264030,
},
["DF Timewalking Marker"] = {
1264032,
1264065,
},
["[DNT] Heal Zuljarra"] = {
1264033,
},
["[DNT Final Flame]"] = {
1264035,
},
["[DNT] Summon Fire Visual"] = {
1264039,
},
["Vinculación de las Sombras"] = {
1264041,
1264185,
1264186,
1264991,
},
["Añadir segmento de tubería de los etéreos de intersección expuesto"] = {
1264045,
},
["Añadir segmento de tubería de los etéreos acodado reforzado"] = {
1264046,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Shelf01.m2"] = {
1264049,
},
["Door Control VFX"] = {
1264053,
},
["Void VFX"] = {
1264054,
},
["Don de leyendas"] = {
1264055,
},
["[DNT] Lore Object"] = {
1264059,
1264060,
1264061,
1264062,
1264063,
1264064,
1264066,
1264067,
1264068,
1264069,
1264070,
1264071,
1264072,
1264073,
1264074,
1264075,
1264076,
1264077,
1264078,
1264079,
1264080,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["12.x Holiday - Hallow's End - PH Ghost-of-War - Test Ghost Spell"] = {
1264089,
},
["Apariciones del Vacío"] = {
1264096,
1264104,
1264107,
},
["[DNT] Hide Weapons"] = {
1264101,
},
["Hostigando mandíbulas"] = {
1264105,
1264109,
},
["El puño fúngico"] = {
1264111,
1264124,
1264132,
1264169,
},
["Escudo vil potenciado"] = {
1264114,
},
["Fuente dorada (mediana)"] = {
1264117,
1264145,
},
["Mención de la Expedición Dragontina"] = {
1264120,
},
["Mención de los Centauros Maruuk"] = {
1264121,
},
["Mención del Colmillarr de Iskaara"] = {
1264122,
},
["Mención del Acuerdo de Valdrakken"] = {
1264123,
},
["Mención de los Niffen de Loamm"] = {
1264125,
},
["Mención de los Celadores Oníricos"] = {
1264127,
},
["Recuperación soterrada"] = {
1264131,
},
["Fauces de gravilla"] = {
1264135,
},
["Llamas de velocidad"] = {
1264138,
},
["Bombardeo de esquisto"] = {
1264139,
1264142,
1264155,
1264160,
},
["Cáscara de huevo eterna"] = {
1264144,
},
["I Can Do This All Day [NYI]"] = {
1264149,
},
["Celeridad del renacido"] = {
1264150,
},
["Fuente dorada (grande)"] = {
1264152,
1264154,
},
["[DNT] Vale of Secrets Visionstone"] = {
1264153,
1264213,
},
["Temple oscuro"] = {
1264164,
},
["Carrillos tóxicos"] = {
1264168,
},
["[DNT] Light Effects Aura"] = {
1264170,
},
["Ayuda de Nalorakk"] = {
1264172,
1266516,
1266571,
1266572,
1266573,
1266574,
1290025,
},
["Jarra de diablillo"] = {
1264174,
},
["Aparición del Vacío"] = {
1264175,
1264176,
},
["Orbe cosmético"] = {
1264178,
1264179,
},
["Morder un hueso"] = {
1264180,
},
["Descarga de exposición"] = {
1264182,
},
["Portal a la Costa Abrupta"] = {
1264183,
},
["Engendro de Vyranoth"] = {
1264184,
},
["Oscuridad encadenadora"] = {
1264187,
},
["Cognición gnómica"] = {
1264189,
},
["Necroenlace"] = {
1264192,
1264193,
},
["Añadir segmento de tubería de los etéreos en ángulo expuesto"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Añadir Fuente fúngica de jardín exuberante"] = {
1264199,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01_Unlit.m2"] = {
1264200,
},
["[DNT] Extra Control Metal"] = {
1264201,
},
["[DNT] Confessor Revik Cosmetic"] = {
1264204,
},
["[DNT] Spear Transmog"] = {
1264207,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Say Something (Hufton)"] = {
1264210,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Spawn Spell (Hufton)"] = {
1264211,
},
["[DNT] Glade of Walking Memories Visionstone"] = {
1264214,
},
["[DNT] Veilroot Clearing Visionstone"] = {
1264216,
},
["Modificación de escala 50-150%"] = {
1264218,
},
["[DNT] Verdant Sepulcher Visionstone"] = {
1264219,
},
["Mordisco succionador"] = {
1264222,
},
["Iniciar desaparición"] = {
1264224,
},
["Alcance mortal"] = {
1264235,
},
["Percival"] = {
1264236,
},
["[DNT] I'm a Cradenza"] = {
1264239,
},
["Protección sobrenatural"] = {
1264240,
1284604,
1324100,
},
["Alfa fuera"] = {
1264242,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_StoneAltar01.m2"] = {
1264245,
},
["[DNT]Shadow Orb Stalker Visual"] = {
1264247,
},
["Oleadas umbrías"] = {
1264250,
1264257,
},
["[DNT] Spawn Fish Waves"] = {
1264254,
},
["Sombras de Puagh"] = {
1264259,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger A (Hufton)"] = {
1264260,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger B (Hufton)"] = {
1264262,
},
["Pulverización venenosa"] = {
1264265,
1264303,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger E (Hufton)"] = {
1264268,
},
["Legado de la Protectora"] = {
1264269,
},
["[DNT] Purchase"] = {
1264271,
},
["Paracaídas de saltador de setas"] = {
1264273,
},
["[DNT] Defense Choice - Ping Defense"] = {
1264275,
1264276,
1264277,
1264278,
},
["[DNT] Torentia Ravine Cosmetic"] = {
1264283,
},
["Puerta del abismo"] = {
1264286,
1264288,
1277359,
},
["Machaque de añublo"] = {
1264287,
},
["Clamacadáveres"] = {
1264289,
},
["Dominio de Argus"] = {
1264292,
1276163,
1276166,
1276190,
1276222,
1276318,
},
["Don de fluochampiñón"] = {
1264294,
},
["Bendición modesta de la Astuta"] = {
1264302,
},
["Rejuvenecimiento de fluochampiñón"] = {
1264305,
},
["Bombing Run Complete: Vehicle Exit [DNT]"] = {
1264312,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Voto de venganza de capibara"] = {
1264314,
1292164,
},
["Exhalación profunda"] = {
1264321,
},
["Explosión de Fríosombra"] = {
1264327,
},
["Enfoque devastador"] = {
1264330,
1277983,
},
["[DNT] Cosmetic Aura - Eagle Gylph (Green)"] = {
1264331,
},
["Expulsión de peste"] = {
1264336,
},
["Presteza empírea"] = {
1264337,
},
["Esbirro oscuro"] = {
1264345,
},
["Micelio amenazante"] = {
1264346,
},
["Pegotes de peste"] = {
1264347,
1264349,
1264352,
1264459,
1264460,
1264461,
},
["Indumentaria: Atavío elegante de caballero de sangre"] = {
1264348,
},
["Indumentaria: Atavío elegante del Refugio"] = {
1264350,
},
["Danza de la medianoche"] = {
1264351,
1264405,
1264407,
1264506,
1264568,
},
["Destello luciferino"] = {
1264354,
},
["[DNT] Cosmetic Aura - Bear Gylph (Green)"] = {
1264358,
},
["[DNT] Cosmetic Aura - Lynx Gylph (Green)"] = {
1264360,
},
["Mandíbulas infectadas"] = {
1264361,
},
["[DNT] Cosmetic Aura - Dragonhawk Gylph (Green)"] = {
1264362,
},
["¡A por ellos, Agh!"] = {
1264363,
1264372,
1264416,
1264417,
1264418,
1264434,
1264447,
1264451,
1264454,
1264492,
1264508,
},
["Cenizas en movimiento"] = {
1264365,
},
["Añadir bebedero de colega canino"] = {
1264368,
},
["Añadir cama y manta de colega canino"] = {
1264369,
},
["Añadir cama de colega canino"] = {
1264370,
},
["Otorgar reputación"] = {
1264371,
},
["Espíritu de aspecto infantil"] = {
1264373,
1264375,
1264410,
},
["Erupción desgarrada por el Vacío"] = {
1264374,
},
["Añadir alfombra de pelambre de lobo del Odio"] = {
1264380,
},
["Añadir cofre de demonio mayor"] = {
1264381,
},
["Añadir juego de ajedrez de Santuario"] = {
1264382,
},
["Añadir tablero de ajedrez de Santuario"] = {
1264383,
},
["Añadir alfil negro de ajedrez de Santuario"] = {
1264384,
},
["Añadir torre negra de ajedrez de Santuario"] = {
1264385,
},
["Añadir reina negra de ajedrez de Santuario"] = {
1264386,
},
["Añadir peón negro de ajedrez de Santuario"] = {
1264387,
},
["Añadir caballo negro de ajedrez de Santuario"] = {
1264388,
},
["Añadir rey negro de ajedrez de Santuario"] = {
1264389,
},
["Añadir alfil blanco de ajedrez de Santuario"] = {
1264390,
},
["Añadir torre blanca de ajedrez de Santuario"] = {
1264391,
},
["Añadir reina blanca de ajedrez de Santuario"] = {
1264392,
},
["Añadir peón blanco de ajedrez de Santuario"] = {
1264393,
},
["Añadir caballo blanco de ajedrez de Santuario"] = {
1264394,
},
["Añadir rey blanco de ajedrez de Santuario"] = {
1264395,
},
["Añadir naba de boxeo de la Hermandad de camorristas"] = {
1264396,
},
["Azote macabro"] = {
1264397,
},
["Bendición común de la Astuta"] = {
1264399,
},
["Arsenal: Armas de los hara'ti"] = {
1264403,
},
["Succión cósmica"] = {
1264404,
},
["Espíritu de anciana"] = {
1264406,
1264408,
},
["Indumentaria: Atavío elegante de magister"] = {
1264409,
},
["Espíritu de cazadora"] = {
1264411,
},
["Indumentaria: Atavío elegante birlado"] = {
1264412,
},
["Indumentaria: Atavío elegante de errante"] = {
1264414,
},
["Indumentaria: Ajuar de dignatario errante"] = {
1264420,
},
["Indumentaria: Ajuar de dignatario magister"] = {
1264421,
},
["Indumentaria: Ajuar de dignatario caballero de sangre"] = {
1264422,
},
["Indumentaria: Ajuar de dignatario del Refugio"] = {
1264423,
},
["Indumentaria: Ajuar de dignatario birlado"] = {
1264424,
},
["Indumentaria: Atuendo de famosillo birlado"] = {
1264428,
},
["Indumentaria: Atuendo de famosillo caballero de sangre"] = {
1264430,
},
["Indumentaria: Atuendo de famosillo magister"] = {
1264432,
},
["Indumentaria: Atuendo de famosillo errante"] = {
1264433,
},
["Indumentaria: Atuendo de famosillo del Refugio"] = {
1264435,
},
["Gota ácida"] = {
1264443,
},
["Bendición generosa de la Astuta"] = {
1264444,
},
["Poción de acción libre teñida de Vacío"] = {
1264446,
},
["Añadir armazón de caseta de colega canino"] = {
1264448,
},
["Añadir techo de caseta de colega canino de Elwynn"] = {
1264449,
},
["Fijación torpe"] = {
1264453,
1271797,
1280616,
1280618,
1280641,
},
["Tinte teca cálida"] = {
1264469,
1277207,
},
["[DNT] Severum Corpse Visual"] = {
1264470,
},
["Casi agotada"] = {
1264471,
},
["test (Hufton)"] = {
1264473,
},
["Remate fotográfico"] = {
1264476,
1264477,
1264726,
},
["Fauces mordedoras"] = {
1264490,
1264491,
1264708,
1270395,
},
["Cambiar buscador"] = {
1264493,
},
["Succionar energía del Vacío"] = {
1264495,
},
["Derivando..."] = {
1264500,
1264624,
},
["Cambiar buscador (raíz)"] = {
1264509,
},
["Atenuarrayos para la cabeza"] = {
1264523,
},
["Capacete golpearrocas"] = {
1264524,
},
["Asistente para rocas potente"] = {
1264525,
},
["Tijeretones sin'dorei con autoafilado"] = {
1264526,
},
["Caña de devanador sin'dorei"] = {
1264527,
},
["Apretadores de gigagema"] = {
1264528,
},
["Multiherramienta de turbochatarrero v9"] = {
1264529,
},
["Escalera"] = {
1264534,
},
["Sobrecargando..."] = {
1264537,
1264629,
},
["Terratemblor"] = {
1264540,
},
["Veneno de los dioses"] = {
1264541,
},
["Maintain Summon - Wankani [DNT]"] = {
1264546,
1264547,
},
["[DNT] Level Up Houses - Cover"] = {
1264549,
},
["Vara de mezclado de alquimista dorada"] = {
1264550,
},
["Rodillo de chef sin'dorei dorado"] = {
1264551,
},
["Cálamo sin'dorei dorado"] = {
1264552,
},
["Lluvia rancia"] = {
1264553,
1264559,
1264598,
1264723,
1264761,
},
["[DNT] Disappearing Platform Object Summon"] = {
1264558,
},
["[DNT] Disappearing Platform"] = {
1264560,
},
["Cenizas de muda"] = {
1264562,
1264563,
},
["Barrera de energía"] = {
1264564,
1264590,
1264594,
1291278,
},
["Cenizas de fénix"] = {
1264565,
},
["Recipiente de Caminante del Sol"] = {
1264567,
},
["Añadir cristal cargado de éter ambiental al almacenamiento"] = {
1264573,
},
["Conditional Emote - Meditate [DNT]"] = {
1264577,
},
["Usar - Solo tronco"] = {
1264580,
},
["Legends - Relic 07 - Ancient Visionstone - Dark Nights [DNT]"] = {
1264591,
},
["Barrera láser de las Sombras"] = {
1264595,
},
["[DNT] Invisible Platform Nudge"] = {
1264596,
},
["[DNT] Platform Despawn Nudge Trigger"] = {
1264597,
},
["Reflejo desplazado"] = {
1264603,
},
["Polluelo de dracohalcón"] = {
1264611,
},
["Atracción nemorosa"] = {
1264614,
1264618,
1264680,
},
["Guanteletes de centinela aporreadores"] = {
1264616,
1264620,
1264981,
},
["Bruno el Bronco"] = {
1264621,
},
["Flag [DNT]"] = {
1264622,
},
["Elegido de la diosa"] = {
1264633,
},
["Despawn [DNT]"] = {
1264635,
},
["Yo desplazado"] = {
1264638,
1266108,
1278250,
},
["Corcel colérico"] = {
1264643,
},
["Caja de herramientas de herrero forjada por el sol"] = {
1264644,
},
["Herramientas de peletería forjadas por el sol"] = {
1264645,
},
["Juego de agujas forjado por el sol"] = {
1264646,
},
["Tortas como PAN-golines"] = {
1264648,
1264656,
1264982,
},
["Guadaña forjada por el sol"] = {
1264651,
},
["[DNT] Twister Charge"] = {
1264654,
},
["Reactivando orbe"] = {
1264668,
1270251,
},
["Lanzamiento inverso de Copiar armas"] = {
1264669,
},
["Increase Blessing by 1 [DNT]"] = {
1264679,
},
["Vision VFX for Creatures in Vision [DNT]"] = {
1264682,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack02.m2"] = {
1264683,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug02.m2"] = {
1264684,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack09.m2"] = {
1264685,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack10.m2"] = {
1264686,
},
["Golpe devorador"] = {
1264687,
},
["Cielos descendentes"] = {
1264688,
},
["Poción de fase del Vacío"] = {
1264689,
},
["Pacto de los huecos"] = {
1264690,
},
["Talento natural"] = {
1264691,
},
["Crioenfriamiento"] = {
1264697,
},
["Shadow Phalanx Cosmetic"] = {
1264700,
1264701,
1264702,
1264703,
1264768,
},
["[DNT] Anim Replacement"] = {
1264706,
1265096,
1282568,
},
["[DNT] [TEST] Initial Decor Unlocked"] = {
1264707,
},
["[DNT] Remove Arcane Acrobatics"] = {
1264710,
},
["Tinte Hierro Negro"] = {
1264712,
1265112,
},
["Tinte blanco hueso"] = {
1264713,
},
["[DNT] Rescued Wankani Teleport in"] = {
1264714,
},
["Tinte violeta Kirin Tor"] = {
1264715,
},
["Teletransporte a: Lunargenta"] = {
1264716,
1289674,
1306553,
1312050,
},
["Tinte cian vórtice"] = {
1264717,
},
["Chica más lista"] = {
1264718,
1264724,
1264978,
},
["Tinte azul Alianza"] = {
1264719,
},
["Tinte verde exuberante"] = {
1264720,
},
["Tinte dorado"] = {
1264721,
1264760,
},
["Tinte calabaza de Elwynn"] = {
1264722,
},
["Tinte rojo flor de fuego"] = {
1264725,
},
["Sabrosín"] = {
1264733,
},
["Pozotormenta"] = {
1264762,
},
["AI Brain - Devouring Host - Spell Visual: ChannelCastDirected (Hufton)"] = {
1264763,
},
["[DNT] Aggro LT"] = {
1264766,
},
["Mural deslustrado"] = {
1264767,
},
["Danza de la dríade"] = {
1264776,
},
["Piedra rúnica ancestral"] = {
1264779,
},
["Púas letales"] = {
1264781,
1264783,
},
["Mural abandonado"] = {
1264784,
},
["Flag Tracking Quest - 93560"] = {
1264785,
},
["Mural olvidado"] = {
1264786,
},
["Pergamino desgarrado"] = {
1264789,
},
["Mirada del dracoleón"] = {
1264792,
},
["Pezuñas y cuchillas"] = {
1264797,
},
["Channel: Hold Amani Skewer [DNT]"] = {
1264798,
},
["Death Knight Blood 12.0 Class Set 2pc"] = {
1264799,
},
["Death Knight Blood 12.0 Class Set 4pc"] = {
1264800,
},
["Death Knight Frost 12.0 Class Set 2pc"] = {
1264801,
},
["Death Knight Frost 12.0 Class Set 4pc"] = {
1264802,
1269322,
},
["Death Knight Unholy 12.0 Class Set 2pc"] = {
1264803,
},
["Death Knight Unholy 12.0 Class Set 4pc"] = {
1264804,
1271195,
},
["Demon Hunter Havoc 12.0 Class Set 2pc"] = {
1264805,
},
["Demon Hunter Havoc 12.0 Class Set 4pc"] = {
1264807,
},
["Demon Hunter Vengeance 12.0 Class Set 2pc"] = {
1264808,
},
["Demon Hunter Vengeance 12.0 Class Set 4pc"] = {
1264809,
},
["Druid Balance 12.0 Class Set 2pc"] = {
1264810,
},
["Druid Balance 12.0 Class Set 4pc"] = {
1264811,
},
["Druid Feral 12.0 Class Set 2pc"] = {
1264812,
},
["Druid Feral 12.0 Class Set 4pc"] = {
1264813,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["Druid Guardian 12.0 Class Set 2pc"] = {
1264815,
},
["Druid Guardian 12.0 Class Set 4pc"] = {
1264816,
},
["Druid Restoration 12.0 Class Set 2pc"] = {
1264817,
},
["Druid Restoration 12.0 Class Set 4pc"] = {
1264818,
},
["Evoker Augmentation 12.0 Class Set 2pc"] = {
1264819,
},
["Evoker Augmentation 12.0 Class Set 4pc"] = {
1264820,
},
["Evoker Devastation 12.0 Class Set 2pc"] = {
1264821,
},
["Evoker Devastation 12.0 Class Set 4pc"] = {
1264822,
},
["Evoker Preservation 12.0 Class Set 2pc"] = {
1264823,
},
["Evoker Preservation 12.0 Class Set 4pc"] = {
1264824,
},
["Hunter Beast Mastery 12.0 Class Set 2pc"] = {
1264825,
},
["Hunter Beast Mastery 12.0 Class Set 4pc"] = {
1264826,
},
["Hunter Marksmanship 12.0 Class Set 2pc"] = {
1264828,
},
["Hunter Marksmanship 12.0 Class Set 4pc"] = {
1264829,
},
["Hunter Beast Survival 12.0 Class Set 2pc"] = {
1264830,
},
["Hunter Beast Survival 12.0 Class Set 4pc"] = {
1264831,
},
["Mage Arcane 12.0 Class Set 2pc"] = {
1264832,
},
["Mage Arcane 12.0 Class Set 4pc"] = {
1264833,
},
["Mage Fire 12.0 Class Set 2pc"] = {
1264834,
},
["Mage Fire 12.0 Class Set 4pc"] = {
1264835,
},
["Mage Frost 12.0 Class Set 2pc"] = {
1264836,
},
["Mage Frost 12.0 Class Set 4pc"] = {
1264837,
},
["Monk Brewmaster 12.0 Class Set 2pc"] = {
1264838,
},
["Monk Brewmaster 12.0 Class Set 4pc"] = {
1264839,
},
["Monk Mistweaver 12.0 Class Set 2pc"] = {
1264840,
},
["Monk Mistweaver 12.0 Class Set 4pc"] = {
1264841,
},
["Monk Windwalker12.0 Class Set 2pc"] = {
1264842,
},
["Monk Windwalker12.0 Class Set 4pc"] = {
1264843,
},
["Paladin Holy 12.0 Class Set 2pc"] = {
1264844,
},
["Paladin Holy 12.0 Class Set 4pc"] = {
1264845,
},
["Paladin Protection 12.0 Class Set 2pc"] = {
1264846,
},
["Paladin Protection 12.0 Class Set 4pc"] = {
1264847,
},
["Paladin Retribution 12.0 Class Set 2pc"] = {
1264848,
},
["Paladin Retribution 12.0 Class Set 4pc"] = {
1264849,
},
["Priest Discipline 12.0 Class Set 2pc"] = {
1264850,
},
["Priest Discipline 12.0 Class Set 4pc"] = {
1264851,
},
["Priest Holy 12.0 Class Set 2pc"] = {
1264852,
},
["Priest Holy 12.0 Class Set 4pc"] = {
1264853,
},
["Priest Shadow 12.0 Class Set 2pc"] = {
1264854,
},
["Priest Shadow 12.0 Class Set 4pc"] = {
1264855,
},
["Rogue Assassination 12.0 Class Set 2pc"] = {
1264856,
},
["Rogue Assassination 12.0 Class Set 4pc"] = {
1264857,
},
["Rogue Outlaw 12.0 Class Set 2pc"] = {
1264858,
},
["Rogue Outlaw 12.0 Class Set 4pc"] = {
1264859,
},
["Rogue Subtlety 12.0 Class Set 2pc"] = {
1264860,
},
["Rogue Subtlety 12.0 Class Set 4pc"] = {
1264861,
},
["Shaman Elemental 12.0 Class Set 2pc"] = {
1264862,
},
["Shaman Elemental 12.0 Class Set 4pc"] = {
1264863,
},
["Shaman Enhancement 12.0 Class Set 2pc"] = {
1264864,
},
["Shaman Enhancement 12.0 Class Set 4pc"] = {
1264865,
},
["Shaman Restoration 12.0 Class Set 2pc"] = {
1264866,
},
["Shaman Restoration 12.0 Class Set 4pc"] = {
1264867,
},
["Añadir saco de papel marrón"] = {
1264868,
},
["Warlock Affliction 12.0 Class Set 2pc"] = {
1264869,
},
["Warlock Affliction 12.0 Class Set 4pc"] = {
1264870,
},
["Warlock Demonology 12.0 Class Set 2pc"] = {
1264871,
},
["Warlock Demonology 12.0 Class Set 4pc"] = {
1264872,
},
["Warlock Destruction 12.0 Class Set 2pc"] = {
1264873,
},
["Warlock Destruction 12.0 Class Set 4pc"] = {
1264874,
},
["Warrior Arms 12.0 Class Set 2pc"] = {
1264875,
},
["Warrior Arms 12.0 Class Set 4pc"] = {
1264876,
},
["Warrior Fury 12.0 Class Set 2pc"] = {
1264877,
},
["Warrior Fury 12.0 Class Set 4pc"] = {
1264878,
},
["Warrior Protection 12.0 Class Set 2pc"] = {
1264879,
},
["Warrior Protection 12.0 Class Set 4pc"] = {
1264880,
},
["Demon Hunter Devourer 12.0 Class Set 2pc"] = {
1264881,
},
["Demon Hunter Devourer 12.0 Class Set 4pc"] = {
1264882,
},
["Recatando a Ani"] = {
1264883,
1264884,
1264893,
},
["Tinte negro obsidium"] = {
1264885,
},
["Tinte gris Tormenheim"] = {
1264886,
},
["Tinte gris lirio nocturno"] = {
1264889,
},
["Tinte azul de Zephras"] = {
1264891,
},
["Tinte azul medianoche"] = {
1264894,
},
["Tinte azul marino Nazjatar"] = {
1264895,
},
["Sujetar juguete"] = {
1264896,
},
["Abrazo de congoja"] = {
1264897,
1264898,
1264900,
1264906,
1320933,
},
["Espíritu de la espesura"] = {
1264899,
1264905,
1264911,
},
["Chakram de luz lunar"] = {
1264902,
1264946,
1264949,
1266081,
1266082,
},
["Filo radiante"] = {
1264903,
},
["Réquiem crepuscular"] = {
1264904,
1266096,
},
["Regresar a la aldea con Ani"] = {
1264908,
},
["Clon (invocar)"] = {
1264910,
},
["Tinte abedul natural"] = {
1264912,
1277205,
},
["Tinte abedul de las Tierras Altas"] = {
1264913,
1277204,
},
["Tinte mármol Altonato"] = {
1264914,
},
["[DNT] Dead Scar Notes"] = {
1264915,
},
["Tinte marrón mezquite"] = {
1264916,
1277209,
},
["[DNT] Dath'Remar Plaque"] = {
1264917,
},
["[DNT] Profane Research"] = {
1264918,
},
["[DNT] Hawkstrider Husbandry"] = {
1264919,
},
["Tinte Leñoscuro"] = {
1264921,
1277215,
},
["[DNT]Void Gate"] = {
1264922,
},
["Tinte pardo pálido"] = {
1264924,
1277208,
},
["Prop Hunt - Tutorial Chair Demo 01"] = {
1264925,
},
["Tinte caoba"] = {
1264926,
1277206,
},
["Tinte duramen"] = {
1264928,
1277210,
},
["[DNT] House Purchased with Tocho"] = {
1264932,
},
["[DNT] House Purchased with Lyssabel"] = {
1264935,
},
["Tinte dorado oscuro"] = {
1264936,
1265111,
},
["Tinte marrón terráneo"] = {
1264938,
},
["Tinte marrón piel de kodo"] = {
1264940,
},
["Tinte gris topo Vol'dun"] = {
1264942,
},
["Tinte óxido Trinquete"] = {
1264944,
},
["Tinte marrón Fauces de Madera"] = {
1264945,
},
["Crescendo cósmico"] = {
1264948,
},
["Tinte raíz de tierra"] = {
1264950,
},
["Tinte cobre"] = {
1264952,
1265114,
},
["Prop Hunt - Tutorial Chair Demo 02"] = {
1264953,
},
["Tinte bronce"] = {
1264954,
1265115,
},
["Tinte arena de Kalimdor"] = {
1264955,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy02.m2"] = {
1264956,
},
["Add Player Housing Reaction Dialog (DNT)"] = {
1264959,
1265023,
1270566,
1270575,
1270584,
1270596,
1270605,
1270607,
1270612,
1270613,
1270614,
1270615,
1274137,
1274143,
1274146,
1274149,
1274151,
1274154,
1274155,
1274157,
1274159,
1274162,
1275050,
1275538,
},
["Prop Hunt - Tutorial - Become a Chair 01"] = {
1264961,
},
["[DNT] Override Name"] = {
1264964,
1307591,
1320817,
1320818,
1320819,
1320820,
1320821,
1320822,
1320823,
},
["Orden radiante"] = {
1264966,
1264969,
},
["Próximamente:"] = {
1264973,
},
["Presencia velada"] = {
1264974,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard"] = {
1264977,
},
["Puerta de maleficio"] = {
1264979,
1264983,
1264984,
1264986,
1265316,
1265333,
1265335,
1265339,
},
["Miasma marchitadora"] = {
1264987,
1264989,
},
["Merodeador pieltitilo nievezarpa"] = {
1264988,
},
["Cuchillo desollador"] = {
1264990,
1265591,
},
["Inventiva"] = {
1264992,
1265701,
1265702,
1265703,
1265704,
1265705,
1265706,
1265707,
1265708,
},
["Ingenio"] = {
1264993,
1265692,
1265693,
1265694,
1265695,
1265696,
1265697,
1265698,
1265699,
1265700,
},
["Destreza"] = {
1264996,
1265728,
1265729,
1265730,
},
["Arrojo de artesano"] = {
1264998,
1265812,
},
["Percepción"] = {
1265001,
1265724,
1265725,
1265726,
1265727,
},
["Multifabricación"] = {
1265004,
1265594,
1265599,
1265601,
1265602,
1265603,
1265604,
1265606,
1265607,
1265608,
},
["Habilidad"] = {
1265005,
1265006,
1265683,
1265684,
1265685,
1265686,
1265687,
1265688,
1265690,
1265691,
1265716,
1265717,
1265718,
1265719,
1265732,
},
["[DNT] Sheet Music"] = {
1265007,
},
["Paso destellante"] = {
1265008,
},
["Prop Hunt - Tutorial - Become a Chair 02"] = {
1265010,
},
["Cuchillada explosiva"] = {
1265012,
},
["Intersitial 02 Setup"] = {
1265017,
},
["Himno cósmico"] = {
1265019,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard (Despawn)"] = {
1265022,
},
["Test Spell 5 [DNT]"] = {
1265024,
1328505,
},
["[DNT] Bridge Active"] = {
1265029,
},
["Añadir cueros del Ventajo enrollados"] = {
1265031,
},
["Añadir cuerdas colgantes bajas del Ventajo"] = {
1265032,
},
["Añadir cuerdas colgantes con nudos del Ventajo"] = {
1265033,
},
["Añadir cuerdas colgantes con colmillos del Ventajo"] = {
1265034,
},
["Añadir cuerdas colgantes sencillas del Ventajo"] = {
1265035,
},
["Añadir cuerdas colgantes adornadas del Ventajo"] = {
1265036,
},
["Añadir cuerdas colgantes ligeramente adornadas del Ventajo"] = {
1265037,
},
["Bien afilado"] = {
1265052,
},
["Tromba Arcana (impacto)"] = {
1265053,
},
["Tinte colmilloférreo"] = {
1265077,
1265113,
},
["Tinte verde salviargenta"] = {
1265078,
},
["Tinte verde Un'Goro"] = {
1265079,
},
["Tinte verde Revolcafango"] = {
1265080,
},
["Tinte verde moho tumulario"] = {
1265081,
},
["Tinte verde Colinas Pardas"] = {
1265082,
},
["Tinte fucsia Tormenta Abisal"] = {
1265084,
},
["Tinte violeta del Vacío"] = {
1265085,
},
["Tinte lila Arrullanoche"] = {
1265086,
},
["Tinte vino de arco"] = {
1265087,
},
["Tinte amatista baya lunar"] = {
1265088,
},
["Tinte ciruela Renegado"] = {
1265089,
},
["Tinte rojo Horda"] = {
1265091,
},
["Tinte rosa gilneano"] = {
1265092,
1265121,
},
["Tinte rojo marregal intenso"] = {
1265093,
1265122,
},
["Tinte nogal Tierras del Interior"] = {
1265094,
},
["Tinte rojo amapola de lluvia"] = {
1265097,
},
["Tinte Esmeralda Sueño"] = {
1265098,
},
["Tinte tormentacero"] = {
1265099,
1265116,
},
["Tinte color acero de Kul Tiras"] = {
1265100,
1265117,
},
["Tinte cian Sabiomar"] = {
1265101,
},
["Tinte madera de pino"] = {
1265102,
1277200,
},
["Tinte canela de roble sagrado"] = {
1265103,
1277201,
},
["Tinte dorado Zandalari"] = {
1265104,
1265119,
},
["Tinte latón"] = {
1265105,
1265120,
},
["Tinte amarillo Furiarena"] = {
1265106,
},
["Tinte amarillo solea"] = {
1265107,
},
["[DNT] Decimus Flight Transform"] = {
1265108,
1265110,
},
["Tinte dorado sabana"] = {
1265109,
},
["[DNT] Shadow Smoke Eyes"] = {
1265118,
},
["Descifrando sabiduría oscura"] = {
1265125,
1267053,
1267061,
},
["Rama de esencia boyante"] = {
1265127,
},
["Lince de combate"] = {
1265130,
1265134,
},
["Alas de Vaelgor"] = {
1265131,
1265139,
1265143,
1265146,
1280434,
},
["Velocidad drenada"] = {
1265132,
},
["Barril vacío"] = {
1265133,
1265307,
1265351,
},
["Parasitar levantado"] = {
1265135,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Door Interact (Hufton)"] = {
1265136,
},
["Visitar casa"] = {
1265142,
1271410,
1271411,
1271640,
},
["Ani Mounts Lynx [DNT]"] = {
1265149,
},
["Descifrar sabiduría oscura"] = {
1265158,
1267051,
1267052,
1267062,
},
["Montar lince"] = {
1265226,
},
["Cuerno cinéreo del guardián caído"] = {
1265309,
1265311,
1265312,
1265313,
},
["Ráfaga cegadora"] = {
1265317,
1265320,
},
["[DNT] Cosmetic Stun"] = {
1265318,
},
["Estado de chispanúcleo"] = {
1265321,
1265322,
1265324,
},
["Fangal de desesperación"] = {
1265325,
1265369,
},
["Espinas de floración"] = {
1265326,
},
["Aura profanada"] = {
1265327,
},
["[DNT] Cosmetic - Holding Drumstick"] = {
1265328,
},
["Fangal profanado"] = {
1265329,
},
["Aliento de Halazzi"] = {
1265330,
},
["Escudo del árbol guardián"] = {
1265336,
1282103,
},
["[DNT] Open Door"] = {
1265340,
1285435,
1285437,
1285441,
1285505,
1289975,
1289991,
},
["[DNT] Orweyna Unsealing"] = {
1265341,
},
["Represalia del árbol guardián"] = {
1265342,
},
["[dnt] Player In Exal Area Maintain Aura"] = {
1265344,
},
["FX - Helpers - VoidSpire - 01 - Topper - Aura - EZ"] = {
1265345,
},
["[DNT] Cosmetic - Eaglette on Head"] = {
1265346,
},
["Lanza de Russula"] = {
1265347,
},
["[DNT] Mages Arrive Vignette"] = {
1265348,
1265350,
},
["Incuestionablemente fuerte"] = {
1265353,
},
["Bebedor iracundo"] = {
1265356,
1265403,
},
["Ruina desenfrenada"] = {
1265357,
1299944,
},
["Mata o muere"] = {
1265361,
1265598,
1265600,
1265641,
1265645,
1265646,
},
["Rugido oscuro"] = {
1265362,
},
["Arma lengua de Fuego"] = {
1265363,
},
["[DNT] Cosmetic - Rummaging Through Objects"] = {
1265366,
1265367,
},
["Fangal consagrado"] = {
1265370,
},
["Aura consagrada"] = {
1265371,
},
["Holding a Rock [DNT]"] = {
1265372,
},
["Boss Timeline Preview Spell"] = {
1265377,
1265388,
1265390,
1265392,
1265394,
1265396,
},
["Aterrallamas"] = {
1265378,
},
["Entrada de energía"] = {
1265380,
1265383,
1265404,
1265405,
1265407,
1265408,
1279965,
1279966,
1287476,
1287483,
1300736,
1300737,
1300738,
},
["Lanzando maleficio"] = {
1265382,
},
["Pequeño buscapresas"] = {
1265397,
},
["Emerge [DNT]"] = {
1265411,
},
["Grace Period [DNT]"] = {
1265414,
},
["Start Conversations [DNT]"] = {
1265415,
},
["Boss Timeline Preview Spell Loop"] = {
1265417,
},
["Nota de desesperación"] = {
1265418,
1265420,
1265469,
1265584,
},
["Notas de desesperación"] = {
1265419,
},
["Réquiem de desesperación"] = {
1265421,
1265422,
1265424,
1265997,
1266638,
},
["Amplificar"] = {
1265423,
},
["Haz discordante"] = {
1265426,
1265427,
1265463,
1265464,
1265468,
1265585,
1266478,
1266481,
1266490,
1267142,
1281376,
},
["Vehículo de catalogación"] = {
1265428,
},
["Teleport to Start (2.5s Delay) [DNT]"] = {
1265430,
1266094,
1284705,
},
["Teleport to Start (Instant) [DNT]"] = {
1265460,
1266309,
},
["KC: At or Above 50% Bar Fill - Conditional [DNT]"] = {
1265466,
},
["At or Above 50% Bar Fill - Tracker [DNT]"] = {
1265467,
},
["Lanzar fragmento de piedra de juramento"] = {
1265476,
},
["Furia de Halazzi"] = {
1265479,
1301600,
},
["[DNT] Talking Head: ZA Scenario C3 S1"] = {
1265480,
},
["Sed de sangre de la Naturaleza"] = {
1265481,
1265485,
},
["[DNT] Cancel Vehicle Aura"] = {
1265483,
},
["[DNT] Add \"Go Home\" Need"] = {
1265486,
},
["Fustigar espíritu"] = {
1265488,
1265495,
1265496,
1265501,
},
["[DNT] Add \"Close Up Shop\" need / advert"] = {
1265489,
},
["Piedra de juramento saltarina"] = {
1265494,
},
["[DNT] Cosmetic - Ball & Chain (Inherit Alpha/Visuals)"] = {
1265498,
},
["[DNT] Force Reaction - Murlocs are Ambient"] = {
1265502,
},
["Coro funesto"] = {
1265504,
1265505,
1265512,
1265519,
1265589,
1265689,
1267064,
1271666,
},
["[DNT] Attack Aura"] = {
1265507,
},
["Resplandor maligno"] = {
1265511,
},
["Adornillo de Escarcha permanente"] = {
1265517,
},
["Invocación de asistencia"] = {
1265524,
},
["PH: Prop Hunt - 2 players"] = {
1265526,
},
["Consejo ingenioso"] = {
1265528,
},
["Reclamar esencia"] = {
1265533,
1265535,
1267126,
1267135,
1287718,
1309979,
},
["[DNT] Add Checker"] = {
1265536,
},
["Llamarada de pico"] = {
1265539,
},
["Mancillar heridas"] = {
1265540,
},
["Miseria interminable"] = {
1265543,
},
["Carga de depredador"] = {
1265544,
},
["Teletransportarse de vuelta a Lunargenta"] = {
1265546,
},
["Emoción de la sangre"] = {
1265547,
},
["KC: Summoning Complete [DNT]"] = {
1265548,
},
["Acercamiento a la Luz"] = {
1265549,
1265595,
},
["[DNT] Add Sit Advert"] = {
1265550,
},
["Robando el alijo"] = {
1265562,
},
["Cadena de almas"] = {
1265563,
},
["[DNT]Arcane Hands"] = {
1265564,
},
["Valentía de tomarreliquias"] = {
1265565,
},
["Un alma inquieta"] = {
1265566,
},
["[DNT]Fire Orbs"] = {
1265567,
},
["[DNT] Dummy Aura, Bear"] = {
1265571,
},
["[DNT] Dummy Aura, Lynx"] = {
1265572,
},
["[DNT] Dummy Aura, Eagle"] = {
1265573,
},
["[DNT]Pyromancer Staff"] = {
1265576,
},
["[DNT] Brain Channel - Sleep Upper (5 mins/movement breaks)"] = {
1265592,
},
["[DNT] Brain Channel - Drink Coffee (5 mins/movement breaks)"] = {
1265596,
},
["Añadir rostro de Akil'zon, loa de la victoria"] = {
1265622,
},
["Fuegos fatuos"] = {
1265624,
1265885,
},
["Elegido de Razaescarcha"] = {
1265630,
1265632,
1265633,
1265635,
1265637,
1265639,
1265640,
},
["[DNT] Void Portal Beam"] = {
1265638,
1265642,
1265643,
},
["Monólogo aturdidor"] = {
1265644,
},
["Potenciando altar"] = {
1265648,
1266357,
1277676,
},
["Arrojo de alquimista artesano"] = {
1265667,
},
["Arrojo de herrero artesano"] = {
1265668,
},
["Arrojo de encantador artesano"] = {
1265669,
},
["Arrojo de ingeniero artesano"] = {
1265670,
},
["Arrojo de joyero artesano"] = {
1265671,
},
["Arrojo de peletero artesano"] = {
1265672,
},
["Arrojo de escriba artesano"] = {
1265673,
},
["Arrojo de sastre artesano"] = {
1265674,
},
["[DNT] Ooze Missile"] = {
1265747,
},
["[DNT] Advert: On The Roof"] = {
1265748,
},
["Summon: Nether Ray [DNT]"] = {
1265749,
1265752,
1266280,
1266281,
1266282,
1266283,
},
["[DNT] Sniping"] = {
1265750,
},
["[DNT] Brain Channel - Sweep Floor (short)"] = {
1265754,
},
["[DNT] Add \"To Sweep\" Need"] = {
1265755,
},
["[DNT] Move to Turret"] = {
1265758,
},
["Abandonando el ritual"] = {
1265761,
},
["Credit Area Trigger Visual [DNT]"] = {
1265762,
},
["Zancarraíz"] = {
1265764,
},
["Ascuas de Nihilam"] = {
1265770,
1265772,
1265774,
},
["Un poquito de jardinería con flor de Luz"] = {
1265773,
},
["Ojos de Antenorian"] = {
1265777,
},
["Abandonando el lugar de ritual"] = {
1265782,
},
["Edicto del sagrario: matar"] = {
1265783,
},
["Halcón zancudo luciente"] = {
1265784,
},
["Halcón zancudo esmeralda"] = {
1265785,
},
["Llave maestra thalassiana"] = {
1265786,
1265906,
},
["Curse of Exhaustion [NYI]"] = {
1265797,
},
["Añublo de la debilidad"] = {
1265799,
1271748,
1271798,
1271803,
},
["Acero templado"] = {
1265800,
},
["Viajero asiduo"] = {
1265801,
1271712,
},
["Estrellas devastadoras"] = {
1265802,
},
["Gorefiend's Avarice [NYI]"] = {
1265803,
},
["Pluma umbría"] = {
1265805,
1265808,
1265809,
},
["Beneficiario infernal"] = {
1265810,
1272114,
},
["Boca fétida"] = {
1265813,
1307124,
},
["Arrojo de herborista artesano"] = {
1265814,
},
["Arrojo de minero artesano"] = {
1265815,
},
["Espiral mortal mejorada"] = {
1265816,
},
["Arrojo de desollador artesano"] = {
1265817,
},
["Bestia vengativa"] = {
1265818,
},
["Decrease Blessing by 1 [DNT]"] = {
1265821,
},
["[DNT] Void Power Credit - T1"] = {
1265824,
1265837,
},
["[DNT] Void Essence Tracker"] = {
1265827,
},
["Arterias Arcanas"] = {
1265829,
},
["[DNT] Void Power Credit - T2"] = {
1265838,
1265846,
},
["[DNT] Flower Bloom Trigger"] = {
1265845,
},
["Florecimiento"] = {
1265852,
},
["Potenciar altar"] = {
1265853,
},
["[DNT] Summon Beach Chair"] = {
1265858,
},
["Resolución gélida"] = {
1265859,
1289932,
},
["Hambre gélida"] = {
1265860,
},
["Sepulturero"] = {
1265861,
1265862,
1265863,
1265935,
1279356,
},
["[DNT] Kill Credit: Fallow Altar"] = {
1265865,
},
["Barrido azur"] = {
1265867,
1265871,
1265872,
1279796,
},
["Infusión de peste"] = {
1265869,
},
["[DNT] Altar Name Override"] = {
1265870,
},
["[DNT] Hover Anim Replacement"] = {
1265874,
},
["Horizontal Beam Cosmetic [DNT]"] = {
1265879,
},
["Eco de Sargeras"] = {
1265884,
1277879,
},
["[DNT] Inside Area Emberdawn"] = {
1265898,
},
["Suspender demonio"] = {
1265900,
},
["Puñohechizos"] = {
1265910,
1265912,
1265914,
},
["[dnt] Channel: Fire Beam to Target"] = {
1265917,
},
["Golpe de malandrín"] = {
1265918,
},
["Cosmetic - Attack1H (Target Hit)"] = {
1265923,
},
["Espíritu reclamado"] = {
1265928,
1266350,
},
["Espíritu fustigado"] = {
1265929,
},
["Balas afanadas"] = {
1265931,
},
["Impactos mortíferos"] = {
1265932,
},
["[DNT] Combine"] = {
1265934,
},
["Encantar señuelo"] = {
1265936,
},
["[dnt] Shadow Stuns Nearby Trolls"] = {
1265937,
},
["Visión de Nihilam"] = {
1265939,
},
["Entropía abisal"] = {
1265941,
},
["Zancada floreciente"] = {
1265942,
1265943,
},
["Telogrus Rift - Wrap Up [DNT]"] = {
1265944,
},
["Reinado de terror"] = {
1265949,
},
["Estandarte del conocimiento"] = {
1265951,
},
["Espíritus enfurecidos"] = {
1265958,
1265962,
1266022,
1266023,
1266027,
},
["¡Conmigo o contra mí!"] = {
1265959,
},
["¡Espabila!"] = {
1265965,
},
["Despertar al anciano del conocimiento"] = {
1265966,
},
["Señuelo encantado"] = {
1265967,
},
["Memoria distorsionada"] = {
1265969,
},
["Lanzar ingredientes"] = {
1265970,
1265972,
},
["Armamentos profanos"] = {
1265971,
},
["Machaque de Nalorakk"] = {
1265974,
1266053,
1266054,
},
["Represalia de encantado"] = {
1265976,
},
["Destrucción de agujero"] = {
1265978,
},
["[DNT] Remove Need after 5 sec- Setup Shop"] = {
1265986,
},
["[DNT] Remove Need- Setup Shop"] = {
1265987,
},
["Conversación de abrir puerta de L'ura V2"] = {
1265988,
},
["Tótem vudú revitalizante"] = {
1265990,
},
["Pozo de esencia"] = {
1265993,
},
["[DNT]L'ura's Shield"] = {
1265995,
},
["[DNT]Alleria Jump Charge"] = {
1265998,
},
["Succionar Vacío"] = {
1265999,
1266000,
},
["Sinfonía de la Noche Eterna"] = {
1266003,
1266004,
1266005,
1266006,
},
["[DNT] Altars Empowered"] = {
1266010,
},
["Enredo de espinas"] = {
1266013,
},
["[DNT] Baby Grovecrawler Interact"] = {
1266018,
},
["Enjambre de polillas de Aln"] = {
1266020,
1266025,
1266038,
1266074,
1266342,
1269347,
},
["[dnt] Missiles to targets"] = {
1266039,
1266264,
},
["Colocar núcleo de vermivil"] = {
1266040,
},
["[DNT] Void Jelly Ping"] = {
1266041,
},
["Imbuir magia vil"] = {
1266043,
1266052,
},
["12.0 Devourer - LLS - Q04a/Q04b - Start Event Send [DNT]"] = {
1266051,
},
["[DNT] Radooni - Spears"] = {
1266055,
},
["Acechar y atacar"] = {
1266069,
},
["Raíz de guerra destruida"] = {
1266071,
},
["Modificadores de sanación"] = {
1266076,
},
["Reptarboledas bebé"] = {
1266080,
},
["Brote de guerra emergente"] = {
1266087,
},
["Disparo de espina"] = {
1266090,
},
["[DNT] First Area Complete"] = {
1266093,
1284584,
},
["[DNT] Second Area Complete"] = {
1266095,
},
["[DNT] Trigger Convo for Unowned Plot"] = {
1266097,
},
["Tranquilizando..."] = {
1266098,
},
["Desarraigando"] = {
1266106,
},
["Estrella, el Dragón de la Suerte"] = {
1266115,
},
["Portal de desplazamiento"] = {
1266117,
},
["[dnt] On approach start convo"] = {
1266118,
},
["[DNT] Spectral Slash Immunity"] = {
1266120,
},
["Arrebato blindado"] = {
1266125,
},
["Orden de la medianoche"] = {
1266126,
},
["[DNT] Phase Extension"] = {
1266136,
},
["Velocidad regenerativa"] = {
1266139,
},
["Cosmetic - Pandaren Drink PA Gourd - Sit Ground"] = {
1266140,
},
["Veneno de vulnerabilidad"] = {
1266142,
},
["Puñalada oportuna"] = {
1266143,
1280041,
},
["Comiendo sopa SIN SONIDO"] = {
1266144,
},
["Gomi la Vermis Brillante"] = {
1266148,
},
["Rindiéndose a la cacería"] = {
1266149,
},
["Ametrallamiento"] = {
1266151,
1266165,
},
["Maldición de inevitabilidad"] = {
1266153,
1266154,
},
["[DNT] 20s to full Energy"] = {
1266157,
},
["Despertando al anciano de la guerra"] = {
1266161,
},
["Rindiéndose a la guerra"] = {
1266172,
},
["Rindiéndose a la llama"] = {
1266173,
},
["Rindiéndose a la victoria"] = {
1266174,
},
["[DNT] Loa Barrier Impact"] = {
1266177,
},
["Pangolín"] = {
1266184,
},
["[DNT] Lorewalking Teleport to Base - Elves End"] = {
1266187,
},
["Desgarrando"] = {
1266190,
},
["Lince"] = {
1266197,
},
["Cuidadores de batalla"] = {
1266206,
1266215,
1266239,
},
["Añadir estantería de Valdrakken"] = {
1266209,
},
["Draco sangriento de Gladiador venenoso"] = {
1266211,
},
["Llamada Crepuscular"] = {
1266213,
},
["Evolución forzada"] = {
1266217,
1266218,
},
["[DNT] Teleport + Dissolve Cosmetic"] = {
1266225,
1272899,
},
["[DNT] HVT"] = {
1266228,
},
["Brotes de flor de Luz"] = {
1266230,
},
["[DNT] Flak Missile 01"] = {
1266233,
},
["Bastón de mago falsificado"] = {
1266234,
},
["[DNT] Flak Missile 02"] = {
1266236,
},
["Cosmetic - Counterfeit Staff Spawn"] = {
1266237,
},
["Explosión de flete"] = {
1266241,
1266250,
1269261,
},
["[DNT] Flak Missile 03"] = {
1266242,
},
["Bigotesol desplazado"] = {
1266243,
},
["[DNT] Third Area Complete"] = {
1266244,
},
["Florecido"] = {
1266247,
},
["Tortuga de batalla carmesí salvaje"] = {
1266248,
},
["Gravedad debilitada"] = {
1266252,
},
["[DNT] Phantom Despawn Ping"] = {
1266256,
},
["Guja celestial"] = {
1266257,
1266591,
1266592,
},
["[DNT] Stormarion Supplies Cosmetic"] = {
1266258,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["[DNT] Bubbles Jr Jump"] = {
1266260,
},
["Despertando al anciano protector"] = {
1266261,
},
["[DNT] Bubbles Trigger Stalker Aura"] = {
1266262,
},
["[DNT][No need sound]Shark edge glow"] = {
1266263,
},
["[DNT] Enemy Glow"] = {
1266265,
},
["[DNT] Summon Entity"] = {
1266266,
},
["[dnt] Shadow Channeling / Precast"] = {
1266269,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
1266279,
},
["[DNT] Summon Picker"] = {
1266278,
},
["[DNT] Entity"] = {
1266284,
},
["Vesania enfocada"] = {
1266296,
},
["Rogue Power Bar (Cosmetic)"] = {
1266297,
},
["[DNT][have water visual]Water"] = {
1266298,
},
["Inspiración fanática"] = {
1266299,
},
["Inspirado por el fanatismo"] = {
1266300,
},
["Chirriando"] = {
1266305,
},
["[dnt] Spell Barrier"] = {
1266310,
},
["[DNT] Bubbles Jr Teleport"] = {
1266311,
},
["[DNT][No visual] Inside land no Bite"] = {
1266312,
},
["Quemadlo"] = {
1266316,
1266618,
},
["[DNT]Alleria Blasts Door"] = {
1266317,
},
["Sin grilletes"] = {
1266318,
},
["Asalto feral"] = {
1266319,
1266321,
},
["Espinas repelentes"] = {
1266320,
1266322,
},
["Rung [DNT]"] = {
1266323,
},
["Destrozo de alma"] = {
1266330,
},
["Ráfaga del Vacío resonante"] = {
1266333,
1266338,
1266341,
},
["[DNT] Prop Hunt: Spellbreaker Outfit"] = {
1266335,
},
["Reclamar espíritus"] = {
1266337,
1266848,
},
["Desgarro del tobillo"] = {
1266343,
},
["Marra fúngica"] = {
1266347,
},
["Espirales de la Singularidad"] = {
1266351,
1266354,
1266355,
},
["[DNT] Prop Hunt: Remove  Outfit"] = {
1266356,
},
["[DNT] Prop Hunt: Spellbreaker Aura"] = {
1266360,
},
["The Cradle - Boundary Catcher - Caught 01 - Start of the Set [DNT]"] = {
1266361,
},
["The Cradle - Boundary Catcher - Caught 02 - Fade to White"] = {
1266362,
},
["The Cradle - Boundary Catcher - Caught 03 - Teleport [DNT]"] = {
1266363,
},
["[DNT] Prop Hunt: Mage-Hunter Aura"] = {
1266365,
},
["Bomba en picado"] = {
1266366,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit"] = {
1266367,
},
["[DNT] Bubbles Splash"] = {
1266368,
},
["Águila"] = {
1266371,
},
["Voto de fidelidad"] = {
1266375,
1266383,
},
["[DNT] Prop Hunt: Arcane Ranger Aura"] = {
1266376,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit"] = {
1266377,
},
["Vientos de loa"] = {
1266379,
},
["[DNT] Bubbles Jr RP Event"] = {
1266384,
},
["Increase Ingredient Count by 1 + Roll Another Task [DNT]"] = {
1266385,
},
["Cazacráneos"] = {
1266390,
1266391,
1266396,
},
["AI Cast AoE 8 yd in front of caster"] = {
1266392,
},
["Fingir muerte permanente (desaturar, disolver necro)"] = {
1266393,
},
["Texto sagrado"] = {
1266394,
},
["Libro de leyes de Anasterian"] = {
1266400,
1266410,
},
["Anular voto"] = {
1266405,
},
["El tiempo vuela"] = {
1266406,
1266415,
1266411,
1266414,
1266528,
1277281,
1277283,
1277286,
1277291,
},
["Ignición de texto"] = {
1266407,
},
["[DNT]Cosmic LT Murloc powerful"] = {
1266408,
},
["[DNT] Conduit FX"] = {
1266418,
1266421,
1266432,
1266433,
},
["Reset Ingredient Count [DNT]"] = {
1266419,
},
["Complete Ingredients Task - Cast All [DNT]"] = {
1266420,
},
["Teletransporte desde la Torre de Entrenamiento de Sigilo y Captura"] = {
1266422,
},
["Ver Libro de leyes de Anasterian"] = {
1266423,
},
["Añadir montón de heno de granjero del Ventajo grande"] = {
1266426,
},
["Añadir montón de heno de granjero del Ventajo"] = {
1266427,
},
["Añadir montón de heno de granjero del Ventajo pequeño"] = {
1266428,
},
["Teletransporte a la Torre de Entrenamiento de Sigilo y Captura"] = {
1266429,
},
["Increase Blessing by 5 [DNT]"] = {
1266434,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Añadir rostro de Nalorakk, loa de la guerra"] = {
1266440,
},
["Añadir rostro de Halazzi, loa de la caza"] = {
1266441,
},
["Añadir rostro de Jan'alai, loa del fuego"] = {
1266442,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_BLACKSMITH_FORGE03.m2 - DUPLICATE do not use"] = {
1266443,
},
["Nova Test - KM"] = {
1266444,
},
["[DNT]Dissolve In"] = {
1266445,
},
["[DNT]Portal Visual"] = {
1266446,
},
["[DNT]Boss 2 Visual Channel"] = {
1266447,
1266448,
},
["Vacío desgarrador"] = {
1266449,
1266450,
},
["[DNT]Void Hunter Death Missiles"] = {
1266452,
1266454,
1266455,
},
["[DNT] Ritual Circle Drawing - 02"] = {
1266458,
},
["[DNT] Ritual Circle Drawing - 03"] = {
1266460,
},
["[DNT] Ritual Circle Drawing 02"] = {
1266461,
},
["[DNT] Ritual Circle Drawing 03"] = {
1266462,
},
["[DNT] Ritual Circle Complete Visual"] = {
1266465,
},
["[DNT] Void Bombardment"] = {
1266469,
},
["Presentando la corona"] = {
1266470,
},
["Terminar"] = {
1266472,
1285472,
},
["Lanza de flanco"] = {
1266480,
1266485,
1267183,
1267186,
1267200,
},
["[DNT] Cosmetic Summoning"] = {
1266482,
},
["Summoning Complete [DNT]"] = {
1266487,
},
["La invocación"] = {
1266489,
},
["Trampa de viento"] = {
1266491,
},
["Alas de cólera"] = {
1266493,
},
["Primero en llegar, último en irse"] = {
1266497,
1266619,
},
["Blessing Increase to Taplist [DNT]"] = {
1266504,
},
["Ojo de medianoche"] = {
1266505,
},
["Huevo"] = {
1266507,
1290738,
},
["[dnt] Idago dressing"] = {
1266518,
},
["[DNT] Flag Decor Tracking"] = {
1266522,
},
["Quemaduras de loa"] = {
1266523,
},
["Velocidad de depredador"] = {
1266524,
},
["Don de la vista extraña"] = {
1266536,
},
["[DNT] Sniper Scope Visual"] = {
1266539,
1266540,
},
["Surtido de depredador kaheti"] = {
1266541,
},
["12.0.5 Prop Hunt - Silvermoon SW - LFG NPC - Battlefield - (Group Finder LFG)"] = {
1266547,
},
["Animar a Ani... ¡otra vez!"] = {
1266551,
},
["Bandeja de kebab de draco"] = {
1266555,
},
["Cheer Ani On - O2 - EAB - [DNT]"] = {
1266556,
},
["PH: Prop Hunt - ANY players"] = {
1266557,
},
["Bandeja de humano hambriento"] = {
1266560,
},
["Montón de empanadillas mushan"] = {
1266563,
},
["[DNT] Summon Sparring Partner"] = {
1266564,
1266588,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["Dispersión de la nada"] = {
1266570,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Sustitución de animación - Forzar caminar var. 1"] = {
1266577,
},
["Alafilada nubífero"] = {
1266579,
},
["Restauración Crepuscular"] = {
1266580,
},
["Añadir blandón de Elune"] = {
1266581,
},
["Añadir jaula de coleccionista de cártel"] = {
1266582,
},
["Añadir estantes de camarero arathi"] = {
1266583,
},
["Añadir réplica del Tratado sobre los muertos"] = {
1266585,
},
["[DNT] Cancel Sparring Partner Aura"] = {
1266589,
},
["Linda la Afortunada"] = {
1266590,
},
["Prop Hunt - Tutorial - Become a Chair 00"] = {
1266594,
},
["Desvanecimiento del alma-mundo"] = {
1266596,
},
["[DNT] Zul'jan Speaks"] = {
1266601,
},
["Quemaduras de Jan'alai"] = {
1266602,
},
["Danza de Puñal del Alba"] = {
1266603,
1266607,
1266609,
},
["Housing - Camera (DNT)"] = {
1266605,
1266606,
},
["Sierpe de viento"] = {
1266610,
},
["Añadir fragmentos"] = {
1266611,
},
["Sin bendición"] = {
1266612,
},
["Ayuda de Akil'zon"] = {
1266613,
},
["Puentear energía"] = {
1266614,
},
["Ayuda de Jan'alai"] = {
1266615,
},
["Tiene la daga"] = {
1266630,
1266635,
},
["[DNT] Zul'jan Clue"] = {
1266631,
},
["[DNT] Egg Clue"] = {
1266632,
},
["[DNT] Village Clue"] = {
1266633,
},
["[DNT] Create Dagger"] = {
1266634,
},
["[DNT] Push Loot and Raise Dagger"] = {
1266637,
},
["[DNT] Ping Child"] = {
1266639,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking"] = {
1266645,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking (Short)"] = {
1266646,
},
["Núcleo de Tormentarion de Maella"] = {
1266654,
},
["[DNT] Create Cores"] = {
1266655,
},
["[DNT] Void Mortar"] = {
1266657,
1266658,
1278083,
1278084,
},
["Tomar alma"] = {
1266673,
},
["Alimentar ritual"] = {
1266674,
},
["Espíritu olvidado"] = {
1266679,
1266688,
},
["[DNT] Lightning Strike"] = {
1266683,
1266685,
1266691,
1266693,
},
["Esencia despreciada por Aln"] = {
1266687,
},
["Prop Hunt - Quest Choice - Spellbreaker"] = {
1266689,
},
["Huevo de La Fuente del Sol"] = {
1266695,
1266795,
1266798,
1266807,
1266880,
},
["[DNT] 11.2.7 Housing - Sound Squisher - Game Object - RTPC Aura"] = {
1266699,
1277476,
1282270,
},
["Lacerante sanguino"] = {
1266700,
},
["Manifestación despreciada por Aln"] = {
1266701,
},
["Rayatormenta ligada al Vacío"] = {
1266702,
},
["Rayatormenta de laboratorio"] = {
1266703,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Despawn Invis Wall (Hufton)"] = {
1266705,
},
["Restos mortificadores"] = {
1266706,
},
["Tutorial de señuelo encantado encontrado"] = {
1266707,
},
["Tutorial de señuelo encantado"] = {
1266708,
},
["Máscara ritual temible"] = {
1266709,
1266710,
1266730,
1266731,
},
["Desgarro reflejado"] = {
1266713,
1269218,
1269220,
1271955,
1271956,
1282791,
},
["Santuario silencioso"] = {
1266719,
1266720,
},
["Añadir montón de tesorroña kóbold"] = {
1266725,
},
["Añadir tablilla rúnica maldraxxi"] = {
1266726,
},
["Añadir montón de basura goblicánico"] = {
1266727,
},
["Añadir pincel rojo del Ventajo"] = {
1266728,
},
["Añadir zona de hierba seca del Ventajo"] = {
1266729,
},
["Espiral de paso tranquilo"] = {
1266733,
},
["Oleada serena"] = {
1266734,
1266735,
},
["Volver a la sala de espera (raíz)"] = {
1266737,
},
["Claridad vital"] = {
1266748,
},
["[DNT] Carry Box"] = {
1266750,
},
["Enhorabuena"] = {
1266755,
},
["Rugidos"] = {
1266759,
},
["Canción"] = {
1266760,
},
["Melancolía"] = {
1266761,
},
["Ayudante botánico Hojita"] = {
1266770,
},
["Espiritualmente agotado"] = {
1266775,
},
["Imágenes del Vacío"] = {
1266776,
},
["Equip Glaive - Leona as Trainer [DNT]"] = {
1266788,
},
["Carroñeros del Vacío"] = {
1266796,
},
["Caminando por las raíces"] = {
1266797,
1307042,
1307043,
},
["A través de las gangrevides"] = {
1266799,
},
["Iniquidad de Alzzin"] = {
1266803,
},
["Fruta maligna"] = {
1266805,
},
["Succión de Luz"] = {
1266808,
1266809,
1266810,
1266897,
},
["Clamaneblina"] = {
1266811,
},
["RP Chat Bubble on Liadrin [DNT]"] = {
1266813,
},
["Botín modificado"] = {
1266815,
1266817,
},
["Notas de muerte"] = {
1266819,
},
["Reunir la Luz"] = {
1266820,
1296952,
},
["Acumulando Vacío"] = {
1266823,
},
["Jabalí anguilabrasada"] = {
1266826,
},
["Chisel Work [DNT]"] = {
1266829,
},
["Añadir felpudo de la Alianza"] = {
1266832,
},
["Añadir felpudo de la Horda"] = {
1266833,
},
["Esporiélago perturbado"] = {
1266834,
},
["Infusión de luz del Vacío"] = {
1266839,
},
["Acelerar fatalidad"] = {
1266843,
1266844,
},
["Maldición de Lenguangustia"] = {
1266846,
},
["Decrease Blessing by 5 [DNT]"] = {
1266863,
},
["Abriendo nerviosamente..."] = {
1266864,
1266867,
},
["Añadir puesto del mercado de los Descoronados"] = {
1266882,
},
["Sombras abrumadoras"] = {
1266883,
},
["Llamas de loa"] = {
1266885,
1267031,
1267198,
1273042,
1273313,
1276197,
1276203,
},
["Añadir réplica en miniatura del Portal Oscuro"] = {
1266894,
},
["Llevándose los tesoros"] = {
1266895,
},
["Implosión estelar"] = {
1266898,
1266903,
},
["Cristales del alba"] = {
1266945,
},
["[DNT] Harmony"] = {
1266949,
},
["[DNT] Discord"] = {
1266950,
},
["[DNT] Cheat"] = {
1266951,
},
["[DNT] Begin"] = {
1266952,
},
["[DNT] Next"] = {
1266953,
1266954,
},
["Bendición de posibilidades"] = {
1266962,
1279742,
},
["Bendición crítica"] = {
1266965,
},
["Bendición de celeridad"] = {
1266966,
},
["Bendición de maestría"] = {
1266967,
},
["[DNT] Secret"] = {
1266968,
},
["Bendición de versatilidad"] = {
1266969,
},
["Bendición de poder"] = {
1266972,
1279740,
1279753,
},
["Bendición de potencia"] = {
1266974,
1272300,
1272321,
1279746,
},
["Remanente de llama de las Sombras"] = {
1266976,
},
["Bendición de templanza"] = {
1266977,
1279741,
},
["Lacerante tenebroso"] = {
1266980,
},
["Lanzamiento Arcano"] = {
1266981,
},
["Grito fantasmal"] = {
1266989,
},
["Pseudoconcha arbórea"] = {
1266993,
},
["Salva reciclada"] = {
1266994,
1266996,
1266999,
1267000,
},
["Pseudoconcha de repollo"] = {
1266997,
},
["Tentáculos emergentes"] = {
1267001,
1267013,
},
["Pseudoconcha lavanda"] = {
1267002,
},
["Pseudoconcha acentuada"] = {
1267004,
},
["[DNT] Razorgrin Hop"] = {
1267006,
},
["Hacia las Sombras"] = {
1267009,
1267012,
1267021,
},
["Indumentaria: Equipo de batalla de celador de la tierra"] = {
1267011,
},
["Potion Tray [DNT]"] = {
1267015,
},
["Tótem Corriente tormentosa"] = {
1267016,
1267068,
1267089,
1267093,
1267120,
1267745,
1267765,
},
["Bendición de Decimus"] = {
1267017,
},
["Dardo tranquilizante"] = {
1267019,
},
["[DNT] Bonus Larg Material"] = {
1267022,
},
["[DNT] Necro Buff Visible"] = {
1267023,
},
["[DNT] Abandon Vehicle - Self"] = {
1267025,
},
["Llamada de la arboleda"] = {
1267029,
},
["Oscuridad cegadora"] = {
1267033,
},
["Bendición de vitalidad"] = {
1267036,
1279745,
1279748,
1279750,
},
["[DNT] Large traveler trigger controller"] = {
1267037,
},
["Bendición de entereza"] = {
1267038,
1279744,
1279751,
},
["Arsenal: llave de pillaje perdida"] = {
1267040,
},
["Bendición carmesí"] = {
1267041,
1272710,
},
["Arsenal: llave de pillaje encontrada"] = {
1267043,
},
["Oleada de zelote"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Conditional Emote - Wind Channel [DNT]"] = {
1267054,
},
["Bendición de centinela"] = {
1267055,
1267063,
1268669,
1272713,
},
["Indumentaria: Druida de la Llama de las Sombras"] = {
1267056,
},
["[DNT] [No Visual]Murloc move to point 01"] = {
1267069,
},
["[DNT] [No Visual]Murloc move to point 02"] = {
1267072,
},
["[DNT] [No Visual]Murloc move to point 03"] = {
1267074,
},
["[DNT] Health Bar Aura A"] = {
1267083,
},
["[DNT] [No Visual]Murloc move to point 04"] = {
1267084,
},
["Guillotina del Vacío"] = {
1267085,
1267086,
1267087,
},
["Lagartito burbujeante"] = {
1267090,
},
["[DNT] Health Bar Aura A, Stack Decrease"] = {
1267092,
},
["Iluminar antorcha"] = {
1267094,
1267095,
},
["[DNT] Health Bar Aura B"] = {
1267101,
},
["[DNT] Health Bar Aura B, Stack Decrease"] = {
1267102,
},
["Pigmento de tinte marrón"] = {
1267108,
1269235,
},
["Conditional Emote - Loot [DNT]"] = {
1267116,
},
["Aliento de Jan'alai"] = {
1267123,
1269342,
1273039,
1273040,
1275803,
1275804,
1281692,
1281693,
1286857,
1288219,
1288314,
1306269,
1308728,
1308824,
1310951,
},
["Parásito de tamaño inusual"] = {
1267125,
},
["Uplift Spirit - Ping Whirlwind [DNT]"] = {
1267128,
},
["Inspirar espíritu"] = {
1267129,
},
["Espíritu inspirador"] = {
1267131,
},
["Suppression [DNT]"] = {
1267132,
},
["Embate de fatalidad"] = {
1267136,
1267137,
1267138,
},
["Uplifted Spirit Name Override [DNT]"] = {
1267144,
},
["Uplifting Spirit Jump to Dest [DNT]"] = {
1267147,
},
["[DNT] Teleporting"] = {
1267148,
1267153,
1267156,
},
["Aparcado"] = {
1267149,
},
["[DNT] Summon Bunny"] = {
1267150,
},
["PLACEHOLDER"] = {
1267157,
},
["Golpes necróticos"] = {
1267161,
1307112,
},
["Florespora"] = {
1267162,
1267173,
1267185,
1267188,
1267197,
1267223,
1269271,
1270086,
1270089,
1277383,
1286094,
1286097,
1286318,
1286320,
},
["[DNT] Dissolve In/Out"] = {
1267175,
1285199,
},
["Event Push + Visual [DNT]"] = {
1267177,
},
["Umbra temblorosa"] = {
1267178,
1267180,
1267181,
1267184,
},
["[dnt] A Voice Inside: Voidcaster Ping Cosmo Corpses"] = {
1267179,
},
["Estilete tóxico"] = {
1267182,
},
["[DNT] Randomizer: Set 3 DataElements"] = {
1267187,
},
["[DNT]Shock cosmic Anim"] = {
1267190,
},
["Desenfreno de garra del Vacío"] = {
1267191,
1267195,
1267196,
},
["Gloria de la Vanguardia"] = {
1267203,
1267211,
1267215,
1267228,
1269142,
1269175,
1307639,
},
["Con cojera"] = {
1267205,
1267213,
1267226,
1300938,
},
["Golpe desde arriba"] = {
1267206,
},
["Dedos ágiles"] = {
1267210,
},
["Uplifted Spirit Apply Area Trigger [DNT]"] = {
1267214,
},
["Expulsión de anguila"] = {
1267217,
},
["Muro de concha"] = {
1267218,
},
["Espormiliano"] = {
1267219,
},
["Sensación de peligro"] = {
1267220,
},
["Anguila aullante"] = {
1267221,
},
["[DNT]Shark eat the murloc"] = {
1267310,
},
["Añadir candelabro de cristal draenei"] = {
1267636,
},
["Golpes reflejados"] = {
1267744,
1267816,
},
["Tentación creciente"] = {
1268058,
},
["Clear all Tasks [DNT]"] = {
1268366,
},
["Increase Blessing by 10 [DNT]"] = {
1268404,
},
["Añadir alfombra cósmica ornamental"] = {
1268653,
},
["Añadir alfombra de Telogrus exuberante"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Añadir piedra de falla"] = {
1268656,
},
["Añadir iluminante entrópico"] = {
1268657,
},
["Añadir conservantes haranir"] = {
1268658,
},
["Pigmento de tinte negro"] = {
1268662,
1269228,
},
["Renovación enfurecida"] = {
1268663,
},
["Proyector de pigmento"] = {
1268664,
1268675,
1268683,
},
["[DNT] Locked"] = {
1268665,
},
["Sujetando"] = {
1268667,
},
["Zancada de pigmento"] = {
1268668,
},
["Halo de centinela"] = {
1268672,
},
["[DNT] Collision Sphere"] = {
1268676,
},
["Bendición velada"] = {
1268677,
1268680,
1268681,
1268682,
1272711,
},
["[DNT] Wagon Seats"] = {
1268685,
},
["Esporielete"] = {
1268686,
},
["Ominus Domanus"] = {
1268687,
},
["Mordisqueos"] = {
1268690,
},
["Registrando"] = {
1268691,
1290260,
1290360,
},
["[DNT] Decay Ent Cosmetic Belch"] = {
1268692,
1268694,
},
["Kreepah'zoyd"] = {
1268693,
},
["Torrentero"] = {
1268696,
},
["[DNT] Double Charge Template"] = {
1268697,
1268714,
1268744,
1269080,
},
["Ziorg'pharon"] = {
1268698,
},
["Tormenta de polillas de Aln"] = {
1268699,
1268731,
1268741,
1268898,
1268933,
1268986,
1269338,
1279971,
1279972,
1279973,
1283713,
1283716,
1283717,
1283993,
},
["Ayuda de Zul'jarra"] = {
1268700,
},
["[DNT][No Visual]Check all adds die or not"] = {
1268701,
},
["Conejito embrujado"] = {
1268704,
},
["Llamada magistral"] = {
1268705,
},
["[DNT] Enter Public Transit vehicle"] = {
1268706,
},
["Óculos diabólicos"] = {
1268709,
},
["Penumbra insidiosa"] = {
1268711,
},
["Miradas asesinas"] = {
1268713,
},
["Ojos de la mente"] = {
1268716,
1269879,
},
["Estrella perdida"] = {
1268718,
},
["[DNT] Cosmetic Rutaani BREATH Beam Channel"] = {
1268727,
},
["Task Complete - TT01 [DNT]"] = {
1268747,
},
["Inseguro"] = {
1268749,
},
["Mono de kóbold luz de vela rosa"] = {
1268750,
},
["Soul Power Begins to Accumulate [DNT]"] = {
1268752,
},
["Mono de kóbold luz de vela azul"] = {
1268755,
},
["Mono de kóbold luz de vela marrón"] = {
1268756,
},
["Spirit Explosion and Projectile Send [DNT]"] = {
1268760,
},
["Mono de kóbold luz de vela canela"] = {
1268764,
},
["Spirit Missile - Cosmetic"] = {
1268766,
},
["Pigmento de tinte blanco"] = {
1268770,
1269227,
},
["[DNT] The Pale Eye VFX"] = {
1268771,
},
["Atadura de sombra"] = {
1268772,
},
["Champiñón saltarín"] = {
1268773,
},
["Plataforma de salto champiñón de bolsillo"] = {
1268782,
},
["[DNT] Void Supplies Cosmetic"] = {
1268783,
},
["Canalizando fuerza"] = {
1268784,
},
["Detención de huevo"] = {
1268806,
},
["Elixir del emperador"] = {
1268807,
},
["Trituraolas goblin fantástico"] = {
1268809,
},
["[DNT] Prop Hunt - Barker Transform - Chair"] = {
1268811,
},
["[dnt] Void Precast and Missiles"] = {
1268814,
},
["[DNT] Egg Shell"] = {
1268816,
},
["Coalescencia neblinosa"] = {
1268817,
},
["[dnt] 12.0 Z4 - Local 07 - Q03 - Periodic Missiles"] = {
1268820,
},
["(DNT) World Quests and Capstones"] = {
1268823,
},
["Skywall [DNT]"] = {
1268824,
},
["Personalización de eredar"] = {
1268825,
},
["Razas aliadas"] = {
1268829,
},
["(DNT) Arcantina"] = {
1268830,
},
["Indumentaria: Galas de erudito dracónico prístinas"] = {
1268831,
},
["Ballista Visual (DNT)"] = {
1268833,
},
["(DNT) Housing"] = {
1268834,
},
["Indumentaria: Atuendo de ensueño invernal"] = {
1268835,
},
["[DNT] Destroy Weapon Cosmetic"] = {
1268836,
},
["Repulsión de escudo del Vacío"] = {
1268837,
},
["Añadir alfombra de pelaje sin'dorei estampada"] = {
1268842,
},
["Añadir escoba embrujada"] = {
1268843,
},
["Añadir yunque dorado de Lunargenta"] = {
1268844,
},
["Añadir martillo de fabricación magistral"] = {
1268845,
},
["Añadir armilla luzhogar"] = {
1268846,
1280666,
},
["Añadir reloj de arena sin'dorei brillante"] = {
1268847,
},
["Añadir fuente de agua reluciente"] = {
1268848,
},
["Añadir cuelgacortinas ornamental de Lunargenta"] = {
1268849,
},
["Añadir cuelgacortinas dorado de Lunargenta"] = {
1268850,
},
["Añadir pico sin'dorei animado"] = {
1268851,
},
["Añadir martillo sin'dorei animado"] = {
1268852,
},
["Añadir yunque ren'dorei"] = {
1268853,
},
["Añadir armilla ren'dorei tenebrosa"] = {
1268855,
},
["Añadir tintero del Vacío oscuro"] = {
1268856,
},
["Añadir cenicero del Vacío Cósmico"] = {
1268857,
},
["Añadir escrito tocado por el Vacío flotante"] = {
1268858,
},
["Añadir ojoestelar ren'dorei"] = {
1268859,
},
["Añadir mesa de elfos del Vacío"] = {
1268860,
},
["Añadir mesa redonda de los elfos del Vacío"] = {
1268861,
},
["Añadir depósito postal ren'dorei"] = {
1268862,
},
["Añadir arpa de fénix brillante"] = {
1268863,
},
["Añadir tomo de magias thalassianas hechizado"] = {
1268864,
},
["Añadir lira sin'dorei enjoyada"] = {
1268865,
},
["Añadir tetera cósmica"] = {
1268866,
},
["Añadir cáliz cósmico"] = {
1268867,
},
["Frenado mejorado"] = {
1268868,
},
["[DNT] Destroy PortalCosmetic"] = {
1268869,
},
["[DNT] Trigger Blocker"] = {
1268872,
},
["[DNT] Precast Initiated Post-Cast Idle"] = {
1268874,
},
["[DNT] Memory 01 Active"] = {
1268878,
},
["Desafiar al destino mejorado"] = {
1268881,
},
["[DNT] Kill Credit - Recharging Totem"] = {
1268882,
},
["Indumentaria: Espaldares de Tajoescama"] = {
1268883,
},
["Avaricia manifiesta"] = {
1268884,
1269050,
},
["KCP: Collect Tools [DNT]"] = {
1268888,
},
["Recipiente compartido"] = {
1268889,
},
["Aroma del Vacío"] = {
1268891,
},
["KCP: Collect Spare Wood [DNT]"] = {
1268893,
},
["Tirando de suministros"] = {
1268895,
1268923,
},
["[DNT] Kill Credit - Conversation"] = {
1268899,
},
["[DNT] Cosmetic Flamethrower Ready"] = {
1268910,
},
["[DNT] Memory 02 Active"] = {
1268912,
},
["[DNT] Memory 03 Active"] = {
1268914,
},
["[DNT] Memory 04 Active"] = {
1268915,
},
["Palma de la nada"] = {
1268916,
},
["Gólem Arcano de explorador de profundidades"] = {
1268919,
},
["Defensor Arcano de Lunargenta"] = {
1268924,
},
["Guardián Arcano élfico"] = {
1268926,
},
["Pilón del Vacío"] = {
1268928,
},
["Chirrido Cósmico"] = {
1268948,
1270341,
},
["Ensamblaje de Arcanovacío"] = {
1268949,
},
["Disfrutar del Crepúsculo"] = {
1268950,
},
["Aura visual de grieta"] = {
1268951,
},
["Abrazo del crepúsculo"] = {
1268956,
1268960,
},
["Tirar de suministros completado"] = {
1268962,
},
["[DNT] Summon Dancer"] = {
1268966,
1268967,
},
["Esconder"] = {
1268971,
1268972,
1268976,
1268977,
1319465,
},
["[DNT] Hide Helm"] = {
1268980,
1268981,
},
["Pigmento de tinte azul"] = {
1268984,
1269226,
},
["Pigmento de tinte verde"] = {
1268985,
1269230,
},
["Pigmento de tinte amarillo"] = {
1268989,
1269234,
},
["Indumentaria: Guardahombros de piedragón"] = {
1268990,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["Pigmento de tinte naranja"] = {
1268993,
1269233,
},
["Alimentado por el Vacío"] = {
1268996,
},
["Pigmento de tinte rojo"] = {
1268998,
1269229,
},
["Pigmento de tinte cian"] = {
1268999,
1269232,
},
["[DNT] Egg Aura"] = {
1269000,
},
["Bolsa sin fondo de cadenas de Canto del Vacío"] = {
1269001,
},
["[DNT] Kill Credit to Pilot"] = {
1269004,
},
["Viajar a la Isla Diente Marfil"] = {
1269005,
1269051,
1269053,
1269065,
},
["[DNT] Put up the tent"] = {
1269006,
},
["Entrando en las llamas"] = {
1269007,
},
["Añadir mesa haranir sencilla"] = {
1269008,
},
["Añadir hoguera de llamarraíz"] = {
1269009,
},
["Añadir cojín de salón de Lunargenta lujoso"] = {
1269010,
},
["Añadir cama de felpa de Lunargenta"] = {
1269011,
},
["Añadir almohada de Lunargenta chic"] = {
1269012,
},
["Añadir estante hogareño sin'dorei"] = {
1269013,
},
["Añadir estantes de muro hogareños"] = {
1269014,
},
["Añadir libro de Canción Eterna dorado"] = {
1269015,
},
["Añadir pergamino sin'dorei abierto"] = {
1269016,
},
["Añadir cortinas de Lunargenta"] = {
1269018,
},
["Añadir alfombra haranir cosida"] = {
1269019,
},
["Añadir pergamino colgante salvaje"] = {
1269020,
},
["Añadir orbe de distorsión ren'dorei"] = {
1269021,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug01.m2"] = {
1269022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire01.m2"] = {
1269023,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire_Unlit01.m2"] = {
1269024,
},
["Añadir forja de energía humeante"] = {
1269025,
},
["Añadir trono de los elfos del Vacío"] = {
1269026,
},
["Añadir taburete de elfo del Vacío"] = {
1269027,
},
["Añadir farol flotante de los elfos del Vacío"] = {
1269028,
},
["Añadir pedestal de ritual arremolinado"] = {
1269029,
},
["Añadir alforja de zancavacío"] = {
1269030,
},
["Añadir tonel ren'dorei recio"] = {
1269031,
},
["Añadir réplica de mural haranir"] = {
1269032,
},
["Añadir piedra rúnica de Harandar"] = {
1269033,
},
["Añadir pluma de fénix sin'dorei"] = {
1269034,
},
["Añadir pluma de compositor animada"] = {
1269035,
},
["Añadir armazón de fabricación ren'dorei"] = {
1269036,
},
["Añadir proyector del Vacío ren'dorei"] = {
1269037,
},
["Regurgitar jóvenes"] = {
1269038,
1269040,
},
["Armamentos imbuidos de Vacío"] = {
1269041,
},
["Alma demoníaca manifiesta"] = {
1269042,
},
["Añadir réplica de la forja de la Montaña Rugidora"] = {
1269043,
},
["Kit de \"forestal Arcano\""] = {
1269046,
},
["Zarpazo de alma"] = {
1269049,
},
["Estofado Vilrama suculento"] = {
1269056,
1269118,
},
["Pigmento de tinte morado"] = {
1269057,
1269231,
},
["[DNT] Glow FX"] = {
1269068,
},
["Bendición de la segunda oportunidad"] = {
1269069,
1269073,
1269074,
1269291,
},
["[DNT] Village Aura"] = {
1269070,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
},
["Decrease Blessing by 10 [DNT]"] = {
1269077,
},
["[DNT] Bombing Jelly Ping"] = {
1269082,
},
["[DNT] Bombing Jellyfish Death"] = {
1269084,
},
["[DNT] Double Charge Generic"] = {
1269113,
1269114,
},
["[DNT] Notes Aura"] = {
1269116,
},
["Añadir habitación"] = {
1269117,
},
["[dnt] Boss holds elves in stun during combat"] = {
1269122,
},
["Añadir estilo de muro"] = {
1269124,
},
["[DNT] Metal Orbit"] = {
1269130,
},
["[DNT] Teleport to Fall-Return"] = {
1269134,
},
["Garfas venenosas"] = {
1269136,
},
["Añadir material de muro"] = {
1269149,
},
["[DNT] Highlight Aura | Quest 93668 - Obj 467126"] = {
1269153,
},
["[dnt] Void Strangles Boss Elves"] = {
1269154,
},
["[dnt] Missiles from targets"] = {
1269156,
},
["Rencor natural"] = {
1269158,
},
["[dnt] Elves self-cast combat stun"] = {
1269165,
},
["[DNT] Prop Hunt - Barker Transform - Chest"] = {
1269176,
},
["[DNT] Prop Hunt - Barker Transform - Brazier"] = {
1269180,
},
["Gastehorrórpodo"] = {
1269181,
},
["[DNT] Prop Hunt - Barker Transform - Easel"] = {
1269182,
},
["[DNT] Prop Hunt - Barker Transform - Harp"] = {
1269184,
},
["Sin cambio de forma"] = {
1269186,
},
["Infundir"] = {
1269187,
},
["[DNT] Prop Hunt - Barker Transform - Stool"] = {
1269189,
},
["Salto abisal"] = {
1269190,
1269193,
},
["[DNT] Loa Blessing - Player Choice - ALPHA"] = {
1269191,
},
["[DNT] Prop Hunt - Barker Transform - Planter [Floating Green]"] = {
1269194,
},
["[DNT] Cancel Egg Aura"] = {
1269195,
},
["Necro Burst [DNT]"] = {
1269197,
},
["[DNT] Prop Hunt - Barker Transform - Bench"] = {
1269198,
},
["Añadir lámpara flotante kyriana"] = {
1269200,
},
["Añadir Guía completa sobre envolturas k'areshi, vol. 11"] = {
1269201,
},
["Añadir proyector de holocristal k'areshi"] = {
1269202,
},
["Añadir quemador de incienso k'areshi"] = {
1269203,
},
["Añadir balanza de juramentos"] = {
1269204,
},
["[DNT] Shadow Portal"] = {
1269206,
},
["Sonido de entrega de misión de campaña"] = {
1269208,
},
["[DNT] Shadow Portal - State"] = {
1269213,
},
["Bálsamo de raíces"] = {
1269219,
},
["Toque demoníaco"] = {
1269221,
},
["Añadir componente exterior"] = {
1269237,
},
["AI Brain - Twilights Blade - Spell Visual: ChannelCastDirected [both hands] (Hufton)"] = {
1269269,
},
["Chascaparra sañosa"] = {
1269273,
},
["Pasos viles"] = {
1269276,
1269284,
},
["Chascaparra feroz"] = {
1269277,
},
["Chascaparra ensangrentada"] = {
1269279,
},
["Chascaparra salvaje"] = {
1269280,
},
["Un Vacío de curiosidad corrosivo"] = {
1269281,
1269994,
},
["[DNT] In Proximity Trigger"] = {
1269288,
},
["PH: Prop Hunt - Battlefield - 2 players (1v1)"] = {
1269292,
},
["Golpes potenciados"] = {
1269300,
},
["[DNT] Light Orb"] = {
1269303,
},
["Maestro de la guerra"] = {
1269306,
1269307,
1269314,
1269391,
1269394,
},
["Rabia arrasadora"] = {
1269308,
1269309,
1269310,
},
["Reanimar víctimas"] = {
1269317,
1269318,
1269319,
},
["Kit de \"Salto disipador\""] = {
1269320,
},
["Kit de \"Veloz"] = {
1269321,
},
["Kit de \"Campo de invalidación\""] = {
1269324,
},
["Kit de \"Camino de falla\""] = {
1269326,
},
["Kit de \"Centinela de relojería\""] = {
1269328,
},
["[DNT] Glow"] = {
1269329,
},
["Kit de \"Sigilo\""] = {
1269331,
},
["Mandrágora gruñona"] = {
1269346,
},
["Anim Replacement - New Drunk (No Run)"] = {
1269348,
},
["Mandrágora rolliza"] = {
1269350,
},
["Mandrágora adormilada"] = {
1269356,
1300722,
},
["Protección de Zul'jan"] = {
1269357,
},
["Mandrágora chirriante"] = {
1269358,
},
["Gortham"] = {
1269361,
},
["[DNT] Cancel Flamethrower Aura"] = {
1269363,
},
["Camino del vidente"] = {
1269364,
},
["Zarza empaladora"] = {
1269369,
},
["Archmage Lan'dalock Random Emote - Laugh [DNT]"] = {
1269370,
},
["Archmage Lan'dalock Random Emote - No [DNT]"] = {
1269371,
},
["Archmage Lan'dalock Random Emote - Point [DNT]"] = {
1269372,
},
["Archmage Lan'dalock Random Emote - Question [DNT]"] = {
1269373,
},
["Archmage Lan'dalock Random Emote - Talk [DNT]"] = {
1269374,
},
["Archmage Lan'dalock Random Emote - Yes [DNT]"] = {
1269375,
},
["Espíritu de cazador"] = {
1269377,
},
["Fin del templo"] = {
1269390,
},
["[DNT] Tutorial Seeker Statue with Quest Highlight"] = {
1269392,
},
["[DNT]Blood Pool Visual Aura"] = {
1269393,
},
["Cosmos destructor"] = {
1269397,
1269398,
1269399,
1269405,
},
["Set Flag [DNT]"] = {
1269400,
1327854,
},
["[DNT] Zul'jan at Temple"] = {
1269402,
},
["Unset Flag [DNT]"] = {
1269403,
1285758,
},
["Interrogatorio nigromántico"] = {
1269407,
1279241,
1300856,
},
["Tenacidad de los Shul'ka"] = {
1269409,
},
["Poderío de la ofensiva de La Fuente del Sol"] = {
1269410,
},
["Estandarte santificado"] = {
1269411,
1269412,
1269416,
},
["[DNT] Paladin healing effort"] = {
1269414,
},
["Invocar élite del Vacío"] = {
1269415,
},
["[DNT]Boss 3 Caster LT RP Spell"] = {
1269418,
},
["Añadir lámpara de Telogrus pequeña"] = {
1269419,
},
["Añadir banco de bronce para descansar"] = {
1269420,
},
["[DNT] Passenger Count"] = {
1269421,
},
["[DNT] Lower Passenger Count"] = {
1269422,
},
["[DNT] Accepting Passengers at Stop"] = {
1269423,
},
["[DNT] Head Empty"] = {
1269424,
1319195,
},
["[DNT] Reached Stop Ping"] = {
1269425,
},
["Fresado ingenioso"] = {
1269426,
},
["Colector de multifabricación"] = {
1269427,
},
["Identidad ingeniosa"] = {
1269429,
},
["Pinchazo de colmillo"] = {
1269430,
1279582,
1279799,
1280045,
1287459,
1287637,
},
["[DNT] I'm Busy (Manual Cancel)"] = {
1269431,
},
["[DNT] Liadrin Departs"] = {
1269432,
},
["Nigromancia reciente"] = {
1269435,
},
["[DNT] Recently Traveled"] = {
1269437,
},
["Ping Dead Hexxer [DNT]"] = {
1269438,
},
["Interrogate Hexxer A [DNT]"] = {
1269439,
},
["[DNT] Akil'zon complete"] = {
1269440,
},
["KC: Hexxer Interrogated [DNT]"] = {
1269441,
},
["Traición súbita"] = {
1269442,
},
["Interrogate Hexxer B [DNT]"] = {
1269444,
},
["Interrogate Hexxer C [DNT]"] = {
1269445,
},
["[DNT] Jan'alai complete"] = {
1269446,
},
["[DNT] Tent is Up"] = {
1269448,
},
["[DNT] Take down the tent"] = {
1269449,
},
["Cuaderno de artesano"] = {
1269450,
},
["Manualidad útil de mentor"] = {
1269451,
},
["Estrella dorada del Consorcio de Artesanía"] = {
1269452,
},
["Sedal floreciente varado"] = {
1269453,
},
["Sedal floreciente débil"] = {
1269454,
},
["Sedal floreciente de pescador"] = {
1269455,
},
["Sedal brillante varado"] = {
1269458,
},
["Sedal brillante débil"] = {
1269459,
},
["Sedal brillante de pescador"] = {
1269460,
},
["[DNT] Stop It"] = {
1269461,
},
["[DNT] Cancel Tokka  Aura"] = {
1269463,
},
["Sedal majestuoso de pescador de medianoche"] = {
1269472,
1269474,
1269475,
},
["[DNT] Wagon Bot Aura (Razorwind Shores)"] = {
1269481,
},
["Canalizar: haz necrótico hacia el objetivo"] = {
1269482,
},
["Cleanup After Cutscene EKK ZAK [DNT]"] = {
1269483,
},
["Play Scene EKK ZAK [DNT]"] = {
1269484,
},
["Apalizada"] = {
1269486,
},
["Agua azul y cielo azul"] = {
1269487,
1275730,
},
["Post Teleport Actions [DNT]"] = {
1269490,
},
["KCP: Rootway Taken [DNT]"] = {
1269493,
1284457,
},
["Tótem de Cima del Trueno"] = {
1269495,
},
["Candelabro de cristal draenei"] = {
1269496,
},
["Tótem aterrador de la tribu Avalancha"] = {
1269499,
},
["Cerca orca"] = {
1269500,
},
["Poste de cerca orco"] = {
1269501,
},
["Lámpara flotante kyriana"] = {
1269502,
},
["Tablilla rúnica maldraxxi"] = {
1269504,
},
["Poción verde gilneana"] = {
1269506,
},
["[DNT] Malignant Portal"] = {
1269511,
1269513,
1269514,
1269515,
},
["Llamada de almas perdidas"] = {
1269512,
},
["Trampa congelante enorme"] = {
1269519,
1269520,
},
["Mapa gilneano"] = {
1269534,
},
["Miniestrellópodo"] = {
1269535,
},
["Buzón gilneano"] = {
1269540,
},
["Mejora de \"Metamorfosis mayor\""] = {
1269541,
},
["Mejora de \"Hacer señuelo"] = {
1269542,
},
["Mejora de \"Pulso excentromágico"] = {
1269543,
},
["Esuritus"] = {
1269547,
},
["Mosaico crepuscular de escamas"] = {
1269550,
},
["Hipovelocidad X6000"] = {
1269556,
},
["Añadir postebrillo del Consorcio"] = {
1269559,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer01.m2"] = {
1269564,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer02.m2"] = {
1269566,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Lynx01.m2"] = {
1269567,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Eagle01.m2"] = {
1269569,
},
["Añadir yunque de Harandar"] = {
1269570,
},
["Añadir pipa de agua de Tazavesh"] = {
1269571,
},
["Molienda de Midnight"] = {
1269575,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy01.m2"] = {
1269576,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy03.m2"] = {
1269578,
},
["Flema volátil"] = {
1269591,
1269775,
},
["Dragonflight Timewalking Marker"] = {
1269594,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy06.m2"] = {
1269595,
},
["Flemapocalipsis"] = {
1269597,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy08.m2"] = {
1269598,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy10.m2"] = {
1269599,
},
["Portal to Nagrand [DNT]"] = {
1269601,
},
["[DNT] Return Fixup"] = {
1269606,
},
["Añadir estandarte de la Vanguardia ajado"] = {
1269607,
},
["Send Q03 RP Event (DNT)"] = {
1269610,
},
["Esculpiendo"] = {
1269612,
1269618,
1269620,
1269621,
1269622,
1279711,
1306484,
1306485,
1309606,
},
["Guardián salvaje"] = {
1269614,
1269616,
1269617,
1269619,
1269658,
1270277,
},
["Añadir silla de madera tallada"] = {
1269615,
},
["[DNT] Talking Head: ZA Scenario C2 S4"] = {
1269626,
},
["Rufus"] = {
1269627,
},
["Orbe de entropía"] = {
1269631,
},
["[DNT] 12FX Void Beam, Cosmic -> STATE_OMNI - Beam (MDE)"] = {
1269635,
1284416,
},
["Óculos demoníacos"] = {
1269643,
},
["Push Event [DNT]"] = {
1269644,
1269665,
1269666,
1269667,
},
["Poción ritual"] = {
1269646,
},
["Ping Boars [DNT]"] = {
1269672,
},
["Añadir grímpola haranir"] = {
1269681,
},
["Añadir resguardo de los Shul'ka"] = {
1269683,
},
["Añadir zona de hierba de la Cuenca Bosquebruma"] = {
1269684,
},
["Añadir extensión de hierba de la Cuenca Bosquebruma"] = {
1269685,
},
["Añadir zona de hierba del Punto de la Fundadora"] = {
1269686,
},
["Añadir extensión de hierba del Punto de la Fundadora"] = {
1269687,
},
["Personal Phase - Cleanup [DNT]"] = {
1269688,
},
["Añadir prensa de vino recia"] = {
1269689,
},
["Añadir barricada de camorrista"] = {
1269690,
},
["Añadir blandón místico del maestro oscuro"] = {
1269691,
},
["Añadir bobina de cuerda retorcida"] = {
1269693,
},
["Añadir red de pesca de Ventajo"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Añadir estantería altísima magnífica"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Añadir flor del alba colgante"] = {
1269698,
},
["Añadir réplica del resguardo de Wey'nan"] = {
1269699,
},
["Añadir cama reclinada haranir"] = {
1269700,
},
["Añadir lámpara de floración de Harandar"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Añadir réplica de la Raíz del Mundo"] = {
1269703,
},
["Añadir poste de luz de raizdeluz"] = {
1269704,
},
["Añadir barril de energía del Consorcio"] = {
1269705,
},
["Añadir barril de energía del Consorcio vacío"] = {
1269706,
},
["Añadir recolector de energía del Consorcio"] = {
1269708,
},
["Añadir cajón de energía del Consorcio"] = {
1269709,
},
["Añadir cajón de energía del Consorcio vacío"] = {
1269710,
},
["Añadir estandarte de energía del Consorcio"] = {
1269711,
},
["Añadir poste de luz ren'dorei"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Añadir león de peluche muy querido"] = {
1269715,
},
["Añadir lobo de peluche muy querido"] = {
1269716,
},
["[DNT] Charter Signature Credit"] = {
1269717,
},
["Fuente de línea Ley"] = {
1269766,
},
["Pulso de línea Ley"] = {
1269768,
},
["Rotar interconexión"] = {
1269769,
},
["AI Brain - Time To Go Home (DNT)"] = {
1269771,
1297428,
},
["Deshilachándose"] = {
1269773,
},
["Apply Key Trigger [DNT]"] = {
1269822,
},
["Interconnect Complete Beam [DNT]"] = {
1269863,
1269896,
1269925,
},
["Terror en embestida"] = {
1269867,
1269870,
},
["[DNT] Material Creation - Health"] = {
1269880,
1269882,
1269883,
1269884,
1292124,
1292131,
},
["Alivio abundante"] = {
1269881,
},
["Mirada diabólica"] = {
1269885,
1269886,
1269892,
},
["[DNT] Z1 Quest Complete"] = {
1269887,
},
["[DNT] Z2 Quest Complete"] = {
1269888,
},
["Luma"] = {
1269889,
},
["[DNT] Z3 Quest Complete"] = {
1269890,
},
["[DNT] Z4 Quest Complete"] = {
1269891,
},
["[DNT] Push"] = {
1269893,
},
["[DNT] Abyss Angler - Quest Complete"] = {
1269894,
},
["Stealth Add Spawn"] = {
1269895,
},
["Esencia maliciosa"] = {
1269897,
},
["Tablón podrido"] = {
1269898,
},
["[DNT] Experience"] = {
1269928,
1318067,
},
["Añadir aplique de parrabrillo de Harandar"] = {
1269938,
},
["Marcador de anomalías"] = {
1269939,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["Añadir poste de luz de parrabrillo de Harandar"] = {
1269943,
},
["Añadir farol de parrabrillo de Harandar"] = {
1269944,
},
["Wind Channel [DNT]"] = {
1269946,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["[DNT] Creature - Self Ping"] = {
1269950,
},
["Añadir expositor de armas de Lunargenta"] = {
1269951,
},
["Añadir alfombra larga de Lunargenta carmesí"] = {
1269953,
},
["Hechizo de invocación de Tehd"] = {
1269954,
},
["Añadir alfombra ciruela de Canción Eterna"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Toque de color de creador de mitos"] = {
1269961,
},
["Añadir taza de Canción Eterna dorada"] = {
1269963,
},
["Añadir cojín cómodo de errante"] = {
1269964,
},
["Pincel de creador de mitos"] = {
1269965,
},
["Añadir ropero de madera de Luz dorado"] = {
1269968,
},
["Soplos de Akil'zon"] = {
1269969,
},
["[DNT] Dance Region 01"] = {
1269970,
},
["[DNT] Achievement: Blood Elf Transmog"] = {
1269971,
},
["Añadir cortinas azul cielo y doradas"] = {
1269974,
},
["Remordimiento persistente"] = {
1269976,
1269977,
},
["Puente óseo"] = {
1269980,
1270093,
},
["Añadir macetero flotante delicado"] = {
1269989,
},
["Buscadores de la nada"] = {
1269990,
1271138,
},
["Pacto de agotamiento"] = {
1269991,
},
["Añadir espejo soleado"] = {
1270008,
},
["[DNT] Dance Region 03"] = {
1270010,
},
["Agarre del cosmos"] = {
1270011,
1270013,
},
["Pacto de las lenguas"] = {
1270032,
},
["Impacto vorpalino"] = {
1270033,
},
["Dispelled Anomaly [DNT]"] = {
1270043,
},
["La barrera desciende"] = {
1270063,
},
["Zarzas sañosas"] = {
1270065,
},
["Lo que va, viene"] = {
1270067,
1270068,
},
["12.0 Petalwing - Perch"] = {
1270074,
},
["Indumentaria: Armadura de tela de aspirante galáctico"] = {
1270075,
},
["Desbordamiento del Vacío"] = {
1270077,
1270078,
1270082,
1270084,
},
["Ola de choque reveladora"] = {
1270088,
},
["Indumentaria: Armadura de cuero de aspirante galáctico"] = {
1270090,
},
["Indumentaria: Armadura de malla de aspirante galáctico"] = {
1270091,
},
["Indumentaria: Armadura de placas de aspirante galáctico"] = {
1270092,
},
["Caída lenta de Umbric"] = {
1270095,
},
["Asistencia de Liadrin"] = {
1270096,
1270097,
},
["Arsenal: armas de aspirante galáctico"] = {
1270100,
},
["Monedas para deseos"] = {
1270101,
1270103,
},
["Indumentaria: Armadura de tela de belicista galáctico"] = {
1270109,
},
["Indumentaria: Armadura de cuero de belicista galáctico"] = {
1270110,
},
["Indumentaria: Armadura de malla de belicista galáctico"] = {
1270111,
},
["Indumentaria: Armadura de placas de belicista galáctico"] = {
1270112,
},
["Arsenal: armas de belicista galáctico"] = {
1270113,
},
["Portal al peligro"] = {
1270126,
},
["Añadir mesa de madera de Luz grandiosa"] = {
1270129,
},
["Añadir mesa de madera de Luz ornamental"] = {
1270130,
},
["Añadir estante de magister"] = {
1270131,
},
["Añadir estantes de bibelots de Lunargenta"] = {
1270132,
},
["Añadir estante de aguja flotante"] = {
1270133,
},
["Añadir biblioteca giratoria sin'dorei"] = {
1270134,
},
["Añadir archivos de Lunargenta giratorios"] = {
1270135,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd02.m2"] = {
1270136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent01.m2"] = {
1270137,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd03.m2"] = {
1270138,
},
["Añadir mesa larga de la Lluvia Ilícita"] = {
1270139,
},
["Añadir mrgluche adorable canela"] = {
1270140,
},
["Añadir cajón de los elfos del Vacío recio"] = {
1270141,
},
["Añadir mrgluche adorable de espuma marina"] = {
1270142,
},
["Añadir mrgluche adorable azafrán"] = {
1270143,
},
["Añadir mrgluche adorable salvia"] = {
1270144,
},
["Fuente enigmática"] = {
1270149,
},
["Proyectiles de Fuente enigmática"] = {
1270150,
},
["Invocación de Fuente enigmática"] = {
1270151,
},
["Chispa Arcana inestable"] = {
1270166,
1285713,
},
["Cargado por lo Arcano"] = {
1270169,
},
["Clear and Finish Quest (DNT)"] = {
1270172,
},
["Estado latente"] = {
1270180,
},
["Preferencia de Azeroth"] = {
1270181,
},
["Vínculo Crepuscular"] = {
1270189,
},
["Cierre de Tehd y Marius"] = {
1270192,
},
["Adorno de protector kaldorei"] = {
1270193,
},
["Misión del Alto del Asesino"] = {
1270194,
},
["Añadir habitación cuadrada mediana"] = {
1270196,
},
["Añadir habitación octogonal grande"] = {
1270198,
},
["[DNT] Decorating - Disable All the Things - Fixture Editor"] = {
1270200,
},
["(DNT) Saltheril's Soiree"] = {
1270204,
},
["(DNT) Abundance"] = {
1270207,
},
["(DNT) Legends of the Haranir"] = {
1270208,
},
["(DNT) Stormarion Assault"] = {
1270209,
},
["AI Brain - Kobolds - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270234,
},
["[DNT] Charging Pylon"] = {
1270240,
},
["Réplica mordaz"] = {
1270244,
},
["Invocar chispa Arcana"] = {
1270247,
1285716,
},
["Perforación salvaje"] = {
1270248,
},
["Furia Crepuscular"] = {
1270250,
},
["[DNT] Pylon Missle"] = {
1270256,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable + EmoteTalk (Hufton)"] = {
1270259,
},
["Parálisis incapacitante"] = {
1270264,
},
["AI Brain - Generic - NPCs Interact: Initiator Behavior (Hufton)"] = {
1270266,
},
["Cosmetic - Haranir - WABarrelWalk Carry - 11WE_WILDELVES_STORAGE_SACK05 [DNT]"] = {
1270271,
},
["Tajo en los ojos"] = {
1270276,
},
["[DNT] Harandir Ghost Effect - Friendly"] = {
1270280,
},
["Reanimar muertos"] = {
1270281,
1270282,
1270283,
},
["Misdirection Missile by Function"] = {
1270286,
},
["Cosmic Void Shell [DNT]"] = {
1270288,
},
["Abundance test - aura"] = {
1270289,
},
["División del Vacío"] = {
1270290,
},
["Marca mística"] = {
1270294,
},
["Misdirection Missile 01"] = {
1270295,
},
["Misdirection Missile 02"] = {
1270296,
},
["Misdirection Missile 03"] = {
1270297,
},
["Dispositivo de recuperación"] = {
1270298,
},
["Misdirection Missile 04"] = {
1270299,
},
["Misdirection Missile 05"] = {
1270300,
},
["Misdirection Missile 06"] = {
1270301,
},
["Misdirection Missile 07"] = {
1270302,
},
["Void Clone Despawn [DNT]"] = {
1270303,
},
["Misdirection Missile 08"] = {
1270304,
},
["Misdirection Missile 09"] = {
1270305,
},
["(DNT) Delves"] = {
1270307,
},
["(DNT) Prey"] = {
1270308,
},
["Legado de la Isla Errante"] = {
1270310,
},
["Volver de casa"] = {
1270311,
},
["Cell Chosen 01"] = {
1270316,
},
["Cell Chosen 02"] = {
1270317,
},
["Cell Chosen 03"] = {
1270318,
},
["Cell Chosen 04"] = {
1270319,
},
["Cell Chosen 05"] = {
1270320,
},
["Cell Chosen 06"] = {
1270322,
},
["Cell Chosen 07"] = {
1270323,
},
["Cell Chosen 08"] = {
1270324,
},
["Cell Chosen 09"] = {
1270326,
},
["Encantamiento de monedas menor"] = {
1270333,
},
["Célula de maná volátil reutilizada"] = {
1270337,
},
["Personalización de forestal oscuro"] = {
1270347,
},
["Atuendo de Campeón renegado"] = {
1270348,
},
["Imbuiciones instintivas"] = {
1270350,
},
["Legado de los Lanza Negra"] = {
1270355,
},
["Orbe de sellado"] = {
1270357,
1270391,
1270392,
1270393,
},
["Añadir árbol de flor primaveral"] = {
1270358,
},
["Añadir estanque con árbol de flor primaveral"] = {
1270359,
},
["Añadir mrgluche adorable lavanda"] = {
1270360,
},
["Añadir mrgluche adorable rosa"] = {
1270361,
},
["Añadir mrgluche adorable dorado"] = {
1270362,
},
["Añadir mrgluche adorable lima"] = {
1270363,
},
["Añadir mrgluche adorable naranja"] = {
1270364,
},
["Añadir mrgluche adorable cerúleo"] = {
1270365,
},
["Añadir mrgluche adorable azul Alianza"] = {
1270366,
},
["Añadir mrgluche adorable rojo Horda"] = {
1270367,
},
["Añadir mrgluche adorable morado"] = {
1270368,
},
["Añadir mrgluche adorable verde"] = {
1270369,
},
["Añadir mrgluche adorable rojo"] = {
1270370,
},
["Añadir mrgluche adorable azul"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Añadir caldera burbujeante haranir"] = {
1270377,
},
["Añadir cajón de almacenamiento Amani"] = {
1270378,
},
["[DNT] Send Event Hannan Flies"] = {
1270379,
},
["Añadir cajón de mimbre Amani"] = {
1270380,
},
["Añadir cesta Amani sencilla"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Añadir cesta Amani de cuerda"] = {
1270383,
},
["Añadir cesta de ofrendas Amani deshilachada"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Ozono perturbador"] = {
1270398,
},
["Summon Riverscale [DNT]"] = {
1270399,
1270402,
},
["[DNT] Summon Holy Creep Area Trigger"] = {
1270404,
},
["[DNT] Summon Holy Creep Area Triggers"] = {
1270405,
},
["Escudo de llama vil"] = {
1270411,
1270412,
},
["Hoja incomparable"] = {
1270413,
1270414,
1270416,
},
["Colección de \"tintas\" del Vacío de Leona"] = {
1270423,
},
["Recolección de esencia vital del Vacío"] = {
1270424,
},
["12.0 Z3 - REUSE [DNT]"] = {
1270425,
},
["Corrupción arterial"] = {
1270430,
},
["[DNT] Transition with Conv"] = {
1270437,
1270527,
1270558,
1271893,
},
["Añadir botella de líquido misterioso con corcho"] = {
1270445,
},
["Influencia ancestral"] = {
1270446,
},
["Hablavientos"] = {
1270447,
},
["Conocimiento místico"] = {
1270450,
1270453,
},
["Púas de piedra"] = {
1270454,
1270455,
1270456,
1270457,
1270468,
1270471,
1270813,
1285030,
1305950,
1321488,
1321843,
1321844,
1321847,
},
["[DNT]Ball Duration Visual Aura"] = {
1270458,
},
["Blandón místico del maestro oscuro"] = {
1270459,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected (Hufton)"] = {
1270472,
},
["[DNT] Akil'zon Name Change - If Player Hasn't complete Quest"] = {
1270477,
},
["La poción máh fuerte"] = {
1270480,
},
["[DNT]Schedule Counter"] = {
1270485,
},
["Harvested Already! [DNT]"] = {
1270486,
},
["AI Brain - Nerubians - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270488,
},
["Cosmetic - Haranir - CrateHold Upper Body Carry - 11WE_WildElves_Cooking_Bucket01 [DNT]"] = {
1270489,
},
["[DNT] Ping Steward - Guardian Version"] = {
1270495,
},
["[DNT] Ping Steward"] = {
1270496,
},
["[DNT] Override Spell 1"] = {
1270499,
1270508,
},
["[DNT] Override Spell 2"] = {
1270500,
},
["[DNT] Override Spell 3"] = {
1270501,
},
["[DNT] Override Spell 4"] = {
1270502,
},
["[DNT] Override Spell 5"] = {
1270503,
},
["[DNT] Override Spell 6"] = {
1270504,
},
["Reacción alquímica"] = {
1270506,
1270525,
1270526,
},
["[DNT] Spell Override Test"] = {
1270507,
},
["Suplicar a espíritu"] = {
1270510,
},
["Traje de múrloc de repuesto"] = {
1270517,
},
["Colcha voladora cómoda mullida"] = {
1270520,
},
["Colcha voladora cómoda áspera"] = {
1270521,
},
["Colcha voladora cómoda de Bel'ameth"] = {
1270522,
},
["Colcha voladora cómoda de Lunargenta"] = {
1270523,
},
["Fango alquímico"] = {
1270524,
},
["Sombra vengativa"] = {
1270541,
1270542,
},
["Colocando tributo"] = {
1270545,
},
["Ping Cauldron Bunny [DNT]"] = {
1270549,
},
["Willie"] = {
1270553,
},
["Estallido de estofado"] = {
1270555,
},
["Maleficio tóxico"] = {
1270562,
},
["Marca vengativa"] = {
1270564,
1270588,
},
["[DNT] Prop Hunt - Match Quest - Warboard"] = {
1270570,
},
["Consumo controlado"] = {
1270580,
1270582,
},
["Post Quest [DNT]"] = {
1270581,
},
["Envoltorio de Naaru"] = {
1270583,
},
["Desenfreno total"] = {
1270586,
},
["Increase Blessing by 3 [DNT]"] = {
1270587,
},
["Conversation: Finished [DNT]"] = {
1270589,
},
["[DNT] Transition Conv Only"] = {
1270591,
},
["Custodio paciente"] = {
1270592,
},
["KCtP: Tribute Placed [DNT]"] = {
1270594,
},
["[DNT] Give Quest"] = {
1270595,
1270597,
1270598,
1270661,
1270666,
1270667,
},
["Ping Cauldron Ghosts [DNT]"] = {
1270599,
},
["Crear pelota"] = {
1270603,
},
["[DNT]Cynosure Teleport"] = {
1270606,
},
["Nova de llamas"] = {
1270618,
1270620,
1282007,
1282011,
1286398,
},
["Té tranquilo"] = {
1270621,
},
["[DNT] House Denied Repeat Suppression"] = {
1270622,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket06.m2"] = {
1270624,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Weaponrack01.m2"] = {
1270625,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WeaponrackEmpty01.m2"] = {
1270626,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue04.M2"] = {
1270627,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent02.m2"] = {
1270628,
},
["Añadir baúl de los elfos del Vacío recio"] = {
1270629,
},
["Desviador de desbordamiento"] = {
1270634,
},
["Llevar espejo"] = {
1270637,
1270639,
1270640,
},
["Contrabando vil"] = {
1270638,
},
["Pregunta de entrega de peces"] = {
1270649,
},
["Indumentaria: Atuendo expansivo"] = {
1270653,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected, Right Hand (Hufton)"] = {
1270654,
},
["Entregar peces"] = {
1270655,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Prev"] = {
1270662,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Next"] = {
1270663,
},
["Indumentaria: Ropa osteolaminar"] = {
1270664,
},
["Brillo de espejo"] = {
1270665,
},
["Indumentaria: Musgoatuendo de anciano"] = {
1270669,
},
["Indumentaria: Armadura de espinas rampante"] = {
1270670,
},
["Arsenal: armamento de la Tierra Enraizada"] = {
1270671,
},
["Cloroceronte vivaz"] = {
1270673,
},
["Cloroceronte intenso"] = {
1270675,
},
["[DNT] PvP Match Participation"] = {
1270679,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Exit"] = {
1270682,
},
["Añadir teja de techador del Ventajo"] = {
1270683,
},
["Añadir montón de tejas de techador del Ventajo"] = {
1270684,
},
["Añadir montón de heno diminuto"] = {
1270685,
},
["Añadir grúa del Ventajo"] = {
1270686,
},
["Matar pasajero 1"] = {
1270687,
},
["GENERIC - Adding a Curio to your collection"] = {
1270688,
},
["Pacto de los Nathrezim"] = {
1270690,
},
["Pacto del sátiro"] = {
1270691,
},
["Conversation: Riverscale [DNT]"] = {
1270694,
},
["[DNT] Talent Tree - Create Trait Config"] = {
1270696,
},
["Barrera deforme"] = {
1270697,
},
["Curse Surge - Immunity Aura Cancelled [DNT]"] = {
1270700,
1270775,
},
["Avaricia de Sanguino"] = {
1270701,
},
["Conclusión rápida"] = {
1270710,
1270843,
1270846,
},
["Euforia violenta"] = {
1270717,
1270731,
},
["Enfoque mortal"] = {
1270718,
},
["Añadir yunque Amani"] = {
1270720,
},
["Añadir banco de trabajo de maestro de forja Amani"] = {
1270721,
1306490,
},
["[DNT] Prop Hunt - Match Quest - Warboard 2"] = {
1270726,
},
["Soltar espejo"] = {
1270732,
},
["Abriendo alijo del Grajero"] = {
1270733,
},
["Correa sagrada para mascotas"] = {
1270734,
},
["Agarre cósmico"] = {
1270735,
1270739,
1271457,
1271470,
1271471,
},
["Llave robada"] = {
1270736,
},
["Posiciones avanzadas"] = {
1270737,
},
["{DNT} cancel stolen key"] = {
1270738,
},
["Formación venenosa"] = {
1270743,
1290345,
},
["Presa: dificultad difícil"] = {
1270744,
},
["Presa: dificultad pesadilla"] = {
1270745,
},
["Añadir forja Amani"] = {
1270747,
},
["Añadir calavera ritual Amani incrustada de esmeraldas"] = {
1270748,
},
["Añadir calavera aojadora cambiatamaños de Griftah"] = {
1270749,
},
["Añadir espejo popular purificado"] = {
1270751,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WallLamp01.m2"] = {
1270752,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Table_Bar_Small01.m2"] = {
1270753,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Gazebo02.M2"] = {
1270754,
},
["Añadir alfombra de mascota querida"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Añadir pérgola de madera recia pequeña"] = {
1270758,
},
["Aullido aturdidor"] = {
1270764,
},
["Argucia de Astalor"] = {
1270768,
},
["Rezo de la diosa de la luna"] = {
1270773,
},
["Escudo de mando"] = {
1270776,
},
["Cascada corpórea"] = {
1270778,
1271378,
},
["Velovacío"] = {
1270779,
},
["Channel Necromancy [DNT]"] = {
1270780,
},
["[dnt] Void UseStanding"] = {
1270787,
},
["Marca de lo Salvaje del rey Mrgl-Mrgl"] = {
1270788,
},
["[DNT] Misplaced Unit Despawn Timer (1 min)"] = {
1270792,
},
["[DNT] In Turn-in Area"] = {
1270793,
},
["Vinculajoyas radiante"] = {
1270804,
},
["Piedra de hogar de buscapresas"] = {
1270814,
},
["[DNT] Research Console Quest Currency"] = {
1270815,
1270816,
1283085,
},
["Void Ink Collection [DNT]"] = {
1270817,
1271062,
},
["Descarga de inercia"] = {
1270819,
},
["[DNT] Cosmetic - Void Explosion Self"] = {
1270821,
},
["Robar hechizo mejorado"] = {
1270827,
},
["Intercession Player Check [DNT]"] = {
1270831,
},
["Calendario desactivado"] = {
1270833,
},
["Sillón del Incontinental bien iluminado"] = {
1270836,
},
["Fase 01 de calendario"] = {
1270837,
},
["[DNT] Incapacitate Jaz'di"] = {
1270838,
},
["Añadir habitación circular diurna"] = {
1270839,
1290139,
},
["[DNT] Magnetic Re-pull Cooldown"] = {
1270844,
},
["Confluencia de maná"] = {
1270845,
},
["Eliminar maldición mejorada"] = {
1270847,
},
["Rollo"] = {
1270849,
},
["[DNT] Consecutive Bounce Count"] = {
1270864,
},
["Pensamientos capturados"] = {
1270872,
},
["El Pacto de Plata llega a Lunargenta"] = {
1270874,
1270880,
},
["Soldado resentido"] = {
1270876,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Spellbreaker"] = {
1270877,
},
["Proyector de sentimientos Mk. 7"] = {
1270879,
},
["Espinas de veneno"] = {
1270882,
},
["Midnight: Final del viaje (temporada 1)"] = {
1270883,
},
["Expulsar veneno"] = {
1270885,
},
["Convergencia en colapso"] = {
1270887,
1270888,
1270908,
},
["Enloquecido por el veneno"] = {
1270895,
1295657,
1311121,
1311122,
},
["Relic 04 - The Echoless Flame located - Cave Entrance POI Marker Controller [DNT]"] = {
1270897,
},
["Comprobación de quite"] = {
1270902,
},
["Fardo de blasones del alba de aventurero"] = {
1270905,
},
["Decrease Blessing by 10 - Self-Resurrect [DNT]"] = {
1270909,
},
["Bolsa venerable de blasones del alba de veterano"] = {
1270910,
},
["Iniciar el Pacto de Plata"] = {
1270911,
},
["Ayuda de Dak'zor"] = {
1270917,
1270920,
},
["[DNT]Ignition"] = {
1270919,
},
["Impacto partestrellas"] = {
1270921,
1283590,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug03.m2"] = {
1270925,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug04.m2"] = {
1270926,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01.m2"] = {
1270927,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle01.m2"] = {
1270928,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch01.m2"] = {
1270929,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock01.m2"] = {
1270930,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock02.m2"] = {
1270931,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock03.m2"] = {
1270932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug05.m2"] = {
1270933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02.m2"] = {
1270934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch02.m2"] = {
1270935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch03.m2"] = {
1270936,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01_Unlit.M2"] = {
1270937,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02_Unlit.M2"] = {
1270938,
},
["Portal de la Arena Lacravacua"] = {
1270939,
},
["Boundary Exlcusion [DNT]"] = {
1270945,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteWork (Hufton)"] = {
1270955,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ Cannibalize (Hufton)"] = {
1270956,
},
["Defensa de puesto del Vacío"] = {
1270959,
},
["Relic 04 - Containment Ward Beam from Bunny [DNT]"] = {
1270960,
},
["Entregar arma"] = {
1270962,
1270963,
1270964,
1270965,
},
["[DNT] Dragon Pillar Spawn"] = {
1270972,
},
["Q04A Collect Complete - Q04B Not Complete"] = {
1270973,
},
["Teleport and Kill Credit [DNT]"] = {
1270974,
1270988,
},
["Ajuar de fuego solar"] = {
1270977,
},
["Divergencia Crepuscular"] = {
1270980,
1270981,
1270982,
1270983,
},
["Osadía de fuego solar"] = {
1270985,
1285051,
},
["Marcarse a uno mismo para opciones de acciones de Q04A"] = {
1270989,
},
["Q04A Collect Complete - Q04B Complete or Ready to Turn In"] = {
1270991,
},
["¡A defender el frente!"] = {
1270994,
},
["Marcarse a uno mismo para opciones de acciones de Q04B"] = {
1270996,
},
["Q04B Collect Complete - Q04A Complete or Ready to Turn In"] = {
1270997,
},
["Q04B Collect Complete - Q04A Not Complete"] = {
1270999,
},
["Baliza Arcana"] = {
1271003,
},
["Golpes de hielo"] = {
1271004,
1271009,
},
["Crear concentrador de líneas Ley"] = {
1271005,
1271021,
},
["Relic 04 - Containment Ward Beam from Morta'ka Clone [DNT]"] = {
1271006,
},
["[DNT] Voidwalker Transform VFX"] = {
1271015,
},
["Buscar la liberación"] = {
1271016,
},
["[DNT] Player Immune"] = {
1271018,
},
["[DNT] Player Immune Ends"] = {
1271022,
},
["Añadir cofre fúngico"] = {
1271024,
},
["Añadir arca pródiga de explorador de profundidades"] = {
1271025,
},
["Añadir tabernáculo Crepuscular"] = {
1271026,
},
["Salir de forma de lacerante"] = {
1271027,
},
["Añadir letrero de tienda de alquimista de Midnight"] = {
1271028,
},
["Añadir letrero de tienda de herrero de Midnight"] = {
1271029,
},
["Añadir letrero de tienda de cocinero de Midnight"] = {
1271030,
},
["Añadir letrero de tienda de encantador de Midnight"] = {
1271031,
},
["Añadir letrero de tienda de ingeniero de Midnight"] = {
1271032,
},
["Añadir letrero de tienda de pescador de Midnight"] = {
1271033,
},
["Añadir letrero de tienda de herborista de Midnight"] = {
1271034,
},
["Añadir letrero de tienda de escriba de Midnight"] = {
1271035,
},
["Añadir letrero de tienda de joyero de Midnight"] = {
1271036,
},
["Añadir letrero de tienda de peletero de Midnight"] = {
1271037,
},
["Añadir botín de celador del núcleo"] = {
1271038,
},
["Añadir relicario envuelto en raíces"] = {
1271039,
},
["Cielo ligado al Vacío"] = {
1271041,
1271042,
1271043,
1271046,
1271052,
},
["Iniciar retraso de Hakkar"] = {
1271056,
},
["Iniciar a Hakkar"] = {
1271057,
1271058,
},
["AI Brain - Lightbloom - AIBehavior - Category: Rest (Hufton)"] = {
1271064,
},
["Netherstorm Endeavor [DNT]"] = {
1271068,
},
["Niffen Endeavor [DNT]"] = {
1271069,
},
["Sobrecarga divina"] = {
1271077,
},
["Colisión explosiva"] = {
1271079,
1271080,
1271083,
},
["Infusión del Vacío 1"] = {
1271082,
},
["Infusión del Vacío 2"] = {
1271085,
},
["¿Capturado?"] = {
1271086,
},
["Infusión del Vacío 3"] = {
1271087,
},
["Infusión del Vacío 4"] = {
1271088,
},
["[DNT] Catchable Fish - Invis Aura"] = {
1271089,
},
["Garras picadoras"] = {
1271099,
},
["Rugido debilitador"] = {
1271101,
},
["Acuerdo terráneo"] = {
1271104,
},
["Enfoque meditativo"] = {
1271105,
},
["[DNT] Quest Boss Kill Credit to Taplist"] = {
1271109,
},
["\"Déjamelo a mí\" de leyenda: Anulleus"] = {
1271114,
},
["Rugido minúsculo"] = {
1271121,
},
["Vid asfixiante"] = {
1271136,
},
["[DNT] Cancel Auras - Fish Caught"] = {
1271139,
},
["Haz ocular potenciado"] = {
1271144,
},
["Caperuza"] = {
1271154,
1271156,
1271407,
1281351,
1285013,
},
["Parche de zarzas"] = {
1271158,
1271159,
1271160,
1271161,
1271307,
1271309,
},
["Zancada de raíces"] = {
1271162,
1285427,
1321053,
},
["Oleada real"] = {
1271168,
},
["Aturdimiento del Vacío"] = {
1271169,
},
["Aparición ensombrecida"] = {
1271172,
1271202,
1271208,
},
["Aparición de furibundo imbuido de Vacío"] = {
1271184,
},
["Furibundo imbuido de Vacío"] = {
1271189,
},
["Favor del ascendiente de agua"] = {
1271192,
},
["Atiborramiento de Vacío"] = {
1271193,
1271194,
1271197,
},
["Sangre rejuvenecedora"] = {
1271198,
},
["[DNT] Chasing Kill Thief"] = {
1271203,
1271204,
},
["Hecho polvo"] = {
1271205,
},
["Cascada estelar"] = {
1271206,
},
["Chirrido aislante"] = {
1271209,
1271210,
},
["Cadena de Canto del Vacío eterna"] = {
1271211,
},
["[DNT] Create Hawkstrider"] = {
1271212,
},
["Añadir alfombra redonda Cenarion"] = {
1271214,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador galáctico"] = {
1271215,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador galáctico"] = {
1271216,
},
["Indumentaria: Armadura de druida de Gladiador galáctico"] = {
1271217,
},
["Indumentaria: Armadura de evocador de Gladiador galáctico"] = {
1271218,
},
["Indumentaria: Armadura de cazador de Gladiador galáctico"] = {
1271220,
},
["Añadir felpudo de piedra doméstica"] = {
1271224,
},
["Indumentaria: Armadura de mago de Gladiador galáctico"] = {
1271227,
},
["Indumentaria: Armadura de monje de Gladiador galáctico"] = {
1271230,
},
["Generador de energía averiado"] = {
1271231,
},
["Indumentaria: Armadura de paladín de Gladiador galáctico"] = {
1271232,
},
["Indumentaria: Armadura de sacerdote de Gladiador galáctico"] = {
1271235,
},
["Módulo de escudo averiado"] = {
1271237,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Indumentaria: Armadura de pícaro de Gladiador galáctico"] = {
1271239,
},
["Unidad de reparación averiada"] = {
1271240,
},
["Indumentaria: Armadura de chamán de Gladiador galáctico"] = {
1271241,
},
["Iniciar logro"] = {
1271242,
},
["Indumentaria: Armadura de brujo de Gladiador galáctico"] = {
1271243,
},
["Indumentaria: Armadura de guerrero de Gladiador galáctico"] = {
1271244,
},
["Arsenal: armas de Gladiador galáctico"] = {
1271245,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador galáctico de élite"] = {
1271246,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador galáctico de élite"] = {
1271247,
},
["Indumentaria: Armadura de druida de Gladiador galáctico de élite"] = {
1271248,
},
["Indumentaria: Armadura de evocador de Gladiador galáctico de élite"] = {
1271249,
},
["Indumentaria: Armadura de cazador de Gladiador galáctico de élite"] = {
1271250,
},
["Indumentaria: Armadura de mago de Gladiador galáctico de élite"] = {
1271251,
},
["Indumentaria: Armadura de monje de Gladiador galáctico de élite"] = {
1271252,
},
["Indumentaria: Armadura de paladín de Gladiador galáctico de élite"] = {
1271253,
},
["Indumentaria: Armadura de sacerdote de Gladiador galáctico de élite"] = {
1271254,
},
["Indumentaria: Armadura de pícaro de Gladiador galáctico de élite"] = {
1271255,
},
["[DNT] Remove Object Aura"] = {
1271906,
},
["Indumentaria: Armadura de chamán de Gladiador galáctico de élite"] = {
1271256,
},
["Indumentaria: Armadura de brujo de Gladiador galáctico de élite"] = {
1271257,
},
["Indumentaria: Armadura de guerrero de Gladiador galáctico de élite"] = {
1271258,
},
["Arsenal: armas de Gladiador galáctico de élite"] = {
1271259,
},
["Repulsión poderosa"] = {
1271260,
},
["Marejada de penumbra"] = {
1271261,
},
["[DNT] Teleport to Facing"] = {
1271263,
},
["Polimorfia rápida: oveja"] = {
1271265,
},
["Hacer una pregunta postergada"] = {
1271267,
},
["Añadir arca kaldorei ancestral"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Añadir letrero de tienda de minero de Midnight"] = {
1271270,
},
["Añadir letrero de tienda de desollador de Midnight"] = {
1271271,
},
["Añadir letrero de tienda de sastre de Midnight"] = {
1271272,
},
["Añadir caja fuerte Amani"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Añadir tabla de embutidos de Harandar"] = {
1271276,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike01.m2"] = {
1271278,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike02.m2"] = {
1271279,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd04.m2"] = {
1271281,
},
["Búsqueda hambrienta"] = {
1271283,
1291444,
1291458,
},
["Respuesta de sacerdote"] = {
1271284,
},
["Generic  Response"] = {
1271285,
},
["Respuesta de brujo y cazador de demonios"] = {
1271287,
},
["Reliquias de Atal'Aman"] = {
1271291,
},
["[DNT] Unlearn"] = {
1271292,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteEat (Hufton)"] = {
1271293,
},
["Respuesta de paladín"] = {
1271295,
},
["Respuesta de evocador"] = {
1271296,
},
["Brebaje ritual"] = {
1271298,
1271300,
1271302,
},
["Alistarse"] = {
1271304,
},
["Disfrutar de la luz de luna"] = {
1271305,
},
["Haz a portal 2"] = {
1271310,
},
["Beam to Portal 3 [DNT]"] = {
1271311,
},
["Beam to Portal 4 [DNT]"] = {
1271313,
},
["Don de Eternus: Protector"] = {
1271318,
},
["Baño de sangre primigenia"] = {
1271323,
1271326,
1271329,
1271331,
1271332,
1271340,
1271353,
1271359,
1271361,
1271362,
1271391,
1271397,
},
["Don de Eternus: Asesino"] = {
1271324,
},
["Don de Eternus: Salvador"] = {
1271325,
},
["[Do Not Translate ] Play Scene"] = {
1271333,
},
["Añadir huevo de fénix bendecido"] = {
1271354,
},
["Marca del Vacío"] = {
1271355,
},
["[DNT] Wood Witch Cosmetic Channel"] = {
1271367,
},
["Force Hover and Loc Facing [DNT]"] = {
1271369,
},
["Intercesión disponible"] = {
1271374,
},
["Obra maestra: baluarte"] = {
1271383,
},
["Resaltar Resurrección de batalla"] = {
1271390,
1271398,
1271400,
},
["[DNT] Dissolve Out Slow"] = {
1271392,
},
["[DNT] Channel: Arcane Beam to Target"] = {
1271401,
1286900,
},
["[DNT] Arcantina Key"] = {
1271405,
},
["Iniciar \"La aventura de Arator\""] = {
1271406,
},
["Martillo del Vacío"] = {
1271409,
},
["[DNT] Tutorial Quest Complete"] = {
1271415,
},
["Construyendo"] = {
1271420,
1272118,
1272129,
1272131,
1272135,
1285756,
1293012,
},
["Baliza abundante"] = {
1271425,
},
["Unlock Normal [DNT]"] = {
1271434,
},
["Obra maestra: arma"] = {
1271436,
},
["[DNT] Kneel"] = {
1271437,
},
["Unlock Hard [DNT]"] = {
1271440,
},
["Unlock Nightmare [DNT]"] = {
1271442,
},
["Tutorial Personal Phase [DNT]"] = {
1271444,
},
["Efecto visual de combate condicionado"] = {
1271448,
1271452,
1271462,
},
["Ahogar guardia"] = {
1271449,
1303809,
},
["Unlock [DNT]"] = {
1271453,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Nullifier"] = {
1271455,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Arcane Ranger"] = {
1271456,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min"] = {
1271459,
},
["[DNT] Alpha Only - Skip Abundance Tutorial"] = {
1271460,
},
["Hunt Table Controller [DNT]"] = {
1271464,
},
["Reflejo radiante"] = {
1271466,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min"] = {
1271467,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Last Hider [AWARD]"] = {
1271472,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Drop Found Without Tagged"] = {
1271473,
},
["[DNT] 12.0.5 Event - Prop Hunt - Achievements - Hider - One 1 minute without being tagged [AWARD]"] = {
1271475,
},
["12.0.5 Event - Prop Hunt - Achievements - Vendor - Buy Everything"] = {
1271476,
},
["Void Fog [DNT]"] = {
1271480,
},
["Añadir mapa de planes de batalla Cicatriz del Terror"] = {
1271486,
},
["Añadir almohada haranir firme"] = {
1271488,
},
["Añadir almohada de cuero haranir acolchada"] = {
1271489,
},
["Añadir manta haranir cálida"] = {
1271490,
},
["Añadir fallampiñón iridiscente siniestro"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Añadir tarro de almacenamiento sin'dorei"] = {
1271493,
},
["Añadir taburete de bloque de madera"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Añadir asador de buzo profundo"] = {
1271496,
},
["Añadir hamaca de bosque de Zul'Aman"] = {
1271497,
},
["Añadir barricada marcada por el Vacío galáctica"] = {
1271498,
},
["Añadir estante de Zul'Aman de tres niveles"] = {
1271499,
},
["Añadir marco de trofeo Amani"] = {
1271500,
},
["Añadir trofeo animal de pared Amani"] = {
1271501,
},
["Añadir reposaarmas de Zul'Aman"] = {
1271502,
},
["Añadir forja cubierta de musgo"] = {
1271503,
},
["Añadir llamada de On'ohia"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Añadir flecha silbadora haranir"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Añadir poste de vigilia dorado"] = {
1271509,
},
["Añadir farol de llama santificada"] = {
1271510,
},
["Exposición del núcleo"] = {
1271511,
},
["Añadir montículo de musgo de flor de Luz"] = {
1271512,
},
["Añadir comedero para pájaros rutaani"] = {
1271515,
},
["Añadir bañera para pájaros rutaani"] = {
1271516,
},
["Añadir pedestal para pájaros rutaani"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Añadir tótem ritual Amani"] = {
1271519,
},
["Tiránica"] = {
1271524,
},
["Argucia de Xal'atath"] = {
1271525,
},
["TEST - Underwater Walking"] = {
1271536,
},
["Quemar incienso"] = {
1271538,
1271548,
},
["Resaltar Intelecto Arcano"] = {
1271907,
},
["AI Brain - TwilightsBlade - Spell Visual: ChannelCastOmniUp (Hufton)"] = {
1271539,
},
["Despedazamiento potenciado"] = {
1271540,
},
["Medidor de respiración - 5%"] = {
1271541,
1271542,
1271544,
},
["Incienso de resguardo"] = {
1271545,
},
["[DNT] 12.0 Dungeon - Voidscar Arena - Sound Squisher"] = {
1271546,
},
["Halcón saeta vil"] = {
1271549,
},
["20 Energy on Melee Hit [DNT]"] = {
1271550,
1271551,
},
["Añadir techo de caseta de colega canino de Durotar"] = {
1271555,
},
["Añadir techo de caseta de colega canino de Canción Eterna"] = {
1271556,
},
["Activar misión"] = {
1271557,
1271597,
1271708,
},
["Añadir techo de caseta de colega canino de Cañada Umbría"] = {
1271558,
},
["Añadir cofre de hielo portátil recio"] = {
1271559,
},
["Añadir botella alta de líquido misterioso con corcho"] = {
1271560,
},
["Añadir botella pequeña de líquido misterioso con corcho"] = {
1271561,
},
["Añadir regalo de Gilneas conservado"] = {
1271562,
},
["Añadir jaula dorada de pájaro azul"] = {
1271563,
},
["Añadir juego de aro y tablero"] = {
1271564,
},
["[DNT]Void Armor"] = {
1271568,
},
["[DNT] Vendors Visited - 04a"] = {
1271570,
},
["[DNT] Vendors Visited - 04b"] = {
1271571,
},
["[DNT] Vendors Visited - 04c"] = {
1271576,
},
["Golpes desestabilizadores"] = {
1271577,
1271579,
1284963,
},
["[DNT] Vendors Visited - Cover"] = {
1271578,
},
["Cadáver confundido por el Vacío"] = {
1271583,
},
["[DNT] Ancient Tablet"] = {
1271584,
},
["[DNT] Vendor - Horde - Cover"] = {
1271588,
},
["[DNT] Vendor - Alliance - Cover"] = {
1271592,
},
["[DNT] Abandoned Telecope"] = {
1271596,
},
["[DNT]Just for Make Timeline good"] = {
1271598,
},
["[DNT] Ansurek Defeat Scene"] = {
1271599,
},
["Despellejar con cuchillo"] = {
1271610,
},
["[DNT]Void"] = {
1271616,
1271627,
1271628,
1271629,
1271630,
1271631,
1271634,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable (Hufton)"] = {
1271621,
},
["[DNT] Tainted Page"] = {
1271622,
},
["[DNT] Shadowgraft Harness"] = {
1271625,
},
["AI Brain - Generic - NPCs Interact: Sparring (Hufton)"] = {
1271626,
},
["Aparador perdido en fase"] = {
1271633,
},
["Garra gemela"] = {
1271635,
1271636,
1271657,
},
["Sombra del Vacío"] = {
1271650,
1271653,
1271658,
},
["[DNT] Ribbon, Medium"] = {
1271651,
},
["Frenado de despedida"] = {
1271661,
1271662,
1271671,
1271692,
},
["Furia de la estrella"] = {
1271663,
},
["Marcar Decimus de campaña"] = {
1271669,
1271752,
},
["Modo guerra marcado"] = {
1271673,
1271675,
},
["Bomba de sombra"] = {
1271678,
1271679,
1271690,
1282138,
},
["Seta roja sinconcierto"] = {
1271680,
1287298,
},
["Hambre desdichada"] = {
1271681,
},
["¡A volar!"] = {
1271682,
},
["Desgastado por la nieve"] = {
1271683,
},
["Calmar halcón zancudo"] = {
1271685,
},
["Drenar vida potenciado"] = {
1271689,
},
["Alma reforzada"] = {
1271694,
},
["Vermis de maná desvinculada"] = {
1271698,
},
["Cosmetic - Talk Set, Upper [DNT]"] = {
1271700,
1271701,
},
["12.0.5 Event - Prop Hunt - ADMIN"] = {
1271706,
},
["Descifrar runas"] = {
1271713,
1271714,
},
["Añadir mesa de comedor Amani"] = {
1271716,
},
["Añadir blandón colgante Amani"] = {
1271717,
},
["Añadir antorcha de caminante Amani"] = {
1271718,
},
["Añadir altar de ritual Amani"] = {
1271719,
},
["Añadir quemador de incienso Amani"] = {
1271720,
},
["Añadir tambor de guerra de los Amani"] = {
1271721,
},
["Añadir rostro de piedra Amani colosal"] = {
1271722,
},
["Añadir blandón de luz del Vacío"] = {
1271723,
},
["Añadir muñeco de entrenamiento del Vacío Cósmico"] = {
1271724,
},
["Babas entrópicas"] = {
1271725,
},
["Añadir consola de control domanaar"] = {
1271726,
},
["Añadir cristal de invocación del Vacío Cósmico"] = {
1271727,
},
["Añadir barrica cósmica"] = {
1271728,
},
["Añadir cajón del Vacío Cósmico"] = {
1271730,
},
["Añadir alijo del Vacío Cósmico"] = {
1271731,
},
["Añadir orbe gravitacional del Vacío Cósmico"] = {
1271732,
},
["Añadir orbe del Vacío Cósmico"] = {
1271733,
},
["Añadir orbe de comandante galáctico"] = {
1271734,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Runa de anclaje"] = {
1271737,
},
["Descarga de angustia"] = {
1271741,
},
["Rajada torbellino"] = {
1271744,
},
["Devorar agonía"] = {
1271745,
1271746,
},
["Lluvia entrópica"] = {
1271747,
1271750,
1271751,
1271756,
1281952,
1281955,
1281957,
},
["diver test"] = {
1271772,
},
["Llevar cuenco con cangrejo"] = {
1271776,
1271780,
},
["Cielos de Pa'ku"] = {
1271778,
},
["[DNT] Port to Dornogal"] = {
1271779,
},
["Añadir calesa lacada de Kun-Lai"] = {
1271782,
},
["Añadir ídolo tallado de Akil'zon, loa de la victoria"] = {
1271784,
},
["Añadir estandarte cósmico ornamental"] = {
1271785,
},
["Añadir bañera élfica elegante"] = {
1271786,
},
["Añadir bañera élfica elegante vacía"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Añublo del agotamiento"] = {
1271800,
1272126,
1272127,
},
["Play RTC: CH 5 Q04 Zul'jarra Is Healed (LQM)"] = {
1271801,
},
["Añublo de las lenguas"] = {
1271802,
1272122,
1272123,
},
["Reptador enloquecido por el Vacío"] = {
1271804,
},
["[DNT] Break Stun"] = {
1271805,
},
["Añadir biombo pandaren dorado"] = {
1271810,
},
["[DNT] Phase-Lost Furniture Pickup Ping"] = {
1271811,
},
["[DNT] Housing - Tutorial - 05 - Accept"] = {
1271812,
},
["[DNT] Housing - Tutorial - 05 - Complete"] = {
1271813,
},
["AI Brain - Generic - NPCs Interact: Sparring TEST (Hufton)"] = {
1271815,
},
["Alto del Asesino"] = {
1271821,
1271822,
},
["Set Partner Var TEST (Hufton)"] = {
1271837,
},
["Heridas exacerbadas"] = {
1271839,
},
["Razeshi C."] = {
1271843,
},
["Espora de hogar de micomante"] = {
1271852,
1286908,
1286909,
1286989,
1286990,
1286991,
1286993,
1299014,
},
["AI Brain - Generic - NPCs Interact - Sparring: One-handed (Hufton)"] = {
1271869,
},
["[DNT] Generic Smoke Screen Aura"] = {
1271872,
},
["[DNT] Port to Silvermoon"] = {
1271884,
},
["Necromancy - Transform Invisible, Uninteractable on Periodic Trigger (JBO)"] = {
1271885,
1287867,
},
["[DNT] Skip Last Housing Tutorial"] = {
1271886,
1282156,
},
["[DNT] [UNUSED]"] = {
1271888,
},
["[DNT] Teleport to Sunken Temple"] = {
1271889,
},
["[DNT] Bench Delay 3 seconds"] = {
1271890,
},
["[DNT] Phase-Lost Furniture Drop-off Ping"] = {
1271899,
},
["Añadir Visor Zapmaster 3000"] = {
1271900,
},
["[DNT] Wrong Object Warning"] = {
1271902,
},
["Resaltar Furia del cielo"] = {
1271904,
},
["[DNT] Housing - Tutorials - Push Back to Adventure"] = {
1271905,
},
["Resaltar Grito de batalla"] = {
1271909,
},
["Resaltar Marca de lo Salvaje"] = {
1271910,
},
["Resaltar Palabra de poder: entereza"] = {
1271911,
},
["Resaltar Bendición del bronce"] = {
1271912,
},
["Cleanup After Cutscene SFO [DNT]"] = {
1271916,
},
["Toque santificado"] = {
1271918,
1271945,
},
["[DNT] Turn-in Trigger: Cradenza"] = {
1271922,
},
["New Warrior Talent [NYI]"] = {
1271924,
},
["Vendaje de batalla"] = {
1271926,
},
["Añadir felpudo naturalmente elegante"] = {
1271935,
},
["Añadir jarrón con flores adornado sencillo"] = {
1271936,
},
["Lanzajabalinas"] = {
1271948,
1277104,
1277108,
},
["Escudo de sacrificio"] = {
1271958,
1273829,
},
["Iniciar posición"] = {
1271965,
},
["Esputo de yema"] = {
1271966,
1271968,
1271969,
},
["Victoria por dominación"] = {
1271970,
1271973,
},
["Dominating Victory [DNT]"] = {
1271971,
},
["[DNT] Visibility"] = {
1271977,
1271979,
},
["Invocar vendedor de las profundidades"] = {
1271978,
1271983,
1271984,
},
["Salto del campeón"] = {
1271985,
},
["Proyección ren'dorei"] = {
1271986,
},
["Voldy"] = {
1271988,
},
["Salir del Alto del Asesino - Diálogo de desactivación del modo guerra"] = {
1271989,
1278112,
},
["Almohada perdida en fase"] = {
1271991,
},
["Bandeja de queso perdida en fase"] = {
1271992,
},
["Flamenco decorativo perdido en fase"] = {
1271993,
},
["Silla hecha a mano perdida en fase"] = {
1271994,
},
["Olla perdida en fase"] = {
1271995,
},
["Candelabro perdido en fase"] = {
1271996,
},
["Diarios perdidos en fase"] = {
1271997,
},
["Marido perdido en fase"] = {
1271998,
},
["[DNT] Turn-in Trigger: Pillow"] = {
1271999,
},
["Tejiendo objetos desvinculados"] = {
1272000,
},
["[DNT] Found Object Advert: Credenza"] = {
1272002,
},
["[DNT] Found Object Advert: Pillow"] = {
1272019,
},
["[DNT] Turn-in Trigger: Cheese Platter"] = {
1272022,
},
["[DNT] Turn-in Trigger: Lawn Flamingo"] = {
1272023,
},
["[DNT] Turn-in Trigger: Chair"] = {
1272024,
},
["[DNT] Turn-in Trigger: Cookpot"] = {
1272025,
},
["[DNT] Turn-in Trigger: Candelabra"] = {
1272026,
},
["[DNT] Turn-in Trigger: Books"] = {
1272027,
},
["[DNT] Turn-in Trigger: Husband"] = {
1272028,
},
["[DNT] Found Object Advert: Cheese Platter"] = {
1272029,
},
["[DNT] Found Object Advert: Lawn Flamingo"] = {
1272030,
},
["[DNT] Found Object Advert: Chair"] = {
1272031,
},
["[DNT] Found Object Advert: Cookpot"] = {
1272032,
},
["[DNT] Found Object Advert: Candelabra"] = {
1272033,
},
["[DNT] Found Object Advert: Books"] = {
1272034,
},
["[DNT] Found Object Advert: Husband"] = {
1272035,
},
["Fontanería de los etéreos"] = {
1272036,
},
["Tecnología de los etéreos"] = {
1272037,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Añadir buzón de Tótem del Trueno"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Añadir tapiz Amani tejecielo"] = {
1272042,
},
["Añadir tapiz Amani verdevid"] = {
1272043,
},
["Añadir tapiz Amani pieltierra"] = {
1272044,
},
["Añadir antorcha de los elfos del Vacío"] = {
1272045,
},
["Añadir hoguera del Vacío Cósmico"] = {
1272046,
},
["Añadir tapiz Amani azul"] = {
1272047,
},
["Añadir tapiz Amani verde"] = {
1272048,
},
["Añadir tapiz Amani marrón"] = {
1272049,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Tendril_Top_B01.m2"] = {
1272050,
},
["Collect [DNT] [AUTOGEN] 12VDL_Main_Plant_JellyPod_B02.m2"] = {
1272051,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_GlowShrub_A03.m2"] = {
1272052,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_VoidFingers_B01.m2"] = {
1272053,
},
["Añadir celda de detención ligada al Vacío"] = {
1272054,
},
["Añadir fauces del Vacío caóticas"] = {
1272055,
},
["Añadir cajón de almacenamiento domanaar abierto"] = {
1272056,
},
["Añadir cajón de almacenamiento domanaar con franjas"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Añadir cristal del tormento de imperador"] = {
1272060,
},
["Añadir huevo de tritesta voltaico"] = {
1272061,
},
["Añadir motor ritual de la Hueste de la Devoración"] = {
1272063,
},
["Hoja de traidor"] = {
1272065,
1272080,
1273800,
},
["12.0 Z3 - Legends - Relic 07 - Course Client Scene - Delayed Boss Whisper to Mount Up [DNT]"] = {
1272070,
},
["Añadir barricada de los elfos del Vacío recia"] = {
1272087,
},
["Añadir barril de los elfos del Vacío"] = {
1272088,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Base01.m2"] = {
1272089,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Bomb01.m2"] = {
1272090,
},
["Crisol de energías erráticas"] = {
1272091,
},
["Pellejo de guardián"] = {
1272094,
1272097,
},
["Escabechina"] = {
1272099,
},
["Velocidad atronadora"] = {
1272101,
},
["[DNT] Twilight Cultist Garb"] = {
1272103,
},
["Disfraz astuto"] = {
1272108,
1273896,
},
["Engañado"] = {
1272110,
},
["[DNT] Scale for Void Assaults"] = {
1272111,
},
["Curse Surge 05 - Scenario Aura"] = {
1272121,
},
["Daga entumecedora"] = {
1272125,
},
["Brebaje paralizante"] = {
1272132,
1272142,
1272146,
},
["Play RTC: CH 5 Q07 Epilogue (LQM)"] = {
1272134,
},
["[DNT] Remove Item - Complete"] = {
1272144,
},
["[DNT] Cancel Aura - Complete"] = {
1272145,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Copy Prop"] = {
1272147,
},
["Bendición de velocidad"] = {
1272148,
1279743,
1279747,
1279752,
},
["Fabricación de filos"] = {
1272153,
},
["Apagar vela"] = {
1272157,
},
["Faltriquera de marga de luz del Vacío de explorador de profundidades"] = {
1272164,
},
["Prole de alascuas"] = {
1272165,
},
["Energía universal"] = {
1272175,
},
["Añadir banco de pizarra Amani"] = {
1272177,
},
["Bandera de la victoria galáctica"] = {
1272178,
},
["Pulso excentromágico - Sin comprar"] = {
1272179,
},
["Hacer señuelo - Sin comprar"] = {
1272180,
},
["Encantar señuelo - Sin comprar"] = {
1272181,
},
["Añadir expositor de armas de los elfos del Vacío"] = {
1272186,
},
["Añadir baúl de los elfos del Vacío recio abierto"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Añadir bolsa de viajero cósmico"] = {
1272191,
},
["Añadir tienda con agujas ren'dorei"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Disfraz parcial de cultor Crepuscular"] = {
1272225,
1272226,
},
["Finalizando disfraz"] = {
1272227,
},
["Cogiendo una capucha"] = {
1272228,
},
["[dnt] Q03 - salt ai cast trigger"] = {
1272589,
},
["[DNT] Remove From Untethered Space (Targeted)"] = {
1272249,
},
["[DNT] Remove House Hunting Time Out Auras"] = {
1272251,
},
["[DNT] One Time Gift of Gold"] = {
1272256,
},
["Infusión abrasadora"] = {
1272260,
},
["[DNT] Clear Auras - Complete"] = {
1272264,
},
["Garras mutiladoras"] = {
1272265,
},
["Sujetando a Perrón"] = {
1272267,
1280563,
},
["Desangustiar"] = {
1272269,
1272270,
1272272,
1272297,
},
["PH: Prop Hunt - Battlefield - 20 players (4v4)"] = {
1272276,
},
["[DNT] Spawn Stolen Red Present - Tutorial Version"] = {
1272278,
},
["Devolviendo a Perrón"] = {
1272279,
},
["[DNT] Bonfire Used"] = {
1272281,
},
["[DNT] Present - Player Returning - Tutorial Interact"] = {
1272282,
},
["[DNT] Present - Present Stealer - Visual - Tutorial"] = {
1272286,
},
["[DNT] Present - Shader - Tutorial"] = {
1272288,
},
["(DNT) Dungeons"] = {
1272292,
},
["(DNT) Raid"] = {
1272293,
},
["(DNT) World Boss"] = {
1272294,
},
["Escudo bendecido por la Luz"] = {
1272298,
},
["Materializando"] = {
1272301,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 01 Jump Charge Dest Extended [DNT]"] = {
1272302,
},
["[DNT] Titanic Failsafe Scene"] = {
1272304,
},
["Ritual cósmico"] = {
1272307,
},
["Conservación de la energía"] = {
1272308,
},
["[DNT] Local Vehicle - Carrying on Back (Cradenza)"] = {
1272309,
},
["Flotación necrótica"] = {
1272314,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 02 Splash Visual [DNT]"] = {
1272316,
},
["Nigromancia Crepuscular"] = {
1272319,
},
["Arrebato enfocado"] = {
1272320,
},
["AI Brain - Generic - Spell Visual: Sleep, 2 min"] = {
1272323,
},
["Espuma primordial"] = {
1272325,
1272344,
1280096,
},
["Potencial materializado"] = {
1272326,
},
["Voto roto"] = {
1272327,
1272338,
1272355,
1272365,
1272382,
1272430,
1272431,
1272434,
1272779,
1272789,
},
["test (hufton)"] = {
1272330,
},
["Vórtice estelar"] = {
1272337,
1272450,
1272603,
1275778,
1275780,
1279703,
1279706,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min | Timer - 02:02"] = {
1272341,
},
["Poison Missile - Cosmetic"] = {
1272345,
1273400,
},
["[DNT] Cancel Convo and SAW In Progress Aura"] = {
1272348,
1272360,
},
["Bendición de celo"] = {
1272350,
1272353,
1272388,
},
["Bendición de Ori'kassi"] = {
1272351,
},
["Palabras sabias"] = {
1272352,
},
["Añadir habitación cuadrada grande"] = {
1272357,
},
["Perspicacia de profeta"] = {
1272359,
},
["[DNT] Run \"Time to Go Home\" after delay"] = {
1272361,
},
["[DNT] Time to Go Home"] = {
1272362,
},
["Visión ambulante"] = {
1272363,
},
["Enfoque ciego"] = {
1272364,
},
["Añadir puerta de la cloaca de Dalaran"] = {
1272373,
},
["Añadir alfombra enrollada de escarabajo"] = {
1272374,
},
["Añadir estandarte anillado de aspirante"] = {
1272375,
},
["Poderío celestial"] = {
1272376,
},
["Añadir estante de muro de Valdrakken"] = {
1272377,
},
["Espíritu fervoroso"] = {
1272380,
1272423,
1272425,
1276243,
1276476,
1276713,
1276719,
},
["Distorsión estelar"] = {
1272384,
1272458,
1279704,
1279705,
},
["Curse Surge 04 - Scenario Aura"] = {
1272385,
},
["Añadir mrgluche adorable turquesa"] = {
1272391,
},
["Añadir mrgluche adorable marrón"] = {
1272392,
},
["Añadir mrgluche adorable de lino"] = {
1272393,
},
["Añadir mrgluche adorable sanguino"] = {
1272394,
},
["Añadir mrgluche adorable azul chicle"] = {
1272396,
},
["Añadir mrgluche adorable violeta"] = {
1272397,
},
["Añadir mrgluche adorable verde oliva"] = {
1272398,
},
["Añadir mrgluche adorable ciruela"] = {
1272399,
},
["Añadir mrgluche adorable mandarina"] = {
1272400,
},
["Añadir mrgluche adorable zafiro"] = {
1272401,
},
["Añadir mrgluche adorable trébol"] = {
1272402,
},
["Añadir mrgluche adorable melocotón"] = {
1272403,
},
["Añadir ventana de jardín exuberante"] = {
1272404,
},
["Tridente electrizante"] = {
1272408,
1280255,
1280256,
1280257,
1280263,
1280285,
},
["Consagrado al Vacío"] = {
1272410,
},
["[DNT] Local Vehicle - Carrying on Back (Husband)"] = {
1272414,
},
["Espiral de fuego solar"] = {
1272415,
},
["Contemplar el abismo"] = {
1272416,
},
["Avatar de reprensión"] = {
1272426,
},
["Avatar de cólera"] = {
1272427,
},
["Avatar de protección"] = {
1272428,
},
["Trozos de mena"] = {
1272429,
1272433,
1275965,
1275967,
},
["Hojas forjadas con almas"] = {
1272432,
},
["Preparando sales"] = {
1272438,
1273026,
},
["[DNT] Kill Credit: Helped Retrieve Objects"] = {
1272442,
},
["Enraizarse e invisibilidad (permanente)"] = {
1272445,
},
["Transferencia de chi"] = {
1272452,
1272454,
},
["Instinto volátil"] = {
1272453,
1272462,
},
["Loriga de ultradón"] = {
1272460,
},
["Señal de paquete interdimensional"] = {
1272463,
},
["Fuerza extra"] = {
1272464,
},
["Espíritu de la ensalmadora"] = {
1272471,
},
["Avatar sagrado"] = {
1272478,
1272489,
},
["Campanazo cósmico"] = {
1272479,
},
["Campana cósmica"] = {
1272482,
},
["Añadir vial sin'dorei vidriado"] = {
1272499,
},
["Añadir antorcha del Consejo de la Sombra"] = {
1272500,
},
["Añadir engranaje polivalente de tamaño ajustable"] = {
1272501,
},
["Añadir artilugio de defensa doméstica"] = {
1272502,
},
["Añadir bolsa de alga estranguladora"] = {
1272504,
},
["Añadir aplique de sol de Dalaran"] = {
1272505,
},
["Añadir alegre pared de trenes de Jugarreta"] = {
1272506,
},
["Añadir silla de montar de repuesto gilneana"] = {
1272507,
},
["Añadir estandarte del Corazón del Bosque"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Añadir cuna de llamas de Zul'Aman"] = {
1272511,
},
["Añadir blandón de tumba embrujada"] = {
1272512,
},
["Añadir maleficio de resguardo Amani"] = {
1272513,
},
["Añadir canoa de pesca Amani"] = {
1272514,
},
["Añadir remo Amani desgastado"] = {
1272515,
},
["Añadir saco de dormir de los elfos del Vacío"] = {
1272516,
},
["Añadir expositor de bibelots auspicioso"] = {
1272517,
},
["Añadir mesa de maestro calígrafo auspiciosa"] = {
1272518,
},
["Añadir árbol de la fortuna auspicioso"] = {
1272519,
},
["Añadir linterna de carpa dorada auspiciosa"] = {
1272520,
},
["Añadir león imperial auspicioso"] = {
1272521,
},
["Flema de criatura"] = {
1272527,
1273159,
},
["Spawn Orb [DNT]"] = {
1272537,
},
["Estante de muro de Valdrakken"] = {
1272572,
},
["[DNT] Destroy Summoning Pylon Cosmetic"] = {
1272573,
},
["[DNT] Ping Reinforcements"] = {
1272574,
},
["Estandarte del Corazón del Bosque"] = {
1272575,
},
["Brannvisión 3000"] = {
1272576,
},
["Estandarte anillado de aspirante"] = {
1272578,
},
["Velo umbrío"] = {
1272579,
},
["Silla de montar de repuesto gilneana"] = {
1272580,
},
["Alfombra enrollada de escarabajo"] = {
1272588,
},
["Tormentas de adivinación"] = {
1272590,
1272592,
1280911,
1280912,
},
["Liberar alimañas"] = {
1272598,
},
["Fervor Sagrado"] = {
1272609,
1272666,
},
["[DNT] Gossip Cooldown Aura"] = {
1272610,
},
["[dnt] 12.0 Z1 - Q03 - Extra Action Button Aura (DAS)"] = {
1272612,
},
["Aplique de sol de Dalaran"] = {
1272614,
},
["Borrar atuendo de transfiguración"] = {
1272615,
1283375,
},
["Canalizar angustia"] = {
1272616,
},
["Empujar volador"] = {
1272650,
1291123,
},
["Miasma de falla"] = {
1272653,
},
["[DNT] Detect Invis - Quest Zone-Specific 1"] = {
1272661,
},
["Puerta de la cloaca de Dalaran"] = {
1272662,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Full Round [MARKER]"] = {
1272663,
},
["Alegre pared de trenes de Jugarreta"] = {
1272676,
},
["Arma de viento"] = {
1272678,
},
["Atracción acuática"] = {
1272679,
},
["Mazmorra: Aguja Brisaveloz"] = {
1272680,
},
["Impacto de ampollino"] = {
1272683,
},
["Agilidad marcial"] = {
1272685,
},
["Artilugio de defensa doméstica"] = {
1272688,
},
["Desgarro sajador"] = {
1272689,
1272726,
},
["Agitador de angustia de Astalor"] = {
1272690,
1272693,
1272720,
},
["Visión umbría"] = {
1272691,
},
["[DNT] Umbral Sight - Distract"] = {
1272692,
},
["Pisotón cénit"] = {
1272694,
1272696,
1291484,
},
["FX Testing - Enchant Visual [DNT]"] = {
1272695,
},
["Angustia perturbada"] = {
1272698,
},
["Espíritu de la vindicativa"] = {
1272699,
},
["Espíritu de la defensora"] = {
1272700,
},
["[DNT] Misplaced Unit Despawn Timer (30 sec)"] = {
1272706,
},
["Engranaje polivalente de tamaño ajustable"] = {
1272707,
},
["Channel: Shadow Necromancy Ball (With Pool) [DNT]"] = {
1272709,
},
["Vial sin'dorei vidriado"] = {
1272712,
},
["Channel: Void Necro Hands [DNT]"] = {
1272714,
},
["Bolsa de alga estranguladora"] = {
1272715,
},
["Revelar enemigos invisibles"] = {
1272717,
},
["Mazmorra: Frontal de la Muerte"] = {
1272718,
},
["Teach Taxi Nodes - Founders Point - (POC)"] = {
1272721,
1272943,
1272944,
},
["Antorcha del Consejo de la Sombra"] = {
1272723,
},
["Teach Taxi Nodes - Razorwind Shores - (POC)"] = {
1272724,
},
["Mazmorra: Bancal del Magister"] = {
1272725,
},
["Mazmorra: Cavernas de Maisara"] = {
1272727,
},
["Teach Taxi Nodes - Both Neighborhoods - (POC)"] = {
1272728,
},
["Mazmorra: Guarida de Nalorakk"] = {
1272730,
},
["Mazmorra: Valle Cegador"] = {
1272731,
},
["[DNT] Launch Threshold Breadcrumb"] = {
1272732,
},
["[DNT] To Launch or Not to Launch Breadcrumb"] = {
1272733,
},
["Mazmorra: Arena Lacravacua"] = {
1272734,
},
["Mazmorra: Punto de Nexo: Xenas"] = {
1272735,
},
["Aura de corrección de hogares"] = {
1272741,
},
["Engendrando"] = {
1272745,
},
["<DNT> Quest Credit"] = {
1272751,
1272752,
1272835,
1272839,
},
["(DNT) Battlegrounds"] = {
1272757,
},
["[DNT] On Your Plot"] = {
1272762,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min | Timer - 01:30"] = {
1272764,
},
["Wall 4 Trigger"] = {
1272768,
},
["Golpes singulares"] = {
1272770,
},
["Wall 1 Trigger"] = {
1272774,
},
["Buscadores crepusculares"] = {
1272775,
},
["Fundamentos de invocación"] = {
1272780,
1273875,
},
["Colmillo del tigre"] = {
1272781,
},
["Ascensión venenosa"] = {
1272782,
1272784,
},
["[DNT] AoE Un-Phase"] = {
1272783,
},
["Pruebas del cazador de florafauna"] = {
1272785,
},
["[dnt] Anguish Channeling / Precast"] = {
1272786,
},
["[DNT] Talking Head: ZA Scenario C1 S3"] = {
1272788,
},
["Cosecha de aura"] = {
1272792,
},
["[dnt] 12.0 Z1 - Prey Linear - Q03 - Periodic Anguish at Paladin"] = {
1272797,
},
["[DNT] Talking Head: ZA Scenario C2 S2"] = {
1272798,
},
["[DNT] Talking Head: ZA Scenario C3 S4"] = {
1272799,
},
["[dnt] Q03 Periodic Anguish Missiles Aura"] = {
1272802,
},
["Añadir brebaje de alquimista de los arakkoa"] = {
1272805,
},
["Añadir botella de alquimista de los arakkoa"] = {
1272806,
},
["[DNT] Talking Head: ZA Scenario C4 S2"] = {
1272807,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["+1000 p. de aura"] = {
1272811,
},
["Consumo mejorado"] = {
1272817,
},
["Arañazo infeccioso"] = {
1272824,
},
["Espíritu chamuscado"] = {
1272832,
},
["+10 000 p. de aura"] = {
1272833,
},
["Aura máxima"] = {
1272834,
},
["-10 000 p. de aura"] = {
1272841,
},
["Filo umbrío"] = {
1272842,
},
["Legado de los haranir"] = {
1272845,
},
["Ira enloquecida por Aln"] = {
1272846,
},
["Curso avanzado de invocación"] = {
1272848,
1273856,
},
["Ventaja del aguerrido"] = {
1272849,
1272850,
},
["Normal Prey Kill Cleanup [DNT]"] = {
1272851,
},
["Parpadita"] = {
1272852,
},
["Grifo de los Crestavía"] = {
1272853,
},
["[dnt] Channel: Anguish Beam to Target"] = {
1272860,
},
["[DNT] Holding Arm Bone"] = {
1272865,
},
["Aura de Luz"] = {
1272867,
},
["Añadir mesa subterránea decorada"] = {
1272869,
},
["Añadir puesto de trueque de Loamm"] = {
1272870,
},
["Añadir cuenco de Loamm de cerámica"] = {
1272871,
},
["Añadir velas de Zaralek"] = {
1272872,
},
["Añadir arco de Loamm"] = {
1272873,
},
["Añadir tarro de los Niffen viscoso"] = {
1272874,
},
["Añadir carro caracol de Zaralek"] = {
1272875,
},
["Añadir incienso de olor fuerte"] = {
1272876,
},
["Añadir mesa subterránea poco decorada"] = {
1272877,
},
["Añadir olla en carretilla de Loamm"] = {
1272878,
},
["Añadir cubo de maestro fogonero"] = {
1272879,
},
["[DNT] Destroy Summoning Pylon - Ping Bunny"] = {
1272898,
},
["[DNT] Niffen Loamm Wheelpot"] = {
1272901,
},
["Engaño ilusorio"] = {
1272903,
1272933,
1272935,
1272972,
1273098,
},
["[dnt] Dispel Magic Visuals"] = {
1272938,
},
["Flor Ley telúrica"] = {
1272939,
1272942,
},
["[DNT] Niffen Loamm Wheelpot - Giant"] = {
1272940,
},
["[dnt] Summon Coalesced Anguish"] = {
1272945,
},
["Ojo de Antenorian"] = {
1272946,
1272948,
1273005,
1273121,
},
["Determinación de acechapeces"] = {
1272951,
},
["[DNT] Approach Ping"] = {
1272952,
},
["[DNT] Offering Ping"] = {
1272953,
},
["[DNT] Coalesced Anguish summon missile"] = {
1272956,
1305722,
1305726,
1306751,
},
["Elfo del Vacío cazador de demonios"] = {
1272958,
},
["Curse Surge 02 - Scenario Aura"] = {
1272961,
},
["Fase dos"] = {
1272966,
1280127,
},
["[DNT] Void Power - Update Stacks"] = {
1272969,
},
["Tentáculos cósmicos"] = {
1272971,
},
["[DNT] Title"] = {
1272974,
1273016,
1273018,
1277737,
1277740,
},
["[DNT] Combat Phase Aura"] = {
1272983,
},
["El Pasaje Oscuro - Busto parlante de Thalyssra - Paso 2"] = {
1272985,
},
["El Pasaje Oscuro - Busto parlante de Thalyssra - Paso 3"] = {
1272986,
},
["El Pasaje Oscuro - Busto parlante de Thalyssra - Paso 4"] = {
1272987,
},
["Asesino preciso"] = {
1272989,
},
["12.0.0 [BEH] Holy Bolt Volley - IGC"] = {
1272992,
},
["Membrana mucosa fresca"] = {
1272996,
},
["Provisiones de la Tormenta del Vacío"] = {
1272997,
},
["Esenciales del contenido de nivel máximo"] = {
1272998,
},
["Añadir habitación circular vespertina"] = {
1273003,
1276735,
},
["Impacto de tromba ponzoñosa"] = {
1273014,
},
["Quietus celeris"] = {
1273017,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Full Win None Tagged [MARKER]"] = {
1273022,
},
["[dnt] Q06 - salt ai cast trigger"] = {
1273025,
},
["[DNT] Bones Cosmetic Aura"] = {
1273029,
},
["Chillido desgarrador"] = {
1273034,
},
["Bajas colaterales"] = {
1273035,
},
["Lanzar calavera"] = {
1273036,
1291574,
},
["Lanzar otro brazo"] = {
1273037,
1291601,
},
["Aliado de la naturaleza"] = {
1273043,
1273065,
1273126,
1273144,
1273145,
1276720,
1281527,
1282474,
},
["Añadir juego de mesa \"Hol'da\""] = {
1273056,
},
["Refuerzos Sagrados"] = {
1273058,
1273066,
},
["Botella de alquimista de los arakkoa"] = {
1273064,
},
["Brebaje de alquimista de los arakkoa"] = {
1273070,
},
["Ejecución en masa"] = {
1273075,
},
["Portal a Tormenta Abisal"] = {
1273076,
},
["Portal a Loamm"] = {
1273078,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["[DNT] Blood Pool"] = {
1273080,
1277897,
},
["Someterse a Astalor"] = {
1273088,
},
["[dnt] 12.0 Z1 - Q06 - Extra Action Button Aura (DAS)"] = {
1273090,
},
["Escudo de aguaniebla"] = {
1273091,
1273150,
},
["Summon T1 - Writhing Young"] = {
1273092,
1290825,
},
["Summon T2 - Writhing Young"] = {
1273095,
},
["Golpe de guerrero de la Luz"] = {
1273099,
},
["<DNT> Egg Warning"] = {
1273100,
1273111,
},
["Complete Ingredients Task - Blessing Increase Cover Spell (ERW)"] = {
1273101,
},
["Guardapelo de lince de la suerte"] = {
1273106,
},
["Indumentaria: Vestimentas carmesíes de cortesano"] = {
1273109,
},
["[DNT] Event Complete - Push Loot"] = {
1273127,
},
["Kai"] = {
1273131,
},
["Añadir portal de traslado del Consorcio desactivado"] = {
1273136,
},
["Añadir comida de los Niffen suculenta"] = {
1273137,
},
["Añadir poste de blandón de Zul'Aman"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Blessing Visual - Soul Missile [DNT]"] = {
1273142,
},
["Perspicacia letal"] = {
1273147,
1277131,
1277134,
1277136,
},
["(DNT) Arcantina 08 - Nisha and Cyrus"] = {
1273151,
},
["Senda de la estrella fugaz"] = {
1273154,
},
["¡Flagelo de raptor!"] = {
1273155,
1275630,
},
["Presencia necrótica"] = {
1273161,
},
["[DNT] Shoot - Recoil"] = {
1273162,
},
["¡Abundante!"] = {
1273164,
},
["Potenciación de fragmento de la Plaga"] = {
1273298,
},
["[dnt] Q06 Periodic Anguish Missiles Aura"] = {
1273299,
},
["[dnt] 12.0 Z1 - Prey Linear - Q06 - Periodic Anguish at Player"] = {
1273300,
},
["Velocidad de victoria"] = {
1273301,
},
["[dnt] Player Channels Onto Crystal with Astalor"] = {
1273307,
1273310,
},
["Calentado por un fuego frío"] = {
1273308,
},
["[DNT] Name Override - Karybdos"] = {
1273309,
},
["[DNT] Name Override - Gorgarus"] = {
1273311,
},
["[DNT] Name Override - Carnidon"] = {
1273315,
},
["Cacería interminable"] = {
1273319,
},
["Hacer tu ofrenda"] = {
1273321,
},
["Llama de éter"] = {
1273322,
},
["[DNT] Make Offering Boss Emote"] = {
1273325,
},
["¡Persistir!"] = {
1273331,
1283780,
},
["Hibernación"] = {
1273333,
},
["Flujo relajante"] = {
1273337,
1286521,
},
["Momento de simplicidad"] = {
1273340,
},
["Resaltar beneficios de banda con bloqueo ligero"] = {
1273352,
},
["AI Brain - Generic - Spell Visual: Flight Touchdown [SitGroundDown] (Hufton)"] = {
1273355,
},
["Barrera solar"] = {
1273356,
1273358,
},
["Mota de sol resplandeciente"] = {
1273357,
1294776,
},
["Doomsday Messenger Visual"] = {
1273363,
1273364,
},
["Reliquias de Atal'Aman: carcaj"] = {
1273365,
},
["Táctica victoriosa"] = {
1273371,
},
["Fase tres"] = {
1273378,
},
["Preparativos fiables"] = {
1273396,
},
["[DNT] Talking Head: Scenario C1 S1"] = {
1273397,
},
["Piedra de hogar de celador del núcleo"] = {
1273401,
1273403,
},
["Reclamando angustia"] = {
1273407,
1283553,
},
["Fase uno"] = {
1273408,
},
["¡Ritmo glorioso!"] = {
1273418,
},
["Fase cuatro"] = {
1273446,
},
["Fase cinco"] = {
1273452,
},
["Plenitud de permanencia"] = {
1273481,
},
["Flujos de lava"] = {
1273485,
},
["Aparición periódica"] = {
1273728,
1276347,
},
["Engendro serpenteante"] = {
1273804,
1276351,
},
["Impacto de engendro serpenteante"] = {
1273816,
1276642,
},
["[dnt] 12.0 - Prey Linear - Q05 - Reclaim Anguish Singleton"] = {
1274158,
},
["Random Frontal Missiles [DNT]"] = {
1274242,
1274276,
},
["Cazador paciente"] = {
1274316,
},
["Añadir estatua de orgullo de los Errantes"] = {
1274824,
},
["Escudo de nexo"] = {
1275056,
},
["Miasma negro"] = {
1275059,
},
["[DNT] Arcane Dome - On Enter"] = {
1275121,
},
["Trasladador del sagrario"] = {
1275541,
},
["Kill Credit - Reclaim Anguish (DNT)"] = {
1275547,
},
["Añadir holocruce draenei"] = {
1275561,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WaterWell01.M2"] = {
1275562,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 1 - Deathplane"] = {
1275563,
1275564,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 3 - Deathplane"] = {
1275573,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 4 - Deathplane"] = {
1275574,
},
["[DNT]Sleep Visual Only"] = {
1275582,
},
["[DNT] Void Essence Power Bar"] = {
1275594,
},
["[DNT] Overkafanated Spline 01 - Horde"] = {
1275595,
1286446,
},
["[DNT] Overkafanated Spline 02 - Horde"] = {
1275596,
1286447,
},
["Plantar incienso"] = {
1275598,
},
["[DNT] Lorewalking Elves: Catch Up Teleport"] = {
1275600,
1275601,
1275602,
1275603,
1275604,
1275605,
},
["[DNT] Jumping Puzzle Trigger Visual"] = {
1275633,
},
["Red mágica"] = {
1275638,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["[dnt] 12.0 Z1 - Prey Linear - Q02 - Periodic Anguish at Target"] = {
1275656,
},
["Área de temblor de pantalla"] = {
1275686,
},
["Luxmaster 5000"] = {
1275698,
},
["[DNT] Generic Invis"] = {
1275702,
},
["Eliminar escudos de nexo"] = {
1275708,
},
["Caracol de carreras"] = {
1275717,
1275722,
1275726,
1275727,
},
["Arsenal: Hoja Crepuscular"] = {
1275718,
},
["Invocación de delfín hambriento"] = {
1275731,
},
["Añadir toldo Amani reforzado"] = {
1275754,
},
["Desaparición de vehículo de delfín"] = {
1275756,
},
["Añadir mrgluche adorable tomate"] = {
1275763,
},
["Añadir mrgluche adorable limón"] = {
1275764,
},
["Añadir mrgluche adorable algodón de azúcar"] = {
1275765,
},
["Añadir mrgluche adorable menta"] = {
1275766,
},
["Añadir mrgluche adorable magenta"] = {
1275767,
},
["Añadir mrgluche adorable atardecer"] = {
1275768,
},
["Añadir mrgluche adorable malva"] = {
1275769,
},
["[DNT] Hovering, Wreath, Medium"] = {
1275770,
},
["Añadir mrgluche adorable perla"] = {
1275771,
},
["[DNT] Lost Object Hint Visual - Distant Beacon"] = {
1275772,
},
["Añadir mrgluche adorable carbón"] = {
1275773,
},
["Añadir mrgluche adorable ónice"] = {
1275774,
},
["Añadir mrgluche adorable brillante"] = {
1275775,
},
["Añadir mrgluche adorable enebro"] = {
1275776,
},
["Invocar adición 05"] = {
1275783,
1275784,
},
["Entregar correo"] = {
1275790,
1275829,
1276296,
1276316,
1276349,
1276350,
1276362,
1276497,
},
["Infestación viscosa"] = {
1275800,
},
["Rendirse a la guerra"] = {
1275807,
1275808,
1277229,
},
["El peso de la guerra"] = {
1275813,
1275814,
},
["Estampida temeraria"] = {
1275817,
1275818,
},
["[DNT] Kill Credit Area Trigger"] = {
1275819,
},
["Rendirse a la llama"] = {
1275820,
1275821,
1277224,
1284720,
},
["[DNT] Quest Available"] = {
1275840,
1275987,
1275988,
1275989,
1275990,
1275991,
1275992,
1275993,
1275994,
1275995,
1275996,
1275997,
1275998,
1275999,
1276000,
1276001,
1276002,
1276003,
1276004,
1276005,
1276006,
1276007,
1276008,
1276009,
1276010,
1276011,
},
["Eliminar cosmético de escudo de nexo"] = {
1275849,
},
["Proteger a las proles"] = {
1275854,
1275855,
},
["Rendirse al vencedor"] = {
1275860,
1275861,
1277226,
},
["[DNT] Snail Mail Cleanup Cancel Auras"] = {
1275862,
},
["Llamar a los relámpagos"] = {
1275866,
},
["[DNT] Abandon All Snail Mail Quests"] = {
1275869,
1276382,
},
["Indumentaria: Vestimentas viridianas de cortesano"] = {
1275879,
},
["Indumentaria: Vestimentas azures de cortesano"] = {
1275881,
},
["Indumentaria: Vestimentas umbrías de cortesano"] = {
1275882,
},
["Indumentaria: Vestimentas lucientes de cortesano"] = {
1275883,
},
["Indumentaria: Prendas carmesíes de augur"] = {
1275884,
},
["[DNT] Snail Mail Cleanup"] = {
1275891,
},
["Indumentaria: Prendas viridianas de augur"] = {
1275892,
},
["Indumentaria: Prendas azures de augur"] = {
1275893,
},
["Indumentaria: Prendas umbrías de augur"] = {
1275894,
},
["Indumentaria: Prendas lucientes de augur"] = {
1275896,
},
["[DNT] Snail Mail Pick New Quest - Quest Complete"] = {
1275898,
1276398,
1276400,
1276401,
1276402,
1276403,
1276404,
1276405,
1276406,
1276407,
1276408,
1276409,
1276410,
1276411,
1276412,
1276413,
1276415,
1276416,
1276417,
1276418,
1276419,
1276420,
1276421,
1276422,
1276423,
1276424,
1276425,
},
["[DNT] Snail Mail Pick New Quest"] = {
1275899,
1276659,
1276701,
},
["Conversación de El despertar de los ancianos"] = {
1275959,
},
["Torbellino maldito"] = {
1275961,
},
["Enlace dimensional"] = {
1276062,
},
["[DNT] Endeavor Cover Aura"] = {
1276064,
},
["[DNT] Update Incense"] = {
1276065,
},
["Salto a lo desconocido"] = {
1276075,
1311901,
},
["Soltar incienso"] = {
1276077,
},
["Recogida de incienso"] = {
1276079,
},
["Presencia del vencedor"] = {
1276084,
},
["Rédito garantizado"] = {
1276087,
},
["Caída desde lo desconocido"] = {
1276090,
1311902,
},
["Embrujado por la llama"] = {
1276097,
},
["[DNT] Channel Visual"] = {
1276098,
},
["Despojos de guerra"] = {
1276106,
},
["Yunque dorado de Lunargenta"] = {
1276108,
},
["Cuelgacortinas ornamental de Lunargenta"] = {
1276109,
},
["Cuelgacortinas dorado de Lunargenta"] = {
1276110,
},
["Yunque ren'dorei"] = {
1276111,
},
["Martillo de fabricación magistral"] = {
1276112,
},
["Añadir terreno de Loamm"] = {
1276120,
},
["[DNT] Create Incense Aura"] = {
1276122,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Prole alimentada"] = {
1276125,
},
["Añadir mrgluche adorable albahaca"] = {
1276128,
},
["Añadir mrgluche adorable del Vacío"] = {
1276129,
},
["Añadir mrgluche adorable vil"] = {
1276130,
},
["Añadir mrgluche adorable espectral"] = {
1276131,
},
["Añadir mrgluche adorable esmeralda"] = {
1276132,
},
["Añadir mrgluche adorable metálico"] = {
1276133,
},
["Añadir mrgluche adorable verdeante"] = {
1276134,
},
["Añadir mrgluche adorable cobalto"] = {
1276135,
},
["Añadir mrgluche adorable cian"] = {
1276136,
},
["Añadir mrgluche adorable ocre"] = {
1276137,
},
["Añadir peldaño de flor primaveral"] = {
1276140,
},
["Añadir biombo de flor primaveral"] = {
1276141,
},
["Añadir peldaño doble de flor primaveral"] = {
1276142,
},
["Añadir peldaño triple de flor primaveral"] = {
1276143,
},
["Añadir conjunto de peldaños de flor primaveral"] = {
1276144,
},
["[DNT] Fake Quest Shader and Sparkles"] = {
1276154,
1281905,
1304228,
},
["Combinar las piezas"] = {
1276160,
},
["Ráfaga del victorioso"] = {
1276175,
},
["Ráfaga del emboscador"] = {
1276176,
},
["Ráfaga del eficiente"] = {
1276178,
},
["Anosmia"] = {
1276179,
},
["Ráfaga del rabioso"] = {
1276180,
},
["Dominio de Argus: Carcelero antoran"] = {
1276182,
},
["Regurgitación"] = {
1276185,
1276193,
1276220,
1278054,
1278055,
1278056,
},
["Armed [DNT]"] = {
1276187,
},
["Cambio de turno de guardia"] = {
1276227,
},
["Éxito en el logro"] = {
1276229,
},
["Iniciar \"Reunión de los elfos\""] = {
1276235,
},
["[DNT] Object of Interest Outline"] = {
1276236,
},
["Disfraz de orco de la Arcantina"] = {
1276240,
1276253,
},
["Iniciar \"La batalla del puente\""] = {
1276244,
},
["Iniciar \"El alba de una nueva fuente\""] = {
1276246,
},
["Aliento de albafuego"] = {
1276247,
1276373,
},
["12.0 Local 13 Q03a Accept Hannan Leaves (JKP)"] = {
1276256,
1282413,
},
["Reintegración"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Dominio de Argus: Doncella de la fatalidad"] = {
1276282,
},
["Dominio de Argus: Inquisidor antoran"] = {
1276283,
},
["Azote de lince de la suerte"] = {
1276284,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["Curse Surge 03 - Scenario Aura"] = {
1276295,
},
["Invocar rana nociva"] = {
1276331,
1276332,
1276740,
1276741,
1276742,
1277379,
1277381,
},
["Brinco venenoso"] = {
1276335,
1276336,
1276338,
},
["Sonar"] = {
1276337,
},
["Babosa venenosa"] = {
1276341,
1276343,
1276344,
1276345,
1276346,
1277039,
1277097,
1281911,
1281912,
},
["Vilebranch Totem [DNT]"] = {
1276352,
},
["Invocar lobo Dientevil"] = {
1276353,
1276354,
1276781,
1276782,
1277395,
1277396,
},
["Montones de huesos"] = {
1276357,
},
["[DNT] Create Key Part"] = {
1276360,
1276431,
},
["Invocar madre de linaje"] = {
1276384,
1276385,
1276387,
},
["Montones de huesos imbuidos"] = {
1276391,
},
["Eclosionar crías de escupidora"] = {
1276392,
1276393,
1313540,
},
["Halo enloquecido por el alba"] = {
1276399,
1276427,
1276436,
1276468,
1276470,
},
["Princesa Matanza"] = {
1276430,
},
["Mano dominante"] = {
1276433,
},
["[DNT]Spawn visual"] = {
1276439,
},
["Grimorio: Señor de los diablillos"] = {
1276452,
},
["Grimorio: Devastador vil"] = {
1276467,
},
["Hora de las entregas"] = {
1276473,
1276478,
},
["[DNT] See Dolphin Chest 1"] = {
1276474,
},
["[DNT] See Dolphin Chest 2"] = {
1276475,
},
["[DNT] Detect Dolphin Chest 2"] = {
1276479,
},
["[DNT] Detect Dolphin Chest 1"] = {
1276480,
},
["Chispabrasión"] = {
1276485,
},
["La Última Luz"] = {
1276487,
1276495,
1276503,
1276515,
1276523,
1288932,
1289760,
1289766,
1292446,
},
["Explosión del alma"] = {
1276488,
},
["Añadir estatua de gloria de los Errantes"] = {
1276489,
},
["[DNT] Leyline Visual"] = {
1276513,
},
["Cielo e infierno"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["Brecha de dimensión"] = {
1276529,
1276531,
},
["[DNT] Has Helped Sniffenseeker 01"] = {
1276546,
},
["[DNT] Has Helped Sniffenseeker 02"] = {
1276548,
},
["[DNT] Has Helped Sniffenseeker 03"] = {
1276549,
},
["[DNT] Has Helped Sniffenseeker 04"] = {
1276550,
},
["[DNT] Has Helped Sniffenseeker 05"] = {
1276551,
},
["[DNT] Has Helped Sniffenseeker 06"] = {
1276552,
},
["[DNT] Sniffenseeker Guardian"] = {
1276553,
},
["[DNT] Sniffenseeker Guardian Aura"] = {
1276554,
},
["[DNT] Demo Shout"] = {
1276555,
},
["[DNT] Unlock - Pangolin"] = {
1276561,
},
["[DNT] Unlock - Capybara"] = {
1276562,
},
["[DNT] Unlock - Threshadon"] = {
1276563,
},
["[DNT] Unlock - Snapdragon"] = {
1276564,
},
["[DNT] Unlock - Mammoth"] = {
1276565,
},
["[DNT] Unlock - Spider"] = {
1276566,
},
["[DNT] Unlock - Rat"] = {
1276567,
},
["[DNT] Unlock - Shark"] = {
1276568,
},
["[DNT] Unlock - Forest"] = {
1276569,
},
["Bendiciones de la medicina"] = {
1276570,
},
["Bendiciones de los niños"] = {
1276571,
},
["Bendiciones del abismo"] = {
1276572,
},
["Bendiciones de la pestilencia"] = {
1276573,
},
["Bendiciones de los viajeros"] = {
1276574,
},
["Bendiciones del subterfugio"] = {
1276575,
},
["Bendiciones de la abundancia"] = {
1276576,
},
["Salir del Espacio Desvinculado."] = {
1276577,
},
["Bendiciones del peligro"] = {
1276578,
},
["Bendiciones del crecimiento"] = {
1276579,
},
["[DNT] Exit Phase Wading EAB"] = {
1276580,
},
["[DNT] Unit of Interest Gears (<20 yds)"] = {
1276582,
1313469,
},
["Oleada de losa"] = {
1276586,
},
["[DNT] Despawn Dolphin"] = {
1276589,
},
["[DNT] Scent Trail 1 Area Fill"] = {
1276590,
},
["Hastío del delfín"] = {
1276591,
},
["Invocación venenosa"] = {
1276603,
},
["Triquiñuela"] = {
1276626,
},
["Salto a nivel 90 de Midnight"] = {
1276629,
},
["Acero centelleante"] = {
1276630,
},
["[DNT] Loa Blessings - Reset"] = {
1276633,
},
["Añadir mesa de almacenamiento elegante"] = {
1276634,
},
["Añadir palangana élfica elegante"] = {
1276636,
},
["[DNT] Loa Blessings - Unlock"] = {
1276637,
},
["Summon T1 - Soulcaller Spawn"] = {
1276643,
},
["Hacerse el inocente"] = {
1276649,
},
["Anu'shalla, Guía de la Sombra"] = {
1276650,
},
["[DNT]Spirit Encounter Start"] = {
1276656,
},
["Portales estabilizados"] = {
1276661,
},
["Runa vantus: Belo'ren, Hijo de Al'ar"] = {
1276666,
1276669,
},
["[DNT] Test Aura Stacks"] = {
1276668,
},
["Fibra de agonía viviente"] = {
1276677,
1276678,
1276680,
},
["Combatiente inteligente"] = {
1276679,
},
["Runa vantus: La caída de la medianoche"] = {
1276682,
},
["Runa vantus: L'ura"] = {
1276683,
},
["Runa vantus: Chimaerus, el Dios Inconcebible"] = {
1276685,
1276686,
},
["Runa vantus: Imperador Averzian"] = {
1276687,
1276688,
},
["Expiración de olfatobúsqueda 01"] = {
1276690,
},
["Runa vantus: Vorasius"] = {
1276691,
1276698,
},
["Entrega sin resbalones"] = {
1276694,
1276696,
1276697,
1276703,
},
["Expiración de olfatobúsqueda 02"] = {
1276695,
},
["Expiración de olfatobúsqueda 03"] = {
1276699,
},
["Runa vantus: Rey caído Salhadaar"] = {
1276704,
1276705,
},
["Runa vantus: Vaelgor y Ezzorak"] = {
1276708,
1276709,
},
["Runa vantus: Vanguardia Cegada por la Luz"] = {
1276711,
1276712,
},
["Runa vantus: Corona del Cosmos"] = {
1276714,
1276715,
},
["[DNT] Sniffenseeker Timeout 01 - Convo"] = {
1276728,
},
["[DNT] Sniffenseeker Timeout 02 - Convo"] = {
1276729,
},
["[DNT] Sniffenseeker Timeout 03 - Convo"] = {
1276732,
},
["Cosmetic - On Fire (Ghostly) [DNT]"] = {
1276733,
},
["Oblación del tirano"] = {
1276746,
1276767,
},
["Añadir efigie de magister de buscapresas"] = {
1276749,
},
["Añadir efigie de manitas de buscapresas"] = {
1276751,
},
["Vientos ruinosos"] = {
1276752,
1276770,
},
["Añadir efigie de etéreo de buscapresas"] = {
1276753,
},
["Añadir efigie de aniquilador de buscapresas"] = {
1276754,
},
["Añadir efigie de Amani de buscapresas"] = {
1276755,
},
["Añadir efigie de rutaani de buscapresas"] = {
1276756,
},
["Añadir efigie de vindicador de buscapresas"] = {
1276757,
},
["Añadir efigie de cónsul de buscapresas"] = {
1276758,
},
["Añadir efigie de verdugo de buscapresas"] = {
1276760,
},
["Añadir efigie de caballero andante de buscapresas"] = {
1276761,
},
["Añadir efigie de infeliz de buscapresas"] = {
1276763,
},
["Añadir efigie de hablaespinas de buscapresas"] = {
1276765,
},
["Añadir efigie crepuscular de buscapresas"] = {
1276766,
},
["Añadir busto de magister de buscapresas"] = {
1276768,
},
["Añadir busto de manitas de buscapresas"] = {
1276769,
},
["Resurgimiento del heraldo"] = {
1276771,
},
["Añadir busto de etéreo de buscapresas"] = {
1276772,
},
["Añadir busto de aniquilador de buscapresas"] = {
1276773,
},
["Añadir busto de Amani de buscapresas"] = {
1276774,
},
["Añadir busto de rutaani de buscapresas"] = {
1276775,
},
["Añadir busto de vindicador de buscapresas"] = {
1276776,
},
["Añadir busto de cónsul de buscapresas"] = {
1276777,
},
["Añadir busto de verdugo de buscapresas"] = {
1276778,
},
["Añadir busto de caballero andante de buscapresas"] = {
1276779,
},
["Añadir busto de infeliz de buscapresas"] = {
1276780,
},
["Añadir busto de hablaespinas de buscapresas"] = {
1276783,
},
["Lore Object [DNT]"] = {
1276784,
1276949,
1276991,
1276992,
1276996,
1276997,
1276998,
},
["Añadir busto crepuscular de buscapresas"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Ajustando el mundo"] = {
1276787,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Ceca de Ravenholdt"] = {
1276809,
},
["[DNT]Paladins Mythic Full Energy (153s)"] = {
1276825,
},
["[DNT]Paladins Power Bar Color"] = {
1276827,
},
["[DNT] Bee Speed Boost"] = {
1276877,
},
["[DNT] Despawn Bees"] = {
1276879,
},
["[DNT] Arcane Acrobatics BACKUP"] = {
1276882,
},
["Plagado de angustia"] = {
1276883,
},
["Dispersión del Vacío"] = {
1276884,
},
["Aguas peligrosas"] = {
1276885,
1285145,
},
["[DNT] Cat Vehicle Summon NOT USED"] = {
1276888,
},
["[DNT] Endeavor Callout - Horde - Halfway 01"] = {
1276891,
},
["[DNT] Endeavor Callout - Horde - Halfway 02"] = {
1276892,
},
["[DNT] Endeavor Callout - Horde - Halfway 03"] = {
1276893,
},
["Transmutar núcleo de Vacío elemental"] = {
1276894,
},
["[DNT] Endeavor Callout - Alliance - Halfway 01"] = {
1276895,
},
["[DNT] Endeavor Callout - Alliance - Halfway 02"] = {
1276896,
},
["[DNT] Endeavor Callout - Alliance - Halfway 03"] = {
1276897,
},
["[DNT] Endeavor Callout - Horde - Complete 01"] = {
1276898,
},
["[DNT] Endeavor Callout - Horde - Complete 02"] = {
1276899,
},
["[DNT] Endeavor Callout - Horde - Complete 03"] = {
1276900,
},
["[DNT] Endeavor Callout - Alliance - Complete 01"] = {
1276901,
},
["[DNT] Endeavor Callout - Alliance - Complete 02"] = {
1276902,
},
["[DNT] Endeavor Callout - Alliance - Complete 03"] = {
1276903,
},
["[DNT] Endeavor Callout - Horde - Start 05"] = {
1276904,
},
["[DNT] Endeavor Callout - Horde - Start 01"] = {
1276905,
},
["[DNT] Endeavor Callout - Horde - Start 03"] = {
1276906,
},
["[DNT] Endeavor Callout - Horde - Start 02"] = {
1276907,
},
["[DNT] Endeavor Callout - Horde - Start 04"] = {
1276909,
},
["[DNT] Endeavor Callout - Alliance - Start 05"] = {
1276910,
},
["[DNT] Endeavor Callout - Alliance - Start 01"] = {
1276911,
},
["[DNT] Endeavor Callout - Alliance - Start 03"] = {
1276912,
},
["[DNT] Endeavor Callout - Alliance - Start 02"] = {
1276913,
},
["[DNT] Endeavor Callout - Alliance - Start 04"] = {
1276914,
},
["Say Text (DNT)"] = {
1276917,
},
["[DNT] Shadow Chisel Camera Effect"] = {
1276918,
},
["[DNT] Steward Callouts"] = {
1276932,
},
["[DNT] Event Exit - Surface"] = {
1276944,
1278274,
1287369,
},
["Escudo imbuido"] = {
1276945,
},
["Curse Surge 01 - Scenario Aura"] = {
1276953,
},
["Fauces contagiadas"] = {
1276956,
1276960,
},
["[DNT] Arcane Acrobatics - Vehicle Auras NOT USED"] = {
1276957,
},
["Abeja recolectora"] = {
1276965,
1276971,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lil Loa: Summon Text (Hufton)"] = {
1276966,
},
["Icor mutagénico"] = {
1276977,
},
["Remanente del Vacío"] = {
1276978,
1277015,
1277029,
},
["[DNT] Flower Area Trigger"] = {
1276979,
},
["Consagración divina"] = {
1276981,
1276982,
1287730,
1287733,
1287734,
},
["Salpicadura de toxinas"] = {
1276988,
},
["Cubierto de toxinas"] = {
1276995,
},
["Impacto de icor mutagénico"] = {
1277001,
},
["Invocar conejito de línea Ley averiada"] = {
1277004,
},
["Adjudicación"] = {
1277005,
1277038,
1277046,
},
["Fervor mutagénico"] = {
1277014,
1277028,
1288266,
},
["Summon T1 - Spawn Young"] = {
1277017,
},
["Suerte esporádica"] = {
1277030,
},
["[DNT] Abyss Angler - Reward A"] = {
1277035,
},
["[DNT] Abyss Angler - Reward B"] = {
1277036,
},
["[DNT] Abyss Angler - Reward C"] = {
1277037,
},
["Banner Pickup"] = {
1277040,
},
["Estandarte ajado"] = {
1277041,
},
["Cuchillada mutilada"] = {
1277051,
1285998,
},
["[DNT] Terminas Scry Blast Camera Effect"] = {
1277053,
},
["[dnt] Teleport and Kneel"] = {
1277056,
},
["Pick a Banner Carrier"] = {
1277076,
},
["Red de los bajíos"] = {
1277090,
},
["Red de hilo triple"] = {
1277091,
},
["Banner Plant"] = {
1277100,
},
["[dnt] Self Kneel 3 seconds"] = {
1277110,
},
["Banner Cell Chosen By Function"] = {
1277111,
},
["Banner Cell Summon"] = {
1277113,
},
["Descarga vil superior"] = {
1277116,
},
["Mordedura abisal"] = {
1277117,
},
["[dnt] Name Override Blood Knight"] = {
1277149,
},
["Instrumento de la divinidad"] = {
1277162,
},
["[DNT] Portal Closed"] = {
1277163,
},
["[DNT] Portal Open"] = {
1277164,
},
["Abrir el alijo"] = {
1277169,
},
["Añadir cama con dosel haranir"] = {
1277171,
},
["Añadir cerca de parras fungárica"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Añadir pedestal de buscapresas"] = {
1277174,
},
["Añadir pedestal ornamental de buscapresas"] = {
1277175,
},
["Añadir efigie de ren'dorei de buscapresas"] = {
1277176,
},
["Añadir efigie de errante de buscapresas"] = {
1277177,
},
["Añadir busto de ren'dorei de buscapresas"] = {
1277178,
},
["Añadir busto de errante de buscapresas"] = {
1277179,
},
["Golpes resquebrajadores"] = {
1277183,
},
["Estandartes de logro"] = {
1277186,
},
["Planted Banner"] = {
1277188,
},
["Colección de ajedrez de Santuario"] = {
1277191,
},
["[DNT] Terminas Cosmetic for UseStanding"] = {
1277193,
},
["Hotfix/General Purpose - Zone Aura: Data Cleanup [DNT]"] = {
1277197,
1319683,
},
["[DNT] Target Missed"] = {
1277202,
},
["[DNT] Lysikas Would Be Proud - Credit"] = {
1277211,
},
["Vitalidad profana"] = {
1277235,
},
["Rondadores saviarrama"] = {
1277243,
},
["Foco del Crepúsculo"] = {
1277264,
},
["Presa: dificultad normal"] = {
1277272,
},
["[DNT] Set Facing"] = {
1277276,
},
["Reubicatrón inestable de Mecandria"] = {
1277282,
},
["Brisa matinal"] = {
1277302,
},
["Combinar páginas de sonetos"] = {
1277307,
},
["Anteojos de técnico"] = {
1277314,
1277316,
1277319,
},
["Destroy a Banner"] = {
1277318,
},
["Resurgimiento del Vacío"] = {
1277320,
},
["KCtP: Visionstone Activated [DNT]"] = {
1277322,
},
["Alivio de Sombras"] = {
1277339,
1277340,
},
["[DNT]Boss 3 Initial Knockback"] = {
1277357,
},
["Puertas del abismo"] = {
1277358,
},
["Generic Bunny"] = {
1277366,
1277368,
},
["Flag Campaign (DNT)"] = {
1277369,
1285137,
1285180,
1285181,
},
["PH: Prop Hunt - Battlefield - 4 players (2v2)"] = {
1277373,
},
["La Forja del Vacío"] = {
1277384,
},
["Poderío de clamaolas"] = {
1277386,
},
["Añadir candelabro de bol alto del Ventajo"] = {
1277392,
},
["Añadir candelabro de bol del Ventajo"] = {
1277393,
},
["Añadir candelabro de bol bajo del Ventajo"] = {
1277394,
},
["Escudo de flor de Luz"] = {
1277404,
},
["Alapétalo de Orweyna"] = {
1277407,
1277409,
1294144,
1294164,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - ON"] = {
1277408,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - Off"] = {
1277410,
},
["Portal a la Ciudadela de la Corona de Hielo"] = {
1277411,
},
["Portal a la Academia Algeth'ar"] = {
1277414,
},
["Portal a Eredath"] = {
1277416,
},
["Restaurando páginas"] = {
1277423,
},
["[DNT]12.0 Dungeon - Generic - Drop PC Combat"] = {
1277432,
},
["Bolsa del alma-mundo"] = {
1277436,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table01.m2"] = {
1277437,
},
["<DNT> Direct"] = {
1277438,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table03.m2"] = {
1277439,
},
["Añadir trofeo áureo de vencedor de Marcha a Quel'Danas"] = {
1277440,
},
["Añadir trofeo áureo de vencedor de la Falla Onírica"] = {
1277441,
},
["Añadir trofeo áureo de vencedor de la Aguja del Vacío"] = {
1277442,
},
["Arsenal de la Luz"] = {
1277443,
},
["Resguardo de chi"] = {
1277444,
1277446,
},
["Increase Blessing by 9 [DNT]"] = {
1277450,
},
["Cosmosis: Penumbra"] = {
1277470,
},
["Cosmosis: Haz de la nada"] = {
1277471,
},
["Cosmosis: Aliento de pavor"] = {
1277472,
},
["Cosmosis: Aullido del Vacío"] = {
1277473,
},
["Conducto activo"] = {
1277474,
},
["Generic - Scale NPC by 100%"] = {
1277480,
},
["[DNT] Stay Awhile Aura - Cancel"] = {
1277523,
1277525,
},
["[DNT] Q15a - Play Conversation"] = {
1277528,
},
["[DNT] Q15a - Skip Conversation"] = {
1277529,
},
["PH: Prop Hunt - Battlefield - 10 players (7v7)"] = {
1277531,
},
["Horde Prompt (DNT)"] = {
1277536,
},
["Teleport to Silvermoon (DNT)"] = {
1277537,
},
["[DNT] Q15a - Conversation Finished"] = {
1277538,
},
["Generic - Scale NPC by -20%"] = {
1277545,
},
["[DNT] Hold Mug"] = {
1277552,
1285377,
},
["12.0.5 Prop Hunt - Reward Chest - Reward Chest - Already Opened"] = {
1277560,
},
["Expulsión de medianoche"] = {
1277561,
1277562,
},
["Learned From You Scene (DNT)"] = {
1277563,
},
["A través de los ojos"] = {
1277565,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance"] = {
1277568,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance - Confirm"] = {
1277570,
},
["Precisión crítica"] = {
1277572,
},
["[dnt] 12.0 Z4 - Local 14 - Q08 - Cleanup Buffs"] = {
1277594,
},
["Lanzamiento de madera de Luz"] = {
1277649,
},
["Añadir diván acojinado elegante"] = {
1277650,
},
["Generic - Spawn Alpha (25%)"] = {
1277653,
},
["Orweyna Hates Amarakk Scene (DNT)"] = {
1277656,
},
["Infección temblorosa"] = {
1277661,
},
["Consecuencias del veneno"] = {
1277664,
1277665,
1277666,
},
["Orweyna Can Apologize Scene (DNT)"] = {
1277667,
},
["[DNT] Looted Boar - Transform CDI"] = {
1277668,
},
["Añadir juego de té de flor primaveral"] = {
1277669,
},
["Añadir mesa de flor primaveral"] = {
1277670,
},
["Añadir mesa fúngica de jardín exuberante"] = {
1277671,
},
["Añadir silla de madera auspiciosa"] = {
1277672,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02.M2"] = {
1277673,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02_Open.M2"] = {
1277674,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bench_Long01.M2"] = {
1277675,
},
["Succionador abisal"] = {
1277679,
},
["[DNT] Quest Tracking"] = {
1277680,
},
["¡Arcanoenergizado!"] = {
1277682,
},
["Heraldo"] = {
1277683,
},
["Boss Beam Cosmetic [DNT]"] = {
1277688,
1277689,
},
["12.0.5 Prop Hunt - End of Game, after looting reward chest"] = {
1277695,
},
["No es una piedra, no"] = {
1277697,
},
["[DNT] Cosmetic Phase Aura - Eshaye 2"] = {
1277698,
},
["Comprobar estandartes de Tres, uno detrás de otro"] = {
1277699,
},
["Un poco de dolor"] = {
1277700,
},
["Lata que pide a gritos una patada"] = {
1277701,
},
["Piedra ambigua"] = {
1277702,
},
["[DNT] Talking Head: ZA Scenario C1 S1"] = {
1277703,
},
["Es un tesoro para otros"] = {
1277704,
1277705,
},
["Llama fluida"] = {
1277706,
},
["Ira bestial"] = {
1277711,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Rewards Cutoff (Hufton)"] = {
1277712,
},
["Arcane - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1277713,
},
["[DNT] Mechagon Jump Pad - Maintain Aura"] = {
1277716,
},
["[DNT] Arator Aura"] = {
1277732,
},
["Bestias de gran valor"] = {
1277733,
},
["[DNT] Dark Orb"] = {
1277735,
},
["Consumir magia"] = {
1277738,
1295135,
},
["Buscamentes"] = {
1277744,
1278116,
1278123,
1278126,
1278127,
},
["Esporacargado"] = {
1277745,
1277747,
1277761,
},
["Fuego de cobertura"] = {
1277749,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Destroy Banners on Completion"] = {
1277758,
},
["Añadir glorieta dorada de Lunargenta"] = {
1277766,
},
["[DNT] Energy Portal"] = {
1277768,
},
["[DNT] Ethereal Energy Beam"] = {
1277771,
},
["Lanzar caja torácica"] = {
1277772,
1291596,
},
["Motivación abrasadora"] = {
1277776,
1277797,
1279157,
},
["Wind Beam - [DNT]"] = {
1277786,
},
["Conversación de esquife"] = {
1277789,
},
["Never Say Sorry Scene (DNT)"] = {
1277793,
},
["Corte brutal"] = {
1277799,
},
["Thisalee And Zen'Tabra Scene (DNT)"] = {
1277800,
},
["Llevando batería etérea"] = {
1277801,
},
["Tirar batería"] = {
1277802,
1278135,
1295003,
},
["[DNT] Toss Battery - Impact Damage"] = {
1277803,
},
["Cortador preciso"] = {
1277804,
},
["Demonic Portal <DNT>"] = {
1277805,
1277806,
},
["Return and Ceremony Scene (DNT)"] = {
1277807,
},
["Tajos fieros"] = {
1277809,
},
["Añadir seto de jardín exuberante"] = {
1277810,
},
["Añadir maceta fúngica de jardín exuberante"] = {
1277811,
},
["Añadir picnic fúngico de jardín exuberante"] = {
1277812,
},
["Añadir farol de flor primaveral"] = {
1277813,
},
["Añadir jardín de la tranquilidad de flor primaveral"] = {
1277814,
},
["Añadir estanque de flor primaveral"] = {
1277815,
},
["Añadir dosel de volutador de almas"] = {
1277817,
},
["Añadir toldo de piel de serpiente plano"] = {
1277818,
1306508,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Necklace in hand (DAS)"] = {
1277831,
},
["Complete Scene (DNT)"] = {
1277833,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Gaze at necklace while standing (DAS)"] = {
1277853,
},
["Active Prey Hunt [DNT]"] = {
1277861,
},
["¡Fuego a todo!"] = {
1277863,
},
["Agotar deflectores de energía"] = {
1277869,
},
["[DNT] Summon Ethereal Battery"] = {
1277871,
},
["[DNT] Place Battery on Mech's Back"] = {
1277873,
},
["Agotar energía"] = {
1277875,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Spawn Spell (Hufton)"] = {
1277878,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Instakill (Hufton)"] = {
1277884,
},
["Indumentaria: Armadura refinada de buscapresas"] = {
1277891,
},
["Indumentaria: Armadura elegante de buscapresas"] = {
1277892,
},
["Indumentaria: Armadura tosca de buscapresas"] = {
1277893,
},
["Indumentaria: Armadura pulida de buscapresas"] = {
1277894,
},
["[DNT] Phase Change"] = {
1277907,
1277917,
1277929,
1277944,
1277947,
1277992,
1278000,
},
["Dialog (DNT)"] = {
1277910,
},
["Painting [DNT]"] = {
1277925,
},
["Entrando..."] = {
1277927,
1277930,
1279032,
1279033,
1279036,
1279037,
1279038,
1279039,
1279939,
1279940,
1279941,
1280138,
1280139,
1297301,
1297303,
1297734,
},
["[DNT] Holding Ingredients"] = {
1277938,
},
["[DNT] Incense Materials Cover Spell"] = {
1277939,
},
["Zul'jan Dialog (DNT)"] = {
1277948,
},
["Branquiapez"] = {
1277952,
},
["Invocar chispa de las Sombras"] = {
1277954,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Exit"] = {
1277973,
},
["Glow [DNT]"] = {
1277974,
},
["Añadir farol colgante de taberna corto"] = {
1277985,
},
["Añadir macizo vegetal grande de la Marisma Colmisal"] = {
1277986,
},
["Añadir macizo vegetal grande de cactus del Ventajo"] = {
1277987,
},
["Añadir macizo vegetal grande de flores del Ventajo"] = {
1277988,
},
["Añadir macizo vegetal grande del Botín de Tótem de Runa"] = {
1277989,
},
["Añadir macizo vegetal grande de las Tierras Altas de Espinarrisco"] = {
1277990,
},
["Añadir macizo vegetal grande de las Orillas Periféricas"] = {
1277991,
},
["Añadir macizo vegetal grande del Punto de la Fundadora"] = {
1277994,
},
["Añadir macizo vegetal grande de la Cuenca Bosquebruma"] = {
1277995,
},
["Añadir macizo vegetal grande de Robles Dorados"] = {
1277996,
},
["Añadir macizo vegetal grande de la Cresta Cofiapétrea"] = {
1277997,
},
["Añadir esquina de camino de adoquines de granito"] = {
1277998,
},
["Añadir arco de camino de adoquines de granito"] = {
1277999,
},
["Sujetando lanza"] = {
1278002,
},
["Energizar de Fractillus"] = {
1278007,
},
["Añadir farol colgante de taberna"] = {
1278013,
},
["Añadir farol colgante de taberna largo"] = {
1278014,
},
["[DNT] Has Helped Sniffenseeker - Always On"] = {
1278021,
},
["[DNT] Sniffenseeker Always On Cover"] = {
1278025,
},
["Triturador de carne"] = {
1278027,
},
["Are We the Baddies Scene (DNT)"] = {
1278036,
},
["Añadir altar de los Shul'ka"] = {
1278045,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5] NO WORLD TEXT"] = {
1278046,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Crate02_Open.M2"] = {
1278050,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Rug03.M2"] = {
1278051,
},
["Deflectores potenciados"] = {
1278057,
},
["[DNT] Channel: Read Floating Book, Troll Lich"] = {
1278058,
},
["Channel: Ethereal Arcane Beam to Target [DNT]"] = {
1278059,
},
["Salva eterna"] = {
1278063,
1278064,
1278065,
1278066,
},
["[DNT] Aln Visibility"] = {
1278069,
},
["[DNT] Dead, Random Pose"] = {
1278070,
},
["Efecto visual Arcano aleatorio"] = {
1278071,
1278239,
},
["[DNT] Random Arcane Charge"] = {
1278072,
},
["Falla Ley inestable"] = {
1278074,
},
["Serpientes contagiadas"] = {
1278078,
},
["[DNT] Adjustment"] = {
1278081,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Zandalari_Mask_01.M2"] = {
1278082,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Necklace in hand (DAS)"] = {
1278087,
},
["[DNT] Restrain Ultradon"] = {
1278089,
},
["Método de viaje abundante de Dundun"] = {
1278093,
1278094,
1278095,
1278096,
1278097,
},
["[DNT] Summon Bomber Skiff"] = {
1278117,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Veraan gaze at necklace (DAS)"] = {
1278119,
},
["[DNT] Periodic Channel Trigger"] = {
1278124,
},
["Root Self [DNT]"] = {
1278128,
},
["Dormir en área (TEST)"] = {
1278129,
},
["[dnt] Veraan Title Override"] = {
1278130,
},
["Season 17 Warning [DNT]"] = {
1278131,
},
["[dnt] Void-Torn Survivor Override"] = {
1278132,
},
["[DNT] Place Battery in Skiff (Cosmetic)"] = {
1278140,
},
["Despeño en picado"] = {
1278147,
},
["Fauces del Vacío caóticas"] = {
1278151,
1278152,
},
["Emparejar cartas"] = {
1278155,
},
["Guía de Lindormi"] = {
1278156,
1284818,
},
["Lanzas de las Sombras"] = {
1278157,
1278160,
1278161,
},
["Exponiendo líneas Ley"] = {
1278211,
},
["Siphoning Visual"] = {
1278212,
},
["Proyectos de aprendizaje"] = {
1278216,
},
["[FdS] Reproducir película"] = {
1278217,
},
["Locura por los champiñones"] = {
1278218,
},
["Supervivientes de la Guardia de las Sombras"] = {
1278219,
},
["Lanzar aperitivos espectrales"] = {
1278220,
},
["Cosmetic Healing Touch (Caster)"] = {
1278222,
},
["Cosmetic Healing Touch (Target)"] = {
1278224,
},
["Añadir camino largo de adoquines de granito"] = {
1278237,
},
["Añadir camino de adoquines de granito"] = {
1278238,
},
["Play StayAwhile ZKM 1 [DNT]"] = {
1278240,
},
["Play StayAwhile ZKM 2 [DNT]"] = {
1278241,
},
["StayAwhile Chat Bubble [DNT]"] = {
1278242,
1285651,
1285661,
1285683,
1285684,
},
["Tránsito singular"] = {
1278244,
},
["[DNT] Credit: Three Jump"] = {
1278255,
},
["[dnt] 12.0 Z4 - Local 01 - Q04 - Player pings eggs on contact (DAS)"] = {
1278259,
},
["Accesorios para rituales"] = {
1278260,
},
["[DNT] Fire Clean Ping"] = {
1278261,
},
["Explode TEST (Hufton)"] = {
1278262,
},
["[DNT] Oil Burn"] = {
1278266,
},
["Cambiar posición de viga alta"] = {
1278268,
1278746,
1278750,
1278770,
1278867,
1278891,
1278897,
1278907,
1278975,
1278979,
1278982,
},
["Channel: Shadow Beam to Target [DNT]"] = {
1278271,
},
["Purificando altar"] = {
1278275,
1278928,
},
["Andanada anuladora"] = {
1278278,
1278279,
},
["Cancel Stay a While (DNT)"] = {
1278747,
1291394,
},
["[DNT] Bounce"] = {
1278751,
},
["[DNT] Water Orb"] = {
1278752,
1316792,
},
["Añadir trofeo resplandeciente de vencedor de Marcha a Quel'Danas"] = {
1278755,
},
["Añadir trofeo resplandeciente de vencedor de la Falla Onírica"] = {
1278756,
},
["Añadir trofeo resplandeciente de vencedor de la Aguja del Vacío"] = {
1278757,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["[DNT]Affix Cast"] = {
1278763,
1284788,
},
["Aguja escarlata de Benthar"] = {
1278764,
1278765,
1287462,
1287463,
},
["[DNT] Skip Midnight Intro - Flag Campaign"] = {
1278767,
},
["Zarcillos"] = {
1278771,
},
["Bendiciones malévolas"] = {
1278772,
1291098,
},
["Peligros periféricos"] = {
1278774,
},
["Alarmas mágicas"] = {
1278775,
1291112,
},
["Tesoros en lo más hondo"] = {
1278776,
},
["[dnt] 12.0 Z4 - Local 05 - Q03 - Boss Cave (DAS)"] = {
1278778,
},
["[DNT] Skip Midnight Intro - Teleport"] = {
1278779,
},
["Manifestaciones"] = {
1278786,
1291110,
},
["Temple natural"] = {
1278789,
1278800,
},
["[DNT] Door VFX, Z1 Unique"] = {
1278791,
},
["Amistoso"] = {
1278793,
1310432,
},
["12.1 Delves - TwilightsBlade02 - V04 - Wall Spears: Ping (Hufton)"] = {
1278794,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Untripped (Hufton)"] = {
1278797,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Tripped (Hufton)"] = {
1278798,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Untripped (Hufton)"] = {
1278868,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Tripped (Hufton)"] = {
1278869,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Tripped (Hufton)"] = {
1278870,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Tripped (Hufton)"] = {
1278871,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Tripped (Hufton)"] = {
1278872,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Untripped (Hufton)"] = {
1278873,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Untripped (Hufton)"] = {
1278874,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Untripped (Hufton)"] = {
1278875,
},
["[DNT] Create Area Trigger"] = {
1278876,
1284178,
},
["Indumentaria: Vestimentas de buzo profundo"] = {
1278883,
},
["Indumentaria: Vestiduras abundantes"] = {
1278884,
},
["[DNT] Chloe Test"] = {
1278885,
},
["Guía onírica"] = {
1278886,
1278914,
1292031,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["[DNT] Chloe Test 2"] = {
1278889,
},
["Tubería de energía: explosión"] = {
1278890,
},
["Desfile de Lunargenta copioso"] = {
1278895,
},
["Festín floreciente copioso"] = {
1278909,
},
["Cosmético de teletransporte de fuera de zona"] = {
1278911,
},
["Activador de fuera de zona"] = {
1278912,
},
["Mezcla quel'dorei copiosa"] = {
1278915,
},
["[DNT] Skip Eversong Intro - Flag Campaign"] = {
1278916,
},
["Celebración de Harandar copiosa"] = {
1278929,
},
["Aspecto de jugador"] = {
1278961,
},
["[DNT] Reuse"] = {
1278962,
},
["Aspecto de jugador de vehículo"] = {
1278966,
},
["Chirrido convulso"] = {
1278970,
},
["[DNT] Random Arcane Charge - Large"] = {
1278971,
},
["[DNT] Prop Hunt: Spellbreaker Outfit On Vehicle"] = {
1278973,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit On Vehicle"] = {
1278976,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit On Vehicle"] = {
1278977,
},
["[DNT] Loa Blessings - Hook"] = {
1278980,
},
["[DNT] Talking Head: ZA Scenario C2 S3"] = {
1278981,
},
["Establecer objetivo apoderado"] = {
1278993,
1297518,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Añadir ojo de Acherus"] = {
1278997,
},
["Añadir expositor de cirios del crisol"] = {
1278998,
},
["Añadir muñeco de entrenamiento Amani"] = {
1278999,
},
["Predicción Ley"] = {
1279026,
},
["[DNT] Housing - Treasure Spawned - Alliance"] = {
1279027,
},
["[DNT] Housing - Treasure Spawned - Horde"] = {
1279048,
},
["Barril energizado"] = {
1279049,
},
["[DNT] Cancel Treasure Aura - Horde"] = {
1279060,
},
["¡Fragmentos de Dundun!"] = {
1279071,
},
["Estandarte de la Hueste de la Devoración"] = {
1279076,
},
["[DNT] Force Resurrection"] = {
1279077,
},
["[DNT] Attack Ethereal"] = {
1279101,
1279105,
},
["Invocación de Ula"] = {
1279107,
},
["Túnel activo"] = {
1279108,
},
["Null Zone Ramp - Sound Only"] = {
1279111,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Hookshot Landing"] = {
1279113,
},
["Salto de Ula"] = {
1279114,
},
["[DNT] Altar Empowered"] = {
1279115,
1279116,
1279117,
1279119,
},
["Agonía purificada"] = {
1279118,
1285770,
1285772,
1285774,
1285775,
1289759,
1289788,
1290103,
1322419,
},
["Festín Ley"] = {
1279121,
},
["[DNT] Convert Accolade Fragments to Field Accolades"] = {
1279122,
},
["Mono de alquimia thalassiano"] = {
1279123,
},
["Gorro de chef thalassiano"] = {
1279124,
},
["Toca de encantador thalassiano"] = {
1279125,
},
["Capucha de herborista thalassiano"] = {
1279128,
},
["Hilos de sastre thalassiano"] = {
1279129,
},
["Channel: Confused Sleep (With Aggro Change) - Breath"] = {
1279139,
},
["Máscara compañera"] = {
1279144,
},
["Start Event + Cast Summon [DNT]"] = {
1279160,
},
["[DNT] Cancel Treasure Aura - Alliance"] = {
1279182,
},
["Caparazón de arenisca"] = {
1279185,
1279224,
1280163,
},
["Sadismo delicioso"] = {
1279189,
1279208,
1279211,
1279216,
},
["Convo if Condition Met [DNT]"] = {
1279192,
},
["[DNT] Hookshot Landing Knockback and Parachute"] = {
1279199,
},
["Activador de área de rampa"] = {
1279201,
},
["[DNT] Force Abandon Breadcrumb"] = {
1279210,
},
["[DNT] Hookshot"] = {
1279217,
},
["[DNT] 1. Maintain Skiff Summon"] = {
1279220,
1290761,
},
["[DNT] 2. Skiff Summon"] = {
1279222,
1290762,
},
["Cadáver soltado"] = {
1279223,
1279236,
1279240,
1279242,
},
["Allied Race Unlock Widget (DNT)"] = {
1279228,
},
["[DNT] Pick Up Basket"] = {
1279243,
},
["[DNT] Na'jini Back Explosives"] = {
1279245,
},
["Dominar el cosmos"] = {
1279247,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags"] = {
1279277,
},
["[DNT] Zandelvari"] = {
1279278,
1282671,
},
["[DNT] Tekkan's Mine"] = {
1279279,
},
["Añadir estufa élfica ornamental"] = {
1279319,
},
["Seguido por el mal"] = {
1279344,
},
["[DNT] Arcane Dome - Miniboss"] = {
1279349,
},
["Pesadilla invocada"] = {
1279350,
},
["Lugar de ritual"] = {
1279351,
},
["Centinela de forja de piedra"] = {
1279352,
},
["Tentáculos enloquecedores"] = {
1279353,
},
["Vinculación tóxica"] = {
1279357,
1279991,
1286190,
1309344,
},
["Teleport - Parhelion Plaza (DNT)"] = {
1279358,
},
["Teleport - Torment's Rise (DNT)"] = {
1279359,
},
["Teleport - The Darkway (DNT)"] = {
1279360,
1310169,
1310170,
1310171,
},
["Teleport - Shadowguard Point (DNT)"] = {
1279361,
},
["Teleport - Sunkiller Sanctum (DNT)"] = {
1279362,
},
["Teleport - The Gulf of Memory (DNT)"] = {
1279363,
},
["Teleport - The Grudge Pit (DNT)"] = {
1279364,
},
["Teleport - Atal'Aman (DNT)"] = {
1279365,
},
["Teleport - Twilight Crypts (DNT)"] = {
1279366,
},
["Teleport - Collegiate Calamity (DNT)"] = {
1279367,
},
["Teleport - The Shadow Enclave (DNT)"] = {
1279368,
},
["Teleport - Silvermoon City Delves Hub (DNT)"] = {
1279369,
},
["Aura genérica"] = {
1279370,
},
["[DNT] Dead Add Visual Area Trigger"] = {
1279372,
1279373,
},
["Añadir candelabro de llamazul Amani"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Añadir mesa cósmica ornamental"] = {
1279376,
},
["Añadir parrilla de hoguera del Ventajo"] = {
1279377,
},
["Añadir fardo de heno del Punto de la Fundadora"] = {
1279378,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Spawn Spell"] = {
1279381,
},
["[DNT] Voidling Progress"] = {
1279385,
},
["Añadir linterna de luz de vela de hierro"] = {
1279396,
},
["Beast Master Warning [DNT]"] = {
1279398,
},
["[DNT] Lootable Offering Visual"] = {
1279403,
},
["[DNT] Start Convo"] = {
1279406,
},
["Presencia maldita"] = {
1279409,
1282280,
1303790,
},
["Temporizador de Enfurecer"] = {
1279411,
},
["[DNT]Start"] = {
1279415,
1279416,
},
["[DNT] FlyChannelCastOmni"] = {
1279421,
},
["Llevando el fármaco fúngico"] = {
1279438,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["Cosmetic - TRIBUTE - Jeff Liu - Jheff's Fel Soul Shards [DNT]"] = {
1279442,
},
["Fármaco fúngico"] = {
1279443,
},
["Técnica secreta mejorada"] = {
1279444,
},
["[DNT] Teleport Conditional"] = {
1279445,
},
["[DNT] Landlord Shield Attach"] = {
1279457,
},
["Carrerón Lanza Negra"] = {
1279458,
},
["Iris del olvido"] = {
1279463,
1280914,
1282016,
1282017,
1286407,
},
["[DNT] Cancel Scrying Auras + Leave Vehicle"] = {
1279465,
},
["[DNT] Marker"] = {
1279466,
},
["[DNT] Flag Optional Objectives"] = {
1279501,
},
["Métodos de Niskara"] = {
1279510,
},
["Alimentar al Vacío"] = {
1279511,
1299724,
},
["Astillaestrellas"] = {
1279512,
1279581,
1281466,
1281473,
1282441,
1285510,
},
["[DNT] Flag Level Up Campaign"] = {
1279520,
1279948,
},
["Contrato ocular"] = {
1279521,
},
["Después de Arator"] = {
1279525,
},
["[DNT] Arcane Dome - Summoned Collision"] = {
1279583,
},
["8438"] = {
1279585,
},
["Bifurcación"] = {
1279590,
1279592,
1279624,
},
["[DNT] Arcane Dome - Miniboss - Summoned Collision"] = {
1279595,
},
["Runa de Orbes tocados por el Vacío"] = {
1279596,
1286690,
1286716,
1286721,
1287255,
1287256,
1287257,
1287258,
1287285,
1287286,
1287287,
1287288,
1287289,
},
["Runa de Autoalivio"] = {
1279603,
1287908,
},
["Runa de Caparazón contaminado por el Vacío"] = {
1279604,
1287955,
},
["Runa de Reflejos de lince"] = {
1279605,
1287978,
},
["Runa de Poder crítico"] = {
1279609,
1287772,
},
["Runa de Celeridad ardiente"] = {
1279610,
1287774,
},
["Runa de Astucia magistral"] = {
1279612,
1287771,
},
["Runa del guerrero versátil"] = {
1279613,
1287770,
},
["Runa de Sobrecarga"] = {
1279614,
},
["Runa de Energía residual"] = {
1279615,
},
["Runa de ecos"] = {
1279616,
1289063,
1303048,
1303071,
},
["[DNT] Bounds"] = {
1279617,
},
["[DNT] Toss Battery - Impact Step Credit Check"] = {
1279618,
},
["Algo que decir"] = {
1279619,
},
["Cosmetic - Arcane Teleport In"] = {
1279621,
1295591,
},
["Reflejo sangriento"] = {
1279633,
1279656,
},
["Jin'dan dice"] = {
1279658,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Añadir pozo de agua élfico elegante"] = {
1279661,
},
["Añadir establo de jardín exuberante"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Añadir vela popular purificada"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Lancero de las Sombras"] = {
1279668,
},
["Protocolo defensivo"] = {
1279669,
1283770,
},
["Añadir tótem territorial Amani"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Añadir saco de dormir de los elfos del Vacío abierto"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Añadir cerca dorada de explorador luminoso"] = {
1279674,
},
["Llevando una célula de maná sobrecargada"] = {
1279687,
1279689,
1282371,
1283545,
},
["Hidratando"] = {
1279690,
1280336,
1283404,
},
["Generación de portal"] = {
1279693,
},
["Portal a las Tierras de la Peste del Oeste"] = {
1279696,
},
["[DNT] Skip Midnight Intro - Flag Campaign - No Teleport"] = {
1279707,
},
["Añublo de la cámara"] = {
1279708,
},
["[DNT] Soridormi Skip Fx"] = {
1279709,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Spawn Spell"] = {
1279712,
},
["12.1 Delves - All - Fungal Pharmacon: Spawn Spell"] = {
1279713,
},
["Objetivo de torretas de la Tormenta del Vacío"] = {
1279714,
1279716,
},
["Grof sobre Zul'jan"] = {
1279718,
},
["[DNT] Create Rune Object"] = {
1279720,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Summon"] = {
1279722,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Team Hide Time"] = {
1279723,
},
["[DNT] Flavor - Holding Rubble"] = {
1279724,
1283078,
},
["[DNT] Boss Room"] = {
1279731,
1280876,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spell Visual"] = {
1279734,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell"] = {
1279749,
},
["Tokka sobre los desaparecidos"] = {
1279759,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [1] NO WORLD TEXT"] = {
1279762,
},
["Fuegos artificiales de la puerta de la carrera"] = {
1279765,
},
["Maldición del colmillo"] = {
1279766,
},
["[DNT] Conditional Event"] = {
1279771,
1279773,
1279956,
},
["[DNT] Tum Ook Rejected"] = {
1279772,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU WIN"] = {
1279774,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU LOST"] = {
1279775,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - IT'S A TIE"] = {
1279778,
},
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["Maintain Aura: Farstrider Scout [DNT]"] = {
1279780,
},
["Mensaje urgente de explorador errante"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["Paracaídas ganchomóvil"] = {
1279801,
},
["Canalizar: Estrangular"] = {
1279803,
},
["Necro Explosion - Destroyed [DNT]"] = {
1279804,
},
["Orweyna's Beam [DNT]"] = {
1279806,
},
["Liadrin's Beam [DNT]"] = {
1279807,
},
["KC: Scroll Collected (DNT)"] = {
1279808,
},
["Mara'kor dice"] = {
1279814,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_Spear01.m2"] = {
1279815,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_Barracks_WoodBenchSmall.M2"] = {
1279816,
},
["[DNT]Player Check"] = {
1279817,
},
["[DNT]Player Check Ping"] = {
1279818,
},
["Cancelar aura bloqueadora"] = {
1279821,
},
["[DNT] emote proc aura"] = {
1279913,
1282574,
},
["[DNT] emote ping"] = {
1279914,
},
["[DNT] Damaged Fence Visuals"] = {
1279915,
},
["[DNT] Interact Sparkles (<20 yds)"] = {
1279916,
},
["[DNT] Skip Midnight Intro - Push Adventuring Quest"] = {
1279932,
},
["Inspiración ancestral"] = {
1279935,
},
["Portal a la Carrera Lanza Negra"] = {
1279936,
},
["[DNT] Soridormi Lounging"] = {
1279937,
},
["Haranir - WA Carry Vine (Upper Body Anim Kit) [DNT]"] = {
1279943,
},
["[DNT] Intro Skip - Soridormi - Cover"] = {
1279944,
},
["[DNT] Level Up Skip - Soridormi - Cover"] = {
1279946,
},
["Recuperar concentradores de líneas Ley para activar"] = {
1279951,
},
["Extracción cartilaginosa"] = {
1279953,
1287683,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
},
["Tesoros de las zonas profundas"] = {
1279964,
},
["Cataplasma desintoxicante"] = {
1279975,
},
["Enter Follower Dungeon [DNT]"] = {
1279984,
},
["Seed of Corruption Is Out [DNT]"] = {
1279998,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Your Hide Time"] = {
1279999,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - TagsTest"] = {
1280000,
},
["[DNT] Orweyna Healing"] = {
1280005,
},
["Arcoíris"] = {
1280007,
1280077,
1280149,
},
["Sit (Chair) + Floating Wine [DNT]"] = {
1280014,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags - Your Personal"] = {
1280019,
},
["Pegamento para llave de arca"] = {
1280020,
},
["Player Checker [DNT]"] = {
1280025,
1280026,
},
["Caparazón cósmico"] = {
1280035,
},
["[DNT] Venom  Creation - Fire"] = {
1280037,
},
["Hemoexpulsión"] = {
1280039,
1298582,
},
["Traicionar mentor"] = {
1280042,
},
["Fisura caótica"] = {
1280051,
1280054,
1280055,
1280224,
},
["Invocación - Ulan"] = {
1280056,
1280072,
1280094,
1289574,
},
["Play StayAwhile LOA - 2 [DNT]"] = {
1280058,
},
["Play StayAwhile LOA - 1 [DNT]"] = {
1280059,
},
["Enter Follower Dungeon - Maisara Caverns [DNT]"] = {
1280060,
},
["Misiles divinos"] = {
1280062,
},
["Corredor Lanza Negra"] = {
1280078,
1280079,
},
["Carga magnetostática"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["Bendiciones"] = {
1280098,
},
["Alentando tropas"] = {
1280103,
},
["Fragmento descomunal"] = {
1280106,
1280107,
1280113,
1280119,
1280125,
},
["[DNT] Fixate on Pit"] = {
1280108,
1280111,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Stuns - Your Personal"] = {
1280110,
},
["Solo la cabeza"] = {
1280114,
},
["[DNT] Talking Head: Scenario C2 S3"] = {
1280123,
},
["Rastro arcoíris"] = {
1280126,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell, Large"] = {
1280129,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 5 stacks)"] = {
1280141,
},
["[DNT] Venom  Creation - Shadow"] = {
1280142,
},
["Familiar de llamas de Ofi"] = {
1280143,
},
["Invocar familiar de llamas de Ofi"] = {
1280144,
},
["Hover Bob [DNT]"] = {
1280145,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 10  stacks)"] = {
1280148,
},
["Sanación de chamán Amani"] = {
1280151,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 20  stacks)"] = {
1280152,
},
["Extracción cartilaginosa (versión de máscara)"] = {
1280153,
},
["Marcar máscara de Ofi"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["Choque cáustico"] = {
1280161,
1280534,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["Augurio abundante"] = {
1280165,
},
["Pergamino trol de giro arcoíris"] = {
1280169,
},
["Giro arcoíris"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["Charco de veneno de Ula'tek"] = {
1280182,
},
["Erosionado"] = {
1280187,
},
["Ráfaga maligna"] = {
1280189,
1280199,
1286872,
},
["A por ella..."] = {
1280190,
},
["Zul'jan - Poscinemática"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["Gracia saltarina"] = {
1280206,
1280207,
1280208,
1280209,
1280210,
1284987,
1284989,
},
["Añadir espejo élfico purificado"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["[DNT] Have Bees"] = {
1280272,
},
["Destellos florales"] = {
1280273,
},
["[DNT] Need Bees"] = {
1280277,
},
["[DNT] Bee Hint"] = {
1280279,
},
["Iniciar movimiento"] = {
1280280,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Periodic > Missile > Summon"] = {
1280283,
},
["[DNT] Magnostatic Charge Share (current target - 5 stacks)"] = {
1280284,
},
["Línea de bruma"] = {
1280297,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Añadir estandarte los Cinco Albores"] = {
1280311,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Añadir monolito ritual de Ula'tek"] = {
1280314,
},
["Añadir enfoque de erudita ponzoñosa"] = {
1280315,
},
["[DNT] Murloc Wave Mythic"] = {
1280321,
},
["[DNT]Summon 5 Mythic"] = {
1280323,
},
["[DNT]Summon mythic fish"] = {
1280324,
},
["Renombre con la Tribu Amani"] = {
1280327,
},
["Renombre con los Hara'ti"] = {
1280328,
},
["Renombre con la Singularidad"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["Portal a la Gran Carrera de Gnomeregan"] = {
1280335,
},
["Test Item [DNT] - Apply Poison - DISPEL TYPE"] = {
1280385,
},
["[DNT] Bloodied Corpse"] = {
1280391,
},
["Test Item [DNT] - If X is poisoned"] = {
1280395,
},
["Spell Visual"] = {
1280396,
},
["Test Item [DNT] - While X is poisoned - Buff"] = {
1280397,
},
["Test Item [DNT] - While X is poisoned"] = {
1280398,
},
["Trizado del alba"] = {
1280401,
},
["Test Item [DNT] - When X is poisoned - DISPEL TYPE and Label Script"] = {
1280402,
},
["Test Item [DNT] - Apply Poison - Label"] = {
1280403,
},
["Test Item [DNT] - When X is poisoned - Label"] = {
1280404,
},
["Babaexplosión"] = {
1280415,
1280422,
},
["Test Item [DNT] - Dispelling a poison from X - DISPEL TYPE"] = {
1280416,
},
["Test Item [DNT] - Dispelling a poison from X - Label"] = {
1280417,
},
["Test Item [DNT] - When X has poison dispelled - Dummy Tracker"] = {
1280420,
},
["Test Item [DNT] - When X has poison dispelled"] = {
1280421,
},
["[DNT] Construction Placement Visual State with Requirement Calls"] = {
1280426,
},
["Silenciamiento neural"] = {
1280436,
},
["Aviso de jefe - Crítico"] = {
1280439,
},
["Aviso de jefe - Intermedio"] = {
1280440,
},
["Aviso de jefe - Leve"] = {
1280441,
},
["[DNT] Charter Complete"] = {
1280446,
},
["Proyector gnomático"] = {
1280448,
1280615,
},
["[DNT] Grant Kill Credit To Self - Turn in Hen"] = {
1280450,
},
["jktest1a"] = {
1280454,
},
["Aprender Buscar madera"] = {
1280456,
},
["Fauces aprisionadoras"] = {
1280458,
1280459,
1280463,
1280464,
1283925,
1283971,
},
["Listo para girar"] = {
1280462,
},
["Giro de trol"] = {
1280465,
},
["[DNT] slip ping - current target"] = {
1280466,
},
["Mood - Inky Blackness [DNT]"] = {
1280480,
},
["Conducto de Xoroth"] = {
1280482,
},
["[DNT] Construction Area Trigger [Special Action Button]"] = {
1280489,
},
["¡A construir!"] = {
1280491,
1280869,
1280884,
},
["[DNT] Construction Special Action Aura"] = {
1280492,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain02.M2"] = {
1280493,
},
["Añadir vela kaldorei purificada"] = {
1280494,
},
["[DNT] Mood Decor - NONE"] = {
1280495,
},
["[DNT] Mood Decor - 1 - Inky Black"] = {
1280496,
},
["[DNT] Mood Decor - 2 - Stinky Bright"] = {
1280497,
},
["[DNT] Mood Decor Player Choice"] = {
1280498,
},
["Mood - Stinky Brightness [DNT]"] = {
1280499,
},
["Void-Festered Wounds [DNT]"] = {
1280528,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Waves - Caustic Crush: Area Trigger + Sound"] = {
1280535,
},
["Capa de contrabandista"] = {
1280541,
},
["Mantón de agente de Lunargenta"] = {
1280542,
},
["Manteo de explorador"] = {
1280543,
},
["Protector bordado de errante"] = {
1280544,
},
["Manteo templado en sangre"] = {
1280545,
},
["Sudario de rompechizos"] = {
1280546,
},
["Pulir arma"] = {
1280547,
},
["Vanguardia de la Luz"] = {
1280554,
},
["Baúl de suministros"] = {
1280556,
},
["Mohopié despreciable"] = {
1280560,
},
["Construcción improvisada"] = {
1280562,
},
["[DNT] BCT Lines"] = {
1280567,
},
["Prueba eliminar Caparazón cósmico"] = {
1280588,
},
["[DNT] Cosmetic - Anim Kit"] = {
1280589,
},
["Area Trigger + Spell Visual"] = {
1280593,
},
["Jarra de taberna"] = {
1280595,
},
["[DNT] Endeavor Available - Alliance"] = {
1280596,
},
["[DNT] Endeavor Available - Horde"] = {
1280597,
},
["Salud reducida"] = {
1280600,
},
["Proyección gnómica"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["Atavío del compendio Platasol"] = {
1280609,
},
["Teletransporte de mojo"] = {
1280612,
},
["[DNT] Gnome More Please"] = {
1280620,
},
["Alex Test Aura [DNT]"] = {
1280621,
},
["Taza sencilla"] = {
1280627,
},
["[DNT] Fall"] = {
1280628,
},
["Buceador - CANCELAR/REESTABLECER puntos"] = {
1280630,
},
["¡Listo para explotar!"] = {
1280640,
},
["¡Poder de gnomo!"] = {
1280642,
1283443,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Salva enervante"] = {
1280659,
},
["Presencia miradaoscura"] = {
1280663,
},
["[DNT] Mood Decor - 3 - Sunset"] = {
1280671,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Hold Mug [DNT]"] = {
1280730,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Drink [DNT]"] = {
1280731,
},
["Mood - Sunset [DNT]"] = {
1280732,
},
["Blindaje abisal"] = {
1280733,
1280940,
},
["Barniz galáctico de conquistador"] = {
1280759,
},
["Laca galáctica de conquistador"] = {
1280764,
},
["Frío glacial"] = {
1280779,
},
["Trizado glacial"] = {
1280780,
},
["[DNT] Mood Decor - 4 - Midnight"] = {
1280782,
},
["Mood - Midnight [DNT]"] = {
1280783,
},
["[DNT] Random Chat - Targeted - Positive"] = {
1280798,
},
["[DNT] Ook Off"] = {
1280822,
},
["[DNT] Tum Ook Transform"] = {
1280823,
},
["[DNT] Frustrated"] = {
1280824,
},
["[DNT] Recently Rejected Tum"] = {
1280825,
},
["[dnt] Surge Visuals"] = {
1280847,
},
["Añadir hebras de heno sueltas"] = {
1280848,
},
["Cáliz sofisticado"] = {
1280849,
},
["Pichel pesado"] = {
1280850,
},
["Bandeja de bambú"] = {
1280851,
},
["Furia de la madre sierpe"] = {
1280852,
1282454,
},
["Queso decorativo"] = {
1280855,
},
["Cadáver infectado de esporas"] = {
1280864,
1280883,
},
["Escrito de historiador"] = {
1280865,
},
["[DNT] Drowned"] = {
1280867,
},
["Secuestrar taumaturgo"] = {
1280870,
},
["Flujo tóxico"] = {
1280871,
1280881,
1286982,
1286984,
1289523,
1289543,
1289553,
1291440,
1291497,
},
["Regeneración del Vacío"] = {
1280880,
},
["[DNT] Boss Defeated"] = {
1280890,
},
["[DNT]Remove trigger"] = {
1280894,
},
["[DNT] End the Phase"] = {
1280898,
},
["[DNT] Hanging"] = {
1280899,
1280932,
},
["[DNT] One Health"] = {
1280900,
},
["[DNT] Noot Mounts"] = {
1280901,
},
["[DNT] Vines"] = {
1280902,
1280903,
1280933,
1280944,
1280945,
},
["Apuesta de depredador"] = {
1280905,
},
["Espuma salada asfixiante"] = {
1280907,
1281536,
1281537,
1281540,
1281542,
1281544,
1281663,
1293473,
},
["[DNT]Despicable Putristalk"] = {
1280909,
},
["Añadir trofeo argénteo de vencedor de la Falla Onírica"] = {
1280916,
},
["Añadir trofeo argénteo de vencedor de Marcha a Quel'Danas"] = {
1280917,
},
["Herida de hoja de las Sombras"] = {
1280919,
},
["[DNT] On Complete"] = {
1280920,
},
["Update Zone Aura [DNT]"] = {
1280921,
},
["Bendición de vigor"] = {
1280923,
1280924,
1280925,
1286273,
},
["Precipitaciones ligeras"] = {
1280926,
},
["[DNT] Build! Special Action Highlight"] = {
1280927,
},
["Manual de entrenamiento de los Caballeros de sangre"] = {
1280929,
},
["Tratado de escudero de la Mano de Plata"] = {
1280930,
},
["Paso serpenteante"] = {
1280936,
},
["[DNT] Construction Area Trigger [Empty]"] = {
1280937,
},
["[DNT] Bound"] = {
1280941,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
},
["Eagle Glyph Green [DNT]"] = {
1280943,
},
["[DNT] Create Conversation Trigger"] = {
1280947,
},
["Wave Event Convo A [DNT]"] = {
1280948,
},
["Jarra imperial"] = {
1280950,
},
["[DNT] Strangulate"] = {
1280954,
},
["[DNT]Despawn Visual"] = {
1280955,
},
["[DNT] Talking Head: ZA Scenario C4 S3"] = {
1280956,
},
["[DNT] Vine Strangle"] = {
1280957,
},
["[DNT] Kill Self"] = {
1280959,
},
["Maestría de actitudes"] = {
1280961,
},
["Añadir aguja recia"] = {
1280962,
},
["Añadir aguja elegante"] = {
1280964,
},
["Añadir chimenea extravagante"] = {
1280965,
},
["Añadir chimenea acampanada"] = {
1280966,
},
["Añadir chimenea con alas recia"] = {
1280967,
},
["Añadir chimenea regia"] = {
1280968,
},
["Añadir chimenea con alas"] = {
1280969,
},
["Añadir buhardilla abovedada"] = {
1280970,
},
["Añadir buhardilla regia"] = {
1280971,
},
["Añadir ventana de fénix regia"] = {
1280972,
},
["Añadir ventana de fénix abovedada"] = {
1280973,
},
["Añadir entrada sobria"] = {
1280974,
},
["Añadir entrada grandiosa"] = {
1280975,
},
["Añadir entrada elegante"] = {
1280976,
},
["Añadir tejado abovedado"] = {
1280977,
1280984,
1280991,
1281073,
1281074,
1281075,
1281078,
1281081,
1281087,
1281088,
1281089,
1281090,
1281091,
1281107,
1281108,
1281109,
1281110,
1281111,
},
["Añadir grabado"] = {
1280978,
1280989,
1280990,
},
["Añadir tejado con facetas"] = {
1280979,
1280985,
1280994,
1281066,
1281067,
1281068,
1281071,
1281072,
1281082,
1281083,
1281084,
1281085,
1281086,
1281102,
1281103,
1281104,
1281105,
1281106,
},
["Añadir artesano"] = {
1280980,
1280986,
1280995,
},
["Añadir arcos"] = {
1280981,
1280987,
1280993,
},
["Añadir tejado escalonado"] = {
1280982,
1280983,
1281003,
1281061,
1281062,
1281063,
1281064,
1281065,
1281092,
1281093,
1281094,
1281095,
1281096,
1281097,
1281098,
1281099,
1281100,
1281101,
},
["Añadir ventana afiligranada"] = {
1280996,
},
["Añadir ventana con jardinera"] = {
1280997,
},
["Añadir ventana con alas"] = {
1280998,
},
["Añadir buhardilla elegante"] = {
1280999,
},
["Añadir aguja sencilla"] = {
1281000,
},
["Añadir aguja con facetas"] = {
1281001,
},
["Añadir aguja arqueada"] = {
1281002,
},
["Añadir ventana de fénix abovedada - Ciruela"] = {
1281004,
},
["Añadir ventana de fénix regia - Ciruela"] = {
1281005,
},
["Añadir ventana de fénix abovedada - Carbón"] = {
1281006,
},
["Añadir ventana de fénix regia - Carbón"] = {
1281007,
},
["Añadir ventana de fénix abovedada - Esmeralda"] = {
1281008,
},
["Añadir ventana de fénix regia - Esmeralda"] = {
1281009,
},
["Añadir ventana de fénix abovedada - Océano"] = {
1281011,
},
["Añadir ventana de fénix regia - Océano"] = {
1281012,
},
["Taza tosca"] = {
1281013,
},
["Añadir ventana de fénix abovedada - Zafiro"] = {
1281014,
},
["Añadir ventana de fénix regia - Zafiro"] = {
1281015,
},
["Añadir buhardilla regia - Ciruela"] = {
1281016,
},
["Añadir buhardilla regia - Carbón"] = {
1281017,
},
["Añadir buhardilla regia - Esmeralda"] = {
1281018,
},
["Añadir buhardilla regia - Océano"] = {
1281019,
},
["Añadir buhardilla regia - Zafiro"] = {
1281020,
},
["Añadir aguja arqueada - Ciruela"] = {
1281021,
},
["Añadir aguja arqueada - Carbón"] = {
1281022,
},
["Añadir aguja arqueada - Esmeralda"] = {
1281023,
},
["Añadir aguja arqueada - Océano"] = {
1281024,
},
["Añadir aguja arqueada - Zafiro"] = {
1281025,
},
["Añadir buhardilla elegante - Ciruela"] = {
1281027,
},
["Añadir buhardilla abovedada - Ciruela"] = {
1281028,
},
["Añadir buhardilla elegante - Carbón"] = {
1281029,
},
["Añadir buhardilla abovedada - Carbón"] = {
1281030,
},
["Añadir buhardilla elegante - Esmeralda"] = {
1281031,
},
["Añadir buhardilla abovedada - Esmeralda"] = {
1281032,
},
["Añadir buhardilla elegante - Océano"] = {
1281033,
},
["Añadir buhardilla abovedada - Océano"] = {
1281034,
},
["Añadir buhardilla elegante - Zafiro"] = {
1281035,
},
["Añadir buhardilla abovedada - Zafiro"] = {
1281036,
},
["Añadir aguja sencilla - Ciruela"] = {
1281038,
},
["Añadir aguja con facetas - Ciruela"] = {
1281039,
},
["Añadir aguja recia - Ciruela"] = {
1281040,
},
["Añadir aguja elegante - Ciruela"] = {
1281041,
},
["Añadir aguja sencilla - Carbón"] = {
1281042,
},
["Añadir aguja con facetas - Carbón"] = {
1281043,
},
["Añadir aguja recia - Carbón"] = {
1281044,
},
["Añadir aguja elegante - Carbón"] = {
1281045,
},
["Añadir aguja sencilla - Esmeralda"] = {
1281046,
},
["Añadir aguja con facetas - Esmeralda"] = {
1281047,
},
["Prole de aladía"] = {
1281048,
},
["Añadir aguja recia - Esmeralda"] = {
1281049,
},
["Añadir aguja elegante - Esmeralda"] = {
1281050,
},
["Añadir aguja sencilla - Océano"] = {
1281051,
},
["Añadir aguja con facetas - Océano"] = {
1281052,
},
["Añadir aguja recia - Océano"] = {
1281053,
},
["Añadir aguja elegante - Océano"] = {
1281054,
},
["Añadir aguja sencilla - Zafiro"] = {
1281056,
},
["Añadir aguja con facetas - Zafiro"] = {
1281057,
},
["Añadir aguja recia - Zafiro"] = {
1281058,
},
["Añadir aguja elegante - Zafiro"] = {
1281060,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones01.M2"] = {
1281076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones02.M2"] = {
1281077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones03.M2"] = {
1281079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones04.M2"] = {
1281080,
},
["Añadir entrada elegante - Ciruela"] = {
1281112,
},
["Añadir entrada elegante - Carbón"] = {
1281113,
},
["Añadir entrada elegante - Esmeralda"] = {
1281114,
},
["Añadir entrada elegante - Océano"] = {
1281115,
},
["Añadir entrada elegante - Zafiro"] = {
1281116,
},
["Añadir entrada grandiosa - Ciruela"] = {
1281117,
},
["Añadir entrada grandiosa - Carbón"] = {
1281118,
},
["Añadir entrada grandiosa - Esmeralda"] = {
1281119,
},
["Añadir entrada grandiosa - Océano"] = {
1281120,
},
["Añadir entrada grandiosa - Zafiro"] = {
1281121,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Añadir chimenea de piedra - Nuez moscada"] = {
1281125,
},
["Añadir chimenea de piedra - Óxido"] = {
1281126,
},
["Añadir chimenea de piedra - Océano"] = {
1281127,
},
["Añadir chimenea de piedra - Mostaza"] = {
1281128,
},
["Añadir chimenea de piedra - Bosque"] = {
1281129,
},
["Añadir entrada de chatarra - Nuez moscada"] = {
1281130,
},
["Añadir entrada de chatarra - Óxido"] = {
1281132,
},
["Añadir entrada de chatarra - Océano"] = {
1281133,
},
["Añadir entrada de chatarra - Mostaza"] = {
1281134,
},
["Añadir entrada de chatarra - Bosque"] = {
1281135,
},
["Añadir entrada de puente levadizo - Óxido"] = {
1281136,
},
["Añadir entrada de puente levadizo - Nuez moscada"] = {
1281137,
},
["Añadir entrada de puente levadizo - Océano"] = {
1281138,
},
["Añadir entrada de puente levadizo - Mostaza"] = {
1281139,
},
["Añadir entrada de puente levadizo - Bosque"] = {
1281140,
},
["Añadir entrada cubierta - Nuez moscada"] = {
1281141,
},
["Añadir entrada cubierta - Óxido"] = {
1281142,
},
["Añadir entrada cubierta - Océano"] = {
1281143,
},
["Añadir entrada cubierta - Mostaza"] = {
1281144,
},
["Añadir entrada cubierta - Bosque"] = {
1281145,
},
["Añadir forestal"] = {
1281146,
1281149,
1281152,
},
["Añadir adornado"] = {
1281147,
1281150,
1281153,
},
["Añadir piedra"] = {
1281148,
1281151,
1281154,
},
["Añadir chimenea forestal - Violeta"] = {
1281155,
},
["Añadir chimenea forestal - Nuez moscada"] = {
1281156,
},
["Añadir chimenea forestal - Bosque"] = {
1281157,
},
["Añadir chimenea forestal - Ciruela"] = {
1281158,
},
["Añadir chimenea forestal - Océano"] = {
1281159,
},
["Añadir chimenea forestal - Ocre"] = {
1281160,
},
["Añadir chimenea de reliquia alta - Violeta"] = {
1281161,
},
["Añadir chimenea de reliquia alta - Nuez moscada"] = {
1281162,
},
["Añadir chimenea de reliquia alta - Bosque"] = {
1281163,
},
["Añadir chimenea de reliquia alta - Ciruela"] = {
1281164,
},
["Añadir chimenea de reliquia alta - Océano"] = {
1281165,
},
["Añadir chimenea de reliquia alta - Ocre"] = {
1281166,
},
["Añadir chimenea rústica - Violeta"] = {
1281167,
},
["Añadir chimenea rústica - Nuez moscada"] = {
1281168,
},
["Añadir chimenea rústica - Bosque"] = {
1281169,
},
["Añadir chimenea rústica - Ciruela"] = {
1281170,
},
["Añadir chimenea rústica - Océano"] = {
1281171,
},
["Añadir chimenea rústica - Ocre"] = {
1281172,
},
["Añadir chimenea con adornos - Violeta"] = {
1281173,
},
["Añadir chimenea con adornos - Nuez moscada"] = {
1281174,
},
["Añadir chimenea con adornos - Bosque"] = {
1281175,
},
["Añadir chimenea con adornos - Ciruela"] = {
1281176,
},
["Añadir chimenea con adornos - Océano"] = {
1281177,
},
["Criticidad"] = {
1281178,
1281184,
1284702,
},
["Añadir chimenea con adornos - Ocre"] = {
1281179,
},
["Añadir chimenea de reliquia baja - Violeta"] = {
1281180,
},
["Añadir chimenea de reliquia baja - Nuez moscada"] = {
1281181,
},
["Añadir chimenea de reliquia baja - Bosque"] = {
1281182,
},
["Añadir chimenea de reliquia baja - Ciruela"] = {
1281183,
},
["Añadir chimenea de reliquia baja - Océano"] = {
1281185,
},
["Añadir chimenea de reliquia baja - Ocre"] = {
1281186,
},
["Añadir entrada forestal - Violeta"] = {
1281187,
},
["Añadir entrada forestal - Nuez moscada"] = {
1281188,
},
["Añadir entrada forestal - Bosque"] = {
1281189,
},
["Añadir entrada forestal - Ocre"] = {
1281190,
},
["Añadir entrada forestal - Ciruela"] = {
1281191,
},
["Añadir entrada forestal - Océano"] = {
1281192,
},
["Añadir entrada con adornos - Violeta"] = {
1281193,
},
["Añadir entrada con adornos - Nuez moscada"] = {
1281195,
},
["Añadir entrada con adornos - Bosque"] = {
1281196,
},
["Añadir entrada con adornos - Ocre"] = {
1281197,
},
["Añadir entrada con adornos - Ciruela"] = {
1281198,
},
["Añadir entrada con adornos - Océano"] = {
1281199,
},
["Añadir entrada rústica - Violeta"] = {
1281200,
},
["Añadir entrada rústica - Nuez moscada"] = {
1281201,
},
["Añadir entrada rústica - Bosque"] = {
1281202,
},
["Añadir entrada rústica - Ocre"] = {
1281203,
},
["Añadir entrada rústica - Ciruela"] = {
1281204,
},
["Añadir entrada rústica - Océano"] = {
1281205,
},
["Añadir tejado forestal"] = {
1281206,
1281207,
1281208,
1281209,
1281210,
1281211,
1281224,
1281225,
1281226,
1281227,
1281228,
1281229,
1281242,
1281244,
1281245,
1281246,
1281247,
1281248,
},
["Añadir tejado con adornos"] = {
1281212,
1281213,
1281214,
1281215,
1281216,
1281217,
1281230,
1281231,
1281232,
1281233,
1281234,
1281235,
1281249,
1281250,
1281251,
1281252,
1281253,
1281254,
},
["Añadir tejado rústico"] = {
1281218,
1281219,
1281220,
1281221,
1281222,
1281223,
1281236,
1281237,
1281238,
1281239,
1281240,
1281241,
1281255,
1281256,
1281257,
1281258,
1281259,
1281260,
},
["Añadir buhardilla forestal - Violeta"] = {
1281261,
},
["Añadir buhardilla forestal - Nuez moscada"] = {
1281262,
},
["Añadir buhardilla forestal - Bosque"] = {
1281263,
},
["Añadir buhardilla forestal - Ocre"] = {
1281264,
},
["Añadir buhardilla forestal - Ciruela"] = {
1281265,
},
["Añadir buhardilla forestal - Océano"] = {
1281266,
},
["Añadir buhardilla de reliquias"] = {
1281267,
},
["Añadir buhardilla con adornos - Violeta"] = {
1281268,
},
["Añadir buhardilla con adornos - Nuez moscada"] = {
1281269,
},
["Añadir buhardilla con adornos - Bosque"] = {
1281270,
},
["Añadir buhardilla con adornos - Ocre"] = {
1281271,
},
["Añadir buhardilla con adornos - Ciruela"] = {
1281272,
},
["Añadir buhardilla con adornos - Océano"] = {
1281273,
},
["Añadir torre forestal - Violeta"] = {
1281274,
},
["Añadir torre forestal - Nuez moscada"] = {
1281275,
},
["Añadir torre forestal - Bosque"] = {
1281276,
},
["Añadir torre forestal - Ocre"] = {
1281277,
},
["Añadir torre forestal - Ciruela"] = {
1281278,
},
["Añadir torre forestal - Océano"] = {
1281279,
},
["Añadir torre de madera con adornos - Violeta"] = {
1281280,
},
["Añadir torre de madera con adornos - Nuez moscada"] = {
1281281,
},
["Añadir torre de madera con adornos - Bosque"] = {
1281282,
},
["Añadir torre de madera con adornos - Ocre"] = {
1281283,
},
["Añadir torre de madera con adornos - Ciruela"] = {
1281284,
},
["Añadir torre de madera con adornos - Océano"] = {
1281285,
},
["Añadir torre de piedra rústica - Violeta"] = {
1281286,
},
["Añadir torre de piedra rústica - Nuez moscada"] = {
1281287,
},
["Añadir torre de piedra rústica - Bosque"] = {
1281288,
},
["Añadir torre de piedra rústica - Ocre"] = {
1281289,
},
["Añadir torre de piedra rústica - Ciruela"] = {
1281290,
},
["Añadir torre de piedra rústica - Océano"] = {
1281291,
},
["Añadir torre de madera rústica - Violeta"] = {
1281292,
},
["Añadir torre de madera rústica - Nuez moscada"] = {
1281293,
},
["Añadir torre de madera rústica - Bosque"] = {
1281294,
},
["Añadir torre de madera rústica - Ocre"] = {
1281295,
},
["Añadir torre de madera rústica - Ciruela"] = {
1281296,
},
["Añadir torre de madera rústica - Océano"] = {
1281297,
},
["Añadir torre de piedra con adornos - Violeta"] = {
1281298,
},
["Añadir torre de piedra con adornos - Nuez moscada"] = {
1281299,
},
["Bramido de Nalorakk"] = {
1281300,
},
["Añadir torre de piedra con adornos - Bosque"] = {
1281301,
},
["Añadir torre de piedra con adornos - Ocre"] = {
1281302,
},
["Añadir torre de piedra con adornos - Ciruela"] = {
1281303,
},
["Añadir torre de piedra con adornos - Océano"] = {
1281304,
},
["Añadir ventana forestal"] = {
1281305,
},
["Añadir ventana de reliquias"] = {
1281306,
},
["Añadir ventana arqueada"] = {
1281307,
},
["Añadir ventana de celosía"] = {
1281308,
},
["Añadir ventana con adornos"] = {
1281309,
},
["[no visual][DNT] Target by iceGround within 30s"] = {
1281310,
},
["[no visual][DNT] Target by Calling within 30s"] = {
1281311,
},
["[no visual][DNT] Target by mythic bubble within 30s"] = {
1281312,
},
["Pichel de beber"] = {
1281320,
},
["Añadir hebras de heno dispersas"] = {
1281321,
},
["Añadir hebras de heno ventosas"] = {
1281322,
},
["Añadir hebras de heno pisoteadas"] = {
1281323,
},
["Añadir farol del Punto de la Fundadora con soporte"] = {
1281324,
},
["Añadir farol de taberna montado"] = {
1281325,
},
["[DNT] After Teleport - Maintain Summon"] = {
1281327,
1281497,
},
["Receptáculo oxidado"] = {
1281328,
},
["Adorno ilusorio conjurado: Luz floreciente"] = {
1281332,
},
["Adorno ilusorio conjurado: Abrazo de la Naturaleza"] = {
1281333,
},
["Adorno ilusorio conjurado: Tocado por el Vacío"] = {
1281334,
},
["Conjurar vitela"] = {
1281335,
1281336,
1281337,
},
["[DNT]Water Higher out of combat"] = {
1281338,
},
["[DNT] Decimus LBR Transition VFX"] = {
1281339,
},
["Códice sin fin de Luz floreciente"] = {
1281342,
},
["[DNT] Play Scene + Send Event"] = {
1281344,
},
["[DNT] Despawn Decimus Clone"] = {
1281345,
},
["Códice sin fin de Gracia de la Naturaleza"] = {
1281348,
},
["Códice sin fin del tocado por el Vacío"] = {
1281349,
},
["[DNT] Cancel Convos + Cancel Cutscene Aura"] = {
1281350,
},
["Añadir códice sin fin de Luz floreciente"] = {
1281355,
},
["Añadir códice sin fin de Gracia de la Naturaleza"] = {
1281356,
},
["Añadir códice sin fin del tocado por el Vacío"] = {
1281357,
},
["Wave Event Convo B [DNT]"] = {
1281362,
},
["Señor supremo"] = {
1281364,
1281365,
},
["[DNT] Jungle Spore"] = {
1281366,
},
["[DNT] Tree B - Present Marker"] = {
1281370,
},
["Sumergido en el Vacío"] = {
1281371,
1281375,
1287837,
},
["Atraer el Vacío"] = {
1281379,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["Evento de JR de asesinato de jefe"] = {
1281387,
},
["Añadir trofeo argénteo de vencedor de la Aguja del Vacío"] = {
1281392,
},
["[DNT] Blue Armor"] = {
1281395,
},
["Reliquia antigua"] = {
1281397,
1281398,
},
["TESTING VFX [DNT]"] = {
1281400,
},
["Vacuidad"] = {
1281403,
1281404,
1281408,
},
["Profundidades de pretemporada de Midnight"] = {
1281407,
1304440,
},
["[DNT] Diver Suit - Speed"] = {
1281414,
},
["[DNT] Red Armor"] = {
1281415,
},
["[DNT] Black Armor"] = {
1281416,
},
["[DNT] White Armor"] = {
1281417,
},
["[DNT] Green Armor"] = {
1281418,
},
["[DNT] Purple Armor"] = {
1281419,
},
["Lanzas del Vacío"] = {
1281420,
1281423,
},
["Necro Explosion - Destroyed - Way Smaller [DNT]"] = {
1281422,
},
["Ritual Underway [DNT]"] = {
1281432,
},
["[DNT] Play Soundkit - Invite Guest Kill Credit Sound"] = {
1281433,
},
["Carrying items [DNT]"] = {
1281451,
},
["Vaso para sorbos"] = {
1281452,
},
["Rupturas del Vacío"] = {
1281453,
},
["Ventaja umbría"] = {
1281468,
},
["Fel Channeling [DNT]"] = {
1281476,
},
["[DNT] Conversations"] = {
1281487,
1281492,
1281493,
1281494,
1281495,
1287239,
1288860,
},
["[DNT] Sitting"] = {
1281489,
},
["[DNT] Flower Invis Bunny FX"] = {
1281491,
},
["Pieza cosmética"] = {
1281498,
1281505,
1281507,
1281508,
1306322,
1306324,
1306326,
1306331,
},
["[DNT] Achievement - A Most Violent Loa"] = {
1281499,
},
["[DNT] Bee Pings Flowers"] = {
1281500,
},
["[DNT] Ping Star"] = {
1281501,
},
["[DNT] Flowers Pollinated Aura"] = {
1281502,
},
["[DNT] Flowers Pollinated Cover"] = {
1281504,
},
["Escudo de emergencia"] = {
1281506,
},
["Furia del protector"] = {
1281509,
1281510,
1292350,
1292379,
1292380,
1292382,
1292386,
1292392,
1292413,
1292414,
1292415,
1292416,
1292418,
1292421,
1292422,
1292425,
1292472,
1292473,
},
["Esto es el infierno"] = {
1281511,
},
["[DNT] Give Ability - Command Lynx - Aura"] = {
1281514,
},
["Comandar lince"] = {
1281515,
},
["Lanzar alga"] = {
1281521,
},
["Velo cinéreo"] = {
1281528,
},
["Carga del olvido"] = {
1281532,
1281533,
1281534,
},
["Necro Light Chest [DNT]"] = {
1281571,
},
["Guía de la cosecha"] = {
1281572,
1281573,
},
["Ceñiduras de luz del Vacío"] = {
1281574,
1281580,
1281581,
},
["Flagelo de gravedad"] = {
1281582,
},
["Mataserpientes"] = {
1281600,
},
["Caída en picado relámpago"] = {
1281602,
1281605,
},
["Temporal de nieve"] = {
1281638,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["Punición virulenta"] = {
1281657,
},
["Casi la tenía"] = {
1281658,
},
["Ayudar a Noot"] = {
1281659,
},
["[DNT] Zul'jarra Fight Complete"] = {
1281660,
},
["[DNT] Noot Talk"] = {
1281661,
},
["[DNT] Despawn Noot Summon"] = {
1281662,
},
["[DNT] No Monologuing"] = {
1281664,
},
["[DNT] Zul'jarra Guardian"] = {
1281665,
},
["[DNT] Zul'jarra maintain"] = {
1281666,
},
["Tabla de quesos"] = {
1281667,
},
["[DNT] Cancel Flamethrower"] = {
1281668,
},
["Baliza encendida"] = {
1281673,
1281674,
},
["Cristal de Lunargenta encantado"] = {
1281676,
},
["Cajón de suministros de Lunargenta"] = {
1281677,
},
["Farol thalassiano encantado"] = {
1281678,
},
["Tomo thalassiano encantado"] = {
1281679,
},
["Kit de papelería encantado"] = {
1281680,
},
["[DNT] 6"] = {
1281681,
},
["[DNT] Spell 1"] = {
1281683,
},
["[DNT] Spell 2"] = {
1281684,
},
["[DNT] 3"] = {
1281685,
},
["[DNT] 4"] = {
1281686,
1281687,
1281688,
},
["Criando"] = {
1281689,
},
["Enriqueciendo"] = {
1281690,
},
["Ceniza de Jan'alai"] = {
1281691,
1287065,
},
["[DNT] Palim died"] = {
1281697,
},
["Ping 10yd [DNT]"] = {
1281698,
},
["Ping Vision [DNT]"] = {
1281699,
},
["Ping Anywhere [DNT]"] = {
1281700,
},
["Rosquilla horneada en exceso"] = {
1281702,
},
["Portal feérico"] = {
1281721,
1281722,
1281723,
1281732,
1281733,
1281741,
1281753,
1281754,
1281755,
1281757,
},
["Haz gélido"] = {
1281724,
1292229,
1293929,
1293931,
1293932,
1294119,
},
["<DNT> Fog Turned On"] = {
1281726,
},
["[DNT] Periodic Test Spell"] = {
1281746,
},
["Sector de Observación"] = {
1281747,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["Mochila de suministros de aprendiz entusiasta"] = {
1281792,
},
["Escudo torrencial"] = {
1281803,
},
["Teletransporte al Pedestal del Maestro"] = {
1281818,
1281819,
},
["Objetivo de Frenesí aplastante pequeño"] = {
1281850,
},
["Constellarium"] = {
1281855,
},
["Abrumado por el Vacío"] = {
1281875,
},
["[DNT] Cancel All Convos + Cancel ALO TLS"] = {
1281877,
},
["[DNT] Spell 2A"] = {
1281892,
},
["[DNT] Spell 2B"] = {
1281893,
},
["[DNT] Spell 2C"] = {
1281894,
},
["[DNT] Spell 2D"] = {
1281895,
},
["[DNT]Wind Wall Visual"] = {
1281904,
1319198,
},
["Espuma pestilente"] = {
1281907,
1281908,
1281910,
1281913,
1281925,
1282078,
1295672,
},
["Borramentes"] = {
1281909,
},
["Viento tenaz"] = {
1281919,
},
["Antídoto de Ula'tek A"] = {
1281936,
},
["Antídoto de Ula'tek B"] = {
1281938,
},
["Antídoto de Ula'tek C"] = {
1281939,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Interact"] = {
1281944,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Spawn Spell"] = {
1281968,
},
["[DNT] Disable VO"] = {
1281970,
1311011,
},
["[DNT] Credit Timer and Convo cleanup"] = {
1281977,
},
["Range Buff [DNT]"] = {
1281980,
},
["Fade to Black [DNT]"] = {
1281983,
},
["Ride Me [DNT]"] = {
1281984,
1281985,
},
["Teleport to Ground [DNT]"] = {
1281989,
},
["Threat Reduction [DNT]"] = {
1281990,
},
["Update All - Self [DNT]"] = {
1281992,
},
["Dummy - Zul'jan Boss - Visibility Aura [DNT]"] = {
1281993,
},
["[DNT] Teleport to Korthia"] = {
1281996,
},
["Recordado"] = {
1281998,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Interact"] = {
1282002,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - onSpawn"] = {
1282003,
},
["Poza abisal"] = {
1282004,
1282006,
1282008,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Exit"] = {
1282015,
},
["Banco animado"] = {
1282018,
1282100,
},
["Invocar adición 06"] = {
1282025,
1282026,
},
["La Fuente de la Oscuridad"] = {
1282027,
1282028,
},
["Collar de Fulgencio"] = {
1282029,
},
["[DNT] Mask VFX"] = {
1282030,
},
["Flag Tracker [DNT]"] = {
1282033,
},
["Hacia La Fuente de la Oscuridad"] = {
1282034,
1282035,
1282036,
1282037,
1282039,
1282040,
1282043,
1282047,
1282048,
1282049,
1282052,
1284589,
1286406,
1292420,
},
["Vorasius"] = {
1282041,
},
["Rey caído Salhadaar"] = {
1282042,
},
["Arma de asedio"] = {
1282045,
},
["[DNT] Switch Seat Dummy"] = {
1282063,
},
["[DNT]Stabilizing Singularity"] = {
1282064,
},
["[DNT] Tomb Time"] = {
1282066,
1282072,
},
["Mirada de Ula'tek"] = {
1282070,
1282080,
1282084,
1282087,
1308812,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - NOT WALKING"] = {
1282079,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["Mirada ardiente de Ula'tek"] = {
1282086,
1308810,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - WALKING"] = {
1282088,
},
["[DNT] Soulcoil FX - Base"] = {
1282098,
},
["[DNT] Despawn Tomb Time"] = {
1282101,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Temp Root"] = {
1282104,
},
["[DNT] Revert Objective Test"] = {
1282107,
},
["Néctar de flor de reliquia"] = {
1282111,
},
["Infección adaptable"] = {
1282114,
1282116,
1282117,
1282159,
1282184,
1298788,
},
["Llamas de Atal'Utek"] = {
1282118,
1308806,
},
["[dnt] Quest Item Usable"] = {
1282121,
},
["Salto desesperado"] = {
1282139,
1282140,
1285968,
},
["[DNT] Alndust Split"] = {
1282142,
},
["[DNT] Housing - Tutorials - Feathering the Nest Failsafe - Launch"] = {
1282145,
},
["[DNT] Feathering the Nest Failsafe"] = {
1282146,
},
["[DNT] Cancel Spear Aura"] = {
1282150,
},
["[DNT] This Old Hearth Fixup"] = {
1282153,
},
["[DNT] Summon Nightmare Cache"] = {
1282157,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass"] = {
1282158,
},
["Estallido floreciente"] = {
1282160,
1282161,
1282162,
1282163,
1282164,
1282165,
1282166,
1282198,
1282199,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Start"] = {
1282169,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Countdown"] = {
1282172,
},
["Inmune al daño"] = {
1282186,
},
["Apocalipsis del Vacío"] = {
1282190,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Reset"] = {
1282192,
},
["Nalorakk Tears Snake [DNT]"] = {
1282194,
},
["Perniles de Gral"] = {
1282846,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Pause"] = {
1282196,
},
["[DNT] Cancel Clientscene + Abandon Vehicle (No Teleport)"] = {
1282197,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Add Minute"] = {
1282200,
},
["Fuerza en las Sombras"] = {
1282201,
1294288,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Subtract Minute"] = {
1282205,
},
["Idioma hara'ni"] = {
1282215,
},
["Collect DO NOT USE - new asset coming - Well-Lit Incontinental Couch"] = {
1282216,
},
["Cosmetic - On Fire [DNT]"] = {
1282219,
1303784,
},
["Cleanup After Cutscene SFO - Cancel Version [DNT]"] = {
1282220,
},
["[DNT] Give Vista Point Rep"] = {
1282224,
1282225,
1282226,
1282227,
},
["¡Atravesado por una lanza!"] = {
1282228,
},
["[DNT]Light Source"] = {
1282230,
},
["Núcleos del Vacío"] = {
1282246,
},
["Fisión Cósmica"] = {
1282249,
1282372,
1282390,
},
["Explosión astral"] = {
1282251,
1282252,
},
["[DNT] Talking Head: Scenario C3 S2"] = {
1282255,
},
["[DNT] Talking Head: Scenario C4 S2"] = {
1282257,
},
["[DNT] Talking Head: ZA Scenario C1 S4"] = {
1282261,
},
["Impacto de alma"] = {
1282263,
},
["Destrero ferroso gilneano"] = {
1282268,
},
["Núcleo cargado"] = {
1282269,
1282373,
1282375,
},
["Segundo corte"] = {
1282271,
1282417,
},
["Salpicado"] = {
1282272,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Turn Evil"] = {
1282273,
},
["Rocín de viajero de Molino Ámbar"] = {
1282274,
},
["Rocín de rebelde de Piroleña"] = {
1282275,
},
["Rocín de leal gilneano"] = {
1282276,
},
["[DNT] Backup Tomb Time"] = {
1282277,
},
["Estudio"] = {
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
},
["Presa aferrada"] = {
1282285,
},
["Inundación de flor de Luz"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["Familiar de relámpagos de Ofi"] = {
1282299,
},
["Invocar familiar de relámpagos de Ofi"] = {
1282310,
},
["Fulminación de Atal'Utek"] = {
1282313,
1308975,
},
["[DNT] Cosmetic - Light Explosion Self"] = {
1282341,
},
["Cosmetic - TRIBUTE - Chris Burnett - Hold Magnifying Glass [DNT]"] = {
1282342,
},
["Asistencia de centinelas"] = {
1282344,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Enc 0 Immune (DNT)"] = {
1282370,
},
["[DNT] Toss Honeycomb - Aura"] = {
1282376,
},
["[DNT] Toss Honeycomb - Impact Damage"] = {
1282378,
},
["Cosmético - Estado de alfa del 15% con sigilo"] = {
1282379,
},
["Lanzar panal"] = {
1282388,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["Veneno fusionado"] = {
1282403,
1282408,
1299781,
},
["Cosecha de núcleos"] = {
1282412,
1282423,
1282425,
1282428,
1284580,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Indumentaria: Conjunto urbano de leal gilneano"] = {
1282420,
},
["Indumentaria: Conjunto urbano de leal de Piedra Ígnea"] = {
1282421,
},
["Indumentaria: Conjunto urbano de rebelde de Piroleña"] = {
1282424,
},
["Indumentaria: Atuendo de viajero de Molino Ámbar"] = {
1282426,
},
["Crúor rezumante"] = {
1282427,
1282480,
1282484,
1282499,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Trellis02.M2"] = {
1282432,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallRack02.M2"] = {
1282433,
},
["Crear célula de maná sobrecargada"] = {
1282438,
1283540,
1289848,
},
["Marcar sylvar"] = {
1282439,
},
["[DNT] Event Bonus - Random Event Triggered"] = {
1282443,
1282445,
1282446,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Summon"] = {
1282444,
},
["Añadir lámpara estilo Tiffin sin'dorei"] = {
1282449,
},
["Baburbóreo de espalda floreciente"] = {
1282450,
},
["Baburbóreo de espalda de ámbar"] = {
1282453,
},
["Abremochas de núcleo eterno"] = {
1282455,
},
["PIUM x3"] = {
1282456,
},
["Rifle de competidor thalassiano"] = {
1282457,
},
["Ligero mareo"] = {
1282462,
},
["Abeja aniquiladora"] = {
1282471,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["Colmillos del Altar en Espiral"] = {
1282487,
1282500,
1282512,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["Bendición de persistencia"] = {
1282488,
1282490,
},
["Bendición de prontitud"] = {
1282491,
1282492,
},
["Bendición de prosperidad"] = {
1282493,
1282494,
1286184,
1286218,
},
["Dominio de Argus: Lady Sacrolash"] = {
1282501,
},
["Dominio de Argus: Bruja suprema Alythess"] = {
1282502,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["Toxina de colmillos gemelos"] = {
1282520,
1283345,
1283356,
1300322,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["cancelar invisibilidad"] = {
1282524,
},
["Cosmético - Usando rompible de llave"] = {
1282575,
},
["Suicidio fantasmal"] = {
1282578,
},
["Piedra de grava"] = {
1282581,
},
["Produciendo un acribillador gélido"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["Soltar el arma"] = {
1282586,
},
["Fuentes de locura"] = {
1282589,
1282596,
1282599,
1282613,
1282667,
1282673,
},
["Invocar bolsa"] = {
1282592,
},
["Toque de apatía"] = {
1282593,
},
["[DNT] Loot Summon to Threat List"] = {
1282594,
},
["Bilis catalítica"] = {
1282601,
1282602,
1282616,
1282622,
1282874,
1282931,
1287540,
},
["Maná interrumpido"] = {
1282604,
1282605,
1282610,
},
["[DNT] Cosmetic - Scroll check"] = {
1282614,
},
["[PH] Attacker Aura - Tree B"] = {
1282630,
},
["[PH] Attacker Aura - Heating Up - Tree B"] = {
1282632,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Low"] = {
1282637,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Low"] = {
1282640,
},
["[DNT] Alayshen Read Idle"] = {
1282641,
},
["[DNT] Backup"] = {
1282644,
},
["[DNT] Cosmetic - Holy Scroll v2"] = {
1282645,
},
["Cuervos de luz de luna"] = {
1282647,
1282762,
1282764,
1283965,
1284448,
},
["[DNT] Cosmetic - Holyfire Hand"] = {
1282652,
1312031,
},
["A quemarropa"] = {
1282658,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["12.0.1_[TAZ] Play Bartender Cameo Timeline Scene (DNT)"] = {
1282669,
},
["Patrullas"] = {
1282714,
1291109,
},
["Cadáver mancillado"] = {
1282716,
1290671,
},
["Cadáveres mancillados"] = {
1282739,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Corazón de la manada"] = {
1282747,
},
["Desdén de guardián"] = {
1282750,
1282751,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["Núcleo de Vacío ascendiente"] = {
1282778,
},
["Forjado por el Vacío ascendiente"] = {
1282784,
1282787,
1282876,
},
["Añadir alfombra de jardín exuberante"] = {
1282788,
},
["Pergamino de reflexión"] = {
1282789,
},
["Akiki"] = {
1282832,
},
["[DNT] Jump to Surface"] = {
1282833,
},
["[DNT] Jump to Surface - Knockback"] = {
1282835,
},
["[DNT] Jump to Surface - LOS Check"] = {
1282838,
1282840,
},
["Fade Region [DNT]"] = {
1282847,
1282850,
1282858,
},
["[DNT] 12.1 - Housing - Endeavor - Ohn'ahran Plains - Teleport (RPS)"] = {
1282855,
},
["Detonación de la Luz"] = {
1282868,
},
["Velocidad de distorsión"] = {
1282875,
},
["Ráfaga de línea Ley"] = {
1282880,
},
["Situaciones de la Prueba de Estilo"] = {
1282881,
},
["Equipar atuendo de transfiguración de la Prueba de Estilo"] = {
1282882,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Spawn Spell"] = {
1282884,
},
["Comunión felina"] = {
1282885,
},
["Zarcillos apresadores"] = {
1282887,
1282889,
},
["Resguardo de polvo de Aln fugaz"] = {
1282888,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Arrival"] = {
1282896,
},
["DNT [Send Event]"] = {
1282898,
},
["[DNT] Cosmetic - Diver Helm"] = {
1282900,
},
["Estar sentado + pesca"] = {
1282907,
},
["[DNT] Port to Orgrimmar"] = {
1282908,
},
["[DNT] Port to Stormwind"] = {
1282910,
},
["[DNT] Flag Tracking Quest - 95247"] = {
1282912,
},
["[DNT] - BETA - Flag Unlock Content Scaling"] = {
1282922,
},
["[DNT] Talking Head: ZA Scenario C3 S3"] = {
1282923,
},
["Marcador de puerta"] = {
1282928,
1291124,
1291125,
1291126,
},
["Fuentealma tormentosa"] = {
1282932,
1282934,
1282942,
1282954,
1282955,
1282963,
1282965,
},
["[DNT] Ambush Alert"] = {
1282933,
},
["Halcón zancudo corrompido por el Vacío"] = {
1282936,
},
["Aluvión de hoja de hielo"] = {
1282937,
1282945,
1282947,
},
["[DNT] Boss Emote - Ambush"] = {
1282939,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Excellence"] = {
1282940,
1294416,
1294418,
1294425,
},
["Cúmulo de debilidad"] = {
1282944,
},
["Tesoro de héroe"] = {
1282946,
},
["Abrepuertas"] = {
1282952,
1282958,
1291127,
1291128,
1291129,
},
["Guardián de puerta"] = {
1282959,
},
["Comprobar puerta"] = {
1282960,
1282961,
1282962,
},
["Orbes esparcetormenta"] = {
1282967,
1282968,
1282969,
1282970,
},
["Dominio oscuro"] = {
1282981,
1282982,
},
["[DNT] Throw Treat"] = {
1282988,
},
["[DNT] Bakar Snags Treat"] = {
1282989,
},
["Lanzar glándula de descargatripa"] = {
1282990,
},
["[DNT] Feed Credit Ping"] = {
1282992,
},
["[DNT] Shark Explode"] = {
1282998,
},
["[DNT] Shark Explode - Scale"] = {
1282999,
},
["[DNT] Talking Head: Scenario C3 S4"] = {
1283000,
},
["Indumentaria: Guardia azul de caminasol"] = {
1283002,
},
["Máximo de ofrendas conseguidas"] = {
1283004,
},
["[DNT] Shark Explode - Missiles"] = {
1283015,
},
["[DNT] Kill Credit - Agility Course - Checkpoint"] = {
1283025,
},
["[DNT] Kill Credit - Agility Course - End"] = {
1283026,
},
["Trigger IGC - TSA [DNT]"] = {
1283035,
},
["Cielos desgarra-Ley"] = {
1283036,
},
["[DNT] Feed - Override Aura"] = {
1283056,
},
["[DNT] Kill Credit: Shark"] = {
1283059,
},
["[DNT Spawn Storm LT"] = {
1283063,
},
["Sszorak"] = {
1283077,
1286036,
},
["Descarga de maleficio"] = {
1283079,
},
["Monstruosidad mutagénica"] = {
1283090,
},
["[DNT] Consumptor Summon On Matrean - Periodic Aura"] = {
1283091,
},
["Regeneración mutante"] = {
1283094,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Cast"] = {
1283099,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Arrival"] = {
1283102,
},
["Zan"] = {
1283105,
},
["[DNT]Energize Whole"] = {
1283125,
},
["[DNT]Energize start"] = {
1283126,
},
["Agarre venenoso"] = {
1283131,
},
["Resaca dragadora"] = {
1283138,
1283303,
1283310,
},
["Colisión de los abismos"] = {
1283139,
},
["Oleada torrencial"] = {
1283140,
1283149,
1283243,
1311644,
1311679,
},
["Combinar fragmentos del Vacío ascendiente"] = {
1283168,
},
["[DNT] Toxic Water"] = {
1283230,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A: Spawn Spell"] = {
1283232,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A1: Interact"] = {
1283235,
},
["GENERIC Spell Visual: Poof"] = {
1283240,
},
["[DNT] Wolf Pup Color Shift"] = {
1283245,
1283445,
1283446,
1283449,
1283451,
},
["Invocar mago arácnido"] = {
1283246,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A2: Interact"] = {
1283256,
},
["[dnt] Arcane Conduit Knockback"] = {
1283259,
},
["[DNT] Convo end"] = {
1283261,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A3: Interact"] = {
1283262,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A4: Interact"] = {
1283263,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A5: Interact"] = {
1283264,
},
["Ungiendo"] = {
1283268,
1283272,
},
["Stop Timeline Scene (DNT)"] = {
1283274,
},
["Regreso dimensional"] = {
1283277,
1283278,
1283280,
1283330,
1283331,
1283332,
},
["Terreno nocivo"] = {
1283281,
1283283,
1283290,
1287125,
1287133,
1287165,
1312792,
1312796,
1312797,
1314193,
},
["¡A por este!"] = {
1283282,
},
["Cohesión espiritual"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["Las mareas enfurecidas"] = {
1283296,
1299530,
},
["Arañas invernales"] = {
1283304,
1283305,
1283306,
1283307,
1283308,
1283363,
1284010,
},
["Resguardo de polvo de Aln disminuido"] = {
1283314,
},
["Controlar el santuario"] = {
1283317,
},
["Ruptura de colmillos gemelos"] = {
1283359,
},
["Letargo de la Luz"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["Fragmento de Luz fragmentado"] = {
1283377,
1283379,
},
["Bendición de fragmento de Luz"] = {
1283378,
},
["Reliquia de cripta desconcertante"] = {
1283380,
},
["Sobrecarga de reliquia"] = {
1283381,
},
["Indumentaria: Atuendo de batalla pintado de Correocaso"] = {
1283382,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["Esputo ponzoñoso"] = {
1283385,
},
["Corredores arcoíris"] = {
1283386,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["Vomitar maná"] = {
1283392,
1283396,
1283397,
1283398,
},
["Haz desplazador"] = {
1283394,
1283411,
},
["Tajo en alto"] = {
1283402,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["Muévete aquí"] = {
1283417,
},
["Contenido de nivel máximo de Midnight"] = {
1283431,
},
["Sendero sinuoso"] = {
1283435,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["Ventana emergente de contenido de nivel máximo"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["Corredor de los gnomos"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["¡Buen trabajo!"] = {
1283458,
},
["Lluvia de polvo de Aln"] = {
1283468,
},
["Resguardo de polvo de Aln"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["Fe extinguida"] = {
1283473,
},
["Blindaje de pango"] = {
1283490,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril07.m2"] = {
1283492,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril08.m2"] = {
1283493,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Table_Bar_Small01.M2"] = {
1283494,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sconce01.M2"] = {
1283495,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS02.M2"] = {
1283497,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS03.M2"] = {
1283498,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS04.M2"] = {
1283499,
},
["Collect [DNT] [AUTOGEN] 12PH_LEG_undead_alchemy_table.M2"] = {
1283500,
},
["Añadir diván de los Manantiales del Peñascal"] = {
1283501,
},
["Bálsamo de saptor"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Indumentaria: Atuendo de batalla pintado de Portasol"] = {
1283515,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["Esquife de nexo"] = {
1283519,
},
["Acariciar criatura"] = {
1283524,
},
["[dnt] Imbuing"] = {
1283526,
},
["[DNT] Player Cred for Stray Dropoff"] = {
1283528,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - View Chest"] = {
1283532,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Summon"] = {
1283534,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Spawn [Periodic]"] = {
1283537,
},
["Reacción de nexo"] = {
1283538,
},
["Barrera de nexo"] = {
1283539,
1283543,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["Guiando a un cachorro"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["¡Infiltrándose!"] = {
1283556,
},
["Llevando \"ingrediente\" raro"] = {
1283560,
1284223,
1284224,
1284225,
1307689,
1307693,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Boot: Summon"] = {
1283562,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Boot"] = {
1283569,
},
["Trampa de charco venenoso"] = {
1283609,
1283610,
1283611,
1283617,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283621,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283622,
},
["Beso de viuda"] = {
1283623,
},
["[DNT] Talking Head: ZA Scenario C1 S2"] = {
1283624,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283625,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283628,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283629,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283630,
},
["Toque de viuda"] = {
1283631,
},
["Mage - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283634,
},
["Mage - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283635,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283637,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283639,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283640,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283641,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283642,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283643,
},
["Set Health 75%, No Regen - Self [DNT]"] = {
1283645,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283647,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283648,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283649,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283650,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283651,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283652,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283653,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283654,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283655,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283656,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283657,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283658,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283659,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283660,
},
["Juguete favorito"] = {
1283661,
1284438,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283662,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283663,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283664,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283665,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283666,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283667,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283668,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283669,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283670,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283671,
},
["Indumentaria: Atuendo de batalla pintado de Cazador del Alba"] = {
1283673,
},
["[DNT] Cage"] = {
1283674,
},
["[DNT] Vehicle 01 - Maintain"] = {
1283676,
1285887,
},
["[DNT] Vehicle 01 - Summon"] = {
1283677,
1285886,
},
["Generic: Turn-in Circle, Cyan"] = {
1283682,
},
["[PH] Fire Bomb"] = {
1283686,
1283688,
1283694,
},
["Martillo de la nada ascendiente"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["Machaque de kapara"] = {
1283722,
},
["Ver cómo está el animal"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["Teletransporte al Sagrario de Astalor"] = {
1283730,
},
["Elección de trampa de caza de atrezo: esfera de Vacío"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["Los frutos de la victoria"] = {
1283753,
},
["El precio de la victoria"] = {
1283754,
},
["Elección de trampa de caza de atrezo: trampa de arena"] = {
1283759,
},
["Elección de trampa de caza de atrezo: humo y espejos"] = {
1283760,
},
["Elección de trampa de caza de atrezo: pájaro cantor"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["Transmutar olvido famélico"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["Pergamino de búsqueda"] = {
1283790,
},
["Burbuja soplopulmón"] = {
1283803,
1283804,
},
["[DNT] Walkable Pup Poops"] = {
1283812,
},
["[DNT] Ping Walkable Pup"] = {
1283813,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Complete Spawn Spell"] = {
1283815,
},
["Sujetar con correa"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["Comprobar reinicio"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["Fuente de serpientes de las Sombras"] = {
1283829,
},
["Fuente de serpientes ardiente"] = {
1283830,
},
["Fuente de serpientes sangrante"] = {
1283831,
},
["Afilahachas"] = {
1283832,
1283834,
1283836,
1283839,
1283840,
1283841,
1285017,
1301081,
1301111,
1301112,
1301113,
1301114,
1302130,
1311619,
1312846,
},
["Disposición del dispensador de premios"] = {
1283833,
},
["Alazoth buscaoscuridades"] = {
1283837,
},
["Alazoth buscaprofundidades"] = {
1283838,
},
["[DNT] Companion Roc Mount - Master - Audio"] = {
1283845,
},
["Guard Salute (DNT)"] = {
1283848,
},
["[DNT] Companion Roc Mount - Head - Avian"] = {
1283851,
},
["[DNT] Companion Roc Mount - Head - Feline"] = {
1283852,
},
["[DNT] Companion Roc Mount - Head - Draconic"] = {
1283853,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Last Hider Traveled"] = {
1283859,
},
["Summon Attendant (DNT)"] = {
1283863,
1283864,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Highest Hider Traveled"] = {
1283865,
},
["Elemental de Tierra agitado (periódica)"] = {
1283879,
},
["[DNT] Travel Pack"] = {
1283880,
},
["[DNT] Cooldown Always Secret Test Spell"] = {
1283884,
},
["[DNT] Cooldown Never Secret Test Spell"] = {
1283885,
},
["Crear cuadrícula"] = {
1283886,
},
["Erupción de piedras"] = {
1283887,
1283889,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["Crear cuadrícula: trozo de muro"] = {
1283890,
},
["Roca enorme"] = {
1283891,
1283893,
},
["[DNT] Aura Always Secret Test Spell"] = {
1283894,
},
["[DNT] Spell Cast Always Secret Test Spell"] = {
1283895,
},
["[DNT] Spell Cast Never Secret Test Spell"] = {
1283896,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Last Hider Traveled"] = {
1283898,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Highest Hider Traveled"] = {
1283900,
},
["[DNT] Hawkstrider Packs"] = {
1283902,
},
["[PH] Giant Eagle Sunwalker Mount Blue"] = {
1283906,
},
["Roc de sol pintado por el ocaso"] = {
1283908,
},
["Roc de sol pintado por las llamas"] = {
1283910,
},
["[PH] Giant Eagle Sunwalker Mount White"] = {
1283911,
},
["Invasión de némesis"] = {
1283918,
},
["Usar entrada trasera del hotel (DNT)"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["Magia coalescente"] = {
1283942,
},
["Purificación potenciada"] = {
1283944,
},
["Salud en abundancia"] = {
1283946,
},
["Magia rápida"] = {
1283947,
},
["A todo trapo"] = {
1283948,
},
["Resiliencia ritual"] = {
1283951,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Cancel Spawn Spell"] = {
1283953,
},
["12.1 Delves - TwilightsBlade01 - V04 - T1 Melee Dupe: Spawn Spell"] = {
1283957,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 2: Throw Ingredient"] = {
1283967,
},
["Indumentaria: Tótem azul de caminasol"] = {
1283969,
},
["Gran entrada de Anulleus"] = {
1283973,
},
["Indumentaria: Tótem oscuro de caminasol"] = {
1283980,
},
["Poder de ritual"] = {
1283983,
},
["Indumentaria: Tótem dorado de caminasol"] = {
1283985,
},
["Indumentaria: Tótem blanco de caminasol"] = {
1283986,
},
["Jefe de la Hueste de la Devoración"] = {
1283997,
},
["<DNT> Future Power"] = {
1284003,
1284004,
1284135,
1284136,
1284142,
1284143,
1284149,
1284150,
1284157,
1284158,
1284161,
1284162,
},
["Fragilidad"] = {
1284019,
1284469,
1284474,
1288765,
1288767,
},
["Llevar cesta"] = {
1284028,
},
["Pozo de volutas de almas"] = {
1284032,
1285620,
1285623,
1290390,
},
["Rito de voluta de almas"] = {
1284033,
1288772,
1288773,
1288780,
1290407,
},
["Ira involutada"] = {
1284034,
},
["Teletransporte a Uldaman"] = {
1284037,
},
["[DNT] Dead Fish Poison Cosmetic"] = {
1284047,
},
["[DNT] Push Loot: Zapgut Gland"] = {
1284051,
},
["[DNT] Ping Zapgut Gland"] = {
1284052,
},
["[DNT] Summon Zapgut Gland"] = {
1284053,
},
["[DNT] Zapgut Gland Cosmetic"] = {
1284057,
},
["[DNT] Create Area Trigger @ Eel Dest"] = {
1284058,
},
["Ola de radiación"] = {
1284059,
1284064,
1284067,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["Reflejos disonantes"] = {
1284080,
1284081,
1284085,
},
["Reflejo disonante"] = {
1284082,
1289906,
},
["Realidades disonantes"] = {
1284083,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["Paseando con su cachorro"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["Nebulosa vinculante"] = {
1284097,
1284101,
1284102,
1284104,
1284105,
1284106,
1284107,
1284125,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["Tromba de posesión"] = {
1284103,
1292034,
1292036,
1292055,
1306988,
},
["Golpes desgarradores"] = {
1284109,
1284110,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Gazebo02.M2"] = {
1284111,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones01.M2"] = {
1284112,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones02.M2"] = {
1284113,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones03.M2"] = {
1284114,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones04.M2"] = {
1284115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallLamp01.M2"] = {
1284116,
},
["Añadir lámpara élfica purificada"] = {
1284117,
},
["Parcialmente hueco"] = {
1284120,
},
["Muy hueco"] = {
1284121,
},
["Extremadamente hueco"] = {
1284122,
},
["Agarre de zarcillo"] = {
1284130,
},
["Crecimiento lento"] = {
1284131,
},
["Cadáveres secos"] = {
1284132,
},
["Desintoxicación"] = {
1284133,
},
["Pergamino entregado"] = {
1284134,
},
["Interferencia de bendiciones"] = {
1284137,
},
["Intercambio de beneficios"] = {
1284138,
},
["Protección sobrecogedora"] = {
1284139,
},
["Corte a corte"] = {
1284140,
},
["Versatilidad ritual"] = {
1284141,
},
["Bajo vigilancia"] = {
1284144,
},
["Batalla general"] = {
1284145,
},
["Cada uno a lo suyo"] = {
1284146,
},
["Eliminación peligrosa"] = {
1284147,
},
["Magia inversa"] = {
1284152,
},
["Estandarte equilibrado"] = {
1284153,
},
["Reajuste de filas"] = {
1284154,
},
["Pericia ritual"] = {
1284155,
},
["Cordura consciente"] = {
1284160,
},
["Magia menos opresiva"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["Huecos mágicos"] = {
1284171,
},
["Peligros adicionales"] = {
1284172,
},
["Peligros reducidos"] = {
1284173,
},
["Búsqueda de tesoros"] = {
1284174,
},
["Sobredosis de tesoros"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["Aparición de fantasma"] = {
1284186,
},
["Aura: puede hacer clic en escamas"] = {
1284187,
},
["Aura: puede hacer clic en tripas"] = {
1284188,
},
["Aura: puede hacer clic en perlas"] = {
1284189,
},
["Brebaje de olor fuerte"] = {
1284190,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["Bendición de poder abisal"] = {
1284220,
},
["Escamas perversas"] = {
1284221,
1284353,
},
["Bendición de tormentas de adivinación"] = {
1284222,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["Coagulación de veneno"] = {
1284251,
1284252,
1284429,
1284454,
},
["Teñido por el Vacío"] = {
1284260,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Boot"] = {
1284283,
},
["Push Loot Hastily Written Note J (DNT)"] = {
1284284,
},
["Push Loot Hastily Written Note N (DNT)"] = {
1284285,
},
["Push Appropriate Letter (DNT)"] = {
1284286,
},
["[DNT] Talking Head: Scenario C4 S4"] = {
1284301,
},
["Lanzar al fuego"] = {
1284304,
},
["Añadir ingredientes"] = {
1284342,
},
["[DNT] Cancel Function Auras"] = {
1284351,
},
["[DNT] Ingredient Ping"] = {
1284354,
},
["[DNT] Ofi Summon"] = {
1284360,
},
["[DNT] Completion Ping"] = {
1284362,
},
["[DNT] No more Ofi"] = {
1284364,
},
["Proles"] = {
1284380,
},
["[DNT] Cosmetic Poof"] = {
1284387,
},
["[DNT] Ping Friends"] = {
1284388,
},
["Summoning VFX [DNT]"] = {
1284390,
},
["Shrine Missiles VFX [DNT]"] = {
1284391,
},
["Activate Summoning 1 [DNT]"] = {
1284392,
},
["Activate Summoning 2 [DNT]"] = {
1284393,
},
["Summoned Skeleton VFX [DNT]"] = {
1284395,
},
["Summoning Unit VFX [DNT]"] = {
1284396,
},
["Wave Event Convo 0 [DNT]"] = {
1284397,
},
["Poderío de los Amani"] = {
1284399,
},
["Play StayAwhile ERP 1 [DNT]"] = {
1284412,
},
["Play StayAwhile ERP 2 [DNT]"] = {
1284413,
},
["Play StayAwhile TRO 2 [DNT]"] = {
1284414,
},
["Play StayAwhile TRO 1 [DNT]"] = {
1284415,
},
["Abandon Quest / Complete Quest [DNT]"] = {
1284417,
},
["Cancel Tracker [DNT]"] = {
1284418,
},
["KC: 50% Bar Fill [DNT]"] = {
1284420,
},
["Gotitas tóxicas"] = {
1284434,
1284441,
1284443,
1284444,
1284447,
1284449,
1284451,
1285799,
},
["Embate potenciador"] = {
1284458,
1284459,
},
["[DNT]Bronze Affix Marker Spell"] = {
1284462,
},
["[DNT]Bronze Affix Odd Week Marker Aura"] = {
1284464,
},
["[DNT]Bronze Affix Even Week Marker Aura"] = {
1284465,
},
["Sangre contagiada"] = {
1284471,
1284483,
1284484,
},
["Miasma debilitante"] = {
1284477,
1284485,
1284486,
},
["Tutorial de núcleo de Vacío nebuloso aceptado"] = {
1284478,
},
["Inyección de veneno de sangre"] = {
1284487,
1284491,
1310126,
},
["Marca de ácido"] = {
1284494,
1284499,
1284500,
},
["[DNT] BOSS 02 Aura"] = {
1284496,
},
["[DNT] BOSS 03 Aura"] = {
1284498,
},
["[DNT] BOSS 01 Teleport"] = {
1284507,
},
["[DNT] BOSS 02 Teleport"] = {
1284508,
},
["[DNT] BOSS 03 Teleport"] = {
1284509,
},
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
},
["[DNT] Destroy Priestess"] = {
1284518,
},
["[DNT] Encounter Event"] = {
1284520,
1285655,
1288553,
1289688,
1289997,
},
["[DNT] BOSS Stun"] = {
1284537,
},
["Evaluate [DNT]"] = {
1284538,
1291406,
},
["[DNT] Ping Trolls"] = {
1284544,
},
["Llevando moco venenoso"] = {
1284546,
},
["Efecto visual de Girar en círculos"] = {
1284549,
},
["Vapores arremolinados"] = {
1284550,
},
["Ráfaga de traslado"] = {
1284552,
1284554,
1284592,
},
["Lanzar moco venenoso"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
},
["Vapor tóxico"] = {
1284561,
1284563,
},
["[DNT] Cosmetic Venom Missile"] = {
1284562,
1284565,
1284585,
},
["Arsenal: armas de rompedracos"] = {
1284566,
},
["[DNT] Circle Visual"] = {
1284568,
1284603,
},
["Arsenal: armas de florinferno"] = {
1284569,
},
["[DNT] Venomancer Cosmetic"] = {
1284570,
},
["[DNT] Reward Controller"] = {
1284571,
},
["Muerte de larvas"] = {
1284572,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["Garras sajadoras"] = {
1284583,
},
["Llevando urna espiritual"] = {
1284587,
},
["Estasis vitriólica"] = {
1284588,
1284606,
1284610,
1284626,
1284635,
1284719,
1284721,
1284735,
1284736,
},
["Toxinas helicoidales"] = {
1284590,
1284799,
1284801,
1284802,
1284810,
1284813,
1284940,
1288336,
1288341,
1301774,
1301776,
1301777,
1301779,
1301781,
1301782,
1301853,
1301854,
1301899,
1311488,
},
["[DNT] Unlocking"] = {
1284593,
},
["Lanzar urna espiritual"] = {
1284596,
},
["Nullaeus Spawn [DNT]"] = {
1284598,
},
["[DNT] Wild Witch Controller"] = {
1284600,
},
["Doomsayer Advert (DNT)"] = {
1284605,
},
["Natación rápida"] = {
1284614,
},
["Llevando huevo petrificado"] = {
1284624,
},
["Astillas umbrías"] = {
1284627,
},
["Icor estigio"] = {
1284628,
1284633,
},
["Lanzar huevo petrificado"] = {
1284629,
},
["[DNT] Lumber Mailer"] = {
1284630,
},
["[DNT] Send Mailer"] = {
1284637,
1284681,
1284682,
1284683,
1284684,
1284685,
1284686,
1284687,
1284688,
1284690,
1284691,
1284692,
},
["Cataclismo cenizo dorado"] = {
1284640,
1284656,
},
["Moco venenoso"] = {
1284651,
},
["Bloodsoaked FX"] = {
1284653,
},
["Huevo petrificado"] = {
1284654,
},
["Arrojar urna espiritual"] = {
1284657,
},
["Lanzar moco"] = {
1284660,
},
["Muerte familiar"] = {
1284662,
},
["Push event01 [DNT]"] = {
1284673,
},
["Push event02 [DNT]"] = {
1284674,
},
["Push event03 [DNT]"] = {
1284675,
},
["Push event04 [DNT]"] = {
1284676,
},
["Lobo de montar combado de sha"] = {
1284679,
},
["[DNT] Teleport inside Temple"] = {
1284693,
1284694,
1284695,
},
["Micelio de señor de las esporas"] = {
1284696,
1284698,
},
["[DNT] All Objectives Complete"] = {
1284704,
},
["[DNT] Cancel Vehicle Auras + Teleport to Start"] = {
1284706,
},
["[DNT] First Area NOT Complete"] = {
1284707,
},
["Bomba de maná rebotadora"] = {
1284713,
1284714,
1284717,
1284718,
},
["Reserva de maná"] = {
1284715,
1284716,
},
["Amago magistral"] = {
1284726,
1284730,
},
["Energía venenosa"] = {
1284728,
},
["Energía vitriólica"] = {
1284729,
1285190,
},
["Conducto inestable"] = {
1284738,
1285384,
1285402,
1285414,
1285417,
},
["[DNT] Look At Testing - Ping Creature"] = {
1284742,
},
["Push Appropriate Convo (DNT)"] = {
1284755,
},
["Shrine Hex VFX [DNT]"] = {
1284757,
},
["Recitando un hechizo"] = {
1284779,
},
["Expulsión de penumbra"] = {
1284785,
1284795,
1298583,
},
["Orden: Carrerilla de fase"] = {
1284791,
},
["Déjamelo a mí\" de leyenda: Anulleus"] = {
1284796,
},
["Zarpahollín"] = {
1284800,
},
["Expulsión de conflagración"] = {
1284814,
1284815,
1298587,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["Prisma de eliminación"] = {
1284931,
},
["Matriz de eliminación"] = {
1284933,
},
["Ráfaga cultivada"] = {
1284941,
1284947,
1284948,
},
["[DNT]Lindormi Path Visual"] = {
1284944,
1284949,
},
["[DNT]Lindormi Path Visual (Missiles Version)"] = {
1284959,
1284960,
},
["Reventón"] = {
1284965,
},
["Planeaesporas luminoso"] = {
1284973,
},
["[DNT] Conversation Start: Stage 02"] = {
1284974,
},
["[DNT] Conversation Start: Stage 02 -> Stage 03"] = {
1284975,
},
["Combinar esporadillos deliciosos"] = {
1284976,
},
["Enviando gato perdido a casa"] = {
1284979,
},
["Sinfonía lúgubre"] = {
1284980,
1284984,
1284994,
1284995,
1284996,
1285707,
1285708,
1286294,
1294752,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["Activación de aturdimiento de reventón"] = {
1284991,
},
["+20 p. de pesca de Midnight"] = {
1284998,
},
["Caracol espinoso puntiagudo"] = {
1284999,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Esfera de alma liberada"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["Esfera de alma"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["Iniciar a Jaina"] = {
1285045,
1285046,
1285048,
1285049,
},
["Invocar vuelo paranormal"] = {
1285050,
},
["[DNT] Holding Letter"] = {
1285063,
},
["Orbe gravitacional"] = {
1285066,
},
["Añadir aguja ritual de la Devoración"] = {
1285071,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_A01.m2"] = {
1285072,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B02.m2"] = {
1285073,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B01.m2"] = {
1285074,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B01.m2"] = {
1285075,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B02.m2"] = {
1285076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B03.m2"] = {
1285077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_C02.m2"] = {
1285078,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D01.m2"] = {
1285079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D02.m2"] = {
1285080,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_A01.m2"] = {
1285081,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B01.m2"] = {
1285082,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B02.m2"] = {
1285083,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_C01.m2"] = {
1285084,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_D01.m2"] = {
1285085,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B03.m2"] = {
1285086,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A01.m2"] = {
1285087,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A02.m2"] = {
1285088,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_A01.m2"] = {
1285089,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_B02.m2"] = {
1285090,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_C01.m2"] = {
1285091,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A01.m2"] = {
1285092,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A02.m2"] = {
1285093,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A03.m2"] = {
1285094,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B01.m2"] = {
1285095,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B02.m2"] = {
1285096,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A01.m2"] = {
1285097,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A02.m2"] = {
1285098,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A01.m2"] = {
1285099,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A02.m2"] = {
1285100,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_A01.m2"] = {
1285101,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B01.m2"] = {
1285102,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B02.m2"] = {
1285103,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A01.m2"] = {
1285104,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A02.m2"] = {
1285105,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A03.m2"] = {
1285106,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B01.m2"] = {
1285107,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B02.m2"] = {
1285108,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_B01.m2"] = {
1285109,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_D02.m2"] = {
1285110,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A01.m2"] = {
1285111,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A02.m2"] = {
1285112,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A01.m2"] = {
1285113,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A03.m2"] = {
1285114,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_A01.m2"] = {
1285115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_B02.m2"] = {
1285116,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_C01.m2"] = {
1285117,
},
["Añadir expositor \"No se permiten armas\" del camarero Bob"] = {
1285118,
},
["[DNT] Cosmetic Arrow Missile"] = {
1285125,
1285126,
1285127,
},
["[DNT] First Area Complete - Conversation"] = {
1285128,
},
["[DNT] Cancel Missiles"] = {
1285131,
},
["[DNT] Checkpoint Cosmetic Aura"] = {
1285136,
},
["Aro floreciente de clamaesporas"] = {
1285138,
},
["Esporazón de Pudrelodo"] = {
1285139,
1309012,
},
["[DNT] Ghost Effect"] = {
1285140,
},
["[DNT] Squish Eggs"] = {
1285142,
1285144,
},
["[DNT] Ramp Boost"] = {
1285143,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
