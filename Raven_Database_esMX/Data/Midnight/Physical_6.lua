local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Veneno de sangre de gorm"] = {
352302,
},
["[DNT] Inside Boss Death Plane"] = {
352305,
362387,
366747,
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
["Presencia de los Mort'regar"] = {
352377,
},
["Remanente: Poderío de la Parte Alta"] = {
352382,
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
["Remanente: Ecos de Mort'regar"] = {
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
["Remanente: Calor almaforjado"] = {
352398,
353676,
353678,
353679,
353680,
353681,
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
393984,
},
["Kill Credit: Poison Enemy [DNT]"] = {
352428,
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
["Corona de flores de dragador"] = {
352442,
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
["[DNT] Cosmetic Venthyr Faked Attack"] = {
352529,
},
["Kevin's Wrath Absorb"] = {
352532,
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
1231004,
1231005,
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
352651,
443993,
444001,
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
["Escena de revelación de Vashj completada"] = {
352662,
},
["Fuego de centinela"] = {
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
["Boss Spawn Conversation [DNT]"] = {
352701,
},
["Intervención de incidente"] = {
352703,
352754,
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
358540,
},
["Manos extras"] = {
352760,
352761,
1255591,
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
411568,
411569,
},
["Piedra de falla desequilibrada"] = {
352788,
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
["Quest Launch - Focusing the Eye [DNT]"] = {
352804,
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
352906,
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
["Invocar al erudito Roh-Suir"] = {
353034,
},
["Lluvia de estrellas cósmica"] = {
353038,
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
["Preservar naturaleza"] = {
353114,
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
353194,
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
["Bombardeo feérico"] = {
353228,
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
["¡Libro trampa!"] = {
353267,
353268,
353320,
353471,
},
["Blocker Aura: No Watchers [DNT]"] = {
353271,
},
["Prueba de Tal-Galan"] = {
353274,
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
["Bendición de necroseñor"] = {
353287,
},
["Reuniendo poder"] = {
353288,
},
["Falla de sombras"] = {
441806,
441808,
455671,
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
},
["Kill Credit: Treasure"] = {
353380,
360789,
365820,
},
["Quitar guantelete"] = {
353387,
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
},
["Explosión residual"] = {
353396,
353403,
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
["Carga del destino"] = {
353516,
353927,
353928,
},
["Frenesí de la abominación"] = {
353546,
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
["[DNT] Uther Corrupted"] = {
353459,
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
["Enlace de teletransportador de flujo de ánima"] = {
353465,
},
["Regocijo sádico"] = {
353466,
357588,
358095,
},
["Trampa de ácido"] = {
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
["In Darkness [DNT]"] = {
353487,
369760,
369761,
369764,
369766,
},
["Cancelar Cazando con Huln"] = {
353500,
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
["Portal Test (DNT)"] = {
353637,
},
["Mawsworn Missile (DNT)"] = {
353641,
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
["Cazado por la droman Aliothe"] = {
353717,
},
["Extracción sanguínea"] = {
353727,
353734,
353735,
353738,
353739,
353742,
},
["Blocker Aura: No Droman Aura [DNT]"] = {
353722,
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
["Llantos de angustia"] = {
353741,
},
["Oribos Assault (DNT)"] = {
353750,
},
["Carrying Ilskahorn (DNT)"] = {
353755,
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
["Guard At Attention/Ready 2HL"] = {
353797,
},
["Done: Ping Krrprripripkraak [DNT]"] = {
353798,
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
353823,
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
["Reforzado: Reflectante"] = {
353853,
353861,
353869,
363225,
363709,
},
["Challenge Finished (DNT)"] = {
353862,
},
["Announce Challenger (DNT)"] = {
353864,
},
["Blocker: No Kill Credit [DNT]"] = {
353874,
},
["Kill Credit: Help Ally [DNT]"] = {
353876,
},
["Kill Credit: Hinder Enemy [DNT]"] = {
353879,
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
["Rury: Area Trigger [DNT]"] = {
353905,
},
["Rury: Slash [DNT]"] = {
353906,
},
["Rury: Jump Charge [DNT]"] = {
353908,
},
["Rabieta soñolienta de Rury"] = {
353911,
353919,
},
["Torcer el destino"] = {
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
["Reforzado: Órdenes"] = {
353945,
353946,
353947,
363203,
363205,
},
["Ordenado"] = {
353948,
363204,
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
["[DNT] Spawn Portal"] = {
353961,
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
353968,
},
["Estocada valerosa"] = {
353971,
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
["Troops March (DNT)"] = {
354007,
},
["Despojos de Nathria"] = {
354013,
},
["¡Chufa perdió la ca...bellota!"] = {
354022,
354035,
},
["Recuerdos de la fiesta"] = {
354024,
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
362007,
368590,
368881,
369102,
398954,
399792,
406547,
407657,
416099,
425829,
425980,
426007,
426812,
430301,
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
["Llamar la atención"] = {
354120,
},
["Ofrecer alimento"] = {
354121,
},
["Esencia succionada"] = {
354122,
},
["[DNT] Generic Ride"] = {
354126,
},
["Oleada pecaminosa"] = {
383241,
383242,
},
["Invocar Legión Pétrea"] = {
354132,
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
["Aguijoneadores furiosos"] = {
354174,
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
384683,
},
["Ping Aldermeigh"] = {
354193,
},
["Cancelar invocación: Aldermeigh"] = {
354194,
},
["[DNT] Kill Credit: Plagued Grain Outer"] = {
354224,
},
["Ritual de masacre"] = {
354240,
},
["Himno de duda"] = {
354242,
354244,
},
["Succionar lealtad"] = {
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
["Succionando ánima"] = {
354279,
},
["Liberar espectro"] = {
354290,
},
["[DNT] Omni Channel Cosmetic"] = {
354287,
},
["Hammering Time (DNT)"] = {
354292,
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
},
["Baile peligroso"] = {
354307,
354323,
},
["[DNT] Spawn"] = {
354308,
421593,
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
["¡Enganchado!"] = {
354334,
},
["Colonia de faucerratas"] = {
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
["Destrero caído"] = {
359096,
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
354565,
},
["Alma desencadenada"] = {
354487,
354564,
},
["Dragon Rescue"] = {
354474,
},
["Despawn Summons: Maw Assault [DNT]"] = {
354477,
},
["Tamaño impresionante"] = {
354905,
},
["Portal a lo desconocido"] = {
354906,
354969,
354971,
404014,
404043,
404249,
404251,
},
["Niño interior"] = {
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
354903,
355521,
},
["Asesino espectral"] = {
354566,
355328,
},
["[DND] Gossip Trigger"] = {
354485,
354502,
354504,
},
["Emergency Hook Display (DNT)"] = {
354499,
},
["Activar núcleo de energía Restricción de acceso"] = {
354520,
},
["Entrar en las sombras"] = {
354530,
},
["[DNT] Protection"] = {
354536,
},
["Adepto buhíco"] = {
354541,
357745,
},
["Runa de dominación"] = {
365147,
365150,
},
["Niebla adormecedora"] = {
354545,
},
["Cúmulo de ánima"] = {
354558,
354559,
354562,
354908,
},
["Invocar: Vanguardia"] = {
354560,
354561,
},
["Poción poderosa"] = {
354569,
},
["Salida antes de tiempo"] = {
354578,
354581,
354582,
},
["Cancelar: Invocar vanguardia"] = {
354585,
},
["Ceremonia de odio"] = {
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
354803,
354813,
354818,
354820,
},
["[DNT] Uther Death Vehicle"] = {
354602,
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
354648,
},
["Delivery Ship Crash And Summon"] = {
354650,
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
354690,
357263,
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
["Area Trigger: Draven Flight [DNT]"] = {
354699,
354700,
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
["Niya: Hold Tea + Gorm [DNT]"] = {
354734,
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
["La investigación completa"] = {
354744,
},
["Detección de fragmento"] = {
354745,
},
["Transformación de Rapidín IV"] = {
354758,
},
["Aceleramiento"] = {
354760,
},
["Gira y aturde"] = {
354762,
},
["Ordenar a Limo"] = {
354773,
},
["Grupo de tormentas de portales"] = {
354776,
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
["[DNT] Kneel and Guard Stand"] = {
354861,
},
["[DNT] Summon Ooz"] = {
354869,
354871,
},
["Atravesando la falla"] = {
354870,
},
["[DNT] Threaten Steward"] = {
354874,
354891,
},
["Ordenar a Moc"] = {
354876,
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
["[DNT] Vignette Elevator Up"] = {
354963,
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
355068,
},
["Marca mortal"] = {
360194,
470679,
1248010,
},
["Enfoque de guardián"] = {
355071,
},
["Agonía terrible"] = {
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
["Pluma perforante"] = {
355087,
},
["Teleport: Mirror to Maw [DNT]"] = {
355089,
},
["[DNT] Create Spike Grid"] = {
355097,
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
["Palito de pez vigorizante"] = {
355132,
},
["Embate en carrera"] = {
355134,
},
["Fuerza de embate"] = {
355135,
},
["Despojador eficiente"] = {
355141,
356366,
356370,
356455,
},
["Vigorización del pez"] = {
355147,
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
["Cargar heridos"] = {
355176,
},
["Nido caído"] = {
355185,
},
["Teleport: Mirror to Sinfall [DNT]"] = {
355190,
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
355271,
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
["Arm Walk Anim Replacement"] = {
355229,
},
["Desdén y vesania"] = {
355232,
},
["Pez globo volátil"] = {
355234,
355420,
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
["Ráfaga de cadenas"] = {
355300,
355302,
},
["Previsión invasiva"] = {
355984,
},
["Cancelar Llevar incienso"] = {
355310,
},
["[DND] Exit Vehicle - 01 - Update Zone Auras, Phase Shift, Combat Removal"] = {
355317,
357964,
},
["Una voz en la oscuridad"] = {
357491,
357493,
357494,
357569,
357577,
},
["Lógica del cañón de reloj de arena"] = {
355320,
},
["RP Exclusion Aura"] = {
355325,
},
["Cancel RP Exclusion Aura"] = {
355326,
},
["Matriz de defensa reactiva"] = {
356868,
},
["Stonewright RP Exclusion Aura"] = {
355330,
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
355350,
366328,
},
["Energía titánica"] = {
355356,
385707,
404440,
},
["Ready for Finale [DNT]"] = {
355359,
},
["Fuerza de sobrecarga"] = {
355361,
355362,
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
},
["Chispa de supresión"] = {
355437,
355438,
355439,
356479,
},
["Golpe sanador"] = {
355444,
355445,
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
},
["Cadenas de sombracero"] = {
355504,
355505,
355518,
355524,
356847,
},
["Battling EOTJ (DNT)"] = {
355510,
},
["Reorientation Buffer"] = {
355511,
355572,
355601,
355604,
},
["Cancel Everything [DNT]"] = {
355512,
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
},
["Skip Torghast Story Progression Quests"] = {
355519,
},
["Forjar arma"] = {
355525,
358922,
359081,
359201,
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
357755,
359116,
},
["Caparazón de escudo"] = {
355538,
355539,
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
355564,
},
["Hacha cruciforme"] = {
355568,
356459,
359034,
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
["[DNT] Duel Sequence"] = {
355593,
},
["Las Bóvedas Adamantinas"] = {
355600,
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
["Llevando reliquias"] = {
355616,
},
["Velovento"] = {
355630,
},
["Campo de falange"] = {
355640,
},
["Salva de hiperluz"] = {
355643,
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
["Exit the Rift [DNT]"] = {
355692,
},
["Asalto de precisión"] = {
355693,
355730,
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
},
["Presencia escalofriante"] = {
355710,
382036,
},
["Destruir estatua"] = {
355758,
},
["[DNT] Teleport to Elysian Hold"] = {
355777,
},
["Guadaña de hoja doble"] = {
355778,
355787,
356461,
359036,
},
["Fuerzas multiplicadas"] = {
355783,
},
["[DNT] Send Event <Points> On Enter Combat"] = {
355784,
},
["Mirada de falla"] = {
355795,
},
["Embate de falla"] = {
355799,
},
["[DNT] Counter"] = {
355807,
355818,
458396,
},
["[DNT] Death Gate Visual"] = {
355809,
},
["Sin lugar a dudas"] = {
355812,
355813,
355815,
},
["Test Random Conversations (DNT)"] = {
355816,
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
355957,
355958,
},
["Bóvedas Adamantinas abiertas"] = {
355884,
},
["Anims: ReadyUnarmed-> FlyReadyUnarmed"] = {
355885,
},
["Matanza abrasadora"] = {
355892,
},
["[DNT] Teleport Out"] = {
355895,
},
["Mejora metalúrgica"] = {
355896,
},
["Granada de interrupción"] = {
355899,
355902,
355969,
355971,
364444,
1240579,
},
["Emboscada nerubiana"] = {
355912,
355933,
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
},
["Barrera de luz sólida"] = {
366186,
},
["Aliento de ensueño"] = {
363922,
},
["Salto sacudetierra"] = {
355938,
},
["Esferafauce explosiva"] = {
355947,
},
["Grillete con bola personal"] = {
355954,
355955,
355967,
},
["Infundir vista mortífera"] = {
355975,
358548,
},
["Orbes faucesionados"] = {
355979,
},
["[DNT] Expelling Force"] = {
355983,
},
["[DNT] Credit: O'ara"] = {
355988,
},
["Ping - Zovaal's Vault"] = {
355990,
},
["Rebanador láser"] = {
355998,
356003,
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
},
["Miserable"] = {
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
},
["Bombardeo explosivo"] = {
356078,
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
["Threat Neutralization Empty Dummy"] = {
356102,
},
["Lacayo descartable"] = {
356104,
},
["Desestabilizar lacayos"] = {
356107,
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
["Portal de la Falla"] = {
356182,
356196,
356197,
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
["[DNT] Under the Illusion RTC"] = {
356227,
},
["Invocar ácaro invasor"] = {
356228,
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
["Atraer almaleña"] = {
356237,
356244,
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
356447,
356685,
},
["Cámara de contención hiperespacial"] = {
356256,
},
["Escarcha gélida"] = {
1313391,
1313395,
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
356275,
356278,
356286,
356293,
356601,
358314,
358315,
366176,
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
356322,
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
["[DND] Speedy IV Transformation - Summon Vehicle"] = {
356311,
},
["[DND] Speedy IV Transformation - Summon Clone"] = {
356312,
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
356537,
},
["Draka and Thrall RP Heard"] = {
356325,
},
["Taunt Visual"] = {
356328,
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
},
["Alzando"] = {
356345,
356349,
356350,
},
["Cargando a Baldomero"] = {
356347,
356355,
},
["Espada cercenante"] = {
356357,
},
["Defensa sanguínea"] = {
356359,
356361,
356365,
},
["Cartera de alma decadente"] = {
356369,
},
["Eco de la muerte"] = {
356367,
},
["[DNT] Start a Performance"] = {
356380,
},
["Garras de Sath'zuul"] = {
356389,
356394,
},
["Furia sanguínea"] = {
356393,
},
["Fruta licuada"] = {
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
["Convoy de los pactos"] = {
356434,
356435,
},
["Carne licuada"] = {
356437,
356438,
},
["Tormenta de picotazos"] = {
356448,
356449,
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
356485,
356486,
},
["Entregar gato"] = {
356489,
356491,
},
["Palo brillante licuado"] = {
356494,
356495,
},
["Yell Passed Points 0"] = {
356498,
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
},
["Impostura"] = {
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
["Protección del terror"] = {
356533,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - East (MDE)"] = {
356534,
},
["[DNT] Anima Drop Target"] = {
356543,
},
["Desplegar ánima"] = {
356545,
356546,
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
},
["Brebaje abundante"] = {
386949,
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
["Posesión celosa"] = {
356614,
},
["Faltriquera de fragmentos filosos"] = {
356620,
},
["Conversation: No Quiz [DNT]"] = {
356623,
},
["Betray Ve'nari Immediately [DNT]"] = {
356627,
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
["Nitro relámpago"] = {
356635,
},
["Destroy Pylon [DNT]"] = {
356636,
},
["500 de estigia"] = {
356637,
},
["Carga Dispersora K.O."] = {
356639,
356644,
356645,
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
["Escudo refractivo"] = {
356662,
},
["Refractado"] = {
356669,
},
["Lamento"] = {
356671,
356674,
356675,
1252796,
},
["Jarrón oscuro de Zovaal"] = {
356676,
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
["Reino salvaje"] = {
356707,
358250,
},
["Champifauces dudosos"] = {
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
["Being Ambushed [DNT]"] = {
356724,
356726,
356729,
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
434439,
457347,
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
["[DNT] Serve Food"] = {
356765,
},
["Baluarte jurafauces"] = {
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
["Mina garra de oso"] = {
356821,
},
["Daño de Mina garra de oso"] = {
356823,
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
["North Side  Rename Spawn Spell"] = {
356864,
},
["Colisión mortífera"] = {
356869,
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
356881,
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
356932,
357691,
},
["Entregar reliquia"] = {
356931,
356935,
356937,
},
["Surgir de las profundidades"] = {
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
["Furia jurafauces"] = {
356965,
},
["Furia sobrenatural"] = {
356970,
},
["[DNT] Party Aura"] = {
356983,
},
["Tormenta colérica"] = {
356987,
},
["Equipo de alpinismo"] = {
356998,
},
["[DNT] Customs Entrance Teleport"] = {
357004,
},
["Consumir cólera"] = {
357011,
357017,
},
["Conmoción consecutiva"] = {
357018,
357021,
357025,
},
["Retirada de cristales luminosos"] = {
357200,
357201,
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
},
["Jump to End Point [DNT]"] = {
357048,
},
["Alivio de corazón"] = {
357078,
},
["Soltar sus gritos"] = {
357090,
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
["Cosmetic - Carry Barrel"] = {
357099,
},
["Cosmetic - Carry Box"] = {
357100,
370841,
},
["Machaque pesado"] = {
357108,
},
["Cosecha de agonía"] = {
357125,
357127,
},
["Cadenas de la alcaide"] = {
357128,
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
["Detecting (DNT)"] = {
357151,
},
["[DNT] Kill Credit: Tea Shenanigans Done"] = {
357156,
},
["Enojo en hebras"] = {
357158,
},
["[DNT] You Did It"] = {
357164,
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
["Técnica doble"] = {
357189,
1245677,
},
["Vulnerabilidad estelar"] = {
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
["Empowered Flight (Forced)"] = {
357215,
},
["Potenciador de cronoluz"] = {
357229,
},
["Pulsar Visual"] = {
357241,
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
357269,
357273,
},
["Desaparecer Pulsar"] = {
357277,
},
["Brisa letal"] = {
357282,
357283,
},
["Tajo energético"] = {
357281,
1231759,
},
["[DNT] Ping Little Bear"] = {
357285,
},
["Espíritu de Ka-Sha"] = {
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
["Torrente de alma de llamas"] = {
357327,
357328,
357329,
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
357350,
357351,
357352,
},
["[DND] Summon Tracking Missile 1a - Area Trigger"] = {
357344,
},
["Rayo Solar"] = {
357346,
},
["Mayal ardiente"] = {
357359,
357360,
357361,
},
["Phase: Hide Korthia Intro Players [DNT]"] = {
357368,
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
357383,
},
["Descubriendo secretos"] = {
357382,
},
["Forjamentos llameantes"] = {
357389,
357390,
},
["Primer encuentro con Tal-Galan"] = {
357393,
},
["Explosión horrorosa"] = {
357394,
357397,
},
["¡Sorpresa de sir Denathrius!"] = {
357401,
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
["Champifauces evolucionados"] = {
357410,
},
["Stop Scaring [DNT]"] = {
357412,
},
["Start Scaring [DNT]"] = {
357413,
},
["Ascuas llamaforjadas"] = {
357417,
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
},
["Solo contagioso"] = {
357436,
1244563,
},
["Primera pluma de auxiliar"] = {
357666,
},
["Raíces huecas"] = {
357441,
357449,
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
["[DNT] Sax"] = {
357484,
},
["Fijación musical"] = {
357485,
357572,
},
["Covenants Arrive (DNT)"] = {
357492,
},
["Parálisis perpetua"] = {
357495,
},
["Resguardo de la centinela"] = {
357502,
357504,
},
["Aplauso hielahuesos"] = {
357507,
},
["Redoble de tambor"] = {
357513,
357517,
412750,
},
["Tumba hielahuesos"] = {
357515,
358256,
358258,
358269,
},
["Atracción del Vacío"] = {
357518,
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
["Reliquia maldraxxi"] = {
357545,
},
["Reliquia kyriana"] = {
357548,
},
["Reliquia de los Cazadores salvajes"] = {
357552,
},
["Reliquia de cosechador"] = {
357562,
},
["Siguiente color"] = {
357563,
},
["Guanteletes llameantes"] = {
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
["Ojos de Elune"] = {
357586,
},
["Sentencia de Elune"] = {
357587,
},
["Armamentos dormidos"] = {
357592,
357593,
357594,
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
},
["Posición del rompedor de asedio"] = {
357607,
},
["[DNT] Emeni Done Ping"] = {
357606,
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
["Corriente de escalofrío mortal"] = {
357631,
},
["[DNT] Hammering State"] = {
357637,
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
357668,
372260,
},
["Sujetando un champiñón"] = {
357676,
},
["[DNT] Ping Lightning"] = {
357690,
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
357704,
357705,
},
["Columna volcánica"] = {
371789,
},
["[DNT] Spike Ball Teleport"] = {
357709,
},
["Cascada de horrores"] = {
357711,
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
364239,
},
["Grito final"] = {
359494,
},
["[DNT] Heat Gain"] = {
357737,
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
359031,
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
},
["Sigilos obtenidos"] = {
357884,
},
["Esfera de ánima condensada"] = {
357888,
},
["Pedestal de arrogancia máxima"] = {
357894,
},
["Air: Summon Toy [DNT]"] = {
357893,
},
["Baluarte desmoronado"] = {
357897,
357898,
},
["Ayuda del céfiro"] = {
357899,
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
},
["[DNT] Test Effect 1"] = {
357913,
357917,
},
["Desenfreno estigio"] = {
357915,
},
["Gromit huelebotín"] = {
357922,
357923,
357942,
357962,
357968,
357982,
359009,
359010,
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
["Códice de los Archivistas"] = {
357935,
},
["Hechizo de aparición"] = {
357937,
},
["Lluvia estigia"] = {
357950,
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
["Energía coalescente"] = {
357981,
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
358005,
358006,
},
["Fire: Summon Toy [DNT]"] = {
358010,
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
358031,
358032,
},
["Destino perfecto"] = {
358035,
358037,
},
["Moquitos coagulados"] = {
358040,
358043,
358044,
358045,
},
["[DNT] Fe'tajid Interact"] = {
358046,
},
["Romperreliquias"] = {
358047,
358054,
},
["Moco cáustico"] = {
358048,
358050,
},
["Bombardeo jurafauces"] = {
358066,
},
["Invocar sigilo noctifeérico"] = {
358071,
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
["Invocar sigilo venthyriano"] = {
358083,
},
["Player Running Back to Try Again (DNT)"] = {
358087,
},
["Tomo de pecados pequeños"] = {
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
["[DNT] Bounty Escapes"] = {
358099,
},
["Sigilos obtenidos (Fin de canalización)"] = {
358100,
},
["Niebla oscura"] = {
358104,
439605,
},
["Disparo vorkai"] = {
358115,
},
["Forja de los progenitores"] = {
358128,
358132,
358133,
359692,
359693,
362389,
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
["Cuchillas de alma en pena"] = {
358182,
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
},
["[DNT] Vent Precast Visual"] = {
358200,
},
["[DNT] Vents Controller Aura"] = {
358201,
},
["Maestro del Fuelle"] = {
358203,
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
},
["[DNT] Auto-Attack Replacement"] = {
358213,
},
["[DNT] Blue Smoke"] = {
358233,
426453,
},
["[DNT] Smoke"] = {
358237,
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
["Adamant Vaults Bonus Toast"] = {
358253,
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
["Disminución de energía"] = {
358301,
},
["Ping Ve'nari To Move (DNT)"] = {
358304,
},
["¡Ritmo acelerado!"] = {
358311,
359019,
},
["Poder \"prestado\""] = {
358320,
},
["Cadenas vinculantes"] = {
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
358360,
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
358358,
358359,
358361,
},
["Plaga giratoria"] = {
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
["Tempestad de llamas"] = {
358425,
358427,
},
["Cantar"] = {
358428,
358429,
},
["Bebiendo agua mística"] = {
358432,
},
["Iluminado"] = {
358441,
1273512,
},
["Jinetes caídos"] = {
358446,
},
["Tormenta de ascuas almaforjadas"] = {
358454,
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
["[DNT] The Fatescribe Revealed RTC"] = {
358500,
},
["Ability Callout Howling Blizzard 01"] = {
358502,
},
["Ability Callout Howling Blizzard 02"] = {
358503,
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
["[DNT] Create Greater Phial"] = {
358512,
},
["Ability Callout Onslaught of the Damned 01"] = {
358514,
},
["Ability Callout Onslaught of the Damned 02"] = {
358515,
},
["Luz explosiva"] = {
358529,
358531,
358533,
358536,
358537,
},
["Lanzas valerosas"] = {
358530,
358799,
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
["Tutelaje severo"] = {
358564,
358566,
358568,
358570,
358572,
},
["Escáner de seguridad"] = {
358563,
358599,
},
["Doble engañoso"] = {
358576,
},
["Tempestad del Revelador"] = {
358584,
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
["Reset Ritual on Quest Abandon [DNT]"] = {
358605,
},
["Gritos resonantes"] = {
358614,
},
["Carga desgastante"] = {
358636,
},
["Fragor de trueno"] = {
358638,
},
["Brebaje levitante"] = {
358643,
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
},
["Terminar misión: Atormentador derrotado"] = {
358664,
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
358698,
359262,
359264,
359266,
},
["Mordedura presta"] = {
358725,
},
["Flamas de la forja"] = {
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
["Formar sombra"] = {
358767,
},
["[DNT] VO Area Trigger"] = {
358768,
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
["JZB Test - AT - Level 01"] = {
358932,
},
["[DNT] Scene 11 - Conversation"] = {
358942,
},
["JZB Test - AT - Re-direct"] = {
358946,
},
["Pulverización"] = {
358948,
},
["JZB Test - AT - Level 02"] = {
358949,
},
["JZB Test - AT - Level 03"] = {
358950,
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
["Tortura eterna"] = {
358963,
},
["Oleada de terror"] = {
358972,
358994,
358995,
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
359047,
359055,
359088,
363057,
363064,
363069,
},
["Aparición del suelo"] = {
359041,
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
1214713,
},
["Oleada de eternidad"] = {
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
["Huelecristales curioso"] = {
365064,
},
["Vombata oscurecido"] = {
365065,
},
["Vombata ornamentado"] = {
365068,
},
["Rey magma darjonic"] = {
359234,
},
["Forma de recolección"] = {
359235,
360859,
362610,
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
["Corcel de Zereth hendido"] = {
365042,
},
["Trotamuertes"] = {
365045,
},
["Mota genesíaca"] = {
359281,
},
["[DNT] Kill Credit: Scryer"] = {
359283,
},
["Configuración protofórmica manifiesta"] = {
359314,
},
["Central Circle Area Trigger Test"] = {
359331,
},
["Pillar Hole Area Trigger Test"] = {
359332,
},
["Caldera vacía de sopa de piedra"] = {
359340,
364567,
364608,
},
["Ventana de construcción: Caldero de sopa de piedra"] = {
359335,
},
["Deconstrucción"] = {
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
365047,
},
["Credit - Animaflow Used  [DNT]"] = {
359365,
},
["Zumbido"] = {
365048,
},
["Rencoria forjada"] = {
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
365051,
},
["Zambullidor raptora"] = {
365052,
},
["Helícido de bronce"] = {
365073,
},
["Prototipo de fugazópodo fallido"] = {
365074,
},
["Helícido escarlata"] = {
365076,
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
365055,
},
["Trepador tarácnido"] = {
365056,
},
["Arácnido inefable"] = {
365057,
},
["Beso divino de Ohn'ahra"] = {
395644,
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
359446,
359447,
359451,
359452,
360395,
360396,
360615,
365811,
368774,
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
["Recolectando datos"] = {
359462,
},
["Conquista la pista"] = {
359466,
359468,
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
["[DNT] Test Sound Progenitor Nova"] = {
359497,
},
["[DNT] Test Sound Progenitor Big Cone"] = {
359498,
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
["[DNT] Accept Quest Conversation"] = {
359529,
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
359610,
359687,
359694,
360375,
364345,
364391,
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
["[DNT] Pick Up Package"] = {
359676,
369124,
},
["Hechizo de equipo"] = {
359678,
359719,
360131,
},
["Equipo de refuerzo de escudo"] = {
359679,
},
["Kill Credit: Q5 Door [DNT]"] = {
359695,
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
360977,
360990,
361298,
364317,
367144,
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
359730,
},
["Pisotón atrapante"] = {
359733,
},
["Explosión demoledora"] = {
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
},
["Colocando petronato"] = {
359762,
},
["Kbato kai"] = {
359763,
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
360104,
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
434712,
},
["Aura amenazante"] = {
359815,
364874,
},
["Vuelo de ensueño"] = {
362362,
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
["Arrojar \"arma\""] = {
359859,
359860,
},
["Vombata de Pocopoc"] = {
359866,
},
["Poción de sanación cósmica"] = {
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
["Runa vantus: Sistema de defensa progenitor"] = {
359892,
359893,
},
["Columna de colisión"] = {
359899,
359900,
369387,
369388,
},
["Estallido de polvo"] = {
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
["Rayos gemelos"] = {
359947,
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
360017,
360181,
360189,
360386,
368033,
368063,
},
["Núcleo de automa regulado mágicamente"] = {
360073,
360074,
},
["Cielos familiares"] = {
360009,
366646,
},
["Protoentramado cósmico"] = {
360045,
},
["Infusión: Purificación de cadáver"] = {
360065,
360942,
360943,
},
["Identidad elegida"] = {
360022,
384590,
403617,
1253989,
1253991,
1253992,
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
["[DNT] Ping Summoned Bunny"] = {
360035,
},
["Marcar Peligos"] = {
360036,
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
["Crecimiento explosivo"] = {
360049,
364344,
364347,
440120,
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
361471,
364982,
},
["Biting Cold [DNT]"] = {
360068,
},
["Carnage [DNT]"] = {
360071,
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
360116,
360309,
360310,
},
["Vómito ácido"] = {
360092,
360450,
360451,
364906,
366087,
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
360124,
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
360147,
},
["Estallido siniestro"] = {
360212,
366474,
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
362601,
362622,
362623,
362932,
366027,
366708,
366714,
},
["Inversión de densidad"] = {
360424,
},
["Resolución dividida"] = {
360256,
},
["Sobrecarga cósmica"] = {
1239578,
1239579,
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
361518,
},
["Descarga cósmica"] = {
470222,
},
["Salto de la Reina del invierno"] = {
360231,
},
["Resolución dividida completa"] = {
360236,
},
["Sueños perturbadores"] = {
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
["Pilar de confluencia"] = {
360266,
360278,
360297,
},
["[DNT] Defective"] = {
360267,
},
["Sobrecarga de automa"] = {
360268,
},
["Desintegración canalizada"] = {
360270,
360271,
360272,
},
["Runa de condenación"] = {
360279,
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
["Set Floor Layout P1"] = {
360301,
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
360984,
},
["A la oscuridad"] = {
360319,
363275,
363276,
},
["Inicio de secuencia"] = {
360321,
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
["Infiltrando"] = {
360337,
440319,
},
["Mount Speed Mod: Legendary Flying/Underwater Mount"] = {
360339,
},
["Mucosa pegajosa"] = {
362897,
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
["Ritual de oseína"] = {
360354,
},
["Conversión de energía"] = {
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
["Armonización profana"] = {
360373,
360379,
364540,
364541,
367290,
367874,
369078,
},
["WIDGET WORKSHOP Dummy Aura - (ADC)"] = {
360385,
},
["Mount Speed Mod: Epic Flying/Underwater Mount"] = {
360388,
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
},
["Muerte de caída"] = {
360406,
},
["Eyección de núcleo"] = {
360410,
360413,
},
["Infiltración del terror"] = {
360417,
366490,
},
["[DNT] Skolex Beauty Stuff"] = {
360422,
},
["Terreno profano"] = {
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
363172,
365157,
365158,
},
["Activador de visibilidad de Azeroth"] = {
360507,
},
["Pinchos de protorred"] = {
360509,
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
["Q4 Wave End Conversation [DNT]"] = {
360526,
},
["Agua cósmica"] = {
360527,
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
["Marca de la polilla de Ardenweald resplandeciente"] = {
360545,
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
1235581,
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
},
["Campo de desecación"] = {
360586,
360588,
360621,
360624,
360626,
},
["Spectral Feline"] = {
360592,
},
["[DNT] Injured Wombat Conditioned Anim Visual"] = {
360594,
},
["Materium fragmentado"] = {
360595,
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
360687,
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
["Botas de babamántico aprendiz"] = {
360685,
},
["Influencia de dominación"] = {
360689,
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
},
["[DNT] Void Zone - Player Control Aura"] = {
360701,
},
["Falla de la muerte"] = {
360704,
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
["Infusión inestable"] = {
360719,
360740,
},
["Engendrar mano"] = {
360729,
360774,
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
["[DNT] Conversation Delay"] = {
360768,
360769,
366851,
378923,
443806,
},
["Nova de falla de la muerte"] = {
360770,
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
362369,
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
362277,
},
["Vuelo a Fortaleza de la Perdición"] = {
360802,
360807,
},
["Vuelo a Desmoterón"] = {
360803,
360809,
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
},
["Beacon Lockout Aura A"] = {
360822,
},
["Summon Koh Shira [DNT]"] = {
360825,
},
["Cancel Dancing Shoes [DNT]"] = {
360833,
},
["Summon the Koh Jiro [DNT]"] = {
360834,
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
361067,
361299,
},
["Frenesí de la batalla"] = {
360857,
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
["Golpe remolino"] = {
360875,
},
["Destrucción inminente"] = {
370781,
459537,
},
["Reducción de materia"] = {
360878,
},
["Defensas antiguas"] = {
360879,
},
["Halo de creación"] = {
360891,
},
["Explosión refractada"] = {
360906,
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
},
["I Can Drain This Animate [DNT]"] = {
360925,
},
["Polilla brillante"] = {
360937,
},
["Aura de 7 runas doradas"] = {
360946,
},
["Asalto temerario"] = {
360947,
360948,
},
["Pacto bestial"] = {
360955,
},
["Tromba impactante"] = {
360956,
360959,
360960,
361018,
364289,
367882,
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
["Q9 Conversation [DNT]"] = {
360997,
},
["Ola de desintegración"] = {
361000,
},
["Eliminafrutas"] = {
361005,
361006,
361007,
361008,
361009,
361046,
},
["Teletransporte de sala"] = {
361013,
},
["Fruta cubierta"] = {
361014,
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
["Montar protosapo acelerado"] = {
361072,
361173,
},
["Salto alto"] = {
361073,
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
["Recuerdo: Libre albedrío 01"] = {
361089,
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
361122,
},
["Lengua pegajosa"] = {
361159,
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
["Roll Start-Roll-End"] = {
361153,
},
["[DNT] KC: Channel Rift"] = {
361154,
},
["[DNT] Accept Quest QID64778"] = {
361161,
},
["Beholder Commander Periodic"] = {
361166,
},
["Beholder Commander Summon Demons"] = {
361167,
},
["Anims: FlyStrafing"] = {
361177,
},
["Alarmada"] = {
361179,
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
361230,
},
["Mina del castigador"] = {
361231,
361232,
361236,
361257,
367998,
368001,
368002,
368004,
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
361265,
361267,
361269,
361328,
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
["Salto de borde de la Reina del invierno"] = {
361296,
370050,
},
["Consulted with Firim [DNT]"] = {
361297,
},
["Estampida salvaje"] = {
361302,
361303,
361304,
361305,
366914,
366915,
367337,
367340,
367397,
367399,
},
["Red de ocultamiento"] = {
361306,
361307,
361308,
},
["Spider Commander Periodic"] = {
361314,
},
["Spider Commander Summon Demons"] = {
361315,
},
["Estallido de luz"] = {
361393,
361654,
1230609,
1230612,
1230640,
1237284,
1282897,
1284126,
1284176,
},
["Invocar comandante de la Legión"] = {
361319,
},
["Invocar comandante araña"] = {
361321,
},
["Invocar comandante contemplador"] = {
361323,
},
["Receive Sylvanas (DNT)"] = {
361331,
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
366353,
367172,
367262,
},
["Rigiálico"] = {
366352,
367171,
367261,
},
["Celeriálico"] = {
366355,
367096,
367260,
},
["[DNT] Generic - Centaur - Falconeer Aura"] = {
361360,
},
["Arco de desintegración"] = {
361363,
361366,
361403,
361513,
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
["[DNT] Summon Darion's Memories"] = {
361412,
361414,
364716,
364717,
364718,
364720,
364721,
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
["Reambiguación en masa"] = {
361455,
},
["Magic Fractal Channel to Oracle Bunny (DNT)"] = {
361457,
},
["Cuásar en colapso"] = {
361461,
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
370787,
1249779,
},
["Desambiguación en masa"] = {
361539,
},
["Invocar caracol"] = {
367438,
},
["Reliquia de focalización"] = {
361542,
},
["Hidrolia baja a superalta"] = {
361546,
},
["[DND] Pocopoc Sad"] = {
361554,
},
["Hidrolia superalta a baja"] = {
361555,
},
["Escupitajo acre"] = {
362853,
},
["Automa Marker Ping"] = {
361558,
},
["Núcleo cósmico"] = {
361559,
362770,
},
["Descarga de las Fauces"] = {
361563,
361564,
366180,
},
["[DNT] Die in Frost"] = {
361565,
},
["Tromba necrótica"] = {
361571,
361613,
},
["Hidrolia media a superalta"] = {
361574,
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
["Cargando matriz"] = {
361599,
},
["Carga sísmica"] = {
361602,
368669,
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
["Lich Cosmetic"] = {
361615,
},
["Dominio inevitable"] = {
361624,
361644,
361653,
},
["Pegote ambystano"] = {
361627,
},
["Cargando fragmento de fauceacero"] = {
361631,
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
},
["[DNT] KCtP: Metal Fragment Thrown"] = {
361655,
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
362009,
362011,
365285,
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
["Tu reputación te precede"] = {
361711,
},
["[DNT] Wombat Color Transform"] = {
361713,
},
["[DNT] Stag Color Transform"] = {
361714,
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
361752,
362418,
362805,
363198,
363199,
363200,
363890,
367450,
},
["Amistad en común: Baronesa Vashj"] = {
361758,
},
["Comunión armónica"] = {
361759,
361763,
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
["Bendición de Bastión"] = {
361804,
},
["Prontitud venthyriana"] = {
361807,
},
["Poder de necroseñor"] = {
361810,
},
["Don de los creatii"] = {
364879,
},
["Expulsión cósmica"] = {
361838,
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
["Forja protofórmica"] = {
361856,
},
["[DNT] Shard FX"] = {
361858,
},
["[DNT] Spawn Random Wave"] = {
361859,
},
["[DNT] Inoculated"] = {
361865,
},
["Protección de picaduras"] = {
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
361893,
},
["Q4 Wave 3 Death Conversation [DNT]"] = {
361887,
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
361915,
364996,
},
["Prisma fragmentado"] = {
368363,
368527,
368908,
},
["Pocopoc perspicaz"] = {
361926,
361927,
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
["[DNT] Scene - Ch7"] = {
361954,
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
406305,
406311,
406494,
407300,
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
362021,
},
["[DNT] Ping: Approach comment"] = {
362017,
362026,
362029,
362032,
1225488,
},
["Dominación implacable"] = {
362024,
362028,
362030,
364250,
364288,
364292,
367851,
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
["Memorizar"] = {
362082,
362095,
362098,
362101,
},
["Ralentización al lanzar hechizos"] = {
362087,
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
["Add Aura Stacks - Progenitor Power + 3 (DNT)"] = {
362111,
},
["Fragmentos efimeriales"] = {
362118,
},
["Cadáveres explosivos"] = {
362123,
362127,
362128,
},
["Pasos temblorosos"] = {
362129,
362130,
362131,
369883,
393397,
},
["Ánima tormentosa"] = {
366233,
},
["Refugio de ánima"] = {
364869,
364897,
},
["Golpes corruptos"] = {
362136,
362184,
364190,
},
["Herida corrupta"] = {
362137,
362138,
},
["Lanza desgarradora"] = {
362139,
362150,
362188,
},
["Crampones"] = {
362141,
},
["Autoridad incuestionable"] = {
362159,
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
["[DNT] Corpse Catcher Marker"] = {
362153,
},
["Tromba de duda"] = {
362156,
},
["Juntos es mejor"] = {
362167,
},
["Embate de expulsión"] = {
362168,
362175,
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
},
["Miseria implacable"] = {
362192,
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
["La Singularidad"] = {
363634,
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
["Semana de códigos 8"] = {
362290,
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
["JDP - Test - ScreenEffect"] = {
362311,
},
["[DNT] Enable Energize Orb Extra Button"] = {
362322,
},
["Potenciar orbe"] = {
362323,
},
["[DNT] KCtP: Orb Energized"] = {
362330,
},
["Fuerza geofundida"] = {
362333,
},
["Fragmento de la duda"] = {
362339,
},
["Tótem de geometal"] = {
362338,
},
["Conducto de supresión"] = {
362341,
},
["Arma inmovilizante"] = {
362353,
},
["[DNT] Energized Orb A VFX"] = {
362356,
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
["Lluvia de desesperación"] = {
362391,
362392,
362393,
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
362406,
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
["Flight (DNT)"] = {
362503,
362520,
362523,
},
["Garras de Dominación"] = {
362505,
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
["[DNT] Attuning"] = {
362563,
362564,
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
},
["Manifestar mota"] = {
362624,
},
["Aura de veracidad"] = {
362627,
364872,
364875,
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
["Add Aura Stacks - Progenitor Power + 12 (DNT)"] = {
362687,
},
["Fragmentos de agujero de gusano"] = {
362693,
},
["Agujero de gusano interdimensional"] = {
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
["Agujero de gusano interdimensional A a B"] = {
362761,
363600,
},
["Soul Despawn Visual"] = {
362766,
413980,
},
["Determinación maníaca"] = {
362780,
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
["Haz central"] = {
362794,
},
["[DNT] Sand Disturbance"] = {
362796,
},
["Radiación cósmica"] = {
1228367,
1232894,
1237776,
1260766,
1260777,
1260779,
1260781,
1260786,
1260814,
},
["Maw Blast Periodic (DNT)"] = {
362808,
},
["Pocodisparo"] = {
362809,
363384,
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
["Explosiones de falla fragmentada"] = {
362846,
363631,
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
["Aplastamiento del infinito"] = {
362984,
},
["Luz restauradora"] = {
362990,
362991,
},
["[DND] Power Bar  - Aura - Supportive Coroutine"] = {
362996,
},
["Summon Orb [DNT]"] = {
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
363022,
},
["Shade Despawn Ceremony"] = {
363023,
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
363101,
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
364004,
399692,
412424,
441855,
441856,
446252,
1246981,
},
["[DNT] Dragonsmeet to Emerald Gardens"] = {
363083,
},
["Conmutación cósmica"] = {
363090,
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
431964,
431965,
436030,
436114,
446187,
449772,
449790,
449791,
450457,
453376,
453849,
454344,
455589,
},
["Nascence Attendant Ride Cancel (DNT)"] = {
363105,
},
["Supernova genesíaca"] = {
363112,
},
["Kbato"] = {
363113,
363918,
},
["Escape primordial"] = {
363119,
},
["Fisura devoradora"] = {
363122,
},
["Bombardeado"] = {
363131,
364945,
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
["Mecanismo de olvido"] = {
363174,
},
["Invocación del olvido"] = {
363175,
},
["Surgimiento de sombra de las Fauces"] = {
363176,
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
["Constelar"] = {
363298,
363629,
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
368540,
368542,
368965,
},
["Arreo"] = {
363307,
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
["Summon"] = {
363313,
},
["Roped Bird [DNT]"] = {
363314,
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
["Autorrecreación"] = {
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
363338,
},
["[DNT] Console 2 - Cypher No Longer Detected - Reopen Console"] = {
363342,
},
["Pocopoc elegante"] = {
363346,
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
363418,
363419,
363520,
363662,
364385,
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
364229,
368671,
},
["Energía fractal"] = {
363415,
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
["Portal temporal a El Imperio Negro"] = {
363458,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["Núcleo pequeño"] = {
363467,
363468,
},
["Sombra viviente"] = {
1221230,
},
["Núcleo dominado"] = {
363476,
363551,
363553,
},
["Resonador de Gladiador"] = {
363489,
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
["Hoz del león"] = {
363830,
},
["Acometida ígnea"] = {
383634,
},
["Arreglo de Locus Interior"] = {
363509,
},
["Materia inestable"] = {
363517,
365278,
366160,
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
["Creación maldita"] = {
363525,
},
["Embate de odio"] = {
363536,
},
["Set All Pylons Dominated"] = {
363528,
},
["[DNT] Spike Ball Area Trigger"] = {
363529,
},
["Radiancia protofórmica"] = {
363537,
},
["Baluarte potenciado"] = {
363540,
363541,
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
["[DNT] Pretend Dead (Emerge Anim)"] = {
363559,
},
["Hora de cosechar"] = {
363885,
363887,
364173,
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
["Vals rúnico eterno"] = {
364197,
366008,
},
["Ajuste de cuentas"] = {
364668,
1224443,
},
["Gatillo tornado"] = {
364234,
364235,
364238,
364556,
},
["Antimateria inestable"] = {
363593,
365279,
},
["Consola activada"] = {
363605,
},
["Open Window: Explorer- Zip Line [DNT]"] = {
363606,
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
["Engendrar núcleo - Inestable"] = {
363657,
363659,
367200,
},
["[DNT] Automa Nudged"] = {
363661,
},
["Frenesí asesino"] = {
1222698,
},
["Espíritu de tormenta"] = {
411100,
},
["Interact (Summon Zip Line Bunny) [DNT]"] = {
363670,
},
["Lucidez arcana"] = {
363683,
363685,
},
["Embate de baba"] = {
363686,
363764,
464285,
464336,
},
["Drop Treasure [DNT]"] = {
363700,
},
["Bufónido paciente"] = {
365061,
},
["Prototipo de saltador"] = {
365062,
},
["Botín soltado"] = {
363705,
},
["Bufónido rojizo"] = {
365063,
},
["Diseño atormentado"] = {
363707,
363711,
363714,
},
["Tormenta inesperada"] = {
363716,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["Tormento circular"] = {
363726,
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
["Primalist Amplifier - Storm"] = {
363781,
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
["[DNT] Reforging RP"] = {
363801,
},
["Swimming"] = {
363815,
},
["Raíz hinchada"] = {
363816,
365553,
372552,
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
["montar"] = {
363910,
},
["Cizaña"] = {
363917,
366769,
},
["Invocar taxi de Firim"] = {
363914,
},
["Poder primordial"] = {
1272937,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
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
["[DNT] Orb of Transference"] = {
363946,
},
["Técnica inmortal"] = {
364676,
},
["Avatar de la destrucción"] = {
456975,
1245089,
},
["Salto de esfera 2"] = {
363956,
},
["Salto de esfera 3"] = {
363957,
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
["Terraformar"] = {
364048,
1239797,
1250081,
1250091,
},
["Abrir trampilla"] = {
363969,
374055,
374056,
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
["Cancelar Luz vacua"] = {
364003,
},
["Furia descontrolada"] = {
364006,
386486,
},
["Refuerzos de hiperluz"] = {
364008,
364016,
364046,
364976,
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
369668,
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
["Espíritu de la marca elusiva"] = {
364088,
},
["Pisotón de Draven"] = {
364091,
368211,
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
["Imprimiendo"] = {
364109,
364110,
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
["Channel: Show-Off (Lava) [DNT]"] = {
364172,
},
["Channel: Show-Off (Earth) [DNT]"] = {
364177,
},
["Channel: Show-Off (Storm) [DNT]"] = {
364179,
376174,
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
364246,
},
["[DNT] Hold Basket"] = {
364258,
370796,
},
["On the Fly OnAbandon"] = {
364264,
377607,
},
["Oleada de brotes"] = {
364269,
364272,
364280,
364281,
364284,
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
364323,
},
["Channel: Carry Barrel (Barrel01) [DNT]"] = {
364324,
},
["Recombobulación avanzada"] = {
364328,
},
["[DNT] Hold Torch"] = {
364346,
},
["Ritual de ruina"] = {
364349,
387156,
387157,
},
["Burbuja segura"] = {
364351,
},
["Bendición de Graal"] = {
364353,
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
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["Brote en crecimiento"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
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
["Marca de cártel"] = {
364426,
366183,
},
["Conocimiento"] = {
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
["Destello de hiperluz"] = {
364429,
},
["Ping Self and Summons 2 [DNT]"] = {
364430,
},
["Ping Self and Summons 3 [DNT]"] = {
364431,
},
["Ping Self and Summons 4 [DNT]"] = {
364434,
},
["Ping Self and Summons 5 [DNT]"] = {
364435,
},
["Set Floor Layout P2"] = {
364441,
},
["Desarmarse (2 s)"] = {
364450,
},
["Víveres versátiles de Zovaal"] = {
364474,
364479,
364484,
},
["[DNT] Summon Mi"] = {
364486,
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
364520,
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
364615,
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
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 3"] = {
364636,
},
["Desprecio creciente"] = {
364647,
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
["Channel: Lava Pool [DNT]"] = {
364671,
376070,
},
["Orbe de lava"] = {
427365,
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
374084,
},
["Medusa aterradora"] = {
364695,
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
364817,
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
364866,
},
["Núcleo fragmentado"] = {
364843,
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
["Dismiss Real Core Bot (DNT)"] = {
364862,
},
["West Poco Ping"] = {
364887,
},
["Asalto ilusiorio"] = {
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
["Montar jiro suprema"] = {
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
},
["[DNT] AIcast AiCast Attuning"] = {
364965,
},
["Jiro rescatado"] = {
364968,
},
["Deconstructora"] = {
365491,
},
["[DNT] Boss Emote - Jiro Will Not Leave"] = {
364973,
},
["[DNT] Mine Visuals"] = {
364980,
},
["[DND] Pocopoc Energy"] = {
364981,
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
["Cristalización"] = {
453210,
},
["Test <DNT>"] = {
365003,
},
["Estrella perversa"] = {
365017,
365992,
366674,
},
["Supernova efimerial"] = {
365018,
},
["Pegote paralizador"] = {
365225,
},
["Ejército del engaño"] = {
365022,
365025,
365026,
},
["Chef Pocopoc"] = {
365023,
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
["Reflejos lúgubres"] = {
365121,
365451,
},
["Pisotón imponente"] = {
365053,
},
["[DNT] Start KalirConvo"] = {
365054,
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
368672,
368673,
368674,
368676,
368814,
368815,
369168,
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
["Baba incapacitante"] = {
365165,
},
["Check: Construction Done [DNT]"] = {
365160,
},
["Construction Table Aura [DNT]"] = {
365163,
},
["Embate cósmico"] = {
365171,
},
["Barrera contaminada"] = {
365633,
},
["Golpes protectores"] = {
365176,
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
365413,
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
},
["Cancel Aura by Label - Dazzled (DNT)"] = {
365213,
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
["RTC: Free Will Credit"] = {
365259,
},
["Flor esmeralda mejorada"] = {
365262,
},
["Oleada arcana"] = {
474333,
1227543,
1227546,
},
["Esporas virulentas"] = {
365267,
},
["Golpes humillantes"] = {
365269,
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
["Prisma aplastante"] = {
365294,
},
["[DNT] Throw Water"] = {
365296,
},
["Protocolo de eliminación"] = {
365299,
365301,
410764,
},
["Contaminación"] = {
1242073,
1269352,
1269355,
},
["[DNT] Ping Oracle"] = {
365303,
},
["Herida fásica"] = {
365309,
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
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 2"] = {
365335,
},
["IGC: Raszageth the Storm-Eater"] = {
365341,
369205,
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
},
["Furia de la Devoratormentas"] = {
365374,
378755,
},
["Protocolo de cambio de tamaño"] = {
365376,
},
["Check if 65330 and 65337 completed to auto complete 64889  (DNT)"] = {
365380,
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
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 1"] = {
365402,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 2"] = {
365403,
},
["[DNT] KC: Grant Meet Credit"] = {
365405,
},
["Dominio total"] = {
365418,
365444,
},
["Encarnación del tormento"] = {
365419,
},
["Escape efimerial"] = {
365422,
},
["Temblor subterráneo"] = {
365424,
365440,
365442,
365574,
},
["Consumo de vitalidad"] = {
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
["Permanent Feign Death (Desaturate, Maw FX)"] = {
365443,
},
["Fire Tile Success Visual"] = {
365448,
},
["Efimeria armonizada"] = {
365455,
},
["Piedra armonizadora de efimeria"] = {
365456,
},
["Ola de odio"] = {
365458,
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
393760,
393763,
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
366358,
367092,
367259,
},
["Mucosa pegajosa resonante"] = {
365523,
},
["Flexiálico"] = {
366364,
367084,
367258,
},
["Concentrálico"] = {
366359,
367094,
367257,
},
["Velociálico"] = {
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
366351,
367099,
367255,
},
["Potenciálico"] = {
366360,
367098,
367254,
},
["Constiálico"] = {
366363,
367085,
367263,
},
["Sanariálico"] = {
366356,
367095,
367266,
},
["Toxiciálico"] = {
366580,
367086,
367271,
},
["Desviálico"] = {
365968,
367091,
},
["Absorciálico"] = {
366362,
367083,
},
["Reflexiálico"] = {
366584,
367089,
},
["Extracciálico"] = {
366354,
367097,
367267,
},
["Fortiálico"] = {
366583,
367088,
367270,
},
["Robustiálico"] = {
366137,
366585,
367090,
367272,
},
["Reliálico"] = {
366357,
367093,
367173,
},
["Eficálico"] = {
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
365558,
365561,
365562,
365565,
365698,
},
["Seguir la conversación"] = {
365567,
},
["Aluvión forzado"] = {
365569,
},
["Command - Context Text 1"] = {
365573,
},
["Neltharion's Command - Re-issue"] = {
365578,
365579,
},
["Una invitación grabada"] = {
365587,
365588,
},
["Spawn Core - Achievement - Depleted Automa"] = {
365590,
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
365732,
},
["Oleada revitalizadora"] = {
365616,
},
["[DNT] Beam Visual"] = {
365625,
},
["Barrera cósmica"] = {
365626,
1246917,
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
365657,
365666,
},
["ON/OFF"] = {
365653,
365655,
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
},
["Sobrestantes del cártel"] = {
365687,
365689,
365694,
365695,
365696,
365697,
},
["Luz vacua dominada"] = {
365702,
},
["Update Zone Auras and Phase Shift and Protected"] = {
365706,
},
["Deslizador de expedicionario"] = {
365710,
},
["Baluarte reflectante"] = {
365714,
365715,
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
},
["Start [DNT]"] = {
365760,
407772,
445148,
},
["Artefacto extraño"] = {
365761,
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
365831,
},
["[DND] Enhancement: Deflection"] = {
365832,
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
["Reclamación"] = {
415364,
},
["Fabricar armamentos"] = {
365855,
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
["Veil Gateway Open to Mechagon Credit [DNT]"] = {
365878,
},
["Creaciones rechazadas"] = {
365883,
},
["Trigger Self and Summons 1"] = {
365884,
},
["Generic - Earthquake Camera Shake (Small) - 4 sec - Only Seen By Caster"] = {
365885,
},
["Expulsión de las Fauces"] = {
365888,
},
["Invocar combatiente automa"] = {
365892,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["Formar armamentos"] = {
365911,
},
["Ráfaga jurafauces"] = {
365918,
},
["Moldear realidad"] = {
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
["Rope Coil in Hand [DNT]"] = {
365959,
},
["Explosión efimerial"] = {
368675,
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
},
["Mota definitiva"] = {
366012,
},
["Goteo efimerial"] = {
366015,
},
["Motor efimerial"] = {
366016,
},
["Tiranía"] = {
366017,
366018,
366019,
366022,
376888,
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
366059,
},
["Residuos volátiles"] = {
366058,
366090,
},
["Reconstrucción completa"] = {
366062,
368917,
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
},
["Disfunción robustiálica"] = {
366085,
},
["Visión eterna"] = {
366089,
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
366118,
366119,
366120,
},
["Descifrado"] = {
385631,
417461,
424532,
439420,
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
["Pocopoc pacífico"] = {
366157,
},
["Salvaguardias grabadas"] = {
366159,
366229,
},
["Corte en erupción"] = {
366187,
},
["Celeridad potenciada"] = {
366192,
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
["[DNT] Duplicate Squish"] = {
366218,
},
["[DNT] Crowd Scene in Crucible"] = {
366219,
},
["Invocar sayaad"] = {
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
463339,
463706,
465861,
1214241,
1233679,
1250945,
1269325,
1269333,
1301379,
1307625,
},
["[DNT] Ping Pocopoc"] = {
366230,
},
["Purify (Cast)"] = {
366235,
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
366278,
},
["Cámara de la catalogadora"] = {
366290,
372817,
385025,
385635,
386070,
386504,
400043,
403115,
404936,
406238,
420670,
420716,
420896,
444009,
448448,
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
["Bonus Aura (Accepts Override Points)"] = {
366306,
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
["Invocar portal de devorador"] = {
366331,
},
["Visuals (DNT)"] = {
366332,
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
},
["Ablación abrasadora"] = {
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
["Sangre de Azeroth"] = {
366401,
366404,
},
["Azerita impetuosa"] = {
366410,
},
["Haz de fusión"] = {
366415,
},
["Energía cósmica"] = {
366411,
451704,
},
["Escupitajo paralizante"] = {
366412,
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
["[DNT] Jiro Repair Tool"] = {
366429,
},
["Torno genesíaco"] = {
369786,
},
["Envuelto en terror"] = {
366437,
366521,
},
["[DND] Enhancement: Avoidance"] = {
366440,
},
["Terror envolvente"] = {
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
["Nova ancestral"] = {
366564,
366610,
366655,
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
["RTC: Dracthyr Intro - Alliance"] = {
366638,
},
["[DNT] Cancel Summon Poco"] = {
366644,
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
},
["Penguin Soul"] = {
366680,
},
["[DNT] Ping Pocopoc Treasure"] = {
366688,
},
["Play Movie [DNT]"] = {
366690,
},
["Aurélida de Pocopoc"] = {
366702,
},
["Cosmetic - State Dead - Conditioned Vis"] = {
366705,
},
["Area Searched - Sound Only"] = {
366707,
},
["Pocobold"] = {
366711,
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
},
["[DNT] Architect's Barrier"] = {
366732,
},
["Pepepec"] = {
366734,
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
["[DNT] Jiro Channel Visual"] = {
366751,
},
["Secretos arrancados"] = {
366757,
366884,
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
366778,
369794,
},
["Azerita contaminada"] = {
366781,
},
["Hidrolia alta a media (Destrucción)"] = {
366785,
},
["[DNT] RP Chat Bubble on Taelia"] = {
366795,
},
["[DNT] Taelia/Bolvar RP Heard"] = {
366796,
},
["Haz potenciador"] = {
366797,
366804,
366964,
},
["Cypher Console Interact [DNT]"] = {
366811,
},
["Aceleración de avance"] = {
366820,
},
["Núcleo radiactivo"] = {
366822,
},
["Conjurando patrón"] = {
366828,
366829,
366830,
366832,
366922,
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
["Anulación de cérvido"] = {
366843,
366844,
},
["Fuente corruptora"] = {
366845,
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
["Pocopoc majestuoso encantador"] = {
366877,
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
["RP Chat Bubble on Tal-Inara"] = {
366961,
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
["[DNT] Clones Up"] = {
367018,
},
["[DNT] Cancel Clones Up"] = {
367019,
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
},
["Barrera de fase"] = {
367078,
},
["Temblores sísmicos"] = {
367079,
367082,
367949,
368744,
368907,
368985,
368987,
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
["Escombros desprendidos aleatorios"] = {
367146,
},
["[DNT] Summon Treasure"] = {
367149,
367396,
367452,
1284711,
},
["[DNT] Full Scale"] = {
367153,
},
["Guía del viento: truenagarto"] = {
367154,
},
["[DNT] Pollen Visual"] = {
367160,
},
["NPC Ancient Translocator Teleport Cosmetic"] = {
367164,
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
["JZB Test Mount"] = {
367190,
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
367203,
367204,
367205,
367207,
367208,
367209,
367210,
},
["Golpes corruptores"] = {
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
367221,
},
["Cargar la Luz"] = {
367223,
},
["Tormento retumbante"] = {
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
["Elegía de los Eternos"] = {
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
367276,
},
["Reliquia progenitora contaminada"] = {
367277,
},
["Efimeria debilitante"] = {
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
["Sheep Soul"] = {
367295,
},
["Bat Soul"] = {
367296,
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
368937,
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
["Espléndidamente crítico"] = {
367327,
},
["Embestida en caparazón"] = {
367329,
},
["Círculo de canto"] = {
367331,
},
["Enseñanza positiva"] = {
367332,
367425,
},
["Protoforja de bolsillo"] = {
368723,
368726,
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
["Ride Orb (DNT)"] = {
367378,
},
["Bestias caminantes"] = {
367385,
},
["Glifo del lupino espectral"] = {
367387,
},
["Glifo del vulpino espectral"] = {
367391,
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
["Quemaduras de sodiato"] = {
367406,
},
["Averiar armadura"] = {
367413,
368171,
368174,
368219,
},
["[DNT] Boss Emote - Controller Siphoning Power"] = {
367417,
},
["Channel: Push Water Current [DNT]"] = {
367419,
377530,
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
["Poner huevos"] = {
367469,
367473,
368265,
},
["Instrumento de difusión del protector"] = {
367471,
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
["[DNT] Cancel all Rune Auras"] = {
367550,
},
["[DNT] Complete Puzzle Tracking Quest"] = {
367552,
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
["Bajo fuego"] = {
367570,
},
["Baluarte genesíaco"] = {
367573,
},
["Combatiente detecta al jugador"] = {
367580,
367581,
},
["Entorno en descomposición"] = {
367584,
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
395965,
396174,
},
["Botas de guerra furibundas de impunidad"] = {
371841,
},
["Escudo del hogar"] = {
372032,
},
["Aura de reflejo"] = {
367626,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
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
367704,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["Scaling"] = {
367678,
},
["Cabezazo de vombata"] = {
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
["Reintegración esquemática: Lupino devoto"] = {
367703,
},
["Crisol"] = {
367706,
},
["Aleación de pirofrío"] = {
367712,
},
["Desgarro de lupino"] = {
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
["Sabiduría del raptora"] = {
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
["Rollo"] = {
367749,
},
["[DNT] Invis"] = {
367757,
},
["[DNT] See Ball"] = {
367758,
},
["Sacudida cósmica"] = {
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
["Mirror Image Spawn (Ignore Phase Shift, Ghost Cosmetics)"] = {
367772,
},
["Cancelar alma perdida"] = {
367774,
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
["[DNT] Summon: Aethas"] = {
367806,
367845,
367856,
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
["Council Trash Room Cleared"] = {
367827,
367828,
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
["[DNT] On Abandon"] = {
373028,
374652,
396912,
1241510,
1241890,
1242099,
1244612,
1281380,
},
["Componente opcional de Zereth Mortis"] = {
367878,
},
["[DNT] Side 10 - Pt 1 - Ping Wave Controller"] = {
367899,
},
["Infusión celestial"] = {
1241059,
},
["Restabilized Area (DNT)"] = {
367908,
},
["Ira resonante"] = {
367910,
},
["Telaraña resonante"] = {
367911,
},
["Caparazón resonante"] = {
367912,
},
["Mucosa resonante"] = {
367913,
},
["Recrecimiento resonante"] = {
367914,
},
["Invocar descomposición"] = {
367919,
367920,
},
["Eclipse sombrío"] = {
368645,
369294,
},
["Desesperación de los restos"] = {
368690,
},
["Sentencia retorcida"] = {
369046,
369067,
369071,
369097,
369163,
369165,
369183,
},
["[DNT] Frisson Fight"] = {
367956,
},
["Preservación"] = {
367959,
},
["[DNT] Trigger Berserk"] = {
367964,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["Arena prodigiosa"] = {
367972,
},
["Anular seguridad"] = {
367982,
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
},
["Derribo de la mina del castigador"] = {
368017,
},
["Summon Vombata"] = {
368018,
368073,
},
["Resonancia cinética"] = {
368024,
368062,
},
["Resonancia hendedora"] = {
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
368030,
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
["Poder marchitante"] = {
374961,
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
},
["Play RTC: Traitors! [DNT]"] = {
368102,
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
["Veneno glutinoso"] = {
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
},
["Dron de defensa"] = {
368170,
},
["Examinar poción"] = {
368173,
},
["Barrido defensivo"] = {
368177,
},
["[DNT] Racing Bell"] = {
368179,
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
1218925,
},
["Invocar reliquias"] = {
368237,
368628,
369305,
},
["Locked"] = {
368242,
},
["Escombros destrozados"] = {
368246,
368247,
369803,
},
["[DNT] Ceremony"] = {
368252,
368266,
375610,
},
["[DNT] Cancel Ceremony"] = {
368254,
},
["Sobrecargar núcleo"] = {
368255,
},
["Sobrecarga de eternidad"] = {
368257,
368529,
369266,
},
["Añadir corona"] = {
368258,
},
["Marcar criatura"] = {
368260,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["Summon and Maintain Gnoll Monarch, Unmounted"] = {
368274,
},
["Sanaciones conjuntas"] = {
368275,
},
["Canasta de fruta misteriosa"] = {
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
["Trampa tóxica"] = {
368286,
368287,
368296,
},
["Conversación de Dracomandante Veridia"] = {
368293,
},
["Avizor cargado"] = {
368295,
},
["Summon Gnoll Monarch, Mounted"] = {
368303,
},
["Summon and Maintain Gnoll Monarch, Mounted"] = {
368304,
},
["Activar OVOXPLOSIÓN"] = {
368309,
368311,
368795,
},
["[DNT] Cancel Q5 Convos"] = {
368310,
},
["[DNT] Mark Complete"] = {
368313,
430502,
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
["Recrecimiento geomental"] = {
368342,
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
368352,
368353,
368354,
368358,
},
["Detonación omega"] = {
368355,
368357,
368359,
368360,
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
["Restaurar recursos"] = {
368436,
368438,
},
["Mareas cósmicas"] = {
368440,
368446,
368447,
368448,
368449,
},
["Infusión ritual"] = {
368442,
},
["Baluarte de guardia"] = {
368457,
368458,
},
["Ataque de guardia"] = {
368459,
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
368490,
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
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["Ira suprema"] = {
368511,
},
["Aluvión de aguijonazos"] = {
368522,
},
["Llamada obrera"] = {
368528,
368763,
},
["Destrucción de vanguardia de Thrall"] = {
368533,
},
["Destrucción de vanguardia de Sylvanas"] = {
368534,
},
["Destrucción de vanguardia de Uther"] = {
368536,
},
["Destrucción de vanguardia de Bolvar"] = {
368538,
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
["Bombardeo oscuro"] = {
368568,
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
["Gracia de los Primeros"] = {
368622,
},
["[DNT] Kill Credit: Incense Placed"] = {
368625,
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
["Enviar al gnoll monarca para entregar"] = {
368680,
},
["Efimeria"] = {
368682,
368683,
369502,
},
["Favor de orden divina"] = {
369185,
},
["Favor de esperanza cosechada"] = {
368695,
368701,
},
["Favor de victoria asegurada"] = {
369186,
369187,
369188,
},
["Favor del final"] = {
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
368754,
368884,
},
["Alojamiento de contención"] = {
368749,
368870,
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
["[DNT] Clear Auras on Transition"] = {
368817,
},
["Mota en colapso"] = {
368818,
368819,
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
["Transformación de cáscara"] = {
368895,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["[DNT] On Final Boss"] = {
368902,
},
["Carga sacudidora"] = {
368906,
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
370131,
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
["Llamas purgantes"] = {
369022,
387867,
392670,
392673,
455334,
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
["Motor térmico"] = {
369026,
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
["Jefe secundario"] = {
369037,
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
369053,
},
["Tirar piedra"] = {
369055,
394948,
},
["Estruendo abrasador"] = {
369061,
369062,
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
},
["Set Health (Random 40%-60%)"] = {
369109,
},
["Ascuas inestables"] = {
369198,
408447,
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
["Vientos del destino"] = {
369130,
369139,
369155,
},
["Aura Test [DNT]"] = {
369136,
},
["Convo Starter [DNT]"] = {
373622,
},
["Baluarte terráneo"] = {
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
["Transformar guardián"] = {
369179,
},
["Debug banner"] = {
369192,
},
["Dragonflight (Temp)"] = {
369195,
},
["Portal temporal al Futuro Primalista"] = {
369203,
},
["Haz destrozaplanetas"] = {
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
["Atrapado en piedra"] = {
369366,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["Abandonar burbuja de tiempo"] = {
369369,
},
["Capa del Exiliado persistente"] = {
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
1215021,
},
["Tempestad de encarnado"] = {
369394,
},
["Channel: Lava Ball (With Pool) [DNT]"] = {
369395,
},
["Resguardo terráneo"] = {
375273,
375276,
},
["Peso de la responsabilidad"] = {
369402,
},
["Mapa del tesoro: Llanuras de Ohn'ahra"] = {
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
["Unión en la batalla"] = {
369452,
369453,
369454,
},
["Low Health Warning for Living Flame [DNT]"] = {
369460,
369461,
},
["[DNT] Water Spout"] = {
369462,
1213440,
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
["Andante Taxi, Reset"] = {
369479,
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
["Conversation Aura: Talk/Point/Question/Showoff(FIRE) [DNT]"] = {
369612,
},
["Showoff(Fire)>Applaud [DNT]"] = {
369613,
1300545,
},
["Tótem sísmico"] = {
369615,
369618,
369700,
382302,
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
["Maestro médico"] = {
369672,
},
["Escudo rebotador"] = {
369677,
},
["Rastro de magma"] = {
369685,
369688,
369710,
385261,
400957,
400958,
456626,
458790,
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
457712,
},
["Talk>Exclamation [DNT]"] = {
457713,
},
["Conversation Aura: Talk/Question/Exclamation [DNT]"] = {
369706,
457704,
},
["Arcane Image: Furbolg [DNT]"] = {
369711,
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
["[DNT] Laura Training Timeline"] = {
369778,
},
["Forja obsidiana"] = {
371235,
},
["Piedra de juramento obsidiana"] = {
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
["Red grande versátil"] = {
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
369946,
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
400303,
401005,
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
403834,
404308,
404363,
404367,
404368,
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
["Compañero shikaar"] = {
370006,
},
["Reiniciar carrera"] = {
471915,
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
370306,
},
["Atleta de deporte de pelota"] = {
370095,
},
["Reposicionar ancla"] = {
370103,
370107,
},
["Invocar a Kodethi"] = {
370111,
},
["Maintain Kodethi"] = {
370112,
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
["[DNT] Throw Screechflight Necklace"] = {
370196,
},
["[DNT] Kill Credit - Screechflight Pendant Active"] = {
370197,
},
["Ola de viento"] = {
370198,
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
["[DNT] Cancel Client Scene"] = {
370215,
377818,
377855,
377976,
},
["Combat Detector{DNT}"] = {
370220,
370221,
},
["Cosmetic Race Flag Overhead"] = {
370243,
370394,
},
["Poción fallida"] = {
370245,
370365,
371207,
371216,
371222,
},
["RP Scene 0001 Convo"] = {
370258,
471741,
471750,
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
["Alejar"] = {
370279,
},
["[DND] Cancel Zoom"] = {
370280,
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
["[DNT] Screechflight Butcher Swing"] = {
370351,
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
370405,
371247,
371248,
371249,
},
["[DNT] Hold Tuskarr Child"] = {
370379,
},
["Most NPCs Dead - Give Kill Credit"] = {
370381,
},
["Aventón"] = {
370388,
383870,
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
["Ampolla de aislamiento cargado"] = {
371385,
},
["Desenterrar tesoro"] = {
370471,
},
["Forzar cerraduras mágicas"] = {
370474,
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
["Yelmo de burbuja"] = {
370506,
},
["Forja"] = {
370508,
},
["Sabellian"] = {
370509,
},
["Forzar cerraduras arcanas"] = {
370542,
370680,
370681,
},
["[DNT]Remove Lord Basilton's Aura"] = {
370549,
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
["Resguardo de tierra viviente"] = {
370574,
},
["Presencia elemental"] = {
370584,
},
["Preferido de Elune"] = {
370586,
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
["Arcane Image Illusion Effect [DNT]"] = {
370617,
},
["Cancel Remorseless Winter [DNT]"] = {
370619,
},
["Cohesión elemental"] = {
370623,
370624,
370625,
370629,
370632,
370643,
},
["Resguardo elemental"] = {
370634,
},
["Descarga espinosa"] = {
370635,
},
["Marca candente"] = {
370658,
370659,
373053,
422589,
},
["Espejo furibundo"] = {
370644,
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
371513,
371518,
371520,
},
["10.0 Alchemy Recipe Template (DNT)"] = {
370669,
},
["Caldero para pociones de máximo poder"] = {
371588,
371608,
371613,
},
["Caldero de los poká"] = {
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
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
["Incienso sagaz"] = {
371241,
},
["Incienso exultante"] = {
371463,
371499,
},
["Incienso ferviente"] = {
371496,
},
["Introspección ilustre"] = {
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
["Enfoque resplandeciente"] = {
370792,
},
["[DNT] Apply Override Shimmering Focus"] = {
370793,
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
["Centello"] = {
370821,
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
},
["Émpata"] = {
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
["Consumir llaves"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["Fulgor de ascuas"] = {
370887,
},
["Guardián gemelo"] = {
370888,
370889,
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
["Cosmetic - Fish"] = {
370907,
370974,
},
["Escape de elemental atado a las apuradas"] = {
370918,
},
["Tumba de escarcha"] = {
370927,
},
["[DNT] Abandon Quest - Destroy Item, Cancel Auras"] = {
370932,
},
["[DNT] Unused Tyrannikus Fight Animation"] = {
370945,
},
["Plant transform [DNT]"] = {
370959,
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
433066,
},
["Comenzar pesca"] = {
371004,
},
["Fragmentos astillantes"] = {
371005,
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
400751,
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
["Ciudadela Obsidiana"] = {
371094,
372607,
},
["[DNT] Harleen Taxi, Eject"] = {
371099,
},
["Colocar huevo en estofado"] = {
371111,
371284,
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
["Desaparecer pilar terráneo"] = {
371198,
},
["Brisa creciente"] = {
391311,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["Emisor de reconfiguración"] = {
372629,
},
["[DNT] Transfer"] = {
371227,
371229,
},
["Ocho patas de furia"] = {
371230,
372497,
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
["[DNT] Harpy - Side 10 - Abandon Spell"] = {
371252,
},
["[DNT] Glider Down - Aura"] = {
371256,
},
["Aliento renovador"] = {
371257,
},
["Corrupting Rage (OLD DNT)"] = {
371259,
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
["Artículos trenzamarina"] = {
371281,
},
["Soñoliento"] = {
371287,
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
["Conjunto de agujas de draconio"] = {
371302,
},
["Atar cuerda"] = {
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
["Puntas para armadura"] = {
378994,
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
["Elementales aplacados"] = {
371382,
},
["[DNT] Gorloc Shells - Blowing Conch"] = {
371389,
},
["Martillo reparador de serevita"] = {
371395,
},
["Can Hook (DNT)"] = {
371397,
},
["[DNT]Lord Basilton Summon"] = {
371400,
},
["Yunqui, el Yunque"] = {
371402,
},
["[DNT]Lord Basilton Guardian"] = {
371404,
},
["[DNT] Cancel Screechflight Disguise"] = {
371408,
396083,
},
["[DNT]Remove Basilton Summon Aura"] = {
371409,
},
["[DNT] Taxi Engine Flame VFX"] = {
371411,
},
["[DNT] Matriarch Summoned - Aura"] = {
371414,
},
["Prevent Jump"] = {
371418,
},
["Llama de la brindavida"] = {
371426,
371445,
},
["Sombrero de calabaza"] = {
371429,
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
["[DND] Attempt Survey"] = {
371478,
},
["Invocar cristal de agua"] = {
371486,
},
["Frío entumecedor"] = {
389434,
396088,
397494,
397495,
397496,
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
371990,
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
["Despawn Vine Locked Chest Bunny"] = {
371619,
},
["High Society Duck [DNT]"] = {
371620,
},
["luke test (DNT)"] = {
371623,
},
["Marca conductora"] = {
371634,
375331,
376807,
391600,
392759,
395281,
395295,
397487,
},
["Channel: Decay to Target [DNT]"] = {
371632,
},
["Obligar a lanzar invocación"] = {
371639,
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
["Ejecutado"] = {
371652,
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
1253619,
1254263,
1256698,
1256917,
},
["[DNT] Summon Tuskarr 1"] = {
371673,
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
384249,
398939,
398940,
398977,
406858,
406859,
406862,
406864,
406865,
},
["Cetro ley"] = {
371690,
371691,
},
["Buscando en la bolsa"] = {
371692,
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
["Infusión de sobrevuelo"] = {
371704,
371705,
},
["Sacralizado"] = {
371780,
},
["[DNT] Convo 1"] = {
371719,
},
["Hold Bucket"] = {
371721,
},
["Cajón de suministros"] = {
371722,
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
["Ping Water Collector"] = {
371750,
},
["[DNT]Watery Essence"] = {
371752,
},
["Venas imbuidas de energía vil"] = {
371755,
},
["Corazón entrópico"] = {
371758,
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
373059,
378751,
391593,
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
371911,
},
["Despawn summoned units [DNT]"] = {
387697,
},
["Infusión de escarcha"] = {
386046,
409196,
409198,
410674,
},
["Summon Reclaimer"] = {
371895,
},
["Explosión de llamas vinculadas"] = {
371896,
},
["Ecos arcanos"] = {
371897,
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
["Channel: MEGA Decay to Target [DNT]"] = {
371906,
},
["[DND] Dragonbane Keep Vista"] = {
371907,
},
["In Scenario Area Trigger [DNT]"] = {
371912,
},
["Conspirar"] = {
371931,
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
372802,
},
["Detonador vivo"] = {
403561,
403562,
},
["Cadena ardiente"] = {
371966,
374451,
},
["Oleadas de baba"] = {
371967,
371973,
372028,
372039,
},
["Demora de lanzamiento de objetivo"] = {
371969,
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
["Tromba de acero"] = {
372047,
372794,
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
["Arremetida llameante"] = {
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
["A Orgrimmar"] = {
372131,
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
["Caught a Star 2"] = {
372214,
},
["Placa obsidiana"] = {
372221,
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
["Dragging Tuskarr (DNT)"] = {
372277,
372278,
},
["[DNT] Arrived"] = {
372285,
},
["Esencia replicante"] = {
372294,
372321,
372324,
372325,
372327,
372421,
},
["Batería de conflagración"] = {
372296,
},
["Observar la Ciudadela"] = {
372300,
},
["[DNT]Kill Credit"] = {
372304,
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
["Ascuas crecientes"] = {
372360,
},
["Roca aporreadora"] = {
372361,
},
["Cosmetic Aura: Periodic Decay Missiles Create Puddles [DNT]"] = {
372367,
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
401182,
401184,
},
["Retirada rápida"] = {
401025,
},
["Desintegración en masa"] = {
372415,
401653,
401676,
402606,
411049,
411348,
411355,
},
["Esencia agotada"] = {
372422,
},
["En compañía de Zera"] = {
372444,
372446,
},
["Testing Scene"] = {
372447,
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
["Magmaimbuida"] = {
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
["Hand materials to Kuliqa [DNT]"] = {
372509,
},
["Kuliqa makes weapons [DNT]"] = {
372513,
},
["Llamar a Zera"] = {
372518,
},
["Retirar Zera"] = {
372520,
372521,
},
["Señor del tiempo"] = {
372527,
},
["Risa espantosa"] = {
372529,
},
["Lanza de rubí"] = {
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["Vértice helado"] = {
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["Descarga cerrada agostadora"] = {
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
432152,
432153,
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
372576,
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
["Equipo de supervivencia del Futuro Primalista"] = {
372586,
},
["Teleport Underwater (DNT)"] = {
372588,
},
["Runa de fuego"] = {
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
382071,
},
["Esencia caótica"] = {
372625,
372626,
372627,
372628,
372640,
385020,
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
["Garras frías"] = {
372683,
373803,
},
["Infusión primigenia"] = {
372693,
},
["Explosión excavadora"] = {
372710,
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
1292220,
},
["Destruir carne"] = {
372745,
},
["Strafing Run Target"] = {
372746,
406109,
},
["Teleport To Safe Loc [DNT]"] = {
372748,
},
["[DNT] Client B - Obsidian Citadel"] = {
372753,
372754,
},
["Post RTC Conversation [DNT]"] = {
372755,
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
["Rastreador de mascota de objeto equipado"] = {
372785,
},
["Disco resonante"] = {
372788,
},
["Uktulut Backwater - Force Reaction 1 [DNT]"] = {
372790,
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
["Estabilización arquitectónica"] = {
372841,
},
["Arácnido de aliento de escarcha"] = {
372842,
372843,
373336,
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
["Ritual de enardecimiento ígneo"] = {
372864,
372865,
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
409899,
},
["[DNT]Lord Basilton Summon in Hay"] = {
372987,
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
["Salpicón de lodo"] = {
373034,
},
["Despertar crías"] = {
374754,
375490,
385632,
1305839,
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
["Cancel Ipko Dropped [DNT]"] = {
373045,
},
["[DNT] Time Beam Ping"] = {
373047,
},
["[DNT] Timelings Spawn"] = {
373062,
},
["Invocar baba"] = {
373063,
383069,
},
["Patear cuerda hacia abajo"] = {
373064,
},
["Desaparecer soga"] = {
373070,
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
["Ebon Scales Plea"] = {
373135,
373138,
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
373183,
},
["Conversación de Arenovren liberado"] = {
373182,
},
["[DNT] Lathos sacrifice"] = {
373186,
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
["Kill Credit: Primalist Portal"] = {
373211,
397433,
397434,
397435,
},
["Vesania insidiosa"] = {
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
453087,
},
["Invocar sabueso cinéreo 1"] = {
373222,
373224,
},
["[DNT] Gnoll says Probably"] = {
373225,
},
["Alvi Cave Approach Trigger - Nori Poisoned"] = {
373237,
},
["Regla 3"] = {
373238,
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
["Cristal para drenar tiempo"] = {
373261,
},
["Potencial predestinado"] = {
374653,
374654,
},
["Fortuna predestinada"] = {
374656,
374657,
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
["Summon Edress"] = {
373472,
},
["Invocar a Archivista Edress"] = {
373476,
},
["(DNT) RIVER RAPIDS RIDE: Override Spells"] = {
373480,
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
373538,
373539,
373624,
373625,
373870,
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
["Pluma glacial"] = {
384972,
384976,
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
},
["Tutaqan responds to help [DNT]"] = {
373584,
},
["Vientos de las Islas"] = {
373586,
373596,
},
["Obtener sello de cuartel"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["Infección marchitante"] = {
373595,
396303,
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
},
["Dragonriding: Anim Replacements [DNT]"] = {
373750,
},
["Phase: Blacktalons Stealthed"] = {
373752,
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
},
["[DNT] Ward"] = {
373888,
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
["Raíces de descomposición"] = {
373897,
},
["[DNT] Ping Scaleguard"] = {
373901,
},
["Camino congelado"] = {
373904,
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
374085,
382573,
382578,
},
["Ambush 1 Kill Credit"] = {
373938,
},
["Estallido de podredumbre"] = {
373940,
},
["Tótem de podredumbre"] = {
373942,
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
387106,
396161,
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
374024,
376972,
376973,
392149,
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
["Energía terránea"] = {
374033,
397198,
397199,
},
["Hachas meteóricas"] = {
374036,
374038,
},
["Hacha meteórica"] = {
374039,
374041,
375214,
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
["[DNT] Add Aura Stacks - Time Power (10)"] = {
374077,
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
["Hanging [DNT]"] = {
374094,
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
["Intent to Break"] = {
374134,
387464,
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
["Llevando huevo imbuido"] = {
374160,
},
["Brote de línea ley"] = {
374161,
},
["Channel: Drink Bottle (Reliquary) [DNT]"] = {
374168,
},
["Channel: Hold Lantern (Reliquary) (Undead Female Only) [DNT]"] = {
374171,
},
["Drop Infused Egg [DNT]"] = {
374177,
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
["Huevo imbuido caído"] = {
374195,
},
["Dragonriding: CustomSpell01 [DNT]"] = {
374198,
},
["Fly Kite (To Target) [DNT]"] = {
374199,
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
["Dragonriding: AdvFlyDownStart to AdvFlyDown (5s Max) [DNT]"] = {
374234,
},
["Channel: Wind from Target  [DNT]"] = {
374242,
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
["Ímpetu profano"] = {
374265,
},
["Fiebre del oro"] = {
374270,
1225876,
},
["DNT] Hazard Tornado Wind Burst"] = {
374276,
},
["Golpe letal mejorado"] = {
374277,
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
["Intimidación salvaje"] = {
374346,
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
["Hazard Whirling Updraft Visual [DNT]"] = {
374374,
},
["Borrasca de viento"] = {
374378,
},
["Asimilación"] = {
374383,
1300618,
1300686,
1300698,
},
["Día del juicio final"] = {
375054,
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
["De repente, ¡ovejas!"] = {
374402,
384017,
},
["Salto arcano"] = {
374403,
460312,
460322,
460323,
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
["10.0 Jewelcrafting - Recipe Template (DNT)"] = {
374436,
},
["Terreno en erupción"] = {
374471,
},
["Cadena inmovilizadora"] = {
374482,
374487,
441399,
},
["Flujo de magma"] = {
374485,
374500,
374505,
392438,
394338,
394349,
394359,
},
["Ídolo de la Protectora"] = {
376837,
},
["Ídolo del Tejehechizos"] = {
376836,
},
["Ídolo de la Soñadora"] = {
376835,
},
["Ídolo del Guardián de la Tierra"] = {
376666,
},
["Anillo de reloj de arena"] = {
376308,
},
["Frágil"] = {
374504,
374557,
},
["Start: Boat Approach RP [DNT]"] = {
374513,
374515,
383044,
383045,
},
["Kill Credit: Shrub Pruned [DNT]"] = {
374520,
},
["Prueba del orbe de piedra primigenia"] = {
374524,
},
["[DNT] Channel the Earth Key Cancel"] = {
374527,
},
["Permanent Feign Death (No Anim, Stun, Untrackable)"] = {
374552,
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
["Arrastre fuerte"] = {
374599,
1263586,
},
["[DNT]Titan Keeper 2 Stun"] = {
374602,
},
["[DNT]Remove Keeper 2 Aura"] = {
374603,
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
["Rompetormentas"] = {
374621,
374622,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["Prospección de las Islas Dragón"] = {
374627,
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
374693,
374694,
374696,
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
},
["Dragonriding: AdvFlyFlapUp [DNT]"] = {
374708,
},
["[DNT] Clear Fiery Focus"] = {
374712,
},
["Golpe en el corazón mejorado"] = {
374717,
},
["Pisotón consumidor"] = {
374720,
374727,
374729,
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
["On Fail, Reset Player [DNT]"] = {
374750,
},
["[DNT] Fish Caught Aura"] = {
374752,
390889,
},
["Bronze Beam on Soil [DNT]"] = {
374757,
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
["[DNT] RIVER RAPIDS RIDE: Boat Animation"] = {
374848,
},
["Summon Vulture [DNT]"] = {
374851,
},
["Brasa ardiente"] = {
377469,
377473,
377477,
377519,
377531,
},
["[DNT] Grove Defense Conversation"] = {
374857,
},
["[DNT]Titan Lightball Deactivated Aura"] = {
374858,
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
["Misil de castor"] = {
374882,
},
["Summon Merithra Vehicle"] = {
374891,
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
["[DNT]Reactivate Titan Lightball"] = {
374903,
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
["Longitud de cuerda de arpón"] = {
374928,
1263677,
},
["Encarnación llameante"] = {
374929,
374930,
374931,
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
["Tormenta de forja"] = {
374969,
375209,
375211,
375212,
375213,
375243,
375244,
375957,
375958,
377994,
377995,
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
["Aliento de muerte"] = {
374982,
375309,
375435,
375468,
375756,
386928,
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
376089,
376090,
376157,
},
["Impaled Furbolg Visual (DNT)"] = {
374997,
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
["Lanzamiento de cuerno"] = {
375058,
},
["End Event [DNT]"] = {
375062,
392062,
},
["Globo de magma"] = {
375064,
375068,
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
["Furia dracónica"] = {
375087,
},
["Iggy"] = {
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
["Colmillos decorativos"] = {
375159,
},
["Parche de armadura tóxico"] = {
375160,
},
["Refuerzo para armadura blindado"] = {
375164,
},
["Tambores forrados de cuero"] = {
375168,
409557,
},
["Cuero costrapétrea"] = {
375173,
},
["Cuero cienaverde"] = {
375174,
},
["Escamas brillotérreas"] = {
375178,
},
["Escamas mordisquielo"] = {
375179,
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
["Capucha flamígera"] = {
375197,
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
["Send Event Credit Large"] = {
375225,
},
["[DNT] Close Rift"] = {
375239,
},
["Vendemático Mk. VI"] = {
375246,
},
["Rocío de lava"] = {
375247,
},
["Esencia de descomposición"] = {
375259,
},
["Materializar llamas"] = {
375265,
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
},
["Matar cordero perdido"] = {
375284,
},
["[DNT]Water Elemental Beam Aura Cancel"] = {
375288,
},
["[DNT] Summon Deep Wyrm"] = {
375294,
},
["Ataque imbuido"] = {
375296,
375363,
},
["Cadena de la bóveda del Guardián de la Tierra"] = {
375300,
375301,
375304,
375305,
376895,
393152,
},
["[DNT] Ping RP"] = {
375308,
375862,
},
["Fishing (Mechagon Pole + Azsuna Bobber) [DNT]"] = {
375314,
},
["[DNT] On Abandon, Reset"] = {
375315,
375334,
1220792,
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
376677,
},
["[DNT] Empty Energy"] = {
375328,
},
["Canalización de viento"] = {
375329,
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
["[DNT] Kill the Wind"] = {
375354,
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
["Move On [DNT]"] = {
375371,
},
["Runa de truenos"] = {
375373,
},
["Activar runas"] = {
375375,
},
["Humo de carbón"] = {
375380,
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
375396,
},
["Salpicadura de lava"] = {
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
375427,
375523,
375743,
386927,
},
["Despertar las llamas"] = {
375428,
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
["Invocar a Rarezz Chismotuerca"] = {
375454,
375456,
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
["Ofrenda de Tigari"] = {
375472,
},
["Somnius"] = {
375496,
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
["Impaled by Djaradin Spear [DNT]"] = {
375563,
},
["¡Escurridizo!"] = {
375572,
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
["Crecimiento errático"] = {
375606,
},
["Ventisca pesada"] = {
375599,
375621,
376671,
},
["Palibro"] = {
375600,
},
["Astillador"] = {
375605,
383455,
394000,
408551,
},
["Enfoque congelado"] = {
375617,
},
["Egg Wagon Dies [DNT]"] = {
375623,
},
["Gain Egg Wagon Death Area Trigger [DNT]"] = {
375624,
},
["Orbes de llamas"] = {
410542,
429875,
},
["[PH] Orb Spell"] = {
375635,
375640,
375641,
},
["Egg Wagon Death Ping [DNT]"] = {
375639,
},
["[PH] Brown Flowered Porcupine"] = {
375644,
},
["Arenas flotantes"] = {
375646,
},
["Erupción salvaje"] = {
375647,
375652,
},
["Arenas potenciadoras"] = {
375648,
375651,
},
["Sacudida estática"] = {
471089,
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
["[DNT] Lukh visibility"] = {
375695,
},
["Player Condition Test Aura [DNT]"] = {
375696,
},
["Kurog invoca la tormenta"] = {
375704,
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
},
["[DNT] Strafe Test"] = {
375775,
},
["Cebo de piraña milmordiscos"] = {
375782,
},
["Cebo de cabeza dracónica temporal"] = {
375786,
},
["Cebo de pez espinoso cerúleo"] = {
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
["Esencia de arena"] = {
375793,
},
["Animosidad"] = {
375797,
},
["Conversation: Right [DNT]"] = {
375800,
},
["Llama implacable"] = {
426261,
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
["Djaradin Execute [DNT]"] = {
375826,
},
["Emergencia violenta"] = {
375830,
375847,
375848,
375850,
375851,
},
["Gran bastón de la vigilante del linaje"] = {
380178,
380488,
},
["Carry Black Dragon Eggs [DNT]"] = {
375833,
},
["Execute Flavor Trigger [DNT]"] = {
375836,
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
380180,
},
["[DNT] Generic Sound Squisher - Wind Silencer"] = {
375880,
},
["Plantar estandarte (lanzamiento)"] = {
375885,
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
["Mapa del tesoro: Thaldraszus"] = {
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
["Hidden Shrink"] = {
375930,
},
["Feromonas embotelladas"] = {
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
395426,
454668,
},
["Lava Trail [DNT]"] = {
375960,
},
["Vignette Sabertooth"] = {
375966,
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
["Incubación rápida"] = {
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
["[DNT]Water Elemental Channel"] = {
376057,
},
["Alas conjuradas"] = {
376064,
},
["Raven Transform [DNT]"] = {
376065,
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
["Visibilidad del haz del prisma"] = {
376172,
},
["Zona de eternidad"] = {
376177,
376271,
376273,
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
1236700,
1236701,
},
["Afinidad primigenia"] = {
377329,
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
376211,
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
},
["Camp Antonidas Quest Aura [DND]"] = {
376232,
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
381781,
383415,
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
377893,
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
["RTC: Oathstone Activation"] = {
376352,
},
["Channel: Chain of Ice, Self [DNT]"] = {
376353,
},
["Cosmetic Lightning Beam"] = {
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
["Tierra envolvente"] = {
376430,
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
376476,
},
["Tiered Medallion Setting - No More Upgrades"] = {
376447,
},
["Limpieza - Raszageth vs. Ebisio"] = {
376459,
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
393825,
},
["Atadura furibunda de gesticulación"] = {
387134,
},
["Cubrepiernas furibundo de posibilidad"] = {
387334,
},
["Toga de entramado azur"] = {
376500,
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
["Bolsa de tela salvaje"] = {
376528,
},
["Venda de tela salvaje"] = {
376530,
},
["Paño para pulir abrasivo"] = {
376533,
},
["Hilo de bordado llameante"] = {
376535,
},
["Hilo de hechizo vibrante"] = {
376538,
},
["Hilo de hechizo temporal"] = {
387302,
387303,
387306,
},
["Forro de seda azul"] = {
387339,
396377,
},
["Envolturas de agarre de bronce"] = {
388069,
},
["Toga de alquimista de tela salvaje"] = {
376543,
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
["Sombrero de encantador de tela salvaje"] = {
376549,
},
["Gorro de pesca de tela salvaje"] = {
376551,
},
["Sombrero de jardinería de tela salvaje"] = {
376553,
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
["Bolsa de componentes de costura simple"] = {
376560,
},
["Deshilvanado de las Islas Dragón"] = {
376562,
},
["Tienda de mercado"] = {
376569,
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
384652,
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
376789,
377319,
377873,
},
["Ataque de Fuerza de vendaval"] = {
376758,
},
["Varita de negación"] = {
376762,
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
},
["Autolevel up to 65 (DNT)"] = {
376782,
},
["Forma humanoide"] = {
376785,
376787,
379034,
382916,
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
["Summon Toddy (Aspects)"] = {
376816,
},
["Ping Toddy Entry (Aspects)"] = {
376820,
},
["Ping Toddy Starts Event"] = {
376821,
},
["Golpeado por una ofrenda"] = {
376824,
},
["[DND] Summon Ice Block Test"] = {
376826,
},
["[DNT] Stage Two Visuals"] = {
376828,
},
["Burning [DNT]"] = {
376838,
1236495,
},
["Sacudida aérea"] = {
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
["Invocar montones de oro"] = {
376858,
},
["Abandon and Reset Personal Phase [DNT]"] = {
376859,
},
["Salva inestable"] = {
377003,
},
["Lanza estática"] = {
376864,
376865,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["Concentración del águila"] = {
376870,
},
["Ráfaga esencial rubí"] = {
376872,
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
},
["[DND] Fire Beam"] = {
376917,
},
["Cerradura elemental"] = {
376923,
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
["Buscar objeto mágico"] = {
376936,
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
376967,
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
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["Empalamiento letal"] = {
377033,
377040,
},
["10.0 Dungeon - Azure Vaults - Boss 2 - Draconic Illusion Rune 03 Visual"] = {
377037,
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
["[DNT]Lasher Submerge/Emerge/Attack/Submerge Cosmetic"] = {
377052,
},
["Sello de represalia"] = {
377053,
1302139,
},
["Lanzamiento gravitacional"] = {
377058,
},
["Primalist Attack (DNT)"] = {
377064,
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
["Ejecución glacial"] = {
377073,
377074,
},
["Ira de sangre fría"] = {
377083,
},
["Estímulo de vitalidad"] = {
377086,
},
["Holding a Shoe [DNT]"] = {
377089,
},
["Presteza del zancahorizontes"] = {
377090,
377143,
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
377168,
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
["[DNT] Toss Book"] = {
377156,
1271053,
1271054,
1271070,
1271071,
},
["Khadgar Air Defense (DNT)"] = {
377342,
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
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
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
},
["Hornswog Eating Sunglasses [DNT]"] = {
377227,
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
377250,
},
["[DND] Air Beam"] = {
377247,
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
["Ohn'ahra Captured Visual Effects [DNT]"] = {
377282,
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
},
["Llevando a Sassa"] = {
377350,
},
["Escalofrío incisivo"] = {
377351,
377359,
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
["Chirrido enfurecido"] = {
377389,
1276632,
},
["Ofrenda en boca"] = {
377391,
},
["[DNT] Play RTC: Centaur Caravan 1"] = {
377393,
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
},
["[DNT] Play RTC: Centaur Caravan 2"] = {
377416,
},
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["Gruñido aterrador"] = {
377421,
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
["Ping Summons  - Everyone in Position (DNT)"] = {
377437,
},
["Crescendo de aire"] = {
377441,
377555,
377556,
377558,
377569,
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
397331,
397335,
397347,
397348,
397349,
397350,
397351,
397352,
397353,
},
["Favor de la Devoratormentas"] = {
382091,
},
["Rubí estruendoso"] = {
382095,
382096,
},
["Postura elemental: Tierra"] = {
377458,
},
["Antorcha ruinosa maníaca"] = {
382256,
382257,
396434,
},
["Invocación desesperada"] = {
382417,
395715,
},
["Tormenta rencorosa"] = {
396679,
},
["Arañar ojo"] = {
377478,
},
["Corrupción de tormenta"] = {
377480,
377487,
400367,
400368,
},
["Kodethi/Dervishian Intro Conversation"] = {
377481,
},
["Desbloqueo de Vientos de las Islas"] = {
377485,
378099,
},
["Hoja temporal"] = {
377486,
},
["Enmrgl"] = {
377502,
},
["Proyección onírica"] = {
377543,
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
1253511,
},
["Pellejos gruesos"] = {
377525,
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
458497,
},
["Erupción de tiempo"] = {
377565,
},
["Vehículo de galería de tiro"] = {
377564,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cheer [DNT]"] = {
377567,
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
["Desgarro de dragón"] = {
377609,
},
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["Rabia: Agresión desenfrenada"] = {
377623,
},
["Golpe absorbente"] = {
377629,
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
377639,
},
["Fractura ósea"] = {
377640,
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
393898,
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
["Cosmetic - Stuck in a Trap"] = {
377681,
},
["Leyendo tablillas"] = {
377687,
},
["Mina reptante reciclada"] = {
377689,
377701,
},
["Acelerador al máximo, sin frenos"] = {
377696,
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
},
["Knockdown + Event (DNT)"] = {
377803,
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
},
["Expulsar intrusos"] = {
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
},
["Aprendiz de dracoequitación"] = {
377921,
},
["Más allá del infinito"] = {
377922,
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
["Play Aggro Audio [DNT]"] = {
377958,
},
["Gulchak Move to Location Ping"] = {
377959,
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
["Soltar cría herida"] = {
377992,
},
["Vientos mortales"] = {
378003,
378103,
},
["Generosidad"] = {
378006,
378008,
378009,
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
},
["Presteza de la naturaleza"] = {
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
["Atmósfera aplastante"] = {
378095,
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
},
["Tarasek llevando cajas"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["Fortaleza victoriosa"] = {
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
["Estandarte en llamas"] = {
378156,
},
["Salto a propulsión robado"] = {
383614,
383653,
383654,
383657,
383658,
},
["Dispersión de granos"] = {
378194,
},
["Making a Gift Bonus Reward Q2 [DNT]"] = {
378195,
},
["Hora mágica"] = {
378196,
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
["Púas cortantes"] = {
378205,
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
425526,
},
["Ch2Q1 Staff Received"] = {
378224,
},
["Ayuda del espíritu antiguo"] = {
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["Dathea autoattack SpellVisualKit"] = {
378231,
},
["Tenacidad de Basran"] = {
378238,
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
["Atraer protodragón"] = {
378254,
378303,
378304,
378305,
},
["Mirada rencorosa"] = {
378262,
421974,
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
["Lamida pegajosa"] = {
378307,
378309,
381908,
},
["[DNT] Summon Magma Rock"] = {
378313,
378389,
},
["Explosión dracónica"] = {
378318,
391423,
391452,
393403,
},
["Contained [DNT]"] = {
378388,
},
["Vientos de las islas"] = {
378392,
},
["Iniciativa de dracoequitador"] = {
378409,
388673,
389959,
396957,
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
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["Sudario anulador"] = {
383610,
383618,
},
["[DNT] Eruption - Targetting"] = {
378598,
},
["Tormenta de nieve intensa"] = {
378746,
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
["Inundar"] = {
378776,
378777,
},
["Tajo febril"] = {
378780,
378781,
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
["Poción detonante"] = {
378824,
378827,
},
["Ojo elemental"] = {
378830,
},
["Cercenar magia"] = {
378832,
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
},
["Enemistad enfocada"] = {
378845,
},
["Criofilia"] = {
378848,
},
["Andanada arcana"] = {
1272965,
},
["Salir del Nidal de Guerra"] = {
378852,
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
["Barrera congelante"] = {
379052,
381591,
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
["Ruinas de Karnthar: Anomalía extravagante"] = {
379398,
},
["Watcher Log Interact Credit"] = {
379400,
},
["Lanzamiento de lava"] = {
379406,
379408,
381329,
393538,
393540,
393542,
393543,
393554,
394970,
394971,
394972,
410641,
},
["Niebla en descomposición"] = {
379409,
},
["Invocar infusor volátil"] = {
379412,
396000,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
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
1311516,
1311521,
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
["Ráfagas residuales"] = {
380016,
385346,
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
380315,
381676,
381815,
381881,
381883,
381888,
},
["Summon Lunker (Lava)"] = {
380169,
},
["Determinación del cruzado"] = {
380188,
},
["Vermis atiborrado"] = {
380482,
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
["[DNT] MAD WITH TREASURE!!! - Periodic"] = {
381245,
},
["[DNT] Necromancer Cosmetic Aura"] = {
381247,
},
["Escamas eléctricas"] = {
389202,
1251538,
},
["[DND] Call for Boss"] = {
381252,
},
["Tierra despierta"] = {
397779,
},
["I'm a Template Character"] = {
381259,
},
["Charge Location 001"] = {
381261,
},
["Charge Location 000"] = {
381263,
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
["Energía desenfrenada"] = {
381302,
384406,
397367,
1293616,
},
["Repulsión de puñetazo gigante"] = {
381303,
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
["Cancel Aura (DNT)"] = {
381374,
456482,
456672,
456888,
456949,
463809,
1239737,
},
["Gossip conversation [DNT]"] = {
381390,
},
["Training Dummy Aura C [DNT]"] = {
381409,
},
["Banquete de delicias dracónicas"] = {
383141,
},
["Scanner Beam SPELL TRIGGER"] = {
381421,
},
["Generic Target Visual [DNT]"] = {
444832,
458405,
1262684,
},
["Breath Fire [DNT]"] = {
381425,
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
["10.0 Explorers - Ch1Q3 - No Quest to Give - Ping Naleidea to Leave"] = {
381457,
},
["Create Yusa's Hearty Stew Recipe (DNT)"] = {
381459,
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
383007,
},
["Olvidar toda la dracoequitación"] = {
381500,
},
["Aprender dracoequitación"] = {
381506,
381569,
381571,
},
["Embate tormentoso"] = {
381512,
381514,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["Impactos pesados"] = {
381535,
381548,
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
["Vacío de magia"] = {
381582,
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
["[DNT] Enable Ult"] = {
381594,
},
["Escupitajo infernal"] = {
1309548,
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
["Radiancia interior"] = {
381644,
386405,
},
["Estado caótico"] = {
381645,
},
["[DND] Elemental Artifact"] = {
381646,
381762,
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
381663,
},
["Veneno amplificador"] = {
381664,
},
["Cosmetic - Holding a Large Stick"] = {
381665,
},
["Introspección enfocada"] = {
381666,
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
381701,
384331,
396075,
},
["Ráfagas inestables"] = {
381688,
381980,
388557,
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
["Earth to Fire Jump Pad Beam"] = {
381702,
},
["10.0 Explorers - Ch1Q5 - Ping Naleidea to Leave"] = {
381703,
},
["Cosmetic - Sleep Zzz - Very Small Zs"] = {
381710,
},
["Asustar croacitos"] = {
381711,
},
["Expulsar croacitos"] = {
381713,
},
["Nube de lluvia triste"] = {
381714,
},
["Sombrero con onda"] = {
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
["[DNT] Summon Rift - 2a - Raptor"] = {
381739,
},
["[DNT] Summon Rift - 4a - Murloc"] = {
381744,
},
["Lazo primordial"] = {
1279819,
},
["Despojos de Neltharus"] = {
381954,
381955,
381956,
381957,
},
["Fortaleza de los kalu'ak"] = {
381769,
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
["Ruined Wagon [DNT]"] = {
381896,
},
["Blaster Ping (DNT)"] = {
381897,
},
["¡Feliz!"] = {
381899,
},
["[DNT] Rira Energy Controller"] = {
381910,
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
},
["Quaking Cavern [DNT]"] = {
382004,
},
["Cave In [DNT]"] = {
382006,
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
["Arma Lengua de Fuego mejorada"] = {
382027,
382028,
},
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
["Centinela arcano"] = {
401088,
},
["Astilla infecciosa"] = {
385838,
},
["Geyser Knock Up"] = {
382115,
},
["Ídolo de descomposición pura"] = {
388606,
},
["[DNT] The Duck's Hat"] = {
382117,
},
["Bengala de segnollización frenética"] = {
395874,
395875,
},
["Carnada para criatura esquiva"] = {
383132,
},
["Cancelar repulsión"] = {
382138,
},
["Egg Sparkles [DNT]"] = {
382158,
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
1230093,
},
["Engendrar festín de alimañas"] = {
382180,
},
["Penumbra inminente"] = {
382182,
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
["Dummy aura - argali clone applies aura that is despawn timer, 10 sec [DNT]"] = {
382263,
},
["Hurto temporal"] = {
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
382963,
},
["Fisher Photo Eligibility [DNT]"] = {
382313,
382314,
},
["Arma de Vida terrestre mejorada"] = {
382315,
},
["Carga de deconstrucción primigenia"] = {
386507,
},
["Piñón de propulsión de proyectiles"] = {
385939,
385942,
},
["Escáner térmico de alta intensidad"] = {
386156,
386157,
386158,
386159,
},
["S.A.L.V.A.D.O.R."] = {
385817,
385819,
385820,
394109,
394114,
},
["Lata de combustión de criaturas"] = {
386768,
386771,
386776,
386790,
386792,
},
["P.A.T.O.Ñ.U.E.L.O."] = {
386273,
386313,
},
["Granada de distorsión pegajosa"] = {
384535,
384536,
384537,
386551,
},
["Desplazador gravitacional"] = {
384496,
384501,
384516,
384519,
},
["Fusibles de seguridad variados"] = {
382345,
},
["Cargador de dardos sanadores"] = {
385347,
},
["Desplazador gravitacional para tontos"] = {
386584,
386587,
386589,
},
["Pila de agujas interminable"] = {
386324,
386365,
386367,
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
["Caleidoscopio giroscópico"] = {
385765,
385860,
385885,
385886,
385891,
385892,
},
["Conversation Aura: Talk/Point/Roarr [DNT]"] = {
382409,
},
["Black Dragon Ghost Cosmetic [DNT]"] = {
382420,
},
["Tentempié"] = {
382421,
382422,
382477,
},
["Arpón rubí"] = {
382429,
},
["Santificación"] = {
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
["Encantamiento putrefacto"] = {
382444,
},
["[DNT] Launch Boulder"] = {
382451,
},
["[DNT] Warn Flyer"] = {
382453,
},
["[DNT] Tuskarr Kite Master"] = {
382456,
},
["[DNT] Olias Finish Ritual"] = {
382457,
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
382535,
},
["[DNT] Ooze Explosion"] = {
382540,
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
["Sad Kits [DNT]"] = {
382562,
},
["Tormenta de insectos"] = {
382570,
382572,
},
["Disparo instantáneo"] = {
382598,
384287,
},
["Summons Wind Eagles (DNT)"] = {
382603,
},
["Toque espiritual"] = {
382605,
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
386023,
386035,
392151,
},
["Storm Sphere (DNT)"] = {
382672,
382675,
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
["World RP Cancel Aura"] = {
382706,
},
["Escudo volcánico"] = {
401858,
401867,
402066,
},
["Mazo: en tiempo de reutilización"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["[DNT] Call for help"] = {
382722,
},
["¡Congelación cerebral!"] = {
382730,
},
["Energía de fruta dragón"] = {
382733,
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
},
["Oscurecido"] = {
382799,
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
382887,
},
["¡Qué delicia!"] = {
382885,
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
["Defense Cleanup (DNT)"] = {
382914,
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
["Kill Credit: Infirmary Firmed [DNT]"] = {
383006,
},
["Órbita elemental"] = {
383010,
},
["Núcleo de la creación"] = {
383012,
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
["Warning: Sendrax Despawned [DNT]"] = {
383028,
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
["Ventana de construcción: banquete de delicias dracónicas en preparación"] = {
383064,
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
["Play RTC: Alexstrasza Meet [DNT]"] = {
383074,
},
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["Entrenamiento bárbaro"] = {
383082,
},
["Romper prisión"] = {
383083,
},
["[DND] Quest Complete"] = {
383085,
},
["Cebo de pez dragón alerón"] = {
383090,
},
["[DND] Summon Mover"] = {
383091,
},
["Protección arcana"] = {
383092,
},
["Cebo de dorado de aleta insular"] = {
383094,
},
["[DNT] Decay Beam"] = {
383100,
387882,
1315973,
1315999,
},
["Alga enredadora"] = {
411394,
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
["Banquete de delicias dracónicas terminado"] = {
383146,
},
["Infusión de descomposición"] = {
383147,
383156,
383161,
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
383218,
387598,
},
["[DND] Area Trigger Triggered Spell"] = {
383167,
},
["Amplificación azur"] = {
383168,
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
470845,
470846,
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
421597,
421606,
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
["Dracoequitador temerario"] = {
383326,
},
["En transporte"] = {
383330,
},
["Gracia interna"] = {
383334,
383335,
},
["Valor en la victoria"] = {
383338,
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
["Costas del Despertar"] = {
383382,
455269,
},
["Oleada de putrefacción"] = {
383385,
383390,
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
},
["Conexión de recolector de cristales"] = {
383431,
},
["Llamas selladoras"] = {
383432,
383433,
383435,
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
["Grilletes estáticos"] = {
383477,
},
["Trufa silvestre"] = {
383480,
383487,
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
383500,
383505,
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
["[DNT] Time Pull Complete - West"] = {
383514,
},
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
},
["Runa chirriante"] = {
385581,
385582,
385583,
396142,
396143,
396144,
},
["Antler Strike Tree (DNT)"] = {
383537,
},
["Dracthyr Wings Close R ONLY [DNT]"] = {
383553,
},
["Dracthyr Wings Close L ONLY [DNT]"] = {
383559,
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
["Contrato: Sociedad de Artesanos"] = {
454928,
454929,
454930,
},
["Fishing Pool - VFX [DNT]"] = {
383594,
},
["Tormenta envolvente"] = {
383600,
383601,
},
["Agostar mejorado"] = {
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
},
["Orbe de poder"] = {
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
384544,
385178,
},
["Invocar mensajero de la Sociedad de Artesanos"] = {
383747,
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
["Inmunidad amarga"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["S.E.L.F.I.E."] = {
383771,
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
["[DNT] Focusing"] = {
383784,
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
["Barrera lazollama"] = {
1308636,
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
["Surcasueños"] = {
383816,
414271,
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
["Tiempo de reutilización de Taivan"] = {
383847,
},
["Enfurecer frenético"] = {
383848,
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
},
["Salud inicial"] = {
383861,
},
["Invocar gota"] = {
383864,
},
["Sentencia sin restricciones"] = {
383876,
403064,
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
450138,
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
["Merithra's Watch to Shady Sanctuary Taxi Down"] = {
383930,
},
["Forja del Guardián de la Tierra"] = {
383932,
},
["Shady Sanctuary to Merithra's Watch Up"] = {
383937,
},
["Antorcha sanadora"] = {
383939,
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
386708,
386709,
386711,
386712,
386713,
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
},
["Pezuñazo"] = {
383976,
},
["Tempo arcano"] = {
383980,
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
["Summon Peppers [DNT]"] = {
384008,
},
["Pimientos zandali crudos"] = {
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
["Channel: Tinker Titan Orb [DNT]"] = {
384023,
},
["Salpicadura de agua de Plumasalvaje"] = {
384025,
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
384061,
384735,
385021,
},
["Fragmentación de núcleo"] = {
384054,
384096,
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
["Machaque de cristal"] = {
1251532,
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
384119,
384122,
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
["[DNT] Detect Scorchling"] = {
384127,
},
["[DNT] Timeline: Primalist RP"] = {
384133,
},
["Interactuar  (Invocar magmamut entrenado)"] = {
384137,
},
["[DNT] Despawn Clones - 1"] = {
384142,
},
["Vorágine rebosante"] = {
384143,
384669,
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
384177,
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
["[DNT] Channel Staff"] = {
384190,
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
["[DNT] Dead - Resurrect Aura"] = {
384283,
434445,
},
["[DNT] Arcane Stack Aura"] = {
384288,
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
["Muerte instantánea de Pez fuera del agua"] = {
384330,
},
["No NPC Damage Below Override Points% - Test (ERR)"] = {
384335,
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
["Pararse + pescar"] = {
384458,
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
384560,
},
["Mimar"] = {
384533,
397575,
},
["Alimentar a Kilpi"] = {
384538,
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
384598,
384605,
},
["Bomba antimagia"] = {
384595,
384596,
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
["Estatua de dragón ornamentada"] = {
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
384647,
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
["Zona de velocidad de Pezuñas arrolladoras"] = {
384639,
},
["Moribundo"] = {
384640,
},
["Niebla de descomposición"] = {
384659,
},
["Fuerza incapacitante"] = {
384660,
384677,
},
["Escama resistente de Granyth"] = {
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
384697,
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
["Hambre frenética"] = {
384724,
384725,
384764,
388473,
388474,
388954,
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
["Invocar clamatruenos"] = {
384757,
},
["[DNT] Mirror Image"] = {
384762,
427424,
1217313,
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
["Sello de caridad"] = {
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
["Tótem forzatormenta"] = {
384881,
384888,
386427,
},
["Relámpagos forzatormenta"] = {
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
["Cables de arranque convincentemente realistas"] = {
447366,
},
["Disparo al galope"] = {
384896,
384898,
384900,
},
["Sello de piedad"] = {
384897,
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
["Contrarrestado"] = {
384938,
391956,
},
["Cancelar Asfixia II"] = {
384939,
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
395247,
395249,
},
["[DNT] Attach Rope to Hornswog"] = {
384959,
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
["Buena sopa"] = {
384998,
},
["Voluntad puesta a prueba"] = {
385002,
},
["Infundido con tierra"] = {
385004,
},
["Near Garden Water [DNT]"] = {
385018,
},
["Mordedura hedionda"] = {
385024,
},
["Velocidad mecánica"] = {
385030,
},
["Potenciación azur"] = {
385035,
406534,
},
["Aura Barrier (DNT)"] = {
385040,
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
["Carga de salto de escarcha a tierra"] = {
385066,
},
["Carga de salto de tierra a escarcha"] = {
385067,
},
["Atendiendo a los vástagos"] = {
385070,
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
["Arcane Air Area Trigger (DNT)"] = {
385132,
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
},
["Mantener Cielos ardientes"] = {
385152,
},
["Mantener Vacío Abisal"] = {
385162,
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
["Sujeta un juego de té"] = {
385184,
1232522,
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
456595,
},
["[DNT] Trigger Lava Beam"] = {
385224,
385287,
385288,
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
["Ataque de arremetida"] = {
385263,
},
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["Aturdir: Crescendo de aire"] = {
385269,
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
["Montar tienda de la Expedición Dragontina"] = {
385333,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["Sigilo arcano"] = {
385335,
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
},
["Arrastre arcano"] = {
385351,
385353,
},
["Crystal Titan Ping"] = {
385357,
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
393441,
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
["Invocar guardia de khanes 1"] = {
385400,
},
["Aspiración de divinidad"] = {
385416,
},
["[DNT] Alter Time Poof Visual"] = {
385418,
},
["Construir orbe de defensa"] = {
385419,
},
["Frenesí del destructor"] = {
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
["[DNT] Timeline: Balakar Mystic"] = {
385502,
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
["Fishing (Nat Pagle Pole + Murloc  Bobber) [DNT]"] = {
385529,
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
1305865,
1310625,
},
["Sanando"] = {
385542,
387639,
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
471565,
},
["Orbe ancestral"] = {
385781,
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
["Aprendiz profesional"] = {
385614,
},
["20% de salud"] = {
385617,
419973,
},
["Invocar primalistas"] = {
385618,
385630,
},
["[DNT] A Gift for Miguel - Clean Up"] = {
385622,
385623,
},
["Eat a Marmoset [DNT]"] = {
385624,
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
["[DNT/Unused] Present Watering Can"] = {
385705,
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
["Muerte coordinada"] = {
385739,
389879,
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
["Furious Dragon Ping Djaradin"] = {
385780,
},
["Voltear mesa"] = {
385782,
385790,
},
["Pelaje enmarañado"] = {
385786,
385787,
},
["[DNT] Permanent Feign Death"] = {
385788,
},
["Scalecracker Bonus Objective [DNT]"] = {
385791,
},
["Channel: FlySitGround [DNT]"] = {
385801,
},
["Arco de caza"] = {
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
["Furia temible"] = {
385810,
},
["Enfermo y agonizante"] = {
385815,
},
["Ráfaga de descomposición"] = {
423687,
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
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["Soy un arbusto"] = {
385882,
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
["Enfermedad cristalina"] = {
433768,
433786,
},
["[DNT] Ready2HL Arms only"] = {
385904,
},
["Savia de árbol"] = {
385908,
385932,
},
["Tormenta pluvial"] = {
385909,
434285,
},
["Mantener tormenta pluvial"] = {
385910,
},
["Mantener tormenta de nieve"] = {
385915,
},
["Pisotón tectónico"] = {
397219,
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
["Projectile Propulsion Pinion Windup (DNT)"] = {
385943,
},
["Spawn Chest Missile [DNT]"] = {
385944,
},
["Martillo de pimienta"] = {
385945,
},
["Barrera disipadora"] = {
385955,
},
["Expulsión arcana"] = {
1249133,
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
385980,
385986,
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
["Dispersión violenta"] = {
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
["[DNT] Summon Bronze Crystal Chunks - 4b"] = {
386055,
},
["S.A.V.I.O.R. Sass (DNT)"] = {
386062,
},
["[DNT] Maruuk Frightful Roar AI Aura"] = {
386064,
},
["Quitando púa"] = {
386066,
},
["Ping Summons to Despawn"] = {
386069,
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
386103,
},
["Tomo perdido de Tyr"] = {
386104,
},
["Mod Scale +25% [DNT]"] = {
386109,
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
["Abrir recipiente"] = {
386193,
},
["Fuego rápido de Nesingwary"] = {
386197,
},
["Acero y vileza"] = {
386200,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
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
["It's Just A Coin, What Could it Cost? - Quest Launch [DNT]"] = {
386241,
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
["Combustión de alma"] = {
386265,
},
["Sobras de pescado salado"] = {
386278,
},
["Cohete absolutamente seguro"] = {
401537,
401564,
407854,
408778,
},
["Cólera titánica"] = {
386272,
397870,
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
["[DNT] Releasing"] = {
386290,
},
["Bendición de Merithra"] = {
386304,
386326,
1256577,
1256579,
1256682,
1256689,
},
["Barrera explosiva"] = {
386312,
},
["Curiosidad de gato"] = {
386318,
395172,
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
["Legado de ónice"] = {
386348,
},
["Marea de sangre"] = {
386357,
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
386420,
},
["Surtido de algas"] = {
386421,
},
["Trozo de grasa"] = {
386422,
},
["Té famoso de Nappa"] = {
386423,
},
["Leche de orca hirviente"] = {
386424,
},
["Anchovas"] = {
386425,
},
["Hueso de leviatán diminuto"] = {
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
["Festín de la comunidad"] = {
386441,
},
["Magma redoblante"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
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
["Gran Kinook"] = {
386505,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["Arcana crítica"] = {
386513,
},
["Consumo arcano"] = {
386515,
},
["[DNT] Interrupt Immunity"] = {
386517,
},
["[DNT] Ch 4 - Combat Phase Aura Negate"] = {
386519,
},
["[DNT] EAB Add"] = {
386524,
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
["Ascensión de la tormenta"] = {
386558,
},
["Montando a Taivan"] = {
386560,
},
["Báculo del expedicionario desgastado - Celeridad"] = {
386570,
},
["Aplicar botón de arpón"] = {
386573,
},
["Elección de esencia arcana"] = {
386574,
},
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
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
386605,
},
["Cólera maligna"] = {
386601,
386702,
},
["Pacto desesperado"] = {
386619,
},
["Pluma de ceniza"] = {
386622,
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
["Cadáver purificado"] = {
386639,
},
["Turning the Wheel - Quest Launch [DNT]"] = {
386641,
},
["Fate's Finale - Quest Launch [DNT]"] = {
386642,
},
["Desterrar superior"] = {
386651,
},
["Fisura en erupción"] = {
439021,
},
["Picking Up Vehicle Aura"] = {
386663,
},
["Icor de diablos"] = {
386664,
},
["[DNT]Centaur Spirits Fight Area Visual"] = {
386668,
},
["Oleada atmosférica"] = {
386669,
386673,
386706,
},
["Mantener polaridad"] = {
386674,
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
["Convocatoria primigenia"] = {
396480,
396491,
396498,
396505,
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
["Wounded Centaur [DNT]"] = {
386736,
},
["Hiperimpacto"] = {
386737,
},
["Aura de cachorro de nutria"] = {
386740,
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
["Channel: Carry Explorers League Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
386797,
},
["50% de salud"] = {
386804,
},
["Propulsiones de nitro revolucionadas"] = {
386806,
},
["Caída libre"] = {
386819,
424277,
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
386892,
},
["Pez escorpión lomogélido"] = {
386893,
},
["Anodín"] = {
386894,
},
["Pez garrote"] = {
386895,
},
["Blénido lakkamuk"] = {
386896,
},
["Desbloquear red adicional"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["¡Sí, chef!"] = {
386907,
386908,
},
["Patear roca"] = {
386909,
},
["Tótems forzatormenta"] = {
386915,
},
["Relámpago enfurecido"] = {
386918,
386919,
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
["Cosmetic - Holding a Tiny Stick"] = {
386987,
},
["¡Presión de vapor!"] = {
386989,
387451,
},
["¡Presión de agua!"] = {
386990,
387507,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["Pacto de la Madre de los diablillos"] = {
387541,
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
1270426,
},
["Tirar del centauro"] = {
387020,
},
["Brasas ardientes"] = {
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
["Furia de los nokhud"] = {
387039,
389947,
},
["Chisporroteo ferviente"] = {
387044,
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
["Bolsa de vientos furiosos"] = {
387094,
387117,
},
["Liderazgo alentador"] = {
387069,
},
["Liderazgo severo"] = {
387074,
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
["Mover viga pesada"] = {
387137,
},
["Cancelar Moviendo escombros pesados"] = {
387138,
},
["Mover viga"] = {
387139,
},
["Tiempo desatado"] = {
387142,
},
["Sobrecarga totémica"] = {
387145,
387147,
},
["Solo quedarán cenizas"] = {
387153,
},
["Fuego demoníaco iracundo"] = {
387166,
},
["Favor de los pactos"] = {
387617,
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
["[DNT] Bone Piles Visual"] = {
387190,
},
["Tallado de viento"] = {
387193,
387194,
},
["Cólera del ejecutor"] = {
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
468661,
},
["Aceleración bronce"] = {
387222,
},
["Infligidor de muerte"] = {
408376,
},
["Fortaleza primigenia"] = {
387225,
},
["Fluidez de movimiento"] = {
387230,
},
["Saeta onírica"] = {
419520,
419521,
425290,
425291,
},
["Enseñar taxinodos"] = {
387233,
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
["Armamento natural"] = {
387267,
},
["Legado de Gelidar"] = {
387270,
},
["Tauren Female - Holding Duck [DNT]"] = {
387272,
},
["Throw Infused Egg [DNT]"] = {
387274,
},
["Caos encarnado"] = {
387275,
},
["Botón para aplicar Recoger el sedal"] = {
387292,
1263606,
},
["Lanzar núcleo elemental"] = {
387309,
},
["Zona de concentración"] = {
387336,
},
["Golpe inmenso"] = {
387341,
387344,
},
["Púa tectónica"] = {
387343,
},
["Turn-In Ping Summons [DNT]"] = {
387358,
},
["Carne para la sopa"] = {
387361,
387367,
387370,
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
["Refrescarse"] = {
387379,
},
["Montar tienda de mercado"] = {
387382,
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
395057,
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
},
["Pacto vil"] = {
387432,
387437,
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
["[DNT]Falling Water - Targeting"] = {
387446,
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
["Grandes dientes afilados"] = {
387473,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["Armamentos antorianos"] = {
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
["[DNT]Summon Meat"] = {
387536,
416188,
420228,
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
388619,
},
["Trinchante qalashi"] = {
387572,
},
["Montar Girocóptero goblin"] = {
387575,
387577,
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
387612,
474085,
474152,
1216242,
},
["Réplica eólica"] = {
387793,
},
["Inspirar admiración"] = {
387631,
},
["Veredicto sellado"] = {
387640,
387643,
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
["[DNT] Tuskarr Rescue Event - 004"] = {
387663,
},
["Permanent Feign Death ( Large Dark Blood Pool, no anim)"] = {
387665,
},
["Kitten Time Bubble [DNT]"] = {
387666,
},
["[DNT] Cancel Caravan 1"] = {
387676,
393080,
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
["[DNT] Blubberwall's Fury"] = {
387687,
},
["[DNT] Blubberwall's Charge"] = {
387688,
},
["Estudiando notas de Carga de deconstrucción primigenia para tontos"] = {
387689,
},
["Estudiando notas de Desplazador gravitacional para tontos"] = {
387692,
},
["Descarga electromagnética 2000"] = {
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
387714,
387858,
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
["Ping Duckling Summons Universal (This One Works) [DNT]"] = {
387733,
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
["Manipulación temporal"] = {
387807,
},
["Timing Aura [DNT]"] = {
387816,
387817,
387818,
387819,
387820,
},
["Amuleto de espinas de pescado volador"] = {
387827,
},
["Red de pesca iskaareña"] = {
387828,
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
1234556,
1234561,
1235770,
1235771,
1236163,
1236164,
1255662,
1255663,
1258021,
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
1270331,
1270340,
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
394709,
},
["Golpes trituradores"] = {
388004,
393931,
},
["Cancelar viaje en Taivan"] = {
388021,
},
["Enseñanzas ancestrales"] = {
388023,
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
},
["[DNT] Hold Cauldron"] = {
388066,
},
["[DNT] Hold Meat"] = {
388071,
388073,
},
["Ring Out Bubble"] = {
388078,
388087,
388120,
390671,
},
["Jump to Platform [DNT]"] = {
388082,
},
["[DNT] Centaur Spirits RP Visual"] = {
388093,
},
["Viento destructor"] = {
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
["[DNT] Kid Eat SOUP"] = {
388190,
},
["Pisotón de fuego de jade"] = {
1268808,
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
401524,
},
["Cargar hachas"] = {
388217,
},
["Coalescencia reconfortante"] = {
388218,
388219,
},
["Aura de rastreo de alfazaque"] = {
388221,
},
["Summon Emberthal [DNT]"] = {
388226,
388227,
403554,
407450,
},
["Energizar a Vexamus"] = {
388230,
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
["Disparate de pescador"] = {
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
["Mensaje sellado con magia"] = {
388270,
},
["Baluarte de Nefarian"] = {
388271,
},
["Mochilas de explorador de expedición perdidas"] = {
388272,
},
["Extracción: Fuego despierto"] = {
388274,
},
["Expediciones de catalogación"] = {
388276,
},
["Expedicionario intrépido"] = {
388278,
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
["Reliquias de titán"] = {
388303,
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
["Ayuda de Kalecgos"] = {
388320,
394760,
396403,
},
["Espiras fracturadas"] = {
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
388394,
388554,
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
["Degradando"] = {
388387,
443223,
443224,
443225,
443226,
445892,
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
388486,
388507,
388515,
388522,
388526,
388527,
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
388453,
398696,
},
["Antorcha lanzallamas"] = {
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
["Proliferación reparadora"] = {
388508,
},
["Té de la abundancia"] = {
388517,
},
["Té de serenidad"] = {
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
["Misiles de carne"] = {
388575,
388584,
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
["Curación pacífica"] = {
388593,
},
["Hielo inmovilizante"] = {
388595,
388757,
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
388646,
388647,
388692,
389582,
},
["Saco regurgitado de tesoros de croa"] = {
388639,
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
396965,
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
["[DNT] Escape Rope"] = {
388756,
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
["Sobrestimulado"] = {
388805,
},
["Muro de tormenta"] = {
388807,
388808,
},
["Gracia de la grulla"] = {
388811,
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
388902,
1279418,
},
["Nokhudon Proving Grounds VO Cooldown Aura"] = {
388904,
},
["Caprichos del destino"] = {
388905,
},
["Incisión cercenante"] = {
388911,
388912,
},
["Push Potion [DNT]"] = {
388915,
},
["Embozo congelado"] = {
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
["Tótems robados"] = {
388926,
},
["Negasalto"] = {
388928,
388936,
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
["Festines de la comunidad"] = {
388961,
},
["Mordisco hediondo"] = {
388962,
},
["Relatos de los campeones colmillarr"] = {
388964,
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
389015,
},
["Alia Scene (DNT)"] = {
388993,
389004,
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
["Relatos de los campeones de las Islas Dragón"] = {
389024,
},
["Dual Weapon Visual Kolgar [DNT]"] = {
389025,
},
["Invocar trozos de geoda"] = {
389042,
389043,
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
389087,
389091,
389115,
},
["Grabación de holograma de fuego"] = {
389073,
},
["Zombificado"] = {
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
},
["Grabación de holograma de hielo"] = {
389089,
},
["Olor insoportable"] = {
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
["Kite Fall [DNT]"] = {
389100,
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
["Ala"] = {
389119,
},
["[DNT] End Story Ping"] = {
389121,
},
["Esquilado"] = {
389122,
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
["[DNT] End Story Ping - Scary"] = {
389137,
},
["Prisión primalista"] = {
389142,
389156,
},
["Fishing Net In Bounds [DNT]"] = {
389141,
},
["[DNT]Accelerated Aging"] = {
389147,
389299,
389309,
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
},
["Visión intemporal"] = {
389165,
389169,
},
["Crab Visual [DNT]"] = {
389167,
},
["Carne de musken abundante"] = {
389174,
},
["Puaj"] = {
389177,
},
["Llamas erráticas"] = {
389182,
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
["Arcane Mana [DNT]"] = {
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
["Horror tocado por el Vacío"] = {
389310,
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
["RP Scene Azureblade Defeat Convo"] = {
389365,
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
389624,
389625,
389626,
},
["Robo de vida regenerativo"] = {
389984,
389995,
389998,
},
["Velocidad hogareña"] = {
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
390112,
390113,
390114,
},
["Reserva de intelecto"] = {
390116,
390117,
390119,
},
["Fuerza sostenida"] = {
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
["Crear chispa de ingenio"] = {
389432,
},
["Ice Visual [DNT]"] = {
389436,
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
},
["Inundación gélida"] = {
389477,
},
["Brisa de correllanuras"] = {
390098,
390099,
390100,
},
["Aval de jinete"] = {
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
["RP Scene Telash Defeated Teleport"] = {
389491,
},
["Viento en contra"] = {
389495,
},
["Chispa de los primigenios"] = {
390529,
390579,
},
["Disyunción mental"] = {
389499,
},
["Prendedor de juramento del Vuelo Rojo"] = {
389501,
},
["Compañero bakar"] = {
396532,
396648,
},
["Tajo descuartizador"] = {
389505,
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
["Prendedor de juramento del Vuelo Negro"] = {
389516,
},
["Salto pesado"] = {
389517,
389524,
389529,
},
["Prendedor de juramento del Vuelo Azul"] = {
389521,
},
["Mazazo de piedra"] = {
389526,
},
["Escamas resistentes"] = {
389527,
389535,
396590,
},
["Ráfaga de escamas"] = {
389533,
434069,
},
["Prendedor de juramento del Vuelo Verde"] = {
389536,
},
["Escrito ardiente"] = {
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
390170,
390172,
390183,
390190,
396784,
},
["Escrito sapiencial"] = {
390215,
390216,
390217,
390219,
396791,
},
["Escrito congelado"] = {
390242,
390243,
390244,
390246,
396816,
},
["Escrito flotante"] = {
390247,
390248,
390249,
390251,
396818,
},
["Devoción ardiente"] = {
390340,
390341,
390342,
396822,
},
["Devoción terránea"] = {
390345,
390346,
390347,
390348,
396824,
},
["Devoción sapiencial"] = {
390222,
390224,
390227,
390229,
396811,
},
["Devoción congelada"] = {
390351,
390352,
390353,
396826,
},
["RTC: PAA (DNT)"] = {
389554,
},
["Devoción flotante"] = {
390357,
390358,
390359,
390360,
396848,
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
394747,
},
["Puños resonantes"] = {
389578,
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
["Auxilio aéreo"] = {
389610,
},
["Amigos pequeños"] = {
389611,
},
["Skybox Master"] = {
389622,
},
["Mentoría shikaar"] = {
389628,
},
["Relajación"] = {
389629,
400592,
427679,
1298312,
},
["Charco de sopa"] = {
389635,
390128,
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
["Hasta siempre, amigo"] = {
389672,
},
["Yugo aprisionador"] = {
389679,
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
["Cadenas de furia"] = {
389715,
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
["Kill Credit: Watcher Log Create Item Only"] = {
389738,
},
["[DNT] Flag Quest"] = {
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
["Portal to Azure Vault Boss 02"] = {
389770,
},
["Cosmetic Aura: Lasso [DNT]"] = {
389771,
1270783,
},
["[DNT] Dissolve"] = {
419119,
1314282,
},
["Portal to Azure Vault Boss 03"] = {
389773,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["Tiburón escalfado"] = {
389780,
},
["Adorno ilusorio: Fuego"] = {
389782,
393457,
},
["Oscuridad total"] = {
389783,
},
["[DNT] Flying Aura"] = {
389784,
},
["Portal de atajo"] = {
389786,
},
["Abusar de los débiles"] = {
389806,
},
["Evento privado"] = {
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
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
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
},
["Eyección piroclástica"] = {
389814,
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
1232413,
1232414,
1232415,
1232590,
1232596,
1232598,
1232645,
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
389981,
},
["[DNT] Ambush Event Conclusion"] = {
389983,
},
["Trituración de almas"] = {
389985,
1242284,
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
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["Furia cortante"] = {
389997,
},
["Motocicleta"] = {
390000,
},
["Tormento del rabioso"] = {
390123,
},
["Cetro de espectáculo: Fuego"] = {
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
["Invocaciones arcanas"] = {
390233,
},
["Cetro de espectáculo: Hielo"] = {
390273,
391197,
},
["Explosión de vísceras"] = {
390236,
},
["Plantar champiñón"] = {
390237,
},
["Inactive Vault Rune [DNT]"] = {
390238,
},
["Entrenamiento de águila"] = {
390250,
},
["[DNT] Zorig goes home"] = {
390254,
},
["Trigger Explosives (DNT)"] = {
390257,
392616,
},
["Comandante de los muertos"] = {
390264,
},
["Tiempos de la carrera de dracoequitación"] = {
390261,
390429,
},
["Espiral de devastación"] = {
390270,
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
},
["Bubbled Duckling Weekly Blocker [DNT]"] = {
390284,
},
["Surgimiento de agua"] = {
390293,
441746,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Schedule Mail [DNT]"] = {
390307,
},
["Géiseres gélidos"] = {
390323,
},
["Bird Intro Conversation"] = {
390325,
},
["Artificiero Manivela"] = {
390349,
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
["Aniquilación glacial"] = {
390422,
390424,
390425,
390432,
390433,
394466,
394468,
394469,
394471,
394472,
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
390517,
},
["Garras glaciales"] = {
390470,
},
["Marca del Ártico"] = {
390472,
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
391737,
},
["Pet Saver Area Trigger"] = {
390562,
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
["Llamado a la acción"] = {
390623,
},
["Domesticación de nutruks"] = {
390631,
},
["Purificar mejorado"] = {
390632,
},
["Grant +1 Currency: Renown 8"] = {
390634,
},
["Lluvia de destrucción"] = {
1297093,
1297102,
1297104,
1297105,
1297107,
},
["Archivo Azur: Brasathal y Telash se encuentran con Sindragosa"] = {
390637,
},
["Facción azur"] = {
390640,
},
["Puño monolítico"] = {
390644,
396317,
},
["Grant +1 Currency: Renown 10"] = {
390645,
},
["Remove Pepper Override Spell [DNT]"] = {
390648,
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
["Caza tectónica"] = {
390680,
390681,
390801,
394430,
394431,
394434,
},
["Pupila brillante"] = {
390684,
},
["Castigo doloroso"] = {
390686,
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
["Equilibrio crepuscular"] = {
390705,
390706,
390707,
},
["Falla flamígera"] = {
390715,
394832,
},
["Red adicional - Termas de los Dragones Rugientes"] = {
390723,
},
["Overload - Frigid (DNT)"] = {
390751,
390754,
390768,
390769,
},
["Aplastamiento de mamut"] = {
390766,
},
["Recuperación bendita"] = {
390767,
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
["Invocar añoñador - Oso de hielo primigenio"] = {
390789,
},
["10.0 Unique - Azure Span - Tuskarr - Triggered - Elite - Ice Bear (PN)"] = {
390793,
},
["Cancel Aura - Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390795,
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
390841,
390843,
},
["Vara de khaz'gorita rúnica"] = {
390825,
},
["Purgación"] = {
390832,
},
["Desgarro primigenio"] = {
390834,
391734,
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
},
["Dance! [DNT]"] = {
390870,
390871,
390901,
},
["Pinzas podridas"] = {
390940,
},
["Deslizadores acuáticos de Iskaara"] = {
390876,
},
["Coro curativo"] = {
390881,
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["Aliento de forja"] = {
390892,
},
["Burbujas de jabón"] = {
390894,
},
["Semillas de detonación"] = {
390912,
390915,
},
["Salva aberrante"] = {
390922,
390924,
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
391740,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
},
["[DNT] Watergliders - Override Button"] = {
390937,
},
["Invocar añoñador (Próximo festín)"] = {
390939,
},
["Cataclismo eléctrico"] = {
390943,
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
["[DNT] Cancel Spells - Eclipse Lake WQ 02"] = {
390966,
},
["Frenesí famélico"] = {
390968,
},
["Break Chains (DNT)"] = {
390973,
},
["Invocación primigenia"] = {
390986,
},
["Reticle [DNT]"] = {
390976,
},
["[DNT] Cancel Net - Eclipse Lake WQ 02"] = {
390985,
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
391020,
},
["Arcana algo estabilizada"] = {
391025,
},
["Orbe de arcana"] = {
391024,
},
["Garras primigenias"] = {
391037,
393617,
},
["Atmósfera convergente"] = {
391040,
},
["Channel: Earth Orb [DNT]"] = {
391041,
},
["Sangrado espantoso"] = {
391045,
},
["Pistola"] = {
391046,
391819,
},
["Fiesta de pesca colmillar dichosa"] = {
391052,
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
["Evitar selección"] = {
391100,
},
["Empujar bola de nieve"] = {
391103,
},
["Presencia siniestra"] = {
473206,
1288624,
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
},
["[DNT] Snowball Size"] = {
391119,
},
["Sombras penetrantes"] = {
1316791,
1316802,
1316803,
1316804,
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
391155,
395437,
},
["Mente maestra"] = {
391151,
},
["[DNT] Free Guard - Ping"] = {
391153,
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
395439,
},
["Bisquius Visual [DNT]"] = {
391170,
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
467066,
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
436759,
1245040,
1245042,
1250845,
1250847,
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
},
["Reflejos perfeccionados"] = {
391271,
1271964,
},
["Tempestad frígida"] = {
391272,
391376,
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
["Riesgo resbaladizo"] = {
391287,
},
["Dolor por la muerte"] = {
391288,
},
["Ofrenda de Merithra"] = {
391289,
},
["Chamuscado por crías"] = {
391292,
391533,
411734,
},
["Catarsis"] = {
391297,
391314,
},
["Fragmentación cristalina"] = {
391302,
},
["Fragmentación elemental"] = {
391304,
},
["Aparición cercana de Cathan"] = {
391307,
},
["Envuelto en envolturas"] = {
391312,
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
},
["Llamar cría obsidiana"] = {
391340,
},
["Ráfaga poderosa"] = {
391341,
},
["[DNT] Snowball Periodic Scale"] = {
391344,
},
["La Roca"] = {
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
},
["Tortura mental: demencia"] = {
391401,
},
["Kolgar Conditional Transform [DNT]"] = {
391405,
},
["Hochenblume"] = {
391406,
},
["Armonía de fuego de jade"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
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
391744,
461784,
},
["Hochenblume ventobarrida"] = {
391431,
},
["Saxifraga"] = {
391441,
},
["Wrath of the Sea[DNT]"] = {
391573,
},
["Amapola de burbujas"] = {
391444,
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
["Obsidian Inhale Trigger"] = {
391489,
},
["Embate escabroso"] = {
391491,
},
["Hochenblume en descomposición"] = {
391492,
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
391548,
421440,
1244546,
},
["Erupción de veneno"] = {
391539,
391611,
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
["Té de hojaplata y limón"] = {
411178,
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
["Disfraz de centauro barato"] = {
391608,
},
["Ensalada soñada druídica"] = {
412533,
},
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["Patada en el polvo"] = {
391627,
},
["KC: Campfire [DNT]"] = {
391630,
},
["Leche de cabra de Venrik"] = {
412535,
},
["[DNT] Dust Kick-up Passenger"] = {
391636,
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
["Frostbite's KC: Campfire Catch Up Aura [DNT]"] = {
391644,
},
["Pimientos rellenos con queso roquefort"] = {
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
},
["Disparo veloz"] = {
391651,
},
["Portal antiguo: Santuario Umbrío"] = {
391652,
},
["Pastel de poma picante"] = {
412537,
},
["Channel: Red Magic - Moving [DNT]"] = {
391654,
},
["Recogiendo Tintura dracónica"] = {
391658,
},
["Channel: Carry Bookstack [DNT]"] = {
391661,
391663,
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
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["Poderío obsidiana"] = {
391681,
},
["Eating Fish [DNT]"] = {
391687,
},
["Elimina 1 p. de energía de portal"] = {
391692,
},
["Bandeja de quesos taladorianos finos"] = {
412534,
},
["Purgar entradas"] = {
391694,
391699,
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
["Caparazón de magma"] = {
391765,
},
["La erupción del dragón"] = {
391769,
391770,
391771,
391772,
392540,
},
["¿Qué huele tan bien? ¿Eres tú?"] = {
391775,
},
["Ropero de capas infinitas"] = {
391777,
392003,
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
["Dragonwhelp Wear Hat: Witch [DNT]"] = {
391797,
},
["Cetro de espectáculo: Aire"] = {
391806,
393353,
},
["Cetro de espectáculo: Tierra"] = {
391807,
393369,
},
["Cetro de espectáculo: Orden"] = {
391808,
393373,
},
["Adorno ilusorio: Escarcha"] = {
393410,
},
["Adorno ilusorio: Aire"] = {
393415,
},
["Adorno ilusorio: Tierra"] = {
393422,
},
["Adorno ilusorio: Orden"] = {
393440,
},
["Xing-Ho, Aliento de Yu'lon"] = {
391843,
},
["Jing-Kang, Amabilidad de Chi-Ji"] = {
391857,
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
["Estalagmítica"] = {
391899,
391905,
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
["Fist Weapon Visual - Drakonid Breaker [DNT]"] = {
391901,
},
["[DNT] Shrink"] = {
391904,
},
["Carga carcajeante"] = {
391913,
391919,
},
["Emboscada elemental"] = {
391914,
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
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
},
["Escudo de aire custodio de Chispita"] = {
391973,
},
["Pipspark's Wind Shield of Protection Dummy"] = {
391976,
},
["Sobrecarga de oleada"] = {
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
394582,
},
["Boleadoras enredadoras"] = {
391999,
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
["Carga de Bronquillo"] = {
392009,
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
},
["Clima flameante"] = {
392018,
},
["Punto de ebullición"] = {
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
392045,
},
["[Raszageth Debug] Denergize Titan Prisons by 10%"] = {
392047,
},
["Clima terrenal"] = {
392056,
},
["Batalla dracónica"] = {
392057,
},
["Wind - centaur flavor [DNT]"] = {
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
392100,
},
["Serie de misiones: Montañismo"] = {
392092,
},
["Serie de misiones: Catalogación"] = {
392095,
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
392113,
},
["Wearing Hot Springs Lei [DNT]"] = {
392109,
},
["[DNT] Summon Snowman Base"] = {
392114,
},
["[DNT] Achievement Credit - Earth"] = {
392121,
},
["[DNT] Match Size"] = {
392122,
},
["Anca extrasazonada"] = {
412531,
},
["Abrazo del sueño"] = {
392124,
392146,
},
["Libro de teletransporte"] = {
392130,
392139,
},
["Dentellada vil"] = {
392131,
},
["Wearing a Mud mask [DNT]"] = {
392134,
},
["[DNT] Achievement Credit - Air"] = {
392140,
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
1295344,
},
["Patito aventurero"] = {
392158,
392246,
},
["Ejército represor"] = {
392161,
},
["Piedra de poder azur"] = {
392164,
392165,
},
["Rosa del valle"] = {
392170,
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
["Talismán de Sargha"] = {
392200,
392209,
},
["Barrido ventoso"] = {
392207,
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
["Pisotón primigenio"] = {
392222,
},
["[DNT] Fishing Rod Kill Credit"] = {
392231,
},
["[DNT] Carry Sack"] = {
392234,
},
["[DNT] Dracthyr Painting"] = {
392238,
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
},
["Caught in Water Trap [DNT]"] = {
392259,
392266,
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
["Tope de floración"] = {
392301,
},
["Tierra exuberante"] = {
392315,
},
["Water Trap Visual [DNT]"] = {
392316,
},
["Nado en el río"] = {
392321,
},
["Retirada cataclísmica"] = {
392324,
},
["Ultrafloración"] = {
392325,
},
["Cuerno sangriento"] = {
392330,
392332,
},
["Water Beam [DNT]"] = {
392333,
},
["Flagelo potente"] = {
392338,
392341,
},
["Puñetazo cataclísmico"] = {
392340,
392376,
},
["Despejando"] = {
392342,
412220,
1248676,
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
},
["[DNT] Have Book"] = {
392348,
},
["Dracthyr Wearing Sunglasses [DNT]"] = {
392350,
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
["[DNT] Dracthyr Initial Login (Template Only)"] = {
392377,
},
["Cura de la naturaleza mejorada"] = {
392378,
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
},
["Mandíbula tronadora"] = {
392395,
},
["Rebuscar tela de las Islas Dragón"] = {
392396,
},
["Cápsula de maná sellada con viento"] = {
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
["Ayuda a Haab"] = {
392422,
392429,
},
["Despertar tierra"] = {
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
["Setting Bait Catch-Up [DNT]"] = {
392477,
392478,
392479,
},
["Flema de escarcha"] = {
1262735,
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
["[DNT] Achievement Credit - Nesingwary 001"] = {
392501,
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
["Decharge Essence [DNT]"] = {
392523,
},
["Carga de salto de croacito"] = {
392525,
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
410643,
1306111,
},
["Ráfaga atronadora"] = {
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
["Navegar a Iskaara"] = {
392595,
},
["Nado en río"] = {
392596,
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
["Especialización en inscripción aprendida"] = {
392652,
},
["Especialización en peletería aprendida"] = {
392654,
},
["Especialización en minería aprendida"] = {
392655,
},
["Brinco devastador"] = {
392660,
},
["Máscara trofeo de djaradin"] = {
392661,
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
["Vórtice de hielo"] = {
392682,
},
["Kite Rope [DNT]"] = {
392683,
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
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["Jaula de almas vacía"] = {
392697,
},
["[DNT] Frost Tomb Warning Aura"] = {
392705,
392723,
},
["Unique Creature Ping - 2 (DNT)"] = {
392706,
},
["[DNT] Dragonspawn Taking Notes"] = {
392710,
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
392755,
},
["Aliento de tempestad"] = {
1293154,
1293155,
1293167,
},
["Salto de carnero"] = {
392762,
392764,
392765,
392766,
},
["Cancel Aura and Update Phase Shift"] = {
392769,
},
["A la espera de El Dragontina Rebelde"] = {
392770,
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
["[DNT] Create Timed Item"] = {
392814,
},
["[DNT] Destroy Timed Item"] = {
392815,
},
["Unique Creature - Aura (DNT)"] = {
392818,
},
["Tirar del arpón, Lava"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["Pandilla supercaparakhan"] = {
392827,
},
["Interact  (Summon Trained Magamammoth )"] = {
392830,
392831,
392834,
},
["Baño de barro"] = {
392833,
392836,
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
["[DNT] Block Test Phsyical/Magic - No Defense"] = {
392849,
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
["Bar Gossip Suppression [DNT]"] = {
392887,
},
["Channel: Blue Beam to Target [DNT]"] = {
392890,
},
["[DNT] Kul Tiras Tankard Cosmetic"] = {
392895,
},
["Endurecer montaña"] = {
392896,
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
414411,
},
["Conversation Aura: Talk Only - upper body [DNT]"] = {
392942,
396209,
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
["[DNT] Timed Aura - Check"] = {
392976,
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
["Marea agresiva"] = {
393006,
393013,
393023,
393025,
393026,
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
["Imposición de manos mejorada"] = {
393027,
},
["Lanzamientos furiosos"] = {
393029,
},
["Escudo sagrado mejorado"] = {
393030,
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
393204,
},
["Erupción de lodo"] = {
393143,
393149,
393207,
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
["Begin Misty Vale Stage 7AB Quests"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["Depositar huevo"] = {
393220,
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
["Aprendiz iskaareño"] = {
393254,
393255,
},
["Dirigir aprendiz"] = {
393261,
},
["[DNT] Dracthyr Visage F Painting"] = {
393264,
},
["Aliento de roca"] = {
408622,
413993,
413996,
414001,
414007,
414009,
},
["Happy Hornswog [DNT]"] = {
393269,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 3"] = {
393272,
},
["[DNT] Worldstate Event periodic"] = {
393275,
},
["[DNT] Instruct Apprentice - Override Button"] = {
393281,
},
["[DNT] Eclipse Lake - WQ 01 - Accept"] = {
393284,
},
["[DNT] Eclipse Lake - WQ 01 - Abandon/Complete"] = {
393286,
},
["Sabiduría de Khadin"] = {
393294,
},
["Dominador fraguahielo"] = {
393295,
},
["Sollozo"] = {
393301,
},
["Punición de llamas"] = {
393312,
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
["Despawn Missiles (DNT)"] = {
393329,
},
["Agresión implacable"] = {
393334,
393348,
393358,
393407,
},
["Tormenta concentrada"] = {
393532,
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
["Aliento desgarratierra"] = {
393367,
},
["Protocolo de desestabilización"] = {
393368,
},
["Guía de Cenarius"] = {
393371,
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
["Arremetida de viento"] = {
393412,
},
["Danza de viento"] = {
393413,
},
["Gran hacha de draconio"] = {
393416,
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
1232952,
},
["Trampa inversa"] = {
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
393526,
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
},
["Trampa de podredumbre"] = {
393527,
393545,
},
["Channel: Carry Bookstack Upper [DNT]"] = {
393530,
},
["Atmósfera congelante"] = {
393531,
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
},
["10.0 Sound"] = {
393541,
},
["Flagelo de vendaval"] = {
393547,
},
["Aliento de cadena de relámpagos"] = {
393556,
393564,
},
["Encendedor de cenicita"] = {
393573,
393576,
},
["Martillo de maestro"] = {
393853,
396958,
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
},
["Invocar núcleo de energía fragmentado"] = {
393600,
},
["Lanza de la montaña"] = {
393615,
393616,
393619,
},
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["Death Knight Unholy Class Set 4pc"] = {
394896,
},
["Ruptura montañosa"] = {
393667,
393669,
393671,
393676,
393680,
393694,
},
["Warrior Arms Set 4pc"] = {
393706,
},
["Trozacorazones"] = {
393718,
},
["Descenso de vendaval"] = {
393772,
393773,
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
["Floración lánguida"] = {
393744,
393750,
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
393842,
},
["Trituraalas qalashi"] = {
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
393893,
393896,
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
},
["Plataforma de salto titánica - Fuego a tierra"] = {
393883,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["Desesperación llameante"] = {
393886,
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
["Portal to Azure Vault Boss 01"] = {
393902,
},
["[DNT] All Whelpling Conditional Name Override"] = {
393904,
},
["Fragmentación titánica"] = {
393909,
393911,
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
["Comiendo banana"] = {
393938,
},
["Tejestrellas"] = {
393940,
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
["Desarenado"] = {
393978,
},
["[DNT]Stealth"] = {
393986,
393990,
393996,
394105,
},
["[DNT] Hold Bomb"] = {
393992,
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
["Habitante del Sueño"] = {
394065,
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
["[DNT] Flappucino Aura"] = {
394091,
},
["Esperando al Viejo Belfyr"] = {
394092,
},
["Polvo en el viento"] = {
394093,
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
},
["Zona aceptada"] = {
394163,
},
["[DNT] Gelikyr Kids Flavor Convos"] = {
394169,
},
["Al punto débil"] = {
394173,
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
["Propagando lanzamiento de esqueje"] = {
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
394268,
},
["Rajadura sañosa"] = {
394263,
394264,
394265,
},
["[DNT] Ensnaring Trap"] = {
394271,
},
["Pose de gólem"] = {
394274,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 02"] = {
394279,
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
["Ensartador acuático"] = {
394288,
},
["Marcado para la mrrrghhte"] = {
394291,
},
["Bubbled [DNT]"] = {
394297,
406721,
},
["Orden letal"] = {
394298,
},
["Llama inestable"] = {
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
["Estratagema secreta"] = {
394320,
},
["Estratagema engañosa"] = {
394321,
},
["Brillo tenue"] = {
394335,
},
["Púa salada"] = {
394336,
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
["[DNT] Hold Watering Can"] = {
394396,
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
["¡Regado!"] = {
394424,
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
["Barrera de la vigilante del linaje"] = {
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
["Life Pools Landing Timeline Scene Cancel [DNT]"] = {
394481,
},
["Review Box Used [DNT]"] = {
394484,
},
["Ráfaga bramante"] = {
454948,
},
["No es el bote que buscas"] = {
394490,
394491,
},
["Pisotón eruptivo"] = {
394508,
1221383,
},
["Brote volcánico"] = {
394496,
394499,
394502,
394503,
},
["Licuadora temporal"] = {
394544,
},
["Fuerza luminosa"] = {
394550,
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
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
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
["Cornada despiadada"] = {
394647,
},
["Rocío putrefactor"] = {
394654,
},
["Acumulación sísmica"] = {
394651,
},
["Enfermedad de intestinos grasosos"] = {
394658,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["Expulsar babas"] = {
394663,
394690,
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
["Storm Announcement [DNT]"] = {
394695,
},
["Aliado de la Luz"] = {
394714,
394715,
},
["Luz deflectora"] = {
394727,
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
["Raszageth Convo (DNT)"] = {
394740,
},
["Showdown (DNT)"] = {
394741,
},
["Messy Eating [DNT]"] = {
394744,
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
},
["Tajo de revés"] = {
394763,
},
["Destrucción arcana"] = {
394767,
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
["Ritmo del cervecero"] = {
394797,
},
["Rugido intenso"] = {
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
["Tierra inestable"] = {
394847,
426920,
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
["Tormenta inestable"] = {
394866,
396821,
},
["Descenso en picada bronce"] = {
394861,
},
["Machaque de huesos"] = {
394869,
394886,
},
["Estabilizar escarcha"] = {
394870,
394874,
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
},
["Hojas punzantes"] = {
394894,
},
["Arremetida colosal"] = {
394895,
394900,
},
["Embate ardiente"] = {
415408,
},
["Old Gods! [DNT]"] = {
394913,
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
["Luz de la creación"] = {
395998,
},
["Némesis del cielo"] = {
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
["Eye of the Storm VFX"] = {
394939,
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
["Estalactitas impactantes"] = {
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
["Infusión de las tormentas"] = {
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
395080,
395082,
395084,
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
["Mandilava"] = {
395112,
},
["Can Have Fallingwater Blessing Outside Misty Vale [DNT]"] = {
395120,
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
["Poder de ébano"] = {
411349,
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
395165,
},
["Cancel Pulling Weeds [DNT]"] = {
395170,
},
["Wearing Several Hot Springs Lei [DNT]"] = {
395171,
},
["Pellizco ardiente"] = {
395173,
},
["Display Campaign (DNT)"] = {
395176,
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
["Ráfaga de tormenta"] = {
395203,
395204,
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
395226,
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
1288300,
},
["[DNT] Colossal Causality - Death Cosmetic"] = {
395232,
},
["[DNT] Bloodelf hurt"] = {
395233,
1257109,
},
["Descarga verde"] = {
395244,
},
["Check Threat List for Wranglers [DNT]"] = {
395251,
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
["Flor onírica"] = {
395275,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["Cuero curioso"] = {
395282,
},
["Efecto de portal: Valdrakken"] = {
395287,
},
["Explorers Wagon Light Load [DNT]"] = {
395294,
},
["Embate titánico"] = {
395301,
},
["Catástrofe azur"] = {
395302,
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
["[DNT] RP Bed Jump"] = {
395320,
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
395361,
},
["Ser fragmentado"] = {
395351,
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
["Defensor de repetición"] = {
395368,
395370,
},
["Boss Emote to Wranglers [DNT]"] = {
395371,
},
["Proteger a Flynn"] = {
395373,
},
["Estampida primigenia"] = {
395378,
397086,
},
["Fatalidad giratoria"] = {
395385,
395386,
395387,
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
405751,
405752,
405759,
},
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["Botas pistopez"] = {
395436,
},
["Explosión de botas pistopez"] = {
395438,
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
},
["Vientos incesantes"] = {
395491,
},
["Relámpago salvaje"] = {
474019,
},
["[DNT] Back to the Seat of the Aspects"] = {
395502,
},
["Descarga de tiempo"] = {
395506,
},
["Devoratormentas"] = {
395887,
395889,
},
["Inferno viviente"] = {
395553,
},
["[DNT] Cosmetic Spawn State"] = {
395566,
},
["[DNT] Generic - 10s Fear"] = {
395582,
},
["Reconocimiento con los Colmillarr de Iskaara"] = {
395584,
},
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["Chillido de flacirabajo"] = {
395606,
},
["Cerradura congelada"] = {
395608,
},
["Cerradura ígnea"] = {
395610,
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
395643,
395645,
},
["Tormento arcano"] = {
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
395684,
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
["Gain Prize -  Toy  01"] = {
395726,
},
["Teletransporte: Valle de Alterac"] = {
395727,
},
["Anim Replacement Set"] = {
395732,
},
["Explorer Cat Hat [DNT]"] = {
395738,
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
["Furia inmortal"] = {
395819,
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
["[DNT] Hornswog Chorus Event Timer - Sound Only"] = {
395891,
},
["Lecho en erupción"] = {
395896,
398067,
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
["Aire lúcido"] = {
395932,
},
["Auto-Grant Talent [DNT]"] = {
395933,
395945,
},
["Invocar tótem necrótico"] = {
395934,
},
["Mutilación arrasadora"] = {
395942,
},
["Aura abrumadora"] = {
395944,
},
["Ráfaga purulenta"] = {
395947,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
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
["Soparvisión adecuada"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["Armamentos de calor virulento"] = {
395989,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["Picotazo sañoso"] = {
396007,
456147,
},
["Lágrimas de dolor"] = {
396009,
},
["Corriente descendente"] = {
396015,
},
["Ataque de ira"] = {
396018,
},
["Púas fundidas"] = {
396022,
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
["Falla flamígera mayor"] = {
396094,
396099,
},
["Defensa adamantina"] = {
396041,
1227345,
1240833,
},
["Hermanos de nido"] = {
396043,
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
["[DNT] Abandon Quest - Cancel Conversation"] = {
396080,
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
["Update Phase Shift and Zone Auras (Demon Creator)"] = {
396110,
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
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["Teletransporte: Templo del Dragón de Jade"] = {
473457,
473567,
},
["Raciones de calefacción personal"] = {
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
},
["Inspiración artística"] = {
396140,
},
["Completando obra maestra"] = {
396141,
},
["Sensación de superioridad"] = {
396154,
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
["Polen infundido"] = {
396171,
},
["Todo lo que brilla es oro"] = {
396210,
},
["Hueso saturado"] = {
396173,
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
["Montón de oro interesante"] = {
396213,
396214,
396215,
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
["Slip Away Land (DNT)"] = {
396237,
},
["Tierra"] = {
405656,
405657,
},
["Estandarte de expedicionario"] = {
408319,
409870,
},
["Sufrimiento mortal"] = {
396266,
},
["Petroembate mortal"] = {
396267,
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
396374,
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
["Tajo cegador"] = {
396360,
},
["Bomba de semillas"] = {
396362,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["Destrucción glacial"] = {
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
["Carnada de bakar"] = {
396383,
396387,
},
["Cristales endurecidos"] = {
396384,
},
["Estrellamiento glacial"] = {
396388,
},
["Granizo glacial"] = {
396393,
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
["Dolphins [DNT]"] = {
396413,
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
["Seleccionar bebida"] = {
396482,
},
["DNT - Valdrakken Accord - Rank 06 Unlock Quest"] = {
396490,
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
["Ipko Ghost Transform [DNT]"] = {
396547,
},
["[DNT] Send Event: Play ARTC"] = {
396554,
},
["Estandarte de guerra de ira"] = {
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
["Soñando con Glicinia"] = {
396593,
},
["Escarcha entumecedora"] = {
396595,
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
["Account Unlock Garrison Talents"] = {
396612,
},
["Mordedura destructora"] = {
396613,
},
["Fisura de tormenta"] = {
396801,
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["Revisar bolsa de bienes útiles"] = {
456663,
},
["DNT - Valdrakken Accord - Rank 12 Unlock Quest"] = {
396628,
},
["Mordisco pútrido"] = {
396629,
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
["DNT - Valdrakken Accord - Rank 21 Unlock Quest"] = {
396663,
},
["DNT - Valdrakken Accord - Rank 23 Unlock Quest"] = {
396664,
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
["Vuelo ambiguo"] = {
396690,
},
["DNT - Valdrakken Accord - Rank 27 Unlock Quest"] = {
396692,
},
["Fire Infusion [DNT]"] = {
396694,
},
["Golpes partetierra"] = {
396695,
396696,
396697,
},
["DNT - Valdrakken Accord - Rank 28 Unlock Quest"] = {
396701,
},
["DNT - Valdrakken Accord - Rank 29 Unlock Quest"] = {
396702,
},
["Ofrecer barril"] = {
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
["Clear Tracking"] = {
396773,
397589,
397591,
397614,
},
["Brutalidad terránea"] = {
396775,
},
["Equipo de desacople de artilugios"] = {
396777,
},
["Breakable Standing Scrubbing (Actually Loops)"] = {
396778,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["Escarcha rafagosa"] = {
396788,
396789,
396792,
396794,
},
["Foco arcano"] = {
396799,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
},
["Rugido partetímpanos"] = {
396805,
1271755,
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
1227501,
1227503,
1227518,
},
["Moco congelante"] = {
396823,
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
["Rasgadura esencial"] = {
396854,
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
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["Té anchan cerúleo"] = {
396867,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["[DNT]Water Bubble Reduction"] = {
396880,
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
396974,
},
["[DNT] In Bounds Heartbeat"] = {
396970,
396973,
},
["Comida compartida"] = {
396972,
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
["[DNT] Disable InGameNav Test"] = {
397015,
},
["White Out [DNT]"] = {
397016,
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
},
["DNT - Iskaara Tuskarr - Rank 26 Unlock Quest"] = {
397034,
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
["Atracción de gravilla"] = {
397128,
},
["[DNT] Boulder Roll"] = {
397136,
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
["[DNT] Boulder Vehicle Aura Area Trigger (OJF)"] = {
397159,
},
["[DNT] Boulder Explosion Aura Area Trigger"] = {
397160,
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
["Flag Weekly Tracking Quest [DNT]"] = {
397184,
},
["Water 2.0 Test 000"] = {
397196,
},
["[DNT] Static Discharge"] = {
397197,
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
["El Antro del Errante"] = {
397388,
},
["[DNT] Penalty Countdown"] = {
397389,
},
["Spawn FX [DNT]"] = {
397408,
},
["Dead FX [DNT]"] = {
397409,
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
},
["[DNT] Eagle Healing Spell"] = {
397460,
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
["(DNT) - Generic - Water Walk - No Visual"] = {
397459,
},
["Rugido abrasador"] = {
408620,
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
398838,
398854,
},
["[DNT]Summon Servant"] = {
397724,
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
["Géiser corrupto"] = {
397791,
397792,
397800,
},
["[DNT] Tainted Waters"] = {
397794,
},
["Cancel [DNT]"] = {
397805,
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
["[DNT] Aerial Buffet"] = {
397854,
},
["[DNT] Zephyr Slam"] = {
397868,
},
["Event Start Conversation [DNT]"] = {
397873,
},
["Cascada glacial"] = {
397893,
398216,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["Inundación impetuosa"] = {
397880,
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
["Portal Reactivated convo blocker [DNT]"] = {
397915,
},
["Boss convo blocker [DNT]"] = {
397920,
},
["Tecnoráculos"] = {
414539,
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
["[DNT] Frostwolf Fight Engaged"] = {
398059,
},
["Mejora de la llama y la tormenta"] = {
398065,
},
["Mejora del hielo y la tierra"] = {
398076,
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
["Trading Post Customer 4 [DNT]"] = {
398127,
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
1331714,
},
["Grito de angustia"] = {
398152,
398153,
},
["Forma de fúrbolg pielnevada"] = {
398155,
398157,
398158,
},
["[DNT] Drakefire Torrent"] = {
398156,
},
["Colocar tienda gnoll"] = {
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
398319,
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
["Bendición de Pielnevada"] = {
398293,
410507,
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
["Colocar tienda de mercado"] = {
398327,
398328,
},
["[DNT] To Tomb of Tyr"] = {
398330,
},
["Colocar tienda de la Expedición Dragontina"] = {
398332,
398333,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["¡Sobornado!"] = {
398343,
},
["Focusing Aura [DNT]"] = {
398348,
},
["Mordedura petrificante"] = {
398373,
},
["[DNT] Drakefire Control"] = {
398381,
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
["Ride Wind of the Isles Kill Credit Giver [DNT]"] = {
398402,
},
["Arrojar poción"] = {
398419,
},
["[DNT]Shatter Soul"] = {
398433,
398442,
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
["Departing (DNT)"] = {
398472,
},
["Llevar farol"] = {
398476,
408660,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["Presencia sobrecogedora"] = {
398486,
398511,
398518,
},
["Aguja de roca"] = {
398497,
456851,
1246773,
},
["Colmillo penetrante"] = {
398501,
449941,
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
411395,
},
["Aura de apretujón"] = {
398548,
},
["[DNT] Ping Birds G02"] = {
398549,
400547,
},
["Sent Event [DNT]"] = {
398663,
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
["Arrojar dispositivo apocalíptico"] = {
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["Portal a Bosque Canto de Cristal"] = {
398588,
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
["Escoria de llama de las sombras"] = {
398611,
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
398619,
398621,
398622,
399716,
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
1217929,
},
["[DnT] destroy amulet"] = {
398638,
},
["[DNT] Spawn Onyxia Visual"] = {
398641,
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
["ImmunePC"] = {
398697,
},
["[DNT] Ball Lightning"] = {
398701,
},
["[DNT] Encounter - Despawn unit if the summoner leaves combat (alive)"] = {
398702,
},
["Armas hambrientas de batalla"] = {
398704,
},
["Arma hambrienta de batalla"] = {
398705,
},
["Dispositivo de arco"] = {
398774,
},
["Balista antigua"] = {
398717,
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
["onInteract Toy 01 T2"] = {
398761,
},
["onInteract Toy 01 T3"] = {
398762,
},
["onInteract Toy 02 T1"] = {
398764,
},
["onInteract Toy 02 T2"] = {
398765,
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
420937,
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
["[DNT] Summon Zalethgos"] = {
398867,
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
409486,
409498,
410090,
410091,
410092,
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
["Barrier (DNT)"] = {
398982,
},
["Initiate Spec Traits On Spec Swap [DNT]"] = {
398986,
},
["[DNT] Summon Posidriss"] = {
398992,
},
["[DNT] Summon Belastrasza"] = {
398994,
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
["Remove Aura-Learn Special Recipes - Cooking Orc Heritage"] = {
399043,
},
["Pet Toy - Fetch Ball - Has Rubber Fish"] = {
399048,
},
["Pet Toy - Fetch Ball - Change Action Trigger"] = {
399049,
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
["[DNT] Catch Fish"] = {
399227,
},
["[DNT] Cosmetic Elemental Binding Water Chain Restraint - Rebel Dragonkin"] = {
399231,
},
["Place Toy 03 T2"] = {
399233,
},
["Place Toy 03 T3"] = {
399234,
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
["Scent Trail 1 area trigger"] = {
399297,
},
["[DNT] Conversation - Saurfang Message - Durak"] = {
399298,
},
["Señal de ensalmador"] = {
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
["[DNT] Mid-quest Clan Removal"] = {
399652,
},
["¡Pintura por todas partes!"] = {
399654,
},
["Ola de choque física"] = {
399655,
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
["Chuleta de talbuk grillada"] = {
399661,
},
["Bee Pollen Accept Aura [DNT]"] = {
399665,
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
["Magma embotellado"] = {
399687,
399688,
},
["[DNT]Slime Trail"] = {
399694,
},
["Lanzar comida para peces"] = {
399700,
},
["Convertirse en Olie"] = {
399696,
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
["Remolino arcano"] = {
399719,
},
["Vínculo elemental fallido"] = {
399720,
},
["[DNT] Summon Healing Wing"] = {
399727,
399728,
},
["Legado del león"] = {
399752,
},
["Legado de Draenor"] = {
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
["(DNT) Rolie Molie Olie: Override Spells"] = {
399747,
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
},
["Captured Event [DNT]"] = {
399952,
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
400336,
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
},
["Faltriquera de especias resplandeciente"] = {
400319,
},
["Piedra temblorosa amplificada"] = {
400323,
},
["Cangrejo que croa esquivo"] = {
400325,
},
["Marcador de cristal resplandeciente"] = {
400327,
},
["Cuero prístino reforzado"] = {
400328,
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
},
["Invocar sabueso humeante"] = {
400356,
432691,
},
["Tridente ceremonial antiguo"] = {
400357,
},
["Embate óseo"] = {
400358,
400362,
400371,
},
["Caja de voz gnómica"] = {
400359,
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
["Cometa morqut tradicional"] = {
400391,
},
["Baluarte de Voraxian"] = {
400396,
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
["Reubicación posicional"] = {
400424,
408285,
},
["Rayo infernal"] = {
400430,
400431,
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
["Ardiente y caliente"] = {
400441,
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
},
["Invocar a Durak"] = {
400469,
400470,
},
["[DNT] Out of Bounds"] = {
400471,
1279405,
1282447,
1286574,
},
["Recarga táctica"] = {
400472,
473522,
1301406,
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
462950,
462971,
},
["Plantar estandartes"] = {
400489,
400491,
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
470581,
},
["[DNT] Ping Birds G03"] = {
400532,
400548,
},
["Síntesis salvaje"] = {
400533,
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
["Exploradores"] = {
400562,
},
["Eon Dummy [DNT]"] = {
400564,
},
["Autoenraizarse - con demora"] = {
400566,
410982,
},
["Event Trigger [DNT]"] = {
400570,
},
["Vórtice arcano"] = {
1254342,
},
["Incense Burner Interacted [DNT]"] = {
400581,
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
["[DNT] Get Ingredients"] = {
400648,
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
["Dracoequitación"] = {
400666,
},
["Crear bufas"] = {
1270705,
},
["Crear brazales"] = {
1270716,
},
["[DNT] Tied"] = {
400677,
},
["Lluvia de devastación"] = {
400685,
},
["[DNT]Missing Incense Ghost Aura"] = {
400694,
},
["Pez globo con pimienta"] = {
400695,
400701,
},
["Afectado por llama de las sombras"] = {
400697,
400753,
407867,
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
["[DNT] Mark of Wind"] = {
400706,
},
["[DNT] Mark of Lightning"] = {
400707,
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
["[DNT] Begin Blubberwall's Charge!"] = {
400749,
400754,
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
400836,
},
["[DNT] Emberthal Scouts Kill Credit"] = {
400837,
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
["Burbujas flotantes"] = {
400898,
},
["Burbuja persistente"] = {
400900,
447024,
},
["Quedarse un rato"] = {
400903,
404338,
436178,
449068,
},
["[DNT] Whelp Race Clean Up"] = {
400904,
},
["¡Te atraparé!"] = {
400911,
400914,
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
["Arpeo empalador"] = {
406558,
},
["[DNT] Titan Radiation"] = {
400967,
},
["Attack [DNT]"] = {
400973,
400983,
406769,
409172,
409189,
},
["Energía drenada"] = {
400985,
},
["Blindaje de aceroinfernal"] = {
411919,
411922,
},
["Invocar proyección elemental"] = {
400987,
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
["Recuperación milagrosa"] = {
401043,
440674,
459151,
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
["Disolvente de piedras"] = {
401094,
401196,
},
["Vórtice de llama de las sombras"] = {
401096,
},
["Susurros siniestros"] = {
402765,
403588,
410827,
},
["Sobrecarga de tormenta"] = {
1249380,
},
["Acometida del fénix"] = {
401108,
407681,
},
["[DNT] Kat Test Spell"] = {
401111,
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
},
["Bestias corrompidas"] = {
401125,
},
["Traición salvaje"] = {
401126,
},
["Grito desesperado"] = {
401127,
1290984,
},
["Agarre salvaje"] = {
401128,
},
["Tótem de elemental de sombra"] = {
401129,
},
["Espíritu, agua y descomposición"] = {
401132,
404788,
404808,
404814,
409121,
},
["Cambio salvaje"] = {
405171,
},
["Danza del caos"] = {
401134,
405284,
405285,
},
["Aliento salvaje"] = {
404430,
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
402314,
426908,
},
["Radiancia fundida"] = {
409898,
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
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["Dispensador de bombas fuego de dragón"] = {
401201,
401208,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["Vacío interestelar"] = {
410667,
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
["Cólera de Fyrakk"] = {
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
["Moco dorado"] = {
401240,
},
["not sure"] = {
401247,
},
["Conversation: Ch05 Q02 Start [DNT]"] = {
401252,
},
["Estandarte atronador de los Aspectos"] = {
401262,
},
["En gesta"] = {
401255,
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
["¡Rompecombos!"] = {
401307,
},
["Contraalivio"] = {
401310,
401311,
},
["Carnicería de aceroinfernal"] = {
401328,
401331,
401335,
},
["Confiscar balista"] = {
401320,
},
["Cosmetic - Fish hits water Splash"] = {
401323,
},
["Eclosión de viboreznos"] = {
401341,
},
["Fauces incineradoras"] = {
401348,
401522,
404846,
},
["Ballista Destroy Self [DNT]"] = {
401351,
},
["Recuperación de época"] = {
411821,
},
["Propulsor dracónico experimental"] = {
401367,
},
["Unirse al equipo Dragontina"] = {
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
["Portal KC Ping [DNT]"] = {
401415,
},
["Air [DNT]"] = {
401416,
401430,
401435,
401438,
},
["Pisotón de arena"] = {
401421,
},
["Ocultar jugador"] = {
401426,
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
["Tierra retorcida"] = {
401456,
401796,
402902,
407731,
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
401469,
},
["Salud de pilar - Mayor"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["Red para caracoles"] = {
401486,
},
["Aislamiento"] = {
401493,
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
401527,
401531,
401598,
401603,
402165,
402171,
},
["Orbe cromático brillante"] = {
405620,
},
["Kill Credit: Primalist Portal [DNT]"] = {
401514,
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
["[DNT] Abandon Quest - Let the Healing Begin"] = {
401542,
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
402618,
417544,
},
["Aleteo ascendente"] = {
401671,
},
["Blandón de la Locura"] = {
401692,
},
["Tonel volado"] = {
401677,
1256058,
},
["Glifo de la Guja elegida"] = {
401756,
},
["Glifo del Armamento pesado"] = {
401773,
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
401854,
406729,
},
["Oleada relumbrante"] = {
401811,
401822,
},
["Blindaje de acero acoplable"] = {
401887,
},
["Garras terroríficas"] = {
404743,
404744,
406597,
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
["Succionar piedra de juramento"] = {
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
402117,
402127,
403288,
411369,
},
["Experimento aceitoso"] = {
402153,
},
["Torrente obsidiana"] = {
402170,
402225,
},
["Rayo de angustia"] = {
402187,
402191,
402219,
402253,
402260,
402299,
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
},
["Resonancia obsidiana"] = {
402221,
},
["Urna de conocimiento"] = {
402240,
402244,
},
["Cicatriz fundida"] = {
402421,
407517,
},
["Fragmento de aceroinfernal"] = {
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
["Vial de esencia esporífera"] = {
402636,
},
["Golpes incineradores"] = {
402748,
},
["Represalia brutal"] = {
402766,
402767,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["Púa destrozadora"] = {
402800,
402805,
402807,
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
["Agitación ardiente"] = {
402910,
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
["[DNT] 10.1 UG - Ch01 - D1 - Spot 1 (JSS)"] = {
402923,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 2 (JSS)"] = {
402924,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 3 (JSS)"] = {
402925,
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
["Piedra pastel difuminada"] = {
402955,
405257,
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
403007,
},
["Campeón bendito"] = {
403010,
},
["Foco de cristal"] = {
406518,
},
["Investigación olvidada"] = {
403013,
403014,
403015,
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
409453,
},
["Package Dropped - Kill Credit"] = {
403065,
},
["Forma de dragón de Ebisio"] = {
403068,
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
["Despawn Clones [DNT]"] = {
403104,
423101,
},
["[DND] Summon Vehicle"] = {
403114,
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
["Invocar argali anciano esquivo"] = {
403125,
},
["(DNT) Teleport to Dragon Nests"] = {
403129,
412077,
},
["[DND] Notify Player of Envoy Cooldown"] = {
403130,
},
["Formación astral"] = {
403484,
403490,
403493,
403496,
403510,
403527,
403623,
406974,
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
["Transform - Invisible [DNT] TO DEPRECATE"] = {
403204,
},
["Lava invasora"] = {
403206,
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
["Aplicando antídoto"] = {
403254,
},
["Cristal chato"] = {
403260,
403261,
403262,
403263,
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
["Restaurar emblema de llama de las sombras de Aspecto"] = {
403318,
},
["Humo caótico"] = {
403321,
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
408448,
411236,
411242,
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
["Llamado al sufrimiento"] = {
403386,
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
["Pirate Time [DNT]"] = {
403438,
},
["[DNT]Elimination Protocol"] = {
403440,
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
},
["Chisme"] = {
403451,
},
["Erupción catastrófica"] = {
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
409403,
},
["[DNT] Snail Up"] = {
403461,
},
["[DNT] Ping Emberthal 1"] = {
403463,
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
403508,
411298,
},
["Olfateo maestro de Pelimiel"] = {
403482,
403485,
},
["Aura: Use Grinding Wheel [DNT]"] = {
403494,
},
["Sentencia de justicia"] = {
403495,
},
["Ascensión cósmica"] = {
403505,
403766,
403769,
403800,
403807,
403822,
},
["Fervor de zelote"] = {
403509,
403512,
},
["Eternidad devastadora"] = {
403513,
403618,
403626,
404205,
405591,
406538,
},
["Invisibilidad de tirolina"] = {
403514,
},
["Abrazo de la nada"] = {
403525,
403526,
},
["Liquidar"] = {
403535,
403810,
1284932,
},
["Embate abrasador"] = {
406162,
406164,
406186,
406273,
408684,
408691,
411377,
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
405072,
405146,
405198,
405199,
406429,
408144,
408157,
408379,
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
["Muros de fuego infernal"] = {
403571,
403574,
},
["[DNT] Return to Aberrus"] = {
403582,
},
["Spawn Tracking Test - Despawn Summons (ICR)"] = {
403590,
},
["Invocar Azshara a cuerda"] = {
403615,
},
["Ventana de construcción: Caldero de vial dracónico"] = {
403616,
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
403710,
403722,
405422,
405425,
405482,
405483,
405485,
405486,
405497,
},
["La reina escarlata"] = {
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
},
["Fuerza de Wrathion"] = {
403735,
403736,
403738,
},
["Rugido ígneo"] = {
404975,
409853,
409854,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Destroyed"] = {
403742,
},
["KCtP: Brave 1 Saved [DNT]"] = {
403744,
},
["Meteoro ardiente"] = {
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
["El Atemporal"] = {
403773,
},
["Emanaciones ácidas"] = {
403776,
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
["Step 5A - Boss Arena Entered Conversation"] = {
403829,
},
["[DNT] 10.1 UG - Ch01 - C4 - C1 - Pylons Destroyed"] = {
403849,
},
["[DNT] Fishing Boss Spawn Spell"] = {
403854,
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
403964,
407936,
},
["(DNT) Play RTC"] = {
403909,
442339,
},
["[DNT] Enchanting Boss Spawn Spell"] = {
403911,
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
["Concentración profunda"] = {
403949,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["Martillo y yunque"] = {
403955,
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
403985,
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
["[DNT] Summon Scared Whelp"] = {
404009,
},
["(DNT) Start Conversation (Ignax)"] = {
404011,
1223257,
},
["Check Artifacts [DNT]"] = {
404013,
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
404068,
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
["Tanque fisurado"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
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
404113,
},
["Trozos de añoñador"] = {
404114,
},
["Aceite de hígado de skrog"] = {
404115,
},
["Polvo de pescado \"multiuso\" de Norukk"] = {
404116,
},
["Pasta de caballa fermentada"] = {
404117,
},
["Tinta de calamismal"] = {
404118,
},
["Cecina de cangrejo de isla"] = {
404119,
},
["Ojo de lubina"] = {
404120,
},
["Brúfalo de siete especias"] = {
404121,
},
["Argali a la dracollama"] = {
404122,
},
["Costillas de mamut con triple calcinado"] = {
404123,
},
["Pato al volcán"] = {
404124,
},
["Bayas verdes"] = {
404125,
},
["Fruta dragón fresca"] = {
404126,
},
["Arbustina jugosa"] = {
404127,
},
["Congelia sagital seca"] = {
404128,
},
["Papa de Ohn'ahra exquisita"] = {
404129,
},
["Masa de pastelería hojaldrada"] = {
404130,
},
["Polvo de cacao thaldrasziano oscuro"] = {
404131,
},
["Mezcla cuatro quesos"] = {
404132,
},
["Raciones: sorpresa de escórpido"] = {
404133,
},
["Raciones: sopa de almejas de Minahonda"] = {
404134,
},
["Raciones: estofado de los Páramos de Poniente"] = {
404135,
},
["Raciones: ají aliento de dragón"] = {
404136,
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
["Desafiar al hado"] = {
404195,
404197,
404240,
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
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["Fractura del Vacío"] = {
404246,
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
404294,
404305,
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
},
["[DNT] Cooking Boss Spawn Spell"] = {
404309,
},
["Quitando carne"] = {
404314,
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
404405,
404417,
},
["(DNT) Cancel Aura - B-b-bombs! In My Backpack?!"] = {
404386,
},
["Costumer"] = {
404387,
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
404649,
},
["Rugido provocador"] = {
404467,
423120,
},
["Estilo de vuelo: Estable"] = {
404468,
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
404689,
},
["Resplandor nulo"] = {
404691,
},
["Eliminando imagen"] = {
404510,
411047,
},
["Furia del Alto señor"] = {
404512,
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
["[DNT] Carry basket"] = {
404531,
},
["[DNT] Tyr Silver Hand"] = {
404532,
},
["Trampa eruptiva"] = {
404537,
404765,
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
408385,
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
["Create Jerky [DNT]"] = {
404580,
},
["Detonación de barrera"] = {
404585,
},
["[DNT] Snowball Animation Controller Aura"] = {
404590,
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
["Spawn Guard [DNT]"] = {
404623,
},
["Ciclón cortante"] = {
404626,
404630,
},
["Elemental de viento"] = {
404628,
},
["Energización de llama de las sombras"] = {
404632,
406719,
},
["[DNT] Wrathion Jump"] = {
404635,
},
["Succionar poder elemental"] = {
404642,
},
["Puñetazo sónico"] = {
404648,
404659,
404665,
404678,
},
["Todo a babor"] = {
404654,
404675,
},
["[DNT] Cancel Pull Aura"] = {
404656,
},
["[DNT] Sabellian Jump"] = {
404668,
},
["Bomba de humo de Effervesta"] = {
404671,
},
["Agarrar golondrina"] = {
404674,
},
["Pasarela"] = {
404677,
404679,
404685,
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
404711,
},
["[DNT] Void Cosmetics"] = {
404714,
},
["Ebyssian Cleanup - Wrathion [DNT]"] = {
404716,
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
["Corriente súbita"] = {
404737,
405215,
406025,
407255,
407256,
},
["Pulverización de Cataclysm"] = {
404740,
},
["¡AUCH!"] = {
404742,
},
["Instrumento de reprensión"] = {
404752,
},
["Shimmermaw Trigger [DNT]"] = {
404761,
},
["Destroy [DNT]"] = {
404763,
413132,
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
["Aplastamiento de tierra"] = {
404780,
404938,
},
["Fyrakk se aproxima"] = {
404790,
421621,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["[DNT] Invis Tyr"] = {
404810,
},
["Saloma terrorífica"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["Fluir del agua"] = {
404915,
},
["[DNT]Trigger Queen to Walk"] = {
404823,
},
["[DNT] Root Self Cancel (Sabellian)"] = {
404832,
},
["Gather Evidence [DNT]"] = {
404842,
},
["Resistencia al viento"] = {
404853,
},
["Aumento de aura de velocidad por daño"] = {
404856,
},
["Cuidador de esporas"] = {
405727,
405728,
405729,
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
["[DNT] Paint Pool"] = {
404918,
},
["Andanada de géiseres"] = {
404919,
404924,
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
["[DNT] Root Self Cancel (Wrathion)"] = {
404956,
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
407452,
408559,
412045,
413550,
1232578,
1292506,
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
405764,
405765,
405766,
},
["Sombrero putrefacto"] = {
405081,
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
["Maleficio carcinológico"] = {
406675,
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
["[DNT] Summon Chilled Squirrel"] = {
405145,
},
["Test Spell 1 [DNT]"] = {
405162,
415420,
1223653,
1231365,
},
["Fijación fatal"] = {
405166,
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
405204,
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
["[DNT]Banish Nevroll"] = {
405234,
},
["Sytorian Death [DNT]"] = {
405239,
},
["Teleport to Reorient Player [DNT]"] = {
405254,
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
["Triturador arcano"] = {
405281,
405341,
},
["¡Chac, chac!"] = {
405288,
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
["Rugido sísmico"] = {
405332,
405336,
405349,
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
["Infusión esmeralda"] = {
405352,
},
["Drop Shield [DNT]"] = {
405354,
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
405421,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["Conflagración opresiva"] = {
407293,
},
["Destrucción táctica"] = {
405438,
406202,
406205,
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
405446,
},
["Infusión prismática"] = {
405451,
},
["Infusión primordial"] = {
405453,
},
["Infusión de piedra"] = {
405455,
},
["Trampas de fuego de dragón"] = {
405459,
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
405600,
410019,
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
["Elegir a Rosy"] = {
405506,
},
["Elegir a Baboso"] = {
405523,
},
["Elegir a Gregg"] = {
405529,
},
["Monk Windwalker 10.1 Class Set 4pc"] = {
405544,
},
["Priest Holy 10.1 Class Set 2pc"] = {
411097,
},
["Warrior Arms 10.1 Class Set 4pc"] = {
410191,
410694,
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
405676,
405678,
405679,
405689,
405690,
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
["Adorno ilusorio: Esporas"] = {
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
},
["Check for Players - 100 Yards - Checks Channel"] = {
405700,
},
["Llama de las sombras turbulenta"] = {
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
["Ofrecer presea hakkari morada"] = {
405738,
},
["Ofrecer presea hakkari naranja"] = {
405739,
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
["Carrying Body [DNT]"] = {
405782,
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
["[DNT] Whelp Daycare - Whelp Racing - Red - Launch (OJF)"] = {
405848,
},
["Regalar ficha"] = {
405853,
},
["[DNT] Has Thrown Jar of Gravel Recently"] = {
405855,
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
405891,
405912,
406130,
411125,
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
["Sombras derrumbadas"] = {
405939,
},
["Descenso iracundo"] = {
405961,
406059,
},
["Corte temporal"] = {
405944,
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
["Premonición ancestral"] = {
405960,
},
["Aliento de tierra"] = {
405962,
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
["Marcar ubicación de Roboalarma"] = {
406103,
},
["¡Cava aquí!"] = {
406104,
},
["Drogbar servicial"] = {
406105,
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
["¡Botín robado!"] = {
406142,
473536,
},
["Inspeccionando botín"] = {
406143,
473535,
},
["Explosión de lava de las sombras"] = {
406332,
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
406322,
},
["Corazón del cruzado"] = {
406154,
},
["Enseñanzas de la Luz"] = {
406156,
},
["Auxilio divino"] = {
406158,
},
["Vórtice de lava"] = {
406160,
},
["Cámara de catalogación dragontina"] = {
406174,
406175,
406176,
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
["[DNT] Talking Head Conversation Step 20"] = {
406211,
},
["Ráfaga de sanación"] = {
406217,
},
["Scene Over [DNT]"] = {
406223,
406239,
406245,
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
["S1 - Battle RP Starts, Boss Conversation"] = {
406249,
},
["Evidence Marker [DNT]"] = {
406256,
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
418095,
418113,
418114,
433832,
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
1237936,
},
["[DNT] DEBUG - Break Chain"] = {
406353,
},
["Totem Missiles [DNT]"] = {
406355,
406379,
},
["Aliento de llama de las sombras"] = {
421925,
449494,
},
["[DNT] DEBUG - Ignara Flight Paths"] = {
406371,
},
["Maestría: Caminante del tiempo"] = {
406380,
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
["Motas del olvido"] = {
406416,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["Impacto aplastante"] = {
406431,
406806,
},
["[DNT] Balloon Ride End"] = {
406437,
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
},
["Remove Feast Aura [DNT]"] = {
406456,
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
["Asalto azur"] = {
406529,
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
["Timeline Scene [DNT]"] = {
406563,
419135,
},
["Dragon Breath [DNT]"] = {
406574,
406575,
},
["Miasma ardiente"] = {
406587,
},
["Llamar a Ignara (Norte)"] = {
406590,
},
["Llamar a Ignara"] = {
406591,
},
["Miasma ruin"] = {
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
["[DNT] Have Disguise"] = {
406638,
},
["Sufrimiento digno"] = {
406640,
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
["10.1 - Professions - Blacksmithing - Legendary - Unlearn Crafter Legendary Recipe"] = {
406684,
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
["Invocar aventurero"] = {
406733,
},
["Fuera de lugar"] = {
406734,
407521,
411215,
1234552,
1234553,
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
["[DNT] Despawn Djaradin Elder World Bosses"] = {
406751,
},
["Magmabola"] = {
406757,
408517,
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
1257799,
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
["Marcar pasajero 4"] = {
406867,
},
["Respuesta de urgencia"] = {
406869,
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
["Quitina regenerativa"] = {
406907,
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
413642,
414383,
415787,
415804,
415806,
415808,
417407,
417470,
417471,
417483,
417502,
417865,
419943,
420020,
420738,
420773,
421079,
424299,
454826,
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
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["Invocar orbe de defensa automatizado"] = {
407004,
},
["Bomba de polaridad para tontos"] = {
407006,
},
["Vendaval vigoroso"] = {
407009,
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
407219,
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
407041,
},
["Disparar miko"] = {
407045,
},
["Arrojar ingrediente"] = {
407047,
},
["[DNT] Summon Smelly Bag"] = {
407052,
414398,
},
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["Llamas reverentes"] = {
407060,
407061,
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
407515,
},
["Ambush Start 001"] = {
407091,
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
410984,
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
["Kill Credit: Wave Start [DNT]"] = {
407188,
},
["Recuerdos antiguos de joyería"] = {
407194,
},
["Recuerdos antiguos de ingeniería"] = {
407195,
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
["Furia de los antiguos"] = {
407245,
407258,
},
["Remolino de bananas"] = {
407250,
1240350,
},
["Kill Credit: Wave Complete [DNT]"] = {
407252,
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
["Wrathion Walkaway - Kill Credit"] = {
407291,
},
["Leave Vehicle Ping Summons [DNT]"] = {
407301,
},
["Cosmetic - Void Elemental Spawn [DNT]"] = {
407305,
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
["[DNT] Slow 60%"] = {
407403,
},
["[DNT] 3 Current Bounces"] = {
407427,
},
["Potenciada"] = {
407429,
},
["[DNT] 4 Current Bounces"] = {
407439,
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
["Titan Vault Personal Phase 2"] = {
407473,
},
["Despawn Personal Phase 2"] = {
407474,
},
["Golpe de templario"] = {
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
},
["Rivalidad potenciada"] = {
407563,
407567,
},
["[DNT] Mushrooms in Box Visual 7"] = {
407565,
},
["Corriente llameante"] = {
466556,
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
},
["Lava espumosa"] = {
407606,
407607,
407622,
407629,
411825,
},
["Transferencia maligna"] = {
413454,
413468,
415108,
415121,
415139,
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
428473,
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
},
["Channeling Earth [DNT]"] = {
407696,
},
["¡Kabum!"] = {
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
407842,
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
["Planear el futuro"] = {
407866,
420358,
},
["Anacronismo"] = {
407869,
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
407887,
},
["Rocas de drogbar"] = {
407896,
},
["[DNT]Effie Clues Kill Credit"] = {
407898,
},
["Piedras de drogbar"] = {
407904,
407907,
},
["[DEP]"] = {
407905,
},
["¡Entrega!"] = {
407908,
407910,
},
["[DNT]Cancel Aurantia Guardian"] = {
407909,
},
["Poderío de los drogbar"] = {
407913,
407914,
},
["Caos de kóbolds"] = {
407916,
},
["Destrucción de ébano"] = {
408270,
408420,
},
["Whelpling Shadowflame Crest Fragment Acquisition Kill Credit [DNT]"] = {
407922,
},
["Reflujo"] = {
1271740,
},
["[DNT] Kiln Tempering"] = {
407928,
},
["Annuna"] = {
414181,
},
["(DNT) Kill Credit - Dragon Nests Cage Opened"] = {
407941,
},
["Cohetes de llama de las sombras"] = {
408011,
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
["Tierra hendida"] = {
407979,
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
},
["Burning Eyes [DNT]"] = {
408012,
},
["Burning Breath [DNT]"] = {
408016,
},
["[DNT]Final Aurantia Move Spell"] = {
408033,
},
["[DNT] Talking Head Conversation Step 2b"] = {
408037,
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
458742,
1320809,
},
["[DNT] Complete Treasure Mouse 2"] = {
408065,
},
["[DNT] Complete Treasure Mouse 3"] = {
408068,
},
["[DNT] Complete Treasure Mouse 4"] = {
408069,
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
["Burner Interact Blocked [DNT]"] = {
408082,
},
["Tomar llave de baúl"] = {
408086,
},
["Palabras debilitantes"] = {
408087,
},
["Enfermedad debilitante"] = {
408089,
},
["Enjambre debilitante"] = {
408090,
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
["Aura rodante"] = {
408101,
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
["Velo rasgado"] = {
410822,
},
["[DNT]Aura for POI Blob Condition A Bitter Pill to Swallow"] = {
408137,
},
["[DNT]Cancel Dead Swallow Aura"] = {
408138,
},
["Mostrar músculos"] = {
408143,
},
["[DNT] Crystal Visual"] = {
408145,
466156,
},
["[DNT] Revert Tutorial status"] = {
408148,
},
["Aberrus Entrance RP Conversation Scene 11"] = {
408152,
},
["Aberrus Entrance RP Conversation Scene 13"] = {
408154,
},
["07b - final credit"] = {
408155,
408156,
},
["Aberrus Entrance RP Conversation Scene 14"] = {
408162,
},
["Aberrus Entrance RP Conversation Scene 15"] = {
408164,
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
["Remove DoTs"] = {
408217,
416134,
416136,
},
["[DNT] Test Sound Infinite Dragon Channel Beam"] = {
408235,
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
["Demonios dominantes"] = {
408256,
},
["Salverun"] = {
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
["[DNT] Blue Crystal Visual"] = {
408274,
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
["[DNT] Water Bubble Channel Omni"] = {
408287,
},
["Broche de acero ensombrecido"] = {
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
["Burning Ice Water Visual"] = {
408315,
},
["Venda de combate infundida con esporas"] = {
408316,
},
["Esporicapa ondulante"] = {
410233,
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
["Rodela de impacto ensombrecida"] = {
410227,
},
["Retroceso de hora de dormir"] = {
408327,
},
["Ping Passenger 2 [DNT]"] = {
408331,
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
408372,
408373,
},
["Furia de la vermis de escarcha"] = {
408368,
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
},
["¡Brillo!"] = {
408460,
},
["[DNT] Glimmerfish Trigger Area"] = {
408465,
412007,
412008,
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
413395,
},
["Puntos de desafío"] = {
408590,
},
["Step 4 Combat Critical  (DNT)"] = {
408594,
},
["Time of Day (DNT)"] = {
408597,
},
["10.1 Underground - Campaign - Ch 6 - Wrathion Seated COSMETIC (SMART)"] = {
408606,
},
["Globo sondaluz"] = {
408984,
},
["Fragmento de cristal volátil"] = {
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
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
408903,
},
["Vientos de vida"] = {
408626,
},
["Water Nova [DNT]"] = {
408628,
},
["[DNT] Whelp Dash"] = {
408629,
408759,
},
["Talismán de magma dracoforjado"] = {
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
["Ride Aura Seat 1 - For Sabellian"] = {
408666,
},
["[DNT] Flag Remaining NPE Tutorial Complete"] = {
408669,
},
["Q07b - Start, Spawn Bait"] = {
408672,
},
["Guardia de hierro"] = {
408676,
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
["[DNT] Test Sound Shadowflame Channel Beam"] = {
408726,
},
["[DNT] Test Sound Shadowlava Channel Beam"] = {
408727,
},
["[DNT] Test Sound Shadowlava Channel Omni"] = {
408729,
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
["Vuelo Carmesí"] = {
408760,
},
["Agotamiento rubí"] = {
408761,
},
["Tótem volcánico"] = {
1228141,
1228162,
1230340,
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
["[DNT] Channel to Totem"] = {
408812,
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
["Cebo de magma ancestral"] = {
408912,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["Tocar tambores de cuero feral"] = {
408918,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["[DNT] Reverse Cast Ride Seat 1 - Wrathion"] = {
408925,
},
["[DNT] Random Event Cooldown"] = {
408935,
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
["Q09 - Market Event"] = {
408974,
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
["Q09 - Boxers - Fight Offer Ping"] = {
409008,
},
["[DNT] Holding Shovel"] = {
409015,
},
["Desenterrado por el terremoto"] = {
409019,
},
["Rambling with Rupert - WQ [DNT]"] = {
409020,
409021,
},
["Emergencia de olfatopo"] = {
409029,
},
["Hundimiento de olfatopo"] = {
409031,
},
["[DNT]Worldstate checker"] = {
409033,
},
["Saeta de desplazamiento"] = {
409036,
409037,
410737,
},
["Threat Ping [DNT]"] = {
409043,
1283315,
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
["[DNT] Invisibility Channel"] = {
409072,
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
},
["[DNT] Cancel Stun"] = {
409141,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT] - PH"] = {
409146,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT] - PH"] = {
409148,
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
["Conferir recuerdos antiguos"] = {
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
409296,
},
["Personal Detection Area Trigger [DNT]"] = {
409262,
},
["Recuperar esfera"] = {
409264,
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
["Q09 - Start Drogboxer Sparring"] = {
409310,
},
["Start Excavation Ping (DNT)"] = {
409312,
435221,
435226,
},
["[DNT] Channel to Major Find"] = {
409314,
},
["Stop Excavation Ping (DNT)"] = {
409316,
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
["Infusión sagrada"] = {
409342,
409343,
409681,
410680,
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
["Mareaquas"] = {
462424,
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
409415,
},
["Sombras y llamas"] = {
409385,
1221695,
1221698,
1222390,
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
409600,
410762,
},
["El llamado de la voz"] = {
409442,
},
["Voz de la estrella silenciosa"] = {
409443,
411780,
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
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["Yelmos de draco"] = {
409471,
},
["Alma afligida"] = {
409489,
},
["Palabra inspirada"] = {
409479,
},
["Filos envenenados"] = {
409587,
},
["Convo [DNT]"] = {
447147,
447163,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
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
["Ataduras oscuras"] = {
409585,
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
["Compensación de expedición"] = {
409646,
},
["Preparando..."] = {
409650,
438979,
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
["Esencia de fuego"] = {
409679,
},
["Encantamiento de fuego"] = {
409683,
},
["Congelación de las sombras"] = {
409685,
},
["Esencia de sombra"] = {
409688,
},
["Encantamiento de sombra"] = {
409690,
},
["Estratega paciente"] = {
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
458036,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["Temperamento glacial"] = {
409772,
},
["[DNT] Throw Seeds"] = {
409773,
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
1265413,
1269188,
},
["[DNT] Neltharion Stats"] = {
409970,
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
["Energía de llama de las sombras"] = {
410073,
},
["Vitalidad de dentealma"] = {
410082,
},
["Disonancia del vacío"] = {
410088,
},
["Beber drogbar"] = {
410128,
},
["Tom"] = {
410130,
},
["Jarra lanzada"] = {
410133,
},
["Estofado picante de Fiary"] = {
410135,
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
411205,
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
["Barrera radiante"] = {
410249,
},
["Destino peligroso"] = {
410253,
},
["Señor supremo"] = {
410260,
1281364,
1281365,
},
["Refrigerio atroz"] = {
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["Vacío incesante"] = {
410270,
1257597,
1257599,
1257602,
1257604,
},
["Invocar ayudante drogbar"] = {
410273,
410274,
410282,
410283,
},
["Trozo de Carne"] = {
410279,
410286,
},
["Ratón olfateador"] = {
410280,
},
["Por los cuernos"] = {
410284,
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
["Cayada de llamas"] = {
410351,
410353,
},
["Extender tiempo"] = {
413924,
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
["Tormento incesante"] = {
410511,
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
["Ascuas descendentes"] = {
410537,
410538,
421329,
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
410615,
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
},
["Prolongar vida"] = {
410687,
},
["Conducto destrozado"] = {
410889,
},
["Expectación ardiente"] = {
410692,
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
["Powered [DNT]"] = {
410778,
410779,
},
["[DNT] Wagon Area Trigger"] = {
410780,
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
411152,
},
["Marcador de objetivos de múrloc"] = {
410795,
},
["Hedor caótico"] = {
410800,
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
1216458,
},
["Guardian Protection [DNT]"] = {
410851,
},
["Movimiento del huevo"] = {
410852,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["Golpe de desplazamiento"] = {
410875,
},
["Ebyssian Transform: Dragon -> Visage - NO ROAR VERSION [DNT]"] = {
410877,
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
417403,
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
413964,
413965,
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
410968,
413294,
},
["[DNT] Dirt Mound"] = {
410954,
},
["Newsy Balloon [DNT]"] = {
410956,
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
["Nubarrón protector"] = {
411000,
},
["Estrella de hundecielos"] = {
411016,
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
1235099,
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
["Bomba de olor"] = {
411112,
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
["[DNT] Summon Sovenir Bag (MDE)"] = {
411142,
},
["Burbujas"] = {
411145,
411168,
411169,
421484,
439954,
452485,
463209,
463233,
},
["Erupción de oro"] = {
411161,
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
["La llama de Ignara"] = {
411230,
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
["[DNT] Whimsical Whiff"] = {
411294,
},
["Murciélago ruidoso y enfadado"] = {
411304,
},
["Desembuche lítico"] = {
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
["Alimentar a Magmorax"] = {
411368,
},
["Invocar dúo de espíritus djaradin"] = {
411373,
},
["Imagen de Neltharion"] = {
411388,
411389,
},
["Cristal vil potenciado"] = {
411398,
411456,
},
["Bofetada espectral"] = {
411404,
},
["Tromba espumosa"] = {
411596,
411597,
411604,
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
["Ataques de Fyrakk: Precarga de humo"] = {
411463,
},
["Caracolitis"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Scan Target Cancel [DNT]"] = {
411475,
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
["Lanzar cristal vil"] = {
411570,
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
["Topodora 3000"] = {
411588,
411589,
},
["Recientemente escaneado"] = {
411592,
},
["[DNT] Kagni Visuals"] = {
411599,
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
["Frost Orb [DNT]"] = {
411645,
},
["Fire Orb [DNT]"] = {
411646,
},
["[DNT] Candle Visual"] = {
411651,
},
["Seated (Ground) Talk>Talk [DNT]"] = {
411654,
},
["Conversation Aura: Seated Talk - Niffen [DNT]"] = {
411655,
},
["Argumentos firmes"] = {
411658,
411667,
},
["Baa'lial"] = {
411660,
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
["Combinar fragmentos"] = {
411838,
},
["[DNT] Disarm"] = {
411741,
413609,
420662,
420675,
},
["Visión total"] = {
411745,
421141,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["Fragmentos de elementium"] = {
411748,
411749,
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
["Visual: Wrathion Reading [DNT]"] = {
411766,
},
["[DNT] Wrathion Tome - Gives To Player"] = {
411771,
},
["Dejar pelota de lava"] = {
411776,
},
["[DNT] Q02 - Despawn Clone"] = {
411779,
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
["Anillo llameante de alarde"] = {
411826,
},
["[DNT] Pylon Knockback"] = {
411796,
},
["[DNT] Honeypelt Throws Bait"] = {
411797,
},
["Mota de Nasz'uro"] = {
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
411839,
},
["Q05 - Fin de escena EeTR"] = {
411844,
412616,
},
["[DNT] Swimming in Lava"] = {
411857,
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
["Bote de sombras"] = {
411902,
411903,
},
["Bote de llamas"] = {
411906,
411909,
},
["Grand Vizier Ertan VFX"] = {
411915,
},
["Emisión de fuego aterrador"] = {
411918,
},
["Aceroinfernal destrozado"] = {
411921,
},
["Fauces perforadoras"] = {
411923,
411924,
},
["Elevación cósmica"] = {
411927,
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
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["Escamas recogidas"] = {
411984,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Cosmetic Visual [DNT]"] = {
421433,
},
["Ataque cuerpo a cuerpo tempotenciado"] = {
412011,
412017,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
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
["Light Trigger - Player"] = {
412037,
},
["¡Aparece el Goblin del tesoro!"] = {
412038,
},
["Carga de lava"] = {
412047,
423406,
},
["Light Maintain Aura - Player"] = {
412048,
},
["Desgarratiempo"] = {
412065,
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
["Pisotear criatura"] = {
412094,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["Estudios sísmicos"] = {
412105,
412119,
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
418418,
418435,
},
["Golpe temporal"] = {
412135,
412136,
412137,
412138,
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
412186,
412187,
412213,
},
["Gigaexplosión de electricarga"] = {
412200,
},
["Tormenta de arena envolvente"] = {
412212,
412215,
412238,
412242,
412244,
412708,
412709,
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
["Vigía de sanación herido"] = {
412229,
},
["Carrera al cajón"] = {
412241,
},
["Desplazamiento arcano"] = {
412252,
412275,
412276,
},
["Luz persistente"] = {
412265,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["Tormenta de flama oscura"] = {
412288,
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
["Plumas de flama oscura"] = {
412313,
412332,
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
["Iluminar objeto personal (5 cargas)"] = {
412347,
},
["Gasa temporal potenciada"] = {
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
412361,
},
["Luz de Attica"] = {
412363,
426361,
},
["Tierra destructiva"] = {
412366,
412372,
412394,
420476,
420477,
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
["[DNT] Molten Vortex"] = {
412407,
},
["Fuera de juego"] = {
412408,
},
["Alquimia gastronómica"] = {
412414,
},
["Rádula cristalina"] = {
412420,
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
412462,
412465,
},
["[DNT] Cover Death Transformation"] = {
412472,
},
["Sombrero de criomántico"] = {
412484,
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
412628,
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
431260,
431261,
431262,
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
["Demuéstrame tu fuerza"] = {
412716,
417080,
},
["[DND] Quest Credit Check"] = {
412717,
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
["Descomposición anacrónica"] = {
412768,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["Dominio corrupto"] = {
412772,
412794,
},
["Solo de tambor"] = {
412775,
412778,
412781,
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
["[DNT]Unstable Embers"] = {
413110,
},
["Erupción incendiaria"] = {
412895,
412901,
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
1239887,
},
["Analizando cáliz"] = {
412910,
},
["Light Charging Missile (Visual) Pt1.  (MDE)"] = {
412911,
},
["[DNT] Q01 - Relic Visual"] = {
412913,
},
["[DNT] Evil Chromie - Track Player Clones Spawned"] = {
412915,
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
["Talismán de maniquí"] = {
413036,
413038,
},
["Combinar llamas"] = {
413037,
413040,
},
["[DNT] Ghoul Random Leap"] = {
413035,
},
["[DNT] Ghoul Leap"] = {
413039,
},
["[DNT] Ghoul Kill and Eat"] = {
413042,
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
413112,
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
413130,
413137,
413138,
},
["Rugido virulento"] = {
467176,
},
["Golpe de lava de las sombras"] = {
413135,
},
["Fragmento de escudo de ciclón"] = {
413157,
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
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["Salva temporal"] = {
413177,
413193,
413195,
413196,
413202,
413220,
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
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["Invocar: Arañuelo umbraceguera"] = {
413207,
413216,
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
["Tormenta de hundecielos"] = {
413262,
},
["Nova de hundecielos"] = {
413263,
},
["Eléctrico"] = {
413270,
413327,
},
["Golpe voltaico"] = {
413281,
413282,
413283,
413284,
413288,
413300,
},
["Piedras de la Plaga"] = {
413285,
},
["Reventón"] = {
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
["[DNT] Stun Aura"] = {
413333,
},
["Llama vinculaheridas"] = {
413334,
},
["Meteoro de llama de las sombras"] = {
413340,
413341,
413345,
413346,
},
["[DNT] Land In Rift"] = {
413344,
},
["Marcador de sanación"] = {
413347,
},
["Eyección de lava"] = {
413351,
413360,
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
["Glifo de los Shath'Yar"] = {
413413,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["Comisión potenciada"] = {
413424,
},
["Aro infinito"] = {
413436,
},
["Tercera espec. de evocador de lanzamiento"] = {
413441,
413484,
},
["Expulsión somnolienta"] = {
426851,
},
["Resguardo vital"] = {
413443,
423459,
425794,
428983,
428984,
},
["Detección de Faucedraco"] = {
413452,
},
["Demora de borde de la tormenta"] = {
413455,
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
420898,
420915,
420920,
423360,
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
413572,
422076,
422143,
422147,
422167,
423854,
},
["[DNT] Hot Potato Vehicle Aura"] = {
413526,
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
413767,
413768,
413776,
},
["Matriz glauca"] = {
418423,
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
413693,
1249236,
1249237,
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
414838,
},
["[DNT] Hadwin Reacts to  Rotpaw Death"] = {
413713,
},
["[DNT] Update Phase Shift"] = {
413714,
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
["(DNT) Channel: Void Ray"] = {
413826,
},
["Recolecta granos"] = {
413828,
},
["Colisión sigilosa"] = {
417532,
},
["Conversión de llamas"] = {
417840,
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
["Derrame de aceite"] = {
413853,
459666,
459669,
459671,
459674,
468545,
1215673,
1216332,
1216333,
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
413947,
1300710,
1300711,
1300712,
1300713,
1307316,
1307317,
1307318,
},
["Líder del grupo"] = {
413899,
},
["Activación del faro"] = {
413901,
},
["Cosechabot animado"] = {
413907,
},
["Cabezazo valeroso"] = {
413909,
},
["Diablillo festivo"] = {
413912,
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
["Montículo fúngico"] = {
414101,
},
["Masa fúngica"] = {
414102,
},
["[DNT] Dowsing - Concord Observatory"] = {
414104,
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
["Luz rebosante"] = {
414127,
461244,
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
414285,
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
["[DNT] Destroy Creature"] = {
414215,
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
1290001,
1290003,
1306133,
1307890,
},
["Remy cosechador invocado - Abandonar vehículo"] = {
414313,
},
["Palanca de emergencia para anular bombas"] = {
414314,
},
["Asador de insectos"] = {
414317,
},
["Ídolo en la cabeza"] = {
414320,
},
["Dirección de los ídolos"] = {
414322,
},
["[DNT] Create Quest Item"] = {
414325,
},
["Salto de Remy"] = {
414335,
414344,
},
["Hojas embebidas"] = {
414336,
414339,
},
["Ídolo de Ohn'ahra"] = {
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
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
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
["[DNT] Spellvis for Pitted Blade"] = {
414429,
},
["Rectitud resplandeciente"] = {
414443,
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
["Presencia inquietante"] = {
414505,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["Marca de Fyr'alath"] = {
417457,
422805,
},
["Tromba rompepiedra"] = {
414604,
414605,
414656,
416717,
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
["Rastro de flores"] = {
414584,
414587,
414588,
424618,
},
["Bola de lava"] = {
414586,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["Llamas funde-alas"] = {
414603,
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
414659,
},
["Machaque de pescado"] = {
414665,
},
["Suministros encontrados"] = {
414667,
414682,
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
},
["[DNT] Player Clone - Dracthyr"] = {
414759,
},
["Considerablemente cubierto de tierra"] = {
414767,
415088,
},
["Tormento perforante"] = {
414834,
},
["[DNT] Research Familiar - Transfer Info"] = {
414788,
414790,
},
["Escoriamita fundida"] = {
414793,
414794,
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
414857,
414858,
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
["Torch Aura (beam)"] = {
414868,
},
["Azotador oculto"] = {
414871,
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
416679,
},
["Golpes de guerra"] = {
414951,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["Adorno ilusorio: Sueños"] = {
414947,
},
["[PH] Torch Area Trigger (locked object)"] = {
414948,
},
["Torch Aura (beam) Locked Object"] = {
414954,
},
["[DNT] Niffen Wagon - Full, Meat"] = {
414956,
},
["[DNT] Hologram Aura"] = {
414958,
1225831,
1259857,
},
["[DNT] Travard Returns"] = {
414960,
},
["[DNT] Summon Hologram"] = {
414961,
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
["Ola cronodesplazada"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["Raíces abrasadoras"] = {
417660,
417662,
417663,
418654,
422614,
},
["Ola invisible cronodesplazada"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["Orbe extintor"] = {
414998,
414999,
415000,
415017,
415145,
417269,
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
["Muerte encarnada"] = {
415245,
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
["Killed Scourge Boss [DNT]"] = {
415194,
},
["Eye of Kilrogg Aura Cance - Selfl [DNT]"] = {
415198,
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
420890,
423094,
423357,
425746,
425772,
425773,
425778,
425781,
427136,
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
418135,
},
["Recolectando llamas"] = {
415263,
415265,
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
415410,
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
415313,
415316,
415318,
415330,
416342,
},
["Brote enredador"] = {
415307,
},
["Germinación ardiente"] = {
415310,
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
["Canalización arcana con portal"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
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
["Destruir bomba"] = {
415500,
415501,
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
["[DNT] Tree Defender Aura"] = {
415514,
415542,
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
},
["Escudo impenetrable de la Luz"] = {
415721,
415722,
},
["[DNT] Listener"] = {
415772,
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
},
["Plano mortal"] = {
415821,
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
["Durmiente"] = {
415854,
},
["Maldición de ascuas"] = {
415858,
415861,
415862,
415923,
415925,
415941,
415944,
415955,
415956,
415958,
415960,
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
["[DNT] Kill Credit: Fel Portal Closed"] = {
416018,
},
["Enviar señales a Lysander"] = {
416036,
},
["Destrucción tenebrosa"] = {
424065,
},
["Devoción de ensueño"] = {
416120,
416122,
416123,
416127,
},
["Charco de putrefacción"] = {
416067,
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
["Cosechador - Hablar"] = {
416140,
},
["Exposición a la Plaga"] = {
416142,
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
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["Medicina enana"] = {
419775,
421373,
449197,
458119,
460909,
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
["Impacto maléfico"] = {
416341,
},
["[DNT] Book Storm"] = {
416353,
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
["[DNT]Cancel Green Whelp Intro Conversation"] = {
416365,
},
["[DNT] Book Storm Area Trigger FX"] = {
416367,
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
},
["[DNT] Area Trigger Ping"] = {
416559,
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
["[DNT] Test Required Mount Capability Flags"] = {
416707,
},
["[DNT] Ping: Start Ceremony"] = {
416711,
},
["[DNT] Play Scene: Facial Marking Runes"] = {
416712,
},
["Llama intensificadora"] = {
416714,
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
["Lanzamiento enredador"] = {
416750,
},
["[DNT] Test Sound Titan Channel Omni"] = {
416756,
442996,
},
["[DNT] Ice Block Aura"] = {
416762,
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
["Exterminación infernal"] = {
416817,
},
["[DNT] Ice Block Eject All Passengers"] = {
416821,
},
["[DNT] Exit Ice Block"] = {
416822,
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
["Silla de ídolos: buscar objetivos"] = {
416866,
},
["Inspiración de Forjaluz"] = {
416872,
416873,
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
["[DNT] Sentinel React"] = {
417047,
},
["Escamapétrea profética"] = {
417139,
},
["Reloj de arena infundido"] = {
417140,
},
["Vestimentas de lunadón"] = {
417130,
},
["Ira de Fyr'alath"] = {
417132,
420564,
},
["Recoger reloj de arena"] = {
417133,
},
["Agregar ingrediente D"] = {
417143,
},
["Soplar para secar"] = {
417150,
417151,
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
417333,
},
["[DNT] Dowsing - Tutorial - Zenata Specs Scene"] = {
417306,
},
["Pausando el tiempo"] = {
417309,
419298,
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
["[DNT] Carrying Marithos"] = {
417328,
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
418148,
},
["Espíritu aislado"] = {
417616,
},
["Incomparable"] = {
417360,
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
["[DNT] Cancel Scene"] = {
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
1284470,
},
["Giving Farewell [DNT]"] = {
417408,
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
417446,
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
417452,
417458,
},
["Desgarro del Sueño"] = {
419161,
420644,
},
["Wrathion Invites to Valdrakken [DNT]"] = {
417459,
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
["Poderío gélido"] = {
417487,
417488,
},
["Explosión entumecedora"] = {
417490,
},
["Criopatía"] = {
417491,
},
["Mordedura más fría"] = {
417493,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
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
},
["Semilla onírica gigante"] = {
417508,
417526,
417550,
417867,
},
["Skardyn"] = {
417509,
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
["10.1.5 Secrets - Day 1 - Tutorial - Create Mystery Box"] = {
417584,
},
["Resbalar, salpicar y cortar"] = {
417586,
},
["Reloj de arena de un minuto"] = {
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
["Semilla onírica pequeña"] = {
417642,
417643,
417644,
417886,
},
["Semilla onírica rebosante"] = {
417645,
417646,
417647,
417885,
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
},
["Menú épico A"] = {
417672,
},
["Deslumbrillante"] = {
417675,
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
["No estás reparado"] = {
417701,
417721,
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
["Cuenta saldada"] = {
417739,
},
["Aportar gotas de rocío esmeralda"] = {
417746,
422824,
},
["Viento de barrido"] = {
417748,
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
426524,
427507,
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
["Marcar suelo: Normal"] = {
417787,
},
["Marcar suelo: Destacado"] = {
417788,
},
["Agonía segadora"] = {
417791,
},
["Debajo del 20% de salud"] = {
417801,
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
["Aiding the Accord - Time Rifts - Quest Complete [DNT]"] = {
417862,
},
["Cofre activo"] = {
417863,
},
["(DNT) Darkness"] = {
417864,
},
["Sobrecrecimiento espontáneo"] = {
417873,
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
417932,
417933,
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
["Infundido con lava"] = {
417958,
},
["Detener el calor"] = {
417980,
417981,
422656,
422659,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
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
["Adquisiciones de valoración"] = {
418013,
},
["De regreso"] = {
418014,
},
["Corrupción de la Crematoria"] = {
418024,
},
["Cría de espinocuerno"] = {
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
418939,
},
["Cáspita"] = {
418931,
},
["Escombroso"] = {
418950,
},
["Robot asesino 9000"] = {
418905,
},
["Menú raro A"] = {
418042,
},
["Menú común A"] = {
418043,
},
["¡POR LA HORDA!"] = {
418046,
},
["¡POR LA ALIANZA!"] = {
418047,
},
["N'Rubí"] = {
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
},
["Menú común C"] = {
418072,
},
["Espejo del futuro fracturado"] = {
418773,
418774,
418775,
418776,
},
["Placeholder: Damage Debuff [DNT]"] = {
418077,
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
["Tormenta de sierras"] = {
418159,
418160,
418162,
418171,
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
["[DNT] Kill Credit: Apply Heat"] = {
418196,
},
["[DNT] Kill Credit: Stop Heat"] = {
418197,
},
["Minor Find Tutorial Excavating Only Area Trigger [DNT]"] = {
418198,
},
["Cayendo al Sueño"] = {
418203,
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
["[DNT] Green Channel"] = {
418223,
},
["Combat Ready [DNT]"] = {
418224,
},
["Protección del hombre de mimbre"] = {
418228,
418230,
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
419769,
419809,
419811,
419812,
},
["Superflorecimiento"] = {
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
},
["Destrozar bloqueo temporal"] = {
418276,
},
["Kill Credit: Time Lock DNT"] = {
418279,
},
["[DNT] Create Skip"] = {
418281,
},
["[DNT] Campaign Skip Check"] = {
418282,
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
["Reposición de existencias"] = {
418332,
},
["Polvo soñador"] = {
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
418416,
},
["Aprovechar la ventaja"] = {
418359,
418361,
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
418994,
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
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["Limpieza E"] = {
418432,
432374,
},
["Tormenta vil potenciada"] = {
418453,
418455,
1279575,
},
["Evaluando"] = {
418456,
},
["Sustento onírico"] = {
418478,
418482,
},
["Dejar trozo"] = {
418479,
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
418522,
},
["Salto de caos"] = {
418526,
418528,
},
["[DNT]Make Druids Attack Player"] = {
418529,
},
["[DNT] Summon Unborn - Own Dest"] = {
418530,
},
["Vísceras aplastantes"] = {
418532,
429346,
430482,
},
["Corteza explosiva"] = {
418534,
418535,
418536,
418537,
431579,
},
["Teletransportando hacia El Vindicaar."] = {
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
["Cuarto tiempo"] = {
418580,
418581,
},
["Cuchilla de arena"] = {
418588,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["Babosa temporal"] = {
418602,
418603,
},
["Fuegos fatuos serviciales"] = {
427364,
},
["Illusory Scroll of Youth - gossip adds to player bag [DNT]"] = {
418606,
},
["Summon Disturbed Earth [DNT]"] = {
418612,
},
["Maintain Disturbed Earth [DNT]"] = {
418613,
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
["Cancelar lanzamiento"] = {
418643,
},
["Enfermedad de fallas"] = {
418644,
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
["Soulstone CD Clear [DNT]"] = {
418678,
},
["[DNT] Departed Camp Credit"] = {
418679,
},
["Límite de poder"] = {
430839,
430861,
430932,
431133,
431134,
431138,
431139,
431144,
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
419114,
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
["Menú raro I"] = {
418839,
},
["Manadas cazadoras de Oleada onírica"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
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
["Bolsa de equipamiento de tela de belicista"] = {
418868,
},
["Bolsa de equipo de tela de belicista"] = {
418869,
},
["Bolsa de armadura de tela de belicista"] = {
418870,
},
["Menú épico I"] = {
418873,
},
["Tabardo de la Plaga victorioso"] = {
418875,
},
["Báculo tocado por la Plaga"] = {
418889,
},
["Mecahoja potenciada de la orden"] = {
418901,
},
["Cría de guerra obsidiana"] = {
418902,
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
["Bolsa de equipamiento de cuero de jingoísta"] = {
418919,
},
["Bolsa de equipo de cuero de jingoísta"] = {
418920,
},
["Bolsa de armadura de cuero de jingoísta"] = {
418921,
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
["Su mirada enfocada"] = {
418932,
},
["Vara inferna"] = {
418933,
},
["Espiralescarcha"] = {
418940,
},
["Herramienta de supresión de defectos"] = {
418952,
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
["Maldición de los hombres de mimbre"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["Escudo de arena"] = {
418999,
},
["Fel Magic [DNT]"] = {
419049,
},
["Veneno fundido"] = {
419054,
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
["Play Scene TBB [DNT]"] = {
419120,
},
["Caída llameante"] = {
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
["Area Trigger Circle Visual [DNT]"] = {
419152,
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
["[DNT] Teleport: To Moonwell"] = {
419159,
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
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["Burbuja valiente"] = {
419253,
419948,
419951,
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
419262,
},
["Rewinding Time [DNT]"] = {
419269,
},
["[DNT] Screen Effect: Blackout"] = {
419270,
},
["Time Charge [DNT]"] = {
419276,
},
["Missile Trail [DNT]"] = {
419286,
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
["Bebida de Fiesta de la Cerveza"] = {
419309,
},
["[DNT] Marking: Timeline Warning"] = {
419310,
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
["Destrozo infernal"] = {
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
["Plant Seeds - Firehawk Intercept [DNT]"] = {
419426,
},
["Represalias ardientes"] = {
419429,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["Fuente de magma"] = {
419436,
},
["[DNT]Buri Flies Away to RTC"] = {
419438,
},
["Move Crystal [DNT]"] = {
419443,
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
419465,
419468,
419469,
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
["Represalias demoníacas"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["Baluarte de la naturaleza"] = {
420953,
},
["[DNT] Play Scene 02"] = {
419495,
},
["[DNT] Play Scene 03"] = {
419497,
},
["Ping Gardener - Firehawk Version [DNT]"] = {
419501,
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
},
["Enredo purificador"] = {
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
["[DNT]Trash the Camp Kill Credit Spell Game Object"] = {
419545,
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
},
["[DNT] Research Familiar - Missile Test"] = {
419585,
},
["Conversation Trigger"] = {
419593,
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
["[DNT]Friendly Check for Betrayal"] = {
419619,
},
["[DNT] Show Energy UI"] = {
419628,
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
419668,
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
["Salir del escenario Fortaleza Nocturna"] = {
419725,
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
["Amuleto de San'layn"] = {
419738,
},
["Banana mítica"] = {
419741,
419831,
},
["Nube de vapor"] = {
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
419788,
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
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["Conjunto: Atavío de acólito infinito"] = {
421485,
421486,
421487,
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
["[DNT] Give 1 Stack"] = {
419837,
},
["[DNT] Give 15 Stacks"] = {
419838,
},
["Balas de bronce"] = {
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
419862,
419864,
},
["Reparar pala"] = {
419869,
},
["Impulso relámpago"] = {
419870,
461590,
},
["Extinguiendo llamas"] = {
419872,
420360,
},
["Plantando la pala"] = {
419874,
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
["La tormenta"] = {
419923,
419924,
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
["Clasificación de libros"] = {
419958,
419961,
419963,
419968,
},
["Frozen [DNT]"] = {
419965,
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
420023,
420024,
420025,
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
1257207,
1257212,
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
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["Medalla de conquista"] = {
420078,
432160,
455075,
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
["Reemplazar animación"] = {
420089,
},
["Encontrar tu yo perdido en el tiempo"] = {
420098,
},
["Sueño incompleto"] = {
420105,
},
["¡Arrojar ropas!"] = {
420116,
420172,
420173,
},
["Divulgación de conocimiento"] = {
420118,
420325,
420327,
},
["Recuperar viscosidad"] = {
420175,
},
["[DNT] Chest Cosmetic"] = {
420126,
},
["[DNT]Ping Vyranoth to leave Defector Camp"] = {
420127,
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
["Ola turbulenta"] = {
420163,
420270,
},
["Throw Rock [DNT]"] = {
420168,
},
["[DNT] Flynn's Pistol"] = {
420178,
},
["Invención inestable"] = {
420185,
420186,
},
["Parasítica"] = {
420188,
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
["Invocar cuenta regresiva"] = {
420204,
},
["[DNT] Hallow - Phase Check - Foci One"] = {
420214,
},
["[DNT] Secret Complete"] = {
470796,
471715,
},
["Llama solar"] = {
420238,
428673,
},
["Fragmentos de estrellas"] = {
424945,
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
420294,
},
["Ráfagas cortantes"] = {
420292,
},
["[DNT] Otter Familiar - Split Up"] = {
420302,
420303,
420304,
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
["[DNT] Summon Daughter"] = {
420364,
420523,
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
["[DNT] Spreading Knowledge - Cancel"] = {
420396,
420400,
},
["[ETE]"] = {
420402,
},
["Colisión de colagostada"] = {
420410,
420411,
420412,
420421,
420424,
420425,
421356,
421359,
421684,
},
["Max A Fx Test Raging Inferno Halp"] = {
420416,
},
["Punzabedul"] = {
420441,
426403,
},
["Aluvión glacial"] = {
420442,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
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
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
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
459938,
},
["Naturaleza verde"] = {
420511,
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
["[DNT] Maintain Summon Daughter"] = {
420522,
423542,
},
["Látigo confiable"] = {
420530,
421285,
450443,
},
["Ataque contra Nudorraíz"] = {
420534,
},
["Persecución abrasadora"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["Inflorescencia"] = {
422615,
422819,
428112,
429087,
429127,
429150,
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
["Cultivo fatal"] = {
420580,
421013,
421090,
422366,
422370,
426623,
426652,
427005,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Create Area Trigger"] = {
420582,
},
["Marcado como objetivo del Tótem druídico."] = {
420587,
},
["Druidic Totem Drain Missile"] = {
420591,
424761,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["Ceguera entrópica"] = {
420615,
},
["Bálsamo purificador"] = {
421380,
434854,
434855,
452552,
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
["Poción pícara"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
},
["Trigger Treasure check"] = {
420658,
},
["Moldes escalofriantes"] = {
420677,
426011,
},
["Flor nociva"] = {
422130,
426402,
},
["Continuo"] = {
420672,
420846,
420849,
421473,
422413,
425337,
428465,
428786,
428929,
428936,
},
["Vientos de tornado"] = {
420680,
},
["Entromorfia"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["Abandonar los Abismos"] = {
420703,
420706,
},
["[DNT] Conversation: Cancel All"] = {
420705,
},
["[DNT] 10.2.0 Mount Unlock - Stage 2 -> Stage 3 Tracking Quest Timer (SMART)"] = {
420707,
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
},
["Pira insaciable"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["Carga inestable"] = {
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
["Menú común L"] = {
420763,
},
["Menú épico L"] = {
420764,
},
["Menú raro L"] = {
420765,
},
["Entrada a los Abismos"] = {
420779,
},
["Llegada a los Abismos"] = {
420780,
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
447485,
447545,
456836,
},
["Llamar a somnobúho"] = {
420851,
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
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["Arrebato pulverizador"] = {
420925,
422752,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["Inundación de las Tierras de Fuego"] = {
420930,
420933,
420934,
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
},
["Impacto atronador"] = {
420966,
},
["Brote creciente"] = {
420977,
423858,
424481,
424598,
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
["Cubo lleno"] = {
421033,
},
["Canalizar rayo de naturaleza"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["Carbón aplastante"] = {
421045,
421350,
426287,
},
["[DNT] Summon Podling"] = {
421056,
},
["BCT Fire [DNT]"] = {
421066,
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
["[DNT] Picked"] = {
421083,
421086,
421087,
},
["Invocar disco titánico"] = {
421101,
},
["[DNT] Kill Credit: Depart for HQ"] = {
421102,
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
["Figurine Color (DNT)"] = {
421128,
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
["Colocando paquete de provisiones"] = {
421234,
},
["Corredor de circuitos"] = {
421235,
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
["[DND] Head 15"] = {
421246,
},
["Depósito de draconio viviente"] = {
421247,
},
["[DND] Back 01"] = {
421253,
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
422648,
},
["[DND] Eye 12"] = {
421275,
},
["Dejar de buscar Tierra en llamas"] = {
421278,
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
["Fogonazo ardiente"] = {
421318,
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
["Llamada cinérea"] = {
421325,
421950,
421951,
422461,
},
["Lado izquierdo"] = {
421330,
},
["Lado derecho"] = {
421331,
},
["Armamentos despiertos"] = {
421340,
421341,
},
["Marca de la condenación"] = {
421343,
421429,
422048,
427969,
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
428623,
428625,
429655,
},
["Reliquia de Uldum"] = {
421376,
461281,
464802,
},
["Treinta metros de cuerda"] = {
421378,
423419,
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
426739,
426743,
426746,
426777,
426781,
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
429762,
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
["Coagulación de sueños"] = {
421562,
},
["Portal primalista"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["On Proc - Trigger Emote by SD0"] = {
421595,
},
["Vial de agua de la poza de luna"] = {
421601,
422283,
422299,
422315,
},
["Participación en el calor de la batalla"] = {
421604,
},
["Victoria en el calor de la batalla"] = {
421605,
},
["Vómito volcánico"] = {
421614,
421615,
421616,
421847,
421848,
421849,
},
["Aluvión prendemechas"] = {
421631,
422759,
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
["Cera maldita"] = {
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
["Tributo del enviado"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["Cebo ígneo"] = {
421664,
421842,
421844,
422162,
422163,
423039,
},
["Quiebrarrocas"] = {
421665,
422245,
422246,
},
["Sombrero de arqueólogo"] = {
421670,
421673,
},
["Furia de la serpiente"] = {
421672,
1285834,
1297367,
1301161,
1305620,
1305621,
1305624,
1305680,
},
["Vértebras ardientes"] = {
421675,
},
["Colocando disco"] = {
421677,
},
["Moldeador de oleada onírica"] = {
421679,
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
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["Ira de la serpiente"] = {
421703,
},
["Consejo Esmeralda"] = {
421713,
421748,
},
["Amirdrassil arde"] = {
421741,
429872,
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
["Escupitajo destellante"] = {
421777,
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
["Arbustos"] = {
421837,
421877,
},
["Florecimiento volátil"] = {
421838,
},
["Agonía desarraigada"] = {
421840,
425083,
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
["Manantiales burbujeantes"] = {
421888,
421893,
421897,
},
["Hand Fel [DNT]"] = {
421890,
},
["Cosmetic - Path of Cenarius"] = {
421896,
},
["Pestilencia llameante"] = {
421898,
421956,
421962,
425366,
425506,
427163,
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
423080,
429113,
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
424053,
424138,
},
["Orbes de llama de las sombras"] = {
421937,
430417,
},
["Llama de las sombras condensada"] = {
421940,
425485,
429931,
429933,
431975,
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
},
["Floración contaminada"] = {
421981,
},
["Explosión de la naturaleza"] = {
421982,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["Don de la venganza osuna"] = {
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
["Espíritus de los kaldorei"] = {
422024,
422029,
422032,
428366,
431392,
431394,
431886,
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
422466,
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
["Carga del tejedor"] = {
422066,
},
["Transformación de Yvelyn"] = {
422068,
422069,
},
["[DNT] Aura: Block Interaction"] = {
422073,
},
["[DNT] Aura: Cancel Block Interaction"] = {
422082,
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
423864,
424477,
424936,
424940,
},
["Crisol de serpiente"] = {
422104,
424102,
},
["Summon Nightmare [DNT]"] = {
422107,
},
["Atormentado por Pesadilla"] = {
422108,
422109,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["Aluvión de llamas"] = {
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
["Reclutar elemental"] = {
422145,
422236,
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
422431,
422434,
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
["Semilla de vida"] = {
426389,
426394,
426399,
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
422320,
422322,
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
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["Espíritu onírico enfurecido"] = {
422301,
},
["Sosteniendo raíz naranja"] = {
422304,
},
["Vehículo amorfo - Viaje forzado"] = {
422307,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["Hongo en llamas"] = {
424576,
424577,
},
["Guía de Erden"] = {
423317,
},
["Guía de Lydiara"] = {
424303,
},
["Guía de Shalasar"] = {
424317,
},
["Limpia las auras del Maestro artesano"] = {
422329,
},
["Empuñadura de brilloesporas de Erden"] = {
422330,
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
},
["Scorched [DNT]"] = {
422363,
422364,
},
["Acicalar"] = {
422372,
423225,
},
["Dragón feérico"] = {
422374,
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
},
["Sosteniendo melón rubiescama"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["Raíces del anciano atormentado"] = {
425515,
425551,
425643,
425644,
425645,
},
["Dummy Aura - rare elite greedy gessie is active [DNT]"] = {
422442,
},
["Desenfreno botánico"] = {
422443,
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
425646,
427651,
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
["Núcleo pulsante"] = {
422517,
},
["Tormenta de fuego mayor"] = {
422518,
422520,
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
["Aumenta un % la evasión de daño recibido"] = {
422544,
},
["[DNT] Boom"] = {
422545,
},
["Campo de descomposición"] = {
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
["Sky Change [DNT]"] = {
422555,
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
["Semilla de la formación"] = {
422582,
426699,
427653,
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
["[DNT] Abandon: Interrupt Conversation"] = {
422646,
},
["Corte agostador"] = {
422649,
},
["Más calor"] = {
422653,
422654,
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
["Niebla soñolienta"] = {
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["Géiseres de lava"] = {
422742,
},
["Transferir orbe de poder"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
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
["Ataque de combinación"] = {
422735,
422745,
422782,
422801,
422804,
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
["Rugido apocalíptico"] = {
422837,
},
["Aprender fórmula legendaria: Peletería"] = {
422838,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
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
["Death Knight Frost 10.2 Class Set 4pc"] = {
424350,
},
["Hunter Marksmanship 10.2 Class Set 2pc"] = {
422876,
},
["Hunter Marksmanship 10.2 Class Set 4pc"] = {
422877,
},
["Arboledas ardientes"] = {
422929,
423824,
424090,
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
["DNT TRAINING Apply Aura"] = {
422958,
},
["Energizar barón Braunpyke"] = {
422963,
},
["Runa de frecuencia"] = {
422968,
},
["[DNT]Ping Buri and Suzska Fly"] = {
422971,
},
["Compañero de estudio"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["Comprobación de estado"] = {
422985,
422987,
},
["Orbe de Rathmus"] = {
422986,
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
446645,
},
["Superflorecimiento exitoso"] = {
423020,
},
["Cenizas del alma férvida"] = {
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
423072,
446587,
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
["Cristal resplandeciente"] = {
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
423627,
423745,
429106,
443812,
},
["Ráfaga de fuego salvaje"] = {
423102,
423104,
423125,
},
["Fauces calamitosas"] = {
423117,
423118,
424156,
424159,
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
423270,
},
["Llamarada bullente"] = {
423267,
423268,
423269,
423286,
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
["Cristal de dispersión"] = {
423385,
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
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["Llamarada mareal"] = {
423407,
423476,
423897,
423898,
423899,
423900,
},
["Sobre"] = {
423412,
},
["Torbellino ardiente"] = {
423417,
423423,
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
448392,
448554,
457013,
457110,
},
["Letargo reconfortante"] = {
423469,
},
["Transformación ardiente"] = {
429335,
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
["Anuncio de historiador honorario"] = {
423513,
},
["[DNT] Iskaara Tuskar Spirit - Chef Aura"] = {
423515,
},
["Mecha ardiente"] = {
423517,
449071,
450616,
},
["Levantando gran garraenganche"] = {
423518,
},
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["¡Potenciación de elementales!"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["Colisión inestable"] = {
429907,
443838,
},
["DNT Blob Vehicle - Riding"] = {
423540,
},
["Ráfaga extravagante"] = {
423548,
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
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["Capa sombría"] = {
423566,
},
["Blocker Trigger"] = {
423567,
},
["Frenesí demoníaco"] = {
423576,
},
["Dejar huellas"] = {
423578,
423581,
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
472467,
472470,
},
["Pepe festivo"] = {
423638,
423641,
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
},
["Mezcla superior"] = {
423701,
},
["Puñetazo rocoso"] = {
423718,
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
["[DNT] Nightmare"] = {
423823,
},
["Venganza de la tormenta"] = {
423839,
460194,
464271,
},
["[DNT] Nymue RP Approach"] = {
423855,
},
["Jump Dash Keybound Override"] = {
423859,
},
["Conocimiento de los portales del tiempo"] = {
1269517,
},
["Maestría de los portales del tiempo"] = {
423861,
471544,
1229050,
1258528,
1269518,
},
["Set Health 80%, No Regen - Self [DNT]"] = {
423866,
},
["Cleanup After Cutscene TTT [DNT]"] = {
423872,
},
["Marca de Q'onzu"] = {
423895,
},
["Giro infeccioso"] = {
423879,
},
["Overload Test Deposit"] = {
423882,
},
["Te está dando sueño..."] = {
423887,
423889,
431391,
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
},
["Colmillo de la garranocturna enloquecida"] = {
423923,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["Charco de cera"] = {
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["Pegote de tejedor"] = {
423940,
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
424931,
424946,
424947,
},
["Vinculación lóbrega tirante"] = {
423973,
423974,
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
428480,
},
["[DNT] Infectious Whirl, Other"] = {
423996,
},
["Esporogénesis"] = {
424002,
},
["Aparición de espora"] = {
424005,
424008,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["Cerca de un aro de carreras"] = {
424018,
},
["Estandarte de celebración escalofriante"] = {
424023,
},
["Empuñadura de brilloesporas simbióticas"] = {
425065,
427446,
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
["Sudario de somnobúho"] = {
424408,
},
["Ventaja tramposa (Hacer picadillo)"] = {
424066,
},
["Tutorial de menú"] = {
424068,
424098,
424099,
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
["Location Marker Visibility Aura [DNT]"] = {
424109,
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
["WoW Remix: Mists of Pandaria"] = {
424143,
},
["Proclamaciones de Fyrakk"] = {
424150,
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
["Ira escalofriante"] = {
424165,
},
["Paseo en vagoneta terránea"] = {
424166,
424383,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["Choque ancestral"] = {
424176,
},
["Restraining Ancient - Right Hand [DNT]"] = {
424188,
1286051,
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
["Bendición de L'ghorek"] = {
424215,
424216,
},
["Ira en combustión"] = {
424218,
424222,
},
["Explosión cauterizada"] = {
424255,
},
["Conjunto: Cargas temporales (B)"] = {
424247,
},
["[DNT] Trigger Despawn - Cultist and Self"] = {
424257,
},
["Potenciado por el Vacío"] = {
424259,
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
["Llama explosiva"] = {
469604,
},
["Tejedor del destino"] = {
424325,
},
["Throw Wax [DNT]"] = {
424330,
},
["Artillería arcana"] = {
424624,
},
["Vagoneta oxidada"] = {
424333,
424335,
},
["Batería arcana"] = {
1218253,
1218256,
},
["Kill Credit for Elderbranch [DNT]"] = {
424337,
},
["Saco de bocadillos para garfas"] = {
424341,
},
["Kill Credit for Cloudsong [DNT]"] = {
424349,
},
["[DNT] Freeze Thomas Guardian"] = {
424351,
},
["Tromba de fuego aterrador"] = {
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
424384,
},
["Orden desatada"] = {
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
435478,
},
["[DNT]Suzska Fly to Buri Event Spell"] = {
424452,
},
["Cuernocroador"] = {
424465,
426751,
426752,
426753,
},
["Emboscada de admirador"] = {
424478,
},
["[DNT] Q03 Disconnect Protection - Horseman Returns"] = {
424473,
},
["<DNT> Power Essence"] = {
424488,
424831,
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
["Sifón de llamas"] = {
424510,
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
["Envío de hierbas inusuales"] = {
424538,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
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
["Crecimiento ígneo"] = {
426207,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["Chamuscada"] = {
424595,
1214695,
},
["[DNT] Wall"] = {
424604,
},
["Taivan"] = {
457317,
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
["Marca de D'ore"] = {
424717,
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
["Ciruela espinosa"] = {
424792,
},
["Rayo refractor"] = {
424795,
452738,
464888,
},
["Cierva chamuscada"] = {
424796,
},
["Hinchazón inestable"] = {
424801,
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
["Pluma ardiente"] = {
424826,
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
424917,
},
["Majestuosidad colosal"] = {
424852,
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
425024,
},
["En busca de aliados"] = {
425036,
},
["Descarga enhebrada"] = {
425038,
426147,
426154,
},
["faerie knock up [DNT]"] = {
425041,
},
["Reposo de Velen"] = {
425046,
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
["Recientemente salvado"] = {
425128,
},
["Imagen del intruso"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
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
1246588,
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
["Fungiexplosión"] = {
425318,
},
["Extinguir vela"] = {
425324,
425328,
428230,
443870,
},
["Llama de Fyr'alath"] = {
428961,
430442,
431300,
431301,
},
["Raíces de Amirdrassil"] = {
425346,
432427,
432428,
},
["Equipo de ensueño"] = {
425360,
425361,
425362,
425389,
},
["Engendro de antárbol"] = {
425369,
},
["[DNT] Sleepy Sheep Kill Credit"] = {
425371,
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
["[DNT] Give players stuff for Seed Planting"] = {
425383,
},
["Aliento sofocante"] = {
425459,
},
["Espinas oníricas"] = {
425402,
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
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["Espinas ardientes"] = {
426203,
426206,
},
["Necesitado"] = {
425471,
},
["Ascuas oscuras"] = {
425484,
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
},
["Forma de pato"] = {
425493,
},
["Agresión arrinconada"] = {
425495,
425496,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Idle Ping [DNT]"] = {
425511,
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
["Maintain Aura: Melsysra [DNT]"] = {
425542,
},
["[DNT] Recently Smelled"] = {
425543,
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
["Fulgor explosivo"] = {
425592,
},
["Presencia enriquecedora"] = {
425707,
425849,
425850,
425851,
},
["[DNT] Summon Ice Patch"] = {
425583,
},
["[DNT] Cosmetic - Runebear Wear Glasses"] = {
425599,
},
["Left Beam [DNT]"] = {
425605,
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
["[DNT] Their Moss Our Gain Kill Credit"] = {
425640,
},
["[DNT] Get Bombs"] = {
425642,
},
["Pluma caída"] = {
425655,
427652,
429592,
},
["PvP Rune Stealth Visual (New)"] = {
425661,
},
["PvP Rune Cooldown Visual (New)"] = {
425662,
},
["¡Tótem listo!"] = {
425665,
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
["[DNT] Look Normal"] = {
425696,
},
["Event Tracker"] = {
425700,
},
["Manía creciente"] = {
425709,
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
["Sabiduría arcaica"] = {
425770,
},
["Trabajar"] = {
425779,
469977,
1286545,
1303769,
},
["[DNT] Caerheart 02 Phasing"] = {
425784,
},
["[DNT] Caerheart 02 Phasing Undo"] = {
425785,
},
["Desvanecedor de memoria"] = {
425788,
},
["Invocar pielespina esquivo floreciente"] = {
425792,
},
["Invocar guardián del claro glauco esquivo"] = {
425799,
},
["Inferno envolvente"] = {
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
["Summon Dark Entity [DNT]"] = {
425814,
},
["Savia flamígera"] = {
425819,
425820,
},
["Golpes de furia"] = {
425830,
},
["Base transmrgleada"] = {
425837,
},
["Esencia incandescente"] = {
430170,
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
["Wave Phase [DNT]"] = {
425852,
},
["Spawn Wave 1 [DNT]"] = {
425855,
},
["Semilla onírica"] = {
425856,
},
["Flag Account Tracking Quest"] = {
425878,
},
["Infierno rastreador"] = {
425880,
425884,
425885,
426010,
426067,
426074,
426144,
426146,
428892,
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
["Libro de potenciación"] = {
425968,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["Letargo de flores de paz"] = {
426001,
},
["Cleansed Dream Spirit"] = {
426009,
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
["Sir Waxbeard/Mole Copy Damage Aura [DNT]"] = {
426073,
},
["Aiding the Accord - Superbloom - Quest Complete [DNT]"] = {
426077,
},
["Aiding the Accord - Emerald Bounty - Quest Complete [DNT]"] = {
426078,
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
426253,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
},
["Druid of the Flame - Flamethrower"] = {
426134,
},
["[DNT] Rambleshire Basilisk Sleep"] = {
426138,
},
["[DNT] Periodic Attack Aura Cone"] = {
426142,
},
["[DNT] Face Dest Top Down"] = {
426151,
},
["[DNT ]Play Conversation"] = {
426177,
},
["Saqueando plumas cuidadosamente"] = {
426183,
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
426256,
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
["Barrera de zarzas"] = {
426382,
},
["Recientemente desplumado"] = {
426272,
},
["Llave de lucha con una mano"] = {
426275,
426277,
426278,
440490,
443781,
448026,
},
["Herida rematadora"] = {
426284,
},
["Fuego forestal"] = {
426285,
426286,
426305,
},
["Flaming Tether [DNT]"] = {
426296,
},
["Strong-arm [DNT]"] = {
426299,
426300,
426635,
},
["Quintaesencia onírica"] = {
426312,
},
["Zarzas restauradoras"] = {
426321,
},
["Zarzas vigorizantes"] = {
426322,
},
["Party Visible [DNT]"] = {
426333,
},
["¡Empapar!"] = {
426337,
426342,
},
["[DNT] Gossip Ping"] = {
426340,
},
["Fantasía aviar de Yescal"] = {
426341,
},
["Antorcha de cueva de Attica"] = {
426360,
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
426374,
},
["Calcetines festivos"] = {
426379,
},
["[DNT] Toxic Visual"] = {
426383,
},
["Raíces protectoras"] = {
426385,
},
["Cardón agostado"] = {
427160,
},
["Sueño aletargado"] = {
426388,
426603,
},
["Sueño floreciente"] = {
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["Metamorfosis ardiente"] = {
426398,
},
["Explosión de espinas"] = {
426405,
},
["Andanada de piedras"] = {
426417,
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
["Sobre alas ardientes"] = {
426432,
426480,
426481,
},
["Vínculo glauco"] = {
426468,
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
["[DNT] Conversation Trigger"] = {
428396,
428640,
},
["Q'onzu Cave Name Override [DNT]"] = {
426471,
},
["[DNT] Tracking Quest: Draenei Heritage"] = {
426497,
},
["Raíces nudosas"] = {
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
["[DNT] Show Gossip Ping"] = {
426542,
},
["Teleport to Q'onzu [DNT]"] = {
426546,
},
["[DNT] Music Aura"] = {
426550,
},
["Llama aniquiladora"] = {
426553,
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
["Encontrar vínculo"] = {
426573,
},
["Carga de magma"] = {
426578,
},
["Secreto aturdidor"] = {
426588,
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
426621,
426622,
},
["Agradecimiento de esqueje"] = {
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
432393,
432394,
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
["[DNT] Summon Norana Morninglight"] = {
426671,
},
["Mandíbulas eléctricas"] = {
426673,
426675,
},
["Corteza de Amirdrassil"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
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
["Destrucción abrasadora"] = {
426725,
},
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["Emblema de celador onírico"] = {
427623,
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
426769,
},
["Tomar foto"] = {
426772,
1256054,
1283401,
},
["Naz'jar Tempest Witch Cosmetics"] = {
426774,
},
["Explosión nula"] = {
426796,
426797,
426835,
1247419,
1254900,
1254927,
1266971,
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
["PH.Melee spell"] = {
426818,
},
["Ídolo de serpiente enroscada"] = {
427056,
},
["Guadaña de Cristalia"] = {
426838,
426839,
429417,
429419,
432470,
},
["Fusión fría"] = {
426846,
},
["Esclusa de aire"] = {
426853,
460685,
462053,
1246744,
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
["[DNT] Gift Delivery"] = {
426881,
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
},
["Golpe despedazador"] = {
426890,
},
["Llevando una vela"] = {
426892,
426896,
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
["Montón de cera"] = {
426941,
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
["Lluvia cinérea"] = {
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
["[DNT] Despawn Puppy"] = {
427039,
},
["Tótem de viento de Roska"] = {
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
427055,
436462,
444774,
456120,
},
["[DNT] Ping Current Target"] = {
427060,
},
["Ankh de reencarnación"] = {
427071,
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
["Envío de diamantes"] = {
427111,
},
["Orange Bandana [DNT]"] = {
427115,
},
["[DNT] Nymue Energy Controller"] = {
427122,
},
["Xena, la bagre extravagante"] = {
427126,
},
["Pescador armonizado"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["La Oscuridad"] = {
427155,
427156,
473435,
},
["Cambio de forma: dientes de sable"] = {
427159,
},
["Mezcla de esencia"] = {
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
["Infunde mojo en la rush'kah"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["Erupción ondulante"] = {
427201,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["Vientos vigorosos"] = {
427202,
},
["Fijar energía en 50%"] = {
427210,
},
["Brebajes para neutralizar"] = {
427214,
},
["Grilletes oníricos"] = {
427215,
},
["Tótem de tierra de Roska"] = {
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
["Llama gemela"] = {
427271,
427276,
1265979,
},
["[DNT] Durzan Guardian"] = {
427281,
},
["[DNT] Durzan Guardian Aura"] = {
427291,
},
["[DNT] Spellvis for Garden Shears"] = {
427295,
},
["Oleada flameante"] = {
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
427325,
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
},
["Ignorar"] = {
427355,
436736,
442611,
465239,
},
["Pose para una foto"] = {
427375,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["Champiñón espacioso"] = {
427381,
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
},
["[DNT] Dump Gifts"] = {
427418,
},
["Cacería de comida"] = {
427428,
427454,
427457,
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
["Moco viscoso"] = {
427458,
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
["Spawn Spell - Repeatable -  Monster Bunny 1 [DNT]"] = {
427503,
},
["Carga nociva"] = {
427510,
427511,
428477,
428478,
},
["Descarga ponzoñosa"] = {
428459,
444919,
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
["Sombra loa"] = {
427548,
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
["[DNT] Training Dummy Credit Aura"] = {
427582,
},
["Ira inquebrantable"] = {
427591,
},
["Escombros en erupción"] = {
427588,
427593,
427594,
427595,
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
427613,
428523,
428541,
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
["[DNT] Durzan Stun Aura"] = {
427673,
},
["[DNT] Relaxation Zone"] = {
427675,
},
["[DNT] Cancel Relax"] = {
427677,
},
["[DNT] Relax Kill Credit"] = {
427680,
428423,
},
["Superbloom: Flag Fruit Quests [DNT]"] = {
427685,
},
["[DNT] Generate Steamy Romance Novel"] = {
427689,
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
["Start Convo [DNT]"] = {
427730,
428560,
428701,
436862,
436917,
436920,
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
427761,
427763,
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
["[DNT] Heart Visuals"] = {
427778,
428645,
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
427841,
427864,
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
["[DNT] Reveal Clues"] = {
427847,
},
["[DNT] Technoscrying - WQ"] = {
427850,
},
["Crystal Visible [DNT]"] = {
427855,
},
["Vacío desbocado"] = {
427865,
},
["Vacío expuesto"] = {
427872,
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
427920,
427921,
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
["Marcha de los croas"] = {
428015,
428016,
},
["Salir de la Sala del Despertar"] = {
428017,
},
["Cólera del Sueño"] = {
428055,
},
["Please Clap [DNT]"] = {
428040,
},
["Generator Teleports [DNT]"] = {
428044,
},
["Campeón de croas"] = {
428049,
},
["Superpoderoso"] = {
428064,
},
["Rugido abrumador"] = {
428066,
},
["Mortecicleta de pirovacío"] = {
1231057,
},
["Aparecer / Esfumarse"] = {
428070,
},
["Descarga de tempestad"] = {
428071,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["Caminata onírica"] = {
428102,
},
["Fusión glacial"] = {
428083,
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
["Cañón de lava"] = {
449167,
},
["Medalla de honor gloriosa"] = {
428121,
432165,
},
["Lentes feéricos"] = {
428124,
},
["[DNT] Spellvis for Dragon Sign Placard 01"] = {
428129,
},
["[DNT] Prototype - Attack 03"] = {
428136,
},
["Compresión espacial"] = {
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
430097,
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
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["Ráfaga de arañas"] = {
428186,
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
["[DNT] Summon Daughter Validate"] = {
428220,
},
["Santuario de velas"] = {
428225,
},
["Cicatrices de sufrimiento"] = {
428232,
},
["Conductos de ventilación"] = {
428239,
},
["Pellejo de demonio"] = {
428241,
432671,
},
["[DNT] Summon Scalding Mornbrew Keg"] = {
428244,
},
["[DNT] Hide Me"] = {
428249,
},
["[DNT] Slippery Missiles"] = {
428253,
428254,
430357,
},
["Arsenal: Martillo con púas de destrozadracos"] = {
428259,
},
["Vías tácticas engañosas"] = {
428268,
429138,
442334,
},
["Resonancia tejida"] = {
428273,
},
["Restablecer rendimiento decreciente de plantación de semillas"] = {
428280,
},
["Invocación de skardyn"] = {
428281,
453049,
},
["Tú mismo - Restablecer rendimiento decreciente de plantación de semillas"] = {
428282,
},
["Tutorial - Started Q02 [DNT]"] = {
428284,
},
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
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
["[DNT] Spellvis for Djaradin - Brittle Leather 01"] = {
428303,
},
["[DNT] Spellvis for Djaradin - Dessicated Scroll 01"] = {
428307,
},
["[DNT] Spellvis for Djaradin - Necklace 01"] = {
428310,
},
["[DNT] Spellvis for Djaradin - Amulet 01"] = {
428312,
},
["Accompanied by Vyranoth Cancel  [dnt]"] = {
428314,
},
["[DNT] Spellvis for Djaradin - Trinket 01"] = {
428317,
},
["[DNT] Leper Gnomes Scenario Marker"] = {
428320,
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
["[DNT] Scene: Play Placeholder"] = {
428340,
465231,
473863,
1213938,
1216165,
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
428375,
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
["Kill Credit to Tap List - Prophet [DNT]"] = {
428385,
},
["Paso aterrorizador"] = {
428387,
428389,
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
1265852,
},
["Tromba entintada"] = {
428399,
428401,
428406,
428407,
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
["[DNT] Get Plagued"] = {
428449,
},
["Cancel All Candles [DNT]"] = {
428467,
430876,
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
},
["[DNT] Rose Buff"] = {
428494,
},
["[DNT] Teleport to Scenario"] = {
428496,
433190,
465496,
},
["Crescendo ardiente"] = {
428519,
428520,
},
["Ingredient A Visual"] = {
428509,
},
["Sombra resonante"] = {
439637,
439647,
439752,
447254,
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
["Shadow Aura (DNT)"] = {
428529,
},
["Cleanup After Cutscene TPT [DNT]"] = {
428534,
},
["Verificador de combate"] = {
428539,
437423,
1249144,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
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
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["Attack2H>CombatWound - interruptable"] = {
428593,
},
["Aluvión de mugre"] = {
428594,
428617,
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
["Vivir por la guja"] = {
428607,
428608,
},
["[DNT] Hold Camera"] = {
428614,
471546,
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
["Frenesí chocolatoso"] = {
428653,
},
["Jugoso"] = {
428656,
},
["Cancel All Holding Ingredient Auras [DNT]"] = {
428662,
},
["[DNT]Cosmetic Salute"] = {
428664,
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
["11.0 Dungeon - Kobold - Track Indicator - JZM"] = {
428678,
},
["Event if Gilneas Reclaim Q3a/b Both Accepted [DNT]"] = {
428684,
},
["Burbuja de aire"] = {
430239,
465541,
1306514,
1306516,
},
["El llamado de la máquina"] = {
428704,
},
["[DNT]Create Mini-Boss Location"] = {
428705,
1226845,
1226846,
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
1270287,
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
428766,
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
["Suministros de arqueología"] = {
428790,
},
["Cancel Carrying Supplies [DNT]"] = {
428798,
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
["Conductos de escape"] = {
429467,
445541,
471583,
},
["Generic Hint"] = {
428821,
},
["Erupción glauca"] = {
428822,
428823,
428825,
},
["Dancing Dreamtalon Kits Summon 1 N[DNT]"] = {
428824,
},
["[DNT]Make the Kits Dance"] = {
428833,
},
["[DNT] Licking Salt"] = {
428835,
},
["[DNT] Superbloom Dome Area Trigger Visual"] = {
428862,
},
["Dancing Dreamtalon Kits Summon 1 N BUNNY"] = {
428867,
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
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["Soga de seguridad fallida"] = {
428947,
},
["Florecimiento enérgico"] = {
428948,
428949,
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
},
["Guantelete sombrío"] = {
428965,
428966,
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
["Presencia del cambio"] = {
429015,
},
["Dispersión de velas"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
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
},
["Furia térrea"] = {
429052,
429054,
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
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["Finalización de gesta de zona maestra"] = {
429112,
450751,
},
["Vitalidad infernal"] = {
429115,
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
},
["Tromba de fuego"] = {
1287790,
1287791,
},
["Vitela sapiencial concentrada"] = {
429239,
},
["Glifo del camaleón lunar"] = {
429140,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["Crear chispa de sueños"] = {
429179,
},
["Invocar vendedor ambulante lenguavermis"] = {
429181,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
