local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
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
["Llevando miel ardiente"] = {
444711,
},
["Movimiento de Dorn"] = {
444718,
},
["El acarreo de Dorn"] = {
444721,
444725,
},
["[DNT] Cave Escort ongoing"] = {
444723,
444724,
},
["Furia del templario"] = {
444728,
},
["Objective Completed [DNT]"] = {
444742,
444744,
444748,
444750,
},
["Amor perdido"] = {
444746,
},
["[PH] Summoning Eligibility"] = {
444749,
},
["Traslación acelerada"] = {
444752,
444754,
},
["Cerca burbujeante"] = {
444755,
},
["Mira otra vez"] = {
444756,
},
["Conquista apocalíptica"] = {
444763,
},
["Supremacía del destripador"] = {
444767,
},
["Defunción inminente"] = {
444769,
445606,
},
["Impulso mortal"] = {
444770,
445630,
},
["Hojas abrumadoras"] = {
444772,
},
["Resolución feroz"] = {
444773,
458689,
},
["Provecho de la tormenta"] = {
444775,
446005,
},
["Agilidad sañosa"] = {
444777,
},
["Ciclón de matanza"] = {
444778,
},
["Malicia del destripador"] = {
444779,
},
["Idle .5 sec - Explode [DNT]"] = {
444782,
1257686,
},
["Reflejo fantasmal"] = {
444784,
},
["Perca sangrienta"] = {
444785,
},
["Esturión cristalino"] = {
444786,
},
["Bermejuela bismuto"] = {
444787,
},
["Sardinilla mordedora"] = {
444788,
},
["Miracielo susurrante"] = {
444789,
456158,
},
["Trucha branquiáurica"] = {
444790,
},
["Pez arcoíris especular"] = {
444791,
},
["Leucisco holgazán"] = {
444792,
},
["Lucio dórnico"] = {
444793,
},
["Buscapescadores atroz"] = {
444794,
},
["Pez martillo de Arathor"] = {
444795,
456584,
456585,
},
["Perca enana majestuosa"] = {
444796,
},
["Tiburón tugurio kaheti"] = {
444797,
},
["Pez costra blanquecino"] = {
444798,
},
["Mielga sanguina"] = {
444799,
},
["Cuervo marino con púas"] = {
444800,
},
["Pez señuelo de la reina"] = {
444801,
},
["Pez demonio maldito"] = {
444802,
},
["Celacanto despertado"] = {
444803,
},
["[DNT] Cancel All Convos + Update Phase + Zone Auras"] = {
444818,
},
["Arathi Carry Crate (DEPRECATED)"] = {
444819,
},
["Trampa de Forestal oscuro"] = {
444820,
444824,
},
["[DNT] Power Crystals Scenario Marker"] = {
444821,
},
["Ovación de terráneos"] = {
444822,
},
["Memoria de grabación"] = {
444823,
445897,
445898,
449632,
},
["Barrera reactiva"] = {
444827,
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
["Conducto flamígero"] = {
444843,
},
["Pulmones expandidos"] = {
444845,
},
["Demon Visual [DNT]"] = {
444847,
},
["Flame Visual [DNT]"] = {
444848,
},
["Trotallamas"] = {
444849,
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
["Activación de consola"] = {
444901,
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
["Bendición de la llama"] = {
444912,
444914,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Energía de pilón"] = {
444924,
},
["Acción evasiva"] = {
444926,
444929,
},
["Dragonblight - Jaraxxus - Scenario Aura [DNT]"] = {
444930,
},
["Asalto sin estorbos"] = {
444931,
},
["Disfraz insuperable de insecto"] = {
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
["Azote de garfas"] = {
444944,
470383,
1216056,
1295274,
},
["[DNT] Bug Disguise - Sturdy"] = {
444948,
},
["Precipicio de locura"] = {
444954,
444977,
444982,
444983,
},
["Red de maestro espía"] = {
444958,
444959,
},
["Cólera del archimago"] = {
444968,
},
["Dominio infalible"] = {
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
["Trituración venenosa"] = {
444985,
1278987,
1295940,
},
["Enseñanzas frioarcanas"] = {
444986,
458411,
460568,
},
["[DNT] Web Rim Ring"] = {
444993,
},
["Priory Chest Spawn Ping [DNT]"] = {
444994,
},
["Tótem volátil"] = {
444995,
455593,
455630,
456356,
456359,
458600,
1221347,
1221348,
1247376,
1247516,
1309924,
1309925,
},
["Exoesqueleto tóxico"] = {
444998,
445015,
},
["<DNT> In Aegwynn's Chamber"] = {
444999,
},
["Existencia pútrida"] = {
445001,
445005,
},
["Victoria de oscuridad profunda"] = {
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
["Aplicación de feromonas"] = {
445014,
},
["Embate espectral"] = {
445016,
},
["La porra de siempre"] = {
445018,
445057,
445058,
},
["Consumo insaciable"] = {
445019,
445132,
},
["Victoria fúngica"] = {
445020,
445139,
445156,
},
["Detonación nula"] = {
445021,
445915,
461478,
},
["[DND]Kill Credit"] = {
445022,
},
["Torbellino elemental"] = {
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
["Tótems gigantes"] = {
445026,
458016,
},
["Regreso rápido"] = {
445027,
457676,
457678,
457679,
457680,
},
["Dominio del imbuimiento"] = {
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
["Condensador de pulsos"] = {
445032,
},
["Imbuimientos de apoyo"] = {
445033,
},
["Tótems animados"] = {
445034,
458101,
458221,
461242,
467306,
},
["Flujo partido"] = {
445035,
},
["Coordinación totémica"] = {
445036,
},
["Lean Anim [DNT]"] = {
445044,
},
["Esencia de acólito"] = {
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
["Invocar a niño misterioso"] = {
445059,
445061,
},
["Quitando mugre"] = {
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
["Dragonblight - Thorim Scenario Aura"] = {
445064,
},
["Huevo mercúrico de Ovi'nax"] = {
445066,
},
["Canalizar red"] = {
445067,
},
["Wax-coated [DNT]"] = {
445072,
},
["Forma de llama"] = {
445074,
445075,
445134,
},
["Pincho de filete"] = {
445082,
},
["Estofado simple"] = {
445083,
},
["Filete de campo sin condimentar"] = {
445084,
},
["Micobrote rostizado"] = {
445085,
},
["Micobrote salteado"] = {
445086,
},
["Chili de Cristalia"] = {
445087,
},
["Kebab del Paso Horadado"] = {
445088,
},
["Filete a fuego rápido"] = {
445089,
},
["Carne con papas"] = {
445090,
},
["Palillos de costillas"] = {
445091,
},
["Albóndigas agridulces"] = {
445092,
},
["Cecina crepuscular tierna"] = {
445093,
},
["Bocadillos ácidos"] = {
445094,
},
["Palitos de pescado ardientes"] = {
445095,
},
["Filete con glaseado de jengibre"] = {
445096,
},
["Viejo lobo de mar"] = {
445097,
},
["Pastelito de Aleta Profunda"] = {
445098,
},
["Sopa dulce y picante"] = {
445099,
},
["El especial de sushi"] = {
445100,
457302,
},
["Pescado con papas"] = {
445101,
},
["Mariscos a la sal"] = {
445102,
},
["Solomillos marinados"] = {
445103,
},
["Rostizado a la miel"] = {
445104,
},
["Risotto de micobrote"] = {
445105,
},
["Pimientos de cueva rellenos"] = {
445106,
},
["Delicia de pescador"] = {
445107,
},
["Riqueza de Beledar"] = {
445108,
},
["Despedida de emperatriz"] = {
445109,
},
["Vianda de juglar"] = {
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
["Guiso completo"] = {
445115,
455960,
},
["Manjar marino"] = {
445116,
457301,
},
["Micobrote picado"] = {
445117,
},
["Filete racionado"] = {
445118,
},
["Caldo de carne condimentada"] = {
445119,
},
["Lanza de magma"] = {
445122,
},
["Trituración llameante"] = {
445125,
},
["Filete fresco"] = {
445127,
},
["Marcar un vehículo para conjurar una ilusión"] = {
445128,
},
["Exoesqueleto ardiente"] = {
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
["Rocío de feromonas"] = {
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
["Manifestación de horror"] = {
445174,
445197,
},
["[DNT] Bug Disguise Area Aura"] = {
445175,
},
["Excursión astral"] = {
445176,
},
["Gresca de borrachines"] = {
445180,
454488,
454489,
},
["Engendro de fuego"] = {
445186,
},
["Salva prendemechas"] = {
445191,
445195,
},
["[DNT] Maintain Scrit Summon"] = {
445196,
},
["Arsenal sin fin de Sikran"] = {
445203,
447970,
},
["Aguijón de magma"] = {
445205,
445213,
},
["Picadura abrasadora"] = {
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
["Piquete estático"] = {
445236,
},
["Agresión reverberante"] = {
445237,
445238,
445239,
445242,
445244,
445250,
},
["Extracción de carbón"] = {
445240,
},
["Ráfaga de bellotas viles"] = {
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
["Cañón de agua eXtremo A. Z."] = {
445249,
},
["Mordisco triturador"] = {
445251,
1270873,
1281713,
},
["Recuerdo del alma del mundo"] = {
445256,
461913,
461941,
},
["Ídolo de porcelana con punta de flecha"] = {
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
["Camino de la fundición corrompida"] = {
445269,
},
["Lanza de luz de Faerin"] = {
445271,
},
["[DNT]Flag Pixy Defeated"] = {
445274,
},
["[DNT] Open Web Barrier"] = {
445277,
},
["Lanzallamas vela"] = {
445293,
},
["[DNT] Cancel All Conversations"] = {
445294,
464253,
},
["[DNT] Screen Smoke and Fire"] = {
445295,
},
["Master Zone Scenario Advance"] = {
445296,
},
["Master Zone Scenario Shutdown"] = {
445298,
},
["Master Zone Scenario Controller"] = {
445299,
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
["Ola de choque violenta"] = {
445304,
445305,
},
["¡Mojado al eXtremo!"] = {
445306,
},
["Corte de tenaza"] = {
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
["Aceite de gracia de Beledar"] = {
445318,
451925,
451926,
451927,
451928,
451932,
451933,
},
["Sortilegio jubiloso - Orco"] = {
445319,
1236477,
},
["Celeridad radiante"] = {
445320,
},
["Fuerza juramentada"] = {
445321,
},
["Intelecto del consejo"] = {
445322,
449436,
449437,
449438,
},
["Caña de piedra nula con runas"] = {
445323,
},
["Varita de troncolanza encantada"] = {
445324,
},
["Canto de restitución blindada"] = {
445325,
},
["Sortilegio jubiloso - Trol"] = {
445326,
1236480,
},
["Adorno ilusorio: Cristal"] = {
445327,
463679,
},
["Delicadeza algari"] = {
445328,
},
["Sortilegio jubiloso - Vulpera"] = {
445329,
1236483,
},
["Canto de velocidad blindada"] = {
445330,
},
["Autoridad de aire"] = {
445331,
448830,
448831,
448832,
448833,
448834,
},
["Sortilegio jubiloso - Goblin"] = {
445332,
1236468,
},
["Radiancia cristalina"] = {
445333,
},
["Canto de evasión blindada"] = {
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
["Aceite de maná algari"] = {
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
["Versatilidad destellante"] = {
445340,
},
["Autoridad de las profundidades"] = {
445341,
449218,
449221,
449222,
449223,
},
["Sortilegio jubiloso - Kultirano"] = {
445342,
1236471,
},
["Sortilegio jubiloso - Draenei templeluz"] = {
445343,
1236472,
},
["Susurro de evasión de seda"] = {
445344,
},
["Sortilegio jubiloso - Trol zandalari"] = {
445345,
1236485,
},
["Aceite de toxinas de las profundidades"] = {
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
["Emblema de la Emisaria rúnico encantado"] = {
445347,
},
["Susurro de restitución de seda"] = {
445348,
},
["Versatilidad radiante"] = {
445349,
},
["Sortilegio jubiloso - No-muerto"] = {
445350,
1236481,
},
["Tenacidad de los juramentados"] = {
445351,
449116,
449117,
449118,
449120,
},
["Sortilegio jubiloso - Humano"] = {
445352,
1236470,
},
["Agilidad de jinete de la tormenta"] = {
445353,
},
["Emblema de la Emisaria dorado bajo encantamiento"] = {
445354,
},
["Cetro de magia radiante"] = {
445355,
},
["Sortilegio jubiloso - Elfo del Vacío"] = {
445356,
1236482,
},
["Sortilegio jubiloso - Mecagnomo"] = {
445357,
1236474,
},
["Golpe crítico destellante"] = {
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
["Caña de bismuto con runas"] = {
445361,
},
["Sortilegio jubiloso - Gnomo"] = {
445362,
1236467,
},
["Sortilegio jubiloso - Elfo de la noche"] = {
445363,
1236475,
},
["Destreza algari"] = {
445364,
},
["Sortilegio jubiloso - Pandaren"] = {
445365,
1236478,
},
["Sortilegio jubiloso - Tauren"] = {
445366,
1236479,
},
["Sortilegio jubiloso - Elfo de sangre"] = {
445367,
1236461,
},
["Marcha del explorador"] = {
445368,
},
["Atacar a Ctar'nis"] = {
445369,
},
["Sortilegio jubiloso - Orco mag'har"] = {
445370,
1236473,
},
["Polvo de espejo"] = {
445371,
},
["Caña de garraférrea con runas"] = {
445372,
},
["Susurro de velocidad de seda"] = {
445373,
},
["Susurro de restitución blindada"] = {
445374,
},
["Maestría radiante"] = {
445375,
},
["Susurro de velocidad blindada"] = {
445376,
},
["Sortilegio jubiloso - Tauren de Altamontaña"] = {
445377,
1236469,
},
["Ingenio algari"] = {
445378,
},
["Sagacidad del consejo"] = {
445379,
449055,
449056,
449059,
449088,
},
["Percepción algari"] = {
445380,
},
["Maestría destellante"] = {
445381,
},
["Glamur jubiloso - Terráneo"] = {
445382,
},
["Versatilidad maldita"] = {
445383,
448326,
448327,
448328,
},
["Celeridad destellante"] = {
445384,
455488,
},
["Arte lazopétreo"] = {
445385,
449111,
449112,
449113,
449114,
},
["Canto de gracia alada"] = {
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
["Canto de rapidez excavadora"] = {
445389,
449743,
449744,
449752,
},
["Sortilegio jubiloso - Natonocturno"] = {
445390,
1236476,
},
["Sortilegio jubiloso - Draenei"] = {
445391,
1236465,
},
["Susurro de evasión blindada"] = {
445392,
},
["Canto de colmillos absorbentes"] = {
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
["Concentración concentrada"] = {
445395,
},
["Marcha del defensor"] = {
445396,
},
["Sortilegio jubiloso - Huargen"] = {
445397,
1236484,
},
["Inventiva algari"] = {
445398,
},
["Emblema de la Emisaria deteriorado bajo encantamiento"] = {
445399,
},
["Sortilegio jubiloso - Enano Hierro Negro"] = {
445400,
1236463,
},
["Adorno ilusorio: Radiancia"] = {
445401,
463680,
},
["Sortilegio jubiloso - Enano"] = {
445402,
1236466,
},
["Autoridad de determinación ardiente"] = {
445403,
449209,
449210,
449211,
449212,
449213,
},
["¡Maestría en cañón de agua eXtremo!"] = {
445408,
},
["Chillidos agudos"] = {
445410,
445413,
},
["Camino de la nave insignia arathi"] = {
445414,
},
["Camino de la ascensión nerubiana"] = {
445416,
},
["Camino de la ciudad arruinada"] = {
445417,
},
["Camino del puerto sitiado"] = {
445418,
464256,
},
["Llamar alachillidos"] = {
445421,
445425,
445524,
445583,
},
["Vacío hambriento de Alleria"] = {
445423,
},
["Camino de la fortaleza crepuscular"] = {
445424,
},
["[DNT] Dread in the Den - Escape Aura"] = {
445427,
},
["Fortalecimiento sureki"] = {
445434,
},
["Camino de la hidromielería llameante"] = {
445440,
},
["Camino de las velas de amparo"] = {
445441,
},
["Camino de los jinetes de la tormenta caídos"] = {
445443,
},
["Camino de reverencia de la Luz"] = {
445444,
},
["Test Enchant - MM"] = {
445445,
},
["Perforador de quitina"] = {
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
["Ráfaga sureki"] = {
445475,
},
["[DNT] Stop Berrund"] = {
445476,
},
["Néctar de cenizas"] = {
445479,
456574,
},
["Energía para el día"] = {
445480,
456575,
462148,
},
["Batido rocoso"] = {
445482,
456413,
462176,
},
["Bocadillo dulce pegajoso"] = {
445483,
456577,
},
["[DNT] Start Berrund"] = {
445485,
},
["Cría arácnida"] = {
445486,
},
["Hilador nerubiano"] = {
445487,
},
["Arácnido funesto"] = {
445488,
},
["Brincamusgo"] = {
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
["Dragonblight - Frogs Scenario Aura"] = {
445512,
},
["[DNT] Despawn Summons"] = {
445515,
1263413,
},
["Barril de demolición arathi"] = {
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
["Retando"] = {
445538,
1245827,
},
["Cancelar todas las marcas"] = {
445546,
},
["Shake [DNT]"] = {
445547,
},
["Defensas modificadas"] = {
445549,
},
["Incubación suspendida"] = {
445560,
},
["Delayed Shake [DNT]"] = {
445564,
},
["Añublo inmaterial"] = {
445570,
},
["Martillo omega"] = {
445572,
445576,
},
["Enjambre frenético"] = {
445577,
},
["Azote del destripador"] = {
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
465612,
},
["[DNT] Carrying Keg"] = {
445587,
},
["[DNT] Play Scene ZKR"] = {
445588,
},
["Forja de hechizos aberrante"] = {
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
["¡Libérate!"] = {
445601,
445602,
453357,
453358,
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
["Hilos glotones"] = {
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
["Llaves de acorde radiante x5"] = {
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
["Emisión gaseosa"] = {
445764,
},
["Aura de acechador"] = {
445767,
},
["Oleada de burbujas"] = {
445771,
445772,
445776,
470590,
},
["Azote furioso"] = {
445774,
445805,
},
["Un beso arriesgado"] = {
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
["Esencia destrozada"] = {
445798,
462700,
462704,
464756,
1235733,
},
["Esencia destrozada - Inventiva"] = {
445802,
1239983,
},
["Pollo arathi"] = {
445803,
},
["Salto acolmillado"] = {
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
["Invocar puñofirme trinchamundos"] = {
445814,
},
["Pollo de tierras verdes"] = {
445815,
},
["Tiberius"] = {
445823,
},
["Frijol"] = {
445824,
},
["Vainilla"] = {
445826,
},
["Dragonblight - Point Emote Cast"] = {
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
["Invocar dorsofirme trinchamundos"] = {
445842,
},
["Invocar sabio trinchamundos"] = {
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
["Esencia destrozada - Ingenio"] = {
445852,
1239986,
},
["Abandonar el Justiciero"] = {
445855,
},
["Summon Spider [DNT]"] = {
445856,
},
["Esencia destrozada - Fabricación múltiple"] = {
445857,
1239984,
},
["Sinfonía de la experta en plagas"] = {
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
["Cañón de agua eXtremo R. S."] = {
445874,
},
["Vapor de espuma"] = {
445877,
445880,
460354,
463215,
},
["Precio oscuro"] = {
445878,
},
["Patas embarradas"] = {
445882,
445885,
},
["Bomba de humo de Janky"] = {
445884,
445893,
450865,
},
["Invocar capitán trinchamundos"] = {
445887,
},
["Descarga de espinas"] = {
445890,
445901,
445904,
445917,
445918,
},
["Invocar a la comandante Artrude"] = {
445899,
},
["<DNT> Fog Test"] = {
445900,
},
["Botín de cuchillo"] = {
445906,
},
["Cañón de agua eXtremo P. P."] = {
445919,
},
["Putrefacción abisal"] = {
445920,
445921,
453345,
},
["Cañón de agua eXtremo A. M."] = {
445924,
},
["Selector de cañón de agua eXtremo"] = {
445930,
},
["Emboscada del Vacío"] = {
445932,
445933,
446041,
446043,
1234018,
},
["Veneno de Corazonruin"] = {
445935,
},
["Expositor de cañón de agua eXtremo"] = {
445938,
},
["Racha de muertes"] = {
445943,
462139,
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
["Conjunto: Ropajes de jinete de la tormenta de las profundidades"] = {
445965,
},
["Conjunto: Ropajes de jinete de la tormenta frenético"] = {
445966,
},
["Conjunto: Ropajes de jinete de la tormenta campeón"] = {
445967,
},
["Conjunto: Ropajes de jinete de la tormenta chispeante"] = {
445968,
},
["Conjunto: Ropajes de jinete de la tormenta brillante"] = {
445969,
},
["Conjunto: Ropajes de jinete de la tormenta fulminante"] = {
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
["Antorcha chisporroteante"] = {
445981,
},
["Antorcha fugaz"] = {
445982,
},
["Arsenal: Martillos de tormenta oscuros de jinete de la tormenta"] = {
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
["Arsenal: Martillos de tormenta de bronce de jinete de la tormenta"] = {
445990,
},
["Experiencia adicional"] = {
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
["Arsenal: Martillos de tormenta de plata de jinete de la tormenta"] = {
445992,
},
["Alebrilla sacralizada"] = {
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
["Serpiente del emperador astral"] = {
446022,
},
["Cartera triunfante de emblemas de la Emisaria tallados"] = {
446023,
},
["Ranchi"] = {
446024,
449347,
},
["[DNT] Q06 Accept Conversation"] = {
446025,
},
["Oop'lajax"] = {
446027,
},
["Sepia berenjena"] = {
446030,
},
["Saltarín pantanosombrío"] = {
446031,
},
["Sostener martillo de tormenta"] = {
446033,
446063,
},
["Paquete de celebración de emblemas de la Emisaria rúnicos"] = {
446038,
},
["Mininevera goblin"] = {
446042,
450189,
},
["Conjunto glorioso de emblemas de la Emisaria dorados"] = {
446045,
},
["Tejedor"] = {
446046,
},
["Anub'Rekyute"] = {
446047,
},
["Picamordisco"] = {
446049,
},
["Sepia glauca"] = {
446050,
},
["Liberación de lava"] = {
446051,
447257,
},
["Dirigible de surcabismos"] = {
446052,
455563,
},
["Moquito cáustico"] = {
446055,
},
["Moquito sombrío"] = {
446057,
},
["Moco de ser del Vacío"] = {
446058,
},
["Transmutágeno retorcido"] = {
446059,
},
["[DNT] Attack Me Aura"] = {
446061,
446062,
446116,
446118,
},
["Tunelador"] = {
446077,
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
["Unitardo de múrloc mimoaletas verde"] = {
446137,
},
["[DNT]Cancel Husband Nerubian Summon - DEMON CREATOR"] = {
446149,
},
["Unitardo de múrloc mimoaletas púrpura"] = {
446151,
},
["[DNT] Wenren Helped 2 Kill Credit"] = {
446152,
},
["Desgarro dentefiloso"] = {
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
["Las Hebras Desgarradas"] = {
446184,
},
["[DNT] Threat Ping"] = {
446206,
1260601,
},
["Anomalía detectada"] = {
446208,
},
["Transmisor traicionero"] = {
446209,
},
["[DNT] Kill Credit: Readying Interact"] = {
446216,
},
["[DNT] Bubbles"] = {
446218,
},
["Viaje largo, ojos cansados"] = {
446223,
},
["(DNT) Teleport to Dornogal"] = {
446225,
},
["(DNT) Nerubian Taxi to Dornogal (MA)"] = {
446227,
},
["Explosión repelente"] = {
446230,
446232,
446254,
},
["Carroña de distracción"] = {
446235,
},
["[DNT] Test Deadmines"] = {
446241,
},
["Ahorrar energía"] = {
446245,
},
["Caracol musgoso"] = {
446247,
446248,
},
["Masa consumidora"] = {
446249,
446251,
446329,
464621,
464624,
},
["Caracol de mar musgoso"] = {
446250,
},
["Solidificar"] = {
446255,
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
["Servobot terráneo"] = {
446291,
},
["Pólipos de las profundidades marinas"] = {
446300,
446306,
446307,
446309,
446321,
},
["Choque de tentáculo"] = {
446304,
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
["Tormenta plumífera"] = {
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
["Claridad absoluta"] = {
446345,
},
["Cartera de emblemas de la Emisaria tallados"] = {
446346,
446407,
},
["Una calavera en un letrero"] = {
446350,
},
["Erupción de telaraña"] = {
446351,
},
["Trizaolas genial de Kezan"] = {
446352,
},
["Collapsed Tunnel"] = {
446353,
},
["Pira sacrificial"] = {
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
["Protocolo de muro de fuego"] = {
446401,
},
["Chispa llameante de Beledar"] = {
446402,
},
["Llama sacrificial"] = {
446403,
},
["<DNT> Dust"] = {
446411,
1295181,
},
["Dummy Area Aura"] = {
446412,
},
["Luminiscencia de candelilla"] = {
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
["Machaque sombrío"] = {
446419,
},
["[DNT] Attack Ping"] = {
446421,
446443,
460784,
},
["Agarre babeante"] = {
446422,
446425,
446760,
446765,
},
["Last Flight of The Soundness"] = {
446423,
},
["Aparición de aferrador infestado"] = {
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
["Llamar a Lisco"] = {
446431,
446608,
},
["Pelusa"] = {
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
["Brinqui brinqui"] = {
446438,
},
["A Weathered Tome"] = {
446439,
},
["Flecos"] = {
446440,
},
["Abucheo provocador"] = {
446447,
},
["Brincarito gargantarroja"] = {
446452,
},
["[DNT] Cancel Button"] = {
446455,
446602,
},
["A Tattered Letter"] = {
446457,
},
["Golpe vasto"] = {
446462,
},
["Saltarín"] = {
446463,
},
["Serpenteante"] = {
446464,
},
["Andante"] = {
446465,
1251806,
},
["Moco fracturado"] = {
446469,
446476,
446479,
446480,
},
["A Scout's Journal"] = {
446471,
},
["Ruptura mayor"] = {
446473,
},
["Refuerzos viscosos"] = {
446474,
446484,
446485,
446488,
},
["Giro experto"] = {
446478,
},
["Protección de la realeza"] = {
446481,
446482,
448565,
},
["Ruptura menor"] = {
446486,
},
["Aragusano ébano"] = {
446490,
},
["Gusano dominante kaheti"] = {
446491,
},
["Aragusano común"] = {
446492,
},
["Mascahuesitos"] = {
446493,
},
["Esporuelo"] = {
446496,
446497,
446499,
446502,
},
["Esporuelo violeta"] = {
446498,
},
["Hemoespora"] = {
446500,
},
["Esporuelo esmeralda"] = {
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
["Ponzoñala"] = {
446512,
},
["Sceaduthax"] = {
446513,
},
["Bebehuesos nidopilar"] = {
446514,
},
["Bramido de estampida"] = {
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
["Teletransporte: Dornogal"] = {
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
["Arrojando antorchas"] = {
446571,
},
["[DNT] Vomit"] = {
446574,
},
["Alebrilla cobrichispa"] = {
446583,
},
["Moscaluz azur"] = {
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
["Shadecaster: Nefferess"] = {
446614,
446647,
},
["Traer refuerzos"] = {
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
["Abandonar bola de sombras"] = {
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
["Torch Toss (land) 2.0"] = {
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
["Arrebato de oscuridad"] = {
446682,
446683,
446684,
446688,
446692,
446843,
455902,
},
["Faltriquera de emblemas de la Emisaria deteriorados"] = {
446686,
},
["Mutación: Voraz"] = {
446690,
},
["Paquete de emblemas de la Emisaria rúnicos"] = {
446691,
},
["Feromonas de frenesí"] = {
446693,
459256,
},
["Mutación: Necrótica"] = {
446694,
},
["Mechacera"] = {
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
["Reptador caparamagma"] = {
446744,
},
["Champiñón de velocidad"] = {
446747,
},
["[DNT] Chest Opening"] = {
446748,
},
["Caracolava"] = {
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
["Lentón de las profundidades"] = {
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
["Acuabátido subterráneo"] = {
446767,
},
["Troglorrana"] = {
446768,
},
["Carrying Bench [DNT]"] = {
446770,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - Cover"] = {
446774,
},
["Anulación de nombre Zeta-Zeta"] = {
446775,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - OnHit"] = {
446777,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Spawn AreaTrigger"] = {
446778,
},
["Laringe del orador opresivo"] = {
446787,
446822,
},
["Saltarín rayaduro"] = {
446791,
},
["[DNT] Cracker Open Visual"] = {
446795,
},
["Petrocordero fragante"] = {
446796,
},
["Lanamusgo de arenisca"] = {
446797,
},
["Musguita Rosy"] = {
446798,
},
["Lanamusgo cobalto"] = {
446799,
},
["Lanamusgo de esquisto"] = {
446800,
},
["Margo"] = {
446801,
},
["Jugos sabrosos"] = {
446805,
},
["Engránaran dentado"] = {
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
["Hilador rak-ush"] = {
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
["Bilis infeccioso"] = {
446831,
446844,
446845,
446846,
},
["Infusión de veneno"] = {
446832,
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
["Invocar corventoso"] = {
446857,
460615,
462790,
},
["Barrida giratoria"] = {
446862,
446863,
446872,
},
["Pedestal de polillas"] = {
446864,
},
["Despojo de los emancipados abierto"] = {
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
["Ki'katal, la Cosechadora"] = {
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
["Marsuul al hombro"] = {
446911,
},
["Dar perla elemental"] = {
446914,
},
["Start Conversation: Noblegarden - Spring Collector - Talking Heads [DNT]"] = {
446922,
447217,
},
["Deshilvanado"] = {
446926,
},
["Madeja de tejido del crepúsculo"] = {
446927,
},
["Madeja de tejido del alba"] = {
446928,
},
["Madeja de urditela"] = {
446929,
},
["Mandiletes del alba hilada"] = {
446930,
},
["Botines del alba hilada"] = {
446931,
},
["Guantes del ocaso hilado"] = {
446932,
},
["Zapatillas del ocaso hilado"] = {
446933,
},
["Brazales de alba cálida"] = {
446934,
457629,
},
["Brazales de puesta del sol fría"] = {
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
["Sombrero de jardinería de urditela"] = {
446964,
},
["Gorro de pesca de urditela"] = {
446965,
},
["Sombrero de encantador de urditela"] = {
446966,
},
["Abrigo de sastre de urditela"] = {
446967,
},
["Toga de alquimista de urditela"] = {
446968,
},
["Gorro de cocinero de urditela"] = {
446969,
},
["Sombrero de artesano jardinero"] = {
446970,
},
["Gorro de artesano pescador"] = {
446971,
},
["Sombrero de artesano encantador"] = {
446972,
},
["Toga de alquimista artesano"] = {
446973,
},
["Gorro de chef artesano"] = {
446974,
},
["Abrigo de artesano sastre"] = {
446975,
},
["Bolsa de urditela"] = {
446976,
},
["Bolsa de componentes de tejido del alba"] = {
446977,
},
["Bolsa de componentes de urditela"] = {
446978,
},
["Bolsa de tejido del crepúsculo"] = {
446979,
},
["Sobre de preparador de brebajes"] = {
446982,
},
["Cartera de ignición"] = {
446983,
455663,
},
["Bolsa de trabajo de moldeacueros"] = {
446984,
455979,
},
["Mensajero “infinitamente” mágico"] = {
446985,
456873,
},
["Caja de herramientas de prodigio"] = {
446986,
},
["Mochila de la Luna Negra"] = {
446987,
455664,
464590,
},
["Cartera de semillas de jardinero"] = {
446988,
456164,
},
["Escarcela de excavador"] = {
446989,
},
["Bolso de joyero"] = {
446990,
},
["Revestimiento de hiloalba"] = {
446991,
457665,
457666,
457667,
457669,
},
["Revestimiento de hilonocta"] = {
446992,
457674,
457675,
457677,
457681,
},
["Hilo de bordado de preservación"] = {
446995,
},
["Paño para pulir brillante"] = {
446996,
},
["Hilo de bordado de urditela"] = {
446997,
},
["Paño para pulir áspero"] = {
446998,
},
["Hilo de hechizo de urditela"] = {
446999,
457624,
457625,
457626,
},
["Hilo de hechizo anochecido"] = {
447000,
457621,
457622,
457623,
},
["Hilo de hechizo amanecido"] = {
447001,
457615,
457616,
457617,
457618,
457619,
457620,
},
["Venda de urditela"] = {
447002,
462166,
},
["[DNT] Ausgazur Holding Gems"] = {
447004,
},
["Reins [DNT]"] = {
447006,
},
["Azotasangre dócil"] = {
447008,
},
["Creciñuelo cultinocta"] = {
447009,
},
["Amenaza hongo fantasma"] = {
447010,
},
["Brotañublo"] = {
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
["Mandíbula quebrada"] = {
447018,
},
["Pescador exaltado"] = {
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
["Conjunto: Ropa de playa tropical negra"] = {
447027,
},
["Conjunto: Tropical azul"] = {
447028,
},
["Conjunto: Tropical rosa"] = {
447029,
},
["Conjunto: Ropa de playa tropical soleada"] = {
447030,
},
["Forzar invocador a montar corventoso"] = {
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
["Vela gigante"] = {
447055,
},
["Cenizabeja abrasadora"] = {
447057,
},
["Toxina hielasangre"] = {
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
["¡Enloquecido con hidromiel!"] = {
447072,
458830,
},
["Equipar armadura terránea"] = {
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
["Rocas destruidas"] = {
447074,
447078,
},
["Start Conversation if Both Quests Accepted [DNT]"] = {
447079,
},
["Regreso a las Islas del Eco"] = {
447083,
},
["Sombrero de boskrraíz"] = {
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
["Paso sinérgico (Se acumula)"] = {
447114,
},
["Paso sinérgico (Aura de escamas)"] = {
447115,
},
["Paso sinérgico (Escamas)"] = {
447118,
},
["Pegote de veneno"] = {
447127,
447129,
447133,
1227458,
},
["Vegetación exuberante"] = {
447131,
447132,
},
["Feromonas de guerra"] = {
447137,
},
["Abalanzamiento pulverizador"] = {
447139,
447141,
447145,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Abeja de hidromiel planeadora"] = {
447151,
},
["Hilos de depredación"] = {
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
["Cenizabeja iracunda"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Poción de sombra brillante de fuerza de muchas extremidades"] = {
447168,
},
["Máscara de la muerte"] = {
447169,
448792,
449838,
464257,
},
["Brillácaro ancestral"] = {
447173,
},
["Capa de muerte"] = {
447174,
463597,
1245824,
1250402,
1250403,
},
["Brillácaro cian"] = {
447176,
},
["[DNT] Recitation Active"] = {
447179,
},
["Hilos sofocantes"] = {
447180,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Enjambróptero aguamarina"] = {
447185,
},
["<DNT> Citizen"] = {
447186,
447191,
447196,
447197,
447199,
},
["Rasgadura de Vacío"] = {
447187,
447202,
447205,
1281549,
1281550,
1281551,
},
["Enjambróptero anidado"] = {
447189,
},
["Enjambróptero ensombrecido"] = {
447190,
},
["[DNT] Cancel Recitation Auras - Demon"] = {
447192,
},
["[DNT] Cancel Recitation Auras"] = {
447193,
},
["Cazacielos enjambróptero"] = {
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
["Mente deshilvanada"] = {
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
["LDV"] = {
447227,
},
["See Treasures (DNT)"] = {
447229,
},
["Aparición de Skarden JR"] = {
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
["Disolver en"] = {
447249,
},
["Aura radiante"] = {
447250,
},
["[DNT] Summon Orweyna Q07b"] = {
447251,
447253,
},
["Juicio de la forja"] = {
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
["Escarbar entre la chatarra"] = {
447310,
},
["Revolver partes"] = {
447311,
},
["Inventar"] = {
447312,
},
["Desarmar invención"] = {
447313,
},
["Emisor de genialidad estudiosa"] = {
447314,
},
["Generador de ideas revolucionado"] = {
447315,
},
["Potenciador de ideas supercargado"] = {
447316,
},
["Inhibidor de distracción peligrosa"] = {
447317,
},
["Brazales explosivos"] = {
447318,
},
["Avambrazos de ventilación"] = {
447319,
},
["Cubremuñecas chirriantes"] = {
447320,
},
["Puños destartalados"] = {
447321,
},
["Cortadoras de tela de bismuto con resorte"] = {
447322,
},
["Cortadoras de tela de aqirita con resorte"] = {
447323,
},
["Proyector de ondas cerebrales de bismuto"] = {
447324,
},
["Proyector de ondas cerebrales de aqirita"] = {
447325,
},
["Compadre de pesca de bismuto"] = {
447326,
},
["Compadre de pesca de aqirita"] = {
447327,
},
["Tenazas de bismuto de lapidario"] = {
447328,
},
["Tenazas de aqirita de lapidario"] = {
447329,
},
["Casco de minero de bismuto"] = {
447330,
},
["Casco de minero de aqirita"] = {
447331,
},
["Churumbele potenciado con bismuto"] = {
447332,
},
["Churumbele potenciado con aqirita"] = {
447333,
},
["Tesoro de bismuto de minero"] = {
447334,
},
["Tesoro de aqirita de minero"] = {
447335,
},
["Puñado de tuercas de bismuto"] = {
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
["Poción detonante de velocidad"] = {
447342,
453040,
453051,
},
["Poción detonante de recuperación"] = {
447343,
453162,
453166,
},
["Poción detonante de poder"] = {
447344,
453205,
453245,
},
["Artilugio: Taladro de entregas terráneo"] = {
447350,
},
["Artilugio: Inyector de salud buscacorazones"] = {
447351,
},
["PAM x2"] = {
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
["Dispositivo para redirigir la culpa"] = {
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
["Faro de redistribución de energía"] = {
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
["Pilón de pausa"] = {
447365,
452993,
453003,
},
["Robot de reparación algari 11O"] = {
447367,
453942,
},
["Proyector portable de posibilidades de profesión"] = {
447368,
},
["Cápsula de escape defectuosa"] = {
447370,
452311,
},
["Cámara sin rollo"] = {
447371,
455023,
},
["Generador de agujeros de gusano: Khaz Algar"] = {
447372,
},
["Aporreador masivo 2-30"] = {
447373,
448186,
},
["Caja de bums"] = {
447374,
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
["4UT0-41M3R"] = {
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
["Dados de la suerte"] = {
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
["Enjambre de centinelas"] = {
447399,
},
["Fauces infestantes"] = {
447400,
447404,
},
["[DNT]Slime Propagation"] = {
447402,
448037,
},
["Azotador celestial sañoso"] = {
447405,
449325,
},
["[DNT] Test Dire Maul East"] = {
447407,
},
["Lucha"] = {
447411,
447440,
450191,
450199,
450343,
450345,
450357,
452096,
452100,
456519,
456521,
461820,
},
["Trituraolas goblin perlada"] = {
447413,
},
["[DNT] Cosmetic - Grimweave Cage"] = {
447414,
},
["[DNT]Slime Adherence"] = {
447416,
},
["Adhesión de baba"] = {
447417,
448034,
448038,
448080,
},
["Escaneo de diagnóstico"] = {
447418,
},
["Scan Visual Test"] = {
447420,
},
["Summon Waterpool - Personal Boss"] = {
447421,
},
["Summon Waterpool Melee"] = {
447422,
},
["Summon Waterpool - Ranged"] = {
447423,
},
["Summon Waterpool - Caster"] = {
447424,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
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
["Rastro de flores de cerezo"] = {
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
["Chirrido de la madre de linaje"] = {
447458,
},
["Olas paralizantes"] = {
447462,
447492,
447529,
451607,
452086,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Conjunto: Traje de baño tropical negro"] = {
447468,
},
["[DNT]Strength Potion Override"] = {
447470,
},
["Escaneo cognitivo"] = {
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
["Armonizado con las Minas"] = {
447489,
},
["<DNT> Fade to Black"] = {
447494,
1300210,
1300331,
},
["Salpicadura de ácido volátil"] = {
447495,
},
["Escaneo del despertar"] = {
447497,
},
["Cielos peligrosos"] = {
447498,
456486,
},
["Carnerolito de cobalto"] = {
447499,
},
["Quemazón necrótica"] = {
447500,
1277777,
},
["Carnerolito de granito"] = {
447501,
},
["Petrodestrero de alabastro"] = {
447502,
},
["Petrodestrero de cimientos"] = {
447503,
},
["Transportando un sextante"] = {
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
["Summon Coastal - Melee"] = {
447517,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Grimlurk Slain Ping"] = {
447520,
},
["Canción discordante"] = {
447521,
},
["Summon Coastal - Ranged"] = {
447522,
},
["Summon Coastal - Caster"] = {
447523,
},
["Summon Coastal - Personal Boss"] = {
447526,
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
["Sincronizar gema de artilugio"] = {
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
["Kah, Rey de las profundidades"] = {
447867,
},
["Tratado algariano sobre inscripción"] = {
447868,
},
["Polvo de huevo de primera"] = {
447869,
},
["Todo-en-un-pincho"] = {
447870,
},
["Sorbo de proteína"] = {
447871,
456576,
},
["Revuelto esponjoso"] = {
447872,
},
["Salsa secreta"] = {
447873,
},
["Galletas de amiguito"] = {
447874,
},
["Especialidad de Azj-Kahet"] = {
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
["Potaje imbuido con sombras"] = {
447878,
},
["[DNT] Rescued Lisky Teleport in"] = {
447897,
},
["Magra"] = {
447900,
},
["Sir Sombrío Mrrgglton Júnior"] = {
447902,
},
["Amalgama umbría"] = {
447903,
},
["[DNT] Recitation Complete - Demon"] = {
447905,
},
["Mortero fundido"] = {
447909,
447918,
449153,
449154,
453059,
},
["[DNT] Ping Miners"] = {
447919,
},
["Petrodestrero de arcilla"] = {
447933,
},
["Carnerolito de arenisca"] = {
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
["Gnatorreptador feroz"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Montar en compañía - Activado"] = {
447959,
},
["Montar en compañía - Inactivo"] = {
447960,
},
["Postura - Fortalecimiento sureki"] = {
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
["Chascapinzas rechoncho"] = {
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
["Poción de sombra brillante de velocidad arácnida"] = {
447975,
},
["Poción de sombra brillante de defensa quitinosa"] = {
447976,
},
["[DNT]Defense Potion Override"] = {
447977,
},
["Postura - Exterminación sureki"] = {
447978,
},
["Explosión de penumbra"] = {
447983,
},
["Canción interior"] = {
447989,
},
["Anomalía de protocolo de purga"] = {
447992,
},
["Sleeping Sleep - Flayer Alternate"] = {
447994,
},
["Penumbra radiante"] = {
447999,
448006,
451445,
451459,
451460,
},
["Cera burbujeante"] = {
448000,
448001,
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
["Saco de entrañas alquímico"] = {
448009,
462572,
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
["Erupción penumbrosa"] = {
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
["Postura - Ráfaga sureki"] = {
448036,
},
["tobedeleted (DNT)"] = {
448039,
},
["Conferir luz"] = {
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
["Sin ataques automáticos"] = {
448051,
},
["Cosmetic Aura: On Fire, No Smoke [DNT]"] = {
448052,
},
["Maleficio de aborrecimiento"] = {
448060,
448099,
448100,
},
["Marcar esquife - Objetivo completo"] = {
448061,
},
["Clone Despawn [DNT]"] = {
448063,
},
["Impacto del Vacío"] = {
448065,
448066,
448071,
1220608,
1220611,
1220614,
1223166,
1223167,
1233881,
1233882,
1233903,
1233905,
1233943,
1234077,
1234078,
1234090,
1247615,
1247616,
1248084,
1262086,
1262087,
1277775,
1279518,
1279805,
1288181,
},
["Salpicadura de miel"] = {
448067,
},
["Weak Lionfish - Treasure Tracking"] = {
448073,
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
["Conjunto: Traje de baño de alborada tropical"] = {
448120,
},
["Conjunto: Traje de baño tropical rosa"] = {
448121,
},
["Conjunto: Traje de baño tropical soleado"] = {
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
["Portal a las Minas Resonantes"] = {
448129,
},
["Portal a Cristalia"] = {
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
["Fade Ping"] = {
448153,
},
["Temblores chocantes"] = {
448155,
},
["Infusión del Vacío"] = {
448157,
450612,
1214612,
1223874,
1232782,
1245960,
1248229,
1252641,
1252642,
1261356,
1262508,
1264223,
1264229,
1266838,
1271081,
1287333,
1287336,
1287358,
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
["Red robusta"] = {
448174,
},
["Caparazón blindado"] = {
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
["Unidad de defensa mecánica 1-11"] = {
448188,
},
["[DNT] Front of the Line"] = {
448189,
},
["Lanzar pegote de lava"] = {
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
["Equipar armas terráneas"] = {
448205,
459397,
},
["Asolar prototipo"] = {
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
["Caparazón de refugio"] = {
448212,
},
["Equipar bolsas terráneas"] = {
448221,
448222,
},
["Rocío mucoso"] = {
448224,
},
["Friendly Thak"] = {
448236,
},
["Salva asquerosa"] = {
448247,
448248,
},
["Spear Stalker Visual (Impact)"] = {
448252,
},
["[ASC] Airship Stuck Cutscene"] = {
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
["Friendly Thak - Treasure Tracking"] = {
448266,
},
["[DNT] Arathi's End - Q03 - Faerin Lothar Guardian Aura"] = {
448267,
},
["[DNT] Arathi's End - Monte Gazlowe Guardian Aura"] = {
448268,
},
["Carga subterránea"] = {
448269,
448270,
448271,
448274,
1237195,
1237199,
1299130,
1299135,
1300083,
},
["¡Necesito que me ayuden!"] = {
448272,
},
["Marcar a Faerin"] = {
448273,
460266,
463144,
463424,
},
["Tiempo de reutilización de luz"] = {
448275,
},
["Arsenal: Armamentos de fuego vil ardientes"] = {
448277,
},
["Quietud interior"] = {
448278,
1271482,
},
["Envoltura del Vacío"] = {
448279,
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
["Diario de municiones de expedicionario"] = {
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
["Aeronave de movimiento rápido"] = {
448322,
465200,
1230352,
},
["Barrera de Vacío"] = {
448329,
473405,
1224644,
1225381,
1235807,
1236563,
1265996,
1286012,
1296423,
},
["[DNT] Slagshell Aggro Ping"] = {
448330,
},
["Colocar alfazito"] = {
448342,
},
["\"BOOM Treats!\" - Summon Bomb Beetle"] = {
448344,
},
["Channel: Dark Water Magic, Hands Precast, Self"] = {
448345,
},
["Red cáustica"] = {
448346,
},
["Detonación glacial"] = {
448347,
449015,
},
["Carro ardiente"] = {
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
["Explosión arándana"] = {
448360,
},
["Combo Tracker [DNT]"] = {
448361,
},
["Columpio de telaraña"] = {
448362,
},
["Combo Tracker Cancel [DNT]"] = {
448363,
},
["Velos de la muerte"] = {
448364,
},
["Locura mangoro"] = {
448367,
},
["Apocalipsis naranja"] = {
448368,
},
["Estallido de ostras"] = {
448369,
},
["Monstruo aterrador"] = {
448371,
448382,
448453,
},
["High Speaker Brinthe - Promotion - Title Override"] = {
448373,
},
["Atado por el destino"] = {
448378,
448379,
448383,
448385,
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
["Cartera de semillas natormento"] = {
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
["Teletransportar adentro"] = {
448439,
},
["Teletransportar afuera"] = {
448440,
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
["Pegajoso"] = {
448457,
448459,
468955,
},
["Apocalipsis cósmico"] = {
448458,
448460,
448461,
448464,
},
["Provocación fanfarrona"] = {
448463,
448470,
},
["Haz holográfico"] = {
448466,
},
["Dentellada de kaiju"] = {
448474,
448477,
},
["ForceCast to Taplist (DNT)"] = {
448475,
448478,
452004,
452005,
},
["¡Monstruo atemorizado!"] = {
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
["Protección del devoto"] = {
448488,
448489,
448494,
448505,
448512,
448617,
462514,
},
["Cancelar Fingir muerte"] = {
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
["Libro de la Inspiración de la Luz"] = {
448521,
448527,
},
["Storm Elemental Spawn VFX [DNT]"] = {
448525,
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
["Baba pulsante"] = {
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
["El piso es agua"] = {
448587,
448605,
448611,
448801,
448804,
},
["Llamado de zánganos"] = {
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
["Jugando Gambito de la Luz."] = {
448597,
},
["[DNT] Trigger Phase Transition Cover"] = {
448598,
1224843,
},
["Esferas piroarcanas"] = {
448601,
449849,
},
["Esfera piroarcana"] = {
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
["Susurro instigador"] = {
448607,
448616,
},
["Mácula del Vacío"] = {
448609,
1214747,
},
["Entrega precipitada"] = {
448619,
448920,
448935,
448983,
448987,
449090,
453827,
},
["[JR]Encender la vela"] = {
448620,
},
["Channel: Dark Water Magic to Target, Target Empowered"] = {
448626,
},
["Posición enemiga"] = {
448631,
},
["Estampida escudo"] = {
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
["Temblores enterrados"] = {
448644,
448650,
},
["¡Lo logré!"] = {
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
["Invocación: fénix arcano"] = {
448658,
},
["Fénix arcano"] = {
448659,
},
["Descarga ácida"] = {
448660,
448665,
449836,
},
["[DNT] Cosmetic Hearts"] = {
448661,
},
["Paquete caliente"] = {
448662,
},
["Jaula kobismal"] = {
448664,
},
["Combo aluvión"] = {
448667,
448668,
448670,
},
["Cosecha fantasmal"] = {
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
["Infrarreptador de legado"] = {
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
["Limpiar suciedad"] = {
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
["Conjunto: Traje de buceador azul"] = {
448781,
},
["Conjunto: Traje de buceador de profundidades extremas"] = {
448782,
},
["[DNT] Swabbies Slain"] = {
448783,
},
["Conjunto: Traje de buceador verde"] = {
448784,
},
["Conjunto: Traje de buceador cobre"] = {
448785,
},
["Carrete de telaraña"] = {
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
["Exigencia sagrada"] = {
448791,
1246749,
},
["Guía de batalla desgastada"] = {
448795,
},
["Pociones preservadas"] = {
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
["Empoderamiento asqueroso"] = {
448810,
},
["Vela cauterizante"] = {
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
["Jaula de topos"] = {
448825,
448826,
448827,
448829,
},
["Rapidina"] = {
448836,
448838,
},
["Channel: Dark Water Magic, Hands Precast, UseStanding, Self"] = {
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
["Montura de pez dios antiguo azul"] = {
448845,
},
["El vigilante entre las olas"] = {
448849,
},
["Kah, leyenda de las profundidades"] = {
448850,
},
["Behemoth corrupto sondaluz"] = {
448851,
},
["Arrebato profanador"] = {
448852,
},
["[DNT] Range Circles 10,15,30"] = {
448853,
},
["Cargamento de tropas"] = {
448855,
},
["Baba salina atomizada"] = {
448856,
},
["Ira audaz"] = {
448859,
450777,
},
["Órdenes juramentadas"] = {
448867,
},
["Poción maldita de la buena fortuna"] = {
448868,
459271,
},
["Feromonas extrañas"] = {
448869,
},
["Pincho de roca"] = {
448870,
448877,
448882,
},
["Summon Ancient Falls - Caster"] = {
448871,
},
["Summon Ancient Falls - Ranged"] = {
448872,
},
["Summon Ancient Falls - Melee"] = {
448874,
},
["Summon Candlemass Quarry - Caster"] = {
448875,
},
["Escarpines fúngicos"] = {
448876,
448879,
448881,
},
["Summon Candlemass Quarry - Melee"] = {
448878,
},
["Summon Candlemass Quarry - Ranged"] = {
448880,
},
["Summon Ancient Falls - Personal Boss"] = {
448883,
},
["Summon Candlemass Quarry - Personal Boss"] = {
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
["Empujón cobarde"] = {
448897,
},
["[DNT] Drop memory gem"] = {
448899,
},
["[DNT] Unseeming Shift Cosmetic - 20"] = {
448917,
},
["Potenciación de vela"] = {
448918,
},
["Maravilla asombrosa"] = {
448924,
},
["Vacilación oscura"] = {
448934,
},
["Sombrero confiable"] = {
448937,
448938,
454301,
},
["Sombra encadenada"] = {
448939,
},
["Engendro de Beledar"] = {
448941,
},
["Llevar barril de hidromiel cinéreo"] = {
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
["Resonancia de glifo de cielonáutica"] = {
448988,
},
["Recolección de magia"] = {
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
["Esfumar purga"] = {
449002,
},
["<DNT> Channel Shield"] = {
449028,
},
["[DNT] Wax Giant Cosmetics"] = {
449030,
},
["Arrojar carretilla"] = {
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
["Summon Sacrifical Pit - Caster"] = {
449054,
},
["Summon Sacrifical Pit - Range"] = {
449057,
},
["Summon Sacrifical Pit - Melee"] = {
449058,
},
["Summon Sacrificial Pit - Personal Boss"] = {
449060,
},
["[DNT] Cosmetic - Thick Chains - Left Hand"] = {
449063,
},
["[DNT] Cosmetic - Thick Chains - Right Hand"] = {
449067,
},
["Llamar zángano"] = {
449074,
449077,
458273,
458274,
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
["¡Dispara la balista!"] = {
449087,
449105,
},
["Pericia aguda"] = {
449091,
},
["Empujar sin moverse"] = {
449101,
},
["Arsenal: Espadas marenatas Quel'Serrar"] = {
449103,
},
["Arsenal: Espadas fuegonatas Quel'Serrar"] = {
449104,
},
["Barril de cerveza delicado"] = {
449106,
},
["Florecimiento artesanal"] = {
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
["Consternado"] = {
449125,
449204,
},
["Sable de guerra Kor'kron"] = {
449126,
},
["Quiebre del barril"] = {
449127,
},
["Sable de guerra Roca Negra"] = {
449132,
},
["[DNT] Nerubian - Carry Empty Extractor Bulb"] = {
449134,
},
["Azote despiadado"] = {
449135,
449136,
449139,
},
["Lobo de guerra centinela"] = {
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
["Recolección de pertenencias terráneas"] = {
449150,
},
["[DNT] Despawn Candlefly Mount"] = {
449151,
},
["Protocolo de ejecución"] = {
449155,
449157,
},
["Explosión de cargador"] = {
449156,
},
["Interpretar"] = {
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
["Gracia de la Máquina"] = {
449163,
},
["Recompensas quintuplicadas"] = {
449164,
},
["Desafío mítico"] = {
449166,
},
["Establecer nivel de piedra angular: 2"] = {
449168,
1289311,
},
["En clase"] = {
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
["Worgli, el Temeroso"] = {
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
["Forja interna"] = {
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
["Esporas de fragancia dulce"] = {
449192,
},
["Forma fluida"] = {
449193,
},
["Summon Isles of Dorn - Personal Boss"] = {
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
["Maestría en transmutación de Khaz Algar"] = {
449238,
449949,
449950,
},
["Dagran - To Shadowvein - Quest Accept"] = {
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
["Florecimiento tóxico"] = {
449245,
},
["[DNT]Spiderling Ping Spell"] = {
449247,
},
["Toxina rompementes"] = {
449250,
},
["Arathi Captive Name Override [DNT]"] = {
449253,
},
["Recuperación entrópica"] = {
449254,
},
["Llamado de la Alianza"] = {
449256,
},
["Trompeta de recluta"] = {
449257,
},
["Viejo topo Rufus"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["Lito"] = {
449264,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Rinolodo carmesí"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Capa de veneno"] = {
449273,
1307808,
1307809,
1307811,
},
["Fire Wall Visual [DNT]"] = {
449274,
},
["Potenciamiento naciente"] = {
449275,
},
["Lulú"] = {
449280,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Sigilo de Rasganorte desgastado"] = {
449284,
},
["Escupitajo digestivo"] = {
449285,
456910,
471176,
1217441,
1217446,
1217526,
1236643,
1239793,
},
["Pequeño Manny"] = {
449286,
},
["Cascada de maná"] = {
449293,
449314,
449322,
},
["Transporte de suministros: Tierra rak-ush nitrogenada"] = {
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
["Un simple contratiempo"] = {
449330,
449336,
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
["Gracia de la Máquina - Daño de impacto"] = {
449348,
},
["Ejecución de Furia del Sol"] = {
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
["¡Despejen la cubierta!"] = {
449365,
449368,
},
["Perforador de piel rosada"] = {
449369,
},
["¡Sangre y trueno!"] = {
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
["¡Lancen las redes!"] = {
449385,
449387,
449388,
},
["Materialización de cerveza sinérgica"] = {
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
["No están preparados"] = {
449396,
},
["[DNT] Stormriders Despawn"] = {
449401,
},
["[DNT] Stormriders Fade"] = {
449402,
},
["Merodeador de mascotas"] = {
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
["Llamado de la Horda"] = {
449407,
},
["[DNT] Spy Trail"] = {
449408,
},
["Talismán de la bestia de las profundidades"] = {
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
["Carnerolito de pizarra"] = {
449415,
},
["Carnerolito de cueroébano"] = {
449416,
},
["Carnerolito de esquisto"] = {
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
},
["Teletransporte al Monasterio Escarlata"] = {
449428,
},
["[DNT] Player Mounts Shraubendre - 10"] = {
449442,
},
["Aluvión de magma"] = {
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
["Robacorazones"] = {
449452,
449453,
449459,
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
["Corazón partido"] = {
449469,
449476,
},
["Olfateador asustadizo"] = {
449472,
},
["Olisqueador"] = {
449473,
1287178,
1295428,
},
["Chispa de magma"] = {
449474,
},
["Snif"] = {
449475,
},
["Guacamole"] = {
449477,
},
["Me quieren..."] = {
449480,
},
["No me quieren..."] = {
449481,
},
["[DNT] Boss Room Area Aura"] = {
449482,
},
["Charco de chispa de magma"] = {
449483,
},
["(DNT) Kill Credit: Nerubian Flyer Taken (MA)"] = {
449491,
},
["Transporte de suministros: Galletas de alimañas asesinas"] = {
449493,
},
["Transporte de suministros: Mapas de investigación sin censura"] = {
449500,
},
["Racimo de místico fungálido"] = {
449504,
449753,
449856,
},
["[DNT] Summon Adventurer"] = {
449506,
},
["[DNT] Image"] = {
449507,
},
["Servicio de devolución de Nostwin"] = {
449508,
449510,
1225968,
1225969,
},
["Brasaguijón de los Bosques Cinéreos"] = {
449511,
},
["[DNT] Remove Mirror"] = {
449512,
},
["Brasaguijón cenizamiel"] = {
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
["[DNT]Ping Nearby Worms"] = {
449539,
},
["Anzuelo sangriento de cazador de las profundidades"] = {
449541,
449877,
449885,
449886,
},
["[DNT] Player Detection Aura"] = {
449544,
},
["Arremetida venenosa"] = {
449545,
449546,
},
["Transporte de suministros: Pincho kobismal salado"] = {
449547,
},
["Cría de zarpa lanuda"] = {
449550,
},
["[DNT] Cosmetic Bottle Throw"] = {
449557,
1227674,
},
["Futuro en llamas"] = {
449558,
},
["Quemadura meteórica"] = {
449561,
449566,
},
["Dardo nerubiano venenoso"] = {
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
["Hierbas ominosas"] = {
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
["Transporte de suministros: Leños de larva"] = {
449576,
},
["Conjunto: Cuelgacapas de Aspirante insepulto"] = {
449577,
449755,
449773,
},
["Talentos de héroe"] = {
449579,
},
["Transporte de suministros: Beliseda de contrabando"] = {
449580,
},
["Incubación imprudente"] = {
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
["Transporte de suministros: Material de chantaje difamatorio"] = {
449583,
},
["Corte hondo"] = {
449584,
449585,
},
["Conjunto: Cuelgacapas de Gladiador insepulto"] = {
449588,
},
["Transporte de suministros: Polvo nutricional de octobayas"] = {
449589,
},
["Llevando suministros: Anexos de caparazón modulares"] = {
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
["Destripar y descuartizar"] = {
449604,
},
["Transporte de suministros: Generadores poliédricos de oportunidades"] = {
449605,
},
["Transporte de suministros: \"Partes de alfarería\" (INFLAMABLE)"] = {
449607,
},
["Transporte de suministros: Registros de taberna con notas"] = {
449608,
},
["Transporte de suministros: Ganado de babosas de sangre"] = {
449611,
},
["Transporte de suministros: Riendas de brutosaurio"] = {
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
["Enseñanzas necrólitas"] = {
449620,
450563,
},
["Combinación de recuerdos"] = {
449621,
449623,
449628,
},
["Conocimiento de hablatelarañas"] = {
449622,
},
["Anatema de alma"] = {
449624,
450538,
},
["Dragonizo volador del emperador astral"] = {
449626,
},
["Lecciones de debilitamiento"] = {
449627,
},
["Fervor demoníaco"] = {
449629,
},
["Estímulo malvado"] = {
449631,
449826,
},
["Volición de Sataiel"] = {
449637,
},
["Infusión de recuerdos"] = {
449639,
},
["Swarm Area Trigger Visual [DNT]"] = {
449641,
},
["Bomba de fuego de asedio"] = {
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
["Estallido de Vacío"] = {
449664,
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
["Maza fundida"] = {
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
["Golpe de hoja doble"] = {
449690,
449797,
449798,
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
["Ola siniestra devastadora"] = {
449696,
449774,
},
["Hojas imbuidas"] = {
449697,
},
["Herida de hoja venenosa"] = {
449698,
},
["Amigos en lugares oscuros"] = {
449703,
},
["Herida de hoja del Vacío"] = {
449705,
449732,
},
["Servidumbre eterna"] = {
449707,
},
["Faro de enjambre"] = {
449711,
449713,
449716,
},
["Telarañas del captor"] = {
449712,
},
["Larva hambrienta"] = {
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
["Destello fuegolumbra"] = {
449726,
},
["Destruir crisálida"] = {
449730,
449745,
449746,
449748,
449749,
},
["Punzadas de hambre"] = {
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
["Limpieza de cañerías"] = {
449761,
},
["Comer pasto"] = {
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
["Entrenamiento de lombrices"] = {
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
["Caparapincho ojos de rubí"] = {
449807,
},
["Caparazón bélico rak-ush"] = {
449808,
},
["Caparapincho verde"] = {
449809,
},
["Caparapincho tostado"] = {
449810,
},
["Plegaria a la llama"] = {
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
1305655,
1305716,
},
["[DNT] Shadow Power Suit Death"] = {
449819,
},
["Poderío descomunal"] = {
449821,
},
["Golpe sobrecalentado"] = {
449828,
},
["Torrente hirviente"] = {
449834,
449835,
},
["[DNT] Volatile Fuel Barrel Smoke"] = {
449841,
},
["Chat"] = {
449846,
449870,
449872,
449972,
},
["Impaling Spike Visual"] = {
449850,
},
["Runaseña de taberna clandestina"] = {
449854,
},
["Event if both objectives completed"] = {
449855,
},
["Launch WQ + Renown"] = {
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
["Relámpagos cargados de jade"] = {
449878,
},
["Corazón vacío"] = {
449880,
449887,
},
["Instinto depredador"] = {
449895,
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
["Horizonte sombrío"] = {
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
["Vendaval de las sombras"] = {
449939,
449983,
449985,
450001,
450006,
450021,
450022,
450645,
461513,
462996,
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
["Realineación divergencia en convergencia de nexo"] = {
449947,
},
["(DNT) Arcane Puzzle Solved"] = {
449951,
},
["Emisión de forja de maná errante"] = {
449952,
462341,
},
["Cristal arcano"] = {
449953,
},
["Enlace de energía etéreo"] = {
449954,
},
["Discussion - Available to Talk (DNT)"] = {
449955,
},
["Set Partner Var (DNT)"] = {
449956,
},
["Corte fresco"] = {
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
["Energizar a Anub'arash"] = {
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
["Reset Splinter Tracker Aura"] = {
449989,
},
["[DNT]Raid Boss Conversation"] = {
449991,
},
["Semblante corrupto"] = {
449992,
},
["Ráfaga punzante"] = {
449993,
},
["Explosión sinfónica"] = {
450003,
},
["Chispa del Magi"] = {
450004,
453898,
453911,
453912,
453925,
454016,
},
["Energizar a la hilamadejas Takazj"] = {
450008,
},
["Summon Madenning Deep - Ranged"] = {
450016,
},
["Summon Madenning Deep - Melee"] = {
450017,
},
["Summon Madenning Deep - Caster"] = {
450018,
},
["Summon Madenning Deep - Personal Boss"] = {
450019,
},
["Normalización colector de energón de transportador"] = {
450025,
},
["Salto arácnido"] = {
450039,
450045,
450061,
},
["Triperío"] = {
450055,
},
["Iniciar Exploración: Isla de Dorn"] = {
450056,
},
["[DNT] Clear Webs"] = {
450057,
464579,
},
["Iniciar Exploración: Minas Resonantes"] = {
450058,
},
["Iniciar Exploración: Cristalia"] = {
450059,
},
["Iniciar Exploración: Azj-kahet"] = {
450060,
},
["Iniciar Teatro"] = {
450062,
},
["Iniciar Olfateo"] = {
450063,
},
["Lanzar Propagación de la luz"] = {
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
["Prisión de telaraña"] = {
450075,
450076,
450808,
},
["Agarre de la profundidad"] = {
450082,
450087,
},
["Maldición de entropía"] = {
450095,
},
["Angustia manifiesta"] = {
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
["Golpe de las sombras de Nx"] = {
450119,
},
["[DNT] Summon Loader"] = {
450120,
},
["Agresión de tempestad"] = {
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
["Baba resbaladiza"] = {
450130,
},
["Aluvión frígido"] = {
450134,
450135,
450136,
},
["Protocolos de inercia"] = {
450139,
},
["Tajo helado de Vx"] = {
450151,
450158,
450340,
},
["Arremetida de ciénaga"] = {
450153,
450177,
450178,
},
["Reflejos impetuosos"] = {
450154,
450156,
},
["[DNT] Blocking Aura"] = {
450160,
},
["Clear ZZ-01-47 Name Override on Abandon"] = {
450164,
},
["[DNT]Generic Power Bar Color - Rage"] = {
450167,
450168,
},
["Resonancia del alma del mundo"] = {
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
["Alineación mayor"] = {
450184,
},
["Municiones abisales"] = {
450206,
454004,
},
["Amplificación estelar"] = {
450212,
450214,
},
["Aleación de núcleo"] = {
450216,
},
["Aleación cargada"] = {
450217,
},
["Aleación santificada"] = {
450218,
},
["Aleación de garraférrea"] = {
450219,
},
["Escarpes de aleación presurizada"] = {
450220,
},
["Coraza de aleación presurizada"] = {
450221,
},
["Gran cinturón de aleación presurizada"] = {
450222,
},
["Defensor de aleación presurizada"] = {
450223,
},
["Yelmo de aleación presurizada"] = {
450224,
},
["Quijotes de aleación presurizada"] = {
450225,
},
["Avambrazos de aleación presurizada"] = {
450226,
},
["Espaldares de aleación presurizada"] = {
450227,
},
["Guanteletes de aleación presurizada"] = {
450228,
},
["Apuñalador de aleación presurizada"] = {
450229,
},
["Daga de aleación presurizada"] = {
450230,
},
["Tizona de aleación presurizada"] = {
450231,
},
["Guja de guerra de aleación presurizada"] = {
450232,
},
["Maza de aleación presurizada"] = {
450233,
},
["Gran hacha de aleación presurizada"] = {
450234,
},
["Espada maléfica cargada"] = {
450235,
},
["Hacha de runas cargada"] = {
450236,
},
["Aplastacaras cargado"] = {
450237,
},
["Mandoble cargado"] = {
450238,
},
["Alabarda cargada"] = {
450239,
},
["Triturador cargado"] = {
450240,
},
["Invocador cargado"] = {
450241,
},
["Rebanador cargado"] = {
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
["Estilete de succión"] = {
450250,
453573,
458624,
458630,
},
["Estilete de garraférrea"] = {
450251,
},
["Puntilla de garraférrea"] = {
450252,
},
["Espada de garraférrea"] = {
450253,
},
["Nudillos de garraférrea"] = {
450254,
},
["Gran maza de garraférrea"] = {
450255,
},
["Hacha de garraférrea"] = {
450256,
},
["Gran hacha de garraférrea"] = {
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
["Hoz experta"] = {
450267,
},
["Piqueta experta"] = {
450268,
},
["Cuchillo para desollar experto"] = {
450269,
},
["Conjunto de agujas experto"] = {
450270,
},
["Cuchillo de peletero experto"] = {
450271,
},
["Conjunto de herramientas de peletero experto"] = {
450272,
},
["Martillo de herrero experto"] = {
450273,
},
["Caja de herramientas de herrero experto"] = {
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
["Conjunto de agujas de artesano"] = {
450278,
},
["Cuchillo de artesano peletero"] = {
450279,
},
["Juego de herramientas de artesano peletero"] = {
450280,
},
["Martillo de artesano herrero"] = {
450281,
},
["Caja de herramientas de artesano herrero"] = {
450282,
},
["Martillo del maestro terráneo"] = {
450283,
},
["Marco forjado"] = {
450284,
},
["Piedra de afilar de garraférrea"] = {
450285,
},
["Filopiedra de garraférrea"] = {
450286,
},
["Contrapeso de garraférrea"] = {
450287,
},
["Marco ajustable"] = {
450288,
},
["Marco templado"] = {
450289,
},
["Martillo reparador forjado en el Núcleo"] = {
450291,
455531,
},
["Llave maestra forjada en el Núcleo"] = {
450292,
455532,
},
["Corvento"] = {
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
["Ciudad de los Hilos"] = {
450301,
450309,
450320,
},
["Hidromielería Cinérea"] = {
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
["Jefe de mundo + Raros"] = {
450326,
},
["Banda normal"] = {
450328,
},
["Banda heroica"] = {
450329,
},
["Frialdad de la muerte"] = {
450331,
454371,
454379,
},
["Inercia abrumadora"] = {
450334,
450335,
450342,
},
["Tejido real"] = {
450337,
450341,
},
["Arrojavelas"] = {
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
["Arrinconar"] = {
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
["Filo despiadado"] = {
450400,
},
["+20 pesca en Khaz Algar"] = {
450401,
},
["Anélido susurrante"] = {
450402,
},
["Teletransporte a un lugar seguro"] = {
450411,
1287043,
1287044,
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
["Goteos viscosos"] = {
450424,
450425,
450439,
},
["Dominio del chi"] = {
450426,
},
["Instintos marciales"] = {
450427,
},
["Colisión de conductor de velas"] = {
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
["Caparazón regenerador"] = {
450449,
},
["Carrera salvaje"] = {
450450,
},
["Machaque de zarpa"] = {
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
["Suéter abrigado del Festival de Invierno"] = {
450467,
450525,
450649,
},
["Equipo de autitos chocones"] = {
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
["Acelerar conjunto de trenes"] = {
450471,
},
["Arsenal: Garrote de flor infernal"] = {
450472,
},
["Arsenal: Martillo de flor infernal"] = {
450474,
},
["Arsenal: Cuchillo de flor infernal"] = {
450475,
},
["Arsenal: Varita de flor infernal"] = {
450476,
},
["Arsenal: Arma de asta de flor infernal"] = {
450477,
},
["Arsenal: Escudo de flor infernal"] = {
450478,
},
["Arsenal: Bastón de flor infernal"] = {
450479,
},
["Salto del Vacío"] = {
450480,
450483,
450497,
450958,
461040,
1246916,
},
["Arsenal: Arco de flor infernal"] = {
450481,
},
["Arsenal: Guja de guerra de flor infernal"] = {
450482,
},
["Arsenal: Espada de flor infernal"] = {
450484,
},
["Arsenal: Espada magna de flor infernal"] = {
450485,
},
["Arsenal: Hacha de flor infernal"] = {
450486,
},
["Arsenal: Rama de flor infernal"] = {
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
["Pies livianos"] = {
450503,
},
["Aspecto de la armonía"] = {
450508,
450521,
450526,
450531,
450567,
450711,
450763,
450769,
},
["Torbellino de furia"] = {
450513,
450515,
},
["Extensión del viento"] = {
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
["Agilidad de salto"] = {
450520,
},
["Coalescencia"] = {
450529,
452058,
452168,
469101,
1257987,
1277686,
1292919,
1292922,
},
["Desfiguración de la realidad"] = {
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
["Égida atrapado por la red"] = {
450546,
},
["On Quest Accept - Freywold - on accept -  Q2"] = {
450547,
},
["Caminata jade"] = {
450552,
450553,
},
["Armonía de los cielos"] = {
450558,
},
["Explosión de Llamín"] = {
450565,
452712,
452713,
},
["Invocar horror de telarañas"] = {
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
["Horror de telarañas"] = {
450573,
450575,
450578,
450592,
465878,
},
["Esencia del espíritu"] = {
450595,
450596,
},
["Eyección de desechos"] = {
450605,
},
["Pelota de Cano"] = {
450611,
452707,
452708,
},
["Golpes en aluvión"] = {
450615,
470670,
1309590,
1309591,
1309605,
1309621,
1309625,
},
["Cohete Jarro Malo"] = {
450621,
452718,
452719,
},
["Técnica veloz"] = {
450622,
450627,
},
["Obra completada"] = {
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
["Runas de ruptura"] = {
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
["Usando cubo de menas"] = {
450683,
},
["Transportando minerales"] = {
450692,
},
["Attack Duel [DNT]"] = {
450694,
},
["KCtP: Citizen Interviewed Tally [DNT]"] = {
450695,
},
["\"Los 50 versos de la resiliencia\""] = {
450696,
},
["\"Los 50 versos de la radiancia\""] = {
450699,
},
["Resiliencia interior"] = {
450706,
},
["Furia concentrada"] = {
450707,
},
["Mecha encendida"] = {
450716,
453207,
465559,
1218010,
},
["Resguardo de devoción"] = {
450719,
},
["Ira de devoción"] = {
450721,
},
["Que estallen por los aires"] = {
450726,
458302,
},
["Efusión de relámpagos"] = {
450729,
},
["Pedrusco ígneo"] = {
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
["[DNT] Kill Credit: Readying"] = {
450765,
},
["Descarga de miel"] = {
450766,
},
["Galleta de superviviente"] = {
450770,
},
["Explorando"] = {
450772,
450839,
450841,
},
["Agua purificada de superviviente"] = {
450774,
},
["Sistema de abismo - Tesoro robado"] = {
450776,
},
["[DNT] Haimaz Dismount Ladder"] = {
450778,
},
["Expulsión giratoria"] = {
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
["Salva de venenocinéreo"] = {
450786,
},
["[DNT] Ore stack cast visuals"] = {
450787,
},
["Descarga entrópica"] = {
450790,
450792,
450795,
1254928,
},
["Poción de sanación de superviviente"] = {
450794,
},
["Poción de maná de superviviente"] = {
450802,
},
["Llama rápida"] = {
450807,
},
["Rifle de cohetes comprimidos"] = {
450809,
450815,
450816,
450829,
},
["Pluma cinérea"] = {
450813,
},
["Mina de estocada"] = {
450817,
},
["Baño de luz de vela"] = {
450823,
},
["Emanasombras explorador del Visir"] = {
450825,
},
["Ira del fuego"] = {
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
["Emanasombras explorador del General"] = {
450837,
},
["Velotormenta succionante"] = {
450843,
},
["Emanasombras explorador de la Tejedora"] = {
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
["Espinas infinitas"] = {
450872,
450873,
450886,
450887,
450898,
},
["Sello del Priorato"] = {
450877,
},
["A través de las sombras"] = {
450878,
450879,
},
["See Chest (DNT)"] = {
450880,
},
["Fortalecido por la Luz"] = {
450882,
},
["Lanzamiento de ceniguijón"] = {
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
["Echar queso"] = {
450891,
},
["Jarabe infinito"] = {
450892,
},
["Throw Cheese Vehicle"] = {
450893,
},
["Cerosa"] = {
450895,
},
["[DNT] Conversation Auras"] = {
450896,
},
["Llamar a la colmena"] = {
450899,
},
["Agarre de algas"] = {
450906,
},
["Tornado de arena"] = {
450907,
},
["[DNT] Flap Upward Hint"] = {
450911,
},
["Camino del resurgimiento"] = {
450912,
451084,
},
["Caparazón infundido en sangre"] = {
450914,
},
["Aroma fresco"] = {
450918,
1217574,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - OmniCast and Cower (Hufton)"] = {
450919,
},
["Luz en ráfagas"] = {
450923,
450926,
450928,
},
["Agarre de la montaña"] = {
450924,
450929,
451696,
},
["Linaje emergente"] = {
450927,
},
["Spore Proc (DNT)"] = {
450932,
},
["Maldición del mártir"] = {
450933,
},
["Tañido de persecución"] = {
450939,
},
["Carga de cenizas"] = {
450941,
450946,
450948,
450955,
},
["Establecer habilidades de todas las profesiones en 100"] = {
450951,
1260024,
},
["Suelo chamuscado"] = {
450957,
},
["Lo mejor de Janky"] = {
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
["Velocista de autitos chocones"] = {
450968,
450971,
450975,
450977,
451012,
},
["Smash Crate [DNT]"] = {
450972,
},
["Vela de expectochispas"] = {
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
["Alto impacto"] = {
450982,
451037,
451039,
},
["Proteger y servir"] = {
450984,
},
["Liderar la vanguardia"] = {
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
["Uno contra muchos"] = {
450988,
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
["Vigilancia alerta"] = {
450993,
451233,
},
["Sabiduría del muro"] = {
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
["Chispa de augurios fracturada"] = {
450997,
},
["Rayo quebrantavoluntades"] = {
450998,
451001,
451004,
451005,
451010,
},
["Blazing Oil Summon [DNT]"] = {
450999,
},
["Cocina con los Golpacero"] = {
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
["Influencia del orador opresivo"] = {
451011,
},
["Claridad de propósito"] = {
451017,
451181,
},
["Carga de aluvión"] = {
451021,
1237196,
1262605,
},
["[DNT] Kill Credit  - To Bridge Earth and Sky"] = {
451022,
},
["Fuerza arrolladora"] = {
451024,
452225,
452333,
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
["Ira progresiva"] = {
451033,
},
["Mantra de pureza"] = {
451036,
451253,
451452,
},
["Alma arcana"] = {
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
["Descarga de baba de miel"] = {
451044,
},
["[DNT] Ore Timer Visual"] = {
451045,
},
["El regalo de la generosidad"] = {
451046,
451051,
451054,
451056,
},
["Drenaje de salud"] = {
451047,
465568,
},
["[DNT] Dropped Ore Picked Up"] = {
451048,
},
["Throw Water Vehicle"] = {
451053,
},
["Is Moving (DNT)"] = {
451059,
},
["Moving Check (DNT)"] = {
451062,
},
["Amigos de miel"] = {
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
["Banda de BB"] = {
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
["Derritiéndose"] = {
451095,
},
["Caparazón de seda"] = {
451097,
},
["Nova pegajosa"] = {
451098,
},
["Hilos entrelazados"] = {
451099,
451100,
},
["Crisálida explosiva"] = {
451104,
451107,
},
["Ira del táctico"] = {
451112,
},
["Sombra condensada"] = {
451114,
471662,
},
["Ojos de Immol'thar"] = {
451127,
},
["Desechar a los débiles"] = {
451130,
451131,
451702,
},
["Sobrecarga de mantenimiento"] = {
451169,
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
["Golpe de 39,5 toneladas"] = {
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
["Invocar fuego 1"] = {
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
["Sin fuego"] = {
451197,
},
["[DNT] Heavy Stumble Periodic"] = {
451198,
},
["Informe de maestro espía"] = {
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
["Llamas de las sombras envolventes"] = {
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
["Ánima del Vacío"] = {
451234,
451235,
455316,
1279165,
1279281,
},
["Delves - Check Object (DNT)"] = {
451236,
},
["Cosmetic - Holding Light Orb [DNT]"] = {
451237,
},
["Tajo de llama de las sombras"] = {
451241,
},
["Invocar fuego"] = {
451245,
},
["Crecimiento sombrío"] = {
451248,
},
["Pandemonio de regalos"] = {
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
["Golpes de aluvión"] = {
451250,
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
["Efectos de fuego rápido"] = {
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
["Impulso momentáneo"] = {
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
["Order of Night Invisible [DNT]"] = {
451307,
},
["Ojo de la reina"] = {
451309,
},
["Kicked [DNT]"] = {
451316,
},
["Motor fundido"] = {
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
["Te teletransporta 5 metros detrás del objetivo"] = {
451323,
},
["Kick [DNT]"] = {
451325,
},
["Generic Timer [DNT]"] = {
451326,
},
["Excursión al Vacío"] = {
451332,
451333,
451335,
451510,
},
["Esfuerzo cansado"] = {
451334,
},
["Convertir sombrero con tentáculos"] = {
451336,
},
["Convertir gorro de pez supremo"] = {
451337,
},
["Convertir sombrero de beber de Nat"] = {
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
["Convertir sombrero para pescar deteriorado por el clima"] = {
451342,
},
["Convertir sombrero de Nat"] = {
451343,
},
["Convertir gorro de pesca de la Luna Negra"] = {
451344,
},
["Convertir apisonadoras de Art el Pescador"] = {
451345,
},
["Convertir botas de pesca de Art el Pescador"] = {
451346,
},
["Convertir botines de Art el Pescador"] = {
451347,
},
["Convertir sandalias de Art el Pescador"] = {
451348,
},
["Waterworks Restored Conversation"] = {
451363,
},
["Toxina diluida"] = {
451366,
451720,
451727,
453615,
},
["Consuelo de las velas"] = {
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
["Táctica imprudente"] = {
451379,
},
["[DNT] Big Stumble"] = {
451388,
},
["[DNT] Lose Stability (minor)"] = {
451390,
},
["Perforador de mentes"] = {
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
["Tromba de telaraña"] = {
451423,
451426,
451427,
451428,
451429,
},
["Completar trabajo"] = {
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
["¡Murgle-remolino!"] = {
451461,
451464,
},
["Elementos ordenados"] = {
451462,
451463,
451754,
},
["Pasivo de defensa general - Tela"] = {
451472,
456228,
},
["Restauración viscosa"] = {
451473,
},
["¡Purgle-purga!"] = {
451474,
451475,
},
["Beetle Breach [DNT]"] = {
451482,
451537,
},
["Ruptura de túnel"] = {
451483,
},
["Intensidad de púgil"] = {
451485,
},
["Cuchilla del cielo sureki"] = {
451486,
},
["Cuchilla del cielo reentrenada"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Cuchilla del cielo ascendiente"] = {
451491,
},
["Impulso valeroso"] = {
451495,
},
["Embate nulo"] = {
451496,
451532,
451533,
451543,
},
["Emergiendo..."] = {
451497,
},
["¡Burgle-robo!"] = {
451501,
},
["Golpes secuenciados"] = {
451515,
},
["[DNT] REMOVE Carrying Ore"] = {
451518,
},
["[DNT] Leper Gnome Setup"] = {
451520,
},
["Giro arremolinado"] = {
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
["Invocar esquistocornio pezuñapresta esquivo"] = {
451541,
},
["Invocar cavacuevas esquivo"] = {
451542,
},
["Vigía de centinela"] = {
451546,
451564,
},
["Invocar perforador kaheti esquivo"] = {
451547,
},
["Invocar tempescórvido esquivo"] = {
451548,
},
["Invocar arácnido kaheti esquivo"] = {
451549,
},
["Invocar cenizabeja abrasadora esquiva"] = {
451550,
},
["Invocar infrarreptador kaheti esquivo"] = {
451551,
},
["Invocar esquistocornio esquivo"] = {
451552,
},
["Invocar lobo sondeatormentas esquivo"] = {
451553,
},
["Invocar krolusko esquivo"] = {
451554,
},
["Invocar lobo de tormenta esquivo"] = {
451555,
},
["Invocar rondador esquivo"] = {
451556,
},
["Invocar perforapiedras kaheti esquivo"] = {
451557,
},
["Invocar corventoso esquivo"] = {
451558,
},
["Invocar cavapozos garracero esquivo"] = {
451559,
},
["Invocar krolusko dentefaca esquivo"] = {
451560,
},
["Invocar lobo de la vorágine esquivo"] = {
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
["Resistencia a la refracción"] = {
451568,
},
["Abrazo a las sombras"] = {
451569,
451571,
},
["Velotormenta protector"] = {
451570,
},
["Jade singularmente enfocado"] = {
451573,
},
["Herida en combate"] = {
451575,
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
["Manantial de luz"] = {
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
["Pasos fluidos"] = {
451608,
},
["Objetivo de bomba de telaraña"] = {
451611,
},
["Llama crepuscular"] = {
451612,
451613,
451617,
},
["Brasa del crepúsculo"] = {
451614,
451615,
451616,
},
["[DNT] Ausgazur Covered in Wax"] = {
451697,
},
["Energizar E.D.N.A."] = {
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
["Invocar lobo de la vorágine pielférrea esquivo"] = {
451733,
},
["Membrana pegajosa"] = {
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
["Tabardo de terráneo"] = {
451744,
451745,
451746,
451747,
451749,
},
["Ping Pet Feeder [DNT]"] = {
451756,
},
["Creacombustiones"] = {
451757,
},
["Ingenio explosivo"] = {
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
["Ritual tenue"] = {
451783,
451784,
451785,
451788,
451789,
},
["[DNT]Braunpyke Res Cosmetic"] = {
451787,
},
["Convertir sombrero de tela salvaje"] = {
451797,
},
["Convertir sombrero de tela salvaje maestro"] = {
451798,
},
["Conductos abisales"] = {
451802,
},
["Verde arsénico"] = {
451804,
451813,
},
["Explosión de Hinchazón"] = {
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
["Aplicar refuerzo para armadura de lazotormenta"] = {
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
["Aplicar refuerzo para armadura del defensor"] = {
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
["Devorar materia"] = {
451840,
451847,
},
["Cohetes de techo"] = {
451842,
451852,
},
["Misión Barranco de Infrabundancia"] = {
451844,
},
["Prontitud aberrante"] = {
451845,
},
["Llave de abismo rara de la Asamblea de las Minas comprada"] = {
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
["Guía de cangrejos"] = {
451876,
},
["Relámpago azul"] = {
451877,
451885,
},
["[DNT] Wagon Event Active"] = {
451879,
},
["Construir robot"] = {
451883,
451890,
},
["Amarillo ocre"] = {
451889,
451891,
},
["Orbe de madeja lúgubre"] = {
451893,
451913,
451936,
452041,
452045,
},
["Potenciamiento aberrante"] = {
451895,
},
["[DNT]Grand Gluttony Energy"] = {
451899,
},
["Saeta chisposa"] = {
451900,
},
["Surekian Gavel (ground visual)"] = {
451907,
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
["Diario de pesca - Aprender - Bermejuela bismuto"] = {
451946,
},
["Diario de pesca - Aprender - Lucio dórnico"] = {
451947,
},
["Diario de pesca - Aprender - Lobina de río serena"] = {
451948,
},
["Diario de pesca - Aprender - Pez martillo de Arathor"] = {
451949,
},
["Diario de pesca - Aprender - Tiburón tugurio de Azj-Kahet"] = {
451950,
},
["Diario de pesca - Aprender - Trucha branquiáurica"] = {
451951,
},
["Diario de pesca - Aprender - Sardinilla mordedora"] = {
451952,
},
["Diario de pesca - Aprender - Pez costra blanquecino"] = {
451953,
},
["Diario de pesca - Aprender - Perca enana majestuosa"] = {
451954,
},
["Diario de pesca - Aprender - Buscapescadores atroz"] = {
451955,
},
["Diario de pesca - Aprender - Pez arcoíris especular"] = {
451956,
},
["Diario de pesca - Aprender - Miracielo susurrante"] = {
451957,
},
["Diario de pesca - Aprender - Mielga sanguina"] = {
451958,
451967,
},
["Diario de pesca - Aprender - Cuervo marino con púas"] = {
451959,
},
["Diario de pesca - Aprender - Pez señuelo de la reina"] = {
451960,
},
["Diario de pesca - Aprender - Pez demonio maldito"] = {
451961,
},
["Diario de pesca - Aprender - Kah, Rey de las profundidades"] = {
451962,
},
["Diario de pesca - Aprender - Registro"] = {
451969,
},
["Puño de lava"] = {
451971,
455136,
},
["Cancelar vísceras macizas"] = {
451973,
},
["Invocar monstruos kobismales"] = {
451979,
},
["Jarabe potente de Kreeg"] = {
451981,
},
["Devastador de práctica"] = {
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
["Hacha de forja"] = {
451996,
452017,
},
["Derrame viscoso"] = {
451997,
},
["[DNT] Ride River Raft"] = {
451998,
},
["Fragmento de luz"] = {
451999,
452001,
},
["[DNT] Summon River Raft"] = {
452000,
},
["¡Animar!"] = {
452002,
},
["Restablecer acertijo de tuberías"] = {
452006,
},
["Listón"] = {
452010,
},
["[DNT] Shadowy Effect"] = {
452011,
},
["Recientemente alentado"] = {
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
["Conjunto: Atavío de cobre terráneo"] = {
452029,
},
["Abalanzarse de tormenta"] = {
452031,
452033,
452035,
452044,
},
["[DNT]Large Egg Collision"] = {
452038,
452856,
},
["Cosechar entrañas"] = {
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
["Decapitador sureki"] = {
452084,
452085,
452090,
452167,
},
["[DNT]Twilight Drake RP"] = {
452087,
},
["Zeta-Zeta reactiva la central eléctrica"] = {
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
["Marcador de cronoviaje de Classic"] = {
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
["Recuerdo de mí mismo"] = {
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
["Seleccionar anguila de élite al azar"] = {
452122,
},
["[DNT] Trigger Conversation"] = {
452123,
},
["Seleccionar esqueleto de baba de élite al azar"] = {
452124,
},
["Seleccionar cangrejo de élite al azar"] = {
452125,
},
["[DNT]I'm Listening"] = {
452126,
},
["[DNT]Get outta here!"] = {
452129,
},
["Seleccionar makrura de élite al azar"] = {
452131,
},
["Seleccionar salamantra de élite al azar"] = {
452132,
},
["[DNT] Carrying Gear Aura"] = {
452138,
},
["Bota castigadora"] = {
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
["Golpe rápido riguroso"] = {
452151,
},
["¡Fue demasiado fácil!"] = {
452152,
},
["Escudo de luz de vela"] = {
452153,
},
["Horqueta enfurecida"] = {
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
["Réquiem fatal"] = {
452164,
},
["Chillido ensordecedor"] = {
452169,
452176,
472980,
},
["Canción de seda"] = {
452171,
},
["Leche infundida con miel y fuego"] = {
452172,
452182,
452202,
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
["Ingenio avezado"] = {
452183,
},
["Protocolo de expulsión"] = {
452186,
},
["Visión ley"] = {
452187,
},
["Bolsa de hongos enojados"] = {
452191,
452197,
452199,
452200,
},
["Absorbeley"] = {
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
["Vuelo selecto"] = {
452212,
452213,
},
["Escaneo anómalo"] = {
452214,
},
["[DNT] Player Can See Ausgazur's Gems - Aura"] = {
452216,
},
["[DNT] AFK Aura - Checking"] = {
452217,
},
["Truendo"] = {
452223,
},
["Cosmetic - Reading Book - All Races [DNT]"] = {
452224,
454034,
},
["Lanzarañas"] = {
452227,
},
["[DNT]Medium Egg Collision"] = {
452234,
452853,
},
["Chillido de buscapresa"] = {
452235,
},
["[DNT] Spawn Fog Ambusher"] = {
452236,
},
["Cuajo de sangre"] = {
452237,
452239,
452245,
452299,
452313,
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
["Enfoque JR"] = {
452249,
},
["Vial de sangre negra"] = {
452261,
452262,
452263,
},
["Criatura Comiendo/Talando"] = {
452264,
453001,
453004,
},
["Cancel all Auras [DNT]"] = {
452265,
},
["¿¿Nivel??"] = {
452267,
},
["[DNT]Personal Tabard Kill Credit Spell"] = {
452268,
},
["Rosa de la arboleda profunda"] = {
452269,
},
["Artistas polifacéticos"] = {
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
["Transferencia de intersticio"] = {
452286,
452292,
},
["Mechón del Señor"] = {
452288,
},
["Tierra esclavizada"] = {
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
["El legado de los terráneos"] = {
452304,
},
["Arte de la espada bendita"] = {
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
["Asistencia de montura"] = {
452324,
452327,
},
["[DNT] Flap"] = {
452329,
},
["Lluvia de saetas"] = {
452334,
},
["Descarga de trueno"] = {
452335,
},
["Mechón de los ascendidos"] = {
452337,
},
["[DNT] Kobyss Pause Animation"] = {
452338,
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
["Te observan..."] = {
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
["Mechón de la Reina"] = {
452360,
},
["Mechón hendido"] = {
452361,
452365,
452366,
452800,
452801,
},
["Invocar garfasalvaje"] = {
452362,
},
["[DNT] DEPRECATED"] = {
452364,
},
["Mechón del sabio"] = {
452367,
},
["Not Attacking Aura [DNT]"] = {
452373,
},
["Golpe rígido"] = {
452378,
},
["Hacha de defensor de tormentas"] = {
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
["Jinete del apocalipsis - Hechizo Disolver - Dentro - Escarcha"] = {
452387,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Special Egg"] = {
452388,
},
["Jinete del apocalipsis - Hechizo Disolver - Fuera - Escarcha"] = {
452390,
},
["Jinete del apocalipsis - Hechizo Disolver - Dentro - SANGRE"] = {
452391,
},
["Jinete del apocalipsis - Hechizo Disolver - Fuera - SANGRE"] = {
452393,
},
["Jinete del apocalipsis - Hechizo Disolver - Dentro - DESCOMPOSICIÓN"] = {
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
["Ola de debilitamiento"] = {
452403,
453263,
},
["Persecución de la ira"] = {
452404,
},
["Odio concentrado"] = {
452405,
},
["Dolor en llamas"] = {
452406,
453286,
},
["Desgarre de alma mejorado"] = {
452407,
},
["Transformación violenta"] = {
452409,
},
["Tormento duradero"] = {
452410,
453314,
},
["Furia sin ataduras"] = {
452411,
},
["Estudiante del sufrimiento"] = {
452412,
453236,
453239,
},
["Ascenso de monstruo"] = {
452414,
452550,
},
["Intensidad demoníaca"] = {
452415,
},
["Explosión de escorpiones"] = {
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
["Saeta estruendosa"] = {
452445,
},
["Alijos de orfaraña"] = {
452446,
},
["Tesoro: Alijos de orfaraña"] = {
452447,
},
["Invocación rápida"] = {
452450,
},
["Jinete del apocalipsis - Hechizo Disolver - Fuera - DESCOMPOSICIÓN"] = {
452453,
},
["Jinete del apocalipsis - Hechizo Disolver - Dentro - PROFANO"] = {
452455,
},
["Aplaudir"] = {
452458,
452461,
452471,
1266754,
},
["Plantar micrófono"] = {
452465,
452510,
},
["Jinete del apocalipsis - Hechizo Disolver - Fuera - PROFANO"] = {
452467,
},
["Restaurando la tierra"] = {
452468,
},
["Curando las quebraduras"] = {
452469,
},
["Canasta de flores dracónicas"] = {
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
["Iris de obsidiana"] = {
452483,
},
["Margarita tocada por el tiempo"] = {
452484,
},
["Desolación vil"] = {
452486,
},
["Fuego consumidor"] = {
452487,
456640,
},
["Sigilo de fatalidad"] = {
452490,
462030,
469991,
},
["Lucha entre las llamas"] = {
452494,
},
["Mirada abisal"] = {
452497,
},
["[DNT] Caught That Kills You"] = {
452500,
},
["Caught That Kills You"] = {
452501,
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
["Parcela de tejedor"] = {
452505,
},
["Cofre de guerra de general"] = {
452507,
},
["Recuerdos de héroe"] = {
452508,
},
["Recompensas y monumentos"] = {
452509,
},
["[DNT] Shalewing"] = {
452512,
},
["Cólera terránea"] = {
452514,
452518,
452890,
},
["[DNT] Greench Died"] = {
452517,
},
["Sagacidad de inventor"] = {
452519,
},
["Invocar coloso petronato"] = {
452520,
},
["Invocar agente de la reina"] = {
452521,
},
["Arca del Visir"] = {
452522,
},
["Intercambio diplomático"] = {
452523,
},
["Disrupción y excavación"] = {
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
["Mano del destino"] = {
452536,
},
["Moneda sinoatada (cruz)"] = {
452538,
452917,
},
["Moneda sinoatada"] = {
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
["Temporizador de banderas"] = {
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
["Arcadas de desechos"] = {
452567,
},
["Eligibility Aura [DNT]"] = {
452569,
1312040,
},
["Update Phase Shift Zone Aura"] = {
452571,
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
["Recogiendo taro"] = {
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
["Carrete de hilo eterno"] = {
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
["Cortar taro en cubos"] = {
452634,
},
["Picar hierbas"] = {
452635,
},
["Cortar acelga"] = {
452636,
},
["Preguntar: ¿Cueva?"] = {
452637,
},
["Preguntar: ¿Receta?"] = {
452638,
},
["Preguntar: ¿Verduras?"] = {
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
["[DNT] Boss Golem Cosmetic"] = {
452951,
},
["[DNT] \"Here's the Plan\" - Listen to Faerin - Gossip Controller Aura"] = {
452646,
},
["Invocar proyector portátil de posibilidades de profesión"] = {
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
["Antinieblamático"] = {
452657,
},
["¡Llamar a Klanker!"] = {
452658,
452659,
},
["Memoria aparece"] = {
452660,
452663,
},
["Montar a Klanker"] = {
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
["Combustión concentrada"] = {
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
["Banco de trabajo de artilugios"] = {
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
["Riesgo de incendio en la cocina"] = {
452697,
},
["[DNT] Volatile Barrel"] = {
452700,
},
["Cover Pulse (DNT)"] = {
452703,
452704,
},
["Brumina"] = {
452706,
},
["[DNT] Summon Guardian: Cave Chef"] = {
452709,
452710,
},
["Crujidos"] = {
452711,
},
["Arcane Phoenix - Dissolve Delay and Transport"] = {
452714,
},
["Cementerio de Dragones - Aura de escenario de cruzado enredado"] = {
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
["Muerte del cruzado enredado - Invocar cruzado liberado"] = {
452731,
},
["[DNT] Shortcut 01"] = {
452732,
},
["Muerte de cruzado enredado - Invocar Emboscador"] = {
452734,
},
["Apoyo de pasohierro"] = {
452735,
},
["[DNT] first taro pull ping"] = {
452744,
},
["Fake Bubble (DNT)"] = {
452747,
},
["Invocar tempescamas descomunal esquivo"] = {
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
["¡Manotazos!"] = {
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
["Invocar penumbraguijón esquivo"] = {
452773,
},
["Test Slot"] = {
452775,
452783,
},
["Invocar aguijonero alaterror esquivo"] = {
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
["Mechón de las estrellas"] = {
452804,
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
["Recuerdo de armas antiguas"] = {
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
["Amigarse con lince"] = {
452841,
},
["Entrega de folleto"] = {
452849,
1306980,
},
["[DNT]Small Egg Collision"] = {
452854,
452855,
},
["Agarrar rostro"] = {
452858,
452875,
452877,
},
["Corpse Catcher [DNT]"] = {
452861,
452864,
},
["Artilugios"] = {
452863,
},
["[DNT] Honey Barrel Spawn Conditional Visuals"] = {
452866,
},
["Eco de Rompemiedos"] = {
452867,
452872,
},
["Cámara S.E.L.F.I.E. revolucionada"] = {
452869,
},
["Taladro de entregas terráneo"] = {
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
["Inyector de salud buscacorazones {TEST}"] = {
452891,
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
["Inyector de salud buscacorazones {TEST2}"] = {
452900,
},
["Complete Objectives [DNT]"] = {
452901,
1303867,
},
["Artificio veloz"] = {
452902,
},
["[DNT]Bugs Be Upon Ye"] = {
452906,
},
["Fauces aplastantes"] = {
452910,
},
["Cariñoso"] = {
452911,
452931,
},
["Veneno de sangre pétrea"] = {
452912,
},
["Protección del farolero"] = {
452915,
452918,
},
["Moneda sinoatada (cara)"] = {
452923,
456479,
},
["[DNT] Cosmetic - Purple Web Beam"] = {
452925,
},
["Piedra de salud demoníaca"] = {
452930,
},
["Transformación skardyn"] = {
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
["Apoyo de trotaengranajes"] = {
452992,
},
["¡Llama a AR-QI-MDS!"] = {
452995,
},
["[DNT] Web Orb"] = {
452996,
},
["Familiar energizado"] = {
452997,
454020,
},
["Toque del magi mejorado"] = {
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
["Poción detonante explosiva"] = {
453039,
},
["Persecución conductiva"] = {
453041,
453042,
453048,
453052,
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
["Embate impregnado por el Vacío"] = {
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
["Salva pegajosa"] = {
453073,
},
["Tortuga de cloaca de Dalaran"] = {
453076,
},
["Knockback + 3 sec stun [DNT]"] = {
453078,
},
["Descarga de las sombras mejorada"] = {
453080,
},
["Expulsar mocos"] = {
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
["Abrazo del Invocador"] = {
453105,
},
["Roca dentada"] = {
453116,
453119,
453121,
},
["Ascuas carbonizantes"] = {
453122,
453338,
},
["[DNT] Puppetmaster Web Beam"] = {
453127,
},
["Kobyss Puzzle (DNT)"] = {
453128,
},
["Pegote cáustico"] = {
453131,
},
["Límite de las recompensas"] = {
453132,
},
["[DNT] Fury of N'Zoth"] = {
453133,
453186,
},
["[DNT] Q03 Draenei Conversation"] = {
453134,
},
["Carrete enrollado"] = {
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
["Noche desmoronada"] = {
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
["Tromba de venenocinéreo"] = {
453144,
453145,
},
["[DNT] Cogwalker Anim Replacement"] = {
453148,
},
["Envoltura de telaraña"] = {
453149,
453152,
},
["[DNT] Cogwalker Mount Anim Replacement"] = {
453150,
},
["[DNT] Cogwalker Anim Replacement Auras"] = {
453151,
},
["Anteojos en onda"] = {
453155,
},
["Armonización de Beledar"] = {
453156,
},
["Antorcha de espeleólogo de cueva"] = {
453163,
},
["Picadura necrótica"] = {
453164,
453174,
},
["Crueldad astuta"] = {
453172,
},
["Saltar punto de defensa"] = {
453178,
},
["Aportar cera"] = {
453180,
},
["[DNT]Smokey Soil"] = {
453181,
},
["Riscos trituradores"] = {
453187,
453188,
453190,
453192,
},
["Bola de fuego fúngica"] = {
453191,
},
["Cetro positivo"] = {
453193,
},
["Necro Warning (DNT)"] = {
453197,
},
["Temblor de expulsión"] = {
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
["Efluvio persistente"] = {
453211,
453377,
},
["Rayo obsidiana"] = {
453212,
453213,
453214,
453275,
453310,
},
["Mención de la Hermandad del Torio"] = {
453215,
},
["Mención de la tribu Zandalar"] = {
453217,
},
["Mención de los Rapiñadores"] = {
453218,
},
["Mención de la Liga de Arathor"] = {
453219,
},
["Mención de El Alba Argenta"] = {
453220,
},
["Mención del Bastión Fauces de Madera"] = {
453221,
},
["Mención de los Instructores de sableinvernales"] = {
453223,
},
["Mención de los Instructores de Ravasaurios"] = {
453225,
},
["Mención del clan Lobo Gélido"] = {
453226,
},
["Mención de la Guardia Pico Tormenta"] = {
453227,
},
["Mención de los Señores del Agua de Hydraxis"] = {
453228,
},
["Mención de la Escolta Grito de Guerra"] = {
453229,
},
["Mención de los Centinelas Ala de Plata"] = {
453230,
},
["Mención del Linaje de Nozdormu"] = {
453231,
},
["[DNT] Player Can Move Through Cave Door"] = {
453238,
},
["Renovación de raíces"] = {
453242,
453252,
},
["Coágulo explosivo"] = {
453247,
},
["Tortuga de batalla de ébano salvaje"] = {
453255,
},
["Ride [DNT]"] = {
453256,
459719,
},
["Mini Flamino"] = {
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
["Restablece el tiempo de reutilización de la alquimia."] = {
453274,
},
["Personal Phase Aura [DNT]"] = {
453276,
},
["Esporas de Trungal"] = {
453277,
},
["Cartera del mensajero de Arathor"] = {
453281,
},
["Capitán de los sureki"] = {
453287,
453288,
},
["[DNT] Wicklighter Stand anim change"] = {
453296,
},
["Iniciando protocolos de regreso"] = {
453299,
},
["Invocar trotaengranajes"] = {
453300,
453301,
},
["Trozo inmenso de zafiro"] = {
453304,
},
["Tied Up (DNT)"] = {
453308,
},
["El prisma pentáureo del profesor"] = {
453313,
},
["Eyectado de la ciudad"] = {
453316,
453351,
459043,
459044,
},
["Atrapado en una telaraña"] = {
453317,
453318,
453349,
453818,
459041,
},
["Nerubian Swarmer - Carry Scroll [DNT]"] = {
453322,
},
["Setas de azúcar"] = {
453324,
},
["Botín abandonado"] = {
453325,
},
["Teletransporte: Máquina del Despertar"] = {
453336,
460387,
},
["Teletransporte: Vestíbulo del Despertar"] = {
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
["Pizarra pulida de erosión"] = {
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
["Recuerdo de batalla frenética"] = {
453401,
453410,
453552,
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
["Arrancar hierbas..."] = {
453417,
},
["Holograma de Rosadín"] = {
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
["Padeciendo los efectos secundarios"] = {
453425,
453427,
},
["Racha media"] = {
453428,
},
["Moco volátil"] = {
453429,
453431,
},
["Combustión helada"] = {
453432,
},
["Nerubian Priest - Hold Scroll [DNT]"] = {
453434,
},
["Cubierto de lava"] = {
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
["Vanguardia justiciera"] = {
453451,
},
["Ventaja lateral"] = {
453457,
},
["Castigado recientemente"] = {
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
["Recuerdo de vida prolongada"] = {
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
["Teléfono de auto"] = {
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
["Olas de choque sureki"] = {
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
["Juguete de acorde radiante"] = {
453517,
},
["Taumaturgo umbrío"] = {
453518,
},
["[DNT] Scenario - Send Event - Mid Boss Kill Credit"] = {
453520,
},
["Desgarre flebotómico"] = {
453551,
},
["Tinte púrpura real"] = {
453558,
},
["Rojo carmín teñido"] = {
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
["Alarido escalofriante"] = {
453577,
},
["[DNT] Get POI Bunnies"] = {
453578,
},
["Raspar"] = {
453580,
},
["Guardia apocalíptico"] = {
453590,
1251979,
},
["Caminata de sangre"] = {
453595,
},
["[DNT] The Black Blood Power Bar Color"] = {
453596,
},
["¡Dibuja!"] = {
453597,
},
["Debilitamiento arcano"] = {
453598,
453599,
},
["Armonización con el éter"] = {
453600,
453601,
453602,
458388,
1242344,
1242345,
1242346,
1243307,
},
["Ping Victory (DNT)"] = {
453603,
},
["Delicias"] = {
453604,
},
["Protocolo de exterminio"] = {
453611,
453612,
},
["Vela para mascotas"] = {
453621,
},
["Monk Brewmaster 11.0 Class Set 2pc"] = {
453623,
},
["Monk Brewmaster 11.0 Class Set 4pc"] = {
453624,
},
["Monk Windwalker 11.0 Class Set 4pc"] = {
453625,
454505,
},
["Monk Windwalker 11.0 Class Set 2pc"] = {
453626,
},
["Monk Mistweaver 11.0 Class Set 4pc"] = {
453627,
},
["Monk Mistweaver 11.0 Class Set 2pc"] = {
453628,
},
["Death Knight Blood 11.0 Class Set 2pc"] = {
453629,
},
["Death Knight Blood 11.0 Class Set 4pc"] = {
453630,
},
["Death Knight Frost 11.0 Class Set 4pc"] = {
453631,
},
["Death Knight Unholy 11.0 Class Set 4pc"] = {
453632,
},
["Death Knight Unholy 11.0 Class Set 2pc"] = {
453633,
},
["Death Knight Frost 11.0 Class Set 2pc"] = {
453634,
},
["Warrior Arms 11.0 Class Set 2pc"] = {
453636,
},
["Warrior Arms 11.0 Class Set 4pc"] = {
453637,
},
["Warrior Fury 11.0 Class Set 4pc"] = {
453638,
},
["Warrior Fury 11.0 Class Set 2pc"] = {
453639,
},
["Warrior Protection 11.0 Class Set 2pc"] = {
453640,
},
["Warrior Protection 11.0 Class Set 4pc"] = {
453641,
},
["Warlock Affliction 11.0 Class Set 4pc"] = {
453642,
},
["Warlock Affliction 11.0 Class Set 2pc"] = {
453643,
},
["Warlock Demonology 11.0 Class Set 2pc"] = {
453644,
},
["Warlock Demonology 11.0 Class Set 4pc"] = {
453645,
},
["Warlock Destruction 11.0 Class Set 4pc"] = {
453646,
},
["Warlock Destruction 11.0 Class Set 2pc"] = {
453647,
},
["Hunter Marksmanship 11.0 Class Set 2pc"] = {
453648,
},
["Hunter Marksmanship 11.0 Class Set 4pc"] = {
453650,
},
["Hunter Beast Mastery 11.0 Class Set 4pc"] = {
453651,
},
["Hunter Survival 11.0 Class Set 2pc"] = {
453652,
},
["Hunter Survival 11.0 Class Set 4pc"] = {
453653,
},
["Hunter Beast Mastery 11.0 Class Set 2pc"] = {
453654,
},
["Paladin Retribution 11.0 Class Set 2pc"] = {
453655,
},
["Paladin Retribution 11.0 Class Set 4pc"] = {
453656,
},
["Paladin Protection 11.0 Class Set 2pc"] = {
453657,
},
["Paladin Holy 11.0 Class Set 2pc"] = {
453658,
},
["Paladin Holy 11.0 Class Set 4pc"] = {
453659,
},
["[DNT] Shortcut 1 Progress"] = {
453661,
},
["Paladin Protection 11.0 Class Set 4pc"] = {
453662,
},
["Druid Guardian 11.0 Class Set 4pc"] = {
453664,
},
["Druid Guardian 11.0 Class Set 2pc"] = {
453665,
},
["Druid Balance 11.0 Class Set 2pc"] = {
453666,
},
["Druid Balance 11.0 Class Set 4pc"] = {
453667,
},
["Druid Restoration 11.0 Class Set 4pc"] = {
453668,
},
["Druid Restoration 11.0 Class Set 2pc"] = {
453669,
},
["Druid Feral 11.0 Class Set 2pc"] = {
453670,
},
["Evoker Augmentation 11.0 Class Set 4pc"] = {
453671,
456220,
456221,
},
["Evoker Augmentation 11.0 Class Set 2pc"] = {
453672,
},
["Evoker Preservation 11.0 Class Set 2pc"] = {
453673,
},
["Evoker Preservation 11.0 Class Set 4pc"] = {
453674,
},
["Evoker Devastation 11.0 Class Set 4pc"] = {
453675,
},
["Evoker Devastation 11.0 Class Set 2pc"] = {
453676,
},
["Priest Holy 11.0 Class Set 2pc"] = {
453677,
},
["Priest Holy 11.0 Class Set 4pc"] = {
453678,
},
["Priest Discipline 11.0 Class Set 4pc"] = {
453679,
},
["Priest Discipline 11.0 Class Set 2pc"] = {
453680,
},
["Priest Shadow 11.0 Class Set 2pc"] = {
453681,
},
["Priest Shadow 11.0 Class Set 4pc"] = {
453682,
},
["Shaman Elemental 11.0 Class Set 2pc"] = {
453684,
},
["Shaman Elemental 11.0 Class Set 4pc"] = {
453685,
},
["[DNT] Accepting Donations"] = {
453686,
},
["Asesinato sin rastro"] = {
453687,
453693,
},
["Ferocidad de F'harg"] = {
453704,
},
["Shaman Restoration 11.0 Class Set 2pc"] = {
453705,
},
["Shaman Restoration 11.0 Class Set 4pc"] = {
453706,
},
["Demon Hunter Vengeance 11.0 Class Set 2pc"] = {
453707,
},
["Shaman Enhancement 11.0 Class Set 4pc"] = {
453708,
},
["Golpe empapado"] = {
453709,
},
["Demon Hunter Vengeance 11.0 Class Set 4pc"] = {
453710,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
453711,
454616,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
453712,
454626,
},
["Rogue Assassination 11.0 Class Set 2pc"] = {
453713,
},
["Rogue Assassination 11.0 Class Set 4pc"] = {
453714,
},
["Rogue Outlaw 11.0 Class Set 2pc"] = {
453715,
},
["Rogue Subtlety 11.0 Class Set 2pc"] = {
453716,
},
["Rogue Subtlety 11.0 Class Set 4pc"] = {
453717,
},
["Rogue Outlaw 11.0 Class Set 4pc"] = {
453718,
},
["Mage Frost 11.0 Class Set 2pc"] = {
453719,
},
["Mage Frost 11.0 Class Set 4pc"] = {
453720,
},
["Mage Fire 11.0 Class Set 4pc"] = {
453721,
},
["Mage Fire 11.0 Class Set 2pc"] = {
453722,
},
["Mage Arcane 11.0 Class Set 2pc"] = {
453723,
},
["Mage Arcane 11.0 Class Set 4pc"] = {
453724,
},
["[DNT] Bombing Run Drake Guard Tracking Aura"] = {
453725,
},
["Palabra de supremacía"] = {
453726,
},
["Ignición permaardiente"] = {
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
["Alteración agudizada"] = {
453729,
},
["Canción radiante"] = {
453731,
},
["Vómito salado"] = {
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
["Patear sal"] = {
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
["Runa de las sombras"] = {
453744,
},
["Equipo de velas rápidas de Mechaveloz"] = {
453753,
453759,
},
["Punición de fuego sagrado"] = {
453763,
},
["Nova de fuego sagrado"] = {
453766,
},
["Eco absorbeley"] = {
453770,
457507,
},
["Pacto del Apocalipsis"] = {
453773,
},
["Kill Credit: Kick Salt"] = {
453775,
},
["Llamas titánicas"] = {
453776,
},
["Poder manifiesto"] = {
453783,
1245640,
},
["Carnerolito de ordenante terráneo"] = {
453785,
},
["Vitorear"] = {
453793,
453801,
453807,
466499,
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
["Eyectados de la ciudad"] = {
453819,
},
["Hilo real"] = {
453820,
453825,
},
["Tiempo de reutilización de caos oculto"] = {
453823,
},
["Ciclo energético"] = {
453828,
},
["Llamado del despertar"] = {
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
["Juicio del océano"] = {
453863,
453871,
455635,
},
["[DNT] Donating Aura"] = {
453866,
},
["Inspector de comercio"] = {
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
["Verde militar"] = {
453876,
453878,
453879,
},
["Reserva de hidromiel cinéreo"] = {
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
["Informar"] = {
453893,
},
["Púrpura de medianoche"] = {
453894,
},
["[DNT] REMOVE Donating Aura"] = {
453895,
},
["Transformación de haranir"] = {
453896,
456427,
468982,
474041,
},
["Canción de esporas"] = {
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
1234571,
},
["Cofre de galas reales"] = {
453922,
455871,
},
["Cobrizo"] = {
453923,
},
["[DNT] Shortcut 1 Activation"] = {
453928,
},
["Botín de equipo de batalla para aventurero ligado a la tropa"] = {
453929,
},
["Traje del Rey Esqueleto"] = {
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
["Cadenas de telarañas"] = {
453941,
},
["Mini ToS [DNT]"] = {
453952,
},
["Encender fragmento"] = {
453956,
454051,
454299,
},
["Conjunto del Señor dorado"] = {
453961,
},
["Montón de cristales de resonancia"] = {
453963,
467198,
},
["Conjunto de aristócrata sanguinario"] = {
453966,
},
["Grito de la madreguerra"] = {
453967,
},
["Ira sanguínea"] = {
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
["Invocar D.O.G.O."] = {
453977,
},
["D.O.G.O"] = {
453978,
453979,
453988,
},
["Invocar arrumacos en masa"] = {
453980,
},
["[DNT] Alhainr Nature Dissolve"] = {
453982,
},
["Dosificar con poción"] = {
453985,
},
["[DNT] Stomp Slime"] = {
453991,
},
["[DNT] Despawn Summoned Spores"] = {
453992,
},
["Dosificada recientemente"] = {
453996,
},
["Ráfaga quebrantavoluntades"] = {
453997,
},
["Agarre de Alhainr"] = {
453998,
},
["Potencia sostenida"] = {
454001,
454002,
},
["D.O.G.O cansado."] = {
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
["Clamatormentas"] = {
454021,
},
["[DNT] Nature Dissolve Out + Transform Invis Stalker"] = {
454031,
},
["Asignación especial desbloqueada"] = {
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
["Refrigerio abundante"] = {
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
["Abundantemente alimentado"] = {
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
["Arremetida de mugre"] = {
454198,
454201,
454205,
454206,
454212,
454213,
454304,
},
["Raíz regenerativa"] = {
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
["Lava enfurecida"] = {
454283,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Tentación del destino"] = {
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
["Tubería de plomero terráneo"] = {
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
["Sostener cofre"] = {
454309,
},
["Redes espinosas"] = {
454311,
},
["[DNT] Thunderstorm Allowance"] = {
454313,
},
["Standing on the Tracks [DNT]"] = {
454315,
},
["Silbato para felinos enormes"] = {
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
["Saludar con la mano"] = {
454364,
454368,
454369,
},
["Corrientes crecientes"] = {
454372,
454376,
},
["Fango abrasador"] = {
454374,
},
["Rapto maléfico mejorado"] = {
454378,
},
["Colisión estruendosa"] = {
454383,
454384,
454386,
},
["Restablecer el tiempo de reutilización de ingeniería"] = {
454387,
},
["Piqueta maldita"] = {
454396,
454404,
454405,
461368,
},
["Madeja de urditela exquisita"] = {
454397,
},
["Unga"] = {
454403,
454415,
454420,
454458,
},
["Tocar larva de seda de araña"] = {
454406,
},
["[DNT] 11.0 Z5 - Cosmetic - 11GFX_Web_BuffChest_State"] = {
454407,
},
["Crear pieza para las manos"] = {
454409,
469459,
},
["Crear pieza para cabeza"] = {
454410,
469458,
},
["Crear pieza de cintura"] = {
454413,
469455,
},
["Crear muñequeras"] = {
454414,
469454,
},
["Grub fear aura [DNT]"] = {
454416,
454418,
},
["Asignar destino"] = {
454419,
454421,
},
["La cartera cortada"] = {
454431,
455548,
},
["Marcha inexorable"] = {
454432,
},
["Llegada de la muerte"] = {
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
["Convertirse en pescador algari"] = {
454441,
},
["La habilidad en pesca y tú"] = {
454442,
},
["Lobina serena"] = {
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
["Aeronave: Alas 05 - Ala con farol"] = {
454473,
},
["Aeronave: Parte trasera 02 - Caños de escape múltiples"] = {
454474,
},
["Aeronave: Frente 05 - Farol"] = {
454475,
},
["Aeronave: Parte alta 03 - Zepelín"] = {
454476,
},
["Skardyn Jump - Rear Chasm 01 [DNT]"] = {
454477,
},
["Aeronave: Color de carrocería 01 - Marrón"] = {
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
["Bendición de Augusto"] = {
454483,
454494,
},
["Uno con el viento"] = {
454484,
},
["Golpes de tigre"] = {
454485,
},
["Mero condimentado con crepúsculo"] = {
454497,
455542,
},
["Ferocidad del tigre"] = {
454502,
454508,
},
["Fragmentación malformada"] = {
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
["Cofre de actor principiante"] = {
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
["Arrojar cáliz"] = {
454572,
454573,
},
["Arrojar tapiz"] = {
454574,
454575,
},
["Waxbeard Charge No Provoke [DNT]"] = {
454581,
},
["Vuelo del esquife"] = {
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
["Transportando barril de petróleo"] = {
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
["Falla mecánica"] = {
454614,
454615,
454643,
454644,
},
["Saludar con respeto"] = {
454618,
454620,
454649,
466501,
},
["Rapsodia de cuchillas"] = {
454628,
454665,
},
["Activar imán de chatarra"] = {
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
["Enjambre skardyn - Impacto en el suelo de carga de salto"] = {
454678,
},
["<DNT> Arrow"] = {
454681,
455475,
},
["Ronroneante astroungido"] = {
454682,
},
["Teleport to Ground Floor [DNT]"] = {
454692,
},
["Renacer de las cenizas"] = {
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
["Telarañas giratorias"] = {
454700,
454722,
454751,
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
["Destrucción de gravedad"] = {
454725,
1229033,
1231937,
1238713,
1238726,
},
["Lince sosteniendo carne"] = {
454727,
},
["Calor compartido"] = {
454733,
},
["Bolsa de oro tintineante"] = {
454738,
1282128,
},
["[DNT] Cosmetic - Nerubian Carry Food Tray 04"] = {
454739,
},
["Tamaño amigable"] = {
454740,
},
["Babeante"] = {
454741,
},
["Repartiendo boletos"] = {
454743,
},
["Tormenta de brasas"] = {
454744,
},
["[DNT] Cosmetic - Nerubian Carry Food Cocktails"] = {
454745,
},
["Mordedura inocua"] = {
454764,
},
["Summoning (DNT)"] = {
454768,
},
["Teletransportarse al Archivo (MA)"] = {
454773,
},
["Fusión de alma"] = {
454774,
},
["Teletransportarse de vuelta a Dornogal (MA)"] = {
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
["Funda de relámpagos"] = {
454792,
},
["Free Lamplighter from Webs [DNT]"] = {
454797,
},
["Potenciación mental"] = {
454798,
},
["Soporte de llama chisporroteante"] = {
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
["Martillo oportuno"] = {
454817,
454849,
454850,
454852,
},
["Stone Beam [DNT]"] = {
454819,
},
["[DNT] Mole Rides Player"] = {
454820,
},
["Agarre dominante"] = {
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
["Energía inicial de Barón Braunpyke"] = {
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
["Magia nula"] = {
454842,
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
["Vivacidad de fuego"] = {
454862,
},
["Caparazón antimagia menor"] = {
454863,
},
["Brochetas de terráneo"] = {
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
["Telaraña ták-tika"] = {
454876,
},
["Madeja ták-tika"] = {
454877,
},
["Glifo de golpe rápido"] = {
454885,
468603,
},
["Tajo ták-tiko"] = {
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
["Alzar mano"] = {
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
["Cólera hendida"] = {
454901,
454902,
454903,
454904,
454906,
},
["Llevar espiral Tesla"] = {
454908,
},
["Desplegar espiral Tesla"] = {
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
["Rueca de vándalo de telarañas"] = {
454947,
454956,
},
["Carne para brocheta"] = {
454951,
},
["Kill Credit: Tap List [DNT]"] = {
454952,
},
["Estruendo - Sonido"] = {
454955,
},
["Caer presa"] = {
454957,
},
["Spawn Shadow Reward [DNT]"] = {
454958,
454959,
},
["Rumble - Sound + Visual"] = {
454960,
},
["Nota armónica"] = {
454963,
454966,
458031,
458063,
458064,
},
["Nota armónica mayor"] = {
454964,
454971,
},
["Un espectáculo de un solo terráneo"] = {
454967,
},
["Centro del escenario"] = {
454968,
},
["Recuerdo del monasterio"] = {
454969,
},
["Recuerdo del Monasterio"] = {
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
["Vivacidad de sombras"] = {
454975,
},
["Vivacidad de naturaleza"] = {
454976,
},
["Vivacidad de escarcha"] = {
454977,
},
["Vivacidad de Luz"] = {
454978,
},
["Vivacidad arcana"] = {
454979,
},
["Vivacidad de fuerza"] = {
454980,
},
["Vivacidad de feria"] = {
454982,
},
["Alcance arcano"] = {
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
["Piqueta de competidor algari"] = {
454997,
},
["Daga de Competidor algari"] = {
454998,
},
["Cetro de Competidor algari"] = {
454999,
},
["Escudo de Competidor algari"] = {
455000,
},
["Hacha de Competidor algari"] = {
455001,
},
["Pincho de Competidor algari"] = {
455002,
},
["Espada magna de Competidor algari"] = {
455003,
},
["Espada de Competidor algari"] = {
455004,
},
["Rifle de Competidor algari"] = {
455005,
},
["Farol de Competidor algari"] = {
455006,
},
["Pilar de Competidor algari"] = {
455007,
},
["Bastón de Competidor algari"] = {
455008,
},
["Tenacidad del guardián"] = {
455011,
},
["<DNT> Marker"] = {
455014,
},
["[DNT] Scorching Beam Aura"] = {
455015,
},
["Zambullida perversa"] = {
455016,
455027,
463272,
463274,
1309655,
1309701,
1309704,
},
["Cancelar auras por marca"] = {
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
["Red enredadora"] = {
455026,
455032,
1292811,
1292817,
1293369,
1293454,
1293458,
},
["Desaparecer invocación"] = {
455030,
470536,
},
["Oscuridad desde la Luz"] = {
455033,
},
["Invocar a Espinas"] = {
455035,
455036,
},
["Invocar a Esponjín"] = {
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
["Ataque al amanecer"] = {
455043,
},
["Bandera recogida"] = {
455045,
},
["Bendiciones del Vuelo Bronce"] = {
455050,
465631,
},
["Iniciar trabajo"] = {
455055,
460809,
460922,
1224372,
},
["Eat Grub Achievement Aura [DNT]"] = {
455063,
},
["Perorata tejedora"] = {
455065,
},
["Ping Caterpillar [DNT]"] = {
455067,
},
["Descarga de telarañas voraz"] = {
455069,
},
["Poder del bosque"] = {
455070,
},
["Inyección rápida"] = {
455072,
},
["Infestado con esporas"] = {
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
["Guardia potenciada"] = {
455081,
471660,
},
["[DNT] Fog collector canceled warning"] = {
455082,
},
["Energizar escarabajo caparazón destrozado"] = {
455083,
},
["Portal NPC appearance - BC"] = {
455087,
455106,
},
["Tormenta creciente"] = {
455088,
455089,
},
["Montar hilo"] = {
455092,
},
["Salva de descargas de escarcha"] = {
455093,
},
["[DNT] Golf Ball + Arrows"] = {
455095,
},
["Descarga de arco"] = {
455096,
455097,
470532,
},
["Halo liviano"] = {
455100,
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
["Salva abrasadora"] = {
455108,
},
["[DNT] Goblin Mole Cosmetic"] = {
455109,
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
["Lanzas de permaescarcha"] = {
455122,
460590,
},
["Energía conductora"] = {
455123,
},
["Tormentas despiertas"] = {
455129,
455130,
462131,
1238133,
},
["Corazón sombrío"] = {
455131,
},
["Bendición del fénix"] = {
455134,
455137,
},
["Mago amenazador"] = {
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
["Adoptar carnerolito musgopelaje"] = {
455146,
},
["Reinicio de consola"] = {
455149,
},
["(DNT) Puzzle Solved, Credit"] = {
455150,
},
["Mordisco sañoso"] = {
455153,
},
["[DNT]Energize Purple"] = {
455154,
},
["Niebla nocturna"] = {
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
["Choque volcánico"] = {
455174,
455178,
455181,
},
["Sorbo mental"] = {
455184,
455197,
455283,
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
["Brote letal"] = {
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
["Espada del Vacío"] = {
455195,
},
["[DNT] Antifogmatic Override Aura"] = {
455200,
},
["Carne del Vacío coagulada"] = {
455201,
},
["Derrumbe de mina"] = {
455202,
455203,
},
["Anuncio de seguimiento"] = {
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
["Dar bocadillo"] = {
455215,
},
["Sinuoso"] = {
455216,
455371,
},
["Arremetidas drenadoras"] = {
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
["Dragonblight - Lumber - Scenario Aura [DNT]"] = {
455243,
},
["Mod velocidad 500%"] = {
455244,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Dyed Silk Spool - Random Color"] = {
455246,
},
["Transportando madera sospechosamente ligera"] = {
455247,
},
["Mover madera"] = {
455248,
},
["[DNT] Big Arrows"] = {
455254,
},
["Aglomerar"] = {
455256,
},
["Stormheim"] = {
455257,
},
["Val'sharah"] = {
455258,
},
["Canal de Tiragarde"] = {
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
["Regalo de llama pura"] = {
455272,
455429,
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
["Ensamblaje antiguo"] = {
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
["Sanación personal realizada a Icarus"] = {
455306,
},
["[DNT] Cogwalker Projection pt 2"] = {
455309,
},
["[DNT] Q01 - Abandon Cover Spell"] = {
455311,
},
["Daño personal infligido a Icarus"] = {
455312,
},
["Veneno revitalizante"] = {
455313,
},
["[DNT] Cogwalker Projection pt 1"] = {
455319,
},
["Hasta que se cancele Uber DoT"] = {
455320,
},
["Golpe de madera"] = {
455321,
},
["[DNT] Q03a/b - Accept Spell"] = {
455324,
},
["Estofado tallo oscuro"] = {
455325,
455331,
455335,
},
["Mina de caos revelado"] = {
455327,
455328,
},
["Determinación de surcabismos"] = {
455329,
1249691,
},
["Maldición de Arroyoplata"] = {
455330,
},
["¡Barrilazo!"] = {
455333,
},
["¡Upa!"] = {
455336,
455342,
455343,
},
["Robar: Cera burbujeante"] = {
455337,
},
["Interact 2 [DNT]"] = {
455341,
},
["Sanación total realizada a Icarus"] = {
455347,
},
["Daño total infligido a Icarus"] = {
455348,
},
["Interact 1 [DNT]"] = {
455349,
},
["Escarcha de Kx"] = {
455351,
},
["Púas óseas serradas"] = {
455352,
},
["Invocar bocanavaja pellejacero esquivo"] = {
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
["Puñetazo de engranaje"] = {
455380,
},
["Toque tóxico"] = {
455384,
},
["Nubes de feromonas"] = {
455385,
},
["Llamado condenado"] = {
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
["Infecciones hediondas"] = {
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
["Calmante..."] = {
455421,
},
["Renacuajos liberados"] = {
455422,
},
["[DNT] Test Mana-Tombs"] = {
455423,
},
["Músculo exquisitamente eviscerado"] = {
455424,
},
["Invocar renacuajos"] = {
455425,
},
["Cebo kobismal engañoso"] = {
455426,
},
["Difusión de barrera"] = {
455428,
},
["Golpe de arpón"] = {
455430,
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
},
["Insignia brillante de Arathor"] = {
455433,
455434,
},
["Confidente de vela"] = {
455435,
455445,
455448,
455453,
},
["Núcleo de poder inestable"] = {
455436,
455441,
455454,
455455,
455456,
},
["Fijación de objetivo restringida"] = {
455439,
},
["¡Encender!"] = {
455443,
455480,
},
["Marca de luz de succión"] = {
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
["Truco veloz de caminata con mechas de mechaveloz"] = {
455451,
},
["Emblema de hilasombras kaheti"] = {
455452,
455467,
},
["Preservación letal"] = {
455461,
455466,
455470,
455474,
},
["Ritual oscuro de hilasombras kaheti"] = {
455464,
},
["Invocar can de las penumbras"] = {
455465,
},
["Luz succionada"] = {
455468,
},
["Vela temible maloliente"] = {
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
["Poder abrumador"] = {
455483,
},
["Colmillo removible"] = {
455484,
},
["Ataques letales"] = {
455485,
},
["Tajo penumbroso"] = {
455489,
455491,
},
["Desenfreno sangriento"] = {
455490,
},
["Colección de libros arathi"] = {
455494,
},
["Sed profunda"] = {
455495,
},
["Delay Credit Trigger [DNT]"] = {
455497,
455498,
},
["Estratega experto"] = {
455499,
},
["Incensario resplandor dorado"] = {
455500,
},
["Seguidilla brutal"] = {
455501,
},
["[DNT] Summon Wasp"] = {
455505,
},
["Dummy Ping Gossip [DNT]"] = {
455510,
},
["Reliquia necrótica sin vida"] = {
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
["Alba hilada"] = {
455521,
455522,
457627,
},
["Ocaso hilado"] = {
455523,
457628,
457630,
457655,
},
["Tejido de alba"] = {
455526,
455527,
},
["Tejido del crepúsculo"] = {
455529,
455530,
},
["[DNT] Test Underbog"] = {
455540,
},
["Delicia floreciente"] = {
455544,
},
["Pinchos ponzoñosos"] = {
455546,
},
["[DNT] Shurrai Weapon"] = {
455547,
},
["[DNT] Shredder Launch"] = {
455550,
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
["Oblación maligna"] = {
455569,
},
["El gambito del maestro de canes"] = {
455572,
455611,
455615,
455621,
},
["Sombras atentas"] = {
455573,
},
["Galera"] = {
455574,
1305997,
},
["Sombras de refuerzo"] = {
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
["Reliquia perdida en el tiempo"] = {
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
["Sangrerreliquia de Zekvir"] = {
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
["Reliquia de conciencia"] = {
455602,
456708,
459108,
459109,
459112,
459113,
459116,
459117,
},
["Ayuda de olfatopo"] = {
455606,
455612,
1242351,
1242354,
},
["[DNT] Shurrai Energy"] = {
455608,
},
["Asalto cigüeñal"] = {
455613,
455644,
},
["Call Niffen (DNT)"] = {
455614,
},
["[DNT] Cosmetic - 11GFX Web Root State - Base"] = {
455616,
},
["Geezle Gigazap"] = {
455618,
},
["Triangulación"] = {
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
["Vientos embravecidos"] = {
455631,
},
["Hongo brillabrilla"] = {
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
["Sudario de los ahogados"] = {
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
["Imperturbable e hidratado"] = {
455646,
},
["Golpe de legión potenciado"] = {
455647,
},
["Apropiarse del esquife robado"] = {
455648,
455652,
},
["Ola sanguínea"] = {
455655,
},
["Abrazo oscuro"] = {
455656,
},
["[DNT] Clean Up Q80566"] = {
455658,
},
["Montar esquife robado"] = {
455659,
},
["Sombras avaras"] = {
455662,
458840,
459541,
1225385,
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
["Ataque desde las profundidades"] = {
455676,
455682,
455686,
},
["Entramado umbrío"] = {
455679,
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
["Susurros de la Corte de Seda"] = {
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
455806,
},
["Maldición de los zarcillos"] = {
455802,
},
["Invocar falla"] = {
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
["Interdicción de cosechadora"] = {
455819,
},
["Tesoro poco común"] = {
455820,
455840,
},
["Inyección interdictiva"] = {
455821,
},
["Tesoro raro"] = {
455826,
},
["Tesoro épico"] = {
455827,
},
["Tejesedal algari"] = {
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
["Búsqueda de trufas con un caparapincho"] = {
455845,
},
["Con saña"] = {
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
["Golpe con pez"] = {
455866,
},
["[DNT] Caustic Drone"] = {
455867,
},
["Espinas bioactivas"] = {
455870,
457599,
},
["Forma pequeña"] = {
455874,
},
["Nova reformante"] = {
455878,
},
["Torrente resonante"] = {
455879,
455883,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["Encontrar el alijo"] = {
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
["Carga ardiente"] = {
455894,
},
["Verificador de marca"] = {
455897,
455898,
},
["Puñalada visceral"] = {
455901,
1283406,
},
["Pringue rebosante"] = {
455904,
},
["Aliento hirviente"] = {
455909,
455913,
},
["Golpe de tormenta voltaico"] = {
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
["Empalamiento preciso"] = {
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
["Picadura de las sombras"] = {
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
},
["[DNT] Patching SFX Aura"] = {
455947,
},
["[DNT] Patching SFX Periodic"] = {
455948,
},
["Bomba de luz robada"] = {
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
["Reparando consola"] = {
455981,
456001,
456002,
456004,
456005,
456006,
},
["Buscando el alijo"] = {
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
["Azote de escarcha"] = {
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
["Corregido a tiempo"] = {
455995,
},
["Escarcha destrozada"] = {
455996,
},
["Energía de inicio de Anub'arash"] = {
455997,
},
["[DNT] Q05a+b Complete Ping"] = {
456000,
},
["Indicador de progresión"] = {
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
["Alzar vuelo - Comienzos"] = {
456020,
},
["[DNT] summon Chive"] = {
456022,
},
["[DNT] maintain summon Chive"] = {
456023,
},
["Corredor contrarreloj"] = {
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
["Deslizador de seguridad zum-zum"] = {
456035,
},
["Paquete impulsor zum-zum"] = {
456036,
456041,
},
["Influencia de Zekvir"] = {
456037,
464346,
},
["Picada zum-zum"] = {
456039,
456040,
},
["Alzar vuelo - Comodidad en el aire"] = {
456042,
},
["Alzar vuelo - Más allá del infinito"] = {
456043,
},
["[DNT] Test The Botanica"] = {
456050,
},
["Misiones de mundo de caparapincho Rak-Ush desbloqueadas"] = {
456051,
},
["[DNT] Spawn Reverse Cast"] = {
456059,
},
["[DNT] Summoner Cosmetic Channel"] = {
456061,
},
["Naipe de la Luna Negra crujiente"] = {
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
["Traducción de polimorfia: nerubiano"] = {
456122,
},
["Golpe rápido ponzoñoso"] = {
456125,
456198,
},
["Hilo de buscador algari"] = {
456126,
},
["Hilo de pescador algari"] = {
456127,
},
["Lanzamiento de especias"] = {
456129,
},
["Aparición de ilusiones"] = {
456130,
456131,
456132,
},
["Remove Electrifying [DNT]"] = {
456134,
},
["Aumento de corriente volcánica"] = {
456142,
},
["¿Qué es un tejesedal algari?"] = {
456150,
},
["Diario de pesca - Aprender - ¿Qué es un tejesedal algari?"] = {
456151,
},
["Hilo de buscador"] = {
456152,
},
["Diario de pesca - Aprender - Hilo de buscador"] = {
456153,
},
["Hilo de pescador"] = {
456154,
},
["Diario de pesca - Aprender - Hilo de pescador"] = {
456155,
},
["Carnada hábil"] = {
456156,
1303623,
},
["Cebo sangriento"] = {
456157,
458864,
},
["[DNT] Summon History Holder"] = {
456160,
},
["Teletransportación a medias"] = {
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
["Anomalía en escáner"] = {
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
["Empujar botín + Completar misión"] = {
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
["Las Minas Resonantes"] = {
456201,
456589,
459814,
},
["Cristalia"] = {
456202,
456590,
},
["Azj-Kahet"] = {
456203,
456591,
},
["Caja celeste de Sha de la ira"] = {
456206,
456207,
},
["Tenaza doble"] = {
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
["Pasivo de defensa general - Cuero"] = {
456226,
},
["Pasivo de defensa general - Malla"] = {
456227,
},
["Marejada oceánica"] = {
456229,
},
["Vómito de carne del Vacío"] = {
456233,
},
["Contador de ascenso"] = {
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
["Un largo invierno"] = {
456240,
},
["Descombobulado"] = {
456247,
1216627,
},
["Despawn Clones, Cancel Conversations, Update Phases"] = {
456248,
},
["Error de teletransporte"] = {
456251,
456260,
},
["Corrupción en cadena"] = {
456253,
},
["Zarpa pulverizadora"] = {
456257,
456258,
},
["Faro de luciérnaga"] = {
456259,
462638,
462639,
},
["[DNT] Final Sting"] = {
456264,
},
["Vapuleo cercenante"] = {
456265,
},
["Ascenso completo"] = {
456266,
},
["¡Rápido, rápido!"] = {
456267,
},
["Verificador de ascenso"] = {
456268,
},
["Puño de algas"] = {
456269,
},
["Chasquido de inducción"] = {
456270,
},
["Tajo heroico"] = {
456284,
},
["Obra de duelo completada"] = {
456285,
},
["Obra de odisea completada"] = {
456287,
},
["Obra de comedia completada"] = {
456288,
},
["Obra melodramática completada"] = {
456289,
},
["Obra trágica completada"] = {
456290,
},
["Salva de sobrestante"] = {
456292,
456298,
},
["Sobrecargar depósito de menas enredadas"] = {
456294,
},
["Invocar hilarañas"] = {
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
["Hilaraña"] = {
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
["Bombardeo de madeja lúgubre"] = {
456317,
456324,
456329,
},
["[DNT] Evil Goat Trigger Aura"] = {
456318,
},
["Ataque sombrío"] = {
456319,
},
["Nova de fuego oscuro"] = {
456321,
},
["Ensarte ponzoñoso"] = {
456326,
},
["Cúmulo de cera"] = {
456331,
456441,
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
["Crear ceroso"] = {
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
["Arrojar pez demonio"] = {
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
["Barrido devastador"] = {
456420,
458277,
458295,
464442,
},
["Penurias arcaicas"] = {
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
["Vial vil de bilis"] = {
456444,
},
["RedBerry Credit [DNT]"] = {
456446,
},
["[DNT] History attachment: shells"] = {
456448,
},
["Domo arcano"] = {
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
["Agotamiento del carro"] = {
456466,
},
["Channel (DNT)"] = {
456467,
456500,
456527,
456528,
462900,
},
["Golpacero - Aura de aparición"] = {
456469,
},
["[DNT] Clive tosses landmine"] = {
456475,
},
["Esencia de pirofrío"] = {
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
["Huevo moteado de ácido"] = {
456501,
},
["Huevo distorsionado"] = {
456502,
},
["Huevo chirriante"] = {
456503,
},
["Huevo vil"] = {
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
["KC: Invocar refuerzo de gemelo malvado"] = {
456512,
},
["Prisión frágil"] = {
456518,
},
["Mecha de luz"] = {
456523,
},
["Singularidades de combate"] = {
456542,
},
["Singularidades de utilidad"] = {
456543,
},
["Delicia de píleo"] = {
456572,
},
["Tarta de bolsillo sabrosa"] = {
456573,
},
["Carnada perceptiva"] = {
456586,
1303624,
},
["Cebo real"] = {
456587,
},
["Tesoro de pez costra"] = {
456592,
},
["¡Ralentízalo!"] = {
456593,
},
["Bendición branquiáurica"] = {
456596,
},
["Recolectar gemas opacas"] = {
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
["Tratamiento de calor"] = {
456605,
},
["Circuito vinculado"] = {
456606,
456607,
},
["[DNT] gem summon"] = {
456608,
},
["Tratamiento de calor para gemas"] = {
456610,
},
["Cola para la Reina Ansurek"] = {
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
["Colocando matriz"] = {
456624,
456631,
456633,
},
["Subir a Aporreador"] = {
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
["Forzatormenta voltaica"] = {
456652,
},
["Bolsa de bienes útiles"] = {
456660,
},
["[DNT] Root Mount"] = {
456661,
},
["Burbujas de canal"] = {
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
["Bendición ensangrentada"] = {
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
["Embate de furia"] = {
456714,
},
["Caminata de fase"] = {
456717,
},
["Herida sombría"] = {
456719,
},
["Trampa gélida"] = {
456722,
},
["[DNT] Fire the Missiles"] = {
456724,
463317,
},
["¡El poder de la amistad!"] = {
456726,
456923,
456924,
456925,
456926,
456928,
},
["Tropezón"] = {
456727,
},
["¡Sabuesos de guerra!"] = {
456731,
456732,
},
["[DNT] \"Here's the Plan\" - Faerin's Shield Worn by Invisible Stalker"] = {
456733,
},
["Regeneración de hidrocaparazón"] = {
456735,
},
["[DNT] Taxi Nodes Unlock"] = {
456738,
},
["Visión etérea"] = {
456739,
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
["Regreso a la llama"] = {
456750,
},
["Tentáculo de corrupción"] = {
456752,
},
["¡Súper fogonazo!"] = {
456753,
},
["¡Rugido de batalla!"] = {
456755,
},
["Agarrar vísceras"] = {
456757,
},
["Furia potenciada"] = {
456759,
},
["[DNT] Zone Selected"] = {
456761,
},
["¡Ira totémica!"] = {
456763,
},
["Viento crepuscular"] = {
456765,
456769,
456773,
},
["[DNT] Zone 1 Selected"] = {
456768,
},
["Llevando escudo de Faerin"] = {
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
["Versión local de la historia Gambito de la Luz"] = {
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
},
["Grímpola de leyenda forjada"] = {
456798,
},
["Asadora de Suzie"] = {
456800,
},
["[DNT] Cosmetic Channel - Chromie Channels at Codex"] = {
456802,
},
["Colisión calamitosa"] = {
456803,
},
["Resplandilla recolectora"] = {
456805,
},
["Propulsor cohete"] = {
456807,
456809,
},
["¡Poder totémico!"] = {
456808,
456821,
},
["Comenzar energía E.D.N.A"] = {
456814,
},
["Tromba de puño sísmico"] = {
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
["Topografía"] = {
456829,
456848,
456852,
},
["[DNT] TP to Dornogal Delver's Headquarters"] = {
456832,
},
["¡Burbuja sanadora!"] = {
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
1227341,
1227342,
},
["Masacre de macromisiles"] = {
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
["Saeta de cera de oído"] = {
456862,
},
["Bombas de escarcha"] = {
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
["2 Martillo oportuno"] = {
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
["Salpicado"] = {
456912,
1282272,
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
["Misión de exploración"] = {
456918,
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
["Atrofia abrasadora"] = {
456939,
},
["Crueldad maligna"] = {
456943,
1245633,
1245664,
},
["Maestría de fuego demoníaco"] = {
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
["Quedarse bien alimentado"] = {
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
["Hora de cazar"] = {
457054,
457193,
},
["Enfoque singular"] = {
457055,
457236,
1269406,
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
["Sudario de la noche"] = {
457063,
},
["¿Ganaste?"] = {
457065,
},
["Momento de desesperación"] = {
457067,
457115,
},
["Acecho sangriento"] = {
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
["Magma naciente"] = {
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
["Blanco móvil"] = {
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
["Furia del aspecto"] = {
457145,
},
["[DNT] Wagon Beckon Ping"] = {
457147,
},
["Fuego de Aguasnegras"] = {
457148,
},
["Bandera de victoria forjada"] = {
457156,
},
["Golpes oscuros"] = {
457166,
457168,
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
["Vigor gélido"] = {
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
["¡Potenciación concedida!"] = {
457276,
464168,
467063,
},
["[DNT] Fragment Event Dome Visuals"] = {
457278,
},
["Diente de tiburón dentado"] = {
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
["Conjunto: Mantón de cobre de aventurero terráneo"] = {
457395,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn02"] = {
457396,
},
["Regurgitar miel"] = {
457398,
457462,
},
["Recelo"] = {
457399,
},
["Bocadillos ácidos abundantes"] = {
457401,
},
["Filete con glaseado de jengibre abundante"] = {
457402,
},
["Viejo lobo de mar abundante"] = {
457403,
},
["Pastelito de Aleta Profunda abundante"] = {
457404,
},
["Sopa dulce y picante abundante"] = {
457405,
},
["Pescado con papas abundante"] = {
457406,
},
["Mariscos a la sal abundantes"] = {
457407,
},
["Solomillos marinados abundantes"] = {
457408,
},
["Rostizado a la miel abundante"] = {
457409,
},
["Pimientos de cueva rellenos abundantes"] = {
457410,
},
["Delicia de pescador abundante"] = {
457411,
},
["Palillos de costillas abundantes"] = {
457412,
},
["Carne con papas abundante"] = {
457413,
},
["Albóndigas agridulces abundantes"] = {
457414,
},
["Cecina crepuscular tierna abundante"] = {
457415,
},
["Manjar marino abundante"] = {
457416,
},
["Risotto de micobrote abundante"] = {
457417,
},
["Comida abundante de nivel 1"] = {
457418,
},
["Comida abundante de nivel 2"] = {
457419,
},
["La corrupción de Zekvir"] = {
457421,
},
["Grant Kill Credit: Earthen Tool [DNT]"] = {
457422,
},
["Conjurar tormenta de arena"] = {
457423,
},
["Susurros inestables"] = {
457426,
},
["Botín de invocación"] = {
457429,
463997,
},
["[DNT]Can Ride Hotrod"] = {
457433,
},
["Conjurar diablo de polvo"] = {
457434,
},
["Conjunto: Galas radiantes de amo del saqueo"] = {
457435,
},
["[DNT] Hotrod Disable"] = {
457439,
},
["Tormentas de la marea"] = {
457442,
},
["Devora"] = {
457445,
},
["Eyección viscosa"] = {
457451,
457460,
},
["Armas de conquista: Controlador"] = {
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
["Protección del clamamareas"] = {
457481,
457493,
457496,
},
["Comida abundante de nivel 4.2"] = {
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
["Guiso completo abundante"] = {
457487,
},
["Alas de pena destrozada"] = {
457489,
},
["[DNT] Create Conversation + Give Item"] = {
457492,
},
["Deshilvanar hilo"] = {
457497,
457500,
457634,
457635,
},
["Martinete"] = {
457506,
},
["[DNT] Cosmetic Elemental Shrink"] = {
457508,
457556,
},
["Frasco de pepinillos"] = {
457509,
},
["Disparo desgarravacío"] = {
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
["Palitos de pescado ardientes abundantes"] = {
457528,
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
["Conjurar globo de agua"] = {
457557,
},
["Conexión con la Red Oscura"] = {
457564,
},
["Escupir globos de agua"] = {
457565,
},
["Confinamiento congelado"] = {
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
["Víscera empapada en bilis"] = {
457597,
457598,
457900,
},
["Runa vantus: Ulgrax, el Devorador"] = {
457610,
457611,
},
["Invocación de reina - Solo sonido"] = {
457631,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Corriente de corvonimbo"] = {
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
["Crocolisco dorado de amo del saqueo"] = {
457650,
},
["Cámara de Gambito de la Luz"] = {
457653,
},
["Crocolisco radiante de Pata de Barril"] = {
457654,
},
["Crocolisco de medianoche de amo del saqueo"] = {
457656,
},
["Ascua abrasadora"] = {
457657,
457658,
1254645,
1254649,
},
["Crocolisco maltrecho de amo del saqueo"] = {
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
["Valentía Pantoque"] = {
457685,
457687,
},
["Claudius"] = {
457689,
},
["Corvonimbo de efectos especiales recién nacido"] = {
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
["Sobrecarga de vorágine"] = {
457727,
},
["Cenizas chispeantes"] = {
457728,
457729,
},
["Viaje exitoso"] = {
457731,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Vial de traslación casero"] = {
457733,
},
["Resplandor de calor"] = {
457735,
458964,
},
["Shadow Teleport Visual Only [DNT]"] = {
457736,
},
["Saco de enjambre intranquilo"] = {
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
["Lectura en voz alta"] = {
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
["Aguja de conducción eólica"] = {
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
["Sello del Pacto envenenado"] = {
457815,
457918,
},
["Cosmetic - Reading"] = {
457822,
},
["Llevar faro de Mano de Gob"] = {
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
["Incitar a los trabajadores"] = {
457853,
},
["Empalamiento oculto"] = {
457858,
457867,
457868,
457869,
},
["¡Alto!"] = {
457875,
},
["Caparazón ácido"] = {
457877,
},
["[DNT] Q07 Accept Event"] = {
457879,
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
["Aguja de conducción eólica desplegable"] = {
457916,
},
["[DNT]Empowered Blood Parasites"] = {
457923,
},
["Recuperación fresca"] = {
457924,
},
["Potencial venenoso"] = {
457925,
},
["Estación de recuperación desplegable"] = {
457926,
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
["Horrores de telarañas"] = {
457943,
},
["[DNT] Delay Reward Summon"] = {
457944,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_BookStack01"] = {
457946,
},
["Tornado amputador"] = {
457947,
457948,
},
["Mirada vigilante de Zekvir"] = {
457951,
457955,
457962,
},
["Jaina Portal [DNT]"] = {
457953,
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
["Invocar Bólido"] = {
457968,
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
["Carrete menor de hilo eterno"] = {
457983,
},
["Carrete inferior de hilo eterno"] = {
457984,
},
["Carrete superior de hilo eterno"] = {
457986,
},
["Alucinación masiva"] = {
457987,
},
["Fragmento rezumante"] = {
457988,
458013,
},
["Levantamiento de Glotón"] = {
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
["Rayo destructor"] = {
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
["Presagio maligno"] = {
458041,
458043,
},
["[DNT] Spook Beetles - Ping Spell"] = {
458047,
},
["Elixir de Tragonublo semilujoso"] = {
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
["Triturador de agua"] = {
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
["Embate de rebote"] = {
458080,
458086,
},
["[DNT] Bile-Soaked Viscera"] = {
458081,
},
["Corte del Vacío"] = {
458090,
1229037,
},
["Arte de la espada del acechador"] = {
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
["Rugido fantasmal"] = {
458113,
1281545,
1290801,
},
["[DNT] Wait a Minute Distract"] = {
458114,
},
["Magulladura atrapante"] = {
458115,
1281547,
},
["Patear objeto"] = {
458118,
458121,
},
["Paso del cazador"] = {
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
["Feroescape"] = {
458140,
458142,
458144,
},
["[DNT] Ping Waiting Miner Queue"] = {
458143,
},
["Influencia del Visir"] = {
458146,
},
["Salva ardiente"] = {
458147,
},
["Géiser cascada"] = {
458149,
458157,
458165,
458181,
458185,
},
["Cataplasma de polimorfia"] = {
458155,
458162,
},
["Fachada de la Tejedora"] = {
458164,
},
["Gran Muralla"] = {
458167,
},
["Ciudadano favorable"] = {
458170,
},
["Telaraña exfoliante del Venenoso Dahn"] = {
458171,
},
["Call CFP [DNT]"] = {
458172,
},
["Introspección del general"] = {
458174,
},
["Pericia del general"] = {
458175,
},
["[DNT] Convoy Treasure - Dummy to PC"] = {
458177,
},
["Feromona de la reina"] = {
458178,
459199,
},
["Mapa de rumor: Espionaje"] = {
458179,
},
["Correa para mascotas de telaraña"] = {
458182,
},
["Mapa del tesoro: Alijo de orfaraña"] = {
458186,
},
["Mapa de rumor: Recompensas"] = {
458187,
},
["Mapa del tesoro: Monumento olvidado"] = {
458188,
},
["Mapa de rumor: Perturbación"] = {
458189,
},
["Mapa del tesoro: Excavación kaheti"] = {
458190,
},
["Guardacaparazón"] = {
458192,
458215,
458216,
},
["Furia mareal"] = {
458193,
458206,
},
["Caparazón del Vacío de Tala"] = {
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
["Brío de Zekvir"] = {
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
["Pulverizador espumoso"] = {
458256,
458260,
},
["Arrancado de la realidad"] = {
458265,
458362,
460675,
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
["Explosión de umbrafalla"] = {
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
["Excavación de almejas"] = {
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
["<DNT> Dummy"] = {
458326,
459324,
},
["[DNT] Summon Renzik"] = {
458328,
},
["Mecrataje de diamante"] = {
458335,
},
["[DNT] Summon Gazlowe"] = {
458339,
},
["Meredy Huntswell"] = {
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
["Summon Hotrod, Reset 1"] = {
458363,
},
["[DNT] \"Here's the Plan\" - Backup \"Listen to Faerin\" Conversation"] = {
458367,
},
["Espinoso"] = {
458372,
458376,
458483,
459154,
},
["Defensa montada"] = {
458374,
},
["Eco de Chispa del Magi"] = {
458375,
},
["[DNT] Female Earthen/Dwarf Taking Notes"] = {
458385,
463562,
},
["Hasta tú tienes límites"] = {
458386,
},
["Vapores espantosos"] = {
458406,
458408,
},
["Cornamenta afilada"] = {
458409,
},
["Despawn Clones, Cancel Conversations, Update Phases, Leave Vehicles"] = {
458420,
},
["¡A cortar!"] = {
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
["Control de tráfico aéreo de Nerub-ar"] = {
458440,
},
["[DNT] Awakening The Machine - Wave Reward"] = {
458453,
},
["Hobgoblin Crate Hold [DNT]"] = {
458457,
},
["Tintura vil"] = {
458475,
},
["Tintura trombótica"] = {
458476,
},
["Anular color de barra de maná - Rojo"] = {
458490,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["[DNT] 11.0 Z1 - Max Level - 05 - Lufsela Totem Backpack (RPS)"] = {
458506,
},
["Reencuadernación"] = {
458507,
},
["Lágrima cósmica"] = {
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
["Montar aracnocarruaje"] = {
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
["Coleccionista de huesos"] = {
458572,
},
["Caramelo favorito de Takazj"] = {
458596,
458779,
},
["Canción de enredo"] = {
458602,
458606,
458763,
458766,
},
["Resistir a la canción"] = {
458607,
},
["Botón extra de peluche"] = {
458609,
},
["Faltriquera de piedras de valor de surcabismos"] = {
458611,
},
["Faltriquera de componentes de surcabismos"] = {
458612,
},
["Faltriquera de cristales de resonancia de surcabismos"] = {
458613,
},
["Faltriquera de oro de surcabismos"] = {
458614,
},
["Arrojar peluche"] = {
458615,
},
["Colmillos fundidos"] = {
458616,
458625,
},
["[DNT]Slime Burst"] = {
458618,
},
["No hay lugar como el hogar"] = {
458619,
},
["Que hagan lo suyo"] = {
458627,
},
["Frying Pan Spawn [DNT]"] = {
458640,
458647,
},
["[DNT] Party Test Spell"] = {
458641,
},
["¡Quema! ¡Quema! ¡Quema!"] = {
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
["Mendigado"] = {
458661,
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
["Runa vantus: El horror lazosangriento"] = {
458701,
458709,
},
["Runa vantus: Sikran, Capitán de los sureki"] = {
458702,
458710,
},
["Runa vantus: Rasha'nan"] = {
458703,
458711,
},
["Runa vantus: Deformalinajes Ovi'nax"] = {
458704,
458712,
},
["Runa vantus: Princesa del nexo Ky'veza"] = {
458705,
458713,
},
["Runa vantus: La Corte de Seda"] = {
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
["Botón extra de caramelos"] = {
458773,
},
["Arrojar caramelo"] = {
458774,
},
["Aura de detección de amor"] = {
458789,
},
["Llamar devasteznos"] = {
458792,
458795,
},
["Cancelar lazo de amistad"] = {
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
["Preparar lujo de Tragonublo"] = {
458811,
},
["Elixir de Tragonublo interminable"] = {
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
["Furia etérea"] = {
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
["Girosombra"] = {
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
["Throw Weapon [DNT]"] = {
458858,
},
["Marca de competición"] = {
458859,
},
["IGNORAR CEREBRO IA"] = {
458861,
},
["Mochila cohete de bolsillo"] = {
458865,
},
["Llamado acechante"] = {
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
["Herramienta potenciada garraférrea"] = {
458929,
458930,
458931,
},
["Arma afilada garraférrea"] = {
458932,
458933,
458934,
},
["Arma pesada garraférrea"] = {
458935,
458936,
458937,
},
["[DNT] Stormrook Overloaded Override - Narrow Cone"] = {
458957,
},
["Disolución de ilusión"] = {
458977,
},
["Conjunto: Gólem de la cosecha andrajoso"] = {
458981,
},
["[DNT] Test Gundrak"] = {
458995,
},
["[DNT] Slime drops gem visual"] = {
458997,
},
["Carga de libertad"] = {
459001,
},
["Manipulación"] = {
459007,
459008,
459010,
459011,
459985,
1262062,
1263624,
},
["Telaraña - Expandir y encoger"] = {
459014,
},
["Mochila cohete instantánea"] = {
459017,
459045,
463760,
},
["Vitorear a la Alianza"] = {
459018,
459019,
459020,
},
["Conjunto: Gólem de la cosecha con remiendos"] = {
459021,
},
["Bancal de Majestuosidad"] = {
459023,
},
["Websplode (DNT)"] = {
459040,
},
["Matar babas"] = {
459042,
},
["Invocar vagoneta de mena"] = {
459057,
459062,
},
["Dejar caja"] = {
459063,
},
["Backup Credit [DNT]"] = {
459077,
1255895,
},
["Rugir a la Horda"] = {
459078,
459079,
459080,
},
["Conjunto: Gólem de la cosecha mugriento"] = {
459081,
},
["Conjunto: Gólem de la cosecha maltrecho"] = {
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
["Masacre de Val'kyr"] = {
459171,
459490,
459493,
},
["Agregar afijo de piedra angular: Concentrado"] = {
459174,
},
["Agregar afijo de piedra angular: Espinoso"] = {
459175,
},
["Agregar afijo de piedra angular: Temerario"] = {
459176,
},
["Agregar afijo de piedra angular: Armonizado"] = {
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
["Blindaje de cera reforzada"] = {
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
["Ganando impulso"] = {
459224,
},
["[DNT] Dome Visuals"] = {
459226,
},
["Impulso total"] = {
459228,
},
["Impacto de alta velocidad"] = {
459231,
},
["[DNT] RP Chat Bubble on Alleria"] = {
459237,
460447,
},
["[DNT] Rappelling Cosmetic"] = {
459243,
},
["Asesinado - Guardia de convoy"] = {
459249,
},
["[DNT] Radlock End Battle Knockback 1. Target Discovery"] = {
459252,
},
["Boss End Battle Knockback 2. Knockback"] = {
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
["[DNT] Ping Spawngroup 02"] = {
459259,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Alchemy_Glass01_Full01"] = {
459260,
},
["Asesinado - Aracnocarruaje"] = {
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
["Entrar a las Minas Resonantes"] = {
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
["El Confín Ascendente"] = {
459311,
},
["Summon Hotrod, Reset 2"] = {
459317,
},
["[DNT] Pressure Plate Active VFX"] = {
459319,
},
["[DNT] Cancel Channel"] = {
459323,
},
["Arena Kili-zar"] = {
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
["Maestría de cronoaventurero"] = {
459337,
},
["[DNT] Summoner Missile"] = {
459339,
},
["[DNT]Rappeling Rope Channel (current target, Spell Hand Left caster, Chest target)"] = {
459346,
},
["Llanto de Madre de linaje"] = {
459347,
459348,
459355,
},
["[DNT] Timeline Scene: Stay a While - Magni & Dagran"] = {
459351,
},
["Desaparición de titanes"] = {
459353,
},
["Kordac Combat Start RP [DNT]"] = {
459356,
},
["Dejar de escalar"] = {
459357,
},
["Activando Emanasombras"] = {
459363,
459364,
459366,
},
["[DNT] Acid Spit"] = {
459368,
},
["Sombra fusionada"] = {
459391,
},
["Situación crítica"] = {
459404,
},
["Aflicciones voraces"] = {
459440,
},
["Conduciendo la motocicleta"] = {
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
["Arremetida aérea"] = {
459464,
},
["Traje de Ghillie"] = {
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
["Enraizado aleatorio de Reno"] = {
459500,
},
["Aturdimiento aleatorio de Reno"] = {
459501,
},
["Puntas serradas"] = {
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
["Bengala astillante"] = {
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
["Bálsamo de emergencia"] = {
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
["Flecha fatal"] = {
459524,
459772,
459773,
},
["Ráfaga tejida"] = {
459525,
459526,
},
["Causas no naturales"] = {
459527,
459529,
},
["Sudario de infiltrado"] = {
459531,
},
["Gatillo fácil"] = {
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
["Sin resentimientos"] = {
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
["Buscar herramienta"] = {
459563,
1224323,
1224326,
},
["Mordedura con veneno"] = {
459565,
},
["Archimegasalvador 21"] = {
459568,
459588,
1224351,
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
["Gancho automático Pantoque"] = {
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
["Adquiriendo escritura del Gallagio"] = {
459582,
},
["[DNT] Acquire Deed"] = {
459583,
},
["Puntería fatal"] = {
459585,
},
["Hacer hablar a la gente"] = {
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
["[DNT] cancel zipline aura"] = {
459675,
},
["Perfección enloquecedora"] = {
459676,
},
["Jaula fásica"] = {
459677,
},
["Mancha de aceite"] = {
459679,
459683,
459685,
468129,
},
["[DNT] Map Purchase Check"] = {
459680,
},
["Uno con los hongos"] = {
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
["Caldero necrótico"] = {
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
["Ascuas fundidas"] = {
459725,
},
["Llamado del maestro de caza"] = {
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
["Teletransporte a cercanías del Puerto de Ventormenta"] = {
459749,
459750,
459752,
},
["Bolabomba"] = {
459754,
465484,
465557,
466225,
1221380,
},
["Teletransporte a Bloqueo Dranosh'ar"] = {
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
},
["Tiros penetrantes"] = {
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
["[DNT] Horde Carry"] = {
459795,
},
["Tromba de Fuego rápido"] = {
459800,
},
["Cazador de presas menores"] = {
459802,
},
["[DNT] Quest Phase Interaction"] = {
459804,
},
["Poder del Rey del Trueno"] = {
459809,
},
["Ayudar a un goblin"] = {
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
["Bolsillos forrados con azufre"] = {
459828,
459830,
459834,
},
["Absorción de ingenieros"] = {
459833,
459836,
},
["Huracán veloz"] = {
459839,
459841,
},
["Otorgar progresión al compañero"] = {
459840,
1222901,
},
["Puñetazo saqueador"] = {
459842,
},
["Malabarista de granadas"] = {
459843,
470488,
470492,
1253246,
},
["Púas perforantes"] = {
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
["Ofensiva despiadada"] = {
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
["Ferocidad primitiva e incansable"] = {
459922,
459962,
},
["Maldición sedaumbría"] = {
459923,
},
["Zarpas segadoras"] = {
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
["Transportar tabla"] = {
459928,
},
["[DNT] Horde Mug"] = {
459929,
},
["Escáner GBBG"] = {
459930,
},
["Examinando la mugre"] = {
459935,
},
["Veneno de Terrallende"] = {
459939,
459941,
459954,
},
["Invocar motociclistas"] = {
459943,
},
["[DNT] Summon Bikers"] = {
459945,
},
["Paseo con mochila cohete"] = {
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
["Ventaja de flanqueador"] = {
459964,
},
["Cambiar disfraz: Kóbold"] = {
459965,
},
["Cambiar disfraz: General terráneo"] = {
459966,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Cambiar disfraz: Farolero"] = {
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
["¡Bum voyage!"] = {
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
["Sedante de kodo"] = {
459983,
},
["Kill Credit: Shipment Searched"] = {
459984,
},
["Sedante de demosaurio"] = {
459991,
},
["Llantas calientes"] = {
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
["Estandarte de rata de sentina"] = {
459996,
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
["Rompenucas G-99"] = {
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
["Cambiar disfraz: Kobismal"] = {
460019,
},
["Bilis agitada"] = {
460023,
},
["Cambio de disfraz: Héroe terráneo"] = {
460025,
},
["Cambiar disfraz: Skardyn"] = {
460029,
},
["Celebratory FX [DNT]"] = {
460030,
},
["(DNT) Kalecgos Arrives"] = {
460032,
},
["Enjambre de alfazaques"] = {
460034,
460047,
460048,
460050,
},
["Preguntar por satisfacción laboral"] = {
460037,
460042,
},
["Mantenimiento violento"] = {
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
["Recogiendo piqueta"] = {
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
["Acometida aérea"] = {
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
["Excavación de tragamonedas"] = {
460077,
1224373,
},
["AMP Test Spell 3 [DNT]"] = {
460079,
},
["Ranuras de minería"] = {
460080,
},
["Grímpola de leyenda desatada"] = {
460082,
},
["Grímpola de estratega desatado"] = {
460083,
},
["De verdad"] = {
460088,
460117,
},
["[DNT] AOE Snap"] = {
460089,
},
["[DNT] AOE Snapping"] = {
460090,
},
["Comprobar clasificación"] = {
460091,
},
["[DNT] Check Leaderboard"] = {
460093,
},
["Por la Horda"] = {
460095,
1277849,
},
["¡Maten todo lo que se mueva!"] = {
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
["Embate terrestre"] = {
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
["Llevar contenedor"] = {
460125,
468668,
469892,
},
["Dar pagaré"] = {
460131,
},
["Tesoro explosivo"] = {
460132,
},
["Devolver pagarés"] = {
460137,
460139,
460141,
1221439,
1221440,
},
["Enjambre de minas reptantes"] = {
460138,
},
["Disfraz de Khadgar"] = {
460147,
},
["¡Luchemos juntos!"] = {
460148,
},
["Deja eso"] = {
460149,
},
["Disfraz de Genn Cringris"] = {
460151,
},
["¡No puedes esconderte de mí!"] = {
460155,
},
["Arranque de puente"] = {
460156,
460158,
462314,
469974,
1213591,
},
["Mortero de P.E.M."] = {
460159,
460163,
460165,
460178,
},
["Disfraz de Gallywix"] = {
460166,
},
["¡Para que aprendan!"] = {
460167,
},
["Esta ciudad es mía"] = {
460168,
},
["¡Saluda a mi amiguito!"] = {
460169,
},
["Fila ganadora"] = {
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
["Puertasombra"] = {
460213,
460366,
460367,
460368,
460369,
460370,
460377,
461496,
461779,
462305,
462489,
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
["Distorsión sombría"] = {
460218,
},
["[DNT]Priory Murrpray Defeated B"] = {
460219,
},
["Important NPC [DNT]"] = {
460231,
},
["Arrastrado a la orilla"] = {
460233,
460236,
},
["[DNT] Summon Pit Crew"] = {
460237,
460238,
473643,
},
["Críacera de luz"] = {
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
["Polventoso"] = {
460251,
},
["<DNT> Invisible then Fade In [Earth]"] = {
460252,
},
["[DNT] Gain Review Cards"] = {
460253,
},
["Recuperar tarjetas para reseñas de restaurantes"] = {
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
["Recuperar tarjetas de restaurante"] = {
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
["Barrido de dragón naciente"] = {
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
["Recompensa de surcabismos"] = {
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
["Fragmentos expulsados"] = {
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
["Montar vehículo - Asiento 2 - Hierro Negro desde arriba"] = {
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
["Mota de paranoia alterada"] = {
460356,
460357,
463502,
},
["Degeneración del Vacío"] = {
460358,
460359,
},
["Evasión de salto arácnido"] = {
460361,
},
["Límites dimensionales"] = {
460378,
},
["Deflagración de escape"] = {
460386,
460388,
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
["Las reglas cambiaron"] = {
460410,
},
["¡Vuelvan por donde vinieron!"] = {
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
["Filo de telarañas inmovilizadoras"] = {
460425,
},
["[DNT] Beledar's Influence"] = {
460428,
},
["Aceite para máquinas"] = {
460429,
},
["Dissolve (DNT)"] = {
460434,
},
["[DNT] Found Scrapes"] = {
460437,
},
["¡Gran jugador!"] = {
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
["Campo electrizante"] = {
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
["Arrojar ingredientes"] = {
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
["M.E.J.O.R.A.R."] = {
460491,
},
["Escaneo de cumplimiento de seguridad de armas"] = {
460493,
},
["Carga de datos"] = {
460495,
},
["Sistema de Integridad Modular"] = {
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
["Golpe ladrón"] = {
460525,
},
["¡El horno los consumirá!"] = {
460526,
},
["[DNT] Maintenance"] = {
460528,
460617,
1304336,
},
["¿Es todo lo que pueden exhibir?"] = {
460530,
},
["Luz estelar dominada"] = {
460531,
},
["Arderán... ¡Todos ustedes ARDERÁN!"] = {
460532,
},
["Luz estelar agotada"] = {
460536,
},
["Disfraz de Gul'dan"] = {
460538,
},
["¡Libérame de estas pestes!"] = {
460539,
},
["Cambiar disfraz: Nerubiano"] = {
460540,
},
["Cambiar disfraz: Tecnóglota"] = {
460541,
},
["¡Que comience el fin del juego!"] = {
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
["Únanse todos bajo la Luz"] = {
460548,
},
["¡Muéstrense!"] = {
460549,
},
["Disfraz de Durotan"] = {
460552,
},
["[DNT] RP Chat Bubble on Turalyon"] = {
460554,
},
["¡Lok-narash!"] = {
460558,
},
["¡Hermano imprudente!"] = {
460559,
},
["Disfraz de Kael'thas"] = {
460563,
},
["Esto es pan comido"] = {
460564,
},
["Fue solo un contratiempo"] = {
460565,
},
["Disfraz de Arthas"] = {
460570,
},
["Hidromiel cinéreo tres veces más fuerte"] = {
460571,
460579,
460606,
},
["La Agonía de Escarcha está hambrienta..."] = {
460572,
},
["¿Cuánto podrán resistir?"] = {
460573,
},
["Se disipa la esperanza…"] = {
460574,
},
["Lince de batalla endurecido"] = {
460575,
},
["Disfraz de Tirion"] = {
460578,
},
["Debes convertirte en... la Crematoria..."] = {
460580,
},
["Ayuda... ayuda."] = {
460581,
},
["Hongo vil"] = {
460584,
},
["Disfraz del profesor Putricidio"] = {
460586,
},
["¡Excelentes noticias, amigos!"] = {
460588,
},
["¡Qué inesperado!"] = {
460589,
},
["Desperfecto mecánico"] = {
460603,
},
["Contrabando descuidado"] = {
460604,
},
["[DNT] Cosmetic - Drink In Chair"] = {
460611,
},
["Lanzamiento de zanahorias"] = {
460618,
},
["Disfraz de Garrosh Grito Infernal"] = {
460626,
},
["Nadie puede vencerme"] = {
460627,
},
["Yo soy su muerte"] = {
460628,
},
["[DNT] Kill Tracker Visual"] = {
460634,
},
["Disfraz de Chen Cerveza de Trueno"] = {
460644,
},
["¡Niños! ¡Compórtense!"] = {
460645,
},
["Ah. ¿Ya llegamos?"] = {
460646,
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
["Lanzamiento de gelibum"] = {
460668,
1214847,
1223814,
1239307,
},
["¡Gran badaBUM!"] = {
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
["Descarga a tierra de golpe de relámpago"] = {
460670,
},
["Debes detenerte"] = {
460681,
},
["Disfraz de Anduin Wrynn"] = {
460682,
},
["Invocar cuidador"] = {
460689,
},
["¡AYUDA!"] = {
460691,
},
["¡Este es el precio que pagarán!"] = {
460695,
},
["Marca de simulacro cósmico"] = {
460696,
},
["¡RETIRADA!"] = {
460701,
},
["Marca de simulacro cósmico (movimiento)"] = {
460702,
},
["¡Esto es demasiado!"] = {
460704,
},
["Disfraz de Baine Pezuña de Sangre"] = {
460705,
},
["Disfraz de Ebacuerno"] = {
460706,
},
["[DNT] Cover Summon Caretaker"] = {
460707,
},
["Deberíamos seguir avanzando"] = {
460708,
},
["¡Juntos acabaremos con tu oscuridad!"] = {
460709,
},
["Disfraz de Colmillosauro"] = {
460710,
},
["Somos la verdadera fuerza de Kalimdor"] = {
460711,
},
["Estoy muy viejo para estas tonterías"] = {
460712,
},
["Disfraz de Tyrande"] = {
460714,
},
["El enemigo conocerá nuestra furia"] = {
460715,
},
["Elune-adore"] = {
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
["Necesitaré mi martillo"] = {
460722,
},
["Eso no suena nada bien..."] = {
460723,
},
["Lucha por Azeroth"] = {
460729,
},
["¿Traes noticias?"] = {
460730,
},
["Disfraz de Bolvar"] = {
460731,
},
["Invocar lazopétreo"] = {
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
["Invocar tecnóglota"] = {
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
["Invocar devoto de Freya"] = {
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
["Temblor de cámara - Pequeño"] = {
460795,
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
["Botín descubierto"] = {
460818,
},
["[DNT] Cosmetic Aura - Blood Smash"] = {
460828,
460833,
},
["Viento estético"] = {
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
["Respiraderos de llamas"] = {
460903,
460904,
460916,
},
["Mitigador de distancias del banco de tropa"] = {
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
["Salir de la cronoleyenda"] = {
460937,
467538,
472432,
1271818,
1285819,
},
["[DNT] Data Bank"] = {
460943,
},
["Azerita de mina"] = {
460945,
460946,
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
["Omisión de campaña para subir de nivel"] = {
460971,
},
["Brillar"] = {
460972,
},
["Defensora liviana y confiable"] = {
460973,
460985,
},
["Disfraz de Theotar"] = {
460978,
},
["¿Te gustaría un poco de té?"] = {
460979,
},
["¡Qué grosería!"] = {
460980,
},
["Disfraz de Denathrius"] = {
460981,
},
["Risa ominosa"] = {
460982,
},
["A ver, ¿qué tenemos aquí?"] = {
460983,
},
["Anuncio de seguida de IA de bot"] = {
460984,
},
["Conjunto de acciones de clon"] = {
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
["Muy bien, terminemos con esto rápido"] = {
460997,
},
["[DNT] Teleport + Fade to Black"] = {
460998,
468192,
468307,
},
["¡Agh! Se me ensuciaron las botas. ¡Qué asco!"] = {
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
["En otra ocasión, quizá"] = {
461003,
},
["El tiempo apremia, adalid"] = {
461004,
},
["Disfraz de Kalecgos"] = {
461007,
},
["¡No morirás hoy!"] = {
461009,
},
["Cielos azules y vientos fuertes"] = {
461010,
},
["Estafa de piedra de hogar cálida - Al aceptarlo"] = {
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
["Controlando el elemental de agua"] = {
461016,
},
["Nodo de historia"] = {
461017,
},
["Nova de escarcha potenciada"] = {
461018,
},
["[DNT] Skip NO - Brann Response"] = {
461023,
},
["Géiser de burbujas/Acumulador de reliquias"] = {
461024,
},
["[DNT] Skip YES - Brann Response"] = {
461025,
},
["(DNT) Summon Raging Gemsplitter"] = {
461026,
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
["Contemplación silenciosa"] = {
461063,
},
["Vela de operadores"] = {
461066,
},
["¡Fraude detectado!"] = {
461068,
464776,
},
["Recompensa: Rayo y llama"] = {
461083,
464772,
},
["Recompensa: Rayo y bomba"] = {
461091,
464801,
},
["Disfraz de Jaina"] = {
461094,
},
["Se lo han buscado"] = {
461095,
},
["Géiser de burbujas"] = {
461096,
},
["Recompensa: Moneda y rayo"] = {
461101,
464809,
},
["El favor de los dioses antiguos"] = {
461112,
},
["El Puente Pendulante"] = {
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
["Acumulador de reliquias"] = {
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
["Lente de enfoque elemental"] = {
461177,
461180,
461185,
461190,
461191,
461192,
461193,
},
["Comenzar hechizo de fase 2"] = {
461194,
},
["Comenzar hechizo de fase 3"] = {
461195,
},
["Anub'arash energiza P2"] = {
461198,
},
["[DNT]11.0 Battle Pet Items and Unlock"] = {
461199,
},
["Hilamadejas Takazj energiza P2"] = {
461200,
},
["Hilamadejas Takazj energiza primera vuelta de P3"] = {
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
["Anub'arash energiza P3"] = {
461212,
},
["Hilamadejas Takazj energiza segunda vuelta de P3"] = {
461213,
},
["[TEMPLATE] UI Event Toast"] = {
461222,
},
["Light (DNT)"] = {
461234,
},
["Invocar surgimiento"] = {
461236,
},
["Surgimiento de arañuelo feroz"] = {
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
["Tormenta mental"] = {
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
},
["La verdad prevalece"] = {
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
["Librar"] = {
461278,
},
["Carrying Towels [DNT]"] = {
461286,
1304326,
},
["Emote Kneel Proto Ram [DNT]"] = {
461296,
},
["Llevando chatarra"] = {
461310,
},
["Recolector de chatarra"] = {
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
["Conjunto: Vestiduras de némesis eternas"] = {
461365,
},
["Conjunto: Armadura de sentencia eterna"] = {
461366,
},
["Conjunto: Armadura colmillo de sangre eterna"] = {
461367,
},
["Conjunto: Equipo de batalla de cólera eterno"] = {
461369,
},
["Conjunto: Equipo de batalla de acólito augusto eterno"] = {
461370,
},
["Conjunto: Armadura eterna del Guardián de la Tierra"] = {
461371,
},
["Conjunto: Armadura eterna de acechadragón"] = {
461372,
},
["Conjunto: Armadura de las diez tormentas eternas"] = {
461374,
},
["Conjunto: Vestimentas de trascendencia eternas"] = {
461375,
},
["Conjunto: Atavío viento abisal eterno"] = {
461376,
},
["Conjunto: Armadura de Tempestira eterna"] = {
461377,
},
["Conjunto: Armadura eterna de acechador abisal"] = {
461378,
},
["Conjunto: Armadura eterna de jinete pálido"] = {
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
["Panfleto anti-Gallywix"] = {
461431,
},
["(DNT) Items Placed Kill Credit"] = {
461435,
},
["KC: Habla con Dentija"] = {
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
["Leer panfleto"] = {
461448,
},
["(DNT) Toss Spanner Credit"] = {
461449,
},
["(DNT) Toss Bolts Credit"] = {
461450,
},
["Rubí de lumbre"] = {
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
["Recomposición de energía"] = {
461457,
},
["Entrega de calor"] = {
461460,
},
["Objeto comprado"] = {
461462,
},
["Conditioned Kneel [DNT]"] = {
461468,
},
["Escape explosivo"] = {
461472,
461473,
},
["Basura rodante"] = {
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
["La oración de Nola"] = {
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
["Esporas champinutas"] = {
461488,
},
["Recoger bomba"] = {
461494,
},
["Recoger baliza de Mano de Gob"] = {
461495,
},
["Recoger Tesla"] = {
461497,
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
["Pila de basura"] = {
461545,
464850,
464859,
},
["Quita de armamento"] = {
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
["No pierdas la esperanza"] = {
461557,
},
["¿Crees que tengo una energía maternal?"] = {
461558,
},
["¿No te das cuenta?"] = {
461560,
},
["Disfraz de Sylvanas"] = {
461561,
},
["Qué conveniente"] = {
461562,
},
["La Alianza se arrodillará ante nosotros"] = {
461563,
},
["Alyx Zone [DNT]"] = {
461568,
},
["[DNT] Achievement Dummy"] = {
461573,
},
["Embate supurante"] = {
461577,
461842,
461923,
461989,
1263399,
},
["Control de tráfico aéreo nerubiano"] = {
461583,
},
["Bendición de terranato"] = {
461584,
461589,
},
["Corpse Catcher Teleport [DNT]"] = {
461585,
},
["Corpse Catcher Trigger [DNT]"] = {
461586,
},
["Ah, mi leal adalid"] = {
461592,
},
["Siempre doy en el blanco"] = {
461593,
},
["Mix Noggenfogger Deluxe Convo [DNT]"] = {
461595,
},
["Pudieron escapar"] = {
461597,
},
["Sé qué debo hacer"] = {
461599,
},
["Catalogación completa"] = {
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
["Levantar aliado"] = {
461621,
},
["Batalla dura"] = {
461639,
},
["Sanación natural"] = {
461703,
},
["(DNT) Summon Jazz Mokkitz"] = {
461732,
},
["[DNT] Despawn Enzo"] = {
461745,
},
["Varitatralladora"] = {
461757,
461759,
461774,
},
["R.P.G.G."] = {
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
["Ofrecer lujo de Tragonublo"] = {
461823,
},
["Comprobador de bombas de telaraña"] = {
461832,
},
["(DNT) De-Summon QG Jazz"] = {
461835,
},
["[DNT] Whispers of Xal'atath"] = {
461837,
},
["Aturdimiento fásico"] = {
461838,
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
["Pacto de Xal'atath"] = {
461870,
},
["[DNT] Summon Ooze"] = {
461871,
},
["Transfusión supurante"] = {
461876,
},
["¡Disparar saeta!"] = {
461883,
461912,
},
["Ocupar balista"] = {
461887,
},
["La forja de un pacto"] = {
461898,
},
["Credit Validation [DNT]"] = {
461901,
462651,
},
["Sombreado"] = {
461908,
},
["[DNT]Xal'atath Timer Failed"] = {
461909,
},
["Cargada"] = {
461911,
},
["Invocar saeta cáustica"] = {
461915,
},
["Pacto de Xal'atath: Ascendiente"] = {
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
["Invocación de saeta de trocescarcha"] = {
461954,
},
["Invocación de saeta con púas"] = {
461955,
},
["Saeta cáustica"] = {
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
["Disfraz adecuado"] = {
461967,
},
["Cancelar Desaparecer + Aparecer (Hasta cancelarlo)"] = {
461969,
},
["[DNT]Xal'Atath Dissolve Out"] = {
461979,
461988,
},
["Contrato de tropa"] = {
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
["Chispa de legados"] = {
462005,
},
["Saeta de trocescarcha"] = {
462006,
462016,
462025,
471179,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Saeta con púas"] = {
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
["Vara de piedra nula rúnica"] = {
462040,
},
["Calabozo"] = {
462046,
1242420,
},
["Cosmetic Zaps [DNT]"] = {
462047,
},
["Guijarro de marea oscura"] = {
462051,
462060,
},
["Roca feliz"] = {
462052,
},
["Kill Credit: Queen Ansurek"] = {
462054,
},
["Vela de chispa solar"] = {
462056,
462057,
},
["Caballero de la muerte de sangre"] = {
462061,
1256916,
},
["Caballero de la muerte"] = {
462062,
},
["Caballero de la muerte de escarcha"] = {
462063,
1256915,
},
["Caballero de la muerte profano"] = {
462064,
1256918,
},
["Cazador de demonios de caos"] = {
462066,
1256955,
},
["Cazador de demonios de venganza"] = {
462067,
1256959,
},
["Cazador con maestría de bestias"] = {
462079,
1256939,
},
["Mago de fuego"] = {
462085,
1256911,
},
["Mago de escarcha"] = {
462086,
1256913,
1285457,
},
["Sacerdote de las sombras"] = {
462101,
1256905,
},
["Vela quemainsectos"] = {
462120,
462124,
},
["Cultivo de micobrote burbujeante"] = {
462121,
},
["Polvo de pétalos"] = {
462122,
},
["Luz sofocada"] = {
462129,
},
["Canalización de rodillas"] = {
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
["Primera víctima"] = {
462151,
},
["Pulir el movimiento"] = {
462152,
},
["Usar piedra de salud"] = {
462156,
},
["Grant Healthstone [DNT]"] = {
462157,
},
["Semblante terrible"] = {
462158,
462159,
},
["Roca embarrada"] = {
462169,
},
["Invocación decretada"] = {
462170,
},
["[DNT] Cover Summon Ordained"] = {
462171,
},
["Mejor amigo"] = {
462172,
462173,
},
["Especial de sushi abundante"] = {
462211,
},
["Festín del día divino abundante"] = {
462212,
},
["Festín de la mascarada de medianoche abundante"] = {
462213,
},
["Llama de las sombras ardiente"] = {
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
["Esputo corrosivo"] = {
462231,
462232,
462233,
1240565,
1240566,
1240567,
},
["Arremetida intempestiva"] = {
462234,
462235,
462236,
462237,
},
["Eviscerar (Golpe de gracia)"] = {
462241,
462242,
462243,
462244,
462247,
462248,
},
["Secreción de sangre"] = {
462267,
463897,
464604,
464605,
464610,
464612,
464615,
464616,
},
["Transportando saeta cáustica"] = {
462269,
},
["Transportando saeta de trocescarcha"] = {
462270,
},
["Transportando saeta con púas"] = {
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
464217,
464221,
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
["La Inmaterialidad"] = {
462306,
},
["Buscando sobrevivientes"] = {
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
["Filtración"] = {
462327,
462332,
468485,
},
["Corriente pequeña"] = {
462336,
},
["Marea pequeña"] = {
462338,
},
["[DNT] Finale Client Scene - will watch cutscene kill credit"] = {
462339,
},
["Aro de Cyrce"] = {
462342,
468666,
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
["Grillete con bomba"] = {
462347,
462436,
462437,
462451,
},
["Otorgar caldero forjacristal"] = {
462350,
},
["Magma enturbiado"] = {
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
["Nerub-ar Finery Catchup"] = {
462389,
462390,
},
["[DNT] Kill Credit - Progress Bar"] = {
462406,
464959,
465103,
465257,
},
["Poción para comprender a las ratas"] = {
462407,
},
["Runas antiguas"] = {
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
["Cofre de suministros de rata de sentina"] = {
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
["Abundante"] = {
462453,
462939,
462940,
470387,
1238103,
1239024,
1246779,
1279394,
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
["Emprender S.A."] = {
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
["Energía de hierro imbuida"] = {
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
["Rezo oscuro"] = {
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
},
["Cancel Rats Transform [DNT]"] = {
462524,
},
["Citrino de reina de la guerra rugiente"] = {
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
["Citrino bárdico de viejo lobo de mar"] = {
462531,
462959,
},
["Citrino de boca de tormenta"] = {
462532,
462958,
468422,
},
["Citrino rúnico de vientocantor"] = {
462534,
465963,
},
["Citrino rúnico de morafosas"] = {
462535,
465962,
},
["Citrino rúnico de portador de tormentas"] = {
462536,
465961,
},
["Citrino de sobrestante submarino"] = {
462538,
462953,
},
["Citrino de marinero de borrascas"] = {
462539,
462952,
},
["Citrino crepitante de señor del trueno"] = {
462540,
462951,
},
["Ruptura cósmica"] = {
462541,
462552,
462554,
462558,
462562,
462578,
462579,
},
["No Combat Despawn"] = {
462544,
},
["[DNT] Can Start Q05 Conversation"] = {
462550,
},
["Saetas cáusticas"] = {
462551,
},
["[DNT] Start Q05 Conversation"] = {
462557,
},
["11.1 - LS03 - Ping Humphrey for Rat Transform Conv [DNT]"] = {
462559,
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
["Anteojos aracnófilos"] = {
462576,
},
["Agua blanca"] = {
462587,
},
["Escala de modificación 80%"] = {
462591,
},
["Escala de modificación 60%"] = {
462592,
},
["Cuasiexperto Minaoro"] = {
462595,
},
["[DNT] In RP Combat"] = {
462597,
},
["Breakable WA2HIdle"] = {
462601,
},
["Escala de modificación 20%"] = {
462602,
},
["[DNT] Arena Leash Trigger"] = {
462604,
},
["11.1 - LS03 - Ping Objective Rat for Quest Complete [DNT]"] = {
462606,
},
["Saetas con púas"] = {
462607,
},
["Saetas de trocescarcha"] = {
462608,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["¡Pez, a mí!"] = {
462612,
},
["Puede cargar balista"] = {
462613,
},
["Signal Flare Cosmetic"] = {
462616,
},
["Portal a Lunargenta"] = {
462618,
1234255,
1258128,
1262778,
1278017,
1286187,
},
["¡Libéeeerate!"] = {
462624,
},
["Tirar del portal"] = {
462625,
462731,
},
["Reduce Size - Cosmetic - Kevin Is Hungry"] = {
462626,
},
["RP Chat Bubble on Moira (MMD)"] = {
462629,
},
["Brocheta de salchicha"] = {
462641,
},
["Envuelto en oscuridad"] = {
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
["Vinculación con el Vacío"] = {
462661,
},
["[DNT]Shield"] = {
462662,
1279221,
},
["[DNT]Despawn Explosion"] = {
462669,
},
["Pacto de Xal'atath: Unida al Vacío"] = {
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
["Agarrar cera"] = {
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
["Llamar a Mechita"] = {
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
["Conectar con Azeroth"] = {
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
["Filón de cera rico"] = {
462732,
462738,
462749,
462751,
},
["Mechita"] = {
462733,
},
["Fragilidad"] = {
462734,
1284019,
1284469,
1284474,
1288765,
1288767,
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
["Invocarrayos"] = {
462742,
462757,
462760,
},
["Enjambre skardyn"] = {
462743,
},
["Alice Grillspark Name [DNT]"] = {
462745,
},
["Frecuencias enfurecedoras"] = {
462747,
},
["Piedra y roca"] = {
462756,
462809,
462924,
},
["Frío atrapante"] = {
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
["Rayo topográfico"] = {
462770,
462771,
462776,
},
["Torreta defensiva defectuosa"] = {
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
["Choque y huida"] = {
462784,
462797,
1219716,
},
["Aire ascendente"] = {
462791,
},
["Poderes imbuidos mejorados"] = {
462796,
},
["Send Event (DNT)"] = {
462798,
1236997,
1240346,
},
["Disipar Polimorfia"] = {
462801,
},
["Create Kaja Can [DNT]"] = {
462805,
},
["Supremacía del Visir"] = {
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
["Baluarte del General"] = {
462821,
462823,
},
["Caparazón hendido"] = {
462822,
},
["Breakable WAGuardStand 02"] = {
462825,
},
["0.x.x - Quest - Template - Uproot Interact (Copy Me) [DNT]"] = {
462829,
},
["Escudo del Señor del Fuego"] = {
462836,
},
["Cosmetic - WABound02 (With Shackles) Breakable"] = {
462837,
},
["Fusión de elementos"] = {
462840,
},
["Barrera de la madre de linaje"] = {
462842,
},
["Baluarte del Rey Exánime"] = {
462849,
},
["Unidos por el destino"] = {
462852,
462855,
},
["Abrasacielos"] = {
462854,
465660,
465661,
},
["Tiro aleatorio"] = {
462859,
},
["Condensador de relámpagos"] = {
462862,
},
["Unidad elemental"] = {
462866,
},
["Elementos eternos"] = {
462867,
},
["Arcas de la reina"] = {
462874,
},
["Abandon Titan Contaiment [DNT]"] = {
462876,
},
["Invocar a Crog, el Apuesto"] = {
462878,
},
["Crog, el Apuesto"] = {
462880,
},
["Enredo arcano"] = {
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
["Crear fortaleza: artefacto, Alianza"] = {
462919,
},
["Crear fortaleza: artefacto, Horda"] = {
462920,
},
["[DNT] Medpack"] = {
462930,
},
["Arrojar botiquín"] = {
462931,
},
["Aracnoforma"] = {
462934,
},
["Mantenimiento de rutina"] = {
462936,
462938,
},
["Gizmo, el Puro"] = {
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
["Corazón fundido"] = {
462968,
463115,
463130,
463149,
},
["Golpe gigante"] = {
462974,
466824,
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
["Depósito ceroso"] = {
463015,
463016,
463017,
463018,
463019,
463020,
463023,
},
["Ya obtuvo la recompensa normal"] = {
463021,
},
["Grrloc titánico"] = {
463025,
},
["Kill Credit to Party [DNT]"] = {
463046,
},
["Kill Credit to Self [DNT]"] = {
463047,
},
["Golpe bramante"] = {
463052,
},
["Granada de fragmentos de acero"] = {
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
["Motas del alma del mundo"] = {
463076,
463089,
},
["Parrlok"] = {
463079,
},
["Arremetida sacudetierra"] = {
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
["[DNT] Find Friend"] = {
463106,
463107,
},
["Cola de lanzamiento: Reliquia de Uldum"] = {
463114,
},
["Tempestad de llamas frías"] = {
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
["Tirón de correa"] = {
463153,
},
["Excavación kaheti"] = {
463166,
},
["Flotando"] = {
463167,
465638,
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
["Embestida de venado"] = {
463176,
},
["(DNT) Mana Bomb Puzzle Solved"] = {
463180,
},
["Rebote llameante"] = {
463182,
463183,
},
["Bombardeo en masa"] = {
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
["Protección neblinosa"] = {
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
["Astillado"] = {
463227,
1241149,
},
["Caminata acuática"] = {
463229,
463231,
1216701,
},
["Cola de lanzamiento: Arnés de batalla de Grifadin"] = {
463234,
},
["(DNT) Kill credit: Artifacts Destroyed"] = {
463235,
},
["Resguardo neblinoso"] = {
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
["Major Ability CDR"] = {
463240,
463241,
},
["Entusiasbot 9000"] = {
463242,
},
["Impulso de vapor"] = {
463243,
463246,
},
["Relajabot 9000"] = {
463251,
},
["Ayudar a Orweyna"] = {
463259,
463260,
463279,
463280,
463281,
463282,
463283,
463284,
463421,
1219529,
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
["Desbloquear pactos"] = {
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
["Vitalidad probable"] = {
463329,
},
["Ritual de Orweyna"] = {
463333,
463340,
},
["Habilidad: Crisálida tejida"] = {
463343,
},
["Rumores urbanos"] = {
463344,
463372,
463385,
},
["Feromonas: Escondrijos Elevados"] = {
463345,
463386,
},
["Tesoros: Alijos de orfaraña"] = {
463346,
},
["[DNT]Cancel Orweyna Summon Aura"] = {
463347,
},
["El pedido de la Tejedora"] = {
463348,
},
["La notoriedad da sus frutos"] = {
463349,
463378,
463390,
},
["Objetivo de IA encontrado"] = {
463350,
},
["Sobrecarga tempestuosa"] = {
463351,
},
["Beneficio de mundo: Prodigio de la Tejedora"] = {
463354,
},
["El legado de la Tejedora"] = {
463355,
},
["Montura: Infrarreptador de la viuda"] = {
463358,
},
["Título: Cantaseda"] = {
463359,
},
["Hilo cortado de la maestra espía"] = {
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
["Test Marker"] = {
463370,
},
["Habilidad: Artillería pesada"] = {
463371,
},
["Feromonas: Los Entramados"] = {
463374,
},
["Tesoros: Monumentos olvidados"] = {
463375,
},
["Orden del General"] = {
463376,
},
["Beneficio de mundo: Falange del General"] = {
463377,
},
["Beneficio de mundo: Baluarte del General"] = {
463379,
},
["La convicción del general"] = {
463380,
},
["Montura: Infrarreptador de legado"] = {
463381,
},
["Título: Anub"] = {
463382,
},
["Hilo cortado del señor de la cripta"] = {
463383,
463497,
},
["Habilidad: Mejunje inestable"] = {
463384,
},
["Tesoros: Excavaciones kaheti"] = {
463387,
},
["La petición del Visir"] = {
463388,
},
["Beneficio de mundo: Astucia del Visir"] = {
463389,
},
["Beneficio de mundo: Supremacía del Visir"] = {
463391,
},
["La determinación del Visir"] = {
463392,
},
["Montura: Infrarreptador de la corte real"] = {
463393,
},
["Título: Mano del Visir"] = {
463394,
},
["Hilo cortado del ejecutor"] = {
463395,
463498,
},
["[DNT] Zone Aura: Data Clean Up"] = {
463401,
468567,
1217006,
},
["Resucitador de rocas"] = {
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
["Pegote de escarcha"] = {
463418,
463419,
463420,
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
["Cúspide de entropía"] = {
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
["Último fulgor"] = {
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
["Piedra de hogar del hilo notorio"] = {
463481,
},
["Gorro de navegante de recuerdo"] = {
463483,
},
["[DNT] Gray Exclamation"] = {
463485,
},
["Cancel Aura - All Props (DNT)"] = {
463494,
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
["Paquete del mapa de rumores"] = {
463514,
},
["Mapa de tesoros de pacto"] = {
463516,
},
["Paquete del mapa de tesoros"] = {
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
["¡Pisoteada!"] = {
463539,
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
["Interferencia arcana"] = {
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
["Veneno coalescente"] = {
463602,
463603,
1282403,
1282408,
1299781,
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
["Subir de nivel"] = {
463622,
1293923,
1298939,
1319504,
1319506,
1333369,
1333371,
1333376,
},
["Invocar piedritas inquietas"] = {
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
["Derribar la estatua ostentosa"] = {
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
["Tesoro del General"] = {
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
["Tesoro del Visir"] = {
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
["¡Derríbenla!"] = {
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
["Detección de mina - Emerger"] = {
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
["Gafas con ojos estrellados"] = {
463749,
},
["[DNT] NPC Cast Cosmetic - Transform"] = {
463751,
},
["Ataque eólico"] = {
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
["Pacto de Xal'atath: Olvido"] = {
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
["Azote de relámpagos"] = {
463798,
466178,
1217918,
1217933,
},
["Descarga electrocutadora"] = {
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
["Charco químico"] = {
463831,
464473,
464489,
},
["Salva de repiqueteo atronador"] = {
463840,
463900,
463909,
463910,
463912,
463913,
466224,
474322,
},
["Atracción mortífera"] = {
463847,
463848,
463849,
464609,
},
["Ultravelocidad de gólem"] = {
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
["Sostener pistola de rayos"] = {
463882,
},
["[DNT] Anima Echo"] = {
463885,
},
["Techo desmoronado"] = {
463891,
},
["Chispa de sobrecarga"] = {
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
["Prueba de taladro"] = {
463922,
},
["Elección de cronoleyenda"] = {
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
["Comenzar Xal'atath"] = {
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
["Volver con Cromi"] = {
463934,
463935,
463937,
463938,
472149,
},
["Feromonas sagaces de Dedal"] = {
463940,
463954,
},
["[DNT] Teleport to Tirisfal"] = {
463941,
473061,
},
["Cronoleyenda"] = {
463943,
467444,
467445,
1216497,
},
["Liberar vapor"] = {
463949,
},
["Parcialmente encogido"] = {
463950,
},
["[DNT] Orweyna Transform to Bat"] = {
463953,
},
["Pegote de fuego"] = {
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
["¡Buu!"] = {
463976,
463978,
463979,
},
["[DNT] Teleport to Nyalotha"] = {
463980,
473065,
},
["Responder al llamado"] = {
463984,
1232933,
1290448,
},
["Llorar"] = {
463987,
463989,
463991,
},
["Fuga"] = {
463988,
470910,
1307374,
1307378,
1307380,
1307381,
},
["[DNT] Scenario - On Added"] = {
463990,
},
["Negación distribuida"] = {
463992,
464030,
},
["Paquete perdido"] = {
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
["Observación de A.V.E."] = {
464032,
464039,
},
["Fungal Footpads (DNT)"] = {
464033,
},
["Escaneo en curso"] = {
464034,
464042,
},
["Tiempo fragmentado"] = {
464041,
464115,
},
["Hechizo Las cosas buenas completo"] = {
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
["Cuchillada de Rubenstein"] = {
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
["Lanzar hamburguesa"] = {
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
["Ayudar a Joel Ardecohete"] = {
464104,
},
["Ayudar a Cole Ardecohete"] = {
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
["Contaminación sonora"] = {
464120,
465570,
465573,
465795,
1216986,
1221226,
1221236,
},
["Aturdimiento en fase"] = {
464121,
},
["Mandiexplosión"] = {
464140,
465114,
469452,
},
["Opalcreg on accept"] = {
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
["Paquete del mapa de tesoros de pacto"] = {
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
["Ray Gun Explodes Knockbback (DNT)"] = {
464219,
},
["Corazón Oscuro"] = {
464235,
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
["Quintained"] = {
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
["Arsenal: Emblemas del reino"] = {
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
["Justa de baba"] = {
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
["Palabra de poder: respiro"] = {
464344,
},
["Abrir portales de las Tierras de Fuego"] = {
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
["Invocar propagador de incendios"] = {
464380,
464381,
470247,
},
["Impacto explosivo"] = {
464382,
464918,
1215025,
1215026,
1215042,
},
["Granada de ráfaga de fuego"] = {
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
["Llama de vigilante"] = {
464417,
},
["Highlight Aura (DNT)"] = {
464419,
},
["Aura mandante"] = {
464425,
464426,
},
["Línea de disparo"] = {
464431,
466658,
466663,
467419,
467423,
469940,
469943,
469944,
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
["Montón de basura pequeño"] = {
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
["Símbolo de rayo"] = {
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
["Languidez congelante"] = {
464502,
464510,
},
["[DNT] A Winner Is You"] = {
464511,
},
["Perjuicio explosivo"] = {
464514,
},
["Tinnitus"] = {
464518,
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
["Drenar escupitajo"] = {
464523,
464526,
},
["KC: Polish Treasure [DNT]"] = {
464524,
},
["Aura abrasadora"] = {
464532,
},
["El estandarte del General"] = {
464533,
},
["[DNT]Ping Lumberjack"] = {
464535,
},
["Catalyst Widget (DNT)"] = {
464537,
},
["Desafío de combate"] = {
464539,
465131,
465134,
1214484,
1214496,
1230946,
1230947,
1254103,
},
["Portal a Isla de Mecalópolis"] = {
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
["Victoria en el combate"] = {
464544,
},
["Símbolo negativo"] = {
464549,
},
["Vehicle Ride - Fade to Black [DNT]"] = {
464550,
1217491,
},
["Ray Gun Explodes Visual (DNT)"] = {
464551,
},
["Muerte eléctrica"] = {
464552,
},
["Scatter Items Visual Spanner (DNT)"] = {
464553,
},
["Ícono de rayo"] = {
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
["Cepillar"] = {
464561,
},
["[DNT] Clear Hint Credit - Day 2"] = {
464562,
},
["Controla a los muertos"] = {
464563,
464564,
464565,
464566,
464567,
464568,
464569,
},
["Tajo de pie"] = {
464570,
},
["Dance Aura (DNT)"] = {
464578,
},
["Hobgoblin Kaja Hold [DNT]"] = {
464580,
},
["Trabucazo"] = {
464581,
},
["Trizaolas goblin poco confiable"] = {
464582,
},
["Spotlight [DNT]"] = {
464583,
},
["Nube de sonido"] = {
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
["Carga de lanza"] = {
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
["Lanzar nota"] = {
464632,
},
["Incienso espiritual"] = {
464634,
},
["Llevar bomba"] = {
464637,
},
["Toxina persistente"] = {
464643,
464646,
},
["Hidroestallido contundente"] = {
464647,
},
["Carretes giratorios"] = {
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
["Pausa para efecto"] = {
464649,
},
["Reanudar"] = {
464652,
},
["Carretes de llama"] = {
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
["Carretes de rayo"] = {
464668,
},
["Carretes de moneda"] = {
464670,
},
["Carretes de bomba"] = {
464671,
},
["Chillido desafiante"] = {
464672,
},
["Carretes negativos"] = {
464674,
},
["Bakar Pup Summon [DNT]"] = {
464676,
469916,
},
["Carretes iracundos"] = {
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
["Gólems desconectados"] = {
464699,
},
["Globo aerostático"] = {
464704,
464706,
},
["Boleto dorado"] = {
464705,
},
["Reset the Wheels"] = {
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
["Gusarín"] = {
464721,
},
["Skedgit Ceniestallidos"] = {
464722,
},
["Ethereal Teleport Out [DNT]"] = {
464724,
},
["Afilar púas"] = {
464739,
},
["[DNT] Crystal Fragment"] = {
464740,
},
["Start the Wheels"] = {
464742,
},
["Corte ruin"] = {
464744,
},
["Clear the Wheels"] = {
464745,
},
["Tirar de la pala"] = {
464747,
468227,
468230,
},
["[DNT] Echo Trail Aura"] = {
464751,
},
["Caída lenta de Gusarín"] = {
464752,
468262,
},
["Arenga de tripulación"] = {
464753,
},
["Escuadrón - Desactivado"] = {
464754,
},
["Escuadrón - Activado"] = {
464755,
},
["Bramido siniestro"] = {
464757,
},
["Acompañante de vuelo"] = {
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
["Abrir portal de las Tierras de Fuego"] = {
464775,
},
["Potenciar aro de Cyrce"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Radiación persistente"] = {
464799,
464800,
},
["Aceptar golpe letal"] = {
464807,
464813,
},
["Branq'el"] = {
464808,
},
["Realizar golpe letal"] = {
464811,
464952,
464979,
468504,
468596,
},
["Fuganeta de Minaoro"] = {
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
["Pinza cortante"] = {
464825,
},
["Montón de basura grande"] = {
464826,
466006,
},
["E.D.N.A. derrotada"] = {
464827,
},
["[DNT] Grant Quest from Gossip"] = {
464830,
},
["Gallyficha pulida"] = {
464833,
},
["Gallyficha oxidada"] = {
464834,
},
["Gallyficha dorada"] = {
464835,
},
["Gallyficha engrasada"] = {
464836,
},
["Gallyficha sangrienta"] = {
464837,
},
["Root [DNT]"] = {
464838,
1239344,
1270519,
},
["Autoexplosión"] = {
464840,
466294,
},
["Jinete mechaoscura"] = {
464843,
464845,
1219508,
1219509,
},
["Meca de persecución mechaoscura"] = {
464844,
464846,
},
["Mirar atrás"] = {
464848,
},
["Mirar adelante"] = {
464849,
470961,
470962,
},
["Montón de basura"] = {
464853,
464854,
464856,
},
["[DNT] Doomsplosive"] = {
464857,
},
["Mortexplosivo desechado"] = {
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
["Trozacorazones imbuido de sangre"] = {
464870,
464871,
},
["Invocar acechadores nefastos"] = {
464874,
464880,
464881,
474397,
474398,
474399,
},
["Bombas artificiales"] = {
464875,
},
["Goblin Drink  KajaCola [DNT]"] = {
464878,
},
["Ampliador neural"] = {
464886,
},
["Muro de telaraña"] = {
464897,
},
["Goblin Sign hold [DNT]"] = {
464899,
},
["[DNT] Grip"] = {
464914,
},
["Lantha Natoumbría"] = {
464927,
},
["Golpe tenebroso"] = {
464928,
},
["Corriente potenciadora"] = {
464934,
},
["En funcionamiento"] = {
464940,
},
["Desplazamiento cristalino"] = {
464953,
},
["[DNT] Complete Quest Nearby"] = {
464954,
},
["Suplicar bendición"] = {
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
["Corriente miasmática"] = {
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
["Efluvio maléfico"] = {
464984,
},
["Enviar"] = {
464985,
464986,
},
["Pulso distorsionador"] = {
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
["El Buscafortunas"] = {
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
["Pacto de Xal'atath: Devorar"] = {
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
["Dale el golpe"] = {
465055,
465058,
},
["Sacudón de magma"] = {
465065,
465067,
465068,
465321,
},
["Marca de hierro"] = {
465070,
},
["Azote pulverizador"] = {
465071,
465102,
},
["Lluvia de magma"] = {
465072,
465073,
465074,
465329,
},
["Invocar guardia imperial"] = {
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
["Invocar destructor guardia de fuego"] = {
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
466715,
},
["Rata en un pincho"] = {
465125,
},
["Raza aliada terránea"] = {
465129,
},
["Oleada ardiente"] = {
465130,
465446,
465466,
465467,
470223,
470301,
471694,
1222312,
},
["Rata en un pincho largo"] = {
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
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay -Longer Range"] = {
465145,
},
["Plantando cebo..."] = {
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
["Arrojar dispositivo reductor"] = {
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
["Vapuleo doloroso"] = {
465166,
465168,
465174,
465177,
465189,
465272,
1241058,
},
["[DNT]Drill Captain Say Random"] = {
465169,
},
["Graviarma goblin"] = {
465170,
465171,
},
["Show abrasador"] = {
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
["Prisa de jabalí"] = {
465186,
465188,
},
["Atadura de sangre"] = {
465190,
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
["Súplica al Señor del Fuego"] = {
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
["Bolabombas"] = {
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
["Babum sónico"] = {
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
["Pesadez gravitatoria"] = {
465245,
465291,
465293,
},
["Tajo de pierna"] = {
465247,
},
["Rejuvenecimiento sanguíneo"] = {
465249,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
465253,
},
["Presentarte ante Monte Gazlowe"] = {
465254,
},
["Presentarte ante Pimpollo"] = {
465255,
465409,
1223616,
},
["Fundación 1 - Aura de aparición"] = {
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
["Sombra de lanzamiento de pelota"] = {
465281,
},
["Buscando contrabando"] = {
465282,
},
["Objetivo de pelota"] = {
465285,
},
["[DNT] Summon Crab"] = {
465288,
},
["¡Atrápala!"] = {
465297,
},
["[DNT] Summon Gnome"] = {
465299,
},
["[DNT] Clean-Up Bikes"] = {
465300,
},
["¡Dejaste caer la pelota!"] = {
465302,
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
["Jugar a la pelota"] = {
465312,
473391,
1217088,
},
["Calor hipercaliente"] = {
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
["Deceso sangriento"] = {
465343,
1310571,
},
["[DNT] Jump Up"] = {
465345,
},
["Clasificado"] = {
465346,
1218180,
},
["Maintain Summon - Jojo [DNT]"] = {
465348,
465349,
465350,
},
["En punto de reaparición"] = {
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
["Aplastamiento"] = {
465374,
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
["Cinta reshii"] = {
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
["Debilidad de cristal"] = {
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
["Máquinas vinculadas"] = {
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
["Armadura definitiva Mk II"] = {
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
["Paleando basura"] = {
465460,
465465,
},
["C.H.A.T.A.R.R.A. iniciado"] = {
465473,
},
["Devolviendo los objetos valiosos..."] = {
465475,
},
["[DNT]Cower Aura"] = {
465476,
467104,
},
["Muerte de maestro de canes"] = {
465477,
},
["[DNT]Ping Alveria to Fight"] = {
465479,
466645,
},
["[DNT] Riding the Bike"] = {
465480,
},
["Bien alimentada"] = {
465481,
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
["Arsenal: Emblemas dorados del reino"] = {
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
["Preparar putter"] = {
465523,
},
["Observación intensa"] = {
465524,
},
["Caja de caddie"] = {
465527,
},
["Lluvia marchitante"] = {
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
["Despejar el papeleo"] = {
465543,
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
["Contribuir a Foso Tembloroso"] = {
465565,
465578,
},
["[DNT] Marty Throws Deed"] = {
465566,
},
["Goblin Eat Hot Dog [DNT]"] = {
465569,
},
["Contribuir al Drenaje"] = {
465572,
465669,
},
["Contribuir a la Guarida Inundada"] = {
465574,
465671,
},
["Hoyo en uno"] = {
465577,
465579,
},
["Pago en cuotas"] = {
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
["Gran premio explosivo"] = {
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
["Corriente de batería"] = {
465604,
},
["Destroy Item [DNT]"] = {
465613,
},
["Disparo de frenado"] = {
465615,
1218635,
},
["Título de la celebración bronce: Excursionista de Colinas Pardas"] = {
465629,
},
["Título de la celebración bronce: Sobreviviente de Tierras de la Peste"] = {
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
["Jugando"] = {
465639,
},
["Brillo de Blizzard"] = {
465642,
},
["Globos de aniversario"] = {
465643,
},
["Globo celeste"] = {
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
["Dracthyr Movie"] = {
465698,
},
["Llamado de carroña"] = {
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
["Test Ring"] = {
465714,
},
["Ráfaga aturdidora"] = {
465715,
465772,
465773,
},
["Aullido siniestro"] = {
465718,
},
["Bendición de caminata acuática"] = {
465722,
},
["Canción de la discordia"] = {
465723,
},
["Cadenas de tormento"] = {
465724,
},
["Tenaza atenazante"] = {
465735,
},
["Rugido resiliente"] = {
465740,
465749,
},
["Desecho de basura"] = {
465741,
465743,
},
["Mortexplosión mitigada"] = {
465747,
},
["Picotazo extirpador"] = {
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
["Resguardo de caparazón"] = {
465758,
},
["Event if Still Upstairs [DNT]"] = {
465759,
},
["Juego arreglado"] = {
465761,
465769,
},
["[DNT]Fox Friends"] = {
465762,
},
["Humos abrasadores"] = {
465763,
},
["Ciclo de mantenimiento"] = {
465765,
},
["Carbón rodante"] = {
465767,
465770,
},
["[DNT] Spawn Litterlings"] = {
465768,
},
["Danza cangrejil"] = {
465771,
},
["Despojo"] = {
465774,
1218106,
1282123,
},
["Secuencia de anulación"] = {
465776,
465777,
467183,
},
["[DNT] Sniper Cosmetic"] = {
465778,
},
["Tragamonedas"] = {
465792,
466089,
466214,
466216,
466217,
466218,
},
["Mandíbulas mordedoras"] = {
465796,
},
["Completar objetivo de regreso"] = {
465800,
},
["Veneno linderrisco"] = {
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
["Ira maternal"] = {
465811,
},
["[DNT] Reset Factions"] = {
465812,
},
["Veneno letárgico"] = {
465813,
},
["Rajadura en guadaña"] = {
465815,
},
["[DNT] Client - Dauntless Bombardment"] = {
465816,
},
["Partida de la Intrépida"] = {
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
["Carrete premiado"] = {
465823,
465825,
},
["Alterar sangre"] = {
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
["Paso crustáceo"] = {
465844,
465845,
},
["Reproducir escena [ARS]"] = {
465846,
},
["Caparabomba"] = {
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
["Disfraz de \"Cann-Saron\""] = {
465854,
},
["Coalescencia de sangre"] = {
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
["Explosión sanguínea"] = {
465871,
},
["Event if Player drops off before accepting quest [DNT]"] = {
465877,
},
["Comenzar Etéreos"] = {
465880,
468532,
468534,
468535,
468536,
469036,
1214124,
},
["Rugido destructor"] = {
465881,
},
["[DNT] Summon Beholder"] = {
465883,
},
["Llama del animador arathi"] = {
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
["Vendaval ardiente"] = {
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
["Rastreador de evento"] = {
465907,
465911,
465912,
465913,
465914,
465915,
465916,
465918,
465919,
465920,
465921,
465922,
465923,
465924,
465925,
465926,
465927,
465928,
465929,
465930,
465931,
465932,
465933,
465934,
465935,
465936,
465937,
},
["[DNT] Cosmic Void"] = {
465908,
},
["Gravipegote"] = {
465917,
},
["Bombuchas brutales"] = {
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
["Gravigarras"] = {
465942,
465950,
465951,
465955,
465958,
466048,
466051,
},
["Brasas en llamas"] = {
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
["Descarga turbo"] = {
465978,
465980,
465982,
466088,
466121,
1219724,
},
["Carretes de la suerte"] = {
465983,
},
["Ecológico"] = {
465989,
466763,
1214248,
1215326,
1223339,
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
["Gruñidora blindada carmesí"] = {
465999,
},
["Compactadente mechaoscura"] = {
466000,
},
["Aplastahuesos Aguasnegras"] = {
466001,
},
["Gruñidora blindada violeta"] = {
466002,
},
["[DNT] Trigger Radius"] = {
466008,
},
["Fogorrex, el Furioso"] = {
466011,
},
["Cohetoide fallido"] = {
466012,
},
["Cohete de entrega ocre"] = {
466013,
},
["Benefactor Bonvapor"] = {
466014,
},
["El especial de Birlatope"] = {
466016,
},
["Investigador de innovaciones"] = {
466017,
},
["Machacadora mechaoscura"] = {
466018,
},
["Trituradora de Aguasnegras Deluxe Mk 2"] = {
466019,
},
["C.H.A.T.A.R.R.A.dora goblin personalizada"] = {
466020,
},
["Trituradora goblin violeta"] = {
466021,
},
["Coordinaventuras"] = {
466022,
},
["Defensor de dispositivos"] = {
466023,
},
["Protobombardero Pantoque"] = {
466024,
},
["Manipulador de márgenes"] = {
466025,
},
["Máquina voladora goblin recuperada de archimegamillonario"] = {
466026,
},
["Ojoespía mechaoscura"] = {
466027,
},
["Máquina voladora verde mezquino"] = {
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
["Respeto al teatro"] = {
466035,
},
["Aliento de perro no-muerto"] = {
466043,
},
["Fuego cadavérico"] = {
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
["Invocar vidrios del Vacío"] = {
466059,
},
["Ráfaga de fuego mortal"] = {
466060,
},
["Lanzallamas eXtremo"] = {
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
["Arremetida de musken"] = {
466101,
466102,
},
["Cereza explosiva"] = {
466110,
466112,
466119,
466180,
},
["Defensa de fichas rojas"] = {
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
["Transporte de cargamento"] = {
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
["Goblinave de surcabismos"] = {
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
["Pregunta para el eremita Cho"] = {
466138,
},
["Murciélago vil de Gladiador premiado"] = {
466144,
},
["Anguila eléctrica feroz"] = {
466145,
466146,
},
["Tromba de bombuchas megabrutales"] = {
466151,
1218546,
1218550,
1218554,
1218556,
},
["Pésima explosión demorada"] = {
466153,
},
["Quemaduras de explosión"] = {
466154,
},
["Cartera de zapador"] = {
466155,
466158,
},
["[DNT] Spawn Crystal With Delay"] = {
466157,
},
["[DNT] Check Crystals"] = {
466159,
},
["Energía de cristal residual"] = {
466160,
},
["Mina \"dañada\" de 1500 kilos"] = {
466165,
466185,
466204,
466248,
466251,
468190,
468200,
},
["Defensa de fichas azules"] = {
466167,
466168,
466174,
466205,
466284,
466285,
466288,
},
["Defensa de fichas doradas"] = {
466170,
466171,
466176,
466209,
466238,
},
["Defensa de fichas púrpura"] = {
466172,
466173,
466175,
466207,
466278,
466280,
},
["Vuduzul"] = {
466179,
},
["Maldición de hervores"] = {
466182,
466186,
466187,
466191,
},
["Puño trueno"] = {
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
["Choice Menu [DNT]"] = {
466226,
},
["Bandera de hoyo"] = {
466231,
},
["Clear All [DNT]"] = {
466232,
1230199,
},
["Transferencia por cable"] = {
466235,
1218418,
1218419,
},
["[DNT] Cast on Player - Jump and Hide"] = {
466237,
},
["Recolección de basura"] = {
466239,
466244,
470445,
470446,
},
["Gris"] = {
466241,
},
["Cambiar nombre"] = {
466245,
466247,
466249,
},
["Detonación concentrada"] = {
466246,
1217291,
},
["[DNT][DNT] Daily Hint Timeout"] = {
466250,
},
["[DNT][DNT] Daily Hint"] = {
466253,
},
["Repulsión 499"] = {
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
["Regresar a la historia"] = {
466325,
},
["Cerradura electrificada"] = {
466327,
1222872,
1222876,
1222877,
1222878,
},
["Zumbadores carbonizadores"] = {
466338,
},
["Latas dispersivas"] = {
466340,
466345,
466419,
471603,
1213156,
},
["Latas fusionadas"] = {
466341,
466344,
466489,
466577,
},
["Latas tic-tac"] = {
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
["Cabecilla supremo"] = {
466376,
466679,
468927,
471055,
1215785,
1218994,
1221858,
1222407,
},
["Energizante"] = {
466377,
466385,
},
["Asumir el mando"] = {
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
["Estasis efímero"] = {
466417,
466466,
},
["Line Advertisement (DNT)"] = {
466418,
466426,
},
["Lectura de panfleto"] = {
466422,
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
["Nube apestosa"] = {
466429,
},
["Mordedura sangre negra"] = {
466432,
},
["Cerradura recableada"] = {
466441,
1222871,
1222873,
1222874,
1222875,
},
["Cabecilla supremo: Rob"] = {
466459,
},
["Cabecilla supremo: On"] = {
466460,
},
["[DNT] Xal'aport"] = {
466463,
466465,
},
["Mochila cohete inestable"] = {
466464,
},
["Botas destrozaescarcha"] = {
466470,
466476,
1221079,
1223236,
1232971,
},
["[DNT]Brewston Area Trigger Kill Credit"] = {
466474,
},
["Lanza destrozaescarcha"] = {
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
["Mano fundida"] = {
466492,
466493,
},
["Frío de hidra"] = {
466495,
},
["Sujetar bomba"] = {
466496,
},
["[ph] Detonate Bomb"] = {
466497,
},
["Palabra de las sombras: némesis"] = {
466502,
466504,
470604,
},
["Desfibriladores"] = {
466506,
},
["Detonar bomba de fuego"] = {
466507,
},
["Dedos pistoleros furiatormenta"] = {
466508,
466509,
467253,
470245,
1221302,
1223254,
1225931,
1225933,
},
["Nube furiatormenta"] = {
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
["Cortina metálica"] = {
466524,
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
["Minas reptantes inestables"] = {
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
["Soy un gnomo."] = {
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
["Sacudir brazos"] = {
466566,
},
["Ping Golem - Open Slime Valve [DNT]"] = {
466572,
},
["Pequelíptico"] = {
466575,
},
["Pequeño Kaz"] = {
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
["Desecho de artillería explosiva"] = {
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
["Teletransporte a Tierras Altas de Arathi."] = {
466618,
},
["KCtP: Creating Portal [DNT]"] = {
466621,
},
["Worldsoul Memory Dismount [DNT]"] = {
466623,
},
["Combustible de trituradora"] = {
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
["Silbato para mecánicos de Vexie"] = {
466646,
},
["RP Chat Bubble on Arathi Crafter"] = {
466648,
},
["Teletransporte: Tanaris"] = {
466651,
},
["Robomecánico Engranix"] = {
466652,
},
["Combustible bajo"] = {
466654,
},
["Sin combustible"] = {
466656,
},
["Tromba de cohetes del Vacío"] = {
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
["Campo de chatarra 9001"] = {
466671,
},
["Vórtice enchatarrado"] = {
466673,
},
["Portal a Valle Canto Tormenta"] = {
466678,
},
["Casa de cartas"] = {
466680,
466681,
},
["Tiempos de la carrera: Circuito Celeste"] = {
466683,
},
["Tiempos de la carrera: Vuelta por el Basural"] = {
466684,
},
["Tiempos de la carrera : Marcha de la Chatarrería"] = {
466685,
},
["Tiempos de la carrera: Recorrido de la Riqueza"] = {
466686,
},
["Traje antibombas cromocombustible"] = {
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
["Fase dos"] = {
466706,
1272966,
1280127,
1293480,
1293481,
},
["Ir en mochila cohete a mercados exóticos"] = {
466707,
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
["Tótem avizor"] = {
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
["¡Estallido sónico!"] = {
466722,
468026,
470405,
1221231,
},
["Zambullida de contenedor"] = {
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
["Siesta"] = {
466728,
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
["Machaque de chatarrería"] = {
466750,
},
["Disipación de calor"] = {
466751,
466752,
1216775,
1228032,
},
["Destrozar entrada de cueva"] = {
466755,
},
["Kill Credit: Cave Collapse DNT"] = {
466757,
},
["Escape goblin"] = {
466758,
},
["Lanzamiento beta"] = {
466765,
},
["Conjunto: Protector de cabeza medianoche de merodeador"] = {
466766,
},
["[ph] Intermission Start Push"] = {
466767,
466780,
1225050,
},
["Ficha roja de casino"] = {
466768,
466770,
},
["Comunicador de Ve'nari"] = {
466769,
466817,
467242,
467243,
},
["RP Chat Bubble on Angorla"] = {
466773,
},
["Conjunto: Protector de cabeza azur de merodeador"] = {
466775,
},
["Conjunto: Protector de cabeza sepia de merodeador"] = {
466776,
},
["Conjunto: Protector de cabeza gramíneo de merodeador"] = {
466777,
},
["Conjunto: Protector de cabeza nuboso de merodeador"] = {
466778,
},
["Conjunto: Protector de cabeza profundo de merodeador"] = {
466779,
},
["Conjunto: Protector de cabeza camuflado de merodeador"] = {
466781,
},
["Conjunto: Protector de cabeza terracota de merodeador"] = {
466782,
},
["Conjunto: Protector de cabeza vivaz de merodeador"] = {
466783,
},
["Conjunto: Protector de cabeza descolorido de merodeador"] = {
466784,
},
["Conjunto: Protector de cabeza helado de merodeador"] = {
466785,
},
["Conjunto: Protector de cabeza rosa de merodeador"] = {
466786,
},
["Conjunto: Protector de cabeza zanahoria de merodeador"] = {
466787,
},
["Ficha azul de casino"] = {
466788,
466795,
},
["Conjunto: Protector de cabeza rosado de merodeador"] = {
466789,
},
["Conjunto: Protector de cabeza ciruela de merodeador"] = {
466790,
},
["Conjunto: Protector de cabeza carmesí de merodeador"] = {
466791,
},
["Conjunto: Protector de cabeza violeta de merodeador"] = {
466792,
},
["Conjunto: Protector de cabeza acuático de merodeador"] = {
466793,
},
["Conjunto: Protector de cabeza nevado de merodeador"] = {
466796,
},
["Conjunto: Protector de cabeza soleado de merodeador"] = {
466797,
},
["Ficha púrpura de casino"] = {
466798,
466801,
},
["Ficha dorada de casino"] = {
466803,
466805,
},
["Grifo caosforjado"] = {
466811,
},
["Hipogrifo caosforjado"] = {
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
["Tromba de choque"] = {
466834,
466955,
},
["Embate de poder"] = {
466835,
466836,
466837,
472215,
},
["Alatemible caosforjado"] = {
466838,
},
["Jinete del viento caosforjado"] = {
466845,
},
["Desgaste del viento"] = {
466846,
},
["Personal de limpieza"] = {
466849,
},
["Caer de golpe"] = {
466852,
466856,
},
["¡Estoy en la banda!"] = {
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
["Canto resonante"] = {
466866,
},
["Especialización aviar"] = {
466867,
},
["Aliento de las sombras"] = {
466868,
467218,
467220,
472217,
},
["Marca avizora"] = {
466872,
471429,
1215057,
1219616,
1223759,
},
["Agregar afijo de piedra angular: Pacto de Xal'atath: Ascendiente"] = {
466873,
},
["Agregar afijo de piedra angular: Pacto de Xal'atath: Unida al Vacío"] = {
466874,
},
["Agregar afijo de piedra angular: Pacto de Xal'atath: Olvido"] = {
466875,
},
["Agregar afijo de piedra angular: Pacto de Xal'atath: Devorar"] = {
466876,
},
["Agregar afijo de piedra angular: Astucia de Xal'atath"] = {
466877,
},
["Borrasca marina"] = {
466878,
466893,
},
["Agregar afijo de piedra angular: Riesgo de contendiente"] = {
466879,
},
["[DNT] Floating Projections Bronze Effects"] = {
466884,
},
["Flujo de sangre negra"] = {
466889,
467031,
},
["Explosión N.U.K.U.L.A.R."] = {
466892,
466957,
},
["Más campatriángulo"] = {
466897,
},
["Coros"] = {
466898,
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
["Operaciones de asistente"] = {
466900,
},
["Lamento de aguilucho"] = {
466904,
},
["Pérdida de contacto con la realidad"] = {
466905,
},
["Estimulante"] = {
466908,
466929,
},
["FIN DEL SHOW"] = {
466911,
466915,
470469,
},
["Ojo de invocarrunas"] = {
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
["Dispositivo N.U.K.U.L.A.R."] = {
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
["Mulligan"] = {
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
["¡Despedida!"] = {
466949,
},
["[DNT]Update Phase Self"] = {
466952,
},
["[DNT]Phase out Faerin"] = {
466953,
},
["Revisión de ego"] = {
466956,
466958,
467011,
1222542,
1223995,
1225926,
},
["Electrocución defectuosa"] = {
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
["Emanación de fango"] = {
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
["Aparición del Vacío"] = {
467007,
1264175,
1264176,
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
["Granada saltarina goblomagnética"] = {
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
["Matriz de conversión de impacto"] = {
467029,
1216075,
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
},
["Fuego de huevo"] = {
467032,
},
["C4Z4B0T1N3S"] = {
467033,
468187,
468233,
1213486,
1213487,
1213488,
1213493,
1213494,
1213495,
1219068,
},
["Bomba letal goblin de ingeniería inversa"] = {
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
["Propulsor a biocombustible"] = {
467036,
1216676,
1216677,
1216678,
1216680,
1216681,
1216682,
},
["Chip de mejora marcado"] = {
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
["Cargar basura (goblin)"] = {
467043,
},
["Charco de lodo"] = {
467046,
467051,
1254064,
},
["Mayor resguardo de caparazón"] = {
467054,
},
["Modify Aura Stacks [DNT]"] = {
467062,
},
["Ego bajo control"] = {
467064,
1220835,
},
["Furia de arrecife"] = {
467065,
},
["Cristal de drenaje"] = {
467069,
},
["Brasas finales"] = {
467070,
},
["Viaje al tribunal"] = {
467071,
467072,
467074,
471039,
},
["Goblin Airship: Body Color 01 - Green"] = {
467076,
},
["Entrega de paquete de Ve'nari"] = {
467078,
},
["Goblin Airship: Top 01 - Balloon"] = {
467080,
},
["Goblin Airship: Front 01 - Harpoon"] = {
467081,
},
["Goblin Airship: Back 01 - Pipes"] = {
467082,
},
["Goblin Airship: Wings 01 - Flamethrower"] = {
467083,
},
["Botín de equipo de batalla ligado a la tropa de veterano"] = {
467089,
1224320,
},
["Sitio de acampado de tropa - Sagrario del Ocaso"] = {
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
["Reparar cristal"] = {
467095,
},
["Abism-O-bot 7001"] = {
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
["Anillo desengarzado"] = {
467115,
},
["Guardián de Alaenra"] = {
467118,
467119,
},
["Químicos eternos"] = {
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
["Título de la celebración bronce: Entusiasta de Classic"] = {
467151,
},
["Título de la celebración bronce: Entusiasta de Terrallende"] = {
467152,
},
["Título de la celebración bronce: Entusiasta de Rasganorte"] = {
467153,
},
["Título de la celebración bronce: Entusiasta de Cataclysm"] = {
467154,
},
["Título de la celebración bronce: Entusiasta de Pandaria"] = {
467155,
},
["Título de la celebración bronce: Entusiasta de Draenor"] = {
467156,
},
["Título de la celebración bronce: Entusiasta de las Islas Quebradas"] = {
467157,
},
["Título de la celebración bronce: Entusiasta de Zandalar"] = {
467158,
},
["Título de la celebración bronce: Entusiasta de Kul Tiras"] = {
467159,
},
["Título de la celebración bronce: Entusiasta de las Tierras de las Sombras"] = {
467160,
},
["Título de la celebración bronce: Entusiasta de las Islas Dragón"] = {
467161,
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
["Andanada machaca huesos"] = {
467168,
467169,
467170,
467171,
467172,
467173,
467174,
467175,
},
["Entrega de botellas"] = {
467178,
467179,
467180,
},
["Error de anulación"] = {
467185,
},
["Intento de anulación"] = {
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
["Reinado de arrabio"] = {
467210,
467212,
467213,
467215,
},
["Veloz como la cacería"] = {
467222,
1215315,
1215316,
},
["Oro sólido"] = {
467225,
},
["Colocar en frasco"] = {
467228,
},
["Queen in a Jar [DNT]"] = {
467229,
},
["Dados malditos"] = {
467231,
},
["Summon Queen [DNT]"] = {
467232,
},
["Oscuridad confusa"] = {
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
["Descuento mortal"] = {
467246,
467247,
},
["Sigilo de rompedor de hechizos"] = {
467248,
},
["Señor Reparador"] = {
467250,
467251,
474743,
474753,
},
["¡Cubierto de baba!"] = {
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
["Cancelar Pérdida de contacto con la realidad"] = {
467261,
},
["Locura reducida"] = {
467262,
},
["Brote de locura"] = {
467272,
},
["Incinerando"] = {
467273,
},
["Golpes destrozadores"] = {
467274,
},
["Victoria explosiva"] = {
467285,
467292,
},
["Mochivoladora experimental"] = {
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
["¡Usar el invento!"] = {
467300,
},
["Invocación espectral"] = {
467302,
467313,
},
["¡Abierto a la fuerza!"] = {
467303,
1215801,
},
["[DNT] FX - Hype Hustle!"] = {
467305,
},
["Patada de viento impetuoso"] = {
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
["Retroalimentación incorpórea"] = {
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
["Latas"] = {
467371,
467372,
1230346,
},
["[DNT] Forging Hammer"] = {
467377,
},
["Colocar señuelo del Vacío"] = {
467384,
},
["Caja de herramientas terránea"] = {
467392,
},
["Explosión de jefe del Vacío"] = {
467393,
},
["Alas batigoblin"] = {
467395,
},
["[DNT] Battlefield Creature LOD Cover Spell"] = {
467396,
},
["Destierro imperativo"] = {
467397,
467433,
467434,
467517,
473681,
},
["[DNT] Demon"] = {
467402,
},
["Rastreo de señal"] = {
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
["[DNT] Abandoned"] = {
467435,
},
["Otro aterrizaje exitoso"] = {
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
["Preparar girocóptero"] = {
467448,
1298055,
1320593,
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
["Invocar Abism-O-bot 7001"] = {
467465,
467470,
},
["Señor Acechamil"] = {
467469,
467485,
1215637,
},
["¡Iujuuu!"] = {
467481,
},
["Caja de cristal arathi"] = {
467490,
},
["Reventón de precisión"] = {
467492,
},
["Hidrolav-arr"] = {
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
["Marcador de objetivos N.U.K.U.L.A.R."] = {
467516,
471518,
},
["Caída estruendosa"] = {
467537,
467580,
467583,
467584,
467991,
467992,
473260,
1217928,
},
["Camino a las Vías Acuáticas"] = {
467546,
},
["Camino de la refinería de azerita"] = {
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
["Nube repugnante"] = {
467574,
467576,
},
["11.0.7 Void Zone - Player Control - Take the Reins"] = {
467579,
},
["Fragmento del Vacío volátil"] = {
467585,
467587,
},
["Listo para saltar"] = {
467589,
467593,
},
["Comenzar Elfos"] = {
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
["Pisotón zombi"] = {
467596,
467597,
},
["Antorcha de Forjatiniebla"] = {
467601,
467607,
467622,
},
["Cañón sonoro"] = {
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
["Etereovisión"] = {
467633,
467634,
467636,
},
["Redoblar"] = {
467635,
},
["Brasero de Forjatiniebla"] = {
467640,
467643,
467645,
467649,
469950,
},
["Doblan las campanas"] = {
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
["Advertencia de repulsión"] = {
467662,
},
["Advertencia de coleccionista"] = {
467664,
},
["Conjunto: Armadura de tela de Aspirante carmesí"] = {
467668,
},
["Conjunto: Armadura de cuero de Aspirante carmesí"] = {
467669,
},
["Conjunto: Armadura de malla de Aspirante carmesí"] = {
467670,
},
["Conjunto: Armadura de placas de Aspirante carmesí"] = {
467671,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador carmesí"] = {
467672,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador carmesí"] = {
467673,
},
["Conjunto: Armadura para druidas de Gladiador carmesí"] = {
467674,
},
["Conjunto: Armadura para evocadores de Gladiador carmesí"] = {
467675,
},
["Conjunto: Armadura para cazadores de Gladiador carmesí"] = {
467676,
},
["Conjunto: Armadura para magos de Gladiador carmesí"] = {
467677,
},
["Conjunto: Armadura para monjes de Gladiador carmesí"] = {
467678,
},
["Conjunto: Armadura para paladines de Gladiador carmesí"] = {
467679,
},
["Conjunto: Armadura para sacerdotes de Gladiador carmesí"] = {
467680,
},
["Conjunto: Armadura para pícaros de Gladiador carmesí"] = {
467681,
},
["Conjunto: Armadura para chamanes de Gladiador carmesí"] = {
467682,
},
["Conjunto: Armadura para brujos de Gladiador carmesí"] = {
467683,
},
["Conjunto: Armadura para guerreros de Gladiador carmesí"] = {
467684,
},
["Conjunto de élite: Armadura para caballeros de la muerte de Gladiador carmesí"] = {
467685,
},
["Conjunto de élite: Armadura para cazadores de demonios de Gladiador carmesí"] = {
467686,
},
["Conjunto de élite: Armadura para druidas de Gladiador carmesí"] = {
467687,
},
["Conjunto de élite: Armadura para evocadores de Gladiador carmesí"] = {
467688,
},
["Conjunto de élite: Armadura para cazadores de Gladiador carmesí"] = {
467689,
},
["Conjunto de élite: Armadura para magos de Gladiador carmesí"] = {
467690,
},
["Conjunto de élite: Armadura para monjes de Gladiador carmesí"] = {
467691,
},
["Conjunto de élite: Armadura para paladines de Gladiador carmesí"] = {
467692,
},
["Conjunto de élite: Armadura para sacerdotes de Gladiador carmesí"] = {
467693,
},
["Conjunto de élite: Armadura para pícaros de Gladiador carmesí"] = {
467694,
},
["Conjunto de élite: Armadura para chamanes de Gladiador carmesí"] = {
467695,
},
["Conjunto de élite: Armadura para brujos de Gladiador carmesí"] = {
467696,
},
["Conjunto de élite: Armadura para guerreros de Gladiador carmesí"] = {
467697,
},
["Arsenal: Armas de Aspirante carmesí"] = {
467698,
},
["Arsenal: Armas de Gladiador carmesí"] = {
467699,
},
["Arsenal de élite: Armas de Gladiador carmesí"] = {
467700,
},
["Traje mecánico ZX-11100"] = {
467705,
},
["[DNT]Refuge Point Entrance Kill Credit"] = {
467707,
},
["[DNT]Aelthayste Walk Event"] = {
467710,
},
["Golpe justiciero"] = {
467717,
},
["Flechas lúgubres"] = {
467718,
467749,
},
["Centro de atención"] = {
467730,
1229421,
},
["Filas del mecalagarto"] = {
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
["Farol de vrykul indomable"] = {
467767,
472360,
},
["[DNT] Debug - Spawn TRAP (Half Power)"] = {
467770,
},
["Vigor virtuoso"] = {
467771,
},
["Nuevo compañero de abismo"] = {
467772,
},
["Persecución devota"] = {
467773,
467779,
467780,
1224540,
1224541,
1289949,
1289951,
1289981,
},
["Nudillos fundidos del capo"] = {
467774,
473626,
},
["Equipo Fogorrex"] = {
467775,
1221293,
},
["¡Trabajo terminado!"] = {
467776,
},
["Equipo Torq"] = {
467783,
1221300,
},
["Pilar de ultravelocidad"] = {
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
["Filas del gorila"] = {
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
["Teletransporte: Las Vías Acuáticas"] = {
467798,
},
["Incinerator"] = {
467802,
467811,
467817,
467822,
},
["Invocar manarraya"] = {
467806,
},
["Establecer mapa de piedra angular: Operación: Compuerta"] = {
467808,
},
["[DNT] Lorewalking Teleport to Freehold"] = {
467812,
},
["Carga interceptadora"] = {
467815,
1277785,
},
["[Do not Use][DNT]Chase"] = {
467816,
},
["[DNT] Lorewalking Teleport to Vol'dun"] = {
467825,
},
["11.0.7 Void Zone - Immobilize"] = {
467838,
},
["Summon Golem[DNT]"] = {
467842,
},
["[DNT] Echo Area Visual"] = {
467843,
},
["Revestimiento de petróleo"] = {
467848,
},
["[DNT] Summon Xal'atath"] = {
467850,
},
["Sujetando una bomba del Vacío"] = {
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
["Limpiatodo Luminoso"] = {
467860,
467865,
467872,
467874,
467979,
467984,
},
["Guerra de comida"] = {
467862,
467876,
},
["Baile bamboleante"] = {
467867,
467977,
467980,
},
["Trampa trotapáramos"] = {
467869,
},
["[DNT] Kill Guard"] = {
467878,
},
["[DNT] Arcane Shot Cosmetic - Impact"] = {
467881,
},
["Llamado no-muerto"] = {
467886,
468018,
468022,
},
["Ñamñam"] = {
467887,
},
["Arremetida penitente"] = {
467890,
467915,
},
["[DNT] Wind Dissolve + Transform Invis Stalker"] = {
467893,
},
["Antorus, el Trono Ardiente"] = {
467894,
},
["Zona antigravedad"] = {
467895,
467898,
},
["Cuerda del arco de ébano"] = {
467897,
},
["Fan número uno de Fogorrex"] = {
467901,
},
["Fan número uno de Torq"] = {
467903,
},
["MEJORAR"] = {
467904,
467905,
},
["Vacío infeccioso"] = {
467907,
},
["Pólvora lúgubre"] = {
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
["Disipación de falla del Vacío"] = {
467923,
},
["Alta tensión"] = {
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
["Agua protectora"] = {
467931,
},
["Tormenta purificadora"] = {
467935,
468546,
},
["Mecalagarto derrotado"] = {
467940,
},
["Conjunto: Armadura de tela de Aspirante obsidiana"] = {
467943,
},
["Conjunto: Armadura de cuero de Aspirante obsidiana"] = {
467944,
},
["Conjunto: Armadura de anillas de Aspirante obsidiana"] = {
467945,
},
["Conjunto: Armadura de placas de Aspirante obsidiana"] = {
467946,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador obsidiana"] = {
467947,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador obsidiana"] = {
467948,
},
["Conjunto: Armadura para druidas de Gladiador obsidiana"] = {
467949,
},
["Conjunto: Armadura para evocadores de Gladiador obsidiana"] = {
467950,
},
["Conjunto: Armadura para cazadores de Gladiador obsidiana"] = {
467951,
},
["Conjunto: Armadura para magos de Gladiador obsidiana"] = {
467952,
},
["Conjunto: Armadura para monjes de Gladiador obsidiana"] = {
467953,
},
["Conjunto: Armadura para paladines de Gladiador obsidiana"] = {
467954,
},
["Conjunto: Armadura para sacerdotes de Gladiador obsidiana"] = {
467955,
},
["Conjunto: Armadura para pícaros de Gladiador obsidiana"] = {
467956,
},
["Conjunto: Armadura para chamanes de Gladiador obsidiana"] = {
467957,
},
["Conjunto: Armadura para brujos de Gladiador obsidiana"] = {
467958,
},
["Conjunto: Armadura para guerreros de Gladiador obsidiana"] = {
467959,
},
["Conjunto de élite: Armadura para caballeros de la muerte de Gladiador obsidiana"] = {
467960,
},
["Conjunto de élite: Armadura para cazadores de demonios de Gladiador obsidiana"] = {
467961,
},
["Conjunto de élite: Armadura para druidas de Gladiador obsidiana"] = {
467962,
},
["Conjunto de élite: Armadura para evocadores de Gladiador obsidiana"] = {
467963,
},
["Conjunto de élite: Armadura para cazadores de Gladiador obsidiana"] = {
467964,
},
["Conjunto de élite: Armadura para magos de Gladiador obsidiana"] = {
467965,
},
["Conjunto de élite: Armadura para monjes de Gladiador obsidiana"] = {
467966,
},
["Conjunto de élite: Armadura para paladines de Gladiador obsidiana"] = {
467967,
},
["Conjunto de élite: Armadura para sacerdotes de Gladiador obsidiana"] = {
467968,
},
["Conjunto de élite: Armadura para pícaros de Gladiador obsidiana"] = {
467969,
},
["Conjunto de élite: Armadura para chamanes de Gladiador obsidiana"] = {
467970,
},
["Conjunto de élite: Armadura para brujos de Gladiador obsidiana"] = {
467971,
},
["Conjunto de élite: Armadura para guerreros de Gladiador obsidiana"] = {
467972,
},
["Arsenal: Armas de Gladiador obsidiana"] = {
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
["Disfraz de gángster de Minahonda"] = {
467987,
},
["[DNT] Codex Spawn Cosmetic Visual"] = {
467989,
},
["Gorila derrotado"] = {
467993,
},
["Alma pura"] = {
467996,
},
["Carrera burbujeante"] = {
468002,
},
["[DNT] Sonic Screen FX"] = {
468004,
470394,
},
["[UNUSE]Lanzar hacha"] = {
468005,
468024,
468032,
},
["Arsenal de élite: Armas de Gladiador obsidiana"] = {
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
["Misil con correa para la espalda"] = {
468016,
},
["Runa lazotormenta de invocarrunas"] = {
468033,
},
["Orbe del dominaolas mareaoscura"] = {
468034,
472336,
472337,
},
["Cráneo pirata maldito"] = {
468035,
472228,
472232,
},
["[DNT] Chromie Stabilize Codex"] = {
468036,
},
["Cartera triunfante de emblemas de Minahonda tallados"] = {
468040,
},
["Ping Bees (DNT)"] = {
468042,
},
["[DNT] Chromie Maintains Codex: Chromie"] = {
468043,
},
["Paquete de celebración de emblemas de Minahonda rúnicos"] = {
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
["Bramido convocador"] = {
468053,
468059,
468070,
468134,
468221,
469804,
469832,
470867,
472043,
472044,
472045,
472046,
1251211,
1251464,
1251472,
1283271,
},
["Arpeo goblin"] = {
468063,
468064,
},
["Magnetomeca de Chatamaestro"] = {
468068,
},
["Salto de zepelín"] = {
468081,
},
["[DNT] Send Event - Q02 Accepted"] = {
468082,
},
["[DNT] Beckon"] = {
468083,
},
["Conjunto: Armadura de tela de Aspirante glauco"] = {
468085,
},
["Conjunto: Armadura de cuero de Aspirante glauco"] = {
468086,
},
["Conjunto: Armadura de malla de Aspirante glauco"] = {
468087,
},
["Conjunto: Armadura de placas de Aspirante glauco"] = {
468088,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador glauco"] = {
468089,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador glauco"] = {
468090,
},
["Conjunto: Armadura para druidas de Gladiador glauco"] = {
468091,
},
["Conjunto: Armadura para evocadores de Gladiador glauco"] = {
468092,
},
["Conjunto: Armadura para cazadores de Gladiador glauco"] = {
468093,
},
["Conjunto: Armadura para magos de Gladiador glauco"] = {
468094,
},
["Conjunto: Armadura para monjes de Gladiador glauco"] = {
468095,
},
["Conjunto: Armadura para paladines de Gladiador glauco"] = {
468096,
},
["Conjunto: Armadura para sacerdotes de Gladiador glauco"] = {
468097,
},
["Conjunto: Armadura para pícaros de Gladiador glauco"] = {
468098,
},
["Conjunto: Armadura para chamanes de Gladiador glauco"] = {
468099,
},
["Conjunto: Armadura para brujos de Gladiador glauco"] = {
468100,
},
["Conjunto: Armadura para guerreros de Gladiador glauco"] = {
468101,
},
["Conjunto de élite: Armadura para caballeros de la muerte de Gladiador glauco"] = {
468102,
},
["Conjunto de élite: Armadura para cazadores de demonios de Gladiador glauco"] = {
468103,
},
["Conjunto de élite: Armadura para druidas de Gladiador glauco"] = {
468104,
},
["Conjunto de élite: Armadura para evocadores de Gladiador glauco"] = {
468105,
},
["Conjunto de élite: Armadura para cazadores de Gladiador glauco"] = {
468106,
},
["Conjunto de élite: Armadura para magos de Gladiador glauco"] = {
468107,
},
["Conjunto de élite: Armadura para monjes de Gladiador glauco"] = {
468108,
},
["Conjunto de élite: Armadura para paladines de Gladiador glauco"] = {
468109,
},
["Conjunto de élite: Armadura para sacerdotes de Gladiador glauco"] = {
468110,
},
["Conjunto de élite: Armadura para pícaros de Gladiador glauco"] = {
468111,
},
["Conjunto de élite: Armadura para chamanes de Gladiador glauco"] = {
468112,
},
["Conjunto de élite: Armadura para brujos de Gladiador glauco"] = {
468113,
},
["Conjunto de élite: Armadura para guerreros de Gladiador glauco"] = {
468114,
},
["Arsenal: Armas de Gladiador glauco"] = {
468115,
468116,
},
["Arsenal de élite: Armas de Gladiador glauco"] = {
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
["Cicatriz cauterizante"] = {
468145,
},
["Gases de escape"] = {
468147,
468149,
468713,
1216987,
},
["Faltriquera de emblemas de Minahonda deteriorados"] = {
468148,
},
["[DNT] Ping Duelist Boss"] = {
468150,
},
["Cartera de emblemas de Minahonda tallados"] = {
468151,
474279,
},
["Paquete de emblemas de Minahonda rúnicos"] = {
468153,
},
["Conjunto glorioso de emblemas de Minahonda dorados"] = {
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
["Entregar escritura del Gallagio"] = {
468171,
470946,
},
["Perdigón impactante"] = {
468173,
468176,
468933,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Hígado picado"] = {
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
["¿Qué es ese tic, tac?"] = {
468193,
},
["Presentarte con Pimpollo"] = {
468194,
468202,
},
["Repulsión de vehículo"] = {
468203,
},
["Víbora del cielo leñosa"] = {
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
["Usando invento"] = {
468213,
},
["Viborita del cielo leñosa"] = {
468228,
},
["Recorte de precios"] = {
468229,
},
["Oleada profunda"] = {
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
["Buscar nueva ubicación para colmena"] = {
468251,
},
["[Do not Use][DNT]PH.Summon"] = {
468257,
},
["Aceitando"] = {
468258,
},
["Throw Oil [DNT]"] = {
468259,
},
["Throw Wrench [DNT]"] = {
468265,
},
["Adiós represa"] = {
468276,
468608,
},
["¡Levanta los pies!"] = {
468290,
},
["Silla de patio cómoda"] = {
468291,
},
["Sin pulir"] = {
468292,
},
["[DNT] Pillow"] = {
468296,
},
["Determinación de Azeroth"] = {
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
["Favor de pescado enlatado"] = {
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
["Buscando en el paquete..."] = {
468340,
},
["[DNT] Hey Everyone"] = {
468346,
},
["Alfombra de tejido de hechizos voladora"] = {
468353,
},
["Hackeo mental"] = {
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
["Marca de los perseguidos"] = {
468370,
468371,
},
["Subir a silla"] = {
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
["Actualización de reina"] = {
468406,
468410,
},
["Marcar reina"] = {
468413,
},
["Explosión eólica precisa"] = {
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
["Tiro al blanco de forestal"] = {
468426,
},
["Barril de sorpresas"] = {
468432,
468437,
472292,
},
["Ultratumba"] = {
468450,
1289360,
},
["Sagrario de Dominación"] = {
468451,
},
["Soportar el peso"] = {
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
["Una nueva bebida energética"] = {
468496,
},
["[DNT] Floating Book Aura"] = {
468497,
},
["Prueba de hacha"] = {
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
["Tormenta del vórtice"] = {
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
["A punto de estallar"] = {
468549,
},
["[DNT] Trading Post Traker - Anniversary Title Obtained"] = {
468550,
},
["Invocar a Caminante intersticial"] = {
468551,
},
["No tan muerto"] = {
468565,
},
["Esperanza forjada"] = {
468566,
},
["Golpe ferrovil"] = {
468569,
},
["Heraldo de las tormentas"] = {
468571,
},
["Mojado"] = {
468573,
},
["Desastre planificado"] = {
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
["Latigazo fortalecedor"] = {
468585,
},
["[DNT] Trading Post Tracker - HS Game Complete"] = {
468586,
},
["Maldición de naga"] = {
468589,
},
["[DNT] Darkfuse Demolitionist Cosmetic"] = {
468599,
},
["Escombros de presa"] = {
468604,
468606,
},
["Glifo de Palma del tigre"] = {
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
["Desgarrar superior"] = {
468623,
},
["Destripar superior"] = {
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
["Cable trampa trotapáramos"] = {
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
["Desarmando cable trampa"] = {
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
["Cangrestallido"] = {
468679,
468680,
},
["[DNT] Attune Explode"] = {
468681,
},
["Escáner de cristales potenciado"] = {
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
["Golpes serpentinos"] = {
468701,
1282710,
},
["[DNT] Can See Renzik and Gazlowe End Loc 2"] = {
468702,
},
["Ritmo serpentino"] = {
468703,
},
["Bendición serpentina"] = {
468704,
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
["Pegote pegajoso baboso"] = {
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
["Rob está a cargo"] = {
468728,
},
["Embate pegajoso"] = {
468730,
468734,
},
["[DNT] Summon Gold-Crazed Creatures"] = {
468731,
},
["Abrir cofre de objetos perdidos"] = {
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
["Pisotón viscoso"] = {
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
["On está a cargo"] = {
468794,
},
["Fajín verde"] = {
468797,
},
["Hacer trampas"] = {
468801,
},
["Levantamiento viscoso"] = {
468803,
},
["[DNT] Ride Mana Ray"] = {
468804,
470256,
},
["Gigazap"] = {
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
["[DNT] Ping Duelists"] = {
468819,
},
["[DNT] Ping Duelists - On Death/Leave Combat"] = {
468821,
},
["Ahuyentar sombras"] = {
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
["Efervescencia explosiva"] = {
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
["E-L-Vador DeLux"] = {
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
["Summon Vrykul [DNT]"] = {
468876,
469366,
},
["Disparo dobledaño"] = {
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
["Temblor atronador"] = {
468886,
468907,
468920,
470656,
},
["\"Market Research\" - Hips Stand and Drink [DNT]"] = {
468905,
},
["Despertar mnemónico"] = {
468906,
1217307,
},
["[DNT]Summon 3 Minus Slimes"] = {
468910,
},
["[DNT]Summon Random Slimes"] = {
468911,
},
["Parteoídos"] = {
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
["Paliza de llave inglesa"] = {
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
["[DNT] Stave Bunny Target - Maintain Summon"] = {
468943,
},
["[DNT] Stave Bunny Target - Summon"] = {
468944,
},
["Vrykul Spawn Memory Test [DNT]"] = {
468950,
},
["[DNT] Teleport Random"] = {
468956,
},
["Mira hacia abajo"] = {
468957,
},
["Bola maravillosa"] = {
468958,
468968,
468970,
470762,
473032,
473034,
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
["Sepárense"] = {
468979,
468989,
468991,
468995,
470973,
},
["Decibeles estridentes"] = {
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
["Grito hiriente"] = {
469001,
469002,
},
["Cañón Guardia de las sombras"] = {
469003,
},
["Torrente de estrellas"] = {
469004,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["Esquife Guardia de las sombras"] = {
469011,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["Ralia Cazasueños"] = {
469014,
},
["Mantener asignador de misiones de ingredientes"] = {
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
["Extraer sombras"] = {
469033,
},
["Palabra de las sombras: ansiedad"] = {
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
["Tortura atroz"] = {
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
["Sombras congeladas"] = {
469072,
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
["Arpegio abrasador"] = {
469119,
},
["Ausencia cristalina"] = {
469120,
},
["[DNT] Chromie Transforms"] = {
469125,
},
["Game Object Despawn Effect"] = {
469129,
},
["Acorde extasiante"] = {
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
["Etiqueta de cohete destrozador J-16"] = {
469196,
},
["[DNT]Q013 Turn In Proxy Convo"] = {
469197,
},
["Cohete destrozador J-16"] = {
469200,
469281,
469282,
},
["¡Restos desde las alturas!"] = {
469205,
469408,
},
["[DNT]Chain Beam"] = {
469207,
},
["Garrote brutal"] = {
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
["Sacrificio merecido"] = {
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
["Aparición de escombros"] = {
469300,
469323,
},
["Corcel de la libertad"] = {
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
["Lucha contra la maldad"] = {
469317,
},
["Llamarada purgante"] = {
469318,
469572,
},
["Vehículo de fuegos artificiales"] = {
469319,
},
["Protección honrada"] = {
469321,
},
["Apoyo de la Luz"] = {
469325,
},
["Ingredient A - Visuals"] = {
469336,
},
["Fuerza sagrada"] = {
469337,
},
["Hidromiel cinéreo infundido"] = {
469338,
},
["Hacha envuelta en telarañas"] = {
469339,
},
["Reverberación destructora"] = {
469340,
},
["Hacha de guardián de la cripta"] = {
469341,
},
["Nenúfar de ópalo"] = {
469342,
},
["Perla de jade"] = {
469343,
},
["Trueno de magma"] = {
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
["Lanzar gigabomba"] = {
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
["Cargamento explosivo"] = {
469375,
469377,
469378,
469384,
469592,
470047,
470049,
470158,
},
["¡Lleva una bolabomba!"] = {
469381,
469412,
},
["Tocar bolabomba"] = {
469383,
1225112,
1225119,
1225120,
1225121,
},
["Gigabomba en brazos"] = {
469387,
},
["Herida perforante"] = {
469391,
469393,
},
["Bajo intenso"] = {
469392,
},
["11.1 Undermine - WQ - Simple 07 - Bilgewater - Credit and Aura Remove [DNT]"] = {
469394,
},
["Return Boomball - COSMETIC"] = {
469398,
},
["Improvisación reverberante"] = {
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
["¡GigaBUM!"] = {
469404,
1223905,
},
["¡Vociferación!"] = {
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
["Portador de la Luz"] = {
469416,
469421,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Onda resonante"] = {
469425,
469426,
469427,
470964,
471221,
},
["Ondas resonantes"] = {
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
["Guardia inspirado"] = {
469439,
},
["Indulto sagrado"] = {
469445,
},
["Égida absoluta"] = {
469447,
},
["PH.Cone"] = {
469449,
},
["[DNT] In Area"] = {
469451,
},
["Ingredient B - Visuals"] = {
469453,
},
["Crear pieza para piernas"] = {
469457,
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
["Disparo especial negro"] = {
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
["Zarpas de fango"] = {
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
["Corte justiciero"] = {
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
["Inhyldir, la Maldita"] = {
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
["Torbellinos llameantes"] = {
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
["Colmillo de las sombras"] = {
469610,
},
["Estandarte templado de los algari"] = {
469612,
},
["Estandarte premiado de los algari"] = {
469613,
},
["Estandarte desligado de los algari"] = {
469614,
},
["Estandarte de los algari de [Temporada]"] = {
469615,
},
["Estandarte prestigioso de campeón forjado"] = {
469616,
},
["Estandarte prestigioso de campeón premiado"] = {
469617,
},
["Estandarte prestigioso de campeón astral"] = {
469618,
},
["Estandarte prestigioso de campeón de [Temporada]"] = {
469619,
},
["Sombra insidiosa"] = {
469620,
},
["Llevar miniamplificador"] = {
469639,
},
["Soltar miniamplificador"] = {
469640,
469641,
},
["Regar planta"] = {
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
["Demasiada expectativa..."] = {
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
["Conjunto: Atavío de Vinculahechizos de Gelidar"] = {
469657,
},
["Placa de batalla de rabioso de Jotunheim"] = {
469658,
},
["Placa de batalla de libramorte Ymirjar"] = {
469659,
},
["Conjunto: Kit de explorador Brunnhildar"] = {
469660,
},
["Conjunto: Ajuar de acechador Drakkari"] = {
469661,
},
["Conjunto: Vestimentas de brujo Sombraluna"] = {
469663,
},
["Conjunto: Vestiduras de sacerdote Auchenai"] = {
469664,
},
["Conjunto: Vestiduras de anacoreta Telhamant"] = {
469665,
},
["Conjunto: Equipo de batalla de místico Puño de Roca"] = {
469666,
},
["Conjunto: Equipo de batalla de ensalmador Cenarion"] = {
469667,
},
["Distorsión ecoica"] = {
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
["Templanza en la batalla"] = {
469701,
469703,
469704,
469814,
469822,
},
["Agarre de gancho"] = {
469702,
},
["Quemadura descontrolada"] = {
469715,
469719,
},
["[DNT] Invisible Vehicle"] = {
469720,
},
["Escupida"] = {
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
["Lleva fuegos artificiales"] = {
469749,
},
["¡Ingrediente requerido!"] = {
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
["Fuerza de hierro"] = {
469769,
},
["Llamamiento bendecido"] = {
469770,
},
["Cabalgata de vanguardia"] = {
469780,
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
["Eructo de burbujas"] = {
469816,
469818,
},
["Catapúm"] = {
469824,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Transcribir datos científicos"] = {
469827,
},
["Story Attendance - Story 01"] = {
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
["Story Attendance - Story 02"] = {
469837,
},
["Story Attendance - Story 03"] = {
469838,
},
["[DNT]Gryphon Visual Spell"] = {
469839,
},
["Customspell02 > Customspell04 [DNT]"] = {
469844,
},
["Sentinel - Owl - Dissolve In"] = {
469845,
},
["Sentinel - Owl - State Out"] = {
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
["Profundidades de Roca Negra (banda de BB)"] = {
469866,
469867,
469868,
},
["Embate de la parca"] = {
469870,
},
["Pulso de relámpago"] = {
469871,
},
["Vuelo estable presto"] = {
469875,
},
["Escamas lacerantes"] = {
469880,
},
["Fuego de refinamiento"] = {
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
["Fragmento de pirofrío"] = {
469890,
},
["Nivelar tierra"] = {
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
["Vertedero de chatarra"] = {
469900,
469901,
},
["[DNT] FX"] = {
469902,
},
["Caja de engranajes de gólem"] = {
469915,
},
["Runa de llamamiento de Drog'rel"] = {
469922,
},
["[DNT] Fireworks"] = {
469923,
},
["Emboscada fantasmal"] = {
469924,
},
["Ferromazo fundido"] = {
469933,
},
["Golpe de magma"] = {
469934,
469935,
},
["Báculo de sabiduría orientador"] = {
469936,
},
["Guía de golpe crítico"] = {
469937,
},
["Guía de celeridad"] = {
469938,
},
["Guía de maestría"] = {
469941,
},
["Guía de versatilidad"] = {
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
["Punta flamígera"] = {
469951,
},
["[DNT] General Angerforge"] = {
469953,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["[DNT]Teleport Void Fragment"] = {
469960,
469961,
},
["Orden del Vacío"] = {
469962,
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
["[DNT] Summon Shahata + Bunny"] = {
469978,
},
["[DNT] Spawn Warpstalker"] = {
469979,
},
["Holding Drink [DNT]"] = {
469980,
},
["Barrera mata-o-bloquea"] = {
469981,
472481,
1214843,
1214850,
1215504,
},
["[DNT]Rouse Worker"] = {
469983,
},
["Piel de tempestad fortalecida"] = {
469989,
},
["[DNT][DNT] Select Scenario Step"] = {
470000,
},
["Salpicón tropical"] = {
470008,
},
["Patada heroica"] = {
470013,
},
["Invocar subwoofer"] = {
470019,
},
["Hechizo insignia"] = {
470021,
},
["[DNT] Dawnbreaker Interior Player Remover"] = {
470023,
470030,
},
["Pisotón resonante"] = {
470025,
473689,
},
["Enredaderas cortasfixiantes"] = {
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
["Llamarada voltaica"] = {
470057,
1259101,
},
["Fortificar"] = {
470062,
},
["Agua coalescente"] = {
470076,
470077,
},
["[DNT] Crash - Fade to Black"] = {
470083,
},
["[DNT] Phase Transition Cover"] = {
470084,
},
["Marcando tarjeta de bingo"] = {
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
["Choque castigador"] = {
470116,
},
["Espada y escudo de juguete"] = {
470119,
},
["Guja de guerra de Azzinoth"] = {
470130,
},
["Martillo Maldito"] = {
470132,
1229317,
},
["[DNT]Flag Tracking Quest - Unexploded Firework"] = {
470133,
},
["Entregar periódico"] = {
470135,
470139,
},
["Salto de gracia"] = {
470137,
470138,
},
["Informed Citizen - Name Override [DNT]"] = {
470140,
},
["Cosmetic - Reading Scroll, Upper Only"] = {
470141,
},
["Jarra"] = {
470142,
},
["Hoja de sierra pequeña"] = {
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
["Herida espantosa"] = {
470159,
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
["Alas de sirena"] = {
470170,
},
["Escuadrón de explosivos"] = {
470172,
473075,
473077,
473078,
},
["[DNT]Flag Tracking Quest - Inert Plunger Activated"] = {
470174,
},
["Canal de marea"] = {
470178,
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
["Bendición del habitante del mar"] = {
470197,
},
["Pulgas ígneas"] = {
470200,
470209,
470228,
},
["Atadura de choque"] = {
470202,
},
["Lanzar magma"] = {
470210,
},
["Calor corrosivo"] = {
470211,
},
["Misil mágico"] = {
470215,
},
["Yugo horroroso"] = {
470217,
},
["Locura susurrante"] = {
470221,
},
["Quemadura de llama de las sombras"] = {
470225,
},
["Magma herético"] = {
470227,
},
["Canal de lava de las sombras"] = {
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
["Líquido antipulgas"] = {
470238,
},
["Aeronave arathi"] = {
470239,
},
["Maldición oscura"] = {
470243,
},
["Invocar propagadores de incendios"] = {
470244,
},
["¡Hiperactividad!"] = {
470248,
470251,
470252,
470253,
470254,
},
["[DNT] Empowering Visual"] = {
470249,
},
["Puñetazo rabioso"] = {
470250,
},
["Visión dolorosa"] = {
470255,
},
["[DNT] Cosmetics"] = {
470268,
},
["[DNT] Teleport to Store Location"] = {
470275,
},
["Pegote negro"] = {
470276,
},
["[DNT] Q04a+b Complete Conv"] = {
470278,
},
["[DNT] Interact Condition Test Spell"] = {
470281,
},
["Invocación de Cuernomarino"] = {
470282,
470283,
},
["[DNT] Interact Condition Test Interaction Spell"] = {
470285,
},
["Descarga de mugre"] = {
470290,
1215414,
},
["Paso de las Fauces"] = {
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
["Expulsión forzada"] = {
470308,
470321,
},
["Flea Dip Barrel Controler"] = {
470313,
},
["Flea Dip Barrel Usage Counter"] = {
470315,
},
["Runibloque amatista sin resolver"] = {
470322,
},
["Óbito explosivo"] = {
470330,
},
["Excavación frenética"] = {
470335,
470336,
470339,
470357,
},
["Cancel Serving Food [DNT]"] = {
470342,
},
["Supercargador"] = {
470347,
},
["Aluvión aplastante"] = {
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
["Rompecuellos basurero"] = {
470382,
470384,
470385,
470393,
470906,
},
["Chirrido alarmante"] = {
470397,
},
["¡Tocar botones!"] = {
470404,
},
["Ciudadano liberado"] = {
470407,
},
["Excavating [DNT]"] = {
470408,
470571,
},
["Posar para una pintura"] = {
470410,
},
["Cosmetic - Explode, then Burn (Small) [DNT]"] = {
470413,
},
["Kill Credit: Posed for Painting [DNT]"] = {
470417,
},
["Elemental destacado asistido"] = {
470418,
},
["Descarga de relámpagos destacado"] = {
470419,
},
["Cadena de relámpagos destacado"] = {
470420,
},
["Choque de llamas destacado"] = {
470421,
},
["Ráfaga de lava destacado"] = {
470422,
},
["Choque de tierra destacado"] = {
470423,
},
["Terremoto destacado"] = {
470424,
},
["Guardatormentas destacado"] = {
470425,
},
["Elemental de tormenta destacado"] = {
470426,
},
["Ascensión destacado"] = {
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
["EXP de travesía de surcabismos"] = {
470431,
1258137,
1309854,
},
["Conversar"] = {
470432,
},
["Poder espeluznante"] = {
470433,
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
["Cazar con un zorro"] = {
470461,
470463,
470482,
},
["Desarmar armadura"] = {
470464,
470465,
},
["Rearmar armadura"] = {
470467,
},
["[DNT] Wind Effect"] = {
470470,
},
["Golpe de fuego sagrado"] = {
470471,
},
["Penitencia agostadora"] = {
470472,
},
["Golpe de telaraña"] = {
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
["Lanzamiento malévolo"] = {
470489,
},
["Tormentas inexorables"] = {
470490,
470491,
},
["Soltar minibombas"] = {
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
["Dejar la tormenta"] = {
470514,
470530,
471413,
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
["Abandonar tormenta"] = {
470521,
1216157,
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
["Suzie Aprietatuercas"] = {
470533,
},
["Channel: Earth Beam to Target [DNT]"] = {
470539,
},
["Hoja gemela"] = {
470540,
},
["Mina reptante"] = {
470542,
470543,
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
["Dar órdenes a la mina"] = {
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
["Ráfaga de pirofrío"] = {
470596,
},
["Palabra de las sombras: necrosis"] = {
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
["Gritos devastamentes"] = {
470609,
},
["Grito devastamentes"] = {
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
["Espinas arcanas"] = {
470628,
},
["Daga abrasadora"] = {
470634,
470636,
},
["Salva volcánica"] = {
470649,
470650,
470651,
470652,
},
["Inducción forzada"] = {
470668,
},
["Caja de cambios goblin"] = {
470673,
},
["Núcleo mecánico goblin"] = {
470674,
},
["Lujo máximo de Tragonublo"] = {
470675,
},
["[DNT] Detective Vision Test"] = {
470681,
},
["[DNT] Detective Vision Target"] = {
470682,
},
["Estallido de grasardiente"] = {
470684,
},
["Mecahiperactividad"] = {
470686,
470691,
470693,
470695,
},
["Invocar esbirro del Vacío atado"] = {
470689,
},
["Apropiarse"] = {
470694,
},
["Incursión del Vacío"] = {
470697,
},
["Trampa del Vacío"] = {
470698,
},
["[DNT] Winner Name Callout"] = {
470699,
470822,
},
["Descarga chispeante"] = {
470706,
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
["Trituración brillante"] = {
470726,
},
["Salto contundente"] = {
470727,
470756,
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
["Kaja'mordedura"] = {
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
["Parloteo tedioso"] = {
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
["Arrancar citrino cantante"] = {
470821,
},
["Invocación de trituradora"] = {
470825,
},
["Moco nocivo"] = {
470831,
470839,
470843,
},
["Spawn cast [DNT]"] = {
470838,
},
["[Do not Use][DNT]Wild Bite"] = {
470851,
},
["Kill Credit: Crystal Aligned (ERW)"] = {
470852,
},
["Ir en mochila cohete al Mercado de Excentricidades"] = {
470853,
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
["Eliminar Héroe del Pueblo"] = {
470863,
},
["AI Say To Player (Override Points) to Demon Creator"] = {
470869,
},
["Goblin Work [DNT]"] = {
470870,
},
["Gancho infestado"] = {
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
["Invasión de pulgas"] = {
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
["Motor: el Pozzik estándar"] = {
470881,
},
["Motor: GNZ Domavientos 9000"] = {
470882,
},
["Motor: G77C Ultra"] = {
470883,
},
["Abrir taller"] = {
470884,
},
["Transition Start Spell [DNT]"] = {
470885,
},
["Llevar fuegos artificiales extra"] = {
470888,
},
["[DNT] Forge Device"] = {
470893,
},
["<DNT> Area Trigger Visibility - O2a"] = {
470894,
},
["Desligando"] = {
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
["Golpes fantasma"] = {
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
["Notarizando documento"] = {
470911,
},
["Razeshi B."] = {
470914,
},
["Paquete de periódicos"] = {
470920,
},
["<DNT> Cancel Newspaper Delivery Aura"] = {
470921,
},
["Paper Delivered Ping"] = {
470922,
},
["Caparazón explosivo"] = {
470925,
470930,
470953,
470954,
},
["Pausa diaria - Primatriona"] = {
470927,
},
["Ruedas: rodadura cero"] = {
470928,
},
["Ruedas: Neumáticos 22H"] = {
470929,
},
["Ruedas: GE86 Avanzadas"] = {
470931,
},
["Turbo: combustible salvaje Mk. 0"] = {
470932,
},
["Recoger escritura notarizada"] = {
470933,
},
["Turbo: manivela"] = {
470934,
},
["Turbo: vapor"] = {
470935,
},
["Superioridad aérea"] = {
470937,
},
["Bocina básica"] = {
470938,
},
["La zumbadora"] = {
470939,
1223295,
},
["Concierto callejero"] = {
470940,
1223299,
},
["El viejo cansino y lento"] = {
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
["Poder puro"] = {
470952,
},
["[DNT] Ice Rink"] = {
470956,
},
["[DNT] Scarab Gong Cooldown"] = {
470958,
},
["Traqueteo"] = {
470960,
},
["Golpes"] = {
470965,
},
["Glifo de familiar arcano"] = {
470970,
470971,
},
["[DNT] Unbound Dissolve Out 2 sec"] = {
470972,
},
["<DNT> Learn Mount"] = {
470975,
},
["Resguardo del relámpago"] = {
470976,
},
["Electroexplosión sobrecargada"] = {
470979,
},
["Flatulencia corrosiva"] = {
470981,
},
["Corsario autoridad de tránsito"] = {
470984,
},
["Vehicle Hit Ping"] = {
470985,
},
["Inspección de contenedores"] = {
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
["Permiso de Escriba de almas"] = {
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
1225340,
1257770,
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
["Notarizando escritura"] = {
471049,
},
["Seguir la canción"] = {
471053,
471054,
471474,
},
["Piloto de Fogorrex"] = {
471057,
471142,
},
["Control de rugemotores"] = {
471058,
471059,
},
["Portal k'areshi"] = {
471060,
471061,
471062,
},
["Lo mejor de lo mejor"] = {
471063,
},
["Highlight Blocker [DNT]"] = {
471065,
1229284,
},
["Ascensión tradicional"] = {
471066,
},
["Glifo de ascensión tradicional"] = {
471067,
},
["[DNT] Dig Override"] = {
471068,
},
["[DNT] Crystal Scanner Missile"] = {
471069,
},
["Salchibum"] = {
471070,
471071,
471072,
},
["Trampa de cazador del Vacío de Alleria"] = {
471079,
},
["Trino difunto"] = {
471081,
471082,
},
["Rompetobillos"] = {
471088,
471467,
471470,
471477,
},
["Equipar caña de pescar"] = {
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
["Dark Tower RTC"] = {
471096,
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
["CANCELAR Mascota 1"] = {
471105,
},
["CANCELAR Mascota 2"] = {
471106,
},
["CANCELAR Mascota 3"] = {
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
["Character Clean Up Action"] = {
471129,
},
["[DNT] Waterwalk"] = {
471133,
},
["Nova arcana"] = {
471136,
473251,
1270012,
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
["Alma enferma"] = {
471159,
},
["Act 2 - Q03 - Group Stealth 01 - Alleria's Stealth Area Trigger [DNT]"] = {
471171,
},
["(DNT) Lightning Beam"] = {
471172,
},
["Colapso de cueva de Bargus"] = {
471173,
},
["[DNT] Rune VFX"] = {
471184,
},
["Gimiendo horriblemente"] = {
471187,
},
["Reparar batería"] = {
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
["Megaimán de Chatamaestro"] = {
471211,
471212,
1219661,
1219662,
},
["Entrega de botellas del Gallagio"] = {
471213,
471214,
},
["[DNT] Reshii Cloak Bark"] = {
471215,
},
["Peleíta"] = {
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
["On Quest Accept - Xal'atath"] = {
471220,
},
["Reemplazar"] = {
471222,
},
["Relámpago linderrisco"] = {
471223,
},
["Cañón rápido"] = {
471225,
1224669,
},
["[DNT] Capture Device - Impact"] = {
471230,
},
["Colmillo relámpago"] = {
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
["Recolectar basura"] = {
471243,
471254,
471255,
471260,
471292,
},
["Light Dash(DNT)"] = {
471244,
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
["Jugada de golf"] = {
471256,
},
["Disparo de aviso"] = {
471257,
},
["Descarga infundida"] = {
471258,
},
["Desperfecto"] = {
471259,
474059,
},
["Torretas antiaéreas del Vacío"] = {
471262,
},
["Animar descontroladamente"] = {
471274,
471276,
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
["Sacudón descomunal"] = {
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
["Agarrando desesperadamente"] = {
471312,
471328,
},
["[DNT] Undermine to Ringing Deeps"] = {
471314,
1213682,
},
["Mente de acero 1"] = {
471317,
},
["Mente de acero 2"] = {
471318,
},
["Mente de acero 3"] = {
471320,
},
["Mente de acero 4"] = {
471321,
},
["Mente de acero 5"] = {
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
["PH.Throw Axe"] = {
471334,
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
["Sobre el objetivo"] = {
471348,
474257,
},
["Diario de pesca - Aprender - Pez \"dorado\""] = {
471349,
},
["Punta de flecha de obsidiana"] = {
471350,
},
["¡Máxima potencia!"] = {
471352,
1215975,
1215979,
},
["[DNT] Spellvis for Tub Fire"] = {
471353,
},
["Aprender transfiguración: pala de bisoño"] = {
471354,
},
["Aprender transfiguración: remo de bisoño"] = {
471356,
471357,
},
["Ira relámpago"] = {
471358,
471370,
},
["Pez \"dorado\""] = {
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
["Intercambio de peces \"dorados\" de Rebeca"] = {
471368,
},
["Detonación de precisión"] = {
471369,
474199,
},
["Aprender transfiguración: cortacuellos tempestuoso de amo del saqueo"] = {
471377,
},
["Aprender transfiguración: estoque tempestuoso de amo del saqueo"] = {
471378,
},
["Aprender transfiguración: alfanje tempestuoso de amo del saqueo"] = {
471379,
},
["Aprender transfiguración: sello tempestuoso de amo del saqueo"] = {
471380,
},
["Aprender transfiguración: cañón de mano tempestuoso de amo del saqueo"] = {
471381,
},
["Mochivoladora de piloto de pruebas"] = {
471383,
},
["Aprender transfiguración: gorro galante de contramaestre"] = {
471384,
},
["Aprender transfiguración: protector de cabeza galante de contramaestre"] = {
471385,
},
["Aprender transfiguración: tricornio tempestuoso de amo del saqueo"] = {
471386,
},
["Aprender transfiguración: viejo parche de ojo de amo del saqueo"] = {
471387,
},
["Aprender transfiguración: viejo sombrero de amo del saqueo"] = {
471388,
},
["Aprender transfiguración: bufas tempestuosas de amo del saqueo"] = {
471389,
},
["Aprender transfiguración: mantón tempestuoso de amo del saqueo"] = {
471390,
},
["Aprender transfiguración: chaleco tempestuoso de amo del saqueo"] = {
471391,
},
["Aprender transfiguración: puños tempestuosos de amo del saqueo"] = {
471392,
},
["Aprender transfiguración: saqueadores tempestuosos de amo del saqueo"] = {
471393,
},
["Aprender transfiguración: cincha tempestuosa de amo del saqueo"] = {
471395,
},
["Aprender transfiguración: calzas tempestuosas de amo del saqueo"] = {
471396,
},
["Aprender transfiguración: trotafangos tempestuosos de amo del saqueo"] = {
471397,
},
["Invocar dron"] = {
471398,
1216105,
},
["Motocarnicería"] = {
471403,
471506,
471507,
471508,
471509,
471510,
471849,
471853,
},
["Pirata Aguasnegras"] = {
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
["Desaparecer dron"] = {
471410,
},
["Arrojado por la tormenta"] = {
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
["Recubrimiento oscuro"] = {
471423,
1216557,
},
["Tormenta enfocada"] = {
471424,
471425,
},
["Tromba concentrada"] = {
471426,
},
["Aerodinamización mejorada"] = {
471427,
},
["Precisión de volumen"] = {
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
["La maldición del legado perdido"] = {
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
["Asador aprietatuercas"] = {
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
["Fulgurejo"] = {
471479,
473464,
},
["Aprender hechizo: Fulgurejo"] = {
471488,
},
["[DNT]Cosmic spawn missile"] = {
471489,
472796,
472826,
},
["Explosión de lumbre"] = {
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
["Señal del expedicionario"] = {
471521,
},
["Glifo de ascensión enérgica"] = {
471527,
},
["Ascensión enérgica"] = {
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
["Zumbeja puntual"] = {
471538,
},
["Cancel Beam [DNT]"] = {
471539,
},
["Energizante de Rob"] = {
471548,
474376,
},
["Farol titilante"] = {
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
["Fasenáutica"] = {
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
["Rey de la matanza"] = {
471557,
1220677,
1220733,
},
["Leash Area Trigger [DNT]"] = {
471560,
},
["Thrayir, Ojos de la sirena"] = {
471562,
},
["Radio beat"] = {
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
["¡Disturbios!"] = {
471590,
},
["Enter Combat Phase [DNT]"] = {
471591,
},
["Cosmetic - Oily Smoke with Sparks (Chest)"] = {
471599,
},
["Expreso a Forjaz"] = {
471605,
473705,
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
["Disfraz de negociante"] = {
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
["Rastreador de muertes del jefe de la arena"] = {
471617,
},
["[DNT] Exhaust Vents Missiles"] = {
471618,
},
["Acometida tormentosa"] = {
471620,
471621,
471622,
},
["Dummy Aura - Disable Costume VOs [DNT]"] = {
471624,
},
["Ataque combinado"] = {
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
["Inferno-Bláster 3000"] = {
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
["Transmisión de órdenes"] = {
471652,
471659,
1216413,
},
["Poder de escalada"] = {
471654,
},
["Comenzar Rey Exánime"] = {
471655,
471656,
471657,
471658,
1214132,
1285800,
},
["Salva sostenida"] = {
471663,
471670,
471674,
471677,
471678,
},
["Rapidez de la noche"] = {
471664,
471672,
472224,
472226,
472227,
},
["Ofensiva: Tromba celestial"] = {
471665,
},
["Membrana limosa"] = {
471669,
},
["Granada carmesí"] = {
471671,
},
["Inmunidad a Agarre de la profundidad"] = {
471676,
},
["Marcador de teletransportación de Ve'nari"] = {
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
["TermoCélula"] = {
471687,
471688,
},
["Planta eléctrica"] = {
471689,
471690,
},
["ElectroEscudo-3000"] = {
471692,
},
["¡Revolucionar!"] = {
471693,
},
["Garfagarfio"] = {
471696,
},
["Aprender hechizo: Garfagarfio"] = {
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
["Recrecimiento coral"] = {
471732,
},
["Alga restauradora"] = {
471733,
},
["[DNT] Test Sound Gold Bolt"] = {
471735,
},
["Lanzar algas"] = {
471736,
471738,
471739,
471740,
1217456,
},
["[DNT] Test Sound Gold Channel Omni"] = {
471737,
},
["Enseñanzas de frioarcano"] = {
471742,
},
["Aliento de mar"] = {
471744,
},
["Aprender hechizo: Crocolisco de medianoche de amo del saqueo"] = {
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
["Favor del emperador"] = {
471761,
},
["Conjunto: Armadura de tela de Aspirante forjado"] = {
471764,
},
["Conjunto: Armadura de cuero de Aspirante forjado"] = {
471765,
},
["Conjunto: Armadura de malla de Aspirante forjado"] = {
471766,
},
["Conjunto: Armadura de placas de Aspirante forjado"] = {
471767,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador forjado"] = {
471768,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador forjado"] = {
471769,
},
["Conjunto: Armadura para druidas de Gladiador forjado"] = {
471770,
},
["Conjunto: Armadura para evocadores de Gladiador forjado"] = {
471771,
},
["Conjunto: Armadura para cazadores de Gladiador forjado"] = {
471772,
},
["Conjunto: Armadura para magos de Gladiador forjado"] = {
471773,
},
["Conjunto: Armadura para monjes de Gladiador forjado"] = {
471774,
},
["Conjunto: Armadura para paladines de Gladiador forjado"] = {
471775,
},
["Conjunto: Armadura para sacerdotes de Gladiador forjado"] = {
471776,
},
["Conjunto: Armadura para pícaros de Gladiador forjado"] = {
471777,
},
["Conjunto: Armadura para chamanes de Gladiador forjado"] = {
471778,
},
["Conjunto: Armadura para brujos de Gladiador forjado"] = {
471779,
},
["Conjunto: Armadura para guerreros de Gladiador forjado"] = {
471780,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador forjado de élite"] = {
471781,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador forjado de élite"] = {
471782,
},
["Conjunto: Armadura para druidas de Gladiador forjado de élite"] = {
471783,
},
["Conjunto: Armadura para evocadores de Gladiador forjado de élite"] = {
471784,
},
["Conjunto: Armadura para cazadores de Gladiador forjado de élite"] = {
471785,
},
["Conjunto: Armadura para magos de Gladiador forjado de élite"] = {
471786,
},
["Conjunto: Armadura para monjes de Gladiador forjado de élite"] = {
471787,
},
["Conjunto: Armadura para paladines de Gladiador forjado de élite"] = {
471788,
},
["Conjunto: Armadura para sacerdotes de Gladiador forjado de élite"] = {
471789,
},
["Conjunto: Armadura para pícaros de Gladiador forjado de élite"] = {
471790,
},
["Conjunto: Armadura para chamanes de Gladiador forjado de élite"] = {
471791,
},
["Conjunto: Armadura para brujos de Gladiador forjado de élite"] = {
471792,
},
["Conjunto: Armadura para guerreros de Gladiador forjado de élite"] = {
471793,
},
["Conjunto: Armadura de tela de Aspirante premiado"] = {
471794,
},
["Conjunto: Armadura de cuero de Aspirante premiado"] = {
471795,
},
["Conjunto: Armadura de malla de Aspirante premiado"] = {
471796,
},
["Parloro"] = {
471798,
473459,
},
["Aprender hechizo: Parloro (mascota)"] = {
471799,
},
["Tiempos de la carrera: Pista Rompenucas"] = {
471801,
},
["Tiempos de la carrera: Vertedero Vertiginoso"] = {
471802,
},
["Tiempos de la carrera: Camino del Casino"] = {
471803,
},
["Tiempos de la carrera: Acelerón Arenoso"] = {
471804,
},
["Flechas turbulentas"] = {
471810,
472635,
474681,
1253977,
},
["Petardo"] = {
471811,
},
["Conjunto: Armadura de placas de Aspirante premiado"] = {
471812,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador premiado"] = {
471813,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador premiado"] = {
471814,
},
["Conjunto: Armadura para druidas de Gladiador premiado"] = {
471815,
},
["Conjunto: Armadura para evocadores de Gladiador premiado"] = {
471816,
},
["Conjunto: Armadura para cazadores de Gladiador premiado"] = {
471817,
},
["Conjunto: Armadura para magos de Gladiador premiado"] = {
471818,
},
["Conjunto: Armadura para monjes de Gladiador premiado"] = {
471819,
},
["Conjunto: Armadura para paladines de Gladiador premiado"] = {
471820,
},
["Conjunto: Armadura para sacerdotes de Gladiador premiado"] = {
471821,
},
["Conjunto: Armadura para pícaros de Gladiador premiado"] = {
471822,
},
["Conjunto: Armadura para chamanes de Gladiador premiado"] = {
471823,
},
["Conjunto: Armadura para brujos de Gladiador premiado"] = {
471824,
},
["Conjunto: Armadura para guerreros de Gladiador premiado"] = {
471825,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador premiado de élite"] = {
471826,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador premiado de élite"] = {
471827,
},
["Conjunto: Armadura para druidas de Gladiador premiado de élite"] = {
471828,
},
["Conjunto: Armadura para evocadores de Gladiador premiado de élite"] = {
471829,
},
["Conjunto: Armadura para cazadores de Gladiador premiado de élite"] = {
471830,
},
["Conjunto: Armadura para magos de Gladiador premiado de élite"] = {
471831,
},
["Conjunto: Armadura para monjes de Gladiador premiado de élite"] = {
471832,
},
["Conjunto: Armadura para paladines de Gladiador premiado de élite"] = {
471833,
},
["Conjunto: Armadura para sacerdotes de Gladiador premiado de élite"] = {
471834,
},
["Conjunto: Armadura para pícaros de Gladiador premiado de élite"] = {
471835,
},
["Conjunto: Armadura para chamanes de Gladiador premiado de élite"] = {
471836,
},
["Conjunto: Armadura para brujos de Gladiador premiado de élite"] = {
471837,
},
["Conjunto: Armadura para guerreros de Gladiador premiado de élite"] = {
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
["Extracción de recuerdos"] = {
471859,
},
["On Quest Accept - Ch2 - start"] = {
471866,
},
["RP Scene 0002 Convo"] = {
471871,
},
["[DNT] Inspect Crystal"] = {
471873,
},
["Emerge VFX"] = {
471874,
},
["Aullido de líder de la manada"] = {
471876,
471877,
471878,
472324,
472325,
1223786,
},
["RP Scene No Casino Convo"] = {
471880,
},
["Grito de dracoleón"] = {
471881,
1222271,
},
["RP Scene Wrong Way Convo"] = {
471883,
471884,
471885,
471886,
471887,
471888,
},
["RP Scene 0003 Convo"] = {
471890,
},
["Escala de modificación 95-105%"] = {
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
["Cucahonda"] = {
471897,
},
["Escorrentía alquímica"] = {
471898,
1221526,
},
["Masticón"] = {
471899,
},
["Gafas"] = {
471900,
},
["Andrajín"] = {
471901,
},
["Risitas"] = {
471903,
},
["Mimilón"] = {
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
["Cangrejo de Ventura"] = {
471908,
},
["Cangrejo caparabomba"] = {
471909,
},
["Cangrejo de cueva"] = {
471910,
},
["Cangrejo de kaja"] = {
471911,
},
["Rana tropical"] = {
471912,
},
["Pura basura"] = {
471913,
},
["Cangrejo de caparazón pálido"] = {
471917,
},
["Puñomisil"] = {
471918,
},
["Muevebarriles de Aguasnegras"] = {
471920,
},
["Empresario de Ventura"] = {
471921,
},
["Sr. ABISMAL"] = {
471922,
1213429,
},
["Zapador de uso personal"] = {
471923,
},
["Lacayo Bonvapor"] = {
471924,
},
["Portachatarra Pantoque"] = {
471925,
},
["Tubería con fugas"] = {
471928,
473212,
},
["Rocío disolvente"] = {
471931,
473328,
},
["Alimaña Mark II"] = {
471932,
},
["Mini Fogorrex"] = {
471933,
},
["Gallobot verde lima"] = {
471934,
},
["Megamecagorila"] = {
471935,
},
["Ultrasaltarín EX"] = {
471937,
},
["Mecasaurio carmesí"] = {
471939,
},
["Profesor Puñetazos"] = {
471940,
},
["Mecataltuza"] = {
471941,
},
["Mecasaurio rompeolas"] = {
471942,
},
["Croatrón con resorte"] = {
471943,
},
["Mecasaurio veridiano"] = {
471944,
},
["Mini Torq"] = {
471945,
},
["Polluelo de hierro"] = {
471946,
},
["Lujodrilo"] = {
471948,
},
["RP Scene 0004 Convo"] = {
471949,
},
["RP Scene 0005 Convo"] = {
471950,
},
["Llamas ambulantes"] = {
471953,
471957,
471992,
474731,
1223999,
},
["RP Scene 0006 Convo"] = {
471955,
},
["RP Scene Halfway Convo"] = {
471956,
},
["RP Scene 0007 Convo"] = {
471958,
471989,
},
["Conjunto: Armadura de tela de Aspirante astral"] = {
471959,
},
["Conjunto: Armadura de cuero de Aspirante astral"] = {
471960,
},
["Conjunto: Armadura de malla de Aspirante astral"] = {
471961,
},
["Conjunto: Armadura de placas de Aspirante astral"] = {
471962,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador astral"] = {
471963,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador astral"] = {
471964,
},
["Conjunto: Armadura para druidas de Gladiador astral"] = {
471965,
},
["Conjunto: Armadura para evocadores de Gladiador astral"] = {
471966,
},
["Conjunto: Armadura para cazadores de Gladiador astral"] = {
471967,
},
["Conjunto: Armadura para magos de Gladiador astral"] = {
471968,
},
["Conjunto: Armadura para monjes de Gladiador astral"] = {
471969,
},
["Conjunto: Armadura para paladines de Gladiador astral"] = {
471970,
},
["Conjunto: Armadura para sacerdotes de Gladiador astral"] = {
471971,
},
["Conjunto: Armadura para pícaros de Gladiador astral"] = {
471972,
},
["Conjunto: Armadura para chamanes de Gladiador astral"] = {
471973,
},
["Conjunto: Armadura para brujos de Gladiador astral"] = {
471974,
},
["Conjunto: Armadura para guerreros de Gladiador astral"] = {
471975,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador astral de élite"] = {
471976,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador astral de élite"] = {
471977,
},
["Conjunto: Armadura para druidas de Gladiador astral de élite"] = {
471978,
},
["Conjunto: Armadura para evocadores de Gladiador astral de élite"] = {
471979,
},
["Conjunto: Armadura para cazadores de Gladiador astral de élite"] = {
471980,
},
["Conjunto: Armadura para magos de Gladiador astral de élite"] = {
471981,
},
["Conjunto: Armadura para monjes de Gladiador astral de élite"] = {
471982,
},
["Conjunto: Armadura para paladines de Gladiador astral de élite"] = {
471983,
},
["Conjunto: Armadura para sacerdotes de Gladiador astral de élite"] = {
471984,
},
["Conjunto: Armadura para pícaros de Gladiador astral de élite"] = {
471985,
},
["Conjunto: Armadura para chamanes de Gladiador astral de élite"] = {
471986,
},
["Conjunto: Armadura para brujos de Gladiador astral de élite"] = {
471987,
},
["Conjunto: Armadura para guerreros de Gladiador astral de élite"] = {
471988,
},
["Invocación de oso"] = {
471990,
471993,
1225858,
},
["RP Scene 0008 Convo"] = {
471991,
},
["RP Scene 0009 Convo"] = {
471994,
},
["Mordedura de oro"] = {
471996,
472069,
},
["Luz y sombra"] = {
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
["RP Scene 0010 Convo"] = {
472007,
},
["RP Scene 0011 Convo"] = {
472008,
},
["Arsenal: Armas de Aspirante forjado"] = {
472010,
},
["Arsenal: Armas de Gladiador forjado"] = {
472011,
},
["Arsenal: Armas de Gladiador forjado de élite"] = {
472012,
},
["Arsenal: Armas de Aspirante premiado"] = {
472013,
},
["Arsenal: Armas de Gladiador premiado"] = {
472014,
},
["Arsenal: Armas de Gladiador premiado de élite"] = {
472015,
},
["RP Scene 0012 Convo"] = {
472016,
},
["Reserva de Minahonda"] = {
472017,
},
["Gula energética"] = {
472019,
},
["Arsenal: Armas de Aspirante astral"] = {
472021,
},
["Arsenal: Armas de Gladiador astral"] = {
472022,
},
["Arsenal: Armas de Gladiador astral de élite"] = {
472023,
},
["RP Scene 0013 Convo"] = {
472024,
},
["RP Scene 0014 Convo"] = {
472025,
},
["Void Spark - Complete [DNT]"] = {
472026,
},
["RP Scene 0015 Convo"] = {
472027,
},
["Chau Sangre"] = {
472028,
472177,
472179,
472183,
472193,
472203,
1219478,
1222347,
},
["RP Scene 0016 Convo"] = {
472029,
},
["RP Scene 0017 Convo"] = {
472033,
},
["RP Scene 0018 Convo"] = {
472034,
},
["RP Scene 0019 Convo"] = {
472037,
},
["[DNT] Xal'aport on Player"] = {
472040,
},
["[Do not use][DNT]Intrepid Strike"] = {
472055,
},
["Desastre ardiente"] = {
472056,
472057,
},
["Runas cantantes"] = {
472065,
},
["Fijado: Rayo"] = {
472075,
},
["Fijados: Moneda y bomba"] = {
472076,
},
["Celeridad inestable"] = {
472077,
472085,
472086,
},
["Fijado: Llama"] = {
472078,
},
["Fijado: Moneda"] = {
472079,
},
["Fijado: Bomba"] = {
472080,
},
["Fijados: Moneda y rayo"] = {
472082,
},
["Fijados: Llama y bomba"] = {
472083,
},
["Fijados: Llama y moneda"] = {
472087,
},
["Fijados: Rayo y bomba"] = {
472088,
},
["Fijados: Rayo y llama"] = {
472089,
},
["Resucitar esqueletos"] = {
472093,
472105,
472106,
472107,
472108,
472119,
472147,
},
["[PH] Strengthen Cyrce's Circlet - REUSE"] = {
472099,
},
["Jefe goblin"] = {
472100,
472101,
1216936,
},
["No fijados"] = {
472123,
},
["Turbodrenador 5000"] = {
472125,
472127,
472350,
472580,
},
["Pericia en saneamiento singular 3"] = {
472152,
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
["Sobrecarga de Campo de chatarra 9001"] = {
472167,
},
["[DNT] Ping Bargus"] = {
472168,
472690,
},
["Recarga de Campo de chatarra 9001"] = {
472170,
472171,
},
["Sobrecarga inminente de Campo de chatarra 9001"] = {
472172,
},
["[DNT] Awaken Construct"] = {
472176,
},
["Romper la voluntad de Vesheen"] = {
472192,
},
["Manchitas"] = {
472194,
},
["Vórtice tempestuoso"] = {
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
["Despliegue de levantabot"] = {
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
["Módulo de reubicación"] = {
472219,
1215463,
1217281,
},
["Rencor abrasador"] = {
472220,
472222,
1221259,
1221791,
},
["Tótem de agua improvisado de Minaoro"] = {
472221,
},
["Rencor galvanizado"] = {
472223,
472225,
1221256,
1221790,
},
["Tótem de tierra nuevo de Minaoro"] = {
472230,
},
["Rugebombarda abrasadora"] = {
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
["Potenciar a Alleria"] = {
472240,
472250,
},
["[DNT] - disable flying"] = {
472249,
},
["Contaminantes en cuarentena"] = {
472251,
472252,
},
["Lanzador lunar"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Tótem de fuego reparado de Minaoro"] = {
472260,
},
["¡Sobrevive a la tormenta del Vacío!"] = {
472262,
},
["Cazador de visiones"] = {
472265,
472266,
472267,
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
["Llevando contaminantes"] = {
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
["Ignición chispestallido"] = {
472295,
472296,
472297,
472306,
1214687,
1218338,
},
["Ícono de llama"] = {
472308,
},
["Ícono de moneda"] = {
472309,
},
["Ícono de bomba"] = {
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
["11.0 Excavaciones - Nerubian01 - Duende atascado que se agita (Hufton)"] = {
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
["Resistir el poder de Vesheen"] = {
472328,
472344,
},
["Golpe resentido"] = {
472329,
},
["Terreno inspeccionado"] = {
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
["Rayo y bomba"] = {
472346,
472347,
473030,
473140,
473141,
},
["Armazón pacifista"] = {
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
["Invocaciones temibles"] = {
472352,
},
["Procesión divina"] = {
472361,
},
["El punto de vista de Brann"] = {
472362,
472422,
472964,
},
["[DNT] Unseeming Shift - +5 Stacks"] = {
472363,
},
["¡Sal de ahí!"] = {
472365,
},
["No pararse sobre las redes"] = {
472366,
},
["Act 2 - Q08 - Arator Halfway to Shadowlord Vesheen 02 - Conversation [DNT]"] = {
472367,
},
["Johnny Fenómeno"] = {
472369,
},
["Tótem de aire usado de Minaoro"] = {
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
["Levantar gato"] = {
472374,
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
["Implosión de fuerza perforante"] = {
472428,
1244993,
},
["Holding Cards [DNT]"] = {
472429,
},
["Holding Pool Floaties [DNT]"] = {
472430,
},
["Evangelización"] = {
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
["Rosa viva"] = {
472439,
},
["Web Hook Test"] = {
472441,
472444,
},
["[DNT] Inner Sanctum Arcane Storm"] = {
472442,
},
["¡Hola, camarada!"] = {
472445,
},
["Llevando a un goblin inconsciente"] = {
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
["Cargamisiles"] = {
472460,
},
["Recapturador mechaoscura"] = {
472461,
472462,
},
["Agarrador ancla 9000"] = {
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
["Furia úrsida"] = {
472476,
472478,
},
["Conjunto: Sobrehombros profundamente sentimentales"] = {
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
["Escoba de Lunargenta"] = {
472487,
1263739,
},
["Escoba de bruja del crepúsculo"] = {
472488,
},
["Escoba de bruja del cielo"] = {
472489,
},
["Contratación"] = {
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
["Conjunto: Sobrehombros sentimentales de bruja del cielo"] = {
472509,
},
["Conjunto: Sobrehombros sentimentales de bruja del crepúsculo"] = {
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
["Runa vantus: Rey cromado Gallywix"] = {
472521,
472591,
},
["11.1 Delves - Nerubians01 - V05 - Hookshot: Pt 2. Jump Charge (Hufton)"] = {
472522,
},
["Prisión de sacudetierras"] = {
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
["Infundir Vacío"] = {
472531,
472533,
},
["Laceración murtífera"] = {
472532,
1216151,
},
["Reinaldo"] = {
472536,
},
["Tormenta de flechas"] = {
472537,
472546,
472548,
472556,
472567,
472570,
472632,
472634,
472668,
474668,
474669,
474671,
474686,
1216449,
1216450,
1216451,
1216454,
1279950,
1279967,
1280012,
1297810,
1297811,
1297812,
},
["Runa vantus: Vexie y los rugemotores"] = {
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
["Desactivador de control"] = {
472557,
472646,
},
["Limpiar basura"] = {
472565,
472657,
474166,
},
["Pulsar botón amarillo"] = {
472572,
},
["Pulsar botón rojo"] = {
472573,
},
["Pulsar botón verde"] = {
472574,
},
["Pulsar botón azul"] = {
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
["Radiación arcana."] = {
472589,
472767,
},
["Vacío manifiesto"] = {
472590,
472667,
474416,
474417,
474418,
},
["Runa vantus: Rob'on, cabecillas de seguridad"] = {
472592,
472598,
},
["Runa vantus: Bandido manco"] = {
472593,
472599,
},
["Runa vantus: Piñonero Fulminamil"] = {
472594,
472600,
},
["Runa Vantus: Stix Basurero"] = {
472595,
472601,
},
["Runa vantus: Rik Beat"] = {
472596,
472602,
},
["Runa vantus: Caldero Carnicero"] = {
472597,
472603,
},
["[DNT] Wounded Broker Effect"] = {
472605,
},
["Instalar"] = {
472615,
472616,
472617,
472618,
472619,
472620,
},
["Replacement Hat"] = {
472624,
},
["Runa lazotormenta del invocarrunas"] = {
472636,
472637,
},
["11.1 Delves - Nerubians01 - V05 - Squishy Grub (Hufton)"] = {
472638,
},
["Trote porcino"] = {
472639,
472640,
},
["Desplegar minero MAXIGANANCIAS 9000"] = {
472641,
472643,
472644,
472645,
472851,
},
["Test Hotfix bug 10/2/24"] = {
472655,
},
["Enfocar fuego"] = {
472658,
472661,
474356,
1217450,
1217451,
1277546,
1277549,
},
["Vendaval de saetas"] = {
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
["¡Plof!"] = {
472688,
1215906,
1215908,
1298522,
1298523,
1304370,
},
["Camina con confianza"] = {
472693,
},
["Potenciar creación"] = {
472700,
},
["Ayudante"] = {
472701,
},
["Desgarrar realidad"] = {
472704,
472854,
472860,
472864,
},
["Ola umbría"] = {
472706,
474422,
474423,
474425,
1214546,
1214550,
1214608,
},
["Caparazón guardián"] = {
472707,
472708,
472710,
},
["Repeatable Event - Dastardly Duos - Score Placard"] = {
472711,
},
["Subir la apuesta"] = {
472718,
472720,
472721,
},
["Zapatos escurridizos"] = {
472719,
},
["Atadura de crin"] = {
472729,
472731,
},
["Chillido debilitante"] = {
472732,
472733,
472736,
472739,
472791,
474170,
1219491,
},
["Inspección de S3GUR1D4D"] = {
472737,
472748,
},
["Tirando de la sorpresa"] = {
472738,
},
["Escupitajo rociado"] = {
472745,
472746,
472758,
474129,
},
["Escupitajo rociador"] = {
472747,
472754,
},
["Oda a la Rompeolas"] = {
472752,
},
["Cortar insecto en trozos"] = {
472756,
},
["Arrojar cajón goblin"] = {
472760,
},
["Extracción de Vacío"] = {
472764,
1322632,
},
["Salpicadura babosa"] = {
472768,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Fast"] = {
472769,
},
["Contenedor de viscosidad de alta rentabilidad"] = {
472770,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Slow"] = {
472771,
},
["Cajón de viscosidad de mediana rentabilidad"] = {
472772,
},
["Caja de viscosidad de baja rentabilidad"] = {
472773,
},
["[DNT] Imbedded Crystal"] = {
472774,
},
["Leak Visual [DNT]"] = {
472775,
},
["Salpicadura de mugre"] = {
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
["Ficha: Rayo"] = {
472783,
},
["Descarga electrocutadora maliciosa"] = {
472784,
},
["Cargar pergaminos"] = {
472786,
},
["Carga de tempestad"] = {
472787,
},
["[DNT] Firebud Pollen Collect"] = {
472788,
},
["Summon Flametouched Mana Ray [DNT]"] = {
472789,
},
["Tirón agitado"] = {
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
["Gran kaplam de Brann"] = {
472803,
473634,
473645,
473646,
1213202,
},
["Crédito de muerte: Tablilla"] = {
472804,
},
["Succión inervadora"] = {
472808,
},
["[DNT] Unraveling Cosmetic"] = {
472810,
},
["Minero MAXIGANANCIAS 9000"] = {
472814,
},
["Lanzallamas de daño con el tiempo"] = {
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
["Tirón súbito"] = {
472841,
},
["Ruptura cortasfixiante"] = {
472843,
},
["Truco de cuerda genial"] = {
472848,
473716,
473721,
474076,
},
["Insertar ficha de bomba"] = {
472868,
},
["Utilidad: Grieta del Vacío"] = {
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
["Limpiar todas las apariciones"] = {
472876,
},
["Insertar ficha de rayo"] = {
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
["Hachazo óseo"] = {
472888,
474065,
},
["Insertar ficha de moneda"] = {
472889,
},
["Undermine Arena VO Cooldown Aura"] = {
472905,
},
["Guante G.R.A.V."] = {
472908,
472909,
472914,
473039,
473044,
473050,
},
["80 por ciento de salud"] = {
472911,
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
["Hunter - Pack Leader - Bear Summon - Dissolve"] = {
472934,
},
["[DNT] Ping Wastelanders for Barks"] = {
472936,
},
["Rayo y llama"] = {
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
["Random Arcane Beam Visual"] = {
472950,
1215891,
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
["Pestillo"] = {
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
["¡Ardeee!"] = {
472989,
},
["Reputation"] = {
472995,
1249784,
1260591,
},
["Completar cronoleyenda"] = {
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
["Bobina con dinamita"] = {
472999,
473027,
},
["Bobina de moneda prémium"] = {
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
["Moneda prémium"] = {
473017,
},
["Conjunto: Vestimentas de los cielos brillantes"] = {
473025,
},
["Conjunto: Vestimentas de los cielos radiantes"] = {
473026,
},
["Moneda y rayo"] = {
473029,
473142,
473143,
474664,
},
["Ritmos dominantes"] = {
473035,
473037,
1216646,
},
["Raíz perforante"] = {
473046,
473047,
},
["En busca de tentempiés"] = {
473056,
},
["Mordedura cruenta"] = {
473067,
},
["Limpia cadáveres"] = {
473069,
},
["Despertar del pantano"] = {
473070,
473081,
},
["Escupitajo sanguíneo"] = {
473071,
473076,
},
["Sangre negra hirviente"] = {
473072,
},
["¡Entretenimiento!"] = {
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
["Filtración de ácido"] = {
473086,
},
["Caparabombas anidadas"] = {
473087,
},
["Flamencos rabiosos"] = {
473088,
},
["Comida expirada"] = {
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
["Derrubio"] = {
473112,
473114,
473116,
473126,
1217802,
},
["Pala de bisoño"] = {
473118,
},
["Remo de bisoño"] = {
473120,
},
["Cortacuellos tempestuoso de amo del saqueo"] = {
473121,
},
["Estoque tempestuoso de amo del saqueo"] = {
473122,
},
["Alfanje tempestuoso de amo del saqueo"] = {
473123,
},
["Sello tempestuoso de amo del saqueo"] = {
473124,
},
["Cañón de mano tempestuoso de amo del saqueo"] = {
473125,
},
["Sabueso de roca Mica"] = {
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
["Trizaolas antigua de Soweezi"] = {
473137,
},
["Alineación de matriz cristalina"] = {
473145,
},
["Complete Siren Isle Puzzle [DNT]"] = {
473146,
},
["Carga del piloto"] = {
473147,
},
["Arreglar"] = {
473148,
},
["Explored (DNT)"] = {
473151,
},
["Roca embotellada"] = {
473162,
473163,
},
["Hiperbobina"] = {
473164,
},
["Irritados"] = {
473165,
},
["Extracción veloz"] = {
473168,
473176,
473177,
},
["Bien alimentado y grasiento"] = {
473173,
473181,
473183,
473184,
},
["Racha voltaica"] = {
473178,
},
["Manopla"] = {
473179,
},
["Trizaolas goblin de bronce"] = {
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
["Destrozar runa"] = {
473207,
},
["Summon Slimes [DNT]"] = {
473208,
},
["Activando - Destrozar runa"] = {
473210,
},
["Bocarda explosiva"] = {
473211,
},
["[DNT] Summon Void Creeper"] = {
473213,
473731,
},
["[DNT] Transform non party members"] = {
473225,
},
["Summon Hotrod, Reset 3"] = {
473231,
},
["[DNT] Summon Distressed Fox"] = {
473236,
},
["Reunir partidarios"] = {
473239,
},
["Embate titular"] = {
473242,
473243,
473246,
},
["RP Scene 0001 Jetpacks"] = {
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
["Dispersión de multitudes"] = {
473258,
},
["Sellando"] = {
473270,
1247800,
},
["Invocar trepador ligado"] = {
473272,
},
["Invocar observador ligado"] = {
473274,
},
["¡Activación de invenciones!"] = {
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
["Emisor de interferencias 2000"] = {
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
["Marinero de agua dulce"] = {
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
["Atuendo de oso"] = {
473326,
},
["Move Position [DNT]"] = {
473329,
},
["\"Applied Mixology\" - Arcane Swirly State Visual [DNT]"] = {
473334,
},
["Impacto amplificado"] = {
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
["Atuendo de dracoleón"] = {
473340,
},
["El Atesorado"] = {
473341,
},
["Set Bit [DNT]"] = {
473344,
},
["Voidstorm [DNT]"] = {
473345,
1223300,
},
["Misil periódico de sangre negra"] = {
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
["Portal a Páramos de Poniente"] = {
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
["Voltaje bifurcado"] = {
473376,
},
["Infierno de balas"] = {
473378,
},
["Detección de objetivo"] = {
473379,
},
["[DNT] Artifact Visible"] = {
473381,
},
["Sin mira"] = {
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
["Reconfiguración al lanzamiento de hechizos"] = {
473400,
},
["Reconfiguración al combate cuerpo a cuerpo"] = {
473401,
},
["¡Trampa!"] = {
473402,
},
["G.O.L.E.M Jr."] = {
473407,
},
["Campo minado"] = {
473415,
},
["Inspeccionar cristal"] = {
473418,
},
["Invocar a Alleria durante Ataque"] = {
473422,
},
["Alleria durante Ataque"] = {
473423,
},
["Siguiendo a la Oscuridad"] = {
473430,
},
["Jugo de trote"] = {
473434,
},
["Validation Aura - Recent [DNT]"] = {
473437,
},
["Teletransporte: Puerta del Sol Poniente"] = {
473442,
473542,
},
["Teletransporte: Palacio Mogu'shan"] = {
473444,
473559,
},
["Teletransporte: Cámaras Escarlata"] = {
473445,
473560,
},
["Teletransporte: Monasterio Escarlata"] = {
473446,
473562,
},
["Teletransporte: Scholomance"] = {
473447,
473563,
},
["Teletransporte: Monasterio del Shadopan"] = {
473452,
473564,
},
["Teletransporte: Asedio del Templo de Niuzao"] = {
473455,
473565,
},
["Teletransporte: Cervecería del Trueno"] = {
473456,
473566,
},
["Teletransporte: Cámaras Mogu'shan"] = {
473458,
473569,
},
["Teletransporte: Corazón del Miedo"] = {
473460,
473571,
},
["Summon Wyvern - FX"] = {
473461,
},
["Teletransporte: Veranda de la Primavera Eterna"] = {
473462,
473572,
},
["Teletransporte: Solio del Trueno"] = {
473463,
473573,
},
["Teletransporte: Asedio de Orgrimmar"] = {
473465,
473575,
},
["Hedor de putribranquias"] = {
473468,
},
["11.2 K'aresh - LS06 - Q03 - Flamethrower Backpack (SMART)"] = {
473470,
},
["Cancelar Siguiendo a la Oscuridad"] = {
473471,
},
["Pila de basura de Jani"] = {
473472,
},
["Putribranquias hediondo"] = {
473474,
473475,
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
["Sobrecargando el succionador"] = {
473489,
},
["De la muerte a la vida"] = {
473491,
1221200,
},
["Girar los carretes"] = {
473492,
},
["Mala medicina"] = {
473494,
1244943,
},
["Trampa reciente"] = {
473497,
},
["Subir al Surcanubes"] = {
473502,
473503,
},
["Wave 2 Complete Ping [DNT]"] = {
473505,
},
["Baño de combustible"] = {
473507,
},
["Wave 3 Complete Ping [DNT]"] = {
473509,
},
["Wave 4 Complete Ping [DNT]"] = {
473511,
},
["Festín de los Malditos"] = {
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
["Espiral mortífera"] = {
473519,
1215787,
1215790,
1215793,
1215810,
1215881,
1215884,
1215889,
1216453,
1216474,
1216745,
1216748,
1223240,
},
["Carcaj Brisaveloz"] = {
473523,
},
["Tanque vacío"] = {
473531,
1214332,
},
["Aluvión de puñetazos"] = {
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
["Liu soñoliento"] = {
473547,
},
["Nulobomba"] = {
473548,
1219334,
},
["P.I.U.P.I.U."] = {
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
["Bajar por elevador"] = {
473582,
},
["Runas de partida"] = {
473585,
},
["Salida de la bóveda"] = {
473586,
},
["Transportar batería"] = {
473587,
473807,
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
["Transportando batería"] = {
473592,
1294429,
},
["Sostener rifle de francotirador"] = {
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
["Arrojar batería cargada"] = {
473628,
473711,
473712,
},
["Event Choice Debugger [DNT]"] = {
473635,
},
["Mantenimiento reforzado"] = {
473636,
473638,
},
["Tajo feroz"] = {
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
["¡Fiebre de emoción!"] = {
473655,
473797,
1218060,
},
["Lanza del Vacío"] = {
473661,
1223889,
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
["C4Z4B0T1N"] = {
473679,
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
["Golpe con llave de tuerca"] = {
473691,
},
["[DNT] Power Gain Lockout"] = {
473692,
},
["Artilugios de carga eléctrica"] = {
473707,
473708,
473709,
473710,
473720,
474082,
474357,
1215335,
},
["Pistola de carga eléctrica"] = {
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
["Meeksi pelocrespo"] = {
473739,
},
["Meeksi patasuave"] = {
473741,
},
["Meeksi patarrodante"] = {
473743,
},
["Meeksi peluchái"] = {
473744,
},
["Meeksi robabrebaje"] = {
473745,
},
["Usando fuerza"] = {
473746,
},
["Turning Console On - AIcast"] = {
473749,
},
["Patada veloz"] = {
473753,
},
["Agotándose"] = {
473756,
473757,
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
["Corte rebanador"] = {
473772,
},
["Hurgando en la bolsa de basura"] = {
473773,
},
["[DNT] Abandon Teleport Pt 2 (JBO)"] = {
473774,
1214184,
},
["Encendiendo consola"] = {
473775,
},
["Escupitajo fétido"] = {
473776,
473782,
473784,
473786,
},
["Ropajes de relojería cobalto"] = {
473777,
},
["Ropajes de relojería dorados"] = {
473778,
},
["Ropajes de relojería verdes"] = {
473779,
},
["Ropajes de relojería violeta"] = {
473780,
},
["Use Force - AIcast"] = {
473783,
},
["¡Rescataste al gato!"] = {
473785,
},
["Bilis fétida"] = {
473788,
473789,
},
["Sostener sombrilla"] = {
473790,
},
["Amplificación resonante"] = {
473791,
},
["Taplist Aura [DNT]"] = {
473792,
},
["¡Amplificación resonante!"] = {
473793,
473796,
},
["Cuchillas venenosas"] = {
473794,
473795,
},
["Spawn Rare [DNT]"] = {
473798,
},
["CHATARRA terminada"] = {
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
["Castigo fanático"] = {
473816,
473817,
473821,
473825,
1214911,
},
["Canalizando Vacío"] = {
473829,
},
["Invocar a Narathe"] = {
473833,
},
["Protección de Narathe"] = {
473834,
1221590,
},
["Vientos a babor"] = {
473842,
},
["Vientos de estribor"] = {
473843,
},
["Impulso sombrío"] = {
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
1304935,
},
["Gold Counter [DNT]"] = {
473889,
473890,
473891,
473892,
473893,
},
["Pegotificación"] = {
473895,
473903,
473913,
1297306,
1297309,
1297310,
},
["Escudo de pegabsorción"] = {
473904,
1297307,
},
["Anciano del conocimiento"] = {
473909,
},
["Colocando matriz de defensa del Vacío"] = {
473917,
},
["Expulsar baba"] = {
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
["Guau-guau a cuerda"] = {
473942,
},
["Ladrador a cuerda"] = {
473945,
},
["Saqueo de esencia"] = {
473949,
473950,
},
["\"Patito amigo\""] = {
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
["Tiburón del azar"] = {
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
["Amigo sacerdote kóbold"] = {
473974,
},
["Kaja'Cola eXtrema"] = {
473977,
},
["Megalata de Kaja'Cola eXtrema"] = {
473978,
},
["Multipaquete de Kaja'Cola"] = {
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
["Taladro de terremoto"] = {
474004,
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
["Contenedor de quejas 9000"] = {
474020,
474058,
},
["Sustituto de carne ultrapasteurizada"] = {
474023,
474027,
1220579,
},
["Sentarse sobre el cajón"] = {
474024,
474139,
1215460,
},
["Cajón arathi"] = {
474025,
},
["Lanzamiento de hacha"] = {
474028,
474060,
474062,
474157,
1214637,
1214641,
1214647,
1214655,
1214663,
1214668,
1215561,
1218176,
1287456,
},
["Arpones de recuperación de clientes"] = {
474029,
474030,
},
["Machaque del Vacío"] = {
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
["Cola de lanzamiento: Vínculo de relámpago"] = {
474070,
},
["Bot Cleanup [DNT]"] = {
474071,
},
["Teletransporte a Trabalomas"] = {
474073,
},
["Corte agitado"] = {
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
["Boca de dragón prismático"] = {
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
["Oleada séptica"] = {
474092,
474098,
474125,
},
["Licencia para gestionar residuos"] = {
474096,
},
["Repulsión de basura"] = {
474097,
},
["Alijo de suministros de Cristalia"] = {
474100,
},
["Proyectil de sangre 3"] = {
474101,
},
["Maldición de oscuridad"] = {
474102,
474105,
474151,
1215803,
1215849,
1219505,
1253834,
},
["Bocadillo para boca de dragón verde azulado"] = {
474103,
},
["Desatar oscuridad"] = {
474104,
474107,
474123,
474519,
1214628,
1214631,
},
["Bocadillo para boca de dragón lodoso"] = {
474106,
},
["Bocadillo para boca de dragón entintado"] = {
474108,
},
["Bocadillo para boca de dragón estofado en Kaja'Cola"] = {
474109,
},
["Bocadillo para boca de dragón imbuido de la tormenta"] = {
474110,
},
["Bocadillo para boca de dragón real"] = {
474111,
},
["Bocadillo para boca de dragón carmesí"] = {
474112,
},
["Bocadillo para boca de dragón arenoso"] = {
474113,
},
["Latas de mecagenio"] = {
474119,
474130,
474140,
1216391,
},
["Invocar a Plumaval"] = {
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
["Proyectil de moneda 3"] = {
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
["Dejar cajón de Cristalia"] = {
474144,
},
["Arrojar cajón de Cristalia"] = {
474145,
},
["Noire Royal"] = {
474147,
1215104,
1215125,
1215147,
},
["Florecimiento en masa"] = {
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
["Desperdicio"] = {
474165,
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
["Crear diario kultirano transcripto"] = {
474207,
},
["Apenas en una pieza"] = {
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
["Sobrecargar torretas"] = {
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
["Taladrazo"] = {
474271,
},
["Kill Credit: Door Rune"] = {
474281,
},
["Fórmula inestable"] = {
474282,
474283,
},
["Llamar peón"] = {
474284,
},
["Frenesí energizante"] = {
474285,
},
["Dejar barril de alquitrán"] = {
474299,
},
["Cast Portal [DNT]"] = {
474303,
},
["Oscuridad absoluta"] = {
474305,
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
["Vínculo de relámpago"] = {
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
["Enloquecida por vileza"] = {
474365,
},
["Lost Mind Follow Advert"] = {
474368,
},
["Empujar y arrastrar"] = {
474389,
},
["[DNT] Hold Device"] = {
474392,
},
["[DNT] Fishing Pole"] = {
474394,
},
["Muelequipos"] = {
474406,
},
["Invocar demoniovil"] = {
474408,
1251778,
1251781,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["Optional Credit [DNT]"] = {
474411,
},
["Esparcir cenizas"] = {
474413,
474433,
474443,
},
["Absorbente de energía"] = {
474415,
},
["Disfraz de surcabismos"] = {
474420,
},
["Radiación de lata"] = {
474424,
},
["Repeatable Event - Dastardly Duos - Prop - Palm Tree 01"] = {
474427,
},
["Force Stand [DNT]"] = {
474428,
},
["Repeatable Event - Dastardly Duos - Prop - destroyed"] = {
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
1223171,
1285692,
},
["Pies de plumas"] = {
474441,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Nemesis Invader Repelled"] = {
474446,
1255265,
},
["Detonación de lata"] = {
474447,
},
["Impacto estruendoso"] = {
474448,
},
["[DNT] Cast Around a Player"] = {
474450,
474452,
},
["Megadescarga"] = {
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
["Electrocución restauradora"] = {
474463,
},
["Irradiación menor"] = {
474467,
474470,
},
["Inmunidad a Agarre abisal"] = {
474469,
},
["Matón del Gallagio"] = {
474471,
},
["Arcón bien fabricado"] = {
474472,
474474,
},
["Energía arcana"] = {
474476,
1242084,
1242086,
},
["Energía inicial"] = {
474477,
1253889,
1253919,
},
["Reabastecimiento de energía"] = {
474479,
},
["Meca inestable"] = {
474480,
},
["Energizador"] = {
474488,
},
["Toalla limpia recibida"] = {
474491,
474493,
},
["Embate repulsor"] = {
474496,
},
["Kill Credit - Thalyssra Quests (NJS)"] = {
474505,
},
["Despejamultitudes"] = {
474514,
474517,
},
["Traje de buceo"] = {
474520,
474533,
},
["Mano espectroyugo"] = {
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
["Repeatable Event - Dastardly Duos - Prop - Get Hit"] = {
474538,
},
["Círculo de los sueños"] = {
474541,
},
["Vigor de oso"] = {
474542,
},
["Masacre en el Frontal"] = {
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
["Sacudir la tierra"] = {
474551,
474554,
},
["Repeatable Event - Dastardly Duos - Prop - Planter 01"] = {
474555,
},
["[DNT] Black Blood Crates Back Attached"] = {
474556,
},
["Planeador de plata"] = {
474560,
},
["Planeador saqueado"] = {
474566,
},
["[DNT] Noise Pollution"] = {
474569,
1213706,
},
["Implosión mayor"] = {
474575,
474647,
474649,
},
["Repeatable Event - Dastardly Duos - Prop - Palm Light"] = {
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
["Ropajes del Festival Lunar"] = {
474638,
},
["Ropajes del Festival Lunar - Rosa"] = {
474639,
},
["Ropajes del Festival Lunar - Púrpura"] = {
474640,
},
["Ropajes del Festival Lunar - Verde azulado"] = {
474641,
},
["[DNT] Blood of K'aresh Crust"] = {
474642,
},
["Utilidad: Invocar a Plumaval"] = {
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
["Pulso de carga eléctrica"] = {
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
["Caracol ponzoñoso"] = {
474700,
474702,
1217352,
},
["Caracol venenoso"] = {
474709,
},
["La mejor ofensiva"] = {
474710,
},
["Espiral de las sombras"] = {
474713,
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
["Vacío purificado"] = {
474725,
},
["Influencia de alguien"] = {
474726,
},
["Aura demoníaca"] = {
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
["Escudo de carga eléctrica"] = {
474755,
1222948,
},
["Escena de Renzik y Gazlowe"] = {
474761,
},
["Delve Bountiful Debug (DNT)"] = {
474764,
},
["Entrega para el mismo día"] = {
474765,
474766,
556607,
},
["Summon Vehicle [DNT]"] = {
474770,
},
["Enfoque de súcubo"] = {
734275,
1213827,
},
["Fustigamiento"] = {
789793,
},
["Revelación brillante"] = {
936051,
1049296,
},
["Cargamento vil-imbuido"] = {
1201553,
1217099,
1217100,
1219631,
},
["Asustar cachorro linderrisco"] = {
1213135,
},
["Aura de cría de dracoleón asustado"] = {
1213137,
},
["¡Horas extra!"] = {
1213139,
1213656,
},
["Azerita pulsante"] = {
1213142,
},
["Ácido putrefacto"] = {
1213150,
1213151,
1213152,
},
["Piso electrificado"] = {
1213153,
1213154,
},
["Score [DNT]"] = {
1213158,
1213186,
},
["Devolución de oro"] = {
1213162,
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
["Recarga de arpón"] = {
1213179,
1213182,
},
["Represurización de arpón"] = {
1213181,
},
["Aura dorada"] = {
1213193,
1216798,
},
["[DNT] Unstable Prototype Countdown"] = {
1213194,
},
["Arrogancia dorada"] = {
1213195,
1213197,
1213198,
1227600,
},
["Sniper Rifle Visual [DNT]"] = {
1213199,
},
["Tomar fragmento"] = {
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
["Tanque de presurización"] = {
1213292,
},
["Override Test [DNT]"] = {
1213302,
},
["Dr. Sanatarra"] = {
1213303,
1213423,
1213424,
1213431,
1214057,
1214140,
1214908,
},
["Granada aturdidora"] = {
1213327,
},
["Frase clásica de abismos"] = {
1213330,
},
["Adjunto"] = {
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
["Piloto del Sr. ABISMAL"] = {
1213350,
1220967,
1220969,
},
["Sierra gritante"] = {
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
["Electrochoque masivo"] = {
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
["Códice del Archivista"] = {
1213428,
},
["Ojos poderosos"] = {
1213430,
},
["Lente de casa de la risa"] = {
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
["Granada pegoblinosa"] = {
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
["Proyectil oscuro"] = {
1213469,
},
["¡Desperfecto!"] = {
1213474,
},
["Yo enfadarme"] = {
1213497,
1217971,
},
["Adjuntar"] = {
1213508,
1215345,
1215599,
},
["Glifo de disparo de pistola crepuscular"] = {
1213512,
1213567,
1213581,
},
["Glifo de disparo de pistola dorado"] = {
1213514,
1213568,
1213582,
},
["Glifo de disparo de pistola de almirante"] = {
1213515,
1213569,
1213583,
},
["Glifo de disparo de pistola Aspafresno"] = {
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
["Plantilla de glifo siempreverde"] = {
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
["Kit de construcción de mecasaurio para tontos"] = {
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
["Glifo de disparo de pistola Velasangre"] = {
1213570,
1213584,
},
["Lata"] = {
1213585,
1217284,
1217285,
1281743,
},
["Vehicle Ride - Create Conversation [DNT]"] = {
1213590,
1217478,
},
["Instintos agudizados a la perfección"] = {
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
["Ráfaga sigilosa"] = {
1213615,
1213703,
1284123,
},
["Neumáticos 22H"] = {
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
["Equipo inicial de surcabismos"] = {
1213630,
1246296,
1269869,
1298425,
},
["Bolsa sorpresa decorativa de surcabismos"] = {
1213632,
1246295,
1269871,
1298426,
1316982,
},
["Cazador de demonios de devoración"] = {
1213636,
1256964,
1256968,
},
["Gran aplastador"] = {
1213641,
},
["Campos eléctricos"] = {
1213652,
},
["Cliente insatisfecho"] = {
1213658,
},
["Flamenco de jardín decorativo"] = {
1213663,
},
["Toxiplaga"] = {
1213671,
},
["Persecución poltergeist"] = {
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
["Aplastatierra"] = {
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
["A derribar"] = {
1213707,
1213785,
1289689,
},
["[UNUSED] Jumbo Void Laser"] = {
1213750,
},
["Brújula de sacredito"] = {
1213753,
},
["Unidad de reciclaje principal"] = {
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
["Maldición de desesperanza"] = {
1213776,
1289690,
},
["Bark Trigger [DNT]"] = {
1213777,
},
["Cancel Quest (DNT)"] = {
1213782,
},
["Torre"] = {
1213783,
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
},
["Teñido de púrpura"] = {
1213796,
1214333,
},
["Baño en sangre"] = {
1213797,
1213832,
},
["Pistola de clavos"] = {
1213805,
},
["Metamorfosis posible"] = {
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
["Rugechasquido"] = {
1213821,
},
["Duro de teñir"] = {
1213823,
1213824,
1213825,
},
["Escarabites"] = {
1213831,
},
["Kill Credit - Magic Message (NJS)"] = {
1213835,
},
["Repeatable Event - Dastardly Duos - Trash - Highlight"] = {
1213836,
},
["Bloqueo energético"] = {
1213837,
1213847,
1213856,
1252116,
1252137,
},
["Conjunto: Panoplia de ceratejido sin prender"] = {
1213839,
},
["Conjunto: Caparazón micónico"] = {
1213840,
},
["Conjunto: Cadenas del mar estigio"] = {
1213842,
},
["Conjunto: Égida de estrellas ocultas"] = {
1213843,
},
["FF - Devourer Attack - 3 - Boss Spawn - COSMETIC"] = {
1213846,
},
["Desborde de correspondencia"] = {
1213857,
},
["Arsenal: Armamento de Cristalia"] = {
1213858,
},
["Ultraje aceitoso"] = {
1213859,
1213860,
1214576,
},
["Salida ardiente de Engranix"] = {
1213865,
},
["Adiosito"] = {
1213867,
1213868,
},
["Rayo de energía"] = {
1213871,
1259985,
1259986,
1259987,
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
["Repartir correspondencia"] = {
1213883,
1213911,
1213920,
1213942,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213887,
},
["Golpear y correr"] = {
1213890,
},
["[DNT] Hold Luggage"] = {
1213899,
},
["Domador de pelucháis"] = {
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
["Vómito desdichado"] = {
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
["Dispersar multitud"] = {
1213950,
},
["Montar trizaolas goblin poco confiable"] = {
1213954,
},
["Cañón de fundición"] = {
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
["Protocolo archivístico"] = {
1213973,
},
["Himno de la Llama"] = {
1213975,
},
["[DNT] The Cartels of Undermine Renown Unlock"] = {
1213980,
},
["Explosivos mechaoscura"] = {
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
["Detonación mechaoscura"] = {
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
["Electroescudo"] = {
1214000,
},
["Goblin Eat Hot Dog, Sit Chair [DNT]"] = {
1214014,
},
["11.2 - FF - Devourer Attack - COSMETIC - Shadow Impact"] = {
1214018,
},
["Gancho suelto"] = {
1214023,
},
["Llevando bomba de telaraña"] = {
1214026,
},
["Destruir objetivos de asalto"] = {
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
["Tesoro pirata chamuscado por la tormenta"] = {
1214033,
},
["Energía conectada"] = {
1214044,
},
["Generic - Despawn if Aura Expired [DNT]"] = {
1214047,
},
["Desvío de energía a los escudos"] = {
1214052,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214054,
},
["Agentes de Brewston"] = {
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
["Chillido territorial"] = {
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
["Undermine - Kajamite - Caster"] = {
1214106,
},
["Undermine - Kajamite - Melee"] = {
1214107,
},
["Undermine - Kajamite - Ranged"] = {
1214108,
},
["Undermine - Cartels - Ranged"] = {
1214109,
},
["Undermine - Cartels - Caster"] = {
1214111,
},
["Undermine - Cartels - Melee"] = {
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
["Summon Undermine - Kajamite - Personal Boss"] = {
1214116,
},
["Summon Undermine - Cartels - Personal Boss"] = {
1214119,
},
["Poder ascendiente"] = {
1214123,
1220717,
},
["Bomba de tiempo pateable"] = {
1214126,
},
["[DNT] Maintain Summon Rat!"] = {
1214127,
},
["Tonadas ratásticas"] = {
1214129,
1214134,
},
["Explosión temporizada"] = {
1214130,
},
["Combinar megamecapoderes"] = {
1214131,
},
["Impacto ardiente"] = {
1214133,
1217351,
},
["Treasure - Complex 03 - P.O.S.T. Master 2.0 Teleport Back Impact [DNT]"] = {
1214141,
},
["Sueños invernales"] = {
1214142,
},
["Lanzador de bombas de tiempo"] = {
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
["Encendido"] = {
1214181,
},
["Abandon Teleport[DNT]"] = {
1214186,
},
["OLD OLD"] = {
1214189,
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
["Humos oscuros"] = {
1214209,
},
["11.1 Delves - Nerubians04 - V05 - Pickup Object + Load Ballista: Summon Object (Hufton)"] = {
1214211,
},
["[DNT]Bronze Dragon Sleep Aura"] = {
1214212,
},
["Impacto hendedor"] = {
1214217,
1214222,
1214226,
},
["¡Capturado!"] = {
1214221,
1224385,
},
["Teletransportador remoto"] = {
1214227,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Blindaje de clase Armagedón"] = {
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
["Muro enraizado"] = {
1214237,
},
["[DNT] Crab Spawn"] = {
1214243,
},
["[DNT] Covered in Kaja'mite"] = {
1214247,
},
["Kaja'poder"] = {
1214250,
1214252,
1219679,
},
["Tomando pedidos"] = {
1214253,
},
["Ping Ottuk (DNT)"] = {
1214255,
},
["¡Eufórico!"] = {
1214260,
},
["Rayo destrozamentes"] = {
1214262,
1214344,
},
["Géiser de babas"] = {
1214264,
},
["Mancha de sangre negra"] = {
1214265,
1214267,
},
["Land Effect Chooser"] = {
1214277,
},
["Black Blood Beam Cosmetic"] = {
1214282,
},
["Registro de sacredito"] = {
1214287,
},
["Enfoque de maestro de forja"] = {
1214288,
},
["Recolector del Vacío"] = {
1214311,
1214312,
},
["Recolector de esporas del Vacío"] = {
1214316,
},
["Remover dispositivo de la Guardia de las Sombras"] = {
1214321,
},
["Fragmentos miniatura de reliquia amorfa"] = {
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
["Fragmento de ídolo de porcelana con punta de flecha"] = {
1214336,
},
["Plantar bombas"] = {
1214337,
},
["Explosión de pila de bombas"] = {
1214338,
1214341,
1214343,
},
["Fragmentos del ídolo de hierro no tan irrompible"] = {
1214339,
},
["Fragmentos de singularidad"] = {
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
["Fragmentos gigantes de reliquia amorfa"] = {
1214350,
},
["Hobgoblin Crate Hold (Top Only) [DNT]"] = {
1214353,
},
["[DNT] Game Points"] = {
1214354,
},
["Cambio de efimeria"] = {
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
["Onda de sangre negra"] = {
1214363,
1214412,
},
["Ping AWAY [DNT]"] = {
1214368,
},
["¡¡¡DESTRUCCIÓN TOTAL!!!"] = {
1214369,
1214448,
1214590,
1230347,
},
["[DNT] Cancel Maintain Danagh Summon"] = {
1214375,
},
["Sostener la bebida de Chon"] = {
1214396,
1214516,
1214517,
},
["Regeneración sanguínea"] = {
1214404,
},
["Sostener la bebida de Chen"] = {
1214420,
1214514,
1214515,
},
["Repeatable Event - Dastardly Duos - First Run - Quest Credit"] = {
1214431,
},
["Configurando dial"] = {
1214433,
1214452,
},
["Conjunto: Vestimentas de escriba de runas"] = {
1214435,
},
["Conjunto: Traje de explorador sanguíneo"] = {
1214436,
},
["Conjunto: Atavío desuellahidras"] = {
1214437,
},
["Conjunto: Armadura rompemareas"] = {
1214438,
},
["Conjunto: Ropajes de farolero aventurero"] = {
1214439,
},
["Conjunto: Ropajes de caminante sagrado"] = {
1214441,
},
["Infusión de fuego demoníaco"] = {
1214442,
},
["Conjunto: Prendas de ocio de playa paradisíaca"] = {
1214443,
},
["Conjunto: Ropas asoleadas"] = {
1214444,
},
["Conjunto: Traje de brutón oxidado"] = {
1214445,
},
["Conjunto: Prendas de ocio para pasear en los Mares del Sur"] = {
1214446,
},
["Conjunto: Prendas de atuendo salvaje"] = {
1214447,
},
["[DNT] Give Meat"] = {
1214449,
},
["Conjunto: Uniforme de embajador despierto"] = {
1214450,
},
["Arthas Transform [DNT]"] = {
1214456,
1216626,
1218333,
},
["Nudo de sangre"] = {
1214458,
1214812,
},
["Disparo especial"] = {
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
["Rezo sanador"] = {
1214471,
},
["Ataque de entrenamiento"] = {
1214474,
},
["Orgullo del príncipe"] = {
1214476,
},
["Revés experto"] = {
1214478,
},
["Revestimientos siniestros"] = {
1214483,
},
["Asalto sangriento"] = {
1214486,
},
["Esperando atención"] = {
1214487,
},
["Conjunto: Atuendo de friegasentina"] = {
1214488,
},
["Conjunto: Atuendo de marinero robado"] = {
1214489,
},
["Conjunto: Atuendo manchado de sal"] = {
1214490,
},
["Reseña mordaz"] = {
1214492,
1257877,
1257981,
},
["No en llamas"] = {
1214498,
},
["Goblin Sign hold and Sit [DNT]"] = {
1214499,
},
["Cañón sangriento"] = {
1214503,
1214505,
},
["Ingenio goblin"] = {
1214504,
},
["Efecto de portal: Tormenta del Vacío"] = {
1214506,
},
["Portal: Tormenta del Vacío"] = {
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
["Escritorio de bolsillo"] = {
1214519,
},
["Vacío voraz"] = {
1214523,
},
["[DNT] Testing Dummy Anim Kit"] = {
1214524,
1233083,
1233087,
},
["Convertirse en energía de fase"] = {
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
["Carretes"] = {
1214544,
},
["Explosión arándana deluxe"] = {
1214551,
1248417,
},
["Salchicha en un pincho LARGO"] = {
1214552,
},
["Carretes aturdidores"] = {
1214553,
},
["Estallido de ostras omega"] = {
1214555,
1248415,
},
["Apocalipsis naranja definitivo"] = {
1214556,
1248410,
},
["Ensañamiento explosivo"] = {
1214558,
1214562,
},
["Carretes con calaveras"] = {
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
["Locura mangoro suprema"] = {
1214574,
1248416,
},
["Sabor original clásico de Kaja"] = {
1214575,
1248409,
},
["Bajón de energía de Kaja'Cola"] = {
1214577,
1248411,
},
["Pico de azúcar de Kaja'Cola"] = {
1214578,
1248412,
},
["Tormenta de sabores de Kaja'Cola"] = {
1214579,
1248413,
},
["Pico de dulzura de Kaja'Cola"] = {
1214580,
1248414,
},
["Mota del Vacío"] = {
1214582,
1214610,
1214619,
},
["¡Presentamos la Guardia goblin de lujo!"] = {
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
["Llave rúnica de torbellino"] = {
1214592,
},
["Llave rúnica atronadora"] = {
1214593,
},
["Insignia de fan de Kaja'Cola"] = {
1214596,
},
["Mota del Vacío A"] = {
1214597,
},
["Esnórquel goblin"] = {
1214605,
},
["Invocar gusano vil"] = {
1214606,
1214613,
},
["Bombazo bombástico"] = {
1214607,
1214611,
1214616,
1214642,
1216444,
1216445,
},
["Cancel Aura: Carrying an Unconscious Goblin"] = {
1214615,
},
["(DNT) Override - Put Down the Goblin"] = {
1214617,
},
["Chillidos de arenga"] = {
1214620,
1214625,
},
["Piscina de bombas"] = {
1214621,
},
["Ranura para mota de Vacío"] = {
1214627,
},
["Plataforma rebotadora"] = {
1214633,
1214635,
1214639,
1214648,
},
["Tobogán de oro"] = {
1214643,
},
["Luz vil"] = {
1214646,
},
["Mists Timewalking Marker"] = {
1214654,
},
["Gruñido frenético"] = {
1214656,
},
["Machaque sangriento"] = {
1214657,
},
["¡Oro!"] = {
1214660,
},
["Torrente del Vacío"] = {
1214665,
1214714,
1215010,
1215786,
1270344,
},
["Tecnología de protección premium"] = {
1214670,
1214672,
},
["Réplica de azerita"] = {
1214673,
},
["Descarga de kaja'mita"] = {
1214674,
},
["Agitar y rociar"] = {
1214677,
},
["[DNT] Evolved Spawn Spell"] = {
1214678,
},
["Piquetazo"] = {
1214679,
},
["[DNT] Snapdragon Progress Update"] = {
1214684,
},
["Armas de carga eléctrica"] = {
1214689,
},
["[DNT] Teleporter: Set Data Element"] = {
1214709,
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
["Provocación desmoralizante"] = {
1214738,
1214739,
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
["Repeatable Event - Dastardly Duos - Mob - Damage Tracker"] = {
1214793,
},
["Rowdy Crowd (DNT)"] = {
1214795,
1220486,
},
["Cancelar aura: Pulverizador de medicina"] = {
1214797,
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
["Ocupar trituradora antianticongelante"] = {
1214820,
1214821,
},
["¡Yo hice eso!"] = {
1214823,
},
["¡No, yo hice eso!"] = {
1214826,
},
["Anulador de retroalimentación"] = {
1214829,
},
["[DNT] A Threatening Letter"] = {
1214833,
},
["Lanzar contenedor"] = {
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
["Bomba de gelibum"] = {
1214837,
},
["Gelibum"] = {
1214838,
1214984,
},
["[DNT] Interrupt Proc Checker"] = {
1214840,
},
["[DNT] Misplaced Work Order"] = {
1214841,
},
["Charco inmundo"] = {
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
["Pilotear trituradora"] = {
1214854,
},
["Detonación de gelibum"] = {
1214855,
1214870,
},
["Pintura: Neutro"] = {
1214860,
},
["Pintura: Azul balanceo"] = {
1214861,
},
["Pintura: Verde goblin"] = {
1214862,
},
["Misil antianticongelante"] = {
1214863,
1214877,
},
["Pintura: Rojo máxima velocidad"] = {
1214865,
},
["Pintura: Amarillo patito"] = {
1214866,
},
["Piropaquete festivo"] = {
1214872,
1214878,
1214910,
},
["Manifestación violenta"] = {
1214874,
},
["Equipamiento de cohete a biocombustible"] = {
1214882,
},
["Pasos congelados"] = {
1214889,
},
["Biocombustible"] = {
1214892,
1216666,
1216667,
1216668,
1248433,
},
["Conmoción"] = {
1214893,
1310321,
},
["Gravedad baja"] = {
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
["Repeatable Event - Dastardly Duos - Score - Current (during fight)"] = {
1214915,
},
["[DNT] Gallywix's Notes"] = {
1214916,
},
["Atracacielos del ocaso"] = {
1214920,
},
["Recoger lata"] = {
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
["Único"] = {
1214933,
},
["Doble problema"] = {
1214934,
},
["Triple amenaza"] = {
1214935,
},
["Premio"] = {
1214937,
},
["Maxidestructor3000"] = {
1214939,
1214941,
1214945,
1215195,
},
["Desgarrador ur'zul"] = {
1214940,
},
["Temblor perforante"] = {
1214943,
1214952,
},
["Cría de Sinestra"] = {
1214946,
},
["Puñetazo decisivo"] = {
1214953,
},
["Barrido decisivo"] = {
1214954,
},
["Lluvia clandestina"] = {
1214961,
1214962,
1214968,
1216938,
},
["[DNT] Boss Check"] = {
1214973,
},
["Quilen de melena cobriza"] = {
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
["Arco galvánico"] = {
1214991,
},
["Alimañicidio"] = {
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
["Torreta de relámpagos"] = {
1215006,
1218299,
},
["Energy Form destroyed - Teleport"] = {
1215007,
},
["Activar tanque de baba"] = {
1215009,
},
["Poción de bombas"] = {
1215011,
},
["Montar tanque de baba"] = {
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
["¿Este, jefe?"] = {
1215015,
},
["Pulso de poder"] = {
1215017,
},
["Aspirar baba"] = {
1215018,
1215019,
1215020,
1223213,
},
["Creación de motas"] = {
1215027,
1243126,
},
["Creación de motas A"] = {
1215028,
},
["Creación de motas B"] = {
1215029,
},
["Creación de motas C"] = {
1215030,
},
["Creación de motas D"] = {
1215031,
},
["Marca letal"] = {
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
["Activador de emergencia vinculavida"] = {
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
["Aceleración desbloqueada"] = {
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
["Cóctel mechaoscura"] = {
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
["11.1 Class Set - Ranged DPS - 2PC"] = {
1215097,
},
["[DNT] In Rift Event"] = {
1215098,
},
["Mente de acero - Ventormenta"] = {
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
["Mage Fire 11.1 Class Set 2pc"] = {
1215132,
},
["Mage Frost 11.1 Class Set 2pc"] = {
1215133,
},
["Mage Arcane 11.1 Class Set 2pc"] = {
1215136,
},
["Mente de acero - Orgrimmar"] = {
1215138,
},
["Escupidor pacifuego"] = {
1215139,
},
["Paracaídas de oro"] = {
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
["Ubicador de equipamiento demasiado seguro"] = {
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
["Las estrellas de la Lluvia Clandestina"] = {
1215203,
},
["RP Scene 0013 War Tank Crash"] = {
1215207,
},
["Zona de sabotaje"] = {
1215208,
1215209,
},
["Brújula de expedición"] = {
1215211,
},
["Incensario del Priorato"] = {
1215214,
},
["Caja de yesca arathi"] = {
1215215,
},
["Planos de aeronave"] = {
1215216,
},
["Antorcha de farolero"] = {
1215217,
},
["Globo de río de los devotos de Freya"] = {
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
["Blue Nova - Transmitting"] = {
1215237,
},
["Putter preciado de papá"] = {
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
["Conjunto: Vestimentas de la arboleda retorcida"] = {
1215252,
},
["Conjunto: Placa de batalla de zelote crepuscular"] = {
1215261,
},
["Conjunto: Aspecto de cazador crepuscular"] = {
1215262,
},
["Conjunto: Atavío de acólito crepuscular"] = {
1215263,
},
["Dispersión de luz"] = {
1215265,
1215266,
},
["Energy Form spawn - Teleport"] = {
1215269,
},
["Placas descartadas"] = {
1215274,
},
["Celeridad sagrada"] = {
1215275,
},
["Escudo cómicamente grande"] = {
1215277,
1215331,
},
["Repeatable Event - Dastardly Duos - Open Gate"] = {
1215280,
},
["Repeatable Event - Dastardly Duos - Close Gate"] = {
1215282,
},
["Interrupting Potion Visual (DNT)"] = {
1215283,
},
["Alcance de N'Zoth"] = {
1215284,
1215285,
},
["Ubicar equipamiento demasiado seguro"] = {
1215286,
},
["[DNT] Event Kill Count Increaser"] = {
1215290,
},
["[DNT] Event Kill Count Tracker Aura"] = {
1215291,
},
["Prototipo de lata de heroísmo"] = {
1215305,
1215320,
},
["Conjunto: Vestimentas de sacerdote de Karabor"] = {
1215307,
},
["Conjunto: Atavío de artificiero de Shattrath"] = {
1215310,
},
["Conjunto: Equipo de cacería de acecharriscos de Gorgrond"] = {
1215311,
},
["Location Credit [DNT]"] = {
1215312,
},
["Conjunto: Placa de guardia de anacoreta de Sombraluna"] = {
1215314,
},
["Mecamiga Maya"] = {
1215317,
},
["Repeatable Event - Dastardly Duos - Time Remaining Widget"] = {
1215318,
},
["Priest Holy 11.1 Class Set 2pc"] = {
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
["Energía agitada"] = {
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
["Papá estaría orgulloso"] = {
1215336,
},
["Bomba chatarrera"] = {
1215337,
},
["Conjunto: Aspecto de acechador invasor"] = {
1215340,
},
["Conjunto: Equipo de ensalmador de batalla de la Costa Quebrada"] = {
1215342,
},
["Conjunto: Equipo de cazador de dracos"] = {
1215343,
},
["Conjunto: Equipo de batalla de guerrero drekirjar"] = {
1215344,
},
["¡Seguro médico!"] = {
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
["Exceso caótico"] = {
1215350,
},
["Regoblinizador atómico"] = {
1215362,
},
["Regoblinización atómica"] = {
1215363,
},
["Latas frías disponibles"] = {
1215364,
},
["Amante de la Kaja'Cola"] = {
1215373,
},
["Zumo de cardo"] = {
1215381,
},
["Reserva especial Toquesol"] = {
1215386,
1219516,
1219517,
1219518,
1223585,
},
["Parroquiano impaciente"] = {
1215398,
},
["Drink Missile"] = {
1215399,
},
["Mecapisotón"] = {
1215401,
1215403,
},
["Conjunto: Atavío terráneo despierto"] = {
1215407,
},
["Conjunto: Atavío terráneo lazopétreo"] = {
1215408,
},
["Lodo pegajoso"] = {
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
["Gema brillante"] = {
1215459,
},
["Cajón de suministros despierto"] = {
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
["Fragmento de bóveda brillante"] = {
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
["Sortija de Cyrce"] = {
1215495,
1281243,
},
["Priest Discipline 11.1 Class Set 2pc"] = {
1215500,
},
["Druid Restoration 11.1 Class Set 2pc"] = {
1215502,
},
["Señal para los compinches"] = {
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
["Paladin Holy 11.1 Class Set 2pc"] = {
1215533,
},
["Shaman Restoration 11.1 Class Set 2pc"] = {
1215538,
},
["Monk Mistweaver 11.1 Class Set 2pc"] = {
1215543,
},
["Taladrazo letal"] = {
1215547,
1216508,
1216509,
1216511,
1216513,
},
["Evoker Preservation 11.1 Class Set 2pc"] = {
1215549,
},
["<DNT> Disable Jobs"] = {
1215552,
},
["Furia desarmada"] = {
1215560,
},
["Fuegos artificiales de explosión inminente"] = {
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
["Correntadas de maná"] = {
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
["Fuegos artificiales en explosión"] = {
1215603,
1215604,
},
["<DNT> Lock Mount"] = {
1215606,
},
["Monk Mistweaver 11.1 Class Set 4pc"] = {
1215609,
},
["Evoker Preservation 11.1 Class Set 4pc"] = {
1215610,
},
["Shaman Restoration 11.1 Class Set 4pc"] = {
1215611,
},
["Pensando"] = {
1215612,
},
["Paladin Holy 11.1 Class Set 4pc"] = {
1215613,
},
["Listo para pedir"] = {
1215614,
},
["Druid Restoration 11.1 Class Set 4pc"] = {
1215619,
},
["Priest Discipline 11.1 Class Set 4pc"] = {
1215621,
1217031,
},
["Priest Holy 11.1 Class Set 4pc"] = {
1215623,
},
["Mage Arcane 11.1 Class Set 4pc"] = {
1215624,
},
["Mage Frost 11.1 Class Set 4pc"] = {
1215629,
},
["Mage Fire 11.1 Class Set 4pc"] = {
1215632,
},
["Hunter Marksmanship 11.1 Class Set 2pc"] = {
1215633,
},
["Hunter Beast Mastery 11.1 Class Set 2pc"] = {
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
["Hunter Beast Mastery 11.1 Class Set 4pc"] = {
1215644,
},
["Hunter Marksmanship 11.1 Class Set 4pc"] = {
1215645,
},
["Tomar pedido"] = {
1215646,
},
["Repeatable Event - Dastardly Duos - Powerup - Time Bomb (UNUSED)"] = {
1215649,
},
["Indicador de objetivos"] = {
1215672,
},
["Shaman Elemental 11.1 Class Set 2pc"] = {
1215675,
},
["Shaman Elemental 11.1 Class Set 4pc"] = {
1215676,
},
["Bomba de lodo"] = {
1215677,
1215684,
1215686,
},
["Warlock Affliction 11.1 Class Set 2pc"] = {
1215678,
},
["Warlock Demonology 11.1 Class Set 2pc"] = {
1215679,
},
["Warlock Destruction 11.1 Class Set 2pc"] = {
1215680,
},
["Warlock Destruction 11.1 Class Set 4pc"] = {
1215681,
},
["Warlock Demonology 11.1 Class Set 4pc"] = {
1215682,
1217647,
},
["Warlock Affliction 11.1 Class Set 4pc"] = {
1215683,
1219036,
},
["Evoker Devastation 11.1 Class Set 2pc"] = {
1215687,
},
["Evoker Augmentation 11.1 Class Set 2pc"] = {
1215689,
},
["Puntería precisa"] = {
1215690,
},
["Evoker Augmentation 11.1 Class Set 4pc"] = {
1215691,
},
["Evoker Devastation 11.1 Class Set 4pc"] = {
1215692,
},
["Ataque mugroso"] = {
1215693,
},
["Druid Balance 11.1 Class Set 2pc"] = {
1215695,
},
["Druid Balance 11.1 Class Set 4pc"] = {
1215698,
},
["Priest Shadow 11.1 Class Set 2pc"] = {
1215702,
},
["Priest Shadow 11.1 Class Set 4pc"] = {
1215703,
},
["Oscuridad latente"] = {
1215705,
1215706,
1223211,
1223212,
},
["Paladin Retribution 11.1 Class Set 2pc"] = {
1215707,
},
["Paladin Retribution 11.1 Class Set 4pc"] = {
1215709,
},
["Shaman Enhancement 11.1 Class Set 2pc"] = {
1215710,
},
["Shaman Enhancement 11.1 Class Set 4pc"] = {
1215712,
},
["Warrior Arms 11.1 Class Set 2pc"] = {
1215713,
},
["Warrior Fury 11.1 Class Set 2pc"] = {
1215714,
},
["Warrior Fury 11.1 Class Set 4pc"] = {
1215715,
},
["Warrior Arms 11.1 Class Set 4pc"] = {
1215716,
},
["Monk Windwalker 11.1 Class Set 2pc"] = {
1215717,
},
["Monk Windwalker 11.1 Class Set 4pc"] = {
1215718,
},
["Rogue Assassination 11.1 Class Set 2pc"] = {
1215719,
},
["Rogue Outlaw 11.1 Class Set 2pc"] = {
1215720,
},
["Rogue Subtlety 11.1 Class Set 2pc"] = {
1215721,
},
["Rogue Subtlety 11.1 Class Set 4pc"] = {
1215722,
},
["Rogue Assassination 11.1 Class Set 4pc"] = {
1215724,
},
["Rogue Outlaw 11.1 Class Set 4pc"] = {
1215725,
},
["Death Knight Unholy 11.1 Class Set 2pc"] = {
1215726,
},
["Death Knight Frost 11.1 Class Set 2pc"] = {
1215727,
},
["Death Knight Unholy 11.1 Class Set 4pc"] = {
1215728,
},
["Death Knight Frost 11.1 Class Set 4pc"] = {
1215729,
1222722,
},
["Hunter Survival 11.1 Class Set 2pc"] = {
1215730,
},
["Demon Hunter Havoc 11.1 Class Set 2pc"] = {
1215731,
},
["Sacrificio necesario"] = {
1215732,
1217055,
},
["Druid Feral 11.1 Class Set 2pc"] = {
1215734,
},
["Druid Feral 11.1 Class Set 4pc"] = {
1215735,
},
["[DNT]Arena Boss Tracking Aura"] = {
1215746,
},
["Voluntad final"] = {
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
["Impacto goblomagnético"] = {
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
["Transportando baterías"] = {
1215775,
},
["Chisporroteo arcano"] = {
1215784,
},
["Restauración goblin"] = {
1215789,
},
["Repeatable Event - Dastardly Duos - Pyrotechnics Aura"] = {
1215794,
},
["Cohete realmente ruidoso"] = {
1215806,
1215809,
},
["Héroe del pueblo"] = {
1215815,
1215821,
},
["Repeatable Event - Dastardly Duos - Camera"] = {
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
["Recoger energía recolectada"] = {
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
["Megamagnetismo"] = {
1215858,
1216503,
1216504,
},
["Machaque de engranaje"] = {
1215870,
},
["Repeatable Event - Dastardly Duos - Camera Bunny - Approach Me"] = {
1215873,
},
["Grito contra el piso"] = {
1215875,
},
["Corte cristalino"] = {
1215877,
},
["Repeatable Event - Dastardly Duos - Animatronic"] = {
1215882,
},
["Flotador"] = {
1215883,
1222909,
1298521,
},
["Repeatable Event - Dastardly Duos - Animatronic - steam vent"] = {
1215886,
},
["Lázer murtífero de bolsillo"] = {
1215887,
1215917,
1216251,
},
["<DNT> Unlock Car Parts"] = {
1215892,
},
["Entropía devoradora"] = {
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
["Imbuir energía recolectada"] = {
1215900,
},
["Impacto atormentador"] = {
1215903,
},
["Cañón de carnicería"] = {
1215905,
1215907,
1215909,
},
["Vulneración de entropía devoradora"] = {
1215911,
},
["Repeatable Event - Dastardly Duos - Animatronic - create gear"] = {
1215913,
1234246,
},
["Repeatable Event - Dastardly Duos - Animatronic - lose gear"] = {
1215914,
1234247,
},
["Bomba nula"] = {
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
["Garra sísmica"] = {
1215957,
},
["Cortando el queso"] = {
1215968,
},
["Queso"] = {
1215974,
},
["Druid Guardian 11.1 Class Set 2pc"] = {
1215986,
},
["Paladin Protection 11.1 Class Set 2pc"] = {
1215987,
},
["Druid Guardian 11.1 Class Set 4pc"] = {
1215988,
},
["Paladin Protection 11.1 Class Set 4pc"] = {
1215989,
},
["Demon Hunter Vengeance 11.1 Class Set 2pc"] = {
1215990,
},
["Demon Hunter Vengeance 11.1 Class Set 4pc"] = {
1215991,
},
["Death Knight Blood 11.1 Class Set 2pc"] = {
1215992,
},
["Death Knight Blood 11.1 Class Set 4pc"] = {
1215993,
},
["Warrior Protection 11.1 Class Set 2pc"] = {
1215994,
},
["Warrior Protection 11.1 Class Set 4pc"] = {
1215995,
},
["Monk Brewmaster 11.1 Class Set 2pc"] = {
1215996,
},
["Monk Brewmaster 11.1 Class Set 4pc"] = {
1215997,
},
["Performance Missile"] = {
1215998,
1224307,
},
["¡Presentación!"] = {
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
["Ve'nari ve un fragmento de alma"] = {
1216057,
},
["(DNT) General Credit"] = {
1216058,
},
["Tormenta de plumas"] = {
1216059,
1216063,
1216087,
},
["Repeatable Event - Dastardly Duos - Score - After Fight"] = {
1216060,
},
["{DNT] Void Decal 01"] = {
1216061,
},
["Hunter Survival 11.1 Class Set 4pc"] = {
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
["Food Missile"] = {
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
["Seahorn Knockback Area [DNT]"] = {
1216090,
},
["Mirada de las sombras"] = {
1216093,
},
["Cola para el Rey cromado"] = {
1216094,
},
["Volver del Rey cromado"] = {
1216095,
},
["Ornamentos de la mariposa perlescente"] = {
1216097,
},
["Sombrero de fuegos artificiales"] = {
1216099,
1216102,
},
["Hobgoblin Incense hold [DNT]"] = {
1216100,
},
["Repeatable Event - Dastardly Duos - Spotlight"] = {
1216101,
},
["Exhausta"] = {
1216104,
1232432,
1252939,
},
["WQ - Complex 04 - Uncollected Mana - Kill Credit to Player Only [DNT]"] = {
1216107,
},
["[DNT] Researcher Working"] = {
1216109,
},
["Rocío púrpura"] = {
1216110,
},
["Lamparita particularmente brillante"] = {
1216112,
},
["Salpicadura de fuente"] = {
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
["Cortador de armadura"] = {
1216132,
},
["Cortar armadura"] = {
1216133,
},
["[UNUSED]Mana Collection"] = {
1216134,
},
["Soltar bomba fétida"] = {
1216136,
},
["Furia indecisa"] = {
1216142,
1216143,
},
["Bombardear Punto Sombrío"] = {
1216145,
1216146,
},
["Idea particularmente brillante"] = {
1216147,
},
["Ornamentos de la mariposa primaveral"] = {
1216148,
},
["WQ - Complex 04 - Barrage Mana Forge 02a - Required Aura from Area Trigger [DNT]"] = {
1216149,
},
["Ornamentos de la monarca sangrienta"] = {
1216150,
},
["Ornamentos de la mariposa de medianoche"] = {
1216152,
},
["Mente de acero"] = {
1216153,
},
["Mejunje impotente"] = {
1216158,
},
["Bien hidratado"] = {
1216159,
},
["Goblin hold Scroll [DNT]"] = {
1216160,
},
["Init"] = {
1216161,
},
["Colocar desatascador explotado"] = {
1216162,
},
["[DNT] Void Lightning Pool"] = {
1216163,
},
["Desatascador explotado"] = {
1216166,
},
["Fuerza impresionante"] = {
1216167,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216168,
},
["Fauces envenenadas"] = {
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
["¡Racha de victorias!"] = {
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
["Dado resistente"] = {
1216185,
},
["En incremento"] = {
1216195,
1246103,
1309596,
1309597,
},
["Vacío supurante"] = {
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
["Fragmento perforador"] = {
1216204,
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
["Buena suerte"] = {
1216209,
},
["Alijo dorado"] = {
1216211,
1221100,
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
["Escudo explosivo"] = {
1216233,
},
["Artefactos saqueados"] = {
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
["Flotador de flamenco distractor"] = {
1216285,
},
["Fortuna de ladrón"] = {
1216289,
},
["[DNT] Leave Area"] = {
1216295,
},
["Carterismo"] = {
1216300,
},
["Megabomba de racimo"] = {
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
["Prueba gratis de Aguasnegras"] = {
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
["Bocadillo de chatarra"] = {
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
["Apresado"] = {
1216400,
},
["Score Bonus Area Trigger"] = {
1216403,
},
["Puntos extra"] = {
1216405,
},
["[UNUSED] Prototype Volunteer"] = {
1216407,
1216408,
1216409,
1216410,
},
["Despliegue de producto"] = {
1216411,
},
["Riding Pool Floaties + Drinking [DNT]"] = {
1216412,
},
["Dragón nimbo transmutado por el sha"] = {
1216422,
},
["Swimming + Cheering [DNT]"] = {
1216423,
},
["Novela de romance tórrida inédita"] = {
1216424,
1216427,
},
["Swimming + Shouting [DNT]"] = {
1216426,
},
["¡No me arruines el final!"] = {
1216428,
1216429,
},
["Tigre de montar transmutado por el sha"] = {
1216430,
},
["Juego de té transmutado por el sha"] = {
1216435,
},
["Embudo de poder"] = {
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
["¡Cobrar!"] = {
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
["Halcón de fuego real ardiente"] = {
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
["¡Me las van a pagar!"] = {
1216556,
},
["Desplazamiento espacial"] = {
1216559,
},
["Crecimiento de prelanzamiento"] = {
1216560,
},
["Júbilo"] = {
1216564,
},
["Redoblar la apuesta"] = {
1216565,
1216569,
},
["Reinicio de Sed de sangre"] = {
1216567,
},
["Reinicio de Arremetida enfurecida"] = {
1216568,
},
["Misiles viles"] = {
1216570,
1216571,
},
["Bum voyage"] = {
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
["Ingresos"] = {
1216601,
},
["Toxina de colmirrata"] = {
1216603,
1216604,
1216605,
1216606,
},
["Conditional AnimKit - Surrender [DNT]"] = {
1216616,
},
["Unidad de eliminación de soplones"] = {
1216623,
1216688,
1216690,
1219401,
},
["Bebida energizante sospechosa"] = {
1216625,
1216650,
},
["Acuario del Gallagio"] = {
1216628,
1216629,
},
["Descontaminar"] = {
1216631,
},
["Juego de cofres"] = {
1216632,
},
["Pezpalo"] = {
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
["Torbellino cruento"] = {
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
["Exceso de contaminantes"] = {
1216652,
1216656,
1216662,
},
["Revelar intrusos"] = {
1216654,
1216659,
},
["Colocar cajones"] = {
1216664,
},
["Silence Potion (DNT)"] = {
1216665,
},
["Durmió con los peces"] = {
1216669,
},
["Oro en mano"] = {
1216671,
},
["Haz de Vacío jumbo"] = {
1216674,
1216679,
},
["Llamas flameantes"] = {
1216687,
},
["Trigger Line [DNT]"] = {
1216689,
},
["[DNT] Summon Windhunter"] = {
1216695,
1218204,
1221434,
},
["Repeatable Event - Dastardly Duos - Glubtok Teleport (50% Health)"] = {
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
["Atraviesa la Falla"] = {
1216723,
},
["Lata de combustible"] = {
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
["Reloj descartable"] = {
1216749,
},
["[DNT] Ping Locus"] = {
1216751,
},
["Canalizar: Leer pergamino"] = {
1216754,
},
["GRAN reloj ardiente"] = {
1216761,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Cocinando"] = {
1216769,
1224408,
1224415,
1224421,
1224653,
1231673,
1247077,
1252053,
1266827,
1300215,
},
["Gafas de buceababa"] = {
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
["Arremetida hacia adelante"] = {
1216784,
1216790,
1216791,
1216792,
1216793,
},
["Trayectoria del interruptor"] = {
1216786,
},
["Lleva combustible"] = {
1216788,
},
["Aura púrpura"] = {
1216799,
},
["¡Aura!"] = {
1216800,
},
["Llevando cargamento"] = {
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
["Llevando anotador"] = {
1216803,
},
["Ahí está la puerta"] = {
1216806,
},
["[DNT] Battery Positive Charge Cosmetics"] = {
1216808,
},
["Embate megaexplosivo"] = {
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
["[DNT] Vexie Jump Charge"] = {
1216830,
1216835,
},
["Fallecimiento ácido"] = {
1216831,
1216834,
1216838,
1216842,
1216843,
},
["¡Todo o nada!"] = {
1216837,
1216841,
},
["Tiene una llave inglesa"] = {
1216846,
},
["Dardo marcador"] = {
1216851,
},
["Furia torpe"] = {
1216852,
},
["Llamas fortalecedoras"] = {
1216860,
1266253,
},
["Maintain Summon - Narathe [DNT]"] = {
1216861,
1216862,
},
["Bomba alegre"] = {
1216867,
},
["Canalizar: Leer libro"] = {
1216868,
},
["Canalizar: Invocar roca del Vacío"] = {
1216869,
},
["Máscara ignota de multitudes"] = {
1216877,
1216878,
1216880,
},
["Hacerse rico"] = {
1216879,
},
["[DNT] PvP Override"] = {
1216883,
},
["Kaja'Cola Mega-Ligera"] = {
1216884,
},
["Deaths (DNT)"] = {
1216886,
},
["\"Remodelación\""] = {
1216894,
},
["Control del sueño - Reiniciar rastreador"] = {
1216895,
},
["WQ - Complex 05 - Summon Assistant Engineer Om'vek [DNT]"] = {
1216897,
},
["Pausa diaria - Fuenteférrea"] = {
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
["Ampliación de ingresos"] = {
1216914,
},
["[DNT]Voidstone Cosmetic Spawn"] = {
1216915,
},
["Residuo de aceite ominoso"] = {
1216916,
1216921,
1216922,
},
["salud"] = {
1216920,
},
["Gigapotenciación"] = {
1216923,
},
["Conversation Aura: Talk/Point/Question/Showoff(SHADOW) [DNT]"] = {
1216924,
},
["Showoff(Shadow)>Applaud [DNT]"] = {
1216925,
},
["Restablecimiento de especialización de herrería de Khaz Algar"] = {
1216927,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
