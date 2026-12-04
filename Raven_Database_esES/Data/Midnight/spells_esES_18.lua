local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["¡Pues esto ya está!"] = {
467776,
},
["Equipo Torq"] = {
467783,
1221300,
},
["Pilón de sobrecarga"] = {
467784,
1215531,
1215548,
1215556,
1215807,
1215819,
1215820,
1215822,
1215823,
1215824,
1222985,
1222986,
1222987,
},
["Línea de gorila"] = {
467785,
},
["Summon Scene (DNT)"] = {
467786,
},
["[DNT] Debug - Spawn TRAP (Near MAX Power)"] = {
467791,
},
["[DNT] Lorewalking Teleport to Drustvar"] = {
467795,
},
["Teletransporte: Estación de Bombeo"] = {
467798,
},
["Incinerator"] = {
467802,
467811,
467817,
467822,
},
["Invocar raya de maná"] = {
467806,
},
["Establecer mapa de piedra angular: Operación: Compuerta"] = {
467808,
},
["[DNT] Lorewalking Teleport to Freehold"] = {
467812,
},
["Carga interceptora"] = {
467815,
1277785,
},
["[Do not Use][DNT]Chase"] = {
467816,
},
["[DNT] Lorewalking Teleport to Vol'dun"] = {
467825,
},
["11.0.7 Zona de Vacío - Inmovilizar"] = {
467838,
},
["Summon Golem[DNT]"] = {
467842,
},
["[DNT] Echo Area Visual"] = {
467843,
},
["Cubierto de petróleo"] = {
467848,
},
["[DNT] Summon Xal'atath"] = {
467850,
},
["Sosteniendo una bomba del Vacío"] = {
467851,
},
["[ph] Detonate Void Bomb"] = {
467854,
},
["Faction Override - Horde (DNT)"] = {
467855,
},
["[DNT] Void Sapperbot - Spawn Cosmetics"] = {
467856,
},
["Recuperar las riendas"] = {
467857,
467859,
},
["Culebrón del amanecer"] = {
467860,
467865,
467872,
467874,
467979,
467984,
},
["Alma de Dragón"] = {
467861,
},
["Guerra de comida"] = {
467862,
467876,
},
["Baile zumbón"] = {
467867,
467977,
467980,
},
["Trampa de morador del páramo"] = {
467869,
},
["[DNT] Kill Guard"] = {
467878,
},
["[DNT] Arcane Shot Cosmetic - Impact"] = {
467881,
},
["Llamada de no-muerto"] = {
467886,
468018,
468022,
},
["Ñam"] = {
467887,
1270771,
},
["Carga penitente"] = {
467890,
467915,
1300843,
1300849,
1300850,
1300851,
1301141,
},
["Dádiva de la Protectora"] = {
467892,
},
["[DNT] Wind Dissolve + Transform Invis Stalker"] = {
467893,
},
["Antorus, el Trono Ardiente"] = {
467894,
},
["Zona antigravitatoria"] = {
467895,
467898,
},
["Cuerda de ébano"] = {
467897,
},
["Fan número 1 de Flarendo"] = {
467901,
},
["Fan número 1 de Torq"] = {
467903,
},
["MEJORAR"] = {
467904,
467905,
},
["Vacío purulento"] = {
467907,
},
["Garra de Vacío"] = {
467908,
},
["Pólvora desoladora"] = {
467911,
467912,
467913,
467914,
467922,
472084,
},
["Cofre de bólido"] = {
467920,
},
["Deber reavivado"] = {
467921,
467932,
467933,
},
["Disipación de Falla de Vacío"] = {
467923,
},
["Alambre vital"] = {
467926,
467927,
467928,
468021,
472982,
472988,
472993,
473005,
473020,
},
["Agua sustentadora"] = {
467931,
},
["Tormenta purificadora"] = {
467935,
468546,
},
["Mecalagarto derrotado"] = {
467940,
},
["Indumentaria: Armadura de tela de aspirante obsidiana"] = {
467943,
},
["Indumentaria: Armadura de cuero de aspirante obsidiana"] = {
467944,
},
["Indumentaria: Armadura de malla de aspirante obsidiana"] = {
467945,
},
["Indumentaria: Armadura de placas de aspirante obsidiana"] = {
467946,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador obsidiana"] = {
467947,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador obsidiana"] = {
467948,
},
["Indumentaria: Armadura de druida de Gladiador obsidiana"] = {
467949,
},
["Indumentaria: Armadura de evocador de Gladiador obsidiana"] = {
467950,
},
["Indumentaria: Armadura de cazador de Gladiador obsidiana"] = {
467951,
},
["Indumentaria: Armadura de mago de Gladiador obsidiana"] = {
467952,
},
["Indumentaria: Armadura de monje de Gladiador obsidiana"] = {
467953,
},
["Indumentaria: Armadura de paladín de Gladiador obsidiana"] = {
467954,
},
["Indumentaria: Armadura de sacerdote de Gladiador obsidiana"] = {
467955,
},
["Indumentaria: Armadura de pícaro de Gladiador obsidiana"] = {
467956,
},
["Indumentaria: Armadura de chamán de Gladiador obsidiana"] = {
467957,
},
["Indumentaria: Armadura de brujo de Gladiador obsidiana"] = {
467958,
},
["Indumentaria: Armadura de guerrero de Gladiador obsidiana"] = {
467959,
},
["Indumentaria de élite: Armadura de caballero de la Muerte de Gladiador obsidiana"] = {
467960,
},
["Indumentaria de élite: Armadura de cazador de demonios de Gladiador obsidiana"] = {
467961,
},
["Indumentaria de élite: Armadura de druida de Gladiador obsidiana"] = {
467962,
},
["Indumentaria de élite: Armadura de evocador de Gladiador obsidiana"] = {
467963,
},
["Indumentaria de élite: Armadura de cazador de Gladiador obsidiana"] = {
467964,
},
["Indumentaria de élite: Armadura de mago de Gladiador obsidiana"] = {
467965,
},
["Indumentaria de élite: Armadura de monje de Gladiador obsidiana"] = {
467966,
},
["Indumentaria de élite: Armadura de paladín de Gladiador obsidiana"] = {
467967,
},
["Indumentaria de élite: Armadura de sacerdote de Gladiador obsidiana"] = {
467968,
},
["Indumentaria de élite: Armadura de pícaro de Gladiador obsidiana"] = {
467969,
},
["Indumentaria de élite: Armadura de chamán de Gladiador obsidiana"] = {
467970,
},
["Indumentaria de élite: Armadura de brujo de Gladiador obsidiana"] = {
467971,
},
["Indumentaria de élite: Armadura de guerrero de Gladiador obsidiana"] = {
467972,
},
["Arsenal: armas de Gladiador obsidiana"] = {
467973,
467974,
},
["s[DNT] chloe movement force test"] = {
467981,
},
["Rescatando al juez Landro"] = {
467985,
467986,
468007,
468010,
1223583,
},
["Disfraz de gánster de Minahonda"] = {
467987,
},
["[DNT] Codex Spawn Cosmetic Visual"] = {
467989,
},
["Gorila derrotado"] = {
467993,
},
["Carga burbujeante"] = {
468002,
},
["[DNT] Sonic Screen FX"] = {
468004,
470394,
},
["[SIN USO]Lanzar hacha"] = {
468005,
468024,
468032,
},
["Arsenal de élite: armas de Gladiador obsidiana"] = {
468006,
},
["[DNT] Codex Overloaded Cosmetic Visual"] = {
468011,
468014,
468015,
468020,
},
["<DNT> Trading Post Credit"] = {
468013,
},
["Misil atado a la espalda"] = {
468016,
},
["Runa vinculada a la tormenta de taumaturgo de runas"] = {
468033,
472636,
472637,
},
["Orbe de doblegaolas Marea Oscura"] = {
468034,
472336,
472337,
},
["Calavera de pirata maldito"] = {
468035,
472228,
472232,
},
["[DNT] Chromie Stabilize Codex"] = {
468036,
},
["Bolsa triunfante de blasones de Minahonda tallados"] = {
468040,
},
["Ping Bees (DNT)"] = {
468042,
},
["[DNT] Chromie Maintains Codex: Chromie"] = {
468043,
},
["Mochila de celebración de blasones de Minahonda con runas"] = {
468045,
},
["[DNT] Trading Post Credit"] = {
468047,
1219007,
1288423,
1288435,
},
["Ping Bees Done (DNT)"] = {
468051,
},
["Rezón goblin"] = {
468063,
468064,
},
["Meca magnético de maestro chatarrero"] = {
468068,
},
["¡Hasta el cielo y más allá!"] = {
468073,
},
["Saltar del zepelín"] = {
468081,
},
["[DNT] Send Event - Q02 Accepted"] = {
468082,
},
["[DNT] Beckon"] = {
468083,
},
["Indumentaria: Armadura de tela de aspirante verdeante"] = {
468085,
},
["Indumentaria: Armadura de cuero de aspirante verdeante"] = {
468086,
},
["Indumentaria: Armadura de malla de aspirante verdeante"] = {
468087,
},
["Indumentaria: Armadura de placas de aspirante verdeante"] = {
468088,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador verdeante"] = {
468089,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador verdeante"] = {
468090,
},
["Indumentaria: Armadura de druida de Gladiador verdeante"] = {
468091,
},
["Indumentaria: Armadura de evocador de Gladiador verdeante"] = {
468092,
},
["Indumentaria: Armadura de cazador de Gladiador verdeante"] = {
468093,
},
["Indumentaria: Armadura de mago de Gladiador verdeante"] = {
468094,
},
["Indumentaria: Armadura de monje de Gladiador verdeante"] = {
468095,
},
["Indumentaria: Armadura de paladín de Gladiador verdeante"] = {
468096,
},
["Indumentaria: Armadura de sacerdote de Gladiador verdeante"] = {
468097,
},
["Indumentaria: Armadura de pícaro de Gladiador verdeante"] = {
468098,
},
["Indumentaria: Armadura de chamán de Gladiador verdeante"] = {
468099,
},
["Indumentaria: Armadura de brujo de Gladiador verdeante"] = {
468100,
},
["Indumentaria: Armadura de guerrero de Gladiador verdeante"] = {
468101,
},
["Indumentaria de élite: Armadura de caballero de la Muerte de Gladiador verdeante"] = {
468102,
},
["Indumentaria de élite: Armadura de cazador de demonios de Gladiador verdeante"] = {
468103,
},
["Indumentaria de élite: Armadura de druida de Gladiador verdeante"] = {
468104,
},
["Indumentaria de élite: Armadura de evocador de Gladiador verdeante"] = {
468105,
},
["Indumentaria de élite: Armadura de cazador de Gladiador verdeante"] = {
468106,
},
["Indumentaria de élite: Armadura de mago de Gladiador verdeante"] = {
468107,
},
["Indumentaria de élite: Armadura de monje de Gladiador verdeante"] = {
468108,
},
["Indumentaria de élite: Armadura de paladín de Gladiador verdeante"] = {
468109,
},
["Indumentaria de élite: Armadura de sacerdote de Gladiador verdeante"] = {
468110,
},
["Indumentaria de élite: Armadura de pícaro de Gladiador verdeante"] = {
468111,
},
["Indumentaria de élite: Armadura de chamán de Gladiador verdeante"] = {
468112,
},
["Indumentaria de élite: Armadura de brujo de Gladiador verdeante"] = {
468113,
},
["Indumentaria de élite: Armadura de guerrero de Gladiador verdeante"] = {
468114,
},
["Arsenal: armas de Gladiador verdeante"] = {
468115,
468116,
},
["Arsenal de élite: armas de Gladiador verdeante"] = {
468117,
},
["Ecos resonantes"] = {
468119,
468120,
472714,
1213814,
1218694,
1221441,
},
["Enfrascarte en tus pensamientos"] = {
468122,
1293351,
},
["Hacer una pregunta"] = {
468124,
1215711,
1242675,
1263291,
1281995,
1295002,
1295242,
1295250,
1295326,
1322965,
},
["[DNT] Tracking Quest: Learn where to go"] = {
468126,
},
["[DNT] Tracking Quest: Learn Cooktholomew's Real Name"] = {
468127,
},
["[DNT] Push Loot: Case Notes for Pirate Gastronomy"] = {
468130,
},
["[DNT] Debug - Amplification Sequence"] = {
468132,
},
["[DNT] Tracking: Identified Rogue's Thistle"] = {
468137,
},
["[DNT] Tracking: Identified Banana Rum Berries"] = {
468138,
},
["[DNT] Tracking: Identified Fire Breathing Chili Sac"] = {
468139,
},
["[DNT] Tracking: Identified Koatin's OIl"] = {
468140,
},
["[DNT] Tracking: Identified Deadwind Catfish"] = {
468141,
},
["[DNT] Tracking: Identified Giant Growth Fish"] = {
468142,
},
["[DNT] Tracking: Identified Sholazar Nettles"] = {
468143,
},
["[DNT] Tracking: Identified Highland Crawdaddies"] = {
468144,
},
["Raspón ardiente"] = {
468145,
},
["Faltriquera de blasones de Minahonda desgastados"] = {
468148,
},
["[DNT] Ping Duelist Boss"] = {
468150,
},
["Bolsa de blasones de Minahonda tallados"] = {
468151,
474279,
},
["Mochila de blasones de Minahonda con runas"] = {
468153,
},
["Cúmulo glorioso de blasones de Minahonda dorados"] = {
468158,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Full Path Version"] = {
468160,
},
["11.1 UM - LS03 - Q02 - CREDIT: Rat Underground Travel"] = {
468161,
},
["Hacha de leviatán"] = {
468162,
473656,
},
["Generic - Alpha 0% - No Aggro (30s) [DNT]"] = {
468163,
},
["Entregar escritura de El Gallagio"] = {
468171,
470946,
},
["Explosión de perdigones"] = {
468173,
468176,
468933,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Hígado rajado"] = {
468180,
468182,
},
["Pulling"] = {
468185,
},
["Reven"] = {
468186,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Abbreviated Path Version"] = {
468188,
},
["Rat Burrow - Alpha 0% - No Aggro (30s) [DNT]"] = {
468189,
},
["[DNT] Teleport to Burrow Exit"] = {
468191,
},
["¿Qué es ese tic-tac?"] = {
468193,
},
["Repulsión de vehículo"] = {
468203,
},
["Serpiente alada de madera"] = {
468205,
},
["Fuego incendiario"] = {
468207,
468214,
468216,
468223,
468486,
468487,
468489,
468490,
},
["Vulnerabilidad detectada"] = {
468210,
1213370,
1213371,
1213372,
},
["[DNT]Zeppelin"] = {
468212,
},
["Usar invento"] = {
468213,
},
["Culebrilla alada de madera"] = {
468228,
},
["Precios fulminantes"] = {
468229,
},
["Oleada hundida"] = {
468231,
468232,
468250,
},
["[DNT]Switch Phase"] = {
468238,
},
["[Do not Use][DNT]Explosive Smash"] = {
468239,
},
["Throw Leftovers [DNT]"] = {
468241,
},
["Comprobar ubicación"] = {
468243,
468244,
468419,
468420,
468423,
468424,
},
["Ascendiendo"] = {
468245,
468248,
},
["Buscando una ubicación para una nueva colmena."] = {
468251,
},
["[Do not Use][DNT]PH.Summon"] = {
468257,
},
["Throw Oil [DNT]"] = {
468259,
},
["Throw Wrench [DNT]"] = {
468265,
},
["¡Presa!"] = {
468276,
468608,
},
["¡Túmbate a la bartola!"] = {
468290,
},
["Silla de jardín cómoda"] = {
468291,
},
["Sin pulir"] = {
468292,
},
["[DNT] Pillow"] = {
468296,
},
["Resolución de Azeroth"] = {
468302,
},
["[DNT]Place Posters Kill Credit"] = {
468305,
},
["11.1 UM - LS03 - Q02 - Vendor -> Alley Abbreviated Path Version"] = {
468306,
},
["[DNT] Teleport to Burrow Entrance"] = {
468308,
},
["Favor de Pescan"] = {
468311,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Azerite Powder [DNT]"] = {
468313,
},
["\"Applied Mixology\" - Use Azerite Powder Controller [DNT]"] = {
468319,
},
["Succionador de Karazhan"] = {
468338,
},
["Buscando en la mochila..."] = {
468340,
},
["[DNT] Hey Everyone"] = {
468346,
},
["Alfombra de tejechizo encantada"] = {
468353,
},
["Pirateo mental"] = {
468355,
},
["\"Applied Mixology\" - Use Mana Cell Energy Controller [DNT]"] = {
468356,
},
["\"Applied Mixology\" - Use Void Essence Controller [DNT]"] = {
468357,
},
["Activando falla"] = {
468366,
},
["Montar en silla"] = {
468374,
1252023,
1264958,
},
["Conversation Aura: Talk/Question/Salute [DNT]"] = {
468384,
},
["[DNT]Ping Goblin HOA for Chance Say Random"] = {
468389,
},
["Escena del Portavoz"] = {
468390,
},
["Alfiletero"] = {
468392,
},
["[DNT] Subwoofer Visual State"] = {
468396,
},
["Queen's Guardian [DNT]"] = {
468402,
468403,
},
["Empalamiento brutal"] = {
468405,
},
["Actualización de la reina"] = {
468406,
468410,
},
["Marcar a la reina"] = {
468413,
},
["Explosión de viento en el blanco"] = {
468421,
468429,
468435,
468444,
474736,
474739,
474749,
474762,
474769,
734277,
1213180,
1251788,
1251798,
1280001,
},
["Blanco de forestal"] = {
468426,
},
["Barrica de artículos"] = {
468432,
468437,
472292,
},
["Más allá de la tumba"] = {
468450,
1289360,
},
["Sagrario de Dominación"] = {
468451,
},
["Sobrellevar la carga"] = {
468454,
},
["[DNT] Despawn Passengers"] = {
468470,
},
["[DNT] Anima Echo v3"] = {
468476,
},
["[DNT] Wayshrine Sparkle"] = {
468480,
},
["Imbuyendo bebida energética nueva"] = {
468496,
},
["[DNT] Floating Book Aura"] = {
468497,
},
["A prueba de hachas"] = {
468501,
},
["[DNT] Soulbinder Boss Cosmetic"] = {
468502,
},
["[DNT] Cultivated Poisons"] = {
468506,
},
["Alleria Windrunner"] = {
468510,
468511,
},
["[DNT] Trading Post Tracking - Photo Booth"] = {
468514,
},
["[DNT] Trading Post Tracking - Vista Point Prop"] = {
468515,
},
["\"Applied Mixology\" - Azerite Powder Use Visual [DNT]"] = {
468516,
},
["[DNT] Aura Animkit - Open -> Stand Loop"] = {
468517,
},
["Latigazo de miasma"] = {
468518,
},
["\"Applied Mixology\" - Mana Cell Energy Use Visual [DNT]"] = {
468519,
},
["Tormenta de vórtice"] = {
468520,
468521,
468524,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Mana Cell Energy [DNT]"] = {
468522,
},
["[DNT] Echo Device Missile Cosmetic"] = {
468525,
},
["\"Applied Mixology\" - Void Essence Use Visual [DNT]"] = {
468527,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Void Essence [DNT]"] = {
468529,
},
["[DNT] Echo Device Trail Scene"] = {
468530,
},
["[DNT] Boost Bunny Aura"] = {
468542,
},
["ReverseCast: Challenge Alpha [DNT]"] = {
468547,
468548,
},
["[DNT] Trading Post Traker - Anniversary Title Obtained"] = {
468550,
},
["Invocar al Peregrino"] = {
468551,
},
["Aferrarse a la vida"] = {
468565,
},
["Esperanza forjada"] = {
468566,
},
["Sanación completa periódica personal"] = {
468568,
},
["Golpe de ferrovil"] = {
468569,
},
["Heraldo de las tormentas"] = {
468571,
},
["Mojado"] = {
468573,
},
["Desastre concebido"] = {
468575,
468802,
468818,
468820,
470484,
},
["Shattering Sweep [DNT]"] = {
468576,
468577,
},
["[DNT] Quest End/Abandoned"] = {
468582,
},
["[DNT] Cone Slash"] = {
468583,
},
["Latigazo potenciador"] = {
468585,
},
["[DNT] Trading Post Tracker - HS Game Complete"] = {
468586,
},
["Maldición naga"] = {
468589,
},
["[DNT] Darkfuse Demolitionist Cosmetic"] = {
468599,
},
["Escombros de presa"] = {
468604,
468606,
},
["Glifo de la Palma del tigre"] = {
468605,
},
["Playing Ball [DNT]"] = {
468607,
473392,
1217089,
},
["Glyph Dummy Aura"] = {
468609,
},
["Cleanup After Cutscene MCS [DNT]"] = {
468610,
},
["[DNT]In Chains"] = {
468612,
},
["Chispa saltarina"] = {
468613,
468616,
468618,
468619,
468647,
468648,
468844,
468845,
1218598,
},
["Rugido desafiante"] = {
468617,
},
["Rasgadura superior"] = {
468623,
},
["Desgarro superior"] = {
468624,
},
["Conducto cargado"] = {
468625,
},
["[DNT] Water Cosmetic"] = {
468628,
},
["[DNT] Set World State"] = {
468629,
},
["KC: Civilian Rescued [DNT]"] = {
468634,
},
["[DNT] Tripwire"] = {
468636,
1242833,
1257118,
},
["[DNT] Tripwire Beam"] = {
468637,
},
["Cuerda con trampa del páramo"] = {
468640,
},
["[DNT]Q01 Belx Proxy Convo"] = {
468641,
},
["[DNT] Ping Tripwire Creator"] = {
468642,
1257120,
},
["[DNT] Attune Fizzle"] = {
468645,
},
["[DNT] Attune Success"] = {
468646,
},
["Desarmando cuerda con trampa"] = {
468650,
},
["Bombardeo de sangre negra"] = {
468651,
470302,
},
["Indicando"] = {
468652,
},
["[DNT]Summon Keets"] = {
468657,
},
["Carnicería elemental"] = {
468658,
468660,
472312,
},
["[DNT]Keets Explsion"] = {
468662,
},
["Calamidad elemental"] = {
468663,
468665,
},
["[DNT]Keets Explosion Do Not Use"] = {
468664,
},
["[DNT]Explosion Effect"] = {
468669,
},
["Profundidades de Roca Negra (banda normal)"] = {
468675,
468676,
},
["Cangrejobomba"] = {
468679,
468680,
},
["[DNT] Attune Explode"] = {
468681,
},
["Escáner de cristal aumentado"] = {
468682,
471161,
},
["Llave bumerán"] = {
468691,
},
["Dinamita Hierro Negro"] = {
468692,
468795,
468796,
},
["Destrucción descontrolada"] = {
468694,
469708,
},
["Carcaj de piel de serpiente"] = {
468695,
},
["[DNT]Darkfuse Smuggler Attack"] = {
468699,
},
["Golpes serpenteantes"] = {
468701,
1282710,
},
["[DNT] Can See Renzik and Gazlowe End Loc 2"] = {
468702,
},
["Ritmo serpenteante"] = {
468703,
},
["Bendición serpenteante"] = {
468704,
1305165,
1305166,
},
["[DNT] Floating Projections Bronze Effects - Tanaris"] = {
468706,
},
["[DNT] Chromie Changes Codex CDI"] = {
468708,
},
["[DNT]Summon Glizza"] = {
468709,
},
["[DNT]Summon Razi"] = {
468711,
},
["[DNT] Pamsy's Crew"] = {
468712,
},
["[DNT] Chromie Changes Codex CDI - Passenger"] = {
468715,
},
["Baba muy pegajosa"] = {
468716,
468721,
},
["Ignición astral"] = {
468717,
},
["Balloon Burst (DNT)"] = {
468718,
474648,
1213237,
1213262,
1213264,
1213265,
1213266,
1213267,
1213293,
1213294,
1213295,
1213296,
},
["Plantar carga de seforio"] = {
468724,
468726,
},
["Carga de seforio"] = {
468727,
},
["Mug toma el control"] = {
468728,
},
["Embate viscoso"] = {
468730,
468734,
},
["[DNT] Summon Gold-Crazed Creatures"] = {
468731,
},
["Abriendo cofre de objetos perdidos"] = {
468732,
},
["Cuerno de Sentencia"] = {
468739,
},
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["Estrellas giratorias"] = {
468743,
},
["[DNT] Ping Vrykul Area Trigger"] = {
468744,
},
["Fuerza cristalina"] = {
468745,
},
["Bazooka Visual (DNT)"] = {
468752,
},
["[DNT] Crystalline Zap Visual"] = {
468753,
},
["Electrocución cristalina"] = {
468754,
},
["Explosión de bazuca"] = {
468755,
468756,
1225223,
},
["Bazooka Ping (DNT)"] = {
468760,
},
["Pisotón esparcido"] = {
468765,
},
["Special Assignment Unlocked"] = {
468772,
},
["[DNT] Ping Inert Guard Area Trigger"] = {
468786,
},
["Vrykul Spawn [DNT]"] = {
468787,
},
["[DNT] Cosmetic - Rummage Dirt"] = {
468788,
},
["Gigamuerte"] = {
468791,
},
["Zee está tomando el control"] = {
468794,
},
["Fajín verde"] = {
468797,
},
["Hacer trampas"] = {
468801,
},
["Agitación viscosa"] = {
468803,
},
["[DNT] Ride Mana Ray"] = {
468804,
470256,
},
["Gigachispa"] = {
468811,
468812,
468813,
468815,
468824,
468831,
468863,
469083,
469084,
},
["Saltar por los aires"] = {
468814,
},
["[DNT] Ping Duelists"] = {
468819,
},
["[DNT] Ping Duelists - On Death/Leave Combat"] = {
468821,
},
["Rechazar Sombras"] = {
468827,
},
["[DNT] Kill Credit: Open Chest"] = {
468834,
},
["[DNT]Q02 Turn In Proxy Convo"] = {
468835,
},
["Chispas saltarinas"] = {
468841,
468846,
},
["Cheer on Cast [DNT]"] = {
468847,
},
["Chupiestallido"] = {
468855,
468857,
},
["[DNT]Flag Tracking Quest - Cauldron"] = {
468856,
},
["[DNT]Flag Tracking Quest - Abandoned Toolbox"] = {
468858,
},
["[DNT]Flag Tracking Quest - Unsupervised Takeout"] = {
468859,
},
["[DNT]Flag Tracking Quest - Golf Club"] = {
468860,
},
["[DNT]Flag Tracking Quest - Cocktail"] = {
468861,
},
["[DNT]Flag Tracking Quest - Kaja Cooler"] = {
468864,
},
["[DNT]Flag Tracking Quest - Barbecue"] = {
468865,
},
["[DNT]Flag Tracking Quest - Cards"] = {
468866,
},
["Ascensor de lujo"] = {
468868,
},
["[DNT] Use Spring Taxi"] = {
468870,
468871,
},
["Asfalto rojo"] = {
468872,
469794,
469829,
1263617,
},
["Trigger Event"] = {
468875,
},
["Summon Vrykul [DNT]"] = {
468876,
469366,
},
["Tiro de hachazo doble"] = {
468877,
469490,
469491,
469601,
1220398,
1220399,
1220447,
1223085,
},
["Xal'atath teleporting"] = {
468878,
},
["Temblar y sofocar"] = {
468886,
468907,
468920,
470656,
},
["\"Market Research\" - Hips Stand and Drink [DNT]"] = {
468905,
},
["Despertar de memoria"] = {
468906,
1217307,
},
["[DNT]Summon 3 Minus Slimes"] = {
468910,
},
["[DNT]Summon Random Slimes"] = {
468911,
},
["Destrozaorejas"] = {
468915,
},
["[DNT] Stave Bunny - Maintain Summon"] = {
468916,
},
["[DNT] Stave Bunny - Summon"] = {
468917,
},
["[DNT] Start Heaps Arrival Conversation"] = {
468918,
},
["[DNT]Summon 2 Regular Slimes"] = {
468921,
},
["[DNT]Summon 1 Big Slime"] = {
468922,
},
["Orden implacable"] = {
468931,
468935,
},
["Golpe de llave"] = {
468932,
},
["Champiñón buscasol"] = {
468936,
468938,
1280212,
},
["[DNT] Abandoned Quest: Lost & Found"] = {
468937,
},
["[DNT] In Own Plot"] = {
468939,
},
["¡SILENCIO!"] = {
468940,
},
["Último aviso"] = {
468942,
468945,
468949,
468952,
470974,
1250126,
},
["[DNT] Stave Bunny Target - Maintain Summon"] = {
468943,
},
["[DNT] Stave Bunny Target - Summon"] = {
468944,
},
["Countdown"] = {
468946,
468947,
468948,
468951,
468953,
},
["Vrykul Spawn Memory Test [DNT]"] = {
468950,
},
["[DNT] Teleport Random"] = {
468956,
},
["Mirar abajo"] = {
468957,
},
["Bola de maravilla"] = {
468958,
468968,
468970,
473032,
473040,
},
["Impacto astronómico"] = {
468960,
},
["Cosmetic - Void Beam"] = {
468961,
},
["[Do not use][DNT]Ferocious Slam"] = {
468972,
},
["Berserk [DNT]"] = {
468973,
},
["Separar"] = {
468979,
468989,
468991,
468995,
470973,
},
["Decibelios aullantes"] = {
468980,
470701,
},
["[DNT] Remove Item: Well-Worn Journal"] = {
468992,
},
["[DNT]Phase Joseph Kill Credit"] = {
468996,
},
["[DNT] Spawn Wave Bunnies"] = {
468998,
},
["Gaitas gemebundas"] = {
469001,
469002,
},
["Cañón de la Guardia de las Sombras"] = {
469003,
},
["Salva de estrellas"] = {
469004,
1265826,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["Esquife de la Guardia de las Sombras"] = {
469011,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["Ralia Cazasueños"] = {
469014,
},
["Mantener asignador de misión de ingredientes"] = {
469017,
},
["[DNT] Remove Item: Mechanical Mouse"] = {
469018,
},
["[DNT] Remove Item: Ivory Locket"] = {
469019,
},
["[DNT] Mech Electric VFX"] = {
469022,
1217966,
},
["[DNT] Q07a - Echoes Visible"] = {
469027,
},
["Sinfonía de gritos"] = {
469030,
},
["Mirada de terror"] = {
469031,
469032,
},
["Palabra de las Sombras: ansiedad"] = {
469034,
469035,
469099,
471266,
471268,
},
["Crescendo de terror"] = {
469038,
},
["Punzada de pánico"] = {
469039,
},
["[DNT] Echo Surveyor Blastoff"] = {
469040,
},
["Tortura agonizante"] = {
469041,
469074,
469108,
469117,
469124,
},
["[DNT] Interrupt Proc"] = {
469042,
},
["Metralla abrasadora"] = {
469043,
469052,
472333,
},
["Apply Goblin Mask [DNT]"] = {
469044,
},
["Título de la celebración bronce: Prospector del Núcleo de Magma"] = {
469046,
},
["Título de la celebración bronce: Graduado de Karazhan"] = {
469048,
},
["[DNT] Board Game Cosmetic"] = {
469050,
},
["On Quest Accept - Alleria Windrunner"] = {
469071,
},
["[DNT] Battlefield Explosion - Trigger Random Explosion"] = {
469078,
},
["[DNT] Battlefield Explosion - 001"] = {
469089,
},
["Resguardo luminoso"] = {
469095,
469098,
},
["[DNT] Can Start Q07/08 Conversation"] = {
469096,
},
["[DNT] Start Q07/08 Conversation"] = {
469097,
},
["[DNT] Trigger on Missle"] = {
469100,
},
["[DNT] Battlefield Explosion - 002"] = {
469102,
},
["[DNT] Battlefield Explosion - 003"] = {
469103,
},
["[DNT] Battlefield Explosion - 004"] = {
469104,
},
["Runa vrykul"] = {
469109,
469111,
},
["[DNT] Battlefield Explosion - 005"] = {
469116,
},
["[DNT]Q09 Proxy Convo"] = {
469118,
},
["Fundecaras"] = {
469119,
},
["Ausencia cristalina"] = {
469120,
},
["[DNT] Chromie Transforms"] = {
469125,
},
["Desaparición periódica de objetos del juego"] = {
469130,
470622,
},
["Acorde de potencia"] = {
469136,
469137,
},
["[DNT] Close to Durzan"] = {
469164,
},
["[DNT] Cancel Close to Durzan"] = {
469165,
},
["\"Market Research\" - Bakishroth Clone Name Change [DNT]"] = {
469171,
},
["[DNT] Tuning Stave Bunny Visual"] = {
469175,
},
["[DNT] Can Start Q010/011 Conversation"] = {
469176,
},
["[DNT] Start Q010/011 Conversation"] = {
469177,
},
["[DNT] Summon Stave"] = {
469178,
},
["[DNT] Maintain - Summon Stave"] = {
469179,
},
["\"An Eye for Trouble\" - Bakishroth the Empowered Flavor Beam [DNT]"] = {
469185,
},
["Escombros mecánicos"] = {
469192,
},
["Etiqueta de cohete destructor J-16"] = {
469196,
},
["[DNT]Q013 Turn In Proxy Convo"] = {
469197,
},
["Cohete destructor J-16"] = {
469200,
469281,
469282,
},
["¡Saqueo desde las alturas!"] = {
469205,
469408,
},
["[DNT]Chain Beam"] = {
469207,
},
["Garrotazo brutal"] = {
469213,
469214,
469215,
1219406,
1219407,
1219418,
1219419,
},
["[DNT] Visiting Neighbor Plot"] = {
469226,
},
["Cleanup After Cutscene FWT [DNT]"] = {
469240,
},
["Cleanup After Cutscene FID [DNT]"] = {
469241,
},
["Lanzamiento de muestra"] = {
469242,
469243,
},
["[DNT] Summon Guard"] = {
469244,
},
["[DNT] Ping Big Kinook"] = {
469249,
},
["[DNT] Ping Lorewalker Cho"] = {
469250,
},
["[DNT] Ping Maru"] = {
469251,
},
["[DNT] Ping Reshad"] = {
469252,
},
["[DNT] Ping Jepetto"] = {
469253,
},
["Cartas"] = {
469255,
469256,
},
["[DNT] Inert Area Trigger"] = {
469264,
469267,
469268,
469269,
},
["[DNT] Summon Companion"] = {
469275,
},
["Sacrificio digno"] = {
469279,
469283,
},
["Gigabobinas"] = {
469286,
469293,
469295,
1219100,
1224378,
},
["[DNT] Leaky Gasket Interact"] = {
469288,
469289,
},
["Summon Hyena - Sound Only"] = {
469291,
},
["Summon T0 Slime (3) [DNT]"] = {
469292,
},
["Summon T1 Slime (1) [DNT]"] = {
469294,
},
["Controles saboteados"] = {
469297,
1220669,
1220848,
},
["Summon Corpse Bird - Sound Only"] = {
469298,
},
["[DNT] Exit Teleport"] = {
469299,
},
["Generar escombros"] = {
469300,
469323,
},
["Corcel de libertad"] = {
469304,
},
["Llevando fuegos artificiales"] = {
469307,
},
["[DNT] Combat Role Unset"] = {
469310,
},
["[DNT] No Curio Selected"] = {
469315,
},
["Luchar contra el mal"] = {
469317,
},
["Llamarada purgante"] = {
469318,
469572,
},
["Vehículo de fuegos artificiales"] = {
469319,
},
["Protección justa"] = {
469321,
},
["Semblante de la Luz"] = {
469325,
},
["Ingredient A - Visuals"] = {
469336,
},
["Fuerza sagrada"] = {
469337,
},
["Tragoceniza imbuida"] = {
469338,
},
["Hacha envuelta en telarañas"] = {
469339,
},
["Reverberación devastadora"] = {
469340,
},
["Hacha de guardia de la arboleda"] = {
469341,
},
["Lirio ópalo"] = {
469342,
},
["Perla de jade"] = {
469343,
},
["Trueno fundido"] = {
469344,
469346,
1220842,
},
["[DNT] Shadowcrown Suicide Spell"] = {
469354,
},
["Gigabomba"] = {
469359,
469361,
1218983,
1218984,
1226627,
},
["Gigabomba cargada"] = {
469360,
469362,
469373,
469390,
469395,
1218500,
},
["Arrojar gigabomba"] = {
469363,
471592,
1226597,
1226633,
1226634,
},
["[DNT] Trigger on Missile"] = {
469367,
},
["I'm Dead !(DNT)"] = {
469368,
},
["¡Llevando la bola bum!"] = {
469381,
469412,
},
["Golpecito a bola bum"] = {
469383,
1225112,
1225119,
1225120,
1225121,
},
["Gigabomba transportada"] = {
469387,
},
["Herida perforante"] = {
469391,
469393,
},
["Bajo pesado"] = {
469392,
},
["11.1 Undermine - WQ - Simple 07 - Bilgewater - Credit and Aura Remove [DNT]"] = {
469394,
},
["Return Boomball - COSMETIC"] = {
469398,
},
["Improvisación resonante"] = {
469399,
},
["[DNT] Wastelanders Dissolve Out"] = {
469401,
},
["[DNT] Sand Camera Effect"] = {
469402,
},
["[DNT] Sand Dissolve Long"] = {
469403,
},
["¡Giga-BUM!"] = {
469404,
1223905,
},
["¡Reconocimiento!"] = {
469405,
},
["[DNT] Wastelanders Dissolve Out - No Anim"] = {
469406,
},
["[DNT] Moira Thaurissan"] = {
469407,
469418,
469437,
469448,
469450,
469501,
469502,
469503,
469504,
469505,
469506,
469507,
469508,
469509,
469510,
469511,
469512,
469513,
469514,
469515,
469516,
469517,
469518,
469519,
469520,
469522,
469523,
469524,
469525,
469526,
469527,
469528,
469529,
469530,
469531,
469532,
469533,
469534,
469535,
469536,
469538,
469539,
469540,
469541,
469542,
469543,
469544,
469545,
469546,
469547,
469549,
469550,
469551,
469552,
469553,
469554,
469555,
469556,
469557,
469558,
469559,
469560,
469561,
469562,
469563,
},
["Espuelas divinas"] = {
469409,
},
["Una justa recompensa"] = {
469411,
469413,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Oleada resonante"] = {
469425,
469426,
469427,
470964,
471221,
},
["Oleadas resonantes"] = {
469429,
},
["Céfiro de Cyrce"] = {
469431,
470168,
},
["[DNT] Cosmetic - Emote Reading Book [5sec]"] = {
469432,
},
["[DNT] Force Kelsey Yance: Read a Book"] = {
469438,
},
["Guardia inspirada"] = {
469439,
},
["Indulto sagrado"] = {
469445,
},
["Égida absoluta"] = {
469447,
},
["[DNT] In Area"] = {
469451,
},
["Ingredient B - Visuals"] = {
469453,
},
["Crear objeto para las manos"] = {
469459,
},
["Ingredient C - Visuals"] = {
469462,
},
["[DNT] Fortune Marker - 02 - Face: 01 Ace"] = {
469464,
},
["[DNT] Fortune Marker - 02 - Face: 02 Two"] = {
469465,
},
["[DNT] Fortune Marker - 02 - Face: 03 Three"] = {
469466,
},
["[DNT] Fortune Marker - 02 - Face: 04 Four"] = {
469467,
},
["Ingredient D - Visuals"] = {
469468,
},
["[DNT] Fortune Marker - 02 - Face: 05 Five"] = {
469469,
},
["[DNT] Fortune Marker - 02 - Face: 06 Six"] = {
469470,
},
["[DNT] Fortune Marker - 02 - Face: 07 Seven"] = {
469471,
},
["[DNT] Fortune Marker - 02 - Face: 08 Eight"] = {
469472,
},
["Tiro diestro negro"] = {
469473,
469474,
469594,
469595,
469625,
},
["Alcance divino"] = {
469476,
},
["[DNT] Low Breath Warning"] = {
469477,
},
["Zarpas de lodo"] = {
469478,
469479,
469480,
472878,
},
["[DNT][DNT] Earthen Female Spyglass"] = {
469482,
},
["[DNT] Wastelander Dissolve In"] = {
469483,
},
["[DNT] Crate"] = {
469485,
},
["[DNT] Writ-weaver Dissolve In"] = {
469488,
},
["[DNT] Summoner Reverse Cast"] = {
469494,
},
["[DNT] Ping Stave Bunnies"] = {
469495,
},
["Aura de cueva"] = {
469498,
469500,
},
["Tajo de rectitud"] = {
469564,
469568,
},
["[DNT] Hammering"] = {
469565,
469567,
1260350,
},
["Prueba de sonido"] = {
469573,
469631,
},
["[DNT][DNT] Random Teleport"] = {
469574,
},
["Inhyldir la Maldita"] = {
469589,
469590,
},
["[DNT] Ale Spill"] = {
469591,
469603,
},
["[DNT] Wastelanders Dissolve Out 02"] = {
469596,
},
["[DNT] Wind Dissolve + Transform Invis Stalker - Fast"] = {
469598,
},
["[DNT] Mopping"] = {
469600,
},
["Remolinos llameantes"] = {
469608,
469621,
469633,
470175,
470190,
470212,
1251260,
1283558,
1283559,
1283561,
1283566,
1310119,
},
["Door VFX"] = {
469609,
},
["Colmillo de las Sombras"] = {
469610,
},
["Estandarte templado algariano"] = {
469612,
},
["Estandarte preciado algariano"] = {
469613,
},
["Estandarte desvinculado algariano"] = {
469614,
},
["Estandarte algariano de la [temporada]"] = {
469615,
},
["Estandarte prestigioso de Campeón forjado"] = {
469616,
},
["Estandarte prestigioso de Campeón preciado"] = {
469617,
},
["Estandarte prestigioso de campeón astral"] = {
469618,
},
["Estandarte prestigioso de campeón de la [temporada]"] = {
469619,
},
["Sombra espeluznante"] = {
469620,
},
["Llevar miniamplificador"] = {
469639,
},
["Soltar miniamplificador"] = {
469640,
469641,
},
["Regando planta"] = {
469643,
},
["Prueba de armas"] = {
469645,
},
["Furia de Orweyna"] = {
469649,
469747,
469810,
473911,
473952,
473968,
},
["Demasiada expectación..."] = {
469650,
469662,
1218045,
},
["Raíces destructivas"] = {
469654,
},
["Progreso de poción"] = {
469655,
},
["Remove a Stack [DNT]"] = {
469656,
1270698,
1270777,
},
["Indumentaria: Atavío de vinculahechizos de Gelidar"] = {
469657,
},
["Placa de batalla de rabioso de Jotunheim"] = {
469658,
},
["Placa de batalla de libramorte Ymirjar"] = {
469659,
},
["Indumentaria: Equipo de exploradora Brunnhildar"] = {
469660,
},
["Indumentaria: Ajuar de acechador Drakkari"] = {
469661,
},
["Indumentaria: Vestimentas de brujo Sombraluna"] = {
469663,
},
["Indumentaria: Vestiduras de sacerdote Auchenai"] = {
469664,
},
["Indumentaria: Vestiduras de anacoreta de Telhamat"] = {
469665,
},
["Indumentaria: Equipo de batalla de místico Puño de Roca"] = {
469666,
},
["Indumentaria: Equipo de batalla de ensalmador Cenarion"] = {
469667,
},
["Distorsión de eco"] = {
469671,
469705,
},
["[DNT] Brawl Aura"] = {
469693,
},
["[DNT]Stomp Termite"] = {
469696,
},
["[DNT]Termite Aura"] = {
469697,
},
["Templado en batalla"] = {
469701,
469703,
469704,
469814,
469822,
},
["Quemadura descontrolada"] = {
469715,
469719,
},
["[DNT] Invisible Vehicle"] = {
469720,
},
["Babas restantes"] = {
469721,
469811,
469812,
},
["Torrente mental"] = {
469722,
469723,
469724,
},
["Gigacontroles"] = {
469725,
469726,
469728,
469740,
470098,
1224019,
1225164,
},
["Cancel Arc Emitter [DNT]"] = {
469727,
},
["[DNT] Surveyor Destroy"] = {
469738,
},
["[DNT] Echo Surveyor Object Attachment"] = {
469745,
},
["[DNT] Balloon Aura - Trading Post - Light Blue"] = {
469748,
},
["Sosteniendo fuegos artificiales"] = {
469749,
},
["¡Hace falta un ingrediente!"] = {
469750,
},
["[DNT] Balloon Aura - Trading Post - Light Blue - Trading Post Credit"] = {
469751,
},
["[DNT] Balloon Aura - Trading Post - Dark Blue - Trading Post Credit"] = {
469752,
},
["[DNT] Balloon Aura - Trading Post - Bronze - Trading Post Credit"] = {
469755,
},
["[DNT] Balloon Aura - Trading Post - Gold - Trading Post Credit"] = {
469756,
},
["[DNT] Balloon Aura - Trading Post - Dark Blue"] = {
469757,
},
["[DNT] Balloon Aura - Trading Post - Bronze"] = {
469760,
},
["[DNT] Balloon Aura - Trading Post - Gold"] = {
469763,
},
["Magma cauterizante"] = {
469765,
},
["Detonación de gigabomba"] = {
469767,
469795,
469808,
},
["Corazón de Roccor"] = {
469768,
},
["Fuerza férrea"] = {
469769,
},
["Convocatoria bendita"] = {
469770,
},
["Cosmetic - Goo Spash (Green) [DNT]"] = {
469782,
},
["Cosmetic - Goo Spash (Purple) [DNT]"] = {
469783,
},
["Cosmetic - Goo Spash (Blue) [DNT]"] = {
469785,
},
["11.1 Undermine - Bilgewater - Simple 06 - Cancel Firework Aura"] = {
469786,
},
["Cosmetic - Goo Spash (Red) [DNT]"] = {
469787,
},
["[DNT] Dance Party"] = {
469790,
},
["[DNT]Gryphon Corruption Beam"] = {
469791,
},
["Por la Alianza"] = {
469801,
472307,
1267100,
},
["Arena de bolsillo"] = {
469802,
},
["Eructo de burbuja"] = {
469816,
469818,
},
["Catapum"] = {
469824,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Transcribiendo datos científicos"] = {
469827,
},
["Participación en la historia - Historia 01"] = {
469830,
},
["Megatromba de lava"] = {
469833,
469835,
469842,
469851,
469864,
},
["¡En trance!"] = {
469834,
472298,
472299,
1218351,
},
["Anim Replacement - WAWalk over Walk"] = {
469836,
},
["Participación en la historia - Historia 02"] = {
469837,
},
["Participación en la historia - Historia 03"] = {
469838,
},
["[DNT]Gryphon Visual Spell"] = {
469839,
},
["Customspell02 > Customspell04 [DNT]"] = {
469844,
},
["Centinela - Búho - Fundido"] = {
469845,
},
["Centinela - Búho - Salida"] = {
469846,
},
["[DNT] Debug"] = {
469852,
},
["|cffFFD200Soltar vela"] = {
469853,
},
["|cffFFD200Soltar tótem de aire"] = {
469854,
},
["[DNT] Barge Visual"] = {
469856,
},
["[DNT] Ride Barge - Pt 3"] = {
469860,
},
["[DNT] Ride Barge - Pt 2"] = {
469861,
},
["[DNT] Ride Barge - Pt 0"] = {
469862,
},
["[DNT] Ride Barge - Pt 1"] = {
469863,
},
["Profundidades de Roca Negra (banda BB)"] = {
469866,
469867,
469868,
},
["Arremetida de segador"] = {
469870,
},
["Pulso de relámpagos"] = {
469871,
},
["Vuelo constante presto"] = {
469875,
},
["Escamas con púas"] = {
469880,
},
["Fuego refinador"] = {
469882,
469883,
},
["Reprimenda autoritaria"] = {
469886,
},
["Ojo de Kezan"] = {
469888,
469889,
},
["Esquirla de Pirofrío"] = {
469890,
},
["Nivelando tierra"] = {
469894,
},
["[DNT] Crystalline Charge Visual"] = {
469896,
},
["Carga cristalina"] = {
469897,
},
["Hambre vil"] = {
469898,
},
["Descarga de chatarra"] = {
469900,
469901,
},
["[DNT] FX"] = {
469902,
},
["Caja mecanizada de gólem"] = {
469915,
},
["Dando cuerda"] = {
469917,
1300670,
},
["Runa invocadora de Drog'rel"] = {
469922,
},
["[DNT] Fireworks"] = {
469923,
},
["Emboscada fantasmal"] = {
469924,
},
["Frente de magma"] = {
469933,
},
["Ataque magmático"] = {
469934,
469935,
},
["Báculo de sabiduría orientadora"] = {
469936,
},
["Guiado por golpe crítico"] = {
469937,
},
["Guiado por la celeridad"] = {
469938,
},
["Guiado por la maestría"] = {
469941,
},
["Guiado por la versatilidad"] = {
469942,
471531,
},
["Gracia persistente"] = {
469945,
469946,
469947,
469948,
},
["[DNT] Barge Interact"] = {
469949,
},
["Punta ardiente"] = {
469951,
},
["[DNT] General Angerforge"] = {
469953,
},
["Imbuido de relámpagos"] = {
469956,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["[DNT]Teleport Void Fragment"] = {
469960,
469961,
},
["Vacío palpitante"] = {
469963,
469964,
472681,
},
["Fracturado"] = {
469965,
469966,
469967,
},
["[DNT] Wounded Ray"] = {
469969,
},
["[DNT] Warp Stalker Emerge"] = {
469972,
},
["Give Lime [DNT]"] = {
469973,
},
["[DNT] Shahata - Summon"] = {
469975,
},
["[DNT] Shahata - Maintain Summon"] = {
469976,
},
["Trabajando en ello"] = {
469977,
},
["[DNT] Summon Shahata + Bunny"] = {
469978,
},
["[DNT] Spawn Warpstalker"] = {
469979,
},
["Holding Drink [DNT]"] = {
469980,
},
["Barrera matabloque"] = {
469981,
472481,
1214843,
1214850,
1215504,
},
["[DNT]Rouse Worker"] = {
469983,
},
["Piel de tempestad endurecida"] = {
469989,
},
["[DNT][DNT] Select Scenario Step"] = {
470000,
},
["Salpicadura tropical"] = {
470008,
},
["Patada heroica"] = {
470013,
},
["Invocar altavoz"] = {
470019,
},
["Hechizo distintivo"] = {
470021,
},
["[DNT] Dawnbreaker Interior Player Remover"] = {
470023,
470030,
},
["Enredaderas filosfixia"] = {
470038,
470039,
470041,
470043,
472794,
472819,
472858,
473508,
},
["Embate de cristal"] = {
470040,
},
["Gran botón rojo de Torq"] = {
470042,
470286,
},
["Periodic Check (DNT)"] = {
470045,
},
["Energy to 0 [DNT]"] = {
470048,
},
["D.I.E."] = {
470055,
},
["Llamarada voltaica"] = {
470057,
1259101,
},
["Agua fusionada"] = {
470076,
470077,
},
["[DNT] Crash - Fade to Black"] = {
470083,
},
["[DNT] Phase Transition Cover"] = {
470084,
},
["Marcar tarjeta de bingo"] = {
470086,
},
["Charco de oro fundido"] = {
470088,
470089,
1218432,
},
["Dúo dividido"] = {
470090,
470091,
},
["[DNT] Reliquary Cosmetic Attachment"] = {
470093,
},
["Prototipo inestable"] = {
470096,
470097,
470102,
470106,
470298,
470324,
470329,
470390,
470400,
473664,
473667,
474252,
1216404,
},
["[DNT] Cosmetic Channel Effect"] = {
470111,
},
["[DNT] Exit Mount Spell"] = {
470114,
1231026,
},
["[DNT] Disable Auto Attack"] = {
470115,
},
["Golpe de escarmiento"] = {
470116,
},
["Espada y escudo de juguete"] = {
470119,
},
["Guja de guerra de Azzinoth"] = {
470130,
},
["[DNT]Flag Tracking Quest - Unexploded Firework"] = {
470133,
},
["Entregar periódico"] = {
470135,
470139,
},
["Caída elegante"] = {
470137,
470138,
},
["Informed Citizen - Name Override [DNT]"] = {
470140,
},
["Cosmetic - Reading Scroll, Upper Only"] = {
470141,
},
["Sierra pequeña"] = {
470143,
},
["Malinformed Citizen - Name Override [DNT]"] = {
470145,
},
["[DNT] Lightning Teleport Visual"] = {
470148,
},
["[DNT] Teleport to Ground"] = {
470155,
},
["Infusión de magma"] = {
470164,
},
["Superenergizado"] = {
470167,
},
["Ladrones de la sirena"] = {
470169,
},
["Alas de la sirena"] = {
470170,
},
["Escuadrón artificiero"] = {
470172,
473075,
473077,
473078,
},
["[DNT]Flag Tracking Quest - Inert Plunger Activated"] = {
470174,
},
["Canalización de marea"] = {
470178,
},
["Tempestad emergente"] = {
470183,
},
["[DNT] Test Black Rook Hold"] = {
470185,
},
["Act 1 - Q04a/b - Quest Accept Conversation [DNT]"] = {
470189,
},
["Bird Purchase Confirmed [DNT]"] = {
470192,
470193,
},
["Bird Purchase Maintain [DNT]"] = {
470195,
},
["Bird Summon [DNT]"] = {
470196,
},
["Bendición del morador del mar"] = {
470197,
},
["Piropulgas"] = {
470200,
470209,
470228,
},
["Atadura de choque"] = {
470202,
},
["Azotallamas"] = {
470207,
},
["Arrojar magma"] = {
470210,
},
["Calor corrosivo"] = {
470211,
},
["Misil mágico"] = {
470215,
},
["Agarre angustioso"] = {
470217,
},
["Locura susurrante"] = {
470221,
},
["Quemadura de llama de las Sombras"] = {
470225,
},
["Magma herético"] = {
470227,
},
["Canalización de lava de las Sombras"] = {
470229,
},
["Mensaje divino"] = {
470231,
},
["Bird Purchase Event [DNT]"] = {
470232,
},
["Red de Aguasnegras"] = {
470236,
},
["Zambullida de pulgas"] = {
470238,
},
["Nave arathi"] = {
470239,
},
["Maldición oscura"] = {
470243,
},
["Invocar incendiarios"] = {
470244,
},
["Invocar incendiario"] = {
470247,
},
["[DNT] Empowering Visual"] = {
470249,
},
["Puñetazo frenético"] = {
470250,
},
["Dolorida por la visión"] = {
470255,
},
["[DNT] Cosmetics"] = {
470268,
},
["[DNT] Teleport to Store Location"] = {
470275,
},
["Baba negra"] = {
470276,
},
["Vomitar fango"] = {
470277,
},
["[DNT] Q04a+b Complete Conv"] = {
470278,
},
["[DNT] Interact Condition Test Spell"] = {
470281,
},
["Invocar a Cuernomarino"] = {
470282,
470283,
},
["[DNT] Interact Condition Test Interaction Spell"] = {
470285,
},
["Descarga de mugre"] = {
470290,
},
["Camino a Las Fauces"] = {
470291,
470292,
470293,
},
["[DNT] Intimidation"] = {
470299,
},
["Giro de enjambre"] = {
470303,
},
["[DNT] Trigger Aura"] = {
470304,
},
["Avulsión forzosa"] = {
470308,
470321,
},
["Sirviendo comida"] = {
470309,
470311,
},
["Control de Barrica de zambullida de pulgas"] = {
470313,
},
["Contador de uso de Barrica de zambullida de pulgas"] = {
470315,
},
["Bloqueo de runas amatista sin resolver"] = {
470322,
},
["Replegarse"] = {
470323,
470333,
471872,
471892,
471929,
1213798,
1213799,
},
["Excavación enloquecida"] = {
470335,
470336,
470339,
470357,
},
["Cancel Serving Food [DNT]"] = {
470342,
},
["Ultracargado"] = {
470344,
},
["Ultracargador"] = {
470347,
},
["Oleada aplastante"] = {
470351,
1293210,
},
["Gallywix"] = {
470365,
470444,
471584,
1214768,
1215244,
1215249,
1219113,
1219127,
1219128,
1219129,
1219130,
1219131,
1219132,
1219133,
1219134,
1219135,
1219136,
1219137,
1219138,
1219139,
1219140,
1219141,
1219142,
1219143,
1219144,
1219145,
1219146,
1219147,
1219148,
1219149,
1219151,
1219152,
1219282,
1222953,
1223277,
1223363,
1223393,
1223406,
1223408,
1223659,
1225712,
1225720,
1225721,
1225722,
1229312,
1229324,
1230798,
1241430,
},
["Esfera de agua"] = {
470371,
470372,
1293208,
1293209,
},
["Rompecuellos de basura"] = {
470382,
470384,
470385,
470393,
470906,
},
["Chirrido alarmante"] = {
470397,
},
["¡Pulsando botones!"] = {
470404,
},
["Ciudadano liberado"] = {
470407,
},
["Excavating [DNT]"] = {
470408,
470571,
},
["Posando para un cuadro"] = {
470410,
},
["Cosmetic - Explode, then Burn (Small) [DNT]"] = {
470413,
},
["Kill Credit: Posed for Painting [DNT]"] = {
470417,
},
["Elemental de resalte asistido"] = {
470418,
},
["Resaltar Descarga de relámpagos"] = {
470419,
},
["Resaltar Cadena de relámpagos"] = {
470420,
},
["Resaltar Choque de llamas"] = {
470421,
},
["Resaltar Ráfaga de lava"] = {
470422,
},
["Resaltar Choque de tierra"] = {
470423,
},
["Resaltar Terremoto"] = {
470424,
},
["Resaltar Guardia de la Tormenta"] = {
470425,
},
["Resaltar Elemental de tormenta"] = {
470426,
},
["Resaltar Ascensión"] = {
470427,
},
["Blood Visual [DNT]"] = {
470428,
},
["Invocar zoatroides"] = {
470429,
470430,
470580,
},
["EXP de viaje de explorador de profundidades"] = {
470431,
1258137,
1309854,
},
["Conversando"] = {
470432,
},
["Entrega final"] = {
470434,
},
["[DNT] Reliquary Cosmetic Attachment - No Bubble"] = {
470436,
},
["[DNT] Projection Cosmetic"] = {
470437,
},
["[DNT] Knowledge"] = {
470439,
},
["[DNT] Fennad Chain - Left"] = {
470440,
},
["[DNT] Fennad Chain - Right"] = {
470443,
},
["Compactar basura"] = {
470447,
471175,
471177,
471289,
},
["[DNT] Stay A While Aura"] = {
470448,
},
["<DNT> Launch Player Choice Menu"] = {
470450,
},
["Act 1 - Q04+ - Area - Oztan Isle - Summon Arator [DNT]"] = {
470452,
},
["Act 1 - Q04+ - Oztan Isle - Summoned Arator Guardian Aura [DNT]"] = {
470456,
},
["Cazando con un zorro"] = {
470461,
470463,
470482,
},
["Desmontar armadura"] = {
470464,
470465,
},
["Reensamblar armadura"] = {
470467,
},
["[DNT] Wind Effect"] = {
470470,
},
["Golpe de Fuego Sagrado"] = {
470471,
},
["Penitencia agostadora"] = {
470472,
},
["Golpe de red"] = {
470473,
},
["Atadura pegajosa"] = {
470474,
},
["[DNT] Cancel All Barge Auras"] = {
470476,
},
["Corrosión ácida"] = {
470477,
},
["[DNT] Trading Post Kill Credit"] = {
470485,
},
["Lanzamiento cruel"] = {
470489,
},
["Tormentas implacables"] = {
470490,
470491,
},
["Dispensar bombañones"] = {
470498,
470499,
470502,
470504,
},
["Guardian Aura [DNT]"] = {
470505,
470577,
},
["[DNT] Maw - Arator Guardian Aura"] = {
470507,
},
["[DNT] Area - The Maw - Summon Arator"] = {
470508,
},
["Guardián rutilante"] = {
470511,
},
["Salir de la tormenta"] = {
470514,
470521,
470530,
471413,
1216157,
},
["Agarre de telaraña"] = {
470515,
470561,
470563,
470565,
470567,
470569,
470576,
470583,
470584,
470585,
470586,
470708,
470711,
},
["Triangular la señal"] = {
470520,
1219637,
1219638,
},
["Se acerca una tormenta"] = {
470523,
},
["Hunt Cancel [DNT]"] = {
470524,
},
["[DNT] Luke Geoset Change Test"] = {
470531,
},
["Suzie Chafatuerca"] = {
470533,
},
["Channel: Earth Beam to Target [DNT]"] = {
470539,
},
["Hoja gemela"] = {
470540,
},
["Ping Renzik [DNT]"] = {
470544,
},
["Alivio presto mejorado"] = {
470549,
},
["Missile: Earth [DNT]"] = {
470550,
},
["Channel: Holy Beam to Target [DNT]"] = {
470551,
1225373,
1259354,
},
["Missile: Holy [DNT]"] = {
470552,
},
["Channel: Lava Beam to Target [DNT]"] = {
470553,
},
["Missile: Lava [DNT]"] = {
470554,
},
["Channel: Lightning Beam to Target [DNT]"] = {
470555,
},
["Missile: Lightning [DNT]"] = {
470557,
},
["12.0 Z2 - BESTIARY SPAWNS ACTIVE"] = {
470560,
},
["Oleada renovadora"] = {
470562,
},
["Enviar orden a mina"] = {
470564,
},
["Choking on Smoke [DNT]"] = {
470572,
470573,
},
["Summon Alleria [DNT]"] = {
470578,
},
["Inspected [DNT]"] = {
470589,
},
["Ráfaga de Pirofrío"] = {
470596,
},
["Palabra de las Sombras: necrosis"] = {
470599,
470600,
470601,
470625,
},
["Necrosis persistente"] = {
470603,
},
["Infusión radiante"] = {
470605,
470606,
470607,
470623,
},
["Quemadura radiante"] = {
470608,
},
["Gritos devastadores mentales"] = {
470609,
},
["Grito devastador mental"] = {
470610,
470611,
470615,
470616,
470617,
470618,
470619,
470620,
},
["Necrosis purulenta"] = {
470624,
},
["Espinas Arcanas"] = {
470628,
},
["Daga abrasadora"] = {
470634,
470636,
},
["Espada de Lord General"] = {
470639,
470640,
},
["Salva volcánica"] = {
470649,
470650,
470651,
470652,
},
["Choque de magma"] = {
470658,
},
["Inducción forzosa"] = {
470668,
},
["Caja mecanizada goblin"] = {
470673,
},
["Mecanonúcleo goblin"] = {
470674,
},
["Elixir exclusivo de lujo de Tragonublo"] = {
470675,
},
["[DNT] Detective Vision Test"] = {
470681,
},
["[DNT] Detective Vision Target"] = {
470682,
},
["Explosión de fuego grasiento"] = {
470684,
},
["Mecasubidón"] = {
470686,
470691,
470693,
470695,
},
["Invocar secuaz del Vacío vinculado"] = {
470689,
},
["Secuestrando"] = {
470694,
},
["Incursión del Vacío"] = {
470697,
},
["[DNT] Winner Name Callout"] = {
470699,
470822,
},
["Ping Alleria [DNT]"] = {
470707,
1221567,
1221569,
},
["<DNT> Arrow to Destination - T07"] = {
470709,
},
["<DNT> Cancel Arrow to Destination - T07"] = {
470710,
1233037,
},
["Snuffling Weekly Tracker<DNT>"] = {
470714,
},
["Kill Credit: Fruit Jumped On (ERW)"] = {
470718,
},
["Jump on Fruit - Proc [DNT]"] = {
470721,
470767,
},
["Act 1 - Q04a - Combat Conversation Area Trigger [DNT]"] = {
470722,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Dance and Applaud (Hufton)"] = {
470725,
},
["Fragmentación reluciente"] = {
470726,
},
["Difusor de gas"] = {
470734,
470740,
},
["Jump on Fruit - Boss Emote [DNT]"] = {
470741,
},
["<DNT> Fear Nearby"] = {
470742,
},
["<DNT> Knockback"] = {
470751,
471446,
1272064,
},
["<DNT> Bounce Nearby"] = {
470752,
},
["Ping Targets [DNT]"] = {
470754,
1239515,
1266119,
1295758,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 1"] = {
470757,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 3"] = {
470758,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 2"] = {
470759,
},
["Haz de ablación"] = {
470760,
470761,
470794,
},
["Marabola"] = {
470762,
473034,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
470763,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 3"] = {
470764,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 2"] = {
470765,
},
["Puños de kaja'mita"] = {
470766,
},
["Cosmetic - BarPatronStand and Drink Breakable (Draenei Female, Bar Drink)"] = {
470768,
},
["[Do not Use][DNT]Earth Trap"] = {
470769,
470780,
470787,
470809,
470812,
470834,
470835,
472495,
472496,
472497,
472498,
472499,
},
["<DNT> Arrow to Destination - T08"] = {
470770,
},
["<DNT> Cancel Arrow to Destination - T08"] = {
470771,
1233038,
},
["Kaja'bocado"] = {
470772,
},
["<DNT> Arrow to Destination - T09/T16"] = {
470774,
},
["<DNT> Cancel Arrow to Destination - T09/T16"] = {
470775,
1233039,
1233044,
},
["Charla tediosa"] = {
470776,
470801,
},
["Alinear cristales"] = {
470777,
470779,
},
["[DNT] Loot Real Eel"] = {
470799,
470802,
},
["[DNT] Soul Sickness"] = {
470803,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
470805,
},
["<DNT> Cancel Gas Diffuser Aura"] = {
470811,
},
["<DNT> Cancel Arrow to Destination AND Cancel Aura"] = {
470813,
470887,
470924,
470992,
474266,
1233040,
1233042,
},
["[DNT] UIAction Test"] = {
470819,
},
["Quitar citrino cantarín"] = {
470821,
},
["Moco nocivo"] = {
470831,
470839,
470843,
},
["Spawn cast [DNT]"] = {
470838,
},
["Salva babeante"] = {
470845,
470846,
470847,
},
["[Do not Use][DNT]Wild Bite"] = {
470851,
},
["Kill Credit: Crystal Aligned (ERW)"] = {
470852,
},
["Lanzasangre"] = {
470855,
473840,
1215532,
1215537,
},
["Phase Lock"] = {
470861,
470862,
},
["Eliminar Héroe del pueblo"] = {
470863,
},
["AI Say To Player (Override Points) to Demon Creator"] = {
470869,
},
["Goblin Work [DNT]"] = {
470870,
},
["Gancho purulento"] = {
470873,
},
["RP Chat Bubble on Xal'atath [DNT]"] = {
470874,
1217182,
1235748,
},
["Xal'atath Broken Dome Stay Awhile Heard [DNT]"] = {
470875,
},
["Plaga de pulgas"] = {
470877,
},
["Entrada dramática"] = {
470878,
1251293,
1251350,
},
["Capa reshii"] = {
470879,
},
["Generic: Root Self for 10 Seconds (Hufton)"] = {
470880,
},
["Motor: el básico de Pozzik"] = {
470881,
},
["Motor: GNZ Aerosuper 9000"] = {
470882,
},
["Motor: G77C Ultra"] = {
470883,
},
["Abrir el garaje"] = {
470884,
},
["Transition Start Spell [DNT]"] = {
470885,
},
["Llevando más fuegos artificiales"] = {
470888,
},
["[DNT] Forge Device"] = {
470893,
},
["<DNT> Area Trigger Visibility - O2a"] = {
470894,
},
["Desvinculando"] = {
470895,
},
["<DNT> Area Trigger Visibility - O2b"] = {
470896,
},
["<DNT> Area Trigger Visibility - O2c"] = {
470897,
},
["<DNT> Cancel Arrow - O2a"] = {
470898,
},
["<DNT> Cancel Arrow - O2b"] = {
470899,
},
["<DNT> Cancel Arrow - O2c"] = {
470900,
},
["<DNT> Cancel All Auras and Channels - T11 - Party Time"] = {
470901,
1233041,
},
["Golpes fantasmales"] = {
470902,
470903,
1239906,
1239907,
},
["[DNT] Placed Crystal Scanner"] = {
470904,
},
["Fuegos artificiales entregados"] = {
470905,
},
["Fuga de la prisión"] = {
470910,
},
["Protocolizando documento"] = {
470911,
},
["Razeshi B."] = {
470914,
},
["Fardo de periódicos"] = {
470920,
},
["<DNT> Cancel Newspaper Delivery Aura"] = {
470921,
},
["Marca de entrega de papeles"] = {
470922,
},
["Descanso diario: Primaveral"] = {
470927,
},
["Ruedas: Chao-chao carretera"] = {
470928,
},
["Ruedas: llantas de 22 pulgadas"] = {
470929,
},
["Ruedas: GE86 superior"] = {
470931,
},
["Turbo: combustible salvaje Mk. 0"] = {
470932,
},
["Recoger escritura notarial"] = {
470933,
},
["Turbo: manivela manual"] = {
470934,
},
["Turbo: Vaporio"] = {
470935,
},
["Superioridad aérea"] = {
470937,
},
["Bocina básica"] = {
470938,
},
["El timbre"] = {
470939,
1223295,
},
["Banda de latón al completo"] = {
470940,
1223299,
},
["Clásico suave y despacito"] = {
470941,
1223294,
},
["Melodías maníacas"] = {
470942,
1223296,
},
["Frenesí emplumado"] = {
470943,
},
["Aspecto de la hidra"] = {
470945,
},
["[DNT] Costumed"] = {
470951,
},
["Recortar poder"] = {
470952,
},
["[DNT] Ice Rink"] = {
470956,
},
["[DNT] Scarab Gong Cooldown"] = {
470958,
},
["Glifo de Familiar Arcano"] = {
470970,
470971,
},
["[DNT] Unbound Dissolve Out 2 sec"] = {
470972,
},
["<DNT> Learn Mount"] = {
470975,
},
["Resguardo de relámpagos"] = {
470976,
},
["Electrodescarga sobrecargada"] = {
470979,
},
["Flatulencia corrosiva"] = {
470981,
},
["Corsario de la Dirección de Transportes"] = {
470984,
},
["Marca de golpe de vehículo"] = {
470985,
},
["Asaltar el vertedero"] = {
470986,
470988,
470989,
},
["[DNT] Void Heart Cosmetic"] = {
470987,
471158,
},
["<DNT> Cancel Vehicle Mod Aura"] = {
470991,
},
["Estabilizador de biodomo"] = {
470993,
},
["Estipendio de escriba de almas"] = {
470996,
},
["[DNT] High Priest Cosmetic"] = {
470997,
},
["[DNT] High Priest Attach Cosmetic"] = {
470998,
},
["Alquimia de Midnight"] = {
471003,
471016,
},
["Herrería de Midnight"] = {
471004,
471017,
},
["Cocina de Midnight"] = {
471005,
471018,
1257771,
},
["Encantamiento de Midnight"] = {
471006,
471019,
},
["Ingeniería de Midnight"] = {
471007,
471020,
},
["Pesca de Midnight"] = {
471008,
471021,
1257770,
},
["Recolectando hierbas"] = {
471009,
1258284,
1258286,
1263670,
1281796,
1281797,
1281799,
1281800,
1281801,
},
["Inscripción de Midnight"] = {
471010,
471025,
},
["Joyería de Midnight"] = {
471011,
471026,
},
["Peletería de Midnight"] = {
471012,
471027,
},
["Minería de Midnight"] = {
471013,
471028,
},
["Desuello de Midnight"] = {
471014,
471029,
},
["Sastrería de Midnight"] = {
471015,
471030,
},
["Herboristería de Midnight"] = {
471022,
},
["Act 2 - Q01 - K'aresh - Summoned Arator Guardian Aura [DNT]"] = {
471033,
},
["Act 2 - Q01 - Area - K'aresh - Summon Arator [DNT]"] = {
471035,
},
["Escritura notarial"] = {
471049,
},
["Siguiendo la canción"] = {
471053,
471054,
471474,
},
["Piloto de Flarendo"] = {
471057,
471142,
},
["Llaves a distancia del Cadenas"] = {
471058,
471059,
},
["Portal k'areshi"] = {
471060,
471061,
471062,
},
["Palanca de la suerte"] = {
471063,
},
["Highlight Blocker [DNT]"] = {
471065,
1229284,
},
["Ascensión tradicional"] = {
471066,
},
["Glifo de Ascensión tradicional"] = {
471067,
},
["[DNT] Dig Override"] = {
471068,
},
["[DNT] Crystal Scanner Missile"] = {
471069,
},
["Bumcanes"] = {
471070,
471071,
471072,
},
["Trampa de cazadores del Vacío de Alleria"] = {
471079,
},
["Trinador fuera de servicio"] = {
471081,
471082,
},
["Partetobillos"] = {
471088,
471467,
471470,
471477,
},
["Equiparse con caña de pescar"] = {
471090,
},
["Destrucción gástrica"] = {
471091,
471093,
},
["<DNT> Arrow to Destination - T14 - O1"] = {
471092,
},
["Mascota 1"] = {
471094,
},
["Binoculars [DNT]"] = {
471095,
1228099,
1258397,
},
["9.0 Runecarver Memory - The Jailer (DNT)"] = {
471098,
},
["Mascota 2"] = {
471099,
},
["Mascota 3"] = {
471100,
},
["[DNT] Root Cosmetic"] = {
471101,
},
["<DNT> Cancel Arrow to Destination - T14 - 01"] = {
471104,
},
["CANCELAR mascota 1"] = {
471105,
},
["CANCELAR mascota 2"] = {
471106,
},
["CANCELAR mascota 3"] = {
471107,
},
["<DNT> Arrow to Destination - T14 - O2a"] = {
471110,
},
["<DNT> Cancel Arrow to Destination - T14 - 02a"] = {
471111,
},
["<DNT> Arrow to Destination - T14 - O2b"] = {
471112,
},
["<DNT> Cancel Arrow to Destination - T14 - 02b"] = {
471113,
},
["<DNT> Arrow to Destination - T14 - O2c"] = {
471114,
},
["<DNT> Cancel Arrow to Destination - T14 - 02c"] = {
471115,
},
["<DNT> Cancel Arrow to Destination AND Cancel Auras"] = {
471116,
},
["[DNT] Push ActionSet O2a - Food Stall Vendor"] = {
471119,
},
["[DNT] Push ActionSet O2b - Cherry Garcia"] = {
471120,
},
["Grunch"] = {
471121,
},
["[DNT] Push ActionSet O2c - Skedgit Cinderbangs"] = {
471122,
},
["Agente de la sirena"] = {
471123,
},
["Contrato: Cárteles de Minahonda"] = {
471128,
471130,
471131,
471132,
},
["Acción de limpieza de personaje"] = {
471129,
},
["[DNT] Waterwalk"] = {
471133,
},
["Lanzamiento de barril"] = {
471139,
471141,
},
["pscar test trinket 2"] = {
471140,
},
["[DND] Greench Pet Summon"] = {
471144,
},
["Borrando"] = {
471157,
},
["Enfermedad del alma"] = {
471159,
},
["Act 2 - Q03 - Group Stealth 01 - Alleria's Stealth Area Trigger [DNT]"] = {
471171,
},
["(DNT) Lightning Beam"] = {
471172,
},
["Derrumbe de cueva de Bargus"] = {
471173,
},
["[DNT] Rune VFX"] = {
471184,
},
["Gimiendo de forma horripilante"] = {
471187,
},
["Reparando batería"] = {
471191,
1223933,
},
["Ladrón de la sirena"] = {
471192,
},
["<DNT> Tutorial"] = {
471196,
},
["<DNT> Maintain Area Trigger"] = {
471201,
},
["Missile: Posion [DNT]"] = {
471202,
},
["Channel: Poison Beam to Target [DNT]"] = {
471203,
1270396,
1286540,
},
["Channel: Necromancy Beam To Target [DNT]"] = {
471204,
1223649,
},
["Missile: Nercromancy [DNT]"] = {
471205,
},
["Missile: Water [DNT]"] = {
471207,
},
["Channel: Water Beam to Target [DNT]"] = {
471208,
},
["[DNT] Ringing Deeps to Undermine"] = {
471209,
1213686,
},
["Megaimán de maestro chatarrero"] = {
471211,
471212,
1219661,
1219662,
},
["Servicio de botellas de El Gallagio"] = {
471213,
471214,
},
["[DNT] Reshii Cloak Bark"] = {
471215,
},
["Altercado diminuto"] = {
471218,
471219,
471714,
471716,
471721,
471723,
471724,
471725,
471756,
471757,
1215497,
1215869,
1215933,
1215938,
1215944,
1215945,
1215952,
1218235,
1218242,
1220991,
1220997,
1220999,
1221000,
1221006,
1221824,
1221825,
1221826,
},
["Al aceptar misiones - Xal'atath"] = {
471220,
},
["Reemplazando"] = {
471222,
},
["Relámpago tramorrisco"] = {
471223,
},
["Cañón ametrallador"] = {
471225,
1224669,
},
["[DNT] Capture Device - Impact"] = {
471230,
},
["Colmillo de relámpagos"] = {
471232,
},
["[DNT] Capture Device - Channel, Self"] = {
471233,
},
["Act 2 - Q03 - Area - Fracture of Laacuna - Summon Arator [DNT]"] = {
471234,
},
["Act 2 - Q03 - Area - Fracture of Laacuna - Summon Alleria [DNT]"] = {
471235,
},
["Act 2 - Q03 - Fracture of Laacuna - Summoned Alleria Guardian Aura [DNT]"] = {
471237,
},
["[DNT] Capture Device - Dissolve"] = {
471238,
},
["Act 2 - Q03 - Fracture of Laacuna - Summoned Arator Guardian Aura [DNT]"] = {
471239,
},
["Tormenta guardiana"] = {
471240,
471241,
},
["Cosechar chatarra"] = {
471243,
471254,
471255,
471260,
471292,
},
["Light Dash(DNT)"] = {
471244,
},
["Disolución"] = {
471246,
},
["[DNT] Flag Tracking Quest - Flame Gasket Closed"] = {
471248,
},
["[DNT] Flag Tracking Quest - Simple 05 - Treasure Looted"] = {
471249,
},
["[DNT]Flag Tracking Quest - Plunger Looted"] = {
471250,
},
["Hawker Cosmetic"] = {
471251,
},
["Golpe de golf"] = {
471256,
},
["Disparo de aviso"] = {
471257,
},
["Descarga imbuida"] = {
471258,
},
["Fallando"] = {
471259,
474059,
},
["Fuego antiaéreo del Vacío"] = {
471262,
},
["Act 2 - Q03 - Spy on Shadowlord Vesheen - Kill Credit to Player Only [DNT]"] = {
471281,
},
["Zarpa tocada por la tormenta"] = {
471282,
},
["Act 2 - Q03 - Alleria's Void Portal - Teleport to Quest Completion [DNT]"] = {
471284,
},
["Frenesí de relámpagos"] = {
471285,
},
["[DNT] Capture Device - Override Aura"] = {
471288,
},
["Topetazo descomunal"] = {
471293,
1232794,
},
["[DNT] Spellvis for Fireworks Hat"] = {
471297,
},
["Ampollador Mk. II"] = {
471299,
471308,
},
["[DNT] Zuldazar To Undermine"] = {
471300,
},
["Metamorfosis del Vacío"] = {
471306,
473671,
1217605,
1217607,
1225789,
1261907,
},
["Windy State [DNT]"] = {
471307,
},
["[DNT] Undermine to Zuldazar"] = {
471310,
1213698,
},
["Agarrándote desesperadamente"] = {
471312,
471328,
},
["[DNT] Undermine to Ringing Deeps"] = {
471314,
1213682,
},
["Contaminación vil"] = {
471316,
473602,
},
["Mente imperturbable 1"] = {
471317,
},
["Mente imperturbable 2"] = {
471318,
},
["Mente imperturbable 3"] = {
471320,
},
["Mente imperturbable 4"] = {
471321,
},
["Mente imperturbable 5"] = {
471322,
},
["Act 2 - Q03 - Devouring Seeker - Stealth Detection Circle [DNT]"] = {
471326,
},
["[DNT] Assist Crew - Wave Trigger Ping (REM)"] = {
471329,
},
["[DNT] Flag Tracking Quest - Simple 03 - Treasure Looted"] = {
471330,
},
["[DNT] Reverse Ping Player"] = {
471331,
},
["[DNT] Ping Importer"] = {
471332,
},
["Instarbusto 9000"] = {
471336,
},
["Push Actionset - Suggest Names 01 [DNT]"] = {
471339,
},
["Push Actionset - Suggest Names 02 [DNT]"] = {
471340,
},
["Push Actionset - Suggest Names 03 [DNT]"] = {
471343,
},
["En el objetivo"] = {
471348,
474257,
},
["Diario de pesca - Aprender - Pez \"de colores\""] = {
471349,
},
["Punta de flecha obsidiana"] = {
471350,
},
["¡Ponlo en marcha!"] = {
471352,
1215975,
1215979,
},
["[DNT] Spellvis for Tub Fire"] = {
471353,
},
["Aprender transfiguración: pala de grumete"] = {
471354,
},
["Aprender transfiguración: remo de grumete"] = {
471356,
471357,
},
["Ira de relámpago"] = {
471358,
471370,
},
["Pez \"de colores\""] = {
471359,
},
["Misiones completadas"] = {
471360,
},
["No Winner BCT [DNT]"] = {
471362,
},
["Minahonda"] = {
471365,
},
["Cuerda de tracción"] = {
471366,
},
["[DNT] Flag Tracking Quest - Simple 06 - Treasure Looted"] = {
471367,
},
["Lonja de \"oro\" de Blair"] = {
471368,
},
["Detonación de precisión"] = {
471369,
474199,
},
["Aprender transfiguración: decapitador tormentoso de Adalid del Botín"] = {
471377,
},
["Aprender transfiguración: estoque tormentoso de Adalid del Botín"] = {
471378,
},
["Aprender transfiguración: alfanje tormentoso de Adalid del Botín"] = {
471379,
},
["Aprender transfiguración: sigilo tormentoso de Adalid del Botín"] = {
471380,
},
["Aprender transfiguración: culebrina tormentosa de Adalid del Botín"] = {
471381,
},
["Mochila de piloto de pruebas"] = {
471383,
},
["Aprender transfiguración: gorro gallardo de contramaestre"] = {
471384,
},
["Aprender transfiguración: casco gallardo de contramaestre"] = {
471385,
},
["Aprender transfiguración: tricornio tormentoso de Adalid del Botín"] = {
471386,
},
["Aprender transfiguración: parche ocular antiguo de Adalid del Botín"] = {
471387,
},
["Aprender transfiguración: sombrero antiguo de Adalid del Botín"] = {
471388,
},
["Aprender transfiguración: bufas tormentosas de Adalid del Botín"] = {
471389,
},
["Aprender transfiguración: pliegues tormentosos de Adalid del Botín"] = {
471390,
},
["Aprender transfiguración: chaleco tormentoso de Adalid del Botín"] = {
471391,
},
["Aprender transfiguración: puños tormentosos de Adalid del Botín"] = {
471392,
},
["Aprender transfiguración: rateros tormentosos de Adalid del Botín"] = {
471393,
},
["Aprender transfiguración: cincho tormentoso de Adalid del Botín"] = {
471395,
},
["Aprender transfiguración: calzas tormentosas de Adalid del Botín"] = {
471396,
},
["Aprender transfiguración: rasgamugres tormentosos de Adalid del Botín"] = {
471397,
},
["Motocarnicería implacable"] = {
471403,
471506,
471507,
471508,
471509,
471510,
471849,
471853,
},
["Pirata de Aguasnegras"] = {
471404,
472090,
},
["[DNT] Stomp Dust"] = {
471405,
},
["[DNT] Roller Ball"] = {
471406,
},
["[DNT] Strange Storm"] = {
471409,
},
["Desaparición de zángano"] = {
471410,
},
["Lanzado por la tormenta"] = {
471412,
},
["Zarpa imbuida"] = {
471416,
471417,
},
["Act 2 - Q03 - Gloom Hunter Transform + Name [DNT]"] = {
471418,
},
["[DNT] Curious Cloud"] = {
471420,
},
["[DNT] Ping Cloud Bunny"] = {
471422,
},
["Revestimiento oscuro"] = {
471423,
1216557,
},
["Tromba dirigida"] = {
471426,
},
["Aerodinamizar mejorado"] = {
471427,
},
["Precisión por volumen"] = {
471428,
},
["[DNT] Spellvis for Suspicious Book"] = {
471430,
},
["Channel: Broker Beam to Target [DNT]"] = {
471431,
1249241,
},
["[NYI] Nitro Boost"] = {
471448,
},
["Maldición del legado perdido"] = {
471449,
},
["Enter Riot Phase [DNT]"] = {
471451,
},
["Exit Riot Phase [DNT]"] = {
471452,
},
["Rajadura hendiente"] = {
471453,
},
["<DNT> Test Bar"] = {
471457,
},
["Asador Chafatuerca"] = {
471459,
471460,
471463,
471486,
},
["Player Copy [DNT]"] = {
471469,
471471,
471472,
472685,
472687,
472689,
1231068,
1231069,
1231071,
1231177,
1231180,
},
["Using Controller [DNT]"] = {
471475,
},
["Missile: Cosmic Void [DNT]"] = {
471476,
},
["Channel: Cosmic Void Beam to Target [DNT]"] = {
471478,
1231209,
1240150,
1256248,
1259353,
1263864,
1269129,
1269131,
1269132,
1269133,
1269147,
1278122,
1286609,
},
["Crujechispa"] = {
471479,
473464,
},
["Aprender hechizo: Crujechispa"] = {
471488,
},
["[DNT]Cosmic spawn missile"] = {
471489,
472796,
472826,
},
["Explosión Fuegoluz"] = {
471490,
},
["Resguardo de Ursol"] = {
471491,
471492,
},
["Slime Bubble [DNT]"] = {
471496,
},
["Palabras duraderas"] = {
471504,
},
["Act 2 - Q05a - Ancestral K'areshi Relic repossessed Kill Credit [DNT]"] = {
471515,
},
["<DNT> Energize"] = {
471519,
},
["<DNT> Energize Aura"] = {
471520,
},
["Señal del explorador"] = {
471521,
},
["Glifo de Ascensión energética"] = {
471527,
},
["Ascensión energética"] = {
471528,
},
["Act 2 - Q05a/b - Quest Accept Conversation [DNT]"] = {
471529,
},
["[DNT] Ambush Jump"] = {
471532,
471533,
471534,
471540,
},
["Abejorro temporal"] = {
471538,
},
["Cancel Beam [DNT]"] = {
471539,
},
["Jarra Moxie de Mug"] = {
471548,
474376,
},
["Farol chisporroteante"] = {
471549,
},
["Summon: Void Spark [DNT]"] = {
471550,
},
["Enhance Zone [DNT]"] = {
471551,
471558,
},
["Channel: Necromancy Nova (Low) [DNT]"] = {
471552,
},
["Crates [DNT]"] = {
471553,
},
["Buceo de fase"] = {
471554,
474435,
1214374,
1220442,
1228066,
1230109,
1232207,
1232742,
1236571,
1236777,
1237673,
1237674,
1237781,
1237787,
1240870,
1243380,
},
["Rey de la carnicería"] = {
471557,
1220677,
1220733,
},
["Leash Area Trigger [DNT]"] = {
471560,
},
["Thrayir, Ojos de la Sirena"] = {
471562,
},
["Radio reverberante"] = {
471567,
},
["Void Spark - Destroyed [DNT]"] = {
471569,
},
["[DNT]Player Ping"] = {
471581,
471582,
},
["Movilizar mecadrones"] = {
471585,
471593,
471595,
472036,
472038,
472103,
472109,
472110,
472349,
472862,
473386,
473839,
},
["Act 2 - Q07 - Alleria Throw Trap 01 - Throw [DNT]"] = {
471586,
},
["Act 2 - Q07 - Alleria Throw Trap 03 - Demon Creator Summon Personal Invis Trap [DNT]"] = {
471589,
},
["¡Revuelta!"] = {
471590,
},
["Enter Combat Phase [DNT]"] = {
471591,
},
["Cosmetic - Oily Smoke with Sparks (Chest)"] = {
471599,
},
["Expreso de Forjaz"] = {
471605,
473705,
1293516,
},
["Mirada de Xal'atath"] = {
471606,
471635,
471641,
472453,
472463,
472471,
472472,
472492,
472493,
},
["[DNT] Xal'athat's Gaze"] = {
471607,
},
["Teletransporte a Forjaz"] = {
471608,
},
["Disfraz de especulador"] = {
471610,
},
["[DNT] Bee on Head"] = {
471612,
},
["[DNT] Despawn Clone"] = {
471613,
},
["[DNT] Freeze Tag - Vulpin Cosmetics"] = {
471615,
},
["Rastreador de muerte de jefe de arena"] = {
471617,
},
["[DNT] Exhaust Vents Missiles"] = {
471618,
},
["Dummy Aura - Disable Costume VOs [DNT]"] = {
471624,
},
["Ataque de combo"] = {
471633,
},
["Tromba celestial"] = {
471636,
471644,
471680,
471682,
471683,
471717,
471752,
471753,
471754,
471844,
471861,
472353,
472390,
472391,
472392,
472393,
472394,
472395,
472396,
472397,
472398,
472399,
472400,
472401,
472402,
472403,
472406,
472407,
472408,
472409,
472410,
472416,
472417,
472424,
472881,
1214831,
1214832,
},
["[DNT] Xal'atath's Gaze"] = {
471637,
471642,
},
["[DNT] Biker Weapons Destroyed Kill Credit"] = {
471639,
},
["Lanzainfierno 3000"] = {
471640,
471647,
},
["Act 2 - Q07 - Combat Start Area Trigger [DNT]"] = {
471649,
},
["[DNT] Accept Conversation"] = {
471651,
1220505,
1221777,
1223734,
1224010,
1272857,
1284000,
1285062,
},
["Emitir órdenes"] = {
471652,
471659,
1216413,
},
["KO"] = {
471653,
},
["Iniciar al Rey Exánime"] = {
471655,
471656,
471657,
471658,
1214132,
1285800,
},
["Guardia levantada"] = {
471660,
},
["Salva sostenida"] = {
471663,
471670,
471674,
471677,
471678,
},
["Veloz como la noche"] = {
471664,
471672,
472224,
472226,
472227,
},
["Ofensiva: Tromba celestial"] = {
471665,
},
["Membrana babosa"] = {
471669,
},
["Granada carmesí"] = {
471671,
},
["Inmunidad de Trabazón de lo profundo"] = {
471676,
},
["Etiqueta de teletransporte de Ve'nari"] = {
471679,
1220617,
1224021,
1249518,
},
["Fuerza de lo profundo"] = {
471681,
},
["On Quest Accept - Flying Segment"] = {
471686,
},
["Célula térmica"] = {
471687,
471688,
},
["Planta de energía"] = {
471689,
471690,
},
["Electroescudo 3000"] = {
471692,
},
["Corvagarfio"] = {
471696,
},
["Aprender hechizo: Corvagarfio"] = {
471697,
},
["Act 2 - Q07 - Summon Shadowlord Vesheen [DNT]"] = {
471700,
},
["Act 2 - Q07 - Summon Arator [DNT]"] = {
471702,
},
["Lanzacohetes silenciado"] = {
471704,
471705,
471709,
},
["[DNT] Force Cast Clone Despawn"] = {
471710,
},
["[DNT] Test Sound Gold Bolt Small"] = {
471712,
},
["[DNT] Test Sound Gold Bolt Medium"] = {
471713,
},
["Recrecimiento de coral"] = {
471732,
},
["Algas restauradoras"] = {
471733,
},
["[DNT] Test Sound Gold Bolt"] = {
471735,
},
["Tirar alga"] = {
471736,
471738,
471739,
471740,
1217456,
},
["[DNT] Test Sound Gold Channel Omni"] = {
471737,
},
["Aliento de mar"] = {
471744,
},
["Aprender hechizo: Crocolisco de medianoche de Adalid del Botín"] = {
471747,
},
["Batería térmica"] = {
471749,
471856,
471869,
},
["Regalo portentoso"] = {
471751,
},
["Favor del Emperador"] = {
471761,
},
["Indumentaria: Armadura de tela de aspirante forjado"] = {
471764,
},
["Indumentaria: Armadura de cuero de aspirante forjado"] = {
471765,
},
["Indumentaria: Armadura de malla de aspirante forjado"] = {
471766,
},
["Indumentaria: Armadura de placas de aspirante forjado"] = {
471767,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador forjado"] = {
471768,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador forjado"] = {
471769,
},
["Indumentaria: Armadura de druida de Gladiador forjado"] = {
471770,
},
["Indumentaria: Armadura de evocador de Gladiador forjado"] = {
471771,
},
["Indumentaria: Armadura de cazador de Gladiador forjado"] = {
471772,
},
["Indumentaria: Armadura de mago de Gladiador forjado"] = {
471773,
},
["Indumentaria: Armadura de monje de Gladiador forjado"] = {
471774,
},
["Indumentaria: Armadura de paladín de Gladiador forjado"] = {
471775,
},
["Indumentaria: Armadura de sacerdote de Gladiador forjado"] = {
471776,
},
["Indumentaria: Armadura de pícaro de Gladiador forjado"] = {
471777,
},
["Indumentaria: Armadura de chamán de Gladiador forjado"] = {
471778,
},
["Indumentaria: Armadura de brujo de Gladiador forjado"] = {
471779,
},
["Indumentaria: Armadura de guerrero de Gladiador forjado"] = {
471780,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador de élite forjado"] = {
471781,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador de élite forjado"] = {
471782,
},
["Indumentaria: Armadura de druida de Gladiador de élite forjado"] = {
471783,
},
["Indumentaria: Armadura de evocador de Gladiador de élite forjado"] = {
471784,
},
["Indumentaria: Armadura de cazador de Gladiador de élite forjado"] = {
471785,
},
["Indumentaria: Armadura de mago de Gladiador de élite forjado"] = {
471786,
},
["Indumentaria: Armadura de monje de Gladiador de élite forjado"] = {
471787,
},
["Indumentaria: Armadura de paladín de Gladiador de élite forjado"] = {
471788,
},
["Indumentaria: Armadura de sacerdote de Gladiador de élite forjado"] = {
471789,
},
["Indumentaria: Armadura de pícaro de Gladiador de élite forjado"] = {
471790,
},
["Indumentaria: Armadura de chamán de Gladiador de élite forjado"] = {
471791,
},
["Indumentaria: Armadura de brujo de Gladiador de élite forjado"] = {
471792,
},
["Indumentaria: Armadura de guerrero de Gladiador de élite forjado"] = {
471793,
},
["Indumentaria: Armadura de tela de aspirante preciado"] = {
471794,
},
["Indumentaria: Armadura de cuero de aspirante preciado"] = {
471795,
},
["Indumentaria: Armadura de malla de aspirante preciado"] = {
471796,
},
["Aprender hechizo: Tregua (mascota)"] = {
471799,
},
["Tiempos de carrera: Esprint partecuellos"] = {
471801,
},
["Tiempos de carrera: Desvío por el desguace"] = {
471802,
},
["Tiempos de carrera: Crucero por el casino"] = {
471803,
},
["Tiempos de carrera: Arribada arenosa"] = {
471804,
},
["Flechas turbulentas"] = {
471810,
472635,
474681,
1253977,
},
["Indumentaria: Armadura de placas de aspirante preciado"] = {
471812,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador preciado"] = {
471813,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador preciado"] = {
471814,
},
["Indumentaria: Armadura de druida de Gladiador preciado"] = {
471815,
},
["Indumentaria: Armadura de evocador de Gladiador preciado"] = {
471816,
},
["Indumentaria: Armadura de cazador de Gladiador preciado"] = {
471817,
},
["Indumentaria: Armadura de mago de Gladiador preciado"] = {
471818,
},
["Indumentaria: Armadura de monje de Gladiador preciado"] = {
471819,
},
["Indumentaria: Armadura de paladín de Gladiador preciado"] = {
471820,
},
["Indumentaria: Armadura de sacerdote de Gladiador preciado"] = {
471821,
},
["Indumentaria: Armadura de pícaro de Gladiador preciado"] = {
471822,
},
["Indumentaria: Armadura de chamán de Gladiador preciado"] = {
471823,
},
["Indumentaria: Armadura de brujo de Gladiador preciado"] = {
471824,
},
["Indumentaria: Armadura de guerrero de Gladiador preciado"] = {
471825,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador de élite preciado"] = {
471826,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador de élite preciado"] = {
471827,
},
["Indumentaria: Armadura de druida de Gladiador de élite preciado"] = {
471828,
},
["Indumentaria: Armadura de evocador de Gladiador de élite preciado"] = {
471829,
},
["Indumentaria: Armadura de cazador de Gladiador de élite preciado"] = {
471830,
},
["Indumentaria: Armadura de mago de Gladiador de élite preciado"] = {
471831,
},
["Indumentaria: Armadura de monje de Gladiador de élite preciado"] = {
471832,
},
["Indumentaria: Armadura de paladín de Gladiador de élite preciado"] = {
471833,
},
["Indumentaria: Armadura de sacerdote de Gladiador de élite preciado"] = {
471834,
},
["Indumentaria: Armadura de pícaro de Gladiador de élite preciado"] = {
471835,
},
["Indumentaria: Armadura de chamán de Gladiador de élite preciado"] = {
471836,
},
["Indumentaria: Armadura de brujo de Gladiador de élite preciado"] = {
471837,
},
["Indumentaria: Armadura de guerrero de Gladiador de élite preciado"] = {
471838,
},
["Reparar cableado"] = {
471841,
471845,
},
["Filtración violenta"] = {
471843,
471846,
471847,
471850,
471854,
471855,
471857,
},
["Succión de recuerdos"] = {
471859,
},
["On Quest Accept - Ch2 - start"] = {
471866,
},
["Conversación de escena 0002 JR"] = {
471871,
},
["[DNT] Inspect Crystal"] = {
471873,
},
["Emerge VFX"] = {
471874,
},
["Conversación de escena JR de no hay casino"] = {
471880,
},
["Grito del dracoleón"] = {
471881,
1222271,
},
["Ocultándose"] = {
471882,
},
["Conversación de escena JR de camino equivocado"] = {
471883,
471884,
471885,
471886,
471887,
471888,
},
["Conversación de escena 0003 JR"] = {
471890,
},
["Modificación de escala 95-105%"] = {
471891,
},
["Rata astuta"] = {
471893,
},
["Rata de laboratorio"] = {
471895,
},
["Rata empapada en ácido"] = {
471896,
},
["Infraracha"] = {
471897,
},
["Deshecho alquímico"] = {
471898,
1221526,
},
["Crujidos"] = {
471899,
},
["Gafas"] = {
471900,
},
["Peludo"] = {
471901,
},
["Supervisor"] = {
471902,
},
["Sonrisas"] = {
471903,
},
["Dormilón"] = {
471904,
},
["Throw Junk [DNT]"] = {
471905,
},
["Chatarra con potencial"] = {
471906,
},
["Chucho"] = {
471907,
},
["Cangrejo de aventura"] = {
471908,
},
["Cangrejobús pinzas"] = {
471909,
},
["Cangrejo de cueva"] = {
471910,
},
["Cangrejo de Kaja"] = {
471911,
},
["Rana tropical"] = {
471912,
},
["Solo es basura"] = {
471913,
},
["Cangrejo conchapálida"] = {
471917,
},
["Mecapuño"] = {
471918,
},
["Muevebarriles de Aguasnegras"] = {
471920,
},
["Empleado de Ventura y Cía."] = {
471921,
},
["Sr. EXPLORADOR DE PROFUNDIDADES"] = {
471922,
1213429,
},
["Zapador de uso personal"] = {
471923,
},
["Lacayo Bonvapor"] = {
471924,
},
["Chatarrero de Pantoque"] = {
471925,
},
["Tubería con pérdidas"] = {
471928,
473212,
},
["Pulverizador disolvente"] = {
471931,
473328,
},
["Alimaña versión II"] = {
471932,
},
["Flarendo pequeñito"] = {
471933,
},
["Robopollo lima"] = {
471934,
},
["Megamecagorila"] = {
471935,
},
["Ultramontes EX"] = {
471937,
},
["Mecasaurio escarlata"] = {
471939,
},
["Profesor Puños"] = {
471940,
},
["Mecarroedor"] = {
471941,
},
["Mecasaurio rompeolas"] = {
471942,
},
["Lagartrón con resorte"] = {
471943,
},
["Mecasaurio viridiano"] = {
471944,
},
["Torq en miniatura"] = {
471945,
},
["Pollo de hierro"] = {
471946,
},
["Crocolopulencia"] = {
471948,
},
["Conversación de escena 0004 JR"] = {
471949,
},
["Conversación de escena 0005 JR"] = {
471950,
},
["Llamas itinerantes"] = {
471953,
471957,
471992,
474731,
1223999,
},
["Conversación de escena 0006 JR"] = {
471955,
},
["Conversación intermedia de escena JR"] = {
471956,
},
["Conversación de escena 0007 JR"] = {
471958,
471989,
},
["Indumentaria: Armadura de tela de aspirante astral"] = {
471959,
},
["Indumentaria: Armadura de cuero de aspirante astral"] = {
471960,
},
["Indumentaria: Armadura de malla de aspirante astral"] = {
471961,
},
["Indumentaria: Armadura de placas de aspirante astral"] = {
471962,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador astral"] = {
471963,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador astral"] = {
471964,
},
["Indumentaria: Armadura de druida de Gladiador astral"] = {
471965,
},
["Indumentaria: Armadura de evocador de Gladiador astral"] = {
471966,
},
["Indumentaria: Armadura de cazador de Gladiador astral"] = {
471967,
},
["Indumentaria: Armadura de mago de Gladiador astral"] = {
471968,
},
["Indumentaria: Armadura de monje de Gladiador astral"] = {
471969,
},
["Indumentaria: Armadura de paladín de Gladiador astral"] = {
471970,
},
["Indumentaria: Armadura de sacerdote de Gladiador astral"] = {
471971,
},
["Indumentaria: Armadura de pícaro de Gladiador astral"] = {
471972,
},
["Indumentaria: Armadura de chamán de Gladiador astral"] = {
471973,
},
["Indumentaria: Armadura de brujo de Gladiador astral"] = {
471974,
},
["Indumentaria: Armadura de guerrero de Gladiador astral"] = {
471975,
},
["Indumentaria: Armadura de caballero de la Muerte de Gladiador de élite astral"] = {
471976,
},
["Indumentaria: Armadura de cazador de demonios de Gladiador de élite astral"] = {
471977,
},
["Indumentaria: Armadura de druida de Gladiador de élite astral"] = {
471978,
},
["Indumentaria: Armadura de evocador de Gladiador de élite astral"] = {
471979,
},
["Indumentaria: Armadura de cazador de Gladiador de élite astral"] = {
471980,
},
["Indumentaria: Armadura de mago de Gladiador de élite astral"] = {
471981,
},
["Indumentaria: Armadura de monje de Gladiador de élite astral"] = {
471982,
},
["Indumentaria: Armadura de paladín de Gladiador de élite astral"] = {
471983,
},
["Indumentaria: Armadura de sacerdote de Gladiador de élite astral"] = {
471984,
},
["Indumentaria: Armadura de pícaro de Gladiador de élite astral"] = {
471985,
},
["Indumentaria: Armadura de chamán de Gladiador de élite astral"] = {
471986,
},
["Indumentaria: Armadura de brujo de Gladiador de élite astral"] = {
471987,
},
["Indumentaria: Armadura de guerrero de Gladiador de élite astral"] = {
471988,
},
["Conversación de escena 0008 JR"] = {
471991,
},
["Conversación de escena 0009 JR"] = {
471994,
},
["Mordedura con diente de oro"] = {
471996,
472069,
},
["Luces y sombras"] = {
471997,
471998,
472000,
},
["Global - Replace Stand With ReadyUnarmed (Spawn)"] = {
472003,
},
["Global - Replace Stand With Ready2H (Spawn)"] = {
472004,
},
["Conversación de escena 0010 JR"] = {
472007,
},
["Conversación de escena 0011 JR"] = {
472008,
},
["Arsenal: armas de aspirante forjado"] = {
472010,
},
["Arsenal: armas de Gladiador forjado"] = {
472011,
},
["Arsenal de élite: armas de Gladiador de élite forjado"] = {
472012,
},
["Arsenal: armas de aspirante preciado"] = {
472013,
},
["Arsenal: armas de Gladiador preciado"] = {
472014,
},
["Arsenal: armas de Gladiador de élite preciado"] = {
472015,
},
["Conversación de escena 0012 JR"] = {
472016,
},
["Reserva de Minahonda"] = {
472017,
},
["Gula energética"] = {
472019,
},
["Arsenal: armas de aspirante astral"] = {
472021,
},
["Arsenal: armas de Gladiador astral"] = {
472022,
},
["Arsenal: armas de Gladiador de élite astral"] = {
472023,
},
["Conversación de escena 0013 JR"] = {
472024,
},
["Conversación de escena 0014 JR"] = {
472025,
},
["Void Spark - Complete [DNT]"] = {
472026,
},
["Conversación de escena 0015 JR"] = {
472027,
},
["No más sangre"] = {
472028,
472177,
472179,
472183,
472193,
472203,
1219478,
1222347,
},
["Conversación de escena 0016 JR"] = {
472029,
},
["Conversación de escena 0017 JR"] = {
472033,
},
["Conversación de escena 0018 JR"] = {
472034,
},
["Conversación de escena 0019 JR"] = {
472037,
},
["[DNT] Xal'aport on Player"] = {
472040,
},
["[Do not use][DNT]Intrepid Strike"] = {
472055,
},
["Caos al rojo vivo"] = {
472056,
472057,
},
["Runas cantarinas"] = {
472065,
},
["Marcador de Paseo en el tiempo de TBC"] = {
472067,
},
["Marcador de Paseo en el tiempo de WLK"] = {
472068,
},
["Fijado: descarga"] = {
472075,
},
["Fijado: moneda y bomba"] = {
472076,
},
["Celeridad inestable"] = {
472077,
472085,
472086,
},
["Fijado: llama"] = {
472078,
},
["Fijado: moneda"] = {
472079,
},
["Fijado: bomba"] = {
472080,
},
["Fijado: Moneda y descarga"] = {
472082,
},
["Fijado: llama y bomba"] = {
472083,
},
["Fijado: llama y moneda"] = {
472087,
},
["Fijado: descarga y bomba"] = {
472088,
},
["Fijado: descarga y llama"] = {
472089,
},
["[PH] Strengthen Cyrce's Circlet - REUSE"] = {
472099,
},
["Jefe goblin"] = {
472100,
472101,
1216936,
},
["Sin fijar"] = {
472123,
},
["Turbodrenaje 5000"] = {
472125,
472127,
472350,
472580,
},
["Pericia en saneamiento singular 3"] = {
472152,
},
["El gran disparo"] = {
472153,
472169,
1322569,
},
["Commanding Roar [PH]"] = {
472155,
},
["Murciélago vil de Gladiador astral"] = {
472157,
},
["Pericia en saneamiento singular 2"] = {
472160,
},
["Mente expansiva 2"] = {
472163,
},
["Mente expansiva 3"] = {
472164,
},
["Pulso mental"] = {
472165,
},
["Sobrecarga del Chatarrador 9001"] = {
472167,
},
["[DNT] Ping Bargus"] = {
472168,
472690,
},
["Chatarrador 9001 recargando"] = {
472170,
472171,
},
["Sobrecarga inminente del Chatarrador 9001"] = {
472172,
},
["[DNT] Awaken Construct"] = {
472176,
},
["Rompiendo la voluntad de Vesheen"] = {
472192,
},
["Maculada"] = {
472194,
},
["Lanzar tormenta"] = {
472198,
472199,
472207,
},
["[DNT] Guide Flame"] = {
472200,
},
["[DNT] Guide Flame - Visual"] = {
472201,
},
["[DNT][DNT] Kill Aura Credit Test - Desolace"] = {
472202,
},
["Desplegar Elevabot"] = {
472204,
472206,
472208,
},
["[DNT][DNT] Desolace Credit Check"] = {
472205,
},
["[DNT] Flag Tracking Quest 01"] = {
472209,
},
["Módulo de redespliegue"] = {
472219,
1215463,
1217281,
},
["Flema virulenta"] = {
472220,
472222,
1221259,
1221791,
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
["Tótem de agua sospechoso de Minaoro"] = {
472221,
},
["Flema galvanizada"] = {
472223,
472225,
1221256,
1221790,
},
["Tótem de tierra nuevo de Minaoro"] = {
472230,
},
["Rugicañón de ráfaga ígnea"] = {
472231,
472233,
472237,
472242,
473154,
473219,
474602,
1218505,
1220510,
},
["Potenciando a Alleria"] = {
472240,
},
["[DNT] - disable flying"] = {
472249,
},
["Potenciar a Alleria"] = {
472250,
},
["Sustancias contaminantes en cuarentena"] = {
472251,
472252,
},
["Cohete lunar"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Tótem de fuego reparado de Minaoro"] = {
472260,
},
["¡Sobrevive a la Tormenta del Vacío!"] = {
472262,
},
["Act 2 - Q08 - Void storm survived 04 - Trigger Spell on Missile Impact [DNT]"] = {
472268,
1221323,
},
["Act 2 - Q08 - Void storm survived 06 - Kill Credit with Label to Player Only [DNT]"] = {
472272,
},
["Reforzar armadura"] = {
472273,
},
["Llevando descontaminante"] = {
472275,
},
["Lanzar descontaminante"] = {
472276,
},
["[DNT] Raz'ida CDI change"] = {
472278,
},
["Stomp Trigger [DNT]"] = {
472279,
472280,
},
["Llevando sustancias contaminantes"] = {
472281,
},
["Pickup Trigger [DNT]"] = {
472282,
472283,
},
["Small Visual [DNT]"] = {
472285,
},
["Large Visual [DNT]"] = {
472286,
},
["Ignición de chispa explosiva"] = {
472295,
472296,
472297,
472306,
1214687,
1218338,
},
["Icono de llama"] = {
472308,
},
["Icono de moneda"] = {
472309,
},
["Icono de bomba"] = {
472310,
},
["[DNT] Clear Zaps"] = {
472313,
},
["Act 2 - Q08 - Area - Shan'dorah - Summon Arator [DNT]"] = {
472314,
},
["Act 2 - Q08 - Arator's Resist Vesheen's Power Area Trigger [DNT]"] = {
472316,
},
["Ayudar a Arator"] = {
472318,
},
["11.0 Profundidades - Nerubiano01 - Zarandeo de goblin atascado (Hufton)"] = {
472319,
},
["Veterano de Forjaz"] = {
472321,
472650,
473169,
473233,
473234,
473237,
473241,
473250,
1223582,
},
["[NYI] Lasso Ability"] = {
472322,
},
["Resistiendo al poder de Vesheen"] = {
472328,
472344,
},
["Golpe resentido"] = {
472329,
},
["Terreno examinado"] = {
472338,
},
["[DNT] Brother 01 Credit"] = {
472341,
},
["[DNT] Brother 02 Credit"] = {
472342,
},
["[DNT] Brother 03 Credit"] = {
472343,
},
["Descarga y bomba"] = {
472346,
472347,
473030,
473140,
473141,
},
["Equipo pacifista"] = {
472351,
473021,
473031,
473033,
473041,
473045,
473048,
473055,
1213551,
1215044,
1215045,
1215050,
1215052,
1215054,
1215240,
1215958,
1215959,
1215960,
1215962,
1215963,
1215964,
1215970,
1221255,
1221261,
1221264,
1221285,
1221286,
1232541,
1232542,
1232684,
1232696,
1233162,
},
["Llamada funesta"] = {
472352,
},
["Procesión divina"] = {
472361,
},
["Punto de vista de Brann"] = {
472362,
472422,
472964,
},
["[DNT] Unseeming Shift - +5 Stacks"] = {
472363,
},
["Comenzar"] = {
472364,
1215063,
1215064,
},
["¡Fuera de ahí!"] = {
472365,
},
["Aparta de las telarañas"] = {
472366,
},
["Act 2 - Q08 - Arator Halfway to Shadowlord Vesheen 02 - Conversation [DNT]"] = {
472367,
},
["Johnny Fenómeno"] = {
472369,
},
["Tótem de aire gastado de Minaoro"] = {
472371,
},
["Oil Splash [DNT]"] = {
472372,
},
["Counter Check [DNT]"] = {
472373,
472377,
1215764,
1215765,
1215777,
1215778,
},
["Completion Event [DNT]"] = {
472375,
1215763,
1215780,
},
["Preload (DNT)"] = {
472376,
472379,
473167,
473174,
473175,
1286940,
},
["Pausar historia"] = {
472380,
},
["Missile [DNT]"] = {
472382,
1215935,
1232340,
},
["[DNT] Unbound Dissolve Out 3 sec"] = {
472383,
},
["[DNT] Flickering Lantern - NPC"] = {
472385,
},
["[DNT] Treasure - Complex 01 Complete"] = {
472386,
},
["Oleada conductiva"] = {
472389,
},
["Holding Clothes [DNT]"] = {
472427,
},
["Implosión de fuerza perforadora"] = {
472428,
1244993,
},
["Holding Cards [DNT]"] = {
472429,
},
["Holding Pool Floaties [DNT]"] = {
472430,
},
["Proselitismo"] = {
472433,
},
["[DNT] Sahra Color"] = {
472436,
},
["[DNT] Ghost Blue"] = {
472437,
},
["[DNT] Ghost Purple"] = {
472438,
},
["Rosa viviente"] = {
472439,
},
["Prueba de gancho de telaraña"] = {
472441,
472444,
},
["[DNT] Inner Sanctum Arcane Storm"] = {
472442,
},
["¡Hola, colega!"] = {
472445,
},
["Llevando un goblin inconsciente"] = {
472448,
},
["Cosmetic - Goblin - Sleep (Dead Anim+ZzZ)"] = {
472451,
},
["Bunny Arrow Visual"] = {
472455,
472473,
472494,
473588,
},
["Sombrero cómodo"] = {
472456,
1283801,
},
["Canalización de naga"] = {
472459,
},
["Cargador de misiles"] = {
472460,
},
["Recaptador de Fundisombras"] = {
472461,
472462,
},
["Agarremático 9000"] = {
472464,
},
["[DNT] Rage"] = {
472469,
},
["Combustible vil"] = {
472474,
472475,
472510,
472511,
},
["Furia osuna"] = {
472476,
472478,
},
["Indumentaria: Sobrehombros verdaderamente sinceros"] = {
472477,
},
["Escoba de bruja del amor"] = {
472479,
},
["Modificadores de DPS"] = {
472483,
1266068,
1266075,
},
["Activando el portal"] = {
472486,
},
["Barredor de Lunargenta"] = {
472487,
},
["Escoba de bruja crepuscular"] = {
472488,
},
["Escoba de bruja del cielo"] = {
472489,
},
["Contratando"] = {
472491,
472612,
472613,
472614,
},
["[DNT]Radiant Light Cancel Flying Aura"] = {
472502,
},
["[DNT] Drain Reshii"] = {
472503,
},
["Indumentaria: Sobrehombros sinceros de bruja del cielo"] = {
472509,
},
["Indumentaria: Sobrehombros sinceros de bruja crepuscular"] = {
472514,
},
["Energize 2/s"] = {
472515,
},
["Runa vantus: Minahonda"] = {
472516,
1222234,
1222239,
},
["Runa vantus: Liberación de Minahonda"] = {
472517,
472534,
472535,
472951,
},
["[DNT] Lifeless"] = {
472520,
},
["Runa vantus: Rey Cromado Gallywix"] = {
472521,
472591,
},
["11.1 Profundidades - Nerubianos01 - V05 - Disparo de anzuelo: pt. 2. Carga de salto (Hufton)"] = {
472522,
},
["Cárcel sacudetierras"] = {
472528,
472542,
472545,
472551,
472630,
472631,
474461,
1213676,
1215760,
1220769,
1221060,
},
["Act 2 - Q10 - Maw Gateway used 01 - Despawn Personal Invis Clones + AICast [DNT]"] = {
472529,
},
["[DNT] Crackling Activation"] = {
472530,
},
["Imbuir Vacío"] = {
472531,
472533,
},
["Pillado por el láser de la muet-te"] = {
472532,
1216151,
},
["Marmaduke"] = {
472536,
},
["Runa vantus: Vexie y los Cadenas"] = {
472541,
472604,
},
["Lanzamiento de jugador"] = {
472543,
},
["Vacío volátil"] = {
472547,
472549,
},
["Furia del dracoleón"] = {
472550,
472552,
},
["Controlar desactivador"] = {
472557,
472646,
},
["Limpiando basura"] = {
472565,
472657,
474166,
},
["Machacar el botón amarillo"] = {
472572,
},
["Machacar el botón rojo"] = {
472573,
},
["Machacar el botón verde"] = {
472574,
},
["Machacar el botón azul"] = {
472575,
},
["Gazlowe Hold Clipboard/notes/paper + write [DNT]"] = {
472579,
},
["Green Visual [DNT]"] = {
472581,
},
["Blue Visual [DNT]"] = {
472582,
},
["Red Visual [DNT]"] = {
472583,
},
["Yellow Visual [DNT]"] = {
472584,
},
["Submerged [DNT]"] = {
472585,
1229742,
},
["Protocolo de desactivación"] = {
472587,
},
["Failure Damage [DNT]"] = {
472588,
},
["Radiación Arcana"] = {
472589,
472767,
1219248,
},
["Manifestar Vacío"] = {
472590,
472667,
474416,
474417,
474418,
},
["Runa vantus: Mug'Zee, responsable de seguridad"] = {
472592,
472598,
},
["Runa vantus: El bandido manco"] = {
472593,
472599,
},
["Runa vantus: Piñonero Todolisto"] = {
472594,
472600,
},
["Runa vantus: Stix Chatarracatre"] = {
472595,
472601,
},
["Runa vantus: Rik Reverberación"] = {
472596,
472602,
},
["Runa vantus: Caldera de la Carnicería"] = {
472597,
472603,
},
["[DNT] Wounded Broker Effect"] = {
472605,
},
["Replacement Hat"] = {
472624,
},
["11.1 Delves - Nerubians01 - V05 - Squishy Grub (Hufton)"] = {
472638,
},
["Zancapuerco"] = {
472639,
472640,
},
["Desplegar Explotadora M.A.X. 9000"] = {
472641,
472643,
472644,
472645,
472851,
},
["Prueba de corrección en vivo de error 10/2/24"] = {
472655,
},
["Extorsión"] = {
472659,
1224443,
},
["Golpe de ráfaga de viento"] = {
472663,
},
["Descarga de vendaval"] = {
472671,
472672,
472682,
472691,
474528,
474552,
1282886,
1282893,
1282895,
1282911,
1283130,
},
["Holding Remote Control [DNT]"] = {
472680,
472698,
1215166,
},
["Jugador lanzado"] = {
472684,
},
["Potenciar creación"] = {
472700,
},
["Ayudante"] = {
472701,
},
["Rasgar la realidad"] = {
472704,
472854,
472860,
472864,
},
["Oleada umbría"] = {
472706,
474422,
474423,
474425,
1214546,
1214550,
1214608,
},
["Cubierta de caparazón"] = {
472707,
472708,
472710,
},
["Evento repetible - Dúos despiadados - Letrero de puntuación"] = {
472711,
},
["Subir la apuesta"] = {
472718,
472720,
472721,
},
["Zapatos embadurnados"] = {
472719,
},
["Galleta"] = {
472725,
},
["Atadura de crin de caballo"] = {
472729,
472731,
},
["Chillido debilitador"] = {
472732,
472733,
472736,
472739,
472791,
474170,
1219491,
},
["Inspección de S3G-UR1-D4D"] = {
472737,
472748,
},
["Tirando de la galleta"] = {
472738,
},
["Esputo salpicador"] = {
472745,
472746,
472747,
472754,
472758,
474129,
},
["Canción del Destructor"] = {
472752,
},
["Cortar insectos en trozos"] = {
472756,
},
["Lanzar cajón goblin"] = {
472760,
},
["Extracción del Vacío"] = {
472764,
1322632,
},
["Salpicadura babosa"] = {
472768,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Fast"] = {
472769,
},
["Contenedor de fango muy rentable"] = {
472770,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Slow"] = {
472771,
},
["Cajón de fango algo rentable"] = {
472772,
},
["Caja de fango ligeramente rentable"] = {
472773,
},
["[DNT] Imbedded Crystal"] = {
472774,
},
["Leak Visual [DNT]"] = {
472775,
},
["Esputo de mugre"] = {
472776,
472777,
},
["Spark Visual [DNT]"] = {
472778,
},
["Respetos"] = {
472779,
},
["Outline Validation [DNT]"] = {
472780,
},
["Ficha: descarga"] = {
472783,
},
["Descarga de electrocución rencorosa"] = {
472784,
},
["Sosteniendo pergaminos"] = {
472786,
},
["Tempestad cargada"] = {
472787,
},
["[DNT] Firebud Pollen Collect"] = {
472788,
},
["Summon Flametouched Mana Ray [DNT]"] = {
472789,
},
["Tirón esforzado"] = {
472792,
472793,
472795,
472817,
472818,
472822,
472825,
472827,
472829,
472831,
472836,
472840,
474080,
474286,
474313,
1215845,
1219609,
1253305,
1269927,
1269932,
1270114,
1299667,
},
["COSMETIC - Flametouched Mana Ray [DNT]"] = {
472797,
},
["Gran golpe de Brann"] = {
472803,
473634,
473645,
473646,
1213202,
},
["Crédito de muerte: Tablilla"] = {
472804,
},
["Succión enervante"] = {
472808,
},
["[DNT] Unraveling Cosmetic"] = {
472810,
},
["Explotadora M.A.X. 9000"] = {
472814,
},
["Daño en el tiempo de lanzallamas"] = {
472816,
},
["Channel: Carry Sack [DNT]"] = {
472820,
},
["[DNT] Issam Cosmetic"] = {
472823,
},
["Ficha: Llama"] = {
472828,
},
["Moneda"] = {
472830,
1251089,
1251296,
1251591,
1254073,
},
["Ficha: Moneda"] = {
472832,
},
["Ficha: Bomba"] = {
472837,
},
["Bombardeo incendiario"] = {
472839,
472844,
472845,
472846,
472847,
},
["Tirón fallido"] = {
472841,
},
["Ruptura filosfixia"] = {
472843,
},
["Truco con cuerda chulo"] = {
472848,
473716,
473721,
474076,
},
["Insertar ficha de bomba"] = {
472868,
},
["Utilidad: Desgarro del Vacío"] = {
472869,
},
["Diario de supervivencia de expedicionario"] = {
472873,
472874,
},
["Carga de proximidad"] = {
472875,
472884,
472887,
472890,
},
["Limpiar todos los engendros"] = {
472876,
},
["Insertar ficha de descarga"] = {
472882,
},
["Undermine Arena Reaction Trigger - Low Health"] = {
472883,
},
["Undermine Arena Reaction Trigger"] = {
472885,
},
["Insertar ficha de llama"] = {
472886,
},
["Corte óseo"] = {
472888,
474065,
},
["Insertar ficha de moneda"] = {
472889,
},
["Undermine Arena VO Cooldown Aura"] = {
472905,
},
["Guante G. R. A. V."] = {
472908,
472909,
472914,
473039,
473044,
473050,
},
["Undermine Arena VO Cooldown Aura Player Death"] = {
472913,
},
["[DNT] Ping Ritual Site"] = {
472925,
},
["[DNT] Arcane Meltdown"] = {
472926,
},
["Celador de tierra"] = {
472929,
},
["Cazador - Líder de manada - Invocar oso - Disolver"] = {
472934,
},
["[DNT] Ping Wastelanders for Barks"] = {
472936,
},
["Descarga y llama"] = {
472944,
472948,
473139,
},
["[DNT] Arcane Explosion on Stave"] = {
472946,
},
["Random Arcane Visual Effect"] = {
472949,
1215890,
1269287,
},
["Efecto visual de Haz Arcano aleatorio"] = {
472950,
},
["Caja fuerte de némesis"] = {
472952,
1239535,
1270179,
},
["Cast Spell if Condition Met [DNT]"] = {
472963,
},
["Barra de vehículo - Avanzar"] = {
472968,
},
["Cerrojo"] = {
472970,
473006,
473007,
473008,
},
["Kill Credit Timer 01 [DNT]"] = {
472973,
},
["Kill Credit Timer 02 [DNT]"] = {
472976,
},
["[DNT] Boss Channeling Visual"] = {
472977,
},
["¡Arrrrde!"] = {
472989,
},
["Reputation"] = {
472995,
1249784,
1260591,
},
["Borrar el Paseo por la historia"] = {
472996,
472998,
473000,
473001,
473759,
1256716,
1258360,
1285044,
1285664,
1285926,
},
["Portal a Mmarl"] = {
472997,
},
["Bobina cargada de dinamita"] = {
472999,
473027,
},
["Bobina de dinero prémium"] = {
473002,
},
["[DNT] Mech Debuff"] = {
473003,
},
["[DNT] Q02a+b Complete Ping"] = {
473004,
},
["Metralla explosiva"] = {
473009,
},
["Dinero prémium"] = {
473017,
},
["Indumentaria: Vestimentas relucientes de los cielos"] = {
473025,
},
["Indumentaria: Vestimentas radiantes de los cielos"] = {
473026,
},
["Moneda y descarga"] = {
473029,
473142,
473143,
474664,
},
["Pulsos dominantes"] = {
473035,
473037,
1216646,
},
["Raíz ensartadora"] = {
473046,
473047,
},
["Marea impetuosa"] = {
473051,
473052,
},
["Buscando refrigerios"] = {
473056,
},
["Mordisco sanguinario"] = {
473067,
},
["Limpiacadáveres"] = {
473069,
},
["Despertar el pantano"] = {
473070,
473081,
},
["Esputo sanguino"] = {
473071,
473076,
},
["Sangre negra hirviente"] = {
473072,
},
["¡Animando!"] = {
473073,
},
["[DNT] Blocker"] = {
473083,
473084,
1247021,
1249082,
},
["[DNT] Distance Tracker"] = {
473085,
473367,
473368,
1229071,
},
["Ácido goteante"] = {
473086,
},
["Obuses acumulados"] = {
473087,
},
["Flamencos rabiosos"] = {
473088,
},
["Comida caducada"] = {
473089,
},
["Cleanup A [DNT]"] = {
473094,
1218676,
1218677,
},
["Cleanup B [DNT]"] = {
473095,
1218678,
1218679,
},
["Cleanup C [DNT]"] = {
473097,
1218680,
1218681,
},
["Cleanup D [DNT]"] = {
473098,
1218682,
1218683,
},
["Cleanup E [DNT]"] = {
473099,
1218684,
1218685,
},
["Cleanup F [DNT]"] = {
473100,
1218686,
1218687,
},
["Cleanup G [DNT]"] = {
473101,
1218688,
1218689,
},
["Validation Aura - Credit [DNT]"] = {
473102,
},
["Barrizal"] = {
473112,
473114,
473116,
473126,
1217802,
},
["Pala de grumete"] = {
473118,
},
["Remo de grumete"] = {
473120,
},
["Rebanacuellos tormentoso de Adalid del Botín"] = {
473121,
},
["Estoque tormentoso de Adalid del Botín"] = {
473122,
},
["Alfanje tormentoso de Adalid del Botín"] = {
473123,
},
["Sigilo tormentoso de Adalid del Botín"] = {
473124,
},
["Culebrina tormentosa de Adalid del Botín"] = {
473125,
},
["Can pétreo Mica"] = {
473127,
},
["Loro saqueado"] = {
473128,
},
["[DNT] TP To Player"] = {
473129,
},
["[DNT] Arcane Meltdown - NPC"] = {
473130,
},
["Pila de bombas"] = {
473132,
1214345,
},
["Aura [DNT]"] = {
473136,
},
["Trituraolas selecto de Soweezi"] = {
473137,
},
["Alineamiento de matriz de cristal"] = {
473145,
},
["Complete Siren Isle Puzzle [DNT]"] = {
473146,
},
["Piloto cargándose"] = {
473147,
},
["Foco (ajustado a la criatura)"] = {
473150,
},
["Explored (DNT)"] = {
473151,
},
["Piedra en una botella"] = {
473162,
473163,
},
["Hiperbobina"] = {
473164,
},
["Extracción rápida"] = {
473168,
473176,
473177,
},
["Grasientamente bien alimentado"] = {
473173,
473181,
473183,
473184,
},
["Racha voltaica"] = {
473178,
},
["Sacamocos de nudillos"] = {
473179,
},
["Trituraolas goblin de bronce"] = {
473188,
},
["Erupción de azerita"] = {
473196,
473198,
1213138,
1227386,
},
["Colocando trofeo"] = {
473204,
1226254,
1226257,
1226258,
},
["Presencia siniestra"] = {
473206,
},
["Destrozar runa"] = {
473207,
},
["Summon Slimes [DNT]"] = {
473208,
},
["¡Golpetazo!"] = {
473209,
},
["Activando - Destrozar runa"] = {
473210,
},
["Ataque bocarda"] = {
473211,
},
["[DNT] Summon Void Creeper"] = {
473213,
473731,
},
["[DNT] Transform non party members"] = {
473225,
},
["Rendimiento máximo"] = {
473227,
},
["Invocar bólido, restablecer 3"] = {
473231,
},
["[DNT] Summon Distressed Fox"] = {
473236,
},
["Arengar partidarios"] = {
473239,
},
["Golpe de titular"] = {
473242,
473243,
473246,
},
["Mochilas cohete de escena 1 JR"] = {
473247,
},
["[DNT] Spellguard Aura"] = {
473249,
},
["[DNT]TEST - Instant Mana Burn"] = {
473252,
},
["[DNT] Red Caution"] = {
473255,
},
["[DNT] INSTANT Power Burn Test AreaTrigger"] = {
473256,
},
["Dispersión de muchedumbres"] = {
473258,
},
["Invocar trepador vinculado"] = {
473272,
},
["Invocar observador vinculado"] = {
473274,
},
["¡Activar inventos!"] = {
473276,
1215199,
1221320,
},
["Oso marrón de Barbabronce"] = {
473280,
473281,
473521,
473703,
1222803,
1222804,
},
["Codificador de ondas 2000"] = {
473282,
},
["Restos peligrosos"] = {
473284,
},
["Electrificación excesiva"] = {
473287,
},
["Walk and Talk [DNT]"] = {
473292,
},
["[DNT] Boss Aura"] = {
473296,
},
["Errante Liu"] = {
473300,
},
["[DNT] Geological Report"] = {
473301,
},
["Marinero de Agua Dulce"] = {
473303,
},
["[DNT] Technician Report"] = {
473305,
},
["[DNT] Botanical Report"] = {
473306,
},
["[DNT] Reverse Cast Petting"] = {
473308,
},
["[DNT] Spellvis for Croc Trophy"] = {
473310,
},
["[DNT] Spellvis for Rat Trophy"] = {
473311,
},
["[DNT] Spellvis for Captain Trophy"] = {
473318,
},
["Traje de oso"] = {
473326,
},
["Move Position [DNT]"] = {
473329,
},
["Mugre viscosa"] = {
473330,
473332,
473343,
},
["\"Applied Mixology\" - Arcane Swirly State Visual [DNT]"] = {
473334,
},
["Relámpago amplificado"] = {
473335,
},
["Hide Feedback Effects (DNT)"] = {
473336,
},
["\"Applied Mixology\" - Azerite Swirly State Visual [DNT]"] = {
473337,
},
["\"Applied Mixology\" - Void Swirly State Visual [DNT]"] = {
473339,
},
["Traje de dracoleón"] = {
473340,
},
["el Apreciado"] = {
473341,
},
["Set Bit [DNT]"] = {
473344,
},
["Voidstorm [DNT]"] = {
473345,
1223300,
},
["Misil de sangre negra periódico"] = {
473346,
},
["Liberación de sangre"] = {
473347,
473348,
1270258,
1270261,
},
["Aplastamiento eléctrico"] = {
473351,
473836,
473838,
},
["Dispersor de feromonas"] = {
473352,
473353,
474033,
474034,
},
["[DNT] Container 1 Filled"] = {
473361,
},
["Portal a los Páramos de Poniente"] = {
473366,
474319,
},
["Precisión de águila"] = {
473369,
},
["[DNT] Artifact Ping"] = {
473371,
473372,
473373,
},
["Voltaje en bifurcación"] = {
473376,
},
["Infierno de balas"] = {
473378,
},
["Adquisición de objetivos"] = {
473379,
},
["[DNT] Artifact Visible"] = {
473381,
},
["Sin usar la mira"] = {
473385,
},
["Disparo de chatarra"] = {
473388,
1218448,
},
["Vacío de resguardo"] = {
473389,
},
["[DNT] Void Barrier"] = {
473393,
},
["Oro falso"] = {
473841,
473857,
473883,
473885,
},
["Reconfiguración para lanzamiento de hechizos"] = {
473400,
},
["Reconfiguración para combate cuerpo a cuerpo"] = {
473401,
},
["¡Trampas!"] = {
473402,
},
["G.Ó.L.E.M. Jr."] = {
473407,
},
["Campo de minas"] = {
473415,
1283525,
1283529,
1283552,
1283564,
1283614,
1289671,
1289750,
},
["Inspeccionar cristal"] = {
473418,
},
["Invocar a Alleria durante el ataque"] = {
473422,
},
["Alleria durante el ataque"] = {
473423,
},
["Siguiendo la Oscuridad"] = {
473430,
},
["Zumo energético"] = {
473434,
},
["Validation Aura - Recent [DNT]"] = {
473437,
},
["Teletransporte a Puerta del Sol Poniente"] = {
473442,
473542,
},
["Teletransporte al Monasterio del Shadopan"] = {
473452,
473564,
},
["Teletransporte a Asedio del Templo de Niuzao"] = {
473455,
473565,
},
["Teletransporte a la Cervecería del Trueno"] = {
473456,
473566,
},
["Teletransporte a las Cámaras Mogu'shan"] = {
473458,
473569,
},
["Teletransporte al Corazón del Miedo"] = {
473460,
473571,
},
["Summon Wyvern - FX"] = {
473461,
},
["Teletransporte a Veranda de la Primavera Eterna"] = {
473462,
473572,
},
["Teletransporte al Solio del Trueno"] = {
473463,
473573,
},
["Teletransporte al Asedio de Orgrimmar"] = {
473465,
473575,
},
["Hedor de branquipodre"] = {
473468,
},
["11.2 K'aresh - LS06 - Q03 - Flamethrower Backpack (SMART)"] = {
473470,
},
["Cancelar Siguiendo la Oscuridad"] = {
473471,
},
["Montón de basura de Jani"] = {
473472,
},
["Branquipodre acre"] = {
473474,
473475,
},
["[DNT] Ping Controller"] = {
473479,
1216752,
},
["Active Event [DNT]"] = {
473483,
},
["Wave Start Backup [DNT]"] = {
473484,
},
["Wave Start Backup Credit [DNT]"] = {
473485,
},
["Wave 1 Complete Ping [DNT]"] = {
473486,
},
["Sobrecargando el sifón"] = {
473489,
},
["Girar los rodillos"] = {
473492,
},
["Mala medicina"] = {
473494,
1244943,
},
["Trampa reciente"] = {
473497,
},
["Montar en el Perforacielos"] = {
473502,
473503,
},
["Wave 2 Complete Ping [DNT]"] = {
473505,
},
["Empapado de petróleo"] = {
473507,
},
["Wave 3 Complete Ping [DNT]"] = {
473509,
},
["Wave 4 Complete Ping [DNT]"] = {
473511,
},
["Festín del condenado"] = {
473513,
1215984,
},
["Kill Credit: Waves Complete [DNT]"] = {
473514,
473517,
473528,
},
["[DNT] Intro - Swap Amps"] = {
473515,
},
["¡Shhhhhh!"] = {
473518,
},
["Gatillo inestable"] = {
473520,
1301778,
},
["Carcaj de Brisaveloz"] = {
473523,
},
["Tanque vacío"] = {
473531,
1214332,
},
["Frenesí de puñetazos"] = {
473539,
473541,
},
["Pozo de oscuridad"] = {
473540,
473576,
1222949,
1223803,
1223804,
},
["[DNT] Arathi Sprinter"] = {
473543,
},
["[DNT] Player Appearance Aura - Tier 4"] = {
473545,
},
["Liu durmiente"] = {
473547,
},
["Bomba de anulación"] = {
473548,
1219334,
},
["A.F.C.B.A."] = {
473549,
473594,
473637,
473651,
1217652,
1217653,
1217743,
1217748,
1217751,
1218403,
},
["[DNT] Unreliable Goblin Waveshredder"] = {
473578,
},
["[DNT] Unreliable Goblin Waveshredder Explosion"] = {
473580,
},
["Elevador de bajada"] = {
473582,
},
["Runas de despedida"] = {
473585,
},
["Partida de la cámara"] = {
473586,
},
["Llevar batería"] = {
473587,
473807,
},
["Llevando batería"] = {
473592,
1294429,
},
["Sosteniendo rifle de francotirador"] = {
473593,
},
["¡Tesoro!"] = {
473597,
},
["Count Aura [DNT]"] = {
473599,
},
["Event Checker [DNT]"] = {
473623,
},
["Abandon To the Veiled Market [DNT]"] = {
473625,
},
["Caminante oscuro"] = {
473627,
},
["Lanzar batería cargada"] = {
473628,
473711,
473712,
},
["Event Choice Debugger [DNT]"] = {
473635,
},
["Mucho mantenimiento"] = {
473636,
473638,
},
["Tajo fiero"] = {
473640,
},
["Lanzamiento de ampolla"] = {
473642,
473644,
473647,
},
["Ampolla destrozada"] = {
473648,
473649,
},
["Bomba chatarra"] = {
473650,
473652,
473653,
473654,
1213681,
1214083,
1217753,
1217755,
1217765,
1217773,
},
["¡Fiebre de bombo!"] = {
473655,
473797,
1218060,
},
["Lanza del Vacío"] = {
473661,
1223889,
},
["Chillido pulsátil"] = {
473663,
473668,
473672,
},
["[DNT] Lorewalking Teleport to Stormwind"] = {
473665,
},
["Disco prismático"] = {
473675,
},
["Carga de oso"] = {
473677,
473678,
},
["Pisotón de oso"] = {
473680,
473706,
474124,
},
["[DNT] Cosmetic Object"] = {
473682,
},
["Tormenta de engranajes"] = {
473684,
473686,
},
["Gel explosivo cinético"] = {
473688,
473690,
473713,
473719,
},
["Porrazo con llave"] = {
473691,
},
["[DNT] Power Gain Lockout"] = {
473692,
},
["Artilugios electrocargados"] = {
473707,
473708,
473709,
473710,
473720,
474082,
474357,
1215335,
},
["Pistola electrocargada"] = {
473718,
1216179,
},
["[DNT] Tool Rack Visual"] = {
473723,
473732,
473733,
473734,
473735,
},
["Hazard Counter [DNT]"] = {
473727,
},
["Hazard Counter - Remove [DNT]"] = {
473730,
},
["[DNT] Crash Explosion"] = {
473736,
473737,
},
["Explosivos dañados"] = {
473738,
},
["Peloerizado meeksi"] = {
473739,
},
["Oscuridad total"] = {
473740,
473769,
},
["Patasuave meeksi"] = {
473741,
},
["Patarrodante meeksi"] = {
473743,
},
["Copeté meeksi"] = {
473744,
},
["Ladrón de té meeksi"] = {
473745,
},
["Usando fuerza"] = {
473746,
},
["Activando la consola - Lanzamiento de IA"] = {
473749,
},
["Patada presta"] = {
473753,
},
["Iniciar entrenamiento"] = {
473760,
473761,
473762,
},
["pause for chat [DNT]"] = {
473766,
473771,
1217662,
},
["La escapada - Desenlace"] = {
473767,
},
["Kill Credit - Biome D-28"] = {
473768,
},
["Pisotear fuego"] = {
473770,
},
["Corte acuchillante"] = {
473772,
},
["Buscando en la bolsa de basura"] = {
473773,
},
["[DNT] Abandon Teleport Pt 2 (JBO)"] = {
473774,
1214184,
},
["Activando la consola"] = {
473775,
},
["Esputo fétido"] = {
473776,
473782,
473784,
473786,
},
["Atuendo de relojería cobalto"] = {
473777,
},
["Atuendo de relojería dorado"] = {
473778,
},
["Atuendo de relojería verde"] = {
473779,
},
["Atuendo de relojería violeta"] = {
473780,
},
["Usar fuerza - Lanzamiento de IA"] = {
473783,
},
["¡Has rescatado al gato!"] = {
473785,
},
["Bilis fétida"] = {
473788,
473789,
},
["Sujetar sombrilla"] = {
473790,
},
["Bombo ajetreado"] = {
473791,
},
["Taplist Aura [DNT]"] = {
473792,
},
["¡Bombo ajetreado!"] = {
473793,
473796,
},
["Hojas emponzoñadas"] = {
473794,
473795,
},
["Spawn Rare [DNT]"] = {
473798,
},
["CHATARRA finalizada"] = {
473799,
},
["Cleanup [DNT]"] = {
473800,
556605,
1231274,
1257082,
1264282,
},
["Hazard Starts [DNT]"] = {
473801,
},
["Hazard Ends [DNT]"] = {
473802,
},
["Enemies Spawn [DNT]"] = {
473803,
},
["One Minute Warning [DNT]"] = {
473804,
473805,
},
["Soltar batería"] = {
473808,
473809,
},
["Aura de fanatismo"] = {
473810,
473812,
473813,
473814,
473815,
473818,
473819,
473820,
473822,
473823,
473824,
473826,
473827,
473828,
1214919,
1223890,
1223891,
1223893,
1223894,
},
["Ofensiva: Aura de fanatismo"] = {
473811,
},
["Punición de zelote"] = {
473816,
473817,
473821,
473825,
1214911,
},
["Canalización del Vacío"] = {
473829,
},
["Invocar a Narathe"] = {
473833,
},
["Protección de Narathe"] = {
473834,
1221590,
},
["Vientos de babor"] = {
473842,
},
["Vientos de estribor"] = {
473843,
},
["Desgarre sombrío"] = {
473845,
473864,
473867,
473868,
473899,
473902,
473915,
473916,
1253800,
},
["Tortuga de batalla de alabastro salvaje"] = {
473861,
},
["Pisotón de pegote"] = {
473876,
},
["Pegoteado"] = {
473878,
},
["Gold Counter [DNT]"] = {
473889,
473890,
473891,
473892,
473893,
},
["Repegotificación"] = {
473895,
473903,
473913,
1297306,
1297309,
1297310,
},
["Escudo de absorción de pegote"] = {
473904,
1297307,
},
["Anciano del conocimiento"] = {
473909,
},
["Colocando matriz de defensa del Vacío"] = {
473917,
},
["Ráfaga floral"] = {
473919,
},
["Expulsar babosa"] = {
473924,
473925,
473927,
},
["Colección de artilugios de relojería verdes"] = {
473926,
},
["Persecución vil"] = {
473928,
473969,
473986,
473987,
473988,
1218185,
1223664,
1223665,
1223668,
1224285,
},
["Bot Shovel [DNT]"] = {
473929,
},
["Bot Activated [DNT]"] = {
473936,
},
["Channel: Cosmic Void Hands [DNT]"] = {
473938,
1251891,
},
["Channel: Cosmic Void Ball (With Pool) [DNT]"] = {
473939,
},
["Channel: Cosmic Void Beam From Target [DNT]"] = {
473940,
},
["Channel: Cosmic Void Ball [DNT]"] = {
473941,
1220606,
},
["Ladriditos de cuerda"] = {
473942,
},
["Ladrador de cuerda"] = {
473945,
},
["Saqueo de esencia"] = {
473949,
473950,
},
["\"Amigo patito\""] = {
473953,
},
["Desplegar láser de llamas"] = {
473954,
473955,
},
["[DNT] Scene: Play Cinematic"] = {
473956,
},
["Láser de fuego"] = {
473957,
473958,
473979,
},
["Tiburón fullero"] = {
473961,
473964,
473973,
},
["Búsqueda de esencia"] = {
473967,
},
["[DNT] Lorewalking Teleport to Orgrimmar"] = {
473971,
},
["Sacerdote kóbold amigo"] = {
473974,
},
["Kaja'Cola Extrema"] = {
473977,
},
["Megalata de Kaja'Cola Extrema"] = {
473978,
},
["Paquete de varias Kaja'Colas"] = {
473980,
473981,
473985,
},
["Corteza protectora"] = {
473992,
},
["Descarga de sangre negra"] = {
473993,
},
["Expreso de Orgrimmar"] = {
473999,
474000,
1293517,
},
["Temblor de taladro"] = {
474004,
},
["Vomitar sangre"] = {
474008,
},
["[DNT]Copy Appearance"] = {
474010,
474063,
},
["[DNT]Move to boss"] = {
474011,
},
["[DNT]Trigger"] = {
474012,
1219613,
1219614,
},
["[ph]Trigger effect"] = {
474014,
},
["Guardaquejas 9000"] = {
474020,
474058,
},
["Sucedáneo de carne ultrapasteurizada"] = {
474023,
474027,
1220579,
},
["Sentarse en el cajón"] = {
474024,
474139,
1215460,
1223054,
1244066,
1244080,
1281675,
},
["Cajón arathi"] = {
474025,
},
["Arpones de devoluciones a clientes"] = {
474029,
474030,
},
["Aplastamiento del Vacío"] = {
474031,
474032,
1239663,
1239667,
1240989,
},
["Energía del Vacío residual"] = {
474044,
},
["Expreso de Trabalomas"] = {
474066,
474077,
474078,
},
["Cola de lanzamiento: Oso marrón de Barbabronce"] = {
474067,
},
["Cola de lanzamiento: Enlace de relámpagos"] = {
474070,
},
["Bot Cleanup [DNT]"] = {
474071,
},
["Teletransporte a Trabalomas"] = {
474073,
},
["Corte esforzado"] = {
474075,
},
["Recolector de sangre negra"] = {
474081,
474083,
474090,
474167,
474172,
474288,
474290,
},
["Bocadragón prismático"] = {
474086,
},
["11.1 Delves - Nerubians01 - V05 - Stuck Goblin Web Shackles (Hufton)"] = {
474088,
},
["Purificar vela"] = {
474091,
474093,
474094,
474120,
},
["Ola séptica"] = {
474092,
474098,
474125,
},
["Licencia de gestión de residuos"] = {
474096,
},
["Rechazo de basura"] = {
474097,
},
["Alijo de suministros de Santificación"] = {
474100,
},
["Misil de sangre 3"] = {
474101,
},
["Maldición de la oscuridad"] = {
474102,
474105,
474151,
1215803,
1215849,
1219505,
1253834,
},
["Golosina de bocadragón cian"] = {
474103,
},
["Golosina de bocadragón fangosa"] = {
474106,
},
["Golosina de bocadragón tintosa"] = {
474108,
},
["Golosina de bocadragón a la Kaja'Cola"] = {
474109,
},
["Golosina de bocadragón imbuida de tormenta"] = {
474110,
},
["Golosina de bocadragón real"] = {
474111,
},
["Golosina de bocadragón carmesí"] = {
474112,
},
["Golosina de bocadragón arenosa"] = {
474113,
},
["Botes de la eminencia mecánica"] = {
474119,
474130,
474140,
1216391,
},
["Llamar a Plumagalerna"] = {
474121,
474372,
474603,
474644,
474645,
474650,
474651,
474652,
},
["Repeatable Event - Dastardly Duos - Score Placard - bunny"] = {
474128,
},
["Misil de monedas 3"] = {
474131,
474135,
},
["[DNT]Cosmic"] = {
474132,
},
["[DNT] Camp Assignment - Complete Spell"] = {
474137,
},
["11.1.7 Lorewalking - Elves - Kill Credit - Teldrassil Quests (NJS)"] = {
474138,
},
["Soltar cajón de Santificación"] = {
474144,
},
["Lanzar cajón de Santificación"] = {
474145,
},
["Negro real"] = {
474147,
1215104,
1215125,
1215147,
},
["Floración en masa"] = {
474149,
},
["Warbreaker FX TEST"] = {
474158,
},
["Mordedura viscosa"] = {
474160,
},
["Chillido ruinoso"] = {
474163,
},
["Soltar sangre negra"] = {
474200,
474205,
},
["Aditivos tóxicos"] = {
474203,
474209,
474211,
474212,
},
["Crear diario transcrito de un ciudadano de Kul Tiras"] = {
474207,
},
["Apenas se mantiene en pie"] = {
474215,
474216,
},
["[DNT]Generic Power Bar Color - Purple/Shadow"] = {
474225,
},
["Infusión ilícita"] = {
474238,
1216919,
1217464,
1230289,
1230557,
1230560,
},
["Estómago vacío"] = {
474251,
},
["[UNUSED] Innovation Volunteer"] = {
474255,
474258,
474259,
474261,
474262,
},
["Kirin Tor Campaign Countdown Widget (DNT)"] = {
474256,
},
["Sobrecarga de torretas"] = {
474264,
},
["<DNT> Arrow to Destination 2"] = {
474265,
},
["<DNT> Cancel ALL Arrow to Destination AND Cancel Aura"] = {
474267,
474442,
474455,
474510,
1222858,
1233049,
1233050,
1233051,
},
["Pile of Barrels of Tar VFX [DNT]"] = {
474269,
},
["Golpe de taladro"] = {
474271,
},
["Kill Credit: Door Rune"] = {
474281,
},
["Fórmula inestable"] = {
474282,
474283,
},
["Llamar a peón"] = {
474284,
},
["Frenesí de Moxie"] = {
474285,
},
["Soltar barril de brea"] = {
474299,
},
["Cast Portal [DNT]"] = {
474303,
},
["Oscuridad absoluta"] = {
474305,
},
["Baja instantánea"] = {
474307,
},
["Agarre abisal"] = {
474312,
474314,
474317,
474320,
474321,
474325,
474326,
474329,
474332,
1283937,
1283940,
1283941,
1283943,
1283945,
1303400,
1303406,
1303593,
1303595,
},
["[DNT] Reset Camp Assignment Quest Spell"] = {
474323,
},
["ReverseCast: Challenge Matriarch [DNT]"] = {
474327,
474328,
},
["Sumersión en sangre"] = {
474335,
},
["Trituración"] = {
474336,
474337,
1219721,
},
["Generación de ira"] = {
474340,
},
["Protocolo de reabastecimiento"] = {
474345,
},
["Kill Credit - Amirdrassil Quests (NJS)"] = {
474348,
},
["Hoja de sierra de trituración"] = {
474350,
474351,
},
["Enlace de relámpagos"] = {
474355,
1215128,
},
["[DNT]Void Wall"] = {
474358,
},
["Desplegar drones"] = {
474360,
474361,
474362,
},
["[DNT]Cosmetic Void Channel"] = {
474363,
},
["Enloquecido por la vileza"] = {
474365,
1229433,
},
["Aviso de seguimiento de Mente perdida"] = {
474368,
},
["A empujones"] = {
474389,
},
["[DNT] Hold Device"] = {
474392,
},
["[DNT] Fishing Pole"] = {
474394,
},
["Actualizar cambio de fase y aura de zona"] = {
474395,
1245303,
1245706,
},
["Picadora de equipo"] = {
474406,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["Optional Credit [DNT]"] = {
474411,
},
["Esparcir cenizas"] = {
474413,
},
["Absorbedor de energía"] = {
474415,
},
["Disfraz de explorador de profundidades"] = {
474420,
},
["Radiación de bote"] = {
474424,
},
["Evento repetible - Dúos despiadados - Atrezo - Palmera 01"] = {
474427,
},
["Force Stand [DNT]"] = {
474428,
},
["Esparciendo cenizas"] = {
474433,
474443,
},
["Evento repetible - Dúos despiadados - Atrezo - destruido"] = {
474434,
},
["Conversation Start if Condition Met [DNT]"] = {
474439,
1214249,
1214266,
1224127,
},
["Astucia"] = {
474440,
},
["Pies de plumas"] = {
474441,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Némesis invasora repelida"] = {
474446,
1255265,
},
["Detonación de bote"] = {
474447,
},
["Impacto resonador"] = {
474448,
},
["[DNT] Cast Around a Player"] = {
474450,
474452,
},
["Megaexplosión"] = {
474451,
474453,
},
["Dedos de Gul'dan"] = {
474457,
474462,
1218203,
},
["¡Qué elegante!"] = {
474460,
474468,
},
["Descarga restauradora"] = {
474463,
},
["Ligeramente irradiado"] = {
474467,
474470,
},
["Inmunidad de Agarre abisal"] = {
474469,
},
["Matón de El Gallagio"] = {
474471,
},
["Arcón de gran calidad"] = {
474472,
474474,
},
["Reclamo del Vacío"] = {
474475,
474482,
},
["Energía de inicio"] = {
474477,
1253889,
1253919,
},
["Energización de reabastecimiento"] = {
474479,
},
["Meca inestable"] = {
474480,
},
["Energizador"] = {
474488,
},
["Recién secado"] = {
474491,
474493,
},
["Embate de rechazo"] = {
474496,
},
["Kill Credit - Thalyssra Quests (NJS)"] = {
474505,
},
["Desalojador de muchedumbres"] = {
474514,
474517,
},
["Veneno de infarto"] = {
474515,
1216589,
1216590,
1223560,
1223607,
1266545,
},
["Traje de buceo"] = {
474520,
474533,
},
["Mano de agarre espectral"] = {
474522,
474523,
474531,
474537,
},
["Lesiones graves"] = {
474526,
1223676,
1253954,
1278133,
1303804,
},
["Kill Credit - Stellagosa (NJS)"] = {
474529,
},
["Círculo de lo salvaje"] = {
474530,
},
["Supervuelo"] = {
474535,
1218205,
},
["Evento repetible - Dúos despiadados - Atrezo - Recibir golpe"] = {
474538,
},
["Círculo de los cielos"] = {
474541,
},
["Vigor de oso"] = {
474542,
},
["Muerte en el Frontal"] = {
474545,
474635,
474714,
474737,
474740,
474763,
734276,
1218347,
1218348,
1222598,
1227012,
1323829,
},
["[DNT] Summon Boss"] = {
474547,
474549,
1294513,
1295549,
},
["Tierra sacudida"] = {
474551,
474554,
},
["Evento repetible - Dúos despiadados - Atrezo - Maceta 01"] = {
474555,
},
["[DNT] Black Blood Crates Back Attached"] = {
474556,
},
["Deslizador de carga de plata"] = {
474560,
},
["Deslizador de carga birlado"] = {
474566,
},
["[DNT] Noise Pollution"] = {
474569,
1213706,
},
["Implosión superior"] = {
474575,
474647,
474649,
},
["Evento repetible - Dúos despiadados - Atrezo - Luz de palma"] = {
474597,
},
["Send Event, 1A and 1B Accepted"] = {
474598,
},
["Kill Credit - Runas Quests (NJS)"] = {
474604,
},
["Botas neumáticas"] = {
474630,
},
["Blood Elves Teleport: Accept [DNT]"] = {
474632,
},
["Kill Credit - Lor'themar (NJS)"] = {
474636,
},
["Atuendo del Festival Lunar"] = {
474638,
},
["Atuendo del Festival Lunar - Rosa"] = {
474639,
},
["Atuendo del Festival Lunar - Púrpura"] = {
474640,
},
["Atuendo del Festival Lunar - Cian"] = {
474641,
},
["[DNT] Blood of K'aresh Crust"] = {
474642,
},
["Utilidad: Llamar a Plumagalerna"] = {
474653,
},
["[DNT] Trigger Delay"] = {
474661,
474720,
},
["[DNT] Send Event + Blocker"] = {
474663,
},
["Renovación de Aessina"] = {
474678,
474683,
},
["Pulso electrocargado"] = {
474687,
},
["Desbloquear gruñoncito"] = {
474688,
},
["Kill Credit - Dentaria (NJS)"] = {
474689,
},
["Invocar gruñoncito"] = {
474690,
},
["Invocar gruñoncitos"] = {
474691,
},
["Kill Credit - Auspicious Gathering"] = {
474692,
},
["[DNT] Test Sound Goblin Energy Large"] = {
474693,
},
["[DNT] Test Sound Goblin Energy Medium"] = {
474694,
},
["[DNT] Test Sound Goblin Energy Small"] = {
474695,
},
["[DNT] Test Sound Goblin Energy Channel Omni"] = {
474697,
},
["Caracol de veneno"] = {
474700,
474702,
1217352,
},
["Caracol venenoso"] = {
474709,
},
["El mejor ataque"] = {
474710,
},
["[DNT] Repeatable Quest Active Aura"] = {
474718,
},
["[DNT] Talking Head: Repeatable"] = {
474719,
474732,
474733,
474734,
474735,
},
["[DNT] Trigger Event"] = {
474723,
},
["Vacío purificado"] = {
474725,
},
["Influencia de alguien"] = {
474726,
},
["Aura de demonio"] = {
474741,
},
["Acometida de Inhyldir"] = {
474745,
},
["Compañero solitario"] = {
474746,
474747,
474751,
},
["0.x.x - Quest - Template - Placeholder Scrolling Text RTC (Copy Me) [DNT]"] = {
474752,
},
["Escudo electrocargado"] = {
474755,
1222948,
},
["Escena de Renzik y Gazlowe"] = {
474761,
},
["Delve Bountiful Debug (DNT)"] = {
474764,
},
["Entrega en el mismo día"] = {
474765,
474766,
556607,
},
["Summon Vehicle [DNT]"] = {
474770,
},
["Concentración de súcubo"] = {
734275,
1213827,
},
["Trallazo"] = {
789793,
},
["Revelación brillante"] = {
936051,
1049296,
},
["Flete imbuido de vileza"] = {
1201553,
1217099,
1217100,
1219631,
},
["Asustar cría tramorrisco"] = {
1213135,
},
["Aura de cría de dracoleón asustada"] = {
1213137,
},
["¡Horas extra!"] = {
1213139,
1213656,
},
["Azerita pulsante"] = {
1213142,
},
["Ácido de putrefacción"] = {
1213150,
1213151,
1213152,
},
["Score [DNT]"] = {
1213158,
1213186,
},
["Devolución de oro"] = {
1213162,
},
["Empalamiento con arpón"] = {
1213168,
},
["Traveling Gold 01 (DNT)"] = {
1213173,
1213183,
1213185,
1213187,
},
["Gold Missile to Boss (DNT)"] = {
1213178,
},
["Recarga de arpones"] = {
1213179,
1213182,
},
["Represurizar arpón"] = {
1213181,
},
["Aura dorada"] = {
1213193,
1216798,
},
["[DNT] Unstable Prototype Countdown"] = {
1213194,
},
["Soberbia dorada"] = {
1213195,
1213197,
1213198,
1227600,
},
["Sniper Rifle Visual [DNT]"] = {
1213199,
},
["Coger fragmento"] = {
1213203,
1213216,
1213217,
1213219,
},
["Fracaso experimental"] = {
1213205,
},
["Spinning Blade (DNT)"] = {
1213206,
},
["Oro encantado"] = {
1213239,
},
["Cosmetic - Attack1H (Target Parry)"] = {
1213247,
1253041,
},
["[DNT] Ping Nearby"] = {
1213249,
1214074,
1223228,
1237126,
},
["Taladro perforador"] = {
1213270,
},
["Excavación inestable"] = {
1213285,
1213320,
},
["Presurizando el tanque"] = {
1213292,
},
["Override Test [DNT]"] = {
1213302,
},
["Doctor Curachatarra"] = {
1213303,
1213423,
1213424,
1213431,
1214057,
1214140,
1214908,
},
["Frase clásica de exploración de profundidades"] = {
1213330,
},
["Acoplado"] = {
1213337,
1215597,
},
["Vaso"] = {
1213338,
1217728,
1217729,
},
["Apagado manual"] = {
1213345,
},
["Piloto del Sr. EXPLORADOR DE PROFUNDIDADES"] = {
1213350,
1220967,
1220969,
},
["Sierra aullante"] = {
1213354,
},
["Kill Credit - Void Elf Quests (NJS)"] = {
1213359,
},
["Versión alfa"] = {
1213363,
},
["Faction Override - Alliance (DNT)"] = {
1213368,
1216062,
1216164,
},
["[DNT] Forge Gather"] = {
1213373,
},
["Descarga enorme"] = {
1213374,
},
["RP Chat Bubble on Gazlowe"] = {
1213378,
},
["[DNT] Book"] = {
1213382,
1214291,
},
["Destroyed (DNT)"] = {
1213389,
},
["Generating Electricity (DNT)"] = {
1213394,
},
["Ping Cranky Nan - Pick Up Crates [DNT]"] = {
1213399,
},
["Ping Pitz - Pick Up Crates [DNT]"] = {
1213404,
},
["Orbe de fuego vil"] = {
1213409,
1220578,
1220580,
1263156,
},
["Marcar rehén"] = {
1213416,
},
["Ojos fuertes"] = {
1213430,
},
["Lentes divertidas"] = {
1213432,
1213433,
1213434,
1214603,
},
["Sostener portapapeles y pluma"] = {
1213435,
1217298,
1224427,
},
["Mocogranada goblin"] = {
1213436,
1213437,
1213438,
1214609,
},
["WoW Remix: Legion"] = {
1213439,
},
["[DNT] Conveyor Area Trigger Visual"] = {
1213468,
1213472,
1213475,
},
["Cartucho oscuro"] = {
1213469,
},
["¡Avería!"] = {
1213474,
},
["Yo enloquecer"] = {
1213497,
1217971,
},
["Acoplar"] = {
1213508,
1215345,
1215599,
},
["Avidez depredadora"] = {
1213511,
1215617,
1220714,
},
["Glifo de Disparo de pistola crepuscular"] = {
1213512,
1213567,
1213581,
},
["Glifo de Disparo de pistola dorada"] = {
1213514,
1213568,
1213582,
},
["Glifo de Disparo de pistola de almirante"] = {
1213515,
1213569,
1213583,
},
["Glifo de Disparo de pistola de Gobernalle"] = {
1213517,
1213556,
1213561,
},
["Canción de fe"] = {
1213528,
},
["Teletransporte a Minahonda"] = {
1213535,
},
["[DNT] Can Travel Across Districts"] = {
1213542,
},
["Falla energizante"] = {
1213543,
},
["Plantilla de glifo de Siempreverde"] = {
1213549,
},
["Dispensador de bombalones automático"] = {
1213554,
1214572,
1214573,
1214581,
1214600,
1214604,
1214624,
1214667,
1216123,
1216129,
1216130,
1216169,
1216176,
1216177,
1225790,
1225791,
1234022,
1234025,
1234026,
1234217,
1248362,
1248372,
1248374,
},
["Equipo de construcción fácil de mecasaurio"] = {
1213555,
1215339,
1215365,
1215366,
1215367,
1215368,
1215369,
1215370,
1215574,
1215580,
1215581,
},
["Observación sagrada"] = {
1213557,
},
["Glifo de Disparo de pistola de Velasangre"] = {
1213570,
1213584,
},
["Bote"] = {
1213585,
1217284,
1217285,
1281743,
},
["Vehicle Ride - Create Conversation [DNT]"] = {
1213590,
1217478,
},
["Instintos afinados a la perfección"] = {
1213597,
},
["Interpretación sagrada"] = {
1213612,
1213974,
},
["Electrodescarga"] = {
1213614,
1213618,
},
["Ráfaga de sigilo"] = {
1213615,
1213703,
1284123,
},
["Llantas de 22 pulgadas"] = {
1213620,
},
["Lluvia de cohetes"] = {
1213621,
1213642,
1213648,
1213654,
1213667,
1213668,
},
["Equipo de iniciación de explorador de profundidades"] = {
1213630,
1246296,
1269869,
1298425,
},
["Bolsa de sorpresas cosméticas de explorador de profundidades"] = {
1213632,
1246295,
1269871,
1298426,
1316982,
},
["Cazador de demonios Devorador"] = {
1213636,
1256964,
1256968,
},
["Campos eléctricos"] = {
1213652,
},
["Cliente insatisfecho"] = {
1213658,
},
["Flamenco decorativo"] = {
1213663,
},
["Toxiplaga"] = {
1213671,
},
["Persecución de poltergeist"] = {
1213672,
1213677,
1213684,
1213849,
1213855,
1213872,
},
["[DNT] Stealth Walk Anim Replacement"] = {
1213685,
},
["[DNT] Zuldazar to Undermine"] = {
1213687,
},
["Flema fundida"] = {
1213688,
1213690,
1214035,
},
["[DNT] Zeppelin Targeting Trigger"] = {
1213693,
},
["Aplastatierras"] = {
1213694,
1213695,
1215850,
1215852,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Llamada sin respuesta"] = {
1213700,
1213838,
1289686,
1289687,
1289704,
},
["Tromba de zepelín"] = {
1213704,
1213772,
1213790,
},
["Demolición completa"] = {
1213707,
1213785,
1289689,
},
["[UNUSED] Jumbo Void Laser"] = {
1213750,
},
["Brújula de sacrodita"] = {
1213753,
},
["Unidad de reciclaje de núcleos"] = {
1213757,
1213758,
1213760,
1214704,
1214741,
},
["Robot sanador de emergencia"] = {
1213764,
},
["AI Brains - Talk, Question, Yes, No - Pt 02  [DNT]"] = {
1213765,
1282473,
},
["AI Brains - Talk, Question, Yes, No - Pt 01 - Breakable [DNT]"] = {
1213766,
1284816,
},
["Observación de archivista"] = {
1213767,
},
["[UNUSED] Black Blood Boo-Boo"] = {
1213768,
},
["KC: Bilgewater Boss Spawn [DNT]"] = {
1213769,
},
["KC: Steamwheedle Boss Spawn [DNT]"] = {
1213770,
},
["Maldición desesperada"] = {
1213776,
1289690,
},
["Bark Trigger [DNT]"] = {
1213777,
},
["Presencia espiritual"] = {
1213779,
1213780,
1250990,
1265128,
},
["Cancel Quest (DNT)"] = {
1213782,
},
["Throw Goods [DNT]"] = {
1213784,
},
["[DNT] Unstable Prototype Ground State"] = {
1213786,
},
["Conversation Post Teleport [DNT]"] = {
1213788,
1215650,
1215653,
1215656,
1215662,
1215665,
1215668,
},
["FX Testing - Player Shader [DNT]"] = {
1213793,
},
["Teñido de verde"] = {
1213794,
1214330,
1220851,
},
["Teñido de morado"] = {
1213796,
1214333,
1220849,
},
["Pistola de clavos"] = {
1213805,
},
["Metamorfosearse"] = {
1213809,
},
["AI Brains - WALean01 Breakable (DNT)"] = {
1213811,
},
["Siphon - COSMETIC [DNT]"] = {
1213812,
},
["[DNT] Broker Read Scroll"] = {
1213819,
1213979,
},
["Chisporrugidor"] = {
1213821,
},
["La jungla de tinte"] = {
1213823,
1213824,
1213825,
},
["Escurribocado"] = {
1213831,
},
["Kill Credit - Magic Message (NJS)"] = {
1213835,
},
["Evento repetible - Dúos despiadados - Basura - Destacar"] = {
1213836,
},
["Esclusa de energía"] = {
1213837,
1213847,
1213856,
1252116,
1252137,
},
["Indumentaria: Panoplia de tejido de cera sin encender"] = {
1213839,
},
["Indumentaria: Caparazón micónico"] = {
1213840,
},
["Indumentaria: Cadenas del mar estigio"] = {
1213842,
},
["Indumentaria: Égida de estrellas ocultas"] = {
1213843,
},
["FF - Devourer Attack - 3 - Boss Spawn - COSMETIC"] = {
1213846,
},
["Exceso de correo"] = {
1213857,
},
["Arsenal: armamento de Santificación"] = {
1213858,
},
["Ultraje aceitoso"] = {
1213859,
1213860,
1214576,
},
["Salida ardiente de Engranajo"] = {
1213865,
},
["Tachán"] = {
1213867,
1213868,
},
["11.2 K'aresh - Tazavesh - Treasure - Complex 03 - Area Trigger Visual [DNT]"] = {
1213876,
},
["[DNT]Flamethower Stalker Fixate"] = {
1213877,
1213878,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213882,
},
["Repartir correo"] = {
1213883,
1213911,
1213920,
1213942,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213887,
},
["[DNT] Hold Luggage"] = {
1213899,
},
["Domador de copetés"] = {
1213903,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213905,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213913,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213919,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213921,
},
["Escupitajo desdichado"] = {
1213928,
1213932,
1213959,
1213961,
},
["Patarrodante panzallena"] = {
1213933,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213940,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213943,
},
["Dispersar muchedumbre"] = {
1213950,
},
["Montar en el trituraolas goblin poco fiable"] = {
1213954,
},
["Cañón fundido"] = {
1213965,
1213969,
1214043,
1216244,
1216275,
},
["Cañón de sangre negra"] = {
1213966,
1214025,
},
["Protocolo de archivos"] = {
1213973,
},
["Himno de la llama"] = {
1213975,
},
["[DNT] The Cartels of Undermine Renown Unlock"] = {
1213980,
},
["Explosivos de Fundisombras"] = {
1213981,
1213982,
},
["[DNT] Market Inspector Cosmetic"] = {
1213983,
},
["[DNT] Inspector Read Scroll"] = {
1213984,
},
["[DNT] Gazlowe Tinkering"] = {
1213985,
},
["Detonación de Fundisombras"] = {
1213988,
},
["[DNT] Panic Portal"] = {
1213989,
},
["Imagen voltaica"] = {
1213990,
1213991,
1213992,
1213993,
1213994,
1214009,
1214024,
1214513,
1215965,
1218613,
1224492,
},
["[DNT] Shady Deal Interrupt"] = {
1213995,
},
["Electroscudo"] = {
1214000,
},
["Goblin Eat Hot Dog, Sit Chair [DNT]"] = {
1214014,
},
["A tomar viento"] = {
1214015,
},
["11.2 - FF - Devourer Attack - COSMETIC - Shadow Impact"] = {
1214018,
},
["Garfio suelto"] = {
1214023,
},
["Transportando bomba de telaraña"] = {
1214026,
},
["Destruir objetivos del ataque"] = {
1214030,
1214031,
},
["Grilletes etéreos"] = {
1214032,
1214034,
1214038,
1282054,
1282055,
},
["Pillaje chamuscatormenta"] = {
1214033,
},
["Energía conectada"] = {
1214044,
},
["Generic - Despawn if Aura Expired [DNT]"] = {
1214047,
},
["Desviar energía a los escudos"] = {
1214052,
1217667,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214054,
},
["Ayudantes de Brewston"] = {
1214056,
},
["Goblin Hold KajaCola and Talk [DNT]"] = {
1214062,
},
["[DNT] Take Meat"] = {
1214064,
},
["[DNT] Ping Gazlowe"] = {
1214065,
},
["Graznido territorial"] = {
1214099,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214103,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214104,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214105,
},
["Minahonda - Kaja'mita - Taumaturgo"] = {
1214106,
},
["Minahonda - Kaja'mita - Cuerpo a cuerpo"] = {
1214107,
},
["Minahonda - Kaja'mita - A distancia"] = {
1214108,
},
["Minahonda - Cárteles - A distancia"] = {
1214109,
},
["Minahonda - Cárteles - Taumaturgo"] = {
1214111,
},
["Minahonda - Cárteles - Cuerpo a cuerpo"] = {
1214112,
},
["[DNT] Ping Nearby Cops"] = {
1214113,
},
["[DNT] Rat!"] = {
1214114,
1214121,
1218545,
1218547,
1218548,
},
["Invocar Minahonda - Kaja'mita - Jefe personal"] = {
1214116,
},
["Invocar Minahonda - Cárteles - Jefe personal"] = {
1214119,
},
["Poder ascendido"] = {
1214123,
1220717,
},
["Bomba de relojería pateable"] = {
1214126,
},
["[DNT] Maintain Summon Rat!"] = {
1214127,
},
["Música ratástica"] = {
1214129,
1214134,
},
["Explosión temporizada"] = {
1214130,
},
["Combinar poderes megameca"] = {
1214131,
},
["Impacto llameante"] = {
1214133,
1217351,
},
["Treasure - Complex 03 - P.O.S.T. Master 2.0 Teleport Back Impact [DNT]"] = {
1214141,
},
["Sueños de Yule"] = {
1214142,
},
["Acallar"] = {
1214144,
1214213,
},
["Lanzador de bombas de relojería"] = {
1214147,
1214148,
1214149,
1217885,
},
["El diamante Jastor"] = {
1214161,
1214822,
},
["Weapons [DNT]"] = {
1214167,
},
["[DNT] Give Snapdragon Treat"] = {
1214175,
},
["Luz de antorcha"] = {
1214180,
},
["Abandon Teleport[DNT]"] = {
1214186,
},
["Cavando túnel de escape"] = {
1214187,
},
["OLD OLD"] = {
1214189,
},
["Pisotón de erupción"] = {
1214190,
1221383,
},
["Test Removal (DNT)"] = {
1214191,
},
["Cargar telaraña"] = {
1214192,
},
["Mailroom Flavor - Mail Chute 01 - Activate Object [DNT]"] = {
1214193,
},
["Summon Object (DNT)"] = {
1214194,
},
["Mailroom Flavor - Mail Chute 02 - Activate Object [DNT]"] = {
1214195,
},
["Mailroom Flavor - Mail Chute 03 - Activate Object [DNT]"] = {
1214196,
},
["Mailroom Flavor - Mail Chute 04 - Activate Object [DNT]"] = {
1214197,
},
["Bienes robados"] = {
1214202,
1214231,
},
["Sellar reliquia"] = {
1214203,
1216190,
},
["11.1 Delves - Nerubians04 - V05 - Pickup Object + Load Ballista: Summon Object (Hufton)"] = {
1214211,
},
["[DNT]Bronze Dragon Sleep Aura"] = {
1214212,
},
["Aura de fase de activación periódica"] = {
1214215,
},
["Haciendo un cráter"] = {
1214217,
1214222,
1214226,
},
["¡Te han capturado!"] = {
1214221,
1224385,
},
["Teletransportador remoto"] = {
1214227,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Blindaje apocalíptico"] = {
1214229,
},
["Remote Button (DNT)"] = {
1214230,
1225846,
},
["Ping Supporter Proximity [DNT]"] = {
1214232,
},
["Root Aura Bunny Aura [DNT]"] = {
1214235,
},
["Muro de raíces"] = {
1214237,
},
["[DNT] Crab Spawn"] = {
1214243,
},
["[DNT] Covered in Kaja'mite"] = {
1214247,
},
["Poder de kaja'mita"] = {
1214250,
1214252,
1219679,
},
["Tomando comandas"] = {
1214253,
},
["Ping Ottuk (DNT)"] = {
1214255,
},
["¡Exultante!"] = {
1214260,
},
["Haz de explosión mental"] = {
1214262,
1214344,
},
["Géiser de pringue"] = {
1214264,
},
["Mancha de sangre negra"] = {
1214265,
1214267,
},
["Selector de efecto de aterrizaje"] = {
1214277,
},
["Black Blood Beam Cosmetic"] = {
1214282,
},
["Libro del sacrodita"] = {
1214287,
},
["Enfoque del maestro de forja"] = {
1214288,
},
["Recolector del Vacío"] = {
1214311,
1214312,
},
["Recolector de esporas del Vacío"] = {
1214316,
},
["Descarga de toma de tierra"] = {
1214317,
1214318,
1214319,
1214320,
},
["Retirando dispositivo de la Guardia de las Sombras"] = {
1214321,
},
["Fragmentos minúsculos de reliquia amorfa"] = {
1214334,
},
["[DNT] Destroy Items"] = {
1214335,
1214461,
1221459,
1221460,
1224575,
1246565,
},
["Fragmento de ídolo de punta de flecha de porcelana"] = {
1214336,
},
["Explosión de pila de bombas"] = {
1214338,
1214341,
1214343,
},
["Fragmentos del ídolo de hierro no tan irrompible"] = {
1214339,
},
["Fragmentos de bibelot"] = {
1214342,
},
["¡Revolución!"] = {
1214346,
},
["Treasure (DNT)"] = {
1214348,
1214356,
1248331,
},
["Fragmentos enormes de reliquia amorfa"] = {
1214350,
},
["Hobgoblin Crate Hold (Top Only) [DNT]"] = {
1214353,
},
["[DNT] Game Points"] = {
1214354,
},
["Cambio de esencia efímera"] = {
1214358,
1214367,
},
["Cargando balista"] = {
1214359,
1254325,
},
["Goblin  Chest (DNT)"] = {
1214360,
},
["Ola de sangre negra"] = {
1214363,
1214412,
},
["Ping AWAY [DNT]"] = {
1214368,
},
["¡¡DESTRUCCIÓN TOTAL!!"] = {
1214369,
1214448,
1214590,
1230347,
},
["[DNT] Cancel Maintain Danagh Summon"] = {
1214375,
},
["Sujetando cerveza de Chon"] = {
1214396,
1214516,
1214517,
},
["Regeneración sanguina"] = {
1214404,
},
["Sujetando cerveza de Chen"] = {
1214420,
1214514,
1214515,
},
["Repeatable Event - Dastardly Duos - First Run - Quest Credit"] = {
1214431,
},
["Ajustando dial"] = {
1214433,
1214452,
},
["Indumentaria: Vestimentas de escriba de runas"] = {
1214435,
},
["Indumentaria: Atuendo de sanguiexplorador"] = {
1214436,
},
["Indumentaria: Atavío de despellejahidras"] = {
1214437,
},
["Indumentaria: Armadura de rompemareas"] = {
1214438,
},
["Indumentaria: Atuendo de prendelámparas intrépido"] = {
1214439,
},
["Indumentaria: Atuendo de caminante sagrado"] = {
1214441,
},
["Infusión de fuego demoníaco"] = {
1214442,
},
["Indumentaria: Ropa hogareña de playa paradisíaca"] = {
1214443,
},
["Indumentaria: Ropa bañada por el sol"] = {
1214444,
},
["Indumentaria: Atuendo de truhán oxidado"] = {
1214445,
},
["Indumentaria: Ropa hogareña de crucero de los Mares del Sur"] = {
1214446,
},
["Indumentaria: Ropas de plataforma saqueada"] = {
1214447,
},
["[DNT] Give Meat"] = {
1214449,
},
["Indumentaria: Uniforme de embajador despertado"] = {
1214450,
},
["Arthas Transform [DNT]"] = {
1214456,
1216626,
1218333,
},
["Torsión de sangre"] = {
1214458,
1214812,
},
["Tiro diestro"] = {
1214464,
1214468,
},
["Ping RETURN [DNT]"] = {
1214465,
},
["Correa del Vacío"] = {
1214469,
1247512,
1250719,
1282779,
1282783,
},
["Golpe de entrenamiento"] = {
1214474,
},
["Orgullo de príncipe"] = {
1214476,
},
["Revés experto"] = {
1214478,
},
["Revestimiento siniestro"] = {
1214483,
},
["Ataque sangriento"] = {
1214486,
},
["Esperando servicio"] = {
1214487,
},
["Indumentaria: Atuendo de grumete de Pantoque"] = {
1214488,
},
["Indumentaria: Atuendo de marinero birlado"] = {
1214489,
},
["Indumentaria: Atuendo manchado de salitre"] = {
1214490,
},
["Crítica mordaz"] = {
1214492,
1257877,
1257981,
},
["No está ardiendo"] = {
1214498,
},
["Goblin Sign hold and Sit [DNT]"] = {
1214499,
},
["Tripacañón"] = {
1214503,
1214505,
},
["Inventiva goblin"] = {
1214504,
},
["Efecto de portal: Tormenta del Vacío"] = {
1214506,
},
["Portal a: Tormenta del Vacío"] = {
1214507,
1225695,
},
["Accidente laboral"] = {
1214508,
1217992,
1227480,
},
["Void Portal [DNT]"] = {
1214511,
1245870,
},
["Hold Pouch [DNT]"] = {
1214518,
},
["Escritorio portátil"] = {
1214519,
},
["[DNT] Testing Dummy Anim Kit"] = {
1214524,
1233083,
1233087,
},
["Transformación en energía de fase"] = {
1214525,
1214526,
},
["Observador de fase"] = {
1214528,
},
["Act 1 - Q03 - Play Scene - RTC - \"Vereesa's Radiant Song Vision\" [DNT]"] = {
1214534,
},
["[DNT] Flight Path: Explosion"] = {
1214542,
},
["Missile: Shadow Void [DNT]"] = {
1214543,
},
["Rodillos"] = {
1214544,
},
["Bomba de bayazul de lujo"] = {
1214551,
1248417,
},
["Perrito caliente pinchado en un palo largo"] = {
1214552,
},
["Rodillos de aturdimiento"] = {
1214553,
},
["Oleada de ostras omega"] = {
1214555,
1248415,
},
["Napalm de naranja definitivo"] = {
1214556,
1248410,
},
["Fijación explosiva"] = {
1214558,
1214562,
},
["Rodillos de calavera"] = {
1214560,
},
["[DNT] Skitterling Roll"] = {
1214563,
1214569,
},
["Channel: Shadow Void Beam to Target [DNT]"] = {
1214564,
},
["Channel: Shadow Void Beam From Target [DNT]"] = {
1214565,
},
["Channel: Shadow Void Ball [DNT]"] = {
1214566,
},
["Channel: Cosmic Shadow Ball (With Pool) [DNT]"] = {
1214567,
},
["Channel: Shadow Void Hands [DNT]"] = {
1214568,
},
["[DNT] ReadyRifle anim replacement"] = {
1214571,
1215024,
},
["Majadería de mangoro suprema"] = {
1214574,
1248416,
},
["Sabor original Kaja clásico"] = {
1214575,
1248409,
},
["Bajón de energía de Kaja'Cola"] = {
1214577,
1248411,
},
["Subidón de azúcar de Kaja'Cola"] = {
1214578,
1248412,
},
["Aluvión de sabor de Kaja'Cola"] = {
1214579,
1248413,
},
["Pico de dulzor de Kaja'Cola"] = {
1214580,
1248414,
},
["Mota del Vacío"] = {
1214582,
1214610,
1214619,
},
["¡Presentamos el guardia goblin de lujo!"] = {
1214585,
},
["Llave rúnica turbulenta"] = {
1214587,
},
["Llave rúnica ciclónica"] = {
1214588,
},
["Llave rúnica torrencial"] = {
1214589,
},
["Llave rúnica giratoria"] = {
1214592,
},
["Llave rúnica atronadora"] = {
1214593,
},
["Distintivo de fan de Kaja'Cola"] = {
1214596,
},
["Mota del Vacío A"] = {
1214597,
},
["Tubo de buceo goblin"] = {
1214605,
},
["Invocar gusano vil"] = {
1214606,
1214613,
},
["Gran tromba de explosiones"] = {
1214607,
1214611,
1214616,
1214642,
1216444,
1216445,
},
["Cancelar aura: Transportando un goblin inconsciente."] = {
1214615,
},
["(DNT) Override - Put Down the Goblin"] = {
1214617,
},
["Arenga alentadora"] = {
1214620,
1214625,
},
["Bomba de charco"] = {
1214621,
},
["Dejando en el suelo"] = {
1214626,
},
["Toma de mota del Vacío"] = {
1214627,
},
["Tobogán de oro"] = {
1214643,
},
["Luz vil"] = {
1214646,
},
["Relámpago vil"] = {
1214650,
},
["Marcador de Paseo en el tiempo de Mists"] = {
1214654,
},
["Bramido molesto"] = {
1214656,
},
["Machaque sangriento"] = {
1214657,
},
["Marcador de Paseo en el tiempo de Warlords"] = {
1214658,
},
["¡Oro!"] = {
1214660,
},
["Escudo tecnológico de calidad"] = {
1214670,
1214672,
},
["Réplica de azerita"] = {
1214673,
},
["Virote de kaja'mita"] = {
1214674,
},
["Agitar y rociar"] = {
1214677,
},
["[DNT] Evolved Spawn Spell"] = {
1214678,
},
["Golpe de piqueta"] = {
1214679,
},
["[DNT] Snapdragon Progress Update"] = {
1214684,
},
["Armas electrocargadas"] = {
1214689,
},
["Chamuscada"] = {
1214695,
},
["[DNT] Teleporter: Set Data Element"] = {
1214709,
},
["Marcador de Paseo en el tiempo de Legion"] = {
1214713,
},
["[DNT] Devour"] = {
1214721,
1217636,
},
["Ping Supporter Gossip [DNT]"] = {
1214723,
},
["Rociar medicina"] = {
1214729,
1214732,
},
["Cosmic Empowerment"] = {
1214734,
},
["Provocación desmoralizadora"] = {
1214738,
1214739,
},
["Tromba de Vacío"] = {
1214742,
1214743,
1214744,
1214745,
1216699,
1216702,
1216705,
1216706,
1228133,
1228597,
1228864,
1238047,
1238050,
1242836,
1242837,
1242838,
1247080,
1260000,
},
["Cohetes sobrecargados"] = {
1214749,
1214750,
1214755,
1214756,
1214757,
1214758,
1214759,
1214760,
1214761,
1214762,
1214763,
1214764,
1214765,
1214766,
1214767,
1226489,
},
["Orbe de archivista defectuoso"] = {
1214753,
},
["Work on Molten Ore (Dwarf/Earthen Male) [DNT]"] = {
1214769,
},
["[DNT] Prologue Skip Prompt"] = {
1214773,
1301622,
1301624,
1301628,
1311820,
},
["Goblin Hold Candle and Talk [DNT]"] = {
1214775,
},
["Distorsión máxima"] = {
1214780,
1214801,
},
["Goblin Hold Potion and Talk [DNT]"] = {
1214782,
},
["Transfigurar"] = {
1214783,
1214790,
1214794,
},
["Goblin Hold Dynamite and Talk [DNT]"] = {
1214786,
},
["Amplificador de mecanonúcleo"] = {
1214787,
1214806,
1214807,
1214808,
1214810,
1216035,
1216036,
},
["Summon Arthas Bunny [DNT]"] = {
1214791,
},
["Summon Arthas Speaker [DNT]"] = {
1214792,
},
["Evento repetible - Dúos despiadados - Enemigo - Indicador de daño"] = {
1214793,
},
["Rowdy Crowd (DNT)"] = {
1214795,
1220486,
},
["Cancelar aura: Rociar medicina"] = {
1214797,
},
["Embate perforante"] = {
1214804,
},
["[DNT] Summoning Dead Meat AI Advert"] = {
1214815,
},
["Lich King Transform [DNT]"] = {
1214816,
1215338,
1218632,
1218639,
1241426,
},
["Entrar en la trituradora antianticongelante"] = {
1214820,
1214821,
},
["¡He sido yo!"] = {
1214823,
},
["¡No, he sido yo!"] = {
1214826,
},
["Nulificador de retroalimentación"] = {
1214829,
},
["[DNT] A Threatening Letter"] = {
1214833,
},
["Arrojar contenedor"] = {
1214834,
},
["Bioimpresora tridimensional"] = {
1214836,
1214852,
1214857,
1214864,
1214873,
1215232,
1215247,
1215248,
1215251,
1215253,
1215254,
1215255,
1215256,
1215257,
1215258,
1216399,
1216401,
},
["Bomba refrigerante"] = {
1214837,
},
["Explosión refrigerante"] = {
1214838,
1214984,
},
["[DNT] Interrupt Proc Checker"] = {
1214840,
},
["[DNT] Misplaced Work Order"] = {
1214841,
},
["Poza inmunda"] = {
1214842,
1214845,
},
["[DNT] Extractor Drill X-78 Safety Guide"] = {
1214846,
},
["Vientos de fortuna misteriosa"] = {
1214848,
1287282,
},
["Nido vacío"] = {
1214849,
},
["Pilotando una trituradora"] = {
1214854,
},
["Detonar Explosión refrigerante"] = {
1214855,
1214870,
},
["Pintura: neutra"] = {
1214860,
},
["Pintura: rodillo azul"] = {
1214861,
},
["Pintura: Verde goblin"] = {
1214862,
},
["Misil antianticongelante"] = {
1214863,
1214877,
},
["Pintura: rojo al límite"] = {
1214865,
},
["Pintura: amarillo de tarta amarilla"] = {
1214866,
},
["Paquete pirotécnico festivo"] = {
1214872,
1214878,
1214910,
},
["Manifestación violenta"] = {
1214874,
},
["Pasos helados"] = {
1214889,
},
["Biocombustible"] = {
1214892,
1216666,
1216667,
1216668,
1248433,
},
["Traumatismo"] = {
1214893,
1310321,
},
["Gravedad reducida"] = {
1214896,
1246566,
},
["[DNT] Rocket Drill Safety Manual"] = {
1214898,
},
["[DNT] Second Half of Noggenfogger's Journal"] = {
1214899,
},
["[DNT] First Half of Noggenfogger's Journal"] = {
1214912,
},
["<DNT> Cover Spell"] = {
1214914,
},
["Evento repetible - Dúos despiadados - Puntuación - Actual (durante la pelea)"] = {
1214915,
},
["[DNT] Gallywix's Notes"] = {
1214916,
},
["Atracacielos del ocaso"] = {
1214920,
},
["Recoger bote"] = {
1214923,
},
["Aliento de babosa"] = {
1214926,
1216468,
1216469,
},
["[DNT] Skip: 9.0 Campaign"] = {
1214929,
},
["Único en su género"] = {
1214933,
},
["Doble problema"] = {
1214934,
},
["Premio"] = {
1214937,
},
["Maestro destructor 3000"] = {
1214939,
1214941,
1214945,
1215195,
},
["Desgarrador ur'zul"] = {
1214940,
},
["Temblor de dragador"] = {
1214943,
1214952,
},
["Cría de Sinestra"] = {
1214946,
},
["Puñetazo decidido"] = {
1214953,
},
["Barrido decidido"] = {
1214954,
},
["Lluvia Ilícita"] = {
1214961,
1214962,
1214968,
1216938,
},
["[DNT] Boss Check"] = {
1214973,
},
["Quilen melenacobre"] = {
1214974,
},
["[DNT] Engulfing Flames"] = {
1214976,
1214983,
1214999,
},
["Llamas engullidoras"] = {
1214987,
},
["Alimañicida"] = {
1214992,
1214995,
1214997,
1214998,
1215000,
},
["Instrumento"] = {
1215001,
},
["Mapa"] = {
1215003,
1224752,
},
["Cuerno de alta mar"] = {
1215004,
1215008,
},
["Forma de energía destruida"] = {
1215005,
},
["Torreta de rayos"] = {
1215006,
1218299,
},
["Forma de energía destruida - Teletransporte"] = {
1215007,
},
["Activar tratababas"] = {
1215009,
},
["Poción bomba"] = {
1215011,
},
["Pilotar tratababas"] = {
1215012,
},
["Cosmetic - Hold Book"] = {
1215013,
},
["Abandon Cleanup [DNT]"] = {
1215014,
1226989,
1229297,
},
["¿Es este, jefe?"] = {
1215015,
},
["Pulso de energía"] = {
1215017,
1223201,
},
["Aspirar baba"] = {
1215018,
1215019,
1215020,
1223213,
},
["Creación de mota"] = {
1215027,
1243126,
},
["Creación de mota A"] = {
1215028,
},
["Creación de mota B"] = {
1215029,
},
["Creación de mota C"] = {
1215030,
},
["Creación de mota D"] = {
1215031,
},
["Marca asesina"] = {
1215032,
},
["Misiles de mecha larga"] = {
1215033,
1215036,
1215037,
1215056,
1215058,
1215060,
1215062,
},
["Recently Stole Credit"] = {
1215043,
},
["Dead Slime [DNT]"] = {
1215046,
},
["Summon Puddle [DNT]"] = {
1215047,
},
["11.1 Delves - Nerubians01 - V05: TNT Barrel - Bot Ignore + Barrel Health (Hufton)"] = {
1215049,
},
["Activador de emergencia de conexión vital"] = {
1215051,
1215066,
},
["Porrazo de platino"] = {
1215065,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Potenciación desbloqueada"] = {
1215077,
},
["<DNT> Small Selected"] = {
1215079,
},
["Cohete pacifista"] = {
1215080,
1226609,
1226611,
1226612,
1226613,
1226614,
1226616,
1226617,
1226645,
},
["<DNT> Medium Selected"] = {
1215081,
},
["<DNT> Large Selected"] = {
1215083,
},
["Cóctel de Fundisombras"] = {
1215084,
},
["Pacifuego"] = {
1215086,
1215982,
},
["[DNT] Electrified Water"] = {
1215088,
},
["Tácticas evasivas"] = {
1215090,
},
["11.1 Conjunto de clase - DPS a distancia - 2 piezas"] = {
1215097,
},
["[DNT] In Rift Event"] = {
1215098,
},
["Mente imperturbable - Ventormenta"] = {
1215113,
},
["[DNT] Rat Knife"] = {
1215123,
},
["Completion Cleanup [DNT]"] = {
1215126,
1215131,
},
["Poción silenciadora"] = {
1215127,
1215134,
1215135,
1215272,
1215276,
1215287,
},
["Aterrizaje pacifista"] = {
1215129,
},
["Conjunto de clase de mago Fuego 11.1 (2 piezas)"] = {
1215132,
},
["Conjunto de clase de mago de Escarcha 11.1 (2 piezas)"] = {
1215133,
},
["Conjunto de clase de mago Arcano 11.1 (2 piezas)"] = {
1215136,
},
["Mente imperturbable - Orgrimmar"] = {
1215138,
},
["Escupefuego pacificador"] = {
1215139,
},
["Paracaídas dorado"] = {
1215140,
1215144,
1215149,
},
["Bebida derramada"] = {
1215153,
1215154,
1215158,
1215833,
},
["Invisibility [DNT]"] = {
1215162,
},
["Parásito de sangre negra"] = {
1215165,
},
["[DNT] Void Zone - Player Drop - Spawn Initial Spell"] = {
1215169,
},
["Dugg Guardian [DNT]"] = {
1215170,
1215171,
},
["[DNT]Energy Gain"] = {
1215172,
1229345,
},
["Equipment Spot [DNT]"] = {
1215173,
},
["KCtP: Request Delivered [DNT]"] = {
1215175,
},
["Localizador de equipo demasiado seguro"] = {
1215178,
},
["Equipment Ping [DNT]"] = {
1215181,
1215182,
1215183,
1215184,
1215185,
1215186,
},
["Rayo de desintegración"] = {
1215197,
1215226,
1215228,
1215830,
},
["Estrellas de la Lluvia Ilícita"] = {
1215203,
},
["Conversación de escena 0013 JR de tanque de guerra estrellado"] = {
1215207,
},
["Sabotear zona"] = {
1215208,
1215209,
},
["Brújula de expedición"] = {
1215211,
},
["Incensario del priorato"] = {
1215214,
},
["Caja de yesca arathi"] = {
1215215,
},
["Planos de nave"] = {
1215216,
},
["Antorcha de prendelámparas"] = {
1215217,
},
["Esfera fluvial de juramentado de Frey"] = {
1215219,
},
["Astroglobo portátil"] = {
1215220,
},
["[DNT] Cancel Cosmetic Beams"] = {
1215221,
},
["[DNT] Om'nil Aura"] = {
1215223,
},
["Hover Cosmetic"] = {
1215224,
},
["[DNT] Whirlwind Knockback Fall Damage"] = {
1215225,
},
["Repeatable Event - Dastardly Duos - Player - Triggers and No Dur Loss"] = {
1215233,
},
["Quest Push: O'Thanagor [DNT]"] = {
1215234,
},
["Fingir muerte permanente (sin animación, aturdir, imposible de rastrear)"] = {
1215236,
1217923,
},
["Nova azul - Transmitiendo"] = {
1215237,
},
["Palo de golf favorito de papá"] = {
1215238,
1215321,
},
["Divinidad"] = {
1215241,
1216314,
},
["WQ - Complex 03 - Throw Mail at Mailbox [DNT]"] = {
1215243,
},
["Santidad eterna"] = {
1215245,
},
["[DNT] Oculeth Hungers"] = {
1215246,
},
["Indumentaria: Vestimentas de la Arboleda Retorcida"] = {
1215252,
},
["Indumentaria: Placa de batalla de zelote Crepuscular"] = {
1215261,
},
["Indumentaria: Guisa de cazador Crepuscular"] = {
1215262,
},
["Indumentaria: Atavío de acólito Crepuscular"] = {
1215263,
},
["Luz de dispersión"] = {
1215265,
1215266,
},
["Aparición de forma de energía - Teletransporte"] = {
1215269,
},
["Blindaje desechado"] = {
1215274,
},
["Celeridad sagrada"] = {
1215275,
},
["Escudo cómicamente grande"] = {
1215277,
1215331,
},
["Evento repetible - Dúos despiadados - Abrir puerta"] = {
1215280,
},
["Evento repetible - Dúos despiadados - Cerrar puerta"] = {
1215282,
},
["Interrupting Potion Visual (DNT)"] = {
1215283,
},
["Apéndice de N'Zoth"] = {
1215284,
1215285,
},
["Localizar equipo demasiado seguro"] = {
1215286,
},
["[DNT] Event Kill Count Increaser"] = {
1215290,
},
["[DNT] Event Kill Count Tracker Aura"] = {
1215291,
},
["Prototipo de bote de heroísmo"] = {
1215305,
1215320,
},
["Indumentaria: Vestimentas de sacerdote de Karabor"] = {
1215307,
},
["Indumentaria: Atavío de artificiero de Shattrath"] = {
1215310,
},
["Indumentaria: Equipo de caza de acecharriscos de Gorgrond"] = {
1215311,
},
["Location Credit [DNT]"] = {
1215312,
},
["Indumentaria: Placas guardianas de anacoreta Sombraluna"] = {
1215314,
},
["Mecaamiga Maya"] = {
1215317,
},
["Evento repetible - Dúos despiadados - Cachivache de tiempo restante"] = {
1215318,
},
["Conjunto de clase de sacerdote Sagrado 11.1 (2 piezas)"] = {
1215319,
},
["[DNT] Summon Lieutenant"] = {
1215322,
},
["TEST invisible (Hufton)"] = {
1215323,
},
["[DNT] Summon Local Boss"] = {
1215324,
},
["Energía enturbiada"] = {
1215325,
},
["Alerta de escudo versión 0.76"] = {
1215327,
1215328,
1215332,
1215334,
},
["[DNT] Stabilizing Beam"] = {
1215330,
},
["<DNT> Unlock Hotrod"] = {
1215333,
},
["Papá estaría muy orgulloso"] = {
1215336,
},
["Cacharro bomba"] = {
1215337,
},
["Indumentaria: Guisa de acechainvasiones"] = {
1215340,
},
["Indumentaria: Equipamiento de ensalmador de batalla de la Costa Abrupta"] = {
1215342,
},
["Indumentaria: Vestimenta de cazador de dracos"] = {
1215343,
},
["Indumentaria: Equipo de batalla de guerrero Drekirjar"] = {
1215344,
},
["¡Seguro!"] = {
1215349,
1215354,
1215503,
1215515,
1215518,
1215534,
1215535,
1215539,
1215540,
1215544,
1215545,
1215550,
1215553,
1217013,
},
["Desbordamiento caótico"] = {
1215350,
},
["Regoblinizador atómico"] = {
1215362,
},
["Regoblinizado atómicamente"] = {
1215363,
},
["Presentar latas frías"] = {
1215364,
},
["Entusiasta de la Kaja'Cola"] = {
1215373,
},
["Giracardo"] = {
1215381,
},
["Reserva especial Toquesol"] = {
1215386,
1219516,
1219517,
1219518,
1223585,
},
["Cliente impaciente"] = {
1215398,
},
["Misil de bebida"] = {
1215399,
},
["Mecapisotón"] = {
1215401,
1215403,
},
["Indumentaria: Atavío de terráneo despertado"] = {
1215407,
},
["Indumentaria: Atavío de terráneo vinculado a la piedra"] = {
1215408,
},
["Descarga de pegote"] = {
1215414,
},
["Fango pegajoso"] = {
1215415,
1216729,
},
["[DNT]Sleep Aura"] = {
1215416,
},
["Cuerda de zepelín"] = {
1215419,
},
["Chasis de archivista"] = {
1215422,
},
["Farol de maquinista"] = {
1215458,
},
["Gema relumbrante"] = {
1215459,
},
["Cajón de suministros despertados"] = {
1215461,
},
["Banco de datos de archivista"] = {
1215462,
},
["[DNT] Phase Crystal"] = {
1215466,
},
["[DNT] Phase Diving Summon"] = {
1215469,
1217497,
},
["Fragmento de cámara relumbrante"] = {
1215470,
1216785,
},
["[DNT] Summon Missile"] = {
1215471,
1254549,
},
["Brisas veloces"] = {
1215478,
},
["[DNT] Summon Reinforcements"] = {
1215479,
},
["<DNT> Highlight Mount Aura"] = {
1215480,
},
["<DNT> Driving"] = {
1215483,
},
["Golpe vorpal"] = {
1215487,
},
["<DNT> Point to DRIVE"] = {
1215489,
},
["<DNT> Area Trigger Indicator"] = {
1215493,
1219618,
1219632,
1219652,
},
["Conjunto de clase de sacerdote Disciplina 11.1 (2 piezas)"] = {
1215500,
},
["Conjunto de clase de druida Restauración 11.1 (2 piezas)"] = {
1215502,
},
["Avisar a secuaces"] = {
1215521,
1215522,
1215523,
1216434,
1216437,
1216438,
1217661,
1230645,
1230651,
},
["<DNT> Cancel Aura"] = {
1215525,
},
["[DNT]Croney Leap"] = {
1215526,
1215528,
1215570,
},
["<DNT> Drifting"] = {
1215527,
},
["Conjunto de clase de paladín Sagrado 11.1 (2 piezas)"] = {
1215533,
},
["Conjunto de clase de chamán Restauración 11.1 (2 piezas)"] = {
1215538,
},
["Conjunto de clase de monje Tejedor de niebla 11.1 (2 piezas)"] = {
1215543,
},
["Metedura de pata"] = {
1215547,
1216508,
1216509,
1216511,
1216513,
},
["Conjunto de clase de evocador Preservación 11.1 (2 piezas)"] = {
1215549,
},
["<DNT> Disable Jobs"] = {
1215552,
},
["Furia desarmada"] = {
1215560,
},
["Fuegos artificiales a punto de explotar"] = {
1215564,
},
["<DNT> Detect Turbo"] = {
1215565,
},
["¡Corta el cable!"] = {
1215566,
},
["<DNT> Not On Job"] = {
1215571,
},
["Respiraderos de maná"] = {
1215572,
1215573,
},
["<DNT> Highlight Boost Small"] = {
1215575,
},
["Regalo explosivo"] = {
1215577,
1215584,
1215618,
},
["<DNT> Highlight Boost"] = {
1215579,
},
["<DNT> Highlight Boost Medium"] = {
1215582,
},
["<DNT> Highlight Boost Large"] = {
1215583,
},
["Cableado defectuoso"] = {
1215591,
1215595,
},
["[DNT]Arena Boss Energy"] = {
1215593,
},
["[DNT]Arena Boss Energy (Rage)"] = {
1215596,
},
["Ciclo de depredación"] = {
1215601,
},
["Fuegos artificiales detonando"] = {
1215603,
1215604,
},
["<DNT> Lock Mount"] = {
1215606,
},
["Conjunto de clase de monje Tejedor de niebla 11.1 (4 piezas)"] = {
1215609,
},
["Conjunto de clase de evocador Preservación 11.1 (4 piezas)"] = {
1215610,
},
["Conjunto de clase de chamán Restauración 11.1 (4 piezas)"] = {
1215611,
},
["Pensando"] = {
1215612,
},
["Conjunto de clase de paladín Sagrado 11.1 (4 piezas)"] = {
1215613,
},
["Listo para pedir"] = {
1215614,
},
["Conjunto de clase de druida Restauración 11.1 (4 piezas)"] = {
1215619,
},
["Conjunto de clase de sacerdote Disciplina 11.1 (4 piezas)"] = {
1215621,
1217031,
},
["Conjunto de clase de sacerdote Sagrado 11.1 (4 piezas)"] = {
1215623,
},
["Conjunto de clase de mago Arcano 11.1 (4 piezas)"] = {
1215624,
},
["Conjunto de clase de mago de Escarcha 11.1 (4 piezas)"] = {
1215629,
},
["Conjunto de clase de mago Fuego 11.1 (4 piezas)"] = {
1215632,
},
["Conjunto de clase de cazador Puntería 11.1 (2 piezas)"] = {
1215633,
},
["Conjunto de clase de cazador Bestias 11.1 (2 piezas)"] = {
1215634,
},
["Hobgoblin Paint Bucket Hold [DNT]"] = {
1215640,
1215648,
},
["¡Puerta!"] = {
1215641,
1215642,
1215643,
1216670,
1216672,
1216673,
1221367,
1221368,
1221369,
},
["Conjunto de clase de cazador Bestias 11.1 (4 piezas)"] = {
1215644,
},
["Conjunto de clase de cazador Puntería 11.1 (4 piezas)"] = {
1215645,
},
["Tomar comanda"] = {
1215646,
},
["Repeatable Event - Dastardly Duos - Powerup - Time Bomb (UNUSED)"] = {
1215649,
},
["Conjunto de clase de chamán Elemental 11.1 (2 piezas)"] = {
1215675,
},
["Conjunto de clase de chamán Elemental 11.1 (4 piezas)"] = {
1215676,
},
["Bomba de fango"] = {
1215677,
1215684,
1215686,
},
["Conjunto de clase de brujo Aflicción 11.1 (2 piezas)"] = {
1215678,
},
["Conjunto de clase de brujo Demonología 11.1 (2 piezas)"] = {
1215679,
},
["Conjunto de clase de brujo Destrucción 11.1 (2 piezas)"] = {
1215680,
},
["Conjunto de clase de brujo Destrucción 11.1 (4 piezas)"] = {
1215681,
},
["Conjunto de clase de brujo Demonología 11.1 (4 piezas)"] = {
1215682,
},
["Conjunto de clase de brujo Aflicción 11.1 (4 piezas)"] = {
1215683,
},
["Conjunto de clase de evocador Devastación 11.1 (2 piezas)"] = {
1215687,
},
["Conjunto de clase de evocador Aumento 11.1 (2 piezas)"] = {
1215689,
},
["Apuntado de precisión"] = {
1215690,
},
["Conjunto de clase de evocador Aumento 11.1 (4 piezas)"] = {
1215691,
},
["Conjunto de clase de evocador Devastación 11.1 (4 piezas)"] = {
1215692,
},
["Conjunto de clase de druida Equilibrio 11.1 (2 piezas)"] = {
1215695,
},
["Conjunto de clase de druida Equilibrio 11.1 (4 piezas)"] = {
1215698,
},
["Conjunto de clase de sacerdote Sombra 11.1 (2 piezas)"] = {
1215702,
},
["Conjunto de clase de sacerdote Sombra 11.1 (4 piezas)"] = {
1215703,
},
["Oscuridad palpitante"] = {
1215705,
1215706,
1223211,
1223212,
},
["Conjunto de clase de paladín Reprensión 11.1 (2 piezas)"] = {
1215707,
},
["Conjunto de clase de paladín Reprensión 11.1 (4 piezas)"] = {
1215709,
},
["Conjunto de clase de chamán Mejora 11.1 (2 piezas)"] = {
1215710,
},
["Conjunto de clase de chamán Mejora 11.1 (4 piezas)"] = {
1215712,
},
["Conjunto de clase de guerrero Armas 11.1 (2 piezas)"] = {
1215713,
},
["Conjunto de clase de guerrero Furia 11.1 (2 piezas)"] = {
1215714,
},
["Conjunto de clase de guerrero Furia 11.1 (4 piezas)"] = {
1215715,
},
["Conjunto de clase de guerrero Armas 11.1 (4 piezas)"] = {
1215716,
},
["Conjunto de clase de monje Viajero del viento 11.1 (2 piezas)"] = {
1215717,
},
["Conjunto de clase de monje Viajero del viento 11.1 (4 piezas)"] = {
1215718,
},
["Conjunto de clase de pícaro Asesinato 11.1 (2 piezas)"] = {
1215719,
},
["Conjunto de clase de pícaro Forajido 11.1 (2 piezas)"] = {
1215720,
},
["Conjunto de clase de pícaro Sutileza 11.1 (2 piezas)"] = {
1215721,
},
["Conjunto de clase de pícaro Sutileza 11.1 (4 piezas)"] = {
1215722,
},
["Conjunto de clase de pícaro Asesinato 11.1 (4 piezas)"] = {
1215724,
},
["Conjunto de clase de pícaro Forajido 11.1 (4 piezas)"] = {
1215725,
},
["Conjunto de clase de caballero de la Muerte Profano 11.1 (2 piezas)"] = {
1215726,
},
["Conjunto de clase de caballero de la Muerte Escarcha 11.1 (2 piezas)"] = {
1215727,
},
["Conjunto de clase de caballero de la Muerte Profano 11.1 (4 piezas)"] = {
1215728,
},
["Conjunto de clase de caballero de la Muerte Escarcha 11.1 (4 piezas)"] = {
1215729,
1222722,
},
["Conjunto de clase de cazador Supervivencia 11.1 (2 piezas)"] = {
1215730,
},
["Conjunto de clase de cazador de demonios Devastación 11.1 (2 piezas)"] = {
1215731,
},
["Sacrificio necesario"] = {
1215732,
1217055,
},
["Conjunto de clase de druida Feral 11.1 (2 piezas)"] = {
1215734,
},
["Conjunto de clase de druida Feral 11.1 (4 piezas)"] = {
1215735,
},
["[DNT]Arena Boss Tracking Aura"] = {
1215746,
},
["Última voluntad"] = {
1215747,
1215748,
},
["[DNT]Generic Power Override Energy -> Mana"] = {
1215749,
},
["[DNT]Generic Power Override Energy -> Rage"] = {
1215750,
},
["[DNT] Curious Cloud - Area Trigger Impact"] = {
1215751,
},
["[DNT] Cosmetic Arcane Beam"] = {
1215754,
1247278,
},
["Lanamusgo saciado"] = {
1215759,
},
["[DNT] grant item: Harvested Energy"] = {
1215767,
},
["Impacto globomagnético"] = {
1215768,
},
["[DNT] Run Away"] = {
1215769,
1215771,
1215802,
1215876,
1253876,
1257660,
},
["Llevando baterías"] = {
1215775,
},
["Crepitación arcana"] = {
1215784,
},
["Renovación goblin"] = {
1215789,
},
["Evento repetible - Dúos despiadados - Aura de pirotecnia"] = {
1215794,
},
["Cohete intensamente atronador"] = {
1215806,
1215809,
},
["Héroe del pueblo"] = {
1215815,
1215821,
},
["Evento repetible - Dúos despiadados - Cámara"] = {
1215827,
},
["Entidad oscura"] = {
1215831,
1219590,
},
["Holding Plate [DNT]"] = {
1215832,
},
["[NOT USED] Push Loot: Welcome Bundle Drop"] = {
1215843,
},
["Obtener energía cosechada"] = {
1215854,
},
["Oleada errática"] = {
1215855,
1237099,
1257103,
},
["Turn Guardian into NPC [DNT]"] = {
1215856,
1269447,
},
["Megamagnetización"] = {
1215858,
1216503,
1216504,
},
["Machaque de piñones"] = {
1215870,
},
["Repeatable Event - Dastardly Duos - Camera Bunny - Approach Me"] = {
1215873,
},
["Gritándole al suelo"] = {
1215875,
},
["Corte cristalino"] = {
1215877,
},
["Evento repetible - Dúos despiadados - Animatrónico"] = {
1215882,
},
["Floti"] = {
1215883,
1222909,
1298521,
},
["Evento repetible - Dúos despiadados - Animatrónico - Corriente de Vapor"] = {
1215886,
},
["Láser de la muet-te de bolsillo"] = {
1215887,
1215917,
1216251,
},
["Random Arcane Beam Visual"] = {
1215891,
},
["<DNT> Unlock Car Parts"] = {
1215892,
},
["Entropía de la Devoración"] = {
1215893,
1215896,
1215897,
1269629,
1269642,
1269647,
1284558,
},
["<DNT> Unlock Parts"] = {
1215894,
},
["Imbuir de energía cosechada"] = {
1215900,
},
["Impacto tormentoso"] = {
1215903,
},
["Cañón de matanza"] = {
1215905,
1215907,
1215909,
},
["Vulnerabilidad de entropía de la Devoración"] = {
1215911,
},
["Evento repetible - Dúos despiadados - Animatrónico - Crear engranaje"] = {
1215913,
},
["Evento repetible - Dúos despiadados - Animatrónico - Engranaje suelto"] = {
1215914,
},
["Bomba de la nada"] = {
1215922,
1215929,
1215932,
1215937,
1215941,
1215949,
1243600,
1243619,
1244594,
},
["<DNT> Create Trait Config"] = {
1215936,
},
["Cortando filete"] = {
1215955,
},
["Garra temblorosa"] = {
1215957,
},
["Cortando el queso"] = {
1215968,
},
["Queso"] = {
1215974,
},
["Conjunto de clase de druida Guardián 11.1 (2 piezas)"] = {
1215986,
},
["Conjunto de clase de paladín Protección 11.1 (2 piezas)"] = {
1215987,
},
["Conjunto de clase de druida Guardián 11.1 (4 piezas)"] = {
1215988,
},
["Conjunto de clase de paladín Protección 11.1 (4 piezas)"] = {
1215989,
},
["Conjunto de clase de cazador de demonios Venganza 11.1 (2 piezas)"] = {
1215990,
},
["Conjunto de clase de cazador de demonios Venganza 11.1 (4 piezas)"] = {
1215991,
},
["Conjunto de clase de caballero de la Muerte Sangre 11.1 (2 piezas)"] = {
1215992,
},
["Conjunto de clase de caballero de la Muerte Sangre 11.1 (4 piezas)"] = {
1215993,
},
["Conjunto de clase de guerrero Protección 11.1 (2 piezas)"] = {
1215994,
},
["Conjunto de clase de guerrero Protección 11.1 (4 piezas)"] = {
1215995,
},
["Conjunto de clase de monje Maestro cervecero 11.1 (2 piezas)"] = {
1215996,
},
["Conjunto de clase de monje Maestro cervecero 11.1 (4 piezas)"] = {
1215997,
},
["Misil de actuación"] = {
1215998,
1224307,
},
["¡Actuación!"] = {
1216001,
},
["[DNT] Summon Warp Stalker"] = {
1216037,
},
["[DNT]Arcane Beam to Broom"] = {
1216041,
},
["Salto de borrasca"] = {
1216042,
1283371,
},
["[DNT] Soup Spoon Dummy Bunny"] = {
1216045,
},
["[DNT]Arcane Beam to Spoon"] = {
1216046,
},
["Goblin Hold Robot Toy and Talk [DNT]"] = {
1216052,
},
["Explosión de entropía"] = {
1216055,
1271065,
1271066,
},
["Ve'nari ve fragmento de alma"] = {
1216057,
},
["(DNT) General Credit"] = {
1216058,
},
["Tormenta plumífera"] = {
1216059,
1216063,
1216087,
},
["Evento repetible - Dúos despiadados - Puntuación - Tras pelea"] = {
1216060,
},
["{DNT] Void Decal 01"] = {
1216061,
},
["Conjunto de clase de cazador Supervivencia 11.1 (4 piezas)"] = {
1216064,
},
["(DNT) Override - Deploy Bot 01"] = {
1216072,
},
["Zona de derrame"] = {
1216073,
1216074,
1216077,
},
["Con náuseas"] = {
1216076,
1223590,
1223594,
},
["Misil de comida"] = {
1216078,
1219115,
},
["(DNT) Override - Deploy Bot 02"] = {
1216079,
},
["(DNT) Override - Deploy Bot 03"] = {
1216081,
},
["(DNT) Override - Deploy Bot 04"] = {
1216082,
},
["(DNT) Override - Deploy Bot 05"] = {
1216084,
},
["(DNT) Override - Deploy Bot 06"] = {
1216085,
},
["[DNT] Light Beam"] = {
1216086,
},
["Limpia realizada"] = {
1216088,
},
["Seahorn Knockback Area [DNT]"] = {
1216090,
},
["Hacer cola para el Rey Cromado"] = {
1216094,
},
["Volver desde el Rey Cromado"] = {
1216095,
},
["Adornos de la mariposa perlescente"] = {
1216097,
},
["Sombrero de fuegos artificiales"] = {
1216099,
1216102,
},
["Hobgoblin Incense hold [DNT]"] = {
1216100,
},
["Evento repetible - Dúos despiadados - Foco"] = {
1216101,
},
["WQ - Complex 04 - Uncollected Mana - Kill Credit to Player Only [DNT]"] = {
1216107,
},
["[DNT] Researcher Working"] = {
1216109,
},
["Bombilla muy brillante"] = {
1216112,
},
["Fuente pulverizadora"] = {
1216116,
},
["Skiffrider Missile Aura [DNT]"] = {
1216120,
},
["Grito incorpóreo"] = {
1216124,
1216126,
1226783,
},
["Rajarmaduras"] = {
1216132,
},
["Recortar armadura"] = {
1216133,
},
["[UNUSED]Mana Collection"] = {
1216134,
},
["Soltar bomba fétida"] = {
1216136,
},
["Furia ambivalente"] = {
1216142,
1216143,
},
["Tromba de Punto Sombrío"] = {
1216145,
1216146,
},
["Idea especialmente brillante"] = {
1216147,
},
["Adornos de la mariposa primaveral"] = {
1216148,
},
["WQ - Complex 04 - Barrage Mana Forge 02a - Required Aura from Area Trigger [DNT]"] = {
1216149,
},
["Adornos de la monarca de sangre"] = {
1216150,
},
["Adornos de la mariposa de medianoche"] = {
1216152,
},
["Mente imperturbable"] = {
1216153,
},
["Mejunje impotente"] = {
1216158,
},
["Buena hidratación"] = {
1216159,
},
["Goblin hold Scroll [DNT]"] = {
1216160,
},
["Init"] = {
1216161,
},
["Colocar detonador detonado"] = {
1216162,
},
["[DNT] Void Lightning Pool"] = {
1216163,
},
["Detonador detonado"] = {
1216166,
},
["Fuerza impresionante"] = {
1216167,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216168,
},
["Mandíbulas envenenadas"] = {
1216170,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216171,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216173,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny D [DNT]"] = {
1216174,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny E [DNT]"] = {
1216175,
},
["[DNT]Brann Hat"] = {
1216181,
},
["¡Racha ganadora!"] = {
1216182,
1216552,
1216561,
1216813,
1216828,
1216859,
1216874,
1217003,
1217011,
1217078,
1217236,
1217897,
1218143,
1218439,
1218616,
1220706,
1224560,
},
["Dados resistentes"] = {
1216185,
},
["Lanzar dados"] = {
1216191,
1216196,
1216197,
1216198,
1216199,
1216200,
},
["Incrementando"] = {
1216195,
1246103,
1309596,
1309597,
},
["Vacío rezumante"] = {
1216203,
1219494,
1219567,
1225550,
1225551,
1225562,
1231754,
1231755,
1259239,
1268840,
},
["WQ - Complex 04 - Barrage Mana Forge 03  - Dummy to Mana Forge Bunny [DNT]"] = {
1216205,
},
["Hobgoblin Crystal Bucket Hold (Top Only) [DNT]"] = {
1216206,
},
["Eco de N'Zoth"] = {
1216207,
1216213,
1216214,
1216215,
1216217,
1216218,
1216219,
1216221,
1216222,
1216223,
1216224,
1216225,
1216226,
},
["Alijo dorado"] = {
1216211,
1221100,
},
["Desafortunado"] = {
1216216,
},
["[DNT]Generic Power Bar Color - Light Blue/Storm"] = {
1216220,
},
["[DNT]Generic Full Energy (45 sec)"] = {
1216227,
},
["Hobgoblin Crate02 Hold (Top Only) [DNT]"] = {
1216228,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216232,
},
["Escudo devastador"] = {
1216233,
},
["Artefactos desvalijados"] = {
1216235,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216237,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216238,
},
["Fragmentos destrozados"] = {
1216239,
1224342,
1224343,
1224375,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny D [DNT]"] = {
1216240,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny E [DNT]"] = {
1216241,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny A [DNT]"] = {
1216243,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny B [DNT]"] = {
1216245,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny C [DNT]"] = {
1216246,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny D [DNT]"] = {
1216247,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny E [DNT]"] = {
1216248,
},
["[DNT] Wastelander Smoke"] = {
1216249,
},
["[DNT] Nikki Despawn Timer"] = {
1216255,
},
["Rat Vial in Mouth [DNT]"] = {
1216257,
},
["Debug - Trait Test 1"] = {
1216268,
},
["Debug - Trait Test 2"] = {
1216270,
},
["Debug - Trait Test 3"] = {
1216271,
},
["Goblin KajaCola Hold, Sit medium [DNT]"] = {
1216281,
},
["Flamenco flotante de distracción"] = {
1216285,
},
["Fortuna de ladrón"] = {
1216289,
},
["[DNT] Leave Area"] = {
1216295,
},
["Ratero"] = {
1216300,
},
["Munición de megacúmulo"] = {
1216302,
1216306,
1216307,
1216310,
1216312,
1216313,
1216315,
},
["[DNT] Ping Goblin"] = {
1216304,
},
["Periodo de prueba de Aguasnegras"] = {
1216305,
},
["Guja carmesí"] = {
1216318,
1216502,
1216558,
1216918,
1229472,
1287453,
},
["Tentempié de chatarra"] = {
1216334,
},
["Torreta de alquitrán"] = {
1216339,
1216344,
1216562,
},
["[DNT] Broker Hold Drink"] = {
1216392,
},
["Un toque luminoso"] = {
1216393,
1216394,
},
["Libro vergonzoso"] = {
1216398,
},
["Score Bonus Area Trigger"] = {
1216403,
},
["Bonus de puntuación"] = {
1216405,
},
["[UNUSED] Prototype Volunteer"] = {
1216407,
1216408,
1216409,
1216410,
},
["Implementación de productos"] = {
1216411,
},
["Riding Pool Floaties + Drinking [DNT]"] = {
1216412,
},
["Haz llameante"] = {
1216414,
1216415,
},
["Dragón nimbo combado de sha"] = {
1216422,
},
["Swimming + Cheering [DNT]"] = {
1216423,
},
["Novela romántica tórrida sin publicar"] = {
1216424,
1216427,
},
["Swimming + Shouting [DNT]"] = {
1216426,
},
["¡Tórridos destripes románticos!"] = {
1216428,
1216429,
},
["Tigre de montar combado de sha"] = {
1216430,
},
["Juego de té combado de sha"] = {
1216435,
},
["Cauce de poder"] = {
1216457,
},
["Ansia de sangre efímera"] = {
1216459,
},
["Corte preciso"] = {
1216462,
},
["Lacerado"] = {
1216467,
},
["[DNT] Torch - In Combat"] = {
1216477,
},
["Holding Takeout Box [DNT]"] = {
1216478,
},
["Matriz de electrocución"] = {
1216491,
1216495,
1216524,
1217508,
1217766,
1217791,
1217793,
},
["Baba de babosa"] = {
1216493,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Laugh and Beg (Hufton)"] = {
1216496,
},
["¡A pagar!"] = {
1216498,
1219264,
},
["Campo de bombas"] = {
1216505,
1216515,
1216516,
1216619,
},
["Aplicar refuerzo para armadura cargado"] = {
1216517,
1216518,
1216519,
},
["Refuerzo para armadura cargado"] = {
1216520,
},
["[DNT] Cosmetic Hat"] = {
1216530,
},
["Halcón de fuego real llameante"] = {
1216542,
},
["Emblem Acquired [DNT]"] = {
1216543,
},
["<DNT> Summon Sand Elemental"] = {
1216545,
},
["<DNT> Summon Random (LQM)"] = {
1216546,
},
["<DNT> Summon Treasure"] = {
1216551,
1251912,
1260327,
},
["[DNT] KC: Larger Interact"] = {
1216553,
},
["[DNT] KC: Small Interact"] = {
1216554,
},
["Devuélvesela"] = {
1216556,
},
["Desplazamiento espacial"] = {
1216559,
},
["Crecimiento de prelanzamiento"] = {
1216560,
},
["Dicha"] = {
1216564,
},
["Doble o nada"] = {
1216565,
1216569,
},
["Restablecimiento de Sed de sangre"] = {
1216567,
},
["Restablecimiento de Arremetida enfurecida"] = {
1216568,
},
["Misiles viles"] = {
1216570,
1216571,
},
["Bomba voyage"] = {
1216574,
1216577,
1216870,
1218558,
},
["Gorilla Fan Cosmetic"] = {
1216575,
},
["[DNT]Generic Full Energy (35 sec)"] = {
1216588,
},
["Arboleda sagrada"] = {
1216591,
},
["Cólera de Kezan"] = {
1216593,
},
["Vigor de Kezan"] = {
1216594,
},
["Pasta gansa"] = {
1216601,
},
["Toxina colmillorrata"] = {
1216603,
1216604,
1216605,
1216606,
},
["Conditional AnimKit - Surrender [DNT]"] = {
1216616,
},
["Cloak Rank [DNT]"] = {
1216620,
1216622,
},
["Unidad de eliminación de chivatos"] = {
1216623,
1216688,
1216690,
1219401,
},
["Bebida energética sospechosa"] = {
1216625,
1216650,
},
["Acuario de El Gallagio"] = {
1216628,
1216629,
},
["Descontaminar"] = {
1216631,
},
["Juego de cofres"] = {
1216632,
},
["Pescatix"] = {
1216634,
1219402,
},
["Cerca de los peces"] = {
1216635,
1216700,
},
["<DNT> Arrow Renderer"] = {
1216636,
},
["Remolino de crúor"] = {
1216637,
1216643,
1270805,
},
["Lanza de Shahata"] = {
1216644,
1216645,
},
["Montar campamento"] = {
1216648,
1217504,
1217505,
1217506,
1278769,
},
["Sustancias contaminantes excesivas"] = {
1216652,
1216656,
1216662,
},
["Desvelar intrusos"] = {
1216654,
1216659,
},
["Colocar cajones"] = {
1216664,
},
["Silence Potion (DNT)"] = {
1216665,
},
["Oro en mano"] = {
1216671,
},
["Haz del Vacío gigante"] = {
1216674,
1216679,
},
["Llamas llameantes"] = {
1216687,
},
["Trigger Line [DNT]"] = {
1216689,
},
["Expulsado"] = {
1216693,
},
["[DNT] Summon Windhunter"] = {
1216695,
1218204,
1221434,
},
["Portal: ¿Gala de los regalos?..."] = {
1216696,
1216697,
},
["Evento repetible - Dúos despiadados - Teletransporte de Glubtok (50% de salud)"] = {
1216704,
},
["Heroism Cannister (DNT)"] = {
1216711,
},
["Voltio abisal"] = {
1216712,
1216770,
1216772,
1216773,
1216774,
},
["Ping Ray (DNT)"] = {
1216713,
},
["[DNT] Party Zone Visual - White"] = {
1216715,
},
["Alerta de escudo"] = {
1216717,
},
["Atravesar la falla"] = {
1216723,
},
["Bote de petróleo"] = {
1216731,
1216738,
1216739,
1216740,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["Sorpresa de la caja de botín de Landro"] = {
1216746,
},
["Reloj quemador"] = {
1216749,
},
["[DNT] Ping Locus"] = {
1216751,
},
["Canalizar: Leer pergamino"] = {
1216754,
},
["Reloj quemador grande"] = {
1216761,
1238804,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Gafas de zambullebabas"] = {
1216771,
1218483,
},
["[DNT] Devouring Host - Void Terror Cosmetic"] = {
1216777,
},
["Una nueva mano de pintura"] = {
1216778,
1216779,
1216780,
1216781,
1216782,
},
["Carga frontal"] = {
1216784,
1216790,
1216791,
1216792,
1216793,
},
["Senda del disyuntor"] = {
1216786,
},
["Llevando petróleo"] = {
1216788,
},
["Aura púrpura"] = {
1216799,
},
["¡Aura!"] = {
1216800,
},
["Llevando carga"] = {
1216801,
1223422,
1223430,
},
["Generador de polarización"] = {
1216802,
1216887,
1216893,
1217355,
1217357,
1217358,
},
["Llevando un portapapeles"] = {
1216803,
},
["Ahí está la puerta"] = {
1216806,
},
["[DNT] Battery Positive Charge Cosmetics"] = {
1216808,
},
["Embate de gigacohete"] = {
1216812,
},
["[DNT] Battery Negative Charge Cosmetics"] = {
1216814,
},
["Púlsar del Vacío"] = {
1216815,
1216821,
1216853,
1216858,
1216943,
},
["Descarga fúngica"] = {
1216819,
1270461,
1300609,
},
["Contorsionar sangre"] = {
1216826,
1216833,
},
["Aura de correa del depósito"] = {
1216829,
},
["[DNT] Vexie Jump Charge"] = {
1216830,
1216835,
},
["Muerte ácida"] = {
1216831,
1216834,
1216838,
1216842,
1216843,
},
["¡A por todas!"] = {
1216837,
1216841,
},
["Sujetando una llave"] = {
1216846,
},
["Dardo marcador"] = {
1216851,
},
["Ira torpe"] = {
1216852,
},
["Llamas reforzadoras"] = {
1216860,
1266253,
},
["Maintain Summon - Narathe [DNT]"] = {
1216861,
1216862,
},
["Bomba de ánimos"] = {
1216867,
},
["Canalizar: Leer libro"] = {
1216868,
},
["Canalizar: Invocar roca del Vacío"] = {
1216869,
},
["Máscara ignota de las multitudes"] = {
1216877,
1216878,
1216880,
},
["Fortuna inesperada"] = {
1216879,
},
["[DNT] PvP Override"] = {
1216883,
},
["Kaja'Cola megalight"] = {
1216884,
},
["Deaths (DNT)"] = {
1216886,
},
["\"Remodelando\""] = {
1216894,
},
["Control del Sueño - Rastreador de recomienzo"] = {
1216895,
},
["WQ - Complex 05 - Summon Assistant Engineer Om'vek [DNT]"] = {
1216897,
},
["Descanso diario: Fuente férrea"] = {
1216902,
},
["[DNT] 11.2 K'aresh - Cosmetic - Broker - Carry 11ET_Ethereal_Storage_Crate01_Open"] = {
1216904,
},
["WQ - Complex 05 - Throw Random Tool [DNT]"] = {
1216908,
},
["Posipolarización"] = {
1216911,
1221001,
1223141,
},
["[DNT]Skardyn Spawn Cosmetic"] = {
1216912,
},
["Estancamiento llameante"] = {
1216913,
},
["Más pasta gansa"] = {
1216914,
},
["[DNT]Voidstone Cosmetic Spawn"] = {
1216915,
},
["Residuo de aceite siniestro"] = {
1216916,
1216921,
1216922,
},
["salud"] = {
1216920,
},
["Gigaimpulso"] = {
1216923,
},
["Conversation Aura: Talk/Point/Question/Showoff(SHADOW) [DNT]"] = {
1216924,
},
["Showoff(Shadow)>Applaud [DNT]"] = {
1216925,
},
["Restablecer especialización de herrería de Khaz Algar"] = {
1216927,
},
["Dispersión de esporas"] = {
1216929,
1216930,
1216959,
1216963,
1216974,
1258937,
1258938,
1258940,
},
["Add Decor 496 To Storage"] = {
1216931,
},
["Negapolarización"] = {
1216934,
1221002,
1223144,
},
["WQ - Complex 05 - Quest Item Loot Proc Aura [DNT]"] = {
1216935,
},
["Gran entrada del Pez Hondo"] = {
1216937,
},
["Ráfaga fractal"] = {
1216941,
},
["Llama vil abrasadora"] = {
1216945,
1287627,
},
["Llamar a la acción"] = {
1216948,
1217093,
},
["Llamas inmundas"] = {
1216950,
},
["Colocando cristal"] = {
1216952,
},
["Orbes del Vacío"] = {
1216964,
},
["Explosión polarizadora"] = {
1216965,
1216989,
},
["Lanzamiento de las Sombras"] = {
1216967,
1243942,
},
["[DNT] Amp Interact Toggle"] = {
1216969,
},
["¡Vuelta al trabajo!"] = {
1216970,
},
["Dormir (zetas más grandes)"] = {
1216972,
1224672,
},
["DNT - Edge Glow Visual"] = {
1216975,
},
["Vataje (versión de basura)"] = {
1216977,
},
["Mordedora perforadora"] = {
1216985,
1271749,
},
["Dañado recientemente por Ventisca"] = {
1216988,
},
["[DNT]Energize Earth"] = {
1216990,
},
["Revelar lo oculto"] = {
1216991,
1216994,
1216995,
},
["Channel: Shadow Hands + Party Face and Kneel [DNT]"] = {
1216992,
},
["Acometida feroz"] = {
1216996,
1217004,
1217010,
1217014,
1217021,
1253775,
1265305,
1265306,
1265308,
},
["Fragmento de alma de K'aresh"] = {
1216999,
},
["0.x.x - Quest - Template - Item Loot Proc Aura (Copy Me) [DNT]"] = {
1217002,
},
["Channel: Shadow Hands + Party Face and Channel Omni [DNT]"] = {
1217008,
},
["Restablecer especialización de alquimia de Khaz Algar"] = {
1217009,
},
["Trato de Xal'atath: Púlsar"] = {
1217015,
1217019,
1272894,
},
["Restablecer especialización de encantamiento de Khaz Algar"] = {
1217020,
},
["Restablecer especialización de ingeniería de Khaz Algar"] = {
1217022,
},
["Restablecer especialización de herboristería de Khaz Algar"] = {
1217023,
},
["Restablecer especialización de inscripción de Khaz Algar"] = {
1217024,
},
["Restablecer especialización de joyería de Khaz Algar"] = {
1217025,
},
["Restablecer especialización de peletería de Khaz Algar"] = {
1217026,
},
["Restablecer especialización de minería de Khaz Algar"] = {
1217027,
},
["Restablecer especialización de desuello de Khaz Algar"] = {
1217028,
},
["Restablecer especialización de sastrería de Khaz Algar"] = {
1217029,
},
["Restablecer especialización de herrería de Midnight"] = {
1217033,
},
["Restablecer especialización de alquimia de Midnight"] = {
1217034,
},
["Restablecer especialización de encantamiento de Midnight"] = {
1217035,
},
["Restablecer especialización de ingeniería de Midnight"] = {
1217036,
1292554,
},
["Restablecer especialización de herboristería de Midnight"] = {
1217037,
},
["Restablecer especialización de inscripción de Midnight"] = {
1217038,
},
["Restablecer especialización de joyería de Midnight"] = {
1217039,
},
["Restablecer especialización de peletería de Midnight"] = {
1217040,
},
["Restablecer especialización de minería de Midnight"] = {
1217041,
},
["Restablecer especialización de desuello de Midnight"] = {
1217042,
},
["Restablecer especialización de sastrería de Midnight"] = {
1217043,
},
["Restablecer especialización de herrería de las Islas Dragón"] = {
1217044,
},
["Restablecer especialización de alquimia de las Islas Dragón"] = {
1217045,
},
["Restablecer especialización de encantamiento de las Islas Dragón"] = {
1217046,
},
["Restablecer especialización de Ingeniería de las Islas Dragón"] = {
1217047,
},
["Restablecer especialización de herboristería de las Islas Dragón"] = {
1217048,
},
["Restablecer especialización de inscripción de las Islas Dragón"] = {
1217049,
},
["Restablecer especialización de joyería de las Islas Dragón"] = {
1217050,
},
["Restablecer especialización de peletería de las Islas Dragón"] = {
1217051,
},
["Restablecer especialización de minería de las Islas Dragón"] = {
1217052,
},
["Restablecer especialización de desuello de las Islas Dragón"] = {
1217053,
},
["Restablecer especialización de sastrería de las Islas Dragón"] = {
1217054,
},
["Acribillapiés"] = {
1217083,
1217115,
1217231,
1219004,
1219005,
1219054,
1219055,
},
["Energía etérea"] = {
1217091,
},
["Protección de los etéreos"] = {
1217096,
1251553,
},
["Maleficio acuciante"] = {
1217097,
},
["Siega de los etéreos"] = {
1217101,
1223417,
1223419,
1251545,
},
["Ventaja del francotirador"] = {
1217102,
1217104,
},
["Reconstitución de los etéreos"] = {
1217103,
1223440,
1223446,
1251549,
},
["[PH] Drain Interact"] = {
1217106,
},
["Test Spell 2 [DNT]"] = {
1217121,
},
["Maintain Summon - Air Spirit [DNT]"] = {
1217133,
1217134,
},
["Caída con el viento"] = {
1217136,
},
["Grímpola de Leyenda Preciada"] = {
1217166,
},
["Xal'atath Stay Awhile Heard [DNT]"] = {
1217168,
},
["Ethereal Trigger [DNT]"] = {
1217176,
},
["Add Decor 495 To Storage"] = {
1217177,
},
["Add Decor 497 To Storage"] = {
1217178,
},
["[DNT] Narathe - The Wastes - START PING"] = {
1217179,
},
["Añadir silla de madera recia"] = {
1217181,
},
["Area Limit [DNT]"] = {
1217183,
},
["[DNT]Underpin Player Entrance Conversation"] = {
1217187,
1217188,
},
["Patada a la latosa"] = {
1217193,
1217218,
1217233,
1218137,
1218138,
1218139,
1218144,
1218145,
1218146,
1218147,
},
["[DNT]Underpin Death"] = {
1217194,
},
["[DNT] Courier Visual"] = {
1217198,
},
["[DNT] RP Chat Bubble on Aethas"] = {
1217208,
},
["Rollitos primaverales"] = {
1217209,
},
["[DNT] Domesticated"] = {
1217210,
},
["[DNT] Eat or Drink - Boar"] = {
1217211,
},
["Baos suculentos"] = {
1217212,
},
["Cangrejo en salsa"] = {
1217213,
},
["Lista de la T.C.E.H.T."] = {
1217214,
1219071,
1219077,
1219079,
1219241,
1220582,
},
["Sombrero normal"] = {
1217215,
},
["Well Feasted NOT USED"] = {
1217219,
},
["Lazo de necrorraya: Hechizo de interacción"] = {
1217220,
},
["[DNT] Kicked"] = {
1217221,
1217234,
},
["Necroray Lasso: Area Trigger Dummy"] = {
1217222,
},
["Bien cebado"] = {
1217224,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1217225,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 1"] = {
1217226,
},
["Cosmetic - Loot Sparkles (Base, 0.5)"] = {
1217228,
},
["Tanque triturador carmesí"] = {
1217235,
},
["[DNT] RP Chat Bubble on Khadgar"] = {
1217238,
},
["Recogiendo el A.F.C.B.A. de Keeza."] = {
1217243,
},
["[DNT] Gun Visual"] = {
1217244,
},
["¡¡Ganas a lo grande!!"] = {
1217245,
},
["A.F.C.B.A. de Keeza"] = {
1217246,
1217250,
1217253,
1217312,
1218380,
1218390,
},
["Bolsillos vacíos"] = {
1217249,
},
["¡¡¡FUEGO!!!"] = {
1217254,
1217258,
1218416,
1218417,
1218422,
1224131,
},
["Bullies Deterred - Start Conversation [DNT]"] = {
1217256,
},
["Bullies Deterred - Start Conversation OR Ping Golem [DNT]"] = {
1217257,
},
["¡Menudo lío!"] = {
1217261,
1220396,
},
["[DNT] Promoter RP Intro"] = {
1217263,
1217270,
},
["Crates Moved - Start Conversation [DNT]"] = {
1217267,
},
["Crates Moved - Start Conversation OR Ping Golem [DNT]"] = {
1217269,
},
["[DNT] Despawn Timer Reset"] = {
1217271,
},
["Children Slimed - Start Conversation [DNT]"] = {
1217272,
},
["Children Slimed - Start Conversation OR Ping Golem [DNT]"] = {
1217273,
},
["[DNT] Malfunctioning"] = {
1217274,
},
["Kill Credit: Delivery Goblin 4"] = {
1217276,
},
["Nikki Kill Credit Aura [DNT]"] = {
1217277,
},
["Para el saco"] = {
1217290,
1217837,
},
["Chisporroteo de liberación temporal"] = {
1217292,
1217293,
},
["Garra espantosa"] = {
1217294,
1217295,
1217296,
},
["[DNT] 8.0 Carry Sack New Anim"] = {
1217299,
},
["Orbe de fase"] = {
1217305,
},
["E.S.F.E.R.A."] = {
1217306,
},
["[DNT] Cosmetic Passenger"] = {
1217308,
},
["[DNT] Mirror Image Reverse Cast"] = {
1217309,
},
["[DNT] Ping Player Clone"] = {
1217310,
},
["[DNT] Ride Vehicle Seat 2"] = {
1217314,
},
["[DNT] Summon Passenger"] = {
1217315,
},
["[DNT] Zeppelin"] = {
1217317,
1217588,
1218164,
},
["[DNT] Cancel Auras + Despawn Summons"] = {
1217318,
},
["Set Element to see Random Hats (DNT)"] = {
1217323,
},
["Set Element to not see Random Hats (DNT)"] = {
1217324,
},
["¡Sácate un selfi!"] = {
1217326,
},
["Graznido invasor"] = {
1217327,
1217330,
1217331,
1231850,
},
["Invocar a Arator el Redentor"] = {
1217332,
1217334,
},
["Paint - Green [DNT]"] = {
1217338,
},
["Yegua perdida de la Feria Enloquecedora"] = {
1217340,
},
["Destrero de la Luna Negra vivaz"] = {
1217341,
},
["Destrero de la Luna Negra violeta"] = {
1217342,
},
["Destrero de la Luna Negra de las nieves"] = {
1217343,
},
["Ola maléfica"] = {
1217345,
1217384,
1224478,
1226465,
1263424,
1315369,
},
["Hobgoblin Paint Bucket Dripping Hold (Left Hand) [DNT]"] = {
1217346,
},
["[DNT] Phase Diving Cosmetic"] = {
1217347,
},
["[DNT] Phase Saboteur Cosmetic"] = {
1217349,
1237904,
},
["Escogiendo filtro"] = {
1217354,
},
["Línea directa de matones de Zee"] = {
1217356,
1217829,
},
["Ráfaga de ignición"] = {
1217359,
},
["Adoraciones despreciables"] = {
1217361,
1217362,
1217368,
1217369,
},
["Acumular bobinas protectoras"] = {
1217378,
1217379,
},
["[DNT] Amp Aura Cancel"] = {
1217385,
},
["Tracking Quest - Pandaren Heritage - Alliance [DNT]"] = {
1217416,
},
["Tracking Quest - Pandaren Heritage - Horde [DNT]"] = {
1217417,
},
["Llamar a mi agente"] = {
1217418,
1217433,
},
["Llamar a Golpazo Jack"] = {
1217427,
},
["Selección natural"] = {
1217429,
1217430,
},
["Llamar a As de bolsillo"] = {
1217431,
},
["Llamar a Ojos de serpiente"] = {
1217432,
},
["Nacido para matar"] = {
1217434,
},
["Llamar a mi especulador"] = {
1217435,
1217449,
},
["Regurgitación tóxica"] = {
1217436,
1217438,
1217439,
1227745,
1227748,
1244627,
1295653,
1302803,
1303992,
1304016,
1304022,
},
["Llamar a mi madre"] = {
1217437,
1217452,
},
["Conversation: Shul'Ka Leaves [DNT]"] = {
1217448,
},
["Golden Ghost Visual"] = {
1217455,
1220632,
},
["Órdenes del capitán"] = {
1217461,
1217463,
},
["Ruptura del espacio-tiempo"] = {
1217462,
},
["Recuerdos de Eitrigg"] = {
1217469,
1217486,
1217534,
},
["Waves Done Ping LW [DNT]"] = {
1217473,
},
["Teletransporte desde el recuerdo de Eitrigg"] = {
1217483,
},
["Salpica, salpica"] = {
1217496,
},
["[DNT] Eat"] = {
1217498,
},
["[DNT]Rare Killed"] = {
1217499,
},
["[DNT] Ping Summon - Speed Boost"] = {
1217501,
},
["[DNT] Ping Speed Boost Bunny"] = {
1217503,
},
["Hobgoblin SludgeContainer01 Hold [DNT]"] = {
1217507,
},
["Marcación rápida"] = {
1217510,
},
["Cohete para fiestas"] = {
1217512,
1217561,
1223122,
1223123,
1230349,
},
["Cohete aguafiestas"] = {
1217513,
1217514,
1223124,
1223126,
},
["Atuendo embarrado de morador del bosque"] = {
1217517,
},
["[DNT] Trolltides Active"] = {
1217519,
},
["Eitrigg's Memories - Teleport"] = {
1217521,
},
["Cuchillada temible"] = {
1217524,
},
["Despawn Lava Waves [DNT]"] = {
1217527,
},
["[DNT] Ping Sphere Target"] = {
1217529,
},
["[DNT] Summoned Orb Area Trigger Creation"] = {
1217531,
},
["[DNT] Death Cosmetic"] = {
1217532,
},
["Púas envenenadas"] = {
1217535,
1217549,
},
["[DNT] Summoned Orb Area Trigger Special Action Button Controller"] = {
1217540,
},
["[DNT] Ground Slam"] = {
1217541,
1217550,
},
["[DNT] Ground Slam - Ping"] = {
1217542,
},
["Atracón vil"] = {
1217547,
},
["Turalyon's Tale - Teleport"] = {
1217557,
},
["Activando la prueba gratuita"] = {
1217568,
},
["Health Boost (DNT)"] = {
1217576,
},
["Spore Proc V2 (DNT)"] = {
1217577,
},
["[DNT] Dummy Ping - Apply Costume"] = {
1217580,
},
["[DNT] Venture Barrel"] = {
1217581,
},
["Grow V2 (DNT)"] = {
1217582,
},
["Buenos contactos"] = {
1217583,
},
["Historia de Turalyon"] = {
1217585,
1217586,
1217599,
},
["Atuendo de mariposa de morador del bosque"] = {
1217591,
},
["Atuendo floreciente de morador del bosque"] = {
1217592,
},
["Atuendo enraizado de morador del bosque"] = {
1217593,
},
["Olas susurrantes"] = {
1217598,
1217600,
1223524,
},
["Perdición de Lothar"] = {
1217609,
1217620,
1217621,
},
["Lanza del Vacío potenciada"] = {
1217611,
},
["[DNT] Mech Boss Stalker"] = {
1217612,
},
["Dúos despiadados"] = {
1217613,
1240336,
},
["Transportador rápido de la refinería"] = {
1217614,
},
["Invocar terracechador superior"] = {
1217615,
},
["Hambre demoníaca"] = {
1217617,
},
["Goblin hold Broom [DNT]"] = {
1217618,
1223688,
1223690,
},
["[DNT] Sweep"] = {
1217619,
},
["Temple de Therazane"] = {
1217622,
},
["[DNT] Unmoored"] = {
1217624,
},
["Conversación de tributo de escena JR"] = {
1217628,
},
["[DNT] Gun Held"] = {
1217630,
},
["Dracohalcón de huida"] = {
1217631,
},
["Descarga de frenesí"] = {
1217634,
},
["Festín de carne"] = {
1217635,
1217643,
},
["Evento repetible - Dúos despiadados - Animatrónico - Engranaje agarrado"] = {
1217637,
},
["Introducción de Shadowlands"] = {
1217640,
},
["Facciones de Shadowlands"] = {
1217641,
},
["Introducción de Dragonflight"] = {
1217642,
},
["Dragonflight - Amirdrasill plantado"] = {
1217644,
},
["Dragonflight - Iridikron y el corazón oscuro"] = {
1217645,
},
["Warlock Demonology 11.1 Class Set 4pc"] = {
1217647,
},
["Atomizador arcanomátrico"] = {
1217649,
1226331,
1231803,
1232268,
1235178,
1235822,
},
["Masa coagulante"] = {
1217658,
1217659,
},
["Masa coagulada"] = {
1217660,
},
["¡Pumba, pumba, pumba!"] = {
1217665,
},
["Transformación de raptor elemental de Fuego"] = {
1217668,
},
["Transformación de raptor elemental de Escarcha"] = {
1217669,
},
["Transformación de raptor elemental de Relámpago"] = {
1217670,
},
["Hobgoblin KajaCola Hold, Sit Ground [DNT]"] = {
1217671,
},
["Trinchatripas"] = {
1217675,
},
["Abanico de puñaladas"] = {
1217676,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["TEMP BLOCKOUT PHASE AURA - npcs at amani pass end [DNT]"] = {
1217681,
},
["Lío rodante"] = {
1217685,
},
["[DNT] Snowball Orb Transform - Broker"] = {
1217690,
},
["Colocar vela encantada"] = {
1217691,
},
["Sujetando velas"] = {
1217692,
},
["Hora de aporrear"] = {
1217695,
},
["[DNT] Hazard Missile"] = {
1217697,
},
["Hora de apuñalar"] = {
1217698,
},
["[DNT] Hazard Periodic Aura"] = {
1217700,
},
["[DNT] Transmitter"] = {
1217701,
},
["Repeatable Event - Dastardly Duos - Score Placard - Area Trigger"] = {
1217702,
},
["[DNT] Hazard Impact"] = {
1217703,
},
["[DNT] Push Loot from Orb"] = {
1217706,
},
["Recoger fardo de velas"] = {
1217708,
},
["[DNT] Harandir Ghost Effect"] = {
1217709,
1235544,
1235550,
},
["Demolition Dome - Summoned Public Client Scene Crowd [DNT]"] = {
1217710,
},
["[DNT] Malfuncitoning Equipment Cosmetic"] = {
1217712,
},
["[DNT] Transmitter Communication"] = {
1217713,
1217716,
},
["[DNT] Worm Idle"] = {
1217714,
},
["[DNT] Bio Worm Spawm Spell"] = {
1217717,
},
["[DNT] Bio Worm Idle Missile"] = {
1217718,
},
["Hora de disparar"] = {
1217721,
},
["[DNT] Ping NPC"] = {
1217722,
},
["Disparo trucado"] = {
1217723,
},
["[DNT] Water Cannon"] = {
1217726,
1217800,
},
["Cortando tarta"] = {
1217730,
},
["Aluvión de fuego demoníaco"] = {
1217731,
},
["Bazuca de halcón"] = {
1217732,
},
["Tarta"] = {
1217734,
},
["RP Skip Credit [DNT]"] = {
1217736,
},
["[DNT] Boss to Clip Beam Aura"] = {
1217737,
},
["[DNT] Cosmetic Arcane Lightning FX"] = {
1217738,
},
["[DNT] Prelaunch 01 Rift Event"] = {
1217741,
},
["[DNT] Clip Active Visual"] = {
1217742,
},
["Rastro fúngico"] = {
1217744,
1217745,
},
["Sujetando objeto"] = {
1217747,
},
["Hold Burger [DNT]"] = {
1217749,
1217764,
},
["(DNT) Knockback"] = {
1217754,
1233430,
1291830,
},
["Nacimiento de necrófago"] = {
1217759,
},
["La gran G"] = {
1217760,
},
["[DNT] Arcane Glow"] = {
1217761,
},
["Temp Candle aura (DNT)"] = {
1217767,
},
["Cosmetic - SitChairHigh (Lower Body Anim Kit) - Breakable [DNT]"] = {
1217768,
},
["¡Premio!"] = {
1217769,
1217798,
1218033,
1218612,
1219034,
},
["Velocidad mod -5% a 5%"] = {
1217770,
},
["{DNT} Arcaneform"] = {
1217777,
},
["[DNT] Cosmetic Death Nova"] = {
1217782,
},
["Trigger Circle [DNT]"] = {
1217785,
1248691,
1249496,
1249497,
1249498,
1281548,
},
["Cazador de hombres"] = {
1217788,
},
["Reserva de tótems"] = {
1217807,
},
["Colocar tótem de aire"] = {
1217815,
},
["Mandíbulas ígneas"] = {
1217817,
1217819,
1217821,
},
["Bullies Deterred - Talked to Bully Conversation [DNT]"] = {
1217818,
},
["Equipo de matones, ¡desplegaos!"] = {
1217823,
},
["Cancel Convo 1 [DNT]"] = {
1217825,
},
["Cancel Convo 2 [DNT]"] = {
1217826,
},
["Cancel Convo 3 [DNT]"] = {
1217827,
},
["Cancel Convo 4 [DNT]"] = {
1217828,
},
["Forzando cerradura"] = {
1217831,
},
["[DNT]Generic Power Bar Color - Blueish Black/Void"] = {
1217834,
},
["Eject!"] = {
1217836,
},
["[DNT] Patron Rename Spell"] = {
1217838,
},
["Indumentaria: Plantilla"] = {
1217839,
},
["[DNT] Ground Slam - Force Summoner Cast"] = {
1217840,
},
["Crear piezas"] = {
1217841,
1217861,
},
["Rain [DNT]"] = {
1217845,
},
["[DNT] Bike Controller"] = {
1217849,
1217851,
},
["[DNT] News Hawker"] = {
1217850,
},
["[DNT] Clear Voltage"] = {
1217865,
},
["[DNT] Lost Tourist Helped"] = {
1217867,
},
["[DNT] Maintain Advert - I'm Lost"] = {
1217870,
},
["Malos presagios"] = {
1217882,
1217902,
},
["[DNT] Void Crystal"] = {
1217886,
},
["[DNT] KC: Flying Target"] = {
1217887,
},
["Suplemento de combustible goblin experimental"] = {
1217891,
1218267,
1218268,
1218269,
1218270,
1218272,
},
["Añadir alfombra de lana circular"] = {
1217904,
},
["Evento repetible - Dúos despiadados - Potenciador - Bomba de ánimos al interactuar"] = {
1217908,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["[NOT USED] Open Mysterious Satchel"] = {
1217910,
},
["Abrir bolsa misteriosa"] = {
1217911,
1219030,
},
["[DNT] Ground Flyer Spawn Spell"] = {
1217912,
},
["Quemadura oscura"] = {
1217913,
1217915,
},
["[DNT] Flyer Spawn Spell"] = {
1217914,
},
["Recoger contrabando"] = {
1217916,
},
["Telas de araña grandes"] = {
1217917,
1217919,
1217920,
1217921,
1217922,
},
["Estadísticas de puntuación"] = {
1217924,
},
["¡Tarea completada!"] = {
1217931,
1217935,
1217944,
1217945,
1217946,
1217947,
1217955,
1219246,
1219249,
1219252,
1219256,
1219258,
1219262,
},
["Puntable Toy Area Trigger Aura [DNT]"] = {
1217934,
},
["Liberar demonio"] = {
1217937,
},
["Imbuido de luz"] = {
1217938,
},
["Pisoteo vital"] = {
1217941,
},
["Lean [DNT]"] = {
1217957,
},
["Pistola cargada"] = {
1217960,
1217963,
1217983,
},
["Pistola escondida"] = {
1217961,
},
["Corredor libre Nieblabrillante"] = {
1217965,
},
["Look Here Visual [DNT]"] = {
1217967,
},
["Afectado por una explosión destructora"] = {
1217975,
},
["Slime Pool [DNT]"] = {
1217976,
},
["¡Furia de carretera!"] = {
1217985,
},
["[DNT] Conditional CTR Aura"] = {
1217986,
},
["Botes combinados"] = {
1217987,
},
["¡Suertudo del sorteo!"] = {
1217990,
1218114,
1218115,
1218163,
1218553,
1218601,
1219012,
1226058,
},
["Lanzar cargamento"] = {
1217991,
},
["Mariposa perlescente"] = {
1217994,
},
["Pulso de luz"] = {
1217996,
},
["12.1 Drew Test"] = {
1217997,
},
["Goblin - Wearing Chef Hat [DNT]"] = {
1218000,
},
["Mutágeno potente"] = {
1218003,
1218004,
},
["Detector de herejes"] = {
1218005,
},
["[DNT] Void Cosmetic"] = {
1218006,
},
["Bombardeo de cangrebomba"] = {
1218008,
1218017,
1218021,
1218024,
1218029,
},
["Evento repetible - Dúos despiadados - Foco, grande"] = {
1218011,
},
["Mariposa de rubí"] = {
1218012,
},
["Mariposa primaveral"] = {
1218013,
},
["Mensajero de la Corte de la Noche"] = {
1218014,
},
["[DNT] Summon Passenger - Maintain"] = {
1218015,
},
["Food Fight - Hamburger [DNT]"] = {
1218016,
},
["Food Fight - Fish [DNT]"] = {
1218020,
},
["Food Fight - Hotdog [DNT]"] = {
1218022,
},
["Food Fight - Mutton Leg [DNT]"] = {
1218023,
},
["Food Fight - Crab [DNT]"] = {
1218025,
},
["Food Fight - Mallet [DNT]"] = {
1218026,
},
["Food Fight - Orange Can [DNT]"] = {
1218027,
},
["Food Fight - Pink Can [DNT]"] = {
1218028,
},
["Arcón de grumete"] = {
1218030,
},
["Ping Golem - Cancel Crates [DNT]"] = {
1218032,
},
["Paga x aire"] = {
1218034,
1218037,
1230773,
1230775,
},
["Throw 11XP_Special_JunkYard_Bomb01 [DNT]"] = {
1218035,
},
["¡Fuego trasero del cangrebomba!"] = {
1218036,
},
["Granadas tejidas"] = {
1218039,
1218041,
1218042,
1218043,
},
["KC: Flight Target [DNT]"] = {
1218040,
},
["Fuerza del equipo de matones"] = {
1218049,
},
["Gold [DNT]"] = {
1218058,
1218059,
},
["Mecha áurea"] = {
1218061,
},
["Estallido de larva malsana"] = {
1218063,
},
["Caracol esmeralda"] = {
1218069,
},
["Bala"] = {
1218076,
1218077,
},
["Indumentaria: Conjunto de máscaras carnavalescas"] = {
1218079,
},
["Módulo de refracción"] = {
1218084,
},
["Tempestad desatada"] = {
1218088,
},
["KC: Supplies Destroyed [DNT]"] = {
1218095,
},
["Desagrado del público"] = {
1218096,
1218098,
1218102,
1219484,
},
["Teletransporte: Operación: Compuerta"] = {
1218105,
},
["(DNT) Knockback Self - Short"] = {
1218107,
},
["(DNT) Knockback Self - Medium"] = {
1218108,
},
["(DNT) Knockback Self - Long"] = {
1218109,
1245348,
},
["Añadir afijo de piedra angular: Trato de Xal'atath: Púlsar"] = {
1218110,
},
["Escarcha primigenia"] = {
1218116,
},
["KC: Portal Controller [DNT]"] = {
1218126,
},
["Sierras de chatarra"] = {
1218127,
1218140,
},
["Velas encendidas"] = {
1218130,
1218131,
1218132,
1218133,
1218135,
},
["Pólvora explosiva"] = {
1218150,
1218151,
},
["Restos ardientes"] = {
1218153,
1219470,
},
["Estandarte del Cártel Bonvapor"] = {
1218160,
},
["Estandarte del Cártel Aguasnegras"] = {
1218161,
},
["Estandarte de Ventura y Cía."] = {
1218162,
},
["Add Decor 373 To Storage"] = {
1218165,
},
["Add Decor 374 To Storage"] = {
1218166,
},
["Añadir candelabro de hierro forjado para tres velas"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Añadir lámpara de suelo de hierro forjado"] = {
1218169,
},
["Add Decor 388 To Storage"] = {
1218170,
},
["Add Decor 389 To Storage"] = {
1218171,
},
["Add Decor 390 To Storage"] = {
1218172,
},
["Recogida de \"basuras\""] = {
1218173,
1218174,
},
["Hora de cobrar"] = {
1218175,
},
["Disparo de basura"] = {
1218177,
},
["Detonación quemapiras imbuida de Vacío"] = {
1218186,
1218190,
},
["[DNT] Cannister Cosmetics"] = {
1218188,
},
["Incrementando datos de la cuenta"] = {
1218192,
},
["Incrementando datos del personaje"] = {
1218193,
},
["Aceite quemapiras imbuido de Vacío"] = {
1218194,
1218217,
1218218,
},
["[DNT] Debug - Intermission Sequence"] = {
1218196,
1236808,
},
["[DNT] Cannister Channel"] = {
1218197,
},
["[DNT] Meet Kendo"] = {
1218200,
},
["[DNT] Meet Atom"] = {
1218201,
1218244,
},
["Mordisco metálico"] = {
1218202,
},
["Invocar terror del Vacío vinculado"] = {
1218206,
},
["[DNT] Summon Random Void Pet"] = {
1218207,
},
["Invocar acechador del Vacío vinculado"] = {
1218208,
},
["Aumento 1"] = {
1218213,
},
["Aumento 2"] = {
1218214,
},
["Aumento 3"] = {
1218215,
},
["Canal de botes"] = {
1218222,
},
["Desenfreno magnético"] = {
1218224,
1218227,
1218231,
},
["AICast [DNT]"] = {
1218228,
},
["Grifo marcado por el Vacío"] = {
1218229,
},
["Fractura del Nexo"] = {
1218230,
1226341,
1226607,
1226608,
},
["Punt [DNT]"] = {
1218237,
},
["Cage Opened Ping [DNT]"] = {
1218245,
},
["Floating Skeleton [DNT]"] = {
1218247,
},
["Vataje descontrolado"] = {
1218250,
},
["Estornudo desagradable"] = {
1218252,
1218261,
1218263,
1218265,
},
["Virote de juguete ígneo"] = {
1218257,
},
["Puñetazo gigante"] = {
1218258,
},
["Desplegar desguazameca"] = {
1218259,
},
["Virote de juguete chispeante"] = {
1218260,
},
["Immune Toy [DNT]"] = {
1218262,
},
["Minipuñetazo"] = {
1218273,
},
["Cancel All [DNT]"] = {
1218274,
},
["[DNT] Debug - Intermission Berserk Sequence"] = {
1218284,
},
["[DNT] End Combat Section - Ping"] = {
1218286,
},
["[DNT] Kill Count Stacks"] = {
1218287,
},
["[DNT] Intermission Player Cosmetics"] = {
1218288,
},
["[DNT] Place Aura on Demon Creator"] = {
1218289,
},
["Suelo vil"] = {
1218290,
1224000,
1231192,
},
["[DNT] Search Credit"] = {
1218292,
},
["Cerebro de insecto"] = {
1218293,
},
["No me siento muy allá"] = {
1218294,
1218298,
},
["Delicatessen de Tragonublo de crecimiento"] = {
1218297,
},
["Delicatessen de Tragonublo de reducción"] = {
1218300,
},
["Prototipo de anunciante automático"] = {
1218301,
1218304,
},
["Puntura"] = {
1218302,
},
["Semental forjado en el Vacío"] = {
1218305,
},
["Madre del grupo marcada por el Vacío"] = {
1218306,
},
["Jinete del viento marcado por el Vacío"] = {
1218307,
},
["Modelo de prueba de electrocupuntura"] = {
1218310,
1218315,
},
["Delicatessen de Tragonublo fresca"] = {
1218311,
},
["[DNT] Incense Cosmetic"] = {
1218312,
},
["Gusano de sombra de Ny'alotha"] = {
1218314,
},
["Corrupción de los Aspectos"] = {
1218316,
},
["Pantera de cristal del Vacío"] = {
1218317,
1226650,
},
["Create Bugbrain [DNT]"] = {
1218320,
},
["Gazlowe Places the Bombs"] = {
1218324,
},
["Remove Bombs"] = {
1218328,
},
["[DNT] Conditional Quest Glow"] = {
1218329,
1219524,
},
["Shadow Chains [DNT]"] = {
1218331,
},
["Gigacarga"] = {
1218332,
1218519,
},
["Furia atronadora"] = {
1218335,
1218336,
1218337,
},
["[DNT] Splatball Explosion"] = {
1218339,
1218340,
},
["Metralla inestable"] = {
1218342,
},
["Tecnología sangrienta mejorada"] = {
1218344,
},
["RTC [DNT]"] = {
1218346,
},
["Divisor de muchedumbres"] = {
1218353,
1218354,
1218355,
1218356,
},
["Indumentaria: Capa de potencial infinito"] = {
1218357,
},
["Andy Test Checklist Player Choice"] = {
1218359,
},
["Cleanup After Cutscene ERD [DNT]"] = {
1218362,
},
["Taller descontrolado"] = {
1218365,
1218377,
1218382,
1218385,
1218386,
1218703,
1220467,
1227423,
1227436,
1227437,
1227438,
1227439,
1227440,
},
["Parpadeo temporal"] = {
1218368,
},
["[DNT] Time Flicker"] = {
1218369,
},
["Ojo de caos"] = {
1218378,
},
["Loro marcado por el Vacío"] = {
1218379,
},
["Escórpido marcado por el Vacío"] = {
1218381,
},
["Cría de zancaalta marcada por el Vacío"] = {
1218383,
},
["Add Decor 521 To Storage"] = {
1218384,
},
["[DNT] Diluted Potion of Celerity [Do Not Use]"] = {
1218387,
},
["Celeridad misteriosa"] = {
1218388,
1296483,
},
["[DNT] Concentrated Potion of Celerity [Do Not Use]"] = {
1218389,
},
["Eligiendo arma"] = {
1218391,
},
["Bazuca de Fundisombras"] = {
1218392,
1218398,
},
["Vara de descargas de Fundisombras"] = {
1218393,
1218399,
},
["Petardos de Fundisombras"] = {
1218394,
1218400,
},
["Pegatiros de Fundisombras"] = {
1218395,
1218401,
},
["Rajacuellos de Fundisombras"] = {
1218396,
1218402,
},
["Call Xal'atath"] = {
1218404,
1218474,
1218480,
},
["Marcado como presa"] = {
1218405,
1263168,
},
["Escudo ritual"] = {
1218407,
1259928,
},
["Evento repetible - Dúos despiadados - Puntuación - Puntuación de muertes, bonus (tras la pelea)"] = {
1218408,
},
["[DNT] Xal'atath - Skiff"] = {
1218410,
1218475,
1218481,
},
["Lanzando hoja de sierra"] = {
1218412,
1218413,
},
["Sopa de almejas de Minahonda auténtica"] = {
1218414,
},
["Barcaza de pesca personal"] = {
1218420,
1218424,
1218425,
},
["Fuegos artificiales espléndidos"] = {
1218421,
},
["Faerin  Name Change [DNT]"] = {
1218430,
},
["Joseph Name Change [DNT]"] = {
1218434,
},
["Escaparate de bolsillo"] = {
1218435,
1218436,
},
["Masticar chatarra"] = {
1218438,
},
["D.I.S.C.O."] = {
1218440,
1218446,
},
["Sonrisa de hierro de goblin robótico"] = {
1218442,
},
["Rugido fulminante"] = {
1218447,
},
["[DNT] Diluted Potion of Swiftstrike [Do Not Use]"] = {
1218453,
},
["Golpeveloz misterioso"] = {
1218454,
},
["[DNT] Concentrated Potion of Swiftstrike [Do Not Use]"] = {
1218456,
},
["Salva de montón de basura"] = {
1218461,
1218462,
},
["Traspié del goblin robótico"] = {
1218463,
},
["Cubierto de basura"] = {
1218464,
},
["Animador"] = {
1218467,
},
["Sonrisa amplia del goblin robótico"] = {
1218469,
},
["Machine Gob's Iron Bonk"] = {
1218470,
},
["Carcajada bramante del goblin robótico"] = {
1218471,
},
["Profundidades de la presa"] = {
1218472,
1218473,
},
["Geya'rah Name Change [DNT]"] = {
1218486,
},
["Botes de bombas de dispersión"] = {
1218488,
1218489,
1218490,
1218491,
1218492,
1218493,
1220445,
1220446,
},
["Gigabomba desarmada"] = {
1218494,
1218982,
1218985,
1218986,
1218987,
1218989,
1218990,
1218991,
1218992,
1226488,
},
["[DNT] Diluted Potion of Tenacity [Do Not Use]"] = {
1218496,
},
["Tenacidad misteriosa"] = {
1218497,
},
["[DNT] Concentrated Potion of Tenacity [Do Not Use]"] = {
1218498,
},
["[DNT] Diluted Potion of Revivification [Do Not Use]"] = {
1218501,
},
["[dnt] Mysterious Revivification"] = {
1218502,
},
["[DNT] Concentrated Potion of Revivification [Do Not Use]"] = {
1218503,
},
["Residuo de gigaexplosión"] = {
1218504,
1218513,
},
["[Do not use]Arcane Beam"] = {
1218510,
1218512,
1218544,
1218568,
1218588,
1218590,
1223618,
1224278,
1224280,
1224283,
1224284,
1224286,
1224288,
1224290,
1225034,
1225086,
1226393,
1228442,
1237198,
},
["[DNT] Object Interact Spell - Content 016 - Ballista"] = {
1218517,
},
["[DNT] Flute!"] = {
1218520,
},
["Puedes obtener el bonus diario"] = {
1218521,
},
["[DNT] Ineligible for First Kill of the Day Bonus [Tracker]"] = {
1218523,
},
["[DNT] Black Hole Implosion"] = {
1218524,
1218690,
1219320,
},
["Vara de variables pesadas"] = {
1218526,
1218529,
1218607,
1219455,
},
["Recoger pringue"] = {
1218530,
},
["Festín de esencia"] = {
1218534,
1218538,
1221013,
},
["[DNT] Ballista Fire"] = {
1218535,
},
["Estadísticas de puntuación, bonus"] = {
1218536,
},
["Baraja preparada"] = {
1218537,
1219158,
},
["Muro de protección"] = {
1218539,
},
["Cuenco"] = {
1218540,
},
["Invocación de zona"] = {
1218541,
},
["No puedes obtener el bonus misterioso diario"] = {
1218542,
},
["Channel: Shadow Void Hands while Kneeling [DNT]"] = {
1218549,
},
["Zona de expulsión"] = {
1218552,
1218557,
1219466,
1219471,
1224082,
1246113,
},
["Cuenco de comida"] = {
1218559,
1218571,
1218572,
1218580,
1218611,
1218628,
1218629,
1218630,
1218634,
1218637,
},
["[DNT] Object Interact Spell - Content 016 - Ballista - Load"] = {
1218560,
},
["Impacto de balista sureki"] = {
1218561,
},
["Necrorraya enlazada"] = {
1218562,
1218578,
},
["Conversation Aura: Talk/Point/Roar [DNT]"] = {
1218564,
},
["Soltar vara de variables pesadas"] = {
1218565,
1218570,
1218573,
1218608,
1218615,
1219344,
1219345,
},
["Almeja de Minahonda"] = {
1218567,
},
["[DNT] Skitterling Aura - Has Missile"] = {
1218579,
},
["Lasso: Area Trigger Dummy"] = {
1218581,
},
["[Do not use]Shadow Corruption"] = {
1218584,
1227278,
1238444,
},
["Cortador de energía"] = {
1218586,
1218593,
1218668,
1218669,
1237084,
1246104,
1247381,
},
["Kareshi Kutter Cosmetic Spell"] = {
1218591,
},
["[DNT] Charge to Ballista"] = {
1218594,
},
["[DNT] Load Ballista"] = {
1218597,
},
["Prototipo de bobina eléctrica"] = {
1218600,
1218704,
1218706,
1219081,
1221324,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["Frío abrazo de la muerte"] = {
1218603,
},
["Bombardeo crepuscular"] = {
1218604,
1218605,
1218609,
},
["Alma titubeante"] = {
1218614,
},
["Arma antiaérea de Sombras"] = {
1218621,
1218633,
1219000,
1219002,
},
["Escenario"] = {
1218622,
},
["Matriz de desplazamiento"] = {
1218625,
1218626,
1227910,
},
["Alma decadente"] = {
1218627,
},
["Cohetes caóticos"] = {
1218631,
1218696,
},
["Eliminar la barrera"] = {
1218640,
},
["[DNT] Xal'atath - Barrier"] = {
1218641,
},
["Chest Picker [DNT]"] = {
1218642,
1218670,
1218671,
1218672,
1218673,
1218674,
1218675,
},
["Sangritas"] = {
1218692,
1218698,
},
["Crear sangrita"] = {
1218702,
},
["Hipercargado"] = {
1218708,
},
["No pares de explotar"] = {
1218712,
},
["Adrenalina explosiva"] = {
1218713,
},
["Marcapasos de seforio improvisado"] = {
1218714,
},
["Tal vez deberías parar de explotar"] = {
1218715,
},
["Respiraderos de llama de K.U.-J.O."] = {
1218716,
1219410,
},
["Ventilando"] = {
1218717,
},
["Indumentaria: Atavío de los Muertos Elegidos"] = {
1218718,
1218719,
1218720,
1218721,
},
["Indumentaria: Atuendo de los Muertos Elegidos"] = {
1218722,
1218723,
1218724,
1218725,
},
["Indumentaria: Cadenas de los Muertos Elegidos"] = {
1218726,
1218727,
1218728,
1218729,
},
["Indumentaria: Placas funerarias de los Muertos Elegidos"] = {
1218730,
1218731,
1218732,
1218733,
},
["Indumentaria: Cadenas arrambladas de Karazhan"] = {
1218734,
},
["Indumentaria: Atavío del conocimiento perpetuo"] = {
1218739,
1218740,
1218741,
1218742,
},
["Indumentaria: Vestimentas de purificador"] = {
1218743,
1218744,
1218745,
1218746,
},
["Indumentaria: Legado de Azj'Aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Indumentaria: Vestimentas de la segunda visión"] = {
1218751,
1218752,
1218753,
1218754,
},
["Indumentaria: Atuendo del celador astral"] = {
1218755,
1218756,
1218757,
1218758,
},
["Indumentaria: Vestimentas de disonancia envuelta"] = {
1218759,
1218760,
1218761,
1218762,
},
["Indumentaria: Equipo de batalla de la hoja funesta"] = {
1218763,
1218764,
1218765,
1218766,
},
["Indumentaria: Equipo de batalla Garra de Águila"] = {
1218767,
1218768,
1218769,
1218770,
},
["Indumentaria: Atavío de elementos encadenados"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Indumentaria: Placa de batalla de vermis aterradora"] = {
1218776,
1218777,
1218778,
1218779,
},
["Indumentaria: Placa de batalla del Alto Señor"] = {
1218780,
1218781,
1218782,
1218783,
},
["Indumentaria: Placa de guerra del aspecto obsidiana"] = {
1218784,
1218785,
1218786,
1218787,
},
["Indumentaria: Atavío de la tempestad Arcana"] = {
1218788,
1218789,
1218790,
1218791,
},
["Indumentaria: Vestimentas de absolución ciega"] = {
1218792,
1218793,
1218794,
1218795,
},
["Indumentaria: Vestiduras diabólicas"] = {
1218796,
1218797,
1218798,
1218799,
},
["Indumentaria: Armadura de ruina demoníaca"] = {
1218800,
1218801,
1218802,
1218803,
},
["Indumentaria: Vestiduras de corazón tormentoso"] = {
1218804,
1218805,
1218806,
1218807,
},
["Indumentaria: Equipo de batalla de Xuen"] = {
1218808,
1218809,
1218810,
1218811,
},
["Indumentaria: Armadura de destripador voraz"] = {
1218812,
1218813,
1218814,
1218815,
},
["Indumentaria: Armadura de acechador salvaje"] = {
1218816,
1218817,
1218818,
1218819,
},
["Indumentaria: Regalia del Rompecielos"] = {
1218820,
1218821,
1218822,
1218823,
},
["Indumentaria: Armamento del guardián de tumbas"] = {
1218824,
1218825,
1218826,
1218827,
},
["Indumentaria: Armadura del Iluminado radiante"] = {
1218828,
1218829,
1218830,
1218831,
},
["Indumentaria: Armadura de acometida titánica"] = {
1218832,
1218833,
1218834,
1218835,
},
["Indumentaria: Atavío vincularrunas"] = {
1218836,
1218837,
1218838,
1218839,
},
["Indumentaria: Vestiduras de serafín dorado"] = {
1218840,
1218841,
1218842,
1218843,
},
["Indumentaria: Atavío de inquisidor macabro"] = {
1218844,
1218845,
1218846,
1218847,
},
["Indumentaria: Vestimentas de segador vil"] = {
1218848,
1218849,
1218850,
1218851,
},
["Indumentaria: Equipo de batalla de Manto de Oso"] = {
1218852,
1218853,
1218854,
1218855,
},
["Indumentaria: Equipo de batalla de Chi-Ji"] = {
1218856,
1218857,
1218858,
1218859,
},
["Indumentaria: Atavío del gallardo malandrín"] = {
1218860,
1218861,
1218862,
1218863,
},
["Indumentaria: Apariencia de acechador de serpientes"] = {
1218864,
1218865,
1218866,
1218867,
},
["Indumentaria: Atuendo de espíritus venerados"] = {
1218868,
1218869,
1218870,
1218871,
},
["Indumentaria: Armadura de Rastro del Pavor"] = {
1218872,
1218873,
1218874,
1218875,
},
["Indumentaria: Placa de batalla de la vanguardia de la Luz"] = {
1218876,
1218877,
1218878,
1218879,
},
["Indumentaria: Equipo de batalla de gigante"] = {
1218880,
1218881,
1218882,
1218883,
},
["Indumentaria: Vestimentas de tejido inmundo"] = {
1218884,
},
["Indumentaria: Equipo de batalla de maligno abisal"] = {
1218885,
},
["Indumentaria: Malla de escamas ered'ruin"] = {
1218886,
},
["Indumentaria: Armadura de placas de Xoroth"] = {
1218887,
},
["[DNT] Prelaunch Skybox Changer"] = {
1219065,
},
["Indumentaria: Vestimentas de chamuscado por el maná"] = {
1218888,
},
["Indumentaria: Paño de terror de bruja de mar"] = {
1218889,
},
["Indumentaria: Togas Puestaluna"] = {
1218890,
},
["Indumentaria: Equipo de batalla del acechador de pellejo aterrador"] = {
1218891,
},
["Indumentaria: Abrigo de pellejo nocturno"] = {
1218892,
},
["Indumentaria: Pellejo óseo del Valle Ámbar"] = {
1218893,
},
["Indumentaria: Cadenas del abrazo de la Pesadilla"] = {
1218894,
},
["Indumentaria: Cadenas de Helheim"] = {
1218895,
},
["Indumentaria: Ataduras de vigía de la oscuridad"] = {
1218896,
},
["Indumentaria: Blindaje plateado de Suramar"] = {
1218897,
},
["Indumentaria: Metal de buzo de Jandvik"] = {
1218898,
},
["Indumentaria: Armadura de placas de sol de defensor de las líneas Ley"] = {
1218899,
},
["Indumentaria: Vestimenta de almas prestadas"] = {
1218900,
},
["Indumentaria: Vestimentas de juramento sanguino"] = {
1218901,
},
["Indumentaria: Vestiduras de noche eterna"] = {
1218902,
},
["Indumentaria: Ataduras de carne hambrienta"] = {
1218903,
},
["Indumentaria: Pellejos sedientos"] = {
1218904,
},
["Indumentaria: Apariencia del acechador nocturno"] = {
1218905,
},
["Indumentaria: Armadura de los elegidos del padre del cielo"] = {
1218906,
},
["Indumentaria: Malla de acero córvido"] = {
1218907,
},
["Indumentaria: Malla de escamas de noche devoradora"] = {
1218908,
},
["Indumentaria: Placa de valor forjada con honor"] = {
1218909,
},
["Indumentaria: Placa de batalla forjada con sangre"] = {
1218910,
},
["Indumentaria: Placas viles de forja nocturna"] = {
1218911,
},
["Indumentaria: Togas inscritas con sueños verdeantes"] = {
1218912,
},
["Indumentaria: Togas inscritas con sueños llameantes"] = {
1218913,
},
["Indumentaria: Vestimentas de vigía de los sueños"] = {
1218914,
},
["Indumentaria: Vestimentas de buscasueños"] = {
1218915,
},
["Indumentaria: Togas de runa de la noche"] = {
1218916,
},
["Indumentaria: Togas de runa de la tierra"] = {
1218917,
},
["Indumentaria: Togas de runa del cielo"] = {
1218918,
},
["Indumentaria: Guardacicatrices dorado de destripador"] = {
1218919,
},
["Indumentaria: Guardacicatrices plateado de destripador"] = {
1218920,
},
["Indumentaria: Equipo de batalla manchado de sangrevil"] = {
1218921,
},
["Indumentaria: Atuendo de batalla de asaltamares"] = {
1218922,
},
["Indumentaria: Atuendo de batalla de asaltaclaros"] = {
1218923,
},
["Indumentaria: Brigantina aérea"] = {
1218926,
},
["Indumentaria: Brigantina marina"] = {
1218928,
},
["Indumentaria: Escamas de batalla de jarl"] = {
1218929,
},
["Indumentaria: Vestimenta de cazador de dracos esmeralda"] = {
1218930,
},
["Indumentaria: Vestimenta de cazador de dracos rubí"] = {
1218931,
},
["Indumentaria: Escamas marcadas por la vileza"] = {
1218932,
},
["Indumentaria: Malla de runas nacidas del Sol"] = {
1218933,
},
["Indumentaria: Dragontina de cumbre alta"] = {
1218934,
},
["Indumentaria: Dragontina de Bosquensueño"] = {
1218935,
},
["Indumentaria: Dragontina de rompesuelos"] = {
1218936,
},
["Indumentaria: Dragontina de igneogusano"] = {
1218937,
},
["Indumentaria: Cuernos de batalla de jarl"] = {
1218939,
},
["Indumentaria: Arnés de guerra de campeón de las tormentas"] = {
1218940,
},
["Indumentaria: Arnés de guerra de Val'kyr"] = {
1218941,
},
["Indumentaria: Placas guardianas esmeralda de defensor del Sueño"] = {
1218942,
},
["Indumentaria: Placa alada del campeón de Valhalas"] = {
1218943,
},
["Indumentaria: Armadura de ruina demoníaca de Argus"] = {
1218944,
},
["Indumentaria: Pellejos estigios"] = {
1218945,
},
["Indumentaria: Vestimentas de sacrificio de Eredath"] = {
1218946,
},
["Indumentaria: Placa de batalla dorada de guardia antoran"] = {
1218947,
},
["Indumentaria: Legado de los forjados por la Luz - Oro Sagrado"] = {
1218949,
},
["Indumentaria: Legado de los forjados por la Luz - Hologemático"] = {
1218950,
},
["Indumentaria: Legado de los forjados por la Luz - Venganza carmesí"] = {
1218951,
},
["Indumentaria: Legado de los shal'dorei - Rojo de los viñedos"] = {
1218952,
},
["Indumentaria: Atavío del hablarrunas de Hrydshal"] = {
1218953,
},
["Indumentaria: Vestiduras del Valle Medialuna"] = {
1218954,
},
["Indumentaria: Togas reales tintas"] = {
1218955,
},
["Indumentaria: Atavío de erudito de las líneas Ley"] = {
1218956,
},
["Indumentaria: Pellejos de Monte Alto"] = {
1218957,
},
["Indumentaria: Cueros de Haustvelt"] = {
1218958,
},
["Indumentaria: Vestimentas de pellejo de sable"] = {
1218959,
},
["Indumentaria: Vestimenta de merodeador de Llothien"] = {
1218960,
},
["Indumentaria: Equipo de batalla de espina aterradora"] = {
1218961,
},
["Indumentaria: Escamas de eternidad recordada"] = {
1218962,
},
["Indumentaria: Armadura laminada de Natormento"] = {
1218963,
},
["Indumentaria: Escamas fluviales de Monte Alto"] = {
1218964,
},
["Indumentaria: Guardia ósea de Cumbretrueno"] = {
1218965,
},
["Indumentaria: Ribeteado de graduado de Nar'thalas"] = {
1218966,
},
["Indumentaria: Placa de batalla de Kal'delar"] = {
1218967,
},
["Indumentaria: Atavío funerario vrykul"] = {
1218968,
},
["Indumentaria: Armadura de tela de cantafatalidades"] = {
1218969,
},
["Indumentaria: Armadura de cuero de vigilante de Arinor"] = {
1218970,
},
["Indumentaria: Armadura de malla de discípulo de Oronaar"] = {
1218971,
},
["Indumentaria: Armadura de placas de guardia del Pretorio"] = {
1218972,
},
["Indumentaria: Atavío de sacerdocio quebrado"] = {
1218973,
},
["Indumentaria: Cueros de plaga lunar"] = {
1218974,
},
["Indumentaria: Equipo de batalla de rompesantuarios"] = {
1218975,
},
["Indumentaria: Placas de guerra de fragmento lunar"] = {
1218976,
},
["Indumentaria: Sedas estigias"] = {
1218977,
},
["Indumentaria: Placa de batalla garothi"] = {
1218978,
},
["Positivizado"] = {
1218999,
},
["[DNT] Pick Up Missile"] = {
1219001,
},
["Viajando mediante un transportador Arcano"] = {
1219009,
1219119,
1241535,
1241544,
},
["Negativizado"] = {
1219011,
},
["Aplicar aura mostrada"] = {
1219015,
},
["Pasajero del Rompecuellos G-99"] = {
1219017,
},
["[DNT]Boss check stack of aura"] = {
1219023,
},
["[Do not use][DNT]Summon"] = {
1219025,
1219027,
1219028,
1219048,
1219051,
},
["Controlador de movimiento de tamiz Arcano"] = {
1219032,
1219033,
},
["Warlock Affliction 11.1 Class Set 4pc"] = {
1219036,
},
["Tejealmas"] = {
1219037,
1219040,
1219052,
1219053,
1239988,
},
["Explosión catastrófica polarizada"] = {
1219047,
},
["[Do not use]Soul Energy"] = {
1219049,
},
["Extracción obtenida"] = {
1219050,
},
["Reinicio de circuitos"] = {
1219062,
1226890,
1226891,
},
["[DNT] Prelaunch 02 Rift Event"] = {
1219064,
},
["[DNT] Mouthpiece Visual State"] = {
1219067,
},
["Invocar a Myi Koo"] = {
1219070,
1228043,
},
["Brecha abisal"] = {
1219074,
1219075,
1219078,
1219210,
1234562,
1234563,
1234811,
1234845,
},
["Invocar cortador"] = {
1219084,
},
["Soltando llamas"] = {
1219086,
1219087,
},
["Mordisco abrasador"] = {
1219088,
1219089,
},
["[Do not use]Follow my command"] = {
1219091,
},
["Plantar explosivo"] = {
1219092,
},
["Lanzar contenedor"] = {
1219094,
1219096,
1219097,
1219116,
1219117,
},
["Barronato"] = {
1219102,
},
["Gorro de chispazos de Gigachispa"] = {
1219103,
},
["Helicóptero sanitario de Fundisombras"] = {
1219104,
1220488,
1220539,
1220592,
1220605,
1220641,
},
["Maniobra preventiva"] = {
1219122,
},
["Bichejo"] = {
1219126,
},
["Ping Striders (DNT)"] = {
1219154,
},
["Bug"] = {
1219157,
},
["Tajo eviscerador"] = {
1219163,
},
["Invocar residuo del Vacío"] = {
1219167,
},
["Abismo incesante"] = {
1219171,
},
["<DNT> area trigger summon maintain"] = {
1219177,
},
["Acercarse"] = {
1219180,
1219181,
1262747,
1294585,
1294587,
1294588,
},
["[DNT] Ping Unit"] = {
1219186,
},
["El anunciante del Oasis"] = {
1219196,
},
["Azote de Myi Koo"] = {
1219197,
},
["¡Mirad qué lindo es!"] = {
1219202,
1219203,
},
["Brecha de alma"] = {
1219212,
},
["¡Adoptad un bichejo!"] = {
1219213,
1219214,
},
["¡Donad!"] = {
1219215,
},
["¡Donad al Oasis!"] = {
1219216,
},
["Venid al Oasis"] = {
1219218,
},
["¡Venid al Oasis!"] = {
1219219,
},
["Escena de la línea temporal: Ventura tiene una rabieta"] = {
1219220,
},
["Atomización"] = {
1219223,
1221110,
1226334,
},
["Cargando con un cartel"] = {
1219240,
},
["Bloqueador de Myi Koo"] = {
1219251,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Cañón Arcano de aniquilación"] = {
1219263,
1219346,
1219347,
1219439,
1233999,
1252407,
},
["Azote de los Aspectos"] = {
1219265,
},
["Soundwave Cosmetic"] = {
1219268,
},
["Destruir amplificador"] = {
1219271,
},
["Amp Destroyed"] = {
1219272,
},
["Breaking Control"] = {
1219273,
},
["[DNT] Vehicle Explodes"] = {
1219276,
1219277,
},
["Exterminador de plagas Gallybusto"] = {
1219278,
1219279,
1219280,
1219281,
1229331,
},
["Blindaje experimental"] = {
1219283,
1225927,
1225928,
},
["Invocar secuaces"] = {
1219284,
},
["DEBUG Attack Speed"] = {
1219285,
},
["Controles gigacarcados"] = {
1219287,
},
["CoT Stratholme Skip [DNT]"] = {
1219292,
},
["Último recurso del basureador"] = {
1219294,
1219296,
1219301,
1219314,
},
["Cargando con un barril de combustible"] = {
1219297,
},
["Contrato con paga doble"] = {
1219298,
},
["Basuralipsis"] = {
1219299,
},
["Nacido de la llama"] = {
1219307,
},
["Rayos sobrecargados"] = {
1219309,
1219311,
1219313,
1230167,
},
["Summon Shadowguard Assassin"] = {
1219310,
1219371,
1219372,
},
["Mmm, tacos..."] = {
1219312,
},
["[DNT] Swarm Summon"] = {
1219315,
},
["Evento: invocar a Arthas"] = {
1219316,
},
["[DNT] Swarm Summon - Periodic Aura"] = {
1219317,
},
["Electricidad radiante"] = {
1219318,
1219319,
1219322,
1227443,
},
["Inversión del destino"] = {
1219323,
},
["Quest Push: Ascent of the Lich King [DNT]"] = {
1219324,
},
["Pompous Mage Add Name Override [DNT]"] = {
1219327,
},
["Invocar masa del Vacío"] = {
1219328,
},
["ID de facción: Alianza"] = {
1219330,
},
["Explosión final de Gallybusto"] = {
1219331,
1219333,
},
["Swimming [DNT]"] = {
1219332,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["Bomba de anulación - Invertir"] = {
1219336,
},
["Disfraz de comercial"] = {
1219339,
},
["[DNT] Sylvanas Shoots Bow - Missile"] = {
1219341,
},
["Marcar para asesino"] = {
1219349,
},
["Chatarrayo"] = {
1219350,
},
["Residuo de maná potente"] = {
1219354,
1223313,
},
["Aterrizaje ígneo"] = {
1219366,
1252548,
},
["Añadir chimenea tallada en piedra ornamental"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Cohetes de chatarra"] = {
1219384,
1219385,
1219386,
},
["Revancha de los peces"] = {
1219391,
1219398,
},
["Desplome de pez"] = {
1219393,
1219395,
},
["Lanzar hacia arriba"] = {
1219404,
},
["Baba babeante"] = {
1219405,
},
["Vínculo de maestro de bestias"] = {
1219416,
1219417,
},
["Aleaciones de baja entropía"] = {
1219430,
},
["Holding Kaja Pack [DNT]"] = {
1219431,
},
["Trasladando"] = {
1219433,
1295815,
1296557,
1296559,
1296560,
1300515,
1300523,
},
["Resaltar pruebas"] = {
1219435,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Incendiarios"] = {
1219438,
1219442,
1219445,
1219446,
1219447,
1219448,
},
["Matrices manifiestas"] = {
1219449,
1219450,
1219459,
1226752,
},
["[DNT] Diruj Void Glass Explode"] = {
1219451,
},
["¡Fuera de aquí!"] = {
1219452,
1220604,
},
["Holding Potion [DNT]"] = {
1219453,
},
["[DNT] Dismount Jump Charge"] = {
1219456,
},
["Recomendación del chef"] = {
1219458,
},
["KCtP: Arrive at Arathi [DNT]"] = {
1219460,
},
["Cosmetic - Sleep Zzz (Breath)"] = {
1219463,
},
["Evento repetible - Dúos despiadados - Cartel de zepelín"] = {
1219464,
},
["Holding Bomb Up [DNT]"] = {
1219469,
},
["Goblin Hold KajaCola [DNT]"] = {
1219473,
1224479,
1224542,
},
["Bomba de \"conocimiento\""] = {
1219477,
},
["Garras de falla"] = {
1219482,
1219535,
},
["[DNT]Disapproval of the Crowd"] = {
1219489,
1219490,
},
["Beber moco"] = {
1219492,
1219497,
},
["VFX"] = {
1219495,
1259912,
1264103,
},
["Weapons Visual [DNT]"] = {
1219498,
},
["Cancelar conversación del recorrido"] = {
1219502,
},
["Revolution Waiver [DNT]"] = {
1219525,
},
["Impresionante"] = {
1219527,
},
["[DNT]Chromatic Dragon Sleep Aura"] = {
1219530,
},
["Salva erradicadora"] = {
1219531,
1219532,
1219605,
1219607,
1219611,
1229387,
1229761,
1229762,
1241142,
1249211,
},
["Jabalina vinculadora"] = {
1219536,
1219537,
1219704,
1220671,
1220691,
1221542,
1221544,
1221561,
1221562,
1231852,
1234857,
1234860,
1236126,
1236130,
1239487,
1244459,
},
["Golpe de distorsión"] = {
1219542,
1220384,
1220386,
1220390,
1220427,
1220468,
1227137,
1227142,
1227144,
1227148,
1227152,
1227900,
1227918,
1228501,
1239281,
1240810,
1242061,
1242085,
},
["Lanzamiento inverso: Desafío"] = {
1219546,
},
["[DNT] Challenge"] = {
1219547,
},
["Repeatable Event - Dastardly Duos - Spotlight - Bunny"] = {
1219556,
},
["[DNT] Achievement Disqualified"] = {
1219559,
},
["Act 1 - Q05 - Stay Awhile RP Chat Bubble [DNT]"] = {
1219560,
},
["Corporeizar"] = {
1219561,
},
["[DNT] Void Dissolve Out 3 sec"] = {
1219562,
},
["[DNT] Void Power Tracker"] = {
1219564,
},
["[DNT] Void Power - Summon Missile"] = {
1219565,
},
["[DNT] Void Power - On Death, Cast Summon X(Points) Times"] = {
1219582,
},
["[DNT] Void Power - Target Creature Dest"] = {
1219583,
},
["<DNT> Package"] = {
1219589,
},
["Rastro de códice entintado"] = {
1219592,
},
["[DNT] Void Power Credit"] = {
1219593,
},
["[DNT] Void Power Visual"] = {
1219594,
},
["<DNT> Delay"] = {
1219595,
1219621,
1219622,
1219624,
1219695,
1220726,
1226751,
},
["[DNT] Void Power - Summon Void Orb"] = {
1219596,
},
["Revés abisal"] = {
1219598,
1219599,
},
["Bocinazo"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Ampliado por Ve'nari"] = {
1219606,
1219610,
1219615,
1219625,
},
["Botón de salida de emergencia"] = {
1219608,
},
["Tirón de garfio"] = {
1219612,
1251320,
},
["11.2.9 - Housing Endeavors - Gather Dragon Isles - (JKM)"] = {
1219619,
},
["Patasuave desaliñado"] = {
1219626,
},
["Compañero del libro de hechizos"] = {
1219629,
1303857,
},
["[DNT] Summon Broodlings"] = {
1219635,
},
["[DNT] Send Event: Q04a+b Accepted"] = {
1219644,
},
["Golpe de revés contra el objetivo"] = {
1219645,
1219649,
},
["[DNT] Cosmetic - Chair Missile"] = {
1219651,
},
["[DNT] Cosmetic - Lightning Strike"] = {
1219654,
},
["Trago \"ignífugo\""] = {
1219656,
},
["Abandon Accept - Flying Segment"] = {
1219659,
},
["[DNT] NI Underway"] = {
1219660,
},
["Refresco \"antidescargas\""] = {
1219665,
},
["Teletransporte a campamento"] = {
1219666,
},
["[DNT] AICast - Stabilizing"] = {
1219668,
},
["Fuera de rumbo"] = {
1219672,
},
["Summon Lash'ir [DNT]"] = {
1219677,
},
["Maintain Summon: Lash'ir [DNT]"] = {
1219681,
},
["[DNT] Delayed Zone Aura Updater"] = {
1219683,
},
["Soberbia"] = {
1219684,
1219685,
1219690,
},
["Autómata activado"] = {
1219687,
1223364,
},
["Leyenda de la piedra angular conseguida"] = {
1219688,
},
["Fail - Visual [DNT]"] = {
1219689,
},
["Fail - Message [DNT]"] = {
1219691,
},
["Enter Phase Diving"] = {
1219692,
},
["<DNT> Start Task"] = {
1219694,
},
["[DNT] NI - Desolace"] = {
1219697,
},
["Bajo su poder"] = {
1219699,
},
["Exit Phase Diving"] = {
1219701,
1233909,
},
["Port to Camp (visual on porter)"] = {
1219702,
},
["Cabra de montar negra moteada"] = {
1219705,
},
["Iniciar a Arthas"] = {
1219709,
1285801,
},
["Repeatable Event - Dastardly Duos - Port to Camp (prompt)"] = {
1219714,
},
["Ataque sin arma"] = {
1219715,
1248474,
},
["Colisión frontal"] = {
1219717,
},
["Celeridad azur"] = {
1219723,
},
["Buscando..."] = {
1219725,
},
["Custodio Om"] = {
1219730,
1219735,
},
["Act 2 - Q03 - Devouring Seeker - Searching for Enemies 01 [DNT]"] = {
1219734,
},
["Trigger KC after delay [DNT]"] = {
1219738,
},
["[DNT] Cancel Play Scene due to mountup"] = {
1219739,
},
["Caída del Vacío"] = {
1219746,
1253304,
1256301,
1256302,
1256322,
1258880,
1258881,
1258882,
1258883,
1266786,
1269160,
},
["[DNT] Scattered Rubbish"] = {
1219750,
1219765,
},
["Tim's Test Aoe Spell"] = {
1220373,
},
["11.2.7 - Horde Housing District - Test Endeavor - Reset Gather Quest - (JKM)"] = {
1220374,
},
["Distrayendo"] = {
1220376,
1220377,
},
["[DNT] Warrant Flyer"] = {
1220378,
1220383,
1220387,
1221185,
1222132,
},
["Revés cristalino"] = {
1220379,
1227542,
},
["Fire Bolt (DNT)"] = {
1220380,
},
["[DNT] Energy"] = {
1220385,
1228866,
1230196,
1305046,
},
["Revelación caótica"] = {
1220388,
1220389,
1220393,
},
["ChoCo'late caliente"] = {
1220391,
},
["Revés fragmentador"] = {
1220394,
1220395,
1227376,
1239848,
},
["[DNT] Piloting Scouting Creature - Maintain"] = {
1220402,
1231304,
},
["[DNT] Piloting Scouting Creature - Summon"] = {
1220403,
1231306,
},
["[DNT] Override Name: Brave Revolutionary"] = {
1220404,
},
["[DNT] Override Name: Darkfuse Riotsquasher"] = {
1220405,
},
["[DNT] Piloting Scouting Creature - Flight Aura"] = {
1220412,
},
["Turbocargado"] = {
1220413,
1220871,
},
["Cosmetic - Frozen Anim Book Read, top only"] = {
1220414,
},
["Turboactivación"] = {
1220415,
},
["[DNT] Return to Locus Point"] = {
1220417,
},
["Ethereal Anim Replacement [DNT]"] = {
1220440,
},
["Repeatable Event - Dastardly Duos - Gravestone"] = {
1220444,
},
["[DNT] Bag Counter - Purple"] = {
1220450,
},
["[DNT] Bag Counter - Green"] = {
1220455,
},
["[DNT] Bag Counter - Blue"] = {
1220458,
},
["Meteoro de Vacío"] = {
1220469,
1220484,
},
["Basura pútrida de maestro chatarrero"] = {
1220481,
1220483,
},
["Asalto sobrecargado"] = {
1220482,
1220485,
},
["Protocolo: purga"] = {
1220487,
1220489,
1220512,
1220553,
1220554,
1220555,
1220589,
1220610,
1220618,
1220981,
1220982,
1224074,
1224205,
1224282,
1224296,
1224305,
1224420,
1228077,
},
["Desvalijador del Cártel Xy"] = {
1220493,
},
["Edificio en erupción"] = {
1220494,
1220500,
},
["Cancelar burbujas de Forjaz"] = {
1220495,
},
["Cancelar burbujas de Orgrimmar"] = {
1220504,
},
["Brutalidad aullante"] = {
1220506,
},
["¡Golpazo abisal!"] = {
1220508,
1220644,
},
["Spellbook Death Replacement (DNT)"] = {
1220509,
},
["[DNT] Quest - Delay Aura"] = {
1220522,
},
["Añadir muro estrecho interior de Orgrimmar"] = {
1220524,
},
["Añadir umbral interior de Orgrimmar"] = {
1220525,
},
["Añadir muro interior de Orgrimmar"] = {
1220526,
},
["Escena de la línea temporal: Más sangre negra"] = {
1220527,
},
["[DNT] Z2 Quest Accept"] = {
1220528,
},
["[DNT] Timer - Pause Aura"] = {
1220530,
},
["Demasiados"] = {
1220531,
1220590,
},
["Bomba de racimo inestable"] = {
1220541,
1220544,
1220549,
1220551,
1221224,
1228266,
},
["[DNT] RDDelve: Teleport"] = {
1220547,
},
["[DNT] RDDelve: Fade to Black"] = {
1220548,
},
["[DNT] Apply Stacking Buff - Monsters Only"] = {
1220569,
},
["Atiborrado con discordia"] = {
1220570,
1220572,
},
["[DNT] Apply Void Power Tracking Buff - Players Only"] = {
1220571,
},
["[DNT] Void Power Applicator"] = {
1220573,
1266007,
},
["Añadir pilar interior redondo de Orgrimmar"] = {
1220575,
},
["Añadir pilar interior cuadrado de Orgrimmar"] = {
1220576,
},
["Desafiar a Torentia"] = {
1220583,
},
["Hacia Las Estepas Ardientes"] = {
1220587,
},
["[DNT] Debug - Empty Amp Power"] = {
1220593,
},
["Cancel Activation Auras [DNT]"] = {
1220597,
},
["Añadir pilar interior de Ventormenta"] = {
1220599,
},
["Añadir muro estrecho interior de Ventormenta"] = {
1220600,
},
["Añadir muro interior de Ventormenta"] = {
1220601,
},
["Añadir umbral interior de Ventormenta"] = {
1220603,
},
["Act 2 - Q07 - Portation Tag Area Trigger [DNT]"] = {
1220607,
},
["Consumir sigilo"] = {
1220609,
1220766,
},
["Poder bronce"] = {
1220615,
},
["Recogió poción"] = {
1220616,
},
["[DNT] Torentia Key Cosmetic"] = {
1220619,
},
["Lata de amperios"] = {
1220620,
},
["Botella de invisibilidad"] = {
1220621,
1234058,
},
["Consumir sigilo de Torentia"] = {
1220622,
},
["11.1 Raid - Undermine - Boss - Arena - Mechasaur - Sound Crusher"] = {
1220628,
},
["11.1.5 Repeatable Event - Dastardly Duos - Potion - Goblet"] = {
1220629,
},
["Kill Credit Timer 03 [DNT]"] = {
1220631,
},
["M.A.G.N.O. Spawn [DNT]"] = {
1220633,
},
["Channel: Cosmic Void Beam to Target Control Metal [DNT]"] = {
1220634,
},
["Escaneo de identidad"] = {
1220636,
1220638,
1220709,
1223908,
},
["Clon de identidad"] = {
1220639,
},
["Desgarrado por el Vacío"] = {
1220640,
},
["Piedras angulares resistentes"] = {
1220643,
},
["Marcado para reciclaje"] = {
1220648,
},
["Arenas del tiempo horripilantes"] = {
1220660,
1220661,
1220690,
1232931,
},
["Lealtad corrupta"] = {
1220663,
},
["Embate sobrecargado"] = {
1220664,
1220665,
},
["Flamestrike [DNT]"] = {
1220667,
1220673,
},
["[DNT] Cosmetic Weapon Enchant"] = {
1220676,
},
["Recogió comida solicitada"] = {
1220681,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 01"] = {
1220682,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 02"] = {
1220688,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 03"] = {
1220689,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 01"] = {
1220692,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 02"] = {
1220695,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 03"] = {
1220696,
},
["[DNT] Eject Tarbonara"] = {
1220698,
},
["[DNT] Eject Landro"] = {
1220699,
1221737,
},
["[DNT] Eject End Ping"] = {
1220705,
},
["[DNT] Cosmetic Broker Nervous"] = {
1220710,
},
["[DNT] Undermine: Play IGC"] = {
1220713,
},
["[DNT] Teleport High Roller Suite"] = {
1220718,
},
["Add Decor 533 To Storage"] = {
1220719,
},
["Add Decor 534 To Storage"] = {
1220721,
},
["Add Decor 535 To Storage"] = {
1220724,
},
["Add Decor 536 To Storage"] = {
1220725,
},
["Glifo arcano volátil"] = {
1220727,
},
["Act 2 - Q08 - Cancel Quest Auras by Label [DNT]"] = {
1220728,
},
["Piedra de hogar explosiva"] = {
1220729,
},
["Scene Delay [DNT]"] = {
1220730,
1229054,
},
["[DNT] Devouring Host - Control Metalled"] = {
1220734,
1233171,
1233202,
1252514,
1278076,
1279587,
},
["Revivificación misteriosa"] = {
1220736,
},
["[DNT] Singed"] = {
1220737,
},
["Barrera abrumadora"] = {
1220739,
1220755,
1220758,
1221107,
},
["El Reciclador"] = {
1220752,
1220757,
1221313,
},
["Oso equipado"] = {
1220753,
},
["Torq para llevar"] = {
1220759,
1220760,
},
["Botes del ingeniero mecánico"] = {
1220761,
},
["[DNT] Cool Move"] = {
1220762,
1232022,
},
["Detonación de mente maestra"] = {
1220763,
},
["Flarendo para llevar"] = {
1220767,
1220768,
},
["RP Chat Bubble on Gazlowe MBB"] = {
1220771,
},
["Invocar señor vil"] = {
1220773,
},
["[DNT] Terminas Scry"] = {
1220774,
},
["Resisting Vesheen's Power - Send Event for Assist Arator Boss Whisper [DNT]"] = {
1220775,
},
["[DNT] Terminas Trap - Jump"] = {
1220778,
},
["Esposas bomba con bloqueo automático"] = {
1220781,
1220784,
1220791,
},
["[DNT] Woozy"] = {
1220782,
},
["[DNT] Terminas Trap - Teleport + Credit"] = {
1220783,
},
["<DNT> Valid for Rewards"] = {
1220785,
},
["Cofre de propinas previsibles por convención social"] = {
1220786,
},
["Cofre de propinas generosas"] = {
1220787,
},
["Cofre de propinas extravagantes"] = {
1220789,
},
["Act 2 - Q08 - Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220793,
},
["<DNT> Delay Procedural"] = {
1220794,
},
["<DNT> Delay T3"] = {
1220795,
},
["<DNT> Delay T4"] = {
1220796,
},
["<DNT> Delay T5"] = {
1220797,
},
["<DNT> Delay T6"] = {
1220798,
},
["<DNT> Delay T7"] = {
1220799,
},
["<DNT> Delay T8"] = {
1220800,
},
["<DNT> Delay T9/16"] = {
1220801,
},
["<DNT> Delay T10"] = {
1220802,
},
["<DNT> Delay T11"] = {
1220803,
},
["<DNT> Delay T12"] = {
1220804,
},
["<DNT> Delay T13"] = {
1220805,
},
["<DNT> Delay T14"] = {
1220806,
},
["[DNT] Toolbox Thrown"] = {
1220807,
1220831,
},
["<DNT> Delay T17"] = {
1220808,
},
["<DNT> Delay T18"] = {
1220809,
},
["<DNT> Delay T19"] = {
1220810,
},
["<DNT> Delay T20"] = {
1220811,
},
["<DNT> Delay T22"] = {
1220812,
},
["<DNT> Delay T23"] = {
1220813,
},
["<DNT> Delay T24"] = {
1220814,
},
["<DNT> Delay T25"] = {
1220816,
},
["<DNT> Delay T26"] = {
1220817,
},
["<DNT> Delay T27"] = {
1220818,
},
["<DNT> Delay T28"] = {
1220819,
},
["<DNT> Delay T30"] = {
1220820,
},
["<DNT> Delay T32"] = {
1220821,
},
["<DNT> Delay T33"] = {
1220822,
},
["<DNT> Delay T34"] = {
1220823,
},
["<DNT> Delay T36"] = {
1220824,
},
["<DNT> Delay T37"] = {
1220825,
},
["<DNT> Delay T38"] = {
1220826,
},
["<DNT> Delay T39"] = {
1220827,
},
["<DNT> Delay T40"] = {
1220828,
},
["Tasa del buscador"] = {
1220833,
1220837,
1220838,
1220839,
},
["Cangrebum"] = {
1220834,
},
["Reorientador de tuberías de El Gallagio"] = {
1220840,
},
["Fallo de controles"] = {
1220846,
},
["Act 2 - Q08 - Cancel Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220852,
},
["Ácaro de los desperdicios hambriento"] = {
1220857,
},
["Eliminar apariencia de jugador"] = {
1220860,
},
["[DNT] Teleport Aquarium"] = {
1220861,
},
["RP Chat Bubble on Grimla VAU"] = {
1220863,
},
["[DNT] Arena Force Reaction - Unfriendly"] = {
1220865,
},
["T.C.E.H.T."] = {
1220870,
1221183,
},
["Conflagración misteriosa"] = {
1220872,
},
["[DNT] Player in Arena"] = {
1220875,
},
["[DNT] High Stacks"] = {
1220878,
},
["[DNT] Med Stacks"] = {
1220879,
},
["[DNT] Low Stacks"] = {
1220880,
},
["[DNT] Incorporeal"] = {
1220887,
1299285,
},
["Tajo con salto"] = {
1220889,
},
["Descarga sistémica misteriosa"] = {
1220895,
},
["Descarga sistémica"] = {
1220896,
},
["Act 2 - Q09 - Stay Awhile RP Chat Bubble [DNT]"] = {
1220898,
},
["[DNT] Ready Spellcast"] = {
1220964,
1252369,
1252370,
1252371,
},
["[DNT] Void Craft"] = {
1220974,
1251803,
},
["[DNT] Attack Barge"] = {
1220975,
},
["Add Decor 562 To Storage"] = {
1220986,
},
["Piedrabum de apostador de El Gallagio"] = {
1220989,
},
["Ligado a la Escarcha misterioso"] = {
1220992,
},
["Ligado a la Escarcha"] = {
1220993,
},
["[DNT] Attack Barge - Periodic"] = {
1220995,
},
["[DNT] Holiday Hat"] = {
1221003,
1221004,
1221009,
},
["RP Chat Bubble on Soul-Scribe [DNT]"] = {
1221005,
},
["Fragmentos de temblor misteriosos"] = {
1221007,
},
["Fragmentos de temblor"] = {
1221008,
},
["Soul-Scribe Stay Awhile Heard [DNT]"] = {
1221011,
},
["Fragmento de temblor"] = {
1221014,
},
["Canalizar: haz Arcano hacia el objetivo"] = {
1221015,
1252706,
1270441,
},
["Canalizar: Capturar Sombra con Arcano"] = {
1221018,
1239085,
},
["Add Decor 64 To Storage"] = {
1221019,
},
["Add Decor 61 To Storage"] = {
1221020,
},
["Add Decor 63 To Storage"] = {
1221021,
},
["Add Decor 65 To Storage"] = {
1221022,
},
["Canalizar: Imbuir zona con Arcano"] = {
1221023,
},
["Prisión etérea capturada"] = {
1221024,
},
["Act 2 - Q10 - Maw Gateway used 04 - Clone Arator in the Maw [DNT]"] = {
1221025,
},
["Marca de tormenta de Fuego"] = {
1221028,
},
["Don't Follow Me (DNT)"] = {
1221038,
},
["Despawn Self [DNT]"] = {
1221043,
},
["Clear Quest [DNT]"] = {
1221045,
1221046,
1221047,
1221048,
1221406,
1244513,
},
["Act 2 - Q10 - Maw Gateway used 03 - Detect PC Movement Aura [DNT]"] = {
1221049,
},
["[DNT] Legion Remix Off"] = {
1221053,
},
["[DNT] Rest - Boar"] = {
1221054,
},
["[DNT] Attack Barge - Impact"] = {
1221055,
},
["Pérdida de paquetes de 6 Kaja'Colas"] = {
1221059,
},
["Act 2 - Q08 - Arator - Spawn E - Ready2H State w/Observer Condition [DNT]"] = {
1221062,
},
["[DNT] Create Shirt"] = {
1221538,
},
["11.2 K'aresh - Campaign - Ch3 - Q6b - Wastelander Camp - Energy Pylon - VFX (MDE)"] = {
1221064,
},
["11.1.5 Repeatable Events - Dastardly Duos - Send Mailer"] = {
1221066,
},
["Zap Visual"] = {
1221067,
},
["Act 2 - Q10 - Maw Gateway 01 - AICast [DNT]"] = {
1221068,
},
["Act 2 - Q10 - Maw Gateway 03 - Dummy After Teleport Visual [DNT]"] = {
1221070,
},
["<DNT> Cancel Crate Carrying"] = {
1221072,
},
["Conversación de confirmación de cotilleo"] = {
1221077,
},
["Sistema de tránsito Extremo"] = {
1221078,
1221102,
1221138,
},
["Barniz preciado de conquistador"] = {
1221088,
},
["Laca preciada de conquistador"] = {
1221091,
},
["Desangrándose"] = {
1221097,
},
["Seducir"] = {
1221101,
},
["Lintel Sprocket Cosmetic"] = {
1221108,
},
["[DNT] Rolling Rubbish"] = {
1221109,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 99 (spell)"] = {
1221111,
},
["Desmontar piñón de dintel"] = {
1221112,
},
["Hamburguesa de ternera"] = {
1221113,
},
["Pez gambero \"desafiante\""] = {
1221114,
},
["11.1.5 Repeatable Event - Dastardly Duos - Eat Food 3 (Hot Dog)"] = {
1221115,
},
["Anca suculenta"] = {
1221116,
},
["Tarta de un fan"] = {
1221117,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 98 (spell)"] = {
1221125,
},
["[DNT]Machine go Melee"] = {
1221127,
},
["[DNT]time to spawn melee"] = {
1221128,
},
["[DNT]time to spawn range"] = {
1221129,
},
["K'arroc esplendoroso"] = {
1221132,
},
["[DNT] Food Destroyed Credit"] = {
1221140,
},
["Fango ritual resonante"] = {
1221145,
},
["Eco de fango"] = {
1221146,
1221151,
},
["[DNT] Captive Freed"] = {
1221148,
},
["Llevarte herradura"] = {
1221153,
1221157,
1221158,
1221159,
},
["Prototipo de A.S.M.R."] = {
1221155,
},
["Arena giratoria"] = {
1221161,
1221164,
1221165,
},
["Metamorphosis Duration"] = {
1221169,
},
["Buena mano con las plantas"] = {
1221172,
1270565,
},
["Mensajes de piñón de dintel"] = {
1221175,
},
["Herradura maldita"] = {
1221176,
},
["[DNT] Dummy: Ping Spell"] = {
1221177,
},
["[DNT] Sewers: Threat Drop"] = {
1221178,
},
["[DNT] Sewers: Blocker Aura"] = {
1221182,
},
["Oleada de sabiduría misteriosa"] = {
1221184,
},
["Flema oscura"] = {
1221186,
},
["Mazmorra de temporada"] = {
1221188,
},
["Evento repetible - Dúos despiadados - Puntuación - Durante la pelea"] = {
1221189,
},
["RP Chat Bubble on Arator [DNT]"] = {
1221193,
1261227,
},
["[DNT] Rapid Fire"] = {
1221197,
1221198,
},
["[DNT] Win"] = {
1221201,
1253290,
},
["Equipo de seguridad de Zo'kita"] = {
1221202,
1221271,
1221273,
},
["[DNT] Get Ready"] = {
1221203,
1221204,
},
["Aura de escalado de Midnight"] = {
1221208,
},
["Arena Approach RP - Gorilla [DNT]"] = {
1221209,
},
["Arena Approach RP - Mecha [DNT]"] = {
1221210,
},
["Arena Approach Visual - Sky Darken [DNT]"] = {
1221211,
},
["[DNT] Show Temp Houses Housing"] = {
1221218,
},
["Activando al Sr. EXPLORADOR DE PROFUNDIDADES"] = {
1221220,
},
["Ping Aggro (DNT)"] = {
1221229,
1238237,
1244207,
1246620,
1249283,
1249320,
1270884,
1286466,
},
["Monstruo..."] = {
1221232,
},
["La Tejedora"] = {
1221233,
1238123,
1259730,
},
["El general"] = {
1221234,
1238125,
1259734,
},
["El visir"] = {
1221235,
1238126,
1259735,
},
["Mención honorífica de los Hilos Cortados"] = {
1221237,
1238127,
1259728,
},
["Misión del mundo de Minahonda"] = {
1221239,
},
["[DNT] Debug - Blowout Knockback"] = {
1221240,
},
["Embestida tormentosa"] = {
1221241,
1221242,
1221246,
1221247,
1221258,
},
["Escudo forjador"] = {
1221243,
},
["Traveling Gold 05 (DNT)"] = {
1221245,
},
["Add Phase Capacitor (DNT)"] = {
1221249,
},
["Add Arcane Filter (DNT)"] = {
1221252,
},
["Add Quad-lateral Bypss System (DNT)"] = {
1221253,
},
["Add Screws (DNT)"] = {
1221254,
},
["[DNT] Ethereal Barrel"] = {
1221257,
},
["Trigger Remove Phase (DNT)"] = {
1221263,
},
["Expedicionario de Minahonda"] = {
1221265,
},
["Jefes del mundo"] = {
1221269,
},
["Recoger fruta de Zo'kita"] = {
1221279,
},
["Evento repetible - Dúos despiadados - Puntuación - Tras pelea, bonus"] = {
1221280,
},
["Trigger Remove Filter  (DNT)"] = {
1221303,
},
["Trigger Remove Bypass  (DNT)"] = {
1221304,
},
["Trigger Remove Screw (DNT)"] = {
1221305,
},
["Trigger Arcane Filter Visual (DNT)"] = {
1221306,
},
["Trigger Bypass Visual (DNT)"] = {
1221307,
},
["Argollas de tobillo en el aire"] = {
1221308,
},
["Flying High [DNT]"] = {
1221310,
},
["Trigger Screw Visual (DNT)"] = {
1221311,
},
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Biohuella I"] = {
1221350,
1221397,
1221398,
},
["Electric Missile [DNT]"] = {
1221351,
},
["Canalizar: haz de Vacío hacia el objetivo"] = {
1221352,
1237344,
1245876,
1253987,
1258135,
},
["Indumentaria: El más listo del pueblo"] = {
1221358,
},
["Lavado recientemente"] = {
1221374,
},
["Ficha con licencia de El Gallagio"] = {
1221381,
},
["Cajón de suministros de Minahonda"] = {
1221382,
},
["[DNT] Undermine Countdown Widget"] = {
1221387,
},
["Biohuella II"] = {
1221399,
1221400,
},
["Vínculo de clamavacío"] = {
1221401,
1221411,
},
["Cosmetic Cast [DNT]"] = {
1221412,
},
["Smoking [DNT]"] = {
1221419,
},
["[DNT] Summon Warp Stalkers"] = {
1221423,
1221424,
1221425,
},
["Voy a tener suerte"] = {
1221429,
1243749,
},
["[DNT] Ping Barge for Damage"] = {
1221436,
},
["[DNT] Barge Damage Self"] = {
1221438,
},
["[DNT] Spawn H 2 loop"] = {
1221442,
},
["Indumentaria: El más espabilado del pueblo"] = {
1221443,
},
["Indumentaria: El más apañado del pueblo"] = {
1221444,
},
["Indumentaria: El más duro del pueblo"] = {
1221445,
},
["[DNT] Player is Drifting"] = {
1221447,
},
["Canalizando Escarcha"] = {
1221449,
1303852,
},
["[DNT] Spawn Unbound Soul"] = {
1221450,
},
["Guard Cleanup [DNT]"] = {
1221457,
1221461,
},
["[DNT] Spawn H loop 1"] = {
1221462,
},
["[DNT] Spawn M loop 2"] = {
1221463,
},
["Quesorpresa conocerte"] = {
1221472,
},
["[DNT] Feed Rat"] = {
1221473,
},
["Oleada k'areshi"] = {
1221478,
1239229,
1242857,
},
["[DNT] Destroy Documents Visual"] = {
1221481,
1221482,
},
["[DNT] Arcing Energy"] = {
1221485,
1221615,
},
["[DNT] Bronze Orb - Loot"] = {
1221489,
},
["[DNT] Create Vigor Orb"] = {
1221505,
1221506,
},
["[DNT] Create Bronze Orb"] = {
1221508,
1221509,
1235853,
1235854,
},
["Aura de jugador de Historias de leyenda"] = {
1221512,
},
["[DNT] Drop Loot"] = {
1221513,
1235849,
},
["¡Bebe!"] = {
1221516,
},
["Género fluido"] = {
1221521,
},
["Hobgoblinización"] = {
1221522,
},
["[DNT] Q04a + b Accepted - Send Event"] = {
1221523,
},
["Modo rata"] = {
1221524,
},
["Cosmetic Aura [DNT]"] = {
1221525,
},
["Ritual errático"] = {
1221532,
1221533,
1221536,
1244414,
1244415,
1244468,
1291762,
1291763,
},
["[DNT] Voluntary Barge Exit"] = {
1221537,
},
["Scrubbing Floor (w/ brush + bubbles) (Elf)"] = {
1221539,
},
["Lodo malo"] = {
1221543,
},
["Despawn Timer [DNT]"] = {
1221545,
},
["Ametrallamiento de alma"] = {
1221556,
1221558,
1221559,
1236385,
},
["Black Blood Hold [DNT]"] = {
1221557,
},
["Maraña de alma"] = {
1221563,
1221565,
1236327,
1236376,
},
["[DNT] Ejection"] = {
1221564,
},
["Ping Grimla [DNT]"] = {
1221568,
1221570,
},
["[DNT] - Dummy"] = {
1221608,
},
["Vigor infinito"] = {
1221613,
1250231,
},
["[DNT] Ready for Clone"] = {
1221616,
},
["Despertar hongos"] = {
1221622,
1221756,
1221758,
1221901,
1300034,
1300035,
},
["Champiñín"] = {
1221639,
},
["Presentando la prueba."] = {
1221643,
},
["Frenesí fúngico"] = {
1221644,
},
["Alleria Shoot [DNT]"] = {
1221663,
},
["[DNT] Spawn FX"] = {
1221673,
},
["Salto de cazador"] = {
1221676,
},
["Lanza de aguja de Luz"] = {
1221677,
1221678,
1221692,
1221696,
1221705,
1221706,
1221748,
},
["Salto de acechador lejano"] = {
1221679,
1222183,
1229369,
},
["[DNT] Visual - Projection"] = {
1221681,
},
["Onboarding Training Spell Grants Kill Credit (DAS)"] = {
1221682,
},
["Presentar prueba"] = {
1221683,
},
["Tanque triturador de emprendimiento"] = {
1221694,
},
["Ping Ethereals [DNT]"] = {
1221711,
},
["Tiroañublo"] = {
1221717,
},
["[DNT] Root"] = {
1221718,
1231835,
1252880,
1256112,
},
["Reparando transfigurador"] = {
1221719,
},
["Onboarding Training Spell Starts Convo (DAS)"] = {
1221723,
},
["Catalogar"] = {
1221738,
},
["[DNT] Vehicle Ejection Visual"] = {
1221740,
1221741,
1221743,
1221744,
1221752,
},
["[DNT] Spawn Visuals - Swarmer"] = {
1221767,
1300030,
},
["Monada"] = {
1221768,
},
["Entrega de cajón"] = {
1221775,
},
["Puño pútrido"] = {
1221781,
1222289,
},
["Pústulas detonantes"] = {
1221787,
1222278,
1281443,
},
["Lanzavirotes bendito por el sol"] = {
1221809,
1221810,
1221811,
1221812,
1221816,
1259676,
},
["Onboarding Training Spell Applies Invisible Buff (DAS)"] = {
1221814,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - High"] = {
1221822,
1227337,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - High"] = {
1221827,
1227336,
},
["Evento repetible - Dúos despiadados - Confirmar inicio de cuenta atrás"] = {
1221842,
},
["Evento repetible - Dúos despiadados - Iniciar cuenta atrás"] = {
1221846,
},
["Llevarte silla de montar"] = {
1221859,
},
["[DNT] Hitstop Knockback"] = {
1221864,
},
["[DNT] Hitstop"] = {
1221865,
},
["Black Hole [DNT]"] = {
1221876,
},
["Llevarte bolsa"] = {
1221879,
},
["Equipo de jinete de lobos ajado"] = {
1221899,
},
["Potenciador del Vacío"] = {
1221908,
},
["Investigar alfombra"] = {
1221920,
},
["Mug'Zee"] = {
1221941,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Mid"] = {
1221952,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Mid"] = {
1221953,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Low"] = {
1221954,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Low"] = {
1221955,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Car Alarm"] = {
1221959,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Car Alarm"] = {
1221960,
},
["Seta detonante"] = {
1221965,
1221974,
1286106,
},
["Y condenar"] = {
1221973,
},
["Llamada de setas"] = {
1221990,
},
["Rebote de espora"] = {
1222006,
1222011,
1222037,
1222124,
1222272,
},
["Self Ultra-Slow"] = {
1222022,
},
["Atuendo del mapache de los bosques"] = {
1222040,
},
["Atuendo de los bosques del lobo gris"] = {
1222041,
},
["Atuendo del zorro presto"] = {
1222043,
},
["Atuendo del zorro de Gilneas"] = {
1222045,
},
["Púa cósmica"] = {
1222085,
},
["Vides purulentas"] = {
1222088,
1222091,
1222122,
1222125,
},
["Arremetida abisal"] = {
1222098,
1222100,
1222103,
1222105,
1241224,
1241355,
1296901,
1298673,
},
["Tornado arcoíris"] = {
1222126,
1222128,
1222131,
1222133,
1222152,
},
["Parras aviesas"] = {
1222129,
},
["Sueño de fauna de distrito residencial de la Horda"] = {
1222146,
},
["Lógica"] = {
1222154,
},
["Comida de fauna de distrito residencial de la Horda"] = {
1222156,
},
["Trabajo de fauna de distrito residencial de la Horda"] = {
1222157,
},
["Destello de imagen de prueba"] = {
1222170,
},
["[DNT] See Sky Rings"] = {
1222174,
},
["[DNT] No Sky Rings"] = {
1222175,
},
["Pústulas putrefactas"] = {
1222176,
1222284,
},
["Disfrutando de comida gratis"] = {
1222178,
},
["Check Bind (DNT)"] = {
1222186,
},
["Cólera del Devorador"] = {
1222232,
1224005,
1226269,
1226330,
1226367,
1226539,
1226768,
1245575,
1245578,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Distant Horns"] = {
1222252,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Distant Horns"] = {
1222253,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Tire Skid"] = {
1222257,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Tire Skid"] = {
1222258,
},
["Crecimiento esporádico"] = {
1222264,
1222279,
1222513,
1295050,
},
["Vínculo salvaje"] = {
1222265,
},
["[DNT] Visual Hit React"] = {
1222267,
},
["¡Tocar el claxon!"] = {
1222275,
1223284,
1223285,
1223287,
1223288,
1223289,
},
["Nubespora"] = {
1222286,
1222306,
1243167,
1243169,
1263307,
},
["Ritual fúngico"] = {
1222311,
1222316,
1222353,
1222405,
},
["Torrente inestable"] = {
1222329,
},
["<DNT> Delay T15"] = {
1222340,
},
["Machaque podrido"] = {
1222352,
1222368,
1222369,
},
["Parapente a cohete reacondicionado"] = {
1222357,
1222358,
},
["Cancel Stormwind TP (DNT)"] = {
1222359,
},
["Check Mount (DNT)"] = {
1222363,
1248597,
},
["Provocar a trepador"] = {
1222371,
1222382,
1222519,
},
["¡Tómate un respiro!"] = {
1222380,
1222381,
1222745,
},
["Idle: Ready1H"] = {
1222384,
},
["Envíos y Portes: Prueba de tiempo"] = {
1222388,
},
["Envíos y Portes: Racha de trabajos"] = {
1222389,
},
["Mandamás: Mug'Zee"] = {
1222408,
1225932,
},
["Hongo"] = {
1222409,
},
["Flema infestada"] = {
1222470,
},
["Success Heal [DNT]"] = {
1222489,
},
["Seta de calamidad detonante"] = {
1222495,
},
["Fuga de líquido"] = {
1222510,
1222514,
1222515,
},
["Parada de pintura"] = {
1222534,
},
["Bofetada de zarcillo"] = {
1222539,
},
["Cosmetic - Chef Hat (Cockroach) [DNT]"] = {
1222544,
},
["Setas catapum"] = {
1222566,
1222586,
1222594,
},
["NUEVA patata caliente goblin"] = {
1222622,
1222637,
},
["Zarpa descomunal"] = {
1222642,
},
["Seta catapum"] = {
1222654,
1222661,
},
["[DNT] Broker Portal Closed"] = {
1222656,
},
["Fertilización cruzada"] = {
1222684,
},
["Aura tóxica"] = {
1222692,
1222693,
1247420,
1247423,
},
["Vapuleo fúngico"] = {
1222718,
1222719,
1222730,
},
["Fight Ring [DNT]"] = {
1222725,
},
["Postura de combate desarmado"] = {
1222727,
},
["Postura de combate armado"] = {
1222733,
},
["Postura de combate mágico"] = {
1222740,
},
["Start Random Private Conversation [DNT]"] = {
1222742,
},
["Postura de combate de presa"] = {
1222744,
},
["Score Counter - 1 [DNT]"] = {
1222748,
},
["Score Counter - 2 [DNT]"] = {
1222749,
},
["Score Counter - 3 [DNT]"] = {
1222750,
},
["Contador de puntuación"] = {
1222751,
},
["Quitar punto"] = {
1222754,
},
["Cascada del Vacío"] = {
1222755,
1222756,
1222758,
1227247,
},
["Añadir punto"] = {
1222757,
},
["[DNT] Time of Day Tracker"] = {
1222781,
},
["Onboarding Training Spell Starts Convo and Kill Credit (DAS)"] = {
1222790,
},
["[DNT] Cosmetic Immune Aura"] = {
1222797,
},
["[DNT] Day Night Aura"] = {
1222798,
},
["[DNT] Day Night Aura - Day"] = {
1222799,
},
["[DNT] Day Night Aura - Night"] = {
1222801,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Engine Rev"] = {
1222825,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Engine Rev"] = {
1222826,
},
["Bobinas sobrecargadas"] = {
1222831,
1222842,
1222846,
},
["Perrito caliente desechable"] = {
1222833,
},
["Parrilla de un solo uso"] = {
1222834,
},
["Hamburguesa desechable"] = {
1222835,
1224444,
1224445,
},
["Cajón de Minahonda"] = {
1222837,
},
["Jarra de cóctel de piña coleccionable"] = {
1222839,
},
["Pedido a medio comer"] = {
1222840,
},
["[DNT] Cosmetic Molotov"] = {
1222854,
1222855,
1222859,
1222864,
},
["<DNT> Delay T21"] = {
1222857,
},
["¡Pica glacial!"] = {
1222865,
},
["Goblin Hold KajaCola + Sit [DNT]"] = {
1222866,
},
["Conversación de escena 13 JR de tanque de guerra destruido"] = {
1222869,
},
["Corcho cohete de edición limitada"] = {
1222880,
},
["Conversación de escena 13 JR de salto de tanque de guerra"] = {
1222881,
},
["Corcho cáliz de bebida artesanal"] = {
1222884,
},
["Corcho Wellington orgánico"] = {
1222888,
},
["Inspect Wrench [DNT]"] = {
1222889,
1225622,
1225625,
},
["<DNT> Arrow to Destination - T29"] = {
1222890,
},
["<DNT> Delay T29"] = {
1222892,
},
["<DNT> Cancel Arrow to Destination - T29"] = {
1222893,
1233055,
},
["Safety Detection (DNT)"] = {
1222898,
},
["Pray [DNT]"] = {
1222900,
},
["Kill Credit: Trash Jumped On (ERW)"] = {
1222902,
},
["Jump on Trash - Proc [DNT]"] = {
1222903,
},
["Jump on Trash - Boss Emote [DNT]"] = {
1222904,
},
["Teleport - Excavation Site 9 - (DNT)"] = {
1222905,
},
["Teleport - Sidestreet Sluice - (DNT)"] = {
1222906,
},
["Blessing [DNT]"] = {
1222908,
},
["Lujuria del Vacío"] = {
1222911,
1222914,
1222927,
1255741,
1255742,
1271618,
1271644,
1271646,
1271672,
1277482,
},
["Tesoro marino"] = {
1222913,
1227082,
},
["Lujuria del Vacío agotada"] = {
1222915,
},
["Rata agarrada"] = {
1222916,
1222917,
1222918,
1222919,
1222920,
},
["Lujuria del Vacío inefable"] = {
1222921,
},
["Lujuria del Vacío envalentonada"] = {
1222926,
},
["Fragmento de éter"] = {
1222947,
},
["Sueños de Freya"] = {
1222954,
},
["Vertigicohetes de Mimiron"] = {
1222955,
},
["[DNT] Go Home"] = {
1222956,
1224953,
},
["Pascal, el perrito maravilla"] = {
1222968,
},
["Visualizador óptico armonizado con las alimañas"] = {
1222969,
},
["Establecer yelmo 01"] = {
1222973,
},
["Disfraz de múrloc verde"] = {
1222978,
},
["Disfraz de zorro gris"] = {
1222979,
},
["Disfraz de tiburón gris"] = {
1222980,
},
["Cascada de destrozos"] = {
1222999,
},
["Abrazo de K'aresh"] = {
1223000,
1227001,
},
["<DNT> Random Line"] = {
1223003,
},
["Vehículo de muerte instantánea"] = {
1223004,
},
["[DNT] Set Energy & Run Replacement"] = {
1223005,
},
["Erupción excavadora"] = {
1223006,
1223007,
1223008,
1226289,
1226290,
1226291,
1227777,
1227779,
1227789,
},
["Teletransporte a campamento (desde la cúpula)"] = {
1223011,
},
["Sobrecargar hierba imbuida"] = {
1223014,
},
["Inactividad: ReadyFL"] = {
1223015,
},
["Generic: Dest Knockback - Heavy"] = {
1223017,
},
["Pistón de salto sísmico de una sola carga"] = {
1223018,
},
["Indumentaria: Colección de Cerveza de Trueno"] = {
1223019,
},
["Tromba congelada"] = {
1223020,
1223021,
1223024,
},
["Asalto perverso"] = {
1223027,
1223029,
1223169,
},
["[DNT] Cancel Conversation!"] = {
1223028,
},
["[DNT] Broker Portal Open"] = {
1223035,
},
["Tarjeta de fidelización de El Gallagio"] = {
1223041,
},
["K'arroc con escudo del Vacío"] = {
1223044,
},
["[DNT] Personal Phase Aura"] = {
1223050,
},
["[DNT] Phase Transition - Pt 03c - Vehicle Jump Charge"] = {
1223051,
},
["[DNT] Arena Phase Transition - Begin"] = {
1223053,
},
["Esquemas detallados"] = {
1223055,
},
["Turbina Arcana"] = {
1223056,
1232673,
},
["[DNT] Terminas Void Grab"] = {
1223057,
},
["Farola"] = {
1223058,
},
["[DNT] Arena Phase Transition - IN - Alleria"] = {
1223059,
},
["Palo de golf de bolas bum"] = {
1223060,
},
["[DNT] Arena Phase Transition - IN - Alleria - Jump Charge 02"] = {
1223061,
},
["[DNT] Phase Transition - Pt 04 - Knockback from Vehicle"] = {
1223063,
},
["Fichar"] = {
1223067,
},
["[DNT] Phase Transition - OUT"] = {
1223070,
},
["[DNT]Adds Self Buff"] = {
1223074,
1223259,
},
["[DNT] Despawn Burrow"] = {
1223091,
},
["Invocar némesis"] = {
1223092,
1223094,
1223107,
},
["Rabieta devastadora"] = {
1223096,
1225203,
},
["Flor de tranquilidad"] = {
1223099,
1223101,
},
["Sanguispino"] = {
1223104,
1223135,
},
["[DNT] Bomb Explosion"] = {
1223105,
1253985,
},
["Azerraíz"] = {
1223106,
1223137,
},
["[DNT] Interrupt Transform on Combat"] = {
1223113,
},
["[DNT] Challenge Torentia Override"] = {
1223115,
},
["[DNT] Material Creation - Small"] = {
1223116,
1223117,
1223118,
1223127,
1258044,
1258053,
1258239,
1258241,
},
["[DNT] Enter Follower Dungeon"] = {
1223125,
1223241,
1228110,
},
["Hojargenta"] = {
1223129,
1223138,
},
["Poderío de Strom'kar"] = {
1223131,
},
["Lirio de maná"] = {
1223132,
1223139,
},
["Sobrecargar gólem"] = {
1223133,
1231176,
},
["[Do not use]Soul Eruption"] = {
1223134,
1223143,
1223152,
1223153,
1223199,
1223200,
1223203,
1223495,
1223502,
1225607,
1225654,
},
["Hierbas exuberantes"] = {
1223140,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Hojargenta exuberante"] = {
1223146,
},
["Flor de tranquilidad exuberante"] = {
1223148,
},
["Lirio de maná exuberante"] = {
1223149,
},
["Azerraíz exuberante"] = {
1223150,
},
["Sanguispino exuberante"] = {
1223151,
},
["Miasma entrópico"] = {
1223160,
1225327,
},
["Ira de los dioses"] = {
1223161,
1223163,
},
["Ram Racing Vehicle [DNT]"] = {
1223162,
},
["¡Corred, insensatos!"] = {
1223170,
1248358,
},
["Argucia"] = {
1223171,
1285692,
},
["Máscara ignota del némesis"] = {
1223175,
1223189,
1223195,
},
["<DNT> Hide Breakneck Icon (LQM)"] = {
1223176,
},
["Entropic Conjunction NOT USED"] = {
1223177,
},
["Terror del páramo"] = {
1223187,
},
["Romper cableado"] = {
1223188,
},
["Terror nocturno"] = {
1223191,
},
["Olvido invasor"] = {
1223196,
1223202,
1235042,
1235045,
1239650,
},
["Picadura del Vacío"] = {
1223205,
1223206,
1223343,
},
["Conjunción entrópica"] = {
1223209,
1223517,
1225938,
1228155,
1230610,
1240562,
1246806,
},
["Despawn Lava Pools [DNT]"] = {
1223214,
},
["[DNT] Vehicle Blocker Aura"] = {
1223218,
},
["Cortocircuitar pulso de energía"] = {
1223219,
},
["Cuchillada Arcana"] = {
1223222,
},
["Combo Event Push [DNT]"] = {
1223230,
1223625,
1223708,
1235613,
1258678,
1258679,
},
["Fango Arcano"] = {
1223234,
1223235,
},
["Explosión por cortocircuito"] = {
1223238,
},
["Explosión de torreta grande"] = {
1223239,
},
["Plantar semilla de medianoche"] = {
1223244,
},
["Vinculación oscura"] = {
1223253,
},
["Ofrecer arma"] = {
1223258,
},
["Sed de poder"] = {
1223260,
1269942,
1279206,
1283393,
1283522,
},
["Corrupción en aumento"] = {
1223261,
1223290,
1227032,
},
["Furia desbocada del Guardián de la Tierra"] = {
1223270,
},
["[DNT] Create Artifact Trait Tree Config"] = {
1223273,
},
["[DNT] Quest GENERIC"] = {
1223275,
},
["[DNT] Scouting Report Event + Conv"] = {
1223280,
},
["[DNT] Screen Effect: Fade to Black"] = {
1223286,
1231868,
},
["Alto y claro"] = {
1223292,
},
["Orbes de gravedad"] = {
1223298,
1263982,
1310025,
},
["Desgarrar tuberías"] = {
1223302,
},
["¡Pausa!"] = {
1223304,
},
["<DNT> Honk Tracker"] = {
1223305,
},
["[DNT] Creature - Summon T0"] = {
1223308,
1242670,
1242984,
1243514,
},
["[DNT] Ping Creature"] = {
1223310,
1284056,
},
["[DNT] Jump to Ground"] = {
1223322,
1266294,
1284938,
},
["Vínculo irrompible"] = {
1223323,
1298446,
},
["[DNT] Land Spell"] = {
1223326,
1266291,
1268781,
1286693,
1302729,
},
["RP Chat Bubble on Decimus [DNT]"] = {
1223331,
},
["Apuesta electrostática"] = {
1223332,
1223410,
},
["[DNT] Clear Void Power Auras"] = {
1223333,
},
["[DNT] Ping Captive"] = {
1223335,
},
["[DNT] Q04b - Ping Captive"] = {
1223338,
},
["Sobre un halcón zancudo"] = {
1223345,
},
["Cancelar halcón zancudo"] = {
1223346,
},
["[DNT] Terminas Trap - Jump - NPCs"] = {
1223356,
},
["Seguir robot"] = {
1223359,
},
["Override Hemet's Look [DNT]"] = {
1223361,
},
["[DNT] Goo Aura"] = {
1223365,
1266295,
},
["Aplicando protección"] = {
1223378,
1223449,
1223509,
},
["Bilis del Vacío"] = {
1223390,
1225196,
},
["[DNT] Energy to 100"] = {
1223392,
1252214,
},
["Activación de flor de Luz"] = {
1223400,
1282188,
},
["Entrar en La batalla del puente"] = {
1223409,
},
["Arrebato radiante"] = {
1223414,
1225621,
},
["Alivio radiante"] = {
1223415,
},
["Vacío abrumador"] = {
1223416,
1232957,
1242134,
1284468,
},
["Llevar cargamento"] = {
1223428,
},
["Q02a/b - Quest Accept Conversation [DNT]"] = {
1223429,
1235812,
},
["Salir de La batalla del puente"] = {
1223434,
},
["Buscando en la chatarra"] = {
1223435,
1223438,
},
["La naturaleza se alza"] = {
1223436,
1223441,
1223444,
},
["Terminar La batalla del puente"] = {
1223439,
},
["Almas desgarradas"] = {
1223445,
1223448,
1223450,
1227619,
1285387,
},
["[DNT] Light Orb Visual"] = {
1223447,
},
["Guardia de los etéreos"] = {
1223453,
},
["Tratado sobre la sabiduría del consejo"] = {
1223471,
1223472,
1223473,
},
["Prediciendo"] = {
1223482,
1248122,
},
["Aura de columna A"] = {
1223483,
},
["Aura de columna B"] = {
1223484,
},
["Aura de columna C"] = {
1223485,
},
["Aura de columna D"] = {
1223486,
},
["Aura de columna E"] = {
1223489,
},
["Aura de columna F"] = {
1223493,
},
["[DNT]Soul Eruption"] = {
1223500,
},
["[DNT] Scry Override Aura"] = {
1223501,
},
["[DNT] Cancel Scrying Auras + Teleport"] = {
1223505,
1231332,
},
["[DNT] Scrying Flight Path"] = {
1223507,
},
["Revientafrancotiradores \"inofensivo\" XL"] = {
1223510,
1223511,
},
["[DNT] Scrying Creature Visual"] = {
1223512,
},
["Portador de antorcha"] = {
1223514,
1266113,
1266627,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 04"] = {
1223519,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 05"] = {
1223520,
},
["[DNT] Ping Eggs"] = {
1223525,
},
["[DNT] Show Temp Neighborhood Buildings"] = {
1223528,
},
["[DNT] Stop The Music"] = {
1223530,
},
["[DNT] Scrying Vehicle Visuals"] = {
1223531,
},
["Vacío desestabilizado"] = {
1223532,
1223549,
1223551,
1223623,
1225145,
},
["Piedra vil"] = {
1223534,
1223536,
1223537,
},
["Contaminante de cristalvacío"] = {
1223542,
},
["Agente vinculante"] = {
1223543,
},
["Matraz de premonición"] = {
1223544,
},
["Ofrenda de seda"] = {
1223545,
},
["Marca de maldición anhelante"] = {
1223546,
},
["[DNT] Kill Torentia"] = {
1223550,
},
["[DNT] Void Dissolve In - Quick"] = {
1223552,
},
["Cuadro exquisito"] = {
1223553,
1223554,
1223555,
},
["¡Shhh!"] = {
1223557,
1270750,
1270762,
1270763,
},
["Daga de infarto"] = {
1223562,
1223563,
},
["Huevo de vermivil"] = {
1223569,
1223570,
1223571,
},
["Portal al Claustro"] = {
1223572,
},
["Kill Credit: Arrive at Sanctum of Light [DNT]"] = {
1223591,
},
["Comida caída"] = {
1223593,
},
["Desvío energizado"] = {
1223597,
},
["Diente de skrog"] = {
1223600,
1223601,
1223603,
1223604,
},
["[DNT] Egg Explosion"] = {
1223605,
},
["Invocaciones de la Luz"] = {
1223610,
1227747,
1227749,
1227755,
1249095,
1260845,
1260846,
1260848,
1260851,
1260852,
1260853,
1260859,
1260860,
1260861,
1260866,
1260867,
1260868,
1260876,
1260878,
1260879,
1260887,
1260888,
1260889,
},
["Agotamiento de los etéreos"] = {
1223611,
},
["Barrera de los etéreos"] = {
1223612,
1226567,
1226569,
},
["Barricada de los etéreos"] = {
1223614,
},
["Mirada maldita"] = {
1223615,
1223620,
1223634,
1223661,
1258656,
1258657,
1258658,
},
["Desechar antorcha"] = {
1223622,
},
["Tirarse y rodar"] = {
1223626,
},
["Llamamiento"] = {
1223627,
},
["Prueba de canalización de fuego"] = {
1223632,
},
["Invocar círculo"] = {
1223633,
},
["[DNT]Fireball"] = {
1223635,
},
["Q06 - Set Female Snake Name: Madame Noodles [DNT]"] = {
1223638,
},
["Q06 - Quest Abandon [DNT]"] = {
1223640,
},
["Q06 - Set Female Snake Name: Ember [DNT]"] = {
1223642,
},
["Q06 - Set Female Snake Name: Scarlet [DNT]"] = {
1223643,
},
["[DNT]Rend"] = {
1223644,
},
["[DNT]Hammer of Justice"] = {
1223648,
},
["Channel: Necromancy Beam To MANY Targets [DNT]"] = {
1223652,
},
["[DNT]Healing Wave"] = {
1223655,
},
["[DNT] Void Bait Override Aura"] = {
1223662,
},
["Nexo sináptico"] = {
1223670,
1223921,
1223936,
1244456,
},
["Q06 - Set Male Snake Name: Indigo [DNT]"] = {
1223673,
},
["Q06 - Set Male Snake Name: Slim [DNT]"] = {
1223674,
},
["Q06 - Set Male Snake Name: Mister Snuggles [DNT]"] = {
1223675,
},
["[DNT] Arator Healing Cosmetic"] = {
1223677,
},
["Criaturas extrañas"] = {
1223678,
},
["Acariciado recientemente"] = {
1223681,
1311821,
},
["Ambición de Torentia"] = {
1223685,
},
["Hambre de Severum"] = {
1223686,
},
["Amado pero huido"] = {
1223693,
},
["Ráfaga solar forzada"] = {
1223697,
1223700,
1223706,
1223735,
1223736,
1225825,
1226107,
},
["Arcane Projector - Aura Required [DNT] NOT USED"] = {
1223698,
},
["Arcane Projector [DNT] NOT USED"] = {
1223699,
1223703,
},
["Arsenal de fuego salvaje"] = {
1223701,
},
["[DNT] Phase Transition - OUT - Send Event"] = {
1223702,
},
["Arcane Projector - Cancel Everything [DNT]  NOT USED"] = {
1223704,
},
["Kill Credit [DNT] USE THIS"] = {
1223705,
},
["Q07a - Data Analysis complete Kill Credit with Label to Player Only [DNT]"] = {
1223713,
},
["Salpicadura ocular"] = {
1223721,
1223723,
},
["Tier 8 (Off Season Nemesis) (DNT)"] = {
1223724,
1257497,
1260964,
},
["Tier 11 (Off Season Nemesis) (DNT)"] = {
1223726,
1257496,
1260974,
},
["Q07b - Fragrant Dreaming Glory planted Kill Credit with Label to Player Only [DNT]"] = {
1223727,
},
["Has interactuado con la consola"] = {
1223729,
},
["Haz de aniquilación"] = {
1223740,
1223743,
1223749,
1223750,
1223751,
},
["Barriles explosivos"] = {
1223744,
},
["Problemas de goblins"] = {
1223745,
},
["[DNT]Power Word: Shield"] = {
1223748,
},
["[DNT]Battle Shout"] = {
1223752,
},
["[DNT]Thunder Clap"] = {
1223754,
},
["[DNT]Consecration"] = {
1223756,
1223757,
},
["Aullido del líder de manada"] = {
1223786,
},
["[DNT]Refreshing Wave"] = {
1223806,
1223807,
},
["[DNT]Meteor Swarm"] = {
1223808,
1223809,
},
["[DNT]Metor Swarm"] = {
1223810,
},
["[DNT] Scrying Bunny Visual"] = {
1223811,
},
["[DNT] Highlight Scout Ping"] = {
1223812,
},
["[DNT] Torentia Fight Active"] = {
1223816,
},
["[DNT] Torentia Fight Area Trigger"] = {
1223818,
},
["Atrayendo a las serpientes"] = {
1223820,
},
["[DNT] Celestial Barrage Cooldown"] = {
1223821,
1223825,
1223826,
1223827,
},
["Mortero ocular"] = {
1223828,
1223829,
1223831,
1223834,
1223837,
1223841,
},
["Teleport to Eagle Temple [DNT]"] = {
1223836,
},
["Triplicar"] = {
1223847,
1296205,
},
["[DNT] Void Dissolve + Transform Invis Stalker - Slow"] = {
1223851,
},
["Desafío a la naturaleza"] = {
1223856,
1225756,
1310224,
},
["[DNT] Terminas Trap - Screen Fade"] = {
1223860,
},
["Inside Cave [DNT]"] = {
1223864,
},
["[DNT] Radiant Missiles"] = {
1223865,
},
["[Do not use]Whip of the Soul"] = {
1223866,
1223868,
1223979,
1223980,
1223983,
},
["[DNT] Radiant Missiles - Impact"] = {
1223867,
},
["[DNT] Creature - OnDeath T0"] = {
1223869,
},
["[DNT] Creature - Spawn Visual"] = {
1223871,
1226055,
1242430,
1243513,
1244281,
1247281,
1294635,
1294636,
1294675,
1302358,
},
["[DNT] Player Vehicle Aura - Crystals"] = {
1223873,
},
["[DNT] Cancel Vehicle Aura - Via Interact"] = {
1223876,
},
["[DNT] Crystal Cover Spell"] = {
1223877,
},
["Señal de Azeroth"] = {
1223878,
},
["Percepción salvaje"] = {
1223879,
1225704,
},
["Tromba ocular"] = {
1223880,
1223881,
1223882,
1223883,
1223885,
1245616,
},
["Extracción espiritual"] = {
1223884,
},
["Escrito sacralizado del abad"] = {
1223886,
1223887,
},
["[DNT] Quest - Push Quest/Scenario"] = {
1223895,
1242697,
1242874,
1243537,
},
["Rasgos"] = {
1223896,
1241417,
1313331,
},
["Escrito sacralizado del zelote"] = {
1223898,
1223899,
},
["[DNT] Rumble Precast"] = {
1223900,
},
["Escrito sacralizado del cruzado"] = {
1223901,
1223902,
},
["Escrito sacralizado del clérigo"] = {
1223903,
1223904,
},
["[DNT] Creature - OnDeath T3"] = {
1223912,
},
["No se desperdicia nada"] = {
1223918,
},
["Q09a - Summon Nagrand Snake [DNT]"] = {
1223922,
},
["[DNT] Summon Crystal - Vehicle Rider"] = {
1223926,
1223959,
1223960,
},
["Mano de la Luz"] = {
1223935,
},
["Transportando remanentes radiantes"] = {
1223938,
},
["Canalizar vida"] = {
1223940,
1225832,
},
["Cosmetic Aura: Necromancy [DNT]"] = {
1223941,
},
["Festín de fase"] = {
1223942,
1223943,
1223944,
1223949,
1223970,
1224009,
},
["Vida canalizada"] = {
1223945,
1224570,
},
["Evento repetible - Dúos despiadados - Opción de Vinnie - Famoso"] = {
1223947,
},
["Channel: Show-Off (Necromancy) [DNT]"] = {
1223951,
},
["[DNT] The Apothecary Area Trigger Visuals"] = {
1223956,
},
["Picadura cósmica"] = {
1223957,
1223958,
1223961,
1283904,
1283913,
1284954,
1284958,
},
["[DNT] Crystal Catch"] = {
1223962,
},
["Soltar remanentes radiantes"] = {
1223964,
},
["[DNT] RESET - Quests/Auras"] = {
1223966,
1242885,
1243539,
},
["Coalescencia esencial"] = {
1223967,
},
["Dando agua a la serpiente sedienta"] = {
1223969,
},
["Empapada"] = {
1223971,
},
["Q09a/b - Quest Accept Conversation [DNT]"] = {
1223972,
},
["Acritud"] = {
1223976,
},
["Evento repetible - Dúos despiadados - Potenciador - Bomba de ánimos - Casi famoso"] = {
1223977,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Rocket Fly By"] = {
1223985,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Rocket Fly By"] = {
1223986,
},
["[DNT] Guano Carry"] = {
1223991,
},
["Sin tiempo"] = {
1223994,
1245304,
1247003,
},
["[DNT] Force Teleport"] = {
1223996,
1227928,
1246472,
},
["[DNT] Force Hearthstone"] = {
1223998,
},
["Evento repetible - Dúos despiadados - Opción de Vinnie - Estrella de Dúos"] = {
1224008,
},
["Descarga purificadora"] = {
1224018,
1241680,
1242130,
1251721,
},
["[DNT]Spawn H loop 4"] = {
1224022,
},
["Evento repetible - Dúos despiadados - Opción de Vinnie - Estrella de Dúos, no favorito"] = {
1224023,
},
["Latigazo místico"] = {
1224025,
1224026,
1237607,
1237629,
1241100,
1245493,
1248464,
},
["Q10 - Kill Credit with Label to Player Only [DNT]"] = {
1224027,
},
["Indumentaria: Placas de atracador de la chatarra"] = {
1224030,
},
["Advert (DNT)"] = {
1224031,
1282577,
},
["Indumentaria: Armamento de explonato"] = {
1224035,
},
["Indumentaria: Equipamiento nitroso"] = {
1224038,
},
["Esprintar"] = {
1224039,
1231105,
1236667,
1285573,
1324280,
},
["Indumentaria: Arnés de inyector nocivo"] = {
1224040,
},
["Arsenal: armamento de Minahonda"] = {
1224041,
},
["[Do not use]Mega Soul Eruption"] = {
1224042,
1224044,
},
["Regadera mágica"] = {
1224045,
},
["Riego mágico"] = {
1224047,
1303849,
},
["Flotamaná de explorador de profundidades"] = {
1224048,
},
["Desactivando consola"] = {
1224049,
},
["Saboteando condensador"] = {
1224052,
},
["Vacío sobrecargado"] = {
1224054,
1224056,
1224072,
1224073,
1224081,
1224099,
1225390,
1225411,
1225413,
1225418,
1225434,
1225436,
1283252,
1283258,
1283265,
1283323,
1283325,
1283326,
},
["Battleline Cosmetic"] = {
1224057,
},
["[DNT] Start Events"] = {
1224059,
},
["[DNT] Creature - OnDeath T2"] = {
1224060,
1229248,
1234353,
1241103,
1241104,
1241105,
},
["Rejuvenecimiento radiante"] = {
1224063,
},
["Glifo de la estrige"] = {
1224066,
1234336,
1234337,
1234338,
},
["BFA Timewalking Marker"] = {
1224077,
1224084,
},
["Indumentaria: Colección de Cerveza de Trueno combada de sha"] = {
1224080,
},
["Evento repetible - Dúos despiadados - Progreso de logros - Conexiones"] = {
1224085,
},
["Secreciones del Vacío"] = {
1224088,
1224095,
1224100,
1224104,
1253851,
},
["(DNT) Ride M'arla"] = {
1224091,
1224092,
},
["Cartucho de metralla"] = {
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
["Disipar disfraces"] = {
1224106,
},
["Muro cercano"] = {
1224109,
},
["Lane Visual A"] = {
1224117,
},
["Carbón incrustado"] = {
1224119,
},
["Evento repetible - Dúos despiadados - Atrezo - Regalo de conexiones"] = {
1224121,
},
["Agarre astral"] = {
1224129,
1224299,
1224337,
1224406,
},
["[DNT] Normal Slash One"] = {
1224130,
},
["[DNT] Normal Slash Two"] = {
1224134,
},
["[DNT] Spawn Check"] = {
1224135,
},
["[DNT] Normal Slash Three"] = {
1224281,
},
["Anulando"] = {
1224291,
},
["Nave de los etéreos: Alas 1 - Depósito"] = {
1224293,
},
["Nave de los etéreos: Posterior 1 - Propulsores de energía"] = {
1224294,
},
["Nave de los etéreos: Frontal 1 - Emisor"] = {
1224295,
},
["[DNT] Target Num"] = {
1224297,
},
["Nave de los etéreos: Superior 1 - Planeador cuádruple"] = {
1224298,
},
["Q11a - Quest Interaction Teleport Visual - Comfy Snake Bed [DNT]"] = {
1224308,
},
["Especial de actuación"] = {
1224309,
},
["Q11a - Quest Interaction Teleport Visual - Extra Cushiony Moss [DNT]"] = {
1224310,
},
["Q11a - Quest Interaction Teleport Visual - Cozy Heat Lamp [DNT]"] = {
1224311,
},
["[DNT] Dungeon Complete"] = {
1224318,
},
["Nave de los etéreos: Color de cuerpo 1 - Vacío"] = {
1224319,
},
["Relatos de valor"] = {
1224321,
},
["Q11a - Ready to Turn In Flavor Event 01 [DNT]"] = {
1224325,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Ember [DNT]"] = {
1224327,
},
["Piedra de afilar refulgente"] = {
1224328,
1224331,
1230758,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Scarlet [DNT]"] = {
1224329,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Madame Noodles [DNT]"] = {
1224330,
},
["Contrapeso refulgente"] = {
1224332,
1224333,
1230759,
},
["Piedra de amolar refulgente"] = {
1224334,
1224335,
1230760,
},
["Martillo de reparaciones refulgente"] = {
1224338,
1230764,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Indigo [DNT]"] = {
1224339,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Slim [DNT]"] = {
1224340,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Mister Snuggles [DNT]"] = {
1224341,
},
["[DNT] Ping Lock Bunny"] = {
1224344,
},
["[DNT] Fishing Rod"] = {
1224348,
},
["Haz del Vacío"] = {
1224352,
1233108,
1233156,
1233157,
1233158,
1233173,
1233174,
1233204,
1233207,
1266026,
1277826,
1284672,
1299686,
1300138,
1300156,
},
["Calmando a las serpientes perturbadas"] = {
1224356,
},
["[DNT] Keep Talking"] = {
1224359,
},
["[DNT] Outfitter Currency"] = {
1224364,
},
["Q11b - Soothed Snake Clone Name Change [DNT]"] = {
1224365,
},
["[DNT] Keep Sitting"] = {
1224370,
1224999,
},
["Q11a/b - Quest Accept Conversation [DNT]"] = {
1224374,
},
["[DNT] Phase Transition Cosmetic"] = {
1224380,
},
["[DNT] Carry Water Bucket"] = {
1224381,
},
["[DNT] Acherus: Fade to Black"] = {
1224382,
1224383,
},
["Zapador sobrecargado"] = {
1224386,
},
["Zapador eléctrico"] = {
1224387,
1225325,
1240361,
},
["[DNT] Arator's Shield"] = {
1224388,
},
["Puerta del Vacío"] = {
1224394,
1224395,
1224538,
1226313,
1226324,
},
["Cosmético - Paracaídas"] = {
1224396,
1224397,
1224398,
},
["Pulverizador de pirotecnia"] = {
1224399,
1224450,
},
["Inestabilidad dimensional"] = {
1224409,
1226326,
},
["Lanzamiento de vial"] = {
1224411,
1224412,
1224548,
1226530,
},
["Ancla a la realidad"] = {
1224413,
1224417,
1225521,
1225522,
},
["Llamada para comer"] = {
1224416,
},
["0.0 - Onboarding Training Spell - Spell Visuals - Book in hand (DAS)"] = {
1224418,
},
["Civil rescatado"] = {
1224423,
},
["Lanzar bomba de gravedad"] = {
1224433,
},
["[DNT] Burrow - Combat Leave Leash"] = {
1224435,
1224436,
1224437,
1224438,
},
["[DNT] Lightning Torrent Precast Area Trigger Visual"] = {
1224439,
},
["Cliente de Lunargenta"] = {
1224441,
1224442,
},
["Bar"] = {
1224448,
1224461,
},
["Corte de la hoja maldita"] = {
1224456,
},
["Temblor sombrío"] = {
1224457,
1228149,
},
["Égida de acechador sombrío"] = {
1224459,
1227803,
1227810,
},
["[Do not use]Void Corrosion"] = {
1224460,
},
["[Do not use]Soul Punch"] = {
1224462,
},
["Uno de los devotos"] = {
1224463,
1234211,
1234212,
},
["[Do not use]Fragile Void Orb"] = {
1224466,
1224467,
1225243,
1225265,
1226250,
1226364,
},
["[Do not use]Abyssal Detonation"] = {
1224472,
1224474,
1224476,
1227149,
1227157,
1237110,
},
["Invocar civil rescatado"] = {
1224473,
1224485,
1224487,
},
["Invocar ciudadano asustado"] = {
1224475,
1224484,
1224486,
},
["[Do not use]Last Devotion"] = {
1224477,
},
["Inspiración radiante"] = {
1224480,
},
["Invocar civil asustado"] = {
1224488,
},
["Invocar ciudadano rescatado"] = {
1224489,
},
["[DNT] Dummy Missile"] = {
1224490,
1224520,
1224522,
},
["Evento repetible - Dúos despiadados - Paracaidismo"] = {
1224491,
},
["Evento repetible - Dúos despiadados - Paracaidismo, lanzamiento"] = {
1224493,
},
["Golpe de descarga"] = {
1224494,
},
["Paracaidismo"] = {
1224495,
},
["[DNT] Create AreaTrigger"] = {
1224496,
1224535,
},
["[DNT] Spawn Spell"] = {
1224500,
1253575,
1285034,
1285036,
1286957,
1289580,
1289664,
1290451,
1295165,
1295343,
1295866,
1316946,
1319721,
},
["[DNT] Hold the Line"] = {
1224501,
1254172,
},
["[DNT] Crystal Credit Spell"] = {
1224506,
},
["Evento repetible - Dúos despiadados - Paracaidismo, aterrizar"] = {
1224508,
},
["Toy Return Limiter [DNT]"] = {
1224509,
1227967,
},
["Toy Return Jump [DNT]"] = {
1224512,
},
["Lightbloom VFX [TEMP]"] = {
1224517,
1224524,
},
["Lightbloom VFX [DNT]"] = {
1224521,
1224525,
},
["[DNT] Name and Melee Weapon Override: Ferocious Pitfighter"] = {
1224531,
},
["Dominio de Términas"] = {
1224533,
},
["Máscara ignota de la venganza"] = {
1224534,
1224537,
1224539,
},
["[DNT] Corrupted Crystal Credit - Destroy Crystal"] = {
1224536,
},
["[DNT] Phase Transition - Pt 03e - Conversation Event"] = {
1224543,
},
["Resonancia del Vacío"] = {
1224544,
1242018,
1242021,
},
["Festín de garrapata"] = {
1224546,
1224558,
1224957,
},
["[DNT] Start Scene - DSU"] = {
1224547,
},
["[DNT] Start Scene - LBR"] = {
1224552,
},
["[DNT] Kill Credit: Portal Opened"] = {
1224554,
},
["[DNT] Kill Credit: Dungeon"] = {
1224555,
},
["Raíces de flor de Luz purulentas"] = {
1224562,
},
["Tock, el can mecanizado"] = {
1224569,
},
["[DNT] Conversation: The Dragon Isles Awaits"] = {
1224573,
},
["Estado de emoción - Danza"] = {
1224581,
1224641,
1224662,
1224668,
1224670,
1224671,
1224881,
1224915,
1231908,
1233023,
},
["[DNT] Deadly Lunge"] = {
1224582,
1224601,
},
["Bloqueo de fase"] = {
1224584,
1242978,
},
["Kill Credit Rescue"] = {
1224587,
},
["Estrangulación de la Luz"] = {
1224603,
},
["Gafas de sol cosméticas de administrador"] = {
1224642,
},
["Cocinando"] = {
1224653,
1247077,
1252053,
1266827,
1300215,
},
["[DNT] Housing - On or Near Road"] = {
1224654,
},
["[DNT]9.0 Dungeon - Theater of Pain - Lich Boss - Door Visual - ML"] = {
1224655,
},
["Periódica de zergling"] = {
1224658,
1224660,
1224664,
},
["Pasiva de zergling"] = {
1224659,
1224661,
1224663,
},
["[DNT] Void Power T1 Stacker"] = {
1224683,
},
["[DNT] Void Power T0 Stacker"] = {
1224684,
},
["[DNT] Apply Void Power Tracking Buff - T1"] = {
1224685,
},
["<DNT> Summon"] = {
1224688,
1245887,
},
["[DNT] Refill Water Bucket"] = {
1224689,
},
["[DNT] Pour Water Bucket"] = {
1224691,
},
["Invocar dracohalcón de La Fuente del Sol"] = {
1224696,
1224705,
},
["Entrenar"] = {
1224699,
1224707,
},
["Medidor de respiración"] = {
1224700,
1271613,
1271614,
1271615,
1271620,
1289396,
},
["[DNT] Carry Slop Bucket"] = {
1224710,
},
["[DNT] Carry Empty Water Bucket"] = {
1224711,
},
["Velador del Vacío"] = {
1224714,
1224717,
1236880,
1236881,
1245735,
1245736,
1253824,
1264285,
1264466,
1287728,
1304213,
},
["Machaque purgante"] = {
1224719,
1224733,
},
["Destrozamuros"] = {
1224720,
},
["[DNT] Tanner"] = {
1224725,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium"] = {
1224728,
},
["[DNT] Pour Slop Bucket"] = {
1224729,
},
["[DNT] Refill Slop Bucket"] = {
1224730,
},
["Decreto: Vinculado por el voto"] = {
1224731,
1224734,
},
["Núcleo protegido"] = {
1224736,
1224749,
1231234,
},
["Vinculado por el voto"] = {
1224737,
1239997,
},
["Plantar semilla resistente resplandeciente"] = {
1224738,
},
["[DNT] Fishkeeping"] = {
1224739,
},
["Dracohalcón de La Fuente del Sol"] = {
1224751,
},
["Plantar semilla resistente primigenia"] = {
1224758,
},
["Plantar semilla resistente silvestre"] = {
1224759,
},
["Aluviones Arcanos"] = {
1224762,
1224763,
1224765,
},
["Rompevotos"] = {
1224764,
},
["Esclavo del rey"] = {
1224767,
1249240,
1252449,
},
["Invocar agujero del Vacío"] = {
1224768,
1224772,
},
["[DNT] Holding Pitchfork"] = {
1224769,
1224770,
},
["Pescar en agujero del Vacío"] = {
1224771,
},
["Vórtice oceánico"] = {
1224773,
1303632,
},
["Luz en espiral"] = {
1224774,
1224821,
},
["Collar del devoto"] = {
1224775,
},
["Regla de subyugación"] = {
1224776,
},
["[DNT] Berserker Collar"] = {
1224779,
},
["Marca de Invocar clon"] = {
1224786,
},
["Conquista"] = {
1224787,
1224791,
1224794,
1224795,
1232503,
1233491,
1247142,
1247150,
},
["Vigilancia del rey-nexo"] = {
1224792,
1234816,
1234819,
1234948,
1250899,
},
["Susurros del destino"] = {
1224793,
1224799,
1224808,
1224811,
1224813,
1224823,
1225215,
1228379,
1228480,
1236913,
1237187,
1240879,
1249985,
},
["Tomando comanda"] = {
1224805,
},
["Vencer"] = {
1224812,
1224814,
1224815,
1224816,
1233492,
1233702,
},
["Maintain Summon - Lor'themar [DNT] NOT USED"] = {
1224817,
},
["Maintain Summon - Lor'themar [DNT]"] = {
1224818,
1224819,
},
["Bendición de Faol"] = {
1224826,
1228382,
1284956,
1291029,
},
["Fragmento tocado por el Vacío"] = {
1224856,
1224916,
1224917,
1224918,
},
["Crystallized[NOT USED]"] = {
1224861,
},
["¡Crítica de cinco estrellas!"] = {
1224863,
},
["Vinculado al destino"] = {
1224865,
1225003,
1228380,
1245141,
},
["Imágenes fractales"] = {
1224867,
1225099,
1227760,
},
["Astillas del destino"] = {
1224868,
1237184,
},
["[DNT] Q01 - Stay Awhile RP Chat Bubble"] = {
1224869,
},
["Sigilo rompealmas"] = {
1224870,
1225149,
1225151,
},
["Carry Wood VFX [TEMP]"] = {
1224871,
1224873,
},
["Fingir muerte permanente (aturdir, imposible de rastrear, inmune, WADead06)"] = {
1224872,
},
["Phase Diving Puzzle - Start"] = {
1224875,
},
["Hierbas imbuidas de Luz"] = {
1224877,
},
["Hierbas primigenias"] = {
1224878,
},
["Hierbas salvajes"] = {
1224879,
},
["Hierbas del Vacío"] = {
1224880,
},
["Hojargenta imbuida de Luz"] = {
1224882,
},
["Flor de tranquilidad imbuida de Luz"] = {
1224883,
},
["Lirio de maná imbuido de Luz"] = {
1224884,
},
["Azerraíz imbuida de Luz"] = {
1224885,
},
["Sanguispino imbuido de Luz"] = {
1224886,
},
["Hojargenta primigenia"] = {
1224887,
},
["Flor de tranquilidad primigenia"] = {
1224888,
},
["Lirio de maná primigenio"] = {
1224889,
},
["Azerraíz primigenia"] = {
1224890,
},
["Sanguispino primigenio"] = {
1224891,
},
["Hojargenta salvaje"] = {
1224892,
},
["Flor de tranquilidad salvaje"] = {
1224893,
},
["Lirio de maná salvaje"] = {
1224894,
},
["Azerraíz salvaje"] = {
1224895,
},
["Sanguispino salvaje"] = {
1224896,
},
["Hojargenta ligada al Vacío"] = {
1224897,
},
["Flor de tranquilidad ligada al Vacío"] = {
1224898,
},
["Lirio de maná ligado al Vacío"] = {
1224899,
},
["Azerraíz ligada al Vacío"] = {
1224900,
},
["Sanguispino ligado al Vacío"] = {
1224901,
},
["Receptáculo de ministro de Arathor"] = {
1224902,
},
["Zona de supresión"] = {
1224903,
1224992,
1225015,
1250098,
1250105,
},
["Invocar el voto"] = {
1224906,
},
["Chopping Wood VFX [TEMP]"] = {
1224908,
1224909,
},
["Carry Crate [DNT]"] = {
1224912,
1253477,
},
["Maná en arco"] = {
1224913,
1224977,
1224980,
1225106,
1249800,
1249801,
1249803,
1249806,
},
["Sharpen Weapon [DNT]"] = {
1224914,
},
["[DNT] Umbric Struggling"] = {
1224954,
},
["[DNT] Torentia Wounded"] = {
1224955,
},
["[DNT] Carry Guts Bucket"] = {
1224956,
},
["[DNT] Carry Empty Bucket"] = {
1224958,
},
["[DNT] Severum Key Consume Override"] = {
1224966,
},
["Vuelo cósmico"] = {
1224969,
1224971,
1224975,
},
["Café lujoso"] = {
1224976,
},
["Q11a - Quest Interaction Teleport Visual - Fragrant Dreaming Glory [DNT]"] = {
1224997,
},
["Comandar draco"] = {
1225009,
},
["Orden: Decapitar"] = {
1225010,
1234904,
},
["Fragmentos etéreos"] = {
1225011,
1225028,
1225054,
1225078,
1225107,
1270352,
},
["Orden: Asedio"] = {
1225016,
},
["Esfuerzos heroicos"] = {
1225018,
},
["[DNT] Severum's Hunger"] = {
1225019,
1225021,
},
["Destello purgante"] = {
1225025,
},
["Tributo"] = {
1225027,
1225035,
1225036,
1225037,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Exit"] = {
1225029,
},
["[DNT] Root Spell"] = {
1225071,
},
["Runa de Devastación crepuscular inferior"] = {
1225074,
},
["[DNT] Feign Death"] = {
1225075,
1304089,
1308028,
},
["Reacción"] = {
1225095,
1225097,
1225105,
1225108,
1225135,
1225141,
1241316,
1313818,
1313819,
},
["Portal al Oasis"] = {
1225104,
},
["DNT  Podium Vehicle Rec"] = {
1225111,
},
["Sacudida energizante"] = {
1225113,
1225125,
},
["Mina de estasis"] = {
1225116,
1225136,
1225142,
},
["Guardian: Arator (DNT)"] = {
1225122,
1226344,
},
["Arator"] = {
1225123,
1226345,
},
["Extracto maléfico"] = {
1225126,
1226727,
1226728,
1226729,
1227578,
1227584,
1227585,
},
["Sobrecargar hierba imbuida de Luz"] = {
1225128,
},
["[DNT] Exit Vehicle - Voluntary"] = {
1225129,
},
["[DNT] Exit Vehicle"] = {
1225134,
1253610,
},
["Sobrecargar hierba primigenia"] = {
1225137,
},
["Lanzamiento curativo"] = {
1225138,
},
["Sobrecargar hierba ligada al Vacío"] = {
1225144,
},
["Sobrecargar hierba salvaje"] = {
1225150,
},
["Pisar un vial"] = {
1225152,
},
["[DNT] AreaTrigger"] = {
1225158,
1285141,
1285471,
1294523,
1295979,
},
["[DNT] Vehicle Ejected AreaTrigger Check"] = {
1225161,
},
["Daga ceremonial"] = {
1225162,
1225174,
1225175,
1225179,
},
["Repeatable Event - Dastardly Duos - Podium - bunny"] = {
1225165,
},
["[DNT] Res Spell"] = {
1225178,
},
["Cola de fénix thalassiano"] = {
1225182,
},
["Cimientos 6 repetibles completados"] = {
1225188,
},
["Cimientos 2 repetibles completados"] = {
1225189,
},
["Cimientos 3 repetibles completados"] = {
1225190,
},
["Cimientos 4 repetibles completados"] = {
1225191,
},
["Cimientos 1 repetibles completados"] = {
1225192,
},
["Ola de silencio"] = {
1225193,
1225201,
1225205,
1244569,
1244570,
1296594,
},
["Cimientos 5 repetibles completados"] = {
1225194,
},
["[DNT] Heal Injured Arathi"] = {
1225195,
},
["Cimientos 7 repetibles completados"] = {
1225197,
},
["[DNT] Player AreaTrigger"] = {
1225202,
},
["Respiradero de maná"] = {
1225209,
1225213,
1225225,
1225237,
1225524,
1225526,
1225529,
1225530,
1225533,
1225534,
1225536,
1225546,
1225547,
1225548,
1225573,
},
["Terror a lo desconocido"] = {
1225218,
1225221,
1225226,
1225308,
1235815,
1239691,
},
["Escape de maná"] = {
1225219,
},
["Puerta de fase 3"] = {
1225224,
},
["Prey [DNT]"] = {
1225229,
1229225,
1231697,
},
["Extracto sobre invocaciones oscuras"] = {
1225232,
},
["Extracto sobre rituales de sacrificio"] = {
1225233,
1227565,
},
["Extracto sobre muerte profética"] = {
1225234,
1227551,
},
["Equipo de batalla de Llama fría"] = {
1225236,
},
["Atuendo de esmeralda lavanato"] = {
1225238,
},
["Placa de batalla lavanata"] = {
1225239,
},
["Atuendo de citrino lavanato"] = {
1225242,
},
["Vermipez"] = {
1225244,
},
["Enjambrista sin'dorei"] = {
1225245,
1225259,
},
["Cazador de sangre"] = {
1225246,
1225274,
},
["Tetra retorcido"] = {
1225247,
1225280,
},
["Pez de La Fuente del Sol"] = {
1225248,
1225278,
},
["Loa de la suerte"] = {
1225249,
1225284,
},
["Mero de los huecos"] = {
1225250,
1225267,
},
["Luminileta delicado"] = {
1225251,
1225281,
},
["Sabio de distorsión"] = {
1225252,
1225279,
1235207,
1235208,
1235210,
},
["Lucio fungidermis"] = {
1225253,
1225276,
},
["Pez del Vacío nulo"] = {
1225254,
1225268,
},
["Pez espinoso centella"] = {
1225255,
1225272,
},
["Pez globo meneón"] = {
1225256,
},
["Pecicanto restaurado"] = {
1225257,
1225277,
},
["Pulpo ominoso"] = {
1225258,
1225273,
},
["Pececillo colaflora"] = {
1225260,
1225266,
},
["Sirenacentella"] = {
1225261,
1225271,
},
["Lebistes de vísceras"] = {
1225262,
1225275,
},
["Pecelince"] = {
1225263,
1225270,
},
["Trucha de Canción Eterna"] = {
1225264,
1225283,
},
["Cangrejo de las raíces"] = {
1225269,
},
["Vermipez Arcano"] = {
1225282,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Cliente fiel"] = {
1225298,
1225299,
1225300,
},
["Comida rápida"] = {
1225301,
1225543,
},
["[DNT] Challenge Torentia Area Trigger"] = {
1225302,
},
["Salto cósmico"] = {
1225305,
},
["Repulsión de Carga del Vacío"] = {
1225307,
},
["Anomalía estable"] = {
1225309,
1225569,
},
["Entropic Consumption NOT USED"] = {
1225311,
},
["Amasando lujuria del Vacío"] = {
1225312,
},
["Machaque galáctico"] = {
1225315,
1225316,
1225317,
1225319,
1225321,
1225331,
1225631,
1226601,
1226602,
1226640,
1226647,
1226648,
1234817,
1234824,
1234896,
1236178,
1236184,
1236187,
1236199,
1236202,
1236203,
1236206,
1248128,
1248132,
1248210,
},
["Volatilidad potenciada"] = {
1225318,
},
["[DNT] Webbed State"] = {
1225320,
},
["Bosque Canción Eterna"] = {
1225322,
},
["[DNT] Remove Web"] = {
1225324,
},
["Zul'Aman"] = {
1225335,
},
["Harandar"] = {
1225337,
},
["Pesca en Midnight"] = {
1225340,
},
["Cobre refulgente"] = {
1225343,
},
["Protección de Arator"] = {
1225346,
1225401,
1225403,
1225446,
1231211,
1238155,
1260770,
},
["Estaño umbrío"] = {
1225347,
},
["Plata brillante"] = {
1225348,
},
["Cobre refulgente rico"] = {
1225349,
},
["Veta de cobre refulgente"] = {
1225350,
},
["Cobre refulgente imbuido de Luz"] = {
1225351,
},
["Cobre refulgente ligado al Vacío"] = {
1225352,
},
["Cobre refulgente salvaje"] = {
1225353,
},
["Cobre refulgente primigenio"] = {
1225354,
},
["Plata brillante rica"] = {
1225355,
},
["[DNT] Beam Finished"] = {
1225356,
},
["Veta de plata brillante"] = {
1225357,
},
["Plata brillante imbuida de Luz"] = {
1225359,
},
["Plata brillante primigenia"] = {
1225361,
},
["Plata brillante ligada al Vacío"] = {
1225362,
},
["Plata brillante salvaje"] = {
1225363,
},
["Estaño umbrío rico"] = {
1225365,
},
["Veta de estaño umbrío"] = {
1225366,
},
["Estaño umbrío imbuido de Luz"] = {
1225367,
},
["Estaño umbrío salvaje"] = {
1225368,
},
["Estaño umbrío primigenio"] = {
1225369,
},
["Estaño umbrío ligado al Vacío"] = {
1225370,
},
["Telaraña apresadora"] = {
1225375,
},
["Proyección de proyector de sombras"] = {
1225380,
},
["Vigilia de Arator"] = {
1225383,
},
["Aura de activación de Arator"] = {
1225384,
},
["Recibiendo reparaciones"] = {
1225386,
},
["[DNT] Kill Arena Combatant"] = {
1225388,
},
["Exploit Area Trigger Damage"] = {
1225391,
},
["Sobrecargar depósito imbuido"] = {
1225392,
},
["Elegir zona"] = {
1225400,
},
["Reclamar destino"] = {
1225404,
1225440,
1225450,
1226848,
},
["Distorsión de fase"] = {
1225406,
1225408,
1225496,
1227884,
1228246,
1228251,
1228252,
1230338,
1232328,
1232524,
1232527,
1232528,
1232680,
1235068,
1242219,
1242221,
1242226,
1242374,
1242375,
1242377,
1242401,
1244116,
1247214,
1247601,
1250559,
1251629,
1251834,
1262124,
1278246,
},
["Égida del destino"] = {
1225407,
1229040,
},
["Cancel Stun [DNT]"] = {
1225410,
},
["Follow Trail 01 (DNT)"] = {
1225421,
},
["Cancel Scene 01 (DNT)"] = {
1225422,
1305203,
1310619,
},
["Prey Trail [DNT]"] = {
1225424,
1289353,
},
["Guardian: Orweyna (DNT)"] = {
1225426,
1225608,
},
["Orweyna"] = {
1225427,
1225606,
1226320,
},
["Start Q08 (DNT)"] = {
1225431,
},
["Cancel Guardian (DNT)"] = {
1225432,
1225609,
1294104,
},
["Abandon Q08 (DNT)"] = {
1225433,
},
["Boss Skirt Knockback Visual"] = {
1225437,
},
["Repulsión de esquive de jefe"] = {
1225441,
},
["RP Chat Bubble on Alleria [DNT]"] = {
1225463,
},
["Fuego Sagrado ardiente"] = {
1225466,
1265839,
},
["[DNT] Create Note"] = {
1225480,
},
["[DNT] Summon Rats"] = {
1225507,
1227134,
},
["Abrir estatuto del vecindario"] = {
1225512,
},
["Cosmetic - Sleep"] = {
1225513,
},
["Interactuar (invocar halcón zancudo listo para montar)"] = {
1225514,
},
["[DNT] Gallagio Loyalty Rewards Renown Unlock"] = {
1225515,
},
["Experimentación temeraria"] = {
1225518,
},
["Charcos de sangre negra"] = {
1225520,
},
["<DNT> Mark Optionals Complete"] = {
1225528,
},
["<DNT> Wrong Choice"] = {
1225531,
},
["[DNT] Cosmetic Fire Ghost"] = {
1225532,
1268812,
},
["La piedad de la Luz"] = {
1225535,
},
["<DNT> Take Increased Damage from Caster"] = {
1225539,
},
["Consumir tótem de Nalorakk"] = {
1225541,
},
["Furia de Nalorakk"] = {
1225545,
},
["Ayuda de los loa"] = {
1225549,
1226000,
1226011,
},
["[DNT] TLS: Betrayal"] = {
1225552,
},
["[DNT] TLS: Betrayal - Delay"] = {
1225553,
},
["En efectivo"] = {
1225559,
},
["Abeja botánica en la cabeza"] = {
1225564,
},
["Vacío cercenado"] = {
1225570,
},
["[DNT] Empower Arator Visual"] = {
1225571,
},
["Camino de la visión"] = {
1225572,
1233096,
1233432,
1233433,
1246035,
1246089,
1246139,
1248617,
1251530,
1251777,
1264436,
1264438,
1264606,
1280882,
},
["Don de Aln'hara"] = {
1225578,
1225579,
1225580,
1225664,
1238438,
1238445,
},
["Convocación de almas"] = {
1225582,
1235213,
},
["Imagen de cuerpo"] = {
1225585,
1264625,
},
["Cast After Teleport Broker VFX [DNT]"] = {
1225588,
},
["Marcador de columna A"] = {
1225594,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["11.2 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1225597,
},
["Pescador del abismo"] = {
1225598,
1253064,
1256189,
1281946,
1294525,
1294534,
},
["Desaparición de cuerpo"] = {
1225599,
1233095,
1264612,
},
["Maintain Summon - Arator [DNT]"] = {
1225602,
1225604,
1227112,
1254253,
1254254,
},
["Medidor de respiración - Pérdida pasiva"] = {
1225603,
},
["Corrupción de flor de Luz"] = {
1225605,
},
["Medidor de respiración - 0%"] = {
1225610,
},
["[DNT] Slash Combo One - Range Check"] = {
1225612,
},
["Haz de ventilación"] = {
1225613,
1225617,
1225627,
1225630,
1225639,
1225657,
1225698,
1233186,
},
["Diver - CANCEL ALL"] = {
1225614,
},
["Convergencia de fuego de alma"] = {
1225616,
1225623,
1225624,
1225626,
1225629,
1235120,
1249065,
1249068,
},
["Mundo crepuscular"] = {
1225634,
1249203,
1249213,
1249216,
1249217,
1249234,
1249235,
},
["Pyre Visual"] = {
1225637,
1225661,
1225746,
1225747,
1225749,
},
["Oscuridad del soberano"] = {
1225642,
},
["Listo para el estruendo"] = {
1225643,
1225653,
},
["Pinchos crepusculares"] = {
1225645,
1239878,
1239879,
1239880,
1239888,
1239889,
1239892,
1239896,
1239897,
1239899,
1239900,
1239908,
1239910,
1239912,
1239953,
1239955,
1239956,
1239960,
1239962,
1239964,
1239965,
1251213,
1263130,
1263131,
1263136,
1263148,
1263149,
},
["Destrozo enfurecido"] = {
1225673,
},
["Prohibición"] = {
1225675,
},
["Ruutani"] = {
1225678,
},
["[DNT] Area - Eversong Woods - Summon Orweyna"] = {
1225680,
},
["Enredaderas primigenias"] = {
1225681,
},
["Marcador de columna B"] = {
1225682,
},
["Active A1 [DNT]"] = {
1225683,
},
["[DNT]Savage Mauling"] = {
1225685,
},
["Marcador de columna C"] = {
1225686,
},
["Marcador de columna D"] = {
1225687,
},
["Marcador de columna E"] = {
1225688,
},
["Marcador de columna F"] = {
1225689,
},
["Active A2 [DNT]"] = {
1225691,
},
["Desencadenando"] = {
1225692,
1287647,
1292525,
1292543,
},
["Cancel Everything and Active Puzzle Auras [DNT]"] = {
1225697,
1291175,
},
["[DNT] BOSS 01 Aura"] = {
1225703,
1301815,
},
["Kill Credit - Match A [DNT]"] = {
1225705,
1225706,
},
["Active B1 [DNT]"] = {
1225708,
},
["Active B2 [DNT]"] = {
1225709,
},
["Kill Credit - Match B [DNT]"] = {
1225710,
1225711,
},
["Active C1 [DNT]"] = {
1225713,
},
["Active D1 [DNT]"] = {
1225714,
},
["Send Event and Clean Up [DNT]"] = {
1225715,
1225727,
1225729,
1225730,
1225733,
1225801,
1225803,
1225805,
},
["[DNT] Slash Combo Two  - Range Check"] = {
1225716,
1225717,
},
["Perplejo temporalmente"] = {
1225718,
},
["Kill Credit - Match C [DNT]"] = {
1225723,
1225731,
},
["Kill Credit - Match D [DNT]"] = {
1225724,
1225732,
},
["Active D2 [DNT]"] = {
1225725,
},
["Active C2 [DNT]"] = {
1225726,
},
["[DNT] Deer Sleep + Create Advert channel"] = {
1225735,
},
["[DNT] Carry Empty Slop Bucket"] = {
1225737,
},
["[DNT] Turtle Sleep + Create Advert channel"] = {
1225739,
},
["[DNT] Discharge"] = {
1225741,
},
["Comenzar buceo"] = {
1225742,
1225743,
1256208,
},
["Teletransporte de vuelta a zona de juego [prototipo]"] = {
1225748,
},
["Abrir el Ojo de Sethraliss"] = {
1225750,
1310696,
1310700,
1310701,
},
["[DNT] Material Node - Spawn Visual"] = {
1225751,
1242445,
1242682,
1243515,
1252073,
},
["Motor: Velocidad de crucero"] = {
1225753,
},
["[DNT] Player Close Ping"] = {
1225755,
},
["Desuello: desaparición de marcado"] = {
1225757,
},
["[DNT] Delete Neighborhood Charter"] = {
1225765,
},
["Invocación de chihuahua - Establecer aspecto"] = {
1225768,
},
["Enclave de las Sombras"] = {
1225793,
},
["[DNT] Random Void Beam Periodic"] = {
1225797,
},
["[DNT] Random Void Beam"] = {
1225798,
},
["Accessibility Vehicle [DNT]"] = {
1225800,
},
["Placeholder Scrolling Text RTC"] = {
1225804,
1294190,
},
["Reembolso"] = {
1225809,
},
["Update Phase Shift and Update Interaction [DNT]"] = {
1225812,
},
["Potenciar ojo"] = {
1225813,
},
["Clue Missile [DNT]"] = {
1225814,
},
["Sobrecargar depósitos primigenios"] = {
1225817,
},
["Sobrecargar depósitos imbuidos de Luz"] = {
1225818,
},
["Sobrecargar depósitos salvajes"] = {
1225819,
},
["Sobrecargar depósitos ligados al Vacío"] = {
1225820,
},
["Kill Credit - puzzle solved [DNT]"] = {
1225824,
},
["Energía de flor de Luz"] = {
1225830,
},
["[DNT] Stay A while - AVL Begin"] = {
1225833,
},
["Add Decor 669 To Storage"] = {
1225837,
},
["Add Decor 670 To Storage"] = {
1225838,
},
["Add Decor 671 To Storage"] = {
1225839,
},
["Add Decor 672 To Storage"] = {
1225840,
},
["Poción de invulnerabilidad"] = {
1225843,
1296728,
1331903,
},
["Sensación de tirón"] = {
1225844,
},
["[DNT] Hologram Aura - Transform - Crypt Lord"] = {
1225847,
},
["[DNT] Hologram Aura - Transform - Evolved"] = {
1225849,
},
["[DNT] Hologram Aura - Transform - Thaed"] = {
1225850,
},
["[DNT] Hologram Aura - Transform - Mylton"] = {
1225851,
},
["[DNT] Scale Down"] = {
1225854,
},
["[DNT] Cover Spell - Object"] = {
1225861,
},
["[DNT] Cover Spell - Hologram"] = {
1225862,
},
["Create Conversation + Send Game Event [DNT]"] = {
1225868,
1227568,
1227623,
},
["[DNT] Phase Transition Darkness"] = {
1225872,
},
["Runa de Vacío resonante superior"] = {
1225873,
},
["Disfraz de múrloc morado"] = {
1225877,
},
["[DNT] Hologram Aura - Transform - Crypt Lord - Despawn"] = {
1225882,
},
["Disfraz de zorro rojo"] = {
1225884,
},
["[DNT] Hologram Aura - Transform - Evolved - Despawn"] = {
1225885,
},
["Disfraz de tiburón azul"] = {
1225888,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn"] = {
1225890,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn - Impact"] = {
1225891,
},
["[DNT] Phase Transition Meteor"] = {
1225893,
1225905,
},
["Erradicar a los débiles"] = {
1225895,
1277402,
},
["Escamas templadas por el Vacío"] = {
1225897,
},
["Cuero templado por el Vacío"] = {
1225901,
},
["Pellejo templado por el Vacío"] = {
1225902,
},
["Blindaje templado por el Vacío"] = {
1225903,
},
["Pellejo delicado templado por el Vacío"] = {
1225908,
},
["[DNT] Challenge Mode"] = {
1225909,
1225910,
},
["[DNT] Cancel Challenge Mode"] = {
1225912,
1225913,
},
["[DNT] Give Challenge Mode Credit"] = {
1225915,
1225916,
},
["Tecnomancia Arcana"] = {
1225918,
},
["[DNT] 12.0 Z4 - Local 01 - Matrean eats meat (DAS)"] = {
1225936,
},
["Batería vacía"] = {
1225937,
1225973,
},
["Difusor de flor de Luz"] = {
1225939,
},
["Difusor primigenio"] = {
1225940,
},
["Difusor salvaje"] = {
1225941,
},
["Difusor de Vacío"] = {
1225942,
},
["Cebo de Canción Eterna majestuoso"] = {
1225943,
1226226,
},
["Cebo de Zul'Aman majestuoso"] = {
1225944,
1226227,
},
["Cebo de Harandar majestuoso"] = {
1225945,
1226228,
},
["Cebo de la Tormenta del Vacío majestuoso"] = {
1225946,
1226229,
},
["Inicio de misión: Canción Eterna"] = {
1225947,
},
["Cebo de gran bestia"] = {
1225948,
1226230,
},
["Cólera de rectitud"] = {
1225949,
1253060,
},
["Transportar batería"] = {
1225953,
1225986,
1225991,
1225993,
1225997,
1225998,
1226003,
1226036,
1226050,
},
["Inicio de misión: Zul'Aman"] = {
1225957,
},
["Inicio de misión: Harandar"] = {
1225958,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Inicio de misión: Tormenta del Vacío"] = {
1225963,
},
["Inicio de misión: Arator"] = {
1225964,
},
["Traslado arqueado"] = {
1225966,
},
["Baba devoradora"] = {
1225974,
1252058,
1303526,
},
["[DNT] Teleport: Dalaran"] = {
1225977,
},
["Protección del bronce"] = {
1225990,
},
["Camuflaje de Halazzi"] = {
1225999,
},
["Llama de Jan'alai"] = {
1226010,
1235180,
1235507,
},
["Golpe mataestrellas"] = {
1226018,
1226024,
1226025,
1226347,
1226360,
1226442,
1226449,
1249037,
},
["[DNT] Face Terminas"] = {
1226020,
},
["Nova mataestrellas"] = {
1226042,
},
["[DNT] Summon Swiftsting"] = {
1226043,
},
["[DNT] Entry - Player Choice, Basic Run"] = {
1226047,
1242575,
1242683,
1243529,
1294022,
},
["[DNT] Entry - Player Choice, Abundant Run"] = {
1226049,
1242577,
1242684,
1243530,
},
["[DNT] Entry - Player Choice"] = {
1226051,
1242579,
1242685,
1243527,
},
["Eliminar rayas enlazadas"] = {
1226052,
1226054,
},
["[DNT] Entry - Player Choice, Door Open"] = {
1226056,
1242573,
1242686,
1243528,
},
["[DNT] Phase Transition Begin - Teleport"] = {
1226059,
},
["Nódulo de septaria"] = {
1226062,
},
["Mordisco distorsionado"] = {
1226064,
},
["Depósitos ricos"] = {
1226065,
},
["Depósitos de vetas"] = {
1226066,
},
["Invite Menu [DNT]"] = {
1226067,
},
["Depósitos imbuidos de Luz"] = {
1226068,
},
["Depósitos salvajes"] = {
1226069,
},
["Depósitos primigenios"] = {
1226070,
},
["Depósitos ligados al Vacío"] = {
1226072,
},
["Reloj Arcano"] = {
1226081,
},
["Nexo de cristal volátil"] = {
1226088,
},
["Nexo de cristal"] = {
1226089,
},
["Ritual Cast [DNT]"] = {
1226090,
},
["[DNT] Fire: Medium"] = {
1226094,
},
["[DNT] Fire: BIG"] = {
1226099,
},
["[DNT] Fire: HUGE"] = {
1226100,
},
["Void Empowerment Beam [DNT]"] = {
1226102,
},
["Ola de choque pulverizadora"] = {
1226104,
},
["Don de Sethraliss"] = {
1226131,
},
["Send Event, conditioned [DNT] TO DEPRECATE"] = {
1226142,
1226374,
1227601,
1227611,
1227613,
},
["Cronocorsario"] = {
1226144,
},
["Activar recolector"] = {
1226152,
1231570,
},
["Reiniciar recolector y Forja de Maná"] = {
1226153,
1252435,
1254780,
},
["[DNT] Berserker Faction Override"] = {
1226155,
},
["[DNT] AOE Taunt - Periodic"] = {
1226156,
},
["Cebo de loa de la suerte"] = {
1226157,
1235312,
1237964,
},
["Resguardo de pescador Amani"] = {
1226159,
1237919,
1237920,
},
["Cebo de cazador de sangre"] = {
1226160,
1235486,
1237974,
},
["Cebo de pulpo ominoso"] = {
1226161,
1237965,
},
["[DNT] Torentia Key Consume Override"] = {
1226162,
},
["Maintain Summon - Halduron [DNT]"] = {
1226163,
1226164,
},
["Raciones de errante"] = {
1226166,
},
["Mezcla quel'dorei"] = {
1226168,
1259657,
},
["Festín floreciente"] = {
1226169,
1237104,
1259656,
},
["Bento de campeón"] = {
1226170,
},
["Asado real"] = {
1226171,
},
["Cazador de sangre estofado"] = {
1226172,
},
["Calamares carmesíes"] = {
1226173,
},
["Tetra ahumado sabroso"] = {
1226174,
},
["Celebración de Harandar"] = {
1226175,
1259658,
},
["Cangrejo de las raíces con mantequilla"] = {
1226176,
},
["Pinchos relumbrantes"] = {
1226177,
},
["Plato de horror al Vacío"] = {
1226178,
},
["Luminileta abrasado por el sol"] = {
1226179,
},
["Rollos de pescado besados por el Vacío"] = {
1226180,
},
["Alitas de sabio de distorsión"] = {
1226181,
},
["Filete rozado por la vileza"] = {
1226182,
},
["Chuletas Arcanas"] = {
1226183,
},
["Mezcla de pescador crepuscular"] = {
1226184,
},
["Filete Piroarcano"] = {
1226185,
},
["Colas de sabio"] = {
1226186,
},
["Colaflora frito"] = {
1226187,
},
["Budin de Canción Eterna"] = {
1226188,
},
["Delicia de La Fuente del Sol"] = {
1226189,
},
["Higos bayavil"] = {
1226190,
},
["Cena al calor del hogar"] = {
1226191,
},
["Chuletas envueltas en cardos de sangre"] = {
1226192,
},
["Té de lirio de maná"] = {
1226193,
},
["Té de hojargenta"] = {
1226194,
},
["Té de sanguispino"] = {
1226195,
},
["Té de flor de tranquilidad"] = {
1226196,
},
["Té de azerraíz"] = {
1226197,
},
["Pinchos de floración"] = {
1226198,
},
["Estofado imbuido de maná"] = {
1226199,
},
["Galletas especiadas"] = {
1226200,
},
["Plato combinado de Lunargenta"] = {
1226201,
},
["Mezcla de batidor"] = {
1226202,
},
["Bocadillo rápido"] = {
1226203,
},
["Aperitivo portátil"] = {
1226204,
},
["Hojas de infinidad"] = {
1226216,
1227671,
1227672,
1227675,
1227677,
1258746,
},
["Runas de Despertar"] = {
1226222,
1226231,
1226233,
1226245,
1226249,
1226252,
1227667,
1227750,
},
["¡Capturar!"] = {
1226225,
1271084,
},
["Inyector cósmico"] = {
1226232,
1242255,
1242261,
1258761,
},
["Invocar bestia majestuosa de Canción Eterna"] = {
1226234,
},
["Invocar bestia majestuosa de Zul'Aman"] = {
1226235,
},
["Invocar bestia majestuosa de Harandar"] = {
1226236,
},
["Invocar bestia majestuosa de la Tormenta del Vacío"] = {
1226237,
},
["Invocar gran bestia"] = {
1226238,
},
["<DNT> Conversation 1 Kill Credit"] = {
1226239,
},
["<DNT> Conversation 2 Kill Credit"] = {
1226240,
},
["<DNT> Conversation 3 Kill Credit"] = {
1226241,
},
["Fanatismo por la Luz"] = {
1226256,
},
["Recién envuelto"] = {
1226266,
},
["Port to Staging Area (visual on self)"] = {
1226268,
},
["Play RTC: ETV [DNT]"] = {
1226271,
1239539,
},
["Play RTC: LTV [DNT]"] = {
1226273,
1239612,
},
["Play RTC: DTV [DNT]"] = {
1226274,
},
["[DNT] Force Amani Faction - Hostile"] = {
1226275,
},
["Battle for Azeroth Timewalking Marker"] = {
1226276,
},
["Aullido entrópico"] = {
1226277,
1270279,
},
["[DNT] Phase Transition Begin - Screen Fade -> Teleport"] = {
1226279,
},
["[DNT] Cosmetic - Amani Wagon Beast Reigns"] = {
1226283,
1256041,
1269207,
},
["Orden espantosa"] = {
1226285,
1226287,
},
["Entrar en portal"] = {
1226293,
1226639,
1226642,
1226702,
1226706,
1226708,
},
["Ladrido de invocación"] = {
1226294,
1226295,
1226297,
1226301,
1226302,
1226307,
1226329,
},
["Devorador enclenque"] = {
1226298,
},
["Consumidor"] = {
1226299,
},
["Thrrrdgl"] = {
1226305,
},
["Evocar espíritu"] = {
1226308,
1248700,
},
["Atadura de infusión"] = {
1226311,
1226312,
1226314,
1226315,
1230505,
1237173,
1237891,
1238197,
1238751,
1238923,
1239800,
1243776,
},
["Arco largo de fibra abisal"] = {
1226316,
1242279,
1242281,
1242285,
1258844,
},
["Seda viviente"] = {
1226318,
1226322,
1226366,
},
["Wave Event: Orweyna (DNT)"] = {
1226319,
},
["Icor Arcano"] = {
1226321,
1235797,
1243771,
1245318,
},
["Visión titánica"] = {
1226323,
1226328,
1226338,
},
["Cancel Summon (DNT)"] = {
1226325,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms (DAS)"] = {
1226327,
},
["Ping Summons (DNT)"] = {
1226332,
},
["Armonización titánica"] = {
1226333,
1226348,
},
["Muerte giratoria"] = {
1226339,
1226587,
1226605,
1226610,
1226641,
},
["Bastón de desintegración"] = {
1226342,
1227632,
1227636,
1227638,
1258836,
},
["Cercenador de distorsión"] = {
1226351,
1241326,
1241328,
1241335,
1241341,
1258935,
},
["Mención de la Orden de Ascuas"] = {
1226352,
},
["Mención del Almirantazgo de la Casa Valiente"] = {
1226353,
},
["Mención del Despertar de la Tormenta"] = {
1226356,
},
["Mención de la Séptima Legión"] = {
1226361,
},
["Cicatriz Crepuscular"] = {
1226362,
1226363,
},
["[DNT] Create Arena"] = {
1226370,
},
["Tether Break Trigger [DNT]"] = {
1226376,
},
["Mención de los ankoan Hojamarea"] = {
1226379,
},
["(DNT) Kill Credit"] = {
1226382,
},
["Órbita oscura"] = {
1226384,
},
["Recolector activado"] = {
1226386,
},
["Electrocución errante"] = {
1226389,
1226398,
1237734,
1239139,
1244109,
},
["Mención de la Expedición de Talanji"] = {
1226390,
},
["Mención de los Voldunai"] = {
1226391,
},
["Mención de los Defensores del Honor"] = {
1226392,
},
["Ráfaga de sobreinfusión"] = {
1226394,
1226395,
1236759,
1248318,
1250175,
},
["Magister - Common A [DNT]"] = {
1226397,
},
["Mención del Imperio Zandalari"] = {
1226399,
},
["Mención de los Desencadenados"] = {
1226400,
},
["Vinculación en masa"] = {
1226401,
1226427,
1226437,
1241901,
1241904,
1241905,
1241906,
1241910,
1241915,
1241918,
1241927,
1245489,
1254484,
1254487,
1254488,
1254489,
1254490,
},
["Mención de los Campeones de Azeroth"] = {
1226403,
},
["Imagen soberana"] = {
1226404,
},
["Mención de los Buscadores Tortolianos"] = {
1226405,
},
["Mención de la Resistencia de Pernoóxido"] = {
1226410,
},
["[DNT]Cancel Astral Timepiece Aura"] = {
1226411,
},
["Ada la Dulcérrima"] = {
1226412,
},
["Afectado por Quiebraestrellas"] = {
1226413,
1226417,
1226418,
1226420,
},
["Mención del Acuerdo de Uldum"] = {
1226419,
},
["Lince imperial radiante"] = {
1226421,
},
["[DNT] Hover Cosmetic"] = {
1226425,
},
["Energy Controller 1 [DNT]"] = {
1226428,
},
["Ruptura de la nada"] = {
1226441,
1226443,
1227209,
},
["Destino herido"] = {
1226444,
},
["Égida resonante"] = {
1226445,
1226505,
},
["Aspecto de escamas"] = {
1226448,
},
["Aspecto de colmillos"] = {
1226450,
},
["Potenciación maléfica"] = {
1226469,
},
["Añadir cajón de almacenamiento bendecido por la luna"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Añadir biombo Cenarion"] = {
1226472,
},
["Añadir cama lujosa de Val'sharah"] = {
1226473,
},
["Añadir alfombra rectangular Cenarion"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Añadir escritorio kaldorei"] = {
1226476,
},
["Reunión de almas"] = {
1226478,
1235769,
1243479,
1245957,
},
["Senda de la escalera de color"] = {
1226482,
},
["Ritual interrumpido"] = {
1226492,
},
["Fragmento de naaru"] = {
1226494,
},
["[DNT] Void Teleport In"] = {
1226506,
1266670,
},
["Erizo de la cosecha primaveral"] = {
1226511,
},
["Zona potenciada Sagrada"] = {
1226512,
},
["Minas Reptaterra"] = {
1226516,
1226573,
},
["Errante del bosque encantado"] = {
1226531,
},
["Erizo de la cosecha invernal"] = {
1226532,
},
["Erizo de la cosecha otoñal"] = {
1226533,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Enable"] = {
1226535,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Disable"] = {
1226536,
},
["Ocultar ubicación"] = {
1226541,
},
["Foso del Pavor"] = {
1226542,
1226579,
},
["Brecha Deslizante"] = {
1226543,
1226577,
},
["Espiral Serpenteante"] = {
1226544,
1226583,
},
["Infrastillo"] = {
1226545,
1226570,
},
["Capricho Fúngico"] = {
1226546,
1226571,
},
["Caverna del Micomante"] = {
1226547,
1226575,
},
["Reposo de Kriegval"] = {
1226548,
1226572,
},
["Estación de Bombeo"] = {
1226549,
1226578,
},
["Tak-Rethan"] = {
1226551,
1226582,
},
["Sagrario del Ocaso"] = {
1226552,
1226568,
},
["Canal Callejero"] = {
1226553,
1226588,
},
["Excavación 9"] = {
1226555,
1226584,
},
["Esconderse en la hierba"] = {
1226556,
},
["Asalto Archivístico"] = {
1226558,
1226599,
},
["Modo de foto etérea"] = {
1226559,
},
["SELFI etérea"] = {
1226561,
},
["Escondido en la hierba"] = {
1226564,
},
["Cancel Aura: Phase Diving"] = {
1226581,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q6 Complete"] = {
1226592,
},
["[DNT] Cosmetic Channel"] = {
1226593,
1226615,
1259405,
1259406,
1259448,
1259449,
1259478,
1259479,
1264056,
1264057,
},
["Ojo vigilante"] = {
1226600,
1256692,
1256705,
1256779,
1257092,
1257356,
1259636,
1271580,
1271608,
1271609,
1271611,
1271612,
1282243,
1286027,
},
["Nube de humo shul'ka"] = {
1226604,
},
["Detector de reacción"] = {
1226622,
},
["Mirando hacia la canalización"] = {
1226628,
},
["Fragmento cósmico"] = {
1226656,
},
["[DNT] Tracking Data Flag: G-99 Breakneck Upgrade"] = {
1226661,
},
["Salsa picante del Incontinental"] = {
1226665,
1226666,
1226667,
1226668,
},
["Desfibriladores de los cárteles"] = {
1226675,
1226676,
1226677,
1226678,
1226679,
1235399,
1235400,
},
["Create Rewards Card [DNT]"] = {
1226681,
},
["En las llamas"] = {
1226693,
1267045,
},
["[DNT] Boss Jump"] = {
1226698,
1226707,
},
["Anti-gravity Area Trigger (DNT)"] = {
1226704,
},
["Mantener La Fuente del Sol"] = {
1226712,
1226715,
1235787,
1235788,
1243066,
1245717,
1245732,
1264510,
1264511,
1264542,
},
["Invocar a Brillotallo"] = {
1226714,
},
["Misil de Sombra periódico"] = {
1226717,
},
["Trampa sedosa"] = {
1226721,
},
["[DNT] Void Bait Boss Emote"] = {
1226723,
},
["Anulación Arcana"] = {
1226724,
1242151,
},
["[DNT] Lock Conversation Ping"] = {
1226732,
},
["Guardián de portal"] = {
1226733,
},
["Escriba de almas - Muerta"] = {
1226736,
},
["Nuclimera de Llama fría"] = {
1226740,
},
["Colapso de portal"] = {
1226741,
1226742,
1226744,
1226786,
1226838,
1226861,
1226863,
1226866,
1226870,
},
["Weechi"] = {
1226743,
},
["[DNT] Exit Vehicle - Involuntary"] = {
1226748,
},
["Escrito sacralizado"] = {
1226749,
1226754,
1226755,
1226756,
1226757,
},
["Calor de la llama"] = {
1226753,
},
["Eventos repetibles - Dúos despiadados - Cofre de recompensa - Ya abierto"] = {
1226759,
},
["Gran cuervo del profeta"] = {
1226760,
},
["Evento repetible - Dúos despiadados - Teletransporte a campamento - Desde la cúpula (indicador)"] = {
1226767,
},
["[DNT] Summon Blood Elf"] = {
1226769,
1226773,
},
["[DNT] Plunderstorm Mainline Power Push Loot"] = {
1226770,
1226960,
1227135,
},
["<DNT> Play RTC"] = {
1226772,
1278121,
},
["¡Huyendo!"] = {
1226776,
1255678,
1255681,
},
["Mirada titánica"] = {
1226777,
},
["[DNT] Pet Detection"] = {
1226784,
},
["Terror entrópico"] = {
1226788,
},
["Tocado por la falla"] = {
1226790,
1226937,
},
["[Do not use]Astral Infusion Burst"] = {
1226817,
1226821,
1226824,
1228441,
},
["Summon Flying Mount [DNT]"] = {
1226818,
1285487,
1285492,
},
["Resguardo de Wey'nan"] = {
1226822,
1226835,
1226987,
1228028,
},
["Partir astilla de madera de Luz"] = {
1226825,
},
["Orbe de desgarre de alma"] = {
1226827,
1241090,
},
["[DNT] End Q02a"] = {
1226828,
},
["Fragmentos de gemas"] = {
1226831,
},
["Melodía de luto"] = {
1226839,
},
["Maniatado"] = {
1226840,
},
["Repeatable Event - Dastardly Duos - Rideable Vehicle - UNUSED"] = {
1226847,
},
["Nuclimera vilnata"] = {
1226851,
},
["Nuclimera de magma"] = {
1226855,
},
["Nuclimera lavanata"] = {
1226856,
},
["Retroceso del Nexo"] = {
1226859,
},
["Evento repetible - Dúos despiadados - Vehículo conducible - Conducir (Llave maestra)"] = {
1226860,
},
["Tormenta Geoarcana primigenia"] = {
1226862,
1226867,
1226875,
1226876,
1226877,
1226908,
1230115,
},
["Por la Esperanza de la Luz"] = {
1226872,
1226873,
},
["Colisión de estrellas"] = {
1226879,
},
["Private Conversation, conditioned [DNT]"] = {
1226880,
1266049,
},
["[DNT] In Scrying Area"] = {
1226885,
},
["[DNT] Leaving Scrying Area - Warning"] = {
1226886,
},
["Magia débil"] = {
1226887,
},
["[DNT] Leaving Scrying Area - Cancel Aura"] = {
1226888,
},
["[DNT] Leaving Scrying Area - Wrapper"] = {
1226889,
},
["Add Decor 714 To Storage"] = {
1226892,
},
["Add Decor 715 To Storage"] = {
1226893,
},
["Add Decor 716 To Storage"] = {
1226894,
},
["Add Decor 717 To Storage"] = {
1226895,
},
["Add Decor 718 To Storage"] = {
1226896,
},
["Add Decor 719 To Storage"] = {
1226897,
},
["Añadir telescopio del Relicario"] = {
1226898,
},
["Cubo de seda"] = {
1226900,
},
["Corte de cosecha"] = {
1226903,
},
["Send Event - Quests Accepted"] = {
1226904,
},
["Espacio Desvinculado"] = {
1226906,
},
["Trituración dimensional"] = {
1226909,
1227005,
1227020,
},
["Vela de seguridad de Carreritas"] = {
1226910,
1226914,
},
["Contenedor lleno de seda"] = {
1226911,
},
["Magister - Common B [DNT]"] = {
1226920,
},
["Magister - Uncommon [DNT]"] = {
1226921,
},
["Magister - Rare [DNT]"] = {
1226922,
},
["Magister - Epic [DNT]"] = {
1226923,
},
["Transferencia de nivel 1+"] = {
1226925,
},
["Transferencia de nivel 2+"] = {
1226926,
},
["Transferencia de nivel 3+"] = {
1226927,
},
["Transferencia de nivel 4+"] = {
1226928,
},
["Transferencia de nivel 5+"] = {
1226929,
},
["Transferencia de nivel 6+"] = {
1226930,
},
["Transferencia de nivel 7+"] = {
1226932,
},
["Transferencia de nivel 8+"] = {
1226933,
},
["Transferencia de nivel 9+"] = {
1226934,
},
["Transferencia de nivel 10+"] = {
1226935,
},
["Transferencia de nivel 11+"] = {
1226936,
},
["Reacción del polvo de Aln"] = {
1226939,
},
["Leyendas perdidas - Volver a aceptar"] = {
1226940,
},
["Teme a la oscuridad"] = {
1226941,
1315479,
1315587,
},
["Señor Mans"] = {
1226942,
},
["Oscuridad amarga"] = {
1226943,
},
["<En fase al combate>"] = {
1226944,
},
["Locura ciega"] = {
1226946,
},
["Escudo de penumbra"] = {
1226948,
},
["<DNT> Channel Beam"] = {
1226953,
},
["Mordeduras Arcanas"] = {
1226954,
1226955,
},
["Llamarada abisal"] = {
1226962,
1226964,
1226967,
1226968,
1226979,
},
["<DNT> Play ARTC"] = {
1226966,
},
["Conversation: Setup [DNT]"] = {
1226980,
1277273,
},
["Gran cuervo del archimago"] = {
1226983,
},
["Bajo el manto de la oscuridad"] = {
1226995,
},
["Detener a la Cruzada"] = {
1227000,
1227004,
},
["[DNT] Q02ab Accept Event"] = {
1227002,
},
["Luz de Liadrin"] = {
1227007,
1227009,
},
["Arenas k'areshi"] = {
1227013,
1227014,
},
["Freno del Vacío"] = {
1227026,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Invocar freno"] = {
1227028,
},
["Estandarte despiadado"] = {
1227030,
},
["Cultivo Arcano"] = {
1227031,
1231542,
1231699,
1231702,
},
["Shul'ka Event [DNT]"] = {
1227034,
},
["Emboscada de hoja del Vacío"] = {
1227048,
1227049,
1227050,
1227051,
1248979,
},
["Cosmetic - Explosion [DNT]"] = {
1227053,
},
["Manifestation Beam [DNT]"] = {
1227054,
},
["Crujiente"] = {
1227061,
},
["Podio de ganador"] = {
1227063,
},
["Cubierto de Vacío"] = {
1227065,
1232179,
},
["Malabola picante"] = {
1227066,
},
["[DNT] Devourer Vortex"] = {
1227068,
},
["Cubierto de yema"] = {
1227069,
1271972,
},
["Acompañado por Zul'jarra"] = {
1227071,
},
["Podio de ganador, puntuación máxima"] = {
1227073,
},
["Da la talla: Nivel de objeto promedio"] = {
1227074,
},
["<DNT> Zul'jarra Summon"] = {
1227075,
},
["Tyrannotortus"] = {
1227076,
},
["Nacido del Vacío"] = {
1227078,
},
["[DNT] Cancel Sea's Bounty Aura"] = {
1227083,
},
["<DNT> Summon Zul'jarra"] = {
1227089,
},
["<DNT> Summon Zul'jin"] = {
1227090,
},
["<DNT> Summon Liadrin"] = {
1227091,
},
["<DNT> Followers"] = {
1227092,
},
["Lanzando desde el cuaderno saqueado"] = {
1227100,
},
["Corromper esencia"] = {
1227102,
1255438,
},
["12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Doodad Spell Visual (DAS)"] = {
1227103,
},
["[DNT] Ride Through Maisara"] = {
1227104,
1227106,
1227116,
1227125,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger (Hufton)"] = {
1227105,
},
["Bendición de Halazzi"] = {
1227122,
1235249,
1235499,
1250998,
},
["Resguardo de la Llama sagrada"] = {
1227124,
},
["Add Decor 721 To Storage"] = {
1227129,
},
["Add Decor 722 To Storage"] = {
1227130,
},
["Add Decor 723 To Storage"] = {
1227131,
},
["Add Decor 724 To Storage"] = {
1227132,
},
["Add Decor 725 To Storage"] = {
1227133,
},
["Oleada aviesa"] = {
1227140,
1227163,
1227226,
1227227,
},
["Incremento de evento de piedra rúnica"] = {
1227143,
1233493,
1233593,
1238805,
1240398,
},
["En tu vecindario"] = {
1227147,
},
["Cebo del Vacío"] = {
1227158,
1227174,
1235967,
},
["Fuego justo"] = {
1227162,
1248715,
1307443,
1307446,
1307447,
1307449,
1316402,
1316403,
1316404,
1316405,
1320624,
1320642,
},
["Escuchando a escondidas"] = {
1227171,
1227199,
},
["[DNT] Void Tug of War"] = {
1227173,
},
["Añadir candelabro de hierro forjado"] = {
1227187,
},
["Heraldo de Sa'bak"] = {
1227192,
},
["[DNT] Summon voidspawn"] = {
1227195,
},
["Colisión cósmica"] = {
1227197,
1227264,
1300372,
},
["Runa de Estrellas del infinito superiores"] = {
1227206,
},
["Escudo de Senn"] = {
1227208,
1232974,
},
["Portal al centro Amani"] = {
1227213,
},
["Agitación voraz"] = {
1227221,
1227224,
1227225,
1227233,
},
["[DNT] Boss Spawn in Visual"] = {
1227222,
},
["[DNT] Despawn RP Clone"] = {
1227230,
},
["Escudo de Bellamy"] = {
1227243,
},
["Líder"] = {
1227246,
},
["Paso de fase"] = {
1227250,
},
["Bendecido por Sa'bak"] = {
1227251,
},
["Proyección mágica"] = {
1227253,
},
["[DNT] Restart Quest"] = {
1227255,
1227260,
},
["Babas volátiles"] = {
1227259,
},
["Hebra perforadora"] = {
1227261,
1227263,
1227265,
1227742,
1237212,
1237907,
1245602,
1250388,
},
["Aniquilación de deshilachado de alma"] = {
1227276,
1227277,
1227279,
1240197,
1240865,
1241357,
1246539,
},
["[Do not use]Mystic Orbstorm"] = {
1227281,
1227282,
1227283,
},
["Infusión Arcanorrúnica"] = {
1227284,
1227285,
1227329,
1237103,
},
["Escudo de Faol"] = {
1227287,
1232975,
},
["Runa de Herida sangrante superior"] = {
1227288,
},
["Runa de Apéndice retorcido superior"] = {
1227294,
},
["Evento repetible - Dúos despiadados - Foco inclinado"] = {
1227307,
},
["Runa del Ritual del Vacío superior"] = {
1227311,
},
["Fase 4"] = {
1227318,
1239420,
},
["Sol quebrado de fase 4"] = {
1227320,
},
["Arcane Projector - Aura Required [DNT]"] = {
1227321,
},
["Proyector Arcano"] = {
1227322,
1227324,
},
["Recolector desactivado"] = {
1227323,
},
["Arcane Projector - Cancel Everything [DNT]"] = {
1227325,
},
["Recolector energizado"] = {
1227332,
},
["Rayo frenético"] = {
1227344,
},
["Cataclismo astral"] = {
1227347,
1227348,
1237131,
1237134,
},
["Invocar a Leona Zancadaoscura"] = {
1227356,
1227357,
1258569,
1258570,
1261656,
1261657,
},
["Campo de fuego"] = {
1227363,
1227366,
},
["Conchadestrozo"] = {
1227367,
1227373,
},
["Revestimiento de cristal"] = {
1227378,
},
["Estandarte de la Radiancia de la Llama"] = {
1227383,
},
["En combate"] = {
1227387,
1227391,
1250104,
1250206,
1251217,
1251218,
1293105,
},
["[DNT] Summon Rare - Camp 002 - Rare 001"] = {
1227389,
},
["[DNT] Summon Rare - Camp 004 - Rare 002"] = {
1227396,
},
["Teletransporte de fase 1"] = {
1227398,
},
["[DNT] Stack of aura visual"] = {
1227399,
1227402,
1227403,
1227404,
1227405,
},
["Reiniciar Provocar"] = {
1227407,
},
["[DNT] Summon Rare - Camp 007 - Rare 002"] = {
1227408,
},
["Gossip Ping [DNT]"] = {
1227411,
},
["Zap Filter [DNT]"] = {
1227412,
},
["Potenciación de huida"] = {
1227413,
1235627,
1235629,
},
["Disruptor Arcano"] = {
1227414,
1227535,
1227537,
},
["[DNT] Summon Rare - Camp 021 - Rare 002"] = {
1227415,
},
["[DNT] Summon Rare - Camp 023 - Rare 002"] = {
1227418,
},
["[DNT] Summon Rare - Camp 024 - Rare 002"] = {
1227419,
},
["Presencia hambrienta"] = {
1227420,
1251978,
},
["Mirada desde arriba"] = {
1227422,
1277434,
},
["[DNT] Xal'atath Dissolve In"] = {
1227424,
},
["[DNT] Xal'atath Dissolve Out"] = {
1227425,
1257596,
},
["Muerte desde arriba"] = {
1227426,
1227430,
1250732,
1253310,
1277696,
},
["Rastreador de runa de Despertar"] = {
1227428,
},
["Summon the Haranir [DNT]"] = {
1227445,
},
["Summon Shul'ka [DNT]"] = {
1227446,
},
["Summon Orweyna [DNT]"] = {
1227447,
},
["[DNT] Cosmetic - Invisible Channel (Always Face Target)"] = {
1227449,
},
["Dispensador de runas destartalado"] = {
1227451,
},
["¡Grandes ganancias!"] = {
1227453,
},
["¡Gana a lo grande!"] = {
1227454,
},
["¡Grandes pérdidas!"] = {
1227456,
},
["Transformación lacerante"] = {
1227461,
},
["Salto lacerante"] = {
1227465,
1227467,
},
["Evento repetible - Dúos despiadados - Desmontar tanque de fuegos artificiales"] = {
1227473,
},
["11.2 Faction Feature - Set Level and Gear Level Boss Whisper Warning [DNT]"] = {
1227474,
},
["Ritual del despertar"] = {
1227477,
1227479,
1227668,
1289683,
1289734,
1295124,
},
["Tornado de Vacío"] = {
1227482,
},
["Elaborando elixir"] = {
1227497,
1232845,
1304120,
},
["Invocar huérfano de Khaz Algar"] = {
1227498,
},
["Chillido lacerante"] = {
1227500,
},
["Play RTC: Shaladrassil Overrun [DNT]"] = {
1227505,
},
["Play RTC: Haranir Elders Refuse [DNT]"] = {
1227507,
},
["Feromonas potenciadoras"] = {
1227511,
},
["Llevando madera de Luz"] = {
1227519,
},
["Pinchos de Shul'ka"] = {
1227521,
},
["Intervención de Amarakk"] = {
1227523,
1227525,
},
["[DNT] Arcane Zap"] = {
1227526,
1227545,
},
["RP (DNT)"] = {
1227527,
},
["12.0 Delves - Eversong01 - Escape Rope: 2. Teleport (Hufton)"] = {
1227531,
},
["12.0 Delves - Eversong01 - Escape Rope: 1. Prompt (Hufton)"] = {
1227532,
},
["Muerte en el aire"] = {
1227533,
1275631,
},
["Invocación de atacante de ring de batalla"] = {
1227536,
},
["Jabalina de madera de Luz"] = {
1227538,
1227539,
1227588,
},
["[DNT] Arcane Ritual"] = {
1227544,
},
["Salto con carga"] = {
1227547,
1255192,
},
["Cosmos devorador"] = {
1227555,
1227556,
1227557,
1227559,
1238843,
1238865,
1238882,
1261387,
1261388,
},
["Escarcha marchitadora"] = {
1227560,
},
["Evento repetible - Dúos despiadados - Juguete - Estandarte - En cúpula - Amenaza"] = {
1227561,
},
["Ira inflexible"] = {
1227563,
},
["Llevar cajón de los nagas (nadar)"] = {
1227569,
},
["Montando guardia"] = {
1227570,
1227625,
},
["Marcar Leona - Ramon'ta derrotado"] = {
1227575,
},
["Pisotón de plantas"] = {
1227577,
},
["Golpes de gema"] = {
1227582,
},
["Golpe de gema"] = {
1227586,
},
["Aullido del invierno"] = {
1227587,
},
["Play Camera Grab Scene (DNT)"] = {
1227592,
1247673,
1248494,
1251459,
1261105,
1263375,
1282948,
1284011,
1285590,
1290387,
1290403,
1296181,
1296186,
1302233,
},
["Play Timeline Scene (DNT)"] = {
1227593,
1235029,
1236995,
1237116,
1239499,
1239660,
1240327,
1242625,
1246380,
1250090,
1253626,
1277832,
1282853,
1283588,
1283782,
1285653,
1286062,
1286065,
1288669,
1288670,
1288882,
1292013,
1292835,
1298771,
1306210,
1306271,
1306309,
1308080,
1311088,
1317697,
1320989,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Score (on player)"] = {
1227597,
},
["Conjunción entrópica repartediversión"] = {
1227604,
},
["Energy Bar [DNT]"] = {
1227605,
1309059,
},
["Endurecedor abisal repartediversión"] = {
1227607,
},
["Tentáculo cuestionable"] = {
1227612,
},
["[DNT] Kill Credit - Javelin Sharpened"] = {
1227614,
},
["[DNT] Legendary Cloak Talent Config"] = {
1227617,
},
["Repeatable Event - Dastardly Duos - Grant Credit - Win"] = {
1227620,
},
["Modificación de escala 200-300%"] = {
1227630,
},
["[DNT] Exclude Summon"] = {
1227634,
},
["Ahuyentar halcón zancudo"] = {
1227643,
1233791,
},
["Cosmetic - Small Explosion [DNT]"] = {
1227644,
},
["combat target: Rutaani (DNT)"] = {
1227645,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Mite Kill Credit [DNT]"] = {
1227648,
},
["Iniciar fase del ritual"] = {
1227649,
1227969,
},
["Disipador de sombras"] = {
1227652,
},
["Summon Mite Big Boys [DNT]"] = {
1227653,
},
["Trigger IGC [DNT]"] = {
1227654,
},
["Summon Mite [DNT]"] = {
1227655,
},
["Conversation: Payoff [DNT]"] = {
1227657,
},
["Puños del Señor del Vacío"] = {
1227659,
1227663,
1227665,
1227864,
1243053,
1243054,
1243055,
1243056,
1243057,
1244609,
1244610,
1252103,
},
["Cosmetic - Ward [DNT]"] = {
1227664,
},
["[DNT] Q05 Power Bar"] = {
1227670,
},
["Embate de fragmento"] = {
1227676,
},
["Llevar cajón de los nagas (de pie)"] = {
1227678,
},
["Matanza de Carl"] = {
1227679,
1227697,
1227701,
1227937,
1227938,
},
["[DNT] Dissolve Out"] = {
1227680,
},
["Tajo hambriento"] = {
1227681,
1227682,
1227685,
1239123,
1239127,
1239507,
1239519,
1239525,
1239541,
1239542,
},
["Bloqueador de Embate de fragmento"] = {
1227683,
},
["[DNT] Kill Credit - Wood Chopped"] = {
1227687,
},
["Olvido volátil"] = {
1227688,
1227705,
1227757,
1227761,
1227763,
1227766,
1227767,
1227780,
1229334,
1229335,
1229379,
1233991,
1233993,
1234011,
1234012,
1235150,
1235152,
},
["Embate de seda"] = {
1227689,
},
["Entangling Roots Casting [DNT]"] = {
1227693,
},
["Golpe de revés contra acechador objetivo"] = {
1227698,
},
["[DNT] Kill Credit - Javelin Placed"] = {
1227706,
},
["Aplicar aceite de ceniza de dracohalcón"] = {
1227708,
1227709,
1227711,
},
["[DNT] Ethereal Arcane Cloak"] = {
1227712,
},
["Fusionar alavacío"] = {
1227715,
1227734,
1227891,
1227897,
1227898,
},
["Add Decor 744 To Storage"] = {
1227716,
},
["[DNT] Cosmetic - Coal Visual"] = {
1227717,
},
["Greater Alndust Spawn Spell [DNT]"] = {
1227718,
},
["Forma espectral"] = {
1227721,
1229378,
},
["Aplicando polvo de Aln"] = {
1227725,
},
["[DNT] Cosmetic Light"] = {
1227726,
},
["Conversation Aura: Talk/Salute [DNT]"] = {
1227731,
},
["Stun DR Tracker"] = {
1227732,
},
["La llamada de la llama"] = {
1227740,
1227771,
},
["[DNT] Dismiss Summon"] = {
1227741,
},
["[DNT] Breadcrumb Questgiver Spawn Aura"] = {
1227743,
},
["[DNT] Shortsighted Darkness"] = {
1227744,
1239320,
},
["Pinging Guards [DNT]"] = {
1227762,
},
["Customer Controller - Alliance [DNT]"] = {
1227764,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["[DNT] Despawn Instantly"] = {
1227770,
},
["Prey Hunt Meter - Stacks [DNT]"] = {
1227773,
1230201,
1231135,
},
["Energy Controller 2 [DNT]"] = {
1227775,
},
["Reforjar máscara del némesis"] = {
1227781,
},
["Invasiones del más allá"] = {
1227786,
},
["Sin desafíos"] = {
1227787,
},
["[DNT] Void Debuffed"] = {
1227788,
},
["Potenciado con madera de Luz"] = {
1227797,
},
["Player Adverts (DNT)"] = {
1227801,
},
["[DNT] Material Collection - TEST POINTS"] = {
1227802,
},
["Vengativo"] = {
1227821,
},
["Pausa y evaluación"] = {
1227822,
},
["[DNT] [AUTOGEN] Add Decor 749 To Storage"] = {
1227824,
},
["[DNT] [AUTOGEN] Add Decor 750 To Storage"] = {
1227825,
},
["Añadir jarra de madera"] = {
1227826,
},
["[DNT] [AUTOGEN] Add Decor 752 To Storage"] = {
1227827,
},
["[DNT] [AUTOGEN] Add Decor 753 To Storage"] = {
1227828,
},
["[DNT] [AUTOGEN] Add Decor 754 To Storage"] = {
1227829,
},
["[DNT] [AUTOGEN] Add Decor 755 To Storage"] = {
1227830,
},
["[DNT] [AUTOGEN] Add Decor 756 To Storage"] = {
1227831,
},
["[DNT] [AUTOGEN] Add Decor 757 To Storage"] = {
1227832,
},
["[DNT] [AUTOGEN] Add Decor 758 To Storage"] = {
1227833,
},
["Añadir bandeja de queso y mina de Dorn"] = {
1227834,
},
["[DNT] [AUTOGEN] Add Decor 760 To Storage"] = {
1227835,
},
["[DNT] [AUTOGEN] Add Decor 761 To Storage"] = {
1227836,
},
["[DNT] [AUTOGEN] Add Decor 762 To Storage"] = {
1227837,
},
["[DNT] [AUTOGEN] Add Decor 763 To Storage"] = {
1227839,
},
["[DNT] [AUTOGEN] Add Decor 764 To Storage"] = {
1227840,
},
["[DNT] [AUTOGEN] Add Decor 765 To Storage"] = {
1227841,
},
["Añadir escrito sobre nihilismo crepuscular abierto"] = {
1227842,
},
["[DNT] [AUTOGEN] Add Decor 767 To Storage"] = {
1227843,
},
["Añadir escrito sobre nihilismo crepuscular"] = {
1227844,
},
["[DNT] [AUTOGEN] Add Decor 769 To Storage"] = {
1227845,
},
["Implosión de esencia"] = {
1227848,
1231059,
1239975,
1239976,
1239980,
1261800,
},
["[DNT] [AUTOGEN] Add Decor 770 To Storage"] = {
1227853,
},
["[DNT] [AUTOGEN] Add Decor 482 To Storage"] = {
1227854,
},
["[DNT] [AUTOGEN] Add Decor 483 To Storage"] = {
1227855,
},
["[DNT] [AUTOGEN] Add Decor 484 To Storage"] = {
1227856,
},
["[DNT] [AUTOGEN] Add Decor 487 To Storage"] = {
1227857,
},
["[DNT] [AUTOGEN] Add Decor 488 To Storage"] = {
1227858,
},
["[DNT] [AUTOGEN] Add Decor 492 To Storage"] = {
1227859,
},
["[DNT] [AUTOGEN] Add Decor 493 To Storage"] = {
1227860,
},
["[DNT] [AUTOGEN] Add Decor 771 To Storage"] = {
1227861,
},
["[DNT] [AUTOGEN] Add Decor 772 To Storage"] = {
1227862,
},
["[DNT] [AUTOGEN] Add Decor 773 To Storage"] = {
1227863,
},
["Exceso de masa"] = {
1227865,
1227866,
1228206,
},
["[DNT] Arcane Holo Cosmetic"] = {
1227869,
},
["Hablar con Carl"] = {
1227872,
},
["11.1.7 Lorewalking - Elves - Sunwell Visual (AS)"] = {
1227873,
},
["Test Cone Explosion 2 Not USED"] = {
1227877,
},
["Ola de choque entrópica"] = {
1227881,
},
["Haz de reliquia"] = {
1227893,
1228101,
1228102,
},
["Disparando balista"] = {
1227901,
},
["[DNT] East Stave Spawngroup Event"] = {
1227903,
},
["[DNT] Central Stave Spawngroup Event"] = {
1227905,
},
["[DNT] West Stave Spawngroup Event"] = {
1227906,
},
["[DNT] Stun"] = {
1227908,
1231190,
},
["Vuelo surcacielos básico"] = {
1227912,
},
["Muerte del Vacío"] = {
1227913,
},
["Procesador de alimentos 3000"] = {
1227923,
1227925,
1227932,
1227936,
},
["[DNT] Bronze Teleport Visual"] = {
1227924,
},
["Rollo de tejido Arcano"] = {
1227926,
},
["Cuerda de agarre"] = {
1227927,
1227934,
},
["Personal de tripulación superviviente"] = {
1227929,
},
["Caminarraíces"] = {
1227930,
1227931,
1228145,
1238686,
1260226,
1260227,
1260715,
},
["Tejedura Arcana"] = {
1227935,
1227943,
},
["Test Spell 3 [DNT]"] = {
1227939,
},
["teleport (DNT)"] = {
1227941,
1228522,
1287515,
1287560,
1292908,
},
["Test Spell 4 [DNT]"] = {
1227942,
1283444,
},
["Emboscada de Machaque piscícola"] = {
1227945,
},
["Residuo de ritual"] = {
1227946,
1227951,
1227952,
1227953,
},
["Matrean Name Override [DNT]"] = {
1227949,
},
["Desvinculado"] = {
1227956,
},
["Invocar montura haranir"] = {
1227957,
1227960,
},
["Estado de la máscara"] = {
1227959,
},
["Lanzamiento de polvo de Aln"] = {
1227965,
},
["IU de bombardeo"] = {
1227966,
},
["Restablecer montura haranir"] = {
1227968,
1286534,
},
["Llevando fragmento del Vacío"] = {
1227972,
1227973,
1227974,
1240751,
},
["Blood Knight - Common A [DNT]"] = {
1227976,
},
["Farstrider - Common B [DNT]"] = {
1227977,
},
["Blood Knight - Epic [DNT]"] = {
1227978,
},
["Blood Knight - Rare [DNT]"] = {
1227979,
},
["Blood Knight - Uncommon [DNT]"] = {
1227980,
},
["Farstrider - Common A [DNT]"] = {
1227981,
},
["Blood Knight - Common B [DNT]"] = {
1227982,
},
["Farstrider - Epic [DNT]"] = {
1227983,
},
["Farstrider - Rare [DNT]"] = {
1227984,
},
["Farstrider - Uncommon [DNT]"] = {
1227985,
},
["Shadow - Common A [DNT]"] = {
1227986,
},
["Shadow - Common B [DNT]"] = {
1227987,
},
["Shadow - Epic [DNT]"] = {
1227988,
},
["Shadow - Rare [DNT]"] = {
1227989,
},
["Shadow - Uncommon [DNT]"] = {
1227990,
},
["Magister - Weekly Complete [DNT]"] = {
1227992,
},
["Tienes buena pinta"] = {
1227993,
},
["[DNT] [AUTOGEN] Add Decor 825 To Storage"] = {
1227994,
},
["[DNT] [AUTOGEN] Add Decor 826 To Storage"] = {
1227995,
},
["[DNT] [AUTOGEN] Add Decor 827 To Storage"] = {
1227996,
},
["Añadir sillón de amor iluminado del Incontinental"] = {
1227997,
},
["Añadir sillón del Incontinental bien iluminado"] = {
1227998,
},
["Start Conversation + Send Event if Condition is True[DNT]"] = {
1227999,
1244952,
1245290,
1249032,
1263302,
},
["[DNT] Quest Push: Create a Neighborhood"] = {
1228012,
},
["Añadir polvo - Izquierda"] = {
1228013,
},
["Añadir polvo a la izquierda"] = {
1228014,
},
["Añadir más"] = {
1228015,
1228018,
1228022,
},
["Añadir un montón"] = {
1228016,
1228019,
1228023,
},
["Añadir polvo al centro"] = {
1228017,
},
["Añadir polvo - En el medio"] = {
1228020,
},
["Añadir polvo a la derecha"] = {
1228021,
},
["Añadir polvo - Derecha"] = {
1228024,
},
["Energizar colector"] = {
1228027,
},
["De pie sobre una runa"] = {
1228029,
},
["Agarre agonizante"] = {
1228030,
1228031,
},
["[DNT] Legion Remix Designer"] = {
1228039,
},
["Override Spell Testing"] = {
1228040,
},
["Override Spell Testing 2"] = {
1228041,
},
["[DNT] RP Battlecry"] = {
1228042,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - High Score"] = {
1228057,
},
["Ira desvinculada"] = {
1228059,
1228069,
1228070,
1228144,
1240194,
1240215,
1240260,
1245693,
1270444,
1270448,
1270449,
1270476,
},
["Rollo de seda de fuego solar"] = {
1228060,
},
["Tejedura de seda de fuego solar"] = {
1228062,
1228064,
},
["Alentar a la Guardia de las Sombras"] = {
1228065,
1230568,
},
["Príncipe-nexo"] = {
1228067,
},
["Invite Rep Script [DNT]"] = {
1228071,
},
["Void Confluence [DNT]"] = {
1228073,
},
["Haces del Nexo"] = {
1228075,
1228076,
1228080,
1228081,
1228082,
1232396,
},
["[DNT] Artifact Swap"] = {
1228078,
},
["Ritual definitivo"] = {
1228084,
},
["Maintain Arator Guardian [DNT]"] = {
1228087,
},
["Summon Arator [DNT]"] = {
1228092,
},
["Summon Mel [DNT]"] = {
1228093,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Last Score"] = {
1228094,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Cap"] = {
1228096,
},
["Exclusion Aura [DNT]"] = {
1228097,
},
["Bonus Token [DNT]"] = {
1228104,
},
["Marcar guardián"] = {
1228106,
},
["Influenciando"] = {
1228107,
},
["Rompeabismos"] = {
1228113,
1228114,
1228115,
1228116,
1228119,
1228156,
1228202,
1236873,
1237101,
},
["Maestría de vinculador del Vacío"] = {
1228117,
1228147,
1228174,
1228201,
1243344,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Gear"] = {
1228124,
},
["Kill Credit to Player (DNT)"] = {
1228125,
},
["Tormenta de mazos"] = {
1228126,
1228127,
1261645,
1261652,
1310309,
},
["Cuerno de guerra rúnico"] = {
1228128,
},
["Evento repetible - Dúos despiadados - Podio - Elegir medida - Puntuación máxima"] = {
1228137,
},
["Evento repetible - Dúos despiadados - Podio - Elegir medida - Última puntuación"] = {
1228138,
},
["Reintroducir crocolisco"] = {
1228146,
},
["Blood Elf Hold Clipboard/notes/paper [DNT]"] = {
1228153,
},
["Entropic Conjunction Previs NOT USED"] = {
1228154,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Average iLvl"] = {
1228157,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Average iLvl"] = {
1228158,
},
["El cliente quiere una bebida"] = {
1228159,
1240302,
},
["Tempestad silenciadora"] = {
1228161,
1228166,
1228168,
1228188,
},
["Aliento de dimensión"] = {
1228163,
1228164,
1228196,
1228197,
1236872,
1236874,
1237068,
},
["Chispazo cósmico"] = {
1228167,
},
["Alimaña enjambradora"] = {
1228172,
},
["[DNT] Dummy Aura - Brew Obtained"] = {
1228175,
1240301,
},
["Campana de repicar incesante antigua"] = {
1228177,
1228183,
},
["Campana de repicar interminable maldita"] = {
1228199,
1228200,
},
["Sustrato morado"] = {
1228204,
},
["Inyección venenosa"] = {
1228205,
},
["Gravedad colectiva"] = {
1228207,
1247217,
1247218,
},
["Cosecha astral"] = {
1228209,
1228210,
1228212,
1228213,
1228214,
1229049,
1229051,
1229177,
1229346,
1229347,
1229348,
1231015,
1231390,
1233979,
1233997,
1244998,
},
["Manifestación Arcana"] = {
1228211,
1229160,
},
["Desintegración Arcana"] = {
1228215,
1228216,
1228217,
1228218,
1232775,
},
["Marca astral"] = {
1228219,
},
["IT Test"] = {
1228221,
},
["NG Test"] = {
1228222,
},
["[DNT] Wrapper Viewed"] = {
1228227,
},
["Apertura de cofre etéreo"] = {
1228235,
},
["[DNT] Hidden: Winds of Mysterious Fortune - Rep"] = {
1228236,
},
["[DNT] Hidden: Winds of Mysterious Fortune - XP"] = {
1228239,
},
["Ping Guardian - Mel [DNT]"] = {
1228240,
},
["Ping Guardian - Arator [DNT]"] = {
1228241,
},
["Construct Name Override [DNT]"] = {
1228244,
},
["Collector Energy Progress 02"] = {
1228247,
},
["Collector Energy Progress 03"] = {
1228254,
},
["[DNT] Fishing Channel"] = {
1228261,
1303846,
},
["Hambre del rey"] = {
1228265,
1228280,
1228293,
1228317,
1231101,
1231142,
1231150,
},
["[DNT] Update Preferences"] = {
1228272,
1228377,
1228378,
1241615,
1241616,
1241617,
1241618,
1241619,
1241620,
1241621,
1241622,
1241623,
1241634,
1241635,
1241636,
1241637,
1241638,
1241639,
},
["Colocando fragmento"] = {
1228273,
},
["Resguardo real"] = {
1228284,
},
["Piedra de puerta"] = {
1228297,
},
["Indumentaria: Atuendo de portaespíritus"] = {
1228299,
},
["Pezplosión"] = {
1228301,
},
["Oculto a plena vista"] = {
1228305,
},
["Rearmonizando"] = {
1228306,
},
["Llamar a águila gigante"] = {
1228313,
},
["Temblor tectónico"] = {
1228314,
1228316,
1228318,
1228319,
},
["Indumentaria: Atuendo de portaalmas"] = {
1228320,
},
["Void Cosmetic - Stage 1"] = {
1228322,
},
["Indumentaria: Atuendo de runa del espíritu"] = {
1228323,
},
["Event send if Condition Met [DNT]"] = {
1228324,
1229389,
1230280,
1230585,
1245764,
1247418,
1270435,
1270678,
1270699,
},
["Indumentaria: Atuendo de runa del alma"] = {
1228326,
},
["Gesta del Ocaso"] = {
1228329,
},
["Arsenal: colección tocada por los espíritus"] = {
1228332,
},
["Adivinación líquida"] = {
1228333,
1229230,
},
["Arsenal: colección tocada por el alma"] = {
1228334,
},
["Fibra energizante pura"] = {
1228338,
},
["Fibra precisa pura"] = {
1228342,
},
["Fibra de destreza pura"] = {
1228343,
},
["Fibra cronomántica pura"] = {
1228344,
},
["Locura del Vacío"] = {
1228345,
},
["Golpe insondable"] = {
1228347,
1228348,
1228354,
},
["11.1 Character Cleanup Action  - Brann Bronzebeard Season 1 -> Season 2 Faction Standing Rollover"] = {
1228350,
},
["Golpes insondables"] = {
1228351,
},
["Medidor de cacería de Presa"] = {
1228352,
1228508,
1228524,
1230208,
1230212,
1230256,
1230257,
1231136,
1231641,
1231676,
},
["Conversation: Accept [DNT]"] = {
1228353,
1270543,
},
["Puños de elementium"] = {
1228356,
1228357,
1228358,
},
["[DNT] [AUTOGEN] Add Decor 837 To Storage"] = {
1228359,
},
["[DNT] [AUTOGEN] Add Decor 838 To Storage"] = {
1228360,
},
["[DNT] [AUTOGEN] Add Decor 839 To Storage"] = {
1228361,
},
["[DNT] [AUTOGEN] Add Decor 840 To Storage"] = {
1228362,
},
["Mochila de Ve'sto"] = {
1228383,
},
["Mochila de Om'sto"] = {
1228384,
},
["(WIP) Channel: Ogre, Cosmic Void Hands [DNT]"] = {
1228432,
},
["Marca de poder"] = {
1228450,
1228454,
},
["Medidor de Presa"] = {
1228461,
1231638,
},
["Void Cosmetic - Stage 2"] = {
1228464,
},
["Void Cosmetic - Stage 3"] = {
1228469,
},
["Equiparse con guja"] = {
1228474,
},
["Cosmetic Knockback"] = {
1228475,
},
["PvP - Racial + PvP Trinket Shared Trigger (Healers)"] = {
1228476,
},
["Abrir portal del Vacío"] = {
1228477,
1280018,
},
["[DNT] Maintain Invis Vehicle Summon"] = {
1228481,
},
["[DNT] Invis Vehicle Summon"] = {
1228482,
1229688,
},
["[DNT] Ride Vehicle - Current Target"] = {
1228485,
},
["Teletransportador del oeste"] = {
1228488,
},
["[DNT] Wagon Bot Aura (Founder's Point)"] = {
1228491,
},
["[DNT] Terminas Grab Visual"] = {
1228494,
1234910,
},
["Invocar a Skibbles"] = {
1228496,
},
["Localizar presa"] = {
1228498,
1228499,
1289356,
},
["Disparo de tormenta de los titanes"] = {
1228504,
1228507,
1228511,
1228512,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["[DNT] Material Collection - Small"] = {
1228515,
},
["Sombras subordinadas"] = {
1228516,
},
["Protector de la falla"] = {
1228518,
},
["[DNT] Material Collection - Medium"] = {
1228519,
},
["[DNT] Material Collection - Large"] = {
1228520,
},
["[DNT] Material Collection - Tiny"] = {
1228521,
},
["[DNT] Machine visual"] = {
1228523,
},
["[DNT] Play Scene - Adarus kicked through Portal"] = {
1228527,
},
["Teletransportador del este"] = {
1228530,
},
["Marcar Adarus - ¡Expulsado!"] = {
1228731,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Bonus (on player)"] = {
1228797,
},
["Lince marcado por el Vacío"] = {
1228865,
},
["Rollo de lino brillante"] = {
1228939,
},
["Rollo de lino brillante imbuido"] = {
1228940,
},
["Venda de lino brillante"] = {
1228941,
},
["Corona de mártir"] = {
1228942,
},
["Guantes de mártir"] = {
1228943,
},
["Ajustador de mártir"] = {
1228944,
},
["Ataduras de mártir"] = {
1228945,
},
["Vestimentas de mártir"] = {
1228946,
},
["Leotardos de mártir"] = {
1228947,
},
["Zapatillas de mártir"] = {
1228948,
},
["Manto de mártir"] = {
1228949,
},
["Sudario sedoso de partidario"] = {
1228950,
},
["Yelmo refinado"] = {
1228951,
},
["Guantes refinados"] = {
1228952,
},
["Cinturón refinado"] = {
1228953,
},
["Muñequeras refinadas"] = {
1228954,
},
["Toga refinada"] = {
1228955,
},
["Pantalones refinados"] = {
1228956,
},
["Zapatillas refinadas"] = {
1228957,
},
["Capa refinada"] = {
1228958,
},
["Sobrehombros refinados"] = {
1228959,
},
["Forro de seda de fuego solar"] = {
1228960,
1230364,
1241711,
1286623,
},
["Forro de tejido Arcano"] = {
1228961,
1229511,
1230205,
1283697,
},
["Mono de alquimia de artesano elegante"] = {
1228962,
},
["Gorro de cocina de artesano elegante"] = {
1228963,
},
["Sombrero de encantamiento de artesano elegante"] = {
1228964,
},
["Sombrero de pesca de artesano elegante"] = {
1228965,
},
["Sombrero de herboristería de artesano elegante"] = {
1228966,
},
["Toga de sastrería de artesano elegante"] = {
1228967,
},
["Delantal de alquimia de lino brillante"] = {
1228968,
},
["Gorro de cocina de lino brillante de chef"] = {
1228969,
},
["Sombrero de encantamiento de lino brillante"] = {
1228970,
},
["Sombrero de pesca de lino brillante"] = {
1228971,
},
["Sombrero de herboristería de lino brillante"] = {
1228972,
},
["Toga de sastrería de lino brillante"] = {
1228973,
},
["Hilo de hechizo de seda de fuego solar"] = {
1228974,
1229437,
1229442,
},
["Hilo de hechizo de tejido Arcano"] = {
1228975,
1229450,
1229452,
1229453,
1229454,
},
["Hilo de hechizo de lino brillante"] = {
1228976,
1229456,
1229457,
},
["Mochila de lino brillante imbuida"] = {
1228977,
},
["Bolsa de componentes de lino brillante"] = {
1228978,
},
["Mochila de componentes de tejido Arcano"] = {
1228979,
},
["Mochila de seda de fuego solar"] = {
1228980,
},
["Brazales de fuego solar"] = {
1228981,
},
["Capa de fuego solar"] = {
1228982,
},
["Botines de fuego solar"] = {
1228983,
},
["Capa de tejido Arcano"] = {
1228985,
},
["Botines de tejido Arcano"] = {
1228986,
},
["Fajín de fuego solar"] = {
1228987,
1241503,
1241522,
},
["Cordón de tejido Arcano"] = {
1228988,
1241529,
},
["Braciles de tela de competidor thalassiano"] = {
1228989,
},
["Capa de tela de competidor thalassiano"] = {
1228990,
},
["Guantes de tela de competidor thalassiano"] = {
1228991,
},
["Caperuza de tela de competidor thalassiano"] = {
1228992,
},
["Leotardos de tela de competidor thalassiano"] = {
1228993,
},
["Fajín de tela de competidor thalassiano"] = {
1228994,
},
["Hombreras de tela de competidor thalassiano"] = {
1228995,
},
["Botines de tela de competidor thalassiano"] = {
1228996,
},
["Guerrera de tela de competidor thalassiano"] = {
1228997,
},
["Cortinas de Lunargenta"] = {
1229000,
},
["Alfombra de Telogrus exuberante"] = {
1229001,
},
["Cojín de salón de Lunargenta lujoso"] = {
1229002,
},
["Cama de felpa de Lunargenta"] = {
1229003,
},
["Conversation"] = {
1229004,
},
["[DNT] Material Creation - Medium"] = {
1229014,
1229015,
1229024,
1229026,
1251528,
1258045,
1258054,
1258242,
1258243,
},
["Rompiendo resguardos"] = {
1229017,
1229018,
1229019,
1229020,
1229021,
},
["[DNT] Material Creation - Large"] = {
1229028,
1229029,
1229030,
1229031,
1258046,
1258055,
1258244,
1258245,
},
["¡Chof!"] = {
1229032,
},
["Holy Fire Funeral Rites [DNT]"] = {
1229034,
},
["Visible Credit [DNT]"] = {
1229035,
},
["[DNT] Kill Credit: Garrison Mission"] = {
1229042,
},
["[DNT] Distance Tracker (Periodic)/Detector Quest"] = {
1229046,
},
["[DNT] [AUTOGEN] Add Decor 848 To Storage"] = {
1229048,
},
["Resguardo activado"] = {
1229055,
1229244,
1231892,
},
["[DNT] [AUTOGEN] Add Decor 854 To Storage"] = {
1229056,
},
["[DNT] [AUTOGEN] Add Decor 855 To Storage"] = {
1229057,
},
["[DNT] [AUTOGEN] Add Decor 856 To Storage"] = {
1229058,
},
["[DNT] [AUTOGEN] Add Decor 857 To Storage"] = {
1229059,
},
["[DNT] [AUTOGEN] Add Decor 858 To Storage"] = {
1229060,
},
["[DNT] [AUTOGEN] Add Decor 859 To Storage"] = {
1229061,
},
["[DNT] [AUTOGEN] Add Decor 860 To Storage"] = {
1229062,
},
["[DNT] [AUTOGEN] Add Decor 861 To Storage"] = {
1229063,
},
["[DNT] [AUTOGEN] Add Decor 862 To Storage"] = {
1229064,
},
["[DNT] [AUTOGEN] Add Decor 863 To Storage"] = {
1229065,
},
["[DNT] [AUTOGEN] Add Decor 864 To Storage"] = {
1229066,
},
["Añadir alfombra redonda de los Renegados"] = {
1229067,
},
["[DNT] Tracker Ping"] = {
1229072,
},
["[DNT] Ping From Player - 30yd"] = {
1229082,
},
["[DNT] In My Neighborhood (Maintain Aura)"] = {
1229083,
},
["[DNT] [AUTOGEN] Add Decor 866 To Storage"] = {
1229117,
},
["[DNT] Scrying Vehicle Flight Aura"] = {
1229168,
},
["Ofreciendo daga ritual"] = {
1229174,
},
["[DNT] Scoreboard - End - UIToast"] = {
1229176,
1253233,
1273114,
1273115,
1273116,
1280008,
1280009,
1280010,
1283455,
1283462,
1283464,
1283466,
},
["Teletransportador terminado"] = {
1229178,
},
["[DNT] Void Teleport Out"] = {
1229179,
1250252,
},
["Transformación de teletransportador"] = {
1229183,
},
["Conversor de energía de los etéreos"] = {
1229185,
1229186,
1229187,
1229188,
1230900,
1230912,
1230935,
1233899,
1233940,
1233949,
},
["Gafas tintadas de maná"] = {
1229189,
1229190,
1229191,
1229192,
1232121,
1232205,
1232228,
1233377,
1233455,
1233456,
1233457,
1233458,
1233654,
1233655,
1233656,
},
["Dispositivo desconcertante"] = {
1229193,
1229194,
1229195,
1229196,
1231109,
1233898,
1233938,
1233948,
},
["Sombrebumerán"] = {
1229197,
1229198,
1229199,
1229200,
1233109,
1233111,
1233141,
1233146,
1233148,
1233155,
1233224,
1233270,
1233271,
1233273,
1233659,
1233660,
1233661,
},
["Matriz de cobertura abisal"] = {
1229201,
1229202,
1229203,
1229204,
1231216,
1231218,
1231219,
1231263,
1234847,
1234848,
1234849,
},
["Arenas de K'aresh"] = {
1229205,
1229206,
1229207,
1229208,
1230698,
1230706,
1230708,
1230709,
1230710,
1233693,
1233694,
1233695,
1242469,
},
["Cristal desacelerador temporal"] = {
1229209,
1229210,
1229211,
1229212,
1230309,
1230586,
1230588,
1233897,
1233937,
1233947,
},
["Égida maltrecha"] = {
1229213,
1229214,
1229215,
1229216,
1230148,
1230151,
1230166,
1233896,
1233936,
1233946,
},
["Cristal de amplificación de sonido"] = {
1229217,
1229218,
1229219,
1229220,
1229461,
1233895,
1233935,
1233945,
},
["Conducto de viento de cola"] = {
1229221,
1229222,
1229223,
1229224,
1229261,
1233894,
1233933,
1233942,
1315490,
1315491,
1315493,
1315495,
},
["[DNT] Scrying Vehicle Departure Teleport"] = {
1229227,
1258273,
},
["Nube de tinta"] = {
1229229,
},
["Marcar Leona - M02 - Conversación para aceptar misión 2. Marcar"] = {
1229231,
},
["Marcar Leona - M02 - Conversación para aceptar misión 1. Cobertura de retraso"] = {
1229232,
},
["Override [DNT]"] = {
1229234,
1231814,
1231818,
1231821,
1231824,
1232113,
1256891,
1257059,
1257061,
1270966,
1271686,
},
["Agotar romperresguardos"] = {
1229235,
1232114,
},
["[DNT] Ping - Close to Large Traveler"] = {
1229237,
},
["[DNT] Scoreboard - Points - Basic Nodes"] = {
1229238,
},
["[DNT] Ping - Closer to Large Traveler"] = {
1229239,
},
["[DNT] Scoreboard - Points - Large Materials"] = {
1229240,
},
["[DNT] Ping - Closest to Large Traveler"] = {
1229242,
},
["Presaciado"] = {
1229243,
},
["Ping Leona - Q02 - Boss Area Conversation - Ping (SMART)"] = {
1229245,
},
["Rune Visual [DNT]"] = {
1229256,
},
["[DNT] RESET - Points, Player Scores"] = {
1229258,
},
["[DNT] Avoid The Road"] = {
1229260,
},
["Vendaval etérico"] = {
1229262,
},
["[DNT] RESET - Points, Public Contribution Trackers"] = {
1229263,
1243538,
},
["Murciélago vil guardia de sangre"] = {
1229264,
},
["Bendición de abundancia"] = {
1229266,
1229501,
1229681,
},
["[DNT] Apply large traveler triggers"] = {
1229267,
},
["Céfiro etérico"] = {
1229270,
},
["Murciélago vil cazasangre"] = {
1229276,
},
["Murciélago vil resucitado"] = {
1229278,
},
["Murciélago vil pesteceniza"] = {
1229283,
},
["[DNT] Arathi Armor"] = {
1229285,
},
["Murciélago vil olvidado"] = {
1229286,
},
["Thief Appears [DNT]"] = {
1229287,
},
["Murciélago vil desdichado"] = {
1229288,
},
["Stopped [DNT]"] = {
1229290,
},
["[DNT] Brain Channel - Wave Anim - 3 sec"] = {
1229292,
},
["Stopping [DNT]"] = {
1229294,
},
["Lince mensajero"] = {
1229295,
},
["Recompensa de la Radiancia de la Llama"] = {
1229302,
1229303,
1229304,
},
["[DNT]Ethereal Spawn anim"] = {
1229309,
},
["Rumbling Ground Visual"] = {
1229314,
},
["[DNT] Doomhammer Kills Lothar RTC"] = {
1229315,
},
["[DNT] Void Missile"] = {
1229362,
},
["A la caza de presas"] = {
1229363,
},
["Rastro de presa"] = {
1229364,
1300152,
1300157,
1300163,
},
["[DNT] Target Check Ping"] = {
1229365,
},
["[DNT] Accept Wrapper"] = {
1229367,
},
["[DNT] Abandon Wrapper"] = {
1229368,
},
["Summon Track [DNT]"] = {
1229373,
},
["Ayudante de botón único"] = {
1229376,
},
["Círculo de la Luz"] = {
1229377,
},
["Cachito"] = {
1229381,
},
["Bocadito"] = {
1229382,
},
["Canalizar: Aturdicomer"] = {
1229386,
},
["Prey Teleport - Zul Aman - Bear Loa Shrine [DNT]"] = {
1229388,
},
["Brann"] = {
1229390,
},
["Estabilización de entrada"] = {
1229394,
1242143,
},
["[DNT] Remix Credit - Garrison"] = {
1229408,
},
["Tracking Aura - Serving [DNT]"] = {
1229414,
1240298,
},
["Centro de atención"] = {
1229421,
},
["Centro de atención (nivel 2)"] = {
1229422,
},
["Centro de atención (nivel 3)"] = {
1229424,
},
["[DNT] 12.0 Blacksmithing Recipe Spell Template"] = {
1229427,
},
["Hechas para caminar"] = {
1229445,
},
["Hechas para caminar (nivel 2)"] = {
1229447,
},
["Hechas para caminar (nivel 3)"] = {
1229448,
},
["Hechas para caminar (nivel 4)"] = {
1229449,
},
["Invicto"] = {
1229455,
},
["Invicto (2 veces)"] = {
1229458,
},
["Invicto (3 veces)"] = {
1229459,
},
["Haz de fragmento de las cuevas"] = {
1229460,
},
["Travelling Merchant [DNT]"] = {
1229464,
},
["¡Hazlo mejor!"] = {
1229467,
},
["Stopped - Blocker Aura [DNT]"] = {
1229470,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest - Yards"] = {
1229477,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Yards"] = {
1229478,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest - Spotlight Time"] = {
1229479,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Spotlight Time"] = {
1229480,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest - Score per ilvl"] = {
1229481,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest Survival Run"] = {
1229482,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Survival Run"] = {
1229483,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest Score per ilvl"] = {
1229484,
},
["Ping Leona - Q07 - Adarus Kicked - Ritual Complete 1. Delay Cover"] = {
1229486,
},
["Ping Leona - Q07 - Adarus Kicked - Ritual Complete 2. Ping"] = {
1229489,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest - Score per ilvl"] = {
1229490,
},
["[DNT] Remix Credit - Troops"] = {
1229491,
},
["Evento repetible - Dúos despiadados - Podio - Elegir medida - Mayor duración de supervivencia"] = {
1229492,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Time in Spotlight"] = {
1229493,
},
["Evento repetible - Dúos despiadados - Podio - Elegir medida - Mayor cantidad de metros"] = {
1229494,
},
["[DNT] Remix Credit - Turn In Wrapper"] = {
1229495,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Time in Spotlight"] = {
1229496,
},
["Evento repetible - Dúos despiadados - Podio - Elegir medida - Metros más recientes"] = {
1229497,
},
["[DNT] Remix Credit - Tech Tree"] = {
1229498,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Survival Length"] = {
1229499,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Score per ilvl"] = {
1229500,
},
["Engendrado acelerado"] = {
1229502,
1230088,
1230094,
},
["Huevo de araña detonante"] = {
1229507,
},
["Beneficio de abundancia: controlador"] = {
1229514,
},
["Martillo de herrería bendito por el sol"] = {
1229598,
},
["Cuchillo de peletería bendito por el sol"] = {
1229599,
},
["Cuchillo de desuello bendito por el sol"] = {
1229600,
},
["Piqueta bendita por el sol"] = {
1229601,
},
["Guadaña bendita por el sol"] = {
1229602,
},
["Caja de herramientas de herrero bendita por el sol"] = {
1229603,
},
["Herramientas de peletería benditas por el sol"] = {
1229604,
},
["Juego de agujas bendito por el sol"] = {
1229605,
},
["Martillo de herrería thalassiano"] = {
1229606,
},
["Cuchillo de peletería thalassiano"] = {
1229607,
},
["Cuchillo de desuello thalassiano"] = {
1229608,
},
["Piqueta thalassiana"] = {
1229609,
},
["Guadaña thalassiana"] = {
1229610,
},
["Caja de herramientas de herrero thalassiano"] = {
1229611,
},
["Herramientas de peletería thalassianas"] = {
1229612,
},
["Juego de agujas thalassiano"] = {
1229613,
},
["Hacha pesada de forja primigenia"] = {
1229614,
},
["Machacadora Forjalba"] = {
1229615,
},
["Maza de guerra Forjalba"] = {
1229616,
},
["Nudillos de forja primigenia"] = {
1229617,
},
["Espada larga Forjalba"] = {
1229618,
},
["Filo Forjalba"] = {
1229619,
},
["Cuchillo de ritual Forjalba"] = {
1229620,
},
["Guanteletes templados en sangre"] = {
1229621,
},
["Espaldares templados en sangre"] = {
1229622,
},
["Brazales templados en sangre"] = {
1229623,
},
["Leotardos templados en sangre"] = {
1229624,
},
["Bacinete templado en sangre"] = {
1229625,
},
["Baluarte templado en sangre"] = {
1229626,
},
["Gran cinturón templado en sangre"] = {
1229627,
},
["Peto templado en sangre"] = {
1229628,
},
["Grebas templadas en sangre"] = {
1229629,
},
["Espada de competidor thalassiano"] = {
1229630,
},
["Espada magna de competidor thalassiano"] = {
1229631,
},
["Pincho de competidor thalassiano"] = {
1229632,
},
["Machacador de competidor thalassiano"] = {
1229633,
},
["Baluarte de competidor thalassiano"] = {
1229634,
},
["Máxima de competidor thalassiano"] = {
1229635,
},
["Cuchillo de competidor thalassiano"] = {
1229636,
},
["Piqueta de competidor thalassiano"] = {
1229637,
},
["Guardabrazos de placas de competidor thalassiano"] = {
1229638,
},
["Guardarrenes de placas de competidor thalassiano"] = {
1229639,
},
["Espaldares de placas de competidor thalassiano"] = {
1229640,
},
["Yelmo de placas de competidor thalassiano"] = {
1229641,
},
["Guanteletes de placas de competidor thalassiano"] = {
1229642,
},
["Escarpes de placas de competidor thalassiano"] = {
1229643,
},
["Grebas de placas de competidor thalassiano"] = {
1229644,
},
["Coraza de placas de competidor thalassiano"] = {
1229645,
},
["Cortador de errante"] = {
1229646,
},
["Despedida de magister"] = {
1229647,
},
["Hoja de guerra de Caballero de sangre"] = {
1229648,
},
["Garra forjada con flores"] = {
1229649,
},
["Cuchillo de ritual de magister"] = {
1229650,
},
["Espada de maná de magister"] = {
1229651,
},
["Piedad de Caballero de sangre"] = {
1229652,
},
["Ímpetu de Caballero de sangre"] = {
1229653,
},
["Cuchilla de magister"] = {
1229654,
},
["Gran hacha forjada con flores"] = {
1229655,
},
["Ultimátum de rompechizos"] = {
1229656,
},
["Guja de guerra de rompechizos"] = {
1229657,
},
["Hoja de rompechizos"] = {
1229658,
},
["Piedad de errante"] = {
1229659,
},
["Resolución de rompechizos"] = {
1229660,
},
["Manto de rompechizos"] = {
1229661,
},
["Brazales de rompechizos"] = {
1229662,
},
["Musleras de rompechizos"] = {
1229663,
},
["Cobertura de rompechizos"] = {
1229664,
},
["Reprimenda de rompechizos"] = {
1229665,
},
["Faja de rompechizos"] = {
1229666,
},
["Refugio de rompechizos"] = {
1229667,
},
["Marcha de rompechizos"] = {
1229668,
},
["Random Cone Missiles [DNT]"] = {
1229669,
},
["[DNT] Key Consumed Cosmetic"] = {
1229675,
},
["[DNT] Material Orb - Invis Aura"] = {
1229676,
1251544,
},
["Rueda de llama del Vacío"] = {
1229679,
},
["Amatista magistral"] = {
1230456,
},
["Asiento de pellejo de jabalí de mortocicleta"] = {
1229680,
},
["Manillares de guadaña y calavera"] = {
1229682,
},
["[DNT] Debug Out Of Intermission"] = {
1229687,
},
["Cristal de Vacío latente"] = {
1229690,
},
["Motor de cuatro cilindros forjado en el Vacío"] = {
1229691,
},
["Sistema de escape de mortocicleta"] = {
1229702,
},
["[DNT] Arena Phase Transition - IN - Active"] = {
1229703,
},
["Evento repetible - Dúos despiadados - Podio - Elegir medida - Más reciente - Nivel de objeto"] = {
1229706,
},
["[DNT] Phase Transition - Pt 03d - AICast Conversation"] = {
1229711,
},
["[DNT] Bonus Obj C - Runaway Squash"] = {
1229721,
1242525,
1242559,
1243511,
},
["[DNT] Boss Taunt"] = {
1229722,
},
["[DNT] Exit - Kick Out Sequence"] = {
1229723,
1229724,
1229725,
1229726,
1242706,
1242707,
1242708,
1242872,
1242873,
1243531,
1243532,
1243533,
1251346,
1251347,
1251348,
1279079,
1285955,
1286199,
1289572,
1292060,
1312193,
1312194,
1312196,
1312197,
},
["[DNT] Bubble Attack Missile"] = {
1229727,
},
["[DNT] Bone Bunny Visual"] = {
1229731,
},
["[DNT] AoE Taunt"] = {
1229732,
},
["Infestación de flor de Luz"] = {
1229735,
1229943,
1253826,
1254038,
},
["Block [DNT]"] = {
1229740,
},
["Perspicacia de tejido Arcano"] = {
1229746,
},
["Ping (DNT)"] = {
1229747,
1234019,
1246333,
1246505,
1249191,
},
["[DNT] Energy Color"] = {
1229749,
},
["Mantenimiento de portal oportuno"] = {
1229751,
},
["[DNT] 12.0 Inscription Recipe Spell Template"] = {
1229752,
},
["Equipo de canto"] = {
1229755,
},
["Piñón de almas"] = {
1229853,
},
["Lumiflujo"] = {
1229855,
},
["Engranaje perfeccionado"] = {
1229856,
},
["Engranaje engrasado"] = {
1229857,
},
["Engranaje consistente"] = {
1229858,
},
["Engranaje de flujo"] = {
1229859,
},
["Embozoveloz de núcleo eterno"] = {
1229862,
},
["Sombra de núcleo eterno"] = {
1229863,
},
["Reconocimiento de núcleo eterno"] = {
1229864,
},
["Guarda de visión de núcleo eterno"] = {
1229865,
},
["Cerrojo de muñeca de núcleo eterno"] = {
1229866,
},
["Atadura de núcleo eterno"] = {
1229867,
},
["Guardacadenas de núcleo eterno"] = {
1229868,
},
["Peso de equipo de núcleo eterno"] = {
1229869,
},
["Venda para el ojo de eterluminiscencia"] = {
1229870,
},
["Óptica de eterluminiscencia"] = {
1229871,
},
["Velo de visión de eterluminiscencia"] = {
1229872,
},
["Guarda solar de eterluminiscencia"] = {
1229873,
},
["Esposas sedosas de eterluminiscencia"] = {
1229874,
},
["Muñequeras de eterluminiscencia"] = {
1229875,
},
["Brazaletes de eterluminiscencia"] = {
1229876,
},
["Guardas de eterluminiscencia"] = {
1229877,
},
["Pisafinos de eterluminiscencia"] = {
1229878,
},
["Corredores de eterluminiscencia"] = {
1229879,
},
["Tintineantes de eterluminiscencia"] = {
1229880,
},
["Apisonadoras de eterluminiscencia"] = {
1229881,
},
["Gafas de tela quel'dorei"] = {
1229882,
},
["Óptica de cuero quel'dorei"] = {
1229883,
},
["Embozo de malla quel'dorei"] = {
1229884,
},
["Visor quel'dorei"] = {
1229885,
},
["Esposas sedosas quel'dorei"] = {
1229886,
},
["Muñequeras quel'dorei"] = {
1229887,
},
["Brazaletes quel'dorei"] = {
1229888,
},
["Guardas quel'dorei"] = {
1229889,
},
["Pisafinos quel'dorei"] = {
1229890,
},
["Corredores quel'dorei"] = {
1229891,
},
["Tintineantes quel'dorei"] = {
1229892,
},
["Apisonadoras quel'dorei"] = {
1229893,
},
["Linterna sin'dorei"] = {
1229894,
},
["Caña de errante aficionado"] = {
1229895,
},
["Multiherramienta de chatarrero"] = {
1229896,
},
["Capacete dorado sin'dorei"] = {
1229897,
},
["Abrazaderas de errante"] = {
1229898,
},
["Bolsa de rocas de errante"] = {
1229899,
},
["Cortadores de tela de errante"] = {
1229900,
},
["Visor de chatarra de chatarrero"] = {
1229901,
},
["Caña de pescador sin'dorei"] = {
1229902,
},
["Multiherramienta de turbochatarrero"] = {
1229903,
},
["Capacete de errante"] = {
1229904,
},
["Abrazaderas sin'dorei"] = {
1229905,
},
["Bolsón de chatarrero"] = {
1229906,
},
["Tijeretones sin'dorei"] = {
1229907,
},
["Gafas de tela de competidor thalassiano"] = {
1229908,
},
["Óptica de cuero de competidor thalassiano"] = {
1229909,
},
["Visor de malla de competidor thalassiano"] = {
1229910,
},
["Guarda de placas de competidor thalassiano"] = {
1229911,
},
["Esposas de tela de competidor thalassiano"] = {
1229912,
},
["Muñequeras de cuero de competidor thalassiano"] = {
1229913,
},
["Eslabones de malla de competidor thalassiano"] = {
1229914,
},
["Ataduras de placas de competidor thalassiano"] = {
1229915,
},
["Llavero de la suerte"] = {
1229916,
1246298,
1246299,
},
["M3DDY tamaño de viaje"] = {
1229917,
},
["Cebos explosivos de tobillo cinéticos"] = {
1229919,
1246302,
1246303,
1246304,
1246305,
1246306,
1246307,
1246308,
},
["CH1T0N, cachorro despreocupado"] = {
1229921,
1259648,
},
["B1P, Carbonizador de Almas"] = {
1229922,
1246309,
1279407,
},
["Enlace de alma de emergencia"] = {
1229923,
1247510,
1259644,
1259645,
1259646,
},
["M3DDY"] = {
1229924,
1286390,
},
["P3RR0 GU4RD1ÁN"] = {
1229926,
1259647,
},
["Botón rojo curioso"] = {
1229927,
},
["Generador de agujeros de gusano: Quel'Thalas"] = {
1229928,
},
["Reciclando"] = {
1229930,
},
["[DNT] 12.0 Engineering Recipe Spell Template"] = {
1229931,
},
["Piesligeros de núcleo eterno"] = {
1229935,
},
["Envolturas cosidas de núcleo eterno"] = {
1229936,
},
["Turbocadenas de núcleo eterno"] = {
1229937,
},
["Grasaplacas de núcleo eterno"] = {
1229938,
},
["Tinta Sienna"] = {
1230016,
},
["Tinta Munsell"] = {
1230017,
},
["Azerraíz codificada"] = {
1230018,
},
["Clave de almas"] = {
1230019,
},
["Rodillo de chef aficionado"] = {
1230020,
},
["Vara de mezclado de alquimista aficionado"] = {
1230021,
},
["Cálamo de escriba aficionado"] = {
1230022,
},
["Rodillo de chef sin'dorei"] = {
1230023,
},
["Vara de mezclado de alquimista sin'dorei"] = {
1230024,
},
["Cálamo sin'dorei"] = {
1230025,
},
["Tratado thalassiano de herrería"] = {
1230026,
},
["Tratado thalassiano de minería"] = {
1230027,
},
["Tratado thalassiano de herboristería"] = {
1230028,
},
["Tratado thalassiano de joyería"] = {
1230029,
},
["Tratado thalassiano de encantamiento"] = {
1230030,
},
["Tratado thalassiano de peletería"] = {
1230031,
},
["Tratado thalassiano de inscripción"] = {
1230032,
},
["Tratado thalassiano de sastrería"] = {
1230033,
},
["Tratado thalassiano de alquimia"] = {
1230034,
},
["Tratado thalassiano de desuello"] = {
1230035,
},
["Tratado thalassiano de ingeniería"] = {
1230036,
},
["Misiva thalassiana de la navaja"] = {
1230037,
},
["Misiva thalassiana del incomparable"] = {
1230038,
},
["Misiva thalassiana del armonioso"] = {
1230039,
},
["Misiva thalassiana del fuegolátigo"] = {
1230040,
},
["Misiva thalassiana de la llama febril"] = {
1230041,
},
["Misiva thalassiana de la aurora"] = {
1230042,
},
["Misiva thalassiana de destreza"] = {
1230043,
},
["Misiva thalassiana de percepción"] = {
1230044,
},
["Misiva thalassiana de sutileza"] = {
1230045,
},
["Misiva thalassiana de velocidad de fabricación"] = {
1230046,
},
["Misiva thalassiana de multifabricación"] = {
1230047,
},
["Misiva thalassiana de ingenio"] = {
1230048,
},
["Misiva thalassiana de inventiva"] = {
1230049,
},
["Runa vantus: Radiante"] = {
1230050,
1276340,
1276471,
1276718,
1277389,
},
["Contrato: La Corte de Lunargenta"] = {
1230051,
1241690,
1241691,
},
["Contrato: La Tribu Amani"] = {
1230052,
1241981,
1241984,
},
["Contrato: Los Hara'ti"] = {
1230053,
1241982,
1241985,
},
["Contrato: La Singularidad"] = {
1230054,
1241983,
1241986,
},
["Bordón de cuidado de la fauna"] = {
1230055,
},
["Muleta de cuidador de la flora"] = {
1230056,
},
["Lámpara de celador de raíces"] = {
1230057,
},
["Confianza de cuidador de la fauna"] = {
1230058,
},
["Bastón pica de Aln'hara"] = {
1230059,
},
["Caña de Aln'hara"] = {
1230060,
},
["Farol de Aln'hara"] = {
1230061,
},
["Tirorrama de Aln'hara"] = {
1230062,
},
["Lámpara de competidor thalassiano"] = {
1230064,
},
["Bastón de competidor thalassiano"] = {
1230065,
},
["Pilar de competidor thalassiano"] = {
1230066,
},
["Emblema de competidor thalassiano"] = {
1230067,
},
["Insignia de prontitud de competidor thalassiano"] = {
1230068,
},
["Medallón de competidor thalassiano"] = {
1230069,
},
["Dominio de la Luna Negra: Sangre"] = {
1230070,
},
["Dominio de la Luna Negra: Podredumbre"] = {
1230071,
},
["Dominio de la Luna Negra: Caza"] = {
1230072,
},
["Dominio de la Luna Negra: Vacío"] = {
1230073,
},
["Sigilo de la Luna Negra: Sangre"] = {
1230074,
},
["Sigilo de la Luna Negra: Podredumbre"] = {
1230075,
},
["Sigilo de la Luna Negra: Caza"] = {
1230076,
},
["Sigilo de la Luna Negra: Vacío"] = {
1230077,
},
["Conversión: Vacío"] = {
1230078,
},
["Inscripción: Vacío"] = {
1230079,
},
["Conversión: Podredumbre"] = {
1230080,
},
["Inscripción: Podredumbre"] = {
1230081,
},
["Conversión: Caza"] = {
1230082,
},
["Inscripción: Caza"] = {
1230083,
},
["Conversión: Sangre"] = {
1230084,
},
["Inscripción: Sangre"] = {
1230085,
},
["Lanzando desde el cuaderno restaurado"] = {
1230096,
1240764,
},
["11.1.7 Lorewalking - Elves - Mind Flay"] = {
1230101,
},
["[DNT] Hold Loop High Priority"] = {
1230103,
},
["Alimaña ladronzuela"] = {
1230104,
},
["Reevaluar"] = {
1230111,
},
["Fin de evento"] = {
1230112,
},
["Void Portal Visual [DNT]"] = {
1230114,
1240461,
1240462,
1240650,
1240681,
},
["[DNT] Material Creation - Tiny"] = {
1230118,
1230119,
1230120,
1230121,
1258043,
1258050,
1258236,
1258237,
},
["Da la talla: Más trastos que nadie"] = {
1230131,
},
["Da la talla: Racha de supervivencia más larga"] = {
1230133,
},
["Da la talla: Mayor tiempo en el punto de mira"] = {
1230134,
},
["Da la talla: Mayor cantidad de metros recorridos"] = {
1230135,
},
["Da la talla: Qué de trastos"] = {
1230136,
},
["Da la talla: Racha de supervivencia actual"] = {
1230138,
},
["Da la talla: Tiempo en el punto de mira"] = {
1230139,
},
["Da la talla: Metros recorridos en el último encuentro"] = {
1230140,
},
["Test Aura [DNT]"] = {
1230141,
},
["Invocar a Destien"] = {
1230149,
},
["[DNT] Scoreboard - End - Calculation"] = {
1230152,
1253231,
},
["Void Beam - Between Wards 1 and 2 [DNT]"] = {
1230159,
},
["Fragilidad mortal"] = {
1230168,
},
["Aura de guardián de Destien"] = {
1230175,
},
["Aura de guardián de Hilitos"] = {
1230176,
},
["Aura de guardián de Skibbles"] = {
1230177,
},
["Aura de guardián de Kitzy"] = {
1230178,
},
["Invocar a Hilitos"] = {
1230182,
},
["Invocar a Kitzy"] = {
1230184,
},
["[DNT] Periodic Summon Siphoid"] = {
1230192,
},
["[DNT] Summon Siphoid"] = {
1230193,
},
["[DNT] Update Phase"] = {
1230195,
},
["[DNT] Void Precast"] = {
1230204,
1234281,
1259632,
},
["[DNT] Dead Berserker Cosmetic"] = {
1230207,
},
["Create Trait Config"] = {
1230209,
1230210,
},
["[DNT] Void Frayed Hand"] = {
1230211,
},
["Consumir sigilo de Severum"] = {
1230214,
},
["Invocar cazador goblin"] = {
1230220,
},
["Hojas aullantes"] = {
1230223,
1231082,
1231083,
},
["Muestra experimental"] = {
1230227,
},
["[DNT] Alleria Kill Arena Combatant"] = {
1230232,
},
["Transición de fase P2 -> P1B"] = {
1230234,
},
["[DNT] Kill Arena Combatant - Periodic"] = {
1230235,
},
["[Do not use]Soulflare Sacrifice"] = {
1230236,
},
["Sacrificio de bengala de alma"] = {
1230237,
1230240,
},
["Trasladador de la Forja de Maná"] = {
1230238,
1230253,
1230274,
1230789,
1230790,
1230791,
1230792,
1232613,
1232614,
1235017,
1235018,
1243137,
1243138,
1244638,
1244640,
1248963,
1248965,
},
["Alineando resguardo"] = {
1230244,
},
["[DNT] Kill Arena Combatant - Damage"] = {
1230246,
},
["[DNT] Missile Impact Pt 01"] = {
1230248,
},
["[DNT] Alleria Kill Arena Combatant - Area"] = {
1230250,
},
["<DNT> Cancel Ward Aura"] = {
1230251,
},
["Invocar evocador dracthyr"] = {
1230260,
},
["[DNT] Torentia Phase Aura"] = {
1230262,
},
["[Do not use]Mega Arcane Transformation"] = {
1230265,
1230369,
},
["Embate helado"] = {
1230272,
1230273,
},
["Grilletes de alma de observador"] = {
1230281,
1230285,
1231065,
},
["[DNT] Summon Beast"] = {
1230282,
1270252,
},
["Extraer feromona"] = {
1230286,
},
["[DNT] Start Run"] = {
1230299,
},
["[DNT] Detective Mode"] = {
1230318,
},
["Void Beam - Between Wards 2 and 3 [DNT]"] = {
1230332,
},
["[DNT] Scry Ping Vehicle Visual"] = {
1230350,
},
["[DNT] Dummy Passenger Visual"] = {
1230354,
},
["[DNT] Vehicle Takeoff Leap"] = {
1230355,
},
["Civiles en huida"] = {
1230356,
1230363,
},
["[DNT] Face Random Direction"] = {
1230359,
},
["Sagacidad radiante"] = {
1230366,
},
["[DNT] Pseudopod Cosmetic"] = {
1230368,
},
["Peridoto rápido"] = {
1230437,
},
["Peridoto mortal"] = {
1230439,
},
["Peridoto magistral"] = {
1230440,
},
["Peridoto versátil"] = {
1230441,
},
["Peridoto rápido impecable"] = {
1230442,
},
["Peridoto mortal impecable"] = {
1230443,
},
["Peridoto magistral impecable"] = {
1230444,
},
["Peridoto versátil impecable"] = {
1230445,
},
["Lapislázuli rápido"] = {
1230446,
},
["Lapislázuli mortal"] = {
1230447,
},
["Lapislázuli magistral"] = {
1230448,
},
["Lapislázuli versátil"] = {
1230449,
},
["Lapislázuli rápido impecable"] = {
1230450,
},
["Lapislázuli mortal impecable"] = {
1230451,
},
["Lapislázuli magistral impecable"] = {
1230452,
},
["Lapislázuli versátil impecable"] = {
1230453,
},
["Amatista rápida"] = {
1230454,
},
["Amatista mortal"] = {
1230455,
},
["Amatista versátil"] = {
1230457,
},
["Amatista rápida impecable"] = {
1230458,
},
["Amatista mortal impecable"] = {
1230459,
},
["Amatista magistral impecable"] = {
1230460,
},
["Amatista versátil impecable"] = {
1230461,
},
["Granate rápido"] = {
1230462,
},
["Granate mortal"] = {
1230463,
},
["Granate magistral"] = {
1230464,
},
["Granate versátil"] = {
1230465,
},
["Granate rápido impecable"] = {
1230466,
},
["Granate mortal impecable"] = {
1230467,
},
["Granate magistral impecable"] = {
1230468,
},
["Granate versátil impecable"] = {
1230469,
},
["Diamante de Canción Eterna poderoso"] = {
1230470,
1258209,
},
["Diamante de Canción Eterna telúrico"] = {
1230471,
1258210,
},
["Diamante de Canción Eterna estoico"] = {
1230472,
},
["Diamante de Canción Eterna indescifrable"] = {
1230473,
},
["Prisma caleidoscópico"] = {
1230474,
},
["Lente sin'dorei"] = {
1230475,
},
["Frasco de vidriosolar"] = {
1230476,
},
["Iris de enfoque prismático"] = {
1230477,
1251906,
1252383,
1252389,
1252411,
},
["Bandolera de gemas estabilizadora"] = {
1230478,
1251905,
},
["Sortija de adorador de loa"] = {
1230479,
1251904,
},
["Prisma de peridoto de Harandar"] = {
1230481,
},
["Prisma de lapislázuli Amani"] = {
1230482,
},
["Prisma de amatista tenebrosa"] = {
1230483,
},
["Prisma de granate sanguino"] = {
1230484,
},
["Sortija sin'dorei magistral"] = {
1230485,
},
["Amuleto sin'dorei magistral"] = {
1230486,
},
["Sello de bendiciones de Azeroth"] = {
1230487,
1251902,
},
["Torque de fénix thalassiano"] = {
1230488,
1251815,
},
["Sortija de cobre reluciente"] = {
1230489,
},
["Talismán nocturno"] = {
1230490,
},
["Fragmento de enfoque de Lunargenta"] = {
1230491,
},
["Lentes de aumento de Lunargenta"] = {
1230492,
},
["Foco de fuente fantástica"] = {
1230493,
},
["Bifocales bonitas de biógrafo"] = {
1230494,
},
["Cristal de encantador sin'dorei"] = {
1230495,
},
["Lentes de aumento de joyero sin'dorei"] = {
1230496,
},
["Lupa para mano derecha mejorada"] = {
1230497,
},
["Anteojos de escriba sin'dorei"] = {
1230498,
},
["Cáliz de monologuista"] = {
1230499,
1235258,
1235264,
1235266,
},
["Heliotropo decidido"] = {
1230500,
},
["Heliotropo cognitivo"] = {
1230501,
},
["Heliotropo imperecedero"] = {
1230502,
},
["Sello de competidor thalassiano"] = {
1230503,
},
["Amuleto de competidor thalassiano"] = {
1230504,
},
["[DNT] Pseudopod Eject"] = {
1230508,
},
["Sacrificio de maná"] = {
1230513,
1230529,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Glubtok"] = {
1230514,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Walden"] = {
1230516,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Filargenta"] = {
1230518,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Gargolmar"] = {
1230519,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Thespia"] = {
1230520,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Vaporino"] = {
1230521,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Foe Reaper"] = {
1230522,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Cronolord"] = {
1230523,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Broggok"] = {
1230524,
},
["11.1.5 Evento repetible - Dúos despiadados - Seguimiento - Jefe derrotado - Traquesangre"] = {
1230525,
},
["Increment Quest Objective (DNT)"] = {
1230528,
},
["Rommath Anim [DNT]"] = {
1230540,
},
["Contra la Horda oscura"] = {
1230541,
1230542,
},
["Cogiendo proyector"] = {
1230543,
},
["[DNT] Fungal Feast"] = {
1230546,
},
["[DNT] Void Gate Destroyed"] = {
1230547,
},
["Mordisquillos"] = {
1230550,
1230555,
},
["Carne del Vacío"] = {
1230553,
1230556,
},
["Perrito caliente \"desafiante\""] = {
1230570,
},
["[DNT] Stalker Corpse Arrow"] = {
1230582,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["[DNT] Accept Quest"] = {
1230594,
1231260,
1251493,
},
["Tiempos de carrera: Sobrecarga en el Oasis"] = {
1230599,
},
["Núcleo de los etéreos"] = {
1230600,
1230648,
},
["Portal Set [DNT]"] = {
1230602,
},
["Libro en la boca del perro"] = {
1230607,
},
["Guantelete aturdidor"] = {
1230608,
},
["Assign Portal World States [DNT]"] = {
1230618,
},
["Bomba de anulación - Anular"] = {
1230622,
1230627,
},
["Tracking Aura - Cooking [DNT]"] = {
1230629,
1240295,
},
["Infección extraña"] = {
1230631,
1262404,
},
["[DNT] Frayed Thread Acquired Aura"] = {
1230644,
},
["Faltriquera de blasones etéreos con runas"] = {
1230660,
},
["Bolsa de blasones etéreos tallados"] = {
1230662,
1245639,
},
["Faltriquera de blasones etéreos desgastados"] = {
1230663,
},
["Cúmulo glorioso de blasones etéreos dorados"] = {
1230665,
},
["Mochila de celebración de blasones etéreos con runas"] = {
1230667,
},
["Bolsa triunfante de blasones etéreos tallados"] = {
1230668,
},
["DUMMY - You're in a Dome! [DNT]"] = {
1230672,
},
["Espaguetización"] = {
1230674,
1230675,
},
["Add [DNT] Test Standing Lamp to storage"] = {
1230677,
},
["Add [DNT] Test Folk Plain Door to storage"] = {
1230678,
},
["Add [DNT] Test Rugged Fireplace to storage"] = {
1230679,
},
["Add [DNT] Test Folk Small Chandelier to storage"] = {
1230680,
},
["Add [DNT] Test Folk Large Chandelier to storage"] = {
1230681,
},
["[DNT] Scrying End Summon"] = {
1230682,
},
["[DNT] Monstrous Voidscythe Attack"] = {
1230684,
},
["Fe justa"] = {
1230685,
},
["Volvamos"] = {
1230686,
},
["[DNT] Gorging - Anim"] = {
1230687,
},
["Vigilancia ordenada"] = {
1230688,
},
["[DNT] Gorging - Meat"] = {
1230689,
},
["Trituración Cósmica"] = {
1230690,
1230691,
1230692,
},
["[DNT] Fear Area"] = {
1230694,
},
["DUMMY - You're Crossing a Dome Threshold! [DNT]"] = {
1230701,
},
["Atiborrado de Vacío"] = {
1230707,
},
["Demonio de arena"] = {
1230713,
1230714,
},
["[DNT] Gorged with Strife Proc Aura"] = {
1230715,
},
["Distribuir muchos panfletos"] = {
1230718,
},
["Lingote de cobre refulgente"] = {
1230761,
},
["Aleación anochedora"] = {
1230762,
},
["Aleación plateada"] = {
1230763,
},
["Martillo de reparaciones de maestro thalassiano"] = {
1230765,
},
["Pies de flota del Frontal de la Muerte"] = {
1230766,
1237361,
1237362,
},
["Empalizada de caballero comandante"] = {
1230767,
1237608,
1239399,
},
["Anzuelo del Frontal de la Muerte"] = {
1230768,
1237874,
1237882,
1250528,
1250529,
},
["Martillo de herrería forjado por el sol"] = {
1230769,
},
["[DNT] Phase Fatestealer Cosmetic"] = {
1230771,
},
["Hammer of Perdition [DNT]"] = {
1230774,
},
["[DNT] Kill Karion"] = {
1230776,
},
["Invocar draco bronce"] = {
1230777,
},
["[DNT] Kill Karion Missile"] = {
1230778,
},
["[DNT] Kill Karion Target Finder"] = {
1230785,
},
["test test test (Hufton)"] = {
1230787,
},
["[DNT] Kill Karion Periodic Aura"] = {
1230788,
},
["[DNT] [AUTOGEN] Add Decor 916 To Storage"] = {
1230793,
},
["[DNT] Power Beam"] = {
1230797,
},
["[DNT] Lothraxion Fire Fists"] = {
1230803,
},
["WA Carry Log Stack (Upper Body Anim Kit)"] = {
1230804,
},
["Camberon explica su caldera"] = {
1230805,
},
["Armamentos sagrados"] = {
1230810,
1230813,
},
["Extracto entrópico"] = {
1230854,
},
["Flora compuesta"] = {
1230855,
1248781,
},
["Principio sinergético maravilloso"] = {
1230856,
},
["Caldera de pociones de luz del Vacío"] = {
1230857,
},
["Preservación de luz"] = {
1230858,
1235568,
},
["Poción de temeridad"] = {
1230859,
1236994,
1248832,
},
["Jarabe de abandono rampante"] = {
1230860,
1236998,
1237154,
1248834,
},
["Piedra filosofal primigenia"] = {
1230861,
1244876,
},
["Poción de sueños devorados"] = {
1230862,
1239479,
1248831,
},
["Poción de fanatismo"] = {
1230863,
1238443,
1248796,
},
["Extracto Amani"] = {
1230864,
1263074,
},
["Poción de maná imbuida de Luz"] = {
1230865,
1236648,
1244942,
},
["Poción de sanación de Lunargenta"] = {
1230866,
1234768,
},
["Tintura envuelta en Vacío"] = {
1230867,
1248839,
},
["Suero refrescante"] = {
1230868,
},
["Potencial de luz"] = {
1230869,
1236616,
1243219,
},
["Ampolla de sutileza haranir"] = {
1230870,
1236767,
},
["Ampolla de inventiva haranir"] = {
1230872,
1239755,
1248848,
},
["Ampolla de percepción haranir"] = {
1230873,
1236763,
1248849,
},
["Caldera de frascos sin'dorei"] = {
1230874,
},
["Frasco de resistencia thalassiana"] = {
1230875,
1235057,
},
["Frasco de los Magistri"] = {
1230876,
1235108,
1248845,
},
["Frasco de los Caballeros de sangre"] = {
1230877,
1235110,
1248842,
},
["Frasco del Sol Devastado"] = {
1230878,
1235111,
1248840,
},
["Frasco sañoso de honor thalassiano"] = {
1230883,
1239355,
},
["Piedra de alquimista de magister"] = {
1230885,
1280591,
},
["Tónico de iluminación"] = {
1230886,
},
["Transmutar: mota de magia salvaje"] = {
1230887,
},
["Transmutar: mota de Vacío puro"] = {
1230888,
},
["Transmutar: mota de energía primigenia"] = {
1230889,
},
["Transmutar: mota de luz"] = {
1230890,
},
["Caja de piedras"] = {
1230891,
},
["Ramo de hierbas"] = {
1230892,
1248784,
},
["Banco de gemas"] = {
1230893,
1248787,
},
["[DNT] Sacred Armament"] = {
1230894,
},
["Llama sacra de Lothraxion"] = {
1230898,
1231784,
},
["[DNT] Arena Override 01"] = {
1230904,
},
["[DNT] Arena Override 02"] = {
1230905,
},
["[DNT] Arena Override 03"] = {
1230906,
},
["Abundance - Phase 1 Aura"] = {
1230909,
},
["Cosmetic Orbs"] = {
1230910,
},
["[DNT] Powered Up"] = {
1230911,
1230913,
1231303,
},
["Cosmetic - SitGround - Breakable"] = {
1230919,
},
["Entrar en GM3"] = {
1230920,
},
["Nova de éter"] = {
1230921,
1233699,
1233700,
1233701,
},
["Detonación del Nexo"] = {
1230923,
1232115,
1232129,
1232208,
1232209,
1232212,
},
["Awakening Runes"] = {
1230925,
},
["Estado en curso"] = {
1230928,
},
["Ola de éter"] = {
1230929,
},
["Explosión del Nexo"] = {
1230932,
},
["Fortaleza Domanaar"] = {
1230934,
},
["[DNT] Void Orb - Power Node - Interact"] = {
1230936,
},
["[DNT] [AUTOGEN] Add Decor 922 To Storage"] = {
1230949,
},
["[DNT] [AUTOGEN] Add Decor 923 To Storage"] = {
1230950,
},
["[DNT] [AUTOGEN] Add Decor 924 To Storage"] = {
1230951,
},
["Añadir barril de Elodar"] = {
1230952,
},
["Añadir cajón de Argus"] = {
1230953,
},
["[DNT] [AUTOGEN] Add Decor 927 To Storage"] = {
1230954,
},
["[DNT] [AUTOGEN] Add Decor 928 To Storage"] = {
1230955,
},
["[DNT] [AUTOGEN] Add Decor 929 To Storage"] = {
1230956,
},
["[DNT] [AUTOGEN] Add Decor 930 To Storage"] = {
1230957,
},
["[DNT] [AUTOGEN] Add Decor 931 To Storage"] = {
1230958,
},
["[DNT] [AUTOGEN] Add Decor 932 To Storage"] = {
1230960,
},
["[DNT] [AUTOGEN] Add Decor 933 To Storage"] = {
1230961,
},
["[DNT] [AUTOGEN] Add Decor 934 To Storage"] = {
1230962,
},
["[DNT] [AUTOGEN] Add Decor 935 To Storage"] = {
1230963,
},
["[DNT] [AUTOGEN] Add Decor 936 To Storage"] = {
1230964,
},
["[DNT] [AUTOGEN] Add Decor 937 To Storage"] = {
1230965,
},
["[DNT] [AUTOGEN] Add Decor 938 To Storage"] = {
1230966,
},
["[DNT] [AUTOGEN] Add Decor 939 To Storage"] = {
1230967,
},
["[DNT] [AUTOGEN] Add Decor 940 To Storage"] = {
1230968,
},
["[DNT] [AUTOGEN] Add Decor 941 To Storage"] = {
1230969,
},
["[DNT] [AUTOGEN] Add Decor 942 To Storage"] = {
1230970,
},
["[DNT] [AUTOGEN] Add Decor 943 To Storage"] = {
1230971,
},
["Añadir alfombra rectangular de Lordaeron"] = {
1230972,
},
["[DNT] [AUTOGEN] Add Decor 945 To Storage"] = {
1230973,
},
["[DNT] [AUTOGEN] Add Decor 946 To Storage"] = {
1230974,
},
["[DNT] [AUTOGEN] Add Decor 947 To Storage"] = {
1230975,
},
["Añadir blandón con pinchos de los Renegados"] = {
1230976,
},
["Añadir blandón con pinchos de los Renegados grande"] = {
1230977,
},
["Instalando motor"] = {
1230981,
},
["Instalando tubo de escape"] = {
1230982,
},
["Instalando batería"] = {
1230983,
},
["Instalando asiento"] = {
1230984,
},
["Instalando ruedas"] = {
1230985,
},
["Instalando manillares"] = {
1230986,
},
["Aprender hechizo: Mortocicleta de fuego del Vacío"] = {
1230987,
1231019,
},
["Manifestación genérica"] = {
1230993,
1230994,
1230995,
},
["Fisión"] = {
1231004,
1231005,
1231194,
},
["Invocar manifestación Arcana"] = {
1231006,
1231007,
1231008,
},
["Oleada astral"] = {
1231009,
1236207,
1299406,
},
["Grilletes congelados"] = {
1231016,
},
["[DNT] Scrying Vehicle Departure Teleport - Demon Creator"] = {
1231017,
},
["[DNT] Holy Cone"] = {
1231018,
1232069,
1232083,
},
["[DNT] Holy Dissolve + transform invis stalker"] = {
1231020,
1253460,
},
["[DNT] Corpse Holy Fire"] = {
1231021,
},
["Abundance Buff - TEST"] = {
1231031,
},
["¡Colisión!"] = {
1231032,
},
["Explosión de motor de Vacío"] = {
1231033,
},
["Tracking Aura - Gathering [DNT]"] = {
1231034,
1240296,
},
["Modificación de escala 105-130%"] = {
1231038,
},
["[DNT] Phase Rampager"] = {
1231039,
},
["¿Te mueves?"] = {
1231041,
},
["¡A las armas!"] = {
1231042,
},
["Energía desvinculada"] = {
1231043,
},
["Ofrecer juguete artesanal"] = {
1231045,
},
["[DNT] Scry Departure Teleport Cover"] = {
1231052,
},
["[DNT] Scrying Cancel Stalker"] = {
1231055,
},
["[DNT] Scry Arrive Teleport Cover"] = {
1231056,
},
["[DNT] Arathi Helmet"] = {
1231058,
},
["Vuelta de cola"] = {
1231061,
},
["Inicio abundante"] = {
1231062,
},
["Marcado para extracción"] = {
1231063,
},
["¡Vuelve al combate!"] = {
1231064,
},
["Campeón de Azmerloth"] = {
1231072,
},
["Vehicle [DNT]"] = {
1231074,
1231075,
1231178,
1231179,
1231181,
1231182,
1266129,
},
["[DNT] Copy Appearance"] = {
1231076,
1261931,
},
["[DNT] Power Dissipating"] = {
1231081,
},
["Enemy Aura Test"] = {
1231089,
},
["Cebo de engullestrellas enroscado"] = {
1231090,
},
["HOUSING WOODCUTTER ANIM TEST - ZGS"] = {
1231096,
},
["Desgarro cósmico"] = {
1231097,
},
["Batería k'areshi agotada"] = {
1231099,
1231104,
1231107,
},
["Zarpapresta"] = {
1231110,
},
["Ayuda desconcertante"] = {
1231115,
},
["Invocar ejército"] = {
1231116,
},
["Vida desconcertante"] = {
1231117,
},
["Impulso desconcertante"] = {
1231118,
},
["[DNT] Interact Buffer"] = {
1231125,
},
["Prospección de Midnight"] = {
1231127,
},
["Trituración de Midnight"] = {
1231132,
},
["Aliento de la nada"] = {
1231144,
1231146,
1238892,
1238895,
1247555,
1247556,
1247565,
1261355,
1277199,
1277214,
},
["[DNT] Velf Carry Box"] = {
1231145,
},
["Garras del olvido"] = {
1231165,
1231166,
1231174,
},
["[DNT] Devour on Death"] = {
1231210,
1233365,
1234063,
1270867,
1283092,
1283106,
},
["[DNT] Consumptor Summon"] = {
1231213,
},
["[DNT] Consumptor Summon - Periodic Aura"] = {
1231214,
1234061,
1270863,
1270870,
},
["Sudario de maná velado"] = {
1231217,
1231221,
},
["Resguardo de maná velado"] = {
1231220,
},
["[DNT] Chance to Devour on Death"] = {
1231225,
1234062,
1270871,
1271312,
},
["Soplador de sangre negra"] = {
1231232,
1231240,
1231243,
},
["[DNT] Blood Dissolve Out"] = {
1231241,
},
["[DNT] Worm Chomp"] = {
1231253,
1250062,
},
["¡Pulsa el botón!"] = {
1231257,
},
["Núcleo de fuego vil"] = {
1231262,
1231353,
},
["[DNT] Worm Chomp - Emerge"] = {
1231265,
1250065,
},
["[DNT] On Approach"] = {
1231268,
1241504,
1242098,
1282852,
},
["¡Fuegos artificiales!"] = {
1231271,
},
["¡Revelado!"] = {
1231279,
},
["AI Brains - WALean Upper, Stand Lower - Breakable (DNT)"] = {
1231290,
},
["Inoculación fétida"] = {
1231291,
},
["Invocar enjambrista"] = {
1231294,
1231320,
},
["[DNT] Remix Credit - Collect/Other"] = {
1231295,
1256845,
},
["Elena Test Cover"] = {
1231296,
},
["Ping Umbric - Summon Scryer"] = {
1231298,
},
["Invocando arúspice del Vacío"] = {
1231300,
},
["Asesino de la Guardia de las Sombras"] = {
1231307,
},
["Equiparse con arma desvinculada"] = {
1231308,
},
["Agarre de viento"] = {
1231318,
1231319,
},
["Pull Down Statue Creature Effect [DNT]"] = {
1231325,
},
["Vacío de consunción"] = {
1231327,
1245068,
},
["Núcleo destrozado"] = {
1231328,
1231334,
},
["Convocar a la manada"] = {
1231333,
1241599,
},
["Reliquia de poder"] = {
1231340,
1232265,
},
["Invocar reliquia"] = {
1231344,
1231345,
},
["Locura antigua"] = {
1231346,
1304485,
},
["[DNT] Node and Wires Visibility"] = {
1231348,
},
["Engullir maná"] = {
1231352,
1231363,
},
["Equipándose con arma desvinculada"] = {
1231354,
},
["Cámara SELFI confiscada"] = {
1231357,
},
["Festín de maná"] = {
1231360,
1231361,
1242628,
1242629,
1244644,
},
["Seguimiento periódico"] = {
1231364,
},
["Avisar a Kuri"] = {
1231367,
1231371,
1231459,
1231460,
1231462,
1231463,
1231465,
1231467,
},
["Portal: Infinite Bazaar - Dalaran"] = {
1231368,
},
["Obtener máscara"] = {
1231372,
},
["[DNT] Accept Quest Credit - Legion Remix - Paladin Craft Barding Cover"] = {
1231373,
},
["Copiar rostro"] = {
1231374,
},
["Mover a la consola"] = {
1231391,
1231392,
1231393,
},
["[DNT] Demoralizing Shout - Cosmetic"] = {
1231395,
},
["Endurecimiento de fase"] = {
1231396,
},
["Explosión de seda"] = {
1231403,
},
["[DNT] 11.2 - Karesh - Eco Dome - Sound Squisher"] = {
1231410,
},
["Vacío turbulento"] = {
1231412,
},
["Mina terrestre abandonada"] = {
1231413,
},
["[DNT] Gomphusta Decay"] = {
1231415,
},
["Devoción humeante"] = {
1231437,
},
["Eliminación de explosivos"] = {
1231440,
1231627,
},
["No está acechando"] = {
1231442,
1235117,
},
["Pisotón umbrío"] = {
1231445,
},
["Lijando"] = {
1231447,
},
["Scry Highlight [DNT]"] = {
1231450,
},
["Ping Bunny for Objective"] = {
1231452,
},
["Consigue la cabeza de Zarat"] = {
1231454,
},
["[DNT] Scry Ping Vehicle - Objective 1 Complete"] = {
1231480,
},
["[DNT] Scry Ping Vehicle - Objective 2 Complete"] = {
1231485,
},
["[DNT] Scry Ping Vehicle - Objective 3 Complete"] = {
1231486,
},
["Estallido empachado"] = {
1231494,
},
["Cancel Scry Highlight [DNT]"] = {
1231495,
},
["Empachado"] = {
1231497,
},
["Electrocución de electrocutor"] = {
1231499,
1238945,
},
["[DNT] Dummy Ping - Entered Trigger"] = {
1231522,
},
["Añadir silla acolchada elegante"] = {
1231527,
},
["Añadir taburete de pie acolchado elegante"] = {
1231528,
},
["[DNT] [AUTOGEN] Add Decor 986 To Storage"] = {
1231529,
},
["Añadir cómoda de madera elegante"] = {
1231531,
},
["Añadir mesilla elegante pequeña"] = {
1231532,
},
["Añadir expositor de armas ornamental"] = {
1231533,
},
["Añadir barril élfico elegante"] = {
1231534,
},
["[DNT] [AUTOGEN] Add Decor 991 To Storage"] = {
1231535,
},
["Añadir cajón de madera élfico abierto"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["[DNT] [AUTOGEN] Add Decor 994 To Storage"] = {
1231539,
},
["Secuencia primaria"] = {
1231567,
1231568,
1231569,
1237322,
},
["Iniciar consola"] = {
1231571,
},
["[DNT] Worm Chomp - Trigger Aura"] = {
1231572,
1250064,
},
["[DNT] Worm Chomp - Ping Vehicle"] = {
1231573,
1250063,
},
["AI Brains - Void Elf - Play Music Breakable [DNT]"] = {
1231574,
},
["[DNT] You Clone Cosmetic Aura"] = {
1231575,
1261937,
},
["Marcando con bengala"] = {
1231576,
},
["[DNT] Ping Stormrider"] = {
1231577,
},
["Lanzamiento de tormenta"] = {
1231584,
},
["[DNT] Destroy Ping"] = {
1231606,
},
["Enjambre del Vacío"] = {
1231610,
1231680,
1272955,
1272957,
1273027,
1273033,
1301511,
1301668,
1301787,
1301793,
1301794,
1302096,
1302098,
1310729,
},
["Vacío enjambrador"] = {
1231613,
1231679,
},
["Cancel Tether [DNT]"] = {
1231619,
},
["¡Mirad!"] = {
1231630,
1231649,
1231655,
1231659,
1231660,
1231880,
1236428,
1243991,
1269949,
1278228,
1285957,
1285958,
},
["Bombelota"] = {
1231631,
1231749,
},
["[DNT] Maintain Scry Highlight Aura"] = {
1231640,
},
["Arenas revueltas"] = {
1231664,
},
["Jardín de arena reshii en miniatura"] = {
1231665,
},
["Pisotear alga"] = {
1231670,
1231672,
1266435,
1266746,
1266747,
1266749,
},
["Explosión de hiperluz"] = {
1231674,
},
["[DNT] Hammer Throw"] = {
1231684,
},
["Recuperación calculada"] = {
1231690,
},
["Carga desvinculada"] = {
1231691,
},
["Prey Teleport - Eversong - Suncrown [DNT]"] = {
1231693,
},
["Cercenador de mantones"] = {
1231701,
},
["Extinguir las estrellas"] = {
1231716,
1231717,
1232391,
},
["Activate Manaforge 01"] = {
1231718,
},
["Activar recolector en la consola"] = {
1231721,
1231722,
1231723,
},
["Energizar jefe"] = {
1231724,
1254022,
},
["Defeated Aura"] = {
1231725,
},
["[DNT] Maella Backflip"] = {
1231727,
},
["Indumentaria: Envolturas de hablarrunas"] = {
1231729,
},
["Indumentaria: Envolturas de Natormento"] = {
1231730,
},
["Indumentaria: Manteos de cazador de la Legión"] = {
1231731,
},
["Indumentaria: Capas del Combatiente perdido"] = {
1231732,
},
["Indumentaria: Capas del Gladiador perdido"] = {
1231733,
},
["Indumentaria: Sudarios de Azj'Aqir"] = {
1231734,
},
["Indumentaria: Mantones de pelaje druídicos"] = {
1231735,
},
["Indumentaria: Sudarios de las vermis de la muerte perdidas"] = {
1231736,
},
["Indumentaria: Capas del batallador vil"] = {
1231737,
},
["Indumentaria: Capas del Gladiador de piel de hierro"] = {
1231738,
},
["Indumentaria: Capas de conocimiento sedoso"] = {
1231739,
},
["Indumentaria: Capas sedosas de categoría de Dalaran"] = {
1231740,
},
["Indumentaria: Mantones de noche devoradora"] = {
1231741,
},
["Indumentaria: Mantones de galas eredar"] = {
1231742,
},
["Indumentaria: Capas de ruina demoníaca de Argus"] = {
1231743,
},
["Indumentaria: Capas de guardia antoran"] = {
1231744,
},
["Indumentaria: Manteos de batalla eredar"] = {
1231745,
},
["Indumentaria: Capas de las Montañas Verdes"] = {
1231746,
},
["Probando"] = {
1231747,
1266884,
},
["[DNT] Anims: AdvFly Replacements to Fly"] = {
1231756,
},
["Madre de todas las explosiones"] = {
1231757,
1231762,
},
["Enredo de maná"] = {
1231760,
1231761,
1233160,
1233372,
1233792,
},
["Evento repetible - Dúos despiadados - Logro - Suficientes lápidas creadas"] = {
1231766,
},
["Volar al Alto de Krasus"] = {
1231771,
},
["Chest Credit [DNT]"] = {
1231786,
},
["Runestone Credit [DNT]"] = {
1231788,
},
["[DNT] Portal to Dalaran - Krasus' Landing"] = {
1231793,
},
["[DNT] Ping Stalker Clone"] = {
1231795,
},
["Cepo Arcano"] = {
1231799,
},
["[DNT] Ping Stalker Clone - Objective"] = {
1231800,
},
["Prontitud oscura"] = {
1231804,
},
["Luz del redentor"] = {
1231808,
},
["Descontrolados"] = {
1231811,
},
["Vehículo destruido - Teletransporte"] = {
1231812,
1232471,
1232629,
},
["Aparición de dríade"] = {
1231815,
},
["Inspeccionar resguardo"] = {
1231816,
1231819,
1231820,
1231823,
},
["[DNT] Sit on Crate"] = {
1231825,
1231832,
},
["[DNT] Hold Arathi Plans"] = {
1231827,
},
["Que vengan los malotes"] = {
1231828,
},
["Que vengan los malotes 2"] = {
1231829,
},
["[DNT] Lamplighter's Torch"] = {
1231830,
},
["Que vengan los malotes 3"] = {
1231831,
},
["Colocando célula de maná"] = {
1231846,
},
["Mirada devoradora"] = {
1231847,
},
["[DNT] Hold Chest"] = {
1231848,
},
["Tajo fantasma"] = {
1231849,
},
["Piedra angular fragmentada"] = {
1231856,
},
["Materializarse/desvanecerse"] = {
1231857,
1232472,
1232630,
1232750,
},
["Ping Ethereal Game Object [DNT]"] = {
1231861,
},
["Armonizando romperresguardos"] = {
1231862,
1231864,
},
["Absorb Test"] = {
1231870,
},
["Embate de onda de choque"] = {
1231871,
1240005,
},
["Teletransporte desde el futuro"] = {
1231876,
},
["[DNT] Accept Quest Credit - Legion Remix - Rogue Mathias Missions Accept Cover"] = {
1231877,
},
["[DNT] Dummy - Pact Backup"] = {
1231878,
1231879,
},
["Regreso al futuro"] = {
1231881,
},
["[DNT] Cave Condition"] = {
1231889,
},
["Añadir alfombra de salón de Ventormenta"] = {
1231895,
},
["Empalamiento chispanúcleo"] = {
1231915,
1231917,
1231919,
1231923,
},
["[DNT] Push Item Template"] = {
1231926,
},
["[DNT] Give Khaz Algar Orphan Whistle"] = {
1231927,
},
["Eliminar aura de guardián de Skibbles"] = {
1231928,
},
["Babas de las Sombras"] = {
1231931,
},
["Pulverizador del Vacío"] = {
1231935,
1239677,
1278983,
},
["Arsenal: conjunto de armas de guardia de Ventormenta para niños"] = {
1231936,
},
["Arsenal: conjunto de armas de guardia de Orgrimmar para niños"] = {
1231938,
},
["Espada de Skibbles"] = {
1231943,
},
["Goteo de seda"] = {
1231944,
},
["Gafas de Destien"] = {
1231945,
1234028,
},
["Cambiar barrera"] = {
1231949,
},
["Armonizar envolturas"] = {
1231954,
1231955,
1237240,
},
["Encantar seda"] = {
1231956,
},
["Write Letter Sound + Work emote [DNT]"] = {
1231959,
},
["Robot de Hilitos"] = {
1231965,
},
["Dibujo del taladro cohete de Hilitos"] = {
1231966,
},
["Telaraña de Hilitos"] = {
1231967,
},
["Portapapeles de guardia de seguridad"] = {
1231968,
1263159,
},
["¡Envolviendo la comida!"] = {
1231970,
},
["Tejiendo seda nerubiana"] = {
1231971,
},
["Complete Wonderous Weave Puzzle [DNT]"] = {
1231972,
},
["Eliminar aura de guardián de Destien"] = {
1231974,
},
["Eliminar aura de guardián de Hilitos"] = {
1231975,
},
["Eliminar aura de guardián de Kitzy"] = {
1231976,
1234241,
},
["Cúmulo de arcanocristales versátiles"] = {
1231978,
},
["Mareaviva de Azshara"] = {
1231979,
1231980,
},
["Tocado por la vileza"] = {
1231982,
1293510,
1293546,
},
["[DNT] Alleria Line Attack"] = {
1231983,
},
["[DNT] Alleria Directed Attack"] = {
1231988,
1231989,
1231990,
1231994,
},
["Silla para dormir sentado"] = {
1231996,
1303845,
},
["Xy'bucha desvinculada"] = {
1231999,
1232001,
1232002,
1232003,
1232006,
1232007,
},
["[DNT] Void Elf Arrival"] = {
1232000,
},
["[DNT] Blood Elf Painting"] = {
1232008,
1303844,
},
["[DNT] Entropic Embrace NPC"] = {
1232010,
},
["Visiones"] = {
1232011,
},
["Puños dentados"] = {
1232012,
},
["[DNT] Water Pool"] = {
1232016,
},
["Cinta favorita de Mascador"] = {
1232024,
},
["Afijo de presa: ¡Abajo!"] = {
1232035,
},
["[DNT] Astre Void Transform"] = {
1232042,
},
["Pergamino en la boca del gato"] = {
1232061,
},
["Atuendo de borrasca reforzada"] = {
1232072,
},
["Atuendo de niebla ceñida"] = {
1232075,
},
["Atuendo de días lluviosos"] = {
1232081,
},
["Atuendo impermeable"] = {
1232085,
},
["[DNT] Alleria Cool Move"] = {
1232098,
},
["[DNT] Terminas Trap - Jump - Vehicle"] = {
1232099,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms - Buff Only (DAS)"] = {
1232109,
},
["Pecando de estilo"] = {
1232110,
},
["Escalar la Aguja"] = {
1232123,
1232124,
1232174,
},
["Metralla del Nexo"] = {
1232130,
},
["Combat Phase Aura [DNT]"] = {
1232131,
},
["Lanzar protección"] = {
1232147,
},
["Dominar mente"] = {
1232148,
1237857,
1237861,
1238058,
1238080,
1238807,
1238826,
1238858,
1238871,
1249774,
},
["Abrazar la tormenta"] = {
1232189,
},
["Bufas del primer sátiro"] = {
1232194,
},
["[DNT] Highlight Scout Ping - Cancel"] = {
1232195,
},
["[DNT] Alleria Shoot Cosmetic"] = {
1232196,
},
["[DNT] Arator Shield Cover"] = {
1232197,
},
["[DNT] Arator Shield Bash Ping"] = {
1232198,
},
["Allarator Kill Credit (DNT)"] = {
1232199,
},
["[DNT] Cancel Arena Auras by Label"] = {
1232201,
},
["[DNT] Cancel Arena Auras by Label - EXTRA BUTTONS"] = {
1232204,
},
["Eco del acechador"] = {
1232206,
},
["[DNT] Arena Transition Stumble"] = {
1232210,
},
["Manifestaciones del despertar"] = {
1232213,
1232215,
1232219,
1232255,
1232293,
1232301,
1232303,
1232305,
},
["[DNT] Override Aura"] = {
1232214,
1251550,
},
["[DNT] Bubble Attack Impact"] = {
1232220,
},
["Eco del solemne"] = {
1232223,
},
["[DNT] Bubble Attack Target Finder"] = {
1232224,
},
["[DNT] Bubble Attack Periodic Aura"] = {
1232226,
},
["Importaciones Mercasombra"] = {
1232229,
1232258,
1232261,
1232267,
1232276,
1232278,
1232587,
1232589,
1232654,
1232655,
1232664,
},
["Importación Mercasombra"] = {
1232231,
1232652,
1232659,
1232665,
},
["[DNT] Override Aura - Bear"] = {
1232233,
},
["Bebiendo té"] = {
1232236,
1232264,
1282991,
},
["Represalia temporal"] = {
1232259,
1232262,
1234417,
1234418,
1234419,
1234420,
1234421,
1257172,
},
["Libro flotante"] = {
1232266,
},
["[DNT] Void Dissolve In - Quick 1s"] = {
1232277,
},
["1 - Wave 1 Spawn Event"] = {
1232288,
},
["Sanguijuela sanadora"] = {
1232290,
1232298,
},
["[DNT] Repeatable Event - Dastardly Duos - Push Key"] = {
1232292,
},
["Fuego amigo"] = {
1232294,
},
["[DNT] Summon Arator"] = {
1232296,
1232297,
1232347,
},
["Juego justo para una mayor diversión"] = {
1232299,
1234016,
},
["Combat Anim [DNT]"] = {
1232304,
},
["Enviar a lista clave"] = {
1232314,
},
["Manto de la nada"] = {
1232315,
1263269,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Sellar la forja"] = {
1232327,
1232329,
1232388,
1232392,
1234728,
1234732,
1234746,
},
["Invocación de Arator"] = {
1232341,
},
["Eliminar Energizar colector"] = {
1232342,
},
["Chirrido del Vacío"] = {
1232343,
1232348,
1232359,
},
["Dracohalcón de lady Liadrin"] = {
1232344,
},
["[DNT] Cancell All"] = {
1232350,
},
["Aparición de pícaro"] = {
1232357,
},
["Vacío asfixiante"] = {
1232360,
1232366,
1232376,
1239706,
1243576,
1243583,
1254288,
1254289,
1271417,
1287398,
1291939,
1292754,
1294552,
},
["[DNT] Cosmetic - Kneel Emote (Loop)"] = {
1232361,
},
["Indumentaria: Chándal de medianoche"] = {
1232362,
},
["Lounge + Wine [DNT]"] = {
1232363,
},
["Lounge + Wine (Blended) [DNT]"] = {
1232365,
},
["Indumentaria: Chándal azur"] = {
1232368,
},
["Indumentaria: Chándal sepia"] = {
1232370,
},
["Indumentaria: Chándal verdeante"] = {
1232371,
},
["Indumentaria: Chándal nebuloso"] = {
1232372,
},
["Indumentaria: Chándal profundo"] = {
1232373,
},
["Indumentaria: Chándal de camuflaje"] = {
1232374,
},
["Indumentaria: Chándal ladrillo"] = {
1232375,
},
["Mortero aterrador"] = {
1232399,
1232403,
1232404,
1232405,
1285636,
},
["Oleada inestable"] = {
1232407,
1232408,
1232409,
1232410,
},
["Cúmulo de arcanocristales rápidos"] = {
1232416,
},
["[DNT] Umbric Create Portal"] = {
1232417,
},
["Cúmulo de arcanocristales letales"] = {
1232418,
},
["Cúmulo de arcanocristales magistrales"] = {
1232419,
},
["Fragmento hambriento de maná antiguo"] = {
1232420,
},
["Cristal Ley energizado"] = {
1232421,
},
["Flor del Sueño Esmeralda"] = {
1232422,
},
["Gema de maná del Kirin Tor"] = {
1232423,
},
["Argunita bendita"] = {
1232424,
},
["Fragmento de arcanocristal reforzado"] = {
1232425,
},
["Fragmento de arcanocristal poderoso"] = {
1232426,
},
["Hora de Remix"] = {
1232427,
1236723,
},
["Acción de pulsación establecida en guardia"] = {
1232428,
},
["[PH] Placeholder"] = {
1232430,
},
["[DNT] Torentia Death Cosmetic"] = {
1232431,
},
["Agotado por la batalla"] = {
1232434,
},
["Depositar recursos"] = {
1232437,
1235665,
1240498,
1240499,
},
["Indumentaria: Chándal alegre"] = {
1232439,
},
["Indumentaria: Chándal desteñido"] = {
1232440,
},
["Indumentaria: Chándal zanahoria"] = {
1232441,
},
["Deposit Resources [DNT]"] = {
1232442,
1235666,
1240497,
1240500,
},
["Indumentaria: Chándal rosado"] = {
1232443,
},
["Indumentaria: Chándal ciruela"] = {
1232444,
},
["Indumentaria: Chándal carmesí"] = {
1232445,
},
["Indumentaria: Chándal violeta"] = {
1232446,
},
["Indumentaria: Chándal acuático"] = {
1232447,
},
["Indumentaria: Chándal nevado"] = {
1232448,
},
["Indumentaria: Chándal soleado"] = {
1232449,
},
["Aparición de gaviota de cala"] = {
1232451,
},
["[DNT] Lock Conversation Ping - Delay"] = {
1232452,
},
["Reset Visual"] = {
1232453,
},
["Brewgarden Ingredient removal - pretzel [DNT]"] = {
1232456,
1240508,
},
["Brewgarden Ingredient removal - soup [DNT]"] = {
1232457,
1240509,
},
["Brewgarden Ingredient removal - brew [DNT]"] = {
1232458,
1240510,
},
["Recolector vivo"] = {
1232460,
},
["Cosmetic - Void Breath"] = {
1232461,
},
["Agarre de la nada"] = {
1232467,
1232470,
1232798,
1233118,
1233243,
1233248,
1260007,
1260026,
1260027,
1260061,
1260062,
1260063,
1260064,
1260081,
1260082,
1280872,
},
["Desactivar Forja de Maná"] = {
1232468,
},
["Miedo a las gaviotas"] = {
1232469,
},
["Kal'shin"] = {
1232474,
1232475,
1232635,
},
["Recuerdo de época"] = {
1232494,
1232497,
1232499,
1232502,
1232504,
1233308,
1233309,
1233310,
1233311,
1233312,
1233313,
1233314,
1233315,
1233316,
1233317,
1233318,
1233322,
1233323,
1233324,
1233325,
1233326,
1233327,
1233328,
1233329,
1233330,
1233331,
1233332,
1233333,
1233334,
1233335,
1233336,
1233337,
1257554,
},
["[DNT] Scrying Screen Effect"] = {
1232495,
},
["[DNT] Cling"] = {
1232505,
1232510,
1232515,
1232517,
1253662,
},
["Desdeñosa"] = {
1232506,
},
["[DNT] Cancel Q07 Spells"] = {
1232511,
},
["Brewgarden - Cooking aura - Pretzels [DNT]"] = {
1232512,
},
["Recolector Arcano"] = {
1232518,
},
["[DNT] Summon Lothraxion"] = {
1232523,
1232530,
},
["[DNT] Lorewalker Cho Reading"] = {
1232526,
},
["Marcar a Arator para apoyar a elfo del Vacío"] = {
1232531,
},
["Colocando el globo aerostático de festival"] = {
1232532,
1232535,
},
["Marcar a Arator para DETENER el apoyo a elfo del Vacío"] = {
1232537,
},
["Poder irradiador"] = {
1232544,
1232547,
1232566,
},
["[DNT] Summon Alleria"] = {
1232546,
1232548,
},
["[DNT] Kill Shot - Root"] = {
1232561,
},
["Cleanup After Cutscene COE [DNT]"] = {
1232570,
},
["Activador de repulsión"] = {
1232573,
},
["Channel: Eat Grape (SitGround) [DNT]"] = {
1232580,
},
["[DNT] Scry Outline Friendly"] = {
1232588,
},
["[DNT] Scry Missile"] = {
1232593,
},
["Arrebato volátil"] = {
1232606,
1232607,
1232611,
1232623,
1232634,
1243151,
1243351,
},
["Pilares de luz"] = {
1232616,
},
["Pilar de luces"] = {
1232617,
},
["Doble aflicción"] = {
1232618,
},
["Wierd summon test thing [DNT]"] = {
1232631,
},
["Prisión del Vacío"] = {
1232632,
1232633,
},
["[DNT] Ping Arriving Elf"] = {
1232647,
},
["[DNT] Scry Missile Outline"] = {
1232650,
},
["Frenesí de corral"] = {
1232660,
1232661,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Fade Away (Hufton)"] = {
1232662,
},
["Esquife marino azur"] = {
1232666,
1232668,
1232669,
},
["Cosmetic - Nod Off Standing Sleep Zzz"] = {
1232672,
},
["Aligned Views - Combat Phase"] = {
1232675,
},
["[DNT] Shared Health"] = {
1232682,
1232683,
1232687,
1282451,
1282452,
},
["Desvío de la Luz"] = {
1232688,
},
["[DNT] Summon Holy Charge On Hit"] = {
1232694,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Kill Credit"] = {
1232695,
},
["[DNT] Stay a While - DoD"] = {
1232698,
},
["[DNT] Launch Friend of the Grummles"] = {
1232699,
},
["Globo aerostático de festival"] = {
1232700,
1232729,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Apply (Hufton)"] = {
1232708,
},
["[DNT] Cancel Stay a While"] = {
1232712,
1251240,
1264472,
},
["Égida rota"] = {
1232714,
1243705,
},
["[DNT] Aegis Tracker"] = {
1232715,
},
["[DNT] Stay A while - AAD Begin"] = {
1232716,
},
["Seda viviente de Loom'ithar"] = {
1232719,
1232721,
},
["[DNT] Name and Weapon Override: Voidwalker Baleguard"] = {
1232722,
},
["Invocar a Xy'guts"] = {
1232723,
},
["Energía fugaz"] = {
1232724,
},
["[DNT] Meta Jump Up"] = {
1232725,
1232727,
1232728,
1234717,
1234718,
1234719,
},
["Ayuda de Lindormi"] = {
1232726,
},
["Brewgarden - Cooking vehicle - Pretzels [DNT]"] = {
1232730,
},
["Silbato de ermitaño"] = {
1232731,
},
["Mantener a Xy'guts"] = {
1232732,
},
["Brewfest pretzels - leave vehicle [DNT]"] = {
1232733,
},
["Portavoz salvaje"] = {
1232739,
},
["12.0 Z4 - Bladeburrows - Void Touched Creature (DAS)"] = {
1232746,
},
["[DNT] [AUTOGEN] Add Decor 1080 To Storage"] = {
1232747,
},
["Llevar barril etéreo"] = {
1232748,
1246884,
1278226,
1279058,
},
["[DNT] Mod Speed Flight 0 - 20%"] = {
1232752,
},
["Tracking Quest Flag [DNT]"] = {
1232759,
1315796,
},
["Laceraciones de cristal"] = {
1232760,
},
["[DNT] Shrouding Allies"] = {
1232763,
},
["Llamada de terror de prole"] = {
1232765,
1232766,
1232767,
},
["[DNT] Void Dissolve Out/In 1 Second"] = {
1232768,
},
["Heridas persistentes"] = {
1232774,
},
["Orden del rey-nexo"] = {
1232776,
},
["Ocultando aliados"] = {
1232777,
},
["Atracción umbría"] = {
1232778,
1232779,
1232780,
1232787,
1232789,
1232790,
},
["Aguijón oscuro"] = {
1232781,
1244874,
1244879,
1244902,
},
["Vaciedad detonante"] = {
1232784,
1255378,
1255392,
1255402,
1260055,
1260057,
1260059,
1260060,
1260094,
},
["Emoción - Ataque desarmado"] = {
1232785,
},
["[DNT] Meditation Orb"] = {
1232786,
},
["[DNT] Meditation Missile"] = {
1232788,
},
["Sobrecarga de infusión"] = {
1232792,
},
["[Cinemática] La Caída"] = {
1232793,
},
["Forja ritual de Araz"] = {
1232797,
1232802,
},
["Montón de metal"] = {
1232804,
},
["[DNT] Unraveling Sands Override"] = {
1232809,
},
["[DNT] Check Remove Extra Legion Trash"] = {
1232811,
},
["Portal de obliterum"] = {
1232812,
1232813,
},
["[DNT]Flaming Wreckage"] = {
1232821,
},
["Arma artefacto \"de préstamo\""] = {
1232822,
},
["[DNT] Force Equip"] = {
1232823,
1232849,
1232850,
1232851,
1232852,
1232853,
1232854,
1232855,
1232856,
1232857,
1232858,
1232859,
1232860,
1232861,
1232862,
1232863,
1232864,
1232865,
1232866,
1232867,
1232868,
1232869,
1232870,
1232871,
1232872,
1232873,
1232874,
1232875,
1232876,
1232877,
1232878,
1232879,
1232880,
1232881,
1232882,
1232883,
},
["[DNT] On Endeavor Aura (RPS)"] = {
1232826,
},
["[DNT] Portal Open Visual"] = {
1232828,
},
["[DNT] Hide Portal"] = {
1232830,
},
["[DNT] Hide Portal - Cancel"] = {
1232831,
},
["[DNT] Show Portal Bunny"] = {
1232832,
1273019,
},
["[DNT] Show Portal Bunny - Cancel"] = {
1232833,
},
["Iniciativa de vecindario"] = {
1232834,
},
["[DNT] Vehicle Fade to Black"] = {
1232835,
},
["[DNT] Terminas Scry - Push Actionset"] = {
1232841,
},
["[DNT] Terminas Scry Blast - Ping Vehicle"] = {
1232844,
},
["[DNT] Hieron Read Idle"] = {
1232887,
},
["Poder cósmico fenomenal"] = {
1232888,
},
["Inspiración de Lycara"] = {
1232897,
},
["[DNT] AI Brain - Musician"] = {
1232911,
},
["[DNT] Ping Portal Clone"] = {
1232923,
},
["Segador de mantones"] = {
1232929,
},
["<DNT> Searing Light Aura [Unused]"] = {
1232930,
},
["Sangre de K'aresh"] = {
1232935,
1232940,
},
["[DNT] [AUTOGEN] Add Decor 1081 To Storage"] = {
1232936,
},
["[DNT] Shredclaw Collar"] = {
1232937,
},
["[DNT] Loot Bronze Simulacrum"] = {
1232939,
},
["Alma resonante"] = {
1232941,
},
["Reliquia"] = {
1232943,
1234292,
1234293,
1272675,
},
["[DNT] Jump Forward"] = {
1232949,
},
["Escudo de Kourth"] = {
1232950,
},
["12.0 Max Campaign - Ch 1 - Dissolve out cosmetic aura"] = {
1232951,
},
["[DNT] [AUTOGEN] Add Decor 1083 To Storage"] = {
1232954,
},
["Precisión sin igual"] = {
1232955,
},
["[DNT] Quest Cancelled"] = {
1232956,
},
["Purificación de banda guerrera"] = {
1232960,
1232961,
},
["Escudo de Puñomontañoso"] = {
1232962,
},
["Imagen de fase"] = {
1232964,
1232966,
1232968,
1232970,
1232972,
1239901,
1239902,
1239920,
1239924,
1239925,
},
["Recuperar tecnología robada"] = {
1232984,
1233169,
1248988,
1249000,
},
["Buscar: Águila"] = {
1232995,
},
["[DNT] Emote State - Sit"] = {
1233024,
},
["[DNT] Emote State - Sleep"] = {
1233026,
},
["Contaminación de oleada de Vacío"] = {
1233030,
},
["Phase Transition P2 -> P3"] = {
1233072,
},
["Singularidad oscura"] = {
1233073,
1233075,
1233076,
1233299,
1233300,
1233301,
1241296,
1243628,
},
["Montar en tormengrajo"] = {
1233082,
},
["[DNT] I'm Busy (Moving Cancels)"] = {
1233090,
},
["Portal Infinito"] = {
1233091,
1233092,
1256360,
},
["Q07a - Gossip Controller Aura + Send Event + Drone Kill Credit [DNT]"] = {
1233094,
},
["Susurros del Vacío"] = {
1233099,
1233343,
1233436,
1233628,
1233630,
1233639,
},
["[DNT] Shredclaw Leash"] = {
1233101,
},
["Desactivar fase final de la Forja de Maná"] = {
1233102,
},
["[DNT] Ping Alleria Gossip 1"] = {
1233106,
},
["Relámpago purgante"] = {
1233110,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Summon (Hufton)"] = {
1233114,
},
["Transportando tuercas y tornillos"] = {
1233115,
},
["[DNT] Void Orb Cosmetic"] = {
1233117,
1255240,
},
["Reciclar pociones"] = {
1233129,
},
["Reciclar frascos"] = {
1233130,
},
["Iluminante entrópico"] = {
1233132,
},
["Contenedor enraizado"] = {
1233133,
},
["Incensario de humo solar"] = {
1233135,
},
["Piedra de falla"] = {
1233136,
},
["Conservantes haranir"] = {
1233137,
},
["Fuente de la Aguja de Lunargenta"] = {
1233138,
},
["[DNT] Void Debuff"] = {
1233140,
},
["Grímpola de Leyenda Astral"] = {
1233142,
},
["[DNT] Black Hole"] = {
1233143,
},
["[DNT] Can Pickup Light Orbs"] = {
1233149,
},
["[DNT] Cosmetic Void Missile Channel Periodic"] = {
1233150,
1298513,
},
["[DNT] Cosmetic Void Missile"] = {
1233153,
1269315,
1269316,
},
["[DNT]  Cosmetic Void Missile Channel - Target Finder"] = {
1233154,
1298514,
},
["[DNT] Lothraxion Yanked"] = {
1233166,
},
["Sobrevuelo de fase"] = {
1233167,
},
["[DNT] Pull Fighters Visual and Ping"] = {
1233172,
},
["[DNT] Decimus Yanked"] = {
1233176,
},
["Ataduras Sagradas"] = {
1233178,
1233269,
},
["Cólera de tempestad"] = {
1233179,
1233181,
1233196,
1242225,
},
["[DNT] Show Torentia Attention Widget"] = {
1233183,
},
["Supresión de Resguardo de conexión a la tierra"] = {
1233189,
},
["Resguardo de conexión a la tierra"] = {
1233190,
1233193,
},
["11.2 Ka'resh - Quest \"Stealing What is Ours\" - Packed Blue Berry (MDE)"] = {
1233192,
},
["Cólera aferrada"] = {
1233194,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q2Q3 Accepted (DAS)"] = {
1233200,
},
["Sinergia de síntesis"] = {
1233201,
1233203,
1233205,
1233206,
},
["Empaquetando"] = {
1233208,
1289052,
},
["Invocar a Agapito Azulito"] = {
1233210,
1233211,
},
["Conjunto común"] = {
1233212,
},
["Indumentaria inusual"] = {
1233213,
},
["Bruja común"] = {
1233215,
},
["Bruja poco común"] = {
1233216,
},
["Bruja inusual"] = {
1233217,
},
["Bruja épica"] = {
1233219,
},
["Bruja legendaria"] = {
1233221,
},
["Runa de Devastación crepuscular superior"] = {
1233223,
},
["Asesino poco común"] = {
1233228,
},
["Cazador inusual"] = {
1233229,
},
["Asesino legendario"] = {
1233234,
},
["Asesino épico"] = {
1233235,
},
["Cazador común"] = {
1233236,
},
["Invocar importación huida"] = {
1233240,
1233241,
1233244,
1233245,
},
["Aparición de druida elfo de la noche"] = {
1233242,
},
["Remanentes del Vacío"] = {
1233825,
1242553,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q4Q5 Accepted (DAS)"] = {
1233246,
},
["[DNT] Claim Mantle Cosmetic Explosion"] = {
1233251,
},
["Aparición de paladín elfo de sangre"] = {
1233252,
},
["[DNT] Reveal Decimus with Alleria"] = {
1233254,
},
["Explosión de ampollas"] = {
1233256,
1233264,
1243000,
1243016,
1243748,
1259184,
1259186,
1259225,
1259234,
1259455,
1269301,
1269302,
1272787,
1272790,
1275571,
1275572,
1290250,
1307375,
1307376,
},
["Start Conversation if conditions are tru e[DNT]"] = {
1233258,
},
["Activate Manaforge 02"] = {
1233260,
},
["Depósito de Información Segura Contenida y Organizada"] = {
1233261,
1233262,
1233515,
1233642,
1233644,
1236137,
1236138,
1236280,
1236281,
1236282,
1236283,
1236284,
1236285,
1236286,
},
["Q03 - Stay a While [DNT]"] = {
1233263,
},
["Disco de acrecentamiento"] = {
1233266,
1233292,
1233397,
1252456,
},
["Eclipse lunar"] = {
1233272,
},
["Invocar ratones"] = {
1233274,
1233437,
1233439,
1233462,
},
["[DNT] Made by elves"] = {
1233277,
},
["RP Chat Bubble on Lothraxion [DNT]"] = {
1233281,
},
["[DNT] Start SAW"] = {
1233295,
},
["Arco del Vacío"] = {
1233305,
},
["[DNT] Alleria Arrow Cone"] = {
1233306,
},
["Ofrecer kafaccino"] = {
1233320,
},
["Kill Credit: Stay a while (DNT)"] = {
1233321,
},
["[DNT] Play Scene - DBU"] = {
1233338,
},
["[DNT] End Metamorphosis"] = {
1233340,
1233341,
},
["[DNT] Kill Credit: Mantle Claimed"] = {
1233342,
},
["Eclipse solar"] = {
1233346,
},
["Rasgadura de mantón"] = {
1233352,
},
["Anulación de Eclipse lunar"] = {
1233353,
},
["Runa de Vacío resonante inferior"] = {
1233355,
},
["[DNT] Name and Weapon Override: Seething Ultradon"] = {
1233356,
},
["Cerveza sanadora"] = {
1233357,
},
["Carbonizador vivaz"] = {
1233360,
1234084,
1234087,
},
["Marea cervecera"] = {
1233364,
1233366,
1233367,
1233368,
1233370,
},
["Runa de Estrellas del infinito inferiores"] = {
1233375,
},
["Núcleo Arcano erradicador"] = {
1233384,
1240896,
1241847,
1241899,
},
["Runa de Herida sangrante inferior"] = {
1233385,
},
["[DNT] Force React: Force Reaction 2 Hostile"] = {
1233386,
},
["[DNT] Meta Land"] = {
1233387,
1233388,
1233393,
1234694,
1234695,
1234696,
1234724,
1234726,
1234727,
},
["Runa de Apéndice retorcido inferior"] = {
1233392,
},
["Runa del Ritual del Vacío inferior"] = {
1233394,
},
["Chillido enloquecido"] = {
1233398,
},
["[DNT] Hold Paraso/Umbrellal - Random Color"] = {
1233413,
},
["Astilla de maná"] = {
1233415,
1233422,
1233423,
},
["Test Spell (BJS)"] = {
1233420,
},
["11.2 Delves - Fungarians01 - V04 - Final Boss: Squish (Hufton)"] = {
1233440,
},
["Test Cone [DNT]"] = {
1233441,
},
["Sujetando un ratón"] = {
1233446,
1233449,
1234003,
},
["Esencia Arcana"] = {
1233450,
1233477,
},
["Desenfreno rodante"] = {
1233460,
1233461,
1234099,
1234100,
},
["Void Beam to Bunny [DNT]"] = {
1233469,
},
["Atadura umbría"] = {
1233470,
1233482,
1233953,
1235862,
1237844,
},
["Tajo y corte"] = {
1233471,
1233472,
1233474,
1233485,
1269413,
1311778,
},
["Locus-Walker Gives [DNT]"] = {
1233473,
},
["Runa de sangre"] = {
1233480,
1233572,
},
["[DNT] Arcane Essence Visual"] = {
1233488,
},
["[DNT] Void Essence Visual"] = {
1233489,
},
["[DNT] Spirit Essence Visual"] = {
1233490,
},
["Kobold Child - Mount Spell"] = {
1233495,
},
["Housing - Carry Crate"] = {
1233496,
},
["Pasta de ratón"] = {
1233499,
},
["K'arroc umbrío"] = {
1233511,
},
["Alapresta k'arroc"] = {
1233516,
},
["K'arroc de lavanda"] = {
1233518,
},
["[DNT] Cosmetic Relic Aura"] = {
1233522,
},
["[DNT] Relic Channel"] = {
1233524,
},
["Inicio de disolver Sagrado"] = {
1233527,
1233824,
1278134,
},
["Crear equipo esencial"] = {
1233528,
},
["Nerubian Child - Mount Spell"] = {
1233530,
1234581,
},
["[DNT] Cancel Lothraxion"] = {
1233531,
1233532,
},
["Triturar defensa"] = {
1233535,
},
["[DNT] Cancel Alleria"] = {
1233536,
1233537,
},
["Invocar alfombra"] = {
1233538,
},
["[DNT] Cancel Arator"] = {
1233540,
1233541,
},
["Escarchahuesos"] = {
1233542,
},
["Invocar alfombra de cuento"] = {
1233544,
},
["Trepador del Vacío de rubí"] = {
1233546,
},
["Trepador del Vacío ácido"] = {
1233547,
},
["Retirar alfombra de cuento"] = {
1233548,
},
["Prisma abisal implacable"] = {
1233553,
1233556,
1239674,
},
["Robando suministros"] = {
1233555,
},
["Densidad"] = {
1233557,
},
["Agapito Azulito"] = {
1233559,
},
["Lomopizarra curioso"] = {
1233561,
},
["[DNT] Cosmetic Fog"] = {
1233565,
1235240,
},
["Inquisidor inusual"] = {
1233568,
},
["[DNT] 12.0 - Housing - NI - Friend of the Grummles - Global Credit"] = {
1233574,
},
["Procesado de madera"] = {
1233580,
},
["[DNT] Cancel Endeavor Auras"] = {
1233581,
},
["Cosmetic - ZZZ above head"] = {
1233597,
},
["[DNT] Meta Takeoff"] = {
1233598,
1233599,
1234315,
},
["Flecha golpeplata"] = {
1233602,
1233617,
1233649,
1235356,
1257540,
1257544,
1257574,
1257575,
1259870,
1259872,
1278954,
},
["Audiencia de Hora de contar historias"] = {
1233604,
},
["Crear zona de Hora de contar historias"] = {
1233611,
},
["Intercambiar bayas"] = {
1233612,
},
["Abrazo de Xe'ra"] = {
1233613,
1233616,
1253136,
},
["Cosmetic - Sleep Zzz - Breath - (JKM)"] = {
1233626,
},
["[DNT] Missile Test"] = {
1233634,
},
["Engendrar madera"] = {
1233635,
1233638,
},
["Teletransporte a casa"] = {
1233637,
},
["Sopa de champiñones sabrosos"] = {
1233641,
},
["Prisma abisal"] = {
1233657,
},
["[DNT] Ping Carrion Consumptors"] = {
1233664,
},
["Ping Alleria Hold Portal Open [DNT]"] = {
1233665,
},
["Wall Visual Stalker 6 Visual"] = {
1233667,
1233676,
},
["[DNT] Void Portal Teleport"] = {
1233668,
},
["Wall Visual Stalker 7 Visual"] = {
1233669,
},
["Wall Visual Stalker 8 Visual"] = {
1233671,
},
["Wall Visual Stalker 9 Visual"] = {
1233673,
},
["Wall Visual Stalker 10 Visual"] = {
1233675,
},
["[DNT] Generic - Cosmetic Blue Circle"] = {
1233677,
1251323,
},
["[DNT] Collect Ritual"] = {
1233680,
1233681,
},
["[DNT] Drop it!!"] = {
1233682,
},
["[DNT] Ping Dead Voidwalker for Dissolve"] = {
1233683,
},
["Conjunto legendario"] = {
1233686,
},
["Conjunto poco común"] = {
1233687,
},
["[DNT] Collector Channel"] = {
1233688,
},
["Residuo plateado"] = {
1233689,
1235013,
1235014,
1235015,
1239647,
},
["11.2 Delves - Fungarians01 - V04 - Power Pylon: Summon Collision (Hufton)"] = {
1233692,
},
["Escoltando a Nadia"] = {
1233697,
},
["Invocar a Nadia"] = {
1233698,
},
["Sombras rencorosas"] = {
1233773,
},
["Infinidisco de Naran"] = {
1233775,
1233783,
1234283,
},
["[DNT] Cosmetic - Sleeping Frog"] = {
1233776,
},
["Oscuridad resonante"] = {
1233778,
1239279,
1243870,
1281706,
1281707,
},
["Mirada vigilante de Nadia"] = {
1233779,
},
["Wall Visual Stalker 6 Beam"] = {
1233780,
},
["Marcar a Nadia para que te sane"] = {
1233781,
},
["[DNT] Cancel SAW"] = {
1233785,
},
["Terreno helado"] = {
1233786,
},
["Mano oscura"] = {
1233787,
1233789,
1233790,
},
["Wall Visual Stalker 7 Beam"] = {
1233796,
},
["Arco etéreo en fase"] = {
1233800,
1233803,
1233807,
1235082,
},
["Wall Visual Stalker 8 Beam"] = {
1233801,
},
["Wall Visual Stalker 9 Beam"] = {
1233802,
},
["Wall Visual Stalker 10 Beam"] = {
1233804,
},
["Atrapar lince"] = {
1233806,
1233821,
},
["Bendición de Naran"] = {
1233808,
},
["Paso de falla"] = {
1233833,
1233843,
1248003,
1248004,
},
["[DNT] Override Name: Ravenous Predator"] = {
1233836,
},
["Repeatable Event - Dastardly Duos - Toy - Banner - In Dome - Threat"] = {
1233838,
},
["Void Beam to Ward Focus [DNT]"] = {
1233845,
},
["11.2 Delves - Fungarians01 - V04 - Scenario: Set Step (Hufton)"] = {
1233856,
},
["Perturbar mente"] = {
1233857,
1233862,
},
["[DNT] Burning Spectator"] = {
1233858,
},
["[DNT] Summon Legion Portal"] = {
1233859,
},
["Aureola nula"] = {
1233865,
1233867,
1233887,
1238183,
1242567,
},
["Marcar a Nadia para Caída lenta"] = {
1233874,
},
["Wind Visual"] = {
1233875,
},
["12.0 Max Campagn - Ch 1 - Q07 - COSMETIC - Void Ambiance"] = {
1233879,
},
["Marcar a Nadia para su destino junto a Alleria"] = {
1233885,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - Area POI - Set Widget"] = {
1233888,
},
["Wall Visual Stalker Enrage Visual"] = {
1233891,
},
["Wall Visual Stalker Enrage Beam"] = {
1233893,
},
["Estado defensivo"] = {
1233902,
1233957,
},
["[DNT] Override Name: Training Dummy + Chained"] = {
1233907,
},
["12.0 Max Campaign - Q09 - Alleria Confronts Turalyon (ACT) - Placeholder Scrolling Text TLS [DNT]"] = {
1233910,
},
["[DNT] Equip Artifact"] = {
1233913,
1245110,
1265482,
},
["Deriva"] = {
1233916,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
1250213,
},
["Cascada carmesí de Lana'thel"] = {
1233925,
},
["El Vacío furibundo"] = {
1233929,
},
["Vacío furibundo"] = {
1233931,
1233941,
},
["Desde el futuro"] = {
1233932,
},
["Marcar liberación de elfo del Vacío"] = {
1233944,
},
["[DNT] Penumbral Attendant"] = {
1233950,
},
["Void Beam - Between Wards 3 and Focus [DNT]"] = {
1233952,
},
["Void Beam - Between Focus and Ward 1 [DNT]"] = {
1233954,
},
["Resguardo del Vacío"] = {
1233960,
1239268,
1239270,
1249246,
1259118,
},
["[DNT] Where we're going, we don't need plot"] = {
1233963,
},
["Bandaging Ping (DNT)"] = {
1233966,
},
["Cosmetic - ZZZ with Delay"] = {
1233973,
},
["Cover {DNT}"] = {
1233974,
},
["Cosmetic - Eat Meat Breakable"] = {
1233976,
1233977,
},
["Golpe de Aguasnegras"] = {
1233980,
},
["Marcar carnaza etérea"] = {
1233985,
},
["Hoja oscura"] = {
1233992,
},
["[DNT]Fall Damage Reduction Aura"] = {
1233994,
},
["Rugido del lince"] = {
1233995,
},
["Sostener herramienta de minería"] = {
1234001,
},
["Viento del águila"] = {
1234004,
},
["Haz estabilizador"] = {
1234009,
},
["Embestida Sagrada"] = {
1234010,
},
["WA Carry Hay (Upper Body Anim Kit)"] = {
1234013,
},
["[DNT] Coin"] = {
1234017,
1248481,
1273125,
1317324,
1328246,
1328688,
},
["Environment Test"] = {
1234023,
},
["Portal: Regreso a Dalaran"] = {
1234038,
},
["DNT Repeatable Event - Dastardly Duos - Firework Tank (Pyro Machine) Death"] = {
1234043,
},
["[DNT] Beam Origin"] = {
1234045,
},
["Temblor de las Sombras"] = {
1234053,
1234054,
},
["Revitalización de maná"] = {
1234059,
1234311,
},
["Azote de cerveza"] = {
1234060,
},
["Engendro de cerveza"] = {
1234064,
1234065,
},
["Montón de carne"] = {
1234070,
},
["Persuadir refugio para mascota"] = {
1234072,
},
["Persuadiendo"] = {
1234073,
},
["Coax Pet Ping (DNT)"] = {
1234075,
1234080,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Teleport (RPS)"] = {
1234076,
},
["Give Keystone [DNT]"] = {
1234088,
1255973,
},
["[DNT] Cancel Auras + Cancel Convos"] = {
1234092,
},
["[DNT] [AUTOGEN] Add Decor 1118 To Storage"] = {
1234093,
},
["Añadir alfombra de piel de oso de Loch Modan"] = {
1234094,
},
["[DNT] [AUTOGEN] Add Decor 1120 To Storage"] = {
1234095,
},
["[DNT] [AUTOGEN] Add Decor 1121 To Storage"] = {
1234096,
},
["Añadir banco de madera recia"] = {
1234097,
},
["[DNT] [AUTOGEN] Add Decor 1123 To Storage"] = {
1234098,
},
["[DNT] Scrying Outline Effect"] = {
1234103,
},
["[DNT] Scrying Outline Target - Friendly"] = {
1234104,
},
["Llevando una vela interesante"] = {
1234107,
},
["Vela interesante"] = {
1234108,
},
["[DNT] Scry Outline Hostile"] = {
1234111,
},
["[DNT] Scrying Outline Target - Hostile"] = {
1234112,
},
["Aparición de guerrero huargen"] = {
1234115,
},
["Cúpula de la vanguardia (pequeña)"] = {
1234122,
},
["Invocaciones del Vacío"] = {
1234124,
},
["Cúpula de la vanguardia (grande)"] = {
1234125,
},
["Establecerse en todas las fases"] = {
1234135,
},
["Colección de rayas de maná completada"] = {
1234190,
},
["Abandonar colección de rayas de maná"] = {
1234191,
},
["Salir de la casa"] = {
1234193,
},
["Separando"] = {
1234201,
},
["Montón de champiñones"] = {
1234216,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["Bombalón a la cara"] = {
1234219,
},
["[DNT] Summon Plants"] = {
1234221,
1234224,
},
["Aparición de mago enano"] = {
1234222,
},
["Sacos de la espalda"] = {
1234223,
},
["Suministros caducados"] = {
1234233,
1234730,
1234734,
1234738,
1234843,
},
["Distorsión gravitacional"] = {
1234242,
},
["Gravedad aplastante"] = {
1234243,
1234248,
},
["Gravedad invertida"] = {
1234244,
1234249,
1234252,
1248483,
},
["Repeatable Event - Dastardly Duos - Animatronic - Gear Grabbed"] = {
1234245,
},
["Repeatable Event - Dastardly Duos - Animatronic - create gear"] = {
1234246,
},
["Repeatable Event - Dastardly Duos - Animatronic - lose gear"] = {
1234247,
},
["Bonus por multijefe"] = {
1234250,
},
["Manteniendo portal"] = {
1234257,
1241593,
},
["Ritual Nocheterna"] = {
1234258,
1234259,
1234260,
1247803,
},
["Colapso Cósmico"] = {
1234261,
1234263,
1234264,
1234265,
1234269,
1234270,
1234271,
1234273,
1247002,
},
["Fragilidad cósmica"] = {
1234266,
},
["Tranquilizando"] = {
1234267,
1251519,
1287985,
},
["Desvelar ilusión"] = {
1234272,
1248257,
},
["Navegar a Bel'ameth"] = {
1234276,
},
["[DNT] Artifact Weapon"] = {
1234277,
1263415,
},
["Presentar arco"] = {
1234278,
1234280,
1234285,
1248263,
1248264,
},
["Ofrenda de la Poza de la Luna"] = {
1234279,
1234288,
1248262,
},
["Presentar Thas'alann"] = {
1234282,
},
["[DNT] Arena Phase Transition - Begin - Transition Blocker"] = {
1234284,
},
["Entereza de los Monte Alto"] = {
1234286,
1234432,
1234433,
1234434,
1234435,
1234683,
},
["Invocar a Imperatus"] = {
1234289,
},
["Mantener a Imperatus"] = {
1234291,
},
["[DNT] Phase Transition - Pt 02c - Fog of War"] = {
1234294,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Pulse (Hufton)"] = {
1234295,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Spell Visual (Hufton)"] = {
1234296,
},
["Atrapado por el Vacío"] = {
1234297,
},
["Blaa"] = {
1234300,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Port relative"] = {
1234301,
},
["Dracohalcón alavacío"] = {
1234303,
},
["Dracohalcón alaluz"] = {
1234305,
},
["Disposición desafiante"] = {
1234308,
},
["Inspiración desafiante"] = {
1234309,
},
["Explosión de fotones"] = {
1234310,
1234316,
1234324,
1234328,
1234579,
1235346,
},
["[DNT] Battlefield Portal Cosmetic"] = {
1234322,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static (Hufton)"] = {
1234330,
},
["Erupción mental"] = {
1234348,
},
["Inspiración Arcana"] = {
1234351,
1242146,
},
["¡Soy mis cicatrices!"] = {
1234357,
1234358,
1234359,
1234360,
1234361,
1241996,
1242022,
},
["Toque de malicia"] = {
1234362,
1234363,
1234364,
1234365,
1234366,
1242992,
1245385,
},
["Marea tormentosa"] = {
1234372,
1234373,
1234374,
1234375,
1234376,
1241854,
1241867,
1241874,
1242524,
1242563,
1242627,
},
["Leña drógbar"] = {
1234377,
1234378,
1234379,
1234380,
1234381,
},
["Llama de Valhallas"] = {
1234387,
1234388,
1234389,
1234390,
1234391,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234407,
1234408,
1234409,
1234410,
1234411,
},
["Almas de los graznidos"] = {
1234427,
1234428,
1234429,
1234430,
1234431,
1235159,
1235164,
1235209,
1241938,
1242102,
1256316,
},
["Despertar catastrófico"] = {
1234438,
},
["Cosmetic - EmoteTalkSubdued"] = {
1234523,
},
["Puerta etérea vinculada al maná"] = {
1234526,
1234692,
},
["[DNT] Arator Attack"] = {
1234528,
},
["Fauces cósmicas"] = {
1234529,
1234533,
1234902,
},
["[DNT] Arator Shield"] = {
1234530,
},
["Eterizar"] = {
1234535,
},
["Salto del Vacío"] = {
1234538,
1234555,
1248206,
1248207,
},
["Mirada dimensional"] = {
1234539,
1234541,
1234543,
},
["Tormentor Presence [DNT]"] = {
1234544,
},
["Catástrofe de hendidura plateada"] = {
1234546,
1234550,
1234551,
1235329,
1235332,
1235334,
1235342,
1235343,
1275797,
1275798,
},
["Picadura de llamas"] = {
1234558,
},
["Tromba golpeplata"] = {
1234564,
1235553,
1235617,
1243981,
1243982,
1276210,
1276211,
},
["Infusión Cósmica"] = {
1234571,
},
["Devoraestrellas desvinculado"] = {
1234573,
},
["Ataduras"] = {
1234576,
1234577,
1234578,
},
["Alesperanza"] = {
1234588,
},
["Plumaldición"] = {
1234591,
},
["[DNT] Cancel DoD Stay a While"] = {
1234599,
},
["[DNT] [AUTOGEN] Add Decor 1135 To Storage"] = {
1234600,
},
["[DNT] [AUTOGEN] Add Decor 1136 To Storage"] = {
1234601,
},
["[DNT] [AUTOGEN] Add Decor 1137 To Storage"] = {
1234602,
},
["[DNT] [AUTOGEN] Add Decor 1138 To Storage"] = {
1234603,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bench01.m2 - DUPLICATE do not use"] = {
1234604,
},
["[DNT] [AUTOGEN] Add Decor 1140 To Storage"] = {
1234605,
},
["[DNT] [AUTOGEN] Add Decor 1141 To Storage"] = {
1234606,
},
["[DNT] [AUTOGEN] Add Decor 1142 To Storage"] = {
1234607,
},
["[DNT] [AUTOGEN] Add Decor 1143 To Storage"] = {
1234608,
},
["[DNT] [AUTOGEN] Add Decor 1144 To Storage"] = {
1234609,
},
["[DNT] [AUTOGEN] Add Decor 1145 To Storage"] = {
1234610,
},
["[DNT] [AUTOGEN] Add Decor 1146 To Storage"] = {
1234611,
},
["[DNT] [AUTOGEN] Add Decor 1147 To Storage"] = {
1234612,
},
["[DNT] [AUTOGEN] Add Decor 1148 To Storage"] = {
1234613,
},
["[DNT] [AUTOGEN] Add Decor 1149 To Storage"] = {
1234614,
},
["[DNT] [AUTOGEN] Add Decor 1150 To Storage"] = {
1234615,
},
["[DNT] [AUTOGEN] Add Decor 1151 To Storage"] = {
1234616,
},
["[DNT] [AUTOGEN] Add Decor 1152 To Storage"] = {
1234617,
},
["[DNT] [AUTOGEN] Add Decor 1153 To Storage"] = {
1234619,
},
["[DNT] [AUTOGEN] Add Decor 1154 To Storage"] = {
1234620,
},
["Añadir expositor de armas ornamental de pie"] = {
1234621,
},
["[DNT] [AUTOGEN] Add Decor 1156 To Storage"] = {
1234622,
},
["Añadir silla haranir recia"] = {
1234623,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Chair01_SitMedium.m2"] = {
1234624,
},
["[DNT] [AUTOGEN] Add Decor 1159 To Storage"] = {
1234625,
},
["[DNT] [AUTOGEN] Add Decor 1160 To Storage"] = {
1234626,
},
["[DNT] [AUTOGEN] Add Decor 1161 To Storage"] = {
1234627,
},
["[DNT] [AUTOGEN] Add Decor 1162 To Storage"] = {
1234628,
},
["[DNT] [AUTOGEN] Add Decor 1163 To Storage"] = {
1234629,
},
["[DNT] [AUTOGEN] Add Decor 1164 To Storage"] = {
1234630,
},
["[DNT] [AUTOGEN] Add Decor 1165 To Storage"] = {
1234631,
},
["[DNT] [AUTOGEN] Add Decor 1166 To Storage"] = {
1234632,
},
["[DNT] [AUTOGEN] Add Decor 1167 To Storage"] = {
1234633,
},
["Añadir alfombra roja de Dazar'alor"] = {
1234634,
},
["[DNT] [AUTOGEN] Add Decor 1169 To Storage"] = {
1234635,
},
["[DNT] [AUTOGEN] Add Decor 1170 To Storage"] = {
1234636,
},
["[DNT] [AUTOGEN] Add Decor 1171 To Storage"] = {
1234637,
},
["[DNT] [AUTOGEN] Add Decor 1172 To Storage"] = {
1234638,
},
["Añadir farol con gemas de Canción Eterna"] = {
1234639,
},
["[DNT] [AUTOGEN] Add Decor 1174 To Storage"] = {
1234640,
},
["[DNT] [AUTOGEN] Add Decor 1175 To Storage"] = {
1234641,
},
["[DNT] [AUTOGEN] Add Decor 1176 To Storage"] = {
1234642,
},
["[DNT] [AUTOGEN] Add Decor 1177 To Storage"] = {
1234643,
},
["[DNT] [AUTOGEN] Add Decor 1178 To Storage"] = {
1234644,
},
["[DNT] [AUTOGEN] Add Decor 1179 To Storage"] = {
1234645,
},
["Añadir alfombra azul de Dazar'alor"] = {
1234646,
},
["[DNT] [AUTOGEN] Add Decor 1181 To Storage"] = {
1234647,
},
["[DNT] [AUTOGEN] Add Decor 1182 To Storage"] = {
1234648,
},
["[DNT] [AUTOGEN] Add Decor 1183 To Storage"] = {
1234649,
},
["[DNT] [AUTOGEN] Add Decor 1184 To Storage"] = {
1234650,
},
["[DNT] [AUTOGEN] Add Decor 1185 To Storage"] = {
1234651,
},
["[DNT] [AUTOGEN] Add Decor 1186 To Storage"] = {
1234652,
},
["[DNT] [AUTOGEN] Add Decor 1187 To Storage"] = {
1234653,
},
["[DNT] [AUTOGEN] Add Decor 1188 To Storage"] = {
1234654,
},
["[DNT] [AUTOGEN] Add Decor 1189 To Storage"] = {
1234655,
},
["[DNT] [AUTOGEN] Add Decor 1190 To Storage"] = {
1234656,
},
["[DNT] [AUTOGEN] Add Decor 1191 To Storage"] = {
1234657,
},
["[DNT] [AUTOGEN] Add Decor 1192 To Storage"] = {
1234658,
},
["[DNT] [AUTOGEN] Add Decor 1193 To Storage"] = {
1234659,
},
["[DNT] [AUTOGEN] Add Decor 1194 To Storage"] = {
1234660,
},
["[DNT] [AUTOGEN] Add Decor 1195 To Storage"] = {
1234661,
},
["[DNT] [AUTOGEN] Add Decor 1196 To Storage"] = {
1234662,
},
["Añadir expositor de armas Zandalari"] = {
1234663,
},
["[DNT] [AUTOGEN] Add Decor 1198 To Storage"] = {
1234664,
},
["[DNT] [AUTOGEN] Add Decor 1199 To Storage"] = {
1234665,
},
["[DNT] [AUTOGEN] Add Decor 1200 To Storage"] = {
1234666,
},
["[DNT] [AUTOGEN] Add Decor 1201 To Storage"] = {
1234667,
},
["[DNT] [AUTOGEN] Add Decor 1202 To Storage"] = {
1234668,
},
["[DNT] [AUTOGEN] Add Decor 1203 To Storage"] = {
1234669,
},
["[DNT] Reset Relics"] = {
1234670,
},
["[DNT] [AUTOGEN] Add Decor 1204 To Storage"] = {
1234672,
},
["[DNT] [AUTOGEN] Add Decor 1205 To Storage"] = {
1234673,
},
["Pilón de ataque etéreo"] = {
1234674,
1235599,
},
["[DNT] Alleria + Lothraxion Arrive - Conditional Event"] = {
1234676,
},
["Pilón de defensa de los etéreos"] = {
1234678,
1238119,
},
["Brewgarden - Cooking vehicle - Brew [DNT]"] = {
1234679,
1240479,
},
["Brewgarden - Cooking aura - Brew [DNT]"] = {
1234680,
1240480,
},
["Fuerza pétrea"] = {
1234685,
},
["Fragmentos de cristal reshii"] = {
1234687,
},
["Lanza vinculasombras"] = {
1234688,
1234705,
1234777,
1234786,
1237877,
},
["Armonización reshii"] = {
1234690,
},
["Boss Root [DNT]"] = {
1234693,
},
["Machacador de grano"] = {
1234697,
1240481,
},
["Cielos adversos"] = {
1234707,
1320787,
},
["Pugna de ren'dorei"] = {
1234710,
},
["Purificar la cámara"] = {
1234713,
1234733,
1235510,
},
["Antena astral"] = {
1234714,
1239640,
1239641,
},
["Ranura de reliquia de escarcha vacía"] = {
1234716,
},
["No Stealth"] = {
1234721,
},
["Embate primigenio"] = {
1234729,
},
["Ósmosis del Vacío"] = {
1234735,
},
["Champiñón podrido"] = {
1234740,
1245569,
},
["Disparar virote de madera de Luz"] = {
1234742,
1238911,
1277655,
1277765,
},
["Crear cesta de pescado"] = {
1234748,
},
["Embate con losa"] = {
1234753,
1234773,
1234778,
},
["Boss Body Connection [DNT]"] = {
1234757,
},
["[DNT] Screenshake and Kill Credit"] = {
1234764,
},
["Especialización de armadura"] = {
1234769,
},
["Colisión de ola profunda"] = {
1234771,
1234783,
1234787,
},
["[DNT] Teleport To Ethereal"] = {
1234776,
},
["Cancelar todas las EAB por etiqueta"] = {
1234779,
},
["[DNT] Phase Transition - Pt 00 - Cover"] = {
1234781,
},
["Marga fértil"] = {
1234782,
1234802,
1253657,
1253669,
},
["Start Trail 01 (DNT)"] = {
1234784,
1305205,
},
["Reforzar barrera"] = {
1234788,
},
["[DNT] Phase Transition - Pt 01 - Stun + Sanctuary"] = {
1234789,
},
["Superar la adversidad"] = {
1234791,
},
["[DNT] Phase Transition - Pt 02a - Screen Fade + Teleport"] = {
1234794,
},
["[DNT] summon grain"] = {
1234795,
1240482,
},
["Trasladarse"] = {
1234796,
1234814,
1234818,
1242880,
},
["Start Talking Head Convo [DNT]"] = {
1234797,
1235021,
1235276,
1235427,
1235660,
1235990,
1236757,
1247599,
1261422,
1261429,
1261437,
},
["[DNT] Phase Transition - Pt 02b - Teleport"] = {
1234798,
},
["[DNT] Phase Transition - Pt 03a - Maintain Vehicle Summon"] = {
1234799,
},
["[DNT] Phase Transition - Pt 03b - Vehicle Summon"] = {
1234801,
},
["Cólera de la ciénaga"] = {
1234810,
},
["Trepador del Vacío sañoso"] = {
1234820,
1234821,
},
["Ixthal el Observadorín"] = {
1234822,
},
["Follow Trail 02 (DNT)"] = {
1234828,
},
["Cancel Scene 02 (DNT)"] = {
1234829,
},
["[DNT] Salhadaar Random Lines"] = {
1234830,
},
["Housing - Carry Fish Basket"] = {
1234832,
},
["Follow Trail 03 (DNT)"] = {
1234837,
},
["Cancel Scene 03 (DNT)"] = {
1234838,
},
["[DNT] Warp Stalker Clone"] = {
1234844,
},
["Carrerilla siembraluz"] = {
1234850,
1234851,
1234858,
1235373,
1235542,
1235546,
},
["Sifón de gravedad"] = {
1234853,
1234919,
1234920,
1234923,
},
["Aura insidiosa"] = {
1234855,
1250695,
},
["Destrero escalofriante de alma en pena"] = {
1234859,
},
["Devolver Luz"] = {
1234861,
},
["Control del Vacío"] = {
1234867,
1234868,
1234869,
1287503,
},
["Motivación de maná"] = {
1234871,
},
["[DNT] [AUTOGEN] Add Decor 1216 To Storage"] = {
1234873,
},
["[DNT] [AUTOGEN] Add Decor 1217 To Storage"] = {
1234874,
},
["[DNT] [AUTOGEN] Add Decor 1218 To Storage"] = {
1234875,
},
["[DNT] [AUTOGEN] Add Decor 1219 To Storage"] = {
1234876,
},
["[DNT] [AUTOGEN] Add Decor 1220 To Storage"] = {
1234877,
},
["[DNT] [AUTOGEN] Add Decor 1221 To Storage"] = {
1234878,
},
["[DNT] [AUTOGEN] Add Decor 1222 To Storage"] = {
1234879,
},
["[DNT] [AUTOGEN] Add Decor 1223 To Storage"] = {
1234880,
},
["[DNT] [AUTOGEN] Add Decor 1224 To Storage"] = {
1234881,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Fountain01.m2 - DUPLICATE do not use"] = {
1234882,
},
["[DNT] [AUTOGEN] Add Decor 1226 To Storage"] = {
1234883,
},
["[DNT] [AUTOGEN] Add Decor 1227 To Storage"] = {
1234884,
},
["[DNT] [AUTOGEN] Add Decor 1228 To Storage"] = {
1234885,
},
["[DNT] [AUTOGEN] Add Decor 1229 To Storage"] = {
1234886,
},
["[DNT] [AUTOGEN] Add Decor 1230 To Storage"] = {
1234887,
},
["Colapso del Nexo"] = {
1234906,
},
["Desgarro dimensional"] = {
1234907,
},
["[DNT] Traits Changed"] = {
1234909,
},
["[DNT] Phase Transition - Alleria - Jump Charge"] = {
1234911,
},
["Ranura de reliquia vil vacía"] = {
1234912,
},
["Ranura de reliquia de hierro vacía"] = {
1234913,
},
["Ranura de reliquia de fuego vacía"] = {
1234914,
},
["[DNT] Phase Transition Bunny Cosmetiic"] = {
1234916,
},
["El Vacío: creación"] = {
1234921,
1234925,
},
["Orden de arresto"] = {
1234922,
},
["[DNT]Grain Smash Aura Stacks"] = {
1234926,
1240476,
},
["Brewgarden - Cooking vehicle - Brew - Stove [DNT]"] = {
1234928,
1240475,
},
["Brewgarden - Cooking aura - Brew - Stove [DNT]"] = {
1234929,
1240474,
},
["[DNT] [AUTOGEN] Add Decor 1231 To Storage"] = {
1234930,
},
["[DNT] [AUTOGEN] Add Decor 1232 To Storage"] = {
1234931,
},
["[DNT] [AUTOGEN] Add Decor 1233 To Storage"] = {
1234932,
},
["[DNT] [AUTOGEN] Add Decor 1234 To Storage"] = {
1234933,
},
["[DNT] [AUTOGEN] Add Decor 1235 To Storage"] = {
1234934,
},
["[DNT] [AUTOGEN] Add Decor 1236 To Storage"] = {
1234935,
},
["Control de temperatura"] = {
1234938,
1240468,
},
["Esencia de garganta"] = {
1234939,
},
["Stove - Red [DNT]"] = {
1234943,
1240469,
},
["Stove - Yellow [DNT]"] = {
1234944,
1240470,
},
["Stove - Green [DNT]"] = {
1234945,
1240471,
},
["Presencia pútrida"] = {
1234947,
},
["Stove - Neutral / off [DNT]"] = {
1234950,
1240472,
},
["[DNT] I'm a Leader"] = {
1234953,
},
["[DNT] Arator Anim Replacement"] = {
1234956,
},
["[DNT] Arcane Javelin"] = {
1234966,
},
["Aumento de los etéreos"] = {
1234969,
},
["Cancel Unfriendly Skies [DNT]"] = {
1234970,
},
["Grrloc grandioso"] = {
1234971,
},
["[DNT] Work"] = {
1234974,
},
["[DNT] Run In Progress"] = {
1234982,
},
["[DNT] Summon Followers - Tourist (default)"] = {
1234986,
},
["Núcleo de Vacío diamantino"] = {
1234996,
1239221,
1239233,
1239234,
},
["Bind"] = {
1235008,
},
["[DNT] Legion Remix Start"] = {
1235009,
},
["Añadir una pizca de lúpulo"] = {
1235019,
1240484,
},
["[DNT] End Run"] = {
1235025,
1315703,
},
["Cosmetic Portal Back Piece [DNT]"] = {
1235036,
},
["Medidas ingeniosas"] = {
1235037,
1235065,
1235066,
1235067,
1235072,
1235075,
1235076,
1253185,
1253193,
1253194,
},
["Mano derecha roja"] = {
1235038,
},
["[DNT] Return to Sagehold"] = {
1235039,
},
["Leave NPE Confirm (DNT)"] = {
1235040,
},
["Play Movie, Load (DNT)"] = {
1235041,
1235059,
1238030,
1238031,
},
["Actitud inquebrantable"] = {
1235047,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Hoja con punta cubierta de ánima"] = {
1235055,
},
["Armadura contaminada por ánima"] = {
1235060,
},
["[DNT] Shatter Fates"] = {
1235069,
},
["Naval"] = {
1235081,
},
["Aguardar a la espera"] = {
1235091,
},
["[DNT] Ability Cover"] = {
1235098,
},
["Suministros rebosantes"] = {
1235105,
},
["[DNT]Soulfire Convergence"] = {
1235112,
1245008,
},
["Reshii planeador"] = {
1235114,
1238981,
1238982,
},
["Bramido potente"] = {
1235125,
1235127,
},
["Embate de púa de hueso"] = {
1235129,
1235192,
},
["Tremorraíz"] = {
1235131,
1235135,
1235142,
},
["Raíces emergentes"] = {
1235134,
},
["Garrote de guerra"] = {
1235144,
1235177,
1235199,
1276514,
},
["[DNT] [AUTOGEN] Add Decor 1241 To Storage"] = {
1235145,
},
["[DNT] [AUTOGEN] Add Decor 1242 To Storage"] = {
1235146,
},
["[DNT] [AUTOGEN] Add Decor 1243 To Storage"] = {
1235147,
},
["[DNT] [AUTOGEN] Add Decor 1244 To Storage"] = {
1235148,
},
["Manipular olvido"] = {
1235149,
},
["Glasses Test [DNT]"] = {
1235160,
},
["Start Conversation: Ch 2 Q01 Innkeeper [DNT]"] = {
1235166,
},
["Invocar cangrejos de la Tierra Enraizada"] = {
1235168,
},
["1237974"] = {
1235169,
},
["Bendición de Jan'alai"] = {
1235170,
1235186,
1235508,
},
["Crecimiento ancestral"] = {
1235171,
1235175,
},
["Cangrejo de raíz"] = {
1235172,
},
["[DNT] Light Barrier Aura"] = {
1235174,
},
["Estado etéreo"] = {
1235176,
},
["Golpeado por el Vacío"] = {
1235182,
},
["Abandonar vehículo (0,3 s)"] = {
1235184,
},
["<DNT> Fire Particles"] = {
1235185,
},
["Entrada de maná"] = {
1235189,
1235191,
1235222,
1235223,
1235233,
1235235,
1247156,
},
["Tracking Aura - Participating In Scenario [DNT]"] = {
1235194,
1240297,
},
["[DNT] Ethereal Sparks"] = {
1235195,
},
["Añadir alfombra élfica circular"] = {
1235196,
},
["Añadir alfombra élfica rectangular"] = {
1235197,
},
["[DNT] [AUTOGEN] Add Decor 1247 To Storage"] = {
1235198,
},
["Cometa del Vacío"] = {
1235200,
1235201,
1235202,
1249141,
1270866,
1270868,
1270869,
},
["[DNT] Warping Wise Teleport"] = {
1235215,
1251219,
1251220,
1251221,
1251222,
1251223,
1251224,
1251225,
1251226,
1251227,
},
["Abrazo de vinculador de almas"] = {
1235218,
1235425,
1235633,
},
["[DNT] Landing Slowfall"] = {
1235220,
},
["Filamento de anomalía"] = {
1235221,
1235238,
1235239,
1235485,
},
["Marca de ira incesante"] = {
1235225,
1235946,
},
["Invocar anomalía de pescador"] = {
1235228,
},
["Inicio de disolver Vacío cósmico"] = {
1235229,
},
["Paquete de aventurero sorpresa de Khaz Algar"] = {
1235243,
},
["Start Conversation: Q02 Quest Accept [DNT]"] = {
1235247,
},
["<DNT> Target of Halazzi"] = {
1235248,
1235588,
},
["Golpe de lince"] = {
1235250,
},
["Carga de fase"] = {
1235256,
1235259,
1235260,
1235267,
1235268,
1235269,
1235281,
},
["Indumentaria: Atuendo profético de gran maestro"] = {
1235265,
},
["Alaridos de un cielo olvidado"] = {
1235272,
},
["[DNT] Falling"] = {
1235274,
1235275,
1320228,
},
["Indumentaria: Atuendo profundo de gran maestro"] = {
1235277,
},
["Indumentaria: Atuendo real de gran maestro"] = {
1235280,
},
["Indumentaria: Atuendo de humo de gran maestro"] = {
1235282,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] [AUTOGEN] Add Decor 1251 To Storage"] = {
1235287,
},
["Añadir rueda hidráulica tauren"] = {
1235288,
},
["[DNT] Frayed Thread Burst"] = {
1235289,
},
["Simulacro de fabricación"] = {
1235290,
},
["Bag of Brewfest Merchandise [PH]"] = {
1235292,
1235293,
1235294,
1266436,
1266437,
1266438,
},
["[DNT] Void Portal"] = {
1235295,
1237041,
1239565,
},
["Espinas Drust"] = {
1235297,
1235298,
1242781,
1242791,
},
["Purgado de Dalaran"] = {
1235300,
},
["Sentimiento de culpa"] = {
1235301,
1269937,
},
["Puerta umbría"] = {
1235302,
1235463,
1235466,
1235467,
},
["Abrazo de la Presagista"] = {
1235303,
1235468,
1243348,
},
["[DNT] Bugfix Spell"] = {
1235309,
1235311,
},
["Tubo de escape"] = {
1235313,
},
["Servir sopa"] = {
1235314,
1240306,
},
["Servir pretzel"] = {
1235315,
1235668,
1240303,
1240545,
},
["El cliente quiere sopa"] = {
1235319,
1240308,
},
["El cliente quiere un pretzel"] = {
1235323,
1235667,
1240309,
1240544,
},
["Floración de acuario"] = {
1235333,
},
["Phase Transition None"] = {
1235338,
},
["Hagar Stay Awhile Heard [DNT]"] = {
1235350,
},
["RP Chat Bubble on Hagar [DNT]"] = {
1235352,
},
["Sigilo de la caza cósmica"] = {
1235360,
},
["Indicador de misión - Mapa de elección de zona"] = {
1235365,
},
["Prisión cósmica"] = {
1235370,
},
["Llevando un fragmento de Beledar"] = {
1235374,
},
["[DNT] Conditional Test"] = {
1235375,
},
["[DNT] Treasure Spawn"] = {
1235376,
1235377,
1269523,
1269524,
},
["Recompensa por paciencia"] = {
1235378,
1269521,
},
["[DNT] Patiently Rewarded"] = {
1235380,
1269522,
},
["[DNT] Test Cancel"] = {
1235381,
},
["Latigazo místico de Naazindhri"] = {
1235387,
1239809,
1239810,
},
["Ethereal Seamless Transfer Screen Effect (DNT)"] = {
1235389,
1249575,
},
["Alcance umbrío"] = {
1235397,
},
["Efectos visuales desvinculados"] = {
1235398,
},
["Muñeco de nieve jubiloso"] = {
1235401,
},
["Atravesado por una púa de hueso"] = {
1235405,
},
["Invocar regalo"] = {
1235406,
},
["Gracia reshii"] = {
1235409,
1254904,
1254905,
1254906,
},
["Silkworm Phase Transition Trigger [DNT]"] = {
1235410,
},
["Colocar estrella polar"] = {
1235412,
},
["Invocar regalo con travesura"] = {
1235417,
},
["Silkworm Body Anim Override [DNT]"] = {
1235418,
},
["Fuente de la Oscuridad"] = {
1235419,
},
["[DNT] [AUTOGEN] Add Decor 1255 To Storage"] = {
1235428,
},
["[DNT] [AUTOGEN] Add Decor 1256 To Storage"] = {
1235429,
},
["[DNT] [AUTOGEN] Add Decor 1257 To Storage"] = {
1235430,
},
["Añadir mesa rectangular de Minahonda"] = {
1235431,
},
["[DNT] [AUTOGEN] Add Decor 1259 To Storage"] = {
1235432,
},
["[DNT] [AUTOGEN] Add Decor 1260 To Storage"] = {
1235433,
},
["[DNT] [AUTOGEN] Add Decor 1261 To Storage"] = {
1235434,
},
["[DNT] [AUTOGEN] Add Decor 1262 To Storage"] = {
1235435,
},
["[DNT] [AUTOGEN] Add Decor 1263 To Storage"] = {
1235436,
},
["[DNT] [AUTOGEN] Add Decor 1264 To Storage"] = {
1235437,
},
["[DNT] [AUTOGEN] Add Decor 1265 To Storage"] = {
1235438,
},
["[DNT] [AUTOGEN] Add Decor 1266 To Storage"] = {
1235439,
},
["Añadir escritorio ostentoso de jefe de cártel"] = {
1235440,
},
["[DNT] [AUTOGEN] Add Decor 1268 To Storage"] = {
1235441,
},
["[DNT] [AUTOGEN] Add Decor 1269 To Storage"] = {
1235442,
},
["[DNT] [AUTOGEN] Add Decor 1270 To Storage"] = {
1235443,
},
["[DNT] [AUTOGEN] Add Decor 1271 To Storage"] = {
1235444,
},
["[DNT] [AUTOGEN] Add Decor 1272 To Storage"] = {
1235445,
},
["Añadir alfombra de piel de zhebra"] = {
1235446,
1310965,
},
["[DNT] [AUTOGEN] Add Decor 1274 To Storage"] = {
1235447,
},
["[DNT] [AUTOGEN] Add Decor 1275 To Storage"] = {
1235448,
},
["[DNT] [AUTOGEN] Add Decor 1276 To Storage"] = {
1235449,
},
["[DNT] [AUTOGEN] Add Decor 1277 To Storage"] = {
1235450,
},
["[DNT] [AUTOGEN] Add Decor 1278 To Storage"] = {
1235451,
},
["[DNT] [AUTOGEN] Add Decor 1279 To Storage"] = {
1235452,
},
["Añadir cofre de madera reforzado"] = {
1235453,
},
["Añadir alfombra tejida tauren"] = {
1235454,
},
["Añadir alfombra del Alto de los Ancestros"] = {
1235455,
},
["Añadir cortinas de Lunargenta atadas a la izquierda"] = {
1235456,
},
["Añadir cortinas de Lunargenta atadas a la derecha"] = {
1235457,
},
["Trigger for Liadrin Moment [DNT]"] = {
1235458,
},
["Trigger for Shandris Moment [DNT]"] = {
1235459,
},
["Trigger for Thalyssra Moment [DNT]"] = {
1235460,
},
["Trigger for Umbric Moment [DNT]"] = {
1235461,
},
["Void Beam to Arator + Umbric [DNT]"] = {
1235462,
},
["Depositar cerveza"] = {
1235475,
1236298,
1240541,
1240543,
},
["Cerveza"] = {
1235477,
1236299,
1240540,
1240542,
},
["Depositar sopa"] = {
1235478,
1236295,
1240516,
1240518,
},
["Sopa"] = {
1235479,
1236296,
1240517,
1240519,
},
["[DNT] Dummy Aura - Soup Obtained"] = {
1235480,
1240305,
},
["[DNT] Dummy Aura - Pretzel Obtained"] = {
1235481,
1235669,
1240304,
1240547,
},
["Depositar pretzel"] = {
1235482,
1236218,
1240520,
1240523,
},
["Pretzel"] = {
1235483,
1236219,
1240521,
1240522,
},
["Fruslería de floración"] = {
1235484,
},
["Brewgarden Completed [DNT]"] = {
1235489,
1239873,
},
["Chorro astrofísico"] = {
1235490,
1235491,
1237089,
1237097,
1237098,
},
["[DNT] Remix Intro Complete"] = {
1235495,
},
["Ocultarse en arbusto"] = {
1235496,
},
["Núcleo del Devoratodo"] = {
1235500,
1236691,
},
["Seamless Transfer (DNT)"] = {
1235501,
1235502,
},
["<DNT> Jan'alai visibility"] = {
1235505,
},
["Copas espesas"] = {
1235509,
1265395,
},
["Águila Monte Alto nevada"] = {
1235513,
},
["[DNT] [AUTOGEN] Add Decor 1286 To Storage"] = {
1235515,
},
["[DNT] [AUTOGEN] Add Decor 1287 To Storage"] = {
1235516,
},
["[DNT] [AUTOGEN] Add Decor 1288 To Storage"] = {
1235517,
},
["[DNT] [AUTOGEN] Add Decor 1289 To Storage"] = {
1235518,
},
["[DNT] [AUTOGEN] Add Decor 1290 To Storage"] = {
1235519,
},
["[DNT] [AUTOGEN] Add Decor 1291 To Storage"] = {
1235520,
},
["Añadir molino de viento tauren"] = {
1235521,
},
["[DNT] [AUTOGEN] Add Decor 1293 To Storage"] = {
1235522,
},
["[DNT] [AUTOGEN] Add Decor 1294 To Storage"] = {
1235523,
},
["[DNT] [AUTOGEN] Add Decor 1295 To Storage"] = {
1235524,
},
["[DNT] [AUTOGEN] Add Decor 1296 To Storage"] = {
1235525,
},
["[DNT] [AUTOGEN] Add Decor 1297 To Storage"] = {
1235526,
},
["Marca de vesania"] = {
1235527,
},
["Añadiendo lúpulo"] = {
1235528,
1235547,
1240483,
1240488,
},
["Dejar de añadir lúpulo"] = {
1235532,
1240486,
},
["[DNT] Devour Broker"] = {
1235533,
1235558,
1235559,
},
["Stacks of Hops [DNT]"] = {
1235534,
1240485,
},
["Modulación de fase"] = {
1235535,
1235578,
1235580,
1246807,
1249482,
1249679,
},
["Añadir un poco de lúpulo"] = {
1235540,
1240493,
},
["Ajuste de fase"] = {
1235541,
1235543,
1235573,
1235575,
1246329,
},
["Tormento glacial"] = {
1235548,
1235549,
},
["Hendidura"] = {
1235552,
1235554,
1235555,
},
["Proyector pérfido"] = {
1235557,
1235566,
1244444,
1244636,
},
["Select Chip [DNT]"] = {
1235560,
},
["Select Candy [DNT]"] = {
1235561,
},
["Reset Selection [DNT]"] = {
1235562,
},
["Haz de floración de Luz"] = {
1235564,
1235574,
1235577,
},
["Phase Conduit - Phase"] = {
1235569,
},
["Portal al distrito residencial de la Horda"] = {
1235590,
1288632,
},
["Portal al distrito residencial de la Alianza"] = {
1235595,
1288631,
},
["Bendición de Akil'zon"] = {
1235600,
1235602,
1235605,
},
["Trigger for Lor'themar Moment [DNT]"] = {
1235603,
},
["Canalizando el poderío de Akil'zon"] = {
1235609,
},
["[DNT] Broker Glow"] = {
1235612,
},
["Cacería implacable"] = {
1235614,
},
["Descarga de Luz"] = {
1235616,
1238063,
1263697,
},
["Canalizando el poderío de Halazzi"] = {
1235618,
},
["Canalizando el poderío de Jan'alai"] = {
1235619,
},
["Erupción de singularidad"] = {
1235622,
1235624,
1235631,
},
["Borrasca enfurecida"] = {
1235623,
1235625,
1235635,
1235638,
1235641,
1270809,
1296649,
},
["Ojo negro"] = {
1235630,
1236654,
},
["Cosmetic Boxes [DNT]"] = {
1235637,
1235661,
1236665,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Sound Squisher"] = {
1235639,
},
["Hojaespina"] = {
1235640,
1235642,
1235865,
1238066,
1238071,
1238076,
1261276,
1261301,
},
["[DNT] [AUTOGEN] Add Decor 1307 To Storage"] = {
1235647,
},
["[DNT] [AUTOGEN] Add Decor 1308 To Storage"] = {
1235648,
},
["[DNT] [AUTOGEN] Add Decor 1309 To Storage"] = {
1235649,
},
["[DNT] [AUTOGEN] Add Decor 1310 To Storage"] = {
1235650,
},
["[DNT] [AUTOGEN] Add Decor 1311 To Storage"] = {
1235651,
},
["[DNT] [AUTOGEN] Add Decor 1312 To Storage"] = {
1235652,
},
["[DNT] [AUTOGEN] Add Decor 1313 To Storage"] = {
1235653,
},
["[DNT] [AUTOGEN] Add Decor 1314 To Storage"] = {
1235654,
},
["[DNT] [AUTOGEN] Add Decor 1315 To Storage"] = {
1235655,
},
["Fanatismo cegador"] = {
1235659,
},
["[DNT] Guide"] = {
1235662,
},
["Alliance Wagon Decoration [DNT]"] = {
1235663,
},
["Soltar pretzel"] = {
1235671,
1236300,
1240546,
},
["Serving Tutorial - Plate Visual [DNT]"] = {
1235672,
},
["Mundo roto"] = {
1235674,
1236617,
1237080,
1238165,
1238303,
1242647,
1242650,
},
["[DNT] Space Weather"] = {
1235676,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static, Large (Hufton)"] = {
1235679,
},
["Gloria de la cacería interminable"] = {
1235683,
1235685,
},
["Presencia de domanaar"] = {
1235686,
1235691,
},
["[DNT] Dummy Aura - Pretzel Cooking Table"] = {
1235687,
1240502,
},
["Fatiga de domanaar"] = {
1235688,
},
["Phase Diving - Tutorial - On Quest Accept - Event"] = {
1235690,
},
["Indumentaria: Colección emplumada del archimago"] = {
1235693,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Indumentaria: Colección emplumada del profeta"] = {
1235696,
},
["Ajustar energía a un 10%"] = {
1235701,
},
["Anuncio de carga"] = {
1235709,
},
["Amasar la masa"] = {
1235710,
},
["Dejar de amasar la masa"] = {
1235711,
},
["[DNT] [AUTOGEN] Add Decor 1317 To Storage"] = {
1235712,
},
["[DNT] [AUTOGEN] Add Decor 1318 To Storage"] = {
1235713,
},
["[DNT] [AUTOGEN] Add Decor 1319 To Storage"] = {
1235714,
},
["[DNT] [AUTOGEN] Add Decor 1320 To Storage"] = {
1235715,
},
["[DNT] [AUTOGEN] Add Decor 1321 To Storage"] = {
1235716,
},
["[DNT] [AUTOGEN] Add Decor 1322 To Storage"] = {
1235717,
},
["[DNT] [AUTOGEN] Add Decor 1323 To Storage"] = {
1235718,
},
["[DNT] [AUTOGEN] Add Decor 1324 To Storage"] = {
1235719,
},
["[DNT] [AUTOGEN] Add Decor 1325 To Storage"] = {
1235720,
},
["[DNT] [AUTOGEN] Add Decor 1326 To Storage"] = {
1235721,
},
["La Nada"] = {
1235722,
1235746,
1235747,
},
["[DNT] [AUTOGEN] Add Decor 1327 To Storage"] = {
1235723,
},
["[DNT] [AUTOGEN] Add Decor 1328 To Storage"] = {
1235724,
},
["Añadir canapé acolchado elegante"] = {
1235725,
},
["Adding Hops [DNT]"] = {
1235727,
},
["Atiborrado de Luz"] = {
1235729,
},
["Orweyna Stay Awhile Heard [DNT]"] = {
1235732,
},
["Caído del asteroide"] = {
1235740,
1235742,
},
["Magister Token Turn-In [DNT]"] = {
1235741,
},
["Crecimiento de flor de Luz"] = {
1235751,
1235752,
},
["Blood Knight Token Turn-In [DNT]"] = {
1235753,
},
["Farstrider Token Turn-In [DNT]"] = {
1235754,
},
["Shadow Token Turn-In [DNT]"] = {
1235755,
},
["Tablero profético de gran maestro"] = {
1235756,
},
["Presión galáctica"] = {
1235757,
1235760,
1235761,
1235776,
1235813,
},
["[DNT] Loot"] = {
1235758,
1295268,
},
["Tablero profundo de gran maestro"] = {
1235763,
},
["Arcane Bombardment - Ping Bridge Enemy [DNT]"] = {
1235768,
},
["Pilón etérico"] = {
1235778,
1235780,
1235821,
1235835,
},
["Añadir un puñado de lúpulo"] = {
1235781,
1240494,
},
["Púa gélida rompedora"] = {
1235783,
1235786,
1235792,
1235795,
},
["Injertado con sombra"] = {
1235785,
1280558,
1281835,
1281836,
1281844,
1281848,
1281849,
1281853,
1281885,
1281886,
1281888,
1281889,
1281890,
1281891,
1281896,
1281899,
1281902,
1281903,
1281953,
1281956,
1281958,
1287191,
1287221,
1294504,
1310314,
},
["[DNT]Generic Power Bar Color - Revendreth/Anima"] = {
1235789,
},
["11.2 Delves - Kobolds01 - V04 - Funny Candle: Cancel Aura (Hufton)"] = {
1235791,
},
["[DNT] Defeat Devourers"] = {
1235794,
},
["Falla de plasma"] = {
1235798,
},
["Anillo de defensa"] = {
1235799,
},
["Vitalidad Arcana"] = {
1235801,
1235804,
},
["Tablero real de gran maestro"] = {
1235803,
},
["Tablero de humo de gran maestro"] = {
1235806,
},
["Tierra agostada por la Luz"] = {
1235814,
1235828,
},
["Destrero grotesco de los Renegados"] = {
1235817,
},
["Destrero de alma en pena gemebunda"] = {
1235819,
},
["Trotador maldito por la fe"] = {
1235820,
},
["Add Load Need [DNT]"] = {
1235824,
},
["Runa de Polimorfia"] = {
1235825,
1235830,
},
["Embozo del invierno"] = {
1235829,
},
["Posición de defensa"] = {
1235831,
},
["Comandar escuadrón"] = {
1235843,
1237036,
1237081,
1252613,
1260745,
1261393,
1261395,
},
["Amasar"] = {
1235845,
1240514,
},
["Amasar masa"] = {
1235846,
1240507,
},
["[DNT] Dummy Aura - Kneading complete"] = {
1235847,
1240506,
},
["Antorcha de morador del páramo"] = {
1235848,
},
["[DNT] Sleep"] = {
1235850,
1235855,
1319415,
},
["[DNT] SitGround"] = {
1235852,
},
["Añadir sal"] = {
1235857,
1240505,
},
["Cocinar la masa"] = {
1235860,
1240504,
},
["Despliegue de defensas"] = {
1235861,
1236102,
1236104,
1236106,
1236107,
1244474,
1246183,
1246186,
1246188,
1246191,
1246192,
1246193,
1246194,
1246195,
1246196,
1246197,
1246198,
1246199,
1246200,
1246201,
1248298,
1248299,
1248300,
1248301,
1248302,
1251496,
1251521,
1251527,
1272166,
1272167,
1272168,
1272169,
1272170,
1272171,
1272172,
1272173,
1272174,
1272456,
1272457,
1272465,
1272467,
1272469,
1272470,
1272697,
1272738,
1272740,
1272759,
1272760,
1282442,
},
["[DNT] - Destroy Item & remove auras - Pretzel Bag"] = {
1235863,
1240503,
},
["Removiendo la olla"] = {
1235866,
1235867,
1240525,
1240529,
},
["Dejar de remover"] = {
1235868,
1240535,
},
["Caos rezumante"] = {
1235872,
1235874,
1235876,
},
["Stacks of Stirs [DNT]"] = {
1235873,
1240524,
},
["Remover en el sentido opuesto a las agujas del reloj"] = {
1235875,
1240526,
},
["[DNT] Dummy Aura - Blue"] = {
1235877,
1240527,
},
["[DNT] Dummy Aura - Red"] = {
1235878,
1240528,
},
["Encolerizado"] = {
1235879,
},
["Remover en el sentido de las agujas del reloj"] = {
1235881,
1240534,
},
["[DNT] Artifact Choice Simulacrum Conversation"] = {
1235933,
},
["Condensed Void Energy [DNT]"] = {
1235942,
},
["[DNT] Lobotomize Followers"] = {
1235947,
},
["Cancel Condensed Void Energy [DNT]"] = {
1235953,
},
["Mage Spellslinger 11.2 Class Set 2pc"] = {
1235959,
},
["Void Lure EAB - For Boss Summon [DNT]"] = {
1235961,
},
["Mage Sunfury 11.2 Class Set 2pc"] = {
1235962,
},
["Mage Frostfire 11.2 Class Set 2pc"] = {
1235963,
},
["Mage Spellslinger 11.2 Class Set 4pc"] = {
1235964,
},
["Mage Sunfury 11.2 Class Set 4pc"] = {
1235965,
},
["Mage Frostfire 11.2 Class Set 4pc"] = {
1235966,
},
["Barricada de Luz"] = {
1235968,
1244096,
},
["Barrera de Vacío vengativa"] = {
1235973,
},
["Meter perro en la cesta"] = {
1235978,
},
["Temblor de pantalla (todo en 40 m)"] = {
1235979,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Dome - Sound Squisher"] = {
1235984,
1329330,
1329371,
1329377,
},
["Contrato: El Fideicomiso de K'aresh"] = {
1235985,
1235987,
1235988,
1236170,
},
["Encantar torso: Marca de Nalorakk"] = {
1236054,
},
["Encantar yelmo: Maleficio de parasitismo"] = {
1236055,
},
["Encantar yelmo: Maleficio de parasitismo potenciado"] = {
1236056,
},
["Encantar botas: Destreza de lince"] = {
1236057,
},
["Encantar anillo: Maestría Amani"] = {
1236058,
},
["Encantar anillo: Ojos del águila"] = {
1236059,
},
["Encantar anillo: Maestría de Zul'jin"] = {
1236060,
},
["Encantar hombros: Vuelo del águila"] = {
1236061,
},
["Encantar hombros: Presteza de Akil'zon"] = {
1236062,
},
["Encantar herramienta: Percepción Amani"] = {
1236063,
},
["Encantar herramienta: Ingenio Amani"] = {
1236064,
},
["Encantar arma: Fuerza de Halazzi"] = {
1236065,
},
["Encantar arma: Precisión de Jan'alai"] = {
1236066,
},
["Encantar arma: Ira de rabioso"] = {
1236067,
},
["Encantar torso: Marca del celador de raíces"] = {
1236068,
},
["Encantar torso: Marca del alma-mundo"] = {
1236069,
},
["Encantar yelmo: Bendición de velocidad"] = {
1236070,
},
["Encantar yelmo: Bendición de velocidad potenciada"] = {
1236071,
},
["Encantar botas: Raíces de Shaladrassil"] = {
1236072,
},
["Encantar anillo: Cólera de la Naturaleza"] = {
1236073,
},
["Encantar anillo: Furia de la Naturaleza"] = {
1236074,
},
["Encantar hombros: Gracia de la Naturaleza"] = {
1236075,
},
["Encantar hombros: Gracia de Amirdrassil"] = {
1236076,
},
["Encantar herramienta: Sutileza haranir"] = {
1236077,
},
["Encantar herramienta: Multifabricación haranir"] = {
1236078,
},
["Encantar arma: Cuna del alma-mundo"] = {
1236079,
},
["Encantar arma: Égida del alma-mundo"] = {
1236080,
},
["Encantar arma: Tenacidad del alma-mundo"] = {
1236081,
},
["Encantar torso: Marca del magister"] = {
1236082,
},
["Encantar yelmo: Runa de evasión"] = {
1236083,
},
["Encantar yelmo: Runa de evasión potenciada"] = {
1236084,
},
["Encantar botas: Cacería de errante"] = {
1236085,
},
["Encantar anillo: Celeridad thalassiana"] = {
1236086,
},
["Encantar anillo: Versatilidad thalassiana"] = {
1236087,
},
["Encantar anillo: Prontitud de Lunargenta"] = {
1236088,
},
["Encantar anillo: Tenacidad de Lunargenta"] = {
1236089,
},
["Encantar hombros: Recuperación thalassiana"] = {
1236090,
},
["Encantar hombros: Alivio de Lunargenta"] = {
1236091,
},
["Encantar herramienta: Destreza sin'dorei"] = {
1236092,
},
["Encantar herramienta: Inventiva ren'dorei"] = {
1236093,
},
["Encantar arma: Llamas de los sin'dorei"] = {
1236094,
},
["Encantar arma: Agudeza de los ren'dorei"] = {
1236095,
},
["Desplegar defensas"] = {
1236096,
1236113,
1236114,
1236117,
},
["Encantar arma: Maestría Arcana"] = {
1236097,
},
["Adorno ilusorio: Luz floreciente"] = {
1236098,
1236743,
1291455,
1291459,
},
["Adorno ilusorio: Abrazo de la Naturaleza"] = {
1236099,
1236744,
1291464,
1291466,
},
["Adorno ilusorio: Tocado por el Vacío"] = {
1236100,
1236745,
1291460,
1291465,
},
["Relámpagos cargados"] = {
1236108,
1236109,
1236110,
1241244,
},
["Descargas cauterizadoras"] = {
1236115,
1236118,
1236122,
1241245,
},
["[DNT] - Destroy Item & remove auras - Soup Bag"] = {
1236120,
1236293,
1240531,
1240532,
},
["Cadena crítica"] = {
1236123,
1236142,
1236272,
1241246,
},
["Ráfaga de chispas"] = {
1236124,
1236144,
1236273,
1236936,
1241251,
},
["Eyección de alma"] = {
1236127,
},
["Corriente eléctrica"] = {
1236129,
1236148,
1236276,
1236937,
1236961,
1241243,
},
["Lenguas de Santuario"] = {
1236133,
},
["Light Portal Visual [DNT]"] = {
1236171,
},
["Entrega de semilla"] = {
1236180,
},
["Runa de Fuerza explosiva"] = {
1236192,
1236201,
},
["Brewgarden Cooking Tutorial Ingredient removal - pretzel [DNT]"] = {
1236195,
1240511,
},
["Brewgarden Cooking Tutorial Ingredient removal - soup [DNT]"] = {
1236197,
1240512,
},
["Brewgarden Cooking Tutorial Ingredient removal - brew [DNT]"] = {
1236198,
1240513,
},
["Character Set Up (DNT)"] = {
1236208,
},
["Ride Wagon [DNT]"] = {
1236210,
},
["Vuelo galáctico"] = {
1236213,
1236230,
1239538,
1252823,
1260268,
1260355,
},
["Alleria Brisaveloz"] = {
1236216,
1241842,
1279163,
1279170,
1279171,
1282498,
},
["Repulsor Arcano"] = {
1236228,
1236229,
},
["Distorsión temporal inferior"] = {
1236231,
1260277,
},
["Salto rompedunas"] = {
1236244,
1236247,
1236251,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Rowboat01.m2"] = {
1236248,
},
["Añadir mesa elegante rectangular"] = {
1236249,
},
["Death Knight Deathbringer 11.2 Class Set 2pc"] = {
1236253,
},
["Death Knight Deathbringer 11.2 Class Set 4pc"] = {
1236254,
1236992,
},
["Cuchilla vorpal"] = {
1236256,
},
["Death Knight San'layn 11.2 Class Set 2pc"] = {
1236259,
},
["Death Knight San'layn 11.2 Class Set 4pc"] = {
1236260,
},
["Dragón nimbo erudito de Shaohao"] = {
1236262,
},
["Resbalando y deslizándose"] = {
1236274,
},
["Step 3 Cancel Auras for Boss Fight [DNT]"] = {
1236288,
1252660,
},
["Cólera de la ventisca"] = {
1236289,
1236323,
},
["Soltar sopa"] = {
1236301,
},
["Kill Credit - puzzle 1 - solved [DNT]"] = {
1236303,
},
["Indumentaria: Atuendo de contrabandista de los Gobernalle"] = {
1236309,
},
["[DNT] Dummy Spell"] = {
1236316,
1237358,
1240495,
1240536,
1287361,
1294128,
1294129,
1294247,
},
["Apply RPE Walking (DNT)"] = {
1236321,
},
["Runa de Estasis"] = {
1236322,
1236575,
},
["Canalizando el poderío de Nalorakk"] = {
1236325,
},
["Ver siguiente aventura"] = {
1236329,
1258142,
},
["Druid Druid of the Claw 11.2 Class Set 4pc"] = {
1236330,
},
["Druid Druid of the Claw 11.2 Class Set 2pc"] = {
1236331,
},
["Druid Elune's Chosen 11.2 Class Set 2pc"] = {
1236332,
},
["Druid Elune's Chosen 11.2 Class Set 4pc"] = {
1236333,
},
["Druid Keeper of the Grove 11.2 Class Set 2pc"] = {
1236334,
},
["Druid Keeper of the Grove 11.2 Class Set 4pc"] = {
1236336,
},
["Druid Wildstalker 11.2 Class Set 2pc"] = {
1236337,
},
["Druid Wildstalker 11.2 Class Set 4pc"] = {
1236338,
},
["[DNT]Frost Cosmetic Missiles"] = {
1236341,
1236344,
},
["Preparando el golpe"] = {
1236342,
},
["Gancho del detective del puerto"] = {
1236346,
},
["Bendición de Nalorakk"] = {
1236349,
1236351,
},
["Void Power Shard Released Visuals - COSMETIC"] = {
1236350,
1237242,
},
["Q04a - Distance Tracker (Periodic)/Detector Quest - Area Aura [DNT]"] = {
1236352,
},
["Death Knight Rider of the Apocalypse 11.2 Class Set 2pc"] = {
1236355,
},
["Death Knight Rider of the Apocalypse 11.2 Class Set 4pc"] = {
1236356,
},
["Demon Hunter Aldrachi Reaver 11.2 Class Set 2pc"] = {
1236358,
},
["Demon Hunter Aldrachi Reaver 11.2 Class Set 4pc"] = {
1236360,
},
["Demon Hunter Fel-Scarred 11.2 Class Set 2pc"] = {
1236361,
},
["Demon Hunter Fel-Scarred 11.2 Class Set 4pc"] = {
1236362,
},
["Evoker Flameshaper 11.2 Class Set 2pc"] = {
1236364,
},
["Evoker Flameshaper 11.2 Class Set 4pc"] = {
1236365,
},
["Evoker Scalecommander 11.2 Class Set 2pc"] = {
1236366,
1237201,
},
["Evoker Scalecommander 11.2 Class Set 4pc"] = {
1236367,
},
["Evoker Chronowarden 11.2 Class Set 2pc"] = {
1236368,
},
["Evoker Chronowarden 11.2 Class Set 4pc"] = {
1236369,
},
["Hunter Dark Ranger 11.2 Class Set 2pc"] = {
1236370,
},
["Hunter Dark Ranger 11.2 Class Set 4pc"] = {
1236371,
},
["Hunter Pack Leader 11.2 Class Set 2pc"] = {
1236372,
},
["Hunter Pack Leader 11.2 Class Set 4pc"] = {
1236373,
},
["Hunter Sentinel 11.2 Class Set 2pc"] = {
1236374,
},
["Hunter Sentinel 11.2 Class Set 4pc"] = {
1236375,
},
["Monk Master of Harmony 11.2 Class Set 2pc"] = {
1236377,
},
["Monk Master of Harmony 11.2 Class Set 4pc"] = {
1236378,
},
["Monk Shado-Pan 11.2 Class Set 2pc"] = {
1236379,
},
["Monk Shado-Pan 11.2 Class Set 4pc"] = {
1236380,
},
["Monk Conduit of the Celestials 11.2 Class Set 2pc"] = {
1236381,
},
["Monk Conduit of the Celestials 11.2 Class Set 4pc"] = {
1236382,
},
["Paladin Herald of the Sun 11.2 Class Set 2pc"] = {
1236383,
},
["Paladin Herald of the Sun 11.2 Class Set 4pc"] = {
1236384,
},
["Renovar aliado"] = {
1236386,
},
["Protección de barrera"] = {
1236388,
1236561,
},
["Paladin Lightsmith 11.2 Class Set 2pc"] = {
1236389,
},
["Paladin Lightsmith 11.2 Class Set 4pc"] = {
1236390,
},
["Paladin Templar 11.2 Class Set 2pc"] = {
1236391,
},
["Paladin Templar 11.2 Class Set 4pc"] = {
1236392,
},
["Priest Oracle 11.2 Class Set 2pc"] = {
1236394,
},
["Priest Oracle 11.2 Class Set 4pc"] = {
1236395,
},
["Priest Voidweaver 11.2 Class Set 2pc"] = {
1236396,
},
["Priest Voidweaver 11.2 Class Set 4pc"] = {
1236397,
},
["Priest Archon 11.2 Class Set 2pc"] = {
1236398,
},
["Priest Archon 11.2 Class Set 4pc"] = {
1236399,
},
["Rogue Deathstalker 11.2 Class Set 2pc"] = {
1236400,
},
["Rogue Deathstalker 11.2 Class Set 4pc"] = {
1236401,
},
["Rogue Fatebound 11.2 Class Set 2pc"] = {
1236402,
},
["Rogue Fatebound 11.2 Class Set 4pc"] = {
1236403,
},
["Rogue Trickster 11.2 Class Set 2pc"] = {
1236404,
},
["Rogue Trickster 11.2 Class Set 4pc"] = {
1236405,
},
["Shaman Farseer 11.2 Class Set 2pc"] = {
1236406,
1238285,
},
["Shaman Farseer 11.2 Class Set 4pc"] = {
1236407,
},
["Shaman Stormbringer 11.2 Class Set 2pc"] = {
1236408,
},
["Shaman Stormbringer 11.2 Class Set 4pc"] = {
1236409,
1238156,
},
["Shaman Totemic 11.2 Class Set 2pc"] = {
1236410,
},
["Shaman Totemic 11.2 Class Set 4pc"] = {
1236411,
},
["Warlock Hellcaller 11.2 Class Set 2pc"] = {
1236413,
},
["Warlock Hellcaller 11.2 Class Set 4pc"] = {
1236414,
},
["Warlock Soul Harvester 11.2 Class Set 2pc"] = {
1236415,
},
["Warlock Soul Harvester 11.2 Class Set 4pc"] = {
1236416,
},
["Warlock Diabolist 11.2 Class Set 2pc"] = {
1236417,
},
["Warlock Diabolist 11.2 Class Set 4pc"] = {
1236418,
},
["Warrior Colossus 11.2 Class Set 2pc"] = {
1236419,
},
["Warrior Colossus 11.2 Class Set 4pc"] = {
1236420,
},
["Warrior Mountain Thane 11.2 Class Set 2pc"] = {
1236421,
},
["Warrior Mountain Thane 11.2 Class Set 4pc"] = {
1236422,
},
["Warrior Slayer 11.2 Class Set 2pc"] = {
1236423,
},
["Warrior Slayer 11.2 Class Set 4pc"] = {
1236424,
},
["Encantamiento alegre - Haranir"] = {
1236464,
},
["Vara de cobre refulgente con runas"] = {
1236486,
},
["Vara de plata brillante con runas"] = {
1236487,
},
["Vara de torio deslumbrante con runas"] = {
1236488,
},
["Varita de tejehechizos thalassiano"] = {
1236489,
},
["Gran enfoque de magister"] = {
1236490,
},
["Aceite de fénix thalassiano"] = {
1236491,
1237006,
1237008,
},
["Aceite del alba"] = {
1236492,
1237001,
1237002,
1237014,
1237016,
},
["Filo encantado de contrabandista"] = {
1236493,
1237003,
1237004,
1237009,
1237010,
1237012,
1237013,
},
["Exhalación Cósmica"] = {
1236497,
1236548,
1251624,
},
["Ciudadela de Tormentarion"] = {
1236498,
},
["[DNT] [AUTOGEN] Add Decor 1351 To Storage"] = {
1236500,
},
["[DNT] [AUTOGEN] Add Decor 1352 To Storage"] = {
1236501,
},
["[DNT] [AUTOGEN] Add Decor 1353 To Storage"] = {
1236502,
},
["[DNT] [AUTOGEN] Add Decor 1354 To Storage"] = {
1236503,
},
["[DNT] [AUTOGEN] Add Decor 1355 To Storage"] = {
1236504,
},
["Añadir mesa almendra elegante"] = {
1236505,
},
["Gancho de detective del puerto 2"] = {
1236506,
},
["Blood Elf - Hold Scroll [DNT]"] = {
1236507,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["[DNT] Add to Scenario Defense"] = {
1236535,
},
["Detección vil"] = {
1236550,
1238072,
},
["Envuelto en el Vacío"] = {
1236551,
},
["[DNT] Cosmic Void Warning"] = {
1236552,
},
["Sentidos viles"] = {
1236553,
},
["[DNT] Ping Weak Spot"] = {
1236554,
},
["Inicio de disolver Vacío cósmico + Puf"] = {
1236555,
1247918,
},
["<DNT> Explosion Visual"] = {
1236562,
},
["Pelaje canoso"] = {
1236564,
},
["Cascos acelerados"] = {
1236565,
},
["Animación de mantener"] = {
1236569,
},
["Baluarte Arcano"] = {
1236572,
1260783,
1293661,
1293677,
},
["Q04a - Area - Rift of Aln - Summon En'liahn [DNT]"] = {
1236577,
},
["Runa de Desintegración"] = {
1236583,
1236711,
},
["[DNT] Phase Diving Interactible"] = {
1236585,
},
["Erupción glotona"] = {
1236586,
1236638,
1239791,
1239794,
1243310,
},
["[DNT]Container Spawn Visual"] = {
1236588,
},
["Poción de rejuvenecimiento básica"] = {
1236590,
},
["Encantamiento alegre - Terráneo"] = {
1236594,
},
["Aparición de armario pequeño 1"] = {
1236595,
1236596,
},
["Restauración Arcana"] = {
1236600,
},
["Generic - Test Mount - Gearglider Player Standing Position"] = {
1236604,
},
["Generic - Test Mount - Kah, Legend of the Deep Player Position"] = {
1236606,
},
["Llevando libros"] = {
1236611,
},
["Plata y Vacío"] = {
1236612,
1236621,
},
["Demostración de poder"] = {
1236614,
1236615,
},
["Summon Bruvk (DNT)"] = {
1236619,
1236620,
},
["D3SP-0-J4-D0-R mini"] = {
1236623,
1236625,
},
["Lanzando calabazas"] = {
1236628,
1236629,
},
["[DNT] Wind Tunnel - Marker 01"] = {
1236630,
},
["[DNT] Wind Tunnel - Marker 02"] = {
1236632,
},
["[DNT] Wind Tunnel - Marker 03"] = {
1236633,
},
["[DNT] Wind Tunnel - Marker 04"] = {
1236634,
},
["[DNT] Wind Tunnel - Marker 05"] = {
1236635,
},
["[DNT] Wind Tunnel - Marker 06"] = {
1236636,
},
["[DNT] Wind Tunnel - Marker 07"] = {
1236637,
},
["[DNT]Telekinetic Toss"] = {
1236639,
},
["Ayuda de Elune"] = {
1236644,
1249464,
},
["Reliquia de liberación"] = {
1236645,
},
["Collector Energy Progress 01"] = {
1236646,
},
["[DNT]Telekinetic Onslaught"] = {
1236649,
1236682,
1236751,
1236752,
1236753,
1236755,
},
["Raíces sangrespina"] = {
1236650,
1236658,
1236695,
1236696,
1236717,
1236987,
1237021,
1237330,
1258814,
1259362,
1259364,
1259365,
},
["Indumentaria: Atuendo de contrabandista Velasangre"] = {
1236651,
},
["[DNT] Health Tracker Aura"] = {
1236653,
},
["Colapsando el desgarro"] = {
1236657,
},
["Enviando a casa"] = {
1236659,
},
["Indumentaria: Colección escalofriante de alma en pena"] = {
1236660,
},
["Indumentaria: Colección grotesca de los Renegados"] = {
1236661,
},
["Indumentaria: Colección de alma en pena gemebunda"] = {
1236662,
},
["Indumentaria: Vestimentas malditas por la fe"] = {
1236663,
},
["Horde Wagon Decoration [DNT]"] = {
1236664,
},
["Summon Pumpkin (DNT)"] = {
1236666,
},
["En cautiverio"] = {
1236668,
1239676,
},
["Querido"] = {
1236669,
},
["Desenfreno despedazador"] = {
1236671,
},
["[DNT]Erupting Torment"] = {
1236674,
},
["Indumentaria: Atuendo de pescador Aguaserena"] = {
1236676,
},
["Push Loot - Sermon Item [DNT]"] = {
1236679,
},
["Push Loot - Guard Schedule Item [DNT]"] = {
1236680,
},
["Push Loot - Scout Report Item [DNT]"] = {
1236683,
},
["Reconstitución del Vacío"] = {
1236692,
},
["Disolución umbría"] = {
1236693,
1237677,
},
["Sombras estabilizadas"] = {
1236694,
},
["Piezas destrozadas"] = {
1236699,
},
["Ojos del águila"] = {
1236700,
1236701,
},
["Tejido eterno"] = {
1236703,
1236705,
1236710,
1236910,
},
["Marca del magister"] = {
1236707,
1236708,
},
["Rugido de clamaespinas"] = {
1236709,
1236715,
1236731,
},
["Fragmento de singularidad"] = {
1236714,
1236716,
},
["Aparición de armario pequeño 2"] = {
1236718,
1236719,
},
["Potenciado con núcleo"] = {
1236720,
1266014,
1272071,
},
["Precisión de Jan'alai"] = {
1236724,
1236725,
1241722,
},
["Tenacidad del alma-mundo"] = {
1236729,
1236730,
1241727,
},
["[DNT] Material Collection - Orb Follow"] = {
1236732,
1236806,
1236809,
1236810,
},
["Fuerza de Halazzi"] = {
1236733,
1236734,
1241721,
},
["Cuna del alma-mundo"] = {
1236735,
1236736,
1241724,
1242003,
},
["Égida del alma-mundo"] = {
1236737,
1236738,
1241725,
1242032,
1242035,
1261443,
},
["Llamas de los sin'dorei"] = {
1236739,
1236740,
1241728,
},
["Agudeza de los ren'dorei"] = {
1236741,
1236742,
1241710,
},
["Pisotón verdeante"] = {
1236746,
1236747,
},
["Paladin Templar 11.2 Class Set 4pc Driver"] = {
1236748,
},
["[DNT] Farstrider Shoots Bow - Missile"] = {
1236756,
1238861,
1238943,
1239059,
},
["[DNT] Glide Suppression"] = {
1236758,
},
["Arcane Bombardment - Ping Boss or Boss Support Enemy [DNT]"] = {
1236762,
},
["[DNT] Hey look free bronze"] = {
1236764,
},
["[DNT] I Have the Power!"] = {
1236765,
},
["[DNT] Summoning Shader"] = {
1236766,
},
["Géiser Arcano"] = {
1236770,
1236774,
1236778,
1236779,
1236780,
1236782,
},
["Leave (DNT)"] = {
1236773,
},
["Llama interior"] = {
1236776,
1242745,
1242747,
},
["Toma capón"] = {
1236781,
},
["Nexo quebradizo"] = {
1236784,
},
["Nexo imbuido de Vacío"] = {
1236785,
},
["Erupción de orbe del Vacío"] = {
1236788,
},
["Escuchar a escondidas"] = {
1236789,
1236790,
1236791,
1236793,
1236794,
1236795,
},
["Actuando discretamente"] = {
1236796,
1236797,
1236798,
},
["Furia del vacío"] = {
1236802,
1236953,
},
["Poder de los domanaar"] = {
1236804,
},
["Inventiva de los domanaar"] = {
1236805,
},
["Favor de la dríade"] = {
1236807,
1236851,
1236853,
1252024,
},
["Absorber poder"] = {
1236811,
},
["[DNT] Gain Power"] = {
1236812,
},
["Cover Credit [DNT]"] = {
1236820,
1237130,
},
["Núcleo potenciado"] = {
1236824,
},
["Indumentaria: Atuendo de navegación de la flota dorada"] = {
1236826,
},
["Preparándose para el salto"] = {
1236829,
},
["[DNT] Preparing to Jump"] = {
1236832,
},
["Núcleo agotado"] = {
1236835,
1237766,
1259146,
1259147,
},
["Tarjeta de memoria de Depósito de Información Segura Contenida y Organizada"] = {
1236836,
},
["Golpe practicado"] = {
1236849,
},
["Añadir cerca orca"] = {
1236854,
},
["Añadir mesa de arquitecto de Muro de Hielo"] = {
1236855,
},
["Añadir mesa de planes de señor de la guerra orco"] = {
1236856,
},
["Añadir banco de trabajo Grito de Guerra"] = {
1236857,
},
["Añadir barril con franjas orco"] = {
1236858,
},
["Añadir barril de vino"] = {
1236859,
},
["Añadir cajón de transporte de madera"] = {
1236860,
},
["Añadir juguetes de trotador de joven"] = {
1236861,
},
["Añadir taburete de leñador orco"] = {
1236862,
},
["Añadir taburete con franjas Lobo Gélido"] = {
1236863,
},
["Añadir catre de descanso orco"] = {
1236864,
},
["Añadir cubo de trabajo de peón"] = {
1236865,
},
["Añadir plancha de cocinero de Zuldazar"] = {
1236866,
},
["Añadir estante de muro Zandalari"] = {
1236867,
},
["Indumentaria: Ropa de mercader de El Zócalo"] = {
1236868,
},
["[Do not use][DNT]Become Tank"] = {
1236876,
},
["[Do not use]Arcane Armor"] = {
1236882,
},
["¿Acariciando...?"] = {
1236883,
},
["Runa vantus: Forja de Maná Omega"] = {
1236886,
1236887,
1236888,
1236889,
1236890,
1236891,
1236908,
},
["Runa vantus: Centinela del plexo"] = {
1236892,
1236900,
},
["Runa vantus: Loom'ithar"] = {
1236893,
1236901,
},
["Runa vantus: Vinculadora de almas Naazindhri"] = {
1236894,
1236902,
},
["Runa vantus: Tejeforjas Araz"] = {
1236895,
1236903,
},
["Runa vantus: Los cazaalmas"] = {
1236896,
1236904,
},
["Runa vantus: Fractillus"] = {
1236897,
1236905,
},
["Runa vantus: Rey-nexo Salhadaar"] = {
1236898,
1236906,
},
["Runa vantus: Dimensius el Devoratodo"] = {
1236899,
1236907,
},
["Stormwind Prompt (DNT)"] = {
1236911,
1236912,
1277530,
1277532,
},
["Apply RPE (DNT)"] = {
1236914,
},
["Legion Remix"] = {
1236916,
},
["Orgrimmar Prompt (DNT)"] = {
1236918,
1236920,
},
["RPE Generic Return Text (DNT)"] = {
1236919,
},
["Dragonflight Prompt (DNT)"] = {
1236923,
1236924,
1236926,
1236927,
1236928,
},
["Quemando a los caídos"] = {
1236934,
},
["Sobrecarga crítica"] = {
1236935,
1236940,
},
["<DNT> Ping Ultradon"] = {
1236946,
},
["<DNT> Damage Self"] = {
1236947,
},
["<DNT> Kill Credit"] = {
1236948,
1242269,
1244945,
},
["Start Private Convo [DNT]"] = {
1236950,
},
["Poder absorbido"] = {
1236951,
},
["Babas devoradoras"] = {
1236958,
1236959,
},
["[DNT]Statue Collision"] = {
1236960,
},
["[DNT] Emote Replacement - Duck"] = {
1236963,
},
["Chispa vibrante"] = {
1236974,
1236983,
},
["Carcaj contagiado"] = {
1236975,
1236976,
1264291,
},
["[DNT]Anti-Exploit Area Trigger"] = {
1236977,
1241143,
},
["[DNT] Test Sound Void Channel Beam"] = {
1236980,
},
["Prole de halcón zancudo"] = {
1236986,
},
["Recolectar luz de luna"] = {
1236989,
},
["Difusión de luz de luna"] = {
1236990,
},
["Alma potenciada"] = {
1236996,
},
["Crystal [DNT]"] = {
1236999,
},
["Conexión"] = {
1237007,
},
["Ola de energía"] = {
1237011,
},
["Protección de la aurora"] = {
1237015,
1237017,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench01.m2"] = {
1237018,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_GrindingWheel01.m2"] = {
1237019,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_GrindingWheel02.m2"] = {
1237020,
},
["Añadir receptáculo del osario aullante"] = {
1237022,
},
["Añadir polterurna mística de Griftah"] = {
1237023,
},
["Añadir urna Amani olvidada"] = {
1237024,
},
["Añadir urna ritual Amani rota"] = {
1237025,
},
["[DNT] Test Sound Void Channel Omni"] = {
1237026,
},
["Añadir urna trol purificada"] = {
1237028,
},
["Añadir urna funeraria Amani agrietada"] = {
1237029,
},
["Añadir urna ritual Amani estropeada"] = {
1237030,
},
["Añadir urna ritual Amani destrozada"] = {
1237031,
},
["Picadura de acechador del Vacío"] = {
1237035,
1237038,
1237040,
1238180,
1258403,
1271226,
},
["[DNT] Test Sound Void Bolt Large"] = {
1237037,
},
["[DNT] Test Sound Void Bolt Medium"] = {
1237042,
},
["[DNT] Test Sound Void Bolt Small"] = {
1237043,
},
["Infusión de violencia"] = {
1237044,
1239595,
1239597,
},
["Orden de los domanaar"] = {
1237050,
1237053,
1237070,
},
["Kneel (DNT)"] = {
1237057,
},
["Fall to Void [DNT]"] = {
1237066,
},
["Disminuyendo"] = {
1237069,
},
["Frenesí enloquecido por la Luz"] = {
1237073,
1237075,
1263420,
},
["Embate voraz"] = {
1237079,
1331742,
},
["Potenciación de los etéreos"] = {
1237082,
1237142,
1237202,
1237208,
1245763,
1251149,
},
["Repulsión de resguardo"] = {
1237085,
},
["Llevar arma de madera de Luz"] = {
1237087,
1263750,
},
["Oleada de visión de la nada"] = {
1237088,
1237226,
},
["Mirada sedienta de sangre"] = {
1237090,
1237091,
1237092,
1253410,
1253418,
1257310,
},
["Pisadas trituradoras"] = {
1237093,
},
["Energía de fase"] = {
1237094,
1237095,
1237096,
1238017,
},
["Consumo del alma-mundo"] = {
1237102,
1237111,
},
["[DNT] Ping Roots"] = {
1237112,
},
["Detonación desatada"] = {
1237113,
},
["[DNT] Ping Followers - Chat"] = {
1237115,
},
["Casting (DNT)"] = {
1237118,
},
["[DNT] Don't run! Walk! Slowly!"] = {
1237121,
},
["Teletransporte: Ecodomo Al'dani"] = {
1237124,
},
["Ídolo de oso"] = {
1237132,
1237133,
},
["[DNT] Ping Nearby Summon"] = {
1237136,
},
["Sobrecarga vorpal"] = {
1237137,
1237140,
},
["Tomando el núcleo"] = {
1237139,
},
["[DNT] Ping Followers - Photo Spot"] = {
1237141,
},
["[DNT] Match Leader's Facing"] = {
1237143,
},
["Establecer mapa de piedra angular: Ecodomo Al'dani"] = {
1237145,
},
["Charco de radiación"] = {
1237146,
1237160,
},
["Ráfaga de fanatismo"] = {
1237158,
},
["Simulación de falla"] = {
1237163,
1237192,
1237194,
1237206,
1237214,
1261016,
1261017,
1261342,
1261343,
1261344,
},
["Incisión"] = {
1237166,
1237167,
1237267,
},
["[DNT] Scoreboard - Points - Token Used"] = {
1237169,
},
["Activar ídolo de oso"] = {
1237170,
},
["Destinos astillados"] = {
1237186,
},
["Destino astillado"] = {
1237188,
},
["Sed sobrecogedora"] = {
1237193,
},
["Sobrefloración"] = {
1237197,
1237200,
1237207,
1237210,
1265301,
1265302,
},
["[DNT] Dummy Aura - Table Interact complete"] = {
1237209,
1240501,
},
["Q04a - En'liahn Image Visibility Area Trigger [DNT]"] = {
1237213,
},
["Senda del ecodomo"] = {
1237215,
},
["Seta de lentitud"] = {
1237219,
},
["Tormenta de arena hiriente"] = {
1237220,
1237224,
},
["[DNT] Ain't No Rest..."] = {
1237222,
},
["Restauración del río"] = {
1237225,
},
["Seta de velocidad"] = {
1237227,
},
["[DNT] Cast Random Aura"] = {
1237228,
},
["[dnt] Eth Barrel applies extra action aura"] = {
1237230,
},
["Seta de brillo"] = {
1237231,
},
["Used Skyward Ascent (DNT)"] = {
1237234,
},
["Seta de encogimiento"] = {
1237237,
},
["Inspiración dracónica"] = {
1237241,
},
["Esputo de decrepitud"] = {
1237245,
},
["Fuerza torrencial"] = {
1237246,
},
["Escudriñando en diferentes mundos"] = {
1237247,
},
["Bombardeo del Vacío"] = {
1237253,
1254853,
1254854,
1254858,
1255176,
1299891,
},
["Lanzamiento anulador"] = {
1237256,
},
["Charco de decrepitud"] = {
1237257,
1237258,
},
["Potenciar zona"] = {
1237259,
},
["Retirada desvinculada"] = {
1237261,
1237288,
},
["Tótem torrencial"] = {
1237262,
},
["Cancel Aura - Tutorial Pretzel Deposit [DNT]"] = {
1237264,
1240549,
},
["Cancel Aura - Tutorial Soup Deposit [DNT]"] = {
1237265,
1240550,
},
["Cancel Aura - Tutorial Brew Deposit [DNT]"] = {
1237266,
1240551,
},
["Ciclo temporal"] = {
1237269,
},
["Tejedura de guarida"] = {
1237272,
1237310,
1237285,
1237286,
1237307,
1237309,
1237339,
1237903,
},
["Used Skyward Ascent For Real  (DNT)"] = {
1237290,
},
["Used Surge Forward  (DNT)"] = {
1237292,
},
["Tomar poder prestado"] = {
1237293,
1237294,
1237298,
1237299,
},
["Ráfaga gamma"] = {
1237318,
1237319,
1237320,
1237321,
1237325,
1248337,
},
["Equip Glaive Conditioned [DNT]"] = {
1237326,
},
["Equip Glaive [DNT]"] = {
1237327,
},
["[DNT] Test Sound Holy Retribution Bolt Stereo"] = {
1237329,
},
["Añadir afijo de piedra angular: Arenas del tiempo"] = {
1237331,
},
["<DNT> Stun Ultradon"] = {
1237332,
},
["[DNT] Test Sound Holy Retribution Bolt"] = {
1237333,
1237341,
1237343,
},
["<DNT> Summon Wound 2"] = {
1237334,
},
["<DNT> Summon Wound"] = {
1237335,
1237336,
1237337,
},
["Mount Up (DNTT)"] = {
1237338,
},
["<DNT> Ride Vehicle"] = {
1237340,
},
["Haranir - Raza aliada"] = {
1237342,
},
["Fingir muerte permanente (flor de Luz, lince)"] = {
1237346,
},
["[DNT] Test Sound Holy Retribution Channel Omni"] = {
1237349,
},
["Q05 - Ritual of Severing - Summon Vehicle [DNT]"] = {
1237350,
},
["Q05 - Ritual of Severing - Kill Credit + Maintain Auras + Summons [DNT]"] = {
1237351,
},
["<DNT> Clean Up All Weak Spots"] = {
1237353,
},
["Fingir muerte permanente (flor de Luz, dracohalcón)"] = {
1237354,
},
["[DNT] Test Sound Holy Retribution Nova Heavy"] = {
1237356,
},
["CONVERSATION 03 - ON SENTRY DEATH"] = {
1237357,
},
["<DNT> Personal Phase for Ballista (LQM)"] = {
1237365,
},
["Cancel - Haranir - Allied Race"] = {
1237366,
},
["Crear setas"] = {
1237371,
},
["Zorrito de K'aresh - Naranja"] = {
1237372,
},
["Alliance Turn In Visual [DNT]"] = {
1237373,
},
["Tangle Cosmetic Despawn [DNT]"] = {
1237374,
},
["Colaespina veridiano"] = {
1237377,
},
["Horde Turn In Visual [DNT]"] = {
1237378,
},
["Colaespina chatarrero"] = {
1237379,
},
["Salva de ensamblaje Arcano"] = {
1237381,
1237598,
1237600,
},
["[DNT] Exit - Countdown Timer"] = {
1237382,
1247298,
1251340,
1251341,
1276975,
1276976,
1292059,
},
["<DNT> Summon Nalorakk"] = {
1237387,
},
["[DNT] Summon Angry Voidwalker"] = {
1237389,
},
["<DNT> Summon Ultradon"] = {
1237391,
},
["Deflectores de caminante del Frontal"] = {
1237486,
},
["Seguro de caminante del Frontal"] = {
1237487,
},
["Mandiletes veloces de caminante del Frontal"] = {
1237488,
},
["Hebra de tejido de maleficio"] = {
1237489,
},
["Botas de cuero de competidor thalassiano"] = {
1237490,
},
["Pechera de cuero de competidor thalassiano"] = {
1237491,
},
["Guantes de cuero de competidor thalassiano"] = {
1237492,
},
["Máscara de cuero de competidor thalassiano"] = {
1237493,
},
["Calzas de cuero de competidor thalassiano"] = {
1237494,
},
["Hombreras de cuero de competidor thalassiano"] = {
1237495,
},
["Cinturón de cuero de competidor thalassiano"] = {
1237496,
},
["Cubremuñecas de cuero de competidor thalassiano"] = {
1237497,
},
["Envolturas raigales del Árbol del Mundo"] = {
1237498,
},
["Guerrera de cuero de contrabandista"] = {
1237499,
},
["Escarpines de cuero de contrabandista"] = {
1237500,
},
["Guantes reforzados de contrabandista"] = {
1237501,
},
["Caperuza reforzada de contrabandista"] = {
1237502,
},
["Pantalones reforzados de contrabandista"] = {
1237503,
},
["Guardahombros reforzado de contrabandista"] = {
1237504,
},
["Atadura reforzada de contrabandista"] = {
1237505,
},
["Braciles de cuero de contrabandista"] = {
1237506,
},
["Abrigo de agente de Lunargenta"] = {
1237507,
},
["Zapatas de agente de Lunargenta"] = {
1237508,
},
["Manijas de agente de Lunargenta"] = {
1237509,
},
["Casquete de agente de Lunargenta"] = {
1237510,
},
["Leotardos de agente de Lunargenta"] = {
1237511,
},
["Manto de agente de Lunargenta"] = {
1237512,
},
["Cinturón de herramientas de agente de Lunargenta"] = {
1237513,
},
["Deflectores de agente de Lunargenta"] = {
1237514,
},
["Mandiletes de general forestal"] = {
1237515,
},
["Braciles lanzahachas"] = {
1237516,
},
["Placas troncales de cuidador del mundo"] = {
1237517,
},
["Zapatillas raigales de cuidador del mundo"] = {
1237518,
},
["Cinto cortical de cuidador del mundo"] = {
1237519,
},
["Guerrera de anillas de competidor thalassiano"] = {
1237520,
},
["Apisonadoras de anillas de competidor thalassiano"] = {
1237521,
},
["Mandiletes de anillas de competidor thalassiano"] = {
1237522,
},
["Capucha de anillas de competidor thalassiano"] = {
1237523,
},
["Leotardos de anillas de competidor thalassiano"] = {
1237524,
},
["Cubrehombros de anillas de competidor thalassiano"] = {
1237525,
},
["Faja de anillas de competidor thalassiano"] = {
1237526,
},
["Puños de anillas de competidor thalassiano"] = {
1237527,
},
["Jubón escamado de explorador"] = {
1237528,
},
["Botas escamadas de explorador"] = {
1237529,
},
["Guanteletes pulidos de explorador"] = {
1237530,
},
["Capacete pulido de explorador"] = {
1237531,
},
["Musleras pulidas de explorador"] = {
1237532,
},
["Bufas pulidas de explorador"] = {
1237533,
},
["Envoltura pulida de explorador"] = {
1237534,
},
["Brazales escamados de explorador"] = {
1237535,
},
["Jubón de exploración de errante"] = {
1237536,
},
["Garfas cortantes de errante"] = {
1237537,
},
["Garras afiladas de errante"] = {
1237538,
},
["Rostro inquebrantable de errante"] = {
1237539,
},
["Escarcela reforzada de errante"] = {
1237540,
},
["Plumas brillantes de errante"] = {
1237541,
},
["Cinturón de trofeos de errante"] = {
1237542,
},
["Brazales de placas de errante"] = {
1237543,
},
["Refuerzo para armadura de cazador del bosque"] = {
1237544,
},
["Refuerzo para armadura de Caballero de sangre"] = {
1237545,
},
["Refuerzo para armadura de explorador thalassiano"] = {
1237546,
},
["Tambores tocados por el Vacío"] = {
1237547,
1243972,
},
["Gorro de químico"] = {
1237548,
},
["Sombrero de alquimista sin'dorei"] = {
1237549,
},
["Gorro para mezclas de alquimista thalassiano"] = {
1237550,
},
["Delantal de aprendiz forjador"] = {
1237551,
},
["Protector de maestro de forja sin'dorei"] = {
1237552,
},
["Atavío de doblahierro thalassiano"] = {
1237553,
},
["Manopla de manitas"] = {
1237554,
},
["Guantes de ingeniero sin'dorei"] = {
1237555,
},
["Guanteletes de maestro de la chatarra thalassiano"] = {
1237556,
},
["Bolsa de botánico de Canción Eterna"] = {
1237557,
},
["Mochila de herborista sin'dorei"] = {
1237558,
},
["Cuna de cuidahierbas thalassiano"] = {
1237559,
},
["Delantal de joyero aprendiz"] = {
1237560,
},
["Protector de joyero sin'dorei"] = {
1237561,
},
["Gran protector de moldeagemas thalassiano"] = {
1237562,
},
["Protector de pellejero"] = {
1237563,
},
["Guardapolvo de moldeacueros sin'dorei"] = {
1237564,
},
["Atavío de moldeapieles thalassiano"] = {
1237565,
},
["Mochila de desollador"] = {
1237566,
},
["Mochila de cazador sin'dorei"] = {
1237567,
},
["Bolsa de trabajo de buscador de lo salvaje thalassiano"] = {
1237568,
},
["Cimera de cazador de Canción Eterna"] = {
1237570,
},
["Gorro de zancudo de buscador de lo salvaje thalassiano"] = {
1237571,
},
["Pellejo tejido de escamas"] = {
1237572,
},
["Pellejo tejido de escamas imbuido"] = {
1237573,
},
["Banda de armadura sin'dorei"] = {
1237574,
},
["Cubrearmas de Lunargenta"] = {
1237575,
},
["Talismán de pangolín bendito"] = {
1237577,
1244243,
1259060,
},
["Atadura de esporas primigenia"] = {
1237578,
1244276,
1259124,
1259127,
},
["Banda de la Devoración"] = {
1237579,
1244238,
1259213,
1259216,
1259229,
},
["Resguardo de shul'ka"] = {
1237583,
1237587,
},
["Victoria etérica"] = {
1237584,
1237613,
},
["<DNT> Stun Cover Spell"] = {
1237585,
},
["[DNT] Ping Nearby Monster"] = {
1237590,
},
["Q05 - Summon Coalesced Spirit 000 [DNT]"] = {
1237596,
},
["Test Missiles"] = {
1237597,
},
["Garras serradas"] = {
1237601,
1269908,
},
["Template - Character Data Elements (DNT)"] = {
1237604,
},
["Realidad vinculada"] = {
1237610,
1237620,
},
["Protección de empalizada"] = {
1237611,
},
["Q05 - Summon Rift Shade 000 [DNT]"] = {
1237612,
},
["Marca de capitana forestal"] = {
1237614,
1237623,
1237625,
1259856,
1259861,
1259863,
1260010,
1260100,
},
["[DNT] Ping Weak Spot Demon Creator"] = {
1237616,
},
["Q05 - Summon Decaying Essence 000 [DNT]"] = {
1237617,
},
["Q05 - Summon Ectoplasmic Ooze 000 [DNT]"] = {
1237619,
},
["Carbón de Jan'alai"] = {
1237621,
1239454,
1239455,
1255269,
},
["Q05 - Summon Ectoplasmic Ooze 001 [DNT]"] = {
1237622,
},
["Q05 - Ritual of Severing completed - Kill Credit with Label to Player Only [DNT]"] = {
1237626,
},
["Loombeast Walk anim replacement [DNT]"] = {
1237630,
},
["Sable de la noche luniscente"] = {
1237631,
},
["<DNT> Shrink"] = {
1237633,
},
["Q05 - Summon Coalesced Spirit 001 [DNT]"] = {
1237637,
},
["Q05 - Summon Decaying Essence 001 [DNT]"] = {
1237641,
},
["Q05 - Summon Ectoplasmic Ooze 002 [DNT]"] = {
1237644,
},
["Q05 - Summon Rift Shade 001 [DNT]"] = {
1237646,
},
["Q05 - Summon Coalesced Spirit 002 [DNT]"] = {
1237648,
},
["Q05 - Summon Ectoplasmic Ooze 003 [DNT]"] = {
1237649,
},
["Q05 - Summon Ectoplasmic Ooze 004 [DNT]"] = {
1237650,
},
["Q05 - Summon Ectoplasmic Ooze 005 [DNT]"] = {
1237651,
},
["Q05 - Summon Decaying Essence 002 [DNT]"] = {
1237653,
},
["Q05 - Summon Rift Shade 002 [DNT]"] = {
1237655,
},
["Q05 - Summon En'liahn [DNT]"] = {
1237658,
},
["Teletransporte a La Fuente de la Oscuridad"] = {
1237675,
},
["Añadir expositor de pared recio"] = {
1237678,
},
["Añadir chimenea recia"] = {
1237679,
},
["Añadir taburete tosco"] = {
1237680,
},
["Añadir candelabro de cadena de hierro"] = {
1237681,
},
["Añadir puerta con refuerzos de hierro"] = {
1237682,
},
["Añadir glorieta con colmillos"] = {
1237683,
},
["Añadir chimenea Nocheterna"] = {
1237684,
},
["Start Conversation - Truth Response [DNT]"] = {
1237685,
},
["Start Conversation - Lie Response [DNT]"] = {
1237686,
},
["Collect [DNT] Small String of Schmancy Goblin Lights - DO NOT USE - duplicate"] = {
1237692,
},
["Añadir reloj de sol de Lunargenta"] = {
1237693,
},
["Eyección en masa"] = {
1237694,
},
["Nova de polvo estelar"] = {
1237695,
},
["Campo de escombros"] = {
1237696,
},
["Cólera entrópica"] = {
1237697,
1237698,
1237699,
1237700,
},
["Crinbrava de marfil"] = {
1237703,
},
["[DNT] Put on a raincloak (random color)"] = {
1237709,
},
["Cruzada retorcida"] = {
1237711,
1242247,
1257606,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Explosion (Hufton)"] = {
1237714,
},
["[DNT] Test Sound Holy Retribution Channel Beam"] = {
1237715,
},
["Rebote golpeplata"] = {
1237716,
1237727,
1237729,
1241148,
1259864,
1259866,
1259867,
1259869,
1259998,
},
["[DNT] HUB - SPAWN TEST"] = {
1237717,
},
["Maná sobrecargado"] = {
1237718,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["¡Formemos equipo!"] = {
1237723,
},
["[PH] Pitlord Finisher"] = {
1237724,
},
["CONVERSATION 07 - ON SENTRY APPROACH - Rommath Spawn"] = {
1237732,
},
["Alma de Velaryn"] = {
1237735,
1237743,
1237750,
},
["Penitencia de empalizada"] = {
1237736,
},
["Rupturas de la nada"] = {
1237737,
},
["Emerger del Vacío Abisal"] = {
1237738,
},
["Consumido por el maná"] = {
1237739,
1237740,
1237753,
1238243,
},
["Ecos de Shattrath"] = {
1237741,
1237744,
},
["[DNT] Soul Stacking"] = {
1237742,
},
["Torreta de asedio"] = {
1237746,
},
["Alma de Adarus"] = {
1237754,
1237765,
1237767,
},
["Alma de Ilyssa"] = {
1237756,
1237758,
1237760,
},
["[DNT] Spawn 8 mythic Unbound Soul"] = {
1237757,
},
["Invocación del Vacío"] = {
1237761,
},
["<DNT> Ping Bosses on Quest Accept"] = {
1237768,
},
["Invocación resonante"] = {
1237769,
1237770,
1238867,
},
["[DNT] Spawn Rifts"] = {
1237771,
},
["Tensión total"] = {
1237772,
},
["Frenesí de lince"] = {
1237774,
},
["Banda del alma destrozada"] = {
1237777,
},
["Añadir mesa de dibujo de escriba orco"] = {
1237782,
},
["Añadir cojín de asiento morado de Suramar pequeño"] = {
1237783,
},
["Añadir alfombra circular gilneana"] = {
1237784,
},
["Añadir cojín de pintor de Lunargenta"] = {
1237785,
},
["Añadir cojín de asiento de Lunargenta pequeño"] = {
1237786,
},
["Añadir cojín de asiento triangular de Lunargenta"] = {
1237788,
},
["Añadir cojín de asiento circular de Lunargenta"] = {
1237789,
},
["Añadir rollo de almohada de Lunargenta"] = {
1237790,
},
["Añadir cortinas de cuero con nudo a la izquierda"] = {
1237791,
},
["Añadir cortinas de cuero cerradas"] = {
1237792,
},
["Añadir cenefa de cuero"] = {
1237793,
},
["Añadir cortinas populares abiertas con nudo"] = {
1237794,
},
["Añadir cortinas populares cerradas"] = {
1237795,
},
["Añadir cenefa popular duradera"] = {
1237796,
},
["Añadir banco de madera para descansar"] = {
1237797,
},
["Añadir fuente imbuida de Luz"] = {
1237798,
},
["Añadir fila minúscula de luces goblins ostentosas"] = {
1237799,
},
["Añadir fila pequeña de luces goblins ostentosas"] = {
1237800,
},
["Añadir fila colgante de luces goblins ostentosas"] = {
1237801,
},
["Añadir fila muy larga de luces goblins ostentosas"] = {
1237802,
},
["Añadir fila larga de luces goblins ostentosas"] = {
1237803,
},
["[DNT] Test Sound Holy Retribution State Large Stereo"] = {
1237806,
},
["[DNT] Spawn 4 Unbound Soul"] = {
1237807,
},
["CONVERSATION 08 - GUARDS ARRIVE"] = {
1237808,
},
["Añadir cojín de asiento cian de Suramar"] = {
1237809,
},
["Añadir cojín de asiento morado de Suramar"] = {
1237810,
},
["Añadir cojín de asiento rojo de Suramar pequeño"] = {
1237811,
},
["[DNT] Test Sound Holy Retribution State Large"] = {
1237813,
},
["[DNT] Test Sound Holy Retribution State Medium"] = {
1237814,
},
["CONVERSATION 09 - BOSS 2: ERASIUS SUNLASH"] = {
1237815,
},
["[DNT] Test Sound Holy Retribution State Small"] = {
1237816,
},
["[DNT] Draenei Home Portal"] = {
1237818,
},
["Shield Strength [DNT]"] = {
1237839,
},
["[DNT] Ping Nearby Cave Draenei"] = {
1237840,
1239602,
},
["Drenar escudo"] = {
1237842,
1251306,
1254246,
},
["El hambre"] = {
1237847,
},
["Tengo que asegurarme"] = {
1237851,
},
["Foco de exposición"] = {
1237852,
},
["Golpe rompetierra"] = {
1237855,
1237856,
},
["Abrazo de alma destrozada"] = {
1237859,
},
["CONVERSATION 13: BOSS 4 - DEGENTRIUS - ON DEATH"] = {
1237867,
},
["[Do not use]Precast missile from tubes"] = {
1237870,
},
["Cosmetic - Arcane Teleport"] = {
1237871,
},
["[Do not use]Precast missile"] = {
1237872,
1240059,
},
["[DNT] Override Name: Tul'amar, Thrice-Exiled"] = {
1237873,
},
["NPE Mode Completed (DNT)"] = {
1237876,
},
["Sobrecarga remota"] = {
1237881,
},
["[DNT] Phased Enraged Lapbug"] = {
1237883,
},
["Floración de espinas"] = {
1237885,
1238467,
1238474,
},
["Zarpazo salvaje"] = {
1237889,
},
["[DNT] Phased Creatures"] = {
1237890,
1237892,
},
["Rugido destrozavelo"] = {
1237893,
1238078,
1238079,
},
["Añadir carro de vendedor ambulante de Mechasur"] = {
1237895,
},
["Añadir almohada de sacerdote de Sethraliss"] = {
1237896,
},
["Añadir almohada para el cuello de Sethrak"] = {
1237897,
},
["Añadir mesa élfica circular"] = {
1237898,
},
["Añadir cortina de pared elegante"] = {
1237899,
},
["Añadir ventana floral élfica"] = {
1237900,
},
["Añadir mesa de madera de Luz majestuosa"] = {
1237901,
},
["Llevar cajón Amani"] = {
1237908,
},
["Lanzamiento inverso de Reflejo exacto invocado"] = {
1237909,
},
["Tras las líneas enemigas"] = {
1237913,
1237915,
1237916,
},
["Send Event and Private Conversation, conditioned [DNT]"] = {
1237917,
},
["[DNT] Timewalker's Might"] = {
1237921,
},
["[DNT] Add Need + Advert - Remove Weather Equipment"] = {
1237923,
},
["[DNT] Remove Weather Equipment"] = {
1237924,
},
["[DNT] Cancel \"Cosmetic Aura - Weather-Dependent\" auras"] = {
1237925,
},
["Disable DR Tracker"] = {
1237926,
},
["[DNT] Phased Souls"] = {
1237927,
},
["[DNT] Phase Flier Cosmetic"] = {
1237928,
},
["[DNT] Remix Intro Alt Skip"] = {
1237930,
},
["Brannmutador etérico"] = {
1237944,
1237975,
1240273,
},
["Disfraz de Brann Barbabronce"] = {
1237945,
},
["Indumentaria: Atavío de viento de ascuas"] = {
1237957,
},
["Indumentaria: Armadura de acechador temporal"] = {
1237958,
},
["Indumentaria: Armadura de la Protectora"] = {
1237959,
},
["Indumentaria: Armadura de Corzocelada"] = {
1237960,
},
["Indumentaria: Armadura de tormento"] = {
1237961,
},
["Indumentaria: Armadura de forja siniestra"] = {
1237962,
},
["Cebo de cangrejo de la Tierra Enraizada"] = {
1237963,
},
["Indumentaria: Equipo de batalla con filo de verdugo"] = {
1237966,
},
["Indumentaria: Vestiduras de llamas infernales"] = {
1237967,
},
["Indumentaria: Armadura azotallamas"] = {
1237968,
},
["Indumentaria: Armadura cercenasombras"] = {
1237969,
},
["Indumentaria: Vestimentas de resplandor abrasador"] = {
1237970,
},
["Indumentaria: Armadura de vindicador de sangre"] = {
1237972,
},
["Indumentaria: Equipo de batalla tocado por la muerte"] = {
1237973,
},
["Tempo cargado"] = {
1237978,
},
["Crear flores"] = {
1237981,
},
["Brannmutador etéreo"] = {
1237983,
1237984,
},
["Brannmutado"] = {
1237986,
},
["Neblina mística"] = {
1237990,
1238023,
1238029,
1284993,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_Pillar.wmo - DO NOT USE - duplicate"] = {
1237995,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1237996,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1237997,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_L_Arch.wmo - DO NOT USE - duplicate"] = {
1237998,
},
["Ethereal Control Zone 01 Visual [DNT]"] = {
1238001,
1319510,
},
["Collect [DNT] Silvermoon Round Interior Pillar - DO NOT USE - duplicate"] = {
1238004,
},
["Ethereal Control Zone 02 Visual [DNT]"] = {
1238005,
},
["Ethereal Control Zone 03 Visual [DNT]"] = {
1238006,
},
["Collect [DNT] Silvermoon Interior Wall - DO NOT USE - duplicate"] = {
1238007,
},
["Collect [DNT] Silvermoon Interior Narrow Wall - DO NOT USE - duplicate"] = {
1238008,
},
["Poción de sanación vigorizante"] = {
1238009,
1238010,
},
["Q05 - Ritual of Severing Vehicle - Shul'ka Warding 03 - Ward VFX [DNT]"] = {
1238012,
},
["Abrasamiento de hoja de hechizo"] = {
1238015,
1238016,
},
["Summon Portal [DNT]"] = {
1238018,
1247186,
},
["[DNT] 11.2 - Karesh - Tazavesh - Dome - Sound Squisher"] = {
1238021,
},
["Locura de falla"] = {
1238024,
1245007,
1264756,
1264757,
1264780,
1264782,
1264975,
1268901,
1268905,
1268994,
1268995,
1275637,
},
["Atrapado con las manos en la masa"] = {
1238027,
},
["¡Otra vez!"] = {
1238028,
},
["Creo que... no lo cuento..."] = {
1238035,
},
["Ven, que te ayudo."] = {
1238036,
},
["[DNT] Snack"] = {
1238037,
},
["¡Eh! Ten cuidado."] = {
1238038,
},
["¡No te quedes ahí!"] = {
1238040,
},
["Golpe ionizante"] = {
1238042,
},
["Don de Aln"] = {
1238045,
},
["¡Demasiado cerca para mi gusto!"] = {
1238046,
},
["¡Hora de darlo todo!"] = {
1238048,
},
["¡El viejo Brann te cubre!"] = {
1238049,
},
["Cosmetic - Submerged/Emerge"] = {
1238051,
},
["Cólera de la madre"] = {
1238053,
1287244,
1287248,
1298367,
1298369,
1301120,
1301122,
1302337,
1302338,
1302339,
1302340,
1302364,
1302365,
1302366,
1302367,
1302368,
1307505,
1307510,
1307537,
1311037,
1318608,
},
["Pick Event [DNT]"] = {
1238054,
},
["Vigía distraído"] = {
1238055,
},
["Ritual de cercenamiento"] = {
1238056,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Espinas de esporas"] = {
1238084,
1238085,
},
["Q1 Indicator [DNT]"] = {
1238086,
},
["Q2 Indicator [DNT]"] = {
1238087,
},
["Pisotón fiero"] = {
1238091,
},
["Q01 - See En'liahn's Rift Madness Aura [DNT]"] = {
1238093,
},
["Fantasmal"] = {
1238099,
1238132,
1238134,
1282743,
1289376,
1289397,
1290682,
1290683,
},
["Bestial"] = {
1238100,
},
["Fortalecedor"] = {
1238101,
},
["Trampero"] = {
1238102,
},
["Rico"] = {
1238103,
},
["Lanzar objeto"] = {
1238113,
},
["[DNT] Affix Placard"] = {
1238136,
},
["Bobina de energía"] = {
1238137,
},
["Push Loot Arcane Transfer Staff (DNT)"] = {
1238138,
},
["Polinización de flor de Luz"] = {
1238158,
},
["Añadir cabeza de la madre de linaje"] = {
1238162,
},
["Piromaestría"] = {
1238171,
1238187,
},
["Oleada de polen"] = {
1238173,
},
["Evento de obtener/despojar"] = {
1238174,
1238179,
1238184,
1238192,
1238195,
1238196,
1238199,
1238248,
1247416,
1247417,
1270338,
1270345,
1270397,
1289955,
1290050,
1290051,
1290067,
1290068,
1290072,
1290074,
1290076,
1290603,
1291704,
1292237,
1292240,
1292241,
},
["[DNT] Teleport to Freehold"] = {
1238188,
1238191,
},
["Tierra perforante"] = {
1238189,
1238231,
},
["Florecimiento frenético"] = {
1238190,
1238200,
1238203,
1255420,
},
["Fisura volátil"] = {
1238206,
1238210,
1238228,
},
["[DNT] Cancel Aura - Need/Advert - Weather Equip Removal"] = {
1238208,
},
["[DNT] Cancel Need/Advert aura on removal (timed)"] = {
1238209,
},
["PH"] = {
1238211,
1238212,
},
["Explorador de Profundidades Interiores"] = {
1238213,
},
["Llevando toneles de Arcan'dor"] = {
1238227,
},
["Disparo de semillas"] = {
1238232,
},
["Recogido"] = {
1238239,
},
["Maldecidor"] = {
1238241,
},
["Summon Guardians [DNT]"] = {
1238245,
},
["Invocar a Zul'jarra"] = {
1238246,
},
["Encounter Done (DNT)"] = {
1238253,
},
["La Fuente del Alba"] = {
1238254,
1242592,
},
["Espíritu giratorio"] = {
1238255,
1320845,
},
["Eco de Xal'atath, Daga del Imperio Negro"] = {
1238260,
},
["Salto de garraspina"] = {
1238261,
1238262,
1238263,
1269123,
1269126,
},
["Horrorcito aterrador"] = {
1238270,
},
["Vigía imparcial"] = {
1238271,
},
["Terror de penumbra"] = {
1238272,
},
["Rhay'Dahr"] = {
1238273,
},
["Observador, bebé (azul) - sin icono"] = {
1238274,
},
["Vigía Gaz'Kreth Jr."] = {
1238275,
},
["Sabiduría ancestral"] = {
1238279,
},
["Arma grabada con runas"] = {
1238281,
1238673,
},
["Ácaro succionador Xanthous"] = {
1238282,
},
["Jimmy"] = {
1238283,
},
["Ácaro succionador cian"] = {
1238284,
},
["Llevar cuenco vacío"] = {
1238288,
1249993,
},
["Intención mortal"] = {
1238295,
},
["Gusanillo virulento"] = {
1238328,
},
["Gusano, cósmico - Alimaña (roja)"] = {
1238329,
},
["Palek'ti, la Boca de la Nada"] = {
1238330,
},
["Gusanillo fulgurante"] = {
1238331,
},
["Rayita cósmica grácil"] = {
1238332,
},
["Sao'rhon"] = {
1238334,
},
["Rayita cósmica inquisitiva"] = {
1238335,
},
["Robaocaso"] = {
1238336,
},
["Don Pataslargas"] = {
1238337,
},
["Heka'tamos, Portador de la Discordia"] = {
1238338,
},
["Añadir estantería de Val'sharah"] = {
1238339,
},
["Añadir estantería de Val'sharah pequeña"] = {
1238340,
},
["Bichejo de cobre"] = {
1238341,
},
["Añadir mesa de chef kaldorei"] = {
1238342,
},
["Añadir palangana kaldorei"] = {
1238343,
},
["[DNT] [AUTOGEN] Add Decor 1696 To Storage"] = {
1238344,
},
["Añadir bebidas de El Zócalo"] = {
1238345,
},
["Bichejo cerúleo"] = {
1238346,
},
["Añadir cojín cosido redondo"] = {
1238347,
},
["Añadir rollo de almohada cosido"] = {
1238348,
},
["Añadir ventana de madera con remaches de hierro"] = {
1238349,
},
["Añadir cojín de asiento encantador"] = {
1238350,
},
["Añadir cojín de asiento encantador a cuadros"] = {
1238351,
},
["Añadir horno de Tótem del Trueno"] = {
1238352,
},
["Añadir chimenea del viejo Sal"] = {
1238353,
},
["Añadir pergamino enrollado"] = {
1238355,
},
["Furia barrilnata"] = {
1238362,
},
["Añadir cuadro \"Aspectos en las nubes\""] = {
1238364,
},
["[DNT] Cosmetic - Use (flying compat)"] = {
1238365,
},
["Haces de fauceluz"] = {
1238368,
1238463,
},
["Añadir cuadro \"La casa de la cascada\""] = {
1238371,
},
["Añadir estantería de Lunargenta pequeña"] = {
1238372,
},
["Añadir expositor sin'dorei"] = {
1238374,
1285933,
},
["Añadir estantería de biblioteca de Lunargenta"] = {
1238375,
},
["Añadir candelabros de los elfos de sangre"] = {
1238377,
},
["Añadir silla de madera de Lunargenta"] = {
1238378,
},
["Añadir cajón de almacenamiento del Relicario"] = {
1238379,
},
["Añadir alfombra rectangular sin'dorei"] = {
1238380,
},
["Añadir alfombra larga sin'dorei"] = {
1238381,
},
["Añadir alfombra circular sin'dorei"] = {
1238382,
},
["[DNT] Put on a raincloak (neighborhood watch)"] = {
1238383,
},
["Añadir mesa circular de Lunargenta"] = {
1238385,
},
["Añadir mesa de Lunargenta larga"] = {
1238388,
},
["Añadir réplica de máquina topo Hierro Negro"] = {
1238389,
},
["Añadir árbol del Festival de Invierno"] = {
1238390,
},
["Añadir colección de escrituras arathi"] = {
1238391,
},
["Añadir cáliz con joyas de custodio del consejo"] = {
1238393,
},
["Añadir literatura de Dornogal"] = {
1238394,
},
["Añadir literatura de Taelloch"] = {
1238395,
},
["Añadir literatura de Gundargaz"] = {
1238396,
},
["Añadir campanillas violetas silvestres"] = {
1238397,
},
["Añadir campanillas violetas estiradas"] = {
1238398,
},
["Añadir campanillas violetas arqueadas"] = {
1238399,
},
["Añadir lechuga algariana"] = {
1238400,
},
["Añadir ruleta de la S.U.E.R.T.E. de El Gallagio"] = {
1238401,
},
["Añadir cohete sin propulsión a cohete"] = {
1238402,
},
["[DNT] [AUTOGEN] Collect Relaxing Goblin Beach Chair with Cup Gripper - DO NOT USE - new asset"] = {
1238403,
},
["Añadir asiento puf de Minahonda"] = {
1238404,
},
["Añadir cama acogedora de cuatro tubos"] = {
1238405,
},
["Añadir estantería de Minahonda"] = {
1238406,
},
["Añadir flamenco \"elegante\" de jardín"] = {
1238407,
},
["Añadir bañera oxidada con retales"] = {
1238408,
},
["Añadir paraguas goblin reforzado"] = {
1238409,
},
["Añadir estante de muro de Minahonda"] = {
1238410,
},
["Añadir banco atornillado oxidado"] = {
1238411,
},
["Añadir silla con resortes de Minahonda"] = {
1238412,
},
["Añadir mesa redonda de Minahonda"] = {
1238413,
},
["Añadir barril de Fuegoscoria"] = {
1238414,
},
["Añadir fila de luces goblins ostentosas al almacenamiento"] = {
1238415,
},
["Collect [DNT] Spring-Powered Pointer - DO NOT USE - new asset coming"] = {
1238416,
},
["Añadir cerca de Minahonda"] = {
1238417,
},
["Añadir poste de cerca de Minahonda"] = {
1238418,
},
["Añadir poste de luz muy fiable de Minahonda"] = {
1238419,
},
["Añadir barril de almacenamiento con placas oxidadas"] = {
1238420,
},
["Añadir cajón de almacenamiento con placas oxidadas"] = {
1238422,
},
["Añadir cofre de almacenamiento con ruedas trituradoras"] = {
1238423,
},
["Añadir fuente con propulsión a cohete"] = {
1238424,
},
["Añadir puesto del mercado de Minahonda"] = {
1238425,
},
["Añadir surtido de depredador kaheti"] = {
1238426,
},
["Añadir hiedra reptante de esquina"] = {
1238427,
},
["Añadir arbusto de boj pequeño"] = {
1238428,
},
["Añadir montoncito de margaritas"] = {
1238429,
},
["Añadir candelabros encantados de los elfos de sangre"] = {
1238430,
},
["Añadir cuadro \"El borde de Val'sharah\""] = {
1238431,
},
["Añadir escrito sobre intrigas de Lunargenta"] = {
1238432,
},
["Añadir caja de madera de Forjatiniebla"] = {
1238433,
},
["Añadir cesta de mimbre"] = {
1238434,
},
["Añadir cesta de mimbre vacía"] = {
1238435,
},
["Añadir cama de madera recia"] = {
1238437,
},
["Caída en picado tajante"] = {
1238439,
1238440,
},
["[DNT] Channel: Infuse Area With Void"] = {
1238441,
},
["[DNT] Hydra Head 1 Cosmetic Channel"] = {
1238452,
},
["How to Train Your Protegee Path Decision - 1 (Farstrider) (DNT)"] = {
1238455,
},
["How to Train Your Protegee Path Decision - 2 (Blood Knight) (DNT)"] = {
1238456,
},
["How to Train Your Protegee Path Decision - 3 (Magister) (DNT)"] = {
1238457,
},
["[DNT] Hydra Head 2 Cosmetic Channel"] = {
1238458,
},
["11.2 Delves - Ethereals - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1238459,
},
["Tether Pull Trigger [DNT]"] = {
1238460,
1245954,
},
["[DNT] Hydra Head 3 Cosmetic Channel"] = {
1238461,
},
["Golpes marcados"] = {
1238462,
},
["Nivel de mundo heroico"] = {
1238465,
1238841,
1238853,
1238860,
1238870,
1241193,
},
["[DNT] [AUTOGEN] Collect Schmancy Goblin String Lights - DO NOT USE"] = {
1238470,
},
["[DNT] [AUTOGEN] Collect Chair for Testing Decor Limits - do not use"] = {
1238471,
},
["[DNT] [AUTOGEN] Collect Chair - do not use"] = {
1238472,
},
["Añadir ataúd de madera recia"] = {
1238473,
},
["Añadir ataúd de madera abierto"] = {
1238475,
},
["Añadir tapa de ataúd de madera"] = {
1238476,
},
["Añadir puerta interior de madera recia"] = {
1238477,
},
["Añadir ventana de Villadorada"] = {
1238478,
},
["Añadir percha de grifo"] = {
1238479,
},
["Añadir bandeja de fruta pequeña"] = {
1238480,
},
["Añadir fuente tallada en piedra grande"] = {
1238481,
},
["Añadir fuente tallada en piedra pequeña"] = {
1238482,
},
["Collect [DNT] Stormwind Interior Pillar - DO NOT USE"] = {
1238483,
},
["Collect [DNT] Stormwind Interior Wall - DO NOT USE"] = {
1238484,
},
["Collect [DNT] Stormwind Interior Doorway - DO NOT USE"] = {
1238485,
},
["Collect [DNT] Stormwind Interior Narrow Wall - DO NOT USE"] = {
1238486,
},
["Añadir puesto del mercado de Ventormenta vacío"] = {
1238487,
},
["Momento de ansia"] = {
1238488,
1238495,
},
["Añadir puesto de vendedor de legumbres de Ventormenta"] = {
1238489,
},
["Añadir puesto de vendedor de productos de Ventormenta"] = {
1238490,
},
["Añadir puesto de mercader de especias de Ventormenta"] = {
1238491,
},
["Añadir regalo de Gilneas"] = {
1238492,
},
["Añadir muro de estantería discreto"] = {
1238493,
},
["Añadir laurel encantador"] = {
1238494,
},
["Añadir mesa de madera cubierta"] = {
1238496,
},
["Collect [DNT] Sturdy Wooden Table - DO NOT USE"] = {
1238497,
},
["Añadir mesa de madera recia"] = {
1238498,
},
["Añadir estantería de madera recia"] = {
1238500,
},
["Añadir estantería de madera recia alta"] = {
1238501,
},
["Resguardo tejido"] = {
1238502,
},
["Añadir tienda abierta recia"] = {
1238503,
},
["Añadir tienda de refugio recia"] = {
1238504,
},
["Añadir carro techado recio"] = {
1238505,
},
["Añadir carro abierto recio"] = {
1238506,
},
["Añadir carro cubierto recio"] = {
1238507,
},
["Añadir cuadro \"Salida del sol sobre el cañón\""] = {
1238508,
},
["Añadir estante de madera recia"] = {
1238509,
},
["Añadir pozo bien construido"] = {
1238510,
},
["Añadir carretilla de madera recia"] = {
1238511,
},
["Collect [DNT] Sturdy Wooden Interior Pillar - DO NOT USE"] = {
1238512,
},
["[DNT] [AUTOGEN] Collect Plain Interior Wall - DO NOT USE"] = {
1238513,
},
["Collect {DNT] Plain Interior Doorway - DO NOT USE"] = {
1238514,
},
["[DNT] [AUTOGEN] Collect Plain Interior Narrow Wall - DO NOT USE"] = {
1238515,
},
["Añadir pilar interior de madera recia"] = {
1238516,
},
["Añadir muro interior sencillo"] = {
1238517,
},
["Añadir umbral interior sencillo"] = {
1238519,
},
["Añadir muro estrecho interior sencillo"] = {
1238520,
},
["Añadir cómoda de Suramar"] = {
1238521,
},
["Añadir escritorio de estudio sin'dorei"] = {
1238522,
},
["Añadir chimenea con colmillos"] = {
1238523,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Interior Wall - DO NOT USE"] = {
1238524,
},
["Añadir telarañas del techo"] = {
1238525,
},
["Añadir tienda de telarañas"] = {
1238526,
},
["Añadir telarañas colgantes pequeñas"] = {
1238527,
},
["Añadir telarañas colgantes grandes"] = {
1238528,
},
["Añadir pilar de telarañas"] = {
1238529,
},
["Añadir tambor Monte Alto grande"] = {
1238530,
},
["Añadir cerca de cuero tauren"] = {
1238531,
},
["Añadir poste de cerca tauren"] = {
1238532,
},
["Añadir olla de sopa tauren"] = {
1238533,
},
["Añadir maíz blanqueado y seco"] = {
1238534,
},
["Añadir estantería abandonada"] = {
1238535,
},
["Inoculando polvo de Aln"] = {
1238538,
1239029,
1285991,
},
["Añadir farol de nave oscura"] = {
1238539,
},
["Añadir tambor ritual Zandalari"] = {
1238542,
},
["Añadir aplique Zandalari"] = {
1238543,
},
["Añadir lámpara de cráneo de fuego Zandalari"] = {
1238544,
},
["Añadir cerca de Zuldazar"] = {
1238545,
},
["Añadir poste de cerca de Zuldazar"] = {
1238546,
},
["Añadir Akunda del Tapiz"] = {
1238547,
},
["Añadir tapiz Zanchuli"] = {
1238548,
},
["[DNT] [AUTOGEN] Collect Partition Doorway (WMO) - DO NOT USE"] = {
1238549,
},
["[DNT] [AUTOGEN] Collect Partition Pillar (WMO) - DO NOT USE"] = {
1238550,
},
["Añadir cama de Karabor"] = {
1238551,
},
["Añadir estantería draénica"] = {
1238552,
},
["Añadir topiaria esférica draénica"] = {
1238553,
},
["Añadir cofre de almacenamiento draénico"] = {
1238556,
},
["Añadir luz colgante de draenetista"] = {
1238557,
},
["Añadir blandón Hierro Negro"] = {
1238558,
},
["Añadir tienda de expedición Hierro Negro"] = {
1238559,
},
["Añadir bandeja de humano hambriento"] = {
1238560,
},
["Añadir tempestad de libro de la Guardia de Tirisfal"] = {
1238561,
},
["Añadir banco de madera orco"] = {
1238562,
},
["Añadir olla de Draenor"] = {
1238563,
},
["Añadir litera Roca Negra"] = {
1238564,
},
["Añadir caja fuerte Roca Negra"] = {
1238565,
},
["Añadir aplique de Orgrimmar"] = {
1238566,
},
["Añadir emblema de batalla de la Horda"] = {
1238567,
},
["Añadir expositor de armas Roca Negra"] = {
1238568,
},
["Añadir armamento forjado por los orcos"] = {
1238569,
},
["Añadir estantería Lobo Gélido"] = {
1238570,
},
["Añadir blandón de señales de Durotar"] = {
1238571,
},
["Añadir blandón colgante de Durotar"] = {
1238573,
},
["Añadir poste de cerca orco"] = {
1238574,
},
["Añadir reposapiés Grito de Guerra"] = {
1238575,
},
["Añadir mesa redonda Lobo Gélido"] = {
1238576,
},
["Añadir estufa comunitaria orca"] = {
1238577,
},
["Añadir tablón de hachas-dardo Lobo Gélido"] = {
1238578,
},
["Añadir cuadro \"El archimago caído\""] = {
1238579,
},
["Añadir cuadro \"El estudio final\""] = {
1238580,
},
["Escudo espinoso"] = {
1238581,
1238588,
},
["Añadir cuadro \"Noche en la Hacienda Enjoyada\""] = {
1238582,
},
["Añadir silla élfica de respaldo alto antigua"] = {
1238585,
},
["Añadir tótem de los Monte Alto"] = {
1238586,
},
["Añadir blandón de Tótem del Trueno"] = {
1238587,
},
["Añadir canoa de Toro de Piedra"] = {
1238589,
},
["Añadir cesta fluvial blanqueada"] = {
1238590,
},
["Añadir tambor Monte Alto pequeño"] = {
1238591,
},
["Collect [DNT] Tauren Hanging Brazier - DO NOT USE - new asset"] = {
1238592,
},
["Añadir blandón de guerrero bravo"] = {
1238593,
},
["Añadir red de Recodo del Río"] = {
1238594,
},
["Añadir jarra de Recodo del Río"] = {
1238595,
},
["Añadir cofre de almacenamiento tauren"] = {
1238596,
},
["Añadir cofre de almacenamiento Cuerno del Cielo"] = {
1238597,
},
["Añadir molino de viento vertical tauren"] = {
1238598,
},
["Añadir estandarte de la Reina Alma en Pena"] = {
1238599,
},
["Añadir barril con franjas de Lordaeron"] = {
1238600,
},
["Añadir bote de añublo inerte"] = {
1238601,
},
["Añadir silla de madera de Tirisfal"] = {
1238602,
},
["Añadir silla con pinchos de los Renegados"] = {
1238603,
},
["Añadir cajón con franjas de Lordaeron"] = {
1238604,
},
["Añadir cajón con franjas de Lordaeron abierto"] = {
1238605,
},
["Añadir farol de Lordaeron"] = {
1238606,
},
["Añadir farol colgante de Lordaeron"] = {
1238608,
},
["Añadir farol Fuegoañublo"] = {
1238609,
},
["Añadir farol colgante Fuegoañublo"] = {
1238610,
},
["Añadir mesa tachonada de los Renegados"] = {
1238612,
},
["Añadir mesa de planes de guerra de los Renegados"] = {
1238613,
},
["Añadir mesa larga de los Renegados"] = {
1238614,
},
["Añadir tienda de guerra de los Renegados grande"] = {
1238615,
},
["Añadir tienda de guerra de los Renegados pequeña"] = {
1238616,
},
["Añadir aplique de Lordaeron"] = {
1238618,
},
["Añadir aplique Fuegoañublo"] = {
1238619,
},
["Añadir antorcha de Lordaeron"] = {
1238620,
},
["Añadir antorcha Fuegoañublo"] = {
1238621,
},
["Añadir cofre con pinchos de Entrañas"] = {
1238622,
},
["Añadir expositor de armas con pinchos de Lordaeron"] = {
1238624,
},
["Añadir bandeja de langosta al estilo de Boralus"] = {
1238625,
},
["Semillas como balas"] = {
1238626,
1238630,
1238638,
1238642,
},
["Añadir cama Zandalari dorada"] = {
1238627,
},
["Añadir banco de trol cansado"] = {
1238628,
},
["Añadir estantería de Gonk"] = {
1238629,
},
["Añadir calesa Zandalari"] = {
1238631,
},
["Añadir taburete de Zuldazar"] = {
1238632,
},
["Añadir forja de Dazar'alor"] = {
1238633,
},
["Añadir gong dorado de Bwonsamdi"] = {
1238634,
},
["Collect [DNT] Zuldazar Cook's Griddle - DO NOT USE"] = {
1238635,
1250577,
},
["Añadir ídolo de Rezan, loa de los reyes"] = {
1238637,
},
["Añadir ídolo de Pa'ku, maestra de los vientos"] = {
1238639,
},
["Añadir tienda de mercado de Dazar'alor"] = {
1238641,
},
["Añadir máscara pequeña de Bwonsamdi, loa de las tumbas"] = {
1238643,
},
["Añadir altar de loa dorado"] = {
1238645,
},
["Collect [DNT] Zandalari Wall Shelf - DO NOT USE"] = {
1238646,
},
["Añadir mesa Zandalari dorada"] = {
1238647,
},
["Comunión con la naturaleza"] = {
1238648,
},
["Añadir tienda de Dazar'alor roja"] = {
1238649,
},
["Añadir escrito venthyr sobre pecados imperdonables"] = {
1238650,
},
["Añadir ataúd de Rémol"] = {
1238651,
},
["Añadir tapa de ataúd de Rémol"] = {
1238652,
},
["Añadir cerca de Lordaeron"] = {
1238653,
},
["Añadir poste de cerca de Lordaeron"] = {
1238654,
},
["[DNT] [AUTOGEN] Collect Green Book of Runes - DO NOT USE"] = {
1238655,
},
["Añadir silla de madera tachonada"] = {
1238657,
},
["Añadir mesa de cocina pandaren"] = {
1238658,
},
["Añadir muro de piedra pandaren"] = {
1238659,
},
["Añadir taburete cuna pandaren"] = {
1238661,
},
["Añadir mesa cuadrada pandaren"] = {
1238662,
},
["Añadir mesa de madera pandaren"] = {
1238663,
},
["Añadir cama de madera gilneana"] = {
1238664,
},
["Añadir banco gilneano"] = {
1238665,
},
["Añadir caldera gilneana"] = {
1238666,
},
["Añadir gallinero de huargen"] = {
1238667,
},
["[DNT] [AUTOGEN] Collect Gilnean Problem Solver - Do Not Use - Updated Asset Available"] = {
1238668,
},
["Añadir barrica de celebración gilneana"] = {
1238669,
},
["Añadir lámpara de piedra Zandalari"] = {
1238670,
},
["Añadir mascara majestuosa de Bwonsamdi, loa de las tumbas"] = {
1238671,
},
["Forma fusionada"] = {
1238672,
},
["Generic - Root Self: 30 seconds (Hufton)"] = {
1238674,
},
["Depredador subterráneo"] = {
1238677,
},
["Voluntad de Escarcha"] = {
1238680,
},
["Paso del éter"] = {
1238684,
},
["Festín de la miseria"] = {
1238687,
1238725,
1249737,
},
["Fragmentos de cristalvacío"] = {
1238693,
},
["Caminando por las raíces: Regreso"] = {
1238695,
},
["Barrera de cristalvacío"] = {
1238697,
},
["Cultivo invasivo"] = {
1238698,
},
["Informe de Leona sobre Adarus para Verana"] = {
1238707,
},
["Inquisidor épico"] = {
1238717,
},
["Inquisidor poco común"] = {
1238718,
},
["Inquisidor legendario"] = {
1238722,
},
["Conjunto épico"] = {
1238723,
},
["Inquisidor común"] = {
1238724,
},
["Basilisco de escoria"] = {
1238729,
},
["Añadir silla de Orgrimmar"] = {
1238730,
},
["Añadir blandón tosco"] = {
1238731,
},
["Rajar esencia"] = {
1238737,
},
["[DNT] Vote To Abandon Stun Visual - LSH"] = {
1238738,
},
["Forjaalmas"] = {
1238739,
},
["Danza del éter"] = {
1238741,
1238745,
1238748,
},
["Cercenar tobillo"] = {
1238744,
},
["[DNT] Cosmetic Rutaani Holy Missile"] = {
1238746,
},
["Puñalada en los riñones"] = {
1238747,
},
["Apuñalar el hígado"] = {
1238749,
},
["Añadir blandón elevado de Muro de Hielo"] = {
1238752,
},
["Añadir carretilla haranir recia"] = {
1238753,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_Handcart02.m2"] = {
1238754,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_GreatVault02.m2"] = {
1238755,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_RowBoat_Oar01.m2"] = {
1238756,
},
["Añadir tocador elegante encantado"] = {
1238757,
},
["Efigie de inanición"] = {
1238760,
},
["Descarga de succión"] = {
1238761,
1238762,
1238763,
},
["Lanza rompeterra"] = {
1238779,
1238780,
1238781,
1238782,
},
["[DNT] Ping Sheep"] = {
1238783,
},
["11.2 Delves - Ethereals - AI Behavior: Levitate (Hufton)"] = {
1238786,
},
["Caldero de Ecos"] = {
1238789,
},
["Profundidades sobrecargadas"] = {
1238795,
},
["Leyendas perdidas - Completar"] = {
1238797,
},
["[DNT] Cosmetic Rutaani Holy Missile Area Units"] = {
1238800,
},
["[DNT] Cosmetic Rutaani Missile Area Lashers Only"] = {
1238802,
},
["[DNT] Sound - Sound Bus Override - Open World Player Sound Reduction"] = {
1238806,
},
["[DNT] Cosmetic Rutaani Use With Channel Hands Aura"] = {
1238808,
},
["Óculo demoníaco"] = {
1238810,
},
["[DNT] Ping Sheep Dog"] = {
1238812,
},
["Tipo de enemigo y control de masas"] = {
1238815,
},
["[DNT] Azerite Shader"] = {
1238822,
},
["Dracohalcón espectral presto"] = {
1238827,
},
["Tromba de eco"] = {
1238834,
1238838,
1238844,
1238869,
1238872,
1238906,
},
["[DNT] Transparent VFX Ghostly Cosmetic"] = {
1238839,
},
["Golpe astillado"] = {
1238840,
},
["Himno de partida"] = {
1238846,
1238848,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - FIXUP  Reset Stats and Scores"] = {
1238850,
},
["Maestría: El monstruo interior"] = {
1238855,
},
["Nivel de mundo normal"] = {
1238856,
1238862,
1305100,
},
["Raíces frenéticas"] = {
1238857,
},
["[DNT] Cosmetic Saptor Jump Charge"] = {
1238863,
},
["Tempestad resonante"] = {
1238873,
1238874,
1238875,
1238878,
},
["[DNT] Cosmetic Grovecrawler Spit Missile Dest"] = {
1238877,
},
["Bruma otoñal concentrada"] = {
1238883,
},
["Tell Player Send Farstrider Event (DNT)"] = {
1238887,
},
["Send Farstrider Defeat Event (DNT)"] = {
1238888,
},
["[DNT] Cosmetic Hydra Beam Channel"] = {
1238889,
},
["Send Blood Knight Defeat Event (DNT)"] = {
1238893,
},
["Tell Player Send Blood Knight Event (DNT)"] = {
1238894,
},
["Los resguardos"] = {
1238899,
},
["Maestría de la tumba"] = {
1238900,
1238902,
},
["Obra maestra"] = {
1238903,
1271387,
},
["[DNT] Emote WorkNoSheathe + Cloud"] = {
1238905,
},
["Cosechador náufrago"] = {
1238913,
},
["Botón rojo pequeño"] = {
1238914,
1238939,
1238940,
1246977,
},
["Colega de nieve diminuto"] = {
1238915,
},
["[DNT] Flying Enabled"] = {
1238916,
},
["Añadir mesilla de noche de Orgrimmar"] = {
1238933,
},
["Añadir cofre de madera duradero"] = {
1238935,
},
["Añadir sillón encantador ancho"] = {
1238936,
},
["Añadir alacena con refuerzos de hierro"] = {
1238937,
},
["Añadir chimenea del Refugio Alblanco"] = {
1238938,
},
["Invocar trampa de goblin"] = {
1238941,
},
["Misil de trampero"] = {
1238942,
1238952,
1238953,
},
["Cólera de Aln'hara"] = {
1238946,
1239054,
},
["Añadir piedra lunar Tejesueños con runas"] = {
1238948,
},
["Añadir escritorio de madera de trabajador"] = {
1238949,
},
["[DNT] [AUTOGEN] Collect Cornerstone 02 - DO NOT USE"] = {
1238950,
},
["Fundehuesos"] = {
1238954,
1238956,
1238960,
1238964,
1238968,
},
["¡Aparece un visitante!"] = {
1238961,
1238966,
1238967,
1239693,
1241045,
1241046,
1241047,
},
["¡Los refuerzos están cerca!"] = {
1238963,
1241048,
},
["DNT Rally Portal"] = {
1238965,
},
["Voto de venganza"] = {
1238975,
1238976,
1238977,
1238980,
1238984,
1238985,
1239135,
1239136,
},
["Eagle Event [DNT]"] = {
1238986,
},
["[DNT] Wayward Sheep"] = {
1238988,
},
["Recolectar bayas"] = {
1239001,
},
["[dnt] Cosmetic - Fly and Use"] = {
1239005,
},
["Añadir cama con colmillos de Orgrimmar"] = {
1239012,
},
["Añadir espejo de pie con refuerzos de hierro"] = {
1239013,
},
["Añadir ventana de Suramar ensombrecida"] = {
1239014,
},
["Añadir ventana de Suramar elaborada"] = {
1239015,
},
["Añadir ventana ocre octagonal"] = {
1239016,
},
["Añadir ventana ocre del lagar"] = {
1239017,
},
["Añadir ventana ocre ornamental"] = {
1239018,
},
["[DNT] [AUTOGEN] Collect Cornerstone 01 - DO NOT USE"] = {
1239019,
},
["<DNT> Transform Scale"] = {
1239025,
},
["<DNT> Transform Scale Large"] = {
1239026,
},
["Defenderse"] = {
1239027,
},
["Residuo de Vacío"] = {
1239036,
1239037,
1239039,
},
["Channeling (DNT)"] = {
1239042,
1239043,
},
["Estanque para salmones"] = {
1239051,
1239053,
1239214,
1239218,
},
["Sexto sentido"] = {
1239058,
1239120,
1239121,
1239122,
1239151,
},
["Siphoned Already! [DNT]"] = {
1239063,
},
["Ramillete con gusto"] = {
1239067,
},
["Captured Cultist (DNT)"] = {
1239070,
1239071,
1239163,
},
["Aprender juguete: Eco de Xal'atath, Daga del Imperio Negro"] = {
1239072,
1239110,
},
["Determine Targets for Kill Credit [DNT]"] = {
1239076,
1270482,
1289060,
},
["Disparo al tobillo"] = {
1239079,
},
["Aspecto del fin"] = {
1239080,
1239111,
1239112,
1239119,
1239128,
1239129,
1239167,
1239183,
},
["Colapso de gravedad"] = {
1239089,
1239095,
1239098,
1255453,
},
["Arma inferior"] = {
1239091,
1239276,
1239282,
},
["Huracanado"] = {
1239099,
1241004,
1241007,
1241008,
1241009,
},
["Trasladador de la Guardia de las Sombras"] = {
1239107,
},
["Ensordecedor"] = {
1239117,
},
["[DNT] Cosmetic - Sleeping Murloc"] = {
1239118,
},
["Fall go splat [DNT]"] = {
1239124,
1239125,
},
["Algo no va bien"] = {
1239126,
},
["Tranquilización Cósmica"] = {
1239134,
},
["Quemadura cósmica"] = {
1239137,
},
["Marea de luz del Vacío"] = {
1239138,
1245962,
1247592,
1247593,
1247594,
1248162,
1248163,
1248462,
1248463,
},
["[DNT] Magical Mischief"] = {
1239140,
},
["Destrozar conducto"] = {
1239141,
},
["Mini Daz'ti"] = {
1239142,
},
["Conclusión crítica"] = {
1239144,
},
["¿Quieres hacha?"] = {
1239145,
1239147,
},
["Invitado en Zul'Aman"] = {
1239146,
},
["Sobrecargado..."] = {
1239148,
},
["Bendición: Presión de Nalorakk"] = {
1239152,
1239223,
1239295,
},
["Heridas más profundas"] = {
1239153,
},
["Senda del Devoratodo"] = {
1239155,
},
["Bendición: Argucia de Halazzi"] = {
1239158,
1239217,
1239293,
},
["Añadir muro interior de Bel'ameth"] = {
1239159,
},
["Añadir pilar interior redondo de Bel'ameth"] = {
1239160,
},
["Añadir umbral interior de Bel'ameth"] = {
1239161,
},
["Añadir muro estrecho interior de Bel'ameth"] = {
1239162,
},
["Bendición: Vendaval de Akil'zon"] = {
1239164,
1239215,
1239292,
},
["Desbordamiento elemental"] = {
1239170,
},
["Bendición: Imperecefuego de Jan'alai"] = {
1239171,
1239180,
1239181,
1239220,
1239294,
},
["Bola de nieve rodante"] = {
1239176,
1240712,
1255501,
},
["Magmático"] = {
1239177,
1241095,
1241096,
1241098,
1241099,
},
["Bendición: Imperecefuego"] = {
1239178,
},
["Tempestuoso"] = {
1239182,
},
["Añadir pilar interior redondo de Lunargenta"] = {
1239185,
},
["Teleport Clone Behind (DNT)"] = {
1239189,
},
["Añadir muro estrecho interior de Lunargenta"] = {
1239192,
},
["Añadir muro interior de Lunargenta"] = {
1239193,
},
["<DNT> Learn 1st and 2nd Durable Information Storage Container Abilities"] = {
1239198,
},
["Virulento"] = {
1239200,
},
["Vínculo cósmico"] = {
1239211,
1239213,
},
["Resguardo frenético"] = {
1239216,
},
["Tormenta de frenesí"] = {
1239224,
1239226,
},
["Estudio de la muerte"] = {
1239231,
1239232,
},
["Emote [DNT]"] = {
1239235,
},
["[DNT]Check interrupt"] = {
1239238,
},
["[DNT] Loa Blessing - Controller"] = {
1239239,
1239287,
},
["[DNT] Ping 02"] = {
1239250,
1267117,
},
["Eco oscuro"] = {
1239252,
},
["Blood Elf - Hold Book + Channel Spell [DNT]"] = {
1239257,
},
["Light Shield [DNT]"] = {
1239258,
1283897,
},
["Return Home - Finish [DNT]"] = {
1239259,
},
["Cruz de conquistador"] = {
1239261,
1239262,
1239263,
1239264,
1239271,
1246540,
1251233,
1251234,
1251235,
},
["Conversation Aura: Roar [DNT]"] = {
1239266,
},
["Channel: Void Orb (Can Move) [DNT]"] = {
1239277,
1239369,
},
["[DNT] Cosmetic - Suspended in shadow"] = {
1239285,
},
["[DNT] Skyriding Slipstreams Active"] = {
1239297,
},
["Recolectar manzanas"] = {
1239300,
},
["Reuniendo suministros"] = {
1239303,
},
["Repartiendo de suministros"] = {
1239304,
},
["Lanzar elixir"] = {
1239306,
},
["Lanzar elixir (impacto)"] = {
1239308,
},
["Fractura entrópica"] = {
1239309,
1239310,
1239312,
1239316,
},
["Nieblas densas"] = {
1239318,
1239347,
1239606,
},
["Sangre de áspora"] = {
1239319,
},
["Push Loot Arcane Transfer Staff and Private Convo 1(DNT)"] = {
1239324,
},
["Push Loot Arcane Transfer Staff and Private Convo 2 (DNT)"] = {
1239325,
},
["Push Loot Arcane Transfer Staff and Private Convo 3 (DNT)"] = {
1239326,
},
["Rush [DNT]"] = {
1239328,
},
["Cancel Private Convos (DNT)"] = {
1239329,
},
["Cosmic Burn Visual"] = {
1239330,
},
["Glide [DNT]"] = {
1239331,
},
["Double Jump [DNT]"] = {
1239333,
},
["Añadir forja de Muro de Hielo"] = {
1239337,
},
["Añadir blandón de señales ancestral"] = {
1239338,
},
["Añadir resuelveproblemas gilneano"] = {
1239339,
},
["Añadir pérgola de noble gilneano"] = {
1239340,
},
["Añadir pérgola de rosas arqueada"] = {
1239342,
},
["Añadir muro de piedra gilneano"] = {
1239343,
},
["Channel: Void Orb (Flier Carrying) [DNT]"] = {
1239348,
},
["[DNT] Summon Queue Bunny pt. 2"] = {
1239353,
},
["[DNT] Summon Queue Bunny pt. 1"] = {
1239354,
},
["Flecha contagiada"] = {
1239356,
1239384,
1239385,
1239422,
1239424,
1264364,
},
["[DNT] I'm Queuing"] = {
1239357,
},
["Estabilización de fase"] = {
1239358,
},
["Céfiro de gravedad"] = {
1239359,
},
["[DNT] Lorewalking Teleport to Base"] = {
1239361,
1239362,
1239378,
1239383,
1239389,
1239406,
1239444,
1239446,
1239452,
1243403,
1262494,
1272381,
1272448,
1277657,
1285969,
1285989,
1286060,
1286175,
1286176,
1286231,
1286232,
1286255,
1286391,
1286425,
1286427,
1287401,
1290136,
1290184,
1290185,
1298105,
1310546,
1322562,
1322750,
1329829,
1329830,
},
["Anomalía gravitacional"] = {
1239363,
1251384,
1272378,
},
["Erupción cromática"] = {
1239370,
1239371,
1239387,
1239392,
},
["[DNT] Queue is Moving"] = {
1239373,
},
["[DNT] First in Line"] = {
1239374,
},
["Muerte persistente"] = {
1239377,
},
["Send Runaway Automaton Defeat Event (DNT)"] = {
1239379,
},
["Tell Player Send Final RP Event (DNT)"] = {
1239380,
},
["Salpicadura cromática"] = {
1239386,
},
["Channel: Void Orb (Boss Carrying) [DNT]"] = {
1239391,
},
["Montar en bola de nieve"] = {
1239393,
},
["[DNT] Spawn Portals"] = {
1239395,
1239397,
1239398,
},
["Hold Wine [DNT]"] = {
1239400,
},
["Acometida cósmica"] = {
1239401,
1239494,
},
["Añadir farol humeante de Arroyo Braden"] = {
1239402,
},
["Añadir pozo de espino de Arroyo Braden"] = {
1239404,
},
["Hold Sack [DNT]"] = {
1239411,
},
["Teletransporte de fase 4"] = {
1239417,
},
["Sobrecargando el sifón..."] = {
1239418,
1239419,
1242886,
},
["¡Al fondo con ese!"] = {
1239426,
1239427,
},
["Añadir mercancías gilneanas"] = {
1239430,
},
["Añadir tienda de expedición de Mechasur"] = {
1239431,
},
["Collect [DNT] Smoke Sconce - DO NOT USE - new asset"] = {
1239432,
},
["Añadir baño de lobito"] = {
1239433,
},
["Añadir mesa de madera gilneana"] = {
1239434,
},
["Añadir estante de muro gilneano"] = {
1239435,
},
["Añadir mecedora gilneana"] = {
1239436,
},
["Añadir cerca de madera envejecida"] = {
1239437,
},
["Añadir banco de Bel'ameth"] = {
1239438,
},
["[DNT] [AUTOGEN] Collect Ornamental Kaldorei Glaive - DO NOT USE - new asset coming"] = {
1239439,
},
["Añadir blandón de templo élfico"] = {
1239440,
},
["Ready Anim [DNT]"] = {
1239441,
},
["Oleada armónica"] = {
1239442,
1239443,
1270958,
1271011,
1271045,
},
["Partida de ígnea"] = {
1239447,
1248467,
1248468,
},
["Cortar en pedazos"] = {
1239450,
1255461,
1260819,
1279104,
},
["[DNT] Pulse"] = {
1239458,
1239459,
1241894,
},
["Enable [DNT]"] = {
1239475,
},
["[DNT] Send Event - 12.0 Z4 - Local 14 - Q0708 Accepted (DAS)"] = {
1239476,
},
["Semblante real"] = {
1239480,
},
["[DNT] Shop Spot Bunny - There's a Queue"] = {
1239481,
},
["Energía potencial"] = {
1239483,
1270990,
1271048,
},
["[DNT] Shop Spot Bunny - Remove \"There's a Queue\" Aura"] = {
1239484,
},
["[DNT] Summon Queue Bunny pt. 3"] = {
1239485,
},
["Ofrenda de comida"] = {
1239489,
},
["Aceptar ofrenda"] = {
1239491,
},
["Incursión caótica"] = {
1239492,
1239493,
},
["Aparición de Cromi"] = {
1239496,
},
["Lira melancólica"] = {
1239497,
1239504,
1263887,
1263888,
1263889,
1263891,
},
["Client Scene Checker (DNT)"] = {
1239500,
},
["Cadáveres de fases 1, 2 y 3"] = {
1239501,
},
["Disparo plateado"] = {
1239502,
1260723,
},
["Cadáveres"] = {
1239505,
1241708,
1258851,
},
["Crear ofrenda"] = {
1239511,
},
["Extraer la esencia"] = {
1239513,
},
["Embate del éter"] = {
1239514,
1239516,
1239521,
},
["Vertiendo"] = {
1239517,
},
["10.1.0 Diablo Promo - Summon TG - Spawn Jump"] = {
1239518,
},
["[DNT] Food Supply Tracker"] = {
1239522,
},
["Añadir umbral interior de Lunargenta"] = {
1239527,
},
["¡Aparece un portal!"] = {
1239530,
1239712,
},
["Neblina tenue"] = {
1239531,
1239532,
1247638,
1247639,
},
["Cromi se va"] = {
1239534,
},
["Segunda ración"] = {
1239537,
},
["Devorar: Sigilo de llamas"] = {
1239540,
},
["[DNT] Override"] = {
1239564,
1239587,
1239589,
1239593,
1239594,
1239629,
1239630,
1239631,
1239632,
1239634,
},
["Inteligencia demoníaca"] = {
1239569,
},
["Machacando calaveras"] = {
1239575,
},
["Marchitamiento sostenido"] = {
1239577,
},
["Frostmourne RP Credit [DNT]"] = {
1239584,
},
["[DNT] Fire: Line Wall"] = {
1239600,
},
["Llevar cuenco con pescado"] = {
1239605,
1250000,
},
["[DNT] Cosmetic Bonfire Aura"] = {
1239607,
1257705,
},
["Diagnóstico inmediato"] = {
1239608,
1246798,
1246799,
},
["Velocidad visionaria"] = {
1239609,
},
["Conectado"] = {
1239611,
},
["Añadir lámpara de filigrana lunar"] = {
1239613,
},
["Añadir glorieta de madera"] = {
1239614,
},
["Añadir fuente tallada en piedra"] = {
1239615,
},
["Añadir círculo de adoquines de Elwynn"] = {
1239616,
},
["Añadir adoquín de Elwynn"] = {
1239617,
},
["Añadir pareja de adoquines de Elwynn"] = {
1239618,
},
["Añadir montoncillo de adoquines de Elwynn"] = {
1239619,
},
["Combat Phase - Void Decal 02 [DNT]"] = {
1239621,
},
["Imbuida de Luz"] = {
1239622,
},
["Añadir mesa de bar de madera tallada"] = {
1239623,
},
["Eliminar suministros"] = {
1239642,
},
["Locura de la Luz"] = {
1239648,
1242550,
1243188,
1247753,
1247960,
1247981,
1253902,
1253903,
1255708,
1255710,
},
["Destrozando"] = {
1239653,
1239659,
},
["Besos intensos"] = {
1239664,
1239665,
1239668,
1239688,
},
["[DNT] FIRE VFX TEST"] = {
1239666,
},
["[DNT] Ping Mean Summon"] = {
1239670,
},
["[DNT] Lightwood Weapon Swap"] = {
1239673,
},
["Añadir escritorio de burócrata de Orgrimmar"] = {
1239679,
},
["Añadir chimenea de los Sabiomar"] = {
1239680,
},
["Partir por la mitad"] = {
1239681,
},
["Talando madera"] = {
1239682,
},
["[DNT] Phase Shift"] = {
1239683,
1297368,
},
["Machacador de madera de Luz"] = {
1239684,
},
["Lanzar machacador de madera de Luz"] = {
1239685,
},
["Alma demoníaca desenfrenada"] = {
1239689,
},
["¡Aparece otro portal!"] = {
1239694,
},
["[DNT] AI Brains - Kneeling, Inspecting [WIP]"] = {
1239701,
},
["[DNT] AI Brains - Kneeling, Inspecting"] = {
1239702,
},
["[DNT] Trader Hint"] = {
1239704,
1239777,
1239778,
1239779,
1239780,
1239782,
1239783,
1239786,
1239787,
},
["Niebla del Vacío"] = {
1239705,
1269590,
1271416,
},
["Intercambio de alma"] = {
1239714,
},
["Cristal de memoria k'areshi"] = {
1239717,
1240555,
1240556,
1240557,
1240558,
1240559,
1241321,
1244024,
},
["¡Más alto!"] = {
1239719,
},
["Faucescarcha"] = {
1239722,
},
["Portal parpadeante"] = {
1239725,
1239752,
1256937,
},
["Poseer mueble"] = {
1239730,
1239734,
1239968,
1247401,
1247402,
},
["Vórtice de flor de Luz"] = {
1239738,
1239741,
1239799,
},
["[DNT] Cowering from Weather pt. 1"] = {
1239747,
},
["[DNT] Lightbloom Vortex Cosmetics"] = {
1239748,
},
["Invocar portal parpadeante"] = {
1239749,
},
["¡TORMENTA DE PORTAL!"] = {
1239753,
},
["Empalar alma"] = {
1239754,
1239757,
1239758,
1239761,
},
["Zancada de alma"] = {
1239756,
},
["Guardian: Taelia  (DNT)"] = {
1239759,
},
["Taelia"] = {
1239760,
},
["Guardian: Salandria  (DNT)"] = {
1239763,
},
["Salandria"] = {
1239764,
},
["Cancelar guardianes"] = {
1239765,
},
["Barrido Arcano"] = {
1239766,
1292515,
},
["Summon Paladins (DNT)"] = {
1239767,
},
["Partetierra"] = {
1239768,
},
["Pisotear sombras"] = {
1239770,
},
["Golpe místico"] = {
1239773,
},
["[DNT] Teleport to Oribos"] = {
1239784,
1239785,
},
["Recuerdo destrozado del naaru"] = {
1239790,
},
["Machaque místico"] = {
1239792,
},
["Animar a jugador"] = {
1239801,
},
["Tierra terraformada"] = {
1239802,
1239804,
},
["Quemadura de Luz del vórtice"] = {
1239806,
},
["Añadir cama de plumas de Shala'nir"] = {
1239813,
},
["Añadir cerca de piedra kaldorei"] = {
1239814,
},
["Añadir poste de cerca de piedra kaldorei"] = {
1239815,
},
["Añadir asiento acolchado kaldorei"] = {
1239816,
},
["Añadir mesa redonda élfica"] = {
1239817,
},
["Añadir estante de muro kaldorei"] = {
1239818,
},
["Añadir tesoro escondido kaldorei"] = {
1239819,
},
["Añadir barril de Bel'ameth"] = {
1239820,
},
["Cólera de celador"] = {
1239821,
1260581,
},
["Fuego de Luz"] = {
1239824,
1239825,
1256260,
},
["Añadir poste de luz de media luna"] = {
1239827,
},
["Haces de Fuego de Luz"] = {
1239830,
1239919,
1253796,
},
["[DNT] Market Adds Summon Dummy"] = {
1239834,
},
["AI Brains - WALean Breakable (VAR 01,02) (DNT)"] = {
1239839,
},
["Holding Knife [DNT]"] = {
1239840,
},
["[DNT] Ping Void Stalk"] = {
1239842,
},
["[DNT] Track and Face Demon Creator"] = {
1239843,
1289992,
},
["[DNT] Kill Critter"] = {
1239846,
},
["[DNT] In Plot"] = {
1239847,
},
["Golpe desde el cielo"] = {
1239855,
1239856,
1282766,
},
["Oleada criogénica"] = {
1239860,
1239871,
},
["[DNT]Machine opening + Energy visual buff"] = {
1239862,
1246963,
1246988,
},
["[DNT] Cowering from Weather pt. 2"] = {
1239863,
},
["[DNT]Machine close + closed buff"] = {
1239865,
1247208,
},
["[DNT] - Lightbloom"] = {
1239866,
1239867,
1239869,
},
["[DNT]I am alive!!!!"] = {
1239868,
},
["Cólera gélida"] = {
1239874,
1297723,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Cambio de forma: lechúcico lunar"] = {
1239882,
1260585,
},
["Cambio de forma: haranir"] = {
1239883,
},
["Cambio de forma: oso"] = {
1239885,
},
["Dije de inteligencia"] = {
1239887,
1239890,
},
["[DNT] Nature Casting"] = {
1239898,
},
["Gran dije de adepto"] = {
1239903,
1239905,
},
["Gran dije de la serpiente"] = {
1239909,
1239911,
},
["Dije de destreza"] = {
1239913,
1239914,
},
["Dije de fuerza"] = {
1239915,
1239916,
},
["Dije pequeño de inercia"] = {
1239917,
1239918,
},
["Dije pequeño de vida"] = {
1239922,
1239923,
},
["Dije de prontitud"] = {
1239928,
1239929,
},
["Dije de competencia"] = {
1239930,
1239931,
},
["Dije de salvajismo"] = {
1239932,
1239933,
},
["Dije de adaptabilidad"] = {
1239935,
1239936,
},
["Gran dije del murciélago"] = {
1239937,
1239938,
},
["Gran dije de la mangosta"] = {
1239940,
1239941,
},
["Santuario hash'ey"] = {
1239950,
},
["[DNT] Callum Anim Replacer"] = {
1239952,
},
["[DNT] Callum Cosmetic Anim 01"] = {
1239957,
},
["Ráfaga desvinculada"] = {
1239963,
1239967,
},
["Jump to Summon the Worm - Proc [DNT]"] = {
1239969,
},
["Gloria ardiente"] = {
1239970,
},
["[DNT] Moonkin Beam Visual"] = {
1239971,
},
["Enfoque desvinculado"] = {
1239973,
1239974,
},
["Torreta de Vacío"] = {
1239979,
1239995,
},
["[DNT]World Effect Aura"] = {
1239982,
},
["[Do not use]Essence Implosion"] = {
1239989,
},
["[DNT]time to spawn Enforcer"] = {
1239992,
},
["Create Midnight Flask of Haste (DNT)"] = {
1239993,
1239994,
},
["[Do not use][DNT]Pick add become Enforcer"] = {
1239996,
},
["[DNT]Spotlight Aura"] = {
1239999,
},
["Favor del vinculado por el voto"] = {
1240000,
1240578,
},
["[Do not use]Check melee or Enforcer"] = {
1240001,
},
["Barrera de los vinculados por el voto"] = {
1240002,
},
["Jabalí vil Colmimuerte desguarnecido"] = {
1240003,
},
["[Do not use]Check Range or Enforcer"] = {
1240004,
},
["[DNT]Cancle aura"] = {
1240009,
},
["Create Midnight Flask of Mastery (DNT)"] = {
1240013,
1240041,
},
["Create Midnight Flask of Versatility (DNT)"] = {
1240014,
1240015,
},
["Create Midnight Flask of Critical Strike (DNT)"] = {
1240016,
1240017,
},
["Preparar caldera de frascos de Midnight"] = {
1240019,
1240195,
},
["Palabra de sanación: Gloria"] = {
1240020,
},
["¡Por la Hermandad!"] = {
1240021,
1240022,
1240341,
1240342,
1240343,
},
["[DNT] Rainbow Teleport Impact"] = {
1240024,
},
["Potencial infinito"] = {
1240028,
1249990,
1250078,
1250095,
1250110,
1250120,
1250121,
1250279,
1250321,
1250322,
1251032,
1252696,
1271328,
},
["Filotormenta bendita"] = {
1240033,
1240034,
1240412,
1240428,
1240429,
},
["Añadir pérgola arathi cubierta de vegetación"] = {
1240035,
},
["Añadir fuente corrompida por el Vacío"] = {
1240036,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_TeleportPad01.m2"] = {
1240037,
},
["Añadir enfoque del sagrario de Lunargenta"] = {
1240038,
},
["Ping Paladin (DNT)"] = {
1240039,
},
["[DNT] Intermission"] = {
1240048,
1240067,
1240068,
1240070,
1240072,
1240073,
1240074,
1240076,
1240077,
1240078,
1240311,
1240312,
1240313,
1240314,
1240530,
},
["[DNT] Empowered"] = {
1240049,
1240050,
},
["Conversation Aura: Talk/Question/No [DNT]"] = {
1240063,
},
["[DNT] Blackout"] = {
1240066,
},
["[DNT]Bound By Fate Prevention Aura"] = {
1240075,
},
["[DNT] Pauldron Cosmetic"] = {
1240081,
},
["Santuario bendecido por el mar"] = {
1240082,
},
["Globo de cervecero"] = {
1240088,
},
["Agenda de construcción: Caldera de frascos de Midnight"] = {
1240090,
},
["Aguas oscurecidas"] = {
1240091,
},
["Midnight Flask Cauldron Tracker (DNT)"] = {
1240092,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["Bombas de relojería"] = {
1240102,
},
["Mención de los Rajani"] = {
1240103,
},
["Viéndote"] = {
1240110,
},
["Redirección Arcana"] = {
1240115,
},
["11.2 Delves - Ethereals01 - V04 - Stuck in Pit Guidance (Hufton)"] = {
1240117,
},
["Invocar botín"] = {
1240118,
},
["Invocar clon de las Sombras"] = {
1240119,
},
["Drenar estrella polar"] = {
1240123,
},
["[DNT] Faerin and Eitrig [FAE] [TLS] temp convo"] = {
1240125,
},
["Temblor de pantalla propia - Fuerte + Emoción en chat + Aparición de jefe"] = {
1240128,
},
["Enchant Visual - Test - RONQ"] = {
1240130,
},
["Temblor de pantalla propia - Débil"] = {
1240132,
},
["Temblor de pantalla propia - Débil + Emoción en chat"] = {
1240133,
},
["Fusión de fragmento titánico"] = {
1240134,
1245245,
1245252,
1245271,
},
["Temblor de pantalla propia - Medio + Emoción en chat"] = {
1240135,
},
["Temblor de pantalla propia - Medio"] = {
1240136,
},
["Influenciado por el Vacío"] = {
1240138,
},
["[DNT] Heroic Spirit Healer Visual"] = {
1240147,
},
["Jarabe de asesino"] = {
1240148,
1246677,
},
["Vigilancia honorable"] = {
1240157,
},
["Vapores restauradores"] = {
1240164,
1251599,
},
["11.2 K'aresh - Complex 01 - Rare - Malek'ta - Area Trigger"] = {
1240176,
},
["Fuego celestial"] = {
1240185,
},
["Pacto del devorador"] = {
1240187,
1241345,
},
["Esculpir las estrellas"] = {
1240188,
},
["Presencia putridora"] = {
1240190,
1240232,
},
["Soul Shear - NYI"] = {
1240192,
},
["Mordedura de devorador"] = {
1240201,
1241532,
1241534,
},
["Favor de miradavacío"] = {
1240202,
1241922,
},
["Rayo concentrado"] = {
1240203,
},
["[DNT] Heroic Spirit Healer"] = {
1240207,
},
["La llama efímera"] = {
1240217,
},
["Piedra de hogar exprés del jefe de correos"] = {
1240219,
},
["Preparar caldera de pociones de Midnight"] = {
1240225,
1240267,
},
["Enjambristas nacidos del Vacío"] = {
1240229,
1240231,
1240321,
1240322,
1241525,
1241526,
1241942,
1241943,
},
["La tierra fracturada"] = {
1240233,
},
["El vendaval despiadado"] = {
1240235,
},
["El pulverizador vigorizante"] = {
1240237,
},
["Create Midnight Mana Potion (DNT)"] = {
1240238,
1240246,
},
["Create Light's Potential Potion (DNT)"] = {
1240239,
1240247,
},
["Create Potion of Zealotry (DNT)"] = {
1240241,
1240248,
},
["Create Potion of Recklessness (DNT)"] = {
1240242,
1240249,
},
["Create Draught of Rampant Abandon (DNT)"] = {
1240244,
1240250,
},
["Create Potion of Devoured Dreams (DNT)"] = {
1240245,
1240252,
},
["Teletransporte lacerante"] = {
1240254,
},
["Feign Death [DNT]"] = {
1240256,
1250209,
},
["Midnight Potion Cauldron Tracker (DNT)"] = {
1240258,
},
["Añadir ventana de Fuerte Sabio"] = {
1240268,
},
["Añadir farol azur flotante"] = {
1240269,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01.m2"] = {
1240270,
1262128,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02.m2"] = {
1240271,
1262129,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternFloating01_Off.m2 - DO NOT USE - no off lights"] = {
1240272,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_RootPortal01.m2"] = {
1240274,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier02.m2"] = {
1240275,
},
["Añadir vela sin'dorei purificada"] = {
1240276,
},
["Añadir candelabro ornamental de Lunargenta"] = {
1240277,
},
["Añadir farol flotante purificado"] = {
1240278,
},
["Desafío de Elune"] = {
1240283,
1240285,
},
["Desenfreno sísmico"] = {
1240286,
1240815,
},
["<DNT> Belt Acquire - Set 1st Element for Tootlip"] = {
1240293,
},
["Destrucción total"] = {
1240310,
},
["[DNT] Cowering from Weather pt. 0"] = {
1240316,
},
["[DNT] Cowering from Weather pt. 3"] = {
1240318,
},
["Construyendo puerta"] = {
1240320,
1248062,
},
["Visiones horripilantes"] = {
1240332,
1243069,
},
["[dnt] trigger volatile energy reservoir"] = {
1240335,
},
["[DNT] Test spell"] = {
1240349,
},
["[DNT] Activate Abductor Gate"] = {
1240353,
},
["Añadir cojín de asiento naranja de Suramar"] = {
1240354,
},
["Añadir cojín de asiento rojo de Suramar"] = {
1240355,
},
["Entropía refractada (rota)"] = {
1240356,
},
["Haz de cristal de energía"] = {
1240362,
},
["Marcar: Velen"] = {
1240369,
},
["Cosmetic Cosmic Missile"] = {
1240370,
},
["Cosmetic Cosmic Missile (Missile)"] = {
1240371,
1291100,
},
["Toque contaminado"] = {
1240373,
},
["Arcane Missile On Bunny"] = {
1240374,
},
["Explosión atiborrada"] = {
1240376,
},
["Imperioso"] = {
1240379,
},
["Potenciado imperiosamente"] = {
1240381,
},
["[Do not use]Living Silk Barrier"] = {
1240382,
1240383,
1240393,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03.m2"] = {
1240384,
1262130,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging01_Off.m2 - DO NOT USE - no off lights"] = {
1240385,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging02_Off.m2 - DO NOT USE - no off lights"] = {
1240386,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging03_Off.m2 - DO NOT USE - no off lights"] = {
1240387,
},
["Tejer la locura"] = {
1240394,
},
["Aliento contaminante"] = {
1240395,
1240397,
},
["Cancel Elemental Auras [DNT]"] = {
1240402,
},
["Mirada de la Madre del Relámpago"] = {
1240406,
},
["Rezo a la Madre del Relámpago"] = {
1240407,
},
["Aguja bendecida por el trueno"] = {
1240408,
},
["[DNT] Alert Visual"] = {
1240411,
},
["Collect [DNT] Silvermoon Small Platform - WMO - DO NOT USE"] = {
1240417,
},
["Oleada volátil"] = {
1240434,
1240437,
1240440,
},
["Generar clon de las Sombras"] = {
1240435,
},
["Collect [DNT] Silvermoon Large Platform - WMO - DO NOT USE"] = {
1240438,
},
["Collect [DNT] Silvermoon Round Platform - WMO - DO NOT USE"] = {
1240439,
},
["Block Fog (DNT)"] = {
1240441,
},
["Collect [DNT] Silvermoon Beam Platform - WMO - DO NOT USE"] = {
1240442,
},
["Collect [DNT] Silvermoon Angled Platform - WMO - DO NOT USE"] = {
1240443,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Beam Platform - WMO - DO NOT USE"] = {
1240444,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Round Platform - WMO - DO NOT USE"] = {
1240445,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Large Platform - WMO - DO NOT USE"] = {
1240446,
},
["Invocar sala de desafío"] = {
1240447,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Small Platform - WMO - DO NOT USE"] = {
1240448,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Angled Platform - WMO - DO NOT USE"] = {
1240449,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Beam Platform - WMO - DO NOT USE"] = {
1240450,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Round Platform - WMO - DO NOT USE"] = {
1240451,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Large Platform - WMO - DO NOT USE"] = {
1240452,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Small Platform - WMO - DO NOT USE"] = {
1240453,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Angled Platform - WMO - DO NOT USE"] = {
1240454,
},
["Collect [DNT] Stormwind Beam Platform - WMO - DO NOT USE"] = {
1240455,
},
["Collect [DNT] Stormwind Round Platform - WMO - DO NOT USE"] = {
1240456,
},
["Collect [DNT] Stormwind Large Platform - WMO - DO NOT USE"] = {
1240457,
},
["Collect [DNT] Stormwind Small Platform - WMO - DO NOT USE"] = {
1240458,
},
["Collect [DNT] Stormwind Angled Platform - WMO - DO NOT USE"] = {
1240459,
},
["Añadir silla de respaldo alto de Orgrimmar"] = {
1240463,
},
["Añadir expositor de madera con refuerzos de hierro"] = {
1240464,
},
["Añadir alfombra de cuero cosido"] = {
1240465,
},
["Neblinoso"] = {
1240553,
},
["Cancel Volatile Surge"] = {
1240564,
},
["Ensetado"] = {
1240569,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["[DNT] [Object Name]"] = {
1240575,
},
["Deslizamiento de taquiones"] = {
1240576,
},
["Añadir fila de luces goblins ostentosas"] = {
1240580,
},
["Idle Anim Replacement"] = {
1240591,
},
["Set Target 1 [DNT]"] = {
1240592,
},
["Set Target 2 [DNT]"] = {
1240593,
},
["Set Target 3 [DNT]"] = {
1240594,
},
["Set Target 4 [DNT]"] = {
1240595,
},
["Set Target 5 [DNT]"] = {
1240596,
},
["Set Target 6 [DNT]"] = {
1240597,
},
["Set Target 7 [DNT]"] = {
1240598,
},
["Set Target 8 [DNT]"] = {
1240599,
},
["Set Target 9 [DNT]"] = {
1240600,
},
["Set Target 10 [DNT]"] = {
1240601,
},
["Set Target 11 [DNT]"] = {
1240602,
},
["Set Target 12 [DNT]"] = {
1240603,
},
["Set Target 13 [DNT]"] = {
1240604,
},
["Set Target 14 [DNT]"] = {
1240605,
},
["Set Target 15 [DNT]"] = {
1240606,
},
["Set Target 16 [DNT]"] = {
1240607,
},
["Set Target 17 [DNT]"] = {
1240608,
},
["Set Target 18 [DNT]"] = {
1240609,
},
["Set Target 19 [DNT]"] = {
1240610,
},
["Set Target 20 [DNT]"] = {
1240611,
},
["Set Target 21 [DNT]"] = {
1240612,
},
["Set Target 22 [DNT]"] = {
1240614,
},
["Set Target 23 [DNT]"] = {
1240615,
},
["Set Target 24 [DNT]"] = {
1240616,
},
["Set Target 25 [DNT]"] = {
1240617,
},
["Set Target 26 [DNT]"] = {
1240619,
},
["Set Target 27 [DNT]"] = {
1240620,
},
["Set Target 28 [DNT]"] = {
1240621,
},
["Set Target 29 [DNT]"] = {
1240622,
},
["Set Target 30 [DNT]"] = {
1240623,
},
["Set Zone 1 [DNT]"] = {
1240624,
},
["Set Zone 2 [DNT]"] = {
1240625,
},
["Set Zone 3 [DNT]"] = {
1240626,
},
["Set Zone 4 [DNT]"] = {
1240627,
},
["Set Difficulty 1 [DNT]"] = {
1240628,
},
["Set Difficulty 2 [DNT]"] = {
1240629,
},
["Set Difficulty 3 [DNT]"] = {
1240630,
},
["Reset Data [DNT]"] = {
1240631,
1271707,
},
["Crolusco perlescente"] = {
1240632,
},
["[DNT-TEST] Happy Balloon Day! (LSH COPY)"] = {
1240644,
},
["Destrucción de pilón"] = {
1240693,
},
["Aguja Arcana de tejedor de maná"] = {
1240700,
},
["Colapso inestable"] = {
1240703,
},
["Quemadura astral"] = {
1240705,
1240708,
1251092,
},
["Cancel Astral Burn"] = {
1240713,
},
["Persecución cortante"] = {
1240714,
1240717,
1240718,
1240726,
},
["Placa de éter"] = {
1240725,
1241382,
},
["[DNT] Prelaunch 03 Boss Event"] = {
1240740,
},
["Añadir mesa de madera de Bel'ameth"] = {
1240743,
},
["[DNT] [AUTOGEN] Collect Amirdrassil Stool - DO NOT USE - new asset"] = {
1240744,
},
["Añadir tienda de artesano de Bel'ameth"] = {
1240746,
},
["Void Shard Visual [DNT]"] = {
1240747,
},
["Ride (DNT)"] = {
1240753,
},
["Quemadura de hechizo"] = {
1240754,
1240756,
1240763,
1240765,
},
["[Do not use]Breath Noose"] = {
1240766,
},
["Tirar de parra marchita"] = {
1240769,
},
["Eliminando hongos"] = {
1240775,
},
["Criador vil"] = {
1240777,
1240778,
1247691,
},
["Suprimido"] = {
1240779,
},
["[DNT] Legion Remix - Global Creature Spawn"] = {
1240780,
},
["Añadir tienda de Bel'ameth pequeña"] = {
1240787,
},
["Añadir taburete de madera pequeño"] = {
1240788,
},
["Añadir mesa de madera cubierta grande"] = {
1240789,
},
["Añadir mesilla de noche de madera pequeña"] = {
1240790,
},
["Añadir cajón de madera tallado"] = {
1240791,
},
["Añadir expositor de armas recio"] = {
1240792,
},
["Añadir portavelas de madera pequeño"] = {
1240793,
},
["Añadir mesa de madera recia grande"] = {
1240794,
},
["Añadir escrito enano con adornos"] = {
1240795,
},
["Añadir cajón de madera tallado abierto"] = {
1240796,
},
["Añadir aplique de filigrana lunar"] = {
1240797,
},
["Añadir aplique de Forjatiniebla"] = {
1240798,
},
["Channel: Cosmic Void Books Flying [DNT]"] = {
1240799,
},
["Garras podridas"] = {
1240802,
},
["Embate energizado"] = {
1240811,
1240820,
1240821,
1240837,
},
["Alarido abisal"] = {
1240828,
},
["Dummy Ping, conditioned [DNT]"] = {
1240829,
},
["Arriba"] = {
1240840,
},
["Random Choice - Normal [DNT]"] = {
1240867,
},
["[DNT] Altar A - Altar Active Aura"] = {
1240868,
},
["[DNT] Altar A - Rare Active Aura"] = {
1240871,
1242148,
},
["[DNT] Altar B - Altar Active Aura"] = {
1240876,
},
["[DNT] Altar B - Rare Active Aura"] = {
1240877,
1242406,
},
["[DNT] Altar C - Altar Active Aura"] = {
1240882,
},
["[DNT] Altar C - Rare Active Aura"] = {
1240883,
1242409,
},
["[DNT] [AUTOGEN] Collect Ornate Ironforge Bench - DO NOT USE - new asset coming"] = {
1240888,
},
["[DNT] [AUTOGEN] Collect Pyrewood Glass Bottle - DO NOT USE - duplicate"] = {
1240889,
},
["Periodic Widget Modifier (DNT)"] = {
1240895,
},
["Item - Evergreen - Meteor Scaling Token Dummy"] = {
1240903,
},
["Invocación en fase"] = {
1240904,
1240915,
1241172,
1241174,
},
["Eclipse mejorado"] = {
1240906,
},
["Meteoritos"] = {
1240907,
1240913,
},
["Arcanoexplosión erradicadora"] = {
1240916,
},
["[DNT] Arcane Beam Visual"] = {
1240917,
1247559,
1253556,
1254377,
1286700,
},
["Cancel Conv (DNT)"] = {
1240920,
},
["Tromba errática"] = {
1240925,
1240998,
1241000,
},
["Puerta parpadeante"] = {
1240991,
1240995,
},
["Mareo Arcano"] = {
1240993,
},
["Poder no solicitado"] = {
1240999,
},
["Create Item - Outsider's Gear [DNT]"] = {
1241001,
},
["Efecto de desaparición de bola de nieve"] = {
1241006,
},
["UI Toast [DNT]"] = {
1241010,
},
["Aullido del infierno"] = {
1241014,
},
["Advertencia final"] = {
1241023,
1241032,
1258336,
},
["Alzar a los caídos"] = {
1241033,
},
["[DNT]Solution Display Filter Aura"] = {
1241034,
},
["Oportunidad de vivir"] = {
1241035,
},
["Miedo caído"] = {
1241037,
},
["[DNT] 11.1.7 Diablo Promo - Fallen Coward"] = {
1241038,
1250637,
},
["[Do not use]Mystweave Tether"] = {
1241039,
1241040,
1241042,
1241043,
1241044,
1241053,
1241056,
1241060,
},
["[DNT] 11.1.7 Diablo Promo - Diabolic Bovine"] = {
1241041,
},
["[DNT] Prelaunch 04 Boss Event"] = {
1241052,
},
["Vapuleo doloroso"] = {
1241058,
},
["[Do not use]Mystether Rupture"] = {
1241061,
},
["[DNT] Lightbloom Boss 3 Spirit Cosmetic State"] = {
1241064,
},
["Quest Bang [DNT]"] = {
1241065,
},
["Soltar espada"] = {
1241066,
},
["Espíritus del valle"] = {
1241067,
1241075,
},
["[DNT] Available for Petting"] = {
1241068,
},
["Engullidor trasladado"] = {
1241070,
},
["Acariciar animal"] = {
1241073,
},
["Último almuerzo de Sthaarbs"] = {
1241076,
},
["Ofrenda del asesino"] = {
1241078,
},
["[Do not use]Soulfire Convergence"] = {
1241084,
},
["Combat Phase - Void Fire (Small) [DNT]"] = {
1241085,
},
["Esporas oníricas"] = {
1241091,
},
["Combat Phase - Void Fire (Large) [DNT]"] = {
1241092,
},
["Add Leave Need [DNT]"] = {
1241094,
},
["Resolución de Niuzao"] = {
1241097,
1241109,
},
["Destreza de asesino"] = {
1241101,
},
["You Can Leave [DNT]"] = {
1241110,
1289288,
},
["Anuncio de abandono"] = {
1241111,
},
["Teletransporte de puerta parpadeante"] = {
1241112,
},
["Q04a - Distance Tracker (Periodic)/Detector Quest - Tracker Ping [DNT]"] = {
1241119,
},
["Push Loot Farstrider Recommendation (DNT)"] = {
1241126,
},
["Push Loot Blood Knight Recommendation (DNT)"] = {
1241127,
},
["You Can't Leave [DNT]"] = {
1241128,
1258072,
},
["Push Loot Magister Recommendation (DNT)"] = {
1241129,
},
["Comprometido"] = {
1241135,
1242619,
1242756,
},
["Entropía refractada"] = {
1241137,
},
["En un lugar más seguro"] = {
1241138,
},
["Gore Burst [DNT]"] = {
1241145,
},
["Covered in Gore [DNT]"] = {
1241146,
},
["Astillado"] = {
1241149,
},
["Carga rancia"] = {
1241155,
1241176,
1241249,
},
["Interrogation (DNT)"] = {
1241156,
1241158,
},
["Alaridos de los malditos"] = {
1241157,
1241160,
1241161,
1241177,
},
["Pluma de la Luz"] = {
1241162,
1243559,
1270306,
1282400,
1282401,
1282407,
},
["Pluma del Vacío"] = {
1241163,
1243560,
1270309,
1282409,
1282410,
1282411,
},
["Usar la fuerza"] = {
1241164,
},
["Depósito del Vacío: Pergaminos de velo"] = {
1241165,
1241166,
},
["Peste virulenta (en erupción)"] = {
1241167,
},
["Peste aterradora (en erupción)"] = {
1241171,
},
["Añadir poste de luz con brotes"] = {
1241181,
},
["Añadir banco corto de Orgrimmar"] = {
1241183,
},
["Añadir cajón con refuerzos de hierro"] = {
1241184,
},
["Añadir mesa de madera tratada contra el desgaste"] = {
1241185,
},
["Añadir banco de madera con franjas de cuero"] = {
1241186,
},
["Ofrenda de restauración"] = {
1241187,
},
["Oscuridad sin fin"] = {
1241188,
},
["Reshii reforzado"] = {
1241190,
},
["Ofrenda de presteza"] = {
1241191,
},
["[DNT] Sequenced Clues"] = {
1241195,
},
["[DNT] Second Clue"] = {
1241197,
},
["[DNT] Third Clue"] = {
1241198,
},
["[DNT] Heroic World Tier Scaling"] = {
1241201,
},
["Añadir fila de luces de Boralus"] = {
1241202,
},
["Añadir banco cubierto por un pellejo acogedor"] = {
1241203,
},
["Añadir estantería de Orgrimmar grande"] = {
1241204,
},
["Añadir alfombra de cuero pequeña"] = {
1241205,
},
["Collect [DNT] Spiky Banded Barrel - DO NOT USE - duplicate"] = {
1241206,
},
["[DNT] Challenge Shul'ka"] = {
1241207,
},
["[DNT] ReverseCast: Challenge Shul'ka"] = {
1241208,
},
["[DNT] Phase Phase burrower Cosmetic"] = {
1241209,
},
["Veneno de seta"] = {
1241213,
},
["[DNT] Butterfly Druid Ping"] = {
1241215,
},
["[DNT] Vision of Self"] = {
1241218,
},
["Vigilia de la matriarca"] = {
1241219,
},
["Inoculación detonante"] = {
1241220,
},
["[DNT] Summon Vision of Self"] = {
1241222,
},
["Asalto mucoso"] = {
1241223,
},
["Ímpetu sangriento"] = {
1241226,
},
["Ajuar de tejido Arcano"] = {
1241227,
1241262,
},
["[DNT] Six Stacks"] = {
1241229,
},
["[DNT] Five Stacks"] = {
1241230,
},
["[DNT] Prelaunch 14 Boss Event"] = {
1241232,
},
["[DNT] Four Stacks"] = {
1241233,
},
["[DNT] Three Stacks"] = {
1241234,
},
["Bastón de señor de los maleficios"] = {
1241235,
},
["[DNT] Two Stacks"] = {
1241236,
},
["[DNT] One Stacks"] = {
1241237,
},
["Llevando municiones"] = {
1241255,
},
["12.0 Delves - DevouringHost01 - V01 - Carry Object: Summon (Hufton)"] = {
1241256,
},
["Soltar municiones"] = {
1241257,
},
["[DNT] Brain Channel - Leaning forward/down, Inspecting"] = {
1241259,
},
["[DNT] Grab"] = {
1241261,
},
["Ensamblaje OC91"] = {
1241263,
},
["[DNT] Prelaunch 15 Boss Event"] = {
1241264,
},
["[DNT] Prelaunch 16 Boss Event"] = {
1241266,
},
["Ira de luz del Vacío"] = {
1241267,
1241268,
},
["Fauces de cuchilla"] = {
1241278,
},
["Escamas con espinas"] = {
1241279,
1241281,
1241629,
1241630,
1260792,
1260793,
},
["Huevo cinéreo"] = {
1241280,
1241869,
1243217,
1243222,
1263450,
1267118,
},
["Ascuas de Belo'ren"] = {
1241282,
},
["Pick Aura [DNT]"] = {
1241284,
},
["Audacia de tejido Arcano"] = {
1241289,
1241467,
},
["[DNT] Maintain Advert - Converse with Me"] = {
1241290,
},
["Caída en picado de la Luz"] = {
1241291,
1241292,
1241293,
},
["Excavación Arcana"] = {
1241294,
1241297,
1241307,
1241310,
1241312,
1241330,
},
["Visión de vocación absoluta"] = {
1241295,
},
["Cargar y hender"] = {
1241298,
1241299,
1241308,
1241309,
},
["Arcanoscudo"] = {
1241303,
1255450,
},
["Activar cápsula de energía"] = {
1241314,
},
["[DNT] OC Delve Belt Initial Setting"] = {
1241315,
},
["Vacío en caída"] = {
1241317,
1250982,
1250993,
1250994,
},
["Añadir barril con franjas y pinchos"] = {
1241323,
},
["Piedra de legado de la vocación verdadera - Visión"] = {
1241327,
},
["[DNT] Prelaunch 05 Boss Event"] = {
1241332,
},
["Caída de muerte"] = {
1241333,
1241875,
1246709,
},
["Excavación polvoespiral"] = {
1241334,
1241336,
1241337,
1241342,
1241343,
1241344,
},
["Caída en picado del Vacío"] = {
1241339,
1241340,
1241834,
},
["[DNT]Generic Power Bar Color - Grey/Web"] = {
1241348,
},
["[DNT]Machine go Range"] = {
1241349,
},
["[DNT]Machine go LT"] = {
1241350,
},
["Visión de guía de la diosa"] = {
1241353,
},
["[DNT] Prelaunch 18 Boss Event"] = {
1241364,
},
["Añadir plataforma de Ventormenta con vigas"] = {
1241365,
},
["Legion Invasion Spawn"] = {
1241366,
},
["Piedra de hogar demoníaca"] = {
1241367,
},
["Baliza del caos"] = {
1241368,
1241370,
1241371,
1241372,
1241374,
1241375,
1241376,
1241377,
1241378,
1272246,
1272247,
1272248,
1272252,
1272253,
1272254,
1272257,
},
["[DNT] Brain Channel - Lean forward, Inspect (short)"] = {
1241369,
},
["[DNT] Void Stalker Emerge Area Trigger"] = {
1241373,
},
["[DNT] Summoned Chaos"] = {
1241379,
1252159,
},
["<DNT> Push Celestial Invitation"] = {
1241380,
},
["[DNT]cosmic missile"] = {
1241381,
},
["Añadir plataforma de Ventormenta redonda"] = {
1241383,
},
["Añadir plataforma de Ventormenta grande"] = {
1241384,
},
["Añadir plataforma de Ventormenta pequeña"] = {
1241385,
},
["Añadir plataforma de Ventormenta en ángulo"] = {
1241386,
},
["Añadir plataforma de Lunargenta con vigas"] = {
1241387,
},
["Añadir plataforma de Lunargenta grande"] = {
1241388,
},
["Añadir plataforma de Lunargenta pequeña"] = {
1241389,
},
["Añadir plataforma de Lunargenta en ángulo"] = {
1241390,
},
["Añadir plataforma de Lunargenta redonda"] = {
1241391,
},
["Añadir plataforma de Bel'ameth"] = {
1241392,
},
["Añadir plataforma de Bel'ameth grande"] = {
1241393,
},
["Añadir plataforma de Bel'ameth pequeña"] = {
1241394,
},
["Añadir plataforma de Bel'ameth en ángulo"] = {
1241395,
},
["Añadir plataforma de Bel'ameth redonda"] = {
1241396,
},
["Añadir plataforma de Orgrimmar con vigas"] = {
1241397,
},
["Añadir plataforma de Orgrimmar redonda"] = {
1241398,
},
["Añadir plataforma de Orgrimmar grande"] = {
1241399,
},
["Añadir plataforma de Orgrimmar pequeña"] = {
1241400,
},
["Añadir plataforma de Orgrimmar en ángulo"] = {
1241401,
},
["[DNT] Prelaunch 11 Boss Event"] = {
1241402,
},
["[DNT] Prelaunch 17 Boss Event"] = {
1241403,
},
["[DNT] Prelaunch 08 Rift Event"] = {
1241404,
},
["[DNT]Power up"] = {
1241407,
},
["[DNT] Prelaunch 10 Boss Event"] = {
1241408,
},
["[DNT] Prelaunch 12 Boss Event"] = {
1241411,
},
["[DNT] Prelaunch 06 Boss Event"] = {
1241415,
},
["[DNT] Prelaunch 09 Boss Event"] = {
1241416,
},
["Reposicionamiento evasivo"] = {
1241419,
1241420,
1241513,
},
["[DNT] Modify Gravity"] = {
1241422,
},
["Cosmetic - Entangling Roots Visual - At Feet"] = {
1241424,
},
["Retirada temporal"] = {
1241425,
},
["Golpe funerario"] = {
1241427,
},
["Destrero de Inarius"] = {
1241429,
},
["Void Beam to Focus [DNT]"] = {
1241461,
},
["Tumba glacial"] = {
1241463,
1241464,
1241468,
1241533,
1241556,
},
["Marca de fuego azur"] = {
1241500,
1241543,
1241550,
1241555,
1241559,
1241563,
},
["Conflagración radiante"] = {
1241502,
},
["Llamada del honrado"] = {
1241511,
},
["Ofrendar"] = {
1241512,
1241828,
1241829,
},
["No Highlight Exclusion Aura [DNT]"] = {
1241516,
},
["Vacío de La Fuente de la Oscuridad"] = {
1241518,
},
["Abriendo portales a las capitales"] = {
1241527,
},
["Intuición diestra"] = {
1241530,
},
["Fe ardiente"] = {
1241531,
},
["Somnolencia encantada"] = {
1241536,
1241539,
},
["Tañido celestial"] = {
1241542,
},
["Bendiciones de La Fuente del Sol"] = {
1241545,
1241552,
1241653,
},
["Instrucción estratégica de la Hoja Crepuscular"] = {
1241557,
1249102,
},
["Active Ambush [DNT]"] = {
1241561,
},
["El Baluarte Crepuscular"] = {
1241564,
},
["Oleada de ocaso marchito"] = {
1241565,
1241568,
1241572,
},
["Ambush Blocker [DNT]"] = {
1241566,
},
["Blood Elf - Hold Void Crystal [DNT]"] = {
1241579,
},
["Emboscada fijada"] = {
1241591,
},
["Esputo Arcano"] = {
1241596,
},
["Mordeduras degenerativas"] = {
1241598,
1241628,
},
["Resolución vindicativa"] = {
1241600,
},
["Cascada ruinosa"] = {
1241602,
1242243,
1242246,
1242248,
1242249,
1242490,
},
["Todo listo para entrar en Tazavesh, el Mercado Velado."] = {
1241604,
1241859,
1241861,
},
["Tromba infausta"] = {
1241609,
1241610,
1241611,
1241614,
1241973,
1253070,
1253072,
1253208,
1253449,
},
["Pergamino de resistencia"] = {
1241625,
1249543,
},
["Ajuar de seda de fuego solar"] = {
1241632,
},
["Edicto de luz del Vacío"] = {
1241640,
1241678,
},
["Golpes de barrido con salto"] = {
1241641,
1241644,
1241647,
},
["Edicto de la Luz"] = {
1241646,
1261217,
1265781,
},
["Sacrificar abisario"] = {
1241648,
},
["Recuperar vínculo"] = {
1241650,
},
["Indumentaria: Vestiduras carmesíes de Lana'thel"] = {
1241657,
},
["Irritado por las sombras"] = {
1241658,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["Simulacro onírico"] = {
1241669,
1242507,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Spawn Spell (Hufton)"] = {
1241673,
},
["Sermones sobre la sabiduría"] = {
1241674,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Interact (Hufton)"] = {
1241675,
},
["Edicto del Vacío"] = {
1241676,
1261218,
1265793,
},
["Sendrax History (DNT)"] = {
1241684,
},
["Síntesis floreciente"] = {
1241685,
},
["Embate zarpasombra"] = {
1241686,
1241692,
1241768,
1241769,
1241770,
1241807,
1241808,
1241836,
1244012,
1244097,
1244100,
1244101,
1244114,
1244293,
1272328,
1272329,
1273152,
1273153,
1281906,
1281954,
},
["[DNT] Obelisk Check"] = {
1241697,
},
["[DNT] Obelisk Spawned"] = {
1241698,
},
["[DNT] Spawn Obelisk"] = {
1241701,
1272255,
},
["Superioridad numérica"] = {
1241705,
},
["Marcha de la locura"] = {
1241707,
1244158,
},
["Cadáveres de fase 4"] = {
1241709,
},
["Barrera seráfica"] = {
1241714,
1241717,
},
["[DNT] Obelisk Visuals"] = {
1241731,
},
["[DNT] Void Orb Visual"] = {
1241746,
1242519,
},
["Narigudo vil cepaóxido"] = {
1241750,
},
["Solicitar ofrenda"] = {
1241752,
1241814,
1252196,
},
["Infusión de portal"] = {
1241753,
1241776,
1241777,
1241778,
1242162,
1242185,
},
["Portal de la Guardia de las Sombras"] = {
1241754,
1241772,
1241781,
},
["[DNT] Void Orb Credit"] = {
1241755,
1242520,
1258108,
},
["Narigudo vil dienteocaso"] = {
1241756,
},
["Ofrenda del pacto"] = {
1241757,
},
["Perspicacia de genio"] = {
1241759,
},
["Narigudo vil pelóxido"] = {
1241760,
},
["Precisión del dracohalcón"] = {
1241761,
},
["Enfoque frenético"] = {
1241762,
},
["Narigudo vil desaliñacuerno"] = {
1241763,
},
["Tenacidad de la Naturaleza"] = {
1241764,
},
["Tubería de maná"] = {
1241765,
1241787,
1241790,
1241791,
1241793,
1241795,
1241796,
},
["[DNT] On Quest Accept - Event"] = {
1241771,
},
["Autosíntesis"] = {
1241773,
},
["Frenesí aplastante"] = {
1241774,
1241832,
1243875,
},
["Despawn Ambush [DNT]"] = {
1241775,
},
["Garras empapadas de sangre negra"] = {
1241779,
},
["[DNT] Outsiders helped"] = {
1241780,
},
["Garra bendecida por la Luz"] = {
1241783,
1241799,
},
["Garras de Halazzi"] = {
1241784,
1252814,
},
["Dali"] = {
1241794,
},
["Ídolo de piedra maldito"] = {
1241801,
1241806,
1241809,
1242326,
},
["[DNT] Arriving to Cave"] = {
1241804,
},
["[DNT] Entering the Cave"] = {
1241811,
},
["12.0 Delves - DevouringHost01 - All - Destroy Items (Hufton)"] = {
1241815,
},
["Llevando un arma de asta"] = {
1241816,
1243148,
},
["Obelisco distorsionado por el tiempo de presteza"] = {
1241820,
},
["Esfera de mar"] = {
1241823,
},
["Obelisco distorsionado por el tiempo de restauración"] = {
1241825,
},
["Obelisco distorsionado por el tiempo del asesino"] = {
1241826,
},
["[DNT] Give me your buff!"] = {
1241827,
},
["Paseo por las olas"] = {
1241830,
},
["Entrenamiento de reacciones de la Hoja Crepuscular"] = {
1241835,
},
["Zona de la Luz"] = {
1241838,
1241840,
},
["\"Ardiendo\""] = {
1241839,
},
["Esencia de Aln'hara"] = {
1241846,
1259755,
1259762,
},
["Devoción profana"] = {
1241858,
1270491,
},
["[DNT] Brain Channel - Lean forward, Use (short)"] = {
1241860,
},
["Prey Scouting Map Validation Aura [DNT]"] = {
1241863,
},
["[DNT] Boss 02 Hiding Aura"] = {
1241865,
},
["[DNT] Boss 02 RP Teleport"] = {
1241873,
},
["Forma de la Luz"] = {
1241878,
1244536,
},
["Pillado por sorpresa"] = {
1241884,
},
["[DNT] Kobyss Movement Speed Boost - Cosmetic"] = {
1241885,
},
["Reflejos ralentizados"] = {
1241886,
},
["12.0 Delves - DevouringHost01 - V01 - Dead Solider: Spawn Spell (Hufton)"] = {
1241907,
},
["[DNT] Speed Boost - Fake"] = {
1241909,
1242100,
},
["En'liahn Periodic Cosmetic Stun [DNT]"] = {
1241921,
},
["Llevando un proyectil de balista"] = {
1241928,
},
["Vista del Vacío"] = {
1241929,
},
["Problemas en el portal"] = {
1241931,
},
["Convergencia de luz del Vacío"] = {
1241932,
1242515,
1242517,
1261446,
},
["En'liahn Periodic Cosmetic Stun - Controller for Summoned En'liahn [DNT]"] = {
1241933,
},
["[DNT] Spawn M loop 1"] = {
1241936,
},
["Inmolación de alma"] = {
1241937,
1242475,
1266696,
},
["Cosmetic - SitChairLow and Eat Apple"] = {
1241939,
},
["[DNT] Summon Fidoficus"] = {
1241941,
1241955,
},
["Localizar aliados"] = {
1241944,
},
["Sacrificar hidra"] = {
1241947,
},
["Start RTC: Allies [DNT]"] = {
1241950,
},
["Jump: Allies [DNT]"] = {
1241951,
},
["Bendición de reabastecimiento"] = {
1241952,
},
["Q04b - First Aln'haran Tear collapsed - Kill Credit with Label to Player Only [DNT]"] = {
1241953,
},
["Ofrenda de brutalidad"] = {
1241957,
},
["Anillo de podredumbre"] = {
1241962,
1241977,
1241990,
1242004,
},
["[DNT] Spawn M loop 3"] = {
1241963,
},
["Return [DNT]"] = {
1241968,
},
["Credit: Injured Allies Observed [DNT]"] = {
1241970,
},
["Localizar enemigos"] = {
1241971,
},
["Localizar cautivos"] = {
1241972,
},
["Jump: Voidstalker Look [DNT]"] = {
1241974,
},
["Start RTC: Voidstalker [DNT]"] = {
1241975,
},
["Credit: Voidstalker Observed [DNT]"] = {
1241976,
},
["Jump: Captured [DNT]"] = {
1241978,
},
["Start RTC: Captured [DNT]"] = {
1241979,
},
["Credit: Captured Observed [DNT]"] = {
1241980,
},
["Bomba de relojería k'areshi"] = {
1241991,
1242024,
1242033,
},
["Péndola de la Luz"] = {
1241992,
1242093,
1242232,
1263430,
},
["Ofrenda del contendiente"] = {
1241993,
},
["Detección en línea"] = {
1241994,
},
["Ecos del destino"] = {
1242000,
1242006,
},
["[DNT] Prelaunch 07 Boss Event"] = {
1242001,
},
["Intentando desactivar trampa"] = {
1242005,
1259286,
1259477,
},
["[DNT] Prelaunch 13 Boss Event"] = {
1242007,
},
["Conflagración súbita"] = {
1242009,
},
["Carne virulenta"] = {
1242011,
},
["Alardiente invocada"] = {
1242012,
},
["[DNT] Fade"] = {
1242014,
1244256,
},
["[DNT] 11.1.7 Diablo Promo Treasure Goblin - Affix - Health Globes - Bunny"] = {
1242015,
},
["Estámpame"] = {
1242017,
},
["Lanza de Ráfaga de las Sombras"] = {
1242028,
1242041,
1242045,
1242048,
1242070,
},
["Espasmos agoreros"] = {
1242030,
},
["Ecos gemelos"] = {
1242031,
1242759,
},
["Launch Quest (DNT)"] = {
1242034,
},
["[DNT] Inscribed Oar"] = {
1242037,
},
["Frenesí de oro falso"] = {
1242043,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Gourd01.m2"] = {
1242052,
},
["Añadir calabacinos de Harandar vaciados"] = {
1242053,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingGourds02.m2"] = {
1242054,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingGourds03.m2"] = {
1242055,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_BottleGourd01.m2"] = {
1242056,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_BottleGourd02.m2"] = {
1242057,
},
["Añadir calabacino de agua de manantial tapado"] = {
1242058,
},
["Añadir expositor de hierbas haranir"] = {
1242059,
},
["Añadir muela de Forjatiniebla"] = {
1242063,
},
["Añadir sierra de mesa Hierro Negro"] = {
1242064,
},
["Añadir estantería de Forjaz"] = {
1242065,
},
["Añadir estantería de Forjaz pequeña"] = {
1242066,
},
["Añadir poste de luz Roca Negra"] = {
1242067,
},
["Añadir rotonda imbuida de Luz"] = {
1242068,
},
["Intensificando la agresión"] = {
1242072,
1242074,
},
["Contaminación"] = {
1242073,
1269352,
1269355,
},
["Añadir cuenco de pigmento haranir rojizo"] = {
1242079,
},
["Añadir cuenco de pigmento haranir empapado"] = {
1242080,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl03.m2"] = {
1242081,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl04.m2"] = {
1242082,
},
["Ira de garras"] = {
1242090,
},
["Péndola del Vacío"] = {
1242091,
1242094,
1242234,
1263435,
},
["[DNT] Speed Boost - Fake - Revealed"] = {
1242103,
},
["Añadir estantería de Kharanos"] = {
1242104,
},
["Añadir asiento de Forjaz robado"] = {
1242105,
},
["Añadir farol colgante de Thelsamar"] = {
1242106,
},
["Añadir mesa de madera de Forjaz"] = {
1242107,
},
["Añadir mesa Pico Tormenta cuadrada"] = {
1242108,
},
["Añadir mesa redonda enana"] = {
1242109,
},
["Añadir mesa ornamental de Forjaz"] = {
1242110,
},
["Añadir pozo Martillo Salvaje en ruinas"] = {
1242111,
},
["Añadir fuente Martillo Salvaje cubierta de maleza"] = {
1242112,
},
["[DNT] Speed Boost - Fake - Warning"] = {
1242113,
},
["Tejer los sueños"] = {
1242114,
1242115,
1242116,
},
["Añadir candelabro Hierro Negro"] = {
1242117,
},
["Marea galvánica"] = {
1242118,
},
["Frenesí lúcido"] = {
1242119,
1242122,
1242125,
},
["[DNT] Leave Combat"] = {
1242120,
1242121,
},
["Fuego de fénix"] = {
1242127,
1242129,
},
["Goal Area Trigger (DNT)"] = {
1242132,
},
["Atiborrarse de almas"] = {
1242133,
},
["Cuchillada dolorosa"] = {
1242135,
},
["[TEMP] Abundance - Enchanting - Combat Phase"] = {
1242141,
},
["Kill Credit to Player"] = {
1242144,
1242145,
},
["Rayo de baño de sol"] = {
1242149,
},
["[DNT] M loop 1 pre"] = {
1242150,
},
["[DNT] LT Shine before spawn"] = {
1242155,
},
["Raya de Vacío"] = {
1242157,
},
["Secuelas de La Fuente del Alba"] = {
1242160,
},
["[dnt] Ethereal missile"] = {
1242166,
},
["Llevando ayuda"] = {
1242168,
},
["Backup Credit"] = {
1242169,
},
["Espiral necrótica"] = {
1242172,
1242174,
1242175,
1242178,
1256194,
},
["Consigue una cortina elegante con nudo a la derecha"] = {
1242176,
},
["Añublo de celador de la Luz"] = {
1242180,
1242200,
1242213,
1254046,
},
["[DNT] Orweyna Walking to War Gear"] = {
1242181,
},
["Opresivo"] = {
1242182,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Spawn Spell (Hufton)"] = {
1242190,
},
["Agitación salvaje"] = {
1242192,
1275887,
},
["Drenar potencial"] = {
1242193,
1242201,
1245476,
1253738,
1253741,
},
["Tempestad creciente"] = {
1242203,
},
["Secuelas ardientes"] = {
1242208,
1242212,
1242222,
},
["Resguardo de escarcha"] = {
1242228,
},
["Enfermedad de teletransporte"] = {
1242233,
},
["Impaciencia de Nostwin"] = {
1242240,
},
["Propagación de añublo"] = {
1242244,
},
["Asalto temporal"] = {
1242245,
1243496,
},
["Vinculación de combustible"] = {
1242250,
},
["Portal ominoso"] = {
1242251,
1242267,
1242268,
1242633,
1242638,
1242641,
1242676,
1242677,
1242695,
},
["Recogiendo arma"] = {
1242253,
},
["Savia viscosa"] = {
1242254,
},
["[DNT] 1 Hour Spawn Timer"] = {
1242256,
},
["Péndolas imbuidas"] = {
1242260,
1282768,
1282776,
},
["Caminar con la visión"] = {
1242263,
},
["Ladrón de té pelajesombra"] = {
1242265,
},
["Alavacío real"] = {
1242272,
},
["Desaparición de necrófago inferior"] = {
1242274,
},
["[DNT] No Flirting"] = {
1242275,
},
["Llamada de la Legión: inquisidor infernal"] = {
1242276,
},
["[DNT] Air Tank Cosmetic"] = {
1242277,
},
["Respiradero ensangrentado"] = {
1242278,
1242282,
},
["[DNT] machine Shine before spawn"] = {
1242288,
},
["Señor de los muertos"] = {
1242289,
1256813,
1292072,
1293166,
},
["[DNT] M loop 2 pre"] = {
1242290,
},
["[DNT] M loop 3 pre"] = {
1242291,
},
["[DNT] Pre- machine visual Check"] = {
1242292,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Mortar01.m2"] = {
1242296,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PigmentGourd01.m2"] = {
1242297,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PigmentGourd02.m2"] = {
1242298,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Bowl01.m2"] = {
1242299,
},
["Añadir cristal cargado de éter grandioso"] = {
1242300,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Crystal02_Floating.m2"] = {
1242301,
},
["Añadir cristal cargado de éter ambiental"] = {
1242302,
},
["Envoltura aviesa"] = {
1242303,
},
["Custom Hunt [DNT]"] = {
1242305,
},
["Oleada de flujo"] = {
1242325,
1243506,
1243544,
1243570,
1243578,
1243611,
1243620,
1243624,
1243649,
1243663,
1243669,
1247397,
},
["Añadir caja de H.E.R.R.A.M.I.E.N.T.A.S. gnómica"] = {
1242327,
},
["Añadir guardián automatizado de Gnomeregan"] = {
1242328,
},
["Añadir trincagnomos industrial retirado"] = {
1242329,
},
["Añadir poste de luz gnómico mecánico"] = {
1242330,
},
["Añadir equipo de recuperación redundante"] = {
1242331,
},
["Añadir foco colgante de Mecandria"] = {
1242332,
},
["Añadir distribuidor de sustento de mecagnomos"] = {
1242333,
},
["Añadir megabobina Tesla gnómica"] = {
1242334,
},
["Añadir bobina Tesla gnómica"] = {
1242335,
},
["Añadir candelabro de Forjaz"] = {
1242336,
},
["Añadir emblema de acero de Forjaz"] = {
1242337,
},
["Añadir poste de cerca de Forjaz"] = {
1242338,
},
["Añadir cerca de Forjaz"] = {
1242339,
},
["Succionador de velocidad"] = {
1242340,
1242341,
1242342,
},
["Armonizado con el éter"] = {
1242344,
1242345,
1242346,
},
["Aumento atiborrado de almas de almas"] = {
1242347,
},
["[DNT] Ping Compressed Air"] = {
1242348,
},
["Tsunami Arcano"] = {
1242357,
1245422,
},
["Portal: Voidstorm Muster Point [DNT]"] = {
1242359,
1285019,
},
["Añadir lámpara de aviso de emergencia pequeña"] = {
1242361,
},
["Añadir lámpara de aviso de emergencia"] = {
1242362,
},
["Añadir lámpara de luz ocular de Mecandria"] = {
1242363,
},
["Añadir sol artificial en miniatura de Mecandria"] = {
1242364,
},
["Añadir lanzallamas de seguridad gnómico"] = {
1242365,
},
["Añadir sillón encantador"] = {
1242366,
},
["Añadir engranaje de H.O.G.A.R. grande"] = {
1242367,
},
["Llamada de la Legión: despellejador infernal"] = {
1242368,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Salto infernal"] = {
1242371,
1242378,
1277058,
1277094,
},
["Knockback Trigger"] = {
1242372,
1250184,
1250196,
1250198,
},
["Summon Anguish [DNT]"] = {
1242379,
1242380,
1242385,
},
["Falla errática"] = {
1242388,
1243941,
1244112,
1246616,
},
["Robaalmas infernal"] = {
1242390,
},
["Llamada de la Legión: carcelero infernal"] = {
1242391,
},
["Sean's Blocking Aura (DNT)"] = {
1242392,
},
["Brinco de fase"] = {
1242410,
1242414,
1242421,
1242432,
},
["[DNT] Delves Boss Underwater Effect"] = {
1242411,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["Explosión brutal"] = {
1242426,
},
["Trap Activated [DNT]"] = {
1242427,
},
["Despawn Ping [DNT]"] = {
1242428,
},
["[DNT]DO not target me if I have this Soulfire Convergence"] = {
1242429,
},
["[DNT]DO not target me if I have Soulfray Annihilation"] = {
1242434,
},
["Conversación para aceptar misión de guardián de Arator"] = {
1242435,
},
["Lentes de precisión de ojo de mago"] = {
1242461,
},
["Lente cristalina de escriba thalassiano"] = {
1242462,
},
["Examinadoras de texto impecables"] = {
1242463,
},
["Prisma rúnico thalassiano armonizado"] = {
1242464,
},
["Filo cargado de Vacío"] = {
1242465,
1242466,
},
["Sometiendo"] = {
1242467,
1242485,
},
["Vitalidad serena"] = {
1242468,
1285660,
},
["[DNT] Galvanic Tide - Base"] = {
1242491,
},
["La nulidad"] = {
1242492,
1242504,
},
["[DNT] Voidling"] = {
1242494,
},
["Calamitoso"] = {
1242495,
},
["Catastrófico"] = {
1242496,
},
["Eco de explosión mental"] = {
1242498,
},
["Lanzamiento de podredumbre"] = {
1242499,
1242501,
1314991,
},
["La sangre hierve"] = {
1242502,
1266492,
},
["KristyTest"] = {
1242505,
},
["Piedra de hogar cósmica"] = {
1242509,
1261068,
},
["Fuera de página"] = {
1242510,
1252945,
1252959,
1279802,
1286887,
1304315,
},
["Llamada de vueladunas"] = {
1242521,
1244891,
},
["Es una escoba"] = {
1242527,
},
["Invocar acechadistorsiones"] = {
1242534,
},
["Marcar a Arator para volver de las misiones"] = {
1242544,
},
["Garras fantasmales"] = {
1242547,
1242552,
},
["Dissolve In Visual"] = {
1242548,
},
["[DNT] Stop dressing like that"] = {
1242549,
},
["Guadaña de descomposición"] = {
1242561,
1282565,
},
["Fauceoscura enloquecido"] = {
1242590,
1242591,
1242593,
1242595,
1242603,
1242605,
1242606,
1242612,
1242615,
1242617,
1242644,
1243004,
},
["Corrupción purulenta"] = {
1242601,
},
["Apestar"] = {
1242604,
},
["Obelisco distorsionado por el tiempo de brutalidad"] = {
1242607,
},
["Obelisco distorsionado por el tiempo del Vacío"] = {
1242609,
},
["Obelisco distorsionado por el tiempo del contendiente"] = {
1242610,
},
["Obelisco distorsionado por el tiempo del pacto"] = {
1242611,
},
["Lluvia de añublo"] = {
1242616,
1271967,
1271974,
1271975,
1272116,
},
["[DNT] Leviathan Cosmetic Aura"] = {
1242620,
},
["Invocar contendiente guardia apocalíptico"] = {
1242621,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Wrath of Void (DNT)"] = {
1242626,
},
["Buscadores verdeantes"] = {
1242648,
1258588,
},
["Aliento de flor de Luz"] = {
1242664,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: ChannelCastDirected and Cower (Hufton)"] = {
1242665,
},
["Oscuridad en descenso"] = {
1242666,
},
["Putreflor"] = {
1242691,
1242749,
1242969,
1286135,
1286533,
},
["Ayudando a Alleria"] = {
1242696,
1242709,
},
["Sincronizar sonidos armónicos"] = {
1242699,
},
["[DNT] Quest - Accept"] = {
1242701,
1243525,
},
["[DNT] Z3 Quest Accept"] = {
1242702,
},
["[DNT] Test Sound Water Boiling Bolt"] = {
1242741,
1244595,
},
["[DNT] Ping Flyers"] = {
1242744,
},
["Equipar a la fuerza escudo de guardia elfo de sangre"] = {
1242746,
1303836,
},
["Maleficio de parasitismo potenciado"] = {
1242751,
1242754,
1242755,
1242760,
},
["Receptor indigno"] = {
1242752,
},
["Oleada vigorizante"] = {
1242757,
1242761,
1242767,
1242785,
},
["Forjaalmas mejorado"] = {
1242763,
},
["Tajo de azote"] = {
1242766,
},
["Dulce liberación"] = {
1242768,
1244307,
},
["[DNT] Test Sound Water Underwater Bolt Large"] = {
1242771,
},
["Runa de evasión potenciada"] = {
1242772,
1242773,
1242774,
},
["Paso de errante"] = {
1242775,
},
["Riego"] = {
1242776,
},
["Etéreo consumido"] = {
1242777,
1242780,
},
["Amenaza fantasma"] = {
1242779,
},
["Latigazo Arcano"] = {
1242784,
},
["Día 1 del Claustro Umbrío"] = {
1242786,
},
["Tajo arrollador"] = {
1242790,
1242797,
1242810,
},
["Incubación de llamas"] = {
1242792,
1283491,
},
["Bendición de velocidad potenciada"] = {
1242798,
1242799,
1242800,
1242807,
},
["Llamas de la Luz"] = {
1242803,
},
["Viento de fuego efímero"] = {
1242804,
1242812,
},
["Añadir estantería de Orgrimmar corta"] = {
1242811,
},
["Añadir pérgola de madera recia"] = {
1242813,
},
["Llamas del Vacío"] = {
1242815,
},
["[DNT] Outsider Found"] = {
1242818,
},
["Masa viviente"] = {
1242823,
1242989,
},
["Robar el alma"] = {
1242825,
1242826,
1242827,
1242828,
1242829,
1242830,
1242962,
1249995,
},
["Imbuyendo energía reshii"] = {
1242841,
1242842,
},
["Tesoro inesperado"] = {
1242844,
1242845,
},
["12.0 Delves - DevouringHost - Submerge (Hufton)"] = {
1242846,
},
["Pasajero de esquife"] = {
1242847,
1242848,
1242852,
1242854,
1242859,
1242861,
1242876,
1242898,
1242899,
1242908,
1244239,
1244240,
1244241,
1244288,
1249195,
1249196,
1249197,
},
["[DNT] Show Siphon Energy"] = {
1242849,
},
["Expulsión de parásitos"] = {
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
["[DNT] Siphon Energy"] = {
1242851,
},
["Flor de Aln'hara"] = {
1242855,
},
["Duda instalada"] = {
1242862,
},
["Scritches and Scratches On Me (DNT)"] = {
1242863,
},
["AI Brains - DruidCatRake"] = {
1242870,
},
["Alaridos de un cielo olvidado: An'xoth"] = {
1242875,
},
["Gravedad abisal"] = {
1242881,
},
["Pétalos rechinadores"] = {
1242889,
1242890,
},
["[DNT] Take Fish"] = {
1242891,
1242892,
1242893,
1242894,
},
["Alaridos de un cielo olvidado: An'zuq"] = {
1242895,
},
["Echo Spawn FX [DNT]"] = {
1242896,
},
["Alaridos de un cielo olvidado: An'shuul"] = {
1242897,
},
["Implosión abisal"] = {
1242901,
},
["Maintain Summon [DNT]"] = {
1242902,
1302324,
},
["Nova de alma"] = {
1242903,
},
["Cenizas de Belo'ren"] = {
1242904,
},
["[DNT] Warning Decal"] = {
1242906,
},
["Infusión de jade"] = {
1242910,
},
["Bendición de capellán"] = {
1242914,
1243075,
},
["Técnicas prohibidas"] = {
1242917,
},
["Summon Prey [DNT]"] = {
1242919,
1242922,
1242923,
1242924,
1242925,
1242926,
1242927,
1242928,
1242929,
1242930,
1242931,
1242932,
1242933,
1242934,
1242935,
1242936,
1242937,
1242938,
1242939,
1242940,
1242941,
1242942,
1242943,
1242944,
1242945,
1242946,
1242947,
1242948,
1242949,
1242950,
1302320,
1302321,
1302322,
1302323,
},
["[DNT] Brain Channel - dummy (5 mins/movement breaks)"] = {
1242920,
},
["Tren de carga"] = {
1242921,
},
["Eco de Nalorakk"] = {
1242953,
},
["Ataque en grupo"] = {
1242955,
1242960,
},
["Rabia del Vacío"] = {
1242956,
},
["[DNT] Conversation Starter"] = {
1242959,
},
["AI Brains - Chat Periodic (NO CHANNEL) - Pt 01 - Breakable [DNT]"] = {
1242961,
},
["Override Aura [DNT]"] = {
1242970,
},
["Ecos radiantes"] = {
1242981,
},
["[DNT] Creature - Summon Cover"] = {
1242985,
},
["Expulsión de las Sombras"] = {
1242993,
},
["[DNT] Darkmaw Frenzy Cosmetic"] = {
1242999,
},
["Furia del dios de la guerra"] = {
1243002,
1243011,
1243015,
1243029,
1243273,
1243488,
},
["Mecatraje forjado por la Luz"] = {
1243003,
},
["Perseverancia de Inercius"] = {
1243005,
1243008,
},
["Picadura desvinculada"] = {
1243010,
1243019,
1243023,
1243027,
},
["Velocidad depredadora"] = {
1243012,
},
["Colisión de arena"] = {
1243017,
},
["Garfas gemelas"] = {
1243020,
},
["Furia de los dioses de la guerra"] = {
1243025,
},
["Añadir poste de cerca gnómico"] = {
1243031,
},
["Añadir cerca gnómica"] = {
1243032,
},
["Añadir cajón de movimiento perpetuo"] = {
1243033,
},
["Añadir barril de tallos sellado con pernos"] = {
1243034,
},
["Añadir barril de tallos autosellante"] = {
1243035,
},
["Añadir cajón mecánico pequeño"] = {
1243036,
},
["Añadir silla de tornillos"] = {
1243037,
},
["Añadir engranaje de H.O.G.A.R. pequeño"] = {
1243038,
},
["Añadir montón de engranajes gnómicos"] = {
1243039,
},
["Añadir recalibrador atómico desactivado"] = {
1243040,
},
["Añadir mecacofre de mecalmacenamiento"] = {
1243041,
},
["Añadir expositor de armamento de Mecandria"] = {
1243042,
},
["Añadir mesa de maleficios duradera"] = {
1243043,
},
["Añadir mesa larga forrada de cuero"] = {
1243044,
},
["Añadir cómoda abierta de Orgrimmar"] = {
1243045,
},
["Añadir espejo de pie del Ventajo"] = {
1243046,
},
["Añadir fuente del Ventajo"] = {
1243047,
},
["Añadir mesa de pícnic de maderero"] = {
1243048,
},
["Añadir mesa duradera larga"] = {
1243049,
},
["Añadir mesa de bar del Ventajo"] = {
1243050,
},
["Añadir barril con franjas y pinchos abierto"] = {
1243051,
},
["Añadir cajón con refuerzos de hierro abierto"] = {
1243052,
},
["Reliquia colgante"] = {
1243061,
},
["El destino de los devorados"] = {
1243062,
},
["[DNT] Checkpoint Stone Despawn"] = {
1243065,
},
["Carga de guerra"] = {
1243078,
1249100,
},
["Meditación de batalla"] = {
1243097,
},
["Espíritu fluyente"] = {
1243104,
},
["Visión horripilante"] = {
1243105,
1243113,
},
["[DNT] Challenge Venel Lightblood"] = {
1243107,
},
["Dispersión de niebla"] = {
1243110,
1243112,
},
["Garra de distorsión incorpórea"] = {
1243118,
1243121,
1243308,
1243415,
},
["[DNT] Brain Channel [SITTING] - dummy (5 mins/movement breaks)"] = {
1243123,
},
["12.0 Delves - DevouringHost01 - V01 - Pickup and Carry: Summon (Hufton)"] = {
1243128,
},
["Rearmando"] = {
1243129,
},
["Garras radiantes"] = {
1243131,
},
["[DNT] Brain Channel - SitGround and Talk Breakable"] = {
1243132,
},
["Golpe de distorsión incorpóreo"] = {
1243133,
},
["Mota del Vacío B"] = {
1243134,
},
["Mota del Vacío C"] = {
1243135,
},
["Mota del Vacío D"] = {
1243136,
},
["Aporreo vengativo"] = {
1243140,
1243141,
1243142,
1243340,
},
["Cancelar aura: Buceo de fase"] = {
1243146,
},
["Caída en picado floreciente"] = {
1243149,
},
["Eat My Corpse (DNT)"] = {
1243152,
},
["Senda del Dragón"] = {
1243155,
},
["Silk Ball [DNT]"] = {
1243160,
},
["Bendición: Salud victoriosa"] = {
1243161,
1273317,
},
["En compañía de Chana e Iz'ken"] = {
1243163,
},
["Brecha en la contención"] = {
1243165,
1243272,
},
["<DNT> Summon Chana"] = {
1243168,
},
["Bendición: Victoria de la relajación"] = {
1243171,
1273336,
},
["<DNT> Summon Iz'ken"] = {
1243172,
},
["Bendición: Olas victoriosas"] = {
1243173,
1273348,
},
["Bendición: Presencia del vencedor"] = {
1243174,
1276083,
},
["Bendición: Vendedor de manada de la victoria"] = {
1243175,
1273359,
},
["Bendición: Victoria por medio del subterfugio"] = {
1243176,
1273372,
},
["Bendición: Prisa abundante"] = {
1243177,
1273402,
},
["Bendición: Victoria a cualquier precio"] = {
1243178,
1273699,
1283756,
},
["Bendición: Crecimiento victorioso"] = {
1243179,
1274177,
},
["Bendición: Cacería interminable"] = {
1243184,
1273318,
},
["Bendición: A la caza de la simplicidad"] = {
1243185,
1273339,
},
["Bendición: Adaptación leal"] = {
1243186,
1277714,
},
["Bendición: Rédito garantizado"] = {
1243187,
1276094,
},
["Bendición: Vendedor de manada de la caza"] = {
1243189,
1273360,
},
["Bendición: Cacería astuta"] = {
1243190,
1273391,
},
["Bendición: Guía de la cosecha"] = {
1243191,
1273404,
1281578,
},
["Bendición: Apuesta de depredador"] = {
1243192,
1274009,
1280904,
},
["Bendición: Cazador paciente"] = {
1243193,
1274308,
1274311,
},
["Bendición: Llama de vitalidad"] = {
1243194,
1273324,
},
["Bendición: Llama fluida"] = {
1243195,
1277707,
},
["Bendición: Llama boyante"] = {
1243196,
1273353,
},
["Bendición: Llama embrujadora"] = {
1243197,
1276099,
},
["Bendición: Vendedor de manada del fuego"] = {
1243198,
1273361,
},
["Bendición: Llama creciente"] = {
1243200,
1273395,
},
["Bendición: Celeridad en la cosecha"] = {
1243201,
1273405,
},
["Bendición: Vidrio voraz"] = {
1243202,
1273696,
},
["Bendición: Llama de bonanza eterna"] = {
1243203,
1274391,
1274452,
},
["Bendición: Guerra de desgaste"] = {
1243204,
1273332,
},
["Bendición: Guerra contra amenazas"] = {
1243205,
1273345,
1273346,
1273347,
1276233,
},
["Bendición: Guerra contra las corrientes"] = {
1243206,
1273354,
},
["Bendición: Despojos de guerra"] = {
1243207,
1276107,
},
["Bendición: Vendedor de manada de la guerra"] = {
1243208,
1273362,
},
["Bendición: Preparativos para tiempos de guerra"] = {
1243209,
1273399,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
