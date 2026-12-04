local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Rescatar prisionero"] = {
353135,
},
["Restraining Blast"] = {
353136,
},
["Summon Defiance Acolyte"] = {
353137,
},
["Ataque desesperado"] = {
353139,
},
["[DNT] Final Battle"] = {
353140,
},
["Summon: Bonesmith Heirmir [DNT]"] = {
353142,
},
["Ratero"] = {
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
["Realineamiento: Sentido horario"] = {
353149,
358123,
},
["Realineamiento: Sentido antihorario"] = {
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
["Fragmento del destino"] = {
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
["Niebla estigia"] = {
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
["Ordena a Plagoso"] = {
353186,
},
["Mascota Plagoso"] = {
353187,
},
["Armoniza el Bastón relicario"] = {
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
["Grillete de belicista - Superior derecho"] = {
353199,
},
["Cosmetic Chain Trigger"] = {
353200,
353437,
353438,
353439,
},
["Distracción ilusoria"] = {
353201,
},
["Abominito"] = {
353204,
353206,
},
["Empowering the Lodestaff, NPC [DNT]"] = {
353205,
},
["Empowering the Lodestaff, NPC - Large [DNT]"] = {
353207,
},
["Empowering the Lodestaff Cancel"] = {
353212,
},
["Broker Carry Box Aura"] = {
353213,
},
["El verdadero Surcafauces"] = {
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
["Relocate"] = {
353219,
},
["Golpe de batería"] = {
353221,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Bombardeo feérico"] = {
353228,
},
["Vermis de éter infundido"] = {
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
["Poderoso yunque de Dashcla"] = {
353253,
355854,
},
["Controlando Aquilón"] = {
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
["Planeador de maestro de cártel"] = {
353263,
},
["Planeador de consejero de Xy"] = {
353264,
},
["Planeador de vándalo"] = {
353265,
},
["El té del Duque demente"] = {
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
["Centro de teletransporte"] = {
353278,
},
["Dispersión de ánima"] = {
353281,
},
["Bendición de necroseñor"] = {
353287,
},
["Reuniendo poder"] = {
353288,
},
["Falla de sombras"] = {
353293,
353294,
353821,
441806,
441808,
455671,
1291185,
1291186,
1291211,
},
["[DNT] Summon: Mawsworn"] = {
353318,
},
["Pisotear caracol"] = {
353324,
353326,
},
["Ruina de almas"] = {
353328,
},
["Truco de Baya Lunar: Caracol"] = {
353333,
},
["Descripción emergente"] = {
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
["Trap rp [KRB]"] = {
353351,
},
["Portales de refuerzos"] = {
353355,
},
["Sueño arcano"] = {
353360,
},
["Kill Credit: Use Wand [DNT]"] = {
353363,
},
["Reinforcements [DNT]"] = {
353369,
},
["Confortar"] = {
353371,
353479,
353541,
355862,
},
["Quest Complete: Tormentor"] = {
353372,
},
["Astuto"] = {
353373,
353374,
353450,
408161,
},
["Extrapolación de ánima"] = {
353378,
},
["Poder efusivo"] = {
353379,
353382,
353383,
353384,
},
["Kill Credit: Treasure"] = {
353380,
360789,
365820,
},
["Impacto oscuro"] = {
353386,
},
["Quitar guantelete"] = {
353387,
},
["Anomalía creada por el destino"] = {
353388,
353512,
},
["Quitar jaula ruidosa"] = {
353389,
},
["Eye of the Jailer Summons (DNT)"] = {
353391,
353392,
353393,
},
["Explosión del Ojo del Carcelero"] = {
353394,
353395,
},
["Explosión residual"] = {
353396,
353397,
353403,
353404,
403259,
417480,
},
["Explosión anómala"] = {
353398,
},
["Canalización del Ojo del Carcelero"] = {
353401,
},
["Summon Interactable Aquilon"] = {
353405,
353407,
},
["Summon: Guard [DNT]"] = {
353408,
},
["Maintain: Guard [DNT]"] = {
353409,
},
["Tácticas de interrogatorio"] = {
353411,
355145,
},
["Boss Summon"] = {
353412,
},
["Escombro arrancado"] = {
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
["Carga abrumadora"] = {
353435,
353436,
},
["Dragonizo mecánico atemporal"] = {
353442,
},
["Profanación ardiente"] = {
353443,
353444,
},
["Frenesí de la abominación"] = {
353447,
353546,
364754,
},
["Vermis de éter lomoplateado"] = {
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
["Transformar aprisionador jurafauces potenciado"] = {
353455,
},
["Esferilombriz rubí"] = {
353456,
},
["Esferilombriz turquesa"] = {
353457,
},
["Esferilombriz topacio"] = {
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
["Cancelar la transformación de Protegealmas jurafauces potenciado"] = {
353462,
},
["Template Trinket Proc Trigger"] = {
353463,
},
["Enlace de teletransportador de flujo de ánima"] = {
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
["¡Libro trampa con ácido!"] = {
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
["Tomo nigromántico prohibido"] = {
353492,
356351,
},
["<DNT> Kel'Thuzad Mage Cheat Death"] = {
353495,
},
["Cancelar Cazando con Huln"] = {
353500,
},
["Cosmetic Maw Missile"] = {
353505,
},
["Lamento del alma en pena"] = {
353511,
},
["Summon: Cradle [DNT]"] = {
353520,
},
["Misión de rescate de Thiernax"] = {
353521,
},
["Entregando los espíritus de druidas"] = {
353523,
},
["Gizmo"] = {
353525,
386356,
},
["Insólita"] = {
353528,
},
["Carroña"] = {
353529,
},
["Tráeme un gólem de hierro"] = {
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
["Invocar tirano rebelde"] = {
353551,
353552,
353626,
},
["Infundir rebeldía"] = {
353554,
353562,
},
["Bonk listo"] = {
353560,
},
["Ventaja"] = {
353566,
385380,
385382,
386611,
408503,
},
["Desventaja"] = {
353567,
},
["Zumbador invasivo"] = {
353569,
},
["Aguijonero de amarantina"] = {
353570,
},
["NAME"] = {
353571,
},
["Summon: Alpaca [DNT]"] = {
353572,
},
["Guardián de los perdidos"] = {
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
["Portal de pánico"] = {
353582,
355819,
},
["Ride Cradle [DNT]"] = {
353585,
},
["Waiting for Cradle [DNT]"] = {
353586,
},
["Hook Swipe (Ride Vehicle)"] = {
353593,
},
["Envío para Thiernax"] = {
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
["Cegar al Ojo"] = {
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
["Teletransporte a las Fauces"] = {
353627,
},
["Queue Jump"] = {
353634,
},
["Portal Test (DNT)"] = {
353637,
},
["Guantelete constrictor"] = {
353638,
},
["Ferrogarra"] = {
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
["Mordisquero"] = {
353645,
},
["Repulsión de Estrella en colapso"] = {
353647,
},
["Ojo de omnividencia"] = {
353648,
},
["Ojo de exterminación"] = {
353649,
},
["Caballero oscuro dorado"] = {
353656,
},
["Esbirro jurafauces"] = {
353658,
},
["Mord'al Lucero de la Noche"] = {
353659,
},
["Rook"] = {
353661,
},
["Espécimen korthiano"] = {
353663,
},
["Gromit cubierto de musgo"] = {
353664,
},
["Aunian doméstico"] = {
353665,
},
["Rechinadientes"] = {
353666,
},
["Saeta persuasiva"] = {
353667,
353669,
},
["[DNT] Guardian Stance"] = {
353670,
},
["Maw Beam [TBD / DNT]"] = {
353677,
353718,
},
["Reforjando"] = {
353683,
354232,
474698,
},
["Playtesting"] = {
353684,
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
388914,
},
["Acumulación inestable"] = {
353685,
353693,
353696,
354966,
},
["Cambio de clima de negociante potenciado"] = {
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
["Energía: anulación/ máximo"] = {
353702,
353776,
},
["[DNT] Visual Only"] = {
353704,
357432,
},
["Alboroto"] = {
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
["Cazado por la droman Aliothe"] = {
353717,
},
["Extracción sanguínea"] = {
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
["Flagelo de fatalidad"] = {
353724,
},
["Invocar conducto de fatalidad"] = {
353730,
353751,
},
["Reforzado: Conductos de fatalidad"] = {
353736,
353757,
363207,
},
["Rastreo de bóveda de ánima"] = {
353737,
},
["Llantos de angustia"] = {
353741,
353752,
353754,
},
["Oribos Assault (DNT)"] = {
353750,
},
["Carrying Ilskahorn (DNT)"] = {
353755,
},
["Cuchillada absorbente"] = {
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
["Partes de centurión"] = {
353794,
},
["Interact (Summon Krrprripripkraak) [DNT]"] = {
353795,
},
["Paseo predilecto de Chufa"] = {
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
["¡Apúrate!"] = {
353817,
},
["Cancel Disguise Aura"] = {
353818,
},
["Sentencia final"] = {
353822,
353823,
364748,
},
["Llevando bebida"] = {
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
["Descarga de hiperluz"] = {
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
["Chapoteo de Slanknen"] = {
353841,
353848,
353849,
353990,
},
["Slanknen: Jump Charge [DNT]"] = {
353842,
},
["Reproducir EeTR"] = {
353843,
359651,
359732,
361291,
361718,
362530,
363699,
364774,
364959,
},
["Slanknen: Bubble [DNT]"] = {
353844,
},
["Encontrar límite"] = {
353847,
},
["Slanknen: Area Trigger [DNT]"] = {
353851,
},
["Retazos de recuerdos"] = {
353852,
},
["Reforzado: Reflectante"] = {
353853,
353861,
353869,
363225,
363709,
},
["Un pequeño bastón invernal"] = {
353855,
},
["Salvajezno de Ardenweald"] = {
353856,
},
["Salvajezno otoñal"] = {
353857,
},
["Salvajezno invernal"] = {
353858,
},
["Salvajezno estival"] = {
353859,
},
["Salvajezno primaveral"] = {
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
["Alatumba de obsidiana"] = {
353866,
},
["Alatumba de Caída del Pecado"] = {
353872,
},
["Alatumba pálido"] = {
353873,
},
["Blocker: No Kill Credit [DNT]"] = {
353874,
},
["Aquilón elíseo"] = {
353875,
},
["Kill Credit: Help Ally [DNT]"] = {
353876,
},
["Aquilón de los Rechazados"] = {
353877,
},
["Kill Credit: Hinder Enemy [DNT]"] = {
353879,
},
["Aquilón de ascendiente"] = {
353880,
},
["Transferencia desenfrenada"] = {
353882,
364755,
},
["Mosca cadavérica maldraxxi"] = {
353883,
},
["Mosca cadavérica regia"] = {
353884,
},
["Enjambrista de batalla"] = {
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
["Vientos rejuvenecedores de Buuwo"] = {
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
["Conjunto: Atuendo de espíritu puro"] = {
353899,
},
["Conjunto: Atuendo de Arboleda del Crepúsculo"] = {
353901,
},
["Conjunto: Atuendo de promesa otoñal"] = {
353902,
},
["Conjunto: Atuendo del crepúsculo azur"] = {
353903,
},
["Base de trofeo de Caminante del Destino"] = {
353904,
},
["Rury: Area Trigger [DNT]"] = {
353905,
},
["Rury: Slash [DNT]"] = {
353906,
},
["Conjunto: Vestimentas de asistente de Marileth"] = {
353907,
},
["Rury: Jump Charge [DNT]"] = {
353908,
},
["Conjunto: Vestimentas de nigromanto de iniciado"] = {
353909,
},
["Conjunto: Vestimentas de nigromante de vanguardia"] = {
353910,
},
["Rabieta soñolienta de Rury"] = {
353911,
353919,
},
["Conjunto: Vestimentas de nigromante rebelde"] = {
353912,
},
["Conjunto: Ropajes de corte de cosechador"] = {
353914,
},
["Conjunto: Vestimentas del inquisidor cortesano"] = {
353915,
},
["Conjunto: Ropajes de venthyr pecaminoso"] = {
353916,
},
["Conjunto: Vestimentas del inquisidor pecaminoso"] = {
353917,
},
["Conjunto: Ropajes de campo de batalla de Renathal"] = {
353918,
},
["Conjunto: Vestimentas de inquisidor de campo de Renathal"] = {
353920,
},
["Conjunto: Ropajes de corte radiante"] = {
353921,
},
["Conjunto: Vestimentas del inquisidor redimido"] = {
353922,
},
["Conjunto: Atavío de aspirante preascensión"] = {
353923,
},
["Conjunto: Atavío de aspirante devoto"] = {
353924,
},
["Ensemble: Atavío del mensajero de campo de batalla"] = {
353925,
},
["Conjunto: Atavío de aspirante Rechazado"] = {
353926,
},
["Flagelo de alma en pena"] = {
353929,
353930,
354374,
357882,
},
["Torcer el destino"] = {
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
["Crear cosas esenciales"] = {
353944,
442459,
},
["Reforzado: Órdenes"] = {
353945,
353946,
353947,
353949,
363203,
363205,
},
["Ordenado"] = {
353948,
363204,
},
["Grito de alma en pena"] = {
353951,
353952,
353955,
353956,
353957,
353958,
357720,
},
["Flag Quests"] = {
353954,
354020,
354155,
354156,
354157,
356441,
358753,
358819,
359901,
360421,
360630,
365370,
365377,
365378,
369255,
369256,
369259,
394351,
412645,
423727,
423729,
427527,
1214772,
1270177,
1301616,
1301623,
1301627,
1309884,
1311819,
},
["Need Special Buff [DNT]"] = {
353959,
},
["Otorgar reconocimiento"] = {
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
["Flechas malditas"] = {
353972,
354011,
},
["veronica test"] = {
353980,
},
["Mawsworn Hold Crate Visual (DNT)"] = {
353989,
},
["Muerte de abominación guardián"] = {
353995,
},
["Reducido y contenido"] = {
353997,
},
["Contrato: Avanzada de la Muerte"] = {
353999,
354000,
},
["Troops March (DNT)"] = {
354007,
},
["Despojos de Nathria"] = {
354013,
},
["Un pequeño vial de baba"] = {
354019,
},
["¡Chufa perdió la ca...bellota!"] = {
354022,
354035,
},
["Recuerdos de la fiesta"] = {
354024,
359040,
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
["Rebelde"] = {
354055,
},
["Canto revitalizador de Krrprripripkraak"] = {
354056,
354057,
},
["¿Comida?"] = {
354059,
},
["Ping Critter"] = {
354062,
354063,
354111,
358786,
358787,
},
["50% Intermission Trigger"] = {
354064,
},
["Demora de Lazo energizante"] = {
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
["Acumulaciones de alimaña"] = {
354069,
},
["[DNT] Kill Credit: Critter Fed"] = {
354071,
},
["Cierre de Protocolo purgador"] = {
354072,
},
["Invocar carroñero"] = {
354073,
},
["Iniciar acumulaciones de alimaña"] = {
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
["Ofertas de alimaña"] = {
354096,
},
["Emoción de jefe - Puntos pasados 0 @ lista de amenazas"] = {
354100,
},
["Búsqueda de alimento"] = {
354101,
},
["Acecho implacable"] = {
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
["Agregar acumulaciones para alimaña"] = {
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
["Afinidad de almas"] = {
354115,
355435,
355779,
357564,
364815,
},
["Tristeza insoportable"] = {
354116,
354117,
354127,
},
["Espíritus celestiales"] = {
354118,
364819,
},
["Llamar la atención"] = {
354120,
},
["Ofrecer alimento"] = {
354121,
},
["Esencia succionada"] = {
354122,
},
["Enjambre desbocado"] = {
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
["Invocar Legión Pétrea"] = {
354132,
},
["Usar Ilskacuerno"] = {
354133,
},
["AI Cast Horn (DNT)"] = {
354134,
},
["Planeo dragón"] = {
354136,
354144,
},
["Inmunidad del heraldo"] = {
354148,
},
["Heraldo del fin"] = {
354149,
},
["Detección de ánima almamuerta"] = {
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
["Nido de aguijoneador furioso"] = {
354171,
},
["Aguijoneadores furiosos"] = {
354174,
},
["Derrota paralizante"] = {
354176,
},
["Cáscara necrótica"] = {
354177,
},
["Invocación: Aldermeigh"] = {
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
["Una pequeña piedra de pecados"] = {
354188,
},
["Ping Aldermeigh"] = {
354193,
},
["Cancelar invocación: Aldermeigh"] = {
354194,
},
["Un par de alas pequeñas"] = {
354214,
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
["Saeta bendecida"] = {
354250,
372847,
},
["Succionar lealtad"] = {
354256,
354260,
},
["Escudo de disentimiento"] = {
354261,
},
["Tajo de arma de asta"] = {
354270,
354275,
},
["[DNT] Cancel Counter"] = {
354271,
},
["Invocación: Convocadudas"] = {
354274,
354286,
363210,
363211,
},
["Bendición del alma vengativa"] = {
354276,
},
["Medicar"] = {
354278,
},
["Succionando ánima"] = {
354279,
},
["Liberar espectro"] = {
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
["Escrutinio de la muerte"] = {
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
["Baile peligroso"] = {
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
["Danza de la llama"] = {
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
["Convocadudas"] = {
354325,
363209,
},
["Barge Cosmetic"] = {
354326,
},
["Dominance Keep Credit, Approach 3 RP [DNT]"] = {
354331,
},
["Bendición del alma traviesa"] = {
354332,
},
["Placer pecaminoso"] = {
354333,
364854,
},
["¡Enganchado!"] = {
354334,
},
["Colonia de faucerratas"] = {
354336,
354340,
},
["talk to agitated stoneborn first time Credit [DNT]"] = {
354337,
},
["Ping Revendreth guardians [DNT]"] = {
354338,
},
["Bendición del alma reconfortante"] = {
354342,
},
["Abalanzada"] = {
354349,
},
["Destrero penumbroso de sagrario"] = {
354351,
},
["Destrero penumbroso ligado al alma"] = {
354352,
},
["Destrero caído"] = {
354353,
359096,
},
["Mano de Nilganihmaht"] = {
354354,
},
["Mano de Salaranga"] = {
354355,
},
["Cueroesquirla ámbar"] = {
354356,
},
["Cueroesquirla carmesí"] = {
354357,
},
["Umbragarra"] = {
354358,
},
["Alatajo feroz"] = {
354359,
},
["Alatajo granate"] = {
354360,
},
["Alatajo luxocaso"] = {
354361,
},
["Cierva errante de Arden "] = {
354362,
},
["Portento lúgubre"] = {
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
["Patadas enfurecidas"] = {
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
["Invocar gato espía"] = {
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
["Runa vantus: El Ojo del Carcelero"] = {
354385,
354398,
},
["Runa vantus: Las nueve"] = {
354386,
354397,
},
["Runa vantus: Vestigios de Ner'zhul"] = {
354387,
354396,
},
["Runa vantus: Desgarrador de almas Dormazain"] = {
354388,
354395,
},
["Runa vantus: Forjadolor Raznal"] = {
354389,
354404,
},
["Runa vantus: Guardián de los Primeros"] = {
354390,
354403,
},
["Runa vantus: Sinoescriba Roh-Kalo"] = {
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
["Seguidora: Espora de Marasmius"] = {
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
},
["Seguidora: ElGu007"] = {
354424,
},
["Seguidora: Ryuja Puñoembate"] = {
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
["Seguidora: Kinessa, la Absorbente"] = {
354429,
},
["Seguidor: Manofirme"] = {
354430,
},
["Seguidor: Lassik Doblaespinas"] = {
354431,
},
["Cargado de Phantasma"] = {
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
["Points Tracking"] = {
354436,
},
["[DNT] Ghost Spawn"] = {
354438,
},
["[DNT] Kill Credit: Scared Citizen Saved"] = {
354456,
},
["Ayuda a Baya Lunar"] = {
354458,
},
["cancel Assisting Moonberry [DNT]"] = {
354459,
},
["Fuerza jurafauces"] = {
354460,
354542,
354565,
},
["Alma desencadenada"] = {
354461,
354487,
354564,
},
["Senda del valeroso"] = {
354462,
},
["Senda del plagado"] = {
354463,
},
["Senda del bosque brumoso"] = {
354464,
},
["Senda del alma pecaminosa"] = {
354465,
},
["Senda del ascendente"] = {
354466,
},
["Senda del invicto"] = {
354467,
},
["Senda del loa confabulador"] = {
354468,
},
["Senda del celador de piedra"] = {
354469,
},
["Embate tóxico"] = {
354473,
364928,
},
["Dragon Rescue"] = {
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
354909,
354910,
354911,
354912,
354913,
354914,
354915,
354916,
354917,
354919,
354920,
354922,
354924,
354940,
354941,
354942,
354943,
354944,
354945,
354946,
354947,
354948,
354949,
354950,
354951,
354952,
354953,
354954,
354955,
354956,
354957,
354958,
354959,
354960,
354961,
354962,
355522,
404224,
404226,
473138,
1273334,
1273335,
},
["Evento de gala"] = {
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
["Flagelo de tortura"] = {
354490,
},
["Emergency Hook Display (DNT)"] = {
354499,
},
["Alma detonante"] = {
354511,
},
["Activar núcleo de energía Restricción de acceso"] = {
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
["Adepto buhíco"] = {
354541,
357745,
},
["Runa de dominación"] = {
354544,
356871,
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
["Cúmulo de ánima"] = {
354558,
354559,
354562,
354908,
354965,
},
["Invocar: Vanguardia"] = {
354560,
354561,
},
["Poción poderosa"] = {
354569,
},
["Pociones poderosas"] = {
354570,
},
["Salida antes de tiempo"] = {
354578,
354581,
354582,
},
["Recuerdos de tiempos más felices"] = {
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
["Raíces sujetadoras"] = {
354587,
354588,
},
["Receive Relic Fragment (DNT)"] = {
354593,
},
["[DNT] Ride Vehicle Bunny"] = {
354598,
},
["Prisión del alma abandonada"] = {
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
["Cancel Constume Auras"] = {
354612,
},
["Cancelar cacería con Khaliiq"] = {
354613,
},
["Emboscada de trepador"] = {
354614,
},
["[DNT] Ping Arthas"] = {
354630,
357845,
},
["Delivery Ship Crash"] = {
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
["Escisión elemental"] = {
354647,
354648,
364736,
},
["Delivery Ship Crash And Summon"] = {
354650,
},
["Esencia contagiada"] = {
354653,
},
["Protección de la arboleda"] = {
354654,
354704,
354789,
},
["Broker Boat Wake Effects"] = {
354655,
},
["Broker Boat Dissolve Out"] = {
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
["Crusher Conversation [DNT]"] = {
354671,
},
["Giant Conversation [DNT]"] = {
354672,
},
["Espejismo de distracción: Teletransportarse"] = {
354674,
},
["Saltos potenciados"] = {
354675,
354698,
},
["Rayo potenciado"] = {
354677,
354690,
357263,
},
["Lluvia floral"] = {
354681,
354885,
473919,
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
["Area Trigger: Draven Flight [DNT]"] = {
354699,
354700,
},
["Toss Relic (DNT)"] = {
354702,
},
["Obediencia"] = {
354703,
364927,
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
["Phantasma potenciado"] = {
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
["Púa mortal"] = {
354731,
364926,
},
["Niya: Hold Tea + Gorm [DNT]"] = {
354734,
},
["Transformación de Nilganihmaht"] = {
354735,
},
["En servicio"] = {
354736,
},
["Cancel Activate Energy Core Area Denial"] = {
354737,
},
["Portal de las Fauces"] = {
354738,
355107,
470258,
472564,
472940,
},
["Perdido en El Intermedio"] = {
354739,
354740,
},
["Campo de radiación"] = {
354741,
},
["Blinky"] = {
354743,
},
["La investigación completa"] = {
354744,
},
["Detección de fragmento"] = {
354745,
},
["Orbe de autorreabastecimiento"] = {
354746,
},
["Transformación de Rapidín IV"] = {
354758,
},
["Dulce de roca porosa"] = {
354759,
354768,
},
["Aceleramiento"] = {
354760,
},
["Gira y aturde"] = {
354762,
},
["Té crepuscular"] = {
354764,
},
["Pan de harina de hueso"] = {
354766,
},
["Ordenar a Limo"] = {
354773,
},
["Bomba paralizadora pequeña"] = {
354775,
},
["Grupo de tormentas de portales"] = {
354776,
354786,
354824,
},
["La Falla"] = {
354778,
354779,
},
["Mascota de sangre"] = {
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
["Cazador de reliquias de las Tierras de las Sombras"] = {
354790,
},
["Ojo de ánima"] = {
354792,
},
["Piedra de falla reparada"] = {
354795,
},
["Huesos oráculo pálidos"] = {
354797,
},
["Jaula de dominación sellada"] = {
354804,
},
["Saliendo"] = {
354806,
457935,
1282067,
},
["Cubierta de falla de las Fauces"] = {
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
["Espejismo de distracción: Ralentizar"] = {
354812,
},
["Transformar viejo"] = {
354816,
},
["Transformar exánime"] = {
354822,
},
["Semilla de propagación"] = {
354823,
},
["En posesión de la Caja de contenidos numerosos"] = {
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
["Oculto en falla"] = {
354840,
355763,
},
["Saliendo de falla"] = {
354842,
},
["Camorrista duradero"] = {
354843,
354844,
354845,
354847,
},
["Knockback 500 Charge"] = {
354846,
},
["Caja de contenidos numerosos"] = {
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
["Una rajadura en la armadura"] = {
354868,
},
["[DNT] Summon Ooz"] = {
354869,
354871,
},
["Atravesando la falla"] = {
354870,
},
["Lluvia de antorcha"] = {
354872,
354884,
},
["Lluvia de viudalia"] = {
354873,
354882,
},
["[DNT] Threaten Steward"] = {
354874,
354891,
},
["Lluvia de gloria"] = {
354875,
354881,
},
["Ordenar a Moc"] = {
354876,
},
["Lluvia de corraíz"] = {
354877,
354880,
},
["Reparando teletransportador"] = {
354878,
356547,
},
["Mascota Moc"] = {
354879,
},
["Falla de caos: Sombra"] = {
354883,
},
["Área de Botón de acción extra"] = {
354886,
},
["Correa de ánima"] = {
354888,
355184,
},
["Corona de sombras"] = {
354892,
},
["Flota como mariposa"] = {
354897,
},
["Hacha flamígera"] = {
354898,
354899,
},
["Golpe asolador"] = {
354904,
},
["Glifo de desintegración"] = {
354932,
355020,
},
["Esquirlas frígidas"] = {
354933,
354934,
354935,
},
["Tromba de cometas"] = {
354936,
354937,
354938,
},
["Explosión de puerta de oficina postal"] = {
354939,
},
["[DNT] Vignette Elevator Up"] = {
354963,
},
["Afinidad rúnica"] = {
354964,
357113,
},
["Portal a un lugar"] = {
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
["Destino cercenado"] = {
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
["Rastreador de misiones Espora de Marasmius"] = {
355022,
},
["Chispa de conocimiento"] = {
355023,
355044,
377099,
},
["Impedir daño de caída"] = {
355024,
},
["Rastreadora de misiones Ella"] = {
355027,
},
["Quest Tracker ELGU - 007"] = {
355029,
},
["Rastreadora de misiones Kiaranyka"] = {
355030,
},
["Rastreadora de misiones Kinessa, la Absorbente"] = {
355032,
},
["Rastreadora de misiones Ryuja Puñoembate"] = {
355039,
},
["Rastreador de misiones Lassik Doblaespinas"] = {
355041,
},
["Rastreador de misiones Manofirme"] = {
355043,
},
["Rompecaparazón"] = {
355048,
388875,
},
["Llanto de Mrrggllrrgg"] = {
355057,
},
["Supresión auditiva"] = {
355065,
355068,
},
["Marca mortal"] = {
355070,
360194,
470679,
1248010,
},
["Enfoque de guardián"] = {
355071,
},
["Explosión de dolor"] = {
355072,
},
["Agonía terrible"] = {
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
["Pluma fina de alatajo"] = {
355085,
},
["Pluma perforante"] = {
355087,
},
["Teleport: Mirror to Maw [DNT]"] = {
355089,
},
["Égida de oscuridad"] = {
355090,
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
["Mazo de lealtad"] = {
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
["Invocar: kyrian"] = {
355116,
355117,
},
["Salto de Mrrggrrglrrlr"] = {
355118,
355121,
},
["Cancelar Invocación: Kyrian"] = {
355120,
},
["Sentinel Creature Visuals"] = {
355122,
},
["Palito de pez vigorizante"] = {
355132,
},
["Embate en carrera"] = {
355134,
355186,
},
["Fuerza de embate"] = {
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
["Límite de Espacio de lucha"] = {
355142,
355143,
355144,
},
["Vigorización del pez"] = {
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
["Cancel Override Aura"] = {
355168,
},
["Contendiente val'kyr digna"] = {
355170,
},
["[DNT] REUSE ME [MTMM]"] = {
355171,
},
["Estatua de piedra sombreada"] = {
355175,
355189,
},
["Cargar heridos"] = {
355176,
},
["Toalla de mano velada"] = {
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
["Cargando flores"] = {
355197,
},
["Cargando aceites feéricos de ritual"] = {
355198,
},
["Cargando incienso féerico"] = {
355199,
},
["Cancel flower carrying Aura"] = {
355201,
},
["Cruce a las Fauces"] = {
355204,
},
["Colocar aceite"] = {
355205,
},
["Cancelar Cargando aceites"] = {
355206,
},
["Detener combate"] = {
355207,
},
["Dragon Rescue Summoned Spell"] = {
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
["Chuchería de mascota esquiva"] = {
355215,
355271,
355354,
},
["Send Event: Fly to Necropolis [DNT]"] = {
355217,
},
["Reforzado: Seguidor de Klontzas"] = {
355220,
355237,
355239,
363216,
363217,
},
["Drenaje consumidor"] = {
355222,
},
["Summon Maw Boss  (DNT)"] = {
355223,
},
["Subyugación menor de espíritu"] = {
355224,
},
["Subyugación menor de esencia"] = {
355226,
},
["Arm Walk Anim Replacement"] = {
355229,
},
["Subyugación menor de alma"] = {
355230,
},
["Desdén y vesania"] = {
355232,
},
["Pez globo volátil"] = {
355234,
355420,
},
["Aniquilación desdeñada"] = {
355246,
},
["Drenaje de consumo"] = {
355247,
},
["Amigo"] = {
355248,
},
["Atiborrado de ánima"] = {
355249,
355258,
355259,
356471,
},
["Tormentors EOTJ Trigger"] = {
355253,
},
["[DNT] Portal Teleport Tazavesh"] = {
355260,
357783,
},
["Avería"] = {
355261,
},
["Logro listo"] = {
355266,
},
["Golpe de paquete"] = {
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
["Dragon Rescue Summon"] = {
355287,
},
["Deber infinito"] = {
355298,
356511,
356526,
356535,
359045,
},
["Ráfaga de cadenas"] = {
355299,
355300,
355302,
},
["Reliquia de los Baldíos Helados"] = {
355301,
},
["Llamado del Señor de la Escarcha"] = {
355303,
},
["Felino espectral"] = {
355304,
356134,
356140,
358247,
358716,
},
["Previsión invasiva"] = {
355305,
355984,
355985,
},
["Deshacer el destino"] = {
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
["Lógica del cañón de reloj de arena"] = {
355320,
},
["Introspección atormentada"] = {
355321,
356326,
356334,
},
["Cañones de reloj de arena"] = {
355322,
},
["Decantador del aullido sin fin"] = {
355323,
},
["Fragmento de potro del atormentador"] = {
355324,
},
["RP Exclusion Aura"] = {
355325,
},
["Cancel RP Exclusion Aura"] = {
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
["Amplificador de fusión rescatado"] = {
355333,
},
["Cancel Stonewright RP Exclusion Aura"] = {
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
["Retroalimentación rúnica"] = {
355360,
356796,
},
["Fuerza de sobrecarga"] = {
355361,
355362,
355364,
},
["[DNT] Combat Phase"] = {
355372,
417425,
424857,
},
["Cámara S.E.L.F.I.E. recuperada"] = {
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
["Cuero filoso"] = {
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
["¡Flash de foto!"] = {
355427,
},
["Grilletes de jurafauces"] = {
355428,
355441,
357843,
},
["Pisotón de las mareas"] = {
355429,
},
["Chispa de supresión"] = {
355437,
355438,
355439,
355440,
356479,
},
["Golpe sanador"] = {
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
["Desaparición de Reina del invierno"] = {
355452,
389586,
},
["Con heridas"] = {
355453,
421805,
431433,
432546,
},
["Phantasma vigorizante"] = {
355457,
},
["Skip Covenant Chapter 2 - Torghast"] = {
355460,
},
["Visión relicaria"] = {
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
["Minas de choque"] = {
355473,
355474,
355475,
355476,
1244211,
1244212,
},
["Patada de poder"] = {
355477,
},
["Mensaje urgente de Ardenweald"] = {
355481,
355482,
355483,
355484,
355497,
355498,
},
["Almas resistentes"] = {
355485,
},
["Maestría potenciada"] = {
355486,
},
["Arsenal de armas"] = {
355493,
},
["Credit - Worthy Val'kyr Chosen [DNT]"] = {
355494,
},
["¡Caer con estilo!"] = {
355499,
355503,
},
["Barrera de choque de luz"] = {
355500,
355501,
355502,
},
["Cadenas de sombracero"] = {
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
["Reorientation Buffer"] = {
355511,
355572,
355601,
355604,
355607,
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
["Skip Torghast Story Progression Quests"] = {
355519,
},
["Forjar arma"] = {
355525,
358922,
359081,
359201,
457664,
},
["Pinchado"] = {
355526,
356808,
359112,
359114,
1218302,
},
["Saltar al piso"] = {
355533,
359091,
359099,
},
["Ascuas de sombracero"] = {
355534,
357716,
357755,
357936,
359116,
},
["Ascua de sombracero"] = {
355535,
},
["Invocar horror sombracero"] = {
355536,
},
["Caparazón de escudo"] = {
355538,
355539,
},
["Golpe de carroña"] = {
355542,
},
["Matriz de Aprehensión"] = {
355543,
355557,
355565,
},
["Bóveda de los Secretos"] = {
355547,
},
["Inmolación caótica"] = {
355548,
},
["Ping Kyrian"] = {
355549,
},
["Cancelar Bóveda de los Secretos"] = {
355552,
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
["Languidez no concentrada"] = {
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
["Enfoque de precisión"] = {
355569,
},
["Hechizo de aparición de teniente de las Fauces"] = {
355570,
},
["Maw Lieutenant A Interact Condition Aura"] = {
355574,
},
["Skip Covenant Chapter 3 - Peering into Darkness"] = {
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
["Las Bóvedas Adamantinas"] = {
355600,
},
["Amplificación de fusión"] = {
355605,
},
["Despejar poderes de ánima"] = {
355606,
},
["Colocando huevo"] = {
355610,
355612,
},
["Huevo colocado"] = {
355611,
},
["Extensión tortuosa"] = {
355613,
},
["Llevando reliquias"] = {
355616,
},
["Ráfaga de reliquia"] = {
355617,
355618,
},
["Golpe azur"] = {
355627,
362969,
430844,
1237211,
},
["Velovento"] = {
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
["Salva de hiperluz"] = {
355642,
355643,
355644,
366938,
},
["Lanza de electrocución"] = {
355645,
},
["Cadena de bóveda de Zovaal"] = {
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
["Auction Rename Spawn Spell"] = {
355662,
},
["Apisonadoras de hierro inamovibles"] = {
355665,
},
["Entrando a la falla"] = {
355666,
},
["Sandalias resueltas"] = {
355667,
},
["Invocar alatajo"] = {
355669,
},
["Carga de reorientación"] = {
355672,
},
["Estoque de entrenamiento"] = {
355677,
},
["Grito de falla"] = {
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
["Nube de cenizas ardientes"] = {
355694,
355770,
356606,
},
["Estocada filosa"] = {
355697,
},
["Llamas almaforjadas"] = {
355707,
355709,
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
["Corazón congelado"] = {
355759,
},
["Caja de cadenas ruidosas"] = {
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
["Fuerzas multiplicadas"] = {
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
["Tortura terrible"] = {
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
["Sin lugar a dudas"] = {
355812,
355813,
355815,
},
["Test Random Conversations (DNT)"] = {
355816,
},
["Estallido desenfrenado"] = {
355820,
},
["Emboscada de devorador"] = {
355824,
},
["[DNT] Rapier Override"] = {
355837,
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
["[DNT] Perfect Repost"] = {
355863,
},
["Convicción de Krelva"] = {
355864,
},
["[DNT] Repost Cover"] = {
355865,
},
["Invocar lacayo"] = {
355870,
356619,
},
["[DNT] Ping: Site Au Event Start"] = {
355871,
},
["Mazo de celador"] = {
355872,
},
["[DNT] Perfect Lunge"] = {
355873,
},
["[DNT] Lunge Cover"] = {
355874,
},
["Descartar lacayo"] = {
355876,
},
["Justa de presagista"] = {
355881,
},
["Descartar"] = {
355882,
355883,
355932,
355937,
355942,
355944,
355957,
355958,
},
["Bóvedas Adamantinas abiertas"] = {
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
["Matanza abrasadora"] = {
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
["Granada de interrupción"] = {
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
["Fuente de tormento"] = {
355907,
355908,
355910,
},
["Emboscada nerubiana"] = {
355912,
355933,
},
["Glifo de atadura"] = {
355915,
},
["Rodeo"] = {
355917,
355918,
355940,
},
["Un edicto de cosechador"] = {
355920,
},
["Tempestad de portadolor"] = {
355928,
355929,
355931,
},
["Quemadura chisposa"] = {
355930,
},
["Barrera de luz sólida"] = {
355934,
364422,
366185,
366186,
},
["Aliento de ensueño"] = {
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
["Interrogatorio terrible"] = {
355939,
},
["Esferafauce explosiva"] = {
355947,
},
["Grillete con bola personal"] = {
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
["Infundir vista mortífera"] = {
355975,
358548,
358549,
},
["Orbes faucesionados"] = {
355976,
355977,
355978,
355979,
},
["Escudo refractario"] = {
355980,
356549,
},
["[DNT] Expelling Force"] = {
355983,
},
["Ráfaga destellante"] = {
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
["Rebanador láser"] = {
355998,
356001,
356003,
356011,
},
["Cutter Beam Creature Visual"] = {
356000,
},
["Dar señal a Renathal"] = {
356002,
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
["Explosión aterradora"] = {
356025,
356026,
356027,
356028,
},
["Miserable"] = {
356032,
356033,
},
["Delay: Cleanup Spawns [DNT]"] = {
356034,
},
["Machaca almas"] = {
356035,
},
["[DND] Make Cat Go"] = {
356036,
356038,
},
["Demolido"] = {
356039,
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
["Encuentra un espía"] = {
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
["[DNT] Ping: Run to Cradle Door"] = {
356069,
},
["Llamar sombra"] = {
356071,
356072,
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
381319,
},
["Artillería corrupta"] = {
356094,
356095,
356096,
356097,
356123,
},
["Threat Neutralization Empty Dummy"] = {
356102,
},
["Lacayo descartable"] = {
356104,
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
["Haciendo música"] = {
356122,
},
["PTR - Become a Necrolord"] = {
356124,
},
["PTR - Become a Venthyr"] = {
356126,
},
["PTR - Become a Kyrian"] = {
356127,
},
["PTR - Become a Night Fae"] = {
356128,
},
["Wilderling Chains [DNT]"] = {
356131,
},
["Súper cerveza"] = {
356133,
},
["Toque espectral"] = {
356136,
356143,
356184,
},
["Domar al salvajezno"] = {
356137,
},
["Potenciar lanza"] = {
356139,
},
["Nivel de objeto de JcJ sin puntuar"] = {
356141,
356142,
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
["Rugido mutilador"] = {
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
["Punzada insoportable"] = {
356181,
},
["Portal de la Falla"] = {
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
["Carroñero estigio"] = {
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
["Corazón de una sombra"] = {
356235,
},
["Corte de resucitado"] = {
356236,
},
["Atraer almaleña"] = {
356237,
356243,
356244,
},
["Rajadura necrótica"] = {
356238,
},
["Faceta de ranura almanato"] = {
356242,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Enardecer alma"] = {
356247,
},
["Vínculo del más allá"] = {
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
["Insectos del terror"] = {
356253,
356440,
356447,
356685,
},
["Cámara de contención hiperespacial"] = {
356256,
},
["Escarcha gélida"] = {
356257,
1313391,
1313393,
1313395,
},
["Transfusión fáucica"] = {
356261,
},
["Cargar cadáver"] = {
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
["Conducto concentrado"] = {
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
["Dragon Companion's Vigilance"] = {
356280,
},
["Throw Corpse on Ground [DNT]"] = {
356283,
},
["Disfraz de morfo"] = {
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
["Corazón derretido"] = {
356296,
},
["Acariciar"] = {
356297,
358343,
358349,
358354,
358355,
358646,
392904,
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
["Descarga desgarradora"] = {
356313,
},
["[DND] Abandon Quest"] = {
356315,
},
["Viaje amistoso"] = {
356316,
},
["Grilletes tristemente insuficientes"] = {
356318,
356323,
},
["Rename Spawn Spell"] = {
356319,
},
["Glifo de atadura potenciado"] = {
356324,
356537,
},
["Draka and Thrall RP Heard"] = {
356325,
},
["Taunt Visual"] = {
356328,
},
["Toque exterminante"] = {
356329,
},
["[DNT] Ping: Cave Found"] = {
356330,
},
["Alimentar a Umbragarra"] = {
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
["Alzando"] = {
356345,
356349,
356350,
386974,
},
["Cargando a Baldomero"] = {
356347,
356355,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Sentidos sincronizados"] = {
356354,
},
["Espada cercenante"] = {
356357,
356360,
},
["Defensa sanguínea"] = {
356359,
356361,
356365,
},
["Cartera de alma decadente"] = {
356362,
356369,
364935,
},
["Eco de la muerte"] = {
356367,
},
["Fragmentos de las astas antiguas"] = {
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
["Orden cadavérica"] = {
356390,
356418,
356466,
356467,
358364,
364916,
},
["Palabra de las sombras: manipulación"] = {
356392,
357028,
364914,
},
["Furia sanguínea"] = {
356393,
},
["Armonía esférica"] = {
356395,
364913,
},
["Fruta licuada"] = {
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
["La licuadora que todo lo licúa"] = {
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
["Resucitar can del Núcleo"] = {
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
["Convoy de los pactos"] = {
356434,
356435,
},
["Carne licuada"] = {
356436,
356437,
356438,
},
["Lanzar tentáculo"] = {
356439,
},
["Aguijón envenenado"] = {
356442,
},
["Tormenta de picotazos"] = {
356448,
356449,
},
["Carillón de la armonía"] = {
356451,
},
["[DNT] Broker Disc Mount"] = {
356462,
},
["Escalofrío amargo"] = {
356470,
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
["Juguete licuado"] = {
356484,
356485,
356486,
},
["Lanzar juguete"] = {
356487,
},
["La historia de Serge"] = {
356488,
},
["Entregar gato"] = {
356489,
356491,
},
["Palo brillante licuado"] = {
356493,
356494,
356495,
},
["Lanzar palo brillante"] = {
356496,
},
["Yell Passed Points 0"] = {
356498,
},
["Magullador desenfrenado"] = {
356501,
},
["Carillón de fe"] = {
356505,
},
["Dulces sueños"] = {
356506,
356507,
356508,
1262372,
},
["Marca caótica"] = {
356510,
},
["Ráfaga fatal"] = {
356512,
356518,
},
["Impostura"] = {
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
["Vínculo del terror"] = {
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
["Ordenar máscara"] = {
356532,
},
["Protección del terror"] = {
356533,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - East (MDE)"] = {
356534,
},
["[DNT] Anima Drop Target"] = {
356543,
},
["Heridas necróticas: Sanar"] = {
356544,
},
["Desplegar ánima"] = {
356545,
356546,
},
["Pulso radiante"] = {
356548,
},
["Habilidad de campeón"] = {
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
["¡Rechazado!"] = {
356559,
357799,
},
["Inspeccionar huevo"] = {
356561,
},
["Grilletes de imprecación"] = {
356565,
356566,
356567,
356568,
},
["Torturado"] = {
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
["Seguidor: Chachi, el Gran artista"] = {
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
["Seguidor: Cromas, el Místico"] = {
356581,
},
["Seguidora: Guía espiritual áurica"] = {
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
["Seguidora: Lyra Granizormenta"] = {
356586,
},
["Seguidor: Enceladus"] = {
356587,
},
["Seguidor: Morticolmillo"] = {
356588,
},
["Mostrando"] = {
356589,
1266346,
},
["Ira impenitente"] = {
356590,
},
["Brebaje abundante"] = {
356592,
364860,
386949,
},
["Energía desbocada"] = {
356593,
},
["Korrak's Revenge: On Aura Removed Start Quest"] = {
356595,
},
["Toast"] = {
356596,
356597,
357992,
357993,
357994,
358449,
358450,
},
["[DNT] Credit: Relic Archived"] = {
356603,
},
["Enseña del caos - Sombras"] = {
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
["Engarzador transaleación"] = {
356613,
},
["Posesión celosa"] = {
356614,
},
["Enseña del caos - Fuego"] = {
356616,
},
["Faltriquera de fragmentos filosos"] = {
356618,
356620,
364740,
},
["Enseña del caos - Naturaleza"] = {
356621,
},
["Conversation: No Quiz [DNT]"] = {
356623,
},
["Enseña del caos - Escarcha"] = {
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
["Invocar Cuchilla Aérea"] = {
356631,
},
["Enseña del caos - Arcano"] = {
356632,
},
["Lanzar poción viscosa"] = {
356633,
},
["Nitro relámpago"] = {
356635,
},
["Destroy Pylon [DNT]"] = {
356636,
},
["500 de estigia"] = {
356637,
},
["Lanzar dosis saludable"] = {
356638,
},
["Carga Dispersora K.O."] = {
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
["Marca caótica - Sombras"] = {
356656,
},
["Marca caótica - Arcano"] = {
356658,
},
["Marca caótica - Escarcha"] = {
356659,
},
["Marca caótica - Naturaleza"] = {
356660,
},
["Marca caótica - Fuego"] = {
356661,
},
["Escudo refractivo"] = {
356662,
},
["Explosión refractiva"] = {
356663,
},
["Refractado"] = {
356669,
},
["Escoltando suministros de asalto"] = {
356670,
},
["Lamento"] = {
356671,
356673,
356674,
356675,
1252796,
},
["Otorgar poder: Escudo refractivo"] = {
356672,
},
["Jarrón oscuro de Zovaal"] = {
356676,
356683,
356688,
},
["Degustación de ánima"] = {
356677,
},
["[DNT] Trade"] = {
356678,
},
["Misiles renegados"] = {
356679,
},
["Grito de Guerra decantado"] = {
356687,
},
["Tercer viento"] = {
356689,
},
["[DNT] Eligible To Trade"] = {
356691,
},
["Comerciante ocupado"] = {
356694,
},
["Portal de mago"] = {
356697,
},
["Complete Steps (DNT)"] = {
356698,
356782,
356861,
356872,
356906,
},
["Armonía de línea feérica"] = {
356705,
364861,
},
["Reino salvaje"] = {
356707,
358250,
},
["Champifauces dudosos"] = {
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
["Daño de Misil renegado"] = {
356718,
},
["Aguijón de quimera"] = {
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
["Rifles de plasma VK"] = {
356735,
},
["Daño de Rifle de plasma VK"] = {
356737,
},
["Apuesta absurda"] = {
356740,
356779,
},
["Fedora de repuesto de Macareno"] = {
356742,
},
["Sombrerito embrujado"] = {
356743,
},
["Carga de relámpago"] = {
356746,
434432,
434439,
434466,
457347,
457352,
},
["Mount Speed Mod: Dragon Companion Speed Tier 1"] = {
356747,
},
["Mount Speed Mod: Dragon Companion Speed Tier 2"] = {
356748,
},
["Mount Speed Mod: Dragon Companion Speed Tier 3"] = {
356749,
},
["Cambiar posición de arma"] = {
356750,
356752,
356753,
},
["Hechizo de engendro de tormento de jefe final"] = {
356755,
},
["[DNT] Carry Stuff"] = {
356756,
367297,
},
["Salsa resbaladiza de BF"] = {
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
["Aro colgante"] = {
356772,
356856,
},
["Exposición feérica"] = {
356773,
356774,
},
["Apuesta exitosa"] = {
356778,
},
["Atento"] = {
356786,
403883,
},
["[DND] Cosmetic - Spin Out"] = {
356787,
},
["Vórtice de carillón resonante"] = {
356789,
364733,
},
["Portal a Tazavesh"] = {
356792,
356793,
1251551,
},
["Malganis Update Credit [DNT]"] = {
356797,
},
["Apuesta fallida"] = {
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
["Zancaluces sagrado"] = {
356802,
},
["Grab Bunny [DNT]"] = {
356806,
},
["Evocador de devastación"] = {
356809,
462076,
1256943,
1286123,
},
["Evocador de preservación"] = {
356810,
462078,
1256944,
},
["Desencajamiento frustrado"] = {
356812,
},
["Evocador inicial"] = {
356816,
},
["Embate jurafauces"] = {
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
["Mina garra de oso"] = {
356821,
},
["Daño de Mina garra de oso"] = {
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
["Rock pesado"] = {
356860,
},
["Resguardorruna de dominación"] = {
356863,
356867,
},
["North Side  Rename Spawn Spell"] = {
356864,
},
["Colisión mortífera"] = {
356865,
356869,
356875,
},
["[DNT] Serve Drink"] = {
356866,
473534,
1226651,
},
["Runas de dominación"] = {
356873,
},
["Play Movie and Despawn Summons"] = {
356874,
},
["Corazón de los feéricos"] = {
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
["Cercenar"] = {
356923,
432585,
1299680,
1299682,
1299684,
1299703,
1301681,
1301690,
1312811,
1312812,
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
["Surgir de las profundidades"] = {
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
["Investigación relicaria"] = {
356960,
},
["Bestias afines"] = {
356962,
},
["Gritos de horror"] = {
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
["Furia sobrenatural"] = {
356970,
},
["Golpe siniestro profanador"] = {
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
["Equipo de alpinismo"] = {
356998,
},
["Sujetando"] = {
357003,
371801,
400210,
406852,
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
["Retirada de cristales luminosos"] = {
357019,
357197,
357200,
357201,
},
["Preparar kit de ofrenda"] = {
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
["Fragmento siniestro de Bek"] = {
357031,
},
["Fragmento siniestro de Jas"] = {
357032,
},
["Fragmento siniestro de Rev"] = {
357033,
},
["Fragmento siniestro de Cor"] = {
357034,
},
["Fragmento siniestro de Kyr"] = {
357035,
},
["Fragmento siniestro de Tel"] = {
357036,
},
["Fragmento siniestro de Dyz"] = {
357037,
},
["Fragmento siniestro de Oth"] = {
357038,
},
["Fragmento siniestro de Zed"] = {
357040,
},
["Corazón aliviado"] = {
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
["Fragmento ominoso de Oth"] = {
357068,
},
["Fragmento ominoso de Bek"] = {
357069,
},
["Fragmento ominoso de Jas"] = {
357071,
},
["Fragmento ominoso de Rev"] = {
357072,
},
["Fragmento ominoso de Cor"] = {
357073,
},
["Fragmento ominoso de Kyr"] = {
357074,
},
["Fragmento ominoso de Tel"] = {
357075,
},
["Fragmento ominoso de Dyz"] = {
357076,
},
["Fragmento ominoso de Zed"] = {
357077,
},
["Alivio de corazón"] = {
357078,
},
["Derramar el té"] = {
357079,
},
["Descarga negra"] = {
357083,
},
["Soltar sus gritos"] = {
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
370841,
},
["Portal de banda: Oribos"] = {
357102,
},
["Machaque pesado"] = {
357108,
},
["Olaestasis arcana"] = {
357109,
},
["Cadenas de las Fauces"] = {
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
["Cosecha de agonía"] = {
357125,
357126,
357127,
},
["Cadenas de la alcaide"] = {
357128,
357129,
360158,
},
["Ira del señor de la guerra"] = {
357130,
357131,
357132,
358862,
358864,
},
["Favor de la monstruosidad"] = {
357141,
},
["Púa de ascuas"] = {
357143,
},
["Detecting (DNT)"] = {
357151,
},
["[DNT] Kill Credit: Tea Shenanigans Done"] = {
357156,
},
["Enojo en hebras"] = {
357158,
},
["Estudio exhaustivo"] = {
357163,
357168,
},
["[DNT] You Did It"] = {
357164,
},
["Rigor Mortis"] = {
357165,
1258619,
1258638,
1258640,
1315562,
},
["Tomo de construcciones monstruosas"] = {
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
["Poder en la servidumbre"] = {
357185,
},
["Técnica doble"] = {
357188,
357189,
1245669,
1245677,
},
["Vulnerabilidad estelar"] = {
357190,
357700,
},
["Probador de gusto de Theotar"] = {
357191,
},
["Aluvión oscuro"] = {
357192,
},
["Invocador Merodeador"] = {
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
["Calor vivo"] = {
357242,
357257,
357258,
},
["Invocar a la Piedramadre"] = {
357244,
},
["Invocar a Uther"] = {
357246,
366486,
},
["Invocar a Baya Lunar"] = {
357250,
},
["Reúne a los aliados de pacto"] = {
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
["Patada circular coladragón"] = {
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
["Contemplación de astros"] = {
357276,
},
["Desaparecer Pulsar"] = {
357277,
},
["Brisa letal"] = {
357278,
357279,
357282,
357283,
},
["Fuente de dolor"] = {
357280,
},
["Tajo energético"] = {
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
["Yugo del río"] = {
357286,
357288,
},
["Cartera de seguridad"] = {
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
["Guja nocturna"] = {
357320,
357322,
357529,
357671,
},
["Ventilación de calor"] = {
357321,
},
["Torrente de alma de llamas"] = {
357327,
357328,
357329,
357331,
357333,
},
["Rayos Solares"] = {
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
["Rayo Solar"] = {
357346,
},
["Escudo del destino"] = {
357354,
},
["Olacenizas"] = {
357356,
357357,
357422,
357423,
},
["Mayal ardiente"] = {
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
["Celda de lujo del Carcelero"] = {
357381,
357383,
},
["Descubriendo secretos"] = {
357382,
357385,
357386,
},
["Forjamentos llameantes"] = {
357387,
357388,
357389,
357390,
},
["Primer encuentro con Tal-Galan"] = {
357393,
},
["Explosión horrorosa"] = {
357394,
357396,
357397,
357398,
},
["¡Sorpresa de sir Denathrius!"] = {
357401,
},
["Salva de rayos de alma"] = {
357402,
},
["Canción disonante"] = {
357404,
},
["Invocar Demonio de Polvo"] = {
357405,
},
["Invocar Tanque de Carrera"] = {
357406,
},
["Invocar Deslizador Frenético"] = {
357407,
},
["Púas de caparazón teñidas de escarcha"] = {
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
["Ascuas llamaforjadas"] = {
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
["Semillas de fuego"] = {
357429,
357430,
357435,
},
["Solo contagioso"] = {
357436,
1244563,
},
["Primera pluma de auxiliar"] = {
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
["Pérdida del control con petróleo"] = {
357458,
},
["Proyección de las Fauces"] = {
357459,
},
["Reino de las sombras miniatura"] = {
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
["Caminata de Tal-Galan"] = {
357465,
},
["Carga Dispersora K.O. colocada"] = {
357466,
},
["Daño de Carga Dispersora K.O."] = {
357467,
},
["Festín permanente"] = {
357469,
},
["[DND] KO Scatterpack Trigger"] = {
357471,
},
["Utilería de reliquia de estrella"] = {
357472,
},
["[DNT] Artifact Collection"] = {
357473,
},
["Polvo umbrío"] = {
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
["Púa vital"] = {
357497,
},
["REUSE ME - Unused Spell"] = {
357501,
},
["Resguardo de la centinela"] = {
357502,
357504,
},
["Aplauso hielahuesos"] = {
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
["Atracción del Vacío"] = {
357518,
357651,
474475,
474482,
},
["[DNT] Sticks"] = {
357519,
},
["[DNT] Guitar"] = {
357523,
},
["Leyenda de la Fuente de Ánima"] = {
357528,
358935,
358936,
358937,
358939,
},
["[DNT] Player Pings Emeni"] = {
357530,
},
["Enjambre condenado"] = {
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
["Arrancar cuerda"] = {
357542,
},
["Fatalidad persistente"] = {
357544,
},
["Reliquia maldraxxi"] = {
357545,
},
["Personalizador de Racer 19.9.3"] = {
357546,
},
["Reliquia kyriana"] = {
357548,
},
["Reliquia de los Cazadores salvajes"] = {
357552,
},
["Kit de autopreservación"] = {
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
["Enseña del campeón"] = {
357575,
},
["[DNT] Teleport to Font of Fealty"] = {
357579,
},
["Maestría del campeón"] = {
357582,
},
["Brutalidad del campeón"] = {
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
["Armamentos dormidos"] = {
357590,
357592,
357593,
357594,
},
["Rasgadura gélida"] = {
357591,
},
["Añublo de alma en pena"] = {
357595,
358090,
358126,
358135,
359180,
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
["Posición del rompedor de asedio"] = {
357604,
357607,
},
["[DNT] Emeni Done Ping"] = {
357606,
},
["Daga de herida necrótica"] = {
357609,
},
["Niebla de las Fauces"] = {
357622,
},
["Soulforging"] = {
357623,
},
["Summon Test Bot"] = {
357624,
357625,
},
["Aliento de la guardiana"] = {
357628,
357630,
358834,
358835,
},
["Corriente de escalofrío mortal"] = {
357631,
357638,
},
["Consejo de los guerreros nocturnos"] = {
357632,
},
["[DNT] Hammering State"] = {
357637,
},
["Resguardo almaescarcha"] = {
357641,
},
["Light Params: Adamant Vaults"] = {
357642,
},
["Clon de Uther activo"] = {
357645,
},
["Clon de Uther desactivado"] = {
357647,
},
["Clon de Jaina activo"] = {
357648,
},
["Clon de Jaina desactivado"] = {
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
["Clon de Bolvar desactivado"] = {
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
},
["Poderío tortuoso"] = {
357672,
357673,
},
["Sujetando un champiñón"] = {
357676,
},
["Sword of Severing (Sound Only)"] = {
357680,
},
["Cólera del quebrantador de voluntades"] = {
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
["Roca aplastante"] = {
357697,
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
["Plumaje volcánico"] = {
357706,
},
["Columna volcánica"] = {
357707,
357708,
371789,
},
["[DNT] Spike Ball Teleport"] = {
357709,
},
["Cascada de horrores"] = {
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
["Campo defensivo"] = {
357738,
},
["Maw Power (Start at 15)  [DNT]"] = {
357744,
},
["[DND] RRR Set My Color"] = {
357746,
},
["Minigrue destrozador"] = {
357752,
},
["Sigilo de los kyrian"] = {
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
},
["Sigilo de los noctifeéricos"] = {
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
["Grito de gromit"] = {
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
["Cuerno del montero"] = {
357817,
357818,
},
["Colgante del mártir"] = {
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
["Acalorado"] = {
357823,
},
["Martirizado"] = {
357824,
},
["Vial de desesperación"] = {
357825,
357826,
},
["Mazo de sentencia"] = {
357829,
357830,
},
["Mazo de sentencia: Receso"] = {
357831,
},
["Palabras de pureza"] = {
357833,
357836,
},
["Manual de etiqueta incivilizada"] = {
357834,
},
["Interrupción brusca"] = {
357835,
},
["Tubo alimentador portátil"] = {
357842,
},
["Recolección de sigilos"] = {
357846,
},
["Alambique de diamante estabilizador"] = {
357847,
},
["Sello de apoyo"] = {
357848,
},
["Valor reforzado"] = {
357850,
},
["Agregar muerto"] = {
357851,
358114,
},
["Reforzamiento"] = {
357852,
},
["Alambique de diamante"] = {
357853,
357855,
},
["[DNT] I'ma Let You Finish But--"] = {
357854,
},
["Activar potenciamiento"] = {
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
["Las púas del rey estigio"] = {
357863,
357865,
},
["Hacha de batalla furiosa"] = {
357864,
357866,
357867,
},
["Torrente putrialma"] = {
357872,
357880,
},
["Explosión putrialma"] = {
357873,
357875,
357877,
357878,
357879,
357881,
},
["Sigilos obtenidos"] = {
357884,
},
["Esfera de ánima condensada"] = {
357888,
357945,
357946,
},
["Pedestal de arrogancia máxima"] = {
357889,
357892,
357894,
359119,
},
["Air: Summon Toy [DNT]"] = {
357893,
},
["En presencia de la arrogancia"] = {
357895,
},
["Baluarte desmoronado"] = {
357897,
357898,
},
["Ayuda del céfiro"] = {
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
["Gromit huelebotín"] = {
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
["Progreso de los Archivistas"] = {
357930,
},
["Vinculado a la tierra"] = {
357934,
},
["Códice de los Archivistas"] = {
357935,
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
["Clon de Thrall desactivado"] = {
357948,
},
["Resguardo aterramagos"] = {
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
["Corriente resbaladiza"] = {
357965,
357974,
},
["Cadenas perturbadoras"] = {
357967,
357975,
358601,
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
["Energía coalescente"] = {
357981,
},
["Arrebatar esperanza"] = {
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
["Tormenta de almas desatadas"] = {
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
["Esencia de las Fauces"] = {
358029,
358030,
358031,
358032,
358033,
},
["Destino perfecto"] = {
358035,
358037,
},
["Moquitos coagulados"] = {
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
["Olas de dolor"] = {
358055,
358057,
358061,
},
["Bombardeo jurafauces"] = {
358063,
358065,
358066,
},
["Bombardeo de niebla oscura"] = {
358064,
358067,
},
["Invocar sigilo noctifeérico"] = {
358071,
},
["Ventisca esclavizada"] = {
358072,
},
["Persecución del despellejador"] = {
358073,
358074,
358076,
358078,
},
["Invocar sigilo necroseñor"] = {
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
["Invocar sigilo venthyriano"] = {
358083,
},
["Player Running Back to Try Again (DNT)"] = {
358087,
},
["Embate despellejador"] = {
358088,
},
["Tomo de pecados pequeños"] = {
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
["Sinfonía de miseria"] = {
358096,
358097,
},
["Descarga de miseria"] = {
358098,
},
["[DNT] Bounty Escapes"] = {
358099,
},
["Sigilos obtenidos (Fin de canalización)"] = {
358100,
},
["Niebla oscura"] = {
358101,
358102,
358103,
358104,
439605,
},
["Té favorito de Theotar"] = {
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
["Forja de los progenitores"] = {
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
["Cuchillas de alma en pena"] = {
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
["Infundido con ánima"] = {
358188,
},
["Phantasma persistente"] = {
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
["Maestro del Fuelle"] = {
358203,
},
["Llamas del Fuelle"] = {
358204,
},
["Rajadura incineradora"] = {
358205,
},
["Arma fauceforjada"] = {
358206,
358207,
358217,
358218,
358221,
358222,
},
["Alabarda fauceforjada"] = {
358208,
358209,
358210,
},
["Cuchilla fauceforjada"] = {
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
["Invocar estigia en llamas"] = {
358240,
},
["Tabla de surf radical"] = {
358244,
395789,
},
["Extractor de núcleos de Firim"] = {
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
["Buscaolas de la Quelonia"] = {
358251,
},
["Adamant Vaults Bonus Toast"] = {
358253,
},
["Mordedura de baba"] = {
358254,
},
["Use Attack Fist 1H Off"] = {
358257,
},
["Recuperar equilibrio"] = {
358263,
},
["Ajustar posición de pies"] = {
358266,
},
["Neomota cargada"] = {
358276,
},
["Susurros de los Eternos"] = {
358277,
},
["Olas incesantes"] = {
358280,
},
["See Reward [DNT]"] = {
358282,
},
["Reward Received [DNT]"] = {
358283,
},
["Agregar afijo de piedra angular: Atormentado"] = {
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
["Disminución de energía"] = {
358301,
},
["Ping Ve'nari To Move (DNT)"] = {
358304,
},
["Detonación entrópica"] = {
358307,
},
["¡Ritmo acelerado!"] = {
358311,
359019,
},
["Caminamuerte almatorturada"] = {
358319,
},
["Poder \"prestado\""] = {
358320,
},
["Cadenas vinculantes"] = {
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
["Alarido perturbador"] = {
358344,
384365,
384367,
},
["[DNT] Strength to Weakness Abandon"] = {
358346,
},
["Embate abrumador"] = {
358348,
},
["Efigie de tormento"] = {
358353,
358357,
358358,
358359,
358361,
},
["Falla devoramundos"] = {
358363,
358374,
358375,
358996,
},
["Orbe devoramundos"] = {
358370,
},
["Plaga giratoria"] = {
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
["Tempestad del evocallamas"] = {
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
["Escudo de alma coagulada"] = {
358436,
},
["Iluminado"] = {
358441,
1217242,
1236652,
1273512,
},
["Aliento almaforjado"] = {
358444,
},
["Llama almaforjada"] = {
358445,
},
["Jinetes caídos"] = {
358446,
359018,
},
["Tormenta de ascuas almaforjadas"] = {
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
["Gemido discordante"] = {
358481,
},
["Oleada horrorífica"] = {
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
["Arrastre"] = {
358494,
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
["Agarre debilitante"] = {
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
["Vórtice de la muerte"] = {
358510,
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
["Invocar a Yu'lon, la Dragona de Jade"] = {
358521,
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
["Aumento de botín de reliquias"] = {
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
["Mid Obet"] = {
358555,
},
["[DNT] Dock Introductions"] = {
358557,
},
["Aliento de compañero dragón"] = {
358561,
},
["Tutelaje severo"] = {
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
["Escáner de seguridad"] = {
358563,
358599,
},
["Explosión fatal"] = {
358573,
},
["Doble engañoso"] = {
358576,
358577,
358578,
358581,
},
["Tortura dolorosa"] = {
358579,
},
["Avance jurafauces"] = {
358580,
358582,
},
["Tempestad del Revelador"] = {
358583,
358584,
358585,
},
["Bomba de esencia"] = {
358587,
1236792,
1236803,
},
["[DNT] Dominated"] = {
358591,
},
["Filo destellante"] = {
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
["Reset Ritual on Quest Abandon [DNT]"] = {
358605,
},
["Gritos resonantes"] = {
358612,
358614,
},
["Embate disecado"] = {
358628,
},
["Fichas de la guía de calabozos"] = {
358629,
},
["Carga desgastante"] = {
358636,
},
["Fragor de trueno"] = {
358637,
358638,
},
["Brebaje levitante"] = {
358643,
},
["Balas ardientes"] = {
358645,
},
["[DNT] Nadjia Clone Ping"] = {
358651,
},
["Atormentador derrotado"] = {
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
["Terminar misión: Atormentador derrotado"] = {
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
["Jaithys, la Espada de la prisión"] = {
358682,
},
["Penitencia del Rey Caído"] = {
358683,
},
["Oscuridad del alma"] = {
358690,
358692,
},
["Ira del alma"] = {
358691,
358693,
},
["Conducto de las sombras"] = {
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
["Escriba de runas"] = {
358700,
358701,
358702,
},
["Autorreplicación"] = {
358714,
},
["Mordedura presta"] = {
358725,
358730,
},
["Colmillo brillante"] = {
358726,
},
["Flamas de la forja"] = {
358728,
359033,
},
["[DNT] De-level Keystone"] = {
358754,
360058,
418452,
},
["Channel: Earth Orb (From Ground) [DNT]"] = {
358757,
},
["Destino destruido"] = {
358758,
388116,
},
["Torbellino iracundo"] = {
358762,
358763,
},
["Hambre incontenible"] = {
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
["Grito negro"] = {
358769,
},
["Dolor insoportable"] = {
358770,
},
["Vínculos de miseria"] = {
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
["Vínculo de miseria"] = {
358780,
358782,
},
["Spear of Bastion Visual"] = {
358785,
358789,
},
["[DNT] Set Keystone Map: The Necrotic Wake"] = {
358790,
},
["Check for Players - 60 Yards"] = {
358792,
},
["Xira, la Embustera"] = {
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
["Comprobar jugadores - 60 m"] = {
358824,
},
["Cosmetic - Hearts Zzz"] = {
358826,
},
["[DNT] Eye Death"] = {
358838,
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
["El Promontorio del Ojo"] = {
358866,
},
["Pepinilllo"] = {
358882,
},
["Oswald"] = {
358883,
},
["Sassafras"] = {
358884,
},
["Goblin"] = {
358885,
},
["Gofre"] = {
358887,
},
["Panqueque"] = {
358888,
},
["Panacea imperfecta"] = {
358889,
358890,
358891,
},
["Vial de sangre de Nurgash"] = {
358901,
},
["[DNT] Generic Door Collision Safety"] = {
358902,
},
["Una historia de Maldraxxus"] = {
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
["Calavera de demonio"] = {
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
["Especia única de Myza"] = {
358916,
},
["Espada equilibrada"] = {
358917,
},
["Réplica perfecta de Remornia"] = {
358918,
},
["Estabilizando Portón de la muerte"] = {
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
["Vigilancia de la guardia de los Natonocturno"] = {
358927,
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
["Pulverización"] = {
358948,
379492,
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
["Tendón de voluta de ánima"] = {
358958,
},
["Emplumado de flecha etéreo"] = {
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
1264693,
},
["Viento oscuro"] = {
358980,
},
["Grito retorcido"] = {
358983,
},
["[DNT] OOC Visual"] = {
358984,
},
["[DPT] Vanish Check"] = {
358987,
},
["JZB Test - AT - Level 04"] = {
359000,
},
["JZB Test - AT - Level 05"] = {
359001,
},
["Forjado en la luz - Disolver"] = {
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
["Visual de escudo de energía de negociante"] = {
359026,
},
["Dragon Companion Leap Up"] = {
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
["Aparición del suelo"] = {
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
["Legion Timewalking Marker"] = {
359069,
363386,
1214713,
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
["Automa vacío controlado"] = {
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
["Insignia de la Legión"] = {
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
["[DNT] Credit: Nu-arak"] = {
359097,
},
["[DNT] Activate GCD"] = {
359115,
391221,
},
["Broker Carry Crate Aura"] = {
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
["Criptas cósmicas 1"] = {
359139,
},
["Criptas cósmicas"] = {
359140,
359141,
359268,
},
["Need: Resource 1 [DNT]"] = {
359142,
},
["Criptas cósmicas 2"] = {
359143,
},
["Ping Add"] = {
359145,
},
["[DNT] Credit: Pari Defended"] = {
359146,
},
["Fase bestiaria"] = {
359148,
},
["No autorizado"] = {
359149,
},
["[PH] Test: Summon"] = {
359153,
359157,
359161,
359162,
359200,
},
["Fuga de alma"] = {
359154,
},
["Choice: Black Dragon - Assault Forge [DNT]"] = {
359155,
},
["Choice: Black Dragon - Assault Barricade [DNT]"] = {
359160,
},
["Boostland Scenario Step"] = {
359163,
},
["Objective: Ritual [DNT]"] = {
359165,
},
["Escudo del rompedor de asedio"] = {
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
["Nube de progenio"] = {
359212,
},
["Ataque al Fuerte Matadragones"] = {
359214,
},
["Líneas de tormento"] = {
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
["Vombata cuoreluz"] = {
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
["Vombata ornamentado"] = {
359232,
365068,
},
["Rey magma darjonic"] = {
359234,
},
["Forma de recolección"] = {
359235,
360859,
362610,
368835,
419938,
},
["Forma de reubicación"] = {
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
["Red de teletransporte del mirador"] = {
359246,
},
["Cancelar Revelado"] = {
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
["Criptas cósmicas 4"] = {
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
["Protovenado consagrado"] = {
359276,
},
["Corcel de Zereth hendido"] = {
359277,
365042,
},
["Trotamuertes"] = {
359278,
365045,
},
["Mota genesíaca"] = {
359281,
},
["[DNT] Kill Credit: Scryer"] = {
359283,
},
["Mochila de Navarro"] = {
359307,
},
["Configuración protofórmica manifiesta"] = {
359314,
},
["Wen Lo, el colmillo del río"] = {
359317,
},
["Tomo de hechizos volador"] = {
359318,
},
["Central Circle Area Trigger Test"] = {
359331,
},
["Pillar Hole Area Trigger Test"] = {
359332,
},
["Caldera vacía de sopa de piedra"] = {
359333,
359340,
364567,
364608,
},
["Descarga reformante"] = {
359334,
},
["Ventana de construcción: Caldero de sopa de piedra"] = {
359335,
},
["Preparar caldera de sopa de piedra"] = {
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
["Configuración de reconstitución"] = {
359343,
},
["[DND] Dance Crew A - Represent!"] = {
359344,
},
["[DND] Dance Crowd Cheer"] = {
359345,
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
["Explosión en el techo"] = {
359360,
},
["Avespoide alabronce"] = {
359364,
365047,
},
["Credit - Animaflow Used  [DNT]"] = {
359365,
},
["Zumbido"] = {
359366,
365048,
},
["Rencoria forjada"] = {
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
["Raptora fauceliente"] = {
359372,
365051,
},
["Zambullidor raptora"] = {
359373,
365052,
},
["Resguardo neutralizador"] = {
359374,
359375,
359414,
},
["Helícido de bronce"] = {
359376,
365073,
},
["Prototipo de fugazópodo fallido"] = {
359377,
365074,
},
["Helícido escarlata"] = {
359378,
365076,
},
["Aurélida brillante"] = {
359379,
},
["Acechaabismos"] = {
359380,
},
["Aurélida críptica"] = {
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
["Reptador genesíaco"] = {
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
["Caminamuerte necrodistorsionado"] = {
359407,
},
["Beso divino de Ohn'ahra"] = {
359408,
395644,
},
["Nutruk de comerciante de Iskaara"] = {
359409,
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
["Bufónido placaáurea"] = {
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
["Núcleo de automa"] = {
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
["Recolectando datos"] = {
359462,
},
["Conquista la pista"] = {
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
["Protocerrojo fugal"] = {
359488,
366046,
366108,
},
["Moler primera flor en masa"] = {
359490,
},
["Prospección en masa de progenio"] = {
359492,
},
["Vinculación estigia"] = {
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
["Desocultador"] = {
359507,
},
["[DNT] Ping Taelia"] = {
359508,
},
["Anima Cell Spawn Cover [DNT]"] = {
359509,
},
["Yelmo de dominación"] = {
359513,
359591,
359691,
363749,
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
["Catalizador de la creación"] = {
359534,
368843,
368966,
368967,
368968,
},
["Catalizador de la creación 1"] = {
359535,
},
["Catalizador de la creación 2"] = {
359536,
},
["Embate disuasivo"] = {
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
["Corcel de Zereth carcinado"] = {
359545,
},
["Cebo de placodermo precursor"] = {
359558,
},
["Invocar arquetipo de enfoque"] = {
359559,
},
["[DNT] First Fragment"] = {
359563,
359564,
359583,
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
["Scouting Map - Torghast  Choice Complete"] = {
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
["Las Fauces: Salto a Torghast"] = {
359581,
359582,
},
["JDP - Test - Enchants"] = {
359584,
},
["Ingresando"] = {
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
["Derresolución"] = {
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
["Dracovulpis liberado"] = {
359622,
},
["Golpe marchitante"] = {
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
["Dispersión de tromba"] = {
359653,
359684,
},
["[DNT] Reforge the Helm"] = {
359654,
},
["Égida de la Devoratormentas"] = {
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
["Mordisco frenético"] = {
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
["Hechizo de equipo"] = {
359678,
359719,
360131,
},
["Equipo de refuerzo de escudo"] = {
359679,
},
["[DND] Awaken Visual"] = {
359680,
},
["Kill Credit: Q5 Door [DNT]"] = {
359695,
},
["Oleada de desintegración"] = {
359698,
359704,
},
["Infusión de enigmeto"] = {
359699,
},
["Vestigio del Eterno"] = {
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
["Invocación: Gigante jurafauces"] = {
359711,
359712,
},
["Door Shield [DNT]"] = {
359718,
},
["Haz rompeluz"] = {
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
["Montar a Kbato"] = {
359726,
359730,
},
["Contrato: Los Iluminados"] = {
359731,
},
["Pisotón atrapante"] = {
359733,
},
["Explosión demoledora"] = {
359734,
360010,
},
["Machaque rompedor"] = {
359743,
},
["Ataque retumbante"] = {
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
["Invocar arquetipo de descubrimiento"] = {
359760,
},
["Colocando petronato"] = {
359762,
},
["Kbato kai"] = {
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
["Madriguera voraz"] = {
359770,
359777,
364893,
366399,
},
["Beastwarrens Hunt"] = {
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
["Polvo efimerial"] = {
359778,
360104,
360106,
},
["Residuo baboso"] = {
359779,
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
["Contrato: Negociantes Iluminados"] = {
359786,
},
["[DNT] Warning Aura A"] = {
359787,
},
["Hidrolia media a baja"] = {
359788,
},
["Hidrolia baja a media"] = {
359789,
},
["Hidrolia media a alta"] = {
359790,
},
["Núcleo imbuido"] = {
359792,
359800,
359803,
360027,
},
["Brotes revoloteantes"] = {
359793,
361361,
},
["Hidrolia alta a media"] = {
359795,
},
["Hidrolia baja a alta"] = {
359796,
},
["Quest Launch - Ch 7 Breadcrumb Quest  \"Our Only Hope\" (MDE)"] = {
359798,
},
["Periodic Push - Breadcrumb Name \"Our Only Hope\""] = {
359799,
},
["Hidrolia alta a baja"] = {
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
["Invocar vombata excavador"] = {
359813,
},
["Aura amenazante"] = {
359815,
364874,
},
["Vuelo de ensueño"] = {
359816,
362361,
362362,
363502,
},
["Sigilo venthyriano"] = {
359818,
},
["Crecimiento progenitor"] = {
359822,
362574,
364363,
},
["Fragmentarse"] = {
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
["Control del robot progenitor"] = {
359826,
},
["Sacudida polvorienta"] = {
359829,
},
["Progenitor Bot Area Trigger - Damage"] = {
359830,
},
["Tarácnido de Pocopoc"] = {
359831,
},
["9.2 Carry Orb"] = {
359832,
},
["Salir del robot progenitor (teletransporte)"] = {
359833,
},
["Salir del robot progenitor (sin teletransporte)"] = {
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
["Sigilo de necroseñor"] = {
359838,
},
["Sigilo kyriano"] = {
359839,
},
["9.2 Use Orb"] = {
359841,
},
["Tejesueños enmarañado"] = {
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
["Columnas en el medio"] = {
359853,
},
["Columnas abajo"] = {
359854,
},
["Drakks"] = {
359855,
},
["Arrojar \"arma\""] = {
359859,
359860,
},
["Invocar arquetipo de movimiento"] = {
359863,
},
["Vombata de Pocopoc"] = {
359866,
},
["Poción de sanación cósmica"] = {
359867,
359870,
},
["Maniobra de barrida"] = {
359871,
359873,
364144,
},
["Permanent Feign Death (Sleep Anim Kit + Stun) (No Movement)"] = {
359877,
},
["Geomental de Pocopoc"] = {
359878,
},
["Arrojar robot"] = {
359880,
359886,
},
["9.2 Carry Bot"] = {
359884,
},
["Runa vantus: Sepulcro de los Primeros"] = {
359889,
359890,
},
["Runa vantus: Sistema de defensa progenitor"] = {
359892,
359893,
},
["Invocar arquetipo de animación"] = {
359898,
},
["Columna de colisión"] = {
359899,
359900,
369387,
369388,
},
["Estallido de polvo"] = {
359902,
359904,
359905,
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
["Marcar Emeni"] = {
359926,
},
["In Area"] = {
359928,
},
["Expender códice de conocimiento"] = {
359931,
},
["[PH] Color Picker"] = {
359935,
},
["Alma de pollo"] = {
359938,
359939,
},
["Camuflaje refractivo"] = {
359942,
},
["Revelar la verdad"] = {
359944,
},
["Ignición de rayos gemelos"] = {
359946,
},
["Rayos gemelos"] = {
359947,
361890,
},
["Furia de automa"] = {
359948,
},
["Invocar: Anélido"] = {
359952,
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
["Garras absorbentes"] = {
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
["Fauces de falla"] = {
359975,
359976,
},
["Machaque integrador"] = {
359977,
},
["Dismiss Core Bot (DNT)"] = {
359984,
},
["Impacto efimerial"] = {
359985,
359986,
360023,
360024,
360029,
360094,
360129,
360130,
},
["Torrente protofórmico"] = {
359987,
363018,
364652,
368853,
},
["Comido"] = {
359991,
},
["Invocación: Conejito de polvo"] = {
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
["Emblema de contención"] = {
360005,
360011,
360368,
360383,
360387,
},
["Nube carroñera"] = {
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
["Núcleo de automa regulado mágicamente"] = {
360007,
360072,
360073,
360074,
},
["Cielos familiares"] = {
360009,
366646,
},
["Protoentramado cósmico"] = {
360013,
360045,
361020,
361394,
},
["Infusión: Purificación de cadáver"] = {
360014,
360046,
360065,
360942,
360943,
},
["Piedra armonizadora laélica"] = {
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
["Zona efimerial"] = {
360025,
},
["Marcar Saezurah"] = {
360026,
},
["En búsqueda del alijo del traidor"] = {
360030,
},
["Conejito de polvo"] = {
360031,
},
["Cancel Summon: Dust Bunny"] = {
360032,
360034,
},
["[DND] Aggressive Coroutines Activated"] = {
360033,
},
["[DNT] Ping Summoned Bunny"] = {
360035,
},
["Marcar Peligos"] = {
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
["Invocar aguilucho"] = {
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
440120,
440121,
440122,
},
["Throw Explosive [DEPRECATED]"] = {
360051,
360052,
},
["Saeta encadenada"] = {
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
["Pococpoc rodante"] = {
360063,
},
["Fauceungido"] = {
360066,
360294,
361471,
364982,
},
["Biting Cold [DNT]"] = {
360068,
},
["Carnage [DNT]"] = {
360071,
},
["Detonación regulada mágicamente"] = {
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
["Extensiones de vela de aire puro"] = {
360088,
360367,
360975,
},
["Vómito ácido"] = {
360092,
360093,
360448,
360449,
360450,
360451,
364906,
366086,
366087,
},
["Aullido inhibidor"] = {
360096,
},
["Enfermedad de teletransporte"] = {
360098,
},
["Receptáculo"] = {
360100,
411422,
},
["Núcleo misterioso"] = {
360103,
},
["Retirar núcleo de automa"] = {
360105,
},
["Fisura efimerial"] = {
360113,
360114,
361002,
367838,
},
["Máquina de interludio de olvido A"] = {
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
["Elegir aguilucho"] = {
360121,
},
["Elegir protector"] = {
360122,
},
["Estandarte atormentado del oportuno"] = {
360123,
360124,
},
["Matriz genesíaca errática"] = {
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
["Protocerrojo toccatiano"] = {
360133,
},
["Máquina de interludio de olvido B"] = {
360136,
},
["Máquina de interludio de olvido C"] = {
360137,
},
["Peso de la creación"] = {
360138,
360144,
},
["Máquina de interludio de olvido D"] = {
360139,
},
["Máquina de interludio de olvido E"] = {
360140,
},
["Máquina de interludio de olvido F"] = {
360141,
},
["Sacrificio forzado"] = {
360143,
360147,
},
["Turbación temible"] = {
360145,
360146,
366633,
366634,
},
["Estallido siniestro"] = {
360148,
360212,
366474,
366475,
366635,
},
["Depraved Gating Aura"] = {
360152,
},
["Chest Unlocked"] = {
360153,
364401,
365290,
370679,
},
["Brisatrapado"] = {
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
["Alas relucientes"] = {
360184,
},
["Sobrecarga cósmica"] = {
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
["Protocerrojo glissandiano"] = {
360196,
360197,
365273,
},
["Unlock"] = {
360198,
364397,
364411,
395826,
},
["Púa de la creación"] = {
360201,
360202,
360203,
360224,
},
["Fragmentar forma"] = {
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
["Descarga cósmica"] = {
360228,
366387,
366685,
470222,
1281764,
1286241,
},
["Salto de la Reina del invierno"] = {
360231,
},
["Resolución dividida completa"] = {
360236,
},
["Forma colapsada"] = {
360240,
},
["Sueños perturbadores"] = {
360241,
360262,
},
["Salto del Primus"] = {
360243,
360550,
370047,
},
["Salto de Arconte"] = {
360245,
360544,
370048,
},
["Repulsión de automa"] = {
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
["Descarga de pesadumbre"] = {
360259,
361251,
364240,
},
["[DNT] Automa Explosion"] = {
360263,
},
["Pilar de confluencia"] = {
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
["Sobrecarga de automa"] = {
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
["Set Floor Layout P1"] = {
360301,
},
["Enjambre de las sombras"] = {
360303,
360304,
},
["Restablecer árbol de talento"] = {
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
["Lustre para armadura resistente"] = {
360318,
361118,
},
["A la oscuridad"] = {
360319,
363275,
363276,
},
["Centinela represivo"] = {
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
["Poderío cósmico"] = {
360322,
361490,
},
["[DNT] Visible Invisibility Aura"] = {
360331,
},
["Erupción cósmica"] = {
360335,
365882,
},
["Infiltrando"] = {
360337,
440319,
},
["Mount Speed Mod: Legendary Flying/Underwater Mount"] = {
360339,
},
["Mucosa pegajosa"] = {
360340,
362897,
362899,
401205,
},
["Mantener invocación: Nadjia, la Hojaniebla"] = {
360342,
},
["Inundación reprocesadora"] = {
360349,
360352,
360510,
},
["Visual Effect"] = {
360350,
375645,
},
["Barrera de caparazón"] = {
360351,
361447,
},
["Ritual de oseína"] = {
360354,
},
["Conversión de energía"] = {
360355,
360357,
360361,
360362,
366687,
},
["Portal In"] = {
360358,
385074,
},
["Repulsor de puerta"] = {
360363,
},
["Luz vacua"] = {
360364,
},
["[DNT] Site Vo Lock Visual"] = {
360369,
},
["Azote de dominación"] = {
360372,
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
459986,
},
["Toque dominante"] = {
360382,
360430,
},
["WIDGET WORKSHOP Dummy Aura - (ADC)"] = {
360385,
},
["Mount Speed Mod: Epic Flying/Underwater Mount"] = {
360388,
},
["Invocar arquetipo de serenidad"] = {
360389,
},
["Mount Speed Mod: Standard Flying/Underwater Mount"] = {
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
["Vacío en colapso"] = {
360405,
360411,
366078,
},
["Muerte de caída"] = {
360406,
},
["Eyección de núcleo"] = {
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
["Estallido mental"] = {
360420,
362202,
},
["[DNT] Skolex Beauty Stuff"] = {
360422,
},
["Terreno profano"] = {
360425,
374271,
},
["Recorrido privado"] = {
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
["Transportador mortis"] = {
360454,
360463,
360477,
360488,
},
["Respecting Jani"] = {
360455,
},
["Alma de sáurido"] = {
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
["Arrojar núcleo inestable"] = {
360465,
360469,
367630,
},
["Rastreador de salud de Azeroth"] = {
360467,
},
["[DNT] Combo Breaker"] = {
360474,
},
["[DNT] Permanent Feign Death (NO Stun, Untrackable, Immune) - Conditioned Anim Visual"] = {
360487,
},
["Infiltración"] = {
360496,
360498,
360516,
360601,
360602,
360678,
360680,
360759,
361528,
363172,
365157,
365158,
},
["Activador de visibilidad de Azeroth"] = {
360507,
},
["Protorred con pinchos"] = {
360508,
},
["Pinchos de protorred"] = {
360509,
},
["Tendones de aceleración"] = {
360511,
},
["Exomucus evolucionado"] = {
360514,
},
["Mapa de exploración de las Tierras de las Sombras"] = {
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
["Rayo de ruina"] = {
360525,
360589,
},
["Q4 Wave End Conversation [DNT]"] = {
360526,
},
["Agua cósmica"] = {
360527,
},
["Mapa de exploración de las Islas Quebradas"] = {
360532,
},
["Melee Replacement Aura"] = {
360533,
},
["Bastón azotador del Carcelero"] = {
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
["Marca del terrorciélago acechapenumbra"] = {
360542,
360543,
},
["Marca de la polilla de Ardenweald resplandeciente"] = {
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
["Desmaterialización"] = {
360560,
453199,
461456,
461498,
1235581,
1239327,
},
["Dif'cil"] = {
360567,
},
["Yugo marchitante"] = {
360568,
360570,
360576,
},
["Forma desestabilizada"] = {
360573,
},
["Estampar"] = {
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
["Campo de desecación"] = {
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
["Legion Invasion Cosmetics"] = {
360611,
},
["Activador de forja de Firim"] = {
360614,
},
["Haciendo guardia"] = {
360616,
},
["Estratagema de ubicación de restos"] = {
360617,
366766,
},
["Tallar detalles"] = {
360619,
},
["Arma del Primus"] = {
360620,
},
["Immortal Commander Periodic"] = {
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
["Toque mortal del tallarrunas"] = {
360636,
360687,
360688,
360698,
360700,
360877,
366893,
},
["Immortal Commander Summon Demons"] = {
360637,
},
["[DNT-TEST] Happy Balloon Day!"] = {
360639,
},
["[DNT] Summon Mount Set Training"] = {
360641,
},
["Alineación"] = {
360645,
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
["Reconfigurar"] = {
360649,
360650,
360887,
},
["Scouting Map - Battlegrounds Choice Complete"] = {
360652,
},
["Escena: Orgullo"] = {
360653,
},
["Dron de punto de defensa"] = {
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
["Recordatorios abrasadores"] = {
360673,
360679,
},
["Recordatorio abrasador"] = {
360676,
},
["Llamas fugaces"] = {
360677,
},
["Botas de babamántico aprendiz"] = {
360685,
360686,
},
["Influencia de dominación"] = {
360689,
},
["Invocar arquetipo de multiplicidad"] = {
360691,
},
["Faucecoz"] = {
360692,
},
["Reforzar voluntad"] = {
360694,
360696,
},
["Inmune a encantos"] = {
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
["Falla de la muerte"] = {
360702,
360703,
360704,
360705,
360706,
360742,
},
["Retumbos"] = {
360713,
369887,
369891,
369892,
415155,
},
["Deathrift Four Stacks"] = {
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
["Consumo cósmico"] = {
360721,
},
["Engendrar mano"] = {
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
["Bajar de Kbato"] = {
360747,
},
["Cebo de aurélida"] = {
360750,
368790,
369848,
369849,
},
["[DNT] Ping Conversation"] = {
360756,
360757,
},
["Alma liviana"] = {
360758,
},
["Deathrift Three Stacks"] = {
360761,
},
["Deathrift Two Stacks"] = {
360762,
},
["Deathrift One Stacks"] = {
360763,
},
["Esencia de expulsión"] = {
360767,
},
["[DNT] Conversation Delay"] = {
360768,
360769,
366851,
378923,
443806,
},
["Nova de falla de la muerte"] = {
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
["Inestabilidad cósmica"] = {
360790,
365383,
365989,
},
["Llamado de ascensión"] = {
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
["Invocar arquetipo de metamorfosis"] = {
360800,
},
["Vuelo a Fortaleza de la Perdición"] = {
360802,
360807,
},
["Vuelo a Desmoterón"] = {
360803,
360809,
},
["Sonambulismo"] = {
360806,
},
["Llamado a las fuerzas de invasión"] = {
360812,
},
["Manifestación de automa de adquisición"] = {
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
["Manifestación de automa detallador"] = {
360816,
360817,
360818,
},
["Invocar comandante inmortal"] = {
360820,
360821,
},
["Beacon Lockout Aura A"] = {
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
["Cancel Dancing Shoes [DNT]"] = {
360833,
},
["Summon the Koh Jiro [DNT]"] = {
360834,
},
["Moco persistente"] = {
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
["Vapuleo de odio"] = {
360856,
},
["Frenesí de la batalla"] = {
360857,
},
["Miseria potenciada"] = {
360862,
},
["Acumular miseria"] = {
360863,
},
["Phase Slide"] = {
360865,
},
["Slide"] = {
360866,
},
["Configuración protofórmica de requisa"] = {
360867,
},
["Requisa"] = {
360869,
},
["Varita de escarcha"] = {
360872,
},
["Golpe remolino"] = {
360875,
},
["Destrucción inminente"] = {
360876,
370781,
411055,
459537,
459574,
},
["Reducción de materia"] = {
360878,
},
["Defensas antiguas"] = {
360879,
},
["Marca del terrorciélago regio"] = {
360880,
360881,
},
["Marca del cuervo alaocaso"] = {
360882,
360883,
},
["Marca del venado rúnico nocturno"] = {
360885,
360895,
},
["Halo de creación"] = {
360891,
},
["Marca de la polilla de Ardenweald sable"] = {
360899,
360900,
},
["Explosión refractada"] = {
360906,
366691,
366692,
366693,
},
["Disfraz de señor del terror"] = {
360911,
},
["Crescendal prestado"] = {
360916,
365387,
365390,
365397,
365404,
365414,
},
["Vientos de tormenta"] = {
360917,
376726,
376728,
376729,
376730,
376732,
},
["I Can Drain This Animate [DNT]"] = {
360925,
},
["Atrapando aleteador del valle"] = {
360926,
},
["Usar red feérica"] = {
360936,
},
["Polilla brillante"] = {
360937,
},
["Sobrecarga del catalizador de la creación"] = {
360945,
367170,
},
["Aura de 7 runas doradas"] = {
360946,
},
["Asalto temerario"] = {
360947,
360948,
},
["Visión potenciada"] = {
360949,
},
["Draco de las Tierras Altas"] = {
360954,
},
["Pacto bestial"] = {
360955,
},
["Tromba impactante"] = {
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
["Explorando ubicación"] = {
360962,
366319,
366320,
366321,
366322,
},
["Punta de lanza"] = {
360966,
360972,
378957,
389881,
459690,
1221386,
},
["Escáner de reliquia"] = {
360976,
},
["Invocar arquetipo de depredación"] = {
360986,
},
["Q9 Conversation [DNT]"] = {
360997,
},
["Ola de desintegración"] = {
360998,
360999,
361000,
361001,
},
["Liberación de efimeria"] = {
361004,
},
["Eliminafrutas"] = {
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
["Fruta cubierta"] = {
361014,
},
["Bloqueo de Runa de condenación"] = {
361015,
},
["Centinela hostil"] = {
361016,
},
["Hostilidad"] = {
361017,
},
["Sentir poder"] = {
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
["Tajo sangrante"] = {
361049,
},
["Cosmetic - Progenitor Beam Channel (DNT)"] = {
361050,
},
["Explosión de energía de los progenitores"] = {
361051,
},
["¡Fin del juego!"] = {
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
["Montar protosapo acelerado"] = {
361071,
361072,
361173,
361174,
},
["Salto alto"] = {
361073,
},
["Invocar bestia de río"] = {
361075,
},
["Invocar hidra"] = {
361076,
},
["Invocar cantaespín"] = {
361079,
},
["Salto de distancia"] = {
361080,
},
["Analizar falla"] = {
361081,
},
["Caída de rana"] = {
361084,
361086,
},
["Estandarte encriptado del oportuno"] = {
361085,
},
["Celeridad de hiperluz"] = {
361088,
367222,
},
["Recuerdo: Libre albedrío 01"] = {
361089,
},
["Estandarte velado del oportuno"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Recuerdo: Libre albedrío 02"] = {
361092,
365075,
},
["Recuerdo: Libre albedrío 03"] = {
361093,
364964,
},
["Reset ALL Covenant Redemption History"] = {
361094,
},
["Pilar de confluencia potenciada"] = {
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
["Invocar cantaespines"] = {
361125,
},
["Credit - Progenitor Power Bar Filled  [DNT]"] = {
361130,
},
["Recuerdo: Libre albedrío"] = {
361133,
361134,
361674,
364767,
365302,
},
["Vórtice de viento"] = {
361148,
415226,
415227,
415228,
415229,
},
["Roll Start-Roll-End"] = {
361153,
},
["[DNT] KC: Channel Rift"] = {
361154,
},
["Invocar arquetipo de supervivencia"] = {
361157,
},
["[DNT] Accept Quest QID64778"] = {
361161,
},
["Volver al punto alto"] = {
361164,
},
["Beholder Commander Periodic"] = {
361166,
},
["Beholder Commander Summon Demons"] = {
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
["Descarga de llamas viles"] = {
361170,
},
["Invocar bufónido saltarín"] = {
361171,
},
["Invocar combatiente eredar"] = {
361172,
},
["Anims: FlyStrafing"] = {
361177,
},
["Regreso en masa"] = {
361178,
461528,
},
["Alarmada"] = {
361179,
},
["Observar debilidades"] = {
361180,
},
["Empuñando"] = {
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
["Inundación reprocesadora potenciada"] = {
361196,
361197,
361198,
},
["Pacificación cósmica"] = {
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
["Calmada"] = {
361217,
456858,
},
["Invocación de los desmembrados"] = {
361218,
},
["Agarre doloroso"] = {
361221,
},
["Viaje al Crisol"] = {
361222,
},
["Con ayuda de Ardenweald"] = {
361224,
},
["Manos arriba"] = {
361228,
361230,
},
["Mina del castigador"] = {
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
["Arrojar guante"] = {
361233,
},
["Automa Core Summoned by Oracle (DNT)"] = {
361240,
},
["Anulación de paracaidismo"] = {
361247,
},
["[DNT] In the Grotto"] = {
361255,
},
["Con ayuda de Maldraxxus"] = {
361256,
},
["Con ayuda de Bastión"] = {
361258,
},
["Repulsión de la mina del castigador"] = {
361260,
368013,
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
["Montar vermis de ánima"] = {
361272,
},
["[DNT] Add All Fragments"] = {
361275,
},
["Salva inmovilizante"] = {
361277,
361278,
362347,
362354,
365894,
},
["[DNT] Kill Credit: Librarian in Place"] = {
361279,
},
["Pelea"] = {
361280,
1228173,
1228195,
1228233,
},
["Salto de Denathrius"] = {
361283,
},
["Mojado por las cataratas"] = {
361285,
},
["Salto de la cornisa de Denathrius"] = {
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
["Salto de borde de la Reina del invierno"] = {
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
["Red de ocultamiento"] = {
361306,
361307,
361308,
},
["Mandíbula ácida"] = {
361310,
361311,
},
["Mordedura robavida"] = {
361313,
},
["Spider Commander Periodic"] = {
361314,
},
["Spider Commander Summon Demons"] = {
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
["Invocar araña parásito"] = {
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
["Pulverizador de baba"] = {
361330,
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
["Jailer Test Pylon Spell"] = {
361349,
},
["Desaparición de núcleo"] = {
361352,
},
["[DNT] Hulk Damaged"] = {
361354,
361355,
},
["Percepciálico"] = {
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
["Celeriálico"] = {
361358,
366355,
367096,
367260,
},
["[DNT] Generic - Centaur - Falconeer Aura"] = {
361360,
},
["Arco de desintegración"] = {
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
["Ataque disuasivo"] = {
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
["Excavación térrea"] = {
361396,
460183,
},
["Reflejo exacto de Mal'ganis"] = {
361397,
},
["Invocar arquetipo de astucia"] = {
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
["Explosión de decadencia"] = {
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
["Peso de la vida"] = {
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
["Anular creación"] = {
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
},
["[DNT] Cancel Anduin's Memories"] = {
361473,
},
["Buscando jugadores"] = {
361476,
393555,
393558,
},
["Invocar protector automa"] = {
361477,
361478,
361480,
361482,
361483,
361484,
},
["Ajuste"] = {
361481,
448976,
},
["[DNT] Enable Toss Shard Extra Button"] = {
361491,
},
["Arrojar fragmento de fauceacero"] = {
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
["Fortaleza mental"] = {
361502,
},
["Teletransportar a la gesta de la Reina divina"] = {
361503,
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
["Marcador automa"] = {
361532,
361561,
},
["Invocar fénix"] = {
361535,
361536,
370787,
1249779,
},
["Invocar cuervo ígneo"] = {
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
["Reliquia de focalización"] = {
361542,
},
["Invocar magmamut"] = {
361545,
361547,
390330,
},
["Hidrolia baja a superalta"] = {
361546,
},
["Invocar elemental de lava"] = {
361549,
361550,
},
["[DND] Pocopoc Sad"] = {
361554,
},
["Hidrolia superalta a baja"] = {
361555,
},
["Escupitajo acre"] = {
361556,
362851,
362853,
},
["Automa Marker Ping"] = {
361558,
},
["Núcleo cósmico"] = {
361559,
362770,
366614,
},
["Semilla marchitante"] = {
361560,
},
["Descarga de las Fauces"] = {
361563,
361564,
366180,
},
["[DNT] Die in Frost"] = {
361565,
},
["Semillas marchitantes"] = {
361566,
361567,
361568,
},
["Tromba necrótica"] = {
361571,
361613,
},
["Invocar arquetipo de malicia"] = {
361572,
},
["Hidrolia media a superalta"] = {
361574,
},
["Nova marchitante"] = {
361579,
361581,
},
["Aceleración giratoria"] = {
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
["Aceleración izquierda"] = {
361586,
},
["Ráfaga de efimeria"] = {
361588,
},
["[DND] Pocopoc is sad"] = {
361590,
},
["Energía de Pocopoc"] = {
361591,
},
["Justa potenciación"] = {
361592,
},
["Realineamiento de densidad"] = {
361594,
},
["Erupción efimerial"] = {
361597,
},
["Cargando matriz"] = {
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
["Hidrolia alta a superalta"] = {
361606,
},
["Hidrolia superalta a alta"] = {
361611,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Lich Cosmetic"] = {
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
["Pegote ambystano"] = {
361627,
},
["Cargando fragmento de fauceacero"] = {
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
["Defensa de Kodah"] = {
361663,
},
["Pylon In Use"] = {
361664,
},
["Out of Combat Pylon Mover"] = {
361666,
},
["Clone Target (DNT)"] = {
361668,
},
["[DNT] Axolotl Step Damage Aura"] = {
361670,
},
["Polvo de transportador mortis"] = {
361673,
},
["Misiles rompetierra"] = {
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
["Calamity State Visual"] = {
361685,
},
["Calamity Cast Visual"] = {
361686,
361687,
},
["Paso poderoso"] = {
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
["Convertir automa"] = {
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
["Cargando fragmento"] = {
361730,
361813,
361822,
361825,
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
["Infusión de reconocimiento"] = {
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
1228273,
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
["Iniciador de portal"] = {
361754,
},
["Bajo un hechizo vudú"] = {
361755,
},
["Amistad en común: Baronesa Vashj"] = {
361758,
},
["Comunión armónica"] = {
361759,
361763,
},
["Rayo de inspiración"] = {
361761,
361964,
},
["Amistad en común: Lady Baya Lunar"] = {
361764,
},
["Amistad en común: Mikanikos"] = {
361765,
},
["Amistad en común: La Condesa"] = {
361766,
},
["Amistad en común: Alexandros Mograine"] = {
361767,
},
["Amistad en común: Capitana de los Cazadores Korayn"] = {
361768,
},
["Amistad en común: Polemarca Adrestes"] = {
361769,
},
["Amistad en común: Rendle y Garrotero"] = {
361770,
},
["Amistad en común: Chufa"] = {
361771,
},
["Amistad en común: Guardián de criptas Kassir"] = {
361772,
},
["Amistad en común: Droman Aliothe"] = {
361773,
},
["[DNT] Prompt Glyph A"] = {
361774,
},
["Amistad en común: Gran maestro Vole"] = {
361775,
},
["Amistad en común: Kleia y Pelagos"] = {
361776,
},
["[DNT] Prompt Glyph B"] = {
361777,
},
["Amistad en común: Maestro de plagas Marileth"] = {
361778,
},
["Amistad en común: Sika"] = {
361779,
},
["Amistad en común: Cefalopétreo"] = {
361780,
},
["Pocopoc Controlled (DNT)"] = {
361781,
},
["¡Es hora de la fiesta!"] = {
361790,
},
["El alma de la fiesta definitiva"] = {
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
["Bendición noctifeérica"] = {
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
["Prontitud venthyriana"] = {
361807,
},
["Sigilo de Maldraxxus"] = {
361809,
361811,
},
["Poder de necroseñor"] = {
361810,
},
["[DND] Coreless Jiro - Flag Tracking Quest"] = {
361824,
},
["Azote de exiliado"] = {
361829,
},
["Don de los creatii"] = {
361831,
364879,
},
["Expulsión cósmica"] = {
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
["Mantener invocación: Antigua Ara"] = {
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
["Invocar a la antigua Ara"] = {
361851,
},
["Temblor cósmico"] = {
361853,
363994,
363996,
},
["Infortunio de calamidad"] = {
361855,
},
["Forja protofórmica"] = {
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
["Protección de picaduras"] = {
361868,
361896,
363819,
363821,
},
["Ataque subterráneo"] = {
361873,
},
["Channel Pocopoc to Big Orbs (DNT)"] = {
361878,
},
["Cancelar Poder nigromántico"] = {
361883,
},
["Rayo de cuatro dedos"] = {
361885,
361893,
361894,
},
["10 ofrendas de agradecimiento"] = {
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
["Recoger el fragmento de piedra angular"] = {
361899,
},
["Cargando un fragmento de piedra angular"] = {
361900,
},
["[DNT] Progenitor Dissolve"] = {
361902,
},
["Manifestación de las sombras"] = {
361913,
361915,
364996,
367881,
},
["FX Test Spell [DNT]"] = {
361914,
406986,
},
["Prisma fragmentado"] = {
361916,
368363,
368527,
368908,
},
["Pocopoc perspicaz"] = {
361917,
361926,
361927,
361928,
361968,
361969,
},
["Cargando matraz de agua"] = {
361919,
365331,
365432,
},
["Carga efimerial"] = {
361922,
361939,
362051,
362314,
362315,
},
["Abatido"] = {
361932,
},
["¡AVANCEN!"] = {
361936,
361942,
362868,
363786,
363808,
},
["Aplastado"] = {
361941,
363530,
364000,
364015,
441011,
442242,
442296,
1234251,
1244367,
1251019,
1285405,
1285909,
1293730,
},
["Pilar dominado"] = {
361944,
361994,
},
["Forma completa"] = {
361945,
},
["[DNT] Temp Raid Warning"] = {
361946,
},
["Cosmetic - Offhand Keystone"] = {
361947,
},
["Idioma verbal I"] = {
361948,
361961,
},
["1000 de ánima"] = {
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
["Infusión liberada"] = {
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
["Combinación de ataque"] = {
361983,
},
["Himno de los Eternos"] = {
361988,
365382,
},
["Pylon Dissolve out"] = {
361995,
},
["Setup"] = {
361996,
},
["Pylon Dissolve In"] = {
361997,
},
["Piqueta de automa"] = {
361998,
},
["Idioma metriano"] = {
362000,
},
["Trabajo de constructor"] = {
362001,
362002,
},
["Vulnerabilidad imbuida"] = {
362008,
},
["Fin de la eternidad"] = {
362012,
363542,
363543,
365725,
},
["Blasphemy Success Visual"] = {
362014,
},
["Cortina de sangre"] = {
362016,
362018,
362021,
362115,
},
["[DNT] Ping: Approach comment"] = {
362017,
362026,
362029,
362032,
1225488,
},
["Don de los genesii"] = {
362022,
},
["Don de los originii"] = {
362023,
},
["Dominación implacable"] = {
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
["Misiles rajatierra"] = {
362048,
369652,
369653,
369654,
369655,
369656,
369657,
},
["Vibración de pantalla"] = {
362049,
419124,
423303,
425482,
437959,
472050,
1226538,
1245710,
1251161,
1251162,
1251163,
1308245,
},
["Baluarte de voluntad"] = {
362053,
},
["Escarcha mordaz"] = {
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
["Comprender a jiro"] = {
362063,
},
["[DNT] Cancel Memorize"] = {
362065,
},
["Idioma - Metriano"] = {
362066,
},
["Idioma glífico 1"] = {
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
["Otorgar phantasma"] = {
362073,
},
["Eyección cósmica"] = {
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
["Ralentización al lanzar hechizos"] = {
362087,
},
["Irregularidad cósmica"] = {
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
["Espía de portales"] = {
362106,
362107,
},
["Portal Ping (DNT)"] = {
362108,
},
["Rastreador de portales"] = {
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
["Efimeria sobrecalentada"] = {
362114,
365389,
365994,
},
["Fragmentos efimeriales"] = {
362116,
362117,
362118,
362119,
365416,
},
["Cadáveres explosivos"] = {
362120,
362121,
362122,
362123,
362124,
362126,
362127,
362128,
},
["Pasos temblorosos"] = {
362129,
362130,
362131,
369883,
393394,
393395,
393397,
393399,
},
["Ánima tormentosa"] = {
362132,
362135,
364868,
365180,
365181,
365191,
366232,
366233,
366234,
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
["Crampones"] = {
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
["Autoridad incuestionable"] = {
362147,
362159,
362160,
364024,
364025,
364028,
},
["Mano servicial"] = {
362148,
413237,
},
["Falange ascendida"] = {
362149,
},
["Recuerdo doloroso"] = {
362151,
},
["Maestría de las sombras"] = {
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
["Descomposición maestra"] = {
362158,
},
["Juntos es mejor"] = {
362167,
},
["Embate de expulsión"] = {
362168,
362175,
},
["Conjunto: Placa de batalla de Cresta Cuervo"] = {
362169,
},
["Initial Monk"] = {
362170,
},
["Monóculo de Jeb"] = {
362176,
},
["Talco de agarre inagotable"] = {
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
["Miseria implacable"] = {
362192,
},
["Poción de escudo"] = {
362197,
372010,
},
["Atravesado"] = {
362200,
},
["Teletransporte de salida"] = {
362201,
364414,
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
["Begin Chapter 4 Stage 8 Quests"] = {
362223,
},
["Invocar aura de Jaina"] = {
362225,
},
["Invocar aura de Thrall"] = {
362226,
},
["Invocar a Dervichian"] = {
362229,
362230,
369730,
},
["Invocar a Teralash"] = {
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
["Semana de códigos 8"] = {
362290,
},
["Expulsión geofundida"] = {
362291,
362292,
362294,
},
["Semana de códigos 1"] = {
362295,
},
["Semana de códigos 2"] = {
362296,
},
["Semana de códigos 3"] = {
362299,
},
["Semana de códigos 4"] = {
362300,
},
["Semana de códigos 5"] = {
362301,
},
["Transformación de señor de la noche"] = {
362302,
},
["[DNT] Summon Overgrowth"] = {
362303,
},
["Semana de códigos 6"] = {
362304,
},
["Semana de códigos 7"] = {
362305,
},
["Desactivar barrera del este"] = {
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
["Transformación de consorte ferviente"] = {
362324,
},
["Flor devorapecados"] = {
362328,
362329,
},
["[DNT] KCtP: Orb Energized"] = {
362330,
},
["pscar test trinket"] = {
362332,
},
["Fuerza geofundida"] = {
362333,
},
["Fragmento de la duda"] = {
362334,
362339,
},
["Tótem de geometal"] = {
362338,
},
["Conducto de supresión"] = {
362341,
},
["Peso de la duda"] = {
362343,
},
["Arma inmovilizante"] = {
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
["Desaparición de objetivos de botín"] = {
362366,
381612,
},
["Radiación eterna"] = {
362382,
362384,
364701,
},
["Manifestación del cosmos"] = {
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
["Portal de negociantes de Firim"] = {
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
["Sed de Agonía de Reyes"] = {
362405,
362406,
362407,
},
["Antumbra erosiva"] = {
362416,
362417,
362429,
},
["[DNT] Poco Scanning"] = {
362423,
},
["Recuperar fragmento de alma"] = {
362424,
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
["Potenciación (AdE)"] = {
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
["Volver a tu receptáculo"] = {
362476,
},
["Culpa abrumadora"] = {
362481,
},
["Detonación potenciada"] = {
362487,
},
["Mina potenciada del castigador"] = {
362488,
362489,
},
["Shade Phase Spawn Visual Cosmetics"] = {
362490,
},
["Invocar a Plumiligero"] = {
362491,
},
["Shade Weather Cosmetics"] = {
362493,
},
["Shade Spawn Ceremony"] = {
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
["Garras de Dominación"] = {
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
["Cancelar plumiligero"] = {
362509,
},
["[DNT] Enemy Entered Circle"] = {
362511,
},
["Lore Console - Buff - Area Trigger Visual"] = {
362512,
},
["Destruction Ramp Aura"] = {
362513,
},
["Freno súbito"] = {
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
["Desactivar barrera del oeste"] = {
362528,
},
["Desactivar barrera del sur"] = {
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
["Poder progresivo"] = {
362560,
},
["\"We are Leaving\" Exit Trigger"] = {
362561,
},
["Florecimiento de plumas"] = {
362562,
362594,
},
["[DNT] Attuning"] = {
362563,
362564,
},
["Escupitajo excesivo"] = {
362572,
},
["[DNT] Fallen Mawsworn"] = {
362575,
},
["Bombing Run (DNT)"] = {
362577,
},
["Cosmetic - Stand, 0%"] = {
362578,
},
["[DNT] Progenitor Defense Orb"] = {
362580,
},
["[DNT] Progenitor Defense Bolt"] = {
362583,
},
["Oscuridad coalescente"] = {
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
["Aumento de velocidad de poc"] = {
362600,
},
["Usar catalizador de la creación"] = {
362606,
},
["Interior Locus Formation Gained - Player [DNT]"] = {
362607,
},
["Cambio de Locus"] = {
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
["Precediendo"] = {
362611,
363693,
368178,
},
["Espada magna de visiones melancólicas"] = {
362616,
},
["Mina de proximidad efimerial"] = {
362619,
362959,
},
["Jefe de mundo"] = {
362621,
372891,
372892,
372893,
372894,
372895,
372896,
1298539,
1298541,
},
["Manifestar mota"] = {
362624,
},
["Aura de veracidad"] = {
362627,
364872,
364875,
},
["Desfacedor"] = {
362629,
},
["Vuelo de Kalecgos"] = {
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
["Invocar arquetipo de satisfacción"] = {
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
["Fuga cósmica"] = {
362650,
},
["Absorbiendo energía cósmica"] = {
362651,
},
["Intención"] = {
362652,
},
["Arrojar lepórido"] = {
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
["Efimeria fúngica"] = {
362694,
},
["Celeridad efimerial"] = {
362695,
},
["Summon Summon Energy Orb [DNT]"] = {
362696,
},
["Missile: Summon Cosmic Energy Orb [DNT]"] = {
362697,
},
["Determinación de Gladiador"] = {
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
["Barrido arqueado"] = {
362710,
},
["[DND] Cancel Pet Upgrades - Aggressive Coroutines"] = {
362713,
},
["Ciclo revolucionario"] = {
362715,
362716,
},
["[DNT] Phase: Exile Not Battling Devourers"] = {
362718,
},
["Ghost Visual Cosmetics"] = {
362719,
368977,
369016,
370833,
1310452,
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
["Energías chocantes"] = {
362726,
},
["Aura de caída segura"] = {
362728,
},
["[PH] Reset Pet Upgrades - Action Set Trigger"] = {
362729,
},
["Agujero de gusano interdimensional B a A"] = {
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
["[DNT] Ping: Pause Position"] = {
362745,
},
["Falla de canalización"] = {
362747,
},
["Elemental cósmico"] = {
362748,
},
["Suspensión regenerativa"] = {
362751,
},
["Ver a Azurathel en Cráter Hendetormenta"] = {
362752,
},
["Injured (DNT)"] = {
362755,
},
["Comprensión veloz"] = {
362757,
},
["Conocimiento poderoso"] = {
362759,
369008,
},
["Agujero de gusano interdimensional A a B"] = {
362761,
363600,
},
["Soul Despawn Visual"] = {
362766,
413980,
},
["Eyección de taquiones"] = {
362768,
362769,
},
["Determinación maníaca"] = {
362780,
},
["La defensa de Pocopoc"] = {
362784,
362865,
},
["Idioma verbal 2"] = {
362785,
362786,
},
["Aurélida colosal derrotada"] = {
362787,
362788,
},
["Interact (Summon Pocopoc) [DNT]"] = {
362789,
},
["Idioma glífico 2"] = {
362790,
},
["Idioma de interfaz 1"] = {
362791,
},
["Idioma de interfaz 2"] = {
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
["Radiación cósmica"] = {
362797,
362798,
364977,
462564,
462566,
462567,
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
["Glifo de reubicación"] = {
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
["Pocoescudo"] = {
362821,
},
["Channel from Player to Door Bunny (DNT)"] = {
362822,
},
["Abierto 01"] = {
362823,
},
["Abierto 02"] = {
362824,
},
["Abierto 03"] = {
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
["Explosión inmensa"] = {
362836,
363527,
363531,
363533,
},
["Explosiones de falla fragmentada"] = {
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
["PvP Stats - Spec Stat Template - All Specs (Mage Tower Edition)"] = {
362847,
},
["Pocopoc Preview [DNT]"] = {
362848,
},
["Chispanova de hiperluz"] = {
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
["Compresión temporal"] = {
362874,
362877,
377781,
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
["Portal del Primus"] = {
362901,
},
["Open Catalyst Wards Door [DNT]"] = {
362902,
},
["Viaje al Anillo de los Destinos"] = {
362903,
},
["Curator 100 Energy Check"] = {
362906,
},
["Curator Energy Bar"] = {
362907,
},
["Hyperlight Curator Cosmetic"] = {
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
["Curadores de hiperluz"] = {
362937,
362949,
363252,
363576,
363595,
},
["[DND] Override Spell - Beetle Ability Rank 00"] = {
362938,
},
["Brote espinado"] = {
362939,
},
["Is On Peak [DNT]"] = {
362950,
},
["[DND] Override Spell - Elemental Ability Rank 00"] = {
362953,
},
["Oculto a la vista."] = {
362956,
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
["Transportando orbe cósmico"] = {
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
364618,
364969,
},
["Wyrm Tracking"] = {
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
["Aplastamiento del infinito"] = {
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
["Corrutinas de asistencia activadas"] = {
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
["Inmunidad contra parálisis"] = {
363003,
},
["[DNT] Delay for Immunity"] = {
363004,
},
["Kill Credit: Done!"] = {
363008,
},
["Bebiendo poción progenitora"] = {
363010,
},
["Dropping Stuff [DNT]"] = {
363012,
},
["Exceso infinito"] = {
363013,
},
["Acercamiento a reliquia"] = {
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
["Garras necróticas"] = {
363019,
363020,
364329,
365437,
365438,
},
["Volver a Agonía de Reyes"] = {
363021,
363022,
},
["Shade Despawn Ceremony"] = {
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
["Celo efimerial"] = {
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
["Creation Catalyst Minigame Tracking Aura"] = {
363043,
},
["Error de creación de piedra angular"] = {
363050,
},
["Presionar mosaico A"] = {
363051,
},
["Presionar mosaico B"] = {
363052,
},
["Presionar mosaico C"] = {
363053,
},
["Presionar mosaico D"] = {
363054,
},
["Presionar mosaico E"] = {
363055,
},
["Presionar mosaico F"] = {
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
["Remove a Stack of Creation Catalyst Minigame Tracking Aura"] = {
363067,
},
["Presionando"] = {
363070,
},
["[DNT] AIcast Start Q4 Convo"] = {
363072,
},
["Contramovilidad"] = {
363074,
},
["Contradefensivo"] = {
363076,
},
["[DNT] Spells Equipped Counter - Utility"] = {
363078,
},
["Rastro de baba"] = {
363080,
363084,
363194,
364004,
399692,
412424,
412425,
441855,
441856,
446252,
446253,
474153,
474154,
474155,
1217746,
1246981,
},
["[DNT] Dragonsmeet to Emerald Gardens"] = {
363083,
},
["Atormentador lóbrego"] = {
363086,
},
["Add Aura Stacks - Progenitor Power +1 (TAP LIST) [DNT]"] = {
363087,
},
["Conmutación cósmica"] = {
363088,
363090,
369005,
},
["Montar Scorxia"] = {
363089,
},
["Asesinato de jugador"] = {
363091,
},
["Invocar a Scorxia"] = {
363097,
},
["Recuerdo: Contraataque"] = {
363098,
},
["Nascence Attendant Ride (DNT)"] = {
363102,
363103,
},
["Aeronave"] = {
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
["Destructor celestial"] = {
363108,
363109,
363110,
},
["Supernova genesíaca"] = {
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
["Determinación meticulosa de Gladiador"] = {
363117,
},
["Escape primordial"] = {
363118,
363119,
},
["Determinación resonante de Gladiador"] = {
363121,
},
["Fisura devoradora"] = {
363122,
},
["[DNT] Check for Paralyzed"] = {
363127,
},
["Bombardeado"] = {
363131,
364945,
},
["Faucerrata de garras de ébano colosal"] = {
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
["Xy'mox 100 Energy Check"] = {
363141,
},
["Acercamiento a reliquia 1"] = {
363142,
},
["Luz de dilatación"] = {
363143,
},
["Dilatación mediana"] = {
363144,
},
["Dilatación intensa"] = {
363145,
},
["Recuerdo de Cráter Hendetormenta"] = {
363146,
},
["Test Flail attack"] = {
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
["Mecanismo de olvido"] = {
363174,
},
["Invocación del olvido"] = {
363175,
},
["Surgimiento de sombra de las Fauces"] = {
363176,
},
["Faucerrata cuero umbrío colosal"] = {
363178,
},
["Vengador (Potenciado)"] = {
363181,
},
["Aura de carroña"] = {
363184,
},
["Claustrofóbico (Potenciado)"] = {
363185,
},
["Aura de sombras"] = {
363191,
363228,
},
["Aumento de Lamento de los malditos"] = {
363197,
},
["Reforzado: Órdenes (Potenciado)"] = {
363202,
},
["Reforzado: Conductos de fatalidad (Potenciado)"] = {
363206,
},
["Refuerzos (Potenciado)"] = {
363208,
},
["Endurecido (Potenciado)"] = {
363212,
},
["Reforzado: Seguidor de Klontzas (Potenciado)"] = {
363215,
},
["En la mira (Potenciado)"] = {
363218,
},
["Enfurecido (Potenciado)"] = {
363219,
},
["Set Floor Layout Intermission"] = {
363221,
},
["Reforzado: Reflectante (Potenciado)"] = {
363224,
},
["Poder sobrenatural (potenciado)"] = {
363226,
},
["Tanatofobia (potenciada)"] = {
363227,
},
["Sombras horripilantes"] = {
363232,
363235,
},
["[DNT] Set Values"] = {
363234,
},
["Trucos y trampas (potenciado)"] = {
363237,
},
["Magia retorcida (potenciada)"] = {
363238,
},
["Fuerza retorcida (potenciada)"] = {
363240,
},
["Reforzado: Imparable (Potenciado)"] = {
363244,
},
["Imparable (potenciado)"] = {
363247,
},
["Fatalidad volátil (potenciada)"] = {
363248,
},
["Vombackpack"] = {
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
["Portal temporal a Costa Quebrada"] = {
363271,
},
["Portal temporal a Conflujo Temporal"] = {
363277,
},
["Portal temporal a Azmerloth"] = {
363280,
},
["Disipación de corrupción"] = {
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
["Machacarrocas"] = {
363293,
363294,
},
["Ping Rubble - Locus Shift  (DNT)"] = {
363295,
},
["Portal temporal a Guerras Gnoll"] = {
363296,
},
["Faucerrata trituraalmas colosal"] = {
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
["Arreo"] = {
363307,
365846,
417358,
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
["Código activo"] = {
363326,
},
["Traductores dimensionales"] = {
363327,
363328,
},
["Velocidad pura"] = {
363329,
},
["Autorrecreación"] = {
363330,
363429,
363430,
364311,
},
["Yugo irrompible"] = {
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
["Arremetida sombría"] = {
363353,
389652,
389655,
},
["Activador de Favor de Azeroth"] = {
363354,
},
["Desalineación protofórmica"] = {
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
["Pasajero de guardián"] = {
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
["Arremetida in crescendo"] = {
363394,
},
["Embate discordante"] = {
363396,
},
["[DNT] Teleporter"] = {
363398,
},
["Forjas de los progenitores"] = {
363404,
},
["Ataque ártico"] = {
363411,
364383,
364384,
456230,
},
["Anillos del predecesor"] = {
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
["Anillos genesíacos"] = {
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
["Escudo fractal"] = {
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
["Vela extinguida"] = {
363427,
},
["Haz de efimeria"] = {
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
["Invocar avespoide"] = {
363436,
},
["Checking Golden Orb (Return) [DNT]"] = {
363437,
},
["Galera de poc"] = {
363442,
},
["Trigger Backup Stage Test"] = {
363444,
},
["Poc Test"] = {
363445,
},
["Portal temporal a Guerra del Mar de Dunas"] = {
363446,
},
["Avispas atosigadoras"] = {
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
["Portal temporal a Guerras Trols"] = {
363453,
},
["Portal temporal a Revolución Pandaren"] = {
363455,
},
["Deshabilitar salto"] = {
363456,
},
["Teletransporte: Jefe muro"] = {
363457,
},
["Portal temporal a El Imperio Negro"] = {
363458,
},
["Teletransporte: Dausegne"] = {
363460,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["Teletransporte: Concilio de la muerte"] = {
363463,
},
["Teletransporte: Lihuvim"] = {
363464,
},
["Teletransporte: Skolex"] = {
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
["Teletransporte: Artificiero Xy'mox"] = {
363477,
},
["Resonador de Gladiador"] = {
363481,
363489,
363491,
370037,
},
["Tomar las riendas"] = {
363482,
363487,
363488,
363511,
366652,
368703,
368704,
467722,
467833,
467864,
},
["La élite del cártel"] = {
363485,
},
["Teletransporte: Halondrus"] = {
363493,
},
["Hasta el amanecer"] = {
363494,
},
["Encarnación efímera"] = {
363495,
},
["Alineador de arquitecto"] = {
363496,
363789,
363793,
},
["Hoz del león"] = {
363498,
363830,
},
["Teletransporte: Anduin"] = {
363499,
},
["Acometida ígnea"] = {
363500,
363508,
364476,
365199,
383634,
383637,
},
["Teletransporte: Zovaal"] = {
363501,
},
["Teletransporte: Señores del terror"] = {
363504,
},
["Teletransporte: Rygelon"] = {
363505,
},
["Arreglo de Locus Interior"] = {
363509,
},
["Maestría: Protector"] = {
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
["Barrera de luz"] = {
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
["Set All Pylons Dominated"] = {
363528,
},
["[DNT] Spike Ball Area Trigger"] = {
363529,
},
["Imprecación devoradora de Gladiador"] = {
363532,
363581,
367746,
},
["Radiancia protofórmica"] = {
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
["El Rugido del León"] = {
363557,
363572,
},
["[DNT] Pretend Dead (Emerge Anim)"] = {
363559,
},
["Hora de cosechar"] = {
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
["Descifradores de Xy"] = {
363573,
363596,
},
["Jailer Moves Out Troops (DNT)"] = {
363577,
},
["[DND] Ability 3 Aura"] = {
363579,
},
["Choque discordante"] = {
363580,
},
["Nos vamos"] = {
363583,
363585,
},
["Teletransportador de los progenitores"] = {
363584,
},
["Barrera de emergencia"] = {
363586,
},
["[DNT] Broker X - Maintain Area Trigger for Enter Cave/Area One Liner"] = {
363588,
},
["Vals rúnico eterno"] = {
363590,
364197,
364399,
366008,
},
["Ajuste de cuentas"] = {
363591,
364667,
364668,
472659,
1224443,
},
["Gatillo tornado"] = {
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
["Mota cósmica"] = {
363612,
364337,
364338,
364564,
364566,
364586,
364599,
369695,
},
["Invocar zancarruinas templeluz"] = {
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
["Engendrar núcleo - Pequeño"] = {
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
["Tomar forma"] = {
363635,
363636,
363637,
363993,
366936,
},
["Traslocador antiguo"] = {
363638,
},
["Explosión de falla fragmentada"] = {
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
["Rift Blast Lockout Aura"] = {
363641,
},
["Actualizar configuración"] = {
363642,
},
["Engendrar núcleo - Grande"] = {
363645,
363647,
},
["Jailer's Attack on Zerith Mortis (DNT)"] = {
363654,
},
["Ajuste de códigos"] = {
363655,
},
["Atormentar mente"] = {
363656,
366971,
},
["Engendrar núcleo - Inestable"] = {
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
["Cuorefuego"] = {
363671,
364472,
364523,
},
["Sanación del alma"] = {
363672,
364470,
366779,
366780,
369064,
},
["Se avecina el alba"] = {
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
["Lucidez arcana"] = {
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
["Botín soltado"] = {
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
["Tormenta inesperada"] = {
363716,
},
["Sobrecarga de salones de Catalizadores"] = {
363717,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["Tormento circular"] = {
363725,
363726,
},
["Conversación divina"] = {
363727,
},
["Té de la surgencia magna"] = {
363733,
},
["Potencial primordial"] = {
363734,
363911,
368686,
},
["Danza mortífera"] = {
363736,
364438,
},
["Hambre implacable"] = {
363737,
},
["Destrucción frenética"] = {
363738,
364554,
},
["Celeridad cósmica"] = {
363739,
363741,
},
["Modify PE Timer [DNT]"] = {
363742,
},
["Tormentilla conjurado"] = {
363750,
373546,
},
["Modify PE Progress [DNT]"] = {
363751,
},
["Materialización"] = {
363753,
473504,
1272301,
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
["Ráfagas salvajes"] = {
363775,
363778,
},
["[DNT] Ongoing Boss"] = {
363776,
},
["[DNT] Ping Wave Controller Boss"] = {
363777,
},
["Rayo trinchador"] = {
363780,
},
["Primalist Amplifier - Storm"] = {
363781,
},
["Potenciamiento de tormenta"] = {
363783,
},
["[DND] Cypher Console Decal - Verbal 2"] = {
363784,
},
["Dominar la tormenta"] = {
363785,
},
["Misil tormentoso"] = {
363787,
},
["Interacción de Pocopoc"] = {
363790,
},
["Area Trigger: Tornado [DNT]"] = {
363791,
},
["Orden: Destrucción"] = {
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
["Alivio efimerial"] = {
363813,
},
["Swimming"] = {
363815,
},
["Raíz hinchada"] = {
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
["Haz de raíz hinchada"] = {
363822,
},
["Abre la piedra de camino"] = {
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
["Transportando artefacto"] = {
363845,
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
["Nube efimerial"] = {
363861,
},
["Cancel - Carry Orb (DNT)"] = {
363864,
},
["Arreglo de Primus Locus"] = {
363867,
},
["Extraída"] = {
363868,
},
["Invocar excavador"] = {
363874,
363875,
},
["Script Effect"] = {
363876,
},
["Excavador automa"] = {
363877,
363878,
},
["Topetazo resonante"] = {
363879,
363884,
363934,
},
["Analizar ofensas"] = {
363888,
},
["Analizado"] = {
363891,
},
["Arquetipo de descubrimiento"] = {
363894,
},
["Invocar a Bolvar"] = {
363901,
363902,
363903,
363904,
},
["Aleatorio en solitario"] = {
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
["montar"] = {
363910,
},
["Cizaña"] = {
363913,
363917,
364553,
366769,
},
["Invocar taxi de Firim"] = {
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
["Búsqueda del tesoro"] = {
363925,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
},
["Detonación retumbante"] = {
363938,
},
["Yo pasado"] = {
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
["Manifestación del crepúsculo"] = {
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
["Avatar de la destrucción"] = {
363950,
387159,
456975,
1245089,
},
["Impacto malicioso"] = {
363951,
364198,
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
["Acercamiento a maestro de reliquia"] = {
363958,
},
["Acercamiento a reliquia 2"] = {
363959,
},
["Acercamiento a reliquia 3"] = {
363960,
},
["Égida cristalina"] = {
363962,
},
["Protección cristalina"] = {
363963,
},
["Voltereta"] = {
363966,
364069,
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
["Invocar a Ebisio"] = {
363990,
363991,
364223,
364224,
377919,
377943,
},
["Cancel Stellagosa"] = {
363992,
},
["Alma bendecida"] = {
363995,
},
["Pulso espantoso"] = {
363999,
364009,
},
["Cancelar Luz vacua"] = {
364003,
},
["Furia descontrolada"] = {
364006,
386486,
1242502,
1266492,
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
["Fundición de movimiento"] = {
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
["Pilar de fuego"] = {
364041,
408611,
408614,
408616,
408619,
},
["Aliothe"] = {
364042,
},
["[DNT] Stay Awhile RP"] = {
364053,
381277,
385931,
},
["Residuo efimerial"] = {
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
["Detrimento"] = {
364073,
364092,
369668,
},
["Retroalimentación de estasis"] = {
364074,
374633,
},
["Channel Temporal Orb [DNT]"] = {
364076,
364077,
370362,
},
["Invocar a Cenicia"] = {
364078,
364079,
},
["[DNT] On Approach Conversation"] = {
364080,
},
["Marcar Fordragones"] = {
364083,
},
["Concentrado de té de cardo potente"] = {
364085,
},
["Anular ventaja"] = {
364086,
},
["Explosión cósmica"] = {
364087,
364467,
},
["Espíritu de la marca elusiva"] = {
364088,
},
["Pisotón de Draven"] = {
364091,
368211,
},
["Haz de detrimento"] = {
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
["Fractura de esfera"] = {
364111,
364114,
},
["Activadores de la impresora"] = {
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
["Señores del terror"] = {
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
["Encontrar mota genesíaca"] = {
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
["Respiro de la muerte"] = {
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
["Mota genesíaca inestable"] = {
364170,
},
["Quemadura ácida encantada"] = {
364171,
},
["Channel: Show-Off (Lava) [DNT]"] = {
364172,
},
["Invocar dardo ambystano"] = {
364174,
},
["Invocar escarábido feroz"] = {
364176,
},
["Channel: Show-Off (Earth) [DNT]"] = {
364177,
},
["Invocar gallináceo violento"] = {
364178,
},
["Channel: Show-Off (Storm) [DNT]"] = {
364179,
376174,
},
["Invocar multigallina"] = {
364181,
},
["Invocar geomental estabilizado"] = {
364182,
},
["Invocar medusa aterradora"] = {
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
["Invocar protocosquillas"] = {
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
["Cancel Ebyssian"] = {
364225,
},
["Fuerza del rebaño"] = {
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
["Fervor oscuro"] = {
364247,
364248,
452502,
},
["Invocar lepórido saltarín"] = {
364251,
},
["Invocar microlícido"] = {
364252,
},
["Invocar arquetipo de vigilancia"] = {
364254,
},
["Invocar a Don Urgencio"] = {
364255,
},
["Invocar amenaza vipérida"] = {
364256,
},
["[DNT] Hold Basket"] = {
364258,
370796,
},
["Invocar arquetipo de renovación"] = {
364259,
},
["On the Fly OnAbandon"] = {
364264,
377607,
},
["Curación primordial"] = {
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
["Oleada de brotes"] = {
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
["Barrera efimerial"] = {
364312,
365036,
366151,
368809,
},
["Mod Aura Vision - Quest Zone-Specific 2"] = {
364316,
},
["Esencia abrumadora"] = {
364318,
},
["Escorrentía cósmica"] = {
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
["Ritual de ruina"] = {
364349,
364433,
387156,
387157,
},
["Burbuja segura"] = {
364351,
},
["Bendición de Graal"] = {
364353,
},
["Anular desventaja"] = {
364355,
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
["Diseño de arquitecto"] = {
364362,
},
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["Floración renovadora"] = {
364365,
364686,
},
["Brote en crecimiento"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
},
["Tromba de hiperluz"] = {
364376,
},
["Glimmercane Outside Untamed Verdure [DNT]"] = {
364377,
},
["Invocar a Fulgoria"] = {
364378,
},
["Mantener invocación: Fulgoria"] = {
364379,
},
["Colapso gravitacional"] = {
364386,
364419,
364420,
1239089,
1239095,
1239098,
1255453,
},
["Desgarro dimensional"] = {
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
["Puños de primordio"] = {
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
["Desde el crepúsculo"] = {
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
["Colapso de núcleo de antimateria"] = {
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
["Set Floor Layout P2"] = {
364441,
},
["Golpe de hiperluz"] = {
364442,
},
["Desarmarse (2 s)"] = {
364450,
},
["Gnomelia Tuercorazón"] = {
364451,
},
["Víveres versátiles de Zovaal"] = {
364474,
364479,
364484,
},
["Teletransporte: Nexo cósmico"] = {
364475,
},
["Resonancia de Pocopoc"] = {
364477,
365159,
},
["Buscador de tesoros"] = {
364478,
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
["Ventana abierta: Área de creación de Vikthrus"] = {
364510,
},
["Sangre devoradora"] = {
364511,
364520,
364522,
364530,
364923,
},
["Engendrar emoción"] = {
364513,
},
["Subir al transporte"] = {
364515,
},
["Víveres versátiles de Zovaal x2"] = {
364516,
},
["Víveres versátiles de Zovaal x3"] = {
364517,
},
["Víveres versátiles de Zovaal x4"] = {
364518,
},
["Haz de jiro"] = {
364519,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Reintegración esquemática: Dardo ambystano"] = {
364524,
},
["[DNT] Despawn Will Farming"] = {
364526,
},
["Dardo ambystano"] = {
364527,
},
["Beber sopa"] = {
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
["Perspicacia de tirador certero"] = {
364538,
},
["Perspicacia de tirador certero x2"] = {
364542,
},
["Perspicacia de tirador certero x3"] = {
364543,
},
["Perspicacia de tirador certero x4"] = {
364545,
},
["Arquetipo de metamorfosis"] = {
364549,
},
["[DNT] Summon Wind Eagle"] = {
364550,
},
["Arquetipo de supervivencia"] = {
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
["Engendrar núcleo - Mediano"] = {
364562,
364565,
365254,
},
["Arquetipo de movimiento"] = {
364568,
},
["Arquetipo de satisfacción"] = {
364570,
},
["Arquetipo de animación"] = {
364571,
},
["Arquetipo de enfoque"] = {
364572,
},
["Arquetipo de renovación"] = {
364573,
},
["Bloqueo de trampa de estasis"] = {
364574,
364575,
},
["Arquetipo de multiplicidad"] = {
364576,
364677,
},
["Arquetipo de vigilancia"] = {
364578,
},
["Arquetipo de astucia"] = {
364580,
},
["Arquetipo de depredación"] = {
364581,
},
["Arquetipo de serenidad"] = {
364584,
},
["Arquetipo de malicia"] = {
364585,
},
["Channel: Lava (ChannelCastOmni) [DNT]"] = {
364588,
376861,
},
["Invocación: Conducto de almas"] = {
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
["Bajar del transporte"] = {
364612,
},
["Canalización de escarcha"] = {
364613,
369405,
374813,
384966,
1221449,
1303852,
},
["Eco de destrucción"] = {
364614,
364615,
},
["Ecos de destrucción"] = {
364617,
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
["Desgarrar matriz"] = {
364623,
},
["Abalorio imbuido de magia arcana"] = {
364624,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 1"] = {
364625,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 2"] = {
364626,
},
["Alertar a la manada"] = {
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
["Revelar taxinodos"] = {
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
["Desprecio creciente"] = {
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
["Portal a Refugio"] = {
364657,
},
["Teach Taxi Node - Resonant Peaks (DNT)"] = {
364659,
},
["Habilitar taxinodo de Cuna Genesíaca Beta"] = {
364660,
},
["Dervichian"] = {
364661,
364662,
},
["Infusión prolongada"] = {
364663,
},
["Escarábido feroz"] = {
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
["Multigallina"] = {
364679,
},
["Channel: Earth Orb (Can Move) [DNT]"] = {
364680,
},
["Channel: Earth Pool [DNT]"] = {
364682,
},
["Lanzamiento"] = {
364685,
427706,
452524,
452530,
452543,
452563,
456128,
1277715,
1291389,
1291602,
},
["Gallináceo violento"] = {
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
["Sombras de preparación veloz"] = {
364692,
},
["Orbe de tierra"] = {
364694,
374084,
},
["Medusa aterradora"] = {
364695,
},
["Lanzar remedio de hierbas"] = {
364696,
},
["Microlícido"] = {
364697,
},
["Don Urgencio"] = {
364698,
},
["Amenaza vipérida"] = {
364699,
},
["Vombata excavador"] = {
364700,
},
["Lepórido saltarín"] = {
364703,
},
["[DNT] Holding Orb"] = {
364708,
},
["Reintegración esquemática: Escarábido feroz"] = {
364732,
},
["Irritación herbal"] = {
364737,
},
["Reintegración esquemática: Multigallina"] = {
364744,
},
["Reintegración esquemática: Gallináceo violento"] = {
364745,
},
["Reintegración esquemática: Geomental estabilizado"] = {
364746,
},
["Reintegración esquemática: Núcleo omnipotencial"] = {
364747,
},
["Reintegración esquemática: Eco resonante"] = {
364749,
},
["Reintegración esquemática: Protocosquillas"] = {
364753,
},
["Reintegración esquemática: Medusa aterradora"] = {
364756,
},
["Reintegración esquemática: Lepórido saltarín"] = {
364757,
},
["Reintegración esquemática: Microlícido"] = {
364759,
},
["Reintegración esquemática: Don Urgencio"] = {
364760,
},
["Azurathel"] = {
364761,
364762,
},
["Reintegración esquemática: Amenaza vipérida"] = {
364763,
},
["Reintegración esquemática: Vombata excavador"] = {
364764,
},
["Cacería de lobos"] = {
364769,
364886,
},
["[DNT] Pick Up & Carry Orb In Front"] = {
364771,
},
["Progenitor Rune 1 Widget Icon Spell (ADC)"] = {
364772,
},
["Progenitor Rune 4 Widget Icon Spell (ADC)"] = {
364775,
},
["Progenitor Rune 8 Widget Icon Spell (ADC)"] = {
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
["Mi Obet"] = {
364807,
364809,
364810,
364813,
364817,
},
["Efusión abrumadora"] = {
364808,
},
["Barrera de esencia"] = {
364811,
},
["Resguardo cósmico"] = {
364822,
},
["Exiliado"] = {
364829,
},
["Golpes de exilio"] = {
364830,
},
["Despertar interés"] = {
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
["Núcleo fragmentado"] = {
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
["Completada"] = {
364848,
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
["West Poco Ping"] = {
364887,
},
["Asalto ilusiorio"] = {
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
["Southwest Poco Ping"] = {
364903,
},
["Prelanzar haz"] = {
364907,
},
["South Poco Ping"] = {
364909,
},
["Poder umbrío"] = {
364920,
365097,
},
["Alas barridas por el viento"] = {
364941,
365041,
},
["Montar jiro suprema"] = {
364946,
364947,
},
["Cerrar fisura"] = {
364952,
},
["[DNT] AIcast Attuning"] = {
364958,
},
["Sobrecarga del núcleo"] = {
364962,
364963,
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
["Murotormenta"] = {
364974,
393467,
},
["[DNT] Mine Visuals"] = {
364980,
},
["[DND] Pocopoc Energy"] = {
364981,
},
["Heridas de mordedura"] = {
364985,
},
["Agrega una marca de verificación"] = {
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
["Cristalización"] = {
364999,
433549,
433666,
433667,
433668,
433670,
433673,
453210,
453250,
},
["Test <DNT>"] = {
365003,
},
["Terror psíquico"] = {
365008,
369011,
},
["Chispa de extracción"] = {
365009,
365016,
365192,
},
["Chispa cósmica"] = {
365011,
},
["Palabra de dominación: escudo"] = {
365013,
},
["Estrella perversa"] = {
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
["Supernova efimerial"] = {
365018,
},
["Pegote paralizador"] = {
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
["Ad Astra"] = {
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
["Complete Chapter 4 Stage 8 Quests"] = {
365066,
},
["Calamidad voladora"] = {
365067,
365152,
365154,
365156,
},
["[DNT] Taelia Stand"] = {
365069,
},
["[DNT] Backup Award Kill Credit"] = {
365081,
365111,
},
["Reintegración esquemática: Cérvido majestuoso pálido"] = {
365082,
},
["Reintegración esquemática: Zancudo de Zereth hendido"] = {
365084,
},
["Reintegración esquemática: Trotamuertes"] = {
365085,
},
["Reintegración esquemática: Aleteadora avespoide"] = {
365086,
},
["Reintegración esquemática: Avespoide alabronce"] = {
365087,
},
["Reintegración esquemática: Zumbido"] = {
365088,
},
["Reintegración esquemática: Rencoria forjada"] = {
365089,
},
["Reintegración esquemática: Cazador aladesértica"] = {
365090,
},
["Reintegración esquemática: Raptora fauceliente"] = {
365091,
},
["Reintegración esquemática: Zambullidor raptora"] = {
365092,
},
["Reintegración esquemática: Reptador genesíaco"] = {
365093,
},
["Reintegración esquemática: Trepador tarácnido"] = {
365094,
},
["Reintegración esquemática: Arácnido inefable"] = {
365095,
},
["Reintegración esquemática: Bufónido placaáurea"] = {
365096,
},
["Reintegración esquemática: Bufónido paciente"] = {
365098,
},
["Reintegración esquemática: Prototipo de saltador"] = {
365099,
},
["Reintegración esquemática: Bufónido rojizo"] = {
365101,
},
["Reintegración esquemática: Huelecristales curioso"] = {
365102,
},
["Reintegración esquemática: Vombata oscurecido"] = {
365103,
},
["Reintegración esquemática: Vombata ornamentado"] = {
365104,
},
["Reintegración esquemática: Serenata"] = {
365105,
},
["Reintegración esquemática: Helícido de bronce"] = {
365106,
},
["Try To Say Something [DNT]"] = {
365107,
368929,
},
["Reintegración esquemática: Prototipo de fugazópodo fallido"] = {
365108,
},
["Reintegración esquemática: Helícido escarlata"] = {
365109,
},
["Mota efimerial"] = {
365117,
368672,
368673,
368674,
368676,
368814,
368815,
369168,
},
["Ser efimerial"] = {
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
["Embate cósmico"] = {
365168,
365171,
365251,
1239401,
1239494,
},
["Barrera contaminada"] = {
365173,
365293,
365295,
365633,
},
["Golpes protectores"] = {
365175,
365176,
},
["Voluntad"] = {
365177,
365217,
365228,
},
["[DNT] E'rnee Transform"] = {
365178,
365179,
},
["Orden de Neltharion"] = {
365186,
365498,
},
["Hoja de la Devoratormentas"] = {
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
["Sendero de Iniciación"] = {
365205,
},
["Energy 01 Scene (DNT)"] = {
365206,
},
["Energy 02 Scene (DNT)"] = {
365208,
},
["Almirante Pocopoc"] = {
365211,
366699,
},
["Cancel Aura by Label - Dazzled (DNT)"] = {
365213,
},
["Barrera térrea"] = {
365214,
},
["Cabezazo debilitante"] = {
365215,
},
["Esperanza de Anduin"] = {
365218,
},
["Angustia compartida"] = {
365223,
},
["Rompecadenas"] = {
365224,
},
["Breaking the Oathmaker Conversation"] = {
365231,
},
["EeTR: Libre albedrío"] = {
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
["Marcar automa"] = {
365245,
},
["Núcleo"] = {
365247,
},
["[DNT] Backup Kill Credit"] = {
365248,
1291106,
},
["Despertar cósmico"] = {
365249,
365250,
},
["Visuales de guardia"] = {
365253,
},
["[DNT] Hold Carpet Roll"] = {
365256,
},
["Formar automa centinela"] = {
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
["Flor esmeralda mejorada"] = {
365262,
},
["Oleada arcana"] = {
365265,
365350,
365362,
453326,
474333,
474338,
1227543,
1227546,
1227550,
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
["Temporizador de restos"] = {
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
["Contaminación"] = {
365300,
1242073,
1269352,
1269355,
},
["[DNT] Ping Oracle"] = {
365303,
},
["Herida fásica"] = {
365309,
367176,
},
["Montañismo"] = {
365311,
},
["[DNT] Skip to Stormheim"] = {
365312,
},
["[DNT] Return to Docks"] = {
365314,
370085,
},
["Omitir introducción a Zereth Mortis"] = {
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
["Aumento de Cadenas de angustia"] = {
365333,
},
["Depredador cósmico"] = {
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
["Pacto con íncubo"] = {
365355,
},
["Pacto con súcubo"] = {
365360,
},
["Eco del tormento"] = {
365368,
365371,
},
["Furia de la Devoratormentas"] = {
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
["Nube nebular"] = {
365381,
},
["Inestabilidad mutable"] = {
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
["Guardián resonante activo"] = {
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
["Rociador de barro"] = {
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
["Descarga de relámpago"] = {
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
["Escape efimerial"] = {
365421,
365422,
},
["Temblor subterráneo"] = {
365424,
365440,
365442,
365574,
},
["Consumo de vitalidad"] = {
365426,
365439,
365441,
365446,
},
["[DNT] Ping E'rnee"] = {
365427,
},
["Descifradores del cártel Xy"] = {
365428,
},
["Test Gathered  Item 01"] = {
365430,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Permanent Feign Death (Desaturate, Maw FX)"] = {
365443,
},
["Fire Tile Success Visual"] = {
365448,
},
["[DND] Ping Customizer To Make Player Ping Automa"] = {
365449,
},
["[DND] Ping Pocopoc for Direct Ride"] = {
365450,
},
["Efimeria armonizada"] = {
365455,
365474,
},
["Piedra armonizadora de efimeria"] = {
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
["Kill Credit: Water Filled"] = {
365460,
},
["Engendrar aparición tormentosa"] = {
365461,
},
["[DNT] Channel on Orb"] = {
365462,
},
["Odio interior"] = {
365466,
},
["Semana de códigos 9"] = {
365471,
},
["Abrazo umbrío"] = {
365473,
393760,
393763,
},
["Sol sombrío"] = {
365475,
},
["Luna sombría"] = {
365476,
},
["[DNT] Inside Haven"] = {
365479,
},
["Raszageth vs. Ebisio"] = {
365480,
376452,
},
["[DND] Language - Interface 2"] = {
365481,
},
["Trigger Tile Success Visual"] = {
365482,
365486,
365487,
365488,
365489,
365490,
},
["Toil"] = {
365483,
},
["Builder Almost Revives [DNT]"] = {
365484,
},
["Jaula de pasajeros"] = {
365485,
},
["NoSight [DNT]"] = {
365492,
365493,
},
["Alerted Automa: Searchlight Visual [DNT]"] = {
365494,
},
["Recuerdo: Última orden de Neltharion"] = {
365496,
},
["Memory: Neltharion's Final Command (Abandon)"] = {
365497,
},
["Resistir"] = {
365499,
1310550,
},
["Ejercicio de libre albedrío"] = {
365500,
},
["Libre albedrío alcanzado"] = {
365501,
},
["La última orden"] = {
365502,
},
["Invocar acechador de comando de Neltharion"] = {
365503,
},
["Neltharion's Command Observed"] = {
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
["Corrutinas de asistencia"] = {
365519,
},
["Osmosiálico"] = {
365522,
366358,
367092,
367259,
},
["Mucosa pegajosa resonante"] = {
365523,
},
["Flexiálico"] = {
365524,
366364,
367084,
367258,
},
["Concentrálico"] = {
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
["Invocar multitud"] = {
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
["Sanariálico"] = {
365542,
366356,
367095,
367266,
},
["Toxiciálico"] = {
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
["Reflexiálico"] = {
365546,
366056,
366584,
367089,
367268,
},
["Extracciálico"] = {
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
["Reliálico"] = {
365550,
366357,
367093,
367173,
},
["Eficálico"] = {
365551,
366582,
367087,
367269,
},
["PTR - set up for 9.2"] = {
365555,
},
["Extracción de raíz completa"] = {
365556,
},
["Lluvia mortis"] = {
365557,
365558,
365561,
365562,
365565,
365698,
},
["Devorador de almas de Gladiador cósmico"] = {
365559,
},
["Seguir la conversación"] = {
365567,
},
["Aluvión forzado"] = {
365568,
365569,
},
["Command - Context Text 1"] = {
365573,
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
["Spawn Core - Achievement - Depleted Automa"] = {
365590,
},
["[DND] Test Customizer - Spawn Visual"] = {
365595,
},
["EeTR: Escape del Confín Prohibido"] = {
365601,
372132,
},
["Emanación sanariálica"] = {
365602,
},
["Mythic Adds Check Ping"] = {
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
["Oleada revitalizadora"] = {
365616,
},
["[DND] Test Customizer - Despawn Fake Bot"] = {
365623,
},
["[DNT] Beam Visual"] = {
365625,
},
["Barrera cósmica"] = {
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
["Depuración de alma perdida"] = {
365630,
},
["¡Guía de turismo!"] = {
365635,
},
["Adquisición de holograma automa"] = {
365642,
},
["Láser de holograma automa"] = {
365643,
369437,
},
["Putrefacción de banda de holograma automa"] = {
365644,
},
["Abrasamiento cósmico"] = {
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
["Succión de odio"] = {
365651,
365657,
365661,
365666,
},
["ON/OFF"] = {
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
["Agregar afijo de piedra angular: Infernal"] = {
365664,
},
["Wave 02 Teleport 01"] = {
365668,
},
["Wave 02 Teleport 02"] = {
365669,
},
["Wave 02 Teleport 03"] = {
365670,
},
["Wave 03 Teleport 01"] = {
365671,
},
["Wave 03 Teleport 02"] = {
365672,
},
["Wave 03 Teleport 03"] = {
365673,
},
["Wave 03 Teleport 04"] = {
365674,
},
["Herrería de las Islas Dragón"] = {
365677,
365699,
},
["Overseer Cosmetic"] = {
365684,
},
["Embate profanado"] = {
365685,
365686,
1294824,
1294827,
1294834,
1294854,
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
["Luz vacua dominada"] = {
365702,
},
["Update Zone Auras and Phase Shift and Protected"] = {
365706,
},
["Llamado de los malditos"] = {
365709,
},
["Deslizador de expedicionario"] = {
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
["Guja de guerra fundida primigenia"] = {
365729,
},
["Hoja corta fundida primigenia"] = {
365730,
},
["Hoja de hechizo fundida primigenia"] = {
365731,
},
["Gran hacha fundida primigenia"] = {
365734,
},
["Aleación fundida primigenia"] = {
365735,
},
["Close All Trapdoors"] = {
365736,
},
["[DNT] Enable Toss Shard B Extra Button"] = {
365738,
},
["[DNT] Enable Toss Shard E Extra Button"] = {
365742,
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
366697,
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
["Rompesperanzas potenciado"] = {
365805,
365806,
},
["Summon Attacker (DNT)"] = {
365807,
365856,
365899,
365913,
},
["Disfraz de humano amoroso"] = {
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
["Duda paralizante"] = {
365833,
},
["Temor a lo desconocido"] = {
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
["Explosión de artefacto"] = {
365847,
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
["Erupción contaminada"] = {
365853,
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
["¡Paf!"] = {
365871,
448341,
473149,
473209,
1217638,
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
["Domesticar supremo: Orixal"] = {
365881,
},
["Trigger Self and Summons 1"] = {
365884,
},
["Generic - Earthquake Camera Shake (Small) - 4 sec - Only Seen By Caster"] = {
365885,
},
["Expulsión de fotones"] = {
365886,
365887,
},
["Expulsión de las Fauces"] = {
365888,
365889,
},
["Barrera de fotones"] = {
365891,
},
["Invocar combatiente automa"] = {
365892,
},
["Estallido oscurecido"] = {
365895,
},
["Disolución manifiesta"] = {
365898,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["Formar armamentos"] = {
365908,
365911,
365916,
},
["Ráfaga jurafauces"] = {
365918,
},
["Moldear realidad"] = {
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
["Energía saqueada"] = {
365934,
},
["FX Test Instant"] = {
365936,
},
["Ascuas rubí"] = {
365937,
},
["Domesticar supremo: Hadeon, el Rompepiedras"] = {
365941,
},
["Realidad en derrumbe"] = {
365942,
365948,
365949,
365952,
365953,
365954,
},
["Domesticar supremo: Garudeon"] = {
365956,
},
["Rope Coil in Hand [DNT]"] = {
365959,
},
["Explosión efimerial"] = {
365975,
365976,
366639,
367100,
367119,
368675,
},
["Probar el prototipo"] = {
365977,
},
["Despawn Clone [DNT]"] = {
365979,
367382,
},
["Teletransporte de gigante automa"] = {
365980,
},
["Teletransporte de Nexo cósmico"] = {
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
["Reoriginar"] = {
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
["Lluvia efimerial"] = {
366009,
366010,
366011,
366013,
},
["Mota definitiva"] = {
366012,
},
["Goteo efimerial"] = {
366015,
},
["Motor efimerial"] = {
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
["Marca de tiranía"] = {
366020,
},
["Barrera definitiva"] = {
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
["Mordedura arremetida"] = {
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
["Residuos volátiles"] = {
366058,
366070,
366090,
},
["Código Vy encriptado"] = {
366060,
},
["Reconstrucción completa"] = {
366062,
368917,
},
["Código Wo encriptado"] = {
366063,
},
["Código Urh encriptado"] = {
366064,
},
["Vientos hipersónicos"] = {
366066,
366067,
},
["[DNT] Kill Credit - Bluefeather Hatchling Plucked"] = {
366068,
},
["Polvo oscurecedor"] = {
366074,
366076,
},
["Descenso atrapante"] = {
366077,
367323,
},
["[DNT] Crowd Scene in Oribos"] = {
366079,
},
["Purify (Channel)"] = {
366080,
},
["RP Scene 010 Convo"] = {
366083,
},
["Pocopoc maligno"] = {
366084,
366700,
},
["Disfunción robustiálica"] = {
366085,
},
["Visión eterna"] = {
366089,
},
["Arenas arremolinadas"] = {
366091,
366092,
366097,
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
["Puños polvopétreos"] = {
366116,
366117,
366118,
366119,
366120,
},
["Matriz brillante"] = {
366121,
},
["Descifrado"] = {
366122,
373854,
380552,
380553,
380554,
380555,
380556,
380558,
380559,
380560,
380561,
380562,
380563,
380564,
380565,
380566,
380567,
380568,
380569,
380570,
380571,
380572,
380573,
380574,
380575,
380576,
380577,
380578,
380579,
380580,
380581,
380582,
380583,
380584,
380585,
380586,
380587,
380588,
380589,
380590,
380591,
380592,
380593,
380594,
380595,
380596,
380597,
380598,
380599,
380600,
380601,
380602,
380603,
380604,
380605,
380606,
380607,
380608,
380609,
380610,
380611,
380612,
380613,
380614,
380615,
380683,
380684,
380686,
380687,
380688,
380689,
380690,
380691,
380692,
380693,
380694,
380695,
380696,
380697,
380698,
380699,
380700,
380701,
380702,
380703,
380704,
380705,
380706,
380707,
380708,
380709,
380710,
380711,
380712,
380713,
380714,
380715,
380716,
380718,
380719,
380720,
380721,
380722,
380723,
380724,
380725,
380726,
380727,
380728,
380729,
380731,
380732,
380733,
380734,
380735,
380736,
380737,
380738,
380739,
380740,
380741,
380742,
380743,
380744,
380745,
380746,
380747,
380748,
380749,
380750,
380752,
380943,
380944,
380945,
380946,
380947,
380948,
380949,
380950,
380951,
380952,
380953,
380954,
380955,
380956,
380957,
380958,
380959,
380960,
380961,
380962,
380963,
380964,
380965,
380966,
380967,
380968,
380969,
380970,
380971,
380972,
380973,
380974,
380975,
380976,
380977,
380978,
380979,
380980,
380981,
380982,
380983,
380984,
380985,
380986,
380987,
380988,
380989,
380990,
380991,
380992,
380993,
380994,
380995,
380996,
380997,
380998,
380999,
381000,
381001,
381002,
381003,
381004,
381005,
381176,
381177,
381178,
381179,
381180,
381181,
381182,
381183,
381184,
381185,
381186,
381187,
381188,
381189,
381190,
381191,
381192,
381193,
381194,
381195,
381196,
381197,
381198,
381199,
381200,
381201,
381202,
381203,
381204,
381205,
381206,
381207,
381208,
381209,
381210,
381211,
381212,
381213,
381214,
381215,
381216,
381217,
381218,
381219,
381220,
381221,
381222,
381223,
381224,
381225,
381226,
381227,
381228,
381229,
381233,
381234,
381235,
385631,
394780,
394789,
398365,
398368,
398369,
398371,
398372,
398374,
398375,
399865,
399866,
399867,
399868,
399869,
399870,
399871,
399872,
399873,
399874,
399875,
399876,
399877,
399878,
399879,
399880,
399881,
399882,
399883,
399884,
399885,
399886,
399887,
399888,
399889,
399890,
399891,
399892,
399893,
399894,
399895,
399896,
399897,
399898,
399899,
399900,
399901,
399902,
399903,
399904,
399905,
399906,
399907,
399908,
399909,
399910,
399911,
399912,
399913,
399914,
399915,
399916,
399917,
399918,
399919,
399920,
399921,
399922,
399924,
399925,
399926,
399927,
399928,
399929,
399930,
399931,
399932,
409482,
410722,
410775,
417096,
417097,
417098,
417099,
417100,
417101,
417102,
417103,
417104,
417105,
417106,
417107,
417108,
417110,
417111,
417112,
417113,
417114,
417115,
417116,
417117,
417118,
417119,
417461,
417877,
417879,
417880,
417882,
417883,
418518,
419941,
420460,
420708,
421623,
421628,
424532,
425647,
425815,
425817,
425835,
425844,
425845,
425862,
425863,
425865,
425866,
425868,
425869,
425870,
426085,
426087,
429005,
429027,
430348,
434849,
437075,
439420,
451741,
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
["Crecer brillo"] = {
366135,
},
["Aparición de devorador"] = {
366138,
},
["Resguardo oscuro"] = {
366139,
},
["Cancel Spells (DNT)"] = {
366140,
},
["Liberar código"] = {
366141,
},
["Agarre del origen"] = {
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
["Salvaguardias grabadas"] = {
366159,
366229,
},
["Emanación toxiciálica"] = {
366184,
},
["Corte en erupción"] = {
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
["Bombardeo cósmico"] = {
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
["Cambiar de color"] = {
366212,
376203,
},
["Pisotear duplicado"] = {
366216,
},
["Cúmulo de gravitones"] = {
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
["Machaque insaciable"] = {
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
["Desuello de las Islas Dragón"] = {
366263,
},
["Minería de las Islas Dragón"] = {
366264,
},
["Channel: Earth from Target (Orb) [DNT]"] = {
366266,
},
["Runa de compulsión"] = {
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
["¡Trabajen más rápido!"] = {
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
["Cuerpo de cobre y cobalto de Pocopoc"] = {
366281,
},
["Cuerpo de rubí y platino de Pocopoc"] = {
366282,
},
["Componentes de oro y rubí de Pocopoc"] = {
366283,
},
["Supresión en cadena"] = {
366287,
},
["Embate con fuerza"] = {
366288,
366289,
},
["Cámara de la catalogadora"] = {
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
["Catalogar"] = {
366294,
372815,
406246,
407888,
1221738,
},
["Lanzamiento con fuerza"] = {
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
["Encadenamiento de esencia"] = {
366307,
366310,
},
["Haciendo malabares"] = {
366308,
366313,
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
["Fortalecer pacto - Súcubo"] = {
366323,
},
["Malabares con el núcleo"] = {
366324,
},
["Fortalecer pacto - Íncubo"] = {
366325,
},
["Sayaad aleatorio"] = {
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
["Núcleo destrozado"] = {
366342,
1231328,
1231334,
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
["Devastador de mundos"] = {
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
["Envoltura estelar"] = {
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
["Crear Collar del íncubo con púas"] = {
366384,
},
["Channel: Carry Bone Bin [DNT]"] = {
366385,
},
["[DNT] Kill Credit: Sphere"] = {
366388,
},
["Ráfaga cósmica"] = {
366389,
},
["Detonación cósmica"] = {
366390,
1246207,
},
["Explosión dirigida"] = {
366391,
366392,
},
["Ablación abrasadora"] = {
366393,
366394,
},
["[DNT] Broke Rock 1"] = {
366395,
},
["[DNT] Broke Rock 2"] = {
366396,
},
["Crear Collar de la súcubo con púas"] = {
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
["Energía cósmica"] = {
366411,
451704,
},
["Escupitajo paralizante"] = {
366412,
366413,
366425,
},
["Esper Locrio"] = {
366416,
366417,
366426,
366427,
},
["Invocación: Construcción de venado rúnico"] = {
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
["Torno genesíaco"] = {
366436,
369786,
},
["Envuelto en terror"] = {
366437,
366521,
},
["Efusión efimerial"] = {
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
["Centauro Makuur"] = {
366465,
},
["Activador de Armagedón de Azeroth"] = {
366468,
},
["Cancelar invocación: Construcción mágica de venado rúnico"] = {
366473,
},
["¡Eyección!"] = {
366479,
},
["[DNT] Give Repair Tool, Get Hammer"] = {
366488,
},
["Ojo entrenado"] = {
366489,
},
["[DNT] Cancel Rock Auras"] = {
366494,
},
["¡Escarabajo aplastado!"] = {
366495,
366496,
},
["Uther"] = {
366497,
},
["Gran revelación"] = {
366518,
366565,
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
["Foco del cielo"] = {
366552,
},
["Acelerón inicial"] = {
366557,
},
["Enjambre de retirada"] = {
366559,
367410,
},
["Haz de globo de agua"] = {
366561,
},
["Agregar afijo de piedra angular: Velado"] = {
366563,
},
["Nova ancestral"] = {
366564,
366610,
366655,
366858,
366859,
},
["Learned Node Terrestrial 02"] = {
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
["Teletransporte: Hogar Inmortal"] = {
366611,
},
["Extraer efimeria"] = {
366612,
366615,
366616,
366618,
},
["Teletransporte a gusano 1"] = {
366613,
},
["Teletransporte a gusano 2"] = {
366622,
},
["[DNT] Reset Fight Heartbeat"] = {
366623,
366624,
},
["Conjunto: Exoplacas de autómata vil"] = {
366626,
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
["Teletransporte a gusano principal"] = {
366654,
},
["Asistente prefabricado"] = {
366656,
368207,
368208,
368210,
},
["Progenitor Rune 3 Widget Icon Spell - Undiscovered (DNT)"] = {
366658,
},
["Progenitor Rune 1 Widget Icon Spell - Undiscovered (ADC)"] = {
366659,
},
["Progenitor Rune 8 Widget Icon Spell - Undiscovered (ADC)"] = {
366660,
},
["Progenitor Rune 10 Widget Icon Spell - Undiscovered (DNT)"] = {
366661,
},
["Progenitor Rune 4 Widget Icon Spell - Undiscovered (ADC)"] = {
366662,
},
["Progenitor Rune 9 Widget Icon Spell - Undiscovered (DNT)"] = {
366663,
},
["Progenitor Rune 12 Widget Icon Spell - Undiscovered (DNT)"] = {
366664,
},
["Erupción impía"] = {
366665,
},
["Acceder a reservas áuricas"] = {
366667,
},
["Recuperar reservorio de ánima portátil"] = {
366668,
},
["Generar especie codificada"] = {
366669,
},
["Restaurar potencias genesíacas"] = {
366670,
},
["Mezclar componentes de utilidad"] = {
366671,
},
["Sintetizar implemento de combate complementario"] = {
366672,
},
["Impacto de orbe errático"] = {
366673,
},
["Cancelación de anillo"] = {
366675,
},
["Obtención de esquema"] = {
366676,
},
["Rajamundos"] = {
366677,
366678,
366776,
},
["Penguin Soul"] = {
366680,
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
["Play Movie [DNT]"] = {
366690,
},
["Flagelo gravitatorio"] = {
366701,
},
["Aurélida de Pocopoc"] = {
366702,
},
["Radiación de azerita"] = {
366703,
},
["Cosmetic - State Dead - Conditioned Vis"] = {
366705,
},
["Area Searched - Sound Only"] = {
366707,
},
["Descarga fétida"] = {
366710,
428889,
},
["Pocobold"] = {
366711,
366718,
},
["Conjunto: Vestimentas del valarjar honorífico"] = {
366715,
},
["Colapso espacial"] = {
366716,
},
["[DNT] Search"] = {
366717,
},
["Un camino vil por el tiempo: Iniciar misión cuando se elimina el aura"] = {
366721,
},
["[DNT] Chest Mount Jelly"] = {
366722,
},
["Carnicería subterránea"] = {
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
["Bien común - Horda"] = {
366741,
},
["Bien común - Alianza"] = {
366742,
},
["Mecanismo brillante"] = {
366743,
},
["Portal a Torghast"] = {
366748,
},
["[DNT] Jiro Channel Visual"] = {
366751,
},
["Trampas de estasis perpetuas"] = {
366752,
},
["Arsenal: Armamentos Hierro Negro"] = {
366756,
},
["Secretos arrancados"] = {
366757,
366884,
},
["Ataque de hiperluz"] = {
366758,
366759,
},
["[DNT] Pet Creature"] = {
366762,
},
["Reconstitución de alma"] = {
366767,
366768,
},
["[DNT]Cancel Pet Creature"] = {
366770,
},
["Abandonando a Azurathel"] = {
366771,
},
["Amalgama de almas"] = {
366773,
},
["Consumo de azerita"] = {
366777,
366778,
369794,
},
["Azerita contaminada"] = {
366781,
366782,
},
["Hidrolia alta a media (Destrucción)"] = {
366785,
},
["Arsenal: Cuchillas de Elune"] = {
366786,
},
["Conjunto: Atavíos de arcanum maligno"] = {
366787,
},
["Conjunto: Ropas de medianoche de vagabundo"] = {
366788,
},
["Cangrejo cascarudo"] = {
366789,
},
["Plumarraco"] = {
366790,
},
["Valdemar Padre"] = {
366791,
},
["Barril celestial"] = {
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
["Cadena explosiva"] = {
366818,
366821,
},
["Aceleración de avance"] = {
366820,
},
["Núcleo radiactivo"] = {
366822,
366943,
},
["Conjurando patrón"] = {
366828,
366829,
366830,
366832,
366922,
},
["Mini Maka'jin"] = {
366833,
},
["Llave arcana"] = {
366834,
},
["Cerrojo de teletransportador"] = {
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
["Drazka'zet, el Colérico"] = {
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
},
["[DNT] Screechflight Totem Channeling"] = {
366854,
367225,
},
["Bee Soul"] = {
366857,
},
["Esfera de meditación iluminada"] = {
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
["Destruir automa"] = {
366868,
366968,
},
["[DNT] Start Wave 3 Ping"] = {
366870,
},
["[DNT] Start Wave 4 Ping"] = {
366871,
},
["Fin miserable"] = {
366872,
},
["[DNT] Start Wave 5 Ping"] = {
366873,
},
["Restablecer fase"] = {
366874,
369827,
},
["[DNT] Orb Charging"] = {
366875,
},
["Espada de marcar"] = {
366876,
366890,
},
["Pocopoc majestuoso encantador"] = {
366877,
366883,
},
["Activador de área de impresora 3D"] = {
366878,
},
["[DNT] Orb Charged Explosion"] = {
366879,
},
["Impresora 3D corrompida"] = {
366880,
},
["Incienso del infinito"] = {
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
["Aparición de bruto"] = {
366892,
},
["Exit [DNT]"] = {
366906,
448424,
},
["El resguardo roto"] = {
367247,
},
["Barra de energía de prototipo de absolución"] = {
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
["Fingir muerte permanente (dormido)"] = {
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
["Puntos de pesca por doquier"] = {
366929,
},
["Piedra angular del nidal"] = {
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
["Aparatos de Xy'rath"] = {
366937,
},
["Telaraña multiuso de Xy'rath"] = {
366939,
366942,
366944,
},
["Piedra de hogar iluminada"] = {
366945,
},
["Acudir"] = {
366948,
472213,
},
["Lor'themar and Baine RP Heard"] = {
366952,
},
["RP Chat Bubble on Baine"] = {
366954,
},
["Destrozador de mundos"] = {
366955,
367050,
367051,
367053,
367054,
},
["Desbloquear comprensión del contraltiano"] = {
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
371511,
371512,
},
["RP Chat Bubble on Tal-Inara"] = {
366961,
},
["Ash'adar, Presagista del amanecer"] = {
366962,
},
["Secundus Locus revelado"] = {
366963,
},
["Aparición de automa"] = {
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
["Matriz de traslado de negociante"] = {
367013,
},
["[DNT] Clones Up"] = {
367018,
},
["[DNT] Cancel Clones Up"] = {
367019,
},
["Alijo con trampas de Xy'rath"] = {
367021,
},
["[DNT] Pet Exclusion Aura"] = {
367022,
},
["Maw Firing at Automa Cosmetic"] = {
367024,
367025,
},
["Alijo abierto de Xy'rath"] = {
367026,
},
["Presionar"] = {
367027,
367030,
367031,
367032,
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
["Traje extra de Xy'rath"] = {
367036,
453927,
},
["Teletransporte de láser de las Fauces"] = {
367038,
367039,
367040,
367044,
367045,
367046,
},
["Teletransporte de láser de automa"] = {
367041,
367042,
367043,
367047,
367048,
367049,
},
["Manjar de terciopelo rojo"] = {
367052,
367057,
},
["Enlightened Pondering"] = {
367056,
},
["Atravesar barrera arcana"] = {
367072,
},
["[DNT] Around Genesis Fields"] = {
367074,
},
["Trampa primitiva"] = {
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
["Hambre en aumento"] = {
367110,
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
["Runa vantus: Skolex, el Devorador insaciable"] = {
367120,
367121,
},
["Runa vantus: Dausegne, la Oráculo caída"] = {
367125,
367126,
},
["Runa vantus: Panteón Prototipo"] = {
367127,
367128,
},
["Runa vantus: Lihuvim, Arquitecto principal"] = {
367129,
367130,
},
["Runa vantus: Halondrus, el Recolector"] = {
367131,
367132,
},
["Runa vantus: Anduin Wrynn"] = {
367133,
367134,
},
["Runa vantus: Señores del terror"] = {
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
["Escombros desprendidos aleatorios"] = {
367146,
},
["[DNT] Summon Treasure"] = {
367149,
367396,
367452,
1284711,
},
["Crear tierra despierta"] = {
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
["¡Inventivo!"] = {
367158,
},
["[DNT] Pollen Visual"] = {
367160,
},
["Crear fuego despierto"] = {
367161,
},
["Usando dispositivo"] = {
367162,
},
["Crear orden despierto"] = {
367163,
},
["NPC Ancient Translocator Teleport Cosmetic"] = {
367164,
},
["Crear aire despierto"] = {
367165,
},
["Crear escarcha despierta"] = {
367166,
},
["Crear descomposición despierta"] = {
367167,
},
["EeTR: ¡Dragones!"] = {
367168,
375007,
},
["Servidor naciente derrotado"] = {
367169,
},
["RP Scene 0025 Convo"] = {
367174,
369309,
369310,
},
["Construction Site Duration [DNT]"] = {
367182,
},
["RP Scene 0031 Convo"] = {
367183,
},
["RP Scene 0032 Convo"] = {
367184,
369057,
},
["Play Either Scene 031 or 032"] = {
367185,
},
["[DNT] Passed Through"] = {
367188,
},
["Robot de taller útil"] = {
367189,
},
["JZB Test Mount"] = {
367190,
},
["Sable insignia de Xy'rath"] = {
367191,
},
["Baluarte progenitor"] = {
367193,
367194,
},
["Activador de área de trampa"] = {
367195,
},
["Visual: Taunt [DNT]"] = {
367196,
},
["Aura de trampa"] = {
367197,
},
["Reliquia progenitora inestable"] = {
367199,
},
["Círculo musical jiro"] = {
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
["Efimeria inestable"] = {
367220,
367221,
},
["Cargar la Luz"] = {
367223,
},
["Brote de espíritu"] = {
367226,
367230,
367231,
382731,
409894,
1244312,
},
["Tormento retumbante"] = {
367227,
367228,
},
["Purificación de radiancia"] = {
367229,
},
["Marcar vigilar potenciación"] = {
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
["Paquete de pociones portátil"] = {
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
["Set Floor Layout P3"] = {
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
["Ping Creatures [DNT]"] = {
367249,
},
["Foco veridiano"] = {
367250,
},
["Prueba de disminución"] = {
367252,
},
["Prueba imponente"] = {
367253,
},
["Reliquia progenitora gigante"] = {
367274,
},
["Efimeria incapacitante"] = {
367275,
367276,
},
["Reliquia progenitora contaminada"] = {
367277,
},
["Efimeria debilitante"] = {
367278,
367279,
},
["P2 Health Trigger"] = {
367280,
367282,
434735,
434976,
},
["P3 Health Trigger"] = {
367281,
367287,
434984,
434985,
},
["Eliminar toda la sangre de Azeroth"] = {
367284,
},
["[DNT] Place Eggs Visual"] = {
367291,
},
["Ofrenda a los Primeros"] = {
367293,
},
["Sheep Soul"] = {
367295,
},
["Bat Soul"] = {
367296,
},
["Implosión cósmica"] = {
367298,
},
["Contribución: Cajón de suministros de caza"] = {
367300,
},
["Suministros para cacería en planicies"] = {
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
["Play Movie: [ARF] Anduin Raid Finale"] = {
367306,
},
["Ingenio del arquitecto"] = {
367307,
368203,
368937,
368976,
},
["Play Movie Jailer Raid Finale"] = {
367308,
},
["Play RTC/Movie: [JPS] Jailer Raid Intro"] = {
367309,
},
["Bombardeo resplandeciente"] = {
367310,
367312,
367313,
367314,
},
["[DNT] Abandon - Questgiver Returns"] = {
367311,
},
["Creación de prototipo de gasterópodo"] = {
367315,
},
["Bestia caminante"] = {
367317,
367338,
},
["Aguijón sobrecargado"] = {
367318,
},
["Lamido"] = {
367322,
367339,
},
["Rings Cosmetic"] = {
367324,
},
["Luminosidad prismática"] = {
367325,
},
["Espléndidamente crítico"] = {
367327,
},
["Salto hacia adelante"] = {
367328,
},
["Embestida en caparazón"] = {
367329,
},
["Profusión efimerial"] = {
367330,
},
["Círculo de canto"] = {
367331,
},
["Enseñanza positiva"] = {
367332,
367425,
},
["Protoforja de bolsillo"] = {
367333,
368710,
368723,
368726,
},
["Enjambre de festín interminable"] = {
367336,
},
["Subrutinas de adaptación"] = {
367342,
367343,
},
["Salto potente"] = {
367346,
418315,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 3"] = {
367348,
},
["Conjunto: Ajuar de medianoche de errante"] = {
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
["Bestias caminantes"] = {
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
["Rune of Damnation Achievement Visual"] = {
367401,
},
["Is On Summit [DNT]"] = {
367402,
},
["Enseñanza negativa"] = {
367403,
367423,
},
["Colección de logros"] = {
367404,
},
["Aumento eterno"] = {
367405,
},
["Quemaduras de sodiato"] = {
367406,
},
["Averiar armadura"] = {
367413,
368171,
368174,
368219,
},
["Modo de distribución de bocadillos"] = {
367415,
},
["Senda del Mercader Callejero"] = {
367416,
},
["[DNT] Boss Emote - Controller Siphoning Power"] = {
367417,
},
["Channel: Push Water Current [DNT]"] = {
367419,
377530,
},
["Conductos gratis"] = {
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
["Conversación - Íncubo de Altamontaña"] = {
367444,
},
["Conversación - Íncubo de Stormheim"] = {
367445,
},
["Conversación - Íncubo de Val'Sharah"] = {
367448,
},
["Minimizar"] = {
367453,
367497,
},
["Huevo de avispa"] = {
367454,
},
["Espléndidamente virtuoso"] = {
367455,
},
["Pocopoc minimizado"] = {
367456,
},
["Espléndidamente versátil"] = {
367457,
},
["Espléndidamente veloz"] = {
367458,
},
["Huevo aplastado"] = {
367459,
},
["Avispa en eclosión"] = {
367460,
},
["Cancelar Minimizar"] = {
367461,
},
["[DNT] Nest Summon Gone Tracker"] = {
367462,
},
["[DNT] Summon Devourers"] = {
367463,
},
["Tiro de la suerte"] = {
367464,
},
["Habilitar taxinodo de Anduin"] = {
367468,
},
["Poner huevos"] = {
367469,
367473,
368265,
1276388,
1276389,
1276390,
1313541,
1313542,
},
["Instrumento de difusión del protector"] = {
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
["Mutilación con zarpa sañosa"] = {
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
["Do"] = {
367492,
},
["Fa"] = {
367493,
},
["Pararrayos shikaar"] = {
367498,
},
["Recuerdo silábico"] = {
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
["Explosión regular"] = {
367502,
367522,
},
["Ráfaga de hiperluz"] = {
367508,
},
["Detrás del velo"] = {
367512,
367572,
371446,
},
["Suministro limitado"] = {
367513,
},
["Inspeccionando bienes"] = {
367514,
},
["Eliminar acumulación de poción"] = {
367515,
},
["Ping Creatures 2 [DNT]"] = {
367520,
},
["Saeta de huesos"] = {
367521,
382621,
472072,
},
["Poder insoportable"] = {
367523,
},
["Aparición de negociante"] = {
367524,
368400,
471194,
},
["Misil exterminador"] = {
367527,
},
["Escudo de vida desviada"] = {
367530,
368383,
368903,
},
["Gran portal de devorador"] = {
367531,
},
["Succión de falla mayor"] = {
367532,
},
["Surgimiento de Skolex"] = {
367533,
},
["Succión de falla"] = {
367534,
},
["Skitter Cosmetic"] = {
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
["Estallido reformante"] = {
367549,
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
["Temperatura de núcleo óptima"] = {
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
["Crear ira despierta"] = {
367567,
},
["Transformación protopológica"] = {
367568,
},
["Bajo fuego"] = {
367570,
},
["Baluarte genesíaco"] = {
367573,
},
["Conjunto: Cascabeles de arlequín de la Luna Negra"] = {
367579,
},
["Combatiente detecta al jugador"] = {
367580,
367581,
},
["Conjunto: Ropas violetas de vagabundo"] = {
367582,
},
["Conjunto: Ajuar violeta de errante"] = {
367583,
},
["Entorno en descomposición"] = {
367584,
},
["Tizona fundida primigenia"] = {
367585,
},
["Maza fundida primigenia"] = {
367586,
},
["Espada maléfica abrasada obsidiana"] = {
367587,
},
["Alabarda abrasada obsidiana"] = {
367588,
},
["Aplastacaras abrasado obsidiana"] = {
367589,
},
["Mandoble abrasado obsidiana"] = {
367590,
},
["Triturador abrasado obsidiana"] = {
367591,
},
["Invocador abrasado obsidiana"] = {
367592,
},
["Rebanador abrasado obsidiana"] = {
367593,
},
["Hacha de runas abrasada obsidiana"] = {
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
["Avambrazos fundidos primigenios"] = {
367601,
},
["Gran cinturón fundido primigenio"] = {
367602,
},
["Espaldares fundidos primigenios"] = {
367603,
},
["Quijotes fundidos primigenios"] = {
367604,
},
["Yelmo fundido primigenio"] = {
367605,
},
["Guanteletes fundidos primigenios"] = {
367606,
},
["Escarpes fundidos primigenios"] = {
367607,
},
["Coraza fundida primigenia"] = {
367608,
},
["Brazales de placas de expedicionario"] = {
367609,
},
["Botas de placas de expedicionario"] = {
367610,
},
["Sujeción experta de expedicionario"] = {
367611,
},
["Muñequeras aliadas de compañerismo"] = {
367614,
395965,
396174,
},
["Peto aliado de generosidad"] = {
367615,
},
["Botas de guerra furibundas de impunidad"] = {
367616,
371841,
},
["Yelmo furibundo de venganza"] = {
367617,
},
["Cinturón de pirofrío inestable"] = {
367618,
},
["Musleras de pirofrío de preparación"] = {
367619,
},
["Mantarraya de ondas acechacoral"] = {
367620,
},
["Estrella perversa potenciada"] = {
367621,
367631,
367632,
367634,
369353,
},
["Defensor fundido primigenio"] = {
367622,
},
["Escudo del hogar"] = {
367623,
372031,
372032,
},
["Aura de reflejo"] = {
367626,
},
["Conjunto: Municiones de trampero"] = {
367627,
},
["Conjunto: Cadenas del valarjar honorífico"] = {
367633,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
},
["Conjunto: Ajuar azur de errante"] = {
367637,
},
["Conjunto: Ropas azures de vagabundo"] = {
367638,
},
["Eliminar a Plumiligero"] = {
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
["Tenacidad del sobreviviente"] = {
367651,
},
["Dentellada venenosa"] = {
367652,
368155,
},
["[DNT] Pylon Activation Credit"] = {
367653,
},
["Atraer la Luz"] = {
367658,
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
["Lupino devoto"] = {
367673,
367704,
},
["Gran vermis atiborrado abisal"] = {
367676,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["Scaling"] = {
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
["Control de salud de Azeroth"] = {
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
["Establecer mapa de piedra angular: Tazavesh: Calles de Maravillas"] = {
367698,
},
["Mini Ursoc"] = {
367702,
},
["Reintegración esquemática: Lupino devoto"] = {
367703,
},
["Crisol"] = {
367706,
},
["Aleación de pirofrío"] = {
367712,
},
["Aleación abrasada obsidiana"] = {
367713,
},
["Aleación furibunda"] = {
367714,
},
["Desgarro de lupino"] = {
367722,
367726,
},
["Colocar gualdrapa de Roca Negra"] = {
367725,
367727,
},
["Seguidores de Alamuerte: Reacción de fuerza"] = {
367730,
},
["[DNT] Teleport Out of Vessel Chamber"] = {
367731,
},
["Egbob"] = {
367732,
},
["Sabiduría del raptora"] = {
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
["Tití vidente"] = {
367743,
},
["Open Window: Explorers - Cataloger's Camp [DNT]"] = {
367744,
},
["Camera: UI Widget + Progression [DNT]"] = {
367745,
448447,
},
["Zumbadora"] = {
367748,
},
["Rollo"] = {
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
["Sacudida cósmica"] = {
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
["Mirror Image Spawn (Ignore Phase Shift, Ghost Cosmetics)"] = {
367772,
},
["Haz de agua 2"] = {
367773,
},
["Cancelar alma perdida"] = {
367774,
},
["Alma exiliada"] = {
367775,
},
["Pezuñaplastante"] = {
367778,
},
["Formaciones cósmicas"] = {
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
["Cargar rollo"] = {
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
["Funda para rollo de acceso rápido"] = {
367793,
},
["Roca de la suerte"] = {
367794,
},
["Vigía de la cazadora"] = {
367800,
},
["Fragmento de falla pulsante"] = {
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
["Impacto de rompetierras"] = {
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
["RP Scene 009 Trash Event Started Convo"] = {
367817,
},
["[DNT] Ping Ward - SE"] = {
367818,
},
["Existencia blasfema"] = {
367819,
387162,
},
["Generic Interact Gold Alpha"] = {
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
["RP Scene 009 Trash Event Ended Convo"] = {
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
["Núcleo de intensidad del recolector"] = {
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
["Jaula mental intrusiva"] = {
367885,
368785,
},
["Invixyble"] = {
367891,
},
["Fuente de poder efimerial"] = {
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
["Telaraña resonante"] = {
367911,
367938,
},
["Caparazón resonante"] = {
367912,
367939,
},
["Mucosa resonante"] = {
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
["Cicatrices de conflicto fraternal"] = {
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
["Desesperación de los restos"] = {
367951,
368690,
},
["Singularidad suprema"] = {
367952,
368845,
368863,
368865,
},
["Sentencia retorcida"] = {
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
["Conjunto: Envolturas de batalla del valarjar honorífico"] = {
367967,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["Arena prodigiosa"] = {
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
["Jailer Intro Complete Quest"] = {
368009,
},
["Jailer Finale Complete Quest"] = {
368010,
},
["Anduin Finale Complete Quest"] = {
368011,
},
["Charco de podredumbre infecciosa"] = {
368014,
368015,
},
["Derribo de la mina del castigador"] = {
368017,
},
["Summon Vombata"] = {
368018,
368073,
},
["Matriz defensiva"] = {
368021,
},
["Resonancia cinética"] = {
368024,
368062,
},
["Resonancia hendedora"] = {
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
["Bufónido saltarín"] = {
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
["Sacos de crías"] = {
368042,
368043,
368044,
},
["Pústulas infectadas"] = {
368045,
},
["Telaraña cósmica"] = {
368047,
},
["Reliquia Wo"] = {
368049,
},
["Ilusión de automa"] = {
368050,
},
["Tela de araña cósmica"] = {
368052,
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
["Construir automa"] = {
368064,
368160,
},
["Construir automa Vy"] = {
368065,
},
["Construir automa Urh"] = {
368066,
},
["Construir automa Wo"] = {
368067,
},
["Contenedor de muestras de Firim"] = {
368068,
},
["Desencriptado"] = {
368070,
},
["Preservación o Devastación"] = {
368072,
},
["Campo de desplazamiento"] = {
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
["Poder marchitante"] = {
368081,
373753,
374961,
375687,
396102,
397192,
},
["Rugido extenuante"] = {
368085,
},
["Contenedor de especímenes de Firim"] = {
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
["Faucerrata escupeplaga colosal"] = {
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
["Faucerrata espectral colosal"] = {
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
["Campo de invisibilidad de Wo"] = {
368162,
368244,
370448,
},
["Veneno glutinoso"] = {
368163,
368191,
},
["[DNT] Finish Line"] = {
368164,
},
["[DNT] Summon Chest Cover"] = {
368165,
406424,
},
["Barrera cargada"] = {
368166,
368167,
368168,
368169,
433861,
},
["Dron de defensa"] = {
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
["Protocolo de fortificación de Vy"] = {
368183,
},
["Patrón de regeneración de Wo"] = {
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
["Armadura faltante"] = {
368204,
},
["¡Estallido de huevo!"] = {
368214,
},
["[DNT] Goodbye"] = {
368217,
},
["Matar devoramundos retorcidos"] = {
368222,
368227,
},
["Conjunto: Ataduras de corteza de pesadilla de archidruida"] = {
368236,
1218925,
},
["Invocar reliquias"] = {
368237,
368628,
369305,
},
["Código Urh desencriptado"] = {
368239,
},
["Código Vy desencriptado"] = {
368240,
368495,
368496,
368499,
},
["Código Wo desencriptado"] = {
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
["Conjunto: Atavíos de caldera durmiente"] = {
368248,
},
["Conjunto: Huesos del cazador de sangre"] = {
368249,
},
["Conjunto: Ropaje de bucanero aventurero"] = {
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
["Sobrecargar núcleo"] = {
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
["Marcar criatura"] = {
368260,
},
["Guardián de reliquias"] = {
368268,
369304,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["Conjunto: Ajuar carmesí de errante"] = {
368270,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["Conjunto: Ropas carmesí de vagabundo"] = {
368272,
},
["Summon and Maintain Gnoll Monarch, Unmounted"] = {
368274,
},
["Sanaciones conjuntas"] = {
368275,
},
["Canasta de fruta misteriosa"] = {
368278,
368281,
368284,
368290,
368291,
368300,
368302,
},
["Summon Gnoll Monarch, Unmounted"] = {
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
["Conversación de Dracomandante Veridia"] = {
368293,
},
["Avizor cargado"] = {
368295,
},
["Conjunto: Placa de batalla del valarjar honorífico"] = {
368301,
},
["Summon Gnoll Monarch, Mounted"] = {
368303,
},
["Summon and Maintain Gnoll Monarch, Mounted"] = {
368304,
},
["Conjunto: Ajuar nevado de errante"] = {
368305,
},
["Conjunto: Ropas nevadas de vagabundo"] = {
368306,
},
["Conjunto: Ropaje de bucanero elegante"] = {
368307,
},
["Activar OVOXPLOSIÓN"] = {
368309,
368311,
368795,
},
["[DNT] Cancel Q5 Convos"] = {
368310,
},
["Arsenal: Armamentos de fuego vil rubí"] = {
368312,
},
["[DNT] Mark Complete"] = {
368313,
430502,
},
["Rosadín"] = {
368314,
},
["Núcleo de automa infestado"] = {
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
["Charco de ácido suave"] = {
368321,
},
["Notas de canción"] = {
368323,
},
["Agregar afijo de piedra angular: Encriptado"] = {
368328,
},
["Summon and Maintain Riding Slime"] = {
368330,
},
["Summon Riding Slime"] = {
368331,
},
["Anduin Achievement Spawn Cosmetics"] = {
368333,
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
["Telaraña atrapante"] = {
368340,
},
["Telaraña venenosa"] = {
368341,
},
["Recrecimiento geomental"] = {
368342,
},
["Destrucción de Recrecimiento geomental"] = {
368343,
},
["Búsqueda de amenazas"] = {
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
["Set Floor Layout Open"] = {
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
["Tierra devorada"] = {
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
["Cancel P2 Health Trigger"] = {
368384,
},
["Cancel P3 Health Trigger"] = {
368385,
},
["Enseñanzas de los antiguos."] = {
368389,
},
["Inicio del ritual del Manantial"] = {
368390,
},
["Fin del ritual del Manantial"] = {
368391,
},
["Berrinche"] = {
368396,
368416,
368477,
449201,
449202,
},
["Golpes punzantes"] = {
368402,
},
["[DND] Spawn Visual State 00"] = {
368404,
373134,
374962,
375498,
},
["Aluvión enfurecido"] = {
368406,
368408,
},
["Últimos momentos"] = {
368410,
},
["Lanzamiento de miel"] = {
368411,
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
["Luz purgadora"] = {
368428,
419672,
419695,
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
["Baluarte de guardia"] = {
368457,
368458,
},
["Ataque de guardia"] = {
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
["Cosmetic - Channel"] = {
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
368490,
},
["Decantador de potencial sin explotar"] = {
368491,
},
["Restauración de Urh"] = {
368494,
},
["Depositando"] = {
368498,
},
["Escalar árbol"] = {
368500,
368501,
368503,
},
["Llamada de raptora"] = {
368502,
368504,
},
["Dismiss Gnoll Monarch Mounted"] = {
368505,
},
["Ráfaga mortal"] = {
368506,
},
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["Ira suprema"] = {
368511,
},
["Aluvión de aguijonazos"] = {
368522,
368523,
},
["Llamada obrera"] = {
368528,
368763,
},
["Quest Skip Enable Anduin Taxi Node"] = {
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
["Dismiss Riding Slime"] = {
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
["Otorgar código"] = {
368557,
368558,
},
["Teletransporte: Garras de Dominación"] = {
368563,
},
["Bombardeo oscuro"] = {
368567,
368568,
368569,
},
["Get Player and Monarch on Vehicle"] = {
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
["Habilidad de basura genérica"] = {
368576,
},
["[DNT] Changed Color"] = {
368577,
368578,
368579,
},
["Explosión de choque de luz"] = {
368580,
368582,
368584,
},
["Abandon Riding Slime Quest"] = {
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
["Mordedura de devorador rabioso"] = {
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
["Mordisqueador sigiloso"] = {
368602,
},
["[DNT] Side 10 - Matriarch Lure Convo Over"] = {
368603,
},
["Charco de ácido mediano"] = {
368604,
},
["Charco de ácido fuerte"] = {
368605,
},
["¡Un tour aéreo guiado!"] = {
368606,
},
["Pilar de choque de luz"] = {
368607,
},
["[DNT] Side 10 - Abandon Event"] = {
368609,
},
["Owen Debug"] = {
368611,
},
["¡Sujétate bien!"] = {
368614,
},
["[DND] Ride Vehicle Immunities"] = {
368618,
},
["Veneno mortífago"] = {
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
["Shocking Cosmetic"] = {
368631,
390265,
390266,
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
["Espada obtenida"] = {
368649,
368657,
},
["Hacha obtenida"] = {
368650,
368656,
},
["Maza obtenida"] = {
368652,
368655,
},
["Varita obtenida"] = {
368653,
368654,
},
["Teletransporte a Krev'rel"] = {
368658,
},
["Módulo de hombros del Sepulcro"] = {
368663,
},
["Módulo de pecho del Sepulcro"] = {
368664,
},
["Módulo de yelmo del Sepulcro"] = {
368665,
},
["Módulo de piernas del Sepulcro"] = {
368666,
},
["Módulo de manos del Sepulcro"] = {
368667,
},
["Enviar al gnoll monarca para entregar"] = {
368680,
},
["Efimeria"] = {
368682,
368683,
369502,
},
["Favor de los Eternos"] = {
368687,
368688,
},
["Favor de inminencia invernal"] = {
368693,
368698,
},
["Favor de orden divina"] = {
368694,
368699,
369185,
},
["Favor de esperanza cosechada"] = {
368695,
368701,
},
["Favor de victoria asegurada"] = {
368696,
369186,
369187,
369188,
},
["Favor del final"] = {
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
["Disfraz de gritovuelo av-ALADO"] = {
368743,
},
["Alojamiento de contención"] = {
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
["Ausente"] = {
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
["Cancelar invocación: Construcción mágica de venado rúnico (transporte)"] = {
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
["Eco rompeluz"] = {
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
421539,
423655,
423733,
423812,
424179,
424511,
425367,
425797,
425877,
426103,
431564,
432906,
432960,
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
["Alas pesadas"] = {
368838,
},
["Protocolo de liberación"] = {
368846,
},
["Weapon Cosmetic"] = {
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
["Reliquia genesíaca"] = {
368891,
368900,
},
["Dracorreptante sinuoso"] = {
368893,
},
["Transformación de cáscara"] = {
368895,
},
["Protodraco renovado"] = {
368896,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["Velocidraco vendaval"] = {
368899,
},
["Draco salvaje de risco"] = {
368901,
},
["[DNT] On Final Boss"] = {
368902,
},
["Carga sacudidora"] = {
368906,
},
["Contrabandear reliquias"] = {
368909,
},
["Reserva de reliquias"] = {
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
["Conflagración de las sombras"] = {
368930,
368931,
},
["Efecto de emboscada de gnoll"] = {
368935,
},
["Energización de vals rúnico eterno"] = {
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
["Carga rompetierras"] = {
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
["Montar monarca"] = {
368974,
},
["Summon Riding Slime Monarch"] = {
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
["Invocar a Alluss"] = {
369009,
369010,
},
["Pez recolectado"] = {
369014,
},
["Asistir al festín"] = {
369015,
},
["[DNT] Splash"] = {
369021,
369023,
369024,
375860,
392952,
},
["Ola de fuego"] = {
369025,
},
["Motor térmico"] = {
369026,
369029,
},
["[DNT] Absorb"] = {
369030,
},
["Barrera sacra"] = {
369031,
},
["Comida colmillarr"] = {
369032,
},
["Activar vigilantes"] = {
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
["Llama rastreadora"] = {
369048,
369049,
369052,
369053,
},
["Tirar piedra"] = {
369055,
394948,
450180,
},
["Estruendo abrasador"] = {
369061,
369062,
369200,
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
["Desenergizar"] = {
369101,
413467,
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
["Llamar jinetes de murciélagos"] = {
369111,
369112,
},
["[DNT] Called"] = {
369113,
},
["Cosmetic - Target"] = {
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
["Alivio de la tierra"] = {
369193,
1218080,
},
["Dragonflight (Temp)"] = {
369195,
},
["Erupción de ascuas"] = {
369199,
1275845,
1275846,
1275851,
},
["Portal temporal al Futuro Primalista"] = {
369203,
},
["Haz destrozaplanetas"] = {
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
["Reliquia contaminada"] = {
369258,
},
["Llevar munición de balista"] = {
369262,
409375,
},
["Renown Level Up"] = {
369270,
},
["Obligar a equipar lanza de gnoll"] = {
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
["Llamar alasombría obsidiana"] = {
369293,
},
["Emboscada de gnoll parte 2"] = {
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
["Clonar oveja"] = {
369320,
382471,
},
["Llama obsidiana"] = {
369332,
},
["Perímetro ovino"] = {
369333,
383172,
},
["Anims: MountFlight Anims = Run"] = {
369334,
},
["Golpe de fisura"] = {
369335,
388310,
392364,
392365,
1259111,
1259112,
1259115,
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
["Despertar espíritu"] = {
369346,
},
["Summon and Maintain Barrel"] = {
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
["Invocar buen muchacho"] = {
369360,
373763,
},
["Atracción temporal completa"] = {
369361,
373315,
},
["Rescate de la burbuja de tiempo"] = {
369362,
},
["Relámpago primigenio"] = {
369364,
369442,
},
["Atrapado en piedra"] = {
369366,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["Abandonar burbuja de tiempo"] = {
369369,
},
["Ojo de infinidad"] = {
369375,
397565,
411165,
},
["Capa del Exiliado persistente"] = {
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
["Tempestad de encarnado"] = {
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
["Pedestal del cazador"] = {
369414,
},
["Cristales dilatadores de tiempo"] = {
369436,
},
["Jade, el Vidente dichoso"] = {
369451,
},
["Unión en la batalla"] = {
369452,
369453,
369454,
},
["Manantial de magia"] = {
369459,
372571,
372581,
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
["Aspecto de los escombros"] = {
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
["Andante Taxi, Reset"] = {
369479,
},
["Brincador de marisma cerúleo"] = {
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
["Summon Andante Taxi Pt. 2"] = {
369489,
},
["Summon Andante Taxi Pt. 1"] = {
369490,
},
["Desmontar y cancelar todo cambio de forma"] = {
369493,
1246763,
1271314,
},
["Infusión de aliento de fuego"] = {
369495,
},
["Escamas de Ébano"] = {
369498,
},
["Chispa de la creación"] = {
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
["Alterar la magia"] = {
369545,
},
["Sparring Aura: Attack1H/CombatAbility1HBig01 [DNT]"] = {
369547,
},
["Llevando suministros"] = {
369548,
369550,
369835,
1239428,
},
["Añadir gorro de cocinero"] = {
369551,
},
["Marca garranegra"] = {
369552,
369553,
369559,
},
["Sparring Aura: Attack1H [DNT]"] = {
369555,
369588,
1242739,
},
["Escena de provocación de Kurog Tótem Siniestro"] = {
369556,
},
["Asesino garranegra"] = {
369557,
},
["Cancel Beckon Trigger Conversation"] = {
369558,
},
["Conversation Aura: Talk/Question/Flex/Salute [DNT]"] = {
369560,
},
["Ver ritual en Cráter Hendetormenta"] = {
369561,
},
["CombatAbility1HBig01>CombatWound [DNT]"] = {
369562,
},
["Aporreo salvaje"] = {
369563,
395753,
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
["Summon Andante Flying Vehicle Pt. 2"] = {
369567,
},
["Summon Andante Flying Vehicle Pt. 1"] = {
369568,
},
["Andante Flying Vehicle, Reset"] = {
369569,
},
["Andante Flying Vehicle, Reset - No Teleport"] = {
369570,
},
["Flecha pesada"] = {
369572,
369573,
369582,
455242,
},
["Listo para arrojar"] = {
369578,
369836,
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
["Tótem sísmico"] = {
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
["Aura de rabia"] = {
369617,
369634,
},
["Megaexplosión"] = {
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
["Gritosombrío"] = {
369666,
},
["Maestro médico"] = {
369672,
},
["Escudo rebotador"] = {
369677,
},
["Rastro de magma"] = {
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
["Miedo ovino"] = {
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
["Aceleración veloz"] = {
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
["Maintain Dervishian"] = {
369731,
},
["Generic Ping 01"] = {
369732,
},
["Maintain Dervishian Clean Up"] = {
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
["Cubriendo ojos"] = {
369745,
370622,
},
["Reinfundir estasis"] = {
369752,
369800,
},
["Llevando cristal"] = {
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
["Saqueo de suministros"] = {
369796,
},
["Abatimiento de estasis"] = {
369801,
},
["Channel: Arcane (MagReadySpellCast) [DNT]"] = {
369812,
},
["Llamas vengativas"] = {
369813,
369815,
},
["Red grande versátil"] = {
369814,
369816,
},
["Advertencia: Planeo"] = {
369820,
},
["Invocar enjambre de fragmentizos"] = {
369829,
},
["Reward"] = {
369830,
},
["Llevar en dragón negro"] = {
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
["Alimentar las llamas"] = {
369846,
405874,
411288,
411299,
},
["Aliento de fuego completo"] = {
369847,
},
["Channel: Scroll Ritual (Frost) [DNT]"] = {
369850,
},
["A la espera de un sanador"] = {
369851,
},
["Channel: Blizzard [DNT]"] = {
369858,
},
["Paquete de retumbo"] = {
369859,
},
["¡Incursión drakkar!"] = {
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
["Mount Speed Mod: Epic Ground/Underwater Mount"] = {
369869,
},
["Befouled Barrier Success [DNT]"] = {
369871,
},
["Mount Speed Mod: Standard Ground/Underwater Mount"] = {
369872,
},
["Llevando batangas de marfil"] = {
369874,
},
["Ataque coordinado"] = {
369875,
},
["Shiverweb Queen Death [DNT]"] = {
369886,
},
["[DNT] Tusk Outriggers on Ground"] = {
369888,
},
["Inicio de carrera inminente"] = {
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
["Trampa de lava"] = {
369900,
369946,
},
["Teletransporte: Lunargenta"] = {
369902,
1264716,
1289674,
1306553,
1312050,
},
["[DNT] Placed Tusk Outriggers"] = {
369905,
},
["Nexo de poder"] = {
369908,
},
["Garfas preparadas"] = {
369909,
},
["Convergencia natural"] = {
369913,
},
["[DNT] Open Dog Cage"] = {
369918,
},
["Inicia Despierta, dracthyr"] = {
369919,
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
["Amplificación ígnea"] = {
369942,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["Conjurar guardián"] = {
369948,
},
["Pisotón de sobrecrecimiento"] = {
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
},
["Compañero shikaar"] = {
370006,
},
["Reiniciar carrera"] = {
370007,
471915,
},
["Colisión de lava"] = {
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
["Toxina gritovuelo"] = {
370035,
},
["[DNT] Red Mist"] = {
370038,
},
["Llevar montón de libros"] = {
370041,
1271439,
},
["Introducción de Lapisagos"] = {
370046,
370064,
},
["Stun"] = {
370052,
},
["Salva de magma"] = {
370054,
370055,
370056,
409095,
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
["Búsqueda de tesoros"] = {
370090,
370304,
370306,
},
["Atleta de deporte de pelota"] = {
370095,
},
["Combinar partes"] = {
370098,
},
["Reposicionar ancla"] = {
370103,
370107,
},
["Aumentar armamentos"] = {
370104,
421355,
},
["Invocar a Kodethi"] = {
370111,
},
["Maintain Kodethi"] = {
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
["Llamar salamandra"] = {
370139,
388975,
},
["Tromba de viento"] = {
370140,
391299,
391300,
391301,
},
["Piedra antigua"] = {
370152,
},
["Invocar escupevapor"] = {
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
["Arrojar el \"huevo\""] = {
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
["[Daon Test]Ultimate Battle-Training"] = {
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
["Arrojando paracaídas"] = {
370219,
374817,
},
["Combat Detector{DNT}"] = {
370220,
370221,
},
["[Daon Test]Beast Battle-Training Stone"] = {
370240,
},
["[Daon Test]Immaculate Elemental Battle-Stone"] = {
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
["RP Scene 0001 Convo"] = {
370258,
471741,
471750,
},
["Estalagmita perforadora"] = {
370259,
},
["Ping - Comment"] = {
370261,
375278,
},
["Se necesita sanación"] = {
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
["Faros"] = {
370271,
},
["Paneo de fuego"] = {
370274,
},
["Usar telescopio de inspección"] = {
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
["Trampa de gritovuelo"] = {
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
["Ejército de llamas"] = {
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
["Hechizo de mejor entrenamiento de Vexagos"] = {
370321,
},
["Fire Breath Training Phase"] = {
370323,
},
["Asistencia del señor Basilton"] = {
370324,
},
["Hechizo supersecreto de Vexagos"] = {
370325,
},
["Baile de múrloc"] = {
370327,
},
["Expedición Dragontina"] = {
370340,
},
["Emberthal Arrives"] = {
370345,
370350,
},
["Devorador de almas de Gladiador eterno"] = {
370346,
},
["[DNT] Screechflight Butcher Swing"] = {
370351,
},
["Portal a Jardines Esmeralda"] = {
370352,
},
["Entramado infundido con efimeria"] = {
370353,
},
["Tributo para los Iluminados"] = {
370356,
},
["Rune of Compulsion Lockout{DNT}"] = {
370358,
},
["Sueño Esmeralda"] = {
370368,
371268,
371269,
373032,
375232,
},
["[DNT] Cancel Emerald Dream"] = {
370369,
371271,
375601,
},
["Cosmetic - Guard Torch Aura"] = {
370373,
},
["Poción calmante"] = {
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
["Aventón"] = {
370388,
383869,
383870,
383897,
383898,
393580,
416828,
1290873,
},
["Line Spacer"] = {
370392,
},
["Jugar vigilia silenciosa"] = {
370393,
},
["Inscripto para la carrera"] = {
370396,
372229,
386210,
386327,
},
["Controlador de la carrera"] = {
370398,
372243,
386207,
386330,
},
["Protección de estrella perversa"] = {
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
["Infusión predestinada: Chispa de la creación"] = {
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
["Definir velocidad"] = {
370414,
},
["[DNT] Kill Credit: Cast a Spell"] = {
370422,
},
["Deslumbrante"] = {
370425,
1248750,
1261981,
},
["Acariciaste a la perrita"] = {
370428,
},
["RP Chat Bubble on Jaina"] = {
370429,
},
["Ellam Pet Counter"] = {
370430,
},
["Collapsing Army Trigger"] = {
370432,
397578,
},
["Compañerismo"] = {
370433,
},
["Ampolla del ojo de la tormenta"] = {
370438,
371354,
},
["Comenzando"] = {
370441,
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
["Ampolla de aire calmo"] = {
370453,
371204,
},
["Ampolla de preservación gélida"] = {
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
["Ampolla de potenciamiento estático"] = {
370463,
370652,
},
["Ampolla de versatilidad templada"] = {
370465,
371172,
},
["Teleport: Tazavesh"] = {
370469,
},
["Desenterrar tesoro"] = {
370471,
},
["Ampolla de destreza gasificada"] = {
370472,
371458,
393700,
393712,
393713,
395803,
},
["Ampolla de delicadeza humeante"] = {
370473,
371457,
393717,
393719,
393721,
395805,
},
["Forzar cerraduras mágicas"] = {
370474,
},
["Ampolla de prontitud cargada"] = {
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
["Ampolla de percepción cristalina"] = {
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
["Podredumbre embotellada"] = {
370521,
371991,
371993,
372046,
},
["Poción de enfoque congelado"] = {
370524,
371033,
},
["Poción de claridad helada"] = {
370525,
371052,
371149,
371151,
371152,
},
["Poción de vitalidad marchitante"] = {
370528,
371039,
371850,
},
["Agente canalizador neural residual"] = {
370533,
371622,
371638,
},
["Suspensión delicada de esporas"] = {
370536,
371055,
},
["Forzar cerraduras arcanas"] = {
370542,
370680,
370681,
},
["Poción elemental de máximo poder"] = {
370543,
371028,
},
["Forzar"] = {
370545,
},
["Poción de maná gasificada"] = {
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
["Poción del céfiro aplacado"] = {
370556,
371125,
371133,
371134,
},
["Poción de ráfagas"] = {
370558,
371164,
371166,
371167,
},
["Poción de revelación estática"] = {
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
["Auriculares de concentración pacífica"] = {
370568,
},
["Resguardo de tierra viviente"] = {
370574,
},
["Presencia elemental"] = {
370584,
},
["Preferido de Elune"] = {
370586,
370588,
370602,
},
["Spawn Thorny Trapper"] = {
370587,
},
["Engendrar trampero espinoso"] = {
370593,
370782,
371326,
},
["Asalto arrasador"] = {
370594,
371562,
},
["Orden de asesinato"] = {
370597,
},
["[DNT] Guardians On Dummy Aura"] = {
370599,
},
["[DNT] Cancel Aura - Guardians On Dummy Aura"] = {
370600,
},
["Drop Egg in Pot"] = {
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
["Corte de magma"] = {
370615,
},
["Arcane Image Illusion Effect [DNT]"] = {
370617,
},
["Cancel Remorseless Winter [DNT]"] = {
370619,
},
["Halcón zancudo esmeralda elusivo"] = {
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
["Gases hediondos"] = {
370633,
370636,
},
["Resguardo elemental"] = {
370634,
},
["Descarga espinosa"] = {
370635,
370639,
},
["Marca candente"] = {
370640,
370642,
370658,
370659,
373053,
422589,
},
["Espejo furibundo"] = {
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
["Aparición de tierra"] = {
370664,
377493,
},
["Caldero para pociones de poder"] = {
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
["Caldero para pociones de máximo poder"] = {
370672,
371588,
371608,
371613,
},
["Caldero de los poká"] = {
370673,
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
},
["Piedra de alquimista resistente"] = {
370676,
372134,
375844,
},
["Piedra de alquimista de prontitud"] = {
370677,
375626,
396047,
},
["Conjunto: Dedicación de Caballero de sangre"] = {
370686,
},
["Detector de metales de expedición"] = {
370687,
},
["Comienzo forzado"] = {
370688,
},
["Administración"] = {
370689,
},
["Administrar dosis en la comida de la matriarca"] = {
370691,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
370693,
},
["Domando una nutria"] = {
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
["Transmutar: Descomposición a elementos"] = {
370714,
},
["Transmutar: Orden a elementos"] = {
370715,
},
["Convergente primigenio"] = {
370717,
},
["Omniodraconis"] = {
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
["Draconio fluido estable"] = {
370729,
},
["Sal de cría"] = {
370730,
},
["Aceite crispafuego"] = {
370731,
},
["Aumento de poción agitadora"] = {
370732,
},
["Ornamento de ampolla reactiva"] = {
370733,
},
["Introspección ilustre"] = {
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
["Experimentación con pociones básica"] = {
370743,
},
["Experimentación con pociones avanzada"] = {
370745,
},
["Experimentación con ampollas básica"] = {
370746,
},
["Experimentación con ampollas avanzada"] = {
370747,
},
["Recuperar pociones"] = {
370748,
},
["Diseccionando..."] = {
370752,
372484,
},
["Llevando saco"] = {
370753,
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
["Destrucción cristalina"] = {
370766,
},
["Surcacostas colmillarr"] = {
370770,
},
["Potenciación estática"] = {
370772,
},
["Potenciamiento de movimiento"] = {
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
["Recoger con cuidado"] = {
370778,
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
["Enfoque resplandeciente"] = {
370792,
},
["[DNT] Apply Override Shimmering Focus"] = {
370793,
},
["Escarchispa persistente"] = {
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
["Despojar cofre"] = {
370800,
370804,
370882,
370883,
},
["Fortalecer agarre"] = {
370801,
},
["[DNT] Hold Logs"] = {
370802,
},
["Reproducir El regalo de la reina"] = {
370805,
},
["Revelación estática"] = {
370816,
370817,
},
["Ascuas agostadoras"] = {
370819,
},
["Centello"] = {
370821,
},
["Conjunto: Ropajes de Forestal oscuro"] = {
370822,
},
["¡Pescado!"] = {
370823,
424061,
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
["Llamarada envolvente"] = {
370837,
},
["Invocar nutria"] = {
370838,
},
["Incremento de poder"] = {
370839,
376850,
},
["Émpata"] = {
370840,
376138,
},
["Dominio de tejehechizos"] = {
370845,
},
["Dissecting Conversation [DNT]"] = {
370846,
},
["Cosmetic Death Animation (DNT) (OJF)"] = {
370847,
},
["Cargamento de Shiri"] = {
370848,
},
["Cosmetic - Stun (2s)  No swirl above head"] = {
370849,
},
["Column Collision Ejector (DNT)"] = {
370850,
},
["Mats Test Open Object"] = {
370855,
},
["Mats Test Close Object"] = {
370856,
},
["Heartbeat Test For All Enemies Killed"] = {
370857,
},
["Otter Summon Cancel"] = {
370860,
},
["Saturación arcana"] = {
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
["Helada despierta"] = {
370880,
},
["Consumir llaves"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["Floración expansiva"] = {
370886,
},
["Fulgor de ascuas"] = {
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
["Pulmones rasgados"] = {
370895,
},
["[DNT] Gorloc Stolen Supplies - Pick One"] = {
370899,
},
["[DNT] Empty Cast"] = {
370900,
},
["¡Sobrevolar!"] = {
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
["Escape de elemental atado a las apuradas"] = {
370918,
},
["Tumba de escarcha"] = {
370927,
371591,
},
["[DNT] Abandon Quest - Destroy Item, Cancel Auras"] = {
370932,
},
["Arrojar pastel"] = {
370937,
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
["Portal a Trecho Azur"] = {
370975,
},
["[DNT] Gorloc Shells - On Back"] = {
370983,
},
["Velocidad de Carrera de dragones"] = {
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
["Comenzar pesca"] = {
371004,
},
["Fragmentos astillantes"] = {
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
["Presencia intimidante"] = {
371016,
},
["Trono obsidiana"] = {
371026,
376397,
},
["Infusión de flor esmeralda"] = {
371027,
},
["Kill Credit + Convo Start [DNT]"] = {
371030,
},
["Terror de los cielos"] = {
371032,
372245,
},
["Causar estragos"] = {
371034,
},
["[DNT]Sand Pile Spell Effect"] = {
371035,
},
["Tirar de la vid"] = {
371037,
},
["Agresión aguda"] = {
371038,
},
["Pull Vine Complete"] = {
371040,
},
["Sound"] = {
371041,
378212,
},
["Antídoto de toxinas"] = {
371045,
400751,
407187,
},
["Elíxir mágico del peón con cinetosis"] = {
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
["Podredumbre interior"] = {
371070,
},
["[DNT] Summon Harleen's Taxi Pt. 2"] = {
371071,
},
["Complete Rustpine Stage 2 Quests"] = {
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
["El planeador automático Trinosagaz"] = {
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
["[DNT] Harleen Taxi, Eject"] = {
371099,
},
["Disfraz de gritovuelo av-ALADO v2"] = {
371103,
},
["Colocar huevo en estofado"] = {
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
["Invocar enredaderas"] = {
371129,
},
["Rastreo de bandera"] = {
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
["Desaparición de Kirin Tor"] = {
371142,
},
["Whirling Updraft [DNT]"] = {
371143,
442491,
},
["Lanza colmillarr"] = {
371144,
},
["Begin Rustpine Stage 2 Quests"] = {
371145,
},
["Vine Aura"] = {
371153,
},
["[DNT] Summon Harleen's Taxi Down Pt. 2 - Summon Taxi"] = {
371156,
},
["Tic-tac"] = {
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
["Fervor de Céfiro"] = {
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
["Llama del comandante"] = {
371185,
},
["Whirling Updraft Visual [DNT]"] = {
371195,
},
["Test Set - Dracthyr Quest B"] = {
371196,
},
["Desaparecer pilar terráneo"] = {
371198,
},
["Brisa creciente"] = {
371213,
373700,
391311,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["Derretir draconio"] = {
371224,
},
["Derretir serevita"] = {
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
["Ocho patas de furia"] = {
371230,
372497,
372501,
374406,
},
["Presencia depredadora"] = {
371238,
381901,
412583,
},
["Temor depredador"] = {
371240,
381900,
412582,
},
["Portapapeles"] = {
371242,
453737,
467400,
},
["Tyler's Placeholder Aura (DNT)"] = {
371246,
},
["Preservación gélida"] = {
371251,
},
["[DNT] Harpy - Side 10 - Abandon Spell"] = {
371252,
},
["Preservación devastada"] = {
371253,
},
["[DNT] Glider Down - Aura"] = {
371256,
},
["Aliento renovador"] = {
371257,
381923,
},
["Catalizador de ensueño"] = {
371258,
},
["Corrupting Rage (OLD DNT)"] = {
371259,
},
["Iced Phial of Corrupting Rage (OLD DNT)"] = {
371260,
},
["Matar jefe autómata"] = {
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
},
["Botella de agua de mar salada"] = {
371279,
371323,
},
["Artículos trenzamarina"] = {
371281,
},
["Soñoliento"] = {
371287,
443972,
1233303,
1276080,
1301803,
},
["Azure Archives Force Reaction (DNT)"] = {
371288,
380484,
},
["Despojando…"] = {
371292,
},
["Repaired Construct Name Override"] = {
371293,
},
["Pacified Construct Name Override"] = {
371294,
},
["Invocar a Toluijin"] = {
371295,
371296,
},
["Tanque recolector automático Trinosagaz"] = {
371300,
},
["Conjunto de agujas de draconio"] = {
371302,
},
["Atar cuerda"] = {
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
["Creator Racing Check"] = {
371310,
},
["[DNT] Scarab Missile 3"] = {
371311,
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
["Enigma Arena VO Cooldown Aura"] = {
371330,
},
["Cuchillo de peletero de draconio"] = {
371338,
},
["Training - Aura Spell"] = {
371342,
},
["Hoz de draconio"] = {
371343,
},
["Martillo de herrero de draconio"] = {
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
["Puntas para armadura"] = {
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
["Ojo en la tormenta"] = {
371355,
},
["Conjunto de herramientas de peletero de draconio"] = {
371360,
},
["Ilusión arcana: Gnoll"] = {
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
["Conjunto de agujas de khaz'gorita"] = {
371368,
},
["Cuchillo de peletero de khaz'gorita"] = {
371369,
},
["Conjunto de herramientas de peletero de khaz'gorita"] = {
371371,
},
["Martillo tocado de dragón negro"] = {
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
["Martillo reparador de serevita"] = {
371395,
371768,
},
["Can Hook (DNT)"] = {
371397,
},
["[DNT]Lord Basilton Summon"] = {
371400,
},
["Yunqui, el Yunque"] = {
371402,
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
["Martillo de herrero de khaz'gorita"] = {
371412,
},
["[DNT] Matriarch Summoned - Aura"] = {
371414,
},
["Ataque de tos"] = {
371415,
},
["Prevent Jump"] = {
371418,
},
["Llama de la brindavida"] = {
371426,
371441,
371445,
},
["Sombrero de calabaza"] = {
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
["¡Emburbujado!"] = {
371436,
374347,
},
["¡Prisionero del viento!"] = {
371440,
371460,
},
["Delicadeza de libélula"] = {
371442,
},
["Ping Hornswog"] = {
371443,
},
["Barrera protofórmica"] = {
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
["Regeneración acuática"] = {
371462,
},
["Tuskarr Whaler (DND)"] = {
371464,
},
["[DNT] Abandon Quest - Side 10 - Destroy Item, Cancel Auras"] = {
371468,
},
["Disfraz de arpía av-ALADO de la profesora Trinosagaz"] = {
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
["¡Abrumado!"] = {
371505,
},
["Summon Vine Locked Chest"] = {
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
["Remove Vine Aura Stack"] = {
371516,
},
["Lanzar una pelota"] = {
371517,
},
["Hoja de defensor abrasado"] = {
371522,
371523,
371530,
371531,
371532,
371533,
},
["Descifrando códigos antiguos"] = {
371525,
371574,
},
["Mechas"] = {
371534,
},
["Preparar caldero menor para pociones de máximo poder"] = {
371535,
371606,
371611,
},
["[DNT] Safety Trigger"] = {
371536,
},
["[DNT] Safety Aura"] = {
371538,
},
["Lanzamiento de podredumbre"] = {
371539,
},
["Bebida sospechosamente peluda"] = {
371541,
371546,
371547,
},
["Salto de pez"] = {
371542,
371544,
},
["¡Lindo y adorable!"] = {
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
["Saeta de polvo"] = {
371551,
},
["Ventana de construcción: Caldero para pociones de máximo poder"] = {
371554,
371607,
371612,
},
["¡Estrella atrapada!"] = {
371557,
372165,
},
["Rescate de Alas Sanadoras"] = {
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
["Rematar la pelota"] = {
371586,
},
["Aura - Remate con pelota"] = {
371589,
},
["Contactar espíritu"] = {
371592,
},
["[DNT] Summon Brena's Totem"] = {
371593,
371990,
},
["Albores"] = {
371594,
},
["Ambiente de tormentas"] = {
371596,
},
["Freedom Charge [DNT]"] = {
371598,
},
["Abrir cofre de enredadera"] = {
371600,
},
["Enigma Arena Reaction Trigger"] = {
371601,
},
["Enigma Arena Reaction Trigger - Low Health"] = {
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
["Invocar a Violencia violeta"] = {
371621,
},
["luke test (DNT)"] = {
371623,
},
["Marca conductora"] = {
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
["Invocar patosapo misterioso"] = {
371636,
},
["D.A.R."] = {
371637,
470055,
},
["Obligar a lanzar invocación"] = {
371639,
},
["Herramienta primigenia potenciada"] = {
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
["Arma afilada de dracotista"] = {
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
["Invocar al Señor Almizbuey"] = {
371675,
},
["Arma pesada primigenia"] = {
371676,
371677,
371678,
},
["Filopiedra primigenia"] = {
371682,
},
["Wear Belloc's Hat [DNT]"] = {
371683,
},
["Dar banana"] = {
371685,
371686,
371687,
},
["Caos arcano"] = {
371688,
384249,
398939,
398940,
398977,
406854,
406858,
406859,
406860,
406862,
406864,
406865,
},
["Cetro ley"] = {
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
["Infusión predestinada: Barrera protofórmica"] = {
371703,
},
["Infusión de sobrevuelo"] = {
371704,
371705,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Sacralizado"] = {
371708,
371780,
},
["[DNT] Convo 1"] = {
371719,
},
["Explosión de Barrera protofórmica"] = {
371720,
},
["Hold Bucket"] = {
371721,
},
["Cajón de suministros"] = {
371722,
},
["Preparar caldero de los poká"] = {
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
["Ligereza"] = {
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
["Recoger corcesca"] = {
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
["Venas imbuidas de energía vil"] = {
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
["Nevasca primigenia"] = {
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
["Caos ígneo"] = {
371788,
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
["Begin Azure Span Ch 2 Stage 2 Quests"] = {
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
["Ciclo de la vida"] = {
371832,
371871,
371877,
371879,
381745,
388973,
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
["Calmante"] = {
371844,
383198,
383199,
417555,
},
["Lanzas temblorosas"] = {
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
["Opportunistic Stalker Name Override"] = {
371873,
},
["Scheming Shaman Name Override"] = {
371874,
},
["Venganza furibunda"] = {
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
["Infusión de escarcha"] = {
371887,
372565,
372568,
373727,
386046,
409196,
409198,
410674,
463408,
1308625,
},
["Summon Reclaimer"] = {
371895,
},
["Explosión de llamas vinculadas"] = {
371896,
},
["Ecos arcanos"] = {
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
["Después del fuego salvaje"] = {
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
["Invocar a Aullín"] = {
371925,
},
["Conspirar"] = {
371926,
371928,
371931,
},
["Dracovulpis perdido en el tiempo"] = {
371930,
},
["Impulsor de Piroexplosión"] = {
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
["Impulsor de Congelación profunda"] = {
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
["Impulsor de Bloquear y cargar"] = {
371953,
},
["[DNT] Side - Gorloc Village - Final Quest Effects"] = {
371954,
},
["Misil pétreo"] = {
371956,
372802,
373458,
},
["Detonador vivo"] = {
371961,
403561,
403562,
403564,
407053,
},
["Charco de plaga"] = {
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
["Oleadas de baba"] = {
371967,
371970,
371973,
372028,
372039,
},
["Demora de lanzamiento de objetivo"] = {
371969,
},
["Oleada elemental"] = {
371971,
371977,
371981,
397528,
},
["Expulsión de escarcha"] = {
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
["[DNT] Bomb Exclusion Aura"] = {
371994,
},
["Restriction Aura"] = {
371998,
},
["Ciclo sañoso"] = {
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
["Olores tranquilizadores"] = {
372003,
372025,
},
["Sueño manifiesto"] = {
372006,
427327,
},
["Nature Dissolve Out"] = {
372007,
},
["[DNT] AIcast Placing"] = {
372017,
},
["Summon Vine Locked Chest Invisible Bunny"] = {
372021,
},
["Artefacto para la Expedición Dragontina"] = {
372022,
},
["Artefactos para la Expedición Dragontina"] = {
372023,
},
["Aroma agradable"] = {
372026,
},
["Quemazón cortante"] = {
372027,
},
["Tromba de acero"] = {
372047,
372794,
1309705,
},
["Rugido opresivo"] = {
372048,
406971,
},
["Cooking sparkle smoke effect between hands [DNT]"] = {
372049,
},
["Arena Enigmática"] = {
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
["Summon Rock  Locked Chest"] = {
372054,
},
["Rock Aura"] = {
372062,
},
["Throw Rock Vehicle"] = {
372063,
},
["Lingering Image A"] = {
372066,
},
["Abrir cofre de roca"] = {
372070,
},
["Remove Rock  Aura Stack"] = {
372071,
},
["Despawn Rock Locked Chest Bunny"] = {
372072,
},
["Lingering Image B"] = {
372073,
},
["Lingering Image C"] = {
372075,
},
["Lingering Image D"] = {
372076,
},
["Tarea de expedición aceptada"] = {
372078,
372095,
},
["D.A.R.D.O."] = {
372084,
},
["Arremetida llameante"] = {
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
["Protodraco renovado: Escamas rojas"] = {
372091,
},
["Lanzaestrellas"] = {
372092,
},
["Limpiar charco"] = {
372096,
},
["Crear objeto: Tarea"] = {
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
["Invocar entidad arcana"] = {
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
["Error"] = {
372105,
384454,
384456,
388981,
398070,
399229,
410706,
432915,
432916,
432917,
434310,
442295,
448914,
453005,
458961,
458975,
1291688,
1321882,
1321892,
1323780,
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
["Enable Rock Targets"] = {
372117,
},
["Disable Rock Targets"] = {
372118,
},
["Sobre saborizante alquímico"] = {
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
["Complete Azure Span Ch 2 Stage 2 Quests"] = {
372146,
},
["Lanza destructora"] = {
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
["Begin Azure Span Ch 2 Stage 3 Quests"] = {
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
["Arcane Stepping Stone"] = {
372179,
},
["Arcane Detonation (DNT)"] = {
372181,
},
["Absorción arcana"] = {
372188,
},
["Ojos arcanos"] = {
372192,
},
["Desaparición de Reflejo exacto"] = {
372193,
},
["Oathstone (DNT)"] = {
372194,
},
["Ping - Sentry"] = {
372196,
},
["Golpe de trompa"] = {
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
["Derrame de lava"] = {
372212,
372213,
394964,
394965,
},
["Caught a Star 2"] = {
372214,
},
["Placa fundida"] = {
372219,
372220,
},
["Placa obsidiana"] = {
372221,
},
["Arcilla reparadora"] = {
372223,
},
["Hacha de hueso de dragón"] = {
372224,
372225,
},
["[DNT] Ch 4 - End Phase Aura"] = {
372227,
},
["Invocar a Brasathal"] = {
372231,
372232,
373473,
373478,
397637,
397659,
398669,
},
["Ciclo de energía"] = {
372233,
372234,
},
["Rocas inertes"] = {
372236,
},
["Recolectando pescados"] = {
372237,
},
["Llamado de arañuelos"] = {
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
["Aliviar heridas"] = {
372247,
},
["Summon Fishing Net [DNT]"] = {
372249,
},
["Lanzar red de pesca"] = {
372250,
393734,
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
["Sombrero de culinario novato"] = {
372259,
},
["Perforar tuétano"] = {
372262,
372266,
},
["Gorro culinario de Morsel"] = {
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
["Embate estelar 2"] = {
372282,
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
["Batería de conflagración"] = {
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
["Observar la Ciudadela"] = {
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
["Glaciar aplastante"] = {
372310,
},
["¡Anota!"] = {
372312,
376311,
396323,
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
["Egg Go Boom"] = {
372333,
},
["Bajo asedio"] = {
372337,
},
["Pause if Enemies Near [DNT]"] = {
372338,
},
["[DND] Summon Mini-Boss Air 01"] = {
372340,
},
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
["Dragon Taxi to Summit"] = {
372356,
382961,
},
["Devoción al maná"] = {
372358,
372362,
},
["Ascuas crecientes"] = {
372360,
},
["Roca aporreadora"] = {
372361,
},
["Cosmetic Aura: Periodic Decay Missiles Create Puddles [DNT]"] = {
372367,
372401,
372402,
},
["Vendavales de canto"] = {
372370,
},
["[DNT] Enable Basic Ranged Attack"] = {
372379,
},
["[DNT] Enable Signature Attack"] = {
372380,
},
["[DNT] Enable Tank Hit"] = {
372382,
},
["[DNT] Enable Secondary Attack"] = {
372386,
},
["Dragon Taxi to Ground"] = {
372388,
},
["[DNT] Soak Training"] = {
372396,
},
["Estandarte del torneo"] = {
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
["Impulsor de Sentencia"] = {
372417,
},
["Poder predestinado: Barrera protofórmica"] = {
372418,
},
["Poder predestinado: Emisor de reconfiguración"] = {
372419,
},
["Esencia agotada"] = {
372422,
372427,
372428,
},
["Infusión predestinada: Esencia Replicante"] = {
372423,
},
["Poder predestinado: Esencia Replicante"] = {
372424,
},
["Replicación"] = {
372425,
372426,
372429,
410026,
411659,
},
["En compañía de Zera"] = {
372444,
372446,
},
["Testing Scene"] = {
372447,
},
["Púa de carámbano"] = {
372448,
},
["Colmillo retorcido"] = {
372449,
},
["[DNT] Summon Bronze Temple Crystal"] = {
372451,
},
["Aluvión de nieve"] = {
372452,
},
["[DNT] AC Testing - tuning test mctest face"] = {
372453,
},
["[DNT] Dragon Crystal Reverse Missile - East"] = {
372455,
},
["Magmaimbuida"] = {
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
["Rayo desestabilizador temporal"] = {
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
["Tirar mugre"] = {
372486,
},
["[DNT] RP Kill Credit"] = {
372493,
456907,
},
["Escarcha infundida"] = {
372496,
},
["Channel: Look Through Spyglass (Nightborne Male) [DNT]"] = {
372498,
},
["Llevando cristal de bronce"] = {
372500,
},
["Dragon Crystal Dropoff Missile - Siaszerathel"] = {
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
["Tomo sagrado"] = {
372515,
},
["Llamar a Zera"] = {
372518,
},
["Retirar Zera"] = {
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
["Lanza de rubí"] = {
372533,
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["Vértice helado"] = {
372539,
372540,
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["Descarga cerrada agostadora"] = {
372542,
372543,
372548,
373084,
373089,
},
["Dragon Crystal Dropoff Missile - Andantenormu"] = {
372547,
},
["Aullido sanguinario"] = {
372553,
},
["Trampa Venenosa"] = {
372558,
372562,
},
["Trampa venenosa"] = {
372560,
432152,
432153,
448536,
448543,
},
["Lanza paralizante"] = {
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
["Casco de cohete imbuido de energía elemental"] = {
372573,
372576,
382371,
},
["Adivinando conocimiento"] = {
372578,
},
["Escudo de tormenta de Rynea"] = {
372579,
},
["Estudios ancestrales"] = {
372580,
373662,
},
["Ataque de lanza colmillarr"] = {
372582,
},
["Ritual olvidado"] = {
372584,
},
["Pezespina azur"] = {
372585,
},
["Equipo de supervivencia del Futuro Primalista"] = {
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
["Runa de fuego"] = {
372602,
375419,
},
["Despertar inoportuno"] = {
372603,
},
["Descanso de dragón"] = {
372606,
395116,
},
["Impulso de avance"] = {
372608,
376743,
386449,
1227914,
},
["Ascenso al cielo"] = {
372610,
376744,
386451,
1227916,
},
["Invocar estasis"] = {
372613,
},
["Es horaaaaAAAAaa del trampolíííÍÍÍnn"] = {
372614,
},
["Ember Reach"] = {
372615,
},
["Llamarada empírea"] = {
372616,
372617,
},
["Carne vulnerable"] = {
372618,
},
["Incubar cría"] = {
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
["Otorgar +1 p. de energía de portal"] = {
372645,
},
["Potenciar portal antiguo"] = {
372646,
},
["Poder predestinado: Chispa de la creación"] = {
372647,
},
["Frío invasivo"] = {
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
["Lanzadescargas djaradin"] = {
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
["Dínamo antiguo"] = {
372716,
},
["Fragmentos terráneos"] = {
372718,
415489,
},
["Dragonscale Basecamp Waygate Recharging [DND]"] = {
372721,
},
["Node 5 Waygate Recharging"] = {
372722,
},
["Node 6 Waygate Recharging"] = {
372723,
},
["Unlearn Reset Cooldown [DND]"] = {
372724,
},
["Channel: Carry Crate (Reliquary 01) [DNT]"] = {
372729,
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
["Strafing Run Target"] = {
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
["Favor divino: Condena"] = {
372761,
},
["Usar cristal azur agotado"] = {
372762,
},
["Gnoll Ambush Conversation"] = {
372767,
},
["Energía de dracoequitador"] = {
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
["Baraja de la Luna Negra: Ysera"] = {
372780,
372786,
},
["Favor divino: Santuario"] = {
372783,
},
["Palabra divina: Santuario"] = {
372784,
372787,
},
["Rastreador de mascota de objeto equipado"] = {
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
["Favor divino: Serenidad"] = {
372791,
},
["Knockback Big [DNT]"] = {
372792,
},
["A despejar los cielos"] = {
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
["Fragmento frígido"] = {
372808,
},
["Drop Ipko [DNT]"] = {
372813,
},
["Ipko soltada"] = {
372816,
},
["Ponzoña lanzaveneno"] = {
372823,
},
["Barrera de lodo"] = {
372828,
},
["Mezcla refrescante"] = {
372829,
},
["Ipko Not Returned [DNT]"] = {
372833,
},
["Mezcla vigorizante"] = {
372834,
},
["Creador del Pozo de Luz"] = {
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
["Activación de Pozo de Luz"] = {
372845,
},
["Rastreador de tótem de objeto equipado"] = {
372848,
},
["Asustadizo"] = {
372849,
403878,
403880,
403881,
411983,
469903,
1235802,
},
["Tormenta gélida"] = {
372851,
372961,
383925,
383984,
384001,
384002,
384097,
385518,
385621,
395186,
397076,
397077,
401848,
1307308,
1311543,
1312761,
},
["Leave Camp Antonidas Scene"] = {
372852,
},
["Porrazos abrasadores"] = {
372858,
372859,
},
["Burbuja sofocante"] = {
372862,
454524,
},
["Ritual de enardecimiento ígneo"] = {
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
["Afinidad rubí"] = {
372904,
376889,
},
["Emerald Gardens Waygate Recharging [DND]"] = {
372905,
},
["Recarga de Puerta de las Afueras de Frondacuero"] = {
372906,
},
["Torghast Template [DNT]"] = {
372907,
},
["Lanzando rocas"] = {
372908,
},
["Afinidad rubí x2"] = {
372909,
},
["Afinidad rubí x3"] = {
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
["Afinidad de bronce x2"] = {
372921,
},
["Afinidad de bronce x3"] = {
372922,
},
["Sustento abundante"] = {
372923,
},
["Legado de la sabiduría"] = {
372929,
404408,
},
["(Cosmetic) Blacksmithing"] = {
372930,
372931,
},
["Legado del conocimiento"] = {
372932,
},
["Legado del poder"] = {
372933,
},
["Node 7 Waygate Recharging"] = {
372934,
},
["Escama de adamantita usada"] = {
372935,
},
["Hollín sagaz"] = {
372936,
372937,
},
["Égida marcada con garfas"] = {
372938,
},
["Cascarón de huevo pulsante"] = {
372939,
},
["Rugido embotellado"] = {
372940,
373020,
},
["Salvajismo desbocado"] = {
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
["Carbones abrasadores"] = {
372950,
},
["Rayo de burbuja de tiempo"] = {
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
["Rayo sagrado"] = {
372969,
1234583,
1234897,
1235193,
},
["Fire Cannon (DNT)"] = {
372977,
372982,
},
["Potenciar fuego"] = {
372979,
},
["[DNT] Procession Kill Credit"] = {
372981,
},
["Torrente de esencia"] = {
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
["Pushing"] = {
372998,
373002,
},
["Chieftain Takes Ipko [DNT]"] = {
373000,
},
["Abandon Ipko [DNT]"] = {
373001,
},
["Deleite oscuro"] = {
373003,
},
["Retoño espectral"] = {
373005,
373008,
},
["End RTC: Proto-Dragon Arrival [DNT]"] = {
373006,
},
["Start RTC: Proto-Dragon Arrival [DNT]"] = {
373007,
},
["Leave Big Tree Hills Scene"] = {
373009,
},
["Elemental Attack [DNT]"] = {
373012,
407716,
},
["[DNT] Release the Hounds Kill Credit Collars"] = {
373013,
},
["Leave Fishing Outpost Scene"] = {
373014,
},
["Salva flamígera"] = {
373017,
},
["Invocar azotadores"] = {
373024,
373936,
383062,
},
["Soñando"] = {
373030,
421216,
427287,
429721,
1262428,
},
["Potenciando defensores azures"] = {
373031,
},
["Salpicón de lodo"] = {
373034,
},
["Protección de los débiles"] = {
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
["Bastión sacro"] = {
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
["Gula profana"] = {
373041,
},
["Cancel Ipko Dropped [DNT]"] = {
373045,
},
["[DNT] Time Beam Ping"] = {
373047,
},
["Indemnidad"] = {
373049,
},
["Solacium"] = {
373050,
},
["Lección de humildad"] = {
373052,
},
["Ensoñación abisal"] = {
373054,
},
["Perversidad"] = {
373058,
374358,
},
["D.A.R.D.O.S."] = {
373061,
},
["[DNT] Timelings Spawn"] = {
373062,
},
["Invocar baba"] = {
373063,
383069,
384834,
437994,
438000,
},
["Patear cuerda hacia abajo"] = {
373064,
},
["Corrupción crepuscular"] = {
373065,
},
["Lanzando cuerda"] = {
373068,
},
["Desaparecer soga"] = {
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
["Ataque listo"] = {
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
["Dragonflight Prologue Uldaman Quest Launch"] = {
373083,
},
["Lealtades cambiantes"] = {
373086,
},
["Extinción abrasadora"] = {
373087,
373614,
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
["Evento D.A.R.D.O.S."] = {
373120,
},
["Recompensa: Versatilidad"] = {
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
["Ebon Scales Plea"] = {
373135,
373138,
},
["Aliento de la brindavida"] = {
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
["Potenciación crepuscular"] = {
373179,
},
["Disciplina severa"] = {
373180,
373183,
},
["Conversación de Arenovren liberado"] = {
373182,
},
["[DNT] Lathos sacrifice"] = {
373186,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["Crepúsculo oscuro"] = {
373188,
},
["Senda del sir"] = {
373190,
},
["Senda del alma atormentada"] = {
373191,
},
["Senda de los Primeros"] = {
373192,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["[DNT] Activate Cage One"] = {
373205,
},
["Regla 1"] = {
373207,
},
["[DNT] Change Gnoll Name"] = {
373209,
},
["Glotonería mental"] = {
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
["Regla 2"] = {
373214,
},
["[DNT] Tell Gnoll to go Aggro"] = {
373215,
},
["[DNT] Crystals Empower Player Staff"] = {
373216,
},
["Enseñanzas sanguíneas"] = {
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
["Invocar sabueso cinéreo 1"] = {
373222,
373224,
},
["Evasión de diezmo"] = {
373223,
},
["[DNT] Gnoll says Probably"] = {
373225,
},
["Locura trituradora"] = {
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
["Regla 3"] = {
373238,
},
["Amarre de hielo"] = {
373239,
397252,
397253,
397254,
397255,
397256,
397257,
397258,
397259,
397260,
397261,
397262,
},
["Regla 4"] = {
373240,
},
["Regla 5"] = {
373241,
},
["Regla 6"] = {
373242,
},
["Regla 7"] = {
373243,
},
["Responder una pregunta"] = {
373244,
},
["Beam on Eternus Bubble"] = {
373252,
373254,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["Cristal para drenar tiempo"] = {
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
["Fortuna predestinada"] = {
373266,
374656,
374657,
},
["Vínculo vital"] = {
373267,
373268,
373270,
},
["Ídolo de Yogg-Saron"] = {
373273,
373276,
},
["Senda del Príncipe Chatarra"] = {
373274,
},
["Pincho del Vacío"] = {
373279,
383896,
396895,
420495,
1246215,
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
["Dispel Growth"] = {
373307,
373398,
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
["Bloqueo de fijación"] = {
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
["Hombre sigiloso 54 descompuesto"] = {
373351,
},
["Talk>React2 [DNT]"] = {
373352,
},
["Threaten>React1 [DNT]"] = {
373353,
},
["Dispel Growth Vers2"] = {
373354,
},
["Tirando de la raíz"] = {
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
["Disipar crecimiento"] = {
373363,
374009,
406262,
},
["Garras vampíricas"] = {
373364,
},
["Channel: Perch [DNT]"] = {
373366,
},
["Destruir D.A.R.D.O.S."] = {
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
["Muerte de caída (aturde, imposible de rastrear, inmune)"] = {
373374,
},
["La senda primigenia"] = {
373378,
},
["Mentira de los Aspectos"] = {
373379,
},
["Bendición de las encarnaciones"] = {
373382,
},
["Farol de Karkut"] = {
373385,
},
["Abrasamiento de las sombras"] = {
373386,
373387,
},
["Poder escarchado"] = {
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
["Absorción temporal"] = {
373401,
},
["Ráfaga de telaraña"] = {
373403,
373405,
373407,
373408,
390800,
390802,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
373404,
},
["Invocar Zancudo de catarata"] = {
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
["Summon Fallstrider, Reset"] = {
373421,
384937,
},
["Dragonriding: AdvFlyRoll (+AdvFlyRollEnd) [DNT]"] = {
373422,
},
["Tutaqan confirm ritual start [DNT]"] = {
373423,
},
["Lanza inmovilizadora"] = {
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
["Guiar"] = {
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
["Arrojar correo"] = {
373444,
1285576,
},
["Amparo elemental"] = {
373448,
381650,
},
["Kill Credit: Ipko ritual [DNT]"] = {
373449,
},
["Bendición de renovación"] = {
373455,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash"] = {
373459,
},
["Invocar refuerzos primigenios"] = {
373460,
},
["Aparición de asesino hendido"] = {
373461,
},
["Esencia de agua concentrada"] = {
373463,
},
["Summon Edress"] = {
373472,
},
["Invocar a Archivista Edress"] = {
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
["¡Entrega de correo!"] = {
373488,
},
["¡Pira a mí!"] = {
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
["Llamar a le mayordome Selistra"] = {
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
["Portal a Mecalópolis"] = {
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
["Semilla de fuego eterno"] = {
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
["Vientos afilados"] = {
373526,
376802,
384095,
384099,
385484,
385644,
386872,
389266,
},
["Protector de la bóveda animado"] = {
373530,
373533,
373536,
},
["Defensor animado"] = {
373531,
},
["Spawn Hunting Tracking Area Trigger"] = {
373534,
},
["Pez atrapado"] = {
373537,
},
["Bronze Beam on Portal"] = {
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
["Pluma glacial"] = {
373556,
373559,
384972,
384976,
},
["Fusión de fragmentos de llama"] = {
373564,
},
["Drenar mota temporal"] = {
373569,
},
["Hipnosis"] = {
373570,
373618,
},
["Auxilio de Sendrax"] = {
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
},
["Mail Aura Cancel"] = {
373587,
},
["Obtener sello de cuartel"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["Paso de ráfaga"] = {
373592,
373600,
373604,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["Infección marchitante"] = {
373595,
396303,
396304,
396305,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash BIG"] = {
373598,
},
["Invocar dragón costero"] = {
373599,
},
["Trabajo terminado"] = {
373601,
1249809,
1249810,
},
["Formación fragmentoceniza"] = {
373603,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Spray"] = {
373605,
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
["Nutruk territorial"] = {
373615,
373616,
},
["¡Embestida!"] = {
373617,
},
["Cenicita animada"] = {
373619,
},
["[DNT] Ping Dryad"] = {
373620,
},
["Cuidado extremo"] = {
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
["Puñalada con puntilla"] = {
373632,
373789,
373792,
},
["Misericordia"] = {
373633,
},
["Lanzamagma djaradin"] = {
373635,
},
["Salto de ataque"] = {
373638,
},
["[DNT] Area Damage"] = {
373639,
},
["[DNT] Allied Murloc - Parachute Down"] = {
373640,
},
["Nutruk pacífico"] = {
373641,
373642,
},
["Conducto de lava primigenio"] = {
373643,
376703,
},
["Nutruk obediente"] = {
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
["Despawn All Footprints"] = {
373657,
},
["Objetivo de cacería de cara"] = {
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
["Teletransporte a Campamento Antonidas"] = {
373676,
},
["Sobrecarga de escarcha"] = {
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
["¡A volar!"] = {
373690,
436017,
436018,
436020,
436080,
440715,
440745,
440746,
1271682,
},
["[DNT]9.2.5 Season 4 - Boss Tracking Aura"] = {
373701,
},
["Murloc You - 2"] = {
373706,
373708,
},
["Tú múrloc"] = {
373707,
373709,
},
["Calling the Hunting Party - Quest Launch [DNT]"] = {
373711,
},
["Equipado para la cacería"] = {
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
["Cancel Murloc You Guardian"] = {
373723,
},
["Marcamaldita de dragón exánime"] = {
373726,
373728,
373730,
},
["[DNT] Sefin - Murloc Cosmetic"] = {
373731,
},
["Golpe dragón"] = {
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
["Void Test"] = {
373764,
400885,
},
["Burbuja de tiempo"] = {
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
["Prisión de roca"] = {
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
["Dragon Taxi to Battleground"] = {
373788,
},
["¡Puntilla utilizable!"] = {
373790,
},
["Common Handle [DND]"] = {
373791,
},
["Don't Shoot Me [DNT]"] = {
373794,
},
["Invocación de búsqueda de rastro"] = {
373795,
},
["Play Scene: Alliance Meeting"] = {
373796,
},
["Play Scene: Horde Meeting"] = {
373797,
},
["Rastreador 2"] = {
373806,
},
["Invocar cebo"] = {
373811,
},
["Lure Summon Area Trigger"] = {
373816,
},
["Obra perturbada"] = {
373819,
385102,
},
["[DNT] Murloc You (H) - Idle Summon"] = {
373821,
},
["Red celestial"] = {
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
["Llamado de Ysera"] = {
373834,
},
["Gorloc Shore Field Experiment Scene"] = {
373837,
},
["Create Fire Pylon Area Trigger [DNT]"] = {
373838,
},
["Summon Familiar Point 1"] = {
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
["Tyr's Drop Judgment"] = {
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
},
["Lanzamiento de cosas de múrloc"] = {
373877,
373878,
373879,
373880,
373881,
373882,
373883,
373884,
},
["Juicio de Tyr"] = {
373885,
374223,
456115,
456118,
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
["Podredumbre marchitante"] = {
373896,
},
["Raíces de descomposición"] = {
373897,
373899,
},
["[DNT] Ping Scaleguard"] = {
373901,
},
["Camino congelado"] = {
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
["Golpe descomponedor"] = {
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
["Azotes despiadados"] = {
373923,
},
["Escalofrío propagador"] = {
373930,
},
["Escarcha intensa"] = {
373931,
373934,
},
["Derrumbe terráneo"] = {
373935,
},
["Bendición de Tyr"] = {
373937,
374085,
382573,
382578,
394716,
},
["Ambush 1 Kill Credit"] = {
373938,
},
["Estallido de podredumbre"] = {
373939,
373940,
373941,
454583,
},
["Tótem de podredumbre"] = {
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
["Fuerza de descomposición"] = {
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
["Puñalada de misericordia"] = {
373978,
},
["Amuleto de gracia del ancestro"] = {
373979,
},
["Bounty Payment"] = {
373981,
373982,
373983,
373984,
},
["Puntilla de mano izquierda"] = {
373986,
},
["Dragon Template Transform"] = {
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
["Crumble"] = {
374013,
},
["Gossamer Burst"] = {
374017,
},
["Carnicería abrasadora"] = {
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
["Libélula escurridiza domada"] = {
374032,
},
["Energía terránea"] = {
374033,
397198,
397199,
},
["Libélula escurridiza azur"] = {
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
["Libélula escurridiza glauca"] = {
374048,
},
["[DNT] Scout 2 Kill Credit + Conversation"] = {
374051,
},
["Punto de cacería de cara"] = {
374054,
},
["[DNT] Summon Drake"] = {
374060,
439703,
1256012,
},
["Spawn Collect Boss"] = {
374069,
},
["Arenero concedido"] = {
374071,
},
["[DNT] Add Aura Stacks - Time Power (10)"] = {
374077,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["Ráfaga voladora"] = {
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
["Salamantra antigua"] = {
374090,
},
["Hanging [DNT]"] = {
374094,
},
["Salamantra escamacoralina"] = {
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
["Tyr's Drop Vigilance"] = {
374130,
},
["Tyr's Drop Burden"] = {
374131,
},
["Extracción de tormenta"] = {
374132,
},
["Intent to Break"] = {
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
["Vigía alerta"] = {
374139,
},
["Large Fire Area - Cosmetic"] = {
374141,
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
["Caparazonte"] = {
374155,
},
["Caracolental pegajoso"] = {
374157,
},
["Llevando huevo imbuido"] = {
374160,
},
["Brote de línea ley"] = {
374161,
},
["Caracol de mundo peleón"] = {
374162,
},
["Channel: Drink Bottle (Reliquary) [DNT]"] = {
374168,
},
["Channel: Hold Lantern (Reliquary) (Undead Female Only) [DNT]"] = {
374171,
},
["Mamut de tiro concedido"] = {
374172,
},
["Drop Infused Egg [DNT]"] = {
374177,
},
["Arcane Crystal Channel [DNT]"] = {
374189,
378878,
},
["Sartén en la cabeza"] = {
374190,
},
["Fishing (Tuskarr Pole + Highmountain Bobber) [DNT]"] = {
374191,
},
["Puñalada de jabalina"] = {
374193,
},
["Mamut musgoso"] = {
374194,
},
["Huevo imbuido caído"] = {
374195,
},
["Portador llanero"] = {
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
["Llama de armurglr"] = {
374222,
374231,
387762,
387886,
},
["[DNT] Build boat  Kill Credit"] = {
374226,
},
["[DND] Create Area Trigger - Freezing Rain"] = {
374230,
},
["Fuegopiedra"] = {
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
["Trueni, trampera truenoespín"] = {
374247,
},
["Cosmetic - Invisibility - Naleidea Clone 1 Ready1H Breakable (Out of Combat)"] = {
374252,
374665,
},
["Cancelar invisibilidad Naleidea 1"] = {
374253,
},
["Enviar evento de juego"] = {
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
["Zancacuernos inquieto"] = {
374263,
},
["Ímpetu profano"] = {
374265,
},
["Fiebre del oro"] = {
374270,
1225876,
},
["[DNT] Gelikyr Overlook Arcane Beam"] = {
374274,
},
["Magmamut enfurecido"] = {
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
["Cancelar invisibilidad Naleidea 2"] = {
374280,
},
["Cancelar invisibilidad Naleidea 3"] = {
374281,
},
["[DNT] Ping Ward Bunny"] = {
374282,
},
["[DNT] Create Ward (Quest)"] = {
374285,
},
["Fabricar: Putrefacción purificada"] = {
374287,
},
["Putrefacción purificada"] = {
374288,
374291,
374293,
},
["El llamado"] = {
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
["Visión de juraescamas"] = {
374318,
},
["Channel: Hold Blacksmith Hammer [DNT]"] = {
374319,
},
["Grava destrozadora"] = {
374321,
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
["Energizar Colmimagma"] = {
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
["Intimidación salvaje"] = {
374346,
},
["Llamarada renovadora"] = {
374348,
374349,
},
["Flaming Missile [DNT]"] = {
374351,
},
["Bank Scene Credit [DNT]"] = {
374353,
},
["Golpes acalorados"] = {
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
["Brotes de línea ley"] = {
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
["Día del juicio final"] = {
374386,
374391,
374400,
375054,
},
["Toxina de croa tragón"] = {
374389,
374405,
},
["Croacito tóxico"] = {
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
["Disminución de temperatura"] = {
374399,
398845,
},
["De repente, ¡ovejas!"] = {
374402,
384017,
384018,
},
["Salto arcano"] = {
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
["Mostrar aura de impacto de roca"] = {
374411,
},
["Froststone Vault OnAccept"] = {
374413,
390962,
391016,
},
["[DNT] Ping Hourglass"] = {
374416,
},
["¡Pedrusco!"] = {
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
["Prisionero del viento"] = {
374425,
},
["Agitación violenta"] = {
374430,
374431,
374432,
},
["Convergence Energize"] = {
374433,
},
["10.0 Jewelcrafting - Recipe Template (DNT)"] = {
374436,
},
["Rubí de la reina artesano"] = {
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
["Alexstracita artesana"] = {
374442,
},
["Alexstracita de sensei"] = {
374443,
},
["Alexstracita radiante"] = {
374444,
},
["Alexstracita letal"] = {
374445,
},
["Maliquita radiante"] = {
374446,
},
["Maliquita energizada"] = {
374447,
},
["Maliquita zen"] = {
374448,
},
["Maliquita tormentosa"] = {
374449,
},
["Ysesmeralda artesana"] = {
374450,
},
["Ysesmeralda cortante"] = {
374453,
},
["Ysesmeralda energizada"] = {
374454,
},
["Ysesmeralda veloz"] = {
374455,
},
["Neltharita de sensei"] = {
374456,
},
["Neltharita cortante"] = {
374457,
},
["Neltharita zen"] = {
374458,
},
["Neltharita fracturada"] = {
374459,
},
["Nozdorita dentada"] = {
374460,
},
["Nozdorita fuerte"] = {
374461,
},
["Nozdorita enjundiosa"] = {
374462,
},
["Nozdorita resistente"] = {
374463,
},
["Diamante ilimitado con inscripciones"] = {
374465,
},
["Diamante ilimitado feroz"] = {
374467,
},
["Diamante ilimitado habilidoso"] = {
374468,
},
["Prueba el orbe de piedra primigenia"] = {
374469,
},
["Diamante ilimitado resplandeciente"] = {
374470,
},
["Terreno en erupción"] = {
374471,
374854,
},
["Engarce de medallón con niveles"] = {
374472,
376381,
},
["Broche resplandeciente"] = {
374475,
},
["Vial dracónico"] = {
374477,
},
["Lente sin marco"] = {
374478,
},
["Piedra reluciente"] = {
374480,
},
["Cadena inmovilizadora"] = {
374482,
374487,
441399,
},
["Arena secante"] = {
374483,
},
["Polvillo secante"] = {
374484,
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
["Amuleto enjoyado de Combatiente carmesí"] = {
374495,
},
["Sello enjoyado de Combatiente carmesí"] = {
374496,
},
["Sello de perspicacia titánica"] = {
374497,
},
["Anillo de reloj de arena"] = {
374498,
376300,
376308,
},
["Lazo elemental"] = {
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
["Frágil"] = {
374504,
374557,
},
["Tallado rojo revitalizante"] = {
374506,
376020,
},
["Estatua de heraldo de Tyr"] = {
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
["Ofrenda de joyas"] = {
374522,
},
["Savia punzante"] = {
374523,
},
["Prueba del orbe de piedra primigenia"] = {
374524,
},
["Prisma convergente"] = {
374525,
376088,
},
["[DNT] Channel the Earth Key Cancel"] = {
374527,
},
["Bifocales para leer letras grandes"] = {
374530,
},
["Lupa para zurdos"] = {
374531,
},
["Lupa de ónice hendido"] = {
374532,
},
["Enfoque cromático"] = {
374537,
},
["Trifocales para letra chica"] = {
374538,
},
["Magnificador de márgenes magnífico"] = {
374540,
},
["Lupas de alexstracita"] = {
374542,
},
["Explosión de descomposición"] = {
374544,
},
["Visión de la Soñadora"] = {
374547,
},
["Gloria del guardián"] = {
374548,
},
["Premio del celador de la tierra"] = {
374549,
},
["Paciencia del vigía del tiempo"] = {
374550,
},
["Corazón de dragón enjoyado"] = {
374551,
},
["Permanent Feign Death (No Anim, Stun, Untrackable)"] = {
374552,
},
["Fire Add Energize"] = {
374559,
},
["[DNT] Cancel All Channeled Spells"] = {
374560,
},
["Reignición"] = {
374573,
},
["Maestría de runas"] = {
374574,
374585,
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
["Arrastre fuerte"] = {
374599,
1263586,
},
["Castaña"] = {
374600,
},
["Bombardeo de Wrathion"] = {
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
["Calmada."] = {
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
["Rompetormentas"] = {
374621,
374622,
378859,
378860,
389870,
389873,
},
["Ataduras de escarcha"] = {
374623,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["Prospección de las Islas Dragón"] = {
374627,
},
["Niebla gélida"] = {
374628,
},
["Crear calco"] = {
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
["Salva de microespinas"] = {
374650,
},
["Acelerón"] = {
374659,
},
["Curiosidad del Vuelo Rojo"] = {
374660,
},
["Curiosidad del Vuelo Bronce"] = {
374661,
},
["Curiosidad del Vuelo Verde"] = {
374662,
},
["Curiosidad del Vuelo Azul"] = {
374663,
},
["Summon Familiar Point 1 Q4"] = {
374664,
},
["Curiosidad del Vuelo Negro"] = {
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
["¡Sean libres!"] = {
374670,
374671,
},
["Near the Lake [DNT]"] = {
374672,
},
["Energización de fuego"] = {
374673,
403670,
406716,
},
["Zorig ve la lanza"] = {
374676,
},
["Cancel Bee Release Aura [DNT]"] = {
374677,
},
["Selección final"] = {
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
},
["Froststone Vault Advance"] = {
374688,
},
["Froststone Vault OnAbandon"] = {
374690,
},
["Shady Sanctuary to Ancient Bough Taxi Down"] = {
374692,
},
["Ancient Bough to Shady Sanctuary Taxi Up"] = {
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
["Riding Aronus"] = {
374701,
},
["Cancel Riding Aronus"] = {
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
["Saltaárboles perdido en el tiempo"] = {
374710,
},
["[DNT] Clear Fiery Focus"] = {
374712,
},
["Golpe en el corazón mejorado"] = {
374717,
},
["Subducción fundida"] = {
374718,
374724,
},
["Pisotón consumidor"] = {
374720,
374727,
374729,
374731,
},
["Fortificación sanguínea"] = {
374721,
},
["On Abandon Cleanup [DNT]"] = {
374725,
},
["Prevenir Ráfaga de velocidad"] = {
374726,
},
["RTC: Blowing the Dragon Horn"] = {
374728,
},
["Bendición de la Devoratormentas"] = {
374730,
},
["Red de aniquilación"] = {
374732,
},
["Pistacho"] = {
374734,
},
["Huesos reforzados"] = {
374737,
},
["Arrojar red ancha"] = {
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
["Espíritu de marea"] = {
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
["Levantar vuelo"] = {
374763,
383363,
384752,
404191,
1227919,
},
["Beaver Setup [DNT]"] = {
374764,
},
["Desembuchar"] = {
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
},
["Barrera primigenia"] = {
374779,
},
["Storm Add Energize"] = {
374780,
},
["Ice Add Energize"] = {
374781,
},
["Earth Add Energize"] = {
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
["Golpe imbuido"] = {
374789,
},
["[DNT] Ordered Conversation Script"] = {
374791,
1255279,
1287022,
},
["First Anchor Conversation"] = {
374793,
1255280,
1255281,
1255282,
},
["Second Anchor Conversation"] = {
374794,
},
["Third Anchor Conversation"] = {
374795,
},
["Permitir objetivos adicionales de cacería"] = {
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
["Attack Me!"] = {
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
["Llamado del céfiro"] = {
374823,
374852,
374853,
},
["Bombardeo ventoso"] = {
374824,
374829,
374831,
},
["Vaeros Carrying Whelp [DNT]"] = {
374830,
},
["Desperfecto de Geoescáner"] = {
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
["Brasa ardiente"] = {
374855,
377469,
377473,
377477,
377519,
377531,
456312,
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
["Summon Gerithus Vehicle"] = {
374869,
385318,
},
["Force Beaver Dam Controller Cast"] = {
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
["Dominación de las llamas"] = {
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
["Pequeñosito"] = {
374887,
},
["Bigotuk"] = {
374889,
},
["Summon Merithra Vehicle"] = {
374891,
},
["Posesión más preciada"] = {
374893,
},
["Luvvy"] = {
374895,
},
["Intermission 01"] = {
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
["Microrráfaga"] = {
374900,
374911,
388782,
},
["[DNT]Reactivate Titan Lightball"] = {
374903,
},
["Dominación de la escarcha"] = {
374916,
396072,
396074,
396108,
396109,
},
["Dominación de la tierra"] = {
374917,
396067,
396068,
396085,
396098,
},
["Dominación de la tormenta"] = {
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
["Tirar del arpón"] = {
374924,
1263604,
},
["Establecer mapa de piedra angular: Muelles de Hierro"] = {
374925,
},
["Establecer mapa de piedra angular: Depósito Riel siniestro"] = {
374926,
},
["Longitud de cuerda de arpón"] = {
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
["Exclusión de encarnación llameante"] = {
374932,
},
["Encarnación congelada"] = {
374933,
374934,
374935,
},
["Exclusión de encarnación congelada"] = {
374936,
},
["Encarnación tectónica"] = {
374937,
374938,
374939,
},
["Exclusión de encarnación tectónica"] = {
374940,
},
["Encarnación atronadora"] = {
374941,
374942,
374943,
},
["Exclusión de encarnación atronadora"] = {
374944,
},
["Bendiciones primigenias"] = {
374945,
395009,
},
["Intermission Adds Cleared"] = {
374946,
374947,
},
["Mover al centro"] = {
374948,
423676,
1227640,
1227963,
},
["Intermission 02"] = {
374949,
},
["[DNT] Summon Scaleguard"] = {
374950,
397745,
},
["El pez resiste"] = {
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
["El pez escapa"] = {
374967,
386349,
},
["Espiral del tiempo"] = {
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
["Tormenta de forja"] = {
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
["Aliento de muerte"] = {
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
["Bloqueo temporal bronce"] = {
374990,
375012,
377404,
},
["Recorrido recién terminado"] = {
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
["Retroceso bronce"] = {
374994,
375585,
},
["Impaled Furbolg Visual (DNT)"] = {
374997,
},
["Señor Trombón"] = {
374998,
},
["[DNT] Trigger Seshteng Clone"] = {
374999,
},
["Arcane Tome Trigger"] = {
375000,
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
["Camino de relámpagos"] = {
375016,
375018,
375020,
375022,
379050,
},
["Puño de terremoto"] = {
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
["Ataque de Kurog"] = {
375032,
},
["Escoltar carreta"] = {
375034,
},
["Llama fantasma"] = {
375035,
},
["Tomo en apuros"] = {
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
["Carmín"] = {
375043,
},
["Bunbo"] = {
375045,
},
["Lanudo"] = {
375047,
},
["Lanzamiento de cuerno"] = {
375058,
},
["End Event [DNT]"] = {
375062,
392062,
},
["Gafas de sol con “bisutería”"] = {
375063,
},
["Globo de magma"] = {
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
["Progreso de la cacería de centauros - Pequeño"] = {
375077,
},
["Llave de barrera de bóveda"] = {
375078,
},
["Furia arremolinada"] = {
375079,
375080,
},
["[DNT]Water Elemental Area Trigger Visuals"] = {
375081,
},
["Arañuelo"] = {
375083,
452226,
},
["Alanhelo fénix"] = {
375084,
},
["Cenialas"] = {
375085,
},
["Furia dracónica"] = {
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
["Arrancar tendón"] = {
375094,
},
["Ballesta tallada en hueso"] = {
375102,
},
["Botas de cuero del pionero"] = {
375103,
},
["Guardamuñecas de cuero del pionero"] = {
375104,
},
["Túnica de cuero del pionero"] = {
375105,
},
["Botas de escamas de trotallamas"] = {
375106,
},
["Brazales de escamas de trotallamas"] = {
375107,
},
["Jubón de escamas de trotallamas"] = {
375108,
},
["Pechera unida a la vida"] = {
375109,
},
["Botas unidas a la vida"] = {
375110,
},
["Guantes unidos a la vida"] = {
375111,
},
["Gorro unido a la vida"] = {
375112,
},
["Calzas unidas a la vida"] = {
375113,
},
["Hombreras unidas a la vida"] = {
375114,
},
["Cinturón unido a la vida"] = {
375115,
},
["Ataduras unidas a la vida"] = {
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
["Máscara resistente de Combatiente carmesí"] = {
375126,
},
["Pechera resistente de Combatiente carmesí"] = {
375127,
},
["Calzas resistentes de Combatiente carmesí"] = {
375128,
},
["Hombreras resistentes de Combatiente carmesí"] = {
375129,
},
["Guantes resistentes de Combatiente carmesí"] = {
375130,
},
["Botas resistentes de Combatiente carmesí"] = {
375131,
},
["Cubremuñecas resistentes de Combatiente carmesí"] = {
375132,
},
["Cinturón resistente de Combatiente carmesí"] = {
375133,
},
["Capucha adamantina de Combatiente carmesí"] = {
375134,
},
["Malla de anillas adamantina de Combatiente carmesí"] = {
375135,
},
["Leotardos adamantinos de Combatiente carmesí"] = {
375136,
},
["Cubrehombros adamantinos de Combatiente carmesí"] = {
375137,
},
["Guanteletes adamantinos de Combatiente carmesí"] = {
375138,
},
["Botines adamantinos de Combatiente carmesí"] = {
375139,
},
["Puños adamantinos de Combatiente carmesí"] = {
375140,
},
["Faja adamantina de Combatiente carmesí"] = {
375141,
},
["Botas de expulsión babosa"] = {
375142,
},
["Borceguíes de espinas tóxicas"] = {
375143,
},
["Abrigo de piel acogedor aliado"] = {
375144,
},
["Cubremuñecas de espíritu viejo"] = {
375145,
},
["Guantes para guerras de bolas de nieve"] = {
375146,
},
["Hilo de cachivaches espirituales"] = {
375147,
},
["Caperuza furibunda de espíritu"] = {
375148,
},
["Borceguíes furibundos de indemnidad"] = {
375149,
},
["Apisonadoras empapadas en veneno"] = {
375150,
},
["Botines de granizo ácido"] = {
375151,
},
["Lazo del espíritu de viento"] = {
375152,
},
["Rociadoras a dos aguas ancestrales"] = {
375153,
},
["Mandiletes de riendas para escamosos"] = {
375154,
},
["Botas furibundas de indulto"] = {
375155,
},
["Yelmo de anillas furibundo protector"] = {
375156,
},
["Musleras aliadas de Sansok Khan"] = {
375157,
},
["Colmillos decorativos"] = {
375159,
377708,
},
["Parche de armadura tóxico"] = {
375160,
},
["Refuerzo para armadura escarchado"] = {
375161,
},
["Refuerzo para armadura feroz"] = {
375162,
},
["Refuerzo para armadura blindado"] = {
375164,
},
["Tambores forrados de cuero"] = {
375168,
409557,
},
["Tienda gnoll"] = {
375171,
},
["Puf colmillarr"] = {
375172,
376751,
},
["Cuero costrapétrea"] = {
375173,
},
["Cuero cienaverde"] = {
375174,
},
["Pellejo furibundo"] = {
375176,
},
["Escamas brillotérreas"] = {
375178,
},
["Escamas mordisquielo"] = {
375179,
},
["Escamas furibundas"] = {
375180,
},
["Cesta floral"] = {
375181,
},
["Mochila resistente"] = {
375182,
},
["Gorro de desollador"] = {
375183,
1237569,
},
["Cobertor de joyero"] = {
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
["Mochila rebosante de flores"] = {
375189,
},
["Mochila reforzada"] = {
375190,
},
["Gorro de experto desollador"] = {
375191,
},
["Cobertor resplandeciente"] = {
375192,
},
["Guantes a prueba de descargas"] = {
375193,
},
["Guardapolvo maestro"] = {
375194,
},
["Delantal a prueba de quemaduras"] = {
375195,
},
["Sombrero de experto alquimista"] = {
375196,
},
["Capucha flamígera"] = {
375197,
377075,
377079,
381424,
},
["Tomo putrealbo"] = {
375199,
},
["Garfazo"] = {
375201,
454613,
},
["[DNT] Fish Storytime Choice"] = {
375203,
},
["Magma líquido caliente"] = {
375204,
},
["[DNT]Transform Water Elementals"] = {
375206,
},
["Elemental Stomp - Jump Land"] = {
375207,
382806,
},
["Protección contra globos de magma"] = {
375210,
},
["Chillido insoportable"] = {
375216,
},
["[DNT]Water Walk Draenor Water Elementals"] = {
375217,
},
["Ataque nokhud"] = {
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
["Elementos en letargo"] = {
375233,
},
["Salamantra perdida en el tiempo"] = {
375235,
},
["Grilletes arcanos"] = {
375237,
392337,
},
["[DNT] Close Rift"] = {
375239,
435396,
},
["Salamantra rosada"] = {
375242,
},
["Vendemático Mk. VI"] = {
375246,
},
["Rocío de lava"] = {
375247,
375251,
388296,
458636,
458638,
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
["Puliendo a los guardias del santuario rubí"] = {
375269,
},
["Send Event - Bait"] = {
375271,
},
["Polished! [DNT]"] = {
375277,
425224,
},
["Fuego de cañón abrasador"] = {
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
["Ataque imbuido"] = {
375296,
375363,
},
["Mochila alada garranegra"] = {
375298,
},
["Cadena de la bóveda del Guardián de la Tierra"] = {
375300,
375301,
375304,
375305,
376895,
393152,
},
["Aliento huracanado"] = {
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
["Cuac-E"] = {
375321,
382332,
},
["[DNT] Burst!"] = {
375325,
},
["Bóveda del Guardián de la Tierra"] = {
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
["Lazo elemental - Llama potenciada"] = {
375335,
},
["Patito perdido en el tiempo"] = {
375336,
},
["Rastros"] = {
375338,
},
["En recuperación…"] = {
375339,
},
["[DNT] Ping Rymek"] = {
375340,
},
["Lazo elemental - Aire potenciado"] = {
375342,
},
["Lazo elemental - Escarcha potenciada"] = {
375343,
},
["Pato viridescente"] = {
375344,
},
["Lazo elemental - Tierra potenciada"] = {
375345,
},
["Aliento oceánico"] = {
375351,
375353,
376670,
456135,
456136,
},
["[DNT] Kill the Wind"] = {
375354,
},
["Pato perdido en el tiempo"] = {
375355,
},
["Piedra de hogar de caminante del tiempo"] = {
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
["Muevetierra"] = {
375366,
},
["[DNT] Instant Transform"] = {
375367,
},
["Cosmetic - Invisibility - Naleidea Clone 4 Ready1H Breakable (Out of Combat)"] = {
375368,
},
["Anillo de ánimo deslumbrante"] = {
375369,
},
["Move On [DNT]"] = {
375371,
},
["Runa de truenos"] = {
375373,
},
["Activar runas"] = {
375375,
},
["Ayudapezuña"] = {
375378,
},
["Humo de carbón"] = {
375380,
},
["Kit de medicina"] = {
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
["Arrancar hierbas"] = {
375390,
375531,
375532,
415165,
415201,
452941,
462611,
1277321,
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
["Corazón de fuego eterno"] = {
375393,
},
["Maravillosa inactividad"] = {
375394,
},
["Chispa de fuego eterno"] = {
375395,
375396,
},
["Salpicadura de lava"] = {
375397,
392217,
392225,
},
["Rearmado precipitado"] = {
375398,
},
["Temerario"] = {
375399,
458580,
458592,
},
["[DNT] - Invisible Suicide - Part 1"] = {
375400,
},
["Aventurero"] = {
375402,
},
["Desenfreno de furia"] = {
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
["Preparar defensa"] = {
375407,
},
["[DNT] Summon Ysera"] = {
375410,
},
["Anidador plumanegra"] = {
375413,
},
["Torbellino de agua"] = {
375414,
453407,
465843,
},
["10.0 Thaldraszus - Main - Ch05 - Race - Speed bump LARGER - KRB"] = {
375415,
},
["Runa de escarcha"] = {
375421,
},
["[DNT] Spawn Lasher"] = {
375425,
},
["Aliento de vida"] = {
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
["Invocar a Sagaz Silbapuñal"] = {
375440,
375442,
},
["Barrido machacador"] = {
375443,
},
["Martillo cargado de magma"] = {
375444,
},
["Plumabrillante"] = {
375448,
},
["Invocar a Rarezz Chismotuerca"] = {
375454,
375456,
},
["Rabieta gélida"] = {
375457,
375458,
},
["Magma viscosa"] = {
375460,
},
["zOld - [PH] White Woodpecker (REUSE)"] = {
375464,
},
["Ofrenda de Sansok"] = {
375466,
},
["Ofrenda de khanam matra"] = {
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
["Dienteleño nadalomo"] = {
375473,
},
["Centellamas cauterizantes"] = {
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
["Llamado de tormentilla"] = {
375504,
},
["[DND] Create Area Trigger - Fire in the skies"] = {
375505,
},
["Rugido de euforia"] = {
375507,
375508,
},
["Emmah"] = {
375511,
},
["Invocar a Dormi"] = {
375512,
376779,
},
["Invocar a Manivelo Llavenigma"] = {
375513,
},
["Invocar a Docloco Cosepúa"] = {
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
["Forja de montañas"] = {
375528,
},
["[DNT]Primalist Water Sphere FX"] = {
375530,
},
["Speed 1 [DNT]"] = {
375533,
},
["Fatos"] = {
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
["Melenilio"] = {
375553,
},
["Llama avivada"] = {
375554,
},
["Tótem de tormenta de viento"] = {
375555,
375559,
375571,
},
["Crecimiento frondoso"] = {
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
["¡Escurridizo!"] = {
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
1233091,
1233092,
1256360,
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
["Ráfaga de savia"] = {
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
["Ventisca pesada"] = {
375599,
375621,
376671,
},
["Palibro"] = {
375600,
414979,
},
["Astillador"] = {
375605,
383455,
394000,
408551,
},
["Magia azul bullente"] = {
375607,
},
["Invocar suelo de lava"] = {
375611,
445905,
},
["Enfoque congelado"] = {
375617,
},
["Intensidad arcana"] = {
375618,
},
["Carga ionizante"] = {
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
["Kobalino"] = {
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
["Tierra infundida"] = {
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
["Aplicar tarro con especias"] = {
375680,
375681,
375723,
},
["Explorers Wagon Loaded with Dragon Crate [DNT]"] = {
375682,
},
["Gran tormenta"] = {
375683,
388650,
},
["Magia abrasadora"] = {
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
["Salvajismo tormentoso"] = {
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
["Vientos agostadores"] = {
375703,
463495,
463501,
463505,
463644,
463977,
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
["Azote intenso"] = {
375719,
387083,
1231049,
},
["Battlefield - While Running In [DNT]"] = {
375720,
},
["Ráfaga esencial azur"] = {
375721,
},
["Torbellino enfurecido"] = {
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
["Vapor de caldero"] = {
375753,
391427,
},
["Trampa de mamut"] = {
375754,
375803,
},
["Trecho de la eternidad"] = {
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
["Aplicar caldero de especias"] = {
375769,
375771,
375774,
},
["Cebo de macarela panzaescamosa"] = {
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
["Cebo de cabeza dracónica temporal"] = {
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
["Tónico shikaar"] = {
375794,
},
["Talismán pluma de águila"] = {
375795,
},
["Animosidad"] = {
375797,
},
["Conversation: Right [DNT]"] = {
375800,
},
["Llama implacable"] = {
375801,
375802,
426261,
426265,
440625,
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
["Vínculo de la vigilante del linaje"] = {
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
["Amenaza dragonante"] = {
375815,
},
["[DNT] Summon Tuskarr Warrior"] = {
375816,
},
["Cargando herido"] = {
375817,
},
["[DNT] Channel: Water Orb"] = {
375818,
},
["Conversation: Wrathion Leaves [DNT]"] = {
375822,
},
["Vigilante del linaje"] = {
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
["Presencia achicharrante"] = {
375828,
396197,
396201,
},
["Ira de la guardiana de la nidada"] = {
375829,
},
["Emergencia violenta"] = {
375830,
375847,
375848,
375850,
375851,
},
["Gran bastón de la vigilante del linaje"] = {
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
["Fuego abrasador"] = {
375838,
375840,
375841,
1285508,
1285509,
},
["Lapis cristalino"] = {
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
["Frasco de insectos de Keshki"] = {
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
["Enfoque del gran bastón"] = {
375863,
381447,
1226487,
},
["Antídoto de toxina"] = {
375865,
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
["Garrapétreas letales"] = {
375870,
378783,
378784,
380180,
},
["Furia de la vigilante del linaje"] = {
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
["Perspicacia de las sombras"] = {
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
["Save Scenario GUID"] = {
375906,
},
["Mapa del tesoro: Las Costas del Despertar"] = {
375918,
},
["Mapa del tesoro: Thaldraszus"] = {
375920,
387040,
},
["Montura de pequeña Ko"] = {
375921,
},
["Destrozamiento"] = {
375922,
375928,
375931,
385000,
385006,
},
["Removing Egg [DNT]"] = {
375925,
},
["Mapa del tesoro: El Trecho Azur"] = {
375926,
},
["Hidden Shrink"] = {
375930,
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
["Embestida brutal"] = {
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
["Vignette Sabertooth"] = {
375966,
},
["Escalofriante"] = {
375967,
375969,
375970,
},
["Vignette Hornstrider"] = {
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
["Baluarte menor"] = {
375995,
375996,
1239002,
},
["Aterrorizar menor"] = {
375997,
375998,
},
["Frenesí menor"] = {
375999,
376000,
},
["[DNT] Kill Credit (Eager)"] = {
376001,
},
["Reanimar compañero"] = {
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
["Invocar khanam matra"] = {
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
["Invocar a Alborote Temblochispa"] = {
376025,
376028,
},
["Invocar a Cranky Llavenigma"] = {
376026,
},
["Cielonáutica"] = {
376027,
406095,
415581,
445964,
459188,
1227904,
},
["Avatar de la tormenta"] = {
376030,
376033,
437134,
},
["Informe de Belika"] = {
376040,
},
["Invocando la tempestad"] = {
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
["Alas conjuradas"] = {
376064,
},
["Raven Transform [DNT]"] = {
376065,
},
["Embate de la tempestad"] = {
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
["Regeneración de zancacuernos"] = {
376132,
},
["Life Pools Landing Timeline Scene End [DNT]"] = {
376135,
},
["Summon Laser Stalker (DNT)"] = {
376136,
},
["Nube de podredumbre asfixiante"] = {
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
["Arrojar brebaje experimental"] = {
376169,
},
["Mareas refrescantes"] = {
376171,
},
["Visibilidad del haz del prisma"] = {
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
["Reparador de fuerza vital"] = {
376179,
},
["Convergent Prism - Beam Visual (Blue) (DNT)"] = {
376180,
},
["Invocar Aliento de viento"] = {
376181,
},
["Ojos del águila"] = {
376185,
1236700,
1236701,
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
["Esparcimiento de descomposición"] = {
376190,
},
["Transformación de descomposición"] = {
376191,
376201,
},
["Revertir flujo temporal"] = {
376197,
376205,
376208,
376209,
376211,
455346,
},
["El poder del agua"] = {
376206,
376226,
},
["Postergar daño"] = {
376207,
1239574,
},
["Encadenar alma de draco"] = {
376215,
},
["Informe de Merithra"] = {
376216,
},
["Shadowy Ghost Visual State, Blue and Shackles"] = {
376217,
},
["Salva de descargas de vapor"] = {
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
["Putrefacto"] = {
376227,
},
["Gujas de guerra de Azzinoth"] = {
376228,
381618,
},
["Percibir energía de alma"] = {
376229,
},
["Rocío de descomposición"] = {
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
["Esfera resonadora"] = {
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
["ReverseCast: Challenge BlackTalon"] = {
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
["Arremetida subterránea"] = {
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
["Puntaje"] = {
376285,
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
["Invocar al señor Basilton"] = {
376302,
},
["Conversation Aura: Talk/Point/Question/Exclaim [DNT]"] = {
376303,
459737,
},
["Channel: Water, swirl on target  [DNT]"] = {
376305,
},
["Pelota en mano"] = {
376312,
377111,
396319,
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
["Libro de hechizos de montura"] = {
376316,
376320,
},
["Meta de fuego"] = {
376317,
},
["Libro de hechizos de control"] = {
376318,
},
["Lanzamiento de misión en puesto de venta - Tutorial y mensual"] = {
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
["Aprender habilidades de cacería shikaar"] = {
376344,
},
["Haz de aire cosmético"] = {
376348,
},
["RTC: Oathstone Activation"] = {
376352,
},
["Channel: Chain of Ice, Self [DNT]"] = {
376353,
},
["Cosmetic Lightning Beam"] = {
376358,
385744,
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
["[DNT] Quest Shader"] = {
376371,
},
["Somnolencia"] = {
376372,
},
["Summon Brackenhide Romp Questgivers (DNT)"] = {
376373,
376477,
376479,
376480,
},
["Marcador de muerte de Arlin"] = {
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
["Desorientada"] = {
376392,
},
["Corredora veloz"] = {
376393,
},
["[DNT] Ward Remove Proc Aura"] = {
376394,
},
["[DNT] Q2AB Completed Conversation"] = {
376395,
},
["Meta de viento"] = {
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
["Carne en disolución"] = {
376431,
},
["Emulsifying Wave"] = {
376432,
},
["Cosmetic - Attack 1H [DNT]"] = {
376436,
},
["Cuerno de cazador poderoso"] = {
376438,
},
["Carga de tomo"] = {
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
["Limpieza - Raszageth vs. Ebisio"] = {
376459,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["Aparición de babas"] = {
376463,
},
["[DNT]Podlings Riding Vorquin"] = {
376466,
},
["Cazador herido"] = {
376468,
},
["Arroyo iracundo"] = {
376469,
},
["Llamas de las sombras"] = {
376473,
},
["Viaje salvaje con le mayordome"] = {
376478,
},
["[DNT] Kill Credit: Khansguard Akato"] = {
376481,
},
["[DNT] Play RTC: MOK - Meeting of Khans"] = {
376482,
},
["[DNT]Fire Elementals Throwing Things"] = {
376483,
},
["Ritual contaminado"] = {
376488,
},
["Glowy [DNT]"] = {
376489,
377508,
},
["Scare Ducks [DNT]"] = {
376490,
},
["Caperuza de oleada temporal"] = {
376492,
393825,
},
["Amito de los azules"] = {
376493,
387143,
387144,
},
["Atadura furibunda de gesticulación"] = {
376494,
387134,
},
["Cubrepiernas furibundo de posibilidad"] = {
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
["Guardamuñecas aliados de dilatación temporal"] = {
376497,
},
["Toga de entramado azur"] = {
376500,
},
["Zapatillas de entramado azur"] = {
376501,
},
["Manto de entramado azur"] = {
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
["Sobrehombros de tela salvaje vibrante"] = {
376516,
},
["Faja de tela salvaje vibrante"] = {
376517,
},
["Cubremuñecas de tela salvaje vibrante"] = {
376518,
},
["Capa de tela salvaje de Combatiente carmesí"] = {
376519,
},
["Túnica de tela salvaje de Combatiente carmesí"] = {
376520,
},
["Botines de tela salvaje de Combatiente carmesí"] = {
376521,
},
["Guantes de tela salvaje de Combatiente carmesí"] = {
376522,
},
["Caperuza de tela salvaje de Combatiente carmesí"] = {
376523,
},
["Leotardos de tela salvaje de Combatiente carmesí"] = {
376524,
},
["Hombreras de tela salvaje de Combatiente carmesí"] = {
376525,
},
["Fajín de tela salvaje de Combatiente carmesí"] = {
376526,
},
["Braciles de tela salvaje de Combatiente carmesí"] = {
376527,
},
["Bolsa de tela salvaje"] = {
376528,
},
["Mochila de expedición de entramado azur"] = {
376529,
},
["Venda de tela salvaje"] = {
376530,
},
["Estandarte de herbología de explorador"] = {
376531,
387218,
387229,
387249,
387251,
387255,
387257,
},
["Estandarte de geología de explorador"] = {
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
["Hilo de bordado resplandeciente"] = {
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
["Envolturas de agarre de bronce"] = {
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
["Vestimentas de sastrería de tela dracónica"] = {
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
["Madeja de tela salvaje"] = {
376555,
},
["Madeja de entramado azur"] = {
376556,
},
["Madeja de cronotela"] = {
376557,
},
["Madeja de tela salvaje vibrante"] = {
376558,
},
["Madeja de tela salvaje furibunda"] = {
376559,
},
["Bolsa de componentes de costura simple"] = {
376560,
},
["Bolsa de componentes de cronotela"] = {
376561,
},
["Deshilvanado de las Islas Dragón"] = {
376562,
},
["Jugar con cortadoras de tela de draconio"] = {
376563,
},
["Jugar con cortadoras de tela de khaz'gorita"] = {
376564,
},
["Patito de peluche Amoroso"] = {
376565,
},
["Sudario funerario melancólico"] = {
376566,
383503,
},
["Cojín de viajes en el tiempo"] = {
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
["Tienda de la Expedición Dragontina"] = {
376570,
},
["Dragonriding: AdvFlyFlap (One-Shot) [DNT]"] = {
376572,
},
["Dragonriding: AdvFlySlowFall [DNT]"] = {
376573,
},
["Mordiscón de Ebisio"] = {
376576,
},
["Diamante ilimitado abarcador"] = {
376582,
377219,
377470,
377471,
377472,
},
["Ego inflable"] = {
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
["Habilitar objetivos de cacería adicionales"] = {
376597,
},
["[DNT] Ch 4 - Q03 - Despawn Chunks"] = {
376598,
},
["Orgullo destrozado"] = {
376601,
},
["A la orden"] = {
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
["Guardabrazos de draconio de Combatiente carmesí"] = {
376617,
},
["Coraza de draconio de Combatiente carmesí"] = {
376618,
},
["Guanteletes de draconio de Combatiente carmesí"] = {
376619,
},
["Grebas de draconio de Combatiente carmesí"] = {
376620,
},
["Yelmo de draconio de Combatiente carmesí"] = {
376621,
},
["Espaldares de draconio de Combatiente carmesí"] = {
376622,
},
["Escarpes de draconio de Combatiente carmesí"] = {
376623,
},
["Guardarrenes de draconio de Combatiente carmesí"] = {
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
["Killed 3 Shamans Convo (DNT)"] = {
376631,
},
["Haz espiritual arcano"] = {
376632,
376633,
377568,
388587,
388592,
},
["Lanza de hierro"] = {
376634,
376644,
376660,
376686,
376812,
},
["Inmunidad a las tormentas"] = {
376639,
},
["Channel: Carry Rack Spear [DNT]"] = {
376641,
},
["Bendición de los Aspectos"] = {
376643,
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
["Pedestal ohuna"] = {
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
["Conocimiento de caminante del tiempo"] = {
376675,
376682,
383034,
385625,
},
["Estallido temporal"] = {
376679,
384652,
385476,
431695,
431698,
},
["Tempestad de Raszageth"] = {
376680,
},
["Estampida férrea"] = {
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
["Égida del tiempo"] = {
376691,
376693,
},
["Sendrax: Run Away [DNT]"] = {
376692,
},
["Any Book Collected [DNT]"] = {
376694,
},
["Cronoatascado"] = {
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
["Transferir poder"] = {
376723,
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
},
["Ataque de Fuerza de vendaval"] = {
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
["Holding Offering - Right Hand (DNT)"] = {
376775,
},
["Cielonáutica básica"] = {
376777,
441143,
1227912,
},
["Escudo de magma"] = {
376780,
379420,
},
["Autolevel up to 65 (DNT)"] = {
376782,
},
["Forma humanoide"] = {
376785,
376787,
379034,
382916,
1253994,
1253995,
1254008,
},
["[DNT] Sit Ground Channel"] = {
376790,
},
["Pila de tesoros"] = {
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
["Colmillo colorido de Ekrazathal"] = {
376801,
},
["Channel: Lava (ChannelCastDirected) [DNT]"] = {
376804,
},
["Cuerno de la gran cacería"] = {
376806,
376810,
},
["Drake Ping (DNT)"] = {
376813,
377872,
378320,
},
["Valentía líquida"] = {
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
["Golpeado por una ofrenda"] = {
376824,
},
["[DND] Summon Ice Block Test"] = {
376826,
},
["Golpe conductor"] = {
376827,
},
["[DNT] Stage Two Visuals"] = {
376828,
},
["Snow Blind Immune"] = {
376830,
},
["Manifestar esencia"] = {
376833,
},
["Burning [DNT]"] = {
376838,
1236495,
},
["Aplicar refuerzo para armadura blindado"] = {
376839,
376843,
376849,
},
["Sacudida aérea"] = {
376851,
391093,
},
["[DNT] Ch 4 - Q01 - Chromie Area Trigger"] = {
376853,
},
["[DNT] Tell Gnoll 2 to go Aggro"] = {
376854,
},
["Nozdormu llega"] = {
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
["Lanza estática"] = {
376864,
376865,
376866,
376871,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["Remover tierra"] = {
376868,
},
["Concentración del águila"] = {
376870,
},
["Ráfaga esencial rubí"] = {
376872,
},
["Otto"] = {
376873,
},
["Nutruk explorador marrón"] = {
376875,
},
["Jaula de alma elemental"] = {
376878,
},
["Nutruk de comerciante ebúrneo"] = {
376879,
},
["Nutruk explorador amarillo"] = {
376880,
},
["Salva de púas de las sombras"] = {
376881,
376891,
},
["Eliminando tesoro"] = {
376883,
},
["Ping - Earth Warden's Vault"] = {
376886,
398084,
},
["Levantamiento atronador"] = {
376892,
376894,
376896,
},
["Nutruk de vanguardia concedido"] = {
376898,
},
["Nube atronadora"] = {
376899,
},
["Acelerar tiempo"] = {
376908,
},
["Nutruk de guerra marrón"] = {
376910,
},
["Transportador nutruk sobrenutrial"] = {
376912,
},
["Nutruk de guerra amarillo"] = {
376913,
},
["Púa de las sombras"] = {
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
["Celeridad del caminante del tiempo"] = {
376926,
385482,
},
["Colocar ofrendas"] = {
376927,
},
["[DNT]Periodic Trigger for Basilton"] = {
376928,
},
["[DNT]Send Event for Basilton Squeaking"] = {
376929,
},
["Armonizado con el sueño"] = {
376930,
},
["Buscar objeto mágico"] = {
376936,
},
["Vim de caminante del tiempo"] = {
376939,
},
["Llevar antorcha"] = {
376940,
408464,
439821,
1263972,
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
["Activar mapa: Copas de la Cumbre"] = {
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
["Mareas crecientes"] = {
376954,
376959,
376991,
376994,
1312843,
},
["Crear mapa: Copas de la Cumbre"] = {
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
["Explosión de putrefacción"] = {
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
["Nozdormu habla"] = {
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
["Infusión de elevación"] = {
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
["Picoteo salvaje"] = {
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
["Proc Spell"] = {
377031,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["Empalamiento letal"] = {
377033,
377040,
},
["Ráfaga abrumadora"] = {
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
["See Gnoll More"] = {
377044,
377051,
},
["Channel: Storm Directed [DNT]"] = {
377045,
},
["Lanzar gema"] = {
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
["Lanzamiento gravitacional"] = {
377058,
377151,
},
["Primalist Attack (DNT)"] = {
377064,
},
["Intuición eidólica"] = {
377068,
},
["Unlock Content Scaling"] = {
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
["Draco de Gladiador carmesí"] = {
377071,
},
["Ejecución glacial"] = {
377073,
377074,
},
["Ira de sangre fría"] = {
377083,
},
["Estímulo de vitalidad"] = {
377086,
377088,
},
["Holding a Shoe [DNT]"] = {
377089,
},
["Presteza del zancahorizontes"] = {
377090,
377143,
393762,
393983,
},
["Túnel de viento interior"] = {
377091,
},
["Congelación estimulante"] = {
377092,
},
["Ciclón interior"] = {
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
["Ráfaga tonificante"] = {
377100,
377102,
},
["Tirón de pesca"] = {
377104,
},
["Cortahielo"] = {
377105,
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
["Pescado obtiene maná"] = {
377122,
},
["Viaje en dragón"] = {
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
["Rocío sobrecalentado"] = {
377140,
},
["Drenando cristal de bronce"] = {
377141,
},
["[DNT] Bronze Precast Visual"] = {
377144,
424716,
},
["Avance del zancahorizontes"] = {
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
["¡Descarga!"] = {
377150,
},
["Deliberación titánica"] = {
377152,
377726,
},
["Contraataque desgarrador"] = {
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
["Toddy sabe qué hacer en la consola central de estasis"] = {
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
["Fogón dracónico"] = {
377201,
377204,
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
},
["Maldición acechadora"] = {
377205,
377209,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Sprint pataneve"] = {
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
["Descanso restaurado"] = {
377229,
},
["Hornswog Wearing Sunglasses [DNT]"] = {
377231,
},
["Adrenalina aérea"] = {
377234,
383366,
1227961,
},
["Ayuda de criafría"] = {
377243,
377245,
377250,
},
["[DND] Air Beam"] = {
377247,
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
["Prototipo de diseño de gualdrapa regia"] = {
377280,
},
["Prototipo de diseño de gualdrapa de expedicionario"] = {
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
["Explosión de gravitones"] = {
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
["Notas de armero nokhud"] = {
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
["Tensión de cuerda de arpón"] = {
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
["Estallido de borrasca"] = {
377340,
377343,
377354,
},
["Divergencia mareal"] = {
377341,
377348,
377370,
},
["Ping Hyena (DNT)"] = {
377345,
},
["Estallido de draco"] = {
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
["Escalofrío incisivo"] = {
377351,
377359,
},
["Borrasca pulsante"] = {
377353,
},
["Cachorro garranívea"] = {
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
["Maestro de marionetas"] = {
377387,
},
["Chirrido enfurecido"] = {
377389,
1276632,
},
["Ofrenda en boca"] = {
377391,
},
["Tortuga entomófaga"] = {
377392,
},
["[DNT] Play RTC: Centaur Caravan 1"] = {
377393,
},
["Pérdida de tiempo"] = {
377395,
377405,
},
["Sit Talk>No [DNT]"] = {
377396,
},
["Conversation Aura: Sitting Talk/Yes/No [DNT]"] = {
377397,
},
["Cenizas animadas"] = {
377399,
},
["Cangrejo de diamante"] = {
377401,
},
["Barrera acuosa"] = {
377402,
},
["Cangrejo de zafiro"] = {
377407,
},
["Escena de carga de primalista"] = {
377408,
},
["Commune with Ohn'ahra [DNT]"] = {
377412,
404925,
},
["Humo espeso"] = {
377413,
},
["Explosión cinérea"] = {
377415,
424420,
},
["[DNT] Play RTC: Centaur Caravan 2"] = {
377416,
},
["Comeserpientes rayado"] = {
377417,
},
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["Descarga atronadora"] = {
377419,
395241,
},
["Llama azul abrasadora"] = {
377420,
},
["Gruñido aterrador"] = {
377421,
},
["Dolor agonizante"] = {
377422,
377427,
},
["Saltarín róseo"] = {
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
["Palabras de piedad"] = {
377438,
390933,
},
["Crescendo de aire"] = {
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
["Lanzar fruta del dragón"] = {
377443,
},
["Trigger Throw Dragonfruit [DNT]"] = {
377446,
},
["Decoración de llamas"] = {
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
["Globo gélido conjurado"] = {
377450,
377451,
381824,
396391,
},
["Ícono de susurro encarnado"] = {
377452,
},
["Favor de la Devoratormentas"] = {
377453,
382090,
382091,
382092,
},
["Rubí estruendoso"] = {
377454,
382095,
382096,
382097,
},
["Trampa mortal de sangrehielo"] = {
377455,
382131,
},
["El arte de las corrientes controladas"] = {
377456,
381966,
381967,
397621,
},
["Tótem total del maestro"] = {
377457,
},
["Postura elemental: Tierra"] = {
377458,
},
["Postura elemental: Fuego"] = {
377459,
},
["Postura elemental: Aire"] = {
377461,
},
["Promesa de la vigilante del linaje"] = {
377462,
382280,
394457,
},
["Antorcha ruinosa maníaca"] = {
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
["Arañar ojo"] = {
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
["Empuñadura de caparazón"] = {
377484,
},
["Desbloqueo de Vientos de las Islas"] = {
377485,
378099,
},
["Hoja temporal"] = {
377486,
},
["Ataduras gélidas"] = {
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
["Vínculo de escarcha"] = {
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
["Reset Hunting Party 001 Tracking Quest"] = {
377517,
},
["Lanzamiento de lanza shikaar"] = {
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
["Master Aura Controller"] = {
377536,
},
["Podredumbre mortal"] = {
377537,
377540,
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
["Erupción de tiempo"] = {
377561,
377565,
393044,
393045,
394137,
},
["Vehículo de galería de tiro"] = {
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
["Corona del vencedor"] = {
377581,
377797,
401572,
},
["Heridas reabastecedoras"] = {
377585,
},
["Frenesí macabro"] = {
377587,
377588,
377589,
},
["Morbosidad"] = {
377592,
},
["Fated Raid"] = {
377593,
},
["Zambullida en picada"] = {
377595,
377604,
377660,
391313,
391707,
391725,
},
["Ancient Hint Convo (DNT)"] = {
377601,
},
["Erupción de escarcha"] = {
377608,
},
["Desgarro de dragón"] = {
377609,
},
["Ala de huracán"] = {
377612,
377615,
377617,
381968,
1239364,
},
["Suministro de la Sociedad de artesanos"] = {
377621,
},
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["Rabia: Agresión desenfrenada"] = {
377623,
},
["Golpe absorbente"] = {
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
["Aro de la fortuna ridículamente lujoso"] = {
377638,
377639,
},
["Fractura ósea"] = {
377640,
377642,
},
["Disintegration Halo TEST"] = {
377643,
},
["A probar todo"] = {
377644,
388389,
404579,
427286,
},
["Gorgoteo fortalecedor"] = {
377646,
},
["Emanaciones caprichosas"] = {
377648,
},
["Energizar de la señora de la guerra Sargha"] = {
377650,
},
["Battle Roar>Dodge [DNT]"] = {
377653,
},
["Sparring Aura: AttackUnarmed/Battle Roar [DNT]"] = {
377654,
},
["Corazón desgarrado"] = {
377655,
377656,
},
["[DNT] Guidance Visuals"] = {
377657,
378844,
},
["Mandíbulas electrificadas"] = {
377658,
388815,
393898,
395906,
395907,
},
["Golpes infundidos por la tierra"] = {
377661,
377669,
},
["Titan Door Beam 1"] = {
377664,
},
["Portales del tiempo recursivos"] = {
377665,
},
["Holding Offering - Left Hand (DNT)"] = {
377666,
},
["[DNT] Gnoll Holding Meet/Channeling Emote"] = {
377667,
},
["Lazo eterno"] = {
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
["Leyendo tablillas"] = {
377687,
},
["Mina reptante reciclada"] = {
377689,
377690,
377701,
},
["Acelerador al máximo, sin frenos"] = {
377696,
},
["Ábrete sésamo"] = {
377698,
},
["Wind Cast - generic, hands, 8 sec cast [DNT]"] = {
377706,
},
["Desbloquear Aceleración giratoria"] = {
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
["Spawn Hidden Creature - Event 001"] = {
377733,
386803,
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
["¡Arriba, fangueznos!"] = {
377747,
378121,
},
["Centaur Hunt Hidden Creature Area Trigger 001"] = {
377748,
},
["Fangueznos enfangados"] = {
377750,
},
["Convergent Prism - Beam Visual (Yellow) (DNT)"] = {
377751,
},
["Construir trampa"] = {
377752,
},
["Partida de dracomandante Arenovren"] = {
377753,
},
["Convergent Prism - Beam Visual (Orange) (DNT)"] = {
377754,
},
["Convergent Prism - Beam Visual (Purple) (DNT)"] = {
377756,
},
["Congelación de trampa de burbuja de estasis"] = {
377764,
},
["Partida de dracomandante Veridia"] = {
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
["Visión desconcertante"] = {
377782,
},
["Alimentar con una arbustina silvestre"] = {
377783,
377869,
377899,
},
["Remove Aura [DNT]"] = {
377785,
377788,
},
["Disipar potenciador de jugador"] = {
377790,
},
["Potenciador de jugador"] = {
377794,
},
["Marcar embelesamiento"] = {
377795,
397271,
},
["Recuperación natural"] = {
377796,
},
["Rayo de congelación"] = {
377798,
},
["Recién alimentado"] = {
377800,
1282987,
},
["Knockdown + Event (DNT)"] = {
377803,
},
["Figurilla de Kalu'ak"] = {
377804,
377823,
378091,
378092,
},
["Cosmetic - Earth Elemental Channel"] = {
377808,
},
["Libera las sombras"] = {
377814,
},
["[DNT] AI Cast: 10Z1-WQ09"] = {
377815,
},
["Burbuja de estasis reanudada"] = {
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
["Naleidea Interactibility Ping"] = {
377834,
},
["Bendición del Mare Magnum"] = {
377836,
378997,
},
["Choque temporal"] = {
377840,
},
["Pulso de atracción de gusano"] = {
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
["Carnada"] = {
377850,
},
["Pato atrapado"] = {
377851,
},
["Tiempo inestable"] = {
377853,
389002,
},
["Desgarro de garganta"] = {
377854,
},
["Timeport [DNT]"] = {
377856,
},
["Escupitajo infeccioso"] = {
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
["Rebanador secuencial"] = {
377876,
},
["Cosmetic - Ancient of War plus Whelps [DNT]"] = {
377878,
},
["Can Place Net [DNT]"] = {
377882,
},
["Colocando red..."] = {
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
386862,
},
["Corazón embotellado"] = {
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
["Cono congelante"] = {
377917,
},
["Centaur Hunt Hidden Creature Area Trigger 002"] = {
377918,
},
["Alzar vuelo"] = {
377920,
396737,
441514,
},
["Aprendiz de dracoequitación"] = {
377921,
},
["Más allá del infinito"] = {
377922,
},
["Témpanos de lava"] = {
377923,
},
["Llevar cría de castor"] = {
377935,
},
["Estiramientos dinámicos"] = {
377938,
396756,
},
["Viajes restaurativos"] = {
377939,
396758,
},
["Pasión por los cielos"] = {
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
["Gafas de medialuna"] = {
377960,
},
["Cazador de emociones"] = {
377964,
456087,
},
["Hogar en las alturas"] = {
377967,
},
["Yendo a lo profundo..."] = {
377971,
},
["Aman'thul Chest Shield [DNT]"] = {
377972,
},
["Soltar cría de castor"] = {
377973,
},
["Anomalous Mote Glow [DNT]"] = {
377974,
},
["Backup Kill Credit"] = {
377977,
},
["Quitar cría de castor"] = {
377979,
},
["Fervor del cazador de magos"] = {
377980,
378065,
},
["Tajo tormentoso"] = {
377991,
392712,
1218087,
},
["Soltar cría herida"] = {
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
},
["Rallied to Victory (DNT)"] = {
378013,
},
["Inyección de veneno"] = {
378014,
393949,
},
["Lanzar escombros"] = {
378017,
378030,
378043,
},
["Frenesí de cuchilladas"] = {
378020,
378024,
378029,
393981,
454472,
},
["Consumidor"] = {
378022,
1226299,
},
["Carcaj cargado"] = {
378023,
},
["Paso arcano"] = {
378025,
},
["Peldaño arcano"] = {
378026,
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
["Gancho arcano"] = {
378061,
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
["Aumento arcano"] = {
378074,
},
["Debilitamiento"] = {
378079,
378080,
},
["Presteza de la naturaleza"] = {
378081,
448898,
},
["Tormenta primigenia"] = {
378083,
386914,
417812,
},
["[DNT] Wind Elevator Visual"] = {
378086,
},
["Vientos ascendentes"] = {
378087,
378088,
389035,
389044,
389045,
389046,
396013,
},
["Micropropulsor GG-117"] = {
378090,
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
["Salto gélido"] = {
378112,
378113,
},
["Tarasek llevando cajas"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["Embate de la marea"] = {
378128,
378129,
455304,
},
["Fortaleza victoriosa"] = {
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
["Capa infernal"] = {
378150,
378162,
},
["Estandarte en llamas"] = {
378156,
},
["Salto a propulsión robado"] = {
378171,
383614,
383653,
383654,
383657,
383658,
},
["Furia primordial"] = {
378193,
388845,
},
["Dispersión de granos"] = {
378194,
},
["Making a Gift Bonus Reward Q2 [DNT]"] = {
378195,
},
["Hora mágica"] = {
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
["Explosión fundida"] = {
378202,
},
["Ping Toddy Entry (Main)"] = {
378203,
},
["Ping Naleidea Entry (Main)"] = {
378204,
},
["Púas cortantes"] = {
378205,
},
["Carga dorada"] = {
378206,
},
["Rajadura mortal"] = {
378207,
389448,
1250476,
},
["Experto en entrenamiento"] = {
378209,
},
["Captura del cazador"] = {
378210,
378215,
468219,
1220815,
},
["Botín de oro"] = {
378214,
378220,
378234,
378982,
},
["Follower Dismiss Ping [DNT]"] = {
378216,
},
["Tóxico"] = {
378218,
378758,
389032,
425526,
433183,
},
["Vulnerabilidad al magma"] = {
378221,
},
["Ch2Q1 Staff Received"] = {
378224,
},
["Ayuda del espíritu antiguo"] = {
378225,
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["Dathea autoattack SpellVisualKit"] = {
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
["Reintentar"] = {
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
378254,
378303,
378304,
378305,
},
["Mirada rencorosa"] = {
378262,
421965,
421968,
421974,
},
["Fixate Cleanup"] = {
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
["Lamida pegajosa"] = {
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
["Explosión dracónica"] = {
378318,
391423,
391424,
391452,
391454,
393403,
},
["Contained [DNT]"] = {
378388,
},
["Podredumbre bibloforjada"] = {
378391,
378393,
},
["Vientos de las islas"] = {
378392,
},
["Resguardo salobre"] = {
378394,
},
["Resguardo eléctrico"] = {
378400,
378403,
},
["Período invernal"] = {
378406,
},
["Iniciativa de dracoequitador"] = {
378409,
388673,
389959,
396957,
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
["Vuelo ininterrumpido"] = {
378437,
},
["Llama purgante"] = {
378438,
},
["Titan Door Beam 2"] = {
378439,
},
["Invocar añoñador enorme"] = {
378440,
388965,
},
["Instintos salvajes"] = {
378442,
424567,
},
["Temple obsidiana"] = {
378444,
},
["Eject (DNT)"] = {
378447,
468719,
},
["Escarcha fracturada"] = {
378448,
},
["Crédito por desbloquear complejo"] = {
378450,
},
["Tierra debilitante"] = {
378454,
455255,
455274,
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["Bendición del Rompemundos"] = {
378461,
378462,
},
["Sudario anulador"] = {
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
["Rematar"] = {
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
["Combo temible"] = {
378745,
378747,
},
["Picadura de cobra"] = {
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
["Puntería centrada"] = {
378767,
391685,
},
["Arremetida mortal mejorada"] = {
378769,
},
["Aceleración de recarga"] = {
378771,
378772,
385646,
},
["Purga mayor"] = {
378773,
},
["Inundar"] = {
378776,
378777,
388882,
},
["Enlazar protodraco"] = {
378778,
},
["Tajo febril"] = {
378780,
378781,
},
["Garrapétreas aplastantes"] = {
378787,
},
["Errante de las sombras"] = {
378807,
},
["Carrerilla de ascuas"] = {
378811,
},
["Paso raudo"] = {
378813,
},
["Disfraz elemental"] = {
378814,
378887,
},
["Conflagración de magma"] = {
378818,
},
["Poción detonante"] = {
378824,
378827,
378831,
},
["Ojo elemental"] = {
378830,
},
["Cercenar magia"] = {
378832,
},
["Descarga degenerativa"] = {
378835,
392738,
392744,
},
["Escombros fracturados"] = {
378836,
378858,
378861,
378984,
387941,
387945,
387956,
387962,
388027,
388028,
388036,
388041,
388043,
392856,
392858,
392859,
392860,
392863,
392864,
392866,
392869,
392876,
397620,
397701,
},
["Presencia esmeralda"] = {
378837,
},
["¡Fuera del límite!"] = {
378838,
378839,
406849,
},
["Bendición del inferno"] = {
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
["Criofilia"] = {
378848,
378849,
},
["Andanada arcana"] = {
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
["Salir del Nidal de Guerra"] = {
378852,
},
["Golpe escalofriante"] = {
378873,
},
["Congelación mayor"] = {
378901,
378906,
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
["Frío desgarrador"] = {
378919,
},
["Perforación ártica"] = {
378922,
},
["Invocar guardián de céfiro"] = {
378926,
},
["Lanzamiento veloz"] = {
378940,
},
["Filos agudos"] = {
378948,
},
["Ventaja táctica"] = {
378951,
1261051,
1261185,
},
["Enfoque de lanza"] = {
378953,
},
["¡Falló!"] = {
378954,
1263851,
},
["Compañero asesino"] = {
378955,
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
["Ráfagas de Ohn'ahra"] = {
378967,
388367,
},
["NPC Self Cast Channel:Setting the Defence Quest [DNS]"] = {
378969,
},
["Acrobacias aéreas"] = {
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
["Barrera de consola principal"] = {
378976,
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
["Acometida letal"] = {
378995,
},
["Porra"] = {
379005,
394119,
},
["Fuerza de la convicción"] = {
379008,
},
["Burbuja arcana de consola"] = {
379016,
},
["Create Spicy Centaur Recipe (DNT)"] = {
379030,
},
["Lanzamiento de dragauro sobre consola"] = {
379031,
},
["Aullido sañoso"] = {
379033,
404898,
},
["Visage Form Override Aura [DNT]"] = {
379037,
},
["Manipulador arcano canalizando a consola"] = {
379038,
},
["Fe en la Luz"] = {
379041,
379043,
},
["Tajo robavida"] = {
379044,
},
["Frío astillante"] = {
379049,
},
["Barrera congelante"] = {
379052,
379080,
381590,
381591,
},
["Brebaje dracónico finamente añejado"] = {
379076,
},
["Resguardo restaurador"] = {
379134,
381246,
391915,
391916,
},
["Poderío del sello"] = {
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
["Espinas despedidas"] = {
379395,
379403,
379405,
379407,
},
["Espinas pujantes"] = {
379396,
379422,
},
["Ruinas de Karnthar: Anomalía extravagante"] = {
379398,
},
["Watcher Log Interact Credit"] = {
379400,
},
["Lanzamiento de lava"] = {
379404,
379406,
379408,
379410,
381329,
393538,
393540,
393542,
393543,
393553,
393554,
394969,
394970,
394971,
394972,
394973,
410609,
410641,
},
["Niebla en descomposición"] = {
379409,
379425,
},
["Invocar infusor volátil"] = {
379412,
396000,
},
["Cólera del gran bastón potenciado"] = {
379413,
379419,
380483,
390711,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
},
["Potenciar gran bastón"] = {
379417,
392194,
},
["Summon Toddy"] = {
379421,
},
["Presencia despierta"] = {
379423,
},
["Ruinas de Karnthar: Anomalía"] = {
379424,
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
["Lanza ósea uktulut"] = {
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
["Veneno potente"] = {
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
["Ráfaga de celeridad"] = {
379999,
},
["Ráfaga de golpe crítico"] = {
380014,
},
["Ráfaga de maestría"] = {
380015,
},
["Ráfagas residuales"] = {
380016,
385346,
},
["Ráfaga de versatilidad"] = {
380017,
},
["Celeridad robada"] = {
380038,
},
["Golpe crítico robado"] = {
380061,
},
["Maestría robada"] = {
380083,
},
["Versatilidad robada"] = {
380115,
},
["Salón de los Aspectos: Toddy"] = {
380149,
},
["Blue Dragon Battle (DNT)"] = {
380150,
},
["Kill Credit: Dummy Destroyed [DNT]"] = {
380155,
},
["Cancel Raid Rot"] = {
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
["Escupitajo de veneno"] = {
380164,
380165,
380166,
380167,
380315,
381676,
381815,
381881,
381883,
381888,
401148,
1277539,
1277540,
1277544,
1293011,
1293013,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Summon Lunker (Lava)"] = {
380169,
},
["Gran bastón de la vigilante del linaje potenciado"] = {
380174,
380176,
380682,
381349,
},
["Piedra de forja para hombros de la Bóveda"] = {
380183,
},
["Piedra de forja para pecho de la Bóveda"] = {
380184,
},
["Piedra de forja para manos de la Bóveda"] = {
380185,
},
["Piedra de forja para piernas de la Bóveda"] = {
380186,
},
["Piedra de forja para yelmos de la Bóveda"] = {
380187,
},
["Determinación del cruzado"] = {
380188,
383843,
},
["Vermis atiborrado"] = {
380482,
},
["Escalofrío intenso"] = {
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
["MAD WITH TREASURE!!!"] = {
381239,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["Piedras de granizo"] = {
381244,
386118,
386120,
386131,
386134,
1247742,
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
397764,
397779,
},
["Electric Lash Lockout Aura"] = {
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
["Charge Location 001"] = {
381261,
},
["Cartel de artesano"] = {
381262,
381547,
},
["Charge Location 000"] = {
381263,
},
["Ampolla de manos rápidas gasificada"] = {
381264,
381270,
393665,
393689,
393692,
395802,
},
["Charge Location 002"] = {
381265,
},
["Charge Location 003"] = {
381267,
},
["Charge Location 004"] = {
381268,
},
["Charge Location 005"] = {
381269,
},
["Cancel Charge Auras"] = {
381271,
},
["Garra enroscada de Garramorte"] = {
381274,
},
["RP Chat Bubble on Merithra"] = {
381279,
},
["Kid Alert (DNT)"] = {
381283,
},
["Catalogación"] = {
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
["Tambores de cuero feral"] = {
381301,
},
["Energía desenfrenada"] = {
381302,
381306,
384406,
391280,
392086,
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
["Llamado a la tormenta"] = {
381305,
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
["Colocación de tienda gnoll"] = {
381318,
},
["Scanner Beam WORKING CHANNEL"] = {
381324,
},
["Weapons in Mammoth Visual (DNT)"] = {
381325,
},
["[DNT] Teleport to Seat of the Aspects"] = {
381326,
},
["Force Cast Punch"] = {
381327,
},
["[DND] Locked Out"] = {
381330,
},
["Infusión de núcleo"] = {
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
["Atrapar alabrillantes alegres"] = {
381339,
},
["Red de alabrillantes"] = {
381340,
},
["El taumaturgo canaliza hacia la consola"] = {
381341,
},
["Haz eléctrico de Lathos"] = {
381342,
},
["Máscara quitada"] = {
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
["Porrazo de cola"] = {
381357,
},
["Guijarros de sal de roca"] = {
381363,
},
["Surtido de especias exóticas"] = {
381364,
},
["Papa doblemente cocida"] = {
381365,
},
["Pam y Queso"] = {
381367,
},
["Macarela bocadela"] = {
381368,
},
["Probablemente proteína"] = {
381369,
},
["Sopa de almejas agridulce"] = {
381370,
},
["Desayuno de campeones dracónicos"] = {
381371,
},
["Guarnición de ensalada"] = {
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
["Cuchillo para rebanar increíblemente afilado"] = {
381375,
},
["Cono helado"] = {
381376,
382729,
},
["Pastelito grasoso"] = {
381377,
382761,
},
["Pastel de celebración"] = {
381378,
382880,
},
["Sentidos putrefactos"] = {
381379,
381387,
381694,
454471,
},
["Bocadillo sabroso para crías"] = {
381380,
382909,
},
["Agua ácida"] = {
381381,
},
["Baba de dragón deliciosa"] = {
381382,
},
["Té nauseabundo"] = {
381383,
},
["Filetes de croacuerno calcinados"] = {
381385,
},
["Huevos de basilisco revueltos"] = {
381386,
},
["Kebab de mamut con tres especias"] = {
381388,
},
["Sano en apariencia"] = {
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
["Sorpresa de pez dragón"] = {
381393,
},
["Croqueta de pescado a la sal"] = {
381395,
},
["Palitos de pescado sabrosos"] = {
381396,
},
["Plato de mariscos aromáticos"] = {
381397,
},
["Mezcla de mariscos candente"] = {
381398,
},
["Plato frío de venganza"] = {
381399,
},
["Milhuesos cortalenguas"] = {
381400,
},
["Mare magnum cerúleo"] = {
381402,
},
["Falda de brúfalo estofada"] = {
381403,
},
["Picnic de la ribera"] = {
381404,
},
["Delicia de pato asado"] = {
381407,
},
["Púas gélidas"] = {
381408,
},
["Training Dummy Aura C [DNT]"] = {
381409,
},
["Carne picada salada"] = {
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
["Banquete de delicias dracónicas"] = {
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
["División terránea"] = {
381430,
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
["Principios de elevación"] = {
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
["Truco maléfico"] = {
381463,
381466,
},
["Dragonspawn Pink Sunlasses  [DNT]"] = {
381465,
},
["Personal Spotlight [DNT]"] = {
381467,
},
["Capturar potrillo"] = {
381468,
},
["[DNT] Create Monday Item"] = {
381469,
},
["Tótem de truco maléfico"] = {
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
["Degradar"] = {
381490,
381491,
381492,
381493,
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
["Olvidar toda la dracoequitación"] = {
381500,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Aprender dracoequitación"] = {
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
["Embate tormentoso"] = {
381512,
381513,
381514,
381515,
},
["Ráfaga de nubes interruptora"] = {
381516,
},
["Aliento de fuego crepitante"] = {
381525,
381526,
381969,
1312684,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Telix, el Cuernotormenta"] = {
381529,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["Impactos pesados"] = {
381535,
381548,
},
["Moco frígido"] = {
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
["Contenedor elemental temporal"] = {
381555,
381581,
381715,
381767,
},
["Vientos enfocados"] = {
381556,
},
["Invocar águila del viento corrupta"] = {
381557,
},
["Temporary Elemental Vessel Quest Credit"] = {
381561,
381718,
},
["Recolectando trufita"] = {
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
["Energización de convergencia"] = {
381578,
},
["Vacío de magia"] = {
381582,
},
["Aliento de relámpagos volador"] = {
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
["Estruendo retumbante"] = {
381593,
},
["[DNT] Enable Ult"] = {
381594,
},
["Escupitajo infernal"] = {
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
["Guja de guerra illidari"] = {
381616,
},
["Versatilidad del ladrón"] = {
381619,
},
["Emboscada mejorada"] = {
381620,
},
["Ahorrista"] = {
381621,
},
["Precisión de lanzamiento"] = {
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
["Viajero de planos"] = {
381647,
},
["[DND] Elemental Artifact Turn In"] = {
381648,
381717,
},
["Observatorio Cimacielo"] = {
381651,
},
["Falla sistémica"] = {
381652,
},
["Runa elemental"] = {
381656,
},
["Desaceleración temporal"] = {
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
["Introspección enfocada"] = {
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
["Exterminar presa"] = {
381681,
},
["Retozando"] = {
381682,
},
["Puñalada célere"] = {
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
["Ráfagas inestables"] = {
381688,
381980,
388557,
388562,
398331,
398335,
},
["Defensa tempestuosa"] = {
381690,
},
["¡Poder abrumador!"] = {
381691,
},
["Energía arcana estabilizada"] = {
381695,
383491,
},
["Event Timer [DNT]"] = {
381696,
},
["10.0 Explorers - Ch1Q4 - Ping Naleidea to Leave"] = {
381697,
},
["Tormenta de forja encendida"] = {
381699,
381700,
},
["Earth to Fire Jump Pad Beam"] = {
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
["Asustar croacitos"] = {
381711,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Expulsar croacitos"] = {
381713,
},
["Nube de lluvia triste"] = {
381714,
},
["Sombrero con onda"] = {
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
["Piedra de protector ancestral"] = {
381734,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["Vástagos en hilos"] = {
381736,
},
["[DNT] Summon Rift - 2a - Raptor"] = {
381739,
},
["[DNT] Summon Rift - 4a - Murloc"] = {
381744,
},
["Lazo primordial"] = {
381755,
1279819,
},
["Golpe con tentáculo mutado"] = {
381760,
},
["Maldición de permaescarcha"] = {
381765,
},
["Despojos de Neltharus"] = {
381766,
381768,
381954,
381955,
381956,
381957,
},
["Fortaleza de los kalu'ak"] = {
381769,
},
["[DND] Summon Eruption"] = {
381771,
},
["Fundición de flujo"] = {
381776,
381777,
},
["Llamas del Señor del fuego"] = {
381784,
},
["Más allá"] = {
381787,
},
["Misil de fuego"] = {
381789,
},
["Misil de tierra"] = {
381791,
},
["Fire to Earth Jump Charge"] = {
381792,
},
["Titan Jump Pad Immunities"] = {
381793,
},
["Clear Titan Jump Pad Immunities"] = {
381794,
},
["Titan Jump Pad Visual"] = {
381795,
},
["Earth to Fire Jump Charge"] = {
381796,
},
["Receta de Zoldyck"] = {
381798,
},
["Hojas templadas por dragones"] = {
381801,
},
["Matanza indiscriminada"] = {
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
["Ping Naleidea Escape"] = {
381844,
},
["Martillazos a mansalva"] = {
381846,
},
["Prototipo de gualdrapa regia terminado"] = {
381848,
},
["Prototipo terminado de gualdrapa de expedicionario"] = {
381849,
},
["Tirando de la vid"] = {
381850,
412032,
413970,
414125,
414226,
1288383,
},
["[DNT] Wiggly Plant Pully Thing Pull Complete"] = {
381851,
},
["Viajando..."] = {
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
["Dríade honorario"] = {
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
["Brasas llameantes"] = {
381866,
381868,
384773,
1312669,
},
["[DNT] Pulling Wiggly Plant Pully Thing - Beam"] = {
381869,
},
["Cultivos de jinete celestial"] = {
381870,
},
["Cacería del jinete celestial"] = {
381871,
},
["Asiento de acompañante"] = {
381873,
},
["[DND] Stolen Supplies Target"] = {
381875,
},
["[DNT] Talk to Thomas - Wonders of the World"] = {
381876,
},
["Aguante de combate"] = {
381877,
},
["Maniobras ágiles"] = {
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
["Repartidor de bocadillos"] = {
381902,
},
["Atrapado en una tormenta de viento voraz"] = {
381909,
},
["[DNT] Rira Energy Controller"] = {
381910,
},
["TDY Test Spell (DNT)"] = {
381912,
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
["Inhalador de almas zapacelerador"] = {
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
["Consumiendo"] = {
381934,
1287897,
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
["Bendición de hablaolas"] = {
381946,
},
["Enfermedad ley"] = {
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
["Mutilador veloz"] = {
381988,
},
["Huesos fuertes"] = {
381989,
},
["Despacho abrupto"] = {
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
["Arrojar pico de Hefesta"] = {
382013,
},
["Abandon Q66729 (DNT)"] = {
382014,
},
["Acariciando..."] = {
382016,
},
["Veloungido"] = {
382017,
},
["Desborde mareal"] = {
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
