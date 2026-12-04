local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Shandris Guardian [DNT]"] = {
412679,
412682,
412752,
412753,
},
["Stack Timer"] = {
412680,
442548,
},
["Stack Remover"] = {
412681,
442549,
},
["Salma Saldean Breadbasket Guild Name Override [DNT]"] = {
412683,
},
["Farmer Saldean Breadbasket Guild Name Override [DNT]"] = {
412684,
},
["Invocar espada"] = {
412690,
},
["Fire Visual [DNT]"] = {
412691,
413261,
414776,
433755,
473693,
1218518,
},
["Bastante cerca"] = {
412701,
},
["Close Enough Cancel"] = {
412702,
},
["Atemporalidad"] = {
412710,
412712,
1289631,
},
["Amenazas entrelazadas"] = {
412713,
},
["Demuéstrame tu fuerza"] = {
412716,
417080,
},
["[DND] Quest Credit Check"] = {
412717,
},
["Mañana, Hoy"] = {
412723,
},
["Embozo de centinela"] = {
412731,
412766,
412804,
},
["Dominio implacable"] = {
412733,
},
["Area Visual [DNT]"] = {
412739,
412743,
414060,
414061,
},
["Clone Testing [DNT]"] = {
412741,
},
["Visible Test Aura [DNT]"] = {
412742,
},
["X.X Hunter - Pet Model Test - Test Spell - SJC"] = {
412744,
},
["Point Visual [DNT]"] = {
412745,
},
["Light Charge Remover"] = {
412746,
},
["Luz vinculante"] = {
412747,
415223,
},
["Cargas de luz"] = {
412748,
},
["Llevando osezna perdida en el tiempo"] = {
412760,
},
["Encarnado"] = {
412761,
},
["[DNT] Spider Tank Death Explosion"] = {
412764,
},
["[DNT] AICast: Pings"] = {
412765,
},
["Cinco emblemas de llama de las sombras de vástago"] = {
412767,
},
["Descomposición anacrónica"] = {
412768,
412769,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["Dominio corrupto"] = {
412772,
412777,
412794,
},
["Diez emblemas de llama de las sombras de vástago"] = {
412773,
},
["Solo de tambor"] = {
412775,
412778,
412781,
},
["Quince emblemas de llama de las sombras de vástago"] = {
412776,
},
["Diez emblemas de llama de las sombras de draco"] = {
412779,
},
["Cinco emblemas de llama de las sombras de draco"] = {
412780,
},
["Quince emblemas de llama de las sombras de draco"] = {
412786,
},
["Garras más afiladas"] = {
412795,
},
["Reflejos más rápidos"] = {
412796,
},
["Cerebro agrandado"] = {
412799,
},
["Articulaciones más ágiles"] = {
412801,
},
["Piel más resistente"] = {
412802,
},
["Escupitajo de añublo"] = {
412803,
412806,
412810,
},
["[DNT] Set Daily Flag for WDC"] = {
412807,
},
["[DNT] Summon Guardian: Maiev Shadowsong"] = {
412808,
412809,
},
["[DNT] Pre-RP Transform"] = {
412812,
},
["[DNT] RP Transform"] = {
412813,
},
["Encanta a la multitud"] = {
412819,
},
["[DNT] On Platform"] = {
412821,
},
["Músculos más grandes"] = {
412828,
},
["Pelaje más esponjoso"] = {
412829,
},
["Glúteos fortalecidos"] = {
412832,
412847,
412848,
417637,
417638,
},
["Visión más aguda"] = {
412833,
},
["Corazón más fuerte"] = {
412834,
},
["Revelación abrasadora"] = {
412837,
412838,
412927,
},
["Saluda a tus admiradores"] = {
412844,
417109,
},
["Orbe mutagén de Ulderoth"] = {
412846,
},
["¡Petey el Escurridizo!"] = {
412853,
412854,
},
["Cola para Las bóvedas supurantes"] = {
412855,
},
["Cola para El Relicario de Opulencia"] = {
412856,
},
["Cola para Sangre de las piedras"] = {
412857,
},
["Cola para una audiencia con la arrogancia"] = {
412858,
},
["Cola para La Vanguardia del Carcelero"] = {
412859,
},
["Cola para La bastilla oscura"] = {
412860,
},
["Cola para Grilletes del destino"] = {
412861,
},
["Cola para La venganza"] = {
412862,
},
["Cola para Pilar de la Creación"] = {
412863,
},
["Cola para Llanuras Efimeriales"] = {
412864,
},
["Cola para Garras de Dominación"] = {
412865,
},
["Cola para El Gran Diseño"] = {
412866,
},
["Ritual [DNT]"] = {
412870,
},
["Umbral Detonation Achievement Aura [DNT]"] = {
412871,
},
["Pedrusco en caída"] = {
412873,
412874,
},
["Fiery Meteor Achievement Aura [DNT]"] = {
412878,
},
["Saco de residuos de llama de las sombras"] = {
412880,
},
["Saco grande de residuos de llama de las sombras"] = {
412881,
},
["Llamas de amparo"] = {
412887,
},
["[DNT]Unstable Embers"] = {
412890,
413110,
},
["Erupción incendiaria"] = {
412895,
412901,
412902,
412903,
412905,
},
["[DNT] Excavator Drill Emote"] = {
412896,
},
["Blistering Twilight Achievement Aura [DNT]"] = {
412899,
},
["Light Charging added (add 1 Charge) Pt2. (MDE)"] = {
412904,
},
["[DNT] Kill Credit: Cultist Appears"] = {
412908,
},
["Talismán de inteligencia"] = {
412909,
1239887,
1239890,
},
["Analizando cáliz"] = {
412910,
},
["Light Charging Missile (Visual) Pt1.  (MDE)"] = {
412911,
},
["Grímpola de leyenda carmesí"] = {
412912,
},
["[DNT] Q01 - Relic Visual"] = {
412913,
},
["[DNT] Evil Chromie - Track Player Clones Spawned"] = {
412915,
},
["Carne y hueso"] = {
412916,
},
["Blacktalon Battleshout [DNT]"] = {
412917,
},
["Spawn Shadowflame Remnant [DNT]"] = {
412918,
},
["[DNT] Arcane Familiar - Visual"] = {
412919,
},
["Agarre vinculante"] = {
412920,
412922,
412924,
},
["[DNT] Research Familiar - Split Up"] = {
412921,
412926,
412931,
},
["[DNT] Timeport to Feralas"] = {
412923,
},
["Embate fundido"] = {
412928,
412963,
412995,
413011,
427432,
},
["[DNT] Timeport to Everywhere Inn"] = {
412929,
419247,
419449,
},
["Summon Shadowflame Remnant [DNT]"] = {
412932,
},
["Atiborrado de conocimiento"] = {
412934,
420397,
420398,
},
["[DNT] Spider Tank Electric Emote"] = {
412940,
},
["Loa wearing Mask [DNT]"] = {
412942,
421522,
},
["Tierra fundida"] = {
412943,
},
["Cubriendo la escena"] = {
412945,
412946,
414779,
414780,
415502,
415503,
415782,
415783,
415885,
415886,
415978,
415980,
416292,
416293,
416306,
416307,
416442,
416443,
416444,
416445,
416657,
416658,
416659,
416660,
418377,
418378,
418379,
418380,
418702,
418703,
418704,
418705,
421568,
421569,
421572,
421577,
},
["Obtener pista"] = {
412948,
412959,
412962,
413034,
413238,
413953,
413954,
415551,
415553,
415585,
415589,
415594,
415891,
415892,
415895,
415907,
415909,
416294,
416296,
416298,
416299,
416300,
416354,
416355,
416356,
416357,
416358,
416627,
416628,
416629,
416630,
416631,
418369,
418370,
418371,
418372,
418373,
418695,
418696,
418697,
418698,
418700,
421550,
421551,
421565,
421566,
421567,
},
["Conjunto: Ropas asoleadas de vagabundo"] = {
412949,
},
["Conjunto: Ropas acuáticas de vagabundo"] = {
412950,
},
["Conjunto: Ropas ciruela de vagabundo"] = {
412951,
},
["Conjunto: Ropas descoloridas de vagabundo"] = {
412952,
},
["Conjunto: Ropas terracota de vagabundo"] = {
412953,
},
["Conjunto: Ropas camufladas de vagabundo"] = {
412954,
},
["Conjunto: Ropas profundas de vagabundo"] = {
412955,
},
["Conjunto: Ropas nubladas de vagabundo"] = {
412956,
},
["Conjunto: Ropas gramíneas de vagabundo"] = {
412957,
},
["Conjunto: Ropas vivaces de vagabundo"] = {
412958,
},
["Conjunto: Ropas sepia de vagabundo"] = {
412960,
},
["Conjunto: Ajuar asoleado de errante"] = {
412966,
},
["Conjunto: Ajuar acuático de errante"] = {
412967,
},
["Conjunto: Ajuar ciruela de errante"] = {
412968,
},
["Conjunto: Ajuar descolorido de errante"] = {
412969,
},
["Conjunto: Ajuar terracota de errante"] = {
412970,
},
["Conjunto: Ajuar camuflado de errante"] = {
412971,
},
["Conjunto: Ajuar profundo de errante"] = {
412973,
},
["Conjunto: Ajuar nublado de errante"] = {
412974,
},
["Conjunto: Ajuar gramíneo de errante"] = {
412975,
},
["Conjunto: Ajuar vivaz de errante"] = {
412976,
},
["Conjunto: Ajuar sepia de errante"] = {
412977,
},
["Shadowflame Remnant Spawn Achievement Aura [DNT]"] = {
412978,
},
["Portal temporal al Templo del Orden"] = {
412980,
},
["Fire Specimen Vial Transform [DNT]"] = {
412981,
},
["Shadow Specimen Vial Transform [DNT]"] = {
412982,
},
["Shadowflame Specimen Vial Transform [DNT]"] = {
412983,
},
["Rogue Waves Precast VFX"] = {
412984,
412985,
},
["Portal temporal a Fuerte Tyr"] = {
412986,
413908,
418278,
},
["[DNT]Jump"] = {
412987,
413782,
413784,
},
["Plaga de cadáver"] = {
412989,
},
["[DNT] Zombie Explosion"] = {
412992,
},
["Light Trigger - Small +"] = {
412993,
442565,
},
["Light Maintain Aura - Small+"] = {
412994,
442508,
},
["[DNT] Zombie Aura"] = {
412996,
},
["Orbe de protección"] = {
412997,
412999,
},
["Sanación de absorción"] = {
412998,
},
["Light Maintain Aura - Biggest +"] = {
413006,
442518,
},
["Light Trigger - Biggest +"] = {
413007,
442593,
},
["Corte de tiempo de vida"] = {
413013,
},
["[DNT] Kill Credit: First Soulstone"] = {
413016,
},
["Light Trigger - Medium +"] = {
413017,
442579,
},
["Light Maintain Aura - Medium +"] = {
413018,
442512,
},
["[DNT] Nerubian Caster Channel Emote"] = {
413022,
},
["Radiancia ancestral"] = {
413023,
},
["Talismán de maniquí"] = {
413025,
413036,
413038,
},
["Combinar llamas"] = {
413033,
413037,
413040,
},
["[DNT] Ghoul Random Leap"] = {
413035,
},
["[DNT] Ghoul Leap"] = {
413039,
},
["Tiempo de vida cortado"] = {
413041,
416716,
},
["[DNT] Ghoul Kill and Eat"] = {
413042,
},
["Ecos oscuros"] = {
413044,
413047,
},
["Agarre siniestro"] = {
413046,
},
["[DNT] ARTC - CAN"] = {
413048,
},
["[DNT] Timeport to Tiragarde Sound"] = {
413053,
},
["[DNT] Achievement Tracker"] = {
413056,
413077,
},
["Disfraz de sombrero de Boralus"] = {
413057,
},
["[DNT] Cancel Hat Disguise Aura"] = {
413058,
},
["Silbato de centinela"] = {
413061,
413062,
413063,
413092,
},
["[DNT] Djaruun Area Trigger"] = {
413067,
},
["[DNT]Golem Drain Spell"] = {
413069,
},
["Cancelar acción de IA en bucle"] = {
413081,
},
["Esencia espectral potenciada"] = {
413086,
},
["[DNT] Jump to End Location"] = {
413087,
},
["[DNT] Dragon Isles - Sound Squisher - Wind Silencer"] = {
413101,
},
["[DNT] Trigger Despawn"] = {
413108,
},
["¡Trampa del tiempo!"] = {
413111,
413112,
},
["Realizando un ritual"] = {
413113,
417799,
},
["¡Se acaba el tiempo!"] = {
413115,
},
["Babosa de magma"] = {
413119,
},
["Mamut de asedio"] = {
413121,
},
["Lanzadescargas zaqali"] = {
413122,
},
["Pisotón fatal"] = {
413123,
},
["Caracol de piedra"] = {
413125,
},
["Alfazaque de cueva"] = {
413126,
},
["Daga giratoria"] = {
413127,
413131,
413136,
},
["Ratón de brasas"] = {
413128,
},
["Chorro fatal"] = {
413129,
413130,
413137,
413138,
},
["Rugido virulento"] = {
413133,
467176,
467177,
},
["Golpe de lava de las sombras"] = {
413134,
413135,
},
["Fragmento de escudo de ciclón"] = {
413157,
413158,
413159,
},
["[DNT] Kill Scarlet Cultist"] = {
413160,
},
["[DNT] Create Family Soulstones"] = {
413161,
},
["Perdido en las nubes"] = {
413165,
413166,
413167,
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["Salva temporal"] = {
413177,
413193,
413194,
413195,
413196,
413202,
413220,
413222,
},
["[DNT] RTC - TGA"] = {
413180,
},
["[DNT] FREEDOM"] = {
413181,
},
["[DNT] Cancel Stuff"] = {
413183,
},
["Mount Hippogryph [DNT]"] = {
413185,
},
["[DNT] Hunter Killer Ping - Player Collision"] = {
413198,
},
["[DNT] Temporal Conflux"] = {
413200,
},
["Crear selección de atributos"] = {
413203,
},
["[DNT] Black Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413204,
},
["Contrafase"] = {
413205,
},
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["Invocar: Arañuelo umbraceguera"] = {
413207,
413216,
},
["Azotado por la arena"] = {
413208,
},
["Alineación de fase"] = {
413209,
},
["[DNT] Cancel Temporal Conflux"] = {
413210,
},
["Afectado temporalmente"] = {
413211,
},
["Carga de gasa temporal"] = {
413212,
413225,
413233,
},
["[DNT]Thadrion Vat Break Periodic"] = {
413214,
},
["Cronoráfaga"] = {
413219,
413315,
415554,
415769,
},
["Cromi común"] = {
413221,
},
["[DNT] Red Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413226,
},
["[DNT] Bronze Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413227,
},
["[DNT] Blue Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413228,
},
["[DNT] Green Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413229,
},
["Stack Max"] = {
413239,
},
["Invocando al Heraldo"] = {
413240,
},
["Ubicación conquistada"] = {
413241,
413398,
413437,
415442,
415473,
415486,
415511,
415540,
},
["Borrar auras de recuerdos antiguos"] = {
413244,
},
["[DNT] Rotpaw event"] = {
413245,
},
["Portal temporal a Salón de las sombras"] = {
413250,
},
["Reparar la comisión de El Alba Argenta"] = {
413253,
},
["Tormenta de hundecielos"] = {
413262,
},
["Nova de hundecielos"] = {
413263,
413264,
},
["Eléctrico"] = {
413269,
413270,
413327,
},
["Impacto de reventón"] = {
413271,
},
["Golpe voltaico"] = {
413280,
413281,
413282,
413283,
413284,
413288,
413293,
413300,
},
["Piedras de la Plaga"] = {
413285,
},
["Reventón"] = {
413295,
413296,
413460,
413462,
},
["[DNT] Vat Break Explosion"] = {
413298,
413299,
413309,
413314,
},
["Cambio de vientos"] = {
413313,
},
["[DNT] Jump Into Rift"] = {
413318,
},
["[DND] On Quest"] = {
413320,
},
["[DND] On Quest Cancel"] = {
413321,
},
["Destruir el resguardo de Naxxramas"] = {
413328,
},
["[DNT] Stun Aura"] = {
413333,
},
["Llama vinculaheridas"] = {
413334,
},
["Meteoro de llama de las sombras"] = {
413339,
413340,
413341,
413343,
413345,
413346,
},
["[DNT] Land In Rift"] = {
413344,
},
["Marcador de sanación"] = {
413347,
},
["Calor sanador"] = {
413348,
},
["Eyección de lava"] = {
413351,
413360,
413364,
413365,
413367,
413379,
},
["[DNT] Summon Prototype"] = {
413354,
},
["[DNT] Whirlwind Aura"] = {
413355,
},
["Cancel Order Hall Bypass [DNT]"] = {
413356,
},
["[DNT] Summon Poodad"] = {
413358,
},
["[DNT] Say to Player"] = {
413359,
},
["Detener la angustia"] = {
413363,
},
["Rastreador de jugador de Raszageth"] = {
413368,
413369,
},
["Send Event  [DNT]"] = {
413370,
461293,
},
["¡Saludar!"] = {
413371,
417120,
},
["Llorar en el momento justo"] = {
413372,
417122,
},
["¡Más grrr!"] = {
413373,
417126,
},
["¡A ver cómo ríes!"] = {
413374,
417127,
},
["[DNT]Tactical Destruction"] = {
413377,
},
["Face Player Area Trigger  [DNT]"] = {
413383,
},
["Campo derribador de sobrecarga"] = {
413385,
413386,
413465,
},
["Intermission Missiles to Shadowflame Vial [DNT]"] = {
413391,
},
["Veramira"] = {
413394,
},
["Portal temporal a Dalaran"] = {
413401,
},
["[DNT] Power Stack Test + Credit Tracker (Minor Finds)"] = {
413408,
},
["Draco de los Jinetes de Azeroth"] = {
413409,
},
["[DNT] Ride Urantwo"] = {
413412,
},
["Glifo de los Shath'Yar"] = {
413413,
416125,
416137,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["Corazón de trueno"] = {
413419,
},
["Pulso atronador"] = {
413423,
},
["Comisión potenciada"] = {
413424,
},
["Rayo del tiempo"] = {
413427,
413428,
},
["[DNT] Exit Urantwo"] = {
413435,
},
["Aro infinito"] = {
413436,
},
["Tercera espec. de evocador de lanzamiento"] = {
413441,
413484,
},
["Expulsión somnolienta"] = {
413442,
426851,
},
["Resguardo vital"] = {
413443,
423459,
425794,
428983,
428984,
},
["Arenas alteradas temporalmente"] = {
413444,
},
["Invocar arácnido de muerte"] = {
413450,
413531,
},
["Detección de Faucedraco"] = {
413452,
},
["Demora de borde de la tormenta"] = {
413455,
},
["Ola maldita"] = {
413458,
413464,
},
["Portal temporal a Dun Algaz"] = {
413459,
},
["Valunei bajo protección"] = {
413461,
},
["Acumulaciones"] = {
413478,
442521,
},
["[DNT] Make it Bearable"] = {
413480,
},
["Entramado de vida"] = {
413481,
413577,
420892,
420898,
420915,
420920,
423360,
423361,
423362,
423370,
423455,
423456,
425120,
425214,
},
["Llama de ataque"] = {
413485,
},
["Hilo del Sueño"] = {
413486,
413534,
413539,
413540,
413572,
422074,
422076,
422097,
422143,
422147,
422167,
423854,
},
["Sombrero glacial"] = {
413490,
},
["Cubrehombros glacial"] = {
413491,
},
["Atadura glacial"] = {
413492,
},
["Leotardos glaciales"] = {
413494,
},
["Calzado glacial"] = {
413495,
},
["Yelmo polar"] = {
413496,
},
["Bufas polares"] = {
413497,
},
["Cinturón polar"] = {
413498,
},
["Leotardos polares"] = {
413499,
},
["Calientapiés polar"] = {
413500,
},
["Corona de escamas heladas"] = {
413501,
},
["Hombreras de escamas heladas"] = {
413502,
},
["Ajustador de escamas heladas"] = {
413503,
},
["Leotardos de escamas heladas"] = {
413504,
},
["Apisonadoras de escamas heladas"] = {
413505,
},
["Almófar deliriohelado"] = {
413506,
},
["Manto deliriohelado"] = {
413507,
},
["Guardarrenes deliriohelado"] = {
413508,
},
["Leotardos deliriohelado"] = {
413509,
},
["Chapines deliriohelado"] = {
413510,
},
["Espada de guerra de Castel Darrow"] = {
413511,
},
["Puñal Darrow"] = {
413512,
},
["Protector de villa Darrow"] = {
413513,
},
["Arrullo de Mirah"] = {
413514,
},
["Tajada cambiante"] = {
413515,
},
["Yelmo del poder persistente"] = {
413516,
},
["Ornato de abrasacielos"] = {
413517,
},
["Fuerza de Menethil"] = {
413518,
},
["Arúspice de almas"] = {
413519,
},
["Pastando a medianoche"] = {
413520,
},
["Colmillo de sastrón"] = {
413521,
},
["Llanto de la viuda"] = {
413522,
},
["Hoja de sombra"] = {
413523,
},
["Edicto del cruzado redimido"] = {
413524,
},
["[DNT] Hot Potato Vehicle Aura"] = {
413526,
},
["Desenroscar"] = {
413529,
413532,
413536,
},
["Granada de chatarra sobrecargada"] = {
413530,
},
["[DNT] Check Unstable Essence Casts"] = {
413541,
},
["[DNT] Timeport to Naxxramas"] = {
413549,
},
["[DNT]  Check Unstable Essence Casts"] = {
413551,
},
["Rabieta de tempestad"] = {
413552,
413592,
},
["Arrojar granada de chatarra sobrecargada"] = {
413553,
},
["[DNT] Demonic Eyes"] = {
413554,
413598,
413793,
},
["Tirar del objetivo"] = {
413556,
},
["Madre Esthra colgante"] = {
413558,
},
["[DNT] Summon Grenade"] = {
413559,
421109,
},
["Advertencia de seguida de IA de bot"] = {
413569,
422131,
422354,
422355,
422356,
422357,
422358,
422359,
422360,
422361,
422362,
423677,
423678,
423679,
424126,
424127,
424129,
424130,
424131,
424133,
424134,
424135,
424533,
424561,
427219,
427220,
427221,
427257,
427562,
429401,
433117,
447082,
454720,
463694,
1232482,
1241150,
1243920,
1243927,
1244327,
1249713,
1268838,
},
["Asistencia"] = {
413570,
426758,
1263600,
},
["Create Note [DNT]"] = {
413571,
},
["[DNT] Throw Potato At Rift"] = {
413574,
419786,
},
["[DNT] Throw Potato Select Target"] = {
413575,
},
["Quest Giver [DNT]"] = {
413576,
},
["[DNT] Threatening Roar"] = {
413578,
},
["Gran araña colgante"] = {
413581,
},
["Arrebato cromático"] = {
413585,
413767,
413768,
413769,
413776,
413777,
413781,
},
["Matriz glauca"] = {
413587,
418423,
420554,
420563,
423316,
423318,
424842,
425292,
425295,
425296,
426759,
426760,
426761,
427127,
},
["Eyección nociva"] = {
413588,
413590,
},
["Contemplando la piedra de juramento"] = {
413595,
},
["[DNT] Heat Wave"] = {
413599,
},
["Más agua"] = {
413601,
413707,
},
["Detener el agua"] = {
413602,
},
["Conexión de esencias"] = {
413608,
413610,
415184,
},
["Maldición intemporal"] = {
413618,
413619,
413620,
413621,
},
["Devolver páginas"] = {
413625,
},
["Brasathal"] = {
413645,
413646,
},
["[DNT] Extra Action Blocker Aura"] = {
413647,
},
["[DNT] Hot Potato Time Rift Aura"] = {
413649,
},
["[DNT] Time Rift Ping"] = {
413650,
},
["[DNT] Time Rift Impact"] = {
413653,
},
["Efecto de pantalla de falla temporal"] = {
413656,
},
["Cromiéstasis"] = {
413657,
414262,
417460,
},
["Time Rift Spawn FX"] = {
413661,
417614,
417615,
},
["Time Rift Spawn FX (Large)"] = {
413662,
},
["Time Rift Spawn FX (Extra Large)"] = {
413663,
},
["Time Rift Spawn FX (Huge)"] = {
413665,
},
["Crear un gancho de agarre"] = {
413666,
},
["¡Tic, toc!"] = {
413667,
},
["Guardar gancho de agarre"] = {
413668,
},
["Augmentation Evoker NPC Booster"] = {
413669,
},
["[DNT] Capacitor Charge"] = {
413675,
},
["[DNT] Control Panel Stacks Up"] = {
413678,
},
["[DNT] Capacitor Ping On"] = {
413680,
},
["[DNT] Capacitor Ping Off"] = {
413681,
},
["Condensador de golpes"] = {
413682,
},
["Create Smelly Cheese  [DNT]"] = {
413691,
},
["Flema de fuego"] = {
413692,
413693,
1216848,
1249236,
1249237,
1249238,
1256811,
1264136,
1266739,
1266745,
1294633,
},
["[DNT] Control Panel Stacks Down"] = {
413696,
},
["¡Atrapado en el tiempo!"] = {
413699,
413705,
413706,
417136,
},
["Q05 - Abandonar hechizo"] = {
413700,
},
["¡Lanza!"] = {
413702,
},
["Lanzar juguetes"] = {
413703,
413704,
414056,
},
["Widget Icons - Fire [DNT]"] = {
413708,
},
["[DNT]  Summon Rotpaw"] = {
413709,
},
["Fragmento paracausal de senescal"] = {
413710,
413711,
414838,
418896,
},
["[DNT] Hadwin Reacts to  Rotpaw Death"] = {
413713,
},
["[DNT] Update Phase Shift"] = {
413714,
},
["Descomposición vinculante"] = {
413717,
418550,
},
["[DNT] Shades of Scarlet Guardian"] = {
413718,
},
["[DNT] Shades  of Scarlet Guardian"] = {
413719,
},
["[DNT] Kill Credit: Speak to Fearful Crusader"] = {
413721,
},
["[DNT] Gear Distributed"] = {
413723,
},
["Distribuir equipo"] = {
413724,
},
["[DNT] Kill Credit: Crusader Fades Away"] = {
413725,
},
["[DNT] Kill Credit: Speak to Dathrohan"] = {
413726,
},
["[DNT] Kill Credit: Dathrohan Fades Away"] = {
413727,
},
["[DNT] Travard goes to HQ"] = {
413728,
},
["[DNT] Kill Credit: Speak to Suzannah"] = {
413729,
},
["[DNT] Kill Credit: Suzannah Fades Away"] = {
413730,
},
["Inducción contemplada"] = {
413731,
},
["[DNT]Lava Wave"] = {
413732,
},
["Soltar llave inglesa"] = {
413734,
},
["Conflujo de líneas temporales"] = {
413737,
413809,
413810,
416888,
417482,
419379,
419380,
419383,
421080,
1291696,
1291697,
},
["Persuasor nerubiano"] = {
413738,
},
["Hoja de poderío profano"] = {
413739,
},
["Hacha de hueso hendido"] = {
413740,
},
["El eructador de la plaga"] = {
413741,
},
["Brazales de venganza"] = {
413742,
},
["Gema de los nerubianos"] = {
413743,
},
["El sueño final"] = {
413744,
},
["Caja torácica de ensamblaje enchapado"] = {
413745,
},
["Hoja del serafín caído"] = {
413746,
},
["Ataduras del alma recolectada"] = {
413747,
},
["Corazón frígido preservado"] = {
413748,
},
["El rostro de la fatalidad"] = {
413749,
},
["Presagista de la muerte"] = {
413750,
},
["Mirada helada de vermis de escarcha"] = {
413751,
},
["Mirada frígida de vermis de escarcha"] = {
413752,
},
["Alba de muerte"] = {
413753,
},
["Vestido necrótico"] = {
413754,
},
["Guanteletes de los implacables"] = {
413755,
},
["Botas de desplazamiento"] = {
413756,
},
["Apuesta de la muerte"] = {
413757,
},
["Cinturón del mentor"] = {
413758,
},
["Servobrazo reemplazado"] = {
413759,
},
["Lenguados perdidos de Lucien"] = {
413761,
},
["[DNT] Controller Aura"] = {
413762,
},
["Pasivo de defensa general - Plato"] = {
413766,
463152,
1223210,
1226381,
},
["Reúnete con Cromi"] = {
413770,
},
["Crear portal: Templo del Orden"] = {
413773,
},
["Crear portal: Reposo de Galakrond"] = {
413774,
},
["Crear portal: Imperio Negro"] = {
413775,
},
["Sudario de magia prohibida"] = {
413788,
},
["[DNT] Kill Credit: Talthis and Valunei Through Portal"] = {
413789,
},
["[DNT] Charged Aura"] = {
413790,
},
["[DNT] Pylon Explosion Ping"] = {
413791,
},
["[DNT] Kill Credit: Thomas Turn-In Ready"] = {
413794,
},
["[DNT] RTC - MRC"] = {
413795,
},
["[DNT] Kill Credit: Hadwin and Nolaki Through Portal"] = {
413796,
},
["[DNT] Kill Credit: Travard Through Portal"] = {
413799,
},
["[DNT] Terrified Shade Conversation 01"] = {
413801,
},
["[DNT] Terrified Shade Conversation 02"] = {
413802,
},
["Burbuja sanadora"] = {
413804,
},
["Forma de tiburón temible"] = {
413805,
},
["Dentellada temible"] = {
413806,
413807,
},
["[DNT] Whisper to Player"] = {
413812,
},
["[DNT] Terrified Shade Conversation 03"] = {
413820,
},
["[DNT] Mad Shade Conversation 01"] = {
413821,
},
["[DNT] Berserk Energy"] = {
413822,
},
["[DNT] Antlered Skull"] = {
413823,
},
["Grano apestado"] = {
413824,
},
["Pterrordáctilo escarlata"] = {
413825,
},
["(DNT) Channel: Void Ray"] = {
413826,
},
["Grifo de puerto"] = {
413827,
},
["Recolecta granos"] = {
413828,
},
["Colisión sigilosa"] = {
413829,
417532,
},
["Conversión de llamas"] = {
413840,
417840,
420056,
427135,
},
["Carrying Papers [DNT]"] = {
413842,
},
["Cancel Conversations [DNT]"] = {
413844,
1249955,
1282925,
1282927,
1282929,
1282938,
},
["Fire Conversation 01 [DNT]"] = {
413845,
},
["[DNT] Zul - Area Trigger"] = {
413846,
},
["Time Signature - Start Coffee Conversation [DNT]"] = {
413847,
},
["[DNT] Oil Puddle Visual"] = {
413849,
},
["Derrame de aceite"] = {
413853,
459666,
459669,
459671,
459674,
459678,
468545,
1215673,
1215674,
1216332,
1216333,
1216441,
1218516,
},
["Ubicación amenazada"] = {
413855,
415441,
415471,
415487,
415538,
},
["Time Signature - Start Five-Eon Energy Conversation [DNT]"] = {
413856,
},
["Time Signature - Start Eonized Latte Conversation [DNT]"] = {
413857,
},
["[DNT] Start Escape"] = {
413858,
},
["Estado de Moric"] = {
413859,
},
["Fregar charco de aceite"] = {
413862,
},
["Time Displaced Titanic Device 001 [DNT]"] = {
413863,
},
["Time Displaced Titanic Device 002 [DNT]"] = {
413864,
},
["Time Displaced Titanic Device 003 [DNT]"] = {
413865,
},
["[DNT] Oil Puddle - Control Aura"] = {
413866,
},
["[DNT] Summon Oil Creature"] = {
413867,
},
["[DNT] Oman Teleport Wrapper"] = {
413868,
},
["Revelar pergamino antiguo"] = {
413869,
413906,
},
["(DNT) Eyes of N'zoth"] = {
413870,
},
["Regeneración de IA / Crít."] = {
413873,
430779,
458019,
1232713,
},
["Lluvia tóxica"] = {
413875,
413885,
413887,
413888,
413947,
1300709,
1300710,
1300711,
1300712,
1300713,
1307316,
1307317,
1307318,
},
["Identificar casco"] = {
413876,
},
["Identificar sobrehombros"] = {
413877,
},
["Identificar pechera"] = {
413878,
},
["Identificar brazales"] = {
413879,
},
["Identificar guanteletes"] = {
413880,
},
["Identificar cinturón"] = {
413881,
},
["Identificar leotardos"] = {
413882,
},
["Identificar botas"] = {
413883,
},
["Líder del grupo"] = {
413899,
},
["Activación del faro"] = {
413901,
},
["Manto glacial peculiar"] = {
413903,
},
["Cosechabot animado"] = {
413907,
},
["Cabezazo valeroso"] = {
413909,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["Diablillo festivo"] = {
413912,
413913,
},
["Ímpetu ardiente de Señora Sombra"] = {
413914,
},
["Teleport to Current Target [DNT]"] = {
413915,
},
["[DND] Camera Flash"] = {
413916,
},
["Conversation Aura: Talk/Point/Question/Yes/No/ [DNT]"] = {
413917,
},
["Otorgar heroísmo"] = {
413918,
},
["Extraer esencia perdida en el tiempo"] = {
413920,
},
["Killed Fel Illidan [DNT]"] = {
413921,
414246,
},
["Party Hat[DNT]"] = {
413926,
},
["[DND] On Quest Complete"] = {
413929,
},
["[DNT] To the Black Empire Timeway"] = {
413930,
},
["Portal temporal al Imperio Negro"] = {
413931,
},
["[DNT] Kick Bot"] = {
413933,
},
["Tromba machacapiedras"] = {
413943,
},
["Minor Find - Excavation Area Trigger [DNT]"] = {
413945,
},
["[DNT] Jaina Wand"] = {
413946,
},
["[DNT] Clue Spot - Spawn Spell"] = {
413948,
415550,
415890,
416295,
416359,
416632,
418368,
418701,
421549,
},
["Activación mecánica"] = {
413951,
},
["Aburrido hasta la muerte"] = {
413958,
},
["Golpear suavemente"] = {
413960,
},
["Burning Shader [DNT]"] = {
413963,
},
["[DNT] Subjugator Subjugate Demon Push"] = {
413971,
},
["Cancel Bunny Visual [DNT]"] = {
413974,
},
["[DNT] Kill Credit: First Black Empire Conversation"] = {
413985,
},
["Eye of Kilrogg Aura Cancel [DNT]"] = {
413988,
},
["Transacciones mutuamente beneficiosas"] = {
413989,
},
["Extracción de azotador completa"] = {
413990,
},
["[DNT] Dummy Aura - Combat Phase"] = {
413998,
},
["Time Rift Opens [DNT]"] = {
414002,
},
["Planta arrancada"] = {
414005,
416826,
430465,
430466,
454771,
},
["[DNT] Kill Credit: Valunei & Iriska Black Empire Conversation"] = {
414006,
},
["[DNT] Magnifying Glass Visual"] = {
414008,
},
["Obtener una pista jugosa"] = {
414021,
414023,
414027,
414034,
415600,
415601,
415602,
415607,
415912,
415913,
415915,
415916,
416312,
416313,
416314,
416315,
416475,
416477,
416478,
416480,
416668,
416669,
416671,
416672,
418393,
418394,
418395,
418396,
418706,
418707,
418708,
418709,
},
["Café de lágrima"] = {
414024,
},
["Altar of Storms Teleport Return [DNT]"] = {
414025,
},
["Tiempo errante"] = {
414031,
414032,
414033,
421012,
},
["El despertar de la Tierra"] = {
414035,
},
["Lanzar a Wrathion"] = {
414043,
414054,
},
["Agarrando a la cría Wrathion"] = {
414045,
},
["(DNT) Darkmoon Faire - Madam Shadow's Stagecoach (MA)"] = {
414048,
},
["Investigando pista"] = {
414051,
414733,
414735,
415788,
415981,
416305,
416348,
416622,
418362,
418712,
418713,
418714,
430539,
430541,
430903,
430904,
430925,
430926,
430937,
430938,
430945,
430946,
1284819,
},
["(DNT) Kill Credit: Leave the City (MA)"] = {
414052,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger"] = {
414058,
},
["Lista."] = {
414062,
},
["[DNT] Kill Credit: Iriska Illusion Dispelled"] = {
414063,
},
["Amanecer glorioso"] = {
414065,
461246,
},
["Ausencia temporal"] = {
414069,
419450,
},
["[DNT] Valunei vs Iriska"] = {
414072,
},
["Convicción lumínica"] = {
414073,
},
["Deflagración abrasadora"] = {
414078,
414189,
},
["Desecrate Cloth Item (DNT)"] = {
414089,
},
["Desecrate Leather Item (DNT)"] = {
414092,
},
["Desecrate Mail Item (DNT)"] = {
414093,
},
["Desecrate Plate Item (DNT)"] = {
414094,
},
["Profanar con ropa maldita"] = {
414097,
},
["Profanar con cuero lánguido"] = {
414098,
},
["Profanar con escamas de la plaga"] = {
414099,
},
["Profanar con metal no-muerto"] = {
414100,
},
["Montículo fúngico"] = {
414101,
},
["Masa fúngica"] = {
414102,
},
["Gorro de pensamiento engañoso"] = {
414103,
},
["[DNT] Dowsing - Concord Observatory"] = {
414104,
},
["Purificar casco"] = {
414105,
},
["Purificar sobrehombros"] = {
414106,
},
["Purificar pechera"] = {
414107,
},
["Purificar brazales"] = {
414108,
},
["Purificar guanteletes"] = {
414109,
},
["Purificar cinturón"] = {
414110,
},
["Purificar leotardos"] = {
414111,
},
["Purificar botas"] = {
414112,
},
["Sentencia justa"] = {
414113,
},
["Checkpoint 1 [DNT]"] = {
414115,
},
["Checkpoint 2 [DNT]"] = {
414116,
},
["Checkpoint 3 [DNT]"] = {
414117,
},
["Checkpoint 4 [DNT]"] = {
414118,
},
["Summon Clue Morsels [DNT]"] = {
414126,
415774,
415973,
416308,
416347,
416626,
418366,
418693,
421560,
},
["Luz rebosante"] = {
414127,
414133,
461244,
461499,
},
["Obtener bocados de pistas"] = {
414128,
414129,
414130,
414331,
415775,
415776,
415777,
415972,
415974,
415976,
416301,
416302,
416303,
416343,
416345,
416346,
416623,
416624,
416625,
418363,
418364,
418365,
418690,
418691,
418692,
421561,
421563,
421564,
},
["Danza del viento"] = {
414132,
432180,
432181,
},
["Liberación de Adamanthia"] = {
414134,
414137,
},
["Misil de tierra excavador"] = {
414135,
},
["Radiancia reluciente"] = {
414139,
461245,
1241805,
1241866,
},
["[DNT] TRAIN IF NEEDED"] = {
414142,
},
["Arrebatormenta"] = {
414145,
417048,
417335,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Alliance (NJS)"] = {
414146,
},
["[DNT] Flamethrower Turret Control Aura"] = {
414147,
},
["Raíz de parasidio"] = {
414148,
},
["[DNT] Lava Beam Main Aura Caster - Direction+"] = {
414149,
},
["[DNT] Flame Jet Periodic Aura"] = {
414150,
},
["[DNT] Rotate+"] = {
414151,
},
["[DNT] Flame Jet Area Trigger"] = {
414153,
},
["Time Rift Death FX"] = {
414156,
},
["Lanzar a la cría Wrathion"] = {
414157,
},
["[DNT] Flame Jet Area Trigger - Rotated 90"] = {
414159,
},
["[DNT] Flame Jet Periodic Aura - Rotated 90"] = {
414160,
},
["[DNT] Flamethrower Explosion"] = {
414163,
},
["[DNT] Rotate-"] = {
414165,
},
["[DNT] Lava Beam Main Aura Caster - Direction-"] = {
414166,
},
["Furia de encarnación"] = {
414167,
414171,
414172,
414174,
},
["Time Rift Despawn FX"] = {
414168,
},
["Devastación cataclísmica"] = {
414177,
414182,
414183,
414184,
414205,
414241,
414243,
414285,
414482,
414483,
414652,
},
["Trascendencia de línea temporal"] = {
414178,
414293,
417384,
417385,
},
["Oleada onírica creciente"] = {
414194,
418560,
421783,
422114,
},
["Soltar batería cargada"] = {
414201,
},
["Spawn Titan Disc [DNT]"] = {
414202,
414209,
},
["Luz del sol naciente"] = {
414204,
461250,
1277651,
},
["Protector del recolector"] = {
414210,
},
["Corazón de la Montaña"] = {
414212,
414223,
},
["[DNT] Destroy Creature"] = {
414215,
},
["Confluencia de portales de tiempo"] = {
414216,
},
["[DNT] Explode - Missile"] = {
414218,
},
["Pinzas raíz de sombras"] = {
414219,
},
["Destroy Whistle [DNT]"] = {
414220,
},
["Spawn Mechanized Item [DNT]"] = {
414221,
414222,
},
["[DNT] Explode - Transform"] = {
414224,
},
["[DNT] Summon Bolts"] = {
414225,
},
["[DNT]Cancel Black Whelp Intro Conversation"] = {
414227,
},
["Ebyssian Dummy Nuke"] = {
414229,
},
["Teletransporte al Ojo de Ysera"] = {
414231,
414233,
414236,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["Sueños cinéreos"] = {
414235,
414239,
414244,
414248,
},
["[DNT] Q03 - Small Clue Line Ping"] = {
414237,
},
["[DNT] Q03 - Clue Line Ping"] = {
414240,
},
["Blizzard [DNT]"] = {
414247,
},
["Pinzas raizoscuras"] = {
414250,
},
["Grappling Hook [DNT]"] = {
414251,
},
["Spawn Murloc alexstrasza [DNT]"] = {
414252,
},
["Downbeat Data - Spawn Time-Sick Creature"] = {
414258,
},
["Portal temporal a Tanaris"] = {
414260,
},
["Portal temporal desde Tanaris"] = {
414261,
},
["Eliminar Cromiéstasis"] = {
414263,
},
["Soñador cinéreo"] = {
414264,
},
["[DNT] Periodic Fire the Missiles"] = {
414265,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Horde (NJS)"] = {
414270,
},
["[PH] Calibrate Thinking Hat"] = {
414272,
415588,
},
["Mano de divinidad"] = {
414273,
1242008,
},
["[DNT] Tint Aura - Blue"] = {
414274,
},
["[DNT] Thomas Ghostly Cosmetic"] = {
414275,
},
["Llama torrencial"] = {
414279,
414282,
414284,
414286,
},
["[DNT] Ride Vehicle - Invisible Man"] = {
414283,
},
["10.0.7 Intro / 10.1.0 Intro Quest Launch"] = {
414287,
},
["[DNT] Grasp Family Clones"] = {
414295,
},
["Rock Transformation [DNT]"] = {
414296,
},
["Desenrollar"] = {
414303,
414304,
414305,
1290001,
1290003,
1292315,
1306133,
1307890,
},
["Remy cosechador invocado - Abandonar vehículo"] = {
414313,
},
["Palanca de emergencia para anular bombas"] = {
414314,
},
["Lobo de guerra blanco"] = {
414316,
},
["Asador de insectos"] = {
414317,
414318,
},
["Ídolo en la cabeza"] = {
414320,
},
["Dirección de los ídolos"] = {
414322,
},
["Grifo negro voraz"] = {
414323,
},
["Albatros dedos de oro"] = {
414324,
418938,
},
["[DNT] Create Quest Item"] = {
414325,
},
["Dragón tormenta vil"] = {
414326,
418941,
},
["Sabueso de azufre"] = {
414327,
},
["Gigante perfeccionado"] = {
414328,
418890,
},
["Vencedor de la Plaga"] = {
414334,
},
["Salto de Remy"] = {
414335,
414344,
},
["Hojas embebidas"] = {
414336,
414339,
414340,
414342,
},
["Ídolo de Ohn'ahra"] = {
414338,
459700,
},
["Soltar palanca de emergencia para anular bombas"] = {
414341,
},
["Interacción (Traslado a cubierta de Abrasacielos en propulsor)"] = {
414345,
},
["Interacción (Traslado a cubierta de la Nave de la Horda en propulsor)"] = {
414348,
},
["[DNT] Quest Credit"] = {
414352,
},
["Aterrizaje del salto de Remy"] = {
414354,
},
["[DNT] Doomsday Device - Control Aura"] = {
414355,
},
["Actitud de espada y cuchillo"] = {
414357,
},
["[DNT] Doomsday Device Expoision Aura"] = {
414358,
},
["Elemental en levantamiento"] = {
414359,
},
["ShowOff(Shadow)>Applaud [DNT]"] = {
414360,
},
["Conversation Aura: Talk/Question/Exclaim/ShowOff(Shadow) [DNT]"] = {
414361,
},
["[DNT] Lightning Orb Attack"] = {
414362,
},
["[DNT] Lightning Orb Aura"] = {
414364,
},
["[DNT] Summon Raygun"] = {
414366,
},
["Cosecha de tormento"] = {
414367,
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
},
["Suelo perforado"] = {
414375,
414376,
},
["Rusziona"] = {
414377,
},
["Piedra de vuelo de eco de tormenta"] = {
414380,
},
["Oman Letter Quest Push [DNT]"] = {
414384,
},
["Grifo corrupto"] = {
414386,
},
["Control remoto"] = {
414394,
459652,
},
["[DNT] Timeport to Val'sharah"] = {
414395,
},
["Cosmetic Aura: Book Creature [DNT] - Fade Out"] = {
414402,
414404,
},
["[DNT] Dowsing - Dragonskull Cave"] = {
414405,
},
["Ola refrescante"] = {
414409,
414410,
},
["[DNT] Slow Up Jump Test"] = {
414413,
414418,
414432,
414441,
424672,
424676,
424681,
425185,
},
["Interact with Jetpack [DNT]"] = {
414414,
},
["Enganche de calabacín"] = {
414415,
414417,
},
["Cerbatana de burbujas"] = {
414419,
414636,
424612,
424636,
},
["[DNT] Slow Up Jump Test - fall to ground"] = {
414421,
424677,
425186,
},
["Off the Page Despawn Visual"] = {
414423,
414517,
},
["Lanza abrasadora"] = {
414425,
414426,
414427,
414572,
414888,
424663,
424664,
425414,
426155,
426185,
426202,
426263,
427230,
427269,
},
["Belastrasza"] = {
414428,
},
["[DNT] Spellvis for Pitted Blade"] = {
414429,
},
["Rectitud resplandeciente"] = {
414443,
414444,
414445,
414448,
414450,
},
["[DNT] Summon Hostile Elemental"] = {
414453,
415415,
417203,
419317,
427703,
},
["Branquias dentadas"] = {
414466,
},
["Bomba de tinta verde"] = {
414468,
},
["Superficie de distribución de golpes"] = {
414473,
},
["Contrabando de la Llama Hendida"] = {
414474,
},
["Modo de visualización de fuegos dañinos"] = {
414475,
},
["Modo generador de agujeros de gusano"] = {
414477,
},
["[DNT] Firehurts Display Mode - Summon"] = {
414484,
},
["Killed HvA Varian [DNT]"] = {
414487,
},
["[DNT] Soulstone Cosmetic"] = {
414490,
414495,
},
["Fuegos artificiales dañinos"] = {
414491,
},
["Explosión de fuego dañino"] = {
414492,
},
["Presencia inquietante"] = {
414501,
414505,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["Marca de Fyr'alath"] = {
414532,
417443,
417457,
417630,
422805,
},
["Kazulín"] = {
414533,
},
["Tromba rompepiedra"] = {
414535,
414580,
414581,
414582,
414583,
414604,
414605,
414625,
414656,
416717,
416718,
416720,
},
["Rugido de dolor"] = {
414544,
414545,
},
["[DNT] Tracking Quest: Forsaken Heritage"] = {
414546,
},
["[DNT] Tracking Quest: Night Elf Heritage"] = {
414550,
},
["Metronógrafo de Melly"] = {
414551,
},
["Rompepiedra"] = {
414552,
},
["Invocaciones abrasadoras"] = {
414558,
414561,
},
["Adamanthia - Secuelas"] = {
414563,
416033,
},
["Ropa maldita"] = {
414564,
},
["Cuero lánguido"] = {
414565,
},
["Escamas de la plaga"] = {
414566,
},
["Metal no-muerto"] = {
414567,
},
["Limpieza de Adamanthia"] = {
414568,
},
["Artifact Transformation [DNT]"] = {
414571,
415390,
417155,
417977,
419255,
427414,
427497,
428183,
428441,
},
["Hiedra venenosa"] = {
414579,
},
["Rastro de flores"] = {
414584,
414587,
414588,
424618,
},
["Bola de lava"] = {
414586,
},
["Golpes cargados de relámpago"] = {
414589,
414591,
},
["Chanclos pateacubos"] = {
414590,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["Soplo de veneno"] = {
414595,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Llamas funde-alas"] = {
414603,
414606,
414608,
},
["Tasa de recuperación del tiempo de reutilización"] = {
414611,
},
["Bandera de batalla"] = {
414612,
},
["Descubre a Iggy"] = {
414631,
},
["Completamente cubierto de tierra"] = {
414633,
415022,
},
["Un poco cubierto de tierra"] = {
414637,
415101,
},
["Catcher 1 [DNT]"] = {
414638,
414639,
447436,
1255576,
1255578,
},
["Generic Ride Aura Seat 1 - 1000 yard range"] = {
414640,
},
["Apenas cubierto de tierra"] = {
414641,
415103,
},
["Generic Ride Aura Seat 2 - 1000 yard range"] = {
414643,
},
["Generic Ride Aura Seat 3 - 1000 yard range"] = {
414645,
},
["Generic Ride Aura Seat 4 - 1000 yard range"] = {
414646,
},
["Empowering [DNT]"] = {
414648,
414649,
},
["Frío polar"] = {
414658,
414659,
},
["Barrera masiva"] = {
414660,
},
["Machaque de pescado"] = {
414665,
},
["Suministros encontrados"] = {
414667,
414682,
},
["Poción de maná de Arathor"] = {
414668,
},
["Equipando Campeón de veraplata"] = {
414669,
414670,
},
["[DNT] Tint Aura - Frozen - Blue"] = {
414672,
},
["Invocar calabacín gigante"] = {
414674,
414676,
429477,
429478,
},
["Score Area Trigger"] = {
414675,
},
["[DNT] Area Trigger Enter Spell - Summon Clone"] = {
414681,
},
["Atar calabacín gigante"] = {
414685,
},
["[DNT] Player Clone"] = {
414688,
1261929,
1261930,
},
["[DNT] Player Clone - Reverse Cast"] = {
414690,
},
["[DNT] Frozen Time Rift Spawn - No Missile"] = {
414699,
},
["Engranajetornillómetro"] = {
414701,
},
["Enfoque bendito"] = {
414708,
},
["Killed Black Empire Boss [DNT]"] = {
414709,
},
["[DNT] Clone Summoned"] = {
414710,
},
["[DNT] Ping Lysander and Arko'narin in Stormwind"] = {
414712,
},
["Céfiros de Oleada onírica"] = {
414731,
},
["Plataforma de salto champiñón"] = {
414744,
414745,
414746,
414781,
414797,
414997,
416776,
1269267,
1282870,
1282872,
},
["[DNT] 20% Ping"] = {
414749,
},
["[DNT] 40% Ping"] = {
414750,
},
["[DNT] 60% Ping"] = {
414752,
},
["[DNT] 80% Ping"] = {
414753,
},
["Embate de escoria"] = {
414758,
414761,
414765,
},
["[DNT] Player Clone - Dracthyr"] = {
414759,
},
["Considerablemente cubierto de tierra"] = {
414767,
415088,
},
["Tornado virulento"] = {
414770,
},
["Tormento perforante"] = {
414777,
414834,
},
["[DNT] Research Familiar - Transfer Info"] = {
414788,
414790,
},
["Escoriamita fundida"] = {
414793,
414794,
414795,
},
["Channel [DNT]"] = {
414798,
472042,
},
["Elemental Energize Ping - Minor Finds [DNT]"] = {
414804,
},
["Elemental De-Energize Ping - Minor Finds [DNT]"] = {
414805,
},
["[DNT] Channel to Minor Find"] = {
414807,
},
["Aliento de calabaza"] = {
414817,
414820,
414839,
414841,
414842,
414843,
414844,
414851,
},
["Ofrenda del Árbol joven de la vida"] = {
414819,
418783,
},
["[DNT] Summon Collider"] = {
414821,
414822,
416764,
},
["Transform: Visage -> Dragon (Vyranoth) [DNT]"] = {
414833,
414835,
419533,
419534,
},
["[DNT] Quest Launch"] = {
414840,
},
["Transform: Visage -> Dragon (Fyrakk) [DNT]"] = {
414845,
414846,
},
["[DNT] Suffusion Camp Complete"] = {
414847,
},
["Aura de antorcha"] = {
414848,
424115,
},
["Cantidad final de moneda"] = {
414849,
416275,
},
["Ocultar nombre"] = {
414853,
},
["Fragmento paracausal de Sulfuras"] = {
414856,
414857,
414858,
418894,
},
["Efecto"] = {
414859,
},
["Invocar cerebrito"] = {
414861,
},
["Salto champiñón"] = {
414862,
422351,
},
["Boffins Following Player [DNT]"] = {
414863,
},
["Colisión de Sulfuras"] = {
414865,
},
["Explosión de Sulfuras"] = {
414866,
},
["Torch Aura (beam)"] = {
414868,
},
["Azotador oculto"] = {
414871,
},
["Fragmento paracausal de Val'anyr"] = {
414872,
418892,
},
["Bendición de los reyes eternos"] = {
414873,
},
["Fragmento del toque de Val'anyr"] = {
414875,
414912,
},
["Torch Aura (Energized)"] = {
414876,
},
["Evoker Augmentation 10.1 Class Set 2pc"] = {
414877,
},
["Evoker Augmentation 10.1 Class Set 4pc"] = {
414878,
},
["Darkmoon Faire Teleport - Phineas [DNT]"] = {
414879,
},
["Seleccionador"] = {
414880,
},
["Mirada ardiente de Fyrakk"] = {
414885,
},
["[DNT] Ruska Ping - Artifact Found"] = {
414886,
},
["[DNT] Ruska Ping - Monster Found"] = {
414889,
},
["[DNT] Ruska Ping - Rock Found"] = {
414890,
},
["BIG Bunny Visual [DNT]"] = {
414894,
},
["[DNT] Ruska Ping - Unique Find Unearthed"] = {
414897,
},
["Barril de diversión"] = {
414910,
},
["[DNT] Q07b - Despawn Clone"] = {
414927,
},
["Fragmento paracausal de Martillo Maldito"] = {
414928,
418898,
},
["Q03 - Abandonar"] = {
414930,
},
["Conversación - Misión de Ironus 01"] = {
414931,
},
["Ráfaga de tierra"] = {
414933,
},
["Princesa Vorquistrasza"] = {
414934,
416679,
},
["Golpe de fatalidad"] = {
414935,
},
["Golpes de guerra"] = {
414936,
414951,
},
["Nacido en la llama"] = {
414937,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["Adorno ilusorio: Sueños"] = {
414946,
414947,
},
["[PH] Torch Area Trigger (locked object)"] = {
414948,
},
["Torch Aura (beam) Locked Object"] = {
414954,
},
["Golpe de rey"] = {
414955,
},
["[DNT] Niffen Wagon - Full, Meat"] = {
414956,
},
["[DNT] Hologram Aura"] = {
414958,
1225831,
1259857,
},
["Espinas de llama"] = {
414959,
},
["[DNT] Travard Returns"] = {
414960,
},
["[DNT] Summon Hologram"] = {
414961,
},
["Zhusadormu"] = {
414962,
},
["[DNT] Hologram Rotation"] = {
414963,
},
["[DNT] Ping Hologram Projector"] = {
414964,
},
["Cuidar hongos"] = {
414965,
414987,
415298,
415366,
},
["Fragmento paracausal de Azzinoth"] = {
414968,
418899,
},
["Sueño de primavera"] = {
414969,
},
["Ola cronodesplazada"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["Zalethgos"] = {
414973,
},
["Raíces abrasadoras"] = {
414974,
417660,
417662,
417663,
418654,
422614,
},
["Ira de Azzinoth"] = {
414976,
},
["Fuegos de Azzinoth"] = {
414977,
417468,
},
["Ola invisible cronodesplazada"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["Emblema de ensueño de vástago encantado"] = {
414985,
},
["Enjambrista real"] = {
414986,
},
["Emblema de ensueño de vermis encantado"] = {
414988,
},
["Emblema de ensueño de Aspecto encantado"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Orbe extintor"] = {
414998,
414999,
415000,
415017,
415145,
417269,
},
["Fragmento paracausal de Agonía de Escarcha"] = {
415006,
418897,
},
["Vid de marzo"] = {
415009,
415011,
415047,
},
["Actitud de espada"] = {
415020,
},
["[DNT]Aurantia Summon Zone Aura Version"] = {
415026,
},
["[DNT]Aurantia Maintain Guardian Zone Aura Version"] = {
415027,
},
["[DNT]Ping Aurantia for Guardian"] = {
415030,
},
["Major Find Excavation Area Trigger [DNT]"] = {
415031,
416223,
417370,
},
["Forma de exánime"] = {
415033,
415133,
415170,
},
["Descanso frío"] = {
415035,
},
["Teme por tu vida"] = {
415036,
415038,
},
["Eternus Explained [DNT]"] = {
415039,
},
["Toque de exánime"] = {
415052,
},
["Elemental Energize Ping [DNT}"] = {
415053,
},
["Kill Credit Timer [DNT]"] = {
415056,
415418,
417196,
417236,
417247,
420970,
427574,
430663,
472257,
},
["[DNT]Incense Brew Accept Aura"] = {
415060,
},
["[DNT]Cancel Incense Brew Aura"] = {
415061,
},
["[DNT]Cancel Incense Herbs Aura"] = {
415064,
},
["[DNT]Cancel Incense Crystals Aura"] = {
415065,
},
["[DNT]Cancel All Incense Auras"] = {
415067,
},
["[DNT]Incense Slime Mix In Kill Credit"] = {
415074,
},
["¡Excavación iniciada!"] = {
415075,
},
["Actitud de hacha"] = {
415090,
},
["Actitud de cuchillo"] = {
415094,
},
["Reanudar tiempo"] = {
415095,
417816,
418758,
},
["Ligeramente cubierto de tierra"] = {
415102,
},
["Riverbed - Despawn De-Energize Objects [DNT]"] = {
415107,
},
["[DNT] Back En-masse"] = {
415110,
},
["[DNT] Valunei Hammer of Wrath Event"] = {
415111,
},
["Eyección maligna"] = {
415117,
415189,
},
["Muerte encarnada"] = {
415130,
415245,
},
["Escarcha de exánime"] = {
415132,
},
["Escarcha inminente"] = {
415136,
},
["[DNT] Torch Unlock"] = {
415137,
},
["Calmando al vorquin bebé"] = {
415141,
},
["Time Signature - Q4/Q5 Complete Ping [DNT]"] = {
415146,
},
["Caos de lechúcico lunar"] = {
415147,
415151,
},
["[DNT] Moonkin Summon 1"] = {
415148,
},
["Capturando libélula escurridiza"] = {
415149,
},
["Atrapando croacuerno bebé"] = {
415152,
},
["Gafas de sol doradas periódicas"] = {
415163,
},
["Portal a Exoramas"] = {
415164,
},
["Estabilizando resguardos"] = {
415166,
},
["\"Pidiendo prestado\" el libro"] = {
415167,
},
["Step 04 Weeds [DNT]"] = {
415171,
},
["General de la Plaga"] = {
415172,
415195,
},
["Metronógrafo++ de Melly"] = {
415175,
},
["Create Melly's Metronographer++ item [DNT]"] = {
415178,
},
["Ordena no-muertos"] = {
415180,
},
["Spawn Mantid Item [DNT]"] = {
415181,
415183,
},
["Salto de lechúcico lunar"] = {
415185,
415186,
},
["Tsunami primigenio"] = {
415187,
},
["Invocar oleada"] = {
415191,
},
["Cansancio lunar"] = {
415192,
},
["Hojas purulentas"] = {
415193,
415196,
415197,
415199,
},
["Killed Scourge Boss [DNT]"] = {
415194,
},
["Eye of Kilrogg Aura Cance - Selfl [DNT]"] = {
415198,
},
["Orden directa: “Acábalo”."] = {
415200,
},
["Extracción de hierba completa"] = {
415202,
},
["[DNT] Send Event: To Wisp"] = {
415203,
},
["[DNT] Tracking Quest"] = {
415206,
436735,
436766,
436768,
436777,
436778,
438930,
466959,
1232626,
},
["Hilos tejidoeternos"] = {
415207,
418220,
418491,
420889,
},
["Hilos de vida"] = {
415208,
415209,
418490,
420890,
423094,
423357,
425745,
425746,
425753,
425772,
425773,
425778,
425780,
425781,
426244,
427136,
427137,
427138,
427139,
427140,
427141,
427186,
427741,
427870,
},
["[DNT] Tracking Quest: Reset Quests"] = {
415210,
},
["[DNT] Ping Spell: Q03 Conversation"] = {
415211,
},
["Cadáver tocado por vileza purificado"] = {
415212,
},
["Ritual de encantador"] = {
415213,
},
["Brote de corazón de Oleada onírica"] = {
415216,
415224,
415225,
415239,
},
["Evoker Augmentation 10.0 Class Set 4pc"] = {
415221,
},
["Evoker Augmentation 10.0 Class Set 2pc"] = {
415222,
},
["Bala de cañón desperdiciada"] = {
415234,
415235,
},
["Contador de oleadas"] = {
415238,
},
["Marcar portal"] = {
415248,
},
["Bomb Lobber Visual"] = {
415255,
},
["Escudo permaardiente"] = {
415256,
},
["Shrapnel Spreader Visual"] = {
415258,
},
["[DNT] Test Inebriation (Movement Only)"] = {
415261,
},
["Carcajada insidiosa"] = {
415262,
415272,
418131,
418132,
418135,
422280,
},
["Recolectando llamas"] = {
415263,
415265,
415266,
415278,
},
["Flamethrower Visual"] = {
415271,
},
["Sniper Rifle Visual"] = {
415273,
},
["Hibernación de Oleada onírica"] = {
415275,
415277,
},
["Chaingun Visual"] = {
415276,
},
["[DNT] Despawn Phase"] = {
415283,
},
["Fragmento paracausal de Aletatrueno, la hoja húmeda del Buscaolas"] = {
415284,
415410,
418893,
},
["Vine Visual [DNT]"] = {
415285,
},
["[DNT] Send Event: Conversation at Jaedenar"] = {
415286,
},
["Bomb Visual"] = {
415291,
},
["Eruption [DNT]"] = {
415293,
},
["Esparcir igneosemillas"] = {
415294,
415296,
415302,
},
["Cabeza en llamas"] = {
415295,
415300,
415301,
415313,
415314,
415316,
415318,
415329,
415330,
416342,
423621,
423623,
423626,
},
["Brote enredador"] = {
415307,
},
["Germinación ardiente"] = {
415310,
},
["Quemados"] = {
415311,
},
["[DNT] Dowsing - Igira's Watch"] = {
415317,
},
["Summon Murloc You [DNT]"] = {
415321,
415323,
},
["Invocar Tú múrloc"] = {
415322,
415324,
},
["Kill Credit: Larodar [DNT]"] = {
415328,
},
["Cataclismo del Buscaolas"] = {
415339,
415395,
},
["Intervalo"] = {
415347,
415348,
415350,
415351,
415353,
},
["Sueños agotados"] = {
415349,
},
["Hojas de terror"] = {
415355,
415360,
415365,
415367,
},
["Tiempo caótico"] = {
415357,
415359,
},
["Summon (DNT)"] = {
415376,
418277,
461206,
1307514,
},
["Death Ping [DNT]"] = {
415379,
},
["Start Conversation: Talking Heads 4 [DNT]"] = {
415381,
},
["Start Conversation: Talking Heads 5 [DNT]"] = {
415382,
},
["Start Conversation: Talking Heads 8 [DNT]"] = {
415384,
},
["Start Conversation: Talking Heads 7 [DNT]"] = {
415385,
},
["Start Conversation: Talking Heads 6 [DNT]"] = {
415386,
},
["Start Conversation: Talking Heads 9 [DNT]"] = {
415387,
},
["Start Conversation: Talking Heads End [DNT]"] = {
415389,
},
["Más retumbos"] = {
415393,
415394,
},
["Detener retumbos"] = {
415396,
415397,
},
["Tower - Clear All + Despawn [DNT]"] = {
415400,
},
["Minor Find Excavation Area Triggers [DNT]"] = {
415402,
417198,
422665,
},
["Tormenta fúngica"] = {
415404,
415406,
425293,
},
["Trueno del Buscaolas"] = {
415412,
},
["Benevolencia"] = {
415416,
},
["History Viewed [DNT]"] = {
415417,
417249,
},
["Senda del sueño de la llama"] = {
415419,
},
["Invocar ácaro (TÍMIDO)"] = {
415432,
},
["Mancha de pescado"] = {
415433,
415434,
},
["Saeta infinita"] = {
415435,
},
["Arenas contaminadas"] = {
415436,
},
["Canalización arcana con portal"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
},
["Hojas astrales"] = {
415455,
415458,
415463,
415464,
},
["Llevando balas de cañón pesadas"] = {
415461,
},
["¡Retroceder!"] = {
415468,
},
["Bunny Visual + Area Trigger [DNT]"] = {
415476,
417152,
417972,
422633,
},
["Step 06 Mulch [DNT]"] = {
415477,
},
["Devorador de esencia"] = {
415479,
415673,
415676,
},
["Despawn De-Energize Objects [DNT]"] = {
415485,
},
["Desvanecimiento del portal de falla temporal"] = {
415490,
},
["Carga fúngica"] = {
415491,
415492,
415493,
415494,
415496,
},
["Hongo viscoso"] = {
415495,
},
["Vestimentas de ensalmadora de la falla"] = {
415497,
},
["Destruir bomba"] = {
415500,
415501,
415529,
},
["Medallas"] = {
415504,
415655,
419953,
466687,
},
["[DNT] Kill Credit: Nolaki Freed"] = {
415505,
},
["Salto fúngico"] = {
415508,
415509,
415510,
},
["Defendiendo el árbol"] = {
415512,
},
["[DNT] Tree Defender Aura"] = {
415514,
415542,
},
["Abrazo del Caminasueños"] = {
415516,
415649,
415651,
},
["Guía de Oleada onírica"] = {
415520,
415615,
415627,
415840,
415841,
420429,
420432,
420433,
420434,
420435,
420436,
420437,
420438,
420439,
420440,
},
["Mina de metralla"] = {
415521,
415522,
415523,
415524,
},
["Límite de oleadas"] = {
415526,
},
["[DNT] Tree Defender"] = {
415527,
},
["[DNT] EAB Spot Rewind"] = {
415528,
},
["[DNT] Tree Defender 2"] = {
415534,
},
["Hombre de mimbre de las sombras"] = {
415536,
415547,
},
["Tiempos de la carrera: Pista del Santuario Vital Rubí"] = {
415541,
},
["Vehículo para montar superflorecido"] = {
415546,
},
["Portal Visual [DNT]"] = {
415548,
},
["Bomba de cenizas"] = {
415555,
415556,
415557,
415559,
},
["Corazón de Lobo"] = {
415558,
},
["[DNT] Wickerman of Shadows Cosmetic"] = {
415563,
},
["Arrow Visual [DNT]"] = {
415565,
415572,
},
["Plateado"] = {
415566,
},
["Poción de sanación del caminasueños"] = {
415569,
415628,
},
["[DNT] Summon Guardian: Lysander Starshade"] = {
415573,
415583,
418649,
418650,
},
["[DNT] Summon Guardian: Arko'narin Starshade"] = {
415574,
415580,
},
["Hombre de mimbre de los delirios"] = {
415575,
415577,
},
["[DNT] Wickerman of Delusions Cosmetic"] = {
415578,
},
["[DNT] Skull of Guldan Aura"] = {
415579,
},
["En comunión con Stone"] = {
415582,
},
["Binding Visual [DNT]"] = {
415584,
415586,
},
["Vigilancia de la Celadora"] = {
415592,
415597,
},
["[DNT] Small Clue Line Ping"] = {
415595,
415910,
416309,
416460,
416661,
418376,
},
["Destino encapsulado"] = {
415603,
421662,
},
["[DNT] Medium Clue Line Ping"] = {
415608,
415917,
416310,
416470,
416662,
418375,
},
["Hombre de mimbre de las espinas"] = {
415611,
415612,
},
["Destino encapsulado superior"] = {
415613,
415621,
415622,
417275,
417276,
},
["[DNT] Wickerman of Thorns Cosmetic"] = {
415618,
},
["Activate Murloc Heroes [DNT]"] = {
415619,
},
["[DNT] Spellvis for Djaradin Spear"] = {
415620,
},
["Infartante"] = {
415623,
415624,
415636,
426420,
426447,
},
["Hombre de mimbre de las ascuas"] = {
415629,
415630,
},
["[DNT] Wicker man of Embers Cosmetic"] = {
415631,
},
["[DNT] Felemental Boss Aura"] = {
415634,
},
["Tiempos de la carrera: Eslalon de la Reserva Salvaje"] = {
415638,
},
["Tiempos de la carrera: Vuelo de Corriente de Brasas"] = {
415639,
},
["Tiempos de la carrera: Carrera fluvial de Copas de la Cumbre"] = {
415640,
},
["Tiempos de la carrera: Circuito de Uktulut"] = {
415641,
},
["Tiempos de la carrera: Rotonda Reposo Alado"] = {
415642,
},
["Tiempos de la carrera: Carrera aérea Rayogélido"] = {
415643,
},
["Tiempos de la carrera: Circuito de la Reserva salvaje"] = {
415644,
},
["Como estaba previsto"] = {
415646,
416874,
},
["Tiempos de la carrera: Circuito de la Arboleda Asoleada"] = {
415650,
},
["Tiempos de la carrera: Sobrevuelo pantanoso"] = {
415652,
},
["Tiempos de la carrera: Carrera fluvial del barranco"] = {
415653,
},
["Tiempos de la carrera: Ascenso de los Jardines Esmeralda"] = {
415654,
},
["Tiempos de la carrera: Carrera de Maruukai"] = {
415656,
},
["Tiempos de la carrera: Carrera de Espejo del Cielo"] = {
415657,
},
["Tiempos de la carrera: Ruta de los rápidos"] = {
415658,
},
["Tiempos de la carrera: Carrera corta de Trecho Azur"] = {
415659,
},
["Tiempos de la carrera: Eslalon de Trecho Azur"] = {
415660,
},
["Tiempos de la carrera: Ascenso de Vakthros"] = {
415661,
},
["Tiempos de la carrera: Tour de Iskaara"] = {
415662,
},
["Tiempos de la carrera: Carrera aérea de los Páramos Helados"] = {
415663,
},
["Tiempos de la carrera: Ruta del archivo"] = {
415664,
},
["Tiempos de la carrera: Vuelo del Bosque Fluente"] = {
415665,
},
["Tiempos de la carrera: Desafío de Fuerte Tyr"] = {
415666,
},
["Tiempos de la carrera: Pista del precipicio"] = {
415668,
},
["Tiempos de la carrera: Ascenso de la academia"] = {
415669,
},
["Tiempos de la carrera: Paseo por el parterre"] = {
415670,
},
["Tiempos de la carrera: Cruce de las cavernas"] = {
415671,
},
["Expositor de armas de la Horda de Sangre"] = {
415686,
415687,
415688,
},
["Expositor de armas de la Gran Alianza Gloriosa"] = {
415689,
415690,
415691,
},
["Cerdo de humo"] = {
415692,
},
["Arrastrando bomba gigante"] = {
415694,
415695,
},
["Movimiento de bomba"] = {
415696,
},
["Mina de sangre"] = {
415698,
415700,
415701,
415702,
},
["Escudo impenetrable de la Luz"] = {
415721,
415722,
},
["Salva de saeta infinita"] = {
415770,
},
["[DNT] Listener"] = {
415772,
},
["Detonación temporal"] = {
415773,
1240105,
},
["[DNT] Large Clue Line Ping"] = {
415779,
415977,
416311,
416471,
416663,
418374,
},
["Cadenas de prisionero de guerra"] = {
415784,
415785,
},
["Tiempos de la carrera: Circuito del Cráter Hendetormenta"] = {
415789,
},
["Tiempos de la carrera: Ascenso de Morqut"] = {
415790,
},
["Tiempos de la carrera: Expedición del Abismo Nidal"] = {
415791,
},
["Tiempos de la carrera: Ruta del Confín Sur"] = {
415792,
},
["Tiempos de la carrera: Circuito de Caldera"] = {
415793,
},
["Tiempos de la carrera: Ráfaga del Confín Prohibido"] = {
415794,
},
["Tiempos de la carrera: Circuito cristal"] = {
415795,
},
["Tiempos de la carrera: Excursión de Caldera"] = {
415796,
},
["Tiempos de la carrera: Despegue sulfúrico"] = {
415797,
},
["Tiempos de la carrera: Eslalon resplandeciente"] = {
415798,
},
["Tiempos de la carrera: Lomas de Loamm"] = {
415799,
},
["Tiempos de la carrera: Carrera corta sulfúrica"] = {
415800,
},
["[DNT] Arcane Familiar - Split Up"] = {
415802,
415807,
415809,
415855,
415856,
415857,
416472,
416473,
416474,
416664,
416665,
416667,
418382,
418391,
418392,
418686,
418687,
418688,
},
["Poción de sueños fulminantes"] = {
415810,
423414,
423416,
},
["Armadura ceremonial de Valhalas"] = {
415811,
},
["Camisote de disciplina"] = {
415814,
},
["Plano mortal"] = {
415821,
},
["Prendas del Vivificador"] = {
415823,
},
["Prendas decorosas"] = {
415824,
},
["Hechizo de aparición de capitán de la guardia"] = {
415825,
444462,
},
["Triangular"] = {
415826,
},
["Paso onírico"] = {
415827,
},
["[DNT] Horseman Aura A"] = {
415830,
},
["[DNT] Horseman Aura B"] = {
415831,
},
["[DNT] Horseman Aura C"] = {
415832,
},
["[DNT] Horseman Aura D"] = {
415833,
},
["[DNT] Horseman Aura E"] = {
415834,
},
["[DNT] Horseman Unique Auras"] = {
415844,
},
["Armagedón sagrado"] = {
415847,
},
["¡Aquí tienes, colega!"] = {
415849,
416105,
},
["Llamaveneno"] = {
415850,
},
["Durmiente"] = {
415854,
},
["Maldición de ascuas"] = {
415858,
415861,
415862,
415865,
415923,
415925,
415930,
415941,
415944,
415949,
415955,
415956,
415957,
415958,
415960,
415961,
415984,
415985,
415987,
415990,
416019,
416021,
416022,
416024,
416164,
416165,
416167,
416168,
416172,
416173,
416175,
416177,
416178,
416179,
416180,
416181,
},
["[DNT] Earth Site Marker Aura"] = {
415859,
},
["[DNT] Water Site Marker Aura"] = {
415860,
},
["Desincronizado"] = {
415863,
418619,
},
["Sombra de hombre de mimbre"] = {
415864,
},
["Tiempos de la carrera: Vuelo de Frondavil"] = {
415866,
},
["Tiempos de la carrera: Sendero Invernal"] = {
415867,
},
["Tiempos de la carrera: Espiral de Nordrassil"] = {
415868,
},
["Tiempos de la carrera: Prisa abrasadora de Hyjal"] = {
415869,
},
["Tiempos de la carrera: Vuelta en cohete"] = {
415870,
},
["Tiempos de la carrera: Ruta de Vallefresno"] = {
415871,
},
["Tiempos de la carrera: Recorrido por Durotar"] = {
415872,
},
["Tiempos de la carrera: Tejido de Tejetela"] = {
415873,
},
["Tiempos de la carrera: Deriva de Desolace"] = {
415874,
},
["Tiempos de la carrera: Zambullida de la Gran División"] = {
415875,
},
["Tiempos de la carrera: Rotonda Rajacieno"] = {
415876,
},
["Tiempos de la carrera: Hilo de las Mil Agujas"] = {
415877,
},
["Tiempos de la carrera: Paseo de la Ruinas de Feralas"] = {
415878,
},
["Tiempos de la carrera: Circuito de Ahn'Qiraj"] = {
415879,
},
["Tiempos de la carrera: Recorrido por Uldum"] = {
415880,
},
["Tiempos de la carrera: Circuito del Cráter de Un'Goro"] = {
415881,
},
["[DNT] Banshee Queen Aura"] = {
415882,
},
["Regalo del lobo de guerra blanco"] = {
415887,
},
["Remove 1 Out of Sync Stack [DNT]"] = {
415888,
},
["[DNT] Dragon Isles - Sound Enabler- WAR Machine"] = {
415889,
},
["Lanzador de bombas de altura"] = {
415893,
415894,
415951,
416725,
417214,
417215,
},
["Metralla de dispersión"] = {
415896,
416476,
416726,
417227,
},
["(DNT) Shadow Channelling"] = {
415897,
},
["Manivela"] = {
415902,
415903,
415904,
415905,
416564,
416730,
},
["[DNT]Whelp: Sleep Zzz (small)"] = {
415911,
},
["Invisibilidad en masa mejorada"] = {
415945,
},
["[DNT] Credit Event"] = {
415950,
},
["Time Slime Prime Combat Start Conversation [DNT]"] = {
415952,
},
["Barra de habilidad de aplicar engranajetornillómetro"] = {
415964,
},
["[PH] Cogs  Area Trigger"] = {
415965,
},
["Cancelar las burbujas de Valdrakken"] = {
415969,
},
["Advertencias de evocador"] = {
415970,
416016,
416025,
416026,
416107,
416110,
},
["[DNT] Spellvis for Tuskarr Scaling Knife"] = {
415979,
},
["[DNT] Spellvis for Kebab"] = {
415982,
},
["Ingresar en minicalabozo"] = {
415983,
},
["Té de flores de paz relajante"] = {
416001,
},
["[DNT] Kill Credit: Fel Portal Closed"] = {
416018,
},
["Enviar señales a Lysander"] = {
416036,
},
["Destrucción tenebrosa"] = {
416040,
416048,
416056,
424065,
424076,
426763,
426936,
429260,
},
["Devoción de ensueño"] = {
416047,
416120,
416122,
416123,
416127,
416132,
},
["Perforación atroz"] = {
416052,
426765,
},
["Preocupación de Lysander"] = {
416061,
416070,
},
["Charco de putrefacción"] = {
416067,
416071,
416072,
},
["Phase Blocker [DNT]"] = {
416078,
},
["BIG Bunny Visual + Area Trigger [DNT]"] = {
416088,
418597,
418677,
},
["Alimentar el fuego"] = {
416094,
},
["Sobrecarga de eones"] = {
416096,
},
["[DNT] On the Move"] = {
416097,
417853,
434979,
441721,
441774,
444457,
447896,
},
["[DNT] Cancel On the Move"] = {
416098,
417854,
},
["Cascada soñadora de Oleada onírica"] = {
416101,
416103,
},
["Regalo del grifo negro voraz"] = {
416104,
},
["Recuperación fúngica"] = {
416108,
},
["(DNT) Channel: Amber"] = {
416109,
},
["[DNT] Centaur Site Marker Aura"] = {
416119,
},
["Llamar portales del tiempo"] = {
416121,
416130,
},
["Event Push [DNT]"] = {
416126,
424112,
424118,
425744,
425776,
427232,
427903,
428899,
429041,
430911,
431155,
431237,
431369,
431930,
432848,
434667,
436959,
437170,
454639,
455204,
458394,
458451,
458837,
458862,
459354,
459701,
460481,
461469,
464214,
464436,
468155,
470144,
472274,
472586,
472857,
472967,
473404,
474403,
1214045,
1222198,
1222200,
1223045,
1223208,
1223737,
1223849,
1224820,
1224846,
1225289,
1225821,
1227970,
1230625,
1252011,
1256669,
1261450,
1264647,
1265401,
1265975,
1266771,
1266959,
1267224,
1269174,
1270950,
1286811,
},
["RTC 1st Pass [DNT]"] = {
416129,
},
["(DNT) Summon Klaxxi Warriors"] = {
416131,
},
["Arrancar hierba vil"] = {
416138,
},
["Aliento temporal"] = {
416139,
},
["Cosechador - Hablar"] = {
416140,
},
["Exposición a la Plaga"] = {
416142,
},
["Bandeja de fiesta portátil"] = {
416145,
416149,
},
["Red Eyes [DNT]"] = {
416146,
},
["[DNT] Bloodfeast Aura"] = {
416147,
},
["Invocar guardián infinito"] = {
416148,
416152,
420049,
420058,
},
["Rayo de tirar de los intestinos"] = {
416160,
},
["[DNT] Clue Spot, Jackpot"] = {
416161,
416163,
416169,
416176,
416193,
417001,
},
["(DNT) Amber Pool"] = {
416171,
},
["Radiancia de línea temporal"] = {
416182,
416184,
416185,
},
["Proeza maligna"] = {
416183,
},
["[DNT] Meat Missiles"] = {
416187,
},
["Deshabilitar botín"] = {
416190,
},
["Llevar trozo de abominación"] = {
416191,
},
["[DNT] Infinite Summoner Enter Combat Lockout"] = {
416195,
},
["[DNT] Encounter: In Lower Floor Area Trigger"] = {
416202,
},
["[DNT] Test Mounting in Combat"] = {
416203,
},
["[DNT]Cancel Red Whelp Intro Conversation"] = {
416204,
},
["Cronodesplazado"] = {
416205,
419648,
},
["Arrojar a la falla"] = {
416208,
},
["[DNT] Meat Rift Impact"] = {
416211,
},
["Cubierta de dibujos groseros"] = {
416214,
},
["Quedarse un tiempo"] = {
416217,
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
["[DNT] Send Event: Conversation in Shadow Hold's Lower Floor"] = {
416218,
},
["Piedra de alma de Lord Pesadilla"] = {
416219,
416229,
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["Medicina enana"] = {
416224,
419775,
421373,
449197,
458119,
460909,
1226262,
},
["[DNT] Bloody Rift Explosion"] = {
416226,
},
["Proyección temporal"] = {
416231,
},
["Tower - Major Find - Clear All + Despawn [DNT]"] = {
416235,
},
["Observa el transcurso de la historia"] = {
416240,
},
["[DNT]Cancel Bronze Whelp Intro Conversation"] = {
416243,
},
["Ping De-Energize Creature [DNT]"] = {
416248,
},
["De-Energize Stomp Aura [DNT]"] = {
416249,
},
["[DNT] Create Item: Waking Lotus"] = {
416253,
},
["[DNT] Dormant Temporal Rift"] = {
416260,
},
["Colapsando falla temporal"] = {
416261,
},
["Corrupción infinita"] = {
416263,
416264,
416265,
416266,
416290,
},
["Arrebato necrótico"] = {
416267,
417404,
},
["Armadura corroída"] = {
416268,
418345,
},
["RUA2"] = {
416269,
},
["Honor de los Renegados"] = {
416270,
},
["[DNT] RP Aura"] = {
416279,
435549,
},
["[DNT] Elemental Familiar - Split Up"] = {
416286,
416289,
416291,
},
["Cabeza en llamas maldita"] = {
416327,
416331,
416332,
416334,
416335,
},
["Grimorio del diablillo de fuego infernal"] = {
416330,
},
["Grimorio del diablillo vil tocado por el Vacío"] = {
416336,
},
["Grimorio del diablillo vil tramposo"] = {
416339,
},
["Impacto maléfico"] = {
416341,
},
["Grimorio del diablillo maligno"] = {
416344,
},
["Grimorio del diablillo de fuego oscuro"] = {
416352,
},
["[DNT] Book Storm"] = {
416353,
},
["Grimorio del diablillo de escarcha vil"] = {
416360,
},
["Acólito de llama de las sombras"] = {
416361,
},
["[DNT] Book Aura"] = {
416362,
},
["[DNT]Cancel Blue Whelp Intro Conversation"] = {
416363,
},
["Grimorio del diablillo de fuego aterrador"] = {
416364,
},
["[DNT]Cancel Green Whelp Intro Conversation"] = {
416365,
},
["Grimorio del diablillo abismado"] = {
416366,
},
["[DNT] Book Storm Area Trigger FX"] = {
416367,
},
["Grimorio del diablillo llamarada infernal"] = {
416368,
},
["Escarcha cegadora"] = {
416369,
},
["Martillo neumático excavador"] = {
416370,
},
["De-Energize Self [DNT]"] = {
416371,
},
["[DNT] Delusion Curse Visual"] = {
416479,
},
["Infierno desatado"] = {
416506,
},
["[DNT] Delusion Clone Mirror"] = {
416555,
},
["Cañón de riel"] = {
416556,
416728,
417243,
466574,
},
["[DNT] Area Trigger Ping"] = {
416559,
},
["Corazón onírico llameante"] = {
416560,
},
["Corazón onírico cinéreo"] = {
416561,
},
["Corazón onírico ardiente"] = {
416562,
},
["Corazón onírico atormentado"] = {
416563,
},
["Corazón onírico exuberante"] = {
416565,
},
["[DNT] Ride Book Vehicle"] = {
416566,
},
["Páginas destruidas"] = {
416592,
420230,
},
["Gambito de Xavius"] = {
416615,
},
["Invocar graznaterror"] = {
416616,
},
["[DNT] Nest Interact"] = {
416617,
},
["Flor de fatalidad"] = {
416621,
416699,
},
["[DNT] Despawn Bunny"] = {
416666,
},
["[DNT] Delusions AT Cosmetic Despawn"] = {
416670,
416674,
416677,
416680,
416698,
416700,
416702,
416703,
416704,
416705,
},
["[DNT] Book Destroyed"] = {
416673,
},
["Descubre a la princesa Vorquistrasza"] = {
416678,
},
["Hoja corta intrépida"] = {
416682,
},
["Hoja corta valerosa"] = {
416683,
},
["Nexo aterramagos"] = {
416684,
},
["Pistola de fuego ahumada"] = {
416685,
},
["Vigía de tormenta"] = {
416686,
},
["Guardián sagrado"] = {
416687,
},
["Rebanador de icor"] = {
416688,
},
["Cachiporrazo calapetra"] = {
416689,
},
["Guía de errante"] = {
416690,
},
["Purificador reformado"] = {
416691,
},
["Sombrero de cuero santificado"] = {
416692,
},
["Descubre a Annuna"] = {
416693,
},
["Descubre a Palibro"] = {
416695,
},
["Descubre a Somnius"] = {
416696,
},
["Objeto identificado"] = {
416697,
},
["Desactivar consola de la Legión"] = {
416701,
},
["[DNT] Test Required Mount Capability Flags"] = {
416707,
},
["[DNT] Ping: Start Ceremony"] = {
416711,
},
["[DNT] Play Scene: Facial Marking Runes"] = {
416712,
},
["Esencia necrótica"] = {
416713,
},
["Llama intensificadora"] = {
416714,
419800,
},
["Zona de explosión"] = {
416719,
451755,
},
["[DNT] Slain"] = {
416723,
},
["Arma de la Horda de Sangre"] = {
416731,
},
["Arma de la Gran Alianza Gloriosa"] = {
416732,
},
["[DNT] Facial Marking: Conversation Start"] = {
416733,
},
["[DNT] Facial Marking: Completed"] = {
416734,
},
["[DNT] Facial Marking: Cancel Scene"] = {
416735,
},
["Teletransporte: Ulderoth"] = {
416736,
},
["Teletransporte: Azfuror"] = {
416737,
},
["Teletransporte: Azq'Roth"] = {
416738,
},
["Teletransporte: Las Tierras de la Guerra"] = {
416739,
},
["Teletransporte: A.Z.E.R.O.T.H."] = {
416740,
},
["Desgarrar la carne"] = {
416743,
},
["Mandíbulas venenosas"] = {
416744,
},
["Veneno de Anub'ar"] = {
416745,
},
["Lanzamiento enredador"] = {
416750,
},
["Miasma de plaga"] = {
416751,
417220,
},
["[DNT] Test Sound Titan Nova Heavy"] = {
416755,
},
["[DNT] Test Sound Titan Channel Omni"] = {
416756,
442996,
},
["[DNT] Test Sound Titan Bolt"] = {
416757,
416758,
416759,
},
["[DNT] Ice Block Aura"] = {
416762,
},
["Travesura de Menethil"] = {
416766,
},
["Turbas congeladas"] = {
416773,
},
["[DNT] Ghostly Cosmetic"] = {
416779,
423645,
},
["[DNT] Kick Ice Block Extra Action Aura"] = {
416781,
},
["[DNT] Infinite Summoner - Cosmetic Channel - Out of Combat"] = {
416783,
},
["Patada de cristal pulsante"] = {
416784,
},
["[DNT] Trigger Spot"] = {
416786,
},
["Entrar en calor"] = {
416787,
},
["Colocar antorcha de cosecha"] = {
416791,
416794,
},
["Lanza recuperada"] = {
416795,
416823,
416824,
},
["Antorcha de cosecha de repuesto"] = {
416796,
},
["[DNT] Face Crystal"] = {
416797,
},
["[DNT] Ice Block Enters Portal"] = {
416801,
},
["[DNT] Fightin' Greens"] = {
416802,
419586,
421864,
},
["[DNT] Into the Portal"] = {
416808,
},
["Capón de pterrordáctilo"] = {
416810,
},
["Criatura del Sueño"] = {
416811,
420351,
424811,
429610,
434250,
},
["Exterminación infernal"] = {
416817,
},
["[DNT] Ice Block Eject All Passengers"] = {
416821,
},
["[DNT] Exit Ice Block"] = {
416822,
},
["Eclipse de la luna"] = {
416827,
416833,
416845,
416855,
},
["Enseña del caos - Copia"] = {
416829,
416830,
},
["Monstruosidad maleable"] = {
416831,
},
["[DNT] Ride Frost Giant"] = {
416832,
},
["[DNT] Despawn Ping"] = {
416835,
429035,
433965,
1232525,
},
["10.1 Loamm Niffen Alt Rep Buff Quick Change [DNT]"] = {
416836,
417362,
},
["Tiempos de la carrera: Gambito de Gilneas"] = {
416839,
},
["Tiempos de la carrera: Pista de Loch Modan"] = {
416840,
},
["Tiempos de la carrera: Eslalon Abrasador"] = {
416841,
},
["Tiempos de la carrera: Terror Crepuscular"] = {
416842,
},
["Tiempos de la carrera: Derby Vientomuerto"] = {
416843,
},
["Tiempos de la carrera: Destello del Bosque de Elwynn"] = {
416844,
},
["Tiempos de la carrera: Gala Gurubashi"] = {
416846,
},
["Tiempos de la carrera: Interceptor Forjaz"] = {
416847,
},
["Tiempos de la carrera: Saeta de las Tierras Devastadas"] = {
416848,
},
["Tiempos de la carrera: Caída de las Tierras de la Peste"] = {
416849,
},
["Tiempos de la carrera: Explosión de la Bahía del Botín"] = {
416850,
},
["Tiempos de la carrera: Vuelo Nocturno sobre el Diodo"] = {
416851,
},
["Tiempos de la carrera: Kolisión de la Krazzería"] = {
416852,
},
["Tiempos de la carrera: Carrera de Crestagrana"] = {
416853,
},
["[DNT] Frost Giant Dissolve"] = {
416854,
},
["Maldición de las sombras"] = {
416856,
416864,
416865,
416987,
416988,
417019,
417020,
417224,
417228,
417233,
},
["[DNT] Shadow Fire Cosmetic"] = {
416860,
},
["Señor del terror polimórfico"] = {
416862,
},
["Silla de ídolos: buscar objetivos"] = {
416866,
},
["Bendición de forjaluz"] = {
416871,
},
["Inspiración de Forjaluz"] = {
416872,
416873,
},
["Forjaluz"] = {
416876,
},
["Armonía del Sueño"] = {
416877,
422306,
422812,
426871,
426931,
426932,
426933,
427352,
},
["[PH] Interact with Idol Objective"] = {
416878,
},
["[DNT] Active Temporal Rift"] = {
416883,
},
["[DNT] Through the Rift"] = {
416884,
416885,
},
["[DNT] Open Rift"] = {
416886,
},
["Reparando portales del tiempo"] = {
416959,
},
["Val'kyr controlada"] = {
416961,
},
["Soltar val'kyr nonata"] = {
416985,
},
["Lanzamiento de val'kyr"] = {
416986,
},
["[DNT] Summon Unborn"] = {
416989,
420227,
},
["[DNT] Grasp of Shadow Cosmetic"] = {
416992,
},
["[DNT] Rift Impact"] = {
416995,
},
["[DNT] Test Force Equip"] = {
416997,
},
["Fyr'alath, la Desgarrasueños"] = {
417000,
420248,
},
["[DNT] Tracking Quest - Small"] = {
417005,
},
["[DNT] Tracking Quest - Medium"] = {
417006,
},
["[DNT] Tracking Quest - Large"] = {
417007,
},
["[DNT] On Death"] = {
417008,
},
["[DNT] Q03 - Medium Clue Line Ping"] = {
417009,
},
["[DNT] Q03 - Large Clue Line Ping"] = {
417010,
},
["Transmutar información"] = {
417012,
433811,
},
["10.1.5 Secrets - Idol - 00"] = {
417015,
},
["Bar Tab Covered [DNT]"] = {
417021,
},
["[DNT] Frozen Shackles"] = {
417022,
417031,
417032,
},
["Juego de ingredientes - Activo"] = {
417034,
},
["Juego de ingredientes activo - Cancelar"] = {
417036,
},
["Invocar asignador de misiones de ingredientes"] = {
417037,
417070,
420743,
420745,
433985,
433986,
444245,
444246,
469016,
1230669,
1230670,
1246613,
1246615,
1287491,
1287492,
},
["[DNT] Bolvar Exit Vehicle"] = {
417038,
},
["Bendición de Freya"] = {
417041,
},
["[DNT] Sentinel React"] = {
417047,
},
["Escamapétrea profética"] = {
417049,
417050,
417069,
417139,
417290,
417356,
},
["Un hombre en compañía de su caballo"] = {
417055,
},
["Reloj de arena infundido"] = {
417124,
417140,
417144,
417153,
417154,
417156,
},
["Vestimentas de lunadón"] = {
417130,
},
["Ira de Fyr'alath"] = {
417131,
417132,
417134,
417138,
420564,
424094,
},
["Recoger reloj de arena"] = {
417133,
},
["Colocar reloj de arena"] = {
417137,
},
["Agregar ingrediente D"] = {
417143,
},
["Soplar para secar"] = {
417150,
417151,
},
["Arena del reloj de arena infundido"] = {
417160,
},
["Agregar ingrediente C"] = {
417163,
},
["Agregar ingrediente B"] = {
417167,
},
["Agregar ingrediente A"] = {
417168,
},
["Rastreador de progreso"] = {
417172,
1257904,
},
["Tiered Medallion Setting - Upgrade (DNT)"] = {
417175,
417176,
417177,
417178,
417179,
},
["Más brisa"] = {
417180,
417181,
},
["Finalizado"] = {
417182,
},
["Eliminar una acumulación"] = {
417183,
1257919,
},
["Trigger Stalker D"] = {
417186,
},
["Ingredient A,B,C,D Visuals"] = {
417187,
1287750,
},
["Trigger Stalker C"] = {
417188,
},
["Trigger Stalker B"] = {
417189,
},
["Trigger Stalker A"] = {
417190,
},
["Sacerdote inicial"] = {
417191,
},
["Detener la brisa"] = {
417193,
417194,
},
["Rewind Viewed [DNT]"] = {
417195,
},
["Minor Finds - Clear All Auras [DNT]"] = {
417197,
},
["Blistering Shalewing: Target Selector [DNT]"] = {
417200,
},
["Caja de la realidad alterada"] = {
417205,
},
["Caja de la realidad volátil"] = {
417207,
},
["Caja de la realidad derrumbada"] = {
417208,
},
["[DNT] Banshee Aura"] = {
417209,
},
["[DNT] Summon Vereesa"] = {
417216,
},
["[DNT] Vereesa Spawn"] = {
417217,
},
["(DNT) Void Prison Breaking"] = {
417219,
},
["Muertes enemigas con aparición en base"] = {
417221,
},
["Despawn and Scene Cleanup [DNT]"] = {
417222,
},
["[DNT] Shadows Curse Visual"] = {
417232,
},
["Observar el desarrollo de los eventos"] = {
417235,
},
["Pez de Gill'dan"] = {
417237,
417241,
417242,
},
["Spawn Scourge Item [DNT]"] = {
417238,
417239,
},
["Crea un glifo de piedra de alma de Lord Pesadilla"] = {
417240,
},
["Killed Death Knight You [DNT]"] = {
417244,
},
["Uñagrieta ancestral"] = {
417245,
},
["Asar y relajar"] = {
417246,
},
["Un trato sospechoso"] = {
417250,
},
["Invocar fruta"] = {
417253,
417287,
417289,
417291,
422215,
422216,
},
["Baba perdida"] = {
417254,
417255,
417256,
417257,
417258,
417259,
},
["Reunidos"] = {
417260,
},
["[DNT] Clearing the Skies Credit"] = {
417261,
},
["Reúnete con Eternus"] = {
417268,
},
["[DNT] Dowsing - Academy Tutorial"] = {
417270,
},
["[DNT] Spellvis for Nirobin's Specs"] = {
417271,
},
["Pergamino de forma líquida"] = {
417273,
417277,
},
["Filacteria del zelote"] = {
417274,
},
["[DNT] Travard flies to Brackenhide"] = {
417279,
},
["[DNT] Sky Time"] = {
417281,
},
["[DNT] Lich Aura"] = {
417284,
},
["[DNT] Marithos Chains"] = {
417286,
},
["Remolino acuoso"] = {
417292,
},
["[DNT] Kill Credit: Travard Eternus Chromie"] = {
417295,
},
["Observar la historia... de nuevo"] = {
417296,
},
["[DNT] Flower Wave"] = {
417298,
417588,
},
["Impacto acuoso"] = {
417301,
},
["Llama a Val'kyr"] = {
417303,
417329,
417333,
},
["[DNT] Dowsing - Tutorial - Zenata Specs Scene"] = {
417306,
},
["Pausando el tiempo"] = {
417309,
419298,
},
["Remolino húmedo"] = {
417313,
417314,
},
["[DNT] Revive Ping"] = {
417317,
},
["Academy Tutorial Scene Complete [DNT]"] = {
417318,
},
["Gloria a la Alianza"] = {
417320,
417321,
417322,
417337,
418137,
418152,
},
["[DNT] Destroy Channel"] = {
417323,
},
["[DNT] Emberbloom Cosmetic Aura"] = {
417324,
417341,
},
["[DNT] Carrying Marithos"] = {
417328,
},
["Limpiar cubo de agua."] = {
417331,
},
["[DNT] Damage Phylactery"] = {
417334,
},
["[DNT] Phylactery Destroyed"] = {
417340,
},
["Temblor de tierra 2"] = {
417344,
},
["Waking Dream Visual"] = {
417351,
},
["Aro de tiempo"] = {
417352,
418102,
418103,
418148,
},
["Espíritu aislado"] = {
417353,
417354,
417357,
417359,
417361,
417371,
417600,
417616,
417628,
},
["Incomparable"] = {
417360,
},
["Escape de espíritu aislado"] = {
417364,
417366,
},
["Cliffside - Major Find - Clear All + Despawn [DNT]"] = {
417369,
},
["Chamán inicial"] = {
417374,
},
["[DNT] Air Site Marker Aura"] = {
417375,
},
["[DNT] Niffen Site Marker Aura"] = {
417376,
},
["[DNT] Dragonkin Site Marker Aura"] = {
417377,
},
["[DNT] Despawn EVERYTHING ping"] = {
417379,
434898,
434912,
},
["Text Prompt"] = {
417380,
},
["Druida inicial"] = {
417382,
},
["Paladín inicial"] = {
417383,
},
["Lanzamiento sombrío"] = {
417386,
417496,
},
["Comisión de El Alba Argenta potenciada"] = {
417391,
},
["Andanada aérea"] = {
417393,
417394,
417395,
417396,
},
["[DNT] Cancel Scene"] = {
417398,
422946,
},
["Cosmetic - Sleep Zzz Breakable (Dead Anim)"] = {
417399,
},
["Aura de activación de rabieta de tempestad"] = {
417405,
},
["Veneno de sangre"] = {
417406,
417409,
1284208,
1284210,
1284470,
1290178,
},
["Giving Farewell [DNT]"] = {
417408,
},
["Cicatriz temporal"] = {
417412,
417413,
417414,
},
["Espantamúrlocs"] = {
417417,
417418,
},
["Charco de baba de Azmerloth"] = {
417420,
417421,
},
["[DNT] Dream Teleport"] = {
417422,
421619,
},
["Fuente evolutiva"] = {
417423,
},
["[DNT] Peace Phase"] = {
417424,
421497,
},
["Forja de purificación"] = {
417426,
417427,
},
["Mordedura de Fyr'alath"] = {
417431,
417445,
417446,
421506,
},
["Arrancar gran hierba vil"] = {
417435,
},
["Sorpresa espinosa"] = {
417436,
417889,
417896,
417897,
417898,
417900,
417901,
417905,
417907,
417908,
417910,
417922,
},
["Storm Snatch Target Aura Cancel [DNT]"] = {
417442,
},
["Reloj de arena acelerado"] = {
417449,
417452,
417456,
417458,
},
["Desgarro del Sueño"] = {
417455,
419161,
419217,
420644,
425481,
428956,
428957,
428958,
429002,
},
["Wrathion Invites to Valdrakken [DNT]"] = {
417459,
},
["Astutín"] = {
417464,
},
["Indicator [DNT]"] = {
417465,
},
["Indicator Visible [DNT]"] = {
417466,
},
["Enardecimiento"] = {
417467,
},
["Apoyo de Loszkeleth"] = {
417469,
},
["Barrera de desplazamiento"] = {
417474,
417475,
},
["Desplazar cronosecuencia"] = {
417481,
},
["Poderío gélido"] = {
417487,
417488,
},
["Bendición del invierno"] = {
417489,
},
["Explosión entumecedora"] = {
417490,
},
["Criopatía"] = {
417491,
417492,
},
["Mordedura más fría"] = {
417493,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
},
["Mancha de fango"] = {
417497,
},
["Fango encendido"] = {
417498,
},
["Examinar tierra"] = {
417504,
417506,
422714,
422716,
422725,
422727,
422728,
422729,
422730,
422731,
422754,
422755,
422756,
422757,
422758,
422760,
422762,
422763,
422764,
422765,
422766,
422767,
422768,
422769,
422770,
422771,
422772,
422773,
422774,
422775,
422777,
422780,
422781,
423157,
423158,
423982,
423983,
424287,
424288,
},
["Al polvo"] = {
417507,
1271098,
},
["Semilla onírica gigante"] = {
417508,
417526,
417550,
417867,
425848,
},
["Skardyn"] = {
417509,
},
["Ritual del manáfago faucevacío"] = {
417510,
},
["To Dust (DNT)"] = {
417515,
},
["Checkpoint 5 Signpost [DNT]"] = {
417519,
},
["Visiones de N'Zoth"] = {
417520,
},
["Dragonskull Island - Abereth Betrayal Scene [DNT]"] = {
417523,
},
["Abereth Betrayal Scene Complete [DNT]"] = {
417525,
},
["Clone Check [DNT]"] = {
417528,
419542,
444038,
444041,
1216724,
1216726,
},
["Grimorio de manáfago xorothiano"] = {
417529,
},
["Trigger 1 [DNT]"] = {
417530,
419547,
},
["Trigger 2 [DNT]"] = {
417531,
419548,
},
["Retreat (Visual Only)"] = {
417533,
},
["Estratagema de ladrón temporal"] = {
417534,
417545,
},
["¡Araña aplastada!"] = {
417535,
417536,
},
["Araña aplastada: Cancelar"] = {
417538,
},
["[DNT] Ground Check"] = {
417541,
},
["(DNT) Aqir Egg Breaking"] = {
417542,
},
["Grimorio de manáfago antoriano"] = {
417546,
},
["Grimorio de fauces viles voraces"] = {
417547,
},
["Protodraco de los Jinetes de Azeroth"] = {
417548,
},
["[DNT] Flame Beam"] = {
417551,
421127,
},
["Velocidraco de los Jinetes de Azeroth"] = {
417552,
},
["Draco salvaje de los Jinetes de Azeroth"] = {
417554,
},
["Dracorreptante de los Jinetes de Azeroth"] = {
417556,
},
["Kill Credit: Solve the Mystery"] = {
417558,
418438,
},
["Fire on Eye of Ysera [DNT]"] = {
417559,
},
["Seleccionar montura"] = {
417560,
417563,
417564,
417565,
417566,
431051,
431052,
},
["Eligibility Check [DNT]"] = {
417562,
},
["Pies gélidos"] = {
417568,
},
["Gurrbllluurrbbblluurrr vil"] = {
417570,
417573,
417574,
},
["El dragauro verde canaliza un ataque de fuego"] = {
417572,
},
["Credit Aura [DNT]"] = {
417576,
},
["Kill Credit: Larodar (Aura) [DNT]"] = {
417580,
},
["Presencia en combustión"] = {
417583,
417585,
1283546,
1283547,
},
["10.1.5 Secrets - Day 1 - Tutorial - Create Mystery Box"] = {
417584,
},
["Resbalar, salpicar y cortar"] = {
417586,
},
["Estandarte de Abrasar de los Aspectos"] = {
417591,
},
["Reloj de arena de un minuto"] = {
417592,
417618,
},
["Velo cronodesplazado"] = {
417593,
419566,
},
["Agarre dracónido"] = {
417594,
417597,
},
["Explosión enloquecedora"] = {
417598,
417626,
},
["Dreamseed Sapling - Unused"] = {
417599,
417601,
},
["Tap List - Reward World Text [DNT]"] = {
417603,
428149,
428201,
429764,
},
["Primalista tambaleante..."] = {
417607,
},
["Devolución del cáliz"] = {
417608,
},
["Apariencia apícola"] = {
417609,
},
["[DNT] FX Test Spell"] = {
417613,
},
["Drenar Blurrgggllbbluub"] = {
417619,
},
["Crecimiento invasivo"] = {
417622,
},
["Envuelto en sombras."] = {
417623,
417651,
},
["Cazar a la Alianza"] = {
417635,
},
["Cazar a la Horda"] = {
417636,
},
["Celada cuántica"] = {
417639,
},
["Semilla onírica pequeña"] = {
417642,
417643,
417644,
417886,
425872,
},
["Semilla onírica rebosante"] = {
417645,
417646,
417647,
417885,
425871,
},
["Fuerza de la naturaleza ardiente"] = {
417652,
417653,
417654,
422611,
426522,
},
["Time Rift Boss Visual"] = {
417655,
417657,
417658,
417659,
417661,
417669,
},
["Cosmetic - Dream Disperse [DNT]"] = {
417656,
},
["Antárbol ígneo"] = {
417666,
},
["Antárbol calcinado"] = {
417667,
1288354,
},
["Antárbol renovado"] = {
417668,
},
["Tentáculo gigante"] = {
417671,
417673,
417674,
},
["Menú épico A"] = {
417672,
},
["Deslumbrillante"] = {
417675,
},
["Modo F.I.E.S.T.A."] = {
417677,
},
["Descombobulador orgánico"] = {
417678,
},
["[DNT] Send Start Event"] = {
417679,
1263630,
},
["[DNT] Transform Cards"] = {
417681,
},
["Ingreso a Aberrus"] = {
417682,
},
["Propagador de dolor electroacelerado"] = {
417689,
},
["[DNT] Hearthstone Card Pile"] = {
417690,
},
["Salida de Aberrus"] = {
417693,
},
["Oman teletransporta invocaciones"] = {
417695,
417696,
},
["Jardín de corrupción"] = {
417697,
417698,
417704,
417717,
418251,
418252,
418253,
418254,
},
["No estás reparado"] = {
417701,
417721,
},
["Nido de truenoespín"] = {
417705,
},
["[DNT]DOES NOT WORK Closing Portal"] = {
417707,
},
["Grant Kill Credit"] = {
417708,
},
["Una transacción considerada y sustanciosa"] = {
417709,
},
["Canalizar poder"] = {
417711,
429116,
},
["Luz que nace, noche que cae"] = {
417712,
},
["Luz que nace, noche que cae - Día"] = {
417714,
},
["Luz que nace, noche que cae - Noche"] = {
417715,
},
["¡Plaf!"] = {
417718,
},
["Mount, Flying - Proto-Dragon, fire [DNT]"] = {
417720,
},
["Lentes oculares de cristal"] = {
417722,
},
["Barra de tecnoráculos"] = {
417728,
},
["Ajustando automáticamente..."] = {
417729,
},
["Arma ámbar 2000, sin patentar"] = {
417732,
},
["Aportar semilla onírica gigante"] = {
417734,
},
["Enrejado micelial"] = {
417735,
},
["Cuídate las rodillas"] = {
417738,
},
["Cuenta saldada"] = {
417739,
},
["Aportar gotas de rocío esmeralda"] = {
417746,
422824,
},
["Retribución de Forjaluz"] = {
417747,
},
["Viento de barrido"] = {
417748,
},
["Híper gigaelectrocutón"] = {
417752,
417754,
417757,
},
["Pellejo A"] = {
417756,
},
["Mortificarneador 3000"] = {
417763,
417765,
417767,
417770,
},
["Mordida aterradora empoderada"] = {
417764,
},
["[DNT]Vapor Lord Power Bar Color"] = {
417766,
},
["Quitar gafas"] = {
417768,
417844,
},
["[DNT]Dreadstalker Power Bar"] = {
417769,
},
["Florecimiento ígneo"] = {
417772,
423294,
426524,
427506,
427507,
},
["Invocar guardia vil potenciado"] = {
417774,
},
["Uniendo las piezas"] = {
417775,
},
["Ahorro de tiempo"] = {
417776,
417842,
418093,
418176,
419928,
420114,
},
["Base de cables"] = {
417779,
},
["Rayo explosivo"] = {
417780,
},
["Imán muy grande"] = {
417781,
417813,
},
["Aporrear define miedo"] = {
417782,
},
["[DNT]Druid Portal Kill Credit"] = {
417783,
},
["IR A Dolor"] = {
417784,
},
["Marcar suelo: Normal"] = {
417787,
},
["Marcar suelo: Destacado"] = {
417788,
},
["Agonía segadora"] = {
417791,
417794,
417797,
417798,
},
["Oscuridad..."] = {
417796,
},
["Debajo del 20% de salud"] = {
417801,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Espíritu de cooperación"] = {
417805,
},
["Descarga bifurcada"] = {
417808,
},
["Desfasaje onírico"] = {
417809,
},
["Pellejo B"] = {
417810,
},
["Pellejo C"] = {
417811,
},
["Tramposo temporal"] = {
417814,
},
["Amistad anunciada"] = {
417815,
},
["Item Push - Sundered Shackles Key [DNT]"] = {
417817,
},
["Cancelar pellejo A"] = {
417818,
},
["Cancelar pellejo B"] = {
417819,
},
["Cancelar pellejo C"] = {
417820,
},
["Pellejo D"] = {
417821,
},
["Pellejo E"] = {
417822,
},
["Pellejo F"] = {
417823,
},
["Pellejo G"] = {
417824,
},
["Pellejo H"] = {
417825,
},
["Pellejo I"] = {
417826,
},
["Pellejo J"] = {
417827,
},
["Cancelar pellejo D"] = {
417828,
},
["Cancelar pellejo E"] = {
417829,
},
["Cancelar pellejo F"] = {
417830,
},
["Cancelar pellejo G"] = {
417831,
},
["Cancelar pellejo H"] = {
417832,
},
["Cancelar pellejo I"] = {
417833,
},
["Retroceso interrumpido"] = {
417834,
},
["Cancelar pellejo J"] = {
417835,
},
["El séquito de Wrathion"] = {
417837,
417841,
},
["Ancla de cables"] = {
417839,
},
["Exceso de polen"] = {
417846,
},
["Transferir polen"] = {
417847,
},
["Vuelo del abejorro"] = {
417848,
},
["Atónito"] = {
417855,
},
["Aiding the Accord - Time Rifts - Quest Complete [DNT]"] = {
417862,
},
["Cofre activo"] = {
417863,
},
["(DNT) Darkness"] = {
417864,
},
["Cueroespina"] = {
417868,
},
["Sobrecrecimiento espontáneo"] = {
417872,
417873,
417881,
},
["Limpieza A"] = {
417874,
432370,
},
["Time Bubble Visual [DNT]"] = {
417878,
},
["Diablillos malignos"] = {
417884,
},
["Jinete de la tormenta algariano"] = {
417888,
},
["Descenso veloz"] = {
417892,
},
["Reloj de arena de dos minutos"] = {
417902,
},
["Reloj de arena de cinco minutos"] = {
417903,
},
["Bendición de la Guardia de Tyr"] = {
417904,
},
["Reloj de arena de diez minutos"] = {
417906,
},
["Reloj de arena de treinta minutos"] = {
417909,
},
["Reloj de arena de sesenta minutos"] = {
417912,
},
["[DNT] Fel Corruption Title"] = {
417913,
},
["[DNT] Faction Traitor Title"] = {
417914,
},
["(DNT) Activate Beacon"] = {
417916,
},
["(DNT) Beacon Light, Dispell Darkness"] = {
417918,
},
["Semilla onírica activa"] = {
417921,
},
["(DNT) Light"] = {
417923,
},
["Golpe imbuido de orden"] = {
417926,
417932,
417933,
417936,
},
["Limpieza B"] = {
417935,
432371,
},
["Óbito carmesí"] = {
417937,
},
["Furia de valor"] = {
417938,
418568,
418569,
418570,
418571,
418572,
},
["Piedra de tyr resonante"] = {
417939,
417957,
417959,
417960,
417961,
417967,
418080,
418115,
418127,
418268,
418291,
},
["Carga de gladiador"] = {
417940,
417941,
},
["Gerithus channel on fire attack [DNT]"] = {
417942,
},
["[DNT] Change Bear Name"] = {
417943,
},
["Cerca de una flor"] = {
417946,
},
["Limpieza C"] = {
417947,
432372,
},
["10.0.7 - promo - WAR Machine - TOY - Dissolve In"] = {
417951,
},
["Llamas calcinantes"] = {
417953,
},
["Purgar invasores"] = {
417955,
418010,
},
["Green dragon channel, flight fly [DNT]"] = {
417956,
},
["Infundido con lava"] = {
417958,
},
["Sobrehombros cuánticos"] = {
417963,
},
["Guantes cuánticos"] = {
417964,
},
["Pechera cuántica"] = {
417965,
},
["Piernas cuánticas"] = {
417966,
},
["Espada cuántica"] = {
417968,
1286293,
},
["Maza cuántica"] = {
417969,
1286292,
},
["Hacha cuántica"] = {
417973,
1286291,
},
["Espada magna cuántica"] = {
417974,
1286290,
},
["Gran hacha cuántica"] = {
417975,
1286289,
},
["Gran martillo cuántico"] = {
417976,
1286288,
},
["Bastón cuántico"] = {
417978,
1286287,
},
["Arma de asta cuántica"] = {
417979,
1286277,
},
["Detener el calor"] = {
417980,
417981,
422656,
422659,
},
["Arco cuántico"] = {
417982,
1286286,
},
["Ballesta cuántica"] = {
417983,
1286285,
},
["Arma de fuego cuántica"] = {
417984,
1286284,
},
["Cuchillo cuántico"] = {
417985,
1286283,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
},
["Nudillos cuánticos"] = {
417987,
1286282,
},
["Gujas de guerra cuánticas"] = {
417988,
1286281,
},
["Varita cuántica"] = {
417989,
1286280,
},
["Enfoque cuántico"] = {
417990,
1286279,
},
["Escudo cuántico"] = {
417991,
1286278,
},
["Calor suave"] = {
417992,
417993,
},
["Tutorial - Clear All + Despawn [DNT]"] = {
417995,
},
["[DNT] Fire Site Marker Aura"] = {
417998,
},
["[DNT] Tutorial Site Marker Aura"] = {
417999,
437993,
},
["Amplificar vida"] = {
418011,
418012,
},
["Adquisiciones de valoración"] = {
418013,
},
["De regreso"] = {
418014,
},
["Cenizas crepusculares"] = {
418016,
},
["Comida de picnic"] = {
418023,
},
["Corrupción de la Crematoria"] = {
418024,
},
["Sello del corrupto"] = {
418025,
},
["Cría de espinocuerno"] = {
418029,
418955,
},
["Llamado del centinela"] = {
418031,
},
["Abraza la oscuridad"] = {
418033,
},
["Kill Credit: Grapple Used [DNT]"] = {
418035,
},
["Gill'dan"] = {
418036,
418939,
},
["Cáspita"] = {
418038,
418931,
},
["Escombroso"] = {
418039,
418950,
},
["Invocar árbol"] = {
418040,
418044,
418048,
424045,
},
["Robot asesino 9000"] = {
418041,
418905,
},
["Menú raro A"] = {
418042,
},
["Menú común A"] = {
418043,
},
["Cría de guerra de obsidiana"] = {
418045,
},
["¡POR LA HORDA!"] = {
418046,
},
["¡POR LA ALIANZA!"] = {
418047,
},
["N'Rubí"] = {
418050,
418904,
},
["Atractor común"] = {
418052,
},
["Atractor épico"] = {
418053,
},
["Atractor raro"] = {
418055,
},
["Menú raro B"] = {
418064,
},
["Menú épico B"] = {
418066,
},
["Menú común B"] = {
418067,
},
["Menú raro C"] = {
418068,
},
["Calco"] = {
418069,
},
["Menú épico C"] = {
418070,
},
["Sentidos de batalla"] = {
418071,
419609,
419611,
419616,
},
["Menú común C"] = {
418072,
},
["Espejo del futuro fracturado"] = {
418076,
418527,
418773,
418774,
418775,
418776,
},
["Placeholder: Damage Debuff [DNT]"] = {
418077,
},
["Pattie"] = {
418078,
},
["Tobias"] = {
418079,
},
["Portales del tiempo retorcidos"] = {
418083,
418092,
},
["Bala de cañón kultirano"] = {
418088,
},
["10.1.7 Prologue / 10.2.0 Intro Quest Launch"] = {
418090,
},
["Arrojar sueños"] = {
418096,
},
["Fuerza atrapasueños"] = {
418097,
},
["Ensueño de luz"] = {
418098,
},
["Licuado."] = {
418099,
},
["Recolector de sueños"] = {
418100,
},
["Maná potente"] = {
418101,
},
["Contribución"] = {
418104,
418175,
418214,
418215,
418300,
},
["Nathanos Portal [DNT]"] = {
418106,
},
["Selección de daño de tanque"] = {
418116,
},
["Empujar monedas"] = {
418117,
418118,
},
["Current Target - Reward World Text [DNT]"] = {
418130,
},
["Selección importante"] = {
418141,
},
["El poder debería ser mío"] = {
418145,
},
["Self - Reward World Text [DNT]"] = {
418146,
429425,
429840,
430259,
430268,
1235310,
1235474,
1240299,
1240515,
},
["Max A FX Test Priest less lesser shadowform"] = {
418150,
},
["Abalanzamiento cauterizante"] = {
418153,
418155,
},
["Tormenta de sierras"] = {
418159,
418160,
418162,
418171,
},
["Ventisca ferviente"] = {
418161,
418163,
},
["Minor Find Tutorial Energize Area Trigger [DNT]"] = {
418165,
},
["Marea de oleada vital"] = {
418166,
},
["Oleada vital"] = {
418167,
418247,
},
["Minor Find Tutorial De-Energize Area Triggers [DNT]"] = {
418168,
},
["[DNT] Area Trigger: In Traitor's Rest"] = {
418170,
434914,
},
["Tutorial - Used Energize Ability [DNT]"] = {
418172,
},
["Tutorial - Used De-Energize Ability [DNT]"] = {
418173,
},
["[DNT] AA Collection - Surveying Relic 01; Riverbed"] = {
418174,
},
["[DNT] AA Collection - Dowsing Relic 01; Observatory"] = {
418177,
},
["Miedo del fanático"] = {
418178,
},
["Placa del Vengador de la Luz"] = {
418179,
},
["Armamentos del Vengador de la Luz"] = {
418181,
},
["Secretos del Culto sin nombre"] = {
418182,
},
["Hojas de ónice de sangre"] = {
418183,
},
["Torch Area Trigger"] = {
418186,
423240,
423241,
423242,
423243,
423244,
423245,
423254,
423255,
423272,
423421,
423443,
423449,
423453,
423966,
1215465,
},
["Vileza frígida"] = {
418188,
},
["Purga vil"] = {
418192,
418193,
418194,
419244,
423012,
},
["[DNT] Kill Credit: Apply Heat"] = {
418196,
},
["[DNT] Kill Credit: Stop Heat"] = {
418197,
},
["Minor Find Tutorial Excavating Only Area Trigger [DNT]"] = {
418198,
},
["Quemadura infinita"] = {
418200,
},
["Burbuja de lluvia"] = {
418201,
},
["Cayendo al Sueño"] = {
418203,
},
["Cronodesplazamiento"] = {
418204,
},
["Summon Dream Creature 1 [DNT]"] = {
418205,
},
["Force Cast Summon [DNT]"] = {
418206,
429850,
429851,
},
["Summon Dream Creature 2 [DNT]"] = {
418207,
},
["Catcher 2 [DNT]"] = {
418219,
418221,
447434,
},
["Destrozar almas"] = {
418222,
418231,
},
["[DNT] Green Channel"] = {
418223,
},
["Combat Ready [DNT]"] = {
418224,
},
["Corte de la Plaga"] = {
418225,
},
["Corte infeccioso"] = {
418226,
},
["Protección del hombre de mimbre"] = {
418228,
418230,
},
["Enjambre amargo"] = {
418233,
418234,
},
["[DNT] Controller: Area Trigger 01"] = {
418239,
},
["[DNT] Controller: Area Trigger 02"] = {
418242,
},
["[DNT] Controller: Ping from Area Trigger 01"] = {
418248,
},
["Rain Bubble Jump [DNT]"] = {
418255,
},
["We're Walking! [DNT]"] = {
418260,
418349,
},
["Esperando a Arbolón"] = {
418270,
},
["Púa cosechadora"] = {
418271,
418330,
418414,
418415,
419769,
419809,
419811,
419812,
},
["Superflorecimiento"] = {
418272,
430459,
},
["Override Aura DNT"] = {
418273,
466756,
467107,
467116,
},
["Marcado para tormento"] = {
418274,
418290,
422334,
422776,
422783,
422784,
422786,
422793,
422794,
422795,
422803,
422954,
422961,
424136,
425669,
425705,
425708,
426088,
426104,
426107,
430672,
430673,
430674,
},
["Destrozar bloqueo temporal"] = {
418276,
},
["Kill Credit: Time Lock DNT"] = {
418279,
},
["Golpe del señor supremo"] = {
418280,
},
["[DNT] Create Skip"] = {
418281,
},
["[DNT] Campaign Skip Check"] = {
418282,
},
["Vermis arbóreo auspicioso"] = {
418286,
},
["Dowsing - Igira's Watch - Trader Scene [DNT]"] = {
418293,
},
["Step 03 Focus [DNT]"] = {
418299,
},
["Summon Geology Textbook [DNT]"] = {
418301,
},
["Maintain Summoned Geology Textbook [DNT]"] = {
418303,
},
["Igira's Watch Scene Complete [DNT]"] = {
418305,
},
["Recordando a Garrosh Grito Infernal"] = {
418306,
},
["¡Orden lista!"] = {
418317,
1219198,
},
["La oscuridad y cómo lanzarla"] = {
418319,
},
["Cronosalva"] = {
418328,
418331,
418338,
},
["Triunfo de Gjalerbron"] = {
418329,
},
["Reposición de existencias"] = {
418332,
},
["Poder del Rey"] = {
418333,
},
["Ruina de Ymiron"] = {
418335,
},
["Polvo soñador"] = {
418336,
425311,
},
["Martillo cronoforjado"] = {
418340,
},
["Menú épico D"] = {
418341,
},
["Cancel: Dream [DNT]"] = {
418342,
},
["[DNT] Fade Back"] = {
418343,
},
["[DNT] Transition to Party"] = {
418344,
},
["Oleada onírica"] = {
418351,
433831,
},
["Menú épico E"] = {
418352,
},
["Menú raro D"] = {
418353,
},
["Menú raro E"] = {
418354,
},
["Menú común D"] = {
418355,
},
["Menú común E"] = {
418356,
},
["Cerebrito"] = {
418357,
418416,
},
["Aprovechar la ventaja"] = {
418359,
418360,
418361,
},
["Flor mágica"] = {
418397,
422945,
},
["Rain Bubble Spawn [DNT]"] = {
418398,
},
["Invocando la lluvia"] = {
418399,
422616,
},
["Summon Rain [DNT]"] = {
418400,
},
["Limpieza D"] = {
418401,
432373,
},
["Bendición de las Tierras de Fuego"] = {
418402,
418403,
423050,
423052,
},
["Cancel: Rain [DNT]"] = {
418404,
},
["Salpicadura de burbujas"] = {
418405,
419086,
419130,
},
["[DNT] Override Bubble Button"] = {
418407,
},
["[DNT] Final conversation complete"] = {
418409,
418994,
},
["Conducto glauco"] = {
418410,
418523,
418562,
418579,
},
["When Revenge Burns Green - Blocker Aura [DNT]"] = {
418413,
},
["Seleccionar luz"] = {
418419,
},
["[DNT]Calamitous Strike"] = {
418421,
},
["Da una nota"] = {
418422,
419099,
},
["Invocar diablillo potenciado"] = {
418425,
},
["Invocar manáfago potenciado"] = {
418426,
},
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["Limpieza E"] = {
418432,
432374,
},
["Crear tablilla"] = {
418446,
},
["Mazo relojero"] = {
418448,
},
["Tormenta vil potenciada"] = {
418453,
418455,
1279575,
},
["Traición dentada"] = {
418454,
},
["Evaluando"] = {
418456,
},
["Mordedura de las sombras potenciada"] = {
418467,
},
["Aullido interruptor"] = {
418474,
},
["[DNT] Flame Dryad Aura"] = {
418475,
},
["Sustento onírico"] = {
418478,
418482,
418484,
},
["Dejar trozo"] = {
418479,
},
["Drenar almas"] = {
418493,
418497,
418498,
},
["Llovizna ligera"] = {
418499,
},
["Fuego en la biblioteca"] = {
418502,
},
["Tutorial - Major Find - Clear All + Despawn [DNT]"] = {
418504,
},
["Assign Kill Credit to Player Target ONLY - Points 0 [DNT]"] = {
418512,
},
["Encarar objetivo de ídolo"] = {
418517,
465853,
},
["[DNT] Start Scene"] = {
418519,
1223954,
1233371,
1281513,
},
["Astilladores abrasadores"] = {
418520,
418522,
},
["Salto de caos"] = {
418526,
418528,
418553,
},
["[DNT]Make Druids Attack Player"] = {
418529,
},
["[DNT] Summon Unborn - Own Dest"] = {
418530,
},
["Vísceras aplastantes"] = {
418531,
418532,
418533,
419134,
424344,
424456,
426976,
429346,
430477,
430479,
430482,
},
["Corteza explosiva"] = {
418534,
418535,
418536,
418537,
418538,
431579,
},
["Teletransportando hacia El Vindicaar."] = {
418549,
419500,
},
["Tutorial - Major Find Area Trigger [DNT]"] = {
418551,
},
["Teleport to Krokuun [DNT]"] = {
418552,
419594,
},
["Tutorial - Excavation Started For Real Ping [DNT]"] = {
418556,
},
["19.º aniversario de WoW"] = {
418563,
},
["Semillas de corrupción"] = {
418564,
418565,
418574,
418575,
418586,
},
["Barrel Ride [DNT]"] = {
418567,
419264,
422468,
1219006,
1219008,
1219710,
1219718,
},
["Medio tiempo"] = {
418573,
418577,
},
["Inmolación de caos"] = {
418578,
418582,
},
["Cuarto tiempo"] = {
418580,
418581,
},
["Metamorfosis: copia de Alex S."] = {
418583,
},
["Cuchilla de arena"] = {
418588,
},
["Riendas cuánticas"] = {
418593,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["Babosa temporal"] = {
418602,
418603,
},
["Fuegos fatuos serviciales"] = {
418604,
418739,
418751,
418762,
422449,
427362,
427363,
427364,
430777,
},
["Illusory Scroll of Youth - gossip adds to player bag [DNT]"] = {
418606,
},
["Fin ruinoso"] = {
418610,
419048,
419100,
419125,
422177,
429607,
429620,
},
["Summon Disturbed Earth [DNT]"] = {
418612,
},
["Maintain Disturbed Earth [DNT]"] = {
418613,
},
["Armadura vil potenciada"] = {
418616,
},
["Backup Vindicaar Teleport [DNT]"] = {
418618,
},
["[DNT] Rotpaw Engaged Credit"] = {
418620,
},
["Devoción fanática"] = {
418621,
},
["Aluvión de mandíbulas"] = {
418622,
418623,
},
["Limpieza F"] = {
418626,
432375,
},
["Menú épico F"] = {
418627,
},
["Menú común F"] = {
418628,
},
["Menú raro F"] = {
418629,
},
["Rebote atronador de Oleada onírica"] = {
418630,
418631,
418633,
418638,
},
["Aportar A"] = {
418634,
418646,
418648,
},
["Cancelar lanzamiento"] = {
418643,
},
["Enfermedad de fallas"] = {
418644,
1250953,
1252698,
1252699,
1252740,
1252908,
},
["Brote colérico de Oleada onírica"] = {
418652,
},
["Barrera de zarzas renovadas"] = {
418653,
},
["Zarzas calcinadas"] = {
418655,
},
["Urracas de Oleada onírica"] = {
418656,
},
["Zarzas agostadas"] = {
418657,
},
["Aportar B"] = {
418660,
418661,
418662,
},
["Aportar C"] = {
418663,
418664,
418665,
},
["Aportar D"] = {
418666,
418669,
418672,
},
["Aportar E"] = {
418667,
418670,
418673,
},
["Aportar F"] = {
418668,
418671,
418674,
418675,
},
["Soulstone CD Clear [DNT]"] = {
418678,
},
["[DNT] Departed Camp Credit"] = {
418679,
},
["Límite de poder"] = {
418683,
430839,
430849,
430861,
430929,
430932,
431133,
431134,
431138,
431139,
431144,
},
["Desplegar bombarderos enanos"] = {
418684,
419634,
419643,
},
["Ayudantes de  Oleada onírica"] = {
418694,
},
["Ayudantes de Oleada onírica"] = {
418699,
},
["Montar R'owch."] = {
418715,
},
["Tiempo en pausa"] = {
418718,
},
["Unpause [DNT]"] = {
418721,
},
["Combat Phase - Enter [DNT]"] = {
418722,
432506,
1227660,
},
["Unpause Timer [DNT]"] = {
418723,
},
["Limpieza G"] = {
418724,
432376,
},
["Combat Phase - Cancel [DNT]"] = {
418725,
432507,
1227661,
},
["Pause Timer [DNT]"] = {
418726,
},
["Menú común G"] = {
418727,
},
["Aportar G"] = {
418728,
418734,
418737,
},
["Menú raro G"] = {
418729,
},
["Menú épico G"] = {
418730,
},
["Arzaal Guardian [DNT]"] = {
418731,
418732,
426049,
},
["Rayo astillante"] = {
418733,
418735,
1281789,
},
["Cierre A"] = {
418741,
},
["Cierre B"] = {
418742,
},
["Cierre C"] = {
418743,
},
["Aprendizajes de Oleada onírica"] = {
418744,
},
["Cierre D"] = {
418745,
},
["Cierre E"] = {
418746,
},
["Cierre F"] = {
418747,
},
["Cierre G"] = {
418748,
},
["Cierre H"] = {
418749,
},
["Cierre I"] = {
418750,
},
["Cierre J"] = {
418752,
},
["Arrullo potente"] = {
418754,
418756,
418759,
424613,
424682,
424683,
},
["Bloqueador de polimorfia"] = {
418760,
},
["Pasoverde de Oleada onírica"] = {
418769,
418770,
418777,
418786,
419077,
},
["[DNT] Summon T0 - Aura"] = {
418771,
},
["Limpieza H"] = {
418780,
432377,
},
["Limpieza I"] = {
418781,
432378,
},
["Limpieza J"] = {
418782,
432380,
},
["Menú raro H"] = {
418785,
},
["Aportar H"] = {
418788,
418800,
418801,
},
["Menú común H"] = {
418789,
},
["Lanzamiento de hoja"] = {
418790,
418791,
418792,
},
["Lit"] = {
418798,
},
["Menú épico H"] = {
418799,
},
["Defensor de la verdadera línea temporal"] = {
418806,
},
["Private Conversation and Send Event [DNT]"] = {
418809,
},
["Lobos solitarios de Oleada onírica"] = {
418810,
},
["[DNT] Play Whelp Racing Client Scene"] = {
418811,
},
["Autosuficiente"] = {
418813,
418814,
418834,
418838,
},
["Artefacto perdido en el tiempo"] = {
418815,
418832,
418840,
418959,
419114,
419187,
419188,
419189,
419190,
},
["[DNT] Teleport Race 001 - Repeatable"] = {
418817,
},
["[DNT] Teleport Race 002 - Repeatable"] = {
418818,
},
["[DNT] Teleport Race 003 - Repeatable"] = {
418819,
},
["[DNT] Teleport Race 004 - Repeatable"] = {
418820,
},
["[DNT] Teleport Race 005 - Repeatable"] = {
418821,
},
["[DNT] Delay Race Quit Teleport"] = {
418823,
},
["[DNT] Spellvis for Destroyed Spear"] = {
418825,
},
["Usando los lentes de sol de Pedgi"] = {
418826,
},
["Menú raro I"] = {
418839,
},
["Manadas cazadoras de Oleada onírica"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
},
["Capacete de belicista"] = {
418848,
},
["Toga de belicista"] = {
418849,
},
["Destripador de belicista"] = {
418850,
},
["Bolsa de equipamiento de placas de belicista"] = {
418851,
},
["Bolsa de equipo de placas de belicista"] = {
418852,
},
["Bolsa de armadura de placas de belicista"] = {
418853,
},
["Pantalones de belicista"] = {
418854,
},
["Bolsa de equipamiento de malla de belicista"] = {
418855,
},
["Bolsa de equipo de malla de belicista"] = {
418856,
},
["Bolsa de armadura de malla de belicista"] = {
418858,
},
["Quijotes de belicista"] = {
418859,
},
["Musleras de belicista"] = {
418860,
},
["Leotardos de belicista"] = {
418861,
},
["Bolsa de traje de cuero de belicista"] = {
418862,
},
["Bolsa de equipamiento de cuero de belicista"] = {
418863,
},
["Bolsa de equipo de cuero de belicista"] = {
418864,
},
["Bolsa de armadura de cuero de belicista"] = {
418865,
},
["Cimera de belicista"] = {
418866,
},
["Gran yelmo de belicista"] = {
418867,
},
["Bolsa de equipamiento de tela de belicista"] = {
418868,
},
["Bolsa de equipo de tela de belicista"] = {
418869,
},
["Bolsa de armadura de tela de belicista"] = {
418870,
},
["Malla de anillas de belicista"] = {
418871,
},
["Borgoñota de belicista"] = {
418872,
},
["Menú épico I"] = {
418873,
},
["Coraza de belicista"] = {
418874,
},
["Tabardo de la Plaga victorioso"] = {
418875,
},
["Pacificador de Valhalas"] = {
418876,
},
["Apuntacorazones de Valhalas"] = {
418877,
},
["Tabardo utópico"] = {
418878,
},
["Lápida alzada"] = {
418879,
},
["Brazo de horror desconocido"] = {
418880,
},
["Reloj de arena titánico"] = {
418881,
},
["Hoja corta de vigía de los titanes"] = {
418882,
},
["Correa de sabueso de azufre"] = {
418883,
},
["Escudo del subyugador"] = {
418884,
},
["Sistema de cierre forrado de acero"] = {
418885,
},
["Parásito serrado"] = {
418886,
},
["Riendas de vencedor vinculado a la Plaga"] = {
418887,
},
["Riendas del grifo negro voraz"] = {
418888,
},
["Báculo tocado por la Plaga"] = {
418889,
},
["Espaldares del Señor del Fuego"] = {
418891,
421695,
421697,
421698,
421699,
421706,
421707,
421708,
421710,
421711,
421712,
421714,
421715,
421716,
421717,
421718,
421719,
421720,
421721,
421722,
421723,
421724,
421725,
421726,
421728,
421729,
421731,
421732,
421733,
421734,
421736,
421737,
421738,
421739,
},
["Fragmento paracausal de Shalamayne"] = {
418895,
},
["Cañón de mano revolucionado"] = {
418900,
},
["Mecahoja potenciada de la orden"] = {
418901,
},
["Cría de guerra obsidiana"] = {
418902,
},
["Balista del norte"] = {
418903,
},
["Rebanador de jingoísta"] = {
418906,
},
["Toga de jingoísta"] = {
418907,
},
["Bolsa de equipamiento de placas de jingoísta"] = {
418908,
},
["Bolsa de equipo de placas de jingoísta"] = {
418909,
},
["Bolsa de armadura de placas de jingoísta"] = {
418910,
},
["Pantalones de jingoísta"] = {
418911,
},
["Bolsa de traje de malla de jingoísta"] = {
418912,
},
["Bolsa de equipamiento de malla de jingoísta"] = {
418913,
},
["Bolsa de equipo de malla de jingoísta"] = {
418914,
},
["Bolsa de armadura de malla de jingoísta"] = {
418915,
},
["Quijotes de jingoísta"] = {
418916,
},
["Musleras de jingoísta"] = {
418917,
},
["Leotardos de jingoísta"] = {
418918,
},
["Bolsa de equipamiento de cuero de jingoísta"] = {
418919,
},
["Bolsa de equipo de cuero de jingoísta"] = {
418920,
},
["Bolsa de armadura de cuero de jingoísta"] = {
418921,
},
["Caperuza de jingoísta"] = {
418922,
},
["Cimera de jingoísta"] = {
418923,
},
["Gran yelmo de jingoísta"] = {
418924,
},
["Loriga de jingoísta"] = {
418925,
},
["Bolsa de equipamiento de tela de jingoísta"] = {
418926,
},
["Bolsa de equipo de tela de jingoísta"] = {
418927,
},
["Bolsa de armadura de tela de jingoísta"] = {
418928,
},
["Borgoñota de jingoísta"] = {
418929,
},
["Coraza de jingoísta"] = {
418930,
},
["Su mirada enfocada"] = {
418932,
},
["Vara inferna"] = {
418933,
},
["Cuerno del lobo de guerra blanco"] = {
418934,
},
["Mazo herético"] = {
418935,
},
["Rebanador de corazón"] = {
418936,
},
["Mano del Orden"] = {
418937,
},
["Espiralescarcha"] = {
418940,
},
["Separador repleto de vileza"] = {
418942,
},
["Arma de asta imbuida de energía vil"] = {
418943,
},
["Conjunto: Armadura ceremonial de Valhalas"] = {
418944,
},
["Conjunto: Prendas del Vivificador"] = {
418945,
},
["Conjunto: Camisote de disciplina"] = {
418946,
},
["Conjunto: Prendas decorosas"] = {
418947,
},
["Regulador de proyección de energía"] = {
418948,
},
["Cuchillo de poder energético"] = {
418949,
},
["Machacador de huesos demoníaco"] = {
418951,
},
["Herramienta de supresión de defectos"] = {
418952,
421659,
},
["Espada maldita de la Plaga"] = {
418953,
},
["Zarpas acuciantes"] = {
418954,
},
["Maza suprema marcada"] = {
418956,
},
["Gran hacha del vendaval óseo"] = {
418957,
},
["Gran arco contagiado"] = {
418958,
},
["Invocar esquejes nocivos"] = {
418960,
},
["Menú común I"] = {
418963,
},
["Time-Soaked Aura [DNT]"] = {
418964,
},
["Soltar artefacto perdido en el tiempo"] = {
418965,
},
["Mentalidad grupal"] = {
418966,
418970,
},
["[DNT]Cancel All Whelp Daycare Fetch Finale Convos"] = {
418968,
},
["[DNT] Kill Credit - Delay"] = {
418971,
},
["Menú raro J"] = {
418979,
},
["Menú épico J"] = {
418982,
},
["Quest - Downbeat Data - Abandon or Complete [DNT]"] = {
418983,
},
["Menú común J"] = {
418984,
},
["Persecución veloz"] = {
418986,
},
["Ping Owlbear Cub [DNT]"] = {
418987,
},
["Transform into Adult Owlbear [DNT]"] = {
418989,
},
["Maldición de los hombres de mimbre"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["Escudo de arena"] = {
418999,
},
["Grímpola de corredor bronce"] = {
419002,
},
["Amuleto enjoyado de Combatiente glauco"] = {
419004,
},
["Sello enjoyado de Combatiente glauco"] = {
419005,
},
["Máscara resistente de Combatiente glauco"] = {
419006,
},
["Pechera resistente de Combatiente glauco"] = {
419007,
},
["Calzas resistentes de Combatiente glauco"] = {
419008,
},
["Hombreras resistentes de Combatiente glauco"] = {
419009,
},
["Guantes resistentes de Combatiente glauco"] = {
419010,
},
["Botas resistentes de Combatiente glauco"] = {
419011,
},
["Cubremuñecas resistentes de Combatiente glauco"] = {
419012,
},
["Cinturón resistente de Combatiente glauco"] = {
419013,
},
["Capucha adamantina de Combatiente glauco"] = {
419014,
},
["Malla de anillas adamantina de Combatiente glauco"] = {
419015,
},
["Leotardos adamantinos de Combatiente glauco"] = {
419016,
},
["Cubrehombros adamantinos de Combatiente glauco"] = {
419017,
},
["Guanteletes adamantinos de Combatiente glauco"] = {
419018,
},
["Botines adamantinos de Combatiente glauco"] = {
419019,
},
["Puños adamantinos de Combatiente glauco"] = {
419020,
},
["Faja adamantina de Combatiente glauco"] = {
419021,
},
["Capa de tela salvaje de Combatiente glauco"] = {
419022,
},
["Túnica de tela salvaje de Combatiente glauco"] = {
419023,
},
["Botines de tela salvaje de Combatiente glauco"] = {
419024,
},
["Guantes de tela salvaje de Combatiente glauco"] = {
419025,
},
["Caperuza de tela salvaje de Combatiente glauco"] = {
419026,
},
["Leotardos de tela salvaje de Combatiente glauco"] = {
419027,
},
["Hombreras de tela salvaje de Combatiente glauco"] = {
419028,
},
["Fajín de tela salvaje de Combatiente glauco"] = {
419029,
},
["Braciles de tela salvaje de Combatiente glauco"] = {
419030,
},
["Guardabrazos de draconio de Combatiente glauco"] = {
419031,
},
["Coraza de draconio de Combatiente glauco"] = {
419032,
},
["Guanteletes de draconio de Combatiente glauco"] = {
419033,
},
["Grebas de draconio de Combatiente glauco"] = {
419034,
},
["Yelmo de draconio de Combatiente glauco"] = {
419035,
},
["Espaldares de draconio de Combatiente glauco"] = {
419036,
},
["Escarpes de draconio de Combatiente glauco"] = {
419037,
},
["Guardarrenes de draconio de Combatiente glauco"] = {
419038,
},
["Medallón de Combatiente glauco"] = {
419039,
},
["Insignia de prontitud de Combatiente glauco"] = {
419040,
},
["Emblema de Combatiente glauco"] = {
419041,
},
["Gafas de tela de Combatiente glauco"] = {
419042,
},
["Gafas de cuero de Combatiente glauco"] = {
419043,
},
["Gafas de malla de Combatiente glauco"] = {
419044,
},
["Gafas de placas de Combatiente glauco"] = {
419045,
},
["Fel Magic [DNT]"] = {
419049,
},
["Arenas restauradoras"] = {
419052,
420532,
},
["Veneno fundido"] = {
419054,
419056,
427052,
},
["Lord Pesadilla marca a Oman"] = {
419055,
},
["Fel Empowered [DNT]"] = {
419064,
},
["[DNT] To Headquarters"] = {
419065,
},
["Fel Channel Large [DNT]"] = {
419067,
},
["Cosmetic - Spit Water"] = {
419074,
},
["Decreto del Designado supremo"] = {
419075,
},
["Defensores de Oleada onírica"] = {
419079,
419081,
419092,
419147,
419148,
419149,
419151,
},
["[DNT] - Area Trigger Spell"] = {
419083,
1219597,
1219720,
},
["Cancelar pose"] = {
419085,
},
["Consumo temporal"] = {
419087,
},
["[DNT] Grow Missile"] = {
419088,
},
["[DNT] Grow Aura"] = {
419090,
},
["Boss Cosmetic [DNT]"] = {
419093,
},
["Crystal Visual [DNT]"] = {
419096,
419366,
443807,
},
["Ganador - Pose c"] = {
419098,
},
["Winner - Pose 1h"] = {
419101,
},
["[DNT] Kill Credit: Lord Hel'nurath Slain"] = {
419108,
},
["Crescendo seráfico"] = {
419110,
},
["[DNT] RTC: Cinematic Canceled or Completed"] = {
419111,
},
["[DNT] Kill Credit: Lysander Protected"] = {
419112,
},
["Trampa silenciadora"] = {
419116,
},
["Play Scene TBB [DNT]"] = {
419120,
},
["Caída llameante"] = {
419123,
440473,
},
["Brew Barrel Cosmetic [DNT]"] = {
419131,
},
["Rolling Barrel Cosmetic [DNT]"] = {
419133,
},
["Portal del tiempo contraído"] = {
419136,
},
["[DNT] Kill Credit: Portal Closed"] = {
419137,
},
["[DNT] Exit Boss Instance Aura"] = {
419138,
},
["Vanguardia gloriosa - Solo sonido"] = {
419139,
},
["Cancel Hammer [DNT]"] = {
419141,
},
["[DNT] Generic Sound Squisher - NPC Combat Reducer"] = {
419143,
},
["Charge Visual [DNT]"] = {
419145,
},
["10.1.5 Secrets - Idol Secret 1 - Complete Spell"] = {
419146,
},
["Palabra de poder: Mrglflurg"] = {
419150,
},
["Area Trigger Circle Visual [DNT]"] = {
419152,
},
["Fanatismo vil"] = {
419153,
},
["Trigger RTC [DNT]"] = {
419154,
419455,
431174,
432339,
1226884,
1227758,
1227940,
1227947,
1236509,
1255628,
},
["[DNT] Kill Credit: Moonwell Visited"] = {
419156,
},
["Grito reprensor"] = {
419157,
},
["Choqueplaneta"] = {
419158,
419507,
419508,
},
["[DNT] Teleport: To Moonwell"] = {
419159,
},
["Crear Chispa de sueños"] = {
419168,
},
["Veneno agonizante"] = {
419169,
419173,
},
["Ember Visual [DNT]"] = {
419170,
},
["[DNT] Quantum Teleport: Location 002"] = {
419171,
},
["[DNT] Quantum Teleport: Location 003"] = {
419172,
},
["Tajo caótico"] = {
419174,
},
["Spawn Visual [DNT]"] = {
419175,
464206,
464302,
473217,
474074,
1232171,
1244053,
1251518,
},
["Despawn Visual [DNT]"] = {
419176,
},
["[DNT] Quantum Teleport: Location 001"] = {
419177,
},
["Sedas del Culto sin nombre"] = {
419178,
},
["Inspiración valiente"] = {
419179,
},
["[DNT] Quantum Teleport: Location 004"] = {
419180,
},
["[DNT] Summon T2 - Aura"] = {
419192,
},
["Play Scene TTT [DNT]"] = {
419193,
},
["Fuegos fatuos de Oleada onírica"] = {
419195,
},
["Muéstrame"] = {
419197,
},
["Caminante de fuegos fatuos"] = {
419198,
419222,
},
["Play Scene TPT [DNT]"] = {
419200,
},
["(DNT) Cancel Red Dragon Egg Carrying Aura (MA)"] = {
419208,
},
["Aliento profanador"] = {
419210,
419211,
455931,
455932,
1217646,
1217648,
},
["[DNT] Fel Corrupted Champion Name"] = {
419213,
},
["Desbloquea la Guardería de Crías"] = {
419215,
},
["[DNT] Fel Corrupted You"] = {
419218,
},
["Destruyendo piedra de alma"] = {
419219,
419642,
419653,
419656,
419905,
420287,
420322,
420323,
},
["Uniforme de ónice de sangre"] = {
419220,
},
["Send Start Event [DNT]"] = {
419224,
},
["[DNT] No Laughing Matter Guardian - Suzannah"] = {
419225,
419226,
},
["Send Complete Event [DNT]"] = {
419227,
},
["¡Reanudar!"] = {
419228,
419319,
},
["[DNT] EAB Spot Unpause"] = {
419233,
419318,
},
["Modo análisis"] = {
419234,
423560,
},
["Sobrecrecimiento de Oleada onírica"] = {
419236,
},
["Throw Forge Ember [DNT]"] = {
419238,
},
["Vientos soñadores"] = {
419239,
},
["Paliza vil"] = {
419241,
},
["Archivos azerothianos"] = {
419242,
},
["Ironus Reforges [DNT]"] = {
419243,
},
["Fish Guardian [DNT]"] = {
419245,
},
["Carpa valerosa"] = {
419246,
},
["Arcana de gran erudito"] = {
419249,
},
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["Burbuja valiente"] = {
419253,
419272,
419947,
419948,
419950,
419951,
420589,
},
["Resguardo de Ysera"] = {
419256,
},
["Hold Up Sword [DNT]"] = {
419257,
},
["Ysera's Ward - effect on invis bunny in temple [DNT]"] = {
419258,
},
["Ysera's Ward - effect on invis bunny in temple - FLOAT [DNT]"] = {
419260,
},
["Desgarro de jefa de guerra"] = {
419261,
419262,
},
["Nova horripilante"] = {
419263,
},
["Luz de león"] = {
419267,
419268,
},
["Rewinding Time [DNT]"] = {
419269,
},
["[DNT] Screen Effect: Blackout"] = {
419270,
},
["Cronoestasis"] = {
419271,
},
["Inmolación solar"] = {
419274,
},
["Time Charge [DNT]"] = {
419276,
},
["[DNT] Ping!: Fight Me"] = {
419283,
},
["[DNT] Ping!: Ignore Me"] = {
419284,
},
["[DNT] Area Trigger: Fight Arko'narin"] = {
419285,
},
["Missile Trail [DNT]"] = {
419286,
},
["Rebrote"] = {
419287,
452113,
},
["Brecha caótica"] = {
419289,
419292,
419370,
},
["Golpe de tiempo"] = {
419290,
419737,
420144,
},
["[DNT] Suzannah Confronts Cultist"] = {
419291,
},
["Plant Seeds [DNT]"] = {
419293,
},
["Simulacro de incendio activo"] = {
419295,
419296,
},
["Penitencia definitiva"] = {
419305,
421256,
421354,
421434,
421453,
421543,
421544,
421602,
432154,
},
["Bebida de Fiesta de la Cerveza"] = {
419309,
},
["[DNT] Marking: Timeline Warning"] = {
419310,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["[DNT] Marking: Change Display"] = {
419312,
},
["10.1.5 Secrets - Thinking Cap Tutorial - Complete Spell"] = {
419320,
},
["10.1.5 Secrets - Thinking Cap Secret 1 - Complete Spell"] = {
419321,
},
["10.1.5 Secrets - Torch Tutorial - Complete Spell"] = {
419322,
},
["10.1.5 Secrets - Torch Secret 1 - Complete Spell"] = {
419323,
},
["10.1.5 Secrets - Idol Tutorial - Complete Spell"] = {
419324,
},
["Da una lista"] = {
419325,
},
["Cisma infinito"] = {
419327,
419328,
},
["Exhalación ardiente"] = {
419329,
},
["Ira de la Legión"] = {
419331,
419332,
419333,
419334,
419335,
419336,
1247004,
1247005,
1247006,
1247007,
1247008,
1272245,
},
["Baluarte del desorden"] = {
419337,
419338,
},
["Cisma radiante"] = {
419339,
},
["Aullavísceras, poderío del jefe de guerra"] = {
419341,
},
["Escoba espectral de Eve"] = {
419345,
},
["Todo listo"] = {
419346,
419347,
419348,
419349,
437885,
439061,
468544,
1231189,
1276189,
1279080,
1279082,
},
["Exhalación de bronce"] = {
419351,
},
["Name Override [DNT]"] = {
419353,
429841,
1223559,
1260578,
1263646,
1263650,
1297864,
1297868,
1299259,
1299260,
1299261,
1299262,
},
["Piedramácula quebradiza"] = {
419355,
},
["Destrozo infernal"] = {
419356,
419509,
},
["Treant Spawn Spell [DNT]"] = {
419359,
},
["[DNT]Ping Buri to Walk Away"] = {
419361,
},
["Teleport Out [DNT]"] = {
419365,
443334,
},
["Talismán del Cuidador del Sueño"] = {
419368,
420740,
420750,
420751,
420754,
},
["[DNT]Make Portal Give Credit"] = {
419369,
},
["Objetivo de dracoequitación"] = {
419371,
1235384,
},
["Ping Treant [DNT]"] = {
419372,
},
["[DNT] Ping!: Gotcha Back"] = {
419375,
},
["Reemplazo de gafas"] = {
419376,
},
["[DNT]Vyranoth Appear FX"] = {
419377,
},
["Ping Gardener [DNT]"] = {
419382,
},
["[DNT] Player: Portal to Stormwind"] = {
419384,
},
["Supremacía aérea"] = {
419385,
},
["[DNT] Aerial Supremacy Credit"] = {
419387,
},
["[DNT] Sky Battle Time"] = {
419389,
432310,
},
["Agostador infernal"] = {
419390,
},
["Arcane Explosion Visual"] = {
419391,
455438,
1244362,
},
["Green Dragon Breath at Treant [DNT]"] = {
419392,
},
["Cast Grow at Treant [DNT]"] = {
419395,
},
["Pellejo K"] = {
419397,
},
["Pellejo L"] = {
419398,
},
["Pellejo M"] = {
419399,
},
["Pellejo N"] = {
419400,
},
["Pellejo O"] = {
419401,
},
["Pellejo P"] = {
419402,
},
["Pellejo Q"] = {
419403,
},
["Pellejo R"] = {
419404,
},
["Pellejo S"] = {
419406,
},
["Pellejo T"] = {
419407,
},
["Cancelar pellejo K"] = {
419408,
},
["El calor de la batalla"] = {
419413,
419471,
},
["Place Crystal [DNT]"] = {
419414,
},
["Cast on Ember [DNT]"] = {
419415,
},
["[DNT]Kill Credit Vyranoth Appear"] = {
419418,
},
["Dominio infinito"] = {
419421,
419423,
},
["Plant Seeds - Firehawk Intercept [DNT]"] = {
419426,
},
["Represalias ardientes"] = {
419429,
419437,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["Fuente de magma"] = {
419435,
419436,
419441,
419442,
419906,
420010,
420015,
},
["[DNT]Buri Flies Away to RTC"] = {
419438,
},
["Move Crystal [DNT]"] = {
419443,
},
["Radiancia de bronce"] = {
419447,
},
["Radiancia infinita"] = {
419448,
421057,
},
["Tostada a la antorcha"] = {
419452,
},
["Enfrentar a Odyn"] = {
419454,
419887,
},
["Trigger Spell and Cancel Auras, conditioned [DNT]"] = {
419456,
424358,
},
["Mortificación de carne"] = {
419457,
419462,
419465,
419468,
419469,
419470,
419472,
428596,
},
["Coalescencia de Oleada onírica"] = {
419459,
430264,
},
["Option 1 [DNT]"] = {
419463,
},
["Option 2 [DNT]"] = {
419464,
},
["Option 3 [DNT]"] = {
419466,
},
["Arbos"] = {
419467,
},
["Represalias demoníacas"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Celada de placas cuántica"] = {
419476,
},
["Celada de malla cuántica"] = {
419477,
},
["Celada de cuero cuántica"] = {
419478,
},
["Celada de tela cuántica"] = {
419479,
},
["Sobrehombros de placas cuánticos"] = {
419480,
},
["Sobrehombros de malla cuánticos"] = {
419481,
},
["Sobrehombros de cuero cuánticos"] = {
419482,
},
["Sobrehombros de tela cuánticos"] = {
419483,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["Baluarte de la naturaleza"] = {
419485,
420906,
420926,
420953,
432326,
},
["Guantes de placas cuánticos"] = {
419486,
},
["Guantes de malla cuánticos"] = {
419487,
},
["Guantes de cuero cuánticos"] = {
419488,
},
["Guantes de tela cuánticos"] = {
419489,
},
["Pechera de placas cuántica"] = {
419490,
},
["Pechera de malla cuántica"] = {
419491,
},
["Pechera de cuero cuántica"] = {
419492,
},
["Pechera de tela cuántica"] = {
419493,
},
["Piernas de placas cuánticas"] = {
419494,
},
["[DNT] Play Scene 02"] = {
419495,
},
["Piernas de malla cuánticas"] = {
419496,
},
["[DNT] Play Scene 03"] = {
419497,
},
["Piernas de cuero cuánticas"] = {
419498,
},
["Piernas de tela cuánticas"] = {
419499,
},
["Ping Gardener - Firehawk Version [DNT]"] = {
419501,
},
["Enlace temporal"] = {
419511,
419512,
},
["Erupción cronal"] = {
419516,
419517,
},
["Introducción de SL"] = {
419518,
},
["Introducción de DF"] = {
419519,
},
["[DNT] Done"] = {
419522,
444463,
444992,
457884,
},
["Tiempo suelto"] = {
419523,
419524,
419526,
419527,
},
["Enredo purificador"] = {
419528,
419537,
419538,
419559,
419561,
},
["Capa de espinas de Oleada onírica"] = {
419530,
419535,
419563,
},
["[DNT]Vyranoth Breadcrumb Exit"] = {
419531,
},
["El sabor del infinité"] = {
419536,
},
["[DNT]Ping Vyranoth to Appear"] = {
419541,
},
["Consume Infinitea [DNT]"] = {
419543,
},
["[DNT]Trash the Camp Kill Credit Spell Game Object"] = {
419545,
},
["Metronógrafo+++ de Melly"] = {
419549,
},
["Create Melly's Metronographer+++ item [DNT]"] = {
419551,
},
["[DNT]Boss Battle Ping Vyranoth Leave"] = {
419553,
},
["[DNT]Flame Prison Kill Credit"] = {
419556,
},
["Remove Melly's Metronographer+++ item [DNT]"] = {
419557,
},
["¡Gatitos!"] = {
419560,
419562,
},
["Smithing Aura [DNT]"] = {
419564,
1214770,
},
["Grrloc gigantesco"] = {
419567,
},
["Inclusión de publicidad"] = {
419568,
419592,
427149,
},
["Bartender Blob visual aura [DNT]"] = {
419570,
},
["Cantimplora"] = {
419583,
419662,
419698,
419699,
419819,
419830,
},
["[DNT] Research Familiar - Missile Test"] = {
419585,
},
["Conversation Trigger"] = {
419593,
},
["Soldado de magma"] = {
419595,
},
["[DNT] Summon Whelp"] = {
419597,
419605,
419613,
419620,
419622,
},
["[DNT] Maintain Summon Whelp"] = {
419598,
419606,
419614,
419621,
419623,
},
["Animación inactiva"] = {
419599,
},
["Abriendo portal"] = {
419600,
421205,
423825,
},
["Invocar volcán"] = {
419601,
},
["Guanteletes de rabioso"] = {
419607,
},
["[DNT] Generic: Blocker Aura"] = {
419608,
1226264,
},
["[DNT] Generic: Blocker Aura Cancel"] = {
419610,
},
["Transform into Cub Owlbear [DNT]"] = {
419612,
},
["[DNT]Friendly Check for Betrayal"] = {
419619,
},
["Escudo de llama de las sombras"] = {
419626,
},
["[DNT] Show Energy UI"] = {
419628,
},
["Enfoque de maestro destructor"] = {
419633,
419640,
},
["[DNT] Fire + Smoke Ground Pattern - Cosmetic Channel"] = {
419635,
},
["[DNT] Soulstone One Cooldown"] = {
419641,
},
["[DNT]Ping Suzska Return to Buri"] = {
419644,
},
["[DNT]Remove Peace Phase Aura"] = {
419645,
},
["Canalizar haz de vacío"] = {
419646,
},
["Kill Credit - Small [DNT]"] = {
419650,
433414,
},
["Kill Credit - Big [DNT]"] = {
419651,
},
["Monasterio Escarlata Antiguo"] = {
419654,
},
["[DNT] Soulstone Three  Cooldown"] = {
419655,
},
["La llave escarlata"] = {
419657,
},
["Tormenta de chispas"] = {
419663,
419665,
419668,
419669,
419709,
},
["Fortificación vertiginosa"] = {
419674,
419701,
419706,
419707,
419708,
419842,
419861,
420180,
},
["[DNT] Inside Light"] = {
419676,
},
["Maniquíes maravillosos"] = {
419682,
419683,
},
["Vigor ígneo"] = {
419684,
419688,
419693,
},
["Bomba de ola de choque"] = {
419686,
419689,
419690,
419692,
419694,
1256550,
1256551,
1256552,
1256554,
},
["Attune Teleporter [DNT]"] = {
419687,
},
["[DNT] Gear Checker"] = {
419691,
},
["Equipo"] = {
419696,
419717,
},
["Cabeza"] = {
419700,
419711,
419735,
419756,
420019,
420041,
420043,
420045,
},
["Transformación de Vyranoth"] = {
419703,
419705,
419712,
419713,
},
["Invocar catabomba"] = {
419714,
419721,
},
["Terreno elevado"] = {
419715,
465420,
1256574,
},
["Conjunto: Ropajes extra de Campeón de los Renegados"] = {
419716,
},
["Scene Cleanup [DNT]"] = {
419718,
},
["Unpause and Cleanup [DNT]"] = {
419719,
},
["Portal temporal a La Fortaleza Nocturna"] = {
419720,
},
["Aros de humo"] = {
419723,
},
["Salir del escenario Fortaleza Nocturna"] = {
419725,
},
["¡CataPUM!"] = {
419726,
},
["Default Stance"] = {
419729,
},
["Juego de aves"] = {
419730,
1257208,
1257777,
},
["Finish Nighthold Scenario"] = {
419733,
},
["Sortija inquebrantable"] = {
419734,
},
["Esqueje solar"] = {
419736,
1256746,
},
["Amuleto de San'layn"] = {
419738,
},
["Sello de teúrgo"] = {
419739,
},
["Invocar elementales de vapor"] = {
419740,
},
["Banana mítica"] = {
419741,
419831,
},
["Nube de vapor"] = {
419742,
419746,
419749,
419753,
419804,
419805,
419821,
},
["[DNT] Cosmetic Visuals"] = {
419745,
1257186,
},
["Darse prisa"] = {
419748,
},
["Anomalía dimensional"] = {
419751,
419993,
419994,
419998,
419999,
420192,
},
["Munición armonizada"] = {
419755,
},
["Marcar a Nuo"] = {
419757,
},
["Colapsar"] = {
419758,
420205,
420206,
},
["Hombreras"] = {
419762,
419764,
419766,
419767,
420063,
420064,
420065,
420066,
},
["Barrera de cáscaras"] = {
419763,
},
["[DNT] Soulstone Focus Cosmetic"] = {
419765,
},
["Tentácuacklos"] = {
419768,
419772,
419777,
1257187,
1257188,
1257189,
1257215,
1257232,
},
["Mini Alaescarcha"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
},
["Pecho"] = {
419778,
419781,
419783,
419784,
420068,
420069,
420070,
420071,
},
["[DNT] Buff 1 - Add 10"] = {
419779,
},
["[DNT] Buff 1 - Add 50"] = {
419780,
},
["[DNT] Buff 1 - Add 100"] = {
419782,
},
["[DNT] Kill Cultist Cosmetic"] = {
419785,
},
["Balas rojas"] = {
419787,
419788,
},
["Torbellino de Fuerza de vendaval"] = {
419789,
419791,
},
["[DNT]Big Banana Missile"] = {
419799,
419801,
419814,
},
["Mark Elemental with Frost [DNT]"] = {
419802,
},
["¡Comprobar atuendo!"] = {
419806,
420177,
},
["Desastre de moda"] = {
419807,
},
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Conjunto: Atavío de acólito infinito"] = {
419820,
421485,
421486,
421487,
},
["Fogata prendida"] = {
419822,
},
["Ping Vyranoth [DNT]"] = {
419825,
},
["Vyranoth Breath at Elemental [DNT]"] = {
419827,
},
["Vyranoth Ping Elemental [DNT]"] = {
419828,
},
["Llama ruinosa"] = {
419836,
},
["[DNT] Give 1 Stack"] = {
419837,
},
["[DNT] Give 15 Stacks"] = {
419838,
},
["Golpe de piedra"] = {
419846,
},
["Balas de bronce"] = {
419848,
419850,
},
["Disparo imbuido: Base"] = {
419853,
},
["[DNT] Moon Pool"] = {
419854,
},
["Sorber bebida"] = {
419855,
},
["Bomba de teletransporte"] = {
419856,
419857,
419862,
419864,
},
["Disparo imbuido: Rojo"] = {
419858,
},
["Disparo imbuido: Negro"] = {
419859,
},
["Reparando pala"] = {
419860,
},
["Temblor sísmico"] = {
419868,
419873,
419888,
419897,
},
["Reparar pala"] = {
419869,
},
["Impulso relámpago"] = {
419870,
419871,
461590,
},
["Extinguiendo llamas"] = {
419872,
420360,
},
["Plantando la pala"] = {
419874,
419881,
},
["Aura de eco bronce"] = {
419878,
},
["Disparo imbuido"] = {
419883,
},
["[DNT] Smoldering Bulb Visual"] = {
419884,
},
["Bomba derritequipos"] = {
419885,
419901,
419912,
419913,
419917,
},
["[DNT] Extingiushed Bulb Visual"] = {
419886,
},
["Cáscaras de banana"] = {
419893,
419896,
419898,
},
["Cáscara de banana"] = {
419899,
},
["[DNT] Update Interactions - Bulb"] = {
419904,
},
["Jugador que regresa"] = {
419907,
},
["¡Girar!"] = {
419908,
419927,
},
["[DNT] Summon Rocks"] = {
419909,
419910,
419915,
},
["Llevando un fragmento de piedra"] = {
419914,
},
["Jugador que regresa (breve)"] = {
419916,
},
["Arroja el fragmento de piedra"] = {
419918,
},
["Poderío de Oleada onírica"] = {
419919,
419921,
},
["La tormenta"] = {
419920,
419923,
419924,
1256648,
1256649,
1256650,
},
["[DNT] Destroy Soulstone"] = {
419922,
},
["Interrumpir acción"] = {
419925,
},
["[DNT] Time Rift Body Catcher Perimeter Area Trigger Visual"] = {
419932,
},
["[DNT] Chronoforged Hammer Ironus"] = {
419933,
},
["A Fuerte Tyr"] = {
419937,
},
["[DNT] Despawn Boulders"] = {
419939,
},
["¡Cuac!"] = {
419940,
420409,
424323,
1257209,
},
["Tajo alado"] = {
419952,
},
["Hojeando tomo"] = {
419955,
},
["Nexo mental"] = {
419956,
},
["Clasificación de libros"] = {
419958,
419961,
419963,
419968,
},
["Hidrocañón"] = {
419960,
419962,
419964,
419976,
1257190,
1257191,
1257193,
1257195,
},
["Frozen [DNT]"] = {
419965,
},
["Disparo imbuido: Bronce"] = {
419966,
},
["Colocando tomo"] = {
419967,
},
["Un aumento"] = {
419977,
},
["Envío de suministros"] = {
419981,
419987,
419990,
420011,
420012,
420111,
1256643,
1256644,
1256645,
1256646,
1256647,
1256671,
},
["Bomba de discoteca"] = {
419992,
419995,
419996,
1256658,
1256660,
1256661,
},
["Adherencia"] = {
420001,
},
["Despojador Renegado"] = {
420008,
},
["Chispas corruptoras"] = {
420009,
420136,
},
["Kill Credit for Optional Item Use [DNT] - UNUSED"] = {
420014,
},
["Jarra decantadora"] = {
420017,
420018,
1256656,
1256657,
},
["[DNT] Time Rifts Complete Cooldown Aura"] = {
420021,
},
["Cohete cuádruple"] = {
420022,
420023,
420024,
420025,
1256651,
1256652,
1256653,
1256654,
},
["Tengo un cubo"] = {
420026,
},
["[DNT] Begin Scenario"] = {
420031,
},
["Embate de banana"] = {
420033,
},
["Devorar jóvenes"] = {
420035,
420060,
},
["Equipa Fyr'alath"] = {
420036,
},
["Trituradora silvana"] = {
420038,
},
["Furia del Cuacken"] = {
420039,
420093,
420109,
420112,
1257207,
1257212,
1257334,
1257335,
},
["Fragancias de las esporas"] = {
420046,
},
["Llenar el cubo"] = {
420048,
},
["Bálsamo de Cenarion"] = {
420050,
},
["Llenado de cubo"] = {
420052,
},
["Disparo repetido"] = {
420055,
},
["Cordura menguante"] = {
420059,
},
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["Medalla de conquista"] = {
420078,
432160,
455075,
471864,
471865,
1263647,
1317434,
},
["Atiborrada de sangre"] = {
420079,
},
["Checkpoint 2 Aura [DNT]"] = {
420080,
},
["Checkpoint 3 Aura [DNT]"] = {
420081,
},
["Checkpoint 4 Aura [DNT]"] = {
420082,
},
["Flor titilante"] = {
420085,
},
["Reemplazar animación"] = {
420089,
},
["Enfriamundos azur"] = {
420097,
},
["Encontrar tu yo perdido en el tiempo"] = {
420098,
},
["Sueño incompleto"] = {
420105,
},
["Dominio susurrante"] = {
420110,
},
["¡Arrojar ropas!"] = {
420116,
420172,
420173,
420174,
},
["Divulgación de conocimiento"] = {
420118,
420325,
420327,
},
["Recuperar viscosidad"] = {
420121,
420175,
1256178,
1256179,
},
["[DNT] Chest Cosmetic"] = {
420126,
},
["[DNT]Ping Vyranoth to leave Defector Camp"] = {
420127,
},
["Empacando almuerzos"] = {
420132,
},
["Riego de planta"] = {
420134,
420153,
},
["Entrega de almuerzos"] = {
420135,
420140,
435801,
},
["Una simple piedra"] = {
420137,
},
["¡Entrega ese almuerzo!"] = {
420139,
420272,
},
["Piedra con importancia arqueológica"] = {
420143,
},
["Brote de espinas"] = {
420147,
420148,
420154,
1256772,
1256773,
1256775,
},
["Luminosidad de moda"] = {
420150,
},
["Regar la planta"] = {
420151,
},
["Fragmentos recogidos"] = {
420155,
},
["DNT]Remove Override Spel Aura Barrier"] = {
420156,
},
["Transformar acechador"] = {
420160,
1261167,
},
["[DNT]Vapor Lord Power Bar"] = {
420161,
},
["Mareaespada"] = {
420162,
},
["Ola turbulenta"] = {
420163,
420165,
420270,
},
["Solcito"] = {
420164,
},
["Energizar glorp"] = {
420166,
},
["Throw Rock [DNT]"] = {
420168,
},
["Tormenta de nieve furiosa"] = {
420169,
},
["Viscocito"] = {
420176,
1256193,
},
["[DNT] Flynn's Pistol"] = {
420178,
},
["Invención inestable"] = {
420185,
420186,
420191,
},
["Parasítica"] = {
420188,
},
["Anomalía en erupción"] = {
420189,
},
["Parasítico"] = {
420190,
},
["Hostil"] = {
420193,
},
["[DNT] Hallowed Darkness Cosmetic"] = {
420194,
},
["[DNT] Despawn"] = {
420199,
454196,
1216640,
1224565,
1259807,
1267042,
},
["[DNT] Spawn Script"] = {
420200,
},
["Aparición parasítica"] = {
420201,
},
["Toque anómalo"] = {
420202,
},
["Invocar cuenta regresiva"] = {
420204,
},
["[DNT] Secrets - Toast - Found Clue"] = {
420213,
},
["[DNT] Hallow - Phase Check - Foci One"] = {
420214,
},
["[DNT] Secret Complete"] = {
420215,
470796,
471715,
},
["Oscuridad estremecedora"] = {
420229,
},
["Llama solar"] = {
420238,
420239,
420240,
428673,
1253446,
},
["Fragmentos de estrellas"] = {
420241,
422503,
424945,
1240204,
},
["Erupción de llama de las sombras"] = {
420242,
420244,
420245,
429866,
},
["Vela"] = {
420243,
420246,
420408,
426082,
426824,
428620,
428626,
431086,
431090,
431094,
431096,
431097,
431098,
431108,
431110,
431219,
431221,
431223,
431225,
431227,
431229,
431231,
431233,
},
["Cosecha de gritos"] = {
420251,
},
["Almorzando"] = {
420255,
},
["Terminar de almorzar"] = {
420261,
},
["Cuencos vacíos"] = {
420264,
},
["Throw Food [DNT]"] = {
420265,
420278,
},
["Incubación antinatural"] = {
420267,
420279,
420336,
420569,
},
["Entrega de cuencos vacíos"] = {
420268,
424547,
},
["Tyr restaurado"] = {
420269,
},
["[TAC]"] = {
420271,
},
["[DNT] Cancel Auras/Summons"] = {
420273,
},
["Pasivo de chamán"] = {
420276,
},
["[DNT] Bee Haw"] = {
420280,
420909,
},
["Montar Zarzabedul"] = {
420288,
420294,
},
["Tajo estático"] = {
420289,
},
["Ráfagas cortantes"] = {
420292,
420293,
},
["[DNT] Otter Familiar - Split Up"] = {
420302,
420303,
420304,
},
["Golpe de cenizas"] = {
420306,
},
["Conversation Arrival Delay [DNT]"] = {
420317,
},
["Push conversation [DNT]"] = {
420318,
430690,
1256796,
1262275,
1262276,
1284611,
1284612,
},
["[DNT] Hallow - Phase Check - Foci Three"] = {
420319,
},
["Esparcimiento de fertilizante"] = {
420324,
420328,
},
["Ascuas goteantes"] = {
420326,
420331,
420332,
420339,
},
["[DNT] Plant Jokes - Set 1 - Random"] = {
420333,
},
["Reaparición periódica de enemigos"] = {
420338,
},
["[DNT] Tossing pineshrew"] = {
420341,
},
["Reflejo de humildad"] = {
420343,
},
["[DNT] Summon Pineshrew"] = {
420344,
},
["[DNT] Kill Credit Impact"] = {
420345,
},
["Espíritu Barbabronce"] = {
420349,
},
["[DNT] Kill Cultist"] = {
420354,
},
["Alaesquisto abrasador"] = {
420356,
},
["Vestimenta de renacimiento de Ashamane"] = {
420359,
},
["Bendiciones de renacimiento de Ashamane"] = {
420361,
},
["Exoesqueleto de saronita con telarañas"] = {
420362,
},
["[DNT] Summon Daughter"] = {
420364,
420523,
},
["Armamento de saronita con telarañas"] = {
420365,
},
["Llamas del Blasfemo de Nathreza"] = {
420366,
},
["Gujas del Blasfemo de Nathreza"] = {
420367,
},
["Aspecto del Vigía poseído"] = {
420368,
},
["Arsenal del Vigía poseído"] = {
420369,
},
["Joyas de la llamada seductora"] = {
420370,
},
["Instrumentos de la llamada seductora"] = {
420371,
},
["Trofeos del campeón salvaje"] = {
420372,
},
["Agresión del campeón salvaje"] = {
420373,
},
["Reapropiación corrosiva"] = {
420374,
420376,
421361,
},
["Blackened Bulb Visual"] = {
420375,
},
["Salva de bellotas"] = {
420377,
420382,
420446,
},
["Placeholder Advert"] = {
420383,
},
["[DNT] Hide World Effect"] = {
420384,
},
["[DNT] Summon Timeway Bunny"] = {
420386,
},
["[DNT] Timeway Bunny Time Tracker"] = {
420387,
},
["Bola de hielo"] = {
420388,
420390,
420392,
420393,
420414,
420423,
},
["Raging Inferno Max A FX Test"] = {
420394,
},
["Max A FX Test Raging Inferno Radial"] = {
420395,
},
["[DNT] Spreading Knowledge - Cancel"] = {
420396,
420400,
},
["[ETE]"] = {
420402,
},
["Putrefacción concentrada"] = {
420403,
},
["Max A Fx Test Raging Inferno Area Trigger No Decal"] = {
420404,
},
["Colisión de colagostada"] = {
420410,
420411,
420412,
420415,
420421,
420424,
420425,
421356,
421359,
421684,
428137,
428142,
},
["Max A Fx Test Raging Inferno Halp"] = {
420416,
},
["Piedra de hogar terránea del cavafosas"] = {
420418,
},
["Corte de nube"] = {
420419,
},
["Max A Shader Test Spell - Shader"] = {
420427,
},
["Manifestación de sombra"] = {
420428,
420430,
420478,
420480,
420485,
420487,
},
["Punzabedul"] = {
420441,
426403,
},
["Aluvión glacial"] = {
420442,
420444,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
},
["Piso corruptor"] = {
420457,
},
["Carámbano descendente"] = {
420468,
},
["Machaque de zarzas"] = {
420475,
420827,
422347,
422367,
422369,
},
["Maldición inimaginable"] = {
420488,
},
["Fisura subterránea"] = {
420490,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
},
["Sello de distorsión"] = {
420492,
},
["Engendrar despiadado"] = {
420494,
},
["Defendiendo a los druidas"] = {
420496,
},
["Invocar aros"] = {
420498,
},
["Pisotón ancestral"] = {
420500,
},
["Llamas cruzadas"] = {
420501,
},
["Emburbujado"] = {
420503,
424675,
430912,
1306837,
1307022,
},
["Area Trigger Visual [DNT]"] = {
420505,
453107,
},
["Llamarada rebosante"] = {
420509,
420528,
420533,
459937,
459938,
},
["Naturaleza verde"] = {
420511,
},
["Runa de succión"] = {
420512,
420514,
},
["Defendiendo anciano"] = {
420513,
},
["[DNT]Cancel Going Green"] = {
420515,
},
["Attacker Ping [DNT]"] = {
420516,
},
["Atavío de magíster de batalla"] = {
420520,
},
["Encantamiento de magíster de batalla"] = {
420521,
},
["[DNT] Maintain Summon Daughter"] = {
420522,
423542,
},
["Látigo confiable"] = {
420530,
421285,
433627,
450443,
},
["Ataque contra Nudorraíz"] = {
420534,
},
["Encarnación: lechúcico lunar"] = {
420540,
422080,
},
["Persecución abrasadora"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["Poder creciente del Sueño"] = {
420553,
},
["Inflorescencia"] = {
420557,
422615,
422819,
423195,
428112,
429087,
429127,
429150,
429178,
430524,
430525,
},
["Ataque contra Cirrocanto"] = {
420559,
},
["Ataque contra Ramantigua"] = {
420560,
},
["[DNT] Override Button"] = {
420562,
431694,
433685,
436795,
454571,
455217,
455372,
1235488,
1240538,
},
["[DNT] Collect Essence"] = {
420565,
},
["[DNT] Give 100 Stacks"] = {
420566,
},
["[DNT] Growth Beam on Soil"] = {
420567,
},
["[DNT] Shield Break"] = {
420568,
},
["Energizar a Ja'serah"] = {
420573,
},
["Energía inicial de Ja'serah"] = {
420574,
461582,
},
["Tótem druídico"] = {
420578,
},
["Escudo perfecto"] = {
420579,
459279,
},
["Cultivo fatal"] = {
420580,
421013,
421090,
421421,
422366,
422370,
426623,
426652,
427005,
},
["Succionar veneno"] = {
420581,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Create Area Trigger"] = {
420582,
},
["Botella de relámpagos"] = {
420585,
459274,
},
["Aura de relámpagos"] = {
420586,
},
["Marcado como objetivo del Tótem druídico."] = {
420587,
},
["Druidic Totem Drain Missile"] = {
420591,
424761,
},
["Escamas del acaparador de plata"] = {
420596,
},
["Tesoro del acaparador de plata"] = {
420597,
},
["Camuflaje del guerrero zancacuernos"] = {
420598,
},
["Preferencia del guerrero zancacuernos"] = {
420599,
},
["Inminencia del ejecutor de Krag'wa"] = {
420600,
},
["Herramientas del ejecutor de Krag'wa"] = {
420601,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["Mordedura imbuida de energía vil"] = {
420613,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["Ceguera entrópica"] = {
420615,
},
["Bálsamo purificador"] = {
420616,
421380,
433620,
434854,
434855,
452552,
452566,
457730,
},
["Tirón esmeralda"] = {
420617,
425413,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Play Scene"] = {
420621,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Scene Complete (SMART)"] = {
420622,
},
["Turboescamas"] = {
420624,
},
["Menú raro K"] = {
420627,
},
["Menú épico K"] = {
420628,
},
["Menú común K"] = {
420629,
},
["Limpieza K"] = {
420631,
432379,
},
["[DNT] Time Rift Boss Kill Credit to Taplist"] = {
420632,
420635,
},
["[DNT] Time Rift Boss Kill Credit Cast Self"] = {
420633,
420634,
420636,
420637,
420638,
420639,
420640,
},
["Cancelar pellejo L"] = {
420641,
},
["Cierre L"] = {
420642,
},
["Cierre K"] = {
420643,
},
["Firehawk Breath [DNT]"] = {
420647,
},
["Colocar las notas de Eadward"] = {
420649,
},
["Poción pícara"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
420655,
},
["Trigger Treasure check"] = {
420658,
},
["Moldes escalofriantes"] = {
420659,
420665,
420676,
420677,
420918,
420919,
420949,
422119,
426011,
},
["Flor nociva"] = {
420671,
420701,
420713,
420714,
420715,
420722,
422130,
426402,
429119,
},
["Continuo"] = {
420672,
420846,
420849,
421430,
421431,
421473,
422413,
423375,
423670,
425337,
428465,
428786,
428929,
428936,
},
["Vientos de tornado"] = {
420679,
420680,
},
["Flores nocivas"] = {
420690,
},
["Cera derretida"] = {
420691,
420959,
420963,
421067,
},
["Vela ardiente"] = {
420694,
420894,
420913,
421152,
421153,
421156,
455881,
455884,
463576,
},
["Lanzar flama oscura"] = {
420696,
421145,
421146,
421250,
453278,
},
["Entromorfia"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["Resonancia entrópica"] = {
420700,
},
["Abandonar los Abismos"] = {
420703,
420706,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["[DNT] Conversation: Cancel All"] = {
420705,
},
["[DNT] 10.2.0 Mount Unlock - Stage 2 -> Stage 3 Tracking Quest Timer (SMART)"] = {
420707,
},
["Llamas solares"] = {
420712,
422693,
},
["[DNT] 10.2.0 Mount Unlock - Stage 3->4 Tracking Quest Timer"] = {
420717,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Scene Watch Complete"] = {
420720,
},
["[DNT] Teleport Near Horseman"] = {
420723,
420730,
},
["Fuego para auxiliar a las sombras, sombras para auxiliar al fuego"] = {
420724,
},
["Tormento sin fin"] = {
420726,
},
["Lanza de vainita"] = {
420727,
422631,
},
["Llamas consuntivas"] = {
420731,
463503,
463504,
},
["Pira insaciable"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["Feeris de fuego"] = {
420737,
},
["Carga inestable"] = {
420739,
464978,
},
["[DNT] Thomas Spawn-In Visual"] = {
420741,
},
["Summon Shandris"] = {
420747,
420748,
},
["[DNT] Summon Pet"] = {
420756,
427049,
427164,
427166,
},
["Limpieza L"] = {
420757,
432381,
},
["Borrascosa"] = {
420759,
},
["Polen del Cuidador del Sueño"] = {
420762,
},
["Menú común L"] = {
420763,
},
["Menú épico L"] = {
420764,
},
["Menú raro L"] = {
420765,
},
["Llamar a esporiélago"] = {
420777,
420778,
},
["Entrada a los Abismos"] = {
420779,
},
["Llegada a los Abismos"] = {
420780,
420786,
},
["Tormenta de magma"] = {
420782,
420788,
420789,
421754,
421757,
421759,
},
["Golpe lanzador"] = {
420797,
},
["Scenario Ready Prompt (DNT)"] = {
420800,
420801,
},
["Delves Arrival Debug"] = {
420809,
},
["Recuperando poder"] = {
420812,
},
["Mímico"] = {
420814,
},
["Furia de los kaldorei"] = {
420817,
},
["Influencia de Alamuerte"] = {
420821,
},
["Ventana de construcción: Colocar las notas de Eadward"] = {
420824,
},
["Aliados agrupados"] = {
420826,
420837,
420838,
420842,
420852,
},
["Machaque de puñotronco"] = {
420828,
424937,
},
["Llamas ondulantes"] = {
420833,
421207,
421228,
421264,
421269,
421284,
421286,
421441,
421443,
422105,
423148,
424342,
424361,
424362,
424363,
424364,
},
["Trance de ensueño"] = {
420834,
},
["[DNT] Push Ash's Recipe Book to Player"] = {
420835,
},
["Change Creature Display [DNT]"] = {
420839,
466139,
},
["Engendrar dragón feérico"] = {
420841,
},
["[DNT] Despawn Events"] = {
420844,
},
["Desfasaje inmaterial"] = {
420847,
433486,
447478,
447485,
447545,
456836,
},
["Llamar a somnobúho"] = {
420851,
},
["Jabalina venenosa"] = {
420856,
420857,
420858,
420859,
},
["Llamar a Alexstrasza"] = {
420864,
},
["Extra Action Button [DNT]"] = {
420865,
438579,
468747,
1246108,
1264206,
1265525,
1266484,
1279229,
1286481,
},
["Alexstrasza Dragon Breath [DNT]"] = {
420869,
},
["Play Scene FBB [DNT]"] = {
420870,
},
["Cleanup After Cutscene FBB [DNT]"] = {
420871,
},
["Cobardía de antárbol"] = {
420874,
},
["Summon Lilian"] = {
420880,
420887,
421845,
421846,
},
["Pisotón volcánico"] = {
420881,
420888,
},
["Azote grogui"] = {
420895,
},
["[DNT] Hide Suzannah and Thomas"] = {
420897,
},
["[DNT] Whelp Racing Tracking Aura"] = {
420905,
},
["Lluvia veridiana"] = {
420907,
420908,
420911,
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["Arrebato pulverizador"] = {
420921,
420925,
420942,
420945,
422570,
422581,
422752,
},
["Raíces reptantes"] = {
420923,
420924,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["Inundación de las Tierras de Fuego"] = {
420929,
420930,
420933,
420934,
420952,
421047,
421049,
421142,
422096,
},
["Trozo de cera"] = {
420932,
},
["[DNT] Nymue Effects"] = {
420936,
},
["[DNT] Cancel Summon Daughter"] = {
420943,
423541,
},
["Estallo"] = {
420944,
433830,
},
["Impacto atronador"] = {
420966,
},
["Brote creciente"] = {
420971,
420977,
423858,
424481,
424598,
425357,
429829,
429983,
430099,
430102,
430284,
},
["[DNT] Spawn Fearful Shade"] = {
420972,
420973,
},
["[DNT] Hallow - Phase Check - Fearful Crusader"] = {
420974,
},
["[DNT] Wisp Visibility"] = {
420980,
},
["In Tunnel [DNT]"] = {
420981,
},
["[DNT] Spawn Deception Shade"] = {
420982,
420983,
},
["[DNT] Hallow - Phase Check - Dathrohan"] = {
420984,
},
["[DNT] Spawn Guilt Shade"] = {
420985,
420987,
},
["[DNT] Hallow - Phase Check - Suzannah"] = {
420986,
},
["[DNT] 10.2 Legendary - Push Quest Starter"] = {
420991,
},
["[DNT] Summon Snaggle 1"] = {
420992,
},
["Ping Bunny [DNT]"] = {
420995,
422399,
424386,
},
["Ventana de construcción: Continuación de las notas de Eadward"] = {
420996,
420997,
421034,
421362,
421363,
421422,
421709,
},
["Exit Scenario [DNT]"] = {
420999,
427334,
},
["Flames [DNT]"] = {
421000,
421002,
421004,
},
["Flag Breadcrumb [DNT]"] = {
421003,
},
["Rabieta cascarrabias"] = {
421006,
421015,
421017,
421052,
421055,
421059,
421061,
421902,
},
["Zarpas agonizantes"] = {
421020,
421021,
421022,
},
["[DNT] Smoldering Bulb Cosmetic Visual"] = {
421025,
},
["Empuje de cubo"] = {
421028,
},
["Canción del dragón"] = {
421029,
421031,
421236,
421252,
421261,
423036,
426956,
427097,
427098,
},
["Llenando el cubo"] = {
421030,
},
["Final cautivador"] = {
421032,
423488,
},
["Cubo lleno"] = {
421033,
},
["Canalizar rayo de naturaleza"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["Calcinado por ascuas"] = {
421038,
425002,
},
["Carbón aplastante"] = {
421045,
421064,
421350,
421427,
425957,
426287,
},
["[DNT] Summon Podling"] = {
421056,
},
["BCT Fire [DNT]"] = {
421066,
},
["Hojas kaldorei de tradicionalista"] = {
421070,
},
["Channeling Fire From [DNT]"] = {
421073,
},
["[DNT] Kill Credit: Alexstrasza Nozdormu and Tyr"] = {
421074,
},
["[DNT] Summon Snaggle 2"] = {
421075,
},
["[DNT] Summon Snaggle 3"] = {
421076,
},
["[DNT] Dryad Daughter Spawn"] = {
421077,
},
["Infierno hirviente"] = {
421082,
},
["[DNT] Picked"] = {
421083,
421086,
421087,
},
["Invocar disco titánico"] = {
421085,
421101,
},
["[DNT] Kill Credit: Depart for HQ"] = {
421102,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["Drew Test Trigger"] = {
421105,
421106,
},
["Recuperación de artefacto eredar"] = {
421107,
},
["[DNT] Kill Credit: Speak to Tyr"] = {
421111,
421313,
},
["Ping Elemental for VO [DNT]"] = {
421112,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["Aportar I"] = {
421124,
421125,
421126,
},
["Figurine Color (DNT)"] = {
421128,
},
["Aportar J"] = {
421129,
421130,
421132,
},
["[DNT] Channeling"] = {
421131,
421143,
421171,
},
["Proc (Ataque)"] = {
421133,
},
["[DND] Proc (Kill)"] = {
421134,
},
["[DND] Transmurked"] = {
421135,
},
["[DND] Proc Kill VFX"] = {
421137,
},
["Aportar K"] = {
421139,
421144,
421157,
},
["Piedra de hogar de Medivh"] = {
421147,
},
["Aportar L"] = {
421150,
421151,
421154,
},
["Transmrgleado"] = {
421158,
425176,
},
["[DNT] Kill Credit: Speak to Travard"] = {
421160,
},
["[DND] Face 01"] = {
421161,
},
["[DND] Face 02"] = {
421165,
},
["[DND] Eye 01"] = {
421167,
},
["Menú raro M"] = {
421168,
},
["Menú épico M"] = {
421169,
},
["Menú común M"] = {
421170,
},
["[DND] Eye 02"] = {
421172,
},
["[DND] Head 01"] = {
421174,
},
["Amapola de burbujas sobrecrecida"] = {
421176,
},
["[DND] Accessory Selector"] = {
421178,
},
["Hechizo de secado"] = {
421182,
},
["Limpieza M"] = {
421186,
432382,
},
["Cierre M"] = {
421187,
},
["Cancelar pellejo M"] = {
421193,
},
["Aportar M"] = {
421194,
421195,
421198,
},
["[DND] Head 02"] = {
421196,
},
["[DND] Head 03"] = {
421199,
},
["[DND] Head 04"] = {
421200,
},
["[DND] Head 05"] = {
421201,
},
["[DND] Head 06"] = {
421202,
},
["[DND] Head 07"] = {
421203,
},
["[DNT] Fireball Cosmetic Aura"] = {
421204,
},
["[DNT] Firestorm Cosmetic Aura"] = {
421206,
},
["[DND] Head 08"] = {
421208,
},
["[DND] Head 09"] = {
421209,
},
["[DNT] Surging Bloom"] = {
421210,
},
["[DND] Head 10"] = {
421211,
},
["[DND] Head 11"] = {
421212,
},
["[DND] Head 12"] = {
421214,
},
["[DND] Head 13"] = {
421215,
},
["[DNT] Summon Clone"] = {
421217,
427302,
429720,
448595,
},
["[DNT] RC Mirror"] = {
421219,
427308,
429719,
448596,
1243498,
},
["Backup Krokuun Teleport [DNT]"] = {
421220,
},
["[DNT] Bubble Target Aura"] = {
421222,
},
["Fiery Ancient - Test Create Root"] = {
421223,
},
["Hochenblume sobrecrecida"] = {
421224,
},
["Trazando el circuito"] = {
421225,
},
["Saxifraga sobrecrecida"] = {
421226,
},
["Crispacorteza sobrecrecida"] = {
421227,
},
["Aro de carreras"] = {
421230,
},
["Valunei Letter Quest Push [DNT]"] = {
421231,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["Colocando paquete de provisiones"] = {
421234,
},
["Corredor de circuitos"] = {
421235,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Trazador de circuitos"] = {
421240,
},
["[DND] Head 14"] = {
421243,
},
["Depósito de serevita viviente"] = {
421244,
},
["Rugido somnoliento"] = {
421245,
421260,
},
["[DND] Head 15"] = {
421246,
},
["Depósito de draconio viviente"] = {
421247,
},
["[DND] Back 01"] = {
421253,
},
["Llave titánica de Tyr"] = {
421255,
},
["[DND] Back 02"] = {
421257,
},
["[DND] Back 03"] = {
421258,
},
["[DND] Eye 06"] = {
421259,
},
["[DNT]Clues Kill Credit"] = {
421263,
},
["[DND] Eye 07"] = {
421265,
},
["[DND] Eye 08"] = {
421266,
},
["[DND] Back 04"] = {
421267,
},
["[DND] Back 05"] = {
421272,
},
["[DND] Back 06"] = {
421273,
},
["Piqueta de flama oscura"] = {
421274,
421277,
421282,
421283,
422648,
},
["[DND] Eye 12"] = {
421275,
},
["Dejar de buscar Tierra en llamas"] = {
421278,
},
["Somnolencia vulnerable"] = {
421279,
},
["[DND] Eye 13"] = {
421287,
},
["[DND] Eye 14"] = {
421288,
},
["Cancel Scene [DNT]"] = {
421290,
1221431,
1266121,
},
["Scene Credit [DNT]"] = {
421291,
426324,
433275,
433527,
440711,
460652,
463951,
471032,
1224984,
1266498,
},
["Vegetación constrictora"] = {
421292,
421298,
421337,
},
["[DND] Face 03"] = {
421293,
},
["[DND] Face 04"] = {
421294,
},
["[DND] Face 05"] = {
421296,
},
["[DND] Face 06"] = {
421297,
},
["[DND] Face 07"] = {
421301,
},
["[DND] Face 08"] = {
421307,
},
["[DND] Face 09"] = {
421308,
},
["Excavate Dragon Bones [DNT]"] = {
421309,
},
["Arremetida de la Guardia de Tyr"] = {
421314,
},
["Fogonazo ardiente"] = {
421318,
421591,
429973,
},
["Tierra cinérea"] = {
421319,
421320,
421834,
423690,
423691,
},
["Mariposa"] = {
421321,
},
["Ceniza calcinante"] = {
421323,
421324,
421407,
421409,
},
["Llamada cinérea"] = {
421325,
421950,
421951,
422461,
},
["Lado izquierdo"] = {
421330,
425611,
},
["Lado derecho"] = {
421331,
425612,
},
["Armamentos despiertos"] = {
421340,
421341,
},
["Marca de la condenación"] = {
421343,
421429,
421450,
422048,
427969,
428036,
},
["Channeling Fire Missiles - Pylon 1 [ DNT]"] = {
421345,
},
["Destroy Communicator [DNT]"] = {
421349,
421353,
},
["[DNT] Check for Dragon"] = {
421358,
},
["Decoración atrapada en el tiempo"] = {
421364,
},
["Channeling Fire Missiles - Pylon 2 [ DNT]"] = {
421365,
},
["Channeling Fire Missiles - Master [ DNT]"] = {
421366,
},
["Deshilvanar"] = {
421368,
428623,
428625,
428631,
429655,
456571,
1264378,
1264379,
},
["Reliquia de Uldum"] = {
421376,
449326,
461281,
462761,
464467,
464802,
},
["Treinta metros de cuerda"] = {
421378,
423419,
433621,
},
["Channeling Fire Missiles - Pylon 3 [ DNT]"] = {
421379,
},
["Huevo épico de Brann"] = {
421382,
432647,
432648,
433907,
},
["Correa de mono"] = {
421387,
433402,
463413,
},
["Suministros de emergencia"] = {
421395,
432514,
432515,
433622,
433991,
464136,
},
["Arnés de batalla de Grifadin"] = {
421397,
433428,
433603,
},
["Burbujas de agua"] = {
421411,
},
["Primalist Attack [DNT]"] = {
421413,
},
["Recoger fruta"] = {
421414,
},
["Primalist Pyremancer Attack [DNT]"] = {
421417,
421418,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Fauces de sable"] = {
421432,
},
["Fel Beam [DNT]"] = {
421435,
},
["Ready2h"] = {
421444,
},
["Fel Smoke [DNT]"] = {
421445,
},
["Bendición de Mylune"] = {
421446,
},
["Marca de la llamarada"] = {
421454,
},
["Recuerdo del Fin de Ysera"] = {
421457,
},
["Recuerdo de Rechazo de la Ofrenda de poder"] = {
421458,
},
["Recuerdo del Reino de tormento"] = {
421459,
},
["Recuerdo del Trato de Bwonsamdi"] = {
421460,
},
["Atrapado en cenizas"] = {
421463,
426739,
426743,
426746,
426777,
426781,
427306,
427529,
427530,
427531,
427535,
427536,
427538,
427539,
427541,
427542,
427543,
},
["Recuerdo de Revendreth"] = {
421464,
},
["Recuerdo de Ardenweald"] = {
421465,
},
["Recuerdo de Raszageth y Alexstrasza"] = {
421466,
},
["Recuerdo de Secretos del Confín"] = {
421468,
},
["Channeling Fire Missiles - Generic Pylon [ DNT]"] = {
421471,
},
["Barrera floreciente"] = {
421474,
423369,
429762,
1249031,
1260796,
},
["Probabilidad de invocación"] = {
421481,
421578,
},
["Espectro perturbado"] = {
421482,
433033,
},
["[DNT] Quest Complete: Send Letter"] = {
421483,
},
["Trabajo"] = {
421496,
421499,
},
["[DNT]RTC Kill Credit"] = {
421503,
465548,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Tirando de la cuerda"] = {
421505,
421507,
421514,
421517,
421518,
421537,
421538,
},
["Rope Pulling A Cancel"] = {
421511,
421521,
},
["Tirar de la cuerda A"] = {
421512,
},
["Pequeño Maggz"] = {
421516,
},
["[DNT] Triflesnatcher's Bounty"] = {
421519,
421559,
421574,
421620,
},
["Tirar de la cuerda B"] = {
421520,
},
["Suelo ardiente"] = {
421527,
421532,
425604,
427999,
},
["Transition Info Dummy"] = {
421528,
},
["[DNT] Kill Credit: Area Trigger Entered"] = {
421534,
},
["[DNT] Kill Credit: RTC Viewed"] = {
421536,
},
["Tirar de la cuerda C"] = {
421542,
},
["Tirar de la cuerda D"] = {
421546,
},
["Tirar de la cuerda E"] = {
421547,
},
["Tirar de la cuerda F"] = {
421548,
},
["[DNT] Area Trigger: Stand Here"] = {
421552,
},
["Obtener pista jugosa"] = {
421553,
421555,
421589,
421590,
},
["Observar la ceremonia"] = {
421556,
421573,
},
["Barrera milagrosa"] = {
421557,
421676,
},
["Coagulación de sueños"] = {
421562,
},
["Portal primalista"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["Sofocación humeante"] = {
421594,
423787,
423807,
423814,
423834,
423838,
},
["On Proc - Trigger Emote by SD0"] = {
421595,
},
["Vial de agua de la poza de luna"] = {
421601,
421612,
422282,
422283,
422298,
422299,
422314,
422315,
426003,
426004,
},
["Encarnación: Búho de la Llama"] = {
421603,
425582,
427654,
},
["Participación en el calor de la batalla"] = {
421604,
},
["Victoria en el calor de la batalla"] = {
421605,
},
["10FX - Raid3 - KeeperOfFlame - Ash Shader"] = {
421607,
},
["Vómito volcánico"] = {
421613,
421614,
421615,
421616,
421847,
421848,
421849,
},
["Cenizas de flama oscura"] = {
421622,
},
["Aluvión prendemechas"] = {
421627,
421631,
421637,
421638,
421817,
422759,
},
["[DNT]Lord Banehollow Healing Increase"] = {
421629,
},
["¿Recolección de hierbas...?"] = {
421632,
421818,
422040,
422042,
422043,
422044,
422045,
422046,
},
["[DNT]Frost Ground State"] = {
421634,
},
["Copa de Kalimdor"] = {
421640,
},
["Marca de Brasaescara"] = {
421643,
},
["Sombrero de brebajeje"] = {
421645,
},
["Cera maldita"] = {
421648,
421653,
422079,
422087,
422088,
},
["Sombrero de draco salvaje"] = {
421649,
},
["Sombrero de velocidraco"] = {
421650,
},
["Sombrero de protodraco"] = {
421651,
},
["Sombrero de dracorreptante"] = {
421652,
},
["Viento fuerte"] = {
421654,
},
["Turbulencia gigante"] = {
421655,
},
["Herida cauterizante"] = {
421656,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Tributo del enviado"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["Cebo ígneo"] = {
421664,
421816,
421842,
421844,
422162,
422163,
423039,
423693,
460839,
},
["Quiebrarrocas"] = {
421665,
422245,
422246,
},
["Conjunto: Adorno de protector kaldorei"] = {
421666,
},
["Encender"] = {
421668,
},
["Sombrero de arqueólogo"] = {
421670,
421673,
},
["Furia de la serpiente"] = {
421671,
421672,
1285834,
1285836,
1297367,
1301161,
1305620,
1305621,
1305624,
1305680,
},
["Vértebras ardientes"] = {
421674,
421675,
},
["Colocando disco"] = {
421677,
},
["Debatir segundo plan"] = {
421678,
},
["Moldeador de oleada onírica"] = {
421679,
422680,
},
["Escape en portal del tiempo de Elisande"] = {
421680,
},
["Ventana de construcción: Bandeja de fiesta portátil"] = {
421681,
},
["[DNT] Dummy Nuke"] = {
421682,
458682,
},
["[DNT] World Quest Unlock"] = {
421687,
},
["[DNT] \"The Voice of Thunder\" Backup Credit"] = {
421690,
},
["Espíritu de coordinación"] = {
421691,
},
["Grifo tormenta balancín"] = {
421692,
},
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["Ira de la serpiente"] = {
421702,
421703,
421705,
},
["[ph] Root Fire Explosion"] = {
421704,
},
["Consejo Esmeralda"] = {
421713,
421748,
},
["Amirdrassil arde"] = {
421741,
425231,
425232,
429870,
429871,
429872,
},
["Escupitajo de magma volátil"] = {
421746,
421747,
421749,
},
["Analizando disco"] = {
421750,
},
["[DNT] Adamanthia Defeated"] = {
421751,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel Analysis"] = {
421768,
},
["Dummy Ping [DNT]"] = {
421769,
433147,
433235,
464855,
465287,
465351,
466682,
1224568,
1227141,
1246716,
1256740,
1281435,
},
["Recientemente cuidada"] = {
421771,
},
["[DNT] Ceremony: Create Trigger Aura"] = {
421774,
},
["Escupitajo destellante"] = {
421777,
421778,
},
["Con los loa"] = {
421781,
},
["Idioma terráneo"] = {
421782,
},
["Fauna frenética"] = {
421784,
},
["Subyugación de llama de las sombras"] = {
421785,
424916,
425257,
},
["Terreno seguro"] = {
421791,
},
["[DNT] Combat: In Combat"] = {
421804,
},
["Viaja con Lukou"] = {
421812,
431852,
},
["[DNT]Defector Camp Ping Vyranoth and Buri"] = {
421813,
},
["Ola de agua"] = {
421814,
},
["¡Sobrecalentado!"] = {
421819,
},
["Arsenal: Alijo de armas cósmicas"] = {
421823,
},
["Arbustos"] = {
421837,
421877,
},
["Florecimiento volátil"] = {
421838,
},
["Agonía desarraigada"] = {
421840,
424734,
425083,
430324,
},
["Regadera encantada"] = {
421843,
},
["Carga galopante"] = {
421851,
421852,
},
["[DNT] Flame Teleport"] = {
421853,
},
["Calor de la batalla - Equipo púrpura"] = {
421854,
},
["Calor de la batalla - Equipo oro"] = {
421855,
},
["[Test] Guardian Summon Dismiss"] = {
421856,
},
["Esencia en ignición"] = {
421858,
421859,
},
["Viaja a Bambala"] = {
421861,
},
["[DNT]Buri and Vyranoth End of Convo Trigger"] = {
421866,
},
["Overgrown Bubble Poppy Visual"] = {
421868,
},
["Calor de la batalla - Arranque mecánico"] = {
421872,
},
["¡Llamar armas!"] = {
421875,
425348,
425349,
425350,
425352,
425354,
425355,
425356,
445629,
},
["Nightmare [DNT]"] = {
421878,
},
["Cancel Cast on Rider [DNT]"] = {
421880,
},
["Crystal Spawns [DNT]"] = {
421881,
},
["Crystal Despawns [DNT]"] = {
421882,
},
["Vendaval esmeralda"] = {
421884,
426511,
},
["Lilian guardian trigger"] = {
421885,
},
["Manantiales burbujeantes"] = {
421888,
421893,
421897,
},
["Cristal de enfoque titánico"] = {
421889,
},
["Hand Fel [DNT]"] = {
421890,
},
["Llave del bloque titánico"] = {
421891,
},
["Cubo de energía titánica"] = {
421892,
},
["Condensador titánico grande"] = {
421894,
},
["Cosmetic - Path of Cenarius"] = {
421896,
},
["Pestilencia llameante"] = {
421898,
421956,
421960,
421962,
425366,
425506,
427163,
427165,
429982,
},
["Viaje a Zul'Gurub"] = {
421900,
},
["[DNT]Wake Furbolg"] = {
421905,
},
["Ráfaga extintora"] = {
421910,
422407,
422480,
422700,
423080,
423573,
429113,
1218321,
},
["Burbujas persistentes"] = {
421911,
427707,
461106,
},
["Overgrown Hochenblume Visual"] = {
421917,
},
["Overgrown Saxifrage Visual"] = {
421918,
},
["Overgrown Writhebark Visual"] = {
421919,
},
["Disfraz de Merithra totalmente auténtico"] = {
421920,
},
["Crystal Trail [DNT]"] = {
421921,
},
["Cancel Convos [DNT]"] = {
421926,
471037,
1221792,
},
["Viaje a las Islas del Eco"] = {
421927,
},
["Pluma abrasadora"] = {
421928,
421929,
424053,
424054,
424138,
},
["Penacho abrasador"] = {
421930,
421939,
424052,
},
["Árbol llameante"] = {
421933,
422324,
422325,
424089,
},
["Orbes de llama de las sombras"] = {
421937,
421942,
430417,
},
["Llama de las sombras condensada"] = {
421940,
425485,
429931,
429933,
431975,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["[DNT]Create Edge"] = {
421945,
},
["[DNT]Create Flame Walls"] = {
421946,
},
["Aiding the Accord - Dreamsurge - Quest Complete [DNT]"] = {
421947,
},
["Marcar dragón"] = {
421949,
},
["¡Flama oscura!"] = {
421953,
425956,
425960,
426008,
},
["[DNT] Druid Energy Controller"] = {
421955,
},
["Invocar a Yvelyn"] = {
421959,
421963,
},
["[DNT] Forcecast Resolve"] = {
421964,
},
["Ride Mole Cosmetic Aura"] = {
421966,
},
["[DNT] Aura Removed"] = {
421967,
},
["Salpicón cáustico"] = {
421975,
421976,
421979,
},
["Llama mortal"] = {
421978,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Floración contaminada"] = {
421981,
421986,
},
["Explosión de la naturaleza"] = {
421982,
421985,
422078,
},
["Llama de las sombras concentrada"] = {
421984,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["Don de la venganza osuna"] = {
421990,
434257,
},
["Kill Credit: Plushy Lasher"] = {
421991,
},
["Represalia osuna"] = {
421996,
},
["[DNT] Conversation Start Spell (RRN)"] = {
421997,
1270431,
1284753,
1284754,
},
["Avatar de ceniza"] = {
421998,
},
["Medidor de brebaje"] = {
421999,
},
["Recuerdo de la Batalla por Shattrath"] = {
422001,
},
["UNUSED Dummy Ping to Bunny [DNT]"] = {
422002,
},
["[DNT] Olivia Test Scenario - Join Scenario"] = {
422003,
},
["Recuerdo de Thrall contra Garrosh"] = {
422004,
},
["Recuerdo del final de la Alianza en Costa Quebrada"] = {
422005,
},
["Recuerdo del final de la Horda en Costa Quebrada"] = {
422006,
},
["Recuerdo del final de Antorus"] = {
422007,
},
["Poniendo sombrero sigilosamente"] = {
422008,
},
["[DNT] Olivia Test Scenario - Exit Scenario"] = {
422009,
},
["Recuerdo del Terror de Costa Oscura"] = {
422010,
},
["Recuerdo de Expiación"] = {
422011,
},
["Memoria de las visiones de N'Zoth"] = {
422014,
},
["Furia de Urctos"] = {
422016,
434251,
},
["Waxbeard/Mole Copy Damage Aura [DNT]"] = {
422019,
426098,
},
["Tierra agostada por las sombras"] = {
422023,
},
["Espíritus de los kaldorei"] = {
422024,
422029,
422032,
428366,
431392,
431394,
431886,
},
["Grito de tortura"] = {
422026,
},
["Fallecimiento"] = {
422030,
427645,
427646,
},
["Furia interior"] = {
422033,
},
["Apply Aura: Carry Chest"] = {
422035,
},
["Espíritu onírico angustiado"] = {
422036,
},
["Cuchillada de llama de las sombras"] = {
422039,
424791,
429753,
},
["[DNT]Finish Lethka Vyranoth RP"] = {
422041,
},
["Apply Aura: Carry (Not displayed) Chest"] = {
422047,
},
["[DNT]Night elf transform"] = {
422049,
},
["[DNT] Conversation Start Spell and Give Kill Credit(RRN)"] = {
422050,
},
["Espinas sombrías"] = {
422053,
422464,
422466,
},
["Invocación de sombras"] = {
422054,
},
["Volcoross"] = {
422056,
},
["Portador del caos"] = {
422057,
},
["[DNT] Summon Dream"] = {
422058,
},
["Iniciador de teletransporte"] = {
422059,
},
["Carga del tejedor"] = {
422066,
426519,
427721,
427722,
},
["Transformación de Yvelyn"] = {
422068,
422069,
},
["[DNT] Aura: Block Interaction"] = {
422073,
},
["Sorbete de aguardiente libre de azúcar"] = {
422075,
},
["Esqueje abrasador"] = {
422081,
422083,
426566,
},
["[DNT] Aura: Cancel Block Interaction"] = {
422082,
},
["Mar hirviente"] = {
422085,
422086,
},
["[DNT] Council of Dreams"] = {
422089,
422099,
422100,
},
["Flora violenta"] = {
422102,
422136,
423856,
423857,
423864,
424329,
424477,
424936,
424940,
},
["Crisol de serpiente"] = {
422104,
423759,
424102,
429278,
430358,
432363,
},
["Summon Nightmare [DNT]"] = {
422107,
},
["Atormentado por Pesadilla"] = {
422108,
422109,
},
["Infernocalipsis"] = {
422110,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["Encarnación: árbol de la Llama"] = {
422115,
422120,
},
["Aluvión de llamas"] = {
422117,
470177,
},
["[DNT] Missile: Player Ping"] = {
422118,
},
["[DNT] enbiggen"] = {
422121,
},
["Maldecido por Mueh'zala"] = {
422124,
},
["Ayudante del camino"] = {
422126,
},
["[DNT] Mod Phase Shift"] = {
422127,
453045,
464644,
},
["Romuul Working [DNT]"] = {
422128,
},
["Living Serevite Visual"] = {
422129,
},
["[DNT] Spriggan Reveal"] = {
422132,
},
["¿Minería...?"] = {
422133,
422134,
422153,
422154,
423210,
},
["Belor'relos, el clamasol"] = {
422141,
},
["Reclutar elemental"] = {
422145,
422236,
},
["Vorágine solar"] = {
422146,
425417,
},
["Reparar los fuelles"] = {
422148,
},
["[DND] Proc Kill Summon"] = {
422149,
},
["[DNT] Private Conversation"] = {
422151,
422214,
422239,
422240,
459564,
459807,
460028,
},
["[DND] Clean Up"] = {
422155,
},
["Living Draconium Visual"] = {
422160,
},
["Depositando ingrediente"] = {
422164,
422418,
422431,
422433,
422434,
422435,
},
["[ph] Activate Lashers"] = {
422165,
425061,
},
["[DND] Player was killed proc"] = {
422166,
},
["Despawning"] = {
422168,
},
["¡Rgl! ¡Rgl!"] = {
422170,
},
["Semilla de vida"] = {
422173,
422184,
426389,
426393,
426394,
426399,
426441,
426517,
426536,
426696,
},
["Assistant Archaeologist Name Override [DNT]"] = {
422180,
},
["Agarrar semilla"] = {
422181,
422456,
426543,
},
["¡Abrumado por la responsabilidad!"] = {
422182,
},
["Step 3: Spawn Elites [DNT]"] = {
422186,
429290,
429292,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["[DNT] Boss Emote - Rain Bubble"] = {
422196,
},
["Talthonei Susurroceniza"] = {
422213,
422217,
},
["Celebrant Reaction [DNT]"] = {
422223,
},
["Utilería: Gafas"] = {
422224,
},
["[DNT] Movement"] = {
422225,
423832,
},
["Molde de arma"] = {
422226,
},
["Ola de llama de las sombras"] = {
422227,
422228,
422229,
},
["Golpe cristalino"] = {
422233,
},
["Kill Credit: Forging 3"] = {
422235,
},
["Kill Credit: Forging 2"] = {
422237,
},
["Kill Credit: Forging 1"] = {
422238,
},
["Golpe de cincel"] = {
422241,
},
["Añadir perdigones rojos polvorientos"] = {
422248,
422252,
},
["Teletransporte experimental"] = {
422251,
422253,
},
["Añadir flujo ígneo"] = {
422254,
422255,
},
["Cosmetic - Holding Relic"] = {
422256,
},
["[DND] Player got a kill"] = {
422257,
},
["[DNT] Completion: Lysander Leaves"] = {
422259,
},
["[DNT] Don't Tread on Me"] = {
422262,
},
["Impacto de llama de las sombras"] = {
422264,
},
["Raíces ardientes"] = {
422276,
422320,
422321,
422322,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Piedra de hogar de la llama"] = {
422284,
},
["[DNT] Area Trigger: Eligible for Conversation"] = {
422286,
},
["[DNT] Cancel Shadows Curse Visual"] = {
422292,
},
["Sobrecargar hierba sobrecrecida"] = {
422293,
},
["Vehículo amorfo - Viaje"] = {
422296,
},
["Bandolera de filos retorcidos"] = {
422297,
},
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["Espíritu onírico enfurecido"] = {
422301,
},
["Sosteniendo raíz naranja"] = {
422304,
422391,
},
["Vehículo amorfo - Viaje forzado"] = {
422307,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["Hongo en llamas"] = {
422323,
423260,
423264,
424576,
424577,
424578,
424662,
},
["Guía de Erden"] = {
422326,
423317,
},
["Guía de Lydiara"] = {
422327,
424303,
},
["Guía de Shalasar"] = {
422328,
424317,
},
["Limpia las auras del Maestro artesano"] = {
422329,
},
["Empuñadura de brilloesporas de Erden"] = {
422330,
},
["Chispa de ignición"] = {
422331,
422332,
},
["Guía de Erden: Eliminar"] = {
422335,
},
["Guía de Shalasar: Eliminar"] = {
422336,
},
["Runa de vinculación de Lydiara."] = {
422337,
},
["Vitela sapiencial de Shalasar"] = {
422338,
},
["Guía de Lydiara: Eliminar"] = {
422340,
},
["[DNT] Conversation: Start 001"] = {
422341,
},
["[DNT] Conversation: Start 002"] = {
422342,
},
["[DNT] Conversation: Start 003"] = {
422343,
},
["[DNT] Conversation: Start 004"] = {
422344,
},
["[DNT] Conversation: Start 005"] = {
422345,
},
["[DNT] Conversation: Start 006"] = {
422346,
},
["Tormenta de furia"] = {
422352,
443725,
},
["Scorched [DNT]"] = {
422363,
422364,
},
["Latigazo de dragones"] = {
422365,
},
["Reposo de la luna"] = {
422371,
424424,
},
["Acicalar"] = {
422372,
423225,
},
["Mantillo tóxico"] = {
422373,
424970,
},
["Dragón feérico"] = {
422374,
},
["Explosión de feeris"] = {
422375,
},
["Marca de Vyranoth"] = {
422377,
},
["Impulso en esporas"] = {
422379,
},
["[DNT] Fearful Shade Conversation"] = {
422383,
},
["Cancel Stealth [DNT]"] = {
422384,
},
["[DNT] Deception Shade Conversation"] = {
422385,
},
["[DNT] Guilt Shade Conversation"] = {
422386,
},
["Raíces cinéreas"] = {
422389,
422451,
422452,
422459,
},
["[DNT]Cancel Mark of Vyranoth"] = {
422422,
},
["Sosteniendo vegetales silvestres"] = {
422423,
422425,
},
["Sosteniendo melón rubiescama"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["Conjunto: Ropajes de Campeón de los Renegados"] = {
422437,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["Rama del anciano atormentado"] = {
422440,
},
["Raíces del anciano atormentado"] = {
422441,
425515,
425551,
425570,
425643,
425644,
425645,
},
["Dummy Aura - rare elite greedy gessie is active [DNT]"] = {
422442,
},
["Desenfreno botánico"] = {
422443,
422444,
422445,
422448,
},
["Antárbol cinéreo"] = {
422450,
},
["[DNT]Instant Kill adds"] = {
422455,
},
["Corazón de Amirdrassil"] = {
422457,
425227,
425228,
425229,
425230,
426254,
426292,
429375,
},
["Corazón ardiente"] = {
422458,
1264650,
1283067,
},
["Contribuyente de Oleada onírica"] = {
422460,
},
["[DNT] Dream Channel"] = {
422463,
},
["[DNT] Conversation: Heard Spawn Conversation"] = {
422467,
},
["[DNT] Wall of Flame"] = {
422474,
},
["Preparando remedio"] = {
422476,
},
["Marca de sello cataclísmica"] = {
422479,
},
["Armaduronte glauco"] = {
422486,
},
["[DNT]Instant Kill adds self"] = {
422489,
},
["[DNT] Override Display"] = {
422490,
422492,
422493,
},
["Anciano ígneo"] = {
422491,
422494,
424313,
},
["10.1.5 Secrets - Influencer - Toast - Found Clue"] = {
422506,
},
["10.1.5 Secrets - Influencer - Fireworks"] = {
422507,
},
["[DNT]Dummy Nuke"] = {
422508,
},
["Pluma potenciada"] = {
422509,
422510,
424372,
425095,
425646,
427651,
428629,
},
["10.1.5 Secrets - Influencer - Fireworks Area"] = {
422511,
},
["10.1.5 Secrets - Influencer -Camera"] = {
422512,
},
["10.1.5 Secrets - Influencer - Camera Pan"] = {
422513,
},
["10.1.5 Secrets - Influencer - Camera Pan Force Cast"] = {
422514,
},
["10.1.5 Secrets - Influencer - Camera Pan2"] = {
422515,
},
["Devastación de llama de las sombras"] = {
422516,
422524,
422525,
422526,
429956,
432388,
432389,
},
["Núcleo pulsante"] = {
422517,
422523,
},
["Tormenta de fuego mayor"] = {
422518,
422519,
422520,
422522,
},
["Los grandes dragones"] = {
422521,
430433,
430435,
430436,
430437,
430438,
430439,
430440,
430953,
},
["Drenar luz"] = {
422541,
422692,
427176,
439010,
},
["Aumenta un % la evasión de daño recibido"] = {
422544,
},
["[DNT] Boom"] = {
422545,
},
["Campo de descomposición"] = {
422550,
453506,
},
["[DNT] Override Name: Warden Commander"] = {
422551,
},
["[DNT] Override Name: Warden Initiate"] = {
422552,
},
["[DNT] Override Name: Novice Darnassian Mage"] = {
422553,
},
["Conjunto: Hologafas calibradas cromáticamente"] = {
422554,
},
["Sky Change [DNT]"] = {
422555,
},
["Conjunto: Matasombras bio-óptico calibrado cromáticamente"] = {
422556,
},
["Conjunto: Armadura de retina calibrada cromáticamente"] = {
422557,
},
["Alienta la misión de componente"] = {
422561,
422674,
},
["Comemuertos"] = {
422564,
422628,
457535,
457536,
457537,
},
["Quest Launch - A Passed Torch"] = {
422569,
},
["[DNT] Scorching Slash"] = {
422576,
},
["Secuela abrasadora"] = {
422577,
422578,
},
["Conjunto: Cañones craneales calibrados cromáticamente"] = {
422579,
},
["Conjunto: Anteojos ectoplásmicos calibrados cromáticamente"] = {
422580,
},
["Semilla de la formación"] = {
422582,
422590,
422637,
422638,
426695,
426699,
427653,
},
["Potenciación de fuerza de vida"] = {
422584,
426701,
},
["Tomar notas"] = {
422585,
422586,
422587,
422591,
422593,
422670,
422671,
422672,
422787,
422788,
422789,
422790,
422791,
422792,
1218459,
},
["[DNT] Conversation: Start A2/S2"] = {
422592,
},
["[DNT] Cosmetic: Lysander Idle"] = {
422599,
},
["<DNT>"] = {
422602,
463086,
463129,
463131,
463132,
463136,
463138,
463140,
463156,
463157,
463158,
463613,
464398,
466902,
467852,
468121,
468123,
471523,
1223527,
1223574,
1223672,
1224014,
1224354,
1224511,
1224561,
1225186,
1225601,
1245538,
1270924,
1271483,
1298995,
1302978,
1306863,
1306864,
1307209,
1308842,
1308847,
1309257,
1309368,
1309893,
1309895,
1309896,
},
["Barrera de fuerza de vida"] = {
422605,
},
["[DNT] Shadow Hold: Conversation 001"] = {
422618,
},
["[DNT] Shadow Hold: Conversation 002"] = {
422625,
},
["[DNT] Shadow Hold: Conversation 003"] = {
422626,
},
["[DNT] Shadow Hold: Conversation 004"] = {
422627,
},
["[DNT] Shadow Hold: Conversation 005"] = {
422629,
},
["[DNT] Shadow Hold: Conversation 006"] = {
422630,
},
["Summon Cloud [DNT]"] = {
422636,
},
["Transportando las nubes"] = {
422642,
},
["[DNT] Abandon: Interrupt Conversation"] = {
422646,
},
["Corte agostador"] = {
422649,
},
["Corazón colérico corrompido"] = {
422652,
},
["Más calor"] = {
422653,
422654,
},
["Conjunto: Ropajes de jinete de la tormenta"] = {
422666,
},
["Alienta la misión de componente de encantamiento"] = {
422675,
},
["Dummy Close Spell"] = {
422676,
},
["Arremeter contra parásito agostado"] = {
422677,
422678,
},
["[DNT] Override Weapon"] = {
422679,
},
["Armas rudimentarias"] = {
422682,
425555,
425565,
443694,
},
["Llama arrasadora"] = {
422685,
},
["Niebla soñolienta"] = {
422686,
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["Géiseres de lava"] = {
422691,
422742,
422823,
},
["Transferir orbe de poder"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
},
["Arrojar magma"] = {
422699,
},
["Release [DNT]"] = {
422705,
},
["Espíritu onírico purificado"] = {
422706,
425521,
},
["[DNT]Liang Test Spell 3"] = {
422712,
},
["Liberar espíritu onírico"] = {
422713,
},
["Pisotón de magma"] = {
422717,
422720,
},
["Florecimiento radial"] = {
422721,
425370,
426848,
430309,
430311,
430312,
},
["Conjunto: Ropajes de jinete de la tormenta atronador"] = {
422722,
},
["Ataque de combinación"] = {
422734,
422735,
422745,
422782,
422801,
422804,
422808,
422814,
422816,
422817,
},
["Teletransporte a la escena"] = {
422736,
423053,
},
["Forzar el escape de todos los kóbolds"] = {
422738,
},
["Combinar restos de elementales"] = {
422739,
},
["Power Collector - Area Trigger"] = {
422740,
},
["Instakill Rider [DNT]"] = {
422741,
},
["Contador de coleccionista de bolas de energía"] = {
422743,
},
["[DNT] Olivia Test Scenario - Contribution Tracker"] = {
422744,
},
["Druid Feral 10.2 Class Set 2pc"] = {
422747,
},
["Druid Feral 10.2 Class Set 4pc"] = {
422748,
},
["Ira de la llama de las sombras"] = {
422750,
425703,
},
["Frenesí humeante"] = {
422751,
},
["[DNT] Olivia Test Scenario Aura - Corpse Catcher Teleport"] = {
422753,
},
["[DNT] Immunity"] = {
422761,
425063,
1240065,
1249664,
},
["Tormento tajante"] = {
422798,
430172,
},
["Tormento cortante"] = {
422799,
},
["Tormento desollador"] = {
422800,
426527,
426534,
},
["Sobrecargar depósito viviente"] = {
422809,
},
["Notas recopiladas"] = {
422818,
},
["Push Shard [DNT]"] = {
422822,
},
["[DNT]Dismount"] = {
422827,
},
["Propagación de fuego salvaje"] = {
422832,
},
["Spreading Fire [ DNT]"] = {
422833,
},
["[DNT] Target Guardian"] = {
422834,
422888,
},
["(DNT) Kill Credit - Cave Scuttler"] = {
422835,
},
["Escamas ardientes"] = {
422836,
423704,
423705,
},
["Rugido apocalíptico"] = {
422837,
422839,
},
["Aprender fórmula legendaria: Peletería"] = {
422838,
},
["Champiñón sano"] = {
422840,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
},
["Champiñón de maestría"] = {
422842,
},
["Champiñón de celeridad"] = {
422843,
},
["Nivel de objeto"] = {
422844,
},
["[DNT] KC: Felflame Brazier"] = {
422845,
},
["Barrier Channel: Fire Missiles 2. [DNT]"] = {
422846,
},
["Barrier Channel: Fire Missiles [DNT]"] = {
422847,
},
["Fire Missiles [DNT]"] = {
422848,
422931,
},
["[DNT]Fire Missiles 1"] = {
422849,
},
["Death Knight Blood 10.2 Class Set 2pc"] = {
422850,
},
["Death Knight Blood 10.2 Class Set 4pc"] = {
422851,
},
["Death Knight Frost 10.2 Class Set 2pc"] = {
422852,
},
["Death Knight Frost 10.2 Class Set 4pc"] = {
422853,
424350,
},
["Death Knight Unholy 10.2 Class Set 2pc"] = {
422854,
},
["Death Knight Unholy 10.2 Class Set 4pc"] = {
422855,
},
["Demon Hunter Havoc 10.2 Class Set 2pc"] = {
422857,
},
["Distintivo esmeralda de la amistad de Pip"] = {
422858,
},
["Demon Hunter Havoc 10.2 Class Set 4pc"] = {
422859,
},
["Demon Hunter Vengeance 10.2 Class Set 2pc"] = {
422860,
},
["Demon Hunter Vengeance 10.2 Class Set 4pc"] = {
422861,
},
["Druid Balance 10.2 Class Set 2pc"] = {
422862,
},
["Druid Balance 10.2 Class Set 4pc"] = {
422863,
},
["Druid Guardian 10.2 Class Set 2pc"] = {
422864,
},
["Druid Guardian 10.2 Class Set 4pc"] = {
422865,
},
["Druid Restoration 10.2 Class Set 2pc"] = {
422866,
},
["Druid Restoration 10.2 Class Set 4pc"] = {
422867,
},
["Evoker Augmentation 10.2 Class Set 2pc"] = {
422868,
},
["Evoker Augmentation 10.2 Class Set 4pc"] = {
422869,
},
["Evoker Devastation 10.2 Class Set 2pc"] = {
422870,
},
["Evoker Devastation 10.2 Class Set 4pc"] = {
422871,
},
["Evoker Preservation 10.2 Class Set 2pc"] = {
422872,
},
["Evoker Preservation 10.2 Class Set 4pc"] = {
422873,
},
["Hunter Beast Mastery 10.2 Class Set 2pc"] = {
422874,
},
["Hunter Beast Mastery 10.2 Class Set 4pc"] = {
422875,
},
["Hunter Marksmanship 10.2 Class Set 2pc"] = {
422876,
431168,
},
["Hunter Marksmanship 10.2 Class Set 4pc"] = {
422877,
431172,
},
["Hunter Survival 10.2 Class Set 2pc"] = {
422878,
},
["Hunter Survival 10.2 Class Set 4pc"] = {
422879,
},
["Mage Arcane 10.2 Class Set 2pc"] = {
422880,
},
["Mage Arcane 10.2 Class Set 4pc"] = {
422881,
},
["Mage Fire 10.2 Class Set 2pc"] = {
422882,
},
["Mage Fire 10.2 Class Set 4pc"] = {
422883,
424289,
},
["Mage Frost 10.2 Class Set 2pc"] = {
422884,
},
["Mage Frost 10.2 Class Set 4pc"] = {
422885,
},
["Monk Brewmaster 10.2 Class Set 2pc"] = {
422886,
},
["Monk Brewmaster 10.2 Class Set 4pc"] = {
422887,
},
["Monk Mistweaver 10.2 Class Set 2pc"] = {
422889,
},
["Monk Mistweaver 10.2 Class Set 4pc"] = {
422890,
},
["Monk Windwalker 10.2 Class Set 2pc"] = {
422891,
},
["Monk Windwalker 10.2 Class Set 4pc"] = {
422892,
},
["Paladin Holy 10.2 Class Set 2pc"] = {
422893,
},
["Paladin Holy 10.2 Class Set 4pc"] = {
422894,
},
["Paladin Protection 10.2 Class Set 2pc"] = {
422895,
},
["Paladin Protection 10.2 Class Set 4pc"] = {
422896,
},
["Priest Discipline 10.2 Class Set 2pc"] = {
422899,
},
["Priest Discipline 10.2 Class Set 4pc"] = {
422900,
},
["Priest Holy 10.2 Class Set 2pc"] = {
422901,
},
["Priest Holy 10.2 Class Set 4pc"] = {
422902,
},
["Priest Shadow 10.2 Class Set 2pc"] = {
422903,
},
["Priest Shadow 10.2 Class Set 4pc"] = {
422904,
},
["Rogue Assassination 10.2 Class Set 2pc"] = {
422905,
},
["Rogue Assassination 10.2 Class Set 4pc"] = {
422906,
},
["Rogue Outlaw 10.2 Class Set 2pc"] = {
422907,
},
["Rogue Outlaw 10.2 Class Set 4pc"] = {
422908,
},
["Rogue Subtlety 10.2 Class Set 4pc"] = {
422909,
},
["Rogue Subtlety 10.2 Class Set 2pc"] = {
422910,
},
["Shaman Elemental 10.2 Class Set 2pc"] = {
422911,
},
["Shaman Elemental 10.2 Class Set 4pc"] = {
422912,
},
["Shaman Enhancement 10.2 Class Set 2pc"] = {
422913,
},
["Shaman Enhancement 10.2 Class Set 4pc"] = {
422914,
},
["Shaman Restoration 10.2 Class Set 2pc"] = {
422915,
},
["Shaman Restoration 10.2 Class Set 4pc"] = {
422916,
},
["Warlock Affliction 10.2 Class Set 2pc"] = {
422917,
},
["Warlock Affliction 10.2 Class Set 4pc"] = {
422918,
},
["Warlock Demonology 10.2 Class Set 2pc"] = {
422919,
},
["Warlock Demonology 10.2 Class Set 4pc"] = {
422920,
},
["Warlock Destruction 10.2 Class Set 2pc"] = {
422921,
},
["Warlock Destruction 10.2 Class Set 4pc"] = {
422922,
},
["Warrior Arms 10.2 Class Set 2pc"] = {
422923,
},
["Warrior Arms 10.2 Class Set 4pc"] = {
422924,
},
["Warrior Fury 10.2 Class Set 2pc"] = {
422925,
},
["Warrior Fury 10.2 Class Set 4pc"] = {
422926,
},
["Warrior Protection 10.2 Class Set 2pc"] = {
422927,
},
["Warrior Protection 10.2 Class Set 4pc"] = {
422928,
},
["Arboledas ardientes"] = {
422929,
423722,
423728,
423824,
424090,
424091,
424092,
424302,
},
["[DNT]Fire Missiles 3"] = {
422930,
},
["[DNT] Fire Missiles 2"] = {
422933,
},
["Partículas de manta cálida"] = {
422934,
},
["Tormenta de fuego eterna"] = {
422935,
423706,
423707,
423708,
423751,
425524,
425525,
429782,
432420,
},
["Kill Credit: Orb"] = {
422936,
422967,
},
["Teletransporte a Fuerte Tyr"] = {
422937,
},
["Recogido"] = {
422938,
},
["Restablecer forja"] = {
422942,
},
["Semillas de Amirdrassil"] = {
422944,
430427,
},
["Surge Countdown Timer [DNT]"] = {
422947,
},
["Barrier Channel: Flame Thrower [DNT]"] = {
422951,
},
["Huso deshilvanador de Nymue"] = {
422953,
422956,
427072,
},
["DNT TRAINING Apply Aura"] = {
422958,
},
["Energizar barón Braunpyke"] = {
422963,
},
["Runa de frecuencia"] = {
422968,
},
["Furia vindicativa"] = {
422969,
},
["[DNT]Ping Buri and Suzska Fly"] = {
422971,
},
["Frozenheart's Wrath - 1 [DNT]"] = {
422973,
},
["Frozenheart's Wrath - 3 [DNT]"] = {
422974,
},
["Compañero de estudio"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["Frozenheart's Wrath - 2 [DNT]"] = {
422984,
},
["Comprobación de estado"] = {
422985,
422987,
},
["Orbe de Rathmus"] = {
422986,
},
["Cólera del Almahelada"] = {
422988,
},
["[DNT] Minor Find: Instigator Aura"] = {
422989,
},
["[DNT] Quest: Nethus Defeated"] = {
422990,
},
["[DNT] Creature Actions: Invisibility Trigger"] = {
422995,
},
["Shout>Laugh [DNT]"] = {
423006,
},
["Shout>Shout [DNT]"] = {
423007,
},
["Conversation Aura: Talk/Laugh/Shout [DNT]"] = {
423009,
},
["Escudo castigador"] = {
423015,
444731,
444732,
446645,
446649,
},
["Detonación castigadora"] = {
423018,
423019,
},
["Superflorecimiento exitoso"] = {
423020,
},
["Cenizas del alma férvida"] = {
423021,
426906,
426911,
427958,
},
["Menú épico N"] = {
423022,
},
["Menú raro N"] = {
423023,
},
["Menú común N"] = {
423024,
},
["Menú épico O"] = {
423025,
},
["Menú raro O"] = {
423026,
},
["Menú común O"] = {
423027,
},
["Semilla de ensueño"] = {
423029,
429182,
429183,
},
["Menú épico P"] = {
423030,
},
["Menú raro P"] = {
423031,
},
["Menú común P"] = {
423032,
},
["Confluencia piroarcana"] = {
423033,
423035,
423038,
423040,
423041,
423042,
423044,
423045,
423059,
423084,
423085,
},
["Mirada de vigilante"] = {
423034,
},
["[DNT] Minibloom"] = {
423043,
431270,
},
["Invocar llama vil"] = {
423048,
},
["Infusión de llama vil"] = {
423049,
},
["[DNT]Barrier Magic Fly Ping"] = {
423056,
},
["[DNT] Area Trigger: Spell Visual"] = {
423057,
423600,
435014,
},
["Barrera de sanación"] = {
423058,
},
["[DNT] Shaking Pineshrew"] = {
423060,
},
["Sacudiendo musapiña"] = {
423061,
},
["Martillo de pureza"] = {
423062,
423072,
423076,
423121,
446587,
446598,
458280,
458281,
458283,
458284,
},
["Passenger Aura [DNT]"] = {
423065,
425015,
426356,
438990,
440416,
443948,
448077,
453290,
457041,
459832,
460639,
461249,
1255186,
},
["Conjunto: Vestiduras de Amirdrassil"] = {
423067,
},
["Llama vil corruptora"] = {
423073,
},
["Cristal resplandeciente"] = {
423074,
446749,
},
["Robar poder"] = {
423077,
},
["Dummy Aura for imbuement [DNT]"] = {
423083,
},
["[DNT] - Area Trigger Spell - Obstacle Effect - Stand"] = {
423090,
},
["Target Mole Target"] = {
423095,
423096,
},
["10.1.5 Secrets - Influencer - Lightning Thief Spawn in"] = {
423098,
},
["Inferno incendiario"] = {
423099,
423109,
423582,
423627,
423745,
429106,
443812,
443969,
1218308,
},
["Ráfaga de fuego salvaje"] = {
423102,
423104,
423105,
423125,
},
["Fauces calamitosas"] = {
423117,
423118,
423119,
424156,
424159,
},
["Augurio de la llama primigenia"] = {
423124,
},
["Merithra"] = {
423126,
431679,
},
["[DNT] RP: Cancel Summon"] = {
423137,
423138,
423139,
},
["Búsqueda periódica de compañero de juegos"] = {
423141,
},
["Levantamiento nulo"] = {
423145,
423305,
423356,
428126,
440207,
457972,
},
["Phase Change"] = {
423146,
},
["Cancelar pellejo N"] = {
423153,
},
["Cierre N"] = {
423154,
},
["Cerradura"] = {
423155,
423275,
423276,
423289,
423290,
423291,
423292,
423293,
423295,
423296,
},
["Poder desviado"] = {
423156,
423162,
423163,
423165,
441219,
},
["Celebrant Reaction - Warning [DNT]"] = {
423167,
},
["Cancel: Sprucecrown Walking Auras [DNT]"] = {
423169,
},
["Auras andantes"] = {
423170,
},
["Atraer ladrón"] = {
423171,
},
["Lightning Thief - Area Trigger and Aura"] = {
423172,
},
["Hierbas recogidas"] = {
423173,
423182,
423183,
423184,
},
["Bola de energía suelta"] = {
423180,
},
["Aura de compañero de juegos"] = {
423181,
},
["Buscar convocador"] = {
423185,
},
["Limpieza N"] = {
423188,
432383,
432384,
},
["Limpieza O"] = {
423189,
432387,
},
["Limpieza P"] = {
423190,
432385,
},
["Vacío disperso"] = {
423196,
},
["Alejarse"] = {
423199,
},
["Auto-Adjuster Highlight - 2. Highlighting [DNT]"] = {
423201,
},
["[DNT] Seeker Mode Highlight"] = {
423202,
},
["Gerithus channel - post imbuement [DNT]"] = {
423203,
},
["Cancel Auto-Adjuster Highlight [DNT]"] = {
423204,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Seeker Mode Highlight"] = {
423205,
},
["[DNT] Remove Goggles Highlight"] = {
423206,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Remove Goggles Highlight"] = {
423207,
},
["Teletransportando hacia El Vindicaar"] = {
423208,
},
["Mena recogida"] = {
423209,
},
["Sed de sangre furiosa"] = {
423211,
},
["Cierre O"] = {
423215,
},
["Cancelar pellejo O"] = {
423216,
},
["(DNT) Power Orb (generic)"] = {
423219,
},
["Cierre P"] = {
423223,
},
["Cancelar pellejo P"] = {
423224,
},
["Aportar N"] = {
423229,
423232,
423233,
},
["[DEBUG] Duck Polymorph"] = {
423231,
},
["Rompesueños glauco"] = {
423234,
423250,
428764,
428769,
430379,
430381,
430382,
430384,
},
["[DNT] Trigger Every Curse"] = {
423235,
},
["[DNT] Remove Every Curse"] = {
423236,
},
["Observation Mode Highlight [DNT]"] = {
423238,
},
["Cancel Observation Mode Highlight [DNT]"] = {
423239,
},
["Caparazón destruido"] = {
423246,
438773,
},
["[DNT] Cancel All Harmful Auras"] = {
423247,
},
["Transferir orbe de poder masivo"] = {
423248,
},
["Orbe de poder masivo"] = {
423249,
},
["Germinación llameante"] = {
423265,
423266,
423270,
427928,
},
["Llamarada bullente"] = {
423267,
423268,
423269,
423286,
423287,
},
["Torch Aura (coming out of combat)"] = {
423271,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny"] = {
423273,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny Area"] = {
423297,
},
["Espíritu oso guardián"] = {
423306,
423315,
},
["Aportar P"] = {
423307,
423308,
423309,
424004,
},
["Aportar O"] = {
423310,
423311,
423312,
430030,
430032,
},
["Aprender fórmula legendaria: Inscripción"] = {
423313,
},
["Aprender fórmula legendaria: Encantamiento"] = {
423314,
},
["Aura persistente"] = {
423320,
},
["Alquimia de Khaz Algar"] = {
423321,
423322,
},
["10.1.5 Secrets - Influencer -Firework Area Trigger  Bunny - pn"] = {
423325,
},
["Aura de ajuste de The War Within"] = {
423329,
1221149,
},
["Instant Shield [DNT]"] = {
423331,
},
["Herrería de Khaz Algar"] = {
423332,
423344,
},
["Cocina de Khaz Algar"] = {
423333,
423345,
},
["Encantamiento de Khaz Algar"] = {
423334,
423346,
},
["Ingeniería de Khaz Algar"] = {
423335,
423347,
},
["Pesca de Khaz Algar"] = {
423336,
423348,
},
["Inscripción de Khaz Algar"] = {
423338,
423350,
},
["Joyería de Khaz Algar"] = {
423339,
423351,
},
["Peletería de Khaz Algar"] = {
423340,
423352,
},
["Minería de Khaz Algar"] = {
423341,
423353,
},
["Desuello de Khaz Algar"] = {
423342,
423354,
},
["Sastrería de Khaz Algar"] = {
423343,
423355,
},
["Herboristería de Khaz Algar"] = {
423349,
},
["Time-Stuck Cosmetic Effect"] = {
423358,
},
["Despawn Clones and Cancel Conversations"] = {
423372,
428395,
},
["¡Lanzar dinamita!"] = {
423374,
423384,
},
["Reverberación sagrada"] = {
423377,
423379,
},
["Cristal de dispersión"] = {
423385,
423680,
},
["[DNT]Cancel Heal Barrier Aura"] = {
423388,
},
["Sobrecarga de depósito potenciado"] = {
423394,
},
["Sobrecarga de hierba potenciada"] = {
423395,
},
["Frenesí de magma"] = {
423396,
423397,
},
["[DNT] Area Trigger Warning"] = {
423398,
},
["Cristal de dispersión despojado"] = {
423404,
},
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["Llamarada mareal"] = {
423407,
423476,
423494,
423897,
423898,
423899,
423900,
},
["Orbe restaurado."] = {
423408,
},
["Sobre"] = {
423412,
},
["Torbellino ardiente"] = {
423417,
423423,
},
["Flor de Amirdrassil"] = {
423418,
426678,
426718,
426726,
429204,
},
["Elemental enigmático"] = {
423425,
},
["[DNT] Despawn Player Clones"] = {
423426,
},
["[DNT] Despawn Area Triggers"] = {
423430,
435579,
},
["Armonía de chi"] = {
423439,
423458,
448392,
448554,
448555,
457013,
457110,
},
["Letargo reconfortante"] = {
423469,
},
["Transformación ardiente"] = {
423473,
423559,
424256,
429335,
},
["Descarga prendemechas"] = {
423479,
425674,
428043,
441035,
},
["Carnero Asado"] = {
423483,
},
["Concord Observatory - Attune Scene [DNT]"] = {
423486,
},
["Concord Observatory - Attune Scene COMPLETE [DNT]"] = {
423487,
},
["Ola de quemadura"] = {
423491,
},
["[DNT] Horseman Skybox"] = {
423493,
},
["Paliza de cera"] = {
423498,
},
["Notas de Eadweard"] = {
423499,
},
["Golpazo salvaje"] = {
423501,
427955,
},
["[DNT] Relic Liftoff"] = {
423502,
},
["Combustión final"] = {
423503,
},
["Jinete de la tormenta algariano con armadura roja y negra"] = {
423504,
},
["[DNT]Vyranoth Ping Cinder Summit"] = {
423505,
},
["Jinete de la tormenta algariano con armadura azul y oro"] = {
423506,
},
["Jinete de la tormenta algariano con armadura amarilla y plata"] = {
423507,
},
["Jinete de la tormenta algariano con armadura púrpura y bronce"] = {
423508,
},
["Reverencia sagrada"] = {
423510,
427810,
},
["Radiación ardiente"] = {
423511,
423512,
423514,
430416,
},
["Anuncio de historiador honorario"] = {
423513,
},
["[DNT] Iskaara Tuskar Spirit - Chef Aura"] = {
423515,
},
["Mecha ardiente"] = {
423517,
449071,
449089,
450613,
450616,
450619,
},
["Levantando gran garraenganche"] = {
423518,
},
["Cargada de lluvia"] = {
423525,
},
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["Disolución angustiante"] = {
423529,
},
["Gemido de tormento"] = {
423531,
},
["Leves susurros de sueños"] = {
423532,
},
["¡Potenciación de elementales!"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["Susurros de sueños perceptibles"] = {
423537,
},
["Colisión inestable"] = {
423538,
429907,
443838,
},
["DNT Blob Vehicle - Riding"] = {
423540,
},
["Ráfaga extravagante"] = {
423548,
423551,
},
["PvP Slow Up Jump"] = {
423554,
424642,
},
["[DNT]Ping Vyranoth and Protos to Fly Away - Final"] = {
423555,
},
["Fragmentos inestables"] = {
423557,
443405,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Capa sombría"] = {
423566,
},
["Blocker Trigger"] = {
423567,
},
["Fuego desde los cielos"] = {
423574,
423575,
423669,
},
["Frenesí demoníaco"] = {
423576,
1294770,
1294774,
},
["Dejar huellas"] = {
423578,
423581,
},
["Marca de fatalidad"] = {
423583,
423584,
427216,
},
["Demonio de la perdición"] = {
423585,
},
["Ecos de furia"] = {
423590,
},
["[DNT] Abandon Quest: Teleport to Top of Shadow Hold"] = {
423594,
},
["[DNT] Area Trigger: Maiev Point At Me"] = {
423595,
423681,
},
["[DNT] Guardian: Teleport to Demon Creator"] = {
423597,
},
["Semilla llameante"] = {
423598,
423720,
},
["[DNT] Seed of Amirdrassil - Pickup Trigger"] = {
423599,
},
["Semilla de Amirdrassil"] = {
423601,
423700,
423702,
423709,
429858,
429861,
429862,
430293,
},
["[DNT] Teleport: Back to Safety"] = {
423603,
423604,
},
["Fin de ronda"] = {
423609,
},
["Cargar sopa"] = {
423616,
},
["Explosión de saeta vil"] = {
423619,
},
["Invocar saeta vil"] = {
423620,
},
["Repartir sopa"] = {
423622,
424586,
424591,
},
["Widget de barra de energía de dracoequitador"] = {
423624,
},
["[DNT/UNUSED] Kill Credit"] = {
423625,
},
["Summon Firehawk Strafe [DNT]"] = {
423630,
},
["Poción de Caminar sobre el agua inestable"] = {
423637,
472467,
472470,
},
["Pepe festivo"] = {
423638,
423641,
423674,
423698,
},
["Cosmetic Aura: Denizens 1 [DNT]"] = {
423644,
},
["Sagacidad elegante"] = {
423647,
},
["Eyección explosiva"] = {
423648,
423650,
423651,
},
["Remanente radiante"] = {
423652,
430843,
431966,
433279,
},
["Frenesí esmeralda"] = {
423657,
},
["Ping Flamethrower Target [DNT]"] = {
423658,
},
["Frenesí esmeralda extremo"] = {
423659,
},
["Frenesí esmeralda gigantesco"] = {
423660,
},
["Sudario de quietud"] = {
423662,
},
["Impacto machacante"] = {
423663,
},
["Ignore"] = {
423666,
},
["[DNT] Area Trigger: Controller Spell"] = {
423667,
1226223,
1226224,
},
["On Fire [DNT]"] = {
423671,
},
["Minor Finds - Artifact Transformation Controller [DNT]"] = {
423672,
},
["Minor Finds - Kill Credit Controller [DNT]"] = {
423673,
},
["[DNT] Reveal Hr'qoth"] = {
423675,
},
["[DNT] Local Event"] = {
423684,
},
["[DNT] AHHHH"] = {
423696,
},
["Carga del Sueño"] = {
423697,
425323,
},
["Tormento floreciente"] = {
423699,
428628,
},
["Mezcla superior"] = {
423701,
},
["Tiro certero"] = {
423703,
424254,
},
["Chispas abrasadoras"] = {
423711,
423712,
423713,
423715,
426150,
},
["Puñetazo rocoso"] = {
423718,
},
["Oleada onírica a medio recordar"] = {
423721,
},
["Light Maintain Aura - Kyron Warstone"] = {
423723,
},
["Light Trigger - Lamplighter"] = {
423724,
},
["Tormento de la muerte"] = {
423726,
423760,
1240364,
},
["Salva de Descarga de fatalidad"] = {
423734,
},
["Bendición de Athianne"] = {
423735,
423742,
423744,
},
["Forjar el hacha"] = {
423736,
},
["[DNT]Barrier Primalist Random Fire Missiles"] = {
423740,
},
["Spawn Spell - Artifact Bunny 1[DNT]"] = {
423743,
427027,
427194,
},
["Crear daga de orador de espinas"] = {
423747,
423748,
423749,
},
["Proximity Discovery - Highlight Aura [DNT]"] = {
423750,
},
["[DNT] Discovered 50%"] = {
423752,
},
["Explosión de dispersión"] = {
423753,
423768,
},
["[DNT] Discovered 33%"] = {
423756,
},
["Receptor de oleada"] = {
423764,
},
["Astillas de fuego umbrío"] = {
423765,
},
["Golpes fracturantes"] = {
423766,
},
["Anulación de nombre"] = {
423767,
423769,
423776,
},
["Phase Shift Normal"] = {
423770,
},
["Muere y ya"] = {
423777,
},
["Portable Party Platter Desserts (DNT)"] = {
423780,
},
["[DNT] Arena Phase Shift Normal"] = {
423782,
},
["[DNT]Suzska Water Missile to Random Target"] = {
423791,
},
["Favor de Tyr"] = {
423792,
},
["[DNT]Periodic Trigger - Suzska Water Missiles"] = {
423794,
},
["Suministros básicos de fiesta"] = {
423797,
},
["[DNT]Buri Wind Missile to Random Target"] = {
423799,
},
["[DNT]Periodic Trigger - Buri Wind Missiles"] = {
423800,
},
["Invocar venado"] = {
423806,
},
["[DNT]Center Visual"] = {
423810,
},
["Cosmetic - WAGuard03 Breakable"] = {
423818,
},
["Raíces carbonizadas reptantes"] = {
423820,
423822,
},
["Barrera prismática masiva de Khadgar"] = {
423821,
},
["[DNT] Nightmare"] = {
423823,
},
["Polimorfia urticante de Khadgar"] = {
423831,
},
["Venganza de la tormenta"] = {
423839,
424371,
442345,
442355,
442456,
460190,
460194,
463423,
464271,
},
["Raíces atrapantes del archidruida"] = {
423840,
},
["Desgarro glauco"] = {
423842,
429798,
},
["[DNT] Nymue RP Approach"] = {
423855,
},
["Jump Dash Keybound Override"] = {
423859,
},
["Conocimiento de los portales del tiempo"] = {
423860,
471543,
1229052,
1258529,
1269517,
},
["Maestría de los portales del tiempo"] = {
423861,
471544,
1229050,
1258528,
1269518,
},
["Defensores de oleada amistosa"] = {
423865,
},
["Set Health 80%, No Regen - Self [DNT]"] = {
423866,
},
["Venado onírico florido"] = {
423871,
},
["Cleanup After Cutscene TTT [DNT]"] = {
423872,
},
["Venado onírico Toquesol"] = {
423873,
},
["Invocar guardiana de la primavera"] = {
423875,
},
["Invocar baluarte del invierno"] = {
423876,
},
["Venado onírico reavivado"] = {
423877,
},
["Marca de Q'onzu"] = {
423878,
423895,
},
["Giro infeccioso"] = {
423879,
},
["Guardiana de la primavera"] = {
423880,
423881,
},
["Overload Test Deposit"] = {
423882,
},
["Te está dando sueño..."] = {
423887,
423889,
431391,
},
["Venado onírico lunar"] = {
423891,
},
["[DNT] Gotcha!"] = {
423892,
423922,
},
["Temperatura en aumento"] = {
423896,
},
["Luz pequeña"] = {
423901,
},
["Baluarte del invierno"] = {
423902,
423903,
},
["Flores de sueño danzante"] = {
423905,
423906,
},
["Gran salto (Frente, Grande)"] = {
423911,
},
["_QID76398 Accept Spell [DNT]"] = {
423913,
},
["Cancel Maintain Summon [DNT]"] = {
423914,
425163,
428801,
444465,
},
["¡Te di!"] = {
423918,
454821,
454830,
},
["Piedra favorita de Moragh"] = {
423920,
423932,
},
["Pluma glauca de Ori"] = {
423921,
424141,
},
["Colmillo de la garranocturna enloquecida"] = {
423923,
423925,
},
["Runa del Umbracrin"] = {
423926,
424173,
424177,
},
["Pizca de magia onírica"] = {
423927,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["Charco de cera"] = {
423931,
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["Pegote de tejedor"] = {
423940,
},
["Latigazo venenoso"] = {
423941,
435136,
1299188,
},
["Gran salto (Frente, Grande, Otros)"] = {
423943,
},
["Gran salto (Frente, Grande, Área)"] = {
423944,
},
["[DNT] Remove Auras"] = {
423946,
},
["Comparte la frondasueño raída"] = {
423947,
},
["[DNT] Deputize Player - Leatherworking"] = {
423948,
423962,
},
["Montar fuegos artificiales"] = {
423949,
423955,
424049,
},
["Gran salto (Frente, Recto)"] = {
423950,
},
["¡Lanzamiento fallido!"] = {
423951,
},
["Gran salto (Frente, Fallar lanzamiento)"] = {
423952,
},
["[DNT] Deputize Player - Enchanting"] = {
423961,
423977,
},
["Ermitaño crepuscular"] = {
423963,
},
["Kill Credit for Gnarlroot [DNT]"] = {
423964,
},
["Frondasueño raída"] = {
423965,
},
["Cosmetic - Void Lightning"] = {
423968,
423969,
},
["<DNT> Hat"] = {
423970,
423971,
},
["Vinculasombras"] = {
423972,
424931,
424946,
424947,
},
["Vinculación lóbrega tirante"] = {
423973,
423974,
424812,
424830,
424832,
424843,
424844,
},
["Llama de las sombras rugiente"] = {
423975,
},
["Comparte las notas de Shalasar"] = {
423976,
},
["Compañero de estudio: Mota radiante de ceniza"] = {
423978,
},
["Limpieza Q"] = {
423984,
432386,
},
["Cierre Q"] = {
423987,
},
["Cancelar pellejo Q"] = {
423988,
},
["Menú épico Q"] = {
423989,
},
["Menú raro Q"] = {
423990,
},
["Menú común Q"] = {
423991,
},
["Extenuación onírica"] = {
423993,
423994,
428480,
428481,
},
["[DNT] Infectious Whirl, Other"] = {
423996,
},
["Aportar Q"] = {
423998,
424001,
},
["[DNT] Hide"] = {
423999,
},
["Esporogénesis"] = {
424002,
424003,
424773,
},
["Aparición de espora"] = {
424005,
424008,
},
["Señor del Fuego con vínculo rúnico"] = {
424009,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["Cerca de un aro de carreras"] = {
424018,
},
["Flame-Nature Channeling"] = {
424020,
},
["Estandarte de celebración escalofriante"] = {
424022,
424023,
},
["Empuñadura de brilloesporas simbióticas"] = {
424024,
425065,
425077,
427446,
429135,
},
["[DNT] Sparkle Ring Visual"] = {
424025,
},
["Cuidador de monturas"] = {
424026,
},
["Estado de rastro de vuelo"] = {
424027,
},
["Semilla onírica atemporal"] = {
424029,
424031,
424042,
},
["Arrojar orbe de poder"] = {
424032,
},
["Arrojar orbe de poder masivo"] = {
424033,
},
["<DNT> Health"] = {
424038,
424040,
},
["Ventaja tramposa"] = {
424044,
},
["Fire Beam Channel"] = {
424046,
},
["[DNT] Poly Lockout"] = {
424048,
},
["Cadena de delicias"] = {
424051,
},
["Sudario de somnobúho"] = {
424056,
424408,
},
["Luz de luna ilimitada"] = {
424058,
425206,
425217,
425219,
428682,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Ventaja tramposa (Hacer picadillo)"] = {
424066,
},
["Tutorial de menú"] = {
424068,
424098,
424099,
},
["Kris ardiente de Fystia"] = {
424073,
424075,
},
["Marcada con llamas"] = {
424074,
},
["Ventaja tramposa (Aluvión de acero)"] = {
424080,
},
["Ventaja tramposa (Subidón de adrenalina)"] = {
424081,
},
["Aeronave de Mimiron"] = {
424082,
},
["Fusión de aeronave"] = {
424084,
},
["DNT Mimiron's Booster Part"] = {
424085,
},
["Gran golpe"] = {
424086,
1307116,
},
["Puntos%s de salud"] = {
424088,
},
["DNT Lightning Thief Despawn Visual"] = {
424093,
},
["Detectar enemigos"] = {
424096,
},
["Conjunto: Cargas temporales"] = {
424097,
},
["Alivio de la oscuridad"] = {
424100,
},
["10.1.5 Secrets - Toast - Found Clue"] = {
424103,
424232,
},
["Regeneración de vigor acelerada"] = {
424104,
},
["Raíz de fuego"] = {
424105,
424107,
},
["Location Marker Visibility Aura [DNT]"] = {
424109,
},
["La luna eterna"] = {
424113,
},
["Cancel Location Marker Visibility Aura [DNT]"] = {
424114,
},
["[DNT] Rooted"] = {
424116,
424121,
},
["No quedan enemigos"] = {
424117,
},
["Nexus Point - BLUE ARROW and HEXAGON Marker [DNT]"] = {
424119,
},
["Invocar zombi de luz"] = {
424122,
425021,
},
["Recuerdo de Ursoc"] = {
424123,
424125,
424273,
424475,
},
["Camino del cazamareas"] = {
424142,
},
["WoW Remix: Mists of Pandaria"] = {
424143,
},
["Proclamaciones de Fyrakk"] = {
424150,
},
["Camino de antiguos horrores"] = {
424153,
},
["Trance esmeralda"] = {
424155,
424402,
},
["Recuerdo de L'ghorek"] = {
424157,
424158,
424231,
},
["Camino del Señor de la Pesadilla"] = {
424163,
},
["Ira escalofriante"] = {
424165,
},
["Paseo en vagoneta terránea"] = {
424166,
424383,
},
["Camino del tormento del corazón"] = {
424167,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["Runa de Umbracrin"] = {
424175,
},
["Choque ancestral"] = {
424176,
},
["Camino de la tumba dorada"] = {
424187,
},
["Restraining Ancient - Right Hand [DNT]"] = {
424188,
1286051,
},
["Camino del tiempo retorcido"] = {
424197,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 2 [DNT]"] = {
424200,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 2 [DNT]"] = {
424204,
},
["NOODLING NOT FINAL - Summon Monster Bunny 1 [DNT]"] = {
424206,
},
["NOODLING NOT FINAL - Maintain Monster Bunny 1 [DNT]"] = {
424207,
},
["Lanza de las fieras"] = {
424213,
424214,
},
["Bendición de L'ghorek"] = {
424215,
424216,
},
["Ira en combustión"] = {
424218,
424221,
424222,
},
["Aplicar jugo de fruta"] = {
424219,
},
["Barrera de llama de las sombras"] = {
424224,
424226,
},
["Pizca de magia onírica: Venado onírico"] = {
424228,
},
["Reflejo equivocado"] = {
424229,
},
["Reflejo correcto"] = {
424230,
},
["Explosión cauterizada"] = {
424233,
424255,
},
["Conjunto: Cargas temporales (B)"] = {
424247,
},
["Establecer mapa de piedra angular: Trono de las Mareas"] = {
424249,
},
["[DNT] Trigger Despawn - Cultist and Self"] = {
424257,
},
["Potenciado por el Vacío"] = {
424259,
1257582,
},
["Shadowflame Corpse Fire [DNT]"] = {
424262,
},
["Restraining Ancient - Left Hand [DNT]"] = {
424263,
1286049,
},
["Restraining Ancient - Chest Back [DNT]"] = {
424264,
1286047,
},
["Restraining Ancient - Chest Front [DNT]"] = {
424265,
1286048,
},
["Restraining Ancient - Breath [DNT]"] = {
424266,
1286046,
},
["Restraining Ancient - Mammoth [DNT]"] = {
424267,
1286045,
},
["[DEBUG] Noxious Blossoms"] = {
424268,
},
["Pizca de magia onírica: Oso rúnico"] = {
424272,
},
["Pizca de magia onírica: Garfahelecho"] = {
424274,
},
["Pizca de magia onírica: Sableonírico"] = {
424275,
},
["Pizca de magia onírica: Garfaonírico"] = {
424276,
},
["PvP Rune Feather Visual (New)"] = {
424279,
},
["Rescate de garfaonírico"] = {
424281,
},
["[DNT] Summon Sabertooth"] = {
424282,
},
["Passive"] = {
424283,
},
["[DNT] Ballista Handles"] = {
424286,
},
["Empujar la balista"] = {
424294,
},
["[DNT] Push the Ballista - +1 Stack"] = {
424295,
},
["[DNT] Push the Ballista - -1 Stack"] = {
424296,
},
["Capa cálida de Henri"] = {
424297,
424316,
},
["[DNT] Eject Player"] = {
424298,
},
["[DNT] Plant Poems - Set 1 - Random"] = {
424300,
},
["[DNT] Client Scene: Dracthyr Reconciliations Capper"] = {
424304,
},
["[DNT] Opening"] = {
424305,
427979,
427982,
},
["[DNT] Ancient Freed"] = {
424306,
},
["Despawn Cleanup [DNT]"] = {
424311,
426907,
},
["Friendly Fire Protection Aura [DNT]"] = {
424312,
},
["Llama de las sombras hambrienta"] = {
424320,
424324,
},
["Llama explosiva"] = {
424322,
426770,
426773,
426779,
469604,
},
["Tejedor del destino"] = {
424325,
},
["Throw Wax [DNT]"] = {
424330,
},
["Artillería arcana"] = {
424331,
424624,
},
["Consecrating Light [DNT]"] = {
424332,
},
["Vagoneta oxidada"] = {
424333,
424335,
},
["Batería arcana"] = {
424334,
1218253,
1218256,
},
["Kill Credit for Elderbranch [DNT]"] = {
424337,
},
["Saco de bocadillos para garfas"] = {
424341,
},
["Carrera en llamas"] = {
424343,
},
["Kill Credit for Cloudsong [DNT]"] = {
424349,
},
["[DNT] Freeze Thomas Guardian"] = {
424351,
},
["Tromba de fuego aterrador"] = {
424352,
424355,
424366,
426106,
426108,
},
["[DNT] Clear Warden Aura"] = {
424356,
},
["[DNT] Spawn Area Trigger"] = {
424360,
441639,
456069,
},
["Kill Credit for Shadebough [DNT]"] = {
424365,
},
["BattleRoar>Cower [DNT]"] = {
424374,
},
["Sparring Aura: BattleRoar [DNT]"] = {
424375,
},
["Flujo congelante"] = {
424379,
424384,
},
["Orden desatada"] = {
424385,
424388,
},
["Erupción de ráfaga de cera"] = {
424387,
424389,
424393,
424422,
},
["Shadebough Knockback [DNT]"] = {
424390,
},
["Llamas deambulantes"] = {
424391,
424396,
424398,
424415,
424416,
424418,
430285,
430286,
430287,
},
["[DNT] Conifera's Fishing Pole"] = {
424404,
},
["Garra clamaespinas"] = {
424406,
425177,
},
["Orden desatada (Otro, lenta)"] = {
424409,
},
["Orden desatada (Otro, media)"] = {
424412,
},
["Orden desatada (Otro, rápida)"] = {
424413,
},
["Orden desatada (Captura)"] = {
424417,
},
["Zancada ofensiva"] = {
424423,
424425,
424426,
},
["[DND] Proc Kill response from followers"] = {
424427,
},
["[DNT]Aura for Vyranoth Phasing"] = {
424434,
},
["[DNT]Cancel aura for Vyranoth Phasing"] = {
424435,
},
["[DNT] Aura"] = {
424441,
463190,
463755,
},
["Artefacto explosivo"] = {
424444,
433283,
433681,
435478,
},
["[DNT]Suzska Fly to Buri Event Spell"] = {
424452,
},
["Refuerzo oscuro"] = {
424454,
},
["Tormenta de ascuas"] = {
424460,
424462,
424463,
424466,
424467,
},
["Reservorio de marea"] = {
424461,
424464,
},
["Cuernocroador"] = {
424465,
426751,
426752,
426753,
},
["Emboscada de admirador"] = {
424471,
424478,
424483,
},
["[DNT] Q03 Disconnect Protection - Horseman Returns"] = {
424473,
},
["Sableonírico del anochecer sombrío"] = {
424474,
},
["Sableonírico nocturno invernal"] = {
424476,
},
["Sableonírico soleado diurno"] = {
424479,
},
["Sableonírico del florecimiento matutino"] = {
424482,
},
["Anu'relos, Guía de la Llama"] = {
424484,
},
["<DNT> Power Essence"] = {
424488,
424831,
},
["Evisceración de las sombras"] = {
424491,
431297,
},
["Pólvora de las sombras"] = {
424492,
431298,
},
["Kill Credit for Air Defense Pylon 1 [DNT]"] = {
424500,
},
["Kill Credit for Air Defense Pylon 2 [DNT]"] = {
424501,
},
["Kill Credit for Air Defense Pylon 3 [DNT]"] = {
424502,
},
["[DNT] Whirlpool"] = {
424503,
},
["Cisma"] = {
424509,
},
["Sifón de llamas"] = {
424510,
},
["Paladin Retribution 10.2 Class Set 2pc"] = {
424513,
},
["[DNT] Water Trail"] = {
424514,
},
["[DNT] Disconnect Test - Conversation"] = {
424515,
},
["Despertar del enviado"] = {
424524,
},
["Croacuerno frenético"] = {
424528,
424585,
},
["Cargamento de hochenblume"] = {
424529,
},
["Evita la carga estática"] = {
424531,
},
["Bestia lunar sañosa"] = {
424534,
424535,
},
["Envío de hierbas inusuales"] = {
424538,
},
["Draco de Gladiador dracónico"] = {
424539,
},
["Atuendo formal del capitán del cielo"] = {
424542,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
},
["Atuendo de mascarada del capitán del cielo"] = {
424544,
},
["Dream Bolt - Impact [DNT]"] = {
424549,
},
["Propulsión pútrida"] = {
424551,
424560,
},
["Propulsión hedionda"] = {
424552,
424555,
},
["Canalizar meditación de fuego"] = {
424559,
},
["Bellota explosiva"] = {
424565,
425245,
},
["Arrojar bellota"] = {
424566,
425246,
},
["Cesta de bellotas explosivas"] = {
424568,
425247,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Brasas supresivas"] = {
424579,
},
["Crecimiento ígneo"] = {
424581,
424712,
426207,
427339,
},
["Cenizas persistentes"] = {
424582,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["Latigazo frenético"] = {
424584,
1258391,
},
["Luna menor"] = {
424588,
},
["Sanción iracunda"] = {
424590,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["Chamuscada"] = {
424595,
1214695,
},
["Gracia del bosque"] = {
424599,
},
["Aventamiento venenoso"] = {
424600,
1221948,
1287629,
},
["Bakar con púas de pelaje marrón"] = {
424601,
},
["[DNT] Wall"] = {
424604,
},
["Taivan"] = {
424607,
457317,
},
["[PH] White-Furred Bakar"] = {
424608,
},
["[PH] Yellow-Furred Spiky Bakar"] = {
424610,
},
["[PH] YellowBlack-Furred Bakar"] = {
424611,
},
["Conectar matriz"] = {
424620,
424623,
},
["Ataanya Welding [DNT]"] = {
424633,
},
["[PH] Torch Area Trigger"] = {
424639,
},
["¡En pánico!"] = {
424650,
},
["Spawn Spell - Artifact Bunny 2 [DNT]"] = {
424651,
427199,
},
["[DNT]Akritai Kagan Power Bar Color"] = {
424652,
},
["[DNT]Akritai Kagan Energy"] = {
424653,
},
["[DNT]Amira Devrim Energy"] = {
424656,
},
["[DNT]Tarkan Dogu Energy"] = {
424657,
},
["[DNT]Elina Eser Energy"] = {
424658,
},
["[DNT]Amira Devrim Power Bar Color"] = {
424659,
},
["[DNT]Tarkan Dogu Power Bar Color"] = {
424660,
},
["[DNT]Elina Eser Power Bar Color"] = {
424661,
},
["[DNT] Racing Flourish"] = {
424667,
},
["Adalid de Lord Andestrasz"] = {
424668,
},
["Combatiente de Lord Andestrasz"] = {
424669,
},
["[DNT] Tracing Flourish"] = {
424670,
},
["Burbuja reventada"] = {
424673,
},
["Desborde salvaje"] = {
424687,
424822,
424835,
},
["Cuidados para las setas"] = {
424688,
424692,
},
["Examinar fruta"] = {
424691,
424693,
},
["Envío de serevita"] = {
424694,
},
["Envío de draconio"] = {
424695,
},
["Puñaladas sañosas"] = {
424704,
424710,
},
["Llamar a garfaonírico"] = {
424705,
424707,
},
["Marca de D'ore"] = {
424717,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Aparición de Skarden"] = {
424723,
424725,
424758,
424866,
448154,
},
["Encendiendo vela"] = {
424724,
424755,
424756,
424767,
424770,
424775,
424777,
424779,
424781,
424783,
},
["Jarabe de Fyrakk"] = {
424727,
},
["Cuidador de raíces aturdido"] = {
424729,
},
["Extraer jugo de fruta"] = {
424730,
},
["Brasero Auchenai"] = {
424731,
424733,
},
["Envío de cueros"] = {
424736,
},
["Corrupción caótica"] = {
424737,
424739,
424766,
461976,
462418,
},
["Esporas infecciosas"] = {
424738,
424741,
424750,
440185,
440187,
},
["[DNT] Summon Daughter BACKUP"] = {
424740,
},
["Comandante de campo de batalla"] = {
424742,
424840,
},
["Candles Lit [DNT]"] = {
424745,
424747,
},
["Large Candle 1 [DNT]"] = {
424751,
},
["Medium Candle 1 [DNT]"] = {
424753,
},
["Small Candle 1 [DNT]"] = {
424754,
},
["Manos verdes"] = {
424757,
424911,
439871,
1221172,
1270565,
},
["Riddle A Correct [DNT]"] = {
424763,
},
["Riddle A Wrong [DNT]"] = {
424764,
},
["Large Candle 2 [DNT]"] = {
424768,
},
["Large Candle 3 [DNT]"] = {
424769,
},
["Santuario Luz de Vela"] = {
424772,
},
["Medium Candle 2 [DNT]"] = {
424774,
},
["Medium Candle 3 [DNT]"] = {
424776,
},
["Medium Candle 4 [DNT]"] = {
424778,
},
["Small Candle 2 [DNT]"] = {
424780,
},
["Small Candle 3 [DNT]"] = {
424782,
},
["Grant Kill Credit: Riddle (any) [DNT]"] = {
424784,
},
["Unir al objetivo"] = {
424786,
1252094,
},
["Llamar a sacudidor"] = {
424789,
424790,
},
["Ciruela espinosa"] = {
424792,
424802,
424813,
},
["Llamarada lunar"] = {
424793,
424808,
424819,
425796,
},
["Rayo refractor"] = {
424795,
424805,
448207,
452738,
464888,
},
["Cierva chamuscada"] = {
424796,
},
["Vulnerabilidad caótica"] = {
424797,
},
["Erupción hinchada"] = {
424798,
},
["Hinchazón inestable"] = {
424801,
},
["Fiery Metamorphosis - PUBLIC - do not display auras [DNT]"] = {
424806,
},
["Envío de telas"] = {
424810,
},
["Llevar cera"] = {
424814,
},
["Colisión a alta velocidad"] = {
424815,
424817,
424818,
424821,
},
["Arrojar cera"] = {
424816,
450330,
},
["Llamas extinguidas"] = {
424820,
},
["Envío de comida"] = {
424823,
},
["Plumas ardientes"] = {
424825,
},
["Pluma ardiente"] = {
424826,
424827,
424828,
424829,
},
["Recuerdos tormentosos"] = {
424833,
},
["Spawn Bosses [DNT]"] = {
424834,
},
["Cosmetic Aura: Dragons 1 [DNT]"] = {
424839,
},
["Atadura de lazorraíz"] = {
424845,
424917,
},
["Comesueños"] = {
424846,
},
["Visiones del más allá"] = {
424847,
426515,
427403,
},
["Sueños delirantes"] = {
424848,
425243,
},
["Terror demoníaco"] = {
424849,
},
["Sueños devastadores"] = {
424850,
427407,
},
["Augurio elemental"] = {
424851,
},
["Majestuosidad colosal"] = {
424852,
},
["Tenacidad de Kalimdor"] = {
424853,
},
["Salvación onírica"] = {
424854,
425127,
},
["Sueños del submundo"] = {
424855,
},
["Suministros apilados apresuradamente"] = {
424858,
424859,
424860,
424873,
424874,
424875,
424880,
424894,
},
["Riddle B Correct [DNT]"] = {
424861,
},
["Riddle B Wrong [DNT]"] = {
424862,
},
["Minor Finds - Monster Transformation Controller [DNT]"] = {
424865,
},
["Minor Finds - Rock Transformation Controller [DNT]"] = {
424867,
},
["Riddle C Correct [DNT]"] = {
424868,
},
["[DNT] AI Cast Cover"] = {
424869,
424878,
424928,
425761,
},
["Riddle C Wrong [DNT]"] = {
424870,
},
["Vegetales oníricos aireados"] = {
424871,
},
["Envío de khaz'gorita"] = {
424876,
},
["Caracoles a las tres especias"] = {
424877,
},
["Destrozatierra"] = {
424879,
448218,
448220,
},
["Envío de pellejos"] = {
424881,
},
["Cart Ride Dummy Aura [DNT]"] = {
424882,
428805,
428806,
428807,
428815,
},
["Lanza de vides"] = {
424890,
424891,
424897,
424944,
424950,
424954,
},
["Spawn Spell - Monster Bunny 1 [DNT]"] = {
424898,
427032,
427205,
},
["Envío de dorados de aleta insular"] = {
424899,
},
["Spawn Spell - Monster Bunny 2 [DNT]"] = {
424900,
427034,
427207,
},
["Lazorraíz estrecha"] = {
424902,
},
["Púa volátil"] = {
424903,
424908,
424909,
448195,
452161,
},
["Kabum"] = {
424907,
},
["Amado"] = {
424912,
1236669,
},
["Spawn Spell - Rock Bunny [DNT]"] = {
424914,
427036,
427213,
},
["Riddle D Correct [DNT]"] = {
424915,
},
["Bomba de llama de las sombras"] = {
424920,
424960,
425300,
425313,
425316,
430034,
},
["Riddle E Correct [DNT]"] = {
424922,
},
["Riddle F Correct [DNT]"] = {
424923,
},
["Riddle G Correct [DNT]"] = {
424926,
},
["Tazón de sopa abundante"] = {
424927,
},
["Riddle H Correct [DNT]"] = {
424929,
},
["Cosmetic Aura: FISH [DNT]"] = {
424938,
},
["Soltar fruta"] = {
424942,
424943,
},
["Ride Taxi [DNT]"] = {
424952,
426358,
438989,
457039,
457082,
460642,
461247,
},
["Ejército de un dragón"] = {
424955,
},
["Vela encantada"] = {
424956,
438363,
},
["Aplastamiento de realidad"] = {
424958,
425113,
451843,
451868,
},
["Espíritu de espinas"] = {
424965,
},
["Vientos de imprudencia"] = {
424974,
},
["Tácticas oníricas"] = {
424975,
},
["Resguardo de Merithra"] = {
424985,
},
["[DNT]Mellek Energy"] = {
424995,
},
["[DNT]Mellek Power Bar Color"] = {
424996,
},
["Dejar de perseguir semilla onírica"] = {
425000,
},
["[DNT]Summon Light Zombie Ping"] = {
425019,
},
["Frondasueño restaurada"] = {
425023,
425024,
},
["Frenesí inmolador"] = {
425033,
425034,
},
["En busca de aliados"] = {
425036,
},
["Descarga enhebrada"] = {
425038,
425039,
426147,
426154,
},
["Salva de oleada putrefacta"] = {
425040,
448276,
},
["faerie knock up [DNT]"] = {
425041,
},
["Oleada de esporas"] = {
425042,
},
["Reposo de Velen"] = {
425046,
425049,
1240363,
},
["Gravedad oscura"] = {
425048,
425052,
426160,
},
["Entusiasta del arrullo"] = {
425051,
},
["[DNT] Join the Fight!"] = {
425053,
425058,
},
["[DNT] Plant Jokes - Set 2 - Random"] = {
425056,
},
["[DNT] Plant Poems - Set 2 - Random"] = {
425057,
},
["[DNT] Dummy Hit"] = {
425059,
},
["Embate umbracargado"] = {
425062,
},
["[DNT] 10.2.0 Mount Unlock - All Stages - 120 Hours"] = {
425064,
},
["Crear cera"] = {
425076,
425331,
428231,
443864,
443869,
},
["Cera"] = {
425084,
},
["Cosmetic Aura: TREE  [DNT]"] = {
425086,
},
["Cargado por Q'onzu"] = {
425087,
},
["Residuos de llama de las sombras"] = {
425093,
425368,
},
["Grant Kill Credit: Skip Riddles [DNT]"] = {
425097,
},
["[DNT] Send Event for Vyranoth to Fly"] = {
425104,
425105,
},
["Más vale pájaro en mano..."] = {
425109,
},
["Ira osuna"] = {
425114,
},
["Lanzamiento de fruta"] = {
425115,
},
["¡Mi vela!"] = {
425116,
438654,
},
["Tromba de semillas"] = {
425117,
425118,
},
["Aparición de cera"] = {
425123,
443872,
},
["Transform into sprite [DNT]"] = {
425125,
},
["Pluma feérica de Q'onzu"] = {
425126,
},
["Recientemente salvado"] = {
425128,
},
["Imagen del intruso"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
},
["Llama fraternal"] = {
425132,
425134,
425144,
},
["Devolver elemento determinado"] = {
425135,
},
["Test WS Replacement"] = {
425150,
},
["Rugido galvanizado"] = {
425152,
},
["Propagador de incendios"] = {
425153,
},
["Marca sañosa"] = {
425154,
425180,
},
["Marca radiante"] = {
425156,
},
["Maintain Summons [DNT]"] = {
425157,
463219,
},
["Dummy Ping - Done [DNT]"] = {
425159,
},
["Trigger Spell, Controller [DNT]"] = {
425160,
},
["Sky Battle Time [DNT]"] = {
425161,
},
["Dummy Aura, validates client scene [DNT]"] = {
425162,
},
["Ping to cancel summoned dragon mount [DNT]"] = {
425164,
},
["Grant Kill Credit: Q'onzu Rumor [DNT]"] = {
425167,
},
["Abandon Spell - Cancel Aura [DNT]"] = {
425174,
434631,
436283,
436572,
1219042,
1220397,
},
["Teleport Myself"] = {
425175,
},
["Estallido de espinas"] = {
425181,
1246588,
1246734,
},
["[DNT ]Moonkin Jump Cancel All"] = {
425192,
},
["Tejido excepcional"] = {
425196,
},
["Velen Guardian [DNT]"] = {
425199,
425201,
},
["Hatuun Guardian [DNT]"] = {
425202,
425203,
},
["Destroy First Crystal [DNT]"] = {
425208,
},
["Marcando ubicación"] = {
425220,
},
["Destroy Crystal [DNT]"] = {
425221,
425286,
425287,
425320,
425322,
},
["Cover [DNT]"] = {
425222,
425223,
1229006,
1229009,
1229010,
1229011,
1229012,
1251422,
1295931,
},
["Estabilidad despierta"] = {
425240,
425244,
425248,
426924,
426927,
426928,
},
["Fuego inestable"] = {
425241,
},
["Portal al Sueño Esmeralda"] = {
425242,
},
["Floración onírica"] = {
425249,
425468,
425469,
425470,
425596,
425793,
425962,
425963,
425964,
426161,
426334,
},
["Somnobúho"] = {
425250,
},
["Contrato: Celadores Oníricos"] = {
425263,
425305,
425306,
425308,
},
["Fel Effects [DNT]"] = {
425278,
},
["Actitud de hacha y cuchillo"] = {
425282,
},
["Actitud de hacha y espada"] = {
425283,
},
["Crear vela"] = {
425288,
425289,
},
["Sueños calcinados"] = {
425298,
425299,
},
["Fungiexplosión"] = {
425315,
425318,
425319,
},
["Extinguir vela"] = {
425324,
425328,
428230,
443870,
},
["Draco fantástico exuberante"] = {
425338,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Llama de Fyr'alath"] = {
425345,
428960,
428961,
429014,
430442,
431300,
431301,
431302,
},
["Raíces de Amirdrassil"] = {
425346,
432427,
432428,
},
["¡Bombomba!"] = {
425347,
},
["Equipo de ensueño"] = {
425360,
425361,
425362,
425389,
},
["Fuego cauterizante"] = {
425363,
},
["Engendro de antárbol"] = {
425369,
},
["[DNT] Sleepy Sheep Kill Credit"] = {
425371,
},
["Lanzamiento piroclástico"] = {
425374,
425376,
},
["[DNT] Make player eligible for superbloom"] = {
425375,
},
["[DNT] Rambleshire Conversation Starter"] = {
425377,
},
["[DNT] Overheated"] = {
425378,
427558,
},
["Pulso ígneo"] = {
425381,
425384,
},
["[DNT] Give players stuff for Seed Planting"] = {
425383,
},
["[DNT] Rambleshire Training Aura"] = {
425387,
},
["Ráfagas de llamas"] = {
425392,
425395,
425396,
430040,
},
["Aliento sofocante"] = {
425394,
425459,
},
["Control remoto de T.O.B.I."] = {
425399,
428367,
430206,
430227,
},
["Espinas oníricas"] = {
425402,
425407,
},
["Guardian Despawn Ping [DNT]"] = {
425404,
425405,
},
["Espíritu lobo guardián"] = {
425406,
425408,
},
["[DNT] Channel to De-Energize Object"] = {
425409,
},
["[DNT] Teleport to superbloom"] = {
425411,
},
["Dracorreptante de Gladiador glauco"] = {
425416,
},
["Espíritu pantera guardián"] = {
425426,
425427,
},
["Espíritu alado guardián"] = {
425432,
425434,
},
["Defensora candente"] = {
425435,
},
["Vides abrasadoras"] = {
425437,
},
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["Espinas ardientes"] = {
425441,
425448,
426203,
426206,
426209,
},
["Sargento Pam"] = {
425454,
},
["Tormenta de pétalos"] = {
425455,
425456,
425457,
1259716,
},
["Corazón máculo"] = {
425461,
},
["Necesitado"] = {
425471,
},
["Bendición del Sueño"] = {
425478,
425479,
426309,
429709,
},
["Ascuas oscuras"] = {
425484,
426375,
},
["Fuerte aroma"] = {
425488,
},
["[DNT] Reveal Yourself!"] = {
425490,
},
["[DNT] Go away!"] = {
425491,
},
["Fauces infernales"] = {
425492,
425494,
429672,
},
["Forma de pato"] = {
425493,
},
["Agresión arrinconada"] = {
425495,
425496,
},
["Semilla de crecimiento rápido"] = {
425503,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Ascuas cercenadas"] = {
425509,
},
["Idle Ping [DNT]"] = {
425511,
},
["Explosión onírica"] = {
425516,
},
["Liberación de la Luz"] = {
425518,
431562,
433674,
433732,
},
["[DNT] Spawn a Smelly"] = {
425523,
},
["Tormenta de fuego arremolinada"] = {
425527,
425530,
429707,
},
["Fatiga onírica"] = {
425531,
},
["Mensaje urgente de Melsysra"] = {
425532,
},
["Mordisco ferviente"] = {
425534,
},
["[DNT] Clean-up"] = {
425535,
},
["Frenesí de topos"] = {
425536,
},
["Reposo del viento"] = {
425537,
425663,
},
["Vuelo rápido rasante"] = {
425539,
},
["Explosión onírica fuerte"] = {
425540,
},
["Maintain Aura: Melsysra [DNT]"] = {
425542,
},
["[DNT] Recently Smelled"] = {
425543,
},
["La Llama Sagrada"] = {
425544,
},
["Protective Ward [DNT]"] = {
425545,
},
["[DNT] Spawn first clue"] = {
425558,
},
["[DNT] Spawn second clue"] = {
425559,
},
["[DNT] Spawn third clue"] = {
425560,
},
["Mordisco despreciable"] = {
425561,
427929,
},
["[DNT] Ultimate Solve Warning"] = {
425566,
},
["Muro de odio"] = {
425571,
},
["Fulgor explosivo"] = {
425576,
425592,
425602,
425607,
425652,
433135,
},
["Recoger cera"] = {
425577,
},
["Presencia enriquecedora"] = {
425579,
425707,
425849,
425850,
425851,
},
["[DNT] Summon Ice Patch"] = {
425583,
},
["Insignia de los Celadores Oníricos"] = {
425586,
425587,
425588,
425590,
429240,
},
["Explosión nocturna"] = {
425594,
},
["[DNT] Cosmetic - Runebear Wear Glasses"] = {
425599,
},
["Left Beam [DNT]"] = {
425605,
},
["Llama potenciadora"] = {
425606,
425610,
},
["Cosmetic Aura: STINK [DNT]"] = {
425608,
},
["Cosmetic Aura: STINK 2 [DNT]"] = {
425613,
},
["[DNT] Sansok Greeting - Welcome"] = {
425620,
},
["[DNT] Sansok Greeting - Can you help?"] = {
425622,
},
["[DNT] Sansok Greeting - Thank you"] = {
425623,
},
["[DNT] Summon Spriggan"] = {
425625,
428328,
},
["Axe Corpse"] = {
425632,
},
["Sword Corpse"] = {
425633,
},
["Knife Corpse"] = {
425634,
},
["[DNT] First Clue Found"] = {
425635,
},
["[DNT] Second Clue Found"] = {
425636,
},
["[DNT] Third Clue Found"] = {
425637,
},
["[DNT] Their Moss Our Gain Kill Credit"] = {
425640,
},
["¡Que estallen las bombombas!"] = {
425641,
},
["[DNT] Get Bombs"] = {
425642,
},
["Raíces fatídicas"] = {
425648,
425659,
425660,
},
["Toxina de vainita"] = {
425650,
425658,
},
["Pluma caída"] = {
425655,
425656,
425657,
427652,
429592,
429908,
},
["PvP Rune Stealth Visual (New)"] = {
425661,
},
["PvP Rune Cooldown Visual (New)"] = {
425662,
},
["Misil azotador de llama de las sombras"] = {
425664,
},
["¡Tótem listo!"] = {
425665,
},
["Remove Corpse"] = {
425666,
},
["Invocar tótem de Roska"] = {
425667,
},
["Right Beam [DNT]"] = {
425670,
},
["Runes [DNT]"] = {
425675,
},
["Invocar garraumbría esquivo"] = {
425678,
},
["Invocar garraumbría picoférreo esquivo"] = {
425679,
},
["Invocar garfaonírico esquivo"] = {
425680,
},
["Invocar oso erizado esquivo"] = {
425682,
},
["Invocar oso erizado pielzarza esquivo"] = {
425683,
},
["Invocar sableonírico esquivo"] = {
425684,
},
["Invocar ciervo del claro esquivo"] = {
425687,
},
["Invocar sableonírico dienteluna esquivo"] = {
425688,
},
["Invocar ciervo del claro pezuñapresta esquivo"] = {
425689,
},
["Cuna de la naturaleza"] = {
425693,
},
["[DNT] Look Normal"] = {
425696,
},
["Dream Dissolve Out and In"] = {
425699,
},
["Event Tracker"] = {
425700,
},
["Azote de llama de las sombras"] = {
425701,
},
["Paliza arcana"] = {
425706,
},
["Manía creciente"] = {
425709,
},
["Descomposición cinérea"] = {
425719,
425721,
},
["Spawn Crystals [DNT]"] = {
425731,
},
["Cansancio extremo"] = {
425739,
},
["Fruta del dragón al escabeche iridiscente"] = {
425763,
},
["Cancel Rider Cast [DNT]"] = {
425766,
},
["[DNT] Mass Cancel WAT"] = {
425767,
},
["De-Energize Object Clone Ping [DNT]"] = {
425768,
},
["Don de Fusión de las Sombras"] = {
425769,
425775,
},
["Sabiduría arcaica"] = {
425770,
},
["Trabajar"] = {
425779,
469977,
1260503,
1286545,
1303769,
},
["Llevar Segundo aliento a la barra de acción"] = {
425783,
},
["[DNT] Caerheart 02 Phasing"] = {
425784,
},
["[DNT] Caerheart 02 Phasing Undo"] = {
425785,
},
["Collision Warning Trigger"] = {
425786,
},
["Desvanecedor de memoria"] = {
425788,
},
["Invocar pielespina esquivo floreciente"] = {
425792,
},
["Sudario del protector"] = {
425795,
},
["Invocar guardián del claro glauco esquivo"] = {
425799,
},
["Inferno envolvente"] = {
425800,
425822,
},
["[DNT] Caerheart 04 Phasing"] = {
425802,
},
["[DNT] Caerheart 04 Phasing Undo"] = {
425803,
},
["[DNT] Received Tracing Instructions"] = {
425811,
},
["[DNT] Received Racing Instructions"] = {
425812,
},
["Botella de luz"] = {
425813,
},
["Summon Dark Entity [DNT]"] = {
425814,
},
["Polen flamígero"] = {
425816,
},
["Savia flamígera"] = {
425819,
425820,
},
["Quemadura de polen"] = {
425821,
},
["Golpes de furia"] = {
425830,
},
["Base transmrgleada"] = {
425837,
},
["Esencia incandescente"] = {
425838,
426327,
430170,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Boat Trip - Fade to Black"] = {
425840,
425981,
},
["[DND] Magical Murloc Monument"] = {
425843,
},
["Transformrglado"] = {
425846,
},
["Aliento del Sueño"] = {
425847,
},
["Wave Phase [DNT]"] = {
425852,
},
["Spawn Wave 1 [DNT]"] = {
425855,
},
["Semilla onírica"] = {
425856,
},
["Alimentación de la penumbra"] = {
425875,
},
["Flag Account Tracking Quest"] = {
425878,
},
["Infierno rastreador"] = {
425880,
425884,
425885,
426010,
426018,
426067,
426074,
426144,
426146,
428892,
430327,
},
["Brote ígneo"] = {
425888,
425889,
425890,
428636,
430020,
},
["Runa vantus: Nudorraíz"] = {
425896,
425905,
425917,
425925,
425934,
425943,
},
["Runa vantus: Igira la Cruel"] = {
425897,
425906,
425918,
425926,
425935,
425944,
},
["Runa vantus: Volcoross"] = {
425898,
425907,
425919,
425927,
425936,
425945,
},
["Runa vantus: Consejo de los Sueños"] = {
425899,
425908,
425920,
425928,
425937,
425946,
},
["Runa vantus: Larodar"] = {
425900,
425909,
425921,
425929,
},
["Runa vantus: Yescal Sabioveloz"] = {
425901,
425912,
425923,
425932,
425941,
425948,
},
["Runa vantus: Fulguron"] = {
425902,
},
["Runa vantus: Fyrakk, el Llameante"] = {
425903,
425913,
425924,
425933,
425942,
425949,
},
["Runa vantus: Nymue"] = {
425904,
425910,
425922,
425930,
},
["Runa Vantus: Fulguron"] = {
425911,
425931,
425940,
425950,
425951,
},
["Runa vantus: Amirdrassil, la Esperanza del Sueño"] = {
425914,
425915,
425916,
425954,
},
["Runa vantus: Larodar, Vigilante de la Llama"] = {
425938,
425947,
},
["Runa vantus: Nymue, Tejedora del ciclo"] = {
425939,
},
["[DNT] Reverse cast ring visual"] = {
425952,
},
["Prole rescatada"] = {
425953,
428261,
},
["Dracorreptante sinuoso: Barbilla peluda"] = {
425958,
},
["Draco ala abisal de gruta: Mandíbula con púas"] = {
425959,
},
["Draco ala abisal de gruta: Barba de tentáculos"] = {
425961,
},
["Libro de potenciación"] = {
425968,
},
["Saeta de la naturaleza"] = {
425970,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["Grímpola de leyenda glauca"] = {
425994,
},
["Potenciar efimeria resonante"] = {
425996,
},
["Explosivos inestables"] = {
425997,
425998,
425999,
},
["Letargo de flores de paz"] = {
426001,
},
["Cleansed Dream Spirit"] = {
426009,
},
["Ruptura vital"] = {
426017,
426032,
426056,
429174,
},
["Tiempos de la Carrera: Competencia exclusiva de Ysera"] = {
426026,
},
["Tiempos de la carrera: Carrera corta humeante"] = {
426027,
},
["Tiempos de la carrera: Ventura viridiscente"] = {
426028,
},
["Tiempos de la carrera: Curva de la costa"] = {
426029,
},
["Tiempos de la carrera: Competencia de copas"] = {
426030,
},
["Tiempos de la carrera: Paso esmeralda"] = {
426031,
},
["Ensueño"] = {
426037,
},
["[DNT] VS Mode Start"] = {
426041,
},
["[DNT] VS Mode Client Scene Aura"] = {
426046,
},
["Validation Aura [DNT]"] = {
426050,
440074,
465043,
1226626,
1231187,
},
["Kill Credit Send [DNT]"] = {
426051,
428132,
428133,
428134,
428135,
429156,
},
["Kill Credit Send Offering Choice [DNT]"] = {
426052,
},
["[DNT] Combat Threat Reset"] = {
426054,
426055,
},
["No ellos mismos"] = {
426057,
},
["Velen Beam [DNT]"] = {
426058,
},
["Hatuun Beam [DNT]"] = {
426059,
},
["Azuloo"] = {
426060,
},
["Aroma tóxico"] = {
426071,
},
["Sir Waxbeard/Mole Copy Damage Aura [DNT]"] = {
426073,
},
["Marca del somnobúho durmiente"] = {
426075,
},
["Aiding the Accord - Superbloom - Quest Complete [DNT]"] = {
426077,
},
["Aiding the Accord - Emerald Bounty - Quest Complete [DNT]"] = {
426078,
},
["Salva de toxinas"] = {
426079,
},
["[DNT] VS Mode Vehicle Interact"] = {
426081,
},
["[DNT] VS Mode Vehicle Controller Aura"] = {
426089,
},
["[DNT] Sleepy Sheep Renaming"] = {
426095,
},
["[DNT] VS Mode Vehicle Target Channel"] = {
426099,
},
["(DNT) Cargo - Crystal"] = {
426105,
},
["[DNT] Force Face Camera Creature"] = {
426112,
},
["Hoja de retorno"] = {
426113,
},
["Cuchilla retorcida"] = {
426114,
426253,
427430,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Teletransporte: El Alba del Infinito"] = {
426121,
},
["Establecer mapa de piedra angular: El Alba del Infinito: Caída de Galakrond"] = {
426122,
},
["Establecer mapa de piedra angular: El Alba del Infinito: El Ascenso de Murozond"] = {
426123,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
},
["Luz oscura"] = {
426127,
426152,
},
["Teletransporte: Trono de las Mareas"] = {
426132,
426464,
},
["Druid of the Flame - Flamethrower"] = {
426134,
},
["Escarabajo sueñonato"] = {
426137,
},
["[DNT] Rambleshire Basilisk Sleep"] = {
426138,
},
["[DNT] Cone Attack"] = {
426141,
},
["[DNT] Periodic Attack Aura Cone"] = {
426142,
},
["Mente paranoica"] = {
426145,
},
["Pezuña onírica"] = {
426148,
},
["[DNT] Face Dest Top Down"] = {
426151,
},
["Hiedra"] = {
426156,
},
["Memo"] = {
426168,
},
["Crear collar de plumas de somnobúho"] = {
426169,
},
["Test Target Cover Spell"] = {
426170,
},
["Crear marca del somnobúho durmiente"] = {
426172,
},
["[DNT ]Play Conversation"] = {
426177,
},
["Saqueando plumas cuidadosamente"] = {
426183,
},
["Siestu"] = {
426187,
},
["Dormi"] = {
426193,
},
["Statue Shrine Visual"] = {
426204,
},
["Recientemente revivido"] = {
426208,
465627,
},
["Devenir de la vida"] = {
426211,
},
["Wolf Treasure Stalker [DNT]"] = {
426216,
},
["[DNT] Abort"] = {
426220,
},
["Velen Stone [DNT]"] = {
426222,
},
["Hatuun Stone [DNT]"] = {
426224,
},
["Romuul Stone [DNT]"] = {
426226,
},
["Ataanya Stone [DNT]"] = {
426227,
},
["Arzaal Stone [DNT]"] = {
426228,
},
["Boros Stone [DNT]"] = {
426229,
},
["Nobundo Stone [DNT]"] = {
426230,
},
["Ishanah Stone [DNT]"] = {
426231,
},
["Naielle Stone [DNT]"] = {
426234,
},
["Akama Stone [DNT]"] = {
426238,
},
["Coalescencia ardiente"] = {
426242,
426249,
426256,
431314,
431315,
},
["[DNT] Beckon Trigger"] = {
426248,
},
["Interactuar con actualizador"] = {
426250,
},
["Stone Credit [DNT]"] = {
426255,
},
["Piroaporreo"] = {
426259,
426260,
440627,
},
["Ensueño ardiente de Larodar"] = {
426262,
},
["Chi-Ji, la Grulla Roja"] = {
426268,
437072,
437108,
},
["Barrera de zarzas"] = {
426269,
426297,
426382,
},
["Recientemente desplumado"] = {
426272,
},
["Mareas de Kul Tiras"] = {
426274,
},
["Llave de lucha con una mano"] = {
426275,
426277,
426278,
440490,
443781,
448026,
},
["Bendición salvaje de Zandalar"] = {
426276,
},
["Susurros de Rasganorte"] = {
426279,
},
["Luz de los Reinos del Este"] = {
426280,
},
["Vestigios de la Fuente de la Noche"] = {
426281,
},
["Maestría en especias pandaren"] = {
426282,
},
["Herida rematadora"] = {
426284,
},
["Fuego forestal"] = {
426285,
426286,
426290,
426305,
},
["Delirios de grandeza de Fulguron"] = {
426288,
},
["Furia llameante"] = {
426289,
426306,
},
["Vínculo llameante"] = {
426295,
427964,
},
["Flaming Tether [DNT]"] = {
426296,
},
["Strong-arm [DNT]"] = {
426299,
426300,
426635,
},
["Rising Flames [DNT]"] = {
426304,
},
["Infección del Vacío"] = {
426308,
426314,
},
["Quintaesencia onírica"] = {
426312,
},
["Kal'andu"] = {
426319,
},
["Zarzas restauradoras"] = {
426321,
},
["Zarzas vigorizantes"] = {
426322,
},
["Pluma de la amistad"] = {
426328,
},
["Yelmo onírico floreciente"] = {
426332,
426386,
},
["Party Visible [DNT]"] = {
426333,
},
["Marca del Umbracrin"] = {
426335,
},
["¡Empapar!"] = {
426337,
426342,
},
["Pesadilla cruel de Igira"] = {
426339,
},
["[DNT] Gossip Ping"] = {
426340,
},
["Fantasía aviar de Yescal"] = {
426341,
},
["Semillo"] = {
426343,
},
["Andanada de cristales"] = {
426345,
449069,
449070,
},
["Marca del sableonírico ojoagudo"] = {
426354,
},
["Polvezco"] = {
426355,
},
["Somnolino"] = {
426357,
},
["Antorcha de cueva de Attica"] = {
426360,
443037,
},
["PRUEBA - Tótem de tasa de recuperación del tiempo de reutilización de IA veloz"] = {
426363,
},
["Oscuridad fría"] = {
426365,
},
["[dnt] spawn visuals"] = {
426367,
},
["Cuchillada de flama oscura"] = {
426368,
426369,
426370,
426371,
426373,
426374,
426392,
},
["Calcetines festivos"] = {
426377,
426379,
},
["Botella de perfume descartada"] = {
426380,
},
["Examinar cajón sospechoso"] = {
426381,
},
["[DNT] Toxic Visual"] = {
426383,
},
["Raíces protectoras"] = {
426385,
},
["Cardón agostado"] = {
426387,
427160,
},
["Sueño aletargado"] = {
426388,
426603,
},
["Polen corrosivo"] = {
426390,
},
["Sueño floreciente"] = {
426391,
426409,
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["Metamorfosis ardiente"] = {
426398,
429143,
},
["Explosión de espinas"] = {
426405,
},
["Andanada de piedras"] = {
426407,
426408,
426417,
},
["Teletransporte: El Sempibrote"] = {
426410,
},
["[DNT]Empowered Feather Visual"] = {
426413,
432367,
},
["Sootsnout Target [DNT]"] = {
426418,
426419,
},
["Proyectar hacia el Sueño"] = {
426425,
426430,
427282,
427284,
429712,
429722,
},
["Marca del sableonírico siempreverde"] = {
426426,
},
["Portal onírico"] = {
426427,
426428,
426529,
426530,
428959,
429343,
429849,
430411,
430412,
},
["Habitante de la Llama"] = {
426431,
426486,
},
["Sobre alas ardientes"] = {
426432,
426480,
426481,
},
["Vínculo glauco"] = {
426434,
426468,
426474,
426552,
426554,
},
["[DNT] Rambleshire Durzan Interaction"] = {
426435,
},
["Kobold Lt Damage Reduction From Lt"] = {
426436,
},
["Cosmetic - Fire (with Sound) - Small"] = {
426437,
},
["Disipación en masa mejorada"] = {
426438,
},
["Marca del garfaonírico azabache"] = {
426439,
},
["[DNT] Conversation Trigger"] = {
426440,
428396,
428640,
428754,
428755,
428756,
1227057,
},
["Recuperación de Explosión de espinas"] = {
426450,
},
["Marca de la matriarca garfaonírica"] = {
426455,
},
["Marca del garfaonírico pujante"] = {
426457,
},
["Escama del bagre prismático"] = {
426459,
},
["Marca del oso erizado glauco"] = {
426460,
},
["Muestra de pelaje de oso erizado polinizado"] = {
426462,
},
["Marca del garraumbría margoso"] = {
426465,
},
["Q'onzu Cave Name Override [DNT]"] = {
426471,
},
["Marca del garraumbría nevado"] = {
426473,
},
["Marca del venado onírico exuberante"] = {
426475,
},
["Marca del venado onírico áurico"] = {
426476,
427956,
},
["Marca del venado onírico humeante"] = {
426477,
},
["Pluma de somnobúho llameante"] = {
426478,
},
["Marca del oso rúnico hibernante"] = {
426483,
},
["Runa sobrecargada"] = {
426484,
},
["Garra bendecida por la luna"] = {
426485,
},
["[DNT] Tracking Quest: Draenei Heritage"] = {
426497,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["Raíces nudosas"] = {
426500,
426513,
426514,
463433,
},
["[DNT] Tracking Quest: Troll Heritage"] = {
426505,
},
["DNT - Valdrakken Accord - Rank 26 - Netherdrake and Whimsydrake Armor Fixup"] = {
426509,
},
["DNT - Loamm Niffen - Rank 19 - Netherdrake and Whimsydrake Helm Fixup"] = {
426510,
},
["[DNT] Beckon Ping"] = {
426518,
},
["Fire Sprite Test"] = {
426528,
},
["Aparición de azotador"] = {
426532,
},
["Tormento agostador"] = {
426535,
},
["Napias"] = {
426539,
},
["Elmer"] = {
426540,
},
["Saeta rúnica"] = {
426541,
},
["[DNT] Show Gossip Ping"] = {
426542,
},
["Pícea"] = {
426544,
},
["Enebro"] = {
426545,
},
["Teleport to Q'onzu [DNT]"] = {
426546,
},
["Zarza abrasadora"] = {
426548,
426616,
426617,
},
["[DNT] Music Aura"] = {
426550,
},
["Llama aniquiladora"] = {
426553,
426564,
},
["Señales de advertencia"] = {
426555,
},
["¡Muestra gratis!"] = {
426556,
},
["Hidromiel cinéreo"] = {
426557,
426558,
426562,
434695,
},
["Gift>Cheer [DNT]"] = {
426559,
},
["Conversation Aura: Talk/Question/Gift [DNT]"] = {
426560,
},
["Vínculo efímero"] = {
426563,
},
["¡ARDIENDO!"] = {
426565,
},
["Peste natural"] = {
426568,
},
["Dolor de Lukou"] = {
426572,
},
["Encontrar vínculo"] = {
426573,
},
["Cura de esqueje"] = {
426575,
},
["Carga de magma"] = {
426578,
},
["Secreto aturdidor"] = {
426588,
},
["Bilis glotona"] = {
426590,
},
["Arte sombrío"] = {
426594,
},
["Técnicas de las sombras"] = {
426595,
},
["[DNT] Heart Fireworks"] = {
426610,
},
["[DNT]Fire Beam Area Trigger Check"] = {
426615,
},
["Asalto reptil"] = {
426618,
428291,
},
["Llave de cabeza con una mano"] = {
426619,
},
["Hologema sobrante"] = {
426620,
426621,
426622,
},
["Agradecimiento de esqueje"] = {
426624,
426631,
},
["[DNT] Face Dest Client Cast Spell Aura"] = {
426634,
},
["Escapada romántica"] = {
426636,
},
["Escapada emocionante"] = {
426637,
},
["Escapada de relajación"] = {
426638,
},
["Desanimado"] = {
426641,
},
["Esqueje de antárbol humeante"] = {
426642,
427177,
},
["Tromba ácida"] = {
426645,
426727,
432393,
432394,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["El mejor amigo de Pip"] = {
426647,
},
["Songstaff of the Crane"] = {
426648,
},
["Escapada a Colinas Pardas"] = {
426654,
},
["Fuego fatuo servicial"] = {
426658,
},
["Mandíbulas afiladas"] = {
426659,
426660,
},
["[DNT] Flower Cleanup"] = {
426661,
},
["[DNT] Flower Random Encounters"] = {
426665,
},
["Champiñones salvajes"] = {
426669,
429680,
},
["[DNT] Summon Norana Morninglight"] = {
426671,
},
["El mejor amigo de Urctos"] = {
426672,
},
["Mandíbulas eléctricas"] = {
426673,
426675,
426681,
448002,
},
["El mejor amigo de Aerwynn"] = {
426676,
},
["Descarga de llama de vela"] = {
426677,
},
["Poste para búhos"] = {
426679,
},
["Corteza de Amirdrassil"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
},
["Saeta volátil"] = {
426684,
426685,
},
["Salpicadura volátil"] = {
426689,
},
["[DNT] Bee Flower"] = {
426704,
},
["[DNT] Lasher Flower"] = {
426705,
},
["[DNT] Critter Flower"] = {
426706,
},
["Alimaña curiosa"] = {
426709,
427314,
},
["¡Eso no era una flor!"] = {
426711,
},
["Oscuridad colapsada"] = {
426712,
426713,
426714,
426715,
426717,
426719,
426720,
426721,
426722,
426723,
426724,
445996,
446008,
},
["Destrucción abrasadora"] = {
426725,
},
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["Emblema de celador onírico"] = {
426729,
427475,
427623,
428818,
428836,
428839,
428890,
428980,
428982,
},
["Rompecaparazones"] = {
426741,
},
["[DNT] Fiery Ancient Achievement Stalker - Spawn Cosmetics"] = {
426744,
},
["[DNT] Fiery Ancient Achievement Stalker - Area Trigger"] = {
426749,
},
["[DNT] Fiery Ancient Achievement Stalker - On Fire Aura"] = {
426750,
},
["[DNT] Despawn Sprucecrown and Clarelle"] = {
426755,
},
["Asistencia en el calabozo"] = {
426756,
},
["Cámara prestada"] = {
426767,
426769,
},
["Arrebato del Vacío"] = {
426771,
426786,
},
["Tomar foto"] = {
426772,
1256054,
1283401,
},
["Naz'jar Tempest Witch Cosmetics"] = {
426774,
},
["Lluvia ígnea"] = {
426785,
426788,
426789,
426795,
426843,
426844,
426977,
},
["Descomposición sombría"] = {
426787,
426793,
451101,
451102,
},
["Explosión nula"] = {
426796,
426797,
426808,
426835,
1216048,
1247419,
1247495,
1254900,
1254910,
1254927,
1266971,
},
["Olla destruida"] = {
426799,
426856,
426857,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Esporas replicantes"] = {
426809,
},
["Don de Urctos"] = {
426810,
432329,
},
["Corrupción de llama de las sombras"] = {
426815,
},
["Flor inofensiva"] = {
426817,
},
["PH.Melee spell"] = {
426818,
},
["Ídolo de serpiente enroscada"] = {
426827,
426840,
427056,
427057,
427058,
},
["A distancia"] = {
426828,
426829,
426830,
},
["Guadaña de Cristalia"] = {
426838,
426839,
429417,
429419,
432470,
},
["Fusión fría"] = {
426845,
426846,
426849,
},
["Esclusa de aire"] = {
426853,
460685,
462053,
1246744,
},
["Salva de la naturaleza"] = {
426854,
428995,
},
["Carne humeante"] = {
426858,
},
["Escapada a Nagrand"] = {
426859,
},
["Void earth elemental Cosmetic"] = {
426862,
},
["Disolución de esparcellamas"] = {
426864,
426867,
426868,
426870,
},
["Superacometida"] = {
426875,
426876,
},
["Greenstone Stalactite (DNT)"] = {
426877,
},
["Portador de cera"] = {
426879,
426885,
},
["Conversión umbría"] = {
426880,
},
["[DNT] Gift Delivery"] = {
426881,
},
["Cartera de emblemas de ensueño de draco reluciente"] = {
426882,
},
["¡Tonk!"] = {
426883,
432135,
456823,
1233209,
},
["Escapada a Feralas"] = {
426886,
},
["Devoraluz"] = {
426887,
1301317,
1301333,
1301334,
1301336,
},
["Golpe despedazador"] = {
426890,
},
["Llevando una vela"] = {
426892,
426896,
},
["Extenuación"] = {
426897,
},
["Espada en mano"] = {
426899,
},
["[DNT] Clone Despawn"] = {
426903,
427614,
445253,
1237034,
1245147,
1266352,
},
["[DNT] Durzan Stun"] = {
426904,
},
["[DNT] Durzan Fed"] = {
426909,
},
["Armonizada recientemente"] = {
426910,
},
["Carta en mano"] = {
426915,
},
["Flores en mano"] = {
426918,
443809,
},
["Aire inestable"] = {
426921,
},
["Libro de favores en mano"] = {
426922,
},
["Copos de pez"] = {
426934,
428109,
},
["[DNT] Summon Nae'dra"] = {
426935,
},
["Nidada resplandeciente de emblemas de ensueño de vermis"] = {
426937,
},
["Buqué de emblemas de ensueño de Aspecto viridescente"] = {
426939,
},
["Montón de cera"] = {
426941,
},
["Penumbra creciente"] = {
426943,
},
["Elevación de pez"] = {
426948,
},
["Keep Battlefield Active [DNT]"] = {
426949,
},
["Dentro del túnel secreto"] = {
426954,
},
["Garfaonírico ola primaveral"] = {
426955,
},
["Transform: Invisible Stalker + ImmunePC/NPC"] = {
426957,
},
["Disolver piedras de recuerdos"] = {
426959,
426960,
431426,
},
["Invocar mota onírica"] = {
426961,
},
["Consumido por el fuego"] = {
426962,
426963,
429777,
429778,
429779,
429780,
429783,
429784,
},
["Anillo"] = {
426965,
},
["Cartera de emblemas de ensueño de draco"] = {
426966,
},
["Whisper"] = {
426970,
426971,
},
["Perturbación espacial"] = {
426974,
426982,
},
["Lluvia cinérea"] = {
426986,
426989,
1281525,
1281526,
},
["Barril de vino en mano"] = {
427003,
},
["[DNT] Sword Trigger"] = {
427004,
},
["Guiando a un cachorro"] = {
427006,
},
["[DNT] Cosmetic - Intermission FX"] = {
427008,
427019,
},
["[DNT] Puppy Trigger"] = {
427009,
},
["[DNT] Rum Trigger"] = {
427013,
},
["Orden de Pip"] = {
427016,
},
["[DNT] Polymorph Bomb Blocker"] = {
427018,
},
["Barrera onírica"] = {
427021,
},
["Spawn Spell - Artifact Bunny 2[DNT]"] = {
427029,
},
["Frenesí de enjambre"] = {
427035,
},
["[DNT] Despawn Puppy"] = {
427039,
},
["Garfaonírico ocre"] = {
427041,
},
["Garfaonírico suaviníveo"] = {
427043,
},
["Dormilón"] = {
427044,
},
["Tótem de viento de Roska"] = {
427046,
427048,
},
["Yvelyn"] = {
427050,
427051,
427827,
427839,
427845,
},
["Oportunista"] = {
427054,
427055,
436462,
444774,
456120,
},
["[DNT] Ping Current Target"] = {
427060,
},
["Ankh de reencarnación"] = {
427064,
427071,
443858,
443988,
},
["Abrazo de Fyr'alath"] = {
427075,
},
["[DNT]Dream Ephemera Infusion Kill Credit"] = {
427077,
},
["Cuarzo crujiente"] = {
427079,
},
["[DNT]Player Lost Dream Infusion"] = {
427083,
},
["[DNT] Fungarian Mind Rot"] = {
427085,
427094,
427095,
},
["(DNT) Knockback!"] = {
427092,
},
["Ronk"] = {
427104,
},
["Blue Bandana [DNT]"] = {
427105,
},
["Red Bandana [DNT]"] = {
427107,
},
["Purple Bandana [DNT]"] = {
427108,
},
["Envío de gemas raras"] = {
427109,
},
["Vinculasueños, Telar del gran ciclo"] = {
427110,
},
["Envío de diamantes"] = {
427111,
},
["Red de los sueños"] = {
427113,
427209,
427212,
427796,
},
["Orange Bandana [DNT]"] = {
427115,
},
["[DNT] Nymue Energy Controller"] = {
427122,
},
["Xena, la bagre extravagante"] = {
427125,
427126,
},
["Conjunto: Ropa de abrigo de dragón verde elegante"] = {
427129,
},
["Esencia de pez lunar"] = {
427130,
},
["Esencia de pez solar"] = {
427134,
},
["Pescador armonizado"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["Potenciamiento radiante"] = {
427147,
427148,
},
["Potenciación aterradora"] = {
427153,
427154,
},
["La Oscuridad"] = {
427155,
427156,
473435,
},
["Llamar a engendro de la oscuridad"] = {
427157,
427158,
},
["Cambio de forma: dientes de sable"] = {
427159,
},
["Mezcla de esencia"] = {
427161,
427206,
},
["Cambio de forma: ohuna"] = {
427162,
},
["Canalizar luz"] = {
427167,
1243706,
1243714,
1243718,
1243724,
1243735,
1252131,
1252160,
},
["Cambio de forma: mordedor"] = {
427169,
},
["L1 Credit [DNT]"] = {
427171,
},
["Experimentación salvaje"] = {
427174,
},
["Crystal Beams [DNT]"] = {
427178,
},
["Miedo a la penumbra"] = {
427180,
},
["Infunde mojo en la rush'kah"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["Piedra de alquimista algari"] = {
427185,
432421,
},
["Poderío potenciado"] = {
427187,
427192,
},
["Erupción ondulante"] = {
427197,
427201,
427204,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["Vientos vigorosos"] = {
427200,
427202,
427203,
},
["Fijar energía en 50%"] = {
427210,
},
["Llamas aniquiladoras"] = {
427211,
},
["Brebajes para neutralizar"] = {
427214,
},
["Grilletes oníricos"] = {
427215,
},
["Alusín"] = {
427222,
},
["Salva de descarga de cenizas"] = {
427223,
427225,
},
["Infinigarfa"] = {
427224,
},
["Pastador estelar"] = {
427226,
},
["Tótem de tierra de Roska"] = {
427228,
427229,
},
["[DNT] Seeking Inferno"] = {
427233,
},
["Cosmetic - Run, 500%"] = {
427236,
},
["10.2 Dream Wardens Alt Rep Buff Quick Change [DNT]"] = {
427237,
427240,
},
["Reemplazar muerte con ahogar (y luego congelar)"] = {
427239,
},
["[DNT] Intermission Teleport"] = {
427243,
427244,
},
["Puño fúngico"] = {
427245,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["Contenido de carro de comida"] = {
427248,
430343,
},
["Commune Visual [DNT]"] = {
427249,
},
["[DNT] Durzan Go Away"] = {
427250,
},
["[DNT] Despawn Self"] = {
427251,
1223937,
},
["[DNT] Failure Teleport"] = {
427253,
},
["¡Rebote!"] = {
427254,
427255,
},
["Arena"] = {
427256,
},
["[DNT] Intermission Precast Periodic"] = {
427261,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Tallasueños cruel"] = {
427265,
},
["Resguardo de serpiente esmeralda"] = {
427266,
},
["Collar uroboreal"] = {
427267,
},
["Resguardo de serpiente de rubí"] = {
427268,
},
["Ira de Razageth"] = {
427270,
},
["Llama gemela"] = {
427271,
427276,
1265979,
1265980,
1265991,
},
["[DNT] Durzan Guardian"] = {
427281,
},
["Ceniza dimensional"] = {
427285,
460805,
},
["Cama de hojas improvisada"] = {
427288,
},
["Mitzy"] = {
427289,
},
["[DNT] Durzan Guardian Aura"] = {
427291,
},
["[DNT] Spellvis for Garden Shears"] = {
427295,
},
["Oleada flameante"] = {
427297,
427298,
427311,
427544,
427547,
},
["Pillaje"] = {
427300,
},
["[DNT] Platform Area Trigger Creation"] = {
427301,
434637,
434638,
},
["Visión de spriggans"] = {
427303,
},
["[DNT] Conversation Visible"] = {
427320,
},
["Bombardeo cargado"] = {
427323,
427325,
427331,
427332,
432595,
432605,
},
["Caminata por la naturaleza"] = {
427324,
},
["Cazador gilgoblin"] = {
427326,
},
["Un hongo entre nosotros"] = {
427328,
},
["Spirit Return [DNT]"] = {
427340,
430941,
},
["Sueño proyectado"] = {
427349,
427358,
},
["Ignorar"] = {
427355,
436736,
442611,
465239,
},
["Recorrido de lavaesfera"] = {
427371,
},
["Pose para una foto"] = {
427375,
},
["Cicatrices oscuras"] = {
427378,
460135,
},
["Orbe oscuro potenciado"] = {
427379,
450857,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["Champiñón espacioso"] = {
427381,
},
["Conjunto: Ajuar de zelote escarlata"] = {
427383,
},
["Expresión seria"] = {
427385,
},
["Lados"] = {
427387,
},
["[DNT] Spellvis for Drakonid Cup"] = {
427388,
},
["[DNT] Spellvis for Drakonid Jar 01"] = {
427389,
},
["[DNT] Spellvis for Drakonid Bowl 01"] = {
427390,
},
["[DNT] Spellvis for Drafting Compass 01"] = {
427391,
},
["[DNT] Spellvis for Drakonid Fork"] = {
427392,
},
["[DNT] Spellvis for Drakonid Goblet 01"] = {
427393,
},
["Spawn Spell - Repeatable - Artifact Bunny 1[DNT]"] = {
427394,
427481,
427501,
},
["Spawn Spell - Repeatable - Artifact Bunny 2 [DNT]"] = {
427395,
427502,
},
["Spawn Spell - Repeatable - Monster Bunny 2 [DNT]"] = {
427398,
427488,
427504,
},
["Spawn Spell - Repeatable - Monster Bunny 1 [DNT]"] = {
427399,
427486,
},
["Spawn Spell - Repeatable - Rock Bunny [DNT]"] = {
427400,
427489,
427505,
},
["[DNT] Sunny Skies"] = {
427401,
},
["Aplastamiento chisporroteante"] = {
427402,
},
["[DNT] Respect"] = {
427405,
},
["[DNT] Fight Aura"] = {
427408,
},
["[DNT] Vernon Kill Credit"] = {
427409,
},
["[DNT] Has Sword"] = {
427410,
},
["Sombra fundida"] = {
427411,
427442,
},
["[DNT] Flower Gift Kill Credit"] = {
427412,
},
["Oposición ferviente"] = {
427413,
},
["Explosión sofocante"] = {
427415,
427416,
428997,
429000,
},
["[DNT] Dump Gifts"] = {
427418,
},
["Cacería de comida"] = {
427428,
427454,
427457,
},
["Faltriquera de emblemas de ensueño de vástago"] = {
427431,
},
["Bálsamo de enfriamiento adaptable"] = {
427434,
},
["Lumipelaje carmesí"] = {
427435,
},
["Memory Credit [DNT]"] = {
427436,
},
["Major Finds - Artifact Transformation Controller [DNT]"] = {
427438,
},
["Spawn Spell - Repeatable - Unique Find Bunny [DNT]"] = {
427440,
427499,
428184,
},
["Major Finds - Kill Credit Controller [DNT]"] = {
427443,
},
["Guía de la Luz"] = {
427445,
},
["Moco coagulado"] = {
427451,
427452,
427674,
},
["Despertar de moco"] = {
427456,
429344,
},
["Moco viscoso"] = {
427458,
},
["Flor tóxica"] = {
427459,
427460,
},
["Nidada de emblemas de ensueño de vermis"] = {
427476,
},
["Spawn Spell - Repeatable - Artifact Bunny 2[DNT]"] = {
427485,
},
["[DNT] Fury"] = {
427492,
},
["[DNT] Making Flower Crown"] = {
427493,
},
["Furia torrencial"] = {
427498,
427500,
},
["Spawn Spell - Repeatable -  Monster Bunny 1 [DNT]"] = {
427503,
},
["Furia terrestre"] = {
427508,
427509,
},
["Carga nociva"] = {
427510,
427511,
427512,
428477,
428478,
},
["Descarga ponzoñosa"] = {
427513,
428459,
444919,
444953,
444956,
1244455,
1269169,
},
["[DNT] Conversation Debug"] = {
427520,
},
["Amor propio"] = {
427521,
},
["[DNT] Challenge to Duel"] = {
427523,
430121,
},
["[DNT] Matley Kill Credit"] = {
427524,
},
["Descansar"] = {
427525,
427560,
430202,
},
["[DNT] Choice: Challenge"] = {
427532,
},
["[DNT] Choice: Treats"] = {
427533,
},
["[DNT] Choice: Rest"] = {
427534,
},
["[DNT] Spellvis for Duck Carving 01"] = {
427537,
},
["[DNT] Spellvis for Magnifying Glass 01"] = {
427540,
},
["Magmítico"] = {
427546,
},
["Sombra loa"] = {
427548,
},
["Fantasía alada"] = {
427549,
},
["[DNT] Check Self Care Credit"] = {
427550,
},
["[DNT]Area Aura"] = {
427551,
},
["Aterrizaje impactante"] = {
427554,
1313317,
1313319,
},
["Aura del Vacío"] = {
427555,
451695,
463270,
},
["[DNT] Sparkles"] = {
427561,
430983,
},
["Fisura burbujeante"] = {
427563,
427565,
427672,
},
["Escapada a la orilla de un lago"] = {
427568,
},
["Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
427570,
448288,
},
["Ritual de prueba loa"] = {
427573,
},
["Ritual Done [DNT]"] = {
427575,
},
["Azote demoledor"] = {
427580,
427581,
},
["[DNT] Training Dummy Credit Aura"] = {
427582,
},
["Ira inquebrantable"] = {
427585,
427590,
427591,
},
["Escombros en erupción"] = {
427588,
427589,
427593,
427594,
427595,
},
["Sello de Ira de la Luz"] = {
427596,
427597,
},
["WAShovelLoop Channel"] = {
427598,
},
["Mount Mana Ray [DNT]"] = {
427600,
},
["Formación de equipo soñado"] = {
427604,
427605,
427606,
427607,
},
["Faction Override [DNT]"] = {
427608,
},
["Vial lleno"] = {
427610,
427615,
427617,
427618,
427619,
427620,
},
["Tótem de fuego de Roska"] = {
427611,
427613,
428523,
428525,
428541,
},
["Tromba energizada"] = {
427616,
429987,
},
["[DNT] Flower Crown"] = {
427624,
},
["Taxi Follower [DNT]"] = {
427636,
},
["Músculos de gorila"] = {
427638,
427666,
},
["Druida de la llama"] = {
427655,
},
["Aplastamiento primigenio"] = {
427656,
427657,
427658,
427659,
427660,
},
["Tromba de bananas"] = {
427661,
427662,
427663,
427664,
427665,
},
["Ola de choque viscosa"] = {
427668,
},
["[DNT] Durzan Stun Aura"] = {
427673,
},
["[DNT] Relaxation Zone"] = {
427675,
},
["Alara'shinu"] = {
427676,
},
["[DNT] Cancel Relax"] = {
427677,
},
["[DNT] Relax Kill Credit"] = {
427680,
428423,
},
["Ola explosiva ígnea"] = {
427681,
},
["Pequeño Wrathion"] = {
427682,
},
["Reino de tiranía"] = {
427684,
427687,
1276748,
},
["Superbloom: Flag Fruit Quests [DNT]"] = {
427685,
},
["[DNT] Generate Steamy Romance Novel"] = {
427689,
},
["Bombardeo de piedras"] = {
427690,
427692,
},
["[DNT] Generate Lore Book"] = {
427691,
},
["[DNT] Portal Aura"] = {
427695,
},
["Spawn Spell - Tutorial - Artifact Bunny 1[DNT]"] = {
427698,
},
["[DNT] Thunderstorm"] = {
427699,
},
["¡Atrapé las flores!"] = {
427701,
},
["Géiser chorreante"] = {
427702,
466823,
},
["Spawn Spell - Tutorial - Monster Bunny [DNT]"] = {
427704,
},
["Health Drain (DNT)"] = {
427705,
1217575,
},
["Corrientes fatales"] = {
427708,
427709,
},
["Loaned Dragonriding Mount [DNT]"] = {
427716,
428350,
428352,
428353,
428354,
428355,
428365,
428440,
},
["[DNT] Aggro Spriggans"] = {
427720,
},
["Spawn Spell - Tutorial - Rock Bunny [DNT]"] = {
427723,
},
["Salatrance"] = {
427724,
},
["Start Convo [DNT]"] = {
427730,
428560,
428701,
436862,
436917,
436920,
},
["Recuerdo despojado"] = {
427731,
},
["Fel Visual [DNT]"] = {
427734,
1253165,
},
["Distance Tracker [DNT]"] = {
427749,
435344,
435426,
435427,
438612,
1215177,
},
["Oleada del invierno"] = {
427759,
427760,
427761,
427762,
427763,
},
["Géiseres"] = {
427771,
},
["Un fuego interno"] = {
427775,
427918,
1224451,
},
["Danza deflectora"] = {
427776,
427901,
},
["Manarraya buscacorazones"] = {
427777,
},
["[DNT] Heart Visuals"] = {
427778,
428645,
},
["Ojos solo para ti"] = {
427779,
},
["Invocar modulador de simulación de citas"] = {
427782,
},
["Shooting Fire [DNT]"] = {
427784,
},
["Shoot Fire at Air Target [DNT]"] = {
427786,
},
["[DNT] Casting Rebirth"] = {
427787,
},
["[DNT] Donate 1"] = {
427788,
},
["[DNT] Donate 2"] = {
427789,
},
["[DNT] Donate 3"] = {
427790,
},
["[DNT] Donate 4"] = {
427791,
},
["Impulso caótico"] = {
427793,
428160,
428393,
},
["Rendirse jamás"] = {
427794,
},
["Furia del Sueño"] = {
427795,
},
["Hígado de jabalí inusualmente raro de perfección prístina"] = {
427797,
427801,
},
["Moruud"] = {
427798,
},
["[DNT] Ringing Bell"] = {
427799,
},
["[DNT] Group Cheer"] = {
427806,
},
["[DNT] Defeated RP VO"] = {
427809,
},
["[DNT] Smolderon + Fyrakk Defeated RP Conversation"] = {
427811,
},
["Combinación de viales"] = {
427813,
},
["[DNT] Donate 4 - Tracker"] = {
427814,
},
["[DNT] Donate 3 - Tracker"] = {
427815,
},
["[DNT] Donate 2 - Tracker"] = {
427816,
},
["[DNT] World State Script"] = {
427818,
},
["[DNT] Create Item - Generic"] = {
427819,
},
["[DNT] Visible Aura"] = {
427820,
},
["Disfraz con llamas"] = {
427821,
},
["[DNT] Spellvis for Painter's Palette 01"] = {
427822,
},
["Sentencia entrópica"] = {
427823,
427828,
427852,
427854,
},
["Fragmento de sargerita"] = {
427824,
},
["[DNT] Smell Visual"] = {
427829,
},
["[DNT] Send O.D.I.E."] = {
427830,
},
["Crystal Ping [DNT]"] = {
427831,
427832,
427833,
427834,
427835,
},
["Poderío de inmunidad"] = {
427836,
},
["Engránaran"] = {
427837,
427841,
427861,
427864,
427877,
427889,
},
["[DNT] Reset Kill Count"] = {
427838,
},
["Esporas reactivas"] = {
427842,
},
["[DNT] Boar Liver Scenario Marker"] = {
427843,
},
["Luz de luna fusionada"] = {
427844,
},
["[DNT] Reveal Clues"] = {
427847,
},
["Yelmo despojado"] = {
427849,
},
["[DNT] Technoscrying - WQ"] = {
427850,
},
["Crystal Visible [DNT]"] = {
427855,
},
["Vacío desbocado"] = {
427865,
427869,
},
["Vacío expuesto"] = {
427872,
427879,
427880,
427882,
427883,
1226709,
1228151,
},
["[DNT] Stitches Scenario Marker"] = {
427874,
},
["Crystal Credit [DNT]"] = {
427881,
},
["Abanica la Forja"] = {
427894,
},
["Tormenta de descargas de cenizas"] = {
427899,
427919,
427920,
427921,
427922,
439640,
},
["[DNT] Pumpkin Scenario Marker"] = {
427923,
},
["Copias de Pip"] = {
427925,
427926,
427927,
},
["Crystal Location [DNT]"] = {
427935,
},
["Item 1 - Apply/Maintain Aura"] = {
427936,
},
["10.2.5 AA Dowsing - Item 1 - 2. Summon"] = {
427937,
},
["Venenoso"] = {
427938,
},
["Creadiabluras de Baya Lunar"] = {
427939,
},
["Item 2 - Apply/Maintain Aura"] = {
427941,
},
["10.2.5 AA Dowsing - Item 2 - 2. Summon"] = {
427942,
},
["Item 3 - Apply/Maintain Aura"] = {
427943,
},
["10.2.5 AA Dowsing - Item 3 - 2. Summon"] = {
427944,
},
["Primera luz"] = {
427946,
},
["Miasma lúcido"] = {
427949,
428012,
428474,
},
["Current Target RP Point [DNT]"] = {
427953,
},
["[DNT] Aura - Disable Autoattack"] = {
427959,
},
["[DNT] Prototype - Attack 01"] = {
427961,
},
["Reveal Felspreaders [DNT]"] = {
427965,
},
["Investigación con Tuerceganzúas"] = {
427966,
427967,
430204,
430205,
},
["Talismán de Kevo ya Siti"] = {
427968,
},
["Invocar croadores"] = {
427972,
427973,
},
["Orbe de fuego"] = {
427977,
428553,
428556,
428558,
443918,
},
["Infusion Unlock Tracking Quest [DNT]"] = {
427978,
},
["[DNT] Hogger Scenario Marker"] = {
427981,
},
["[DNT] Prototype - Attack Generic"] = {
427990,
},
["Bengala centinela"] = {
427993,
433949,
},
["Croadores crepitantes"] = {
427995,
},
["[DNT] Hakkar Scenario Marker"] = {
427997,
},
["[DNT] Prototype - Attack 02"] = {
427998,
},
["Entrar en la Sala del Despertar"] = {
428002,
459284,
},
["Escarabajo de cobre enjoyado"] = {
428005,
},
["Incógnitro, la motocicleta indescifravil"] = {
428013,
},
["Marcha de los croas"] = {
428015,
428016,
},
["Salir de la Sala del Despertar"] = {
428017,
},
["Hilo de poder"] = {
428022,
443201,
443211,
443221,
452596,
452604,
452612,
452620,
},
["Cólera del Sueño"] = {
428023,
428055,
},
["Please Clap [DNT]"] = {
428040,
},
["Generator Teleports [DNT]"] = {
428044,
},
["Marca del garfaonírico boreal"] = {
428045,
},
["Orbe de choque"] = {
428046,
428048,
},
["Campeón de croas"] = {
428049,
},
["Marca del garfaonírico auroreal"] = {
428050,
},
["Escarabajo real dorado"] = {
428060,
},
["Escarabajo de zafiro enjoyado"] = {
428062,
},
["Superpoderoso"] = {
428064,
},
["Escarabajo de jade enjoyado"] = {
428065,
},
["Rugido abrumador"] = {
428066,
},
["Igniciclomotor forjado en odio"] = {
428067,
},
["Mortecicleta de pirovacío"] = {
428068,
1231057,
},
["Aparecer / Esfumarse"] = {
428070,
},
["Descarga de tempestad"] = {
428071,
428078,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["Caminata onírica"] = {
428077,
428102,
428641,
431820,
},
["Conjunto: Carga de justicia implacable"] = {
428081,
},
["Fusión glacial"] = {
428082,
428083,
428084,
},
["[DNT] Southshore vs Tarren Mill Scenario Marker"] = {
428085,
},
["Carga de salto de múrloc"] = {
428087,
428107,
},
["Heritage Troll 1st Pass Info Dump [DNT]"] = {
428091,
428093,
},
["Emblema de ensueño de vástago"] = {
428095,
},
["[DNT] Fish 1 Ridden"] = {
428098,
},
["[DNT] Guardian: Scenario Summon"] = {
428099,
},
["Tirando..."] = {
428101,
428123,
},
["[DNT] Fish 2 Ridden"] = {
428104,
},
["[DNT] Fish 3 Ridden"] = {
428105,
},
["[DNT] Fish 4 Ridden"] = {
428106,
},
["Tentempié de nae'dra"] = {
428110,
},
["Charco de agua"] = {
428114,
},
["Self - Reward World Text [DNT] + Cooldown"] = {
428115,
},
["Cera ilimitada"] = {
428117,
},
["[DNT] Prototype - Minus Attack"] = {
428118,
},
["Conjunto: Kit de rastreador vagayermos"] = {
428119,
},
["Cañón de lava"] = {
428120,
429114,
449129,
449130,
449167,
449169,
},
["Medalla de honor gloriosa"] = {
428121,
432165,
},
["Lentes feéricos"] = {
428124,
},
["[DNT] Bomb Credit"] = {
428127,
},
["[DNT] Spellvis for Dragon Sign Placard 01"] = {
428129,
},
["[DNT] Prototype - Attack 03"] = {
428136,
},
["Compresión espacial"] = {
428139,
428148,
428207,
},
["[DNT] Summon Faerie Dragon"] = {
428141,
},
["[DNT]Dragon Green Cast Hand Low"] = {
428145,
},
["Colisión a baja velocidad"] = {
428147,
428152,
428156,
428157,
428159,
428163,
},
["Runa primalista de vinculación vibrante"] = {
428153,
},
["[DNT] Test Conversation"] = {
428154,
434615,
434617,
434618,
434619,
434620,
434621,
434623,
434813,
434815,
434816,
434817,
434818,
434819,
434821,
434822,
463983,
464222,
},
["[DNT] Prototype - Enemy Spell 01"] = {
428158,
},
["Metal fundido"] = {
428161,
428919,
428922,
430097,
430098,
447401,
1214039,
1214075,
},
["[DNT] Cinder Q'onzu Transformation"] = {
428162,
},
["[DNT] Guardian: Dagran Thaurissan II"] = {
428164,
428165,
},
["[DNT] Guardian: Magni Bronzebeard"] = {
428166,
428167,
},
["Sofocando"] = {
428168,
},
["[DNT] Scalding Mornbrew Scenario Marker"] = {
428176,
},
["Infestación creciente"] = {
428177,
},
["Afinidad inestable"] = {
428179,
},
["Albaza hirviendo"] = {
428180,
429916,
455019,
},
["Omnitormenta"] = {
428181,
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["Ráfaga de arañas"] = {
428186,
428187,
},
["Arenas descomponedoras"] = {
428188,
428191,
436523,
436524,
1232807,
1232808,
},
["Ícono de Mueh'zala"] = {
428189,
},
["Llamar a Lilian"] = {
428190,
},
["Mueh'zala's Icon [Remove] [DNT]"] = {
428192,
},
["[DNT] Q'onzu Revert Transformation"] = {
428193,
},
["Riendas de Anu'relos, Guía de la Llama"] = {
428195,
},
["Albaza lanzada hirviendo"] = {
428196,
},
["Canción de chatarra"] = {
428202,
428204,
428212,
428213,
428242,
428670,
430016,
430017,
},
["Aniquilación arácnida"] = {
428203,
},
["Imagen de espora"] = {
428205,
428206,
},
["[DNT] Reset"] = {
428210,
460431,
461729,
463600,
1266955,
},
["[DNT] Durzan Go Away Test"] = {
428211,
},
["[DNT] Prototype - Ability 2"] = {
428214,
428250,
},
["Invocación de orbes"] = {
428215,
428217,
428870,
428875,
},
["Lilian te sigue"] = {
428216,
},
["Conjunto: Armadura de placas de destrozadracos"] = {
428218,
},
["Aura de Quemar alma"] = {
428219,
428245,
},
["[DNT] Summon Daughter Validate"] = {
428220,
},
["Conjunto: Armadura de placas de guardiaescamas"] = {
428222,
},
["Santuario de velas"] = {
428225,
},
["Cicatrices de sufrimiento"] = {
428232,
},
["Conjunto: Armadura de malla de destrozadracos"] = {
428234,
},
["Conjunto: Armadura de malla de guardiaescamas"] = {
428236,
},
["Conductos de ventilación"] = {
428239,
},
["Conjunto: Armadura de cuero de destrozadracos"] = {
428240,
},
["Pellejo de demonio"] = {
428241,
432671,
},
["[DNT] Summon Scalding Mornbrew Keg"] = {
428244,
},
["Conjunto: Armadura de cuero de guardiaescamas"] = {
428246,
},
["Conjunto: Armadura de tela de destrozadracos"] = {
428247,
},
["Conjunto: Armadura de tela de guardiaescamas"] = {
428248,
},
["[DNT] Hide Me"] = {
428249,
},
["[DNT] Big Relax Kill Credit"] = {
428251,
},
["[DNT] Slippery Missiles"] = {
428253,
428254,
430357,
},
["Desfibrilador de expedición"] = {
428256,
},
["Arsenal: Martillo con púas de destrozadracos"] = {
428259,
428262,
},
["Arsenal: Garrote de destrozadracos"] = {
428260,
},
["Arsenal: Cuchillo de destrozadracos"] = {
428264,
},
["Arsenal: Guja de guerra de destrozadracos"] = {
428265,
},
["Vías tácticas engañosas"] = {
428268,
429093,
429138,
442334,
},
["Arsenal: Hacha de destrozadracos"] = {
428270,
},
["Arsenal: Escudo de destrozadracos"] = {
428272,
},
["Resonancia tejida"] = {
428273,
},
["Arsenal: Arma de asta de destrozadracos"] = {
428274,
},
["Arsenal: Espada magna de destrozadracos"] = {
428275,
},
["Arsenal: Báculo de destrozadracos"] = {
428277,
},
["Restablecer rendimiento decreciente de plantación de semillas"] = {
428280,
},
["Invocación de skardyn"] = {
428281,
453049,
453054,
453259,
},
["Tú mismo - Restablecer rendimiento decreciente de plantación de semillas"] = {
428282,
},
["Tutorial - Started Q02 [DNT]"] = {
428284,
},
["Arsenal: Arma secundaria de destrozadracos"] = {
428286,
},
["Arsenal: Varita de destrozadracos"] = {
428287,
},
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
},
["Arsenal: Arma de fuego de destrozadracos"] = {
428289,
},
["Optimizar selección"] = {
428292,
},
["Aluvión de tridentes"] = {
428293,
428294,
},
["[DNT] Spellvis for Djaradin - Broken Torch 01"] = {
428295,
},
["[DNT] Spellvis for Djaradin - Bloody Mug"] = {
428296,
},
["Dynamite Cosmetic [DNT]"] = {
428298,
},
["[DNT] Spellvis for Djaradin - Ancient Bolt 01"] = {
428299,
},
["[DNT] Spellvis for Djaradin - Deteriorated Banner 01"] = {
428300,
},
["Arsenal: Arma de fuego de guardiaescamas"] = {
428301,
},
["Arsenal: Varita de guardiaescamas"] = {
428302,
},
["[DNT] Spellvis for Djaradin - Brittle Leather 01"] = {
428303,
},
["Arsenal: Arma secundaria de guardiaescamas"] = {
428305,
},
["Arsenal: Báculo de guardiaescamas"] = {
428306,
},
["[DNT] Spellvis for Djaradin - Dessicated Scroll 01"] = {
428307,
},
["Arsenal: Espada magna de Guardiaescamas"] = {
428308,
},
["Riego de flor"] = {
428309,
},
["[DNT] Spellvis for Djaradin - Necklace 01"] = {
428310,
},
["Arsenal: Arma de asta de guardiaescamas"] = {
428311,
},
["[DNT] Spellvis for Djaradin - Amulet 01"] = {
428312,
},
["Arsenal: Escudo de guardiaescamas"] = {
428313,
},
["Accompanied by Vyranoth Cancel  [dnt]"] = {
428314,
},
["Arsenal: Hacha de guardiaescamas"] = {
428315,
},
["[DNT] Spellvis for Djaradin - Trinket 01"] = {
428317,
},
["Arsenal: Guja de guerra de guardiaescamas"] = {
428318,
},
["Arsenal: Daga de guardiaescamas"] = {
428319,
},
["[DNT] Leper Gnomes Scenario Marker"] = {
428320,
},
["Arsenal: Maza de guardiaescamas"] = {
428321,
},
["Arsenal: Garrote de guardiaescamas"] = {
428322,
},
["Arsenal: Espada corta de guardiaescamas"] = {
428323,
},
["[DNT] Cancel Order Up"] = {
428325,
},
["[DND] Altar Spawn In Effect"] = {
428330,
},
["Invocación de gnomos parias"] = {
428333,
428335,
},
["Picadura de arrabio"] = {
428338,
428339,
430044,
},
["[DNT] Scene: Play Placeholder"] = {
428340,
465231,
473863,
1213938,
1216165,
},
["Garras de magma"] = {
428345,
},
["Invocación de jefe de tinta"] = {
428346,
428347,
428348,
428349,
428356,
428357,
428590,
},
["Invocación vil"] = {
428351,
},
["Pisotón fundido"] = {
428360,
},
["[DNT] Send O.D.I.E. Find Crown"] = {
428368,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 10+ Seconds (DTM)"] = {
428369,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 5+ Seconds (DTM)"] = {
428370,
},
["[DNT] Kill Credit: Departure Witnessed"] = {
428371,
},
["[DNT] Tour Credit"] = {
428372,
},
["Tempestad concentrada"] = {
428374,
428375,
428376,
},
["¡Puntapié!"] = {
428378,
428386,
428418,
430631,
430632,
443826,
454564,
460648,
1214313,
1214314,
1223347,
1223407,
1243709,
1249062,
1249063,
1250046,
1250047,
1252951,
1252977,
1253089,
1292522,
1330890,
},
["Vela robada"] = {
428379,
453791,
},
["Kill Credit to Tap List - Prophet [DNT]"] = {
428385,
},
["Paso aterrorizador"] = {
428387,
428389,
},
["Lava turbulenta"] = {
428388,
},
["Prepare to Trigger FBB [DNT]"] = {
428390,
},
["Generic - Cannot Follow Player"] = {
428391,
},
["Reconstrucción maliciosa"] = {
428394,
},
["Florecimiento"] = {
428398,
1246343,
1261171,
1265852,
},
["Tromba entintada"] = {
428399,
428401,
428405,
428406,
428407,
},
["Núcleo detonante"] = {
428400,
},
["Mugriento"] = {
428403,
428531,
},
["Oscuridad entintada"] = {
428404,
},
["Channel: Ancient Channel Green Magic [DNT]"] = {
428408,
},
["Invocar tesoro"] = {
428411,
428432,
430742,
433657,
433661,
452835,
452851,
452852,
462631,
462632,
465330,
469206,
469335,
1213906,
1213907,
1213908,
1213909,
1216180,
1216854,
1217086,
1217428,
1238068,
1247231,
1247232,
1247238,
1247239,
1247240,
1247241,
1247242,
1247243,
1247245,
1247246,
1247248,
1257001,
1257002,
1259133,
1259134,
1259272,
1271461,
1278145,
1278146,
1280878,
1286133,
1294167,
1294169,
1298265,
1299575,
1309593,
1309594,
1309622,
1309623,
1309809,
1314035,
1317775,
1320397,
1322662,
1322663,
1322664,
1322665,
1322666,
},
["¡Hora de aporrear!"] = {
428412,
},
["Entusiasmo gaseoso"] = {
428413,
428414,
},
["Visión de los Auchenai"] = {
428417,
430922,
},
["[DNT] Research - Site 02 - Aura"] = {
428419,
},
["[DNT] Cancel Fishing"] = {
428421,
},
["[DNT] Goggles"] = {
428422,
},
["Maladaar Teleport [DNT]"] = {
428436,
},
["Rope Bindings - Akuda [DNT]"] = {
428443,
},
["[DNT] Pumpkin Ping"] = {
428445,
},
["Spawn Spell - Unique Find Bunny [DNT]"] = {
428446,
},
["Rope Bindings - Otharia [DNT]"] = {
428447,
},
["Venda de cronoaventurero"] = {
428448,
},
["[DNT] Get Plagued"] = {
428449,
},
["Presencia infernal"] = {
428453,
428455,
},
["Arsenal: Martillos de tormenta de jinete de la tormenta"] = {
428460,
},
["Cancel All Candles [DNT]"] = {
428467,
430876,
},
["Aniquilación lúcida"] = {
428471,
},
["Wind Tunnel Visual [DNT]"] = {
428475,
},
["Wind Cower Visual [DNT]"] = {
428476,
},
["Vulnerabilidad lúcida"] = {
428479,
},
["Ejecución estimulante"] = {
428486,
428487,
428488,
},
["Disposición caótica"] = {
428492,
428493,
},
["[DNT] Rose Buff"] = {
428494,
},
["Rosa del romance"] = {
428495,
},
["[DNT] Teleport to Scenario"] = {
428496,
433190,
465496,
},
["Crescendo ardiente"] = {
428508,
428519,
428520,
428535,
},
["Ingredient A Visual"] = {
428509,
},
["Sombra resonante"] = {
428510,
439637,
439647,
439746,
439752,
447254,
1227006,
1227010,
},
["Ingredient B Visual"] = {
428511,
},
["Ingredient C Visual"] = {
428512,
},
["Ingredient D Visual"] = {
428513,
},
["Ritual diabólico"] = {
428514,
470479,
},
["Extinto"] = {
428516,
},
["Almas hendidas"] = {
428517,
},
["Secretos del aquelarre"] = {
428518,
},
["Arte demoníaco: señor supremo"] = {
428524,
},
["Estallido de tinta"] = {
428526,
},
["Shadow Aura (DNT)"] = {
428529,
},
["Vómito de mugre"] = {
428530,
},
["Cleanup After Cutscene TPT [DNT]"] = {
428534,
},
["10.2.5 AA Technoscrying - Scenario - Step 6578 - Conversation - Hidden Runes Instructions"] = {
428536,
},
["10.2.5 AA Technoscrying - Scenario - Step 6195 - Conversation - Relic Analysis Instructions"] = {
428537,
},
["Verificador de combate"] = {
428539,
437423,
1249144,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
},
["Antárboles de la luna"] = {
428544,
},
["Sismosensibilidad"] = {
428546,
428551,
429264,
429276,
431696,
},
["Cubo de chatarra"] = {
428547,
428555,
},
["[DNT] Teleport Out of Scenario Completed"] = {
428550,
},
["Cancel Fire Totem [DNT]"] = {
428552,
},
["[DNT] RP Scene"] = {
428554,
1281314,
1282065,
},
["Sigilos iluminados"] = {
428557,
428595,
},
["Tiki Mask Visual"] = {
428559,
},
["Iniciar festín"] = {
428562,
},
["Infusión ígnea"] = {
428564,
428566,
},
["Invocar madre del caos"] = {
428565,
},
["Invocar Señor supremo"] = {
428571,
},
["Entierro"] = {
428572,
429842,
459681,
459682,
},
["Iniciar cacería"] = {
428573,
},
["Iniciar asedio"] = {
428574,
},
["Iniciar MM"] = {
428575,
},
["Iniciar bóvedas"] = {
428576,
},
["Iniciar investigadores"] = {
428578,
},
["Iniciar olfabúsqueda"] = {
428579,
},
["Iniciar coalescencia"] = {
428580,
},
["Iniciar falla temporal"] = {
428581,
},
["Iniciar oleada onírica"] = {
428582,
},
["Iniciar Superflorecimiento"] = {
428583,
},
["Iniciar Cosecha esmeralda"] = {
428584,
},
["[DNT] Green Hills Scenario Marker"] = {
428585,
},
["Fel Spreader Decal [DNT]"] = {
428586,
},
["Eco de Nihilam"] = {
428587,
},
["Sonido fastidioso"] = {
428588,
},
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["Attack2H>CombatWound - interruptable"] = {
428593,
},
["Aluvión de mugre"] = {
428594,
428616,
428617,
428618,
428619,
428632,
},
["Iniciar retirada"] = {
428599,
449866,
},
["Llama ascendente"] = {
428603,
},
["Flamaforja"] = {
428605,
},
["Vivir por la guja"] = {
428607,
428608,
},
["[DNT] Hold Camera"] = {
428614,
471546,
},
["Torrente de tinta"] = {
428621,
428627,
428809,
},
["Pluma de la luna de humo rojo"] = {
428622,
},
["Haz de crecimiento invasivo"] = {
428624,
},
["Stormrider Ping <DNT>"] = {
428630,
},
["[DNT] Giant Robo Rust"] = {
428635,
},
["Usar rush'kah"] = {
428638,
448177,
},
["Salir de las Salas del Despertar"] = {
428649,
},
["Contragolpe ígneo"] = {
428650,
},
["Frenesí chocolatoso"] = {
428653,
},
["La luz de Elune"] = {
428655,
},
["Jugoso"] = {
428656,
},
["Quemadura"] = {
428661,
428663,
},
["Cancel All Holding Ingredient Auras [DNT]"] = {
428662,
},
["[DNT]Cosmetic Salute"] = {
428664,
},
["[DNT]Cosmetic Fireball"] = {
428666,
},
["Revelar los augurios"] = {
428667,
},
["Flujo purificador"] = {
428668,
428672,
428674,
428694,
429332,
431368,
},
["[DNT] Void Zone - Creature Control - Aura - Disable Autoattack"] = {
428671,
},
["[DNT]Cosmetic Flamestrike"] = {
428675,
428676,
428677,
},
["11.0 Dungeon - Kobold - Track Indicator - JZM"] = {
428678,
},
["Arsenal: Hojas del templo de los susurros"] = {
428681,
},
["Event if Gilneas Reclaim Q3a/b Both Accepted [DNT]"] = {
428684,
},
["Gota de llama"] = {
428689,
},
["Burbuja de aire"] = {
428690,
430239,
465541,
1306514,
1306516,
},
["Arrojar fruta del letargo"] = {
428702,
},
["El llamado de la máquina"] = {
428704,
},
["[DNT]Create Mini-Boss Location"] = {
428705,
1226845,
1226846,
},
["Martillo ígneo"] = {
428711,
},
["Group Visible [DNT]"] = {
428712,
},
["[DNT]Kagan Dummy"] = {
428714,
},
["Objective 1 - Step 3 Event [DNT]"] = {
428719,
},
["Anillo de hierbas"] = {
428725,
},
["Objective 2- Step 3 Event [DNT]"] = {
428727,
},
["Weed Ring Attacker Ping"] = {
428729,
},
["Armonía de la arboleda"] = {
428731,
428735,
428737,
},
["Conjunto: Legado de los draenei"] = {
428734,
1270287,
},
["Ceniza de compañerismo"] = {
428736,
},
["Conjunto: Fichas adicionales de Telhamat"] = {
428742,
},
["Conjunto: Fichas adicionales de embaari perdido"] = {
428744,
},
["Conjunto: Robustez del templo Telhamat"] = {
428745,
},
["Engendro de llamas"] = {
428748,
428749,
},
["[DNT] Ahh, Bees!"] = {
428752,
},
["[DNT] Druid Owl RP Ability"] = {
428757,
},
["Port [DNT]"] = {
428759,
},
["Bloqueo de montura"] = {
428760,
},
["Bomba de plumas"] = {
428765,
428766,
428767,
428770,
},
["Cuentas de rezo divino"] = {
428768,
},
["Ayuda para el Acuerdo aceptada"] = {
428772,
},
["Uninteractible Dummy Spell"] = {
428777,
428778,
},
["Sacudón"] = {
428780,
428783,
428784,
},
["Cría rescatada"] = {
428781,
},
["Caparazón de escarabajo"] = {
428788,
},
["Suministros de arqueología"] = {
428790,
},
["Gigantificador"] = {
428791,
},
["Cancel Carrying Supplies [DNT]"] = {
428798,
},
["[DNT]Cosmetic Forge Blast"] = {
428799,
},
["[DNT]Forge Cosmetic Missile"] = {
428800,
},
["Purified [DNT]"] = {
428808,
},
["Dancing Dreamtalon Kits Summon 2 NE[DNT]"] = {
428810,
},
["Dancing Dreamtalon Kits Summon 3 NW[DNT]"] = {
428811,
},
["Purifier Death [DNT]"] = {
428812,
},
["Garfaoníricos danzantes"] = {
428814,
428883,
},
["Rosa de la amistad"] = {
428817,
},
["Conductos de escape"] = {
428819,
428820,
429467,
443954,
445541,
462372,
471583,
471646,
},
["Generic Hint"] = {
428821,
},
["Erupción glauca"] = {
428822,
428823,
428825,
428834,
},
["Dancing Dreamtalon Kits Summon 1 N[DNT]"] = {
428824,
},
["Rosa de la pureza"] = {
428826,
},
["Rosa de la alegría"] = {
428827,
},
["Atrapahechizos"] = {
428829,
428852,
428854,
428860,
443957,
},
["Rosa de la independencia"] = {
428830,
},
["Rosa de los sueños cumplidos"] = {
428831,
},
["Rosa de la tragedia"] = {
428832,
},
["[DNT]Make the Kits Dance"] = {
428833,
},
["[DNT] Licking Salt"] = {
428835,
},
["Poder de la naturaleza"] = {
428859,
428866,
449001,
},
["[DNT] Superbloom Dome Area Trigger Visual"] = {
428862,
},
["Dancing Dreamtalon Kits Summon 1 N BUNNY"] = {
428867,
},
["Rugido pútrido"] = {
428868,
},
["Activar ventilación"] = {
428871,
428877,
},
["[DNT]Dreamtalon Kit 1 Maintain"] = {
428873,
},
["[DNT]Dreamtalon Kit 2 Maintain"] = {
428874,
},
["[DNT]Dreamtalon Kit 3 Maintain"] = {
428876,
},
["Machacar roca"] = {
428879,
},
["Anulación de Atrapahechizos"] = {
428880,
},
["[DNT] Summon Tiger"] = {
428882,
},
["Tormenta de esquirlas"] = {
428884,
},
["¡Entrega de artefactos para Zenata!"] = {
428891,
},
["Golpe rompepiedras"] = {
428894,
},
["Devastación cinérea"] = {
428896,
428901,
428902,
428904,
},
["Forsaken Attack [DNT]"] = {
428897,
},
["Tesoro onírico incipiente"] = {
428903,
},
["Tesoro onírico brotado"] = {
428905,
},
["Tesoro onírico florecido"] = {
428906,
},
["Páginas subastadas"] = {
428910,
},
["Círculos grabados en el alma"] = {
428911,
},
["[DNT] Apply Costume"] = {
428923,
471666,
},
["Tentáculos aferrados"] = {
428926,
428939,
428942,
},
["Subasta al por mayor"] = {
428928,
428978,
428981,
},
["Abandonando el Superflorecimiento"] = {
428931,
},
["Premonición de perspicacia"] = {
428933,
438734,
},
["Premonición de consuelo"] = {
428934,
438854,
443526,
459971,
},
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["Asfixia cinérea"] = {
428946,
},
["Soga de seguridad fallida"] = {
428947,
},
["Florecimiento enérgico"] = {
428948,
428949,
428951,
},
["Zenata Delivery Conversationn [DNT]"] = {
428950,
},
["Waxbeard Kill Taunt [DNT]"] = {
428953,
},
["Sombras llamaoscura"] = {
428954,
430441,
},
["[DNT] Sprucecrown Beam"] = {
428955,
},
["Guantelete fundido"] = {
428962,
428963,
428964,
},
["Guantelete sombrío"] = {
428965,
428966,
428967,
},
["Jaula de las sombras"] = {
428968,
428969,
428970,
429946,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 0.75, Up 0.2) - Pets"] = {
428975,
},
["[DNT] Force Walk"] = {
428976,
},
["Matorral violento"] = {
428987,
428992,
},
["Elemental Death [DNT]"] = {
428990,
},
["Página robada"] = {
429004,
},
["Sobrecrecido"] = {
429009,
},
["Prueba de los loa"] = {
429013,
448476,
},
["Presencia del cambio"] = {
429015,
},
["Filos corruptores"] = {
429016,
429017,
},
["Dispersión de velas"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
},
["Sobrecarga de corrupción"] = {
429029,
},
["Ardor eterno"] = {
429032,
},
["Teletransporte de Valdrakken al Campamento Central"] = {
429033,
},
["Portal al Campamento Central"] = {
429034,
},
["Tótem de aluvión tormentoso"] = {
429036,
429037,
},
["Stun Visuals - Cloudsong [DNT]"] = {
429042,
},
["Torrente de oscuridad"] = {
429046,
429047,
429049,
},
["Furia térrea"] = {
429051,
429052,
429054,
429057,
},
["Patito valiente"] = {
429053,
},
["Patito salvaje"] = {
429055,
},
["Finácaro"] = {
429058,
},
["Delay for Stun Visuals - Cloudsong [DNT]"] = {
429059,
},
["[DNT] Fiery Entrance"] = {
429060,
429065,
},
["Transform Invisible [DNT]"] = {
429061,
1281991,
},
["Follaje concentrado"] = {
429062,
},
["Leyhart"] = {
429064,
},
["Alivio de frustración"] = {
429066,
},
["Cachorro de fol'ya"] = {
429068,
},
["Roesavia"] = {
429070,
},
["Barrera de piedra fundida"] = {
429071,
},
["Bramido de annihilan"] = {
429072,
},
["Escarlápodo"] = {
429073,
},
["Rocaparazón"] = {
429074,
},
["[DNT] Threat Assignment"] = {
429076,
},
["Stun Visuals - Gnarlroot [DNT]"] = {
429080,
},
["Aura de Mueh'zala"] = {
429081,
},
["Delay for Stun Visuals - Gnarlroot [DNT]"] = {
429082,
},
["Stun Visuals - Elderbranch [DNT]"] = {
429084,
},
["Delay for Stun Visuals - Elderbranch [DNT]"] = {
429085,
},
["Reset Trigger"] = {
429089,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["It's Gonna Blow! [DNT]"] = {
429095,
429096,
},
["[DNT] Invis Vision"] = {
429097,
473228,
},
["Lukou Aura (DNT)"] = {
429100,
},
["Controlador de gesta de zona maestra"] = {
429102,
450755,
},
["Avance de gesta de zona maestra"] = {
429104,
450753,
},
["Metales restauradores"] = {
429109,
},
["Descarga de aleación"] = {
429110,
},
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["Finalización de gesta de zona maestra"] = {
429112,
450751,
},
["Vitalidad infernal"] = {
429115,
434559,
},
["[DNT] Periodic Scaling Spawn"] = {
429126,
429371,
429464,
429471,
432097,
432336,
432337,
432342,
433320,
433393,
433394,
436164,
436165,
436166,
436167,
440109,
440110,
440111,
440112,
445775,
445888,
463177,
464057,
1218296,
1234204,
1234205,
1234206,
1234207,
1237383,
},
["[DNT] Summon Envoy Spirit"] = {
429129,
},
["Baluarte infernal"] = {
429130,
434561,
},
["Tromba de fuego"] = {
429131,
429134,
1287790,
1287791,
1287792,
1287796,
},
["[DNT] Elemental Barrage - Fire"] = {
429132,
},
["Runa de vinculación lóbrega"] = {
429136,
},
["Vitela sapiencial concentrada"] = {
429137,
429239,
},
["Glifo del camaleón lunar"] = {
429140,
429149,
},
["El camaleón lunar"] = {
429141,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Espiral abrasador"] = {
429153,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["Calor astral"] = {
429166,
},
["Visión aterradora"] = {
429172,
},
["Bombacuática"] = {
429176,
},
["Crear chispa de sueños"] = {
429179,
},
["Invocar vendedor ambulante lenguavermis"] = {
429181,
},
["[DNT] Blazing Soul"] = {
429185,
},
["[DNT] Normal Loot"] = {
429186,
429702,
},
["[DNT] Elite Loot"] = {
429187,
},
["[DNT] Rare Elite Loot"] = {
429188,
},
["[DNT] Zone Boss Loot"] = {
429189,
463134,
463142,
},
["Atardecer romántico"] = {
429190,
},
["Mantener atardecer romántico"] = {
429191,
},
["Luciérnagas de medianoche"] = {
429192,
},
["[DNT] Ram Brother Butting"] = {
429193,
},
["Mantener luciérnagas de medianoche"] = {
429194,
},
["Mantener tempestad"] = {
429197,
},
["Dancer Lukou Aura (DNT)"] = {
429203,
},
["Invisible Channel Beam [DNT]"] = {
429205,
},
["[DNT] Witness Ram Brothers Reunited"] = {
429208,
},
["Adalid de la guja"] = {
429211,
},
["Floritura de Caminante del Sol"] = {
429214,
429216,
436465,
},
["Florecimiento generoso"] = {
429215,
},
["Bendición del Sueño Esmeralda"] = {
429219,
429223,
429226,
429929,
429943,
},
["[DNT] Sound Smoketest Beam"] = {
429220,
},
["Esporas de celeridad"] = {
429225,
},
["Durabilidad de la naturaleza"] = {
429227,
},
["Escudo de maestro manitas"] = {
429230,
429231,
429232,
436466,
},
["Orden desatada (Otro, tú mismo)"] = {
429235,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Sangre de genesaurio coagulada"] = {
429244,
},
["Génesis primigenia"] = {
429246,
},
["Found Special Rock [DNT]"] = {
429253,
},
["Radiestesia acuática"] = {
429257,
429648,
429649,
429650,
},
["[DNT] Local Stories Quest Unlock"] = {
429258,
},
["Agua enriquecedora"] = {
429262,
},
["¡¡¡Socorroooo!!!"] = {
429266,
},
["Defensa de Xeri'tac"] = {
429267,
429268,
429594,
429595,
},
["[DNT] Portal Active"] = {
429269,
},
["Ventaja de arcanista"] = {
429270,
429273,
436459,
},
["Resurgimiento ancestral"] = {
429272,
},
["Portal a Vashj'ir"] = {
429274,
},
["Destrozo"] = {
429277,
433080,
447513,
},
["Tierra gruesa"] = {
429279,
},
["Gnarlroot Name Change [DNT]"] = {
429285,
},
["Elderbranch Name Change [DNT]"] = {
429287,
},
["Cloudsong Name Change [DNT]"] = {
429289,
},
["¡Entrega de artefactos para Roska!"] = {
429291,
},
["¡Entrega de artefactos para Nirobin!"] = {
429293,
},
["Nirobin Delivery Conversation [DNT]"] = {
429294,
},
["Valentía del lobo solitario"] = {
429296,
},
["Sentencia de la naturaleza"] = {
429297,
429300,
429324,
429326,
},
["Roska Delivery Conversation [DNT]"] = {
429299,
},
["Núcleo calcinado"] = {
429301,
429700,
},
["Portal a Drustvar"] = {
429302,
},
["Fuera de tiempo"] = {
429312,
429313,
},
["Resonancia del Sueño"] = {
429316,
429317,
429323,
429325,
},
["Portal a Los Portales del Tiempo"] = {
429322,
},
["Eliminar auras de peletería"] = {
429331,
},
["Eliminar auras de encantamiento"] = {
429333,
},
["Eliminar auras de inscripción"] = {
429334,
},
["Eliminar esquivar y parar"] = {
429342,
},
["Gilgoblin Cosmetics"] = {
429345,
},
["Return to Default Cosmetic"] = {
429362,
},
["Estandarte onírico de los Aspectos"] = {
429364,
},
["Recuerdos de equipo deficiente"] = {
429376,
},
["[DNT] Hitch"] = {
429392,
},
["[DNT] Heart Visual Aura"] = {
429395,
429397,
},
["[DNT] Heart Visual"] = {
429396,
},
["Expansividad"] = {
429399,
},
["Inspiración de la arboleda"] = {
429402,
},
["[DNT] Defias Bandanas++"] = {
429403,
},
["Fuego de la victoria"] = {
429410,
429412,
436467,
},
["Búmeran de hacha"] = {
429411,
429413,
},
["Bendición de la dríade"] = {
429415,
},
["Encantamientos potentes"] = {
429420,
},
["Teele"] = {
429423,
},
["Introspección del lobo solitario"] = {
429424,
},
["Tótem georráfaga"] = {
429427,
},
["Georráfaga"] = {
429428,
},
["Not Used"] = {
429430,
455992,
},
["Infusión floral"] = {
429433,
429438,
429474,
},
["Large Site - Excavation - Talking Head"] = {
429439,
429441,
429448,
429452,
429453,
429458,
},
["Large Site - Technoscrying - Talking Head"] = {
429440,
429447,
429449,
},
["Large Site - Generic - Talking Head"] = {
429442,
429444,
429454,
429455,
429456,
429457,
430353,
430354,
430356,
},
["Large Site - Researching - Talking Head"] = {
429443,
429445,
429446,
429450,
429451,
},
["¡La búsqueda del conocimiento!"] = {
429461,
},
["[DNT] Defias Bandanas Quest Activate"] = {
429463,
},
["Large Site - Prep for Boss - Talking Head"] = {
429465,
},
["[DNT] Any Quest Completed"] = {
429466,
},
["Conjunto: Legado de los Lanza Negra"] = {
429468,
},
["Puñalada de pesadilla"] = {
429476,
},
["No llevar vela"] = {
429479,
429480,
},
["Gancho para calabacín"] = {
429481,
429561,
442382,
},
["[DNT] Alliance Approach Harbor"] = {
429482,
},
["Korgran stealthing to cave"] = {
429484,
},
["Fire Conversation [DNT]"] = {
429486,
429915,
429923,
},
["Mover rocas"] = {
429488,
},
["Calabacín arrancado"] = {
429489,
},
["Montón de escombros"] = {
429490,
429494,
429495,
},
["[DNT] Devour Essence"] = {
429492,
},
["Teleport to Rubble [DNT]"] = {
429500,
440763,
},
["Rubble Pile Backup [DNT]"] = {
429502,
},
["Clear Rubble [DNT]"] = {
429506,
429508,
},
["Theater Troupe: OPT-IN Aura [DNT]"] = {
429507,
},
["Reset Auras [DNT]"] = {
429509,
453362,
},
["[DNT] Spellvis for Shovel 01"] = {
429510,
},
["Rock Eject [DNT]"] = {
429512,
},
["[DNT] Spellvis for Blacksmith Hammer 02"] = {
429513,
},
["Rubble Despawn [DNT]"] = {
429514,
},
["[DNT] Spellvis for Test Tube 02"] = {
429515,
},
["[DNT] Question Mark"] = {
429516,
},
["Invocar ácaro ranciosombra"] = {
429517,
429518,
},
["Guardia lunar"] = {
429520,
430581,
},
["Llamada lunar"] = {
429523,
1253852,
},
["Unleash Corruption - (Reuse)"] = {
429525,
},
["Korgran walks back home"] = {
429527,
},
["Introspección lunar"] = {
429530,
},
["Exposición atmosférica"] = {
429532,
430589,
},
["Pelaje reluciente"] = {
429533,
},
["[DNT] Gold Dust++"] = {
429534,
},
["[DNT] Love Letters++"] = {
429535,
},
["Introspección astral"] = {
429536,
},
["Polvo lunar"] = {
429538,
},
["Lunación"] = {
429539,
},
["Equipo censurador"] = {
429545,
452897,
},
["Terreno corrompido"] = {
429546,
},
["[DNT] Love Letter"] = {
429554,
},
["Energizar magnetita"] = {
429555,
},
["¡Sobre la pista!"] = {
429556,
},
["Zapatos pisoteadores"] = {
429558,
},
["Gear Area Trigger"] = {
429562,
429564,
429574,
},
["¡Estafa anaranjada!"] = {
429569,
429885,
},
["[DNT] Gold Dust Quest Activate"] = {
429571,
},
["[DNT] Love Letters Quest Activate"] = {
429572,
},
["10.7 - promo - WAR Machine - Foil Heal up"] = {
429577,
},
["Dominio abisal"] = {
429581,
456323,
},
["[DNT] Sleepy Sheep Zzzs"] = {
429584,
},
["[DNT] Spellvis for Drakonid Spoon 01"] = {
429585,
},
["[DNT] Spellvis for Drakonid Brush 02"] = {
429587,
},
["Charco de sangre envenenada"] = {
429588,
},
["[DNT] Spellvis for Garden Shovel 02"] = {
429590,
},
["[DNT] Spellvis for Blacksmith Tongs 01"] = {
429591,
},
["[DNT] Summon Faerin and Anduin"] = {
429605,
},
["[DNT]Beetle Pen Rewards Medium"] = {
429606,
},
["[DNT] Summon Faerin"] = {
429609,
},
["[DNT] Relaxed Sit with Drink"] = {
429612,
430464,
},
["Telar inminente"] = {
429615,
429681,
429682,
429684,
429714,
429785,
},
["Tótem de maleficio"] = {
429622,
429623,
},
["Poder colosal"] = {
429634,
440989,
},
["Dominio del coloso"] = {
429636,
},
["Experto marcial"] = {
429638,
},
["Sacudehuesos"] = {
429639,
458480,
},
["Curso de la batalla"] = {
429641,
},
["Montaña de músculos y cicatrices"] = {
429642,
},
["Ímpetu arrollador"] = {
429643,
},
["Conocimiento del dolor"] = {
429644,
},
["Concentración de poder"] = {
429645,
},
["Pulmones imponentes"] = {
429646,
},
["Golpes practicados"] = {
429647,
},
["[DNT] Cancel Summon Faerin and Anduin"] = {
429653,
},
["Zapatos robados"] = {
429656,
},
["Sonido enfurecedor"] = {
429664,
},
["[DNT]Award Currency 500 Beetle"] = {
429665,
},
["Orden estelar"] = {
429668,
},
["[DNT] Loom Node"] = {
429669,
},
["Llama de vela"] = {
429670,
429675,
429706,
431203,
448919,
},
["[DNT] Near a City Guard"] = {
429689,
},
["Café frío"] = {
429691,
},
["[DNT] Marker Aura - Searing Gorge"] = {
429693,
},
["Theater Event [NNF]"] = {
429698,
},
["[DNT] Void Zone - Ranged Attacker Behavior Area Trigger Aura"] = {
429703,
},
["[DNT]Snail Go Home Ping"] = {
429705,
},
["[DNT] Void Zone - Ranged Attacker Flee Aura"] = {
429708,
},
["Llamas formadoras"] = {
429710,
},
["Master Zone Scenario Pre-Event Boss + Advertising"] = {
429715,
445297,
450750,
},
["Salto de kóbold"] = {
429717,
429718,
429727,
},
["[DNT] Void Zone Creature Init"] = {
429738,
},
["Remy"] = {
429739,
451914,
},
["Cristal cargado"] = {
429741,
429744,
432902,
1236135,
1236169,
1236279,
1241240,
},
["[DNT] Beetle Health Reset"] = {
429745,
},
["Jaina Channel [DNT]"] = {
429751,
429752,
},
["[DNT]Award Small Amount of Beetle Currency"] = {
429755,
},
["[DNT] Elemental Barrage - Water"] = {
429767,
},
["Tromba de aire"] = {
429769,
429771,
},
["[DNT] Elemental Barrage - Air"] = {
429770,
},
["Tromba de tierra"] = {
429774,
429776,
},
["[DNT] Elemental Barrage - Earth"] = {
429775,
},
["[DNT] Summon ODIE"] = {
429786,
},
["[DNT] Trade District Aura"] = {
429789,
},
["Bocadillo de nudillos de latón"] = {
429799,
},
["Nudillos de latón de Brax"] = {
429802,
},
["Survivor Credit [DNT]"] = {
429810,
},
["Void Beam [DNT]"] = {
429814,
451443,
451810,
453198,
1254308,
1263483,
},
["[DNT] 10.2.5 AA Technoscrying - WQ - Cancel Scrying Mode"] = {
429815,
},
["Montando alfazaque"] = {
429816,
},
["Conversation / Kill Credit"] = {
429817,
},
["[DNT]Egg Sac Spell Visual"] = {
429833,
},
["Recuerdos de Teldrassil"] = {
429873,
},
["Espíritu de Teldrassil"] = {
429874,
431585,
},
["Orbes de las sombras"] = {
429876,
},
["Ráfaga ventosa"] = {
429877,
429879,
},
["Santuario de aire"] = {
429880,
430280,
443868,
443871,
452743,
452746,
},
["Aire respirable"] = {
429881,
},
["Arrojar poción de maná"] = {
429882,
429883,
},
["Iniciando investigación"] = {
429887,
430355,
430889,
430898,
430920,
430933,
},
["[DNT]Controller Cast See Egg Sac"] = {
429888,
},
["[DNT] Surging Growth"] = {
429891,
429981,
430575,
},
["Toque de Rancora"] = {
429893,
},
["[DNT] Mythic Feather Dest Visual"] = {
429897,
},
["Penumbra de Nathreza"] = {
429899,
},
["[DNT] Ramulost Rumors Kill Credit Kiespuch"] = {
429901,
},
["Crueldad de Kerxan"] = {
429902,
},
["Unión con las llamas"] = {
429903,
452413,
},
["Dagran Credit [DNT]"] = {
429904,
},
["Unión con las sombras"] = {
429906,
},
["[DNT] Angry Chicken - Auto Attack"] = {
429909,
},
["Usando piedra de alma"] = {
429911,
},
["Soulstone Visual [DNT]"] = {
429912,
},
["[DNT]Player Cast View Egg Sacs"] = {
429914,
},
["Máquina infernal"] = {
429917,
},
["[DNT] Witherbark Raptor - Auto Attack"] = {
429918,
},
["Pila de repollos"] = {
429920,
},
["Crear Chispa del despertar"] = {
429921,
},
["[DNT] Target Point"] = {
429922,
},
["Sobrecafeinado"] = {
429924,
},
["¡Tren trogg!"] = {
429925,
},
["Cosechar trufa"] = {
429927,
},
["Repollo"] = {
429928,
429957,
},
["Arrojar antídoto"] = {
429935,
429938,
},
["Emblema del despertar de vermis encantado"] = {
429945,
},
["Emblema del despertar de Aspecto encantado"] = {
429947,
},
["Emblema del despertar de vástago encantado"] = {
429948,
},
["Arcane Beam [DNT]"] = {
429954,
456511,
},
["[DNT] Ramulost Rumors Kill Credit 3X"] = {
429962,
},
["[DNT] Ramulost Rumors Kill Credit Kinnisant"] = {
429963,
},
["[DNT] Ramulost Rumors Kill Credit Langan"] = {
429964,
},
["[DNT] Ramulost Rumors Kill Credit Fuoleim"] = {
429965,
},
["[DNT] Ramulost Rumors Kill Credit Tofstrun"] = {
429966,
},
["[DNT] Ramulost Rumors Kill Credit Silbarspra"] = {
429967,
},
["[DNT] Ramulost Rumors Kill Credit Buhisan"] = {
429968,
},
["Pila de zanahorias"] = {
429971,
},
["[DNT] Awake"] = {
429977,
},
["[DNT]Make Beetle Animkit"] = {
429978,
},
["¡Excava, alfazaque, excava!"] = {
429979,
},
["[DNT] Impending Loom"] = {
429986,
430367,
430368,
430369,
430370,
430371,
430372,
},
["Misiles descontrolados"] = {
429992,
429993,
},
["[DNT] Mysterious Entity"] = {
429994,
},
["[DNT] Slumbering Druid"] = {
429995,
},
["Chatarra llameante"] = {
429996,
429999,
430000,
462373,
462376,
},
["Maleficio acuático"] = {
430001,
430634,
452528,
1242668,
},
["Relic Cosmetic [DNT]"] = {
430015,
},
["Extracción de calamar completa"] = {
430022,
},
["¡Palas para Eadweard!"] = {
430028,
},
["¡Libros para Eadweard!"] = {
430033,
},
["Gritos calcinantes"] = {
430051,
430052,
430053,
430444,
431887,
431888,
},
["[DNT] Talking Head"] = {
430054,
445173,
464218,
1241054,
1242029,
1245165,
},
["Amuleto enjoyado de Combatiente dracónico"] = {
430055,
},
["Sello enjoyado de Combatiente dracónico"] = {
430056,
},
["Máscara resistente de Combatiente dracónico"] = {
430057,
},
["Pechera resistente de Combatiente dracónico"] = {
430058,
},
["Calzas resistentes de Combatiente dracónico"] = {
430059,
},
["Hombreras resistentes de Combatiente dracónico"] = {
430060,
},
["Guantes resistentes de Combatiente dracónico"] = {
430061,
},
["Botas resistentes de Combatiente dracónico"] = {
430062,
},
["Cubremuñecas resistentes de Combatiente dracónico"] = {
430063,
},
["Cinturón resistente de Combatiente dracónico"] = {
430064,
},
["Capucha adamantina de Combatiente dracónico"] = {
430065,
},
["Malla de anillas adamantina de Combatiente dracónico"] = {
430066,
},
["Leotardos adamantinos de Combatiente dracónico"] = {
430067,
},
["Cubrehombros adamantinos de Combatiente dracónico"] = {
430068,
},
["Guanteletes adamantinos de Combatiente dracónico"] = {
430069,
},
["Botines adamantinos de Combatiente dracónico"] = {
430070,
},
["Puños adamantinos de Combatiente dracónico"] = {
430071,
},
["Faja adamantina de Combatiente dracónico"] = {
430072,
},
["Capa de tela salvaje de Combatiente dracónico"] = {
430073,
},
["Túnica de tela salvaje de Combatiente dracónico"] = {
430074,
},
["Botines de tela salvaje de Combatiente dracónico"] = {
430075,
},
["Guantes de tela salvaje de Combatiente dracónico"] = {
430076,
},
["Caperuza de tela salvaje de Combatiente dracónico"] = {
430077,
},
["Leotardos de tela salvaje de Combatiente dracónico"] = {
430078,
},
["Hombreras de tela salvaje de Combatiente dracónico"] = {
430079,
},
["Fajín de tela salvaje de Combatiente dracónico"] = {
430080,
},
["Braciles de tela salvaje de Combatiente dracónico"] = {
430081,
},
["Guardabrazos de draconio de Combatiente dracónico"] = {
430082,
},
["Coraza de draconio de Combatiente dracónico"] = {
430083,
},
["Guanteletes de draconio de Combatiente dracónico"] = {
430084,
},
["Grebas de draconio de Combatiente dracónico"] = {
430085,
},
["Yelmo de draconio de Combatiente dracónico"] = {
430086,
},
["Espaldares de draconio de Combatiente dracónico"] = {
430087,
},
["[DNT] In Normal Phase"] = {
430569,
},
["Escarpes de draconio de Combatiente dracónico"] = {
430088,
},
["Guardarrenes de draconio de Combatiente dracónico"] = {
430089,
},
["Medallón de Combatiente dracónico"] = {
430090,
},
["Insignia de prontitud de Combatiente dracónico"] = {
430091,
},
["Emblema de Combatiente dracónico"] = {
430092,
},
["Gafas de tela de Combatiente dracónico"] = {
430093,
},
["Gafas de cuero de Combatiente dracónico"] = {
430094,
},
["Gafas de malla de Combatiente dracónico"] = {
430095,
},
["Gafas de placas de Combatiente dracónico"] = {
430096,
},
["[DNT] Death"] = {
430106,
430158,
430290,
1219173,
1330019,
},
["Working: Using Rope [DNT]"] = {
430111,
},
["Skardyn Void Visual"] = {
430112,
},
["Attack2HL Modified: Rope Pull [DNT]"] = {
430114,
},
["Kit de reparación empapado"] = {
430115,
},
["Montura remota"] = {
430118,
433180,
436009,
446117,
1286576,
},
["Cañón antikobismales"] = {
430119,
430137,
430162,
430176,
},
["[DNT] Challenge to Duel 2"] = {
430122,
},
["Asiento alternativo"] = {
430123,
},
["[DNT] Teleport to Golem Factory"] = {
430124,
},
["Escudo de entropía"] = {
430125,
450628,
},
["Reparación de emergencia"] = {
430128,
430148,
},
["Electrocución dirigida"] = {
430129,
430147,
},
["[DNT] Make Durzan Exhausted"] = {
430130,
},
["[DNT] Make Durzan Unexhausted"] = {
430132,
},
["Cañón de refuerzo"] = {
430138,
},
["Rama de Secacorteza"] = {
430142,
},
["Blizzcon 2023 Footage Phase (DTM)"] = {
430143,
},
["[DNT]Lost Whelp 1 RP Line Aura"] = {
430144,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["Hacking Torment"] = {
430150,
},
["[DNT] Void Zone Pirate Captain Visuals"] = {
430151,
},
["[DNT]Lost Whelp 2 RP Line Aura"] = {
430152,
},
["[DNT]Lost Whelp 3 RP Line Aura"] = {
430153,
},
["[DNT]Lost Whelp 4 RP Line Aura"] = {
430154,
},
["[DNT]Lost Whelp 5 RP Line Aura"] = {
430155,
},
["[DNT]Lost Whelp 6 RP Line Aura"] = {
430156,
},
["Golpe de Vacío"] = {
430157,
472271,
1226803,
1231882,
1240853,
1240854,
1269926,
},
["Conversation Aura: Talk/Point/Cheer [DNT]"] = {
430159,
},
["Crear cieno elemental"] = {
430164,
},
["Explosión extintora"] = {
430171,
},
["Corrupción penetrante"] = {
430179,
430183,
430186,
433067,
458017,
},
["[DNT] Phase Start Teleport"] = {
430187,
},
["Kit robado"] = {
430190,
},
["Sube de nivel con mentoría de tropa"] = {
430191,
},
["Mueh'zala Ritual (DNT)"] = {
430196,
},
["[DNT] Pogg Kill Credit"] = {
430198,
},
["[DNT] Make Sheep Unexposed"] = {
430200,
},
["[DNT] Rest Fail"] = {
430201,
},
["[DNT] Rest Success"] = {
430203,
},
["Sujetado"] = {
430209,
},
["Aura de montura"] = {
430214,
},
["Cart Control Capture Point Unit West"] = {
430216,
},
["Merodeador gilneano"] = {
430225,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["Bubbles (DNT)"] = {
430235,
},
["[DNT] Create Box"] = {
430237,
},
["De cera y llamas"] = {
430241,
},
["Purificación ferviente"] = {
430247,
430248,
430249,
430250,
430267,
430270,
430272,
430545,
430548,
},
["¡Abundante!"] = {
430253,
453315,
1273164,
},
["Anulación de orden"] = {
430256,
432638,
432914,
},
["Healed a Soldier [DNT]"] = {
430258,
},
["Recuerdos de Gilneas"] = {
430265,
},
["Ram Carrying Crate [DNT]"] = {
430269,
},
["Ram Pulling Wagon [DNT]"] = {
430271,
},
["[DNT] Bad Liver"] = {
430273,
},
["Surgimiento congelado"] = {
430274,
},
["Sanador arathi"] = {
430281,
},
["Conjunto: Traje de noble gilneano"] = {
430283,
},
["Purificación ardiente"] = {
430291,
430292,
},
["[PH] Spider"] = {
430294,
430295,
430296,
430297,
},
["[DNT] Reforge Started"] = {
430300,
},
["[DNT] Slag Scatter"] = {
430304,
430305,
430306,
430307,
},
["Elección de abismo"] = {
430308,
},
["Taumaturgia"] = {
430315,
},
["Abismos"] = {
430317,
1221194,
},
["[DNT] Sword Trigger - H"] = {
430326,
},
["[DNT] Hug"] = {
430328,
},
["[DNT] All Done"] = {
430329,
},
["Invocar a Remy"] = {
430330,
},
["Arrojar almeja"] = {
430333,
},
["Pila de peces"] = {
430335,
},
["Pila de almejas"] = {
430336,
},
["[DNT] Ringing Bell - Right Hand"] = {
430337,
},
["[DNT] Pirate Jump - Grounded Tracker Aura"] = {
430338,
},
["[DNT] Pirate Double Jump - Cast Aura - Calculate Destination"] = {
430339,
},
["¡Runas para Eadweard!"] = {
430344,
},
["Experimentación meticulosa"] = {
430345,
},
["Stomp Bugs - Damage Spell [DNT]"] = {
430349,
1246469,
1288327,
},
["Book Bug Stomp Aura [DNT]"] = {
430350,
},
["Instrucciones de reparación"] = {
430351,
430765,
},
["Honey Collected [DNT]"] = {
430359,
},
["Adhesión"] = {
430360,
430450,
430451,
431061,
431078,
431116,
452765,
472805,
},
["Cepillando huesos"] = {
430361,
},
["Charged Crystal [DNT]"] = {
430365,
},
["[DNT] Ram Brother Permanent FX"] = {
430418,
},
["[DNT] Summon Guardian: Magni Bronzebeard"] = {
430423,
430424,
},
["[DNT] Summon Guardian: Dagran Thaurissan II"] = {
430428,
430429,
},
["[DNT] Streamer Visual"] = {
430446,
},
["Teletransporte en curso..."] = {
430447,
430448,
},
["[DNT] Pirate Jump - Air Override Aura"] = {
430460,
},
["Runes Appear [DNT]"] = {
430461,
},
["Destrucción radiante"] = {
430462,
1280394,
},
["[DNT] Player Appearance Aura - Default"] = {
430467,
},
["[DNT] Pirate Double Jump - Jump Charge Dest"] = {
430468,
},
["Phase Shift Aura [DNT]"] = {
430469,
},
["Item Level"] = {
430470,
},
["Violencia avivada por las llamas"] = {
430474,
430478,
},
["Estela de cenizas"] = {
430476,
},
["L2 Credit [DNT]"] = {
430480,
},
["R1 Credit [DNT]"] = {
430481,
},
["R2 Credit [DNT]"] = {
430483,
},
["Barca del amor elegante"] = {
430487,
430488,
430489,
},
["Lodestone Interact [DNT]"] = {
430490,
},
["Protección de Brisaveloz"] = {
430498,
430500,
431428,
431429,
444048,
444049,
452425,
452429,
},
["Vómito de llama de las sombras"] = {
430503,
430507,
430519,
431065,
431252,
431253,
},
["[DNT] ARTC - KAD"] = {
430505,
1248119,
},
["Grímpola de leyenda dracónica"] = {
430508,
},
["Muestra la luz"] = {
430509,
430551,
},
["Ragged Retch [DNT]"] = {
430514,
430520,
},
["[DNT] Ephemeral Flora"] = {
430521,
430531,
430547,
430553,
430560,
430562,
},
["[DNT] Smoking"] = {
430527,
},
["Auto-Adjuster Highlight 1. Delay Spell [DNT]"] = {
430528,
},
["Flora efímera"] = {
430533,
430563,
},
["[DNT] To Telogrus"] = {
430536,
},
["KC: Mining Rig"] = {
430540,
},
["10.2.5 HSAnn - HS Board - Minion Visual"] = {
430544,
},
["Palabra sagrada: serenidad"] = {
430546,
},
["Crate Credit [DNT]"] = {
430552,
440439,
440472,
},
["Aplastado y hecho a un lado"] = {
430555,
},
["10.2.5 HSAnn - Whizbang Portal"] = {
430556,
},
["¡Fizbang aparece!"] = {
430557,
},
["Mostrar farol"] = {
430558,
},
["KC: Puerta abierta"] = {
430561,
},
["Marcar - Recluta"] = {
430564,
},
["Invocar Valeir Tiracero"] = {
430567,
430568,
},
["Transportando draenita"] = {
430572,
430578,
},
["Draenite Credit [DNT]"] = {
430577,
},
["Aura de germinación"] = {
430583,
430588,
},
["Poción de sanación algari"] = {
430590,
431416,
},
["Poción de maná algari"] = {
430591,
431418,
},
["Delicia de morador de cuevas"] = {
430592,
431419,
},
["Suero de alma durmiente"] = {
430593,
431422,
},
["Jarabe de pisadas silenciosas"] = {
430594,
},
["Jarabe de revelaciones impactantes"] = {
430595,
431432,
431438,
},
["Vial grotesco"] = {
430596,
460074,
460076,
},
["Poción de concentración inquebrantable"] = {
430597,
431914,
},
["Poción de vanguardia"] = {
430598,
431925,
},
["Poción templada"] = {
430599,
431932,
},
["Poción del guepardo renacido"] = {
430600,
431941,
},
["Frasco de agresividad templada"] = {
430601,
431971,
},
["Frasco de presteza templada"] = {
430602,
431972,
},
["Frasco de versatilidad templada"] = {
430603,
431973,
},
["Frasco de maestría templada"] = {
430604,
431974,
},
["Frasco de caos alquímico"] = {
430605,
432021,
},
["Frasco sañoso de licores clásicos"] = {
430607,
432403,
},
["Frasco sañoso de honor"] = {
430608,
432430,
},
["Alijo de desarmado"] = {
430609,
},
["Frasco sañoso de bola de demolición"] = {
430611,
432452,
},
["Frasco de salvación"] = {
430612,
432473,
},
["Ampolla de ingenio concentrado"] = {
430614,
432306,
},
["Ampolla de veramira"] = {
430615,
432265,
},
["Ampolla de ambidextrismo mejorado"] = {
430616,
432304,
},
["Ampolla de temporadas generosas"] = {
430617,
432286,
},
["Bendiciones mercúricas"] = {
430618,
},
["Tormenta mercúrica"] = {
430619,
},
["Enrollado volátil"] = {
430620,
},
["Piedra volátil"] = {
430621,
},
["Llamada ominosa"] = {
430622,
},
["Penumbra ominosa"] = {
430623,
},
["Gloria resplandeciente"] = {
430624,
},
["Scene Placeholder"] = {
430625,
},
["Manos de velas"] = {
430629,
},
["Generación de vigor"] = {
430633,
},
["Preservado"] = {
430635,
},
["Invocar a Gaeret Velhan"] = {
430637,
430639,
},
["Invocar a Lallie Pirovesto"] = {
430640,
430641,
},
["[DNT] Take Gift"] = {
430642,
},
["Feromonas de Anub'azal"] = {
430649,
440812,
},
["¡Aparición del Yeti de Viento gélido!"] = {
430653,
432249,
},
["¡Aparición del Dr. Bum!"] = {
430654,
432251,
},
["Cañón de nave arathi"] = {
430655,
},
["¡Aparición de Parches!"] = {
430656,
432248,
},
["[DNT] Spellvis for Drakonid Blade"] = {
430660,
},
["[DNT] Spellvis for Drakonid Spyglass"] = {
430661,
},
["10.2.5 HSAnn - Whizbang - Despawn Visual"] = {
430662,
},
["[DNT] Credit send"] = {
430665,
437031,
445155,
446347,
448408,
459334,
463649,
463965,
1243625,
1243837,
1244948,
1247727,
1248188,
1252627,
1258674,
1258675,
1258821,
1264965,
1266780,
1275844,
},
["Señal de tormentas despiertas"] = {
430666,
},
["Señal de brasas despiertas"] = {
430668,
},
["Señal de sueños despiertos"] = {
430669,
},
["[DNT] Clone clear"] = {
430670,
},
["¡Aparición de robot bum!"] = {
430675,
430691,
430693,
},
["Add Boom Area Trigger"] = {
430676,
},
["Tormenta de falla de Vacío"] = {
430679,
430683,
1252565,
},
["Soul Ritual [DNT]"] = {
430680,
},
["Trueno retumbante"] = {
430681,
430684,
},
["Falla del Vacío inestable"] = {
430685,
1252578,
},
["Salto bum"] = {
430687,
},
["Soul Ritual Beam [DNT]"] = {
430688,
},
["Major Finds - Clear All Auras [DNT]"] = {
430689,
},
["Entropía acogedora"] = {
430692,
},
["Loa Ritual [DNT]"] = {
430695,
},
["Riverbed Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430697,
},
["Cliffside - Clear All + Despawn [DNT]"] = {
430698,
},
["Tower Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430699,
},
["Cliffside Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430700,
},
["Acepta las sombras"] = {
430704,
442417,
},
["Cliffside Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430705,
},
["Tower Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430706,
},
["Sabuesos de las sombras"] = {
430707,
},
["Riverbed Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430708,
},
["Taxi Visual [DNT]"] = {
430710,
},
["Cadenas oscuras"] = {
430712,
442391,
442392,
442396,
442399,
},
["[DNT] Create Game Object"] = {
430724,
442540,
442796,
442911,
448414,
451972,
462378,
},
["[DNT] Flowers Trigger"] = {
430725,
430960,
},
["[DNT] Bront Kill Credit"] = {
430726,
},
["Portal: ¿Gala de Regalos...?"] = {
430728,
430729,
1216696,
1216697,
},
["[DNT] Attention Trigger"] = {
430730,
},
["Rizzi está hablando"] = {
430731,
},
["Aún no terminó"] = {
430732,
},
["¿Cuánto más va a hablar?"] = {
430733,
},
["¡Al fin!"] = {
430734,
},
["Disfraz: Kóbold"] = {
430737,
430738,
431011,
431012,
431023,
},
["Boss 2 Runback"] = {
430739,
},
["Boss 2 Runback Teleport"] = {
430740,
},
["[DNT] Pirate Double Jump - Knockback Dest"] = {
430743,
},
["Boss 3 Runback"] = {
430744,
},
["Boss 3 Runback Teleport"] = {
430745,
},
["Un momento..."] = {
430746,
448350,
458107,
},
["Caparazón del Vacío"] = {
430748,
430754,
430758,
445262,
1231932,
1237689,
1257181,
1264148,
1271770,
},
["Boom Bot Checkin"] = {
430749,
},
["Burbuja abisal"] = {
430750,
430761,
1286704,
1289603,
},
["Generador de robots bum"] = {
430751,
},
["WQ - COMPLETE - Cancel Scrying AND Track for Trading Post [DNT]"] = {
430752,
},
["[DNT] Pirate Double Jump - Landing Recovery Aura"] = {
430753,
},
["Zambullida semiprofunda"] = {
430755,
},
["Grant Kill Credit: Taelloch Investigation [DNT]"] = {
430756,
},
["Smite [DNT]"] = {
430759,
},
["Cuerno clamaabismos"] = {
430760,
},
["[DNT] Throw Pillow"] = {
430763,
},
["Ping: Knock Door A [DNT]"] = {
430766,
},
["Lontarifle de Auebry"] = {
430770,
430772,
430775,
430778,
460610,
},
["Chapel Phase"] = {
430774,
},
["Esencia"] = {
430780,
},
["Ping: Knock Door B [DNT]"] = {
430783,
},
["Ping: Knock Door C [DNT]"] = {
430784,
},
["Ping: Knock Door D [DNT]"] = {
430785,
},
["Ping: Knock Door E [DNT]"] = {
430786,
},
["Ping: AT 1 - Enter Town [DNT]"] = {
430787,
},
["Ping: AT 2 - Market Stall [DNT]"] = {
430788,
},
["Ping: AT 3 - Fountain [DNT]"] = {
430789,
},
["Ping: AT 4 - Rubble [DNT]"] = {
430790,
},
["Ping: AT 5 - Forge [DNT]"] = {
430791,
},
["Ping: AT 6 - Tools [DNT]"] = {
430792,
},
["Ping: Interact 1 - Slate [DNT]"] = {
430793,
},
["Ping: Interact 2 - Cart [DNT]"] = {
430794,
},
["Artilugio de Exgi"] = {
430795,
430801,
},
["Ping: Interact 3 - Slate [DNT]"] = {
430796,
},
["Ping: Interact 4 - Dead Wildlife [DNT]"] = {
430797,
},
["Ping: Interact 5 - Slate [DNT]"] = {
430798,
},
["Inercia entrópica"] = {
430799,
},
["Ping: Interact 6 - Slate [DNT]"] = {
430800,
},
["Artilugio de Egzi"] = {
430802,
},
["Marcador de vela"] = {
430804,
},
["[DNT] Pirate Jump - Jump Fall Override Aura"] = {
430807,
},
["Destruir tableros de juego"] = {
430808,
},
["Sombras atrayentes"] = {
430812,
430814,
430834,
452932,
},
["Loa Ritual Bwonsamdi [DNT]"] = {
430813,
},
["Aquí está oscureciendo"] = {
430815,
430819,
438868,
438873,
},
["Memory Despawn [DNT]"] = {
430821,
},
["[DNT] Pirate Double Jump - Face Dest"] = {
430822,
},
["Tablero destruido (Repulsión)"] = {
430824,
},
["Cañería"] = {
430826,
430838,
},
["Barril de agua"] = {
430827,
},
["[DNT] Arcane Pop & Dissolve Effect"] = {
430829,
},
["Engaño de la Tejedora"] = {
430831,
430832,
},
["Jani Aura (DNT)"] = {
430840,
},
["Korgran Running to Terrace"] = {
430842,
},
["KC: Weapon Crate [DNT]"] = {
430845,
},
["Elevarse potenciado"] = {
430846,
},
["Ping Speaker [DNT]"] = {
430848,
431132,
},
["Interact with Weapon Crate [DNT]"] = {
430850,
},
["Lukou Impact (Impact Only - Large) [DNT]"] = {
430853,
},
["[DNT] Oops - H"] = {
430854,
},
["[DNT] Oops - A"] = {
430855,
},
["Rociador de agua"] = {
430856,
},
["Ping Speaker via Event [DNT]"] = {
430857,
},
["[DNT] Arcane Pop & Dust Cloud"] = {
430860,
},
["Alimentar corvonimbo"] = {
430862,
},
["[DNT] Gurnot Guardian Aura"] = {
430863,
},
["Lanzamiento aéreo"] = {
430865,
1243610,
},
["[DNT] Pirate Double Jump - Face Vehicle Air Tracker Aura"] = {
430869,
},
["Invocar tablero de juego"] = {
430884,
},
["Prueba de abismos"] = {
430885,
1223297,
1224507,
1250727,
1265893,
},
["Cerca de otro tablero"] = {
430887,
},
["10.2.5 HSAnn - HS Table - Child Channel"] = {
430891,
},
["Learn Empowered Soaring [DNT]"] = {
430892,
},
["Interact with Weapon Crate 1 [DNT]"] = {
430893,
},
["Absorción de cera"] = {
430894,
},
["[DNT] Letter Trigger"] = {
430897,
},
["[DNT] Yellow Tint"] = {
430899,
430971,
},
["[DNT] Pirate Double Jump - Uncontrollable Speed Air Dodge"] = {
430900,
},
["Interact with Weapon Crate 2 [DNT]"] = {
430901,
},
["Interact with Weapon Crate 3 [DNT]"] = {
430902,
},
["Large Candle Final [DNT]"] = {
430905,
},
["Medium Candle Final [DNT]"] = {
430906,
},
["Small Candle Final [DNT]"] = {
430907,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Ground"] = {
430908,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Water"] = {
430909,
},
["[DNT] Dragon Isles - Sound Squisher - Creature Crusher"] = {
430910,
443942,
},
["Soltar semillas"] = {
430913,
430914,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead04 Looping at 0%)"] = {
430916,
},
["Arrojar pupila de vidrio"] = {
430921,
430924,
},
["Jugar carta común"] = {
430923,
},
["Plantar"] = {
430934,
},
["Despegue acelerado"] = {
430935,
},
["Invocar a Velhan"] = {
430956,
},
["Compañía de Velhan"] = {
430957,
},
["[DNT] Gave Flowers"] = {
430961,
},
["[DNT] Flowers in Hair"] = {
430962,
},
["[DNT] Fishing"] = {
430963,
1224346,
1224497,
},
["[DNT] Lush Bee Flower"] = {
430964,
},
["[DNT] Lush Lasher Flower"] = {
430965,
},
["Emoción de lo salvaje"] = {
430966,
},
["Jugar carta rara"] = {
430968,
},
["Jugar carta épica"] = {
430969,
},
["Jugar carta legendaria"] = {
430970,
},
["10.2.5 HSAnn - HS Minion  - Transform - Chillwind Yeti"] = {
430972,
},
["10.2.5 HSAnn - HS Table onSpawn"] = {
430973,
},
["[DNT] Void Zone - Grant Experience - Kill Player"] = {
430974,
449492,
449495,
449496,
449499,
},
["Ayuda de Rapidina"] = {
430977,
430978,
},
["Pegajosidad de recuerdos"] = {
430980,
},
["[DNT] Evil Smashed"] = {
430986,
},
["[DNT] Despawn bugs"] = {
430987,
},
["Acomodando"] = {
430988,
437004,
},
["Aura de asesino"] = {
430993,
},
["[DNT] Proc Test Reaction"] = {
430994,
},
["[DNT] Aura - Proc Surge Forward"] = {
430995,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Fluff Pillow"] = {
430998,
},
["[DNT] Void Zone - Set Next Level Experience"] = {
431002,
},
["[DNT] Bugs"] = {
431004,
},
["[DNT] Aura - Proc Skyward Ascent"] = {
431006,
},
["[DNT] Aura - Proc Whirling Surge"] = {
431007,
},
["Create Item and Kill Credit [DNT]"] = {
431009,
},
["Barretechos"] = {
431013,
},
["¡Atrapado por la red!"] = {
431014,
},
["Marcar - ¡Retirada!"] = {
431016,
},
["Jugar carta salvaje"] = {
431019,
},
["10.2.5 HSAnn - HS Minion  - Transform - Grover Tender"] = {
431020,
},
["Cosmetic Aura: Crown"] = {
431021,
},
["Invocar a Brinthe"] = {
431024,
431025,
432314,
432315,
},
["Invocar a Moira"] = {
431026,
431027,
435188,
435189,
},
["Candle Convo Ping 1"] = {
431028,
},
["Candle Convo Ping 2"] = {
431029,
},
["Holding Sargerite [DNT]"] = {
431036,
},
["10.2.5 HSAnn - HS Board - Minion Visual - Dies"] = {
431037,
},
["Maestría de pirofrío"] = {
431038,
},
["Maestría de escarcha"] = {
431039,
},
["Maestría de fuego"] = {
431040,
},
["Descarga de pirofrío"] = {
431044,
468655,
1295919,
1295925,
},
["Draco Ala Abisal de los Jinetes de Azeroth"] = {
431049,
},
["Draco fantástico de los Jinetes de Azeroth"] = {
431050,
},
["[DNT] Motes of Storm Rooks"] = {
431053,
},
["[DNT] Stormrider Mount Up"] = {
431054,
},
["[DNT] Remove Motes of Storm Rooks"] = {
431055,
},
["[DNT] Spiral Triburst Fireworks"] = {
431056,
},
["[DNT] Pink Fireworks"] = {
431057,
},
["Lanzar estallidos lumínicos rosas"] = {
431058,
},
["Afinidad de pirofrío"] = {
431064,
},
["Resguardo imbuido"] = {
431066,
},
["Afinidad elemental"] = {
431067,
},
["Grados fluctuantes"] = {
431068,
},
["Restos de enredarred"] = {
431070,
455520,
},
["Invocar pieza de juego 1"] = {
431080,
},
["Teletransporte a falla del Vacío"] = {
431081,
431082,
431083,
431084,
431085,
431104,
431107,
456364,
},
["Núcleo isotérmico"] = {
431095,
},
["Abrasión de escarcha"] = {
431103,
},
["Fuego y escarcha"] = {
431105,
431112,
},
["Maintain Summon - Moira [DNT]"] = {
431113,
431114,
431115,
},
["Condicionamiento térmico"] = {
431117,
},
["Maintain Summon - Dagran [DNT]"] = {
431120,
431121,
431122,
},
["Maintain Summon - Apply both Moira and Dagran [DNT]"] = {
431123,
},
["[DNT] Pirate - Scale Aura"] = {
431128,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["Mandíbula poltergeist"] = {
431141,
},
["Cancel Summon - Moira and Dagran [DNT]"] = {
431143,
},
["Tajo inverso"] = {
431149,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Copia de cera"] = {
431158,
431160,
431163,
431180,
431211,
459963,
},
["Maintain Summon - stormrook mount 1 [DNT]"] = {
431159,
431502,
431512,
},
["Patada inversa"] = {
431161,
},
["Infusión de pirofrío"] = {
431166,
431171,
},
["Invocar pieza de juego 2"] = {
431170,
},
["Potenciación de pirofrío"] = {
431176,
431177,
431186,
},
["Pirocongelación apresurada"] = {
431178,
1278079,
},
["Estatua de cera"] = {
431179,
454203,
},
["Summon Elemental [DNT]"] = {
431185,
},
["Steam - Cosmetic - All Versions"] = {
431188,
},
["Temperaturas extremas"] = {
431189,
431190,
},
["Abandonar el vehículo actual y subirse al vehículo del objetivo."] = {
431193,
},
["Steam - Cosmetic - 0d rotation"] = {
431194,
},
["Steam - Cosmetic - 45d rotation"] = {
431196,
},
["Steam - Cosmetic - 90d rotation"] = {
431197,
},
["Steam - Cosmetic - 135d rotation"] = {
431198,
},
["Steam - Cosmetic - 225d rotation"] = {
431199,
},
["Luz de la vela"] = {
431200,
},
["Steam - Cosmetic - 270d rotation"] = {
431201,
},
["Steam - Cosmetic - 315d rotation"] = {
431202,
},
["Steam - Cosmetic - Top Angle Versions"] = {
431204,
},
["[DNT] Random Fireworks"] = {
431208,
},
["Lightning Spark - Cosmetic - Top Angle Versions"] = {
431209,
},
["[DNT] Fireworks Glow"] = {
431210,
431215,
},
["Candle Convo Ping 3"] = {
431212,
},
["Create Backup Trigger [DNT]"] = {
431213,
},
["Spawn Portal [DNT]"] = {
431214,
},
["Spawn Portal Large [DNT]"] = {
431217,
},
["Vileza creciente"] = {
431218,
},
["[DNT] 11.0 Z1 - Max Level - Storm Rook Sidewinder (RPS)"] = {
431234,
},
["[DNT] Void Zone - Cancel Racial Passives - BRUTE FORCE - Offset Racial Stats"] = {
431235,
},
["Bengala del Vacío"] = {
431240,
431241,
431249,
431259,
434210,
434211,
},
["Candle Convo Ping 4 - All Out"] = {
431242,
},
["Recordatorio de disfraz"] = {
431243,
},
["Enter Wax Room Convo Ping"] = {
431244,
},
["Waximus Dead Convo Ping"] = {
431245,
},
["Enter Throne Room Convo Ping"] = {
431246,
},
["Dripear Dies Convo Ping"] = {
431247,
},
["Have Crown Convo Ping"] = {
431248,
},
["¡Fuego de cañón!"] = {
431255,
},
["Aura ardiente"] = {
431256,
},
["Completador de misiones"] = {
431258,
},
["[DNT]Barn Debris Kill Credit"] = {
431265,
},
["[DNT] Summon Void Monsters"] = {
431267,
431269,
},
["[DNT]Barn Dust Missiles"] = {
431275,
},
["Choque - Ralentizar"] = {
431276,
},
["Repelido"] = {
431278,
465855,
465857,
},
["[DNT]Periodic Aura - Barn Dust Missiles"] = {
431279,
},
["Mapa de tropa de todas partes al mismo tiempo"] = {
431280,
},
["Mención dracónica"] = {
431284,
},
["Azote de vela"] = {
431291,
},
["KCtP: Weapon Crate [DNT]"] = {
431292,
},
["Témpanos oscuros"] = {
431304,
431305,
},
["Ping Farmers to Equip via Event [DNT]"] = {
431306,
},
["Interact with Weapon Crate - Placing [DNT]"] = {
431307,
},
["Sombras enredadoras"] = {
431309,
},
["[DNT] Large Fire"] = {
431310,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile (RPS)"] = {
431313,
},
["[DNT] Missile Target Strike"] = {
431316,
},
["Weapon Visual Swap [DNT]"] = {
431317,
431327,
431328,
},
["Bomba de conocimiento"] = {
431318,
431321,
431343,
431344,
431361,
},
["Blandón de las sombras"] = {
431319,
},
["Descarga de cera"] = {
431322,
461879,
},
["[DNT] Cosmic Void Channeling"] = {
431324,
443653,
1220963,
1252378,
},
["Conjunto: Atavío de ruina sombría de señor del terror"] = {
431325,
},
["Conjunto: Atavío de ruina venenosa de señor del terror"] = {
431326,
},
["Conjunto: Ropajes de bruja del amor"] = {
431329,
},
["Conjunto: Ropajes de bruja del cielo"] = {
431330,
},
["Conjunto: Ropajes de bruja del crepúsculo"] = {
431331,
},
["Inspeccionando azadón"] = {
431334,
},
["Aturdimiento congelado"] = {
431336,
},
["Blandón vil"] = {
431338,
},
["Blandón en llamas"] = {
431339,
},
["[DNT] To Eredath"] = {
431342,
1310415,
},
["Evento de fuego"] = {
431345,
},
["Atuendo de los Tishataan"] = {
431346,
},
["Dump Area Trigger"] = {
431347,
1220532,
},
["Erupción atormentadora"] = {
431349,
431350,
431352,
452972,
},
["[DNT] Pirate Double Jump - Landing Recovery Jump Override"] = {
431351,
},
["[DNT] Pirate Double Jump - Knockback Gravity"] = {
431356,
},
["Zorro amistorro"] = {
431357,
},
["Zorro surcacielos"] = {
431359,
},
["Merodeador del cielo crepuscular"] = {
431360,
},
["[DNT] Alleria Shoots Bow - Missile"] = {
431363,
443861,
443863,
443873,
1233608,
1233872,
},
["Rayo del tormento"] = {
431364,
431365,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action"] = {
431367,
},
["Cargar a Suertudo"] = {
431370,
},
["Cuerda enrollada"] = {
431371,
},
["Inspeccionando farol"] = {
431374,
},
["Vigilar"] = {
431378,
},
["Inspeccionando bolsa"] = {
431379,
},
["Chequeo de área"] = {
431385,
431387,
448641,
},
["Martillo empíreo"] = {
431398,
431625,
},
["Salto de taxi"] = {
431400,
431403,
},
["¡Tiren!"] = {
431401,
446126,
446759,
},
["Gracia solar"] = {
431404,
},
["Voluntad del alba"] = {
431406,
431462,
431467,
431752,
456779,
},
["Radiancia persistente"] = {
431407,
},
["[DNT] Set Faction Reputation"] = {
431408,
431409,
434530,
434728,
434960,
434961,
434962,
434963,
436709,
436710,
436711,
436712,
436714,
442193,
442194,
444927,
},
["[DNT] Decoration"] = {
431410,
},
["[DNT] TEMPLATE - Set Faction Rep - Friendly"] = {
431411,
},
["[DNT] TEMPLATE - Set Faction Rep - Hostile"] = {
431412,
},
["Abrasamiento solar"] = {
431413,
431414,
431415,
},
["10.2.5 HSAnn - Boss Fight - Trash Mob Dies"] = {
431417,
},
["Reanimación de restos"] = {
431420,
431421,
},
["Caminando con cautela"] = {
431424,
},
["Avatar del sol"] = {
431425,
431907,
431910,
431911,
431939,
463073,
463074,
463075,
},
["Amarre de lince"] = {
431430,
431465,
},
["Runic Circle [DNT]"] = {
431431,
},
["Atuendo ceremonial draénico"] = {
431434,
},
["Invocación de prrrlock"] = {
431437,
431440,
},
["Grimorio"] = {
431439,
},
["Cronollama"] = {
431442,
431483,
431582,
431583,
431584,
},
["Cronollamas"] = {
431443,
1237591,
},
["Revelado sorprendentemente"] = {
431444,
},
["Stone Trigger Visual [DNT]"] = {
431445,
},
["Sol eterno"] = {
431452,
},
["Guard Reassurance Choice Ping 01"] = {
431453,
},
["Guard Reassurance Choice Ping 02"] = {
431454,
},
["Guard Reassurance Choice Ping 03"] = {
431455,
},
["Guard Reassurance Choice Ping 04"] = {
431456,
},
["Vindicación ferviente"] = {
431463,
},
["Vigilancia del templario"] = {
431464,
431469,
},
["Vil"] = {
431470,
432611,
1320231,
},
["Invocación de saltasombras"] = {
431471,
431472,
},
["Arrojar telarañas"] = {
431473,
},
["Hidden Aura [DNT]"] = {
431475,
},
["Rayos resplandecientes"] = {
431480,
431481,
},
["Estrella de la mañana"] = {
431482,
431539,
431568,
},
["Matriz de inestabilidad"] = {
431484,
},
["Lanzamiento de caja de yesca"] = {
431485,
},
["Luz de torre del alba"] = {
431486,
441966,
},
["[DNT] 11.0 Z1 - Theater - Award Participation (RPS)"] = {
431490,
469235,
},
["Filoscuro"] = {
431493,
},
["Filo negro"] = {
431494,
453860,
},
["Cebo ilusorio"] = {
431495,
431521,
431528,
445131,
445135,
445136,
463312,
463313,
},
["Ping Vehicle to Cast Illusion"] = {
431499,
},
["Esfera de maná"] = {
431501,
431510,
431513,
431540,
431541,
431542,
432725,
432726,
432727,
432728,
432729,
432730,
432731,
432732,
432733,
432734,
432736,
432737,
432738,
432739,
432740,
432741,
432742,
432744,
440975,
},
["Recuerdo naciente"] = {
431503,
431506,
431509,
},
["Emanaciones extrañas"] = {
431504,
431516,
},
["Ver recuerdo"] = {
431505,
431507,
431508,
},
["Kobyss Lure Creature Alpha"] = {
431511,
452170,
},
["[DNT] Void Zone - Teleport - Lobby"] = {
431514,
},
["[DNT] Void Zone - Teleport - Game"] = {
431515,
},
["Maintain Summon - stormrook mount 2 [DNT]"] = {
431523,
431524,
431525,
},
["Contenedor extraño"] = {
431530,
431545,
},
["Sacudir los cielos"] = {
431533,
431536,
},
["[DNT] Holding Flowers"] = {
431535,
},
["Poder verdadero"] = {
431548,
},
["Gritos de redención"] = {
431550,
},
["Descarga colérica"] = {
431551,
},
["Frasco robado"] = {
431553,
},
["Matón"] = {
431554,
431555,
431558,
431561,
440022,
440023,
440026,
},
["Cadera destrozada"] = {
431569,
},
["Festín de carne"] = {
431571,
442794,
},
["Calcificar cordyceps"] = {
431578,
},
["Visual: Impaled Human"] = {
431580,
},
["Convo Launcher"] = {
431590,
},
["Archivos de Azeroth: sitios Lecho del Río, Observatorio de la Concordia y Ateneo Perdido"] = {
431591,
},
["Archivos de Azeroth: Alto del Ala Superior, sitio El Confín Prohibido"] = {
431592,
},
["Archivos de Azeroth: Isla Calavera de Dragón, sitio El Confín Prohibido"] = {
431593,
},
["Archivos de Azeroth: Alto de Igira, sitio Caverna Zaralek"] = {
431594,
},
["Archivos de Azeroth: Mirada de Neltharion, sitio Caverna Zaralek"] = {
431595,
},
["Empujando carro"] = {
431596,
},
["Destrozar remanente radiante"] = {
431597,
431598,
},
["Invocación de compañeros"] = {
431599,
},
["¡Dinamita!"] = {
431603,
431609,
447288,
},
["[DNT] Unpainted Scenery"] = {
431607,
},
["Grant Kill Credit: Interact 1 - Slate [DNT]"] = {
431614,
},
["[DNT] Theater - Painter (RPS)"] = {
431626,
},
["[DNT] Theater - Cancel Painter (RPS)"] = {
431627,
},
["Grant Kill Credit: Interact 2 - Minecart [DNT]"] = {
431628,
},
["[DNT/UNUSED] AICast"] = {
431629,
},
["[DNT] Glitched"] = {
431631,
},
["Grant Kill Credit: Interact 3 - Slate [DNT]"] = {
431632,
},
["Grant Kill Credit: Interact 4 - Dead Creature [DNT]"] = {
431634,
},
["Acometida umbría"] = {
431637,
431638,
431660,
},
["Golpe rápido brutal"] = {
431639,
451238,
451239,
},
["Grant Kill Credit: Interact 5 - Slate [DNT]"] = {
431642,
},
["Piedra del hogar"] = {
431644,
},
["Grant Kill Credit: Interact 6 - Slate [DNT]"] = {
431646,
},
["Primacía"] = {
431654,
431657,
},
["Grant Kill Credit: Knock on Door E [DNT]"] = {
431661,
},
["Channel: Dark Water Magic to Target"] = {
431665,
452280,
},
["Trepamuros"] = {
431667,
435425,
},
["Void Zone - Loot Chest - Kill Credit and Object Tracker"] = {
431671,
},
["Cántico chirriante"] = {
431674,
},
["Saqueando"] = {
431680,
432526,
432527,
432528,
437470,
437639,
437682,
437683,
},
["Feromonas de caparapincho"] = {
431682,
},
["Feromona de volador"] = {
431686,
},
["Llamado superior"] = {
431687,
},
["Grilletes de madeja lúgubre"] = {
431697,
456866,
},
["[DNT] Challenge Arathi Recruit"] = {
431701,
},
["Excavar mente"] = {
431702,
456748,
},
["ReverseCast: Challenge Arathi Recruit"] = {
431703,
},
["Posibilidad infinita"] = {
431709,
},
["Cable navaja de seda"] = {
431713,
431714,
},
["Adepto de Nozdormu"] = {
431715,
},
["Hilo del destino"] = {
431716,
432895,
432896,
443515,
443519,
443590,
},
["[DNT] Credit"] = {
431717,
460776,
462022,
464737,
1240317,
1253823,
1258369,
1266532,
1268776,
1286312,
1287502,
1293676,
},
["Mina reptante invocada"] = {
431719,
},
["Explosivos revueltos"] = {
431721,
431722,
431723,
431724,
431726,
},
["[DNT] Theater - Carver (RPS)"] = {
431728,
},
["[DNT] Theater - Cancel Carver (RPS)"] = {
431729,
},
["Cruzado sacrosanto"] = {
431730,
461867,
461885,
461926,
},
["Cliffside Complete - Clear All + Despawn [DNT]"] = {
431736,
},
["Tower Complete - Clear All + Despawn [DNT]"] = {
431737,
},
["Riverbed Complete - Clear All + Despawn [DNT]"] = {
431738,
},
["Reclutando..."] = {
431739,
},
["Capa de potencial infinito"] = {
431760,
},
["Grant Kill Credit: Investigate Cry for Help [DNT]"] = {
431763,
},
["Play RTC: Magni Protects Dagran"] = {
431764,
1267075,
},
["Canalización de telaraña"] = {
431770,
},
["Extremidades paralizadas"] = {
431773,
},
["Create Area Trigger [DNT]"] = {
431780,
431784,
431787,
432066,
432067,
432166,
434703,
452878,
452880,
452886,
457019,
458202,
466711,
467288,
474405,
1215160,
},
["Gun - Nathan Test"] = {
431782,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["Nidada de emblemas del despertar de vermis"] = {
431789,
},
["Tiempos de la carrera: Apremio de Fuego Infernal"] = {
431798,
},
["Tiempos de la carrera: Aventura Colmillo Torcido"] = {
431799,
},
["Tiempos de la carrera: Gresca de Filospada"] = {
431800,
},
["Tiempos de la carrera: Desgarro de Telaar"] = {
431801,
},
["Tiempos de la carrera: Adrenalina del Alto Rajaespina"] = {
431802,
},
["Tiempos de la carrera: Circuito de Auchindoun"] = {
431803,
},
["Tiempos de la carrera: Barrido del Castillo de la Tempestad"] = {
431804,
},
["Tiempos de la carrera: Chassé de la Ciudad de Shattrath"] = {
431805,
},
["Tiempos de la carrera: Machaque de las Sombras"] = {
431806,
},
["Tiempos de la carrera: Excursión del Ecodomo"] = {
431807,
},
["Tiempos de la carrera: Arrebato Mazo de Guerra"] = {
431808,
},
["Tiempos de la carrera: Despegue de Skettis"] = {
431809,
},
["Tiempos de la carrera: Alboroto de las Fosas Viles"] = {
431810,
},
["Corazón en erupción"] = {
431811,
},
["Update Player Phase/Auras and Tracking Quest [DNT]"] = {
431814,
},
["Reclinado"] = {
431815,
1286439,
},
["¡Aparición de Ogro Puño de Roca!"] = {
431817,
432250,
},
["¡Aparición de Bruto!"] = {
431818,
},
["Realizando"] = {
431819,
},
["Invocación de esquife de farolero"] = {
431822,
431823,
444969,
444971,
447507,
447509,
447511,
},
["Instrucciones de senda acuática"] = {
431824,
},
["Nidada vivaz de emblemas de ensueño de vermis"] = {
431825,
},
["Pieza de cosechador"] = {
431828,
431830,
431837,
},
["Invocación de esquife de farolero, reinicio"] = {
431831,
442145,
442154,
447524,
447527,
447528,
448059,
448070,
},
["[DNT] Kobold Steals Sack"] = {
431836,
},
["[DNT] Player Appearance Aura - Party Leader"] = {
431838,
},
["Amo del destino"] = {
431840,
431846,
436156,
440743,
},
["Picante"] = {
431847,
},
["[DNT] EAB Spot Transport"] = {
431850,
432641,
432826,
432833,
447263,
},
["Engranaje de control principal"] = {
431855,
},
["Cesta letárgica de emblemas del despertar de Aspecto"] = {
431857,
},
["Cartera inquieta de emblemas del despertar de draco"] = {
431859,
},
["Máquina topo-gráfica"] = {
431860,
},
["Inmutable"] = {
431864,
},
["[DNT] Summons Ride Skiff"] = {
431866,
441170,
441997,
442049,
442050,
447924,
447925,
},
["Nidada vivaz de emblemas del despertar de vermis"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["Invocación de Faerin"] = {
431871,
439068,
},
["Temporalidad"] = {
431872,
431873,
},
["[DNT] 11.0 Z1 - Theater - Award Participation to Target - 1 (RPS)"] = {
431877,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T0"] = {
431878,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T1"] = {
431879,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2"] = {
431880,
},
["Camaradas de corazón"] = {
431881,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["[DNT] Blunted Weapons Collected"] = {
431889,
},
["[DNT] Theater - Weapon Collector (RPS)"] = {
431890,
},
["[DNT] Theater - Cancel Weapon Collector (RPS)"] = {
431891,
},
["Magnaflama menor"] = {
431892,
436047,
436048,
},
["Llevando hidromiel cinéreo"] = {
431895,
437165,
},
["Grito alborotador"] = {
431896,
431897,
452418,
},
["Arrojar hidromiel cinéreo"] = {
431902,
431906,
},
["Husmeo"] = {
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
["Detección ascendida"] = {
431920,
},
["[DNT] Barrel Explosion - On Hit"] = {
431923,
},
["Desencerar"] = {
431924,
},
["Quest Objective Push [DNT]"] = {
431928,
431956,
},
["Convoy move Timer [DNT]"] = {
431929,
431955,
},
["[DNT] Trigger Faerin and Anduin to Despawn"] = {
431933,
},
["Separación enmarañada"] = {
431934,
431935,
},
["Bendición del farolero"] = {
431936,
431937,
431963,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action - Ground Cancel"] = {
431938,
},
["[DNT] Barrel Roll - Cancel"] = {
431940,
},
["[DNT] Barrel Roll - Area Trigger Collider"] = {
431943,
},
["Ritual diabólico: señor supremo"] = {
431944,
},
["Parroquianos revoltosos"] = {
431948,
1256706,
},
["Parasol de seda delicado"] = {
431949,
},
["Saltar a plataforma"] = {
431952,
454402,
},
["Sanación del farolero"] = {
431953,
},
["Invocar zánganos"] = {
431960,
449072,
458271,
},
["Cera voladora"] = {
431968,
431997,
432000,
},
["Frasco"] = {
431970,
},
["[DNT] Win BULL-E"] = {
431976,
},
["[DNT] Win Barrels o' Fun"] = {
431977,
},
["Detector de vagonetas"] = {
431978,
},
["Phase Out"] = {
431979,
},
["Marcar área circundante"] = {
431983,
},
["Convergencia temporal"] = {
431984,
431991,
},
["[DNT] Theater - Set Striker (RPS)"] = {
431986,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 10 (RPS)"] = {
431987,
},
["[DNT] Theater - Cancel Striker (RPS)"] = {
431988,
},
["Phase Out (Delay Trigger)"] = {
431989,
},
["Rosa de los vientos"] = {
431992,
},
["Parasol de jade delicado"] = {
431994,
},
["Parasol carmesí delicado"] = {
431998,
},
["Parasol de ébano delicado"] = {
432001,
},
["Oportunidad de oro"] = {
432004,
},
["Motas de aceleración"] = {
432008,
432060,
432061,
432101,
},
["Marcar área circundante (2)"] = {
432010,
},
["Fragmento de caparazón"] = {
432026,
},
["Colmillos brutales"] = {
432028,
},
["Sangre inmovilizante"] = {
432031,
433662,
},
["Amenaza cortante"] = {
432035,
432036,
},
["Sanación a la luz de las velas"] = {
432037,
432038,
},
["Leer libro"] = {
432040,
},
["Tiempos de la carrera: Prueba de Pillastre"] = {
432043,
},
["Tiempos de la carrera: Carrera de Cubredaga"] = {
432044,
},
["Tiempos de la carrera: Borboteo de Río Negro"] = {
432045,
},
["Tiempos de la carrera: Céfiro de Zul'Drak"] = {
432046,
},
["Tiempos de la carrera: Maratón de los Creadores"] = {
432047,
},
["Tiempos de la carrera: Cruce del Canto de Cristal"] = {
432048,
},
["Tiempos de la carrera: Vuelo dracónido en Cementerio de Dragones"] = {
432049,
},
["Tiempos de la carrera: Salida de la Ciudadela"] = {
432050,
},
["Tiempos de la carrera: Excursión de Sholazar"] = {
432051,
},
["Tiempos de la carrera: Excursión geotermal"] = {
432052,
},
["Faerin - Aura de aparición"] = {
432053,
},
["Tiempos de la carrera: Vía rápida de Gundrak"] = {
432054,
},
["Tiempos de la carrera: Ascenso de Gelidar"] = {
432055,
},
["[DNT] Void Zone - Creature Control - Aura - Rare Tracker"] = {
432057,
},
["Agostador de luz de vela"] = {
432059,
456263,
},
["Pegote contaminante"] = {
432073,
432074,
},
["[DNT] Whizbang Kill Credit"] = {
432081,
},
["Rociador"] = {
432090,
},
["[DNT] 10.2 - Weekly Seed Wrapper Quest Flagger"] = {
432102,
},
["Regado óptimo"] = {
432103,
},
["[DNT] - Seedbloom Grant Spell"] = {
432104,
},
["[DNT] Creature Storm Aura"] = {
432107,
},
["[DNT] Hold Picket Sign - Right Arm"] = {
432108,
},
["[DNT] Creature Storm Aura Kill"] = {
432110,
},
["[DNT] Hold Picket Sign - Left Arm"] = {
432111,
},
["[DNT] Creature Storm Fly"] = {
432112,
},
["Singularidad cósmica"] = {
432117,
439680,
439683,
447504,
},
["Colmillo enredador"] = {
432118,
444260,
},
["Fragmentación malvada"] = {
432120,
432220,
},
["Lanzamiento de cimientos"] = {
432121,
432122,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ancient of Lore"] = {
432123,
},
["Secreción tóxica"] = {
432124,
442621,
},
["Mordedura de tósigo"] = {
432125,
458311,
1265527,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baron Geddon"] = {
432126,
},
["Caparazón envenenado"] = {
432127,
449896,
},
["10.2.5 HSAnn - HS Spell  - Buff - Blessing of Kings"] = {
432128,
},
["Erupción de telarañas"] = {
432130,
432132,
432161,
433843,
433844,
433845,
},
["Baluarte a la luz de las velas"] = {
432131,
432133,
},
["Golpe rápido de telaraña"] = {
432136,
},
["Tajo frígido"] = {
432141,
},
["Dragonriding: AdvFlyFlapUp - Mounted (One-Shot) [DNT]"] = {
432157,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432158,
},
["Alarma"] = {
432159,
},
["Event if Ch3 Q05a/b Both Accepted [DNT]"] = {
432169,
},
["Vamos de paseo"] = {
432170,
},
["Despedida"] = {
432172,
},
["Dirigir tropas"] = {
432173,
},
["Mark Target (DNT)"] = {
432174,
432175,
},
["Carrying A Box [DNT]"] = {
432176,
},
["Lanzar hidromiel cinéreo"] = {
432179,
432182,
432183,
434573,
450393,
},
["Dragonriding: AdvFlyRollEnd >AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432184,
},
["Miel caliente"] = {
432186,
432194,
432196,
},
["Unwanted Heroes Personal Phase [DNT]"] = {
432188,
},
["Channel Void Bubble [DNT]"] = {
432192,
432200,
432201,
465601,
},
["Eructo ardiente"] = {
432198,
432203,
},
["Horticultura armónica"] = {
432204,
},
["[DNT] Pick Up Loot Animation"] = {
432221,
},
["[DNT] Standing Still With Cane"] = {
432224,
},
["Salva venenosa"] = {
432227,
433841,
449031,
458104,
458369,
1291480,
1291482,
1291483,
1305396,
1317258,
},
["[DNT] Killed a Lynchpin"] = {
432230,
},
["Liberar cuidadora de conmemoración"] = {
432244,
},
["Montando una carreta"] = {
432247,
432253,
},
["Senda de la prisión primigenia"] = {
432254,
},
["Senda del legado amargo"] = {
432257,
},
["Senda del Sueño abrasador"] = {
432258,
},
["[DNT] Pirate Recovery Aura"] = {
432267,
},
["[DNT] Wheelchair"] = {
432278,
432279,
},
["[DNT] Wheels"] = {
432280,
},
["[DNT] Cancel Wheelchair"] = {
432282,
},
["[DNT] Wheelchair Moving"] = {
432283,
},
["[DNT] Wheelchair Still"] = {
432284,
},
["High Speaker Guard Ping [DNT]"] = {
432285,
},
["[DNT] Standing + Talking With Cane"] = {
432287,
},
["Whizbang Area Trigger"] = {
432307,
},
["Whizbang Track Taplist and Kill Credit"] = {
432309,
},
["[DNT] Cane Standing"] = {
432311,
},
["Observación total"] = {
432313,
},
["Carrying Crate [DNT]"] = {
432316,
432319,
435275,
436812,
464262,
1216926,
1297047,
},
["Channel: Lava Orb (Above Head - Omni) [DNT]"] = {
432318,
},
["[DNT] Adventurer Class Double Jump Visuals HARDCODED"] = {
432320,
},
["[DNT] Cane Walking"] = {
432321,
},
["[DNT] Cane"] = {
432322,
},
["[DNT] Creature - Attack Cooldown"] = {
432327,
},
["Guardian Brinthe Ping [DNT]"] = {
432331,
},
["Cantahierro herida"] = {
432335,
432358,
},
["Almuerzo de obrero"] = {
432341,
},
["[DNT] Periodic Scaling Summons"] = {
432343,
432344,
432345,
432346,
1288017,
1288019,
1288022,
1288023,
1288025,
1288026,
},
["Arsenal: Espadas cielonatas Quel'Serrar"] = {
432347,
},
["Teleport Cosmetic [DNT]"] = {
432349,
},
["Skip to Last Scenario Step"] = {
432350,
},
["Ping de brasero"] = {
432354,
432390,
440891,
440932,
},
["Azeek on Shoulder [DNT]"] = {
432355,
},
["Teleport Cosmetic to Shoulder [DNT]"] = {
432357,
},
["Remanente enorme"] = {
432359,
432361,
432621,
432622,
443119,
443120,
443178,
},
["Brasero ardiente"] = {
432391,
432392,
432397,
432398,
},
["[DNT] Convince Actor 01A"] = {
432395,
},
["[DNT] Convince Actor 02A"] = {
432396,
},
["[DNT] Theater - Cancel Actors Dispute (RPS)"] = {
432399,
},
["[DNT] Convince Actor 02B"] = {
432400,
},
["[DNT] Convince Actor 02C"] = {
432401,
},
["Licores clásicos"] = {
432404,
},
["Concentración espiritual"] = {
432405,
},
["Mordedura atrapante"] = {
432406,
},
["10.2.5 HSAnn - HS Spell  - Attack - Arcane Shot"] = {
432408,
},
["[DNT] Convince Actor 02D"] = {
432409,
},
["[DNT] Convince Actor 01B"] = {
432410,
},
["[DNT] Convince Actor 01C"] = {
432411,
},
["[DNT] Convince Actor 01D"] = {
432412,
},
["Latigazo de telaraña"] = {
432414,
},
["Golpe traicionero"] = {
432416,
},
["[DNT] Life Beam"] = {
432418,
},
["Frasco sañoso"] = {
432429,
},
["Ataque cruel"] = {
432432,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2 - Rare Elite"] = {
432436,
},
["Terror incendiario"] = {
432437,
432438,
432441,
433360,
1249422,
1316407,
1316408,
1316409,
1316857,
},
["Semilla estigia"] = {
432448,
432454,
},
["Huevos nerubianos"] = {
432451,
459303,
},
["[DNT] Remove a Poster"] = {
432453,
},
["Alfombra voladora noble"] = {
432455,
},
["Aguas inquietantes"] = {
432458,
},
["Venganza demoledora"] = {
432460,
},
["10.2.5 HSAnn - HS Spell  - Buff - Preparation"] = {
432464,
},
["10.2.5 HSAnn - HS Spell  - Buff - Jive Insect"] = {
432469,
},
["Combinando mitades de llaves"] = {
432471,
},
["Salvaciones"] = {
432475,
},
["[DNT] Read Message"] = {
432476,
},
["[DNT] Create Message"] = {
432477,
},
["Reemplazo de Armamento sagrado"] = {
432478,
1289922,
1289943,
},
["Event to spawn mage [DNT]"] = {
432481,
436282,
},
["Mage Arrival [DNT]"] = {
432483,
},
["Serge"] = {
432486,
},
["[DNT] Ping Guardian Alleria"] = {
432489,
443000,
},
["Hacha abrasadora"] = {
432490,
432493,
432751,
432752,
432753,
432754,
432755,
432756,
1256549,
},
["Disfraz de pato"] = {
432494,
434348,
436280,
437723,
437726,
437729,
437731,
437735,
437736,
437738,
1292630,
},
["Frasco sañoso de furia manifestada"] = {
432497,
},
["10.2.5 HSAnn - Table - Stool - Aura"] = {
432498,
},
["Trigger RTC and apply Combat Phase [DNT]"] = {
432500,
},
["Naaru Cosmetic [DNT]"] = {
432501,
},
["Viaje al exterior"] = {
432503,
},
["Colocar planta"] = {
432504,
432505,
},
["Barrera umbría"] = {
432520,
432522,
1249714,
1251612,
},
["10.2 Dream - World Boss- Aurostor - Push Loot on WQ Complete [DNT] - UNUSED"] = {
432521,
},
["[DNT] Change Name"] = {
432524,
},
["[DNT] Actor Dispute Delay 01B"] = {
432533,
},
["[DNT] Actor Dispute Resolved 01"] = {
432534,
},
["[DNT] Actor Dispute Resolved 02"] = {
432535,
},
["[DNT] Actor Dispute Delay 02B"] = {
432536,
},
["Arrojar chatarra"] = {
432540,
},
["Abrojos explosivos"] = {
432541,
432542,
432544,
432758,
432759,
432761,
432762,
432763,
432764,
440628,
440629,
450015,
450024,
450026,
450027,
450028,
450029,
450030,
450032,
450033,
450035,
},
["[DNT] Despawn Channel Target"] = {
432543,
},
["Cultist Death [DNT]"] = {
432545,
},
["Fundirse en las sombras"] = {
432547,
432765,
432766,
432767,
},
["[DNT] Name/Title Override - Aspects"] = {
432548,
432552,
432554,
432556,
432557,
432560,
},
["Pavo real azur majestuoso"] = {
432558,
},
["Sílex y yesca"] = {
432561,
1272120,
},
["Pavo real solar brillante"] = {
432562,
},
["Furia manifestada"] = {
432563,
},
["Pavo real crepuscular estelar"] = {
432564,
},
["Granizo negro"] = {
432565,
432603,
432606,
},
["Barrera subacuática"] = {
432566,
432570,
},
["Sin tareas"] = {
432567,
432683,
},
["Viaje con Lukou"] = {
432568,
432642,
432643,
432829,
432830,
432831,
432835,
447265,
447457,
},
["Salva de caos"] = {
432569,
432592,
432596,
},
["[DNT] Return"] = {
432572,
},
["Ira apaciguada"] = {
432574,
},
["Sala de espera"] = {
432575,
},
["Guardian Ping [DNT]"] = {
432584,
432587,
432588,
1215187,
1215188,
1215189,
1215190,
1215191,
1215192,
},
["Montar olfatopo"] = {
432590,
432591,
},
["Carne de cañón"] = {
432593,
},
["Forma feérica"] = {
432594,
432768,
432769,
432770,
448906,
},
["Dig Visual: Urn (Sm)"] = {
432599,
},
["[DNT] Kill Credit - Golden Egg"] = {
432604,
},
["Zancacuernos escamarcilla"] = {
432610,
},
["Furia sin fin"] = {
432615,
452244,
},
["Aportar remanente enorme"] = {
432623,
432632,
},
["Resolución indiscutible"] = {
432626,
432629,
},
["Cielos juiciosos"] = {
432630,
},
["Fuera de combate"] = {
432631,
1247606,
},
["[DNT] Start RP"] = {
432634,
433370,
1223683,
1223684,
1224069,
1224071,
1254315,
1254316,
1271659,
1271664,
1271665,
1272156,
1279345,
1279346,
},
["[DNT] Lukou Visual"] = {
432635,
},
["[DNT] Lukou Transport Aura"] = {
432636,
},
["[DNT] Throw Rotten Apple"] = {
432649,
},
["[DNT] Weaver Rep Turn-In"] = {
432669,
434577,
434583,
434804,
434805,
434806,
434807,
},
["Invocar bocanavaja"] = {
432670,
},
["Cosmetic Transform [DNT]"] = {
432672,
437483,
438307,
438314,
},
["Robar botín"] = {
432673,
1265562,
},
["Invocar despojador"] = {
432676,
432677,
},
["Retirada subterránea"] = {
432678,
},
["Restos de botín"] = {
432684,
432780,
},
["Abrazar el Vacío"] = {
432781,
432799,
432903,
438848,
456468,
},
["Arte demoníaco: madre del caos"] = {
432794,
},
["Arte demoníaco: señor del foso"] = {
432795,
},
["Solidaridad"] = {
432802,
},
["Sarge Periodic"] = {
432803,
},
["Precaución"] = {
432804,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Training Spell - Start Convo"] = {
432809,
},
["Ataque táctico"] = {
432813,
439147,
439148,
439149,
},
["Ritual diabólico: madre del caos"] = {
432815,
},
["Ritual diabólico: señor del foso"] = {
432816,
},
["Test Alchemy Category"] = {
432817,
},
["Visual: Faerin Channeled shield"] = {
432819,
},
["Shark Ambush Tell"] = {
432820,
432823,
432853,
},
["Determinación compartida"] = {
432821,
},
["No temerás peligro alguno"] = {
432834,
1265541,
},
["Ídolo de última voluntad"] = {
432842,
458053,
459028,
459029,
459033,
459034,
459038,
459039,
},
["Nelle"] = {
432844,
},
["Vínculo sombrío"] = {
432847,
},
["Ping: Foreman's office found [DNT]"] = {
432849,
},
["Training Spell - Visible Aura"] = {
432850,
},
["Training Spell - Invisible Aura"] = {
432851,
},
["Training Spell - Dual Effects"] = {
432852,
},
["Fragmentos negros"] = {
432854,
432855,
432856,
},
["Lanzar flores"] = {
432857,
432859,
},
["[DNT] On Throw Flowers"] = {
432858,
},
["[DNT] Theater - Cancel Throw Flowers (RPS)"] = {
432860,
},
["Grant Kill Credit: Office object investigated [DNT]"] = {
432861,
},
["Deposición de armas"] = {
432866,
},
["Baluarte de los débiles"] = {
432868,
432870,
432874,
432905,
432953,
448352,
448354,
448370,
},
["10.2.5 HSAnn Send Mailer"] = {
432869,
},
["Canción profunda"] = {
432871,
},
["Orbe de sangre negra"] = {
432876,
443029,
443030,
443041,
},
["Preparar caldero para frascos algari"] = {
432877,
432878,
432879,
},
["Dig Visual: Jaw Bone (Med)"] = {
432880,
},
["Dig Visual: Tuskarr Figurine (Lg)"] = {
432881,
},
["Dig Visual: Tuskarr Box (Sm)"] = {
432882,
},
["Dig Visual: Tuskarr Dummy (Med)"] = {
432883,
},
["Ventana de construcción: Caldero para frascos algari"] = {
432884,
},
["Dig Visual: Statue Foot (Lg)"] = {
432885,
},
["[DNT] Ping Arathi Captive"] = {
432886,
},
["Dig Visual: Smith Hammer (Med)"] = {
432887,
},
["Fortunata"] = {
432888,
},
["Dig Visual: Djaradin Jar (Sm)"] = {
432889,
},
["Dig Visual: Djaradin Tablet (Lg)"] = {
432890,
},
["Algari Flask Cauldron Tracker (DNT)"] = {
432893,
432894,
},
["[DNT] Summon Guardians: Magni & Dagran"] = {
432900,
},
["Oscuridad viscosa"] = {
432909,
441216,
441222,
441289,
443150,
447146,
459961,
},
["Aura de dios antiguo"] = {
432918,
},
["Resonancia de canción profunda"] = {
432926,
432928,
},
["Carry Egg basket [DNT]"] = {
432927,
441480,
},
["Create Flask of Tempered Aggression (DNT)"] = {
432930,
432937,
432944,
},
["Create Flask of Tempered Swiftness (DNT)"] = {
432931,
432938,
432945,
},
["Create Flask of Tempered Versatility (DNT)"] = {
432932,
432939,
432946,
},
["Create Flask of Tempered Mastery (DNT)"] = {
432933,
432940,
432947,
},
["Create Flask of Alchemical Chaos (DNT)"] = {
432934,
432941,
432948,
},
["Create Flask of Rampant Toxicity (DNT)"] = {
432935,
432942,
432949,
},
["Create Flask of Saving Graces (DNT)"] = {
432936,
432943,
432950,
},
["Grimorio del observador antiguo"] = {
432954,
},
["Rescatar terráneo herido"] = {
432955,
},
["[DNT] Kevo ya Siti's Empowerment"] = {
432956,
432983,
},
["Drew's Test Reverse Cone"] = {
432958,
432961,
},
["Caldero para frascos algari"] = {
432962,
},
["Caldero para pociones algari"] = {
432963,
},
["Grito de alarma"] = {
432967,
},
["Embestida fásica"] = {
432969,
435403,
435410,
446819,
},
["Prayer Visual [DNT]"] = {
432970,
},
["Escupitajo asqueroso"] = {
432982,
439177,
},
["Gunked! [DNT]"] = {
432986,
},
["Destrero implacable"] = {
432990,
442221,
442264,
},
["Lazos de compañerismo"] = {
432992,
433710,
},
["Reliquia aerodinámica"] = {
432994,
439688,
439732,
440951,
459121,
459122,
459123,
459124,
459125,
459126,
459127,
459128,
459129,
459130,
459131,
459132,
},
["[DNT] Activate Keg Taps"] = {
432996,
},
["[DNT] Deactivate Keg Taps"] = {
432997,
},
["Saeta pestilente"] = {
432998,
},
["Golpe de extracción"] = {
433002,
},
["Golpe consecutivo"] = {
433003,
},
["[DNT]End Fight"] = {
433004,
433005,
467189,
467190,
},
["Bendición de la forja"] = {
433011,
434132,
434255,
},
["Teletransporte de Amirdrassil a Ventormenta"] = {
433012,
},
["Garantía bendita"] = {
433015,
433019,
},
["Succión de aliento"] = {
433016,
433027,
},
["Teletransporte de Amirdrassil a Hyjal"] = {
433017,
},
["Portal al Monte Hyjal"] = {
433018,
},
["Teletransporte a Costa Oscura"] = {
433020,
},
["Teletransporte de Amirdrassil a Costa Oscura"] = {
433021,
433022,
},
["Portal a Costa Oscura"] = {
433023,
},
["Teletransporte de Amirdrassil a Val'sharah"] = {
433024,
},
["Niebla densa"] = {
433026,
},
["[DNT] Safe Landing + Movement Slow"] = {
433032,
},
["[DNT] On Actor Dispute"] = {
433034,
},
["[DNT] Theater - Cancel Actor Dispute (RPS)"] = {
433035,
},
["[DNT] Void Zone Quest Step Complete"] = {
433036,
},
["Teletransporte de Costa Oscura a Bel'ameth"] = {
433037,
444643,
},
["Portal a Bel'ameth"] = {
433038,
433049,
433056,
433175,
433911,
444644,
444649,
444655,
444658,
444663,
1252942,
},
["[DNT] Large Site - Pick Stones - Rock Visual"] = {
433039,
},
["Paso escurridizo"] = {
433040,
444915,
444920,
},
["Ilusión pálida"] = {
433041,
444928,
},
["Teletransporte de Hyjal a Bel'ameth"] = {
433050,
444646,
},
["Final necrótico"] = {
433054,
433057,
445252,
445255,
},
["Teletransporte de Val'sharah a Bel'ameth"] = {
433055,
444654,
},
["Mochila repleta de rocas"] = {
433061,
},
["Cancel Rock Backpack [DNT]"] = {
433062,
},
["Error de mezcla"] = {
433063,
},
["Carry Ribbon [DNT]"] = {
433069,
},
["Fishing (Blue Fishing Pole + Azsuna Bobber) [DNT]"] = {
433070,
},
["Victoria de Hearthstone"] = {
433071,
},
["Algo anda mal"] = {
433072,
433648,
},
["Fishing (Blue Fishing Pole + Suramar Bobber) [DNT]"] = {
433073,
},
["Derrota de Hearthstone"] = {
433074,
},
["Fishing (Bamboo Fishing Pole + Valsharah Bobber) [DNT]"] = {
433075,
},
["Grimorio del tirano vil"] = {
433076,
},
["Grimorio del tirano irasanguina"] = {
433077,
},
["Grimorio del tirano brutovil"] = {
433081,
},
["Grimorio del tirano infracamino"] = {
433083,
},
["Patito adorable"] = {
433085,
},
["Valor formulado"] = {
433087,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ragnaros"] = {
433092,
},
["[DNT] Highlight Aura"] = {
433093,
1268725,
},
["Abejatriz"] = {
433098,
},
["10.2.5 HSAnn - HS Minion  - Transform - Abomination"] = {
433101,
},
["10.2.5 HSAnn - HS Minion  - Deathrattle - Abomination"] = {
433103,
},
["Guía divina"] = {
433106,
433807,
433808,
460822,
1228455,
1310389,
},
["[DNT] Character Fix"] = {
433108,
},
["Bendición de Jani"] = {
433109,
},
["Punto de reaparición"] = {
433110,
1248809,
},
["Canalizar ojo"] = {
433111,
433487,
433489,
433491,
433494,
433497,
},
["Clic en ojo"] = {
433112,
433488,
433490,
433492,
433495,
433498,
},
["Portador de la Llama"] = {
433114,
466730,
466731,
466733,
467320,
467324,
467325,
1237817,
},
["[DNT] Ping Arathi Area Trigger Holder"] = {
433118,
1224482,
1263290,
},
["[DNT] Teleport: Skip Scenario"] = {
433119,
},
["Rope Visual [DNT]"] = {
433121,
457576,
463436,
463553,
1253490,
},
["Absorción de vida"] = {
433123,
},
["Minor Finds - Artifact Loot Controller [DNT]"] = {
433125,
},
["10.2.5 HSAnn - HS Minion  - Transform - Scarlet Crusader"] = {
433127,
},
["Copiar armas"] = {
433128,
1264619,
},
["Ping: Interrupt [DNT]"] = {
433129,
},
["Grant Kill Credit: conversation heard [DNT]"] = {
433130,
},
["[DNT] Interjection Override Aura"] = {
433131,
},
["Déjalos terminar"] = {
433132,
},
["Interceder"] = {
433133,
},
["10.2.5 HSAnn - HS Minion  - Divine Shield"] = {
433134,
},
["[DNT] Finish Investigating pt. 2"] = {
433136,
},
["[DNT] Finish Investigating pt. 1"] = {
433137,
},
["10.2.5 HSAnn - HS Minion  - Transform - Alleycat"] = {
433138,
},
["Ping: outbreak started [DNT]"] = {
433139,
},
["Grant Kill Credit: magni dagran retreated [DNT]"] = {
433140,
},
["[DNT] Delayed kill credit: magni & dagran retreat"] = {
433141,
},
["[DNT] MDD post-scene teleport"] = {
433142,
},
["[DNT] Attach investigation area trigger"] = {
433143,
},
["[DNT] Guardian Ping + Root w/anim + Remove leash"] = {
433145,
},
["[DNT] Fog Aura"] = {
433148,
},
["[DNT] Magni's Mystery Blast"] = {
433149,
},
["10.2.5 HSAnn - HS Minion  - Transform - Tabby Cat"] = {
433150,
},
["Jugar carta no coleccionable"] = {
433151,
},
["Grant Kill Credit: Clue Slate 01 [DNT]"] = {
433153,
},
["Grant Kill Credit: Clue Slate 02 [DNT]"] = {
433154,
},
["Grant Kill Credit: Clue Slate 03 [DNT]"] = {
433155,
},
["Grant Kill Credit: Clue Slate 04 [DNT]"] = {
433156,
},
["Grant Kill Credit: Clue Slate 05 [DNT]"] = {
433157,
},
["Grant Kill Credit: Clue Slate 06 [DNT]"] = {
433158,
},
["Grant Kill Credit: Clue Slate 07 [DNT]"] = {
433159,
},
["Grant Kill Credit: Clue Slate 08 [DNT]"] = {
433160,
},
["Grant Kill Credit: Foreman scroll Found (any) [DNT]"] = {
433161,
},
["[DNT] Taelloch Cave COMBAT PHASE aura"] = {
433162,
},
["Ping: Blockage inspected [DNT]"] = {
433163,
},
["[DNT] blockage destroyed"] = {
433164,
},
["Grant Kill Credit: Memory viewed [DNT]"] = {
433165,
},
["[DNT] Timeline Scene: The Foreman's Memory"] = {
433166,
},
["Grant Kill Credit: gem examined [DNT]"] = {
433167,
},
["Ping: Q8 accepted [DNT]"] = {
433168,
},
["Pescado podrido"] = {
433170,
433650,
},
["Teletransporte de Amirdrassil a Plumaluna"] = {
433171,
},
["Portal al Bastión Plumaluna"] = {
433173,
},
["Teletransporte de Plumaluna a Bel'ameth"] = {
433174,
444662,
},
["Lanzallamas sagrado"] = {
433176,
},
["Mena despojada"] = {
433179,
},
["Inspeccionar explorador"] = {
433181,
},
["Excedente de poción"] = {
433187,
},
["Excedente de frasco"] = {
433188,
},
["10.2.5 HSAnn - HS Minion  - Transform - Cairne Bloodhoof"] = {
433192,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baine Bloodhoof"] = {
433193,
},
["Carta de Hearthstone: Cruzada escarlata"] = {
433197,
},
["Marea oscura"] = {
433198,
433691,
442657,
448225,
455120,
455125,
455127,
455128,
455175,
455275,
466926,
466937,
467328,
467335,
1225399,
1230931,
1253569,
1258788,
1269636,
1279519,
1286883,
},
["Haz peligroso"] = {
433200,
442528,
462892,
462898,
462922,
},
["[DNT] Quest - Kill Credit - Picked Up - Item"] = {
433201,
},
["Carta de Hearthstone: Palabra de las sombras: Ruina"] = {
433202,
},
["[DNT] Quest - Kill Credit - Picked Up - Spell"] = {
433203,
},
["[DNT] Theater - Builder (RPS)"] = {
433218,
},
["[DNT] Theater - Cancel Builder (RPS)"] = {
433222,
},
["Aura visible"] = {
433223,
},
["Aura invisible"] = {
433229,
},
["Excedente de ampolla"] = {
433230,
},
["Conversation/Kill Credit"] = {
433231,
},
["Machaque de estalactita"] = {
433236,
433238,
433260,
},
["[DNT] Darkness wave"] = {
433241,
433276,
},
["Rubble Credit [DNT]"] = {
433242,
},
["Invocar a Garranocturna"] = {
433243,
433247,
},
["Explosión de vagoneta"] = {
433245,
},
["[DNT] Scenario Aura"] = {
433250,
},
["Explosion Timer [DNT]"] = {
433258,
433259,
},
["Voluntad de la Máquina"] = {
433261,
},
["[DNT] Combat Phase - Aura"] = {
433262,
},
["Kuldas Channel [DNT]"] = {
433266,
},
["[DNT] Rocket Item"] = {
433268,
},
["[DNT] Rocket Item - Jump Charge"] = {
433269,
},
["[DNT] Rocket Item - Jump Charge - Land - Eject Passengers"] = {
433272,
},
["[DNT] Darkness wave visual"] = {
433277,
},
["Tortuga de batalla azul salvaje"] = {
433281,
},
["Lanzamiento de mena"] = {
433285,
453857,
},
["Golpe de comida"] = {
433286,
},
["Spider Kill Credit [DNT]"] = {
433289,
},
["Nebb and Snubjaw Conversation [DNT]"] = {
433291,
},
["Preparar caldero para pociones algari"] = {
433292,
433293,
433294,
},
["Ventana de construcción: Caldero para pociones algari"] = {
433295,
},
["Algari Potion Cauldron Tracker (DNT)"] = {
433296,
433297,
},
["Carta de Hearthstone: Yeti de Viento gélido"] = {
433298,
},
["Carta de Hearthstone: Gato callejero"] = {
433299,
},
["Carta de Hearthstone: Cuidadora de arboleda"] = {
433300,
},
["Plaga parasitaria"] = {
433301,
},
["Carta de Hearthstone: Abominación"] = {
433302,
},
["Carta de Hearthstone: Gólem arcano"] = {
433303,
},
["Carta de Hearthstone: Anciano del conocimiento"] = {
433304,
},
["Carta de Hearthstone: Hogger"] = {
433305,
},
["Carta de Hearthstone: Barón Geddon"] = {
433306,
},
["Carta de Hearthstone: Bendición de reyes"] = {
433307,
},
["Holding an Egg [DNT]"] = {
433308,
},
["Carta de Hearthstone: Misiles arcanos"] = {
433309,
},
["Carta de Hearthstone: Deflagración arcana"] = {
433310,
},
["Carta de Hearthstone: Disparo arcano"] = {
433311,
},
["Carta de Hearthstone: Piroexplosión"] = {
433312,
},
["Carta de Hearthstone: Ventisca"] = {
433313,
},
["Carta de Hearthstone: Rectitud"] = {
433314,
},
["Carta de Hearthstone: Preparación"] = {
433315,
},
["Carta de Hearthstone: Demosaurio cargado"] = {
433316,
},
["Carta de Hearthstone: Baila, insecto"] = {
433317,
},
["Not Visible Aura [DNT]"] = {
433318,
},
["Kill Credit and Conversation [DNT]"] = {
433319,
},
["Create Algari Mana Potion (DNT)"] = {
433322,
433332,
433342,
},
["Create Cavedweller's Delight (DNT)"] = {
433323,
433333,
433343,
},
["Create Slumbering Soul Serum (DNT)"] = {
433324,
433334,
433344,
},
["Create Draught of Silent Footfalls (DNT)"] = {
433325,
433335,
433345,
},
["Create Draught of Shocking Revelations (DNT)"] = {
433326,
433336,
433346,
},
["Create Grotesque Vial (DNT)"] = {
433327,
433337,
433347,
},
["Create Potion of Unwavering Focus (DNT)"] = {
433328,
433338,
433348,
},
["Create Frontline Potion (DNT)"] = {
433329,
433339,
433349,
},
["Create Tempered Potion (DNT)"] = {
433330,
433340,
433350,
},
["Create Potion of the Reborn Cheetah (DNT)"] = {
433331,
433341,
433351,
},
["Conjunto: Colección lavanda de juerguista primaveral"] = {
433352,
},
["[DNT] Item - Rocket - Land"] = {
433353,
},
["Volver a la entrada del calabozo"] = {
433367,
},
["[DNT] Item - Rocket - Mount"] = {
433372,
},
["[DNT] Item - Rocket - Boost"] = {
433379,
},
["[DNT] Item - Rocket - Boost - Start"] = {
433381,
},
["Muro de plagapúas"] = {
433382,
433383,
433384,
433385,
},
["[DNT] Item - Rocket - Boost - Gravity"] = {
433386,
},
["[DNT] Bind"] = {
433388,
443315,
443316,
},
["Extraer gema"] = {
433397,
436521,
1223467,
},
["[DNT] Tutorial Complete"] = {
433399,
},
["Arremetida arácnida"] = {
433403,
433405,
433406,
450194,
450197,
450198,
},
["[DNT] Tracking"] = {
433404,
1245832,
1245944,
},
["Mina de telarañas"] = {
433409,
433419,
},
["Kill Credit - Large [DNT]"] = {
433415,
},
["Override Bar [DNT]"] = {
433416,
460465,
472569,
},
["Desmontar corventoso"] = {
433420,
434516,
},
["Nerubian Silk Baloon Mine - Long"] = {
433423,
},
["Invocar a Grifadin"] = {
433424,
},
["Desvanecer telaraña - 2.5"] = {
433429,
433437,
},
["Telaraña - 2.5"] = {
433430,
},
["Engendrar marcador de cadáveres"] = {
433431,
},
["Telaraña - 5"] = {
433435,
453926,
},
["[DNT] Alleria holding blade"] = {
433439,
},
["Telaraña - 10"] = {
433440,
453944,
},
["Desvanecer telaraña - 10"] = {
433441,
},
["Lanzamiento de telaraña"] = {
433448,
433449,
433450,
433513,
458982,
459000,
459004,
459006,
459012,
},
["Grimorio del observador devastado"] = {
433451,
},
["Grimorio del observador fanático"] = {
433452,
},
["Nerubiano"] = {
433453,
433454,
434110,
439808,
441551,
446312,
446315,
449503,
449699,
451030,
452752,
452753,
452763,
453240,
453501,
455388,
455390,
456681,
456683,
464869,
1295497,
},
["Grimorio del observador atiborrado de maná"] = {
433456,
},
["Grimorio del observador temible"] = {
433467,
},
["Grimorio del observador plagado"] = {
433468,
},
["Grimorio del observador susurrante"] = {
433469,
},
["[DNT] Revive Teammate - Override"] = {
433470,
},
["[DNT] Revive"] = {
433471,
},
["Hojas fásicas"] = {
433475,
433517,
433518,
433519,
433869,
433877,
433880,
433897,
434155,
434860,
435143,
442984,
454721,
460161,
464224,
464225,
464227,
464231,
464232,
464233,
1235246,
1235576,
},
["Decor Item Test"] = {
433476,
},
["Teleport to Coreway [DNT]"] = {
433477,
},
["End Scene [DNT]"] = {
433478,
},
["[DNT] Web Wall - Aura"] = {
433493,
},
["Montar volador de fugas"] = {
433496,
442291,
},
["Antorcha recogida"] = {
433500,
436338,
440810,
},
["Mordedura de colmillos"] = {
433509,
},
["Resucitando tripulante"] = {
433515,
434438,
436758,
},
["[DNT]Give Player Conch Whistle"] = {
433516,
},
["Frost Cosmetic [DNT]"] = {
433525,
},
["Grimorio de la mirada oscura xorothiana"] = {
433532,
},
["Grimorio de la mirada oscura eredathiana"] = {
433533,
},
["Grimorio de la mirada oscura abisal"] = {
433534,
},
["Grimorio de la mirada oscura fundefallas"] = {
433535,
},
["Kneel Working with Nail [DNT]"] = {
433538,
},
["Brushing [DNT]"] = {
433540,
471611,
1301524,
},
["Carta de Hearthstone: Cairne Pezuña de Sangre"] = {
433543,
},
["Alijo de vigor"] = {
433547,
},
["Rito de santificación"] = {
433550,
433568,
},
["10.2.5 HSAnn - HS Minion  - Transform - Arcane Golem"] = {
433553,
},
["Arrastrando huevo de oro"] = {
433555,
433556,
443308,
443463,
},
["10.2.5 HSAnn - HS Minion  - Transform - Hogger"] = {
433557,
},
["Golden Egg Visual"] = {
433561,
},
["Scrit Follower Summon [DNT]"] = {
433562,
},
["Movimiento del huevo de oro"] = {
433563,
443467,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Grover Tender"] = {
433564,
},
["Nebb Follower Maintain Aura [DNT]"] = {
433566,
},
["Entrada de máquina de topo"] = {
433567,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Arcane Golem"] = {
433570,
},
["Rito de adjuración"] = {
433583,
433584,
433682,
},
["¡Salpicado!"] = {
433600,
433651,
},
["10.2.5 HSAnn - HS Table - Table Turn Aura"] = {
433601,
},
["Flame Visual"] = {
433602,
},
["Hilo de golpe crítico"] = {
433609,
443197,
443207,
443216,
452599,
452607,
452615,
463469,
},
["Hilo de celeridad"] = {
433610,
443195,
443205,
443214,
452593,
452601,
452609,
452617,
},
["Hilo de robo de vida"] = {
433611,
443194,
443204,
443213,
452594,
452602,
452610,
452618,
},
["Hilo de maestría"] = {
433612,
443193,
443202,
443212,
452595,
452603,
452611,
452619,
},
["Hilo de velocidad"] = {
433613,
443200,
443210,
443220,
452623,
452624,
452625,
452626,
},
["Hilo de aguante"] = {
433614,
443199,
443209,
443218,
452597,
452605,
452613,
452621,
},
["Hilo de versatilidad"] = {
433615,
443198,
443208,
443217,
452598,
452606,
452614,
452622,
},
["Por quién doblan las campanas"] = {
433618,
},
["Llamar máquina topo"] = {
433642,
433643,
435558,
1217905,
1217906,
},
["Conjunto: Vestimentas lavanda de juerguista primaveral"] = {
433644,
},
["Alternate End [DNT]"] = {
433645,
},
["10.2.5 HSAnn - HS Minion  - Transform - Gnoll - Hogger End of Your Turn"] = {
433652,
},
["Tesoro despojado"] = {
433659,
436108,
436238,
436250,
},
["10.2.5 HSAnn - HS Minion - Buff - Taunt"] = {
433663,
},
["[DNT] Ozumat"] = {
433664,
},
["10.2.5 HSAnn - HS Minion  - End of Your Turn - Baron Geddon"] = {
433675,
},
["Tótem de agua de Roska"] = {
433676,
},
["Llevando roca"] = {
433678,
433702,
433703,
433704,
433705,
433706,
},
["[DNT] Clues Kill Credit"] = {
433680,
},
["[DNT] Player - Game Starting Aura"] = {
433686,
},
["Cancel Totem Marker Aura [DNT]"] = {
433687,
},
["Shadow Orb Visual"] = {
433690,
},
["Abandonar la vagoneta"] = {
433694,
},
["Despawn Totem Ping [DNT]"] = {
433695,
},
["Minor Find - Totem Area Trigger - Need Excavation Aura [DNT]"] = {
433696,
},
["[DNT] Pages Acquired"] = {
433697,
433698,
},
["10.2.5 HSAnn - HS Spell  - Ragnaros - EndYourTurn"] = {
433701,
},
["Channel: Show-Off (Shadow) [DNT]"] = {
433709,
},
["Desgarratierra"] = {
433712,
433714,
433715,
},
["Uno con la oscuridad"] = {
433716,
},
["Égida de Forjaz"] = {
433720,
434904,
463154,
},
["Agua de manantial primigenia"] = {
433726,
},
["Cortar telaraña"] = {
433727,
433756,
433836,
},
["Canalización de cristal"] = {
433729,
},
["Agua de manantial purificada"] = {
433734,
434218,
},
["[DNT] Eadweard Area"] = {
433735,
},
["Lanzador de gravedad gnómico"] = {
433743,
433744,
433783,
433784,
433787,
433789,
433793,
433851,
},
["Enjambre implacable"] = {
433746,
433747,
433781,
450969,
450981,
1242046,
},
["Crecimiento protector"] = {
433748,
},
["[DNT]Pen Plant Kill Credit"] = {
433750,
},
["Holy Visual [DNT]"] = {
433754,
},
["10.2.5 HSAnn - HS Spell - Arcane Explosion"] = {
433760,
},
["Despertar de la ambición de traidor"] = {
433763,
},
["Gryphon Ride [DNT]"] = {
433764,
433767,
439842,
1312039,
1312041,
},
["Ojo del enjambre"] = {
433765,
433766,
433779,
434408,
435151,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Ancient of Lore"] = {
433775,
},
["[DNT] 10FX Void Beam, Cosmic -> STATE_OMNI"] = {
433782,
},
["Corte atrapante"] = {
433785,
},
["Immune to Prey [DNT]"] = {
433788,
},
["Cartera de emblemas del despertar de draco"] = {
433790,
},
["Reese"] = {
433791,
},
["Energía errática"] = {
433795,
433796,
433798,
1246224,
},
["Faltriquera de emblemas del despertar de vástago"] = {
433800,
},
["Hap'he"] = {
433802,
},
["[DNT] Play Anduin Struggle RTC"] = {
433812,
},
["¡Derrota!"] = {
433816,
},
["TEMP [DNT]"] = {
433818,
1217174,
},
["Conjunto: Conjunto de la general forestal oscura"] = {
433822,
},
["Piel de la tierra"] = {
433823,
},
["Escarcha del manantial"] = {
433826,
433829,
},
["Huge Shadow Portal Visual"] = {
433833,
},
["Kill Credit and Dummy Ping [DNT]"] = {
433837,
455517,
1225374,
},
["Phase: Kobyss Stealthed"] = {
433838,
},
["Ojos de los centinelas"] = {
433839,
},
["Inspeccionar cuerpo"] = {
433842,
},
["Ritos de llamas"] = {
433846,
},
["Ritos de relámpagos"] = {
433847,
},
["Ritos de metal"] = {
433848,
},
["Prueba de ángulo"] = {
433849,
},
["Sleep Zzz [DNT]"] = {
433852,
},
["Telarañas"] = {
433853,
1266741,
},
["10.2.5 HSAnn - HS Spell  - Attack - Forbidden Words"] = {
433854,
},
["Lightning Strike - Impact [DNT]"] = {
433860,
},
["Currency Drop [DNT]"] = {
433870,
},
["Currency Award [DNT]"] = {
433872,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["Habilidad de compañero"] = {
433878,
},
["¡Acelerar!"] = {
433881,
},
["10.2.5 HSAnn - HS Spell  - Attack - Shadow Word: Ruin"] = {
433886,
},
["Descarga infernal"] = {
433891,
434506,
},
["Golpe vampírico"] = {
433895,
433899,
433901,
434422,
434674,
445669,
},
["Vituperación"] = {
433896,
439632,
},
["10.2.5 HSAnn - HS Spell  - Attack - Pyroblast"] = {
433902,
},
["Levantando gato"] = {
433904,
440657,
440659,
440660,
},
["Voluntad del profeta"] = {
433905,
},
["[DNT] Summon Cat"] = {
433906,
},
["Teletransporte de Ventormenta a Bel'ameth"] = {
433910,
444656,
},
["Teletransporte: La Senda del Sueño"] = {
433913,
},
["Teletransporte: Amirdrassil"] = {
433914,
},
["[DNT] Get Thread"] = {
433916,
439862,
},
["[DNT] Kuldas Machine Speaker Ritual - Cosmetic Channel"] = {
433923,
},
["Warlock Visual [DNT]"] = {
433926,
},
["Breakable WAHammer - Kneeling - 01"] = {
433927,
},
["Moonwell Prayer [DNT]"] = {
433929,
},
["Tromba inestable"] = {
433930,
434021,
434022,
434070,
434071,
434072,
},
["Nature Beam [DNT]"] = {
433933,
},
["Recién convertido"] = {
433934,
433981,
434493,
},
["Reading [DNT]"] = {
433937,
},
["[DNT] Play Restore the Flame RTC"] = {
433941,
},
["Un cáliz de dragón diminuto"] = {
433944,
},
["Mejora de tuercas"] = {
433946,
},
["[DNT] Awakening The Machine Start/Teleport"] = {
433947,
},
["Registro"] = {
433948,
},
["[DNT] Helm Credit - Elemental"] = {
433950,
},
["Aplicando cataplasma"] = {
433951,
434045,
},
["Mage Visual [DNT]"] = {
433952,
433959,
},
["[DNT] Summon - Random Chance"] = {
433953,
433960,
455506,
},
["¡Desentierro!"] = {
433964,
},
["Bomba arathi"] = {
433966,
434670,
434671,
434675,
434676,
434677,
448462,
448465,
448630,
448835,
451077,
451089,
451090,
451093,
},
["[DNT] Alt Skip"] = {
433967,
},
["Veneno de reptador"] = {
433968,
434080,
438941,
},
["[DNT] Broadcast Text"] = {
433971,
},
["Sombrero de expedicionario diminuto"] = {
433972,
},
["Unas orejeras diminutas"] = {
433975,
},
["[DNT] Teleport: Vale of Eternal Blossoms"] = {
433979,
441157,
},
["Dragging Webbed Victim [DNT]"] = {
433999,
434002,
},
["10.2.5 HSAnn - HS Spell  - Buff - Righteousness"] = {
434016,
},
["Forma de vuelo de huargen"] = {
434017,
},
["Prospección algari"] = {
434018,
},
["Pulverización algari"] = {
434020,
},
["RAF No AI Re-evaluate"] = {
434023,
},
["[DNT] Mechano-Hog Timer"] = {
434026,
},
["Misiones de mundo y modo aventura"] = {
434027,
1234841,
},
["[DNT] Player Tracker - Has Not Killed"] = {
434032,
},
["Suelo ensangrentado"] = {
434033,
434034,
},
["[DNT] Hold Dream Orb"] = {
434035,
},
["[DNT] Hold Nature Orb"] = {
434036,
},
["Valentía"] = {
434037,
},
["Widget Icons - Water [DNT]"] = {
434039,
},
["Widget Icons - Earth [DNT]"] = {
434040,
},
["Widget Icons - Air [DNT]"] = {
434041,
},
["Habilidad de abismos"] = {
434042,
434043,
434240,
},
["Targeting Trigger"] = {
434046,
434848,
436131,
436135,
436137,
442369,
462793,
},
["[DNT] Summon - Drakonid"] = {
434047,
},
["Trampa de llamas"] = {
434048,
},
["Tromba de fuego oscuro"] = {
434049,
434053,
434109,
434116,
},
["[DNT] Summon - Djaradin"] = {
434052,
},
["Summon Spiders from Grub Eggs [DNT]"] = {
434054,
},
["[DNT] Summon - Tuskarr A"] = {
434055,
},
["[DNT] Summon - Tuskarr B"] = {
434056,
},
["[DNT] Summon - Centaur"] = {
434057,
},
["[DNT] Summon - Scarabs"] = {
434058,
},
["[DNT] Summon - Gnolls"] = {
434059,
},
["10.2.5 HSAnn - HS Table - Stool - Your Turn"] = {
434066,
435764,
},
["10.2.5 HSAnn - HS Table - Stool - NOT Your Turn"] = {
434067,
},
["Invocar vehículo de cañón"] = {
434068,
},
["Large Site - Pull Weeds 1 - Talking Head"] = {
434074,
},
["Large Site - Pull Weeds 2 - Talking Head"] = {
434076,
},
["Rebote oscuro"] = {
434077,
434078,
},
["[DNT] Awakening The Machine End/Teleport"] = {
434082,
},
["10.2.5 HSAnn - HS Minion - Buff - Hand of Protection"] = {
434086,
},
["Carta de Hearthstone: Mano de protección"] = {
434088,
},
["Hebras de hilera"] = {
434089,
434090,
434091,
434093,
434113,
439779,
439781,
439782,
439783,
439784,
439801,
442037,
442038,
451124,
456170,
459649,
465674,
},
["Tiempo embotellado"] = {
434097,
434099,
434104,
434117,
434134,
},
["Conversation Aura - Sitting: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
434103,
},
["Sostener parasol"] = {
434106,
},
["Domar alfazaque"] = {
434115,
},
["Alfazaque domado"] = {
434118,
},
["Hebras rotas de hilera"] = {
434119,
439778,
},
["[DNT]Cancel Beetle Lasso"] = {
434121,
},
["[DNT]Wrangle Beetle Kill Credit"] = {
434124,
},
["Fortaleza sangrienta"] = {
434136,
},
["Florecimiento del sueño"] = {
434141,
},
["Earthen Healing Pool VFX [DNT]"] = {
434142,
},
["Imposición de pena"] = {
434143,
434144,
460049,
},
["Bocadillos para loro"] = {
434146,
434148,
434149,
434219,
434221,
434224,
},
["[DNT]Beetle Phase Kill Credit"] = {
434147,
435179,
},
["[DNT] Void Zone - Parrot Snacks - Spawn Setup"] = {
434150,
},
["Don de los San'layn"] = {
434152,
434153,
},
["Órdenes de trabajo"] = {
434156,
434158,
434161,
},
["Fuerza visceral"] = {
434157,
434159,
461130,
1234532,
1237848,
},
["[DNT] Research Site 02 - Complete Cover"] = {
434169,
},
["[DNT] Research Site 02 - Tracking"] = {
434170,
434171,
434172,
},
["Antiguo dulce dracónido"] = {
434173,
},
["[DNT] Research Site 01 - Tracking"] = {
434175,
434176,
434177,
},
["[DNT] Research Site 01 - Complete Cover"] = {
434178,
},
["[DNT] Research Site 03 - Tracking"] = {
434179,
434180,
434181,
},
["[DNT] Research Site 03 - Complete Cover"] = {
434182,
},
["[DNT] Research Site 04 - Tracking"] = {
434183,
434184,
434185,
},
["[DNT] Research Site 04 - Complete Cover"] = {
434186,
},
["[DNT] Research Site 05 - Tracking"] = {
434187,
434188,
434189,
},
["[DNT] Research Site 05 - Complete Cover"] = {
434190,
},
["[DNT] Research Site 06 - Tracking"] = {
434191,
434192,
434193,
},
["[DNT] Research Site 06 - Complete Cover"] = {
434194,
},
["Channel: Read Floating Book [DNT]"] = {
434195,
},
["[DNT] Weekly Wrapper - Complete Cover"] = {
434197,
434198,
434199,
434200,
434201,
434202,
434203,
434750,
434928,
434929,
434930,
434931,
434932,
434933,
434934,
434936,
434937,
434938,
434939,
434940,
434944,
434945,
},
["[DNT] Dummy Aura - VFX"] = {
434204,
434205,
434206,
434207,
},
["Vacío ambiental"] = {
434213,
},
["[DNT] Dome"] = {
434214,
1232898,
},
["[DNT] Player Tracker"] = {
434216,
434217,
},
["Poder del sueño"] = {
434220,
},
["Aplicar feromonas"] = {
434225,
434232,
441850,
441852,
441853,
441857,
441955,
444978,
444980,
445199,
},
["Muñeco de nieve extraño"] = {
434228,
434243,
434247,
},
["Bestia de sangre"] = {
434237,
439226,
460605,
},
["[DNT] Build the Set - Rock01"] = {
434241,
},
["La sangre es vida"] = {
434246,
434260,
434273,
},
["Control del sueño"] = {
434249,
},
["Acometida oscura de Alleria"] = {
434253,
},
["[DNT] Build the Set - Rock02"] = {
434256,
},
["[DNT] Build the Set - Haystack"] = {
434258,
},
["[DNT] Build the Set - Tree"] = {
434259,
},
["Pacto de los San'layn"] = {
434261,
},
["[DNT]Complete Beetle Ranch Tracking Quests"] = {
434262,
},
["Esencia sanguina"] = {
434263,
},
["Erupción de hidromiel cinéreo"] = {
434264,
},
["Rope Beam [DNT]"] = {
434265,
},
["Cambiar enfoque"] = {
434266,
},
["Salpicadura de ánade"] = {
434268,
434269,
},
["Ataque de lanza de Faerin"] = {
434277,
},
["10.2.5 HSAnn - HS Table - Stool - Sit at Stool"] = {
434278,
},
["Sujetar mecha"] = {
434279,
450651,
450652,
450653,
},
["Eco del Renilash"] = {
434281,
434299,
},
["Convertirse en sombra"] = {
434283,
},
["[DNT]Ping Beetle Aura"] = {
434286,
},
["Leyendo catálogo"] = {
434292,
},
["Golpe de balista"] = {
434294,
434296,
434364,
434365,
434366,
445458,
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
["Arañuelo territorial"] = {
434311,
440396,
1277788,
},
["Memoria"] = {
434318,
442980,
443034,
443060,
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
["Cristal de Infrabundancia"] = {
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
["Barril de hidromiel cinéreo"] = {
434378,
435458,
437172,
},
["Sobrescribiendo emanasombras"] = {
434380,
},
["[DNT] Holographic Emitter Projection"] = {
434389,
},
["Ácido movedizo"] = {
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
["Banda del despertar"] = {
434417,
},
["[DNT] Grave Res Monitor"] = {
434419,
},
["Cosechar revolucionado"] = {
434421,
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
["Jefe de mundo - Strunraan"] = {
434451,
},
["Jefe de mundo - Basrikron"] = {
434452,
},
["Colocar cenizamiel pegajosa"] = {
434453,
},
["Jefe de mundo - Bazual"] = {
434455,
},
["Jefe de mundo - Liskanoth"] = {
434456,
},
["Jefe de mundo - Ancianos zaqali"] = {
434457,
},
["Jefe de mundo - Aurostor"] = {
434458,
},
["Armaduronte infinito"] = {
434462,
},
["Rescue Arathi Villager [DNT]"] = {
434463,
},
["Colocar hidromiel cinéreo hirviendo"] = {
434464,
},
["Colocar polen explosivo"] = {
434467,
},
["Garfaonírico sañoso"] = {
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
["Relative Scenes"] = {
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
["Marca lunar"] = {
434496,
434497,
434499,
434501,
},
["[DNT] Serving Cinderbrew"] = {
434502,
},
["Tragar hidromiel cinéreo"] = {
434505,
},
["Lleno de hidromiel cinéreo"] = {
434507,
},
["[DNT] Ladder Interact Kill Credit"] = {
434509,
},
["11.0 Z2 - Max Level - CH3 - Waterworks - Water Tornado"] = {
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
["Detener preparativos"] = {
434517,
},
["¡Acorazado!"] = {
434522,
},
["Eliminar defensas"] = {
434525,
},
["WAShovelLoop Channel w/ Shovel"] = {
434529,
1251327,
},
["Ámbar sólido"] = {
434536,
},
["Ámbar letal"] = {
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
["Esmeralda letal"] = {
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
["Ónice letal"] = {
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
["Rubí letal"] = {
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
["Zafiro letal"] = {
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
["Empujar carro vacío"] = {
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
["Pluma de corventoso"] = {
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
["Baño mineral"] = {
434646,
434647,
434648,
},
["Romper."] = {
434651,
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
["Atrapacosas"] = {
434664,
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
["Valor de explorador"] = {
434687,
},
["Soltar bebidas"] = {
434692,
434694,
470006,
470007,
},
["Favor de los corventosos"] = {
434696,
434708,
434843,
461849,
461868,
465354,
},
["Aplastamiento brutal"] = {
434697,
434702,
},
["Llevar terráneo"] = {
434699,
434719,
434720,
},
["Desenfunde célere"] = {
434701,
},
["Lanzamiento cinéreo"] = {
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
["Bomba de fuego antifúngica"] = {
434736,
},
["Felicitaciones al chef"] = {
434743,
434745,
},
["Saqueo"] = {
434747,
449066,
},
["Arrojar silla"] = {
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
["Transcendencia"] = {
434763,
},
["TBD Earthen DPS Trinket effect"] = {
434764,
},
["Marca de la parca"] = {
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
["Jarra mala"] = {
434773,
},
["Trascendencia: Espíritus vinculados"] = {
434774,
},
["Competencia carnívora"] = {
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
["Quitar telaraña"] = {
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
["Brincos"] = {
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
["Revés de plagapúas"] = {
434798,
446036,
},
["Chirrido horripilante"] = {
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
["Work Channel W/ Pickaxe"] = {
434875,
},
["[DNT] Player Vehicle Aura - Barrel"] = {
434878,
},
["[DNT] Ride Party Leader"] = {
434879,
},
["Bomba estelar"] = {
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
["Test Item A"] = {
434886,
434891,
},
["Test Item B"] = {
434887,
434893,
434895,
434897,
434899,
},
["[DNT] Barrel Glider"] = {
434902,
},
["Parca macabra"] = {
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
["Sombrero desinsectador"] = {
434916,
},
["Zirix Credit [DNT]"] = {
434917,
},
["¡Acabar con Zirix!"] = {
434918,
},
["Rápido y doloroso"] = {
434919,
443560,
469169,
},
["Electrocución sin calibrar"] = {
434921,
435516,
},
["Influencia persistente"] = {
434923,
434926,
},
["Recientemente electrocutado"] = {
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
["Firme como cumbre"] = {
434970,
437152,
456303,
},
["Olfateo de trufas"] = {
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
["Cortes de alto vuelo"] = {
434998,
434999,
435000,
435003,
435004,
},
["Ofensiva asfixiante"] = {
435005,
},
["Torrente de muerte glacial"] = {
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
["Mogu disparaneblina"] = {
435082,
},
["Surfista celestial"] = {
435084,
},
["Bendición de la Llama Sagrada"] = {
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
["Moler ladrillo de arcilla"] = {
435096,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["Corcel del viento elegante"] = {
435103,
},
["Corcel del viento del bosque"] = {
435107,
},
["Corcel del viento de tormenta matutina"] = {
435108,
},
["Surfeaviento emplumado"] = {
435109,
},
["Sin dueño"] = {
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
["Grulla de montar rosa"] = {
435127,
},
["Grulla de montar pálida"] = {
435128,
},
["Sazón del chef"] = {
435129,
435130,
435311,
},
["Cabra de montar nevada"] = {
435131,
},
["Cabrita de montar roja"] = {
435133,
},
["Delicioso"] = {
435135,
},
["[DNT] Player In Ulgrax Arena"] = {
435137,
},
["Into the Machine - Abandon"] = {
435140,
},
["Pacto del Libramorte"] = {
435141,
440476,
443920,
},
["Into the Machine - Abandon - Teleport"] = {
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
["Gigante de cobalto"] = {
435149,
},
["Gigante férreo vil"] = {
435150,
},
["Tigre de montar del Shadopan púrpura"] = {
435153,
},
["Sosteniendo miel ardiente"] = {
435155,
},
["Expulsión de luz"] = {
435156,
},
["Mushan surcarríos"] = {
435160,
},
["Bestia mushan cueropálido"] = {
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
["Invoca a ZZ-01-47"] = {
435231,
435236,
},
["Rompemiedos"] = {
435238,
435240,
435242,
},
["Frenesí pútrido"] = {
435239,
},
["Eco temporal"] = {
435263,
},
["Activar holograma de Dagran"] = {
435264,
},
["11.0 Z2 - CH3 - Q8 - Dagran Holo Creation"] = {
435266,
},
["Cosmetic Swirl"] = {
435267,
},
["Liberar vientofrey"] = {
435273,
435773,
},
["Flecha escarchada"] = {
435276,
435278,
435287,
435288,
435289,
435290,
435293,
435295,
},
["Carrying Plank [DNT]"] = {
435277,
},
["Carrying Plank B [DNT]"] = {
435281,
},
["Skardyn Mass"] = {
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
["Conjunto: Carga resplandeciente de justicia implacable"] = {
435299,
},
["Conjunto: Carga lunar de justicia implacable"] = {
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
["Propagación de sombras"] = {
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
},
["Trampa de vides"] = {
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
["Lente decorativo"] = {
435325,
},
["Piedra marmolada"] = {
435326,
},
["Prisma invertido"] = {
435327,
},
["Tumbo descomunal"] = {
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
["Lentes de enfoque elemental"] = {
435331,
},
["Piedra nula prismática"] = {
435332,
435992,
436023,
},
["Luz estelar atrapada"] = {
435333,
460521,
460527,
460529,
},
["Engaste de joyero magnífico"] = {
435334,
438737,
},
["Prisma de ámbar algari"] = {
435337,
},
["Prisma de esmeralda algari"] = {
435338,
},
["Prisma de rubí algari"] = {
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
["Mezcla de miel y arcilla"] = {
435347,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Totem Backpack (RPS)"] = {
435364,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Remove Totem (RPS)"] = {
435365,
},
["Cronotormenta"] = {
435366,
435367,
438549,
},
["Interactuar con mortero"] = {
435368,
},
["Prisma de ónice algari"] = {
435369,
},
["Prisma de zafiro algari"] = {
435370,
},
["Lupas radiantes"] = {
435371,
},
["Lupas extravagantes"] = {
435372,
},
["Fragmento de embrujamiento"] = {
435373,
},
["Cristal de encantador"] = {
435374,
},
["Lupa para diestros"] = {
435375,
},
["Inspector de fuente de forjador"] = {
435376,
},
["Anteojos de narrador"] = {
435377,
},
["Especificaciones de novelista"] = {
435378,
},
["Sortija maleable"] = {
435379,
},
["Colgante maleable"] = {
435380,
},
["Vinculación de la vinculación"] = {
435382,
},
["Guardapelo con gema fracturada"] = {
435383,
},
["Artesanía anillo de terráneos"] = {
435384,
},
["Artesanía amuleto de terráneos"] = {
435385,
},
["Arganeo de Competidor algari"] = {
435386,
},
["Amuleto de Competidor algari"] = {
435387,
},
["Piedra de recuerdos"] = {
435389,
435792,
},
["Embellecimiento del iris"] = {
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
["Detonación de hongo minero"] = {
435409,
},
["Gripping the Enemy"] = {
435412,
},
["La presión aumenta..."] = {
435416,
},
["Trigger Aura"] = {
435417,
},
["Y aumenta..."] = {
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
["[TCC]"] = {
435433,
},
["Los cambios del cristal"] = {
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
["Brote tóxico"] = {
435437,
435440,
},
["Spawn Feign Death (Covered in insects)"] = {
435438,
},
["Battery Visible [DNT]"] = {
435441,
},
["Micopsicosis"] = {
435453,
},
["Soltar miel ardiente"] = {
435456,
},
["Primerísimo oficial"] = {
435460,
1257559,
},
["(DNT) Cancel Aura - Cinderbrew Keg"] = {
435464,
},
["Temporal Displacement"] = {
435476,
},
["Flauta de fungi fraterno"] = {
435479,
},
["(DNT) Nerubian Burrow Explosion"] = {
435480,
},
["Tejedor de cadenas de seda"] = {
435482,
439897,
},
["[DNT] Area Target Aura"] = {
435483,
},
["Bomba de mechaferra"] = {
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
["Suero de placer ilimitado"] = {
435487,
438592,
},
["Silbato de Huberta"] = {
435490,
},
["Poción: Beso de la muerte"] = {
435493,
440235,
},
["¡Mucha merde!"] = {
435494,
436686,
},
["Cinturón de viales"] = {
435496,
},
["Cuchillo ritual de vinculación sombría"] = {
435502,
440389,
},
["Encuadernación"] = {
435503,
},
["Botella de hidromiel cinéreo"] = {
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
["Exclamation>Talk [DNT]"] = {
435517,
},
["Conversation Aura: Talk/Laugh/Exclaim [DNT]"] = {
435518,
},
["Canalización: Cocinar (Sartén arathi)"] = {
435519,
},
["Random Picker [DNT]"] = {
435521,
465280,
},
["Aplicando bálsamo de miel"] = {
435528,
},
["[DNT] 11.0 Z1 - Max Level - 03 Phasing"] = {
435553,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Undo All (RPS)"] = {
435555,
},
["Ver zona de aterrizaje @ Lago Rasgado"] = {
435559,
},
["¡Amor para todos y todas!"] = {
435560,
435566,
435567,
439517,
452705,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Mandíbulas voraces"] = {
435568,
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
["Reaplicación de Botas lumínicas"] = {
436319,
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
["¡Que caiga granizo!"] = {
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
["Ceni-¡BUM!"] = {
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
["Canalización de miel llameante"] = {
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
["Goteo de miel llameante"] = {
435786,
},
["Convo - Arm pt 1"] = {
435787,
},
["Heridas carbonizantes"] = {
435789,
},
["Convo - Arm pt 2"] = {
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
["Cancel Ongoing Convo Aura"] = {
435796,
},
["Cancel all Convos and Auras"] = {
435798,
},
["Bombardeo de fuego sagrado"] = {
435799,
},
["Convo - Arm pt 3"] = {
435805,
},
["Jury-Rigged"] = {
435807,
},
["Cover  - Arm pt 3"] = {
435808,
},
["Cover  - Arm pt 2"] = {
435809,
},
["Cover  - Arm pt 1"] = {
435810,
},
["Micobrote"] = {
435811,
},
["Micobrote exuberante"] = {
435812,
},
["Cubrir - Familia de Faerin"] = {
435814,
},
["Conversación - Familia de Faerin"] = {
435815,
},
["Destruir evento"] = {
435817,
},
["Cebolumos"] = {
435821,
},
["Orbínida"] = {
435822,
},
["Flor fantástica"] = {
435823,
},
["Conversación - Imperio de Faerin"] = {
435824,
},
["Cubrir - Imperio de Faerin"] = {
435825,
},
["Lanza de Arathor"] = {
435826,
},
["Cebolumos exuberante"] = {
435829,
},
["Orbínida exuberante"] = {
435830,
},
["Flor fantástica exuberante"] = {
435834,
},
["Lanza de Arathor exuberante"] = {
435836,
},
["Micobrote cristalizado"] = {
435838,
},
["Micobrote alterado"] = {
435840,
},
["Micobrote irradiado"] = {
435843,
},
["Conversación - Juegos de mesa de Anduin"] = {
435845,
},
["Cubrir - Juegos de mesa de Anduin"] = {
435846,
},
["Micobrote esporafundido"] = {
435850,
},
["Micobrote camuflado"] = {
435851,
},
["Conversación - Juegos de mesa de Anduin - Parte 2"] = {
435852,
},
["Cubrir - Juegos de mesa de Anduin - Parte 2"] = {
435853,
},
["Conversación - Juegos de mesa de Anduin - Parte 3"] = {
435855,
},
["Cubrir - Juegos de mesa de Anduin - Parte 3"] = {
435856,
},
["Cebolumos cristalizado"] = {
435857,
},
["Cebolumos alterado"] = {
435858,
},
["Cebolumos irradiado"] = {
435859,
},
["Cebolumos camuflado"] = {
435860,
},
["Cebolumos esporafundido"] = {
435861,
},
["Orbínida cristalizada"] = {
435862,
},
["Paracaídas caído"] = {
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
["Orbínida esporafundida"] = {
435867,
},
["Flor fantástica cristalizada"] = {
435870,
},
["Flor fantástica irradiada"] = {
435871,
},
["Flor fantástica camuflada"] = {
435872,
},
["Flor fantástica esporafundida"] = {
435873,
},
["Conversación - Anduin Ventormenta"] = {
435875,
},
["Cubrir - Anduin Ventormenta"] = {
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
["Lanza de Arathor esporafundida"] = {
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
["Cubrir - Anduin Wrathion"] = {
435888,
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
["Bisoño de mar"] = {
436005,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["[DNT] Conversation Begin"] = {
436010,
},
["¡Caramba!"] = {
436012,
},
["[DNT] Conversation Finish"] = {
436015,
},
["[DNT] PvP Pit Recovery Stun Aura"] = {
436016,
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
["Cadenas del cazador"] = {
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
["Explorador Yelmonorte - Aura de aparición"] = {
436038,
},
["Invocar pieza enemiga 1"] = {
436040,
457035,
457335,
},
["Publicidad del \"Sombrero desinsectador\""] = {
436045,
},
["Deflagración divina"] = {
436051,
448427,
},
["Ataque sagrado"] = {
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
["Vincular la vinculación de la vinculación"] = {
436085,
436088,
},
["Guardián de Llamarco"] = {
436086,
436092,
},
["[DNT] Jib Pirate Pose"] = {
436087,
},
["Vinculación de la vinculación vinculada"] = {
436089,
},
["Desvincular la vinculación de la vinculación"] = {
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
["Fuego sagrado colocado"] = {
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
["Bendición de la vinculación"] = {
436132,
},
["Pico trizamugre"] = {
436133,
436134,
436151,
},
["Arcane Missile [DNT]"] = {
436140,
},
["Descarga a tierra"] = {
436148,
1214317,
1214318,
1214319,
1214320,
},
["Poder de Thorim"] = {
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
["Charadas..."] = {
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
["Tuneladora"] = {
436170,
436171,
473948,
},
["Cubierto de feromonas agresivas"] = {
436175,
441623,
},
["Vial de feromonas agresivas"] = {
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
["Terreno de ataque de mole"] = {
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
1238091,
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
["[DNT[ Vomit"] = {
436253,
},
["Caballa canalla"] = {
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
["Atisbo del Renilash"] = {
436260,
436262,
436264,
},
["Red de acechador"] = {
436261,
439502,
441451,
441452,
},
["Escupitajo glutinoso"] = {
436263,
439459,
439498,
439504,
441575,
},
["Fuego oscuro"] = {
436265,
436267,
436269,
},
["¡Ganaste!"] = {
436266,
457584,
457585,
1227452,
},
["¿Perdiste?"] = {
436268,
448539,
458005,
},
["¡Perdiste!"] = {
436270,
457582,
457583,
1227455,
},
["Agazapado"] = {
436272,
449537,
449538,
449973,
460783,
462621,
472821,
},
["Salpicadura de gigante montés"] = {
436273,
},
["Despertar estruendoso"] = {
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
["Aplicando bálsamo elemental"] = {
436302,
436845,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Remove Summoning Conversation Triggers (RPS)"] = {
436303,
},
["Potenciación lumínica"] = {
436305,
455669,
},
["Botas lumínicas"] = {
436313,
436317,
436318,
},
["Arremetida lumínica"] = {
436314,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Rook Ritual Approach Convo (RPS)"] = {
436315,
},
["Embate de luz"] = {
436316,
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
["Estructura forjada por los titanes"] = {
436340,
},
["Ingerir minerales"] = {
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
["Gema de recuerdos olvidada hace tiempo"] = {
436352,
},
["Contemplar momentos finales"] = {
436354,
},
["Suelo partido"] = {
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
["Presencia enmascarada"] = {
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
["¡IUUJ!"] = {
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
["Feromonas de enmascaramiento"] = {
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
["Anulación de extracción de gema"] = {
436522,
},
["Anulación de arenas descomponedoras"] = {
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
["Ahuyentar luciérnagas"] = {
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
["Tutorial Convo"] = {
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
["Test Item C"] = {
436651,
},
["Disparar moneda"] = {
436654,
},
["Fallback Task Duration"] = {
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
["Glaseo calcinante"] = {
436661,
},
["Lanzar miel ardiente"] = {
436681,
},
["Tell enemy to start actions"] = {
436682,
},
["Nav Aura [DNT]"] = {
436683,
},
["[DNT] Invis Transform"] = {
436684,
},
["Seda reparadora"] = {
436688,
},
["Púas devastadoras"] = {
436697,
436698,
436745,
436746,
436769,
},
["Engaste de joyero sañoso"] = {
436700,
1261765,
},
["Engaste de joyero sañoso - Mejora"] = {
436701,
436702,
436725,
436726,
436727,
1280773,
1280775,
1280776,
},
["Engaste de joyero sañoso - No más mejoras"] = {
436703,
},
["Zeta-Zeta investiga la Central Eléctrica"] = {
436716,
},
["Cebo de arañuelos"] = {
436717,
},
["Huge AoE"] = {
436719,
},
["Escaneo de Zee-Zee ZZ"] = {
436721,
},
["Holograma de Dagran - Central eléctrica de Filón Sombrío"] = {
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
["Los muertos no hablan"] = {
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
["Setazo"] = {
436776,
436786,
},
["Void Crystal [DNT]"] = {
436780,
1218397,
},
["Enjambre invasor"] = {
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
["Ánimos ensordecedores"] = {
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
["Aportar remanente destrozado"] = {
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
["Decay Channel Advert"] = {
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
["Gemas inertes"] = {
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
["[DNT] Cleaning Mug"] = {
437466,
444817,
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
["Hilos tortuosos"] = {
436905,
436910,
436911,
436921,
},
["Acceso de túnel"] = {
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
["Vignette Boss Alive Check [HCR]"] = {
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
["Desenterrar fungi verde"] = {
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
["[DNT] Ushering"] = {
437006,
},
["Tormenta vital"] = {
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
["Jaula de cangrejo"] = {
437012,
437015,
},
["¡Tú las traes!"] = {
437013,
},
["Recogiendo mena"] = {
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
["Blasfemita inerte"] = {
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
["Vida ahogada"] = {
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
["Recrecimiento limoso"] = {
437062,
},
["[DNT] Containment - Cover - Gliding"] = {
437066,
},
["Fungi fraterno verde"] = {
437069,
437196,
},
["Corroded Veins"] = {
437070,
437071,
},
["Lectura de planos"] = {
437076,
437085,
},
["Cielos centelleantes"] = {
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
["Mero cegasombra"] = {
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
["Andanada de Pata de Barril"] = {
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
["Entrenamiento valarjar"] = {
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
["Antojo"] = {
437124,
437153,
},
["Ornamento"] = {
437127,
},
["Aliviar presión"] = {
437129,
},
["Hates nerubians [DNT]"] = {
437130,
},
["Hates kobyss [DNT]"] = {
437131,
},
["Saludar al jugador"] = {
437137,
},
["Desenterrar fungi azul"] = {
437139,
},
["Desenterrar fungi rojo"] = {
437140,
},
["Fungi fraterno azul"] = {
437141,
438702,
},
["Fungi fraterno rojo"] = {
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
["¡Realinear la consola!"] = {
437155,
437973,
},
["¡Ajusta la tubería!"] = {
437156,
437947,
},
["[DNT] Korgran Horn"] = {
437157,
},
["¡Ver las lecturas!"] = {
437158,
437975,
},
["¡Libera la presión!"] = {
437159,
437977,
},
["Reparaciones completas"] = {
437160,
},
["Loro pirata"] = {
437162,
},
["Aprender hechizo: Loro pirata"] = {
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
["Gallinero"] = {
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
["Extracción de glándulas venenosas"] = {
437318,
},
["Ruina de la reina"] = {
437342,
437343,
437469,
448862,
463273,
463276,
470503,
},
["Fantasma del inframundo"] = {
437371,
438748,
471174,
1235278,
1235279,
},
["Bolsa de munición de desenfunde veloz"] = {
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
["Blandimiento de red"] = {
437447,
437448,
},
["Bolsa de refrigerios"] = {
437460,
437591,
437879,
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
["Dagran Holo - Quest Accept - Shadowvein Power Station"] = {
437494,
},
["Elementos mutables"] = {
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
["Bolsa de bonos saqueada"] = {
437507,
},
["Cofre de bonos saqueado"] = {
437510,
},
["Aprender hechizos: Semental de las mareas plateado"] = {
437516,
},
["Aprender hechizos: Plumarino real"] = {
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
["Ping a Creature with a StringID that's Near You"] = {
437548,
},
["Litificado"] = {
437550,
},
["Atrapable"] = {
437578,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["[DNT] Duck Boss Summon"] = {
437599,
},
["Glamrok"] = {
437601,
439955,
},
["Paragón del saqueo"] = {
437606,
},
["[DNT] 11.0 Z1 - Max Level - 07 - Stray Kill Credit (RPS)"] = {
437608,
},
["Reactive Froth"] = {
437614,
},
["Falla abisal"] = {
437620,
437839,
437960,
463609,
464259,
1245582,
1245586,
1245591,
1245594,
1245595,
1245596,
1245725,
},
["Pulling Overgrowth KC [DNT]"] = {
437623,
},
["Arrancando sobrecrecimiento"] = {
437624,
437626,
},
["Reacción tóxica"] = {
437625,
460133,
},
["Bengala de señalización de Cristalia"] = {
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
["Zeta-Zeta ZZ investiga el cuarto de tuberías"] = {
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
["Olas tóxicas"] = {
437704,
438475,
438481,
441740,
457981,
464669,
464673,
},
["Cancelar guardián"] = {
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
["Explosivos recogidos"] = {
437759,
},
["Cofre de batalla"] = {
437770,
437771,
437772,
},
["Agravio aéreo"] = {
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
["Atomizado"] = {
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
["Bombardeo de luz"] = {
437815,
},
["[DNT] Client - Airship Bombardment"] = {
437816,
437946,
},
["Stand 0% en 0.6 s"] = {
437826,
},
["[DNT] Containment Knockback - Cover"] = {
437827,
},
["[DNT] Containment Knockback - Knockback"] = {
437828,
},
["11.0 Z2 - Max Level - CH3 - Q3 - ZeeZee's De-Gunkifier"] = {
437836,
441586,
},
["Haz de desmugrificación"] = {
437842,
},
["Creating Storm [DNT]"] = {
437858,
437980,
},
["Sedal de pesca"] = {
437883,
},
["Timer [DNT]"] = {
437895,
1252182,
},
["Desbloquear disfraz de pato negro"] = {
437903,
},
["Desbloquear disfraz de pato pardo"] = {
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
["Infierno explosivo"] = {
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
["Bisoño"] = {
438007,
},
["Bramidos de hambre"] = {
438012,
458073,
458074,
},
["Cicatriz de luz"] = {
438015,
},
["Hora de picotear"] = {
438025,
438593,
438651,
1227444,
1227695,
},
["Contramaestre"] = {
438029,
},
["Bucanero"] = {
438034,
},
["Marinero de cubierta"] = {
438037,
},
["Un pequeño tricornio emplumado"] = {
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
["Invocar a Muerdevelas"] = {
438174,
},
["[DNT] Timerunning Safe Zone"] = {
438209,
},
["Shadowvein - Rubble Cleared Credit [DNT]"] = {
438213,
},
["Grillete del Vacío"] = {
438232,
},
["Marcar vagoneta"] = {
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
["¡Viento en popa!"] = {
438264,
},
["[DNT] On Fire!"] = {
438265,
446266,
},
["Granada de esencia"] = {
438274,
},
["[DNT] Fire Trail"] = {
438278,
},
["Invocar bola de pelos"] = {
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
["Portal: Lunargenta"] = {
438381,
1224058,
1225676,
1248490,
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
["Inferno Sprayer Timing Aura"] = {
438444,
438500,
},
["Torreta de pulverizador infernal"] = {
438445,
},
["[DNT] Fire Explosion"] = {
438448,
},
["Mordida voraz"] = {
438471,
438945,
438949,
438950,
439200,
},
["Acometida de telaraña"] = {
438473,
438954,
438958,
438959,
438960,
438966,
},
["Chirrido de alerta"] = {
438476,
438494,
438495,
439040,
439046,
439059,
},
["Pulverizador infernal"] = {
438483,
},
["Keg Leg's Crew Loot Renown"] = {
438485,
},
["Sensibilidad sísmica"] = {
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
["La dama del lago"] = {
438496,
},
["Vísceras macizas"] = {
438502,
438503,
438504,
438632,
438657,
456764,
},
["Rannan y Tuberros están muy emocionados por el orbe titánico"] = {
438509,
},
["Interacción con orbe fallida"] = {
438510,
},
["Interacción con orbe exitosa"] = {
438511,
},
["[PH] Pheromones"] = {
438518,
438616,
},
["Feromonas violentas"] = {
438519,
},
["Félix"] = {
438543,
439953,
},
["Señal de advertencia salobre"] = {
438546,
},
["Rainstorm [DNT]"] = {
438559,
468770,
},
["Empuñadura de cronoaventurero"] = {
438566,
438570,
},
["Instrucción de vuelo"] = {
438573,
},
["Objetivo de misil"] = {
438577,
},
["La pala en la piedra"] = {
438578,
},
["Hacer señal a Kelestra"] = {
438580,
},
["Trinando"] = {
438582,
},
["[DNT] Honey Barrel Spawn Cosmetics/Trigger"] = {
438585,
},
["Tormenta ácida"] = {
438586,
439673,
441184,
441195,
441200,
441202,
},
["Erupción masiva"] = {
438587,
438588,
},
["Con los pies sobre la tierra"] = {
438590,
438591,
},
["Fuego excesivo"] = {
438595,
438624,
},
["Punzada sangrante"] = {
438599,
1242153,
},
["Escarcha excesiva"] = {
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
["Balandra antitormentas"] = {
438619,
438791,
438836,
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
["Condena real"] = {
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
["Toque considerado"] = {
438684,
},
["Pleito"] = {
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
["Premonición de devoción"] = {
438733,
},
["[DNT] Lufsela Supercharges Rooks"] = {
438736,
},
["Engaste de joyero magnífico - Mejora"] = {
438738,
438739,
438741,
438742,
438743,
},
["Engaste de joyero magnífico - Sin más mejoras"] = {
438740,
},
["Montar cicloabeja"] = {
438745,
},
["Conjunto: Armadura deteriorada de Gladiador"] = {
438746,
},
["Conjunto: Armadura maltrecha de Gladiador"] = {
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
["Cuerno de declaración"] = {
438753,
},
["[DNT]George Beetle Summon"] = {
438754,
},
["Búsqueda de trufas con Helioceros"] = {
438755,
},
["[DNT]Paul Beetle Summon"] = {
438756,
},
["Búsqueda de trufas con Rafflesia"] = {
438757,
},
["[DNT]John Beetle Summon"] = {
438758,
},
["Búsqueda de trufas con Titannirum"] = {
438759,
},
["[DNT]Ringo Beetle Summon"] = {
438760,
},
["Búsqueda de trufas con Bulbophyll"] = {
438761,
},
["[DNT]Stuart Beetle Summon"] = {
438762,
},
["¡Hola, abeja!"] = {
438763,
438797,
438813,
439418,
},
["Búsqueda de trufas con Durania"] = {
438764,
},
["[DNT]Yoko Beetle Summon"] = {
438765,
},
["Búsqueda de trufas con Stapellia"] = {
438766,
},
["[DNT] Client - Gate C"] = {
438774,
},
["Puñali"] = {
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
["Bomblones"] = {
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
["Marca de feromona"] = {
438792,
},
["[DNT] Emote Salute"] = {
438793,
},
["Destrozacaparazones"] = {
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
["Rastro contaminado"] = {
438803,
1214853,
1232105,
},
["Cosmetic - WASit02 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
438805,
},
["[DNT]Ping Eels"] = {
438806,
},
["A brillar"] = {
438808,
438809,
438810,
},
["[DNT]Cancel Bug Auras"] = {
438820,
},
["Porrazo de prosperidad"] = {
438821,
},
["Diablillo diabólico"] = {
438822,
},
["Descarga diabólica"] = {
438823,
},
["Oscuridad supurante"] = {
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
["Desaparecer amigo verde"] = {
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
["Arrojar bomba arathi"] = {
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
["Rata de hombro"] = {
438887,
},
["Leotardos de tela de Competidor algari"] = {
438889,
},
["Hombreras de tela de Competidor algari"] = {
438890,
},
["Botines de tela de Competidor algari"] = {
438891,
},
["Braciles de tela de Competidor algari"] = {
438892,
},
["Caperuza de tela de Competidor algari"] = {
438893,
},
["Guantes de tela de Competidor algari"] = {
438894,
},
["Túnica de tela de Competidor algari"] = {
438895,
},
["Fajín de tela de Competidor algari"] = {
438896,
},
["Capa de tela de Competidor algari"] = {
438897,
},
["Botas de cuero de Competidor algari"] = {
438898,
},
["Pechera de cuero de Competidor algari"] = {
438899,
},
["Máscara de cuero de Competidor algari"] = {
438900,
},
["Hombreras de cuero de Competidor algari"] = {
438901,
},
["Cinturón de cuero de Competidor algari"] = {
438902,
},
["Calzas de cuero de Competidor algari"] = {
438903,
},
["Guantes de cuero de Competidor algari"] = {
438904,
},
["Cubremuñecas de cuero de Competidor algari"] = {
438905,
},
["Botines de anillas de Competidor algari"] = {
438906,
},
["Malla de anillas de Competidor algari"] = {
438907,
},
["Capucha de anillas de Competidor algari"] = {
438908,
},
["Cubrehombros de anillas de Competidor algari"] = {
438909,
},
["Faja de anillas de Competidor algari"] = {
438910,
},
["Leotardos de anillas de Competidor algari"] = {
438911,
},
["Guanteletes de anillas de Competidor algari"] = {
438912,
},
["Puños de anillas de Competidor algari"] = {
438913,
},
["Coraza de placas de Competidor algari"] = {
438914,
},
["Escarpes de placas de Competidor algari"] = {
438915,
},
["Guanteletes de placas de Competidor algari"] = {
438916,
},
["Yelmo de placas de Competidor algari"] = {
438917,
},
["Grebas de placas de Competidor algari"] = {
438918,
},
["Espaldares de placas de Competidor algari"] = {
438919,
},
["Guardarrenes de placas de Competidor algari"] = {
438920,
},
["Guardabrazos de placas de Competidor algari"] = {
438921,
},
["Gafas de tela de Competidor algari"] = {
438922,
},
["Gafas de cuero de Competidor algari"] = {
438923,
},
["Gafas de malla de Competidor algari"] = {
438924,
},
["Gafas de placas de Competidor algari"] = {
438925,
},
["Brazales de tela de Competidor algari"] = {
438926,
},
["Brazales de cuero de Competidor algari"] = {
438927,
},
["Brazales de malla de Competidor algari"] = {
438928,
},
["Brazales de placas de Competidor algari"] = {
438929,
},
["Situación pegajosa"] = {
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
["Sobrecarga de hierba cristalizada"] = {
438952,
},
["Sobrecarga de hierba alterada"] = {
438953,
},
["Sobrecarga de hierba irradiada"] = {
438955,
},
["Charcos de ácido"] = {
438957,
439776,
439777,
457444,
457467,
},
["Sobrecarga de hierba esporafundida"] = {
438961,
},
["Tripas instantáneas (Tú mismo)"] = {
438964,
},
["Canal de abuso"] = {
438967,
},
["Picadura trituradora"] = {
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
["Estela corrupta"] = {
438984,
438986,
},
["Arco de la capitana forestal"] = {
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
["Estallido tóxico"] = {
438999,
439012,
439024,
},
["Acid"] = {
439000,
439943,
440130,
},
["Huddle Ch01->Ch02"] = {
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
["Canalización del Vacío de Skardyn"] = {
439019,
},
["Dolor en altamar"] = {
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
["Gancho hasta abajo"] = {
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
["Desentrañar"] = {
439037,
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
["Terráneo - Tallado"] = {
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
["Ala pétrea del despertar"] = {
439058,
},
["Ala rubí del despertar"] = {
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
["Cajón para nada sospechoso"] = {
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
["Convocar fuerzas"] = {
439137,
},
["Salvajezno viajero"] = {
439138,
},
["Influencia arcana"] = {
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
["¡Burbujas!"] = {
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
["Invocar a Pelusa"] = {
439162,
439163,
},
["¡No lo sueltes!"] = {
439167,
439173,
},
["[DNT] Summon arcane visual"] = {
439168,
},
["Sobrecarga de mutagenes"] = {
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
["Tirando seda"] = {
439178,
439180,
439184,
439206,
},
["[DNT] Cooking Pot"] = {
439179,
},
["Repulsión de Arremetida de topo"] = {
439181,
},
["Arremetida de topo"] = {
439182,
},
["Gear Palanquin Cosmetic"] = {
439187,
},
["Duplicación arcana"] = {
439189,
439190,
},
["Duplicación arcana - Micobrote"] = {
439192,
},
["Clase - Caballero de la muerte - Invocación - Bestia de sangre"] = {
439193,
},
["Duplicación arcana - Orbínida"] = {
439194,
},
["Duplicación arcana - Cebolumos"] = {
439195,
},
["Duplicación arcana - Flor fantástica"] = {
439196,
},
["Duplicación arcana - Lanza de Arathor"] = {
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
["Recientemente ascendido"] = {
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
["Petrobronce acelerado"] = {
439229,
},
["Cronógrafo desacelerado"] = {
439230,
},
["Hiperesfera efimerial"] = {
439231,
},
["Hebratemporal sincrónica"] = {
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
["Hojas de telaraña"] = {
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
["Ídolo tocado por la luz"] = {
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
["Tambaleante"] = {
439328,
441711,
},
["Combat Ping [DNT]"] = {
439340,
},
["Fusión experimental"] = {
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
["Aprender transfiguración: yelmo de amo del saqueo"] = {
439355,
},
["Periodic Bow Shoot [DNT]"] = {
439356,
439357,
},
["10.2.5 HSAnn - HS Table - Stool - Mirror Name"] = {
439358,
},
["Acometida esporafundida"] = {
439360,
439466,
},
["¡Ahora soy Zeta-Zeta!"] = {
439361,
},
["Periodic Smite [DNT]"] = {
439362,
439363,
},
["Ready Bow [DNT]"] = {
439364,
},
["Chorro de cerveza"] = {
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
["¡Reúnan a las fuerzas!"] = {
439366,
439367,
},
["Aprender transfiguración: toga de amo del saqueo"] = {
439370,
},
["Aprender transfiguración: pies de amo del saqueo"] = {
439372,
},
["Aprender transfiguración: cintura de amo del saqueo"] = {
439373,
},
["Aprender transfiguración: muñeca de amo del saqueo"] = {
439375,
},
["Aprender transfiguración: mano de amo del saqueo"] = {
439377,
},
["Aprender transfiguración: piernas de amo del saqueo"] = {
439378,
},
["Aprender transfiguración: capa de amo del saqueo"] = {
439379,
},
["Aprender transfiguración: sobrehombros de amo del saqueo"] = {
439380,
},
["Invocación del enjambre"] = {
439381,
},
["Aprender transfiguración: bastón de amo del saqueo"] = {
439382,
},
["Aprender transfiguración: espada de amo del saqueo 1"] = {
439383,
},
["Aprender transfiguración: espada de amo del saqueo 2"] = {
439384,
},
["Aprender transfiguración: hacha de amo del saqueo"] = {
439386,
},
["Aprender transfiguración: arma de fuego de amo del saqueo"] = {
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
["Aprender transfiguración: arma de fuego 1"] = {
439393,
},
["Aprender transfiguración: arma de fuego 2"] = {
439394,
},
["Invocación de Zeta-Zeta para convertirse en vehículo"] = {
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
["Red endurecida"] = {
439412,
455831,
},
["Coraje intrépido"] = {
439413,
},
["Convocar jinete de la tormenta"] = {
439416,
439425,
439433,
},
["Redes de acecho"] = {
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
["Infusión cristalina"] = {
439426,
442682,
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
["Aprender transfiguración: pecho"] = {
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
["Aprender transfiguración: guante 1"] = {
439457,
},
["Aprender transfiguración: guante 2"] = {
439458,
},
["Druida de la zarpa"] = {
439460,
},
["Tendencia decreciente"] = {
439467,
439468,
439474,
},
["Reliquia buscadora arcaica"] = {
439470,
439690,
459086,
459087,
459088,
459089,
459090,
459091,
},
["Aprender hechizo: Félix"] = {
439475,
},
["Aprender hechizo: Burbujas"] = {
439477,
},
["Aprender hechizo: Glamrok"] = {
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
["Aprender juguete: Señal de advertencia"] = {
439490,
},
["Tromba de fuego sagrado"] = {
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
["Demostración del capitán"] = {
439511,
},
["[DNT] Cancel Pandaria Event Shard"] = {
439514,
},
["Invocar rastro de las sombras"] = {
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
["Óbito crepuscular"] = {
439523,
},
["Ala aleteadora"] = {
439524,
439586,
},
["Crecimiento próspero"] = {
439528,
},
["Floraciones simbióticas"] = {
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
["Montar vehículo y cambiar reacción"] = {
439550,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR) - Unique"] = {
439551,
},
["Amo del saqueo"] = {
439552,
},
["Sentido del deber"] = {
439556,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Goblin Detect Kick"] = {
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
["¡Abrasador!"] = {
439565,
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
["Dagas del nexo"] = {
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
["Portavoz silenciado"] = {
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
["Drenado de energía periódico"] = {
439582,
},
["[DNT] Can Start Q01/02 Conversation"] = {
439583,
},
["Llamar gólem"] = {
439584,
},
["[DNT] Start Q01/02 Conversation"] = {
439585,
},
["Polinización, inmolación"] = {
439592,
},
["[DNT] Flamethrower Trigger"] = {
439593,
},
["Recogiendo el lanzallamas"] = {
439596,
},
["Amistad apícola"] = {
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
["Convocar a las fuerzas"] = {
439611,
439612,
439613,
439614,
},
["[DNT]Valdrakken Citizen Kill Credit Spell"] = {
439615,
},
["Tromba de cohetes (línea)"] = {
439617,
439618,
439622,
},
["Gema de recuerdos recogida"] = {
439619,
},
["[DNT] Hit Reaction - VFX - Damage"] = {
439620,
},
["Tajo sombrío"] = {
439621,
439686,
439687,
1280304,
},
["Lanzamiento de red"] = {
439628,
440695,
},
["[DNT] Hit Confirmation - VFX - Damage"] = {
439631,
},
["[DNT] Hit Reaction - VFX - Poison"] = {
439633,
},
["Conjunto: Ropaje de bucanero intrépido"] = {
439634,
},
["[DNT] Hit Reaction - VFX - Knockback"] = {
439636,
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
["Distorsión de llama de las sombras"] = {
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
["Invocar a Miral Mitones Mortales"] = {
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
["Garraférrea"] = {
439708,
},
["Bismuto abundante"] = {
439709,
},
["Aqirita abundante"] = {
439710,
},
["Garraférrea abundante"] = {
439711,
},
["Veta de bismuto"] = {
439712,
},
["Veta de aqirita"] = {
439713,
},
["Veta de garraférrea"] = {
439714,
},
["Bismuto cristalizado"] = {
439715,
},
["Aqirita cristalizada"] = {
439716,
},
["Garraférrea cristalizada"] = {
439717,
},
["Bismuto sollozante"] = {
439718,
},
["Aqirita sollozante"] = {
439719,
},
["Garraférrea sollozante"] = {
439720,
},
["Mina para tontos de bismuto"] = {
439721,
},
["Mina para tontos de aqirita"] = {
439722,
},
["Mina para tontos de garraférrea"] = {
439723,
},
["Bismuto camuflado"] = {
439724,
},
["Aqirita camuflada"] = {
439725,
},
["Garraférrea camuflada"] = {
439726,
},
["Bismuto atrapado por la red"] = {
439727,
},
["Aqirita atrapada por la red"] = {
439728,
},
["Garraférrea atrapada por la red"] = {
439729,
},
["Temática abundante"] = {
439735,
},
["Temática de veta"] = {
439736,
},
["Temática cristalizada"] = {
439737,
},
["Temática sollozante"] = {
439738,
},
["Temática de mina para tontos"] = {
439739,
},
["Temática de camuflaje"] = {
439740,
},
["Temática de telaraña"] = {
439741,
},
["Sobrecarga de cristalización"] = {
439742,
},
["Sobrecarga lacrimosa"] = {
439743,
},
["Sobrecarga de explosivos"] = {
439744,
},
["Sobrecargar depósitos enredados"] = {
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
["Asalto de red"] = {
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
["Habla con Vanathia"] = {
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
["Rocío erosivo"] = {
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
["Sacudir antorcha"] = {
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
["Calabacín A recogido"] = {
439833,
441446,
},
["Respuesta helada"] = {
439834,
439836,
439840,
},
["Calabacín B recogido"] = {
439839,
},
["Calabacín C recogido"] = {
439844,
},
["Gemas de recuerdos recogidas"] = {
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
["Bota vieja recogida"] = {
439855,
},
["Relámpagos violentos"] = {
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
["Elemental furioso"] = {
439866,
},
["Cacería a cielo abierto"] = {
439868,
},
["Persistencia de acechafieras"] = {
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
["Florecimiento resiliente"] = {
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
["Vórtice atrapante"] = {
439895,
},
["[DNT] Client Scene: Brinthe Becomes High Speaker"] = {
439896,
465025,
},
["Invocación de perforacuevas de dos cabezas"] = {
439898,
},
["Puerta de gusano"] = {
439899,
439900,
},
["Camino floral"] = {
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
["Montar el gusano"] = {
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
["Poder de acechafieras"] = {
439926,
},
["Sable de acero negro"] = {
439927,
},
["Sello de oro de amo del saqueo"] = {
439928,
},
["Vínculo con la naturaleza"] = {
439929,
},
["Estoque elegante de amo del saqueo"] = {
439930,
},
["Alfanje de plata de amo del saqueo"] = {
439931,
},
["Cortacuellos de amo del saqueo"] = {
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
["Cañón de mano de amo del saqueo"] = {
439949,
},
["Cañón de cobre"] = {
439950,
},
["Multidisparo maravilloso"] = {
439951,
},
["Arma de fuego predeterminada"] = {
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
["Barrera llameante"] = {
439984,
},
["Lluvia flameante"] = {
439986,
440000,
},
["[DNT] Free Priest"] = {
439993,
},
["Invocación de Sondeo"] = {
439994,
439999,
},
["Telarañas inmovilizadoras"] = {
440001,
464748,
},
["Siega de almas"] = {
440002,
469172,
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
["Observar la paz"] = {
440008,
440016,
},
["Cepillo para el pelo polvoriento"] = {
440009,
},
["Blood Burst [DNT]"] = {
440011,
},
["[DNT] Priest Follow"] = {
440017,
},
["Removedor de telarañas"] = {
440018,
},
["Beguiling Lure Aura [DNT]"] = {
440024,
},
["Cebo encantador"] = {
440025,
},
["[DNT] Barrel Explosion - Cancel"] = {
440029,
},
["Atado a la oscuridad"] = {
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
["Actividad del despertar semanal"] = {
440047,
},
["Rituales de odio feroz"] = {
440048,
},
["Tácticas de almaumbría"] = {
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
["Temple de Zevrim"] = {
440065,
},
["Propósito de Pezuña Enferma"] = {
440070,
},
["Remove Validation [DNT]"] = {
440075,
},
["[DNT] Pet Test"] = {
440076,
},
["Miel supurante"] = {
440082,
440087,
441171,
441179,
449702,
},
["Desgarro infeccioso"] = {
440084,
},
["Cartera grande de emblemas de ensueño de draco"] = {
440088,
},
["Paso esquisto"] = {
440099,
440100,
},
["Faltriquera grande de emblemas del despertar de vástago"] = {
440103,
},
["Hasta el borde"] = {
440104,
440147,
442108,
},
["Flight Aura [DNT]"] = {
440115,
460471,
1215271,
1256804,
},
["Constitución armónica"] = {
440116,
},
["Retoños gemelos"] = {
440117,
},
["Injerto"] = {
440118,
},
["Trepadoras vigorosas"] = {
440119,
},
["[DNT] Desecrated Ground"] = {
440125,
},
["Consagrar el terreno"] = {
440126,
},
["[DNT] Command Priest Override Aura"] = {
440127,
},
["[DNT] Consecrate Ground"] = {
440128,
},
["Hoces gélidas"] = {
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
["Adobo de miel"] = {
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
["Explosión de mechaferra"] = {
440152,
449750,
},
["[DNT] Parrot Glider"] = {
440155,
},
["[DNT] Fall - Land- Explosion - Parrot"] = {
440157,
},
["Charco de sangre nerubiano"] = {
440165,
},
["Glifo de Pisotón de línea feérica"] = {
440170,
},
["Recolección de esporas"] = {
440173,
440174,
},
["Impacto temerario"] = {
440178,
},
["Poderío cristalino"] = {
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
["Muerte infligida"] = {
440205,
470593,
},
["Notes Event Started Ping [DNT]"] = {
440209,
},
["[DNT] Summon Lava Slug"] = {
440211,
},
["Corroer telaraña"] = {
440214,
},
["Veneno horrible"] = {
440215,
},
["Feign Death (No anim, Self)"] = {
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
["Liberando de telaraña"] = {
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
["Retama"] = {
440245,
},
["Red kóbold"] = {
440248,
445925,
},
["Glifo de la Lanza de Bastión"] = {
440250,
},
["Glifo de La cacería"] = {
440251,
},
["Canalizar sombra"] = {
440253,
},
["Glifo de Carne de cañón para la llama"] = {
440255,
},
["Glifo de Decreto elíseo"] = {
440256,
},
["Glifo de Juegos mentales"] = {
440257,
},
["Glifo de Extremidad de abominación"] = {
440258,
},
["Glifo de Chakram de la muerte"] = {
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
["Glifo de Tañido divino"] = {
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
["Glifo de Ola primordial"] = {
440276,
},
["Enfurecer poderoso"] = {
440277,
},
["Glifo de Podredumbre de alma"] = {
440278,
},
["Abriendo rejilla"] = {
440280,
},
["Placas grabadas con runas"] = {
440282,
440289,
440290,
},
["Glifo de Convocar los espíritus"] = {
440286,
},
["Glifo de Enjambre adaptable"] = {
440287,
},
["Aullido fortalecedor"] = {
440288,
},
["Peculiar Fungi"] = {
440294,
},
["Hongo peculiar - Inspeccionado"] = {
440298,
},
["Alchemy Event Started Ping [DNT]"] = {
440303,
},
["Ráfagas de las sombras"] = {
440308,
},
["Exfiltrando"] = {
440320,
},
["Invocación de dispositivo venenoso 01"] = {
440322,
440323,
440325,
},
["Don de Xal'atath"] = {
440328,
1216944,
1221061,
1221063,
},
["Pergamino de intelecto intemporal"] = {
440354,
},
["Pergamino de entereza intemporal"] = {
440355,
},
["[DNT] Tank"] = {
440356,
},
["Arrebato arcano"] = {
440357,
441312,
1227782,
1227784,
1233978,
1243908,
},
["[DNT] Assist"] = {
440358,
},
["Pergamino de lo salvaje intemporal"] = {
440361,
},
["Pergamino de grito de batalla intemporal"] = {
440364,
},
["Visión mejorada"] = {
440365,
441000,
},
["Cañón de banana de Dingue Ookem"] = {
440369,
440374,
},
["Visiones esporafundidas"] = {
440371,
440379,
},
["Trituradores del Vacío"] = {
440377,
440403,
440407,
440413,
440521,
440566,
453683,
},
["Explosión esporafundida"] = {
440378,
},
["Elekk rosa: Vehículo"] = {
440382,
},
["Espolvoreado con polvo de champiazotes."] = {
440383,
},
["Cubierto de polvo de champiazotes."] = {
440385,
},
["[DNT] Storm Sudden Death Aura - V2"] = {
440392,
},
["Ventaja de cronoaventurero"] = {
440393,
},
["Carga de Elekk rosa"] = {
440394,
},
["Tainted"] = {
440404,
440405,
},
["[DNT] Negatively Charged"] = {
440410,
},
["Montura Elekk rosa"] = {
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
["Vestuario adecuado"] = {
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
["Escondidas"] = {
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
["Forzar lanzamiento de Piroaporreo"] = {
440443,
},
["Devorador de almas de Zovaal"] = {
440444,
},
["Desbloquear terráneo"] = {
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
["Daga de helada blanca"] = {
440468,
441295,
441305,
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
["Invoca 1x alfazaque nerubiano"] = {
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
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress 1 Taxi"] = {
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
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress - FPath Version"] = {
440535,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Ingress - Teleport Version [DNT]"] = {
440539,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Ingress - Teleport Version [DNT]"] = {
440541,
},
["Igniabeja"] = {
440544,
440546,
440548,
440565,
440568,
},
["Cargando suministros"] = {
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
["WOTLK Pet Unlock"] = {
440575,
},
["Incisión profunda"] = {
440576,
440577,
},
["WOTLK Mount Unlock"] = {
440578,
},
["Towing Egg Movement Check [DNT]"] = {
440582,
443462,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Presencia agria"] = {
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
["Misil de telarañas"] = {
440619,
},
["Luz del farol"] = {
440635,
442048,
},
["Invocar sangre negra"] = {
440644,
},
["Moscas de fuego"] = {
440645,
440646,
442055,
},
["Ensayo y error"] = {
440647,
},
["Órdenes entregadas"] = {
440649,
},
["Brote de llamas"] = {
440652,
440653,
},
["Completar misión de seguimiento"] = {
440654,
},
["Visión perfecta"] = {
440661,
},
["Medidas preventivas"] = {
440662,
},
["Salvación heroica"] = {
440669,
},
["Plumas divinas"] = {
440670,
},
["Cuidados preventivos"] = {
440671,
},
["Segundos valiosos"] = {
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
["Afinación de varita"] = {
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
["Nodo de alineación"] = {
440723,
440736,
440737,
},
["Vendas recogidas"] = {
440729,
},
["Estantes seguros"] = {
440732,
},
["Estantes flojos"] = {
440733,
},
["Aumenta modificador de apariencia"] = {
440735,
},
["Circunstancias previstas"] = {
440738,
},
["[DNT] Cancel Beckon Conversation"] = {
440740,
},
["Desaparecer clones y cancelar conversaciones"] = {
440741,
458805,
467129,
1314579,
},
["Visión gemela"] = {
440742,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Decoy Detected - 1. Ping Area Trigger Creator"] = {
440750,
},
["[DNT] Void Zone - Grant Experience - Pirate Loot"] = {
440758,
},
["Teletransporte a algún lado"] = {
440765,
446148,
},
["Protección asegurada"] = {
440766,
},
["Arrastrar a un lugar seguro"] = {
440767,
440770,
},
["Vuelta a casa de Alekk"] = {
440787,
},
["Arsenal: Armamento tocado por el Vacío"] = {
440797,
},
["[DNT] Wenren Helped Kill Credit"] = {
440799,
},
["Eliminación oscura"] = {
440800,
440801,
454762,
457818,
458117,
458183,
},
["Machaque de umbrafalla"] = {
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
["Portapergaminos"] = {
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
["Ira desdeñosa"] = {
440849,
},
["[DNT] Unlearn Timerunning Utility Spells"] = {
440850,
},
["Pergamino de caos intemporal"] = {
440851,
},
["Pergamino de poder místico intemporal"] = {
440852,
},
["Plegaria de desesperación purgada"] = {
440853,
},
["Plegaria de duda purgada"] = {
440854,
},
["Plegaria de miedo purgado"] = {
440855,
},
["Un festín de almas"] = {
440861,
444072,
444842,
},
["Pipe Cap [DNT]"] = {
440863,
},
["Aparición de runibloque"] = {
440866,
},
["Puerta principal Nerub-ar"] = {
440867,
},
["Fauces babosas"] = {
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
["Sagrario Nerub-ar"] = {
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
["Cuartel Nerub-ar"] = {
440878,
},
["Puente Nerub-ar"] = {
440879,
},
["Montar hacia Las Guaridas"] = {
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
["Ponme en el agua"] = {
440905,
440980,
},
["[DNT] Fearbreaker Aura"] = {
440907,
443627,
},
["Cámaras de evolución Nerub-ar"] = {
440908,
},
["Phase: Murmuring Guards [DNT]"] = {
440909,
},
["Salón opulento Nerub-ar"] = {
440910,
},
["Charcos de sangre Nerub-ar"] = {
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
["Atracción gélida"] = {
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
["Conjunto: Placas del Vengador sagrado"] = {
440944,
},
["Conjunto: Sedas del culto abisal"] = {
440946,
},
["Conjunto: Uniforme de ónice ígneo"] = {
440947,
},
["Conjunto: Vestimenta de renacimiento de Ela'lothen"] = {
440948,
},
["Conjunto: Llamas del blasfemo aldrachi"] = {
440949,
},
["Conjunto: Aspecto de vigía Shadopan"] = {
440950,
},
["Conjunto: Joyas de llamado de la tentación"] = {
440952,
},
["Conjunto: Trofeos de campeón fanático"] = {
440953,
},
["Conjunto: Exoesqueleto almaforjado atrapado por la red"] = {
440954,
},
["Conjunto: Atavío de magíster sin'dorei"] = {
440955,
},
["Conjunto: Escamas del acumulador de oro"] = {
440956,
},
["Conjunto: Camuflaje del cazador graznaterror"] = {
440957,
},
["Conjunto: Inminencia del discípulo de Krag'wa"] = {
440958,
},
["Arsenal: Armamentos del vengador sagrado"] = {
440959,
},
["Arsenal: Secretos del culto abisal"] = {
440961,
},
["Arsenal: Hojas de ónice ígneo"] = {
440962,
},
["Arsenal: Bendiciones de renacimiento"] = {
440963,
},
["Arsenal: Gujas del blasfemo aldrachi"] = {
440964,
},
["Arsenal: Arsenal de vigía shadopan"] = {
440965,
},
["Arsenal: Instrumentos de llamado de la tentación"] = {
440966,
},
["Arsenal: Hostilidad de campeón fanático"] = {
440967,
},
["Arsenal: Armamento de almaforjado atrapado por la red"] = {
440968,
},
["Arsenal: Encantamiento de magíster sin'dorei"] = {
440969,
},
["Arsenal: Tesoro del acaparador de oro"] = {
440970,
},
["Arsenal: Preferencia del cazador graznaterror"] = {
440971,
},
["Player Abandon"] = {
440972,
},
["Arsenal: Herramientas de discípulo de Krag'wa"] = {
440973,
},
["Vela derretida"] = {
440974,
445484,
456363,
},
["Tómame"] = {
440976,
},
["Afilar tu cuchillo"] = {
440977,
1223388,
},
["Destroy Fish On Abandon [DNT]"] = {
440982,
},
["Ofensiva: Flecha escarchada"] = {
440983,
},
["Repulsión de la Orden de la Noche"] = {
440984,
440985,
440986,
},
["Cosmetic - EmoteWave Sitting"] = {
440988,
},
["Terremotoso"] = {
440992,
},
["Vitalidad veterana"] = {
440993,
},
["Sangrado arterial"] = {
440995,
},
["Pulso envenenado"] = {
440999,
441145,
},
["¡Mírame!"] = {
441002,
1260813,
},
["Llevar capa"] = {
441006,
},
["Llevar guantes"] = {
441007,
},
["Llevar armas"] = {
441008,
},
["Llevar dispositivo titánico"] = {
441009,
},
["Holding Weapons [DNT]"] = {
441013,
},
["Feromonas fortificantes"] = {
441015,
},
["Feromona rabiosa"] = {
441016,
},
["Feromonas rancias"] = {
441019,
441021,
},
["Cadenas de farolero"] = {
441020,
},
["Farolero"] = {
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
["Dar dispositivo titánico"] = {
441029,
441854,
},
["Botella recogida"] = {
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
["Furia purgada"] = {
441050,
},
["Túnica marcada con runas"] = {
441051,
},
["Chanclos marcados con runas"] = {
441052,
},
["Garras marcadas con runas"] = {
441053,
},
["Caperuza marcada con runas"] = {
441054,
},
["Cubrepiernas marcados con runas"] = {
441055,
},
["Manto marcado con runas"] = {
441056,
},
["Pretina marcada con runas"] = {
441057,
},
["Bandas para brazo marcadas con runas"] = {
441058,
},
["Coraza grabada con glifos"] = {
441059,
},
["Apisonadoras grabadas con glifos"] = {
441060,
},
["Guanteletes grabados con glifos"] = {
441061,
},
["Aspecto grabado con glifos"] = {
441062,
},
["Protectores de muslos grabados con glifos"] = {
441063,
},
["Cubrehombros grabados con glifos"] = {
441064,
},
["Vinculación grabada con glifos"] = {
441065,
},
["Avambrazos grabados con glifos"] = {
441066,
},
["[DNT] Cancel Stealth"] = {
441071,
},
["Imán de memoria"] = {
441075,
441078,
441095,
},
["Tambores intemporales"] = {
441076,
},
["Vial de cronoaventurero"] = {
441079,
},
["Estallido ácido"] = {
441080,
441083,
441084,
442111,
460782,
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
["Jarabe de poder de cronoaventurero"] = {
441108,
},
["Jarabe de salud de cronoaventurero"] = {
441109,
},
["Estrategias antiguas"] = {
441111,
},
["Comida para draco"] = {
441117,
1225965,
},
["Abezuca"] = {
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
["Trino de la cría satisfecha"] = {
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
["Rasguños"] = {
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
["Hoja invisible"] = {
441144,
441146,
459485,
},
["¿Abejas?"] = {
441148,
},
["Vale de Nostwin"] = {
441154,
1225967,
},
["Respuesta normal de Zeta-Zeta ZZ-01-47"] = {
441156,
},
["Respuesta brusca de Zeta-Zeta ZZ-01-47"] = {
441158,
},
["Respuesta bip bup de Zeta-Zeta ZZ-01-47"] = {
441159,
},
["Sabiduría de los tiempos"] = {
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
["Frenesí justo"] = {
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
["Batalla extendida"] = {
441212,
},
["Derramar bebida"] = {
441214,
},
["Aura pulsante"] = {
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
["¿Muestras gratis?"] = {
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
["Volador liviano"] = {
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
["Arpón de telarañas"] = {
441261,
},
["Boss Ping [DNT]"] = {
441262,
},
["Distracciones taimadas"] = {
441263,
},
["Desenfreno gigante"] = {
441264,
},
["Criatura de cueva"] = {
441267,
},
["Embozo estático"] = {
441269,
},
["Zap [DNT]"] = {
441271,
463861,
},
["Ataques sorpresivos"] = {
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
["11.0 Z2 - Max Level - Ch 3 - Q02 - Detection Grace Period"] = {
441309,
},
["Herida de desgarre"] = {
441314,
},
["Garras filosas"] = {
441315,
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
["Inn Chair Vehicle"] = {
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
["Cólera zumbadora"] = {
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
["Ataque parpadeante"] = {
441359,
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
["Aluvión liviano"] = {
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
["Asustado de la oscuridad"] = {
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
["Discreción profesional"] = {
441403,
},
["Sombracegado"] = {
441405,
},
["[DNT] Countdown Aura"] = {
441407,
},
["Disimulo a la orden"] = {
441415,
},
["Retoño mortal"] = {
441422,
},
["Phase Transition P2 -> P1"] = {
441427,
},
["Cubierta de nubes"] = {
441429,
441587,
},
["Aplicando feromonas"] = {
441431,
},
["Lote fallido"] = {
441434,
441496,
441501,
441505,
},
["Lanza luminosa"] = {
441435,
442124,
448053,
448054,
},
["Modo aracnofobia"] = {
441437,
},
["Taberna clandestina tecnóglota"] = {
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
1253952,
},
["Agarre de arma bendecida"] = {
441460,
443743,
447005,
},
["Banda de armadura retorcida"] = {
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
["Feralgénesis"] = {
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
["Aspiradora"] = {
441488,
},
["¡Fin de la historia!"] = {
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
["Cubiertos"] = {
441521,
},
["Invocar cubiertos"] = {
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
["Conjunto: Lealtad de los Lanza Negra"] = {
441539,
},
["Visión del archimago"] = {
441541,
},
["Destapar drenaje"] = {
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
["Extracción de drenaje completada"] = {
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
["Control de Remy"] = {
441563,
},
["Sobrecarga de cifrado"] = {
441573,
},
["Golpe sureki"] = {
441579,
441611,
441621,
},
["Aspiradora de aire"] = {
441580,
},
["Invocar a ZZ-01-47"] = {
441581,
441582,
441753,
441754,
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
["Remover aura de dios antiguo"] = {
441610,
},
["Vórtice de telarañas"] = {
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
["Dagran Holo - Motherlode Quest Accept"] = {
441632,
},
["[DNT]Ping Wife to Eat Husband"] = {
441637,
},
["Zarparrío recordado"] = {
441643,
449777,
},
["Ansia de sangre sobrenatural"] = {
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
["Delayed Self Screen Shake"] = {
441658,
},
["¿Magni?"] = {
441660,
},
["Granada de feromonas"] = {
441663,
},
["Vela atrapada por la red"] = {
441664,
},
["Baeny, el Barril"] = {
441665,
},
["Fuente de fuerza"] = {
441675,
},
["Plataforma de salto elekk"] = {
441677,
},
["Maestría de forma salvaje"] = {
441678,
441685,
441686,
441688,
},
["PH.El dios antiguo te odia"] = {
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
["Dagran Holo - Motherlode Quest Complete"] = {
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
["Cancelar Magni"] = {
441708,
},
["Dejar de controlar"] = {
441709,
},
["Miembro de expedición invocado"] = {
441713,
},
["Ritmo de la victoria"] = {
441714,
},
["Caída en red"] = {
441715,
},
["[DNT] Q6 Client Scene"] = {
441718,
},
["Cebo emboscador"] = {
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
["[DNT] 11.0 Z1 - Max Level - 15 - Teleport to Start"] = {
441734,
},
["Mina para tontos de dinamita"] = {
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
["Trampa de rana petrocalma"] = {
441756,
441761,
},
["[DNT] Pass Damage"] = {
441758,
470510,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - Defunct Golem Interact"] = {
441768,
},
["Haz de mantenimiento"] = {
441770,
441864,
442748,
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
["Hebras de realidad"] = {
441780,
441782,
445510,
},
["Hoja socavadora"] = {
441786,
},
["Embestida subterránea"] = {
441790,
442084,
451328,
},
["Erupción subterránea"] = {
441791,
456171,
456172,
460360,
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
["Pterrordáctilo ámbar"] = {
441794,
},
["Velo de feromona"] = {
441795,
442178,
442185,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 - Final Wave Ready"] = {
441797,
},
["Explosivos de las sombras"] = {
441803,
},
["Reliquia de sombras"] = {
441805,
},
["Sombrero duro"] = {
441807,
},
["Herida atroz"] = {
441809,
441812,
451177,
},
["Accidente con piqueta"] = {
441813,
},
["Agresión brutal"] = {
441814,
441817,
},
["Recinto de sombras"] = {
441820,
},
["Golpes asesinos"] = {
441824,
441825,
441827,
},
["Play Conversation [DNT]"] = {
441826,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 - Final Wave Ready"] = {
441828,
},
["Heridas agravadas"] = {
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
["Garras desenfrenadas"] = {
441835,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 - Final Wave Ready"] = {
441836,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 - Final Wave Ready"] = {
441837,
},
["Silla de playa colorida"] = {
441839,
},
["Fuerza bestial"] = {
441841,
},
["Resistencia de la manada"] = {
441844,
},
["Apuntar al corazón"] = {
441845,
458724,
},
["Destrozar a los poderosos"] = {
441846,
},
["Moldeando"] = {
441849,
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
["Marca a ZZ para que busque la batería."] = {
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
["Marca a la batería para que explote."] = {
441889,
},
["Explosión de batería"] = {
441890,
},
["Haz de telaraña"] = {
441891,
451034,
453981,
457711,
464226,
},
["Nerubian Web Mine Hanging Long"] = {
441892,
},
["¡Marchítate!"] = {
441894,
},
["[DNT] Whiskerlash Skull Hat"] = {
441898,
},
["Bomba de hidromiel cinéreo"] = {
441906,
441925,
442053,
},
["Aplastado por piedras"] = {
441926,
},
["Come comida"] = {
441949,
},
["Liberar comida"] = {
441950,
},
["Disfraz oculto"] = {
441952,
},
["Atrapar mariposas"] = {
441953,
},
["Mariposeas revoloteadoras"] = {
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
["Seda atrapante"] = {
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
["Anomalía arcana"] = {
441959,
452865,
1227776,
},
["Frasco de chispinsectos"] = {
441962,
442094,
442099,
442101,
442106,
},
["Habilidad de pacto"] = {
441963,
},
["Técnicas antiguas"] = {
441965,
},
["Salvajismo antiguo"] = {
441967,
},
["Presteza antigua"] = {
441968,
},
["Ofensiva: Rompetierras"] = {
441970,
},
["Ofensiva: Remolino de fuego"] = {
441971,
},
["Ofensiva: Escudo sagrado"] = {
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
["Ofensiva: Bomba estelar"] = {
441976,
},
["Hambre ancestral"] = {
441977,
1233463,
1233464,
1233466,
},
["Ofensiva: Caballa canalla"] = {
441978,
},
["Utilidad: Abrojos explosivos"] = {
441979,
},
["Utilidad: Fundirse en las sombras"] = {
441980,
},
["Maniobras ancestrales"] = {
441981,
},
["Utilidad: Forma feérica"] = {
441982,
},
["Utilidad: Cadenas del cazador"] = {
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
["Conjunto: Máscara de Lukou"] = {
441987,
},
["Conjunto: Máscara de Kevo ya Siti"] = {
441988,
},
["[DNT] Drain Cosmetic Phase"] = {
441989,
},
["Una luz en la oscuridad"] = {
441991,
},
["Acceso al laboratorio"] = {
441992,
},
["Maintain Pheromone Aura [DNT]"] = {
441993,
},
["Utilidad: Trampa de acero"] = {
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
["Detectar ilusiones"] = {
442036,
},
["Crisálida tejida"] = {
442039,
442040,
442303,
442305,
442323,
},
["Mejunje inestable: letargo"] = {
442044,
},
["Aplastar ilusiones"] = {
442046,
444095,
},
["[DNT] Splash Visual"] = {
442051,
},
["Corteférreo hendiente"] = {
442052,
},
["Objeto: Tiempo embotellado"] = {
442057,
},
["Objeto: Tonel volado"] = {
442070,
},
["Objeto: Gallinero"] = {
442071,
},
["Objeto: Lanzador de gravedad gnómico"] = {
442072,
},
["Objeto: Cohetes de pegamento goblin"] = {
442073,
},
["Objeto: Andanada de Pata de Barril"] = {
442074,
},
["Objeto: Meca-jarly"] = {
442075,
},
["Objeto: Bocadillos para loro"] = {
442076,
},
["¡Pedido listo!"] = {
442077,
442078,
442079,
},
["Objeto: Cofre alterado"] = {
442080,
},
["Objeto: Bomba de humo"] = {
442081,
},
["Objeto: Balandra antitormentas"] = {
442082,
},
["Objeto: Muñeco de nieve extraño"] = {
442083,
},
["Objeto: La emboscada"] = {
442085,
},
["Aparecer trozos de mena"] = {
442086,
442087,
442088,
442089,
442090,
442091,
},
["Fragmento recogido"] = {
442093,
},
["Torrente acuoso"] = {
442095,
442098,
442100,
1272335,
1272336,
1280112,
1282742,
1291261,
},
["Liberación de esencia de vida"] = {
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
["Muerte de las sombras"] = {
442114,
442115,
},
["Espumosa"] = {
442117,
442122,
},
["Excavación demasiado alta"] = {
442118,
442165,
},
["[DNT] Awakening The Machine End/Teleport/Failstate"] = {
442120,
},
["Reportándose"] = {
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
["[JR]Esfera de Vacío"] = {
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
["Oscurecimiento profundo"] = {
442169,
},
["Honrar terráneo inerte"] = {
442170,
},
["Extracción elemental"] = {
442171,
},
["Ceguera por la luz"] = {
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
["Cielos bajo amenaza"] = {
442187,
},
["[DNT]Cancel Husband Nerubian Summon"] = {
442195,
},
["¡No hay moros en la costa!"] = {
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
["Red reactiva"] = {
442208,
442228,
442229,
442230,
442231,
442232,
442234,
},
["¡Volarán!"] = {
442209,
},
["Ataduras de seda"] = {
442210,
},
["[DNT] Player Mounts Shraubendre - 12"] = {
442220,
},
["Estallido desesperado"] = {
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
["Pavor en cascada"] = {
442248,
442269,
442270,
442271,
},
["Invocar mago de redes"] = {
442249,
1283246,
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
["Energía en 100"] = {
442262,
1311506,
},
["Mutación: Acelerada"] = {
442263,
458207,
},
["Despawn Me (DNT)"] = {
442265,
},
["Erupción de hongos mineros"] = {
442266,
442273,
442279,
},
["Ansia de sangre de contaminador"] = {
442267,
},
["Sangre contaminada"] = {
442268,
1284471,
1284483,
1284484,
},
["Ataque contaminante"] = {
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
["Recubrimiento corrupto"] = {
442285,
},
["[DNT]Coast is Clear Kill Credit"] = {
442286,
},
["Ascended Flurry"] = {
442287,
},
["Test Weapon Sheathing"] = {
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
["Envuelto en telaraña"] = {
442304,
442309,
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
["Explorar Desfiladero Tembloroso"] = {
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
["[DNT] 11.0 Z1 - Max Level - Stormriders Assessed"] = {
442317,
},
["Solo una historia"] = {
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
["Refinar mena de garraférrea |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442332,
},
["Refinar mena de garraférrea |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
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
["Iniciar Islas Dragón"] = {
442340,
},
["[DNT]Ping Guardian Klaskin to Despawn"] = {
442341,
},
["Iniciar Cavernas Zaralek y fallas temporales"] = {
442342,
},
["Iniciar Sueño esmeralda"] = {
442343,
},
["[DNT]Ping Snack Klaskin to Teleport"] = {
442344,
},
["[DNT] Hearing Whispers"] = {
442346,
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
["Traje de meca de la Bóveda de Piedra"] = {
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
["Invocación de Elmo Semillón"] = {
442368,
442370,
},
["Baluarte del relámpago"] = {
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
442413,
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
["Lanzamiento de Destello estelar"] = {
442388,
},
["Destello estelar"] = {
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
["Don de la Emisaria"] = {
442408,
},
["Lanza de tejido de hierro"] = {
442418,
},
["Sabueso oscuro"] = {
442419,
},
["[DNT] Player Tracker - Teammate In Storm"] = {
442420,
},
["¡Cálmate!"] = {
442427,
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
["Sorpresa de Festival de Invierno"] = {
442433,
},
["Arconte de la tormenta"] = {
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
["Caja de pateables"] = {
442444,
},
["Compañero del abismo"] = {
442446,
},
["KC: Helped Small [DNT]"] = {
442447,
},
["Jaula de madeja lúgubre"] = {
442453,
442455,
442457,
442493,
450754,
},
["Mano de Plata Cuernopiedra"] = {
442454,
},
["[DNT] Lightning Absorb"] = {
442458,
},
["Poder de sangre negra"] = {
442464,
},
["Deflagración de las sombras"] = {
442465,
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
["KC: Helped Large [DNT]"] = {
442481,
},
["Resguardando hilos"] = {
442489,
},
["Hoja incisiva"] = {
442492,
},
["[DNT]Trash RP Fear"] = {
442496,
},
["Enfrentamiento intenso"] = {
442497,
},
["Cruel [DNT]"] = {
442499,
442500,
},
["Cargaférrea tejida"] = {
442501,
442510,
},
["Hambre de espada de guerra"] = {
442502,
442503,
442507,
463765,
},
["Limpieza de terráneos musgosos"] = {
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
["Iluminación resplandeciente"] = {
442529,
},
["Llama ardiente"] = {
442533,
442534,
},
["Explosión de madeja lúgubre"] = {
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
["Sombras corruptas"] = {
442553,
},
["Resplandor luminoso"] = {
442564,
},
["Quitina penumbrosa"] = {
442566,
},
["Cuero tormentoso"] = {
442567,
},
["Convo Launcher - Midpoint [DNT]"] = {
442568,
},
["Caparazón de día sombrío"] = {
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
["Fingir muerte (sentado + arma en mano)"] = {
442588,
},
["Cera de abeja"] = {
442589,
},
["Storm Energy [DNT]"] = {
442590,
442591,
},
["Desenmarañar madeja lúgubre"] = {
442596,
},
["Sello reinante"] = {
442602,
},
["Teleport and sound Only [DNT]"] = {
442610,
},
["Despertar sentidos"] = {
442614,
},
["Revelar feromonas"] = {
442618,
},
["Marca del atracador"] = {
442624,
442679,
},
["Afilador habilidoso"] = {
442626,
1226060,
},
["Afilador maestro"] = {
442630,
1226061,
},
["Hemorragia proyectada"] = {
442631,
442635,
442656,
442987,
445936,
454848,
464223,
},
["Tallador habilidoso"] = {
442637,
},
["Trinchante experto"] = {
442639,
},
["Tallador maestro"] = {
442640,
},
["Sorpresa de enjambre"] = {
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
["Cebo de lobina de río serena"] = {
442645,
451525,
},
["Cebo de lucio dórnico"] = {
442646,
451526,
},
["Cebo de pez martillo de Arathor"] = {
442647,
451527,
},
["Cebo de buscapescadores atroz"] = {
442648,
451528,
},
["Infusión: Cristal"] = {
442649,
},
["Infusión: Esporas"] = {
442650,
},
["Infusión: Retorcimiento"] = {
442651,
},
["Cebo para criatura esquiva"] = {
442652,
442680,
},
["Aroma de cebo de bestias"] = {
442654,
442807,
},
["Cebo de bestia suprema"] = {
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
["Cola para ¡Abajo la muralla!"] = {
442667,
442668,
},
["Cola para Muelle Aguaturbia"] = {
442669,
},
["Cola para Asalto a Shaol'mara"] = {
442670,
},
["Cola para Asalto a Zeb'tula"] = {
442671,
},
["Cola para ¡Hacia los cielos!"] = {
442672,
442673,
},
["Cola para La Caída de Shan Bu"] = {
442674,
442675,
},
["Cola para Los Tesoros del Rey del Trueno"] = {
442676,
},
["Mole Target [DNT]"] = {
442677,
},
["Marker Guide [DNT]"] = {
442681,
},
["Tácticas aldrachi"] = {
442683,
},
["Infusión retorcida"] = {
442684,
},
["Esporafundido"] = {
442685,
},
["Pasión por la lucha"] = {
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
["AlleriaVoid"] = {
442707,
},
["¡Nada de visitantes!"] = {
442709,
},
["11.0 Z2 - Max Level - Ch 3 - Q11 - No Visitors Kick Back"] = {
442712,
},
["Q06 Cancel [DNT]"] = {
442713,
},
["Ejército en uno"] = {
442714,
},
["Cola para El Ingrediente Secreto"] = {
442716,
},
["Cola para La hora de los fideos"] = {
442717,
},
["Furia de los aldrachi"] = {
442718,
444806,
},
["Restablecer equilibrio"] = {
442719,
},
["Nacimiento de gusano voraz"] = {
442721,
442722,
},
["Explosión de horno"] = {
442725,
469815,
},
["Nacimiento de parásito de sangre"] = {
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
["Cesta de huevos salvajeznos"] = {
442741,
},
["Entrenamiento del templo"] = {
442743,
},
["¡Bocadillo energizante!"] = {
442746,
442751,
},
["Conjunto: Conocimiento de educador cardenal"] = {
442753,
},
["Conjunto: Conocimiento de educador lila"] = {
442754,
},
["Conjunto: Conocimiento de educador frondoso"] = {
442755,
},
["Conjunto: Conocimiento de educador de cobalto"] = {
442756,
},
["Conjunto: Conocimiento de educador de medianoche"] = {
442757,
},
["Conjunto: Ropa cotidiana arenosa"] = {
442758,
},
["Conjunto: Ropa cotidiana bermellón"] = {
442759,
},
["Conjunto: Ropa cotidiana terrenal"] = {
442760,
},
["Conjunto: Ropa cotidiana umbría"] = {
442761,
},
["Conjunto: Ropa cotidiana gris pardo"] = {
442762,
},
["Conjunto: Elegancia de parroquiano bermellón"] = {
442763,
},
["Conjunto: Elegancia de parroquiano real"] = {
442764,
},
["Conjunto: Elegancia de parroquiano glauco"] = {
442765,
},
["Conjunto: Elegancia de parroquiano celestial"] = {
442766,
},
["Conjunto: Elegancia de parroquiano de la corte"] = {
442767,
},
["Conjunto: Abalorios de vendedor ambulante versátil"] = {
442768,
},
["Conjunto: Abalorios de vendedor ambulante arcano"] = {
442769,
},
["Conjunto: Abalorios de vendedor ambulante curioso"] = {
442770,
},
["Conjunto: Abalorios de vendedor ambulante peculiar"] = {
442771,
},
["Conjunto: Abalorios de vendedor ambulante velado"] = {
442772,
},
["Conjunto: Uniforme caqui de trabajador tenaz"] = {
442773,
},
["Conjunto: Uniforme ocre de trabajador tenaz"] = {
442774,
},
["Conjunto: Uniforme borgoña de trabajador tenaz"] = {
442775,
},
["Conjunto: Uniforme beige de trabajador tenaz"] = {
442776,
},
["Conjunto: Uniforme azul marino de trabajador tenaz"] = {
442777,
},
["Conjunto: Talento de artesano formado"] = {
442778,
},
["Conjunto: Talento de artesano tejido"] = {
442779,
},
["Conjunto: Talento de artesano conjurado"] = {
442780,
},
["Conjunto: Talento de artesano manchado"] = {
442781,
},
["Conjunto: Talento de artesano tiznado"] = {
442782,
},
["Conjunto: Orientación de cartógrafo azafrán"] = {
442783,
},
["Conjunto: Orientación de cartógrafo oceánico"] = {
442784,
},
["Conjunto: Orientación de cartógrafo carmesí"] = {
442785,
},
["Conjunto: Orientación de cartógrafo profundo"] = {
442786,
},
["Conjunto: Orientación de cartógrafo musgoso"] = {
442787,
},
["11.0 Z2 - Ch 3 - Q11 - Boss - 2. Hold"] = {
442791,
},
["Emblema de terráneo estimado"] = {
442792,
443238,
},
["Desborde sanguinario"] = {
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
["11.0 Z2 - Ch 3 - Q11 - Boss - 1. Hold"] = {
442805,
},
["Presa herida"] = {
442806,
442808,
474339,
},
["Ofensiva: Arconte de la tormenta"] = {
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
["Plantar semilla de Khaz Algar esporafundida"] = {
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
["Teletransporte: Priorato de la Llama Sagrada"] = {
442923,
},
["Teletransporte: El Corvento."] = {
442925,
},
["Teletransporte: La Bóveda de Piedra"] = {
442926,
},
["Teletransporte: Ciudad de los Hilos"] = {
442927,
},
["Teletransporte: Ara-Kara, Ciudad de los Ecos"] = {
442929,
},
["Teletransporte: Grieta Llama Oscura"] = {
442930,
},
["Teletransporte: El Rompealbas"] = {
442931,
},
["Teletransporte: Hidromielería Cinérea."] = {
442932,
},
["Establecer mapa de piedra angular: Priorato de la Llama Sagrada"] = {
442933,
},
["Establecer mapa de piedra angular: El Corvento"] = {
442934,
},
["Establecer mapa de piedra angular: La Bóveda de Piedra"] = {
442935,
},
["Establecer mapa de piedra angular: Ciudad de los Hilos"] = {
442936,
},
["11.0 Z2 - Max Level - Climax - PERSONAL - War Golem Awaken"] = {
442937,
},
["Establecer mapa de piedra angular: Ara-Kara, Ciudad de los Ecos"] = {
442938,
},
["Establecer mapa de piedra angular: Grieta Llama Oscura"] = {
442939,
},
["Establecer mapa de piedra angular: El Rompealbas"] = {
442940,
},
["Establecer mapa de piedra angular: Hidromielería Cinérea"] = {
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
["Falange del General"] = {
442982,
442999,
443026,
},
["Astucia del Visir"] = {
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
["Enjambre desenfrenado"] = {
442994,
443063,
443064,
},
["Invocar memoria"] = {
442997,
},
["Ráfaga de madeja lúgubre"] = {
442998,
450675,
},
["Descarga de telarañas tóxicas"] = {
443001,
456868,
},
["Faerin Combat Name Override [DNT]"] = {
443008,
},
["Faerin Override Force Reaction (DNT)"] = {
443009,
},
["Cronoestabilizando"] = {
443010,
443096,
1241269,
},
["Hilo"] = {
443011,
},
["Pasar la atemporalidad juntos"] = {
443013,
443025,
},
["Vaina fúngica ardiente"] = {
443018,
},
["Tornado hilohierro"] = {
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
["Embate transposicionador"] = {
443052,
},
["Embate depredador"] = {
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
["Erupción de púas"] = {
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
["Pozo de llamas"] = {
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
["Arrastrar huevo de oro"] = {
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
["Micelio torcido radiante"] = {
443109,
},
["Arremetida de carnero"] = {
443114,
443185,
},
["Ram Charge"] = {
443115,
},
["Arremetida de alce"] = {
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
["Mandato de la Reina Loca"] = {
443128,
},
["Utilería de \"derrota\""] = {
443129,
},
["Sin magnaflama"] = {
443131,
},
["[DNT] See Bonus Objective"] = {
443132,
},
["Pistola automática"] = {
443133,
},
["Autocohete"] = {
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
["Pulso envolvente"] = {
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
["Invocar bebé grinch"] = {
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
["Desbloquear yeti de globo de nieve"] = {
443161,
},
["Desbloquear muñeco de nieve diminuto"] = {
443164,
},
["Desbloquear bebé grinch"] = {
443165,
},
["Disipar forma"] = {
443166,
},
["Desenhebrar hilo"] = {
443167,
},
["Apetito oscuro"] = {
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
["Volver"] = {
443183,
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
["Ajuste de equipo"] = {
443219,
},
["Espabilar corrupción"] = {
443222,
},
["¡Saluden a la llama!"] = {
443231,
},
["Ungüento gelatinoso"] = {
443241,
443269,
443310,
},
["Elixir turbio"] = {
443242,
443268,
443271,
},
["Poción maloliente"] = {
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
["Golpes profanos"] = {
443246,
443247,
},
["Prepare and Port"] = {
443249,
443251,
},
["Preparar y transferir"] = {
443250,
443252,
445903,
454035,
454036,
454038,
454039,
454520,
},
["Vuelo de la Grulla Roja"] = {
443255,
443263,
443272,
443611,
443614,
457459,
},
["Don del titán"] = {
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
["Invoca a Dander"] = {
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
["Golpe umbrío"] = {
443292,
},
["Corazón de la Dragona de Jade"] = {
443294,
443421,
443424,
443506,
443616,
456368,
1238904,
},
["Corredor sonámbulo"] = {
443301,
457026,
},
["Skardyn Jump [DNT]"] = {
443313,
454664,
},
["Peligro para trepadores"] = {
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
["Municiones de nave de guerra"] = {
443326,
},
["Lanzar municiones"] = {
443327,
},
["[DNT] Cancel Sleep"] = {
443332,
},
["Teleport Outside (DNT)"] = {
443335,
},
["Pluma cargada de corventoso"] = {
443337,
448892,
460469,
},
["[DNT]Trash RP Sleep"] = {
443339,
},
["Enjambre skardyn - Aterrizaje de carga de salto"] = {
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
["[JR]Aturdimiento JR basura"] = {
443372,
},
["Faerin Vertex Alpha 0 [DNT]"] = {
443373,
},
["Tejesinos"] = {
443374,
443568,
1219422,
1240695,
},
["Aprender transfiguración: tabardo de amo del saqueo"] = {
443375,
},
["Aprender transfiguración: parche para ojo de amo del saqueo"] = {
443376,
},
["[DNT]Trash RP Cocoon"] = {
443377,
},
["Sigilo de la concordancia algari"] = {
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
["Jarra de hidromiel cinéreo"] = {
443381,
446648,
446866,
450493,
450502,
450610,
},
["Aguja sinotejida"] = {
443384,
},
["Salpicadura de penumbra"] = {
443386,
443390,
443391,
443396,
},
["Zumbador de miel voraz"] = {
443387,
448903,
448904,
448909,
450038,
456830,
469579,
},
["Locus de poder"] = {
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
["Materializador de cerveza sinérgico"] = {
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
["Torre oscura EeTR"] = {
443400,
443406,
},
["Esquirla de Skarmorak"] = {
443407,
443409,
449799,
},
["Lanzador engránaran"] = {
443411,
449842,
},
["Sinfonía del desguazador cantor"] = {
443414,
450002,
},
["Crecimiento del portavoz mayor"] = {
443415,
450921,
450922,
451247,
462035,
},
["Elemental remanente"] = {
443418,
},
["Transportando carrete de telaraña"] = {
443419,
},
["Comunidad antigua"] = {
443423,
},
["Impulso del caminaespíritus"] = {
443425,
},
["Vínculo de seda"] = {
443430,
443431,
443432,
},
["Pensamientos retorcidos"] = {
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
["Llamado final"] = {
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
["Presteza ancestral"] = {
443454,
448861,
448866,
},
["Plegaria de furia purgada"] = {
443455,
},
["Plegaria de orgullo purgado"] = {
443456,
},
["Plegaria de odio purgado"] = {
443457,
},
["Girocóptero destacado"] = {
443466,
},
["[DNT] Oil well go dark"] = {
443470,
},
["flag quest test"] = {
443474,
},
["[DNT] Korgran CDI change"] = {
443476,
},
["Fingir muerte permanente (charco de sangre + flechas)"] = {
443479,
},
["Suicidio paulatino"] = {
443480,
443481,
},
["Plegaria de violencia purgada"] = {
443483,
},
["[DNT] Summon - South"] = {
443484,
},
["[DNT] Maintain Summons - South"] = {
443485,
},
["Ciclo de la muerte"] = {
443488,
1290864,
},
["[DNT] Safety Teleport"] = {
443489,
},
["[DNT] Q01 - Accept Cover Spell"] = {
443490,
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
["Llamaeterna 7000"] = {
443512,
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
["Silbato de conductor de velas"] = {
443525,
450416,
450458,
450459,
450460,
},
["Cera grabada con llamarakon"] = {
443527,
},
["Buril del Rey Vela"] = {
443529,
451808,
451856,
462044,
},
["Remanente de oscuridad"] = {
443530,
451602,
},
["Luz reforzada"] = {
443531,
},
["Tomo de devoción de la Luz"] = {
443533,
443535,
450674,
},
["Cristal luminoso llameante"] = {
443536,
450916,
450930,
},
["Piedra del pacto del Vacío"] = {
443537,
450962,
},
["Cristal de potenciamiento de Anub'ikkaj"] = {
443538,
},
["Campanada de Mereldar"] = {
443539,
450551,
450561,
450641,
},
["Sacocría ara-kara"] = {
443541,
},
["[DNT] Summon - East"] = {
443542,
},
["[DNT] Maintain Summons - East"] = {
443543,
},
["Módulo refractor de agresión"] = {
443544,
451779,
},
["Glándula de Enjambre implacable"] = {
443545,
},
["[DNT] Summon - North"] = {
443547,
},
["[DNT] Maintain Summons - North"] = {
443548,
},
["Edicto del cosechador"] = {
443549,
451055,
451991,
},
["Oración opresiva"] = {
443552,
451015,
},
["Repulsión de Arremetida de alce"] = {
443553,
},
["Instrumentos de colmillos gemelos"] = {
443556,
450044,
450157,
450204,
},
["Coaglam viscoso"] = {
443557,
},
["Membrana coagulada"] = {
443558,
},
["Creación con cirros"] = {
443559,
452368,
452371,
},
["Transportando jeringa sospechosa"] = {
443561,
},
["Transportando tijeras de costura"] = {
443562,
},
["Liberación de acaróxidos"] = {
443563,
},
["Muerte dolorosa"] = {
443564,
},
["Presteza de Chi-Ji"] = {
443566,
443569,
},
["Farol vinculado a la piedra"] = {
443570,
453265,
},
["Brújula interior"] = {
443571,
},
["Estilo del buey"] = {
443574,
455068,
455071,
},
["Estilo de la dragona"] = {
443576,
},
["Entretejer destino"] = {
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
["Verter toxina"] = {
443583,
},
["Dolor predestinado"] = {
443585,
},
["Unidad interior"] = {
443589,
443591,
443592,
},
["Disfraz de elemental de agua"] = {
443597,
},
["Ira incontrolable"] = {
443598,
},
["Arrojar jarabe paralizador"] = {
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
["Vómito repugnante"] = {
443612,
444363,
459801,
463968,
},
["Dornogal Portal Cosmetic [DNT]"] = {
443618,
},
["Disfraz de bruto militar"] = {
443619,
461974,
},
["Muerte fingida"] = {
443622,
},
["Disfraz de civil de Dornogal"] = {
443624,
461975,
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
["Fuego titánico"] = {
443644,
444899,
},
["Fuego titánico - Inicio"] = {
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
["Estallido de infestación penumbrosa"] = {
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
["Dragonblight - Sseratus Scenario Aura"] = {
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
["Mitones expertos de espeleólogo"] = {
443697,
},
["Sombrero experto de espeleólogo"] = {
443698,
},
["Pantalones expertos de espeleólogo"] = {
443699,
},
["Sobrehombros expertos de espeleólogo"] = {
443700,
},
["Fajín experto de espeleólogo"] = {
443701,
},
["Braciles de cuero de espeleólogo"] = {
443702,
},
["Camisote de quitina de rastreador"] = {
443703,
},
["Galochas de quitina de rastreador"] = {
443704,
},
["Manoplas endurecidas de rastreador"] = {
443705,
},
["Protector de cabeza endurecido de rastreador"] = {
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
["Puños de quitina de rastreador"] = {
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
["Prole de penumbra"] = {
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
["Astilla de escarcha"] = {
443722,
},
["Tesoro secreto"] = {
443732,
},
["Brasa unificadora"] = {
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
["11.0 Llevar cajones - Arathi"] = {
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
["Oleada suprarrenal"] = {
443762,
446108,
455571,
},
["Astilla arcana"] = {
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
["Furia del corventoso"] = {
443773,
449440,
449441,
},
["Tormenta de astillas"] = {
443783,
1247908,
},
["Recolectando bendición"] = {
443791,
},
["Sin terminar"] = {
443792,
},
["Fallo de consola"] = {
443799,
443800,
443802,
},
["[DNT] Summon Niffen"] = {
443805,
},
["Esporas fúngicas"] = {
443808,
1271141,
1271145,
1271146,
1271147,
1271149,
},
["Descarga de recuerdos"] = {
443810,
443811,
445955,
445957,
},
["Nutrición de Freya"] = {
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
["Oscuridad hambrienta"] = {
443831,
443833,
443842,
445980,
451409,
451411,
451412,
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
["Tormentas abrasadoras"] = {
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
["Emanaciones sofocantes"] = {
443850,
443851,
443852,
},
["Nutrido recientemente"] = {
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
["¡¿Qué me golpeó?!"] = {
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
["Astillas de metal"] = {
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
},
["Garrote de tejido de hierro"] = {
443924,
443926,
},
["[DNT] Disable Player Auto Attack"] = {
443927,
},
["[DNT] Player Idle Anim Replacement"] = {
443928,
},
["Escarabajos rastreadores"] = {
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
["Cubremuñecas de plumas de cuervo"] = {
443949,
},
["Garfas de trueno turbador"] = {
443950,
},
["Jubón de frente de tormenta desgastado"] = {
443951,
},
["Soul Burst [DNT]"] = {
443955,
},
["Hebilla de abeja laboriosa"] = {
443958,
},
["Voladoras de pelo reforzadas"] = {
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
["Trazador de niebla"] = {
443970,
},
["Toxina congelasangre"] = {
443978,
443981,
445974,
},
["Miel iracunda"] = {
443983,
},
["Sobre arcano"] = {
443985,
},
["Summon: Disc [DNT]"] = {
443987,
},
["Tejido de telaraña"] = {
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
["Campeón del jinete"] = {
444005,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Teleport to HIllside (2s Delay) [DNT]"] = {
444007,
},
["Sobre un caballo más bayo"] = {
444008,
444932,
444936,
445163,
448936,
455044,
},
["Carga mortal"] = {
444010,
444347,
461461,
},
["[DNT] Normal Phase"] = {
444013,
444014,
},
["Chest Blocker [DNT]"] = {
444015,
},
["Suministrar suero antiparalizante"] = {
444021,
451574,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - South"] = {
444026,
},
["Cosecha en las nubes"] = {
444027,
},
["[DNT] Cloud Farming Credit"] = {
444028,
},
["Llama maligna"] = {
444031,
},
["[DNT] Aggro Puppets"] = {
444032,
},
["Hambruna de Melenablanca"] = {
444033,
},
["Sed voraz"] = {
444037,
},
["Apocalipsis inmediato"] = {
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
["Contrato de la parca del Vacío"] = {
444067,
448621,
448643,
},
["Avambrazos de oscuridad profunda"] = {
444068,
},
["Furia de los jinetes"] = {
444069,
},
["Broche de oleada suprarrenal"] = {
444070,
},
["Botas de pesca de la Llama unificadora"] = {
444071,
},
["Mandiletes santificados de portantorchas"] = {
444073,
},
["Ayuda de los jinetes"] = {
444074,
},
["Pellejo con lomo de caparazón"] = {
444075,
},
["Pellejo de cristal imbuido"] = {
444076,
},
["Pellejo retorcido"] = {
444077,
},
["Pellejo cubierto de esporas"] = {
444078,
},
["Pellejo con infusión Ley"] = {
444079,
},
["[DNT] King Mosh Scenario Marker"] = {
444080,
},
["Pacto del apocalipsis"] = {
444083,
444726,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - East"] = {
444084,
},
["Banda de armadura quitinosa"] = {
444086,
},
["Cubierta de arma tocada por la tormenta"] = {
444087,
},
["Dragonblight - Rescue Tadpoles - Scenario Aura [DNT]"] = {
444092,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - North"] = {
444093,
},
["Granizo cáustico"] = {
444094,
456762,
456841,
456853,
},
["Furia helada de Aterratrols"] = {
444097,
444834,
},
["Amenaza de jurafauces"] = {
444099,
},
["Sublevación fúngica"] = {
444100,
},
["Refuerzo para armadura lazotormenta"] = {
444102,
},
["Refuerzo para armadura del defensor"] = {
444103,
},
["Refuerzo para armadura de doble capa"] = {
444104,
},
["Gorro del boticario"] = {
444105,
},
["Sombrero del alquimista nerubiano"] = {
444106,
},
["Mandil de herrero"] = {
444107,
},
["Mandil de maestro de forja terráneo"] = {
444108,
},
["Guantes del herrero de la chatarra"] = {
444110,
},
["Guanteletes del amo de la chatarra cargado"] = {
444111,
},
["Canasta de jardinería"] = {
444112,
},
["Mochila de herbalista lazopétreo"] = {
444113,
},
["Mandil del tallador de gemas"] = {
444114,
},
["Cobertor de joyero terráneo"] = {
444115,
},
["Protector de moldeacueros"] = {
444116,
},
["Guardapolvo de peletero arathi"] = {
444117,
},
["Mochila de buscacueros"] = {
444118,
447888,
456864,
},
["Mochila de rastreador profundo"] = {
444119,
},
["Gorro de buscacueros"] = {
444120,
},
["Gorro de rastreador profundo"] = {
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
["Hoja de distorsión de la parca del Vacío"] = {
444135,
},
["[DNT] King Gordok Scenario Marker"] = {
444138,
},
["Tiempos de la carrera: Deriva de Dornogal"] = {
444141,
},
["Tiempos de la carrera: Sondeo de Vigía de la Tormenta"] = {
444142,
},
["Tiempos de la carrera: Circunvalación de la Cuenca"] = {
444143,
},
["Tiempos de la carrera: Los Caminos del Bosque"] = {
444144,
},
["Detonación descontrolada"] = {
444145,
444173,
444175,
},
["Tiempos de la carrera: Tramos de Tronatesta"] = {
444146,
},
["Tiempos de la carrera: Curvas de Menas Rocosas"] = {
444147,
},
["Tiempos de la carrera: Vetas de las Vías Terráneas"] = {
444148,
},
["Tiempos de la carrera: Marcha de las Minas Resonantes"] = {
444149,
},
["Tiempos de la carrera: Trecho Chirriante"] = {
444150,
},
["Tiempos de la carrera: Curso del Río Catarata"] = {
444151,
},
["Tiempos de la carrera: Tornantes de Taelloch"] = {
444152,
},
["Tormenta de peste"] = {
444153,
444160,
444172,
444174,
444177,
444180,
},
["Tiempos de la carrera: Paseo de Punto de Oportunidad"] = {
444154,
},
["Tiempos de la carrera: Desvío de Dunelle"] = {
444155,
},
["Tiempos de la carrera: Travesía de Tenir"] = {
444156,
},
["Tiempos de la carrera: Descenso de Baluarte de la Luz"] = {
444157,
},
["Tiempos de la carrera: Eslalon de Petrocalmo"] = {
444158,
},
["Tiempos de la carrera: Meandro de Mereldar"] = {
444159,
},
["Tiempos de la carrera: Aventura de Velhan"] = {
444161,
},
["Tiempos de la carrera: Enredo de Ciudad de los Hilos"] = {
444162,
},
["Tiempos de la carrera: Salto a las Profundidades Dementes"] = {
444163,
},
["Tiempos de la carrera: El Ala de la Tejedora"] = {
444164,
},
["Instrumentos crueles de Ky'veza"] = {
444166,
},
["Tiempos de la carrera: Ráfaga de Rak-Ahat"] = {
444167,
},
["Tiempos de la carrera: Zambullida en la Fosa"] = {
444168,
},
["Tiempos de la carrera: Fuga en Fuerte del Asedio"] = {
444169,
},
["Aparición de caparapincho voraz"] = {
444170,
444179,
},
["Llama ambulante"] = {
444176,
},
["Molienda de Khaz Algar"] = {
444181,
},
["Tratado algari sobre herboristería"] = {
444182,
},
["Tratado algari sobre minería"] = {
444183,
},
["Tratado algari sobre herrería"] = {
444184,
},
["Tratado algari sobre peletería"] = {
444185,
},
["Tratado algari sobre sastrería"] = {
444186,
},
["Tratado algari sobre alquimia"] = {
444187,
},
["Tratado algari sobre encantamiento"] = {
444188,
},
["Tratado algari sobre joyería"] = {
444189,
},
["Floresta codificada"] = {
444190,
},
["Clave infinita"] = {
444191,
},
["Sigilo Luna Negra: Ascensión"] = {
444192,
},
["Sigilo Luna Negra: Radiancia"] = {
444193,
},
["Sigilo Luna Negra: Simbiosis"] = {
444194,
},
["Sigilo Luna Negra: Vivacidad"] = {
444195,
},
["Antorcha del inquisidor"] = {
444196,
},
["Antorcha del vagabundo"] = {
444197,
},
["Bastón delicado del vagabundo"] = {
444198,
},
["Bordón destinado del vagabundo"] = {
444199,
},
["Muleta de inquisidor"] = {
444200,
},
["Bordón del inquisidor"] = {
444201,
},
["Runa vantus: Palacio Nerub-ar"] = {
444203,
457609,
458642,
458667,
458668,
458674,
458694,
},
["Pluma de escriba ligera"] = {
444204,
},
["Pluma de lengua de plata"] = {
444205,
},
["Vara mezcladora de alquimista impaciente"] = {
444206,
},
["Vara mezcladora de alquimista paciente"] = {
444207,
},
["Rodillo quemado"] = {
444208,
},
["Rodillo con inscripciones"] = {
444209,
},
["Misiva algari de la aurora"] = {
444210,
},
["Misiva algari de la llama febril"] = {
444211,
},
["Misiva algari del fuego rápido"] = {
444212,
},
["Misiva algari del armónico"] = {
444213,
},
["Misiva algari del incomparable"] = {
444214,
},
["Misiva algari de la hoja rauda"] = {
444215,
},
["Contrato: La Asamblea de las Minas"] = {
444217,
454934,
454935,
454936,
},
["Contrato: Arathi de Cristalia"] = {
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
["Tinta cobalto"] = {
444222,
},
["Tratado algari sobre ingeniería"] = {
444223,
},
["Transcribir: Ascensión"] = {
444224,
},
["Transcribir: Vivacidad"] = {
444225,
},
["Transcribir: Simbiosis"] = {
444226,
},
["Transcribir: Radiancia"] = {
444227,
},
["Misiva algari de ingenio"] = {
444229,
},
["Misiva algari de inventiva"] = {
444230,
},
["Misiva algari de fabricación múltiple"] = {
444231,
},
["Misiva algari de velocidad de fabricación"] = {
444232,
},
["Misiva algari de delicadeza"] = {
444233,
},
["Misiva algari de percepción"] = {
444234,
},
["Misiva algari de destreza"] = {
444235,
},
["Tratado algari sobre desuello"] = {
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
["Quelíceros de behemetoh repugnante"] = {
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
["Coágulo creciente"] = {
444271,
444282,
},
["Ping: First fog trace hit [DNT]"] = {
444272,
},
["Arma de fuego de farolero"] = {
444274,
444277,
},
["Jeringa truculenta"] = {
444276,
452839,
},
["Moldeado"] = {
444278,
},
["[DNT] Spider Eyes Credit Normal"] = {
444279,
444300,
},
["Kobold Carry Scrap [DNT]"] = {
444281,
},
["Teletransporte de bot"] = {
444283,
463322,
},
["Archivando recuerdos"] = {
444287,
},
["Dardo de telaraña"] = {
444288,
},
["Autoridad del señor de enjambre"] = {
444292,
},
["Hilos del Titiritero"] = {
444294,
452778,
},
["PushActionset Spawn Kobold Scrounger [DNT]"] = {
444295,
},
["Offers Sargerite [DNT]"] = {
444299,
},
["Strand Dismount"] = {
444305,
},
["Vial escarchado"] = {
444308,
},
["Vial de feromonas"] = {
444311,
},
["[DNT] Cancel Beckon Conversation + Despawn Clones + Send Event"] = {
444315,
},
["Sin motivación"] = {
444317,
},
["[DNT] Rummaging"] = {
444320,
},
["[DNT] Become Active"] = {
444321,
},
["Cenizas vitales"] = {
444322,
444323,
},
["Cuoretormenta"] = {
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
["Medallón de Competidor algari"] = {
444336,
},
["Insignia de prontitud de Competidor algari"] = {
444337,
},
["Emblema de Competidor algari"] = {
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
["Disparador de muerte"] = {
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
["Portavoz de la furia"] = {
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
["Carga atroz"] = {
444415,
444421,
444422,
1214529,
1214530,
},
["Open Lock, Trigger Rummaging [DNT]"] = {
444417,
},
["Ciudadano honorable"] = {
444428,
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
["Sacudirse"] = {
444477,
444478,
444484,
},
["Salva de fuego oscuro"] = {
444479,
},
["Instintos controlados"] = {
444483,
444487,
444720,
454214,
463192,
},
["[DNT] Quilboar Scenario Marker"] = {
444485,
},
["Tormenta de ráfagas"] = {
444486,
},
["Órgano corrosivo de aterracielos"] = {
444488,
},
["Marca de ácido"] = {
444489,
1284494,
1284499,
1284500,
},
["Hidroburbuja"] = {
444490,
},
["Atrapador de zánganos de miel"] = {
444491,
444657,
444729,
444730,
444745,
444753,
},
["Gula rabiosa"] = {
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
["Sumar PNJ a grupo de jugador"] = {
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
["Leer la invitación del Visir"] = {
444500,
444501,
},
["Colapso de conducto"] = {
444502,
},
["Turbocarga de forjafuego"] = {
444503,
},
["Eyecciones de conducto"] = {
444504,
444506,
444507,
444510,
},
["Dosificar feromonas"] = {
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
["Porta antorcha arathi"] = {
444572,
444630,
},
["Calor de la Llama eterna"] = {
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
["Fuego titánico - Misil"] = {
444620,
},
["Resguardo de salvación"] = {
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
["Lince mordelón"] = {
444650,
},
["Discard Junk [DNT]"] = {
444660,
},
["¡Celebrar!"] = {
444674,
444676,
},
["Fragmentos cambiantes"] = {
444675,
},
["Cuero de piedra"] = {
444683,
1214697,
},
["Velocidad estimulante"] = {
444685,
1217500,
},
["Salto triturador"] = {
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
