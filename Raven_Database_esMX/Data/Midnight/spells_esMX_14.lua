local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Puntas de hierro"] = {
325254,
325257,
325260,
325261,
325262,
},
["Rejuvenecimiento orgulloso"] = {
325255,
},
["Golpe ralentizante"] = {
325256,
},
["Maestro de la muerte"] = {
325258,
325274,
325279,
325281,
325288,
334913,
345676,
408375,
},
["Lujuria ardiente"] = {
325263,
325265,
},
["Aprovechar el momento"] = {
325264,
394745,
},
["¡Que haga ruido!"] = {
325266,
},
["Cólera devota"] = {
325272,
},
["250 de estigia"] = {
325275,
},
["Poder sedentario"] = {
325276,
},
["Celeridad perezosa"] = {
325282,
},
["Ráfaga ascendida"] = {
325283,
325315,
},
["Cuerpo de ensamblaje: \"Coqui\""] = {
325284,
},
["[DNT] Energize Missile"] = {
325286,
},
["Descarga exterminadora"] = {
325289,
325299,
327059,
327070,
327072,
335942,
386696,
386698,
386699,
386704,
386705,
},
["[DNT] Ping: Jaina Found"] = {
325290,
},
["Devoción fervorosa"] = {
325291,
},
["[DNT] Energize Medium"] = {
325292,
},
["[DNT] Event: DKs Advance to Calcis"] = {
325293,
},
["Kill Credit: Alexandros Area Secured"] = {
325295,
},
["Summon Warlord Breka (DNT)"] = {
325301,
325302,
},
["Elección de las Fauces"] = {
325310,
},
["Disparo atrapante"] = {
325312,
325336,
325362,
325369,
325425,
327806,
345045,
},
["Activar runa de élite"] = {
325313,
325317,
},
["Movimiento apresurado"] = {
325316,
},
["3 almas liberadas"] = {
325318,
},
["Pecado de envidia"] = {
325320,
},
["Miasma envidiosa"] = {
325322,
},
["[DNT] Scene - Kyrian Ambush"] = {
325323,
},
["Erupción ascendida"] = {
325326,
347625,
},
["Sanación codiciosa"] = {
325327,
},
["9.0 Jewelcrafting - Gem Counter (DNT)"] = {
325328,
},
["9.0 Jewelcrafting - Cut Blue Gem (DNT)"] = {
325329,
},
["Anillos feéricos"] = {
325330,
},
["Cerrar contenedor de ánima"] = {
325332,
},
["Disolver Maldraxxus"] = {
325334,
},
["Straddling Jewel Doublet - Aura (DNT)"] = {
325335,
},
["Engendrar impacto"] = {
325337,
1221950,
},
["Energizar mediano"] = {
325339,
},
["Energizar misiles"] = {
325340,
},
["Energizar lanzamiento forzado"] = {
325342,
},
["[DNT] Heirmir Moves to Forge"] = {
325343,
},
["Torghast - Elite Rune Boss Aura"] = {
325344,
},
["Redimensionador sobrecargado"] = {
325347,
325348,
},
["Envidia voraz"] = {
325349,
},
["Fragmentos destructivos"] = {
325350,
325351,
325357,
},
["Inmunidad a las balas de Glifo de destrucción"] = {
325353,
},
["Puerta de la celda"] = {
325354,
328353,
328369,
},
["Lanza del jurafauces"] = {
325355,
325423,
325604,
331241,
335027,
335063,
335064,
352195,
353406,
},
["[DNT] Placeholder RTC - Week 7"] = {
325358,
},
["Rito de supremacía"] = {
325360,
325371,
325390,
325723,
325724,
325791,
327440,
},
["Estallido de redimensionador"] = {
325364,
},
["Re-Sizer Blast (DNT)"] = {
325365,
},
["Puntos de combo"] = {
325367,
},
["Re-sizer Slaughter (DNT)"] = {
325368,
},
["Mograine Carry"] = {
325370,
326631,
},
["Índice de regeneración de energía"] = {
325372,
},
["[DNT] Test Sound Anima Bastion Forsworn Bolt"] = {
325373,
},
["[DNT] Test Sound Anima Bastion Forsworn Channel Beam"] = {
325375,
},
["Consumir punto de combo"] = {
325376,
},
["[DNT] Placeholder RTC : Ossium Horror Spawn"] = {
325377,
333529,
347266,
},
["Gracia restauradora"] = {
325378,
},
["Revelar deseos"] = {
325379,
325914,
325915,
326256,
331911,
331968,
331969,
331970,
339529,
341621,
},
["Deseos distorsionados"] = {
325382,
339528,
},
["Elección"] = {
325383,
325409,
325410,
422092,
422101,
428561,
442306,
449861,
463366,
1228224,
1267127,
1299491,
1299492,
},
["Cambio de actitud"] = {
325384,
340452,
340569,
},
["Carga de ira"] = {
325385,
},
["Kill Credit - Construct Parts"] = {
325387,
},
["Cubierto de spriggans"] = {
325388,
},
["Cancelar 1 carga cubierta de spriggans"] = {
325389,
},
["Botón de acción extra"] = {
325391,
336664,
},
["Ya no tengo spriggans"] = {
325392,
},
["Temp Objective Check (DNT)"] = {
325394,
},
["Asesinar"] = {
325395,
333406,
341586,
341587,
341859,
341861,
411073,
411083,
415616,
415617,
415637,
1222005,
1222007,
1248339,
1249943,
1302558,
},
["Hilar clones de sombras"] = {
325396,
},
["Ralentización acumulativa de Disparo atrapante"] = {
325397,
},
["Open Door + Reset All [DNT]"] = {
325398,
},
["Chispa de hiperluz"] = {
325399,
350796,
355922,
},
["Has elegido Terrallende"] = {
325400,
},
["Rough Landing (DNT)"] = {
325401,
},
["[DNT] Validated Conversation Begin"] = {
325402,
},
["[DNT] Calcis Teleport"] = {
325403,
325405,
325411,
325412,
},
["Hojarruna cargada"] = {
325404,
335589,
352724,
352725,
},
["[DNT] Bootus Conversation"] = {
325414,
},
["Shadowlands Soul - Anim Replacements [DNT]"] = {
325416,
},
["Golpe drenador"] = {
325419,
},
["Vacío de ánima"] = {
325420,
},
["Reabsorber ánima"] = {
325424,
325433,
344840,
},
["Invocar a Hacha Macabra"] = {
325428,
325429,
},
["Curando"] = {
325430,
},
["Vuelo con Kynthia"] = {
325431,
},
["[DNT] Body Burst"] = {
325432,
},
["[DNT] In Range"] = {
325434,
},
["[DNT] Out of Range"] = {
325435,
334303,
},
["[DNT] Range Trigger"] = {
325436,
334304,
},
["Arrojar bocadillo"] = {
325438,
},
["[DNT] Summon Jaina"] = {
325439,
326478,
326479,
327512,
},
["Ataque devastador"] = {
325440,
},
["Spawn FX"] = {
325441,
327231,
328335,
328599,
336544,
336548,
336557,
339293,
},
["Vencido"] = {
325442,
},
["Incubación completa"] = {
325445,
},
["Guerrero inicial"] = {
325446,
},
["[DNT] Goo Pool"] = {
325449,
},
["Cuerpo de ensamblaje: \"Hervoria\""] = {
325451,
},
["Cuerpo de ensamblaje: \"Marz\""] = {
325452,
},
["Cuerpo de ensamblaje: \"Atrapamoscas\""] = {
325453,
},
["Cuerpo de ensamblaje: \"Atticus\""] = {
325454,
},
["Invocar Mano del valor"] = {
325455,
},
["Cuerpo de ensamblaje: \"Miru\""] = {
325458,
},
["Cubierto con pegote"] = {
325460,
},
["Teletransporte: Aldea Caída del Orgullo"] = {
325462,
},
["Clones kyrianos"] = {
325463,
},
["Cosmetic - Kneel With Plate (Meats, Long Plate) (Dredger)"] = {
325466,
},
["Misil nuclear"] = {
325468,
},
["Devorando"] = {
325470,
},
["[DNT] Riding Necropolis"] = {
325471,
},
["[DNT] Summon Thrall"] = {
325472,
326488,
326491,
327517,
},
["[DNT] Calcis Escort"] = {
325473,
},
["Baluarte de guardapiedra"] = {
325474,
},
["[DNT] Event: Calcis Ambush 01"] = {
325475,
},
["9.0 Jewelcrafting - Cut Green Gem (DNT)"] = {
325480,
},
["9.0 Jewelcrafting - Cut Orange Gem (DNT)"] = {
325481,
},
["9.0 Jewelcrafting - Cut Purple Gem (DNT)"] = {
325482,
},
["9.0 Jewelcrafting - Cut Red Gem (DNT)"] = {
325483,
},
["9.0 Jewelcrafting - Cut Yellow Gem (DNT)"] = {
325484,
},
["Crisol de Almas"] = {
325487,
},
["Invocación: Ácaro devorador"] = {
325488,
325603,
345885,
345951,
},
["[DNT] Summon DK 01"] = {
325489,
},
["[DNT] Summon DK 02"] = {
325490,
},
["Conversation - Blightbone Entrance"] = {
325491,
},
["[DNT] Summon DK 03"] = {
325493,
327564,
},
["[DNT] Summon DK 04"] = {
325494,
327566,
},
["[DNT] Summon DK 05"] = {
325495,
327567,
},
["Liberar cargas"] = {
325498,
325504,
325516,
336572,
},
["[DNT] Extractor FX"] = {
325499,
},
["[DNT] Extractor FX 02"] = {
325500,
},
["TEST - Experience Bonus +5%"] = {
325505,
},
["Machaque sacudidor"] = {
325506,
341308,
341471,
341472,
427382,
464876,
474223,
},
["[DNT] Summon DK 06"] = {
325508,
327568,
},
["Ánima de Halkias"] = {
325509,
},
["[DNT] Summon DK 07"] = {
325510,
327569,
},
["[DNT] Summon DK 08"] = {
325511,
},
["[DNT] Mikanikos Rune Display"] = {
325515,
},
["[DNT] Summon DK 09"] = {
325517,
},
["[DNT] Summon DK 10"] = {
325518,
},
["[DNT] Summon DK 11"] = {
325520,
},
["[DNT] Summon DK 12"] = {
325521,
},
["Estocada mortal"] = {
325523,
},
["[DNT] Phase Exclusion"] = {
325525,
329824,
1327647,
},
["Portador de la peste"] = {
325527,
325548,
1313767,
},
["Carga común"] = {
325528,
},
["Has elegido Pandaria"] = {
325530,
},
["[DNT] Event: Calcis Ambush 02"] = {
325532,
},
["[PH] Extractor Shenanigans"] = {
325533,
325540,
},
["Has elegido Draenor"] = {
325534,
},
["Has elegido Cataclysm"] = {
325537,
},
["Visiones retorcidas"] = {
325538,
},
["Has elegido Legion"] = {
325539,
},
["Velo de ánima"] = {
325541,
325542,
343948,
348736,
350924,
350926,
350932,
},
["Baluarte sedaumbría"] = {
325545,
},
["[DNT] Event: Calcis Ambush 03"] = {
325546,
},
["Hojavenenos"] = {
325550,
325551,
331742,
},
["Tajo citotóxico"] = {
325552,
333434,
333437,
333438,
},
["See Summons [DNT]"] = {
325555,
},
["Phased [DNT]"] = {
325559,
342265,
},
["Don't See Summons [DNT]"] = {
325561,
},
["9.0 Llevar municiones de balista"] = {
325562,
326019,
},
["Voluntad imperecedera"] = {
325563,
325564,
325565,
325568,
325569,
325570,
325572,
326744,
},
["Group Conversation: Ritual 1"] = {
325566,
},
["Group Conversation: Ritual 2"] = {
325567,
},
["Interact  (Summon Saddle Ready Tauralus)"] = {
325573,
},
["Bendición de la reina del invierno"] = {
325582,
326599,
},
["Esperar la bendición de la reina"] = {
325583,
},
["Recibiendo bendición"] = {
325584,
},
["Bendecido por la Reina del invierno"] = {
325585,
},
["Furia de Bwonsamdi"] = {
325587,
327891,
330101,
334663,
},
["Invocar: Amenazas de dragadores"] = {
325588,
},
["Explosión desdeñosa"] = {
325590,
},
["Jabalinas leales"] = {
325591,
327132,
},
["Fragmentos de sombra"] = {
325593,
325596,
325611,
327125,
335307,
},
["Quemadura de ánima"] = {
325595,
},
["Cruce al Corazón del Bosque"] = {
325602,
},
["Cruce a Cresta Derruida"] = {
325607,
},
["Extraer recuerdo"] = {
325609,
339387,
339388,
339568,
339569,
339817,
339821,
340372,
340373,
340386,
340387,
},
["[DNT] Mirror Channel"] = {
325610,
325978,
},
["Cruce a Claro Sereno"] = {
325614,
345302,
},
["Cruce a las Orillas de la Vida"] = {
325616,
},
["Cruce a Arboleda del Anochecer"] = {
325617,
},
["Cruce a Gormena"] = {
325618,
},
["Cruce a Tirna Scithe"] = {
325619,
},
["Cruce a Boscaje Ancestral"] = {
325620,
},
["Cruce a Linde del Bosque"] = {
325621,
},
["[DNT] Ping: DKs Run"] = {
325622,
},
["Clave de reubicación"] = {
325624,
325848,
334775,
},
["Cruce a lo Desconocido"] = {
325626,
325627,
325628,
325629,
325657,
325658,
325660,
325663,
336475,
336480,
343559,
343573,
},
["[DNT] Lysonia Transform"] = {
325630,
332728,
},
["Ping Dead Kyrian"] = {
325633,
},
["Crystal FX"] = {
325638,
},
["En el anillo"] = {
325641,
325668,
325669,
325670,
325671,
325672,
325674,
325675,
325676,
325677,
325678,
325679,
325680,
325681,
325682,
325683,
325685,
325686,
325688,
355203,
},
["[DNT] Janet Transform"] = {
325643,
},
["[DNT] Summon DK A"] = {
325646,
325648,
},
["Colapso cósmico"] = {
325647,
325691,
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
["[DNT] Summon DK B"] = {
325649,
325652,
},
["Conversation - Blightbone Exit"] = {
325650,
},
["Resonador arcóntico"] = {
325651,
325653,
325656,
},
["Conversation - Amarth Approach"] = {
325654,
},
["Invocar infusor"] = {
325655,
},
["Alma partida"] = {
325661,
},
["Conversation - Amarth/Xandria Encounter"] = {
325664,
},
["Conversation - Amarth Death"] = {
325666,
},
["Conversation - Zolramus Entrance"] = {
325667,
},
["Cosmetic Sin Removal"] = {
325689,
},
["Conversation - Nalthor Intro"] = {
325690,
},
["Redes de seda"] = {
325692,
},
["Shadowlands - Ambient Sound State - Core"] = {
325693,
},
["Shadowlands - Ambient Sound State - Override Positive"] = {
325695,
},
["Llamado al caos"] = {
325696,
325698,
325706,
403382,
408487,
},
["Recolectar pecados"] = {
325700,
},
["[DNT] Summon Flight"] = {
325703,
325712,
},
["Juntar lanzaseda"] = {
325707,
},
["Absorber pecado"] = {
325708,
325715,
},
["Shadowlands - Ambient Sound State - Override Negative"] = {
325709,
},
["Shadowlands - Ambient Sound State - Nearby Threat"] = {
325710,
},
["[DNT] Drop Combat"] = {
325711,
325746,
},
["Ánima persistente"] = {
325713,
325718,
332669,
339553,
339554,
342281,
},
["Mal desenfrenado"] = {
325717,
325750,
325754,
},
["Agregar punto de combo"] = {
325720,
},
["Zancasedas suave"] = {
325722,
326008,
},
["Artificio cósmico"] = {
325725,
},
["Confluencia de ánima"] = {
325726,
337263,
},
["Enjambre adaptable"] = {
325727,
325733,
325748,
335935,
391888,
391889,
391891,
440342,
446701,
},
["Granada de fragmentos de huesos"] = {
325728,
},
["Todos los cristales drenados"] = {
325729,
},
["[DNT] Summon Mikanikos"] = {
325730,
},
["Parche para ojo de Herne"] = {
325734,
},
["Barrera de ánima"] = {
325735,
331021,
},
["[DNT] Anima Shield"] = {
325736,
},
["Activar vaina de semilla silvestre"] = {
325739,
},
["[RP ONLY] Cosmetic Transform: Revendreth Statues"] = {
325741,
},
["Semilla de Maldraxxus"] = {
325743,
},
["Dar seda"] = {
325744,
326098,
},
["Llevar bandeja"] = {
325745,
325824,
325825,
},
["Faction Check (DNT)"] = {
325749,
},
["Summon Mithdran + Stalker (DNT)"] = {
325751,
325753,
},
["Light Params: Skoldus Hall"] = {
325755,
},
["Teletransporte: La Terraza Eterna"] = {
325756,
},
["Light Params: Fracture Chambers"] = {
325759,
},
["Light Params: Soulforges"] = {
325760,
},
["Light Params: Coldheart Interstitia"] = {
325761,
},
["Light Params: Mort'regar"] = {
325762,
},
["Light Params: The Upper Reaches"] = {
325766,
},
["Ánima embotellada"] = {
325768,
325769,
325774,
325917,
326257,
329620,
331975,
331976,
331977,
331980,
339075,
339555,
339556,
339557,
342280,
},
["Approach [DNT]"] = {
325770,
},
["[DNT] Ping Mikanikos - Cache 01"] = {
325771,
},
["[DNT] Ping Mikanikos - Cache 02"] = {
325772,
},
["Iniciar misiones introductorias en Oribos"] = {
325773,
},
["Iniciar misión introductoria en Oribos"] = {
325775,
},
["Insignia del Ejército de la Oscuridad"] = {
325776,
},
["Teletransporte: Salones de Expiación"] = {
325777,
348534,
},
["Teletransporte: El Bosque del Flagelo"] = {
325778,
},
["Misiles de cristal"] = {
325779,
},
["Teletransporte: Fuerte Dominación"] = {
325780,
},
["Teletransporte: Matorral de Carroñeros"] = {
325781,
},
["[DNT] Ping Steward"] = {
325785,
1270496,
},
["Dejar ofrenda"] = {
325786,
},
["Gloria"] = {
325787,
326068,
353577,
364934,
},
["Forjado en el honor"] = {
325792,
325794,
325795,
325796,
372875,
372876,
372877,
372878,
372879,
372880,
372881,
},
["Ampolla de Luz"] = {
325800,
},
["Ampolla de dolor"] = {
325801,
},
["Cosmos desatado"] = {
325807,
},
["Nube tóxica"] = {
325811,
455885,
455891,
},
["Cosecha de seda"] = {
325813,
325843,
},
["Summon Tamable Pet (DNT)"] = {
325816,
325817,
},
["[DNT] Cosmetic Spawn State Dead"] = {
325819,
344800,
387851,
398936,
413591,
421412,
421906,
421907,
463462,
},
["Hilado de zancasedas"] = {
325822,
},
["[DNT] Kill Credit: Gain Entry"] = {
325826,
},
["Marcador de lista"] = {
325828,
},
["Cáliz sin fondo"] = {
325830,
325865,
},
["En la lista"] = {
325837,
},
["Descarga abrasiva"] = {
325844,
},
["Semilla de Revendreth"] = {
325845,
},
["Pecados compuestos"] = {
325846,
},
["Estado de escarcha"] = {
325847,
},
["Peso del pecado"] = {
325851,
361607,
361608,
361609,
365318,
365320,
},
["Marca del marcador de lista"] = {
325853,
},
["Tornado de huesos"] = {
325854,
},
["Orbe cáustico"] = {
325855,
325858,
325921,
325927,
325960,
},
["Color de la energía"] = {
325856,
},
["Race Check for Critter (DNT)"] = {
325857,
325945,
},
["Ánima replicada"] = {
325859,
},
["Lanzamiento inverso de silla de montar 1 (OBJETIVO ACTUAL)"] = {
325860,
},
["Enviar evento de chismes"] = {
325864,
326300,
336505,
},
["Consumir pecado"] = {
325866,
326838,
326840,
},
["Piedra del parlamento"] = {
325867,
325870,
},
["[DNT] Cosmetic Spawn State HandsClosed"] = {
325871,
},
["Maldición de exterminación"] = {
325872,
325879,
},
["Sacar cadena de celda"] = {
325874,
329129,
},
["Marca de la obliteración"] = {
325876,
},
["Drenar cadáver"] = {
325880,
},
["Gritos angustiantes"] = {
325881,
325885,
326038,
326042,
},
["Tirando de la cadena"] = {
325882,
},
["Thanikos se aleja volando"] = {
325884,
},
["Réplica ancestral"] = {
325886,
326062,
326076,
326083,
337446,
343607,
343626,
},
["Estrigidio"] = {
325887,
},
["Poderío maldraxxi"] = {
325888,
325889,
},
["Orbes de visión oscura"] = {
325890,
},
["Pecado consumido"] = {
325891,
},
["Flag Anima Service [DNT]"] = {
325894,
},
["Anima Pending [DNT]"] = {
325895,
},
["Anima Reward [DNT]"] = {
325896,
},
["Flag Souls Service [DNT]"] = {
325902,
},
["Souls Pending [DNT]"] = {
325903,
},
["Souls Reward [DNT]"] = {
325904,
},
["[DNT] Ping: Calcis Ambush 01"] = {
325905,
},
["[DNT] Ping: Calcis Ambush 02"] = {
325906,
},
["[DNT] Ping: Calcis Ambush 03"] = {
325907,
},
["Conocimiento compartido"] = {
325908,
325936,
},
["Insensibilizado"] = {
325910,
},
["Mograine está cerca"] = {
325911,
},
["Trigger Fighting [DNT]"] = {
325918,
},
["Trigger Healing [DNT]"] = {
325919,
},
["Trigger Buffing [DNT]"] = {
325920,
},
["Ánima concentrada"] = {
325922,
325923,
326258,
331588,
331589,
331590,
332664,
332665,
332674,
332675,
332676,
342321,
},
["Pecados del pasado"] = {
325924,
325925,
326036,
326040,
326259,
332494,
332495,
332496,
339609,
339610,
342308,
},
["Invocar vehículo de coloso"] = {
325930,
},
["Arrogancia ilimitada"] = {
325932,
331935,
},
["Cuenta regresiva para los spriggans"] = {
325944,
325951,
},
["Tirar baba"] = {
325946,
325947,
},
["Teletransporte a la arena"] = {
325949,
325950,
334133,
334134,
351893,
357627,
},
["Picked Up Orb Cosmetics"] = {
325954,
},
["Recolectar recuerdo"] = {
325955,
},
["[DNT] AOE Kill Credit"] = {
325956,
},
["Forzar abandonar vehículo"] = {
325957,
},
["Explorador ensombrecido"] = {
325958,
},
["Invocar a Thanikos"] = {
325962,
},
["Ritual de Dimitri"] = {
325963,
},
["Las Fauces: Salto a Ve'nari"] = {
325968,
325969,
},
["[DNT] Dummy Missile"] = {
325970,
325991,
327171,
1224490,
1224520,
1224522,
},
["Anima Disabled [DNT]"] = {
325971,
},
["Souls Disabled [DNT]"] = {
325972,
},
["Fighting Disabled [DNT]"] = {
325973,
},
["Healing Disabled [DNT]"] = {
325974,
},
["Venenocios"] = {
325975,
325977,
},
["Buffing Disabled [DNT]"] = {
325976,
},
["Muerte en ritual"] = {
325982,
},
["Teletransporte a la habitación de la Árbitra"] = {
325986,
},
["Blocker Aura: Lord Chamberlain Talking Head [DNT]"] = {
325987,
},
["Cosmético de fingir muerte"] = {
325988,
},
["Llevando a Gertie Jr."] = {
325989,
325996,
},
["Cancelar Llevando a Gertie. Jr."] = {
325990,
325997,
},
["Preparar justa"] = {
325992,
330687,
330689,
},
["Fase de desaparición personal"] = {
325993,
364970,
365083,
367020,
},
["Babeado"] = {
325994,
1315378,
326437,
336415,
411117,
445811,
},
["Ánima recibida"] = {
325995,
},
["Marcha de los penitentes"] = {
325999,
328117,
328122,
328222,
328264,
328274,
328276,
328277,
},
["Pasar inadvertido"] = {
326002,
},
["Haz cadavérico"] = {
326004,
326006,
326025,
},
["Indignación"] = {
326005,
332724,
332734,
332746,
332749,
},
["Yelmo de madera"] = {
326007,
},
["Seda hilada"] = {
326009,
},
["P4 Transition PH [UNUSED]"] = {
326010,
},
["[DNT] Kill Credit: Help Kleia"] = {
326014,
},
["[DNT] Blue Jade Lightning State"] = {
326015,
},
["Charco de descomposición"] = {
326016,
326308,
337182,
},
["Ácido descomponedor"] = {
326017,
326309,
},
["Lleno de ácido"] = {
326018,
},
["Healing Aura [DNT]"] = {
326023,
},
["Ampolla de sanación"] = {
326024,
},
["Buffing Aura [DNT]"] = {
326026,
},
["Ampolla de maestría"] = {
326027,
},
["Cosmetic - Ready Spell Directed Channel (Holy)"] = {
326028,
},
["Llamas atormentadoras"] = {
326031,
357232,
357234,
357236,
},
["Alimentación incansable"] = {
326032,
326047,
326050,
},
["Summon Herbert + Throg (DNT)"] = {
326033,
326034,
326035,
},
["[DNT] Revendreth Hologram"] = {
326037,
},
["Summon Bo (DNT)"] = {
326045,
326070,
326072,
},
["Estimular resistencia"] = {
326046,
},
["[DNT] Convo: Boss RP"] = {
326051,
},
["Destilación de esencia"] = {
326052,
},
["Ola primordial"] = {
326059,
327161,
327162,
327163,
327164,
335941,
375982,
375984,
375985,
375986,
398809,
428332,
440347,
},
["Teletransporte desde la habitación de la Árbitra"] = {
326060,
},
["Teletransporte: Casa de los Ojos"] = {
326061,
},
["Teletransporte: Casa de Rituales"] = {
326063,
},
["Piedra de hogar de Ardenweald"] = {
326064,
},
["Teletransporte: Casa de las Plagas"] = {
326065,
},
["Teletransporte: Seis Soledades"] = {
326071,
},
["Orbe de infusora"] = {
326073,
326075,
335173,
},
["[DNT] Trigger Event"] = {
326074,
474723,
},
["Favor de la infusora"] = {
326078,
},
["Teletransporte al contenedor"] = {
326084,
326086,
},
["Asalto punzante"] = {
326090,
},
["Estandarte de muchos ojos"] = {
326091,
},
["Red de ánima"] = {
326094,
326138,
326139,
326538,
339612,
339613,
339614,
},
["[DNT] Fragment Shader"] = {
326095,
},
["Invocación: Morticolmillo"] = {
326097,
326111,
},
["[DNT] Delay Transition Out"] = {
326100,
326101,
},
["Esencia de Lysonia"] = {
326102,
},
["[DNT] Create Conversation"] = {
326103,
326130,
326131,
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
["Mueh'zala"] = {
326104,
326107,
326108,
326148,
326150,
326211,
327429,
327442,
327443,
327444,
327554,
330612,
331575,
334565,
334578,
334740,
334807,
334813,
},
["Invocar a Apolon"] = {
326109,
},
["[DNT] Conversation Begin + Despawn Clones"] = {
326110,
},
["Apolon en posición"] = {
326112,
},
["Artemede en posición"] = {
326113,
},
["Invocar a Artemede"] = {
326114,
},
["Teletransporte: Agujero en la Pared"] = {
326115,
},
["Cancel Curse [DNT]"] = {
326116,
},
["Dentro de los límites"] = {
326118,
332961,
},
["Baine Cosmetic"] = {
326121,
},
["Recuerdos destrozados"] = {
326123,
326124,
},
["Golpe de necrofuego"] = {
326125,
326126,
},
["Llevando baba"] = {
326128,
},
["Randomize Name: Pride [DNT]"] = {
326129,
},
["Sufrimiento continuo"] = {
326134,
339605,
},
["Bunny Aura [DNT]"] = {
326137,
},
["Colocando yelmo"] = {
326140,
326141,
336284,
},
["Near Cage [DNT]"] = {
326142,
},
["Jaula de humildad"] = {
326144,
326145,
},
["Recuerdo atormentador"] = {
326146,
329437,
362154,
368335,
432892,
},
["Open Object [DNT]"] = {
326147,
},
["Close Object [DNT]"] = {
326149,
},
["¡Carnero a la carga!"] = {
326156,
326163,
},
["Destrucción de realidad"] = {
326171,
326221,
327147,
334192,
},
["Invocar taxi lerión"] = {
326172,
326716,
326717,
},
["[DNT] Zap Construct"] = {
326189,
328752,
},
["Moldear ánima"] = {
326206,
},
["[DNT] Mod Speed Flight 150%"] = {
326214,
},
["Caído"] = {
326217,
},
["Credit - Anima Container Emptied [DNT]"] = {
326218,
},
["Ansiedad insidiosa"] = {
326227,
326261,
326262,
326264,
329436,
329439,
329440,
},
["Sabiduría natural"] = {
326228,
},
["Invocar a la señora de la guerra Breka"] = {
326232,
},
["Summon Shuja Grimaxe (DNT)"] = {
326233,
},
["Summon Herbert Gloomburstl (DNT)"] = {
326234,
},
["Summon Wrathion (DNT)"] = {
326235,
},
["Maintain Summons: Soulbinds [DNT]"] = {
326238,
},
["Invocación: Niya"] = {
326239,
},
["Invocación: Tejesueños"] = {
326240,
},
["Invocación: Korayn"] = {
326241,
},
["Tocar el laúd"] = {
326244,
},
["Arrojar pringue"] = {
326245,
331067,
331068,
331069,
331245,
331246,
331248,
331270,
331271,
331274,
331292,
331293,
331305,
331481,
340313,
340314,
340315,
},
["Efectos tácticos"] = {
326246,
},
["Iniciar misión 4"] = {
326250,
},
["Conversation - Workshop Event A"] = {
326255,
},
["Almas aprehendidas"] = {
326265,
},
["Conversation - Workshop Event B"] = {
326268,
},
["Conversation - Workshop Event C"] = {
326269,
},
["Conversation - Workshop Event D"] = {
326270,
},
["Bajas temperaturas"] = {
326282,
},
["[DNT] Gutter Out"] = {
326283,
},
["[DNT] Bad Event Cooldown"] = {
326284,
},
["Credit - Tithed Anima from Interaction [DNT]"] = {
326286,
},
["Golpes inigualables"] = {
326293,
},
["Kill Credit: Soul Well"] = {
326296,
},
["Hit Me! [DNT]"] = {
326299,
},
["[DNT] Phase Set: Stunned Shade Boss"] = {
326301,
},
["Ride Wyvern (DNT)"] = {
326304,
},
["Trampa de estasis - Autotransporte"] = {
326305,
},
["Ride Wyvern Confirm (DNT)"] = {
326306,
},
["Montar dracoleón"] = {
326310,
},
["Cuerno de guerra del barón"] = {
326314,
326315,
},
["[DNT] Summon Shade"] = {
326317,
326318,
1254390,
1254391,
},
["[DNT] Shackled"] = {
326320,
},
["Ritual de ánima"] = {
326321,
326327,
326331,
},
["[DNT] Convo: Shade Boss Stunned"] = {
326323,
},
["[DNT] Convo: Shade Stunned"] = {
326324,
},
["[DNT] Convo: Shade Boss Aggro"] = {
326325,
},
["[DNT] Despawn Pelagos"] = {
326328,
},
["[DNT] Ping: 10 Started"] = {
326330,
},
["Steward Name Override [DNT]"] = {
326333,
326336,
326337,
326338,
326339,
326340,
326341,
326342,
326343,
326344,
326345,
326346,
326347,
326348,
326349,
326350,
326351,
326352,
326353,
326354,
326355,
326356,
326357,
326358,
326359,
326361,
326363,
326364,
326365,
326366,
},
["[DNT] Shackle Shade"] = {
326334,
},
["[DNT] Clear Cooldown"] = {
326335,
},
["Credit - Double Tithed Anima from Interaction [DNT]"] = {
326378,
},
["Cuerpo de ensamblaje: \"Neena\""] = {
326379,
},
["Cuerpo de ensamblaje: \"Bolsa de gases\""] = {
326380,
},
["[DNT] Summon Minion"] = {
326382,
338693,
},
["Teletransportarse detrás de Kael'thas"] = {
326383,
},
["Teletransporte detrás de Kael'thas"] = {
326384,
},
["Cosmetic Channeling on Kael'thas"] = {
326385,
},
["[DNT] Dominating"] = {
326388,
},
["Incinerador metalescama"] = {
326390,
},
["Chaotic Spark Proc Aura"] = {
326391,
},
["Salva de jabalinas leales"] = {
326392,
326393,
},
["Cubierta de Chispa caótica"] = {
326395,
},
["16.º aniversario de WoW"] = {
326396,
},
["Drink Tea (Sitting) [DNT]"] = {
326401,
},
["[DNT] Ping: Calcis Escort End"] = {
326402,
},
["[DNT] Event: Calcis Escort End"] = {
326403,
},
["Cuerpo de ensamblaje: \"Profesor\""] = {
326406,
},
["Cuerpo de ensamblaje: \"Mondadientes\""] = {
326407,
},
["Cuerpo de ensamblaje: \"Mamá Tomalin\""] = {
326408,
},
["Pastel sorpresa cosido"] = {
326411,
326448,
},
["Preserve summon (DNT)"] = {
326414,
},
["Alas kyrianas"] = {
326415,
},
["Alas de sabiduría"] = {
326419,
369687,
},
["Credit - Tithed Anima from Interaction Donation [DNT]"] = {
326431,
},
["Teletransporte a la habitación de transporte"] = {
326435,
},
["9.0 - Oribos - Intro - Credit for Quest 8"] = {
326436,
},
["Terremoto de pecados"] = {
326438,
326440,
326441,
},
["[DNT] Athanos Periodic Heal"] = {
326439,
},
["Ping Stoneborn [DNT]"] = {
326442,
},
["Cancel Followers [DNT]"] = {
326443,
},
["Quitando cuidadosamente"] = {
326445,
},
["Potenciar lazo"] = {
326446,
326462,
326647,
},
["Tajo animado"] = {
326447,
},
["Tomar porción"] = {
326449,
},
["Bestias leales"] = {
326450,
},
["Animar pecado"] = {
326451,
326452,
},
["Arrojar corona"] = {
326457,
326458,
},
["Singularidad oscurecida"] = {
326461,
326465,
326472,
326473,
},
["Impacto subterráneo"] = {
326463,
326530,
},
["Púa subterránea"] = {
326464,
326575,
},
["Tormento: Calor almaforjado"] = {
326469,
},
["[DNT] Carry Jello Mold"] = {
326471,
},
["Furia de las sombras"] = {
326475,
},
["[DNT] DO NOT USE, REUSE ME"] = {
326476,
},
["[DNT] Holding Shard"] = {
326477,
},
["Invocar objeto reciclable"] = {
326481,
},
["Recoger objeto reciclable"] = {
326485,
326487,
},
["[DNT] Quest Accept"] = {
326492,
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
["[DNT] Quest Complete"] = {
326493,
332579,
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
["Orbe extraño"] = {
326494,
326496,
326497,
329252,
},
["Objeto reciclable"] = {
326495,
},
["Teletransporte a Oribos"] = {
326498,
326524,
329260,
329263,
329264,
339944,
347650,
347652,
347657,
347661,
359602,
},
["Llave usada"] = {
326499,
326500,
326501,
329245,
329247,
329253,
},
["Lazo incompleto"] = {
326503,
326534,
326557,
326561,
326564,
},
["Bufas serradas"] = {
326504,
326939,
},
["[DNT] Generic - Kyrian Nova"] = {
326505,
},
["Steward Spawn VFX [DNT]"] = {
326506,
},
["Arte de forjacarne ingenioso"] = {
326507,
326866,
},
["Arsenal de Heirmir: Colgante voraz"] = {
326509,
326946,
},
["Arsenal de Heirmir: Apisonadora sangrienta"] = {
326511,
327158,
327159,
},
["Espuelas runaforjadas"] = {
326512,
327852,
},
["Cartera de la oseadora"] = {
326513,
},
["Ensueños fraguanatos"] = {
326514,
327140,
327654,
327676,
327677,
328225,
347831,
348272,
348303,
348304,
},
["[DNT] Anima Hands"] = {
326515,
},
["Llamar a Coqui"] = {
326517,
326525,
},
["[DNT] Chosen Steward"] = {
326519,
326522,
326535,
},
["Habilidad insignia"] = {
326526,
},
["[DNT] Maintain Summon: Pelagos"] = {
326528,
},
["EotJ: Add Points (1500)"] = {
326533,
},
["[DNT] Teleport Up"] = {
326537,
334706,
359064,
366349,
400306,
},
["[DNT] Teleport Down"] = {
326539,
334705,
359063,
},
["Drinking Tea (Sitting Chair) [DNT]"] = {
326541,
},
["[DNT] Bell Missile 01"] = {
326543,
},
["[DNT] Vesiphone Channel"] = {
326545,
},
["Temp Cutscene"] = {
326547,
326550,
},
["[DNT] Bell Missile 02"] = {
326548,
},
["[DNT] Bell Missile 03"] = {
326549,
},
["Vuela al Templo del Valor"] = {
326551,
},
["Tono tranquilizador"] = {
326552,
326555,
},
["Invocar a la cuidadora de huevos Leh'go"] = {
326554,
},
["Fatalidad ardiente"] = {
326563,
326580,
},
["Play RTC: Maldraxxus Attack"] = {
326566,
326567,
},
["[DNT] Ping: Anduin/Sylvanas Scene"] = {
326569,
},
["Armamentos enlazados al alma"] = {
326570,
},
["Teletransporte a la plataforma superior"] = {
326571,
326587,
},
["Arsenal de Heirmir: Gema con tuétano"] = {
326572,
347690,
},
["testevent (DNT)"] = {
326573,
},
["Liberar sombra inmortal"] = {
326576,
326577,
},
["Embajador de Torghast"] = {
326579,
},
["Aluvión carmesí"] = {
326583,
326584,
326586,
341473,
341474,
341475,
},
["[DNT] Fix Beacon"] = {
326585,
},
["Tormenta helada"] = {
326588,
326589,
},
["Reparando faro"] = {
326594,
},
["[DNT] Beacon Working"] = {
326595,
},
["Ojo del Carcelero:|CFFff2020 +1000 |R"] = {
326596,
},
["Activando faro"] = {
326598,
326600,
326612,
},
["Probar |CFF1eff00estigia|R"] = {
326601,
},
["Dardos de caparazón"] = {
326602,
326606,
326610,
},
["Misil de Ataques rápidos"] = {
326603,
326621,
326622,
},
["[DNT] Credit: Mawforged Lock Opened"] = {
326604,
},
["[DNT] Activating Beacon"] = {
326605,
},
["[DNT] Chained Anims"] = {
326608,
},
["Espada de guerra"] = {
326609,
},
["[DNT] Credit: Right Lock Opened"] = {
326611,
326614,
},
["[DNT] Credit: Left Lock Opened"] = {
326615,
326616,
},
["Robar recuerdos"] = {
326619,
326633,
},
["Golpe segador"] = {
326623,
},
["Riding Choppy Booster Mk 5 (DNT)"] = {
326624,
326625,
},
["[DNT] Summon Anduin"] = {
326627,
326628,
327520,
429611,
},
["Venas pétreas"] = {
326632,
326636,
},
["Summon Cork Fizzlepop (DNT)"] = {
326634,
},
["Summon Cork (DNT)"] = {
326635,
},
["Salto letal"] = {
326641,
326642,
326644,
1233459,
1270557,
1270560,
},
["[DNT] Ping: Shackled Soul"] = {
326649,
},
["Ánima reclamada"] = {
326655,
},
["Arrullo de Indri"] = {
326656,
326662,
},
["Arrebato piadoso"] = {
326657,
},
["Piedad"] = {
326658,
443126,
1246802,
},
["Barrera espantosa"] = {
326661,
},
["Potenciamiento kyriano"] = {
326663,
},
["Salpicadura verde"] = {
326671,
},
["[DNT] Well 1 Cosmetic Fighters"] = {
326673,
},
["Cosmetic Sin Chanel"] = {
326676,
},
["Grito del Gran maestro"] = {
326682,
},
["Forzar evento genial en el juego"] = {
326685,
},
["Lanza sagrada"] = {
326686,
440220,
440491,
452207,
452243,
},
["Carga del pecado"] = {
326693,
326699,
326700,
338569,
},
["Corte rajador"] = {
326694,
},
["[DNT] Break Will"] = {
326695,
334881,
},
["[DNT] Scary Pose"] = {
326702,
},
["Nerf The Drust [DNT]"] = {
326704,
},
["Poderío de envidia"] = {
326706,
326708,
326709,
326714,
326715,
326719,
342472,
},
["Dolor purificador"] = {
326707,
326797,
326798,
327040,
337785,
},
["Portador de orbe"] = {
326711,
},
["Vehicle Aura"] = {
326720,
346154,
350341,
},
["Tromba envidiosa"] = {
326721,
326722,
326723,
326781,
},
["[DNT] Ping: Tremaculum Portal Found"] = {
326724,
},
["Teletransporte de Dormir"] = {
326728,
},
["Esparciendo polen"] = {
326729,
},
["Manos sanadoras"] = {
326734,
},
["Favor del ritualista"] = {
326735,
},
["Favor de la multitud"] = {
326736,
326738,
326740,
},
["Favor del juraespadas"] = {
326737,
},
["Favor del ensamblaje"] = {
326739,
},
["Hojarruna de Kein"] = {
326741,
},
["Bolsa de criaturas reptantes"] = {
326750,
326751,
326752,
326753,
326754,
326755,
326762,
},
["Pegote tenebroso"] = {
326763,
},
["[DNT] Test Spell TJS"] = {
326765,
},
["Kill Credit: Slimed Player"] = {
326766,
},
["PvP World Quest Kill Tracker"] = {
326767,
},
["Door of Shadows Cosmetic Dissolve In (Infinite Wave Creature)"] = {
326768,
},
["Vigía de piedra"] = {
326771,
1235808,
1235809,
1237660,
1237670,
},
["Druidas espirituales en movimiento"] = {
326772,
},
["Cancelar druidas espirituales en movimiento"] = {
326773,
},
["Fogata"] = {
326774,
327922,
},
["[DNT] Summon Theonara"] = {
326779,
},
["Calidez persistente"] = {
326786,
},
["Cosmetic - ChannelCastOmni (Revendreth Anima + Devourer Magic)"] = {
326789,
},
["Recarga radiante"] = {
326790,
},
["Disparar con arco al objetivo"] = {
326800,
},
["Runa de desangramiento"] = {
326801,
326805,
326808,
333114,
},
["[DNT] Well 2 Cosmetic Fighters"] = {
326803,
},
["Eco de pecado"] = {
326807,
326810,
},
["[DNT] Negative Ping"] = {
326811,
387750,
},
["Cosmetic Illusion Behavior"] = {
326812,
},
["Armamentos kyrianos"] = {
326813,
},
["Armamentos maldraxxi"] = {
326814,
},
["Armamentos feéricos"] = {
326815,
},
["Armamentos venthyrianos"] = {
326816,
},
["Tejido de arboleda feérico intrincado"] = {
326818,
},
["Defensor kyriano venerable"] = {
326819,
},
["Filohueso maldraxxi legendario"] = {
326820,
},
["Reliquia venthyriana antigua"] = {
326821,
},
["Presencia imponente"] = {
326825,
326826,
448843,
},
["Ataduras siniestras"] = {
326827,
326831,
346537,
346538,
},
["[DNT] Play RTC: Meet the Archon"] = {
326828,
},
["Endurecimiento de caparazón"] = {
326830,
},
["Sumisión a la duda"] = {
326834,
328441,
334039,
},
["Tajo cruel"] = {
326835,
},
["Maldición de supresión"] = {
326836,
},
["Soltar llave"] = {
326839,
326841,
326842,
326843,
326844,
326845,
329250,
329251,
},
["Dispersar pecado"] = {
326846,
326847,
},
["Cría obstructora"] = {
326848,
},
["Pecado dispersado"] = {
326849,
},
["Precio de sangre"] = {
326851,
326857,
326858,
326988,
326994,
327373,
327436,
328527,
328842,
339188,
339196,
},
["Baluarte ruinoso"] = {
326853,
326863,
},
["Teleport - Sinfall"] = {
326854,
},
["Runa antihechizos"] = {
326855,
326864,
326867,
333115,
356337,
},
["Invocación: Transporte a Caída del Pecado"] = {
326856,
},
["Mantener invocación: Transporte de Caída del Pecado"] = {
326859,
},
["Orden caída"] = {
326860,
327001,
327004,
327005,
327006,
328284,
329434,
330905,
335684,
339482,
347826,
},
["Cosmetic Ready2HL Aura"] = {
326862,
},
["TEST - Generic Bunny Spawn Aura (DNT)"] = {
326865,
},
["Sin escapatoria: Usa el vehículo del maestro Foreski"] = {
326870,
},
["Perturbación orgánica repentina"] = {
326871,
},
["Tentáculo de baba"] = {
326872,
326873,
329667,
329673,
},
["Mordidas en el tobillo"] = {
326874,
326875,
326878,
326879,
326922,
},
["Tobillos destrozados"] = {
326876,
},
["Kirin resplandezuña"] = {
326877,
},
["Montura de Kirin resplandezuña"] = {
326880,
},
["Montura de acechador vulpino"] = {
326882,
},
["Montura de lerión"] = {
326883,
},
["Acechador vulpino"] = {
326884,
},
["Lerión"] = {
326885,
},
["Velocidad elusiva"] = {
326886,
},
["Vuelo salvaje"] = {
326887,
},
["La influencia del carcelero"] = {
326894,
328048,
347790,
},
["Absorber venthyr muertos"] = {
326895,
},
["[DNT] Ward Activated"] = {
326896,
344379,
},
["[DNT] Ping: By and Down Started"] = {
326897,
},
["Ilusión de niebla gloriosa"] = {
326898,
},
["Brazo rígido"] = {
326900,
326901,
},
["[DNT] Kleia is Near"] = {
326902,
},
["Envolturas cubiertas de ánima"] = {
326903,
},
["[DNT] Pelagos is Near"] = {
326907,
},
["Cosmetic Devourer Rift"] = {
326908,
365313,
},
["Runa de histeria"] = {
326911,
326913,
326918,
333113,
},
["Focalización restringida"] = {
326912,
355426,
},
["Absorber guardias venthyr"] = {
326916,
},
["[DNT] Conversation: Assist Helene"] = {
326917,
},
["[DNT] Movement Force Cancel"] = {
326919,
},
["Cosmetic - Stealth Ready1H Breakable (Out of Combat)"] = {
326921,
},
["Devourer Absorb VFX Review"] = {
326927,
},
["[DNT] Broken Ground"] = {
326928,
},
["[DNT] Canoe"] = {
326929,
},
["Missile: Summon Manifestation - Darkhaven [DNT]"] = {
326931,
},
["[DNT] Cookfire"] = {
326932,
},
["Detectar invis"] = {
326934,
},
["[DNT] Big Drum"] = {
326935,
},
["Chains [DNT]"] = {
326936,
},
["Ataque de tres filos"] = {
326941,
326947,
326949,
326954,
326978,
326981,
327025,
327038,
327054,
327156,
327212,
},
["[DNT] Helya's Tentacles"] = {
326942,
326943,
},
["[DNT] Baby Tauren"] = {
326944,
},
["Brujería ardiente"] = {
326952,
},
["Start Private TH Conversation"] = {
326955,
326957,
},
["[DNT] Ping Pelagos"] = {
326956,
336058,
367660,
},
["Cosmetic Writing w/ Quill"] = {
326962,
},
["Invocar gladiador arrasador"] = {
326963,
},
["Injured Ally - Kill Credit"] = {
326964,
},
["Atadura necrótica"] = {
326965,
},
["Injured Ally - Credit Aura"] = {
326966,
},
["Cerrar puerta"] = {
326976,
},
["Runa de sed insaciable"] = {
326977,
326984,
},
["Cosmetic - Eat/Drink (Trigger Emote)"] = {
326985,
},
["Knockback Test"] = {
326986,
},
["Holding Chisel + Slime Work (Sitting)"] = {
326989,
},
["Absolviendo a Keltesh"] = {
326990,
},
["Aro espinoso"] = {
326991,
338388,
338389,
},
["Periodic: Cast Missile  [DNT]"] = {
326992,
},
["Summon Manifestation - Darkhaven[DNT]"] = {
326995,
},
["Invocar moco miscible"] = {
326996,
},
["Abom Rider - Anim Overrides"] = {
326998,
},
["Llamar a Atrapamoscas"] = {
327002,
327003,
},
["Cosmetic - Eat Breakable (Orc Steak)"] = {
327010,
},
["Cosmetic Anima Drain (Venthyr Target)"] = {
327011,
},
["Cosmetic Anima Drain (Ghoul Target)"] = {
327015,
},
["Flecha de ayuda de Torghast"] = {
327017,
},
["Depraved Harvest [DNT]"] = {
327018,
},
["Potenciamiento afín"] = {
327022,
327139,
338411,
338525,
344991,
},
["Aluvión de picotazos"] = {
327023,
327024,
},
["Desplazo"] = {
327029,
},
["Motivación instantánea"] = {
327030,
},
["Credit - Participated in Atonement Ritual [DNT]"] = {
327031,
},
["Invocar ritual"] = {
327032,
},
["Protección afín"] = {
327037,
},
["[DNT] Clear Tracking Quests"] = {
327043,
327045,
327046,
398640,
417004,
422471,
},
["Confluencia de ánima despojada"] = {
327048,
},
["Larva de gusano de seda de lecho"] = {
327049,
},
["Blindaje de la eternidad despojado"] = {
327050,
},
["Resonador arcóntico despojado"] = {
327051,
},
["[DNT] Eridia's Hammer"] = {
327053,
},
["Gormulino de lecho"] = {
327060,
},
["Gema con tuétano cargando"] = {
327066,
},
["Mejora de gema con tuétano"] = {
327069,
},
["Enfoque afín"] = {
327071,
327148,
327149,
},
["Gema opaca"] = {
327073,
},
["Runecarver Backstory Converstation (DNT)"] = {
327074,
},
["Bocado limoso"] = {
327076,
327077,
327305,
327311,
327589,
327590,
327591,
327593,
327594,
327595,
339213,
339214,
339215,
339216,
345681,
345689,
346107,
},
["Runa del apocalipsis"] = {
327082,
327087,
333116,
},
["El sueño de la sombra"] = {
327083,
},
["Fuera del sueño"] = {
327084,
},
["Restaurar ensamblaje"] = {
327090,
329065,
329066,
},
["Refuerzos abominables"] = {
327091,
331389,
},
["Credit - Questioned Soul of Keltesh [DNT]"] = {
327094,
},
["Bwonsamdi"] = {
327103,
327117,
327742,
327743,
327744,
327745,
327747,
327756,
327862,
329919,
329938,
331583,
334097,
334101,
334552,
334628,
334635,
334744,
},
["Pisotón de línea feérica"] = {
327104,
327195,
327257,
327264,
327276,
329481,
329578,
329604,
331840,
337436,
345727,
347480,
440169,
440196,
},
["Repele a Kaal pt. 1"] = {
327106,
},
["Repele a Kaal pt. 2"] = {
327109,
},
["Repele a Kaal pt. 0"] = {
327111,
},
["Templado por el fuego"] = {
327112,
},
["En el Sueño"] = {
327113,
},
["Manifestación embotellada"] = {
327114,
327120,
328087,
},
["Cancel Tempered by Fire Aura"] = {
327115,
},
["[DNT] Force Demon Creator to Summon Enemy"] = {
327118,
},
["[DNT] Summon Enemy"] = {
327119,
},
["[DNT] Fly Wounded"] = {
327121,
},
["[DEBUG] Add Sin Stack"] = {
327124,
},
["[DEBUG] Remove Sin Stack"] = {
327126,
},
["Reparar carne"] = {
327127,
327130,
327134,
327884,
},
["Sabriel la rajahuesos"] = {
327136,
},
["[DNT] Corrupted Bell"] = {
327141,
327142,
327143,
},
["Capa de base de fauces"] = {
327150,
},
["[DNT] Talking Heads 01B"] = {
327152,
},
["Apisonadoras sangrientas satisfechas"] = {
327160,
},
["Start Private Conversation"] = {
327165,
},
["Atrapando sueños"] = {
327166,
},
["Primer enemigo asesinado"] = {
327167,
},
["Ping Overburdened Soul [DNT]"] = {
327168,
},
["[DNT] Ping Controller"] = {
327170,
473479,
1216752,
},
["[DNT] Kill Credit: All Burdens"] = {
327174,
},
["[DNT] Kill Credit: Fragment"] = {
327175,
},
["Volar a jefe 1"] = {
327176,
345725,
},
["Reparación de espejo"] = {
327180,
},
["Volar al comienzo"] = {
327181,
},
["Amenaza de espora putrefacta"] = {
327182,
327254,
},
["Volar a jefe 3"] = {
327183,
327184,
},
["Monstruoso"] = {
327187,
},
["Create Fractured Anima Crystal [DNT]"] = {
327190,
},
["Tótem"] = {
327191,
},
["Emote Work"] = {
327198,
},
["UI: Miserable [DNT]"] = {
327199,
},
["UI: Uncomfortable [DNT]"] = {
327200,
},
["UI: Happy [DNT]"] = {
327201,
},
["UI: Elated [DNT]"] = {
327202,
},
["Llamar a Atticus"] = {
327203,
327204,
},
["[DNT] Scene: Jailer Intro"] = {
327205,
327206,
},
["[DNT] Carry Baine"] = {
327208,
},
["[DNT] Credit: Anduin Defended"] = {
327213,
},
["Ambiente: desordenado"] = {
327214,
},
["Ambiente: limpio"] = {
327215,
},
["Ambiente: seguro"] = {
327216,
},
["Ambiente: peligroso"] = {
327217,
},
["Ambiente: modesto"] = {
327218,
},
["Ambiente: lujoso"] = {
327219,
},
["Ambiente: emocionante"] = {
327220,
},
["Ambiente: relajante"] = {
327221,
},
["Ambiente: casual"] = {
327222,
},
["Ambiente: formal"] = {
327223,
},
["Lua Table Test"] = {
327226,
},
["Orden: Devastar"] = {
327227,
},
["Eructo de plaga"] = {
327233,
327234,
327235,
327236,
327237,
327238,
327239,
327272,
},
["Destrozaespina"] = {
327240,
},
["[DNT] Cinematic Scale"] = {
327244,
},
["Vincular"] = {
327245,
327496,
346950,
363983,
367575,
367576,
367577,
367578,
377710,
377711,
377713,
378854,
378855,
},
["Carga de ánima"] = {
327246,
327247,
327248,
327249,
327251,
327252,
327253,
339806,
350636,
350913,
},
["Volar a jefe 4"] = {
327250,
327265,
327266,
327268,
327269,
327281,
327283,
},
["Marca de penitencia"] = {
327255,
338950,
},
["Ventilar ánima"] = {
327256,
},
["Arrojar gormulino"] = {
327259,
339634,
346010,
},
["Impactar gormulino"] = {
327260,
339635,
},
["Ride Gryphon Confirm (DNT)"] = {
327261,
},
["Explosión de ánima cargada"] = {
327262,
},
["Trampa de ánima"] = {
327271,
327287,
327295,
327322,
327621,
327622,
},
["Redirección elemental"] = {
327273,
327277,
327282,
},
["Frente frío"] = {
327284,
327327,
327330,
382110,
382113,
382114,
413275,
413292,
436573,
436574,
436575,
436577,
451989,
1316445,
1316446,
1316447,
},
["Salto derecho"] = {
327285,
327286,
327288,
327290,
327292,
327293,
},
["1500 de estigia"] = {
327289,
},
["[DNT] Toss Gormling"] = {
327291,
336070,
},
["Discover: VIP 16 [DNT]"] = {
327297,
},
["Select: VIP 16 [DNT]"] = {
327298,
},
["Confirmación: Cefalopétreo"] = {
327299,
},
["Unselect: VIP 16 [DNT]"] = {
327300,
},
["Select: VIP 17 [DNT]"] = {
327301,
},
["Discover: VIP 17 [DNT]"] = {
327302,
},
["Confirmación: VIP 17"] = {
327303,
},
["Unselect: VIP 17 [DNT]"] = {
327304,
},
["Select: VIP 18 [DNT]"] = {
327306,
},
["Discover: VIP 18 [DNT]"] = {
327307,
},
["Confirmación: VIP 18"] = {
327308,
},
["Unselect: VIP 18 [DNT]"] = {
327309,
},
["Select: VIP 19 [DNT]"] = {
327310,
},
["Discover: VIP 19 [DNT]"] = {
327312,
},
["Confirmación: VIP 19"] = {
327313,
},
["Unselect: VIP 19 [DNT]"] = {
327314,
},
["Select: VIP 20 [DNT]"] = {
327316,
},
["Discover: VIP 20 [DNT]"] = {
327317,
},
["Confirmación: VIP 20"] = {
327318,
},
["Unselect: VIP 20 [DNT]"] = {
327319,
},
["[DNT] Forsworn Avoidance"] = {
327323,
327324,
},
["Aluvión de escarcha"] = {
327325,
327326,
327338,
},
["[DNT] Picking Up"] = {
327328,
},
["Empapado de ánima"] = {
327329,
},
["Arma imbuida"] = {
327331,
},
["[DNT] Can Pick Up Gormling"] = {
327335,
},
["Invocar gormulino de regreso"] = {
327337,
339636,
346011,
},
["Desordenado"] = {
327339,
327446,
385511,
},
["Limpio"] = {
327340,
327447,
},
["Seguro"] = {
327341,
327448,
},
["Peligroso"] = {
327342,
327449,
},
["Modesto"] = {
327343,
327450,
},
["Lujoso"] = {
327344,
327451,
},
["¡Perseguir!"] = {
327345,
327350,
327423,
},
["Divertido"] = {
327346,
327452,
},
["Relajante"] = {
327347,
327453,
336502,
},
["Casual"] = {
327348,
327454,
},
["Formal"] = {
327349,
327455,
335870,
},
["Distorsión cronológica"] = {
327351,
327355,
386539,
386540,
390627,
},
["Lirón Ecila"] = {
327352,
423852,
},
["Agarre primitivo"] = {
327353,
327359,
327418,
327555,
335033,
344378,
344380,
344397,
344399,
344416,
},
["Invocar can cadavérico"] = {
327360,
333524,
},
["[DNT] Splints"] = {
327362,
},
["Antorcha de humildad"] = {
327363,
},
["Orden disciplinaria"] = {
327365,
327371,
},
["Disciplinary Command - Frost Aura (DNT)"] = {
327366,
},
["Gorrorrojo comestible"] = {
327367,
},
["Disciplinary Command - Fire Aura (DNT)"] = {
327368,
},
["Disciplinary Command - Arcane Aura (DNT)"] = {
327369,
},
["Trinary Efflux"] = {
327372,
},
["Star Shower"] = {
327374,
},
["Chase the Sun"] = {
327376,
},
["Dark Star"] = {
327377,
},
["Steel Leaves"] = {
327378,
},
["Ethereal Shape"] = {
327379,
},
["Personal Growth"] = {
327380,
},
["Master of Shapes"] = {
327381,
},
["Continuing Stampede"] = {
327382,
},
["Controlled Affinity"] = {
327383,
},
["High Winds"] = {
327384,
},
["Vientos de plaga"] = {
327391,
327392,
327394,
327395,
327398,
327431,
327543,
329964,
329966,
},
["Agonía compartida"] = {
327399,
327400,
327401,
327402,
328763,
1259825,
1272038,
1273338,
},
["Garrasacre colosal"] = {
327405,
},
["Infusión de mojo"] = {
327406,
335032,
},
["Araña de guerra sañosa"] = {
327407,
327408,
},
["Sigilo vinculante"] = {
327409,
},
["Sphere of Displacement Cosmetics"] = {
327410,
},
["Trotadimensiones"] = {
327412,
},
["Puño rebelde"] = {
327413,
},
["Erradicar duda"] = {
327417,
},
["Te lo advertimos..."] = {
327421,
},
["Gracia del desolado"] = {
327425,
},
["Dominio arrasado"] = {
327426,
327427,
},
["Viajar a Ardenweald"] = {
327428,
},
["Toque de las Fauces"] = {
327430,
327433,
},
["Ping Tirnenn Greeter"] = {
327434,
},
["Hojas que caen"] = {
327435,
328768,
},
["[DNT] Ping Paragon"] = {
327445,
},
["Salpicadura de pegote"] = {
327459,
},
["[DNT] Instructor Ping"] = {
327460,
},
["Ánima turbulenta"] = {
327462,
327464,
},
["Estado de plaga"] = {
327466,
},
["Brote de ánima"] = {
327476,
},
["Cosmetic Sleep State"] = {
327477,
},
["Plague Cosmetic"] = {
327484,
},
["Colección de runas"] = {
327486,
},
["Canal de plaga"] = {
327487,
},
["Sumon Area Trigger"] = {
327488,
},
["Potencial expandido"] = {
327489,
327495,
},
["Slimed Cosmetic"] = {
327490,
327494,
328964,
},
["Fragmentos glaciales"] = {
327492,
327498,
},
["Embestida evasiva"] = {
327497,
327503,
327610,
},
["\"Welcome to Ardenweald\" Conversation"] = {
327500,
},
["[DNT] Uther Callout"] = {
327502,
},
["Torbellino nocturno"] = {
327507,
327530,
327533,
},
["Grilletes emplumados"] = {
327513,
},
["Aguijonero de pantano"] = {
327515,
},
["[DNT] Cauldron Escort"] = {
327522,
328597,
},
["Portal a Bastión"] = {
327523,
329932,
462556,
},
["Inmunidad al daño"] = {
327526,
1297619,
},
["Burbuja de jaula de negociante"] = {
327529,
},
["Invocar polilla"] = {
327534,
},
["9.0 Ardenweald - Garden - Deity - Generic - Thank you"] = {
327535,
},
["Rezo glorioso"] = {
327536,
327562,
327563,
},
["Astillas etéreas"] = {
327541,
},
["Peligrosamente sospechoso"] = {
327542,
},
["Slime Tentacle Cosmetic"] = {
327544,
327545,
327546,
327547,
},
["Llamar a Marz"] = {
327556,
327557,
},
["Baya Lunar en movimiento"] = {
327558,
},
["Cancel Moonberry on the Move"] = {
327559,
},
["Baya Lunar seguida"] = {
327560,
},
["Play Movie - Teleport"] = {
327570,
},
["Beam Hand Left"] = {
327572,
},
["Viga de jaula de negociante"] = {
327573,
},
["Ping Guards"] = {
327575,
327576,
},
["[DNT] Play RTC: Soulbind with Kleia"] = {
327578,
},
["Beam Hand Right"] = {
327579,
},
["Llamar a Hervoria"] = {
327580,
331279,
351967,
},
["[DNT] Ping: DK Last Stand"] = {
327582,
},
["[DNT] Event: DK Last Stand"] = {
327583,
},
["Invocación: Dolor"] = {
327588,
},
["Quitar lirio nocturno"] = {
327592,
},
["Experimentando"] = {
327596,
},
["Escala de modificación +25%"] = {
327601,
},
["Impeding Brood Spell Visuals"] = {
327602,
},
["Vals de sangre"] = {
327615,
327616,
327619,
327721,
327722,
327723,
327724,
327725,
327726,
327727,
327728,
342848,
342852,
342853,
346800,
346824,
346833,
346836,
},
["Kill Credit: Start Scenario [DNT]"] = {
327620,
},
["Aplastaalmas"] = {
327646,
},
["Conflicto interno"] = {
327647,
327648,
330776,
330777,
330778,
330779,
330799,
330879,
348411,
},
["Arrojar barril de peste"] = {
327650,
327739,
},
["Bienvenido a Ardenweald"] = {
327652,
},
["Arma infundida"] = {
327653,
},
["Infundir arma"] = {
327655,
327660,
327662,
},
["Guardianes feéricos"] = {
327661,
337439,
},
["Cancel Hjalmar (DNT)"] = {
327663,
},
["[DNT] Event: Shacklers Spawn"] = {
327673,
},
["Salva umbría"] = {
327675,
327683,
327692,
327693,
328033,
},
["Feeris guardián"] = {
327694,
},
["Invocar spriggan"] = {
327696,
328425,
},
["[DNT] Conversation"] = {
327698,
327717,
327718,
327719,
328001,
348149,
348150,
348151,
348152,
348153,
348154,
348155,
348156,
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
["Feeris iracundo"] = {
327703,
342132,
},
["Feeris benevolente"] = {
327710,
},
["Salto felino"] = {
327711,
467595,
},
["Diezmo excesivo"] = {
327713,
},
["[DNT] Conversation Cover"] = {
327716,
400778,
400795,
},
["Montar carruaje de Amparo Umbrío - Limpiar"] = {
327720,
},
["[DNT] Cosmetic Channel"] = {
327729,
327730,
327734,
343505,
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
["Ícono"] = {
327735,
327736,
327737,
327738,
},
["[DNT] Giggling"] = {
327746,
},
["[DNT] Summon Shackler 01"] = {
327748,
},
["[DNT] Summon Shackler 02"] = {
327749,
},
["[DNT] Summon Shackler 03"] = {
327750,
},
["[DNT] Summon Shackler 04"] = {
327751,
},
["[DNT] Summon Shacklers"] = {
327752,
},
["Trampa rompealmas"] = {
327753,
327754,
327755,
336575,
336579,
},
["Armamentos rompesperanzas"] = {
327758,
327759,
},
["Pozo de neutralización"] = {
327761,
327762,
327765,
348040,
356922,
361254,
},
["Decreto: Favor de la baronesa Vashj"] = {
327766,
},
["Decreto: Estima de la baronesa Vashj"] = {
327767,
},
["Canción del fin"] = {
327768,
},
["Decreto: Bendición de la baronesa Vashj"] = {
327769,
},
["Desgarro"] = {
327770,
359979,
359980,
359981,
362819,
391356,
410285,
410287,
1257617,
1257724,
1257913,
},
["Campanas disonantes"] = {
327775,
327794,
327801,
327802,
327805,
},
["Kill Credit: First Cave"] = {
327776,
},
["Kill Credit: Followed the Fairy"] = {
327777,
},
["Esfera vinculante"] = {
327778,
},
["Cazador nocturno"] = {
327779,
327796,
327804,
327810,
327815,
327849,
332213,
334873,
361742,
361743,
361744,
361745,
361746,
361783,
361785,
366161,
366162,
366163,
366164,
366174,
378766,
},
["Himno de destrucción"] = {
327780,
},
["UI: Very Happy [DNT]"] = {
327781,
},
["Determinación inquebrantable"] = {
327782,
327783,
327785,
329570,
},
["[DNT] Carry Maldraxxus Crate"] = {
327784,
},
["Guardia implacable"] = {
327787,
327788,
327828,
334842,
},
["[DNT] Ping: Soul Anchor"] = {
327791,
328610,
},
["Conversation Start"] = {
327792,
327833,
327834,
327835,
327836,
},
["Réquiem de ruina"] = {
327793,
},
["Urn Anims"] = {
327798,
},
["Urna potenciada"] = {
327803,
},
["Invocar a Corcho"] = {
327807,
327964,
},
["Vínculo enigmático"] = {
327809,
327816,
327817,
367321,
},
["Night Hunter"] = {
327813,
},
["Update Score [DNT]"] = {
327819,
},
["Kill Credit: Search For Clues"] = {
327822,
},
["Retoño de antárbol"] = {
327824,
},
["Descomposición de pimiento mortal"] = {
327825,
327829,
},
["Ramita rejuvenecedora"] = {
327831,
343656,
343657,
},
["Toque de la noche"] = {
327842,
361784,
},
["Favor de la baronesa Vashj"] = {
327847,
},
["Descartar basura"] = {
327848,
469258,
},
["Estima de la baronesa Vashj"] = {
327850,
},
["Bendición de la baronesa Vashj"] = {
327856,
},
["Cartera de saronita"] = {
327857,
330001,
},
["Tallando un círculo ritual"] = {
327859,
},
["[DNT] Activating"] = {
327866,
327871,
327896,
},
["Buscar en estos escombros"] = {
327867,
},
["Corcho Silbapum"] = {
327873,
343534,
},
["Pico de añublo"] = {
327878,
327882,
328029,
369254,
},
["[DNT] Kill Workshop Trash"] = {
327883,
},
["Erupción tormentosa"] = {
327885,
424174,
1236962,
1236964,
1236965,
1236973,
},
["Cosmética de Cristal de fantasmas"] = {
327886,
},
["Cristal de fantasmas"] = {
327887,
328133,
328171,
},
["Fervor de Bwonsamdi"] = {
327893,
331547,
},
["Machaque de saronita"] = {
327897,
},
["Inscripción completada"] = {
327898,
},
["Espíritus fugaces"] = {
327899,
340756,
340758,
},
["Pose dramática"] = {
327900,
},
["Invocar espíritu fugaz"] = {
327901,
},
["Fixate Cosmetics and Whisper"] = {
327903,
},
["Upgrade Catalyst To Epic (temp name)"] = {
327904,
},
["Vandalizar"] = {
327907,
327909,
352300,
352301,
400218,
414764,
414766,
},
["VIPs: First Greeting [DNT]"] = {
327908,
},
["Semilla de Ardenweald"] = {
327910,
342202,
347694,
347758,
347759,
},
["[DNT] Boss Emote at Self"] = {
327917,
327919,
327931,
413949,
413950,
433730,
434632,
450897,
454994,
454995,
473908,
473914,
1237027,
1271781,
1280278,
1280592,
1308899,
1308900,
1308901,
1308920,
1308921,
1312015,
},
["Anillo de sombra fantasmal"] = {
327920,
332039,
332074,
338978,
},
["Collar de sombra fantasmal"] = {
327921,
332040,
332075,
338977,
},
["Mefiles enredado"] = {
327923,
},
["Semilla de Bastión"] = {
327924,
},
["Trigger the Trap"] = {
327927,
327929,
346740,
},
["[DNT] Hold Chains"] = {
327933,
},
["Necrófago ceniciento"] = {
327936,
},
["Drenar coloso"] = {
327950,
327951,
},
["Guadaña"] = {
327953,
343616,
343617,
343619,
343620,
343621,
},
["Vial de ánima condensada"] = {
327955,
327956,
327957,
327958,
327961,
},
["Encantando"] = {
327963,
335988,
},
["Bell Tribute Tracking Aura 01"] = {
327966,
},
["Bendición de gracia purificada"] = {
327974,
},
["Bendición de poder purificada"] = {
327975,
},
["Bendición de fortaleza purificada"] = {
327976,
},
["Steward Cooldown Reset [DNT]"] = {
327978,
},
["[DNT] Ping Clones"] = {
327986,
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
["[DNT] Cancel Conversation 01"] = {
327987,
},
["[DNT] Cancel Conversation 02"] = {
327988,
},
["[DNT] Cancel Conversation 03"] = {
327989,
},
["Piel de corteza mejorada"] = {
327993,
},
["Elevación resonante"] = {
327994,
},
["Recuerdos incoherentes"] = {
327996,
},
["[DNT] Override Volatile Faction"] = {
327997,
},
["Mod velocidad 50%"] = {
327999,
},
["Lanzar esporas"] = {
328002,
342897,
},
["Transporta basura"] = {
328006,
},
["Missile: Summon Trash Pile [DNT]"] = {
328007,
},
["Summon Trash Pile [DNT]"] = {
328008,
},
["Dump Trash [DNT]"] = {
328009,
},
["Smelly Trash Visuals [DNT]"] = {
328011,
},
["Ataduras fúngicas"] = {
328012,
329917,
340635,
340636,
340637,
340639,
},
["Hongo repugnante"] = {
328013,
329918,
},
["Cría de pantano"] = {
328017,
},
["Carga de piojo sangriento"] = {
328018,
},
["Pozo de plaga"] = {
328019,
329001,
329240,
},
["Base de apestados"] = {
328020,
},
["Fuego lunar mejorado"] = {
328023,
},
["Crecimiento salvaje mejorado"] = {
328025,
},
["Carry Barrel, Blue Goo, Pour"] = {
328026,
},
["Carry Barrel, Blue Goo, With Kneeling"] = {
328027,
},
["Abrumado devorado"] = {
328028,
},
["Questioned Bela [DNT]"] = {
328030,
},
["Lanzar ánima"] = {
328034,
},
["Bombardeo de saronita"] = {
328038,
328039,
328040,
328043,
},
["Condition Aura"] = {
328044,
329045,
333934,
338281,
342029,
},
["\"Aid for the Forest\" Conversation"] = {
328045,
},
["Vainas en carreta"] = {
328049,
},
["[DNT] Teleport to Safe Loc"] = {
328052,
337273,
337279,
465544,
465691,
465797,
},
["Territorio abrasador"] = {
328054,
328055,
328056,
},
["Canalizar arma"] = {
328058,
328415,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 1h bag"] = {
328059,
},
["Furia plumífera"] = {
328062,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 4h bag"] = {
328063,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 8h bag"] = {
328064,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - weekly bag"] = {
328065,
},
["Kill Credit: Wagonmaster"] = {
328068,
},
["Arrebatar armadura"] = {
328069,
},
["Paseo de Twigin"] = {
328070,
},
["Mordedura insaciable"] = {
328072,
328084,
},
["Cancelar mantener vehículo"] = {
328073,
},
["Oribos Intro - Teleport to Arbiter's Room"] = {
328075,
},
["Oribos Intro - Teleport From Arbiter's Room"] = {
328076,
},
["Caída de los (in)dignos"] = {
328079,
328086,
328089,
328090,
328091,
328103,
329864,
329866,
346432,
346436,
},
["Disparo arrasador"] = {
328080,
},
["Explosión de muerte de alma"] = {
328092,
328822,
},
["Descarga de pestilencia"] = {
328094,
},
["Caída de los indignos"] = {
328096,
328098,
334015,
},
["Chufa"] = {
328097,
332649,
334756,
},
["Martillo de forja olvidado"] = {
328099,
328126,
328128,
328130,
328131,
345608,
},
["Hojarruna terminada"] = {
328115,
},
["Lanzamiento inverso de silla de montar 8"] = {
328121,
},
["Bendición de verano"] = {
328123,
328620,
337438,
388007,
388009,
448227,
},
["Piedra imperecedera"] = {
328124,
},
["Transformación volátil"] = {
328125,
},
["Carne de cañón para la llama"] = {
328127,
328606,
329554,
329621,
329622,
329625,
329626,
329627,
329633,
330846,
330874,
330910,
333483,
335934,
336862,
342357,
350570,
350631,
350644,
391429,
391430,
},
["Devolver cristales de fantasmas"] = {
328134,
},
["Influencia impresionante"] = {
328136,
},
["Visión invidente"] = {
328141,
328230,
},
["Raid Rot Object Cosmetics"] = {
328157,
},
["Lanzamiento inverso de silla de montar 1"] = {
328162,
330655,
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
["[DNT] Reset Ping Aura"] = {
328164,
387568,
},
["Mantener la distancia"] = {
328165,
328168,
328182,
},
["Flag Flight Points"] = {
328167,
328194,
328200,
328202,
328207,
328223,
328226,
328227,
328238,
328246,
328247,
328249,
328255,
328267,
328356,
328358,
328359,
328361,
328364,
328366,
328371,
328373,
328375,
328376,
328379,
328381,
328384,
328385,
328386,
328387,
328388,
328419,
328420,
328426,
328428,
328449,
328455,
328459,
328460,
328469,
328478,
344387,
344390,
},
["[DNT] Player Tier Choice: Boss 1"] = {
328169,
},
["[DNT] Scene: Maw Exit"] = {
328172,
328173,
},
["Fungitormenta"] = {
328176,
328177,
330422,
330423,
340480,
340481,
340492,
340633,
340634,
461446,
461447,
},
["Frío inclemente"] = {
328179,
328181,
},
["Infección paralizante"] = {
328180,
},
["Describir estado"] = {
328183,
328184,
328185,
328186,
328187,
328188,
328189,
},
["Sargento Krashj"] = {
328191,
},
["Cuerno de terrorciélago ahuecado"] = {
328192,
},
["Cancelar a Chufa"] = {
328199,
},
["Martillo del vencedor"] = {
328204,
335939,
375884,
},
["[DNT] Ping Xandria to Fly Up in Separation Chamber"] = {
328208,
},
["[DNT] Begin Sin'dane Convo"] = {
328209,
},
["Hielo navaja"] = {
328211,
328212,
},
["9.0 Ardenweald - Garden - Tutorial - Harvest Pod Kill Credit"] = {
328213,
},
["Clarín de ébano"] = {
328215,
328216,
328218,
328221,
328224,
},
["Kill Credit: Master Sha'lor"] = {
328228,
},
["Chisel Stone [DNT]"] = {
328229,
},
["Espíritus salvajes"] = {
328231,
328757,
328837,
337434,
},
["Standing Portal Visual A"] = {
328232,
},
["9.0 Oribos Intro - Activate Bastion Gate - Credit - CWM"] = {
328234,
},
["Grounded Portal Visual A"] = {
328235,
},
["Trigger Portal Cosmetics A"] = {
328237,
},
["Herramientas de dragador"] = {
328241,
},
["[PH] Potency Conduit - Class - Spec - Potency Trait 1"] = {
328242,
},
["Rubí arrasador"] = {
328254,
335540,
},
["Pasado, pisado"] = {
328257,
328868,
328900,
},
["Siempre para adelante"] = {
328258,
328925,
328926,
},
["[DNT] Set World State: Tier 1"] = {
328259,
},
["Mantra de enfoque"] = {
328261,
328738,
},
["Vestimentas purificadas"] = {
328263,
},
["Lazo de amistad"] = {
328265,
458791,
},
["Meditación de combate"] = {
328266,
328908,
328913,
328917,
345861,
},
["[DNT] Set World State: Tier 2"] = {
328268,
},
["[DNT] Set World State: Tier 3"] = {
328269,
},
["[DNT] Set World State: Tier 4"] = {
328270,
},
["Marca salvaje"] = {
328275,
},
["Bendición de las estaciones"] = {
328278,
329720,
329722,
388014,
388015,
388017,
395355,
440338,
},
["Bendición de invierno"] = {
328281,
328506,
388011,
388012,
432602,
},
["Bendición de primavera"] = {
328282,
388013,
},
["Esquive veloz"] = {
328286,
},
["Bendecir arma"] = {
328288,
328292,
328293,
},
["Arma bendecida"] = {
328289,
328290,
},
["Abominación kyriana"] = {
328294,
},
["Alivio superior"] = {
328295,
},
["[DNT] Maldracite Tracking Aura"] = {
328297,
},
["[DNT] Remove a Stack of Maldracite Tracking Aura"] = {
328298,
},
["[DNT] Maldracite Ping"] = {
328299,
},
["Restauración sagrada"] = {
328301,
},
["Lastimar"] = {
328302,
},
["Sepsis"] = {
328305,
328306,
337440,
347037,
385408,
394026,
440332,
1269128,
},
["Invocación de agujero de gusano A"] = {
328308,
},
["Wormhole A Area Trigger"] = {
328309,
},
["Wormhole B Area Trigger"] = {
328310,
},
["[DNT] Summon Gormling"] = {
328311,
},
["Invocación de agujero de gusano B"] = {
328312,
},
["Teletransporte de agujero de gusano A a B"] = {
328313,
},
["Teletransporte de agujero de gusano B a A"] = {
328315,
},
["Golpe de furia"] = {
328318,
456278,
1251952,
},
["Núcleo de goliat sobrecargado"] = {
328321,
},
["Descarga maléfica"] = {
328322,
},
["Recombobulación"] = {
328324,
362730,
362732,
},
["Jabalina sangrienta"] = {
328325,
328351,
328392,
328393,
328396,
},
["Araña sujetada"] = {
328326,
},
["Ánima vigorizante"] = {
328328,
},
["Scrubbing Wall (w/ brush + bubbles)"] = {
328329,
},
["Secretos oscuros"] = {
328332,
328336,
},
["Teletransporte sombrío a la arena"] = {
328333,
},
["Entrada abrasadora"] = {
328337,
345775,
},
["Llamar a venolmillo"] = {
328338,
328651,
},
["Venolmillo"] = {
328339,
402124,
1282281,
1282283,
1282287,
1291718,
1306635,
1306906,
},
["Venolmillos"] = {
328342,
328343,
},
["Círculo ritual"] = {
328346,
344211,
346453,
401445,
428052,
1259801,
},
["Coro del sádico"] = {
328348,
},
["Invocación: Krusher"] = {
328349,
},
["Mantener guardián: Krusher"] = {
328350,
},
["[DNT] Ping Krusher"] = {
328352,
},
["Update PZone Auras - Demon Creator - Long Range"] = {
328354,
},
["Invocación terminada"] = {
328355,
},
["Hora de irse"] = {
328357,
348445,
1218046,
},
["[DNT] Sylvanas Poof"] = {
328360,
},
["Invocar horror"] = {
328368,
},
["[DNT] Flag Quest: Jaina's Staff"] = {
328372,
},
["Perforavenenos"] = {
328380,
328394,
328395,
334900,
},
["Caparazón coagulado"] = {
328383,
},
["Intensificación de invocación"] = {
328389,
},
["Ánima descargada"] = {
328398,
328399,
328404,
328406,
},
["Sigilarias"] = {
328400,
328401,
328402,
},
["Sigilaria"] = {
328403,
},
["Maw Corpses (DNT)"] = {
328405,
},
["Summon Shandris Feathermoon (DNT)"] = {
328407,
328408,
},
["Carga apesadumbrada"] = {
328413,
},
["Cubierta de teletransporte de agujero de gusano A a B"] = {
328422,
},
["Cubierta de teletransporte de agujero de gusano B a A"] = {
328423,
},
["Ánima tocada por el pecado"] = {
328424,
328494,
},
["Forjando hojarruna"] = {
328427,
},
["Explosión de Baya Lunar"] = {
328430,
},
["Invocación: Hilamiedos"] = {
328433,
},
["Aura de intimidación"] = {
328435,
},
["Aturdido/Muerto permanente"] = {
328436,
},
["Ruptura dimensional"] = {
328437,
328448,
328468,
328545,
342310,
362612,
362613,
362614,
362615,
362721,
364670,
},
["[DNT] Teleport: Forlorn Respite"] = {
328439,
328440,
335263,
},
["Ahogado/Ahorcado permanente"] = {
328443,
},
["[DNT] Ping: Mouths of Madness Started"] = {
328444,
},
["Crescendo en auge"] = {
328450,
328451,
},
["Diminuendo"] = {
328452,
328458,
334811,
336420,
351733,
},
["Opresión"] = {
328453,
328454,
362617,
},
["Cadenas para levantar"] = {
328456,
},
["Ahogado/Empalado permanente"] = {
328457,
334963,
334965,
343650,
343651,
},
["Empalado/Aturdido permanente"] = {
328464,
},
["Zambullida empírea"] = {
328474,
328488,
},
["[DNT] Teleport LFG Dungeon: Path of Ascension"] = {
328476,
333914,
336473,
342278,
},
["Los ojos en el objetivo"] = {
328477,
328479,
},
["Danza macabra"] = {
328480,
328485,
328495,
328497,
328500,
330959,
331006,
344181,
347215,
347217,
382528,
393969,
1217068,
1221039,
1221040,
1318836,
1318837,
1318838,
1318840,
1318841,
1318844,
1318960,
1320875,
1320876,
1320877,
1327885,
1327886,
1327887,
1327896,
1327914,
1327928,
1327977,
1328561,
1328562,
1328563,
1328564,
1328566,
1328571,
1328941,
1328942,
1328943,
},
["[DNT] Ping: Tentacles Kill DKs"] = {
328481,
},
["[DNT] Ping: DK Death"] = {
328482,
},
["Kill Credit: Droman Krelnor"] = {
328484,
},
["Vapores vigorizantes"] = {
328490,
},
["Poma feeris"] = {
328491,
328499,
},
["Palabra sagrada superior: Santuario"] = {
328492,
328493,
},
["[DNT] Ping: Baine Recovers"] = {
328502,
},
["Recuerdos robados"] = {
328504,
},
["Festín de ánima"] = {
328505,
339886,
},
["Bendición del hablaoscuro"] = {
328507,
},
["Pintura de guerra vorkai"] = {
328508,
},
["Red onírica"] = {
328511,
328513,
},
["Susurrador gorm"] = {
328515,
},
["Invocar guardacaparazón"] = {
328516,
},
["[DNT] Revendreth Anima Cloud"] = {
328517,
},
["Gracia de la Arconte"] = {
328521,
331963,
331965,
332422,
332463,
332645,
347460,
},
["Habla resplandeciente"] = {
328522,
},
["Ofrecer piedra de pecados"] = {
328524,
},
["Ascensión divina"] = {
328530,
329541,
329543,
387560,
},
["Babosa siniestra"] = {
328543,
328558,
341864,
},
["Colisión de estatua"] = {
328551,
1237645,
},
["Invocar a la cruzada Renn"] = {
328552,
328554,
},
["Fuerzas de Mueh'zala"] = {
328560,
328594,
333057,
},
["Fase de emboscada"] = {
328561,
},
["Teletransporte: La Fortaleza del Amo"] = {
328562,
},
["Teletransporte: Exterior de Caída del Pecado"] = {
328563,
},
["Marcar a la cruzada Renn"] = {
328564,
328568,
},
["[DNT] Ping: Hidden Knives Complete"] = {
328565,
},
["Summon Quest Boss (DNT)"] = {
328569,
328570,
},
["Maw Explosion (DNT)"] = {
328571,
},
["Ráfaga abrasadora"] = {
328573,
328574,
329509,
329515,
329518,
345215,
394775,
394785,
},
["Shandris Ping (DNT)"] = {
328577,
},
["Restos humeantes"] = {
328578,
328579,
328600,
328658,
},
["Cleanup Area Triggers/Buffs"] = {
328581,
},
["Gloria kyriana"] = {
328582,
328587,
328588,
},
["Canalización de urisk"] = {
328589,
},
["Baile"] = {
328592,
333836,
343933,
},
["Chassé"] = {
328595,
333837,
343931,
},
["Hombros"] = {
328596,
333838,
343934,
},
["Restauración de poder"] = {
328602,
},
["Robo de vida del Pantano del fin"] = {
328603,
},
["Aprender Invocar auxiliar"] = {
328604,
},
["Conflicto imparable"] = {
328605,
},
["Group Conversation: Ambush 3 Exit [DNT]"] = {
328608,
},
["Tribute Tracking Aura 02"] = {
328609,
},
["Conversation: Boss Spawn [DNT]"] = {
328611,
},
["Conversation: Boss Death [DNT]"] = {
328612,
},
["Sarah test"] = {
328613,
},
["Group Conversation: Ambush Boss Exit [DNT]"] = {
328617,
},
["Conversation: Speed Up [DNT]"] = {
328618,
},
["Ping: Start Boss [DNT]"] = {
328619,
},
["Theotar Diary: Blocker Aura [DNT]"] = {
328621,
},
["Bendición de otoño"] = {
328622,
388010,
},
["Theotar Diary: Kind [DNT]"] = {
328623,
328676,
},
["Theotar Diary: Funny [DNT]"] = {
328624,
328677,
},
["Theotar Diary: Mean [DNT]"] = {
328625,
328675,
},
["Theotar Diary: Flirty [DNT]"] = {
328626,
328678,
},
["Theotar Diary: Serious [DNT]"] = {
328627,
328674,
},
["Theotar Diary: Read 01 [DNT]"] = {
328628,
},
["Theotar Diary: Read 02 [DNT]"] = {
328631,
},
["Theotar Diary: Read 03 [DNT]"] = {
328632,
},
["Theotar Diary: Read 04 [DNT]"] = {
328633,
},
["[DNT] Kill Credit: Teleport to Second Floor"] = {
328638,
},
["Poción para verter"] = {
328640,
328641,
},
["[DNT] Bors Death Ping"] = {
328642,
},
["[DNT] Bors Lich Ping"] = {
328643,
},
["[DNT] Becoming - To Lich or Not To Lich"] = {
328644,
},
["Invocar a Adrestes"] = {
328647,
},
["Shandris Linger (DNT)"] = {
328649,
},
["Reset Interaction [DNT]"] = {
328650,
},
["[DNT] Yar Ping"] = {
328652,
},
["Fijación ardiente"] = {
328654,
328655,
},
["Quest Invisibility 29 (DNT)"] = {
328656,
},
["Plumaje humeante"] = {
328659,
329470,
341254,
},
["Baba chorreante"] = {
328660,
328661,
472679,
},
["Cubierto de baba"] = {
328662,
378423,
379011,
410190,
410193,
462249,
},
["Helado"] = {
328664,
1219698,
},
["[DNT] Impact Gormling"] = {
328668,
},
["Rodar mejorado"] = {
328669,
},
["Provocación veloz"] = {
328670,
},
["Override Energy Bar Color + Energize (Orange)"] = {
328671,
},
["Theotar Diary: Clear All Writing Quests [DNT]"] = {
328672,
},
["9.0 Oribos intro - Activate Bastion Gate"] = {
328679,
},
["Tribute Tracking Aura 03"] = {
328681,
},
["Cancel Aura Points 0 @ Demon Creator [DNT]"] = {
328683,
357384,
},
["Iniciar ascenso"] = {
328700,
},
["Llevar bomba de Maldraxxus 9.0"] = {
328701,
},
["Escalera de enredaderas"] = {
328703,
328710,
},
["Escriba"] = {
328706,
328707,
328709,
},
["Traslación aniquiladora"] = {
328711,
328714,
328715,
328727,
328750,
},
["Reproducir RTC: Audiencia con la reina"] = {
328713,
328716,
},
["Domo de sombra antigua"] = {
328718,
},
["Danza mortal"] = {
328725,
356608,
},
["Loto oscuro"] = {
328726,
328728,
328729,
328740,
},
["Medallón del camino"] = {
328730,
},
["Ascuas de fénix"] = {
328731,
},
["Ritual aéreo"] = {
328734,
},
["Fragmento de radiancia"] = {
328735,
328737,
328753,
328754,
},
["Invocar un fénix"] = {
328739,
},
["Baraja de la Luna Negra: Indómito"] = {
328741,
},
["Bebiendo lentamente"] = {
328743,
},
["Reproducir RTC: Lazo de alma con Nadja"] = {
328744,
},
["AI Cast: Drink Tea [JDA]"] = {
328746,
},
["Kill Credit: Soulbind with Nadjia"] = {
328747,
},
["Reemplazo de animación"] = {
328749,
},
["[DNT] Placeholder: Glittering Falls"] = {
328751,
},
["Semblante repugnante"] = {
328756,
},
["Nivel de energía de bellota de ánima"] = {
328765,
},
["Absorción de ánima"] = {
328766,
328793,
339276,
},
["Instintos de supervivencia mejorados"] = {
328767,
},
["Credit: Speak with Moonberry"] = {
328771,
},
["Emboscada devoradora"] = {
328773,
},
["Amplificar maldición"] = {
328774,
},
["Sostener cuerda"] = {
328775,
},
["Canción de tejerred"] = {
328777,
328778,
328779,
328780,
328781,
328782,
},
["Cosmética de Filo de la aniquilación"] = {
328786,
},
["Llevar alma"] = {
328787,
330043,
},
["Arrojar alma"] = {
328788,
},
["[DNT] Teleport: Frozen Throne"] = {
328796,
},
["Fuerza de movimiento rompemundos"] = {
328798,
},
["9.0 Oribos intro - Activate Bastion Gate - Overseer"] = {
328800,
},
["Fuerza de movimiento de Filo de la aniquilación"] = {
328801,
},
["Anima Acorn 01 Empty (DNT)"] = {
328802,
},
["[DNT] Teleport to Middle"] = {
328804,
},
["[DNT] Teleport to Bottom"] = {
328805,
},
["Anima Acorn 01 Full  (DNT)"] = {
328812,
},
["Anima Acorn 02 Empty (DNT)"] = {
328814,
},
["Anima Acorn 02 Full (DNT)"] = {
328816,
},
["Anima Acorn 03 Empty (DNT)"] = {
328817,
},
["Anima Acorn 03 Full (DNT)"] = {
328818,
},
["Anima Acorn 04 Empty (DNT)"] = {
328819,
},
["Anima Acorn 04 Full (DNT)"] = {
328820,
},
["Anima Acorn 05 Empty (DNT)"] = {
328821,
},
["Anima Acorn 05 Full (DNT)"] = {
328823,
},
["Anima Acorn Determiner (DNT)"] = {
328824,
},
["[DNT] Bolvar Stand"] = {
328827,
},
["Ping - Demoralized Soldier"] = {
328828,
328838,
328922,
},
["Acorn Filled (DNT)"] = {
328829,
},
["[DNT] Dummy Interact Aura"] = {
328830,
},
["Danza de la segadora"] = {
328831,
328833,
},
["[DNT] Kill Credit: Chore"] = {
328834,
},
["[DNT] Ping Chore 01"] = {
328835,
},
["Presencia dominante"] = {
328839,
330545,
330546,
355228,
355231,
1253087,
1253098,
1305007,
1305008,
},
["Steward Hold Broom (NOT SWEEPING ANIM)"] = {
328841,
},
["[DNT] Cancel Channel Anima (Ritual Bones)"] = {
328843,
},
["Ira moribunda"] = {
328846,
},
["Pod Filled (DNT)"] = {
328849,
},
["[DNT] Cancel Revendreth Anima Beam"] = {
328850,
},
["[DNT] Anima Canister Ping"] = {
328851,
},
["Atado con hierro"] = {
328852,
},
["[DNT] Nightmare Mist"] = {
328855,
},
["Mordedura desangrante"] = {
328857,
328887,
328912,
328914,
328915,
},
["Despertar a Zayhad"] = {
328862,
328881,
331633,
},
["Cancelar Baya Lunar"] = {
328863,
},
["[DNT] Shard of Domination 01"] = {
328866,
359553,
},
["Lluvia de descargas oscuras"] = {
328869,
329401,
339911,
341390,
342160,
},
["Pecados acechantes"] = {
328873,
328875,
328879,
328884,
},
["[DNT] Shard of Domination 02"] = {
328874,
359554,
},
["[DNT] Shard of Domination 03"] = {
328876,
359555,
},
["[DNT] Shard of Domination 04"] = {
328877,
359556,
},
["Dormant -> Wake [DNT]"] = {
328883,
},
["Castigo supremo"] = {
328885,
328889,
328890,
328894,
332871,
},
["Teletransporte: Sin Fauces"] = {
328886,
},
["[DNT] Shard Base FX"] = {
328888,
359552,
},
["Hambre áurea"] = {
328891,
},
["[DNT] Shard of Domination Main"] = {
328892,
359557,
},
["Remornia"] = {
328895,
330871,
378018,
},
["[DNT] Domination Beam"] = {
328896,
},
["Ambición floreciente"] = {
328902,
},
["Enlazando"] = {
328903,
343059,
343070,
343076,
348587,
348588,
348595,
348596,
},
["Destruir maldraquita"] = {
328905,
},
["Resplandor envidiable"] = {
328906,
328981,
},
["[DEBUG] Teleport Downstairs"] = {
328907,
},
["Espada animada"] = {
328916,
},
["Summon Dreamweaver (DNT)"] = {
328918,
328919,
},
["Weapon Rack [DNT]"] = {
328920,
},
["Sudario de sangre"] = {
328921,
340036,
343995,
},
["Transfusión feérica"] = {
328923,
328928,
328930,
328933,
337441,
},
["Periodic Check Demon Creator Distance (DNT)"] = {
328924,
},
["Desechar"] = {
328931,
1218638,
1280594,
1280599,
1280623,
1280653,
1280654,
},
["Seguirle la corriente"] = {
328932,
329099,
},
["Invocar magia oscura"] = {
328938,
},
["Invocar flor de spriggan 02"] = {
328939,
},
["Summon Spriggan [DNT]"] = {
328942,
342036,
},
["TEMP MAW RUN"] = {
328943,
},
["Impacto de ánima"] = {
328946,
328947,
},
["Zona de descomposición"] = {
328948,
328958,
},
["[DNT] Necro Zone Ping"] = {
328949,
},
["[DNT] Blood Loss"] = {
328961,
},
["Fertilizante"] = {
328965,
434586,
},
["Distance Check (DNT)"] = {
328966,
328967,
328968,
},
["Devolver mazo del rompemundos"] = {
328972,
329775,
},
["Cancel Dreamweaver (DNT)"] = {
328973,
},
["Velocidad animada"] = {
328978,
},
["Hanging Chain [DNT]"] = {
328982,
},
["Ferviente"] = {
328983,
328987,
425517,
},
["[DNT] Portal Trigger"] = {
328984,
329018,
},
["Ritual de agonía"] = {
328985,
},
["Detonación violenta"] = {
328986,
},
["Invocar can temible"] = {
328988,
},
["Trigger Portal Cosmetics B"] = {
328989,
},
["Standing Portal Visual B"] = {
328990,
},
["Grounded Portal Visual B"] = {
328991,
},
["[DNT] Ping Chore 02"] = {
328992,
},
["[DNT] Ping Chore 03"] = {
328993,
},
["[DNT] Ping Chore 04"] = {
328995,
},
["[DNT] Ping Chore 05"] = {
328996,
},
["[DNT] Ping Chore 06"] = {
328997,
},
["Cancelar Envuelto en sombras"] = {
328999,
},
["Sonar resonante"] = {
329002,
329005,
329362,
343022,
},
["General Alver"] = {
329003,
333642,
},
["Anunciar el ataque"] = {
329006,
},
["Maestro"] = {
329009,
},
["Declarar retirada"] = {
329011,
},
["Pecados de orgullo"] = {
329012,
},
["Anhelo orgulloso de vida"] = {
329014,
},
["Anhelo orgulloso de maná"] = {
329015,
},
["Extrayendo memoria"] = {
329017,
329019,
329021,
334021,
336568,
336571,
336678,
336679,
337132,
337138,
337365,
337366,
337487,
337489,
},
["Telarañas extrapegajosas"] = {
329023,
},
["Rastreador de misiones Albóndiga"] = {
329025,
335483,
},
["[DNT] Maw Dissolve"] = {
329026,
352986,
},
["Resistencia sagrada limitada"] = {
329028,
},
["Missile: Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329029,
},
["Periodic: Cast Missile (Flavor, Level Up) [DNT]"] = {
329030,
},
["Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329031,
},
["Iracundo"] = {
329032,
},
["Levantar cáliz- Dragadores"] = {
329034,
},
["Guillotine <NYI>"] = {
329036,
},
["Letargo esmeralda"] = {
329042,
378424,
},
["Jetpack Cosmetic Jump"] = {
329043,
329050,
329051,
329052,
329053,
},
["Pluma lujosa"] = {
329049,
},
["Credit/summon maintains: Speak with Moonberry"] = {
329054,
},
["Shadow Mending <NYI>"] = {
329056,
},
["Pata de conejo sombrío"] = {
329058,
},
["Esporas encogedoras"] = {
329059,
},
["Esporas de aguante"] = {
329060,
},
["Esporas fortalecedoras"] = {
329062,
},
["Send Event: Flowers placed"] = {
329063,
},
["Credit: Flowers placed"] = {
329064,
},
["Invocación: Baya Lunar"] = {
329067,
},
["Water Walk Cosmetic"] = {
329068,
},
["Distance Check Aura"] = {
329069,
},
["Cancel Distance Check Aura"] = {
329070,
},
["Ping Fae to do Start Text (DNT)"] = {
329071,
},
["Ping Fae to do Leave Combat Text (DNT)"] = {
329072,
},
["Ping Fae to do Death Text (DNT)"] = {
329073,
},
["Destripamiento de hidra"] = {
329074,
329075,
},
["Credit - Nadjia is hiding [DNT]"] = {
329076,
},
["Update Zone Aura After 0.5 Sec (DNT)"] = {
329077,
345054,
},
["Brebaje debilitador"] = {
329087,
},
["Semilla de extinción"] = {
329090,
},
["Invocación: Sylvar aterrorizado"] = {
329091,
},
["Mantener: Sylvar aterrorizado"] = {
329092,
},
["Cancelar Sylvar aterrorizado"] = {
329093,
},
["Cancelar todo al abandonar"] = {
329094,
329403,
},
["Broker Curator Pick Up Orb"] = {
329095,
},
["Teletransportación espejo"] = {
329097,
329203,
329306,
329346,
329456,
332561,
336062,
338073,
338074,
},
["Broker Picked Up Orb Player Vehicle Record"] = {
329101,
},
["Cuerno de batalla"] = {
329102,
},
["[DNT] Pelagos Vehicle Cancel"] = {
329108,
},
["Embate telequinético"] = {
329109,
329113,
329168,
329170,
329171,
329172,
329258,
1237642,
},
["[DNT] Kleia Vehicle"] = {
329114,
345564,
},
["[DNT] Kleia Vehicle Cancel"] = {
329115,
},
["[DNT] Mikanikos Vehicle"] = {
329117,
345565,
345570,
345571,
345724,
},
["[DNT] Mikanikos Vehicle Cancel"] = {
329118,
},
["Treasure Boss Placeholder"] = {
329119,
},
["[UNUSED]The Battle for Lordaeron: Unlearned Taxi to Nathanos atop the Gates of Orgrimmar"] = {
329120,
},
["Teletransporte: Distrito Cáliz"] = {
329125,
},
["Escapado"] = {
329126,
},
["Aguijón parasitante"] = {
329127,
},
["Portal a Ardenweald"] = {
329128,
329942,
370341,
462480,
},
["Portal a Revendreth"] = {
329130,
329945,
1251565,
},
["Liberación de ánima"] = {
329131,
335721,
339768,
344489,
},
["Portal a Oribos"] = {
329132,
329135,
329911,
332557,
359412,
361238,
},
["[DNT] Bron Pet"] = {
329133,
},
["Soltar semilla de extinción"] = {
329134,
},
["Soltar orbe recogido - Frenado"] = {
329137,
},
["[DNT] Start Encounter"] = {
329138,
329159,
329160,
343896,
343899,
343900,
343902,
343904,
343906,
343907,
343908,
343909,
343910,
},
["Llave de la cosecha"] = {
329140,
},
["Mantener: Persiguiendo spriggans"] = {
329141,
329148,
329150,
329152,
},
["Invocación: Persiguiendo spriggans"] = {
329143,
329149,
329153,
329154,
},
["Cancelar Persiguiendo spriggans"] = {
329144,
},
["Tachuelas forjadas con almas"] = {
329146,
},
["Animar guardián"] = {
329151,
},
["Cubrir Mantener: Persiguiendo spriggans"] = {
329155,
},
["Cubierta de teletransporte"] = {
329157,
},
["Lluvia de esencia"] = {
329162,
329164,
329166,
},
["Acelerador hidrodinámico"] = {
329169,
},
["Les advertí…"] = {
329174,
},
["¡Enfrenta las consecuencias!"] = {
329175,
},
["Enfrentando las consecuencias"] = {
329176,
},
["¡Arañitas!"] = {
329177,
},
["Transporte de fragmento"] = {
329185,
329254,
329255,
329257,
},
["Resonancia torva"] = {
329204,
329205,
329206,
329221,
329231,
},
["Entereza sin límites"] = {
329207,
},
["Atraer gormulino"] = {
329209,
},
["Hoja de matanza voraz"] = {
329213,
329214,
},
["Embestida de baba"] = {
329215,
329216,
329217,
330026,
},
["Staff Orders Done [DNT]"] = {
329218,
},
["Ping Faun [DNT]"] = {
329219,
},
["Create Guest List Item [DNT]"] = {
329229,
},
["Credit - Elevator Used [DNT]"] = {
329230,
},
["Ordenar a Vorpalia"] = {
329235,
},
["Ordenando a Vorpalia"] = {
329236,
},
["Máscara de terror puro"] = {
329237,
},
["Espectro volátil"] = {
329241,
329242,
329281,
},
["Raíz de extinción"] = {
329243,
329769,
329770,
329773,
329832,
329982,
},
["Marcarse - Baya lunar"] = {
329259,
},
["Oribos - Portal Between Floors - UP - South"] = {
329261,
},
["Portal entre los pisos"] = {
329265,
347653,
347656,
},
["Espejo deforme"] = {
329268,
335253,
},
["[DNT] Play Conversation"] = {
329269,
330878,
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
["[DNT] Credit: Shard 01"] = {
329270,
},
["[DNT] Credit: Shard 02"] = {
329271,
},
["[DNT] Credit: Shard 03"] = {
329272,
},
["[DNT] Credit: Shard 04"] = {
329273,
},
["Detonación de phantasma"] = {
329274,
},
["Jarro chillón"] = {
329275,
329277,
329278,
347335,
},
["Credit - Other Books Found [DNT]"] = {
329279,
},
["[DNT] Event: Frozen Throne Phase Reset"] = {
329280,
},
["Limitador alfa de Revendreth"] = {
329282,
},
["Trompetilla umbría"] = {
329283,
},
["Credit - Book A (Divine) Found Credit  [DNT]"] = {
329285,
},
["Credit - Book B (Logic) Found Credit  [DNT]"] = {
329286,
},
["Credit - Book C (Varietals) Found Credit  [DNT]"] = {
329287,
},
["Música de Bastión"] = {
329289,
344873,
344893,
344894,
344895,
344896,
344897,
344912,
},
["Arpa kyriana"] = {
329290,
},
["Instrumentos kyrianos: Gong benevolente"] = {
329291,
},
["Cuchillas vorpales"] = {
329292,
329297,
329311,
},
["Herida vorpal"] = {
329293,
},
["Muñeco - Solo pacífico"] = {
329294,
},
["Miasma glotona"] = {
329295,
329298,
329314,
330287,
330537,
330578,
330590,
332137,
332142,
332900,
339889,
1221190,
1221191,
},
["Cólera siniestra"] = {
329296,
},
["Bucle de pandemonio"] = {
329300,
},
["Salva de ánima"] = {
329301,
329304,
},
["Vorpal Blades Sword Cosmetic"] = {
329302,
},
["Cubierta de cuchilla vorpal"] = {
329303,
},
["Haz necrótico"] = {
329308,
1318847,
},
["Statue Tribute Tracking Aura 001 - Vestibule of Eternity"] = {
329313,
},
["Cuchilla vorpal"] = {
329315,
},
["Dreamtenders Move (DNT)"] = {
329317,
},
["Fingir muerte (sentado)"] = {
329320,
},
["Ánima destrozada"] = {
329323,
},
["Atadura oscura"] = {
329326,
329431,
1223253,
},
["Receive Animacone (DNT)"] = {
329327,
329342,
},
["El ABC de la construcción de dragadores con mugre"] = {
329329,
},
["Calavera balbuceante"] = {
329335,
},
["La furia del Carcelero"] = {
329338,
329339,
},
["Copy Item Visuals Example"] = {
329341,
},
["Finished Infusing (DNT)"] = {
329343,
},
["Credit: Speak with Korenth"] = {
329344,
},
["Sello de reyes atormentados"] = {
329345,
335266,
347829,
382949,
382950,
},
["Arpa armoniosa"] = {
329348,
329354,
329472,
},
["Falange indómita"] = {
329352,
},
["No Drinking [DNT]"] = {
329355,
},
["Overburdened [DNT]"] = {
329359,
},
["Scoreboard [DNT]"] = {
329363,
},
["[INTERNAL, DNT] Blood Full"] = {
329371,
},
["[INTERNAL, DNT] Blood Empty"] = {
329372,
},
["Credit: Speak with Corl"] = {
329389,
},
["Credit: Speak with Corl 2"] = {
329390,
},
["Trampa de acechador"] = {
329392,
329393,
329394,
},
["Secretos lúgubres"] = {
329396,
},
["Atar esencia"] = {
329397,
},
["Pandemonio"] = {
329398,
387509,
},
["Credit: Speak with Upset Sylvar"] = {
329399,
},
["Credit: Examine Elder"] = {
329400,
},
["Liberación umbría"] = {
329402,
},
["Lluvia negra"] = {
329404,
329407,
329409,
329410,
339905,
339906,
339907,
339908,
341353,
341460,
341478,
341479,
},
["Mantener: Sylvar molesta"] = {
329405,
},
["Invocación: Sylvar molesta"] = {
329406,
},
["Cancelar Sylvar molesta"] = {
329408,
},
["Cancelar Cambio de fase y Desaparición"] = {
329412,
},
["Invocación de apoyo"] = {
329415,
},
["Cosechador de la muerte"] = {
329416,
329417,
359117,
},
["El arte perdido de los espejos"] = {
329427,
},
["Niveles de trauma"] = {
329428,
329429,
329457,
},
["Baraja de la Luna Negra: Voracidad"] = {
329446,
},
["Letargo voraz"] = {
329449,
},
["Drop Plate [DNT]"] = {
329451,
},
["Puño de Ogundimu"] = {
329452,
329454,
},
["Abriendo falla"] = {
329461,
329462,
329463,
329464,
345031,
348402,
},
["Juego de té de Theotar"] = {
329473,
},
["Sosteniendo la bandeja de té de Theotar"] = {
329474,
},
["[DNT] Ritual Stance"] = {
329476,
},
["Llevando platos"] = {
329477,
},
["Piedras cantoras de la batalla"] = {
329482,
},
["Piedras cantoras del valor"] = {
329483,
},
["Piedras cantoras de la intimidación"] = {
329484,
},
["Piedras cantoras de la valentía"] = {
329485,
},
["Piedras cantoras del terror"] = {
329486,
},
["Habilidad del Pacto de Ardenweald"] = {
329487,
},
["Piedras cantoras de lo perturbador"] = {
329488,
},
["Piedras cantoras"] = {
329489,
},
["Sortija de madera aletargada"] = {
329490,
329491,
329492,
},
["Agonía catastrófica"] = {
329494,
329496,
},
["Barrera de vida"] = {
329510,
},
["Corte veloz"] = {
329516,
},
["Tierra agotada"] = {
329534,
},
["Proc"] = {
329535,
329546,
},
["Brote de zarzapútrida"] = {
329536,
329540,
329548,
},
["Esencia de los ancestros"] = {
329537,
},
["Baluarte astral"] = {
329538,
377933,
},
["Reserva agrietada"] = {
329539,
},
["Exceso de esencia"] = {
329561,
},
["¡Te engañaron!"] = {
329562,
},
["Invocar Fuente de esencia"] = {
329565,
},
["Copa para brindar de Theotar"] = {
329568,
},
["Llamas del caldero"] = {
329572,
378266,
},
["Vial de aguas calmantes"] = {
329573,
},
["Reliquia del Tsunami"] = {
329576,
329579,
330988,
},
["Botella de vorágine espiral"] = {
329580,
350121,
350122,
},
["Brindar por el invitado"] = {
329581,
},
["Arrojar fragmento"] = {
329582,
384279,
},
["Crea un pretzel de cerveza de la Fiesta de la Cerveza"] = {
329583,
},
["Brewfest Pretzel Bowl"] = {
329585,
},
["Kill credit and send swap event 1"] = {
329587,
},
["Fragmentos de obscuridad"] = {
329588,
},
["Disonancia de plano"] = {
329589,
},
["Núcleo elemental"] = {
329590,
329591,
329592,
},
["Pretzel de cerveza de la Fiesta de la Cerveza"] = {
329593,
},
["Send swap event 2"] = {
329594,
},
["Nenúfar parasitante"] = {
329595,
329596,
330512,
},
["Carga detonada"] = {
329600,
},
["Canalización de fungálido"] = {
329611,
329818,
},
["Aggro Conversation"] = {
329614,
},
["Leave Combat Conversation"] = {
329616,
},
["Volatilidad desatada"] = {
329618,
339552,
},
["La orden del Carcelero"] = {
329628,
335710,
},
["Fixate Ping Spell"] = {
329629,
},
["Asesina alaoscura"] = {
329630,
330340,
330341,
330342,
},
["Transformar: Asesina alaoscura"] = {
329631,
330343,
330344,
330345,
},
["Huevo imbuido de luz"] = {
329632,
},
["Combinar motas"] = {
329634,
},
["Garfas cazadoras"] = {
329635,
329642,
},
["Forma de piedra endurecida"] = {
329636,
329808,
},
["Extractor de alma"] = {
329645,
},
["Orgullo explosivo"] = {
329652,
329655,
329662,
},
["Riding Vehicle 1"] = {
329653,
},
["[DNT] Missteps Lich Ping"] = {
329658,
},
["[DNT] Kill Credit: Throwin Skull"] = {
329660,
},
["Mordedura teñida por el ánima"] = {
329672,
},
["Chirrido del más allá"] = {
329679,
},
["Ping - Soldier Talk"] = {
329683,
},
["Cuerno anunciador"] = {
329686,
350199,
},
["Semblante de dolor"] = {
329689,
},
["Cuerno de batalla de Draka"] = {
329690,
350532,
350536,
350537,
350539,
350540,
350546,
355358,
},
["Interferencia gravimétrica"] = {
329692,
330742,
330744,
339672,
341765,
},
["Espíritu imperecedero"] = {
329693,
},
["GGO - FX Test Beam"] = {
329694,
},
["Cosmética de misil de Cristal de fantasmas"] = {
329695,
},
["Que comience el coro"] = {
329697,
},
["Flagelo intenso"] = {
329698,
},
["[DNT] Ritual Gone Wrong Inclusion"] = {
329700,
},
["Orbe siniestro"] = {
329703,
329704,
329705,
},
["Zarcillos reptantes"] = {
329707,
329709,
329710,
},
["Coro carmesí"] = {
329711,
329785,
329807,
329810,
344803,
344806,
344820,
},
["Fijación de objetivo de Orbe siniestro"] = {
329712,
},
["\"Origins\" Dreamer Conversation"] = {
329713,
},
["Liberar ensamblaje esclavizado"] = {
329714,
},
["\"Future\" Dreamer Conversation"] = {
329715,
},
["Agresor alaoscura"] = {
329716,
342300,
342303,
342304,
},
["Transformar: Agresor alaoscura"] = {
329717,
342302,
342305,
342306,
},
["Moonberry's News (DNT)"] = {
329721,
},
["Ánima redirigida"] = {
329724,
342802,
342814,
},
["Helar sangre"] = {
329726,
329728,
},
["Moldeapiedras"] = {
329727,
},
["Aguas incontaminables"] = {
329732,
329767,
},
["Líquido cáustico"] = {
329737,
329756,
},
["Cadenas de mano izquierda"] = {
329760,
},
["Cadenas de la mano derecha"] = {
329761,
},
["Alterar falla"] = {
329763,
},
["Reconstrucción parcial"] = {
329766,
},
["Cadenas de devastación"] = {
329768,
329771,
329772,
336735,
336736,
336737,
},
["Ampolla de ascendiente"] = {
329776,
330752,
},
["Ampolla de paciencia"] = {
329777,
330749,
},
["Coraje puntiagudo"] = {
329778,
330511,
335171,
335172,
},
["Galardones resonantes"] = {
329781,
330859,
},
["Falla de devorador"] = {
329782,
356017,
356018,
356019,
356020,
},
["Ritos purificadores"] = {
329784,
330921,
330927,
},
["Camino de tribulaciones"] = {
329786,
330896,
},
["Látigo del mortividente"] = {
329789,
347646,
},
["Teletransporte hilarante"] = {
329790,
329871,
},
["Ataques valientes"] = {
329791,
330942,
330943,
330944,
330945,
331449,
347664,
},
["Propulsor encendido"] = {
329792,
},
["Faucerratas sobre hielo"] = {
329793,
329794,
},
["Covenant Empower (DNT)"] = {
329795,
329876,
},
["Colmillos y garfas al hilo"] = {
329796,
},
["Engendrar defensores"] = {
329797,
},
["Piedra de temblores profundos"] = {
329798,
336739,
},
["Diadema de maleza"] = {
329799,
},
["Bloque de maderacero"] = {
329800,
},
["Esencia de espíritu de la luna"] = {
329802,
},
["Cuero endurecido por la plaga"] = {
329803,
},
["Corriente de viento"] = {
329804,
},
["Escudo espiritual"] = {
329805,
329806,
},
["Púa del guardián de hielo"] = {
329811,
329814,
},
["[DNT] Viren Ping"] = {
329812,
},
["[DNT] Kill Credit: Chest 1"] = {
329813,
},
["Piedras de afinidad"] = {
329815,
334586,
334596,
334597,
334598,
},
["Alas - Cosmético"] = {
329819,
},
["Desencadenador de reacción JcJ de Arena de Bastión Arena"] = {
329820,
},
["PvP Bastion Arena Death Bell  (Sound Only)"] = {
329821,
},
["[DNT] Random FX"] = {
329822,
329823,
},
["Animar ballesta"] = {
329825,
},
["[DNT] Summon Jaina Tornado"] = {
329826,
},
["Trigger Portal Cosmetics C"] = {
329828,
},
["Standing Portal Visual C"] = {
329829,
},
["Grounded Portal Visual C"] = {
329830,
},
["Semillas de extinción"] = {
329834,
340787,
340788,
},
["Falla arrasadora"] = {
329835,
332375,
},
["Montón de ánima"] = {
329837,
},
["Estaca"] = {
329842,
329881,
329882,
329884,
},
["Protección encubridora"] = {
329854,
},
["[DNT] Jaina Tornado Visual"] = {
329856,
},
["Cartera del mortividente"] = {
329857,
},
["GGO - Test Decal"] = {
329859,
},
["Depresión abrumadora"] = {
329867,
},
["Tótem de agarre de las sombras"] = {
329872,
329878,
331523,
331532,
331537,
},
["Torbellino arcano"] = {
329874,
},
["Soltar cadena"] = {
329880,
},
["Roca ennegrecida"] = {
329883,
329886,
},
["[DNT] Test"] = {
329891,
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
["[DNT] Jaina Precast"] = {
329892,
},
["[DNT] Arcane Explosion"] = {
329893,
329894,
1300430,
1300447,
1302724,
1302725,
},
["Brilli"] = {
329900,
},
["Grow Cosmetic"] = {
329928,
329931,
330424,
},
["Portal a Maldraxxus"] = {
329935,
464547,
1215143,
},
["Gargantilla del mortividente"] = {
329937,
329941,
},
["Ruptura dimensional - Despejar portales activos"] = {
329947,
},
["Portal a las Fauces"] = {
329948,
},
["Sangre de héroes"] = {
329949,
329950,
},
["Entrenamiento completado"] = {
329954,
},
["Cancelar forma de basalto"] = {
329956,
},
["Cancelar forma de granito"] = {
329957,
},
["Anillo pétreo"] = {
329959,
},
["Pacto de Lycara"] = {
329960,
329961,
},
["Espíritus furiosos"] = {
329962,
},
["Riendas del mortividente"] = {
329963,
},
["Juramento de los druidas"] = {
329968,
},
["Talismán silvático"] = {
329969,
},
["Destructor de órbita"] = {
329970,
383197,
1303480,
},
["[Internal, DNT] Cower Safety Infinite"] = {
329979,
},
["Client Scene Check (DNT)"] = {
329980,
},
["Movement Force Immunity Dummy"] = {
329981,
},
["Zarpa de piedra"] = {
329985,
},
["Mena de saronita"] = {
329988,
},
["Golpe escarpado"] = {
329990,
},
["Detección profunda"] = {
329991,
329992,
},
["Cuchillas vorpales - Jefe - Periódico"] = {
329993,
},
["Comprobación de enemigos con vida"] = {
329995,
},
["+20 Ingeniería de Shadowlands"] = {
329998,
},
["Ride Droman (DNT)"] = {
329999,
347085,
},
["Sirviente dragador"] = {
330002,
330107,
330139,
330294,
},
["Treta hilarante"] = {
330003,
},
["Bola de sombras"] = {
330004,
},
["Catch Player (DNT)"] = {
330007,
},
["Buena volcada"] = {
330009,
},
["Souls Small Placeholder"] = {
330015,
330017,
330018,
},
["Blocker Aura: Random Actions [DNT]"] = {
330028,
},
["Lamento gorgoano"] = {
330029,
330030,
341261,
347168,
},
["Llave de plata de auxiliar"] = {
330032,
},
["Orden: Masacre"] = {
330041,
330042,
},
["Braseros de guardián de almas"] = {
330046,
},
["Ping Guests"] = {
330047,
},
["Cosmetic Hanging Chain"] = {
330050,
331278,
},
["Activate Brazier [DNT]"] = {
330051,
},
["Ride Stag (DNT)"] = {
330052,
330054,
332776,
},
["Ping Dredger [DNT]"] = {
330053,
},
["¡Embatido!"] = {
330055,
},
["Plaga concentrada"] = {
330065,
330069,
330085,
330133,
},
["Ocarina de clamaneblina"] = {
330067,
332299,
332300,
332301,
332304,
332305,
332306,
332307,
},
["[DNT] Hold Runeblade"] = {
330070,
},
["Flechas con punta de la plaga"] = {
330071,
330079,
330082,
330095,
331253,
},
["Rastreador de armas"] = {
330075,
},
["Morfo desatado"] = {
330080,
330131,
330729,
330730,
330733,
330734,
330747,
330748,
330761,
330762,
330764,
330765,
330768,
},
["Statue Tribute Tracking Aura 002 - Annaros"] = {
330083,
},
["Solicitud de mantenimiento"] = {
330084,
},
["Necesita comida"] = {
330086,
},
["Necesita bebida"] = {
330087,
},
["Abrumada por la plaga"] = {
330092,
},
["Disminuir felicidad"] = {
330093,
},
["Permitir Embate"] = {
330094,
},
["Vorkai Posessed Feign Death (DNT)"] = {
330097,
},
["Fuente de pestilencia"] = {
330100,
330135,
},
["Oleada de las sombras"] = {
330106,
330299,
330456,
444269,
467936,
},
["Charge (DNT)"] = {
330108,
330121,
},
["[DNT] Ping: Weapon Rack"] = {
330109,
},
["Transformar: Sirviente dragador"] = {
330110,
},
["Servir comida"] = {
330113,
470309,
470311,
},
["Golpeándote"] = {
330117,
},
["Obtener gema izquierda"] = {
330119,
},
["Kill Credit: Happiness"] = {
330122,
330276,
347778,
},
["Servir bebida"] = {
330123,
1228185,
1240300,
},
["Statue Tribute Tracking Aura"] = {
330124,
330732,
330930,
331020,
331025,
331394,
331397,
331424,
331682,
344036,
},
["Obtener gema derecha"] = {
330125,
},
["Ojo izquierdo"] = {
330127,
},
["Ojo derecho"] = {
330128,
},
["Pastel de arroz lunar"] = {
330129,
},
["Aria de Clamaneblina"] = {
330132,
},
["Reliquia del pasado I"] = {
330134,
330144,
330149,
330154,
330159,
330164,
330169,
330174,
330180,
330186,
330191,
330196,
330201,
330206,
330211,
330216,
330222,
330227,
330232,
330237,
330242,
330247,
330252,
330257,
},
["Resolve"] = {
330136,
},
["Reliquia del pasado II"] = {
330140,
330145,
330150,
330155,
330160,
330165,
330170,
330175,
330181,
330187,
330192,
330197,
330202,
330207,
330212,
330218,
330223,
330228,
330233,
330238,
330243,
330248,
330253,
330258,
},
["Reliquia del pasado III"] = {
330141,
330146,
330151,
330156,
330161,
330166,
330171,
330176,
330183,
330188,
330193,
330198,
330203,
330208,
330213,
330219,
330224,
330229,
330234,
330239,
330244,
330249,
330254,
330259,
},
["Reliquia del pasado IV"] = {
330142,
330147,
330152,
330157,
330162,
330167,
330172,
330177,
330184,
330189,
330194,
330199,
330204,
330209,
330214,
330220,
330225,
330230,
330235,
330240,
330245,
330250,
330255,
330260,
},
["Reliquia del pasado V"] = {
330143,
330148,
330153,
330158,
330163,
330168,
330173,
330178,
330185,
330190,
330195,
330200,
330205,
330210,
330215,
330221,
330226,
330231,
330236,
330241,
330246,
330251,
330256,
330261,
},
["Corazón del mortividente"] = {
330179,
330374,
},
["Call RTC: Move Into Combat Phase 2 [DNT]"] = {
330265,
},
["Kael'thas Prison: Beams [DNT]"] = {
330266,
344833,
344839,
},
["Call RTC: Move Into Combat Phase 2 - Credit [DNT]"] = {
330267,
},
["Call RTC: Move Out of Combat Phase 2 [DNT]"] = {
330268,
},
["Rata de mugre"] = {
330270,
},
["Kael'thas Prison: Chain Hands [DNT]"] = {
330272,
},
["Notar rata de mugre"] = {
330273,
},
["Fajín de Lycara"] = {
330274,
},
["Kill Credit: Kael'thas Released [DNT]"] = {
330277,
},
["Kael'thas Prison: Self [DNT]"] = {
330278,
},
["Souls Placeholder"] = {
330282,
},
["Mirada del destructor"] = {
330285,
330289,
},
["Desaparecer unidades invocadas"] = {
330288,
},
["Poder indestructible"] = {
330292,
},
["Remanente de escarcha"] = {
330296,
},
["Viaje en ánima"] = {
330297,
},
["[DNT] Delete Armor on Abandon"] = {
330300,
},
["[DNT] Ping - Thales"] = {
330302,
330310,
330311,
},
["De rodillas + arco"] = {
330303,
},
["Kael'thas Prison: Break Out [DNT]"] = {
330304,
330313,
},
["Rebotado"] = {
330305,
330309,
},
["[DNT] Left Chain"] = {
330308,
},
["[DNT] Right Chain"] = {
330314,
},
["Tierra astillada"] = {
330316,
330317,
330318,
330319,
},
["¡Rápido!"] = {
330320,
},
["Dispositivo cuántico inescrutable"] = {
330323,
330363,
330364,
330366,
330367,
330368,
330372,
330373,
330376,
330380,
347940,
347941,
348098,
},
["Viento torrencial"] = {
330324,
},
["[DNT] Soul Siphon"] = {
330333,
346364,
346367,
346450,
355622,
},
["Entrar al combate"] = {
330336,
},
["Area Smoke [DNT]"] = {
330339,
},
["[DNT] Torture Soul"] = {
330358,
},
["Acometida"] = {
330359,
342753,
362318,
363094,
1222355,
1222479,
1276355,
1276356,
1277148,
1323193,
1323194,
1323195,
},
["Blocker Aura"] = {
330360,
345050,
352921,
354327,
356509,
374966,
383482,
},
["[DNT] Attack Soul"] = {
330362,
330365,
330369,
},
["Percibir almas"] = {
330375,
},
["Cosmetic - Stealth ReadyCrossbow Breakable (Out of Combat)"] = {
330381,
},
["Cayada del guardián"] = {
330383,
346052,
381819,
},
["In Forbidden Library Area [DNT]"] = {
330384,
},
["Consumo vampírico"] = {
330390,
338358,
},
["Colmillos perforadores"] = {
330391,
},
["Aura lúgubre"] = {
330395,
330396,
},
["Flagelo desangrador"] = {
330400,
},
["Cenizas cegadoras"] = {
330402,
},
["Explosión salvaje"] = {
330409,
},
["[DNT] Ping - Abom"] = {
330413,
},
["Correa de desgarrador"] = {
330414,
},
["Crecimiento de seta fatal"] = {
330425,
},
["Prueba de vuelo"] = {
330431,
},
["Aprisionar alma"] = {
330436,
},
["Disolver mano derecha"] = {
330439,
},
["Grito de silencio"] = {
330440,
},
["Mordedura flebotómica"] = {
330443,
330445,
},
["[DNT] Maw Channel Omni"] = {
330444,
},
["Drain Nightseed (DNT)"] = {
330446,
330450,
},
["Embate desgarrador"] = {
330457,
},
["Grieta terrestre física"] = {
330459,
},
["Drust Magic Leak (DNT)"] = {
330460,
330465,
},
["Aura de puerta"] = {
330463,
339627,
},
["[DNT] Thales - Ping END"] = {
330464,
},
["Profecía de muerte"] = {
330471,
330473,
330474,
330477,
},
["Espinas retorcidas"] = {
330475,
},
["\"Repulsión\" de Carga de salto"] = {
330476,
},
["Porquería"] = {
330479,
},
["Misil de devorador de muerte instantánea"] = {
330486,
330488,
},
["Zona de muerte instantánea"] = {
330489,
},
["Atrapar gárgola"] = {
330491,
},
["En las sombras"] = {
330495,
},
["[DNT] Death Plane P2"] = {
330498,
},
["[DNT] Ping: \"Draw Out the Darkness\" Started"] = {
330503,
},
["Kali - Test Enchant Weapons"] = {
330504,
},
["Invocar a Korayn"] = {
330505,
330506,
330979,
},
["Destrozando"] = {
330508,
1266190,
1268822,
},
["Bichito del amor"] = {
330509,
},
["Saliva de devorador"] = {
330510,
},
["Rescatar alma"] = {
330515,
330517,
331581,
331627,
341826,
342615,
363049,
363066,
},
["Tierra de Segadera"] = {
330516,
},
["Bound Soul: Venthyr [DNT]"] = {
330519,
344827,
},
["Visual de Segadera"] = {
330520,
},
["Soul Ritual: Soul to Well (Kael'thas) [DNT]"] = {
330522,
},
["Lanzar refugio de misil de devorador"] = {
330527,
},
["Comer venthyr"] = {
330528,
},
["Jabalina kyriana"] = {
330529,
330530,
342762,
},
["Cancelar Invocación: Korayn"] = {
330531,
},
["Virote dentado"] = {
330532,
},
["Misión completada validada"] = {
330538,
},
["Piedra de nivel 3"] = {
330541,
},
["[DNT] Anima Ward"] = {
330543,
},
["[DNT] Escaping Soul"] = {
330547,
},
["Colocar ecualizador de ánima"] = {
330548,
},
["[DNT] Stun Thrall"] = {
330549,
},
["9.0 Carry Maldraxxus Kyrian Shield"] = {
330550,
},
["Mojo del tejehechizos"] = {
330551,
330556,
330558,
330560,
},
["¡Escucha con atención!"] = {
330552,
330554,
},
["Esquirla helada"] = {
330553,
},
["Soul Ritual: Manifestation to Soul (Kael'thas) [DNT]"] = {
330557,
},
["Seguido por el dúo de administradores"] = {
330563,
},
["Kou"] = {
330564,
},
["Koa"] = {
330567,
},
["Punción lumbar"] = {
330568,
330582,
330587,
},
["Falla de descarga de muerte"] = {
330569,
330571,
330574,
347854,
347855,
},
["[DNT] Channel on Baine"] = {
330570,
},
["Crédito de muerte - Gurney"] = {
330572,
},
["Botín del bosque"] = {
330573,
},
["Seguido por Hipokos"] = {
330575,
},
["Hipokos"] = {
330576,
},
["Ojos avezados"] = {
330577,
},
["Malabarista de fuego"] = {
330579,
330584,
},
["Lazosangriento"] = {
330580,
},
["Bloodbound [UNUSED]"] = {
330581,
},
["Holding Animacone, 1 (DNT)"] = {
330583,
330591,
},
["Marcar - Kua y Kou"] = {
330585,
},
["GGO - Test Spell - Aura"] = {
330588,
},
["Sonido aleatorio de alma del río"] = {
330589,
},
["Erupción de vileza"] = {
330592,
330608,
330614,
},
["Holding Animacone, 2 (DNT)"] = {
330594,
},
["Máscara del dios de la muerte"] = {
330596,
},
["Tempestad de la muerte"] = {
330597,
330605,
330606,
342939,
342941,
342949,
347858,
360707,
360708,
360709,
},
["Ping Korayn"] = {
330599,
330601,
330603,
334868,
},
["Veneno lúgubre"] = {
330604,
330969,
440372,
452119,
},
["¡TR4MP4-D3-4LM4!"] = {
330607,
},
["Plaga de ébano"] = {
330611,
},
["Mano de la destrucción"] = {
330613,
330622,
330625,
330627,
330649,
333932,
337854,
337855,
337857,
361786,
361787,
361788,
361789,
361791,
},
["Holding Animacone, 3 (DNT)"] = {
330617,
},
["No Gurney"] = {
330620,
},
["Trapped (DNT)"] = {
330623,
},
["Colmillos ardientes"] = {
330624,
404400,
},
["Prelanzamiento frontal de erupción de vileza"] = {
330626,
},
["Invocar gigante"] = {
330628,
330629,
330645,
},
["Dínamo de gravedad"] = {
330630,
350234,
},
["Ataque del cazador"] = {
330633,
330679,
330680,
330684,
345313,
435085,
435091,
},
["Oribocorcho"] = {
330634,
},
["Both Ends Rear Precast"] = {
330637,
},
["Queso atrayente"] = {
330638,
},
["Teletransportar raíces"] = {
330639,
330644,
},
["Explosión ponzoñosa"] = {
330640,
330641,
330642,
330643,
1288662,
},
["Jugos empalagosos"] = {
330646,
},
["Convocación de pena"] = {
330648,
330650,
330686,
330861,
330862,
330863,
330864,
330869,
330870,
330872,
344850,
},
["Cosmetic - Combat Wound Loop - Breakable"] = {
330651,
},
["Botella de licor"] = {
330652,
},
["Capa de espinas"] = {
330653,
330656,
},
["Escritos de Lycara"] = {
330657,
330658,
330661,
330662,
330663,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr, Right Hand)"] = {
330660,
},
["Rama de Lycara"] = {
330666,
330668,
},
["Cosmetic - Hold Lantern - (Venthyr, Right Hand)"] = {
330667,
},
["Zarzas curiosas"] = {
330670,
},
["Detonación ovina remota"] = {
330671,
330674,
},
["Dientes teñidos de sangre"] = {
330672,
330673,
},
["Detonación ovina"] = {
330675,
},
["Teleport (Exit Vehicle) [DNT]"] = {
330688,
},
["Lanzar refugio de misil de venthyr"] = {
330690,
},
["Ride (Tauren) [DNT]"] = {
330691,
347764,
},
["Cosmetic Venthyr Missile"] = {
330692,
},
["Peste putrefacta"] = {
330700,
},
["Miedo creciente"] = {
330701,
330704,
330727,
},
["Mugre en descomposición"] = {
330703,
},
["Marcar explorador atormentado"] = {
330707,
},
["Soltar presa"] = {
330710,
330719,
330731,
330791,
331113,
331919,
1252809,
},
["Graznido rompetímpanos"] = {
330711,
330712,
330713,
336005,
345936,
},
["Learn Transmog Illusion"] = {
330714,
},
["Eat Venthyr Cover"] = {
330715,
},
["Robar lanza"] = {
330717,
},
["9.0 Maw - Outdoor - Impossible Burden - Passenger - Aura"] = {
330728,
},
["Make Key Active [DNT]"] = {
330735,
},
["Test Swim Animation"] = {
330738,
},
["Runecarver Starting State (DNT)"] = {
330750,
},
["Regal Mistdancer Cosmetic Hands + Growth"] = {
330754,
},
["Reemplazos de animación"] = {
330756,
},
["Drust Magic Dissipate (DNT)"] = {
330758,
330760,
},
["Summon Niya  (DNT)"] = {
330769,
},
["Inmortalidad"] = {
330770,
},
["Summon Niya (DNT)"] = {
330771,
331841,
},
["Filacteria de exánime"] = {
330772,
330782,
330952,
},
["Cadáver supurante"] = {
330785,
330786,
340702,
341022,
},
["Ataques aéreos"] = {
330793,
330795,
330808,
330811,
330813,
},
["Conjunto: Armadura de tela de Aspirante siniestro"] = {
330794,
330798,
},
["[DNT] Mawsworn Lance Visual"] = {
330796,
},
["Cosmetic Channel Behavior"] = {
330797,
},
["[DNT] Kyrian Assault"] = {
330800,
334181,
335067,
},
["Conjunto: Armadura de cuero de Aspirante siniestro"] = {
330801,
330802,
},
["Conjunto: Armadura de malla de Aspirante siniestro"] = {
330803,
330805,
},
["Conjunto: Armadura de placas de Aspirante siniestro"] = {
330806,
330807,
},
["Kill Credit: Broken Mirror Restored"] = {
330809,
},
["Paso fantasmal"] = {
330814,
330816,
330817,
330895,
1221474,
1221475,
1238129,
},
["Teletransporte: Cámara Olvidada"] = {
330818,
},
["Teletransporte: Asilo de los Amortajados"] = {
330819,
},
["Anima Equalizer Summon Enemies"] = {
330820,
330834,
},
["Rayo de visión"] = {
330822,
330843,
},
["Conjunto: Armadura de placas de Aspirante atroz"] = {
330823,
330824,
},
["Conjunto: Armadura de malla de Aspirante atroz"] = {
330825,
330826,
},
["Conjunto: Armadura de cuero de Aspirante atroz"] = {
330827,
330828,
},
["Conjunto: Armadura de tela de Aspirante atroz"] = {
330829,
330830,
},
["Invocar a Skoldus"] = {
330832,
},
["Gracia kyriana"] = {
330833,
},
["Conjunto: Armadura de placas de Aspirante infame"] = {
330835,
330836,
},
["Conjunto: Armadura de malla de Aspirante infame"] = {
330837,
330838,
},
["Conjunto: Armadura de cuero de Aspirante infame"] = {
330839,
330840,
},
["Conjunto: Armadura de tela de Aspirante infame"] = {
330841,
330842,
},
["Invocar entrada"] = {
330844,
},
["Conductos sobrecargados"] = {
330847,
330849,
},
["Movimientos incorrectos"] = {
330848,
347218,
347219,
},
["Congelación acechante"] = {
330855,
330858,
330860,
330888,
},
["Trucos de los Cazadores salvajes"] = {
330856,
},
["Invocar murciélago volador"] = {
330857,
},
["Salir del calabozo"] = {
330865,
330866,
345721,
345723,
},
["Lluvia de descargas necróticas"] = {
330868,
},
["Escarcha espiritual"] = {
330875,
},
["Remornia P3 Transition"] = {
330881,
330882,
330885,
},
["[DNT] Sneaky"] = {
330883,
},
["Surgimiento de Ekphoras"] = {
330886,
},
["[DNT] Ping - Mevix"] = {
330887,
},
["Invocar imagen de Kaal"] = {
330892,
},
["Copias perforadoras falsas"] = {
330893,
},
["Teletransporte a la cima"] = {
330902,
343197,
},
["Escarabajo de maderaíz"] = {
330904,
330906,
},
["Theater of Pain - Teleporter to the Top Cosmetics"] = {
330908,
},
["Magia corrompida"] = {
330913,
331001,
331058,
332140,
335509,
335511,
335536,
},
["Corriente de llamas de medianoche"] = {
330915,
330916,
},
["Enviar mensajes de muerte a las criaturas voladoras"] = {
330917,
},
["Invocar bruto"] = {
330918,
},
["Máscara enfurecida"] = {
330919,
333790,
342869,
342870,
342871,
},
["Ráfaga de magia corrompida"] = {
330922,
},
["Cosmetic - Explode, then Burn (4 seconds) (Small)"] = {
330925,
},
["[DNT] Cancel Kyrian Assault"] = {
330928,
},
["Activar guardaalmas"] = {
330929,
},
["Conjunto: Armadura de placas de Gladiador corrupto"] = {
330932,
},
["Conjunto: Armadura de malla de Gladiador corrupto"] = {
330933,
},
["Conjunto: Armadura de cuero de Gladiador corrupto"] = {
330934,
},
["Conjunto: Armadura de tela de Gladiador corrupto"] = {
330935,
},
["Ataque obstructor"] = {
330940,
},
["Falla gélida"] = {
330953,
330954,
330956,
341854,
},
["Fragmento de escarcha de alma"] = {
330958,
},
["Excelentes pasos"] = {
330960,
},
["Tontos danzantes"] = {
330964,
346826,
346827,
346830,
346846,
346856,
},
["Grupo de castellanos"] = {
330965,
346788,
346795,
346796,
},
["Saltar del pedestal"] = {
330974,
},
["Seta saltarina"] = {
330975,
331028,
331029,
331030,
331031,
336328,
336332,
336334,
342083,
344442,
},
["Esporas saltarinas"] = {
330976,
336326,
},
["Draining (DNT)"] = {
330977,
331053,
},
["Sirvientes dragadores"] = {
330978,
},
["Purgar orgullo"] = {
330980,
},
["Theater of Pain Abom Small RP Jump Charge"] = {
330981,
},
["Establecer lista clave de Myskia"] = {
330983,
},
["Vehículo de semilla silvestre"] = {
330984,
},
["GGO - Test Spell - Dissolve"] = {
330985,
},
["Salvando"] = {
330987,
},
["Fase simple"] = {
330990,
},
["Temp Phase Aura"] = {
330991,
},
["Invocar pretora rescatada"] = {
330994,
330995,
},
["Summoned Salvaged Praetor - Abandon Vehicle"] = {
330996,
},
["FA7-INC3"] = {
330997,
331007,
},
["Regresar al piso"] = {
331004,
},
["Pegote pegajoso"] = {
331008,
331123,
331125,
},
["Virulenta"] = {
331011,
},
["Counterspell (DNT)"] = {
331013,
331059,
332136,
332143,
},
["Peste burbujeante"] = {
331016,
},
["Pavor manifiesto"] = {
331017,
331018,
331019,
340759,
},
["Lady Inerva Venanegra"] = {
331022,
},
["Llamar pecador"] = {
331023,
331391,
},
["Pretora rescatada"] = {
331024,
331099,
},
["[DNT] Generic - Dark Kyrian Beam Channel Reverse on Stalkers"] = {
331027,
},
["Vehicle: Fake Treasure Chest [DNT]"] = {
331033,
},
["Res ángel de la resurrección"] = {
331035,
},
["Missile: Summon Treasure Chest [DNT]"] = {
331037,
},
["Summon Treasure Chest [DNT]"] = {
331038,
},
["Anim Replacement - Walk over Run"] = {
331039,
},
["Read Floating Necromancy Book [DNT]"] = {
331040,
341438,
356368,
},
["Destruir todos los libros (JDA)"] = {
331041,
},
["Emoción de siseo"] = {
331043,
},
["Just Act Natural: Quest Abandon [DNT]"] = {
331049,
},
["Hide Missiles (DNT)"] = {
331050,
},
["Anima Dispersion (DNT)"] = {
331051,
},
["Mark of Humility: WMO Exit [DNT]"] = {
331055,
},
["You Go First: WMO Exit [DNT]"] = {
331056,
},
["Heart Destroy (DNT)"] = {
331057,
},
["Mark of Knowledge: WMO Exit [DNT]"] = {
331060,
},
["Cancel Personal Phase Trigger"] = {
331062,
},
["Tifón de plumas"] = {
331063,
331064,
},
["Plumaje explosivo"] = {
331066,
},
["Aliento de la muerte"] = {
331084,
331085,
332839,
414540,
414543,
},
["[DNT] Ping - Sharrex and Malkrex"] = {
331100,
},
["Invocar al maestro del acero Mevix"] = {
331101,
},
["Invocar al secutor Mevix"] = {
331102,
},
["Soulfused Construct - Abandon Vehicle"] = {
331104,
},
["Ensamblaje almafundida"] = {
331105,
331106,
331107,
331208,
332280,
},
["Coraza limosa"] = {
331108,
331479,
446483,
452133,
1233890,
},
["Test Swim Animation 02"] = {
331109,
},
["Cancelar red de alma"] = {
331112,
},
["Esencia de Ardenweald"] = {
331114,
331117,
331119,
331120,
341086,
341089,
341166,
},
["Cosmetic - Drink Breakable (Venthyr Chalice) VISUAL BROKEN DO NOT USE"] = {
331115,
},
["Hold Chalice(Simple) - Venthyr [DNT]"] = {
331116,
},
["Informe de Cerrotajo"] = {
331118,
},
["Informe sobre el Bloqueo Dranosh'ar"] = {
331121,
},
["GGO - Test Spell - Vertical Impact"] = {
331124,
},
["Súper pegote pegajoso"] = {
331126,
331127,
},
["Furia manifiesta"] = {
331129,
331130,
331131,
},
["Truco de vides"] = {
331132,
331142,
331723,
},
["Al descubierto"] = {
331134,
},
["Escala de modificación 180%"] = {
331136,
},
["Derribar obstáculos"] = {
331138,
334135,
},
["[DNT] Ping: Out of Formation"] = {
331141,
},
["Apply Personal Phase"] = {
331144,
},
["Have Killed a Boggart"] = {
331147,
},
["Tormento: Ojo de Skoldus"] = {
331148,
331226,
331228,
331229,
},
["Tormento: Fuerzas de fractura"] = {
331149,
331175,
331176,
331219,
},
["Bomba de raíces"] = {
331150,
331257,
},
["Tormento: Aliento del Intersticio Despiadado"] = {
331151,
},
["Reprensión torrencial"] = {
331152,
331157,
331234,
},
["Tormento: Ecos de Mort'regar"] = {
331153,
},
["Tormento: El poder de la Parte alta"] = {
331154,
},
["Fuerza umbría"] = {
331155,
331156,
419664,
},
["Poder traumático"] = {
331160,
},
["Gran puño azul"] = {
331161,
331163,
339391,
339392,
},
["Portal de invocación"] = {
331162,
},
["Cancel Boggart Aura"] = {
331164,
},
["Kill Credit: Collector Location"] = {
331167,
},
["Kill Credit: Old Gate Location"] = {
331168,
},
["Consumption Prefight Visual"] = {
331169,
},
["Informe de la Avanzada del Puente"] = {
331171,
},
["Falling FX"] = {
331178,
},
["Mira perforante"] = {
331183,
342707,
},
["Púas de hueso"] = {
331185,
},
["Detectar sigilo"] = {
331189,
424301,
},
["Rata asustadiza"] = {
331194,
331195,
331196,
},
["Ascuas almaforjadas"] = {
331197,
331269,
336745,
336746,
},
["|CFF34ccebDesordenado|R"] = {
331198,
},
["|CFF34ccebLimpio|R"] = {
331199,
},
["|CFFdb453dSeguro|R"] = {
331200,
},
["|CFFdb453dPeligroso|R"] = {
331201,
},
["|CFF1b8729Modesto|R"] = {
331202,
},
["|CFF1b8729Lujoso|R"] = {
331203,
},
["|CFFfbdd52Relajante|R"] = {
331204,
332266,
},
["|CFFfbdd52Emocionante|R"] = {
331205,
332267,
},
["|CFFfb95ffCasual|R"] = {
331206,
332268,
},
["|CFFfb95ffFormal|R"] = {
331207,
332269,
},
["Arremetida imprudente"] = {
331212,
339067,
339068,
339069,
1217300,
1217301,
1217302,
1217303,
},
["Dolor compartido"] = {
331217,
},
["Ajustar estado del mundo: Temporizador (JDA)"] = {
331221,
},
["Sepultado"] = {
331225,
395798,
},
["Convicción demoníaca"] = {
331227,
},
["[DNT] Kyrian AoE Heal"] = {
331231,
352521,
},
["[DNT] Generic - Flying Kyrian Channel Omni (Maw)"] = {
331233,
},
["Funciona mal..."] = {
331239,
331244,
331247,
331250,
331326,
469575,
},
["Conexión profunda"] = {
331249,
331251,
342079,
},
["Echo of Carnage Spell Picker"] = {
331252,
},
["Perspectiva de Kleia"] = {
331259,
},
["[DNT] Spell Override"] = {
331260,
},
["First Totem Conversation"] = {
331261,
},
["Second Totem Conversation"] = {
331262,
},
["Rastreador de maligno de piedra"] = {
331263,
},
["Third Totem Conversation"] = {
331264,
},
["Fourth Totem Conversation"] = {
331265,
},
["Faro de ánima"] = {
331266,
},
["[DNT] Phase Shift Aura"] = {
331267,
},
["Final de Nathanos"] = {
331268,
},
["Kill Credit: Redelav Location"] = {
331272,
},
["Kill Credit: Chalice Location"] = {
331273,
},
["Guardia irrompible"] = {
331275,
},
["Jump Back Point 01"] = {
331276,
},
["Jump Back Point 02"] = {
331277,
},
["Test Script (DNT)"] = {
331280,
331327,
426143,
},
["Alquitrán explosivo"] = {
331287,
},
["Extracción del pozo de almas"] = {
331291,
},
["Ping Fae Rider"] = {
331294,
},
["Pluma de los Rechazados"] = {
331296,
331297,
},
["Almádena estigia"] = {
331312,
},
["[DNT] tjs test"] = {
331313,
},
["Impacto destructivo"] = {
331314,
332969,
},
["Aluvión salvaje"] = {
331316,
331319,
331320,
},
["Korayn en movimiento"] = {
331317,
},
["Cancel Korayn on the Move"] = {
331318,
},
["Oribos Teleport to Bastion TEMP"] = {
331323,
},
["Oribos - Portal Between Floors - Bastion - TEMP"] = {
331324,
},
["Oribos Teleport to Revendreth TEMP"] = {
331328,
},
["Oribos - Portal Between Floors - Revendreth - TEMP"] = {
331329,
},
["Oribos Teleport to Ardenweald TEMP"] = {
331330,
333645,
},
["Oribos - Portal Between Floors - Ardenweald - TEMP"] = {
331331,
},
["Escupitajo mortal"] = {
331332,
331333,
331336,
},
["Oribos Teleport to Maldraxxus TEMP"] = {
331334,
},
["Oribos - Portal Between Floors - Maldraxxus - TEMP"] = {
331335,
},
["Alimento para mascotas petrificado"] = {
331338,
331339,
331350,
},
["Flagelo de la plaga"] = {
331340,
},
["Engendrar alma encarcelada"] = {
331342,
},
["Almas generosas"] = {
331345,
},
["Frenesí imparable"] = {
331347,
},
["Engendrar alma sepultada"] = {
331348,
},
["Reserva de la embajadora"] = {
331354,
},
["Periodic"] = {
331360,
},
["Credit: Deliver Message"] = {
331364,
},
["Sigilo de Skoldus"] = {
331367,
331368,
},
["Piñón de almacero"] = {
331370,
331430,
},
["Espíritu revitalizante"] = {
331375,
},
["Salva de saetas espectrales"] = {
331377,
},
["Kyrestia, la Primogénita"] = {
331378,
},
["Lubricar"] = {
331379,
},
["Nivel de limpieza"] = {
331380,
336477,
},
["Resbalón"] = {
331381,
338762,
391295,
},
["Nivel de peligro"] = {
331382,
},
["Nivel de lujo"] = {
331383,
},
["Nivel de emoción"] = {
331384,
},
["Nivel de formalidad"] = {
331385,
336486,
},
["Poder de monje"] = {
331386,
},
["Plumas de cien bandadas"] = {
331390,
},
["[DNT] Scene: Sylvanas and Anduin"] = {
331392,
331393,
},
["Capacitor volátil"] = {
331396,
331398,
},
["Manto evasivo"] = {
331401,
},
["Pequeño Eddie"] = {
331403,
331427,
331437,
331438,
},
["Disfraz de ensamblaje"] = {
331404,
331630,
},
["[DNT] Ping Aspirant"] = {
331405,
337454,
},
["[DNT] Ice Figure"] = {
331406,
331436,
331659,
},
["Blood and Glory Player Test"] = {
331408,
},
["Air Phase"] = {
331409,
},
["GGO - Test Breath - Channel"] = {
331410,
},
["Carne cosmética"] = {
331411,
},
["Mordedura oscura"] = {
331412,
357124,
388743,
394463,
440266,
},
["Compasión, hoja de humildad"] = {
331413,
331423,
331707,
334831,
},
["Bomba de ensamblaje"] = {
331414,
339009,
},
["Credit: Final RP"] = {
331417,
},
["Salpicadura de aceite"] = {
331422,
473910,
},
["Monitor del área segura"] = {
331425,
},
["Técnica del tigre impetuoso"] = {
331426,
},
["Pimpollo saltarín"] = {
331428,
333748,
},
["Dar un puntapié al Pequeño Eddie"] = {
331429,
331435,
},
["Golpes de tigre rápidos"] = {
331431,
},
["Recolectar estigia fundida"] = {
331434,
},
["Protectores de piernas fortificados"] = {
331439,
},
["[DNT] Ping: Despawn Scene Actors"] = {
331441,
},
["Dinastía celestial"] = {
331442,
331446,
},
["Initial Maze Hint Conversation"] = {
331443,
},
["Llamar a Pequeño Eddie"] = {
331444,
},
["Hojarruna brillante"] = {
331445,
331795,
},
["Sesgo demoníaco"] = {
331447,
},
["Reclamar runa"] = {
331450,
331567,
},
["Engendrar mota de la muerte"] = {
331451,
},
["Standing Stone Hint Conversation"] = {
331452,
},
["Maze Door Hint Conversation"] = {
331453,
},
["Maze Mistake Hint Conversation"] = {
331454,
},
["Espejo amplificador"] = {
331455,
331461,
},
["Destruir contendedor de ánima"] = {
331456,
},
["Tiempo para dar el paso de baile"] = {
331458,
343903,
},
["Engendrar estigia fundida"] = {
331459,
331468,
331867,
},
["Cristal empañado"] = {
331463,
331464,
},
["Maze Mistake Taunt Conversation 1"] = {
331469,
},
["Maze Mistake Taunt Conversation 2"] = {
331470,
},
["Maze Mistake Taunt Conversation 3"] = {
331471,
},
["Maze Correct Answer Conversation 1"] = {
331473,
},
["Maze Correct Answer Conversation 2"] = {
331474,
},
["Maze Correct Answer Conversation 3"] = {
331475,
},
["Bolsa de ojos de faucerratas"] = {
331476,
331477,
},
["Aliento extraño"] = {
331478,
},
["Expresión refinada"] = {
331480,
331683,
},
["Nube enferma"] = {
331483,
331484,
331485,
331502,
},
["Move Guests [DNT]"] = {
331486,
331487,
331488,
331489,
331490,
331491,
331662,
},
["La hora más oscura"] = {
331492,
331493,
331497,
337539,
},
["Arremetida valerosa"] = {
331494,
331495,
331496,
331498,
},
["Sigilo de claridad"] = {
331499,
331500,
331501,
331551,
331553,
},
["Devos"] = {
331505,
},
["Quitar cuna de espíritus"] = {
331509,
},
["Técnica de 36 puntos de presión"] = {
331511,
},
["Botines de boxeo sombrío"] = {
331512,
387638,
392982,
},
["Tracking Aura"] = {
331513,
353283,
},
["Acrobacia de ruedo"] = {
331514,
},
["Potenciar guardaalmas"] = {
331516,
331571,
},
["Llamado de los jinetes"] = {
331519,
},
["[DNT] Event: Sylvanas/Jailer"] = {
331522,
},
["Indemnización"] = {
331527,
345811,
},
["Dosis corrosiva"] = {
331528,
331535,
331536,
},
["Patada bien merecida"] = {
331529,
},
["Hojaveneno"] = {
331530,
},
["Lata supercargada"] = {
331538,
331540,
331541,
331544,
},
["[DNT] Rage Gain"] = {
331542,
353705,
359025,
},
["¡EXPLOTAR!"] = {
331543,
},
["Llave de jaula"] = {
331545,
},
["Cage Opened [DNT]"] = {
331546,
},
["Ensamblaje de ánima"] = {
331549,
},
["[DNT] Channel on Collector"] = {
331568,
},
["[DNT] Event: Heroes"] = {
331570,
},
["Mist Caller Defeat Conversation"] = {
331572,
},
["Culpa desmedida"] = {
331573,
},
["Dispersar nieblas"] = {
331574,
331578,
},
["Agente del caos"] = {
331576,
331866,
338836,
},
["Paso ultraveloz"] = {
331577,
331868,
346035,
},
["Amigos en lugares bajos"] = {
331579,
},
["Menjunje riguroso"] = {
331580,
},
["Problemas familiares"] = {
331582,
},
["Duelista intrépido"] = {
331584,
382904,
384305,
},
["Concentrar ánima"] = {
331585,
331844,
331870,
331872,
331873,
332834,
332846,
332848,
332941,
332942,
332943,
339522,
339525,
339527,
343749,
343750,
343751,
344366,
},
["Amante de la adrenalina"] = {
331586,
331939,
},
["[DNT] Event: Souls"] = {
331587,
},
["Abrasar almas"] = {
331592,
331604,
},
["Pisotear larva"] = {
331594,
},
["Final Closing RP Conversation"] = {
331599,
},
["Intro Tredova Conversation"] = {
331600,
},
["Squish Aura"] = {
331601,
},
["Estandarte opresivo"] = {
331603,
331606,
331613,
331618,
},
["[DNT] Purge Pride"] = {
331608,
},
["Filtro de forjalita"] = {
331609,
332328,
333882,
333940,
},
["Aditivo cargado"] = {
331610,
332336,
},
["Abrazaderas de almacero"] = {
331611,
332505,
332506,
332507,
},
["Núcleo de esfera de corrientes reluciente"] = {
331612,
332423,
},
["Secuencia de golpes"] = {
331620,
331622,
383696,
},
["busted chain spell"] = {
331628,
},
["Larvas ardientes"] = {
331629,
331631,
331632,
},
["Recital oscuro"] = {
331634,
331636,
331637,
331638,
331639,
334741,
334742,
334743,
334824,
347425,
},
["Comentario"] = {
331640,
},
["Mapa estelar de constelaciones"] = {
331641,
},
["Invocar a Chi-Ji, La Grulla Roja"] = {
331645,
},
["Brebaje necroimbuido"] = {
331647,
331649,
},
["Pulsiones de chi fluidas"] = {
331650,
331652,
347703,
},
["Palma recargada"] = {
331654,
},
["Golpe de elegancia"] = {
331655,
},
["Llevar cesta (drust) de rodillas"] = {
331658,
},
["Mal karma"] = {
331660,
},
["Conocimiento robado"] = {
331661,
331664,
331666,
331678,
364900,
},
["Tigres rodantes"] = {
331663,
331665,
},
["Figurilla del tigre y la grulla"] = {
331667,
346004,
},
["Estilo del tigre"] = {
331672,
443575,
},
["Estilo de la grulla"] = {
331673,
443572,
446260,
446264,
},
["Destruir núcleo forjaalma"] = {
331674,
331732,
},
["Convocar refuerzos"] = {
331675,
331701,
},
["Guillotina voladora mortal"] = {
331679,
394923,
},
["Enchant Visual - Test - GGO"] = {
331680,
},
["Despejar a los Rechazados restantes"] = {
331685,
},
["Mantener: Plumaligera"] = {
331686,
},
["Invocar a Plumaligera"] = {
331687,
},
["Area Trigger Test"] = {
331691,
},
["Blocker Aura: Spell 1 [DNT]"] = {
331693,
},
["Blocker Aura: Spell 2 [DNT]"] = {
331694,
},
["Blocker Aura: Spell 3 [DNT]"] = {
331696,
},
["[DNT] Summon Draven Lift"] = {
331700,
},
["Carta escarlata"] = {
331702,
331704,
331705,
331706,
331708,
},
["[DNT] Trigger Draven"] = {
331703,
},
["[DNT] Summon Life Burden"] = {
331709,
},
["Summon Niya  + Vehicle (DNT)"] = {
331710,
},
["Summon Cradle (DNT)"] = {
331711,
},
["[DNT] Channel Start Conversation + Cooldown Aura"] = {
331712,
},
["[DNT] Charge Blade"] = {
331713,
331716,
331744,
331746,
},
["Ping Featherlight [DNT]"] = {
331714,
},
["Cancel Maintain Featherlight"] = {
331715,
},
["Tiro perturbador"] = {
331717,
331719,
},
["Inevitable (Reinicio de Provocación)"] = {
331722,
},
["Plumaje resiliente"] = {
331725,
337697,
338019,
},
["Materiales regenerativos"] = {
331726,
332744,
332766,
},
["Catacomb Dungeon - General Draven Comments on Boss 01 Death"] = {
331727,
},
["PvP Mechanic Pet Saver Aura"] = {
331728,
},
["Summon Spriggan (DNT)"] = {
331729,
331733,
331734,
331750,
331751,
331752,
331753,
},
["Dispararle al traidor"] = {
331730,
},
["Kill Credit: Sinstone Fragment"] = {
331731,
},
["Check Player Distance (DNT)"] = {
331735,
331755,
331757,
331758,
331761,
},
["Teach Legendary Powers (DNT)"] = {
331736,
},
["La gran revelación"] = {
331737,
},
["Catacomb Dungeon - General Draven Orders Z'rali Pickup, Kaal interjects"] = {
331738,
},
["Carga desenfrenada"] = {
331743,
331745,
},
["Kill Credit: Catalyst Chosen"] = {
331756,
},
["[DNT] Transform + Override Name"] = {
331759,
},
["Regalo puriano"] = {
331760,
},
["Escudo necrótico"] = {
331762,
339291,
347064,
1280264,
},
["Grilletes de celador"] = {
331763,
},
["Return Tea Set [DNT]"] = {
331764,
},
["[DNT] Summon Burdens Periodic"] = {
331768,
},
["Crear llave"] = {
331769,
341952,
},
["Anima Diverter Quest Flagging"] = {
331770,
331771,
},
["Diverter Weather Aura - Bastion - 1"] = {
331772,
},
["Diverter Weather Aura - Ardenweald  - 1"] = {
331773,
},
["Montar pretora izquierda"] = {
331774,
},
["Montar pretora derecha"] = {
331775,
},
["Player Arrives at Boss"] = {
331777,
},
["Ataque piadoso"] = {
331778,
331779,
331781,
},
["Montar Alaflagelada"] = {
331780,
},
["Convocación de pérdida"] = {
331782,
331783,
331784,
331785,
331786,
331787,
331788,
331789,
331790,
331791,
345001,
},
["Acometida del ejecutor"] = {
331796,
331799,
331802,
},
["Convocación de dolor"] = {
331800,
331801,
331803,
331804,
331805,
331806,
331807,
331808,
331809,
331810,
345000,
},
["Explosión luminosa"] = {
331812,
428011,
448158,
},
["Agresión divina"] = {
331813,
331814,
331815,
331817,
},
["Llega el príncipe"] = {
331816,
},
["Credit - Matyas Journal Found Credit  [DNT]"] = {
331821,
},
["Gema de tormenta giratoria"] = {
331823,
331825,
},
["Katamauces"] = {
331826,
331828,
331829,
},
["Perseguir a Draven"] = {
331827,
},
["Patada sorpresa"] = {
331830,
331831,
},
["Cancel Phase Shift & Despawn"] = {
331832,
},
["Equilibrio del buey"] = {
331834,
331835,
},
["Lleva una espora"] = {
331837,
},
["Arrojar espora"] = {
331838,
},
["Soltar cesta"] = {
331839,
},
["G-U4U"] = {
331846,
331847,
},
["Ping 10 (DNT)"] = {
331848,
},
["Canción tranquilizadora"] = {
331852,
331904,
331905,
345812,
346013,
},
["Primer juguete encontrado"] = {
331857,
},
["Segundo juguete encontrado"] = {
331858,
},
["Tercer juguete encontrado"] = {
331859,
},
["Cuarto juguete encontrado"] = {
331860,
},
["Quinto juguete encontrado"] = {
331861,
},
["Sexto juguete encontrado"] = {
331862,
},
["Calavera floreciente"] = {
331865,
},
["Insignia de los noctifeéricos"] = {
331869,
},
["Toque de plaga"] = {
331871,
331874,
},
["Lunarlight Bud - Flag Quest"] = {
331875,
331876,
331877,
331878,
331879,
331880,
331881,
331882,
331883,
331884,
331885,
331886,
331887,
331888,
331889,
331890,
331891,
331892,
331893,
331894,
331896,
331897,
331898,
331899,
331900,
338283,
338284,
338285,
338286,
338287,
},
["Paisaje horroroso"] = {
331895,
331925,
},
["[DNT] Outside Gate"] = {
331908,
},
["[DNT] Inside Gate"] = {
331912,
},
["[DNT] Trigger Conversation: Speak to Kleia 02"] = {
331914,
},
["[DNT] Trigger Conversation: Speak to Kleia 03"] = {
331915,
},
["Anzuelo letal"] = {
331916,
331917,
350557,
},
["Tomo de esgrima"] = {
331921,
},
["Ajustar estado del mundo: Puntuación extra (JDA)"] = {
331924,
},
["Taladro caótico"] = {
331927,
331933,
463331,
},
["Kill Credit: Might"] = {
331928,
},
["Kill Credit: Renewal"] = {
331929,
},
["Kill Credit: Power"] = {
331930,
},
["Supercepa"] = {
331931,
331959,
334974,
390283,
1242078,
1282554,
},
["Adversario"] = {
331934,
},
["Amalgama de pecado"] = {
331936,
331938,
331940,
331941,
331943,
331944,
331945,
331946,
331947,
331948,
331949,
331950,
331951,
331952,
331953,
331954,
331955,
331956,
331957,
331958,
332085,
332086,
332087,
332088,
332089,
332090,
332091,
332092,
332093,
332094,
332095,
332096,
332097,
332098,
332099,
332100,
332101,
332102,
332103,
332104,
332105,
332106,
332107,
332108,
332109,
332110,
332111,
332112,
332113,
332114,
332115,
332116,
332117,
332118,
332119,
332120,
332122,
332123,
},
["Ambición creciente"] = {
331960,
332265,
},
["Cólera de Aliothe"] = {
331961,
331964,
},
["Deseo"] = {
331972,
},
["DNT WIP"] = {
331973,
},
["Poción de sanación conmovedora"] = {
331974,
},
["Poción de maná conmovedora"] = {
331978,
},
["Bonus Happiness: +10 [DNT]"] = {
331979,
},
["Theater of Pain Dungeon Intro Conversation"] = {
331981,
},
["Herida debilitante"] = {
331982,
333703,
333709,
},
["Ping 20 (DNT)"] = {
331983,
},
["Vomitón bílico"] = {
331984,
331995,
},
["Reflection of Guilt Cosmetic Missile"] = {
331985,
},
["Cadenas de supresión"] = {
331986,
339274,
339288,
339289,
339305,
339306,
339307,
},
["[DNT] Ping Kleia 01"] = {
331987,
},
["[INTERNAL, DNT] Rage Full"] = {
331988,
},
["Theater of Pain Arena Boss Defeated Conversation"] = {
331990,
},
["[INTERNAL, DNT] Rage Empty"] = {
331991,
},
["Bombardeo dispersivo"] = {
331992,
332150,
336231,
340051,
},
["Theater of Pain Wing Boss Defeated Conversation 01"] = {
332000,
},
["Poción monstruosa"] = {
332001,
332004,
},
["Devorar phantasma"] = {
332002,
333527,
},
["Theater of Pain Wing Boss Defeated Conversation 02"] = {
332003,
},
["[DNT] Validated Accept Conversation"] = {
332005,
},
["Réquiem de Clamaneblina"] = {
332077,
},
["Marcha de Clamaneblina"] = {
332078,
},
["Balada de Clamaneblina"] = {
332079,
},
["Theater of Pain Wing Boss Defeated Conversation 03"] = {
332080,
},
["Bilis abrasiva"] = {
332082,
},
["Bendición soberana"] = {
332083,
351292,
},
["Ciclo de autolimpieza"] = {
332084,
},
["Bloqueo sagrado"] = {
332121,
},
["Horrorscape - TESTING"] = {
332131,
332132,
},
["Piedra de pecados deteriorada"] = {
332134,
},
["Theater of Pain Warlord Boss Approach Conversation"] = {
332135,
},
["Theater of Pain Abom Boss Approach Conversation"] = {
332141,
},
["First Soulweb Conversation"] = {
332144,
},
["Sabotear"] = {
332145,
345358,
345360,
345362,
},
["Second Soulweb Conversation"] = {
332146,
},
["Third Soulweb Conversation"] = {
332147,
},
["Play Sequenced Conversation"] = {
332148,
335811,
},
["Comienzo del encuentro"] = {
332151,
},
["Encuentro fallido"] = {
332152,
},
["Theater of Pain Lich Boss Approach Conversation"] = {
332154,
},
["Giros adicionales"] = {
332158,
},
["Hambre de phantasma"] = {
332159,
},
["[DNT] Horse FX"] = {
332161,
},
["Piedra hambrienta"] = {
332163,
348768,
},
["[DNT] Platform Pet Saver"] = {
332166,
},
["Catalizador de ánima"] = {
332173,
332174,
},
["Mordretha Cosmetic Spawn"] = {
332175,
},
["Credit: Speak with Korenth + Dance [DNT]"] = {
332176,
},
["[DNT] Death Plane P1"] = {
332178,
399503,
399506,
399508,
440442,
463732,
},
["Arremetida de hachas"] = {
332180,
332254,
332289,
332293,
332399,
332442,
},
["Devorar en masa"] = {
332181,
332273,
332292,
},
["[DNT] Necro Zone End Ping"] = {
332182,
},
["Colapso estructural"] = {
332184,
332810,
332811,
332812,
332814,
332815,
332817,
},
["Daga sangrienta"] = {
332185,
332192,
},
["Bolsa batracia"] = {
332186,
332611,
},
["Muerte de jugador"] = {
332187,
332188,
332189,
332193,
},
["Equipo de Isla del Exilio"] = {
332194,
},
["Theater of Pain Mordretha RP Conversation"] = {
332195,
},
["Cimientos colapsantes"] = {
332197,
332241,
},
["Cristal de desplazamiento perpetuo"] = {
332200,
},
["Fragmento humeante de teletransportación"] = {
332201,
332205,
348403,
},
["Modretha Cosmetic Spawn"] = {
332202,
332203,
},
["Canto y baile"] = {
332204,
},
["Vial de sangre mácula"] = {
332206,
332207,
},
["Ring Visual"] = {
332209,
345617,
389796,
},
["Chillavalles pomposo"] = {
332210,
332218,
},
["Cadena para gargones oxidada"] = {
332211,
},
["Emisor oculto"] = {
332212,
},
["Crema facial resplandeciente"] = {
332214,
},
["Ring Credit"] = {
332215,
345618,
},
["Cancel: Everything"] = {
332221,
},
["Cancel: Bird vehicle [DNT]"] = {
332222,
},
["Play Conversation"] = {
332225,
341653,
341654,
341655,
342450,
342451,
342452,
342515,
343631,
343735,
343736,
343921,
344681,
345166,
345173,
345751,
352734,
353141,
353285,
353939,
353940,
356905,
356907,
356961,
358851,
},
["Clear Z'rali"] = {
332226,
},
["[DNT] Ping Mevix"] = {
332227,
},
["Name Override"] = {
332229,
},
["Teletransporte posterior a Cortecruel"] = {
332230,
},
["Ofensiva aérea"] = {
332231,
332233,
332237,
332238,
332249,
332279,
},
["Aceite esencial"] = {
332232,
332234,
},
["¡Iiiiic!"] = {
332235,
},
["Agarre pegajoso"] = {
332236,
},
["Invocar sylvar"] = {
332240,
335579,
},
["Venado rúnico sombrahoja"] = {
332243,
},
["Venado rúnico del heraldo"] = {
332244,
},
["Venado rúnico invernato"] = {
332245,
},
["Venado rúnico sombrahoja encantado"] = {
332246,
},
["Venado rúnico del heraldo encantado"] = {
332247,
},
["Venado rúnico invernato encantado"] = {
332248,
},
["Corredor brillobruma"] = {
332252,
},
["Polilla polumbría de Ardenweald"] = {
332256,
},
["[DNT] Kel'Thuzad Kyrian Ping"] = {
332258,
},
["|CFF34ccebDesastrosa|R"] = {
332259,
},
["|CFF34ccebLimpia|R"] = {
332260,
},
["|CFFdb453dSegura|R"] = {
332261,
},
["|CFFdb453dPeligrosa|R"] = {
332262,
},
["|CFF1b8729Modesta|R"] = {
332263,
},
["|CFF1b8729Lujosa|R"] = {
332264,
},
["Activador de salto"] = {
332270,
},
["Desaparición (con demora)"] = {
332271,
},
["Evaluar debilidad"] = {
332272,
},
["Teletransporte a Las Fauces."] = {
332274,
},
["|CFFfbdd52Bonificación de felicidad|R"] = {
332276,
},
["|CFF34ccebTiempo extra|R"] = {
332277,
},
["Tela de colonia"] = {
332282,
},
["[DNT] Ping - THales"] = {
332283,
},
["[DNT] Maw Portal"] = {
332284,
},
["Possession (DNT)"] = {
332285,
},
["Fallen Tree - Heart - Personal Phase"] = {
332287,
},
["[DNT] Maw Effect"] = {
332290,
},
["Esencia devorada"] = {
332291,
1262534,
},
["Ataques hambrientos"] = {
332294,
332296,
},
["Hambre creciente"] = {
332295,
1229674,
},
["Fallen Tree - Heart - Normal Phase"] = {
332298,
},
["Fallen Tree - Heart - Phase Aura"] = {
332302,
},
["Cancel Fallen Tree - Heart - Phase Aura"] = {
332303,
},
["Planeador zancacielos"] = {
332308,
342503,
},
["Bendición del jinete del sol"] = {
332309,
},
["Proximidad abrasadora"] = {
332311,
341599,
341600,
},
["[DNT] Scouting Marker"] = {
332312,
},
["Asesinos de colonia"] = {
332313,
333439,
333440,
333441,
},
["Recoger mota de la muerte"] = {
332315,
},
["Cosechador de huesos"] = {
332316,
},
["Pisotón destructivo"] = {
332318,
332358,
332845,
347761,
},
["Cosecha de huesos"] = {
332320,
332337,
332346,
},
["Kill Credit: Barrier"] = {
332322,
},
["In Between LightParam (Oribos to Bastion)"] = {
332323,
},
["Ver tormento de Thrall"] = {
332324,
},
["Ping Sylvar"] = {
332325,
332555,
},
["Sacrificio devoto"] = {
332329,
332699,
},
["Pavonearse"] = {
332338,
332339,
},
["Llamado de apareamiento"] = {
332341,
},
["[DNT] Speed Boost"] = {
332342,
421752,
425145,
1217502,
1241902,
1241903,
},
["Cazadores salvajes"] = {
332344,
332345,
},
["Stabbed (DNT)"] = {
332347,
},
["Avoidance Visual"] = {
332352,
},
["Valeshrieker 10% credit [DNT]"] = {
332353,
},
["Cacofonía atronadora"] = {
332354,
},
["CH03: Don't Need Teleporter POI Marker"] = {
332355,
},
["Valeshrieker 20% credit [DNT]"] = {
332356,
},
["Abandon Quest [DNT]"] = {
332359,
344094,
383030,
429497,
450010,
459172,
1219221,
},
["Boss Emote: Twig Snap! [DNT]"] = {
332363,
},
["Bird Tells player to cancel bird vehicle [DNT]"] = {
332364,
},
["Aliento de draco ancestral"] = {
332365,
332366,
332531,
332773,
},
["Dragón de hielo fantasmal"] = {
332367,
},
["Misty Forest Screen FX"] = {
332368,
},
["Stealth Targeter"] = {
332369,
},
["Daño en sigilo"] = {
332370,
},
["Atraer mojo"] = {
332371,
},
["Detectar ánima"] = {
332377,
332383,
332392,
346205,
},
["Derribado fuera de la arena"] = {
332378,
345665,
},
["Invocación de habilidad: Engendro del mal"] = {
332380,
332381,
332382,
},
["Invocación de habilidad: Erupción pestilente"] = {
332384,
332385,
332386,
},
["Invocación de habilidad: Embestida de baba"] = {
332389,
332391,
332395,
},
["Orbe de ánima"] = {
332390,
332393,
332402,
338938,
338952,
342651,
},
["Velaraña"] = {
332397,
},
["Desafío arrasador"] = {
332398,
},
["Devorador de almas de Gladiador pecaminoso"] = {
332400,
},
["Vestigio de esperanza"] = {
332401,
},
["[DNT] Teleport Maw"] = {
332405,
},
["Abalorios de oración profanados"] = {
332407,
},
["Medallón alado"] = {
332409,
},
["Intro Walkway Out of Bounds Knockback"] = {
332411,
},
["Detonación de ánima volátil"] = {
332412,
},
["[DNT] Sundancer Interact Cover"] = {
332418,
},
["[DNT] Ping Sundancer: One Aura"] = {
332419,
},
["[DNT] Ping Sundancer: Both Auras"] = {
332420,
},
["[DNT] Ping Sundancer: No Auras"] = {
332421,
},
["Intercambio ferviente"] = {
332427,
},
["Silla candente"] = {
332428,
},
["Aniquilación concentrada"] = {
332430,
348757,
},
["Alas de Baya Lunar"] = {
332434,
},
["In Between LightParam (Bastion to Oribos)"] = {
332438,
},
["Cimientos desmoronados"] = {
332443,
332444,
345987,
345988,
},
["In Between LightParam (Oribos to Revendreth)"] = {
332445,
},
["In Between LightParam (Revendreth to Oribos)"] = {
332447,
},
["Grab Ara'lon (DNT)"] = {
332454,
},
["Tauralus criado para guerra"] = {
332455,
},
["Tauralus pestilente"] = {
332456,
},
["Tauralus pezuñaósea"] = {
332457,
},
["Containment Cell Visuals"] = {
332458,
340472,
343473,
},
["Tauralus de los Elegidos"] = {
332460,
},
["Eco de Dresaelus"] = {
332461,
348957,
},
["Tauralus criado para guerra acorazado"] = {
332462,
},
["Tauralus pestilente acorazado"] = {
332464,
},
["Tauralus pezuñaósea acorazado"] = {
332466,
},
["Tauralus de los Elegidos acorazado"] = {
332467,
},
["Tajos de barrido"] = {
332473,
332499,
332503,
332752,
332768,
332771,
},
["Energía contagiosa"] = {
332474,
},
["Teletransporte de Oribos a Orgrimmar"] = {
332475,
1282337,
},
["Ping Theotar"] = {
332476,
},
["Colmisangre lomoabrasado"] = {
332478,
},
["Espinazo"] = {
332480,
},
["Rebote de nubes"] = {
332481,
338298,
},
["Calaverón de la Rajahuesos"] = {
332482,
},
["Colmisangre escabroso"] = {
332484,
},
["Horn Fall (DNT)"] = {
332485,
332488,
},
["Teletransporte de Oribos a Ventormenta"] = {
332487,
},
["Hold the Horn (DNT)"] = {
332491,
},
["Llamar a los Cazadores salvajes"] = {
332492,
337361,
345119,
347742,
},
["Holding Chalices [DNT]"] = {
332493,
},
["Hambre de ánima"] = {
332497,
},
["Consumir ánima"] = {
332498,
},
["Calibrando..."] = {
332509,
},
["[DNT] Soothe Spell Override"] = {
332511,
},
["El momento de Bron"] = {
332514,
333950,
333961,
334048,
358136,
359384,
},
["[DNT] Success State Aura"] = {
332515,
},
["Armadura de ánima de centurión"] = {
332516,
},
["Terreno mortal"] = {
332517,
332523,
335180,
348761,
},
["[DNT] Push Mount to Taplist"] = {
332518,
},
["Gran rebote de nubes"] = {
332522,
338301,
},
["Artefactos de recolección"] = {
332524,
},
["Cañón de ánima"] = {
332525,
356100,
},
["Descarga vitalizadora"] = {
332526,
},
["Maintain: Featherlight [DNT]"] = {
332527,
},
["Summon: Featherlight [DNT]"] = {
332528,
},
["Cancel: Featherlight [DNT]"] = {
332529,
},
["Bolsa de ranas"] = {
332530,
},
["Entereza absoluta"] = {
332532,
},
["Incensario almaforjado"] = {
332534,
332536,
},
["Riendas tocadas por las almas"] = {
332539,
},
["Escrito de órdenes antiguo"] = {
332540,
},
["Esencia radiante"] = {
332541,
},
["Broche de almacero"] = {
332542,
},
["Charco entrópico"] = {
332543,
350242,
},
["Anillo de aligeramiento"] = {
332545,
},
["Animar armamentos"] = {
332546,
332547,
},
["Bilis nigromántica"] = {
332548,
},
["PvP Mechanic Boss Emote"] = {
332549,
},
["Escombros en caída"] = {
332551,
332552,
332572,
332660,
332679,
341103,
341190,
341192,
341193,
347766,
347767,
347768,
},
["Hurl Spear 01 (DNT)"] = {
332553,
332554,
},
["Desmontar y actualizar interacciones"] = {
332556,
},
["Infligir agonía"] = {
332560,
},
["Piedras de pecados"] = {
332563,
},
["Patrol [DNT]"] = {
332564,
},
["Patrol: Proc [DNT]"] = {
332565,
},
["Lanza inmovilizante"] = {
332568,
332569,
},
["Togas exánimes"] = {
332573,
},
["Cofre alterado"] = {
332575,
332577,
437334,
437338,
437391,
437392,
437421,
437501,
437542,
437593,
},
["Jugo de crecimiento óseo"] = {
332578,
332580,
},
["Mark of Humiliity / Knowledge: Quest Accept Conversation"] = {
332583,
},
["Hoja insaciable"] = {
332584,
377637,
},
["Credit: Talk to Te'zan [DNT]"] = {
332586,
},
["Ritual estigio"] = {
332591,
353760,
},
["Teoría de la justicia"] = {
332592,
},
["[DNT] Kill Them All Ping"] = {
332593,
},
["Transformación de polilla de Ardenweald"] = {
332595,
332596,
},
["Sinstone Stories [DNT]"] = {
332597,
},
["Brisa rejuvenecedora"] = {
332599,
},
["Credit Trigger Visual"] = {
332604,
},
["Introspección penetrante"] = {
332610,
},
["Nube alergénica"] = {
332613,
},
["Brote de pestilencia"] = {
332614,
332615,
332616,
332617,
348159,
},
["Dolor devastador"] = {
332619,
332620,
332621,
332626,
333223,
339148,
},
["Estrago mortal"] = {
332627,
},
["Honda de acechador"] = {
332628,
},
["Golpe de gracia con una mano"] = {
332631,
},
["Elevator Hook Visual"] = {
332632,
},
["Ride Meat Hook Pet Saver"] = {
332633,
},
["Usar gancho para carne"] = {
332634,
},
["Abandonar gancho para carne"] = {
332637,
},
["Abandonar gancho para carne y carga de salto"] = {
332638,
},
["Luz de gancho para carne"] = {
332641,
},
["Polvo onírico"] = {
332642,
417860,
},
["Tentación en masa"] = {
332643,
337587,
},
["Glide Home Trigger Visual"] = {
332644,
},
["Conjuros de pirofrío"] = {
332651,
},
["Conjuro de escarcha"] = {
332652,
332653,
},
["Conjuro de llamas"] = {
332654,
332655,
},
["Escupitajo de quimera"] = {
332657,
332658,
332659,
338933,
},
["Clear Ember Blast Targeting"] = {
332663,
},
["Abandonar gancho para carne y cancelar salvamascotas"] = {
332667,
},
["Combate glorioso"] = {
332670,
},
["Ping Storage Warden"] = {
332677,
},
["Aproximación a jefe"] = {
332680,
},
["Cosmetic Draw Back In"] = {
332681,
},
["Explosión arrasadora"] = {
332683,
332963,
332989,
359856,
359868,
359869,
364138,
404496,
},
["Pesteador"] = {
332685,
332688,
352135,
352136,
390175,
390178,
},
["Carga de penitencia"] = {
332686,
},
["Venda del camarada caído"] = {
332691,
},
["Trap Armed [DNT]"] = {
332702,
},
["Rune Trap [DNT]"] = {
332704,
332709,
332711,
339383,
339384,
},
["[DNT] Absorb Power"] = {
332713,
332730,
},
["Fuerza de movimiento"] = {
332716,
},
["Tajo de los Rechazados"] = {
332717,
},
["Slime Visual"] = {
332718,
},
["Credit: Talk to Moonberry [DNT]"] = {
332719,
333043,
},
["Explosión maléfica"] = {
332720,
332727,
332729,
332745,
332750,
},
["Top Barrier Visual"] = {
332721,
345060,
},
["Barrera de golpes"] = {
332722,
},
["Bottom Barrier Visual"] = {
332726,
345061,
354135,
},
["Mugre debilitante"] = {
332731,
},
["Invocando malignos"] = {
332732,
},
["Avivar la venganza"] = {
332733,
332738,
332741,
332765,
},
["Lentes de Atracoscuro"] = {
332739,
},
["Abom Trash Missile Gauntlet Target Aura"] = {
332743,
},
["¡Infectado!"] = {
332748,
344401,
},
["Interact (Summon Wicklick) [DNT]"] = {
332751,
},
["Tácticas superiores"] = {
332753,
332922,
332926,
},
["Firme y de pie"] = {
332754,
333083,
333085,
333087,
333089,
},
["Cuerpo irrompible"] = {
332755,
},
["Líder de la expedición"] = {
332756,
332862,
},
["Kaal Stone Phase End Conversation"] = {
332757,
},
["Reverse Cast Ride: Waiter [DNT]"] = {
332759,
},
["Cosmetic Can't Heal Kael'thas Shader"] = {
332760,
},
["Explosión exterminadora"] = {
332761,
332763,
332774,
},
["Dije grabado por el Vacío"] = {
332762,
332764,
},
["Teleport: Waiter Vehicle [DNT]"] = {
332767,
},
["Limpieza poderosa"] = {
332770,
342989,
342990,
343578,
},
["Sombra embotellada"] = {
332775,
332784,
},
["Teleport Cheat (DNT)"] = {
332779,
337452,
},
["Teletransporte inicial"] = {
332780,
332781,
},
["[DNT] Event Incrementer"] = {
332782,
332822,
},
["Servir pastel"] = {
332783,
},
["Prueba de pureza"] = {
332785,
333168,
},
["Trigger NPCs (DNT)"] = {
332786,
},
["Arremetida de Mortojo"] = {
332788,
},
["Sediento"] = {
332789,
441408,
1287967,
},
["Holding Bastion Bottle [DNT]"] = {
332791,
},
["Delicadeza fatal"] = {
332793,
332794,
332795,
332796,
332797,
},
["Faro de sangre"] = {
332799,
332802,
},
["Visor de pendraco"] = {
332800,
332801,
},
["Mazo de la sentencia definitiva"] = {
332803,
},
["Juzgado: Indigno"] = {
332804,
377744,
},
["Juzgado: Digno"] = {
332805,
377746,
},
["Distintivo de Dechado demente"] = {
332806,
},
["Pluma despiadada"] = {
332807,
333107,
},
["Égida destrozada de pendraco"] = {
332808,
},
["Escort (DNT)"] = {
332809,
333329,
},
["[DNT] Visual State"] = {
332816,
},
["Servir bebidas"] = {
332818,
345368,
345370,
},
["Theater of Pain End of Dungeon RP Conversation"] = {
332819,
},
["¡Déjenme pasar!"] = {
332820,
},
["Entrega urgente"] = {
332821,
},
["Aura de habitación de margrave"] = {
332823,
},
["Absorbiendo impurezas"] = {
332824,
},
["Rejuvenecimiento de los Cazadores salvajes"] = {
332825,
},
["Ataques despiadados"] = {
332833,
332835,
},
["Conversation: Stew [DNT]"] = {
332837,
},
["Interrogating [DNT]"] = {
332840,
},
["Conversation: Boxty [DNT]"] = {
332843,
},
["Reflejo: Devastar"] = {
332849,
333210,
},
["Resonar"] = {
332851,
332852,
333335,
333336,
342506,
342511,
342514,
343574,
343575,
344407,
351340,
},
["Invocar bocados limosos"] = {
332854,
332858,
339212,
339220,
},
["En la arena de Cortecruel"] = {
332859,
},
["Resguardo de Atracoscuro"] = {
332861,
},
["Cosechado"] = {
332867,
343187,
},
["Grieta de puerta falsa"] = {
332868,
332875,
332878,
332893,
},
["Artefacto resplandeciente"] = {
332874,
},
["Sustraer pensamientos"] = {
332877,
},
["Cartera de polvos de alma"] = {
332880,
},
["Stage 2 [DNT]"] = {
332881,
},
["Alatemible horroroso"] = {
332882,
},
["Clear Greater Castigation Targeting"] = {
332885,
},
["Credit: Talk to Moonberry again after RTC [DNT]"] = {
332886,
},
["Montón de cenizas humeantes"] = {
332887,
332896,
},
["Furia del cosechador"] = {
332888,
332890,
332891,
},
["Recipiente de alma agotada"] = {
332897,
},
["Espejo"] = {
332898,
},
["Close [DNT]"] = {
332901,
},
["Estridador fortificado"] = {
332903,
},
["Alatemible de Cosechador"] = {
332904,
},
["Volador del Pantano del Fin"] = {
332905,
},
["Ping - Stage 1 [DNT]"] = {
332906,
},
["Cúmulo de raíces marchitas"] = {
332907,
},
["PH Devourer Mite (Green)"] = {
332908,
},
["Conversación: Draven se acerca"] = {
332914,
},
["Conversing [DNT]"] = {
332916,
},
["Pilum de ánima"] = {
332918,
332980,
332988,
},
["Gargon de la inquisición"] = {
332923,
},
["Atizador teñido de sangre"] = {
332924,
},
["Gargon de Caída del Pecado"] = {
332927,
},
["Tormenta succionante"] = {
332928,
332929,
332934,
384187,
384265,
384267,
},
["Gargon de la cripta"] = {
332932,
},
["Doing Ritual (DNT)"] = {
332933,
},
["Center Barrier Visual"] = {
332935,
},
["Victory Trigger Visual"] = {
332938,
},
["Terminar teletransporte"] = {
332945,
},
["Hongo explosivo"] = {
332946,
1221965,
1221974,
1286106,
},
["Broche de pendraco"] = {
332947,
332948,
},
["Gargon de batalla del deseo"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Mordedura de mandíbula de tuétano"] = {
332955,
},
["Body Zapper"] = {
332958,
},
["Glow (DNT)"] = {
332959,
332994,
},
["Body Zap"] = {
332960,
332983,
},
["¡Jinetes, al ataque!"] = {
332962,
332971,
332972,
},
["[DNT] Despawn Boss Memory"] = {
332964,
},
["Fragmentos devastadores"] = {
332965,
},
["Trap Door Rift No Actions"] = {
332970,
},
["Marcar a Ara'lon"] = {
332973,
},
["Muerte de drust"] = {
332974,
},
["[DNT] Marileth Flashback RP"] = {
332975,
},
["[DNT] Miso Flashback RP"] = {
332976,
},
["[DNT] Set World State: Boss 1"] = {
332977,
},
["[DNT] Icecrown Teleporter Visual"] = {
332978,
},
["Lanza atrapante"] = {
332981,
332985,
332990,
337770,
338336,
},
["Plaga paralítica"] = {
332984,
},
["Reluciente"] = {
332986,
},
["Dreamweaver Knocked Back (DNT)"] = {
332987,
},
["Polvo abrasivo"] = {
332993,
},
["Nightmares (DNT)"] = {
332996,
332999,
},
["[DNT] Teleport: Icecrown Lower"] = {
332997,
},
["Summon: Attacker [DNT]"] = {
332998,
},
["Disolución del aspirante"] = {
333001,
},
["Marca vulgar"] = {
333002,
},
["Bandera de facción"] = {
333004,
342843,
},
["Summon: Poison [DNT]"] = {
333005,
},
["Veneno adormecedor"] = {
333009,
},
["Veneno salvaje"] = {
333010,
409651,
},
["Runa del guardián de la hoja"] = {
333011,
333192,
333240,
},
["Liberar veneno"] = {
333015,
},
["Aura de Stradama"] = {
333016,
},
["[DNT] Ping Units to Despawn"] = {
333019,
},
["Gargon de batalla lapidario"] = {
333021,
},
["Encarcelamiento de Jaina"] = {
333022,
},
["Gargon de batalla Silessa"] = {
333023,
},
["Ídolo de almas perdidas"] = {
333024,
},
["Atiborrador leal"] = {
333027,
},
["Vendas de manos malditas"] = {
333029,
333037,
},
["Encantamiento febril"] = {
333030,
333049,
383810,
383811,
},
["Esporas sanadoras"] = {
333032,
1246010,
1256523,
},
["Ojo de cristal de la perfección"] = {
333038,
},
["Puños irrompibles"] = {
333041,
},
["Explosión perpetua contenida"] = {
333042,
356259,
364938,
},
["Sostener lata de ánima"] = {
333044,
},
["Prueba de humildad"] = {
333045,
},
["Trap Door Rift Safe Fall"] = {
333046,
},
["Summon: Ysera Escort Cradle [DNT]"] = {
333050,
333053,
},
["Cancel: spirit cradle [DNT]"] = {
333056,
},
["Visual de puerta"] = {
333058,
},
["Alcance de Xandria"] = {
333059,
333062,
333065,
333092,
},
["Prueba de valor"] = {
333063,
},
["Teletransportar cadáver de jefe - Guerrero"] = {
333064,
},
["Cazador de runas"] = {
333067,
},
["Prueba de sabiduría"] = {
333068,
},
["Prueba de lealtad"] = {
333070,
333909,
334070,
},
["Ataque despiadado"] = {
333071,
333072,
333088,
},
["Teletransportar cadáver de jefe - Brujo"] = {
333073,
},
["Teletransportar cadáver de jefe - Mago"] = {
333075,
},
["Aura atrapante"] = {
333077,
},
["Anima Crystal [DNT]"] = {
333079,
},
["Encantamiento de arma de runas"] = {
333080,
},
["[DNT] Ping Shade: Low Health"] = {
333082,
333086,
},
["Lanza de la oscuridad"] = {
333090,
333091,
},
["Cristal de contención inestable"] = {
333093,
},
["Ceremonia de premiación"] = {
333094,
333205,
333749,
334384,
},
["Holding Ooze [DNT]"] = {
333106,
},
["Formality: -5 [DNT]"] = {
333112,
},
["Del crepúsculo y el amanecer"] = {
333121,
337746,
385125,
409436,
409439,
409441,
},
["Bendición del crepúsculo"] = {
333123,
337757,
385126,
443482,
458879,
470592,
1241945,
},
["Piedra de añublo"] = {
333124,
},
["Escena de jaulas"] = {
333125,
333126,
333127,
333128,
333129,
333130,
333131,
333132,
333133,
333134,
333135,
},
["Trap Door RP  Necromancer Cosmetics"] = {
333138,
},
["Teletransportar jugadores al centro"] = {
333139,
},
["Cosmético - Torta y sombrero de fiesta de baba"] = {
333140,
},
["Ping Dreamweaver (DNT)"] = {
333142,
},
["Fungus: Quest Complete [DNT]"] = {
333143,
},
["Clear Rapid Strikes Targeting"] = {
333150,
},
["Cosmético - Sombrero de fiesta de nigromante"] = {
333151,
},
["Dreamweaver Convo (DNT)"] = {
333152,
345388,
},
["Dreamweaver Ping (DNT)"] = {
333154,
},
["Escena de cliente - Piso de la arena"] = {
333156,
},
["Sustancia volátil"] = {
333157,
333162,
333173,
},
["Modesta"] = {
333163,
},
["Sinister Reflection (Disarm While Hidden) [DNT]"] = {
333165,
},
["Rompecielos fundido"] = {
333167,
333170,
333182,
},
["Coraza volátil"] = {
333178,
333252,
343627,
},
["[DNT] Send Event: Reward Collected"] = {
333180,
},
["Light Params: Lobby"] = {
333183,
},
["Sudario feérico"] = {
333184,
333487,
344012,
},
["Serving Platter [DNT]"] = {
333185,
},
["Sostener jarra"] = {
333191,
},
["Interface Aura + Timer"] = {
333193,
},
["Cancel Interface Aura + Timer"] = {
333194,
},
["[DNT] Jump"] = {
333197,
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
["[DNT] Set World State: Win Encounter"] = {
333198,
},
["Levantamiento necrótico"] = {
333199,
333216,
1306112,
1306114,
1306115,
1306117,
1306205,
},
["[DNT] Leave Encounter"] = {
333200,
347051,
347052,
347057,
},
["Forge Permission Slip [DNT]"] = {
333202,
},
["Hongostado"] = {
333203,
333204,
},
["[DNT] POI Condition"] = {
333208,
},
["Escarpines del heraldo"] = {
333209,
333780,
333907,
333916,
335836,
345406,
},
["Enfrentarse a los recuerdos"] = {
333211,
333274,
333275,
333277,
333278,
333279,
333280,
333282,
333283,
},
["Talismán de entereza"] = {
333220,
333226,
337260,
},
["Limpiar impurezas"] = {
333224,
},
["Ira imperecedera"] = {
333227,
352355,
354848,
355297,
356490,
356492,
},
["Grashaal Stone Phase End Conversation"] = {
333228,
},
["Tridente del eco de las profundidades"] = {
333230,
336818,
337204,
345409,
},
["Muerte abrasadora"] = {
333231,
333292,
},
["Activar ataduras"] = {
333232,
},
["[DNT] Summon Impurity"] = {
333233,
},
["Acometida con cuernos"] = {
333234,
333235,
},
["Residuo emocional"] = {
333239,
},
["Rabieta enfurecida"] = {
333241,
333242,
449339,
},
["Hostigador"] = {
333243,
333250,
333641,
333643,
333673,
333680,
},
["Tromba ascendente"] = {
333244,
333307,
333318,
361276,
},
["Ride Random Dancer Vehicle [DNT]"] = {
333245,
},
["Aggro [DNT]"] = {
333257,
},
["Hacha arrojadiza maldraxxi"] = {
333259,
333260,
333272,
333273,
},
["Aprender plano"] = {
333263,
333378,
333380,
333383,
335616,
335623,
},
["Creación: Tridente del eco de las profundidades"] = {
333265,
},
["Creación: Talismán de entereza"] = {
333266,
},
["Smoke [DNT]"] = {
333267,
414632,
1292091,
1303985,
},
["Smoke (Ground) [DNT]"] = {
333268,
},
["Interact (Send Event) - House Briarbane [DNT]"] = {
333269,
},
["Playing Lute [DNT]"] = {
333271,
},
["Arremetida enloquecida"] = {
333276,
},
["Recuerdos acorazados"] = {
333284,
344953,
},
["Recuerdo veloz"] = {
333285,
},
["Recolección profética"] = {
333286,
343181,
},
["Playing Violin [DNT]"] = {
333291,
},
["Vientos de la muerte"] = {
333294,
333297,
},
["Bone Spear Cosmetic"] = {
333295,
335299,
},
["Maldición de desolación"] = {
333299,
333300,
333301,
},
["Sentidos agudos"] = {
333302,
434734,
440798,
441951,
},
["[DNT] Collect Rune of Banded Strength"] = {
333303,
},
["Activate Stage Element [DNT]"] = {
333310,
},
["Vial de Sustancia volátil"] = {
333311,
333379,
},
["Bendición del Rey del Sol"] = {
333313,
333314,
333315,
383882,
383886,
},
["Transform: Soul [DNT]"] = {
333316,
},
["Ruta de transporte 1 a 2 derecha"] = {
333317,
},
["Llama de Agthia"] = {
333320,
333363,
333364,
333365,
},
["Quest Complete: Flute [DNT]"] = {
333321,
},
["Emocionante"] = {
333322,
},
["Quest Complete: Violin [DNT]"] = {
333323,
},
["Quest Complete: Lute [DNT]"] = {
333326,
},
["Albura corrupta"] = {
333327,
},
["Fragmentos de huesos fosilizados"] = {
333334,
333337,
},
["Vara elemental astillada"] = {
333339,
333340,
},
["Cofre resonante"] = {
333341,
333342,
333343,
333345,
333346,
333347,
333650,
333651,
333652,
333653,
333654,
},
["Reloj de polvos de alma"] = {
333344,
},
["Hoja cristalina"] = {
333348,
},
["Tallo con espinas sangrientas"] = {
333349,
},
["Echando"] = {
333350,
1244485,
1244486,
1244491,
1244492,
},
["Espíritu valeroso"] = {
333351,
},
["Semillas de crecimiento desenfrenado"] = {
333352,
356218,
358945,
364735,
},
["Guantelete manchado de sangre"] = {
333355,
},
["Conducto elemental"] = {
333357,
356250,
364734,
390388,
390393,
1262845,
},
["Esclavitud oscura"] = {
333358,
},
["Safety Net (DNT)"] = {
333361,
},
["Vial de escarcha exánime"] = {
333362,
344618,
345411,
},
["Corazón de elemental cristalizado"] = {
333366,
333371,
333375,
},
["Disfraz de la Casa Cólera"] = {
333367,
333369,
333370,
},
["Canalización drust"] = {
333368,
},
["Ampolla de serenidad"] = {
333372,
344884,
344918,
345413,
},
["Égida forjada con espíritus"] = {
333374,
343950,
343972,
344013,
345410,
},
["Marca maligna"] = {
333377,
},
["[DNT] Encounter Complete Ping"] = {
333381,
},
["[DNT] Quest Credit to Tap List"] = {
333382,
334120,
},
["¡Fuera de aquí!"] = {
333384,
334050,
1219452,
1220604,
},
["Invitado bienvenido"] = {
333385,
},
["Acumulador tóxico"] = {
333388,
},
["¡Necesito comer!"] = {
333392,
342746,
},
["Conversation: Decline Transformation [DNT]"] = {
333404,
},
["Doble de Zena"] = {
333405,
},
["Summon Iven [DNT]"] = {
333408,
},
["Teleport: Iven Vehicle [DNT]"] = {
333409,
},
["Práctica de baile"] = {
333410,
},
["Reverse Cast: Iven Ride [DNT]"] = {
333411,
},
["Ráfaga arrogante"] = {
333427,
},
["Cobro exacto"] = {
333435,
333436,
},
["Matar al jugador"] = {
333446,
333447,
333448,
},
["Lich Wing Taxi Cosmetic"] = {
333451,
},
["Cancel Lich Wing Taxi Cosmetic and Pacify"] = {
333452,
},
["Taxi Path 1 to 2 Right - Return"] = {
333453,
},
["Ruta de transporte 1 a 2 izquierda"] = {
333454,
},
["Taxi Path 1 to 2  Left - Return"] = {
333455,
},
["Taxi Path - 2 Right to 3"] = {
333456,
},
["Taxi Path - 2 Right to 3 - Return"] = {
333457,
},
["Taxi Path - 2 Left to 3"] = {
333458,
},
["Taxi Path - 2 Left to 3 - Return"] = {
333459,
},
["Taxi Path - 3 to 4 Left"] = {
333460,
},
["Taxi Path - 3 to 4 Left - Return"] = {
333461,
},
["Taxi Path - 3 to 4 Right"] = {
333462,
},
["Taxi Path - 3 to 4 Right - Return"] = {
333463,
},
["Taxi Path - 4 Left to 5"] = {
333464,
},
["Taxi Path - 4 Left to 5 - Return"] = {
333465,
},
["Taxi Path - 4 Right to 5"] = {
333466,
},
["Taxi Path - 4 Right to 5 - Return"] = {
333467,
},
["Taxi Path - 5 to 6"] = {
333468,
333826,
},
["Taxi Path - 5 to 6 - Return"] = {
333469,
},
["Corona del enterrador"] = {
333471,
},
["Examinar cuerpo"] = {
333473,
333474,
333475,
},
["Corte de tripas"] = {
333477,
333478,
},
["Escupir enfermedad"] = {
333479,
},
["Contrato vil quemado"] = {
333480,
},
["Ara'lon"] = {
333491,
334451,
},
["Icor necrótico"] = {
333492,
},
["Interact  (Summon Battle Ready Tauralus)"] = {
333494,
},
["Mechero vil"] = {
333496,
333497,
},
["Polen de rosal temible"] = {
333498,
333542,
333597,
},
["Invocar a Ta'lani"] = {
333499,
},
["Poder de Pícaro"] = {
333500,
},
["Faltriquera de ceniza de alma"] = {
333501,
},
["Entidad escurridiza"] = {
333502,
},
["Primeros pasos"] = {
333503,
333504,
},
["Púa de ruptura"] = {
333505,
},
["Ataque en cadena incesante"] = {
333506,
333507,
},
["La última cuchilla"] = {
333508,
},
["Pergamino de advertencia"] = {
333509,
},
["Grasa deslizante"] = {
333510,
},
["Polvo de sombras vigorizante"] = {
333511,
340080,
382523,
},
["Geodas de ónice inquietas"] = {
333512,
},
["Generador I"] = {
333513,
333514,
},
["Skip to Tribute [DNT]"] = {
333515,
},
["Problem 1: Losing Control [DNT]"] = {
333516,
},
["Problem 2: Losing Confidence [DNT]"] = {
333517,
},
["Problem 3: Confused [DNT]"] = {
333518,
},
["Guiar a Iven"] = {
333519,
},
["Alentar a Iven"] = {
333520,
},
["Da indicaciones a Iven"] = {
333521,
},
["Sígueme a mí"] = {
333522,
},
["Canalización de monstruo drust"] = {
333525,
},
["Aceite de unción"] = {
333530,
},
["Jabalina trozacorazones"] = {
333533,
339375,
339378,
339510,
},
["Fuente de rejuvenecimiento"] = {
333535,
},
["Ping Corpsehound"] = {
333536,
},
["Golpes oportunos"] = {
333537,
333540,
333541,
342055,
},
["Theater of Pain Storm Visual"] = {
333538,
},
["Bump Random Dancer [DNT]"] = {
333539,
},
["Catalizador de creación"] = {
333545,
},
["Faro de resonancia de pretora"] = {
333546,
},
["Cristal buscaalmas"] = {
333547,
},
["Llave rendicinérea"] = {
333548,
},
["Guardia de la humildad"] = {
333549,
336663,
},
["Cebo 10"] = {
333550,
},
["Ping Self - At Vehicle Delivery (DNT)"] = {
333551,
336656,
},
["Aliento del Intersticio Despiadado"] = {
333553,
},
["Pluma de dragón"] = {
333554,
},
["[DNT] Ping Nearby Memory"] = {
333555,
},
["[DNT] Small Memories Trigger"] = {
333556,
},
["Ping - Stage 5 [DNT]"] = {
333557,
},
["[DNT] Transform Ping"] = {
333559,
},
["Camino de codicia"] = {
333560,
333563,
333564,
347319,
},
["Tentáculos de pesadilla"] = {
333561,
333608,
},
["[DNT] Jump Charge Dest"] = {
333562,
},
["Announce Conversation"] = {
333573,
333574,
333576,
},
["Ecos de Mort'regar"] = {
333575,
},
["Event Ends Conversation"] = {
333577,
333578,
333586,
333587,
333588,
333589,
},
["El poder de la Parte alta"] = {
333579,
},
["¡Corrida pecaminosa!"] = {
333580,
},
["Lazo retorcido"] = {
333585,
},
["Yunque del Rompeorgullo"] = {
333598,
333599,
},
["[DNT] Ping: Darion Exit Portal"] = {
333603,
},
["Ritual óseo"] = {
333604,
333613,
},
["[DNT] Teleport: Acherus"] = {
333607,
},
["[DNT] Summon Death Gate"] = {
333609,
},
["[DNT] Ping Rift"] = {
333611,
334379,
},
["[DNT] Shadow Teleport Effect"] = {
333617,
},
["Destilación de pecado"] = {
333620,
333621,
},
["Disfraz poseído"] = {
333625,
},
["Despedazamiento óseo"] = {
333630,
},
["Ecos torturados"] = {
333631,
333632,
333633,
333634,
333637,
},
["[DNT] Final Harvest Eligible"] = {
333636,
333639,
},
["[DNT] Final Harvest Ping"] = {
333638,
},
["Mordretha Cosmetics"] = {
333640,
},
["Oribos - Portal to Zones - Ardenweald - TEMP"] = {
333646,
},
["Scenario End [DNT]"] = {
333647,
333649,
},
["Water Sphere (Large) [DNT]"] = {
333655,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333656,
333658,
333659,
333660,
},
["Kill Credit: Autumnal Rise Investigated"] = {
333662,
},
["Despawn Bunny Clones [DNT]"] = {
333663,
},
["Furia de Theotar"] = {
333666,
},
["Anims: Fly -> Swim (Stoneborn)"] = {
333667,
},
["Sospecha creciente"] = {
333668,
},
["Despawn All Bunny Clones [DNT]"] = {
333671,
},
["Maw Jump to Revendreth Dip"] = {
333674,
},
["Las Fauces: Salto a Cuesta Revendreth"] = {
333675,
},
["Uno de tres"] = {
333683,
333685,
333686,
},
["Baba de gorm"] = {
333684,
},
["Eliminar pila"] = {
333691,
333884,
},
["Burbuja ligera"] = {
333692,
403077,
},
["[DNT] Scroll 01"] = {
333694,
},
["[DNT] Scroll 02"] = {
333695,
},
["[DNT] Scroll 03"] = {
333696,
},
["[DNT] Scroll 04"] = {
333697,
},
["[DNT] Scroll 05"] = {
333698,
},
["[DNT] Scroll 06"] = {
333699,
},
["Diving Plank [DNT]"] = {
333700,
333702,
333970,
},
["[DNT] Send Event: Spawn Echo"] = {
333701,
},
["Interact (Summon Gorm) [DNT]"] = {
333704,
},
["Teleport: Gorm Vehicle [DNT]"] = {
333705,
},
["Reverse Cast Ride: Gorm [DNT]"] = {
333707,
},
["Mordedura decrépita"] = {
333711,
},
["Despawn Upset House Briarbane [DNT]"] = {
333715,
},
["Explosión maligna"] = {
333716,
1280189,
1280199,
1286872,
},
["Baraja de la Luna Negra: Reposo"] = {
333721,
},
["Ride Balthazar (DNT)"] = {
333727,
},
["Golpe óseo"] = {
333728,
},
["Guardatrol"] = {
333729,
},
["Portal a Tirna Vaal"] = {
333730,
},
["Reposo agradable"] = {
333732,
},
["Red de reposo"] = {
333734,
},
["Arrow Pointing [DNT]"] = {
333738,
333754,
},
["Animación de aturdimiento"] = {
333741,
},
["Shared Ping 1 [DNT]"] = {
333744,
},
["Barrel Piles [DNT]"] = {
333746,
},
["Shared Ping 2 [DNT]"] = {
333750,
},
["Burrowing [DNT]"] = {
333752,
},
["Escape Tunnel [DNT]"] = {
333753,
},
["Shared Ping 3 [DNT]"] = {
333758,
},
["Delantal de cuero"] = {
333759,
333760,
},
["Boleadoras de caza"] = {
333761,
},
["Vial de veneno inadvertido"] = {
333763,
333764,
345373,
},
["Cargas de distracción"] = {
333765,
333766,
333767,
348267,
},
["Curiosidad macabra"] = {
333771,
333772,
},
["Desaparición del clon personal"] = {
333776,
},
["[DNT] Placeholder: Dusty Burrows"] = {
333778,
},
["Mirada humilde"] = {
333779,
},
["[DNT] Send Event: Turn in Tome"] = {
333781,
},
["[DNT] Soul Snack"] = {
333782,
333784,
},
["Borlas de tendón"] = {
333786,
},
["Fortaleza explosiva"] = {
333791,
333792,
},
["Arañuelo ruborizado"] = {
333794,
},
["Colerezno"] = {
333795,
},
["Engendro de luz vinculado"] = {
333796,
346419,
},
["Tomo animado"] = {
333797,
},
["Tiempo de reutilización de Cepa ardiente/Inyección de baba"] = {
333798,
},
["Ciénago primordial"] = {
333799,
},
["Alma apesumbrada"] = {
333800,
},
["Petromaligno atrapado"] = {
333803,
},
["Mensajero de la corte"] = {
333804,
},
["¡Sacúdetelo!"] = {
333810,
},
["Polen temible"] = {
333811,
343889,
},
["Dal"] = {
333819,
},
["Tomo antiguo"] = {
333821,
},
["Montando a Balthazar"] = {
333824,
},
["Ping Delivery Trigger Bunny (DNT)"] = {
333825,
},
["Invocar fungio"] = {
333828,
},
["Fungio"] = {
333829,
},
["Furor fungálido"] = {
333831,
},
["Aliado fungio"] = {
333833,
},
["Golpes rápidos"] = {
333839,
383459,
424161,
},
["Cosecha abundante"] = {
333842,
333844,
339185,
},
["Impacto desequilibrante"] = {
333845,
},
["Tinta roja"] = {
333846,
333847,
},
["Produce gres de gorm"] = {
333848,
},
["Buscador de cardo"] = {
333851,
333853,
},
["Recoger polen"] = {
333852,
417845,
},
["Hongo ancla"] = {
333854,
347313,
},
["Desbloquear gorro de mascota"] = {
333855,
},
["Grímpola repugnante"] = {
333858,
333860,
350605,
},
["[DNT] Drag Soul"] = {
333859,
},
["Hoja rebotadora"] = {
333861,
},
["[DNT] Carry Treasure"] = {
333862,
},
["Cachorro de alatemible oscuro"] = {
333863,
},
["Cachorro de alatemible carmesí"] = {
333865,
},
["Acceso remoto a la red de teletransporte"] = {
333866,
},
["Hechizo de seguimiento de la red de teletransporte"] = {
333867,
},
["Cachorro de alatemible violeta"] = {
333868,
},
["Red de teletransportación remota"] = {
333873,
333886,
},
["Señal elísea"] = {
333876,
333877,
},
["[DNT] Summon Chest"] = {
333880,
334123,
366725,
411166,
411704,
411728,
},
["[DNT] Flag Quest: Tap List"] = {
333881,
},
["Baraja de la Luna Negra: Podredumbre"] = {
333885,
},
["Area Trigger [DNT]"] = {
333888,
399280,
1223714,
1237254,
1248102,
},
["Red vorkai"] = {
333890,
351876,
},
["Fetiche de odio"] = {
333891,
333892,
},
["Elixir potenciado por feéricos"] = {
333893,
},
["Investigar cuerpo"] = {
333894,
346768,
444751,
},
["Nivel 1 de la red de teletransporte"] = {
333896,
},
["Secreción vil"] = {
333897,
},
["Nivel 2 de la red de teletransporte"] = {
333898,
},
["Nivel 3 de la red de teletransporte"] = {
333899,
},
["Dusty Burrows - Cave 1 - Phase Enter"] = {
333900,
},
["Dusty Burrows - Cave 1 - Phase Leave"] = {
333901,
},
["Alma desbocada"] = {
333903,
333905,
333906,
333928,
334915,
},
["Todólogo"] = {
333910,
},
["Hierro de marcar"] = {
333911,
},
["Llama de devoción"] = {
333912,
333959,
},
["Laceración maligna"] = {
333913,
},
["Esencia sombría"] = {
333917,
333926,
},
["Bendición de lealtad"] = {
333918,
333922,
333924,
},
["Lámpara de feeris"] = {
333923,
},
["Catalizador de sobrecrecimiento"] = {
333927,
},
["Mordedura elemental"] = {
333931,
},
["Flopping [DNT]"] = {
333933,
},
["Martillo de génesis"] = {
333935,
333943,
347685,
},
["Empuñadura xiloviva"] = {
333937,
},
["[DNT] Building Anima"] = {
333942,
},
["Distorsión necrótica"] = {
333944,
333962,
},
["Ánima desbordante"] = {
333945,
339080,
},
["Desplegar proveedor"] = {
333947,
333960,
356463,
356464,
},
["Draven Vehicle Aura"] = {
333948,
},
["Semilla silvestre petrificada"] = {
333949,
333953,
},
["Llevar mero"] = {
333952,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Dusty Burrows - Cave 2 - Phase Enter"] = {
333955,
},
["Dusty Burrows - Cave 2 - Phase Leave"] = {
333958,
},
["Bron's Watch"] = {
333963,
},
["Enseñar punto de vuelo de Oribos"] = {
333965,
},
["Interact (Summon Niya) [DNT]"] = {
333967,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["ForceCast: Pick Me Up [DNT]"] = {
333972,
333991,
},
["ReverseCast: Pick Me Up [DNT]"] = {
333973,
},
["Grieta del gladiador"] = {
333975,
347645,
},
["Reflejo: Masacrar"] = {
333978,
333980,
},
["Absorption Aura (DNT)"] = {
333981,
},
["Soul Absorb (DNT)"] = {
333982,
},
["UI: Carrying Grouper [DNT]"] = {
333983,
},
["Cancel: UI: Carrying Grouper [DNT]"] = {
333984,
},
["Ataque sacrificial"] = {
333985,
},
["Salto apresurado"] = {
333986,
333988,
},
["ReverseCast: Collecting [DNT]"] = {
333990,
},
["Llevar gormulino"] = {
333992,
},
["UI: Carrying Gormling [DNT]"] = {
333993,
},
["Cancel: UI: Carrying Gormling [DNT]"] = {
333994,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["Registro incriminador"] = {
333996,
},
["Cabezazo aplastante"] = {
333997,
445581,
},
["Tunneling [DNT]"] = {
333998,
},
["Dusty Burrows - Matriarch's Den - Phase Enter"] = {
334000,
},
["Actualizar marcador"] = {
334001,
},
["Barrera del Templo de la Lealtad"] = {
334003,
},
["Salto reverberante"] = {
334004,
334009,
334093,
334094,
334106,
334110,
334129,
337644,
339164,
339165,
342566,
344310,
},
["Piedra de pecados perpetua"] = {
334005,
},
["Estandarte de guerra de la gladiadora"] = {
334006,
334007,
340404,
},
["Z'rali Riding Player Mod Scale Aura"] = {
334011,
},
["Delivering Supplies [DNT]"] = {
334013,
},
["Z'rali Rides Player Riding Aura"] = {
334014,
},
["[DNT] Maw Dissolve In"] = {
334018,
},
["Arremetida sanguinaria"] = {
334023,
334025,
385832,
385833,
385834,
397099,
},
["Drop Target [DNT]"] = {
334026,
},
["Colocar conducto de estigia"] = {
334027,
},
["Ataduras del aspirante"] = {
334030,
334040,
},
["Visibilidad de puerta"] = {
334031,
334032,
334258,
334259,
334260,
},
["Asalto de magma"] = {
334033,
},
["Ensamblaje inestable"] = {
334034,
},
["Comprobación Z periódica de Z'rali"] = {
334035,
},
["Ping Vehicle [DNT]"] = {
334037,
1245741,
1245861,
},
["Invocar agonía fusionada"] = {
334041,
},
["[DNT] Summon Weapon"] = {
334042,
},
["Emoción de Cueva de la matriarca 2"] = {
334044,
334045,
},
["Knockback [DNT]"] = {
334047,
454715,
464679,
465455,
471995,
},
["Augurios siniestros"] = {
334049,
},
["Ráfaga pútrida"] = {
334058,
347047,
472355,
1245593,
},
["Embudo mortal"] = {
334061,
},
["Aparición de zombi"] = {
334062,
},
["Desenterrar alma"] = {
334063,
},
["Eyección volátil"] = {
334064,
334191,
334228,
334266,
336408,
336413,
336467,
338614,
338619,
338621,
339257,
1226110,
1226111,
1226165,
},
["Mentoría"] = {
334066,
334067,
334068,
334069,
},
["Soulkeeper Enter (DNT)"] = {
334074,
334075,
},
["Núcleo sombrío"] = {
334076,
},
["[DNT] Equip Herald's Footpads"] = {
334078,
},
["Una canción oscura"] = {
334080,
334081,
335814,
335822,
},
["Absorción"] = {
334083,
414076,
},
["Release (DNT)"] = {
334086,
},
["Toxina llameante"] = {
334089,
334090,
},
["Niebla cáustica"] = {
334091,
334092,
},
["Mostrar"] = {
334095,
334098,
334115,
334116,
334118,
334121,
334122,
334124,
334125,
334126,
334127,
334164,
334165,
1286089,
1286092,
},
["Carry Revendreth Barrel [DNT]"] = {
334102,
},
["[DNT] Ping Hand of Courage"] = {
334104,
},
["9.0 PvP Power"] = {
334108,
},
["[DNT] Ping Hand of Courage - Pause"] = {
334113,
},
["[DNT] Pause Control Aura"] = {
334114,
},
["[DNT] Stone Explosion"] = {
334117,
},
["Furia atroz"] = {
334128,
},
["Erupción resonante"] = {
334130,
344495,
344496,
344500,
344682,
344685,
344710,
344718,
344719,
},
["Runa vantus: Sir Denathrius"] = {
334131,
334136,
},
["Runa vantus: Montero Altimor"] = {
334132,
334137,
},
["Vadeadora tranquila"] = {
334138,
},
["Garza alaperlas"] = {
334139,
},
["[DNT] Malfunction"] = {
334140,
},
["Animácaro devorador"] = {
334141,
},
["Aguilucho gorm"] = {
334142,
},
["Aguijoneador gorm"] = {
334143,
},
["Punzarraíz gorm"] = {
334144,
},
["Larvín"] = {
334145,
},
["Gloober, como G'huun"] = {
334146,
},
["Excavador hambriento"] = {
334149,
},
["Saucebrisa"] = {
334150,
},
["Potrillo onírico estelar"] = {
334151,
},
["Polibrilla peluda"] = {
334153,
},
["Esporeadora polvorienta"] = {
334154,
},
["Alabrillo ámbar"] = {
334155,
},
["Flufa"] = {
334156,
},
["Volantón plumanube"] = {
334157,
},
["Chillavalles alegre"] = {
334158,
},
["Rocky"] = {
334159,
},
["Dodger"] = {
334160,
},
["Fallas de descarga de muerte"] = {
334162,
334163,
334167,
336911,
336922,
336924,
342931,
342933,
342934,
},
["Jugo turbulento"] = {
334170,
334171,
334172,
},
["[DNT] Credit: Waystone Open"] = {
334173,
},
["Construir atrapasueños feérico"] = {
334176,
},
["Fatiga de la muerte"] = {
334177,
},
["Create Trigger"] = {
334178,
395866,
},
["Teletransporte de Jaina"] = {
334184,
343882,
344947,
},
["Ola de oscuridad"] = {
334187,
334243,
},
["Bonding (DNT)"] = {
334188,
},
["In Between LightParam (Oribos to Ardenweald)"] = {
334193,
},
["In Between LightParam (Ardenweald to Oribos)"] = {
334197,
334370,
},
["Engendrar clon de Kah-Delen"] = {
334198,
},
["Plaga en jarra"] = {
334200,
},
["Soul Bond (DNT)"] = {
334201,
334202,
334232,
334233,
334235,
334237,
334238,
334240,
},
["Baraja de la Luna Negra: Indómito en tiempo de reutilización"] = {
334206,
},
["El Otro Lado"] = {
334211,
334218,
334220,
334222,
334224,
334227,
},
["[DNT] Disperse"] = {
334212,
},
["[DNT] Credit: Jailer's Forces Appear 01"] = {
334213,
},
["[DNT] Credit: Jailer's Forces Appear 02"] = {
334214,
},
["[DNT] Credit: Jailer's Forces Encroach"] = {
334215,
},
["Slow Missiles  (DNT)"] = {
334217,
},
["Baraja de la Luna Negra: Podredumbre en tiempo de reutilización"] = {
334229,
},
["Medium Missiles (DNT)"] = {
334230,
},
["Fast  Missiles (DNT)"] = {
334236,
},
["Caída contundente"] = {
334239,
},
["Baraja de la Luna Negra: Reposo en tiempo de reutilización"] = {
334249,
},
["Baraja de la Luna Negra: Voracidad en tiempo de reutilización"] = {
334255,
},
["Atrapado con Luz"] = {
334257,
},
["Breakout [DNT]"] = {
334261,
},
["Extraer agonía"] = {
334263,
},
["Icor cristalizado"] = {
334271,
},
["Conversation [DNT]"] = {
334272,
343557,
343561,
343570,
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
["Misil clave"] = {
334273,
},
["Famélico"] = {
334274,
1275705,
},
["Reading Book (Sitting) [DNT]"] = {
334276,
345979,
},
["Ping Citizen"] = {
334278,
},
["Conversation Target"] = {
334279,
},
["Icor entumecedor"] = {
334284,
334285,
},
["Control de espejo"] = {
334286,
},
["Fastidiar"] = {
334287,
343298,
343299,
},
["Dádiva de paciencia"] = {
334289,
},
["Dádiva de conocimiento"] = {
334291,
},
["Luz marchitante"] = {
334292,
},
["Dádiva de introspección"] = {
334296,
},
["Mirror Base [DNT]"] = {
334297,
},
["Cleanup Conversation"] = {
334299,
},
["Runa de rituales"] = {
334300,
334327,
334328,
},
["Polimorfia imperfecta"] = {
334307,
},
["Tormentas encadenadas"] = {
334308,
},
["Don del juicio"] = {
334310,
},
["Aflicción infame"] = {
334311,
334339,
},
["Activate Mirror [DNT]"] = {
334312,
},
["Jarabe de mediodía calmo"] = {
334314,
},
["Summon: Ash Ghoul [DNT]"] = {
334316,
},
["Shared: Mirror Visuals (Dissolve In Only) [DNT]"] = {
334318,
},
["Podredumbre purulenta"] = {
334321,
334322,
338470,
348170,
445594,
445597,
},
["Golpiza motivacional"] = {
334323,
334324,
},
["Azote devastador"] = {
334326,
},
["Runa de ensamblajes"] = {
334330,
334331,
334332,
},
["Recoger caja"] = {
334333,
},
["Arrojar barril"] = {
334334,
1237849,
},
["Botas muy grandes"] = {
334337,
},
["¡Ejem!"] = {
334340,
},
["Confiado"] = {
334341,
},
["Proeza guerrera limitada"] = {
334343,
},
["Inspiración del campo de batalla"] = {
334344,
},
["Gran proeza guerrera"] = {
334345,
},
["Valor del campo de batalla"] = {
334346,
},
["[DNT] Blood Splat (Purple)"] = {
334347,
},
["Diario de lectura"] = {
334349,
336076,
336077,
336078,
336079,
336080,
336082,
336083,
336084,
336085,
336086,
336087,
336088,
},
["Cuna de semilla silvestre"] = {
334352,
},
["Vista lunar"] = {
334353,
334414,
},
["[DNT] Obelisk Ping"] = {
334355,
},
["Summon Beam Bunny [DNT]"] = {
334356,
},
["Mascaclaros espinafauces"] = {
334364,
},
["Fauceácida pálido"] = {
334365,
},
["Merodeador lumipelaje salvaje"] = {
334366,
},
["Atrás"] = {
334369,
334375,
470323,
470333,
471872,
471892,
471929,
1213798,
1213799,
},
["Movimiento"] = {
334371,
1256196,
},
["Niya Linger (DNT)"] = {
334376,
},
["Vitela explosiva"] = {
334377,
334378,
},
["Liberar espécimen"] = {
334381,
},
["Falince de la lealtad"] = {
334382,
},
["[DNT] Kill Credit: Rift"] = {
334385,
},
["Falince de la humildad"] = {
334386,
},
["Destrozar prisión"] = {
334389,
},
["Habilidad del Pacto de Maldraxxus"] = {
334390,
},
["Falince del valor"] = {
334391,
},
["Jarabe de crepúsculo menguante"] = {
334393,
334400,
},
["Fragmentos empaladores"] = {
334394,
334489,
435144,
},
["Combinar herramientas"] = {
334397,
},
["Falince de la pureza"] = {
334398,
},
["[DNT] Smoldering"] = {
334399,
},
["In Between LightParam (Maldraxxus to Oribos)"] = {
334401,
},
["In Between LightParam (Oribos to Maldraxxus)"] = {
334402,
},
["Falince eterno de la pureza"] = {
334403,
},
["Tiro extenso"] = {
334404,
335230,
},
["Falince eterno del valor"] = {
334406,
},
["Comportamiento noble"] = {
334407,
},
["Falince eterno de la lealtad"] = {
334408,
},
["Falince eterno de la humildad"] = {
334409,
},
["[DNT] Wrong Incense Order"] = {
334410,
},
["Semilla de maderaférrea preservada"] = {
334412,
},
["Vela de testa roja"] = {
334413,
},
["Estallido congelado"] = {
334418,
334419,
},
["[DNT] Adrestes Summoned"] = {
334424,
},
["[DNT] Medium Fire Effect"] = {
334425,
},
["Barrera del guardián"] = {
334428,
},
["Ilusión feérica"] = {
334430,
},
["Barrera de centinela"] = {
334431,
},
["Esquirla de alma"] = {
334432,
},
["Lerión alargenta"] = {
334433,
},
["Mirror Teleport [DNT]"] = {
334434,
334437,
334441,
334442,
334445,
334446,
334449,
334450,
},
["Poción de fuerza inusual"] = {
334436,
},
["Piedra de alma \"prestada\""] = {
334438,
},
["\"Piedra de alma prestada\""] = {
334439,
},
["Residuo de ánima"] = {
334443,
},
["Atracción de ácaros"] = {
334444,
},
["Bálsamo del Pantano del Fin"] = {
334448,
},
["Alarido desatado"] = {
334452,
},
["Reparación de campo"] = {
334453,
},
["Espejos misteriosos"] = {
334454,
},
["Ascuas de bolsillo"] = {
334458,
},
["Espíritu silencioso"] = {
334459,
334460,
},
["Summon: Praetor [DNT]"] = {
334464,
},
["Summon: Elemental [DNT]"] = {
334465,
},
["Summon: Drust Man [DNT]"] = {
334466,
},
["Summon: Drust Female [DNT]"] = {
334467,
},
["Summon: Super Zombie [DNT]"] = {
334468,
},
["Summon: Spriggan Rare [DNT]"] = {
334469,
},
["Cosmetic Ritual Channel  (Omni)"] = {
334471,
},
["Mask 1: Outcast [DNT]"] = {
334472,
},
["Medium 1: Urn [DNT]"] = {
334473,
},
["Pegote de huevo de gorm"] = {
334477,
},
["Clonar baba"] = {
334478,
},
["On Spawn Slime Perimeter (DNT)"] = {
334479,
},
["Terror a las babas"] = {
334480,
},
["Reached Slime Delivery Point (DNT)"] = {
334481,
},
["Caminamuerte de restauración"] = {
334482,
},
["Colocando el fetiche"] = {
334483,
},
["Cercenar carne"] = {
334488,
},
["General Kaal Damage Absorb Check"] = {
334492,
},
["Polvo resplandeciente soporífero"] = {
334493,
334496,
339777,
},
["Explosión de las Fauces"] = {
334497,
362804,
362807,
363486,
363519,
365901,
},
["Sombrero de fiesta rosa"] = {
334499,
355383,
},
["Poder de Bryndaor"] = {
334501,
334502,
},
["Lazo del montero"] = {
334504,
334671,
334685,
335118,
344384,
344388,
344394,
344400,
},
["Polvo resplandeciente somnífero"] = {
334505,
339769,
},
["[DNT] Ping: First Clue"] = {
334506,
},
["[DNT] Ping: Second Clue"] = {
334507,
},
["[DNT] Ping: Third Clue"] = {
334508,
},
["Embate del señor de la guerra"] = {
334509,
},
["Teletransporte al Teatro del Dolor"] = {
334510,
},
["Glotón"] = {
334511,
},
["Órgano consumidor limoso"] = {
334512,
345687,
},
["A1/S1"] = {
334514,
},
["A1/S2"] = {
334515,
},
["A2/S1"] = {
334516,
},
["A2/S2"] = {
334517,
},
["A2/S3"] = {
334518,
},
["A3/S1"] = {
334519,
},
["A4/S1"] = {
334520,
},
["A5/S1"] = {
334521,
},
["Piezas de repuesto"] = {
334524,
334550,
334611,
340751,
},
["Arma de runas carmesí"] = {
334525,
334526,
},
["Trampa de crúor"] = {
334529,
334530,
},
["Escudo de Laguas"] = {
334532,
},
["Azote bibliográfico"] = {
334534,
},
["Tajo de picotazo"] = {
334535,
},
["Furia tirnenn"] = {
334536,
334669,
334679,
},
["Máscara del regocijo feérica"] = {
334537,
},
["Mitigar magia"] = {
334538,
},
["Arremetida vorkai"] = {
334539,
334699,
334700,
334702,
334715,
},
["Tácticas tramposas"] = {
334540,
},
["Maldición de petrificación"] = {
334541,
},
["_JKL - Favorite Auto Test"] = {
334543,
},
["Cajón de repuesto"] = {
334545,
},
["Corona del honrado"] = {
334548,
},
["Entrar a Torghast"] = {
334551,
338288,
339269,
339304,
342935,
344389,
344642,
},
["Corazón del Blasón: Misión completada"] = {
334557,
},
["Credit - Rury Agrees [DNT]"] = {
334560,
},
["Credit - Awool Agrees [DNT]"] = {
334569,
},
["Relámpago elemental"] = {
334570,
},
["Hit Left Vent"] = {
334572,
334574,
},
["Logro Fingir muerte"] = {
334573,
},
["Aplastamiento terráneo"] = {
334575,
407590,
407591,
407596,
407597,
407599,
407601,
},
["Hit Right Vent"] = {
334576,
334577,
},
["Dominación de Sanguino"] = {
334580,
350914,
},
["Favor de Koltira"] = {
334583,
334584,
},
["Tirano ligado al alma"] = {
334585,
},
["Trampa de Ta'saran"] = {
334587,
334588,
},
["Bear Rush - Impact"] = {
334590,
},
["Broche almanato"] = {
334592,
352140,
},
["Bear Rush - Rush"] = {
334593,
},
["Fire Ping"] = {
334594,
334600,
334601,
},
["Corrupción drust"] = {
334595,
},
["Bear Rush - Area Trigger"] = {
334599,
},
["Bear Rush - Area Trigger cancel"] = {
334602,
},
["Justicia del cártel Ta"] = {
334603,
334648,
},
["Hoja flotante"] = {
334604,
},
["Invocar piezas de repuesto"] = {
334607,
334608,
},
["Fijación sin sentido"] = {
334609,
},
["[DNT] Compassion Spawn Effect"] = {
334621,
},
["Detonación del abismo"] = {
334625,
334626,
343481,
1236343,
},
["Alijo de feeris elusivo"] = {
334627,
},
["Conductos destrozados"] = {
334630,
334718,
},
["Arrojar regalo"] = {
334631,
},
["Bound to Bwonsamdi (DNT)"] = {
334632,
},
["Cosmetic Anima Drain"] = {
334633,
},
["Transformación: Acechador invisible"] = {
334636,
334651,
336633,
414161,
},
["En la cloaca"] = {
334638,
},
["En el anfiteatro"] = {
334639,
},
["Near Cliff [DNT]"] = {
334642,
},
["Lanza del deber"] = {
334643,
334649,
334652,
334659,
334684,
},
["Nubarrón de cenizas"] = {
334645,
334647,
},
["Area Trigger: Yellow Arrow [DNT]"] = {
334650,
378416,
378419,
378421,
378422,
1225620,
},
["Fuera del agua"] = {
334654,
},
["Quemar flores"] = {
334655,
},
["Bocadillos"] = {
334656,
334657,
},
["Lanzalanzas"] = {
334658,
},
["Ataque infundido con ánima"] = {
334660,
},
["Gritos de terror"] = {
334664,
},
["Cancel: Dragging Thief [DNT]"] = {
334665,
},
["Examinar regalo"] = {
334666,
},
["Cenizas oscurecedoras"] = {
334667,
},
["Trigger: Cancel [DNT]"] = {
334668,
},
["Arrojar trampa de acechador de almas"] = {
334670,
347412,
},
["Almafrenada"] = {
334672,
},
["Crónicas ciclónicas"] = {
334677,
334680,
},
["Back to Lily Pad (DNT)"] = {
334682,
},
["Estandarte feérico"] = {
334694,
},
["[DNT] Player Summoned Portal"] = {
334698,
},
["[DNT] Enter Rift - Missile"] = {
334701,
335420,
},
["[DNT] Periodic"] = {
334703,
335419,
392059,
1249360,
1293573,
1298326,
},
["[DNT] Enter Rift - Dissolve"] = {
334707,
335421,
354693,
355469,
},
["Dentro de la falla"] = {
334710,
},
["[DNT] Transition Aura + Trigger Missile, Phase Aura, Teleport"] = {
334711,
},
["[DNT] Memorial Shrine Tracking Aura"] = {
334719,
},
["Puntería dañada"] = {
334721,
},
["Yugo de la eternidad"] = {
334722,
334724,
},
["Dummy Targeter [DNT]"] = {
334723,
},
["[DNT] Give Memorial Shrine Key"] = {
334726,
},
["Guardapelo de pendraco"] = {
334730,
334731,
},
["Explosión desesperante"] = {
334733,
},
["Credit - Slanknen Agrees [DNT]"] = {
334734,
},
["Portentos oscuros"] = {
334735,
},
["Invocar sombra de alma"] = {
334736,
},
["Invocar: Rare [DNT]"] = {
334737,
},
["Disolver Reina del invierno"] = {
334738,
},
["Disolver Ardenweald"] = {
334739,
},
["El Ojo del Carcelero"] = {
334745,
},
["Acceso a Torghast"] = {
334746,
},
["Frente unificado"] = {
334752,
334753,
},
["Question [DNT]"] = {
334754,
},
["Extracción de esencia"] = {
334755,
345980,
462263,
462264,
462266,
},
["Sombras de Bargast"] = {
334757,
334758,
334759,
334785,
335301,
},
["Sombras de Bargast - Cosmético de muerte"] = {
334760,
},
["Marcar Tejesueños"] = {
334762,
},
["Cosmetic - Healing Circle"] = {
334763,
},
["Desgarro de corazón"] = {
334765,
},
["Alimentarse de venthyr muerto"] = {
334766,
},
["Bendición de Tejesueños"] = {
334767,
},
["Tomo de poder"] = {
334768,
386859,
400657,
},
["Hemorragia cardíaca"] = {
334771,
},
["Magia oscura"] = {
334773,
},
["Cohesión de ala"] = {
334776,
},
["Llevar botellas en bandeja"] = {
334777,
},
["Marcar centinela"] = {
334780,
334790,
},
["Cosmetic - Ready Rifle"] = {
334781,
},
["Veo mi casa desde aquí"] = {
334782,
},
["Arrojar calavera"] = {
334786,
},
["Calavera"] = {
334788,
334822,
},
["Plumanube dorado"] = {
334789,
},
["Barrera de no-muerte"] = {
334791,
},
["Dar órdenes a Bargast"] = {
334792,
335126,
},
["Invocar terogarra plateado"] = {
334793,
},
["Energía de sangre"] = {
334795,
1284727,
},
["Sable"] = {
334796,
},
["Cría de escamas brillantes"] = {
334798,
},
["Blood Beam (DNT)"] = {
334799,
},
["Presencia inspirala"] = {
334802,
334804,
},
["Remove Barrier - Event [DNT]"] = {
334803,
},
["Conocimiento espiritual"] = {
334809,
},
["Loa cautivo"] = {
334810,
},
["Invocar calavera"] = {
334815,
},
["Ripped Soul Ghost Visual"] = {
334816,
},
["Borrar perjuicios de jugador"] = {
334817,
},
["Estandarte de los drust"] = {
334818,
},
["Bola de fuego de faucerrata"] = {
334823,
},
["Rapidez de pezuña"] = {
334829,
354268,
},
["Marcar a Niya"] = {
334830,
},
["Bendición de Niya"] = {
334832,
},
["Fibra enriquecida"] = {
334833,
},
["Fetiche imbuido"] = {
334835,
},
["Arrastrapiés reanimado"] = {
334836,
},
["Invocar horror desgarbado reanimado"] = {
334837,
},
["Anulación de hechizo"] = {
334838,
334839,
334861,
334892,
},
["Flor resplandeciente"] = {
334840,
},
["Cosmetic - Speed Circle"] = {
334843,
},
["Invocación necrótica"] = {
334844,
334846,
},
["Pies helados"] = {
334845,
334849,
334866,
396713,
407581,
407582,
407648,
},
["Cancel High and Dry (DNT)"] = {
334847,
},
["Entrenamiento de gargon"] = {
334850,
},
["Necroexplosión"] = {
334851,
},
["Tocar arpa feérica"] = {
334853,
},
["Defend Yourself [DNT]"] = {
334859,
},
["Cosmetic - Damage Circle"] = {
334862,
},
["Fango cáustico"] = {
334863,
334864,
357203,
},
["Eficacia del cazador"] = {
334865,
},
["Invocar a Morticolmillo"] = {
334867,
},
["Bendición de Korayn"] = {
334869,
},
["Tocar tambor feérico"] = {
334871,
},
["Soltar caja fuerte"] = {
334876,
334877,
},
["Mugre pegajosa"] = {
334878,
334882,
347411,
},
["Arremetida victoriosa"] = {
334879,
},
["Cloned Slime Perimeter (DNT)"] = {
334880,
},
["Llamado de guerra"] = {
334885,
},
["Reflejo de desesperación"] = {
334886,
},
["Desesperación persistente"] = {
334887,
},
["Monstruosidad frenética"] = {
334888,
334895,
334896,
},
["Hoja astral cerúlea"] = {
334891,
},
["Fragmentos de piedra"] = {
334893,
385657,
388817,
397217,
},
["Seta onírica moteada"] = {
334894,
},
["Tormento de alma"] = {
334897,
1216298,
1253700,
1253703,
},
["Certeza de la muerte"] = {
334898,
},
["Bola de baba"] = {
334902,
334903,
},
["Ataque de Xandria"] = {
334904,
334905,
},
["[DNT] Gateway Shard Active Visual"] = {
334906,
},
["Ambiente opresivo"] = {
334909,
334952,
334955,
},
["Spawn State Dead (No Anim)"] = {
334911,
},
["Colisión umbría"] = {
334917,
334918,
334921,
},
["Arma de asta"] = {
334922,
},
["Flema maldita"] = {
334926,
334928,
},
["Flagelo dentado"] = {
334929,
},
["[DNT] Ping: Bridge Reached"] = {
334931,
},
["Rebosante de ira"] = {
334935,
334937,
},
["Ping Healer"] = {
334946,
},
["Aparición de coloso"] = {
334947,
},
["Desfasaje espacial"] = {
334951,
},
["Invocar al vigía Ryleth"] = {
334954,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["Resonancia armónica"] = {
334959,
},
["Llamas del valor"] = {
334962,
335117,
335987,
335998,
345337,
},
["Carne destrozada"] = {
334964,
},
["Goliat desactivado"] = {
334966,
},
["Alarido enfurecedor"] = {
334967,
},
["Coalescente"] = {
334970,
334984,
},
["Alteración de esencia"] = {
334972,
335457,
336614,
338563,
342639,
342644,
342645,
346280,
},
["Temporizador 1"] = {
334978,
},
["Temporizador 2"] = {
334979,
},
["Temporizador 3"] = {
334981,
},
["Invocar brillaveloz azul"] = {
334982,
},
["Invocar vermis de éter azul"] = {
334985,
},
["Brillaveloz servicial"] = {
334987,
},
["Aniquilación de plaga"] = {
334988,
342751,
},
["Invocar brillaveloz rosa"] = {
334989,
},
["Invocar tortuga dragón oliva"] = {
334991,
},
["Abalorios enhebrados"] = {
334992,
},
["Lanza ósea"] = {
334995,
335296,
342675,
},
["Poder JcJ de duelo de mascotas"] = {
334997,
},
["Nube estelar"] = {
334999,
335000,
335001,
335002,
335003,
},
["[DNT] Cosmetic Missile"] = {
335006,
395568,
395569,
395570,
395571,
},
["Sierrahuesos"] = {
335009,
345105,
345172,
345175,
},
["Vitalidad brutal"] = {
335010,
384036,
},
["Polvo reluciente"] = {
335012,
},
["Ego inflado"] = {
335019,
},
["Espectáculo arrogante"] = {
335020,
},
["Ánima volátil"] = {
335021,
341215,
349989,
},
["Alertar celadores"] = {
335023,
},
["Voluntad de Thros"] = {
335025,
},
["Lanzamiento de trozo de madera"] = {
335026,
335166,
},
["Comenzar conversación de selección de pacto"] = {
335029,
},
["Orgullo tóxico"] = {
335030,
335031,
},
["[DNT] Event - Waystone Charged"] = {
335037,
},
["Buscapecados"] = {
335038,
335114,
335115,
335116,
335304,
},
["Impacto de trozo de madera"] = {
335039,
},
["Carne ártica"] = {
335040,
},
["Maldraquita preparada"] = {
335041,
},
["Orden para esqueleto"] = {
335042,
335089,
350240,
},
["Baluarte goliat"] = {
335047,
338639,
},
["Invocar mordedor de caparazón plateado"] = {
335050,
},
["Esencia de muerte ígnea"] = {
335051,
},
["Aflicciones desenfrenadas"] = {
335052,
},
["Cachorro de patadorada"] = {
335053,
},
["Ascua de resplandor tenue"] = {
335054,
335057,
},
["EotJ: Set Points (0)"] = {
335058,
},
["Invocar vulpino naranja"] = {
335060,
},
["Invocar vulpino rojo"] = {
335062,
},
["Ánima cristalizadora"] = {
335068,
335074,
},
["Ficha de energía negativa"] = {
335069,
345693,
},
["¡Poder sobrecogedor!"] = {
335072,
},
["Forjar mazo de cristal"] = {
335073,
},
["Randomize Name: Violence (Expelled) [DNT]"] = {
335075,
},
["Limícola dorado"] = {
335076,
},
["Randomize Name: Gluttony (Expelled) [DNT]"] = {
335078,
},
["Coraza de maldraquita"] = {
335079,
},
["Invocar grulla plateada"] = {
335080,
},
["Recarga de maldraquita"] = {
335081,
},
["Limícola devorado"] = {
335083,
},
["Cadenas del Carcelero"] = {
335084,
335086,
},
["Índigo"] = {
335085,
},
["Potrillo celestial vivaz"] = {
335087,
},
["Púa pequeña y suave"] = {
335088,
},
["[DNT] Ping Units"] = {
335093,
335094,
},
["Fragmento de vidrio opalino"] = {
335095,
},
["Atiborrador impresionable"] = {
335102,
},
["[DNT] Cosmetic - Hephaesius Forging"] = {
335104,
},
["Credit - Banner Planted [DNT]"] = {
335106,
},
["Drop Anima Canister [DNT]"] = {
335108,
},
["Caída de escombros"] = {
335109,
335110,
},
["Marca del montero"] = {
335111,
335112,
335113,
},
["Dar órdenes a Margore"] = {
335119,
335120,
},
["Invocar baba bebé"] = {
335121,
354829,
354859,
358997,
358998,
},
["Jagged Claws Dummy"] = {
335122,
},
["Baba reclamada"] = {
335124,
},
["Rip Soul Dummy"] = {
335125,
},
["Dar órdenes a Hecutis"] = {
335127,
335129,
},
["Salto de baba"] = {
335128,
},
["Acumulador de material acuoso"] = {
335130,
335708,
},
["Crear mochila"] = {
335131,
347701,
},
["[DNT] Ritual Corpse - WADead04"] = {
335132,
},
["Crasher 1: Complete [DNT]"] = {
335133,
},
["[DNT] OmniChannel"] = {
335134,
},
["Crasher 2: Complete [DNT]"] = {
335135,
},
["Crasher 3: Complete [DNT]"] = {
335136,
},
["Crasher 4: Complete [DNT]"] = {
335137,
},
["Crasher 5: Complete [DNT]"] = {
335138,
},
["Lanzar mugre"] = {
335139,
1243267,
},
["Cubierto en mugre"] = {
335140,
335245,
335246,
344109,
},
["Reparación ósea"] = {
335143,
},
["[DNT] PriestChannel"] = {
335144,
},
["[DNT] Cosmetic Missiles"] = {
335145,
335146,
335147,
336501,
},
["Señal del Vacío Abisal"] = {
335148,
},
["Señal de la Plaga"] = {
335149,
},
["Señal del Destructor"] = {
335150,
},
["Señal de las Nieblas"] = {
335151,
},
["Señal de Hierro"] = {
335152,
},
["[DNT] Feign Death State"] = {
335153,
335162,
335163,
451019,
1224353,
},
["[DNT] Collapsed Goliath Buff"] = {
335154,
335155,
},
["[DNT] Fix Goliath"] = {
335156,
},
["Amuleto potenciador"] = {
335167,
},
["[DNT] Ping Hephaesius"] = {
335168,
},
["[DNT] Ping Vashj to Head to Whisperer Vyn"] = {
335169,
},
["Volverse oculto"] = {
335176,
},
["Death Anima [DNT]"] = {
335178,
},
["Reproducir EeTR: Semilla silvestre dañada"] = {
335179,
},
["Misiles de niebla"] = {
335182,
335183,
},
["Frost Anima [DNT]"] = {
335184,
},
["Cadenas derechas de Kael'thas"] = {
335185,
},
["Cadenas entregadas a Kael'thas"] = {
335186,
},
["Embate glotón"] = {
335187,
335193,
1216009,
1216013,
},
["Summoner Anima [DNT]"] = {
335188,
},
["Debilitar voluntad"] = {
335190,
},
["[DNT] Hide Chest for RP"] = {
335191,
},
["[DNT] Show Chest"] = {
335192,
},
["[DNT] Start Larion RP"] = {
335194,
},
["[DNT] Cancel Larion RP"] = {
335195,
},
["Forjacarne mejorado"] = {
335199,
},
["[DNT] Summon Kleia and Uther"] = {
335207,
335213,
},
["Covered in Muck [DNT]"] = {
335212,
},
["Saltador"] = {
335214,
},
["Gancho de montar"] = {
335216,
335248,
},
["Checkpoint 0 - Mistveil Tangle [DNT]"] = {
335217,
},
["Channel Anima [DNT]"] = {
335224,
},
["Doncella de hierro"] = {
335225,
335226,
348465,
348680,
348681,
},
["Checkpoint Failed - Mistveil Tangle [DNT]"] = {
335227,
341992,
},
["Maw Testing"] = {
335228,
347132,
},
["Señor del trueno"] = {
335229,
385840,
},
["Gigante cinéreo"] = {
335232,
335234,
392536,
392537,
},
["Machaque voraz"] = {
335233,
1216012,
1221152,
1221170,
1221174,
},
["Juego de espejos portátiles"] = {
335238,
335265,
},
["El muro"] = {
335239,
},
["Sed de ánima"] = {
335240,
335432,
335434,
},
["Urna cinérea"] = {
335241,
335446,
},
["Aplasta las murallas"] = {
335242,
},
["[DNT] DK Shadow Channel"] = {
335247,
},
["Invocar a Ve'nari"] = {
335249,
358144,
},
["Recuerdos restrictivos"] = {
335251,
},
["La Corte de Brasas"] = {
335252,
},
["La Condesa"] = {
335254,
},
["Mikanikos"] = {
335256,
},
["Escrito de presentación"] = {
335258,
},
["Muelehuesos despiadada"] = {
335260,
},
["[DNT] Teleport: The Maw"] = {
335262,
},
["[DNT] Teleport: Detrithos"] = {
335264,
},
["Descarga de los Rechazados"] = {
335268,
},
["Lanzamiento inverso de silla de montar 1 (CREADOR DE DEMONIO)"] = {
335273,
},
["Señor de la batalla"] = {
335274,
346369,
346370,
386630,
386631,
386632,
},
["Recolector de diezmo"] = {
335276,
},
["Manifestation Power [DNT]"] = {
335277,
},
["Roc cosido para la batalla"] = {
335280,
335288,
335701,
},
["Domar Roc"] = {
335283,
},
["Buscador de objetivo de Volátil"] = {
335285,
386627,
},
["Perspicacia aguda"] = {
335289,
335290,
335917,
335921,
346548,
},
["Carne en pánico"] = {
335291,
},
["Cadena de sujeción"] = {
335293,
335294,
335300,
335468,
335779,
340551,
342430,
},
["Cadena arrasadora"] = {
335295,
},
["Puños gigantes"] = {
335297,
335298,
},
["Energía de Sombras de Bargast"] = {
335302,
},
["Grilletes con púas"] = {
335305,
335306,
342080,
},
["Do Thing [DNT]"] = {
335309,
},
["Protección de objetivo de Rugido petrificante"] = {
335310,
},
["Summon: Devourer (Swarmer) [DNT]"] = {
335311,
},
["Summon: Devourer (Mite) [DNT]"] = {
335312,
},
["Égida del celador"] = {
335313,
},
["Summon: Devourer (Gorger) [DNT]"] = {
335314,
},
["Summon: Devourer (Worldeater) [DNT]"] = {
335315,
},
["Fauces de Thros"] = {
335316,
},
["Command Margore Conversation"] = {
335318,
},
["Command Bargast Conversation"] = {
335319,
},
["Command Hecutis Conversation"] = {
335320,
},
["Shadow Shift Conversation"] = {
335321,
},
["Deseo oculto"] = {
335322,
335324,
335375,
335377,
335396,
},
["[DNT] Rift FX"] = {
335323,
},
["Jump [DNT]"] = {
335325,
335329,
355821,
355825,
356428,
356454,
391911,
400951,
1256912,
},
["EotJ: Add Points (1000)"] = {
335333,
},
["Rompesperanzas"] = {
335344,
357727,
361815,
361816,
361817,
361818,
364237,
},
["Erupción hambrienta"] = {
335351,
335445,
335447,
},
["Embate en cadena"] = {
335354,
335470,
335471,
335472,
335473,
339190,
341716,
346269,
347515,
},
["Terremoto pétreo"] = {
335361,
335371,
341101,
348698,
},
["[DNT] Leave Phase"] = {
335363,
335364,
},
["[DNT] Periodic Trigger"] = {
335366,
},
["Atiborrada"] = {
335367,
1297945,
},
["Ánima devorada"] = {
335370,
350010,
},
["[DNT] Pillar Counter"] = {
335376,
},
["RTC: Meet the Countess [DNT]"] = {
335378,
335384,
},
["Velocidad de movimiento de Alma arrancada"] = {
335379,
335381,
},
["Emoción de éxito del jugador"] = {
335382,
335394,
},
["Ikaran's Promise (DNT)"] = {
335383,
},
["Carne trémula"] = {
335390,
},
["Brutalize (DNT)"] = {
335393,
},
["Choque necrótico"] = {
335399,
},
["Clora's Promise (DNT)"] = {
335402,
},
["Summon Vol'jin in Beastwarrens (DNT)"] = {
335403,
335410,
},
["Invocar cuidadora de huevos"] = {
335407,
},
["Holograma + nombre"] = {
335408,
},
["Bear and Dragon Conversation"] = {
335409,
},
["[DNT] Remornia (Clickable Box)"] = {
335411,
},
["Golpe de fase"] = {
335412,
},
["Golpe de desfasaje"] = {
335413,
},
["Track Hir'eek (DNT)"] = {
335414,
},
["[DNT] Kill Credit: Exit Rift"] = {
335415,
},
["Ojo del Carcelero: Faro de alma"] = {
335417,
},
["[DNT] Transition Aura + Trigger Credit, Cancel Phase Aura, Teleport"] = {
335418,
},
["Ping Vol'jin (DNT)"] = {
335422,
},
["Seguidor: Thela Tomaalmas"] = {
335423,
},
["Espuelas tocadas por las almas"] = {
335424,
},
["Seguidor: Terro Bontumba"] = {
335425,
},
["Seguidor: Nerith Alaoscura"] = {
335426,
},
["Seguidor: Tirapiedras"] = {
335427,
},
["Track Shadra (DNT)"] = {
335428,
},
["Seguidor: Kaletar, el Ensalmador"] = {
335429,
},
["Seguidor: Ayeleth, el Carente"] = {
335430,
},
["Don de la Arconte"] = {
335435,
},
["Rezan Fades (DNT)"] = {
335436,
},
["Lira eterna"] = {
335437,
},
["Rezan's Essence (DNT)"] = {
335440,
},
["Pluma dorada"] = {
335441,
},
["Lord Herne establece su posición"] = {
335442,
},
["Hambre cinérea"] = {
335448,
335449,
},
["Reptador cinéreo"] = {
335450,
},
["Ventajero"] = {
335451,
335452,
},
["Track Ashamane Pt 1 (DNT)"] = {
335453,
},
["Track Ashamane Pt 2 (DNT)"] = {
335454,
},
["Track Ashamane Pt 3 (DNT)"] = {
335455,
},
["Golpe persistente"] = {
335458,
},
["Cadenas contenedoras"] = {
335465,
335476,
355296,
},
["[DNT] Anima Crystal Shard Complete 01"] = {
335466,
},
["Ojo del Carcelero: Nivel actual 05"] = {
335478,
},
["Battle for Azeroth seleccionado"] = {
335482,
420122,
420123,
},
["Cabeza de murciélago"] = {
335484,
},
["Sinseeker Conversation"] = {
335488,
},
["[DNT] Summon Aspirant"] = {
335489,
},
["[DNT] Ping: Enter Trigger"] = {
335492,
},
["Cancelar alas de feeris"] = {
335494,
335716,
335717,
},
["Rugido cercenante"] = {
335495,
335518,
335519,
335521,
},
["[DNT] Ping: Leave Trigger"] = {
335496,
},
["Barrida poderosa"] = {
335497,
335523,
335553,
335556,
},
["[DNT] Apply Trigger to Unit"] = {
335498,
},
["Llano Oscuro"] = {
335501,
},
["Ojo del Carcelero: Orden de asesinato"] = {
335503,
},
["Rastreador de misiones Tirapiedras"] = {
335504,
},
["[DNT] Anima Crystal Shard Complete 02"] = {
335506,
},
["[DNT] Anima Crystal Shard Complete 03"] = {
335507,
},
["[DNT] Anima Crystal Shard Complete 04"] = {
335508,
},
["[DNT] Anima Crystal Shard Complete 05"] = {
335510,
},
["[DNT] Anima Crystal Shard Complete 06"] = {
335512,
},
["[DNT] Anima Crystal Shard Complete 07"] = {
335513,
},
["Leda's Promise (DNT)"] = {
335515,
},
["Trampa espejo"] = {
335516,
335527,
350494,
350495,
350497,
350499,
},
["¡Infierno!"] = {
335528,
335532,
335538,
335544,
},
["Juramento de los cosechadores"] = {
335533,
335539,
},
["Rastreador de misiones Thela"] = {
335534,
},
["[DNT] Anima Crystal Shard Complete 08"] = {
335535,
},
["[DNT] Anima Crystal Shard Complete 09"] = {
335543,
},
["Empower Area [DNT]"] = {
335545,
},
["Explosion (DNT)"] = {
335547,
},
["Sophone's Promise (DNT)"] = {
335548,
},
["[DNT] Anima Crystal Shard Complete 10"] = {
335551,
},
["Ánima restante"] = {
335552,
},
["Rastreador de misiones Kaletar"] = {
335554,
},
["Cadencia de Fujieda"] = {
335555,
335558,
383918,
383919,
},
["Péndulo de fatalidad inminente"] = {
335557,
},
["[DNT] Anima Crystal Shard Complete 11"] = {
335560,
},
["Lanzachakrams"] = {
335562,
},
["[DNT] Anima Crystal Shard Complete 12"] = {
335563,
},
["[DNT] Anima Crystal Shard Complete 13"] = {
335565,
},
["Bolsa de municiones"] = {
335566,
356264,
364741,
},
["Matador"] = {
335567,
},
["[DNT] Anima Crystal Shard Complete 14"] = {
335568,
},
["[DNT] Anima Crystal Shard Complete 15"] = {
335569,
},
["[DNT] Anima Crystal Shard Complete 16"] = {
335570,
},
["Taxi Path - Beat Boss"] = {
335571,
},
["[DNT] Anima Crystal Shard Complete 17"] = {
335572,
},
["Desaparecer Sylvar"] = {
335573,
},
["Taxi Path - Beat Boss Return"] = {
335575,
},
["Estrella polar de ascendiente"] = {
335576,
},
["Vigía de los sabios"] = {
335577,
335704,
335839,
335842,
347580,
347581,
},
["Carillón de la claridad"] = {
335578,
335812,
347628,
356503,
},
["Rastreador de misiones Ayeleth"] = {
335580,
335585,
},
["Lleva una Fuente de esencia."] = {
335581,
},
["Defensa temeraria"] = {
335582,
},
["[DNT] Anima Crystal Shard Complete 18"] = {
335583,
},
["[DNT] Anima Crystal Shard Complete 19"] = {
335584,
},
["Exterminación inmediata"] = {
335586,
346446,
348969,
348974,
353591,
359383,
},
["[DNT] Anima Crystal Shard Complete 20"] = {
335588,
},
["[DNT] Anima Crystal Shard Complete 21"] = {
335590,
},
["Creación: Talismán de prontitud"] = {
335591,
},
["Talismán de prontitud"] = {
335593,
335596,
338127,
1239928,
1239929,
},
["Voluntad del rabioso"] = {
335594,
335597,
},
["Seleccionaste el presente"] = {
335595,
335807,
},
["Ola de choque temblorosa"] = {
335599,
335604,
335637,
335669,
335670,
335676,
335682,
},
["Cartera de polen brillante"] = {
335600,
},
["Fragmento de vidrio plateado"] = {
335601,
},
["Talismán de Persistencia"] = {
335602,
335603,
},
["Creación: Talismán de persistencia"] = {
335605,
},
["Marcado para la recolección"] = {
335606,
},
["Mota de sed de sangre"] = {
335607,
},
["Fragmento de asta majestuoso"] = {
335608,
},
["[DNT] Anima Crystal Shard Complete 22"] = {
335609,
},
["Ánima recogida"] = {
335610,
},
["Cápsula de luz de luna pura"] = {
335611,
335614,
},
["[DNT] Anima Crystal Shard Complete 23"] = {
335613,
},
["[DNT] Anima Crystal Shard Complete 24"] = {
335615,
},
["Drinking Chalice (Sitting) [DNT]"] = {
335617,
},
["Charm of Buff 4"] = {
335618,
},
["Talismán de discordia"] = {
335619,
338128,
338129,
338130,
},
["Punta de flecha serrada"] = {
335620,
},
["[DNT] Anima Crystal Shard Complete 25"] = {
335621,
},
["[DNT] Anima Crystal Shard Complete 26"] = {
335622,
},
["Charm of Buff 5"] = {
335624,
},
["[DNT] Anima Crystal Shard Complete 27"] = {
335625,
},
["Talismán de enfoque"] = {
335626,
335845,
345032,
345034,
345035,
345036,
},
["[DNT] Anima Crystal Shard Complete 28"] = {
335627,
},
["[DNT] Anima Crystal Shard Complete 29"] = {
335628,
},
["Cuerda de arco empapada de sangre"] = {
335630,
},
["[DNT] Anima Crystal Shard Complete 30"] = {
335631,
},
["Mirada de mortífero"] = {
335632,
},
["[DNT] Anima Crystal Shard Complete 31"] = {
335634,
},
["[DNT] Anima Crystal Shard Complete 32"] = {
335636,
},
["[DNT] Anima Crystal Shard Complete 33"] = {
335638,
},
["[DNT] Anima Crystal Shard Complete 34"] = {
335639,
},
["[DNT] Anima Crystal Shard Complete 35"] = {
335640,
},
["Supergolpe"] = {
335642,
1255962,
},
["Sangre seca de la bestia"] = {
335643,
},
["Mota de polen blanco"] = {
335644,
},
["Insecto perfectamente preservado"] = {
335645,
},
["Golpe potenciado"] = {
335646,
},
["[DNT] Anima Crystal Shard Complete 36"] = {
335647,
},
["[DNT] Anima Crystal Shard Complete 37"] = {
335648,
},
["[DNT] Anima Crystal Shard Complete 38"] = {
335649,
},
["[DNT] Anima Crystal Shard Complete 39"] = {
335650,
},
["[DNT] Anima Crystal Shard Complete 40"] = {
335651,
},
["[DNT] Anima Crystal Shard Complete 41"] = {
335652,
},
["[DNT] Anima Crystal Shard Complete 42"] = {
335653,
},
["[DNT] Anima Crystal Shard Complete 43"] = {
335654,
},
["[DNT] Anima Crystal Shard Complete 44"] = {
335655,
},
["[DNT] Anima Crystal Shard Complete 45"] = {
335656,
},
["[DNT] Anima Crystal Shard Complete 46"] = {
335657,
},
["[DNT] Anima Crystal Shard Complete 47"] = {
335658,
},
["[DNT] Anima Crystal Shard Complete 48"] = {
335659,
},
["[DNT] Anima Crystal Shard Complete 49"] = {
335660,
},
["[DNT] Anima Crystal Shard Complete 50"] = {
335661,
},
["Taxi Path - Shortcut Forward"] = {
335662,
},
["Enable Shortcut Forwar"] = {
335663,
},
["[DNT] Teleport: Waystone"] = {
335665,
},
["Pergamino de teletransportación: Teatro del Dolor"] = {
335671,
},
["Ripped Soul Despawn Cosmetic"] = {
335672,
},
["EeTR de batalla aérea"] = {
335673,
},
["Desencadenar"] = {
335683,
},
["Steward Hold Broom (NOT SWEEPING ANIM) - Breakable"] = {
335688,
},
["Pétalo de flor seco"] = {
335689,
},
["Otra mitad"] = {
335691,
},
["Reverse Cast Other Half (DEMON CREATOR)"] = {
335692,
},
["Oleada de dolor"] = {
335694,
},
["Creación: Kit de herrero kyrian"] = {
335696,
},
["Recarga protegida"] = {
335697,
335808,
335815,
335819,
},
["Brazo de Oonar"] = {
335698,
},
["Sigilo de recuerdos inolvidables"] = {
335700,
335705,
},
["Cruce al Vivero de la Reina"] = {
335702,
},
["Vivero de la Reina"] = {
335703,
335787,
344292,
344304,
},
["Invocar condenado"] = {
335709,
335732,
335835,
},
["Convergencia armónica"] = {
335714,
},
["Seguidor: Kythekios"] = {
335715,
},
["Represalia"] = {
335718,
335734,
},
["Hound Death Conversation 01"] = {
335722,
},
["Hound Death Conversation 02"] = {
335726,
},
["Hound Death Conversation 03"] = {
335727,
},
["Summoner Missing Despawn"] = {
335728,
},
["Náuseas de ánima"] = {
335730,
},
["Lanzamiento potenciado"] = {
335735,
335736,
},
["Anillo de amistad doble"] = {
335741,
},
["Seguidora: Telia"] = {
335742,
},
["Seguidor: Telethakas"] = {
335743,
},
["Carga inmensa"] = {
335744,
335748,
335756,
335761,
396600,
396601,
},
["Grow Aura"] = {
335745,
},
["Invocación de alma"] = {
335746,
},
["Tajada de Corteza endurecida"] = {
335747,
},
["Summon Memories [DNT]"] = {
335749,
},
["Missile: Summon Memories [DNT]"] = {
335750,
},
["Colmillo de hueso corpulento"] = {
335753,
},
["Espiral de cable"] = {
335754,
335757,
},
["Colmillo de hueso pernicioso"] = {
335755,
},
["Reverberación sísmica"] = {
335758,
335759,
335760,
382956,
424889,
},
["Tejerred luminosa"] = {
335762,
},
["Tocando una melodía"] = {
335763,
},
["Cría de tejehuesos"] = {
335764,
},
["Escupeveneno arácnido"] = {
335765,
},
["Gota de espíritu fusionado"] = {
335766,
},
["Atracción inexorable"] = {
335767,
},
["Fractura de alma"] = {
335768,
335794,
335801,
336856,
348071,
348072,
348076,
350022,
350023,
350028,
350030,
350033,
350035,
353986,
353987,
353991,
353993,
358611,
358613,
358616,
362565,
},
["Credit - Gazed into the Mirror [DNT]"] = {
335770,
},
["Cristal de enfoque de energía"] = {
335771,
},
["Stand Here [DNT]"] = {
335772,
},
["Venthyr campante"] = {
335773,
},
["Escudo implacable"] = {
335774,
335775,
335776,
335777,
335778,
346693,
346694,
},
["Batalla"] = {
335780,
336014,
336015,
336016,
1310134,
},
["[DNT] Send Event to Khaliiq"] = {
335782,
},
["Busca a Darion"] = {
335785,
},
["Avanzar desde el Vivero de la Reina"] = {
335786,
},
["Rastreador de misiones Kythekios"] = {
335788,
},
["Kill Credit: Soulbind with Draven"] = {
335790,
},
["Ping Spell Bunny"] = {
335797,
},
["Rastreadora de misiones Teliah"] = {
335799,
335818,
335830,
335841,
},
["Arrojar Lanza salvaje"] = {
335802,
},
["Lleva una lanza salvaje."] = {
335803,
},
["Tropas de los Mograine"] = {
335804,
},
["Bastión de la Arconte"] = {
335805,
335806,
335809,
335816,
},
["\"Restless Dreamer\" Second Conversation"] = {
335810,
},
["Ataque kyriano"] = {
335813,
},
["Tono claro"] = {
335820,
335821,
335826,
},
["Anima Ring [DNT]"] = {
335823,
},
["Embelesar bestia"] = {
335825,
},
["[DNT] Fel Reaver Spawn"] = {
335827,
},
["[DNT] Ping Self"] = {
335828,
356473,
},
["Libera a Mograine"] = {
335829,
},
["Usar equipamiento"] = {
335832,
},
["Kleia Skill 2 (DNT)"] = {
335833,
},
["Kleia Skill 3 (DNT)"] = {
335834,
},
["Cementerio"] = {
335838,
383269,
383313,
1242218,
1263602,
},
["Aterrangustias"] = {
335840,
335851,
},
["Kill Credit: Soulbind with Theotar"] = {
335846,
},
["Romper ilusión"] = {
335848,
335850,
1254707,
},
["Talismán de energización"] = {
335849,
},
["Charm of Buff 7"] = {
335852,
335854,
},
["Teletransporte de negociante"] = {
335855,
},
["Ride dragon [DNT]"] = {
335860,
},
["Aceite de fuerza etérea"] = {
335861,
},
["Destruir piedra de pecados"] = {
335862,
},
["Piedra de pecados machacadora"] = {
335868,
},
["Quest Complete: Ancient Sinstone [DNT]"] = {
335871,
},
["Elegía crepuscular"] = {
335875,
},
["Incitar a Roc"] = {
335876,
},
["Infestación persistente"] = {
335881,
335882,
340648,
340649,
},
["¡Aletea!"] = {
335883,
},
["Temel regresa"] = {
335884,
},
["Temel Aura"] = {
335885,
},
["Armonía terránea"] = {
335886,
382020,
},
["Post Llano Oscuro"] = {
335887,
},
["Núcleo de marea primigenio"] = {
335889,
382045,
},
["Vuela fuera de Llano oscuro."] = {
335890,
},
["Tótem de las mareas de caminaespíritus"] = {
335891,
335892,
404522,
404523,
},
["Concentración natural de Jonat"] = {
335893,
335894,
347815,
},
["Accionadores de lava primigenios"] = {
335895,
335896,
},
["Huesos de lobo de médico brujo"] = {
335897,
},
["Comemensajeros"] = {
335898,
},
["Legado de la bruja de Escarcha"] = {
335899,
335901,
},
["Allied Forces [dnt]"] = {
335905,
},
["Cancelar Atracción inexorable"] = {
335906,
},
["Plato principal"] = {
335908,
},
["Postre"] = {
335909,
},
["Disolviendo"] = {
335910,
},
["Espiral necrótico"] = {
335918,
},
["Telarañería"] = {
335919,
},
["Reparar red de alma"] = {
335920,
},
["[DNT] Javelin Visual"] = {
335922,
},
["Hacer el juramento"] = {
335923,
},
["Vínculo de baba"] = {
335926,
},
["Espíritu de gallina en la cabeza"] = {
335929,
},
["Juicio agudo"] = {
335930,
},
["Pulso congelante"] = {
335938,
335955,
335956,
},
["Extremidades congeladas"] = {
335946,
},
["[DNT] Heraclor Kills a Unit"] = {
335950,
},
["Expulsión devoradora"] = {
335954,
335968,
},
["Poder del Primus"] = {
335958,
335959,
335961,
361409,
361667,
},
["Dedos"] = {
335962,
345955,
},
["Cancelar Llano Oscuro"] = {
335964,
},
["Pústula burbujeante"] = {
335966,
},
["Melvin el tímido"] = {
335969,
},
["Cancel Stand Here [DNT]"] = {
335971,
},
["Larva de piojo de la plaga"] = {
335972,
},
["Summon Barricade Collision"] = {
335973,
},
["Larva de piojo de cadáver"] = {
335974,
},
["Señal de coraje"] = {
335975,
},
["Larva atiborrada"] = {
335977,
},
["Espina dorsal en pena"] = {
335979,
},
["Vértebrus"] = {
335980,
338057,
},
["Fiebre de peste"] = {
335982,
},
["Invocación de devoravida"] = {
335985,
},
["Randomize Guests: Group A [DNT]"] = {
335989,
},
["Randomize Guests: Group B [DNT]"] = {
335990,
},
["Randomize Guests: Group C [DNT]"] = {
335991,
},
["Randomize Guests: Group D [DNT]"] = {
335992,
},
["Encantar red de alma"] = {
335993,
},
["Ocaseta saltarina"] = {
335994,
335995,
},
["Menteñón mentolado"] = {
335996,
},
["Ira humeante"] = {
335997,
336000,
336004,
336007,
336008,
},
["Remove final Barrier - Event [DNT]"] = {
336001,
},
["Cólera de la Reina"] = {
336003,
336006,
},
["En penitencia"] = {
336009,
336011,
},
["Remove: 1 Extra Invitation [DNT]"] = {
336013,
},
["Despejar batalla"] = {
336017,
},
["Micromante"] = {
336020,
},
["Aceite invertebrado"] = {
336021,
},
["Antena de fango"] = {
336022,
},
["Boss 01 RP Charge to Dest"] = {
336023,
},
["Uña del pie"] = {
336024,
},
["Boss 01 RP Knock Down"] = {
336025,
},
["Filtriñón filoso"] = {
336026,
},
["Silviñón silvestre"] = {
336027,
},
["Cardiñón carbonoso"] = {
336028,
},
["Mu'dud"] = {
336030,
338058,
},
["Zumbador terralado"] = {
336031,
},
["Vómito descontrolado"] = {
336033,
},
["Rastreador de misiones Ispiron"] = {
336035,
},
["Colmituétano"] = {
336036,
},
["Filo del Olvido"] = {
336037,
},
["Alaflagelada inmaduro"] = {
336038,
},
["Alaflagelada horripilante"] = {
336039,
1263383,
},
["Hinchazón de cardiñón"] = {
336040,
},
["Roc de carne cosido al hueso"] = {
336041,
338052,
},
["Roc de muerte descomunal"] = {
336042,
},
["Vértigo de menteñón"] = {
336043,
},
["Silviñosis"] = {
336044,
},
["Roc de plaga depredador"] = {
336045,
},
["[DNT] Create Items"] = {
336049,
},
["Aura: Do Things After Exit Scenario [DNT]"] = {
336050,
},
["Expulsión virulenta"] = {
336051,
336052,
336056,
},
["Destruir barricada"] = {
336053,
336634,
},
["Acechador del bosque"] = {
336054,
},
["Habilidades de supervivencia"] = {
336055,
},
["Recuerdos enraizados"] = {
336059,
344931,
344932,
},
["Arremetida de baba"] = {
336061,
336090,
336105,
},
["Resurgimiento de lava del hablavientos"] = {
336063,
336065,
378268,
378269,
},
["Trotaocasos intrépido"] = {
336064,
},
["Claridad mental"] = {
336067,
},
["Nube reflectante"] = {
336069,
},
["Guardar en la bolsa"] = {
336073,
336260,
338472,
339618,
339680,
339746,
},
["Kaal Statue Stop Intro Conversation"] = {
336081,
},
["Grashaal Statue Stop Intro Conversation"] = {
336089,
},
["Hay un gormulino en la bolsa"] = {
336092,
336109,
339620,
339621,
},
["[DNT] Summon Abomination"] = {
336094,
},
["Quiero ver el dinero"] = {
336095,
336113,
336198,
},
["Gases aturdidores"] = {
336096,
},
["Voluntad de la niebla capturada"] = {
336097,
},
["Matar abominación"] = {
336099,
336106,
},
["Barricade Ping"] = {
336100,
},
["Vaina de ánima inestable"] = {
336108,
},
["Remove Guardian Aura From Player"] = {
336112,
},
["Embate alaoscura"] = {
336114,
336115,
},
["Ráfaga de polvo"] = {
336116,
},
["Empoderamiento ritual"] = {
336117,
336119,
},
["Lleva un saco de gorm."] = {
336118,
},
["Gormonas"] = {
336123,
},
["Knockerbocker's Wares [DNT]"] = {
336129,
336189,
336274,
},
["Marcando"] = {
336132,
},
["Ola de choque demoledora"] = {
336137,
},
["I Dreamed a Dream: Client-Side Scene"] = {
336138,
},
["¡Cuidado con los zapatos!"] = {
336140,
},
["Prisma de pirosombra"] = {
336142,
336143,
},
["Llama de las sombras"] = {
336144,
384069,
409682,
421744,
428397,
429734,
432580,
1279597,
1279607,
1280132,
},
["Andar relajado"] = {
336147,
343296,
},
["Estilo impecable"] = {
336150,
},
["Misión de mundo activa"] = {
336152,
},
["Pon la rana en la bolsa"] = {
336156,
},
["Reservas de Draka"] = {
336157,
},
["Transporte veloz"] = {
336159,
},
["Servicio acelerado"] = {
336160,
},
["¡Escapa!"] = {
336171,
350180,
},
["Togas de colaborador"] = {
336178,
342094,
},
["Joyful Aura (DNT)"] = {
336179,
},
["Ráfaga de desesperación"] = {
336183,
},
["Ingredientes exquisitos"] = {
336184,
},
["¡Ñam! ¡Ñam! ¡Ñam!"] = {
336185,
},
["Chopping (DNT)"] = {
336186,
},
["Presa solitaria"] = {
336190,
336258,
},
["Victoria indeleble"] = {
336191,
336642,
},
["Maestría de alma - Artesanos"] = {
336194,
},
["Maestría de alma - Arquitectos"] = {
336195,
},
["Maestría de alma - Tejeánimas"] = {
336196,
},
["Maestría de alma - Todos"] = {
336197,
},
["Solo en las sombras"] = {
336201,
},
["WAWheelBarrowStand [DNT]"] = {
336202,
},
["[DNT] Ping: Darion Pull"] = {
336205,
},
["Erupción de basalto"] = {
336206,
},
["[DNT] Pull Player"] = {
336207,
},
["Trampa de negociante"] = {
336208,
336209,
},
["Juramento de soldado"] = {
336210,
336212,
},
["Quest Complete: Faulty Fireworks [DNT]"] = {
336213,
},
["Ecos del gran Cataclismo"] = {
336215,
336217,
},
["Postura de duelo"] = {
336219,
336236,
},
["Seguidor: Alajúbilo"] = {
336220,
},
["Seguidora: Hojaocaso"] = {
336221,
},
["Golpe del duelista"] = {
336222,
},
["Seguidora: Karynmwylyann"] = {
336223,
},
["Seguidor: Chalkyth"] = {
336224,
},
["Seguidor: Lloth'wellyn"] = {
336226,
},
["Seguidora: Yira'lya"] = {
336227,
},
["Desesperación resonante"] = {
336228,
},
["Tiro del duelista"] = {
336234,
},
["Chismoseando"] = {
336238,
336391,
336457,
},
["Sombra reconfortante"] = {
336239,
336808,
336885,
},
["Paladar refinado"] = {
336243,
},
["Símbolo de aprecio"] = {
336245,
337470,
337471,
},
["Pisotón baboso"] = {
336246,
},
["El alma de la fiesta"] = {
336247,
},
["Rastreador de misiones Alajúbilo"] = {
336248,
},
["Kill Credit: Wayward Gormling"] = {
336251,
},
["Escupitajo pegajoso"] = {
336252,
},
["Arrojar baba"] = {
336253,
468725,
},
["Explosión de mugre"] = {
336255,
},
["Rastreadora de misiones Hojanoche"] = {
336259,
},
["Rastreadora de misiones Karynmwylyann"] = {
336261,
},
["Rastreador de misiones Chalkyth"] = {
336263,
},
["Mord'rethar Aura"] = {
336264,
},
["Rastreador de misiones Lloth'wellyn"] = {
336265,
},
["Concentración relámpago"] = {
336266,
336267,
336269,
373474,
373475,
},
["Segura"] = {
336268,
},
["Ira rebosante"] = {
336270,
},
["Invocar orbe de teletransportación"] = {
336275,
},
["Furia explosiva"] = {
336277,
336279,
},
["Recuperar recuerdos"] = {
336278,
},
["[DNT] Set World State: Boss 2"] = {
336280,
},
["[DNT] Player Tier Choice: Boss 2"] = {
336281,
},
["[DNT] Player Tier Choice: Boss 3"] = {
336286,
},
["[DNT] Player Tier Choice: Boss 4"] = {
336287,
},
["[DNT] Player Tier Choice: Boss 5"] = {
336288,
},
["[DNT] Player Tier Choice: Boss 6"] = {
336289,
},
["[DNT] Player Tier Choice: Boss 7"] = {
336290,
},
["[DNT] Player Tier Choice: Boss 8"] = {
336291,
},
["Señal de avance"] = {
336293,
350204,
},
["[DNT] Player Tier Choice: Boss 9"] = {
336294,
},
["[DNT] Player Tier Choice: Boss 10"] = {
336295,
},
["[DNT] Set World State: Boss 3"] = {
336297,
},
["[DNT] Set World State: Boss 4"] = {
336298,
},
["[DNT] Set World State: Boss 5"] = {
336299,
},
["[DNT] Set World State: Boss 6"] = {
336300,
},
["[DNT] Set World State: Boss 7"] = {
336302,
},
["[DNT] Set World State: Boss 8"] = {
336303,
},
["[DNT] Set World State: Boss 9"] = {
336304,
},
["[DNT] Set World State: Boss 10"] = {
336305,
},
["Grano de raíz de semilla silvestre"] = {
336307,
},
["Validated Objectives Completed (DNT)"] = {
336308,
},
["Zayhad Final Credit (DNT)"] = {
336310,
},
["Arañuelo tragasangre"] = {
336311,
},
["Aparato armonioso"] = {
336314,
},
["Tormenta congelante"] = {
336316,
336318,
336319,
336321,
336380,
},
["Arañuelos recién nacidos"] = {
336320,
},
["Teleport From Finale Scenario [DNT]"] = {
336324,
348107,
},
["Tetera de la suerte de Tubín"] = {
336325,
},
["Depositar ánima"] = {
336327,
336456,
336767,
345706,
347555,
360537,
360634,
},
["Bounding Shroom [DNT]"] = {
336329,
336330,
336331,
336333,
336335,
336336,
},
["[DNT] Ping Gormlings"] = {
336346,
338487,
339622,
339731,
342118,
342119,
342120,
342121,
},
["Succionar almas"] = {
336347,
336348,
418617,
},
["Recovering Memories (DNT)"] = {
336353,
},
["Energía de Fuego"] = {
336358,
374031,
},
["Invocar babosas"] = {
336361,
},
["Regalo generoso"] = {
336362,
336378,
},
["Ping Self: Find Rare Mushroom [DNT]"] = {
336363,
},
["TP Credit"] = {
336366,
},
["Perk 7: Quest Complete [DNT]"] = {
336368,
},
["Estimulante inestable"] = {
336369,
},
["Sombras cauterizantes"] = {
336370,
336373,
459990,
459992,
},
["Resistencia a golpes críticos"] = {
336371,
336372,
},
["Pegote ardiente"] = {
336374,
},
["[DNT] Return Hammer"] = {
336375,
},
["Entregar regalo generoso"] = {
336376,
},
["Negación de daño"] = {
336379,
},
["[DNT] Dummy Visual"] = {
336381,
462561,
},
["Estigia inestable"] = {
336383,
},
["Cancel Rooted Memories (DNT)"] = {
336386,
},
["Esfera de esencia sellada"] = {
336387,
},
["El peso de la contrición"] = {
336388,
336404,
},
["Invocación: Carretilla"] = {
336403,
},
["Predecir muerte"] = {
336409,
},
["Gossip Blocker [DNT]"] = {
336410,
},
["Calidad"] = {
336411,
1264994,
1264995,
1265651,
1265652,
1265653,
1265654,
1265655,
1265656,
1265657,
1265658,
1265710,
1265711,
1265712,
},
["Chispa mortal"] = {
336412,
},
["La antorcha del desafío"] = {
336414,
},
["Legendary Crafting - Rune 01 (DNT)"] = {
336419,
},
["Legendary Crafting - Rune 02 (DNT)"] = {
336421,
},
["Legendary Crafting - Rune 03 (DNT)"] = {
336422,
},
["Legendary Crafting - Rune 04 (DNT)"] = {
336423,
},
["Legendary Crafting - Rune 05 (DNT)"] = {
336424,
},
["Legendary Crafting - Rune 06 (DNT)"] = {
336425,
},
["Legendary Crafting - Rune 07 (DNT)"] = {
336426,
},
["Legendary Crafting - Rune 08 (DNT)"] = {
336427,
},
["Legendary Crafting - Rune 09 (DNT)"] = {
336428,
},
["Legendary Crafting - Rune 10 (DNT)"] = {
336429,
},
["Legendary Crafting - Rune 11 (DNT)"] = {
336430,
},
["Legendary Crafting - Rune 12 (DNT)"] = {
336431,
},
["Legendary Crafting - Armor - Boots (DNT)"] = {
336432,
},
["Legendary Crafting - Armor - Bracers (DNT)"] = {
336433,
},
["Legendary Crafting - Armor - Chest (DNT)"] = {
336434,
},
["Legendary Crafting - Armor - Gloves (DNT)"] = {
336435,
},
["Legendary Crafting - Armor - Head (DNT)"] = {
336436,
},
["Legendary Crafting - Armor - Neck (DNT)"] = {
336437,
},
["Legendary Crafting - Armor - Ring (DNT)"] = {
336438,
},
["Legendary Crafting - Armor - Cloak (DNT)"] = {
336439,
},
["Legendary Crafting - Armor - Shoulder (DNT)"] = {
336440,
},
["Legendary Crafting - Armor - Waist (DNT)"] = {
336441,
},
["Encender la llama del desafío"] = {
336442,
},
["Legendary Crafting - Armor - Pants (DNT)"] = {
336443,
},
["Cristalización masiva"] = {
336448,
},
["Baluarte de Maldraxxus"] = {
336449,
336450,
336451,
357426,
357427,
357428,
},
["Furia interna"] = {
336452,
},
["Credit - Asked for Transport to Mushroom Ring [DNT]"] = {
336455,
},
["[DNT] Replace Hammer"] = {
336459,
},
["Frío implacable"] = {
336460,
},
["Met Marasmius (DNT)"] = {
336462,
},
["Explosión de aceite de las sombras"] = {
336463,
},
["Credit - Met Marasmius [DNT]"] = {
336464,
},
["Escudo de luz pulsante"] = {
336465,
336850,
},
["Frozen Grasp Convo"] = {
336468,
},
["Bóveda celestial"] = {
336470,
},
["Núcleo tembloroso"] = {
336472,
},
["[DNT] Slime Trigger"] = {
336474,
},
["Credit Eligible"] = {
336476,
},
["Ambiente de la corte"] = {
336483,
336484,
},
["Cenizas de huesos de no-muerto"] = {
336485,
},
["On the Island (DNT)"] = {
336487,
},
["Vela santificada"] = {
336489,
},
["Humor y tributo de los invitados"] = {
336490,
},
["Puntaje total"] = {
336491,
},
["Brote de fuego seco"] = {
336492,
},
["Hoja caída prístina"] = {
336493,
},
["Credit - Got Compost [DNT]"] = {
336495,
},
["Destinos entrelazados"] = {
336496,
},
["[DNT] Periodic Dummy Ping"] = {
336500,
},
["Quest Complete: Court Gossip [DNT]"] = {
336503,
},
["[DNT] Dummy Ping"] = {
336504,
340859,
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
["Llenando"] = {
336506,
},
["Reflejo cristalino"] = {
336507,
336509,
401211,
401212,
1247544,
},
["Tutorial Scenario Start [DNT]"] = {
336510,
},
["Crear botella"] = {
336511,
},
["Quest Complete: Blob of Slime [DNT]"] = {
336513,
},
["Maleficio menor"] = {
336514,
336519,
},
["Hacha de runas maldraxxi"] = {
336516,
},
["Prueba de aumento de un 50% del daño crítico/sanación"] = {
336518,
},
["Modificador de % de 10% de daño crítico de Descarga de las sombras"] = {
336521,
},
["Propulsión helada"] = {
336522,
378433,
},
["Quest Complete: Cluster of Seeds [DNT]"] = {
336523,
},
["Cancelar maleficio menor"] = {
336525,
},
["Golpes calculados"] = {
336526,
},
["Ventaja: Espejo de vanidad"] = {
336527,
},
["Ventaja: Muñecos de práctica"] = {
336528,
},
["Ventaja: Ventaja 18"] = {
336529,
},
["Ventaja: Ventaja 19"] = {
336530,
},
["Ventaja: Deslices"] = {
336531,
},
["Ventaja: Ventaja 21"] = {
336532,
},
["Visiones de sir Denathrius"] = {
336533,
},
["Ventaja: Sombrero de fiesta del heraldo de la fiesta"] = {
336534,
},
["Ventaja: Ventaja 24"] = {
336535,
},
["Ventaja: Ventaja 25"] = {
336536,
},
["Ventaja: Ventaja 26"] = {
336537,
},
["Ventaja: Ventaja 27"] = {
336538,
},
["Ventaja: Ventaja 28"] = {
336539,
},
["Ventaja: Ventaja 29"] = {
336540,
},
["Ventaja: Ventaja 30"] = {
336541,
},
["Translocación cronomágica"] = {
336545,
},
["Bastón de runas maldraxxi"] = {
336546,
346551,
},
["Copa de plata santificada"] = {
336549,
},
["Hojarruna maldraxxi"] = {
336550,
},
["Conducto de ánima"] = {
336551,
336555,
},
["Mirada purificadora"] = {
336559,
336561,
},
["Chorro devorador"] = {
336560,
336599,
336631,
337492,
337494,
337495,
358116,
358117,
358118,
},
["Ánima abrasadora"] = {
336563,
},
["Martillo de purificación"] = {
336566,
},
["Aullido discordante"] = {
336567,
},
["Mordisco de hielo"] = {
336569,
},
["Fragmentizo marchitante"] = {
336586,
336587,
},
["Fronda del heraldo"] = {
336588,
},
["Vigilia de la guardia de la reina"] = {
336592,
336595,
336791,
},
["Bug - Track target in channel issue"] = {
336594,
},
["Ofensiva coordinada"] = {
336598,
336602,
},
["Gritos perturbadores"] = {
336601,
},
["Desbloquear conducto"] = {
336604,
},
["Disparo temible"] = {
336605,
},
["Raíz tamizaalmas"] = {
336606,
336608,
336609,
336610,
},
["Arco siniestro"] = {
336611,
},
["Correa de cuero desgastado"] = {
336612,
},
["Protección del invierno"] = {
336613,
382424,
},
["Ascua oscurecida"] = {
336615,
336619,
},
["Lazo de Xuen"] = {
336616,
345690,
392986,
393058,
},
["Temporizador de la Corte de Brasas"] = {
336617,
336620,
336622,
336623,
},
["Baluarte de lealtad"] = {
336618,
336621,
},
["9.0 Carry Maldraxxus Thread Spool"] = {
336624,
},
["Tomo de los vencidos"] = {
336625,
},
["Tubería de babas"] = {
336626,
347552,
},
["Invocar carrete de hilotajo"] = {
336627,
},
["Arma de asta eterna"] = {
336628,
336629,
},
["Aliento primordial"] = {
336632,
336637,
336638,
342330,
},
["Falla devoradora"] = {
336641,
336833,
336835,
336837,
337493,
337497,
358085,
358086,
358091,
358093,
358105,
440311,
440313,
440314,
440315,
440316,
440317,
454783,
},
["Sextante calibrado"] = {
336643,
},
["Ride Runestag (DNT)"] = {
336644,
},
["Invocar colisión de baluarte de esqueleto"] = {
336645,
},
["Nova de falla"] = {
336646,
336648,
336653,
336654,
},
["Temor a la pérdida"] = {
336652,
},
["Prueba: Mortimer, el loco"] = {
336655,
},
["Salida de fénix renacido"] = {
336658,
},
["Orden: Desenfreno"] = {
336659,
},
["Un nuevo amigo"] = {
336665,
},
["[DNT] Torch Activated"] = {
336670,
336682,
336683,
336684,
336685,
},
["Interact - Grouper [DNT]"] = {
336672,
},
["[DNT] Summon Trap"] = {
336673,
362598,
411731,
},
["Prueba: Athanos"] = {
336675,
},
["Tetera formal"] = {
336676,
336689,
},
["Té formal de Stefan"] = {
336681,
},
["Choose Teapot [DNT]"] = {
336686,
},
["Needs Tea [DNT]"] = {
336690,
},
["Struggling Fish [DNT]"] = {
336691,
},
["Aprender Forma de alma"] = {
336692,
},
["Estandarte de desafío"] = {
336694,
},
["ReverseCast: Challenge (JDA)"] = {
336696,
336698,
340347,
},
["Duelo casual"] = {
336697,
},
["Maintain: Moonberry [DNT]"] = {
336699,
},
["Summon: Moonberry [DNT]"] = {
336700,
353106,
},
["Cancel Maintain Moonberry [DNT]"] = {
336701,
},
["No Guard Gossip [DNT]"] = {
336706,
},
["Invocar reptadores"] = {
336709,
},
["Desperdicio hediondo"] = {
336710,
336712,
336713,
336715,
341242,
},
["Alijo de ánima peligroso"] = {
336711,
},
["Poción de fortificación"] = {
336714,
},
["Placa ósea llameante"] = {
336716,
},
["Libro de rituales"] = {
336717,
336718,
336719,
},
["Ritual de debilidad"] = {
336720,
},
["Ritual de descomposición"] = {
336721,
376474,
422538,
423198,
436844,
},
["Ritual del destino"] = {
336722,
},
["Credit - Got Large Candle Stub [DNT]"] = {
336723,
},
["Credit - Got Small Candle Stub [DNT]"] = {
336724,
},
["Credit - Got Candle Drip [DNT]"] = {
336725,
},
["Flecha infundida"] = {
336728,
336729,
},
["Equilibrio elemental"] = {
336730,
336731,
336732,
336733,
347348,
347349,
378271,
378272,
378273,
378274,
378275,
378277,
},
["Muerte ardiente del rompecielos"] = {
336734,
378310,
},
["Elementos profundamente arraigados"] = {
336738,
378270,
},
["Recordatorio ancestral"] = {
336741,
},
["Aparato trampero de Nesingwary"] = {
336743,
336744,
378759,
378761,
},
["Campana elísea silenciosa"] = {
336750,
},
["Lanza salvaje"] = {
336753,
336754,
},
["Atar manifestación"] = {
336756,
},
["Restauración rebosante"] = {
336757,
},
["Caparazón desestabilizado"] = {
336758,
337258,
},
["Bastón de zarzal"] = {
336760,
},
["Toque de angustia"] = {
336763,
},
["Vínculo de jade"] = {
336773,
388031,
},
["Summon Devourer [DNT]"] = {
336776,
},
["[DNT] Glutharn's Chest Locked"] = {
336781,
},
["Llave de portavoz de la muerte"] = {
336784,
},
["Cancel Slaughter Ping"] = {
336785,
},
["Placement Visual"] = {
336786,
},
["Garrapata cadavérica - Lanzar a jugador"] = {
336790,
},
["Mordretha Spawn RP Aura"] = {
336793,
},
["Quitar"] = {
336795,
1237887,
},
["Corriente inmovilizadora"] = {
336796,
336797,
336799,
},
["Taxi hasta la cima"] = {
336800,
342640,
},
["Falla invasora"] = {
336801,
},
["Scenario Completed [DNT]"] = {
336802,
},
["Mordedura abismal"] = {
336803,
355214,
},
["Eyección inestable"] = {
336804,
1236932,
1236933,
1237072,
1237074,
1243618,
},
["Embate absorbente"] = {
336811,
},
["Niebla rutilante"] = {
336812,
388020,
},
["Equipamiento dañado"] = {
336814,
},
["Catalyst Beam Visual"] = {
336815,
},
["Orden temible"] = {
336819,
378743,
1226285,
1226287,
},
["Liberar almas"] = {
336820,
357219,
357220,
357221,
1271067,
1271075,
},
["Catarata infernal"] = {
336821,
336832,
},
["Picadura de cobra de despiertallamas"] = {
336822,
336826,
},
["Machaque debilitante"] = {
336834,
1236957,
},
["[DNT] Generic - Flying Kyrian Channel Omni Special"] = {
336836,
},
["Hambre mortal"] = {
336838,
},
["Ysera Bombing Run (DNT)"] = {
336840,
},
["Llama de batalla"] = {
336841,
346746,
},
["Fisuras viles"] = {
336842,
336843,
344858,
344860,
344861,
344863,
},
["Colmillos penetrantes de acecharylak"] = {
336844,
336845,
},
["Imagen conjurada"] = {
336846,
},
["Glaive Collection (DNT)"] = {
336847,
},
["Poder de arqueología 9.0"] = {
336848,
},
["Enfoque certero de Garra de Águila"] = {
336849,
336851,
389449,
389450,
},
["Llama maestra"] = {
336852,
},
["Ingredientes reconstituyentes"] = {
336853,
336874,
},
["Colapso devorador"] = {
336854,
337496,
345636,
},
["Ping Tender"] = {
336855,
},
["Armamento vil"] = {
336857,
336859,
},
["Espía poseído"] = {
336860,
},
["Núcleo de abominación palpitante"] = {
336864,
336865,
336871,
},
["Enfoque de ascuas"] = {
336866,
},
["Artimaña de acechaserpientes"] = {
336870,
378888,
},
["Prodigio arcano"] = {
336873,
},
["Send Event: Mortal Soul Image [DNT]"] = {
336876,
},
["Send Event: Winter Queen Image [DNT]"] = {
336877,
},
["Secretos de la vigilia insomne"] = {
336878,
336892,
},
["Empower Area (soulshape) [DNT]"] = {
336883,
},
["Entumecimiento persistente"] = {
336884,
336887,
},
["Precisión abisal"] = {
336886,
336889,
383782,
383783,
},
["Encantamiento de quebrantador de voluntades"] = {
336888,
},
["Tropiezo desorientador"] = {
336890,
336891,
},
["Caos aterrador"] = {
336893,
},
["Mellizos de la sacerdotisa del sol"] = {
336897,
373466,
},
["Marca de francotirador"] = {
336898,
},
["Golpes desorientadores de acecharylak"] = {
336901,
},
["Inyectores de veneno latente"] = {
336902,
336903,
336904,
},
["Chelra, la filomuro"] = {
336905,
336906,
},
["Fragmentos de hueso de carnicero"] = {
336907,
336908,
347827,
},
["Edificación: Poza de dragadores"] = {
336912,
},
["Edificación: Caseta de seguridad"] = {
336913,
347294,
},
["Personal: Decoradores dragadores"] = {
336914,
},
["Personal: Escenógrafos"] = {
336916,
},
["Personal: Embajador"] = {
336918,
336937,
339146,
339147,
},
["Personal: Meseros"] = {
336925,
},
["Personal: Seguridad"] = {
336932,
},
["Adventures Debug - Revendreth"] = {
336944,
336989,
},
["Adventures Debug - Bastion"] = {
336954,
338323,
},
["Volcán activo"] = {
336955,
336956,
337156,
337188,
337196,
337198,
337199,
338289,
},
["Volcanes dormidos"] = {
336957,
},
["Volcán dormido"] = {
336958,
},
["Adventures Debug - Ardenweald"] = {
336959,
338350,
},
["Escupitajo de brasas"] = {
336964,
},
["Derviche de ánima"] = {
336966,
336968,
337009,
337013,
337269,
341643,
345655,
345656,
345658,
345659,
345660,
345661,
},
["Desde las cenizas"] = {
336967,
336969,
342344,
369897,
369898,
369901,
377927,
377928,
377929,
377930,
377931,
377932,
410740,
410743,
1249722,
1249723,
1249724,
},
["Trampa cegadora"] = {
336971,
336975,
336991,
},
["Chirrido de otro mundo"] = {
336972,
346652,
},
["Locura chillante"] = {
336974,
},
["Ventaja: Recepcionistas"] = {
336980,
},
["Ventaja: Aperitivos"] = {
336981,
},
["Ventaja: Degustación de ánima"] = {
336982,
},
["Ventaja: Asientos cómodos"] = {
336983,
},
["Causar dolor"] = {
336984,
},
["Soul Warden Spell Visual"] = {
336985,
337016,
337017,
337018,
},
["Mejora: Lista de invitados"] = {
336986,
336987,
336988,
},
["Ánima expuesta"] = {
336990,
},
["Disciplina de la arboleda"] = {
336992,
},
["Update Timers [DNT]"] = {
336993,
},
["Don del exánime"] = {
336999,
},
["[DNT] Absorption Complete FX"] = {
337004,
},
["Arrebato de poder"] = {
337006,
337679,
337711,
341713,
},
["Letargo de la Soñadora"] = {
337014,
},
["Semilla de ánima"] = {
337015,
337024,
337175,
},
["Entrada de vehículo de Twigin"] = {
337019,
337740,
337895,
},
["Lluvia oscura"] = {
337021,
337026,
337027,
337028,
337029,
},
["[DNT] Cosmetic - Purity Beam 01"] = {
337022,
},
["[DNT] Cosmetic - Purity Beam 02"] = {
337023,
},
["[DNT] Bron Vehicle"] = {
337025,
343529,
},
["Corazón pecaminoso"] = {
337031,
},
["[DNT] Cosmetic - Purity Beam 03"] = {
337033,
},
["(DNT) Mikanikos FX Aura"] = {
337034,
344027,
},
["[DNT] Cosmetic - Lysonia Beam 01"] = {
337035,
},
["Vórtice de ánima"] = {
337036,
337115,
337118,
341649,
344443,
344447,
},
["Obteniendo conocimiento"] = {
337039,
},
["[DNT] Generic - Kyrian Beam Channel on Stalkers"] = {
337040,
},
["Conocimiento de ritualista"] = {
337041,
},
["Transformación de espina"] = {
337042,
},
["Reliquia de sinergia demoníaca"] = {
337057,
337060,
},
["Cólera de los ascendidos"] = {
337058,
},
["Habilidad de clase de los venthyr"] = {
337059,
},
["Acceso de área bloqueado"] = {
337062,
},
["Salva de descarga cinérea"] = {
337063,
},
["Voz olvidada"] = {
337064,
},
["Escisión"] = {
337071,
},
["Salva mortisombra"] = {
337072,
},
["Favor de Mikanikos"] = {
337076,
},
["Estima de Mikanikos"] = {
337077,
},
["Transferencia veloz"] = {
337078,
337079,
},
["Bendición de Mikanikos"] = {
337080,
},
["Credit - Convinced Nadjia[DNT]"] = {
337081,
},
["Resonancia envolvente"] = {
337082,
},
["Cosmetic FX"] = {
337083,
337094,
},
["Técnica de acrobacia"] = {
337084,
},
["Decreto: Bendición de Mikanikos"] = {
337086,
},
["Malicia succionada"] = {
337087,
337090,
},
["Decreto: Estima de Mikanikos"] = {
337088,
},
["Decreto: Favor de Mikanikos"] = {
337089,
},
["Favor de Baya Lunar"] = {
337091,
},
["Estima de Baya Lunar"] = {
337092,
},
["Color"] = {
337093,
},
["Bendición de Baya Lunar"] = {
337095,
},
["Zarzas espinosas"] = {
337098,
},
["Reanimación de Patada del sol"] = {
337099,
337101,
},
["Réquiem abrumador"] = {
337102,
337109,
337112,
337121,
},
["Decreto: Bendición de Baya Lunar"] = {
337103,
},
["Decreto: Estima de Baya Lunar"] = {
337104,
},
["Decreto: Favor de Baya Lunar"] = {
337105,
},
["Agonía perpetua de Azj'Aqir"] = {
337106,
},
["Salva de descarga siniestra"] = {
337110,
},
["Tormenta de ánima"] = {
337116,
337117,
},
["Brebaje hirviente"] = {
337119,
383698,
},
["Cólera maléfica"] = {
337122,
337125,
387013,
387014,
},
["Criocongelación"] = {
337123,
382292,
},
["Crear nota"] = {
337127,
},
["Nuevo recluta"] = {
337129,
342978,
343512,
343515,
},
["Mortisombras"] = {
337131,
},
["Prueba: Echthra"] = {
337133,
},
["Efervescencia celestial"] = {
337134,
},
["Potencial implosivo"] = {
337135,
337139,
},
["Energía desviada"] = {
337136,
337137,
382270,
382272,
},
["Llamada aterradora de inquisidor siniestro"] = {
337141,
337142,
342997,
},
["Amuleto de Eurídea"] = {
337143,
337150,
},
["El favor de la Condesa"] = {
337145,
},
["Fuerzas de la pesadilla astada"] = {
337146,
},
["La estima de la Condesa"] = {
337147,
},
["Daga en la oscuridad"] = {
337149,
},
["Decreto: Bendición de la Condesa"] = {
337151,
},
["Decreto: Estima de la Condesa"] = {
337152,
},
["Decreto: Favor de la Condesa"] = {
337153,
},
["Concentración perturbadora"] = {
337154,
337155,
384042,
384043,
},
["Canción triste"] = {
337157,
},
["Volcano Cosmetic"] = {
337158,
},
["Núcleo de araña corpulenta"] = {
337159,
337161,
},
["Confines de la demencia"] = {
337162,
383922,
},
["Invocar mesa de costurero"] = {
337165,
},
["Cenizas de Azj'Aqir"] = {
337166,
},
["Locura de Azj'Aqir"] = {
337169,
337170,
387400,
387409,
387413,
387414,
},
["Quest Complete: Ember Court Scenario [DNT"] = {
337171,
},
["Contenedor de voluntad oscura"] = {
337173,
},
["Credit - Recruiting Poster Placed [DNT]"] = {
337174,
},
["Soy un ave"] = {
337179,
},
["Cancelar Soy un ave"] = {
337181,
},
["Arena Boss - Plague Doctor Spawn Cosmetic"] = {
337185,
},
["Arena Boss - Necromancer Spawn Cosmetic"] = {
337186,
},
["Habilidad de clase kyriana"] = {
337187,
},
["Dolor sin fin"] = {
337189,
},
["Habilidad de clase de los necroseñores"] = {
337190,
},
["Habilidad de clase de los noctifeéricos"] = {
337191,
339043,
},
["Marca del mago"] = {
337192,
},
["Cosmetic - Rune Lock (DNT)"] = {
337195,
},
["Leyenda de la grulla"] = {
337201,
},
["Arcane Upwell"] = {
337202,
},
["Lanza del destierro"] = {
337207,
},
["[DNT] Equip Deep Echo Trident"] = {
337208,
},
["Acometida abrasadora"] = {
337211,
337277,
},
["Screen FX"] = {
337213,
},
["Ping First Cave Clones"] = {
337216,
},
["Cosmetic Wall Busting"] = {
337219,
337233,
337236,
},
["Pacificación parasitaria"] = {
337220,
337235,
},
["Invocar alma medio enterrada"] = {
337222,
},
["Warlord Boss - PvP Mechanic - Winner Emote"] = {
337223,
},
["Crecimiento de llamas"] = {
337224,
},
["Susurro de Yu'lon"] = {
337225,
337267,
337268,
388038,
388040,
388044,
},
["Agonía atroz"] = {
337227,
},
["Adventures Debug - All"] = {
337229,
},
["Warlord Boss - PvP Mechanic - Loser Emote"] = {
337230,
},
["Adventures Debug - Maldraxxus"] = {
337232,
341313,
},
["Cancel Phase Shift & Cancel Bird"] = {
337234,
},
["Conectando"] = {
337237,
337385,
337391,
337396,
427132,
427133,
430366,
},
["Segar vitalidad"] = {
337238,
},
["Soulshaped Audience [dnt]"] = {
337239,
},
["Artificio del Archimago"] = {
337240,
337244,
},
["Chi revitalizador"] = {
337241,
337242,
387765,
387766,
},
["REUSE ME [DNT]"] = {
337243,
},
["Bloqueador de hielo"] = {
337248,
342056,
},
["Anulación parasitaria"] = {
337249,
337251,
},
["Andar evasivo"] = {
337250,
343764,
},
["Dominación parasitaria"] = {
337253,
337255,
},
["Estatua de la Legión Pétrea (masculino)"] = {
337256,
},
["Tempestad del iluminado"] = {
337257,
383396,
383427,
423591,
},
["Caminata junto al buey"] = {
337264,
387219,
},
["Brawling Flame <NYI>"] = {
337271,
},
["Ascuas de vestiduras diabólicas"] = {
337272,
},
["Mordretha Floor Test"] = {
337274,
},
["Ensalmo de presteza"] = {
337275,
337278,
382293,
382294,
},
["[DNT] Aura of Darkness"] = {
337281,
337284,
},
["Añadir verificador"] = {
337283,
},
["Golpe con claridad"] = {
337286,
},
["Último barril de Cerveza de trueno"] = {
337288,
383707,
},
["Summon Covenant Ability Bunny"] = {
337289,
},
["Trago poderoso"] = {
337290,
337994,
},
["Condensador del último emperador"] = {
337292,
392989,
1248213,
},
["Barrera de tempestad"] = {
337293,
337299,
382289,
382290,
},
["Lúpulos de médula ósea"] = {
337295,
392987,
},
["Toque fatal"] = {
337296,
394123,
450832,
},
["Delicia del invocador"] = {
337298,
338321,
388661,
388663,
},
["Reflejos imbuidos"] = {
337301,
},
["Desprecio sañoso"] = {
337302,
383885,
},
["Camino de los feéricos"] = {
337303,
},
["Kill Credit: Soulbind with Niya"] = {
337306,
},
["Plaga necrótica"] = {
337307,
337308,
337309,
337311,
337312,
337316,
337318,
337321,
},
["Credit - Sootible Hat [DNT]"] = {
337314,
},
["Subidón de proteína de gorm"] = {
337317,
},
["Plato con quiche de gorm"] = {
337319,
},
["Summon Covenant Ability Aura"] = {
337320,
},
["Tácticas expertas"] = {
337322,
337323,
337324,
},
["Runecarver Break Free (DNT)"] = {
337325,
},
["Fluorescencia"] = {
337327,
},
["Babosa irradiada"] = {
337328,
},
["Baba hiperreactiva"] = {
337329,
343566,
343567,
343572,
343576,
},
["Efecto de círculo"] = {
337330,
338839,
},
["Cancelar efecto de círculo"] = {
337331,
},
["Palma del tigre impetuosa"] = {
337332,
393049,
},
["Ira entrópica"] = {
337333,
1237697,
1237698,
1237699,
1237700,
},
["Trecho Celestial de Keefer"] = {
337334,
337340,
344021,
358759,
},
["Agotamiento de Trecho Celestial"] = {
337341,
},
["Deflagración de chi"] = {
337342,
393056,
},
["Enfoque nublado"] = {
337343,
337476,
},
["Saeta mística"] = {
337344,
},
["Vapuleo triple"] = {
337349,
},
["Red hexagonal"] = {
337355,
},
["Aborrecimiento"] = {
337357,
},
["Prueba: Kalisthene"] = {
337360,
},
["Astilla mortal"] = {
337362,
337364,
337369,
337480,
339350,
339352,
339354,
339355,
342665,
},
["Docilidad"] = {
337363,
348242,
},
["Núcleo de centurión inerte"] = {
337367,
},
["[DNT] Death Missile"] = {
337370,
342157,
},
["Fedrum fundido"] = {
337374,
},
["[DNT] Charged Core"] = {
337375,
},
["Cargar unidad"] = {
337376,
},
["Feeris vibrante"] = {
337378,
},
["Feeris marchito"] = {
337379,
},
["[DNT] Unlock Ansid's Cage"] = {
337384,
},
["Aprender Forjacarne"] = {
337388,
},
["Visitar a la usurpadora Simona en Torre Muroscuro"] = {
337390,
},
["Credit: Examine Elder (Backup)"] = {
337393,
},
["Fisuras del alma"] = {
337397,
344781,
344856,
},
["Credit: \"Granny\" Slain (Backup)"] = {
337398,
},
["Credit: \"Nelwyn\" Confronted (Backup)"] = {
337400,
},
["Credit: Mire Tricksters Slain (Backup)"] = {
337401,
},
["Vida"] = {
337402,
},
["Credit: Found Tirna Vaal (Backup)"] = {
337404,
},
["Protección de brotes drust"] = {
337405,
},
["Credit: Continued Down Road 1 (Backup)"] = {
337409,
},
["Credit: Speak With Upset Sylvar (Backup)"] = {
337410,
},
["Lazo de piedra"] = {
337412,
337465,
337467,
},
["Aliento del apocalíptico"] = {
337414,
},
["Cascada de hielo"] = {
337415,
337416,
337417,
337418,
},
["Furia sombrastilla"] = {
337419,
},
["Guía reclutado"] = {
337421,
},
["Azote sombrastilla"] = {
337422,
},
["[DNT] Give Currency"] = {
337423,
},
["AICast: Queue [DNT]"] = {
337424,
},
["Evaluar grilla"] = {
337425,
337572,
337573,
337574,
340865,
},
["Puntas de flecha inferiores"] = {
337426,
},
["Montón de puntas de flecha de acechador"] = {
337427,
},
["[DNT] Bron Vehicle Cancel"] = {
337428,
},
["Rescatar cautivos"] = {
337442,
},
["Boss trapped"] = {
337443,
},
["AICast: Queue (Tutorial) [DNT]"] = {
337447,
},
["Credit (DNT)"] = {
337449,
344959,
345941,
457956,
467577,
468056,
},
["Trapped FX"] = {
337453,
},
["Devorar flor"] = {
337457,
},
["Invocación: Recolector de charco de fango"] = {
337461,
},
["Fade In Effect"] = {
337464,
},
["Shattering Lance Convo 01"] = {
337468,
},
["Shattering Lance Convo 02"] = {
337469,
},
["Despuntar del alba"] = {
337473,
337992,
337993,
387991,
387994,
387995,
},
["Erupción de granito"] = {
337474,
428703,
428706,
428709,
},
["X'anshi, regreso del Arzobispo Benedictus"] = {
337477,
},
["Brotes astillantes"] = {
337478,
337479,
339349,
},
["Equipo de batalla de Xuen"] = {
337481,
392993,
},
["Ignición jade"] = {
337483,
392979,
},
["Canto fúnebre orofeico"] = {
337485,
337486,
},
["Prueba: Azaruux"] = {
337488,
},
["Embate aniquilador"] = {
337491,
},
["Empujando carretilla"] = {
337498,
344651,
348014,
},
["Solicitar parada"] = {
337499,
},
["Palos en la rueda"] = {
337500,
},
["Don't Show Spear [DNT]"] = {
337503,
},
["Angustia colectiva"] = {
337504,
390152,
},
["Taste Test"] = {
337505,
},
["Toast: Crasher 1 (Bar Fill) [DNT]"] = {
337507,
},
["Depósito de ánima explosivo"] = {
337508,
},
["Pinchadura sanguina"] = {
337510,
},
["Destello ascualumbra"] = {
337511,
},
["Farol ascualumbra"] = {
337512,
},
["Tormenta curtida"] = {
337513,
337530,
337531,
},
["Complete: Event (Normal) [DNT]"] = {
337514,
},
["Complete: Event (Elite) [DNT]"] = {
337515,
},
["Permallama"] = {
337516,
},
["Farol permaardor"] = {
337517,
435473,
},
["Perspicacia súbita"] = {
337518,
},
["Toast: Crasher 1 (Boss) [DNT]"] = {
337519,
},
["Grito del vigía"] = {
337520,
},
["Toast: Crasher 2 (Boss) [DNT]"] = {
337521,
},
["Toast: Crasher 2 (Bar Fill) [DNT]"] = {
337522,
},
["Toast: Crasher 3 (Boss) [DNT]"] = {
337523,
},
["Toast: Crasher 3 (Bar Fill) [DNT]"] = {
337524,
},
["Toast: Crasher 4 (Boss) [DNT]"] = {
337525,
},
["Toast: Crasher 4 (Bar Fill) [DNT]"] = {
337526,
},
["Toast: Crasher 5 (Boss) [DNT]"] = {
337527,
},
["Toast: Crasher 5 (Bar Fill) [DNT]"] = {
337528,
},
["Poderío de medio gigante"] = {
337532,
345871,
},
["Holding Mug [DNT]"] = {
337533,
345982,
},
["Favor de Mirada oscura"] = {
337534,
350726,
389708,
391345,
},
["Swimsuit [DNT]"] = {
337536,
},
["Muck Jump Visuals [DNT]"] = {
337537,
},
["Delay Toggle (5 Min) [DNT]"] = {
337538,
},
["Bandera de los forajidos"] = {
337540,
},
["Fortificación de llama vil"] = {
337545,
337546,
389705,
393009,
},
["Muñeca confiable"] = {
337554,
},
["Muñeca rosa"] = {
337555,
},
["Furia magmática"] = {
337557,
},
["Azotagénesis"] = {
337559,
337560,
337562,
344784,
},
["Veneno de azotador"] = {
337566,
441510,
},
["Espadas caóticas"] = {
337567,
408122,
},
["Poder de Shaohao"] = {
337570,
},
["Energía de chi"] = {
337571,
393057,
},
["Feeris nuevo"] = {
337575,
342612,
342613,
345434,
345685,
},
["Cuidadora de feeris"] = {
337582,
},
["Hold Chalice(Fancy) - Venthyr [DNT]"] = {
337584,
346009,
},
["El resguardo de piedra"] = {
337585,
337590,
347962,
347963,
357524,
357525,
},
["Teleport to Target (Object) [DNT]"] = {
337593,
},
["El Dechado demente"] = {
337594,
},
["Gemido de pesadilla"] = {
337598,
337635,
337640,
339367,
},
["Devoción de Uther"] = {
337600,
},
["[DNT] Channel Necromancy Omni"] = {
337602,
342326,
},
["Bomba de Ansid"] = {
337604,
},
["Explosivo de Ansid"] = {
337605,
},
["Carga armada"] = {
337606,
},
["Aficionado al ánima"] = {
337607,
},
["Protected From Light [DNT]"] = {
337609,
},
["Carga de demolición"] = {
337610,
},
["Consecuencias inevitables"] = {
337612,
337816,
1234963,
},
["Aullador errático"] = {
337613,
348027,
356914,
},
["Aullido errático"] = {
337614,
348029,
356915,
},
["Cópiame"] = {
337615,
},
["Filacteria de dolor"] = {
337618,
},
["Escudo kyriano pulido"] = {
337619,
},
["Forma inestable"] = {
337620,
337622,
347980,
347981,
378965,
1277301,
},
["Escudo kyriano deteriorado"] = {
337621,
},
["[DNT] Vehicle Cancel and Reapply"] = {
337623,
},
["Escudo kyriano reforjado"] = {
337626,
},
["Poder: dolor"] = {
337627,
337692,
},
["Filacteria de sufrimiento"] = {
337628,
},
["Poder: sufrimiento"] = {
337630,
337693,
},
["Filacteria de muerte"] = {
337632,
},
["Poder: muerte"] = {
337634,
337695,
},
["Filacteria de destrucción"] = {
337636,
},
["Poder: destrucción"] = {
337637,
337696,
},
["Impulso de la vanguardia"] = {
337638,
345046,
383314,
403081,
416869,
},
["Suerte de Finnan"] = {
337639,
},
["Weaken [DNT]"] = {
337642,
},
["Piernas inestables"] = {
337643,
344502,
},
["Polvo de hueso quebradizo"] = {
337645,
337646,
},
["Tristeza abrumadora"] = {
337648,
},
["Descarga necrótica superior"] = {
337649,
342867,
},
["Palabra de sufrimiento"] = {
337650,
},
["Generación de energía"] = {
337652,
},
["Resiliencia de los tirnenn"] = {
337654,
},
["La quinta calavera"] = {
337657,
337658,
352065,
352067,
357839,
357840,
357841,
},
["¡Tormenta ósea!"] = {
337659,
},
["Drust Vacuum (DNT)"] = {
337660,
},
["Imagen traslúcida"] = {
337661,
337662,
373446,
373447,
},
["Destrucción terminal"] = {
337664,
},
["Expuesto al peligro"] = {
337666,
344742,
},
["Summon: Gargoyle [DNT]"] = {
337669,
},
["Ejecución ineludible"] = {
337677,
},
["Movimiento y gracia"] = {
337678,
343988,
390620,
},
["La sentencia del magistrado"] = {
337681,
337682,
},
["Núcleo Vil errático"] = {
337685,
},
["Retroalimentación fragmentada"] = {
337686,
},
["Teletransporte Nivel superior"] = {
337688,
},
["Teletransporte: Nivel inferior"] = {
337689,
},
["Subyugar presa"] = {
337690,
337691,
},
["Contrato de mayordomo"] = {
337694,
},
["Linked Wormhole Cosmetics"] = {
337702,
},
["Temple helado"] = {
337704,
},
["Diálogo de Yero"] = {
337706,
},
["[DNT] Despawn Dredgers"] = {
337708,
337713,
},
["Alma caritativa"] = {
337715,
337716,
373452,
373453,
},
["Colmillo buscacorazones"] = {
337719,
337720,
337721,
348048,
348049,
348050,
},
["Cosmetic - UseStanding Breakable (Revendreth Anima, 3 sec Duration)"] = {
337722,
},
["Cosmetic - Settle Cast"] = {
337725,
},
["Expulsión cargada"] = {
337726,
359313,
},
["Amuleto de laceración de Kerim"] = {
337728,
},
["Laceración de Kerim"] = {
337729,
},
["Orbe ionizado"] = {
337730,
},
["Cosmetic Aura Opened"] = {
337731,
},
["Cosmetic Deposit Anima"] = {
337732,
},
["Abanico de desolación"] = {
337734,
337735,
337758,
337769,
337776,
337975,
341868,
341869,
341870,
341901,
342142,
346723,
346724,
346725,
},
["[DNT] Taming Complete"] = {
337736,
},
["[DNT] Place Runic Keystone"] = {
337737,
},
["Cólera pétrea"] = {
337738,
},
["Combo de Rompepiedras"] = {
337739,
339645,
},
["Inundación vil"] = {
337742,
337743,
337744,
1286461,
1286464,
1290893,
1293749,
1294293,
1294599,
1294605,
1302964,
1302966,
},
["Azufre ardiente"] = {
337745,
337753,
337755,
337756,
337760,
337761,
345154,
},
["Inspiración de la Luz"] = {
337748,
337749,
373450,
},
["Cebo de phantasma fragmentado"] = {
337750,
},
["[DNT] Flayedwing Taxi"] = {
337751,
},
["Domesticar al alaflagelada"] = {
337752,
},
["[DNT] Begin Taming"] = {
337759,
},
["Poder compartido"] = {
337762,
},
["Caparazón reforzado"] = {
337764,
423200,
423228,
426181,
426215,
426251,
429976,
439600,
445409,
452837,
452840,
},
["Protector de cebo reforzado"] = {
337765,
},
["Talismán de presura"] = {
337766,
337794,
338384,
},
["Explosión de cristales luminosos"] = {
337768,
},
["Estado visual del encauzador de ánima"] = {
337771,
337772,
337773,
337774,
},
["Inflorescencia de la Fuente del Sol"] = {
337777,
392907,
398901,
},
["Conviértete en un kyrian"] = {
337779,
360992,
},
["Conviértete en un necroseñor"] = {
337781,
361033,
},
["Conviértete en un venthyr"] = {
337782,
361039,
},
["Conviértete en un noctifeérico"] = {
337784,
361041,
},
["Transformación del dolor"] = {
337786,
337787,
372991,
372994,
},
["[DNT] Energy Level Tracking"] = {
337788,
},
["Afeitada al ras"] = {
337791,
},
["Cabeza llena de cabello"] = {
337792,
},
["Fuente de almas"] = {
337793,
},
["Engominado"] = {
337795,
},
["Puntiagudo"] = {
337796,
},
["Poner gorro"] = {
337797,
},
["Pecho desnudo"] = {
337798,
},
["Efectos de acechador de Moraa"] = {
337799,
},
["Manga de camisa corta"] = {
337800,
},
["Manga de camisa larga"] = {
337801,
},
["Tintura negra"] = {
337802,
},
["Tintura azul"] = {
337803,
},
["Tinte verde"] = {
337804,
},
["Tinte rojo"] = {
337805,
},
["Tintura de pigmento azul"] = {
337806,
},
["Tintura de pigmento verde"] = {
337807,
},
["Tintura de pigmento púrpura"] = {
337808,
},
["Tintura de pigmento rojo"] = {
337810,
},
["Espíritu perseverante"] = {
337811,
},
["Quiebrasombras, primera alborada"] = {
337812,
337815,
},
["Cuadrante norte"] = {
337813,
},
["Cuadrante este"] = {
337814,
},
["Cuadrante sur"] = {
337817,
},
["Cuadrante oeste"] = {
337818,
},
["Conjurar sombra"] = {
337820,
337821,
},
["Frío acelerado"] = {
337822,
},
["Crowd (DNT)"] = {
337823,
344879,
350802,
359966,
},
["[DNT] Taming Step Credit"] = {
337826,
},
["Asustado y en pánico"] = {
337827,
},
["[DNT] Announce Soothe"] = {
337828,
},
["[DNT] Announce Hold"] = {
337829,
},
["[DNT] Announce Praise"] = {
337830,
},
["Sigilo grabado del vengador sagrado"] = {
337831,
},
["Fuera de aquí"] = {
337832,
},
["Podría estar bien"] = {
337833,
},
["[DNT] Successful Remove Aura Visual"] = {
337834,
},
["Establecer mapa de piedra angular: La Destrucción Necrótica"] = {
337836,
},
["Sujétate bien"] = {
337837,
},
["El sagrario del protector ardiente"] = {
337838,
},
["Establecer mapa de piedra angular: Plaga Abrumadora"] = {
337839,
},
["Establecer mapa de piedra angular: Nieblas de Tirna Scithe"] = {
337840,
},
["Establecer mapa de piedra angular: Salones de Expiación"] = {
337841,
},
["Establecer mapa de piedra angular: Torres de Ascensión"] = {
337843,
},
["Establecer mapa de piedra angular: Teatro del Dolor"] = {
337844,
},
["Establecer mapa de piedra angular: El Otro Lado"] = {
337845,
},
["Establecer mapa de piedra angular: Profundidades Sanguíneas"] = {
337846,
},
["Baluarte de furia recta"] = {
337847,
337848,
386652,
386653,
},
["Reinado de reyes eternos"] = {
337850,
},
["Reinado de los antiguos reyes"] = {
337852,
},
["Cuadrante central"] = {
337860,
},
["Establecer cuadrantes"] = {
337861,
},
["Estratagema de flanqueo"] = {
337862,
337864,
337866,
338156,
},
["Soulkeeper Exit (DNT)"] = {
337863,
},
["Piroestruendo desencadenado"] = {
337865,
343025,
},
["[DNT] Despawn Dredger"] = {
337867,
},
["Dispositivo de control"] = {
337868,
337882,
338014,
343350,
},
["Vanish (DNT)"] = {
337869,
337871,
},
["Invocar a Darion"] = {
337870,
},
["Misión de mundo de dragador completada"] = {
337873,
},
["Enfoque entrópico"] = {
337874,
337876,
},
["Aniquilador del Vacío"] = {
337875,
},
["Aplicando \"Arma secreta\""] = {
337877,
},
["Sinergia de combate"] = {
337883,
},
["Plaga fulminante"] = {
337884,
},
["Activando medidas de control"] = {
337885,
},
["[DNT] Bron Spawn Spell"] = {
337886,
},
["[DNT] Send Event: Fight Lost"] = {
337888,
},
["[DNT] Teleport Safety"] = {
337890,
344643,
344648,
},
["Penitencia veloz"] = {
337891,
372997,
},
["Cruenta"] = {
337892,
},
["Cercenadora y cruenta"] = {
337893,
337894,
},
["Estigia animada"] = {
337896,
},
["Cargado de estigia"] = {
337897,
},
["Existencia fugaz"] = {
337899,
337904,
346489,
346492,
},
["Cicatriz del Vacío"] = {
337900,
},
["Cicatrices del Vacío"] = {
337901,
337902,
337903,
},
["Portal de negociantes"] = {
337905,
},
["Estratagema de formación cerrada"] = {
337907,
337910,
337911,
338153,
},
["Zombificación mejorada"] = {
337912,
},
["[DNT] Generic - Flying Kyrian Channel - ReadySpell Anim"] = {
337913,
},
["Alivio enfocado"] = {
337914,
337939,
372354,
372355,
},
["Invocar sujeto de prueba"] = {
337915,
},
["Ping Dreamweaver [DNT]"] = {
337917,
},
["Penumbra inestable"] = {
337918,
337919,
337920,
337922,
},
["Andanzas de matanza"] = {
337921,
338056,
},
["Glándula ácida potente"] = {
337927,
337928,
348025,
348026,
355602,
355603,
},
["ADVERTENCIA: Controles inestables"] = {
337931,
},
["Complete [DNT]"] = {
337932,
},
["Golpe erradicador"] = {
337934,
337936,
},
["Forma imponente"] = {
337938,
337940,
337942,
348043,
348044,
348045,
},
["Vuelo a El Tremaculum"] = {
337944,
},
["Palabras resonantes"] = {
337947,
337948,
372309,
372313,
},
["Credit - Activated Right Pylon [DNT]"] = {
337949,
},
["Credit - Activated Left Pylon [DNT]"] = {
337951,
},
["Hambre de carne"] = {
337952,
},
["Recuperación mental"] = {
337954,
337956,
},
["Credit - Activated Center Pylon [DNT]"] = {
337955,
},
["Vuelo a las Madrigueras Bestiarias"] = {
337962,
},
["Protección astral"] = {
337964,
},
["[DNT] Set World State: Soulbind Selection"] = {
337965,
},
["Ascensión valerosa"] = {
337966,
},
["Haz de hiperluz"] = {
337967,
346639,
},
["Huesos endurecidos"] = {
337972,
337973,
},
["Aguas refrescantes"] = {
337974,
378211,
393905,
},
["Credit - Got Emeni's Remains [DNT]"] = {
337976,
},
["Invocar petronato"] = {
337977,
},
["[DNT] Generic - Kyrian Beam Channel (No Aura Cancels)"] = {
337978,
},
["Transfusión purulenta"] = {
337979,
},
["Abrazar la muerte"] = {
337980,
},
["Crecimiento vital"] = {
337981,
337984,
},
["Credit - Placing Emeni's Remains [DNT]"] = {
337983,
},
["Ritual de carne"] = {
337987,
},
["Siemprescarcha"] = {
337988,
337989,
376938,
376974,
},
["Red de vuelo"] = {
337990,
},
["First Real Scenario Done [DNT]"] = {
337991,
},
["Cólera rebosante"] = {
337995,
},
["Ira explosiva"] = {
337996,
337997,
413584,
},
["Cancel Flower Conversation [DNT]"] = {
337999,
},
["Sigilo de Xennir"] = {
338006,
},
["Aluvión abrasador"] = {
338008,
338010,
338020,
},
["Absorbiendo rayo"] = {
338016,
},
["Corriente chispeante"] = {
338017,
338112,
338114,
},
["Protección solitaria"] = {
338018,
},
["Invocar a Bron"] = {
338021,
338132,
},
["Polvo de polilla irritante"] = {
338023,
338024,
338027,
},
["Capa alada resplandeciente"] = {
338029,
},
["Flecha de humo"] = {
338031,
338032,
},
["Patas atronadoras"] = {
338033,
338036,
378075,
378076,
},
["[DNT] Kalisthene Cleanup"] = {
338034,
},
["Meditación solitaria"] = {
338035,
},
["Cuerpo de ensamblaje: \"Felipe Férreo\""] = {
338037,
},
["Velo de niebla"] = {
338038,
460250,
},
["Cuerpo de ensamblaje: \"Guillotina\""] = {
338039,
},
["Cuerpo de ensamblaje: \"Sabrina\""] = {
338040,
},
["Espíritu solitario"] = {
338041,
},
["Oleada totémica"] = {
338042,
381867,
},
["Cuerpo de ensamblaje: \"Naxx\""] = {
338043,
},
["Destello de semilla de ánima"] = {
338045,
},
["Ataduras de bienestar"] = {
338046,
342173,
},
["Llevando semilla de ánima"] = {
338047,
},
["Resonancia espiritual"] = {
338048,
},
["Incineración abrasadora"] = {
338049,
},
["Orden de la celadora"] = {
338051,
338053,
},
["Maldición incapacitante"] = {
338054,
338055,
},
["Bolsa de bocadillos de Twigin"] = {
338059,
},
["[DNT] Cleanup Debuffs"] = {
338061,
},
["Figurilla de carnepétrea"] = {
338062,
338065,
338066,
347982,
347983,
347984,
},
["[DNT] Frozen Ground Initial Pool"] = {
338064,
},
["Llamar al general Draven"] = {
338067,
338068,
338083,
338084,
338086,
347696,
},
["Smoke Arrow (DNT)"] = {
338071,
},
["Uña del pie destrozada de Gruul"] = {
338072,
338076,
},
["Talismán de persistencia"] = {
338075,
},
["Duda concentrada"] = {
338080,
},
["[DNT] Initial Blistering Pool"] = {
338082,
},
["Call General Draven Convo"] = {
338087,
},
["Viento fugaz"] = {
338089,
338093,
},
["Navaja pesada endurecida"] = {
338090,
},
["Navaja suave pesada"] = {
338091,
},
["Esposas orgullosas"] = {
338094,
},
["Cadenas de manijas templadas"] = {
338095,
},
["Cadenas de manijas suaves"] = {
338096,
},
["Esposas vinculantes"] = {
338097,
},
["[DNT] Remove Darkness"] = {
338098,
347377,
},
["Pastel de manzana de Arden"] = {
338100,
},
["Corteza de pastel de avena"] = {
338101,
},
["Manzanas de Arden cortadas"] = {
338102,
},
["Inmune a la distracción"] = {
338104,
},
["Guiso de auxiliar"] = {
338105,
},
["Caldo de huesos de pastador"] = {
338106,
},
["Vegetales cortados"] = {
338107,
},
["Sirviente de peste"] = {
338109,
},
["Cecina de araña"] = {
338110,
},
["Cerda de araña gruesa"] = {
338113,
},
["Salsa de brasas"] = {
338115,
},
["Carnes en brochette"] = {
338116,
},
["Chuletas braseadas"] = {
338117,
},
["Lanza certera"] = {
338121,
},
["Cristal irrompible"] = {
338123,
},
["Marca siempreardiente"] = {
338125,
},
["Feign Death (REUSE ME)"] = {
338133,
},
["Energía baja"] = {
338134,
},
["Ritual de reubicación de almas"] = {
338135,
338136,
338143,
},
["Hidratar"] = {
338137,
},
["Pasiones calcinadas"] = {
338138,
338140,
338141,
347687,
347688,
386954,
386956,
386959,
386963,
386965,
},
["Potenciación solitaria"] = {
338142,
},
["Summon Dogs [DNT]"] = {
338144,
342268,
342269,
},
["[DNT] Ping Group to Fight Borgulla"] = {
338145,
},
["En área de vehículos"] = {
338149,
},
["¡Advertencia!"] = {
338151,
},
["Lluvia de rubíes"] = {
338159,
338163,
338165,
338166,
},
["Asqueroso"] = {
338183,
},
["Shandris Heal (DNT)"] = {
338189,
338206,
},
["Poción de descanso hibernal"] = {
338190,
},
["Sueño líquido"] = {
338191,
},
["Raíz onírica en polvo"] = {
338192,
},
["Frasco de disciplina mesurada"] = {
338194,
},
["Determinación destilada"] = {
338195,
},
["Flor de brisa en polvo"] = {
338196,
},
["Jarabe de fuerza grotesca"] = {
338198,
},
["Aceite brutal"] = {
338199,
},
["Huesos machacados"] = {
338200,
},
["Elixir de humildad"] = {
338202,
},
["Sumisión refinada"] = {
338203,
},
["Jugo de cardón"] = {
338204,
},
["Poción de salud"] = {
338207,
388620,
},
["Runa de los Elegidos"] = {
338208,
338209,
338211,
},
["Batería energizada"] = {
338210,
},
["Cable eléctrico"] = {
338212,
},
["Martillo de poder"] = {
338213,
},
["Ensamblaje de pistones"] = {
338214,
},
["Tuercas endurecidas"] = {
338216,
},
["Lanzaestacas de hueso"] = {
338217,
},
["Tubería de oxxina con refuerzo óseo"] = {
338218,
},
["Puñado de tuercas de oxxina"] = {
338219,
},
["Pistola de duelista"] = {
338220,
},
["Barril de sinvyr"] = {
338222,
},
["Mecanismo activador de sinvyr"] = {
338223,
},
["Tomando el asiento"] = {
338224,
},
["Cantoral del descanso"] = {
338225,
},
["Pergamino de poesía reconfortante"] = {
338226,
},
["Tinta de ardenbaya"] = {
338227,
},
["Invocación del deber"] = {
338228,
},
["Poema sobre el deber"] = {
338229,
},
["Tinta opalescente"] = {
338230,
},
["Letanía de poder"] = {
338231,
},
["Pergamino de fuerza implacable"] = {
338232,
},
["Tinta necrótica"] = {
338233,
},
["Catálogo de pecados"] = {
338234,
},
["Pergamino de castigo"] = {
338235,
},
["Tinta orgullosa"] = {
338236,
},
["Tensión en alza"] = {
338237,
},
["Brazalete con incrustaciones de gemas"] = {
338238,
},
["Sortija de fedrum grabada"] = {
338239,
},
["Gemas pulidas"] = {
338240,
},
["Collar de kiranita resplandeciente"] = {
338241,
},
["Colgante de kiranita"] = {
338242,
},
["Cable de solenio"] = {
338243,
},
["Anillo de cristal tallado"] = {
338244,
},
["Cristal ahuecado"] = {
338245,
},
["Cristal facetado"] = {
338246,
},
["Gargantilla atroz"] = {
338247,
},
["Baratija brillante"] = {
338248,
},
["Cadena de sinvyr delicada"] = {
338249,
},
["Catalyst Beam Missile Visual"] = {
338250,
},
["9.0 Anima Diversion - Grant Channeled Anima"] = {
338251,
},
["Cuero de venado rúnico teñido"] = {
338253,
},
["Correa de cuero de venado rúnico"] = {
338254,
},
["Carcaj de cuero de acechador"] = {
338255,
},
["DNT - Test Push Currency Spell"] = {
338256,
},
["Arnés de cuero pellejacero"] = {
338257,
},
["Cinturón de cuero pellejacero"] = {
338258,
},
["Correa de cuero pellejacero"] = {
338259,
},
["Puño de hueso con tachuelas"] = {
338260,
},
["Cuero limpio"] = {
338262,
},
["Botas de cuero cortesanas"] = {
338263,
},
["Suela torturada"] = {
338264,
},
["Cuero suavizado"] = {
338265,
},
["Capa de camuflaje"] = {
338267,
},
["Madeja de tela de ardenseda"] = {
338269,
},
["Tela de ardenseda"] = {
338270,
},
["Túnica de gasa tejida"] = {
338271,
},
["Madeja de gasa tejida"] = {
338272,
},
["Tela de gasa"] = {
338273,
},
["Semilla de hidra"] = {
338274,
},
["Capucha fantasmal"] = {
338275,
},
["Madeja de telúgrube"] = {
338276,
},
["Telúgrube"] = {
338277,
},
["Tapiz de telar"] = {
338278,
},
["Madeja de tejido orgulloso"] = {
338279,
},
["Paño de tejido de orgullo"] = {
338280,
},
["Soltar semilla"] = {
338282,
},
["Final Cov 6 Quest: Kalisthene Guardian Aura"] = {
338302,
},
["Ping Curator"] = {
338304,
},
["Fermata feérica"] = {
338305,
},
["Tierra y cielo"] = {
338307,
},
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["Yugo eterno"] = {
338311,
338312,
},
["Alma de oso"] = {
338313,
},
["Percepciones destrozadas"] = {
338315,
391112,
},
["Don de Aliothe"] = {
338317,
},
["Vientos indomables"] = {
338318,
390288,
},
["Apariciones acechantes"] = {
338319,
373200,
},
["Abandona la \"Batalla por Hondonada Hibernal\""] = {
338320,
},
["[DNT] Cleanse"] = {
338328,
},
["Abrazo de la tierra"] = {
338329,
},
["Apetito insaciable"] = {
338330,
},
["Devorador de mentes"] = {
338332,
338333,
373202,
373204,
},
["Enlazar devorador de almas"] = {
338334,
338337,
342210,
},
["Sombras rabiosas"] = {
338338,
373426,
},
["Corrientes arremolinadas"] = {
338339,
338340,
378094,
},
["Ecos disonantes"] = {
338342,
343144,
},
["Alocución sagrada"] = {
338345,
372345,
},
["Enfoque de la naturaleza"] = {
338346,
382019,
},
["Nutrida"] = {
338349,
},
["Baño sangriento"] = {
338353,
442530,
442603,
442604,
452766,
459066,
461919,
461921,
},
["Piedras de pecados del inquisidor"] = {
338354,
},
["Quest Complete [DNT]"] = {
338356,
338826,
343739,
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
["Vórtice horrorífico"] = {
338360,
338361,
},
["Kill Credits: End of Scenario [DNT]"] = {
338364,
},
["Molten Rush Stalker Cosmetic"] = {
338365,
},
["Repulsión de volcán"] = {
338368,
},
["Charla casual"] = {
338369,
338373,
338376,
},
["ReverseCast: Small Talk (Speed) (JDA)"] = {
338370,
},
["Viajero reconocido"] = {
338371,
358112,
},
["Combatiente reconocido"] = {
338372,
},
["ReverseCast: Small Talk (Fight) (JDA)"] = {
338374,
},
["Sobreviviente reconocido"] = {
338375,
},
["ReverseCast: Small Talk (Survival) [DNT]"] = {
338377,
},
["Beneficios"] = {
338379,
},
["Bombardeo mágico"] = {
338382,
339221,
339222,
339225,
},
["Sombrero festivo"] = {
338383,
400761,
400762,
400763,
400764,
400840,
401047,
421317,
421335,
421336,
421342,
421351,
421403,
421404,
421405,
426012,
426013,
426014,
474275,
474277,
474278,
474295,
1269583,
1324621,
1324641,
1324647,
1324716,
1324733,
},
["Fuerza de la sangre"] = {
338385,
},
["Servicio de auxiliares: Depósito de componentes"] = {
338386,
},
["Piedra endurecida"] = {
338391,
},
["Resguardo de pecados"] = {
338394,
338396,
},
["Tocar la flauta"] = {
338397,
339737,
345815,
},
["Drop Stolen Memento [DNT]"] = {
338398,
},
["Summon Memento [DNT]"] = {
338399,
},
["Invocar imagen persistente"] = {
338400,
338402,
338403,
},
["Flagelo parasitador"] = {
338401,
},
["Cerrar heridas"] = {
338404,
},
["Purificar pecados"] = {
338405,
},
["Vientos glaciales"] = {
338407,
338408,
338412,
338416,
338418,
338420,
338421,
345147,
355055,
355056,
355058,
355059,
355061,
},
["Herrería de Shadowlands +1"] = {
338413,
},
["Espejo de vanidad"] = {
338414,
338443,
338497,
338585,
338586,
},
["Tortura inactiva"] = {
338415,
342060,
},
["Ocultar espejo"] = {
338417,
338584,
},
["Alquimia de Shadowlands +1"] = {
338422,
},
["Capturar reflejo"] = {
338423,
338583,
},
["Cocina de Shadowlands +1"] = {
338424,
},
["Encantamiento de Shadowlands +1"] = {
338425,
},
["Ingeniería de Shadowlands +1"] = {
338426,
},
["Pesca de Shadowlands +1"] = {
338427,
},
["Herboristería de Shadowlands +1"] = {
338428,
},
["Inscripción de Shadowlands +1"] = {
338430,
},
["Joyería de Shadowlands +1"] = {
338431,
},
["Peletería de Shadowlands +1"] = {
338432,
},
["Minería de Shadowlands +1"] = {
338433,
},
["Desuello de Shadowlands +1"] = {
338436,
},
["Sastrería de Shadowlands +1"] = {
338437,
},
["[DNT] Create Lesser Phial"] = {
338441,
},
["[DNT] Cooldown Aura"] = {
338442,
358511,
},
["Cancel All Vanity Auras"] = {
338444,
348832,
},
["Cofre de susurros espectrales"] = {
338446,
},
["Refrigerio del alma"] = {
338447,
358523,
},
["Desintegrador de insectos"] = {
338448,
},
["Brazos esqueléticos prolongados"] = {
338449,
},
["Red endeble"] = {
338450,
},
["Invocar misiles de habilidad de Pacto"] = {
338451,
338478,
},
["Matar gigantes"] = {
338467,
338473,
},
["[DNT] Infectious Attacks"] = {
338475,
342954,
},
["Abandonar misión o vehículo"] = {
338476,
},
["Eco de Eonar"] = {
338477,
338489,
347458,
347660,
347662,
347663,
347665,
},
["Poderío de los elegidos"] = {
338479,
338500,
338513,
338533,
338545,
338546,
338549,
338550,
338551,
338571,
338572,
338573,
338574,
338575,
},
["Decoration 2: Quest Complete [DNT]"] = {
338483,
},
["Efecto de destello"] = {
338484,
},
["Gormling Quest Invis"] = {
338485,
},
["Trance de conversión"] = {
338486,
},
["Frenesí desatado"] = {
338492,
338501,
376905,
376907,
},
["Llamarada embotellada de Chispabrillante"] = {
338502,
338505,
},
["Restablecer pacto"] = {
338503,
},
["Fijación mórbida"] = {
338504,
338606,
338610,
343555,
343556,
343558,
},
["Relación simbiótica"] = {
338506,
338507,
474750,
474754,
474760,
1301638,
},
["Cadenas espectrales"] = {
338509,
338514,
},
["Rencoroso"] = {
338510,
},
["Flauta feérica"] = {
338511,
338698,
339726,
339733,
},
["Mirada de la muerte"] = {
338512,
338515,
338524,
},
["Aflicción debilitante"] = {
338516,
338523,
},
["Glacial Spike Cosmetic"] = {
338517,
346559,
},
["Canción de batalla"] = {
338518,
338522,
},
["Poseer flauta feérica"] = {
338519,
338521,
339727,
339729,
},
["Increase Danger [DNT]"] = {
338520,
},
["Red Trail [DNT]"] = {
338526,
},
["Seguidora: Rahel"] = {
338527,
},
["Seguidor: Cefalopétreo"] = {
338528,
},
["Seguidora: Simone"] = {
338529,
},
["Seguidora: Sybille, la perdida"] = {
338530,
},
["Seguidora: Vulca"] = {
338531,
},
["Seguidor: Bogdan"] = {
338532,
},
["Seguidora: Nemea"] = {
338534,
},
["Seguidor: Pelodis"] = {
338535,
},
["Seguidora: Sika"] = {
338536,
},
["Seguidora: Clora"] = {
338537,
},
["Seguidor: Apolon"] = {
338538,
},
["Seguidor: Bron"] = {
338539,
},
["Ataduras del Forjacarne"] = {
338540,
},
["Seguidor: Discípulo Kosmas"] = {
338541,
},
["Ilusión: Cólera del pecado"] = {
338542,
},
["Seguidor: Guardiana Kota"] = {
338543,
},
["Seguidor: Te'zan"] = {
338544,
},
["Seguidor: Maestro Sha'lor"] = {
338547,
},
["Seguidor: Qadarin"] = {
338548,
},
["Seguidora: Vigía Carriflor"] = {
338552,
},
["Convocación de los muertos"] = {
338553,
},
["Ilusión: Filo del pecado"] = {
338554,
},
["Seguidora: Groonoomcrooek"] = {
338555,
},
["Visibility [DNT]"] = {
338557,
},
["Decrease Danger [DNT]"] = {
338558,
},
["Visual de esfumarse"] = {
338559,
},
["Life Eater Spawn Pool"] = {
338562,
},
["Alimento para bestias"] = {
338565,
338568,
338647,
338669,
342218,
342233,
342234,
342235,
342238,
342274,
},
["Plaga persistente"] = {
338566,
},
["Ember Court: Remove Hide Need [DNT]"] = {
338567,
},
["Armadura bendecida de los caídos"] = {
338570,
},
["Trauma colectivo"] = {
338581,
338582,
},
["Estatua tallada"] = {
338592,
338594,
338595,
338613,
338713,
341811,
},
["Disparo destrozador"] = {
338593,
340641,
1266643,
1266649,
},
["Destruir llave del torturador"] = {
338603,
},
["Bonificación de felicidad"] = {
338605,
350433,
},
["VIP 3: Quest Complete [DNT]"] = {
338607,
},
["Juramento del druida anciano"] = {
338608,
338643,
},
["[DNT] Cosmetic - Gormling Burrow"] = {
338611,
338640,
339741,
},
["Saeta sañosa"] = {
338615,
},
["Colmena de podredumbre resonante"] = {
338616,
338620,
338623,
353747,
353748,
353749,
},
["Protección de la nobleza"] = {
338618,
},
["Resolución oscura"] = {
338625,
},
["Alas de ánima"] = {
338626,
},
["Penumbra impenetrable"] = {
338628,
},
["Anulador de combate 07-X"] = {
338630,
},
["Forma de enjambre"] = {
338631,
},
["Observar Torghast"] = {
338632,
},
["¡Anular!"] = {
338633,
},
["Manufactura combinada"] = {
338634,
338635,
},
["Separar carne"] = {
338636,
},
["Increase Calm [DNT]"] = {
338641,
},
["Increase Excitement [DNT]"] = {
338642,
},
["Testing Complete"] = {
338644,
},
["Atrapar jejenes de brasas"] = {
338648,
},
["Increase Cleanliness [DNT]"] = {
338649,
},
["Invocar sabueso sombrío con brida"] = {
338650,
},
["Agarre brutal"] = {
338651,
},
["Aniquilar jejenes de brasas"] = {
338655,
},
["Animar mano"] = {
338656,
340620,
340658,
},
["Círculo de la vida y la muerte"] = {
338657,
391969,
400320,
469012,
},
["Jarabe de concentración profunda"] = {
338658,
},
["Sabueso sombrío robado"] = {
338659,
},
["Increase Messy [DNT]"] = {
338660,
},
["Visión clara de Oneth"] = {
338661,
339797,
},
["Gafas de sol de auxiliar cosméticas"] = {
338663,
1224642,
},
["Proliferación"] = {
338664,
1270586,
},
["Conocimiento distorsionado"] = {
338666,
346468,
},
["Sabueso sombrío inactivo"] = {
338667,
},
["Púlsar arcano primordial"] = {
338668,
338825,
338828,
393960,
393961,
},
["Robar sabueso sombrío"] = {
338670,
348176,
},
["Defensor vil"] = {
338671,
},
["Atuendo formal"] = {
338672,
},
["Atuendo casual"] = {
338673,
},
["Carta especial, del organizador de fiestas \"premium\""] = {
338674,
},
["Materiales de trabajo despojados"] = {
338675,
},
["Absorción de alma"] = {
338676,
},
["Himno nathriano: Pecaminosa"] = {
338677,
338683,
341728,
341730,
},
["Tinta viscosa"] = {
338682,
},
["Himno nathriano: Semprumbrío"] = {
338684,
338685,
341648,
341651,
},
["Himno nathriano: Fondaocaso"] = {
338686,
338687,
341637,
341638,
},
["Himno nathriano: Veloumbra"] = {
338688,
338689,
341714,
341715,
},
["Aspecto de resplandezuña"] = {
338691,
338692,
},
["Chained, Loa (DNT)"] = {
338702,
},
["Transmitir energía"] = {
338704,
},
["Esqueje de sobrecrecimiento"] = {
338705,
347934,
},
["[INTERNAL] Powerup Exclusion Aura"] = {
338708,
},
["Apariencia de petronato"] = {
338711,
},
["Llamas protectoras"] = {
338714,
426313,
},
["¡Kaja'mente!"] = {
338715,
},
["Antorcha ceremonial"] = {
338718,
},
["Módulo de conversión de energía"] = {
338722,
},
["Sosteniendo antorcha"] = {
338723,
},
["Energía acumulada"] = {
338724,
},
["Chained Loa, Shadra (DNT)"] = {
338727,
},
["Núcleo de centurión volátil"] = {
338728,
},
["Ánima cargada"] = {
338729,
338731,
},
["Corazón de latido eterno"] = {
338733,
347966,
355663,
},
["Lanzar núcleo"] = {
338734,
},
["Credit + Play Scene"] = {
338735,
},
["Trago de especias espumante"] = {
338736,
348800,
348801,
348802,
348803,
},
["[DNT] Reality"] = {
338737,
339197,
},
["Promociona la banda local"] = {
338740,
},
["Llamado divino"] = {
338741,
338748,
},
["Corte del segador"] = {
338742,
},
["Sacrificio de vitalidad"] = {
338743,
338746,
},
["Promocionar a la banda"] = {
338745,
466527,
466534,
1218082,
1218083,
},
["Deshabilitar contenedor"] = {
338749,
},
["Habilitar contenedor"] = {
338750,
},
["Llamar a los hambrientos"] = {
338751,
338761,
},
["Venado rúnico majestuoso"] = {
338752,
338753,
},
["Aparición de devorador de almas"] = {
338759,
},
["Rogi"] = {
338763,
},
["Larvorion"] = {
338764,
1221339,
},
["Jeebs"] = {
338765,
},
["Smith"] = {
338766,
},
["Higgs"] = {
338767,
},
["Fandango Fangoso III"] = {
338768,
},
["Belvy"] = {
338769,
},
["Wustur"] = {
338770,
},
["Riff"] = {
338771,
},
["Raff"] = {
338772,
},
["Dragario"] = {
338773,
},
["Furgus"] = {
338774,
},
["Colem"] = {
338775,
},
["Panns"] = {
338776,
},
["Comenzar persecución"] = {
338777,
},
["Lodazón"] = {
338778,
1222245,
},
["Dobb"] = {
338779,
},
["Robles"] = {
338780,
},
["Asturios"] = {
338781,
},
["Capa de alma de asesino"] = {
338784,
},
["[DNT] Forge Stack Counter"] = {
338785,
},
["[DNT] Forge Cone"] = {
338786,
},
["Palabras protectoras"] = {
338787,
338788,
358829,
},
["Escape de forja"] = {
338789,
338790,
},
["Promote the Band [DNT]"] = {
338792,
},
["Restauración destrozada"] = {
338793,
389824,
},
["Fred"] = {
338794,
},
["Egor"] = {
338795,
},
["Seguidor de la Banda del Cáliz Perdido"] = {
338797,
},
["Encargado de equipo de la Banda del Cáliz Perdido"] = {
338798,
},
["Celeridad de fuego vil"] = {
338799,
338804,
389846,
389847,
},
["Me llamo..."] = {
338801,
338805,
338806,
338807,
338808,
338809,
338810,
338811,
338812,
338813,
338814,
338815,
338816,
338817,
338818,
338819,
338820,
338821,
338822,
338823,
338824,
},
["Quest Abandon [DNT]"] = {
338827,
344844,
355470,
355471,
355472,
408142,
1298662,
},
["Infusión glauca"] = {
338829,
392410,
},
["La lección del titán oscuro"] = {
338831,
},
["Visión de crecimiento eterno"] = {
338832,
},
["Consumo voraz"] = {
338835,
},
["Regurgitación inestable"] = {
338840,
338844,
},
["Invocar proyectiles de brazales de pacto"] = {
338841,
338842,
338843,
},
["Atravesar huesos"] = {
338846,
},
["Arrastre espinal"] = {
338848,
339122,
},
["Restos rebeldes"] = {
338849,
339239,
339240,
339241,
339252,
},
["Señor de los caídos"] = {
338850,
},
["Calavera vociferante"] = {
338851,
339121,
},
["Implante"] = {
338852,
338916,
455496,
},
["Vientos marchitos"] = {
338854,
339039,
339040,
},
["Semillas de desgracia"] = {
338855,
},
["Réquiem del sagrario caído"] = {
338856,
339023,
},
["Mugre supurante"] = {
338860,
338861,
},
["Recolectar envidia"] = {
338862,
338869,
338874,
},
["Ataque terráneo"] = {
338864,
},
["Colocando carga"] = {
338866,
},
["Granizo de piedras"] = {
338867,
},
["Mugre endurecida"] = {
338872,
},
["Mugre concentrada"] = {
338901,
338902,
338905,
},
["Portador de ira"] = {
338904,
338913,
},
["Las cadenas del Carcelero"] = {
338906,
},
["Refugio de los condenados"] = {
338907,
339676,
354444,
},
["[DNT] Menacing Stance"] = {
338908,
},
["Himno de sabiduría"] = {
338909,
},
["Himno de humildad"] = {
338910,
},
["Himno de valor"] = {
338912,
},
["Recitando"] = {
338915,
},
["[DNT] Teleport to Quest Start"] = {
338918,
341583,
341930,
344459,
},
["Engendro de atiborrador de Finismundi"] = {
338919,
},
["Filtrado de aire personal"] = {
338920,
},
["Secreción pegajosa"] = {
338921,
442627,
442628,
},
["Broche protegealmas"] = {
338922,
353743,
},
["Descarga terrorífica"] = {
338923,
},
["Martillo de represalias"] = {
338925,
338931,
338932,
},
["Sombras en pena"] = {
338926,
},
["Energías curativas"] = {
338927,
},
["¡Atrapa!"] = {
338934,
339033,
},
["Pétalos navaja"] = {
338935,
1242912,
},
["Cortahojas"] = {
338940,
338941,
},
["[DNT] Scene - Kyrian Abduction"] = {
338942,
},
["Protector oculto"] = {
338945,
},
["Marca de la Acusadora"] = {
338947,
},
["Capa de subterfugio de V'lara"] = {
338948,
338949,
347985,
347986,
},
["Disipar protector"] = {
338954,
},
["Inyección ácida"] = {
338955,
},
["Invocar a Xandria"] = {
338961,
},
["Asalto lacerante"] = {
338962,
338967,
},
["Confesión oscura"] = {
338964,
338999,
339005,
},
["Ánima regenerativa"] = {
338965,
},
["Cuerpo efímero"] = {
339006,
},
["Grito pasmante"] = {
339007,
},
["Cuerpo resonante"] = {
339010,
},
["Gran ruptura"] = {
339012,
341784,
},
["Emanaciones siniestras"] = {
339015,
},
["Explosión majestuosa"] = {
339016,
344933,
},
["Marca socavada"] = {
339018,
},
["Bendición salvaje"] = {
339019,
},
["Mordedura de dragón"] = {
339021,
},
["Efigie efímera"] = {
339024,
347961,
},
["Efigie resonante"] = {
339026,
347960,
},
["Mordisco revitalizante"] = {
339028,
339031,
},
["Alma pesada"] = {
339032,
},
["Alma sin pesares"] = {
339034,
},
["Pesar alma"] = {
339035,
},
["Llamamientos de Pactos"] = {
339036,
339037,
339038,
339041,
},
["Unión de crías del enjambre"] = {
339042,
},
["Crear Llamada de la dominación"] = {
339047,
},
["Libertad demoníaca"] = {
339048,
339051,
},
["[DNT] Flagquest: Death Gate"] = {
339050,
},
["Furia de Ursoc recordada"] = {
339056,
345048,
},
["Tercer ojo del Carcelero"] = {
339058,
},
["Liberación potenciada"] = {
339059,
339061,
},
["Abrazo infundido con lufa"] = {
339060,
},
["Legado del durmiente"] = {
339062,
},
["Voluntad del orden natural"] = {
339063,
},
["[DNT] Pillar Respawn Knockback"] = {
339071,
},
["[DNT] Pillar Destruction FX"] = {
339072,
},
["[DNT] Clearquest: Death Gate"] = {
339074,
},
["Apariencia de comando"] = {
339076,
},
["Teletransportación: Área B"] = {
339079,
},
["Teletransportación: Área C"] = {
339081,
},
["Scenario Trigger Area"] = {
339090,
339135,
339136,
346397,
},
["\"Un boleto de ida al corazón\" Wrap Up, New Chamber"] = {
339092,
},
["[DNT] Set Accomplishment - Revendreth"] = {
339094,
},
["[DNT] Set Accomplishment - Maldraxxus"] = {
339095,
},
["[DNT] Set Accomplishment - Bastion"] = {
339096,
},
["[DNT] Set Accomplishment - Ardenweald"] = {
339097,
},
["Ping Ruiners"] = {
339101,
339117,
},
["Ánima incendiaria"] = {
339102,
339103,
339106,
339107,
},
["Runecarver Unlock - Teleport Player (DNT)"] = {
339104,
},
["RP Scene 01 Convo"] = {
339108,
},
["Escrito noble infundido"] = {
339111,
},
["Tallacorazones"] = {
339112,
},
["Camino dorado"] = {
339114,
339119,
377128,
377129,
},
["Misiles de corazón"] = {
339115,
339116,
},
["Heart Warp-In"] = {
339118,
},
["Desvío sombrío"] = {
339123,
},
["Concentración pura"] = {
339124,
},
["Remove Disguise"] = {
339125,
},
["Inmune a los aumentos de estadísticas"] = {
339127,
},
["Celeridad de vileza"] = {
339130,
},
["Someterse a la oscuridad"] = {
339132,
339133,
},
["Ansia del superpredador"] = {
339139,
339140,
391881,
391882,
},
["Ojo de simetría temible"] = {
339141,
339142,
339143,
},
["Curiosidad de ojo de gato"] = {
339144,
339145,
},
["Equipos de dragadores"] = {
339150,
},
["Embate incansable"] = {
339151,
389977,
},
["Clear All Cleaning Tracking Quests [DNT]"] = {
339152,
},
["Flechas venenosas"] = {
339155,
},
["Sin paracaídas"] = {
339158,
},
["Modo fácil"] = {
339161,
},
["Hora del té"] = {
339166,
339167,
1229293,
},
["Fuente mugrienta"] = {
339168,
},
["Miasma tóxico"] = {
339169,
339173,
},
["Invocar kyrian"] = {
339171,
358877,
},
["Teletransporte de límite de mundo"] = {
339177,
},
["Charco nocivo"] = {
339179,
339180,
1295702,
},
["Embate en cadena (enraizamiento)"] = {
339181,
},
["Réquiem elíseo"] = {
339182,
},
["Extracción esencial"] = {
339183,
},
["Olas estrellantes"] = {
339186,
339187,
382040,
382041,
},
["Sangrado en cadena"] = {
339189,
},
["[DNT] Kill Credit: Chest 2"] = {
339191,
},
["[DNT] Kill Credit: Chest 3"] = {
339192,
},
["[DNT] Kill Credit: Mantle"] = {
339198,
},
["Retirar a Mograine"] = {
339200,
},
["Lanzar babosa"] = {
339201,
339202,
339203,
339208,
339725,
341239,
342742,
342768,
},
["Kill Credit: All Jars [DNT]"] = {
339204,
},
["Kill Credit: 1 Jar [DNT]"] = {
339205,
},
["Baba viviente"] = {
339206,
343785,
343786,
343787,
},
["Enmugrecido"] = {
339207,
},
["Frasco de resistencia vil"] = {
339227,
},
["Baile con el destino"] = {
339228,
389978,
},
["Herida expuesta"] = {
339229,
410147,
},
["Guja dentada"] = {
339230,
390154,
390155,
},
["Infierno progresivo"] = {
339231,
390158,
},
["Abomination - Visual - Prop - Engineer Pack"] = {
339233,
},
["Luz de expiación"] = {
339234,
339235,
},
["Abomination - Visual - Prop - Wing Pack"] = {
339236,
},
["Stalker Visual"] = {
339238,
},
["Seguidora: Ashraka"] = {
339245,
},
["Seguidor: Tragabrazos"] = {
339246,
},
["Seguidor: Talethi"] = {
339247,
},
["Seguidor: Xertora"] = {
339248,
},
["Seguidor: Cascabolsa"] = {
339249,
},
["Seguidor: Velkein"] = {
339250,
},
["Malicioso"] = {
339254,
341189,
341194,
350961,
350962,
},
["Request of the Highlord Conversation"] = {
339255,
},
["Controlador de colisión de pedestales"] = {
339258,
},
["Veredicto perforante"] = {
339259,
},
["Golpe malicioso"] = {
339260,
339263,
339266,
},
["Ventaja de tirador"] = {
339264,
339284,
},
["Reputación de veterano"] = {
339265,
339267,
},
["Gualdrapa de la Luz"] = {
339268,
},
["Barrera resuelta"] = {
339272,
389359,
},
["Misiles de menudillos"] = {
339277,
},
["Llamado de Lysonia"] = {
339278,
},
["Alijo de contrabando"] = {
339280,
},
["Vitalidad acumulada"] = {
339282,
339298,
386613,
386614,
},
["[DNT] Apply Phase"] = {
339285,
},
["Transformación de Mortanis"] = {
339286,
},
["Invocar menudillos"] = {
339287,
},
["Atisbo a la oscuridad"] = {
339290,
339323,
},
["Extirpar el mal"] = {
339292,
460720,
},
["9.0 Oribos intro - Activate Revendreth Gate - Credit"] = {
339294,
},
["Disfraz de poseído"] = {
339295,
},
["[DNT] Combine Scrolls"] = {
339296,
},
["[DNT] Summon Alderyn"] = {
339299,
339300,
},
["Zarzas de escalofrío perpetuo"] = {
339301,
339303,
339309,
},
["Gorm explosivo"] = {
339302,
},
["Devolución de carga de Ataques rápidos"] = {
339308,
},
["[DNT] Summon Myn'ir"] = {
339310,
339312,
},
["Kaal Draven Conversation 1"] = {
339314,
},
["MÁXIMO PODER"] = {
339315,
339317,
339318,
339319,
},
["Bendiciones resonantes"] = {
339316,
387801,
},
["Libertad resonante"] = {
339321,
394454,
},
["[DNT] Kill Credit: Restore Instructor"] = {
339328,
},
["Restaurando"] = {
339329,
353590,
353650,
357775,
360473,
401350,
401354,
},
["Sagacidad de Norgannon"] = {
339340,
339443,
339445,
},
["Cae la noche"] = {
339342,
},
["Murmullos en la oscuridad"] = {
339343,
},
["Sentencia de la Árbitra"] = {
339344,
339560,
339567,
339675,
},
["Proclamación de Sephuz"] = {
339348,
339463,
345675,
},
["Cebo de phantasma estable"] = {
339351,
339360,
},
["[DNT] Summon Oculus"] = {
339356,
339357,
},
["Resting Book [DNT]"] = {
339362,
},
["Huntsman Altimor Achievement - Margore Check"] = {
339363,
},
["Huntsman Altimor Achievement - Margore Complete"] = {
339365,
},
["[DNT] Phase: Acolyte's Corpse"] = {
339366,
},
["Golpe filoso"] = {
339368,
},
["Castigo desgarrador"] = {
339370,
},
["Quitina impenetrable"] = {
339373,
},
["Despertar de la verdad"] = {
339374,
339376,
383350,
383351,
403695,
403696,
},
["Armonía de los tortollanos"] = {
339377,
},
["Sombra del terror"] = {
339379,
},
["¡Resbaladizo!"] = {
339394,
},
["Huntsman Altimor Achievement - Bargast Check"] = {
339395,
},
["Huntsman Altimor Achievement - Bargast Complete"] = {
339396,
},
["Viento rejuvenecedor"] = {
339399,
339400,
385539,
385540,
},
["Huntsman Altimor Achievement - Hecutis Check"] = {
339401,
},
["Salva de corazón pecaminoso"] = {
339402,
339405,
339407,
339409,
339410,
},
["Huntsman Altimor Achievement - Hecutis Complete"] = {
339403,
},
["¡Tras el culpable!"] = {
339404,
},
["Case Closed [DNT]"] = {
339406,
},
["Ímpetu demoníaco"] = {
339411,
339412,
},
["Fuga de la justicia"] = {
339413,
},
["Cancel Case Aura [DNT]"] = {
339414,
},
["Forma de piedra cosmética"] = {
339421,
},
["Ancla de aterrizaje"] = {
339422,
},
["Horno de almas"] = {
339423,
339424,
391165,
391166,
391172,
},
["Vacío hambriento"] = {
339426,
339958,
339969,
339980,
345218,
345219,
445428,
},
["Orbe hambriento"] = {
339427,
339490,
339493,
},
["Desatar cadáver"] = {
339428,
},
["Detonación de caparazón de piedra"] = {
339430,
339437,
340038,
},
["Prueba - Establecer Kyrian"] = {
339431,
},
["Prueba - Establecer ninguno"] = {
339432,
},
["Prueba - Establecer Necroseñor"] = {
339433,
},
["Prueba - Establecer Noctifeéricos"] = {
339434,
},
["[DNT] Vorkai Run to Spawn"] = {
339435,
},
["Palabras mágicas"] = {
339436,
339438,
339477,
339491,
},
["[DNT] Ping Instructor"] = {
339442,
},
["[DNT] Ping Tap List"] = {
339449,
1258868,
},
["Llamada a Sabrina"] = {
339451,
339456,
},
["Tesoro de pluma"] = {
339452,
},
["Explosión juraoscuro"] = {
339453,
339454,
339789,
339790,
},
["Mirada corruptora"] = {
339455,
},
["Misil de llave"] = {
339457,
341338,
344639,
},
["Temple del cazador"] = {
339459,
339461,
},
["Encargar escultura"] = {
339466,
},
["Recolectando tomo"] = {
339467,
},
["Surprise 9: Quest Complete [DNT]"] = {
339468,
},
["Conversación de limpieza"] = {
339470,
},
["Oscuridad asfixiante"] = {
339471,
339474,
339478,
341850,
416236,
416238,
416857,
1279127,
1279130,
1279131,
1279133,
1279136,
1279137,
1279138,
},
["Holding Torch [DNT]"] = {
339473,
},
["Cancelar todo"] = {
339479,
355191,
355255,
355314,
364579,
431167,
448622,
},
["Agonía duradera"] = {
339481,
},
["Despellejamiento de ánima"] = {
339483,
339489,
339514,
339519,
},
["Resguardo de basalto"] = {
339486,
},
["Generar evento"] = {
339487,
345336,
359500,
374063,
},
["Resguardo de granito"] = {
339494,
},
["Push Covenant Choice for alts"] = {
339497,
},
["Push Covenant Choice Quest for Alts"] = {
339499,
},
["Malignidad concentrada"] = {
339500,
399668,
},
["[DNT] Loot Aura"] = {
339502,
339503,
},
["Forja Eterna -> Capilla de Miri"] = {
339504,
},
["Esencia de demonio phantasma"] = {
339507,
},
["Disfraz ilusorio"] = {
339508,
339509,
339515,
345391,
},
["Capilla de Miri -> Forja Eterna"] = {
339512,
},
["Mina de hongos"] = {
339513,
340851,
},
["Velo centelleante"] = {
339516,
},
["Polvo centelleante"] = {
339517,
346438,
},
["Orden virtuosa"] = {
339518,
339664,
339669,
383304,
383305,
383307,
},
["Theater of Pain Ghostly Visual"] = {
339520,
},
["Prueba: Alderyn y Myn'ir"] = {
339523,
},
["Echoes of Carnage Gladiator Dummy (1 targets 2)"] = {
339524,
},
["9.0 Maw - Torghast - Grant StatSoulkeeper"] = {
339526,
},
["Echoes of Carnage Gladiator Dummy (2 targets 1)"] = {
339530,
},
["Vindicación del templario"] = {
339531,
383274,
},
["Erradicación desesperada"] = {
339532,
339534,
339579,
},
["NPE - Horde - General Aura"] = {
339533,
},
["Llamada del dominio"] = {
339536,
},
["[DNT] Carrying Crate"] = {
339539,
404036,
422098,
},
["Transmutar estigia"] = {
339541,
339549,
},
["[DNT] Ping Vehicle"] = {
339542,
1289157,
},
["[DNT] Fade to Black"] = {
339543,
339544,
339761,
339763,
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
["Eco de batalla"] = {
339550,
},
["Invocar eco de gladiador"] = {
339551,
339566,
339792,
339802,
339804,
339807,
339808,
339809,
339853,
},
["Vigor del guepardo"] = {
339558,
},
["Echo of Battle Poof Out"] = {
339561,
},
["Fed Oats (DNT)"] = {
339562,
},
["Rosas sanguíneas marchitas"] = {
339563,
},
["Ramo de rosas sanguíneas marchitas"] = {
339565,
},
["Espíritu avivado"] = {
339570,
341741,
},
["Recoger trepador"] = {
339571,
339572,
},
["Ecos de carnicería"] = {
339573,
339575,
339759,
},
["Ramo de rosas sanguíneas florecientes"] = {
339574,
},
["Descarga marchitante"] = {
339576,
341969,
382347,
382410,
382412,
386976,
},
["Cancel Drust Vacuum [DNT]"] = {
339580,
},
["Transmutar ánima"] = {
339581,
339648,
},
["Push Covenant Redemption Quest"] = {
339582,
339773,
339774,
339775,
},
["Groomed Blanchy (DNT)"] = {
339583,
},
["Bozal de demonio"] = {
339587,
339589,
388111,
394933,
1266329,
1266616,
},
["Correpecados Blanchy"] = {
339588,
},
["Cachorro de alatemible piel de piedra"] = {
339590,
},
["Arañuelo punta escarlata"] = {
339591,
},
["Pluma perdida"] = {
339593,
},
["Blanchy Horseshoes (DNT)"] = {
339594,
},
["Watered Blanchy (DNT)"] = {
339595,
},
["Blanket for Blanchy (DNT)"] = {
339597,
},
["[DNT] Detection Circle"] = {
339598,
},
["Matar presa"] = {
339599,
345424,
345425,
},
["Piedra destructiva"] = {
339600,
339601,
339602,
},
["Revés pétreo"] = {
339604,
},
["Maw Infernous Defeated Convo"] = {
339616,
},
["Fuerza aplastante"] = {
339617,
},
["Otorgador de esperanza"] = {
339619,
},
["Explosion [DNT]"] = {
339624,
339628,
},
["Summon Sentry Blair"] = {
339630,
},
["Summon Sentry"] = {
339631,
339641,
},
["Tragón arbóreo"] = {
339632,
},
["Kel'Thuzad Approach Convo"] = {
339633,
},
["AdE de alma arrancada"] = {
339638,
},
["Summon Sentry Lenuvas"] = {
339640,
},
["Vampire Barrel [DNT]"] = {
339653,
},
["Acechadores carnívoros"] = {
339656,
339673,
386194,
386195,
},
["Reabastecer decoraciones"] = {
339657,
},
["Hacha espectral"] = {
339658,
339660,
},
["[DNT] Ping Acolyte"] = {
339659,
339662,
339666,
339667,
},
["Cleaning Complete: Decorations [DNT]"] = {
339661,
},
["Corte sombrío"] = {
339663,
},
["Infundiendo rubíes"] = {
339665,
339702,
},
["El conde"] = {
339668,
339705,
},
["Estridador de Caída del Pecado"] = {
339670,
353587,
},
["Vampi"] = {
339671,
},
["Pétreo"] = {
339674,
},
["Larva de piojo sangriento"] = {
339677,
},
["Abandon"] = {
339678,
},
["Destino guía"] = {
339681,
339754,
339758,
},
["Summon Stone Fiend [DNT]"] = {
339687,
},
["Debilidad: Charco virulento"] = {
339688,
},
["[DNT] DK Channel"] = {
339689,
},
["Instakill [DNT]"] = {
339691,
339696,
408587,
},
["Peligro: Tierra helada"] = {
339692,
},
["Vuelve a convertirte en un kyrian"] = {
339694,
360991,
},
["Aliento absorbente"] = {
339695,
339703,
},
["Luz centelleante"] = {
339698,
339699,
339700,
},
["Apetito feroz"] = {
339704,
},
["Carga fantasmal"] = {
339706,
339751,
},
["Crédito de muerte: Piedra de pecados perdida"] = {
339710,
},
["[DNT] Create Scroll"] = {
339711,
},
["Luz resplandeciente"] = {
339712,
339744,
390765,
392902,
392903,
},
["Carga de estampida"] = {
339713,
340415,
},
["Invocar jinete de toros resonante"] = {
339714,
339887,
340366,
},
["[DNT] Summon Goliath"] = {
339715,
},
["[DNT] Dispel Disguise"] = {
339716,
},
["Invocar arsenal"] = {
339717,
},
["[DNT] Summon Praetor"] = {
339719,
},
["[DNT] Summon Phalynx"] = {
339720,
},
["Trepador de la ciénaga joven"] = {
339722,
},
["Farol estelar"] = {
339723,
},
["Meteoro pulverizador"] = {
339728,
342544,
},
["Reabastecer entretenimiento"] = {
339730,
},
["Cleaning Complete: Entertainment [DNT]"] = {
339732,
},
["Apples for Blanchy (DNT)"] = {
339734,
},
["Sueño reparador"] = {
339735,
339738,
},
["Despabilado"] = {
339736,
415179,
},
["Aplicando encantamiento"] = {
339739,
},
["Arrow [DNT]"] = {
339740,
456279,
472277,
},
["Huevo de las Fauces"] = {
339743,
339752,
},
["[DNT] Create Book"] = {
339748,
},
["[DNT] Create Quill"] = {
339749,
},
["Unión bestial"] = {
339750,
},
["Vuelve a convertirte en un venthyr"] = {
339755,
361037,
},
["Vuelve a convertirte en un necroseñor"] = {
339756,
361036,
},
["Vuelve a convertirte en un noctifeérico"] = {
339757,
361038,
},
["[DNT] Soulseeker Crystal Charge"] = {
339760,
},
["Get Grooming Brush (DNT)"] = {
339765,
},
["Alma de tirano"] = {
339766,
339784,
},
["Skip Oribos Intro (DNT)"] = {
339771,
},
["[DNT] Kill Credit: Soulseeker Crystal Charged"] = {
339779,
},
["Primus Staff Cosmetic"] = {
339780,
},
["Get Horseshoe (DNT)"] = {
339785,
},
["Cleaning Complete: Refreshments [DNT]"] = {
339786,
},
["Reabastecer refrigerios"] = {
339787,
},
["Inspiración profunda"] = {
339793,
339794,
},
["Percepción de Oneth"] = {
339800,
},
["Furia traicionada"] = {
339801,
339815,
339822,
339834,
},
["Enjambre de ratas"] = {
339803,
},
["Magullar de faucerrata"] = {
339820,
339828,
},
["Retrieve Staff Cosmetic"] = {
339829,
},
["Bastón del Primus equipado"] = {
339831,
},
["Cleaning Complete: Security [DNT]"] = {
339837,
},
["Reabastecer seguridad"] = {
339839,
},
["Abalanzarse de faucerrata"] = {
339844,
354346,
},
["Comando de vileza"] = {
339845,
339848,
},
["Terreno de Rechazados"] = {
339846,
339847,
},
["Toast: Amenities - Decoration 1 (Fires) [DNT]"] = {
339850,
351055,
},
["Toast: Amenities - Decoration 2 (Memories) [DNT]"] = {
339851,
},
["Toast: Amenities - Decoration 2 (Thief) [DNT]"] = {
339852,
},
["Toast: Amenities - Decoration 3 (Mirrors) [DNT]"] = {
339854,
},
["Toast: Amenities - Decoration 3 (Prisoners) [DNT]"] = {
339855,
},
["Toast: Amenities - Entertainment 1 (Quiz) [DNT]"] = {
339856,
},
["Toast: Amenities - Entertainment 1 (Ritual) [DNT]"] = {
339857,
},
["Toast: Amenities - Entertainment 2 (Cleaner) [DNT]"] = {
339858,
},
["Toast: Amenities - Entertainment 2 (Ride Gorm) [DNT]"] = {
339859,
},
["Toast: Amenities - Entertainment 3 (Band) [DNT]"] = {
339860,
},
["Toast: Amenities - Entertainment 3 (Dance) [DNT]"] = {
339861,
},
["Toast: Amenities - Refreshment 1 (Serve Tea) [DNT]"] = {
339863,
351076,
},
["Toast: Amenities - Refreshment 2 (Food Fight) [DNT]"] = {
339864,
},
["Toast: Amenities - Refreshment 2 (Waiter) [DNT]"] = {
339865,
},
["Toast: Amenities - Refreshment 3 (Forage) [DNT]"] = {
339866,
},
["Toast: Amenities - Refreshment 3 (Planters) [DNT]"] = {
339867,
},
["Toast: Surprise 1 [DNT]"] = {
339868,
},
["Toast: Surprise 8 [DNT]"] = {
339875,
},
["Toast: Surprise 9 [DNT]"] = {
339876,
},
["Toast: Surprise 10 [DNT]"] = {
339877,
},
["Toast: Surprise 12 [DNT]"] = {
339879,
},
["Toast: Surprise 13 [DNT]"] = {
339880,
},
["Toast: Surprise 14 [DNT]"] = {
339881,
},
["Toast: Surprise 15 [DNT]"] = {
339882,
},
["Orbe de ánima enorme"] = {
339883,
339884,
},
["Infección de ánima"] = {
339885,
},
["Caos engañoso"] = {
339890,
},
["Aplaste devorador"] = {
339891,
},
["Restos cinéreos"] = {
339892,
387252,
},
["Repetir decreto"] = {
339895,
},
["Motor en combustión"] = {
339896,
339986,
},
["Tormento del inquisidor"] = {
339900,
},
["VFX de teletransporte"] = {
339902,
340888,
},
["Margravina Sin'Dane"] = {
339909,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
},
["Lanza del destino"] = {
339916,
339917,
339919,
339953,
340142,
343479,
},
["Rastro nigromántico"] = {
339918,
339968,
391964,
391979,
391980,
},
["Enfoque de tirador certero"] = {
339920,
},
["Manto de victoria eterna"] = {
339923,
},
["Proyectiles brutales"] = {
339924,
339928,
339929,
},
["Salpicón burbujeante"] = {
339930,
},
["Reverberaciones destructivas"] = {
339939,
},
["Abandonar misión - Audiencia con la Árbitra"] = {
339940,
},
["Soul Well Credit"] = {
339941,
},
["Equilibrio de todas las cosas"] = {
339942,
339943,
339946,
394048,
394049,
394050,
},
["Portal de salida"] = {
339945,
422532,
422533,
},
["Mordedura de falince"] = {
339947,
},
["Perturbación de la paz"] = {
339948,
},
["Vinculasueños desgastado"] = {
339949,
340049,
},
["Bocadillo para lerión"] = {
339950,
},
["Aerial Offensive Target Aura"] = {
339951,
},
["Flagelo metálico"] = {
339954,
},
["Anima Spawn"] = {
339955,
},
["Destrero jurafauces"] = {
339956,
},
["Mano de Hrestimorak"] = {
339957,
},
["Rugido dominante"] = {
339960,
},
["[DNT] Placeholder RTC : Kel'Thuzad Defeated"] = {
339964,
},
["Neblinas pacificadoras"] = {
339966,
339978,
},
["Tercer ojo"] = {
339970,
},
["Hon-gus"] = {
339976,
},
["Carrerilla de ánima"] = {
339977,
340139,
340141,
},
["Ratón de biblioteca"] = {
339979,
340020,
},
["Hojalaria"] = {
339981,
},
["Raigambre"] = {
339982,
},
["Destallonte"] = {
339983,
},
["Dedicación ilimitada"] = {
339987,
339990,
387814,
387815,
},
["Armistice Convo"] = {
339988,
},
["Teletransporte de Atiborrada de sangre"] = {
339989,
},
["Conversación de desenlace"] = {
339993,
},
["Choose Bastion (DNT)"] = {
339995,
},
["Despawn [DNT]"] = {
339996,
345212,
1264635,
},
["Saltadora runaluz"] = {
339997,
},
["Saltadora brumosa"] = {
339998,
},
["Acaparadora de Resplandario"] = {
339999,
},
["Choose Maldraxxus (DNT)"] = {
340001,
},
["Sir Reginald"] = {
340002,
},
["Conversación de redención de Balmedar"] = {
340003,
},
["Choose Ardenweald  (DNT)"] = {
340005,
},
["Choque vengativo"] = {
340006,
340007,
},
["Choose Revendreth (DNT)"] = {
340008,
},
["Baluarte de ánima"] = {
340011,
340015,
},
["Castigar a los culpables"] = {
340012,
},
["Shadowlands Alt Check (DNT)"] = {
340017,
340497,
344434,
},
["Devorar pecados"] = {
340019,
},
["Kel'Thuzad derrotado"] = {
340021,
},
["Certificación de mayordomo dragador"] = {
340022,
},
["Defensor resuelto"] = {
340023,
385422,
},
["Nika"] = {
340024,
},
["Lamento de dolor"] = {
340026,
347751,
},
["Escrutinio aumentado"] = {
340028,
},
["Decreto real"] = {
340030,
340147,
},
["Fijación ciega"] = {
340032,
},
["Precisión poderosa"] = {
340033,
},
["Espaldares de imperium"] = {
340035,
},
["Caparazón de piedra volátil"] = {
340037,
},
["Aerial Offensive Disable Target Aura"] = {
340039,
},
["Marca infernal"] = {
340041,
340045,
340048,
387475,
387476,
387478,
},
["Clave de ofuscación"] = {
340046,
340050,
},
["Stylish Parasol - WIP"] = {
340052,
},
["Sortija frenética"] = {
340053,
},
["Green Parasol - WIP"] = {
340054,
},
["Purple Party Parasol - WIP"] = {
340055,
},
["Perforadora de corazones"] = {
340058,
},
["Atisbo fugaz de Lycara"] = {
340059,
340060,
},
["Charco amenazante"] = {
340063,
},
["Revisión de criterios"] = {
340064,
},
["¡Pío!"] = {
340067,
409378,
},
["Caminamuerte tocado por el pecado"] = {
340068,
},
["Escupir órganos"] = {
340071,
340072,
340073,
},
["Marca del maestro asesino"] = {
340076,
},
["Pluma de dragón reconfortante"] = {
340077,
},
["Pequeña cuchilla tóxica"] = {
340078,
343474,
381800,
},
["Esencia de colmillo de sangre"] = {
340079,
},
["Ladronzuelo presto"] = {
340081,
340426,
381797,
},
["Espada apocalíptica"] = {
340082,
381673,
},
["Insignia de Zoldyck"] = {
340083,
},
["Parche del crepusculante"] = {
340084,
},
["Varas de mimbre verdes"] = {
340085,
340573,
386823,
394131,
},
["Talismán de sagacidad"] = {
340086,
340580,
},
["Trabuco oculto"] = {
340088,
340587,
},
["Fragmento de alma de Akaari"] = {
340090,
341111,
},
["La podredumbre"] = {
340091,
341134,
382015,
394203,
},
["Rastro de astrobélula"] = {
340093,
},
["Marca de maestro asesino"] = {
340094,
},
["Conductos de purificación"] = {
340095,
340098,
},
["Dead End 1 [DNT]"] = {
340099,
},
["Recoger astrobélula"] = {
340101,
},
["Unión de ánima"] = {
340103,
340106,
},
["Prueba: Craven Corinto"] = {
340105,
},
["Prueba: Pesadilla cortezastilla"] = {
340108,
},
["El necronom-i-ñom"] = {
340110,
340118,
340161,
340183,
340184,
341640,
},
["Dead End 2 [DNT]"] = {
340113,
},
["Angustia enfurecedora"] = {
340117,
},
["Dead End 3 [DNT]"] = {
340123,
},
["Dead End 4 [DNT]"] = {
340124,
},
["Dead End 5 [DNT]"] = {
340125,
},
["Return 2 [DNT]"] = {
340126,
},
["Return 3 [DNT]"] = {
340127,
},
["Return 4 [DNT]"] = {
340128,
},
["Return 5 [DNT]"] = {
340129,
},
["[DNT] Credit: Domination Blade"] = {
340131,
},
["Invocar contrincante fantasmal"] = {
340132,
},
["Ornate Mirror [DNT]"] = {
340133,
},
["Giro de hoja de viento"] = {
340144,
},
["Kit de reparación de cinturones"] = {
340145,
344041,
},
["Ataques cargados"] = {
340146,
340148,
},
["[DNT] Waves Done Ping"] = {
340150,
},
["[DNT] Prereq: Broker Caravan"] = {
340151,
},
["Esquirlas de estigia"] = {
340152,
},
["Alas kyrianas regurgitadas"] = {
340153,
340155,
340156,
},
["Lanza celestial"] = {
340154,
340157,
},
["Champiñonzote sabroso"] = {
340158,
},
["Piedra en servicio"] = {
340159,
340217,
340223,
340454,
340457,
340462,
340463,
},
["Aliento radiante"] = {
340160,
340163,
340469,
},
["Estampiñón sabroso"] = {
340162,
},
["Recolectar enseñanzas"] = {
340164,
340181,
340187,
340195,
},
["Erupción de cristal"] = {
340165,
443494,
},
["Flotación fúngica"] = {
340167,
340173,
340178,
340179,
},
["¡Pisoteado!"] = {
340168,
},
["[DNT] Lich Visual"] = {
340175,
},
["Explosión de bomba rúnica"] = {
340176,
},
["Ojos del exánime"] = {
340177,
},
["Vial de oscuridad desenfrenada"] = {
340180,
340182,
},
["El largo verano"] = {
340185,
},
["Orgulloso"] = {
340186,
340384,
340880,
342333,
},
["Charco de radiancia"] = {
340189,
340470,
},
["Examinando herida"] = {
340190,
},
["Radiancia rejuvenecedora"] = {
340191,
340471,
},
["Poder recto"] = {
340192,
340193,
},
["Ingredientes especiales"] = {
340196,
340198,
340199,
},
["Repiqueteo de las Fauces"] = {
340197,
340201,
341617,
},
["Piedra de hogar de necroseñor"] = {
340200,
346060,
},
["Maldición del pacto de Renagal"] = {
340202,
},
["Discernimiento santificado"] = {
340203,
340212,
340214,
},
["[DNT] Broker Caravan"] = {
340205,
},
["Maldición del legado de Teramanik"] = {
340206,
},
["Destello de ánima"] = {
340207,
},
["Escondite paciente"] = {
340215,
340216,
340220,
},
["Claridad resonante"] = {
340218,
354837,
364925,
381622,
},
["Remove Aura-Learn Special Recipes - Inscription Ardenweald"] = {
340221,
},
["Alma descansada"] = {
340222,
},
["Magulladura incansable"] = {
340224,
340226,
340228,
340236,
340240,
},
["Diezmo de alma"] = {
340229,
340238,
},
["Remove Aura-Learn Special Recipes - Alchemy Revendreth"] = {
340230,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Revendreth"] = {
340231,
},
["Remove Aura-Learn Special Recipes - Cooking Revendreth"] = {
340232,
},
["Remove Aura-Learn Special Recipes - Enchanting Ardenweald"] = {
340233,
},
["Remove Aura-Learn Special Recipes - Engineering Ardenweald"] = {
340234,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Revendreth"] = {
340235,
},
["Remove Aura-Learn Special Recipes - Leatherworking Revendreth"] = {
340237,
},
["Remove Aura-Learn Special Recipes - Tailoring Revendreth"] = {
340239,
},
["Olla de charco de fango"] = {
340241,
},
["Grant Covenant Spells (DNT)"] = {
340243,
},
["Remove Aura-Learn Special Recipes - Cooking Ardenweald"] = {
340244,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Ardenweald"] = {
340245,
},
["Remove Aura-Learn Special Recipes - Alchemy Ardenweald"] = {
340246,
},
["Remove Aura-Learn Special Recipes - Tailoring Ardenweald"] = {
340247,
},
["Remove Aura-Learn Special Recipes - Leatherworking Ardenweald"] = {
340248,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Ardenweald"] = {
340249,
},
["Remove Aura-Learn Special Recipes - Cooking Bastion"] = {
340250,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Bastion"] = {
340251,
},
["Remove Aura-Learn Special Recipes - Alchemy Bastion"] = {
340252,
},
["Remove Aura-Learn Special Recipes - Inscription Bastion"] = {
340253,
},
["Remove Aura-Learn Special Recipes - Engineering Bastion"] = {
340254,
},
["Remove Aura-Learn Special Recipes - Enchanting Bastion"] = {
340255,
},
["Remove Aura-Learn Special Recipes - Tailoring Bastion"] = {
340256,
},
["Remove Aura-Learn Special Recipes - Leatherworking Bastion"] = {
340257,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Bastion"] = {
340258,
},
["Remove Aura-Learn Special Recipes - Tailoring Maldraxxus"] = {
340259,
},
["Remove Aura-Learn Special Recipes - Leatherworking Maldraxxus"] = {
340260,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Maldraxxus"] = {
340261,
},
["Remove Aura-Learn Special Recipes - Inscription Maldraxxus"] = {
340262,
},
["Remove Aura-Learn Special Recipes - Engineering Maldraxxus"] = {
340263,
},
["Remove Aura-Learn Special Recipes - Enchanting Maldraxxus"] = {
340264,
},
["Remove Aura-Learn Special Recipes - Cooking Maldraxxus"] = {
340265,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Maldraxxus"] = {
340266,
},
["Remove Aura-Learn Special Recipes - Alchemy Maldraxxus"] = {
340267,
},
["Exterminación fatal"] = {
340268,
},
["Remove Aura-Learn Special Recipes - Enchanting Revendreth"] = {
340269,
},
["Remove Aura-Learn Special Recipes - Engineering Revendreth"] = {
340270,
},
["Eliminar aura-Aprender recetas especiales - Inscripción de Revendreth"] = {
340272,
},
["Recitado rápido"] = {
340276,
},
["Clave de atenuación"] = {
340284,
},
["Selector de hechizo de teniente Guardahuesos"] = {
340287,
},
["Manifestación del orgullo"] = {
340290,
340381,
340382,
340383,
},
["Moco pulsante"] = {
340293,
340294,
340295,
},
["Beam Rune to Boss [DNT]"] = {
340296,
},
["Barrera de runa de anclaje"] = {
340297,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["Lengua látigo"] = {
340300,
},
["Machaque de baba"] = {
340301,
},
["Do Not Give Butler Credit [DNT]"] = {
340302,
},
["Give Butler Credit [DNT]"] = {
340303,
},
["Secreciones venenosas"] = {
340304,
},
["Initialize Butler [DNT]"] = {
340306,
},
["Frenesí de Grancicatriz"] = {
340308,
340309,
},
["Modales de Ardenweald"] = {
340312,
},
["Origen catastrófico"] = {
340316,
},
["Blanco de perezoso"] = {
340317,
},
["Seleccionador de lujuria"] = {
340318,
},
["Seleccionador codicioso"] = {
340319,
},
["Modales de Bastión"] = {
340323,
},
["Corazón hambriento"] = {
340325,
340330,
340332,
340335,
},
["Modales de Maldraxxus"] = {
340326,
},
["Modales de Revendreth"] = {
340327,
},
["Servicio de apagón"] = {
340328,
},
["En descanso"] = {
340329,
},
["Avaricia dorada"] = {
340331,
340422,
340423,
},
["Frenesí resplandeciente"] = {
340333,
},
["Bastion Manners - Visuals [DNT]"] = {
340338,
},
["Llamada a Felipe Férreo"] = {
340340,
},
["Supuración de ampollafuego"] = {
340341,
340342,
340343,
340345,
},
["Entrenamiento para promoción"] = {
340346,
},
["Perspicacia de duelista"] = {
340349,
},
["Acceso a la Fortaleza de la Perdición"] = {
340350,
},
["Acceso a las Madrigueras Bestiarias"] = {
340351,
},
["Yeet Self [DNT]"] = {
340353,
},
["Remove Final Barrier [DNT]"] = {
340354,
},
["Recluta leal"] = {
340360,
340362,
340442,
340443,
},
["Maldición de los ritos de Demoltrov"] = {
340361,
},
["Marchitándose"] = {
340363,
361498,
413712,
},
["[DNT] Necro Dissolve Out"] = {
340368,
},
["[DNT] Necrotic Bolt"] = {
340369,
342620,
},
["Prueba: Thran'tiok"] = {
340371,
},
["Berrinche sangriento"] = {
340374,
340375,
},
["[DNT] Generic - Maldraxxus Nova"] = {
340377,
},
["Elegido de los necroseñores"] = {
340378,
},
["Orden de necroseñor"] = {
340379,
349928,
},
["Corte de Sabriel"] = {
340380,
340389,
},
["Rajahuesos"] = {
340385,
},
["Prueba: Nuuminuuru"] = {
340388,
},
["Fetiche de purificación"] = {
340391,
340418,
},
["Grandes cuernos"] = {
340392,
},
["Invocar monstruo"] = {
340396,
},
["Forma drust"] = {
340397,
},
["¡A montar!"] = {
340399,
442689,
442693,
442699,
442703,
442705,
442706,
464298,
464301,
468391,
},
["[DNT] Play Flute"] = {
340400,
},
["Rayo drust"] = {
340402,
},
["[DNT] Ping Rider"] = {
340406,
},
["Alarde beligerante"] = {
340407,
342466,
342489,
342494,
342495,
342595,
348097,
},
["[DNT] Ping Lunarwind"] = {
340408,
},
["Residuo corrompido"] = {
340409,
340410,
340411,
340412,
},
["Focus Empowered [DNT]"] = {
340420,
},
["[DNT] Ping Group to Cancel Fight Against Borgulla"] = {
340427,
},
["[DNT] Ping Group to Finish Fight Against Borgulla"] = {
340428,
},
["Seleccionador de ánima"] = {
340432,
},
["Favor de Caída del Pecado"] = {
340433,
},
["Frasco de oscuridad desenfrenada"] = {
340435,
340438,
},
["Shadowlands Complete (DNT)"] = {
340436,
},
["Cancelar visual de meteoro de Vapuleo sangriento"] = {
340437,
},
["Rastreador de misiones Talethi"] = {
340440,
340447,
},
["Lanzar barril de peste"] = {
340441,
},
["Rastreador de misiones Xertora"] = {
340444,
},
["Incensario de sombras sofocantes"] = {
340445,
340585,
},
["Marca de envidia"] = {
340446,
},
["Atuendos de baile de Tollar"] = {
340448,
},
["Forma de la oscuridad"] = {
340451,
},
["Rastreador de misiones Velkein"] = {
340455,
},
["Llamada a Mondadientes"] = {
340465,
340466,
},
["Reclamar arma"] = {
340468,
},
["[DNT] Curator's Mirror Corpse Teleport"] = {
340475,
},
["[DNT] Crypt Corpse Catcher"] = {
340476,
345377,
348039,
},
["Ánima altamente concentrada"] = {
340477,
342322,
},
["Fungitormenta explosiva"] = {
340482,
},
["Apaciguando"] = {
340484,
345140,
},
["Báculo apaciguador"] = {
340485,
340486,
340491,
},
["Apaciguado"] = {
340488,
},
["Cambio de blandón"] = {
340490,
},
["Tromba de aguijones"] = {
340493,
340494,
},
["Golpe del logro Blandón fogoso"] = {
340495,
},
["Golpe del logro Explosión de ascuas"] = {
340496,
},
["Golpe del logro Blandón humeante"] = {
340499,
},
["Embate aterrador"] = {
340500,
427001,
427002,
427007,
451115,
451116,
451117,
},
["Golpe del logro Blandón llameante"] = {
340501,
},
["Espíritu apaciguado"] = {
340502,
},
["Cornaguadaña umbrío"] = {
340503,
},
["Zerekriss"] = {
340505,
},
["Mascota de la dama"] = {
340506,
},
["Liberación de Korinna"] = {
340507,
},
["Desaparecer espíritus"] = {
340509,
},
["Test Sparkles"] = {
340510,
},
["Cancel Test Sparkles"] = {
340511,
},
["Mirada empaladora"] = {
340512,
340528,
},
["[DNT] KT Ritual Channel"] = {
340513,
},
["[DNT] Convo: Reagents Placed"] = {
340515,
},
["[DNT] Coffer Opened"] = {
340518,
},
["[DNT] KT Stab"] = {
340521,
},
["[DNT] Event: KT Ritual Fails"] = {
340522,
},
["[DNT] Event: KT Calls Guards"] = {
340523,
},
["[DNT] Necromantic Feedback"] = {
340525,
},
["Fuerte como corteza"] = {
340529,
},
["Bufé"] = {
340530,
340535,
},
["[DNT] Play IGC: Uther 2.5D"] = {
340531,
},
["Retroalimentación nigromántica"] = {
340532,
},
["[DNT] Kick"] = {
340536,
340537,
340538,
},
["Carne misteriosa"] = {
340539,
340547,
340548,
},
["Vigor osuno"] = {
340540,
340541,
377842,
393903,
},
["Determinación innata"] = {
340543,
377811,
},
["Estimular regeneración"] = {
340544,
},
["Persecución implacable"] = {
340545,
340546,
377801,
393897,
},
["Crecimiento imparable"] = {
340549,
382559,
},
["Diligencia para la acción"] = {
340550,
},
["Agresión desenfrenada"] = {
340552,
},
["Instintos agudísimos"] = {
340553,
340555,
340556,
377847,
382912,
396425,
},
["Vara del atormentador"] = {
340554,
340650,
},
["Recoger bellota de ánima"] = {
340557,
},
["Transición de fase de Xy'mox"] = {
340558,
},
["Sangre cuajada"] = {
340559,
1302517,
},
["Tierra removida"] = {
340561,
442412,
},
["Sangrita diabólica"] = {
340562,
340563,
},
["Machaque de Gieger"] = {
340567,
},
["Furia de Borgulla"] = {
340568,
},
["Sombras sofocantes"] = {
340571,
1246589,
1246735,
1271341,
},
["Activate Object - CustomSpell01"] = {
340572,
},
["Activate Object - CustomSpell04"] = {
340574,
345942,
345943,
345944,
345945,
345946,
},
["Activate Object - CustomSpell05"] = {
340575,
},
["Activate Object - CustomSpell06"] = {
340576,
},
["Activate Object - CustomSpell07"] = {
340577,
},
["Polen contaminado"] = {
340578,
340579,
},
["Choque tormentoso"] = {
340581,
},
["Perspicacia superficial"] = {
340582,
},
["Perspicacia moderada"] = {
340583,
},
["Perspicacia profunda"] = {
340584,
},
["Atormentar alma"] = {
340586,
345024,
345025,
346990,
},
["Ojo embrujador"] = {
340590,
},
["Tono purificador"] = {
340592,
},
["Embate desconcertante"] = {
340593,
},
["[DNT] Launch Quests: Jailbreak"] = {
340595,
340598,
},
["Danzando en las sombras"] = {
340597,
},
["Soul Shade Heatlh Check"] = {
340599,
},
["Finalización: Ruptura"] = {
340601,
385951,
},
["Finalización: Polvo negro"] = {
340603,
385948,
},
["Visual de fantasma de alma perforada"] = {
340604,
},
["Recoger alijo de ánima"] = {
340606,
},
["Combatiente salvaje"] = {
340609,
340613,
},
["Expulsar gas"] = {
340611,
340625,
},
["Formación 1 correcta"] = {
340615,
},
["Destello de claridad"] = {
340616,
392220,
1272262,
},
["Devorar alma inferior"] = {
340617,
},
["Vestido"] = {
340618,
},
["Reciclaje floral"] = {
340621,
},
["Rastreador de misiones Cascabolsa"] = {
340624,
},
["Rasguño"] = {
340627,
392466,
428669,
429932,
434526,
437289,
437829,
448818,
450188,
458361,
1219383,
},
["En podredumbre"] = {
340630,
388260,
},
["Formación 2 correcta"] = {
340632,
},
["Poza fétida"] = {
340638,
},
["Golpe de la muerte"] = {
340642,
342924,
},
["Apéndice salvaje de Tollar"] = {
340643,
340644,
340651,
340653,
},
["Piedra partida"] = {
340646,
340647,
},
["[DNT] Teleport: KT's Cell"] = {
340652,
},
["Llevando lata de ánima."] = {
340656,
},
["Anima Charge [DNT]"] = {
340657,
},
["Hammer Throw"] = {
340659,
},
["Clave de inflación"] = {
340660,
340661,
340667,
340669,
},
["Pacto mortal"] = {
340662,
340670,
},
["[DNT] Summon Balmedar"] = {
340664,
340665,
},
["Entregar fichas raras"] = {
340671,
},
["Glóbulo de cúmulo oscuro"] = {
340672,
340673,
},
["Frasco de fortificación oculto de Tollar"] = {
340676,
340677,
},
["Gratitud de auxiliar"] = {
340680,
},
["Exteriorizar ira"] = {
340681,
340689,
340695,
340704,
340713,
},
["[DNT] Summon Sapphrion"] = {
340684,
},
["Velo umbrío"] = {
340685,
340687,
341719,
341720,
1272579,
},
["Cazador incesante"] = {
340686,
340688,
},
["Aire helado"] = {
340690,
},
["Ira exteriorizada"] = {
340693,
},
["Emboscada súbita"] = {
340694,
340698,
384667,
1244483,
},
["Covenant Choice Personal Phase"] = {
340699,
},
["Instinto carnívoro"] = {
340705,
390902,
},
["Alineamiento preciso"] = {
340706,
},
["Examinar chatarra"] = {
340709,
},
["Carbonis"] = {
340710,
},
["Kill Credit - Broker Corpse"] = {
340711,
},
["Levantamiento retorcido"] = {
340712,
342496,
342525,
},
["Dame una mano"] = {
340714,
},
["Formación 3 correcta"] = {
340715,
},
["Carpal"] = {
340717,
},
["Intensidad umbría"] = {
340719,
383195,
},
["Inspiración estelar"] = {
340720,
383194,
},
["Mortiracha de torre"] = {
340721,
},
["Mortiracha silbante"] = {
340722,
},
["Cercenada"] = {
340723,
},
["Erupción fantástica"] = {
340724,
},
["Extremidad atiborrada"] = {
340725,
},
["Furia de la baronesa"] = {
340727,
},
["Agarre fatal"] = {
340728,
1256204,
1256210,
},
["Bomba de danza macabra"] = {
340729,
340730,
},
["Carga arcoíris"] = {
340733,
340734,
340736,
},
["Imágenes engañosas"] = {
340737,
340738,
},
["Toxina oscura"] = {
340739,
342904,
},
["Chromie Time Kick (DNT)"] = {
340741,
},
["Arenas de la desesperación"] = {
340742,
340744,
},
["Jimi"] = {
340743,
},
["Llave extrañamente intangible"] = {
340745,
340747,
347967,
},
["Toxina peligrosa"] = {
340746,
},
["Núcleo oscuro"] = {
340749,
},
["Llevar hojas"] = {
340752,
},
["Patada temporal de Cromi"] = {
340753,
},
["[DNT] Summon Sapphiron"] = {
340754,
},
["Sujetador protésico"] = {
340755,
},
["Chromie Time Port, Stormwind (DNT)"] = {
340765,
},
["Capa de la muerte"] = {
340766,
},
["Pergamino de teletransportación de Cromi"] = {
340767,
341154,
341159,
341251,
341259,
341265,
},
["[DNT] Take Staff"] = {
340771,
340780,
},
["Anteojeras de determinación de Tollar"] = {
340774,
},
["Acercar gema de entrenamiento"] = {
340776,
},
["Surgimiento de hielo"] = {
340778,
},
["[DNT] Hold Staff"] = {
340779,
},
["[DNT] Overpower"] = {
340782,
},
["Portal a Cumbre de Dominación"] = {
340785,
340829,
},
["[DNT] Send Event - Borgulla"] = {
340790,
},
["[DNT] Fight Borgulla - Cover Spell"] = {
340791,
},
["Ping Spawner"] = {
340792,
},
["Salva de fuego vil"] = {
340793,
342532,
},
["Salva de llama aterradora"] = {
340799,
342561,
},
["Estruendo gélido"] = {
340800,
},
["Tallados agrupados"] = {
340801,
340804,
340830,
347972,
347973,
347974,
},
["Falla sísmica"] = {
340803,
340817,
341087,
342437,
},
["[DNT] Credit: Kel'Thuzad"] = {
340813,
},
["Rugido vigoroso"] = {
340816,
1255385,
},
["Acurrucado en la oscuridad"] = {
340823,
},
["Abrasión de alma"] = {
340824,
340842,
},
["Tomo sencillo de manipulación ósea"] = {
340825,
},
["Cómo entrenar a tu dragón"] = {
340826,
},
["[DNT] Send Event - Gutter"] = {
340833,
},
["[DNT] Fight Gutter - Cover Spell"] = {
340834,
},
["Oscuridad desenfrenada"] = {
340836,
},
["Llamada a Guillotina"] = {
340839,
},
["Portal de Cumbre de Dominación"] = {
340840,
},
["Llamada a Naxx"] = {
340841,
},
["Revestimiento abrasivo"] = {
340844,
340846,
},
["Arpeo de estigia"] = {
340845,
340853,
340868,
},
["Cosechador de sombras"] = {
340850,
340855,
340856,
340861,
},
["Invitado poco grato"] = {
340857,
},
["¡Abajo los pantalones!"] = {
340858,
},
["Ready to Open [DNT]"] = {
340863,
},
["Palabra de Rechazados: Escudo"] = {
340867,
340885,
},
["Ataduras malignas"] = {
340869,
340871,
},
["Rebosante de orgullo"] = {
340873,
342332,
},
["Pulso siniestro"] = {
340875,
1258798,
1258802,
},
["Llamada resonante"] = {
340876,
},
["[DNT] Test Sound Anima Ardenweald"] = {
340878,
},
["Bofetada gaseosa"] = {
340879,
},
["Ilusión: Favor del cazador"] = {
340881,
},
["Llamada a Bolsa de gases"] = {
340882,
},
["Invocar a los caídos"] = {
340883,
340884,
340887,
},
["[DNT] Ping Pox"] = {
340886,
340889,
341088,
},
["El placer de volar"] = {
340890,
348644,
348646,
348647,
348654,
348655,
348656,
},
["Open Chamber Door [DNT]"] = {
340916,
},
["Verdugo amorfo"] = {
340928,
340969,
},
["Explosión traviesa"] = {
340975,
357399,
},
["Profesiones - Reutilizar"] = {
341000,
},
["Exoneración"] = {
341067,
341078,
341079,
342504,
342507,
342508,
},
["Force Door (DNT)"] = {
341077,
},
["Faucerrata incendiaria"] = {
341081,
341082,
},
["Gas potenciador"] = {
341083,
},
["Huésped del enjambre"] = {
341095,
},
["Mejora de ensamblaje"] = {
341096,
},
["Estabilizador de flujo de ánima"] = {
341097,
341284,
},
["Liberación de la muerte"] = {
341098,
341100,
},
["Manos afiladas"] = {
341099,
},
["Roca fragmentada"] = {
341102,
341483,
401873,
401883,
},
["Salva de descarga de muerte"] = {
341104,
},
["Eclipse total"] = {
341106,
1240206,
1255743,
1260261,
1260599,
1260778,
1261871,
1270125,
1285562,
1285563,
},
["Carga astral"] = {
341107,
},
["[DNT] Dragged"] = {
341112,
341119,
341121,
},
["[DNT] Summon Corpse"] = {
341113,
341123,
},
["Resistente"] = {
341114,
341115,
},
["Lluvia cósmica"] = {
341116,
341120,
341122,
341126,
},
["Pezuña fugaz"] = {
341117,
},
["Cortahuesos"] = {
341127,
},
["Pérdida empática"] = {
341128,
},
["Atada al servicio"] = {
341129,
},
["Armonización de ánima"] = {
341132,
341135,
341186,
341253,
},
["Tentáculos de las sombras retorcidos"] = {
341137,
341138,
341140,
},
["Ping Mushroom"] = {
341139,
341156,
341157,
},
["Compost Aura"] = {
341141,
},
["Ánima abrumadora"] = {
341142,
341209,
341262,
},
["Explosión tortuosa"] = {
341143,
352248,
},
["Poderío agudo"] = {
341145,
},
["Salva de saetas de pecados"] = {
341146,
},
["Invocar ánima suelta"] = {
341148,
341149,
341216,
341221,
341287,
341288,
},
["Surgimiento gorm"] = {
341152,
},
["Magma de estigia"] = {
341155,
341173,
343146,
},
["Llevar prisma de espejo"] = {
341158,
},
["Desafío de Kalisthene"] = {
341162,
341348,
},
["Recogiendo esporas"] = {
341164,
},
["Agilidad mental"] = {
341167,
},
["Grimorio descartado"] = {
341169,
},
["[DNT] Acolyte Disguise: Base"] = {
341171,
},
["Recoger muestra de espora"] = {
341172,
},
["Aspecto de acólito"] = {
341175,
},
["Frenesí del Vacío"] = {
341176,
341177,
469968,
1245952,
},
["Ability Callout: Infectious Rain"] = {
341180,
},
["Llamada al profesor"] = {
341181,
},
["Champiñón alimentado"] = {
341182,
},
["Confín de la muerte"] = {
341184,
},
["Restos de almas"] = {
341191,
},
["Boss 04 Trash Room Cleared"] = {
341195,
341201,
},
["Inventiva del campo de batalla"] = {
341203,
341204,
},
["Scouting Map - Kyrian Choice Complete"] = {
341210,
},
["Ballesta jurafauces"] = {
341212,
341220,
},
["Invocar gargon fiel"] = {
341218,
},
["Scouting Map - Ardenweald Choice Complete"] = {
341224,
},
["Scouting Map - Maldraxxus Choice Complete"] = {
341225,
},
["Scouting Map - Revendreth Choice Complete"] = {
341227,
},
["Nidore Ocularis"] = {
341228,
},
["Colocar astas"] = {
341229,
},
["Rebosante de experiencia"] = {
341235,
},
["Ver con el olfato"] = {
341236,
},
["Tesoro de capataz"] = {
341237,
348233,
},
["Disfraz de acólito"] = {
341238,
341243,
341244,
341326,
341327,
341328,
341329,
341332,
341333,
341921,
341924,
},
["Forma del Vacío mejorada"] = {
341240,
},
["Kael'thas Dummy Data"] = {
341241,
},
["Coro del Chambelán"] = {
341245,
},
["Ataque punzante"] = {
341246,
},
["Chromie Quest Launch (DNT)"] = {
341247,
344596,
347004,
},
["Descansos aprovechados"] = {
341248,
341381,
},
["Ira truculenta"] = {
341250,
},
["Remove Aura (DNT)"] = {
341252,
348235,
},
["Encantamiento del hilasombras"] = {
341267,
341290,
},
["Clear Chromie Time + Scroll (DNT)"] = {
341270,
},
["Fracturas súbitas"] = {
341272,
},
["Oscuridad desquiciada"] = {
341273,
341282,
341291,
},
["Ilusión: Espíritu eterno"] = {
341276,
},
["Renacido"] = {
341280,
341448,
422622,
422623,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["Cosmetic - Chef's Hat visual for Dredgers"] = {
341283,
},
["Clave de Oublion"] = {
341286,
},
["Reptador de las Fauces"] = {
341289,
},
["Masticador cinéreo"] = {
341292,
},
["Faucerrata frenética"] = {
341293,
},
["Acechador de las Fauces"] = {
341295,
},
["Destello de luminosidad"] = {
341296,
},
["Rondador de Torghast"] = {
341298,
},
["Trampa de maestro de oficios"] = {
341300,
341304,
341351,
341352,
341520,
341521,
341522,
},
["Mordisqueador lavanda"] = {
341301,
},
["Voluntad de Remornia"] = {
341302,
},
["Escombros quebrados"] = {
341305,
341306,
341307,
},
["Choque séptico"] = {
341309,
},
["Cicatrices de azote"] = {
341310,
},
["Recuperador"] = {
341312,
378996,
},
["Mover hacia la Reina del invierno"] = {
341314,
},
["Cancel Move (DNT)"] = {
341315,
},
["Furia solar"] = {
341316,
},
["Espíritu fugaz"] = {
341318,
},
["[DNT]Primus Rock Visual"] = {
341319,
},
["Energizar semilla de ánima"] = {
341320,
},
["Invocar acechador de recolector de ánima"] = {
341321,
},
["Tree Upgrade Stage 1 (DNT)"] = {
341322,
},
["Disparo repelente"] = {
341323,
341346,
},
["Oscuridad descontrolada"] = {
341324,
341375,
343174,
},
["Destrucción controlada"] = {
341325,
383669,
453268,
},
["Contador de ánima"] = {
341343,
},
["Tierra marchitante"] = {
341344,
},
["[DNT] Throw Spear"] = {
341345,
341568,
341573,
341574,
341575,
341577,
},
["Cierre de jaula de ánima"] = {
341347,
},
["Combinación mortal"] = {
341350,
},
["Infusión profana"] = {
341358,
341456,
},
["Buscador de almas"] = {
341359,
341455,
341486,
341487,
},
["Río de tormento"] = {
341360,
341454,
341526,
341528,
},
["Llama helada"] = {
341362,
341452,
341511,
341512,
341513,
341514,
},
["Vórtice oscuro"] = {
341363,
341461,
341523,
341524,
},
["Resguardo del archiexánime"] = {
341365,
},
["Agarre macilento"] = {
341366,
341371,
341372,
341636,
358827,
},
["Dictate Cosmetic Behavior"] = {
341368,
},
["Disipación de oscuridad"] = {
341373,
},
["Play RTC: Hand of Courage Death"] = {
341377,
},
["Lealtad incondicional"] = {
341378,
},
["Represalia eterna"] = {
341379,
341665,
},
["Campo de resguardo"] = {
341382,
341384,
341525,
341527,
348547,
},
["Sed eterna"] = {
341383,
},
["[DNT] Reset Acolyte Disguise"] = {
341386,
},
["Censura abrasadora"] = {
341391,
341419,
341426,
341731,
341732,
341733,
},
["Redirección esférica"] = {
341393,
341395,
341396,
341397,
},
["Update Player Phase/Auras After 5 Sec"] = {
341394,
},
["Juzgar penitencia"] = {
341402,
341411,
},
["Levantando con cuidado"] = {
341403,
},
["Explosión orbital"] = {
341404,
341405,
341406,
},
["Lanzar bomba de peste"] = {
341407,
},
["Seguidor: Secutor Mevix"] = {
341412,
},
["Seguidora: Gunn Tragahuesos"] = {
341413,
},
["Seguidora: Rencissa, la Dínamo"] = {
341414,
},
["Seguidora: Khaliiq"] = {
341415,
},
["Aliado vulgar"] = {
341416,
341422,
},
["Seguidor: Plagoso"] = {
341417,
},
["Seguidor: Rathan"] = {
341418,
},
["Cuchilla de hechicero"] = {
341420,
},
["Almas hermanadas"] = {
341423,
},
["Manto de ritualista"] = {
341424,
},
["Rentando"] = {
341425,
},
["Tinte de amatista"] = {
341428,
},
["Activar Forja de lazos"] = {
341431,
},
["Fuego llameante"] = {
341433,
341578,
341579,
341589,
},
["Efecto de terreno"] = {
341434,
},
["Attack2HL (Target Reacts - Randomized)"] = {
341437,
},
["EOTJ Rare Trigger"] = {
341439,
348091,
},
["Confluencia de elementos"] = {
341446,
},
["Enjambre evolucionado"] = {
341447,
},
["Nacido en la naturaleza"] = {
341451,
},
["9.0 Pre-Launch Maw Affix"] = {
341462,
},
["Listo para lanzar"] = {
341464,
},
["¡Lánzame alto!"] = {
341465,
},
["¡Lánzame abajo!"] = {
341466,
},
["¡Lánzame a la izquierda!"] = {
341467,
},
["¡Lánzame a la derecha!"] = {
341468,
},
["Parasol encantado"] = {
341469,
},
["Volando por los aires"] = {
341470,
},
["Anima Collected [DNT]"] = {
341476,
},
["Adjust World State: Bonus Happiness - ALL GUESTS (JDA)"] = {
341477,
},
["Metralla arrasadora"] = {
341480,
341481,
},
["Impacto fragmentado"] = {
341482,
341484,
},
["Luz de sangre"] = {
341489,
343306,
343384,
344234,
344235,
346301,
},
["El farol sangriento"] = {
341490,
341684,
341690,
343303,
344124,
344126,
345307,
},
["Apariciones sombrías"] = {
341491,
},
["Mortiracha imperecedera"] = {
341493,
},
["Faucerrata en descomposición"] = {
341494,
},
["Conjunto: Autoridad cosida de Maldraxxus"] = {
341496,
},
["Buscador de muerte"] = {
341497,
},
["Construir conjunto: Autoridad cosida de Maldraxxus"] = {
341498,
},
["Conjunto: Prontitud cosida de Maldraxxus"] = {
341499,
},
["Construir conjunto: Prontitud cosida de Maldraxxus"] = {
341500,
},
["Conjunto: Astucia cosida de Maldraxxus"] = {
341501,
},
["Construir conjunto: Astucia cosida de Maldraxxus"] = {
341502,
},
["Conjunto: Lógica cosida de Maldraxxus"] = {
341503,
},
["Construir conjunto: Lógica cosida de Maldraxxus"] = {
341504,
},
["Un par reunido"] = {
341505,
341506,
341507,
341508,
},
["Gelatinoso"] = {
341516,
},
["Forjado con honor"] = {
341517,
341518,
347579,
349965,
349966,
349967,
349968,
349969,
349970,
349971,
354537,
354595,
354596,
354599,
354604,
354606,
354608,
},
["Gormulino espinafauces"] = {
341519,
},
["Oculto en las sombras"] = {
341529,
341530,
382515,
386165,
},
["Decisiones rápidas"] = {
341531,
382503,
},
["Fundirse en la nada"] = {
341532,
341533,
382514,
386237,
},
["Preparación apresurada"] = {
341534,
378803,
},
["Preparado para todo"] = {
341535,
},
["Katar envenenado"] = {
341536,
},
["Puntería de acero"] = {
341537,
},
["Amputar, Destrozar"] = {
341538,
},
["Venenos letales"] = {
341539,
},
["Amenaza triple"] = {
341540,
},
["Evaluación de probabilidades"] = {
341546,
},
["Dagas profundas"] = {
341549,
341550,
382517,
383405,
},
["Bombardeo petronato"] = {
341555,
341558,
341561,
341563,
353233,
},
["Ejecución planificada"] = {
341556,
382508,
},
["Estilete staccato"] = {
341559,
382509,
},
["Venas perforadas"] = {
341567,
341572,
382518,
394254,
426602,
},
["[DNT] Attack Player"] = {
341570,
},
["Núcleo de alma aullante"] = {
341576,
},
["Lamento explosivo"] = {
341580,
},
["Propagador de añublo experimental"] = {
341582,
341588,
},
["Penalización de muerte de Ojo del carcelero"] = {
341584,
},
["Usando propagador de añublo experimental"] = {
341585,
},
["Fluido experimental"] = {
341591,
},
["[DNT] Reset Scenario and Teleport"] = {
341594,
345762,
1222891,
},
["Grito de dolor"] = {
341596,
397892,
},
["Ilusión: Voluntad inquebrantable"] = {
341598,
},
["Coro de almas muertas"] = {
341602,
341645,
341646,
348979,
},
["[DNT] Perfect Strike"] = {
341603,
},
["[DNT] Perfect Sweep"] = {
341604,
},
["[DNT] Perfect Parry"] = {
341605,
355859,
},
["[DNT] Kill Credit: Perfect"] = {
341606,
355846,
},
["Visión antivelos"] = {
341607,
},
["[DNT] Kill Credit: Miss"] = {
341609,
355847,
},
["Adrestes Summoned Beacon (DNT)"] = {
341610,
},
["Regreso a la existencia"] = {
341614,
},
["Boost Experience - BfA / Shadowlands - Gryphon Teleport"] = {
341618,
},
["Revelar conocimientos"] = {
341623,
},
["El parasol de la Condesa"] = {
341624,
},
["Revelar corazón"] = {
341625,
},
["Desaparecer alma"] = {
341626,
341633,
344948,
},
["Aplicar fluido experimental"] = {
341627,
341628,
},
["Caída en parasol"] = {
341630,
341677,
341680,
431962,
431995,
431999,
432002,
},
["Kill Credit: Focus Placed"] = {
341631,
},
["Sobrecarga experimental"] = {
341632,
},
["Moco iridiscente"] = {
341635,
},
["Correpecados de la corte"] = {
341639,
},
["Página 76 de El necronom-i-ñom"] = {
341641,
},
["[DNT] Reset Buffs"] = {
341642,
},
["[DNT] Summon Carcaeus"] = {
341644,
341647,
},
["Carne ambulatoria de Emeni"] = {
341650,
},
["¡Atrápalo!"] = {
341657,
341702,
},
["Una pieza de tantas"] = {
341658,
341700,
},
["[DNT] Sword and Shield Visual"] = {
341660,
},
["Larvas agradables"] = {
341664,
},
["Salpicadura de larva"] = {
341666,
341668,
},
["Credit - Offered Invite to Paragon [DNT]"] = {
341667,
},
["Plummet [DNT]"] = {
341669,
341676,
341679,
431982,
},
["Infundir semilla de catalizador"] = {
341670,
},
["Vapuleo acorazado"] = {
341672,
},
["Filacteria en miniatura"] = {
341673,
341674,
},
["Flagelo de estigia"] = {
341675,
},
["Parasol negro elegante"] = {
341678,
},
["Devoración de ánima"] = {
341681,
341683,
341711,
},
["Parasol morado desgastado"] = {
341682,
},
["Invocar farol"] = {
341686,
341687,
},
["Arrojar farol"] = {
341689,
},
["Cabeza arrojadiza"] = {
341698,
342782,
},
["[DNT] Item Clean Up"] = {
341699,
},
["Amplificador resonante"] = {
341710,
},
["Despawn FX"] = {
341712,
},
["Summon Visual"] = {
341718,
341729,
},
["Estatuillas vociferantes"] = {
341721,
},
["Ira del campeón congelado"] = {
341724,
341725,
377076,
377077,
},
["Apaciguar alma"] = {
341726,
350067,
},
["Restaurar piedra"] = {
341735,
},
["Reset Tracking Quests"] = {
341736,
},
["Fractura auditiva"] = {
341737,
341738,
},
["Orbe de cambio improbable"] = {
341745,
},
["Enraizado en ánima"] = {
341746,
},
["Miseria abrumadora"] = {
341747,
},
["[DNT] Driver Immunities"] = {
341748,
},
["Extracción violenta"] = {
341751,
341752,
341759,
},
["Atrapador de almas colgante"] = {
341753,
341754,
341756,
},
["¡Pegajoso!"] = {
341757,
},
["[DNT] Cancel Ritual"] = {
341758,
},
["Sustento compartido"] = {
341762,
341763,
},
["Orbe volátil"] = {
341764,
341768,
},
["Can oscuro belicosido"] = {
341766,
},
["Púa sepulcral"] = {
341771,
},
["Mensaje ancestral"] = {
341773,
},
["Melenaoscura altoviento"] = {
341776,
},
["Serpenteo incorpóreo"] = {
341780,
341783,
},
["Necroseñores"] = {
341782,
},
["Perforaplagas"] = {
341785,
341786,
},
["Portal de Thros"] = {
341789,
},
["[DNT] Credit: Ritual Completed"] = {
341791,
},
["Apestado"] = {
341792,
341793,
343652,
400163,
},
["Aura de llave"] = {
341794,
},
["Pestezno"] = {
341797,
},
["Marca de inestabilidad"] = {
341798,
341799,
},
["Charco de estigia"] = {
341803,
341809,
341812,
346818,
},
["Contemplación mesurada"] = {
341804,
341824,
343290,
},
["Ídolo retorcido"] = {
341805,
},
["Reloj de arena contorsionado"] = {
341813,
341814,
},
["Égida de almas perdidas"] = {
341817,
341818,
},
["Abrir jaula de almas"] = {
341819,
},
["Geist pútrido"] = {
341825,
},
["Descarga de estigia"] = {
341828,
},
["Llamado de estigia"] = {
341830,
341831,
341832,
341846,
341847,
341848,
},
["Success [DNT]"] = {
341834,
456756,
1231337,
1231652,
1231678,
},
["Bastón del Primus"] = {
341836,
},
["Gloria de Bastión"] = {
341837,
341838,
},
["Ilusión: Alma trascendente"] = {
341842,
},
["Cosechar semillas"] = {
341845,
},
["Ilusión: Alma salvaje"] = {
341849,
},
["Fragmento de friosombra"] = {
341852,
},
["Aliento de friosombra"] = {
341856,
341858,
},
["Aspirar"] = {
341866,
},
["Barrido congelante"] = {
341871,
341872,
},
["Enrage Conversation"] = {
341888,
},
["Lanza de las sombras"] = {
341890,
1279666,
1279667,
},
["Fervor profano"] = {
341902,
341910,
},
["Tinta cinérea"] = {
341908,
},
["Pigmento mucoso"] = {
341909,
},
["Sierrahuesos dentada"] = {
341911,
},
["Máscara de médico de la peste"] = {
341912,
},
["Espomba"] = {
341915,
341916,
341950,
},
["[DNT] Spear Override"] = {
341917,
},
["Armamento de entrenamiento"] = {
341925,
},
["[DNT] Sword and Board Override"] = {
341934,
},
["[DNT] Perfect Attack"] = {
341938,
342006,
},
["[DNT] Perfect Block"] = {
341940,
},
["[DNT] Perfect Bash"] = {
341943,
},
["[DNT] Bash Cover"] = {
341944,
},
["Succionador de esencia"] = {
341951,
341953,
},
["Las manos espectrales de Arcadne"] = {
341954,
341955,
},
["Ruido de multitud"] = {
341956,
},
["Invocando a Emeni"] = {
341961,
},
["Contrición forzosa"] = {
341962,
341970,
341972,
341986,
341989,
342039,
342043,
342044,
},
["Summon Emeni [DNT]"] = {
341963,
},
["Crecimiento completo"] = {
341965,
},
["BUG - Large Aura Icons flag doesn't affect target frames"] = {
341967,
},
["Hurtacorazones"] = {
341968,
},
["Foco de cortesano nocturno"] = {
341971,
},
["Embelesamiento de estallido de ánima"] = {
341973,
341976,
341978,
},
["Small Abom Caster Cosmetics"] = {
341974,
346223,
},
["Empower Area (Induction) [DNT]"] = {
341975,
},
["Esfuerzo de Corona de Hielo"] = {
341980,
},
["Esfuerzo continuo"] = {
341981,
},
["(DNT) Kindred Spirits"] = {
341982,
},
["Swearing Oath [DNT]"] = {
341984,
},
["Atuendo de entrenamiento"] = {
341985,
},
["Martillo de forjalita"] = {
341987,
342042,
343068,
343410,
},
["Hacha necrótica"] = {
341994,
},
["Mochila de cortesano nocturno"] = {
341996,
},
["[DNT] Credit: Anima Siphoned (Medium)"] = {
341998,
},
["[DNT] Credit: Anima Siphoned (Large)"] = {
341999,
},
["Cosmetic - Cat Boots"] = {
342003,
},
["[DNT] Unarmed Override"] = {
342004,
},
["[DNT] Expecting Attack"] = {
342007,
},
["Marca de festín de Arcadne"] = {
342008,
342024,
},
["[DNT] Perfect Kick"] = {
342009,
},
["Torrente de dagas"] = {
342010,
342014,
342020,
342140,
},
["[DNT] Expecting Kick"] = {
342011,
},
["[DNT] Perfect Dodge"] = {
342012,
},
["[DNT] Dodge Cover"] = {
342013,
},
["Petronato leal"] = {
342021,
342165,
342171,
348444,
},
["Máscara ritual de Arcadne"] = {
342023,
342025,
},
["Órgano rancio"] = {
342028,
342031,
},
["Lente espectral"] = {
342032,
342035,
},
["Andanzas de matanza de Emeni"] = {
342033,
342087,
},
["Estocada tormentosa"] = {
342038,
},
["Restaurando recuerdo"] = {
342040,
367716,
},
["Necropolis Overview Cutscene (DNT)"] = {
342041,
},
["Hoja aterradora"] = {
342045,
342046,
342047,
342136,
342138,
},
["Bien entrenado"] = {
342051,
},
["Caparazón jurafauces"] = {
342057,
365594,
},
["Bendición de lazo de alma"] = {
342059,
},
["Creando arte"] = {
342062,
},
["[DNT] Blood Gain"] = {
342063,
},
["Take Pigment (DNT)"] = {
342064,
},
["Esporas rebotadoras"] = {
342070,
342099,
342105,
},
["Ecolocalización"] = {
342074,
342075,
342077,
342731,
373545,
373547,
409769,
412480,
412550,
412554,
},
["Un nombre menos en la lista"] = {
342085,
},
["Parche de nieve"] = {
342086,
1236194,
1236412,
1236427,
},
["Invocar compañero de manada"] = {
342100,
},
["Seguidor: Molako"] = {
342101,
},
["Seguidor: Ispiron"] = {
342102,
},
["Seguidora: Hala"] = {
342104,
},
["Slaycation Done [DNT]"] = {
342108,
},
["Neblina nociva"] = {
342109,
342110,
},
["Remove TBYB Auras"] = {
342111,
},
["Barrier Target - Sound Only"] = {
342117,
344638,
345114,
345975,
346540,
347777,
347852,
369020,
1286064,
},
["Piedra de pecados venthyriana"] = {
342122,
},
["[DNT] Kyrian Ready Omni"] = {
342123,
},
["Salto brutal"] = {
342124,
342125,
342126,
},
["[DNT] Jail Backup"] = {
342128,
342129,
},
["Marcar ingeniero profanado"] = {
342131,
},
["Lluvia de sabiduría"] = {
342141,
342143,
342148,
342150,
},
["Voluble"] = {
342146,
},
["Free Transmog [DNT]"] = {
342151,
},
["Dar el ejemplo"] = {
342156,
342181,
},
["Núcleo colosal"] = {
342158,
},
["Crédito de muerte: Cargar el núcleo"] = {
342161,
},
["Tomar núcleo"] = {
342169,
},
["[DNT] Carry Core"] = {
342170,
356063,
},
["Encarnar el ensamblaje"] = {
342174,
342179,
342183,
},
["Atar devorador de almas"] = {
342176,
},
["Explosión pestilente"] = {
342182,
342184,
342185,
342186,
},
["Insertar núcleo"] = {
342188,
},
["Favor de los petronato"] = {
342189,
},
["[DNT] Ping Colossus"] = {
342192,
},
["El botón"] = {
342193,
},
["Llaves del maestro de canes"] = {
342195,
342220,
},
["[DNT] Balmedar's Portal"] = {
342197,
},
["[DNT] Summon Portal"] = {
342198,
413266,
},
["[DNT] Ping: Balmedar Open Portal"] = {
342201,
},
["Disolución almafundida"] = {
342203,
},
["[DNT] Balmedar Cast Directed"] = {
342206,
},
["[DNT] Fade from White"] = {
342208,
},
["Establecer misión de seguimiento de Falir"] = {
342211,
},
["Establecer Falir"] = {
342212,
},
["[DNT] Teleport: Seat of the Priumus"] = {
342213,
},
["Glenzu Original (DNT)"] = {
342214,
},
["[DNT] Force Demon Creator to Fade"] = {
342215,
351495,
},
["Pegote de gorm extrapegajoso"] = {
342216,
342224,
},
["Bienvenida del príncipe caído"] = {
342217,
},
["Tocando un instrumento"] = {
342222,
342568,
419974,
423134,
},
["¡Relájate!"] = {
342223,
},
["Trigger Falir Quest"] = {
342226,
},
["TEST - Runecarving (DNT)"] = {
342230,
},
["Eco arcano"] = {
342231,
342232,
464515,
1228220,
1293543,
},
["Retando a un duelo"] = {
342236,
},
["Reclutar entrenamiento"] = {
342237,
},
["Golpe helado"] = {
342240,
384357,
466467,
466469,
470194,
},
["Maestro del tiempo"] = {
342249,
},
["Matanza maligna"] = {
342253,
342254,
},
["Llamar a las fuerzas de las Sombras"] = {
342256,
342257,
342258,
342259,
342260,
},
["ReverseCast: Duel (JDA)"] = {
342263,
},
["Venas ardientes"] = {
342266,
},
["[DNT] Kill Credit: Steward"] = {
342267,
},
["Correr sin cansancio"] = {
342270,
342309,
},
["Orgullo del Rey del Sol"] = {
342272,
342273,
},
["Gratitud de los liberados"] = {
342276,
},
["Arrojar néctar"] = {
342279,
},
["Ánima replicante"] = {
342282,
},
["Codicia del Rey del Sol"] = {
342283,
342307,
},
["Control necrótico"] = {
342284,
342301,
},
["Extraer estigia"] = {
342285,
347666,
347667,
347669,
},
["Caída lenta + Caída segura"] = {
342286,
348053,
1285736,
},
["Pecados y sufrimiento menores"] = {
342287,
},
["Pecados y sufrimiento mayores"] = {
342290,
},
["Cancel Phase Shift and Despawn [DNT]"] = {
342291,
},
["Falla de las Fauces"] = {
342292,
},
["Pulso ardiente"] = {
342294,
},
["Nube pequeña"] = {
342296,
},
["Broker Curator Phase 1 Spell Rotator"] = {
342297,
},
["Auxiliar mecánico"] = {
342298,
352323,
},
["Entregar red"] = {
342299,
},
["Cerrando portal"] = {
342311,
418521,
},
["Introspección eterna"] = {
342314,
342315,
342316,
},
["Salto de taquiones"] = {
342317,
348275,
348279,
361034,
363125,
366941,
1240576,
},
["Lujuria del Rey del Sol"] = {
342318,
},
["Lujuria"] = {
342319,
},
["Ánima ligeramente concentrada"] = {
342320,
},
["Legendary Crafting - Teach Recipes - Blacksmithing (DNT)"] = {
342323,
},
["Legendary Crafting - Teach Recipes - Jewelcrafting (DNT)"] = {
342324,
},
["Legendary Crafting - Teach Recipes - Leatherworking (DNT)"] = {
342325,
},
["Legendary Crafting - Teach Recipes - Tailoring (DNT)"] = {
342327,
},
["Cambiar accesorio"] = {
342329,
},
["Absorción insensible"] = {
342331,
},
["Cielocrín ascendido"] = {
342335,
},
["Forraje fúngico"] = {
342337,
},
["Trampa de agujero de gusano"] = {
342338,
342339,
342340,
},
["Mareo de agujero de gusano"] = {
342341,
},
["Venoncio"] = {
342350,
},
["Canción de Chelicera"] = {
342351,
342352,
342353,
},
["Elévate al cielo"] = {
342361,
342369,
},
["Aumento de velocidad de movimiento de espíritu fugaz"] = {
342363,
342364,
},
["Wormhole A Lockout Aura"] = {
342367,
},
["Wormhole B Lockout Aura"] = {
342368,
},
["Concentración feérica"] = {
342371,
},
["Tentáculos feéricos"] = {
342372,
342373,
},
["Tormentos persistentes"] = {
342374,
},
["Reflexión maligna"] = {
342376,
},
["Broker Curator Phase 2 Spell Rotator"] = {
342379,
},
["Broker Curator Phase 3 Spell Rotator"] = {
342380,
},
["Semillas de extinción míticas"] = {
342381,
},
["Infusión de necropoder"] = {
342382,
342384,
},
["Mythic Crystal of Phantasms Ping"] = {
342383,
},
["Mythic Root of Extinction Ping"] = {
342385,
},
["Salpicadura de baba"] = {
342386,
},
["Circulapeste perdido de la baronesa"] = {
342387,
},
["Mythic Edge of Annihilation Ping"] = {
342388,
},
["Riding Vehicle 2"] = {
342389,
},
["Explosión del alma de Maldo"] = {
342390,
},
["Hachazo sacrificial"] = {
342391,
},
["Pisotón desafiante"] = {
342392,
342393,
},
["Polvo de duendecillo"] = {
342397,
342398,
373573,
},
["Farol de bendición feérica"] = {
342399,
},
["Vuelo temerario"] = {
342400,
342401,
342403,
342407,
342408,
342545,
},
["Feeris divino"] = {
342402,
},
["Rugido victorioso"] = {
342404,
},
["Champiñones de ensueño"] = {
342409,
},
["Guantes de mentemante"] = {
342411,
},
["Otolombriz"] = {
342412,
},
["Chillamentes desestabilizador"] = {
342413,
342414,
},
["Estratagema de Talbadar"] = {
342415,
342416,
},
["Mochila de ingeniería"] = {
342418,
},
["¡Encadénalos!"] = {
342419,
342420,
346955,
},
["Instrucciones de operación"] = {
342421,
},
["Abomination - Visual - Prop - Operational Instructions"] = {
342422,
},
["Armadura del danzante de espadas"] = {
342423,
342426,
},
["Ráfaga de viento cargado de ánima"] = {
342427,
342428,
},
["Cancelación de animación"] = {
342429,
360249,
360250,
376629,
},
["Abomination - Visual - Prop - Flower Crown"] = {
342431,
},
["Mota de sol persistente"] = {
342432,
342433,
342434,
},
["Abrazo del sol"] = {
342435,
344412,
},
["Summon Soot (DNT)"] = {
342436,
},
["Resfriado incontrolable"] = {
342438,
342439,
},
["Brebaje expansivo"] = {
342444,
},
["Carbonación corrosiva"] = {
342445,
342446,
},
["Corona de flores"] = {
342447,
},
["Halo de pureza"] = {
342448,
},
["Caldo de huesos sin filtrar"] = {
342453,
},
["Protector de cráneo"] = {
342454,
},
["Lente de ojo rojo"] = {
342455,
},
["Fiebre de baile"] = {
342456,
342457,
342856,
342859,
342861,
345420,
347342,
347347,
347350,
347355,
347364,
347434,
347488,
},
["Réplica feérica"] = {
342458,
342459,
348631,
},
["[DNT] Steward Selfie"] = {
342460,
342461,
},
["Aluvión de jabalinas"] = {
342462,
342464,
},
["Solo un rasguño"] = {
342463,
},
["Pájaro de felicidad"] = {
342468,
},
["Kael'thas RP Teleport to Arena"] = {
342469,
},
["Ánima abundante"] = {
342470,
342471,
},
["Kael'thas RP Teleport Away"] = {
342473,
342475,
},
["Vuelo del fénix"] = {
342474,
},
["[DNT] Carrying Crystal"] = {
342476,
},
["[DNT] Ping Steward Bard"] = {
342477,
342482,
},
["Atenuante de estigia"] = {
342478,
},
["Abomination - Visual - Prop - Red Eye Lens"] = {
342479,
},
["Mochila de seis leguas"] = {
342483,
},
["Atenuación de estigia"] = {
342484,
342485,
349931,
350884,
},
["Maestro de alimentos Stue"] = {
342487,
342490,
},
["9.0 Carry Maldraxxus Platter"] = {
342491,
},
["Colocar faro de observación"] = {
342492,
},
["Bank Access [DNT]"] = {
342501,
},
["[DNT] Remove Items"] = {
342502,
447435,
},
["[DNT] Taming Failure Aura"] = {
342512,
},
["[DNT] Taming Failure Aura Remove Stack"] = {
342517,
},
["Yugo psíquico"] = {
342519,
},
["Refrigerio empíreo"] = {
342520,
342521,
342523,
},
["Disparos de precisión"] = {
342522,
},
["Disparos abarcadores"] = {
342526,
342529,
345635,
},
["Mail Access [DNT]"] = {
342527,
},
["[DNT] Abandon Flayedwing"] = {
342528,
},
["Lich Cosmetic Empowerment Channel"] = {
342533,
},
["Self Channel Cosmetic"] = {
342538,
},
["Potenciador neuronal de mascotas"] = {
342540,
342541,
},
["Glándula secretora de olor de faucerrata"] = {
342546,
342547,
},
["Random Thing Happens (DNT)"] = {
342548,
},
["Empacho de faucerratas"] = {
342549,
342556,
},
["[DNT] Corpse Pile Backup"] = {
342550,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["Dedos agostados"] = {
342552,
},
["Surgimiento de larva"] = {
342553,
},
["Estigia de distorsión"] = {
342571,
347206,
347207,
},
["Summon Kobold Spirit (DNT)"] = {
342573,
344307,
344308,
},
["Trozo de tierra"] = {
342574,
342576,
342577,
342578,
342588,
},
["Echo Bullrider Cosmetic Missile"] = {
342575,
},
["Cobertura de Cornada"] = {
342591,
},
["Conjurar sombrarruna"] = {
342592,
},
["Sombrarruna"] = {
342593,
},
["Gave Revendreth Hat (DNT)"] = {
342594,
},
["Gave Maldraxxus Hat (DNT)"] = {
342596,
},
["Gave Bastion Hat (DNT)"] = {
342597,
},
["Gave Ardenweald Hat (DNT)"] = {
342598,
},
["Recompensa de combatiente pecaminoso"] = {
342602,
},
["Recompensa de contendiente pecaminoso"] = {
342603,
},
["Recompensa de rival pecaminoso"] = {
342604,
},
["Recompensa de duelista pecaminoso"] = {
342605,
},
["Recompensa de Gladiador pecaminoso"] = {
342608,
},
["Inmunidad del Poder de Maldraxxus"] = {
342610,
},
["Cancel Aura 342610"] = {
342611,
},
["Cuidar"] = {
342614,
},
["Alma salvada"] = {
342616,
},
["Golpe abominable"] = {
342618,
1238114,
},
["[DNT] LocReadySpellCast"] = {
342619,
},
["Knock Kaal Away pt. 0 v2"] = {
342624,
342627,
},
["Brote drust"] = {
342625,
342628,
342646,
342649,
},
["Gormulino temible"] = {
342631,
342633,
},
["Costuras malévolas"] = {
342632,
342662,
},
["Catalizador mutante"] = {
342634,
},
["Ganador de duelo"] = {
342635,
},
["Flag Stormwind Extraction Complete (DNT)"] = {
342636,
},
["Aventón de hierro"] = {
342638,
347220,
},
["Exceso de ánima"] = {
342647,
},
["Exceso de ánima volátil"] = {
342648,
},
["Crafting Access [DNT]"] = {
342650,
},
["Infusión de ánima volátil"] = {
342655,
},
["Consumir ánima volátil"] = {
342659,
},
["Potenciar extractor"] = {
342661,
342663,
},
["Fémur musofóbico"] = {
342664,
},
["Polilla de Ardenweald ambarina"] = {
342666,
},
["Revoloteadora vibrante"] = {
342667,
},
["Cazador aladesértica"] = {
342668,
365050,
},
["Cérvido majestuoso pálido"] = {
342671,
365040,
},
["PH Progenitor Spider"] = {
342677,
},
["Aleteadora avespoide"] = {
342678,
365046,
},
["Plantando bomba"] = {
342679,
},
["Aurélida astrohonda"] = {
342680,
},
["Erupción de hojas de navaja"] = {
342681,
},
["Invocación de Atiborrador"] = {
342682,
342683,
342684,
342687,
},
["PH Progenitor Wombat"] = {
342686,
},
["Gorger Maintain Aura"] = {
342688,
342711,
342713,
342714,
},
["[DNT] Maw Gauntlet Clean Up"] = {
342692,
},
["Faucerrata bebé"] = {
342693,
},
["Hinchazón de ánima"] = {
342694,
},
["Faucerrata mamá"] = {
342695,
},
["[DNT] Drop Shard"] = {
342696,
},
["Atiborrado de ánima volátil"] = {
342697,
},
["Infección de ánima volátil"] = {
342698,
},
["Agregar afijo de piedra angular: Orgulloso"] = {
342699,
},
["Alimentarse con ánima volátil"] = {
342700,
},
["Tempestad de descomposición"] = {
342701,
342703,
342704,
342705,
342706,
},
["Carne volátil"] = {
342710,
342717,
},
["Liberación de cólera pétrea"] = {
342712,
342722,
},
["Reproducir EeTR: Mejora de pieza central"] = {
342716,
342724,
},
["Upgrade Heart of the Forest 01 to 02 Credit [DNT]"] = {
342718,
},
["Upgrade Heart of the Forest 01 to 02 [DNT]"] = {
342719,
},
["Upgrade Heart of the Forest 02 to 03 Credit [DNT]"] = {
342720,
},
["Upgrade Heart of the Forest 02 to 03 [DNT]"] = {
342721,
},
["Coerción estigia"] = {
342725,
},
["Invocar trotador de penas"] = {
342726,
},
["Montar trotador de penas"] = {
342727,
342756,
},
["Atuendo adecuado"] = {
342730,
},
["Festín voraz"] = {
342732,
342733,
342735,
343271,
343272,
343273,
1290505,
1290516,
1290654,
1290662,
1290722,
1310211,
},
["Fingir muerte permanente (sin animación de muerte)"] = {
342734,
},
["La Suturería"] = {
342737,
},
["Cosmetic Slime Missile Volley"] = {
342738,
342739,
},
["Azote voraz"] = {
342740,
343274,
},
["Zolramus"] = {
342743,
},
["Congelación criogénica"] = {
342747,
342755,
},
["Nervios congelados"] = {
342748,
},
["Cosmetic Slime Missile Volley Large"] = {
342749,
342750,
},
["Pesar sollozante"] = {
342752,
},
["Niebla incesante"] = {
342757,
342758,
},
["Pergamino de burbujas"] = {
342760,
},
["Bubble Easter Egg (DNT)"] = {
342763,
},
["Phantasma Demon Cosmetic (DNT)"] = {
342766,
},
["Inspeccionar persuasor jurafauces"] = {
342769,
},
["Semillas de erradicación"] = {
342770,
342776,
342777,
},
["Embozo de Xennir"] = {
342773,
},
["Poder de los Rechazados"] = {
342778,
342784,
342790,
},
["Sueños cristalizados"] = {
342779,
342783,
},
["Tributo del margrave Krexus"] = {
342785,
342786,
},
["Arrojar cadáver"] = {
342787,
},
["Semilla silvestre de contrabando"] = {
342789,
},
["Mini Tierras de las Sombras: Gran maestro Vole"] = {
342791,
},
["Base de visualización de mini Tierras de las Sombras: Gran maestro Vole"] = {
342792,
},
["Chal susurrante"] = {
342793,
342796,
},
["[DNT] Returned"] = {
342798,
343569,
343577,
},
["Llave desgastada"] = {
342799,
342801,
},
["El mejor amigo de un ensamblaje"] = {
342803,
342811,
342825,
},
["Matriz de posibilidades"] = {
342815,
},
["Tempestad de gujas"] = {
342817,
342857,
1244557,
},
["Máscara de marchitamiento"] = {
342818,
342819,
},
["Costuras"] = {
342821,
},
["Credit - Grandmaster Vole Convinced [DNT]"] = {
342827,
},
["Modo difícil completado"] = {
342828,
342975,
},
["End Scene Event (DNT)"] = {
342831,
},
["Overseer Story Gossip (DNT)"] = {
342832,
},
["Grand Theft Shadehound Credit"] = {
342836,
},
["[DNT] Shadowlands - Sound Squisher"] = {
342837,
},
["Mochila del coleccionista Kash"] = {
342841,
},
["Mochila de caída segura"] = {
342842,
},
["Gato pegajoso"] = {
342845,
},
["Mariposas"] = {
342846,
},
["Ritmo de Revendreth"] = {
342847,
},
["Mochila de peste"] = {
342850,
},
["Desatar poder"] = {
342854,
},
["Chirrido resonante"] = {
342862,
},
["Chillido resonante"] = {
342863,
342864,
342865,
342866,
473663,
473668,
473672,
},
["Escudo de estasis"] = {
342874,
},
["Clon del jugador"] = {
342876,
},
["Histornado"] = {
342878,
342880,
},
["Pretora rescatada invocada - Abandonar vehículo"] = {
342879,
},
["Poción de movimiento libre"] = {
342887,
},
["Movimiento libre"] = {
342890,
},
["Cargar explosión"] = {
342892,
},
["Mirada ominosa"] = {
342893,
},
["Contendiente ascendido"] = {
342894,
},
["Monóculo de intelectuales"] = {
342895,
},
["Lengüetazo venenoso"] = {
342896,
388747,
},
["Arma adicional"] = {
342899,
},
["Infusión de poder ilimitado"] = {
342901,
},
["Viajero"] = {
342902,
},
["Arcada mucosa"] = {
342906,
342907,
},
["9.0 - Shadowlands  - Flight to Bastion"] = {
342908,
},
["Bengala de emergencia"] = {
342909,
342910,
},
["Explosión colosal"] = {
342911,
},
["Invocar un guardagarra"] = {
342912,
},
["[DNT] Ping Khaliiq to do RP"] = {
342913,
},
["Marcar a Shandris"] = {
342917,
342918,
},
["Tajo helado"] = {
342922,
},
["Hoja purulenta"] = {
342925,
},
["[DNT] Summon Nelves"] = {
342927,
342944,
},
["Creación legendaria - Terminación - Cancelar auras"] = {
342930,
},
["Estado de caza: Presa"] = {
342940,
},
["Estado de caza: Depredador"] = {
342942,
},
["DK Mount react Cooldown [DNT]"] = {
342943,
},
["[DNT] Summon Elves"] = {
342946,
342951,
},
["Presencia proyectada"] = {
342950,
},
["Vehicle Teleport [DNT]"] = {
342956,
},
["Control de estado de recompensa de cacería"] = {
342959,
342960,
},
["Arremetida animal"] = {
342963,
342965,
},
["Elevarse"] = {
342977,
344995,
367961,
369536,
373646,
381322,
381437,
381553,
393513,
423066,
430747,
430833,
441313,
1259709,
},
["Barrera de oseína"] = {
342980,
},
["Filamentos de pureza"] = {
342981,
342983,
342993,
342996,
},
["Respuesta incorrecta"] = {
342982,
345057,
1287951,
},
["Efigie petroviento"] = {
342985,
},
["Reprimenda del vigilante"] = {
342987,
},
["Invocar escoba"] = {
342988,
1261661,
},
["Whisper [DNT]"] = {
342994,
},
["Flagelo ciego"] = {
343005,
},
["Visitantes inoportunos"] = {
343007,
343008,
},
["Norgannon's Sagacity - Move While Casting Aura (DNT)"] = {
343012,
},
["Recompensas de cacería"] = {
343015,
347101,
347178,
347179,
347180,
348752,
348753,
348754,
348755,
},
["Acometida vil mejorada"] = {
343017,
},
["Descenso mortal"] = {
343020,
343021,
},
["Segundo EeTR de batalla aérea"] = {
343030,
},
["Teletransporte supremo"] = {
343033,
344666,
344668,
344669,
344670,
345883,
345886,
345887,
},
["Send Event - Arena Greeting"] = {
343034,
343066,
},
["Arcana desatada"] = {
343041,
},
["Marcar misión - Gran grisgrís encontrado"] = {
343042,
},
["Bendición de la naturaleza"] = {
343043,
343047,
343048,
},
["[DNT] Bugfix Spell"] = {
343045,
343760,
343761,
343762,
343901,
343962,
343985,
344204,
344381,
1235309,
1235311,
},
["Caparazón mágico"] = {
343046,
},
["Aura de limpieza"] = {
343049,
370670,
},
["Establecer misión de seguimiento de Ohm"] = {
343051,
},
["Establecer Ohm"] = {
343052,
},
["Cadaverizador"] = {
343053,
},
["Haz de cadaverio"] = {
343054,
},
["Golpe incisivo"] = {
343055,
},
["Cañón de purificación"] = {
343056,
354667,
},
["Rompesperanzas maestro"] = {
343061,
},
["Caparazón de hierro"] = {
343062,
},
["Arremetida divina"] = {
343064,
343065,
343071,
343079,
},
["Saeta de vida"] = {
343069,
},
["Show UI Widget [DNT]"] = {
343073,
348828,
348829,
348980,
350717,
},
["Cadáver enterrado"] = {
343074,
343075,
},
["Púa endurecida"] = {
343078,
343080,
343081,
},
["Corte del Dechado"] = {
343083,
},
["Shuriken percutiva"] = {
343085,
343086,
},
["Lágrimas de pena"] = {
343091,
343092,
343093,
343094,
},
["Aliento estigio"] = {
343098,
},
["Marca del artesano I"] = {
343099,
343184,
343195,
343204,
343679,
343684,
343691,
343697,
},
["Marca del artesano II"] = {
343100,
343185,
343193,
343202,
343678,
343683,
343689,
343696,
},
["Frío hiriente"] = {
343101,
},
["Marca del artesano III"] = {
343102,
343186,
343192,
343201,
343677,
343695,
},
["Marca del artesano de la Isla encadenada"] = {
343103,
343188,
343189,
343200,
343676,
343694,
},
["Un eco en las tinieblas"] = {
343106,
},
["Anillo de carillón"] = {
343107,
},
["Gran victoria"] = {
343108,
},
["Victoria menor"] = {
343109,
},
["Explosión de antorcha"] = {
343112,
},
["Redención para el redentor"] = {
343114,
343116,
345633,
},
["Sello del cruzado"] = {
343115,
385723,
385728,
416770,
416771,
},
["Sentencia de rectitud"] = {
343117,
},
["Réquiem penoso"] = {
343119,
},
["Atticus"] = {
343123,
},
["Alijo gigante de tesoro épico"] = {
343124,
},
["Baluarte de alma pecaminosa"] = {
343126,
343135,
},
["Tormento del alma"] = {
343129,
343130,
},
["Regresar a la superficie"] = {
343133,
},
["Filos del terror"] = {
343142,
343143,
343145,
},
["Poción de calor absoluto"] = {
343148,
},
["Pisotón desdeñoso"] = {
343149,
},
["[DNT] Generic Kyrian Vision Shader"] = {
343156,
},
["The Highlord's Vision Conversation"] = {
343157,
},
["Runa hielaalmas"] = {
343158,
343166,
343172,
},
["Insecto vertebrado"] = {
343161,
},
["Piedra en erupción"] = {
343162,
343164,
343319,
},
["Obtener insecto vertebrado"] = {
343163,
},
["Send Event - Food Vendor Greeting"] = {
343167,
},
["Teletransporte a la base"] = {
343168,
},
["A Mournblade Born Conversation"] = {
343176,
},
["The Jailer's Grasp Conversation"] = {
343178,
},
["The Jailer's Grasp 02 Conversation"] = {
343179,
},
["Nova de escarcha mejorada"] = {
343183,
},
["Fuerza del fuego"] = {
343191,
},
["Fatalidad resonante"] = {
343203,
},
["Golpe de caos mejorado"] = {
343206,
},
["Raja cizañera"] = {
343207,
},
["Contrincante desgraciado"] = {
343210,
},
["Proyección de entrenamiento"] = {
343213,
343218,
},
["Fragmentos óseos fracturados"] = {
343220,
},
["Huesos huecos"] = {
343221,
},
["Llamado del Rey del Sol"] = {
343222,
},
["Afluencia de estigia"] = {
343224,
343613,
},
["Tótem Elemental de Fuego"] = {
343226,
},
["Viaje tranquilo"] = {
343227,
343234,
346704,
},
["Taxi azul"] = {
343229,
343254,
345938,
},
["Faltriquera de hueso con resorte"] = {
343231,
},
["Triturar mejorado"] = {
343232,
},
["Resto de estigia"] = {
343236,
343623,
},
["Úlceras venenosas hirvientes"] = {
343237,
},
["Inflamación explosiva"] = {
343239,
},
["Rabia: Devastar"] = {
343240,
},
["Medicina de la naturaleza"] = {
343242,
384784,
},
["Proyección servicial"] = {
343243,
},
["Rondas disruptivas"] = {
343244,
459976,
},
["Inyectores de veneno de repuesto"] = {
343245,
},
["Escape de la realidad"] = {
343249,
343250,
343539,
343543,
394110,
394112,
},
["Prisa venenosa"] = {
343251,
},
["Honda asesina"] = {
343255,
343256,
},
["Último capítulo"] = {
343258,
},
["Abomination - Visual - Prop - Faction Flag"] = {
343260,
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
["Despojos de pecado"] = {
343270,
},
["Abomination - Visual - Prop - Six-League pack"] = {
343275,
},
["Abomination - Visual - Prop - Plague Pack"] = {
343277,
},
["Abomination - Visual - Prop - Hitchhiker"] = {
343278,
},
["Abomination - Visual - Prop - Sticky Cat"] = {
343279,
},
["Abomination - Visual - Prop - Butterflies"] = {
343280,
},
["Abomination - Visual - Prop - Armor Plating"] = {
343281,
},
["Abomination - Visual - Prop - Intellectuals Monocle"] = {
343282,
},
["Abomination - Visual - Prop - Spare Weapons"] = {
343283,
},
["Abominación - Visual - Utilería - Sombrero de mago"] = {
343284,
},
["Abomination - Visual - Prop - Halo of Purity"] = {
343285,
},
["Mesa de té"] = {
343286,
},
["Devorar faucerrata"] = {
343297,
},
["Estado de alma voladora"] = {
343300,
},
["Meandering Story [DNT]"] = {
343301,
343310,
},
["Alas de granito"] = {
343302,
},
["Dictando una carta"] = {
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
["[DNT] Riding Aura"] = {
343327,
349773,
351276,
355341,
},
["[DNT] - Flavor 1"] = {
343328,
451304,
},
["[DNT] - Flavor 2"] = {
343329,
343800,
451919,
},
["[DNT] - Flavor 3"] = {
343330,
452139,
},
["[DNT] - Flavor 4"] = {
343331,
452173,
},
["[DNT] - Flavor 5"] = {
343332,
465988,
},
["[DNT] - Flavor 6"] = {
343333,
465991,
},
["[DNT] - Flavor 7"] = {
343334,
},
["[DNT] - Flavor 8"] = {
343335,
},
["[DNT] - Flavor 9"] = {
343336,
},
["[DNT] - Flavor 10"] = {
343337,
},
["[DNT] - Flavor 11"] = {
343338,
},
["[DNT] - Flavor 20"] = {
343339,
},
["[DNT] - Flavor 12"] = {
343340,
},
["[DNT] - Flavor 13"] = {
343341,
},
["[DNT] - Flavor 14"] = {
343342,
},
["[DNT] - Flavor 15"] = {
343343,
},
["[DNT] - Flavor 16"] = {
343344,
},
["[DNT] - Flavor 17"] = {
343345,
},
["[DNT] - Flavor 18"] = {
343346,
},
["[DNT] - Flavor 19"] = {
343347,
},
["[DNT] Lantern Riding"] = {
343349,
},
["[DNT] Lantern Teleport Self"] = {
343352,
},
["[DNT] Cancel Lantern Aura"] = {
343354,
},
["¡Yo hambre!"] = {
343356,
},
["Impulso gaseoso"] = {
343357,
343358,
},
["Emanaciones gaseosas"] = {
343359,
},
["Golpes pútridos"] = {
343360,
343362,
},
["Set Lia Tracking Quest"] = {
343361,
},
["Preparar a Lía"] = {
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
["Azote con púas"] = {
343377,
},
["Cronómetro calibrado con precisión"] = {
343378,
},
["Dolor prolongado"] = {
343379,
},
["Vial de veneno sediento"] = {
343380,
},
["Bolsón organizado de viales"] = {
343381,
},
["Armamentos sombralazo"] = {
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
["Rastros de capa resplandecientes"] = {
343392,
343439,
},
["Desgarrar ánima"] = {
343393,
343397,
},
["Corazón de una gárgola"] = {
343399,
343401,
},
["Entramado de piedra"] = {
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
["Cortes contritos"] = {
343412,
343413,
343414,
343437,
343438,
},
["¡Te sientes enérgico!"] = {
343440,
},
["Semilla apenas reluciente"] = {
343441,
},
["Chal de prisma velado"] = {
343442,
343444,
},
["¡Te sientes invulnerable!"] = {
343443,
},
["¡Te sientes veloz!"] = {
343445,
},
["Mezcla mercurial"] = {
343446,
},
["¡Te sientes potenciado!"] = {
343447,
},
["¡Te sientes GRANDE!"] = {
343448,
},
["Envolturas de potencial fluyente"] = {
343449,
347525,
},
["Arena somnífera aterrorizada"] = {
343450,
343779,
},
["Arrancavenas"] = {
343451,
343770,
},
["Metrónomo amortiguado"] = {
343452,
343782,
},
["Arroja una semilla apenas reluciente"] = {
343453,
343457,
},
["Encadenamiento celestial de armas"] = {
343454,
},
["Cancel Toss a Faintly Glowing Seed Overlay [DNT]"] = {
343455,
},
["Nudillos afilados"] = {
343456,
},
["Borceguíes feéricos"] = {
343458,
},
["Fade Unconscious (DNT)"] = {
343459,
},
["Toss a Faintly Glowing Seed Area Trigger  [DNT]"] = {
343460,
},
["Balanzas de orden"] = {
343461,
343825,
},
["Pisotones demorados"] = {
343468,
},
["Teleport to Recovery Chamber (DNT)"] = {
343469,
},
["Escudo triturahuesos"] = {
343470,
344423,
},
["9.0 Runecarver Memory - The Jailer (DNT)"] = {
343477,
471098,
},
["[DNT] Test of Faith Damage Amp"] = {
343480,
},
["[DNT] Send Trigger to Cudgelface"] = {
343482,
},
["Llamado de Cromi"] = {
343485,
343486,
},
["Sombra rencorosa"] = {
343488,
343491,
},
["[DNT] What We Ride In the Shadows"] = {
343490,
},
["Jailer Take Memories - Runecarver RTC (DNT)"] = {
343492,
},
["Proyección defensiva"] = {
343500,
},
["Ataduras incorpóreas"] = {
343501,
},
["[DNT] Area Trigger Stun"] = {
343507,
},
["Shadowlands - Sound Squisher"] = {
343510,
},
["Tormentoso"] = {
343516,
343517,
343520,
343522,
343533,
343732,
343733,
344429,
345898,
1239203,
},
["[DNT] Waypoint 01"] = {
343523,
344591,
},
["[DNT] Waypoint 02"] = {
343524,
344592,
},
["[DNT] Waypoint 03"] = {
343525,
344593,
},
["[DNT] Waypoint 04"] = {
343526,
344594,
},
["Activate Mirror (DNT)"] = {
343547,
},
["Aquilón aguerrido"] = {
343550,
},
["Rencor consumidor"] = {
343553,
},
["Agua bendita embotellada con cuidado"] = {
343562,
},
["Los Declarados"] = {
343563,
},
["Recolectar agua prístina"] = {
343579,
},
["Resonancia restauradora"] = {
343580,
},
["Teletransporte fuera de la necrópolis"] = {
343585,
},
["[DNT] Quaking Shockwave"] = {
343588,
},
["[DNT] Test of Faith Slowfall"] = {
343590,
},
["Invocar garza subyugada"] = {
343595,
},
["Estallido de estigia"] = {
343604,
343605,
},
["[DNT] Showing Lich Assault"] = {
343608,
},
["Activar runa"] = {
343609,
},
["Runa cruel"] = {
343611,
343612,
343615,
},
["[DNT] Pelagos Spawn Aura"] = {
343614,
},
["[DNT] Event: \"On Blackened Wings\" Started"] = {
343624,
},
["Lamento de estigia"] = {
343625,
343633,
},
["Mark 1"] = {
343628,
},
["Mark 2"] = {
343629,
},
["Mark 3"] = {
343630,
},
["Arnés de buscafauces"] = {
343632,
},
["Rebuscar tela de las Tierras de las Sombras"] = {
343634,
},
["Reprimenda cruel"] = {
343636,
},
["Misil de invocación de Valis"] = {
343637,
},
["Arribo cruel"] = {
343638,
},
["Cosmetic - Rope (Chest-> LeftHand, Demon Creator)"] = {
343645,
},
["Solsticio"] = {
343647,
343648,
},
["[DNT] Racial Callouts"] = {
343649,
},
["[DNT] Ping Clones to Despawn/Update Phase"] = {
343653,
},
["Armonía celestial"] = {
343655,
1242405,
},
["[DNT] Trigger Despawn/Update with Delay [6s]"] = {
343658,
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
["Tajo en cadena"] = {
343664,
},
["[DNT] Lantern Impact Effects"] = {
343665,
},
["Elevar estandarte"] = {
343666,
344444,
},
["Frenesí del conquistador"] = {
343672,
},
["Maestría: Tejido de las Sombras"] = {
343690,
},
["[DNT] Pelagos Ascendant Spell VFX"] = {
343699,
},
["Agregar afijo de piedra angular: Tormentoso"] = {
343700,
},
["Agregar afijo de piedra angular: Rencoroso"] = {
343701,
},
["Agregar afijo de piedra angular: Inspirador"] = {
343702,
},
["Reset Phase"] = {
343703,
355905,
},
["Ping Heron Delivery (DNT)"] = {
343704,
},
["Lamento del heraldo"] = {
343705,
},
["Pena abrumadora"] = {
343706,
343709,
343710,
},
["Armonización de almas"] = {
343707,
},
["Carry Ingredients (DNT)"] = {
343715,
},
["Descarga miserable"] = {
343716,
},
["[DNT] Kill Credit: Words have Power"] = {
343717,
},
["Mejor colega de Cefalopétreo"] = {
343719,
},
["Presagio de la humildad"] = {
343720,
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
["Banana sorpresa"] = {
343745,
},
["[DNT] Passenger Leaving Mikanikos Involuntary"] = {
343746,
},
["[DNT] Passenger Leaving Mikanikos Voluntary"] = {
343747,
},
["Ventilación limitante"] = {
343748,
347066,
347093,
},
["Chef de visión panorámica"] = {
343756,
},
["Fallecimiento súbito"] = {
343769,
423136,
429844,
},
["[DNT] Credit: Tormented Amalgamation"] = {
343771,
343772,
},
["Invitación: Chufa"] = {
343780,
},
["Invitación: Gran maestro Vole"] = {
343781,
},
["Piedra errante"] = {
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
["Cubremuñecas del maestro zen"] = {
343795,
343796,
},
["Theater of Pain - Portal Switch Cosmetics"] = {
343798,
},
["Lich Boss Shortcut [DNT]"] = {
343799,
},
["Talismán de invierno eterno"] = {
343817,
},
["Lazo celestial"] = {
343822,
343823,
343824,
},
["Jalea olorosa"] = {
343827,
},
["Hoja gruesa"] = {
343828,
},
["Yugo dominante"] = {
343830,
},
["[DNT] Passenger Begin Riding Bron"] = {
343831,
345671,
},
["[DNT] Passenger Begin Riding Mikanikos"] = {
343832,
},
["[DNT] Follow Trigger"] = {
343834,
},
["Complete World Quest - Alchemy Ardenweald"] = {
343837,
},
["[DNT] Passenger Leaving Bron Involuntary"] = {
343838,
},
["Mezclar e integrar"] = {
343839,
},
["Complete World Quest - Alchemy Bastion"] = {
343841,
},
["Complete World Quest - Alchemy Maldraxxus"] = {
343843,
},
["Complete World Quest - Alchemy Revendreth"] = {
343844,
},
["Complete World Quest - Blacksmithing Bastion"] = {
343845,
},
["Complete World Quest - Blacksmithing Maldraxxus"] = {
343846,
},
["Complete World Quest - Blacksmithing Revendreth"] = {
343847,
},
["Complete World Quest - Blacksmithing Ardenweald"] = {
343848,
},
["Complete World Quest - Cooking Revendreth"] = {
343849,
},
["Complete World Quest - Cooking Bastion"] = {
343850,
},
["Complete World Quest - Cooking Maldraxxus"] = {
343851,
},
["Complete World Quest - Cooking Ardenweald"] = {
343852,
},
["Complete World Quest - Enchanting Bastion"] = {
343853,
},
["Complete World Quest - Enchanting Maldraxxus"] = {
343854,
},
["Complete World Quest - Enchanting Revendreth"] = {
343855,
},
["Complete World Quest - Enchanting Ardenweald"] = {
343856,
},
["Complete World Quest - Engineering Ardenweald"] = {
343857,
},
["Complete World Quest - Engineering Bastion"] = {
343858,
},
["Complete World Quest - Engineering Maldraxxus"] = {
343859,
},
["Complete World Quest - Engineering Revendreth"] = {
343860,
},
["Complete World Quest - Inscription Revendreth"] = {
343861,
},
["Complete World Quest - Inscription Maldraxxus"] = {
343862,
},
["Complete World Quest - Inscription Bastion"] = {
343863,
},
["Complete World Quest - Inscription Ardenweald"] = {
343864,
},
["Complete World Quest - Jewelcrafting Revendreth"] = {
343866,
},
["Complete World Quest - Jewelcrafting Maldraxxus"] = {
343867,
},
["Complete World Quest - Jewelcrafting Bastion"] = {
343869,
},
["Complete World Quest - Jewelcrafting Ardenweald"] = {
343870,
},
["Complete World Quest - Leatherworking Revendreth"] = {
343871,
},
["Complete World Quest - Leatherworking Maldraxxus"] = {
343872,
},
["Complete World Quest - Leatherworking Bastion"] = {
343873,
},
["[DNT] Fixate Warning"] = {
344445,
},
["Complete World Quest - Leatherworking Ardenweald"] = {
343874,
},
["Complete World Quest - Tailoring Revendreth"] = {
343875,
},
["Complete World Quest - Tailoring Maldraxxus"] = {
343876,
},
["Complete World Quest - Tailoring Bastion"] = {
343877,
},
["Complete World Quest - Tailoring Ardenweald"] = {
343878,
},
["Mordretha Spawn RP Conversation"] = {
343880,
},
["Lágrima serrada"] = {
343881,
},
["RotS - Test Copy (DNT)"] = {
343886,
},
["Aluvión de odio"] = {
343893,
343894,
},
["Almaimpura"] = {
343895,
},
["[DNT] Kill Credit: Destroy Scroll"] = {
343897,
},
["Efigie almaimpura"] = {
343898,
},
["Su Ojo vigilante"] = {
343922,
},
["Time Skip Prompt (DNT)"] = {
343925,
},
["[DNT] Event: \"Though the Shattered Sky\" Started"] = {
343944,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (summoned)"] = {
343955,
},
["Lazo de piedra de pecados"] = {
343960,
344354,
344355,
344356,
},
["[DNT] Bookkeeper Mnemis Spawn"] = {
343961,
},
["Lazo de Val'kyr"] = {
343963,
345928,
345929,
345930,
},
["Efectos de muerte"] = {
343969,
343970,
343993,
},
["[DNT] Acolyte Spawn"] = {
343974,
},
["Congelado en el lugar"] = {
343980,
1265778,
},
["Spiritforged Aegis"] = {
343984,
},
["Forzar llenado de barra"] = {
343991,
344085,
344105,
344187,
},
["[DNT] Bloodgorge"] = {
343994,
},
["Perforar carne"] = {
344003,
344004,
346305,
465261,
465370,
},
["Enseñar taxinodo: Reposo del Héroe"] = {
344010,
},
["[DNT] Equip Spiritforged Aegis"] = {
344014,
},
["Descartando"] = {
344016,
},
["9.0 Maldraxxus - Build Abom - Accessories - Shoulder Visuals (summoned)"] = {
344017,
},
["9.0 Maldraxxus - Build Abom - Accessories - Back Visuals (summoned)"] = {
344018,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Pirate Flag (summoned)"] = {
344024,
},
["[DNT] Summon Sylvar"] = {
344025,
344038,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Butterflies (summoned)"] = {
344028,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (spawned)"] = {
344029,
},
["Cohete prestado"] = {
344032,
},
["Cohete prestado de Tragonublo"] = {
344034,
},
["Treasure"] = {
344042,
344043,
344044,
344045,
344046,
344047,
344048,
344049,
},
["Armadura de batalla de los Elegidos"] = {
344051,
},
["Vínculo irrompible"] = {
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
["Activador de Pena vagabunda"] = {
344055,
},
["[DNT] Ping Andira"] = {
344058,
},
["Púa glotona"] = {
344063,
344153,
344154,
344155,
344158,
},
["Marcar sylvar"] = {
344065,
1282439,
},
["Ataduras reforzadas"] = {
344066,
},
["[DNT] Refuge of Revendreth"] = {
344071,
},
["Runas volátiles"] = {
344075,
},
["Sombrero de Dundae"] = {
344095,
},
["Arreglo de velas encantador"] = {
344096,
},
["Piojos de cadáver entrenados"] = {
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
["Barril de pescao'"] = {
344110,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (summoned)"] = {
344115,
},
["Retroalimentación sináptica"] = {
344117,
344118,
},
["Clear Chromie Time (DNT)"] = {
344122,
},
["Cancel Polymorph (DNT)"] = {
344123,
},
["Hoja presta poderosa"] = {
344128,
344130,
},
["[DNT] Kill Credit: Tidy Sparring Area"] = {
344132,
},
["[DNT] Clear Tracking Quest"] = {
344140,
344142,
362557,
443555,
1232810,
1257020,
},
["[DNT] Tracking Quest Cover"] = {
344144,
344145,
362558,
},
["Contenedor de baba contagiosa"] = {
344147,
},
["Fórmula purificadora"] = {
344148,
344149,
344150,
},
["Marcar kyrian muerto"] = {
344151,
},
["Vuelo a Calcis"] = {
344160,
},
["Vuelo a lo de Zovaal"] = {
344161,
350396,
},
["Countdown"] = {
344162,
344163,
344164,
468946,
468947,
468948,
468951,
468953,
},
["Vuelo al Crisol"] = {
344165,
},
["Vuelo al Tremaculum"] = {
344167,
},
["Pedestal de zancafallas"] = {
344169,
},
["Explosion"] = {
344170,
},
["Agotafallas"] = {
344171,
},
["Grisgrís falsificado"] = {
344177,
},
["Check Attackers (DNT)"] = {
344178,
344183,
},
["Check Death  (DNT)"] = {
344180,
},
["Honor y conquista"] = {
344182,
},
["Nivel 60"] = {
344202,
},
["Salpicón de glóbulos"] = {
344203,
},
["Polilla sanadora"] = {
344205,
},
["Infusión consumidora"] = {
344221,
344225,
344227,
344229,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Faction Flag (summoned)"] = {
344223,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Spare Weapon (summoned)"] = {
344224,
},
["Can de guerra combativo"] = {
344228,
},
["Añejo sanguino"] = {
344231,
344232,
},
["Espejo lazomaná"] = {
344243,
344244,
344245,
},
["Credit - Finished Art RP [DNT]"] = {
344246,
},
["Scene End  (DNT)"] = {
344267,
344386,
},
["Ysera: Dragon to Elf [DNT]"] = {
344302,
},
["[DNT] Cancel Conversation: Purity Complete"] = {
344306,
},
["Sombras malignas"] = {
344313,
344315,
344830,
345556,
345557,
345558,
},
["Poción de velocidad de psicopompa"] = {
344314,
344316,
},
["Represalia torva"] = {
344317,
344318,
},
["[DNT] Cancel Ride Aura"] = {
344321,
},
["[DNT] Animacones Collected"] = {
344326,
},
["[DNT] Animacone Collected 01"] = {
344327,
},
["[DNT] Cancel Animacones Collected"] = {
344328,
},
["[DNT] Tranquil Pools Bonus Objective Completed"] = {
344329,
},
["[DNT] Animacone Collected 02"] = {
344331,
},
["[DNT] Animacone Collected 03"] = {
344332,
},
["[DNT] Animacone Collected 04"] = {
344333,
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
["Centinela tenaz"] = {
344345,
347673,
},
["Plumas aceitadas"] = {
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
["Artes antiguas"] = {
344359,
},
["Determinación del libertador"] = {
344395,
},
["Anima Visual Test"] = {
344396,
},
["[DNT] Undeath's Mark"] = {
344398,
},
["Dar parasol"] = {
344406,
352284,
},
["Sabueso sombrío con brida"] = {
344410,
},
["Llamar a los atormentados"] = {
344411,
},
["Cámara de la Árbitra"] = {
344420,
},
["Interrupción"] = {
344424,
395751,
},
["Cenizas calmantes"] = {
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
["Tormento quejumbroso"] = {
344435,
},
["Tormento de expulsión de recuerdo"] = {
344436,
},
["Extracción de recuerdo"] = {
344440,
},
["[DNT] Flight Hygiene"] = {
344446,
},
["Escoria de alma"] = {
344449,
344458,
344460,
344462,
},
["Shared: Mirror Visuals (Dissolve Out Only) [DNT]"] = {
344450,
},
["[DNT] Unleash Missile"] = {
344468,
},
["Orb Explosion"] = {
344469,
344470,
},
["Hilar sombra"] = {
344471,
},
["Poder en bruto"] = {
344472,
346380,
},
["Player Is Near Forge of Bonds [DNT]"] = {
344476,
},
["[DNT] Cosmetic Face Dest"] = {
344480,
},
["Disipar visión"] = {
344490,
357425,
},
["Liberar a Margore - Conversación"] = {
344499,
},
["Corazón de sobra"] = {
344508,
},
["Cerebro de sobra"] = {
344509,
},
["Ojo de sobra"] = {
344511,
},
["Pie de sobra"] = {
344512,
},
["Estómago de sobra"] = {
344513,
},
["Client Side Trail"] = {
344517,
},
["Conjunto: Corteza de guerra invernato"] = {
344518,
},
["Conjunto: Aspecto invernato"] = {
344519,
},
["Conjunto: Vestiduras invernato"] = {
344520,
},
["Conjunto: Atavío invernato"] = {
344521,
},
["Conjunto: Corteza de guerra del conservador"] = {
344522,
},
["Conjunto: Aspecto del conservador"] = {
344523,
},
["Conjunto: Vestiduras del conservador"] = {
344524,
},
["Conjunto: Atavío del conservador"] = {
344525,
},
["Arsenal: Armas invernato"] = {
344526,
},
["Edicto de los Eternos"] = {
344530,
344532,
344536,
344537,
},
["Poliedro de polimorfia"] = {
344531,
},
["Olfato agudizado"] = {
344533,
},
["Etiqueta de venthyr"] = {
344551,
},
["Protocolos maldraxxi"] = {
344555,
},
["Etiqueta de Ardenweald"] = {
344556,
},
["Etiqueta de Bastión"] = {
344557,
},
["Tinte de mugre negra"] = {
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
["Peinado con puntas"] = {
344563,
},
["Peinado con ondas"] = {
344564,
},
["El corte clásico"] = {
344565,
},
["Jubón de manga larga"] = {
344568,
},
["Jubón de manga corta"] = {
344569,
},
["Terrorciélago joven"] = {
344570,
},
["Poni correpecados"] = {
344571,
},
["Necrorraya protuberante"] = {
344574,
},
["Necrorraya pestilente"] = {
344575,
},
["Necrorraya infestada"] = {
344576,
},
["Sabueso sombrío sometido"] = {
344577,
},
["Espantajo de corredor"] = {
344578,
},
["Reflexión profunda"] = {
344580,
},
["Fragmentos de recuerdos desvanecientes"] = {
344581,
344582,
344583,
},
["Teletransporte: Oribos"] = {
344587,
},
["Enseñanzas anticuadas"] = {
344588,
},
["Out of Bounds! (Periodic - Warning)"] = {
344602,
344631,
344649,
},
["Efecto de portal: Oribos"] = {
344603,
359475,
},
["Crear escena"] = {
344604,
344826,
344940,
},
["Tiro de cadena de bóveda"] = {
344607,
},
["Enseñar taxinodo"] = {
344609,
344610,
344611,
344612,
},
["Tutorial Removal (DNT)"] = {
344616,
344619,
344622,
344630,
344633,
344635,
},
["[DNT] PVP Chaos"] = {
344624,
},
["Carretilla de carrera"] = {
344646,
},
["Comenzar la carrera"] = {
344647,
},
["Nova de escarcha exánime"] = {
344650,
},
["Controlador de muerte de las Fauces"] = {
344654,
},
["Vulnerabilidad reverberante"] = {
344655,
},
["[DNT] Periodic PVP Trigger"] = {
344656,
},
["Falla de pirosombra"] = {
344658,
344748,
},
["Engullidor voraz"] = {
344659,
},
["Turalyon Throne Sit"] = {
344660,
},
["Frasco de desintegración"] = {
344671,
344672,
344673,
},
["9.0 Maldraxxus - Build Abom - Accessories - Shoulder Visuals (spawned)"] = {
344674,
},
["9.0 Maldraxxus - Build Abom - Accessories - Back Visuals (spawned)"] = {
344675,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Butterflies (spawned)"] = {
344676,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Faction Flag (spawned)"] = {
344677,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Spare Weapon (spawned)"] = {
344678,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (spawned)"] = {
344679,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Pirate Flag (spawned)"] = {
344680,
},
["Legionario pétreo"] = {
344686,
},
["Maleficio pestilente"] = {
344713,
},
["Escalofrío sepulcral"] = {
344715,
},
["Guardianes serpientes"] = {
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
["Vasija de fuego aterrador"] = {
344732,
349857,
},
["Estallido resonante"] = {
344740,
1309148,
1309150,
1309151,
},
["Protección contra la pestilencia"] = {
344741,
},
["Actions on Azeroth: Alonsus Quest Complete Guardian Aura"] = {
344749,
},
["Cría abisal tocada por la luna"] = {
344755,
},
["Lazo de alma: Pelagos"] = {
344756,
345645,
},
["Lazo de alma: Kleia"] = {
344757,
345646,
},
["Lazo de alma: Mikanikos"] = {
344758,
345648,
},
["Aprender habilidad insignia + de clase kyrianas"] = {
344763,
},
["Cabeza de calabaza"] = {
344765,
1258787,
},
["Hongo calavera"] = {
344766,
},
["Corona indigna"] = {
344770,
},
["Force Target's Party to Cancel Conversation (Points 0) [DNT]"] = {
344779,
},
["Conceder ánima de reserva"] = {
344780,
},
["Árbitro de vulgaridad"] = {
344785,
},
["Penitencia de vulgaridad"] = {
344786,
344787,
344788,
344789,
344790,
},
["Adquisición de piedra de pecados"] = {
344791,
},
["Pluma del archivista"] = {
344792,
},
["Subcontratación de piedra de pecados"] = {
344793,
},
["Yelmo de los dominados"] = {
344795,
},
["Setas traseras"] = {
344796,
},
["Mochila antigravedad con poca energía"] = {
344797,
},
["Brotes de hombros"] = {
344798,
},
["[DNT] Jump Dest"] = {
344799,
},
["Backdraft"] = {
344801,
},
["Astucia angelical"] = {
344802,
},
["Reset Alts Covenant History"] = {
344804,
},
["Reset ALL Covenant History"] = {
344805,
},
["Reset Covenant Switch for Alts"] = {
344807,
},
["Night Fae - Reset Covenant Switch for Alts"] = {
344808,
},
["Kyrian - Reset Covenant Switch for Alts"] = {
344809,
},
["Venthyr - Reset Covenant Switch for Alts"] = {
344810,
},
["Necrolords - Reset Covenant Switch for Alts"] = {
344811,
},
["Night Fae - Reset ALL Covenant History"] = {
344812,
359349,
359819,
},
["Kyrian - Reset ALL Covenant History"] = {
344813,
359348,
359820,
},
["Venthyr - Reset ALL Covenant History"] = {
344815,
359347,
359821,
},
["Necrolord - Reset ALL Covenant History"] = {
344816,
359346,
359823,
},
["[DNT] Carry Crate"] = {
344822,
1290500,
1313863,
},
["[DNT] Hold Sack"] = {
344823,
370791,
},
["[DNT] Read Scroll"] = {
344824,
},
["Completar objetivo [DNT]"] = {
344834,
},
["[DNT] Shared Health Idle"] = {
344835,
344837,
},
["Quest Abandon: Teleport [DNT]"] = {
344845,
344846,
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
["Drifting Sorrow Forecast"] = {
344853,
344855,
},
["Despawn Calling Summons"] = {
344877,
364286,
368889,
},
["Corazón de Al'ar astillado"] = {
344900,
344907,
344909,
344910,
},
["Soulkeeper Attach (DNT)"] = {
344903,
344905,
344906,
},
["Penacho de plumaje humeante"] = {
344915,
344916,
344917,
},
["[DNT] Exit Scenario"] = {
344920,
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
["Reproducir película de Shadowlands"] = {
344964,
},
["Lazo de alma: Maestro de plagas Marileth"] = {
344967,
345650,
},
["Lazo de alma: Emeni"] = {
344968,
},
["Lazo de alma: Oseadora Heirmir"] = {
344969,
345649,
},
["Lluvia de miseria"] = {
344986,
344987,
344988,
},
["Calcificar"] = {
345002,
},
["9.0 Maldraxxus - Arena Saftey Trigger - Cancel all Containment Auras (MDE)"] = {
345006,
},
["Inquisición mortal"] = {
345011,
},
["Containers Override"] = {
345013,
},
["Depredador husmeador"] = {
345019,
345020,
345113,
},
["Torment Soul RP"] = {
345022,
},
["Anillo de amparo"] = {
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
["Flag Tracking Quest: Runecarver Jailer Memory (DNT)"] = {
345039,
},
["Ensamblaje almafundida - Abandonar vehículo"] = {
345041,
},
["Placing (DNT)"] = {
345042,
},
["Talking Head (DNT)"] = {
345043,
},
["Báculo de respaldo"] = {
345052,
},
["Lanzar una moneda"] = {
345053,
345055,
},
["[DNT] Blinded by the Light - Cutscene Complete"] = {
345058,
},
["Modo difícil"] = {
345065,
},
["Orden para ayudante"] = {
345066,
},
["Alimento para el alma"] = {
345068,
},
["Invocar despojable"] = {
345069,
345070,
},
["Invocar depósito de ánima volátil"] = {
345072,
},
["Invocar vaina de ánima inestable"] = {
345073,
},
["Invocar depósito de ánima explosivo"] = {
345074,
},
["Invocar alijo de ánima peligroso"] = {
345075,
},
["Campo de ánima estoico"] = {
345076,
345084,
},
["Campo de ánima del amo"] = {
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
["Arsenal: Armas de los maestros de puntadas"] = {
345098,
},
["Traigan a los grandotes"] = {
345100,
},
["Alatajo"] = {
345102,
345182,
345183,
},
["Amigos emplumados"] = {
345107,
},
["Llamar a los Cazadores"] = {
345110,
},
["Brezospinas"] = {
345111,
345207,
},
["Polvodestello"] = {
345112,
345168,
345169,
},
["Atuendo de exiliado inescrutable"] = {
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
345213,
345252,
345254,
345258,
345259,
345260,
345350,
345555,
},
["[DNT] Jailer Holds Baine"] = {
345139,
},
["Stygia Collected (DNT)"] = {
345141,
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
["Llamas templadas"] = {
345156,
345157,
383659,
},
["Soulkeeper Obtained (DNT)"] = {
345158,
},
["Desafío de Zo'Sorg"] = {
345161,
345162,
345921,
345922,
345923,
},
["Derrota en el Desafío de Zo'Sorg"] = {
345163,
345164,
},
["Turn-in Artifact FX"] = {
345165,
},
["Artefacto oculto descubierto"] = {
345171,
},
["Complete Daily Rep Tracking Quest"] = {
345184,
},
["[DNT] Maw Channel Omni Hover"] = {
345192,
},
["Soul Ward (DNT)"] = {
345197,
345198,
},
["[DNT] Cooldown Reset and Energy Clear"] = {
345200,
358832,
},
["Amuleto de Kel'thuzad"] = {
345203,
},
["Ignición de alma"] = {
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
["Invocar auxiliares"] = {
345224,
},
["Invocar cazadores"] = {
345225,
},
["Invocar grandun"] = {
345226,
},
["Arma de runas"] = {
345233,
345234,
},
["[DNT] Flying Spawn"] = {
345235,
},
["Liberando almas"] = {
345240,
345276,
345277,
345278,
348836,
348837,
348838,
348839,
348840,
348841,
348842,
348843,
348844,
348845,
348846,
348847,
348848,
},
["Souls Released (DNT)"] = {
345241,
},
["Reverse Cast: Attack1H (Target Parry) [DNT]"] = {
345247,
},
["Reverse Cast: Attack1H (Target CombatWound) [DNT]"] = {
345248,
},
["Cosmetic - Attack1HPierce (Target CombatWound) [DNT]"] = {
345249,
},
["Reverse Cast: Attack1HPierce (Target CombatWound) [DNT]"] = {
345250,
},
["Duel: Victory [DNT]"] = {
345253,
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
["Duel: Defeat [DNT]"] = {
345261,
},
["Reverse Cast: Special1H (Target CombatWound) [DNT]"] = {
345262,
},
["Krexxus Ping"] = {
345268,
},
["Grito de batalla de Krexus"] = {
345274,
},
["Crypt Trigger"] = {
345281,
},
["Descarga de eternidad"] = {
345286,
345287,
},
["[DNT] Pulse Threat"] = {
345288,
345290,
345830,
},
["Knockback Self 3 [DNT]"] = {
345289,
},
["Garras de golpe"] = {
345293,
},
["Cruce a La Bodega Raíz"] = {
345294,
},
["Cruce a La Gruta Distante"] = {
345295,
},
["Cruce a Los Estanques Lejanos"] = {
345296,
},
["Cruce a Calma de Arkelios"] = {
345297,
},
["Cruce al Retiro Olvidado"] = {
345298,
},
["Cruce a la Baja Foresta"] = {
345299,
345300,
345301,
},
["Dentro de la necrópolis"] = {
345303,
},
["Arrojar vino"] = {
345304,
},
["Vigilia del Carcelero"] = {
345312,
},
["Hiendecráneos"] = {
345315,
},
["Glifo de asimilación"] = {
345319,
345320,
345500,
},
["Ping Instructor"] = {
345322,
},
["Favor del campeón"] = {
345323,
},
["Prudencia"] = {
345325,
},
["Golpe 2020"] = {
345326,
},
["[DNT] Player Buff Enable Footpads"] = {
345327,
},
["Silencio sepulcral"] = {
345328,
345329,
345331,
},
["[DNT] Player Buff Enable Spear"] = {
345330,
},
["[DNT] Player Buff Enable Phial"] = {
345332,
},
["[DNT] Player Buff Enable Ring"] = {
345333,
},
["[DNT] Player Buff Enable Vial"] = {
345334,
},
["Cargas"] = {
345338,
},
["Quietud mortal"] = {
345340,
},
["Ímpetu natural"] = {
345341,
345342,
345343,
},
["Ánima debilitante"] = {
345344,
},
["[DNT] PoA Playtest Cheat"] = {
345346,
},
["Ajustar"] = {
345347,
431605,
473480,
473481,
},
["Copy Me"] = {
345348,
345386,
},
["Tormento chillón"] = {
345353,
},
["[DNT] Magister Soul Channel"] = {
345355,
},
["Cancelar cargas"] = {
345356,
},
["Cadena de odio"] = {
345357,
},
["Odio iracundo"] = {
345361,
},
["Infusión de fango"] = {
345364,
},
["Reparando…"] = {
345367,
345369,
},
["[DNT] Shadowlands - Sound Squisher - Cancel Aura"] = {
345374,
},
["Beber sin moderación"] = {
345384,
},
["Semillas catalizadoras"] = {
345387,
},
["Ilusión: Espíritu devoto"] = {
345392,
},
["Piedra de hogar kyriana"] = {
345393,
},
["[DNT] Z'rali Rescue Credit"] = {
345394,
},
["Portal Guardian Cosmetic"] = {
345395,
},
["Ola de sangre"] = {
345397,
},
["Desafío del Dechado"] = {
345398,
345399,
},
["[DNT] Player Buff Enable Aegis"] = {
345403,
},
["Flag Quest - Neena Cage"] = {
345404,
},
["Altar de Dominación"] = {
345405,
},
["Exponer orgullo"] = {
345415,
345418,
},
["[DNT] Prideful Atonement"] = {
345416,
},
["Inquisidora misericordiosa"] = {
345419,
},
["Excluido"] = {
345421,
},
["Saw Bwonsamdi (DNT)"] = {
345430,
},
["Vals sanguinario"] = {
345431,
345432,
345436,
345439,
345442,
345443,
345444,
},
["[DNT] Corpse Catcher"] = {
345438,
1243400,
1243402,
},
["[DNT] Ping Brokers"] = {
345440,
},
["Escudo simbiótico"] = {
345441,
},
["[DNT] Flag Quest: Intro Complete"] = {
345445,
345446,
},
["Kul Tiran Ferry Unlock"] = {
345450,
},
["Fermata de feeris guardián"] = {
345451,
},
["Fermata de feeris iracundo"] = {
345452,
345456,
},
["Fermata de feeris benevolente"] = {
345453,
},
["Llamas rugientes"] = {
345457,
358749,
393781,
393782,
},
["[DNT] Convo: \"Through the Shattered Sky\" Started"] = {
345458,
},
["Maw Intro - Corpse Scene 01"] = {
345460,
},
["Gran mordisqueo"] = {
345461,
},
["Ampolla de putrefacción"] = {
345464,
345465,
},
["Moco de licuefacción"] = {
345466,
},
["Maw Intro - Corpse Scene 02"] = {
345467,
},
["Maw Intro - Corpse Scene 03"] = {
345468,
},
["[DNT] Flag Tracking Event"] = {
345470,
345472,
345473,
345475,
345476,
345477,
345478,
345479,
345480,
},
["Favor de la Arconte"] = {
345474,
345484,
345485,
345502,
345537,
345538,
},
["[DNT] Sire Denathrius Slain"] = {
345481,
},
["Realidad infinita"] = {
345482,
},
["Iniciar Información por un precio"] = {
345486,
},
["Aparato de realineamiento espacial"] = {
345487,
},
["Moco de división infinita"] = {
345489,
345490,
},
["Iniciar Preguntas para los lugareños"] = {
345491,
},
["Is This A Repeat? [DNT]"] = {
345492,
},
["Descarga nociva"] = {
345494,
345495,
},
["Recompensa de Combatiente pecaminoso"] = {
345506,
345507,
345508,
345509,
},
["Recompensa de Contendiente pecaminoso"] = {
345510,
345511,
345512,
345513,
},
["Recompensa de Rival pecaminoso"] = {
345514,
345515,
345516,
345517,
},
["Admiración de la multitud"] = {
345519,
},
["Machaque de guantelete"] = {
345520,
357081,
358748,
365723,
},
["Nova de fuego superior"] = {
345523,
},
["Confusión del hechicero demente"] = {
345524,
},
["[DNT] Ping-Vole"] = {
345529,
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
["Toxina de alaflagelada"] = {
345545,
345546,
345547,
},
["Gancho para carne de sobra"] = {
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
["Cartera de esbirros despreciables"] = {
345567,
},
["Esbirro despreciable"] = {
345568,
345640,
346032,
},
["[DNT] Equipment VFX Enabler Cover Spell"] = {
345572,
},
["Cabeza cortada"] = {
345579,
345597,
},
["Choque piroclástico"] = {
345594,
},
["Voracidad"] = {
345595,
},
["Pellejo inservible"] = {
345596,
},
["Lanza una semilla"] = {
345599,
345605,
345621,
},
["Flag Quest (DNT)"] = {
345600,
},
["[DNT] Lucille Untied"] = {
345601,
},
["[DNT] [ASC] - The Blade is Forged"] = {
345602,
345911,
},
["Reposición de alma"] = {
345606,
345607,
},
["Toss A Seed Aura [ DNT]"] = {
345610,
},
["[DNT] The Jailer's Grasp"] = {
345611,
345612,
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
["Reproducir película introductoria de la Árbitra"] = {
345622,
},
["Estallido de la muerte"] = {
345623,
345624,
345625,
},
["Remordimiento"] = {
345632,
},
["Abomixplosivos"] = {
345638,
},
["Lazo de alma: Niya"] = {
345641,
},
["Lazo de alma: Tejesueños"] = {
345643,
},
["Lazo de alma: Capitana de los Cazadores Korayn"] = {
345644,
},
["Lazo de alma: Princesa Emeni"] = {
345651,
},
["Lazo de alma: General Draven"] = {
345652,
372692,
},
["Lazo de alma: Theotar"] = {
345654,
372694,
},
["[DNT] Crystal Active West (MDE)"] = {
345657,
},
["[DNT] Crystal Active East (MDE)"] = {
345663,
},
["Toque del aspirante"] = {
345666,
345667,
345668,
},
["Chasquido"] = {
345669,
},
["[DNT] Snapped"] = {
345670,
},
["Infusión de carne"] = {
345672,
345673,
},
["[DNT] A Mourneblade Born"] = {
345682,
},
["Ventaja de los victoriosos"] = {
345686,
345688,
345691,
},
["Example - On Mount Specific"] = {
345692,
},
["Presteza feérica"] = {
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
["Requisas de recomposición"] = {
345703,
},
["Ráfaga espectral"] = {
345704,
},
["Estigma de penitencia"] = {
345709,
345710,
},
["Kit de herrero kyrian"] = {
345713,
},
["Convirtiéndose en venthyr"] = {
345715,
},
["¡Vuelve atrás!"] = {
345717,
345718,
},
["Restrictive Targeting"] = {
345720,
353530,
},
["Grupo reunido"] = {
345722,
},
["Visual Effect [DNT]"] = {
345731,
},
["Push Explore Torghast Further"] = {
345733,
},
["Push Tracking Thrall"] = {
345736,
},
["Uno con las sombras"] = {
345737,
},
["Plumoso auxiliar"] = {
345740,
},
["Plumoso perdido"] = {
345741,
},
["Saltarín lerión"] = {
345742,
},
["Cachorro de lerión"] = {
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
["Armadura de negociante"] = {
345756,
347993,
},
["Faltriquera de malla de auxiliar"] = {
345757,
},
["[DNT] RTC - SIN"] = {
345759,
},
["Ábaco dorado"] = {
345760,
},
["Protocolo de contención"] = {
345766,
347925,
},
["Guardián de los feéricos"] = {
345769,
345771,
},
["Confiscar contrabando"] = {
345770,
345996,
345997,
346006,
346096,
},
["Sanación feérica"] = {
345772,
},
["Mirando"] = {
345780,
},
["[DNT] Summon Memory"] = {
345784,
345785,
},
["Cinturón de herramientas de artesano"] = {
345786,
},
["[DNT] Ring"] = {
345792,
},
["Conjunto: Armadura de tela de Gladiador siniestro"] = {
345794,
345796,
},
["Conjunto: Armadura de cuero de Gladiador siniestro"] = {
345797,
345798,
},
["[DNT] Summon Soothing Vesper"] = {
345799,
},
["Conjunto: Armadura de malla de Gladiador siniestro"] = {
345800,
345831,
},
["Rubí de almapunción"] = {
345801,
},
["[DNT] Jaina Teleport"] = {
345813,
},
["[DNT] Jaina Teleport: Thrall"] = {
345816,
},
["[DNT] Jaina Teleport: Mograine"] = {
345817,
},
["[DNT] Jaina Teleport: DK 01"] = {
345818,
},
["[DNT] Jaina Teleport: DK 02"] = {
345819,
},
["[DNT] Stack Counter"] = {
345821,
},
["[DNT] Stack Counter 01"] = {
345822,
},
["[DNT] Stack Counter 02"] = {
345823,
},
["[DNT] Stack Counter 03"] = {
345824,
},
["[DNT] Stack Counter 04"] = {
345825,
},
["[DNT] Prince Renathal - Abandon"] = {
345826,
},
["[DNT] Threat +60% and Pulse 100"] = {
345827,
},
["Códice lúgubre"] = {
345828,
345858,
345859,
345877,
},
["Predestinación"] = {
345829,
},
["Conjunto: Armadura de placas de Gladiador siniestro"] = {
345833,
345835,
},
["[DNT] Harvester of Wrath - Phase"] = {
345834,
},
["Conjunto: Armadura de placas de Gladiador atroz"] = {
345836,
345838,
},
["Enchanted Instrument [DNT]"] = {
345839,
345855,
345860,
},
["Conjunto: Armadura de malla de Gladiador atroz"] = {
345840,
345841,
},
["Conjunto: Armadura de cuero de Gladiador atroz"] = {
345842,
345843,
},
["Conjunto: Armadura de tela de Gladiador atroz"] = {
345844,
345845,
},
["Conjunto: Armadura de placas de Gladiador infame"] = {
345846,
345847,
},
["Conjunto: Armadura de malla de Gladiador infame"] = {
345849,
345850,
},
["Conjunto: Armadura de tela de Gladiador infame"] = {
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
357871,
},
["Carry Winter Veil Gift [DNT]"] = {
345888,
},
["Theotar - Winter Veil [DNT]"] = {
345890,
},
["[DNT] In Jail"] = {
345891,
},
["Medallón de servicio"] = {
345894,
},
["Juguete favorito de Gelatinoso"] = {
345897,
345907,
345908,
},
["Suministros para fiestas de Kevin"] = {
345899,
},
["[DNT] Jaina Beam"] = {
345903,
},
["Invocación: Amenazas de dragadores"] = {
345906,
345954,
},
["[DNT] Jailer Beam"] = {
345909,
},
["Carillón de llamamiento"] = {
345912,
345916,
},
["[DNT] Afterlives: Revendreth"] = {
345913,
},
["Dredger: Hold Paper Airplane [DNT]"] = {
345920,
},
["Fish Head on Invis Stalker [DNT]"] = {
345924,
},
["Sosteniendo cincel + Joyería"] = {
345925,
},
["Parada abrupta"] = {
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
["Vial de regeneración de baba"] = {
345939,
},
["[DNT] Player Appearance"] = {
345940,
345948,
345949,
345950,
345952,
345953,
},
["Ping Slime"] = {
345947,
345959,
345960,
},
["Arsenal: Alijo de armas de la duda"] = {
345956,
},
["Arsenal: Alijo de armas de la sabiduría"] = {
345958,
},
["Creciendo..."] = {
345961,
376876,
},
["[DNT] Interact Cover"] = {
345967,
},
["Rastreador de misiones Croman"] = {
345969,
},
["Arsenal: Armamento de Aspirante reverente"] = {
345972,
},
["Extractor de esencia"] = {
345981,
},
["Summon Baby Slime"] = {
345983,
},
["Bolsa de tela velada"] = {
345985,
},
["Faltriquera de seda lóbrega"] = {
345986,
},
["Protocolo de agresión"] = {
345991,
345993,
345994,
345995,
},
["Defensa a mano armada"] = {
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
["[DNT] Test Cooldowns"] = {
346005,
},
["Saltar tutoriales de pacto"] = {
346015,
346016,
346017,
346018,
},
["Recetas de armadura de sombra fantasmal"] = {
346019,
},
["Recetas de joyería de sombra fantasmal"] = {
346020,
},
["Recetas de armadura de triturahuesos"] = {
346021,
},
["Recetas de armadura de cuero umbrío"] = {
346022,
},
["Recetas de armadura de velo lúgubre"] = {
346023,
},
["Play Spotlight Bunny Legion Backup [DNT]"] = {
346024,
},
["Learn Spell - Cosmetic - Caster Only (DNT)"] = {
346025,
},
["Cesta infinita"] = {
346026,
},
["Capture Players (DNT)"] = {
346031,
},
["Re-apply Aura (DNT)"] = {
346033,
346203,
},
["Estragos de filacteria"] = {
346040,
},
["Rompiendo cerraduras"] = {
346047,
},
["Armas fauceforjadas"] = {
346048,
346049,
346050,
346051,
346053,
346054,
346056,
354538,
},
["Seguridad cifrada"] = {
346058,
},
["[DNT] Sleep State"] = {
346062,
346063,
},
["Cosmetic Anima Chest"] = {
346064,
},
["Indicador de portal activo"] = {
346065,
1242879,
},
["Orange Target Portal Indicator"] = {
346066,
},
["[DNT] Egg Spawn"] = {
346067,
},
["Yellow Target Portal Indicator"] = {
346068,
},
["Green Target Portal Indicator"] = {
346069,
},
["Blue Target Portal Indicator"] = {
346070,
},
["Purple Target Portal Indicator"] = {
346071,
},
["Ver portal activo"] = {
346072,
},
["See Orange Target Portal Indicator"] = {
346073,
},
["See Yellow Target Portal Indicator"] = {
346074,
},
["See Green Target Portal Indicator"] = {
346075,
},
["See Blue Target Portal Indicator"] = {
346077,
},
["See Purple Target Portal Indicator"] = {
346078,
},
["[DNT] Summon Devourer"] = {
346079,
},
["[DNT] Reverse Cast"] = {
346081,
449505,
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
["Compegote festivo"] = {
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
["Concilio de Sangre festivo"] = {
346102,
346110,
},
["Windwalker Monk Two-Hand Adjustment"] = {
346104,
},
["Fatalidad cercenante"] = {
346105,
346106,
346265,
346266,
346267,
350549,
},
["Play Spotlight Bunny Stab World Backup [DNT]"] = {
346108,
},
["Abrazo facial"] = {
346109,
},
["Tejido de las Sombras"] = {
346111,
},
["Shadow Weaving Pet Proc Passive"] = {
346112,
},
["Play Spotlight Bunny BFA Backup [DNT]"] = {
346114,
},
["Estómago molesto"] = {
346115,
},
["Golpes incisivos"] = {
346116,
346876,
346877,
},
["Entrañas del Vacío"] = {
346117,
},
["[DNT] Force Cast"] = {
346118,
},
["[DNT] Summon Mite"] = {
346119,
},
["[DNT] Place Egg"] = {
346120,
},
["Conjunto: Vestimentas del discordante"] = {
346126,
},
["Conjunto: Atuendo del discordante"] = {
346128,
},
["Conjunto: Anillas del discordante"] = {
346129,
},
["Conjunto: Placa de guerra del discordante"] = {
346131,
},
["Cazador de fase veridiano"] = {
346136,
},
["Serpiente de baba"] = {
346141,
},
["Corrus festiva"] = {
346144,
},
["Hablapestes festivo"] = {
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
["Skoldus festivo"] = {
346153,
},
["Misil, luego montar"] = {
346155,
},
["Masa de almas festiva"] = {
346156,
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
["Guardianes de la muerte festivos"] = {
346162,
},
["Celador de almas festivo"] = {
346163,
},
["Vinculador Baritas festivo"] = {
346164,
},
["History of Corruption [DNT]"] = {
346166,
},
["Portal portátil del asistente: Bastión"] = {
346167,
},
["Portal portátil del asistente: Oribos"] = {
346168,
},
["Portal portátil del asistente: Ardenweald"] = {
346170,
},
["Portal portátil del asistente: Maldraxxus"] = {
346171,
},
["Portal portátil del asistente: Revendreth"] = {
346173,
},
["Synod festivo"] = {
346175,
},
["Raptado"] = {
346176,
346882,
1307160,
},
["Cromwell festivo"] = {
346178,
},
["Raptar"] = {
346180,
346892,
1307153,
1307155,
},
["\"Ascendido adorable\""] = {
346181,
},
["\"Feeris volador\""] = {
346182,
},
["[DNT] PoA Boss Tracker"] = {
346183,
346190,
},
["Personal Phase (DNT)"] = {
346185,
352741,
},
["Disparo de alma"] = {
346186,
346189,
},
["Target (DNT)"] = {
346187,
},
["Sin salida"] = {
346191,
},
["Lucy"] = {
346192,
},
["Clear Stun (DNT)"] = {
346194,
},
["Clear Personal Phase (DNT)"] = {
346196,
},
["Cover (DNT)"] = {
346197,
},
["Wall (DNT)"] = {
346198,
358338,
},
["Abandonar el tutorial"] = {
346199,
346200,
453420,
453430,
},
["Absorbing (DNT)"] = {
346206,
346207,
346211,
372189,
},
["Corresombras"] = {
346208,
457057,
},
["Crear solvente"] = {
346213,
},
["Activar reserva del sagrario"] = {
346214,
},
["Player Is Near Sanctum Reservoir [DNT]"] = {
346215,
},
["Acceso a Torghast: Corredores Retorcidos"] = {
346217,
},
["Blue Light Base"] = {
346218,
},
["Yellow Light Base"] = {
346220,
},
["Red Light Base"] = {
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
["Shutoff Valve"] = {
346231,
},
["Envío rápido"] = {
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
["Confusión incalculable"] = {
346239,
346376,
},
["Alivio de ánima"] = {
346240,
346241,
},
["Destrozar determinación"] = {
346243,
1228438,
1228439,
},
["[DNT] Archon Invis Aura"] = {
346249,
},
["Create Crypt Key [DNT]"] = {
346254,
},
["Acariciar cachorro"] = {
346258,
},
["Acariciar a Valor"] = {
346259,
},
["Spriggan hoja invernal"] = {
346260,
},
["[DNT] Immunity Aura"] = {
346261,
346262,
347181,
},
["Naturaleza más oscura"] = {
346263,
346264,
347837,
},
["Display (DNT)"] = {
346271,
346272,
346273,
347351,
347522,
},
["Dummy (DNT)"] = {
346274,
346275,
347299,
},
["Orbe de contención"] = {
346276,
346277,
346281,
346282,
346290,
},
["Mawrat Strike (DNT)"] = {
346283,
346284,
},
["Líquidos peligrosos"] = {
346286,
},
["Correo: Líquidos peligrosos"] = {
346287,
},
["Fanatismo por el correo"] = {
346293,
346294,
346741,
346742,
347346,
},
["Caja de seguridad"] = {
346299,
346300,
346302,
},
["Alboroto violento"] = {
346303,
346314,
347537,
},
["[DNT] Credit: Monument Built"] = {
346306,
},
["Morder carne"] = {
346307,
355392,
},
["[DNT] Credit: Ebon Runeblade"] = {
346309,
},
["Sanar alma"] = {
346310,
},
["Devourer Feed (Flying)"] = {
346313,
},
["Farol de fuerza"] = {
346315,
346319,
},
["[DNT] Shadowlands - Sound Squisher - VO"] = {
346316,
},
["Montón de almas"] = {
346317,
},
["Quemadura de farol"] = {
346318,
},
["Trampa enmarañadora"] = {
346320,
346323,
346325,
},
["Toque de Maldraxxus"] = {
346321,
},
["Regalo de negociante"] = {
346326,
},
["Liberar negociante"] = {
346327,
},
["Trap Protection"] = {
346328,
},
["Líquidos derramados"] = {
346329,
346763,
},
["[DNT] Trap Trigger"] = {
346331,
},
["Una molestia de malignos"] = {
346332,
346394,
},
["[DNT] Animate Trap"] = {
346333,
},
["Open Cage (DNT)"] = {
346334,
},
["[DNT]  Rope"] = {
346335,
346337,
346341,
},
["Pedante"] = {
346338,
},
["Ola desintegradora"] = {
346339,
},
["Ferocidad desatada"] = {
346340,
1296898,
},
["UI: Angry [DNT]"] = {
346342,
},
["Queja"] = {
346344,
},
["Reproducir EeTR: Activar aventuras"] = {
346345,
346580,
346582,
346633,
},
["Rugido chillante"] = {
346347,
346360,
},
["Oleada de alimañas"] = {
346348,
},
["Bola de ratas"] = {
346349,
346350,
346351,
},
["Sinseeker Soak Visual"] = {
346352,
346353,
346354,
},
["Barrage - 0.25 Seconds - (STM)"] = {
346358,
},
["Broker Barrage (DNT)"] = {
346359,
},
["Broker Teleport Out  (DNT)"] = {
346366,
},
["Cast: EmoteTalk or EmotePoint [DNT]"] = {
346368,
},
["[DNT] Summon Mites"] = {
346378,
366314,
},
["Protector comepiedras"] = {
346379,
},
["[DNT] Visitor Aura"] = {
346383,
},
["Misil de drenaje de ánima"] = {
346384,
},
["Prueba de línea de cono"] = {
346388,
},
["Vanishing (DNT)"] = {
346391,
},
["Transacción dudosa"] = {
346392,
},
["Re-Direct (DNT)"] = {
346393,
},
["Return to the Mortal Realm [DNT]"] = {
346398,
346399,
},
["Kill Credit - Spewer Valve"] = {
346400,
},
["Pickup Package Area Trigger"] = {
346401,
},
["Ride Vehicle Aura"] = {
346402,
},
["Bienes inestables"] = {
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
["Pet Whirlwind/Sleep/MountSpecial"] = {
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
386659,
},
["Acuerdo cumplido"] = {
346416,
},
["Make Active"] = {
346417,
},
["Paquete entregado"] = {
346420,
},
["Combate forzado"] = {
346425,
},
["Advertencia de Armamento vil"] = {
346426,
},
["Perspicacia titánica"] = {
346427,
},
["Advertencia mortisombras"] = {
346430,
},
["Hojas de matanza"] = {
346431,
346433,
346439,
},
["Tank Threat Modifier"] = {
346434,
413765,
},
["[DNT] Verify Code"] = {
346435,
},
["[DNT] Left Rein"] = {
346440,
356664,
375629,
381596,
382567,
1235626,
},
["[DNT] Right Rein"] = {
346441,
356665,
375628,
1235628,
},
["Aviso de banda de Urtz"] = {
346443,
346445,
346448,
},
["Invocar mortividente"] = {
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
["Active Mirror [DNT]"] = {
346456,
},
["¡Caliente!"] = {
346458,
},
["Cólera glacial"] = {
346459,
346469,
346525,
352999,
353808,
362566,
1239874,
1297723,
},
["Alma vengativa"] = {
346460,
},
["[DNT] Emergency Mirror"] = {
346461,
},
["Aviso de la banda de Devmorta"] = {
346464,
},
["Aviso de banda de Ti'or"] = {
346465,
},
["Actividad sospechosa."] = {
346470,
},
["Cycle Input"] = {
346471,
},
["Reproducir EeTR: Activar el conductor de ánima"] = {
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
["Explosión dolorosa"] = {
346483,
},
["Invocar a las atormentadas"] = {
346484,
346485,
},
["Invoca a las atormentadas"] = {
346487,
},
["[DNT] Boss Spawn"] = {
346491,
346493,
346494,
352653,
},
["Guardia de alas espectral"] = {
346495,
},
["Cadena del cielo"] = {
346496,
346546,
346552,
347226,
347230,
},
["Cebo: Miembros del grupo"] = {
346497,
},
["Reproducir EeTR: Activar la Senda de Ascensión"] = {
346498,
},
["Reproducir EeTR: Activar la Red de Teletransportación"] = {
346501,
346568,
346583,
},
["Alma roída"] = {
346507,
},
["Lluvia de paquetes"] = {
346509,
},
["Cubierta de mugre"] = {
346510,
},
["Quest"] = {
346511,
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
["Cubierta de crúor"] = {
346520,
},
["Cubierta de pus"] = {
346521,
},
["Cubierta de aceite"] = {
346523,
},
["Cubierta de baba"] = {
346524,
},
["Destrucción gélida"] = {
346530,
348744,
356957,
356958,
},
["Muerte de Remornia"] = {
346533,
},
["Ping Soul"] = {
346536,
},
["Runa de olvido estigia"] = {
346539,
},
["Olvido estigio"] = {
346541,
},
["Cólera de Sin'dane"] = {
346549,
},
["AICast: Start Escort [DNT]"] = {
346550,
},
["Planeador de Tazavesh"] = {
346554,
},
["Escort: Aura Applied [DNT]"] = {
346560,
},
["Recubriendo arma"] = {
346564,
},
["Perspicacia robada"] = {
346565,
346566,
},
["Cadena del cielo anclada"] = {
346569,
},
["[DNT] Credit: Listen to Bolvar"] = {
346573,
},
["Muelehuesos despiadado"] = {
346574,
383316,
383317,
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
["Reproducir EeTR: Activar la Fábrica de Abominaciones"] = {
346601,
},
["Toxina de ruina de alma"] = {
346604,
},
["Sujetando libro"] = {
346606,
385229,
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
["Enseñar taxinodo: Baluarte Lúgubre"] = {
346617,
},
["Enseñar taxinodo: Campamento de refugiados"] = {
346618,
},
["Enseñar taxinodo: Amparo Umbrío"] = {
346620,
},
["[DNT] Credit: Siphoner Full"] = {
346621,
},
["Mordisco voraz"] = {
346624,
392841,
392855,
},
["Alma vaciada"] = {
346625,
},
["Enfurecer sabueso sombrío"] = {
346627,
},
["Conocimiento de rutas de vuelo kyrianas"] = {
346635,
},
["Conocimiento de rutas de vuelo venthyrianas"] = {
346636,
},
["Conocimiento de rutas de vuelo de necroseñores"] = {
346637,
},
["Conocimiento de rutas de vuelo de noctifeéricos"] = {
346638,
},
["Reproducir EeTR: Activar la Corte de Brasas"] = {
346640,
},
["Reproducir EeTR: Activar la Red de Teletransporte"] = {
346646,
346647,
},
["Reproducir EeTR: Activar el Vivero de la Reina"] = {
346648,
},
["Travesuras mágicas"] = {
346649,
452533,
1236603,
},
["[DNT] Fox Ping"] = {
346650,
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
["Creación: Cinturón de herramientas de artesano"] = {
346666,
},
["Creación: Talismán de discordia"] = {
346667,
},
["Creación: Talismán de enfoque"] = {
346668,
},
["Creación: Talismán de presura"] = {
346669,
},
["Creación: Refrigerio empíreo"] = {
346670,
},
["Creación: Ábaco dorado"] = {
346671,
},
["Creación: Medallón de servicio"] = {
346672,
},
["Creación: Ampolla de serenidad"] = {
346673,
},
["Creación: Anillo de amparo"] = {
346674,
},
["Creación: Planeador zancacielos"] = {
346675,
},
["Creación: Égida forjada con espíritus"] = {
346676,
},
["Creación: Faltriquera de malla de auxiliar"] = {
346677,
},
["Creación: Carillón de llamamiento"] = {
346678,
},
["Creación: Vial de escarcha exánime"] = {
346679,
},
["Creación: Escarpines del heraldo"] = {
346680,
},
["Pinchos de alma"] = {
346681,
346685,
346705,
346762,
346775,
346776,
346777,
346778,
},
["Oyente de daño de Pinchos de alma"] = {
346682,
},
["Expulsión estigia"] = {
346688,
},
["Réplica del duelista"] = {
346690,
},
["Invocar asistente obediente"] = {
346692,
346695,
346696,
346698,
},
["Crear campana"] = {
346699,
},
["Reacción de emoción"] = {
346700,
},
["Invocar piedra de pecados"] = {
346702,
},
["Expiación del captor"] = {
346707,
},
["Expiación de la profanadora"] = {
346708,
},
["Expiación del traidor"] = {
346710,
},
["Expiación del desgraciado"] = {
346711,
},
["Expiación de la vengativa"] = {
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
["Ping Alexandros"] = {
346721,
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
["Repair Bell [DNT]"] = {
346729,
346873,
346894,
346896,
346898,
346900,
346902,
346904,
346906,
346908,
},
["Reparando campana"] = {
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
["Cadenas del cielo"] = {
346733,
},
["Mordedura traqueteante"] = {
346737,
},
["Fingir muerte permanente (charco de sangre oscura y moscas, sin animación)"] = {
346738,
},
["Bell Duration [DNT]"] = {
346739,
},
["[DNT] Stanikos Aura"] = {
346743,
},
["Debug (DNT)"] = {
346744,
397078,
},
["Campana reparada"] = {
346749,
},
["En descomposición"] = {
346750,
375942,
376140,
378060,
383173,
383358,
1247688,
},
["Ve'rayn Summon (DNT)"] = {
346756,
346757,
},
["Ping Ve'rayn (DNT)"] = {
346759,
},
["Gain Conduit Energy [DNT]"] = {
346760,
356732,
},
["Puñetazo de dinero"] = {
346761,
},
["Ciclo desinfectante"] = {
346766,
366826,
366827,
},
["Captor estigio"] = {
346767,
346769,
},
["Mordedura machacadora"] = {
346770,
},
["Abducción súbita"] = {
346771,
346773,
346779,
346780,
},
["Colocar cadenas del cielo"] = {
346772,
},
["Give Loot (DNT)"] = {
346774,
},
["Investigación almacenada"] = {
346781,
347019,
},
["Mensajero de piedras de pecados"] = {
346782,
},
["Llaves para las criptas"] = {
346783,
},
["[DNT] Check Achievements"] = {
346787,
},
["Ojo del Carcelero: Captores alados"] = {
346789,
},
["Espada tocada por el pecado"] = {
346790,
346792,
346793,
346794,
},
["Channeling"] = {
346804,
346806,
346815,
},
["Sinstone Chest Looted [DNT]"] = {
346816,
},
["[DNT] Tormented"] = {
346817,
346855,
},
["Coto de caza"] = {
346820,
},
["Maw Dissolve In"] = {
346821,
},
["Golpe de Óbito"] = {
346822,
},
["Rajadura furiosa"] = {
346823,
},
["Campo desinfectante"] = {
346828,
},
["Marca del alma"] = {
346835,
348177,
348178,
},
["[DNT] Achievement Tracking"] = {
346837,
346838,
346839,
346865,
},
["Dije de resistencia destinada"] = {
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
["[DNT] Ping Soul"] = {
346858,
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
["Ring Bell [DNT]"] = {
346910,
346911,
},
["Susurros interminables"] = {
346914,
},
["Talismán estabilizador de alma"] = {
346917,
},
["Furia del castellano"] = {
346933,
346934,
346935,
},
["Health Check (DNT)"] = {
346936,
},
["Dolor agudo"] = {
346937,
346939,
},
["Sujetar fauces"] = {
346941,
},
["Buttons (DNT)"] = {
346943,
},
["Dolor manifiesto"] = {
346944,
346945,
},
["Correo: Bienes inestables"] = {
346946,
},
["Controlador de portal activo"] = {
346948,
},
["Aparición de ballesta"] = {
346951,
},
["Esquirla naciente"] = {
346958,
346982,
},
["Campo purificador"] = {
346961,
},
["Giro postal"] = {
346962,
346966,
346967,
},
["Cosmetic (DNT)"] = {
346963,
346965,
},
["Superposición de activación de forjacarne"] = {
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
["Cartas en cadena"] = {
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
["Armadura machacada"] = {
346986,
374642,
},
["[DNT] Glimmerflies"] = {
346988,
},
["Carne de baba reactiva"] = {
346989,
},
["Torment Vessel RP"] = {
346993,
},
["Reubicación de tecnología avanzada"] = {
346994,
},
["[DNT] Bron Eject Launch to Point"] = {
346997,
347259,
},
["Give Conjured Refreshment [DNT]"] = {
347001,
347002,
347003,
347005,
347006,
347007,
347009,
347010,
347011,
347012,
},
["Habilidad de ensamblaje"] = {
347013,
},
["Desconversión titánica"] = {
347014,
347028,
},
["Dummy Magic Nuke"] = {
347018,
},
["Sigilo de lo desconocido"] = {
347020,
},
["Costuras ajustadas"] = {
347024,
347050,
},
["[DNT] Wave Tracking Aura"] = {
347026,
358821,
358822,
},
["[DNT] To the Moon"] = {
347027,
},
["Cartas en cadena V2"] = {
347029,
347030,
347031,
347041,
347114,
347513,
},
["Repaired: Bell 02 [DNT]"] = {
347032,
},
["Repaired: Bell 03 [DNT]"] = {
347033,
},
["Repaired: Bell 04 [DNT]"] = {
347034,
},
["Repaired: Bell 05 [DNT]"] = {
347035,
},
["[DNT] Hide North Widget"] = {
347038,
},
["[DNT] Hide South Widget"] = {
347039,
},
["[DNT] Mysteries of Death - Complete"] = {
347040,
},
["Infusión estigia"] = {
347042,
},
["Giro de Cartas en cadena"] = {
347043,
},
["Corrupción estigia"] = {
347044,
},
["[DNT] Jen's Test Trigger"] = {
347056,
},
["[DNT] Cleanup on Abandon"] = {
347061,
},
["[DNT] Mikanikos Vehicle Self Targetted"] = {
347063,
},
["[DNT] Bron Vent VFX"] = {
347067,
},
["Transfusión de runa estigia"] = {
347073,
},
["Esencia de caminafallas encerrada"] = {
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
["Rockjaw Protector Summon (DNT)"] = {
347098,
},
["Bolsillos extradimensionales"] = {
347107,
},
["Pulsera de antigüedad"] = {
347108,
},
["Lupa de encanto inusual"] = {
347109,
},
["Insignia de rango: Coleccionista certificado"] = {
347110,
},
["Vasija de espíritus desafortunados"] = {
347111,
},
["Catalizador apocalíptico"] = {
347112,
347133,
347144,
},
["Prisma de ritual de fortuna"] = {
347113,
},
["Atacar al horror oseico"] = {
347127,
},
["Ruptura de cáscara"] = {
347128,
},
["Garras ennegrecidas"] = {
347130,
347131,
},
["Exposure - Right"] = {
347134,
},
["Exposure - Top"] = {
347135,
},
["Exposure - Left"] = {
347136,
},
["Exposure - Bottom"] = {
347137,
},
["Exposure - Top Right"] = {
347138,
},
["Exposure - Top Left"] = {
347139,
},
["Exposure - Bottom Left"] = {
347140,
},
["Exposure - Bottom Right"] = {
347141,
},
["Oleada de desasosiego"] = {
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
["Barrido de garfio"] = {
347151,
348058,
353595,
353596,
},
["Desprecio concentrado"] = {
347154,
},
["Borrasca tormentosa"] = {
347156,
347157,
},
["Rugido ensamblado"] = {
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
["Kill Credit: Mawrat"] = {
347170,
},
["Heard Covenant Flavor Callout"] = {
347171,
},
["Arrojar botella de Bastión"] = {
347172,
},
["Festín de pescado extraazucarado"] = {
347174,
347175,
347176,
347177,
},
["Canto festivo"] = {
347182,
347183,
1331099,
},
["Júbilo festivo"] = {
347185,
},
["[DNT] Animation Aura"] = {
347187,
347188,
347189,
},
["Obsequio festivo"] = {
347190,
347192,
},
["Propagar júbilo festivo"] = {
347191,
},
["Sacrificio del ancestro"] = {
347193,
},
["Visuals [DNT]"] = {
347194,
353850,
353893,
353913,
354418,
},
["Protección del ancestro"] = {
347195,
},
["Invocar a Stanikos"] = {
347196,
},
["Rosas infinitas de Theotar"] = {
347197,
347198,
},
["Drag Geode (DNT)"] = {
347199,
347200,
},
["Velas románticas"] = {
347201,
},
["Iluminación romántica"] = {
347202,
},
["Colonia cautivadora de Theotar"] = {
347203,
},
["Perfume cautivador de Theotar"] = {
347204,
},
["Cólera del Carcelero"] = {
347208,
1234582,
},
["Puño cosido"] = {
347209,
},
["Alimentado por la violencia"] = {
347213,
347214,
383103,
383104,
},
["Barrera fanática"] = {
347223,
},
["Paso emboscador"] = {
347225,
351225,
},
["test - ljs"] = {
347229,
},
["Faucerrata de velocidad inusual"] = {
347231,
},
["Miasma de las Fauces"] = {
347232,
348065,
},
["Infusor fantasmal"] = {
347233,
347234,
347235,
347236,
347237,
347238,
347239,
347240,
},
["Cadena levitante animada"] = {
347241,
},
["Desgarro sombrío"] = {
347242,
},
["Grito desolador"] = {
347243,
},
["Disección abisal"] = {
347244,
},
["Vacío estigio"] = {
347245,
347246,
347247,
},
["Señor de las moscas cadavéricas"] = {
347250,
},
["Alatajo surcacielos"] = {
347251,
},
["Activate Object - Open"] = {
347252,
},
["Activate Object - Close"] = {
347253,
},
["Croador de guerra feroz"] = {
347255,
347256,
},
["Party Hat [DNT]"] = {
347257,
347258,
},
["Afterimage Cosmetics"] = {
347262,
},
["Quest Launch: BFA (DNT)"] = {
347264,
},
["Exclusion [DNT]"] = {
347267,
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
["9.0 Oribos - Azeroth Visitors - Thassarian and Koltira - RA"] = {
347270,
},
["Machaque aniquilador"] = {
347274,
},
["[DNT] Convo: Withering Presence Aggro"] = {
347278,
},
["[DNT] Convo: Withering Presence Mid-Fight"] = {
347279,
},
["Aullido depredador"] = {
347283,
},
["Temor inquebrantable"] = {
347286,
},
["[DNT] Cancel Convo: Icecrown Intro"] = {
347287,
},
["Fingir muerte permanente (charco de sangre)"] = {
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
["Ore Visual"] = {
347296,
347297,
},
["Progenitor Spawn Spell"] = {
347304,
},
["Drenaje de energía del guardián progenitor"] = {
347305,
},
["Fuego de fusión"] = {
347314,
},
["Refracción de energía: Ataque"] = {
347321,
},
["Energy Core Cosmetics A"] = {
347328,
},
["Rayo de amplificación: Ofensa"] = {
347330,
347331,
},
["Pulso de interrupción"] = {
347337,
},
["Realidad desintegrada"] = {
347361,
},
["Mirada del Carcelero"] = {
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
["Dance Area Trigger"] = {
347376,
},
["Mano esquelética con dedos pegajosos"] = {
347378,
},
["Grapple Point"] = {
347379,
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
["[DNT] Dionae Defeated"] = {
347406,
},
["Descenso dimensional"] = {
347407,
347408,
347410,
347773,
},
["Buscar recuerdos perdidos"] = {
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
["Summon Hand Pet (DNT)"] = {
347420,
},
["Mares letales"] = {
347422,
347423,
354497,
},
["Reubicadores"] = {
347426,
358783,
},
["Reubicarse"] = {
347427,
1252702,
},
["Regreso a la costa a salvo"] = {
347430,
347431,
},
["Arsenal: Armas de Gladiador siniestro"] = {
347437,
347438,
},
["Arsenal: Armas de Aspirante siniestro"] = {
347439,
347440,
},
["Arsenal: Armas de Aspirante atroz"] = {
347441,
347442,
},
["Arsenal: Armas de Gladiador atroz"] = {
347443,
347444,
},
["Arsenal: Armas de Aspirante infame"] = {
347445,
347446,
},
["Arsenal: Armas de Gladiador infame"] = {
347447,
347448,
},
["Arsenal: Arsenal de Aspirante corrupto"] = {
347449,
347450,
},
["Arsenal: Armas de Gladiador corrupto"] = {
347451,
347452,
},
["[DNT] Summon Blocker"] = {
347453,
},
["Filete de hierba con mucho limón"] = {
347455,
347457,
},
["Deidad genérica"] = {
347456,
},
["Eye of the Jailer: No Tier 5"] = {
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
["Voracidia"] = {
347491,
},
["Nivel de objeto del JcJ sin puntuar"] = {
347492,
347503,
},
["Esqueleto muerto"] = {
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
["The Final Pieces - Quest Kill Credit (DNT)"] = {
347506,
},
["Revivir esbirro"] = {
347507,
},
["Festín extraelegante de la Luna Negra"] = {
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
["Aura visual de champiñón"] = {
347529,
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
["Chequeo de vuelo"] = {
347540,
347547,
},
["Cancel Fade (DNT)"] = {
347541,
},
["Boss Death [DNT]"] = {
347542,
},
["Boss Despawn [DNT]"] = {
347543,
},
["End Wave 1 [DNT]"] = {
347544,
},
["End Wave 2 [DNT]"] = {
347545,
},
["Start Wave 1 [DNT]"] = {
347546,
},
["Disparo de forestal"] = {
347548,
1236622,
},
["Start Trail [DNT]"] = {
347557,
377816,
},
["Forestal (Arco)"] = {
347560,
},
["Sprigganizar"] = {
347565,
347573,
},
["[DNT] Delayed Credit: Calcis Escort"] = {
347574,
},
["[DNT] Credit: Calcis Escort"] = {
347575,
},
["Visual de mena"] = {
347583,
347586,
347587,
347590,
347592,
},
["[DNT] Bron Aggro Aura"] = {
347593,
},
["[DNT] Bron Immune CC Aura"] = {
347595,
},
["Neutralizador de centinela"] = {
347596,
},
["Derribo de carruaje"] = {
347598,
358841,
},
["Rastreo de rubíes infundidos"] = {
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
["[DNT] Mikanikos Aura Transfer"] = {
347612,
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
["[DNT] Dummy Do Nothing"] = {
347624,
},
["Hoja de energía"] = {
347632,
347633,
},
["Estrella de energía"] = {
347635,
347636,
},
["Fase: Guardias posrescate"] = {
347639,
},
["Burning Impact (Audio Only) [DNT]"] = {
347640,
347641,
347642,
347643,
},
["Invocar falince"] = {
347644,
},
["Seed of the Abyss"] = {
347648,
},
["Privilegio de Denathrius"] = {
347649,
},
["Oribos - Portal Between Floors - UP - West"] = {
347651,
},
["Anima Charge"] = {
347658,
},
["Oribos - Portal Between Floors - UP - East"] = {
347659,
},
["Garra de la muerte"] = {
347668,
347681,
357431,
},
["Daga de las sombras"] = {
347670,
348089,
353935,
467741,
467745,
},
["Niebla voraz"] = {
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
["Vigilancia necrótica"] = {
347674,
},
["Vigilia del guardián"] = {
347680,
},
["Escape from the Lost City Exit Spell"] = {
347686,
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
["Poder del general Draven"] = {
347698,
347700,
},
["Retirar reubicadores"] = {
347705,
347706,
347708,
347998,
},
["Kill Credit: Security Selected [DNT]"] = {
347707,
},
["Kill Credit: Refreshment Selected [DNT]"] = {
347709,
},
["Kill Credit: Entertainment Selected [DNT]"] = {
347710,
},
["Kill Credit: Decoration Selected [DNT]"] = {
347711,
},
["Abrecartas"] = {
347716,
},
["Núcleo de fisión"] = {
347717,
},
["Kassir: +10 Bonus Happiness [DNT]"] = {
347722,
},
["¡Bandada!"] = {
347727,
347728,
347743,
},
["Disolución de portal"] = {
347734,
358807,
},
["Abrir paquete"] = {
347738,
},
["Liberar animales"] = {
347739,
},
["Music (DNT)"] = {
347753,
347890,
347892,
},
["Reliquia de los Primeros"] = {
347760,
},
["[DNT] Hit Stalkers"] = {
347770,
},
["Entrega inmediata"] = {
347771,
},
["Zona de envío rápido"] = {
347772,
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
["Cueroesquirla de berilo"] = {
347810,
},
["Ardecielos de zafiro"] = {
347812,
},
["Fénix plumaígnea"] = {
347813,
},
["Disparo corresponsal"] = {
347814,
347822,
},
["Catalizador cinéreo"] = {
347819,
390370,
390371,
},
["Línea de llegada"] = {
347830,
1285729,
},
["Tiempo ralentizado"] = {
347850,
358791,
377267,
},
["[DNT] 9.0 Shadowlands - Steward Song Controller - RTPC Aura"] = {
347853,
},
["[DNT] Credit: Cauldron Escort"] = {
347856,
347857,
},
["[DNT] Flash"] = {
347863,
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
["Spy Reveal Enabled"] = {
347937,
},
["Lanzamiento de paquete aplastado"] = {
347938,
347942,
},
["Destruir correo"] = {
347956,
347959,
},
["Armadura de torso rotativa"] = {
347964,
347992,
353422,
365745,
},
["Warlord Lt Safety Aura"] = {
347987,
},
["Conmoción indiscriminada"] = {
347988,
347990,
347991,
352787,
354172,
},
["Warlord Charges Door"] = {
347995,
},
["Recently Spoke"] = {
348000,
},
["Ping Random Unique Customer"] = {
348001,
348002,
},
["Sello postal"] = {
348008,
},
["Forestal (Daga)"] = {
348010,
},
["Sosteniendo saco"] = {
348015,
},
["Cosmetic Ground Sit/UseStanding Breakable - RZN"] = {
348016,
},
["Enojo"] = {
348022,
},
["[DNT] Hechizo de corrección de errores"] = {
348028,
},
["[DNT] Cambiar asientos"] = {
348030,
},
["Marcar orador"] = {
348052,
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
["Aura de VO"] = {
348057,
},
["Churumbele retorcido"] = {
348059,
},
["Churumbele positivo"] = {
348060,
348061,
},
["Manos místicas desmembradas"] = {
348063,
348068,
348073,
356919,
},
["Comprobar juguetes y mascotas"] = {
348066,
},
["Lanza de ataque"] = {
348074,
},
["Network Maintenance [DNT]"] = {
348079,
},
["Amplificación: Matriz de defensa"] = {
348082,
},
["[DNT] Dummy Spell"] = {
348086,
1236316,
1237358,
1240495,
1240536,
1287361,
1294128,
1294129,
1294247,
},
["Eye of the Jailer: Add Points"] = {
348090,
},
["Invocar a la tierra"] = {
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
},
["Succionando ánima..."] = {
348103,
},
["Torre de ánima A"] = {
348105,
},
["Poderes de las Fauces"] = {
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
["Purgar poderes de las Fauces"] = {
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
["Reiniciar misiones de seguimiento"] = {
348122,
},
["Rearmado extremo"] = {
348124,
348372,
},
["Hechizo para montar derecha"] = {
348126,
353415,
},
["Rearmado extremo por derecha"] = {
348127,
},
["Armado por completo"] = {
348128,
},
["Body Armor Left Cosmetic"] = {
348129,
353423,
365746,
},
["Cantoral de la Senda"] = {
348135,
348140,
348141,
},
["Lira del propósito sagrado"] = {
348136,
348137,
},
["Campana divina del instructor"] = {
348138,
348139,
367896,
},
["[DNT] Leap Of Faith Cooldown Reset"] = {
348142,
},
["Jeremy's Scene With Text"] = {
348144,
},
["Arrancar"] = {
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
["Anciano errante"] = {
348162,
},
["Tiempo apaciguado"] = {
348173,
348174,
348695,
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
["Valor durmiente"] = {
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
["Condensador de ira"] = {
348249,
},
["Grid Init"] = {
348253,
},
["On Spikes"] = {
348256,
348257,
},
["Spike Floor Precast Anim"] = {
348258,
},
["Spike Floor Cast Anim"] = {
348259,
},
["Activar Acechadores de púa"] = {
348260,
},
["[DNT] Leap Into Battle"] = {
348269,
},
["Aniquilación personalizada"] = {
348273,
348384,
},
["Purgar poderes"] = {
348287,
348288,
},
["Poder de las Fauces"] = {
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
["Ataque de forestal"] = {
348299,
},
["Ola de trampas con púas"] = {
348301,
},
["[DNT] Drumset EAB"] = {
348308,
},
["Spike Pattern 01: Alternating Checkboard"] = {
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
["Anulación de lluvia"] = {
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
["Spike Pattern 02: Collapsing Square"] = {
348351,
},
["[DNT] Spike Balls Area Trigger"] = {
348354,
},
["Piso de celda de contención"] = {
348358,
},
["Mirror Teleport"] = {
348362,
},
["Bola con pinchos"] = {
348363,
350806,
350872,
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
["Rayo de amplificación: Defensa"] = {
348379,
348380,
},
["Misiles de Matriz de defensa"] = {
348381,
348382,
348383,
},
["Parapinchos"] = {
348390,
},
["Soul Shard Cosmetic"] = {
348395,
362421,
},
["Azerite Aura Removal"] = {
348396,
},
["[DNT] Check Stage Positions"] = {
348397,
359438,
},
["[DNT] Exit Instance"] = {
348404,
348405,
},
["Llave de los Ojos"] = {
348408,
},
["Creación legendaria"] = {
348409,
},
["Recuerdo de N'zoth"] = {
348416,
},
["Gemido perforador"] = {
348428,
445207,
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
["Código de anulación: Helvete"] = {
348437,
},
["[DNT] Security Panel Trigger"] = {
348438,
},
["Código de anulación: Lys"] = {
348447,
},
["Código de anulación: Skog"] = {
348449,
},
["Código de anulación: Fryse"] = {
348450,
},
["Código de anulación: Morke"] = {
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
["Trampa de sujeción ígnea"] = {
348456,
348460,
348461,
359261,
359487,
},
["Salto de taquiones por izquierda"] = {
348457,
},
["Salto de taquiones por derecha"] = {
348458,
},
["Mina de almas"] = {
348462,
359110,
359111,
},
["Erupción de sujeción ígnea"] = {
348463,
356870,
},
["Capa de Ve'nari persistente"] = {
348464,
348466,
},
["Escudo sagrado"] = {
348467,
367574,
433380,
433436,
433472,
433473,
433474,
434120,
435190,
435196,
435199,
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
["Agarre tormentoso"] = {
348474,
350144,
350145,
350151,
},
["Infierno de pinchos"] = {
348475,
},
["Falla de reanimación espectrofásica"] = {
348478,
},
["Reemplazo de animación inmóvil"] = {
348480,
},
["Cabeza de hacha dentada"] = {
348482,
},
["Medallón sin lustre"] = {
348483,
348484,
348485,
},
["Municiones fulminantes"] = {
348497,
},
["Lanzando barril de pólvora"] = {
348499,
348500,
348705,
},
["Lanzamiento de barril de pólvora"] = {
348501,
348502,
},
["Sello de venganza"] = {
348506,
348507,
},
["Martillo reverberante"] = {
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
["Sanguijuela atiborrada de sangre"] = {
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
["Teletransporte: La Destrucción Necrótica"] = {
348529,
},
["Teletransporte: Plaga Abrumadora"] = {
348531,
},
["Teletransporte: Nieblas de Tirna Scithe"] = {
348533,
},
["Teletransporte: Torres de Ascensión"] = {
348535,
},
["Teletransporte: Teatro del Dolor"] = {
348536,
},
["Teletransporte: El Otro Lado"] = {
348537,
},
["Teletransporte: Profundidades Sanguíneas"] = {
348538,
},
["Elixir de vida renovador"] = {
348541,
348542,
348543,
},
["[DNT] Titan Console Display"] = {
348544,
},
["Orbe de reposición"] = {
348545,
348546,
348548,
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
["Pericop"] = {
348561,
},
["[DNT] Note Stacks"] = {
348563,
},
["Lanzar bebida"] = {
348566,
},
["En onda"] = {
348567,
350319,
},
["Interludio infinito"] = {
348568,
},
["Machaque de almas"] = {
348578,
348579,
},
["Activar púas"] = {
348583,
},
["Encantamiento en masa"] = {
348584,
},
["Kill Credit: Soulbind with Dreamweaver"] = {
348589,
},
["Kill Credit: Soulbind with Korayn"] = {
348590,
},
["Spike Pattern Intermediary"] = {
348598,
355110,
355527,
355531,
355532,
359193,
},
["Salto enano"] = {
348601,
},
["Ánima podrida"] = {
348603,
348743,
},
["Columna de relámpagos"] = {
348609,
348610,
},
["Impacto de Tierras del Interior"] = {
348611,
348612,
348613,
},
["Martillo búmeran"] = {
348614,
348615,
348616,
348657,
348658,
348659,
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
["Detección de estigia"] = {
348628,
},
["Evocación oscura"] = {
348629,
352530,
354162,
355124,
355125,
355449,
},
["Visual (DNT)"] = {
348630,
},
["Succionar estigia"] = {
348633,
348713,
348714,
},
["GGO - Test Spell - Shield"] = {
348637,
},
["Regreso de los Malditos"] = {
348638,
},
["Broker Curator Teleport Impact [DNT]"] = {
348641,
},
["Oscuridad machacante"] = {
348648,
348649,
348650,
1246584,
1246730,
},
["Dark Evocation Cosmetic"] = {
348651,
357954,
},
["Recolección de fragmento de alma"] = {
348652,
348653,
},
["Salto a pedestal"] = {
348664,
},
["Intermission Spike Trap On Enter (DEPRECATED)"] = {
348665,
},
["Test Spewl"] = {
348715,
},
["Soul Ignition (Test)"] = {
348718,
},
["[DNT] Ride Strafe Vehicle"] = {
348719,
349020,
},
["[DNT] Cancel Tribute Tracking Aura"] = {
348720,
},
["Disparo letal"] = {
348726,
1297621,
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
["Push Torment Chamber: Thrall"] = {
348732,
},
["Broker Curator MoveForce Reduction [DNT]"] = {
348741,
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
359107,
},
["Análisis de amenaza"] = {
348784,
},
["Entrar a la Filacteria"] = {
348785,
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
["Protocerrojo cantárico"] = {
348792,
365840,
366107,
},
["Salir de la Filacteria"] = {
348794,
351923,
351924,
352194,
354591,
},
["Granizo oscuro"] = {
348797,
348798,
},
["Escudo oscuro estigio"] = {
348805,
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
["Sleep Fishing"] = {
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
["Rifle con mira extrema: acercar"] = {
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
["Quitina de desolación"] = {
348904,
},
["Construction Finished [DNT]"] = {
348906,
},
["Semilla silvestre etérea"] = {
348908,
348909,
},
["Semilla silvestre frígida"] = {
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
["Rifle con mira extrema: alejar"] = {
348936,
348946,
},
["Extreme Scope Rifle (Visual Effect)"] = {
348954,
},
["Intro Phase 1 Conversation"] = {
348960,
},
["Granada fragmentocadena"] = {
348963,
},
["Nido de Hiladora de Vil"] = {
348964,
},
["Explosión fragmentocadena"] = {
348965,
348966,
348967,
348968,
},
["Immune"] = {
348970,
},
["Niebla premonitoria"] = {
348971,
},
["Teletransporte a Salones de Expiación -> SUR"] = {
348975,
},
["Teletransporte a Salones de Expiación -> NORTE"] = {
348976,
},
["Looted Antonement Crypt Key [DNT]"] = {
348982,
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
["Confirm [DNT]"] = {
348991,
348993,
348994,
348995,
348996,
348997,
348998,
348999,
349000,
349001,
358681,
},
["Confirmation Check [DNT]"] = {
348992,
349002,
349003,
349005,
349006,
349007,
349008,
349009,
349010,
349011,
359566,
},
["[DNT] Energy Timer"] = {
349004,
},
["Ofertar"] = {
349015,
},
["[DNT] Vehicle Check"] = {
349016,
349018,
},
["Botón para ofertar"] = {
349017,
},
["Botón de cancelar oferta"] = {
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
["Mirada mortal titánica"] = {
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
["Construction Site Hauler"] = {
349044,
},
["Controller: Gathering [DNT]"] = {
349045,
},
["Suelo gélido"] = {
349050,
349053,
349139,
349150,
1236214,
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
["Granada nulificadora"] = {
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
["Radiancia orbital"] = {
349101,
},
["Eco de las Tierras de las Sombras"] = {
349102,
},
["Danza de la gallina"] = {
349103,
349633,
},
["Vuelta poderosa"] = {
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
["Arrepentirse"] = {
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
["Descenso de dragón mecánico"] = {
349128,
349227,
349491,
},
["Ascenso de dragón mecánico"] = {
349129,
349224,
349489,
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
["Séquito de Lord Renard"] = {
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
["Bendición sanguínea"] = {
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
["Arrojar corcesca"] = {
349270,
},
["Corcesca lista"] = {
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
["Gancho de Silbaviento"] = {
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
["Gancho de corriente aérea"] = {
349315,
},
["¡Bigotizar!"] = {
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
["Construction Site Guard"] = {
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
["Campanada potenciadora"] = {
349396,
349453,
},
["Potenciador de viaje de negociante"] = {
349397,
},
["Transformación de corrupción"] = {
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
["Entrenando a Salandria"] = {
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
["Festín de gula"] = {
349496,
349498,
349628,
349629,
350013,
},
["Bala de viento"] = {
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
["Construction Site Exterminator"] = {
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
["Pisotón de peste"] = {
349527,
349528,
},
["Cancel turalyon Moustache override [DNT]"] = {
349529,
},
["Expulsión de pestes"] = {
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
["Sostener escáner"] = {
349552,
},
["[DNT] Brew 2"] = {
349554,
},
["[DNT] Brew 3"] = {
349555,
},
["Propulsores del dragón mecánico"] = {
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
["Cargador de montura"] = {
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
["Consumo de gula"] = {
349637,
},
["Sujeción de hambruna"] = {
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
["[DNT] Trumpet EAB"] = {
349788,
},
["Deslizamiento trompetero"] = {
349789,
},
["Informe de valoración"] = {
349793,
},
["GGO - Test - Line Attack"] = {
349795,
},
["Gran consumo"] = {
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
["Test Item Creation"] = {
349812,
},
["Parte de centurión"] = {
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
["Acechaguerras feroz"] = {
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
["Summoned Necrotic Bulwark - Abandon Vehicle"] = {
349848,
},
["Invocar IU de baluarte necrótico"] = {
349851,
},
["Floración de ánima"] = {
349852,
350417,
350430,
350432,
350434,
},
["Ascensión forzada"] = {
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
["Detector de estigia"] = {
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
["Cono de Dolor A"] = {
349879,
},
["Cono de Dolor B"] = {
349880,
},
["Cono de Dolor C"] = {
349881,
},
["Cono de Dolor D"] = {
349882,
},
["[DNT] Rampart Loc 3"] = {
349883,
},
["Selector de cono de Dolor"] = {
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
["Radiancia sagrada"] = {
349923,
349929,
424431,
424432,
1259212,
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
["Play IGC: Bastion"] = {
349936,
349937,
349946,
},
["Libélula escurridiza ámbar"] = {
349943,
},
["Horquilla de torio"] = {
349944,
349996,
},
["Cancel Aura - Bastion"] = {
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
["Terminan la Batalla de Ardenweald"] = {
349960,
359263,
},
["Salir de la Batalla de Ardenweald"] = {
349961,
},
["Entrar a la Batalla de Ardenweald"] = {
349973,
351736,
},
["Disparo del Zerekriss"] = {
349975,
349990,
350014,
350130,
357186,
},
["Cadenas de arrastre"] = {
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
["Erupciones de tormento"] = {
349985,
352933,
},
["Protocolo de ventilación"] = {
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
["Enemy Modifier 1"] = {
349994,
},
["Enemy Modifier 2"] = {
349995,
},
["Neblina densa"] = {
349998,
},
["Saeta de hielo"] = {
350002,
},
["Gloria de Bastión del Cielo"] = {
350005,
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
["Cola para Salas de Contención"] = {
350042,
},
["Cola para Descenso Carmesí"] = {
350043,
},
["Cola para Corazón de la Corrupción"] = {
350044,
},
["Ánima corrosiva"] = {
350045,
},
["Cola para Defensa de Dazar'alor"] = {
350046,
},
["Cola para El pacto de la muerte"] = {
350047,
},
["Cola para Victoria o muerte"] = {
350048,
},
["Cola para Asedio de Dazar'alor"] = {
350049,
},
["Cola para La caída del imperio"] = {
350050,
},
["Cola para Poderío de la Alianza"] = {
350051,
},
["Cola para Crisol de Tormentas"] = {
350052,
},
["Cola para La Gran Recepción"] = {
350053,
},
["Cola para Profundidades de los Devotos"] = {
350054,
},
["Cola para El Círculo de las Estrellas"] = {
350055,
},
["Cola para Visión del Destino"] = {
350056,
},
["Cola para Salones de la Devoción"] = {
350057,
},
["Cola para Don de la Carne"] = {
350058,
},
["Cola para El Despertar del Sueño"] = {
350059,
},
["Escombros antiguos"] = {
350060,
350061,
350063,
},
["Espada de los Marvilis"] = {
350065,
},
["Garra de malicia"] = {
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
["Ataque descendente de Aradne"] = {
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
["Torbellino de aniquilación"] = {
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
["Réquiem penoso de Brynja"] = {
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
["Zona de aflicción"] = {
350112,
350152,
},
["[NYI] Hot Streak"] = {
350113,
350115,
},
["Disolución de aparición necrótica"] = {
350114,
1296477,
1312046,
},
["Asesino de faucerratas"] = {
350116,
350590,
},
["Alma de una arconte"] = {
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
["Phantástico"] = {
350127,
},
["Poder phantástico"] = {
350128,
},
["Técnica oscura"] = {
350129,
350131,
350133,
},
["Estandarte plantado"] = {
350139,
1277188,
},
["Sello de ánima del vacío"] = {
350140,
},
["Ánima del vacío"] = {
350141,
350142,
358930,
},
["Defiende el punto"] = {
350153,
362482,
},
["Égida radiante de Annhylde"] = {
350154,
350155,
350157,
350158,
355592,
355594,
},
["Defiende la ubicación"] = {
350156,
350194,
},
["Invocar el carruaje del príncipe"] = {
350160,
},
["Carruaje del príncipe"] = {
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
["Torghast XP Display [DNT]"] = {
350170,
},
["Phantasma robado"] = {
350177,
350257,
},
["Impacto poderoso de Daschla"] = {
350179,
350183,
350184,
350185,
},
["Devolución de phantasma"] = {
350182,
350266,
359341,
},
["Entrando a un recuerdo"] = {
350186,
350187,
350192,
},
["Phantasma inestable"] = {
350188,
},
["Barra de energía de Tormento"] = {
350189,
},
["Invocar: Ladrón de phantasma"] = {
350190,
350420,
},
["Golpe interminable"] = {
350202,
350205,
},
["Flecha personal"] = {
350203,
},
["Sucesión de tajos"] = {
350206,
358644,
},
["Fijación rencorosa"] = {
350209,
},
["Previsualización de cono de Dolor"] = {
350210,
350214,
350215,
350216,
},
["Misil de previsualización de cono de Dolor"] = {
350211,
},
["Vinculación de runas"] = {
350212,
350213,
},
["Caparamagma"] = {
350219,
},
["Babosa de magma líquido caliente"] = {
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
["Zone Missile Into Sky"] = {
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
["Previsualización de cono de Eco de dolor"] = {
350244,
350245,
350246,
},
["Espiral Tesla agotada"] = {
350248,
},
["Removedor de runas"] = {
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
["Núcleo elemental puro"] = {
350252,
350262,
350263,
},
["Gané"] = {
350254,
},
["Ritual de los ahogados"] = {
350261,
},
["Cancelar acumulaciones"] = {
350264,
350265,
},
["Resguardo de encantador"] = {
350267,
350269,
},
["Transformación en jurafauces"] = {
350268,
},
["Phylactery Exclusion Target"] = {
350272,
},
["Glacial Spike Near Death Cosmetic"] = {
350273,
},
["Invocar sabueso sombrío feral"] = {
350274,
},
["Sabueso sombrío feral"] = {
350275,
},
["Carcasa blindada"] = {
350276,
},
["Conversión jurainfierno"] = {
350279,
},
["Confirmación permanente"] = {
350282,
},
["Impacto estremecedor"] = {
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
["Masa amorfa"] = {
350342,
350343,
357154,
},
["Cancel Vehicle Aura"] = {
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
["Rechazo reverberante"] = {
350385,
350462,
352752,
352753,
},
["Procesión afligida"] = {
350388,
350390,
},
["Explosión de fragmentación"] = {
350389,
350391,
350492,
},
["Indetectable"] = {
350395,
},
["Fabricación con estigia"] = {
350398,
},
["Barra de estigia"] = {
350399,
},
["Vinculando"] = {
350400,
},
["Traducida"] = {
350405,
350406,
},
["Reproducir RTC"] = {
350410,
},
["Grito Infernal"] = {
350411,
350797,
350798,
351946,
357776,
},
["Verificación de energía"] = {
350412,
364918,
},
["[DNT] Eye Ping"] = {
350414,
},
["Cabalgada abisal: Aura de guardián caballito de mar abisal"] = {
350416,
},
["Fase de yunque"] = {
350418,
},
["Hoja de ruina"] = {
350422,
350448,
},
["Invocar faucerratas"] = {
350428,
350431,
},
["Búsqueda del huevo de Theotar"] = {
350429,
},
["Egg 1: Quest Complete [DNT]"] = {
350435,
},
["Find Huln Credit [DNT]"] = {
350436,
},
["Conexión fallida"] = {
350438,
350538,
1287587,
1292858,
},
["Egg 2: Quest Complete [DNT]"] = {
350439,
},
["Vinculado"] = {
350440,
},
["Bonificación de tiempo"] = {
350441,
},
["Egg 3: Quest Complete [DNT]"] = {
350442,
},
["Egg 4: Quest Complete [DNT]"] = {
350443,
},
["Amplificación ofensiva"] = {
350444,
350445,
},
["Cancel 350445"] = {
350446,
},
["Refracción de energía: Defensa"] = {
350450,
350513,
},
["Diplomacia pascual"] = {
350451,
},
["Lentes perforadores"] = {
350453,
350803,
358526,
},
["Conmoción traumática"] = {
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
["Llamado de las Val'kyr"] = {
350467,
350744,
351288,
351301,
351304,
355597,
355713,
},
["End Ritual [DNT]"] = {
350471,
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
["Maw Channeling"] = {
350480,
350696,
},
["Vinculación de esencias"] = {
350482,
350483,
350486,
},
["[DNT] Ride Drum Vehicle"] = {
350484,
},
["Reclamar puntaje"] = {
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
["Impacto necrótico"] = {
350508,
350509,
350510,
},
["[DNT] Empower Soul"] = {
350512,
},
["Paso doble"] = {
350517,
358974,
431874,
460688,
1240213,
1240214,
},
["Tormento implacable"] = {
350518,
350520,
},
["Señor del terror infiltrado"] = {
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
["Regreso al frente"] = {
350535,
},
["Fragmentos de destino"] = {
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
["Preparen la necrópolis"] = {
350547,
},
["Golpe de gracia de alma en pena"] = {
350552,
},
["Esquirla del destino"] = {
350553,
350555,
357159,
},
["Llamado de eternidad"] = {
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
["Invocación incorpórea"] = {
350571,
},
["Necesita aseo"] = {
350573,
},
["Sostener cubo de agua"] = {
350574,
},
["Préstamo de huesos"] = {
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
["Quest Complete: Daily"] = {
350595,
359319,
},
["Invocar: Alaflagelada"] = {
350599,
350600,
},
["Speak with Vashj Credit [DNT]"] = {
350601,
},
["Ping Flayedwing"] = {
350602,
},
["Jaula ardiente"] = {
350603,
},
["Letargo sin esperanza"] = {
350604,
350606,
},
["Poderío de los Lobo Gélido"] = {
350607,
},
["¡Descubrir al señor del terror!"] = {
350609,
},
["Ping to Start RP [dnt]"] = {
350611,
},
["Cancelar Invocación: Alaflagelada"] = {
350612,
},
["Invocar jurafauces"] = {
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
["Theotar - Holidays [DNT]"] = {
350628,
},
["Nova de agonía"] = {
350629,
},
["Brincar de alegría"] = {
350630,
},
["Aura de Nova de agonía"] = {
350632,
},
["Choice: Parasol [DNT]"] = {
350633,
},
["Té motivador de Theotar"] = {
350634,
},
["Choice: Why [DNT]"] = {
350635,
},
["Dredger Juggle Torch [DNT]"] = {
350638,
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
["Marca del tormento"] = {
350647,
350648,
350736,
353746,
354293,
},
["Rebeldía"] = {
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
["Barra de energía de fantasma del dolor"] = {
350659,
},
["Próximo piso"] = {
350660,
},
["Responsabilidades de reposición"] = {
350667,
},
["Aura de rencor"] = {
350671,
350672,
354439,
354440,
354441,
354475,
354535,
354632,
},
["Verificación de 100 de energía de fantasma del dolor"] = {
350673,
},
["Spawn Visual Spell"] = {
350677,
},
["Grupo de caza del señor del terror"] = {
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
["Estado de fuga"] = {
350706,
350770,
350948,
351958,
},
["[DNT] Credit: Rare Relic Analyzed"] = {
350707,
},
["Begin Archivist Stage 2 Quests"] = {
350709,
},
["Corrupción perezosa"] = {
350713,
351835,
},
["Enviado diplomático"] = {
350714,
},
["Montura babosa"] = {
350715,
350716,
350718,
},
["Kevin"] = {
350719,
351050,
},
["Heraldo ígneo de Theotar"] = {
350722,
},
["Bilis ascendente"] = {
350723,
350724,
},
["Montando la baba"] = {
350725,
350728,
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
["Vuela a Bastión del Cielo"] = {
350751,
},
["Ping Passenger"] = {
350753,
},
["Attendant Wounded Visual (DNT)"] = {
350757,
350955,
350956,
351154,
},
["Mirada devastadora"] = {
350763,
350764,
351189,
351413,
351421,
},
["Fuerza de los Malditos"] = {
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
["Drenar val'kyr"] = {
350771,
},
["Send Event: Draka Leaves Loc 1 [DNT]"] = {
350774,
351046,
},
["¡Expulsada!"] = {
350775,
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
["Miseria del Carcelero"] = {
350808,
350809,
352559,
355756,
},
["Propagación de miseria"] = {
350816,
351827,
355753,
355754,
},
["Botín bonificado: Esencia oscurecedora"] = {
350818,
},
["Waygate Scene (DNT)"] = {
350821,
},
["Barrera animática"] = {
350824,
350825,
},
["Eco de eternidad"] = {
350826,
},
["Muerte en cadena"] = {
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
["Rayo desolador"] = {
350846,
350847,
355914,
358610,
},
["Invocar a Winslow Swan"] = {
350848,
350879,
},
["Invocar a Atrapamoscas"] = {
350849,
350883,
},
["Invocar al maestro del hervor Yetch"] = {
350850,
350881,
},
["Río de Almas"] = {
350851,
},
["Invocar a Kearnen, la Espada"] = {
350852,
350859,
},
["Invocar al cortador Fin"] = {
350853,
350886,
},
["Sacudida de hiperluz"] = {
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
["Speed Run"] = {
350855,
},
["Velo de alma en pena"] = {
350857,
},
["9.1 Maw Assault - Maldraxxus - Clean up Champion Quests (MDE)"] = {
350861,
},
["Poderío maldito"] = {
350865,
},
["Desafío: exterminador"] = {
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
["Disolución del Primus"] = {
350890,
},
["[DNT] Conversation Timing Aura"] = {
350891,
},
["Cazando con Khaliiq"] = {
350896,
350897,
},
["Animación"] = {
350898,
387730,
1303334,
},
["Ojo del tallador"] = {
350899,
351414,
},
["Encantamiento de drenaje"] = {
350900,
},
["Explosión de hervor"] = {
350907,
},
["[DNT] Ghost Timing Aura"] = {
350908,
},
["Bálsamo de almas"] = {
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
["Campeona de la muerte"] = {
350918,
350930,
},
["Control de masas"] = {
350919,
350921,
},
["Reliquia progenitora"] = {
350920,
354492,
},
["Grito amenazador"] = {
350922,
},
["Efectos de generación de ladrón"] = {
350925,
},
["Succionar phantasma"] = {
350928,
},
["Resguardo de phantasma"] = {
350931,
},
["Maw Gateway"] = {
350933,
},
["Efecto de engendro"] = {
350934,
},
["Coraza de huesos del despertar"] = {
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
["Bebiendo a montones"] = {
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
["Spike Pattern 03: Four Quadrants"] = {
350965,
},
["Spike Pattern 04: Cross and Inverse"] = {
350966,
},
["Réquiem de terror"] = {
351043,
351044,
},
["Sonido del dolor"] = {
351045,
},
["Ataque desorientador"] = {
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
["Baba atrapante"] = {
351053,
},
["Reubicar reliquias"] = {
351061,
},
["Salir de las gestas"] = {
351065,
},
["Golpe de ventilación"] = {
351070,
},
["Invocar: Taxiwing"] = {
351071,
351072,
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
["[DNT] Teleporter Visual"] = {
351085,
352548,
429341,
},
["Vínculo de reliquia"] = {
351088,
},
["Paciencia fructífera"] = {
351089,
351913,
351914,
351915,
351917,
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
["Cancelar Invocación: Kleia"] = {
351097,
},
["Onda de muerte"] = {
351100,
},
["Phase Transition"] = {
351102,
351104,
},
["Incendiar"] = {
351109,
351110,
},
["Bombardeo de shurikens"] = {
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
["Códice de vigor renovado"] = {
351138,
},
["Spike Pattern 05: Columns Random Direction"] = {
351144,
},
["Atrapar el alma"] = {
351145,
351206,
351209,
351210,
},
["Unión progresiva"] = {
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
["Nueva determinación"] = {
351149,
352916,
352917,
352918,
},
["Invocar brutos"] = {
351150,
},
["[DNT] Impaled by a Spear"] = {
351151,
},
["Ping Kleia"] = {
351152,
352864,
},
["[DNT] Despawn Escort"] = {
351161,
351162,
},
["Invocar primera criatura"] = {
351164,
},
["Comenzar segunda oleada"] = {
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
["Lanza de corazón fiel"] = {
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
["Armonizando"] = {
351172,
353191,
359128,
364957,
364961,
428540,
447482,
456491,
},
["Bolvar Arrives (DNT)"] = {
351177,
},
["Golpe lacerante"] = {
351178,
351179,
351181,
},
["Herida lacerante"] = {
351180,
},
["Spike Pattern 06: Rows Random Direction"] = {
351186,
},
["Sobrevolar"] = {
351190,
355291,
357302,
357332,
357377,
357379,
358267,
358268,
367909,
372563,
393271,
394784,
430762,
1252440,
},
["[DNT] Deny Aura"] = {
351192,
},
["Relámpago de negociante potenciado"] = {
351196,
},
["Levantar jaulas"] = {
351203,
},
["Fiesta de revelación de Chelra"] = {
351204,
},
["Nal'ragas"] = {
351207,
},
["Chelra Reveal Party Clean-Up"] = {
351208,
},
["¡Enfurecido!"] = {
351211,
351243,
},
["Sufrimiento agonizante"] = {
351215,
351994,
},
["Repetición de Tormento"] = {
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
["Kill Credit - True Heart Spear"] = {
351217,
},
["Odyn Informed Conversation [DNT]"] = {
351224,
},
["Humanoide"] = {
351239,
367996,
368437,
372014,
},
["Aspirante"] = {
351242,
},
["[DNT] Nikolon and Uther are Near"] = {
351246,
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
["Send Event: Move to Hub 2 [DNT]"] = {
351677,
352892,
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
["Llevas provisiones"] = {
351275,
},
["Darkmoon Dance Competition - Play Scene - Pro"] = {
351277,
},
["Darkmoon Dance Competition - Play Scene - Master"] = {
351278,
},
["Fauces"] = {
351279,
352902,
427996,
},
["Draka - Spawn Aura"] = {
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
["Sent Game Event to Spawn Clone"] = {
351294,
},
["Parasol antifauces"] = {
351295,
},
["Ascuas calcinantes"] = {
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
["Escena: aparición de Mal'ganis"] = {
351303,
},
["Salida"] = {
351305,
351406,
351477,
351844,
351945,
352350,
424700,
428108,
459439,
460683,
461052,
1252447,
},
["Vigor maldito"] = {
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
["[DNT] Kill Credit: Anima Collector"] = {
351313,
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
["Encantamiento petronato"] = {
351329,
},
["Invocar a Navrataal"] = {
351331,
},
["[DNT] Fractal Lore (Small)"] = {
351332,
},
["Montar a Navrataal"] = {
351333,
},
["[DNT] Credit: Small Console Activated"] = {
351335,
},
["[DNT] Activate Console: Lore (Small, Random)"] = {
351336,
},
["Reprimir"] = {
351338,
431157,
},
["No hay daño de caída"] = {
351342,
397777,
},
["El sinoescriba revelado"] = {
351344,
},
["Quest Launch - Birds of a Feather [DNT]"] = {
351346,
},
["[DNT] Set Music to One"] = {
351348,
},
["Summon Painphantom"] = {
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
["Partida nueva"] = {
351370,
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
["Marca de los Despiadados"] = {
351378,
},
["Marca de Skoldus"] = {
351379,
},
["Marca de las Cámaras de Fractura"] = {
351382,
},
["Llama renacida"] = {
351385,
},
["Marca de la Fragua de Almas"] = {
351390,
},
["Ping - Everlasting Flame"] = {
351395,
},
["Marca de Mort'regar"] = {
351396,
},
["Marca de la Parte Alta"] = {
351397,
},
["Bastón fragmentado"] = {
351398,
},
["Resentimiento"] = {
351399,
355294,
382428,
388550,
},
["[DNT] Chain Pile Visual"] = {
351400,
},
["¡Agarre!"] = {
351401,
351402,
352474,
352475,
352496,
352531,
354211,
},
["Protocerrojo mezzónico"] = {
351405,
366042,
366106,
},
["Líder de manada truenoespín concedido"] = {
351408,
},
["Actuate Lever on Staff"] = {
351411,
},
["Teleport to Floor"] = {
351418,
},
["Teletransporte a piso"] = {
351428,
352495,
},
["Cosmetic - Attack2HL (Target Parry)"] = {
351443,
},
["Teletransportador de flujo de ánima"] = {
351448,
},
["Réplica de la primera técnica"] = {
351450,
},
["Enfoque letárgico"] = {
351452,
},
["Reiniciar partida"] = {
351453,
351478,
351842,
352349,
},
["Grab [DNT]"] = {
351458,
},
["Maw Dead State (DNT)"] = {
351460,
},
["Juego de casillas"] = {
351461,
},
["[DNT] Dominate"] = {
351463,
365010,
},
["Stunned [DNT]"] = {
351464,
},
["Muy confundido"] = {
351465,
},
["Montar centurión"] = {
351467,
351468,
},
["Aura de las sombras"] = {
351470,
},
["Aura de alma"] = {
351471,
},
["Aura de las Fauces"] = {
351473,
},
["Bendición del alma rauda"] = {
351486,
},
["La esperanza es eterna"] = {
351489,
353192,
},
["17.º aniversario de WoW"] = {
351490,
},
["Iluminar el camino"] = {
351491,
352981,
},
["Explosión de centurión"] = {
351494,
351508,
},
["Señor del terror - Tavian"] = {
351501,
},
["Bubble Spell and Ping Allies"] = {
351515,
},
["Summon Boss Guardian"] = {
351526,
},
["Carga preternatural"] = {
351527,
351531,
351561,
},
["Arrojar rosa"] = {
351529,
},
["Heirmir Summon (DNT)"] = {
351530,
351532,
},
["Bendición del alma resistente"] = {
351534,
},
["Blessing of the Vengeful Soul [DEPRECATED]"] = {
351549,
},
["Golpes menguantes"] = {
351550,
},
["Tiro a distancia de ánima"] = {
351553,
351622,
},
["Pulsar el botón"] = {
351558,
},
["Credit - Odyn Informed [DNT]"] = {
351560,
},
["[DNT] Entered Room"] = {
351563,
353838,
},
["Bastón fragmentado 2"] = {
351566,
},
["Bastón fragmentado 3"] = {
351568,
},
["¡Intentarlo todo!"] = {
351569,
},
["Truco de Baya Lunar"] = {
351572,
351688,
351848,
352729,
353364,
},
["Señora del terror - Solivane"] = {
351573,
},
["Señora del terror - Nadras"] = {
351574,
},
["Previsualización de Repetición de Tormento"] = {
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
["[DNT] Interact Anima Fissure - Effects"] = {
351619,
},
["Forma dracthyr"] = {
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
["Chilled Damage OR Damage against Frozen Targets"] = {
351635,
},
["Esferilombriz de amatista perfecta"] = {
351636,
},
["[DNT] Generic Arbiter Vision Shader"] = {
351638,
},
["Soltar bienes"] = {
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
352824,
},
["Sonar la campana"] = {
351674,
},
["Teletransportación de campana"] = {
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
["Teletransporte: Espejo 1A"] = {
351695,
},
["Mercader"] = {
351704,
352124,
},
["Heal Self Max (DNT)"] = {
351705,
430004,
},
["[DNT] Summon Bell Loc A"] = {
351707,
},
["Porta un alma"] = {
351708,
},
["Teletransporte: Espejo 1B"] = {
351709,
},
["[DNT] Summon Bell Loc B"] = {
351710,
},
["[DNT] Summon Bell Loc C"] = {
351711,
},
["Teletransporte: Espejo 2A"] = {
351712,
},
["Teletransporte: Espejo 2B"] = {
351713,
},
["Teletransporte: Espejo 3B"] = {
351714,
},
["Teletransporte: Espejo 4B"] = {
351715,
},
["Teletransporte: Espejo 3A"] = {
351716,
},
["Leaving Scholar's Den (DNT)"] = {
351718,
},
["Teletransporte: Espejo 4A"] = {
351720,
},
["Reforzado: Imparable"] = {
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
["Summon: Anima Wyrm"] = {
351737,
351739,
},
["Gladiador de torre"] = {
351738,
},
["Rotación de hechizos de negociante potenciado"] = {
351740,
},
["Cancel Summon: Anima Wyrm"] = {
351741,
},
["[DNT] Message to Player"] = {
351742,
355397,
355878,
},
["Recámara de la Árbitra"] = {
351743,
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
["La vida es un aperitivo"] = {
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
["Recuerdo de la fiesta"] = {
351750,
401048,
401049,
},
["Maldición de restos de alma"] = {
351753,
},
["Localizador matriz"] = {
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
["Marea profunda"] = {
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
["Protocolo amortiguador"] = {
351792,
},
["Visión clara"] = {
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
},
["Reproducir EeTR: Muerte de jefe de las Fauces"] = {
351819,
},
["End RTC: Maw Boss Death [DNT]"] = {
351820,
},
["Boss Dead [DNT]"] = {
351823,
},
["Acumulador de ánima"] = {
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
["Agrupamiento"] = {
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
["Cosmetic - Alpha State 0% (while Dead) (MDE)"] = {
351858,
},
["Portal de salida de la Filacteria"] = {
351860,
},
["Choque pétreo"] = {
351862,
357136,
357137,
357138,
357139,
},
["No te muevas"] = {
351865,
},
["Brebajes caóticos"] = {
351866,
},
["Púas de hierro"] = {
351867,
351872,
},
["Ola fantasmal"] = {
351869,
351870,
352271,
354070,
359134,
},
["Golpes absorbentes"] = {
351871,
382258,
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
["Furia rastreadora"] = {
351881,
352005,
},
["Reclutando"] = {
351895,
351905,
},
["Prisa temporal"] = {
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
["Limpieza de Brebajes caóticos"] = {
351898,
},
["Pollo de río de almas"] = {
351899,
352919,
353996,
},
["Invocar a Gatamados"] = {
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
["Enter the Phylactery"] = {
351908,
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
["Heraldo del dolor"] = {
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
["¡Tubín al rescate!"] = {
351935,
},
["Summon: Gubbins [DNT]"] = {
351940,
},
["Reiniciar el juego"] = {
351942,
},
["[DNT] In Market Tracking Aura"] = {
351943,
},
["Rompecabezas deslizante"] = {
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
["Maza recargada"] = {
351959,
},
["Maza estática"] = {
351961,
358919,
},
["Primus Beam (DNT)"] = {
351963,
},
["Ritual de la Corte de Cosechadores"] = {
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
["Realineamiento del destino"] = {
351969,
353428,
357739,
},
["Bloodlet Tracker - Girs"] = {
351970,
},
["Sangre de la manada"] = {
351977,
},
["Bloodlet Tracker - Frekki"] = {
351980,
},
["Bloodlet Tracker - Hrodvetni"] = {
351981,
},
["Bloodlet Tracker - Vargir"] = {
351982,
},
["Bloodlet Tracker - Vanargun"] = {
351983,
},
["Credenciales fraudulentas"] = {
351986,
351987,
},
["Disparo de ancla"] = {
351995,
352345,
},
["Servir té"] = {
351996,
},
["Té del ascendiente de Theotar"] = {
351997,
},
["Fisura de las sombras"] = {
351998,
352000,
352002,
355067,
355136,
464507,
464508,
464512,
464513,
},
["Medallón de ira"] = {
351999,
356125,
357453,
358534,
},
["[DNT] Client B - Zovaal's Cauldron"] = {
352001,
},
["Invocar restos A"] = {
352006,
352007,
352008,
},
["Invocar restos B"] = {
352009,
352010,
},
["Invocar restos C"] = {
352011,
},
["Invocar restos D"] = {
352012,
},
["Angustiado"] = {
352014,
1250739,
},
["Seamless Transfer to Scenario (DNT)"] = {
352015,
},
["Atormentador de almas"] = {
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
["Salto a pedestal - Fin"] = {
352024,
},
["Magia retorcida"] = {
352027,
352033,
363239,
},
["Cosmetic - Fireball Always misses"] = {
352050,
},
["Subidón necrótico"] = {
352051,
362778,
394698,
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
["Push Cash"] = {
352058,
},
["Cloud Visual (DNT)"] = {
352064,
},
["Comandar soldado"] = {
352068,
352078,
1221759,
1221761,
1221789,
},
["Cancel Active Energy Core Trigger Player"] = {
352071,
},
["Telar de los destinos"] = {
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
["Subir por elevador"] = {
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
["Pústulas temblorosas"] = {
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
["Potenciamiento de Torghast"] = {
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
["Resurrección masiva"] = {
352112,
},
["Libre de tormento"] = {
352113,
352114,
},
["Disfraz precario"] = {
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
["Ópalo opaco"] = {
352125,
},
["Tela deshilachada"] = {
352127,
},
["Pan duro"] = {
352128,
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
["Llanto de alma en pena"] = {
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
["Ventilación de aire"] = {
352157,
352982,
},
["Vuelo en las Tierras de las Sombras"] = {
352177,
},
["[DNT] Wrapper Phase 2"] = {
352178,
},
["Cosmetic - Sit and Chug (DNT)"] = {
352179,
},
["Núcleo llamaforjado"] = {
352181,
},
["Espectrómetro brillalma"] = {
352186,
352938,
352939,
352940,
358379,
},
["Modernización reactiva"] = {
352187,
352789,
352790,
352791,
352792,
},
["Acelerador de ánima efusivo"] = {
352188,
353248,
353349,
360277,
},
["Dentro de filacteria"] = {
352191,
},
["[DNT] Teleport to Spires of Ascension"] = {
352193,
},
["Recoger fragmento de alma"] = {
352196,
},
["Portal from Skyhold to Oribos (DNT)"] = {
352197,
},
["[DNT] Cancel Dummy Aura"] = {
352200,
},
["Bolsa llenísima"] = {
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
["Mezcla siniestra"] = {
352214,
352216,
352220,
352238,
352257,
352258,
352269,
355155,
},
["Gritos de los atormentados"] = {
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
["Pisotón tortuoso"] = {
352223,
358328,
},
["Salir de gesta del Primus"] = {
352224,
},
["Postura de guardián"] = {
352226,
},
["Los nathrezim - AlAbandonar"] = {
352227,
},
["Carretilla de té"] = {
352228,
352294,
},
["Fatalidad volátil"] = {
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
["Desenfrenado"] = {
352263,
352844,
352854,
1262743,
1262744,
},
["Sanación de primera clase"] = {
352270,
352273,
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
["Corazón noble"] = {
352280,
},
["Bind Val'kyr to Ilskahorn (DNT)"] = {
352281,
},
["Mente audaz"] = {
352282,
},
["Parasol de batalla de Gubín"] = {
352285,
},
["Surprised [dnt]"] = {
352286,
},
["Ping Gubbins [DNT]"] = {
352287,
},
["Llamado de Chufa"] = {
352289,
},
["Prueba de sabor"] = {
352295,
},
["Interact (Summon Temel) [DNT]"] = {
352297,
},
["La misión de Temel"] = {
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
["Eslabones de Bahmet"] = {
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
["Llamas de la Forja de almas"] = {
352327,
352331,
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
["Descarga valerosa"] = {
352347,
},
["Embate de los condenados"] = {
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
["Missile: Ground [DNT]"] = {
352359,
},
["Presencia de la Fragua de Almas"] = {
352360,
},
["Ataque y bombardeo"] = {
352361,
},
["Presencia de los Despiadados"] = {
352364,
},
["Piel de piedra regenerativa"] = {
352365,
352802,
},
["Pasos veloces"] = {
352366,
354050,
354051,
354052,
},
["Forma en fase"] = {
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
["Camino hacia llave escudo"] = {
352369,
352370,
352412,
},
["Defecto fatal"] = {
352373,
354053,
354054,
},
["Unstable Energy Trigger A"] = {
352376,
},
["Presencia de los Mort'regar"] = {
352377,
},
["Remanente: Poderío de la Parte Alta"] = {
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
["Lazo energizante"] = {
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
["Yugo del torturador"] = {
352388,
352425,
},
["Explosiones de falla"] = {
352390,
352393,
355331,
},
["Reunir a los agentes de vigilancia"] = {
352391,
},
["Remanente: Calor almaforjado"] = {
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
["Copy"] = {
352399,
},
["Clone Me!"] = {
352402,
},
["Preservación pecaminosa"] = {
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
["Presencia bélica"] = {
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
["Luto"] = {
352426,
393984,
},
["Kill Credit: Poison Enemy [DNT]"] = {
352428,
},
["Elemental postal miniatura en un sobre"] = {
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
["Lanzamiento casual"] = {
352440,
},
["Partepiernas de los Cazadores salvajes"] = {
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
["Regalo personalizado de bienvenida de Baya Lunar"] = {
352460,
352642,
},
["Regalo de bienvenida de Baya Lunar"] = {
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
["Convocatoria del sobreviviente"] = {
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
["Winter Queen's Blessing - Summon Creature"] = {
352510,
},
["Furia de Kevin"] = {
352520,
352528,
352533,
352534,
},
["[DNT] Cosmetic Venthyr Faked Attack"] = {
352529,
},
["Kevin's Wrath Absorb"] = {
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
["Crecimiento de Maloliente"] = {
352541,
},
["Totalmente crecido"] = {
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
["Broche de oro"] = {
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
["Invocar Kah-Rev"] = {
352587,
},
["Ruina eterna"] = {
352588,
},
["Fisión"] = {
352589,
1231004,
1231005,
1231194,
},
["Ráfaga de centinela"] = {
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
["Hora de festejar"] = {
352609,
352618,
},
["Hechizante"] = {
352610,
352619,
},
["Vista perfecta"] = {
352612,
},
["Siempre artista"] = {
352613,
352620,
},
["Con lentes"] = {
352614,
352621,
},
["Aspecto genial"] = {
352615,
352622,
},
["Un poco de lectura ligera"] = {
352616,
352623,
},
["Gente genial"] = {
352617,
352624,
},
["Ping Gorm: Eat Me! [DNT]"] = {
352625,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Devorando cadáveres"] = {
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
},
["Misil de tormento C"] = {
352635,
352639,
},
["Misil de tormento D"] = {
352636,
352641,
},
["Ritual Set up Credit [DNT]"] = {
352643,
},
["Ritual ready to Start Credit [DNT]"] = {
352644,
},
["Ayuda en el ritual"] = {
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
["Crecimiento de Burbujas"] = {
352679,
},
["Crecimiento de Raíces"] = {
352680,
},
["Crecimiento de Contaminación"] = {
352681,
},
["Crecimiento de Pegote pegajoso"] = {
352682,
},
["Crecimiento de Sombra"] = {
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
["Carga la hojarruna"] = {
352696,
},
["Boss Spawn Conversation [DNT]"] = {
352701,
},
["Intervención de incidente"] = {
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
["Can oscuro imperecedero"] = {
352742,
},
["Invocar dígitos animados"] = {
352745,
352746,
352750,
352751,
352758,
352759,
},
["Ascua almaforjada"] = {
352748,
352755,
352767,
354557,
358540,
},
["Manos extras"] = {
352760,
352761,
1255591,
},
["Ascua explosiva"] = {
352768,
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
["Crepitación"] = {
352780,
390302,
411568,
411569,
},
["Sueños astutos"] = {
352782,
353472,
},
["Morador de sueños"] = {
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
["Calmado"] = {
352794,
},
["Maw Blast (DNT)"] = {
352797,
352801,
},
["Salir de la falla"] = {
352798,
355691,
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
["Estratagema de los Cazadores salvajes"] = {
352805,
353254,
353286,
353793,
},
["Exaltación de los Cazadores"] = {
352806,
353203,
},
["Enfoque de ánima"] = {
352807,
},
["Se acabó el tiempo"] = {
352808,
1223994,
1245304,
1247003,
},
["Vínculos de hermandad"] = {
352810,
},
["Spectral Attendant [DNT]"] = {
352815,
},
["[DNT] Grant Keystone"] = {
352816,
},
["Truco de Baya Lunar: Encoger"] = {
352817,
},
["Truco de Baya Lunar: Agrandar"] = {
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
["Cargando a Botones"] = {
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
},
["Estrella"] = {
352840,
},
["Sombra en maduración"] = {
352841,
},
["Encarcelar almas"] = {
352847,
352850,
},
["Explosión de ahogamiento"] = {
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
["Nuevamente unidos"] = {
352859,
},
["Botones"] = {
352860,
},
["Recompensa de Rival desencadenado"] = {
352862,
355026,
355033,
355036,
355040,
},
["Recompensa de Combatiente desencadenado"] = {
352863,
355028,
355034,
355037,
355042,
},
["Recompensa de Contendiente desencadenado"] = {
352866,
355025,
355031,
355035,
355038,
},
["Recompensa de Gladiador desencadenado"] = {
352867,
},
["Mordedura descomunal"] = {
352868,
},
["Recompensa de Duelista desencadenado"] = {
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
["Piso 2"] = {
352895,
},
["Piso 3"] = {
352896,
},
["Piso 4"] = {
352897,
},
["Piso 5."] = {
352898,
},
["Cañón explosivo"] = {
352903,
352906,
352907,
363483,
},
["I Can Drain This Devourer [DNT]"] = {
352904,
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
["Zancacuernos dermacielo"] = {
352926,
},
["Recolectar magma"] = {
352934,
352935,
352945,
},
["Imperturbable"] = {
352937,
352941,
352942,
352943,
352944,
355332,
431885,
1307145,
},
["Autorreabastecimiento"] = {
352946,
352947,
352948,
},
["Buenos reflejos"] = {
352949,
354590,
},
["Trampa de cable navaja"] = {
352953,
},
["Impávido"] = {
352954,
352955,
352956,
352957,
352958,
},
["Armonía con el ánima"] = {
352959,
352960,
},
["Asesino de élites"] = {
352961,
352963,
352964,
},
["Intervención con el destino"] = {
352966,
352967,
352968,
356164,
},
["Saqueador de ánima"] = {
352972,
355374,
355375,
355626,
},
["Héroe del puntaje"] = {
352973,
},
["Nova potenciada"] = {
352975,
358000,
},
["Chapter 3 Notes (DNT)"] = {
352983,
},
["Potenciado por los elementos"] = {
352985,
},
["Eye of the Jailer Personal Phase (DNT)"] = {
352992,
},
["Sombra de Baya Lunar"] = {
352995,
353055,
353056,
},
["Maw Wall [DNT]"] = {
352996,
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
["Blow Ilskahorn [DNT]"] = {
353013,
},
["Mecanismo efectivo"] = {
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
["Summon Hostile"] = {
353031,
},
["Invocar al erudito Roh-Suir"] = {
353034,
},
["Devorador de almas de Gladiador desencadenado"] = {
353036,
},
["Lluvia de estrellas cósmica"] = {
353038,
353062,
360890,
360892,
360893,
360894,
360896,
},
["Torment Missile Garrosh"] = {
353046,
},
["Torment Missile B"] = {
353047,
},
["Torment Missile C"] = {
353048,
},
["Torment Missile D"] = {
353049,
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
["Maintain Summon: Scholar Roh-Suir"] = {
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
["Trampa de navajas"] = {
353067,
353068,
},
["Abusar de los miedosos"] = {
353070,
},
["Cosmic Starfall"] = {
353074,
},
["Quest Tracker Ve'lor"] = {
353078,
},
["Presionar botón"] = {
353088,
467162,
},
["Armado - Ganancia de poder"] = {
353089,
},
["Chocar cabeza"] = {
353092,
},
["Botón listo"] = {
353095,
353558,
},
["Palanca lista"] = {
353096,
353559,
},
["Choque listo"] = {
353097,
},
["Golpe entumecedor"] = {
353100,
413538,
416809,
},
["Devotion Aura"] = {
353101,
},
["Maletazo"] = {
353104,
},
["Mirada vigilante"] = {
353108,
353270,
353441,
1254622,
},
["Credit - Eye of the Jailer Defeated  [DNT]"] = {
353112,
},
["Ride with Danica to Korthia (DNT)"] = {
353113,
},
["Preservar naturaleza"] = {
353114,
362486,
},
["Marea viva"] = {
353115,
},
["Fórmula potenciadora"] = {
353118,
},
["Tanatofobia"] = {
353119,
353121,
355712,
355714,
},
["El destino más oscuro"] = {
353122,
353123,
},
["Execution Order"] = {
353125,
},
["[DNT] Debug all Spikes up"] = {
353126,
355112,
},
["[DNT] Debug all Spikes down"] = {
353127,
},
["Esferarcana"] = {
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
["Explosión constrictora"] = {
353133,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
